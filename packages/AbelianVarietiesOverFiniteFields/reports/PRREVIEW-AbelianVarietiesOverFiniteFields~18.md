# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** An incremental re-review of 24 changed lines since `7550235`. All of them come from the merge of `main` into the branch: six *Needs:* lines (1.1, 1.2, 1.3, 1.4, 1.5, 2.1) now write "DeligneWeightsAndPurity" where they wrote "DWP.1", with the same section numbers and no change to any statement; the pull request's own change to this folder is still the 79 added lines of §8.8 and its two list entries. Every section those lines cite exists on `main` and states what is used, and the one small correction of the previous report is repaired in the description. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous report (of `7550235`) had no finding. Its small correction C01 — repaired: the description now reads "one because its consumer is edited by #5289, and two, in ComplexMultiplicationAndExplicitReciprocityPartII and RefinedTraceMethodsPartII, because those roadmaps were edited by batches that have since merged (#4811 for the former)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 and 1.4 (point counts from `P_A`), whose changed *Needs:* lines cite DeligneWeightsAndPurity §§1.5, 1.9 | Elliptic curve over `𝔽_2` with trace 1, `P = T² − T + 2`; `r = 1, 2` | `P(1) = 2`; `α₁² + α₂² = 1 − 4 = −3`, `P_2(1) = 1 + 3 + 4 = 8`; `P(1)·P(−1) = 2·4 = 8`; supplier's Check gives `N_2 = 8` | agree on both sides | none |
| 1.1 (`π_A` an isogeny of degree `q^g`, `π_{A_L} = π_A^r`), citing DeligneWeightsAndPurity §1.1 | `g = 0`; `g = 1`, `q = 2`, `r = 2` | `q^0 = 1` (identity of the point); `deg π = 2`, `deg π² = 4 = (q²)^1` | consistent with the supplier's "degree `q^g`" and "degree-`m` extension has Frobenius `π_A^m`" | none |

The rows of the previous review, of `7550235`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DeligneWeightsAndPurity §1.1 | yes, on `main` | yes: the `q`-power Frobenius as an element of `End(A)`, degree `q^g`, constant extension has Frobenius `π_A^m` | the supplier states the base change for its degree-`m` extension; 1.1 says so and states the general `L` itself |
| 1.1 | SchemeAndStackFoundations §0.29 | yes | yes: the scheme Frobenius and its naturality | untouched item of the line |
| 1.2 | DeligneWeightsAndPurity §§1.1, 1.5, 1.9 | yes | yes: `#A(𝔽_{q^m}) = deg(1 − π^m) = P_{π^m}(1) = ∏(1 − a_i^m)`; `P_{π^m} = ∏(X − a_i^m)` | — |
| 1.3 | DeligneWeightsAndPurity §§1.3, 1.4 | yes | yes: Rosati acts on `ℚ[α] ⊗ ℝ` as identity or complex conjugation; roots of `P_{π_A}` are Weil `q`-numbers of weight 1 | — |
| 1.3 | CurvesOverFiniteFields §§1.1, 1.4 | yes | yes: the Weil-polynomial predicate; symmetric and real Weil polynomials | untouched items |
| 1.4 | DeligneWeightsAndPurity §1.9 | yes | yes: roots of `P_{π^m}` are the `a_i^m` | — |
| 1.4 | CurvesOverFiniteFields §§1.10, 1.11 | yes | yes: Weil powers; point counts determined by a Weil polynomial | untouched items |
| 1.5 | DeligneWeightsAndPurity §§1.1, 1.6, 1.7 | yes | yes: Tate action is arithmetic Frobenius; curve count `1 − Σ a_i^m + q^m`; `H¹(C) ≅ (V_ℓ J)^∨` with geometric Frobenius polynomial `P_{π_J}` | — |
| 1.5 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1; SchemeAndStackFoundations §§2.9, 2.11, 3.6; EtaleCohomologyFoundations §F.0.3; JacobianChallenge Layers D–E; FunctionFieldArithmetic §§5.3–5.4 | yes, each heading present | as in the earlier reviews; text unchanged | untouched items, existence rechecked only |
| 2.1 | DeligneWeightsAndPurity §1.1 | yes | yes: the prime-to-characteristic Tate action is arithmetic Frobenius | — |
| 1.1–2.1 | AbelianSchemesAndArithmeticModuli A3.9, A4.1, A6.1, A6.10, A6.11, A6.21; Part II F0.2 | yes, each heading present | as in the earlier reviews | untouched items, existence rechecked only |

- Change since `7550235`: 13 insertions and 11 deletions in `README.md`, all in six *Needs:* lines, all from `main` (the folder's diff against `main` is unchanged: 79 insertions, 0 deletions, one heading added, 8.8; no layer or item removed or retitled; `Suggested.lean` unchanged). The abbreviation "DWP.1" remains in use in the prose and is still introduced in the conventions and the supplier contracts ("Layer DWP.1").
- Cross-roadmap citations resolved: 7 sections of DeligneWeightsAndPurity read in full (§§1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 1.9), 21 further section headings confirmed present on `main`.
- Changes outside the ten folders the pull request owns: none (the diff against `main` touches 14 files, all inside those folders).
- Pull request text against this head: the §8.8 table row, the note on `gap:etale-order-discriminant` and GlobalNumberFields, and the "Library declarations" note agree with the head; the sentence corrected in the previous round now names #5289 (open) and #4811 (merged; `main` still carries the token in ComplexMultiplicationAndExplicitReciprocityPartII, 4 occurrences). The change of the six *Needs:* lines is `main`'s and needs no mention.
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed, including the targeted build. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, nothing else. No statement of `Suggested.lean` changed, so no one-tactic probe was run.
- Trial merge of this head with `main`: clean.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, FaltingsFinitenessAndIsogenyTheorems; nothing shared. No id dropped, none defined only by an open revision, none doubly added; the two open pull requests that conflict with this one do so in other folders, not in this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed lines are citation lists with no prose and no source locator; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018); §8.8 feeds the CM discriminant comparison of ComplexMultiplicationAndExplicitReciprocityPartII 12.1. Rests on the README's Summary and References and on that section.

## Not verifiable

- No source text was read: the changed lines carry no source locator, and the 15 seeded targets are untouched text that the earlier reviews read.
- The description's statements about the other nine folders were not checked here; each has its own review.

## Source issues

- none

## For the human reviewers

- none
