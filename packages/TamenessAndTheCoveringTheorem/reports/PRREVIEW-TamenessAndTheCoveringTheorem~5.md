# Review of TamenessAndTheCoveringTheorem (pull request #7244 at 5f67221)
**Verdict:** needs changes

**Summary.** This head repairs all four findings and all nine smaller remarks of the previous review, but the full pass finds two new blocking points. First, the proof of the main technical theorem (§7.2, and its cusped form §7.4) rests on Thurston's hyperbolization of Haken manifolds, which no section or supplier gives this roadmap without a cycle. Second, §1.1 plans the ends of a space afresh although the pinned Tau Ceti already has them. There are four small corrections, two format notes and one question for the author; one point, an unrefereed set of lecture notes among the sources, is left for the human reviewers.

## R01 (P2) — The proof of Theorem 0.9 (§7.2), and of its cusped form (§7.4), uses Thurston's hyperbolization of Haken manifolds, which nothing supplies to this roadmap without a cycle

An implementer of §7.2 cannot produce the surface that §5.5 takes as a hypothesis ("a surface in a covering of `W` separating lifted geodesics from the boundary"), so the tameness theorem has an input with no owner.

Calegari–Gabai obtain that surface as follows (§6, proof of Theorem 0.9, pp. 42–43; arXiv v3 text lines 1887–1930). They take the cover `X_i` of the engulfing manifold `W_i` with group the image of `π₁(D)`, prove the Claim that `W_i` is a compact atoroidal Haken manifold, and conclude "from Thurston" (their pointer is Canary 1993, Proposition 3.2, or Morgan) that `int(X_i)` is topologically tame. The surface is a boundary component of its compactification. The same step is in the proof of Theorem 7.7 (p. 55, lines 2488–2490). The route of §7.2 (line 1130) names four steps, and this is not one of them; the *Needs:* lines of §§7.2 and 7.4 cite no hyperbolization. The README records two further uses in parentheses only, with no supplier and nothing on *Needs:*:

- §4.2, line 680: the compression-body cover is tame "by Canary 1993, Proposition 3.2 (which uses Thurston's hyperbolization …)";
- §7.3, line 1182: Souto's Corollary 9 "uses Thurston's hyperbolization theorem for the relative core".

Two statements are being used, and at present each is circular.

- **(a) Hyperbolization.** The interior of a compact irreducible atoroidal 3-manifold with a boundary component of genus at least two has a geometrically finite hyperbolic structure. GeometrizationAndItsConsequences §4.2 gives only the torus-boundary case, and its §§5.1–5.2 only the acylindrical case with incompressible boundary. The general statement is HyperbolizationOfHakenManifolds §11.4, at its open head. Its §11.3, which §11.4 needs, needs §8.4 of this roadmap, and its §6.3 needs §§7.5 and 8.1. So citing it gives §7.2 → §11.4 there → §8.4 → §8.1 → §7.5 → §7.2.
- **(b) Covers.** A cover with finitely generated `π₁` of a geometrically finite manifold of infinite volume is geometrically finite (then tame by GeometricallyFiniteKleinianGroups §6.2). This is §8.4 here, whose route goes through §8.1 and §7.5. Canary's survey (§8, after Corollary 8.1) records that Thurston proved it earlier from Ahlfors' finiteness theorem.

The smallest change in this folder has three parts.

- State the input as a target of its own: every cover with finitely generated `π₁` of the interior of a compact atoroidal Haken manifold with a boundary component of genus at least two is topologically tame. Put it on the *Needs:* of §§7.2 and 7.4, and name the corresponding inputs of §§4.2 and 7.3.
- Give (b) a route that does not pass through §7.5 (Thurston's, from Ahlfors' finiteness theorem, which GeometricallyFiniteKleinianGroups owns), in a section before Layer 7 that §8.4 can then cite.
- Cite for (a) an owner that does not stand on Layers 7–8 of this roadmap.

