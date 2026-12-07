# GATE-GeometricTopology~5: answers to the review of pull request #3799

Head reviewed: `151d31b`. Repairs committed as `e2af70d` ("GeometricTopology: review repairs (9.1.3 item 3 route, 9.3 item 4 deferral to Scope, citation locators)"), not pushed. Points H01–H19 are the AI review of `fb23ae8` posted by CBirkbeck: F01–F06, C01–C07, N01–N02, the question, the two notes for human reviewers and the source issue, in that order. H20–H21 are the two replies posted by kim-em. Line numbers refer to `TauCetiRoadmap/GeometricTopology/README.md` at `e2af70d`.

## H01 (CBirkbeck) — applied

GraphsOfSpaces is no longer a supplier at `151d31b`: 9.1.2 item 5 (lines 9056–9078) proves the free-product decomposition from `TauCeti.isPushout_fundamentalGroup`, `TauCeti.vanKampenEquiv`, `TauCeti.isPushout_fundamentalGroupoidOn`, `π₁Tree.equivPushoutI`/`equivHNNExtension` and `π₁Tree.homEquiv`, all checked at the Tau Ceti pin. The dependency check reports `0 problem(s)`, and the only remaining mention is a pointer in Scope (line 10643). This round also corrects the file given for the first two van Kampen declarations in *From Tau Ceti* (lines 11312–11314): `FundamentalGroupoid/Pushout.lean` → `AlgebraicTopology/FundamentalGroup/VanKampen/Basic.lean`, where they are declared at lines 349 and 549.

## H02 (CBirkbeck) — applied

At `151d31b`, 9.1.1 item 3 and 9.1.2 item 3 assume that no component of `∂₋C` is a sphere, and a Check records `(S² ⊔ S²) × [0, 1]` with one handle, where the genus formula gives `0 + 1 − 2 + 1 = 0`. The added argument holds: a separating cocore has a component of `∂₋C` of positive genus on each side, so by 9.1.1 item 1 neither side of its boundary in `∂₊C` is a disc. For `(T² ⊔ T²) × [0, 1]` with one handle, `g = 2 + 1 − 2 + 1 = 2` and the cocore boundary cuts `∂₊C` into two one-holed tori.

## H03 (CBirkbeck) — applied

The last sentence of 9.4 item 4 now says "the decompositions of `S_k` constructed here arise from them by item 3". The counterexample checks out: a decomposition of genus 3 with dual graph `K₄` has `V = 4 = 2g − 2`, `E = 6 = 3g − 3`, `b₁ = 3` and no bridge, so it has no separating cuff `c₀`.

## H04 (CBirkbeck) — applied

9.3 item 6 now requires `γ` to be essential in `F_β` and not isotopic to a boundary circle of `F_β`, and it records the small circle about a point of `β` (two crossings, bounds a disc) as the reason. On `(0, 4)` an essential curve other than `β` meets `β` in at least 2 points (an even number, since it separates), so "two points" is minimal intersection, and the A-move gives two pairs of pants.

## H05 (CBirkbeck) — applied

`### From TauCetiRoadmap.TeichmullerGeometry` and the matching *Needs* and Dependencies entries are gone at `151d31b`. 9.3 item 7 owns the bigon criterion for every compact orientable `F` with `χ < 0`, and Scope (line 10645) points to TeichmullerGeometry §5.5, whose bigon criterion on the closed model surface `Σ` was checked on main.

## H06 (CBirkbeck) — applied

At `151d31b` the pointer to ComplexCurveModuli §0.1e appeared in Scope and also in 9.3 item 4. Scope is the only place for a deferral to another roadmap, so the sentence "The converse, … are the pants case of ComplexCurveModuli §0.1e and are not restated here" is deleted from item 4 (after line 9312). The ambiguous "the finiteness of the `Mod(F)`-orbits" in Scope (lines 10646–10649) now reads "(decompositions with isomorphic labelled dual graphs lie in one `Mod(F)`-orbit) and the finiteness of the number of these orbits", which matches §0.1e on main ("finitely many cut-system types … for fixed (g, n)").

## H07 (CBirkbeck) — applied

The 9.1 bullet (lines 8875–8877) reads "(Scharlemann, Theorem 7.1); this is the closed case of 9.1.3 item 4, proved there", and the build paragraph (lines 109–112) says so. This round only rewraps the overlong line. Theorem 7.1 is the right locator: scharlemann2002 line 966.

