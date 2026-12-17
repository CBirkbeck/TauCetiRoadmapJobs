<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7792527258 -->
Review (claude) of eb2fc85

Verdict: accepted

**Source independence:** 15 passages compared with 10 sources (BBDJS15, BBBJ15, BUS19, REI05, DHSMB, DHSM, PTK3, DM20, JOY21, BLM24), none shared beyond formulas, standard names and lists of hypotheses; largest share KS08, 41 of 398 locators; contents compared with KS08: independent (10.2 is built on DL01, 10.4 gathers KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2, and the order of 10.1–10.4 is forced by their needs lines).

**Research link:** the layers define the objects in which Behrend 2005, Joyce–Song 2008, Kontsevich–Soibelman 2008 and 2010, Brav–Bussi–Dupont–Joyce–Szendrői 2012, Davison–Meinhardt 2016, Davison–Hennecart–Schlegel Mejia 2022–2023 and Joyce 2021 state their theorems on Donaldson–Thomas invariants; this rests on the README's sources, read at the sampled locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the previous review, the Chern character with supports of 11.3 cited to sections that treat compact pairs only, is repaired: the class is now a based map out of a homotopy cofibre, pulled back from the universal classes, and I recomputed it on five instances. The fifteen sampled sections were read against their sources at every locator and recomputed, the sections the previous table did not cover were recomputed in full, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction and one format note, neither blocking.

## C01 — The space BU × ℤ and its universal Chern classes are cited one section away from where the suppliers build them

In the needs lines of 4.5 (line 963) and 11.3 (line 2228), and in the contract list (line 2472), BU × ℤ is cited as "TopologicalKTheory T2", and the universal Chern classes as CharacteristicClasses C3.2 (with C5.2 in 4.5). A reader who opens T2 finds the space used, not built: T2.1 defines the comparison of maps `X→BU×ℤ` with `K(X)` "for compact Hausdorff X, using T1.6's actual stable Grassmannian carrier", and the carrier with its integer components is T1.6 (item T1.6d: "On BO×ℤ and BU×ℤ also add the integer components"). Likewise C3.2 defines the Chern classes of a bundle, while the classes on the classifying spaces and their compatibility with stabilisation, which is what a class on BU × ℤ pulled back to a non-compact 𝒳^top needs, are C3.4 ("Compute `H*(BU(r);Z)=Z[c₁,…,c_r]` … Compare stabilization and rank restrictions").

No statement of 4.5 or 11.3 changes: the objects exist where the supplier says. The smallest change is to write "TopologicalKTheory T1.6 (the carrier BU × ℤ)" beside or in place of T2, and to add "C3.4 (the classes on BU(r) and their stabilisation)" to the citations of C3.2, in the three places. The previous review proposed the citation as it now stands, so this is a refinement of that proposal, not a fault of the repair.

## N01 — The L-chart of 2.5 is cited to three items of the source, of which one concerns it

In 2.5 (line 449) the conditions on an L-chart are cited as "BUS19 §2, items (a)–(c)". In the source, item (a) is the L-chart; (b) and (c) are the M-charts and LM-charts, which 2.5 does not use. "BUS19 §2, item (a), p. 14" is the exact locator.

## Repairs of the previous round

- **F01 (Chern character with supports, 11.3): repaired.** The bullet now reads: "The realisation of 4.5 sends I to a map 𝒳^top → BU × ℤ, and the trivialisation to a homotopy from its restriction to (𝒳∖Z)^top to the constant map at the point of O. Together they give a based map from the homotopy cofibre C of (𝒳∖Z)^top → 𝒳^top to (BU × ℤ, O), well defined up to based homotopy. Put H^*(𝒳, 𝒳∖Z; ℚ) = H̃^*(C; ℚ) … For k ≥ 1, ch^Z_k(I) ∈ H^(2k)(𝒳, 𝒳∖Z; ℚ) is the pullback of the universal ch_k ∈ H^(2k)(BU × ℤ; ℚ) = H^(2k)(BU × ℤ, O; ℚ) … No compactness of 𝒳^an or of Z is used." The needs line drops TopologicalKTheory T3 and adds T2, CharacteristicClasses C3.2 and AlgebraicTopology §4.5; the contract list follows; a Check on M = 𝔸¹ (not compact) is added. The author's refinement of the proposed repair is right: the trivialisation gives a homotopy, not a strict map of pairs, and (𝒳∖Z)^an ⊆ 𝒳^an is open, so the class has to live on the cofibre. The rows of the table below give the values.
- **C01 (docstring on stacks at the pins): applied.** The module docstring now says "Tau Ceti has stacks in groupoids for the fppf topology (`TauCeti.AlgebraicGeometry.StackInGroupoids`), fppf quotient stacks `[X/G]` (`CategoryTheory.Over.actionQuotient`) and algebraic spaces (`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`), but no algebraic stacks with their smooth atlases". I opened the three declarations at the pin (`TauCeti/AlgebraicGeometry/Stack/StackInGroupoids.lean`, `TauCeti/AlgebraicGeometry/Stack/ActionQuotient.lean`, `TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean`).
- **The repaired pattern elsewhere.** No other section cites T3 or a relative K-theory class. The one other K-theory class of a non-compact space is the Chern-class bullet of 4.5, an absolute class pulled back from universal classes; C01 above concerns where its carrier is cited. The "Stacks" bullet and the "Enlarging Z" Check of 11.3 hold for the new definition, the cofibre being functorial in the pair.

