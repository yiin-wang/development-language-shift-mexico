# Does Development Erase Languages? Economic Change and Indigenous Language Shift in Mexico, 2000–2020

**Literature review and motivation (draft v0.2, December 3, 2026)**
Author: Yiin Wang, PhD student in Linguistics, University of Chicago

> Draft v0.2. Effect sizes come from abstracts or published working papers.

---

## 1. Motivation

During fieldwork in Gan-speaking communities in Jiangxi, I saw how a change in the language children speak can reshape a family conversation. Mandarin use has increased in the communities where I worked. Some younger children now speak only Mandarin and no longer speak Gan, which makes it harder for them to talk with their grandparents. This raised a question for me: **under what circumstances does learning a widely used language come with losing a language shared across generations?**

Family studies offer clues about how this happens. Wang and Curdt-Christiansen (2021) show how parents act as "medium translators" between dialect-speaking grandparents and Mandarin-speaking children in 13 three-generation families. Zou (2022) finds that in Hakka-speaking families in Guangzhou, grandparents are the main source of children's Hakka input. These studies help explain the family dynamics I observed. They leave open how *local economic change* relates to the pattern across many communities, and China has no public, repeated, small-area census data on dialect use with which to test it.

Mexico allows the question to be asked at a larger scale. Its censuses record whether residents speak an Indigenous language and whether those speakers also speak Spanish. Over the same decades, Mexico went through trade liberalization, the growth of export manufacturing, road building, and expanded schooling, and these changes reached different regions at different times. Comparing about 2,450 municipalities over time, I ask whether changes in local economic activity are associated with changes in three shares (defined in Section 5). The last of these, children's speaking ability given a parent who speaks the language, captures reported ability across generations; whether children *use* that language with their grandparents remains a question for fieldwork.

## 2. Language endangerment: scale and correlates

**Scale.** Krauss (1992) warned that a large share of the world's languages were no longer being learned by children and could disappear within a century. Fishman (1991) made intergenerational transmission in the home the central criterion of vitality, which is why transmission, not speaker counts alone, is the key outcome in modern vitality scales.

**Global correlates.** Two large comparative studies link endangerment to development:

- Amano et al. (2014) modelled extinction risk across the world's languages. GDP per capita was the most important predictor of recent decline in speaker numbers, and the risk from weak intergenerational transmission was especially high in areas with high GDP per capita.
- Bromham et al. (2022) analysed 6,511 languages with 51 predictors. Road density was among the strongest predictors of endangerment, above other indicators of development or urbanization, and more years of schooling were also associated with greater endangerment. Contact with other languages per se did not predict loss. Without intervention, they project that language loss could triple within 40 years.

**Limitation.** Both studies are cross-sectional and correlational. Richer places differ from poorer places in many fixed ways (geography, colonial history, state capacity), so a cross-sectional link between GDP and endangerment cannot separate the effect of economic change from these fixed differences. The authors present their results as associations.

**Dynamic models.** Abrams and Strogatz (2003) modelled language death as competition between two languages, driven by relative status and numbers of speakers. Kandler, Unger and Steele (2010) added bilingual speakers and fitted the model to a century of British census data on Welsh and Scottish Gaelic. The key point for this project: bilingualism can be a stable state or a transitional stage on the way to shift, and census data that separate monolingual from bilingual speakers help tell the two apart.

## 3. The economics of language

**Theory.** Lazear (1999) modelled learning a majority language as an investment: the incentive to assimilate linguistically rises with the economic value of talking to majority-language speakers, and falls as the minority community grows. Development raises that value through markets, migration, and schooling. Linguistic diversity has also been studied as a *cause* of economic outcomes (Easterly & Levine, 1997); this project asks the reverse question.

**Bilingualism versus shift.** The closest precedent is Clingingsmith (2014). Using Indian censuses from 1931 to 1961 and an instrumental-variables design, he found that industrial growth raised bilingualism, especially among local linguistic minorities, mainly through learning rather than migration. It did not change the share speaking the majority language, which suggests little assimilation: development added a language rather than replacing one, at least over thirty years. In later work, Clingingsmith (2017) found that language size and growth are essentially unrelated except for languages with fewer than about 35,000 speakers, where decline is concentrated. The open question is whether Mexico's recent development produced India-style additive bilingualism or actual shift.

