# Review of SeifertFiberedSpaces (pull request #7165 at ecc9bd8)
**Verdict:** needs changes

**Summary.** Changes are needed: nine findings, one of them P1. The closed non-Haken case of the Seifert fibre space theorem and §5.4's JSJ bullet rest on a proof of geometrization credited to a roadmap that exists nowhere; three stated results are false or ill-defined as written (§§5.1, 2.2, 2.1); several targets re-plan statements that GeometricTopology and GraphManifolds on main already own; two route inputs have no supplier; `Suggested.lean` omits or weakens three statable headlines; and one route paraphrases Hatcher clause by clause. The README's two corrections of Calegari–Freedman–Walker (the Hantzsche–Wendt counterexample to their Theorem 4.17, and the divisible base class in §6.4) check out. There are seven small corrections and two format notes, and three source questions are left to the human reviewers.

## R01 (P1) — The closed non-Haken case of the Seifert fibre space theorem rests on a proof of geometrization that no roadmap owns

The headline of Layer 6 is not deliverable as planned. In `Suggested.lean`, `isSeifertFibered_of_normal_zpowers` covers every closed irreducible `M`, including the non-Haken ones. For those, §6.2 (README lines 1040–1046) applies `TauCeti.GeometrizationConjecture`, "proved by the GeometrizationViaRicciFlow roadmap". The *Needs:* line (1057) cites that roadmap, the Dependencies (1063) cite it, the supplier contracts have a section `From GeometrizationViaRicciFlow` (1305–1307), and §5.4's JSJ bullet (917–922) uses geometrization for the same purpose. No roadmap called GeometrizationViaRicciFlow exists on main, among the open roadmap pull requests, or among the board's packages. The proof has no owner elsewhere either. GeometricTopology §8.6 states `TauCeti.GeometrizationConjecture` and nothing more, and its scope hands the proof to RicciFlow ("Proofs of the end theorems owned elsewhere", line 10770). RicciFlow says that "geometrization … are not part of this roadmap" (its line 1668). Poincare3D owns only the Poincaré conjecture. At the pin, `TauCeti.GeometrizationConjecture` is a `Prop` with a body (`LowDimTopology/Geometrization.lean`), not a theorem.

Smallest repair: state the closed non-Haken case of §6.2, and the hyperbolicity of the non-Seifert pieces in §5.4's JSJ bullet, under the hypothesis `TauCeti.GeometrizationConjecture`. In the Lean file, add `(hgeom : TauCeti.GeometrizationConjecture.{u})` to `isSeifertFibered_of_normal_zpowers`, or split off the Haken case as an unconditional statement. Replace the supplier section and the consumer line (1160) with a sentence in the scope saying that the proof of geometrization lies outside this roadmap and that no roadmap in the repository owns it yet. The alternative is to route the non-Haken case through the convergence group theorem, but that needs a named owner, and the scope (1196–1197) says no roadmap supplies one.

## R02 (P2) — Several targets re-plan statements that GeometricTopology and GraphManifolds on main already own

As planned, each of these objects has two owners, and this roadmap claims to supply its own supplier.

- **§4.2.** It proves the six-geometry comparison, its converse (Scott 5.3(i)), uniqueness of the geometry, and a table of `π₁` properties. GeometricTopology §8.6 on main already asks for all four: "Prove that a closed `3`-manifold has at most one of the eight geometries", the converse for the six geometries, the comparison by Euler number and `χ°` (lines 8845, 8915), and the bullet that `π₁` determines the geometry (8920). The README's table at lines 679–688 is that bullet.
- **§4.4 and the last paragraph of §2.4 (496–498).** They prove the uniqueness of fibrations of closed orientable spaces over `S²` with three cone points. That is part of GeometricTopology §8.4's uniqueness bullet (line 8633), which covers every compact orientable Seifert space outside Hatcher's Theorem 2.3.
- **Downstream consumers (1161–1164).** This roadmap says it supplies GeometricTopology §§8.4 and 8.6, while GeometricTopology is one of its suppliers.
- **§2.2 (377–380).** It proves that the regular fibre generates a normal cyclic subgroup, central for orientable base and total space, and infinite unless `M` is covered by `S³`. For oriented `M` this is GraphManifolds §2.7 (its line 392: "the fibre generates a normal cyclic subgroup, central when the base is orientable, infinite unless `M` is closed with finite `π₁`"). §2.2 cites GraphManifolds §2.7 only for the presentation.

A roadmap on main comes before an open one, so this roadmap cites them and does not re-plan. Smallest repair:
- §4.2 cites GeometricTopology §8.6 for the comparison, the converse, the uniqueness and the `π₁` criterion, and keeps as targets only what §8.6 does not state.
- §§2.4 and 4.4 cite GeometricTopology §8.4's uniqueness bullet for orientable spaces. They keep Scott's Theorem 3.8 for the nonorientable case and Theorem 3.9, which §8.4 does not state.
- §2.2 cites GraphManifolds §2.7 for the oriented case and keeps the nonorientable case and the identification of the quotient with `π₁ᵒʳᵇ(Q)`.
- The last consumer bullet is deleted.

