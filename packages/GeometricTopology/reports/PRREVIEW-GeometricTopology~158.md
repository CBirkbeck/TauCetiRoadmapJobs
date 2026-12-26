# Review of GeometricTopology (pull request #6794 at bbe1e28)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 118 changed lines since `c27207d`. Both earlier findings are repaired; this review checked the two added sections, their sources, prerequisites, consumers, numbering and fingerprint classifications, and elaborated the unchanged Lean file. Changes are needed because sewing lacks the marked-ray matching hypothesis, the marking definition excludes the source's uncut sphere, and the new section takes the existing counting item's identifier. There are two small corrections and one format note; no separate scope or licence decision remains for a human.

## R01 (P1) — The new marked-complex section takes the identifier of the existing pants-counting item

The completion record and citations of `GeometricTopology.9.3.1` now identify different mathematics. At the merge base, item 1 of §9.3 in `TauCetiRoadmap/GeometricTopology/README.md`, line 9616, is **Counting**: `3g − 3 + b` cuffs and `2g − 2 + b` pants. That statement remains at head line 9666, but the added heading at line 9745 also claims `9.3.1` for the marked Lego–Teichmüller complex. The entry in `goals/fingerprint-changes/modular-functors-anomaly-pr6794.toml` explicitly describes this reassignment and marks it strengthened. Changing the fingerprint kind cannot preserve the old identifier's subject.

Restore `9.3.1` as the counting item's identifier with its existing statement. Give the new complex an unused identifier at the end of the appropriate group, for example `9.3.8` after items 1–7, and update its citations in this folder and `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/README.md`. Regenerate the affected fingerprint classifications; do not renumber the existing items.

## R02 (P2) — Independence of sewing requires the gluing map to match the two marked rays

The comparison cannot be induced by the stipulated marked isotopies for every map currently allowed. Section 1.7.3, lines 973–975, requires an orientation-reversing projective-linear map and independence up to marked isotopy, but does not require `c(v₋) = v₊`. With both marked rays equal to the positive first coordinate ray, take `c₀ = diag(1,−1)` and `c₁ = diag(−1,1)`. Both reverse orientation, but their images of that ray are opposite. Derivatives preserving the marked rays cannot conjugate one into the other: in `A₊ c₀ = c₁ A₋`, the two sides send the positive first ray to opposite rays.

Andersen–Ueno, math/0611087v1, §2, printed page 7, the gluing construction before Remark 2.3, imposes exactly `c(v₋) = v₊`; Remark 2.3 uses it for the comparison. Add this condition to the sewing data, and require the corresponding boundary identification to match base points. This preserves the general marked-surface construction.

## R03 (P2) — An uncut sphere has no distinguished marking edge

The advertised bijection with parameterizations fails in a case the section explicitly includes. Section 9.3.1, lines 9747–9753, includes closed and low-complexity surfaces but requires “a distinguished edge on each genus-zero component.” For `S²` with the empty cut system, the source has one isotopy class of parameterizations and the empty marking graph: there are zero edges from which to choose. Bakalov–Kirillov, math/9809057v1, Definition 3.1, printed page 5, explicitly specifies the empty graph for `n = 0`; Definition 3.3 and Proposition 3.4 use that convention.

Require a distinguished edge on each cut component with nonempty boundary, and specify the empty graph, with no distinguished edge, on a closed sphere component. Keep the closed-sphere case in the claimed bijection and complexes.

## C01 — The compatibility sentence still points to a Lagrangian adapter that §1.7.3 assigns to the consumer

In §9.3.1, lines 9780–9781, “the capped-homology/Lagrangian adapter of §1.7.3” obscures the repaired ownership boundary. Section 1.7.3, lines 960–962 and 981–983, supplies homology maps and explicitly assigns the Lagrangian construction to the consumer; `ModularFunctorsAndAnomalyReconstruction` §§0.2 and 5.1 take it up. Say “the capped-homology maps of §1.7.3” here, and retain compatibility with the Lagrangian construction in the consumer. No reverse supplier edge is needed.

## C02 — The conflicting edit in #7219 needs a declared merge order

The two heads cannot retain their downstream-consumer paragraph through an automatic text merge. In `TauCetiRoadmap/GeometricTopology/README.md`, this head inserts its modular-functor consumer immediately after “Nothing of AlgebraicTopology is consumed here” at lines 10850–10854. The same file in #7219 replaces that sentence with a Layer 11.6 dependency on AlgebraicTopology §§4.10 and 8.9, at line 10876. A three-way text comparison against `c27207d` conflicts at those lines. State which PR merges first and have the second rebase, preserving the consumer entry and the appropriately updated dependency statement.

