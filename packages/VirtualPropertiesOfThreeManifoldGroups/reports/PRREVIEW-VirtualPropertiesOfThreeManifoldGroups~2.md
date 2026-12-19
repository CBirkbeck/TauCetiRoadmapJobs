# Review of VirtualPropertiesOfThreeManifoldGroups (pull request #7251 at 3c96dac)
**Verdict:** needs changes

**Summary.** The mathematics checks out: every sampled locator matches its source, every Check I computed is true, and the supplier sections cited exist and state what is used. Changes are still needed for four findings. Two results are planned twice in the virtual-Haken family: Hruska–Wise's relative cocompactness theorem (here and in RelativelyHyperbolicGroupsAndDehnFilling §12.1), and "geometrically finite equals relatively quasiconvex" (here and inside SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, which this roadmap depends on). The other two are in `Suggested.lean`: it declares a root-level name that a supplier's file also declares, and it leaves out the manifold forms of Thurston's Questions 15 and 17, although they can be stated at the pins. There are also five small corrections and five format notes, and nothing for a human to decide.

## R01 (P2) — Hruska–Wise's relative cocompactness theorem (HW14, Theorem 7.10) is planned twice: in §7.1 here and in RelativelyHyperbolicGroupsAndDehnFilling §12.1

As written, an implementer proves the same theorem twice along the same route, and the two roadmaps' scopes disagree about who owns it. At its open head, RelativelyHyperbolicGroupsAndDehnFilling §12.1 asks to prove "HW14, Theorem 7.10 (Theorem 1.1)", and its Scope lists "HW14, Definition 1.2, Theorem 7.10" as owned there. §7.1 here (lines 691–703) proves "HW14, Theorem 7.10 (1)" again "with HW14's proof": Lemma 2.8, HW09 Theorem 8.9, Proposition 7.8, Lemma 7.9 and Proposition 7.6. The Scope here (line 978) claims it as well.

The only difference is that 7.10(1) names the peripheral subcomplexes as `C(U*(P))`. HW14's proof builds those subcomplexes in any case (HW14, arXiv v3, Theorem 7.10, p. 41; the proof's maximal-cube step lands in `C^r*(bP)`).

The smallest repair is to have RelativelyHyperbolicGroupsAndDehnFilling §12.1 state its conclusion in the form 7.10(1), with the hemiwallspace complexes `C*(P)`. That roadmap is earlier in this chain and belongs to the same author. Then cite it from §7.1 and keep here only what is specific to cusp groups: which walls give hyperplanes of `C*(P_i)`, transversality, and `P_i`-cocompactness. If you would rather keep the form here, put it in a section of its own that says it belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12, and remove Theorem 7.10 from that roadmap's scope, so that one plan remains.

## R02 (P2) — "Geometrically finite equals relatively quasiconvex" (§2.2) is already needed, and proved inside a route, by SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, which this roadmap depends on

The supply runs both ways for this statement, and the dependency check cannot see it. §2.2 owns Hruska's Corollary 1.3 for Kleinian groups, and GeometricallyFiniteKleinianGroups §5.4 and RelativelyHyperbolicGroupsAndDehnFilling's Scope hand it here. But SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, which is earlier in the chain, proves that a geometrically finite subgroup of `Γ` is undistorted by a route "through his Corollary 1.3 (geometrically finite is relatively quasiconvex relative to the cusp groups…)". It cites no provider for that step.

§7.1 here depends on that undistortion item. The relative boundary criterion (RelativelyHyperbolicGroupsAndDehnFilling §12.3) accepts only walls of quasi-isometrically embedded subgroups, and the cusped `H_{α,i}`, `H_{β,i}` are undistorted only through SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7. So the forward direction of §2.2 is proved twice, and §7.1 reaches §2.2's content through its own supplier.

Repair: give the equivalence one owner earlier than SurfaceSubgroupsOfHyperbolicThreeManifolds. GeometricallyFiniteKleinianGroups §5.4 is the natural place: it already identifies the limit set of `H` in `∂(Γ, P)` with `Λ(H)` and leaves only the last step to this roadmap. Then have §2.2 cite it and keep its deductions (finite generation, intersections, commensurability).