## Supplier citations

The section the repair changed is 11.3; the table also carries every other citation of another roadmap in a needs line, resolved again now: on the roadmap repository's main branch, or at the head of the open pull request for the two suppliers that are new roadmaps earlier in the merge order. "Read" means I read the body at the cited section; otherwise the heading names what is used. The last rows are the citations the package's own supplier units make.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings: stacks in groupoids; algebraic stacks; inertia and presentations; quotient stacks | points and stabilisers are §1.20's inertia |
| 0.1 | EtaleCohomologyFoundations F.2.5, F.4.2–F.4.3, F.4.5 | yes | yes, headings: compact-support cohomology; classical realization and finite-level limits; comparison; rational realization and finite-dimensional cohomology | — |
| 0.2 | NashBlowups §§2.1–2.2 | yes | yes, read §2.1: `ν : X* → X` and the Nash cotangent bundle `ν*Ω → L`; §2.2 heading: properness | — |
| 0.2 | SchemeAndStackFoundations §5.2, §5.4, §5.14 | §5.2, §5.4 yes; §5.14 added by this package | yes, read §5.2: `deg : CH_0(X) → ℤ` for `X` proper; §5.4 heading: Chern classes | main's Layer 5 ends at 5.13 |
| 0.3 | ComplexComparisonPartII §C-1.1 | yes | yes, heading: analytic local models and scheme analytification | — |
| 0.3 | ComplexManifolds §7.5 | yes | yes, heading: holomorphic cotangent and canonical bundles | — |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21, §5.5 | yes | yes, read §5.5: `normalCone i := Spec_X (⊕ I^n/I^{n+1})` | — |
| 1.1 | VirtualFundamentalClass §1.5, §5.3 | yes | yes, headings: normal cones and deformation; intrinsic normal cone (read: `𝔠_X` glued from `[C_{U/M}/T_M]`) | — |
| 2.1 | ComplexComparisonPartII §C-1.1 | yes | yes, heading | — |
| 2.1 | ComplexManifolds §7.5 | yes | yes, heading | — |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings | — |
| 2.4 | SchemeAndStackFoundations §1.22, §1.15, §2.11 | yes | yes, read §1.22: quasi-coherent modules, pullback; §1.15 has the Check `torsorClasses (μ_2 / Spec ℚ)`; §2.11 heading: Kummer sequence | — |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes, read: exterior powers on stalks; the sheaf wedge product and the determinant of an extension | — |
| 2.4 | ComplexManifolds §7.5 | yes | yes, heading | — |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes, headings: trivialisations, gluing, line bundles, normal bundle, cotangent and canonical bundles | — |
| 2.5 | ComplexKahlerGeometry §1.3, §2.5 | yes | yes, read §1.3: types `(p,q)`, the decomposition of d, pullback along pseudoholomorphic maps; §2.5 heading: holomorphic-form sheaves | — |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes, heading | — |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3, §1.6 | §§1.2–1.3 yes; §1.6 added by this package | yes, read §1.2: six operations, external product, Verdier duality `D_X`; §1.3 heading: middle perverse sheaves | main's Layer 1 ends at 1.5 |
| 3.1 | SchemeAndStackFoundations §1.15 | yes | yes | torsors and their classes |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes, §1.4 heading: Betti nearby and vanishing cycles | — |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3, §1.6 | as for 3.1 | yes | — |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes: `f^*`, `f^!` for algebraic maps | — |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings | — |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1, §1.2, §1.4, §2.1 | yes, at its open head (a new roadmap, earlier in the merge order) | yes, headings: test rings; module-category functor; perfect modules; prestacks and their points | — |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | yes | yes, headings: animation; characteristic p; totalizations; animated rings and their modules | — |
| 4.1 | DGAInfinity §1.2, §1.3, §5.5 | yes | yes, headings: dg categories; dg modules; perfect modules and compact objects | — |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes | yes, heading: perfect complexes, finite models and effectivity | — |
| 4.2 | QuiverRepresentations §0.1, §1.1 | yes | yes, read §0.1 (path algebra, generators, Checks on `k×k`); §1.1 heading | — |
| 4.2 | SchemeAndStackFoundations §1.17, §1.21, §1.33 | §1.17, §1.21 yes; §1.33 added by this package | yes, headings: categorical and geometric quotients; quotient stacks | main's Layer 1 ends at 1.32 |
| 4.2 | ZigzagPreprojective §6.1 | yes | yes, heading: Ginzburg algebras and their Calabi–Yau completions | — |
| 4.3 | SchemeAndStackFoundations §1.17, §4.14 | yes | yes, read §4.14: `hilbert_quot_schemes` for `X → S` projective, `S` Noetherian | — |
| 4.4 | SchemeAndStackFoundations §1.19, §2.18 | yes | yes, headings | — |
| 4.4 | SchemeKTheoryOperations §1.3 | yes | yes, heading: perfect objects and derived operations | — |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1, §7.3 | yes | yes, read §5.1: rigidification of a stack locally of finite presentation; §7.3 heading: Picard stack carriers | — |
| 4.4 | ComplexComparisonPartII §C3.2c | yes | yes, read: `cohStack_algebraic` for `f` separated of finite presentation | — |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes (open head) | yes, heading | — |
| 4.5 | EtaleHomotopyTypes §5.2, §5.4 | §5.2 yes; §5.4 added by this package | yes, heading §5.2: Betti realization of simplicial varieties | main's Layer 5 ends at 5.3b |
| 4.5 | AlgebraicTopology Layers 2 and 6 | yes | yes, headings: relative singular chains and homology; cohomology, products and manifold duality | — |
| 4.5 | Orbifolds §4.3, §4.9 | yes | yes, read §4.3: "realization descent for the Čech nerve of a numerable surjective submersion" from local sections and a partition of unity; §4.9: comparison of good-degeneracy (proper simplicial) spaces | — |
| 4.5 | CharacteristicClasses C1.1b, C3.2, C5.2 | yes | C1.1b yes (read: "for every Hausdorff topological group G"); C3.2 yes; C5.2 yes as a consequence | C5.2 is Borel's theorem `H*(BG;ℝ) ≃ H*(BT;ℝ)^W`, which gives the ring of BU(n) with `W = S_n`; the ring itself is computed in C3.4 (C01) |
| 4.5 | TopologicalKTheory T2 | yes | yes, by reference | the carrier is T1.6 (C01) |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2, §1.3, §1.7 | §1.2, §1.3 yes; §1.7 added by this package | yes: `Rf_!`, `RΓ_Z`, proper base change; perverse cohomology | — |
| 5.1 | SchemeAndStackFoundations §2.6, §4.14 | yes | yes, headings: quasi-coherent cohomology; Hilbert and Quot schemes | — |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes, at its open head (a new roadmap, earlier in the merge order) | yes, read: slope and Gieseker stability of a torsion-free sheaf by the reduced Hilbert function | used by the agreement Check only |
| 5.2 | BridgelandStability §7.1, §7.2 | yes | yes, headings: torsion pairs and the Happel–Reiten–Smalø tilt; tilting stability conditions | — |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes | yes, heading: abstract intermediate extension and torsion tilting | — |
| 5.2 | SchemeAndStackFoundations §5.8 | yes | yes, read: `ch` and `td` in Grothendieck–Riemann–Roch | — |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2, §1.7 | yes | yes, headings: `Num(X/S)`; numerical Néron–Severi theorem; ampleness and the Nakai–Moishezon and Kleiman criteria | — |
| 5.3 | SchemeAndStackFoundations §5.8, §5.10 | yes | yes, §5.10 heading: Riemann–Roch on surfaces, numerical equivalence, Hodge index | — |
| 5.3 | K3Surfaces §0.1 | yes | yes, read: `IsAlgebraicK3` | — |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes, heading | — |
| 5.4 | BridgelandStability §0.1, §1.2, §2.2, §3.1 | yes | yes, headings: filtrations and slicings; t-structures of a slicing; pre-stability conditions; support property | — |
| 5.4 | SchemeAndStackFoundations §1.33 | added by this package | yes | — |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes, read: `K₀Var k` over any field, `𝕃=[𝔸¹]` | — |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings | — |
| 6.1 | ReductiveGroups §7.1 | yes | yes, heading: Borel subgroups and maximal tori | — |
| 6.1 | GroupSchemesOverABase §3.5 | yes | yes, read: centralisers and normalisers, "the Weyl group on points is `BialgHom.weylGroup`" | — |
| 6.2 | ComplexComparisonPartII §C3.2c | yes | yes | — |
| 6.2 | SchemeAndStackFoundations §4.14 | yes | yes | Quot schemes |
| 6.4 | GrothendieckEulerForms §5.4, §7.2 | yes | yes, read: `χ(X, Y) = ∑ (−1)ⁿ dim Extⁿ` under Euler-admissibility; left and right numerical quotients | — |
| 6.4 | ComplexComparisonPartII §C3.2c | yes | yes | — |
| 7.1 | QuiverRepresentations §4.1 | yes | yes, heading: projective resolutions and native Ext (read: the Hom–Ext differential) | — |
| 7.1 | GrothendieckEulerForms §5.8 | yes | yes, read: "for a finite acyclic quiver" the Ext-Euler form is the Ringel form | 7.1 cites it for acyclic Q only, as it is stated |
| 7.1 | AlgebraicTopology Layer 6 | yes | yes | cap products, manifold duality |
| 7.1 | SchemeAndStackFoundations §1.33 | added by this package | yes | — |
| 7.2 | SchemeAndStackFoundations §1.21, §1.22, §1.22a, §2.6, §2.18 | yes | yes, read: §1.22 *QCoh.pushforward* and *QCoh.presentationEquiv*; §1.22a the flat base change isomorphism `g^* f_* F → f'_* g'^* F`; §2.6 `proper_fibreDimension_vanishing` and flat base change of `R^p f_*`; §2.18 `totalDirectImage` | — |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes (open head) | yes, read: classical quotient stacks, the equivalence on bounded-below objects | — |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes, heading: Verdier quotients, compactness and group actions | — |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes | yes, headings: the singularity category; matrix factorizations | — |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2, §1.3 | yes | yes: external product and `Rf_*` in §1.2 | — |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, heading: middle perverse sheaves | — |
| 8.2 | SchemeAndStackFoundations §1.33 | added by this package | yes | — |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes, heading: formal vertex algebras and the Borcherds identity | agreement Check only |
| 9.2 | CharacteristicClasses C3.2 | yes | yes | Chern classes |
| 10.1 | DGAInfinity §2.3, §3.4, §9.2 | yes | yes, headings: `A∞` categories and functors; Kadeishvili's theorem; dualizing bimodules and Calabi–Yau structures | — |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes | yes, read: the jet scheme of `f : X ⟶ S` for `m ≥ 0` | — |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | yes | — |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes | as for 2.4 |
| 10.4 | MotivesAndAlgebraicCycles §1.7, §2.3 | yes | yes, headings: other adequate quotients; realizing pure motives and identifying homological quotients | — |
| 10.4 | ScatteringDiagrams §0.3, §4.3 | yes | yes, read §4.3: quantum coefficients with a unit `q` and an integral alternating form; §0.3 heading: filtered algebras and completions | — |
| 10.4 | BridgelandStability §0.1, §3.1 | yes | yes, headings | — |
| 11.1 | SchemeAndStackFoundations §2.18, §4.14 | yes | yes | — |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | yes | yes, headings: the enhanced derived category; quasicoherent derived sheaves and base change | — |
| 11.2 | SchemeAndStackFoundations §1.21, §3.4, §4.14, §5.10 | yes | yes, read §1.21: `[𝔸¹/𝔾_m]` classifies a line bundle with a section; headings §3.4 (divisor classes), §5.10 | — |
| 11.3 | TopologicalKTheory T2 | yes | yes, by reference | T2.1 uses BU×ℤ "using T1.6's actual stable Grassmannian carrier"; the carrier is T1.6 (C01) |
| 11.3 | CharacteristicClasses C3.2 | yes | yes | Chern classes of complex bundles, with uniqueness; stabilisation on BU(r) is C3.4 (C01) |
| 11.3 | CharacteristicClasses C6.2 | yes | yes | "`ch_j(E)` as the rational Newton polynomial in integral c_i, normalized by j!" |
| 11.3 | AlgebraicTopology §4.5 | yes | yes | mapping cylinders with the homotopy extension property; the comparison `H^n(X,B;M)≃H̃^n(X/B;M)` for closed cofibration pairs and "the natural comparison with the mapping-cone homotopy cofiber" |
| 11.3 | AlgebraicTopology Layer 6 | yes | yes | cup and cap products with relative classes |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | six operations, `D_X`, `RΓ_Z = i_* i^!`, proper base change |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | added by this package | yes | flat pullback on Borel–Moore homology, commuting with smooth pullback |
| MixedHodgeModulesAndIrregularHodgeTheory §1.6 (addition) | EnhancedDerivedSheaves §§0.1–0.4, E1.4; ComplexComparisonPartII §C-1.1 | yes | yes, headings: enhanced derived sheaf categories to coherent derived functors; tensor, Hom, pullback, pushforward | — |
| MixedHodgeModulesAndIrregularHodgeTheory §1.7 (addition) | ComplexComparisonPartII §§C-1.1, C-1.2 | yes | yes, headings: analytic local models and analytification; analytic quotients and completed stalks | — |
| EtaleHomotopyTypes §5.4 (addition) | Orbifolds §4.3, §4.9 | yes | yes, read as for 4.5 | — |
| EtaleHomotopyTypes §5.4 (addition) | CharacteristicClasses C1.2b; ComplexComparisonPartII §C-1.1; GeneralizedCohomology §G2.1 | yes | yes, headings: bundle and coefficient comparisons, and Čech cohomology; analytification; the Kan–Quillen model | — |