## N01 — The module docstring does not list the newly added results whose carriers are not yet available

In `TauCetiRoadmap/GeometricTopology/Suggested.lean`, the “Not statable at the pins” list beginning at line 90 should also name marked-surface sewing and the full/maximal Lego–Teichmüller complexes, with their missing geometric sewing and marking-complex carriers. No substitute theorem or ad hoc encoding is needed.

## Verified sound

Earlier review: R01 is repaired: §1.7.3 now says “the choice and transport of a Lagrangian submodule belong to the consuming modular-functor roadmap,” and its Needs line and §9.3.1's use only local sections and the pins. The former §1.7.4's weighted construction is in `ModularFunctorsAndAnomalyReconstruction` §0.0. Earlier R02 is repaired: the cell list now explicitly contains “symmetry of the F-move” (line 9765), matching Bakalov–Kirillov §4.7. Earlier C01's TeX labels are replaced by rendered locators; C02's Wall target has moved to the consumer with its construction and sign; C03's dependency change is explained in the description; N01's dependency/consumer entries are present. Earlier C04's unowned microbundle contract is no longer present: the inherited ownership paragraph now names TopologicalManifolds §§1.2, 1.3, 1.5, 2.2 and 5.2. None of those old remarks is carried as a finding.

The mathematical rows below cover the added statements and the counting statement whose identifier is affected. The seeded targets lie outside the substantive change; the scoped additions to Layer 9's Dependencies do not change §§9.1 or 9.1.2's obligations.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 1.7.3, positive tangent rays | `e₁`, `2e₁`, `−e₁` | `[e₁]=[2e₁]`; `[e₁]≠[−e₁]` | Positive scaling retains the required distinction | none |
| 1.7.3, jet versus ray isotopy | Local derivatives `I`, `2I` | Jets differ; induced positive-projective maps both equal identity | Distinct notions are explicitly compared | none |
| 1.7.3, homology transport | Torus twist `T=[[1,1],[0,1]]`, `J=[[0,1],[−1,0]]` | `TᵀJT=J`; `T(a)=a`, `T(b)=a+b` | Intersection preserved | none |
| 1.7.3, disconnected transport | Two tori and interchange of components | `H₁=ℤ⁴`; block swap preserves `J⊕J` | Componentwise construction accommodates permutations | none |
| 1.7.3, blow-up/capping and Check | Sphere with two marked points | Annulus: rank `1`, radical rank `1`; capped sphere: rank `0=1−1` | Quotient, not unquotiented isomorphism | none |
| 1.7.3, boundary relation | Pair of pants | Three boundary classes, one sum-zero relation: rank `2`; quotient rank `0` | Matches §1.7 | none |
| 1.7.3, nonzero genus | Once-holed torus; genus two with two holes | `(rank H₁,rank radical,rank quotient)=(2,0,2),(5,1,4)` | Capped rank equals `2g` | none |
| 1.7.3, marked sewing independence | `c₀=diag(1,−1)`, `c₁=diag(−1,1)` | Determinants both `−1`; `c₀[e₁]=[e₁]`, `c₁[e₁]=[−e₁]` | Marked comparison fails without ray matching | R02 |
| 1.7.3, same-component nodal maps | Two points on `S²`; sew to `T²` | `H₁(S²)=0`, nodal `H₁=ℤ`, sewn `H₁=ℤ²`; `q₍*₎(a,b)=b` | `n₍*₎` injective, `q₍*₎` surjective, kernel `ℤa` | none |
| 1.7.3, seam in consumer's pullback | Same sphere-to-torus sewing, `L=0` | `q₍*₎⁻¹(n₍*₎0)=ℤa`; rank `1` in rank `2` | Seam retained | none |
| 1.7.3, different-component sewing | One point on each of two spheres | Unsewn, nodal and sewn first homology all `0`; sewn genus `0` | Separating case differs from handle creation | none |
| 1.7.3, inverse cutting | Torus cut along nonseparating `a` | Annulus rank `1`; capped rank `0`; sewing restores genus `1` and rank `2` | Seam and ray data needed for inverse comparison | none |
| 1.7.3, disjoint sewings | Two disjoint pairs on a sphere | Both orders give `χ=2−4=−2`, genus `2`, homology rank `4` | Numerical order control agrees | none |
| 1.7.3, disjoint union and reversal | Two marked spheres; oriented torus | Ranks add `0+0=0`; reversed pairing has `a·b=−1` instead of `+1` | Direct sum and sign agree | none |
| 9.3.1, cut systems and parameterizations | Uncut disc, annulus and sphere | All have genus `0`; respectively `1,2,0` boundary circles | No stability restriction required | none |
| 9.3.1, marking/parameterization bijection | Uncut `S²` | Source: one parameterization class, zero graph edges; required distinguished-edge choices: zero | Missing sphere convention | R03 |
| 9.3.1, rotation and boundary order | Standard three-holed sphere | `(1,2,3)→(3,1,2)→(2,3,1)→(1,2,3)` | `Z³=id`, three positions of distinguished edge | none |
| 9.3.1, cut removal | Two pants joined along one cuff | Boundary count `3+3−2=4`; Euler characteristic `−1−1=−2` | F endpoints have the same surface | none |
| 9.3.1, inverses and propagation | Move `E` and reverse; independent moves | `EE⁻¹` reduces to length `0`; `(E,id)(id,F)=(E,F)` in either order | Typed path operations agree | none |
| 9.3.1, F symmetry | Annuli on both sides: `n₁=n₂=2` | Source equation specializes to `ZF=F(Z⁻¹⊔Z)`; exponent `n₁−1=1` | Previously omitted relation now included | earlier R02 repaired |
| 9.3.1, complete source cells | BK §§4.7, 4.22 versus added list | Seven genus-zero named families, including F symmetry; three higher-genus equations on both lists | Counts and labels match | none |
| 9.3.1, S and T Check | Capped torus, `S=[[0,−1],[1,0]]`, `T=[[1,1],[0,1]]` | `(ST)³=S²=−I`; `S⁴=I` after capping | Matrix control agrees with the lift relation | none |
| 9.3.1, boundary twist retained | One-holed-torus lifts | BK (4.19): `S⁴=T_boundary⁻¹`; capping sends both to `I` | Capped matrices alone lose the boundary twist | none |
| 9.3.1, genus-zero connectivity/coherence | Pentagon in the five-holed-sphere refinement | Five edges alone give `π₁=ℤ`; attaching its pentagon cell kills the generator | Relations, not graph connectivity alone, give coherence | none |
| 9.3.1, all-genus coherence | Two paths `p,q` between fixed markings | Closed comparison `pq⁻¹`; specified cells make its class `1` in the presented groupoid | BK Theorem 4.24 supplies the substantive contraction | none |
| 9.3.1, maximal markings | Five-holed sphere | Three pants, two cuts; `3·3−2·2=5` remaining boundaries | Components satisfy the three-boundary bound | none |
| 9.3.1, refinement fibres and comparison | Four-holed sphere's associativity change | Two adjacent refinements; A is replaced by `F⁻¹F`, with identical endpoints | Lemma 5.2's contraction remains a proof target | none |
| 9.3.1, transition-map uniqueness | `p,q` with relation image identity | `F(p)F(q)⁻¹=1`, hence `F(p)=F(q)` | Genuine complex supplies the premise | none |
| 9.3.1, homology compatibility | Annulus capped to sphere | Map `ℤ→0`; radical quotient `ℤ/ℤ=0`; Lagrangian adapter owned downstream | Citation wording is stale | C01 |
| Existing §9.3 item 1 (R01) | Closed genus two; four-holed sphere | Cuffs/pants `(3,2)` and `(1,2)`; `3·2=2·3` and `3·2=2·1+4` | Counting statement retained, identifier shadowed | R01 |

