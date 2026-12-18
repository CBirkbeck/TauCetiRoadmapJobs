# Review of CombinatorialHeegaardFloer (pull request #7156 at cd2ae56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `84200f8`. Accepted. The re-routing of §3.10 through GeometricTopology §6.6 is mathematically sound: the torus grid presents the mirror of `TauCeti.torusKnot p q`, `2τ = (p − 1)(q − 1)` on the positive torus knot, and §6.6's theorem and its consequences say what §3.10 takes from them. Five small corrections and three format notes, none blocking. The most useful correction: the pinned Tau Ceti already proves the grid Milnor conjecture and `|τ| ≤ u`, yet §3.7 and `Suggested.lean` still treat them as open. Two of the corrections and one format note concern untouched text. The only question left for a human is the one carried over about the book's numbering.

## C01 — The grid Milnor conjecture and `|τ| ≤ u`, which the rewritten §3.7 still presents as targets, are proved at the Tau Ceti pin, and `Suggested.lean` restates both with `sorry`

A reader of §3.7 (lines 643–653, whose opening sentences are untouched) and of the `Suggested.lean` docstring (line 17) would take these to be open work. The pin (Tau Ceti `f98bd9c`) has `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink` in `KnotTheory/Grid/TorusLink/Milnor.lean`, proved by the very sandwich the new sentence describes. It also has its general upper bound `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink_le` (Lemma 6.3.4) and `TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber` in `KnotTheory/Grid/CrossingChange/Tau.lean`. In a copy of `Suggested.lean`, `natAbs_tau_le_unknottingNumber` closes with `exact TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber hL K`, and `unknottingNumber_toGridLink_torusLink` closes with `exact TauCeti.GridLink.unknottingNumber_toGridLink_torusLink p q h`. Both statements are identical to the pinned ones. The smallest repair keeps the §3.7 statements as they are and names these declarations on an `*In Tau Ceti:*` line after them. The two restatements would then leave `Suggested.lean`, whose docstring would list them, as it already lists the invariance of `GH⁻` and of `τ`, among the results proved at the pin.

## C02 — Reading `2τ` as a function of smooth knots uses the invariance of the slice genus under ambient isotopy, which §3.10 does not cite

GeometricTopology §6.6's theorem takes `ν` on every `SmoothCircleEmbedding` into `S³`. Setting `ν(K) = 2τ(G)` for a grid `G` whose knot `K_G` is isotopic to `K`, the bound `ν(K) ≤ 2g_s(K)` needs `g_s(K_G) = g_s(K)`. The pin proves invariance of `TauCeti.sliceGenus` only under change of image-preserving parametrization, rotation, reversal and linear isometries (`KnotTheory/Slice/Genus.lean`). GeometricTopology §6.1 proves concordance invariance of `g_s`, and with the native `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic.concordant` that gives isotopy invariance. Adding "GeometricTopology §6.1 (invariance of `g_s` under concordance, hence isotopy)" to the *Needs:* line of §3.10 (line 776) and to the GeometricTopology contract (from line 1571) would close this.

## C03 — The positive-braid formula in §3.10 omits that the closure is a knot

Line 771 states `2τ(K) = 2g_s(K) = 2g(K) = 1 + k − n` "for the closure `K` of a positive braid word with `n` strands and `k` letters". The word `σ₁²` on two strands closes to the Hopf link: `1 + 2 − 2 = 1` is odd and `τ` is not defined there. GeometricTopology §6.6 has the hypothesis ("closes to a knot `K`"). Write "for a knot `K` that is the closure of a positive braid word …".

## C04 — The `Suggested.lean` docstring names only half of the Summary's new headline for knots in `S³`

The Summary (lines 24–25) now gives both `2τ ≤ 2g_s` and the torus values `2τ(T_{p,q}) = (p − 1)(q − 1)` as headlines for knots in `S³`. The docstring's §3.10 bullet (line 35) names only `|τ(K)| ≤ g_s(K)` as not statable. The torus values lack the same carrier, a map from grids to smooth knots, and could be named in the same bullet. The Kronheimer–Mrowka statement that §3.10 now reaches, `g_s(TauCeti.torusKnot p q) = (p − 1)(q − 1)/2` for coprime `p, q ≥ 1`, is statable at the pin (a probe statement against `TauCeti.sliceGenus` and `TauCeti.torusKnot` elaborates). If it is left to GeometricTopology §6.6 by design, one docstring sentence saying so would tell the reader.

