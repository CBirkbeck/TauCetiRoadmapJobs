<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7793286757 -->
Red team round 1 pass a (claude) of eb2fc85

Verdict: needs_changes

**Source independence:** 26 passages compared with 11 sources, none shared; largest share KS08, 40 of 358 locators; contents compared with KS08: independent.

**Research link:** The layers define the objects in which Joyce–Song (2008) state generalised DT invariants, Kontsevich–Soibelman (2008) the motivic invariant, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, Joyce (2021) vertex algebras; README summary and these sources as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The universal Chern classes on BU × ℤ that 4.5, 9.2 and 11.3 pull back are cited to sections that do not provide them

   An implementer of the Chern classes of 4.5 (line 920), of the state-field map of 9.2 (line 1788) or
   of ch^Z_k in 11.3 (line 2202) needs classes c_i ∈ H^(2i)(BU × ℤ) to pull back along a map
   𝔛^top → BU × ℤ, where 𝔛^top is an arbitrary homotopy type (for BGL_n it is not compact). The three
   `*Needs:*` lines (962–964, 1804, 2228–2229) and the supplier list (2470–2472) give
   "TopologicalKTheory T2 (BU × ℤ)", "CharacteristicClasses C3.2 (Chern classes)" and "C5.2
   (cohomology of BU(n))". Opened on main, none of the three states this:

   - TopologicalKTheory T2.1 only compares homotopy classes of maps X → BU × ℤ with K(X) "for compact
     Hausdorff X" (`TauCetiRoadmap/TopologicalKTheory/README.md`, the paragraph "Define the complex
     classifying comparison"); the carrier BU × ℤ itself, with its integer components, is built in
     T1.6 (T1.6d, "On BO×ℤ and BU×ℤ also add the integer components"). 4.5 does not use the
     comparison with K(X) at all, and could not for non-compact 𝔛^top.
   - CharacteristicClasses C3.2 defines c_i(E) of a vector bundle by the projective-bundle relation;
     the universal ring H^*(BU(r); ℤ) = ℤ[c₁, …, c_r] and the comparison of stabilisation and rank
     restriction, which is what puts c_i on BU and on each component of BU × ℤ, are C3.4.
   - C5.2 is the torus Chern–Weil isomorphism and Borel's theorem H^*(BG; ℝ) = H^*(BT; ℝ)^W for a
     connected compact G. For G = U(n) it does give the first Check of 4.5 with real coefficients,
     but it gives no Chern classes: the generators c_i, the integral ring (the Check "c₁ generates
     H²(B𝔾_m; ℤ)") and the passage from BU(n) to BU are C3.4.

   So "the i-th Chern class of a K-theory class" on 𝔛^top (4.5), and with it "the universal Chern
   classes of 4.5" that 11.3 refers to, are written as if supplied. The smallest repair: in 4.5 say
   that c_i(E) is the pullback, along the realisation of E composed with Blanc's equivalence, of the
   universal class c_i ∈ H^(2i)(BU × ℤ; ℤ), which on the component {d} × BU is the stable class of
   CharacteristicClasses C3.4; and in the three `*Needs:*` lines and the supplier list replace "TopologicalKTheory T2" by "TopologicalKTheory T1.6 (the carrier BU × ℤ,
   T1.6d)" and add "C3.4 (H^*(BU(r); ℤ) and its stabilisation)" beside C3.2, which stays for the
   classes of a bundle and the normalisation of c₁ of a line bundle (the sign Check of 9.2); C5.2 may
   stay for the first Check, and C6.2 for the Newton-polynomial formula. Tested on the instance that shows the gap: for 𝔛 = BGL_n the map BGL_n^top = BU(n) →
   {n} × BU is the stabilisation, and C3.4 gives c_i of the universal bundle, which is what the Check
   "the universal line bundle on B𝔾_m has c₁ a generator" computes; T2.1 says nothing about BU(n),
   which is not compact.

One finding (P2), one small correction, one format note. Everything else that was recomputed or
opened is recorded under "Verified sound", with the values.

## C01 — The unit added to EtaleHomotopyTypes (5.4) and the atlas bullet of 4.5 apply Orbifolds §4.3 to spaces that are not manifolds, while §4.3 states its descent for a numerable surjective submersion

A reader who opens Orbifolds §4.3 finds realisation descent "for the Čech nerve of a numerable
surjective submersion", and the analytification of a smooth surjection onto a singular V (the
unit's first two Checks), or S^an × EG^an → (S^an × EG^an)/G^an in 4.5 (line 913), is not one. The
unit does not rest on that hypothesis: it writes out the argument (the barycentric section from
local sections and a partition of unity, and the straight-line homotopy in the simplices), which
holds for any continuous surjection with local sections over a numerable cover (on the node × 𝔸¹
over the node the zero section is a global one, and the homotopy is the linear one in the
simplices over each point of the node). So nothing is unsupported, but
the sentence "Orbifolds §4.3 builds from exactly these data a weak equivalence" reads as if §4.3
stated the topological form. Would say instead that the construction of §4.3 uses only the local
sections and the partition of unity, and is applied here to a continuous surjection with local
sections over a paracompact Hausdorff base; the same half-sentence serves line 913.

## N01 — The first and fourth Checks of 5.4 use the Picard stack of AlgebraicModuliForArithmeticGeometry §7.3, which the `*Needs:*` line of 5.4 does not list

Lines 1158–1169 against 1152–1154. The Layer 5 Dependencies do name the roadmap; add "§7.3
(Picard stacks, for the Checks)" to the line.

