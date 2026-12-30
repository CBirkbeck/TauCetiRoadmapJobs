# Review of ContinuousRankLatticesAndFiltrations (pull request #6941 at 3a74aa8)
**Verdict:** needs changes

**Summary.** The sampled mathematics and the 15 Lean headline statements passed the checks below. Changes are needed because the mixed supplier citation in 1.4 does not give unambiguous section dependencies. There are three small corrections and one format note; the previous review’s three citation corrections are repaired. No additional scope or licence decision is requested from the human reviewers.

## R01 (P2) — The normality inputs of 1.4 need explicit supplier section citations

The dependency record must distinguish the projection, normality and trace inputs. In the Needs line of 1.4, `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/README.md`, line 141, the list starts with “VonNeumannAlgebras Layer 2” and continues with bare “V4.Core”, “V4.Normality” and “Layer 5”. A mixed list after one singular opener does not give each later item an unambiguous external section edge; in particular a bare Layer 5 denotes this roadmap’s own layer under the citation convention. The supplier does contain the needed statements: `TauCetiRoadmap/VonNeumannAlgebras/README.md`, lines 585, 1037, 1146 and 1620.

Keep the statements and replace the citation openers by `VonNeumannAlgebras Layer 2`, `VonNeumannAlgebras §V4.Core`, `VonNeumannAlgebras §V4.Normality` and `VonNeumannAlgebras Layer 5`, retaining their explanatory parentheses.

## C01 — The algebra roadmap lacks its core designation

`TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/metadata.toml`, line 1, contains only `topic = "math.RA"`. The content is lattice theory, measure theory and module theory, which fall within the project’s core subjects. Add `core = true` so workers selecting core roadmaps can select it.

## C02 — Two Lean structures no longer support any headline statement

