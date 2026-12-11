# 01_build_crosswalk.R
# Maps every INEGI municipality code (2000-2020) to an IPUMS GEO2_MX unit.
# GEO2_MX units have boundaries that are consistent from 1960 to 2020, so
# municipalities created after 2000 are merged back with the municipality
# they were split from. Using the same units for ITER and IPUMS lets us
# join the two data sources.
#
# Source of the unit definitions: the GEO2_MX value labels in the IPUMS DDI
# codebook (public documentation, no microdata). Each label lists the names
# of the municipalities in the unit, e.g.
#   484001006 = "Pabellón de Arteaga, Rincón de Romos"
#
# Matching rules, in order:
#   1. name:  the municipality's name appears exactly in exactly one unit label
#   2. code:  the unit code ends in the municipality's own code
#   3. fuzzy: closest name in the state (similarity >= 0.85)
#
# Output: data/processed/crosswalk_mun_geo2.csv

source("R/00_setup.R")

# ---- 1. GEO2_MX units from the codebook -----------------------------------
ddi <- xml2::read_xml(ddi_path)
xml2::xml_ns_strip(ddi)
geo_var <- xml2::xml_find_first(ddi, "//var[@ID='GEO2_MX']")
cats    <- xml2::xml_find_all(geo_var, "catgry")

norm_name <- function(x) {
  x <- stringi::stri_trans_general(x, "Latin-ASCII")
  x <- tolower(x)
  x <- stringr::str_replace_all(x, c("dr\\." = "doctor", "gral\\." = "general"))
  x <- stringr::str_replace_all(x, "[^a-z0-9, ]", " ")
  stringr::str_squish(x)
}

units <- tibble::tibble(
  geo2  = xml2::xml_text(xml2::xml_find_first(cats, "catValu")),
  label = xml2::xml_text(xml2::xml_find_first(cats, "labl"))
) |>
  dplyr::filter(!stringr::str_detect(label, stringr::regex("unknown", ignore_case = TRUE))) |>
  dplyr::mutate(ent   = substr(geo2, 5, 6),
                base  = substr(geo2, 7, 9),
                comps = purrr::map(strsplit(label, ","), norm_name))

# ---- 2. All municipality codes and names in ITER, 2000-2020 ---------------
muns <- purrr::map_dfr(iter_years, function(y) {
  read_iter(y, c("entidad", "mun", "loc", "nom_mun")) |>
    mun_totals() |>
    dplyr::transmute(ent = entidad, mun, nom_mun, year = y)
})
codes <- muns |>
  dplyr::group_by(ent, mun) |>
  dplyr::summarise(names = list(unique(nom_mun)), .groups = "drop")

# ---- 3. Match --------------------------------------------------------------
similarity <- function(a, b) 1 - as.numeric(utils::adist(a, b)) / pmax(nchar(a), nchar(b))

match_one <- function(ent, mun, names) {
  cand <- units[units$ent == ent, ]
  nm   <- norm_name(names)
  # Rule 1: exact name
  hits <- unique(cand$geo2[purrr::map_lgl(cand$comps, ~ any(nm %in% .x))])
  if (length(hits) == 1) return(c(hits, "name"))
  # Rule 2: unit code equals municipality code
  b <- cand$geo2[cand$base == mun]
  if (length(b) == 1) return(c(b, "code"))
  # Rule 3: fuzzy name
  best_s <- 0; best_g <- NA_character_
  for (i in seq_len(nrow(cand))) for (cc in cand$comps[[i]]) for (n in nm) {
    s <- similarity(n, cc)
    if (grepl(n, cc, fixed = TRUE) || grepl(cc, n, fixed = TRUE)) s <- max(s, 0.9)
    if (s > best_s) { best_s <- s; best_g <- cand$geo2[i] }
  }
  if (best_s >= 0.85) return(c(best_g, sprintf("fuzzy %.2f", best_s)))
  c(NA_character_, NA_character_)
}

res <- purrr::pmap(list(codes$ent, codes$mun, codes$names), match_one)
crosswalk <- codes |>
  dplyr::mutate(geo2   = purrr::map_chr(res, 1),
                method = purrr::map_chr(res, 2),
                names  = purrr::map_chr(names, ~ paste(.x, collapse = " | "))) |>
  dplyr::left_join(dplyr::select(units, geo2, geo2_label = label), by = "geo2")

# ---- 4. Checks -------------------------------------------------------------
cat("Municipality codes:", nrow(crosswalk), "\n")
print(table(stringr::word(crosswalk$method, 1), useNA = "ifany"))
cat("GEO2 units used:", dplyr::n_distinct(crosswalk$geo2, na.rm = TRUE), "\n")
stopifnot(!any(is.na(crosswalk$geo2)))                         # every code matched
stopifnot(all(substr(crosswalk$geo2, 5, 6) == crosswalk$ent))  # unit is in the same state

readr::write_csv(crosswalk, file.path(dir_proc, "crosswalk_mun_geo2.csv"))
cat("Saved crosswalk_mun_geo2.csv\n")
