<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7931697119 -->
Review (codex) of 808174c

Verdict: needs_changes

**Source independence:** the sampled source passages and the repaired capacity and compressing-system passages were compared in their own contexts; 18 passage comparisons across 13 cached works. Additional comparisons included the index, loop-space action, compressing-system definition, suspension morphisms and regularity convention. No copied non-forced prose was identified. Largest source-key share is KMOS07, 31 of 219 mentions before References; its §4 headings were compared with Layers 8–9: the roadmap separates configurations, functional, blow-up, trajectories and complexes according to their dependencies, and does not reproduce the source's chapter arrangement. R01 is a mathematical convention mismatch, not copying.

**Research link:** the definitions support symplectic-capacity comparisons of Artstein-Avidan–Ostrover (2008), exact Lagrangian cobordisms of Ekholm–Honda–Kálmán (2016), and monopole Floer theory and its stable refinement in Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). This rests on AAO08 Theorem 1.3, EHK16 §1, KMOS07 §4 and Man03 §6.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. AAO08, IMRN 2008, rnn044 (AAO14 bibliography); Man03, Geometry & Topology 7 (2003), running heads; KMOS07, Annals of Mathematics 165 (2007), and EHK16, JEMS 18 (2016), publisher records. Native smooth forms, DG algebras and flows provide the lowest interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Normalization in CHLS07 does not require the cylinder value to equal the ball value.

   The conversion in the Check of §1.2, lines 138–139 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, turns a weaker normalization into a stronger one without its additional hypothesis. CHLS07 §2.1, printed p. 5 (lines 171–180), requires only `c(B)=1`, together with the capacity axioms, including finiteness on the cylinder. The roadmap instead requires both values to be π. Its Convention 3, lines 54–56, also incorrectly says that CHLS07 normalizes both to 1.

   The roadmap's own §1.4, lines 181–188, supplies a counterexample. In dimension at least four take its relative capacity `d`, equal to relative cylindrical capacity on bounded sets and twice that capacity on unbounded sets. Then `c=d/π` satisfies CHLS07's normalization: `c(B)=1` and `c(Z)=2`. Multiplication by π gives values `(π,2π)`, not `(π,π)`. Replace the Check by: “If a capacity in CHLS07's convention also satisfies `c(Z(1))=1`, multiplication by π gives the normalization used here. CHLS07's ball normalization alone does not imply this.” In Convention 3 say that CHLS07 fixes the ball value to 1, whereas this roadmap fixes both ball and cylinder to π. Keep the existing §1.4 example as the negative control. This repair still gives the correct conversion `w=πc_B` in §1.3, since nonsqueezing supplies `c_B(Z)=1` for that particular capacity.

2. **F02** (P2) The definition of the symplectic-homology capacity has no declared supplier for its filtered groups and structure maps.

   An implementer following the prerequisites of §2.2 cannot form the map whose vanishing defines `c_SH`. The definition, lines 288–294, needs `SH_n^{<ε}(W) → SH_n^{<a}(W)` and the low-action identification with the fundamental relative class. Its Needs line, line 327, lists only §§1.3, 1.5 and 2.1: embedding width, Hamiltonian admissibility and closed characteristics. The DGFloer contract, lines 1772–1776, lists only §§6.0, 6.1, 6.2, 6.4 and 6.5. None is the symplectic-homology construction. AK22 Introduction, printed p. 5, equations (3)–(4) and the displayed definition of `c_SH` (lines 172–186), explicitly uses the filtered direct limits and their maps; that literature citation supplies the mathematical formula, not a scheduled construction.

   The existing owner is `TauCetiRoadmap/DGFloer/README.md`, §7.5, lines 1915–1945. It constructs symplectic homology by direct limits, its zero/positive action windows and the identification `SH_*^{=0}(W) ≅ H_{*+n}(W,∂W)`. Cite §7.5 and its filtered-complex prerequisites from §2.2 and the supplier contract; explicitly identify the finite-action structure maps used here, adding a supplier unit only for any interface not already stated there. This is not a request to rebuild symplectic homology in the dictionary. The degree check is concrete: for `W=B^{2n}`, `H_{n+n}(W,∂W;𝔽₂)=𝔽₂`, while `SH_*(W)=0`; the capacity measures when that degree-n class dies, not merely whether the unfiltered group vanishes.

