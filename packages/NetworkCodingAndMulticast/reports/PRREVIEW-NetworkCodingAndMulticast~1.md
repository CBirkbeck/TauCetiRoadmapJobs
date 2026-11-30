# Review of NetworkCodingAndMulticast (pull request #3358 at d743bb1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and written-out route was recomputed (degenerate cases, the butterfly counts over `F₂` and `F₃`, the routing attainments, the field-size bounds) and nothing false was found; `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes under a one-tactic probe. There is one small correction and three format notes, none blocking. The source locators could not be checked, because neither Ho et al. nor Sanders–Egner–Tolhuizen could be read from a legal place; that, and the wording and arrangement comparison that depends on it, is left to the human reviewers.

## C01 — `Matrix.vecMul_injective_iff` is not in the file the supplier contract names

A reader who opens `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean` for this lemma (supplier contracts, "From Mathlib", line 489) finds only `vecMul_injective_iff_isUnit`, which is the square-matrix statement and not the one the route of 2.1 uses. At the pin the declaration is in `Mathlib/LinearAlgebra/Matrix/ToLin.lean`, line 185: `Function.Injective M.vecMul ↔ LinearIndependent R M.row`. Replace the file name; the description of the lemma is right.

## N01 — "`det(1 − K) = 1` for nilpotent `K`" needs its ring

In the route of 3.2 (line 269) the sentence is true for the matrix at hand (the generic `K` has entries in a polynomial ring over a field, and is strictly triangular in rank order), but as a statement about nilpotent matrices over a commutative ring it fails: the `1 × 1` matrix `(ε)` with `ε² = 0` has `det(1 − K) = 1 − ε`. The route of 2.2 is careful to say only "a unit". Would read better as "since `K` is strictly triangular for an ordering of the arrows by rank of their tails".

## N02 — Six targets carry a complete proof but no source locator

1.1, 2.1, 4.1, 4.2, 4.4 and 4.5 are marked "(Proved here.)" and their arguments are complete, so nothing is unsupported; a locator for the classical ones (the cut-set bound, the butterfly code, the `q + 1` bound for `k = 2`) would let a reader place them in the literature.

## N03 — In the example of Layer 1, `F` is both the arrow set and the field

"with `F` the bottleneck arrow `3 → 4` and the arrow `1 → 5` … `|F|² ≤ |F|²`" (line 104–105) uses `F` for the separating set and then for the field in the inequality. The set separates sink `5` only; naming it `C` (as 3.3 does) and saying "sink `5`" removes the clash.

## Questions for the author

- Which open copy of Ho et al. (2006) and which author copy of Sanders–Egner–Tolhuizen (2003) were read? The DOI landing pages of both are closed to the project's source service, so the locators of 2.2, 3.1, 3.2, 3.3 and 4.3 could not be checked here. A URL on the page of one of the authors would let the next reader verify them.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 cut-set bound | route re-derived; two-cycle Check; `s = t` | induction on rank of tails outside `S` closes; Check: `\|M\| = 2 > 1 = \|A\|^0` without rank; `ReachableWithout F s s` holds, statement empty | true | none |
| 2.1 linear codes | `h = 0`; two-cycle; `h >` in-degree | `0 = 0`; `1 − K` block `[[1,−1],[−1,1]]`, det 0; rank `≤ in(t) < h`, no decoding, both sides false | true | C01 (file name) |
| 2.2 transfer determinants | `h = 0`; `s = t`; butterfly `q = 3`, `q = 2`; cyclic network | 0×0 det `= 1 ≠ 0`; no `g` exists; minor at 5 `= ± a·k·q·b′·det(c₁,c₂)`, count `2⁸·48 = 12288` of `3¹²`; `6` of `2¹²`; generic inverse is junk `0` without rank | true | none |
| 3.1 linear multicast | `T = ∅`; `h = 0`; `C(4,2)` over `F₂`; covering lemma `n ≤ \|F\|` | all valuations; all valuations; 6 sinks `> 2`, no solution (3 lines in `F₂²`); `F_q²` = `q + 1` lines, not `q` | true | none |
| 3.2 random coding | `T = ∅`; `q = \|T\|`; `h = 0`, six sinks, `q = 2`; butterfly `q = 3`, `2` | `q^N = q^N`; bound 0; `q^N < 4q^N` without `q ≥ \|T\|`; `4096/177147 ≥ 1/19683`; `3/2048 ≥ 0`; block degree `≤ \|T\|` | true | N01 |
| 3.3 multicast TFAE | `h = 0`; `T = ∅`; `s ∈ T`; `\|T\| > \|F\|` | all three hold; all hold; (3) holds by trivial paths, (2) fails for `h ≥ 1`; `C(4,2)`, `F₂`: (3) holds, (1),(2) fail (no length-4 MDS on 2 letters) | true, both hypotheses needed | none |
| 4.1 butterfly routing | `ℓ = 0, 1, 2, 3, 4`; attainment `(3, 2)` | max `h = 0, 1, 3, 4, 6 = ⌊3ℓ/2⌋`; slot loads per arrow `2,2,1,1,2,2,1,1,2 ≤ 2`, both sinks receive `0,1,2` | true | none |
| 4.2 butterfly coding | any field, char 2 included | minors `det[(1,0),(1,1)] = 1`, `det[(0,1),(1,1)] = −1` | true | none |
| 4.3 combination routing | `k = 0`; `k > n`; `(4,2,3)`, `(4,2,6)`, `(5,3,3)`, `(3,2,2)` | `h = 0`, `0 ≤ nℓ`; `ℓ = 0, h = 5`: `5·1 ≤ 0` false, hypothesis needed; `h = 4, 8, 5, 3` meet `12, 24, 15, 6` | true | none |
| 4.4 combination coding | `k = 0`; `k = 1`; `n = \|F\| + 1`; infinite `F` | sink `∅` decodes; nonzero columns; expansion leaves `(k−1)` Vandermonde `≠ 0`; `ENat.card = ⊤` | true | none |
| 4.5 field size bound | `n = 0, 1`; `q = 2, 3` | no sinks, `n ≤ q + 1`; `q + 1 = 3, 4` lines; `(1,0),(0,1),(1,1),(1,2)` pairwise independent over `F₃` | true | none |
| Definitions (`IsNetworkCode`, `Decodes`, `IsRoutingScheme`, masks of `B`, `K`) | tail with no incoming arrow; duplicate slots; arrow into `s` | symbol constant; harmless for counts; column 0, excluded by `s ∉ T` | intended objects | none |

