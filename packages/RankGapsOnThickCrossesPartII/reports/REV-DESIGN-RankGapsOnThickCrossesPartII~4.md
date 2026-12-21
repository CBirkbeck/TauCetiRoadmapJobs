<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41007#issuecomment-7911540951 -->
Review (codex) of 728100b

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 source works, with no copied expression found; largest share OAI26lib, all 39 target Locator blocks, with StacksDualizing additionally supplying the three tags in §0.11. Contents comparison is independent: §§8.4–8.5 feed §9.3, §§11.1–11.2 feed §§12.1–12.4, and §§13.2,14.1–14.3 feed §§15.8–15.10 through explicit needs. OAI26TCD's printed contents and the formal modules' dependency organization were both read.

**Research link:** OpenAI (2026), OAI26lib MasterGap and boundedExponent, carries the formal rank-gap/exponent interfaces. OAI26TCD §1.3, Theorem 5.1 and Corollary 7.2 connect the related rank-test method to divisor classes and Tate. This rests on the source texts and the README's comparison, without identifying their different formulations.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers publication, provenance and fit for the unrefereed OpenAI formal collection carrying these interfaces. The field is algebraic geometry and finite-dimensional linear algebra. The preprint connects the method to Tate; the general two-lattice input uses ordinary local cohomology and meets the pinned scheme/cohomology APIs.

1. **F01** (P2) A scale of at least three does not force the distinguished shift to differ from its inverse.

   The opening sentence of the new Check gives an implementer a false universal test of the convention. In “Position 0 keeps u_0” in §11.1 of `packages/RankGapsOnThickCrossesPartII/design/README.md`, line 1050, it says “ν_0 = u_0 differs from u_0^{−1} once q ≥ 3.” Take q = 4, k = 𝔽₂, C = k[ε]/(ε²), 𝔞 = (ε), F the projection onto constants, one twist with μ = 1, one symbol of weight 1 with ζ = ε, and a singleton index. These satisfy §10.1: 𝔞⁴ = 0, F(𝔞) = 0, and 0 < 1 < 4. The shift λ₀ is nonzero, but λ₀² = 0 on the whole unknown space, since two shifts multiply the same tensor factor by ε². Consequently u₀² = 1 in characteristic two, and ν₀ = u₀ = u₀⁻¹ despite q ≥ 3. Concretely, let w be the all-ones tensor at bag {ζ} and zero elsewhere, and let v be ε⊗1⊗1⊗1⊗1 at the empty bag and zero elsewhere. Then ν₀w = u₀⁻¹w = w+v.

   Replace just that opening sentence with “ν_0 = u_0 need not equal u_0^{−1}; the following q = 3 example distinguishes them.” Keep the example that follows: over 𝔽₃ it gives w + v versus w + 2v with v ≠ 0, exactly as claimed. The definition in README line 1030 and the repaired plan statement and test at lines 1046 and 1082 already distinguish position zero correctly. OAI26lib, `FrobeniusGraphDetection/Twist.lean`, `undo`, line 52, makes the same distinction and makes no universal inequality assertion.

**Summary.** Changes are needed for one false assertion in the new sign Check: a prime power q ≥ 3 does not force the distinguished shift to differ from its inverse. Both previous findings and the previous small correction are repaired; the new q = 3 example itself is correct. There are no small corrections or format notes.

## Verified sound

Reviewed design head 728100b4c: 39 numbered targets in nine layers and 97 plan tests. The previous findings were checked first, followed by every changed passage, all 15 seeded source targets, all five overview headlines, and the remaining passages for which the preceding review lacked computed evidence. Untouched material was carried forward only where the previous review recorded actual values; the inherited computations are identified below. All supplier citations were resolved again. No maintainer notes or supplier additions were supplied.

The README, plan and three-entry source manifest were left unchanged. This is a Part II extension: the Part I constructions are imported by section, and the present layers build jets, detection and exponent bounds. No second copy on main, upward dependency, cycle, good-prime restriction, algorithm proposed as a deliverable, copied passage, machine path, sorry'd data or set_option was found. R01 concerns an ancillary Check, not a counterexample to a headline theorem. The plan pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008.

The preceding remarks are repaired as follows; the quotations are from the revised design.

| earlier remark | repaired passage | assessment and calculation |
|---|---|---|
| F01, inverse at position zero | Plan §11.1, line 1082: “for i ≠ 0, while ν_0 = u_0”; README §11.1, line 1030: “ν_0 = u_0 and ν_i = u_i^{q−1} for i ≠ 0” | Repaired. For q = 3, ν₀w = w+v, whereas u₀⁻¹w = w+2v. Also ν₀τ = ∏_{i≠0}u_i in §12.1, since u₀u₀^{q−1} = 1. R01 is a separate overclaim in the newly added commentary. |
| F02, a pole called a section | README §9.3, lines 723–728: “The section x ≠ 0 has expansion x, of vertical order 0 and horizontal order 1”; “Injectivity in (iii) comes from W-detection.” | Repaired. On D₂ with m=0,w=1, x has tip 0 and the fitting bound is 2≤1, false. On D₁, yw has expansion t−t² and tip 0 even though 0+1≤1. Both are actual sections; fitting alone is no longer claimed to make their tips injective. |
| F02, same pattern in recovery | README §13.2, lines 1423–1428: “That needs a tip 0 to force a vertical jet”; “Truncation itself stays multiplicative at every margin ≥ 0” | Repaired. Fitting gives horizontal order ≥w−m_i≥n and vertical order ≥1; for n=w=1,m=2, t⁻¹ has tip π₁(t)=0 but vertical order −1. Nonnegative shifted horizontal orders make truncation multiplicative. |
| C01, width witness outside the meromorphic space | README §9.3, lines 716–721: “The axis a_W, a section of H, has expansion α_W”; “2(b + 1 + K + C) ≥ 4 > 1.” | Repaired. The expansion is (1−t,t) on the two sides, its tip is (1,0), and its W-projection is 0. This witness lies in M(E)∩inside(0). K≥1 and C≥0 give the displayed strict failure of the width bound. |

