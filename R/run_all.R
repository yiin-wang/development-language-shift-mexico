# run_all.R
# Runs the whole pipeline in order. Open mexico-language-shift.Rproj in RStudio,
# then: source("R/run_all.R")
# Expected run time: ~1 minute for steps 01-02 and 04-05; 5-15 minutes for step 03 (IPUMS).

steps <- c("R/01_build_crosswalk.R",
           "R/02_build_iter_panel.R",
           "R/03_ipums_transmission.R",
           "R/04_descriptives.R",
           "R/05_models.R")

for (s in steps) {
  message("\n==== ", s, " ====")
  t0 <- Sys.time()
  source(s, echo = FALSE)
  message("done in ", round(difftime(Sys.time(), t0, units = "mins"), 1), " min")
}
writeLines(capture.output(sessionInfo()), "output/session_info.txt")
message("\nAll steps finished. Check output/figures and output/tables.")
