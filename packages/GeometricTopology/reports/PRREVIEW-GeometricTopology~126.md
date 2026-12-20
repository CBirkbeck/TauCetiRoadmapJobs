# Review of GeometricTopology (pull request #7237 at ae4b878)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `992c940`. It checks the new §7.5 (the `ℓ¹` seminorm on relative singular homology) and the new downstream-consumer line. §7.5 was computed on degenerate and boundary pairs, against the pinned Tau Ceti carriers (a scratch definition on them elaborates) and against the consumer's §4.1; its mathematics is sound, and the section is correctly placed, numbered and owned. Accepted, with no finding. There are four small corrections, none blocking: the consumer line lists only part of what ScalarCurvatureAndHyperbolicVolume uses; the homotopy-equivalence clause of §7.5 does not cite the pinned homotopy invariance of relative homology; one sentence of the description is wrong; and, in untouched text, FourManifolds has a gap addressed to this roadmap. There are also two format notes. Nothing is left for a human to decide.

## C01 — The new downstream-consumer entry names only part of what ScalarCurvatureAndHyperbolicVolume takes from this roadmap

The entry in *Downstream consumers* (README lines 10543–10545) says that roadmap uses 7.5 "with Layers 7.1, 7.2, 7.3 and 7.3.1 and Layers 8.1, 8.2 and 8.4". Someone who later changes 8.3, 8.3.1, 8.5, 8.5.1 or 8.6 will not find it in this list. Its own *From TauCetiRoadmap.GeometricTopology* contract (`TauCetiRoadmap/ScalarCurvatureAndHyperbolicVolume/README.md`, lines 1746–1753) also uses §§8.3, 8.3.1, 8.5, 8.5.1 and 8.6, and its *Needs:* lines cite them (line 259: §§8.2, 8.3, 8.3.1, 8.4; line 294: §§7.3, 8.1, 8.5, 8.5.1, 8.6). The fix is to end the entry "… and Layers 8.1, 8.2, 8.3, 8.3.1, 8.4, 8.5, 8.5.1 and 8.6."

## C02 — The homotopy-equivalence clause of 7.5 rests on an input its *Needs:* line does not cite, and that input concerns homotopies of pairs

The clause "so a homotopy equivalence of pairs preserves it" (line 8317) needs one more fact. Maps of pairs that are homotopic through maps of pairs must induce the same map on relative homology. Then `f_*` and `g_*` are mutually inverse and neither increases the seminorm, so `f_*` is isometric. Tau Ceti has this at the pin as `TopPair.Homotopy.congr_singularHomologyMap`, with its consequence `TopPair.isIso_singularHomologyMap` (`AlgebraicTopology/Singular/Homotopy/Invariance.lean`), but the *Needs:* line (line 8323) does not name it.

The same file's `TopPair.isIso_singularHomologyMap_of_homotopyEquiv` is not a substitute. It asks only that `X → Y` and `A → B` be homotopy equivalences separately. It then gives an isomorphism on relative homology, but no inverse map of pairs that would carry chains back. The inclusion `(D², S¹) → (D², D² ∖ 0)` is such a map, and it is not a homotopy equivalence of pairs. The fix is to add `TopPair.Homotopy.congr_singularHomologyMap` to the *Needs:* line. If you wish, also spell out the notion: "a map of pairs with a homotopy inverse that is a map of pairs, the homotopies through maps of pairs".

## C03 — One sentence of the description gives this roadmap ownership of the absolute seminorm, which the head takes from Tau Ceti

The description says: "The seminorm is a generic carrier, so it is owned by the roadmap that already owns the absolute `ℓ¹` seminorm and the simplicial volume." At this head, GeometricTopology consumes both from the pin:
- Layer 7's *Dependencies* (lines 8336–8337) lists "Tau Ceti's … the simplicial volume with its homotopy invariance".
- The *From Tau Ceti* contract (lines 11426–11431) lists `SSet.homologyL1Seminorm` and `TauCeti.HomologicalOrientation.simplicialVolume`.

What the roadmap owns is Gromov's route through them (7.2) and the relative measure norm (7.3). A correct version would be: "…so it belongs to GeometricTopology, whose Layer 7 develops the simplicial volume (Tau Ceti's at the pin) for Mostow rigidity."

## C04 — Untouched text: *Scope and ownership*, line 10864, records a gap of FourManifolds addressed to this roadmap that nobody meets

The sentence ends by saying that FourManifolds' contract `gap:tangent-microbundle-stable-classifier` is met neither by this roadmap nor by Part II. FourManifolds (on main, README line 3395, under "What GeometricTopology must provide") waits on it in several sections. This pull request did not write the sentence; it is a matter for a separate pull request. There are two ways to close it:
- state the stable classifier of the tangent microbundle that FourManifolds needs as a new section at the end of Layer 11 (triangulations and PL structures), and cite that section from FourManifolds;
- or, if the statement is special to FourManifolds, state it there.

