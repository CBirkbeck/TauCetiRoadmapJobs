# Review of GeometricTopology (pull request #3799 at e2af70d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 601 changed lines since `d1266a8`. Every added or changed passage of 9.1–9.4, the three new `Suggested.lean` theorems (which elaborate with `sorry` as the only warning), the supplier contracts and the sections the change relies on (3.3, 3.4, 9.1, 9.2) were checked against Scharlemann's survey, Hatcher's pants paper, the pinned Tau Ceti and the cited roadmaps on main; all six findings and seven small corrections of the previous review are repaired. One finding remains, introduced by the repair of the genus-zero step of 9.1.3 item 2: its route now rests on Cerf's theorem, which this roadmap states and does not prove, although the step needs only the disc theorem of 3.3. There are two small corrections and two questions for the author, and one point on unreadable sources is left to the human reviewers.

## R01 (P2) — The genus-zero step of 9.1.3 item 2 rests on Cerf's theorem, which this roadmap does not prove and nothing on main proves; the step does not need it

An implementer cannot finish 9.1.3 item 2 from this roadmap and its suppliers, and with it items 3 and 4 and the Reidemeister–Singer bullet of 9.1, all of which are "Prove" targets owned here. The route says the restricted diffeomorphism "is isotopic to the identity fixing a neighbourhood of `B` by Cerf's theorem in its disc form (3.4: …)" (lines 9134–9137), and the *Needs* line lists "Layer 3.4 (Cerf's theorem, disc form)" (line 9182). But 3.4 only states Cerf's theorem: at the pin `TauCeti.CerfTheorem` is a `def … : Prop` (`Geometry/Diffeomorphism/Cerf.lean`), derived there only from the Smale conjecture; 3.4 says "Both proofs are GeometricTopology, Part II's" (line 1447), the Layer 3 dependencies list "Cerf's theorem as a proposition", and Scope and ownership repeats that the proof is not this roadmap's (line 10583). Neither GeometricTopologyPartII nor CerfTheory is on main. The disc form itself (connectedness of the diffeomorphisms of `D³` fixing a boundary collar) is not an item of 3.4 either. Elsewhere the README marks such a dependence in the statement ("Assuming in addition 8.1's Gordon–Luecke filling theorem (proved in GeometricTopology, Part II)", Layer 8); here it is silent.

Cerf's theorem is not needed. Let `φ` be the diffeomorphism of `H = D³` obtained in the route: the identity near `∂H`, with `φ(S) = S_k`. Choose a round ball `D_r ⊂ int H` containing the support of `φ⁻¹` and a small ball `U ⊂ int H` disjoint from `S_k`. By the disc theorem for arbitrary centres and relative isotopy extension (both 3.3) there is a diffeotopy `h_t` of `H`, the identity near `∂H`, with `h₁(D_r) ⊂ U`. Then `F_t = h_t φ⁻¹ h_t⁻¹ ∘ φ` is a diffeotopy of `H`, the identity near `∂H`, with `F₀ = id` and `F₁ = (h₁ φ⁻¹ h₁⁻¹) ∘ φ`. Since `h₁ φ⁻¹ h₁⁻¹` is supported in `U`, which misses `S_k`, `F₁(S) = S_k`. The smallest change is to replace the sentence on Cerf's theorem by this conjugation argument and to drop "Layer 3.4 (Cerf's theorem, disc form)" from the *Needs* of 9.1.3. Alternatively, if the Cerf route is kept, say in items 2–4 and in the 9.1 bullet that they are proved assuming Cerf's theorem, as Layer 8 does for Gordon–Luecke.

## C01 — Untouched text: 3.4 and Scope and ownership assign the proof of Cerf's theorem to GeometricTopology, Part II, whose open head hands it to CerfTheory

In `TauCetiRoadmap/GeometricTopology/README.md`, Layer 3.4 (line 1447) and Scope and ownership (line 10583) say that Part II owns the proof of Cerf's theorem. The open head of GeometricTopologyPartII lists "Cerf's theorem and `Γ₄ = 0`" under what it takes from the CerfTheory roadmap (its Scope table and its `### From the CerfTheory roadmap`). Neither is on main, so the sentence would say that the proof is outside this roadmap and planned, without naming an owner that does not hold it. For a separate pull request; it matters here only as background to R01.

## C02 — In 9.4 item 1, a disc system with parallel discs cannot both be extended and have boundaries forming a pants decomposition

