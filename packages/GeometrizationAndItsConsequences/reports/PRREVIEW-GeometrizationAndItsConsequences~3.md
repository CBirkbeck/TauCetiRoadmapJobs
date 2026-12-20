# Review of GeometrizationAndItsConsequences (pull request #7213 at 2a15f4a)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. §8.3 takes over a corollary of Aschenbrenner–Friedl–Wilton (CA ⟺ CSA ⟺ all JSJ pieces hyperbolic) that is false for torus bundles with Anosov monodromy. And 45 supplier citations name six roadmaps that are not on main, so the section-by-section schedule of this roadmap cannot be built until they merge or their statements are stated here. The four findings of the previous review are repaired, and the headline theorems and their Lean statements are sound. There are three small corrections and three format notes; one question is left for a human (the order of merging with the six suppliers).

## R01 (P2) — The deduced corollary "CA ⟺ CSA ⟺ all JSJ pieces hyperbolic" is false for Anosov torus bundles

**Why it matters.** §8.3 (line 1159) asks an implementer to deduce "Corollary 3.11 (CA ⟺ CSA ⟺ all JSJ pieces hyperbolic, for non-abelian `π₁`)" for every compact orientable irreducible `N` with empty or toroidal boundary. The implication from CA to hyperbolic pieces cannot be proved, because it fails.

**How I know.** Let `N` be a torus bundle over the circle with Anosov monodromy `A`. It is closed, orientable and irreducible, and `π₁(N) = ℤ² ⋊_A ℤ` is non-abelian.
- For `v ≠ 0` in `ℤ²`, an element `(u, n)` commutes with `v` only if `Aⁿ v = v`, which forces `n = 0`. So the centralizer of `v` is `ℤ²`.
- For `g = (w, n)` with `n ≠ 0`, the centralizer meets `ℤ²` in `{u : Aⁿ u = u} = 0`, so it injects into `ℤ` and is cyclic.

Every centralizer of a nontrivial element is abelian, so `π₁(N)` is CA. But the JSJ family of `N` is one fibre (the source says so itself, AschenbrennerFriedlWilton line 640), and its complementary piece `T² × (0, 1)` is Seifert fibred, not hyperbolic. The group is also not CSA: its maximal abelian subgroup `ℤ²` is normal, hence not malnormal. So for this `N` the three conditions read false, true, false. The source's proof (AschenbrennerFriedlWilton line 1308 and the lines after it) uses that a Seifert piece has a nonabelian centralizer of the fibre; that fails exactly when the piece is `T² × [0, 1]`.

**Smallest change.** State the corollary as: for non-abelian `π₁(N)`, all JSJ pieces are hyperbolic if and only if `π₁(N)` is CSA; and these are equivalent to CA unless `N` is a torus bundle with Anosov monodromy, whose group is CA and not CSA. I checked that this is the only exception: a Seifert piece with non-abelian group is not CA (its canonical subgroup is the centralizer of the fibre; if that has index two and is abelian, the square of an element outside it is central), and `T² × [0, 1]` is a JSJ piece only in such a bundle. Add the Anosov bundle as a Check of §8.3.

## R02 (P2) — 45 supplier citations name six roadmaps that are not on main, so the needs lines that carry them cannot be scheduled

**Why it matters.** The project schedules work from the `*Needs:*` lines. Read against main, every citation of GeometricTopologyPartII, SeifertFiberedSpaces, ResidualFinitenessAndSubgroupSeparability, SphereSystemsInThreeManifolds, MinimalSurfacesInThreeManifolds and CharacteristicSubmanifoldsOfThreeManifolds names a roadmap that does not exist there (for example line 217, "GeometricTopologyPartII §8.2", and line 319, "SeifertFiberedSpaces §§1.6, 2.1, 2.2, 3.4"). The repository's check of section needs reports each of the 45 as unresolved and blocks on them.

