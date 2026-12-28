# Review of LinearSystemsAndControl (pull request #9693 at 38a87df)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 76 changed lines since `6a8afe1`. The change adds one section, 5.6 (Schur stability of complex matrices and its equivalence with spectral radius below one), three Lean declarations, and the sentences of the overview, Conventions, Examples, Dependencies and Scope that mention it; the definition, the equivalence, the four Checks and the Lean signatures were recomputed and hold, and no layer or item of the text on `main` is removed or renumbered. Accepted: no finding; six small corrections (two of them on untouched text) and two format notes, none blocking. One licence point is left for the human reviewers.

## C01 — The description does not say that the pull request revises LinearSystemsAndControl, and names a section and a declaration the head does not use

A reader of the description learns only of a new roadmap. The head also adds section 5.6 to LinearSystemsAndControl, a roadmap on `main`, with `IsSchurStableComplex`, `isSchurStableComplex_iff_spectralRadius_lt_one` and `isSchurStable_iff_isSchurStableComplex_map` in its `Suggested.lean`. The sentence "Defers 1D BIBO stability to `SamplingAndDiscreteFourierAnalysis` §4.1 and `Matrix.IsSchurStable` to `LinearSystemsAndControl` §5.1" is contradicted by the head: the Z-transform roadmap cites §5.6 (its 4.4 and its supplier contracts), and no declaration `Matrix.IsSchurStable` exists (5.1 has `IsSchurStable`, for real matrices). Text that would be right: "Adds §5.6 (complex Schur-stable matrices: `IsSchurStableComplex` and its equivalence with `spectralRadius ℂ A < 1`) at the end of Layer 5 of LinearSystemsAndControl, with three declarations in its `Suggested.lean`; no existing section is removed or renumbered. Complex matrix Schur stability is cited from `LinearSystemsAndControl` §5.6."

## C02 — The changed fingerprints of this folder are not classified

The edit of the Conventions bullet on transposes stands before Layer 1, so it moves the fingerprint of every layer and section of the README (23 units: Layers 1–5 and 1.1–5.5), and the pull request has no record file under `goals/fingerprint-changes/`. `tauceti-roadmap fingerprints --pr 9693 --kinds FILE` writes it. My reading of the kinds, for the author to check: the statements of 1.1–5.5 and of Layers 1–4 are unchanged (the bullet is reworded and the Layer 5 Dependencies line gains the Mathlib name `spectralRadius`), so those are `editorial`; Layer 5 now contains a further section, 5.6, so it requires more and is `strengthened`.

## C03 — `isSchurStable_iff_isSchurStableComplex_map` holds by unfolding the two definitions, and the last Check of 5.6 repeats it

As a target it asks an implementer for nothing: `Suggested.lean` proves it by `Iff.rfl` (lines 266–268), since `IsSchurStable A` is by definition `∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1`, and the README says so itself ("by unfolding the definitions in 5.1", line 621). The fourth Check of 5.6 (line 634) states the same equivalence again, so it tests nothing the bullet does not. The statement is useful to the consumer as the sanity check that the two definitions agree; the smallest repair is to say so in its docstring and in the bullet ("a sanity check: the two definitions agree by unfolding"), and to keep in the Check only the computed instance (`[[0, 2], [0, 0]]` has complex spectrum `{0}`).

## C04 — The definition of 5.6 has no locator, although the source the README already cites states it for complex matrices

Section 5.6 ends "(Proved here.)" and cites nothing for the definition. Sontag, Definition C.5.2, p. 492, which 5.1 cites for real matrices, is stated for a complex matrix ("convergent or discrete-time Hurwitz", with the remark that some authors say Schur), and Proposition C.5.1, p. 491, is stated for real and for complex matrices. Adding "(Sontag, Definition C.5.2, p. 492, stated there for complex matrices)" after the definition gives the reader the source; the equivalence with the spectral radius can stay "proved here".

## C05 — Untouched text: README, "How to read the build" (line 54): the sections of Layer 1 are said to be in build order, but 1.5 is built on 1.6

