<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7794509561 -->
Red team round 2 pass a (claude) of 0ca2abc

Verdict: needs_changes

**Source independence:** 14 passages compared with 4 sources, none shared; largest share KS08, 40 of 358 locators; contents compared with KS08: independent.

**Research link:** The layers define the objects in which Joyce–Song (2008) state generalised DT invariants, Kontsevich–Soibelman (2008) the motivic invariant, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, Joyce (2021) vertex algebras; README summary and these sources as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 0.3 the function f is said to be locally constant on Crit(f)_red over any field of characteristic 0, which fails when the field is not algebraically closed

   Section 0.3 opens with "a smooth scheme over a field K", and its bullet "Local constancy" (line 193)
   says that in characteristic 0 "f is locally constant on Crit(f)_red". A reader takes this, as the
   Checks of 0.3 on characteristic p do, as a statement for every field of characteristic 0; 3.2 uses the
   same fact over ℂ to split Crit(f) by the values of f. It is false over a field that is not
   algebraically closed. Take K = ℚ, U = 𝔸¹ and f = x³ − 6x. Then f′ = 3(x² − 2), so
   Crit(f) = Spec ℚ[x]/(x² − 2) = Spec ℚ(√2), one reduced point, and there f = x(x² − 6) = −4√2,
   which is not an element of ℚ: f − c is nonzero on Crit(f)_red for every constant c ∈ K. The
   argument given in the bullet (df vanishes on the smooth locus of each component) shows only that
   the residues of f are algebraic over K. The source assumes K algebraically closed throughout
   (JOY15, Conventions of §1, p. 6; JOY15 line 252), and 2.1 already records the same phenomenon for
   the affine form of S_X with the example ℂ over ℝ. The smallest repair: state the bullet for K
   algebraically closed of characteristic 0 (and over ℂ), and add the example above as a Check beside
   the one on characteristic p ("over ℚ, f = x³ − 6x has Crit(f) = Spec ℚ(√2), where f = −4√2 is not
   a constant"). Tested on the instance: with K algebraically closed the critical points are ±√2,
   where f = ∓4√2 ∈ K, and f is locally constant. The opening sentence of 0.3 may keep "a field K"
   for the definition of Crit(f), which needs no hypothesis.

One finding (P2), no small correction, no format note. Every round-1 remark that was applied is
repaired at this head, and no repair introduced an error. The finding is of a class the first round
did not test: a base field that is not algebraically closed.

## Round 1: each earlier remark at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): universal Chern classes on BU × ℤ cited to sections that do not give them | repaired | 4.5, "Chern classes": "c_i(E) ∈ H^(2i)(𝔛^top; ℤ) is the pullback along this map of the universal class c_i ∈ H^(2i)(BU × ℤ; ℤ) … by CharacteristicClasses C3.4, H^*(BU(r); ℤ) = ℤ[c₁, …, c_r] and these classes are compatible under stabilisation". Needs of 4.5, 9.2, 11.3 and the contract lines now name TopologicalKTheory T1.6a, T1.6d and CharacteristicClasses C3.4; T2 is gone. Opened on main: T1.6a (stable Grassmannian carriers), T1.6d ("On BO×ℤ and BU×ℤ also add the integer components"), C3.4 ("Compute H*(BU(r);Z)=Z[c₁,…,c_r] … Compare stabilization and rank restrictions"), AlgebraicTopology §6.0 (restriction towers, Milnor sequence, left term lim¹ H^(k−1)). Recomputed: H^(2i−1)(BU(r); ℤ) = 0, so lim¹ = 0 and the class on BU exists and is unique. |
| pass a, C01 = pass b, C01: Orbifolds §4.3 is stated for submersions | repaired | The unit for EtaleHomotopyTypes §5.4 now states the topological step itself ("if p:E→B is continuous, (W_i) is an open cover of B with continuous sections … (φ_i) is a locally finite partition of unity … the augmentation … is a homotopy equivalence") and 4.5 cites that statement. I rechecked the proof for arbitrary spaces: near b only the finitely many φ_j whose supports meet a neighbourhood matter, the neighbourhood can be shrunk into the W_j with b ∈ supp φ_j and off the other supports, zero weights are removed by face maps, and the straight-line homotopy is fibrewise; the product with [0,1] of the quotient map is a quotient map. The new negative Check ([0,1) ⊔ [1,2] → [0,2]) is true: every Čech degree is E, two components against one. |
| pass a, N01: Needs of 5.4 lacks the Picard stack | repaired | 5.4 Needs: "AlgebraicModuliForArithmeticGeometry §7.3 (Picard stacks, for the Checks)"; §7.3 is on main. |
| pass b, C02: finite type not needed in the Lean theorem | repaired | `sSections_map_eq_span_idempotents` has binders `[Field K] [IsAlgClosed K] [CharZero K] [CommRing A] [Algebra K A] (I : Ideal A)`; README 2.1: "This holds for every K-algebra A, finitely generated or not". Proof rechecked without finiteness (table below). |
| pass b, C03: "the two differ by (−1)^k" unclear | repaired | Conventions, "Descendents": "τ_k(γ) and the operator built in the same way from ch_(k+2) of the universal sheaf 𝔽 without the sign differ by (−1)^k, since ch_(k+2)(I) = −ch_(k+2)(𝔽)". (−1)^(k+1)·(−1) = (−1)^k. |
| pass b, N01: order of the data in 10.1 | not applied (disputed by the repair) | A format note; the reason given (EXTⁱ is derived from HOM and m₁, so it cannot lead) is sound. Settled. |
| pass b, N02: header of the Lean file | repaired | Module docstring: "Of the four headline statements of the README's summary, one is statable at the pinned Mathlib and Tau Ceti; this file states it". |

## Citations of other roadmaps

One row for each citation of another roadmap in a `*Needs:*` line of the README and of the five
units. Each cited section was located again by its heading at this head, on main or at the open
head named, and its heading and the terms the citing section relies on were searched in its text;
the note gives what was found there. The units of this package (§1.33, §5.14, §1.6, §1.7, §5.4)
were read in full.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | stacks in groupoids, algebraic stacks, presentations and properties of morphisms, quotient stacks; points and stabilisers are in §1.20 |
| 0.1 | EtaleCohomologyFoundations F.2.5 | main | yes | compact-support cohomology with torsion coefficients |
| 0.1 | EtaleCohomologyFoundations F.4.2–F.4.3 | main | yes | F.4.2 builds the adic lower-shriek operation and RΓ_c as a derived limit; F.4.3 is the comparison of the two realisations |
| 0.1 | EtaleCohomologyFoundations F.4.5 | main | yes | rational realisation and finite-dimensional cohomology |
| 0.2 | NashBlowups §§2.1–2.2 | main | yes | definition; properness and the modification property |
| 0.2 | SchemeAndStackFoundations §5.2 | main | yes | proper pushforward and the degree of a zero-cycle |
| 0.2 | SchemeAndStackFoundations §5.4 | main | yes | projective bundles and Chern classes |
| 0.2 | SchemeAndStackFoundations §5.14 | unit of this package | yes | Segre classes of cones and of closed subschemes; 5.13 is the last unit of Layer 5 on main |
| 0.3 | ComplexComparisonPartII §C-1.1 | main | yes | analytic local models and scheme analytification |
| 0.3 | ComplexManifolds §7.5 | main | yes | holomorphic cotangent and canonical bundles |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | stacks in groupoids, algebraic stacks, presentations and properties of morphisms, quotient stacks |
| 1.1 | SchemeAndStackFoundations §5.5 | main | yes | normal cones and deformation to the normal cone |
| 1.1 | VirtualFundamentalClass §1.5 | main | yes | normal cones and deformation |
| 1.1 | VirtualFundamentalClass §5.3 | main | yes | intrinsic normal cone |
| 2.1 | ComplexComparisonPartII §C-1.1 | main | yes | as for 0.3 |
| 2.1 | ComplexManifolds §7.5 | main | yes | as for 0.3 |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | stacks in groupoids, algebraic stacks, presentations and properties of morphisms, quotient stacks |
| 2.4 | SchemeAndStackFoundations §1.22 | main | yes | quasi-coherent modules on stacks |
| 2.4 | SchemeAndStackFoundations §1.15 | main | yes | torsors and torsor classes |
| 2.4 | SchemeAndStackFoundations §2.11 | main | yes | the Kummer sequence, which gives the classes of μ_n-torsors |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | main | yes | Layer 3 is symmetric and exterior powers and the determinant; 3.2 is the determinant of an extension |
| 2.4 | ComplexManifolds §7.5 | main | yes | as for 0.3 |
| 2.5 | ComplexManifolds §§7.1–7.5 | main | yes | holomorphic trivialisations, gluing, line bundles, cotangent and canonical bundles |
| 2.5 | ComplexKahlerGeometry §1.3 | main | yes | type forms, the decomposition of d, pullback along pseudoholomorphic maps |
| 2.5 | ComplexKahlerGeometry §2.5 | main | yes | sheaves of holomorphic forms |
| 2.5 | ComplexComparisonPartII §C-1.1 | main | yes | as for 0.3 |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | constructible complexes with the six operations; middle perverse sheaves |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | unit of this package | yes | the analytic counterpart; 1.5 is the last unit of Layer 1 on main |
| 3.1 | SchemeAndStackFoundations §1.15 | main | yes | torsors |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | main | yes | §1.4 is Betti nearby and vanishing cycles |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | as for 3.1 |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | unit of this package | yes | as for 3.1 |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | pullback among the six operations |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | stacks in groupoids, algebraic stacks, presentations and properties of morphisms, quotient stacks |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1 | open head (new roadmap) | yes | test rings and their comparison functors |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.2 | open head (new roadmap) | yes | the module-category functor |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.4 | open head (new roadmap) | yes | perfect, almost perfect and locally free modules |
| 4.1 | QuasicoherentSheavesOnPrestacks §2.1 | open head (new roadmap) | yes | prestacks and their points |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | main | yes | animation; animated rings and their modules in E5:animation.4 |
| 4.1 | DGAInfinity §1.2 | main | yes | dg categories |
| 4.1 | DGAInfinity §1.3 | main | yes | dg modules and bimodules |
| 4.1 | DGAInfinity §5.5 | main | yes | perfect modules and compact objects |
| 4.1 | DerivedModuleAlgebra Layer 4 | main | yes | perfect complexes |
| 4.2 | QuiverRepresentations §0.1 | main | yes | Layer 0 is quivers and path algebras; folder RepresentationTheory/QuiverRepresentations |
| 4.2 | QuiverRepresentations §1.1 | main | yes | representations by vertex spaces |
| 4.2 | SchemeAndStackFoundations §1.17 | main | yes | categorical and geometric quotients |
| 4.2 | SchemeAndStackFoundations §1.21 | main | yes | quotient stacks |
| 4.2 | SchemeAndStackFoundations §1.33 | unit of this package | yes | good moduli spaces; 1.32 is the last unit of Layer 1 on main |
| 4.2 | ZigzagPreprojective §6.1 | main | yes | the Ginzburg algebra of a quiver with potential, with d(a*) the cyclic derivative |
| 4.3 | SchemeAndStackFoundations §1.17 | main | yes | geometric quotients |
| 4.3 | SchemeAndStackFoundations §4.14 | main | yes | Hilbert and Quot schemes |
| 4.4 | SchemeAndStackFoundations §1.19 | main | yes | algebraic stacks |
| 4.4 | SchemeAndStackFoundations §2.18 | main | yes | derived categories of quasi-coherent complexes |
| 4.4 | SchemeKTheoryOperations §1.3 | main | yes | perfect objects |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | main | yes | inertia subgroups and rigidification |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3 | main | yes | Picard stack carriers |
| 4.4 | ComplexComparisonPartII §C3.2c | main | yes | algebraicity of the stack of coherent sheaves |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | open head (new roadmap) | yes | prestacks and their points |
| 4.5 | EtaleHomotopyTypes §5.2 | main | yes | Betti realisation of simplicial varieties |
| 4.5 | EtaleHomotopyTypes §5.4 | unit of this package | yes | scheme statement and topological step; Layer 5 on main has 5.1, 5.2, 5.3a, 5.3b |
| 4.5 | AlgebraicTopology Layers 2 and 6 | main | yes | singular homology; cohomology and products |
| 4.5 | AlgebraicTopology §6.0 | main | yes | Milnor sequence of restriction towers, applied to the tower of the BU(r) as the text says |
| 4.5 | Orbifolds §4.3 | main | yes | stated for submersions; cited for its barycentric argument only, as the text says |
| 4.5 | Orbifolds §4.9 | main | yes | the lemma on proper simplicial spaces |
| 4.5 | CharacteristicClasses C1.1b | main | yes | numerable joins; ψ_i normalised to a locally finite partition of unity; vanishing homotopy groups of EG |
| 4.5 | CharacteristicClasses C3.2 | main | yes | Chern classes of bundles |
| 4.5 | CharacteristicClasses C3.4 | main | yes | H^*(BU(r); ℤ) and stabilisation |
| 4.5 | CharacteristicClasses C5.2 | main | yes | Borel's theorem; first Check only |
| 4.5 | TopologicalKTheory T1.6a and T1.6d | main | yes | stable complex Grassmannian carriers with their finite-rank stages; integer components of BU × ℤ |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | compact supports, proper pushforward |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | perverse cohomology |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | unit of this package | yes | flat pullback, commutes with smooth pullback |
| 5.1 | SchemeAndStackFoundations §2.6 | main | yes | quasi-coherent cohomology |
| 5.1 | SchemeAndStackFoundations §4.14 | main | yes | Hilbert polynomials enter with the Hilbert and Quot schemes |
| 5.1 | MinimalModelProgramDictionary §7.3 | open head (new roadmap) | yes | slope and Gieseker stability; agreement Check only; earlier in the merge order |
| 5.2 | BridgelandStability §7.1 | main | yes | torsion pairs and the Happel–Reiten–Smalø tilt |
| 5.2 | BridgelandStability §7.2 | main | yes | tilting stability conditions |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | main | yes | torsion tilting of a t-structure |
| 5.2 | SchemeAndStackFoundations §5.8 | main | yes | Chern character in Grothendieck–Riemann–Roch |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2 | main | yes | Num(X/S) with its real form N¹; numerical Néron–Severi theorem |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main | yes | ampleness |
| 5.3 | SchemeAndStackFoundations §5.8 | main | yes | Chern character, Todd class, Hirzebruch–Riemann–Roch |
| 5.3 | SchemeAndStackFoundations §5.10 | main | yes | numerical equivalence on surfaces |
| 5.3 | K3Surfaces §0.1 | main | yes | `IsAlgebraicK3` |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | main | yes | Néron–Severi groups |
| 5.4 | BridgelandStability §2.2 | main | yes | pre-stability conditions |
| 5.4 | BridgelandStability §3.1 | main | yes | support property |
| 5.4 | BridgelandStability §0.1 | main | yes | filtrations and slicings |
| 5.4 | BridgelandStability §1.2 | main | yes | t-structures of a slicing |
| 5.4 | SchemeAndStackFoundations §1.33 | unit of this package | yes | good moduli spaces |
| 5.4 | AlgebraicModuliForArithmeticGeometry §7.3 | main | yes | Picard stack carriers; Checks only |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | main | yes | the scissor ring and motivic measure |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | stacks in groupoids, algebraic stacks, presentations and properties of morphisms, quotient stacks |
| 6.1 | ReductiveGroups §7.1 | main | yes | Borel subgroups and maximal tori |
| 6.1 | GroupSchemesOverABase §3.5 | main | yes | centralisers, normalisers, the Weyl group on points |
| 6.2 | ComplexComparisonPartII §C3.2c | main | yes | as for 4.4 |
| 6.2 | SchemeAndStackFoundations §4.14 | main | yes | Quot schemes |
| 6.4 | GrothendieckEulerForms §5.4 | main | yes | the Ext-Euler value |
| 6.4 | GrothendieckEulerForms §7.2 | main | yes | numerical quotients |
| 6.4 | ComplexComparisonPartII §C3.2c | main | yes | as for 4.4 |
| 7.1 | QuiverRepresentations §4.1 | main | yes | projective resolutions and Ext; Layer 4 has the Euler form |
| 7.1 | GrothendieckEulerForms §5.8 | main | yes | agreement with the Ringel form for finite acyclic quivers |
| 7.1 | AlgebraicTopology Layer 6 | main | yes | cohomology, products and manifold duality |
| 7.1 | SchemeAndStackFoundations §1.33 | unit of this package | yes | good moduli spaces |
| 7.2 | SchemeAndStackFoundations §1.21 | main | yes | quotient stacks |
| 7.2 | SchemeAndStackFoundations §1.22 | main | yes | quasi-coherent modules on stacks |
| 7.2 | SchemeAndStackFoundations §1.22a | main | yes | cohomologically affine morphisms; the flat base change map of pushforward |
| 7.2 | SchemeAndStackFoundations §2.6 | main | yes | flat base change of higher direct images |
| 7.2 | SchemeAndStackFoundations §2.18 | main | yes | derived categories of quasi-coherent complexes |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | open head (new roadmap) | yes | classical quotient stacks |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | main | yes | Verdier quotients |
| 7.2 | StablePeriodicCurved §2.4 | main | yes | the singularity category |
| 7.2 | StablePeriodicCurved Layer 7 | main | yes | matrix factorisations |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | external product and pushforward among the six operations |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | perverse sheaves |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | intermediate extension, which gives the intersection complexes |
| 8.2 | SchemeAndStackFoundations §1.33 | unit of this package | yes | good moduli spaces |
| 9.1 | AffineLieAlgebras §A6.1 | main | yes | formal vertex algebras and the Borcherds identity; agreement Check only |
| 9.2 | CharacteristicClasses C3.2 | main | yes | as for 4.5 |
| 9.2 | CharacteristicClasses C3.4 | main | yes | as for 4.5 |
| 10.1 | DGAInfinity §2.3 | main | yes | A∞ categories and functors |
| 10.1 | DGAInfinity §3.4 | main | yes | Kadeishvili's theorem |
| 10.1 | DGAInfinity §9.2 | main | yes | Calabi–Yau structures |
| 10.2 | JetSchemesAndArcSpaces §4.1 | main | yes | the jet scheme |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | main | yes | as for 6.1 |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | main | yes | as for 2.4 |
| 10.4 | MotivesAndAlgebraicCycles §1.7 | main | yes | other adequate quotients |
| 10.4 | MotivesAndAlgebraicCycles §2.3 | main | yes | homological equivalence |
| 10.4 | ScatteringDiagrams §0.3 | main | yes | filtered algebras and their completions |
| 10.4 | ScatteringDiagrams §4.3 | main | yes | the quantum monoid algebra, built on `TauCeti.twistedMonoidAlgebra` |
| 10.4 | BridgelandStability §0.1 | main | yes | slicings and phases |
| 10.4 | BridgelandStability §3.1 | main | yes | support property |
| 11.1 | SchemeAndStackFoundations §2.18 | main | yes | derived categories |
| 11.1 | SchemeAndStackFoundations §4.14 | main | yes | Quot schemes |
| 11.1 | EnhancedDerivedSheaves E1.3 | main | yes | the enhanced derived category |
| 11.1 | EnhancedDerivedSheaves E1.8 | main | yes | quasi-coherent derived sheaves and base change |
| 11.2 | SchemeAndStackFoundations §1.21 | main | yes | line bundles with a section |
| 11.2 | SchemeAndStackFoundations §3.4 | main | yes | divisor classes |
| 11.2 | SchemeAndStackFoundations §4.14 | main | yes | Hilbert schemes |
| 11.2 | SchemeAndStackFoundations §5.10 | main | yes | surfaces |
| 11.3 | TopologicalKTheory T1.6a and T1.6d | main | yes | as for 4.5 |
| 11.3 | CharacteristicClasses C3.2 | main | yes | as for 4.5 |
| 11.3 | CharacteristicClasses C3.4 | main | yes | as for 4.5 |
| 11.3 | CharacteristicClasses C6.2 | main | yes | the Chern character |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | Verdier duality with the dualizing complex f^!Λ, RΓ_Z, proper pushforward |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | unit of this package | yes | flat pullback on Borel–Moore homology |
| 11.3 | AlgebraicTopology §4.5 | main | yes | cofibrations and CW transport; mapping cylinders are its input |
| 11.3 | AlgebraicTopology Layer 6 | main | yes | relative cohomology and cap products |
| unit §1.6 | EnhancedDerivedSheaves §§0.1–0.4 | main | yes | derived categories of sheaves on ringed sites, tensor, internal Hom, derived functors |
| unit §1.6 | EnhancedDerivedSheaves E1.4 | main | yes | tensor, internal Hom, pullback, pushforward |
| unit §1.6 | ComplexComparisonPartII §C-1.1 | main | yes | analytification |
| unit §1.7 | ComplexComparisonPartII §§C-1.1, C-1.2 | main | yes | analytification; completed stalks in C-1.2 |
| unit §5.4 | Orbifolds §4.3, §4.9 | main | yes | as for 4.5 |
| unit §5.4 | CharacteristicClasses C1.2b | main | yes | the singular counit |
| unit §5.4 | ComplexComparisonPartII §C-1.1 | main | yes | fibre products, smooth charts, Hausdorff comparison |
| unit §5.4 | GeneralizedCohomology §G2.1 | main | yes | the Kan–Quillen substrate |

The ids the five units carry are free in the suppliers on main: SchemeAndStackFoundations ends
Layer 1 at 1.32 and Layer 5 at 5.13; MixedHodgeModulesAndIrregularHodgeTheory ends Layer 1 at 1.5;
EtaleHomotopyTypes Layer 5 has 5.1, 5.2, 5.3a, 5.3b. The one citation the resolver reports as found
nowhere, SchemeAndStackFoundations §5.14, is this package's own unit.

Dependency check (the command of the brief):

```
depcheck: 38 roadmaps, 147 edges, 0 problem(s)
```

## Declarations of `Suggested.lean`

| declaration | context | elaborated type against README | instances and values | result |
|---|---|---|---|---|
| `sSections` (def) | no section variables; `(K) {A} [Field K] [CommRing A] [Algebra K A] (I : Ideal A)` | `Submodule K (A ⧸ I ^ 2)`, the image of {f : df ∈ I·Ω} ; equals ker(A/I² → Ω/IΩ) since d(I²) ⊆ IΩ; README 2.1 affine form | A = K[x], I = (x²): classes a + ex³, as the first Check of 2.1 (d(a+bx+cx²+ex³) ≡ (b+2cx)dx mod x²) | real body, native carriers |
| `sSections_map_eq_span_idempotents` (theorem) | all hypotheses in its own binders | image in A ⧸ √I equals the K-span of idempotents | A = 0 and I = ⊤: ⊥ = ⊥. A = K[x], I = (x²): K = K. A = K^ℕ, I = 0: finitely-valued sequences on both sides. Char p, K[x], I = 0: left side K[x^p], right side K (CharZero needed). K = ℝ, A = ℂ, I = 0: ℂ against ℝ (IsAlgClosed needed). General proof: at a prime P ⊇ I the residue of f has zero differential in Ω_(κ(P)/K), hence is algebraic, hence in K; the closed sets V(f − c) are constructible in Spec A/I and disjoint, so finitely many are nonempty and each is clopen; conversely an idempotent lifts modulo the nil ideal √I/I² and (2e − 1)² ≡ 1 mod I gives de ∈ IΩ | true as typed; not one library lemma; no padding |

The elaborated types recorded for the two declarations were compared with README 2.1; nothing
changed, and no Lean was elaborated in this pass.

## The pass, statement by statement

Every Check that computes a value was recomputed. The rows record the values.

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 0.1 pushforwards | B𝔾_m → pt; [pt/μ₂] → pt | χ(𝔾_m) = 0, undefined; m_φ = 1/2 against naive 1 | holds | none |
| 0.2 Euler obstruction | smooth; node; cusp; P ∉ V | 1; 1 + 1 = 2; (t², t³) = (t²), length 2; 0 | holds | none |
| 0.3 local constancy | char p, x^p; K = ℚ, x³ − 6x | not constant; f = −4√2 ∉ ℚ on Spec ℚ(√2) | fails over non-closed K | S01 |
| 1.1 Behrend function | smooth; fat point; node; B𝔾_m; product | (−1)ⁿ; 2 and (−1)(1 − 3) = 2; −2; −1; 4 | holds | none |
| 2.1 S_X | fat point; char p; ℂ over ℝ | K ⊕ K·x³; x^p ∉ K ⊕ S⁰; ℂ against ℝ | holds | none |
| 2.2 charts | (x, y)²; x³/3; stabilisation | dim U + 1 generators against dim U; Crit = (x²); Crit(f ⊞ z²) = Crit(f) × 0 | holds | none |
| 2.4 canonical bundle | B𝔾_m; stabilisation | (𝔤^∨)^⊗(−2) = 𝔤^⊗2 on both sides; J_Φ(ξ⊗ξ) = (ξ∧dz)^⊗2 | holds; exponent −2 is JOY15 (2.44) | none |
| 2.5 Bussi's structure | y = x²; Ψ = (2x, y/2); x³/3 − x | graph of d(x³/3); u²/8 = d(u³/24); f(±1) = ∓2/3 and f + 2/3 = (x − 1)²(x + 2)/3 | holds; ω = −dα is BUS19 Definition 1.15, Definition 1.14 has the opposite sign | none |
| 3.1–3.2 PV | f = 0; quadric, n = 0, 1, 2; x³ | τ = (−1)^dim; M = (−1)ⁿ, τ = id; rank 2, cube roots; stalk χ = (−1)^dim(1 − χ(MF)) | holds | none |
| 3.4 stacks | B𝔾_m, 𝔾_m → pt → B𝔾_m | 𝔤 ⊗ 𝔤^∨ = O; orientation K_(𝔾_m) | holds | none |
| 4.2 quiver stacks | 1 → 2; char 2, GL₂ | −χ(e, d) = 1, χ(d, e) = 0; θ(e) ≤ 0 ⇔ Ξ(e) ≤ Ξ(d); β = 1, α = 1, α = β = 0 | holds | none |
| 4.3 framed moduli | (1,0,1); (0,1,2); m = 0, d ≤ n | empty, formula 0; empty, formula −2; d(n − d) | holds | none |
| 4.4 rigidification | zero locus in the gluable locus | a complex over a DVR with zero generic fibre and nonzero special fibre has Ext^(−1) ≠ 0 on the special fibre, so the nonzero part is open and closed | holds | none |
| 4.5 homology | BG; pt → B𝔾_m; 𝔸¹ × B𝔾_m | H^BM_n = H^(−n−2 dim G); −2 ↦ 0; ℋ^(2j+1) = ℚ[1] | holds | none |
| 5.1–5.3 | O_C ⊕ O_p; ℙ¹ ⊔ pt; slopes; Mukai pairing | degree 0 beats degree 1; b² − w = b²/2 − α²/6; −2, −1, 0 | holds | none |
| 6.1–6.4 | [GL₂]; Π^vi on BGL₂ and BB; ε̄^(2); Jacobi; point class | 𝕃(𝕃−1)²(𝕃+1); ½[BT], [BGL₂] − ½[BT], [BB] − [BT]; ½(1 − 𝕃)δ₂; a(b−c)+b(c−a)+c(a−b) = 0; −χ(X) | holds | none |
| 7.1 CoHA | one vertex; 1 → 2; twist | 1·1 ∈ H^(−2) = 0; shift +1 = ⟨γ₂, γ₁⟩; [−⟨d″, d′⟩] is the half Tate twist to that power in DM20 (48) | holds | none |
| 7.2 categorical product | L_1 * L_(−1); W = x³/3 − x | weight t₁t₂⁻¹ = (𝔤𝔩₂/𝔟)^∨, RΓ(ℙ¹, O(−2)) = ℂ[−1]; zeros 0, ±√3, nodes at (1, −1), (−1, 1) | holds | none |
| 8.1–8.2 | A₂ form; −2mn; zero form; three-vertex quiver | (m, m) ∈ {2, 6, 8, …}; difference ≥ 2(s − 1)²; Σ = {1}; e₃ − e₁ − e₂ in the radical, 8 ≯ 4 + 4 | holds; Assumptions 1–5 and 7 as in DHSMB §§4.2–4.3 and 7.7.3 | none |
| 9.1–9.2 | degrees; k[x] with a non-derivation; dual of Ext | deg u_n = a − 2n − 2; 0 against x³; c₁ = ±2(h₁ − h₂); the state-field map preserves degree | holds | none |
| 10.1–10.4 | x², xy at the origin; one and two spherical objects | [μ₂]; (n − 1)(𝕃 − 1)𝕃^(−n), MF = 1 − 𝕃; 𝕃^(n²/2)/[GL(n)]; 𝕃/(𝕃 − 1)² | holds | none |
| 11.1–11.3 | O_C(D); O_C^(⊕2); τ₀(D) | deg D = n + g − 1; Fitt₀ = (f²); (−1)(−D·β) = D·β | holds | none |
| units 5.14, 1.33, 1.6, 1.7, 5.4 | double point; node; [𝔸¹/𝔾_m], [ℙ¹/𝔾_m]; z ↦ z²; bijection onto [0, 2] | 2[pt]; 2[pt]; yes, no; f_*f^* = 2; two components against one | holds | none |

## Headline theorems and `Suggested.lean`

The four headlines of the summary: the Behrend function of the fat point and the node; the
splitting of S_X; the twisted monodromy of quadratic forms; the agreement of the two tilt slopes.
The second is stated. The other three are named in the module docstring with the carriers they
lack, and the library declarations the docstring names exist at the pins (the normal cone of a
closed immersion, constructible étale sheaves, stacks in groupoids, action quotients, algebraic
spaces, formal vertex algebras). Nothing is padding.

## Verified sound

- Declarations read: 2 of 2. README sections read: 39 of 39, every line, with the 5 supplier
  units. Check bullets recomputed: all that compute a value (values above); none false.
- Round-1 remarks checked at this head: 7; 6 repaired, 1 format note left as it was with a sound
  reason.
- Citations of other roadmaps in the changed sections: 23 rows above, all found and compared with
  the text of the cited section.
- Source locators opened in this pass: 9 in 4 sources (BUS19 Definitions 1.14, 1.15 and §2 items
  (a)–(c); DM20 Definition 3.1 and (48); JOY15 Conventions of §1, (2.43) and (2.44); DHSMB
  Assumptions 1–5 and 7 with §7.7.3). Each supports the claim made at it. The two questions the
  first round left open are answered by them: the sign of ω_L in 2.5 is the one of BUS19
  Definition 1.15, and "a separated scheme with components of finite type" is DHSMB's Assumption 3.
- Library names: 12 Tau Ceti declarations and `Ideal.pow_le_self` found at the pins.
- Policy: no `lemma`, no `set_option`, no pull-request number, no machine path in the README, the
  Lean file or the units; the change touches only the package folder.
- Ownership: no other open pull request changes this roadmap or adds the same ids to a supplier;
  BridgelandStability, VirtualFundamentalClass and its Part II are cited, not restated.

## Not verifiable

- The locators not reopened in this pass (the first round's second pass matched 116 of them in all
  40 sources) were not opened again.
- The cited existence theorems (BBDJS15 Theorems 5.4 and 6.9, BBBJ15 Theorem 4.8, JS12 Theorems 2.11
  and 5.14, AHLH23 Theorem 7.27) were not re-derived. The extension of DM20 Propositions 2.16–2.17
  to every perverse sheaf in 4.5 was read for plausibility only.
- No Lean was elaborated; the signatures were read from the recorded elaborated types.
- Ownership against WeakStabilityConditions, an open roadmap close in vocabulary whose files were
  not given, was not checked.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), algebraic version, printed pp. 8–9: the source says the sheaf splits as constants plus S⁰ over any algebraically closed field of characteristic not 2; it should be characteristic 0, since the p-th power of the coordinate on the affine line is a section outside both summands; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, printed p. 68: the source says a graded vertex algebra satisfies the identity, creation and weak commutativity axioms; it should also require translation covariance, which they do not imply; affects nothing.