## R03 (P2) — `Subgroup.IsSeparable` in `Suggested.lean` has the same fully qualified name as a declaration in ResidualFinitenessAndSubgroupSeparability's `Suggested.lean`

Any module that imports both files fails with "already declared", and the two names denote different constants. Line 76 declares `def _root_.Subgroup.IsSeparable`, which escapes this file's namespace. ResidualFinitenessAndSubgroupSeparability's `Suggested.lean` (line 47 at its open head) declares `_root_.Subgroup.IsSeparable` too, with a body that names its own `IsSeparable`.

§8.2 is meant as "the form in which other roadmaps cite it", so a consumer that needs both this file and that supplier's lemmas cannot import them together. The other suppliers that copy these definitions, CubulatedHyperbolicGroupsAreVirtuallySpecial and RightAngledArtinGroupsAndSpecialCubeComplexes, copy only `profiniteTopology` and `IsSeparable`.

Repair: drop the `_root_` declaration and write separability as `IsSeparable (H : Set G)`, as those files do, with the same change in the body of `IsLERF`; or declare the subgroup predicate inside this file's namespace.

## R04 (P2) — The manifold forms of Thurston's Questions 15 and 17, which the Summary and 8.1 list as headlines, are statable at the pins but missing from `Suggested.lean`

The acceptance test never checks two of the headline claims. The Summary claims LERF fundamental group and positive virtual Betti number for "every hyperbolic 3-manifold of finite volume", and 8.1 adds "orientable or not". `Suggested.lean` states LERF and infinite `vb₁` only for lattices in `PSL(2, ℂ)`. Those are orientation-preserving, so no Lean statement covers `π₁(M)` of a non-orientable `M`, or the identification `π₁(M') ≅ Γ` that 8.1 relies on. The module docstring names only Question 16 in the cusped case as not statable.

Both statements elaborate against this file at the pins:

```lean
theorem probe_q15 (M : Type u) [MetricSpace M] [ConnectedSpace M] [LindelofSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    (hM : TauCeti.IsFiniteVolumeHyperbolic (𝓡 3) M) (x : M) :
    IsLERF (FundamentalGroup M x) := sorry
```

The same statement with conclusion `HasInfiniteVirtualBettiNumber (FundamentalGroup M x)` elaborates too. `LindelofSpace` is needed: `IsFiniteVolumeHyperbolic` does not elaborate without it. Repair: add the two theorems under a Layer 8 section.

## C01 — `isSeparable_of_fg_kleinian` is `IsLERF` unfolded, so as a target it asks for nothing

Its proof is `isLERF_of_fg_kleinian Γ hΓ H hH` (line 306). If it is meant as a sanity check, mark it as one; otherwise leave it as the README's "Deduce" sentence in 6.1.

## C02 — `isSeparable_of_isVirtualFibreSubgroup` restates ResidualFinitenessAndSubgroupSeparability §5.2, under two hypotheses it does not use

A virtual fibre subgroup of any group is separable by that section (`isSeparable_of_le_fiber`; `Γ₀/K ≅ ℤ` is polycyclic). The hypotheses `hΓ` (torsion-free Kleinian) and `hcof` (finite covolume) at line 254 play no role. Either drop them and say that the statement is the supplier's lemma specialised, or leave the step to the route of 3.4.

## C03 — The Morgan–Tian locator in 4.1 should be "proof of Claim 18.8"

Line 465 cites "Morgan–Tian, Claim 18.8". That claim states that the invariant `s(t)` is monotone under surgery; the fact used here, that a null-homotopic embedded sphere bounds a homotopy ball, appears only in its proof (arXiv math/0607607v2, Chapter 18). SingularRicciFlows §7.2 and GeometrizationAndItsConsequences §3.5 both cite it as "proof of Claim 18.8".

## C04 — `HW09` is used four times in §7.1 as a source key but is never defined

