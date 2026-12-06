# Review of GeometricTopology (pull request #3799 at fb23ae8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 560 changed lines since `d1266a8`. Every added or changed passage of 9.1–9.4, the three new `Suggested.lean` theorems (which elaborate cleanly), the new suppliers and the sections the change relies on were checked against Scharlemann's survey, Hatcher's pants paper and the pinned Tau Ceti, and changes are needed. Mathematically, items 3 of 9.1.1 and 9.1.2 fail for compression bodies with sphere components, the last sentence of 9.4 item 4 is false as written, and the A-move of 9.3 item 6 lacks an essentiality hypothesis; in the plan, GraphsOfSpaces, which is not on main, is named as a supplier (P1), TeichmullerGeometry becomes a supplier of a roadmap it consumes, and 9.3 item 4 restates ComplexCurveModuli §0.1e. There are seven small corrections, two format notes and one question for the author, and one point on unreadable sources is left to the human reviewers.

## R01 (P1) — This revision of a roadmap on main names GraphsOfSpaces, which is not on main, as a supplier

GeometricTopology is on main, so it may consume only Mathlib, Tau Ceti and roadmaps on main. While this edge stands, the pull request cannot merge before GraphsOfSpaces does. Meanwhile 9.1.2 item 5, and through it 9.1.2 item 6 and 9.4 items 2 and 4, rest on a plan that is still open. `TauCetiRoadmap/GraphsOfSpaces` exists only at the head of its open pull request, not on main. The README consumes its §6.1 in 9.1.2 item 5 (lines 9051–9055), in the *Needs* of 9.1.2 (line 9084) and 9.4 (line 9391), in the Layer 9 dependencies (line 9424), in the build paragraph (lines 113–114), in Scope and ownership (line 10597, "consumed by Layer 9.1.2") and under `### From TauCetiRoadmap.GraphsOfSpaces` (line 11258). The dependency check reports this as the one upward edge of the README.

The smallest change is to make the decomposition a target of 9.1.2 item 5 itself. For a compression body cut along a disc system, `π₁(C, x)` is the free product of the `π₁(C_v)` with a free group of rank `b₁(Γ_Δ)`. Prove it one disc at a time by van Kampen: Tau Ceti's `TauCeti.isPushout_fundamentalGroup` for a separating disc, and `TauCeti.isPushout_fundamentalGroupoidOn` for a nonseparating one, where the cover's intersection has two components. Then read the result as a `TauCeti.GraphOfGroups` with trivial edge groups through `TauCeti.GraphOfGroups.π₁Tree.equivPushoutI` and `TauCeti.GraphOfGroups.π₁Tree.equivHNNExtension`. Then drop GraphsOfSpaces from those *Needs* lines, the dependencies, the build paragraph and the supplier contracts. A pointer in Scope and ownership, without "consumed by", may stay.

## R02 (P2) — Items 3 of 9.1.1 and 9.1.2 fail for compression bodies whose negative boundary has sphere components, which the definition admits

The definition (line 8935) allows `∂₋C` to have sphere components, while a meridian disc must have essential boundary (9.1.2). Two claims are then false for such `C`: that "the cores of the `2`-handles are meridian discs" (9.1.1 item 3, lines 8951–8952), and that "The cocores of the `1`-handles of any handle presentation form a complete disc system" (9.1.2 item 3, line 9037). An implementer cannot prove either, and 9.1.2's complete systems need not exist.

Take `C = (S² ⊔ S²) × [0, 1]` with one `1`-handle joining the two tops. Then `k = 2`, `h = 0`, `n = 1`, and item 1 gives genus `0 + 1 − 2 + 1 = 0`, so `∂₊C = S²`. The boundary of the cocore bounds a disc in `S²`, so the cocore is not a meridian disc. Since `S²` carries no essential curve, the only disc system is the empty one, which leaves `C` itself, neither a ball nor a product `F × [0, 1]`: `C` has no complete system. The same happens with `S² ⊔ T²` joined by one handle, where the cocore's boundary bounds a disc on the sphere side of `∂₊C ≅ T²`. Scharlemann §2.2 avoids this by calling every `2`-handle core a meridian disk, with no essentiality condition (scharlemann2002 lines 134–142).

