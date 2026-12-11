# 05_models.R
# RQ2-RQ4: two-way fixed-effects models of language outcomes on living standards.
#
# Units: outcomes in PERCENTAGE POINTS (0-100); the living-standards index in
# units of 10 POINTS. So every coefficient reads:
#   "percentage-point change in the outcome when the index rises by 10 points".
#
# Main model (docs/04_research_design.md, section 4.1):
#   Y_mt = beta * Assets_mt + alpha_m + gamma_t + e_mt
#   weights = population 5+, SEs clustered by municipal unit

source("R/00_setup.R")

panel <- readr::read_csv(file.path(dir_proc, "panel_iter.csv"), show_col_types = FALSE,
                         col_types = readr::cols(geo2 = "c", ent = "c")) |>
  dplyr::mutate(speaker_pp = 100 * speaker, mono_pp = 100 * mono, mono_k_pp = 100 * mono_k,
                bil_pp = 100 * bil, asset10 = 10 * asset,
                refri10 = 10 * s_refri, lavad10 = 10 * s_lavad, piso10 = 10 * s_piso,
                majority = as.integer(base_speaker >= 0.40))

main  <- dplyr::filter(panel, year %in% main_years)
indig <- dplyr::filter(main, base_speaker >= 0.05)
major <- dplyr::filter(main, base_speaker >= 0.40)

twfe <- function(fml, data, w = ~pop5, cl = ~geo2) fixest::feols(fml, data = data, weights = w, cluster = cl)

gof_drop <- "AIC|BIC|Log|RMSE|R2 Adj|Pseudo|Std.Errors"
save_table <- function(models, name, title, notes) {
  for (ext in c("html", "md")) {
    modelsummary::modelsummary(models, output = file.path(dir_tab, paste0(name, ".", ext)),
                               stars = c("*" = 0.1, "**" = 0.05, "***" = 0.01),
                               gof_omit = gof_drop, title = title, notes = notes)
  }
}
tidy_asset <- function(models, term = "asset10") {
  purrr::imap_dfr(models, function(m, nm) {
    ct <- fixest::coeftable(m)
    tibble::tibble(model = nm, term = term, estimate = ct[term, 1], std_error = ct[term, 2],
                   p_value = ct[term, 4], n_obs = stats::nobs(m))
  })
}

# ---- Table 2: main results -----------------------------------------------------
t2 <- list(
  "Speakers: all"            = twfe(speaker_pp ~ asset10 | geo2 + year, main),
  "Speakers: 5%+ Indigenous" = twfe(speaker_pp ~ asset10 | geo2 + year, indig),
  "Speakers: 40%+ Indigenous"= twfe(speaker_pp ~ asset10 | geo2 + year, major),
  "Monolingual: all"            = twfe(mono_pp ~ asset10 | geo2 + year, main),
  "Monolingual: 5%+ Indigenous" = twfe(mono_pp ~ asset10 | geo2 + year, indig),
  "Monolingual: 40%+ Indigenous"= twfe(mono_pp ~ asset10 | geo2 + year, major),
  "Bilingual: 40%+ Indigenous"  = twfe(bil_pp ~ asset10 | geo2 + year, major)
)
save_table(t2, "table2_main",
           "Language outcomes and living standards: two-way fixed effects, 2000-2010-2020",
           c("Outcomes in percentage points of the population aged 5+; index in 10-point units.",
             "Municipal-unit and year fixed effects; weighted by population 5+; SEs clustered by municipal unit."))

# ---- Table 3: robustness (speaker share, 5%+ Indigenous units) --------------------
indig_all_years <- dplyr::filter(panel, base_speaker >= 0.05)
wide <- indig |>
  dplyr::filter(year %in% c(2000, 2020)) |>
  dplyr::select(geo2, ent, year, speaker_pp, asset10, pop5) |>
  tidyr::pivot_wider(names_from = year, values_from = c(speaker_pp, asset10, pop5)) |>
  dplyr::mutate(d_speaker = speaker_pp_2020 - speaker_pp_2000, d_asset = asset10_2020 - asset10_2000)

t3 <- list(
  "Main"               = twfe(speaker_pp ~ asset10 | geo2 + year, indig),
  "Unweighted"         = twfe(speaker_pp ~ asset10 | geo2 + year, indig, w = NULL),
  "Incl. 2005"         = twfe(speaker_pp ~ asset10 | geo2 + year, indig_all_years),
  "State clusters"     = twfe(speaker_pp ~ asset10 | geo2 + year, indig, cl = ~ent),
  "State x year FE"    = twfe(speaker_pp ~ asset10 | geo2 + ent^year, indig),
  "Long difference"    = fixest::feols(d_speaker ~ d_asset | ent, data = wide,
                                       weights = ~pop5_2000, cluster = ~ent)
)
save_table(t3, "table3_robustness",
           "Robustness: speaker share, units with 5%+ Indigenous speakers in 2000",
           c("Long difference: change 2000-2020 with state fixed effects, SEs clustered by state.",
             "State x year FE: compares units only with other units in the same state and year."))

