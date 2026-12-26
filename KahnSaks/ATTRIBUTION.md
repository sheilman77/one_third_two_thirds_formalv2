# Attribution

* **AFEquality** — vendored under `AFEquality/` from
  https://github.com/xttglobal/alexandrov-fenchel-equality
  (Apache License 2.0; see `AFEquality/LICENSE` and `LICENSE-Apache-2.0`).
  The copy uses the 44-module dependency cone of
  `AFEquality.alexandrov_fenchel`, with small Lean 4.33 API compatibility edits in
  `MeasureUniqueness.lean`, `RadialApproximation.lean`, `Extrusion.lean`, and
  `PolytopalFacetChart.lean`.

* **ArkLib** — `SimplexVolume.lean` incorporates code from
  https://github.com/Verified-zkEVM/ArkLib (Apache License 2.0; copyright ArkLib
  contributors; author Quang Dao), in particular the standard-simplex volume
  computation (`MeasureTheory.volume_real_standardSimplex`).
