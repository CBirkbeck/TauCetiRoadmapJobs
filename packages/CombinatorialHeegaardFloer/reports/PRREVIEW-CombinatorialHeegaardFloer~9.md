# Review of CombinatorialHeegaardFloer (pull request #7156 at cd2ae56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `84200f8`. Accepted: the changed passages (the Summary sentence, §3.7, §3.10, the Layer 3 Dependencies, the scope lines and the GeometricTopology contract) were checked against the book, the pinned Tau Ceti and GeometricTopology §§4.11 and 6.6 at this head, and no stated result is false or unsupported. The route of §3.10 through GeometricTopology §6.6 is sound: the torus grid presents the mirror of `TauCeti.torusKnot p q`, so `2τ(T_{p,q}) = (p − 1)(q − 1)`, and §6.6's theorem has exactly the hypotheses §3.10 verifies. Five small corrections and three format notes, none blocking; two corrections and one note concern untouched text. One question of numbering is left for a human.

## C01 — The grid Milnor conjecture and `|τ| ≤ u`, which §3.7 still presents as targets, are proved at the Tau Ceti pin, and `Suggested.lean` restates both with `sorry`

A reader of §3.7 (lines 643–649) and of the `Suggested.lean` docstring (line 17) takes these two results for open work. The pinned Tau Ceti has `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink` in `KnotTheory/Grid/TorusLink/Milnor.lean`, proved by the sandwich the new sentence of §3.7 describes, and `TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber` in `KnotTheory/Grid/CrossingChange/Tau.lean`. Read side by side, each has the statement of its `Suggested.lean` namesake (lines 107 and 117), up to explicit against implicit `p q`. The smallest repair keeps the statements of §3.7 and names these declarations on an `*In Tau Ceti:*` line after them; the two restatements then leave `Suggested.lean`, whose docstring lists them among the results proved at the pin, as it already does for the invariance of `τ`.

## C02 — Reading `2τ` as a function of smooth knots uses the invariance of the slice genus under isotopy, which §3.10 does not cite

GeometricTopology §6.6's theorem takes `ν` on every smooth knot in `S³`. With `ν(K) = 2τ(G)` for a grid `G` whose presented knot `K_G` is isotopic to `K`, the bound `ν(K) ≤ 2g_s(K)` needs `g_s(K_G) = g_s(K)`. The pinned `KnotTheory/Slice/Genus.lean` proves invariance of `TauCeti.sliceGenus` only under a change of parametrization with the same image, rotation, reversal and linear isometries. GeometricTopology §6.1 proves that `g_s` is a concordance invariant, which covers isotopic knots. Adding "GeometricTopology §6.1 (invariance of `g_s` under concordance, hence under isotopy)" to the *Needs:* line of §3.10 (line 776) and to the GeometricTopology contract (line 1574 on) closes this.

## C03 — The positive-braid formula in §3.10 omits that the closure is a knot

Line 771 states `2τ(K) = 2g_s(K) = 2g(K) = 1 + k − n` "for the closure `K` of a positive braid word with `n` strands and `k` letters". The word `σ₁²` on two strands closes to the Hopf link, where `1 + 2 − 2 = 1` is odd and `τ` of a knot is not defined. GeometricTopology §6.6 carries the hypothesis ("closes to a knot `K`"). Write "for a knot `K` that is the closure of a positive braid word …".

## C04 — The `Suggested.lean` docstring names only half of the Summary's new headline for knots in `S³`

The Summary (lines 24–25) now gives both `2τ ≤ 2g_s` and sharpness on torus knots as headlines for knots in `S³`. The §3.10 bullet of the docstring (line 35) names only `|τ(K)| ≤ g_s(K)` as not statable. The torus values `2τ(T_{p,q}) = (p − 1)(q − 1)` lack the same carrier, a map from grid knots to smooth knots, and could be named in that bullet; a clause saying that the resulting `g_s(T_{p,q})` statement is GeometricTopology §6.6's would tell the reader where it is stated.