**How I know.** I ran that check at this head: 45 lines, all of this one kind (12 for CharacteristicSubmanifoldsOfThreeManifolds, 12 for GeometricTopologyPartII, 11 for SeifertFiberedSpaces, 5 for ResidualFinitenessAndSubgroupSeparability, 4 for SphereSystemsInThreeManifolds, 1 for MinimalSurfacesInThreeManifolds). None of the six folders is on main. All six are open pull requests that add the roadmap, the description lists them as merging first, and every cited section exists at their heads and states what is used (table in the report on the board). So the mathematics is supplied; what fails is the schedule at this head.

**Smallest change.** Either of two. Leave the text as it is and merge after the six suppliers, when every one of these citations resolves without an edit. Or, for a supplier that will not merge first, state what is used from it here in a section of its own, with the sentence saying where it belongs, as §1.5 already does for SeifertFiberedSpaces Layer 4.

## C01 — CSA and commutative-transitive groups are defined in FreeGroupsAndLimitGroups §1.7, which §8.3 does not cite

§8.3 defines CA groups in a parenthesis (line 1153) and uses "CSA" (line 1159) without defining it anywhere in this roadmap. FreeGroupsAndLimitGroups §1.7 on main defines both notions (`Group.IsCSA`, every maximal abelian subgroup malnormal; `Group.IsCommTransitive`) and proves that CSA implies commutative transitive. Cite that section where the two terms first appear and add it to §8.3's *Needs* line, so that the corollary is stated with the notions the library will have.

## C02 — `metadata.toml` lacks the line `core = true`

The file has only `topic = "math.GT"`. The roadmap is in topology, which the content repository's README lists among the core areas; GraphManifolds and SingularRicciFlows on main carry `core = true` after the topic. Without the line the roadmap is passed over by workers that choose among core roadmaps.

## C03 — The reference list and the text do not match

A reader who looks up a citation cannot find it, in both directions.
- Cited in the text and absent from the References: Thurston, *Hyperbolic structures on 3-manifolds I*, §7 (§5.3, line 815); Orlik, *Seifert manifolds*, LNM 291 (§2.4, lines 421–425); Hopf (§2.3, line 395).
- Listed in the References and cited nowhere: Agol–Storm–Thurston, §2 (line 1519); "Theorem 5.5" of Calegari–Freedman–Walker (line 1518).
- Lemma 3.10 of Aschenbrenner–Friedl–Wilton is a target of §8.3 and is missing from the locators listed with that reference (lines 1514–1516).

Add the three entries, and drop or cite the two unused ones.

## N01 — The last sentence of the module docstring is a note about the pull request

`Suggested.lean` line 41 says that no supplier that is "an open pull request" is imported. A reader a year from now does not need it; the sentence can go.

## N02 — Three *Needs* lines cite a whole layer of another roadmap

"DifferentialGeometry Layer 2" (§7.4), "SeifertFiberedSpaces Layer 2" (§§6.1, 8.3, 8.5) and "FreeGroupsAndLimitGroups Layer 4" (§8.4) are used for one item each (the orientation double cover, item 2.4; the fibre subgroup, §2.2, and recovery of invariants, §2.4; Bass–Serre trees). Citing the item lets the section be scheduled without the rest of the layer.

## N03 — §1.5 uses the smoothing comparison without listing it

The last step of §1.5 ("homeomorphic, hence (Convention 1) diffeomorphic", line 305) uses GeometricTopology §11.2, which is not on its *Needs* line (line 319).

## Questions for the author

- The theorem numbers cited from Aschenbrenner–Friedl–Wilton (Theorems 1.11–1.20, 2.1–2.5, 3.1–3.9, Corollary 3.11) are those of arXiv:1205.0202v3, the latest arXiv version, which I read. The References give the EMS book of 2015 first. Does the book keep this numbering? I could not read it (not openly available). If it does not, would the reference say that the numbers are those of the arXiv version?

## Earlier findings