## R03 (P2) — §5.1's kernel of fibre-preserving mapping classes is not generated by vertical twists: fibre reflections are missing

This statement feeds §5.3, and as written it is false for products. Lines 797–801 say that the kernel of the map from fibre-preserving mapping classes to orbifold mapping classes of `Q` "is generated by vertical twists". Take `M = S¹ × Σ₂` and `ρ(θ, x) = (θ̄, x)`. Then `ρ` is fibre-preserving and covers the identity of `Σ₂`, so its class lies in the kernel. It sends the fibre class `h` to `−h` in `H₁(M; ℤ)`. Every vertical twist acts on `H₁` by `x ↦ x + (x · c) h` and fixes `h`, and isotopic maps act alike on `H₁`, so `ρ` is not isotopic to any product of vertical twists. §5.1 places no orientation hypothesis on `M` or on the homeomorphisms.

Smallest repair: say "the kernel of the map to orbifold mapping classes and fibre-orientation signs", or restrict the sentence to classes that preserve the fibre orientation. §5.3 already does the latter.

## R04 (P2) — §2.2's description of the universal cover is false when `∂M ≠ ∅`

§2.2 applies to every compact Seifert fibred `M` of §2.1, boundary allowed. Lines 375–377 say that the universal cover of `M` is `S³`, `ℝ³` or `S² × ℝ`, fibred over `X` with `Q = X/Γ`. For `M = S¹ × D²` the universal cover is `ℝ × D²`, a manifold with boundary. For any bounded `Q`, §1.6 (268–269) presents `Q` as `C/Γ` with `C` a closed convex subset, not as `X/Γ`.

Smallest repair: state it for closed `M`. For `∂M ≠ ∅`, state it for the interior of `M`, or as "`ℝ × C`, fibred by lines over `C`".

## R05 (P2) — §2.1's definition of a fibre's multiplicity depends on the chart under the Conventions' notion of chart

The order function of the base orbifold is the first datum of Layer 2, and it is ill-defined as written. Lines 357–358 define the order of a fibre as "the `q` of any Seifert chart `V(p, q)` around it, which is independent of the chart". The Conventions use Tau Ceti's charts. `TauCeti.IsSeifertChart r p q e` (`LowDimTopology/SeifertFibration.lean`) asks only that the source of `e` be a saturated open set, not that the fibre map onto the core. A regular fibre near the core of a chart onto `V(1, 2)` lies in that chart's source with `q = 2`. It also lies in a small product chart onto `V(0, 1)`, with `q = 1`. Under the literal reading, every fibre near an exceptional one gets order `2`, and the cone points are no longer isolated.

Smallest repair: "the `q` of a Seifert chart `V(p, q)` that carries the fibre onto the core `{0} × S¹`". This matches GraphManifolds §2.2's "the multiplicity of the core is `q`".

## R06 (P2) — TeichmullerGeometry §5.2 is cited for the boundary extension of isomorphisms of orbifold groups, which it states only for surface groups

The Dehn–Nielsen–Baer theorem for cone orbifolds, proved in §2.4, carries Scott's Theorem 3.9 in the closed case, and its first step has no stated supplier. TeichmullerGeometry §5.2 on main states that an isomorphism of "cocompact surface groups" gives an equivariant boundary homeomorphism. The README uses it for cocompact Fuchsian groups with torsion, and with orientation-reversing elements when `Q` is nonorientable. It adds that §5.2's "argument uses only that the two actions are proper and cocompact, not that they are free" (lines 466–467). The Douady–Earle part is fine: §5.2 states naturality for every circle homeomorphism and for anticonformal maps.

Smallest repair: make the equivariant boundary extension for proper cocompact actions on `ℍ²` an explicit item of §2.4's Dehn–Nielsen–Baer target, proved here by §5.2's argument. Keep the citation of §5.2 for the Douady–Earle extension.

## R07 (P2) — §6.1's route uses the annulus and torus theorems for Haken manifolds, which no roadmap or library declaration provides

The Haken case of the Seifert fibre space theorem has an input nobody owns. Lines 1019–1021 isotope incompressible surfaces to vertical position "by the annulus and torus theorems for Haken manifolds". The *Needs:* line (1030–1031) cites nothing for them. No roadmap on main states them, and neither does GeometricTopologyPartII at its open head: §8.1 and §8.2 prove the JSJ theorems from Hatcher §1.2 without them. Waldhausen 1967 is paywalled, so I could not check whether his proof uses them.

Smallest repair: do one of the following.
- Cite an owner of these theorems.
- State them here as targets with locators.
- Rewrite the route so that each input is a cited section.