The sentence "Every disc system of `V` extends to a complete one whose boundaries form a meridional pants decomposition adapted to it" (lines 9381–9382) fails literally when `Δ` contains two parallel discs: a system containing `Δ` has two boundaries cobounding an annulus, which 9.3 excludes from a multicurve, and the route then says "discard parallel discs". Take the genus-two handlebody and two parallel copies of a nonseparating meridian disc. It would read: "For every disc system `Δ` of `V` there is a complete disc system, containing one disc from each parallel class of `Δ`, whose boundaries form a meridional pants decomposition adapted to `Δ`".

## Questions for the author

- In the route of 9.1.3 item 2 for `g ≥ 1` (and its reuse in item 3): after cutting along `E`, the compression body between `∂H'` and the cut surface `S'` is `C` cut along the annulus `E ∩ C` together with two thin plugs `(E ∩ V) × [0, ε]`, and `S` is recovered from `S'` by tubing along the cores of these plugs. The induction gives an isotopy of `S'` to standard position fixing `∂H'`, but it drags the plug arcs with it, and a stabilizing disc of `S'` on the side of `∂H'` may meet them. Why can the stabilizing pair be taken off the plugs, so that "`S` is their boundary sum along `E`, which is `S_k`"? I expect it needs a complete disc system of `C` disjoint from the spanning annulus (outermost arcs) and that such an annulus is then vertical in the product piece, which no listed input provides. What stopped me: Scharlemann's proof of Theorem 7.1 says only that Waldhausen's theorem and Proposition 3.6 "easily show" the statement, and Lei's paper and Scharlemann–Thompson's could not be read.
- The description lists six open pull requests that conflict with this README. Two further ones, #4628 and #4629, also change `TauCetiRoadmap/GeometricTopology/README.md`; do they conflict as well, and should the sentence name them? What stopped me: their heads were not available to compare.

## Verified sound

Earlier findings, at this head: R01 (GraphsOfSpaces as supplier) repaired: 9.1.2 item 5 is proved "by van Kampen for the cover of `C` by the complement of one disc `D` and the open thickening of `D`", and the dependency check shows no upward edge. R02 (sphere components) repaired: "When no component of `∂₋C` is a sphere" in 9.1.1 item 3 and 9.1.2 item 3, with a Check. R03 repaired: "the decompositions of `S_k` constructed here arise from them by item 3". R04 repaired: `γ` "essential in `F_β` and not isotopic in `F_β` to a boundary circle". R05 (TeichmullerGeometry as supplier) repaired: "The bigon criterion is a target here for every `F` of this subsection", supplier removed. R06 repaired: item 4 keeps invariance only; the converse and finiteness are deferred in Scope to ComplexCurveModuli §0.1e. C01–C06, N01, N02 repaired. C07: the description now states a rule ("whichever merges later is rebased on the earlier"); see the second question. The earlier question on the genus-zero step was answered by invoking Cerf's theorem: R01 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.1.1 i1 genus formula | `T²×I`+1 handle; `T²⊔T²`+1; ball+2; `(S²⊔S²)×I`+1 | `1+1−1+1=2`; `2+1−2+1=2`; `2`; `0+1−2+1=0`; `χ`: `2k−2h−2n=2−2g` | holds | none |
| 9.1.1 i3 cores meridian, no spheres | `T²×I`+1 handle; `(S²⊔S²)×I`+1 | cocore boundary nonseparating in genus-2 `∂₊`; excluded case: bounds disc in `S²` | holds with hypothesis | none |
| 9.1.1 i4 gluing | handlebody into `F×I`+handles; `S²×I` capped | negative boundary `∂₋C'∖F`; `D³` | holds | none |
| 9.1.1 i7, i8 | Clifford splitting; solid torus | meridians meet once; annulus circle essential since `∂₋C` is `π₁`-injective | holds; Lemma 3.1, Prop. 3.6 read | none |
| 9.1.2 i2 | genus 2, separating; nonseparating | `χ` rises by 1; `1+1+0=2`; `1+1=2` | holds | none |
| 9.1.2 i3 complete systems | standard discs `g=3`; `(S²⊔S²)×I`+1 | 4 discs, 2 balls, `b₁=4−2+1=3`; no complete system | holds with hypothesis | none |
| 9.1.2 i4 kernel | solid torus | `π₁(T²)/⟨⟨μ⟩⟩=ℤ=π₁(V)` | holds | none |
| 9.1.2 i5 graph of groups | separating disc; nonseparating disc | `vanKampenEquiv` needs simply connected intersection: thickening; two components: `isPushout_fundamentalGroupoidOn` | route's inputs exist at the pin | none |
| 9.1.2 i6 vertex groups | genus 2, `ab`; meridian | `ab↦(1,1)`, conjugates of vertex elements `↦(k,0)`,`(0,k)`; meridian trivial, in both | holds | none |
| 9.1.3 i1 | `T²×I`, partition (both; ∅) | `g=h+n−k+1=n+1`, `n≥1`, so `g≥2` | holds | none |
| 9.1.3 i2, `g=0` | `φ` rel `∂D³`, `φ(S)=S_k` | `F_t=h_tφ⁻¹h_t⁻¹φ`, `F₁(S)=S_k` without Cerf | statement holds; route's input unowned | R01 |
| 9.1.3 i2, `g≥1`; i3 | cut along `E`; `B̂` ball, product, other | plugs `(E∩V)×[0,ε]` dragged by the isotopy | statement sourced (Thm 7.1 proof); route step open | Question |
| 9.1.3 i4 RS with boundary | `Σ''` in `M∖N` | sides: `∂₋=fr N`, and `C_b∪N'` with `∂₋=∂₂M`; item 3 twice | holds | none |
| 9.3 i1 counts | `(2,0)`,`(1,1)`,`(0,4)`,`(0,3)` | `3/2`, `1/1`, `1/2`, `0/1`; `3(2g−2+b)=2(3g−3+b)+b` | holds | none |
| 9.3 i4 transport | genus 2 | theta vs dumbbell graphs not isomorphic: different orbits | holds | none |
| 9.3 i5, Check | slopes `0,1,2` on `(0,4)` | `|0·1−1·2|=2` → 4 points; `|0·1−1·1|=1`, `|1·1−1·2|=1` | holds | none |
| 9.3 i6 moves | small circle across `β`; slope-1 curve | excluded by essentiality; gives pants decomposition | holds | none |
| 9.3 i7 | `ξ≥2 ⇔ 3g+b≥5` | `(0,5)`,`(1,2)`: `ξ=2` | holds (Farb–Margalit not readable) | none |
| 9.4 i1 | standard discs `g=2`, `g`; two parallel discs | `3`; `(g+1)+2(g−2)=3g−3`; parallel boundaries not a multicurve | holds; wording | C02 |
| 9.4 i3 stabilization | `h=2`; `h=1` | cuffs `3→6=3·3−3`, pants `2→4`; `{c₀,m,ℓ}`, `3=3·2−3` | holds | none |
| 9.4 i4 | `g=2`, `Δ=∅`, `k=1` | claim restricted to constructed decompositions | holds | none |
| Lean `exists_heegaardSplitting_genus_eq` | `S³`, `n=1`; `n` = genus | Clifford splitting; both sides handlebodies, so frontier collared on both sides | true; binders explicit | none |
| Lean `card_pantsDecomposition_frontier_handlebody` | `g=2`; `n=0` | `m=−χ=2`, `3m=2n`, `n=3`; `n=0`: closed surface not an open pants, vacuous | true | none |
| Lean `exists_meridional_pantsDecomposition_frontier_handlebody` | `g=2`, `g=3` | 3 standard discs; `4+2=6=3·3−3` | true | none |

