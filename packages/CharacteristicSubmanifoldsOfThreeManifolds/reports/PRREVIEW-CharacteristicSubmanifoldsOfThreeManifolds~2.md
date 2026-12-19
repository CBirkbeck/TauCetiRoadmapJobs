# Review of CharacteristicSubmanifoldsOfThreeManifolds (pull request #7202 at 405f750)
**Verdict:** needs changes

**Summary.** Changes are needed for two errors in Layer 6, the core of the roadmap. First, the definition of an essential map of a JS pair has no nondegeneracy clause. Under it, a π₁-injective solid torus in a closed hyperbolic Haken manifold is essential, so the characteristic submanifold of §6.1 does not exist and the enclosing theorem of §6.3 is false. Second, §4.2 forbids two components of Σ to meet, so a product region between two adjacent Seifert components lies in the complement of Σ. That contradicts the claims that every complementary piece is simple and pared acylindrical (§§6.2–6.4, the Summary), which PositivityOfUniversalPairings consumes. There are two further findings: two headline theorems are statable at the pins but neither stated in `Suggested.lean` nor named in its docstring, and the usefulness criterion of §1.4 lacks an irreducibility hypothesis. There are also three small corrections and three format notes. Nothing is left for a human to decide.

## R01 (P1) — As defined, an essential map of a JS pair includes degenerate maps, so the characteristic submanifold of §6.1 does not exist and the enclosing theorem of §6.3 is false

Section 6.1 defines Σ by the enclosing property for every essential map of a JS pair, and §6.3 proves that property, so both stand or fall with the definition of an essential map. The Conventions (Essential maps, lines 117–122) call a map of a JS pair *essential* when "its restriction to each component of `X` is injective on `π₁` and no such restriction is homotopic, as an admissible map of pairs, into `∂M`". There is no nondegeneracy clause. Take a closed hyperbolic Haken `M`. The Seifert JS pair `(S¹ × D², ∅)` (§4.2 allows `Φ = ∅`, which closed `M` needs) maps by sending the core to a closed geodesic. This map is π₁-injective because `π₁(M)` is torsion-free, and it cannot be homotopic into `∂M = ∅`, so it is essential. But Σ is empty there: by §6.5 its frontier tori are the JSJ tori, of which there are none, and `M` is not Seifert fibred. So the map is not homotopic into Σ. The same happens for the roadmap's own Check in §6.2 (a hyperbolic `M` with totally geodesic boundary has empty Σ, lines 738–739). There, either such a solid torus, or the `I`-pair `(D² × [0, 1], D² × {0, 1})` sent along an essential arc, is essential and cannot be homotoped into Σ. The README knows the exclusion: §6.5 restates AFW Theorem 1.8, which excludes `S¹ × D²` and `S¹ × S²` (AFW12 line 387).

The smallest repair is to add the nondegeneracy condition of Jaco–Shalen or Johannson to the Conventions, with its locator, and to check that §6.1 and §6.3 then use it. The condition must at least exclude 3-balls, `I`-bundles over a disc, and solid tori or `S¹ × S²` with `Φ = ∅`. Alternatively, restrict §§6.1 and 6.3 to the maps AFW Theorem 1.8 allows, and state the boundary-pattern form separately.

## R02 (P2) — By §4.2, two adjacent Seifert components of Σ cannot meet, so a product region between them lies in the complement, against §§6.2–6.4 and the Summary

Several statements assert that the complement of Σ consists of simple pieces:

- the Summary (line 11) says its pieces are atoroidal and acylindrical;
- §6.2 (lines 729–730) says "any two frontier components of `Σ` that are parallel in `M` arise this way", that is, through a product component of Σ;
- §6.4 (line 820) says "the complement of `Σ` is a union of simple pieces (§6.2)";
- §6.3 (lines 778–788) proves that every component of the complement is pared acylindrical relative to its frontier.

PositivityOfUniversalPairings cites §6.3 for exactly this property.

