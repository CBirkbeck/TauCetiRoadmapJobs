# Review of VirtualFibering (pull request #7240 at 9610429)
**Verdict:** needs changes

**Summary.** Changes are needed, for five P2 findings and nothing worse. In the mathematics: the transversality step that §3.3 asks an implementer to prove is false for an arbitrary choice of monodromy (a point-push monodromy on `Σ₂ × S¹` refutes it). Two supplier sections are cited for cases their hypotheses exclude: AlgebraicTopology §8.13 for manifolds with boundary, and SuturedManifoldsAndTautFoliations §7.2 for compression bodies. §2.1 restates two results that SurfaceBundlesAndMappingClassGroupsOfSpheres on main already owns. `Suggested.lean` leaves out the boundary cases of Stallings' and Agol's theorems, which can be stated at the pins and which the downstream consumer uses. Three Dependencies paragraphs are written in a form the repository's tools misread. There are also seven small corrections and two format notes. Nothing is left for a human to decide.

## R01 (P2) — The transversality step of §3.3 is false for an arbitrary monodromy, so the route to "`Σ(M)` is the union of the fibred cones" asks the implementer to prove a false statement

An implementer who follows the route will fix a flow for which the step fails. The text (§3.3, third bullet, lines 585–589) fixes "a vector field `ξ` tangent to `∂M` generating the suspension flow of a monodromy of `p₀`". It then asks, "as this roadmap's own step", that every rational `ψ ∈ C` have a fibre isotopic to a surface transverse to `ξ`.

Here is a counterexample. Take `M = Σ₂ × S¹`, with `p₀` the projection and `C = {b > 0}`. Let `h` push a point `x₀` once around a loop `γ ⊂ Σ₂` with `[γ] ≠ 0`. Then `h` is isotopic to the identity, so `ξ = ∂_θ + V_θ` generates the suspension flow of a monodromy of `p₀`. Here `V` is the time-dependent field of the push isotopy, supported near `γ` and zero near `θ = 0`. The flow has a closed orbit of class `[S¹]` through any point off the support, and one of class `[S¹] + [γ]` through `x₀`. Take `ψ = dθ + α`, with `α ∈ H¹(Σ₂; ℚ)` and `α(γ) = −2`. Then `ψ ∈ C`, `ψ([S¹]) = 1` and `ψ([S¹] + [γ]) = −1`. A connected surface transverse to `ξ` crosses every closed orbit with the same sign. A surface dual to `nψ` would meet the two orbits with intersection numbers `n` and `−n`. So no fibre of any multiple of `ψ` is isotopic to a surface transverse to `ξ`.

The step holds only for a well-chosen flow. One repair is to require it: `ξ` positive on the closed orbits (homology directions) of every class of `C`, with the source that provides such a flow, for example Fried's theorem for the suspension flow of a pseudo-Anosov representative. The other is to follow Thurston's own proof of Theorem 5. Either way, the example above would make a good negative-control Check.

## R02 (P2) — Two supplier sections are cited for cases outside their hypotheses

As written, Tischler's theorem with boundary and Agol's Theorem 6.2 each rest on an input nobody states.

- In §3.3 (lines 562–563), the route to Tischler's theorem for a compact `N` with boundary takes smooth maps `gᵢ : N → S¹` from "AlgebraicTopology §8.13". That section represents degree-one classes only on "a compact boundaryless smooth … manifold". The boundary case is the one §§3.3–3.4 and Layer 5 use, for toral boundary. Would you state it as this roadmap's own step, as §2.1 already does for flows ("with the boundary-tangent case proved here"), say by a collar or by doubling? Alternatively, represent the integral basis directly by closed forms with integral periods.
- In §6.2 (lines 925–927), "the finite cover with RFRS fundamental group is taut (SuturedManifoldsAndTautFoliations §7.2)" is applied to a compression body. But §7.2 is stated for `M` "compact orientable with empty or toral boundary", and it concerns preimages of taut surfaces. Friedl–Kitayama, Proposition 3.3(1) (arXiv v3, p. 8) states that a finite cover of a taut sutured manifold is taut. Would you state it in §6.2 with that locator, adding a sentence that it belongs to SuturedManifoldsAndTautFoliations Layer 7, and cite it in place of §7.2?

