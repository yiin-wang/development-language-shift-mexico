# 04_descriptives.R
# RQ1: how did Indigenous-language use change, 2000-2020, and where?
# Figures go to output/figures/, tables to output/tables/.

source("R/00_setup.R")

panel <- readr::read_csv(file.path(dir_proc, "panel_iter.csv"), show_col_types = FALSE,
                         col_types = readr::cols(geo2 = "c", ent = "c"))
has_tr <- file.exists(file.path(dir_tab, "national_transmission.csv"))

# ---- Figure 1: national trends -------------------------------------------------
nat <- panel |>
  dplyr::group_by(year) |>
  dplyr::summarise(`Speak an Indigenous language` = sum(hli, na.rm = TRUE) / sum(pop5, na.rm = TRUE),
                   `Speak it but no Spanish`      = sum(nhe, na.rm = TRUE) / sum(pop5, na.rm = TRUE),
                   `Speak it and Spanish`         = sum(he, na.rm = TRUE)  / sum(pop5, na.rm = TRUE)) |>
  tidyr::pivot_longer(-year, names_to = "measure", values_to = "share")

fig1 <- ggplot2::ggplot(nat, ggplot2::aes(year, share, colour = measure)) +
  ggplot2::geom_line(linewidth = 1) + ggplot2::geom_point(size = 2) +
  ggplot2::scale_y_continuous(labels = scales::percent_format(accuracy = 0.1), limits = c(0, NA)) +
  ggplot2::scale_x_continuous(breaks = iter_years) +
  ggplot2::labs(title = "Indigenous-language speakers in Mexico, share of population aged 5+",
                subtitle = "Full-count census tabulations (INEGI ITER). 2005 is a short-form count.",
                x = NULL, y = NULL, colour = NULL) +
  theme_project()
ggplot2::ggsave(file.path(dir_fig, "fig1_national_trends.png"), fig1, width = 8, height = 5, dpi = 200)

# ---- Figure 2: transmission, by parents' languages -----------------------------
if (has_tr) {
  tr <- readr::read_csv(file.path(dir_tab, "national_transmission.csv"), show_col_types = FALSE)
  fig2 <- ggplot2::ggplot(tr, ggplot2::aes(YEAR, child_share, colour = parents)) +
    ggplot2::geom_line(linewidth = 1) + ggplot2::geom_point(size = 2) +
    ggplot2::scale_y_continuous(labels = scales::percent, limits = c(0, 1)) +
    ggplot2::scale_x_continuous(breaks = c(1990, 2000, 2010, 2015, 2020)) +
    ggplot2::labs(title = "Children aged 5-14 who speak an Indigenous language",
                  subtitle = "Among children with at least one co-resident Indigenous-speaking parent (IPUMS International, weighted)",
                  x = NULL, y = NULL, colour = NULL) +
    theme_project()
  ggplot2::ggsave(file.path(dir_fig, "fig2_transmission.png"), fig2, width = 8, height = 5, dpi = 200)
}

# ---- Figure 3: 20-year change in language use vs. living standards -------------
change <- panel |>
  dplyr::filter(year %in% c(2000, 2020)) |>
  dplyr::select(geo2, year, speaker, asset, pop5, indig_group) |>
  tidyr::pivot_wider(names_from = year, values_from = c(speaker, asset, pop5)) |>
  dplyr::mutate(d_speaker = speaker_2020 - speaker_2000,
                d_asset   = asset_2020 - asset_2000) |>
  dplyr::filter(indig_group != "Few speakers (<5%)", !is.na(d_speaker), !is.na(d_asset))

fig3 <- ggplot2::ggplot(change, ggplot2::aes(d_asset, d_speaker)) +
  ggplot2::geom_hline(yintercept = 0, colour = "grey60") +
  ggplot2::geom_point(ggplot2::aes(size = pop5_2020), alpha = 0.35, colour = "#7a1f2b") +
  ggplot2::geom_smooth(ggplot2::aes(weight = pop5_2020), method = "lm", se = TRUE, colour = "black") +
  ggplot2::facet_wrap(~ indig_group) +
  ggplot2::scale_x_continuous(labels = scales::label_number(scale = 100, suffix = " pts")) +
  ggplot2::scale_y_continuous(labels = scales::label_number(scale = 100, suffix = " pts")) +
  ggplot2::scale_size_area(max_size = 6, guide = "none") +
  ggplot2::labs(title = "Where living standards rose more, did Indigenous-language use fall more?",
                subtitle = "Change 2000-2020 by municipal unit; points sized by population; line is population-weighted",
                x = "Change in living-standards index", y = "Change in speaker share") +
  theme_project()
ggplot2::ggsave(file.path(dir_fig, "fig3_change_scatter.png"), fig3, width = 9, height = 5, dpi = 200)

# ---- Table 1: summary statistics -------------------------------------------------
summ <- panel |>
  dplyr::filter(year %in% main_years) |>
  dplyr::group_by(indig_group, year) |>
  dplyr::summarise(units = dplyr::n(),
                   population_5plus = sum(pop5, na.rm = TRUE),
                   speaker_share    = sum(hli, na.rm = TRUE) / sum(pop5, na.rm = TRUE),
                   monolingual_share = sum(nhe, na.rm = TRUE) / sum(pop5, na.rm = TRUE),
                   asset_index      = stats::weighted.mean(asset, pop5, na.rm = TRUE),
                   .groups = "drop")
print(summ)
readr::write_csv(summ, file.path(dir_tab, "table1_summary.csv"))
cat("Saved figures and table1_summary.csv\n")
