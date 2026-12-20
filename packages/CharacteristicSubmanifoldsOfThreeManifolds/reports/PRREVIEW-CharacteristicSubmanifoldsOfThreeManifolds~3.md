# Review of CharacteristicSubmanifoldsOfThreeManifolds (pull request #7202 at 692f9b0)
**Verdict:** needs changes

**Summary.** Changes are needed, although the previous review's findings are repaired except that the centralizer theorem is statable and still not stated in `Suggested.lean` (R04). The main new finding is mathematical: "acylindrical relative to `S`" asks for parallelism into `S` itself, so a frontier annulus pushed into a complementary piece is a counterexample, and no piece with an annular frontier is simple or pared acylindrical, against §§6.2–6.4 and against the consumers, which use Thurston's definition (R01). One clause of the enclosing theorem is false on a Sol torus bundle (R02), and eighteen needs cite two roadmaps that are not on main, so the sections cannot be scheduled (R03). There are two small corrections and one format note, and one question, on R03, is left for a human.

## R01 (P1) — "Acylindrical relative to `S`" requires parallelism into `S`, so no piece with an annular frontier is simple or pared acylindrical, and §6.3's conclusion fails

The Conventions (line 111) say that `M` is acylindrical relative to `S ⊂ ∂M` "when every incompressible annulus in `M` with boundary in `S` is parallel into `S`". §1.5 defines pared acylindrical by this with `S = ∂M ∖ P`, and §6.2 defines simple pieces by it with `S` the intersection with `∂M`. The Check of §5.3 on two parallel annuli in `P` confirms that the literal reading is the intended one. But then an annulus component of `P`, pushed into `M` so that its boundary lies just outside `P`, is incompressible with boundary in `∂M ∖ P`, and it is parallel onto `P`, not into `∂M ∖ P`. So no pared manifold with an annular component of `P` is pared acylindrical, and no piece with an annular frontier component is simple.

A concrete instance: let `M₁`, `M₂` be hyperbolic with totally geodesic boundary of genus `2` and glue them along annular neighbourhoods `E` of simple closed geodesics in their boundaries. Every essential singular annulus of the result is homotopic into a neighbourhood of `E`, so `Σ = E × [0, 1]`, as the first Check of §4.2 says. For the complementary piece `C ≅ M₁`, with `P_C = E × {0}`, §6.3 concludes that `(C, P_C)` "is pared acylindrical"; by §1.5 this needs `C` acylindrical relative to `R_C`, and `E × {0}` pushed into `C` refutes it. For the same reason `C` is not simple in the sense of §6.2, so no family cuts this manifold into JS pairs and simple pieces, and the last bullet of §6.4 fails for `(M₁, E)`. The consumers do not use this definition: GeometrizationAndItsConsequences (the section that cites §1.5 for pared manifolds) and ScalarCurvatureAndHyperbolicVolume §0.1 both take Thurston's, that every `π₁`-injective map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂M ∖ int P)` is homotopic relative to the boundary into `∂M`, and the first notes that the wording with embedded annuli differs on a pair of pants times an interval.

The smallest repair is in three places. In §1.5, define pared acylindrical in Thurston's form (maps of annuli, homotopic relative to the boundary into `∂M`), which matches the annulus clause of the pared definition two lines above it. In §6.2, let a simple piece be acylindrical in the sense that every incompressible annulus with boundary in `C ∩ ∂M` is parallel into `C ∩ ∂M` or onto a frontier annulus. Then check the bullets and the route of §6.3 and the last bullet of §6.4 against these; the Conventions' relative notion can stay as it is for §§2.2 and 5.3.

## R02 (P2) — Two maps into one component of `Σ` that are homotopic in `M` need not be homotopic in `Σ`