Lines 697–700 cite "HW09, Theorem 8.9", "HW09, Proposition 1.3" and "HW09, Proposition 7.8". The key is neither expanded under Conventions (Citations) nor listed in References, so a reader cannot find the paper. Add G. C. Hruska and D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom. Topol. 13 (2009), the paper HW14 cites under that key.

## C05 — "Downstream consumers" lists four suppliers

Lines 961–966 name VirtualFibering, TamenessAndTheCoveringTheorem, ResidualFinitenessAndSubgroupSeparability and SurfaceSubgroupsOfHyperbolicThreeManifolds. This roadmap uses them; none of them uses it. Apart from GeometricTopology §7.4, whose statements it proves, no roadmap consumes it. Move those bullets to the supplier contracts or give them a heading that says what they are.

## N01 — The code span at lines 535–536 runs over a line break

`n_i = (μ_i^{p_i} λ_i^{q_i})^{k_i}` is split across two lines, so the text checker reads `^{` as TeX. Keep the span on one line.

## N02 — `Suggested.lean` imports another roadmap's module

Line 13 imports `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested` only for `limitSet`, and the README's supplier contracts never name that roadmap. Either inline the one-line body (`{x | ∃ y, AccPt x (𝓟 (MulAction.orbit Γ y))}`) or list the roadmap among the suppliers.

## N03 — The docstrings of `Suggested.lean` cite pull-request numbers

Lines 56, 88–90 and 168–169 do so; cite the roadmaps by name and section instead.

## N04 — Seven declarations of `Suggested.lean` are not named in the README

These are `isLERF_of_cocompact` (3.4), `isSeparable_of_isVirtualFibreSubgroup`, `isSeparable_of_isGeometricallyFinite`, `isSeparable_of_fg_kleinian`, `HasInfiniteVirtualBettiNumber`, `IsLarge.hasInfiniteVirtualBettiNumber` and `IsLarge.subgroup`.

## N05 — References omit works the text cites by author

