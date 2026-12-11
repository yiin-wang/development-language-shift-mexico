# ITER data check

Files: `data/raw/iter/<year>/iter_<year>.csv` (renamed from INEGI originals; original zips kept in `original_zip/`). All UTF-8 with BOM. Read every column as text, because codes have leading zeros (`ENTIDAD` 2 digits, `MUN` 3, `LOC` 4) and suppressed cells contain `*` or `N/D`.

## Row structure (same in all four years)

| `MUN` | `LOC` | Row is |
|---|---|---|
| `000` | `0000` | national (`ENTIDAD` = 00) or state total |
| ≠ `000` | `0000` | **municipality total** (use these) |
| ≠ `000` | `9998` / `9999` | grouped one- and two-dwelling localities |
| ≠ `000` | other | individual locality |

Municipality-total rows: **2,443 (2000), 2,454 (2005), 2,456 (2010), 2,469 (2020)**, matching the official counts in `docs/data_source_audit.Rmd`.

## Variables (lower-cased; 2020 file is upper case)

| Year | Pop. 5+ | Speakers 5+ | No Spanish | Also Spanish |
|---|---|---|---|---|
| 2000 | `p5_mas` | `p5_hli` | `p5_hliyne` | `p5_hliye` |
| 2005 | `p_5ymas` | `p5ymahli` | `p5ymaline` | `p5ymalies` |
| 2010 | `p_5ymas` | `p5_hli` | `p5_hli_nhe` | `p5_hli_he` |
| 2020 | `p_5ymas` | `p5_hli` | `p5_hli_nhe` | `p5_hli_he` |

## National checks

| Year | Speakers 5+ | Pop. 5+ | Matches published INEGI total? | Spanish status unspecified |
|---|---:|---:|---|---:|
| 2000 | 6,044,547 | 84,794,454 | yes | 1.95% |
| 2005 | 6,011,202 | 90,266,425 | — | 2.28% |
| 2010 | 6,695,228 | 100,410,810 | yes | 3.69% |
| 2020 | 7,177,185 | 115,693,273 | yes | 1.04% |

## Issues handled in `R/02_build_iter_panel.R`

1. **Nicolás Ruíz, Chiapas (07-058), 2000:** all values `N/D` (no census data that year). Set to missing; do not drop the municipality from other years.
2. **Unspecified Spanish status** varies from 1.0% to 3.7% of speakers. Define the monolingual share two ways: (a) no-Spanish / population 5+; (b) no-Spanish / (no-Spanish + also-Spanish). Report (b) as a robustness check, since it is not affected by the changing unspecified share.
3. **2005 is a short-form Count (Conteo)**, and its national speaker total is slightly below 2000. Treat 2005 with caution; main comparisons are 2000, 2010, 2020.
4. **Suppressed cells (`*`)** appear only at locality level, not in municipality totals for our variables. Using municipality-total rows avoids the problem.
5. Municipalities with zero speakers: 21–36 per year. Keep them (share = 0); they matter for boundary harmonization.