Take the roadmap's own manifold from the Check in §6.5: two trefoil exteriors glued along `T` with fibres not matched. Its two Seifert pieces are components of Σ. An essential JS pair has no two components meeting (§4.2, lines 521–522), so Σ is the two pieces shrunk apart, and the complement is `C = T² × [0, 1]`. This `C` is a Seifert JS pair, so it is not simple. Its two frontier tori are parallel through `C`, not through a component of Σ. And `(C, T² × {0, 1})` is not pared: the annulus `c × [0, 1]` joins two components of `P_C`, so §1.5's annulus condition fails. Neumann–Swarup §4 (p. 36; NS97 lines 541–546) describes Jaco–Shalen's Σ in exactly this way: where two fibred parts meet along a torus or annulus, the thickened `T² × I` or `A × I` goes into `M − Σ`. The same happens along annuli in §6.4's bounded setting.

The repair is to say in §6.2 that the complement consists of simple pieces and of product regions `T² × [0, 1]` or `A × [0, 1]` between two components of Σ, following Neumann–Swarup §4. The parallel-frontier sentence of §6.2 should then allow parallelism through such a product. The claims of §6.3, of §6.4 and of the Summary should be stated for the simple pieces only. Alternatively, let Seifert components meet along such tori and annuli and drop the disjointness clause of §4.2; but then §6.2's "essential frontier" must be redefined.

## R03 (P2) — Two headline theorems are statable at the pins but are neither stated in `Suggested.lean` nor named in its docstring

The Summary lists the torus theorem for Haken manifolds (first bullet, §5.3) and Waldhausen's isotopy of homotopic surfaces (third bullet, §2.1) as headlines. Their closed cases need only carriers the file already imports: the closed Haken predicate, `TauCeti.IsSeifertFibered`, `TauCeti.IsIncompressible`, `TauCeti.IsBicollared` and `TauCeti.AmbientIsotopy`. Neither is in the file. The module docstring lists what is not stated, and neither of them is on that list. The following elaborates against `Suggested.lean`'s imports, with `sorry` as the only warning, in the file's `Tori` section context:

```lean
example (hM : IsPossiblyNonorientableClosedHakenThreeManifold M) (f : C(Circle × Circle, M))
    (hf : ∀ s, Injective (FundamentalGroup.map f s)) :
    (∃ S : C(Circle × Circle, M), IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ S ∧
        IsIncompressible S) ∨ IsSeifertFibered M := sorry
example (hM : IsSphereBoundsBall M) {S : Type u} [TopologicalSpace S]
    [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S] [CompactSpace S] [ConnectedSpace S]
    (hπ : ∃ s : S, Infinite (FundamentalGroup S s)) (f g : C(S, M)) (hf : IsBicollared f)
    (hg : IsBicollared g) (hfi : IsIncompressible f) (hgi : IsIncompressible g)
    (hfg : f.Homotopic g) : ∃ Φ : AmbientIsotopy M, Φ.final '' range f = range g := sorry
```

The repair is to state both, with the hypotheses of §5.3 and of Waldhausen §5, as the roadmap's theorems. The centralizer theorem of §6.5 (a headline in the Summary) is in the same position. It should either be stated for closed Haken `M`, or named in the docstring with the carrier it lacks.

## R04 (P2) — The usefulness criterion of §1.4 needs an irreducibility hypothesis

Section 1.4 (lines 227–228) states that, for `M ≠ B³`, the complete pattern of `∂M` is useful exactly when `∂M` is incompressible. Take `M = T³` minus an open ball. The complete pattern `{∂M}` has no pattern curves, and every properly embedded disc has its boundary on the sphere `∂M`, where the boundary bounds a disc. So the pattern is useful. But `∂M` is a sphere, which the Conventions exclude from incompressibility. For irreducible `M ≠ B³` there is no sphere boundary component, and the equivalence holds. The repair is to add "irreducible", which is Johannson's standing hypothesis.

## C01 — The vertical surfaces over arcs in §2.2 are discs, not annuli

The preimage of an arc under an `I`-bundle map is a square `α × I`. So "an essential annulus … is vertical, over an essential two-sided curve or an essential arc of `B`" (lines 310–311) has an alternative that never yields an annulus. The Check on `P × [0, 1]` (lines 316–317) calls these three squares "vertical annuli". The repair is to drop "or an essential arc" from the statement and to say "vertical squares (discs)" in the Check, which is otherwise right.