Bing (1954), Moise (GTM 47), Hatcher, Morgan–Tian, Kojima, Luecke, Liu, Przytycki–Wise, Groves–Manning (*Specializing cubulated relatively hyperbolic groups*), Liu–Markovic, Scott and M. Hall are cited in the text but not listed.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `vb₁`, largeness | Klein bottle group; integer Heisenberg group; `F₂`; finite `G` | `b₁ = 1`, `vb₁ = 2` (index-2 `ℤ²`); Heisenberg finite-index subgroups have abelianisation rank 2, so `vb₁ = 2`; finite: `vb₁ = 0` | Checks true | none |
| 1.1 `IsLarge.hasInfiniteVirtualBettiNumber` | `n = 0`; `F₂` | `ℤ⁰` trivial, any `K` surjects; index-`k` subgroup of `F₂` free of rank `k+1` surjects onto `ℤ^{k+1}` | true | none |
| 1.2 finite covers | `ℝP³`; `S²×S¹`; Klein bottle × `S¹` | covers `ℝP³` (deg 1), `S³` (deg 2); index-`n` subgroups of `ℤ` give `S²×S¹`; orientable cover is `T²×S¹ = T³` | Checks true | none |
| 2.2 GF ⇔ RQC | cyclic parabolic `⟨μ⟩`; fibre `F₂` of fig-8 | `⟨μ⟩` elementary, so GF; RQC; infinite index in `ℤ²`, not full; fibre `Λ = Ĉ` with infinite index, so not GF; Hruska Cor 1.3 p. 4, Cor 9.5 p. 35 | consistent | R02 (ownership) |
| 2.3 RQC ⇒ QC | `ℤ²` relative to itself; `F(a,b)` relative to `⟨a⟩`, `H = ⟨a², b⟩` | `⟨(1,0)⟩` RQC, not full, `ℤ²` not hyperbolic; Stallings graph: `g⟨a⟩g⁻¹ ∩ H` is 1 or `⟨ga²g⁻¹⟩` of index 2, so full | Checks true | none |
| 3.1 virtual retracts | fibre `K ⊴ Γ₀` | retraction `r` gives `Δ = Γ₁ ∩ Γ₀ = K × ker r`, `ker r ≅ ℤ`, so `ℤ²` in a cocompact lattice: contradiction | Check true | none |
| 3.2, 3.3 virtual fibering, Haken | Weeks manifold; `Σ₂×S¹` | Weeks `H₁ = (ℤ/5)²`, `b₁ = 0`, does not fibre; `Σ₂×S¹` fibres and is not hyperbolic (`ℤ²`) | true | none |
| 3.4 `isLERF_of_cocompact` | no parabolic ⇔ cocompact; `F₂×F₂` | GFKG §4.4 gives the equivalence; `F₂×F₂` contains `ℤ²`, so not in a cocompact lattice | true | none |
| 4.1 torsion-free | `C = ℤ/p ≤ π₁M` | `H_{2k+1}(ℤ/p) = ℤ/p ≠ 0`, while `H_i(M̃/C) = 0` for `i > 3` (Hatcher Prop 3.29, Lemma 3.27, pp. 236–239) | contradiction holds | C03 |
| 4.2 Agol Thm 9.1 (Lean, same signature as GT `Suggested.lean` l. 314) | `S³`, `ℝP³`, `S²×S¹`; `K×S¹`; `Σ(2,3,7)`; Nil with `e ≠ 0` | first three not aspherical; `T³` cover; `PSL(2,7)` pull-back is a circle bundle over genus 3, `b₁ ≥ 6`; Nil `H₁ = ℤ² ⊕ ℤ/e`, `b₁ = 2` | Checks true; `IsAtoroidal` quantifies over locally flat tori, matching the case split | none |
| 5.1 orbifold fillings | fig-8 knot, `n = μᵏ` | `k = 2` spherical, `k = 3` Euclidean, `k ≥ 4` hyperbolic; `π(P) = ℤ × ℤ/k`; torsion iff `k > 1` (GCHM §4.2: torsion-free iff all `n_i = 1`) | true | none |
| 5.2 lattices LERF | `Q = ⟨μ⟩`, `g = λ`, `N = ⟨λμᵏ⟩` | `λμᵏ ∈ N`, so `π(λ) = π(μ⁻ᵏ) ∈ π(Q)`; not a `Q`-filling | Check true | none |
| 5.2 H-filling choice | `g' = hgp` with `p ∈ P_i` | `g'N g'⁻¹ = hgNg⁻¹h⁻¹` (`N ⊴ P_i`), so finitely many conditions, each met by a power of `n_i` | route sound | source issue (MMP) |
| 6.1 Agol Cor 9.4 | `Λ₁ ∗ Λ₂` | `cd = 3`; a non-compact quotient's core has boundary, so `cd ≤ 2`; a closed aspherical quotient has freely indecomposable `π₁` | Check true | source issue (Agol) |
| 7.1 cubulation | three slopes; one slope | 3 pairwise-crossing parallel families give dual `ℝ³` with `ℤ²` not cocompact; with one slope, `⟨a⟩` crosses no wall | Checks true | R01 |
| 7.2 wide fillings | GM21 Example 4.8; `H`-filling | `a ∉ H`, `π_i(a) ∈ H_i`; `H`-filling gives `N ≤ c⁻¹Dc`, so `s = b⁻¹(bs) ∈ B` | true (fullness unused) | none |
| 7.3 double cosets | `Q₁ = Q₂ = P_i` | `P_iP_i = P_i`, separable by 5.2 | true | none |
| 7.4 lattices virtually special | largeness by filling | preimage of finite-index `K' ≤ Γ₀(N)` has finite index and surjects onto `F₂` | true | none |
| 7.5 `isVirtuallyFibered_of_isFiniteVolumeHyperbolic` | without `LindelofSpace`; empty `M`; Seifert–Weber | does not elaborate without it (required by `IsFiniteVolumeHyperbolic`); `ConnectedSpace` excludes `∅`; SW `H₁ = (ℤ/5)³`, `b₁ = 0` | true | none |
| 8.1 Thurston Q15–18 | AFW Questions 5.3, Corollary 5.5, (C.17) | AFW states Q15–18 for hyperbolic `N`, matching; manifold-form Q15/Q17 probes elaborate | statable, absent | R04 |
| `Subgroup.IsSeparable` (l. 76) | ResidualFiniteness `Suggested.lean` l. 47 | same FQN `Subgroup.IsSeparable`, different body constant | collision | R03 |
| `isSeparable_of_isVirtualFibreSubgroup` | arbitrary group `Γ` | RFSS §5.2 (`isSeparable_of_le_fiber`) gives it; `hΓ`, `hcof` unused | true without them | C02 |
| `isSeparable_of_fg_kleinian` | proof term | `isLERF_of_fg_kleinian Γ hΓ H hH` | unfolds `IsLERF` | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2 | yes (#7164 head) | yes | LERF to subgroups, finite-index overgroups |
| 1.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 4.4, 4.6, 8.3 | yes | yes | covers, convex subgroups, linearity, virtual RFRS |
| 1.1 | GromovHyperbolicGroups §5.1 | yes | yes | q.i. invariance, finite index |
| 1.1 | FreeGroupsAndLimitGroups §2.11 | main | yes | Schreier formula |
| 1.2, 4.2 | DifferentialGeometry Layer 2 | main | yes | orientation double cover (2.4) |
| 1.3, 4.2 | GeometricTopology §7.4 | main | yes | fibre with infinite `π₁` ⇒ Haken; `π₁ ↠ ℤ` |
| 1.3 | VirtualFibering §2.1 | yes | yes | fibration ⇒ mapping torus |
| 2.1 | GeometricTopology §§7.1, 7.3 | main | yes | `ℍⁿ/Γ`; cusps, irreducible |
| 2.1 | GeometricallyFiniteKleinianGroups §§2.4, 4.4 | yes | yes | ping-pong free subgroup; covolume, cocompact iff no parabolic |
| 2.1 | GeometrizationAndItsConsequences §§1.3, 3.5 | yes | yes | torus-ended cores; irreducibility |
| 2.2 | GeometricallyFiniteKleinianGroups §§4.3, 5.2, 5.3, 5.4 | yes | yes | §5.4 defers the RQC step here |
| 2.2 | RelativelyHyperbolicGroupsAndDehnFilling §§5.1, 6.1, 6.2 | yes | yes | §5.1 undistorted in relative graph, which implies undistorted |
| 2.3 | CubulatedHyperbolicGroupsAreVirtuallySpecial §4.1 | yes | yes | Hruska 10.5, full case |
| 2.3 | RelativelyHyperbolicGroupsAndDehnFilling §§5.2, 6.2, 6.3 | yes | yes | Osin 2.41; slender; fullness |
| 2.3 | GromovHyperbolicGroups §8.1 | yes | yes | QC ⇔ f.g. undistorted |
| 3.1 | CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1 | yes | yes | torsion allowed |
| 3.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.2, 5.3, 7.5 | yes | yes | |
| 3.1 | CATZeroCubeComplexes §9.4 | yes | yes | QC iff cocompact on convex subcomplex |
| 3.1 | GeometricallyFiniteKleinianGroups §5.2 | yes | yes | |
| 3.2, 7.5 | VirtualFibering §§5.4, 6.1 | yes | yes | §6.1 orientable; route passes to `M'` |
| 3.4, 5.2 | TamenessAndTheCoveringTheorem §8.2 | yes | yes | torsion-free lattices |
| 3.4, 5.2, 6.1 | ResidualFinitenessAndSubgroupSeparability §§2.2, 3.3, 5.2 | yes | yes | |
| 3.4, 5.1 | GeometricallyFiniteKleinianGroups §4.4 | yes | yes | |
| 4.1 | GeometrizationAndItsConsequences §§2.2, 3.5 | yes | yes | Poincaré; `π₂ = 0` argument |
| 4.1 | SingularRicciFlows §7.2 | main | yes | homotopy ball in route (C03 locator) |
| 4.1 | ClassifyingSpaces §2.1 | main | yes | CW `K(G,1)` |
| 4.1 | AlgebraicTopology §§4.7, 6.3 | main | yes | §4.7 for simplicial sets |
| 4.1, 4.2 | GeometricTopology §11.2 | main | yes | Moise, smoothings, relative |
| 4.2 | GeometricTopology §1.5 | main | yes | tubular neighbourhoods |
| 4.2 | SeifertFiberedSpaces §7.2 | yes | yes | |
| 5.1 | GeometricConvergenceOfHyperbolicManifolds §4.2 | yes | yes | `±E_i` vectors, all cusps |
| 5.2, 7.3 | RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 11.2 | yes | yes | |
| 6.1 | TamenessAndTheCoveringTheorem §10.4 | yes | yes | Grushko factors |
| 6.1 | ResidualFinitenessAndSubgroupSeparability §§1.5, 7.2, 8.2 | yes | yes | |
| 7.1 | SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.1–7.3, 11.7, 11.8 | yes | yes | §11.7 route uses GF ⇒ RQC (R02) |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §§6.2, 7.2, 12.3 | yes | yes | |
| 7.1 | RelativelyHyperbolicGroupsAndDehnFilling §12.1 | yes | weaker form | U* form proved here (R01) |
| 7.1 | CATZeroCubeComplexes §§6.2, 7.1, 8.1, 8.2, 9.1 | yes | yes | §9.1 has HW14 Lemma 7.2 |
| 7.1 | GeometricallyFiniteKleinianGroups §§4.1, 4.3 | yes | yes | |
| 7.2 | RelativelyHyperbolicGroupsAndDehnFilling §§1.3, 3.2, 6.1, 6.2, 8.1, 8.2, 9.1 | yes | yes | |
| 7.2 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes | yes | |
| 7.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 7.3, 8.3 | yes | yes | double coset criterion |
| 7.4 | ResidualFinitenessAndSubgroupSeparability §3.3 | yes | yes | |
| 8.1 | ResidualFinitenessAndSubgroupSeparability §2.2 | yes | yes | |
| 8.1 | GraphManifolds §1.2 | main | yes | half lives, half dies |
| 8.1 | GeometricTopology §8.3 | main | yes | infinite `H₁` ⇒ Haken |

Downstream use: Agol, Theorem 9.1 (Summary; GeometricTopology §7.4), 9 clauses: compact Hausdorff topological 3-manifold → Mathlib `ChartedSpace`, `IsManifold`, `CompactSpace`; aspherical → Tau Ceti `TauCeti.IsAspherical`; smoothing → GeometricTopology §11.2; orientable cover → 1.2, DifferentialGeometry Layer 2; irreducible, infinite and torsion-free `π₁` → 4.1; torus case → 4.1 taming, GeometricTopology §1.5; Seifert case → SeifertFiberedSpaces §7.2; hyperbolic case → GeometrizationAndItsConsequences §3.5 with 3.3; conclusion → `TauCeti.IsVirtuallyHaken`.

Downstream use: Agol, Theorem 9.2, 5 clauses: closed hyperbolic `M` → `TauCeti.VirtualFiberingConjecture`; virtually RFRS → CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1; fibering criterion → VirtualFibering §5.4; LERF → 3.4 (TamenessAndTheCoveringTheorem §8.2, ResidualFinitenessAndSubgroupSeparability §5.2); large → CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1.

Downstream use: lattices and finitely generated Kleinian groups are LERF, 5 clauses: Kleinian → Mathlib `Subgroup`, `DiscreteTopology`; finitely generated → `Group.FG`; LERF → ResidualFinitenessAndSubgroupSeparability §1.5; lattice case → 5.1 (GeometricConvergenceOfHyperbolicManifolds §4.2) with RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 11.2 and 2.3; general case → TamenessAndTheCoveringTheorem §10.4, ResidualFinitenessAndSubgroupSeparability §§7.2, 8.2.

Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, RelativelyHyperbolicGroupsAndDehnFilling, CubicalHierarchiesAndCombination, SurfaceSubgroupsOfHyperbolicThreeManifolds, RightAngledArtinGroupsAndSpecialCubeComplexes, ResidualFinitenessAndSubgroupSeparability (open), and GeometricTopology, GraphManifolds and KleinianGroups (main). HW14 Theorem 7.10 is shared with RelativelyHyperbolicGroupsAndDehnFilling §12.1 (R01). GF ⇒ RQC is shared with SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7 (R02). The Agol statements are owned by GeometricTopology §7.4 and proved here. Nothing else is shared.

Dependency check output: `depcheck: 47 roadmaps, 155 edges, 0 problem(s)`.

- Source locators checked against the text: Agol (arXiv v1) Thms 1.1, 9.1–9.3, Cors 1.2, 9.4; MMP Prop 5.3, Thm 1.7, Cor 1.5, Def 1.6, Thm 4.4; GM21 Thm A, Cor B, Defs 3.1–3.3, Props 4.5–4.7, 6.2, Lemmas 5.1–5.2, Ex 4.8; CF Cor 1.3, Thms 7.3, 8.1, 8.3, Cor 8.2; HW14 Defs 3.18, 7.4, Constr 3.21, Rem 3.22, Lemmas 2.8, 3.23, 3.24, 7.2, 7.9, Thms 7.7, 7.10, Props 7.6, 7.8; Hruska Cors 1.3, 9.2, 9.5, Def 6.2; AFW Questions 5.3, Cor 5.5, (C.17); Hatcher Prop 3.29, Lemma 3.27; Morgan–Tian Claim 18.8 (about 60 locators in all).
- Venues confirmed through Crossref: Doc. Math. 18 (2013) 1045–1087; Amer. J. Math. 143 (2021) 95–124; Pacific J. Math. 244 (2010) 309–334; Geom. Topol. 23 (2019) 241–298; Algebr. Geom. Topol. 10 (2010) 1807–1856; Compos. Math. 150 (2014) 453–506.
- Library declarations opened at the pins: `TauCeti.VirtualHakenConjecture` (`Hyperbolic/VirtualHaken.lean`), `TauCeti.VirtualFiberingConjecture`, `TauCeti.IsVirtuallyHaken`, `TauCeti.IsVirtuallyFibered`, `TauCeti.FibersOverCircle`, `TauCeti.IsFiniteVolumeHyperbolic`, `Subgroup.IsCofiniteKleinian`, `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`, `Subgroup.IsTorsionFreeKleinian`, `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`, `TauCeti.IsAtoroidal`, `TauCeti.HomologicalOrientation.fundamentalClass`, `TauCeti.IsFiniteCover.comp`, `IsVirtuallyHaken.of_isFiniteCover`; Mathlib `FreeGroup.injective_lift_of_ping_pong`, `Subgroup.fg_of_index_ne_zero`, `Group.rank`, `GroupHomology/FiniteCyclic.lean`.
- Cross-roadmap citations resolved: about 100 section citations in 21 supplier roadmaps (14 at open heads, 7 on main); all found. The 21 copied definitions match their source files verbatim, except `Subgroup.IsSeparable`.
- Elaboration: `lake env lean` gives only `sorry` warnings. `#check @` of the 11 theorems with binders shows no dropped binder. The one-tactic probes (`simp` unfolding `IsLERF`, `IsLarge`, `HasInfiniteVirtualBettiNumber`) leave goals open, apart from C01.
- Automatic checks rerun: TeX 3 (N01), residue 1, imports 1 (N02), names 6, merge-order 1; dependency check clean.
- Copying: 8-word shared runs against eight cached sources are titles and formula fragments only.

Source independence: 25 sampled locators plus a whole-README 8-gram scan against 8 sources; nothing shared beyond titles. The largest shares are HW14 and Agol, 13 of about 80 locators each. Contents compared with HW14 and GM21: independent. Layer 7's order 7.2 → 7.3 → 7.4 → 7.5 follows GM21 §§3–6 because the Needs lines force it (7.3 needs 7.2, 7.4 needs 7.3, 7.5 needs 7.4).

Research link: Layers 3–4 prove Agol's Theorems 9.1 and 9.2 (Agol 2013); Layers 5–6 prove Manning–Martínez-Pedroza 2010, Proposition 5.3, and Agol's Corollary 9.4; Layer 7 proves Groves–Manning 2021, Theorem A and Corollary B, and Layer 8 the answers to Thurston's 1982 Questions 15–18 as AFW, Corollary 5.5 states them. This rests on the README and the sources read.

Scope: mainstream mathematics — the headline targets are in Agol, Doc. Math. 18 (2013); Groves–Manning, Amer. J. Math. 143 (2021); Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Cooper–Futer, Geom. Topol. 23 (2019); and Hruska, Algebr. Geom. Topol. 10 (2010), all confirmed through Crossref. No cited author matches the pull request's author.

## Not verifiable

- Wise, *The structure of groups with a quasiconvex hierarchy* (Annals of Mathematics Studies 209, 2021), Theorem 14.29 and Corollary 14.3: no legal copy cached. Agol and GM21 cite the 2012 manuscript, so the published numbering is unchecked.
- Bergeron–Wise, Amer. J. Math. 134 (2012), Theorem 5.3: not fetched; matched only through Agol's Theorem 9.3.
- HW09, Theorem 8.9 and Propositions 1.3 and 7.8: read through HW14's restatements (Theorem 7.7 is HW09 Theorem 8.9; Proposition 7.8 is HW09's), not the paper itself.
- Bing (Ann. of Math. 1954), Moise (GTM 47), Chesebro–DeBlois–Wilton Theorem 1.3, Burns 1971, Romanovskii 1969, Minasyan 2006, Haglund–Wise 2008: not fetched; none carries a sampled target.