## R08 (P2) — `Suggested.lean` omits two statable headlines and states a third more weakly than its docstring says

These are the acceptance tests of headlines the Summary lists.

- **(a) LERF (§7.3).** The module docstring says that no carrier exists and that "residual finiteness is stated instead". A one-line predicate on native carriers suffices. ResidualFinitenessAndSubgroupSeparability's own `Suggested.lean` defines `IsLERF` the same way.
- **(b) Finite manifold covers (§1.7, Scott 2.5).** Every compact cone orbifold other than the teardrop and the spindles has an orbifold cover by a compact surface without cone points. This is statable on the file's own `ConeOrbifold` and `IsOrbifoldCover`, and the docstring does not name it.
- **(c) The fibre subgroup (§2.2).** The docstring of `exists_normal_zpowers_of_isAspherical` says the normal subgroup is "generated by a regular fibre", but the statement asserts only `∃ g`. The fibre form is statable: take `x` in a chart onto `V(p, 1)` and a loop `γ : Path x x` with `Set.range γ = {y | r x y}` that is injective on `[0, 1)`, and conclude that `[γ]` has infinite order and generates a normal subgroup.

All three elaborate at the pins with only `sorry` warnings. The witness for (a):

```lean
def IsLERF (G : Type*) [Group G] : Prop :=
  ∀ H : Subgroup G, H.FG → ∀ g ∉ H, ∃ K : Subgroup G, K.FiniteIndex ∧ H ≤ K ∧ g ∉ K

theorem isLERF_fundamentalGroup {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace 3) M] (hM : TauCeti.IsCompactConnectedThreeManifold M)
    (hS : TauCeti.IsSeifertFibered M) (x : M) : IsLERF (FundamentalGroup M x) := by
  sorry
```

Smallest repair: add (a) and (b), and either state (c) in the fibre form or delete the phrase "generated by a regular fibre" from its docstring.

## R09 (P2) — The bounded-case route of §3.1 follows Hatcher's proof of Proposition 2.2(a) clause by clause

Lines 533–541 take the same ten steps in the same order as Hatcher's proof (Hat line 1211–1226, printed p. 35), with words exchanged. They share runs of 9 consecutive words ("isotope Sᵢ through horizontal surfaces so that its n arcs"), 7 words ("view M as a circle bundle M₀"; "a common multiple of the multiplicities qᵢ") and 6 words ("the identity or a fixed reflection"). Suggested replacement:

> Route for the bounded case: remove fibred solid tori `M₁, …, M_k` around the exceptional fibres. What is left is a circle bundle `M₀` over a surface with nonempty boundary. Such a bundle is a product `S¹ × D²` with pairs of vertical annuli of `S¹ × ∂D²` glued, each gluing keeping or reversing the circle factor. So for any `n ≥ 1`, `n` horizontal discs over an `n`-point subset of `S¹` invariant under a fixed reflection match across every gluing, giving a horizontal `S₀ ⊂ M₀` that crosses each fibre `n` times. Take `n` divisible by every multiplicity `qᵢ`. In `Mᵢ`, `n/qᵢ` meridian discs cross each regular fibre `n` times. Slide them through horizontal surfaces until their arcs on `Mᵢ ∩ M₀` agree with those of `S₀`, and glue.

## C01 — Four declarations of `Suggested.lean` serve no headline

`OrbifoldSignature`, `OrbifoldSignature.eulerChar` and `OrbifoldSignature.IsBad` are used by no `sorry`'d statement. `eulerChar_two_three_seven` is §1.1's Check `χ°(S²(2, 3, 7)) = −1/42`, already proved by `simp; norm_num`. Two options: mark the computation as a sanity check of the signature formula and either drop `IsBad` or state the badness theorem through it; or move the computation to the README Check alone.

## C02 — Several named roadmaps exist nowhere

The following exist neither on main, nor among the open roadmap pull requests, nor on the board:
- PositivityOfUniversalPairings (lines 1149, 1199);
- VirtualPropertiesOfThreeManifoldGroups (1094, 1156);
- GeometrizationAndItsConsequences (1158);
- CharacteristicSubmanifoldsOfThreeManifolds (1188).

A reader cannot find what consumes the roadmap or who owns the `I`-bundle theorem and the markings. Say that these are planned roadmaps outside this one, without naming them as owners.

## C03 — §1.4 cites AlgebraicTopology 1.3–1.4 for the classification of covering spaces, which is AlgebraicTopology §5.8

Sections 1.3–1.4 there are van Kampen. The correspondence between pointed connected covers and subgroups is §5.8. The *Needs:* line at 236–237 should cite §5.8, so that the dependency points at the right section.

## C04 — The closed case of Lemma 4.12 in §3.1 needs an orientable `M`

