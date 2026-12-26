# Review of SpinGeometry (pull request #9035 at b358030)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `2115292`. The new §4.5's transport, group extension, conjugation action, isotopy invariance and Checks have no blocking defect; I checked their providers, ownership, downstream uses and elaboration. Accepted with two small citation corrections and two optional format notes; no approval question remains beyond the human's final review.

## C01 — §4.5 should name the providers of pullback compatibility and homotopy invariance

The Needs line of §4.5, `TauCetiRoadmap/SpinGeometry/README.md`, lines 1523–1524, attributes “its compatibility with pullback” to G4.4. G4.4 supplies the torsor, but its explicit pullback law concerns direct sums (lines 1316 and 1335), not twisting. The isotopy route at lines 1499–1501 also uses homotopy invariance without naming its provider in this section.

The inputs exist: `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` in `TauCeti/Topology/VectorBundle/OrthonormalFrame/Twist.lean`, line 312, supplies twisting compatibility; TopologicalKTheory T6.4, item 4, supplies homotopy invariance for numerable principal bundles, applicable to the double covers representing H¹. The latter is already credited in this roadmap's supplier contract and Layer 4 Dependencies. Name these alongside G4.4's torsor in §4.5's Needs line, and credit the pinned twisting law in the route. This corrects attribution without changing a result or adding a supplier edge.

## C02 — `TauCeti.Diff` is the ambient group, not the orientation-preserving subgroup

The parenthetical “orientation-preserving diffeomorphisms (Tau Ceti `TauCeti.Diff`)” in §4.5, line 1487, points to all self-diffeomorphisms: `TauCeti/Geometry/Diffeomorphism/Group.lean`, line 269. The intended subgroup is `Diffeomorph.orientationPreservingSubgroup`, in `TauCeti/Geometry/Manifold/Orientation/Preserving.lean`, line 918. Name that declaration in the parenthetical and Needs line, retaining `TauCeti.Diff` as the ambient group. The mathematical subgroup assertion itself is correct.

## N01 — Three circles would test the direction of conjugation

The two-circle swap in §4.5, lines 1505–1507, tests noncentrality but is its own inverse. A cyclic permutation of three circles sends `(−1,+1,+1)` to `(+1,−1,+1)` under the stated action; composition with f instead would give `(+1,+1,−1)`.

## N02 — The existing lists could record §4.5's inputs and consumer

An appended sentence in Layer 4 Dependencies, the Tau Ceti supplier list and Downstream consumers could record `TauCeti.Diff`, `TauCeti.Diffeotopy` and the use of §4.5 by RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2 (`TauCetiRoadmap/SpinGeometry/README.md`, lines 1531, 2446 and 2342). These are bookkeeping suggestions, not missing mathematical inputs.

## Verified sound

Previous review: no P1/P2 findings to repair. Its C01 is not repaired: §4.5 still says “G4.4's torsor of lifts and its compatibility with pullback”; its C02 is not repaired: the parenthetical still identifies `TauCeti.Diff` with orientation-preserving diffeomorphisms. Both remain nonblocking for the reasons above. The folder is unchanged since that review; its Scope line is repeated below.

