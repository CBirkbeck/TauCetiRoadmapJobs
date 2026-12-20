# Review of VirtualFibering (pull request #7240 at 7dc3c3e)
**Verdict:** needs changes

**Summary.** Changes are needed, for two P2 findings. The opening Summary states two of its headline theorems without the restriction the layers carry: the fibred-face description of the real fibred classes fails for `T³`, and the virtual depth-one theorem fails for `(S³, ∅)`, both by the roadmap's own Checks. Tischler's theorem, a headline, can be stated at the pins on Tau Ceti's smooth closed forms, and `Suggested.lean` neither states it nor names it as not statable. All five findings of the previous review are repaired, and the new route of §3.3 through the relative Euler class is sound. There are four small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — Two headline statements of the Summary are false as written, each refuted by a Check of the roadmap

A reader who stops at the Summary takes away two theorems the layers do not prove and that are false.

- The third headline (lines 29–31) says that the classes represented by nowhere-vanishing closed forms "fill the open cones over a symmetric union of top-dimensional faces of the unit ball of the Thurston norm (the fibred faces)". On `T³` the norm vanishes, the unit ball is all of `H¹` and has no face, while every nonzero class is represented by such a form. §3.3's Check "A kernel cone that is not convex" says so ("On `T³` the fibred cone is `H¹ ∖ {0}`"), and §3.2 and §3.3 treat `x ≡ 0` apart. The same holds for `S¹ × D²`, `T² × [0, 1]` and the other manifolds of §2.5.
- The last headline (lines 43–45) says "A taut sutured manifold with RFRS fundamental group has a finite cover carrying a taut foliation of depth at most one". §6.2 proves this for `R(γ) ≠ ∅`, and its Check "Empty `R(γ)`" gives the counterexample: `(S³, ∅)` is taut with trivial, hence RFRS, fundamental group and carries no taut foliation.

Smallest change: in the third headline write "fill a symmetric union of top-dimensional Thurston cones (the fibred cones): the open cones over fibred faces of the unit ball of the Thurston norm, or, when the norm vanishes identically, all of `H¹(M; ℝ) ∖ {0}`"; in the last, "A connected taut sutured manifold `(M, γ)` with `R(γ) ≠ ∅` and RFRS fundamental group".

## R02 (P2) — Tischler's theorem, a headline, can be stated at the pins and is absent from `Suggested.lean`

The acceptance test omits one of the roadmap's named theorems, and its docstring does not list it among those that cannot be stated, so an implementer cannot tell whether the omission is intended. The docstring's list of what is not statable (lines 27–33) names the Thurston norm, the relative form of Agol's theorem, the many-fibred-faces theorem and the depth-one theorem. It is silent on Tischler's theorem (Summary, third headline; §3.3).

The pinned Tau Ceti has smooth differential forms on manifolds and their closedness: `TauCeti.SmoothForm` (`TauCeti/Geometry/Manifold/DifferentialForm/Smooth.lean`) and `TauCeti.SmoothForm.IsClosed` (`TauCeti/Geometry/Manifold/DifferentialForm/Closed/Basic.lean`). The following elaborates against them, with `sorry` as the only warning:

```lean
import Mathlib
import TauCeti.Topology.MappingTorus.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Closed.Basic
open scoped Manifold ContDiff
open TauCeti
theorem tischler {N : Type} [TopologicalSpace N] [T2Space N] {n : ℕ}
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) N] [IsManifold (𝓡 n) ∞ N] [CompactSpace N]
    [Nonempty N] (w : SmoothForm (𝓡 n) N ℝ 1) (hclosed : w.IsClosed)
    (hne : ∀ x, w.val x ≠ 0) : FibersOverCircle N := by
  sorry
```

This is Tischler's own setting, a closed manifold. Repair: state it, and say in the docstring what of §§3.3–3.4 remains unstated and why (the boundary form needs the restriction of a form to `∂N`; the perturbation to rational periods and the set `Σ(M)` need the period homomorphism).