- Source locators checked against the text: 0 of 7 (see Not verifiable).
- Library declarations opened at the pin: 14. Mathlib: `Fintype.card_le_of_injective` (`Data/Fintype/Card.lean:240`), `IsNilpotent.isUnit_one_sub` (`RingTheory/Nilpotent/Basic.lean:69`), `Matrix.isUnit_iff_isUnit_det` (`NonsingularInverse.lean:125`), `mul_nonsing_inv` (`:209`), `inv_eq_right_inv` (`:474`), `Matrix.vecMul_injective_iff` (`Matrix/ToLin.lean:185`), `rank_eq_finrank_span_row` (`Matrix/Rank.lean:577`), `linearIndependent_iff_card_eq_finrank_span` (`Dimension/OrzechProperty.lean:41`), `RingHom.map_det` (`Determinant/Basic.lean:321`), `det_fromBlocks₂₂` (`SchurComplement.lean:383`), `schwartz_zippel_totalDegree` (`MvPolynomial/SchwartzZippel.lean:192`), `det_vandermonde_ne_zero_iff` (`Vandermonde.lean:234`). Tau Ceti: `ReachableWithout` (`Network/Walk.lean:715`), `ArrowWalk.IsPath` (`:251`, vertices without repetition, which the routes of 2.2 and 3.1 need), `forall_reachableWithout_iff_exists_paths` (`Network/Menger/Edge.lean:172`).
- Cross-roadmap citations resolved: 2 (GraphConnectivityAndFlows names Edmonds' disjoint arborescences as outside its scope, README line 2179 on main; BoundsOnCodes Layer 4 on main owns MDS and generalized Reed–Solomon codes; neither is a supplier).
- Duplication: no network code, multicast, butterfly network or combination network in the pinned Mathlib or Tau Ceti, on main, or at the open heads.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else. Elaborated types of all 26 declarations compared with the README statements: they agree; the instance binders missing from `CoeffIndex`, `sourceMatrix` and `transferMatrix` are ones those definitions do not use.
- Padding probe: each of the 11 theorems tried with `rfl`, `simp`, `decide`, `infer_instance`, `omega`, `aesop`; none closes.
- Headline theorems (1.1, 3.1, 3.2, 3.3, 4.1–4.5, with 2.1 and 2.2 as their interfaces) are all stated in `Suggested.lean`; none is declared not statable.

Overlap check: read ChannelCoding, ChannelPolarization, PermutationRoutingAndRearrangeableNetworks, GraphConnectivityAndFlows, DirectedMatrixTreeAndBEST; nothing shared (the butterfly of PermutationRoutingAndRearrangeableNetworks is the permutation network, a different object, as the scope section here says).

Source independence: 0 passages compared with 0 sources, because neither cited text could be read; largest share Ho et al. (2006), 4 of 7 locator lines; contents not compared with Ho et al. (table of contents not read). The layers (codes and the cut bound, linear codes, existence, examples) are ordered by their dependency lines 2.1 → 2.2 → 3.1, 3.2 → 3.3.

Research link: the headline targets are the multicast theorem of Ahlswede–Cai–Li–Yeung (2000), the algebraic framework of Koetter–Médard (2003), the field-size theorem of Sanders–Egner–Tolhuizen (2003) and Jaggi et al. (2005), and the random-coding bound of Ho et al. (2006); this rests on the README's locators and references, not on the texts.

## Not verifiable

- Ho et al. (2006), Section III Lemmas 1–2 with Appendix A, Theorem 1, Theorem 2, Section I (cited in 2.2, 3.1, 3.2, 3.3): the DOI 10.1109/TIT.2006.881746 resolves only to the publisher's page, which the source service does not class as open.
- Sanders, Egner, Tolhuizen (2003), Theorem 1, Lemma 6, Theorem 9, Section 1 (cited in 3.1, 3.3, 4.3): the DOI 10.1145/777412.777464 is refused by the publisher's host.
- Ahlswede–Cai–Li–Yeung (2000) and Koetter–Médard (2003): cited through the two texts above, which were not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Ho et al. (2006), the source with the largest share of locators (4 of 7 lines), could not be read: no locator was checked, and the wording and arrangement comparisons were not made against it or against Sanders–Egner–Tolhuizen (2003).
- **Licence.** The README's "Prior formalization" names two public Lean repositories, coded-sorting-lean (MIT) and theorem-atlas (no licence file), and says nothing is taken from them; neither repository was opened in this review, so `Suggested.lean` was not compared with them.