For §4.2 there is a cheaper way out: the useful exiting surfaces and the Filling Theorem are used only in §§8.1 and 9.2, so a new section after §7.5 could hold them and take the tameness of the cover from §7.5.

Which of this roadmap and HyperbolizationOfHakenManifolds stands first has to be settled between the two. As the heads are, that roadmap's contract says Layers 1–9 here use hyperbolization only in Layer 10, which lines 680 and 1182 contradict.

## R02 (P2) — §1.1 plans the ends of a space and their inverse-limit description afresh, although the pinned Tau Ceti has both; `Suggested.lean` says the carrier does not exist

A new roadmap cites what the library has and does not plan it again; here an implementer would build a second notion of end beside the library's.

At the pin, `TauCeti/Topology/Connected/Ends/Basic.lean` declares:

- `TauCeti.EndComponents X`, the ends of a topological space, with `EndComponents.component` giving the component of `X ∖ K` for compact `K`;
- `TauCeti.endComponentsEquivSections` and `CompactExhaustion.endComponentsEquivSections`: the ends are the inverse limit of the complementary components along a compact exhaustion;
- `TauCeti.isEmpty_endComponents` and `TauCeti.nonempty_endComponents`: a compact space has no end, and a nonempty σ-compact, locally compact Hausdorff, locally connected space with no compact component has one.

`Ends/Map.lean` adds the map on ends of a proper map. AlgebraicTopology §8.5, on main, records these as the project's ends. README §1.1 (lines 138–144) says "Define the space of ends of a noncompact, locally compact, connected, Hausdorff, second countable space" and makes the inverse-limit description and nonemptiness its first target, under the name `ends_eq_lim`. The module docstring of `Suggested.lean` (lines 29–30) lists "ends of manifolds" among the carriers that "are not in Tau Ceti or Mathlib". The Tau Ceti contract does not list the declarations.

Tau Ceti's ends carry no topology. So the Freudenthal topology, neighbourhoods and exiting sequences, the correspondence with boundary components and tame ends remain this roadmap's.

The repair: in the Conventions and §1.1 take an end to be an element of `TauCeti.EndComponents X`; cite the inverse-limit description and the nonemptiness statement instead of proving them; add the declarations under "From Tau Ceti" and AlgebraicTopology §8.5 to the *Needs:* of §1.1; and correct the docstring to say what is still missing (tame ends and the geometric types of ends).

## C01 — §5.5 does not state the conclusion of the main construction lemma that §7.2 uses

Line 1018 concludes only that "`∂W` is homotopic to a `Δ₁`-minimal surface with the conclusions of Lemma 2.3". Calegari–Gabai's Lemma 2.3 (p. 24) has more data: a finitely generated `G ≤ π₁(W)` with cover `X`, a nonempty union `B` of lifted geodesics, and a closed surface `S ⊂ X ∖ B` that is 2-incompressible rel `B` and separates `B` from `∂X`. It also concludes that the projection of `S` to `N` is homotopic to a `Δ₁`-minimal surface `T'`. That surface is the one §7.2 takes as its `S_i`. State `G`, `B`, the 2-incompressibility of `S` and the conclusion on `T'`.

## C02 — The list of downstream consumers does not match the roadmaps that cite this one

Line 1687 says SurfaceSubgroupsOfHyperbolicThreeManifolds and VirtualFibering "can cite the surface dichotomy (§8.3)". At the open heads no roadmap cites §8.3.

- VirtualFibering does not mention this roadmap, and it is a supplier here (§§2.2, 2.3), so a citation back would make the two cite each other.
- SurfaceSubgroupsOfHyperbolicThreeManifolds cites §§3.3, 8.2 and 8.4.
- HyperbolizationOfHakenManifolds, which the list omits, cites §§1.4, 3.3, 4.1–4.3, 7.5, 8.1, 8.4, 9.1 and 9.4.

