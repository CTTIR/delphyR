# Packages

`delphyr/` is the only R package of this repository. It contains the offline
analysis, the PostgreSQL study services and, since version 0.2.0, the Shiny
study interface (`run_app()`).

## Retired: delphyrApp

The study interface was the separate package `delphyrApp` until version 0.1.0.
It was merged into `delphyr` 0.2.0 and retired; it will not be released on its
own. Its last state is available from the Git tag
[`delphyrApp-v0.1.0-final`](https://github.com/CTTIR/delphyR/tree/delphyrApp-v0.1.0-final/packages/delphyrApp);
`git switch --detach delphyrApp-v0.1.0-final` checks it out locally.

Use `delphyr::run_app()` in place of `delphyrApp::run_app()`; its arguments
are unchanged. The [NEWS](delphyr/NEWS.md) of `delphyr` 0.2.0 lists what moved
where.
