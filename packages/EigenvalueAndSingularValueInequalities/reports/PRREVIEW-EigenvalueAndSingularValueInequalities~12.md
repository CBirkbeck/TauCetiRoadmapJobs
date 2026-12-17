# Review of EigenvalueAndSingularValueInequalities (pull request #6682 at b4361cc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 146 lines changed since `83f1db7`, and of the pull request's title and description against this head. `Suggested.lean` now states its open headlines on Tau Ceti's `TauCeti.IsWeaklyLogMajorizedBy` and `LinearMap.eigenvalueModuli` and no longer restates twelve theorems the pinned Tau Ceti proves; the four statements this touches were recomputed, the file elaborates with `sorry` as its only warning, and no README item is removed. There is no finding. There are three small corrections (the description does not say that fourteen declarations leave `Suggested.lean`; nine theorems Tau Ceti proves are still restated; the local copy of chordality), none blocking. The cited books could not be read, which is left to the human reviewers.

## C01 — The description's bullet on this folder does not say that `Suggested.lean` loses fourteen declarations

A reader of the description expects a change of record lines and one renamed citation, and then meets a Lean file 132 lines shorter. The bullet reads "items realised in the pinned Tau Ceti end with an *In Tau Ceti* line naming the declaration, and Prior formalization says which; the Gelfand formula uses Mathlib's current name (README and `Suggested.lean`)". At this head the file also drops its own `IsWeaklyLogMajorizedBy` and `eigenvalueModuli` and twelve theorems (three in 1.1, one each in 2.2, 2.3, 2.4, two each in 5.1 and 5.2, Oppenheim's chain of 6.1 and the nilpotent sanity check), and imports two further Tau Ceti modules.

A sentence added to the bullet would do: "`Suggested.lean` imports `TauCeti.Analysis.Convex.LogMajorization` and `TauCeti.LinearAlgebra.Charpoly.EigenvalueModuli`, states 5.3, 5.4 and two sanity checks on `TauCeti.IsWeaklyLogMajorizedBy` and `LinearMap.eigenvalueModuli` in place of its own copies of those two definitions, and no longer restates the twelve theorems of Layers 1, 2, 5 and 6 that Tau Ceti proves; every README item stays."

## C02 — `Suggested.lean` still restates with `sorry` the nine theorems of Layers 3 and 4 that its docstring says Tau Ceti proves

The docstring (lines 44–47) and the new README sentence (lines 46–47) are accurate about this, so nothing is false; but a reader who takes the file as the acceptance test still counts 22 open statements where 13 are open. The nine are the two of 3.1 (`exists_orthonormal_span_eq`, `wielandt_minimax`), `exists_perm_sum_sq_le_and_le` of 3.5, Rotfel'd's inequality of 4.1 and the five of 4.2; each has its *In Tau Ceti* line in the README. Dropping them in a later change, and then shortening the two sentences to "does not restate them" without the list of layers, would finish what this change began. The two parenthetical names of the README that differ from the library's (`sum_concave_singularValues_add_le` in 4.1, `re_det_le_norm_det_of_posSemidef` in 4.2) would then take the name on their *In Tau Ceti* line.

## C03 — Untouched text: the local `IsChordal` (`Suggested.lean`, line 268; README 7.1) copies a definition the pinned Tau Ceti has

As in the previous review: Tau Ceti's `SimpleGraph.IsChordal` (`Combinatorics/SimpleGraph/Chordal/Basic.lean`) has the same body, so 7.2 is stated about a private predicate. For a separate change: import that module and state 7.2 with `G.IsChordal`.

## Previous findings

The previous review, of `83f1db7`, had no finding (no R-numbered point). Its three other remarks:

- C01 (twenty-one restatements, two local definitions) — partly repaired: both local definitions and twelve restatements are gone; "Of these, only the nine headlines of Layers 3 and 4 are stated below." Written again as C02.
- C02 (local `IsChordal`) — not repaired, as it asked for a separate pull request; written again as C03.
- N01 (bare names in the docstring) — repaired: "The pinned Tau Ceti has the definitions `TauCeti.IsWeaklyLogMajorizedBy` and `LinearMap.eigenvalueModuli` used below".

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 5.4 Yamamoto, now on `LinearMap.eigenvalueModuli` | `T = [[0,1],[0,0]]`; `T = diag(1,−2)`; `i ≥ dim E` | `Tᵐ = 0` for `m ≥ 2`: `0 → 0`, modulus `0`; `(2ᵐ)^(1/m) = 2`, `1 → 1`, moduli `(2,1)`; `0^(1/m) = 0`, padding `0` | holds; same body as the dropped local definition | none |
| 5.3 Lidskii for positive products, now on `LinearMap.eigenvalueModuli` | `A = diag(2,1)`, `B = diag(1,3)`; `n = 0` | `AB = diag(2,3)`: roots real `≥ 0`; moduli `(3,2)`, `λ(A)λ(B) = (6,1)`: `3 ≤ 6`, `6 = 6`; empty products `1 = 1` | holds | none |
| Sanity check on `TauCeti.IsWeaklyLogMajorizedBy` | `x = (1, 1/2)`, `y = (5/4, 1/4)` | `k = 1`: `1 ≤ 5/4`; `k = 2`: `1/2 > 5/16`; sums `1 ≤ 5/4`, `3/2 ≤ 3/2` | negation true; `simp` and `decide` do not close it | none |
| Sanity check on `LinearMap.eigenvalueModuli` | `diag(1, −2)` on `ℂ²` | roots `{1, −2}`, norms sorted `(2, 1)`; by real part the order would be `(1, 2)` | true; `simp` and `rfl` do not close it | none |
| Docstring: twenty headlines and the nilpotent check proved, nine stated | the 23 *In Tau Ceti* lines of the README | 2 definitions, 20 named headlines, Rotfel'd–Thompson (no Lean name), the nilpotent lemma; removed 3+1+1+1+2+2+1 = 11 headlines and the check; left 2+1+1+5 = 9 | counts right | C02 |
| README lines 46–47: items of Layers 1, 2, 5, 6 with a record line are not restated | the 22 theorems of the file against lines 119–226, 452–476, 574 | none of the eleven names, nor either definition, is declared in the file | true | none |
| Tau Ceti definitions at the pin | `Analysis/Convex/LogMajorization.lean`; `LinearAlgebra/Charpoly/EigenvalueModuli.lean` | five fields `antitone_left/right`, `nonneg_left/right`, `prod_le` over `i.val < k`; `((T.charpoly.roots.map ‖·‖).sort (· ≥ ·)).getD i 0` for a finite-dimensional complex module | equal to the dropped copies, on a wider carrier | none |

The rows for the untouched statements stand as in the previous review, of `83f1db7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| opening overview (changed by one sentence) | SpectralSteepestDescent §2.1 | yes, on main ("Singular-value perturbation in Ky Fan norms") | yes: Lidskii's inequality and its singular-value form | the added sentence cites no roadmap |
| opening overview | PerfectAndChordalGraphs §§1.1, 1.3, 1.4 | yes, on main | yes: chordal graphs, simplicial vertices, perfect elimination orderings | the added sentence cites no roadmap |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.IsWeaklyLogMajorizedBy` with `mul`, `prefixSum_comp_le`, `isWeaklyMajorizedBy`; `LinearMap.eigenvalueModuli`, `eigenvalueModuli_eq_zero_of_isNilpotent`. No Tau Ceti declaration on Yamamoto's theorem or on Lidskii for positive products (text search for both).
- Source locators checked against a text: 0; the change adds none.
- Record against the merge base: 7 layers at both ends, no heading or README item removed; 14 Lean declarations removed, 0 added. Nothing changes outside the four folders the pull request owns.
- Pull-request text: title and the bullet on this folder compared with the diff against the base; one omission (C01), no sentence contradicted.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 22 `sorry` warnings, no other warning or error.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- One-tactic probe of the changed statements (`simp`, `decide`, `rfl`): none closes. Elaborated signatures: `IsPartiallyPosDef` and `IsPatternCompletion` do not carry `[Fintype V]`, `[DecidableEq V]`, which their bodies do not use; untouched.
- The two other open pull requests that change this folder (the core-roadmap marking, the pin bump) merge cleanly with this head; no id is dropped or cited from an open revision.

Overlap check: read OperatorTheory/Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans; the change adds no object and none of them owns weak log-majorization or eigenvalue moduli; nothing shared.

Source independence: changed passages only; 2 changed prose passages (the README sentence, the docstring paragraph), neither citing nor paraphrasing a source, so 0 passages compared with 0 sources; largest share Bhatia 1997, 37 of 93 mentions of a source by name; contents not compared, since no layer is added, removed or reordered and Bhatia's text could not be read.

Research link: by the README, 2.4 is the input to the multiplicative ergodic theorem in SubadditiveAndMultiplicativeErgodicTheorems, 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem (Bakonyi–Woerdeman 2011, Thm 2.2.4). Rests on the README only.

## Not verifiable

- The seeded sample (1.1, 2.1, 2.2, 2.4, 3.1, 3.2, 3.3, 3.4, 4.1, 5.1, 5.2, 5.4, 6.1, 7.1, 7.3) falls on locators the change does not touch. Bhatia 1997 and Marshall–Olkin–Arnold 2011 are recorded as paywalled and cited by locator only; Horn–Johnson 1985 and 1991 and Bakonyi–Woerdeman 2011 are publisher editions with no recorded text, and no fetch was attempted for them in this round.
- The description was read as quoted for this review; the bullets on the three other folders and the generated merge-order block were not checked here.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the citations (37 of 93 mentions). Neither it nor the other four books was read, so wording and arrangement were not compared with them; this change adds no sourced text.
