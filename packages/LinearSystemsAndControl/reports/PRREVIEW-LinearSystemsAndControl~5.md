# Review of LinearSystemsAndControl (pull request #9693 at 0c20a8e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `38a87df`, all in section 5.6, the Layer 5 Dependencies line, one Scope bullet and one docstring. The changes repair five of the eight points of the previous review (the fingerprint record, the sanity-check marking, the locator of the definition, the dated sentence on IterativeMethodsForLinearSystems, the Mathlib lemma of the route) and introduce no new problem; the changed statements were recomputed and hold. Accepted: no finding; three small corrections (the description of the pull request, and two on text the pull request did not write) and one format note, none blocking. One licence point is left for the human reviewers.

## C01 — The description still does not say that the pull request revises LinearSystemsAndControl, and names a section and a declaration the head does not use

A reader of the title and description learns only of a new roadmap. The head also adds section 5.6 at the end of Layer 5 of LinearSystemsAndControl, a roadmap on `main`, with `IsSchurStableComplex`, `isSchurStableComplex_iff_spectralRadius_lt_one` and `isSchurStable_iff_isSchurStableComplex_map` in its `Suggested.lean`, and a fingerprint-change record for it. The sentence "Defers 1D BIBO stability to `SamplingAndDiscreteFourierAnalysis` §4.1 and `Matrix.IsSchurStable` to `LinearSystemsAndControl` §5.1" is contradicted by the head: the Z-transform roadmap cites LinearSystemsAndControl §§1.1, 2.1 and 5.6 (its 4.4, line 433, and its supplier contracts, lines 768–771), and no declaration `Matrix.IsSchurStable` exists (5.1 has `IsSchurStable`, for real matrices).

Text that would be right: "Adds §5.6 (complex Schur-stable matrices: `IsSchurStableComplex` and its equivalence with `spectralRadius ℂ A < 1`) at the end of Layer 5 of LinearSystemsAndControl, with three declarations in its `Suggested.lean`; no existing section is removed or renumbered. Complex matrix Schur stability is cited from `LinearSystemsAndControl` §5.6."

## C02 — Untouched text: README, "How to read the build" (line 54): the sections of Layer 1 are said to be in build order, but 1.5 is built on 1.6

The `*Needs:*` line of 1.5 lists 1.6, and its route uses the block `A₂₂` of the Kalman decomposition, while the guide ends "Within a layer the sections are in build order." For a separate pull request: "…in build order, except that 1.5 uses 1.6."

## C03 — Untouched text: README, Conventions, feedback sign (line 66): not every statement quantifies over all feedback matrices

Ackermann's formula of 3.1 names one row, `f = −(q ᵥ* χ(A))`; in the convention `u = −K x` its sign is reversed, as the first Check of 3.1 computes. For a separate pull request: "…since every statement but 3.1 quantifies over all feedback matrices; in Ackermann's formula of 3.1 the sign of the feedback row is reversed."

## N01 — The Layer 5 Dependencies line cites the supplier section without a section sign

The line the change edits (line 653) reads "IterativeMethodsForLinearSystems 1.2", and so does the `*Needs:*` line of 5.1 (line 506); this roadmap has a section 1.2 of its own, so the form that cannot be misread is "IterativeMethodsForLinearSystems §1.2".

## Previous findings

The previous report had no finding; its small corrections and format notes are accounted for here.

