# ADR-030: One package for analysis, services and interface

Status: accepted. Date: 2026-12-09.

## Context

The repository held two R packages: `delphyr` for offline analysis and the
PostgreSQL study services, and `delphyrApp` for the English, French and German
Shiny interface, which imported `delphyr`. Both were prepared for CRAN, with
`delphyrApp` to follow only after `delphyr` had been accepted. `delphyr` is now
planned for CRAN and a Zenodo deposit; a second package would have needed its
own submission, review and release cycle for an interface that has no use
without the services.

## Decision

The owner decided to integrate `delphyrApp` into `delphyr` and to retire
`delphyrApp`.

- `delphyr` 0.2.0 contains the interface. `run_app()` keeps its name and
  arguments; it was the only export of `delphyrApp`, and no internal name
  clashed with `delphyr`.
- The interface sources are `R/app.R` and `R/app-*.R`, its tests
  `tests/testthat/test-app-*.R`, its assets `inst/app/` (`branding`, `i18n`,
  `www`, `figures`, `qa`) and its guide the vignette `synthetic-workflow`.
  The browser checks in `inst/app/qa` run only from a repository checkout;
  they and the screenshots in `inst/app/figures` are excluded from the built
  package, which keeps its installed size below 5 MB.
- 'shiny', 'bslib', 'htmltools' and 'zip' are suggested, not imported. Offline
  analysis and the services install without them. `run_app()` is the only
  entry to the interface and checks them first with `requireNamespace()`; the
  interface tests are skipped without them.
- `packages/delphyrApp` is removed from the tree. Its last state is the tag
  `delphyrApp-v0.1.0-final`, on the commit before the merge. The CTTIR
  r-universe no longer builds it.

## Consequences

- One package is checked, submitted and cited. Users replace
  `delphyrApp::run_app()` with `delphyr::run_app()`.
- Installing `delphyr` with its suggested packages is enough to serve the
  interface; the gateway image installs only `delphyr`.
- The security probes of `test-security.R` call every exported service that
  takes a repository and an actor. `run_app()` takes them too but is no
  service: it is exempt from the probes by name, a test keeps it the only
  exemption, and a PostgreSQL test checks that building it for an actor of
  another study binds no statement.
- Earlier ADRs, validation records and the browser evidence keep the package
  names and paths of their date.
- The interface uses the `delphyr` artwork. The owner retired the separate
  application artwork `delphyrApp` on the same day, in `tools/branding` and in
  the hexmakR library, so that one artwork stands for the one package.