## C05 — Untouched text: §3.7 (lines 636–640, 658) and the Tau Ceti contract (lines 1514–1516) describe the crossing-change homotopies as unproved and name a declaration that is not at the pin

`TauCeti.GridDiagram.IsKnot.tau_swapColumns_mem_Icc_of_homotopy` does not exist at `f98bd9c`. The pin has the unconditional inequalities `TauCeti.GridDiagram.IsKnot.tau_swapColumns_mem_Icc_of_mem_columnArc` and `…_of_notMem_columnArc`, and the homotopy equation `TauCeti.GridDiagram.unblockedDifferential_crossingChangeHomotopy_add_eq` (`KnotTheory/Grid/CrossingChange/Homotopy/Equation.lean`). Replacing the name, dropping "conditional" and "its homotopy equation not proved", and naming these on an `*In Tau Ceti:*` line for the crossing-change item would bring the record up to the pin. This is for a separate pull request, together with C01's restatements if this one does not take them up.

## N01 — `TauCeti.torusKnot` is on the *Needs:* line of §3.10 (line 778) but not in the Tau Ceti supplier contract; it belongs in the "Other knot theory" bullet (line 1527).

## N02 — `sliceGenus_torusKnot_of_le_two_mul_sliceGenus` (lines 769, 1579) is a declaration of GeometricTopology's `Suggested.lean`, not of Tau Ceti. Writing it with its namespace, `TauCetiRoadmap.GeometricTopology.`, would tell the reader where it is.

## N03 — Untouched text: README §5.4, *Needs:* line 1283: §5.4 still needs §5.5, so Layer 5 is not in build order (the format note of the previous review, not repaired).

## Questions for the author

- GlNLinkHomologyFunctoriality §9.3, at its open head, states the same deduction of `g_s(T(p, q))` from slice-torus bounds (`sliceGenus_torusKnot_of_isSliceTorusBound`). EquivariantKhovanovHomology §7.5 cites it there. Is §9.3 meant to cite GeometricTopology §6.6 once this merges? That object lies outside this folder, so this review leaves it to the GeometricTopology review.

## Previous findings

The previous review (of `8be14e7`) raised no finding and no open small correction. Its format note N01 (§5.4 needs §5.5) is not repaired. It lies in untouched text that this change does not affect, so it is restated as N03.

## Verified sound

Scope of the review: the 54 changed lines (the Summary sentence, §3.7, §3.10, the Layer 3 Dependencies, scope and ownership, the GeometricTopology contract). Also the untouched passages that cite §3.7 or §3.10: the Layer 3 Examples, the §3.10 Check, how-to-read. None of the seeded sample falls in the changed passages. §§2.1–2.3 and §3.8, newly cited by §3.10, were read for what §3.10 takes from them.

| # | Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|---|
| 1 | Summary: for knots in `S³`, `2τ ≤ 2g_s`, sharp on torus knots | `T(2,3)`, `T(3,4)`, figure-eight, left trefoil, `T(1,q)` | `2 = 2`; `6 = 6`; `0 ≤ 2`; `−2 ≤ 2` (not sharp, only positive torus knots claimed); `0 = 0` | holds | C04 (docstring) |
| 2 | §3.7: grid Milnor by the sandwich, `u` in place of `g_s` | `torusLink 2 3`, `torusLink 1 4`, `torusLink 1 1` | `6 = 2|τ| ≤ 2u ≤ 6` (Lemma 6.3.4); `4 ≤ 2u ≤ 4`; Hopf link excluded by coprimality; OSSBOOK 5086–5112 is this argument | holds | C01 |
| 3 | §3.10: `torusLink (p−1)(q−1)` presents the mirror of `TauCeti.torusKnot p q` | `(2,3)`; `p = 1`; `q = 1` | left trefoil (README §2.1, Tau Ceti `τ = −1`) vs right-handed `(2,3)` (TorusKnot.lean docstring); `torusLink 0 _` unknot (`toGridLink_torusLink_zero_left`) = `T(1,q)` unknot (GT 4.11); `torusLink _ 0` unknot grid | holds | none |
| 4 | §3.10: `2τ(T_{p,q}) = (p − 1)(q − 1)` | `(2,3)`, `(3,4)`, `(2,5)`, `(3,7)`, `(1,q)` | grid `−2, −6, −4, −12, 0` negated by §3.8 (Cor 7.4.5, OSSBOOK 5631) gives `2, 6, 4, 12, 0`; `−σ(T(3,7)) = 8 ≠ 12` (GT Check) | holds | none |
| 5 | §3.10: GT §6.6 theorem gives `g_s(T) = (p−1)(q−1)/2`, `u ≥` | `T(3,4)`; Lean hypotheses | `g_s = 3` = OSSBOOK Cor 8.1.3 (5682); `u ≥ 3`, with Lemma 6.3.4 `u = 3`; `htorus` is `≥`, met with equality; `hν` from row 1 | holds | none |
| 6 | §3.10: `2τ = 2g_s = 2g = 1 + k − n`, positive braids | `σ₁³`; `(σ₁σ₂)⁴`; `10₁₃₉`; empty word, `n = 1`; `σ₁²` | `2`; `6 = 2τ(T(3,4))`; `8`, `τ = 4`; `0`; Hopf link, value `1` odd, `τ` undefined | holds for knots | C03 |
| 7 | §3.10: Livingston's subsurface values | `G = F` for `T(2,3)`; `G` a disc | `ν(T) = 2g(F) = 2`; `K` unknot, `0 = 0` | holds | none |
| 8 | §3.10: slice-torus also needs additivity | the GT §6.6 axioms | concordance invariance = Thm 8.1.1 at `g = 0` (OSSBOOK 5668); (slice) Cor 8.1.2; (torus) row 4; additivity not a target, adapter owned by GT Part II (Downstream consumers) | holds | none |
| 9 | §3.10: `2τ` read on all smooth knots | `ν(K) = 2τ(G_K)` with `K_{G_K}` isotopic to `K` | needs `g_s(K_{G_K}) = g_s(K)`; pin: only range, rotate, reverse, isometry invariance (Slice/Genus.lean); GT 6.1 has concordance invariance | holds with GT 6.1 | C02 |
| 10 | §3.10 Check (affected) | `T(3,4)`; figure-eight | `τ = 3 = g_s`; `τ = 0 < 1 = g_s` (GT 6.1 Checks) | holds | none |
| 11 | Layer 3 Examples, Milnor for `T(2,3)`, `T(3,4)` (cites §3.7) | grid values | `|τ| = 1 = u`; `|τ| = 3`, `u ≤ 3` gives `3`; matches pinned `unknottingNumber_toGridLink_torusLink_two_three` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.7 | GeometricTopology §6.6 (prose) | yes, at this head | yes: the sandwich argument; the `g_s` and `u` forms in `S³` | prose comparison, not a *Needs:* item |
| §3.10 | GeometricTopology §6.6, `sliceGenus_torusKnot_of_le_two_mul_sliceGenus` | yes, README §6.6 and GT `Suggested.lean` | yes: `ν ≤ 2g_s` on all knots, `ν(T(p,q)) ≥ (p−1)(q−1)`, `p, q ≥ 1` coprime | Lean names `TauCeti.torusKnot`, `TauCeti.sliceGenus` as here |
| §3.10 | GeometricTopology §6.6, `g_s ≤ u`, positive braids, subsurfaces | yes | yes, for `ν` with the cobordism bound (6.5 connected link cobordisms) and torus values | Thm 8.1.1 is for smooth genus-`g` cobordisms in `[0,1] × S³`: same notion |
| §3.10 | GeometricTopology §4.11 | yes (main and head) | yes: `T(p,q)` closure of `(σ₁⋯σ_{p−1})^q` for `p, q ≥ 2`; unknot for `|p| ≤ 1` | — |
| §3.10 | GeometricTopology §4.3 | yes | yes, Seifert genus | unchanged citation |
| §3.10 | KhovanovHomology Layer 7 | yes, main, "movies and projective cobordism maps" | yes, movie presentation of link cobordisms | unchanged citation |
| Layer 3 Dependencies, scope, contract | GeometricTopology §§4.11, 6.6 | yes | yes | — |