- Locators checked against the text: 9 in scharlemann2002 (§2.2 lines 112–149; §3.1 lines 283–299; Lemma 3.1 line 309; Proposition 3.3 line 352; Theorem 3.4 line 375; Proposition 3.6 line 420; Theorem 3.7 line 425; §6.4 lines 945–952; Theorem 7.1 and its proof lines 966–978); 3 in hatcher-pants1999 (introduction lines 8–42, Theorem line 97, Example line 133).
- Library declarations opened at the pin: `TauCeti.isPushout_fundamentalGroup` and `TauCeti.vanKampenEquiv` (`AlgebraicTopology/FundamentalGroup/VanKampen/Basic.lean`); `TauCeti.isPushout_fundamentalGroupoidOn` (`AlgebraicTopology/FundamentalGroupoid/Pushout.lean`); `GraphOfGroups.π₁Tree`, `π₁Tree.homEquiv`, `π₁Tree.equivFreeGroup` (`GroupTheory/GraphOfGroups/Presentation.lean`); `π₁Tree.equivPushoutI`, `π₁Tree.equivHNNExtension` (`GraphOfGroups/OneEdge.lean`); `TauCeti.HeegaardSplitting`, `heegaardGenus`, `exists_genus_eq_heegaardGenus` (`LowDimTopology/Heegaard/Splitting.lean`); `planarSurface`, `handlebody` (`LowDimTopology/Handlebody/Basic.lean`); `cliffordHeegaardSplitting`; `SmoothAmbientIsotopic`; `Diffeotopy`; `CerfTheorem` and `SmaleConjecture.cerfTheorem` (`Geometry/Diffeomorphism/Cerf.lean`).
- Cross-roadmap citations resolved on main: FreeGroupsAndLimitGroups §4.7 (heading and stabilizers present); ComplexCurveModuli §0.1e; TeichmullerGeometry §5.5 and Layer 7; HeegaardFloer §6.1; CombinatorialHeegaardFloer. GraphsOfSpaces §6.1 at its open head (a Scope pointer only, no supply).
- Dependency check: `depcheck: 48 roadmaps, 211 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: no errors, 38 `sorry` warnings and nothing else. The elaborated types of the three new theorems were compared with 9.1, 9.3 item 1 and 9.4 item 1; no binder is lost.
- One-tactic probe, by reading the pin: none of the three new theorems closes from one library lemma (`exists_genus_eq_heegaardGenus` gives only `n` equal to the genus), so none is padding.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled; six headings and three Lean declarations are added.
- Downstream use: 9.1.3 item 2 (standardness in a handlebody), 5 clauses: handlebody → 9.1.1 item 2; Heegaard surface with boundary → 9.1.1; stabilization `S_k` → 9.1.1 item 7; isotopy fixing `∂H` → 9.1.1 convention on `TauCeti.SmoothAmbientIsotopic`; genus-zero step → Waldhausen (9.1), disc theorem (3.3) and Cerf's theorem, which has no provider (R01).

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites and GraphManifolds (open) and KhovanovHomology, TeichmullerGeometry and FourManifolds (main); by object also ComplexCurveModuli, HeegaardFloer, CombinatorialHeegaardFloer, GaugeQuiltFieldTheory, FreeGroupsAndLimitGroups, GraphsOfSpaces and CerfTheory. Shared objects and owners: bigon criterion, GeometricTopology 9.3 item 7 for compact orientable surfaces, with TeichmullerGeometry §5.5 holding the closed case on its model surface (recorded in Scope; TeichmullerGeometry consumes this roadmap); classification of pants decompositions by dual graph, ComplexCurveModuli §0.1e (deferred here); Heegaard diagrams and pointed Reidemeister–Singer, HeegaardFloer §6.1 and CombinatorialHeegaardFloer (deferred here); compression bodies as bordisms, GaugeQuiltFieldTheory in Wehrheim–Woodward's form, a consumer of this roadmap; van Kampen for bicollared splittings in general, GraphsOfSpaces §6.1 (open); Bass–Serre trees, FreeGroupsAndLimitGroups §4.7; Cerf's theorem, CerfTheory (open). SurfacesInFourManifolds and DiffeomorphismGroupsOfThreeManifolds were not read.

Source independence: changed passages only: 10 passages compared with 2 sources (scharlemann2002, hatcher-pants1999), none shared (longest common run three words, in the existence statement of 9.1.1 item 5); largest share scharlemann2002, 14 of 37 source mentions in the added lines; no layer is added, removed or reordered, so the contents were not compared.

Research link: the new sections state inputs of current Heegaard-splitting theory as the README's References give them: Casson–Gordon's ∂-reduction lemma (1987), standardness after Waldhausen (1968) and Scharlemann–Thompson (1993), Lei's proof of Reidemeister–Singer (2000), Hatcher–Thurston's pants moves (1980) and Hatcher's pants complex (1999). Rests on the README and scharlemann2002 §§3, 6.4, 7.

## Not verifiable

- Casson–Gordon, *Reducing Heegaard splittings* (1987), Lemma 1.1: settled as uncertified; checked through scharlemann2002 Proposition 3.6.
- Lei, *On stability of Heegaard splittings* (2000): no legal copy; checked as reported in scharlemann2002 Theorem 7.1.
- Scharlemann–Thompson (1993): settled as uncertified; scope checked through scharlemann2002 §6.4.
- Hatcher–Thurston (1980): settled as uncertified; the connectivity checked as recorded in the introduction of hatcher-pants1999.
- Farb–Margalit, Proposition 1.7 and Theorem 4.3: settled as uncertified, not readable.
- Cerf, *Sur les difféomorphismes de la sphère de dimension trois*, Théorème 1: not among the readable texts; the locator was not opened.
- Of the seeded sample only 9.4 lies in the changed text, and it carries no locator of its own; the other seeded targets are untouched and not relied on by the change, so they were not checked in this review of the change.

## Source issues

- **Misprint** in hatcher-pants1999 at the introduction, printed page 1: the source says an A-move replaces `β` by any circle meeting it transversely in two points and disjoint from the other curves; it should require that circle to be essential and not boundary-parallel in the `(0, 4)` piece; affects nothing.

## For the human reviewers

- Not tested: Casson–Gordon (1987), Lei (2000), Scharlemann–Thompson (1993), Hatcher–Thurston (1980), Farb–Margalit and Cerf (1968) could not be read. Their statements in 9.1.1–9.3 were checked only through scharlemann2002 and hatcher-pants1999.