Name the consumers with the sections they use, and drop VirtualFibering.

## C03 — The Summary says the roadmap builds on algebraic and geometric limits, but no section uses them

Line 36 names GeometricConvergenceOfHyperbolicManifolds for "thin parts, algebraic and geometric limits". Every citation of that roadmap is of §6.1, the thin part, and the contract lists nothing else. Say "thin parts and Margulis tubes".

## C04 — `metadata.toml` lacks the line `core = true`

The file holds only `topic = "math.GT"`. The roadmap is topology and geometry, so the content repository's filing rule asks for `core = true` after the topic, as GeometricTopology and KleinianGroups have. Without it, workers that pick roadmaps for themselves pass this one over.

## N01 — Seven names in code font are declared nowhere

`ends_eq_lim`, `ends_interior_equiv`, `isIncompressible_boundary_of_freelyIndecomposable`, `exists_exiting_geodesics_of_bounded_length`, `singular_norm_eq_thurston_norm`, `not_finiteToOne_of_finite_closedGeodesics` and `exists_cap` (§§1.1, 1.3, 4.2, 7.1, 8.1, 10.1) are not in `Suggested.lean` or the pinned libraries. A reader cannot tell them from the nine names that are declared. Write them as proposed names in prose.

## N02 — §8.3 gives no locator

"(Thurston, Bonahon)" could carry Canary's IHP notes, §4.7, Corollary 4.9, which states the cocompact case: a finitely generated subgroup is convex cocompact or a virtual fibre subgroup.

## Questions for the author