## Deferred findings

- D01 — stands

## C01 — The second clause of Lemma 2.1 in §3.1 fails for one value of `k` when read as Friedl–Kitayama state it

§3.1 (lines 531–532) says "there is `m` with `φ` subordinate to `mφ + ψ`, and then to `kφ + ψ` for all `k ≥ m`". Take `x(φ) = 0`, a kernel of dimension at least two (for instance `Σ₂ × S¹` with `b(φ) = 0`) and `ψ = −5φ`. Then `φ` is subordinate to `φ + ψ = −4φ`, since both lie in the kernel cone, but `5φ + ψ = 0` and subordination to the zero class is not defined. Would read: "there is `m` such that for every `k ≥ m` the class `kφ + ψ` is nonzero and `φ` is subordinate to it."

## C02 — The route for fibred cones over faces in §3.3 does not say why the hypotheses of the supplier sections it cites hold

An implementer applying SuturedManifoldsAndTautFoliations §§6.2 and 6.3 must check three things the route (lines 600–617) leaves unsaid. Each holds, and one clause apiece would do.

- §6.2 asks for a surface that is incompressible and `∂`-incompressible. A fibre `S` with `χ(S) < 0` is both, its complement being `S × [0, 1]`.
- §6.3 assumes that no leaf is a sphere or a disc. Such a leaf of `ker ω` would make `M` a solid torus by Reeb stability (§4.2 there), where `x ≡ 0`, against `x > 0` on `C`.
- "The kernel of a good form is a taut foliation" is asserted with no argument. The flow of a field `ξ` with `ω(ξ) = 1` gives a closed transversal through every leaf, by recurrence in a flow box.

## C03 — The route of §6.3 is not Friedl–Kitayama's proof

§6.3 (line 995) gives its route as "Friedl–Kitayama, proof of Proposition 3.3(1)". That proof (arXiv v3, p. 8) is two lines: the equivariant sphere theorem of Meeks–Simon–Yau for irreducibility, and Gabai's Corollaries 5.3 and 6.13 and Lemma 6.14 with Thurston's Corollary 2 for the rest. The route written here gets irreducibility from `π₂ = 0` and the Poincaré conjecture and proves the general norm-minimizing step itself. Would read "Route (after Friedl–Kitayama's proof, with irreducibility from the Poincaré conjecture in place of the equivariant sphere theorem)".

## C04 — `metadata.toml` lacks the core key

The file holds only `topic = "math.GT"`. A roadmap in topology is core, so it needs `core = true` on the next line, as GeometricTopology's `metadata.toml` has; without it, workers that choose a roadmap for themselves pass this one over.

## N01 — §2.1 still cites no text for its two theorems

Ehresmann's theorem for a submersion to the circle on a manifold with boundary, and the dual surface lemma, carry only supplier citations. A locator in a textbook would let a reader check them.

## Earlier findings

