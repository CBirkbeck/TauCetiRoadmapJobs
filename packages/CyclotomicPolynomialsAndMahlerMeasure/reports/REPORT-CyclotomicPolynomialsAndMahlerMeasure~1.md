Triage (claude) of REPORT-CyclotomicPolynomialsAndMahlerMeasure~1 at 339c022
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/CyclotomicPolynomialsAndMahlerMeasure/README.md`, Layer 6,
§ 6.4 "Changes of variables" (unchanged between the reporter's `a50cc425bf18` and main `339c022`
in the lines concerned):

- the *Needs* line lists Mathlib `MvPolynomial.bind₁` (README line 654);
- the target "Powers of the variables" is named `MvPolynomial.logMahlerMeasure_bind₁_X_pow`
  (README line 660): the substitution of `xᵢ^{aᵢ}` for `xᵢ`, every `aᵢ ≥ 1`, does not change `m`;
- the list of Mathlib names used, at the end of the README, lists `MvPolynomial.bind₁` again
  (README line 818).

`TauCetiRoadmap/CyclotomicPolynomialsAndMahlerMeasure/Suggested.lean` pins the target (lines
516–522) as `logMahlerMeasure_bind₁_X_pow`, with the substitution written
`MvPolynomial.bind₁ (fun i ↦ MvPolynomial.X i ^ a i) P`; its docstring says "written with
`MvPolynomial.bind₁`", and the module docstring (line 29) cites the same name.

What I checked myself.

1. The pinned Mathlib (rev `9a422c5b432b` of the roadmap repository's `lake-manifest.json`),
   `Mathlib/Algebra/MvPolynomial/Monad.lean`, lines 41–43:
   `@[deprecated aeval +typeChanged (since := "2026-09-02")] def bind₁ (f : σ → MvPolynomial τ R) :
   MvPolynomial σ R →ₐ[R] MvPolynomial τ R := aeval f`. So at the roadmap's own pin `bind₁` is a
   deprecated name, and it is by definition `MvPolynomial.aeval f`. The whole family of that file
   (`bind₂`, `join₁`, `join₂` and their lemmas) carries the same deprecation date. The name is
   stale against the pin, not only against a later Mathlib.
2. The mathematics is unaffected: since `bind₁ f` unfolds to `aeval f`, the pinned prototype and
   its `aeval` form are the same statement. Nothing in the target is false; only the name of the
   Mathlib operation, and the target name built from it, are stale.
3. The declaration as merged in Tau Ceti (commit `5e5770d57758`, file
   `TauCeti/Analysis/MvPolynomial/MahlerMeasure/ChangeOfVariables.lean`, lines 90–93, read at that
   commit; it is newer than the roadmap's Tau Ceti pin `f98bd9c3c208`, which has no such file):
   `theorem MvPolynomial.logMahlerMeasure_aeval_X_pow {a : σ → ℕ} (ha : ∀ i, 0 < a i)
   (P : MvPolynomial σ ℂ) : logMahlerMeasure (aeval (fun i ↦ (X i : MvPolynomial σ ℂ) ^ a i) P) =
   logMahlerMeasure P`, under `[Fintype σ]`. Same hypotheses and conclusion as the pin, with
   `aeval` for `bind₁`. The companion `MvPolynomial.logMahlerMeasure_rename` is merged under the
   pinned name and statement.
4. `bind₁` occurs in this roadmap only at the places listed above (README lines 654, 660, 818;
   `Suggested.lean` lines 29, 517, 518, 520).

Taken from the reporter (not re-verified): that Tau Ceti's CI rejects deprecated names, which is
why the worker could not keep the pinned name; and that the merged theorem closes the pinned
prototype in a scratch file. Point 2 makes the second claim expected.

No instruction-like text was found in the pull request body.

## Correction

Layer 6, § 6.4, in `TauCetiRoadmap/CyclotomicPolynomialsAndMahlerMeasure/README.md`:

- *Needs* line: replace Mathlib `MvPolynomial.bind₁` by Mathlib `MvPolynomial.aeval`.
- Target "Powers of the variables": rename to `MvPolynomial.logMahlerMeasure_aeval_X_pow`; the
  statement stays as written (the substitution of `xᵢ^{aᵢ}` for `xᵢ`, every `aᵢ ≥ 1`, does not
  change `m`; Brunault–Zudilin, p. 35), the substitution being `MvPolynomial.aeval` applied to the
  family `i ↦ X i ^ a i`.
- List of Mathlib names for Layer 6 at the end of the README: replace `MvPolynomial.bind₁` by
  `MvPolynomial.aeval`.

In `TauCetiRoadmap/CyclotomicPolynomialsAndMahlerMeasure/Suggested.lean`:

- module docstring: cite `MvPolynomial.logMahlerMeasure_aeval_X_pow`;
- the 6.4 prototype: rename to `logMahlerMeasure_aeval_X_pow`, write the left side as
  `logMahlerMeasure (MvPolynomial.aeval (fun i ↦ (MvPolynomial.X i : MvPolynomial σ ℂ) ^ a i) P)`
  (the type ascription fixes the target algebra of `aeval`), and say "written with
  `MvPolynomial.aeval`" in its docstring. Hypotheses (`[Fintype σ]`, `ha : ∀ i, 0 < a i`) and the
  right side are unchanged.

The item is restated, not removed: it is completed in Tau Ceti under the new name. The proof-route
paragraph of § 6.4 needs no change for this report (the merged proof goes through the torus
`(ℝ / ℤ)^σ` instead of periodic interval integrals, which is a route choice, not an error of the
roadmap).