- §7.3 (line 1156) cites Souto's "Theorem 1" for the statement that embedded surfaces incompressible in `N ∖ C`, of bounded Euler characteristic and converging to an end, make it tame. Calegari–Gabai say their Theorem 6.3 follows from "the proof of Theorem 2, [So]" (arXiv v3 text line 2095). Is the statement Theorem 1 or Theorem 2 in the published Topology 44 paper? The paper is behind a paywall and I could not open it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 ends | `ℝ`; compact space; pinned library | Tau Ceti: `ℝ` has 2 ends, compact has none, ends ≃ inverse limit; README plans the same | duplicate of the pin | R02 |
| 1.4 relative core | parabolic cyclic Γ; `ℤ²` cusp | one open annulus, core meets it in `S¹×[s,t]`; `T²×[0,1]`; Calegari–Gabai §7 p. 49 agrees | holds; McCullough unread | none |
| 2.1 end reductions | Def 5.8, Rems 5.9, 5.24, Lemma 5.11, Cor 5.12, Def 5.13 | three moves, finiteness, `π₁`/`H₁` injectivity with ℤ, ℤ/2; Rem 5.24 as the Check now says | matches | none |
| 3.1 short curves | `χ=−2`; cusp of horocycle length 1 | disc area `2π(cosh(L/2)−1)>2π|χ|`; `sinh(d/2)=eᵗ/2` so `t≤log(2sinh(L/2))`; boundary curve `≤2+4D_L` | holds | none |
| 3.1 area formula | `F=2V−2χ` triangles | `πF−Σa(v)=−2πχ−Σ(a(v)−2π)`; IHP notes print `−2ξ(S)` | holds; source misprint | none |
| 3.2 bounded diameter | Calegari–Gabai Lemma 1.15; Agol Lemma 8.1 | `C(χ,ε,δ)`, `n(χ,ε,δ)`; `D`, `μ` for `−χ≤A` with compressible curves longer than `μ` | matches | none |
| 4.1 rank-one cusps | punctured-torus group; `ℤ²` | `Σ(3g−3)=(3/2)|χ(∂C_k)|=3|χ(N)|`: bound 3, actual 1; `χ=0` gives 0 | holds | none |
| 4.2 (b) | `z↦z+τ` | `sinh(d/2)=|τ|/2y`; gap `log(sinh(L/2)/sinh(ε/2))` | holds | none |
| 4.2 useful surfaces | route's inputs | tameness of compression-body cover taken from hyperbolization, no supplier | unowned input | R01 |
| 4.3 Bonahon's criterion | Brock–Bromberg Thm 3.7, Lemma 3.8; two parabolics `(1 1;0 1)`, `(1 0;c 1)` | `hull(Λ)⊂N_σ(join(Λ))`; `tr AB=2+c`, `tr AB⁻¹=2−c`, not both `±2` | matches; Bonahon unread | none |
| 4.4 Jørgensen step | γ and `δγδ⁻¹` | `|tr²γ−4|=2k`; `|tr[γ,δγδ⁻¹]−2|=k²|sinh²D|`; `cosh²2r−|sinh D|²=cos²φ≥0` | repaired, holds | none |
| 4.4 `r(t)` | `t=0.1`; threshold; Zagier | `k=0.3852`, `r=0.342`; `(√3/4π)log²(1+√2)=0.10707`; covolume `2πℓ`, shortest vector `≤√(4πℓ/√3)<2π` iff `ℓ<π√3` | holds | none |
| 4.4 Prop 3.2 | `L≥0.1`; `L<0.1` | `L/4≥0.025`; `r≥0.3` | `η=0.025` holds | none |
| 5.2 route | 2-incompressible `S` in `M'` | compressing discs off Δ are inessential, so `S` incompressible in `M'`; supplier §§7.4, 8.3 need compact mean-convex ambient, now provided | repaired | none |
| 5.5 Lemma 2.3 | README vs p. 24 | source: `G`, `X`, `B`, `S` 2-incompressible rel `B`, and `T'` is `Δ₁`-minimal; README: `∂W` only | incomplete statement | C01 |
| 7.2 Theorem 0.9 | proof, pp. 41–44 | `int(X_i)` tame "from Thurston"; README route has no such step | unowned input | R01 |
| 7.3 criteria | (1)–(4); product step; compact `X⊂N³` | criteria as p. 47; sphere in `X` bounds ball whose outside-`X` parts are compact components, so `X` irreducible; supplier §2.1 then applies | repaired, holds | question |
| 7.4 Theorem 7.7 | proof, p. 55 | same appeal to Thurston for `int(X_i)` | unowned input | R01 |
| 7.5 `tameness` | trivial Γ; infinitely generated Fuchsian | `ℍ³≅int B³`; excluded by `Γ.FG`; Lean type = README = Theorem 0.4 | holds | none |
| 8.1 covering theorem | closed fibred `N`; index of `G` | (b) with `N'=N`; `[π₁N̂:π₁N̂∩Γ']≤[Γ:Γ']<∞`; I-bundle with boundary `S` gives index 1 or 2 | holds; survey agrees | none |
| 8.2 dichotomy | `H=⊥`; `H=Γ`; fibre group | orbit of one point has no accumulation, `Λ=∅`, GF; `Γ₀/K` finite contradicts ℤ; fibre: `Λ=Ĉ`, not GF | holds; Cor 8.1 | none |
| 8.3 surface form | Fuchsian `H`; fibre group | round circle, both discs preserved: QF, so GF, not VF; fibre VF, `Λ=Ĉ` not a Jordan curve | `Xor` holds; elaborates | N02 |
| 8.4 | Schottky; fibre group of cocompact Γ | free subgroups GF; excluded by `¬IsCofiniteKleinian` | holds | none |
| 9.2 minimum principle | closed `N`, `h≡1`; cyclic loxodromic | empty boundary gives `inf=+∞≠1`, second clause needed; core a geodesic, frontier itself | holds; source sign misprint | none |
| 9.3 `ahlfors_measure` | trivial; finite; lattice | `Λ=∅` null; `Λ=∅`; `Λ=Ĉ` | holds | none |
| 9.3 ergodicity | invariant `A`, positive measure | `h_A` constant by 9.2, `→1` at density point, so `Aᶜ` null | holds | none |
| 10.3 embedding | trivial, ℤ, ℤ² | all inside translations of `Γ(2+i)`; Agol 2013 Cor 9.4 cites Morgan | holds | none |
| 10.4 Grushko form | `F_n`; trivial | `p=0,q=n`; `p=q=0`; existence left to the supplier's `nonempty_grushkoDecomposition` | holds | none |
| `IsVirtualFibreSubgroup` | fibre group; `H=Γ` | `Γ₀=Γ`, `K=H` works; `K` of finite index in Γ contradicts `Γ₀/K≅ℤ` | determines object | none |
| copied definitions | five, against owner's head | `limitSet` and three others identical; `IsQuasiFuchsian` identical after unfolding `domainOfDiscontinuity = (limitSet Γ)ᶜ` | same objects | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | CharacteristicSubmanifoldsOfThreeManifolds Conventions | yes | yes | atoroidality notions |
| Conventions | KleinianGroups §5.2; GeometricTopology §§7.1, 7.3 | yes | yes | quotient, developing map, Margulis |
| Conventions | GeometricallyFiniteKleinianGroups §§2.1, 3.2, 4.1–4.3 | yes | yes | Λ, core, Beardon–Maskit |
| Conventions | GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | thin part |
| Conventions | CATZeroSpacesPartII §3.1 | yes | yes | `IsCATSpace κ` |
| Conventions | VirtualFibering §2.3; ResidualFinitenessAndSubgroupSeparability §5.2 | yes | yes | Stallings; virtual fibres |
| 1.1 | GeometricTopology §1.3 | yes | yes | ends themselves are Tau Ceti's (R02) |
| 1.2 | GeometricTopology §§8.1, 8.2 | yes | yes | |
| 1.3 | GeometrizationAndItsConsequences §8.2; GeometricTopology §§8.1, 8.2 | yes | yes | Scott core |
| 1.4 | GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1; FreeGroupsAndLimitGroups §4.11 | yes | yes | |
| 1.5 | CharacteristicSubmanifoldsOfThreeManifolds §2.3; VirtualFibering §2.2 | yes | yes | I-bundle theorem; Hempel 10.2 |
| 1.5 | GeometricTopology §8.1; FreeGroupsAndLimitGroups §4.11 | yes | yes | |
| 2.1 | GeometricTopology §8.1 | yes | yes | |
| 3.1 | CATZeroSpacesPartII §§3.1, 6.3, 6.5 | yes | yes | Cartan–Hadamard; curvature ≤ κ |
| 3.1 | MinimalSurfacesInThreeManifolds §8.5; DifferentialGeometry §12.3 | yes | yes | 12.3 is a bold label |
| 3.2 | GeometricConvergenceOfHyperbolicManifolds §6.1; GeometricTopology §7.3 | yes | yes | |
| 3.3 | GeometricallyFiniteKleinianGroups §1.4 | yes | yes | |
| 4.1 | GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1 | yes | yes | |
| 4.1 | GeometricallyFiniteKleinianGroups §§2.3, 3.3; GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | |
| 4.2 | GeometricallyFiniteKleinianGroups §§1.4, 3.1–3.2, 4.3, 6.2 | yes | yes | Marden for torsion-free GF |
| 4.2 | GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | hyperbolization uncited (R01) |
| 4.3 | GeometricallyFiniteKleinianGroups §§1.4, 2.4, 3.2; GeometricTopology §7.3 | yes | yes | |
| 4.4 | GeometricallyFiniteKleinianGroups §1.5; GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | no finite orbit: holds for the conjugate pair |
| 5.2 | MinimalSurfacesInThreeManifolds §§1.2–1.4, 7.4, 8.3 | yes | yes | compact mean-convex region, as now routed |
| 5.3 | MinimalSurfacesInThreeManifolds §§1.2, 7.5; CATZeroSpacesPartII §3.1 | yes | yes | |
| 7.1 | SuturedManifoldsAndTautFoliations §§1.2, 1.3, 7.1 | yes | yes | |
| 7.3 | GeometricTopology §§7.3, 8.1, 8.3.1 | yes | yes | degree-one, `π₁`-injective, homeomorphism on boundary |
| 7.3 | CharacteristicSubmanifoldsOfThreeManifolds §2.1 | yes | yes | compact orientable irreducible; homotopic ⇒ isotopic ⇒ parallel |
| 8.1 | GeometricallyFiniteKleinianGroups §§3.2, 4.3 | yes | yes | |
| 8.1 | GeometricTopology §§7.3, 8.1, 8.3, 8.3.1 | yes | yes | §8.3: infinite `H₁` ⇒ Haken; closed Waldhausen |
| 8.2 | GeometricallyFiniteKleinianGroups §§2.4, 4.4 | yes | yes | |
| 8.3 | GeometricallyFiniteKleinianGroups §§10.1, 10.3 | yes | yes | (1) ⇔ (3) for cocompact Γ |
| 9.1 | SpecialFunctionsRankOneSymmetricSpaces §2.4; GeometricallyFiniteKleinianGroups §3.1 | yes | yes | |
| 9.2 | DifferentialGeometry §12.3; GeometricallyFiniteKleinianGroups §3.2 | yes | yes | |
| 9.3 | ResidualFinitenessAndSubgroupSeparability §3.3; GeometricallyFiniteKleinianGroups §§2.1, 2.3, 7.4 | yes | yes | |
| 9.4 | GeometricallyFiniteKleinianGroups §2.1 | yes | yes | |
| 10.1 | CharacteristicSubmanifoldsOfThreeManifolds §§8.1–8.2; GeometrizationAndItsConsequences §§5.1–5.2 | yes | yes | Myers; totally geodesic boundary |
| 10.2 | CharacteristicSubmanifoldsOfThreeManifolds §2.3; GeometricallyFiniteKleinianGroups §2.4; GeometricTopology §8.4 | yes | yes | |
| 10.3 | GeometrizationAndItsConsequences §§3.5, 4.2; CharacteristicSubmanifoldsOfThreeManifolds §3.3 | yes | yes | |
| 10.3 | GeometricallyFiniteKleinianGroups §2.3; KleinianGroups §§3.3, 4.4; GeometricTopology §7.1; GeometricTopologyPartII §8.2 | yes | yes | |
| 10.4 | FreeGroupsAndLimitGroups §4.11; GeometricallyFiniteKleinianGroups §2.4 | yes | yes | supplier declares `nonempty_grushkoDecomposition` |
| 10.4 (prose) | ResidualFinitenessAndSubgroupSeparability §§1.5, 8.2 | yes | yes | |

