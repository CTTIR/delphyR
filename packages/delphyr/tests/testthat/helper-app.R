# The study interface needs the packages that delphyr only suggests (see
# app_packages). Its test files start with this check, so that they are
# skipped, not failed, where one of those packages is not installed.
skip_if_app_packages_missing <- function() {
  for (package in app_packages) skip_if_not_installed(package)
}
