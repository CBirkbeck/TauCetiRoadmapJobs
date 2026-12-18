# Review of ResidualFinitenessAndSubgroupSeparability (pull request #7164 at ecd9cca)
**Verdict:** needs changes

**Summary.** Changes are needed for four findings, all with one-line repairs.
- Mathematics: the "Moreover" clause of Hempel's criterion (§9.2) is false as stated. The proof gives only one inclusion of topologies.
- Mathematics: the second Check of §5.2 says the virtual-fibre conclusion still holds for an infinitely generated fibre of `F₂`. It does not.
- Mathematics: the §2 example names the wrong quotient.
- Lean: three headline statements of the summary can be stated at the pins but are missing from `Suggested.lean`: Hempel's criterion, virtual freeness of finite graphs of finite groups, and the completion criterion of §1.6.

There are also six small corrections and four format notes, none blocking. Nothing is left for a human to decide.

## R01 (P1) — The "Moreover" clause of §9.2 claims an equality of topologies that fails: (H1)–(H3) only make each `N ∈ 𝒩_v` open in the topology `G` induces on `A_v`.

**Why it matters.** An implementer is asked to prove a false clause. The §9.2 proof bullet "For the induced topology" proves only the true inclusion.

**How I know.** The text (§9.2, lines 811–812) says that `G` "induces on each `A_v` the topology with the `N ∈ 𝒩_v` as a basis at `1`". Take the graph with one vertex and no edges, `A_v = ℤ`, and `𝒩_v = {2ᵏℤ : k ≥ 0}`:
- (H1) holds, since the family is closed under intersection and meets in `0`.
- (H2) is vacuous.
- (H3) holds with `M = N`.
- Then `G = ℤ` (the one-vertex Check of FreeGroupsAndLimitGroups §4.2), and it induces the full profinite topology on `A_v`.
- In that topology `3ℤ` is open. It contains no `2ᵏℤ`, so it is not open in the 2-adic topology of `𝒩_v`.

Adding a loop with trivial edge group gives the same failure: `G = ℤ ∗ ℤ`, and the vertex factor is a retract.

**Repair.** Replace the clause with: "Moreover, every `N ∈ 𝒩_v` contains `K ∩ A_v` for some finite-index normal `K ⊴ G`, so the topology `G` induces on `A_v` is at least as fine as the one with `𝒩_v` as a basis at `1`." The next sentence, the case where `𝒩_v` is all finite-index normal subgroups, stays true as written.

## R02 (P2) — The second Check of §5.2 says the conclusion still holds for the infinitely generated kernel `N` of `F₂ → ℤ`. It fails there.

**Why it matters.** A reader is told that finite generation of `N` is only a device of the proof. In fact it is needed for the statement.

**How I know.** `N` is free on `b_k = aᵏ b a⁻ᵏ`, `k ∈ ℤ`. Let `K` be the kernel of `ψ: N → ℤ/2` with `ψ(b₀) = 1` and `ψ(b_k) = 0` for `k ≠ 0`; it has index 2 in `N`. Suppose a finite-index `L ≤ F₂` contains `K` but not `b₀`:
- Then `L ∩ N = K`, since `[N : K] = 2`.
- Some `aⁿ` with `n ≥ 1` lies in `L`, and it normalizes `L ∩ N = K`.
- But conjugation by `aⁿ` sends `b_k` to `b_{k+n}`. So `aⁿKa⁻ⁿ` is the kernel of the map sending `b_n` to `1`, and `b_n ∈ K ∖ aⁿKa⁻ⁿ`. Contradiction.

So `b₀` lies in the closure of `K`, and `K` is not separable in `F₂`. LERF of `F₂` does not apply, because `K` is not finitely generated.

**Repair.** Replace "The conclusion still holds for this `N`, since `F₂` is LERF, but the lemma's proof does not apply" (lines 600–601) with the counterexample above. It then becomes a negative-control Check showing that finite generation of `N` is needed.

## R03 (P2) — Three headline statements of the summary can be stated at the pins but are absent from `Suggested.lean`.

