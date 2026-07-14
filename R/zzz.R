.onAttach <- function(libname, pkgname) {
  packageStartupMessage(
    sprintf(
      "(C) 2026. AraTools version %s \n Rafael Navas",
      utils::packageVersion(pkgname)
    )
  )
}