`IsSystemHom` and `IsCongruencePreorder`, in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/Suggested.lean`, lines 303 and 320, occur in no subsequent declaration’s type or body. Their uses disappeared with the quotient targets; none of the 15 remaining headlines depends on either structure. Keep their mathematical definitions in README 9.3 and omit the two unused structures from the acceptance test, adjusting the Conventions’ inventory accordingly.

## C03 — The opening omits the downstream rank formula that motivates this supplier

The Summary at `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/README.md`, line 3, starts with the lattice definition, whereas the Downstream consumers paragraph, line 977, identifies the rank formula in RealisationOfMatrixRankFunctionals. The description’s generated `roadmap-summary` block already names that goal correctly. Begin the README Summary with a sentence such as: “The rank formula in RealisationOfMatrixRankFunctionals uses this roadmap’s finite-mass submodule systems to relate labelled matrices, column spans and lattice words.” Then retain the present explanation of the objects.

## N01 — The two-line example still tests a zero identity

In the Check of 2.2, `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/README.md`, line 203, both sides are 0 because every right-hand term contains x(2) ⊓ y(2). Taking t = {(2,1)} instead would give ℓ₁ on each side and test a nonzero case. This is the previous N01, unchanged.

## Verified sound

Previous review: no blocking findings. C01 is repaired by “SS/L2Filtrations/IntOfRealOfNonpos.lean” at README line 481; C02 by “the codirected half of 1.3(b)” at line 371; C03 by the added “SS/L2Filtrations/MixedMoment.lean” at line 652. The previous N01 still has “Both sides equal 0” at line 203 and remains N01 above.

In the table, T = val(⊤); distinct lines ℓ₁, ℓ₂, ℓ₃ in K² have normalised rank 1/2 unless stated otherwise. Each numbered section was read, including its route and Checks. Rows marked headline also cover the corresponding acceptance-test declarations.

| statement | instances tried | stated side | independently computed side | result / change |
|---|---|---|---|---|
| 1.1; modularity headline | pentagon; one-point lattice; subgroups of ℤ | val(a) = val(c); T = 0; lower-limit axiom fails | modularity forces equal ranks at a < c; along 2ⁿℤ the limit is Σ_(p≠2)2^(−p) > 0 | agree |
| 1.2; metric headline | two lines with unnormalised dimension; swapped pairs | rd(ℓ₁,ℓ₂) = 2; joint bound 0 ≤ 4 | 2 − 0 = 2; joins coincide and meets coincide | agree |
| 1.3; completeness and lattice headlines | D = [0,1/2); empty subset; three lines | sup D = 1/2; sup ∅ = ⊥; directedness necessary | sup val(D) = 1/2; b ∧ ⊥ = ⊥; ℓ₃ ≠ 0 for the nondirected distributive formula | agree |
| 1.4; R01 | M₂(ℂ); zero module; two-point probability | projection ranks 0,1/2,1; total rank 0; half cardinality | trace gives 0,1/2,1; length(0) = 0; μ({1}) = 1/2 | mathematics agrees; clarify supplier edges |
| 2.1 | chains u = (0.8,0.3), w = (0.5,0.9); pentagon | staircase sides 0.5; fails without modularity | max(0.5,0.3) = min(0.8,0.5,0.9); pentagon sides a and c | agree |
| 2.2; N01 | stated t = {(2,2)}; replacement t = {(2,1)} | 0 = 0; replacement ℓ₁ = ℓ₁ | every original summand is 0; replacement summands ℓ₁ and 0 | true but original Check weak |
| 3.1 | Cauchy law; strict-level convention at X = 0; T = 0 | integrability fails; left-continuity fails; singleton | aP(X ≥ a) → 1/π; meet at 0 is ⊤ rather than ⊥; ⊤ = ⊥ | agree |
| 3.2 | one-step at ⊤ and ⊥; shifted constant | const₁, const₀, const_(c+e) | threshold a ≤ 1, a ≤ 0, and a − c ≤ e respectively | agree |
| 3.3 | floor map; negative slope; heavy tail density s⁻⁴ | threshold ceiling; −id excluded; cubic growth can fail | floor(s/δ)δ ≥ a iff s ≥ δ⌈a/δ⌉; negative slope gives lower sets; E[X⁶] = ∞ | agree |
| 3.4 | power map with two coordinates; √ on [0,1] | rank factor 2; rank control necessary | dim(U²) = 2dim U; x_a = a⁻³ gives ∫a√(x_a) da = ∞ | agree |
| 4.1; survival headline | zero G; Dirac at (0,0); stated negative controls | zero measure; closed quadrant mass 1; rectangle −1 | ν = 0; G(0,0) = 1; rectangle 1−1−1+0 = −1; signed example G(3,3) ≈ −0.905 | agree |
| 4.2; joint-measure headline | one-steps at distinct lines | ν = (δ_(1,0)+δ_(0,1))/2 | quadrant masses at (1,1),(1,0),(0,1),(0,0): 0,1/2,1/2,1 | agree |
| 4.3 | same lines; diagonal pair; empty upper set | relative quadrant 1/2; diagonal law; empty mass 0 | μ_x = (δ₀+δ₁)/2; M(x,y)=0, M(x,x)=1/2; empty join has rank 0 | agree |
| 4.4 | x = 1_ℓ, φ(s)=2s, ψ(s)=s; zero dilation | (δ_(0,0)+δ_(2,1))/2; δ₀ | (0,0) and (1,1) map to (0,0),(2,1); all atoms map to 0 | agree |
| 5.1; distance-integral headline | const₂ and const_(−1), T=1 | d² = 9 | ∫(s−t)²dδ_(2,−1) = 9; 2∫₀³(3−r)dr = 9 | agree |
| 5.2 | const₂ and const₀, T=2; two lines | levelwise integral 4 ≤ 4; 1 ≤ 1 | 2·2 = √2·(2√2); relative differences on (0,1] integrate to 1 | agree |
| 5.3; metric headline | const₀,const₁,const₂; identical filtration | triangle 2 ≤ 1+1; distance 0 | Dirac couplings give distances 1,1,2; diagonal integrand vanishes | agree |
| 6.1 | const_(−1/n) → const₀, T=1 | d = 1/n; exceptional level 0 | step values at 0 stay ⊥, limit value ⊤; away from 0 eventually agree | agree |
| 6.2; completeness headline | dyadic floors of uniform X; T=0 | Cauchy limit X; one point | squared error 1/(3·4ⁿ) → 0; all distances 0 at T=0 | agree |
| 6.3 | closed {⊥,⊤}; preceding sequence | constants closed; relation at every level recovered | d→0, but at 0 values ⊥ do not converge to ⊤; left regularisation restores ⊤ | agree |
| 6.4; density headline | uniform X, mesh 1/n; support [−A,A] | squared error 1/(3n²); d² ≤ 2A∫rd | n∫₀^(1/n)u²du = 1/(3n²); abs(s−t)² ≤ 2A abs(s−t) | agree |
| 7.1; convolution headline | distinct lines; uniform X and −X | const₁; const₀ | addition pushes the two atoms to 1; raw join at 0 is ⊥, left regularisation is ⊤ | agree |
| 7.2 | const₁, T=2; centring | m=2; shift by −1 has mean 0 | m(shift_c x)=2+2c; incorrectly shifting by −m gives −2 | agree |
| 8.1 | z=1_(ℓ₃), S=ℓ₁,T=ℓ₂ | supermodular inequality 0+0 ≤ 1/2+0 | intersection ranks are 0,0,1/2,0 | agree |
| 8.2; degree headline | deg=val; negative control deg=−val² | equality 1=1; negative control violates hypothesis | two one-steps give 1/2+1/2=1; negative control gives −1/2 > −1 | agree |
| 8.3; mixed-moment headline | x=1_(ℓ₁),y=1_(ℓ₂); z=x or 1_(ℓ₃) | 1/2+0 ≤ 1/2; 0+0 < 1/2 | convolution const₁; M(z,const₁)=rank(z)=1/2 | agree |
| 9.1 | missing coordinate line; quaternion coefficients | proposed family not closed; commutativity needed | column (1,0) sends K to K×0; j·i=−k differs from i·j=k | agree |
| 9.2 | column (1,2), including characteristic 2; empty product | image rank 1; empty power zero | column becomes (1,0) in characteristic 2 and remains injective; unique empty tuple | agree |
| 9.3; C02 | identity; map to zero; total preorder | images and preimages respected; kernel relation total | identity returns A; zero-system maps return 0, so all image inclusions hold | agree; two unused Lean structures |
| 9.4 | W=ℤ/4; W=ℤ/2×ℤ/4 | least distinguished one-coordinate subgroups 0,2W,W; non-invariant subgroup excluded | ker(2)=2W; automorphism (a,b)↦(a,b+2a) moves ⟨(1,0)⟩ to ⟨(1,2)⟩ | agree |
| 10.1 | relative size identically 0; K[x] with length | complete but not strict; infinite mass | rel(W,0)=0 although W≰0; length(K[x])=∞ | agree |
| 10.2 | A=K(1,1), t=(1,1); three coordinates | char 2: 1=0+1; otherwise 1=1+0; total 3 | image/kernel dimensions (0,1) or (1,0); rank(K³)=3·1 | agree |
| 10.3; finite-mass headline | empty arity; finite-length module; power map | total 0; mass length(W); rank multiplier card ι | W^∅=0; length(W¹)=length(W); rank(U³)=3rank(U) | agree |
| 11.1 | GL(K²), normalised dimension; zero target | line rank preserved; zero target not rank-preserving | gℓ has rank 1/2; source top rank 1 becomes 0 in zero target | agree |
| 11.2 | identity lax morphism; map to zero | identity satisfies all laws; zero map fails positive mass | matrix image inclusions become equality; direct sum fixed; rank(top) changes 1→0 for zero map | agree |
| Loc10 Proposition 2 proof | sequence 1,0,1,0,… in [0,1] | claimed convergence to supremum 1 | supremum 1; no limit; infimum of distances to 1 is still 0 | source error, no roadmap change |

- Source checks: all 15 seeded targets; 2.1 is explicitly a derivation, checked by its two modular-law steps. Four LSABC26 comparisons, Li21 Definition 3.1 and Theorem 3.3, and Loc10 Definition 3 and Lemma 4 were also opened.
- Pinned library evidence: 12 declarations/definitions opened, including Mathlib `Submodule.height_strictMono` and `Module.length_eq_add_of_exact` (RingTheory/Length.lean:154,168), `Measure.ext_of_Ici` (MeasureTheory/Constructions/BorelSpace/Order.lean:625), and the Radon–Nikodym reconstruction/bound (MeasureTheory/Measure/Decomposition/RadonNikodym.lean:58,418); Tau Ceti’s finite-measure carrier and quotient laws (MeasureTheory/Measure/FiniteMeasuredSets.lean:115,286,304,316,322), `RankDegree` (Order/HarderNarasimhan/Basic.lean:88) and `IsSubmodular` (Order/Lattice/Submodular.lean:56).
- Lean: original file elaborates with only 15 `sorry` warnings. A fresh `#check @name` probe covers all 32 named declarations: no lost hypothesis or generality mismatch. All 15 theorems remain open under `rfl`, `simp_all` and `infer_instance`; no immediate library match was found by object search.
- Cross-roadmap audit: the four external prerequisites of 1.4 resolve on main, as below; all other named neighbours are comparisons or consumers. Five closest open-roadmap scopes were read; there is no second copy on main.
- Automatic checks: every supplied check passed, including the targeted build, dependency, section and supplier-gap checks; the independent dependency and section runs also passed. The outside-folder diff is empty, the head is 3a74aa86ae120a648046754eed976de0885e535c, and the worktree remains unchanged.
- Pull-request text: it identifies a new roadmap and the reduction to Layers 1–10 plus the two morphism sections in Layer 11, and records the four added LSABC26 comparisons. The generated summary matches the present headlines and the downstream rank formula.
- Filed text: none found.