- R01 (Seifert pieces with torus boundary unowned): repaired. §1.5 states "the interior of `M̄` carries a complete Riemannian metric of finite volume locally isometric to `ℍ² × ℝ`", with a route; §§3.5 and 4.1 cite it; GeometricTopology §8.6 is on §4.1's *Needs* line.
- R02 (two false Checks of Layer 5): repaired. The handlebody Check now says "irreducible and atoroidal, but its boundary compresses"; the Check "`∂_h Â ≠ ∅` is needed" is gone.
- R03 (statable headline missing): repaired. `exists_isIteratedConnectedSum_of_forall_not_isAspherical` is stated, with five further theorems; the docstring names only §§5.2–5.3 and §3.2 as not statable.
- R04 (wrong supplier section in §5.1): repaired. The step now cites CharacteristicSubmanifoldsOfThreeManifolds §2.2, which states that an essential annulus with boundary in `∂ₕN` is vertical.
- C01–C07 and N01–N04: all applied (the one-line `HasTorusEnds` lemma was removed; the pointer to HyperbolizationOfHakenManifolds is gone; the consumer list, the description and the headings are corrected; declaration names appear in the README).
- The question on Orlik: answered in the text. §2.4 now cites Orlik p. 113 as Aschenbrenner–Friedl–Wilton cite it in their §2.1 (AschenbrennerFriedlWilton line 881).

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.1 circle-bundle graph manifolds (KL2014 Def. 1.2) | `S¹ × D²`; `V(p, q)` | bundle over disc, one piece, boundary compressible; `V(p,q) ≅ S¹×D²` as manifold | holds; locator read |
| §1.2 submanifolds bounded by tori | knot exterior in `S³`; sphere in `X` | `ℤ² → π₁(S³) = 1` not injective, hypothesis fails; ball `B` contains no frontier torus, so `B ⊆ X` | holds |
| §1.3 torus-ended / `HasTorusEnds` | compact `N`; `T² × ℝ`; `ℝ³` | `k = 0`, complement = whole space, compact; two ends, core `T² × [0,1]`; end `S² × [0,∞)`, not torus | holds |
| §1.4 assembly | `S³` = solid torus ∪ figure-eight exterior; `H = ∅` Anosov bundle; `G = ∅` | torus compressible, hypothesis fails; family = fibre, piece `T² × (0,1)` Seifert; empty family | holds |
| §1.5 bounded Seifert pieces (new) | `χ° ≥ 0` bases; `λ` on relations; trefoil; `UT(Σ₂)` | disc ≤1 cone 1/α>0, `D²(2,2)` 0, annulus 0, Möbius 0; `αᵢ(−βᵢ/αᵢ)+βᵢ = 0`, cross-cap conjugates +1 to −1; `−2π(−1/6) = π/3`; closed: `−Σβ/α = ±2 ≠ 0`, no `λ` | holds |
| §1.5 freeness | `cᵢ^a h^b` | acts by `b − aβᵢ/αᵢ`, zero iff `(a,b) ∈ ℤ(αᵢ,βᵢ)`, where the element is 1 | holds |
| §2.1 and its Lean statement | `S³`; `T³`; `ℝP³ # ℝP³` | `k = 0` both sides; `T³` aspherical summand, hypothesis false; `ℤ/2 ∗ ℤ/2` gives two spherical summands | holds; Morgan–Tian Thm 0.1 read |
| §2.2 elliptization (Lean) | `π₁ = 1`; order 120; `S² × S¹` | `S³`; `S³/P₁₂₀`; `π₁ = ℤ` infinite, excluded | holds; Cor. 0.2 read |
| §2.4 classification | `L(5,1)`, `L(5,2)`; `Q₈` left/right | `±1^{±1} = {1,4}`, `2 ∉`; `x ↦ x̄` conjugates left to right multiplication | holds; Orlik locators as AFW cite them |
| §3.4 geometrization (Lean) | `S³/Q₈`; `T³`; Weeks | finite `π₁`, Seifert, empty family; Seifert, JSJ empty; hyperbolic, empty | holds |
| §3.5 both Lean statements | `Σ(2,3,7)`; Weeks; `S³`; `S² × S¹` | `ℤ² ≤ π₁`: F/F; T/T; finite `π₁`: F/F; reducible: F/F | holds both directions |
| §4.1 (Lean), AFW 1.15, 1.16, 1.19 | open solid torus; interior of `K̃`; figure-eight | one end, Seifert, empty family; Seifert two ways; hyperbolic, empty | holds; locators read |
| §4.2 (Lean) and AFW 1.13 remark | `T² × ℝ`; `S³`; `K̃` | Seifert, excluded; `k = 0`, Seifert, excluded; `(ab^n)² = a²` so every `ℤ²` lies in `⟨a², b⟩`, peripheral | holds; source omits the three (Source issues) |
| §5.1 doubles | `S × [0,1]`; genus-two handlebody | double `S × S¹` Seifert, annuli essential; boundary compresses, double reducible | holds |
| §5.2 totally geodesic boundary (CFW Remark 5.2) | involutions of `O⁺(3,1)` with det −1 | (−1)-eigenspace of dimension 1 (plane reflection) or 3 (point inversion, finite centralizer) | holds; locator read |
| §5.3 pared form (changed) | annulus component of `∂_h`; `P₀ × I` | `P₁ ≠ P₂`: cylinder not homotopic into `P`; `P₁ = P₂`: torus outside `P`; figure-eight cylinder essential | holds |
| §6.1 (Lean) | `T³`; Sol bundle; Weeks | normal `ℤ`, Seifert; normal `ℤ` would need eigenvalue ±1 of `Aⁿ`, none, not Seifert; none | holds |
| §6.2 torus theorem (Lean) | `T³`; `Σ(2,3,7)`; closed hyperbolic | toroidal and Seifert; atoroidal, Seifert; no `ℤ²`, hypothesis false | holds |
| §7.1 hyperbolic pieces (WZ Def. 3.1, Lemma 3.3) | figure-eight group | `ℤ[ω]/2 = 𝔽₄`; `√−3 = 2ω + 1`; `ker(π₁ → ℤ/k) ∩ ⟨μ,λ⟩ = ⟨μᵏ, λ⟩ ≠ n⟨μ,λ⟩` | holds; locators read |
| §7.3 (H3) | `M_v = K_v ∩ N_v` | `M_v ∩ A_e = νnA_e` since `νnA_e ⊆ nA_e ⊆ N_v` | holds |
| §7.4 (Lean) (AFW §1.3, Lemma 1.6) | handlebody; `ℝP² × S¹` | `F_g` retract of `π₁(#_g S²×S¹)`; orientation cover `S² × S¹`, `ℤ` of index 2 in `ℤ/2 × ℤ` | holds; locators read |
| §8.1 torsion (Lean) | `T³`; `ℝP³ # ℝP³`; `ℝP² × S¹` | torsion-free; reducible, excluded; nonorientable, excluded | holds |
| §8.2 coherence (Lean) | `ℚ`; `F₂ × F₂` | not finitely generated, no claim; not coherent, not a 3-manifold group | holds |
| §8.3 Thm 3.1, 3.2, 3.8, Lemma 3.10 | `K̃`; `L(5,1)`; Sol bundle | `a²` central, `C = π₁ ⊃ ⟨a²,b⟩` index 2; `N` its own Seifert piece, case (3); `C(v) = ℤ² = π₁(T)` | holds |
| §8.3 Corollary 3.11 | Anosov torus bundle | CA true (centralizers `ℤ²` or cyclic); JSJ piece `T² × I` not hyperbolic; CSA false (`ℤ²` normal) | false (R01) |
| §8.4 Thm 1.20, Table 2 | Heisenberg nilmanifold; orientable abelian list | torus bundle, case (d); `1, ℤ/n, ℤ, ℤ², ℤ³` match the source's orientable rows | holds; locators read |
| §8.5 (Lean) (AFW 2.2, 2.3) | `L(7,1)`, `L(7,2)`; `S² × S¹` | `{1, 6} ∌ 2`, excluded as lens spaces; prime with `π₁ = ℤ` is unique | holds |
| §9.1 fat pieces (Hatcher–Wahl) | irreducible `M`; no fat pieces | one fat piece, every sphere bounds a ball; reduces to the supplier's normal form | holds; locators read |
| §9.2 Laudenbach (Lean) | `ℝP³ # ℝP³`, `f ∘ ρ` | deck involution acts by −1 on `π₂ = ℤ`; inner automorphisms of `ℤ/2 ∗ ℤ/2` fix the two factor classes | holds; images form is right |