**Summary.** The previous blocking finding about compressing systems is repaired, as are the two small corrections and the reference note. Two findings remain: the claimed conversion from CHLS07's normalization is false, and the symplectic-homology capacity uses a filtered-homology interface absent from its supplier contract. There are no small corrections or format notes in this report.

## Previous findings

| previous item | status | repaired passage and verification |
|---|---|---|
| F01, disjoint compressing disks | repaired | §6.2, lines 887–895: “`D_i ∩ D_j = γ_i ∩ γ_j`” and “the boundary curves may cross.” At a transverse crossing, distinct conormal lines intersect only in zero. CG24 Definition 4.1, printed p. 34, places the truncated disks outside the neighbourhood; PT20 Definition 4.7 imposes disjoint interiors. The punctured-torus intersection matrix is now permitted. |
| C01, dependencies | repaired | §6.3 now needs “§§6.1–6.2”; §8.4 needs “§§8.1–8.3, 8.5”; §2.2 says “The agreement `c_EHZ(K) = c₁(K)` … is stated in §2.5”. §2.5 supplies that paragraph. These changes create no cycle. |
| C02, unused lattice local systems | repaired | §6.3 now cites “SmoothBundlesConnections §B5.2; AlgebraicTopology §§2.1, 2.6, 6.4”. The §B6.6 citation is absent from the Needs line, dependencies and contract. |
| N01, publication details | repaired | References now give HKO26 “Ann. of Math. 203 (2026), no. 2” and KPT26 “Invent. Math. 243 (2026), no. 1”. This checks the requested transcription from the filed reference list, not those publications' contents. |

The disjointness pattern does not recur in the other occurrences of compressing systems. The new §6.3 Check has `±[[0,1],[-1,0]]`, not zero. The moved capacity comparison still includes nonsmooth convex bodies; it has not been narrowed to the smooth case. Searching the dependency pattern further produced R02.

## Questions for the author

- In §10.3, would you specify the chosen splitting of the lifted symmetry group before writing the action as `S¹ × ℤ/p`? KPT26 §4.1, printed p. 9, explicitly chooses a section of the extension. Also, Definition 5.1 and the sentence after it, printed pp. 15–16, describe a finite CW space after suitable stabilization. The distinction between that representative and the formally desuspended object would make the last paragraph easier to use.

## Verified sound

The design has 10 layers and 39 targets. This is a design review: there is no `Suggested.lean` to elaborate or probe. Elaboration: **not available (this lane does not elaborate)**. The three mathematical headlines in the Summary are the ellipsoid action/minimum calculation, the gauge-change formula, and exclusion of irreducible trajectories at the wrong reducible ends. The package should assess these against the pinned carriers; no substitute signatures have been accepted here.