§3.1 is stated for compact `M`, and the Conventions allow nonorientable total spaces. Its closed case ("exactly when `e(M) = 0`", 531–532) uses the Euler number of GraphManifolds, which is defined for oriented `M`. Hatcher's Proposition 2.2 and Calegari–Freedman–Walker's Lemma 4.12 both assume orientability. Add "for orientable `M`" to the closed case.

## C05 — §5.3's Check on `K̃` describes the image more loosely than §5.3 states it

The Check (892–893) says that the image "consists of the classes preserving the fibre slope up to sign". The classes of `T²` with that property form an infinite group `{±τⁿ}`. The statement of §5.3, with `q = 1` and trivial twist group, gives an image isomorphic to `P̃ = {±1}`. Say "the image is `{±1}`, of order 2".

## C06 — Agol's Theorem 9.1 is cited in §7.2 without a References entry

Line 1094 cites "Agol's Theorem 9.1". In arXiv:1204.2810 that theorem is the virtual Haken theorem for closed aspherical 3-manifolds, so the citation is right, but `## References` has no entry for it. Add one.

## C07 — The pull-request description names consumers that do not exist and omits five suppliers

"Its consumers are PositivityOfUniversalPairings, VirtualPropertiesOfThreeManifoldGroups, GeometrizationAndItsConsequences and GeometrizationViaRicciFlow" names four roadmaps that do not exist. It would read: "Its intended consumers are planned roadmaps not yet in the repository."

The supplier sentences omit AlgebraicTopology (§6.4 and van Kampen), Orbifolds (§§1.1–1.2), FreeGroupsAndLimitGroups (§§4.7, 4.9), GraphsOfSpaces (§6.2) and SurfaceBundlesAndMappingClassGroupsOfSpheres (§4.4). Add them.

The sentence "It supplies GeometricTopology §8.4's uniqueness … and §8.6's six-geometry comparison" should follow the repair of R02.

## N01 — Pull-request numbers and "open pull request" appear in the README

They appear at lines 824, 1201–1203, 1208–1211, 1258, 1292 and 1297, as in `### From DiffeomorphismGroupsOfThreeManifolds (open pull request #4019)`. Cite those roadmaps by name and section only.

## N02 — Some targets carry no source locator

§1.4 (the covering correspondence), §2.1 and §6.2 give a route but no locator. Add the source theorem or section where one states the result, or say that the statement is derived here from the cited sections.

## Questions for the author

- Scott's 1978 paper has a published correction (J. London Math. Soc. (2) 32 (1985), 217–220) that fills a gap in the surface-group argument. Does the "§3" locator of §7.3 (line 1129) rely on the corrected part, and should the correction be cited? The 1978 and 1985 texts are paywalled, so I could not check.
- Does Scott's Theorem 3.9 itself give isotopy when `∂M ≠ ∅`, as §2.4 (lines 424–426) attributes to it, or is that the README's addition from its bounded route? Scott 1983 could not be read legally.

## Verified sound