- R01 — repaired: the fixed-flow step is gone; §3.3 now moves the foliation with the form ("`x = −e` on `C̄`", then "they all agree"), and the point-push example is a Check ("A fixed flow does not do").
- R02 — repaired: §3.3 handles `∂N ≠ ∅` "by applying these to the double of `N` along a collar of `∂N`"; §6.3 states the tautness of finite covers with Friedl–Kitayama, Proposition 3.3(1), and §6.2 cites it.
- R03 — repaired: §2.1 cites SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 and §5.4, and the supplier contracts list them.
- R04 — repaired: the four manifold statements are on `𝓡∂ 3`; Agol's theorem carries the toral-boundary hypothesis.
- R05 — repaired: "FreeGroupsAndLimitGroups §§4.5, 4.7, 4.10; AlgebraicTopology §5.8; …" and "SuturedManifoldsAndTautFoliations Layer 8 and SuturedManifoldsAndTautFoliations §2.1".
- C01 — repaired: "(Friedl–Kitayama, §2.2)", the clause dropped.
- C02 — repaired: "Strebel, condition (C1.8) and Remark C1.9, pp. 120–121".
- C03 — repaired: the first route bullet of §3.4 ends "`[χ] ∈ Σ¹(G)`".
- C04 — not repaired: deferred (D01).
- C05 — repaired: DifferentialGeometry Layer 3 is in §2.1's Needs, DeRhamCohomologyAndDuality §1.2 in §3.4's.
- C06 — repaired: "a group with a finite-dimensional `K(π, 1)` having no element of finite order (Aschenbrenner–Friedl–Wilton, (C.2))".
- C07 — repaired: the description says "Three statements in Agol's paper are corrected".
- N01 — repaired: the Lean file names the roadmap alone.
- N02 — partly: §§2.5, 3.2 and 4.3 now cite a text; §2.1 does not (N01 above).

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Summary, fibred-face headline | `T³` | `x ≡ 0`, ball `= H¹`, no faces; `Σ(T³) = H¹ ∖ {0}` | false as written → R01 |
| Summary, depth-one headline | `(S³, ∅)`; `(B³, one suture)` | taut, `π₁ = 1`, no taut foliation; product, depth 0 | false as written → R01 |
| §1.5 BNS theorem, `fg_iff_forall_mem_sigmaOne` | `G` finite; `ℤ`, `N = 1`; `F₂`, `N = F₂'` | both sides true; true; false and `Σ¹ = ∅` | Strebel A4.1, BNS B1 ✓ |
| §1.6 centre, products, quotients, finite index | `ℤ²`; `F₂ × ℤ`; `F₂ ↠ ℤ²`; `K × ℤ`, `K ≤ F₂` index 2 | all; nonzero on `ℤ`; complements one way; `b₁(H) = 4 > 3` | A2.4, A2.6, A2.7, B1.8, B1.11 ✓ |
| §1.6 `mem_sigmaOne_iff_comp_subtype` | from B1.11 | `χ ≠ 0 ⇒ χ∣H ≠ 0`; `ι*` injective, image `S(H, H ∩ G')` | iff holds ✓ |
| §1.8 RAAG | two vertices no edge; complete | `L(χ)` disconnected or not dominating, `∅` separates: `Σ¹ = ∅`; `Σ¹ = S` | B1.17, B1.18(a) ✓ |
| §1.9 abelian cover | `BS(1,2)`; `ℤ`; `F₂` | image `2^r ℤ ≠ ℤ[1/2]` for `χ`, all for `−χ`; both; neither | BNS Thm G, 5.1, Lemma 5.2 ✓ |
| §1.4 HNN form, sign | BNS 4.4 with `t' = t⁻¹` | `B₁' = D`, `B₂' = C`; `−χ ∈ Σ_BNS ⇔ B = C` | matches `C = B` ✓ |
| §2.1 fibrations | `Σ₂ × S¹` composed with `z²`; LES | two fibres, `im p_* = 2ℤ`; index of `im p_*` = number of components | ✓ |
| §2.2 two-sided form | annuli of `F₂ ∖ int F'` | `#∂F₂ = #∂F' − 2·(annuli on ∂F')`; equal, so none | ✓ |
| §2.3 Stallings one-sided | handlebody; `(Σ₂ × S¹) # (S² × S¹)`; graph with `b₁ = 1` | `Σ¹(F₂) = ∅`; free product, `Σ¹ = ∅`; cycle edge class `±1` on generator | BNS p. 469 ✓ |
| §2.3 Lean, boundary forms | `B³`; `S¹ × D²`; `S² × [0,1]` | no surjection; fibres; not `IsSphereBoundsBall` (locally flat interior sphere) | ✓ |
| §2.5 | torus bundles | `b₁ = 1 + dim ker(A − 1)`: `I` 3, unipotent 2, Anosov 1 | ✓ |
| §3.1 converse with `> 0` | `x(ψ) = 0 < x(φ)`; `S¹ × D²` | `x(φ + tψ) = x(φ)` all `t`, `ψ = lim r(φ' + ψ/r)`; `±φ` rays meet in 0 | ✓ |
| §3.1 Lemma 2.1 second clause | `x(φ) = 0`, `dim V ≥ 2`, `ψ = −5φ` | `m = 1` works, `k = 5` gives `0` | C01 |
| §3.2 fibred cone theorem | `T³`; trefoil; `5₂`; non-toral boundary | all classes, `x ≡ 0`; both rays; `2t² − 3t + 2` not monic; empty union | ✓ |
| §3.3 Tischler | `T²`, `dx + √2 dy`; `∂N ≠ ∅` | `dx + (p/q) dy` fibres; double retracts onto `N` | ✓ |
| §3.3 cones over faces | linear `x + e ≥ 0` on `C̄`, `= 0` at interior `φ₀`; index sum | `x = −e`; `#dis − #agr = −(#dis + #agr) ⇒ #dis = 0`; `ψ∣T = −cω∣T ⇒ (ψ + cω)∣T = 0` | sound ✓; C02 |
| §3.3 `x ≡ 0`, `b₁ ≥ 2` | `T² × I`, `T³`, Heisenberg | classes pulled back from `T²` or linear; nowhere zero on `M`, `∂M` | ✓ |
| §3.4 Theorem E | `P × S¹`; knots; handlebody | nonzero on circle; both or neither point; `∅ = ∅` | BNS Thm E, Cor F ✓ |
| §4.1 detection, `exists_surjective_int` | `ℤ[1/3]`; `ℤ`; finite `G ≠ 1` | index `2^i`, `⋂ = 0`, `Hom(·, ℤ) = 0`; leaves at `v₂(g)`; `G_r^{(1)} = G` | FG needed ✓ |
| §4.2 growth | transfer | `g ≠ 0` in `H₁(K'; ℚ)`, `↦ 0` in `H₁(K; ℚ)`, surjective ⇒ `b₁(K') > b₁(K)` | AFW (G.18), (G.19) ✓ |
| §4.3 | `S³`, `ℝP³` | virtually RFRS, `b₁ = 0` in every cover | AFW (C.1), (C.2) ✓ |
| §5.1 inductive step | Agol's four conditions | ray close; `C_{q*f}` facet; maximal face; interior representative | Agol, proof of 5.1 ✓ |
| §5.2 descent | Lemma 4.1 ⇒ lift | image of `π₁(Q)` in `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁` | Agol p. 12 ✓ |
| §5.3 Agol | `χ(M) = Σ(1 − gⱼ)`; Sol bundle; `UT(Σ₂)` | 0 iff all `gⱼ = 1`; covers Anosov, `b₁ = 1`; `x ≡ 0`, no torus fibre | Agol 5.1, §9; AFW (G.20) ✓ |
| §5.4, `isVirtuallyFibered_of_isVirtuallyRFRS` | `S³`, `ℝP³`; `S¹ × D²` | excluded by `Infinite`; fibres | ✓ |
| §6.1 many faces | facets `Fᵢ ≠ ±Fⱼ`; `Σ₂ × S¹` | segment between interior points leaves `∂B`; two faces in every cover | AFW 8.12, 8.14, Remark (1) ✓ |
| §6.2 depth one | `(S³, ∅)`; `R = ∅`, `π₁` finite RFRS | no taut foliation; forces `M = S³` | Agol 6.1, 6.2 ✓ |
| §6.3 covers of taut | one-sided `R`; `π₂ = 0` | `[R] = 0`, `χ₋ = 0` upstairs; lift bounds compact simply connected `K` | FK 3.3(1) ✓; C03 |
| Tischler in Lean | closed `N`, `n = 0` | elaborates on `SmoothForm`, `IsClosed`; `n = 0` vacuous | absent → R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | FreeGroupsAndLimitGroups §4.5 | main | yes | amalgams, HNN |
| §1.4 | FreeGroupsAndLimitGroups §4.7 | main | yes | Bass–Serre tree |
| §1.4 | FreeGroupsAndLimitGroups §4.10 | main | yes | induced splittings |
| §1.7 | FreeGroupsAndLimitGroups §4.5 | main | yes | |
| §1.8 | RightAngledArtinGroupsAndSpecialCubeComplexes §1.2 | #7239 head | yes | standard subgroups |
| §1.9 | AlgebraicTopology §5.8 | main | yes | subgroup covers |
| §2.1 | GeometricTopology §7.4 | main | yes | |
| §2.1 | GeometricTopology §8.1 | main | yes | |
| §2.1 | GeometricTopology §8.3 | main | yes | |
| §2.1 | GeometricTopology §11.2 | main | yes | |
| §2.1 | DifferentialGeometry Layer 3 | main | yes | flows |
| §2.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | main | yes | bundle = mapping torus |
| §2.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.4 | main | yes | needs `π₂(B) = 0`, path-connected fibre |
| §2.2 | CharacteristicSubmanifoldsOfThreeManifolds §2.3 | #7202 head | yes | closed `F`, `n = 1` |
| §2.2 | SuturedManifoldsAndTautFoliations §2.1 | #7152 head | yes | |
| §2.3 | GraphsOfSpaces §5.1 | main | yes | |
| §2.3 | GraphsOfSpaces §6.2 | main | yes | |
| §2.4 | GeometrizationAndItsConsequences §4.1 | #7213 head | yes | covers, through the double |
| §3.1 | GeometricTopologyPartII §11.1 | #3784 head | yes | |
| §3.1 | SuturedManifoldsAndTautFoliations §7.2 | #7152 head | yes | toral boundary |
| §3.2 | GeometricTopologyPartII §11.1 | #3784 head | yes | same exclusion of fibres |
| §3.3 | AlgebraicTopology §8.10 | main | yes | |
| §3.3 | AlgebraicTopology §8.12 | main | yes | |
| §3.3 | AlgebraicTopology §8.13 | main | yes | boundaryless; double used |
| §3.3 | DeRhamCohomologyAndDuality §1.2 | main | yes | |
| §3.3 | SuturedManifoldsAndTautFoliations §6.1 | #7152 head | yes | relative class, index sum |
| §3.3 | SuturedManifoldsAndTautFoliations §6.2 | #7152 head | yes | `∂`-incompressible, C02 |
| §3.3 | SuturedManifoldsAndTautFoliations §6.3 | #7152 head | yes | no disc leaf, C02 |
| §3.4 | GeometricTopology §8.1 | main | yes | with the added deduction |
| §3.4 | GeometricTopology §11.2 | main | yes | |
| §3.4 | DeRhamCohomologyAndDuality §1.2 | main | yes | |
| §4.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.1 | #7239 head | yes | |
| §4.2 | ResidualFinitenessAndSubgroupSeparability §6.2 | #7164 head | yes | (VRC) |
| §4.3 | GeometricTopology §8.1 | main | yes | |
| §4.3 | GeometrizationAndItsConsequences §4.1 | #7213 head | yes | |
| §5.1 | SuturedManifoldsAndTautFoliations §8.1 | #7152 head | yes | |
| §5.1 | SuturedManifoldsAndTautFoliations §8.2 | #7152 head | yes | |
| §5.1 | SuturedManifoldsAndTautFoliations §8.3 | #7152 head | yes | |
| §5.2 | SuturedManifoldsAndTautFoliations §2.1 | #7152 head | yes | |
| §5.2 | SuturedManifoldsAndTautFoliations §8.2 | #7152 head | yes | |
| §5.2 | SuturedManifoldsAndTautFoliations §8.3 | #7152 head | yes | |
| §5.2 | SuturedManifoldsAndTautFoliations §8.4 | #7152 head | yes | |
| §5.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.1 | #7239 head | yes | |
| §5.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | #7239 head | yes | |
| §5.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | #7239 head | yes | |
| §6.1 | GeometricTopology §7.3 | main | yes | |
| §6.1 | GeometricTopology §7.3.1 | main | yes | |
| §6.1 | GeometricTopology §8.1 | main | yes | |
| §6.1 | GeometricTopologyPartII §11.1 | #3784 head | yes | norm criterion |
| §6.2 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | #7202 head | yes | extended here |
| §6.2 | SuturedManifoldsAndTautFoliations §2.3 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §2.4 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §4.4 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §8.3 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §8.4 | #7152 head | yes | |
| §6.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.1 | #7239 head | yes | |
| §6.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | #7239 head | yes | |
| §6.2 | FreeGroupsAndLimitGroups §4.11 | main | yes | Kurosh |
| §6.3 | GeometricTopology §8.1 | main | yes | sphere theorem |
| §6.3 | GeometricTopology §8.6 | main | yes | Poincaré conjecture |
| §6.3 | SuturedManifoldsAndTautFoliations §2.1 | #7152 head | yes | |
| §6.3 | SuturedManifoldsAndTautFoliations §4.2 | #7152 head | yes | lifts are taut |
| §6.3 | SuturedManifoldsAndTautFoliations §5.2 | #7152 head | yes | sutured form, `∂M ≠ ∅` |
| §6.3 | SuturedManifoldsAndTautFoliations §6.3 | #7152 head | yes | toral case; general case proved here |

