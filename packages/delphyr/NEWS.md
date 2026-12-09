# delphyr 0.2.0

* The study interface, until now the separate package `delphyrApp`, is part
  of `delphyr`. `delphyrApp` is retired and will not be submitted to CRAN;
  its last state, 0.1.0, is kept in the Git tag `delphyrApp-v0.1.0-final`.
* `run_app()` keeps its name, arguments and behaviour. Replace
  `delphyrApp::run_app()` with `delphyr::run_app()` or `run_app()` after
  `library(delphyr)`; no other function was exported by `delphyrApp`, and no
  function name clashed, so nothing was renamed.
* 'shiny', 'bslib', 'htmltools' and 'zip' are suggested, not imported, so
  offline analysis and the study services install without them.
  `run_app()` checks them first and names any that are missing. The
  interface tests are skipped where they are not installed.
* The interface sources are `R/app.R` and `R/app-*.R`, its tests
  `tests/testthat/test-app-*.R`. Its branding, translations, screenshots and
  browser checks moved from `inst/` of `delphyrApp` to `inst/app/` (`branding`,
  `i18n`, `www`, `figures`, `qa`). The browser checks need a repository
  checkout; they and the screenshots are left out of the built package. The
  workflow vignette is now
  `vignette("synthetic-workflow", package = "delphyr")`.
* The interface header and browser icon show the delphyr logo. The separate
  application artwork of `delphyrApp`, the delphyr motif inside an
  application window, is retired.
* The changes of `delphyrApp` up to 0.1.0 are in `packages/delphyrApp/NEWS.md`
  at that tag.

# delphyr 0.1.0

* First version prepared for CRAN. The Description is written in full
  sentences, the documentation language is declared (`Language: en-GB`),
  optional system software (PostgreSQL, Quarto) is listed under
  `SystemRequirements`, and the maintainer's ORCID is recorded.
* The package has its own `NEWS.md` and spelling word list; earlier changes
  were recorded jointly for `delphyr` and `delphyrApp` (below).
* The offline vignette is titled "Analysing two Delphi rounds offline".
* `render_study_report()` passes the session's library paths to 'Quarto'
  through `R_LIBS` (set and restored around the call) instead of
  `system2(env = )`, which does not work for 'Quarto' on Windows.
* Without a configured log sink, technical log entries are written to
  standard error as messages, so `suppressMessages()` silences them.
* Two synthetic exports are bundled in `inst/extdata`; the examples of
  `reproduce_export()` and `reproduce_study_export()` verify them without a
  database. The examples of the database services are complete and say in
  one line why they are not run.
* `demo_snapshot()` refuses empty or non-numeric `values` and `groups` of
  another length with `DEL_VALIDATION` (path `values` or `groups`) instead of
  an unstructured `data.frame()` error; one group can be given for everyone.
* The `README.md` of a round export is written in English like the
  study-level exports and in plain ASCII, so that the bytes recorded in the
  manifest no longer depend on the locale of the worker. The bundled
  `example-round-export` carries the new text and checksum.
* The help pages are written with Markdown (`Roxygen: list(markdown = TRUE)`):
  code such as `suppressMessages()` is set as code instead of showing literal
  backticks. `?delphyr` gives an overview of the package.
* The reference index of the site groups the 129 exported functions by task,
  each group with a one-line description, in English.
* `README.md` shows the status of `R CMD check` and the licence as badges.
* The help pages, README and vignette use British spelling (authorised,
  enrolment, organisation, panellist). Function, argument and column names
  such as `enroll_panel()`, `enrollment_id` and `panelist_id` are unchanged.

# delphyr 0.0.2

- Show the logos in the new consensus and ideation colour (plum `#91617B`),
  shared with brainwritR; `tools/branding/render.R` recolours the approved hexmakR
  masters and keeps the name outlines.
- Preserve full numeric precision in protocol persistence, downloads, amendment
  review and scientific content hashes. New hashes use the `v2:` contract;
  existing unprefixed hashes retain their original verification contract.
- Read and reproduce legacy snapshots and feedback without rewriting immutable
  records. Legacy command receipts retain their original precision limitation.