§6.3 (lines 776–777) states that "two such maps into the same component of `Σ` that are homotopic in `M` are homotopic in `Σ`". Let `M` be a torus bundle with Anosov monodromy `A` and fibre `T`. It is closed, orientable, irreducible and Haken, its only JSJ torus is `T`, and `Σ` is the complement of an open collar of `T`, a single component `T² × [0, 1]` (§6.2: the complement is the product region for the one member of the minimal family). Let `f` be the inclusion of `T² × {1/2}` and `g = f ∘ A`. Both are essential maps of the Seifert JS pair `(T² × [0, 1], ∅)`, and they are homotopic in `M` by pushing once around the base circle. In `Σ ≅ T² × [0, 1]` free homotopy classes of maps of a torus are determined by the induced map on `π₁ = ℤ²`, and `A ≠ 1`, so they are not homotopic in `Σ`. The same happens for a Seifert piece with two boundary tori glued to each other with the fibres not matched.

On the Bass–Serre tree of §6.5 the clause holds, for empty or toroidal boundary, when the maps are not homotopic into the frontier of `Σ`. Either add that hypothesis (and say what is claimed for annular frontiers), or drop the clause; I found no consumer that uses it.

## R03 (P2) — Eighteen needs cite SeifertFiberedSpaces and GeometricTopologyPartII, which are not on main, so the sections that carry them cannot be scheduled

The project schedules work section by section from the `*Needs:*` lines, resolved against the roadmaps on main. SeifertFiberedSpaces (§§2.1, 2.2, 3.1, 3.3, 3.4) and GeometricTopologyPartII (§§8.1, 8.2, 8.3) are cited on the needs lines of §§1.3, 2.2, 2.3, 3.2, 3.3, 4.1, 4.2, 4.3, 5.3, 6.5, 6.6 and 7.3 (lines 217, 335, 370, 458, 498, 530–531, 567, 591, 689, 926–927, 959, 1029). Both exist only as open pull requests; every cited section exists at its head and states what is used (table below), but on main the citations resolve to nothing, and the repository's check of section needs reports each of the eighteen as naming no roadmap.

Two repairs are possible. Where main already states the result, cite main: GeometricTopology §8.5 and §8.5.1 state the JSJ theorem and its relative form, and §8.4 the Seifert fibred spaces with their vertical and horizontal surfaces. What main does not state (the `I`-bundle facts of SeifertFiberedSpaces §3.3, the two fibrations of `K̃`, the fibre exact sequence, `π₀ Homeo ≅ Out(π₁)`) would be stated in sections of this roadmap, each saying in which roadmap and layer it belongs, with the needs lines repointed. Otherwise this pull request waits until both suppliers are on main.

## R04 (P2) — The centralizer theorem is a headline, is statable at the pins, and is not stated

The Summary lists "the Jaco–Shalen description of centralizers" among the headlines. The module docstring says it is not stated because "the pins have no Seifert fibred submanifold with its frontier, only Seifert fibred open subsets", and because the conclusion names a component of the characteristic submanifold. But §6.5 itself gives the equivalent form by Aschenbrenner–Friedl–Wilton's cases, a JSJ torus or a Seifert piece carrying `C(g)`, and for closed `N` these need only `TauCeti.IsJSJDecomposition` and the Seifert fibred components of the complement, which is how `TauCeti.IsTorusDecomposition` already speaks of the pieces. The following elaborates against the file's imports in the context of its `Tori` section, with `sorry` as the only warning:

```lean
theorem centralizer_le (hM : IsPossiblyNonorientableClosedHakenThreeManifold M) {n : ℕ}
    {T : Fin n → C(Circle × Circle, M)} (hT : IsJSJDecomposition T) (x : M)
    (g : FundamentalGroup M x) (hg : g ≠ 1) (hc : ¬ IsCyclic (Subgroup.centralizer {g})) :
    (∃ (i : Fin n) (t : Circle × Circle) (p : Path (T i t) x),
        Subgroup.centralizer {g} = ((FundamentalGroup.map (T i) t).range).map
          (FundamentalGroup.fundamentalGroupMulEquivOfPath p).toMonoidHom) ∨
      ∃ (U : TopologicalSpace.Opens M) (u : U) (_ : (U : Set M) =
          connectedComponentIn (⋃ i, range (T i))ᶜ u) (p : Path (u : M) x), IsSeifertFibered U ∧
        Subgroup.centralizer {g} ≤ ((FundamentalGroup.map
          (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, M)) u).range).map
          (FundamentalGroup.fundamentalGroupMulEquivOfPath p).toMonoidHom := by
  sorry
```