Sampled source witnesses, with AAC26 paths relative to SS:

| target | opened locator and statement supported |
|---|---|
| 1.2 | MeasuredSystems/DirectedPartialSups.lean, relative triangle and rank metric; L2Filtrations/AEqTop.lean, joint contraction |
| 2.1 | README’s induction, not attributed to AAC26; modular-law calculation checked above |
| 2.2 | MeasuredSystems/CardDistBoundCondition.lean, `supIdentity_12`, line 109: finite two-chain meet formula |
| 3.2 | L2Filtrations/CompStep.lean, lines 22–28 and 137: constants, steps, finite-range normal form |
| 4.3 | L2Filtrations/MemLpGtMeasure.lean, lines 69,85,92,99,111–120; PowEqMeasure.lean, line 18; StepEqIndicator.lean, line 30 |
| 4.4 | L2Filtrations/MixedMoment.lean, lines 36–39; IsClosedMembership.lean, line 55: pushforwards |
| 5.2 | L2Filtrations/IntOfRealOfNonpos.lean, lines 93 and 113: identity and L¹ bound |
| 5.3 | L2Filtrations/IntOfRealOfNonpos.lean, triangle and separation; StrictMonoGtStep.lean, lines 21–32: metric |
| 6.2 | L2Filtrations/TendstoGtAtTop.lean, regularisation, moments and completeness, lines 57,112,191; StrictMonoGtStep.lean, line 40 |
| 6.3 | L2Filtrations/IsClosedBound.lean, lines 31,43; IsClosedMembership.lean, lines 76–77 |
| 7.1 | L2Filtrations/CompStep.lean, convolution; MixedMoment.lean, line 42; IsClosedMembership.lean, lines 23,34 |
| 7.2 | L2Filtrations/MixedMoment.lean, lines 30,43, with CompStep.lean and AddIdentity.lean for constants, shifts and homogeneity |
| 10.2 | MeasuredSystems/FiniteMassSubmoduleSystemSub.lean, lines 48–52; OverValuationCondition.lean; LatticeSystemsAndDegrees/Length.lean |
| 10.3 | MeasuredSystems/FiniteMassSubmoduleSystemSub.lean, lines 23–33: rank, modularity, strictness, limits and instance |
| 11.2 | FiniteMassSystems/FiniteMassSubmoduleSystemLaxHom.lean, lines 135–143: all six lax-morphism requirements |