# Components of the index, entered one at a time
t3b <- list(
  "Refrigerator"   = twfe(speaker_pp ~ refri10 | geo2 + year, indig),
  "Washing machine"= twfe(speaker_pp ~ lavad10 | geo2 + year, indig),
  "Non-dirt floor" = twfe(speaker_pp ~ piso10  | geo2 + year, indig)
)
save_table(t3b, "table3b_components", "Index components: speaker share, 5%+ Indigenous units",
           "Each component in 10-point units of the share of dwellings.")

# ---- Table 4: heterogeneity (H4) -----------------------------------------------------
t4 <- list(
  "Speakers x high agriculture" = twfe(speaker_pp ~ asset10 + asset10:high_agri | geo2 + year, indig),
  "Monolingual x high agriculture" = twfe(mono_pp ~ asset10 + asset10:high_agri | geo2 + year, indig),
  "Speakers x majority-Indigenous" = twfe(speaker_pp ~ asset10 + asset10:majority | geo2 + year, indig)
)
save_table(t4, "table4_heterogeneity", "Heterogeneity: units with 5%+ Indigenous speakers in 2000",
           "High agriculture = 2000 share employed in the primary sector above the national median.")

# ---- Table 5: transmission (needs 03_ipums_transmission.R) ---------------------------
coefs <- tidy_asset(c(t2, t3[names(t3) != "Long difference"]))
tr_file <- file.path(dir_proc, "panel_transmission.csv")
if (file.exists(tr_file)) {
  tr <- readr::read_csv(tr_file, show_col_types = FALSE, col_types = readr::cols(geo2 = "c")) |>
    dplyr::inner_join(main, by = c("geo2", "year")) |>
    dplyr::filter(!is.na(child_share)) |>
    dplyr::mutate(child_pp = 100 * child_share)
  t5 <- list(
    "Child speaker share"        = twfe(child_pp ~ asset10 | geo2 + year, tr, w = ~w_children),
    "Speaker share, same units"  = twfe(speaker_pp ~ asset10 | geo2 + year, tr)
  )
  kids_file <- file.path(dir_proc, "children_micro.rds")
  if (file.exists(kids_file)) {
    kids <- readRDS(kids_file) |>
      dplyr::filter(YEAR %in% main_years) |>
      dplyr::inner_join(dplyr::select(main, geo2, year, asset10), by = c("geo2", "YEAR" = "year")) |>
      dplyr::mutate(child_pp = 100 * child_speaks, both = as.integer(parents == "Both parents speak"))
    t5[["Child level (LPM)"]] <- fixest::feols(
      child_pp ~ asset10 + both + yrs_mom + yrs_pop + female | geo2 + YEAR + AGE,
      data = kids, weights = ~PERWT, cluster = ~geo2)
  }
  save_table(t5, "table5_transmission",
             "Transmission: children aged 5-14 with an Indigenous-speaking parent, 2000-2010-2020",
             c("Unit-level models use units with 30+ sampled children; child level is a linear probability model (x100).",
               "Parents' schooling is a pre-determined control; the child's own schooling is excluded as a possible mechanism."))
  coefs <- dplyr::bind_rows(coefs, tidy_asset(t5))
}
readr::write_csv(coefs, file.path(dir_tab, "coefficients_asset.csv"))

# ---- Figure 4: coefficient plot ----------------------------------------------------------
plot_df <- coefs |>
  # The child share and the population speaker share have very different means (about 53% vs 9%),
  # so they are not plotted side by side; see table5_transmission for both
  dplyr::filter(model %in% c(names(t2), "Child speaker share")) |>
  dplyr::mutate(model = factor(model, levels = rev(unique(model))))
fig4 <- ggplot2::ggplot(plot_df, ggplot2::aes(estimate, model)) +
  ggplot2::geom_vline(xintercept = 0, colour = "grey60") +
  ggplot2::geom_errorbarh(ggplot2::aes(xmin = estimate - 1.96 * std_error,
                                       xmax = estimate + 1.96 * std_error), height = 0.2) +
  ggplot2::geom_point(size = 2.5, colour = "#7a1f2b") +
  ggplot2::labs(title = "Change in language outcomes when living standards rise by 10 points",
                subtitle = "Two-way fixed effects (unit and year), 95% confidence intervals",
                x = "Percentage points", y = NULL) +
  theme_project()
ggplot2::ggsave(file.path(dir_fig, "fig4_coefficients.png"), fig4, width = 9, height = 5.5, dpi = 200)

print(coefs, n = 50)
cat("Saved tables and fig4_coefficients.png\n")