## C02 — "Agol's Corollary 9.4" in §3.3 has no entry in the References

Line 463 attributes the union lemma to the proof of Agol's Corollary 9.4, but no Agol paper is listed, so a reader cannot find the corollary. Either add the entry (the paper and its version), or cite it through TamenessAndTheCoveringTheorem by section.

## C03 — The pull request description omits a supplier

The sentence "It builds on GeometricTopology Layer 8, GeometricTopologyPartII (#3784) Layer 8, SeifertFiberedSpaces (#7165), GraphManifolds and GraphsOfSpaces." omits DiffeomorphismGroupsOfThreeManifolds. The README cites its §7.4 in a Check of §9.2, and the description's own dependency list names it. Would read: "…, GraphManifolds, GraphsOfSpaces and, for one Check, DiffeomorphismGroupsOfThreeManifolds (#4019) §7.4."

## N01 — Pull request numbers and process wording in the README

The downstream consumers, scope and supplier sections write pull request numbers (lines 1104, 1113, 1139, 1147) and lines such as "Open pull request #3784." (lines 1182, 1190, 1207). Cite the roadmaps by name and section only.

## N02 — A 21-word sentence of CFW Definition 4.4 is quoted verbatim in §6.4

Lines 836–838 quote the sentence that §6.4 corrects. The point stands without the quotation; paraphrasing it would keep the README in its own words.

## N03 — Two declarations of `Suggested.lean` are not named in the README

`isSphereBoundsBall_and_isIncompressible_of_separating` (the gluing lemma, §3.1) and `IsIndependentTorusFamily` (§3.2) appear nowhere in the README. A reader of §3.1 cannot tell that the gluing lemma is stated in Lean. Name them where §§3.1–3.2 refer to `Suggested.lean`.

## Questions for the author

