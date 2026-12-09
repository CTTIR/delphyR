# Runs without the interface packages: it checks the guard of run_app().
test_that("the study interface names missing suggested packages", {
  expect_identical(app_packages, c("shiny", "bslib", "htmltools", "zip"))
  expect_true(check_app_packages(character()))
  expect_error(
    check_app_packages(c("stats", "delphyrMissingPackage")),
    "The study interface needs the suggested package 'delphyrMissingPackage'. Install it with install.packages(c(\"delphyrMissingPackage\")).",
    fixed = TRUE
  )
  expect_error(
    check_app_packages(c("delphyrMissingA", "delphyrMissingB")),
    "suggested packages 'delphyrMissingA', 'delphyrMissingB'. Install them",
    fixed = TRUE
  )
})
