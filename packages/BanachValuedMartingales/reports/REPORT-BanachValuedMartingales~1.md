Triage (claude) of REPORT-BanachValuedMartingales~1 at 45ea228
Verdict: rejected

## Evidence

What the roadmap asserts. `TauCetiRoadmap/BanachValuedMartingales/Suggested.lean` (lines 318–326, Layer 3,
§3.2) defines `BinaryModel [CompleteSpace E] μ s N g` for a real normed space `E`: `s` is measurable
with `0 < μ s < ∞`, and there are measurable bits such that for every `j ≤ N` the generation `g j` is
almost everywhere a function of the first `j` bits on `s` and zero off `s`, every prefix cell of length
`j` has mass `μ s / 2 ^ j`, and `g j` and `g N` have the same Bochner integral over it. The file is
unchanged between the commit the reporter read (`8ee26d4f4e3f`) and main (`45ea228`): the diff
between them touches only `PROGRESS.md`, `STATUS.md` and `metadata.toml` of the roadmap.

What I checked myself.

- The definition is the intended object. For a complete `E` the three clauses (values measurable in the
  prefix, equal-mass prefix cells, equal integrals of `g j` and `g N` on each prefix cell) say exactly
  that `g j` is the conditional expectation of `g N` on the algebra of prefix cells of length `j`, extended
  by zero off `s`: a finite binary (Paley–Walsh) martingale on `s`. The pin is stated only for complete
  `E`, so it never asserts anything about an incomplete space; the vacuity the report describes
  (Bochner integral zero when the space is not complete) concerns a variant without the binder, which
  the roadmap does not state.
- The binder is indeed not used by the body: in the pinned Mathlib,
  `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean` defines `MeasureTheory.integral` for
  `[NormedAddCommGroup G] [NormedSpace ℝ G]` and branches internally on `CompleteSpace G` (line 158;
  `integral_of_not_completeSpace`, line 214). So the factual premise of the report is correct; that
  the Tau Ceti CI linter refuses such a binder I take from the reporter and did not run.
- The Tau Ceti declaration, read in the diff of pull request 56977
  (`TauCeti/Probability/Martingale/BinaryModel.lean`): `TauCeti.BinaryModel μ s N g` is
  `CompleteSpace E ∧` the pinned body, with the `let cell` unfolded. Under an instance
  `[CompleteSpace E]` the first conjunct is true, so the two predicates are equivalent, as the report
  itself says.
- Every use of `BinaryModel` in the pin has completeness in scope: `dyadic_martingale_binary_refinement`
  (line 386, `[CompleteSpace E]`), `paleyWalsh_approximation` (line 394, `[CompleteSpace E]`),
  `BinaryRMFBound` (line 1141, `[CompleteSpace X]`). Hence no pinned theorem changes meaning or
  strength when `TauCeti.BinaryModel` is substituted, and the Tau Ceti theorem in the pull request
  (`MeasureTheory.Martingale.exists_binaryModel_ae_eq`, with `[CompleteSpace E]`) proves the pinned
  target as stated.

Why this is not an error of the roadmap. The report's kind is `wrong-definition`, but the definition
defines the right predicate on the whole domain where it is stated, and the reporter's replacement
agrees with it there. The difference is where completeness is recorded: a standing instance binder
(the roadmap) or a conjunct (the library, to satisfy its own unused-argument linter). That is a
convention the roadmap may choose, and it is the convention of the whole file: `RelativeExpectation`
(line 45), `MartingaleOnCover` (line 51), `FiniteTest` (line 703), `StartedDistributionBound`
(line 752), `TypeBound` and `CotypeBound` (lines 942, 948) are all definitions carrying
`[CompleteSpace _]` in the same way. `Suggested.lean` is an acceptance test for the headline
theorems, built against the pinned libraries; it is not required to be the library's source text, and
the library's form is an admissible realisation of the pinned predicate. Nothing in the roadmap's
README or its pinned theorems needs restating.

Note for the person closing the issue (no correction required): once a pin of Tau Ceti that contains
`TauCeti.BinaryModel` is adopted, a later revision of the roadmap may import it instead of carrying its
own copy; that is routine maintenance, not a correction of a wrong statement.
