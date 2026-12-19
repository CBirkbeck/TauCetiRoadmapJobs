# Review of BirmanHildenTheory (pull request #7183 at 4d93ec2)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: item 2 of §2.2 (disjoint isotopic preimages force isotopic curves) is false as stated, because it is asserted for every cover and every pair of simple closed curves, while it holds only for essential curves whose preimage components are essential, as under full ramification. All eight findings of the previous review are repaired at this head. There is one small correction (a sentence of the pull request's description) and one format note; nothing is left for a human to decide.

## R01 (P2) — Item 2 of §2.2 is false without the hypotheses that the curves are essential and the cover fully ramified

An implementer cannot prove the target as written, and §2.3 cites it. §2.2 (line 397) opens "For a cover with `χ(S°) < 0`, transverse simple closed curves `α`, `β` in `X° ∖ B`", and item 2 (line 402) reads "if `α̃` and `β̃` are disjoint and isotopic, then `α` and `β` are isotopic in `X° ∖ B`". Neither essentiality nor full ramification is assumed.

Two instances on which it fails:

- *Inessential curves, a regular cover.* Take the hyperelliptic cover `S_2 → S²` with its six branch points, and let `α`, `β` be the boundaries of disjoint small discs about two different branch points. Each preimage is one circle bounding a disc about a Weierstrass point, which is unmarked, so `α̃` and `β̃` are disjoint and isotopic in `S_2`. But `α` and `β` enclose different marked points, so they are not isotopic in `S² ∖ B`.
- *Essential curves, a cover that is not fully ramified.* Take the simple threefold cover `S_g → S²`, `g ≥ 2`, with monodromy `(12), (23), (23), (12), (12), …, (12)` at its `2g + 4` branch points. Let `α` enclose the first two branch points and `β` the next two. Each has monodromy a 3-cycle, so its preimage is one curve; that curve bounds the preimage of the enclosed disc, of Euler characteristic `3·1 − 2 = 1`, a disc. So `α̃` and `β̃` are disjoint trivial curves, isotopic in `S_g`, while `α` and `β` are essential and not isotopic.

The source has the same gap (Winarski, Lemma 4.5, is stated for any finite cover and any curves), and its proof's step "homotopic and disjoint, so they bound an annulus" needs essential curves. The use in §2.3 is sound, since there the curves are essential and the cover fully ramified.

The smallest change: state item 2 as "if the cover is fully ramified, `α` and `β` are essential, and `α̃` and `β̃` are disjoint and isotopic, then `α` and `β` are isotopic in `X° ∖ B`". Add to its route the step the annulus argument rests on: under full ramification every component of the preimage of an essential curve is essential in `S°`. (If a component bounds a disc `Δ` containing no other component, `Δ` covers with some degree `m` a disc bounded by `α` containing `r` branch points, each with at most `m/2` preimages in `Δ`; Riemann–Hurwitz gives `1 ≤ m − r·m/2`, so `r ≤ 1`. For a once-punctured disc the same count gives `r = 0`.) The first instance above would serve as a negative-control Check.

## C01 — The description lists a source the README does not cite

The description's sources paragraph says "Birman–Hilden 1971 and 1973, Maclachlan–Harvey, Perron–Vannier, Kerckhoff, Wolpert's *Geodesic length functions and the Nielsen problem* and the Farb–Margalit Primer could not be read". The README at this head cites no work of Wolpert (its §1.3 now rests on Kerckhoff's theorem as restated by Afton–Calegari–Chen–Lyman). Drop "Wolpert's *Geodesic length functions and the Nielsen problem*" from that sentence.

## N01 — The Margalit–Winarski reference gives the arXiv title with the journal's volume and pages

The published article (Bull. London Math. Soc. 53 (2021), 643–659) is titled "Braid groups and mapping class groups: The Birman–Hilden theory"; "The Birman–Hilden theory" is the title of arXiv:1703.03448v1. A reader searching the journal by the title given will not find it; give both titles, or the published one with the arXiv version named as now.

## Verified sound

Earlier findings, at this head:

- R01 (degree-two lifting false): repaired. `exists_lift_of_degree_two_of_sphere` now carries `(hfr : IsFullyRamified p (B : Set X) e)`.
- R02 (cover unramified over punctures): repaired. Conventions: "in the sense of `TauCeti.IsBranchedCover p (B ∪ Q) e`, whose marked values need not be branch values".
- R03 (punctured Dehn–Nielsen–Baer injectivity unowned): repaired. New §1.5 states it for `2g − 2 + |M| > 0`; §§1.1, 1.3 and 4.4 cite §1.5.
- R04 (punctured Winarski absent from Lean): repaired. `hasBirmanHildenProperty_of_isFullyRamified_punctured` is stated and elaborates.
- R05 (simple cover vacuous for `B = ∅`): repaired. §0.1: "*simple* (`B ≠ ∅`, and every fibre …)"; the summary sentence carries Theorem 1.3's hypotheses.
- R06 (Check of §2.2): repaired. "Without full ramification, item 1 does not make `p(B̃)` free of branch points".
- R07 (Joukowski image): repaired. "the closed region bounded by the ellipse with foci `±1`".
- R08 (Margalit–Winarski section numbers): repaired. §§4.1–4.3 cite §6, §4.4 cites §7, §2.5 and Scope cite §11; checked against arXiv v1.
- C01–C05: all applied ("mentioned in Margalit–Winarski, §4"; the chain relation `= 1`; Proposition 2.8 no longer "as cited by Winarski"; the docstring names five unstated headlines; the description says "four inputs").

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 lifting | `z²`, `h = 2z`; shear on the `(2x, y)` torus cover | `(√2 w)² = 2w²`; `(0,1) ↦ (1,1)`, outside `{a even}` | holds | none |
| 0.4 deck injective | torus translation `(1/2, 0)`; `ι` on `S_g` | `χ = 0` and isotopic to id, so hypothesis needed; `ι` acts by `−1` on `H₁` | holds; Winarski §1 cites Primer 7.7 | none |
| 0.5 BH property | `T² → S²`, 4 branch points, translation `(1/2,0)` | swaps `e0↔e1`, `e2↔e3`, no fixed branch point; MW Prop. 3.1 has `χ < 0`, no boundary | holds | none |
| 1.1 unbranched | roots: `y^m = x^m` in cyclic centralizer; `X° = S_{0,3}` | `ℤ`: `my = mx ⇒ y = x`; `2g−2+|M| = 1 > 0`, §1.5 applies | holds; ALS Prop. 3, Cor. 4 match | none |
| 1.2 curves fixed | `S_{0,3}`; `S_{0,4}`; once-punctured torus | no essential curves, `Mod^±` order 12; stabilizer of all slopes is `V`, resp. `±I` | holds | none |
| 1.3 Kerckhoff, finite type | `S_{0,3}`; half twist of `S_{0,4}` | six Möbius maps and conjugation: `S_3 × ℤ/2`; infinite order, not realized | holds; ACCL Theorem 1 matches | none |
| 1.5 punctured DNB | `n = 2`: `c_2⁻¹ = ∏[a_i,b_i] c_1`; `n ≥ 3` in `H₁` | cyclically reduced length `4g + 1 ≠ 1`; `c_3 = −c_1 − c_2 ≠ ±c_1` | holds | none |
| 2.1 IPP ⇒ BH | closed unbranched; `X° ∖ B = S_{0,3}` | `χ(S°) < 0` forces `2g − 2 + |B ∪ Q| > 0` (sphere ≤ 2 points gives `χ(S) > 0`) | holds; Winarski 4.1, 4.2 | none |
| 2.2 item 1 | degree-one restriction to the bigon | injective on `∂B̃`, degree 1, so unbranched; no NU needed | holds | none |
| 2.2 item 2 | peripheral `α`, `β` on hyperelliptic `S_2`; simple 3-fold cover | preimages trivial, isotopic; `α`, `β` enclose different marked points; `χ = 3 − 2 = 1` | false as stated | R01 |
| 2.3 Winarski (Lean, both forms) | degree 1; `(1,1,3)` cover; `Q = ∅` | forces `B = ∅`; `χ = 10 − 12 = −2`; punctured form reduces to closed one | holds; Winarski Thm 1.1 | none |
| 2.5 failures | simple 3-fold over `2g+4` points; sphere, 2 branch points | `χ = 6 − (2g+4) = 2 − 2g`; `χ(S) = 2n − 2 > 0`, excluded | holds; Winarski 1.2, 1.3 | none |
| 3.1 lifting (Lean) and half twist | `z²` marked at `{0,1,∞}`; Joukowski angle | excluded by `hfr`; `θ(1/ρ) = 2π − θ(ρ)`, `θ(1) = π` gives `z ↦ −z` on `[−1,1]` | holds | none |
| 3.2 `SMod(S_g)` | `g = 1` matrices; presentation mod `ι` | `(T_aT_bT_a)² = −I`, fourth power `I`; quotient is Magnus' presentation | holds; MW §4 | none |
| 3.3 genus two | abelianization; Lickorish circles | `t^30 = t^20 = 1 ⇒ ℤ/10`; `3g − 1 = 2g + 1 = 5`, a chain | holds | none |
| 3.4 genus one, marked | `T² ∖ {x̂}` | `χ = −1`; `B_3/⟨Δ²⟩ ≅ PSL₂(ℤ)`; `x̂` ramified over `∞ ∈ Q`, allowed now | holds | none |
| 4.1 `B_{2g+1}` | `g = 0`; `L(Δ²)` | `B_1 = 1`; `((T_{c_0}⋯T_{c_{2g−1}})^{2g+1})² `: exponent `4g + 2`, even-chain relation | holds; MW §6 | none |
| 4.2 `B_{2g+2}` | `g = 0` annulus | capped `χ = 0`, §2.3 excluded; `B_2 ≅ ℤ ≅ Mod(annulus)` directly | holds; MW §6 | none |
| 4.4 Magnus (Lean) | `n = 0, 1`; `(n,k) = (2,2), (3,2)`; `k = 1` | braid group trivial; `χ = 1 − (n−1)(k−1)`: `0`, `−1`; `k = 1` excluded by `hk` | holds; MW §7 | none |
| 5.2 classification | `(1,−1)` in `ℤ/n`; `(1,1,3)` in `ℤ/5` | `n = 2` is case 1, `n ≥ 3` case 2; needs `ψ(1) = 3` and `ψ(1) = 1` | holds; GW Thm 1.1, Lemmas 2.1, 2.2 | none |
| 5.3 superelliptic | `χ ≥ 0 ⟺ 2 ≥ m(n − 1)`, `k = mn` | exactly `(2,2), (2,4), (3,3)`; `(3,6)`: `χ = −6` | holds; GW Thm 1.3 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | MordellLawrenceVenkatesh §5.24 | yes | yes | verified; includes branched covers away from branch points |
| 0.3 | MappingClassGroupsAndCanonicalRepresentations §0.1 | yes | yes | exists |
| 0.4 | ComplexCurveModuli §0.4 | yes | yes | exists |
| 0.4 | GeometricTopology §11.2.1 | yes | yes | exists |
| 0.4 | TeichmullerGeometry §§0.5, 1.1 | yes | yes | verified; §0.5 is the closed case, finite area owned here |
| 1.1 | ComplexCurveModuli §0.4 | yes | yes | exists |
| 1.1 | FreeGroupsAndLimitGroups §§1.4, 6.2, 6.3 | yes | yes | verified; §6.3 item (4) torsion-free |
| 1.2 | GeometricTopology §§9.3, 1.7.2 | yes | yes | verified; bigon criterion is item 7 |
| 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §1.4 | yes | yes | exists |
| 1.2 | TeichmullerGeometry §5.5 | yes | yes | verified; closed case, marked form owned here |
| 1.3 | ComplexCurveModuli §0.4 | yes | yes | exists |
| 1.3 | TeichmullerGeometry §8.2 | yes | yes | verified; finite subgroups of `Mod±`, closed surfaces |
| 1.5 | FreeGroupsAndLimitGroups §§1.4, 1.5, 6.2 | yes | yes | verified |
| 1.5 | MappingClassGroupsAndCanonicalRepresentations §§0.1, 0.2 | yes | yes | verified; §0.2 has "no nontrivial element is conjugate to its inverse" |
| 1.5 | TeichmullerGeometry §§0.0d, 5.4 | yes | yes | verified; `isotopicRel_of_homotopicRel`, `dehn_nielsen_baer` (genus ≥ 1) |
| 2.2 | GeometricTopology §9.3 | yes | yes | verified |
| 2.2 | TeichmullerGeometry §0.0g | yes | yes | exists |
| 2.5 | MordellLawrenceVenkatesh §§5.11, 5.25 | yes | yes | verified §5.25 |
| 3.1 | GeometricTopology §1.7.2 | yes | yes | exists |
| 3.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §1.3 | yes | yes | exists |
| 3.1 | TeichmullerGeometry §0.0g | yes | yes | exists |
| 3.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2 | yes | yes | verified; Magnus presentation |
| 3.3 | GeometricTopology §1.7.2 | yes | yes | verified; Lickorish's `3g − 1` circles |
| 3.3 | TeichmullerGeometry §8.5 | yes | yes | verified; genus-two kernel |
| 3.4 | MappingClassGroupsAndCanonicalRepresentations §0.4 | yes | yes | verified; `SL₂(ℤ)` in its Checks |
| 3.4 | SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2 | yes | yes | verified |
| 4.1 | MappingClassGroupsAndCanonicalRepresentations §0.4 | yes | yes | verified; infinite-order boundary twists |
| 4.1 | MordellLawrenceVenkatesh §§5.21, 5.25 | yes | yes | verified §5.25 |
| 4.1 | SurfaceBundlesAndMappingClassGroupsOfSpheres §§2.3, 3.2 | yes | yes | verified §3.2; kernel `⟨T_{∂D}⟩` |
| 4.2 | MappingClassGroupsAndCanonicalRepresentations §0.4 | yes | yes | verified |
| 4.3 | MappingClassGroupsAndCanonicalRepresentations §0.4 | yes | yes | verified |
| 4.4 | GeometricTopology §4.2.8 | yes | yes | verified; Artin.A, fixes the boundary word |
| 4.4 | SurfaceBundlesAndMappingClassGroupsOfSpheres §§2.2, 2.4, 3.2 | yes | yes | verified §3.2 |
| 5.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §1.1 | yes | yes | exists |
| 5.3 | TeichmullerGeometry §0.0g | yes | yes | exists |