(The second alternative is case (3): `g ∈ h π₁(C) h⁻¹` and `C(g) = h C_{π₁(C)}(h⁻¹ g h) h⁻¹` together say `C(g) ≤ h π₁(C) h⁻¹`.) State the closed case in this or a better form and remove the centralizer theorem from the docstring's list; the reasons given there for the enclosing theorem and for the mapping classes supported in `Σ` stand.

## C01 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GT"`. The roadmap is three-dimensional topology, a core area, and the supplier roadmaps GeometricTopology, GraphManifolds and GraphsOfSpaces all carry the key. Without it, workers that choose roadmaps for themselves pass this one over. Add `core = true` after the topic.

## C02 — §4.2 defines a JS pair in `(M, ∂M)` with essential frontier already, so two of its Checks call "JS pairs" things the definition excludes

Lines 537–542 require of a JS pair in `(M, ∂M)` a frontier that "is a union of essential annuli and tori of `M`", and then call it essential when "in addition, every frontier component … is essential". The second and third Checks speak of a solid torus of degree `1` and of `(D² × [0, 1], D² × {0, 1})` as JS pairs that are not essential, which the first clause does not allow. Would read: "whose frontier is a union of properly embedded annuli and tori" in the first clause.

## N01 — Four sentences narrate what was not checked

"the book was not available to check its exact hypotheses" (§2.3, line 343), "the theorem numbers were not checked" (§6.3, line 788), "the statement number was not checked" (§6.3, line 823) and the remark on differing corollary numbers that "neither is used here" (§7.1, line 979) describe the writing of the README, not the mathematics. Cite each work by title where no number is given and drop the sentences.

## Verified sound

Earlier findings (previous review, at 405f750):

| earlier remark | passage at this head | status |
|---|---|---|
| R01 nondegenerate essential maps | Conventions, lines 120–128: "the pair is *nondegenerate*: no component of `X` has finite `π₁` …" | repaired |
| R02 product regions in the complement | Summary line 11; §4.2 "Product components are allowed"; §6.2 lines 748–757; §6.3 line 810; §6.4 line 853 | repaired (see R01 for annular frontiers) |
| R03 two headlines not stated | `exists_ambientIsotopy_image_eq_of_homotopic`, `exists_isIncompressible_torus_or_isSeifertFibered` added; centralizer theorem named in the docstring | partly: R04 |
| R04 irreducibility in §1.4 | line 236: "for irreducible `M ≠ B³`" | repaired |
| C01 squares in §2.2 | lines 323–324, 329 | repaired |
| C02 Agol reference | References, first entry; Corollary 9.4 read (Agol13 line 678; its [36] is Morgan 1984) | repaired |
| C03 description omits a supplier | description names DiffeomorphismGroupsOfThreeManifolds §7.4 | repaired |
| N01 pull request numbers | none left in README or Lean file | repaired |
| N02 quotation of CFW Definition 4.4 | §6.4 lines 870–877, paraphrased | repaired |
| N03 Lean names absent from README | lines 394–396, 446–449 | repaired |
| Question on the four-circle Check | lines 954–957 answer it; a hyperbolic knot exterior with an essential Conway sphere gives the outer piece (4 meridians, 2 annuli on each side) | answered |

