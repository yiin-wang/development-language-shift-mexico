# 03_ipums_transmission.R
# Measures intergenerational transmission from IPUMS International census samples:
# among children aged 5-14 with at least one co-resident parent who speaks an
# Indigenous language, the (weighted) share who also speak one.
#
# LICENSE: IPUMS microdata must stay on this computer. This script writes
#   - data/processed/children_micro.rds   (individual records, LOCAL ONLY, git-ignored)
#   - data/processed/panel_transmission.csv  (aggregated; cells with < 30 children suppressed)
#   - output/tables/national_transmission.csv (aggregated)
# Only the aggregated files may be shared or published.

source("R/00_setup.R")

ddi <- ipumsr::read_ipums_ddi(ddi_path)

keep_vars <- c("YEAR", "SERIAL", "PERWT", "GEO1_MX", "GEO2_MX", "URBAN", "AGE", "SEX",
               "SPEAKIND", "SPEAKIND_MOM", "SPEAKIND_POP", "YRSCHOOL_MOM", "YRSCHOOL_POP")

# SPEAKIND codes: 1-3 = speaks an Indigenous language, 4 = does not,
# 0 = not in universe, 8 = does not speak at all, 9 = unknown (0, 8, 9 excluded)
speaks <- function(x) x %in% c(1, 2, 3)

# Read the 6 GB file in chunks and keep only the children we need
cb <- ipumsr::IpumsDataFrameCallback$new(function(x, pos) {
  x <- dplyr::mutate(x, dplyr::across(dplyr::everything(), as.numeric))
  dplyr::filter(x, AGE >= 5, AGE <= 14,
                SPEAKIND %in% 1:4,
                speaks(SPEAKIND_MOM) | speaks(SPEAKIND_POP))
})
kids <- ipumsr::read_ipums_micro_chunked(ddi, callback = cb, chunk_size = 1e6,
                                         vars = keep_vars, verbose = FALSE)

kids <- kids |>
  dplyr::mutate(
    geo2        = sprintf("%.0f", GEO2_MX),
    child_speaks = as.integer(speaks(SPEAKIND)),
    parents     = dplyr::case_when(speaks(SPEAKIND_MOM) & speaks(SPEAKIND_POP) ~ "Both parents speak",
                                   speaks(SPEAKIND_MOM) ~ "Only mother speaks",
                                   TRUE                 ~ "Only father speaks"),
    # YRSCHOOL codes 90+ are "not specified / unknown / not in universe"
    yrs_mom = dplyr::if_else(YRSCHOOL_MOM < 90, YRSCHOOL_MOM, NA_real_),
    yrs_pop = dplyr::if_else(YRSCHOOL_POP < 90, YRSCHOOL_POP, NA_real_),
    urban   = as.integer(URBAN == 2),
    female  = as.integer(SEX == 2)
  )

saveRDS(kids, file.path(dir_proc, "children_micro.rds"))   # LOCAL ONLY

# ---- National table (aggregated) ---------------------------------------------
national <- kids |>
  dplyr::group_by(YEAR, parents) |>
  dplyr::summarise(children = dplyr::n(),
                   child_share = stats::weighted.mean(child_speaks, PERWT),
                   .groups = "drop") |>
  dplyr::bind_rows(
    kids |>
      dplyr::group_by(YEAR) |>
      dplyr::summarise(parents = "All", children = dplyr::n(),
                       child_share = stats::weighted.mean(child_speaks, PERWT))
  ) |>
  dplyr::arrange(parents, YEAR)
print(national, n = 30)
readr::write_csv(national, file.path(dir_tab, "national_transmission.csv"))

# ---- Unit x year panel (aggregated, small cells suppressed) ------------------
min_n <- 30
panel_tr <- kids |>
  dplyr::group_by(geo2, year = YEAR) |>
  dplyr::summarise(n_children   = dplyr::n(),
                   w_children   = sum(PERWT),
                   child_share  = stats::weighted.mean(child_speaks, PERWT),
                   share_both   = sum(PERWT * child_speaks * (parents == "Both parents speak")) /
                                  sum(PERWT * (parents == "Both parents speak")),
                   .groups = "drop") |>
  dplyr::mutate(dplyr::across(c(child_share, share_both),
                              ~ dplyr::if_else(n_children >= min_n, .x, NA_real_)))

cat("Units with >=", min_n, "children, by year:\n")
print(table(panel_tr$year[!is.na(panel_tr$child_share)]))
readr::write_csv(panel_tr, file.path(dir_proc, "panel_transmission.csv"))
cat("Saved panel_transmission.csv\n")