Downstream use: Winarski's theorem with punctures (summary headline 1, §2.3), 7 clauses: cover data → `TauCeti.IsBranchedCover p (B ∪ Q) e`; full ramification → §0.1, `IsFullyRamified`; `χ(S°)` → `TauCeti.eulerChar` minus `|p⁻¹(Q)|`; mapping classes → `TauCeti.ambientIsotopicToIdSubgroup`, `TauCeti.restrictComplHomeomorph`; finite order → §1.2; realization → §1.3 with §1.5; isotopy projection → §§2.1, 2.2 (item 2 as used there holds; as stated, R01).

Downstream use: `SMod(S_g)/⟨ι⟩ ≅ Mod(S_{0,2g+2})` (§3.2), 5 clauses: the cover and `ι` → §3.1; `LMod = Mod` → §3.1, `exists_lift_of_degree_two_of_sphere`; the property → §2.3, `hasBirmanHildenProperty_of_isFullyRamified`; `Φ` and `SMod` → §0.3 (no Lean carrier, named in the module docstring); half-twist generators → SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2.

Downstream use: Magnus' question (§4.4, `eq_one_of_artin_action_quotient_trivial`), 7 clauses: `B_n` → `TauCeti.BraidGroup`; `ρ_n` → GeometricTopology §4.2.8, `artinImage`; `F_{n,k}` → `powerNormalClosure`; the cyclic cover, ramified over `∞ ∈ Q` → §4.4 with Conventions; trivial action ⇒ isotopic to the identity → §1.5; the property for `S°` → §2.3, punctured Lean form; trivial centre → Mathlib `Monoid.CoprodI.Word`.

