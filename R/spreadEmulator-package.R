#' spreadEmulator: a Gaussian-process emulator search for DEoptim's starting population
#'
#' [emulateObjective()] searches an expensive objective with a Gaussian-process emulator (`hetGP`) and returns good,
#' spread-out evaluated parameter sets, to start `DEoptim` from. Used by fireSense_spreadFit and mpbRedTopSpread.
#'
#' @importFrom data.table data.table
#' @importFrom stats predict
#' @keywords internal
"_PACKAGE"