The `*Needs:*` line of 1.5 lists 1.6, and its route uses the block `A₂₂` of the Kalman decomposition. The sentence the change extends still ends "Within a layer the sections are in build order." For a separate pull request: "…in build order, except that 1.5 uses 1.6."

## C06 — Untouched text: README, Conventions, feedback sign (line 66): not every statement quantifies over all feedback matrices

Ackermann's formula of 3.1 names one row, `f = −(q ᵥ* χ(A))`; in the convention `u = −K x` its sign is reversed, as the first Check of 3.1 computes (`X² − 3X − 2` against `X² + 3X + 2`). For a separate pull request: "…since every statement but 3.1 quantifies over all feedback matrices; in Ackermann's formula of 3.1 the sign of the feedback row is reversed."

## N01 — Untouched text: README, "Scope and ownership" (line 705): IterativeMethodsForLinearSystems is called "an open roadmap, not on main"

It is on `main` now. "IterativeMethodsForLinearSystems, on which this roadmap depends for one statement of 5.1, defines …" says the same without a date.

## N02 — The formula in the route of 5.6 is a Mathlib lemma, not the definition

At the pin `spectralRadius` is defined as a supremum over the quasispectrum; the formula of the route, the supremum over `spectrum ℂ A`, is `spectralRadius_eq_of_unital` (`Mathlib/Analysis/Normed/Algebra/Spectrum.lean`). Naming it in the route and on the `*Needs:*` line would save an implementer the search.

## Previous findings

