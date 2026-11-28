# Lean certificate

`PolarOrbit.least_null_power` is checked using Lean 4.30.0 and its standard library.

For the cyclic sheet model, k repetitions of a one-sheet advance return to the initial sheet precisely when m divides k. If a null power must lift closed and the full mth power is null, m is the least positive null power. The symplectic construction, its covering interpretation, and the required topological hypotheses are proved in the paper.

[Source](Q1921Deck.lean) · [Verification workflow](../.github/workflows/lean.yml)

To replay from the repository root with Lean 4.30.0 installed, run

```sh
lean -DwarningAsError=true formalization/Q1921Deck.lean
```

The source requests an axiom report. The GitHub Actions workflow downloads the pinned compiler, verifies its SHA-256 and checks the source with warnings treated as errors.