The repaired patterns were searched through both files: every other ν-convention excludes position zero where necessary; the pair-reading cancellation uses u₀⁻¹u₀=1; section expansions retain vertical nonnegativity; the recovery route uses the merged-margin fitting bound rather than a failure of multiplicativity. The plan's new q=3 test has no universal q≥3 inequality, so R01 requires only the README sentence.

The following adversarial computations include all seeded targets, headlines and changed mathematical passages. They distinguish conventions and hypotheses; they are not claims of proof by finite testing. In the field toy, C=k, 𝔞=0, q=2, F=id, one twist 1, no symbols and a singleton index; the vacuum has H=H⁺=V=k, while charged slots have H=H⁺=k and V=0. “Inherited” identifies an unchanged, computed row from the preceding review, rather than a new execution.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11, two-lattice sequence | ℙ¹, S={∞}, E=O and O(−2∞) | O: kernel dimension 1, cokernel 0, matching (h⁰,h¹)=(1,0); O(−2∞): kernel 0, cokernel k·u of dimension 1, matching (0,1) | agrees | none |
| 0.11, local support hypothesis | double line; doubled affine plane; nonaffine complement | Double line: (h⁰,h¹)=(1,0), matching lattice kernel/cokernel. Doubled plane: H² contains x⁻¹y⁻¹≠0; no principal ideal of k[[x,y]] has radical (x,y). ℙ¹ with S empty and O(−2): h¹=1 versus the putative 0 when affineness is omitted | hypotheses exclude the counterexamples | none |
| 0.13, evaluation and factorization | Elliptic curve, L=O(P), evaluation of L^t | t=1: h⁰=1, section vanishes at P, evaluation not onto. t=2: h⁰=2, evaluation onto, kernel O(−2P); its twists by L² and L³ have h¹=1 and 0 respectively | generation and kernel-regularity thresholds differ; uniform shift is needed | none |
| 8.5, principal law | Smooth conic, n=1, O; zero bundle | M(O)∩𝒱=k has dimension 1 and principal-parts quotient has dimension 0, matching (h⁰,h¹)=(1,0); zero bundle gives (0,0) | agrees | none |
| 9.3, fitting estimate | n=2,m=1,w=3 | A discarded shifted monomial has original horizontal order ≥2 and vertical order ≥2−(2−1)=1 | kernel lies in 𝒱 | none |
| 9.3, repaired section controls | D₂,L_H,m=0,w=1; D₁,L_{H²},m=0,w=1 | x: vertical 0, horizontal 1, tip 0; fitting 2≤1 false. yw: t−t², tip 0, fitting 1≤1 true | distinguishes fitting from detection | none |
| 9.3, width control | D₁,L_H,m=b=0,w=1 | α_W=(1−t,t); tip=(1,0)≠0; ℓ_W tip=0; required width at least 4>1 | valid meromorphic counterexample outside the width bound | none |
| 9.3 and 13.2, fitting and multiplicativity | n=w=1,m=2; shifted nonnegative jets | t⁻¹: π₁(t²t⁻¹)=0, vertical order −1. With fitting, kernel vertical order ≥1. For shifted terms of horizontal orders a,b≥0, a+b≥w whenever either a≥w or b≥w | repaired comparison uses precisely the needed hypothesis | none |
| 9.5, scalar growth | h=1,d=4, twist increment g=w≥0 | Stated two-side allowance 2hdg=8w; a one-side count would give 4w. At w=0 both increments are 0 | both sets of marks are counted | none |
| 10.2, pair and graph spans | C=𝔽₂[ε]/ε², F constant projection, q=2; H⁺₀=C, other H⁺=k, V=0 | Graph span k·1 has dimension 1 and codimension 1; replacing F by id gives dimension 2 and codimension 0. Full pair span is generated by 1,ε, dimension 2 | placement of F is substantive; id is inadmissible since id(ε)≠0 | none |
| 10.3, Recovery | Empty σ; then singleton σ,v=0,H=V=0 | Empty σ: 0 words, exactly 1 indexed family. Singleton: all pair/graph tests give 0, but the demanded conclusion for x_i=1 is 1∈0 | empty recovery automatic; general recovery not vacuous | none |
| 11.1, changed sign witness | q=3, C=𝔽₃[ε]/ε³, w supported at the one-symbol bag | v=λ₀w≠0, λ₀v=0; ν₀w=w+v; u₀⁻¹w=w+2v; u₀³w=w | example and repaired plan agree | none |
| 11.1, new universal assertion | q=4, C=𝔽₂[ε]/ε², same nonempty symbol/index data | λ₀≠0 but λ₀²=0 globally; u₀²=1; ν₀=u₀=u₀⁻¹, and both send w to w+v | refutes “differs … once q≥3” | R01 |
| 11.2, test identity | Field toy, vacuum and charged slots; empty index | Six cross, two pair and one full relation, each dimension 1: raw=1+9=10. Vacuum: padding=2, answers=1, rank=11, so 11+1=10+2. Charged: padding=1, answers=1, rank=10, so 10+1=10+1. Empty index: all four values 0 | correct sign and zero case | none |
| 12.1, compatible adapted bases | k², P=ke₁,Q=ke₂; F₁=ke₂ and F₁=k(e₁+e₂) | First filtration: intersection and (P∩Q)+F₁ both equal ke₂, dimension 1; basis e₁,e₂ works. Diagonal filtration: intersection dimension 2 versus right side dimension 1 | compatibility excludes three incompatible lines | none |
| 12.1, charged bound and twist | Field toy; arbitrary q with τ=u₀^{q−1}∏_{i≠0}u_i | padding=1=answers 1+tail 0; ν₀τ=∏_{i≠0}u_i; for i≠0, ν_iτ=u₀⁻¹∏_{l≠0,i}u_l | inequality and repaired convention agree | none |
| 12.2, vacuum bound | Field toy, σ singleton; inadmissible σ empty | answers 1+tail 0+#σ³ 1=padding 2. With σ empty but H=V=k, vacuum spanning would require a 1-dimensional space to be spanned by 0 vectors | extra term and nonempty vacuum basis matter | none |
| 12.4, detection law | Field toy, ρ=1 | charged score 10+1³=vacuum score 11 | equality with correct normalization | none |
| 11.2–12.4, nontrivial tail (inherited) | C=𝔽₂[ε]/ε², q=2, one symbol ε, ι singleton; vacuum H=H⁺=V=k, charged H=H⁺=k,V=0 | Vacuum (raw,padding,answers,rank)=(133,26,14,145), so 145+14=159=133+26. Charged (127,24,13,138), so 138+13=151=127+24. Tail=11: 24=13+11 and 26=14+11+1; gap 138+1≤145 | prior computed values concern unchanged formulas | none |
| 13.1, board stage coefficients | q=2,A=1,w=2, one local band; d=2 marks on each side | k[e,t]/(e²,t²) has basis 1,e,t,et, dimension 4; (e) has dimension 2 and square 0; F(1)=1,F(e)=F(t)=0. Four marks give dimensions 16 and 8 | inflation/thinning kills the ideal and preserves 1 | none |
| 14.3, score-gap scale window | q=2,m=0,n=6 | 6⁴⁰<2¹⁰⁴<6⁴¹, 6³≤2¹⁰⁴ and 6³⁷≥1 | admissible power-of-q window | none |
| 15.1, push bases | Perfect 𝔽₂ and 𝔽₃; identity; nonflat quotient k[ε]/ε²→k | Frobenius ranks 4 and 9; identity rank 1 with basis 1. Quotient has εM=0 although ε times a free basis vector is nonzero | perfect-field examples and flatness requirement agree | none |
| 15.2, imperfect coefficients and frames | k=𝔽₂(s), e=1,2; h=l=2 | Absolute Frobenius ranks 2·4=8 and 4·16=64, rather than 4 and 16. Among d·h·l=4d coefficient positions, the a+b<h condition forces 3d coefficients to vanish and leaves d unconstrained | coefficient degree and triangular vanishing agree | none |
| 15.3, bounded exponent | Level N=1 and c=0 | g=c=1, no bad weights; x=1 works for κ≥1; K=82+52·0=82 | includes neutral and zero-degree case | none |
| 15.7, read-out | h=w=1, a term ωt⁻¹, digit shift b′=1 | π₁(t⁻¹)=0 but π₁(t·t⁻¹)=1; the admitted shift reads the Y coefficient. W term is 1; error order l−h≥1 when l≥2 | full shifted alphabet detects what a lone unshifted truncation loses | none |
| 15.10, all five size conditions | n=6,d=m=3,w=6,c=0,R=6⁴⁰,K=82 | R²=6⁸⁰≤6⁸²; cost/R²=6⁻¹⁵≤1; frame size 9·6⁴⁰+18≤6⁵⁰; read-out 9·6⁴⁰≤6⁵⁰; catalogue 1≤6⁸² | simultaneous bounds hold; choices have the required order | none |

