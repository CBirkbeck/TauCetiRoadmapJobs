# Review of GeometricTopology (pull request #7237 at ae4b878)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `992c940`. The previous review of this head had no finding to repair; the new §7.5 (the `ℓ¹` seminorm on relative singular homology) and the new downstream-consumer entry were checked again from the text: §7.5 was computed on degenerate pairs, read against the pinned Tau Ceti carriers and against the consumer's §4.1, and it is sound, correctly placed, numbered and owned. Accepted, with no finding. There are four small corrections, none blocking (the consumer entry lists only part of what ScalarCurvatureAndHyperbolicVolume uses; the homotopy-equivalence clause rests on a pinned lemma the *Needs:* line does not name; one sentence of the description is wrong; and, in untouched text, an inherited gap of FourManifolds), and two format notes. Nothing is left for a human to decide.

## C01 — The new downstream-consumer entry names only part of what ScalarCurvatureAndHyperbolicVolume takes from this roadmap

The entry under *Downstream consumers* (README lines 10543–10545) says that roadmap uses 7.5 "with Layers 7.1, 7.2, 7.3 and 7.3.1 and Layers 8.1, 8.2 and 8.4". Someone who later revises 8.3, 8.3.1, 8.5, 8.5.1 or 8.6 will not learn from this list that a consumer depends on them. The consumer's *Needs:* lines cite them: `TauCetiRoadmap/ScalarCurvatureAndHyperbolicVolume/README.md` line 259 ("GeometricTopology §§8.2, 8.3, 8.3.1, 8.4") and line 294 ("GeometricTopology §§7.3, 8.1, 8.5, 8.5.1, 8.6"). The fix is to end the entry "… and Layers 8.1, 8.2, 8.3, 8.3.1, 8.4, 8.5, 8.5.1 and 8.6."

## C02 — The homotopy-equivalence clause of 7.5 uses the homotopy invariance of relative homology, which its *Needs:* line does not name

"so a homotopy equivalence of pairs preserves it" (line 8317) does not follow from monotonicity alone: one also needs that maps of pairs homotopic through maps of pairs induce the same map on `H_k(X, A; ℝ)`, so that `‖α‖₁ = ‖g_* f_* α‖₁ ≤ ‖f_* α‖₁ ≤ ‖α‖₁`. The pinned Tau Ceti has it, `TopPair.Homotopy.congr_singularHomologyMap` (`AlgebraicTopology/Singular/Homotopy/Invariance.lean`), but the *Needs:* line (line 8323) omits it. The argument also fixes the notion: the inverse must be a map of pairs and the homotopies must run through maps of pairs. The same file's `TopPair.isIso_singularHomologyMap_of_homotopyEquiv` (homotopy equivalences `X → Y` and `A → B` separately) gives an isomorphism but no chain-level inverse; the inclusion `(D², S¹) → (D², D² ∖ 0)` is such a map and has no inverse of pairs up to homotopy. The fix: add `TopPair.Homotopy.congr_singularHomologyMap` to the *Needs:* line, and, if you wish, say "a map of pairs with a homotopy inverse of pairs, the homotopies through maps of pairs".

## C03 — One sentence of the description gives this roadmap ownership of the absolute seminorm, which the head takes from Tau Ceti

