# Review of EigenvalueAndSingularValueInequalities (pull request #6682 at 83f1db7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `1d377aa`. The review opened each of the 25 Tau Ceti declarations that the 23 new *In Tau Ceti* lines name and compared it with its item: all exist at the pin under the names written, and each states its item or a stronger form. It also checked the rewritten end of Prior formalization, the new docstring paragraph of `Suggested.lean`, the Gelfand-formula rename and the description; no layer, item or declaration is removed, and the file elaborates. There is no finding. There are two small corrections (the twenty-one theorems Tau Ceti proves are still restated with `sorry`; an untouched local copy of chordality that Tau Ceti now has) and one format note, none blocking. The cited books could not be read, which is left to the human reviewers.

## C01 — `Suggested.lean` still restates with `sorry` the twenty-one theorems its new docstring paragraph says Tau Ceti proves, beside its own copies of two Tau Ceti definitions

A reader who takes the file as the acceptance test sees 34 open statements where 13 remain, and the headlines that are still open on eigenvalue moduli (Lidskii for positive products in 5.3, Yamamoto in 5.4) are stated against the file's own `eigenvalueModuli` (line 95), not `LinearMap.eigenvalueModuli`, so the library's lemmas on the latter do not apply to them as written. The count of twenty-one is right: three in 1.1, one each in 2.2, 2.3, 2.4, two in 3.1, one in 3.5, Rotfel'd in 4.1, five in 4.2, two each in 5.1 and 5.2, Oppenheim's chain in 6.1 and the nilpotent sanity check. The local structure at line 63 has the five fields of `TauCeti.IsWeaklyLogMajorizedBy` (Tau Ceti `Analysis/Convex/LogMajorization.lean`), and the local definition at line 95 the body of `LinearMap.eigenvalueModuli` (`LinearAlgebra/Charpoly/EigenvalueModuli.lean`).

The smallest repair would drop the twenty-one restatements and the two local definitions, import those two modules, state 5.3, 5.4 and the two remaining sanity checks against the Tau Ceti definitions, and shorten the new paragraph to say that the README names the realising declarations. Two parenthetical names in the README would then take the name on their *In Tau Ceti* line: `sum_concave_singularValues_add_le` (4.1) and `re_det_le_norm_det_of_posSemidef` (4.2).

## C02 — Untouched text: `Suggested.lean`, line 382, and README 7.1: the local `IsChordal` is now a copy of a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `SimpleGraph.IsChordal` (`Combinatorics/SimpleGraph/Chordal/Basic.lean`) with the same body, `∀ n, 4 ≤ n → ¬cycleGraph n ⊴ G`, where `⊴` is Mathlib's notation for `SimpleGraph.IsIndContained`. The Grone–Johnson–Sá–Wolkowicz statement of 7.2 is therefore about a private predicate, and a proof would first have to identify the two. For a separate pull request: import that module, state 7.2 with `G.IsChordal`, and let the sentence of 7.1 name the Tau Ceti declaration instead of a verbatim copy.

## N01 — The new docstring paragraph names `IsWeaklyLogMajorizedBy` and `eigenvalueModuli` without their namespaces

In `Suggested.lean`, lines 42–44, the bare names read as the declarations of the same short names a few lines below. `TauCeti.IsWeaklyLogMajorizedBy` and `LinearMap.eigenvalueModuli` would say which are meant.

## The previous review