Downstream use: marked-surface sewing, five clauses: actual surfaces/rays → §1.7.3; homology/intersection → §§1.7 and 1.7.3; collars/isotopy → §§1.1 and 3.3; nodal maps/seam → §1.7.3; Lagrangian pullback → ModularFunctorsAndAnomalyReconstruction §0.2. R02 supplies the missing ray-matching hypothesis.

Downstream use: path-independent modular-functor transitions, four clauses: markings/parameterizations → added §9.3.1; moves and complete cells → its second paragraph; maximal refinements → its third paragraph; functorial realization → ModularFunctorsAndAnomalyReconstruction §§2.4 and 5.1. R03 supplies the missing sphere convention; R01 preserves the old counting record.

The unchanged overview's headlines include Markov, Mostow, Kneser–Milnor, Moise/Radó, Heegaard stabilization and pants decompositions; it also identifies externally proved end theorems. This change adds the marked sewing comparisons and the full/maximal marking-complex coherence theorem. Neither new construction is a native carrier in the searched pinned geometric-topology APIs, and neither has a replacement signature in the unchanged Lean file (N01).

- Sources: opened all 25 distinct locator units in the two added Source paragraphs, expanding numbered ranges; 16 BK, 8 Andersen–Ueno, 1 Andersen–Petersen; the 15 seeded targets are untouched and unaffected.
- Libraries: opened Mathlib `AlgebraicTopology/FundamentalGroupoid/Basic.lean:285`; TauCeti `AlgebraicTopology/FundamentalGroupoid/Pushout.lean:420` and `AlgebraicTopology/Singular/MayerVietoris/Basic.lean:188,232,246,260`; these supply groupoids and exact sequences, not marked complexes.
- Dependencies: resolved the 10 local prerequisites of the additions, plus the consumer's §§0.0–0.2, 2.4 and 5.1; zero added Needs citations to another roadmap; native Mayer–Vietoris and groupoid van Kampen replace the earlier reverse edges.
- Checks: every supplied automatic check passed; reruns give `depcheck: 153 roadmaps, 803 edges, 0 problem(s)` and `sections: 0 finding(s) against c27207d54e20 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: direct elaboration and a clean `#check @name` probe for all 40 actual theorems exit 0, with only 40 `sorry` warnings; no dropped section binder; separate one-tactic `simp`, `rfl`, `infer_instance` trials leave all 40 admitted.
- Record/fingerprints: all 11 base layers and old statements remain; 54 folder entries read, 53 editorial changes confined to scoped layer dependency prose, one strengthened identifier reassignment (R01); no unauthorized outside-file change; `core = true` present.
- Pull-request prose: the repaired ownership and F-symmetry descriptions match this head; the reassignment is disclosed but remains impermissible (R01); conflicting merge order is unstated (C02).
- Filed text: none found.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, SuturedManifoldsAndTautFoliations, GeometrizationAndItsConsequences, SurfacesInFourManifolds and GraphManifolds; none owns the added marked/rayed-surface sewing or Lego complex. GeometricTopology owns those geometric inputs; ModularFunctorsAndAnomalyReconstruction owns their Lagrangian and weighted extensions. Other open edits #3784, #6810, #7229, #7237, #7657, #7658 and #7660 merge cleanly in the supplied comparison; #1791's conflict is in BelyiMaps, outside this review, and #7219's conflict is C02. Object searches covered main, open heads and board packages; no second owner of the additions was found.