Removing precisely the new §4.5 reproduces the merge-base README byte for byte. All old layers, ids, statements and tags survive; 4.5 was free and ends Layer 4 before Examples. No list or contents line was added. `Suggested.lean` and `metadata.toml` are unchanged, and `core = true` is present. The outside-folder diff, excluding the five authorized folders and their fingerprint record, is empty. The description's supplier-additions paragraph accurately describes this folder's change.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §4.5 transported structure | S¹, f(θ)=θ+a sin θ, abs(a)<1 | f*g=(1+a cos θ)²dθ²; df has positive factor 1+a cos θ; normalized derivative is +1 | Both circle structures preserved; none |
| Metric independence | Circle metrics g and 4g | Metric transport scales unit frames by 1/2; return scales by 2; composite is 1 | Same lift class; none |
| Preservation depends on class | P′≃P and P≃f*P | P′≃P≃f*P≃f*P′; reversing the equivalence gives the converse | Both directions; none |
| Subgroup and products | Preserving f,h; f⁻¹ | (f∘h)*P≃h*f*P≃P; (f⁻¹)*P≃(f∘f⁻¹)*P≃P | Closed under products and inverses; C02 |
| Kernel of the extension | Point; S¹; two circles; empty manifold | Locally constant signs have 2,2,4,1 elements respectively; frame-preserving automorphisms have the same counts | H⁰ kernel; none |
| Lifts form a torsor | A chosen lift Φ and another Ψ | ΨΦ⁻¹ is a unique sign automorphism; signs ±1 give the two lifts on a connected nonempty base | Free and transitive; none |
| Conjugation | Three circles; f:i↦i+1 | ΦεΦ⁻¹ at x multiplies by ε(f⁻¹x); (−,+,+)↦(+,−,+), not (+,+,−) | Inverse direction correct; N01 |
| Centrality on connected M | Constant signs ±1; disconnected swap | (±1)∘f⁻¹=±1; (−,+)∘swap=(+,−)≠(−,+) | Connected case central; general case need not be |
| Isotopy invariance | S¹, f_t(θ)=θ+ta sin θ | ∂θf_t=1+ta cos θ>0; i₀*pr*=i₁*pr*=id; difference class restricting to 0 is 0 | Endpoint preserves P; C01 |
| Pullback of twisting | Cocycles εᵢⱼ and gᵢⱼ | f*(εᵢⱼgᵢⱼ)=(εᵢⱼ∘f)(gᵢⱼ∘f); the two twisted pullbacks coincide | Pinned comparison supplies it; C01 |
| Two-circle Check | Identical spin structures, swap | Kernel element (−1,+1) becomes (+1,−1) | Noncentral extension; none |
| Identity and circle Check | Degree-one lift h:ℝ→ℝ of f | h_t=(1−t)x+th(x); h_t′=1−t+th′>0; h_t(x+1)−h_t(x)=1 | Diffeotopy exists; identity has lifts ±1 |
| Torus base structure P₀ | R(x,y)=(−y,x) | dR=[0,−1;1,0], det=1; its constant Spin(2) lifts are ±exp(iπ/4) | P₀ preserved; none |
| Torus four twists | Classes 0,a₁,a₂,a₁+a₂ | R* sends them to 0,a₂,a₁,a₁+a₂ | Exactly two fixed classes; none |
| Orientation-reversal Check | S¹, r(θ)=−θ | dr(∂θ)=−∂θ; frame orientations are −o and o, unequal | No orientation-preserving equivalence; none |
| Rank-zero convention | Point with geometric μ₂ lift | Spin cover kernel is μ₂ with 2 elements; H⁰(point;ℤ/2)=ℤ/2 | Uses G4.2's geometric branch; none |
| G4.4 torsor used by §4.5 | S¹ and T², one fixed orientation | H¹ has 2 and 4 elements; twisting twice adds 2a=0 | 2 and 4 classes; none |
| Unchanged rank-two headline | TS²; Euler class 1 on S²; torsion class on ℝP² | 2=2·1: spin; 1∉2ℤ: not spin; nonzero e∈ℤ/2, 2H²=0: not spin | Both sides agree, including torsion |

§4.5 has no direct citation of another roadmap in its Needs line; its local and pinned inputs, and the already-owned homotopy input identified in C01, resolve as follows.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | G4.2 | README lines 1168–1272 | Yes: pullback, frame-preserving equivalences and metric transport, with composite homotopy comparison | Includes low-rank conventions |
| 4.5 | G4.4 | README lines 1311–1366 | Torsor yes; twisting/pullback law is not explicitly attributed there | C01 |
| 4.5 | Tau Ceti `TauCeti.Diff` | Group.lean:269 | Ambient group yes; not the named orientation-preserving subgroup | C02 |
| 4.5 | Tau Ceti `TauCeti.Diffeotopy` | Diffeotopy/Basic.lean:102 | Yes: starts at identity; every time slice invertible | Same smooth convention |
| 4.5 route | TopologicalKTheory T6.4 | Main README, item 4, lines 1729–1763 | Yes: restrictions of numerable bundles over X×I are isomorphic | Already in Layer 4 Dependencies; C01 names it locally |

Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2, five clauses: preservation and chosen lifts → §4.5 definition; subgroup → second bullet; independence from metric → first bullet; Diff₀ preserves P → isotopy bullet; H⁰-torsor and connected two-lift count → second bullet. The consumer's supplier contract states these same clauses.