## C05 — Untouched text: README §3.7 (lines 637–640, 658) and the Tau Ceti contract (lines 1514–1516) describe the crossing-change homotopies as unproved and name a declaration that is not at the pin

`TauCeti.GridDiagram.IsKnot.tau_swapColumns_mem_Icc_of_homotopy` occurs nowhere in the pinned Tau Ceti. The pin has the unconditional `TauCeti.GridDiagram.IsKnot.tau_swapColumns_mem_Icc_of_mem_columnArc` and `…_of_notMem_columnArc` (`KnotTheory/Grid/CrossingChange/Tau.lean`) and the homotopy equation `unblockedDifferential_crossingChangeHomotopy_add_eq` (`KnotTheory/Grid/CrossingChange/Homotopy/Equation.lean`). Replacing the name, dropping "conditional" and "its homotopy equation not proved", and naming these on an `*In Tau Ceti:*` line would bring the record up to the pin. For a separate pull request.

## N01 — `TauCeti.torusKnot` is on the *Needs:* line of §3.10 (line 778) but not in the Tau Ceti supplier contract; it belongs in the "Other knot theory" bullet (line 1527).

## N02 — `sliceGenus_torusKnot_of_le_two_mul_sliceGenus` (lines 769, 1579) is a declaration of GeometricTopology's `Suggested.lean`, not of Tau Ceti; saying so, or writing it with its namespace `TauCetiRoadmap.GeometricTopology`, tells the reader where to find it.

## N03 — Untouched text: README §5.4, *Needs:* line 1283: §5.4 needs §5.5, so Layer 5 is not in build order.

## Previous findings

The previous review read this same head and raised no finding. Its five small corrections and three format notes are not repaired (the head is unchanged); each was checked again and is restated above.

## Verified sound

| # | Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|---|
| 1 | Summary: for knots in `S³`, `2τ ≤ 2g_s`, sharp on torus knots | `T(2,3)`, `T(3,4)`, figure-eight, left trefoil, `T(1,q)` | `2 = 2`; `6 = 6`; `0 ≤ 2`; `−2 ≤ 2` (negative torus knots not claimed sharp); `0 = 0` | holds | C04 |
| 2 | §3.7: grid Milnor by the sandwich with `u` for `g_s` | `torusLink 1 2`, `torusLink 2 3`, `torusLink 1 1` | `2|τ| = 2 ≤ 2u ≤ 2`; `6 ≤ 2u ≤ 6`; Hopf: `gcd(2,2) = 2`, excluded, `u = ⊤`; OSSBOOK 5108–5112 is this argument | holds | C01 |
| 3 | §3.7 rule `τ(K₊) − 1 ≤ τ(K₋) ≤ τ(K₊)` (Theorem 6.1.7) | source at OSSBOOK line 4731 | source: `0 ≤ τ(K₊) − τ(K₋) ≤ 1`; rearranged, the same | holds | none |
| 4 | §3.10: `torusLink (p−1) (q−1)` presents the mirror of `TauCeti.torusKnot p q` | `(2,3)`; `p = 1`; `p = q = 1` | grid `1 2`: left trefoil (§2.1), `τ = −1`; `torusKnot 2 3` right-handed (pin docstring); `torusLink 0 _` unknot, `T(1,q)` unknot (GT §4.11) | holds | none |
| 5 | §3.10: `2τ(T_{p,q}) = (p − 1)(q − 1)` | `(2,3)`, `(3,4)`, `(3,7)`, `(1,q)` | pin `2τ = −pq`: `−2, −6, −12, 0`; negated by Cor 7.4.5: `2, 6, 12, 0`; book Prop 6.3.1: `τ(T_{−p,q}) = −(p−1)(q−1)/2` | holds | none |
| 6 | §3.10: GT §6.6 gives `g_s(T_{p,q}) = (p−1)(q−1)/2` and `u ≥` | `T(3,4)`; the Lean hypotheses | `6 ≤ ν ≤ 2g_s ≤ 2g = 6`, `g_s = 3` = Cor 8.1.3; `hν` from row 1, `htorus` asks `≥`, met with equality | holds | none |
| 7 | §3.10: `2τ = 2g_s = 2g = 1 + k − n` on positive braid closures | `σ₁³`; `(σ₁σ₂)⁴`; empty word, `n = 1`; `σ₁²` | `2`; `1 + 8 − 3 = 6 = 2τ(T(3,4))`; `0`; Hopf link, value `1` odd | holds for knots | C03 |
| 8 | §3.10: cobordism bound from Theorem 8.1.1 | `g = 0`; unknot to `T(2,3)`, `g = 1` | `|τ₀ − τ₁| ≤ 0`: concordance invariance; `|0 − 1| ≤ 1`; GT bound `|ν₀ − ν₁| ≤ 2g` is twice it | holds | none |
| 9 | §3.10: `2τ` read on all smooth knots | `ν(K) = 2τ(G)`, `K_G` isotopic to `K` | needs `g_s(K_G) = g_s(K)`; pin has range, rotation, reversal, isometry invariance only; GT §6.1 has concordance invariance | holds with GT §6.1 | C02 |
| 10 | §3.10: slice-torus needs additivity, not a target | GT §6.6 definition | homomorphism on the concordance group is asked there; the Milnor theorem and the two cobordism consequences do not ask it | holds | none |
| 11 | §3.10 Check (affected) | `T(3,4)`; figure-eight | `τ = 3 = g_s`; `τ = 0 < 1 = g_s` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.7 | GeometricTopology §6.6 (prose) | yes, at this head | yes: the sandwich `(p−1)(q−1) ≤ ν ≤ 2g_s ≤ 2g`, and the `g_s` and `u` forms | not a *Needs:* item |
| §3.10 | GeometricTopology §6.6 | yes, README and `Suggested.lean` at this head | yes: `ν ≤ 2g_s` on all knots and `ν(T(p,q)) ≥ (p−1)(q−1)` for coprime `p, q ≥ 1`; positive braids and subsurfaces from the cobordism bound and torus values | `ν` on `SmoothCircleEmbedding`; see C02 |
| §3.10 | GeometricTopology §4.11 | yes | yes: `T(p,q)` is the closure of `(σ₁⋯σ_{p−1})^q` for `p, q ≥ 2`, the unknot for `|p| ≤ 1` or `|q| ≤ 1`, mirror `T(p,−q)` | — |
| §3.10 | GeometricTopology §4.3 | yes | yes: Seifert surfaces and genus | unchanged |
| §3.10 | KhovanovHomology Layer 7 | yes, on main: movies and projective cobordism maps | yes | unchanged |
| Layer 3 Dependencies | GeometricTopology §§4.11, 6.6 | yes | yes | — |