The previous review of this folder read another pull request (#2568, at `0df8d12`), which added the roadmap; it had no finding.

- Previous C01 (build order, 1.5 and 1.6): not repaired, "Within a layer the sections are in build order."; untouched text, written here as C05.
- Previous C02 (feedback sign): not repaired, "since every statement quantifies over all feedback matrices"; untouched text, written here as C06.
- Previous C03 (that pull request's list of checked locators): does not apply; it concerned the description of the other pull request.
- Previous N01 ("an open roadmap, not on main"): not repaired; untouched text, written here as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.6 `IsSchurStableComplex` (definition) | `[[i/2]]`; `[[i]]`; `n` empty; `[[0,2],[0,0]]`; wrong model `‖μ‖ ≤ 1` | spectrum `{i/2}`, `‖i/2‖ = 1/2 < 1`: stable; `{i}`, `‖i‖ = 1`: not stable (excludes `≤`); empty spectrum: stable; `{0}`: stable | Checks 1–3 true and discriminating | none |
| 5.6 `isSchurStableComplex_iff_spectralRadius_lt_one` | `[[i/2]]`, `[[i]]`, `n = Fin 0`, both directions | radius `1/2 < 1` and stable; radius `1`, not `< 1`, not stable; `Fin 0`: `spectralRadius_of_subsingleton` gives `0 < 1`, spectrum empty (both elaborated) | true; finite spectrum makes the supremum attained or `0` | none |
| 5.6 route: `spectralRadius ℂ A = ⨆ μ ∈ spectrum ℂ A, ‖μ‖₊` | definition at the pin | defined over quasispectrum = spectrum ∪ {0}; `0` adds `‖0‖ = 0`; equality is `spectralRadius_eq_of_unital` | true, not definitional | N02 |
| 5.6 `isSchurStable_iff_isSchurStableComplex_map` | unfold both sides | both `∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1`; proved by `Iff.rfl` in the file | true by definition | C03 |
| One-tactic probe of `isSchurStableComplex_iff_spectralRadius_lt_one` | `rfl`; `simp` with the definition and `spectralRadius_eq_of_unital`; `aesop` | all fail; `simp` leaves `(∀ μ ∈ spectrum ℂ A, ‖μ‖ < 1) ↔ ⨆ k ∈ spectrum ℂ A, ‖k‖ₑ < 1` | not padding | none |
| 5.1 `IsSchurStable` (cited by 5.6; sampled) against Sontag C.5.2, p. 492 | real `A`, eigenvalues in `ℂ` | source: complex matrix, all eigenvalues of magnitude `< 1`; README: `‖μ‖ < 1` on `spectrum ℂ` of the complexification | agree | C04 |
| Overview and guide: "5.6 on 5.1", "real in 5.1–5.5, complex in 5.6" | `*Needs:*` of 5.6 | lists 5.1 and Mathlib only; 5.1–5.5 signatures over `ℝ`, 5.6 over `ℂ` | agree | none |
| Elaborated signatures of the three new declarations | `#check @name` | `{n} [Fintype n] [DecidableEq n] (A : Matrix n n ℂ)` (resp. `ℝ`); no binder lost | equal to README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies (changed line) | IterativeMethodsForLinearSystems 1.2 | on `main`, "1.2 Powers and the spectral radius" | yes: `G^k → 0` iff complex spectral radius `< 1`, real and complex matrices | used by 5.1 only; 5.6 cites no roadmap |

- Source locators checked against the text: 2 (Sontag, Proposition C.5.1, p. 491, Sontag1998 line 20919; Definition C.5.2, p. 492, line 20951). The rest of the seeded sample lies in untouched text the change does not affect; 5.6 itself carries no locator (C04).
- Library declarations opened at the pin: `spectralRadius`, `spectralRadius_def`, `spectralRadius_of_subsingleton`, `spectralRadius_lt_of_forall_lt`, `spectralRadius_eq_of_unital` (`Mathlib/Analysis/Normed/Algebra/Spectrum.lean`); no Mathlib or Tau Ceti declaration states Schur stability of a matrix or the equivalence of 5.6 for matrices (Mathlib puts no global norm on matrices, so the Banach-algebra lemma does not apply as it stands).
- Record: README at the merge base compared with the head: 5 layers and every section 1.1–5.5 kept with id and statement; one section added under a new id, 5.6, after 5.5 and before the layer's Examples.
- Dependency check: `depcheck: 157 roadmaps, 1024 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else; no `set_option`; the automatic checks all passed at this head. No file is changed outside this folder and the Z-transform roadmap's folder.
- Downstream use: BIBO stability of a minimal state-space realization iff complex Schur stability of `A` (ZTransformInOneAndTwoDimensions 4.4), 2 clauses from this roadmap: complex Schur stability → 5.6 `IsSchurStableComplex`; region `spectralRadius ℂ A < ‖z‖` of its 4.3 → 5.6 equivalence with Mathlib `spectralRadius`.
- Fingerprints: 23 units changed, none classified (C02).
- Filed text: none found.

Overlap check: read LinearQuadraticControl, MinimalRealizationsOfLinearSystems, ParametricApproximationAndModelReduction, MatrixFunctionsAndMatrixEquations, KalmanLQGAndSeparation, IterativeMethodsForLinearSystems and the open RouthHurwitzAndStablePolynomials; `G^k → 0` iff spectral radius `< 1` (real and complex) is owned by IterativeMethodsForLinearSystems 1.2 and is not restated in 5.6; Schur stability of polynomials is RouthHurwitzAndStablePolynomials 4.1; Schur stability of matrices, real (5.1) and now complex (5.6), is owned here and the others copy or cite it; nothing shared.

Source independence: changed passages only: 6 passages compared with 1 source (Sontag1998, Appendix C.5), none shared; largest share Sontag1998, as in the earlier review of this folder (35 of 39 locators); arrangement not compared (no layer added, removed or reordered).

Research link: 5.6 is the discrete-time stability notion of Sontag (1998, Definition C.5.2 and Proposition C.5.1), used for stability of discrete-time filters and state-space transfer functions in the Z-transform roadmap of the same pull request; the README attributes the roadmap's targets to Kalman, Hautus, Wonham, Heymann, Ackermann and Lyapunov. Rests on the README and Sontag1998.

Scope: mainstream mathematics — the added section states the notion of Sontag, Mathematical Control Theory, 2nd ed., Springer (Texts in Applied Mathematics 6), 1998, Definition C.5.2, p. 492, read in the author's PDF; the spectral-radius form is its restatement with Mathlib's `spectralRadius`; no item is the pull request author's own.

## Not verifiable

- The description's account of local checks run by the author: not rerun beyond the elaboration and the checks above.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Licence.** The Sontag PDF was read from `sontaglab.org`, a host the sources service does not classify; it was treated as the author's own page, as in the earlier review of this folder.