**Labor-market returns.** If speaking an Indigenous language pays, families have a reason to transmit it. Chiswick, Patrinos and Hurst (2000) studied how Indigenous language skills relate to earnings in Bolivia. For Mexico, de la Fuente Stevens and Pelkonen (2023) matched bilingual Indigenous adults to Spanish-only Indigenous adults in census and household-survey data. Employment benefits were concentrated in agriculture, crafts, and other traditional occupations. Using more than 200,000 bilingual families, they also found that transmission is higher in rural areas where the local language improves employment prospects. Their working paper reports transmission separately by parents' language combination, schooling, and occupation.

This suggests a key mechanism: development that shrinks traditional occupations may lower the value of the language, and so lower transmission, even if no adult gives up their own first language.

## 4. Mexico: context and existing work

Mexico's 2003 General Law on the Linguistic Rights of Indigenous Peoples recognized Indigenous languages as national languages. The national institute for Indigenous languages (INALI, 2008) catalogued 11 language families, 68 language groups, and 364 varieties.

Census counts show why shares matter more than counts. The number of speakers aged 5+ grew by more than a third between 1990 and 2020, while their share of the population fell steadily:

| Census | Speakers aged 5+ | Share of population aged 5+ |
|---|---:|---:|
| 1990 | 5,282,347 | 7.5% |
| 2000 | 6,044,547 | 7.1% |
| 2010 | 6,695,228 | 6.7% |
| 2020 | 7,177,185 | 6.2% |

*Source: INEGI ITER national totals (computed in `R/02_build_iter_panel.R`). INEGI's 2010 narrative reports 6.8%; the denominator difference is unresolved.*

Population growth can therefore hide shift, which is one reason to use shares and transmission rates rather than counts.

Existing work on Mexico:

- **Qualitative and community studies.** Hill and Hill (1986) is the classic study of Nahuatl–Spanish contact in central Mexico. Padilla-Iglesias et al. (2021) compared two cohorts of infants about six years apart in a Yucatec Maya community after market integration. Infants in the later cohort heard less speech directed at them, and most of it was in Spanish. The authors attribute this to changes in childcare and to caregivers' beliefs about which language is harder to learn, not simply to devaluation of Maya. This is the proposed mechanism, observed at community scale.
- **Regional longitudinal study.** Nava Gómez (2015) followed five municipalities in the Valle de Toluca from 1990 to 2010 and found an inverse relationship between the region's population growth and urbanization and the maintenance of Indigenous languages. This is the closest geographic precedent, though limited to five municipalities.
- **Identity versus language.** Torres-López and Woo-Mora (2026) build long-run census series and show a widening gap between Indigenous self-identification and Indigenous language use. Language is therefore a narrower, more sensitive measure of cultural change than identity.
- **Individual returns and transmission.** De la Fuente Stevens and Pelkonen (2023), discussed above, work at the individual and household level rather than with places over time.
- **Economic shocks as research designs.** Atkin (2016) used the timing of export-factory openings across Mexican commuting zones between 1986 and 2000. He found that for every 25 export-manufacturing jobs created, one student dropped out of school at grade 9 rather than continuing to grade 12. Language was not his outcome, but the design shows that export-manufacturing growth was a large, local, well-timed shock to economic opportunity that could affect language choices through the same opportunity-cost channel.

## 5. The gap this project addresses

| Strand | What it shows | What it cannot show |
|---|---|---|
| Global comparative studies (Amano et al., 2014; Bromham et al., 2022) | Development is associated with endangerment across languages | Whether economic change *within a place* goes with decline |
| India historical study (Clingingsmith, 2014) | Industrialization raised additive bilingualism | Whether this holds in a modern setting with small languages |
| Mexico community and regional studies (Padilla-Iglesias et al., 2021; Nava Gómez, 2015) | Mechanisms in one community; growth and decline in five municipalities | Whether the pattern holds nationally |
| Mexico microdata studies (de la Fuente Stevens & Pelkonen, 2023) | Individual returns and household predictors of transmission | How local economic change moves these outcomes over time |
| Mexico identity studies (Torres-López & Woo-Mora, 2026) | Long-run gap between identity and language | Economic drivers of recent language change |

The proposed contribution is a **national comparison on stable municipal boundaries, 2000–2020**, relating local economic measures to **three language outcomes considered together**:

1. **Monolingual share:** residents aged 5+ who speak an Indigenous language but no Spanish.
2. **Speaker share:** residents aged 5+ who speak any Indigenous language.
3. **Child speaker share:** among children aged 5–14 with a co-resident parent who speaks an Indigenous language, the share who also speak one.