Source independence: changed passages only; 9 prose passages compared with 3 sources, with no copied prose or imported figure/table found. Bakalov–Kirillov has the largest share of the additions' distinct numbered locator units, 16 of 25, excluding duplicate bibliography entries. No layer is added, removed or reordered, so the arrangement comparison is not applicable to this change.

Research link: Andersen–Ueno (2012) uses marked-surface sewing for genus-zero determination of modular functors; Bakalov–Kirillov (2000), Introduction and Theorems 4.9/4.24, gives the coherence of surface parameterizations used to construct them. Andersen–Petersen (2017) constructs modular functors from modular tensor categories. These connections are stated in the sources read and in the consumer's purpose.

Scope: mainstream mathematics — surface topology: Bakalov–Kirillov, Transformation Groups 5 (2000), verified at [Springer](https://link.springer.com/article/10.1007/BF01679714); Andersen–Ueno, Quantum Topology 3 (2012), verified at [EMS](https://ems.press/content/serial-article-files/36768); Andersen–Petersen, Travaux Mathématiques 25 (2017), verified from the [published article's title page](https://findresearcher.sdu.dk/ws/portalfiles/portal/156239854/JEA_W.E.Petersen.pdf). No source author matches jcguu95; native manifolds and homology supply the starting objects.

## Not verifiable

- No missing source text for the changed claims: the explicitly cited arXiv versions were read; published versions were used to verify venues, not substituted for their numbering.
- The unchanged roadmap's full theorem catalogue and untouched seeded sample were not re-certified in this change review; the build and mechanical checks still covered the whole folder.

## Source issues

- **Error** in ap (Andersen–Petersen, arXiv:1602.04907v2) at Proposition 5.1.1, printed page 12: the source says the blow-up-to-capped-surface map induces an isomorphism on homology; it should be an isomorphism on first homology only after quotienting by the boundary radical; affects the proof. The annulus-to-sphere example has ranks one and zero; §1.7.3 already avoids this error.

## For the human reviewers

- none