- **Misprint** in BMT14 at Definition 3.2.3, printed p. 12: the source says the tilt slope of a subobject is compared with the twisted slope of the quotient; it should be the tilt slope of the quotient; affects nothing.
- **Misprint** in KS08 at Proposition 7, printed p. 54: the source says the quadratic summand is half the second composition applied to the element twice; it should be half the pairing of the first composition of the element with the element; affects nothing.

## Copyright, licences and scope

Wording: the README's text was set beside the source at the 9 locators opened in this pass, and at
5 further prose passages (the L-chart bullet of 2.5 against BUS19 §2; the Relative CoHA bullet of
7.1 against DM20 at (48); the 2-Calabi–Yau bullet of 8.2 against DHSMB §§4.1–4.3; the Stacks bullet of
2.4 against JOY15 Theorem 2.56; the Local constancy bullet of 0.3 against JOY15 Definition 2.5 and the text before it). None
reproduces a sentence or follows one clause by clause; DHSMB's five assumptions are compressed
into one sentence in a different order of words, and the shared runs are formulas and standard
names.

Arrangement: KS08 has the largest share, 40 of 358 source citations, all but one in Layer 10. Its
parts (stability data, ind-constructible categories, motivic functions, orientation data, the
invariant, cluster transformations) map onto no run of the twelve layers; inside Layer 10 the order
is forced by the needs lines (10.4 needs 10.1–10.3, 10.2 needs 10.1).

Reuse: no table, figure or list is taken over.

Source independence: 14 passages compared with 4 sources, none shared; largest share KS08, 40 of 358 locators; contents compared with KS08: independent.

Research link: The layers define the objects in which Joyce–Song (2008) state generalised DT invariants, Kontsevich–Soibelman (2008) the motivic invariant, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, Joyce (2021) vertex algebras; README summary and these sources as read.

## For the human reviewers

- **Scope.** JOY21, on which 9.2 rests, is cited as an arXiv manuscript only (References); BLM24 Theorem 4.3, published, restates the construction used.
- **Scope.** DHSM, DHSMB, GRO19 and PAD23 are listed in the References as arXiv preprints with no journal data; I did not check whether they have appeared.
- **Scope.** By its summary the roadmap states definitions and Checks and proves no theorem of its sources; `Suggested.lean` holds one theorem, the affine form of the splitting of S_X.
- **Not tested.** Ownership against the open roadmap WeakStabilityConditions, whose files were not given.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ca2abcaa5324a7a0d668ffaef22f412073f6389", "job": "RT-DonaldsonThomasTheoryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