| statement | instances tried | values computed (README side / other side) | result | change |
|---|---|---|---|---|
| Conventions, acylindrical relative to `S`; §§1.5, 6.2, 6.3, 6.4 | two geodesic-boundary manifolds glued along annuli `E`; `(M₁, E)` | `Σ = E×[0,1]`, `C ≅ M₁` claimed pared acylindrical / `E×{0}` pushed in: boundary in `R_C`, parallel onto `P_C` only | false | R01 |
| §1.5 pared acylindrical against consumers | pair of pants `× I`, `P = ∂ᵥ` | README: three vertical annuli over cuffs not parallel into `∂ₕ` / Thurston: cylinder over a figure-eight curve essential | notions differ | R01 |
| §6.3 homotopy clause | Sol bundle, `f`, `g = f∘A`; `P × S¹` with two boundary tori glued | homotopic in `M` / `A_* ≠ 1` on `ℤ²`; `⟨a,h⟩`, `⟨b,h⟩` not conjugate in `F₂×ℤ` | false | R02 |
| Conventions, nondegenerate essential maps (§6.1 sample) | closed hyperbolic; geodesic boundary with `(S¹×D², A)` of degree `k ≥ 2`; cusped | no `Φ` possible, pair excluded / boundary subgroups root-closed: `γᵏ` peripheral ⇒ `γ` peripheral | holds | none |
| §6.1 (sample) definition | Sol bundle; two trefoil exteriors; JSJ torus between hyperbolic pieces | `Σ₀ = T²×I`; `E₁' ⊔ E₂'`; `T×I` — each minimal with the enclosing property | holds | none |
| §6.3 (sample) embedded form | `X₁ = N(T)`, `X₂`, `X₃` shrunk trefoil exteriors | all three isotoped into `E₁' ⊔ E₂'` disjointly | holds | none |
| §6.6 (sample) | minimal position of JSJ torus and `S`; CFW10 lines 1949–1951 | annuli alternate sides ⇒ even count / source: "a pair" | holds | none |
| §1.2 (sample) | `∂`-compression of incompressible `S`; Hatcher Lemmas 1.10, 1.11 (lines 656, 681) | `χ` rises by 1; compressing disc of `S'` avoids the band ⇒ `S'` incompressible | holds | none |
| §1.3 (sample) Checks | `Σ(2,3,7)`; trefoil exterior; `T³` | `χ° = −1/42`; cabling annulus over arc separating cone points; coordinate torus, no boundary | holds | none |
| §1.4 products Check | `F × I`, `F` an annulus; `F` a disc | crossings even; 2 crossings ⇒ arc inessential by incompressibility of `F×0` / disc: `∂D²×{1/2}` fails the cone condition | holds | none |
| §1.5 (sample) definition | "homotopic rel boundary" against "as a map of pairs" | tracks of the boundary lie in `P` ⇒ equivalent | holds | none |
| §2.1 (sample), Lean Waldhausen | `T³` slices; unknot and trefoil tori in `S³` | parallel / null-homotopic, complements differ; Lean hypotheses exclude `S²`, one-sided | holds | none |
| §2.2 | twisted bundle over once-punctured Möbius band | curve bounding a Möbius band: annulus of degree 2, not parallel | holds | none |
| §2.3 | `K̃`; degree-3 annulus | index 2; index 3 not a boundary component | holds | none |
| §3.1 (sample), Lean gluing lemma | pin definitions of `IsSphereBoundsBall`, `IsIncompressible`; CFW10 Remark 3.21 (line 760) | `closure U = U ∪ range f`; innermost-disc argument needs only the stated hypotheses, `M` noncompact allowed | holds | none |
| §3.2, Lean `card_le_independentTorusNumber` | pin `IsJSJDecomposition`; Sol, `T³`, `Σ_g × S¹` | parallel pair ⇒ subfamily still a decomposition, contradiction; `m' = 1, 0, 0 ≤ m = 1, 1, 3g−3` | holds | none |
| §3.3 (sample) | `C = Σ_g × I` with caps; doubled `B ×~ I`; Agol Corollary 9.4 | closed surface in bounded Seifert space not horizontal ⇒ torus / circle bundle over `B` | holds | none |
| §4.1 (sample) | Hatcher 1.14, 1.16, 1.17, 1.18 (lines 837, 884, 915, 928); Nil manifold | exceptions match; `ℤ² ≤` Heisenberg meets the centre ⇒ horizontal torus needs `e = 0` | holds | none |
| §5.1 (sample) | `ℤ²` meeting or missing the fibre subgroup; `T³` sublattices | cyclic image in base group ⇒ vertical / rational plane transverse to fibre ⇒ covers horizontal torus | holds | none |
| §5.3 Checks | `S²(3,6,6)`, `(3,−1),(6,1),(6,1)` | `1/3+1/6+1/6 = 2/3 < 1`; `e = 0` | holds | none |
| §5.4 (sample), Lean Scott | `T³`, closed hyperbolic, `Σ_g × S¹` | both alternatives / vacuous / centre `ℤ` | holds | none |
| §6.5 centralizer theorem | Sol; hyperbolic cusped; two trefoil exteriors; AFW15 Theorem 3.1 (line 1097), Theorem 1.8 (line 385) | `C(g) = π₁(T)`; peripheral `ℤ²` in a collar; `π₁(T)` or `π₁(E₁)` | holds | R04 (Lean) |
| §7.1 (sample) | AFW15 Theorem 2.4 (lines 925–943), granny and square knots (line 916) | hypotheses match; (3) attributed to Waldhausen | holds | none |
| §7.3, Lean finiteness | pin `IsAtoroidal` on compact `M`; `T³` | no incompressible torus + not Seifert ⇒ `Σ = ∅` / `T³` excluded | holds | none |
| §8.1 (sample), §8.2 Lean Myers | Myers99 lines 376–386, 398–400; unknot, trefoil | definition and Lemma 5.2 match; unknot fails the incompressible peripheral torus | holds | none |
| §9.1 Lean Bonahon | pin `HeegaardSplitting` | both sides solid tori ⇒ torus collared on both sides ⇒ tame | holds | none |
| §9.2 (sample) | `(z, w) ↦ (z̄, w̄)` | `det = +1`; acts by `−1` on `ℤ/p`, `−1 ≠ 1` for `p ≥ 3` | holds | none |
| Centralizer headline | probe statement above | elaborates, `sorry` only | statable | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 2.1, 3.1, 3.2, 5.1, 5.2, 5.4 | GeometricTopology §§1.3, 3.3, 8.1, 8.2, 8.3, 8.3.1, 11.2 | yes (main) | yes | loop theorem, Kneser–Haken, hierarchies, patterns |
| 1.3, 1.5, 5.3, 7.3 | GeometricTopology §§7.2, 7.3, 8.4 | yes (main) | yes | Checks and Seifert surfaces |
| 1.4 | GeometricTopology §8.3.1 | yes (main) | yes | item 1: boundary patterns created by cutting along essential surfaces |
| 2.3 | GeometricTopology §§8.3, 8.3.1 | yes (main) | yes | §8.3 Haken hierarchy to balls; §8.3.1 item 1: hierarchies with boundary patterns and product pieces |
| 4.1 | GeometricTopology §8.4 | yes (main) | yes | essential surfaces of an irreducible Seifert fibred space are vertical or horizontal (Hatcher, Proposition 1.14, Lemmas 1.16–1.18) |
| 6.2 | GeometricTopology §8.3.1 | yes (main) | yes | item 1: collars and product regions created by cutting |
| 1.3, 6.5 | GeometricTopologyPartII §8.2 | yes (open head) | yes | interior comparison of atoroidality; not on main (R03) |
| 3.2, 4.1, 6.5, 6.6 | GeometricTopologyPartII §8.1 | yes (open head) | yes | JSJ theorem; not on main (R03) |
| 7.3 | GeometricTopologyPartII §8.3 | yes (open head) | yes | `π₀ Homeo ≅ Out(π₁)`; `T³`; not on main (R03) |
| 9.1 Check | GeometricTopologyPartII Layer 10 | yes (open head) | yes | lens spaces |
| 2.2, 2.3, 4.2, 4.3 | SeifertFiberedSpaces §§3.3, 3.4 | yes (open head) | yes | `∂ₕN` incompressible unless disc, `S²`, `P²`; `Mb ×~ I`; two fibrations of `K̃`; not on main (R03) |
| 3.3, 4.1, 5.3 | SeifertFiberedSpaces §§2.1, 3.1 | yes (open head) | yes | base orbifold; horizontal surfaces; not on main (R03) |
| 6.5 | SeifertFiberedSpaces §2.2 | yes (open head) | yes | fibre exact sequence; not on main (R03) |
| 2.1, 3.1, 6.5 | GraphsOfSpaces §§5.1, 5.3, 6.1, 6.2 | yes (main) | yes | `glueAlong`, `selfGlue`, tree of spaces |
| 3.1 | GraphManifolds §1.3 | yes (main) | yes | gluing along tori |
| 2.2, 9.1, 9.2 | GeometricTopology §§1.7, 1.7.2, 8.4, 9.1 | yes (main) | yes | |
| 7.1, 7.2 | GeometricTopology §§8.3.1, 8.4 | yes (main) | yes | items 2–3 of §8.3.1 |
| 9.2 Check | DiffeomorphismGroupsOfThreeManifolds §7.4 | yes (open head) | yes | generalized Smale conjecture |