The previous review read this same head and had no finding. Its small correction (the restatements with `sorry`) and its format note (the bare names) stand unchanged, as C01 and N01 above. The two small corrections of the review before it are as it reported: the Gelfand formula is cited under Mathlib's current name `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` in README 5.4 and in the `#check` line (the old spelling survives at the pin only as a deprecated alias in `Analysis/Normed/Algebra/GelfandFormula.lean`), and every item the pinned Tau Ceti proves ends with its *In Tau Ceti* line.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definition = `TauCeti.IsWeaklyLogMajorizedBy` | `x = (1, 1/2)`, `y = (5/4, 1/4)` | products `1 ≤ 5/4`, `1/2 > 5/16`: fails; sums `1 ≤ 5/4`, `3/2 ≤ 3/2`: holds; five fields identical | line accurate | none |
| 1.1 implies weak majorization; transfer | `x = (1, 1)`, `y = (2, 1/2)`; `φ = t`, `φ = t²` | products `1 ≤ 2`, `1 ≤ 1`; sums `1 ≤ 2`, `2 ≤ 5/2`; squares `1 ≤ 4`, `2 ≤ 17/4` | same hypotheses as Tau Ceti's | none |
| 1.1 products | `x = u = (2, 1/2)`, `y = v = (2, 1)` | `xu = (4, 1/4)`, `yv = (4, 1)`: `4 ≤ 4`, `1 ≤ 4` | identical | none |
| 2.1 `LinearMap.eigenvalueModuli` | `diag(1, −2)`; `[[0,1],[0,0]]` | sorted norms `(2, 1)`, index 2 gives `0`; nilpotent: `0, 0` | same body; nilpotent lemma exists | none |
| 2.2 invariant form (Tau Ceti over any field) | `diag(1, 2)`, `s = {2}`; rotation of `ℝ²` | `V = span e₂`, dimension 1, charpoly `t − 2`; no real roots, so only `s = ∅`, `V = 0` | Tau Ceti more general | none |
| 2.3 compression bound | `A = diag(3,2,1)`; `v = w = (e₁,e₂)`, `(e₂,e₃)`; `k = 0` | `6 ≤ 6`; `2 ≤ 6`; `1 ≤ 1` | identical | none |
| 2.4 norm of `⋀ᵏA` | `diag(3,2,1)`, `k = 2, 0, 4` | minors `6, 3, 2`, max `6 = 3·2`; `1 = 1`; `0 = 3·2·1·0` | identical | none |
| 3.1 flags; Wielandt | `T = diag(3, 1)`, `i = (1)`, `i = (0)` | `M = E`: min Rayleigh `1 = λ₁`; lines: max Rayleigh `3 = λ₀` | identical, both halves | none |
| 3.5 normal Hoffman–Wielandt | `diag(1,0)`, `diag(0,1)`; `[[0,1],[0,0]]` against `0` | matchings `0` and `2`, distance `2`: `0 ≤ 2 ≤ 2`; non-normal: matchings `0`, distance `1` | identical; normality needed | none |
| 4.1 Rotfel'd (Tau Ceti drops `f 0 = 0`) | `f ≡ 1`, `n = 2`; `f = √t`, `A = 1`, `B = −1` | `2 ≤ 4`; `0 ≤ 2`; `f − f(0)` reduces to the README's form | Tau Ceti stronger | none |
| 4.1 Rotfel'd–Thompson | `G = H = diag(1, 0)` | `(1,1,0,0)` against `(2,0,0,0)`: `1 ≤ 2`, `2 ≤ 2`, totals `2 = 2` | identical | none |
| 4.2 Fan–Hoffman; Ky Fan; comparison | `T = [[0,1],[0,0]]` | `λ(H) = (½, −½) ≤ s(T) = (1, 0)`; real parts `(0,0) = ½(½,−½) + ½(−½,½)` | identical or more general (`𝕜`) | none |
| 4.2 Thompson's triangle inequality | `A = [[1,0],[0,0]]`, `B = [[0,1],[0,0]]` | `|A+B| = [[1,1],[1,1]]/√2`, `I − |A+B|` has eigenvalue `1 − √2 < 0` | unitaries needed, as stated | none |
| 4.2 Ostrowski–Taussky (`‖det H‖` in Tau Ceti) | `A = [[1,1],[−1,1]]`; `A = (i)` | `H = I`: `1 ≤ 2`; `H = 0`: `0 ≤ 1`; `det H ≥ 0` for semidefinite `H` | equivalent | none |
| 5.1 Weyl majorant, `φ`-sums | `T = [[1,1],[0,1]]` | moduli `(1,1)`, `s ≈ (1.618, 0.618)`: `1 ≤ 1.618`, `1 = 1`; `2 ≤ √5` | identical | none |
| 5.2 Horn; Thompson product (Tau Ceti rectangular) | `A = diag(2,1)`, `B` the swap; `A = I`, `B = [[0,1],[0,0]]` | `s(AB) = (2,1)`: `2 ≤ 2`, `2 ≤ 2`; `s(H) = (½,½)` against `(1,0)`: `½ ≤ 1`, `1 ≤ 1` | identical or stronger | none |
| 5.4 Gelfand formula, new name | `2I`; `[[0,1],[0,0]]` | `‖(2I)ᵐ‖^(1/m) = 2 = ρ`; `0` for `m ≥ 2`, `ρ = 0` | name current at the pin | none |
| 6.1 Oppenheim chain | `A = B = [[2,1],[1,2]]` | `9 ≤ 12 ≤ 15 ≤ 16` | identical | none |
| Prior formalization: neither library has Lidskii's majorization, Gelfand–Naimark inequalities, completions | text search of both pins | no "Lidskii"; "Gelfand–Naimark" only for C⋆-algebras; no partial-matrix or completion declaration | true | none |
| Docstring: twenty-one theorems proved | the 34 theorems of the file | 21 with a named Tau Ceti counterpart, 13 without | count right | C01 |
| 7.2 chordality (C02) | local definition against `SimpleGraph.IsChordal` | both `∀ n, 4 ≤ n → ¬cycleGraph n ⊴ G` | same predicate | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1, opening paragraph | SpectralSteepestDescent §2.1 | yes, on main ("Singular-value perturbation in Ky Fan norms") | yes: Lidskii's inequality and the singular-value form with the Ky Fan bound | section changed only by *In Tau Ceti* lines |
| 6.1, Schur's lower bound | SchattenClassesAndSchurMultipliers §6.1 | yes, on main ("The Schur product theorem") | ownership pointer for the upper half, nothing consumed | section changed only by an *In Tau Ceti* line |