- Downstream use: Agol's theorem (§5.4, consumed by VirtualPropertiesOfThreeManifoldGroups, whose Needs lines cite §§5.4 and 6.1), 6 clauses: compact connected smooth `M` → Mathlib `ChartedSpace`, `IsManifold`, `CompactSpace`, `ConnectedSpace`; orientable → `TauCeti.Orientable`; irreducible → `TauCeti.IsSphereBoundsBall`; toral boundary → Mathlib `ModelWithCorners.boundary`, `connectedComponentIn`; `π₁` infinite and virtually RFRS → `FundamentalGroup`, `IsVirtuallyRFRS` (RightAngledArtinGroupsAndSpecialCubeComplexes §8.3, copied verbatim, compared); conclusion → `TauCeti.IsVirtuallyFibered`. Stated as `isVirtuallyFibered_of_isVirtuallyRFRS`.
- Downstream use: the Bieri–Neumann–Strebel theorem (§1.5), 4 clauses: `G` finitely generated → `Group.FG`; `N ⊇ [G, G]` → `commutator`; `Σ¹` → `sigmaOne` (§1.2); characters vanishing on `N` → `MonoidHom` condition. Stated as `fg_iff_forall_mem_sigmaOne`.
- Downstream use: Tischler's theorem (§3.3), 3 clauses: compact smooth `N` → Mathlib carriers; closed nowhere-vanishing `1`-form → `TauCeti.SmoothForm`, `TauCeti.SmoothForm.IsClosed`; fibres → `TauCeti.FibersOverCircle`. The statement written out in R02 elaborates; the file does not state it (R02).
- Source locators checked against the text this round (about 45): Bieri–Neumann–Strebel (Theorems B1, E, G, 5.1, Corollary F, Propositions 3.3(i), 4.4, Lemma 5.2, §5 Construction, proof of Theorem E pp. 468–469); Strebel (A2.1a Examples 1 and 3, (A2.5)–(A2.6), A2.3, A2.4, A2.6, A2.7, A3.1, A3.3, A3.4, A4.1, A4.3, B1.1, B1.3, B1.8, B1.11, B1.17, B1.18, B4.1, C1.9); Agol (Theorems 1.1, 5.1 with proof, 6.1 with proof, 6.2 and Remark, 7.2, Lemmas 4.1, 4.3, Corollary 4.2, §9); Friedl–Kitayama (Theorems 1.1, 5.1, §§2.1, 2.2, 5.1, Lemma 2.1, Proposition 3.3, Lemma 5.4); Aschenbrenner–Friedl–Wilton (Theorem 1.20, (C.1), (C.2), (G.18)–(G.20), Propositions 8.11, 8.12, 8.14, Remark (1) after 8.15); Kielak, Theorem 5.33.
- Library declarations opened at the pin: `TauCeti.IsSphereBoundsBall`, `TauCeti.FibersOverCircle`, `TauCeti.MappingTorusPresentation`, `TauCeti.IsVirtuallyFibered`, `TauCeti.IsFiniteCover` (printed); `TauCeti.SmoothForm` (`TauCeti/Geometry/Manifold/DifferentialForm/Smooth.lean`), `TauCeti.SmoothForm.IsClosed` (`TauCeti/Geometry/Manifold/DifferentialForm/Closed/Basic.lean`), `TauCeti.RoughForm`, `TauCeti.IsPrimitiveOn`.
- Cross-roadmap citations resolved: the 64 rows above, against main and the heads of #7239, #7152, #3784, #7202, #7213 and #7164; no supplier cites this roadmap on a Needs line; VirtualPropertiesOfThreeManifoldGroups cites §§2.1, 5.3, 5.4 and 6.1, all present.
- Automatic checks rerun: the dependency check against the candidate order gives `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The section check reports 36 lines, every one an open-pull-request supplier it cannot see, and no cycle. No file outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. `#check @` on all 20 declarations shows each keeps its binders, the `TauCeti.Orientable` instance included, and matches the README's generality. `rfl`, `simp`, `infer_instance` and `exact?` close none of the 13 theorems.