## Citations of other roadmaps

Every `*Needs:*` citation of another roadmap, resolved against main, against the open head of the
two suppliers that are new roadmaps (QuasicoherentSheavesOnPrestacks, MinimalModelProgramDictionary;
both earlier in the merge order), or against the unit this package adds. The last rows are the citations made by the units the
package adds to its suppliers (the first column is then the id of the added unit: 1.6 and 1.7 in
MixedHodgeModulesAndIrregularHodgeTheory, 5.4 in EtaleHomotopyTypes; the units 1.33 and 5.14 added
to SchemeAndStackFoundations cite only sections of that roadmap, §§1.18–1.23 and §§0.3, 5.1–5.5,
which exist on main). "text read": the section's
text was opened and compared with the use; "heading and subject confirmed": the section exists
under that id and its heading names the object used, its statement was not compared line by line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 0.1 | EtaleCohomologyFoundations F.2.5 | main | yes | heading and subject confirmed |
| 0.1 | EtaleCohomologyFoundations F.4.2–F.4.3 | main | yes | heading and subject confirmed |
| 0.1 | EtaleCohomologyFoundations F.4.5 | main | yes | heading and subject confirmed |
| 0.2 | NashBlowups §§2.1–2.2 | main | yes | text read |
| 0.2 | SchemeAndStackFoundations §5.2 | main | yes | heading and subject confirmed |
| 0.2 | SchemeAndStackFoundations §5.4 | main | yes | text read |
| 0.2 | SchemeAndStackFoundations §5.14 | addition of this package | yes | unit under additions/, read in full |
| 0.3 | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 0.3 | ComplexManifolds §7.5 | main | yes | heading and subject confirmed |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 1.1 | SchemeAndStackFoundations §5.5 | main | yes | heading and subject confirmed |
| 1.1 | VirtualFundamentalClass §1.5 | main | yes | heading and subject confirmed |
| 1.1 | VirtualFundamentalClass §5.3 | main | yes | heading and subject confirmed |
| 2.1 | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 2.1 | ComplexManifolds §7.5 | main | yes | heading and subject confirmed |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 2.4 | SchemeAndStackFoundations §1.22 | main | yes | text read |
| 2.4 | SchemeAndStackFoundations §1.15 | main | yes | heading and subject confirmed |
| 2.4 | SchemeAndStackFoundations §2.11 | main | yes | heading and subject confirmed |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | main | yes | heading and subject confirmed |
| 2.4 | ComplexManifolds §7.5 | main | yes | heading and subject confirmed |
| 2.5 | ComplexManifolds §§7.1–7.5 | main | yes | heading and subject confirmed |
| 2.5 | ComplexKahlerGeometry §1.3 | main | yes | heading and subject confirmed |
| 2.5 | ComplexKahlerGeometry §2.5 | main | yes | heading and subject confirmed |
| 2.5 | ComplexComparisonPartII §C-1.1 | main | yes | heading and subject confirmed |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | text read |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | addition of this package | yes | unit under additions/, read in full |
| 3.1 | SchemeAndStackFoundations §1.15 | main | yes | heading and subject confirmed |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | main | yes | text read |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | main | yes | text read |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | addition of this package | yes | unit under additions/, read in full |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1 | open head (new roadmap) | yes | heading and subject confirmed |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.2 | open head (new roadmap) | yes | heading and subject confirmed |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.4 | open head (new roadmap) | yes | heading and subject confirmed |
| 4.1 | QuasicoherentSheavesOnPrestacks §2.1 | open head (new roadmap) | yes | heading and subject confirmed |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | main | yes | heading and subject confirmed |
| 4.1 | DGAInfinity §1.2 | main | yes | heading and subject confirmed |
| 4.1 | DGAInfinity §1.3 | main | yes | heading and subject confirmed |
| 4.1 | DGAInfinity §5.5 | main | yes | heading and subject confirmed |
| 4.1 | DerivedModuleAlgebra Layer 4 | main | yes | heading and subject confirmed |
| 4.2 | QuiverRepresentations §0.1 | main | yes | heading and subject confirmed |
| 4.2 | QuiverRepresentations §1.1 | main | yes | heading and subject confirmed |
| 4.2 | SchemeAndStackFoundations §1.17 | main | yes | heading and subject confirmed |
| 4.2 | SchemeAndStackFoundations §1.21 | main | yes | heading and subject confirmed |
| 4.2 | SchemeAndStackFoundations §1.33 | addition of this package | yes | unit under additions/, read in full |
| 4.2 | ZigzagPreprojective §6.1 | main | yes | heading and subject confirmed |
| 4.3 | SchemeAndStackFoundations §1.17 | main | yes | heading and subject confirmed |
| 4.3 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 4.4 | SchemeAndStackFoundations §1.19 | main | yes | heading and subject confirmed |
| 4.4 | SchemeAndStackFoundations §2.18 | main | yes | heading and subject confirmed |
| 4.4 | SchemeKTheoryOperations §1.3 | main | yes | heading and subject confirmed |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | main | yes | text read |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3 | main | yes | heading and subject confirmed |
| 4.4 | ComplexComparisonPartII §C3.2c | main | yes | heading and subject confirmed |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | open head (new roadmap) | yes | heading and subject confirmed |
| 4.5 | EtaleHomotopyTypes §5.2 | main | yes | text read |
| 4.5 | EtaleHomotopyTypes §5.4 | addition of this package | yes | unit under additions/, read in full |
| 4.5 | AlgebraicTopology Layers 2 and 6 | main | yes | heading and subject confirmed |
| 4.5 | Orbifolds §4.3 | main | yes | heading and subject confirmed |
| 4.5 | Orbifolds §4.9 | main | yes | heading and subject confirmed |
| 4.5 | CharacteristicClasses C1.1b | main | yes | heading and subject confirmed |
| 4.5 | CharacteristicClasses C3.2 | main | no | R01: C3.2 defines c_i of bundles; the universal classes on BU(r) and their stabilisation are C3.4 |
| 4.5 | CharacteristicClasses C5.2 | main | yes | text read: Borel's theorem gives the cohomology of BU(n) with real coefficients (the first Check); the Chern classes and the integral ring are C3.4 (R01) |
| 4.5 | TopologicalKTheory T2 | main | no | R01: T2.1 compares maps to BU × ℤ with K(X) for compact Hausdorff X only; the carrier is T1.6 (T1.6d) |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | text read |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | addition of this package | yes | unit under additions/, read in full |
| 5.1 | SchemeAndStackFoundations §2.6 | main | yes | text read |
| 5.1 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 5.1 | MinimalModelProgramDictionary §7.3 | open head (new roadmap) | yes | text read |
| 5.2 | BridgelandStability §7.1 | main | yes | heading and subject confirmed |
| 5.2 | BridgelandStability §7.2 | main | yes | heading and subject confirmed |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | main | yes | heading and subject confirmed |
| 5.2 | SchemeAndStackFoundations §5.8 | main | yes | heading and subject confirmed |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2 | main | yes | heading and subject confirmed |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | main | yes | heading and subject confirmed |
| 5.3 | SchemeAndStackFoundations §5.8 | main | yes | heading and subject confirmed |
| 5.3 | SchemeAndStackFoundations §5.10 | main | yes | heading and subject confirmed |
| 5.3 | K3Surfaces §0.1 | main | yes | text read |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | main | yes | heading and subject confirmed |
| 5.4 | BridgelandStability §2.2 | main | yes | heading and subject confirmed |
| 5.4 | BridgelandStability §3.1 | main | yes | heading and subject confirmed |
| 5.4 | BridgelandStability §0.1 | main | yes | heading and subject confirmed |
| 5.4 | BridgelandStability §1.2 | main | yes | heading and subject confirmed |
| 5.4 | SchemeAndStackFoundations §1.33 | addition of this package | yes | unit under additions/, read in full |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | main | yes | heading and subject confirmed |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | main | yes | heading and subject confirmed |
| 6.1 | ReductiveGroups §7.1 | main | yes | heading and subject confirmed |
| 6.1 | GroupSchemesOverABase §3.5 | main | yes | heading and subject confirmed |
| 6.2 | ComplexComparisonPartII §C3.2c | main | yes | heading and subject confirmed |
| 6.2 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 6.4 | GrothendieckEulerForms §5.4 | main | yes | heading and subject confirmed |
| 6.4 | GrothendieckEulerForms §7.2 | main | yes | heading and subject confirmed |
| 6.4 | ComplexComparisonPartII §C3.2c | main | yes | heading and subject confirmed |
| 7.1 | QuiverRepresentations §4.1 | main | yes | heading and subject confirmed |
| 7.1 | GrothendieckEulerForms §5.8 | main | yes | heading and subject confirmed |
| 7.1 | AlgebraicTopology Layer 6 | main | yes | heading and subject confirmed |
| 7.1 | SchemeAndStackFoundations §1.33 | addition of this package | yes | unit under additions/, read in full |
| 7.2 | SchemeAndStackFoundations §1.21 | main | yes | heading and subject confirmed |
| 7.2 | SchemeAndStackFoundations §1.22 | main | yes | text read |
| 7.2 | SchemeAndStackFoundations §1.22a | main | yes | text read |
| 7.2 | SchemeAndStackFoundations §2.6 | main | yes | text read |
| 7.2 | SchemeAndStackFoundations §2.18 | main | yes | heading and subject confirmed |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | open head (new roadmap) | yes | text read |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | main | yes | heading and subject confirmed |
| 7.2 | StablePeriodicCurved §2.4 | main | yes | heading and subject confirmed |
| 7.2 | StablePeriodicCurved Layer 7 | main | yes | heading and subject confirmed |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | text read |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | main | yes | text read |
| 8.2 | SchemeAndStackFoundations §1.33 | addition of this package | yes | unit under additions/, read in full |
| 9.1 | AffineLieAlgebras §A6.1 | main | yes | text read |
| 9.2 | CharacteristicClasses C3.2 | main | no | R01: C3.2 defines c_i of bundles; the universal classes on BU(r) and their stabilisation are C3.4 |
| 10.1 | DGAInfinity §2.3 | main | yes | heading and subject confirmed |
| 10.1 | DGAInfinity §3.4 | main | yes | heading and subject confirmed |
| 10.1 | DGAInfinity §9.2 | main | yes | heading and subject confirmed |
| 10.2 | JetSchemesAndArcSpaces §4.1 | main | yes | heading and subject confirmed |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | main | yes | heading and subject confirmed |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | main | yes | heading and subject confirmed |
| 10.4 | MotivesAndAlgebraicCycles §1.7 | main | yes | heading and subject confirmed |
| 10.4 | MotivesAndAlgebraicCycles §2.3 | main | yes | heading and subject confirmed |
| 10.4 | ScatteringDiagrams §0.3 | main | yes | heading and subject confirmed |
| 10.4 | ScatteringDiagrams §4.3 | main | yes | heading and subject confirmed |
| 10.4 | BridgelandStability §0.1 | main | yes | heading and subject confirmed |
| 10.4 | BridgelandStability §3.1 | main | yes | heading and subject confirmed |
| 11.1 | SchemeAndStackFoundations §2.18 | main | yes | heading and subject confirmed |
| 11.1 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 11.1 | EnhancedDerivedSheaves E1.3 | main | yes | heading and subject confirmed |
| 11.1 | EnhancedDerivedSheaves E1.8 | main | yes | heading and subject confirmed |
| 11.2 | SchemeAndStackFoundations §1.21 | main | yes | heading and subject confirmed |
| 11.2 | SchemeAndStackFoundations §3.4 | main | yes | heading and subject confirmed |
| 11.2 | SchemeAndStackFoundations §4.14 | main | yes | heading and subject confirmed |
| 11.2 | SchemeAndStackFoundations §5.10 | main | yes | heading and subject confirmed |
| 11.3 | TopologicalKTheory T2 | main | no | R01: T2.1 compares maps to BU × ℤ with K(X) for compact Hausdorff X only; the carrier is T1.6 (T1.6d) |
| 11.3 | CharacteristicClasses C3.2 | main | no | R01: C3.2 defines c_i of bundles; the universal classes on BU(r) and their stabilisation are C3.4 |
| 11.3 | CharacteristicClasses C6.2 | main | yes | text read |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | main | yes | text read |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | addition of this package | yes | unit under additions/, read in full |
| 11.3 | AlgebraicTopology §4.5 | main | yes | text read |
| 11.3 | AlgebraicTopology Layer 6 | main | yes | heading and subject confirmed |
| 1.6 | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | main | yes | addition unit MixedHodgeModulesAndIrregularHodgeTheory 1.6; §0.1 (derived category of module sheaves on a small ringed site, with D^b and the standard t-structure), §0.3, §0.4 and E1.4 read: they give the sheaf-level categories and functors the unit builds on, on any small ringed site, so on the site of opens of an analytic space |
| 1.6 | ComplexComparisonPartII §C-1.1 | main | yes | addition unit MixedHodgeModulesAndIrregularHodgeTheory 1.6; text read: `ComplexAnalyticSpace`, `complexSchemeAnalytification`, and the statement that a separated scheme has Hausdorff analytification |
| 1.7 | ComplexComparisonPartII §§C-1.1, C-1.2 | main | yes | addition unit MixedHodgeModulesAndIrregularHodgeTheory 1.7; text read: §C-1.1 gives the local product-with-a-polydisc form of the analytification of a smooth morphism, over singular or nonreduced bases too; §C-1.2 `completedAnalyticStalkComparison` gives the isomorphism on completions and flatness |
| 5.4 | Orbifolds §4.3 | main | yes | addition unit EtaleHomotopyTypes 5.4; text read: §4.3 proves realisation descent for the Čech nerve from local sections, a subordinate locally finite partition of unity and the barycentric contraction, on the fat realization; it states it for a numerable surjective submersion, and the unit carries the argument over to singular analytic spaces itself (C01) |
| 5.4 | Orbifolds §4.9 | main | yes | addition unit EtaleHomotopyTypes 5.4; text read: the lemma on proper simplicial spaces (levelwise weak equivalences, latching inclusions closed cofibrations in compactly generated spaces), the fat–thin comparison and the diagonal of a bisimplicial set against its iterated realization are all stated there, for general simplicial spaces; the compactly generated category of AlgebraicTopology §4.8 it works in imposes no weak Hausdorff condition, so the non-separated U of the third Check is covered |
| 5.4 | CharacteristicClasses C1.2b | main | yes | addition unit EtaleHomotopyTypes 5.4; text read: the counit from the realization of Sing X to X is a weak equivalence, for every space X |
| 5.4 | ComplexComparisonPartII §C-1.1 | main | yes | addition unit EtaleHomotopyTypes 5.4; text read: `complexSchemeAnalytification` on schemes locally of finite type, its fibre-product and Hausdorff comparisons, and the local product form of the analytification of a smooth morphism |
| 5.4 | GeneralizedCohomology §G2.1 | main | yes | addition unit EtaleHomotopyTypes 5.4; text read: weak equivalences of simplicial sets are the maps whose realization is a weak homotopy equivalence |

