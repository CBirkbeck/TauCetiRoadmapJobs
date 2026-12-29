# Review of LinearSystemsAndControl (pull request #9693 at 0c20a8e)
**Verdict:** accepted

**Summary.** An incremental re-review at the head the previous review read: the folder has not changed, and this round reads the pull request's title and description, which were rewritten since. The description now says that the pull request adds section 5.6 to LinearSystemsAndControl, with its fingerprint record, and cites §§1.1, 2.1 and 5.6 as the head does; nothing in it is contradicted by the head. Accepted: no finding; two small corrections and one format note carried from the previous review, none blocking. One licence point is left for the human reviewers.

## C01 — The guide to the layers says the sections of a layer are in build order, but 1.5 is built on 1.6

A reader scheduling Layer 1 from the guide would start 1.5 before the section it rests on. The paragraph the pull request rewrites to mention 5.6 ends "Within a layer the sections are in build order." (README, "How to read the build", line 54), while the `*Needs:*` line of 1.5 lists "1.2, 1.6" and its route uses the Kalman decomposition of 1.6. The sentence is carried over from `main`; since the paragraph is being edited anyway, it would be right as "…in build order, except that 1.5 uses 1.6."

## C02 — Untouched text: README, Conventions, feedback (line 66): not every statement quantifies over all feedback matrices

The convention says sources writing `u = −K x` "state the same theorems, since every statement quantifies over all feedback matrices". Ackermann's formula of 3.1 names one row, `f = −(q ᵥ* χ(A))`, whose sign is reversed in the other convention, as the first Check of 3.1 computes. For a separate pull request: "…since every statement but 3.1 quantifies over all feedback matrices; in Ackermann's formula of 3.1 the sign of the feedback row is reversed."

## N01 — The Layer 5 Dependencies line cites the supplier section without a section sign

The line the pull request edits (line 653) reads "IterativeMethodsForLinearSystems 1.2", as does the `*Needs:*` line of 5.1 (line 506); this roadmap has a section 1.2 of its own, so the form that cannot be misread is "IterativeMethodsForLinearSystems §1.2".

## Previous findings

The previous report had no finding; its small corrections and format note are accounted for here.

- C01 (description) — repaired: "It also adds §5.6 (complex Schur-stable matrices) to `LinearSystemsAndControl`, with a fingerprint record"; "complex Schur stability to `LinearSystemsAndControl` §5.6 (`IsSchurStableComplex`), which this PR adds".
- C02 (build order, 1.5 on 1.6) — not repaired: "Within a layer the sections are in build order."; written again as C01 (the sentence stands on a line the pull request rewrites).
- C03 (feedback sign) — not repaired: "since every statement quantifies over all feedback matrices"; untouched text, written again as C02.
- N01 (section sign) — not repaired: "IterativeMethodsForLinearSystems 1.2; Mathlib `spectrum`, `spectralRadius`, …"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.6 `isSchurStableComplex_iff_spectralRadius_lt_one`, which the description cites | `[[i/2]]`; `[[i]]`; `diag(1/2, i)`; `n` empty | radius `1/2`, stable; radius `1`, not stable; sup of `{1/2, 1}` is `1`, not stable (`‖i‖ = 1`); radius `0 < 1`, spectrum empty, stable | both directions hold on each | none |
| 5.6 sanity check `isSchurStable_iff_isSchurStableComplex_map` | `[[0, 2], [0, 0]]`; unfold both sides | complex spectrum `{0}`, `‖0‖ = 0 < 1` on both sides; both unfold to `∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1` | true by definition, marked as a sanity check | none |
| Description: "controllability and observability to §§1.1 and 2.1, complex Schur stability to §5.6" | the Z-transform README of this pull request, 4.4 and its supplier contracts | its `*Needs:*` line reads "LinearSystemsAndControl §§1.1, 2.1 and 5.6"; headings 1.1, 2.1, 5.6 exist at the head | description agrees with the head | none |

No statement changed since `0c20a8e`; the rows for all other statements stand as in the previous review, of `0c20a8e`, and in the reviews before it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies | IterativeMethodsForLinearSystems 1.2 | on `main`, "1.2 Powers and the spectral radius" | yes: powers of a real matrix tend to zero iff the complex spectral radius is `< 1` | used by 5.1 only; 5.6 cites no roadmap (N01 on the form) |

- Changed lines since the previous review: 0 in the folder, 0 outside it; the title and description were read against the head and the folder's change against the merge base (83 lines: section 5.6, three declarations, wording of the overview, Conventions, Dependencies and Scope).
- Library declarations opened at the pin: `spectralRadius` and `spectralRadius_eq_of_unital`, `Mathlib/Analysis/Normed/Algebra/Spectrum.lean`.
- Cross-roadmap citations resolved: 1 (table above); the three citations of this roadmap from the Z-transform roadmap resolve at the head.
- Record: against the merge base the head keeps 5 layers and sections 1.1–5.5 and adds 5.6; no heading removed or renumbered; `metadata.toml` unchanged (`math.OC`, no `core` key, as control requires).
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and no other message; no `set_option`. The automatic checks all passed at this head. Nothing is changed outside this folder, the Z-transform roadmap's folder and the fingerprint record.
- Fingerprints: 23 units; `Layer5` strengthened (it gains 5.6), 22 editorial, read by the check as recorded; no line inside 1.1–5.5 changes against the merge base, so the kinds are right.
- Filed text: none found.

Overlap check: as in the previous review (read LinearQuadraticControl, MinimalRealizationsOfLinearSystems, ParametricApproximationAndModelReduction, MatrixFunctionsAndMatrixEquations, IterativeMethodsForLinearSystems); no object added since; powers tending to zero iff spectral radius `< 1` stays with IterativeMethodsForLinearSystems 1.2, Schur stability of matrices, real and complex, is owned here; nothing shared.

Source independence: changed passages only: 0 passages compared (no line of the folder changed since the previous review); largest share Sontag1998, 35 of 39 locators, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: 5.6 is the discrete-time stability notion of Sontag (1998, Definition C.5.2 and Proposition C.5.1), used for stability of discrete-time filters and state-space transfer functions in the Z-transform roadmap of the same pull request; the README attributes the roadmap's targets to Kalman, Hautus, Wonham, Heymann, Ackermann and Lyapunov. Rests on the README and Sontag1998.

Scope: mainstream mathematics — the added section states the notion of Sontag, Mathematical Control Theory, 2nd ed., Springer (Texts in Applied Mathematics 6), 1998, Definition C.5.2, p. 492, read in the author's PDF; the spectral-radius form is its restatement with Mathlib's `spectralRadius`; no item is the pull request author's own.

## Not verifiable

- The description's account of the checks its author ran locally (the repository's scripts, and the two unresolved references of the Z-transform roadmap to an open supplier): not rerun; only the elaboration of this folder's `Suggested.lean` and the checks above were.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Licence.** The Sontag PDF was read from `sontaglab.org`, a host the sources service does not classify; it was treated as the author's own page, as in the earlier reviews of this folder.
