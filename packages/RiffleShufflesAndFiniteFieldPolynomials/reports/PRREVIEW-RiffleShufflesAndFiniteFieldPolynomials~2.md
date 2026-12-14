# Review of RiffleShufflesAndFiniteFieldPolynomials (pull request #6060 at ee30c80)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `d091f12`. Accepted: no finding. The change moves the definitions of `standardize` and `descentSet` to PermutationStatistics §1.1 (a roadmap this pull request adds), restates the descent set on words, and rewrites 1.1 and 1.2 with `descentSet ⇑w⁻¹`; the two restated theorems were recomputed exhaustively for `d, q ≤ 3`, `n ≤ 4` with the word-level definitions and agree, the supplier section exists and defines both objects with the same bodies, the file elaborates, and no layer or item of the README on `main` is lost. There are three small corrections (the change leaves two `*Needs:*` lines and the Layer 1 dependencies pointing at 1.1 for a definition that now lives in the supplier; two concern untouched text and were raised in the earlier review) and two format notes, none blocking. One point is left to the human reviewers.

## C01 — Sections 1.3 and 3.1 still take `standardize` from 1.1, which no longer defines it, and the Layer 1 dependencies do not name the new supplier

After this change 1.1 opens "With `standardize` and `descentSet` of PermutationStatistics §1.1, prove", so the definition is the supplier's. The `*Needs:*` lines of 1.3 (line 191) and 3.1 (line 319) still read "1.1 (`standardize`)", and the "Dependencies" of Layer 1 (lines 200–201) list SymmetricFunctions 5.1 and Mathlib only. An implementer of 1.3 or 3.1 who follows the line is sent to a section whose only content is now the generating-polynomial theorem, which needs SymmetricFunctions 5.1 and which neither route uses (the route of 1.3 uses the definition and `Tuple.eq_sort_iff`; that of 3.1 the definition and `Tuple.sort`).

The smallest change: write "PermutationStatistics §1.1 (`standardize`)" in the two `*Needs:*` lines, and add PermutationStatistics §1.1 to the sentence under "Dependencies" of Layer 1.

## C02 — Untouched text: README, "Scope and ownership", "Not treated" (line 505): the pinned Tau Ceti has the Robinson–Schensted–Knuth correspondence

The parenthesis "no Robinson–Schensted–Knuth correspondence is available at the pins" is still there and still not true: `TauCeti.rsk` (`TauCeti/Combinatorics/Young/RSK.lean`) and `TauCeti.robinsonSchenstedKnuthEquiv` (`TauCeti/Combinatorics/Young/KnuthCorrespondence.lean`) exist at the pin. Raised in the earlier review; the change does not touch the sentence, so this is for a separate pull request: drop the parenthesis, or say what is in fact not planned (the Schur-function value of the law of the shape).

## C03 — Untouched text: README 1.2 and 1.3 and their Lean statements: the hypotheses `q ≥ 1` and `a, b ≥ 1` are not needed

Recomputed with the restated definitions: at `q = 0` the mass of `w` is `0 = C(n − 1 − d, n)/0ⁿ` for `1 ≤ n ≤ 4` and `1 = C(0, 0)/0⁰` for `n = 0`, so the formula of 1.2 holds without `hq`; the earlier review computed the same for 1.3. The hypotheses are untouched by this change; as before, they would be dropped or said to be kept for uniformity with Layer 4.

## N01 — "copied verbatim" holds for the bodies of `standardize` and `descentSet`, not for their binders

The supplier's file takes `{α} [LinearOrder α] {n}` from a `variable` line; the copies here bind `{n} {α} [LinearOrder α]` in the signature, so the order of the implicit arguments differs (it shows only under `@`). "with the same bodies" would be exact, or the binders could be put in the supplier's order.

## N02 — Untouched text: README Conventions (line 58) and 1.3: multiplicative convolution is written `∗`