| statement | instances tried | values computed (README / computed) | result | change |
|---|---|---|---|---|
| 1.1 `χ°` Checks | `S²(2,3,7)`, `S²(2,3,6)`, `S²(2,3,5)`, `D²(2,2)` | −1/42, 0, 1/30, 0 / `2−85/42`, `2−2`, `2−59/30`, `1−1`: equal | holds | none |
| 1.2 multiplicativity, Lean `eulerChar_eq_mul_of_isOrbifoldCover` | `z ↦ zⁿ` onto `S²(n,n)`; `T² → S²(2,2,2,2)`; `z²` onto `S²(2)` | `2 = n·(2/n)`; `0 = 2·0`; at `∞` `1·2 ≠ 1`, rejected; Riemann–Hurwitz `Σ e(1−1/m̃)`: equal | holds | none |
| 1.3 additivity | arc in `D²(2,2)`; curve in `S²(2,2,2,2)` | `0 = 1/2+1/2−1`; `0 = 0+0` | holds | none |
| 1.4 covers ↔ subgroups (sample) | teardrop (`π₁ᵒʳᵇ` trivial); `(2,3,7) → PSL(2,7)` | local degree divides `mᵢ` as `cᵢ^{mᵢ}=1`; `2−6 = 168·(−1/42) = −4` | holds | C03, N02 |
| 1.5 bad list (sample), Lean `not_isOrbifoldCover_of_sphere` | `S²(p)`; `S²(2,3)`; non-Hausdorff `Z` | `d = 2p/(p+1) ∉ ℤ`; cyclic cover monodromy forces `p = d = q`; statement holds without separation | holds | none |
| 1.5 lists `χ° ≥ 0` | all signatures | `Σ1/m>1` gives `(2,2,n),(2,3,3),(2,3,4),(2,3,5)`; `P²(n)`: `1/n`; `χ°=0` list of seven: matches | holds | none |
| 1.7 manifold covers | `D²(2,3)`; `P²(2,2)` | `PSL(2,ℤ) → ℤ/6`, index 6, `χ = 6·(−1/6) = −1`; `pgg` translations index 4 | holds; statable, absent from Lean | R08 |
| 2.1 multiplicity (sample) | regular fibre near the core of a `V(1,2)` chart | `q = 2` in that chart, `q = 1` in a product chart | fails as worded | R05 |
| 2.2 universal cover (sample) | `S¹ × D²`; bounded `Q` | README `S³, ℝ³, S²×ℝ` / `ℝ × D²`; `Q = C/Γ` | fails for `∂M ≠ ∅` | R04 |
| 2.2 normal-subgroup claims | `T³`; `p2`, `pgg`; Nil with `e ≠ 0` | `⟨v⟩` normal in `p2`, `pgg`; `w g w⁻¹ = g t^{n}`, `n ≠ 0`, excludes translation `g` | holds | R02 (oriented case owned elsewhere) |
| 2.2, Lean `exists_normal_zpowers_of_isAspherical` | solid torus; compact contractible `M` | `π₁ = ℤ`, normal, infinite; contractible `M` has `∂ = S²`, not fibred | true; weaker than docstring | R08 |
| 2.4 Theorems 3.8, 3.9 and Hantzsche–Wendt | HW generators `α, β, γ`, `σ(x,y,z) = (y,z,x)` | `σασ⁻¹ = γ`, `σβσ⁻¹ = α`, `α²` = translation `e₁`, `γ²` = `e₃`, base `pgg` | holds | R06 for DNB input |
| 2.4/5.2 Euclidean bases | `ℤ² ⋊_A ℤ`, `A` of order 3, 4, 6 | normal `⟨w tᵏ⟩` forces `Aᵏ = I`, `w = 0`: inside centre `⟨tⁿ⟩`, characteristic | holds | none |
| 3.1 horizontal surfaces (sample) | `V(p,q)` meridian; `M₅` over `S²(2,3,6)`; nonorientable closed `M` | `1 = q·(1/q)`; `χ = n·0`, torus; `e(M)` undefined without orientation | holds with orientability | C04, R09 |
| 3.2 sufficiently large (sample) | `Σ(2,3,7)`; `M₅`; Poincaré sphere | small, large via horizontal torus, small: matches Hatcher p. 39 | holds | none |
| 3.3 `I`-bundles (sample) | `P² ×~ I`; `Mb ×~ I`; `w₁(N) = w₁(F)+w₁(ξ)` | `∂ₕ = S²`; vertical annulus wraps twice; orientable iff `w₁(ξ)=w₁(F)` | holds | none |
| 3.4 `K̃` | two fibrations in `S¹×I×I/φ` | boundary fibre slopes meet once: distance 1; matches Hatcher 2.3(b),(d),(e) | holds | none |
| 4.2 six geometries (sample), Lean six-geometry theorem | bad bases `S²(p,q)`; `Σ(2,3,7)` | `β₁q+β₂p ≡ 0 (pq)` forces `p = q`; `χ° = −1/42`, `e ≠ 0`: `SL₂~` | holds | R02 |
| 4.2 centralizer lemma | loxodromic `g`, free discrete subgroup of `ℝ × O(2)` | injects into `ℝ`, discrete: `ℤ`; normal `⟨h⟩` forces virtually `ℤ`, contradicts `H₃ = ℤ` | holds | none |
| 4.3 homology spheres | `Σ(2,3,5)`, `Σ(2,3,7)`; coprime triples with `χ° ≥ 0` | `|H₁| = (1/30)·30 = 1`, `(1/42)·42 = 1`; only `(2,3,5)` | holds | none |
| 5.1 kernel (sample) | `S¹ × Σ₂`, `(θ, x) ↦ (θ̄, x)` | covers identity; `h ↦ −h`; twists fix `h` | fails | R03 |
| 5.2 big centre | six orientable flat manifolds | excluded: `T³`, `M(−2,0;)`, HW; orders 3, 4, 6 kept | holds | none |
| 5.3 boundary action (sample) | pants × `S¹`; `(1,0,0)`; nonorientable base | twist lattice `Σn = 0`, `ℤ²`; `e` changes by 1; lift gives `2Σn = 0` | holds | C05 |
| 5.4 fibre slips | trefoil ∪ trefoil, `q = 1`; `τ_f^x = τ_{f'}^y` | `tᵢ = n_C`; fixed line of `f` forces `x = y = 0` | holds | R01 (JSJ bullet) |
| 5.5 gluing number (sample) | pants × `S¹`; `K̃` over `D²(2,2)`; slip `τⁿ` | `Φ = k²`, `gn = 0`; `H₁ = ℤ ⊕ ℤ/2`, `h ↦ −2`, `L = 2`; change `−2n` | holds | none |
| 5.5 objection to CFW | annulus with one order-2 cone point | `∂₂b = 2b₂`, then `2b₂ − f₂`: `r` from 1 to 2; nonorientable base `r = 0` | README right | source issues |
| 6.1 Haken case (sample) | figure-eight exterior; `T² × I` | trivial centre; normal `ℤ²`, existence only | Checks hold; input unowned | R07 |
| 6.2 general case (sample), Lean `isSeifertFibered_of_normal_zpowers` | `∂M ≠ ∅`; closed non-Haken | half lives half dies gives `b₁ > 0`, Haken; non-Haken needs geometrization | unowned input | R01 |
| 7.1 circle bundles | Heisenberg, `e = 1` | `e(M̃) = (d_b/d_f)·1 ≠ 0` for every cover | holds | none |
| 7.2 Betti numbers (sample), Lean `exists_finite_cover_surjective_int` | `Σ(2,3,7)`; base `S²`, `e = 0` | genus-3 cover `b₁ ≥ 6`; `S² × S¹`, `b₁ = 1`; Agol 9.1 closed aspherical | holds; empty or disconnected `N` gives no shortcut | C06 |
| 7.3 RF and LERF (sample), Lean RF | class in `H²(π₁F; ℤ/k) = ℤ/k`; retraction `G' → Λ → H̄ ≅ H` | killed by degree-`k` cover; composite fixes `H` | holds; LERF statable | R08 |
| Conventions: sufficiently large | HW | incompressible torus between two copies of `K̃`; "bicollared" agrees with CFW's "oriented" for orientable `M` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §1.7 | yes, main | yes | surface classification |
| 1.2 | FuchsianOrbifolds §5.6 | yes, main | yes | multiplicativity of `χ_orb` |
| 1.3 | GraphsOfSpaces §6.2 | yes, main | yes | collared gluing, van Kampen |
| 1.4 | AlgebraicTopology 1.3–1.4 | yes, main | partly | covering classification is §5.8 (C03) |
| 1.6 | FuchsianOrbifolds §§2.1, 2.3, 2.6, 4.5 | yes, main | yes | polygon theorem, area formula |
| 1.7 | ResidualFinitenessAndSubgroupSeparability §3.3 | yes, open head | yes | Selberg for `PSL(2, ℝ)` |
| 1.7 | FreeGroupsAndLimitGroups §§4.7, 4.9 | yes, main | yes | Bass–Serre tree; elliptic groups fix a vertex |
| 1.8 | Orbifolds §§1.1–1.2 | yes, main | yes | proper étale, coarse space |
| 2.1 | GeometricTopology §8.4 | yes, main | yes | base bullet |
| 2.1 | GraphManifolds §§2.1–2.2, Conventions 5, 8 | yes, main | yes | multiplicity is `q` of the core |
| 2.2 | GeometricTopology §§8.1, 8.4 | yes, main | yes | asphericity |
| 2.2 | GraphManifolds §2.7 | yes, main | yes, and more | also owns the fibre-subgroup claims (R02) |
| 2.3, 7.1 | GraphManifolds §2.7 | yes, main | yes | `e(M̃) = (m/l) e(M)` |
| 2.4 | GeometricTopology §§1.7.2, 8.1, 8.4 | yes, main | yes | `Mod(T²)`, classification, irreducibility |
| 2.4 | GraphManifolds §2.7 | yes, main | yes | `cᵢ^{αᵢ} h^{βᵢ} = 1` |
| 2.4 | TeichmullerGeometry §5.2 | yes, main | partly | surface groups only (R06) |
| 3.1 | GraphManifolds §2.8 | yes, main | yes, oriented `M` | C04 |
| 3.1, 3.3 | GeometricTopology §§1.7, 8.1, 8.4 | yes, main | yes | |
| 3.2 | GeometricTopology §§8.3, 8.4 | yes, main | yes | Haken notion (§8.3); essential surfaces vertical or horizontal (§8.4 bullet) |
| 3.4 | GraphManifolds §§1.1, 1.3; GeometricTopology §§1.7.2, 8.4 | yes, main | yes | |
| 4.2 | GraphManifolds §§2.4, 2.7–2.8 | yes, main | yes | |
| 4.2 | GeometricTopology §§7.1, 8.1, 8.6 | yes, main | yes | §8.6 also owns §4.2's targets (R02) |
| 4.3 | GraphManifolds §§2.6–2.7 | yes, main | yes | `|H₁| = |e| ∏ αᵢ` |
| 4.4 | DiffeomorphismGroupsOfThreeManifolds §2.2 | yes, open head | yes | de Rham, `κ > 0` |
| 4.4 | GeometricTopology §8.4 | yes, main | yes | also owns the uniqueness (R02) |
| 5.1 | GraphManifolds §§2.1, 2.4; GeometricTopology §1.7.2 | yes, main | yes | |
| 5.2 | GeometricTopologyPartII §8.3 | yes, open head | yes | isotopy theorem, `π₀ Diff(T³)` |
| 5.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4 | yes, main | yes | torus bundles |
| 5.3 | GeometricTopology §8.4; GraphManifolds §§1.1, 2.4, 2.6 | yes, main | yes | change of section |
| 5.4 | GraphManifolds §§1.3, 2.4–2.5; GeometricTopology §§1.7.2, 7.3, 8.5, 8.6 | yes, main | yes, except the proof of geometrization | R01 |
| 5.5 | GraphManifolds §§1.1–1.2, 2.7 | yes, main | yes | half lives, half dies |
| 6.1 | GeometricTopology §§8.1, 8.3, 8.4; GraphManifolds §1.3 | yes, main | yes; annulus and torus theorems nowhere | R07 |
| 6.2 | AlgebraicTopology §6.4; GeometricTopology §§8.3, 8.6, 11.2 | yes, main | yes | |
| 6.2, 5.4 | GeometrizationViaRicciFlow | no | — | exists nowhere (R01) |
| 7.2 | GeometricTopology §§1.7, 8.1, 8.3 | yes, main | yes | |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §§1.2, 2.2, 4.5, 6.1, 7.2, 12.5 | yes, open head | yes | (LR) for torsion-free groups only |