Additional unchanged computed evidence retained from round 3 covers §0.12 (length 4=2·2, versus length 5 not divisible by 3); §8.1 (band dimension 2·3=6, zero at n=0 or w=0, and π₁(t⁻¹)π₁(t)=0≠1=π₁(1)); §8.2 (R=2 digit (1,1) has carry 1, t⁻¹ maps to xt⁻¹ of horizontal order 0, dimensions 8=8); §§8.3–8.4 (coefficient Frobenius over 𝔽₄ gives λ²≠λ, and a meromorphic pole 1/y is not vertical); §9.4 (correct matching 4·2=8 and 4·0=0, reverse impossible); §10.5 (normalized dimensions 2/2=1 and 4/2=2); §12.3 (price thresholds 2,1 and raw+tail 138≤144); §§13.2–14.2 (rigidity twists 6,9,12 and detection twists 3,6; balanced charge 2−1−1=0); §§15.4–15.5 (identity digits; positive entries 1/4 and 2/8, versus 0 for the wrong constant margin, with empty matching 4·0=0); §15.6 (cost 6⁻¹⁵ and ℓ_W²=ℓ_W); §§15.8–15.9 (14 strict weights ±1,…,±7 versus 16 including endpoints ±8, corrected reading eG+(1−e)1=1). Their target formulas are unchanged. The seeded targets among these were additionally read and checked above.

Source verification used the manifest's legal cached texts. No author-marked unverified locator remains, and no new source fetch was necessary. OAI26lib below means commit 25d68c0, with module paths beneath `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/`; a declaration locator, rather than a printed page, is appropriate to these Lean files. The source's specifications and the cited proof steps were distinguished: a class declaring a law was not treated as its proof. The broader statements of §§0.11, 9.3 and 15.1 have their own routes, rather than silently dropping source hypotheses.