- Source locators checked against the text: every locator of the 15 sampled targets into Winarski (arXiv v1), Margalit–Winarski (arXiv v1), Ghaswala–Winarski (arXiv v2), Aramayona–Leininger–Souto (arXiv v1) and Afton–Calegari–Chen–Lyman (arXiv v3); all agree. The README flags none as unverified.
- Library declarations opened at the pins: `TauCeti.IsBranchedCover` (`TauCeti/Geometry/Manifold/BranchedCover.lean`; surjective, marked values need not be branch values), `TauCeti.homeomorphPreservingSet` and `TauCeti.restrictComplHomeomorph` (`TauCeti/Topology/Homeomorph/PreservingSet.lean`), `TauCeti.AmbientIsotopy`, `TauCeti.ambientIsotopicToIdSubgroup`, `TauCeti.restrictComplAmbientMappingClassHom`, `TauCeti.eulerChar`, `TauCeti.BraidGroup`, `sigma`, `strand`, `strandSucc`, `TauCeti.annulusDehnTwist`, Mathlib `SpecialLinearGroup.SL2Z_generators`.
- Cross-roadmap citations resolved: 35 rows above, all against main; all eight suppliers are on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The elaborated types were compared with the README statements: `IsFullyRamified` mentions no topology, so the two topology binders it lacks are not a loss; nothing else differs.
- One-tactic probe, decided by reading: the five theorems are Winarski's theorem (two forms), its isotopy corollary, the degree-two lifting theorem and Magnus' question; none restates a definition or follows from one library lemma. The five definitions have real bodies and each is used by a stated theorem.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Venues, from Crossref records: Margalit–Winarski, Bull. London Math. Soc. 53, 643–659; Winarski, Geom. Dedicata 177, 213–227; Ghaswala–Winarski, Michigan Math. J. 66, 885–890.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres, TeichmullerGeometry, MappingClassGroupsAndCanonicalRepresentations (main) and searched the open heads, SeifertFiberedSpaces and SurfaceGroupCharacterVarieties among them, for the objects. Shared objects and owners: Nielsen realization, the Alexander method, the trivial automorphism kernel and Dehn–Nielsen–Baer for closed surfaces are TeichmullerGeometry's (§§8.2, 5.5, 0.5, 5.4), their marked and finite-area forms are owned here; braid groups, `Mod(S_{0,n})` and genus-zero orientation-preserving injectivity are SurfaceBundlesAndMappingClassGroupsOfSpheres' (its scope leaves Birman–Hilden theory beyond the four-punctured sphere out); SeifertFiberedSpaces owns Dehn–Nielsen–Baer for closed cone orbifolds, a different object. No other roadmap owns `SMod`, `LMod` or the lifting map.