- Source locators checked against the text this round: 17, all of which hold (Hatcher Lemmas 1.10, 1.11, 1.16, 1.17, 1.18, Proposition 1.14; Myers99 §5, Lemma 5.2, proof of Lemma 5.3; CFW10 Remark 3.21, Definition 4.4, Remark 4.21, §6.1.1; AFW15 Theorems 1.8, 2.4 and the Definition before 1.8; NS97 §4; Agol13 Corollary 9.4).
- Library declarations opened at the pin: `TauCeti.IsSphereBoundsBall`, `TauCeti.IsIncompressible`, `TauCeti.IsPeripheralTorus`, `TauCeti.IsAtoroidal`, `TauCeti.IsTorusDecomposition`, `TauCeti.IsJSJDecomposition`, `TauCeti.IsSeifertFibered`, `TauCeti.IsHakenSurfaceEmbedding`, `TauCeti.IsClosedHakenSurfaceEmbedding`, `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`, `TauCeti.HeegaardSplitting`; Mathlib `FundamentalGroup.fundamentalGroupMulEquivOfPath`.
- Cross-roadmap citations resolved: every cited section id found, 18 rows above over 6 roadmaps (3 on main, 3 at open heads); the statements used were reread.
- Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`; no upward or cyclic edge.
- Section check: 18 lines, all of the form "SeifertFiberedSpaces §x.y: no roadmap has that name" or the same for GeometricTopologyPartII (R03); no cycle, no held need, no section without needs.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10 theorems). The elaborated types of all 12 declarations were compared with the README; `IsIndependentTorusFamily` and `independentTorusNumber` keep only `[MetricSpace M]`, which they need no more than. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `exact?`) closes none of the 10.
- Downstream use: pared acylindricity of the complementary pieces (§6.3; PositivityOfUniversalPairings, ScalarCurvatureAndHyperbolicVolume, HyperbolizationOfHakenManifolds), 5 clauses: `Σ` → §6.1; frontier `P_C` → §4.2; pared → §1.5; pared acylindrical → §1.5 (not the consumers' notion: R01); annulus theorem in pattern form → §5.2.
- Downstream use: Scott's torus theorem and the Haken torus theorem (GeometrizationAndItsConsequences), 4 clauses each, all provided at the pins and stated in Lean. The centralizer theorem (same consumer), 4 clauses: closed Haken → pin; JSJ tori → `TauCeti.IsJSJDecomposition`; Seifert pieces → `TauCeti.IsSeifertFibered` on components; conjugation → Mathlib; not stated (R04).

Overlap check: read GeometrizationAndItsConsequences, SeifertFiberedSpaces, PositivityOfUniversalPairings, HyperbolizationOfHakenManifolds, ScalarCurvatureAndHyperbolicVolume (open), GraphManifolds, GeometricTopology (main). Pared manifolds: owner this roadmap; ScalarCurvatureAndHyperbolicVolume §0.1 restates them, saying where they belong, with Thurston's acylindricity (R01). The `I`-bundle theorem and characteristic submanifolds: this roadmap, as SeifertFiberedSpaces says. The JSJ theorem: GeometricTopology §8.5, proved in GeometricTopologyPartII §8.1. Nothing else shared.

Source independence: 13 passages compared with 6 sources (Hatcher, Myers99, CFW10, AFW15, NS97, Agol13); none shared beyond forced lists of hypotheses and two quoted phrases of 11 and 5 words; largest share CFW10, about 15 of 42 numbered locators; contents compared with CFW10 (§§2–6): independent.

Research link: Layer 6 and §§3.1–3.2 are the topological inputs of Calegari–Freedman–Walker (2010) on positivity of the universal pairing; Layers 5–7 are the Jaco–Shalen–Johannson theorems that Aschenbrenner–Friedl–Wilton (2015) use for centralizers; §3.3 serves Agol (2013), Corollary 9.4. Rests on the README and on CFW10, AFW15, Agol13.

Scope: mainstream mathematics — Jaco–Shalen, Mem. Amer. Math. Soc. 21 (1979); Johannson, Lecture Notes in Math. 761, Springer (1979); Scott, Amer. J. Math. 102 (1980); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Myers, Topology Appl. 49 (1993); Bonahon, Topology 22 (1983). Venues read in AFW15's bibliography and Myers99's references; no cited work is the pull request author's.

## Not verifiable

- Hempel, *3-Manifolds*, Theorem 10.5 (§2.3, flagged by the README): a book with no legal open copy.
- Jaco–Shalen, Mem. AMS 220, and Johannson, LNM 761 and LNM 722 (§§5.2, 5.3, 6.1–6.3, 7.1–7.3; the README flags their theorem numbers as unchecked): paywalled.
- Scott, Amer. J. Math. 102 (1980) (§§5.2, 5.4) and Waldhausen, Ann. of Math. 87 (1968), §5 (§2.1): JSTOR, paywalled.
- Feustel, Trans. AMS 217 (1976) (§5.3): the publisher's page refuses the request.
- Bonahon, Topology 22 (1983) (§§9.1–9.2) and Myers, Topology Appl. 49 (1993) (§§8.1–8.2, original numbering): Elsevier, paywalled; Myers' statements were read as recalled in arXiv:math/9901106.
- Morgan, in *The Smith Conjecture* (1984), §4 (§1.5): book chapter, paywalled.

## Source issues

- **Error** in CFW10 at Definition 4.4: the source says the characteristic submanifold is fixed by an atoroidal, acylindrical complement with fewest frontier components; it should keep the boundary-torus collars of Remark 4.21, which that rule deletes (figure-eight exterior: the empty set wins); affects a stated result.
- **Gap** in CFW10 at §6.1.1: the source says each JSJ torus of the glued manifold is a component of `S` or meets `S` in two essential circles; it should also allow tori disjoint from `S` in the interior of a side, and any even number of circles; affects the proof.
- **Misprint** in Myers99 at the proof of Lemma 5.3, p. 13: the source recalls the 1993 Theorem 1.1 for any compact properly embedded 1-manifold meeting sphere components twice; it should require the 1-manifold nonempty (the empty one in `S³` has non-excellent exterior); affects nothing.

## For the human reviewers

- R03: the README cites SeifertFiberedSpaces and GeometricTopologyPartII, both open pull requests by the same author that the description lists as merging first. Whether to wait for them or to have the statements moved into this roadmap is a maintainer's choice.