- Downstream use: `TauCeti.GeometrizationConjecture` (README overview and §3.4), 7 clauses: closed orientable irreducible smooth `M` → Tau Ceti carriers; surgery flow → Poincare3D §§1.3, 7.2; late slices → §3.1 (SingularRicciFlows §7.2 items 2–3); thick part → §3.2 (SingularRicciFlows §7.2 item 4); thin part → §3.2 (KL2014 Thm 16.1, proved here); assembly → §1.4 (GraphManifolds §6.1, GeometricTopologyPartII §§8.1–8.2); finite `π₁` → §§2.2–2.3.
- Downstream use: hyperbolization with cusps (§4.2; consumers TamenessAndTheCoveringTheorem, VirtualPropertiesOfThreeManifoldGroups), 6 clauses: torus-ended → `HasTorusEnds`, §1.3; irreducible → `TauCeti.IsSphereBoundsBall`; atoroidal → `TauCeti.IsAtoroidal` (GeometricTopologyPartII §8.2); not Seifert → `TauCeti.IsSeifertFibered`; closed case → §3.5; ends → GeometricTopologyPartII §8.4 with §3.4.
- Downstream use: residual finiteness (§7.4; consumers TopologicalQuantumFieldTheories, PositivityOfUniversalPairings), 5 clauses: nonorientable → DifferentialGeometry item 2.4 and ResidualFinitenessAndSubgroupSeparability §2.2; boundary → double, AFW Lemma 1.6; prime decomposition → GeometricTopology §8.2; free products → ResidualFinitenessAndSubgroupSeparability §8.2 (Gruenberg, stated at its end); irreducible pieces → §7.3.
- Source locators checked against the text: AschenbrennerFriedlWilton (arXiv v3) §1.3, Lemmas 1.5, 1.6, 1.21, Theorems 1.11, 1.13–1.20, 2.1–2.4, 3.1–3.9, Lemma 3.10, Corollaries 3.4, 3.11, Table 2, the Orlik citations of §§1.5 and 2.1; KL2014 Def. 1.2, §1.3, Thms 1.3, 16.1, 17.1, 17.3 (located); KL2008 Prop. 90.1, 91.2, Lemma 88.1, App. I (located); Calegari–Freedman–Walker §4.1, Remark 5.2; Wilton–Zalesskii Def. 3.1, Lemmas 3.3–3.5, Thms 3.2, 3.7; Hatcher–Wahl proof of Prop. 2.2, §9; Morgan–Tian Thm 0.1, Cor. 0.2, Claim 18.8.
- Library declarations opened at the pin: `TauCeti.IsConnectedSumOf`, `IsPrimeManifold`, `IsIteratedConnectedSum` (`Geometry/Manifold/ConnectedSum/Prime.lean`); `IsAspherical` (`AlgebraicTopology/EilenbergMacLane/Basic.lean`); `Diffeotopy` (starts at the identity), `Diffeotopy.final` (`Geometry/Diffeomorphism/Diffeotopy/Basic.lean`); `HasGeometricStructure` (`Geometry/Manifold/Riemannian/GeometricStructure/Basic.lean`); `GeometrizationConjecture` (`LowDimTopology/Geometrization.lean`).
- Cross-roadmap citations resolved: every cited id of the table below exists (main: GeometricTopology, GraphManifolds, SingularRicciFlows, Poincare3D, GraphsOfSpaces, FreeGroupsAndLimitGroups, TeichmullerGeometry, DifferentialGeometry; open heads: the six suppliers of R02) and states what is used.
- Automatic checks: dependency check `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 45 finding(s)`, all `UNRESOLVED … no roadmap has that name` for the six suppliers of R02; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. No file outside the folder is changed.
- Elaboration: `lake env lean` of `Suggested.lean` gives 14 `declaration uses sorry` warnings and nothing else; `HasTorusEnds` has a real body; no `set_option`, no sorry'd data. `#check @name` for all 15 declarations in one probe copy: the types agree with the README statements, and the file has no section `variable`s, so no binder is lost. One-tactic probe (`rfl`, `infer_instance`, `simp`, `trivial`, `simp_all`, `exact?`): none of the 14 theorems closes.
- Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, ScalarCurvatureAndHyperbolicVolume, SeifertFiberedSpaces, HyperbolizationOfHakenManifolds, PositivityOfUniversalPairings, GraphManifolds, SingularRicciFlows, GeometricTopology. Shared objects and owners: hyperbolization with torus boundary and the pared totally geodesic form are owned here (§§4.1–4.2, 5.3), and ScalarCurvatureAndHyperbolicVolume §§0.3–0.4 state them with the sentence that they belong in this roadmap's Layers 3–5; the Seifert fibre space theorem's Haken and conditional cases are SeifertFiberedSpaces §6.2, the unconditional one §6.1 here; the Haken and group forms of the torus theorem are CharacteristicSubmanifoldsOfThreeManifolds §§5.3–5.4, the general form §6.2 here; the statement of geometrization is GeometricTopology §8.6, its proof §3.4 here; Laudenbach in `M_{n,s}` is SphereSystemsInThreeManifolds §4.3, the general case §9.2 here; CSA groups are FreeGroupsAndLimitGroups §1.7 (C01). Ownership against the open pull requests was checked at their heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphManifolds §§2.1, 4.1 | yes | yes | |
| 1.1 | GeometricTopology §§1.3, 2.1, 8.4 | yes | yes | |
| 1.2 | GeometricTopology §§1.3, 8.1, 8.2, 8.3 | yes | yes | |
| 1.2 | GraphsOfSpaces §6.2 | yes | yes | |
| 1.2 | FreeGroupsAndLimitGroups §4.3 | yes | yes | |
| 1.3 | GeometricTopology §§1.3, 7.3 | yes | yes | cusps `F × [0, ∞)` |
| 1.3 | GeometricTopologyPartII §8.2 | yes | yes | peripheral-torus comparison |
| 1.3 | CharacteristicSubmanifoldsOfThreeManifolds §2.1 | yes | yes | parallel surfaces |
| 1.4 | GraphManifolds §6.1 | yes | yes | |
| 1.4 | GeometricTopologyPartII §§8.1, 8.2 | yes | yes | |
| 1.4 | GeometricTopology §§7.3, 8.4 | yes | yes | |
| 1.5 | SeifertFiberedSpaces §§1.6, 2.1, 2.2, 3.4 | yes | yes | cusped variant proved here, as §1.5 says |
| 1.5 | GraphManifolds §2.7 | yes | yes | presentation with boundary generators |
| 1.5 | GeometricTopology §8.4 | yes | yes | |
| 2.1 | SingularRicciFlows §7.2 | yes | yes | item 2 |
| 2.1 | Poincare3D §§1.3, 6.2, 7.2, 12.1 | yes | yes | |
| 2.1 | GeometricTopology §§8.1, 8.2 | yes | yes | |
| 2.1 | FreeGroupsAndLimitGroups §4.11 | yes | yes | Kurosh |
| 2.2 | GeometricTopology §8.6 | yes | yes | |
| 2.3 | GeometricTopology §8.6 | yes | yes | |
| 2.4 | GeometricTopology §§5.4.2, 8.4, 8.6 | yes | yes | lens classification in 5.4.2 |
| 3.1 | SingularRicciFlows §7.2 | yes | yes | items 2 (uniform form), 3 |
| 3.1 | Poincare3D §12.1 | yes | yes | |
| 3.1 | GeometricTopology §8.1 | yes | yes | |
| 3.2 | SingularRicciFlows §7.2 | yes | yes | items 3, 4, 6 |
| 3.2 | Poincare3D §7.2 | yes | yes | |
| 3.4 | Poincare3D §1.3 | yes | yes | |
| 3.4 | GeometricTopology §§8.1, 8.6 | yes | yes | |
| 3.4 | GeometricTopologyPartII §§8.1, 8.4 | yes | yes | |
| 3.5 | SingularRicciFlows §7.2 | yes | yes | Claim 18.8 used there |
| 3.5 | GeometricTopology §§7.2, 7.3, 8.4, 8.6 | yes | yes | closed Seifert case only, with §1.5 for the bounded one |
| 3.5 | GeometricTopologyPartII §8.1 | yes | yes | |
| 4.1 | GeometricTopology §§8.1, 8.6 | yes | yes | |
| 4.1 | GeometricTopologyPartII §§8.2, 8.4 | yes | yes | |
| 4.1 | MinimalSurfacesInThreeManifolds §6.6 | yes | yes | |
| 4.1 | CharacteristicSubmanifoldsOfThreeManifolds §6.5 | yes | yes | Proposition 1.9 |
| 4.2 | GeometricTopology §7.3 | yes | yes | |
| 4.2 | GeometricTopologyPartII §8.4 | yes | yes | |
| 5.1 | GeometricTopology §§8.3, 8.4 | yes | yes | |
| 5.1 | GraphManifolds §2.8 | yes | yes | cut gives `I`-bundle |
| 5.1 | CharacteristicSubmanifoldsOfThreeManifolds §§2.2, 3.1 | yes | yes | vertical annulus in §2.2 |
| 5.2 | GeometricTopology §§7.1, 7.2, 11.2 | yes | yes | |
| 5.2 | TeichmullerGeometry §5.1 | yes | yes | |
| 5.2 | CharacteristicSubmanifoldsOfThreeManifolds §§2.1, 2.2 | yes | yes | |
| 5.3 | GeometricTopology §§7.3, 11.2 | yes | yes | |
| 5.3 | CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 2.1, 3.1 | yes | yes | relative form in §2.1 |
| 6.1 | SeifertFiberedSpaces §6.2 | yes | yes | |
| 6.1 | SeifertFiberedSpaces Layer 2 | yes | yes | §2.2 (N02) |
| 6.2 | GeometricTopology §8.1 | yes | yes | |
| 6.2 | CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 5.4 | yes | yes | |
| 7.1 | GeometricTopology §§7.1, 7.3 | yes | yes | |
| 7.1 | GeometricTopologyPartII §1.2 | yes | yes | |
| 7.1 | ResidualFinitenessAndSubgroupSeparability §§3.1, 3.2 | yes | yes | |
| 7.2 | SeifertFiberedSpaces §§7.1, 7.3 | yes | yes | |
| 7.2 | GraphManifolds §2.7 | yes | yes | |
| 7.3 | GeometricTopologyPartII §8.1 | yes | yes | |
| 7.3 | SeifertFiberedSpaces §7.3 | yes | yes | |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §9.2 | yes | yes | (H1)–(H3) as used |
| 7.4 | DifferentialGeometry Layer 2 | yes | yes | item 2.4 (N02) |
| 7.4 | GeometricTopology §8.2 | yes | yes | |
| 7.4 | ResidualFinitenessAndSubgroupSeparability §§2.2, 8.2 | yes | yes | Gruenberg deduced at the end of §8.2 |
| 8.1 | GeometricTopology §§8.1, 8.2 | yes | yes | |
| 8.1 | FreeGroupsAndLimitGroups §§4.3, 4.11 | yes | yes | |
| 8.2 | GeometricTopology §§1.3, 8.1 | yes | yes | |
| 8.2 | FreeGroupsAndLimitGroups §§4.3, 4.11 | yes | yes | Grushko |
| 8.3 | GeometricTopology §7.3 | yes | yes | |
| 8.3 | GeometricTopologyPartII §8.1 | yes | yes | |
| 8.3 | SeifertFiberedSpaces Layer 2 | yes | yes | (N02) |
| 8.3 | FreeGroupsAndLimitGroups §4.3 | yes | yes | §1.7 not cited (C01) |
| 8.3 | CharacteristicSubmanifoldsOfThreeManifolds §6.5 | yes | yes | centralizer theorem, Haken case |
| 8.4 | GeometricTopology §§8.2, 8.4, 8.6 | yes | yes | |
| 8.4 | FreeGroupsAndLimitGroups §4.11 and Layer 4 | yes | yes | (N02) |
| 8.5 | GeometricTopology §§7.3, 8.3 | yes | yes | |
| 8.5 | SeifertFiberedSpaces Layer 2 | yes | yes | (N02) |
| 9.1 | SphereSystemsInThreeManifolds §§1.3, 4.2 | yes | yes | |
| 9.2 | SingularRicciFlows §7.2 | yes | yes | |
| 9.2 | SphereSystemsInThreeManifolds §§4.2, 4.3 | yes | yes | §4.3 is the parametrized form, as §9.2 says |
| 9.2 | GeometricTopology §3.3 | yes | yes | disc theorem |