| sampled target | source opened at its locator | support and hypotheses verified |
|---|---|---|
| 0.11 Two-lattice sequence | StacksDualizing, Lemmas 9.1 (0A6R), 9.7 (0AM0), 10.3 (0956); OAI26lib `LaurentJets/Principal.lean`, PartsSystem/PrincipalLaw, lines 40–68 | 0A6R gives the extended Čech description; 0AM0 the flat closed-fibre comparison; 0956 the noetherian local-cohomology identification. Principal.lean gives the thickened-curve interface only, as the README explicitly says. The affine complement, finite support and regular f_s reduce the local terms to Ê_s[1/f_s]/Ê_s in degree one. |
| 0.13 Factoring through free modules | `CoherentSheaves/BoundEval.lean`, regular_eval, lines 53–69; `BoundFactor.lean`, regular_factor_eval/bound_factor, lines 26–57 | Proper polarised scheme, locally free inputs, uniform generation/kernel-regularity and a sufficiently large shift are retained. The kernel-vanishing step is not inferred just from global generation. |
| 9.3 Adequacy, detection, slot and graph defects | `ThickenedCross/Adequate.lean`, Adequate; `Detect.lean`, detect_of_separated; `SlotPP.lean`, range_secTip/injective_secTip/slot_defect, lines 50–70; `GraphPP.lean`, graph_defect, lines 46–60 | Source states the algebraically closed form. The README's separably closed extension uses rational marks and the stated local-completion/principal-law route. Width, readiness, fitting, split/interpolation and graph weight hypotheses remain separate. The repaired section witnesses meet their stated domains. |
| 9.5 Scalar spaces and rows | `BoundedGerbeExponent/Veil.lean`, veil/horiz_prod/horiz_growth, lines 51–121; `Row.lean`, word_horiz/word_correction, lines 68–94 | Horizontal multiplication, the 2hdg dimension allowance, sum of row weights, and correction by a zero-weight row agree. |
| 10.2 Pair and graph spans | `FrobeniusGraphDetection/Spec.lean`, pair/pairSpan/pairRel, lines 84–92; act/graph/graphSpan, lines 97–110 | The pair products are untwisted; the graph applies F exactly at position zero. Full, H⁺ and V subspaces occur in the specified places. |
| 10.3 Recovery | `FrobeniusGraphDetection/Spec.lean`, Recovery, lines 133–146 | One common scalar and the signed symbol sum are required, not separate scalars at each position. The off-position tensor, pair and graph tests and their universal quantifiers match. |
| 11.2 Test | `FrobeniusGraphDetection/Realize.lean`, realize, lines 127–144; `System.lean`, generated_rel/read_plug/systemTest, lines 99–155 | Finite-dimensional C produces one finite test for all finite indices and slot families. The equality is rank+answers=raw+padding. |
| 12.1 Adapted bases and charged bound | `FrobeniusGraphDetection/Adapt.lean`, Rich/constraints/rich_pair, lines 179 and 225–230; `Charged.lean`, charged_bound, lines 146–153; `Twist.lean`, undo | Finite antitone filtration with endpoints, compatibility of both subspaces, and the charged vanishing condition are retained. The common twist uses u₀⁻¹ and u_i elsewhere. |
| 12.2 Vacuum bound | `FrobeniusGraphDetection/VacCode.lean`, keep/hidden/count and bound_of_invisible, lines 72–122; `VacBase.lean`, Hidden.zero, lines 199–216 | The omitted coefficient space contributes #σ^(q+1) with the plus sign on the answers+tail side. Nonempty σ is obtained from the positive-density vacuum; propagation uses the recovery and spanning clauses. |
| 12.4 Detection law | `FrobeniusGraphDetection/Spec.lean`, Better/UniformGap/DetectionLaw, lines 193–210; `Law.lean`, uniform_gap, lines 22–27 | One test is selected before the slots; both indices and normalization, domination, and positive ρ are retained. The gap is ρ^(q+1). |
| 13.1 Symbols and board stage | `ThickenedCross/Symbols.lean`, zeroLine/Symbols/stage, lines 45–69; `StageJ.lean`, stageJ, lines 19–35 | Weighted representatives, the filtration by powers of the x^A ideal, inflation followed by thinning, and finite twists give the declared stage. Ideal nilpotence and F-killing are separate checks. |
| 15.1 Bases and push law | `BoundedGerbeExponent/PushLaw.lean`, IsBase/PushLaw, lines 28–44; `PushLawProof.lean`, lines 29–39 | Source explicitly has a noetherian target. README's broader result supplies the finite-flat stalk-basis argument through (EB) and finite flat local freeness. Rank r·#I and the equivalence on regular sections agree; finite alone would be insufficient. |
| 15.2 Frames and compressed carriers | `JetCompression/Frame.lean`, Letters/Frame/Transition, lines 23–56; `Spec.lean`, Hits/Compressed, lines 43–58 | Both line generators and cross thickness are retained. Source's p^(2e) rank is the perfect-field case; the README explicitly counts [k:k^(p^e)] in the broader finite-p-degree case. The compressed-family quantifier is infinitely many e, with the finite catalogue bound. |
| 15.7 Read-out | `BoundedGerbeExponent/Letters.lean`, transMatrix/horizontal/deep/transpose_frame, lines 50,87,144,174 | Row-vector transpose and the shifted Y-letter coefficients agree. The W contribution is the identity; discarded error has order l−h≥w under w+h≤l. |
| 15.10 Choice of scale | `BoundedGerbeExponent/UniformBound.lean`, room, lines 35–58, boundedExponent, lines 62–70 | K=82+52c, eventual thresholds and all five simultaneous inequalities match. There is one n before choosing the level or compressed family. |

