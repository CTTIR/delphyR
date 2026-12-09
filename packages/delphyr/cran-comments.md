## Submission

This is a new submission. Version 0.2.0 includes the optional 'shiny' study
interface, `run_app()`, that was prepared as the separate package
'delphyrApp'; that package has been retired and will not be submitted.

## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE
  Maintainer: 'R. Heller <raban.heller@uni-ulm.de>'
  New submission

  This is the expected note for a first submission.

## Test environments

* local: macOS 27.0.1 (aarch64-apple-darwin), R 4.6.1,
  `R CMD check --as-cran --no-manual` on the built tarball of 0.2.0; the
  tests also ran without the suggested interface packages. The PDF manual
  (TinyTeX, TeX Live 2026) and the HTML manual validation (HTML Tidy 5.8.0)
  were last run for 0.1.0.
* GitHub Actions (r-lib/actions v2, `--as-cran`) on every push and pull
  request: ubuntu-latest (R devel, release, oldrel-1), macos-latest
  (R release), windows-latest (R release).
* GitHub Actions, ubuntu-latest (R release) with a PostgreSQL 17 service:
  the database, recovery and report-rendering tests that are opt-in.

## Notes

* Offline analysis, the runnable examples and the vignettes use synthetic
  data and need neither a database nor network access; they write only to
  `tempdir()`. The workflow vignette of the study interface shows code
  without running it.
* The study services work on a PostgreSQL database. Their examples are
  wrapped in `\dontrun{}` because they need a running PostgreSQL server
  prepared with `migrate_repository()`; each example says so in a comment.
* Tests that need a PostgreSQL server run only when explicitly enabled with an
  environment variable; tests that render reports with the external 'Quarto'
  program are skipped on CRAN and when 'Quarto' is not installed.
* 'RPostgres' (Suggests) is needed only to connect to a study database.
* 'shiny', 'bslib', 'htmltools' and 'zip' (Suggests) are needed only for the
  study interface. `run_app()`, its only entry point, checks them with
  `requireNamespace()` and stops with an error naming the missing packages.
  Its example runs only in interactive sessions with 'shiny' installed. The
  interface tests exercise the 'shiny' modules with `shiny::testServer()` and
  in-memory service doubles, need no database or network access, and are
  skipped when one of these packages is not installed.