The five units the package adds to its suppliers are unchanged since the previous review. I read each again: SchemeAndStackFoundations §5.14 and §1.33, MixedHodgeModulesAndIrregularHodgeTheory §1.6 and §1.7, EtaleHomotopyTypes §5.4. Their ids are the next free ones on main (the layers end at 5.13, 1.32, 1.5 and 5.3b), each source locator they carry is one this README gives (BBDJS15 §2.6, p. 17, in 3.1; VER76 and ALP13 in the contract list), and none carries a record line or a gap.

## Adversarial pass

The sampled sections, the headline statements, the repaired passage, and the sections the previous table did not cover (0.2, 0.3, 2.5, 3.1, 4.1, 5.4, 6.1–6.4, 7.2, 8.1, 8.2, 9.1, 9.2, 11.2). For the other sections I rely on the previous table, whose rows carry values and whose text is unchanged.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 11.3 ch^Z_k via the cofibre (repaired) | Z = 𝒳; Z = ∅; k = 0; 𝒳 = ℂ, Z = {0}, I = O trivialised by zⁿ | C = 𝒳^top₊ and ch^Z_k = ch_k(I); C contractible and ch^∅ = 0 = ch_(≥1)(O); H⁰(BU × ℤ, pt) ≠ H⁰(BU × ℤ), so k ≥ 1 is needed; C ≃ S² → BU(1) of degree n, class n·u although ch₁(O) = 0 | true; the class depends on the trivialisation, as it must | none |
| 11.3 H^(2k)(BU × ℤ) = H^(2k)(BU × ℤ, pt) | k = 1, 2 | neighbours H^(2k−1)(pt) = H^(2k)(pt) = 0 | true | none |
| 11.3 new Check, M = 𝔸¹ | c = [𝔸¹], Z = 𝒳 = 𝔸¹ × X | H^BM_2(ℂ) = ℚ, H_2(ℂ) = 0; π_M^*[𝔸¹] = [𝔸¹ × X]; pushforward keeps the degree-6 part: (−1)^(k+1)∫_X ch_(k+2)(F)·γ | true; agrees with the B𝔾_m Check | none |
| 11.3 τ₀(D) on ideal sheaves | ch₂(I) = −β | (−1)¹(−D·β) = D·β | true | none |
| 2.1 splitting, affine form (headline, in Lean) | A = 0; I = ⊤; K[x]/(x²) in K[x]; idempotent ē; non-smooth A | ⊥ = ⊥; ⊥ = ⊥; kernel K ⊕ K·x³, image K; lift with e² − e ∈ I², (2e − 1)² = 1 + 4(e² − e), so de ∈ I·Ω; for any A, d(f̄) = 0 in Ω of the reduced A/√I, so f̄ is constant on each component | true in both directions, for every finitely generated A | none |
| 0.2 Euler obstruction | cusp; node | Ṽ = 𝔸¹, μ⁻¹(0) = Spec K[t]/(t²), s = 2[pt] by §5.14's double-point Check, Eu = 2; 1 + 1 = 2 against the indicator 1 | true | none |
| 0.3 critical loci and Milnor fibres | x³, char 3; x^p; x^k, k = 1; sum of squares | (3x²) = (x²), and d(x³) = 0 in char 3; Crit = 𝔸¹ with f not constant; one point, f not critical; ideal (2x_i) = maximal ideal for char ≠ 2 | true | none |
| 2.2 no structure on K[x, y]/(x, y)² | chart of dimension n | (n − 2) + 3 = n + 1 generators against n partials | true | none |
| 2.3, 2.4 on B𝔾_m | pullback formula against κ | (Λ¹𝔤^∨)^(⊗−2) = 𝔤^⊗2 = (Λ⁰)^⊗2 ⊗ (Λ¹𝔤)^⊗2; formula as BBBJ15 (3.13) | agree | none |
| 2.5 sign of ω_L | y = x² in (ℂ², dx∧dy); Ψ = (2x, y/2); graph of d(x³/3 − x); shear (x + cy, y) | −dλ = Σ dx_i∧dy_i, graph of d(x³/3); u³/24, pulled back by x ↦ 2x gives x³/3; f(±1) = ∓2/3 and f + 2/3 = (x − 1)²(x + 2)/3 ∈ I²; f = u³/3 − cu⁴/2 + …, same class modulo (u⁴) | true; the three conditions on an L-chart are each needed | none |
| 3.1 twist | ℂ^× with z ↦ z² | H⁰(ℂ^×, L_Q) = 0 against H⁰(ℂ^×, ℚ) = ℚ | true | none |
| 3.3 Θ_Φ on a point | z and −z for (pt, 0) ↪ (ℂ, z²) | identification changes by det = −1, trivialisation dz by −1, product +1 | true; P_Φ is needed | none |
| 3.4 orientation on atlases | B𝔾_m, pt and 𝔾_m | 𝔤 ⊗ 𝔤^∨ = O; square of t^*K^(1/2) ⊗ Λ^top T^*_(T/X) is K_T by (3.13) | true | none |
| 4.3 framed moduli | (m, n, d) = (1, 0, 1), (0, 1, 2), (0, n, d ≤ n), (m, 1, 1), (1, 1, d) | empty, formula 0; empty, formula −2; Grassmannian of dimension d(n − d) = nd − d²; 𝔸^m of dimension m; 𝔸^d | nonemptiness condition is exact; dimension formula holds when nonempty | none |
| 4.4 perfect complexes | O ⊕ O[1]; zero object | Ext^(−1) ⊇ Hom(O, O) ≠ 0; Aut(0) = 1 | true (as in the previous table) | none |
| 6.2 Hall product | Vect; quiver 1 → 2 | δ₁ * δ₁ = [BB] = (1 + 𝕃)δ₂; Ext¹(S₁, S₂) = K, Ext¹(S₂, S₁) = 0 | true | none |
| 6.3 ε̄^(2) | Vect, τ constant | δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂; (1 − 𝕃)[BGL₂] = −1/(𝕃(𝕃 − 1)(𝕃 + 1)); Π^vi_1[BB] = [BB] − [BT], so δ₂ − ½[BB] is fixed | true | none |
| 6.4 Lie bracket and DT̄ | Jacobi; skyscraper class | a(b − c) + b(c − a) + c(a − b) = 0 with equal signs; ν_X = −1, DT̄ = −χ(X) | true | none |
| 8.1 roots | A₂ form on ℕ²; (m, n) = −2mn on ℕ; zero form on ℕ | (m, m) = 2 at e₁, e₂, e₁ + e₂ and ≥ 6 elsewhere, e₁ + e₂ fails 0 > 0, n⁺ of 𝔰𝔩₃; difference 2 − 2s + 4Σm_im_j ≥ 2(s − 1)² > 0; Σ = {1}, 2 > 4 fails | true; definitions as DHSMB (3.1), §3.5.2 | none |
| 8.1 finiteness of decompositions | equal partial sums | a ≠ 0 with −a ∈ 𝕄, then (ka, −ka) distinct in a lattice | true; the vanishing on M_0 is needed (ℕ, G in degree 0) | none |
| 8.2 the assumption on cl | two loops; the three-vertex quiver | cl(i, j) = i + 2j: cl⁻¹(2) = {(2, 0), (0, 1)}; (e_i, e_j) = −2, −2, −6, −1, −3, −3, e₃ − e₁ − e₂ in the kernel, cl(e₃) = f₁ + f₂ with 8 > 4 + 4 false | true; generators are read on components, as DHSMB §6.4.3 does | none |
| 8.2 BPS sheaf of a quiver | Jordan, W = 0; W = x³/3 − x; W = x³/3 | ℚ_(𝔸¹)[1]; values ∓2/3 at ±1, rank 2, zero fibre alone gives 0; rank 2 at 0 | true; definition as DM20 Theorem A | none |
| 9.1 covariance | k[x], D(xⁿ) = x^(n+1) | D(x²) − x·Dx = 0 against Dx·x = x³; Y(Dx, z) = (d/dz)Y(x, z) still holds | true; consistent with the first Check | none |
| 9.2 state-field map | degrees; X = pt, BGL₁ × BGL₁; Y(1, z) | the term lies in H_(a+b−2i+2j) of class α + β, of shifted degree ã + b̃ + 2(χ(α,β) + χ(β,α) − i + j), and its power of z has degree −2(χ(α,β) + χ(β,α) − i + j): total ã + b̃; E• ⊕ σ^*(E•)^∨ = (L₁ ⊗ L₂^∨)^⊕2, c₁ = 2(h₁ − h₂), against −2(h₁ − h₂) for Ext; only c₀ and t₀ contribute | true; formula as JOY21 (4.10)–(4.11), Θ as BLM24 Definition 4.1 | none |
| 10.2 motivic Milnor fibre | x²; smooth f; xy | [μ₂]; 1; n-th coefficient (n − 1)(𝕃 − 1)𝕃ⁿ·𝕃^(−2n), so 1 − 𝕃 | true | none |
| 10.4 motivic DT invariant | one spherical object; two orthogonal ones | w = 𝕃^(n²/2), integral 𝕃^(n²/2)/[GL(n)]; 𝕃/(𝕃 − 1)² = (𝕃^(1/2)/(𝕃 − 1))² | true; weight as KS08 Definition 17 | none |
| 11.2 Fitting support | O_C^(⊕2) | Fitt₀ = (f²) = Ann² | true | none |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward edge, no algorithm, no `set_option`, no sorried data, no gap, no machine path. The dependency check prints `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- **Sources: the fifteen sampled sections, each read at its locator.** 0.3: JOY15 Definition 2.5 (p. 11), JS12 Definition 4.6 (p. 38). 2.2, 2.3: JOY15 Proposition 2.8 (p. 12), Definition 2.18 (p. 16), Proposition 2.49 (pp. 29–30), Corollary 2.52 and Definition 2.53 (p. 32), Example 2.55 (p. 33); BBBJ15 Definition 3.12 (p. 25), Theorem 3.15 (pp. 26–27). 2.5: BUS19 Definition 1.14 (pp. 11–12), Definitions 1.15–1.16 (p. 12), §2 (pp. 14–15), Theorem 3.1 (p. 25), §3.2 (pp. 27–28); GS26 Definition 1.17 (p. 14). 3.1, 3.3: BBDJS15 §§2.1–2.2 (pp. 6–10), Definition 2.9 (p. 10), (2.12) (p. 14), §2.6 (p. 17), Theorem 3.1 (p. 26), Definition 5.2 and Theorem 5.4 (pp. 49–51), (5.17) (p. 52), Theorem 6.9 with (6.6) (p. 62), (6.9)–(6.10) (p. 63). 3.4: BBBJ15 Definition 3.16 and (3.13) (p. 27), Lemma 3.17 (p. 28), Theorem 4.2 (p. 34), Propositions 4.3 and 4.5 (pp. 34–36), Definition 4.6 and §4.3 (pp. 39–41), Theorem 4.8 (pp. 41–42). 4.3: REI05 Definition 1.1 (p. 2), Lemma 1.2 and its remarks (pp. 2–3); PT24C3 §2.10 and Definition 2.6 (p. 19); PAD23 §2.3 (p. 14). 4.4, 9.2: JOY21 Definition 4.1 (p. 68), Assumption 4.4 with (4.3)–(4.6) (pp. 69–70), Definition 4.5 with (4.10)–(4.11) and Theorem 4.6 (p. 71), Remark 4.10 (p. 74), (7.35)–(7.38) (pp. 142–143); BLM24 Definition 3.1 (p. 31), Definition 4.1 (p. 43), Theorem 4.3 (p. 44), Definition 4.4 (pp. 44–45). 8.1, 8.2: DHSMB §1.1.2 (p. 3), §1.2 (pp. 4–5), §3.1.1 and §3.2 (p. 14), §3.5.1–§3.5.2, Proposition 3.5 and Definition 3.6 (pp. 16–18), Assumptions 1–5 (pp. 20–21), Lemma 5.2 and Propositions 5.3–5.4 (pp. 25–26), Assumption 7 (p. 26), Lemma 6.5 (p. 28), §6.4.3 (p. 30), Definition 7.15 (p. 37); DM20 Theorem A (pp. 5–6), Definition 3.1 (p. 27), §4.2 (p. 37); DHSM §1.2.5 (p. 8), §6 (p. 26); PTK3 §8.2.1 (p. 58), with g ≥ 2 as PTK3 §7.1 assumes. 10.2, 10.4: DL01 Definition 3.2.1 (p. 9), Theorem 3.3.1 (p. 10), Theorem 3.5.2 and Definition 3.5.3 (p. 12), Notation 3.5.4 (p. 13); KS08 Proposition 8 (p. 59), §4.3 (p. 65) with Theorem 6 (p. 68), Definitions 11–12 (p. 74), Question 1 (p. 78), Definition 15 (p. 81), Definition 17 (p. 93), Theorem 7 (p. 95), Definition 18 (p. 101), §6.4 (p. 102). 11.3: the locators of the previous round, unchanged. No locator slip beyond N01. The author flagged no locator as unverified. The 40 keys the README cites are the 40 entries of the manifest.
- **Lean.** `lake env lean` on `packages/DonaldsonThomasTheoryDictionary/Suggested.lean`: one warning, `declaration uses 'sorry'` at the theorem; no error. The elaborated types agree with README 2.1: `sSections` keeps `K`, `A`, `I` and its three instances; the theorem keeps `IsAlgClosed K`, `CharZero K` and `Algebra.FiniteType K A`. One-tactic probe of the one sorried theorem on a copy: `rfl`, `simp`, `simp [sSections]`, `infer_instance`, `exact?`, `aesop`, `ext x; simp [sSections]` and `exact Submodule.map_span _ _` all fail (the `ext` attempt leaves the goal `(∃ a, D a ∈ I • ⊤ ∧ mk a = x) ↔ …`), so it is not padding. The header imports two Mathlib modules that exist at the pin.
- **Headline theorems.** Four in the Summary. The splitting of `S_X` is stated, at the README's generality. The Behrend values, the twisted monodromy and the tilt-slope identity are named in the docstring as not statable, with the missing carriers; the previous review searched the pins for them and the pins have not moved.
- **Names at the pins.** Found again at the pinned Tau Ceti: `normalCone` (`TauCeti/AlgebraicGeometry/NormalCone/Basic.lean`), `constructibleSheaf` (`TauCeti/AlgebraicGeometry/Sites/Etale/Constructible.lean`), `StackInGroupoids`, `actionQuotient`, `IsAlgebraicSpace`, `FormalVertexAxioms` (`TauCeti/Algebra/Vertex/Axioms.lean`), `ComplexAnalyticSpace`, `TauCeti.PathAlgebra.cyclicDerivative`, `twistedMonoidAlgebra`, `isFlasque_tilde_of_injective`, `isFinitePresentation_higherDirectImage_of_isProper`, and the two `fittingIdeal`. The README's only backticked names of its own, `sSections` and `sSections_map_eq_span_idempotents`, are declared.
- **Duplication.** Searched the roadmaps on main and the open ones by object: Behrend function, d-critical loci, cohomological Hall algebras, BPS sheaves, motivic Milnor fibres, noncommutative Hilbert schemes, stack functions, Mukai vectors, descendents: stated nowhere else. Good moduli spaces and Segre classes of cones are defined neither on main nor in the open revision of SchemeAndStackFoundations (both end at 1.32 and 5.13, and name good moduli spaces only in the reference to Alper's paper), so the two added units have no second owner.
- Overlap check: read WeakStabilityConditions (open), BridgelandStability, VirtualFundamentalClass and VirtualFundamentalClassPartII (main); nothing shared. WeakStabilityConditions owns weak stability functions on hearts and their tilts, and lists slope, Gieseker and tilt stability under "Not owned here", left to roadmaps that are neither on main, open nor on the board; Joyce's weak stability conditions (τ, T, ≤) of 5.1 are a different notion. BridgelandStability owns slicings and tilts, which 5.2 cites; VirtualFundamentalClass owns the intrinsic normal cone, which 1.1 cites.
- **Overlap facts.** No open pull request changes this roadmap, drops an id it cites, or adds one of the five ids it adds to its suppliers.
- **Organisation.** The layers are named by their mathematics and ordered by their needs lines; the README does not say it follows a source.
- Downstream use: the DT perverse sheaf of an oriented d-critical locus (BBDJS15 Theorem 6.9; first item of the downstream consumers), 8 clauses: d-critical locus → 2.2; orientation → 2.4; perverse sheaves with duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 and the added §1.6; critical chart → 2.2; `PV` with `σ`, `τ` → 3.2; twist by `Q` → 3.1 and 2.4; `Θ_Φ` → 3.3; `Λ_Φ` → 2.4. Not statable at the pins, as the docstring says.
- Downstream use: `DT̄^α(τ) = −χ^na(𝔐^α_ss, Π^CF∘Π̄(ε̄^α(τ))·ν_𝔐)` (JS12 (5.8)), 7 clauses: `χ^na` → 0.1; stack of coherent sheaves → ComplexComparisonPartII §C3.2c; classes → GrothendieckEulerForms §7.2; Gieseker `τ` → 5.1; `ε̄^α` → 6.3; projections → 6.1 and 6.4; `ν_𝔐` → 1.1. Not statable at the pins.
- Downstream use: the affine splitting of `S_X`, 5 clauses: K algebraically closed of characteristic 0 → Mathlib `IsAlgClosed`, `CharZero`; A finitely generated → `Algebra.FiniteType`; `S_X(X)` → `sSections`; reduction to `A/√I` → `Ideal.Quotient.factorₐ`; locally constant functions → span of `IsIdempotentElem`. Stated; the file elaborates, and writing it needed no further instance or hypothesis.
- Source independence: 15 passages compared with 10 sources (BBDJS15, BBBJ15, BUS19, REI05, DHSMB, DHSM, PTK3, DM20, JOY21, BLM24), none shared beyond formulas, standard names and lists of hypotheses; largest share KS08, 41 of 398 locators; contents compared with KS08: independent (10.2 is built on DL01, 10.4 gathers KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2, and the order of 10.1–10.4 is forced by their needs lines).
- Research link: the layers define the objects in which Behrend 2005, Joyce–Song 2008, Kontsevich–Soibelman 2008 and 2010, Brav–Bussi–Dupont–Joyce–Szendrői 2012, Davison–Meinhardt 2016, Davison–Hennecart–Schlegel Mejia 2022–2023 and Joyce 2021 state their theorems on Donaldson–Thomas invariants; this rests on the README's sources, read at the sampled locators.

## Not verifiable

- Fulton, *Intersection Theory*: not in the sources cache. The Segre-class unit cites it at a locator the supplier's README gives; I checked that, not the book.
- Blanc's theorems (the equivalence Perf^top ≃ BU × ℤ and π₀ of M_X^top), cited through BLM24: I read BLM24's statement of them (Definition 4.1 and Remark 4.2), not Blanc's paper.
- Automatic checks set aside as false positives: the citation resolver reports that SchemeAndStackFoundations has no §5.14; that section is the unit this package adds to it (the layer on main ends at 5.13).

## Source issues

- **Gap** in JOY21 at Definition 4.1, p. 68: the source says a graded vertex algebra satisfies the vacuum, creation and weak-commutativity axioms; it should add translation covariance of the state-field map, which the three do not imply; affects nothing.
- **Gap** in REI05 at Definition 1.1, p. 2: the source says the framed moduli space is smooth and irreducible of dimension nd + (m − 1)d² with no condition; it should add that the stable locus is nonempty exactly when d = 0, or n ≥ 1 and (m ≥ 1 or d ≤ n); affects a stated result.
- **Misprint** in DHSMB at §3.5.2, item (2), p. 17: the source says the Serre relation with exponent 1 − a_(m,n) is taken for all n when a_(m,m) = 2; it should exclude n = m, where the exponent is −1; affects nothing.
- **Misprint** in DHSMB at (3.1), p. 14: the source says primitive positive roots are the elements satisfying the two inequalities, which the zero class does when it has no decomposition; it should require a nonzero class; affects nothing.
- **Misprint** in BUS19 at Definition 1.15, p. 12: the source says the Liouville form is the sum of wedge products of the fibre coordinates with the dx_i; it should be the sum of the products y_i dx_i; affects nothing.

## For the human reviewers

- Scope: a dictionary roadmap; it states definitions and cites every theorem of the papers. Its 40 sources are research papers, 21 of them recorded in `packages/DonaldsonThomasTheoryDictionary/sources.toml` by arXiv identifier with no venue or DOI (for example BEH09, JS12, KS08, DHSM, DHSMB).
- Licence: none to settle; all 40 manifest entries are recorded as certified copies from open repositories.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "eb2fc85920dd386afe4c42aecc12762feef18373", "job": "REV-PKG-DonaldsonThomasTheoryDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