## R03 (P2) — §2.1 restates two results that SurfaceBundlesAndMappingClassGroupsOfSpheres on main owns

As it stands, the identification of a bundle over the circle with a mapping torus, and the `π₁` sequence, would be planned and proved twice. §2.1 (lines 364–371) proves that `M` "is homeomorphic to the mapping torus of a monodromy `h : F → F`". It also proves that "the long exact sequence of the fibration gives `1 → π₁(F_0) → π₁(M) → π₁(S¹)`". SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 already proves that every bundle over the circle is isomorphic, over the circle, to the mapping torus of its monodromy (`exists_homeomorph_mappingTorus`). Its §5.4 proves the exact sequence of a bundle with path-connected fibre (`fundamentalGroup_fiberBundle_exact`). The README never cites that roadmap.

Repair: once the boundary form of Ehresmann's theorem (this roadmap's own) makes `p` a bundle, cite SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 and §5.4. Keep as this roadmap's own only the disconnected-fibre count (`im p_* = dℤ`) and the boundary and incompressibility statements. Add the roadmap to the Needs line and to the supplier contracts.

## R04 (P2) — `Suggested.lean` states Stallings' and Agol's theorems only for closed manifolds, but the boundary cases can be stated at the pins and are the ones the consumer uses

The acceptance test leaves out the case that VirtualPropertiesOfThreeManifoldGroups applies §5.4 to (the compact core `M̄`, with toral boundary, of a cusped manifold, in its §7.5). The module docstring (lines 21–26) says the cases with boundary have "no Lean form at the pins", because `H¹(M, ∂M)` and the Thurston norm are missing. Neither statement needs either one. The following elaborates against the file's own imports, with `sorry` as the only warning; Stallings' theorem with `𝓡∂ 3` and no boundary hypothesis elaborates too.

```lean
theorem agol_toral {M : Type} [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanHalfSpace 3) M] [IsManifold (𝓡∂ 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡∂ 3) M] (hM : IsSphereBoundsBall M)
    (hbdry : ∀ y ∈ (𝓡∂ 3).boundary M,
      Nonempty (connectedComponentIn ((𝓡∂ 3).boundary M) y ≃ₜ (Circle × Circle)))
    (x : M) (hinf : Infinite (FundamentalGroup M x))
    (hR : IsVirtuallyRFRS (FundamentalGroup M x)) : IsVirtuallyFibered M := by
  sorry
```