Mathlib writes `∗ₘ` for `Measure.mconv` and `∗` for the additive `Measure.conv`; the Lean statement uses `∗ₘ`. Raised in the earlier review, unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Convention: `standardize` (now PermutationStatistics §1.1) | `1 1 0`; `1 0 1 0`; all words, `d ≤ 3`, `n ≤ 4`; `n = 0` | `1 1 0 ↦ 1 2 0` (supplier's Check); `1 0 1 0 ↦ [2,0,3,1]`; `standardize ⇑(standardize i) = standardize i` throughout | agrees with the supplier | none |
| Convention: `descentSet` on words, a permutation read as `⇑u` | `1 1 0` (a tie); all words as above; `n = 0, 1` | `{1}` for `1 1 0` and for its standardization: a tie is no descent; `descentSet ⇑(standardize i) = descentSet i` in every case; empty for `n ≤ 1` | on permutations equal to the definition on `main` | none |
| 1.1 generating polynomial, with `descentSet ⇑w⁻¹` | all `d ≤ 3`, `n ≤ 4`, every `w` (136 pairs), as multisets of monomials; `d = 0`; `n = 0` | both sides equal in all 136; `w = [2,0,3,1]`, `d = 2`: `w⁻¹ = [1,3,0,2]`, descents `{1}`, class has 1 word, polynomial gives 1; with `descentSet w = {0,2}` it gives 0 | true; the inverse is on the right side | none |
| 1.2 Bayer–Diaconis, with `#(descentSet ⇑w⁻¹)` | all `q ≤ 3`, `n ≤ 4`, every `w`; `q = 0` | mass equals `C(q+n−1−d, n)/qⁿ` in every case; `q = 2`, `n = 3`: counts `4,1,1,1,1,0` of 8; holds at `q = 0` too | true | C03 |
| Parsing of `⇑w⁻¹` | elaborated goal | Lean shows `descentSet ⇑(Equiv.symm w)`: the coercion of the inverse, not an inverse of the function | as the README says | none |
| 1.1 against Stanley, Theorem 2.1 | the statement at its locator | the theorem gives the probability of `w` as the fundamental function of the descent composition of `w⁻¹`, at a probability vector | agrees (inverse on the same side) | none |
| Record: README at `d091f12` against the head | layers 1–4, items 1.1–4.2 | 4 layers and 9 items at both; 1.1 keeps its id, title and theorem; the two definitions keep their full statement in the Conventions and their bodies in the Lean file | nothing removed or renumbered | none |
| 1.3 and 3.1, `*Needs:* 1.1 (standardize)` | the routes of both | each uses the definition only, not the theorem of 1.1 | pointer left behind by the change | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (and Conventions, Scope, supplier contracts) | PermutationStatistics §1.1 | yes, at this pull request's head (`### 1.1 Descent statistics of words`) | yes: defines `descentSet w` (zero-indexed, strict) and `standardize w` as the inverse of `Tuple.sort w`; bodies in its Lean file identical to the copies | a roadmap this pull request adds; its own `*Needs:*` lines do not cite this roadmap |
| 1.1 | SymmetricFunctions 5.1 | yes, on `main` | yes: `fundamentalQuasisymmetric d n R D` with zero-indexed `D`; body identical to the copy | unchanged citation on a changed line |

- Source locators checked against the text: 2 (the seeded sample where it falls in changed passages): Stanley2001 Theorem 2.1 (line 128, fourth page of the file) and Fulman1998 §1, Description 4 (line 66, second page); both support 1.1. The other seeded targets (1.2–4.2) lie in text the change does not alter beyond the notation `⇑w⁻¹` and were verified at the head the earlier review read.
- Library declarations opened at the pin: `Tuple.sort`, `Tuple.eq_sort_iff` (Mathlib, `Data/Fin/Tuple/Sort.lean`); `TauCeti.rsk` (`Combinatorics/Young/RSK.lean`), `TauCeti.robinsonSchenstedKnuthEquiv` (`Combinatorics/Young/KnuthCorrespondence.lean`). Neither library has a descent set or a standardization of words under these names; Tau Ceti's `Equiv.Perm.descentCount` is cited by the supplier, not here.
- Cross-roadmap citations resolved: 2 on changed lines (table above). Roadmaps on `main` that cite this one (SymbolicMethodAndCombinatorialClasses for 3.1, PolynomialsOverFiniteFields for 2.1) cite ids the change keeps.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. PermutationStatistics is not in the merge order yet and is checked as placed after its last supplier; it names this roadmap only in its conventions, its downstream consumers and its scope.
- Elaboration of `Suggested.lean`: no error, nine `sorry` warnings and nothing else. The elaborated types of `standardize`, `descentSet`, 1.1 and 1.2 were compared with the README: equal generality; `convPow` shows two unused section binders, as in its supplier's file (unchanged).
- One-tactic probe on a copy, for the two restated theorems (`rfl`, `simp`, `simp` with the definitions unfolded, `exact?`): neither closes. No declaration is added or removed, so the headline list is as accepted on `main`.
- The automatic checks passed. Outside the folder the pull request changes only PermutationStatistics and ExponentialFormulaAndLabelledStructures, each reviewed separately. The other open pull request that changes this roadmap (a metadata change) merges cleanly with this head.
- Earlier review: it had no finding. Of its remarks, the Robinson–Schensted–Knuth sentence (C02 here), the unused hypotheses (C03) and the `∗` notation (N02) stand in untouched text; its remark on a description concerned another pull request's text and does not apply. The pull request's description states this folder's change correctly (the two definitions cited from PermutationStatistics §1.1, the descent set now on words, the file still elaborating).

Overlap check: read CombinatoricsOfWords, RandomWalksOnFiniteGroups, PerfectSamplingAndMixingTimes (main), FactorizationStatisticsOfRandomPolynomials (open head) and PermutationStatistics (this pull request); standardization and the descent set of a word: owner PermutationStatistics §1.1, cited here; riffle shuffles, the Gessel–Reutenauer bijection and `I_q(d) = L(q, d)`: owner this roadmap, cited by FactorizationStatisticsOfRandomPolynomials; nothing else shared. MobiusFunctionsOfLattices on `main` keeps a one-indexed descent set of integer words of its own, which concerns the supplier's review, not this folder.

Source independence: changed passages only: 4 passages (the two Conventions items, the opening of 1.1, the supplier-contract entry) compared with 2 sources (Stanley2001 §2, Fulman1998 §1), none shared; largest share Fulman1998, 8 of 20 locators, unchanged; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layer 3 is the theorem of Diaconis, McGrath and Pitman (1995) through the bijection of Gessel and Reutenauer (1993); Layer 1 is the Bayer–Diaconis (1992) law in the form of Stanley (2001), Theorem 2.1; Fulman (2000, 2001) extends it to shuffles with cuts. Rests on the README's sources, of which Stanley2001 and Fulman1998 were read.

## Not verifiable

- The supplier's source for the two definitions (Stanley, *Enumerative Combinatorics* 1, §1.4 and §1.7) was not opened here: this folder cites the supplier's section, not the book, and uses the definitions only.
- The printed page numbers of Stanley2001 and Fulman1998 were read as the page positions of the arXiv files, which carry no cover sheet.

## Source issues

- none

## For the human reviewers

- Supplier in the same pull request: this revision of a roadmap on `main` takes `standardize` and `descentSet` from PermutationStatistics §1.1, a roadmap the same pull request adds and the merge order does not list yet; the two reach `main` together or not at all.