The principal-law headline was also compared with `LaurentJets/Principal.lean` (PrincipalLaw), the score-gap headline with `UniformRankGap/Master.lean` (RoundGap/MasterGap, lines 94–119) and `Gap.lean` (master_gap), and bounded exponent with `BoundedGerbeExponent/Exponent.lean` (Synthesis.BoundedExponent, lines 28–34). The latter source's additional g|D_m=1 is supplied here by RankGapsOnThickCrosses §2.8(i); it is not an omitted hypothesis. OAI26TCD Theorem 5.1 (printed p.25) and Corollary 7.2 (printed p.38) were read as comparisons, not cited as identical statements.

The pinned declarations below were opened, with their hypotheses, for duplication and statability. In particular, ordinary sheaf cohomology does not itself impose quasi-coherence, PiTensorProduct does not impose finite dimension, and a strictly henselian local ring has separably closed residue field, not necessarily algebraically closed residue field.

| declaration opened | file and line | content checked |
|---|---|---|
| Polynomial.expand | `Mathlib/Algebra/Polynomial/Expand.lean:42` | Substitutes X^p and fixes coefficients; it is not coefficient Frobenius. |
| PowerSeries.expand / order_expand | `Mathlib/RingTheory/PowerSeries/Expand.lean:33`, line 118 | Positive-power substitution and the order formula. |
| TauCeti.Polynomial.expandBasis | `TauCeti/RingTheory/Polynomial/ExpandBasis.lean:90` | Monomial basis for one-variable power expansion, imported by §0.12. |
| PiTensorProduct / Basis.piTensorProduct | `Mathlib/LinearAlgebra/PiTensorProduct/Basic.lean:102`; `Mathlib/LinearAlgebra/PiTensorProduct/Basis.lean:36` | Tensor product on modules and tensor basis for finite index; no slot structure is built into the carrier. |
| Submodule.finrank_sup_add_finrank_inf_eq | `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:53` | Dimension formula for finite-dimensional subspaces. |
| LinearMap.finrank_range_add_finrank_ker | `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173` | Finite source dimension, rank plus nullity. |
| Finset.all_card_le_biUnion_card_iff_exists_injective | `Mathlib/Combinatorics/Hall/Basic.lean:116` | Finite-set Hall criterion, not a new target here. |
| Module.free_of_flat_of_isLocalRing | `Mathlib/RingTheory/LocalRing/Module.lean:300` | Finite flat module over a local ring is free, as used in the push route. |
| TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology | `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73` | Ordinary Zariski sheaf cohomology; quasi-coherence is not built into this definition. |
| AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine | `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252` | Affine scheme and quasi-coherent module imply positive-degree vanishing. |
| AlgebraicGeometry.Scheme.Modules.cohomologyWithSupportδ and exactness | `TauCeti/AlgebraicGeometry/Cohomology/Support.lean:243`, lines 290–297 | Support/localization maps exist; these are not the completed-lattice comparison maps of §0.11. |
| AdicCompletion ring/algebra instances | `Mathlib/RingTheory/AdicCompletion/Algebra.lean:96`, line 102 | Native completed rings and scalar structure, without the global two-lattice maps. |
| TauCeti.IsStrictlyHenselianLocalRing | `TauCeti/RingTheory/Henselian/Strict.lean:99` | Henselian local ring with separably closed residue field; algebraic closure is not part of its definition. |
| AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension | `TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95` | Relative rank p^n under smooth relative dimension n; flat/finite/finite-presentation instances at lines 72–87. |
| AlgebraicGeometry.Scheme.Hom.relativeFrobenius_fst | `TauCeti/AlgebraicGeometry/Frobenius/Relative.lean:89` | Composition with the projection gives absolute Frobenius; the coefficient-field factor must still be counted. |

Also opened `TauCeti.exists_basis_weight_of_antitone` in `TauCeti/LinearAlgebra/Basis/Filtration.lean`, line 36. It adapts a basis to one filtration, not to the two subspaces subject to the compatibility condition in §12.1. Thus it does not duplicate that target. `PowerSeries` in `Mathlib/RingTheory/PowerSeries/Basic.lean`, line 56, and `LaurentSeries` in `Mathlib/RingTheory/LaurentSeries.lean`, line 100, supply the native series carriers; the finite-band and marked-jet comparisons are additional mathematics. Object searches covered monomial expansion bases, completions/local cohomology, simultaneous adapted bases, graph/pair spans, detector scores and push/frame constructions, in the pins and through the roadmap search at main and the available open heads. No duplicate owned target was established.

