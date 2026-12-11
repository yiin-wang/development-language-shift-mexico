# 02_build_iter_panel.R
# Builds the municipal-unit x year panel from the ITER census files:
# language outcomes, the living-standards index, weights and baseline moderators.
#
# Key rule: sum the COUNTS within each unit first, then divide.
# (Averaging municipality shares would give a small village the same
# weight as a city.)
#
# Output: data/processed/panel_iter.csv  (2,322 units x 4 years)

source("R/00_setup.R")

crosswalk <- readr::read_csv(file.path(dir_proc, "crosswalk_mun_geo2.csv"),
                             col_types = readr::cols(.default = "c"))

# ---- Variable names differ across censuses ---------------------------------
# See docs/04_research_design.md, section 3.2
vars <- list(
  `2000` = c(pop5 = "p5_mas",  hli = "p5_hli",   nhe = "p5_hliyne", he = "p5_hliye",
             viv = "vivparhab",  refri = "vp_refri",  lavad = "vp_lavad",  piso = "vp_pisdes",
             elec = "vp_electr", pocup = "pocupada",  pprim = "pocusecp"),
  `2005` = c(pop5 = "p_5ymas", hli = "p5ymahli", nhe = "p5ymaline", he = "p5ymalies",
             viv = "vivparha",   refri = "vph_refr",  lavad = "vph_lava",  piso = "vph_pidt",
             elec = "vph_enel"),
  `2010` = c(pop5 = "p_5ymas", hli = "p5_hli",   nhe = "p5_hli_nhe", he = "p5_hli_he",
             viv = "vivpar_hab", refri = "vph_refri", lavad = "vph_lavad", piso = "vph_pisodt",
             elec = "vph_c_elec"),
  # 2020: dwellings "with characteristics" is the matching denominator
  `2020` = c(pop5 = "p_5ymas", hli = "p5_hli",   nhe = "p5_hli_nhe", he = "p5_hli_he",
             viv = "vivparh_cv", refri = "vph_refri", lavad = "vph_lavad", piso = "vph_pisodt",
             elec = "vph_c_elec")
)

read_year <- function(y) {
  v  <- vars[[as.character(y)]]
  df <- read_iter(y, c("entidad", "mun", "loc", v)) |> mun_totals()
  out <- tibble::tibble(ent = df$entidad, mun = df$mun, year = y)
  for (k in names(v)) out[[k]] <- to_num(df[[v[[k]]]])
  out
}

raw <- purrr::map_dfr(iter_years, read_year)

# Nicolás Ruíz, Chiapas (07-058) has no data in 2000 (N/D); drop that one row
raw <- dplyr::filter(raw, !(ent == "07" & mun == "058" & year == 2000))

# ---- Aggregate to GEO2 units ------------------------------------------------
# Sum that ignores missing values, but returns NA if all are missing
sum_or_na <- function(x) if (all(is.na(x))) NA_real_ else sum(x, na.rm = TRUE)

counts <- c("pop5", "hli", "nhe", "he", "viv", "refri", "lavad", "piso", "elec", "pocup", "pprim")

panel <- raw |>
  dplyr::left_join(dplyr::select(crosswalk, ent, mun, geo2), by = c("ent", "mun")) |>
  dplyr::group_by(geo2, year) |>
  dplyr::summarise(ent = dplyr::first(ent),
                   n_mun = dplyr::n(),
                   dplyr::across(dplyr::all_of(counts), sum_or_na),
                   .groups = "drop") |>
  dplyr::mutate(
    speaker = hli / pop5,                 # outcome: speaker share
    mono    = nhe / pop5,                 # outcome: monolingual share (population)
    mono_k  = nhe / (nhe + he),           # robustness: monolingual share among speakers with known Spanish status
    bil     = he / pop5,                  # bilingual share (population)
    s_refri = refri / viv,
    s_lavad = lavad / viv,
    s_piso  = piso / viv,
    s_elec  = elec / viv,
    asset   = (s_refri + s_lavad + s_piso) / 3   # treatment: living-standards index
  )

# ---- Baseline (2000) moderators ---------------------------------------------
baseline <- panel |>
  dplyr::filter(year == 2000) |>
  dplyr::transmute(geo2,
                   base_speaker = speaker,
                   base_primary = pprim / pocup,
                   base_asset   = asset)

panel <- panel |>
  dplyr::left_join(baseline, by = "geo2") |>
  dplyr::mutate(
    indig_group = dplyr::case_when(is.na(base_speaker) ~ NA_character_,   # no 2000 data
                                   base_speaker >= 0.40 ~ "Majority-Indigenous (40%+)",
                                   base_speaker >= 0.05 ~ "Minority-Indigenous (5-40%)",
                                   TRUE                 ~ "Few speakers (<5%)"),
    high_agri = as.integer(base_primary > stats::median(baseline$base_primary, na.rm = TRUE))
  ) |>
  dplyr::select(-pocup, -pprim)

# ---- Checks -------------------------------------------------------------------
nat <- panel |>
  dplyr::group_by(year) |>
  # mean_asset comes first: once a summary named pop5 is created, later lines
  # would see the single total instead of the column
  dplyr::summarise(mean_asset = stats::weighted.mean(asset, pop5, na.rm = TRUE),
                   speakers = sum(hli, na.rm = TRUE),
                   pop5_total = sum(pop5, na.rm = TRUE),
                   speaker_share = speakers / pop5_total,
                   bilingual_among_speakers = sum(he, na.rm = TRUE) / speakers)
print(nat)
# National totals must equal INEGI's published figures
stopifnot(nat$speakers[nat$year == 2000] == 6044547,
          nat$speakers[nat$year == 2010] == 6695228,
          nat$speakers[nat$year == 2020] == 7177185)
stopifnot(max(panel$asset, na.rm = TRUE) <= 1)

readr::write_csv(panel, file.path(dir_proc, "panel_iter.csv"))
readr::write_csv(nat,   file.path(dir_tab,  "national_trends_iter.csv"))
cat("Saved panel_iter.csv:", dplyr::n_distinct(panel$geo2), "units\n")
