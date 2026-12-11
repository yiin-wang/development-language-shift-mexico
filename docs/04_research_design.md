---
title: "Research Design"
subtitle: "Does Development Erase Languages? Economic change and Indigenous language shift in Mexico, 2000–2020 · v1, December 8, 2026"
---

# 1. Research questions

| | Question | Type |
|---|---|---|
| **RQ1** | How did Indigenous-language use change across Mexican municipalities between 2000 and 2020, and where did it change fastest? | Descriptive |
| **RQ2** | Comparing each municipality with itself over time, is faster growth in household living standards associated with a faster decline in Indigenous-language use? | Association (within-place) |
| **RQ3** | Does the association differ between additive bilingualism (fewer monolinguals) and loss (fewer speakers), and does it show up first in children? | Decomposition |
| **RQ4** | Is the association stronger where the local economy depended on agriculture (a traditional sector), or where Indigenous languages were the majority language? | Heterogeneity |

# 2. Hypotheses

| | Hypothesis | Based on | Test |
|---|---|---|---|
| **H1** | Growth in living standards is associated with a **lower speaker share**. | Amano et al. (2014); Bromham et al. (2022) | β < 0 for the speaker share |
| **H2** | Growth is associated with a **lower monolingual share** among the population: Spanish is added. | Clingingsmith (2014) | β < 0 for the monolingual share |
| **H3** | The association is **stronger for children** of Indigenous-speaking parents than for the population as a whole. | Fishman (1991); de la Fuente Stevens & Pelkonen (2023) | β(child share) more negative than β(speaker share), in comparable units |
| **H4** | The association is **stronger in agricultural municipalities**, where development replaces the traditional occupations that reward the language. | de la Fuente Stevens & Pelkonen (2023) | Interaction of living standards with baseline agricultural employment share |

# 3. Variables

## 3.1 Variables used in the models

| Name in data | Definition | Role | Source |
|---|---|---|---|
| `speaker` | Speakers of an Indigenous language aged 5+ ÷ population aged 5+ | **Outcome** (loss) | ITER |
| `mono` | Indigenous speakers aged 5+ who do not speak Spanish ÷ population aged 5+ | **Outcome** (bilingualism vs. monolingualism) | ITER |
| `mono_k` | Speakers who do not speak Spanish ÷ speakers with known Spanish ability | Outcome (robustness; see the composition note below) | ITER |
| `child_share` | Children aged 5–14 who speak an Indigenous language ÷ children aged 5–14 with at least one co-resident Indigenous-speaking parent (weighted) | **Outcome** (transmission) | IPUMS |
| `asset` | Average of three household shares: dwellings with a refrigerator, a washing machine, and a floor other than dirt | **Treatment**: household living standards (version 1) | ITER |
| Nighttime lights | Mean night-light intensity per unit (Li et al., 2020) | Treatment, version 2 (independent of the census) | Satellite data, to add |
| `geo2` | Municipal unit with boundaries consistent from 1960 to 2020 (IPUMS `GEO2_MX`; 2,322 units) | Unit of analysis; fixed effects | IPUMS codebook |
| `year` | 2000, 2010, 2020 (main); 2005 in robustness checks | Time; fixed effects | |
| `pop5` | Population aged 5+ | Regression weight | ITER |
| `ent` | State | Clustering (robustness) | ITER |
| `base_speaker` | Speaker share in 2000 | Sample definition; moderator (RQ4) | ITER |
| `base_primary` | Share of employed people working in agriculture, livestock, forestry or fishing in 2000 | Moderator (H4) | ITER 2000 |

## 3.2 Raw census variables

| Concept | 2000 | 2005 | 2010 | 2020 |
|---|---|---|---|---|
| Population 5+ | `P5_MAS` | `P_5YMAS` | `P_5YMAS` | `P_5YMAS` |
| Indigenous speakers 5+ | `P5_HLI` | `P5YMAHLI` | `P5_HLI` | `P5_HLI` |
| … not speaking Spanish | `P5_HLIYNE` | `P5YMALINE` | `P5_HLI_NHE` | `P5_HLI_NHE` |
| … also speaking Spanish | `P5_HLIYE` | `P5YMALIES` | `P5_HLI_HE` | `P5_HLI_HE` |
| Occupied private dwellings | `VIVPARHAB` | `VIVPARHA` | `VIVPAR_HAB` | `VIVPARH_CV` |
| … with refrigerator | `VP_REFRI` | `VPH_REFR` | `VPH_REFRI` | `VPH_REFRI` |
| … with washing machine | `VP_LAVAD` | `VPH_LAVA` | `VPH_LAVAD` | `VPH_LAVAD` |
| … with non-dirt floor | `VP_PISDES` | `VPH_PIDT` | `VPH_PISODT` | `VPH_PISODT` |
| Employed / in primary sector | `POCUPADA` / `POCUSECP` | | | |