- In the four-circle Check of §6.6, each annulus of `T ∩ A` is shown essential from the side of the Seifert piece over a rectangle, which carries at least two cone points. What prevents it from being `∂`-parallel through the JSJ piece on the other side of `T`, which would let an isotopy remove two circles? The Check does not specify that piece, and I could not settle it.

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
|---|---|---|---|---|
| Conventions, essential maps; §§6.1, 6.3 | closed hyperbolic Haken `M`, `(S¹×D², ∅)` around a geodesic; geodesic-boundary `M`, `I`-pair over a disc | map π₁-injective, `∂M = ∅` ⇒ "essential" / Σ = ∅ by §6.5 and §6.2's Check | false | R01 |
| §§6.2–6.4 complement, Summary line 11 | §6.5's `E₁ ∪_T E₂`; NS97 §4 | complement `T²×[0,1]`, two frontier tori parallel through it / `c×[0,1]` joins two components of `P_C`: not pared, not simple | false | R02 |
| §1.4 useful ⇔ incompressible | `T³` minus a ball; `S²×[0,1]` | no pattern curves, every disc boundary bounds on `S²` ⇒ useful / `∂M` a sphere, not incompressible | fails | R04 |
| §1.4 cube Check | corner disc; disc crossing one edge twice | 3 pairwise-adjacent faces meet at a corner ⇒ triod; 2 crossings lie on one edge ⇒ arc | holds | none |
| §1.1 (sample) Check | core winding `p` on `∂(S¹×D²)`; meridian annulus | `p·[core] ≠ 0` ⇒ π₁-injective / meridian core ↦ 0 ⇒ compresses | holds | none |
| §1.2 (sample) Checks | `c×[0,1] ⊂ T²×[0,1]`; slope `(p,q)`, `q ≥ 2` | ends in different components ⇒ not ∂-parallel; `gcd = 1`, `q ≥ 2` ⇒ `p ≠ 0`, nontrivial | holds | none |
| §1.3 (sample) `Σ(2,3,7)` Check | base `S²(2,3,7)` | `χ° = 2−1/2−2/3−6/7 = −1/42 < 0`; `⟨h, g⟩ ≅ ℤ²` since `g` maps to infinite order | holds | none |
| §1.5 Check `P` must contain tori | `(T²×I, ∅)`, `(T²×I, ∂)` | ℤ² not peripheral to ∅ / `c×I` joins two components of `P` | holds | none |
| §2.2 (sample) | preimage of an arc | `α×I`, `χ = 1` (disc) / annulus has `χ = 0` | mislabel | C01 |
| §2.3 Checks | degree-3 annulus in `∂(S¹×D²)`; `K̃` | index `[ℤ:3ℤ] = 3 > 2`; `[⟨a,b⟩ : ⟨a,b²⟩] = 2` | holds | none |
| §3.1 (sample) Lean gluing lemma | `M = T²×ℝ`, halves `U`, `V` | hypotheses hold / conclusion holds; `S²`, `P²` excluded by infinite `π₁`; CFW08 Remark 3.21 matches (line 760) | holds | none |
| §3.2 Lean bound and `m' ≤ m` | `T³`, `Σ₂×S¹`, Anosov bundle | `m = 1, 3, 1`; `m' = 0, 0, 1`; minimal JSJ family has no parallel pair (removing one keeps pieces homeomorphic) | holds | none |
| §3.3 Check doubled `B ×~ I` | `χ(B) = 1−g` | `χ(∂) = 2−2g`, genus `g`; double is the circle bundle over `B`, Seifert fibred | holds | none |
| §4.1 (sample) Check | base `S²(2,3,6)` | `χ° = 2−1/2−2/3−5/6 = 0`, `e = 0` ⇒ horizontal torus | holds | none |
| §4.2 (sample) degree Check | `k = 1`, `w = 1` | `V ≅ A×I`, frontier ∂-parallel / CFW08 p. 23 "degree at least 2" (line 1022) | holds | none |
| §4.3 `K̃` and solid tori | CFW08 Conventions 4.14–4.16 (lines 1025–1054) | two degree-2 cases and insulated `K̃` match README | holds | none |
| §5.2 (sample) | geodesic-boundary `M` | no nontrivial element conjugate into two boundary subgroups ⇒ no essential annulus | holds | none |
| §5.3 (sample) Seifert-alternative Check | `S²(3,6,6)`, `(3,−1),(6,1),(6,1)` | `χ° = −1/3`; `e = −1/3+1/6+1/6 = 0` ⇒ horizontal genus ≥ 2, no incompressible torus | holds | none |
| §5.3 parallel-annuli Check | genus-2 `∂M`, `P₁ ∪ P₂` | `∂M∖P` = annulus + twice-punctured torus, `χ: −2 = 0 + (−2)`; annulus joins two components of `P` | holds | none |
| §5.4 (sample) Lean Scott | `T³`, closed hyperbolic, `Σ(2,3,7)` | both alternatives / no ℤ² (vacuous) / centre `⟨h⟩ ≅ ℤ` normal cyclic | holds | none |
| §6.4 CFW minimal-frontier Check | figure-eight exterior | `Σ_CFW` has 1 frontier torus / `∅` has 0, complement atoroidal and acylindrical; CFW08 lines 918–920 vs 1157–1159 | holds | none |
| §6.5 centralizer Check | `E₁ ∪_T E₂` | `g ∈ π₁T` not a fibre power: `C(g) = π₁T`; `C(h₁) = π₁E₁` (h₁ not a fibre of `E₂`); AFW12 Theorem 3.1 (lines 1097–1108) | holds | none |
| §6.6 (sample) | CFW08 §6.1.1 (line 1950) | "a pair of essential circles" / README: any even number; parity: annuli alternate sides | parity holds | question |
| §7.3 (sample) Lean Out finite | closed hyperbolic Haken; `T³` | `Out = Isom` finite (Mostow) / `T³` excluded by `IsAtoroidal` | holds | none |
| §8.1 (sample) | Myers99 §5 p. 12 (lines 376–386) | definition and Lemma 5.2 match; trefoil exterior has cabling annulus; unknot exterior boundary compresses | holds | none |
| §8.2 Lean Myers | `M = S³`, constant loop | figure-eight knot works; no irreducibility of `M` needed (Myers99 line 398) | holds | none |
| §9.1 Lean Bonahon | `p = 1, 2`; `L(5,1)`, `L(5,2)` | `S³` (Waldhausen), `RP³`; `2 ≢ ±1, ±3 (mod 5)` ⇒ not homeomorphic | holds | none |
| §9.2 (sample) conjugation Check | `(z,w) ↦ (z̄,w̄)` | `det diag(1,−1,1,−1) = +1`; `c g c⁻¹ = g⁻¹`; `−1 ≠ 1` in `ℤ/p`, `p ≥ 3` | holds | none |
| Missing headlines | Haken torus theorem, Waldhausen surfaces | probe statements elaborate, `sorry` only | statable | R03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §§8.1, 8.2, 8.3 | yes (main) | yes | loop theorem; Hatcher's definition in 8.2 |
| 1.2 | GeometricTopology §§8.3, 8.3.1, 11.2 | yes | yes | 8.3.1 item 1: normal surfaces with patterns |
| 1.3 | GeometricTopology §§7.3, 8.3.1, 8.4 | yes | yes | |
| 1.3 | GeometricTopologyPartII §8.2 | yes (open head) | yes | interior-atoroidality comparison |
| 1.4, 6.2, 7.1 | GeometricTopology §8.3.1 | yes | yes | items 1–3 |
| 1.5 | GeometricTopology §7.3 | yes | yes | Check only |
| 2.1 | GeometricTopology §§3.3, 8.3, 8.3.1 | yes | yes | |
| 2.1 | GraphsOfSpaces §6.1 | yes (main) | yes | splitting |
| 2.2 | SeifertFiberedSpaces §3.3 | yes (open head) | yes | `∂ₕN` incompressible unless disc, `S²`, `P²` |
| 2.2 | GeometricTopology §1.7 | yes | yes | |
| 2.3 | GeometricTopology §§8.3, 8.3.1; SeifertFiberedSpaces §3.3 | yes | yes | |
| 3.1 | GraphsOfSpaces §§5.1, 6.1, 6.2 | yes | yes | `glueAlong`, `selfGlue`, HNN |
| 3.1 | GraphManifolds §1.3 | yes (main) | yes | |
| 3.1 | GeometricTopology §§1.3, 8.1, 8.2 | yes | yes | §8.5's glued-trefoil Check exists |
| 3.2 | GeometricTopology §§8.2, 8.3.1, 11.2 | yes | yes | Kneser–Haken, Hatcher Proposition 1.7 |
| 3.2, 4.1, 6.6 | GeometricTopologyPartII §8.1 | yes | yes | JSJ theorem |
| 3.3, 5.3 | SeifertFiberedSpaces §3.1 | yes | yes | horizontal surfaces, `e = 0` |
| 3.3, 4.1, 5.1, 5.3, 7.2, 9.1 | GeometricTopology §8.4 | yes | yes | vertical and horizontal surfaces |
| 4.1 | SeifertFiberedSpaces §§2.1, 3.1, 3.4 | yes | yes | |
| 4.2, 4.3 | SeifertFiberedSpaces §§3.3, 3.4 | yes | yes | `Mb ×~ I = M(0,1;1/2)`; two fibrations of `K̃` |
| 5.1, 5.2, 5.4 | GeometricTopology §§8.1, 8.2, 8.3, 8.3.1 | yes | yes | |
| 5.3, 7.3 | GeometricTopology §7.2 | yes | yes | Checks only |
| 6.5 | GeometricTopologyPartII §§8.1–8.2 | yes | yes | |
| 6.5 | GraphsOfSpaces §§5.3, 6.2 | yes | yes | tree of spaces |
| 6.5 | SeifertFiberedSpaces §2.2 | yes | yes | fibre exact sequence |
| 7.3 | GeometricTopologyPartII §8.3 | yes | yes | `π₀ Homeo ≅ Out`, `GL₃(ℤ)` |
| 8.2 | GeometricTopology §§1.3, 11.2 | yes | yes | |
| 9.1 | GeometricTopology §9.1 | yes | yes | Waldhausen for `S³` |
| 9.1 Check | GeometricTopologyPartII Layer 10 | yes | yes | lens space classification |
| 9.2 | GeometricTopology §§1.7.2, 9.1 | yes | yes | |
| 9.2 Check | DiffeomorphismGroupsOfThreeManifolds §7.4 | yes (open head) | yes | generalized Smale conjecture |
| Conventions | GraphManifolds Conventions 1, 5; SeifertFiberedSpaces §2.1, Conventions | yes | yes | |