The unchanged targets covered by computed rows in the previous review retain that evidence. The table below recomputes the seeded sample, the three headlines and the changed mathematics; additional rows cover normalization, action/index conventions and the new finding. A source comparison is not a proof of a cited deep theorem.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 normalization conversion | `c=d/π` from 1.4, `n=2` | CHLS values `(1,2)`; scaled values `(π,2π)` versus required `(π,π)` | false | R01 |
| 1.2 symplectic embedding | `S(x,y)=(2x,y/2)` | `S*(dx∧dy)=2·(1/2)dx∧dy=dx∧dy`; inradius `1/2` gives `π/4` instead of `π` | distinguishes capacity from inradius | none |
| 1.2 ellipsoid normalization | `E(1,2)` | enclosing cylinder and included ball both have capacity 1, so `1≤c(E)≤1` | holds | none |
| 1.3 width | disc of radius 2; empty subset | area bound and identity give `w=4π`; empty supremum is 0 | holds | none |
| 1.4 relative capacity example | bounded ball and unbounded cylinder | `d(B)=π`, `d(Z)=2π`; proper ambient homeomorphisms preserve boundedness in both directions | valid negative control | R01 uses it |
| 1.5 slow radial Hamiltonian | slope magnitude `1/2` | orbit period `2>1`; for slope `2`, period `1/2≤1` | admissibility distinguishes them | none |
| 2.1 ellipsoid action, headline | `E(1,2)`, coordinate circles | periods/actions `1,2`; mixed orbit closes at `T=2` and has action `2Σπ|z_j|²/a_j=2` | minimum 1 | none |
| 2.2 capacity agreement | ball, polydisc with parameters `(π,π)` | both `c_EHZ` and cited `c_HZ` are π; smooth sandwich gives `s²π≤c≤t²π`, limit π | numerical agreement holds | R02 concerns its input |
| 2.2 low-action SH | `B^{2n}` | low-action degree n group `H_{2n}(B,∂B)=𝔽₂`; full `SH=0` | unfiltered group alone cannot specify the death level | R02 |
| 2.3 index convention | free orbit; weighted sphere of complex dimension 2; fixed point | nonzero powers respectively `{1}`, `{1,u}`, all powers; indices `1,2,∞` | shift by one is necessary | none |
| 2.4 action | mode `e^{2πikt}z` | integral `πk|z|²`; Hilbert expression `sign(k)·(2π|k||z|²)/2` gives same value | holds for `k=-1,0,1` | none |
| 2.5 capacities | ball in complex dimension 2 | `c₁,c₂,c₃=(π,π,2π)` from both sorted sequence and ceiling formula | holds | none |
| 2.5 moved comparison | closed polydisc `(π,π)` | `c₁=1·min(π,π)=π=c_EHZ`; closure of interior is K, so both Hamiltonian indexing sets coincide | repair holds | none |
| 3.1 embedding function | area-one ball, `x=1,4` | at 1: lower=upper=1; at 4: volume lower bound 2, inclusion upper bound 4; scaling target by 2 divides both by 2 | consistent | none |
| 3.3 staircase | alternating dyadic intervals | total rise `1/2+1/8+…=2/3`; limiting value `5/3`; integer-corner model has finitely many corners on each bounded interval | definitions differ as stated | none |
| 4.3 Chern number | disc, trivial line, boundary twist z | constant section gives 0; degree-one twist gives 1; weighted positive/negative ends contribute `Σm_i d_i−Σn_j e_j` | sign holds | none |
| 5.5 augmentation | unknot over `𝔽₂` and ℚ | `1+t⁻¹=0` gives `t=1` and `t=-1`; fixing `t=1` over ℚ gives `2≠0` | one augmentation; fixed-base-point variant fails | none |
| 6.1 exact cylinder | `ℝ×Λ` | pullback of `e^sα₀` is 0; primitive can be 0 on both ends | holds | none |
| 6.2 repaired systems | disc, annulus, punctured torus | ranks `0,1,2`; matrices empty, `(0)`, `±[[0,1],[-1,0]]`; closed-disjoint disks would force matrix 0 | repaired definition permits positive genus | none |
| 6.2 interior condition | two completed disks | mixed intersections with the other boundary are empty; intersection is `(int D_i∩int D_j)∪(γ_i∩γ_j)` | equivalence in both directions | none |
| 6.3 merodromy | disc with two boundary arcs, frames 2 and 3 over ℚ | forward transport ratio `2/3`, reverse `3/2`, product 1 | homomorphism convention holds | none |
| 6.3 exchange matrix | punctured torus | symmetrizer `(1,1)` gives `1·1=-1·(-1)`; determinant 1 | type A₂ Check holds | none |
| 8.2 Clifford convention | `ρ(e_j)=iσ_j` for Pauli matrices | each square `-I`; product `i³σ₁σ₂σ₃=I`; negating all three gives `-I` | selects orientation | none |
| 8.3 gauge action | connected Y; `S³ ⊔ S³` | nonzero spinor gives constant stabilizer `{1}` on its component; zero second component leaves `{(1,z)}` | disconnected qualification holds | none |
| 8.3 Coulomb projection | mean-zero `d*a` | `d*(a-dGd*a)=d*a-d*a=0` | matches LM18 (23) | none |
| 8.4 gauge change, headline | `h=2πiη`, `F=-2πiϕ` | `½∫h∧F=2π²∫η∧ϕ`; torsion class has zero real pairing | sign and factor hold | none |
| 8.5 blow-up | unit spinor, radius 2; disconnected pair | blow-down `2ψ`, inverse radius 2 and ψ; product unit spinors remove both constant-circle stabilizers | holds | none |
| 9.2 exclusion, headline | constant normal eigenvalue `λ>0` | `r(t)=r(0)e^{-λt}` diverges at negative infinity unless `r(0)=0`; `λ<0` gives analogous positive-end obstruction | holds | none |
| 10.1 Conley index | attracting and repelling real lines | attractor `D/∅≃S⁰`; repeller `D/∂D≃S¹` | disjoint base point essential | none |
| 10.2 suspension | `(S¹,1)` in trivial-group category | formal degree `1−1=0`, equal to `(S⁰,0)`; fractional grade difference `1/2` gives no morphisms | holds | none |
| 10.3 downward field | `l=-1,c=0` | flow `e^t x`, index S¹, desuspension S⁰; upward flow gives S⁰ then S⁻¹ | sign holds | none |
| 10.3 equivariance | `u(a)=1/2,u(ia)=1/4` | `F(ia)=-ia/4`, `iF(a)=-ia/2`; radial cutoff makes both equal | invariant cutoff required | none |