## H08 (CBirkbeck) — applied

The convention in 9.1.1 (lines 8929–8933) now asks for "a diffeotopy equal to the identity near `∂M`: a `TauCeti.SmoothAmbientIsotopic` whose `TauCeti.Diffeotopy` has this property". At the pin, `TauCeti.SmoothAmbientIsotopic` (`Geometry/Manifold/SmoothAmbientIsotopic/Basic.lean:66`) and `TauCeti.Diffeotopy` (`Geometry/Diffeomorphism/Diffeotopy/Basic.lean:78`) carry no boundary condition, so the qualifier is needed.

## H09 (CBirkbeck) — applied

The overview (lines 47–50) now says "for a family of disjoint meridian discs of `H`, … in a conjugate of one vertex group …, unique when the curve is not null-homotopic", which matches 9.1.2 item 6 and 9.4 items 2 and 4.

## H10 (CBirkbeck) — applied

The closing paragraph of 9.4 now calls both the count and the meridional decomposition "in topological form", with Layer 11.2.1 as the passage between smooth and topological circles. The elaborated types of `card_pantsDecomposition_frontier_handlebody` and `exists_meridional_pantsDecomposition_frontier_handlebody` use `Topology.IsEmbedding` of `C(Circle, ℂ × ℝ)`, which agrees.

## H11 (CBirkbeck) — applied

The Check now reads "A separating curve cutting the closed genus-two surface into two one-holed tori", with `χ = −1 + −1 = −2`. A curve bounding a disc is no longer counted as essential.

## H12 (CBirkbeck) — applied

The pull-request description at `151d31b` says "a curve disjoint from the discs lies in a conjugate of one vertex group, uniquely when it is not null-homotopic in the compression body" and "Heegaard splittings of every genus at least the Heegaard genus". The second phrase matches `exists_heegaardSplitting_genus_eq` (`heegaardGenus M ≤ n`).

## H13 (CBirkbeck) — applied

The description names #4172, #4186, #4189, #4349, #4355 and #4396 as conflicting in `README.md`, says that whichever merges later rebases, and claims no order. The overlap computation at the current heads agrees: those six conflict, and #1791 merges cleanly.

## H14 (CBirkbeck) — applied

9.1.3 item 4 now uses its own notation (`Σ`, `Σ'`, `K₁, K₂`, `K₁', K₂'`, `Σ''`) instead of `A ∪_P B`, `X ∪_Q Y`, `W`, `S`. Each step was rechecked: `M ∖ N(spine K₁) ≅ K₂`, and `Σ''` separates `∂₊K₂` from `∂₂M` in it, which is the case item 3 covers.

## H15 (CBirkbeck) — applied differently

The Kobayashi parenthesis is gone from the Casson–Gordon entry (no "Kobayashi" remains in the README), and Scharlemann Proposition 3.6 (scharlemann2002 line 420) stands beside Lemma 1.1 in 9.1.1 item 8. Scharlemann–Thompson's theorem number cannot be checked because its Springer DOI 10.1007/BF01444902 is paywalled (uncertified). This round therefore adds a locator a reader can check (lines 11647–11649): "its main theorem, listed for closed orientable surfaces in Scharlemann, §6.4", which is scharlemann2002 line 951.

## H16 (CBirkbeck) — answered

Cerf's theorem can be avoided. Scharlemann proves in his proof of Theorem 7.1, by induction on genus, that a splitting of a handlebody is either trivial or stabilized (scharlemann2002 lines 968–971). For `g = 0`, glue on a ball `B`: Waldhausen's theorem gives stabilizing discs, `B` can be pushed off the disc on its side by an isotopy supported inside that side, and the surface destabilizes in `H`; a genus-zero surface is parallel to `∂H` by 9.1.1 item 1. The head's route through Cerf's theorem is also valid and lists Layer 3.4 in *Needs*, so 9.1.3 item 2 is not changed. The same step did not carry over to item 3, which said "argue as in item 2 for `g = 0`, the caps playing the role of `B`": with two or more caps the complement is not a disc. Its route (lines 9144–9157) is rewritten: cap the sphere components of `∂₋B`, push the caps off the relevant discs, and use item 2 for a ball, Scharlemann–Thompson for a product, and the ∂-reduction lemma otherwise. This also covers compression bodies such as `(T² × [0, 1])` minus a ball, which have no meridian disc and fell under no base case before; 9.1.3's *Needs* gains Layer 9.1.2.

