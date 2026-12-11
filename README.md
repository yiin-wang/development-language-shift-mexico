# Does Development Erase Languages?

**Economic change and Indigenous language shift across Mexican municipalities, 2000–2020**

Yiin Wang · PhD student in Linguistics, University of Chicago · R, census data, panel econometrics

---

## The question

Global studies find that languages are more endangered where economic development is higher: in places with higher GDP per capita (Amano et al., 2014) and with denser roads and more schooling (Bromham et al., 2022). But rich and poor places differ in many fixed ways, so a cross-sectional correlation cannot show what happens to a language **when a place gets richer**. This project follows 2,322 Mexican municipal units over twenty years and asks:

1. When living standards rise in a municipality, does Indigenous-language use fall?
2. Is that decline **loss** (people stop speaking the language) or **additive bilingualism** (people add Spanish)?
3. Does it also weaken **transmission** from parents to children?

## Key findings

![National trends](output/figures/fig1_national_trends.png)

**1. Counts rose while shares fell.** The number of Indigenous-language speakers aged 5+ grew from 6.0 million (2000) to 7.2 million (2020), but their share of the population fell from 7.1% to 6.2%. Population growth hides language shift, so the analysis uses shares.

![Coefficients](output/figures/fig4_coefficients.png)

**2. Within municipalities, rising living standards go with lower Indigenous-language use.** When a municipality's living-standards index rises by 10 points, its speaker share falls by **0.71 percentage points** (two-way fixed effects, p < 0.001). The decline is concentrated in **majority-Indigenous municipalities (−1.68 pp)**.

**3. In majority-Indigenous places, the loss comes from bilinguals.** The bilingual share falls by 2.78 pp per 10 points, while the monolingual share *rises*. This fits bilingualism as a transitional stage on the way to shift (Kandler et al., 2010). The monolingual increase is a puzzle; a likely explanation is that young bilinguals migrate out while their remittances raise household assets at home (see *Limitations*).

**4. Transmission to children weakens too.** Among children aged 5–14 with an Indigenous-speaking parent, a 10-point rise in local living standards goes with a **3.48 pp** lower share who speak the language (mean: 53%). A child-level model that controls for parents' schooling and whether both parents speak the language gives −2.61 pp. So development is associated not only with fewer speakers overall but with weaker continuity *inside* Indigenous-speaking families, the earliest signal of future loss.

![Transmission](output/figures/fig2_transmission.png)

**5. Inside families, transmission is stable; mothers matter most.** When both parents speak an Indigenous language, about 70% of children speak it, with no decline from 1990 to 2020 (similar to the roughly 73% that de la Fuente Stevens and Pelkonen report in a summary of their study of Mexican census data). When only the mother speaks, about 32% do; when only the father speaks, about 11%.

**6. Agricultural areas add Spanish rather than lose the language.** Among units with 5%+ speakers, and contrary to my hypothesis (H4), the speaker-share decline is *smaller* where agriculture dominated employment in 2000, but the monolingual share falls faster there: development in farming areas looks more like additive bilingualism.

![Change 2000–2020](output/figures/fig3_change_scatter.png)

## Data

| Source | What it provides | Years |
|---|---|---|
| **INEGI ITER** (*Instituto Nacional de Estadística y Geografía*, main results by locality) | Full-count census counts of Indigenous-language speakers, monolinguals and bilinguals; household assets | 2000, 2005, 2010, 2020 |
| **IPUMS International** (census microdata samples, ~10%) | Children linked to co-resident parents; parents' language and schooling | 1990, 2000, 2010, 2015, 2020 |
| **IPUMS `GEO2_MX` codebook** | Municipal units with boundaries consistent from 1960 to 2020 | — |

- **Outcomes:** speaker share, monolingual share and bilingual share (population aged 5+); child speaker share (children aged 5–14 with an Indigenous-speaking parent).
- **Treatment (version 1):** a living-standards index, the average share of dwellings with a refrigerator, a washing machine and a non-dirt floor.
- **Consistent units:** all 2,469 INEGI municipality codes were matched to 2,322 consistent units (2,459 by name, 9 by code, 1 fuzzy), so census tabulations and microdata share the same geography.

## Method

$$Y_{mt} = \beta \, \text{Assets}_{mt} + \alpha_m + \gamma_t + \varepsilon_{mt}$$