### Source sample

| target | source passage checked | conclusion |
|---|---|---|
| 1.2 | CHLS07 §2.1, printed pp. 4–5; ABE25 Introduction, normalization and relative convention | R01; intrinsic/relative distinction otherwise retained |
| 1.3 | CHLS07 §2.2, printed p. 5; ABE25 Introduction | width is the ball-embedding supremum; factor π for this capacity is valid |
| 2.2 | AAO14 Proposition 2.7, printed pp. 8–9; AAO08 Theorem 1.3; AK22 Introduction equations (3)–(4), printed p. 5 and Corollary p. 6 | minimum and smooth agreement supported; extension sandwich preserves nonsmooth bodies; R02 |
| 2.5 | AAO08 Theorem 1.3; GR24 §1.2; GH18 ellipsoid formula as checked in previous review | new `c₁` comparison supported; EH90 Propositions 4–5 remain uncertified |
| 3.1 | MS12 (1.1), printed p. 3 | squared-radius/area conversion and volume bound agree |
| 3.3 | CGHMP Definition 1.2 | broad nonsmooth-point definition differs from the separately retained staircase-shaped form |
| 4.3 | Hut14 §3.2, Exercise 3.2, printed pp. 36–37 | dependence on class and trivialization; difference pairing supported; determinant reduction is the roadmap's generalization |
| 5.5 | EN18 §4.1, Remark 4.1, lines 1097–1110 | grading, invertible base points and divisibility condition agree |
| 6.1 | EHK16 Definition 1.1 and §1.2, printed p. 2 | ends and a common primitive value on each entire end agree |
| 8.2 | supplier Clifford-module and compatible-connection sections; KMOS07 §4.1 | rank-two spinor convention checked algebraically above; KMOS07 assumes the Spinᶜ background |
| 8.3 | KMOS07 §4.1; LM18 §§3.1–3.2, (23), printed pp. 27–28 | Sobolev degree offset, gauge action and Coulomb projection agree |
| 8.4 | KMOS07 §4.2, printed p. 16 | coefficients `-1/8,1/2`, determinant connection and metric agree |
| 8.5 | KMOS07 §4.1, printed pp. 15–16 | unit-spinor blow-up agrees; disconnected product is an explicit extension |
| 10.1 | Man03 §5, Theorem 4, Proposition 4, printed pp. 904–906 | index-pair conditions, finite-dimensional existence and equivariance agree |
| 10.3 | Man03 §6, printed pp. 907–909; KPT26 §4.1, printed p. 9, Definition 5.1, pp. 15–16 | negative spectral desuspension agrees; see question on the lifted group and representative |

No author-flagged unverified locator requires a new source request. The five settled uncertified sources are listed below rather than requested again.

### Supplier checks and ownership