Source independence: 13 passages compared with 6 sources (Aschenbrenner–Friedl–Wilton, Kleiner–Lott 2014, Calegari–Freedman–Walker, Wilton–Zalesskii, Hatcher–Wahl, Morgan–Tian), none shared beyond definitions and formulas the mathematics forces; largest share Aschenbrenner–Friedl–Wilton, 30 of about 90 source mentions; contents compared with Aschenbrenner–Friedl–Wilton (arXiv v3): independent (Layer 8 draws on their Chapters 1–3 in its own order and scope: 8.3 ↔ Ch. 3 stands before 8.4 ↔ §1.7 and 8.5 ↔ Ch. 2).

Research link: Layers 3–4 prove Perelman's geometrization (Perelman 2003; Kleiner–Lott 2008, 2014; Morgan–Tian 2007), which Agol's virtual Haken theorem uses; Calegari–Freedman–Walker (2010) use the acylindrical hyperbolization of §§5.2–5.3 (their Remark 5.2) and residual finiteness. Rests on the README and on Calegari–Freedman–Walker §5, which I read.

Scope: mainstream mathematics — geometrization and its consequences: Kleiner–Lott, Geom. Topol. 12 (2008); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Morgan–Tian, Clay Math. Monogr. 3 (2007); Aschenbrenner–Friedl–Wilton, EMS (2015). Venues as the arXiv records and the texts give them; no cited author matches the pull request's author.