How to read the patterns:

- If the monolingual share falls while the speaker share holds steady, the pattern is consistent with **additive bilingualism** (as in India).
- A falling speaker share indicates **loss**.
- A falling child speaker share indicates **weaker continuity in observed families**, the earliest signal of future loss.

Migration and cohort replacement (older speakers dying, younger cohorts entering) can also move these shares, so the patterns are descriptive. Whether economic change *caused* a decline requires a separate design (Section 7).

## 6. Research questions and hypotheses

- **RQ1 (descriptive).** How did the three outcomes change across Mexican municipalities between 2000 and 2020, and where did they change fastest?
- **RQ2 (association).** Within municipalities, is faster economic growth (nighttime lights; Economic Census output and employment) associated with faster decline in each outcome, controlling for municipality and year fixed effects?
- **RQ3 (mechanism).** Is the association stronger where traditional occupations (agriculture, crafts) shrank, or where road access and schooling expanded, as the returns literature and Bromham et al. (2022) would predict?

**H1.** Economic growth is associated with a falling monolingual share (additive bilingualism).
**H2.** Economic growth is associated with a larger fall in the child speaker share than in the overall speaker share, because effects show up in children first.
**H3.** Associations are larger for smaller language groups, consistent with Clingingsmith (2017).

## 7. Methodological precedents

- **Two-way fixed effects.** Municipality fixed effects absorb stable differences such as geography and history; year fixed effects absorb national trends. Two-way fixed-effects estimates can be biased when effects differ across units and over time (de Chaisemartin & D'Haultfœuille, 2020; Goodman-Bacon, 2021; Callaway & Sant'Anna, 2021). With continuous economic measures, results will be presented as associations, with event-style checks where possible.
- **Nighttime lights.** Lights are a standard proxy for local economic activity where local GDP is unavailable (Henderson, Storeygard & Weil, 2012). A harmonized DMSP–VIIRS series is available from 1992 (Li et al., 2020).
- **Possible causal extension (phase 2).** Following Atkin (2016), exposure to export manufacturing could provide economic variation not driven by language outcomes. A shift-share version would follow Goldsmith-Pinkham, Sorkin and Swift (2020) and Borusyak, Hull and Jaravel (2022).

## 8. Significance

- **For linguistics:** moves the drivers-of-endangerment question from cross-sectional correlation to within-place change, and separates bilingualism from shift, the distinction that matters most for language survival.
- **For economics:** adds a cultural outcome to the evidence on the local effects of Mexico's development and trade integration, and tests whether Lazear's (1999) assimilation logic or Clingingsmith's (2014) additive bilingualism better fits a modern setting.
- **For policy:** if growth lowers transmission mainly where traditional occupations shrink, language policy could target those places and moments (for example, bilingual schooling or Indigenous-language jobs in public services) instead of spreading resources evenly.
- **Beyond Mexico:** the same framework could be applied to Chinese dialects if small-area data become available; Mexico provides a benchmark.

## 9. Scope and limits

- **Self-report.** Census language questions are self-reported, and stigma or pride can change answers over time. The project therefore does not rely on self-identification and also uses children's reported speaking within households.
- **Boundary changes.** The number of municipalities grew from 2,443 in 2000 to 2,469 in 2020, so units must be harmonized to stable boundaries.
- **Sampling.** The child speaker share comes from census samples (IPUMS International) and the 2015 Intercensal Survey, which are noisy in small municipalities. It will be estimated with survey weights, for larger units, or with minimum sample sizes. The 2015 survey was designed to be representative at the municipal level, but achieved precision must be checked.
- **1990.** The 1990 locality file omits about 3.9% of speakers whose Spanish ability was not specified. The main panel therefore starts in 2000; 1990 is a robustness check only.
- **Not causal (version 1).** The first version estimates associations within places. Causal claims wait for phase 2.

---

## References