Either add "when no component of `∂₋C` is a sphere" to the two claims (this covers handlebodies and positive-genus products, the cases used later), or follow Scharlemann and drop essentiality for cores and cocores, keeping it where 9.1.2 items 4 and 6 use it.

## R03 (P2) — The last sentence of 9.4 item 4 says every pants decomposition of `S_k` adapted to `Δ` arises by item 3, which is false

The sentence reads "Every pants decomposition of the trivial surface adapted to `Δ` arises as the `k = 0` case, and those of `S_k` arise from them by item 3" (lines 9370–9371). Read with its parallel subject, it claims that every adapted pants decomposition of `S_k` contains the curves `c₀`, `d`, `m` that item 3 adds.

Take `g = 2`, `Δ = ∅` (a finite family, hence a disc system) and `k = 1`, so `S₁` has genus `3`. A pants decomposition of `S₁` with dual graph `K₄` exists: `K₄` is trivalent, with 4 vertices, 6 edges, no bridge and `b₁ = 3`. All its cuffs are nonseparating, whereas item 3's `c₀` separates `S₁`, cutting off the one-holed torus of the new handle. So this decomposition does not arise by item 3. The repair is to write "and the decompositions of `S_k` constructed here arise from them by item 3".

## R04 (P2) — The moves of 9.3 item 6 need `γ` to be essential: as stated, the replacement need not give a pants decomposition

The item says "replacing a cuff `β` of `P` by a curve `γ` disjoint from the other cuffs and meeting `β` transversely … in two points (an A-move, type `(0, 4)`) gives a pants decomposition" (lines 9279–9282). By 9.3's own definition, a curve is any smooth embedded circle. Now take a small circle around a point of `β` that crosses `β` twice. It is disjoint from the other cuffs and bounds a disc, so replacing `β` by it does not give a multicurve. The same happens for a circle parallel to a boundary circle of the `(0, 4)` piece, pushed across `β`. The one-point case is sound: a curve meeting `β` once transversely is nonseparating, hence essential. Hatcher's introduction phrases the A-move in the same way (Source issues).

Write "an essential curve `γ` … meeting `β` transversely in two points and not isotopic into the boundary of that component", or "meeting `β` minimally"; the pants graph's edges then follow.

## R05 (P2) — Layer 9.3 makes TeichmullerGeometry a supplier of a roadmap that TeichmullerGeometry itself consumes

Supply between the two roadmaps now runs in both directions, against the single direction of supply. Any later revision of TeichmullerGeometry §5.5 that touches a section of Layer 9 would close a cycle. TeichmullerGeometry's *Needs* lines cite GeometricTopology nine times, and §5.5 itself needs GeometricTopology Layer 3.4 and Layer 11.2.1 items 2 and 5. This README lists TeichmullerGeometry among its consumers (lines 10232 and 10576). The change makes TeichmullerGeometry §5.5 a supplier: in 9.3 item 7 and its *Needs* (lines 9299, 9320), in the Layer 9 dependencies (line 9426) and under `### From TauCetiRoadmap.TeichmullerGeometry` (line 11276). None of the README's other suppliers consumes it.

Move the target down instead. State the bigon criterion in 9.3 item 7 for every compact orientable surface, closed ones included; the item already plans the bounded case "by the same route through the universal cover". Then drop the TeichmullerGeometry supplier; TeichmullerGeometry, already a consumer, can take the statement from here. Alternatively, if the surgery route of item 7 uses only that an embedded bigon can be removed by an isotopy lowering the number of intersection points, cite that elementary step and drop the citation.

## R06 (P2) — The classification of pants decompositions by their dual graphs in 9.3 item 4 restates ComplexCurveModuli §0.1e