Overlap check: read SuturedManifoldsAndTautFoliations, VirtualPropertiesOfThreeManifoldGroups, GeometrizationAndItsConsequences (open), GeometricTopology, SurfaceBundlesAndMappingClassGroupsOfSpheres (main). Thurston norm and the fibred face theorem: GeometricTopologyPartII §11.1 (cited). Euler classes, general position, guts and Agol's lemmas: SuturedManifoldsAndTautFoliations (cited). RFRS: RightAngledArtinGroupsAndSpecialCubeComplexes (copied verbatim, cited). Bundles over the circle and the `π₁` sequence: SurfaceBundlesAndMappingClassGroupsOfSpheres §§5.3–5.4 (cited). Stallings' theorem, `Σ¹`, Agol's criterion: this roadmap. Tischler's theorem: this roadmap, with the attribution elsewhere deferred (D01). Tautness of finite covers of taut sutured manifolds: stated here in §6.3, which says it belongs to SuturedManifoldsAndTautFoliations Layer 7; that roadmap is still a pull request, so the placement follows the rule. No `Suggested.lean` name collides with another roadmap's.

Source independence: 13 passages compared with 5 sources (§1.4 with Strebel A3.4; §1.5 with A4.1; §1.6 with B1.8 and B1.11; §1.8 with B1.17; §1.9 with Bieri–Neumann–Strebel §5; §2.3 and §3.4 with their pp. 468–469; §3.1 with Friedl–Kitayama §§2.1–2.2; §5.1, §5.2 and §6.2 with Agol pp. 11–13; §6.3 with Friedl–Kitayama 3.3; §4.2 with Aschenbrenner–Friedl–Wilton (G.18)–(G.19)), none shared beyond titles and forced lists of hypotheses; largest share Bieri–Neumann–Strebel, about 19 of 75 locators (Strebel about 18); contents compared with Bieri–Neumann–Strebel §§1–9 and Strebel A1–A4, B1–B4: independent. §§1.1–1.5 run parallel to Strebel A1–A4, in the order their Needs lines force.