- **Municipality fixed effects** $\alpha_m$ compare each place with itself, removing fixed differences such as geography, remoteness and history.
- **Year fixed effects** $\gamma_t$ remove nationwide changes.
- Weighted by population aged 5+; standard errors clustered by municipal unit.
- **Robustness (units with 5%+ speakers):** the population-weighted estimate is small and imprecise (−0.32 pp), but it is negative and significant when unweighted (−0.66), when comparing only within the same state and year (−1.87), and in a 2000–2020 long difference with state fixed effects (−2.19). Of the index components, refrigerators (−0.91) and washing machines (−0.49) drive the result; non-dirt floors, which were also expanded by public programs, do not.

Full research design: [`docs/04_research_design.md`](docs/04_research_design.md) · Literature review: [`docs/01_literature_review.md`](docs/01_literature_review.md) · Regression tables: [`output/tables/`](output/tables/)

## Limitations

- **Association, not causation.** Fixed effects remove constant differences between places, but not changes that coincide with growth (e.g., a new road that raises incomes *and* brings Spanish contact). Language shift could also affect incomes (reverse causality).
- **Migration and composition.** Shares change when people move, even if no one changes language. Out-migration of young bilinguals is a plausible confounder.
- **Same-census treatment.** The asset index comes from the same census as the language data. Version 2 will add nighttime lights (Li et al., 2020), which are measured independently.
- **Sensitivity to weighting.** In units with 5%+ Indigenous speakers, the population-weighted estimate is small and not significant (−0.32 pp), while the unweighted estimate is −0.66 pp (p < 0.01). Large mixed cities and small Indigenous towns may respond differently.
- **Two-parent households in the child-level model.** It requires both parents' schooling, so about 325,000 children living with only one parent drop out; the unit-level transmission estimate (−3.48 pp) uses all children with a speaker parent.
- **Self-reported language.** Census questions measure reported ability, not use; stigma or pride can change answers.

## Next steps

- Add nighttime lights as an independent measure of local economic activity.
- A shift-share design using exposure to export manufacturing (Atkin, 2016) for causal identification.
- Language-group heterogeneity: do smaller languages decline faster (Clingingsmith, 2017)?

## Reproduce

```r
# 1. Download the raw data (see data/DOWNLOAD_GUIDE.md):
#    - INEGI ITER national CSVs for 2000, 2005, 2010, 2020 -> data/raw/iter/<year>/
#    - IPUMS International extract (Mexico 1990-2020)      -> data/raw/ipums/
# 2. Open mexico-language-shift.Rproj in RStudio, then:
source("R/run_all.R")
```

| Script | Does |
|---|---|
| `R/01_build_crosswalk.R` | Maps INEGI municipality codes to consistent IPUMS units |
| `R/02_build_iter_panel.R` | Builds the unit × year panel of language shares and the asset index |
| `R/03_ipums_transmission.R` | Measures child transmission from census microdata |
| `R/04_descriptives.R` | Figures 1–3 and summary table |
| `R/05_models.R` | Fixed-effects models, robustness, heterogeneity, figure 4 |

Raw data are not included: INEGI files are large, and IPUMS microdata may not be redistributed. Only aggregated, public outputs are in this repository.

## Data citation

- Steven Ruggles, Lara Cleveland, Rodrigo Lovaton, Sula Sarkar, Matthew Sobek, Derek Burk, Dan Ehrlich, Jane Lee, and Nate Merrill. *Integrated Public Use Microdata Series, International: Version 7.7* [dataset]. Minneapolis, MN: IPUMS, 2025. https://doi.org/10.18128/D020.V7.7. Original census data produced by INEGI, Mexico.
- INEGI. *Censo General de Población y Vivienda 2000*; *II Conteo de Población y Vivienda 2005*; *Censo de Población y Vivienda 2010* and *2020*: Principales resultados por localidad (ITER).

## Selected references

Amano et al. (2014), *Proc. R. Soc. B* · Atkin (2016), *AER* · Bromham et al. (2022), *Nature Ecology & Evolution* · Clingingsmith (2014), *JHR* · de la Fuente Stevens & Pelkonen (2023), *World Development* · Kandler, Unger & Steele (2010), *Phil. Trans. R. Soc. B*. Full list in the [literature review](docs/01_literature_review.md).