- Reject rating categories outside R's nonmissing integer range before coercion;
  calculate differences without integer overflow and refuse paired comparisons
  between different study codes.
- Apply small-cell suppression to the final-item classifications in summary
  exports as well as the corresponding statistics.
- Preserve exact consensus thresholds in the protocol displayed by both HTML
  report templates, and render successfully through macOS temporary-directory
  aliases.
- Check dependency versions during bootstrap, including the recorded roxygen2
  version, and align the dependency record with the qualified runtime.
- Rehearse recovery with native PostgreSQL on macOS, short private socket
  paths, UTC comparison sessions and verification appropriate to each export
  profile.

# delphyr 0.0.1

- Validated protocols, explicit missingness, and independent round analysis.
- PostgreSQL services with revisions, retry receipts, consent, and authorization.
- Immutable snapshots and approved feedback with the participant's own prior answers.
- Durable jobs and private numeric research exports reproducible offline.
- English, French, and German Shiny interface, initially English, with confirmed saves and conflict handling.
- Versioned protocol amendments with immutable reasons and history.
- Editorial review and campaign approval in the permission-filtered Shiny interface.
- Quarto reports, private export supplements, and combined study artifact recovery.
- Gateway identity resolution and a separate database connection for each session.
- Panel CSV import with duplicate review and an atomic approval receipt.
- Account-bound single-use token services, synthetic withdrawal, and group history.
- Permission-filtered navigation and tested connection-loss/recovery indicators.
- English package guides and executable offline analysis vignette; authored study content retains its language.
- Invitation issuance, account onboarding and confirmed acceptance in the interface, with a one-time hand-over code.
- Automatic saving of settled responses with per-field commit confirmation, deliberate conflict resolution and retry-safe keys.
- Round readiness findings that block approval or opening, exact instrument review, withdrawal of unopened round candidates and explicit enrollment of late panel members.
- Audit trail with rationale and a History view; versioned author-supplied study documentation; explicit comparability decisions for revised items.
- Study-level export profiles (research, summary, audit, contacts) with separate rights, a study report across rounds, offline reproduction and a participant feedback download.
- Study creation from a reviewed protocol, study information, staff rights, the pseudonymous panel and item decisions in the interface; a study always keeps one manager.
- Exploratory free-text rounds: answers become sources, feedback takes qualitative content only from independently released versions, and released feedback is corrected by a new version.
- Approved send times, quiet hours and reminder limits for campaigns; a provider adapter contract; documented human resolution of uncertain deliveries; a status view of background work.
- A technical log of fixed tokens (`log_event()`, `log_operation()`), a reference in every failure message, one limit for every recorded rationale and a size limit for stored protocols.
- Rounds of specification size: a direct, hash-compatible canonical form for tables, column-wise snapshot validation, previous answers read per participant, and reports that render large tables. Study text in a report can no longer become a link or an image.
- The questionnaire of a long round is shown in blocks with an overview before submission; ratings use the browser's own list control.
- `change_round_deadline()` and its interface: an unopened round takes any future deadline, an open round can only be extended, a closed round is not reopened.
- `get_system_status()`, worker heartbeats, `remove_expired_artifacts()`, `get_retention_report()`, `scripts/status.R`, `scripts/artifact-cleanup.R`, runbooks and governance templates.
- `hold_pending_messages()` and `scripts/hold-messages.R`: after a restore, messages that waited for delivery are held for the coordinator's decision. The restore rehearsal now also uses the restored database through the services.
- `run_app(sign_out_url = )`: a sign-out link that ends every session of the account in the process. An expired sign-in is named as such. A process serves the files of its page from its start, so that several processes work behind one gateway.
- The list of rounds starts with the round that is due; the focus moves to the heading of a newly shown block; the display of a chosen file has a name; long checksums wrap on narrow screens.
- Fixed: the management section of a study without any round failed to render, and an input that was not ready could show a failure message.
- Load qualification with 50 browser sessions on a round of specification size, and a gateway qualification with one, two and three application processes, session lifetimes and sign-out.

This is a development version using synthetic data, not acceptance of the complete P1 platform.

- Align the dolphin hex sticker with the CTTIR badge family: restrained flat illustration, petrol borders, dark green background and an external monospaced wordmark.