Supplier resolution used `TauCetiRoadmap/SchemeAndStackFoundations/README.md` on main; `packages/RankTestsAndBlockApproximation/design/README.md` in the board; `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md` at #7654, head 6c0fe81; and `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md` at #6991. Part I's numbered design is absent from the present working-tree package and the supplied package index, but is available as `packages/RankGapsOnThickCrosses/design/README.md` on the local review branch at head fce30fbc6. That newer snapshot, rather than the previous review's 54d2d7b13, was opened throughout. Its changes separate arbitrary flags from panels and retain all panel hypotheses used here. “Board fce30fbc6” in the table identifies this actual inspected snapshot; no newer remote head is asserted.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses §0.3 | board fce30fbc6, line 233 | yes | geometric-point Godement cochains. |
| Conventions | RankGapsOnThickCrosses §1.2 | board fce30fbc6, line 679 | yes | panels, rational marked points and thick curves. |
| Conventions | RankGapsOnThickCrosses §1.3 | board fce30fbc6, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| Conventions | RankGapsOnThickCrosses §1.4 | board fce30fbc6, line 812 | yes | Frobenius tilts under smoothness and perfectness. |
| Conventions | RankGapsOnThickCrosses §2.2 | board fce30fbc6, line 913 | yes | twisted lines from local generators. |
| Conventions | RankGapsOnThickCrosses §2.5 | board fce30fbc6, line 1005 | yes | direct images and rank multiplication. |
| Conventions | RankGapsOnThickCrosses §6.3 | board fce30fbc6, line 1749 | yes | vacuum shadows and full evaluation-goodness. |
| 0.11 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 0.11 | SchemeAndStackFoundations §2.7 | main, line 4989 | yes | supports, localization, excision and local-cohomology comparison. |
| 0.11 Check | RankGapsOnThickCrosses §0.6 | board fce30fbc6, line 411 | yes | divisor sequences. |
| 0.12 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative and absolute Frobenius, with rank and composition. |
| 0.13 | RankGapsOnThickCrosses §0.4 | board fce30fbc6, line 299 | yes | uniform regularity, generation and tensor rule. |
| 8.1 | RankGapsOnThickCrosses §1.1 | board fce30fbc6, line 649 | yes | flag sections and axes. |
| 8.3 | RankGapsOnThickCrosses §1.2 | board fce30fbc6, line 679 | yes | panels, rational marked points and thick curves. |
| 8.3 | RankGapsOnThickCrosses §1.3 | board fce30fbc6, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 8.3 | RankGapsOnThickCrosses §2.1 | board fce30fbc6, line 877 | yes | cochain rings and pull-back. |
| 8.3 Check | RankGapsOnThickCrosses §1.4 | board fce30fbc6, line 812 | yes | Frobenius tilts under smoothness and perfectness. |
| 8.4 | RankGapsOnThickCrosses §2.3 | board fce30fbc6, line 940 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 8.5 | RankGapsOnThickCrosses §1.2 | board fce30fbc6, line 679 | yes | panels, rational marked points and thick curves. |
| 8.5 | RankGapsOnThickCrosses §2.3 | board fce30fbc6, line 940 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 8.5 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 9.1 | RankGapsOnThickCrosses §2.9 | board fce30fbc6, line 1241 | yes | warps, balanced weights and batches. |
| 9.1 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 9.3 | RankGapsOnThickCrosses §2.3 | board fce30fbc6, line 940 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 9.3 | RankGapsOnThickCrosses §2.6 | board fce30fbc6, line 1038 | yes | bounds and readiness. |
| 9.3 | RankGapsOnThickCrosses §6.3 | board fce30fbc6, line 1749 | yes | vacuum shadows and full evaluation-goodness. |
| 9.3 | RankGapsOnThickCrosses §7.1 | board fce30fbc6, line 1847 | yes | charged data and normalized ahead conditions. |
| 9.3 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 9.5 | RankGapsOnThickCrosses §0.6 | board fce30fbc6, line 411 | yes | divisor sequences. |
| 9.5 | RankGapsOnThickCrosses §6.4 | board fce30fbc6, line 1807 | yes | correction over an infinite field. |
| 9.5 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 10.1 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 11.2 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 12.4 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 13.1 | RankGapsOnThickCrosses §1.3 | board fce30fbc6, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 13.2 | RankGapsOnThickCrosses §0.6 | board fce30fbc6, line 411 | yes | divisor sequences. |
| 13.2 | RankGapsOnThickCrosses §1.3 | board fce30fbc6, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 13.2 | RankGapsOnThickCrosses §6.3 | board fce30fbc6, line 1749 | yes | vacuum shadows and full evaluation-goodness. |
| 14.1 | RankGapsOnThickCrosses §2.9 | board fce30fbc6, line 1241 | yes | warps, balanced weights and batches. |
| 14.1 | RankGapsOnThickCrosses §6.3 | board fce30fbc6, line 1749 | yes | vacuum shadows and full evaluation-goodness. |
| 14.1 | RankGapsOnThickCrosses §7.1 | board fce30fbc6, line 1847 | yes | charged data and normalized ahead conditions. |
| 14.2 | RankGapsOnThickCrosses §0.8 | board fce30fbc6, line 476 | yes | Frobenius line bundles, cartesian thickenings and fibre formula. |
| 14.2 | RankGapsOnThickCrosses §1.3 | board fce30fbc6, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 14.2 | RankGapsOnThickCrosses §2.8 | board fce30fbc6, line 1169 | yes | levels, badness, calmness and transport. |
| 14.2 | RankGapsOnThickCrosses §6.4 | board fce30fbc6, line 1807 | yes | correction over an infinite field. |
| 14.2 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 14.3 | RankGapsOnThickCrosses §0.2 | board fce30fbc6, line 182 | yes | étale stalk/direct-image contract (EB). |
| 14.3 | RankGapsOnThickCrosses §2.8 | board fce30fbc6, line 1169 | yes | levels, badness, calmness and transport. |
| 14.3 | RankGapsOnThickCrosses §2.9 | board fce30fbc6, line 1241 | yes | warps, balanced weights and batches. |
| 14.3 | RankGapsOnThickCrosses §3.1 | board fce30fbc6, line 1330 | yes | uniform bounds and readiness. |
| 14.3 | RankGapsOnThickCrosses §3.3 | board fce30fbc6, line 1404 | yes | motions and uniform compression costs. |
| 14.3 | RankGapsOnThickCrosses §4.1 | board fce30fbc6, line 1484 | yes | regularisation with quantifiers over pushed finite alphabets. |
| 14.3 | RankGapsOnThickCrosses §4.2 | board fce30fbc6, line 1510 | yes | eventual regularisation at n³−c over perfect fields. |
| 14.3 | RankGapsOnThickCrosses §5.2 | board fce30fbc6, line 1621 | yes | barrier for a bad level. |
| 14.3 | RankGapsOnThickCrosses §6.2 | board fce30fbc6, line 1699 | yes | uniform reservoir supply over algebraically closed fields. |
| 14.3 | RankGapsOnThickCrosses §6.3 | board fce30fbc6, line 1749 | yes | vacuum shadows and full evaluation-goodness. |
| 14.3 | RankGapsOnThickCrosses §6.4 | board fce30fbc6, line 1807 | yes | correction over an infinite field. |
| 14.3 | RankGapsOnThickCrosses §7.2 | board fce30fbc6, line 1877 | yes | shift, graph and slot comparisons. |
| 15.1 | RankGapsOnThickCrosses §0.2 | board fce30fbc6, line 182 | yes | étale stalk/direct-image contract (EB). |
| 15.1 | RankGapsOnThickCrosses §2.1 | board fce30fbc6, line 877 | yes | cochain rings and pull-back. |
| 15.1 | RankGapsOnThickCrosses §2.2 | board fce30fbc6, line 913 | yes | twisted lines from local generators. |
| 15.1 | RankGapsOnThickCrosses §2.3 | board fce30fbc6, line 940 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.1 | RankGapsOnThickCrosses §2.5 | board fce30fbc6, line 1005 | yes | direct images and rank multiplication. |
| 15.2 | RankGapsOnThickCrosses §0.8 | board fce30fbc6, line 476 | yes | Frobenius line bundles, cartesian thickenings and fibre formula. |
| 15.2 | RankGapsOnThickCrosses §1.2 | board fce30fbc6, line 679 | yes | panels, rational marked points and thick curves. |
| 15.2 | RankGapsOnThickCrosses §2.3 | board fce30fbc6, line 940 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.2 | RankGapsOnThickCrosses §2.8 | board fce30fbc6, line 1169 | yes | levels, badness, calmness and transport. |
| 15.2 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | tuples and repertoires. |
| 15.2 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | approximation with an error bound. |
| 15.2 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative and absolute Frobenius, with rank and composition. |
| 15.3 | RankGapsOnThickCrosses §2.8 | board fce30fbc6, line 1169 | yes | levels, badness, calmness and transport. |
| 15.3 | RankTestsAndBlockApproximation §4.1 | board design, line 354 | yes | Euc: existence of a Euclidean planar price system. |
| 15.3 | RankTestsAndBlockApproximation §6.2 | board design, line 563 | yes | recipe exclusion over an infinite field with Euc. |
| 15.3 | RankTestsAndBlockApproximation §8.7 | board design, line 849 | yes | detector exclusion for some n beyond any threshold. |
| 15.4 | RankGapsOnThickCrosses §1.3 | board fce30fbc6, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 15.6 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.7 | RankGapsOnThickCrosses §2.3 | board fce30fbc6, line 940 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.7 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.8 | RankTestsAndBlockApproximation §1.7 | board design, line 156 | yes | light tuples. |
| 15.8 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.9 | RankGapsOnThickCrosses §2.8 | board fce30fbc6, line 1169 | yes | levels, badness, calmness and transport. |
| 15.9 | RankTestsAndBlockApproximation §1.7 | board design, line 156 | yes | light tuples. |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | open #7654, line 569 | yes | Part (c) supplies a Euclidean-wire price system over every field. |
| 0.11, natural home | SchemeAndStackFoundations §3.3 | main, line 6861 | yes, as a natural home | Curve degree/Riemann–Roch/cohomology; not asserted to supply the general two-lattice sequence. |
| Scope | PlanarPricesInPositiveCharacteristic §2.2 | open #7654, line 140 | yes | The planar inputs are stated with formal-source locators; consumed through §6.4(c), not replanned here. |
| Scope | ArithmeticTensorPricesPartII §8.1 | open #6991, line 683 | yes | Crossing/planar inputs; the positive-characteristic application is owned by PlanarPricesInPositiveCharacteristic. |