- Source locators checked against the text: 22, all of which hold. These are CFW08 Remark 3.21, Definitions 4.2, 4.4, 4.20, Theorem 4.5, Remarks 4.7 and 4.21, Conventions 4.14–4.18, §4.2 "degree", the paragraph before Convention 4.16, and §6.1.1. Also AFW12 Theorems 1.7, 1.8, 2.4 (with Corollary 7.5 and Johannson Corollary 29.3 as it cites them), Theorem 3.1 and its Remark, Proposition 1.9, the Definition before Theorem 1.8, and §2.2. Also Myers99 §5, Lemma 5.2, and the proof of Lemma 5.3. Venues of the rest were checked through AFW12's bibliography and DOI resolution.
- Library declarations opened at the pin: `TauCeti.IsSphereBoundsBall` (Geometry/Manifold/Irreducible.lean), `TauCeti.IsIncompressible` (AlgebraicTopology/FundamentalGroup/Incompressible.lean), `TauCeti.IsPeripheralTorus`, `TauCeti.IsAtoroidal`, `TauCeti.IsTorusDecomposition`, `TauCeti.IsJSJDecomposition`, `TauCeti.JSJTheorem` (LowDimTopology/JSJDecomposition.lean), `TauCeti.IsSeifertFibration`, `TauCeti.IsSeifertFibered` (LowDimTopology/SeifertFibration.lean), `TauCeti.IsLocallyFlat` (Geometry/Manifold/LocallyFlat/Basic.lean), `TauCeti.IsBicollared` (Geometry/Manifold/LocallyFlat/Bicollar.lean), `TauCeti.IsHakenSurfaceEmbedding` and `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (Geometry/Manifold/Haken.lean), `TauCeti.HeegaardSplitting` (LowDimTopology/Heegaard/Splitting.lean), `TauCeti.LensSpace` (AlgebraicTopology/UniversalCover/LensSpace/Basic.lean), `TauCeti.AmbientIsotopy` (Topology/Homotopy/Isotopy/Basic.lean).
- Cross-roadmap citations resolved: 32 rows above, across 6 roadmaps. GeometricTopology, GraphManifolds and GraphsOfSpaces are on main; GeometricTopologyPartII, SeifertFiberedSpaces and DiffeomorphismGroupsOfThreeManifolds were read at their open heads. None is missing or misstated.
- Dependency check: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`. There is no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates; the only warnings are `sorry`. `#check @name` over all 9 declarations matches the README statements. `IsIndependentTorusFamily` and `independentTorusNumber` keep only `[MetricSpace M]`, which is harmless because both make sense on any metric space and every theorem carries the full binders. The one-tactic probe finds no padding: every sorried theorem is a deep result and none restates a definition.
- Downstream use: CFW Theorem 4.5 in §6.4's form (PositivityOfUniversalPairings), 7 clauses: compact orientable irreducible `M` → Conventions with `TauCeti.IsSphereBoundsBall`; incompressible boundary → Conventions with §1.1; Seifert and `I`-bundle pieces → §4.2 with SeifertFiberedSpaces §3.3; essential frontier → §1.2; existence → §6.1 (broken by R01); uniqueness → §6.2; complement atoroidal and acylindrical → §§6.2, 6.4 (broken by R02).
- Downstream use: pared acylindricity of the complementary pieces (§6.3; consumed by PositivityOfUniversalPairings, ScalarCurvatureAndHyperbolicVolume, HyperbolizationOfHakenManifolds), 5 clauses: Σ → §6.1; frontier `P_C` → §4.2; pared and pared acylindrical → §1.5; simplicity → §6.2 (broken by R02 for product pieces); annulus theorem in pattern form → §5.2.
- Downstream use: Scott's torus theorem (GeometrizationAndItsConsequences), 4 clauses: closed orientable irreducible `M` → the `TauCeti.JSJTheorem` package with `TauCeti.IsSphereBoundsBall`; `ℤ² ≤ π₁` → Mathlib `Subgroup`, `MulEquiv`; incompressible torus → `TauCeti.IsIncompressible`, `TauCeti.IsLocallyFlat`; cyclic normal subgroup → Mathlib `Subgroup.Normal`, `IsCyclic`. All are provided and stated in Lean.