Repair: state the boundary forms of `fibersOverCircle_of_fg_ker`, `fibersOverCircle_of_realCharacter_mem_sigmaOne` and `isVirtuallyFibered_of_isVirtuallyRFRS` (toral boundary for the last). Then narrow the docstring to what really cannot be stated (the Thurston norm, fibred cones, the relative form of Agol's theorem).

## R05 (P2) — Three Dependencies paragraphs write this roadmap's own ids after another roadmap's name, so the repository's tools read them as that roadmap's sections

A section that loses its own Needs line would inherit false edges, and lose a true one, without any warning. In the tools' reading, a bare `§` continues the list of the roadmap named before it:

- Lines 347–348, "FreeGroupsAndLimitGroups §§4.5, 4.7, 4.10 for §1.4 and §1.7; AlgebraicTopology §5.8 for §1.9; RightAngledArtinGroupsAndSpecialCubeComplexes §1.2 for §1.8", read as FreeGroupsAndLimitGroups §1.4 (maximal roots) and §1.7 (CSA groups), AlgebraicTopology §1.9, and RightAngledArtinGroupsAndSpecialCubeComplexes §1.8.
- Line 506, "GeometrizationAndItsConsequences §4.1 for §2.4", reads as GeometrizationAndItsConsequences §2.4 (spherical space forms).
- Line 840, "SuturedManifoldsAndTautFoliations Layer 8 and §2.1", has its `§2.1` dropped or read as this roadmap's own §2.1.

Repair:

- "§§1.4 and 1.7 use FreeGroupsAndLimitGroups §§4.5, 4.7, 4.10; §1.9 uses AlgebraicTopology §5.8; §1.8 uses RightAngledArtinGroupsAndSpecialCubeComplexes §1.2"
- "§2.4 uses GeometrizationAndItsConsequences §4.1"
- "SuturedManifoldsAndTautFoliations Layer 8 and SuturedManifoldsAndTautFoliations §2.1"

## C01 — Friedl–Kitayama's notation does not suppress the closure

The Conventions (lines 112–113) attribute subordination to "Friedl–Kitayama, §2.2, whose notation suppresses the closure". In fact §2.2 defines it by `φ ∈ C̄`, with the bar printed (arXiv v3, p. 5). Drop the clause.

## C02 — Strebel's introduction does not mention the left action

Line 93 says "Strebel's introduction identifies `Σ¹(G)` with `Σ_{G'}(G)` using the left action". The introduction (p. x) states the identification without naming an action. Remark C1.9, with condition (C1.8), pp. 120–121, is where Strebel uses the left action and says that the invariant of Bieri–Neumann–Strebel is the antipodal image. Cite that instead.

## C03 — The first route bullet of §3.4 concludes in the other sign

Line 620 concludes "`[χ] ∈ Σ_{G'}(G)`" from §1.9, but the README states §1.9 in its own sign, so it gives `[χ] ∈ Σ¹(G)`. The conclusion `±χ ∈ Σ¹(G)` is unaffected. Write `Σ¹(G)`.

## C04 — Tischler's theorem has three different owners in three texts

§3.3 and Scope and ownership claim Tischler's theorem. GeometricTopologyPartII §11.1, which is earlier and which §3.2 consumes, proves the fibred face theorem "through Tischler's correspondence" without stating it. SuturedManifoldsAndTautFoliations (Scope) credits Tischler's theorem to GeometricTopologyPartII Layer 11, and RightAngledArtinGroupsAndSpecialCubeComplexes credits it to this roadmap. Since the earlier roadmap's route needs it, would you either move the first paragraph of §3.3 to GeometricTopologyPartII Layer 11 and cite it from here, or settle the owner and bring the other two texts into line?

## C05 — Two Needs lines omit an input their routes use

§2.1's route uses DifferentialGeometry Layer 3 (flows), and §3.4's first route bullet uses DeRhamCohomologyAndDuality §1.2 (primitives on the cover). Neither appears in its section's Needs line. Both roadmaps are on main, so adding them creates no cycle.

## C06 — GeometricTopology §8.1 gives asphericity, not torsion-freeness

§3.4 (lines 613–614) and §4.3 (lines 706–708) cite GeometricTopology §8.1 for the claim that `π₁(M)` is torsion-free. That section states only asphericity. Add the one-line deduction (a finite-dimensional `K(π, 1)` has torsion-free `π`).

## C07 — The description names two corrections of Agol's paper; the head makes three

The description says "Two statements in Agol's paper are corrected along the way". The head also adds `R(γ) ≠ ∅` to Theorem 6.1 (§6.2, with the Check on `(S³, ∅)`). Would read: "Three statements in Agol's paper are corrected … and Theorem 6.1 needs `R(γ) ≠ ∅`, since `(S³, ∅)` is taut with trivial fundamental group and carries no taut foliation."

## N01 — `Suggested.lean` lines 29 and 45 cite "TauCetiRoadmap PR #7239"

Name the roadmap alone.

## N02 — §§2.1, 2.5, 3.2 and 4.3 state their theorems without a source locator

Their only citations are supplier sections. A locator in a text or paper would let a reader check them.

## Questions for the author

- GeometricTopologyPartII §5.3 builds essential surfaces dual to actions of `π₁` on trees, and the action on `ℝ` through `φ` is one such action. Is §2.1's dual surface lemma its special case, in which case it would be cited rather than proved here? I did not check whether §5.3's surface is shown to represent the class `φ`.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions, sign of `Σ¹` | `BS(1,2) = ℤ[1/2] ⋊ ℤ`, `(x,m)·a = (x+2^m, m)` | `χ(u)=1`: `(1/2,0)` unreachable at heights ≥ 0; BNS: `G'` f.g. over `⟨u⟩` via `u⁻¹au = a^{1/2}` | `Σ¹ = {[−χ]} = −Σ_BNS` ✓ |
| §1.1 sphere | `SL₂(ℤ)`; `ℤ²` | ab `= ℤ/12`, `S = ∅`; rank of `m+n√2` is 2, of `m+2n` is 1 | ✓ |
| §1.2 free groups | `F₂`, path to `a⁻¹b^εa` | passes through `a⁻¹`, `χ < 0` | `Σ¹(F₂) = ∅` ✓ Strebel Ex. 3 |
| §1.3 openness (Lean) | `χ ∈ Σ¹`, `ψ` close on `S` | `χ(s) ≠ 0` for some `s ∈ S` forces `ψ ≠ 1`; matches A3.3 neighbourhood (A3.2) | ✓ |
| §1.4 A3.4 / HNN | BS, `t = u⁻¹`, `H = ⟨a⟩` | `t⁻¹Ht = ⟨a²⟩ ⊆ H`, union `ℤ[1/2]`; `t = u`: `u⁻¹au = a^{1/2} ∉ H`; BNS 4.4 with `t' = t⁻¹` gives `C = B` | ✓ |
| §1.4 Lean `realCharacter_mem_sigmaOne_iff` | `MulAut.conj g h = g h g⁻¹` | `conj(tⁿ)H = tⁿHt⁻ⁿ`, increasing since `H ⊆ tHt⁻¹` | matches A3.4 ✓ |
| §1.5 `fg_iff_forall_mem_sigmaOne` | `G` finite; `ℤ`, `N = 1`; `F₂`, `N = F₂'` | both sides true; true; false/`Σ¹ = ∅` | ✓ |
| §1.6 `sigmaOne_of_comm`, products | `A` finite; `ℤ²`; `F₂ × ℤ` | `∅ = ∅`; all; `Σ¹` = characters nonzero on `ℤ` (A2.7) | ✓ |
| §1.6 `mem_sigmaOne_iff_comp_subtype` | `K ≤ F₂` index 2 | rank `K = 3`, `b₁(H) = 4 > 3`; `χ ≠ 1 ⇒ χ|H ≠ 1` | B1.11 ✓ |
| §1.7 Brown | trefoil; BS; `ℤ² = ⟨a,b|aba⁻¹b⁻¹⟩` | `1,2,3,2,1,0` min once; `1,1,0,0,0` min ×3, `−χ`: min ×2; `(1,0)`: `1,1,0,0` min ×2 | B4.1 ✓ |
| §1.8 RAAG | two vertices no edge; complete | `∅` separates ⇒ `Σ¹ = ∅`; no separating set ⇒ `S` | B1.17 ✓ |
| §1.9 abelian cover | BS; `F₂` grid; route lemma | `π₁(X) = ℤ[1/2]`, heights `≥ r` give `2^r ℤ`; path values `> min(0, χ(y))` | Thm G / 5.1 ✓ |
| §2.1 fibres | `Σ₂ × S¹ → S¹ → (z²)` | two fibres, class `2·`primitive, `d = 2` | ✓; duplication → R03 |
| §2.2 product theorem | annulus winding 3; `B³`, `F = S²` | index 3, not iso; sphere excluded | ✓ |
| §2.3 Stallings one-sided | genus-2 handlebody; BS(1,2) | `Σ¹(F₂) = ∅`; asymmetric `Σ¹` excludes it | route = BNS p. 469 ✓ |
| §2.5 polycyclic | torus bundles | `b₁ = 1 + dim ker(A−1)`: unipotent 2, Anosov 1; `T²×I`: 2; twisted Klein `I`-bundle: 1 | ✓ |
| §3.1 cones | `Σ₂ × S¹`; `S¹ × D²` | `x = 2|b|`, `dim H¹ = 5`, kernel cone dim 4 non-convex; `φ, −φ` additive, closures meet at 0 | ✓ (FK (1), (3) fail) |
| §3.2 fibred cone theorem | `5₂`, trefoil | `Δ = 2t²−3t+2` not monic; `x = 1` | ✓ |
| §3.3 transversality step | `Σ₂ × S¹`, point-push `h`, `ψ = dθ + α`, `α(γ) = −2` | orbit values `1` and `−1` | false → R01 |
| §3.3 Tischler, boundary | `N` with `∂N ≠ ∅` | AlgebraicTopology §8.13 boundaryless only | gap → R02 |
| §3.4 Theorem E | `π₁ = ℤ ⊕ ℤ/2` | only `ℝP² × S¹`, non-orientable; `P × S¹`: `Σ¹` nonzero on `ℤ` | BNS Thm E p. 454 ✓ |
| §4.1 `exists_surjective_int` | `ℤ[1/3]`; finite `G ≠ 1` | `2^iℤ[1/3]` index `2^i`, `⋂ = 0`, `Hom(·,ℤ) = 0`; `G_r^{(1)} = G` | FG needed ✓ |
| §4.2 growth | transfer step; `ℤ²`; Sol | `g ↦ 1` in `H₁(K';ℚ)`, `↦ 0` in `H₁(K;ℚ)` ⇒ `b₁` grows; `b₁ = 2`; `vb₁ = 1` | (G.18), (G.19) ✓ |
| §4.3 | `S³`, `ℝP³` | virtually RFRS, `b₁ = 0` in every cover | ✓ |
| §5.2 descent | Lemma 4.1 ⇒ lift | image of `π₁(Q)` in `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁` | Agol p. 12 ✓ |
| §5.3/§5.4 Agol | `χ(M) = Σ(1 − gⱼ)`; `S³`, `ℝP³`; `UT(Σ₂)` | 0 iff toral, `B³` has 1; Agol Thm 1.1 fails without `π₁` infinite; `e ≠ 0` ⇒ no fibred class | ✓; boundary Lean → R04 |
| §6.1 many faces | affine `z↦2z`, `z↦z+1`; `Σ₂ × S¹` | non-discrete, loxodromic stabiliser; covers have 2 faces | Agol 7.2 false, AFW Rem (1) ✓ |
| §6.2 depth one | `(S³, ∅)`; compression body cover | taut, trivial `π₁`, no taut foliation; SMTF §7.2 toral only | ✓; R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | FreeGroupsAndLimitGroups §4.5 | main | yes | amalgams/HNN |
| §1.4 | FreeGroupsAndLimitGroups §4.7 | main | yes | Bass–Serre tree |
| §1.4 | FreeGroupsAndLimitGroups §4.10 | main | yes | induced splittings |
| §1.7 | FreeGroupsAndLimitGroups §4.5 | main | yes | |
| §1.8 | RightAngledArtinGroupsAndSpecialCubeComplexes §1.2 | #7239 head | yes | standard subgroups |
| §1.9 | AlgebraicTopology §5.8 | main | yes | covers for subgroups |
| §2.1 | GeometricTopology §7.4 | main | yes | closed fibres, irreducibility |
| §2.1 | GeometricTopology §8.1 | main | yes | |
| §2.1 | GeometricTopology §8.3 | main | yes | |
| §2.1 | GeometricTopology §11.2 | main | yes | smoothing |
| §2.2 | CharacteristicSubmanifoldsOfThreeManifolds §2.3 | #7202 head | yes | closed `F`, `n = 1` |
| §2.2 | SuturedManifoldsAndTautFoliations §2.1 | #7152 head | yes | |
| §2.3 | GraphsOfSpaces §5.1 | main | yes | |
| §2.3 | GraphsOfSpaces §6.2 | main | yes | |
| §2.4 | GeometrizationAndItsConsequences §4.1 | #7213 head | yes | covers irreducible |
| §3.1 | GeometricTopologyPartII §11.1 | #3784 head | yes | |
| §3.1 | SuturedManifoldsAndTautFoliations §7.2 | #7152 head | yes | toral case |
| §3.2 | GeometricTopologyPartII §11.1 | #3784 head | yes | fibred face theorem |
| §3.3 | AlgebraicTopology §8.10 | main | yes | |
| §3.3 | AlgebraicTopology §8.12 | main | yes | |
| §3.3 | AlgebraicTopology §8.13 | main | no | boundaryless only, R02 |
| §3.3 | DeRhamCohomologyAndDuality §1.2 | main | yes | |
| §3.4 | GeometricTopology §8.1 | main | partly | asphericity, C06 |
| §3.4 | GeometricTopology §11.2 | main | yes | |
| §4.1 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.1 | #7239 head | yes | |
| §4.2 | ResidualFinitenessAndSubgroupSeparability §6.2 | #7164 head | yes | (VRC) |
| §4.3 | GeometricTopology §8.1 | main | partly | C06 |
| §4.3 | GeometrizationAndItsConsequences §4.1 | #7213 head | yes | |
| §5.1 | SuturedManifoldsAndTautFoliations §8.1 | #7152 head | yes | |
| §5.1 | SuturedManifoldsAndTautFoliations §8.2 | #7152 head | yes | |
| §5.1 | SuturedManifoldsAndTautFoliations §8.3 | #7152 head | yes | |
| §5.2 | SuturedManifoldsAndTautFoliations §2.1 | #7152 head | yes | taut sutured ball |
| §5.2 | SuturedManifoldsAndTautFoliations §8.2 | #7152 head | yes | Tollefson lifting |
| §5.2 | SuturedManifoldsAndTautFoliations §8.3 | #7152 head | yes | Oertel |
| §5.2 | SuturedManifoldsAndTautFoliations §8.4 | #7152 head | yes | Agol 4.1–4.3, covers |
| §5.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.1 | #7239 head | yes | |
| §5.3 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | #7239 head | yes | |
| §5.4 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | #7239 head | yes | stand-ins exist |
| §6.1 | GeometricTopology §7.3 | main | yes | irreducible, atoroidal |
| §6.1 | GeometricTopology §7.3.1 | main | yes | cusp lattices |
| §6.1 | GeometricTopology §8.1 | main | yes | |
| §6.1 | GeometricTopologyPartII §11.1 | #3784 head | yes | norm criterion |
| §6.2 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | #7202 head | yes | extended here |
| §6.2 | SuturedManifoldsAndTautFoliations §2.3 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §2.4 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §4.4 | #7152 head | yes | spiralling |
| §6.2 | SuturedManifoldsAndTautFoliations §7.2 | #7152 head | no | compression body, R02 |
| §6.2 | SuturedManifoldsAndTautFoliations §8.3 | #7152 head | yes | |
| §6.2 | SuturedManifoldsAndTautFoliations §8.4 | #7152 head | yes | |
| §6.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.1 | #7239 head | yes | |
| §6.2 | RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 | #7239 head | yes | |
| §6.2 | FreeGroupsAndLimitGroups §4.11 | main | yes | Kurosh |

- Downstream use: Agol's theorem (§5.4, consumed by VirtualPropertiesOfThreeManifoldGroups §§3.2 and 7.5), 6 clauses: compact connected smooth `M` → Mathlib `ChartedSpace`/`IsManifold`/`CompactSpace`/`ConnectedSpace`; orientable → `TauCeti.Orientable`; irreducible → `TauCeti.IsSphereBoundsBall`; toral boundary → Mathlib `ModelWithCorners.boundary` (probe); `π₁` infinite and virtually RFRS → `FundamentalGroup`, `IsVirtuallyRFRS` (RightAngledArtinGroupsAndSpecialCubeComplexes §8.3); conclusion → `TauCeti.IsVirtuallyFibered`. The Lean states only the closed case (R04).
- Downstream use: the Bieri–Neumann–Strebel theorem (§1.5), 4 clauses: `G` f.g. → `Group.FG`; `N ⊇ [G,G]` → `commutator`; `Σ¹` → `sigmaOne` (§1.2); vanishing characters → `MonoidHom` condition; stated as `fg_iff_forall_mem_sigmaOne`.
- Downstream use: Theorem E (§3.4), 3 clauses: `M` as above → same carriers; `Σ(M)` → §3.3 (no Lean carrier for nowhere-vanishing closed forms at the pins, as the docstring says); `Σ¹` → `sigmaOne`; symmetry stated as `inv_mem_sigmaOne_fundamentalGroup`.
- Source locators checked against the text (about 55): BNS (Theorems A–G, Proposition 4.4, §5 Construction, Lemma 5.2, Theorem 5.1, proof of Theorem E pp. 468–469, Corollary F, p. 456); Strebel (A1.1–A1.2, A2.1–A2.7, A2.1a Examples 1–3, A3.1, A3.3, A3.4, A4.1, A4.3, B1.1, B1.3, B1.8, B1.11, B1.17–B1.18, B2.5, B4.1, C1.9); Agol (Theorems 1.1, 5.1 with proof, 6.1, 6.2 and Remark, 7.2, Lemmas 4.1, 4.3, Corollary 4.2); Friedl–Kitayama (§§2.1, 2.2, Lemma 2.1, Proposition 3.3, Theorems 1.1, 5.1, §5.1, Lemma 5.4); Aschenbrenner–Friedl–Wilton ((G.18)–(G.20), Propositions 8.11, 8.12, 8.14, Remark (1) after 8.15); Kielak Theorem 5.33; Dunfield Theorem 1.6.
- Library declarations opened at the pin: `SimpleGraph.mulCayley` (Mathlib/Combinatorics/SimpleGraph/Cayley.lean, edges `x ~ x*g`); `Subgroup.fg_of_index_ne_zero` (Mathlib/GroupTheory/Schreier.lean); `TauCeti.IsSphereBoundsBall`, `TauCeti.FibersOverCircle`, `TauCeti.IsVirtuallyFibered`, `TauCeti.Orientable` (printed); all ten Tau Ceti contract names, in the files the contracts give.
- Cross-roadmap citations resolved: the 52 Needs citations above, against main and the heads of #7239, #7152, #3784, #7202, #7213, #7164; consumers VirtualPropertiesOfThreeManifoldGroups and TamenessAndTheCoveringTheorem cite §§2.1–2.3, 5.3–5.4, 6.1, all present.
- Automatic checks rerun: dependency check against the candidate order gives `depcheck: 47 roadmaps, 157 edges, 0 problem(s)` (no UPWARD or CYCLE line); the section checker gives 0 cycles (its 30 unresolved names are the open-pull-request suppliers, absent from this tree).
- Elaboration: a copy of `Suggested.lean` elaborates with 13 `sorry` warnings only; `#check @` on all 20 declarations shows each keeps its binders (the `TauCeti.Orientable` instance is present) and matches the README's generality; `simp`, `rfl` and `infer_instance` close none of the 13 theorems; the boundary-case probe of R04 elaborates.
- Wording: an 8-word overlap sweep against the BNS, Brown, Strebel, Agol, Friedl–Kitayama, Aschenbrenner–Friedl–Wilton, Kielak and Dunfield texts finds only titles and forced phrases.

Overlap check: read SuturedManifoldsAndTautFoliations, VirtualPropertiesOfThreeManifoldGroups, GeometrizationAndItsConsequences, TamenessAndTheCoveringTheorem, SeifertFiberedSpaces (open), GeometricTopology, GraphManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres (main). Thurston norm and fibred face theorem: GeometricTopologyPartII §11.1 (cited). Agol's lemmas, guts: SuturedManifoldsAndTautFoliations Layer 8 (cited). RFRS: RightAngledArtinGroupsAndSpecialCubeComplexes (copied, cited). Stallings' theorem, product theorem: this roadmap (TamenessAndTheCoveringTheorem cites it). Bundles over the circle as mapping tori and the `π₁` sequence: SurfaceBundlesAndMappingClassGroupsOfSpheres §§5.3–5.4 (restated here, R03). Tischler's theorem: this roadmap, with conflicting attributions elsewhere (C04). Horizontal surfaces: GraphManifolds §2.8 (used only in Checks). No `Suggested.lean` name collides with a declaration of another roadmap (the copied definitions sit in this roadmap's namespace).