The dependency check: `depcheck: 38 roadmaps, 147 edges, 0 problem(s)` (no UPWARD, no CYCLE).
CountingBundlesAndHallAlgebrasOfCurves, later in the merge order, is named only under "Related
roadmaps" as not used, and is on main. No supplier is on the list of roadmaps never to be cited.

## The pass, statement by statement

Values recomputed on each side; "ok" means the two sides agree.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `sSections` (Lean def) against 2.1 affine form | A = K[x], I = (x²); A = K[ε]/(ε²), I = 0; A = K × K, I = 0; I = ⊤ | K ⊕ K·x³ ⊂ K[x]/(x⁴) (b = c = 0 from d = (b + 2cx)dx mod x²); K (since ε·dε = 0, b·dε = 0 forces b = 0); all of A (Ω = 0); 0 | equals ker(A/I² → Ω/IΩ) by d(I²) ⊆ IΩ; no binder lost (type mentions K, A, I only) | none |
| `sSections_map_eq_span_idempotents` | the four above; char p, A = K[x], I = 0; K = ℝ, A = ℂ; A not smooth (cusp, node) | images K, K, A, 0 = spans of idempotents; char p: x^p in the image, span is K (hypothesis CharZero needed); ℝ: image ℂ, span ℝ (IsAlgClosed needed); non-smooth A: df ∈ IΩ_A gives d(f restricted to Z) = 0 in Ω_(A/P) for each minimal prime P ⊇ I, so f is in K on Z (char 0, K closed); conversely e² − e ∈ I² and (2e − 1)² = 1 + 4(e² − e) give de ∈ IΩ | true as typed, at the README's generality (finitely generated A) | none |
| Module docstring: what the pins lack | grep of the pinned libraries for Chern or Segre operations on Chow groups, perverse sheaves, vanishing cycles, scissor rings, Néron–Severi groups, algebraic stacks | Chow groups, degree, flat pullback, normal cone present; the others absent; `FormalVertexAxioms` has no parity | claims hold at the pins | none |
| 0.1 χ, χ^na, CF^stk | ℙ¹, 𝔸¹, 𝔾_m; B𝔾_m; [pt/μ₂] | 2, 1, 0; χ^na = 1, m_φ undefined (χ(𝔾_m) = 0); m_φ = 1/2 against CF^na = 1 | ok; definition is JOY06 (12)–(13) | none |
| 0.2 Eu | smooth point; node; cusp; P ∉ V | 1; 1 + 1 = 2; s(Spec K[t]/(t²), 𝔸¹) = 2[pt], Eu = 2; 0 | ok | none |
| 0.3 Crit, Milnor fibre | x³ (char ≠ 3, char 3); x^p; x^k | K[x]/(x²), 𝔸¹; 𝔸¹ with f not locally constant; k points | ok | none |
| 1.1 ν | smooth of dim n; fat point; node; B𝔾_m; product of two fat points | (−1)ⁿ; cone K[x, t]/(x²) has multiplicity 2 over a point, c = 2[0], ν = 2 = (−1)(1 − 3); c = −[L₁] − [L₂], ν(0) = −2; (−1)¹·1 = −1; 4 | ok | none |
| 2.1 S_X | fat point; smooth; 𝔸¹ in char p; ℝ ⊂ ℂ | K ⊕ K·x³, S⁰ = K·x³; K_X; x^p ∈ S_X, S⁰ = 0; all of ℂ | ok; the README's restriction of the splitting to characteristic 0 is right, the source's statement is not (Source issues) | none |
| 2.2 charts | f = 1; x³/3; (x, y)² | 1 ∉ S⁰; chart; ideal needs (n − 2) + 3 = n + 1 generators against n partials | ok | none |
| 2.4 K_(X,s), J_Φ, κ | stabilisation by z²; B𝔾_m; fat point | J_Φ(ξ⊗ξ) = (ξ∧dz)^⊗2 with q = dz⊗dz; pullback formula 𝔤^⊗2 = κ's (Λ¹𝔤)^⊗2; T_0X = T_0𝔸¹ | ok | none |
| 2.5 L-charts | y = x² in ℂ²; Ψ(x, y) = (2x, y/2); x³/3 − x | graph of d(x³/3); (u, u²/8) = graph of d(u³/24), (2x)³/24 = x³/3; f(±1) = ∓2/3, (x − 1)²(x + 2)/3 = x³/3 − x + 2/3 | ok | none |
| 3.1 twist | double cover of ℂ^× | H⁻¹ of the twist is H⁰(L_Q) = 0 against ℚ | ok | none |
| 3.2 PV, τ | f = 0; Σz_i²; x³; stalk Euler characteristic | ψ = 0, pφ₀ = id, τ = (−1)^(dim U); stalk H̃^(n−1)(S^(n−1)) = ℚ, M = (−1)ⁿ, τ = 1; rank 2, eigenvalues the primitive cube roots; (−1)^(dim U − 1)(χ(MF) − 1) = (−1)^(dim U)(1 − χ(MF)), = 2 for x³ | ok, consistent with 1.1 | none |
| 3.3, 3.4 DT perverse sheaf | point with chart (pt, ℂ, z²); smooth X; B𝔾_m | z ↦ −z changes both PV ≅ ℚ and the section of P_Φ by −1; ℚ_X[dim X] ⊗ Q, T = (−1)^(dim X) (compatible with τ = id for z² by Thom–Sebastiani); orientation t^*K^(1/2) ⊗ Λ^top T^*_(T/X) squares to K_T | ok | none |
| 4.1 | T = k; T = k[x] | hearts ⊔BGL_n; k[x] perfect, not pseudo-perfect | ok | none |
| 4.2 Euler form, stability, good moduli | 1 → 2 with d = (0,1), e = (1,0); d = (1,1), ζ_j = x_j + i; GL₂ in char 2 | −χ_Q(e, d) = 1 = dim Ext¹(S₁, S₂); rel. dim of p = χ_Q(d, e) from dim 𝔐_(d,e) − dim 𝔐_(d+e); Ξ(e) ≤ Ξ(d) ⇔ θ(e) ≤ 0; semistable ⇔ x₂ ≥ x₁; χ_Q(e₁, e₂) = −1 ≠ 0; line xy + αx² + βy² needs β = 1, α = 1 and α = β = 0 | ok | none |
| 4.3 | (m, n, d) = (1, 0, 1), (0, 1, 2), m = 0 with d ≤ n, m = 1 | empty, empty, Gr of dim d(n − d) = nd − d², 𝔸^d; nonemptiness criterion checked in all four regimes | ok | none |
| 4.4 rigidification | zero object; O ⊕ O[1]; "nonzero fibres are open and closed" | Aut(0) = 1; Ext⁻¹ ⊇ Hom(O, O); a gluable family over a DVR with zero generic fibre has π-torsion End(E) ≠ 0 unless E = 0, and then Ext⁻¹(E₀, E₀) ↠ ker(π on End E) ≠ 0, so E₀ = 0 | ok | none |
| 4.5 H^BM of stacks | BG connected; B𝔾_m; pt → B𝔾_m; [𝔸¹/𝔾_m] trivial action | H^BM_n = H^(−n − 2 dim G); nonzero for n = −2, −4, …; class of degree −2 ↦ [pt], lower classes land in even degrees < 2M of ℂ^M ∖ 0, which vanish; pℋ^(2j+1) = ℚ_(𝔸¹)[1] | ok | none |
| 5.1 Gieseker | O_C ⊕ O_p; O_X ⊕ O_X on ℙ¹ ⊔ pt; normal X | degree-0 τ larger than degree-1 τ; destabilised by O_pt ⊕ 0; p_F = (n!/Hⁿ)·χ(F(m))/r | ok, agrees with MinimalModelProgramDictionary §7.3 | none |
| 5.2 tilt slopes | ω = αH, B = bH expanded; O(nH) | both sides (ch₂H − b·ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b·ch₀H³)), which forces b² − w = b²/2 − α²/6; μ_(ω,B) = (μ_H − b)/α; (n²/2 − w)/(n − b) | ok | none |
| 5.3 Mukai pairing | O_S, k(x) | −2 = −χ(O, O); −1 = −χ(O, k(x)); 0 = −(1 − 2 + 1) | ok | none |
| 5.4 | skyscrapers on K3; curve with Z = −deg + i·rank | S × B𝔾_m (O_Δ is a universal family); torsion has phase 1, so rank-one semistable = line bundle | ok | none |
| 6.1 Π^vi, K(St) | [GL₂]; BGL₂; U × B𝔾_m^k; χ^na | 𝕃(𝕃 − 1)²(𝕃 + 1); μ₂(T∖Δ) = 1, μ₁(Δ) = 1, μ₁(T∖Δ) = −1 give ½[BT] and [BGL₂] − ½[BT]; μ_n(T)·class; 1 against 0 on [pt] = [𝔾_m × B𝔾_m] | ok | none |
| 6.2, 6.3 | Vect; quiver 1 → 2; ε̄^(2) | δ₁ * δ₁ = [BB] = (1 + 𝕃)δ₂; δ_(S₂) * δ_(S₁) = [𝔸¹/𝔾_m²] ≠ δ_(S₁) * δ_(S₂); ½(1 − 𝕃)δ₂ with a simple pole; Π^vi_1[BB] = [BB] − [BT], so Π^vi_1 fixes [BGL₂] − ½[BB] | ok | none |
| 6.4 | Jacobi identity; stable = semistable; points | a(b − c) + b(c − a) + c(a − b) = 0; −χ(M, −ν_M) = χ(M, ν_M); −χ(X) | ok | none |
| 7.1 | one vertex; regrading; W = 0 | 1·1 ∈ H^(−2)(BGL₂) = 0; k = k₁ + k₂ + χ(γ₂, γ₁) − χ(γ₁, γ₂), = +1 for 1 → 2; H^(n − χ(γ,γ)); shift [−⟨d″, d′⟩] is DM20's 𝕃^(⟨d″,d′⟩/2) | ok | none |
| 7.2 | Gr(d, d + e); d = e = 1; x³/3 − x | RΓ(O) = ℂ; weight t₁t₂⁻¹ = (𝔤/𝔟)^∨, RΓ(ℙ¹, O(−2)) = ℂ[−1]; zero fibre {0, ±√3} regular, W(x) + W(y) has nodes at (1, −1), (−1, 1) on its zero fibre | ok | none |
| 8.1 roots | A₂ form on ℕ²; (m, n) = −2mn; zero form | (m, m) ∈ {2, 2, 2, ≥ 6}, e₁ + e₂ fails 0 > 0, Σ = {e₁, e₂}; difference 2 − 2s + 4Σm_im_j ≥ 2(s − 1)²; Σ = {1} | ok; definition is DHSMB (3.1) | none |
| 8.2 | Jordan quiver with W = 0, x³/3 − x, x³/3; three-vertex quiver | ℚ_(𝔸¹)[1]; ℚ₁ ⊕ ℚ₋₁; rank 2 at 0; (e_i, e_j) = −2, −2, −6, −1, −3, −3, e₃ − e₁ − e₂ in the kernel, cl(e₃) = f₁ + f₂ fails 8 > 4 + 4 | ok | none |
| 9.1 | commutative algebra with a degree-2 derivation; k[x] with D(xⁿ) = x^(n+1) | covariance holds; z⁰ coefficient 0 against x³ | ok: covariance is independent of the other three axioms | none |
| 9.2 | vect; X = pt, BGL₁ × BGL₁ | point class in degree 2n²; ε = (−1)^χ(α,β) satisfies the symmetry sign because χ(α, α) + χ(α, α) is even; Ext^∨ ⊕ σ^*Ext = (L₁ ⊗ L₂^∨)^⊕2, c₁ = 2(h₁ − h₂) (BLM24's Θ) | ok | none |
| 10.1 | free algebra; k⟨x, y⟩/(x yⁿ x) | Ext^(≥2) = 0; Tor₂ = I/(𝔫I + I𝔫) of infinite dimension | ok | none |
| 10.2 | x²; x^k; smooth point | [μ₂], χ = 1 after subtracting 1; [μ_k]; 1 and 0 | ok | none |
| 10.4 | quantum torus; xy; one and two spherical objects | ê_γê_(−γ) = 1; n-th coefficient (n − 1)(𝕃 − 1)𝕃ⁿ·𝕃^(−2n), Σ(n − 1)uⁿ = u²/(1 − u)² → 1, MF₀ = 1 − 𝕃; 𝕃^(n²/2)/[GL(n)]; 𝕃/(𝕃 − 1)² = (𝕃^(1/2)/(𝕃 − 1))² | ok | none |
| 11.1 | O_C(D); O_C ⊕ O_p; (O_C, 0) | cokernel O_D, χ = deg D + 1 − g; not pure; cokernel of dimension 1 | ok | none |
| 11.2 | O_C; O_C^⊕2; lines in ℙ² | I_C; (f²) = Ann²; χ(O_L(k)) = k + 1 | ok | none |
| 11.3 | τ₀(1); τ₀(D) on ideal sheaves; 𝔸¹ | degree 4 − 6 < 0; (−1)¹(−D·β) = D·β; H^BM_2(𝔸¹) = ℚ | ok | none |
| addition: Segre classes (SchemeAndStackFoundations 5.14) | vector bundle; double point; node | ℙ(C ⊕ 1) = `projectiveBundle (E ⊕ O)` in the supplier's convention Proj Sym E^∨ of §5.4, i-th term s_(i−e)(E ⊕ O) with rank e + 1; 2[pt]; 2[pt] ≠ [P] | ok | none |
| addition: good moduli spaces (SchemeAndStackFoundations 1.33) | [𝔸¹/𝔾_m]; [ℙ¹/𝔾_m]; B(ℤ/p), Bμ_p over 𝔽_p | good; relation not transitive (0 and ∞ both in the closure of the open orbit); not good, good | ok; Alper's Definition 4.1 and Theorem 4.16 (x) as cited | none |
| addition: analytic constructible complexes (MixedHodgeModules… 1.6) | skyscrapers at 1 − 1/n on Δ; Rj_* for Δ minus {0} ∪ {1/n} | locally finite, constructible; H¹ at 0 infinite-dimensional | ok | none |
| addition: flat pullback (MixedHodgeModules… 1.7) | z ↦ z²; 𝔸¹ → pt; open immersion with d = 1 | f_*f^* = 2; [𝔸¹]; 0, so d is part of the datum; flatness of f^an by completion and faithful flatness | ok | none |
| addition: Betti descent (EtaleHomotopyTypes 5.4) | node × 𝔸¹; doubled origin as U; doubled origin as V | contractible; extra degeneracy; excluded | ok; generalises that roadmap's §5.3a (smooth quasi-projective), which it names | none |

## Headline theorems and `Suggested.lean`

The README's four headlines (lines 20–31): the Behrend function of the fat point and the node; the
splitting of S_X; the twisted monodromy of quadratic forms; the agreement of the tilt slopes. The
second is stated (`sSections_map_eq_span_idempotents`, with the one definition `sSections`); the
other three are named in the module docstring with the missing carriers, and the claims about the
pins hold (table above). Nothing is padding: the theorem is not one library lemma (it needs generic
smoothness in characteristic 0 and lifting of idempotents), and the definition has a real body on
native carriers. The elaborated types of both declarations were compared with the README: every
hypothesis (`IsAlgClosed`, `CharZero`, `Algebra.FiniteType`) is in the theorem's own signature.

## Verified sound

- Declarations read: 2 of 2. README targets read: 39 of 39 (every line of the README), and the 5
  units the package adds to suppliers, each read in full with its Checks recomputed.
- Checks: 189 Check bullets read; every one that computes a value was recomputed (values above); none
  found false, and none found that also holds for the evident wrong variant where one is named.
- Citations of other roadmaps: 143 `*Needs:*` items, all found (133 on main or at an open head of a
  new roadmap, 10 to units of this package's additions); 36 compared with the text of the section
  (26 on main or at an open head, 10 additions), 102 confirmed by heading and subject, 5 not
  stating what is used (R01). The 8 citations of other roadmaps made by the added units (3 in the
  two units for MixedHodgeModulesAndIrregularHodgeTheory, 5 in the unit for EtaleHomotopyTypes) were
  all compared with the text.
- Placement of the additions: SchemeAndStackFoundations ends Layer 1 at 1.32 and Layer 5 at 5.13;
  MixedHodgeModulesAndIrregularHodgeTheory ends Layer 1 at 1.5; EtaleHomotopyTypes Layer 5 has 5.1,
  5.2, 5.3a, 5.3b. The open pull request that revises SchemeAndStackFoundations together with
  QuasicoherentSheavesOnPrestacks adds neither 1.33 nor 5.14.
  Sources cited by the additions carry locators that this README or the supplier already gives
  (Alper's Example 12.9 and Fulton §4.1 are in the supplier's README).
- Library names: the 13 Tau Ceti and 6 Mathlib declarations named in the README and the docstring
  resolve at the pins; those whose statement the text relies on were opened (`TauCeti.PathAlgebra.cyclicDerivative`,
  `isFlasque_tilde_of_injective` for an injective module over a Noetherian ring,
  `isFinitePresentation_higherDirectImage_of_isProper` for a locally Noetherian target,
  `Ideal.Quotient.factorₐ`, `Ideal.pow_le_self`, among them).
- Ownership: good moduli spaces, Segre classes of cones, the Behrend function, d-critical loci and
  analytic constructible complexes are defined in no roadmap on main and in none of the open
  roadmaps searched; AlgebraicModuliForArithmeticGeometry only uses Alper's notion in a proof.
- Locators verified against the texts: 26, in 11 sources (JOY15 Theorem 2.1 and the conventions;
  JOY21 Definitions 4.1 and 4.7; JOY06 Definitions 2.4, 4.1, 4.3, 4.8, 5.1, 5.5, Propositions 4.6,
  4.7, Theorem 4.9; DL01 p. 6; BLM24 Definition 4.1; DHSMB §3.1.1; DM20 Definition 3.1 and (48);
  BMT14 (7) and Definition 3.2.3; KS08 Proposition 7; ALP13 Definition 4.1, Remark 4.2, Theorem
  4.16 (x), Theorem 6.6; PTK3 §8.2.1). Each supports the claim made at it.
- Policy: no `lemma`, no `set_option`, no pull-request number or process narrative, no machine
  path in the README, the Lean file or the additions; the change touches only the package folder.

## Not verifiable

- The remaining locators (about 250) were not opened; in particular BUS19, BBBJ15, AHLH23, LIE06,
  TV07, LW15, MR24, NES25, MSY25, HAI24, GS26, GRO19, DAV24, FT24, REI05, PAD23, PT24C3, BRI12,
  JOY07A–C, BEH09, BM14, KS11, DHSM and VER76 were not opened at all.
- No Lean was elaborated in this pass; the Lean statements were read against the pinned sources and
  the recorded elaborated types.
- For 102 supplier citations only the heading and its subject were confirmed (table above).

## Questions for the author

- 2.5 says that the Darboux coordinates of BUS19 Definition 1.14 carry the opposite sign to the form
  of its Definition 1.15. I did not open BUS19; is the sign of ω_L = −dλ_L the one under which
  BUS19 §2 (a)–(c) puts M on the graph of df, as the fifth Check assumes?
- 8.2 paraphrases DHSMB's Assumptions 1–5 and 7 in one sentence each. I did not set them beside
  DHSMB §§4.1–4.3 and §5.2; is "a separated scheme with components of finite type" for the good
  moduli space the hypothesis as DHSMB states it?

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), in its extension to K-schemes, printed pp. 8–9: the source says the sheaf splits as constants plus S⁰ for schemes over any algebraically closed field of characteristic not 2; it should be characteristic 0, since on the affine line in characteristic p the p-th power of the coordinate is a non-constant section while S⁰ vanishes; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, printed p. 68: the source says a graded vertex algebra satisfies the identity, creation and weak commutativity axioms only; it should also require translation covariance of the state-field map, which those three do not imply; affects nothing.
- **Misprint** in BMT14 at Definition 3.2.3, printed p. 12: the source says the tilt slope of a subobject is compared with the twisted slope μ of the quotient; it should be the tilt slope ν of the quotient; affects nothing.
- **Misprint** in KS08 at Proposition 7, §3.3: the source says the quadratic summand is half of the second composition applied to a pair; it should be half of the pairing of the first composition of the element with the element; affects nothing.

## Copyright, licences and scope

Wording: at each of the 26 locators the README's sentence was set beside the source's; seven of
them are prose definitions (the stack pushforward of 0.1 against JOY06 Definition 5.1; the sheaf
bullet of 2.1 and the docstring of `sSections` against JOY15 Theorem 2.1; the Data and Axioms
bullets of 9.1 against JOY21 Definition 4.1; the rigidification bullet of 4.4 against JOY21
Definition 4.7; the monodromic ring of 10.2 against DL01 p. 6; the Roots bullet of 8.1 against
DHSMB §3.1.1; the direct sum and scalar bullet of 4.4 against BLM24 Definition 4.1). No sentence is
reproduced or followed clause by clause; the longest shared runs are formulas and a five-word
phrase of a hypothesis that can be written one way.

Arrangement: KS08 has the largest share, 40 of 358 source citations, all but one in Layer 10. Its
contents (stability data in graded Lie algebras; ind-constructible categories; motivic functions and
motivic Milnor fibre; orientation data; the motivic invariant; quivers and cluster transformations)
map onto no run of layers: the roadmap's twelve layers are organised by object, and KS08's first and
last parts are not layers at all. Inside Layer 10 the order 10.1 → 10.2 → 10.3 → 10.4 is forced by
the `*Needs:*` lines (10.4 needs the potential of 10.1, the Milnor fibre of 10.2 and the
orientation data of 10.3), and 10.2 is built on DL01, not on KS08's section.

Reuse: no table, figure or list of examples is taken over; the Lean declarations match no public
formalisation I know of.

Source independence: 26 passages compared with 11 sources, none shared; largest share KS08, 40 of 358 locators; contents compared with KS08: independent.

Research link: The layers define the objects in which Joyce–Song (2008) state generalised DT invariants, Kontsevich–Soibelman (2008) the motivic invariant, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, Joyce (2021) vertex algebras; README summary and these sources as read.

## For the human reviewers

- **Scope/licence.** JOY21, on which 9.2 rests, is an arXiv manuscript that BLM24 (footnote 17, p. 42) describes as unpublished and declared an incomplete draft by its author; BLM24 Theorem 4.3 (published) restates the construction used.
- **Scope.** DHSM, DHSMB (Layer 8) and GRO19 (class D in 4.5) are cited in the reference list as arXiv preprints only; I did not check whether they have since appeared in journals.
- **Not tested.** The journal data given for GS26 and PTK3 (volumes dated 2026) were not checked against the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "eb2fc85920dd386afe4c42aecc12762feef18373", "job": "RT-DonaldsonThomasTheoryDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