Overlap check: read GeometrizationAndItsConsequences, SeifertFiberedSpaces, PositivityOfUniversalPairings, HyperbolizationOfHakenManifolds and TamenessAndTheCoveringTheorem (open), and GraphManifolds, GeometricTopology and SurfaceBundlesAndMappingClassGroupsOfSpheres (main). Nothing is shared. The general torus theorem and the non-Haken centralizer theorem are owned by GeometrizationAndItsConsequences. Base orbifolds, `I`-bundles, `K̃` and the Haken Seifert fibre space theorem are owned by SeifertFiberedSpaces. The JSJ theorem is stated in GeometricTopology §8.5 and proved in GeometricTopologyPartII §8.1. Every one of these roadmaps cites this one for the objects it owns.

Source independence: 16 passages compared with 4 sources (CFW08, AFW12, Myers99, NS97). None is shared beyond forced definitions and formulas, except a 21-word attributed quotation (N02). The largest share is CFW08, 23 of about 53 numbered source locators. Contents compared with CFW08 (§§2–6: universal pairings, prime decomposition, Seifert fibred factors, hyperbolic factors, assembly): independent.

Research link: Layer 6's relative characteristic submanifold, the gluing lemma and the count of independent tori are the topological inputs of Calegari–Freedman–Walker's positivity of the universal pairing (2010). Layers 5–7 are the Jaco–Shalen–Johannson theorems that AFW (2015) use for centralizers and the enclosing property. Myers' excellent 1-manifolds (1993) are used in Myers (1999). The README's motivation and CFW08 and AFW12 support this.