Two roadmaps on main would own the same statement. ComplexCurveModuli §0.1e proves that two disjoint systems of essential simple closed curves with the same labelled complement are related by an orientation-preserving diffeomorphism matching the sides of each curve. It also supplies the finitely many cut-system and dual-graph types for fixed `(g, n)`. For a pants decomposition, the labelled complement is exactly the dual graph with its legs. So "with finitely many orbits, classified by the dual graph" (lines 9267–9268) is that statement. Nothing in 9.3 or 9.4 uses the converse direction or the finiteness. The genus-two Check uses only that a diffeomorphism induces an isomorphism of dual graphs.

Either keep the transport of pants decompositions and the invariance of the dual graph, and say in Scope and ownership that the converse and the finiteness of orbits are the pants case of ComplexCurveModuli §0.1e (a pointer with no *Needs* edge, as the README already does for TeichmullerGeometry §0.2). Or, since ComplexCurveModuli consumes this roadmap (its §§1.1 and 1.7), claim ownership there and state the classification once, for cut systems, so that ComplexCurveModuli can cite it.

## C01 — 9.1's Reidemeister–Singer bullet now rests on 9.1.3, which needs 9.1.1 and 9.2, both of which need 9.1

The bullet's new locator, "the route of 9.1.3 item 4" (line 8876), makes 9.1 use a later section that its *Needs* line does not list. This gives a section-level circle 9.1 → 9.1.3 → 9.1.1 / 9.2 → 9.1, which the build paragraph (lines 109–112) acknowledges only in prose. Would you make the bullet a pointer ("the closed case of 9.1.3 item 4"), or note in 9.1's *Needs* that 9.1.3 is used by that bullet alone?

## C02 — The isotopy convention of 9.1.1 attributes "fixing a neighbourhood of `∂M`" to a pinned predicate that has no boundary condition

`TauCeti.SmoothAmbientIsotopic` (`Geometry/Manifold/SmoothAmbientIsotopic/Basic.lean`) asks for some `TauCeti.Diffeotopy` of the target. A `TauCeti.Diffeotopy` (`Geometry/Diffeomorphism/Diffeotopy/Basic.lean`) is a level-preserving diffeomorphism of `I × M` that starts at the identity, with no condition near `∂M`. The convention (lines 8929–8932) would read: "smooth ambient isotopy by a diffeotopy equal to the identity near `∂M`, a `TauCeti.SmoothAmbientIsotopic` whose diffeotopy has this property".

## C03 — The new overview sentence on vertex groups is stronger than the layers

The overview says the pants decomposition "can be chosen with each curve in a single vertex group" (lines 46–50). In 9.1.2 item 6 and 9.4 items 2 and 4, a cuff lies in a conjugate of one vertex group, unique only when it is not null-homotopic; the cuffs parallel to `∂Δ` are null-homotopic and lie in every vertex group. The sentence also reads as if the Heegaard surface belonged to the cut handlebody. It could say: "On a Heegaard surface of a handlebody `H`, for a family of disjoint meridian discs of `H`, the pants decomposition can be chosen with each curve in a conjugate of one vertex group of the resulting free-product decomposition of `π₁(H)`, unique when the curve is not null-homotopic".

## C04 — The account of `Suggested.lean` in 9.4 calls only the third statement topological, but the count is topological too

`card_pantsDecomposition_frontier_handlebody` takes topologically embedded circles (`C(Circle, ℂ × ℝ)` with `Topology.IsEmbedding`) whose complementary components are homeomorphic to the open pair of pants. 9.3 item 1 speaks of smooth multicurves. Line 9395 would say "in topological form" for the count as well, with Layer 11.2.1 as the passage from smooth to topological circles.

## C05 — The Check "Essential, not merely nontrivial in homology" calls every separating curve on the genus-two surface essential

A curve bounding a disc is also separating and null-homologous, and it is inessential, which is the very contrast the Check draws (line 9314). It would say "a separating curve cutting the surface into two one-holed tori".

## C06 — Two sentences of the description do not match the head