- Source locators checked against the text: 14 in CFW (Definition 4.10, Lemma 4.12, Theorems 4.13 and 4.17, Conventions 4.14–4.15, (4.3.1), §6.3, Definitions 6.14–6.15, Lemma 6.16, Remark 6.17, §6.4, Lemma 6.18, the §4.8 citation of Thurston), 11 in Hatcher (Propositions 1.12–1.14, Lemma 1.16, Propositions 2.1–2.2, Theorem 2.3(b), (d), (e), proof of Proposition 2.4, pp. 22, 39, 40), 1 in Agol (Theorem 9.1).
- Library declarations opened at the pin: `TauCeti.IsSeifertFibration`, `TauCeti.IsSeifertChart`, `TauCeti.IsSeifertFibered` (`LowDimTopology/SeifertFibration.lean`); `TauCeti.IsBranchedCover`, `TauCeti.IsBranchedCover.exists_degree` (`Geometry/Manifold/BranchedCover.lean`); `TauCeti.IsCompactConnectedSurface`, `TauCeti.IsCompactConnectedThreeManifold` (`Geometry/Manifold/Basic.lean`); `TauCeti.IsAspherical` (`AlgebraicTopology/EilenbergMacLane/Basic.lean`); `TauCeti.IsSphereBoundsBall`; `TauCeti.HasGeometricStructure`; `TauCeti.ModelGeometry`; `TauCeti.GeometrizationConjecture` (`LowDimTopology/Geometrization.lean`); `TauCeti.one_div_forty_two_le_orbifold_deficit`; `TauCeti.Isotopic`; Mathlib `Group.ResiduallyFinite` (`GroupTheory/ResiduallyFinite.lean`). No Mathlib or Tau Ceti declaration states LERF or subgroup separability.
- Cross-roadmap citations resolved: 36 rows above, against main and the open heads of ResidualFinitenessAndSubgroupSeparability, DiffeomorphismGroupsOfThreeManifolds and GeometricTopologyPartII. One citation does not resolve (GeometrizationViaRicciFlow). Four further names resolve nowhere (C02).
- Automatic checks: only the check for pull-request numbers in the README failed; it is real and is N01. The dependency check printed `depcheck: 41 roadmaps, 139 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave 7 `sorry` warnings and no errors. `#check @` of the 7 theorems matched the README statements, with no section binder lost. A one-tactic battery (`rfl`, `simp`, `infer_instance`, `decide`, `trivial`, `exact?`) closed none of them. The three probe statements of R08 elaborate.
- Downstream use: the big centre theorem for Calegari–Freedman–Walker, 6 clauses: compact orientable `M` → Tau Ceti `IsCompactConnectedThreeManifold`; sufficiently large → `TauCeti.IsPossiblyNonorientableHakenThreeManifold`; fibration → `TauCeti.IsSeifertFibration`; excluded manifolds → §§3.4, 5.2; isotopy → `TauCeti.Isotopic`, GeometricTopologyPartII §8.3; fibre-preserving → §5.1.
- Downstream use: the Seifert fibre space theorem, 5 clauses: closed orientable `M` → Mathlib and `TauCeti.IsOrientedAtlas`; irreducible → `TauCeti.IsSphereBoundsBall`; normal `ℤ` → Mathlib `Subgroup.zpowers`, `orderOf`; Haken case → §6.1, whose annulus and torus theorems have no provider (R07); non-Haken case → geometrization, with no provider (R01).
- Downstream use: residual finiteness and LERF for Hempel and Agol, 4 clauses: compact Seifert `M` → Tau Ceti; `π₁` → Mathlib `FundamentalGroup`; RF → Mathlib `Group.ResiduallyFinite`; LERF → a one-line predicate, absent from the Lean file (R08). Inputs: ResidualFinitenessAndSubgroupSeparability §§1.2, 2.2, 4.5, 6.1, 7.2, 12.5, and §§1.7, 7.1.