## H17 (CBirkbeck) — answered

Casson–Gordon (Elsevier), Scharlemann–Thompson (Springer), Hatcher–Thurston (Elsevier) and Lei (Cambridge) have no legal copy and are cited by locator as uncertified; Farb–Margalit is already settled as uncertified. Every statement the README draws from them was checked against an open text instead:
- Casson–Gordon Lemma 1.1 against Scharlemann Proposition 3.6 (scharlemann2002 line 420);
- Lei's theorem against Scharlemann Theorem 7.1 and its proof (lines 966–978);
- Scharlemann–Thompson against Scharlemann §6.4 (line 951);
- the Hatcher–Thurston connectivity against Hatcher, *Pants decompositions of surfaces*, introduction and proof of the Theorem (hatcher1999 lines 12–14 and 175).

## H18 (CBirkbeck) — answered

The package manifest is outside the two files this repair may change, so it is not edited here. For the worker to record: Hatcher, arXiv math/9906084, was fetched from an open repository (key `hatcher1999`; locators "introduction", "Theorem", "Example"); Casson–Gordon (DOI 10.1016/0166-8641(87)90092-7), Scharlemann–Thompson (10.1007/BF01444902), Hatcher–Thurston (10.1016/0040-9383(80)90009-9) and Lei are paywalled and enter as uncertified. Kobayashi is no longer cited.

## H19 (CBirkbeck) — answered

Hatcher's introduction does state the A-move without asking for `γ` to be essential (hatcher1999 lines 33–36), although it is implicit, since the result must be a pants decomposition. 9.3 item 6 already states the condition and gives the counterexample (H04), so no change is needed.

## H20 (kim-em) — answered