Scope: mainstream mathematics — Jaco–Shalen, Mem. Amer. Math. Soc. 21 (1979) no. 220; Johannson, Lecture Notes in Math. 761, Springer (1979); Scott, Amer. J. Math. 102 (1980); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Myers, Topology Appl. 49 (1993); Bonahon, Topology 22 (1983). Venues verified through AFW12's bibliography, Myers99's reference list and DOI resolution. No cited work is by the pull request's author.

## Not verifiable

- Hatcher, *Notes on Basic 3-Manifold Topology* (Lemmas 1.10, 1.11, 1.16–1.18, Propositions 1.7, 1.14): the author's pages at Cornell return 404 for every URL tried.
- Hempel, *3-Manifolds*, Theorem 10.5 (§2.3, flagged by the README): a book with no legal open copy.
- Jaco–Shalen, Mem. AMS 220, and Johannson, LNM 761 and LNM 722 (§§5.2, 5.3, 6.1–6.3, 7.1–7.3; the theorem numbers are flagged by the README): paywalled.
- Scott, Amer. J. Math. 102 (1980) (§§5.2, 5.4): JSTOR, paywalled.
- Feustel, Trans. AMS 217 (1976) (§5.3): the publisher's page refused the request (HTTP 403).
- Waldhausen, Ann. of Math. 87 (1968), §5 (§2.1): JSTOR, paywalled.
- Bonahon, Topology 22 (1983) (§§9.1–9.2) and Myers, Topology Appl. 49 (1993) (§§8.1–8.2, original numbering): Elsevier, paywalled.
- Morgan, in *The Smith Conjecture* (1984), §4 (§1.5): book chapter, paywalled.

Automatic checks set aside as false positives: the listing of elaborated signatures read the word "lemma" in the module docstring ("the union lemma of §3.3") as a declaration named `of`, and reported an unknown identifier for it.

## Source issues

- **Error** in CFW08 at Definition 4.4, p. 20: the source says the characteristic submanifold is fixed by an atoroidal, acylindrical complement with fewest frontier components; it should keep the boundary-torus collars of Remark 4.21, which that rule deletes (figure-eight exterior: the empty set wins); affects a stated result.
- **Misprint** in Myers99 at the proof of Lemma 5.3, p. 13: the source recalls the 1993 Theorem 1.1 for any compact properly embedded 1-manifold meeting sphere components twice; it should require the 1-manifold nonempty (the empty one in `S³` has non-excellent exterior); affects nothing.

## For the human reviewers

- none
