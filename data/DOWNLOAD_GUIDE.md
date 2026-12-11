# Download guide

The raw files are not in this repository. Download them in a browser as described below. Step 1 is enough to run scripts 01, 02, 04 and most of 05.

Rules: keep original file names, do not open and re-save CSVs in Excel (it can corrupt accents and leading zeros in codes), and unzip next to the zip.

## Step 1 · ITER locality files, national (priority)

For each year, open the census program page on inegi.org.mx, go to the **Datos abiertos** (open data) or **Descarga** section, and download **"Principales resultados por localidad (ITER)"**, national level (*Estados Unidos Mexicanos* / all states), in **CSV**, plus the **descriptor (diccionario) PDF**.

| Year | Program page (navigate from here) | Save to |
|---|---|---|
| 2000 | inegi.org.mx/programas/ccpv/2000/ | `data/raw/iter/2000/` |
| 2005 | inegi.org.mx/programas/ccpv/2005/ (Conteo) | `data/raw/iter/2005/` |
| 2010 | inegi.org.mx/programas/ccpv/2010/ | `data/raw/iter/2010/` |
| 2020 | inegi.org.mx/programas/ccpv/2020/ | `data/raw/iter/2020/` |

If a national file is not offered, download all 32 state files for that year into the same folder. INEGI's SCITEL tool (inegi.org.mx/app/scitel/) is a fallback.

Check: the 2020 CSV should have columns `ENTIDAD`, `MUN`, `LOC`, `P5_HLI`, `P5_HLI_NHE`.

## Step 2 · 2015 Intercensal Survey, municipal tables

From inegi.org.mx/programas/intercensal/2015/, download the municipal **tabulados** for "Lengua indígena" (all states). Save to `data/raw/intercensal_2015/`.

## Step 3 · IPUMS International extract 

Register for a free account at international.ipums.org, then build the extract:

1. **SELECT DATA → Select Samples:** untick "default sample from each country", then tick Mexico **1990, 2000, 2010, 2015, 2020**.
2. **Variables** (use the menus or the search box; household variables COUNTRY, YEAR, SAMPLE, SERIAL, HHWT, PERNUM, PERWT are added automatically):
   - Geography: `GEO1_MX`, `GEO2_MX`, `URBAN`
   - Family links: `MOMLOC`, `POPLOC`, `RELATE`
   - Person: `AGE`, `SEX`, `SPEAKIND`, `INDIG`, `EDATTAIN`, `YRSCHOOL`, `LIT`, `SCHOOL`, `EMPSTAT`, `OCCISCO`, `INDGEN`, `MIGRATE5`
   - Plus the Mexico-specific language variable (search "language"; e.g. `LANGMX`) if offered
3. **Attach characteristics:** on the cart page, for `SPEAKIND` and `YRSCHOOL`, tick **Mother** and **Father**. IPUMS then adds the parents' answers to each child's record (e.g. `SPEAKIND_MOM`).
4. **Create extract:** data format **Fixed-width (.dat)**, structure **Rectangular (person)**, no case selection. Add a description: "Mexico language transmission v1".
5. When the email arrives, download **both** the `.dat.gz` file and the **DDI codebook (.xml)** into `data/raw/ipums/`. Expect a large file (likely 1–3 GB compressed).

**License:** IPUMS microdata must not be redistributed or shared. Keep the extract on your own computer; only aggregated outputs belong in a public repository.

## Later (not needed now)

- Municipal boundaries (Marco Geoestadístico) → `data/raw/boundaries/`
- Economic Census municipal data via SAIC → `data/raw/econ_census/`
- Nighttime lights (figshare DOI 10.6084/m9.figshare.9828827.v5) → `data/raw/nightlights/`