- Downstream use: the Milnor conjecture for knots in `S³` through `2τ`, 5 clauses: smooth knot → `TauCeti.SmoothCircleEmbedding`; `τ` of a smooth knot → §§2.1–2.3, Cromwell §2.2, Tau Ceti `tau_eq_of_movesTo`; `2τ ≤ 2g_s` → §3.10 (Cor 8.1.2) plus GT §6.1 for isotopy (C02); torus values → §2.3, GT §4.11, Tau Ceti `two_mul_tau_torusLink`, §3.8; deduction → GT §6.6 `sliceGenus_torusKnot_of_le_two_mul_sliceGenus`.
- Source locators checked against OSSBOOK this round: Theorems 6.1.7, 8.1.1; Corollaries 6.1.8, 6.3.3, 7.4.5, 8.1.2, 8.1.3; Lemmas 3.1.3, 3.3.10, 6.3.4; Propositions 3.1.13, 6.1.4; Theorem 3.1.9 with Appendix B.4.
- Library declarations opened at the pin: `TauCeti.torusKnot` (KnotTheory/TorusKnot.lean, right-handed `(2,3)`), `TauCeti.sliceGenus` and its invariance lemmas (KnotTheory/Slice/Genus.lean), `TauCeti.KnotCobordism`, `.genus`, `TauCeti.cobordismDistance` (KnotTheory/Cobordism/Basic.lean), `TauCeti.GridDiagram.two_mul_tau_torusLink` (Grid/TorusLink/Tau.lean, `[Field K] [CharP K 2]`), `toGridLink_torusLink_zero_left`, `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink(_le)`, `TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber`, `tau_swapColumns_mem_Icc_of_(not)Mem_columnArc`, `unblockedDifferential_crossingChangeHomotopy_add_eq`, `SmoothAmbientIsotopic.concordant`.
- Cross-roadmap citations resolved: GeometricTopology §§4.3, 4.11, 6.1, 6.5, 6.6 at this head; KhovanovHomology Layer 7 on main; GlNLinkHomologyFunctoriality §9.3 and EquivariantKhovanovHomology §7.5 at their open heads (they cite §§3.7, 3.10 here, which keep their ids and subjects).
- Automatic checks: all pass; the bare `import Mathlib` note is not a remark. Dependency check: `depcheck: 41 roadmaps, 134 edges, 0 problem(s)`. Outside the folder, only the pull request's own GeometricTopology and EquivariantGlNLinkHomology folders change.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. The file is unchanged, and its elaborated signatures agree with the README statements. One-tactic probe (C01): two theorems close by `exact` of a pinned lemma, after building `TauCeti.KnotTheory.Grid.TorusLink.Milnor`.
- A probe statement of `g_s(TauCeti.torusKnot p q) = ((p − 1)(q − 1)/2).toNat` elaborates with the local `finrank_euclideanSpace_fin_succ_fact` instance (C04).
- Overlap check: read GeometricTopology (head), GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology (open heads), HeegaardFloer and KhovanovHomology (main), OddKhovanovHomology (open, by vocabulary). The derivation of the Milnor conjecture from a sharp slice bound is owned by GeometricTopology §6.6, cited here; GlNLinkHomologyFunctoriality §9.3 also states one (question above; for the GeometricTopology review). The verification for `2τ` and `τ` itself: this roadmap only. Nothing else is shared.

Source independence: changed passages only; 5 passages (Summary sentence, §3.7, §3.10 route, §3.10 *Needs:*, scope lines) compared with 1 source (OSSBOOK, Corollaries 6.3.3 and 8.1.3, Theorem 8.1.1), none shared beyond the dozen-word historical attribution to Kronheimer and Mrowka; largest share OSSBOOK, about 90 of about 180 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layer 3 proves combinatorially the invariance and `τ` bounds of Manolescu–Ozsváth–Szabó–Thurston (2007) and Sarkar (2011); §3.10 feeds `2τ` into GeometricTopology §6.6 (Livingston 2004, Lewark 2014) for Kronheimer–Mrowka's theorem (1993). Layer 4 is Némethi's lattice cohomology (2008) with Zemke (2021), Layer 5 Ozsváth–Stipsicz–Szabó's stable `HF̂` (2012). Rests on the README and sources read.

Scope: mainstream mathematics — headline targets in Ozsváth–Stipsicz–Szabó, Grid Homology (AMS Math. Surveys Monogr. 208, 2015, linked from the authors' page), Adv. Math. 231 (2012) and Némethi, Publ. RIMS 44 (2008), verified on Crossref; §3.10's new consequences are Livingston's, Geom. Topol. 8 (2004), verified on arXiv. No target is the author's own.

## Not verifiable

- Livingston (Geom. Topol. 8, 2004) and Lewark (arXiv:1310.3100v3): not opened. §3.10 names "Livingston's values" only through GeometricTopology §6.6, whose locators belong to that review.
- The AMS page for OSSBOOK's printed volume refused the fetch. The venue rests on the authors' page, which links the printed volume in that series.

## Source issues

- none

## For the human reviewers

- The rewritten §3.7 and §3.10 cite OSSBOOK Theorem 8.1.1 and Corollaries 6.3.3, 7.4.5, 8.1.2 in the authors' version's numbering (References). Whether this numbering agrees with the printed AMS volume was not checked.