"(a curve disjoint from the discs lies in one vertex group, uniquely when essential)": 9.1.2 item 6 and its Check make the vertex unique when the curve is not null-homotopic in `C`. A meridian is essential in `∂₊C`, null-homotopic, and lies in both vertex groups. Write "uniquely when it is not null-homotopic in the compression body". Also, "Heegaard splittings of every genus above the Heegaard genus": the Lean statement covers every genus at least the Heegaard genus.

## C07 — Six open pull requests that change this README conflict with this head, and the description states no order

Pull requests #4172, #4186, #4189, #4349, #4355 and #4396 also change `TauCetiRoadmap/GeometricTopology/README.md`, and their heads conflict with this one (verified for #4172, whose head rewrites *Needs* lines in Layer 4); #1791 merges cleanly. Say in the description which of them this pull request will be rebased on, or the reverse.

## N01 — The route of 9.1.3 item 4 keeps Scharlemann's letters and order of clauses

The route reuses `A ∪_P B`, `X ∪_Q Y`, `W` and `S` and follows the proof of Theorem 7.1 step by step (scharlemann2002 lines 971–978; the longest shared run is four words). The steps are the argument itself; notation of your own would make the independence evident.

## N02 — Citation form for two of the new references

Scharlemann–Thompson is cited by title alone in 9.1.3 item 3 and the References, with no theorem number. The parenthesis on Casson–Gordon, "cited by that number in T. Kobayashi …, proof of Lemma 4.6", records how the number was checked rather than citing anything. Kobayashi uses the lemma there for reducing spheres; the disc case is in his proof of Proposition 3.2. Scharlemann Proposition 3.6, which is already cited, could stand in its place.

## Questions for the author