The description says: "The seminorm is a generic carrier, so it is owned by the roadmap that already owns the absolute `ℓ¹` seminorm and the simplicial volume." At this head GeometricTopology consumes both from the pin: Layer 7's *Dependencies* lists "Tau Ceti's … the simplicial volume with its homotopy invariance" (lines 8336–8337), and the *From Tau Ceti* contract lists `SSet.homologyL1Seminorm` and `TauCeti.HomologicalOrientation.simplicialVolume` (lines 11427–11432). A sentence that would be right: "…so it belongs to GeometricTopology, whose Layer 7 develops the simplicial volume (Tau Ceti's at the pin) for Mostow rigidity."

## C04 — Untouched text: *Scope and ownership*, lines 10863–10864, records a gap of FourManifolds addressed to this roadmap that nobody meets

The sentence says FourManifolds' contract `gap:tangent-microbundle-stable-classifier`, addressed to this roadmap, is met neither here nor by Part II. This pull request did not write it; it is for a separate pull request. The repair there: state the stable classifier of the tangent microbundle as a new section at the end of Layer 11 (triangulations and PL structures) and cite it from FourManifolds, or state it in FourManifolds if it is special to that roadmap; the sentence then names an owner instead of a gap.

## N01 — 7.5 cites no source, though the README already cites one that defines this norm

Thurston's notes §6.5 (p. 134 of the electronic edition), which Layer 7.3 already cites for Lemma 6.5.4, define exactly this norm: the quotient `C_k(M)/C_k(A)` normed by the simplices off `A`, and the infimum over relative cycles. "(Thurston, §6.5)" at the definition would anchor it.

## N02 — Layer 7's *Dependencies* and the library contracts do not name the carriers 7.5 adds

Layer 7's *Dependencies* (lines 8334–8352) and the *From Tau Ceti* and *From Mathlib* contracts do not mention Tau Ceti's relative singular homology `TopPair.singularHomology` or Mathlib's `TopPair`. One clause in each would keep them complete.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.5 definition: infimum of `‖c‖₁` over `c ∈ C_k(X)` with `∂c ∈ C_{k−1}(A)` representing `α` | `(pt, ∅)`, `k = 0`; `(pt, pt)`, `k = 0`; `([0,1], {0,1})`, `k = 1`, `α = [σ]`, `σ` the identity | `(pt,∅)`: only representative of `r[pt]` is `rσ₀`, value `\|r\|`. `(pt,pt)`: `H₀ = 0`, value `0`. Interval: `‖σ‖ = 1`; `∂α` has norm `2`, `‖∂c‖ ≤ 2‖c‖`, so value `1` | holds | none |
| Same as the quotient-norm seminorm on `C_k(X)/C_k(A)` | `c = σ + 5τ`, `τ` the constant simplex at `1` | `‖c‖ = 6`; dropping `5τ ∈ C₁(A)` leaves `σ`, same class, boundary still in `C₀(A)`; quotient norm `1` on both sides | holds | none |
| `k = 0` junk value | `C_{−1}(A)` | chain complex is `ℕ`-indexed, `∂₀ = 0`, the condition is empty; every 0-chain is a relative cycle | holds | none |
| `A = ∅` gives `SSet.homologyL1Seminorm` | any `X` | `C(∅) = 0`: relative cycles are cycles; pinned definition is the infimum of `chainL1Norm` over cycles mapping to `α` | holds | none |
| `‖·‖₁` is a seminorm | `r = −3, 0` on the interval class; `α + β` | `−3c` represents `−3α`, value `3`; `r = 0`: zero chain, `0`; `c + c′` represents `α + β`, norm `≤ ‖c‖ + ‖c′‖`; representatives exist (quotient map onto) | holds | none |
| Maps of pairs do not increase it | `z ↦ z²` on `(D², S¹)`; constant `([0,1],{0,1}) → (pt,pt)` | `f_*[D²,S¹] = 2[D²,S¹]` gives `2x ≤ x`, so `x = 0`, consistent; constant map `0 ≤ 1`; chain step is pinned `SSet.chainL1Norm_chainComplexMap_f_le` | holds | none |
| A homotopy equivalence of pairs preserves it | inverse `g` of pairs; inclusion `(D², S¹) → (D², D² ∖ 0)` | `‖α‖ = ‖g_*f_*α‖ ≤ ‖f_*α‖ ≤ ‖α‖`; the inclusion has no inverse of pairs (the restriction `D²∖0 → S¹` would extend over `D²`, degree `0`, yet invert degree `1`) | holds for pairs | C02 |
| `H_k(X) → H_k(X, A)` does not increase it | `(S¹, pt)`, `k = 1` | it is the map of pairs `(X, ∅) → (X, A)`; `‖[S¹]‖ = 0` on both sides (degree-2 self-map fixing the point) | holds | none |
| Downstream entry, lines 10543–10545 | the consumer's citations of this roadmap | consumer cites §§7.1, 7.2, 7.3, 7.3.1, 7.5, 8.1, 8.2, 8.3, 8.3.1, 8.4, 8.5, 8.5.1, 8.6; entry names all but 8.3, 8.3.1, 8.5, 8.5.1, 8.6 | true, incomplete | C01 |
| Consumer §4.1 against 7.5 | `\|deg f\| ‖N, ∂N‖ ≤ ‖M, ∂M‖` | `f_*[M,∂M] = deg f·[N,∂N]`; homogeneity `‖dβ‖ = \|d\|‖β‖` and monotonicity give it, the direction of pinned `abs_mul_simplicialVolume_le` | 7.5 suffices | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.5 | Tau Ceti `SSet.chainL1Norm` | yes, `AlgebraicTopology/SimplicialSet/Homology/L1Norm.lean` | yes: sum of the norms of the coefficients | |
| 7.5 | Tau Ceti `SSet.homologyL1Seminorm` | yes, same file | yes: infimum over representing cycles | the `A = ∅` case |
| 7.5 | Tau Ceti `TopPair.singularHomology` | yes, `AlgebraicTopology/Singular/Relative.lean` | yes: homology of the pair of singular simplicial sets | |
| 7.5 | Mathlib `TopPair` | yes, `Mathlib/Topology/Category/TopPair.lean` | yes: an embedding `A → X` | |
| 7.5, homotopy clause | none (uncited) | Tau Ceti `TopPair.Homotopy.congr_singularHomologyMap` | provides it | C02 |
| Downstream entry | ScalarCurvatureAndHyperbolicVolume §4.1 | yes, at this head | yes: defines `‖M, ∂M‖` by 7.5 | C01 for the list |

- Previous review of this head: no finding; its four small corrections and two format notes stand unchanged (same head) and are raised again above.
- Source text read: thurston-gt3m §6.5 (lines 3615–3624), against the definition and the quotient-norm sentence of 7.5. 7.5 itself carries no locator.
- Library declarations opened at the pin (9): `SSet.chainL1Norm`, `SSet.chainL1Norm_chainComplexMap_f_le`, `SSet.homologyL1Seminorm` (`L1Norm.lean`); `TopPair.singularHomology`, `TopPair.singularHomologyMap` (`Singular/Relative.lean`); `TopPair.Homotopy.singularChainComplexMap`, `TopPair.Homotopy.congr_singularHomologyMap`, `TopPair.isIso_singularHomologyMap_of_homotopyEquiv` (`Singular/Homotopy/Invariance.lean`); Mathlib `TopPair`. The only Tau Ceti files with an `ℓ¹` seminorm are `L1Norm.lean` and the absolute `SimplicialVolume.lean`: no relative seminorm at the pins.
- Cross-roadmap: the consumer's §4.1 and its citations of this roadmap resolved at this head. A search of all open heads and main finds no other citation of a GeometricTopology §7.5; the other "7.5" strings in this README are a source locator (Jones, §7.5) and §4.7.5, so the id was free and no existing unit is renumbered. 7.5 stands after 7.4 and before Layer 7's *Examples*.
- Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 38 `sorry` warnings, nothing else. The pull request does not change the file; no Lean declaration is added, so no signature was to compare.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 186 edges, 0 problem(s)` (no UPWARD or CYCLE line). Section check: `sections: 0 finding(s) against 992c940595bd`. No change outside the two roadmap folders of the pull request.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage (7.3 and 7.4 are untouched and 7.5 alters nothing they state). No headline theorem is added or changed; the merge-base README loses no layer or item (24 insertions, 0 deletions).
- Description read against the head: the paragraph on this folder holds except the sentence of C03.

Overlap check: read GeometricTopologyPartII, SuturedManifoldsAndTautFoliations, DehnSurgeryIntersectionGraphs (open) and GraphManifolds, SurfacesInFourManifolds, TeichmullerGeometry (main), and searched every open head and main for the relative `ℓ¹` seminorm. One shared object: SuturedManifoldsAndTautFoliations §7.1 (open, its README line 630) defines it in degree two; the owner is GeometricTopology §7.5 (on main, earlier), which that roadmap cites or narrows to. Nothing else shared.

Source independence: changed passages only; 3 passages (the definition, the quotient-norm sentence, the monotonicity bullet) compared with 1 source (thurston-gt3m §6.5), none shared beyond what the mathematics forces (longest common run four words); 7.5 carries no locator; no layer added, removed or reordered, so contents not compared.

Research link: 7.5 is the relative Gromov norm of Thurston's notes §6.5 (1980), after Gromov (1982); its measure form carries Layer 7.3's route to Mostow–Prasad rigidity, and ScalarCurvatureAndHyperbolicVolume §4.1 evaluates it on relative fundamental classes for the Agol–Storm–Thurston inequalities. Rests on the README (Layer 7.3) and thurston-gt3m §6.5.

Scope: mainstream mathematics — §7.5 is Gromov's `ℓ¹` seminorm (Publ. Math. IHÉS 56 (1982), 5–99, venue verified on Numdam) in the relative form of Thurston's notes §6.5 (read), with its absolute case in Löh, Math. Z. 253 (2006) (arXiv version read). The pull request's author is none of their authors.

## Not verifiable

- Gromov 1982 was not opened this round; no remark rests on it.

## Source issues

- none

## For the human reviewers

- none