Each item of the reply was checked at `151d31b`, and H01–H15 record the results. One claim did not hold: "Item 3's punctured-ball base case refers to the same argument" (the argument from Cerf's theorem in its disc form does not apply to the complement of several caps), and it is repaired as described in H16. The reply's own argument for avoiding Cerf's theorem was withdrawn in H21.

## H21 (kim-em) — answered

The correction holds: rotating one ball inside a cut-off collar is the `2π` twist of `D³` rel boundary, so that route already assumes Cerf's theorem, and 9.1.3 item 2 now cites Cerf's theorem in its disc form with Layer 3.4 in *Needs*. The disc form follows from 3.4's `π₀ Diff⁺(S³) = 0` through the restriction fibration of 3.3, because `SO(4) ⊂ Diff(S³)` realizes every loop of embeddings of one ball. For two or more balls the cokernel is generated by sphere twists, which is why the item 3 base case needed the separate repair described in H16.

---

## Build and gate

- `lake build TauCetiRoadmap.GeometricTopology.Suggested`: `Build completed successfully (19546 jobs).` The only warnings are `declaration uses 'sorry'`; filtering those out leaves no warnings or errors.
- Gate at `e2af70d`: `gate GeometricTopology: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check after the edits: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.

## Suggested.lean and signatures

`Suggested.lean` is unchanged this round. The brief allows no Lean command beyond the build and the gate, so no new `#check` file was elaborated. Instead, the elaborated types in the worker's signature transcript at `151d31b` were compared with the README for the three declarations this pull request adds:
- `exists_heegaardSplitting_genus_eq` carries the instances `T2Space`, `ChartedSpace (EuclideanSpace ℝ (Fin 3))`, `IsManifold`, `CompactSpace`, `ConnectedSpace` and `Nonempty (HeegaardSplitting M)`, and the hypothesis `heegaardGenus M ≤ n`;
- `card_pantsDecomposition_frontier_handlebody` keeps `2 ≤ g`, the embedding, disjointness and pants hypotheses;
- `exists_meridional_pantsDecomposition_frontier_handlebody` keeps all six conjuncts.

No binder was lost and nothing changed. The library near-matches give no pinned statement of these. The closest, `TauCeti.exists_heegaardSplitting_genus_eq_one` (`LowDimTopology/Heegaard/Clifford.lean:128`), covers only genus one on `S³`.

## Ownership

No construction was added. GraphsOfSpaces §6.1 (pointer only) resolves at the head of its open pull request, as do HeegaardFloer §6.1, TeichmullerGeometry §5.5, ComplexCurveModuli §0.1e and FreeGroupsAndLimitGroups §4.7 on main. Searching the open heads and main for compression bodies, pants decompositions, pants or curve graphs and the bigon criterion found no second owner. GaugeQuiltFieldTheory (in #4352) uses compression bodies as bordisms and comes later; GraphsOfSpaces' own list of consumers still names this roadmap for §6.1, which is that pull request's text.

## Adversarial pass (statements added or changed this round, and the head's repairs relied on)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.1.3 item 3: a surface of genus `g(∂₊B)` is parallel to `∂₊B` | `B = T² × I`, `S = T² × {1/2}`; `B = D³`, `S` a sphere | `C₁`: `k = 1`, `h = 1`, `1 = 1 + n − 1 + 1 ⇒ n = 0`; ball: `0 = 0 + n ⇒ n = 0`, so trivial | holds | added |
| 9.1.3 item 3: capping the sphere components of `∂₋B` | `S² × I`; `(T² × I)` minus a ball | `S² × I`: capped handlebody with `n = g(∂₊) = 0`, a ball; `T² × I` minus ball: `k = 2`, `h = 1`, `n = 1`; capped: `k = 1`, `n = 1 − 1 + 1 − 1 = 0`, the product `T² × I` | holds | added |
| 9.1.3 item 3: capped `B̂` neither ball nor product ⇒ meridian disc | solid torus; `T² × I ∪` one handle (genus 2); control `T² × I` | cocore nonseparating, meridian in both; control: `π₁(T²) → π₁(T² × I)` is an isomorphism, so no meridian disc (the product case) | holds; control fails as expected | added |
| 9.1.3 item 3: ball case | genus-1 surface in `S² × I` | in `B̂ = D³`, item 2 gives `S ≅ S₁`, discs meet once; cap pushed off `D₂` inside side 2; `1 > g(∂₊B) = 0` | holds | added |
| 9.1.3 item 3: product case | genus-2 surface in `(T² × I)` minus a ball | `B̂ = T² × I`; Scharlemann–Thompson gives stabilized since `2 > g(T²) = 1`; cap pushed off | holds | added |
| old item 3 base case (refuted) | caps `m = 1` plus outer ball; `(T² × I)` minus a ball | complement of caps `S² × [0, 1]`, not a disc; its sphere twist is not isotopic to the identity rel boundary. `(T² × I)` minus a ball: `π₁ = ℤ²`, `∂₊B → B` an isomorphism on `π₁`, so not ∂-reducible, and neither a punctured ball nor a product | old route has a gap | replaced |
| 9.3 item 4 and Scope: converse and finitely many orbits are ComplexCurveModuli §0.1e | genus 2 | 2 dual-graph types (theta, dumbbell), so 2 orbits, finitely many; §0.1e gives finitely many cut-system types for fixed `(g, n)` | holds | sentence moved to Scope only |
| 9.1.1 item 1 genus formula (H02 relies on it) | `T² × I` with 1 handle; `T² ⊔ T²` with 1 handle; ball with 2 handles; `(S² ⊔ S²) × I` with 1 handle | `1+1−1+1 = 2`; `2+1−2+1 = 2`; `n = 2`; `0+1−2+1 = 0` | holds | none |
| 9.4 item 4, last sentence (H03) | `g = 2`, `Δ = ∅`, `k = 1`, `K₄` | `V = 4`, `E = 6`, `b₁ = 3`, no bridge, so no separating cuff | the restricted reading holds | none |
| 9.3 item 6 A-move (H04) | small circle about a point of `β` | 2 crossings, bounds a disc, so not essential and excluded | holds | none |
| 9.3 Check on essential curves (H11) | genus 2, separating curve | pieces `χ = −1, −1`, sum `−2 = χ(F)`; null-homologous and essential | holds | none |
| References: Scharlemann–Thompson locator | scharlemann2002 §6.4 | line 951 lists "(closed orientable surface) × I [ST1]" | holds | added |
| *From Tau Ceti* file paths | pin `2fd255d9` | `isPushout_fundamentalGroup` `VanKampen/Basic.lean:349`, `vanKampenEquiv` `:549`, `isPushout_fundamentalGroupoidOn` `FundamentalGroupoid/Pushout.lean:418` | corrected | changed |

No suspicious instructions were found in the review texts.