## Not verifiable

- Laudenbach, Astérisque 12 (1974), Théorème III.1.3 and Lemme V.4.2: no legal copy found; Hatcher–Wahl, §9, cite the same locators for the same statements.
- Thurston, Bull. Amer. Math. Soc. 6 (1982), Theorem 2.6; Scott, J. London Math. Soc. (2) 7 (1973); Orlik, LNM 291; Hempel 1987 and 1976; Jaco–Shalen, Memoir 220; Hamilton 2001; Long–Niblo 1991; Scott 1983: not read; checked only as Aschenbrenner–Friedl–Wilton and Wilton–Zalesskii quote them.
- Aschenbrenner–Friedl–Wilton, EMS edition (2015): not openly available; the numbering and the statement of Corollary 3.11 were read in arXiv:1205.0202v3 only (versions 4 and 5 do not exist on arXiv).

## Source issues

- **Error** in AschenbrennerFriedlWilton at Corollary 3.11, p. 31 (arXiv:1205.0202v3): the source says that for non-abelian π₁ the conditions "every JSJ component hyperbolic", CA and CSA are equivalent; it should exclude torus bundles with Anosov monodromy from the equivalence with CA, whose groups are CA with a Seifert JSJ piece; affects a stated result.
- **Error** in AschenbrennerFriedlWilton at Theorem 1.13, p. 13 (arXiv:1205.0202v3): the source says a compact orientable irreducible manifold with empty or toroidal boundary, atoroidal with infinite π₁, is hyperbolic; it should exclude S¹×D², T²×[0,1] and the twisted I-bundle over the Klein bottle; affects a stated result.
- **Error** in AschenbrennerFriedlWilton at Table 2, p. 20 (arXiv:1205.0202v3): the source says the table lists all compact 3-manifolds with abelian π₁; it should also list the nonorientable S¹ × Möbius band (ℤ²) and the solid Klein bottle (ℤ); affects a stated result.

## For the human reviewers

- Merge order: the README cites six roadmaps that are open pull requests (#3784, #7149, #7158, #7164, #7165, #7202, all by the same author); 45 citations on 25 lines resolve only after they merge (R02). Whether to hold this pull request for them is yours to decide.