Automatic checks set aside as false positives:
- The six "undeclared names" (`isGeometricallyFinite_or_isVirtualFibreSubgroup`, `isLERF_coprod`, `isLERF_freeGroup`, `isLERF_of_finiteIndex`, `isSeparable_iff_subgroupOf`, `isSeparable_of_le_fiber`) are supplier declarations listed under the supplier contracts, each declared in that supplier's `Suggested.lean`.
- The process-word hit on "stand-in" (line 90) describes RightAngledArtinGroupsAndSpecialCubeComplexes's carrier, not a shortcut of this roadmap.
- The report that the roadmap is missing from the merge order (the rule that every roadmap stands in the published order after all its suppliers, so that none merges before what it cites) reflects only that a roadmap still under review is not yet in that list; the candidate order and the dependency check place it after its suppliers, with no upward or cyclic edge.

## Source issues

- **Gap** in Agol 2013 (arXiv 1204.2810v1) at proof of Corollary 9.4, p. 16: the source says every Kleinian group embeds in a finite-covolume Kleinian group; it should be restricted to finitely generated groups, since a Kleinian free product of cyclic groups of unbounded order fits in no lattice; affects the proof.
- **Gap** in Manning–Martínez-Pedroza (arXiv 0811.4001v3) at proof of Proposition 5.3, p. 13: the source says Theorem 4.4 makes `π(H)` quasiconvex; it should say relatively quasiconvex, upgraded through virtually cyclic peripheral images; affects the proof.
- **Misprint** in Manning–Martínez-Pedroza (arXiv 0811.4001v3) at proof of Proposition 5.3, p. 13: the source says finitely many conjugates `P_i^t` meet `H` nontrivially; it should say finitely many `H`-conjugacy classes with infinite intersection; affects nothing.
- **Gap** in Groves–Manning (arXiv 1708.07968v3) at proof of Theorem A, pp. 21–22: the source applies Minasyan's double-coset theorem, which is for quasiconvex subgroups, to images known only to be relatively quasiconvex; it should state the upgrade through virtually cyclic peripheral images; affects the proof.

## For the human reviewers

- none