**Why it matters.** The acceptance test does not test three headlines. The module docstring names no statement as not statable. The most important of the three is Hempel's criterion, which GeometrizationAndItsConsequences is meant to consume.

**What is absent.** The summary lists these as headlines (lines 20–21 and 36–42):
- the completion criterion of §1.6;
- virtual freeness of `π₁` of a finite graph of finite groups (§9.1);
- Hempel's criterion (§9.2).

**How I know.** The following statements elaborate at the pins (Mathlib plus `TauCeti.GroupTheory.GraphOfGroups.Presentation` and `TauCeti.Combinatorics.Graph.Serre.SpanningTree`; `sorry` is the only warning):

```lean
example {Γ : SerreGraph} [Finite Γ.V] [Finite Γ.E] (hΓ : Γ.Connected) (𝔸 : GraphOfGroups Γ)
    [∀ v, Finite (𝔸.vertexGroup v)] (T : Γ.SpanningTree) :
    ∃ K : Subgroup (π₁Tree 𝔸 T.darts), K.FiniteIndex ∧ IsFreeGroup K := sorry
example {Γ : SerreGraph} [Finite Γ.V] [Finite Γ.E] (hΓ : Γ.Connected) (𝔸 : GraphOfGroups Γ)
    (T : Γ.SpanningTree) (𝒩 : ∀ v, Set (Subgroup (𝔸.vertexGroup v)))
    (hfi : ∀ v, ∀ N ∈ 𝒩 v, N.Normal ∧ N.FiniteIndex)
    (hinf : ∀ v, ∀ N ∈ 𝒩 v, ∀ M ∈ 𝒩 v, N ⊓ M ∈ 𝒩 v) (hbot : ∀ v, ⨅ N ∈ 𝒩 v, N = ⊥)
    (hH2 : ∀ e a, a ∉ (𝔸.ω e).range → ∃ N ∈ 𝒩 (Γ.tgt e), a ∉ (𝔸.ω e).range ⊔ N)
    (hH3 : ∀ N : ∀ v, Subgroup (𝔸.vertexGroup v), (∀ v, N v ∈ 𝒩 v) →
      ∃ M : ∀ v, Subgroup (𝔸.vertexGroup v), (∀ v, M v ∈ 𝒩 v ∧ M v ≤ N v) ∧
        ∀ e, (M (Γ.tgt e)).comap (𝔸.ω e) = (M (Γ.src e)).comap (𝔸.α e)) :
    Group.ResiduallyFinite (π₁Tree 𝔸 T.darts) := sorry
example {G : Type u} [Group G] (H : Subgroup G) : InducesFullProfiniteTopology H ↔
    Function.Injective (ProfiniteGrp.profiniteCompletion.map (GrpCat.ofHom H.subtype)) := sorry
```

**Repair.** State these three, with the separability of vertex groups (through `π₁Tree.of`) added to Hempel's criterion. Alternatively, say in the docstring why any of them is left out.

## R04 (P2) — The example of Layer 2 gives the wrong quotient: `(2ℤ × ℤ)/(2ℤ × 0)` is `ℤ`, not `ℤ/2 × ℤ`.

**Why it matters.** It is a false computation in an example. The conclusion is unaffected, since `ℤ` is also RF.

**How I know.** The map `(2a, b) ↦ b` is onto `ℤ` with kernel `2ℤ × 0`. The group `ℤ/2 × ℤ` is `ℤ²/(2ℤ × 0)`, the quotient of the whole group.

**Repair.** Change "RF quotient `ℤ/2 × ℤ`" (line 343) to "RF quotient `ℤ`".

## C01 — Ownership and consumers are given to roadmaps that exist nowhere.

Several roadmaps are named as owners or consumers but are not on main, among the open roadmap pull requests, or on the board:
- RightAngledArtinGroupsAndSpecialCubeComplexes
- CubicalHierarchiesAndCombination
- CubulatedHyperbolicGroupsAreVirtuallySpecial
- RelativelyHyperbolicGroupsAndDehnFilling
- GeometrizationAndItsConsequences
- VirtualPropertiesOfThreeManifoldGroups
- TamenessAndTheCoveringTheorem