Overlap check: read ResidualFinitenessAndSubgroupSeparability, DiffeomorphismGroupsOfThreeManifolds, GeometricTopologyPartII, MinimalSurfacesInThreeManifolds and GeometricTopology (open revision #5417) from the open list; GraphManifolds, GeometricTopology and SurfaceBundlesAndMappingClassGroupsOfSpheres from main. The six-geometry comparison, its converse, uniqueness and `π₁` criterion are owned by GeometricTopology §8.6. The uniqueness of fibrations of closed small orientable spaces is owned by GeometricTopology §8.4. The fibre subgroup of oriented `M` is owned by GraphManifolds §2.7 (all R02). LERF of Seifert groups belongs to this roadmap, and ResidualFinitenessAndSubgroupSeparability defers it here. Fibre-preserving diffeomorphism groups belong to DiffeomorphismGroupsOfThreeManifolds §5.1, a distinct statement. Torus bundles belong to SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4, which is cited. MinimalSurfacesInThreeManifolds shares nothing.

Source independence: 19 passages compared with 3 sources (CFW, Hatcher, Agol). One is shared: §3.1's bounded route follows Hatcher's proof of Proposition 2.2(a), with runs of up to 9 words (R09). The largest share is Sco83, about 38 of 125 source citations. Its contents could not be read, so the comparison used the section numbers the README gives (§2 ↔ Layer 1, §3 ↔ Layer 2, §§4–5 ↔ Layer 4). The order is forced by the *Needs:* lines of §§2.2 and 4.2, and Layers 3, 5, 6 and 7 come from other sources: independent.

Research link: Layer 5 supplies the Seifert-piece facts Calegari–Freedman–Walker (2010) use for positivity of the universal pairing; Layer 7 is the Seifert case of Agol's virtual Haken theorem (2013, Theorem 9.1) and Scott's LERF theorem (1978); Layer 4 is Scott's (1983) Seifert case of geometrization. Rests on the README and the CFW and Agol texts.

Scope: mainstream mathematics — geometric topology, stated in Scott, Bull. London Math. Soc. 15 (1983) (Michigan repository record); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010) (AMS record); Scott, J. London Math. Soc. (2) 17 (1978) (DOI); Waldhausen, Topology 6 (1967) (DOI); no cited author is the pull request's author.