Headline coverage: the Summary’s modularity, complete rank metric, complete lattice and directed/codirected distributive laws are the six theorems of Lean Layer 1; survival and joint measures the two of Layer 4; the distance identity, metric, completeness and density the three of Layers 5–6; convolution and the two superadditivity results the three of Layers 7–8; the finite-mass rank-lattice theorem the one of Layer 10. All are stated on their actual carriers, with real-bodied supporting definitions; none is replaced by a stand-in.

Downstream use: the complete L² space with finite-step density, from the Summary and ContinuousRankLatticesAndFiltrationsPartII, 5 clauses: filtration → 3.1; joint law → 4.2; squared-distance formula → 5.1; metric → 5.3; completeness/density → 6.2 and 6.4.

Downstream use: the rank formula in RealisationOfMatrixRankFunctionals §3.1, named in Downstream consumers, 5 clauses: finite-mass system → 10.1; word data (g;k;p) → RealisationOfMatrixRankFunctionals §§1.3 and 2.3; distinguished matrix images → 9.1–9.2; finite real rank → 10.2; rank-difference identity → 10.2 rank–nullity and the consumer’s §3.1 projection argument. A Lean probe composed the actual finite-mass and metric theorems on `distLattice hM.toIsSubmoduleSystem ι`; it elaborated with only the stated ring/module, finite-arity and finite-mass assumptions.