They appear in Scope and ownership (lines 1423–1432), Downstream consumers (lines 1370–1382), the summary (lines 64–73), §3.3 (line 423) and §5.2 (line 589). Only SeifertFiberedSpaces exists, as an open pull request. A reader takes QCERF, RFRS, Hempel's theorem and the 3-manifold LERF assembly to be owned. Say that these are outside this roadmap and planned in roadmaps not yet written. The pull request description's list of consumers has the same issue.

## C02 — Five README definition names have no matching declaration in `Suggested.lean`.

Three names in the README differ from their Lean declarations:
- `Group.IsLERF` (lines 94 and 234)
- `Group.IsPolycyclic` (line 443)
- `Group.IsVirtuallyPolycyclic` (line 446)

`Suggested.lean` declares them as `TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability.IsLERF`, `IsPolycyclic` and `IsVirtuallyPolycyclic`. Two more names are not declared at all: `Group.hirschLength` (line 475) and `Group.IsVirtuallyFree` (line 701). A reader searching for the README names finds nothing. Use the Lean names, or write the two undeclared ones in prose as proposed names.

## C03 — §7.1 gives Wilton, Corollary 3.4 as the locator for both sentences, but that corollary states only the free-factor part.

Wilton's Corollary 3.4 says that `H` is a free factor of some finite-index `F'`. The clause that `F'` can avoid a given finite `S ⊆ F ∖ H` (lines 674–675) is not in it. The route of §7.1 proves that clause. Attach the locator to the first sentence and mark the avoidance clause as proved here.

## C04 — §9.2 calls its conclusion "the efficiency of WZ Definition 1.7", but that definition also has edge-group clauses.

WZ Definition 1.7 also requires that `G` induce the full profinite topology on edge groups and that edge groups be closed. §9.2 states only residual finiteness and the vertex-group clauses (lines 813–814). Say "which gives the vertex-group clauses of the efficiency of WZ Definition 1.7".

## C05 — The second Check of §7.2 reverses the containment.

It argues that "a free group containing `ℤ²` with finite index would be abelian of rank 2" (lines 712–713). Virtual freeness asks for a free subgroup of finite index in `ℤ²`. Such a subgroup is free abelian of rank 2, which is not free. Write it that way.

## C06 — Two sentences of the pull request description do not match the README.

- "finitely generated subgroups of `GL_n(R)`, `R` commutative, are RF (Malcev), and virtually torsion-free in characteristic 0" reads as if Selberg's lemma held over commutative rings of characteristic 0. It fails over such rings in general, for example over `ℚ × 𝔽_p(t)`, through the second factor and the characteristic-`p` Check of §3.3. The README states it over a field (§3.3). Say "and, over a field of characteristic 0, virtually torsion-free".
- "wall-convex subgroups" should read "subgroups with a cocompact wall-convex invariant set", as in §11.3.

## N01 — The README cites pull-request numbers and uses a process word.

The README cites "TauCetiRoadmap PR #6414" and "PR #6806" (lines 1417, 1441, 1444) and calls RightAngledArtinGroups "the Office Hours roadmap". Cite roadmaps by name only.

## N02 — Many targets carry no source locator.