- Source locators checked against OSSBOOK: Theorems 6.1.7, 8.1.1, 3.1.9 (Appendix B.4); Corollaries 6.1.8, 6.3.3, 7.4.5, 8.1.2, 8.1.3; Lemmas 6.3.4, 3.1.3, 3.3.10; Propositions 3.1.13, 6.3.1, B.5.1. Of the seeded sample, §3.7 is changed and §§2.1–2.3 and 3.8 are cited by the new §3.10: their locators are among these; the other sampled sections are untouched and unaffected.
- Library declarations opened at the pin: `TauCeti.torusKnot`, `mirror_torusKnot`, `rightHandedTrefoil` (`KnotTheory/TorusKnot.lean`); `TauCeti.sliceGenus` and its invariance lemmas (`KnotTheory/Slice/Genus.lean`); `two_mul_tau_torusLink` (`Grid/TorusLink/Tau.lean`); `unknottingNumber_toGridLink_torusLink` (`Grid/TorusLink/Milnor.lean`); `natAbs_tau_le_unknottingNumber`, `tau_swapColumns_mem_Icc_of_(not)Mem_columnArc` (`Grid/CrossingChange/Tau.lean`); `unblockedDifferential_crossingChangeHomotopy_add_eq` (`Grid/CrossingChange/Homotopy/Equation.lean`).
- Cross-roadmap citations resolved: GeometricTopology §§4.3, 4.11, 6.1, 6.6 at this head; KhovanovHomology Layer 7 on main. GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology, at their open heads, cite §§3.7 and 3.10 here: both keep their ids and subjects.
- README at the merge base against the head: no layer, section or item removed or renumbered; `Suggested.lean` unchanged.
- Automatic checks: all pass. Dependency check: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folder the pull request changes only its own GeometricTopology and EquivariantGlNLinkHomology folders.
- Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else; the seven elaborated signatures agree with the README, none lost a binder.
- Downstream use: the Milnor conjecture for knots in `S³` through `2τ`, 5 clauses: smooth knot → `TauCeti.SmoothCircleEmbedding`; `τ` of a smooth knot → §§2.1–2.3, Cromwell §2.2, §3.5; `2τ ≤ 2g_s` → §3.10 (Corollary 8.1.2), with GeometricTopology §6.1 for isotopy (C02); torus values → §2.3, GeometricTopology §4.11, `two_mul_tau_torusLink`, §3.8; deduction → GeometricTopology §6.6.
- The pull request's description agrees with the head for this folder: §3.10 applies §6.6, §3.7 keeps the grid form; no section or declaration is removed.

Overlap check: read GeometricTopology (this head), HeegaardFloer and KhovanovHomology (main), GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology (open heads, where they cite this roadmap). The derivation of the Milnor conjecture from a sharp slice bound is GeometricTopology §6.6's, cited here; GlNLinkHomologyFunctoriality §9.3 at its open head states a like deduction, a matter for the GeometricTopology folder's review. `τ` and the verification for `2τ` are this roadmap's alone; nothing else shared. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages (the Summary sentence, §3.7, the §3.10 route, its *Needs:* line, the scope lines) compared with 1 source (OSSBOOK at Corollaries 6.3.3, 8.1.2, 8.1.3 and Theorem 8.1.1), none shared beyond the attribution to Kronheimer and Mrowka; largest share OSSBOOK; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 proves combinatorially the invariance and `τ` bounds of Manolescu–Ozsváth–Szabó–Thurston (2007) and Sarkar (2011); §3.10 feeds `2τ` into GeometricTopology §6.6 (Livingston 2004, Lewark 2014) for Kronheimer–Mrowka's theorem (1993). Layer 4 is Némethi's lattice cohomology (2008) with Zemke (2021), Layer 5 Ozsváth–Stipsicz–Szabó's stable `HF̂` (2012). Rests on the README and the sources read.

Scope: mainstream mathematics — headline targets in Ozsváth–Stipsicz–Szabó, Grid Homology (AMS Math. Surveys Monogr. 208, 2015, linked from the authors' page), Adv. Math. 231 (2012) and Némethi, Publ. RIMS 44 (2008), verified on Crossref; §3.10's new consequences are Livingston's, Geom. Topol. 8 (2004), verified on arXiv. No target is the author's own.

## Not verifiable

- Livingston (Geom. Topol. 8, 2004) and Lewark (arXiv:1310.3100v3) were not opened: §3.10 names their results only through GeometricTopology §6.6, whose locators belong to that folder's review.

## Source issues

- none

## For the human reviewers

- §3.7 and §3.10 cite OSSBOOK Theorem 8.1.1 and Corollaries 6.3.3, 7.4.5, 8.1.2 in the numbering of the authors' version (README References). Whether it agrees with the printed AMS volume was not checked.