- Downstream use: subgroup dichotomy (§8.2, from "Downstream consumers" and VirtualPropertiesOfThreeManifoldGroups), 7 clauses: `PSL(2, ℂ)` → Mathlib/Tau Ceti; torsion-free → `Subgroup.IsTorsionFreeKleinian`; finite covolume → `Subgroup.IsCofiniteKleinian`; `H ≤ Γ` finitely generated → Mathlib `Subgroup.FG`; geometrically finite → GeometricallyFiniteKleinianGroups §4.3; limit set → its §2.1; virtual fibre → Conventions, `IsVirtualFibreSubgroup`.
- Downstream use: Grushko form of the embedding (§§10.3–10.4, same consumer), 6 clauses: finitely generated → `Subgroup.FG`; torsion-free Kleinian → Tau Ceti; freely indecomposable → `TauCeti.IsFreelyIndecomposable`; decomposition → `TauCeti.GrushkoDecomposition`, existence FreeGroupsAndLimitGroups §4.11; cofinite target → `Subgroup.IsCofiniteKleinian`; injective homomorphism → Mathlib `MonoidHom`.
- Downstream use: tameness (§7.5, used by HyperbolizationOfHakenManifolds §6.3), 4 clauses: hypotheses → Tau Ceti; `ℍ³/Γ` → Mathlib `MulAction.orbitRel.Quotient`; compact 3-manifold with boundary → Mathlib `ChartedSpace (EuclideanHalfSpace 3)`, `CompactSpace`, `T2Space`; interior → `ModelWithCorners.interior`. Its proof route lacks an owned input (R01).
- Previous findings: R01 (Jørgensen pair), R02 (three supplier citations), R03 (§8.3 now stated), R04 (quotations removed, §8.1 reworded) repaired; C01–C07 and N01–N02 applied; the question on Gabai's constant is settled by removing the sentence.
- Source locators checked against the text this round: about 40. Calegari–Gabai (arXiv v3): Thms 0.2–0.5, 0.9, 1.10, Defs 1.9, 1.12, Rems 1.11, 1.14, Lemma 1.15, Lemmas 2.1, 2.3, Prop 3.2, Rem 3.4, Def 5.8, Rems 5.9, 5.24, Lemma 5.11, Cor 5.12, Def 5.13, Lemma 5.20, Tameness Criteria, Thm 6.3 and the argument after it, §7 definitions, Thms 7.1–7.4, Lemma 7.10. Canary's survey: Thm 7.1, Cors 7.2–7.4, Covering Theorem, Cor 8.1. Canary's IHP notes: §4.2, Thm 4.1, Lemma 4.2, §4.7, Cor 4.9. Agol 2004 Lemma 8.1; Brock–Bromberg Thm 3.7, Lemma 3.8; Agol 2013 Cor 9.4.
- Library declarations opened at the pin: `TauCeti.EndComponents`, `TauCeti.endComponentsEquivSections`, `TauCeti.nonempty_endComponents` (`Topology/Connected/Ends/Basic.lean`); `TauCeti.SurfaceGroup.Orientable` (`GroupTheory/SurfaceGroup/Basic.lean`); `TauCeti.IsFreelyIndecomposable`, `TauCeti.GrushkoDecomposition` (`GroupTheory/Coprod/FreelyIndecomposable/Basic.lean`).
- Elaboration: `lake env lean` on a copy of `Suggested.lean` with `#check @name` for all 17 declarations gives nine `sorry` warnings and nothing else; every binder is in its own signature and the types match README §§7.5, 8.2–8.4, 9.3, 10.3–10.4; nothing changed. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`): none of the nine theorems closes.
- Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier's *Needs:* cites this roadmap (read by hand in the ten open suppliers). No change outside the folder.
- Section check: 57 lines, all `UNRESOLVED: … no roadmap has that name`, for nine suppliers that are open pull requests; with those suppliers' READMEs added in a scratch copy it reports `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`.

Overlap check: read HyperbolizationOfHakenManifolds, CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, VirtualPropertiesOfThreeManifoldGroups (open; ScalarCurvatureAndHyperbolicVolume not read), GeometricTopology, TeichmullerGeometry, GraphManifolds (main), and AlgebraicTopology §8.5 and EndsOfGroups for ends. Ends of a space: owner Tau Ceti and AlgebraicTopology §8.5 (R02); EndsOfGroups owns ends of graphs and groups only. Limit set, conical and bounded parabolic points, geometric finiteness, quasi-Fuchsian groups: owner GeometricallyFiniteKleinianGroups, copied here with credit. Hyperbolization of Haken manifolds: owner HyperbolizationOfHakenManifolds, which consumes this roadmap (R01). Pleated surfaces: owner this roadmap; HyperbolizationOfHakenManifolds §4.3 cites §3.3 for measured laminations, which §3.3 does not state (a matter for that roadmap). Grushko existence: FreeGroupsAndLimitGroups. Nothing else shared.

Source independence: 24 passages compared with 6 sources (Calegari–Gabai, Canary's survey, Canary's IHP notes, Agol 2004, Brock–Bromberg, Agol 2013), none shared beyond statements the mathematics forces; the three quotations of the previous head are gone. Largest share Calegari–Gabai, 82 of about 170 named source citations; contents compared with Calegari–Gabai §§0–7: independent (their §5 is Layers 1–2, their §§1–2 Layer 5, their §4 Layer 6; the *Needs:* of §§5.5, 7.2, 7.3 force that order).

Research link: Layers 1–7 prove the tameness theorem of Agol (2004) and Calegari–Gabai (2006), Marden's conjecture; Layers 8–10 give Canary's covering theorem (1996), the Ahlfors measure conjecture and the Kleinian embedding that Agol (2013, Corollary 9.4) uses for LERF. Rests on the README's Summary, Calegari–Gabai §0 and Agol 2013 §9, as read.

Scope: mainstream mathematics — headlines carried by Calegari–Gabai, J. Amer. Math. Soc. (2006), 385–446 (Crossref record read); Canary's survey (arXiv:1008.0118, read) states the corollaries; Canary, Topology 35 (1996), and Agol, Doc. Math. 18 (2013), as cited, venues not opened. No cited author matches the pull request's author.

## Not verifiable

- Bonahon 1986 (Ann. of Math. 124): JSTOR only. Propositions 1.2, 1.3, 1.5, 2.3 and Lemmas 1.10, 1.11, 2.1, 2.2 (§§3.2, 4.1, 4.3) were checked by computation only.
- Canary 1993 (J. Amer. Math. Soc. 6) and Canary 1996 (Topology 35): not readable legally here. The locators of §§3.2, 3.4, 4.2 and 8.1 into them were not opened, including Proposition 3.2 of the 1993 paper, which R01 knows only through Calegari–Gabai's and the README's description.
- McCullough 1986 (§1.4), Meyerhoff 1987 (§4.4), Souto 2005 (§7.3): paywalled or host not open. The formula of §4.4 was checked for internal consistency and against Calegari–Gabai's Proposition 3.2 only.
- Thurston's notes ch. 8–9, Hatcher 1991, Waldhausen 1968, Morgan 1984, Canary 1994: not opened.
- Agol 2013 and Brock–Bromberg: arXiv v1 read; the published numbering was not compared (the README cites the arXiv numbering).

Automatic checks set aside as false positives: the check that every cited section resolves reported 57 citations of nine roadmaps as naming no roadmap; those nine are open pull requests that add the roadmaps and are listed in the description's dependency block, and with their READMEs present the check reports nothing.

## Source issues

- **Misprint** in Canary, *Marden's tameness conjecture* (arXiv:1008.0118) at Theorem 7.1, p. 11: the source says a positive superharmonic function satisfies div(grad h) ≥ 0; it should be div(grad h) ≤ 0; affects nothing.
- **Misprint** in Canary, *IHP lectures on hyperbolic 3-manifolds* at Theorem 4.1, §4.5, p. 30: the source gives the same sign, div(grad h) ≥ 0, for superharmonic; it should be ≤ 0; affects nothing.
- **Misprint** in Canary, *IHP lectures on hyperbolic 3-manifolds* at §4.2, p. 28: the source says the area is −2ξ(S) minus the angle excesses; it should be −2πξ(S); affects nothing.
- **Misprint** in Canary, *IHP lectures on hyperbolic 3-manifolds* at the proof sketch of the Covering Theorem, §4.7, p. 33: the source says a disc of radius L with area above 2π|ξ(S)| gives an essential curve of length at most L; it should be radius L/2, or length below 2L; affects nothing.

## For the human reviewers

- Canary's IHP lecture notes (May 2025, on the author's own page, not refereed) carry route steps of §§3.1, 3.3, 3.4 and 9.2. No headline rests on them alone.
