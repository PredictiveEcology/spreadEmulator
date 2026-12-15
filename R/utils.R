## One BLAS thread (or `threads`) until the calling function returns. A fork inherits the parent's OpenBLAS thread
## pool, so forked evaluations each ran many threads; the GP fits take a few (`gpThreads`, emulatorDefaults()).
## The same as fireSense_spreadFit's localSingleThreadBLAS().
localSingleThreadBLAS <- function(envir = parent.frame(), threads = 1L) {
  previous <- RhpcBLASctl::blas_get_num_procs()
  RhpcBLASctl::blas_set_num_threads(threads)
  withr::defer(RhpcBLASctl::blas_set_num_threads(previous), envir = envir)
  invisible(NULL)
}