The exact supplier-contract lists repeat these same interfaces. Natural-home pointers in Layer 0 do not claim that a supplier already supplies the new general theorem. No `gap:` or “must provide” contract was found. The changes to §§9.3 and 13.2 introduce no new supplier edges; all their cited sections are included above.

Overlap check: read PlanarPricesInPositiveCharacteristic (#7654), ArithmeticTensorPricesPartII (#6991), and LocalGainOfThetaChains (main and #3027), the roadmaps occurring in the three closest-roadmap lists. Euclidean-wire price existence over every field belongs to PlanarPricesInPositiveCharacteristic §6.4(c); the crossing and characteristic-zero price inputs belong to ArithmeticTensorPricesPartII. RankTestsAndBlockApproximation owns tests/vaults/exclusion, Part I owns boards/levels/push classes, and this Part II owns jets, recovery and the detector/board gap assembly. LocalGainOfThetaChains owns theta-chain local gains, with no shared jet/detector construction found. No overlapping copy, dropped cited id, conflicting revision, or second owner was established.

The dependency check completed with exit 0:

```text
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The section check completed with exit 1 and the following output. Its unresolved board-package references were individually checked above, rather than repaired merely to satisfy the tool.

```text
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:619: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:843: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:892: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1127: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1318: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1553: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1747: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1887: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1927: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1974: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1974: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:2007: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 6c0fe81)
sections: 16 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The overview's five headlines are: two-lattice exactness and vanishing (§0.11), the principal law (§8.5), the abstract detection law (§12.4), the uniform board score gap (§14.3), and bounded exponent (§15.3). The design's Formal statements paragraph additionally schedules the nontrivial algebraic tests in §§0.12,8.2,11.2. It schedules §0.11(b) against ordinary quasi-coherent cohomology; it identifies the two missing completed-lattice comparison maps needed by §0.11(a,c) separately from the missing Godement/twisted-bundle carriers needed by the geometric headlines. The pins have ordinary cohomology and support connecting maps but do not supply those two completed-lattice maps. These claims were checked by reading the native definitions and searching the pins, not by using the Godement limitation to dismiss ordinary cohomology.