- Abrams, D. M., & Strogatz, S. H. (2003). Modelling the dynamics of language death. *Nature*, 424, 900.
- Amano, T., Sandel, B., Eager, H., Bulteau, E., Svenning, J.-C., Dalsgaard, B., Rahbek, C., Davies, R. G., & Sutherland, W. J. (2014). Global distribution and drivers of language extinction risk. *Proceedings of the Royal Society B*, 281(1793), 20141574.
- Atkin, D. (2016). Endogenous skill acquisition and export manufacturing in Mexico. *American Economic Review*, 106(8), 2046–2085.
- Borusyak, K., Hull, P., & Jaravel, X. (2022). Quasi-experimental shift-share research designs. *Review of Economic Studies*, 89(1), 181–213.
- Bromham, L., Dinnage, R., Skirgård, H., Ritchie, A., Cardillo, M., Meakins, F., Greenhill, S., & Hua, X. (2022). Global predictors of language endangerment and the future of linguistic diversity. *Nature Ecology & Evolution*, 6(2), 163–173.
- Callaway, B., & Sant'Anna, P. H. C. (2021). Difference-in-differences with multiple time periods. *Journal of Econometrics*, 225(2), 200–230.
- Chiswick, B. R., Patrinos, H. A., & Hurst, M. E. (2000). Indigenous language skills and the labor market in a developing economy: Bolivia. *Economic Development and Cultural Change*, 48(2), 349–367.
- Clingingsmith, D. (2014). Industrialization and bilingualism in India. *Journal of Human Resources*, 49(1), 73–109.
- Clingingsmith, D. (2017). Are the world's languages consolidating? The dynamics and distribution of language populations. *Economic Journal*, 127(599), 143–176.
- de Chaisemartin, C., & D'Haultfœuille, X. (2020). Two-way fixed effects estimators with heterogeneous treatment effects. *American Economic Review*, 110(9), 2964–2996.
- de la Fuente Stevens, D., & Pelkonen, P. (2023). Economics of minority groups: Labour-market returns and transmission of Indigenous languages in Mexico. *World Development*, 162, 106096.
- Easterly, W., & Levine, R. (1997). Africa's growth tragedy: Policies and ethnic divisions. *Quarterly Journal of Economics*, 112(4), 1203–1250.
- Fishman, J. A. (1991). *Reversing Language Shift: Theoretical and Empirical Foundations of Assistance to Threatened Languages*. Multilingual Matters.
- Goldsmith-Pinkham, P., Sorkin, I., & Swift, H. (2020). Bartik instruments: What, when, why, and how. *American Economic Review*, 110(8), 2586–2624.
- Goodman-Bacon, A. (2021). Difference-in-differences with variation in treatment timing. *Journal of Econometrics*, 225(2), 254–277.
- Henderson, J. V., Storeygard, A., & Weil, D. N. (2012). Measuring economic growth from outer space. *American Economic Review*, 102(2), 994–1028.
- Hill, J. H., & Hill, K. C. (1986). *Speaking Mexicano: Dynamics of Syncretic Language in Central Mexico*. University of Arizona Press.
- INALI (Instituto Nacional de Lenguas Indígenas). (2008). *Catálogo de las lenguas indígenas nacionales*. Diario Oficial de la Federación, January 14, 2008.
- Kandler, A., Unger, R., & Steele, J. (2010). Language shift, bilingualism and the future of Britain's Celtic languages. *Philosophical Transactions of the Royal Society B*, 365(1559), 3855–3864.
- Krauss, M. (1992). The world's languages in crisis. *Language*, 68(1), 4–10.
- Lazear, E. P. (1999). Culture and language. *Journal of Political Economy*, 107(S6), S95–S126.
- Li, X., Zhou, Y., Zhao, M., & Zhao, X. (2020). A harmonized global nighttime light dataset 1992–2018. *Scientific Data*, 7, 168.
- Nava Gómez, G. N. (2015). Crecimiento del Valle de Toluca y su efecto en la desaparición de lenguas indígenas de 1990 a 2010: una aproximación histórico-lingüística. *Revista de Sistemas y Gestión Educativa*. Repository record: ri.uaemex.mx/handle/20.500.11799/32834. (Volume and pages to confirm.)
- Padilla-Iglesias, C., Woodward, A. L., Goldin-Meadow, S., & Shneidman, L. A. (2021). Changing language input following market integration in a Yucatec Mayan community. *PLoS ONE*, 16(6), e0252926.
- Torres-López, P. J., & Woo-Mora, L. G. (2026). New echoes of deep Mexico? Indigenous identity and its enduring imprints. Working Paper 26-009, Project on Indigenous Governance and Development, Harvard Kennedy School.
- Wang, W., & Curdt-Christiansen, X. L. (2021). Lost in translation: Parents as medium translators in intergenerational language transmission. *Current Issues in Language Planning*, 22(4), 362–382.
- Zou, C. (2022). Inter-generational language shift and maintenance: Language practice observed in Guangzhou Hakka families. *Asian Ethnicity*, 23(2), 362–376. (Published online 2020.)