Source independence: 8-word sweep over 8 source texts and 12 passages compared by hand (§1.4 vs Strebel A3.4, §1.7 vs B4.1, §1.9 vs BNS §5, §2.3 route vs BNS p. 469, §3.1 vs FK §2.1, §5.1 vs Agol's proof of 5.1, §5.2, §6.1, §6.2 vs Agol pp. 12–13, Conventions vs BNS p. 456, Lean docstrings), none shared beyond titles and forced phrases; largest share BNS87, about 19 of 75 locators (Strebel about 18); contents compared with BNS (§§1–9) and Strebel (A1–A4, B1–B4): independent. §§1.1–1.5 run parallel to Strebel A1–A4, in the order their Needs lines force.

Research link: Agol's criterion (Agol 2008, Theorem 5.1) is the fibering half of the virtual Haken theorem (Agol 2013, Theorem 9.2), which VirtualPropertiesOfThreeManifoldGroups assembles from §5.4; §3.4 is Bieri–Neumann–Strebel 1987, Theorem E and Corollary F; rests on the README's overview and Downstream consumers and on AFW (G.20), read.

Scope: mainstream mathematics — Bieri–Neumann–Strebel, Invent. Math. 90 (1987) (GDZ scan); Brown, Invent. Math. 90 (1987) (GDZ); Agol, J. Topol. 1 (2008) and Friedl–Kitayama, Enseign. Math. 60 (2014) (Crossref); Thurston, Mem. AMS 59 (1986) (unread). No cited work is the pull request author's.

## Not verifiable

- Thurston, *A norm for the homology of 3-manifolds* (Mem. AMS 1986): the AMS DOI is refused (403).
- Tischler (Topology 9, 1970), Long–Reid (Topology 47, 2008), Fried (Topology 21, 1982), Tollefson–Wang (Topology 35, 1996): all paywalled (Elsevier), uncertified.
- Hempel, *3-Manifolds*, Theorem 10.2, and Stallings 1962 (Prentice-Hall): books with no open copy.
- Brown 1987 (fetched from GDZ, OCR'd): read only for its title and venue; the README cites it for §1.7, which Strebel B4.1 confirms.

Automatic checks set aside as false positives:

- The TeX-syntax scanner's 15 hits all lie inside code spans that wrap across a line break, which is valid Markdown; the scanner reads line by line.
- The rule that a roadmap stands in the merge order after every supplier it cites, which keeps a consumer from merging before what it uses, reported this roadmap as absent from the order. A new roadmap is placed in the order at intake, right after its last supplier. The candidate order already lists it there, and no citation in the README points upward or closes a cycle.
- The citation resolver reports `IsRFRS.exists_surjective_int` as found nowhere, but `Suggested.lean` declares it.
- The signature extract flags four declarations as having dropped an `Orientable` binder (it is present as `TauCeti.Orientable`), and lists a declaration `in` read from docstring text.

## Source issues

- **Error** in AGOL08 at Theorem 1.1, arXiv v2 p. 2: the source says compact irreducible orientable `M` with `χ(M) = 0` and `π₁` in a right-angled Artin or Coxeter group virtually fibres; it should assume `π₁(M)` infinite (`S³` and `ℝP³` fail); affects a stated result.
- **Error** in AGOL08 at Theorem 6.1, arXiv v2 p. 13: the source says every connected taut sutured manifold with RFRS `π₁` has a cover with a depth-one taut foliation; it should assume `R(γ) ≠ ∅` (`(S³, ∅)` fails, by Novikov); affects a stated result.
- **Error** in AGOL08 at Theorem 7.2, arXiv v2 p. 14: the source says virtually RFRS, not virtually abelian `π₁` gives covers with arbitrarily many fibred faces; it should add a hypothesis such as finite-volume hyperbolic interior (`Σ₂ × S¹` has two faces in every cover); affects a stated result; noted in print at AFW, Remark (1) after Proposition 8.15.
- **Error** in FK14 at §2.1, property (1), arXiv v3 p. 5: the source says every Thurston cone is closed under addition; it should exclude kernel cones of dimension at least two (`φ + (−φ) = 0` on `Σ₂ × S¹`); affects a stated result.
- **Error** in FK14 at §2.1, property (3), arXiv v3 p. 5: the source says additivity of `x` on `φ, ψ` puts them in one closed Thurston cone; it should require `x(φ + ψ) > 0` (`φ, −φ` on `S¹ × D²`); affects a stated result.
- **Misprint** in FK14 at §2.1, arXiv v3 p. 4: the source says kernel cones are maximal connected subsets of `H¹(N; ℚ) ∖ {0}`; it should say real cohomology, or rational points of such subsets of `H¹(N; ℝ)`; affects nothing.

## For the human reviewers

- none