There is no Suggested.lean in this design deliverable: zero sorried declarations exist to probe, and no build, import or binder success is claimed. Elaboration: not available (this lane does not elaborate). At the package stage the planned statable headlines remain the acceptance test; no substitute theorem or sorry'd carrier has been supplied here. No own backticked Lean declaration is presented as an existing declaration in an absent Lean file. The section needs and layer dependencies were read in full, including the changed passages; mathematical naming and dependency order are independent of source chapter order.

Downstream use: detection law, 7 clauses: finite-dimensional commutative algebra and prime-power stage → §10.1; slots and normalized scores → RankTestsAndBlockApproximation §8.1; one stage-dependent test → §11.2; vacuum and density → §10.4; charged family → §10.4; domination → §10.5; positive score gap → §§12.1–12.4. The field toy gives 10+1=11. R01 concerns a sign Check, not these quantifiers.

Downstream use: uniform score gap, 6 clauses: algebraically closed prime-characteristic board → RankGapsOnThickCrosses §1.3; test and positive δ before n → §14.3; n⁴⁰≤R≤n⁴¹ and over-k tilt → §14.3 with RankGapsOnThickCrosses §6.2; Frobenius pushes and n²-letter rows → §14.2 and RankGapsOnThickCrosses §§0.8,4.1–4.2; zero-weight correction → §9.5 and RankGapsOnThickCrosses §6.4; bad-weight comparison against vacuum → §§14.1–14.2 and RankGapsOnThickCrosses §§6.3,7.1–7.2.

Downstream use: bounded exponent, 6 clauses: algebraically closed prime-characteristic board → §15.3 and RankGapsOnThickCrosses §1.3; compression degree c → §15.2; levels and positive-rank calm admissible families → §15.2 and RankGapsOnThickCrosses §2.8; bound independent of level and family → §15.3 with RankTestsAndBlockApproximation §8.7(b); a nonzero x with |x|≤κ and no badness → §§15.8–15.9; κ=2^n and existence of n → §§15.3,15.10, RankTestsAndBlockApproximation §§4.1,6.2,8.7 and PlanarPricesInPositiveCharacteristic §6.4(c). The perfect-field rank p^(2e) used here is the specialization of the finite-p-degree formula in §15.2.

For source wording, the 15 seeded targets were compared with the indicated definitions, statements and proof steps, together with five further passages (§§8.1,8.2,8.5,10.1,11.1) and the manuscript-comparison passage in Scope and ownership. No copied prose, data table, figure or exercise list was found. Formula coincidence and standard hypothesis lists were not counted as copying. The dominant formal source has modules rather than a printed table of contents: their declarations, module headings and import/dependency organization were compared with the roadmap. The manuscript's printed contents on p.7 were also read. Its §§2–7 have different scope and order: the roadmap imports uniform geometry from Part I, develops general jets before the slot identities, and organizes the final assembly by its required inputs.

Source independence: 21 passages compared with 3 source works, with no copied expression found; largest share OAI26lib, all 39 target Locator blocks, with StacksDualizing additionally supplying the three tags in §0.11. Contents comparison is independent: §§8.4–8.5 feed §9.3, §§11.1–11.2 feed §§12.1–12.4, and §§13.2,14.1–14.3 feed §§15.8–15.10 through explicit needs. OAI26TCD's printed contents and the formal modules' dependency organization were both read.

Research link: OpenAI (2026), OAI26lib MasterGap and boundedExponent, carries the formal rank-gap/exponent interfaces. OAI26TCD §1.3, Theorem 5.1 and Corollary 7.2 connect the related rank-test method to divisor classes and Tate. This rests on the source texts and the README's comparison, without identifying their different formulations.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers publication, provenance and fit for the unrefereed OpenAI formal collection carrying these interfaces. The field is algebraic geometry and finite-dimensional linear algebra. The preprint connects the method to Tate; the general two-lattice input uses ordinary local cohomology and meets the pinned scheme/cohomology APIs.

## Not verifiable

- Lean elaboration, #check binder inspection and executable one-tactic probes: not available (this lane does not elaborate). No Suggested.lean exists at this design stage.
- The external formal library was read at the named revision but not rebuilt. This review verifies its cited statements and relevant proof steps, not an independent compilation of that repository.
- Part I was resolved against the available local review-branch head fce30fbc6. A later remote head was not supplied by the open-roadmap or package indices; no statement about such a head is made.
- Numbered specifications for the named future consumers TwistedBundlesAndHermitianPencilsPartIV and PartV were not available in the provided materials. The downstream check tests the interfaces promised here without claiming agreement with an unread consumer.
- The brief does not identify a personal author of this design. The formal source identifies OpenAI; no personal identity match is inferred.

Automatic checks set aside as false positives: the 16 UNRESOLVED lines reproduced above for RankTestsAndBlockApproximation. Its board design contains every cited section and supplies the required statement, as resolved in the supplier table. The citation-form example “RankGapsOnThickCrosses §k.n” is a convention, not a missing numerical section. No sampled source text remains unreadable.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "728100b4c0a868dc70051ddc1f215cdd88310128", "job": "REV-DESIGN-RankGapsOnThickCrossesPartII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