## 3.3 IPUMS variables for the transmission measure

| Variable | Use |
|---|---|
| `YEAR`, `GEO2_MX` | Year and municipal unit |
| `PERWT` | Person weight |
| `AGE` | Children aged 5–14 |
| `SPEAKIND` | Child speaks an Indigenous language (codes 1–3 = yes, 4 = no; 0, 8, 9 excluded) |
| `SPEAKIND_MOM`, `SPEAKIND_POP` | Mother's / father's language (attached by IPUMS) |
| `YRSCHOOL_MOM`, `YRSCHOOL_POP` | Parents' schooling (control in child-level models) |

# 4. Models

## 4.1 Main model: two-way fixed effects

$$
Y_{mt} = \beta \, \text{Assets}_{mt} + \alpha_m + \gamma_t + \varepsilon_{mt}
$$

- $Y_{mt}$: an outcome (speaker, monolingual or child share) in municipal unit $m$ in year $t$.
- $\text{Assets}_{mt}$: the living-standards index (0 to 1).
- $\alpha_m$: **municipality fixed effects**. They absorb everything constant about a place: geography, remoteness, history, baseline urban status.
- $\gamma_t$: **year fixed effects**. They absorb nationwide changes: national policy, census question changes, national trends.
- $\beta$: how much the outcome changes when a municipality's living standards rise, relative to its own average and to the national trend. A 10-point rise in the index changes $Y$ by $0.1\beta$.
- **Weights:** population aged 5+, so results describe the average *person*, not the average municipality. Unweighted results are shown as robustness checks.
- **Standard errors:** clustered by municipal unit, because errors are correlated within a place over time. Clustering by state is a robustness check.

## 4.2 Long difference

$$
\Delta Y_{m} = \beta \, \Delta \text{Assets}_{m} + \delta_{s} + u_m, \qquad \Delta = 2020 - 2000
$$

Uses only the 20-year change, with state fixed effects $\delta_s$ (each state's own trend). This checks whether the main result depends on short-run noise.

## 4.3 Heterogeneity (RQ4, H4)

$$
Y_{mt} = \beta_1 \text{Assets}_{mt} + \beta_2 \, (\text{Assets}_{mt} \times \text{HighAgri}_m) + \alpha_m + \gamma_t + \varepsilon_{mt}
$$

$\text{HighAgri}_m$ = 1 if the 2000 agricultural employment share is above the median. $\beta_2 < 0$ supports H4. The same design is used with baseline Indigenous share.

## 4.4 Child-level model (transmission, phase 1b)

$$
\text{Speaks}_{imt} = \beta \, \text{Assets}_{mt} + \theta' X_{imt} + \alpha_m + \gamma_t + \varepsilon_{imt}
$$

A linear probability model for child $i$ with at least one Indigenous-speaking parent, with controls $X$ such as both-parents-speak, parents' schooling, age and sex. Parents' schooling is measured before the child's language outcome, so it is a confounder; the child's own schooling could be a mechanism and is excluded (no "bad controls").

## 4.5 What β does and does not mean

- **It is an association within places**, not a causal effect. Fixed effects remove constant differences between places, but not changes that happen at the same time as growth, such as a new road that raises living standards *and* brings Spanish-speaking contact.
- **Reverse causality is possible**: language shift could itself change household incomes.
- **Composition**: migration changes who lives in a place. If Spanish-speaking migrants move into growing towns, the speaker share falls even if no one changes language.
- **Phase 2** adds variation that is not driven by local language, such as exposure to export manufacturing (Atkin, 2016), using a shift-share design.

**Composition note on `mono_k`.** If bilingual speakers stop reporting the Indigenous language, they leave the "speaker" group, and the monolingual share *among speakers* rises mechanically. So `mono` (over the whole population) is the main monolingual measure, and `mono_k` is only a robustness check.

# 5. Significance

- **For linguistics:** moves the question of what drives language endangerment from comparisons *between* places (correlational, Amano et al. 2014; Bromham et al. 2022) to change *within* places over twenty years, and separates adding Spanish from losing the Indigenous language.
- **For economics:** adds a cultural outcome to evidence on the local effects of Mexico's development, and tests whether Lazear's (1999) assimilation logic or Clingingsmith's (2014) additive bilingualism fits better.
- **For policy:** if declines concentrate where agriculture gives way to other work, language programs (bilingual schooling, Indigenous-language public services) can be targeted at those places and moments.
- **Methodologically:** builds a reproducible 2000–2020 municipal panel on consistent boundaries, linked to census microdata, which other researchers can reuse.
- **Beyond Mexico:** offers a framework for Chinese dialects if small-area data become available.