Either way, this sentence would then name the owner instead of a gap.

## N01 — 7.5 cites no source, though the README already cites one that gives this norm

Thurston's notes, §6.5 (p. 6.19), define this norm in the same way: the quotient chain group `C_k(M)/C_k(A)`, normed by the simplices off `A`, with the infimum taken over relative cycles. The README already cites that section in 7.3, for Lemma 6.5.4. Citing "Thurston, §6.5" at the definition would anchor it.

## N02 — Layer 7's *Dependencies* and the library contracts do not name the carriers that 7.5 adds

The *Dependencies* of Layer 7 (lines 8334–8352) and the *From Tau Ceti* and *From Mathlib* contracts do not mention `TopPair.singularHomology` (Tau Ceti's relative singular homology) or Mathlib's `TopPair`. `SSet.chainL1Norm` is covered by the listed `L1Norm.lean`. One clause in each list would keep them complete.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.5 definition: infimum of `‖c‖₁` over `c ∈ C_k(X)`, `∂c ∈ C_{k−1}(A)`, representing `α` | `(pt, ∅)`, `k = 0`; `(pt, pt)`, `k = 0`; `([0,1], {0,1})`, `k = 1`, `α = [σ]`, `σ` the identity simplex | `(pt,∅)`: degree-1 boundaries vanish, unique representative `rσ₀`, value `\|r\|`. `(pt,pt)`: `H₀ = 0`, value `0`. Interval: `‖σ‖₁ = 1`; `∂α = {1} − {0}` has seminorm `2` and `∂` at most doubles norms in degree 1, so the value is `1` | holds | none |
| Same, as the seminorm of the quotient norm on `C_k(X)/C_k(A)` | `c = σ + 5τ`, `τ` a simplex in `{1}` | `‖c‖₁ = 6`; dropping `τ` gives `σ`, same class, `∂σ ∈ C₀(A)`; quotient norm `1` = infimum | holds | none |
| `A = ∅` gives `SSet.homologyL1Seminorm` | any `X` | `C(∅) = 0`, so relative cycles are cycles; the same infimum as the pinned definition and Löh's Definition 1.3 | holds | none |
| `‖·‖₁` is a seminorm on `H_k(X, A; ℝ)` | `α` above; `r = −3`, `r = 0` | representatives of `−3α` are `−3c`, value `3`; `r = 0` gives the zero chain, value `0`; `c + c′` represents `α + β` | holds | none |
| Maps of pairs do not increase it | `re^{iθ} ↦ re^{2iθ}` on `(D², S¹)`; constant map `([0,1],{0,1}) → (pt,pt)` | `f_*[D²,S¹] = 2[D²,S¹]`, so `2‖·‖ ≤ ‖·‖` and the value is `0`; constant map: `0 ≤ 1`. Pinned `SSet.chainL1Norm_chainComplexMap_f_le` gives the chain step | holds | none |
| A homotopy equivalence of pairs preserves it | `g∘f ≃ id`, `f∘g ≃ id` through maps of pairs; inclusion `(D², S¹) → (D², D² ∖ 0)` | `‖α‖ = ‖g_*f_*α‖ ≤ ‖f_*α‖ ≤ ‖α‖`; no map of pairs `(D², D²∖0) → (D², S¹)` inverts that inclusion up to homotopy (small circles would have degree `0` and `1` at once) | holds for pairs | C02 |
| `H_k(X) → H_k(X, A)` does not increase it | `(S¹, pt)`, `k = 1`; `([0,1], {0,1})`, `k = 1` | it is the map of pairs `(X, ∅) → (X, A)` with the `A = ∅` row; `‖[S¹]‖ = 0` on both sides (degree-2 self-map fixing a point); `H₁([0,1]) = 0` | holds | none |
| Downstream entry, lines 10543–10545 | the consumer's citations of this roadmap | consumer cites §§7.1, 7.2, 7.3, 7.3.1, 7.5, 8.1, 8.2, 8.3, 8.3.1, 8.4, 8.5, 8.5.1, 8.6; entry names 7.1–7.3.1, 7.5, 8.1, 8.2, 8.4 | true, incomplete | C01 |
| Consumer §4.1 against 7.5 | `‖M, ∂M‖`; `\|deg f\| ‖N, ∂N‖ ≤ ‖M, ∂M‖`; homeomorphisms of pairs | `f_*[M,∂M] = deg f · [N,∂N]`; homogeneity and monotonicity of 7.5 give the bound; a homeomorphism and its inverse give equality | 7.5 suffices | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.5 | Tau Ceti `SSet.chainL1Norm` | yes, `AlgebraicTopology/SimplicialSet/Homology/L1Norm.lean` | yes: sum of the norms of the coefficients | |
| 7.5 | Tau Ceti `SSet.homologyL1Seminorm` | yes, same file | yes: infimum over representing cycles | the `A = ∅` case |
| 7.5 | Tau Ceti `TopPair.singularHomology` | yes, `AlgebraicTopology/Singular/Relative.lean` | yes: homology of the quotient complex `C(X)/C(A)` | |
| 7.5 | Mathlib `TopPair` | yes, `Mathlib/Topology/Category/TopPair.lean` | yes: an embedding `A → X` | |
| 7.5, homotopy clause | none (uncited) | Tau Ceti `TopPair.Homotopy.congr_singularHomologyMap` | provides it | C02 |
| Downstream entry | ScalarCurvatureAndHyperbolicVolume §4.1 | yes, at this head | yes: defines `‖M, ∂M‖` by 7.5 | C01 for the list |

- Source locators: 7.5 cites none. Its wording was compared with thurston-gt3m §6.5 (lines 3615–3624) and loeh2006 Definition 1.3 and the remark after it (lines 52–68).
- Library declarations opened at the pin (12): `SSet.chainL1Norm`, `SSet.homologyL1Seminorm` and `SSet.chainL1Norm_chainComplexMap_f_le` in `L1Norm.lean`; `TopPair.singularHomology`, `TopPair.singularChainComplex`, `TopPair.singularChainComplexπ` and `TopPair.singularHomologyπ` in `Singular/Relative.lean`; `TopPair.Homotopy.congr_singularHomologyMap`, `TopPair.isIso_singularHomologyMap` and `TopPair.isIso_singularHomologyMap_of_homotopyEquiv` in `Singular/Homotopy/Invariance.lean`; Mathlib `TopPair`. Neither pinned library has a relative `ℓ¹` seminorm.
- Probe: a scratch file defining 7.5's seminorm on `TopPair.singularChainComplexπ`, `TopPair.singularHomology` and `SSet.chainL1Norm`, and stating its monotonicity under maps of pairs, elaborates (one `sorry` warning).
- Cross-roadmap citations resolved: the consumer's §4.1 and its 13 citations of this roadmap. No other roadmap, on main or open, cites a GeometricTopology §7.5. The old README's "7.5" mentions are source locators (Jones, lines 5828 and 11717), so the id was free.
- Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 38 `sorry` warnings, no error. The pull request leaves the file unchanged, and the elaborated signatures show no lost binder.
- Automatic checks all passed. Dependency check: `depcheck: 52 roadmaps, 189 edges, 0 problem(s)` (no UPWARD or CYCLE line). Section check: `sections: 0 finding(s) against 992c940595bd`.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage, so none was checked this round. No headline theorem is added or changed.
- Description read against the head: five sentences concern this folder; four hold and one is C03.

Overlap check: searched by object (the relative `ℓ¹` or Gromov seminorm) in every open head and on main. Read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, SuturedManifoldsAndTautFoliations and SurfacesInFourManifolds (open), and GraphManifolds, SurfacesInFourManifolds and TeichmullerGeometry (main). One object is shared: SuturedManifoldsAndTautFoliations §7.1 (open) defines this seminorm in degree two, with its monotonicity. The owner is GeometricTopology §7.5 (on main, earlier), which that roadmap would cite. GeometricTopologyPartII §4.5 uses the relative simplicial volume without defining it. No other open pull request adds a 7.5 here.

Source independence: changed passages only. Three passages (the definition, the quotient-norm sentence and the monotonicity bullet of 7.5) were compared with two sources (thurston-gt3m §6.5; loeh2006 Definition 1.3). The longest shared run is five words ("the seminorm induced by the"), which the mathematics forces. 7.5 carries no locator. No layer is added, removed or reordered, so the contents were not compared.

Research link: 7.5 is the relative Gromov norm of Thurston's notes §6.5. Its measure form carries Layer 7.3's relative route to Mostow–Prasad rigidity (Thurston, Lemma 6.5.4), and ScalarCurvatureAndHyperbolicVolume §4.1 evaluates it on relative fundamental classes. This rests on the README (Layer 7.3) and on thurston-gt3m §6.5.

Scope: mainstream mathematics — §7.5 is Gromov's `ℓ¹` seminorm (Publ. Math. IHÉS 56 (1982), 5–99, venue verified on Numdam) in the relative form of Thurston's notes §6.5 (read), with its absolute case in Löh, Math. Z. 253 (2006) (arXiv version read). The pull request's author is none of their authors.

## Not verifiable

- Gromov 1982 was not opened beyond its Numdam record; no remark rests on it.

## Source issues

- none

## For the human reviewers

- none