- C01 (description) — not repaired: "Defers 1D BIBO stability to `SamplingAndDiscreteFourierAnalysis` §4.1 and `Matrix.IsSchurStable` to `LinearSystemsAndControl` §5.1"; written again as C01.
- C02 (fingerprints unclassified) — repaired: the record file classifies Layer 5 as `strengthened` and the 22 other units as `editorial`; the check reads it so, with no problem.
- C03 (statement true by unfolding; Check repeating it) — repaired: "a sanity check: … the two definitions agree by unfolding"; the Check now reads "has complex spectrum `{0}` and is Schur stable in both senses".
- C04 (no locator for the definition of 5.6) — repaired: "(Sontag, Definition C.5.2, p. 492, stated there for complex matrices)", confirmed in the source.
- C05 (build order, 1.5 on 1.6) — not repaired: "Within a layer the sections are in build order."; text of `main`, written again as C02.
- C06 (feedback sign) — not repaired: "since every statement quantifies over all feedback matrices"; untouched text, written again as C03.
- N01 ("an open roadmap, not on main") — repaired: "IterativeMethodsForLinearSystems, on which this roadmap depends for one statement, defines in its 4.1 …".
- N02 (the route's formula is a Mathlib lemma) — repaired: "by `spectralRadius_eq_of_unital` the spectral radius is `spectralRadius ℂ A = ⨆ μ ∈ spectrum ℂ A, (‖μ‖₊ : ℝ≥0∞)`"; the name is also on the `*Needs:*` and Dependencies lines.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.6 definition, with its new locator | Sontag C.5.2 at printed p. 492; `[[i]]`, `[[i/2]]` | source: complex matrix, all eigenvalues of magnitude `< 1`; README: `‖μ‖ < 1` on `spectrum ℂ A`; `‖i‖ = 1` not stable, `‖i/2‖ = 1/2` stable | agree; locator and "for complex matrices" correct | none |
| 5.6 route with `spectralRadius_eq_of_unital` | `[[i]]`; `n` empty; definition at the pin | definition: sup over quasispectrum `{i, 0}` = `max(1, 0) = 1`; lemma: sup over `{i}` = `1`; empty: both `0`; `‖k‖ₑ = (‖k‖₊ : ℝ≥0∞)` | true; the lemma states the route's formula | none |
| 5.6 sanity-check bullet and its docstring | unfold both sides | both `∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1`; the file proves it by `Iff.rfl` and elaborates | true by definition, now marked as such | none |
| 5.6 Check 4, `[[0, 2], [0, 0]]` | characteristic polynomial, both definitions | `X²`, complex spectrum `{0}`, `‖0‖ = 0 < 1`; the complexification has the same entries, so `IsSchurStable` and `IsSchurStableComplex` both hold | true; a computed instance | none |
| 5.6 `isSchurStableComplex_iff_spectralRadius_lt_one` (untouched statement the route serves) | `[[i/2]]`, `[[i]]`, empty `n` | radius `1/2 < 1`, stable; radius `1`, not stable; radius `0 < 1`, spectrum empty, stable | both directions hold on each | none |

The rows for the untouched statements stand as in the previous review, of `38a87df`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies (changed line) | IterativeMethodsForLinearSystems 1.2 | on `main`, "1.2 Powers and the spectral radius" | yes: for a real `G`, `G^k → 0` iff the spectral radius of its complexification is `< 1` | used by 5.1 only; 5.6 cites no roadmap (N01 on the form) |

- Source locators checked against the text: 1 (Sontag, Definition C.5.2, Sontag1998 line 20951, under the running head of printed page 492, "The complex matrix A …").
- Library declarations opened at the pin: `spectralRadius` (supremum over the quasispectrum) and `spectralRadius_eq_of_unital` (`spectralRadius 𝕜 a = ⨆ k ∈ σ 𝕜 a, ‖k‖ₑ`), both in `Mathlib/Analysis/Normed/Algebra/Spectrum.lean`.
- Cross-roadmap citations resolved: 1 (table above); the Z-transform roadmap of the same pull request cites §§1.1, 2.1 and 5.6 of this one, all present at the head.
- Record: no heading removed or renumbered since `38a87df`; against the merge base the head keeps 5 layers and sections 1.1–5.5 and adds 5.6.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else; no `set_option`; the three declarations of 5.6 keep `{n} [Fintype n] [DecidableEq n]` and the matrix argument. The automatic checks all passed at this head. Nothing is changed outside this folder, the Z-transform roadmap's folder and the fingerprint record.
- Fingerprints: 23 units changed; `Layer5` strengthened (it gains 5.6), 22 editorial. Read at the base and at the head: no line inside 1.1–5.5 or Layers 1–4 changes; the moved fingerprints come from the overview, the Conventions bullet on transposes and the Layer 5 Dependencies line (two Mathlib names added). The kinds are right.
- Filed text: none found.

Overlap check: as in the previous review (read LinearQuadraticControl, MinimalRealizationsOfLinearSystems, ParametricApproximationAndModelReduction, MatrixFunctionsAndMatrixEquations, IterativeMethodsForLinearSystems); the change since adds no object; `G^k → 0` iff spectral radius `< 1` stays with IterativeMethodsForLinearSystems 1.2, Schur stability of matrices, real and complex, is owned here; nothing shared.

Source independence: changed passages only: 4 passages compared with 1 source (Sontag1998, Appendix C.5), none shared; largest share Sontag1998, as in the previous review (35 of 39 locators); arrangement not compared (no layer added, removed or reordered).

Research link: 5.6 is the discrete-time stability notion of Sontag (1998, Definition C.5.2 and Proposition C.5.1), used for stability of discrete-time filters and state-space transfer functions in the Z-transform roadmap of the same pull request; the README attributes the roadmap's targets to Kalman, Hautus, Wonham, Heymann, Ackermann and Lyapunov. Rests on the README and Sontag1998.

Scope: mainstream mathematics — the added section states the notion of Sontag, Mathematical Control Theory, 2nd ed., Springer (Texts in Applied Mathematics 6), 1998, Definition C.5.2, p. 492, read in the author's PDF; the spectral-radius form is its restatement with Mathlib's `spectralRadius`; no item is the pull request author's own.

## Not verifiable

- The description's account of local checks run by the author: not rerun beyond the elaboration and the checks above.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Licence.** The Sontag PDF was read from `sontaglab.org`, a host the sources service does not classify; it was treated as the author's own page, as in the earlier reviews of this folder.