## Not verifiable

- Sco83: all locators (Theorems 2.3–2.5, pp. 424, 427, 437, Lemmas 3.1–3.2, Theorem 3.6, Lemma 3.7, Theorems 3.8–3.9, §4, Table 4.1, Theorems 5.2–5.3). The publisher's page is paywalled (DOI 10.1112/blms/15.5.401), the author's former page no longer resolves, and the University of Michigan repository is a host the sources service does not classify.
- Sco78, §3 (§7.3): publisher paywall.
- Wal67b (§6.1): the DOI resolves only to a paywalled publisher page.
- Jac, Chapter VI (§6.1): a book; no open copy looked for.
- Thu, Chapter 13 and §4.8, and Rat, §3.5: outside the sample; not fetched.

## Source issues

- **Error** in CFW at Theorem 4.17, arXiv v3 p. 23: the source says every automorphism of a sufficiently large Seifert space off Theorem 4.13's list, other than `T² × I` and `T³`, is isotopic to a fibre-permuting one; it should also exclude the Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`, where a normalizing coordinate permutation moves the fibre subgroup; affects a stated result.
- **Error** in CFW at §6.4, canonical base curves, arXiv v3 p. 64: the source says adding a preimage of `f_j − f_{j+1}` to `b` leaves `r_i` fixed; it should require `∂_i b` primitive, since a divisible `∂_i b` can change `r_i` from 1 to 2; affects a stated result.
- **Error** in CFW at §6.4, arXiv v3 p. 64: the source says `r_i = b_i · f_i ≠ 0`; it should exclude nonorientable bases, where every `f_i` dies rationally and `r_i = 0`; affects a stated result.

## For the human reviewers

- Not tested: Sco83, the source with the largest share of the locators (about 38 of 125), could not be read legally, so the wording and arrangement checks were not made against it.
- Licence: a copy of Sco83 is held by the University of Michigan repository (deepblue.lib.umich.edu, handle 2027.42/135276), a host the sources service does not classify. Whether it is a legal place is undecided.
- §§5.2 and 5.5 (README lines 805–815 and 947–989) state corrected forms of Calegari–Freedman–Walker's Theorem 4.17 and gluing number that no refereed source states in this form. The review recomputed both counterexamples and found them correct.
