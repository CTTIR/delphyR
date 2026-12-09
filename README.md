# delphyR <picture class="cttir-readme-logo"><source class="cttir-logo-dark-source" media="(prefers-color-scheme: dark)" srcset="packages/delphyr/man/figures/logo-with-name-dark.png" /><img src="packages/delphyr/man/figures/logo-with-name.png" align="right" alt="delphyr logo" width="120" height="139" /></picture>

<!-- badges: start -->
[![R-CMD-check](https://github.com/CTTIR/delphyR/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main&event=push)](https://github.com/CTTIR/delphyR/actions/workflows/R-CMD-check.yaml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
<!-- badges: end -->

**A traceable workflow for round-based Delphi studies.**

delphyR is the R package `delphyr`: independent offline analysis,
transactional PostgreSQL services and a multilingual Shiny workspace for them
(`run_app()`). Study teams can
review instruments, collect explicitly submitted ratings, freeze rounds, prepare
feedback, and reproduce the resulting analysis outside the application.
Consensus classification, descriptive change, and human item decisions remain
separate. The interface supports English, German, and French, with English as the default;
package guides are English. Scientific wording retains its authored language.

**Development software, using synthetic data only.** Local checks are not a
production release or scientific validation. The current evidence and remaining
gates are recorded in [implementation status](docs/IMPLEMENTATION_STATUS.md).
Version 0.2.0 is prepared for a first CRAN submission. It includes the
interface that was the separate package `delphyrApp` until 0.1.0; that package
is retired, see [packages/README.md](packages/README.md).

The 0.0.2 maintenance changes and verification are recorded in the
[31 October audit](docs/validation/2026-10-31-maintenance.md). New scientific
hashes preserve double precision and carry a `v2:` prefix; see the
[hash compatibility contract](docs/hash-contract.md) before integrating a
consumer that assumes an unprefixed digest.

## Install and analyse

The repository contains one package. Offline analysis needs neither a running
Shiny application nor a PostgreSQL server; the Shiny interface needs the
suggested packages shiny, bslib, htmltools and zip.

```r
# install.packages("remotes")
remotes::install_github("CTTIR/delphyR", subdir = "packages/delphyr",
                        build_vignettes = TRUE)

library(delphyr)
snapshot <- demo_snapshot()
analysis <- analyse_round(snapshot)
analysis$decisions
analysis$denominators
analysis$missingness

feedback <- prepare_feedback(analysis)
validate_feedback(feedback)
```

The example has ten valid ratings: seven in the agreement range, one in the
disagreement range, and two between them. The empty second panel group remains
visible as `insufficient_data`. `demo_snapshot()` explicitly uses a pooled rule;
`demo_protocol()` instead requires adequate results in every designated group.
The demonstration thresholds are examples, not methodological recommendations.

From a local checkout:

```sh
Rscript -e 'remotes::install_deps("packages/delphyr", dependencies = TRUE)'
R CMD INSTALL packages/delphyr
```

The repository is named `delphyR`; the R package is loaded as `delphyr`. Open the
worked guide with `vignette("offline", package = "delphyr")` after installing
with built vignettes. A direct `R CMD INSTALL` of the source directory does not
build its HTML vignette.

## Run the local application

The application demonstration uses synthetic accounts and loopback addresses.
It requires Docker and R. Bootstrap installs missing or outdated declared
dependencies into `.R-library` and uses the exact roxygen2 version recorded by
the package. An archived roxygen2 version is built from source and requires
a compiler toolchain. Other dependencies may use newer CRAN releases;
`renv.lock` records the tested set. Run these commands from the repository root:

```sh
Rscript scripts/bootstrap.R
docker compose -f deploy/compose.dev.yaml up -d
Rscript scripts/configure-dev-role.R
Rscript scripts/worker.R
```

In separate terminals, start the manager and a synthetic panel session:

```sh
Rscript scripts/start-demo.R manager
Rscript scripts/start-demo.R 1 3850
```

Open <http://127.0.0.1:3849> for the manager and
<http://127.0.0.1:3850> for the first panel account. Review and open the prepared
round as manager. The panel account records consent, rates each item (responses
are saved automatically and confirmed per field), and explicitly submits. Close and freeze the round before requesting analysis.
The separate worker processes analysis, exports, and approved local message receipts.

Each demo instance uses one fixed server identity. Session-specific repository
and identity factories are available for trusted hosts; they do not themselves
implement a login system. Behind a local OIDC gateway (Keycloak, OAuth2 Proxy,
nginx) the directly served application was qualified with one, two and three
application processes, session lifetimes and sign-out
([authentication](docs/authentication.md)). One process serves about eight
people rating at the same time ([load qualification](docs/load.md)). The stock
Shiny Server OSS identity-header path and production deployment remain
unqualified.


For a synthetic recovery rehearsal on macOS, use the native PostgreSQL 17
utilities and select the loopback source explicitly:

```sh
DELPHYR_RESTORE_BACKEND=native \
DELPHYR_PG_BIN="/absolute/path/to/postgresql-17/bin" \
DELPHYR_RESTORE_SOURCE_PORT=55439 \
DELPHYR_RESTORE_SOURCE_DB=delphyr \
scripts/restore-check.sh
```

The [recovery runbook](docs/runbooks/backup-and-restore.md) covers prerequisites,
export-file verification and the separate native-Linux Docker mode. The native
restore instance uses a private Unix socket with TCP disabled.

## Study workflows

- **Panel:** no preselected rating, automatic saving with per-field commit
  confirmation, revision conflict checks, long rounds in blocks with an
  overview, keyboard operation, deliberate submission and a durable receipt.
  Released feedback includes only the participant's own previous responses
  alongside approved aggregates.
- **Management:** study creation from a reviewed protocol, study information,
  staff rights, exact instrument review with readiness findings, round
  transitions, future-round protocol amendments, queued analysis and exports,
  item decisions, reviewed feedback releases, documentation and history.
- **Editorial review:** preserved originals, separate redactions or summaries,
  independent review, theme coding, and version-specific item lineage.
- **Coordination:** contact CSV previews with blocking duplicate review and
  unbound invitation drafts; exact campaign previews with local database sink
  receipts. No external email is sent.

Invitations bind one explicitly approved issuer/subject account. Coordinators
register that account, issue a single-use invitation and pass on a one-time
hand-over code; the invited person confirms acceptance after verified sign-in.
Importing an address does not create an account or grant study access.

## Data and reproducibility

Valid ratings form the agreement denominator. Missing responses, abstention, and
inability to judge are reported separately. Quartiles use type 7; consensus rules
use unrounded proportions. Changed item meanings require an explicit
comparability decision.

Private exports are separated by profile and right: pseudonymised research data
of all frozen rounds, an aggregated summary with small-cell suppression, the
audit trail, and contact data under its own right. Research exports contain the
frozen snapshots, protocol versions, analyses, comparisons between rounds,
decisions, lineage and reviewed qualitative records, and can be reproduced
offline. They exclude qualitative originals, unreleased redactions and account
mappings. Pseudonyms are not anonymous identifiers. No public release is produced.

When Quarto is installed, the worker renders a fixed package template. Author
information comes from the versioned study documentation; a topic without an
entry stays explicitly undocumented. An absent optional runtime
selects a labelled basic HTML fallback; an actual render failure fails the job.
The manifest records the renderer and checksums every delivered file.

## Guides and verification

- [Core package](packages/delphyr/README.md) and [offline vignette](packages/delphyr/vignettes/offline.Rmd).
- [Study interface](packages/delphyr/README.md#study-interface), [workflow vignette](packages/delphyr/vignettes/synthetic-workflow.Rmd) and [browser evidence](packages/delphyr/inst/app/qa/README.md).
- [User guide](docs/user-guide.md), [operations](docs/operations.md), and [reporting](docs/reporting.md).
- [Protocol amendments](docs/protocol-amendments.md), [panel import](docs/panel-import.md),
  [participation](docs/participation.md), and [synthetic communications](docs/communications.md).
- [Authentication](docs/authentication.md), [invitations](docs/invitations.md),
  [roles and rights](docs/roles-and-rights.md), [audit trail](docs/audit.md),
  [security](docs/security.md).
- [Load qualification](docs/load.md), [runbooks](docs/runbooks/README.md),
  [governance material](docs/governance/README.md), and the
  [release report](docs/validation/2026-10-03.md).

Some detailed implementation documents and the historical specification remain
in German. Current code and verified status take precedence over historical
examples of planned interfaces.

```sh
Rscript scripts/demo-e2e.R
DELPHYR_TEST_DB=true Rscript scripts/integration.R
Rscript scripts/check-packages.R
```

The two-round service demonstration is independent of the interface. Database
tests require explicit opt-in and create only synthetic fixtures. Each
technical gate of P1 has its evidence on synthetic data; the acceptance
decision, institutional approvals, a test with assistive technology and
production operation remain open, see the
[implementation status](docs/IMPLEMENTATION_STATUS.md).

## Contributing and licence

Use synthetic examples and preserve existing study evidence. `admin/` remains
local and ignored; credentials, real participant data, local libraries, and
private exports must not enter Git. This project is licensed under the
[MIT License](LICENSE), copyright Raban Heller.

## Use of LLM tools

Where applicable, LLM tools were used for narrowly defined, non-authorial tasks:
copyediting, prose refinement, Markdown/LaTeX formatting, boilerplate scaffolding
(such as CI configurations and build scripts), and code refactoring. Tools included
[Chat AI](https://kisski.gwdg.de/leistungen/2-02-llm-service/), the KISSKI
(GWDG) service, and self-hosted **Mistral Small (24B, Apache-2.0)** served through
a local **vLLM architecture** on an Ubuntu Linux workstation with Intel
processors and NVIDIA GPUs. Self-hosted use also includes models that were
further trained (fine-tuned) or weight-edited in-house for specific tasks.
All self-hosted models ran locally, with no data sent to third parties.

All scientific claims, methodological choices, analyses, interpretations and
conclusions remain the authors' own. Where applicable, LLM-generated material
must be reviewed and revised before inclusion, and references must be verified
against their DOI, arXiv ID or ISBN.

Local software setup: vLLM with Python/PyTorch, plus R and RStudio.

## Package branding

The `delphyr` package identity and the artwork of its application (branding
identity `delphyrApp`) use the CTTIR Coder Edition v5 v3.1. Their editable R
source and reproduction commands are in
[tools/branding](https://github.com/CTTIR/delphyR/tree/main/tools/branding).