Downstream use: finite-step mixed-moment superadditivity, the third Summary headline and the input to ContinuousRankLatticesAndFiltrationsPartII §7.3, 4 clauses: finite-step x,y and arbitrary L² z → 3.1–3.2; joint laws → 4.2; convolution → 7.1; inequality → 8.3. Part II owns the extension to arbitrary x,y; the LSABC26 comparison does not create an upward prerequisite.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | VonNeumannAlgebras Layer 2 | yes, main | yes | README:585–589, complete projection lattice, Vigier limit and parallelogram law; R01 concerns citation syntax |
| 1.4 | VonNeumannAlgebras V4.Core | yes, main | yes | README:1037–1052, positive normality and faithfulness |
| 1.4 | VonNeumannAlgebras V4.Normality | yes, main | yes | README:1140–1147, ownership of the tracial predicate |
| 1.4 | VonNeumannAlgebras Layer 5 | yes, main | yes | README:1620–1627, faithful normal trace and trace range |

Dependency output: `depcheck: 168 roadmaps, 1163 edges, 0 problem(s)`.

Section output: `sections: 0 finding(s) against 1fe07c739fcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII (#7002), ContinuousRankLatticesAndFiltrationsPartIII (#7443), ContinuousRankLatticesAndFiltrationsPartIV (#7652), LatticeSystemsWithRealScalingAndPlaces (#7030) and EntropyProfilesAndGaussianModels (#7099); the main closest-roadmap list is empty. Base continuous-rank lattices and L² filtrations belong here; Part II owns cone/CAT(0) geometry and unrestricted mixed-moment superadditivity; Part III owns the weaker positive-valuation setting; Part IV owns the stronger extremal characterization among arbitrary left-regularised families and the meet-of-joins formula; LatticeSystems owns shift lattices; EntropyProfiles owns entropy profiles and the distributive associativity extension. The base’s leastness among L² filtrations is a proper special case of Part IV’s larger-family statement. Also read the relevant main scopes of VonNeumannAlgebras, CopulasAndDependenceBounds, MatroidOptimization and CooperativeGames: projections/traces, copula laws, and all-subsets greedy arguments remain with those owners; general bivariate survival functions and the two-chain upper-set degree argument belong here. Tau Ceti owns the measure-algebra carrier and integer rank/degree structure, which are cited.

Source independence: 25 passages compared with 4 sources, including the sampled passages and further definition, route and docstring comparisons; no copied prose or renamed duplicate Lean signature found. Largest share AAC26, 85 of 95 file/declaration/numbered locator occurrences before References. Contents compared with its source-directory arrangement: independent. Layers 1 and 10 draw on MeasuredSystems, while Layers 3–8 split L2Filtrations by mathematical dependencies; 2.1 and the general 4.1 have their own derivations. The order 4.2 → 5.1 → 5.3 → 6.2 and 7.1 → 8.2 is forced by the stated inputs, not by source-file order.

Research link: AAC26’s project 11 uses these lattice, filtration and measured-system foundations in its arithmetic programme; the README names the downstream matrix-rank realisation. The comparison with bivariant Sylvester rank functions is supported by Li21, Definition 3.1 and Theorem 3.3 ([journal metadata](https://arxiv.org/abs/1901.07158)).

Scope: in scope by a maintainers’ decision — decision 1, “Roadmaps whose headline targets and central notions”, covers publication, personal-mathematics and fit for AAC26’s foundations. The field is mathematics, immediately above native lattices, measures and modules. LSABC26 compares these objects. Li21’s venue, J. Lond. Math. Soc. 103 (2021), 222–249, is verified by arXiv metadata; Loc10 is a preprint. No named source author or repository owner matches CBirkbeck.

The [AAC26 repository](https://github.com/AndrewVSutherland/alpoge-anon-claude) attributes the work to Alpöge, an anonymous collaborator and Claude, with Sutherland’s readable edition; [LSABC26](https://github.com/lsernau/abc-lean) belongs to Sernau. Both repository pages identify Apache-2.0 licences. No statement about the anonymous collaborator’s identity is inferred. The added LSABC26 comparisons identify equivalent conventions or a result owned by a later Part; they introduce no independent research target outside the maintained scope decision.

## Not verifiable

- The underlying analytic texts cited by VonNeumannAlgebras were not re-reviewed; its main-branch statements were checked as the supplier contract.
- The complete external formal developments were not rebuilt; source verification here checks the opened declarations and relevant proof steps, not every proof in those repositories.

## Source issues

- **Error** in Loc10 at Proposition 2, proof, printed p. 3: the source says a sequence in [0,1] with supremum 1 necessarily converges to 1; it should be that its distances to 1 have infimum 0, since 1,0,1,0,… need not converge; affects the proof.

## For the human reviewers

- none