Source independence: 14 passages compared with 5 sources, none shared beyond formulas and definitions that can be written only one way; largest share MargalitWinarski, about 20 of 52 locators; contents compared with MargalitWinarski (§§2–11): independent. The roadmap puts the unbranched case and the proof (Layers 1–2) before the applications, the source after; Layer 1's inputs and Layer 5 have no counterpart there; Layers 3–4 follow Layer 2 because §§3.2 and 4.1 need §2.3.

Research link: Layers 2–4 are the Birman–Hilden theorem and its braid-group embeddings, used by Bigelow–Budney and Korkmaz for the linearity of `Mod(S_2)` and by Brendle–Margalit–Putman (2015) for the hyperelliptic Torelli group; Layer 5 is Ghaswala–Winarski's correction of Birman–Hilden 1973, Theorem 5 (rests on MargalitWinarski §§5, 6, 11, read).

Scope: mainstream mathematics — headline targets in Winarski, Geom. Dedicata 177 (2015); Margalit–Winarski, Bull. London Math. Soc. 53 (2021); Aramayona–Leininger–Souto, Geom. Topol. 13 (2009); Ghaswala–Winarski, Michigan Math. J. 66 (2017); venues verified from Crossref records and the arXiv texts' bibliographies. No author matches the pull request's.

## Not verifiable

- Birman–Hilden 1971 and 1973, Maclachlan–Harvey 1975, Perron–Vannier 1992, Kerckhoff 1983: not openly available; the README cites them through texts that were read.
- Farb–Margalit, *Primer* (Propositions 2.8 and 7.7, Theorems 8.8 and 9.2): a book with no open copy; cited by locator alone.
- The published versions of Margalit–Winarski and of Winarski: only the arXiv versions the README names were read.

## Source issues

- **Error** in Winarski at Lemma 4.5, printed p. 15: the source says disjoint isotopic preimages force isotopic curves, for any finite cover and any simple closed curves; it should be assumed that the curves are essential and their preimage components essential, as under property NU; affects a stated result.
- **Misprint** in MargalitWinarski at §4, the genus-two presentation, printed p. 6: the source says the commutation relations hold for `|i − j| > 2`; it should be `|i − j| ≥ 2`, the braid relations of `B_6`; affects nothing.

## For the human reviewers

- none