The changed sections' external citations resolve as follows. Paths are in `TauCetiRoadmap/`; the symplectic suppliers are under `SymplecticGeometry/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | CotangentLagrangian §2.2 | main, line 417 | yes | exactness and primitives |
| 6.2 | CotangentLagrangian §4.7 | main, line 1121 | yes | compact Lagrangian neighbourhood theorem |
| 6.2 | HamiltonianReduction §R1a.1 | main, line 477 | yes | Hamiltonian paths |
| 6.2 | HamiltonianReduction §R1a.4 | main, line 632 | yes | common compact support |
| 6.2 | AlgebraicTopology §2.1 | main, line 300 | yes | relative homology |
| 6.2 | AlgebraicTopology §6.4 | main, line 2777 | yes | duality for intersection pairing |
| 6.3 | SmoothBundlesConnections §B5.2 | main, line 1446 | yes | flat holonomy |
| 6.3 | AlgebraicTopology §2.1 | main, line 300 | yes | relative cycles |
| 6.3 | AlgebraicTopology §2.6 | main, line 393 | yes | local coefficient systems |
| 6.3 | AlgebraicTopology §6.4 | main, line 2777 | yes | relative/absolute duality |
| 6.3 | ClusterAlgebras §1.1 | main, line 734 | yes | skew-symmetrizable matrices |
| 6.3 | ClusterAlgebras §1.2 | main, line 820 | yes | seeds |
| 8.4 | SpinGeometry §6.1 | main | yes | Dirac operator |
| 8.4 | SeibergWittenTheory §1.4 | main | yes | curvature convention |
| 2.2 | no filtered SH supplier cited | DGFloer §7.5 exists | missing contract | R02 |

Other resolved supply includes HeegaardFloer §§2.2, 2.4, 4.1, 4.6f and 5.2; DGFloer §§6.0–6.5 as individually listed in the contract; GeneralizedCohomology §§2.4, 5.1, 5.7; CharacteristicClasses §§2.2, 2.3, 3.0; ContactGeometry §§2.1, 4.1, 4.3, 5.3; DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5; WrappedFukayaCategoriesDictionary §§1.1, 3.1, 4.1, 6.2; FukayaTheory §§2.1–2.2. EmbeddedContactHomologyDictionary §§1.3, 1.4 and 3.1 were read at the open head: weighted-link torsors and Chern-number conventions agree with the dimension-three specialization here. No supplier additions are present. The five plan records naming this roadmap as supplier refer to actual sections 4.1, 4.2, 8.1, 10.1 and 10.2; they are not five unresolved gaps.

Pinned declarations located and opened include:

- `Manifold.IsSmoothEmbedding`, `Mathlib/Geometry/Manifold/SmoothEmbedding.lean:70`; `Flow`, `Mathlib/Dynamics/Flow.lean:85`; `EuclideanSpace`, `Mathlib/Analysis/InnerProductSpace/PiL2.lean:113`; `fourierCoeff`, `Mathlib/Analysis/Fourier/AddCircle.lean:302`.
- `FreeAlgebra`, `Mathlib/Algebra/FreeAlgebra.lean:167`; `LaurentPolynomial`, `Mathlib/Algebra/Polynomial/Laurent.lean:87`; `MvPolynomial`, `Mathlib/Algebra/MvPolynomial/Basic.lean:79`.
- `TauCeti.SmoothTwoForm.IsSymplecticMap` and `IsSymplectomorphism`, `TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean:96,221`; the former expresses pullback preservation, while the README separately requires smooth embedding.
- `TauCeti.IsHZNormalized`, `IsContractibleHZAdmissible`, `contractibleHZCapacity`, `TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean:119,196,222`; the contractibility clause distinguishes the existing capacity from §1.5.
- `TauCeti.contractibleHZCapacity_annulus_eq_top`, `TauCeti/Geometry/Symplectic/Capacity/Annulus.lean:240`; `hamiltonianVectorField`, `TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean:275`.
- `TauCeti.IsLiouvilleDomain`, `TauCeti/Geometry/Symplectic/Liouville/Domain.lean:88`; `IsLiouvilleCompletion`, `TauCeti/Geometry/Symplectic/Liouville/Completion.lean:246`; `IsDGAlgebra`, `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean:155`; `DGAlgAugmentation`, `TauCeti/Algebra/Homology/DG/Algebra/Augmentation.lean:58`; `Flow.exitTime`, `TauCeti/Dynamics/Flow/ExitTime.lean:135`.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer. ECH owns dimension-three orbit sets and relative plane-field Chern numbers; SurfacesInFourManifolds owns normal Euler numbers; this dictionary owns their stated general-bundle extensions. WrappedFukayaCategoriesDictionary owns finite-type Liouville manifolds, branes and stopped Floer complexes; HeegaardFloer owns nonsqueezing; DGFloer owns Hamiltonian dynamics and symplectic homology (R02). BauerFurutaInvariants treats four-dimensional monopole maps rather than the three-dimensional Conley-index construction; SkeinLasagnaModules treats decorated topological fillings rather than exact Lagrangian fillings. No second copy or dropped supplier id was identified.