These targets have no locator: Layer 4 (Hirsch; Malcev's LERF theorem), §5.1, Layer 11 (Haglund 2008 is "not consulted"), §§12.1–12.4 and §12.6. Segal, the declared standard reference for Layer 4, is "not consulted". Where a source states the result, a theorem or section number would let a reader check it.

## N03 — §2.3 quotes MMP §5.1 verbatim.

Lines 334–335 put 11 words of MMP §5.1 in quotation marks. Describing the step in the roadmap's own words is preferred.

## N04 — The README names a deprecated declaration.

The README names `IsSolvable` (lines 451, 462, 1467), which is deprecated at the pinned Mathlib. The current name is `Group.IsSolvable`, which the Lean file already uses.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 profinite topology | `ℤ`; finite group; `ℚ` | `ℤ`: every `nℤ` closed; finite: discrete; `ℚ`: only finite-index subgroup is `ℚ`, indiscrete | holds | none |
| 1.2 `isSeparable_iff_forall_exists_finiteIndex` | `⟨s⟩ ≤ D_∞`; `ℤ ≤ ℚ` | `r^k s` misses image of `⟨s⟩` in `D_2n`, `n ∤ k`; closure of `ℤ` in `ℚ` is `ℚ` | holds | none |
| 1.2 `isSeparable_iff_map_mk` | `N ≤ H ≤ K`, `K` finite index | `K ⊇ N` so `K/N` separates `gN`; quotient map continuous | holds | none |
| 1.3 `residuallyFinite_iff_isSeparable_bot` | `ℚ`; `BS(2,3)` | `ℚ`: `{0}` not closed; `BS(2,3)`: `a↦a²` onto, not injective, so not RF | holds | none |
| 1.3 `finite_setOf_index_eq` | `ℤ`, `n = 3`; `n = 0` | index 3: `{3ℤ}`; index 0 = infinite index, excluded by `n ≠ 0` | holds | none |
| 1.5 LERF, `IsLERF.subgroup` | `F₂×F₂`; `K ∩ A` | `F₂×F₂` RF not LERF; `a ∉ K ⇒ a ∉ K∩A` | holds | none |
| 1.6 `InducesFullProfiniteTopology` | `ℤ ≤ ℤ²`; `⟨a⟩ ≤ BS(1,2)` | retract: `G' = ρ⁻¹(H')`; `G'∩⟨a⟩ = ⟨a^d⟩`, `d` odd, never `≤ ⟨a²⟩` | holds | R03 (completion form absent) |
| 2.1 MMP Lemma 2.2 / 2.2 `isSeparable_iff_subgroupOf` | `G₀ = 2ℤ`, `C₀ = 4ℤ` | closed in `2ℤ` and in `ℤ`; `gK∩G₀` = finite union of `K∩G₀`-cosets | holds | none |
| Layer 2 Examples | `G₀ = 2ℤ×ℤ`, `H = ⟨(1,0)⟩` | `G₀/(2ℤ×0) ≅ ℤ`; README says `ℤ/2×ℤ` | false sentence | R04 |
| 3.2 `residuallyFinite_of_fg_GL` | zero ring; `BS(1,2) ≤ GL₂(ℤ[1/2])` | `GL` over `0` trivial; `t a t⁻¹ = [[1,2],[0,1]] = a²` | holds | none |
| 3.3 `exists_torsionFree_of_fg_GL` | `SL(2,ℤ)`; char `p` | `|SL(2,𝔽₃)| = 24`, `Γ(3)` torsion-free; char `p`: infinite elementary abelian `U` in every finite-index subgroup | holds; `CharZero` needed | none |
| 4.1 `IsPolycyclic`, `isPolycyclic_iff` | `n = 0`; `BS(1,2)`; `A₅` | `n=0` forces `⊥ = ⊤`; `ℤ[1/2]` not f.g.; `A₅` not solvable | holds | none |
| 4.3 `isPolycyclic_of_isNilpotent` | Heisenberg | `γ₁/γ₂ ≅ ℤ²`, `γ₂ ≅ ℤ`, `h = 3` | holds | none |
| 4.4 route | class-2 identity, `n = 2` | `(xy)² = x²y²[y,x]`, `[y,x] = y⁻¹x⁻¹yx`; `N(N−1)/2` multiple of `|[C,C]|` | holds | none |
| 4.5 `isLERF_of_isVirtuallyPolycyclic` | `BS(1,2)` control | `x = t⁻¹at`, `x² = a`, `x̄` odd order, so `x ∈` closure of `⟨a⟩` | holds | none |
| 5.1 finite-by-virtually-polycyclic | `C = C_E(F)` | `[E:C] ≤ |Aut F|`; `C₀∩F` abelian; `C₀/(C₀∩F) ↪ P̄` | holds | none |
| 5.2 `isSeparable_of_le_fiber` | `F₂⋊ℤ`, `N = F₂`; `N = ker(F₂→ℤ)` | f.g. `N`: separable; non-f.g.: `K = ker(b₀↦1)` has `b₀` in closure; README Check says it holds | Check false | R02 |
| 5.3 `residuallyFinite_of_metabelian` | lamplighter; `ℚ` | f.g. metabelian RF; `ℚ` not f.g., not RF | holds | none |
| 6.1 `IsVirtualRetract.isSeparable` | retract as equalizer | `H = {g : ρg = g}`, closed when topology `T2` | holds | none |
| 6.2 `HasLR`, `HasVRC` | Heisenberg | `[x^p, y^q] = z^{pq} ↦ 1` under retraction: no (VRC) | holds | none |
| 7.1 `exists_finiteIndex_freeFactor` | `⟨a²⟩`, `S={a}`; `⟨a, bab⁻¹⟩` | `F' = ⟨a²,b,aba⁻¹⟩`, index 2, rank `3 = 2·1+1`; `⟨a,bab⁻¹,b²⟩` index 2 | holds | C03 (locator) |
| 7.2 `isLERF_freeGroup` | `α` infinite | f.g. `H ≤ F(β)`, `β` finite, `F(β)` retract | holds | C05 (Check wording) |
| 8.2 `isLERF_coprod`, `residuallyFinite_coprod` | `ℤ/2∗ℤ/2`; `F₂×F₂` | `D_∞` virtually `ℤ`, LERF; product not LERF | holds | none |
| 9.1 | `ℤ/4 ∗_{ℤ/2} ℤ/6` | `n = 24`; free `ℤ/2`-actions on 24 points isomorphic | holds | R03 (absent) |
| 9.2 "Moreover" | one vertex, `ℤ`, `𝒩 = {2ᵏℤ}` | (H1)–(H3) hold; induced: `3ℤ` open; `𝒩`-topology: `3ℤ` not open | false | R01 |
| 9.2 RF, (H2) Check | double of `BS(1,2)` over `⟨a⟩` | (H1),(H3) hold, (H2) fails, `x x̄⁻¹` dies in every finite quotient | holds | R03 (absent) |
| 9.3 `residuallyFinite_pushoutI` | `ι` infinite, `A_{n_i}` over `ℤ/2` | each `A_n` simple must embed for `c` to survive; impossible in one finite group | holds; `Finite ι` needed | none |
| 9.4 `residuallyFinite_pushoutI_int` | quasi-potency | order of `h` in `P/mB₀` is `n·m/gcd(m,e)`; `m = ke` gives `kn`; Minasyan Cor. 8.5 | holds | none |
| 10.2 `isSeparable_iff_scott` | `H = ⟨a⟩ ≤ BS(1,2)`; unbased lift `f` | lift of `t⁻¹at` closes in every `X_K`; unbased `f(x̃)=y` still gives `H ≤ Stab y` excluding `g` | holds | none |
| 11.1 `IsWallConvex` | `ℤ/2×ℤ/2`; `E = ∅` | 11 convex sets: `∅`, 4 points, 4 adjacent pairs, `W`; `∅` convex iff a reflection exists | holds | none |
| 11.2 folding | dihedral `m = 3`, arc `k = 2` | `s_i s_j` has order 2, not dividing 3; `m = 2`: `k ∈ {1,2}` | holds | none |
| 11.3 `exists_finiteIndex_of_isWallConvex` | `D_∞`, `H = ⟨s₁⟩`, `E = {s₂,1,s₁,s₁s₂}` | `|H\E| = 2`; `K = ⟨s₁, s₂s₁s₂⟩`, index 2, `s₂ ∉ K` | holds | none |
| 12.1 | octagon; `PSL(2,ℤ)` | area `6π − 8·π/4 = 4π`, `g = 2`; `z↦z+1` parabolic | holds | none |
| 12.2 pentagon | areas, `χ` | `P`: `3π − 5π/2 = π/2`; `Q`: `4π − 3π = π`; `χ = 1 − 5/2 + 5/4 = −1/4` | holds | none |
| 12.3 wall separation | `D(R) = 2R+λ+2log(1/κ)` | needs `s > R+λ/2+log(1/κ)` and `s > λ/2+log(1/κ)`; both follow from `2s > D(R)` | holds | none |
| 12.5 `isLERF_*`, `hasLR_*` | `K₅`, `K'`, `g = 0,1,2` | `K₅` index 8, covolume `4π`; `K'`: `4 − 10 + 5 = −1`, `s₀s₁s₄ ↦ 0`; Klein: `x ↦ g^{ε(x)/m}` | holds | none |
| 12.6 `isLERF_of_fg_fuchsian` | `BS(1,2)` in affine `PSL(2,ℝ)`; `Γ(2)` | topology on `PSL` is the quotient one (instance checked), so discreteness is a real hypothesis; `Γ(2)/±1` free of rank 2 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main | yes | char 0 gives torsion-free; Check 4 is the char-`p` group |
| 7.1 | FreeGroupsAndLimitGroups §§2.7, 2.8, 2.11 | main | yes | `finiteIndex_iff_finite_and_isComplete_subgroupGraph` at pin |
| 7.2 | FreeGroupsAndLimitGroups §6.2 | main | yes | `m ≥ 1` free |
| 8.2 | FreeGroupsAndLimitGroups §§4.5, 4.7, 4.11 | main | yes | Kurosh vertex stabilizers |
| 9.1 | FreeGroupsAndLimitGroups §§4.2, 4.7, 4.8 | main | yes | `π₁`; Bass–Serre tree; structure theorem |
| 9.2 | FreeGroupsAndLimitGroups §4.3 | main | yes | reduced paths of positive length nontrivial, any graph of groups; covers the finite quotient |
| 9.3 | FreeGroupsAndLimitGroups §§4.5, 4.8, 4.11 | main | yes | one-edge cases; structure theorem; Kurosh |
| 12.1 | FuchsianOrbifolds §§2.1, 2.3, 2.4, 4.5; FreeGroupsAndLimitGroups §§6.0a, 6.0c, 6.1a | main | yes | Dirichlet presentation; `SurfaceModel` |
| 12.2 | FuchsianOrbifolds §§2.2–2.3 | main | yes | Poincaré theorem at pin |
| 12.3 | FuchsianOrbifoldsPartII §§0.1–0.3 | main | yes | §0.3: f.g. nonelementary, compact after cusps |
| 12.5 | FreeGroupsAndLimitGroups §§6.0a, 6.1a, 6.4; FuchsianOrbifolds §2.4 | main | yes | §6.4 gives orientability only for orientable covers; the route supplies the rest |
| 12.6 | FuchsianOrbifolds §§2.3, 2.4; FuchsianOrbifoldsPartII §§0.1, 0.3, 3.1 | main | yes | §3.1 double uniformized by `ℍ` |
| Scope | AdelicAlgebraicGroups §4.3; FreeGroupsAndLimitGroups §§5.3, 8.1 | main | yes | deferrals |
| Scope | PolyhedralAndCubicalComplexesDictionary §9.4 | open head | yes | special groups |

- Source locators checked against the text: 27 (Wilton Def. 1.1, Lemmas 1.2–1.4, Cors. 3.3, 3.4, 3.8, Thm. 3.5; MMP Lemma 2.2, Claim 2.3, Cor. 2.4, §5.1, Prop. 5.3; Minasyan §2.3, Lemmas 2.2–2.4, Remark 3.1, Lemma 3.2, Lemma 5.1, Cor. 5.3, Def. 8.1, Lemma 8.2, §8; AFW (A.17), (A.18), (A.20), (C.25); WZ Def. 1.7, proof of Thm. 3.7; AGM §5.5).
- Library declarations opened at the pins: 64 (about 40 in Mathlib by `#check`, about 24 in Tau Ceti by file, including `GraphOfGroups.π₁Tree`, `SerreGraph.SpanningTree`, `IsCoveringMap.card_fiber_eq_index`, `covolume_eq_index_mul_covolume`, `Subgroup.ofIndex`). There are no LERF, polycyclic, separability or virtual-retract declarations at either pin. Tau Ceti has finiteness of subgroups of index `n` only for triangle groups and `PSL(2,ℤ)`.
- Cross-roadmap citations resolved: 31 section ids across 6 roadmaps (table above). The dependency check reports `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. `#check` of all 48 declarations agrees with the README statements, and no binder is lost. One-tactic probes (`infer_instance`, `simp`, `simp_all`) close none of the five tried.
- Downstream use: closed and bordered surface groups are LERF with (LR) (SeifertFiberedSpaces §7.3). 5 clauses: surface group → Tau Ceti `TauCeti.SurfaceGroup.Orientable`; finitely generated → Mathlib `Subgroup.FG`; finite index → Mathlib `Subgroup.FiniteIndex`; virtual retract → §6.1 `IsVirtualRetract`; LERF → §1.5 `IsLERF`. Lean: `hasLR_orientable`, `isLERF_orientable`.
- Downstream use: Hempel's criterion (GeometrizationAndItsConsequences, planned). 7 clauses: graph of groups → Tau Ceti `TauCeti.GraphOfGroups`; finite connected graph → Tau Ceti `SerreGraph.Connected`; `π₁` → `GraphOfGroups.π₁Tree` with `SerreGraph.SpanningTree`; families → Mathlib `Subgroup.Normal`, `FiniteIndex`; (H2) → `GraphOfGroups.ω`; (H3) → `GraphOfGroups.α`, `ω` with `comap`; RF → Mathlib `Group.ResiduallyFinite`. Lean: absent (R03); the statement given in R03 elaborates.
- Downstream use: virtual-fibre separability (MMP §5.1). 6 clauses: `G₀` finite index → Mathlib; `N ⊴ G₀` f.g. → Mathlib `subgroupOf`, `Normal`, `FG`; quotient virtually polycyclic → §4.1 `IsVirtuallyPolycyclic`; `K` finite index in `N` → Mathlib; separable → §1.2. Lean: `isSeparable_of_le_fiber`.
- Overlap check: read SeifertFiberedSpaces, GromovHyperbolicGroups, PolyhedralAndCubicalComplexesDictionary, FreeGroupsAndLimitGroups, FuchsianOrbifolds, FinitenessAndDualityOfGroups and RightAngledArtinGroups. Nothing is shared: SeifertFiberedSpaces consumes this roadmap, PolyhedralAndCubicalComplexesDictionary owns special groups (deferred here), and RightAngledArtinGroups has no separability content. Ownership against open pull requests was checked through the repository-wide search.

Source independence: 32 passages compared with 6 sources. Shared wording: one marked 11-word quotation of MMP §5.1 in §2.3 (N03). Largest share is Minasyan, 16 of about 60 source mentions. Contents compared with Minasyan's 12 sections: independent (only §§2.3, 3, 5, 8 feed Layers 1, 6 and §9.4).

Research link: Scott's criterion and finite-index transfer are the separability inputs of Agol–Groves–Manning 2016 (§5.5) and Manning–Martínez-Pedroza 2010 (Cor. 2.4, §5.1). Layers 6 and 9 follow Minasyan 2021 and Wilton–Zalesskii 2010 (Thm. 3.7). Layers 7 and 8 are the results Wilton 2007 builds on. This rests on the README and the sources read.

Scope: mainstream mathematics — Wilton, Proc. LMS 95 (2007); Minasyan, IMRN 2021; Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Wilton–Zalesskii, Geom. Dedicata 147 (2010); Agol–Groves–Manning, Forum Math. Pi 4 (2016); Scott, J. LMS (2) 17 (1978). Venues verified by DOI through Crossref and arXiv metadata. kim-em is not an author of any.

## Not verifiable

- Scott 1978, Lemma 1.4 and the surface theorem: J. LMS, paywalled (DOI 10.1112/jlms/s2-17.3.555); only the Crossref record was read.
- Serre, *Trees*, II.2.6 Proposition 11; Wehrfritz, Theorem 4.3; Segal, Chapter 1: Springer and CUP books, no open copy looked for.
- Hempel 1987; Malcev 1940 and 1958; P. Hall 1959; Baumslag 1963; Baumslag–Tretkoff 1978; Haglund 2008; Brunner–Burns–Solitar 1984; M. Hall 1949; Burns 1971; Romanovskii 1969: cited as not consulted or through other sources, with no locator beyond the README's; not fetched.
- AFW item numbers in the published EMS edition: only the arXiv version was read.

## Source issues

- none

## For the human reviewers

- none
