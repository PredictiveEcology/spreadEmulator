# spreadEmulator 0.0.1.9000

* New `control` element `replicates` (default `TRUE`, as before; `emulatorDefaults()`): `FALSE`, for a deterministic objective,
  evaluates no point twice. The design's replicates and each batch's replicate share (1/6 global, 1/4 local) were
  spent on evaluations that return the same value (mpbRedTopSpread's objective has no random draws).

# spreadEmulator 0.0.1

* First version: the Gaussian-process emulator search of fireSense_spreadFit (`R/emulator.R`), moved here unchanged so
  other modules (mpbRedTopSpread) can use it. `emulateObjective()`, `emulatorDefaults()`, `emulatorControlOf()`,
  `emulatorSpace()` and `emulatorSpreadPopulation()` are exported.