Headline inventory (unchanged): spin obstruction and torsor; integral rank-two criterion; intrinsic Dirac operator and closed realization; Bochner/Lichnerowicz and de Rham comparisons; compact-support symbol and real index; quaternionic index parity. The Lean file states the rank-two criterion. §4.5 introduces no replacement for these headlines; the native frame-lift, pullback and metric-change APIs are inputs to its geometric diffeomorphism transport, not an existing spin-diffeomorphism extension.

Overlap check: read SpinRepresentations, SeibergWittenTheory, SpectralManifolds, CharacteristicClasses and SmoothBundlesConnections, including the listed #6810 heads and CharacteristicClasses #2772. The #6810 copies equal main. SpinRepresentations owns the group/representation theory; CharacteristicClasses owns characteristic classes and general frame metric transport; SmoothBundlesConnections owns principal-bundle infrastructure; SpinGeometry owns the spin lifts and their new diffeomorphism extension. SeibergWittenTheory's Spinᶜ invariant naturality and SpectralManifolds' reconstruction are distinct. Searches of main, open heads, packages and both pins found no second owner of §4.5. #6810's SpinGeometry equals the merge base and does not conflict. The reported C-1.6 collision belongs to ComplexComparisonPartII's separate review, not this folder's addition.

- Sources read: Nicolaescu §12.2.3, Proposition 12.2.25 and Remark 12.2.28, pp. 668–669, and Exercise 12.2.30, p. 670; Kirby Chapter IV, pp. 33–35. The 15 seeded targets are untouched and unaffected; none required a new locator audit in this change review.
- Pinned declarations opened: `TauCeti.Diff` (Geometry/Diffeomorphism/Group.lean:269), `TauCeti.Diffeotopy` (Diffeotopy/Basic.lean:102), `Diffeomorph.orientationPreservingSubgroup` (Geometry/Manifold/Orientation/Preserving.lean:918), `OrthonormalFrameLift.twistPullbackEquiv` (Topology/VectorBundle/OrthonormalFrame/Twist.lean:312), and the frame-lift, metric-change and sign-twist definitions in that hierarchy.
- Dependency check: `depcheck: 159 roadmaps, 830 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Independent `lake env lean` elaboration exited 0 with only the expected `sorry` warning.
- Two actual declarations checked with `#check @name`: no lost hypotheses or changed signatures. The rank-two theorem does not close with `simp`, `rfl` or `infer_instance`; the near-matches are not this criterion.
- Fingerprints: no existing unit of this folder changes fingerprint. No unauthorized file change; no new list entry to audit.
- Filed text: none found.

Source independence: changed passages only — 8 passages compared with 2 sources, with no copied prose, tables or examples detected. §4.5 adds zero source locators and derives its statements from its inputs. In the existing layers Nicolaescu has the largest share, 42 of 56 named citation clusters (multiple locators within a cluster counted together). Arrangement comparison is inapplicable: no layer was added, removed or reordered.

Research link: The README develops the spin and Dirac geometry of Lawson–Michelsohn (1989). The new section supplies spin-preserving diffeomorphisms and isotopy invariance used for G₂ homotopy and moduli quotients in RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2, which cite Crowley–Goette–Nordström (2025), Section 1.1. This connection is stated in those READMEs.

Scope: mainstream mathematics — spin geometry: Kirby, The Topology of 4-Manifolds, Springer LNM 1374 (1989), title page verified; Lawson–Michelsohn, Spin Geometry, Princeton University Press 1989, not opened; the added notion is Crowley–Goette–Nordström's equivalence, Invent. Math. 239 (2025), verified on arXiv and publisher record; no cited author matches the PR author.

## Not verifiable

- Lawson–Michelsohn and Atiyah–Bott–Shapiro remain settled as uncertified; neither was reopened, and no changed passage cites them directly.
- Crowley–Goette–Nordström's source text was not independently opened in this round; the Scope line is carried from the unchanged previous review, and Research link uses the consumer README's explicit attribution.

## Source issues

- **Error** in nicolaescu at Example 12.2.31(c), printed p. 670: the source says spheres have unique spin structures without a dimension restriction; it should be unique for n ≥ 2 with fixed orientation, while S¹ has two, as Exercise 12.2.30 states; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