- In 9.1.3 item 2, the case `g = 0`: Waldhausen's theorem gives an ambient isotopy of `S³` carrying `S` to `S_k`, and the disc theorem returns the glued ball to itself. What results is a diffeomorphism of `H` carrying `S` to `S_k`, which Smale's theorem on `S²` makes the identity near `∂H`. Concluding that `S` is isotopic to `S_k` fixing a neighbourhood of `∂H` seems to need Cerf's theorem (`π₀ Diff(D³ rel ∂) = 0`, Layer 3.4), which the *Needs* of 9.1.3 does not list. Is there a route that avoids it? If not, Layer 3.4 belongs in that *Needs* line. What stopped me: I could not rule out another route.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.1.1 i1 genus formula | `T²×I`+1 handle; `T²⊔T²`+1; `B³`+2; `(S²⊔S²)×I`+1 | `1+1−1+1=2`; `2+1−2+1=2`; `n=2`; `0+1−2+1=0` | holds | none |
| 9.1.1 i1 equality clause | connected `∂₋C`, `k=1` | `g(∂₊C)=h+n`, equal to `g(F)` iff `n=0` iff product | holds | none |
| 9.1.1 i3 cores are meridian | `(S²⊔S²)×I`+1 handle; `S²⊔T²`+1 handle | cocore boundary bounds a disc in `∂₊C` (`S²`, resp. `T²`) | fails with spheres | R02 |
| 9.1.1 i5 existence | Scharlemann §2.2 construction (lines 120–132) | same complexes `Γ₁`, `Γ₂`, collar of `∂₂M` | supported | none |
| 9.1.1 i7 stabilization, Lemma 3.1 | Clifford genus-one splitting of `S³` | meridians meet once: stabilization of genus 0 (Lemma 3.1, Prop. 3.3) | holds | none |
| 9.1.1 i8 ∂-reduction | solid torus, trivial torus; Def. 3.5, Prop. 3.6 | meridian disc meets `S` in one essential circle | holds | none |
| 9.1.2 i2 `Σg_v+b₁=g` | genus 2, separating `E`; nonseparating `D` | `1+1+(1−2+1)=2`; `1+(1−1+1)=2` | holds | none |
| 9.1.2 i3 complete systems | as row 3; standard discs, `g=3` | `∅` leaves `C`, no complete system; 4 discs, 2 balls, `b₁=3` | fails with spheres, else holds | R02 |
| 9.1.2 i4 kernel | solid torus, meridian `μ` | `π₁(T²)/⟨⟨μ⟩⟩ = ℤ = π₁(V)` | holds | none |
| 9.1.2 i6 vertex groups | genus 2, separating `E`, curve `ab`; meridian | `ab ↦ (1,1)`, not `(k,0)`/`(0,k)`; meridian trivial, in both | holds as stated | C06 |
| 9.1.3 i1 genus bound | `T²×I`, partition (both; ∅) | `g = n+1`, `n ≥ k−1 = 1`, so `g ≥ 2` | holds | none |
| 9.1.3 i2 standardness | `g=0` ball; `g=1` solid torus | Waldhausen; Thm 7.1 proof, first step (lines 968–971) | supported; `g=0` step | Question |
| 9.1.3 i4 RS with boundary | Lei's route with relative spines | `S` Heegaard for `W`, `M`, `B`, `X`; item 3 twice | holds; Thm 7.1 | N01 |
| 9.3 i1 counts | `(2,0)`, `(1,1)`, `(0,4)`, `(0,5)` | cuffs/pants `3/2`, `1/1`, `1/2`, `2/3`; `3·#pants=2#P+b`: `6=6`, `3=3`, `6=6`, `9=9` | holds | none |
| 9.3 i2 extension | `(0,5)`, `{c}`; torus, annulus | `ξ=2`: one more curve; torus `ξ=0`, annulus `ξ=−1` excluded | holds | none |
| 9.3 i4 orbits | closed genus 2 | theta and dumbbell: 2 orbits | holds; duplicate | R06 |
| 9.3 i5 slopes | `(0,4)`: slopes `0,1` and `0,2` | `|ps−qr| = 1` → 2 points; `= 2` → 4 points | holds | none |
| 9.3 i6 moves | `(0,4)`, `γ` a small disc-bounding circle crossing `β` twice | new set has an inessential curve | fails as stated | R04 |
| 9.3 i7 curve graph | `(0,5)`, `(1,2)`: `ξ=2` | connected by Farb–Margalit Thm 4.3 (not readable) | supply runs both ways | R05 |
| 9.4 i1 meridional | standard discs, `g=2`, `g=3` | 3 cuffs, 2 balls, theta; `4+2·1 = 6 = 3·3−3` | holds | none |
| 9.4 i3 stabilization | `h=2` | cuffs `3→6=3·3−3`, pants `2→4=2·3−2` | holds | none |
| 9.4 i3, `h=1` | solid torus, one stabilization | `{c₀,m,μ}` null-homotopic; `{c₀,m,λ}`: `λ` a generator | holds | none |
| 9.4 i4 last sentence | `g=2`, `Δ=∅`, `k=1`, dual graph `K₄` | no separating cuff, so no `c₀`; not from item 3 | fails literally | R03 |
| Lean `exists_heegaardSplitting_genus_eq` | `S³`, `n=1`; `n` = Heegaard genus | Clifford splitting, genus 1; `exists_genus_eq_heegaardGenus` | true; binders explicit | none |
| Lean `card_pantsDecomposition_frontier_handlebody` | `g=2`; `n=0` | `n=3`, 2 components; `n=0`: genus-2 surface not an open pants, hypothesis fails | true | C04 |
| Lean `exists_meridional_pantsDecomposition_frontier_handlebody` | `g=2`; `g=3` | 3 standard discs; 4 standard discs plus 1 per ball, 6 | true | none |
| 1.7 (sample; relied on by 9.3) | genus `(2−χ−b)/2` | torus 1, pair of pants 0, one-holed torus 1 | consistent | none |
| 3.3 (sample; relied on by 9.1.1, 9.1.3) | disc theorem, isotopy extension | present with pinned `exists_diffeotopy_eqOn_of_det_chartAt_mul_pos` | supplies what is cited | none |
| 11.2.1 (sample; relied on by 9.1.1, 9.3) | Theorems A, B, Handle Smoothing §2, §3 | at hatcher-torustrick lines 44–61, 148, 240 | verified | none |