Research link: Agol's criterion (Agol 2008, Theorem 5.1) is the fibering half of the virtual Haken theorem (Agol 2013, Theorem 9.2), which VirtualPropertiesOfThreeManifoldGroups assembles from §5.4; §3.4 is Bieri–Neumann–Strebel 1987, Theorem E and Corollary F. Rests on the README's overview and Downstream consumers and on Aschenbrenner–Friedl–Wilton (G.20), read.

Scope: mainstream mathematics — Bieri–Neumann–Strebel, Invent. Math. 90 (1987) (GDZ scan, running head read); Agol, J. Topol. 1 (2008) and Friedl–Kitayama, Enseign. Math. 60 (2014) (arXiv texts read; venues from Crossref in the previous round); Aschenbrenner–Friedl–Wilton, EMS 2015. No cited work is the pull request author's.

## Not verifiable

- Thurston, *A norm for the homology of 3-manifolds* (Mem. AMS 1986): no open copy; Theorem 5 and Corollary 2 are read through Kielak, Theorem 5.33, and Bieri–Neumann–Strebel, p. 454.
- Tischler (Topology 9, 1970), Long–Reid (Topology 47, 2008), Tollefson–Wang (Topology 35, 1996): paywalled, uncertified.
- Hempel, *3-Manifolds*, Theorem 10.2 and Chapter 10, and Stallings 1962: books with no open copy.
- Brown 1987 and Dunfield 2001: not reread this round; Strebel B4.1 confirms Brown's theorem as stated.

