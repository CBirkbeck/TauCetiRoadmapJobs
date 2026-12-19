# Review of CombinatorialHeegaardFloer (pull request #7156 at 4fca7de)
**Verdict:** accepted

**Summary.** An incremental re-review of the 57 lines changed since `cd2ae56`, and of the pull request's title and description against this head. Accepted: the four small corrections the change addresses are repaired correctly (the `*In Tau Ceti:*` line of §3.7 names two theorems that the pinned Tau Ceti proves with exactly the statements removed from `Suggested.lean`; §3.10 now cites GeometricTopology §6.1, which states the concordance invariance it uses; the positive-braid formula carries the knot hypothesis; the docstring names the torus values), no repair introduced a problem, and the title and description agree with the head. One small correction and three format notes remain, all about text this change did not touch, none blocking. One question of numbering is left for a human.

## C01 — Untouched text: README §3.7 and the Tau Ceti contract still describe the crossing-change homotopies as unproved and name a declaration that is not at the pin

In §3.7 (lines 637–639 and 660) and in the "Crossing changes and unknotting" bullet of the Tau Ceti contract (lines 1518–1520), the README names `TauCeti.GridDiagram.IsKnot.tau_swapColumns_mem_Icc_of_homotopy`, calls the crossing change inequality "conditional", and says of `crossingChangeHomotopy` "its homotopy equation not proved". That name occurs nowhere in the pinned Tau Ceti; the pin has the unconditional `TauCeti.GridDiagram.IsKnot.tau_swapColumns_mem_Icc_of_mem_columnArc` and `…_of_notMem_columnArc` (`KnotTheory/Grid/CrossingChange/Tau.lean`), and the new `*In Tau Ceti:*` line of §3.7 names a theorem proved from them, so the section now reads as conditional and proved at once. Replace the name by these two, drop "conditional" and "its homotopy equation not proved", and add them to the `*In Tau Ceti:*` line. It can go in a separate pull request.

## N01 — `TauCeti.torusKnot` is on the *Needs:* line of §3.10 (line 780) and in the `Suggested.lean` docstring but not in the Tau Ceti supplier contract; it belongs in the "Other knot theory" bullet.

## N02 — `sliceGenus_torusKnot_of_le_two_mul_sliceGenus` (§3.10 and the GeometricTopology contract) is a declaration of GeometricTopology's `Suggested.lean`, not of Tau Ceti; writing it with its namespace `TauCetiRoadmap.GeometricTopology` would tell the reader where to find it.

## N03 — Untouched text: the *Needs:* line of §5.4 lists §5.5, so Layer 5 is not in build order.

## Previous findings

The previous review, of `cd2ae56`, raised no finding (no R01). Its small corrections and format notes at this head:

- C01 (§3.7 results proved at the pin, restated with `sorry`) — repaired: "*In Tau Ceti:* `TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber`, `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink`"; the two restatements are gone and the docstring says "none of them is restated here".
- C02 (isotopy invariance of `g_s` not cited) — repaired: "§6.1 (invariance of `g_s` under concordance, hence under isotopy)" on the *Needs:* line of §3.10, in the Layer 3 Dependencies and in the GeometricTopology contract.
- C03 (positive braids without the knot hypothesis) — repaired: "for a knot `K` that is the closure of a positive braid word with `n` strands and `k` letters".
- C04 (docstring names half of the §3.10 headline) — repaired: "`|τ(K)| ≤ g_s(K)` and the torus values `2τ(T_{p,q}) = (p − 1)(q − 1)` (§3.10): no map from grid knots to smooth knots …; the resulting `g_s(T_{p,q})` … is GeometricTopology §6.6's theorem".
- C05 (stale crossing-change text) — not repaired; C01 above.
- N01, N02, N03 — not repaired; written again above.

## Verified sound

| # | Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|---|
| 1 | §3.7 `*In Tau Ceti:*`: `natAbs_tau_le_unknottingNumber` is `|τ(L)| ≤ u(L)` for a grid knot, field of characteristic two | pin statement against the README and the removed declaration; trefoil grid; unknot | pin: `((hL.tau K).natAbs : ℕ∞) ≤ L.unknottingNumber`, `[Field K] [CharP K 2]`, identical; `|−1| = 1 ≤ 1`; `0 ≤ 0` | holds, proved at the pin | none |
| 2 | §3.7 `*In Tau Ceti:*`: `unknottingNumber_toGridLink_torusLink` is the grid Milnor statement | `torusLink 1 2`, `2 3`, `1 1`, `0 q` | pin: `(p+1).Coprime (q+1) → u = (p*q/2 : ℕ)`; `1 = 2/2`; `3 = 6/2`; Hopf `gcd(2,2) = 2` excluded (pin's `_eq_ite` gives `⊤`); `0 = 0` | holds, proved at the pin (explicit `p q` there) | none |
| 3 | §3.10: `2τ(K) = 2g_s(K) = 2g(K) = 1 + k − n` for a knot closing a positive braid word | `σ₁³`; `(σ₁σ₂)⁴`; empty word on one strand; `σ₁²` | `1+3−2 = 2 = 2g(T(2,3))`; `1+8−3 = 6 = 2g(T(3,4))`; `0`; Hopf link, value `1` odd: now excluded by "a knot" | holds; agrees with GeometricTopology §6.6 ("closes to a knot `K`") | none |
| 4 | §3.10 *Needs:*: §6.1 gives `g_s(K_G) = g_s(K)` for the knot `K_G` a grid presents and an isotopic `K` | `ν(K) = 2τ(G)` on a `K` isotopic to `K_G` | §6.1: ambient isotopic ⇒ concordant (`SmoothAmbientIsotopic.concordant`); `g_s` equal on smoothly concordant knots; so `ν(K) ≤ 2g_s(K_G) = 2g_s(K)` | holds | none |
| 5 | Docstring: torus values `2τ(T_{p,q}) = (p−1)(q−1)` not statable; `g_s(T_{p,q})` is §6.6's | `(2,3)`, `(3,4)`, `(1,q)` | pin grid value `2τ = −pq` on `torusLink (p−1) (q−1)`: `−2, −6, 0`; mirrored: `2, 6, 0` = `(p−1)(q−1)`; §6.6 theorem needs `≥`, met with equality | holds; no grid-to-smooth map at the pin, as said | none |

The rows of the previous review for untouched statements stand as in the previous review, of `cd2ae56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.10 | GeometricTopology §6.1 | yes, at this head | yes: "the slice genera are concordance invariants", `g_s(K) = g_s(K')` for smoothly concordant knots, and ambient isotopic knots are concordant | new in this change |
| §3.10 | GeometricTopology §6.6 | yes, README and `Suggested.lean` at this head | yes: `ν ≤ 2g_s` on all knots and `ν(T(p,q)) ≥ (p−1)(q−1)` for coprime `p, q ≥ 1`; positive braids "closes to a knot" | reread after the head's change to that folder |
| §3.10 | GeometricTopology §§4.3, 4.11 | yes | yes, as in the previous review | unchanged |
| §3.10 | KhovanovHomology Layer 7 | yes, on main | yes, as in the previous review | unchanged |
| Layer 3 Dependencies | GeometricTopology §§4.11, 6.1 and 6.6 | yes | yes | — |

- Source locators: the change adds, removes and alters none; of the seeded sample only §3.10 falls in a changed passage, and its locators (Theorem 8.1.1, Corollary 8.1.2, Proposition B.5.1) are untouched and were checked against OSSBOOK by the previous review. No source text was reopened.
- Library declarations opened at the pin: `TauCeti.GridLink.IsKnot.natAbs_tau_le_unknottingNumber`, `tau_swapColumns_mem_Icc_of_mem_columnArc`, `…_of_notMem_columnArc` (`KnotTheory/Grid/CrossingChange/Tau.lean`); `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink`, `…_eq_ite` (`KnotTheory/Grid/TorusLink/Milnor.lean`). Both named theorems are proved there, without `sorry`.
- Cross-roadmap citations resolved: GeometricTopology §§6.1 and 6.6 (README and `Suggested.lean`) at this head. No heading, layer or id of this roadmap changes; 2 Lean declarations leave `Suggested.lean`, both proved at the pin and named in §3.7 and in the docstring.
- Automatic checks: all pass. Dependency check: `depcheck: 47 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folder the pull request changes only its own GeometricTopology and EquivariantGlNLinkHomology folders.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else; the five elaborated signatures are those of the previous review's unchanged declarations, none lost a binder. No statement was added, so the one-tactic probe was not rerun.
- The pull request's title and description against this head: each sentence about this folder holds (§3.10 applies GeometricTopology §6.6; §3.7 keeps the grid form and names the two Tau Ceti theorems; `Suggested.lean` no longer restates them; §3.10 cites §6.1). The sentences about the other two folders were spot-checked: §6.6 has the listed consequences, GeometricTopology's `Suggested.lean` has the two named theorems, EquivariantGlNLinkHomology Layer 7 points at §6.6. Nothing the description leaves unstated: no section is removed or renumbered and no supplier is added or dropped.

Overlap check: read GeometricTopology (this head), HeegaardFloer and KhovanovHomology (main); the derivation of the Milnor conjecture from a sharp slice bound is GeometricTopology §6.6's, cited here; `τ` and the verification for `2τ` are this roadmap's alone; nothing else shared. No other open pull request changes this folder.

Source independence: changed passages only; 4 passages (the `*In Tau Ceti:*` line, the positive-braid sentence, the *Needs:* and Dependencies clauses on §6.1, the docstring) hold no source wording beyond names and formulas, so none shared; largest share OSSBOOK; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 proves combinatorially the invariance and `τ` bounds of Manolescu–Ozsváth–Szabó–Thurston (2007) and Sarkar (2011); §3.10 feeds `2τ` into GeometricTopology §6.6 (Livingston 2004, Lewark 2014) for Kronheimer–Mrowka's theorem (1993). Layer 4 is Némethi's lattice cohomology (2008) with Zemke (2021), Layer 5 Ozsváth–Stipsicz–Szabó's stable `HF̂` (2012). Rests on the README and the sources read.

Scope: mainstream mathematics — headline targets in Ozsváth–Stipsicz–Szabó, Grid Homology (AMS Math. Surveys Monogr. 208, 2015, linked from the authors' page), Adv. Math. 231 (2012) and Némethi, Publ. RIMS 44 (2008), verified on Crossref; §3.10's new consequences are Livingston's, Geom. Topol. 8 (2004), verified on arXiv. No target is the author's own.

## Not verifiable

- Livingston (Geom. Topol. 8, 2004) and Lewark (arXiv:1310.3100v3) were not opened: §3.10 names their results only through GeometricTopology §6.6, whose locators belong to that folder's review.

## Source issues

- none

## For the human reviewers

- §3.7 and §3.10 cite OSSBOOK Theorem 8.1.1 and Corollaries 6.3.3, 7.4.5, 8.1.2 in the numbering of the authors' version (README References). Whether it agrees with the printed AMS volume was not checked.