- Locators checked against the text: 14 in scharlemann2002 (§§2.1, 2.2, 3.1, Lemma 3.1, Prop. 3.3, Thm 3.4, Def. 3.5, Prop. 3.6, Thm 3.7, §6.4, Thm 7.1 and its proof, entries [CG], [L], [ST1]; lines 88–147, 283–430, 945–978, 1423, 1452, 1486); 3 in Hatcher's pants paper (introduction lines 8–42, Theorem line 97, Example lines 133–145); kobayashi2001 lines 597, 662 and 866–882; hatcher-torustrick lines 44–61, 138–148 and 240.
- Library declarations opened at the pin: `TauCeti.planarSurface` and `TauCeti.handlebody` (`LowDimTopology/Handlebody/Basic.lean`:66, :86); `TauCeti.HeegaardSplitting` and `HeegaardSplitting.ofIsClosed` (`LowDimTopology/Heegaard/Splitting.lean`:77, :144); `cliffordHeegaardSplitting` (`Heegaard/Clifford.lean`:74); `IsBicollar` (`Geometry/Manifold/LocallyFlat/Bicollar.lean`:101); `SmoothAmbientIsotopic` (`Geometry/Manifold/SmoothAmbientIsotopic/Basic.lean`:66); `Diffeotopy` (`Geometry/Diffeomorphism/Diffeotopy/Basic.lean`:78); `GraphOfGroups` (`GroupTheory/GraphOfGroups/Basic.lean`:52); `π₁Tree.equivPushoutI` and `equivHNNExtension` (`OneEdge.lean`:116, :258); `isPushout_fundamentalGroup` (`AlgebraicTopology/FundamentalGroup/VanKampen/Basic.lean`:349); `isPushout_fundamentalGroupoidOn` (`AlgebraicTopology/FundamentalGroupoid/Pushout.lean`:418); `SmoothCircleEmbedding` (`KnotTheory/SmoothCircle.lean`:121); `nonempty_fundamentalGroup_handlebody_mulEquiv_freeGroup` (`Handlebody/FundamentalGroup.lean`:334).
- Cross-roadmap citations resolved: FreeGroupsAndLimitGroups §4.7 on main (stabilizers as used); TeichmullerGeometry §§5.5 and 7.1 on main; HeegaardFloer §6.1 and CombinatorialHeegaardFloer §5.5 on main (diagrams and moves, deferred correctly); ComplexCurveModuli §0.1e on main (R06); GraphsOfSpaces §6.1 only at its open head (content as described, not on main: R01).
- Dependency check: `UPWARD: GeometricTopology (on main) -> GraphsOfSpaces (#450) at README lines [9084, 9390, 9415, 11258]` and `depcheck: 50 roadmaps, 247 edges, 1 problem(s)`. The one automatic substance hit is this edge, which is real (R01); no check was set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeometricTopology/Suggested.lean` gives no errors and 38 `sorry` warnings only. The elaborated types of the three new theorems match README 9.1, 9.3 item 1 and 9.4 item 1, with every binder explicit and none lost.
- One-tactic probe, by reading the pin: none of the three new theorems follows from a library lemma (stabilization, an Euler-characteristic count, a construction of `3g − 3` discs), so there is no padding. The only new import, `TauCeti.LowDimTopology.Handlebody.Basic`, exists at the pin.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds and SurfacesInFourManifolds (open), and KhovanovHomology, TeichmullerGeometry and FourManifolds (main); by object also ComplexCurveModuli, HeegaardFloer, CombinatorialHeegaardFloer, GaugeQuiltFieldTheory, CerfTheory, FreeGroupsAndLimitGroups and GraphsOfSpaces. Shared objects and owners: classification of curve systems by complement, ComplexCurveModuli §0.1e (R06); bigon criterion, TeichmullerGeometry §5.5 for closed surfaces (R05); Heegaard diagrams and their moves, HeegaardFloer §6.1 and CombinatorialHeegaardFloer §5.5 (deferred here); van Kampen for bicollared splittings, GraphsOfSpaces §6.1 (open, R01); Bass–Serre trees, FreeGroupsAndLimitGroups §4.7. DiffeomorphismGroupsOfThreeManifolds had no readable head, so ownership against it was not checked.
- Downstream use: 9.3 item 1 on the closed genus-`g` surface (`card_pantsDecomposition_frontier_handlebody`), 5 clauses: surface → frontier of `TauCeti.handlebody g` (pin); circles → `Topology.IsEmbedding` on `C(Circle, ℂ × ℝ)` (Mathlib); disjointness → `Pairwise`/`Disjoint` (Mathlib); pants pieces → `interior (TauCeti.planarSurface 2)` (pin); counts → `Nat.card (ConnectedComponents …)` (Mathlib).
- Downstream use: 9.1.2 item 5, π₁ of a compression body along a disc system, 4 clauses: bicollars → `TauCeti.IsBicollar` (pin); graph of groups → `TauCeti.GraphOfGroups` (pin); van Kampen for the splitting → GraphsOfSpaces §6.1 (open, not on main: R01); uniqueness of the vertex → FreeGroupsAndLimitGroups §4.7 (main).

Source independence: changed passages only: 12 passages compared with 2 sources (scharlemann2002, Hatcher's pants paper), and Kobayashi's citations read for numbering. None is copied: the longest shared run is four words, in 9.1.3 item 4's route, which keeps Scharlemann's letters (N01). Largest share: scharlemann2002, 17 of about 50 source mentions in the added lines. No layer is added, removed or reordered, so the contents were not compared; the new sections 9.1.1–9.4 map onto no run of Scharlemann's sections.

Research link: the new sections state the classical inputs of current Heegaard-splitting theory: Casson–Gordon's ∂-reduction lemma (1987), standardness after Waldhausen (1968) and Scharlemann–Thompson (1993), Lei's proof of Reidemeister–Singer (2000), and Hatcher–Thurston's pants moves (1980), which Hatcher's pants complex (1999) extends. This rests on the README's References and on scharlemann2002 §§3, 6.4 and 7.

## Not verifiable

- Casson–Gordon, *Reducing Heegaard splittings*, Topology Appl. 27 (1987), Lemma 1.1: paywalled (Elsevier DOI). The number and its use for spheres and for discs are corroborated by kobayashi2001 lines 597, 662 and 868.
- Lei, *On stability of Heegaard splittings*, Math. Proc. Cambridge Philos. Soc. 129 (2000): no legal copy (the Cambridge landing page is on a host in no licence class); its theorem was checked as reported in scharlemann2002 Theorem 7.1.
- Scharlemann–Thompson, Math. Ann. 295 (1993): paywalled (Springer DOI); its scope was checked through scharlemann2002 §6.4.
- Hatcher–Thurston, Topology 19 (1980): paywalled (Elsevier DOI); the connectivity was checked as recorded in the introduction of Hatcher's pants paper.
- Farb–Margalit, Proposition 1.7 and Theorem 4.3: settled as uncertified, not readable.
- The seeded targets outside the changed text (4.2.2, 4.2.8, 4.4.6, 4.6.3, 4.6.5, 4.11.1, 7.1, 7.3, 8.3.1, 10.1, 10.2, 11.3) are untouched and not relied on by the change, so they were not checked in this review of the change. The Hirsch locators of 1.7 are uncertified.

## Source issues

- **Misprint** in Hatcher, *Pants decompositions of surfaces* (arXiv math/9906084) at the introduction, printed page 1: the source says an A-move replaces `β` by any circle meeting it transversely in two points, disjoint from the other curves; it should require that circle to be essential in the `(0, 4)` piece, meeting `β` minimally; affects nothing.

## For the human reviewers

- Not tested: Casson–Gordon (1987), Lei (2000), Scharlemann–Thompson (1993), Hatcher–Thurston (1980) and Farb–Margalit could not be read legally. Their statements in 9.1.1–9.3 were checked only through Scharlemann's survey, Hatcher (1999) and Kobayashi (2001).
- The package's sources manifest records none of the new references (Hatcher 1999, Casson–Gordon, Lei, Scharlemann–Thompson, Hatcher–Thurston, Kobayashi).