Automatic checks set aside as false positives: the section check reports 36 citations of six roadmaps as naming no roadmap, because those suppliers are open pull requests that the checked tree does not contain, although the description lists each under "Depends on"; the citation resolver reports `IsRFRS.exists_surjective_int` as found nowhere, although `Suggested.lean` declares it; the signature extract flags four declarations as having dropped an orientability binder, which is present as `TauCeti.Orientable`, and lists a declaration `in` read from docstring text.

## Source issues

- **Error** in AGOL08 at Theorem 1.1, arXiv v2 p. 2: the source says compact irreducible orientable `M` with `χ(M) = 0` and `π₁` in a right-angled Artin or Coxeter group virtually fibres; it should assume `π₁(M)` infinite (`S³` and `ℝP³` fail); affects a stated result.
- **Error** in AGOL08 at Theorem 6.1, arXiv v2 p. 13: the source says every connected taut sutured manifold with RFRS `π₁` has a cover with a depth-one taut foliation; it should assume `R(γ) ≠ ∅` (`(S³, ∅)` fails, by Novikov); affects a stated result.
- **Error** in AGOL08 at Theorem 7.2, arXiv v2 p. 14: the source says virtually RFRS, not virtually abelian `π₁` gives covers with arbitrarily many fibred faces; it should add a hypothesis such as finite-volume hyperbolic interior (`Σ₂ × S¹` has two faces in every cover); affects a stated result; corrected in print at Aschenbrenner–Friedl–Wilton, Remark (1) after Proposition 8.15.
- **Error** in FK14 at §2.1, property (1), arXiv v3 p. 5: the source says every Thurston cone is closed under addition; it should exclude kernel cones of dimension at least two (`φ + (−φ) = 0` on `Σ₂ × S¹`); affects a stated result.
- **Error** in FK14 at §2.1, property (3), arXiv v3 p. 5: the source says additivity of `x` on `φ, ψ` puts them in one closed Thurston cone; it should require `x(φ + ψ) > 0` (`φ, −φ` on `S¹ × D²`); affects a stated result.
- **Error** in FK14 at Lemma 2.1(3), arXiv v3 p. 5: the source says subordination of `φ` to `mφ + ψ` gives subordination to `kφ + ψ` for every `k ≥ m`; it should require `kφ + ψ ≠ 0` (`x(φ) = 0`, `ψ = −(m + 1)φ`); affects a stated result.
- **Misprint** in FK14 at §2.1, arXiv v3 p. 4: the source says kernel cones are maximal connected subsets of `H¹(N; ℚ) ∖ {0}`; it should say real cohomology, or rational points of such subsets of `H¹(N; ℝ)`; affects nothing.

## For the human reviewers

- none