Dependency check output:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 71 roadmaps, 257 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 7e679ad62cdc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: ellipsoid minimal action, 4 clauses: positive finite parameters → §1.1; oriented characteristics and action → §2.1; period/action equality → §2.1; minimum defining EHZ → §2.2. The calculation gives `min a_j`.

Downstream use: gauge-change formula, 4 clauses: closed oriented Spinᶜ three-manifold → §8.2; gauge action → §8.3; functional → §8.4; integral pairing and curvature normalization → §8.4 and SeibergWittenTheory §1.4. Substitution gives `2π²([u]∪c₁(s))[Y]`.

Downstream use: exclusion of irreducible trajectories, 4 clauses: blow-up → §8.5; perturbed field and stable/unstable points → §9.1; asymptotic trajectories → §9.2; radial equation and exclusion → §9.2. The exponential normal-direction test above verifies the direction.

Filed text: 25 definition entries compared across the three filed layers of board issue 41461; departures: none newly identified. The earlier recorded corrections to disconnected configurations, gradings, completion and flow sign remain in force. The filed staircase-shaped definition remains a definition beside the broader CGHMP notion; branes and Floer complexes remain citations of WrappedFukayaCategoriesDictionary. Moving the `c₁=c_EHZ` clause from §2.2 to §2.5 preserves its hypotheses and conclusion. Neither R01 nor R02 requests removal of a filed statement.

Source independence: the sampled source passages and the repaired capacity and compressing-system passages were compared in their own contexts; 18 passage comparisons across 13 cached works. Additional comparisons included the index, loop-space action, compressing-system definition, suspension morphisms and regularity convention. No copied non-forced prose was identified. Largest source-key share is KMOS07, 31 of 219 mentions before References; its §4 headings were compared with Layers 8–9: the roadmap separates configurations, functional, blow-up, trajectories and complexes according to their dependencies, and does not reproduce the source's chapter arrangement. R01 is a mathematical convention mismatch, not copying.

Research link: the definitions support symplectic-capacity comparisons of Artstein-Avidan–Ostrover (2008), exact Lagrangian cobordisms of Ekholm–Honda–Kálmán (2016), and monopole Floer theory and its stable refinement in Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). This rests on AAO08 Theorem 1.3, EHK16 §1, KMOS07 §4 and Man03 §6.

Scope: mainstream mathematics — symplectic and low-dimensional topology. AAO08, IMRN 2008, rnn044 (AAO14 bibliography); Man03, Geometry & Topology 7 (2003), running heads; KMOS07, Annals of Mathematics 165 (2007), and EHK16, JEMS 18 (2016), publisher records. Native smooth forms, DG algebras and flows provide the lowest interfaces.

The publication records were checked at [Annals](https://annals.math.princeton.edu/wp-content/uploads/annals-v165-n2-p03.pdf) and [EMS Press](https://ems.press/journals/jems/articles/14193).

## Beyond the filed text

The design adds explicit carriers and conventions for model domains, relative Euler numbers, arbitrary-dimensional weighted links, rational homology spheres, Conley indices and graded suspension categories; it also adds the repaired compressing systems, their intersection Checks, and the smooth-approximation argument for capacity agreement. These serve the filed definitions rather than a new research-theorem programme.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 remain settled uncertified sources. Their original theorem/page locators cannot be certified from their texts in this run. In particular, EH90 Propositions 4–5 and KM07's integral differential signs have not been independently read in those editions. No repeat request was made.
- No Lean elaboration, one-tactic probe or elaborated-binder comparison is available in this design lane; no claim of a passing Lean acceptance test is made.
- The author's identity is not supplied, so personal-source authorship matching cannot be completed.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in CG24 at Definition 4.1, printed p. 34: the source requires disjointness for every pair of indices; it should exclude equal indices; affects a stated result.

## For the human reviewers

- The five settled uncertified works remain unread in their original editions; this review does not reopen their access or licence decisions.
- Author identity was not available for comparison with source authors. No personal mathematical source was identified in the passages examined.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "808174cda4fc78708f853e89b9e0dc730fb8c091", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~7", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-3"} -->
