# 00_setup.R
# Loads packages and defines shared paths and helpers.
# Run from the project root (open mexico-language-shift.Rproj in RStudio).

pkgs <- c("readr", "dplyr", "tidyr", "stringr", "stringi", "purrr",
          "ggplot2", "scales", "xml2", "fixest", "modelsummary", "ipumsr")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing) > 0) install.packages(missing)
invisible(lapply(pkgs, library, character.only = TRUE))

# ---- Paths ---------------------------------------------------------------
dir_iter  <- "data/raw/iter"
ddi_path  <- "data/raw/ipums/ipumsi_00001.xml"
dir_proc  <- "data/processed"
dir_fig   <- "output/figures"
dir_tab   <- "output/tables"
for (d in c(dir_proc, dir_fig, dir_tab)) dir.create(d, showWarnings = FALSE, recursive = TRUE)

iter_years <- c(2000, 2005, 2010, 2020)
main_years <- c(2000, 2010, 2020)   # 2005 Conteo used only in robustness checks

# ---- Helper: read selected ITER columns (case-insensitive) ----------------
# All columns are read as text because codes have leading zeros
# and suppressed cells contain "*" or "N/D".
read_iter <- function(year, vars) {
  f <- file.path(dir_iter, year, paste0("iter_", year, ".csv"))
  header <- names(readr::read_csv(f, n_max = 0, show_col_types = FALSE))
  keep <- header[tolower(header) %in% tolower(vars)]
  df <- readr::read_csv(f, col_select = dplyr::all_of(keep),
                        col_types = readr::cols(.default = readr::col_character()),
                        progress = FALSE)
  names(df) <- tolower(names(df))
  df
}

# Municipality-total rows: MUN != "000" and LOC == "0000"
mun_totals <- function(df) dplyr::filter(df, mun != "000", loc == "0000")

# Text -> number ("*" and "N/D" become NA, without warnings)
to_num <- function(x) suppressWarnings(as.numeric(x))

# Plot theme used for all figures
theme_project <- function() {
  ggplot2::theme_minimal(base_size = 12) +
    ggplot2::theme(plot.title = ggplot2::element_text(face = "bold"),
                   plot.title.position = "plot",
                   panel.grid.minor = ggplot2::element_blank(),
                   legend.position = "bottom")
}
