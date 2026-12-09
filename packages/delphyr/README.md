# delphyr <picture class="cttir-readme-logo"><source class="cttir-logo-dark-source" media="(prefers-color-scheme: dark)" srcset="man/figures/logo-with-name-dark.png" /><img src="man/figures/logo-with-name.png" align="right" alt="delphyr logo" width="120" height="139" /></picture>

<!-- badges: start -->
[![R-CMD-check](https://github.com/CTTIR/delphyR/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main&event=push)](https://github.com/CTTIR/delphyR/actions/workflows/R-CMD-check.yaml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
<!-- badges: end -->

**Reproducible Delphi analysis, independent of the application.**

`delphyr` validates protocols and response scales, analyses frozen round data,
provides transactional study services and an optional English, French and
German Shiny interface for them. Offline analysis runs without Shiny or a
database. Study services use PostgreSQL.

Version 0.2.0 is prepared for a first CRAN submission. It includes the study
interface that was the separate package `delphyrApp` until version 0.1.0. It is
development software for synthetic studies, not a production qualification or
a validation of a study's scientific choices.

## Install and start

```r
# install.packages("remotes")
remotes::install_github("CTTIR/delphyR", subdir = "packages/delphyr",
                        build_vignettes = TRUE)

library(delphyr)
analysis <- analyse_round(demo_snapshot())
analysis$decisions
analysis$denominators
analysis$missingness
```

The synthetic snapshot explicitly uses pooled consensus. The complete demo
protocol instead requires adequate results in all designated groups. Example
thresholds are not recommendations. Missing responses are not zero ratings.

## Follow the worked example

```r
vignette("offline", package = "delphyr")
```

The [offline vignette](https://github.com/CTTIR/delphyR/blob/main/packages/delphyr/vignettes/offline.Rmd) executes two-round analysis,
contrasts group rules, reports missingness, checks comparability, and prepares
suppressed feedback. A feedback draft still needs a reviewed release before
participant use.

`reproduce_export(path)` verifies a previously obtained private round export
and recomputes its analysis without the application or Quarto;
`reproduce_study_export(path)` does the same for every round of a study-level
research export and for the comparisons between rounds. Exports do not include
qualitative originals or account mappings; they are not automatically suitable
for public release.

## Study interface

![Synthetic panel workspace](man/figures/panel-desktop.png)

`run_app()` builds the Shiny application for panel responses, round
management, editorial review and coordination. It needs the suggested packages
shiny, bslib, htmltools and zip; install them together with `delphyr`:

```r
install.packages(c("shiny", "bslib", "htmltools", "zip"))
```

The [repository guide](https://github.com/CTTIR/delphyR/blob/main/README.md#run-the-local-application) provisions the
synthetic PostgreSQL fixture and starts a separate worker. With a repository
and actor already resolved by trusted server code:

```r
app <- delphyr::run_app(repo, actor, language = "en")
shiny::runApp(app, host = "127.0.0.1", port = 3838)
```

A fixed actor is shared by every session of that demo instance. A trusted host
can instead use `actor_factory(session, repo)` and `repo_factory()` for separate
session identities and connections. Browser fields and URL parameters never
establish identity or authority. Responses are saved shortly after each change,
shown as saved only once committed, and submitted deliberately for a durable
receipt. The interface offers English, German and French, with English as the
default; it does not translate scientific text.

The [workflow vignette](https://github.com/CTTIR/delphyR/blob/main/packages/delphyr/vignettes/synthetic-workflow.Rmd) describes the
panel, management, editorial and coordination workflows; the
[browser evidence](https://github.com/CTTIR/delphyR/blob/main/packages/delphyr/inst/app/qa/README.md) records the local checks.

## Study services

The [repository guide](https://github.com/CTTIR/delphyR/blob/main/README.md) covers the local PostgreSQL environment,
worker, application, and verification commands. Services recheck identity,
study membership, capability, and state. Save receipts follow database commits;
submitted revisions and released scientific records remain traceable.

Panel imports create unbound drafts. Synthetic invitation acceptance requires
explicit approval of an existing issuer/subject identity. Campaigns produce only
local sink receipts. These boundaries do not qualify real recruitment,
external messages, or production identity infrastructure.

See [implementation status](https://github.com/CTTIR/delphyR/blob/main/docs/IMPLEMENTATION_STATUS.md) for executed
checks and remaining acceptance gates. Licensed under the [MIT License](https://github.com/CTTIR/delphyR/blob/main/LICENSE).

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