- Library declarations opened at the pin: the 25 Tau Ceti declarations of the 23 new lines, in 17 files, each with the namespace written; Mathlib's Gelfand formula and its deprecated alias; Tau Ceti's `SimpleGraph.IsChordal`.
- Source locators checked against a text: 0; the change adds no locator.
- Record against the merge base: 7 layers at both ends, no heading, item or Lean declaration removed. Nothing changes outside the four folders the pull request owns.
- Pull-request text: the bullet on this folder matches the diff (record lines, Prior formalization, the rename in both files).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 34 `sorry` warnings, no other warning.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaborated signatures: `IsPartiallyPosDef` and `IsPatternCompletion` do not carry the section's `[Fintype V]`, `[DecidableEq V]`, which their bodies do not use; untouched text, no remark.
- The two other open pull requests that change this folder merge cleanly with this head; no id is dropped.

Overlap check: read OperatorTheory/Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans; none mentions weak log-majorization or any item the new lines record, and the change adds no object; nothing shared.

Source independence: changed passages only; 4 changed prose passages (the docstring paragraph, the end of Prior formalization, the comment before the `#check` lines, the renamed citation) and 23 record lines, none of which cites or paraphrases a source, so 0 passages compared with 0 sources; largest share Bhatia 1997, 37 of 93 mentions of a source by name; contents not compared, since no layer is added, removed or reordered and Bhatia's text could not be read.

Research link: by the README, 2.4 is the input to the multiplicative ergodic theorem in SubadditiveAndMultiplicativeErgodicTheorems, 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem (Bakonyi–Woerdeman 2011, Thm 2.2.4). Rests on the README only.

## Not verifiable

- The seeded sample (1.1, 2.1, 2.3, 2.4, 3.1, 3.3, 3.4, 4.2, 5.1, 5.2, 5.3, 5.4, 6.2, 7.2, 7.3) falls on locators the change does not touch. Bhatia 1997 and Marshall–Olkin–Arnold 2011 are recorded in the manifest as paywalled and cited by locator only; Horn–Johnson 1985 and 1991 and Bakonyi–Woerdeman 2011 are publisher editions not in the manifest, and no fetch was attempted for them in this round.
- The 25 Tau Ceti declarations were compared by reading their source at the pin, not by elaborating them beside the file.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the citations (37 of 93 mentions). Neither it nor the other four books was read, so wording and arrangement were not compared with them; this change adds no sourced text.
