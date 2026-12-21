<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41007#issuecomment-7909644743 -->
Review (codex) of 7677c38

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 source works: the 15 seeded targets, six further passages listed above, and the manuscript-comparison paragraph. No copied prose, source tables, figures or exercise lists found. Largest share: OAI26lib, all 39 target Locator blocks; StacksDualizing additionally supplies three tags in §0.11. Its module organization and dependencies, and OAI26TCD's printed contents on p.7, were compared with the layers: independent mathematical organization. In particular §§8.4–8.5 precede §9.3 through its stated needs, §§11.1–11.2 precede §§12.1–12.4, and §§13.2,14.1–14.3 feed §§15.8–15.10. The manuscript's sections 2–7 have different scopes, and its geometric construction and arithmetic conclusions are outside this roadmap.

**Research link:** OpenAI (2026), OAI26lib MasterGap and boundedExponent, carries the formal rank-gap/exponent interfaces. OAI26TCD §1.3, Theorem 5.1 and Corollary 7.2 connect the related rank-test method to divisor classes and Tate. This rests on the source texts and the README's comparison, without identifying their different formulations.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection's publication, provenance and fit here. Its modules carry the central interfaces; its preprint connects the method to Tate. The field is algebraic geometry and finite-dimensional linear algebra. The general two-lattice input uses ordinary local cohomology and meets the pinned scheme/cohomology APIs.

1. **F01** (P2) The inverse-shift test must exclude the distinguished position.

   The plan's nilpotence test gives an implementer the wrong convention at position zero. In target 11.1 of `packages/RankGapsOnThickCrossesPartII/design/plan.json`, line 1077, it concludes “so ν_i = u_i^{−1}” without excluding i = 0. The definition at line 1041 instead assigns ν₀ = u₀. The README has the correct exception in §11.1, lines 1021 and 1039; OAI26lib, `FrobeniusGraphDetection/Twist.lean`, undo, line 52, distinguishes the same position.

   Take q = 3, k = 𝔽₃, C = k[ε]/ε³, 𝔞 = (ε), F the projection onto constants, one twist 1 and one weight-one symbol ζ = ε, with a singleton index. Let w have value the all-ones tensor at bag {ζ} and zero at the other bags. Put v = λ₀w, the nonzero tensor ε⊗1⊗1⊗1 at the empty bag. Then λ₀v = 0, ν₀w = w+v, but u₀⁻¹w = u₀²w = w+2v. On this two-dimensional invariant space, u₀³ = 1 while u₀ ≠ u₀⁻¹. Add “for i ≠ 0” to the test's final clause and to the nonzero-position formula in its statement at line 1041. This preserves ν₀ = u₀ and agrees with the README. A q = 3 control, unlike q = 2, distinguishes the two conventions.

2. **F02** (P2) The fitting Check's proposed jet need not be the expansion of a section.

   The Check cannot establish what it claims about sections, because its proposed witness can have negative vertical order. In §9.3 of `packages/RankGapsOnThickCrossesPartII/design/README.md`, lines 721–723, the inequality m_i+n>w is used to call x^{n−1}t^{w−m_i−n+1} an expansion of a section and to assert w−m_i≥0. For n=2, w=1, m_i=1, the jet is xt⁻¹: its horizontal order is 0, but its vertical order is −1. Section expansions lie in the vertical lattice by §§8.3 and 8.5(i). For n=1, w=1, m_i=2, even the asserted horizontal inequality fails: w−m_i=−1.

   Replace that sentence with a concrete boundary example: on D₂ take E=L_H, m=0 and w=1. The nonzero section x has expansion x, of vertical order 0 and horizontal order 1, and its tip is π₁(x)=0; the upper fitting inequality is 0+2≤1, which fails. Describe this as truncation killing a section when the upper fitting inequality fails, rather than asserting that fitting alone guarantees injectivity: §9.3(iii) separately requires W-detection for injectivity. This retains the intended warning and tests it on an actual section. The plan's corresponding monomial computation does not call the jet a section, so its arithmetic is not itself false.

**Summary.** Changes are needed for two false assertions in the tests: the plan makes the distinguished shift its own inverse, and the fitting Check calls a jet with a pole the expansion of a section. All three findings and both small corrections from round 2 are repaired. There is one small correction concerning the width Check and no format notes.

## C01 — The width Check does not test failure of detection on meromorphic jets.

The Check in §9.3, `packages/RankGapsOnThickCrossesPartII/design/README.md`, lines 717–720, permits its witness to be nonmeromorphic. W-detection in §9.1 is tested only on M(E)∩inside(m), so the vanishing of the W-projection on this jet does not show that detection fails when the width bound fails. Moreover, a jet supported on side Y has zero W-projection at every width, not just at w=1.

A separating replacement is available in the existing notation: take n=1, E=L_H, m=b=0 and w=1, and let z be the expansion of the section w. Its values are 1−t on side Y and t on side W, so z lies in M(E)∩inside(0), tip(z)=(1,0)≠0, and ℓ_W·tip(z)=0. The width inequality fails for every nonnegative pair of valid bounds K,C, since 2(1+K+C)>1. This avoids assigning K+C=0 without supplying such bounds and demonstrates the intended failure within the domain of detection.

## Verified sound

Reviewed the design at 7677c384e: 39 numbered targets in nine layers and 95 plan tests. The three prior findings and two prior corrections were checked individually first; all changed passages were then reread, and the matching, emptiness and coefficient-field patterns were searched throughout the design. All 15 seeded source targets and the five headlines were checked anew. For untouched, nonsampled material, the previous review was used only where it recorded computed values; the other passages were read in full. No maintainer notes or supplier additions were supplied.

The design and its three source entries remain unchanged. No second copy on main, upward dependency, cycle, route restricted to good primes, computational procedure proposed as a deliverable, copied passage, machine path, sorry'd data or set_option was found. The two remarks above are errors in tests, not counterexamples to the principal law, detection law, board score gap or bounded-exponent headline. The pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008.

Prior findings and corrections:

| earlier remark | repaired passage | assessment and computation |
|---|---|---|
| F01, reversed matching | §9.4(d), README line 749: “μ_b on [R]² × I matches μ_b on [R]² × {∗}”; the route uses “α = I” | Repaired, including plan statement/API. R=2, #I=2 gives 4·2=8; the reverse would require 8·#α=4. I empty gives 4·0=0, whereas 0·#α≠4. |
| F02, empty-index negative Check | §15.5, README line 1831: “For R = 2 and I nonempty”; the next paragraph explicitly allows empty α for the empty margin | Repaired in README and plan. For #I=1,2 there are 1/4 and 2/8 positive digit entries, versus zero for a constant-zero margin. For I empty the positive matching is vacuous and valid, 4·0=0. |
| F03, coefficient Frobenius | Target 15.1, plan line 1660: “over a perfect field of characteristic p” | Repaired. Absolute Frobenius on 𝔽₂[x,y] has rank 4; over 𝔽₃ rank 9; over 𝔽₂(s) rank 8 with the extra coefficient digit s, as §15.2 retains. |
| C01, statability explanation | README lines 109–115: “The two-lattice headline 0.11 concerns ordinary quasi-coherent cohomology instead”; “Its vanishing clause (b) needs nothing more” | Repaired. The vanishing clause is explicitly planned, with the f_s hypotheses retained. The two comparison maps are separately identified as missing. Tau Ceti's ordinary cohomology and support sequence were opened at the pin. |
| C02, Part I numbering | README lines 128–129: “Its id is this roadmap's own and is unrelated to the section of the same number in RankGapsOnThickCrosses.” | Repaired. Part I §0.11 at 54d2d7b13 is detection on thickenings; the present §0.11 is the distinct two-lattice sequence. |

The newly added doubled-origin control is correct. Cover the plane with doubled origin by its two affine planes. Their intersection is the punctured plane, whose Čech quotient contains the nonzero class x⁻¹y⁻¹ in k[x±1,y±1]/(k[x±1,y]+k[x,y±1]). Mayer–Vietoris gives a nonzero H²(X,O). The completion at either origin is k[[x,y]], and a principal ideal cannot have radical (x,y). Thus this example excludes exactly the omitted local-principal-support hypothesis; it does not refute §0.11 as stated.

Adversarial computations follow. These are separating examples, not proofs by finite testing. In the square-zero rows, C=𝔽₂[ε]/ε², F(a+bε)=a, q=2, one twist 1, one weight-one symbol ε and a singleton index. Vacuum slots have H=H⁺=V=k; charged slots have H=H⁺=k and V=0. The tensor basis in {1,ε}³ has eight elements; the two bags give 16 unknowns. The constraint ranks and subspace dimensions were independently recomputed over 𝔽₂.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11, two lattices | ℙ¹, S={∞}, O and O(−2∞) | O: kernel dimension 1, cokernel 0, matching (h⁰,h¹)=(1,0); O(−2∞): kernel 0, cokernel k·u of dimension 1, matching (0,1) | agrees | none |
| 0.11, nonreduced and excluded inputs | double line; S empty on ℙ¹ with O(−2); doubled affine plane | double line kernel 1/cokernel 0; nonaffine complement gives predicted 0 versus actual h¹=1; doubled plane gives H² containing x⁻¹y⁻¹≠0 versus claimed 0 if f_s were omitted | hypotheses separate the cases | none |
| 0.12, digit basis | R=2, A a field; x⁴ versus x⁵ quotients | rank 2 over A[y]/y² gives length 4=2·2; length 5 is not divisible by length 3 | thickness condition matters | none |
| 8.1, bands | n=2,w=3, one mark; n=0,w=0 or empty marks | six monomials, dim=6=2·3; each zero case dim=0 | agrees | none |
| 8.1, truncation and inflation | w=1; characteristic 3 | π₁(t⁻¹)π₁(t)=0 versus π₁(1)=1; β₃(1−t)=1−t³=(1−t)³, while β₂(1−t)=1−t²≠(1−t)² | total linear truncation, not an algebra map; scalar-fixed inflation | none |
| 8.2, carry | R=2, digit (1,1), input t⁻¹; n=w=1,#S=2 | carry 1; output xt⁻¹ horizontal order 0 versus input −1; source and target dimensions 8=8 | agrees | none |
| 8.5, principal law | conic, n=1, O; zero bundle | rational principal-parts quotient 0; M(O)∩V=k, dim 1; zero bundle kernel and cokernel dimensions 0 | matches H⁰,H¹ | none |
| 9.3, fitting estimate | n=2,m=1,w=3 | discarded horizontal orders ≥2 have vertical order ≥2−(2−1)=1 | legitimate kernel lies in V | none |
| 9.3, proposed negative Check | n=2,w=1,m=1; n=1,w=1,m=2 | xt⁻¹ has vertical −1, horizontal 0, tip 0; t⁻¹ has horizontal −1, contrary to ≥0 | not a section expansion | R02 |
| 9.3, replacement fitting control | D₂,E=L_H,m=0,w=1, section x | vertical 0, horizontal 1, π₁(x)=0 despite x≠0; 2≤1 false | valid truncation example | R02 |
| 9.3, width control | D₁,E=L_H,m=b=0,w=1, section w | expansion (1−t,t), tip (1,0), W-projection 0; 2(1+K+C)≥2>1 | detection really fails | C01 |
| 9.4, matching direction | R=2,#I=2 and I empty | 4·2=8 and 4·0=0; reverse 8·#α=4 and 0·#α=4 impossible | repaired direction agrees | none |
| 10.1, stage | square-zero C | 𝔞²=0,F(ε)=0,F(1)=1; identity sends ε to ε≠0 | F's ideal-killing condition excludes wrong model | none |
| 10.2, spans | square-zero C; H⁺₀=C, other H⁺=k,V=0 | graph span dimension 1, versus 2 for the inadmissible identity F; full pair span generated by 1,ε has dimension 2 | placement of F and pair definition distinguished | none |
| 10.3, Recovery | empty σ; then singleton σ,v=0,H=V=0 | empty σ: 0 words and exactly 1 family; singleton: pair/graph tests 0 but conclusion for x_i=1 would be 1∈0 | empty case automatic; general condition substantive | none |
| 10.5, normalized dimensions | dual numbers, index size 2 | mod 𝔞: 2/2=1; full module: 4/2=2 | normalization and nonempty index agree | none |
| 11.1, bags and shifts | q=3, weights 1 and 2; q=2 single symbol | four bags with rooms 3,2,1,1; λ at the one-symbol bag contributes to empty bag; λ²=0 and u²=1 at q=2 | formulas agree; lookup moves to larger input mass | none |
| 11.1, distinguished inverse | q=3 model in R01 | ν₀w=w+v; u₀⁻¹w=w+2v; u₀³w=w, v≠0 | plan's universal inverse assertion fails | R01 |
| 11.2, exact test identity | square-zero vacuum and charged family | vacuum raw=133,padding=26,answers=14,rank=145: 145+14=133+26=159; charged raw=127,padding=24,answers=13,rank=138: 138+13=127+24=151 | agrees | none |
| 11.2, empty carrier | ι empty,q=2 | U=W=0; raw=padding=answers=rank=0 | 0+0=0+0 | none |
| 12.1, adapted basis obstruction | M=k²,P=k(1,0),Q=k(0,1),F₁=k(1,1) | dim((P+F₁)∩(Q+F₁))=2; dim((P∩Q)+F₁)=1 | compatibility excludes three incompatible lines | none |
| 12.1, charged inequality | square-zero charged family | padding 24 = answers 13 + tail 11 | equality | none |
| 12.2, vacuum inequality | square-zero vacuum | answers 14 + tail 11 + #σ³=1 equals padding 26 | equality, correct extra term | none |
| 12.3, domination and prices | square-zero example | raw+tail: 127+11=138≤133+11=144; prices of 1,ε are 2,1; threshold counts 2,1 match filtration dimensions 2,1 | agrees | none |
| 12.4, detection gap | square-zero and field toy | 138+1≤145; field toy 10+1=11, density ρ=1 | correct direction and normalization | none |
| 14.3, scale window | q=2,m=0,n=6 | 6⁴⁰<2¹⁰⁴<6⁴¹; 6³≤2¹⁰⁴ and 6³⁷≥1 | admissible scale window nonempty | none |
| 15.1, bases | perfect 𝔽₂,𝔽₃; imperfect 𝔽₂(s); identity | Frobenius ranks 4,9,8 respectively; coefficient factor 2 explains 8≠4; identity rank 1 with basis 1 | repaired perfect-field test agrees | none |
| 15.1, excluded push | k[ε]/ε²→k | ε annihilates the entire nonzero quotient; ε does not annihilate a free basis vector | finite alone does not give the flat-basis conclusion | none |
| 15.3, bounded-exponent quantifiers | level N=1; compression degree c=0 | no bad weight, x=1 works for κ≥1; K=82+52·0=82 | bound selected before level/family | none |
| 15.5, empty/nonempty margins | R=2,b=0,#I=1,2,0 | positive digit entries 1/4,2/8; constant-zero entries 0; empty matching 4·0=0 | repaired exception agrees | none |
| 15.6, vault | n=6,m=d=3,R=6⁴⁰ | (m/R)²·d·n²⁰=1/470184984576≤1; ℓ_W²=ℓ_W, ℓ_Wℓ_Y=0 | cost and idempotent agree; injectivity requires the separate Fit input | none |
| 15.8, contradiction | n=3; two side idempotents | strict working interval has 14 weights ±1,…,±7; endpoint interval has 16 weights ±1,…,±8; corrected reading eG+(1−e)1=ℓ_W+ℓ_Y=1 | strict interval and correction agree | none |

The unchanged nonsampled computations retained from the preceding round concern §0.13 (elliptic evaluation at twists 1,2,3), §§8.3–8.4 (local expansions and semilinear constants), §9.5 (8w versus 4w growth), §10.4 (empty-symbol span 1 versus 0), §13.2 (rigidity twists 6,9,12 and detection twists 3,6), §§14.1–14.2 (balanced weights 2−1−1=0), §15.2 (imperfect-field ranks 8,64), and §§15.4,15.7,15.9–15.10 (identity digits, π₁(t⁻¹)=0, cofinal thresholds, 432≤1296). Their formulas are unchanged; their present suppliers were independently resolved below.

Source verification:

No locator was marked unverified by the author. All three works are recorded in `sources.toml`, and the required texts were readable in the legal source cache; no fetch or manifest amendment was needed. OAI26lib was read at commit 25d68c0. Its locators are module/declaration locators, not numbered printed theorems. The 15 seeded targets were checked as follows, including hypotheses rather than just declaration names.

| seeded target | source locations opened | conclusion |
|---|---|---|
| 8.1 Jets and bands | OAI26lib `LaurentJets/Core.lean`, Jet/Band/cf; `Bounds.lean`, Bound/X/Vert/Hor; `Band.lean`, finrank_band, lines 76–78; `Inflate.lean`, inflate/bandInflate | Carrier, orders, total truncation, scalar-fixed substitution and n·w·#S agree. Zero thickness/width/marks give zero bands. |
| 9.3 Adequacy, detection and identities | `ThickenedCross/Adequate.lean`, Adequate, lines 23–35; `Detect.lean`, detect_of_separated, lines 44–51; `SlotPP.lean`, range_secTip/injective_secTip/slot_defect, lines 50–70; `GraphPP.lean`, graph_defect, lines 46–60 | Source retains algebraic closure, fitting and detection hypotheses. The README supplies a separate separably-closed route via rational marks, splittings and §8.5. The two defective Checks are addressed above; they are not source errors. |
| 9.4 Digits | `LaurentJets/Tile.lean`, tile/vert_tile/X_tile/hor_tile/paint_tile, lines 181–243; `ThickenedCross/Margin.lean`, Matching, lines 24–25; `BoundedGerbeExponent/Pack.lean`, digitMargin_match, lines 62–65, splitBand_vertical, lines 105–114 | Carry, vertical equivalence, tip identity and repaired reference-to-replication direction agree. R is positive and c is a unit. |
| 10.1 Stages | `FrobeniusGraphDetection/Spec.lean`, Stage, lines 46–62 | Prime-power q, ideal killed by F, nilpotence, positive symbol weights and twist conditions agree; characteristic is not silently discarded. |
| 10.2 Pair and graph spans | `Spec.lean`, pair/pairSpan/pairRel, lines 84–92; act/graph/graphRel, lines 97–110 | Pair quotient and placement of F at zero agree, including H⁺ and V. |
| 10.3 Recovery | `Spec.lean`, Recovery, lines 133–146 | One common coefficient tensor, signs, omitted positions, updated words and both families of tests agree. Empty symbols give the unique empty family. |
| 10.5 Defects and domination | `Spec.lean`, branchDim/pairDefect/graphDefect/Better, lines 184–200 | Normalized dimensions, nonempty carriers and reversed defect comparisons agree. |
| 11.1 Constraint system | `Shift.lean`, mass/D/room/lower/lower_nil; `Twist.lean`, unitShift/unit_pow/undo, lines 33–55; `Pair.lean`, pairKer/pairR; `Full.lean`, fullR; `System.lean`, Check/read/rel/answers/padding/raw, lines 53–97 | Cross, pair and full readings retain their distinct relations. README's distinguished inverse convention agrees with undo; plan's test does not (R01). |
| 11.2 Test | `Realize.lean`, feasible/valid/realize, lines 38 and 127–144; `System.lean`, generated_rel/read_plug/systemTest, lines 99–146 | Substitution and generation give a single stage-dependent finite test for all finite indices and slot families; finite-dimensional C is retained. The equality has the stated sign. |
| 12.1 Adapted bases and charged bound | `Adapt.lean`, constraints/rich_pair, lines 225–230; `Charged.lean`, charged_bound, lines 146–153; `Twist.lean` | Antitone finite filtration with top/bottom endpoints and compatibility inequality are retained. The charged intersection estimate has padding on the correct side. |
| 12.3 Domination | `Price.lean`, price/hist, lines 39–56; `Match.lean`; `PairSize.lean`, ratio_pairR; `Full.lean`, ratio_fullR; `Gap.lean`, baseline_le, lines 37–52 | Price thresholds, Hall comparison, normalized branches, spectator factor (dim C/𝔞)^(q−1), and nonempty index hypotheses agree. |
| 14.3 Score gap | `UniformRankGap/Master.lean`, RoundGap/MasterGap, lines 94–119; `Gap.lean`, schedule/master_gap, lines 501–564 | Test and positive δ precede n; choices of R, tilt and correction have the declared order. The quantitative window n⁴⁰≤R≤n⁴¹ and uniformity in levels/families agree. Geometric inputs are the Part I sections resolved below. |
| 15.1 Bases and push law | `BoundedGerbeExponent/PushLaw.lean`, IsBase/PushLaw, lines 28–44; `PushLawProof.lean`, lines 29–39 | Source explicitly assumes Noetherian target. README states the broader finite locally free result with EB and gives its own stalkwise basis/direct-image route using finite flat local freeness; it is not justified by dropping the source's assumption silently. Rank and regular-section equivalence agree. |
| 15.6 Vault | `BoundedGerbeExponent/Vault.lean`, vault, lines 45–53; Fit, lines 82–85; cost bounds, lines 92–108; good, lines 110–119 | Chart, W-idempotent, dimension allowances and separate Fit/positivity hypotheses agree. Goodness does not follow from the idempotent alone. |
| 15.8 Contradiction | `BoundedGerbeExponent/Block.lean`, Closed, line 37; Relieff, line 50; blockade, lines 57–114 | Strict working-detector interval, common correction, matching reference margin, lightness and the gap assumptions agree. The corrected scalar factor is ℓ_W+ℓ_Y=1. |

Six further passages compared were §§0.11, 0.12, 0.13, 8.5, 12.4 and 15.3. For §0.11 the StacksDualizing locators are Lemma 9.1/tag 0A6R, printed p.14 (extended Čech complex), Lemma 9.7/tag 0AM0, printed p.16 (flat same-quotient torsion equivalence), and Lemma 10.3/tag 0956, printed pp.18–19 (Noetherian local cohomology). They support the stated completion route for arbitrary modules under the given hypotheses. OAI26lib `Principal.lean`, PartsSystem/PrincipalLaw, supplies the panel special case only, as the text acknowledges. The other comparisons were `Tile.lean`, exists_digit; `CoherentSheaves/BoundEval.lean`, regular_eval, lines 53–69; `FrobeniusGraphDetection/Law.lean`, uniform_gap, lines 22–30; and `BoundedGerbeExponent/Exponent.lean`, BoundedExponent, lines 28–34, with `UniformBound.lean`, room/boundedExponent, lines 35–70. The latter's restriction-triviality hypothesis is supplied here by a level (Part I §2.8).

Library audit at the pins:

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

The native PowerSeries and LaurentSeries carriers and the cited polynomial, tensor and cohomology APIs are suppliers, not newly owned constructions. Object searches in both pinned libraries and through the roadmap search found no existing Laurent-band principal-law interface, this Recovery/vacuum structure, this uniform detector gap, or this compressed-family exponent theorem. These searches do not assert that all local algebra is absent: the exact imported primitives above are already present.

Supplier audit:

Part I below is `packages/RankGapsOnThickCrosses/design/README.md` at 54d2d7b13, including its newer repairs. Its absence from this working tree does not mean the design is absent. RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic are the board designs at `packages/<Name>/design/README.md`. SchemeAndStackFoundations is `TauCetiRoadmap/SchemeAndStackFoundations/README.md` on main. Each cited contract was opened and read, including the clauses used, rather than resolved by its title alone. Part I's latest changes retain the consumed contracts; its §6.3 still supplies rigidity through 4U, the readers and both detection conditions.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses §0.3 | board 54d2d7b13, line 233 | yes | geometric-point Godement cochains. |
| Conventions | RankGapsOnThickCrosses §1.2 | board 54d2d7b13, line 679 | yes | panels, rational marked points and thick curves. |
| Conventions | RankGapsOnThickCrosses §1.3 | board 54d2d7b13, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| Conventions | RankGapsOnThickCrosses §1.4 | board 54d2d7b13, line 786 | yes | Frobenius tilts under smoothness and perfectness. |
| Conventions | RankGapsOnThickCrosses §2.2 | board 54d2d7b13, line 887 | yes | twisted lines from local generators. |
| Conventions | RankGapsOnThickCrosses §2.5 | board 54d2d7b13, line 979 | yes | direct images and rank multiplication. |
| Conventions | RankGapsOnThickCrosses §6.3 | board 54d2d7b13, line 1721 | yes | vacuum shadows and full evaluation-goodness. |
| 0.11 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 0.11 | SchemeAndStackFoundations §2.7 | main, line 4989 | yes | supports, localization, excision and local-cohomology comparison. |
| 0.11 Check | RankGapsOnThickCrosses §0.6 | board 54d2d7b13, line 411 | yes | divisor sequences. |
| 0.12 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative and absolute Frobenius, with rank and composition. |
| 0.13 | RankGapsOnThickCrosses §0.4 | board 54d2d7b13, line 299 | yes | uniform regularity, generation and tensor rule. |
| 8.1 | RankGapsOnThickCrosses §1.1 | board 54d2d7b13, line 649 | yes | flag sections and axes. |
| 8.3 | RankGapsOnThickCrosses §1.2 | board 54d2d7b13, line 679 | yes | panels, rational marked points and thick curves. |
| 8.3 | RankGapsOnThickCrosses §1.3 | board 54d2d7b13, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 8.3 | RankGapsOnThickCrosses §2.1 | board 54d2d7b13, line 851 | yes | cochain rings and pull-back. |
| 8.3 Check | RankGapsOnThickCrosses §1.4 | board 54d2d7b13, line 786 | yes | Frobenius tilts under smoothness and perfectness. |
| 8.4 | RankGapsOnThickCrosses §2.3 | board 54d2d7b13, line 914 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 8.5 | RankGapsOnThickCrosses §1.2 | board 54d2d7b13, line 679 | yes | panels, rational marked points and thick curves. |
| 8.5 | RankGapsOnThickCrosses §2.3 | board 54d2d7b13, line 914 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 8.5 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 9.1 | RankGapsOnThickCrosses §2.9 | board 54d2d7b13, line 1215 | yes | warps, balanced weights and batches. |
| 9.1 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 9.3 | RankGapsOnThickCrosses §2.3 | board 54d2d7b13, line 914 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 9.3 | RankGapsOnThickCrosses §2.6 | board 54d2d7b13, line 1012 | yes | bounds and readiness. |
| 9.3 | RankGapsOnThickCrosses §6.3 | board 54d2d7b13, line 1721 | yes | vacuum shadows and full evaluation-goodness. |
| 9.3 | RankGapsOnThickCrosses §7.1 | board 54d2d7b13, line 1819 | yes | charged data and normalized ahead conditions. |
| 9.3 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 9.5 | RankGapsOnThickCrosses §0.6 | board 54d2d7b13, line 411 | yes | divisor sequences. |
| 9.5 | RankGapsOnThickCrosses §6.4 | board 54d2d7b13, line 1779 | yes | correction over an infinite field. |
| 9.5 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 10.1 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 11.2 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 12.4 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 13.1 | RankGapsOnThickCrosses §1.3 | board 54d2d7b13, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 13.2 | RankGapsOnThickCrosses §0.6 | board 54d2d7b13, line 411 | yes | divisor sequences. |
| 13.2 | RankGapsOnThickCrosses §1.3 | board 54d2d7b13, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 13.2 | RankGapsOnThickCrosses §6.3 | board 54d2d7b13, line 1721 | yes | vacuum shadows and full evaluation-goodness. |
| 14.1 | RankGapsOnThickCrosses §2.9 | board 54d2d7b13, line 1215 | yes | warps, balanced weights and batches. |
| 14.1 | RankGapsOnThickCrosses §6.3 | board 54d2d7b13, line 1721 | yes | vacuum shadows and full evaluation-goodness. |
| 14.1 | RankGapsOnThickCrosses §7.1 | board 54d2d7b13, line 1819 | yes | charged data and normalized ahead conditions. |
| 14.2 | RankGapsOnThickCrosses §0.8 | board 54d2d7b13, line 476 | yes | Frobenius line bundles, cartesian thickenings and fibre formula. |
| 14.2 | RankGapsOnThickCrosses §1.3 | board 54d2d7b13, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 14.2 | RankGapsOnThickCrosses §2.8 | board 54d2d7b13, line 1143 | yes | levels, badness, calmness and transport. |
| 14.2 | RankGapsOnThickCrosses §6.4 | board 54d2d7b13, line 1779 | yes | correction over an infinite field. |
| 14.2 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 14.3 | RankGapsOnThickCrosses §0.2 | board 54d2d7b13, line 182 | yes | étale stalk/direct-image contract (EB). |
| 14.3 | RankGapsOnThickCrosses §2.8 | board 54d2d7b13, line 1143 | yes | levels, badness, calmness and transport. |
| 14.3 | RankGapsOnThickCrosses §2.9 | board 54d2d7b13, line 1215 | yes | warps, balanced weights and batches. |
| 14.3 | RankGapsOnThickCrosses §3.1 | board 54d2d7b13, line 1304 | yes | uniform bounds and readiness. |
| 14.3 | RankGapsOnThickCrosses §3.3 | board 54d2d7b13, line 1378 | yes | motions and uniform compression costs. |
| 14.3 | RankGapsOnThickCrosses §4.1 | board 54d2d7b13, line 1458 | yes | regularisation with quantifiers over pushed finite alphabets. |
| 14.3 | RankGapsOnThickCrosses §4.2 | board 54d2d7b13, line 1484 | yes | eventual regularisation at n³−c over perfect fields. |
| 14.3 | RankGapsOnThickCrosses §5.2 | board 54d2d7b13, line 1593 | yes | barrier for a bad level. |
| 14.3 | RankGapsOnThickCrosses §6.2 | board 54d2d7b13, line 1671 | yes | uniform reservoir supply over algebraically closed fields. |
| 14.3 | RankGapsOnThickCrosses §6.3 | board 54d2d7b13, line 1721 | yes | vacuum shadows and full evaluation-goodness. |
| 14.3 | RankGapsOnThickCrosses §6.4 | board 54d2d7b13, line 1779 | yes | correction over an infinite field. |
| 14.3 | RankGapsOnThickCrosses §7.2 | board 54d2d7b13, line 1849 | yes | shift, graph and slot comparisons. |
| 15.1 | RankGapsOnThickCrosses §0.2 | board 54d2d7b13, line 182 | yes | étale stalk/direct-image contract (EB). |
| 15.1 | RankGapsOnThickCrosses §2.1 | board 54d2d7b13, line 851 | yes | cochain rings and pull-back. |
| 15.1 | RankGapsOnThickCrosses §2.2 | board 54d2d7b13, line 887 | yes | twisted lines from local generators. |
| 15.1 | RankGapsOnThickCrosses §2.3 | board 54d2d7b13, line 914 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.1 | RankGapsOnThickCrosses §2.5 | board 54d2d7b13, line 979 | yes | direct images and rank multiplication. |
| 15.2 | RankGapsOnThickCrosses §0.8 | board 54d2d7b13, line 476 | yes | Frobenius line bundles, cartesian thickenings and fibre formula. |
| 15.2 | RankGapsOnThickCrosses §1.2 | board 54d2d7b13, line 679 | yes | panels, rational marked points and thick curves. |
| 15.2 | RankGapsOnThickCrosses §2.3 | board 54d2d7b13, line 914 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.2 | RankGapsOnThickCrosses §2.8 | board 54d2d7b13, line 1143 | yes | levels, badness, calmness and transport. |
| 15.2 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | tuples and repertoires. |
| 15.2 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | approximation with an error bound. |
| 15.2 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative and absolute Frobenius, with rank and composition. |
| 15.3 | RankGapsOnThickCrosses §2.8 | board 54d2d7b13, line 1143 | yes | levels, badness, calmness and transport. |
| 15.3 | RankTestsAndBlockApproximation §4.1 | board design, line 354 | yes | Euc: existence of a Euclidean planar price system. |
| 15.3 | RankTestsAndBlockApproximation §6.2 | board design, line 563 | yes | recipe exclusion over an infinite field with Euc. |
| 15.3 | RankTestsAndBlockApproximation §8.7 | board design, line 849 | yes | detector exclusion for some n beyond any threshold. |
| 15.4 | RankGapsOnThickCrosses §1.3 | board 54d2d7b13, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 15.6 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.7 | RankGapsOnThickCrosses §2.3 | board 54d2d7b13, line 914 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.7 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.8 | RankTestsAndBlockApproximation §1.7 | board design, line 156 | yes | light tuples. |
| 15.8 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.9 | RankGapsOnThickCrosses §2.8 | board 54d2d7b13, line 1143 | yes | levels, badness, calmness and transport. |
| 15.9 | RankTestsAndBlockApproximation §1.7 | board design, line 156 | yes | light tuples. |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | board design, line 478 | yes | Part (c) supplies a Euclidean-wire price system over every field. |
| 0.11, natural home | SchemeAndStackFoundations §3.3 | main, line 6861 | yes, as a natural home | Curve degree/Riemann–Roch/cohomology; not asserted to supply the general two-lattice sequence. |
| Scope | PlanarPricesInPositiveCharacteristic §2.2 | board design, line 139 | yes | The planar inputs are stated with formal-source locators; consumed through §6.4(c), not replanned here. |
| Scope | ArithmeticTensorPricesPartII §8.1 | open #6991, line 684 | yes | Crossing/planar inputs; the positive-characteristic application is owned by PlanarPricesInPositiveCharacteristic. |

The supplier hypotheses cover the uses: algebraic closure for supply, infinitude for correction, perfectness for regularisation, smoothness and finite p-degree for the respective Frobenius ranks. The current Part I additions alter neither the matching convention nor the regularity ranges used here. Every Needs paragraph was read. The dependency check reports no upward edge or cycle; the section check's unresolved names are the two readable board suppliers, not absent contracts.

Dependency command output (exit 0):

```text
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 226 edges, 0 problem(s)
```

Section command output (exit 1):

```text
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:619: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:834: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:883: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1112: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1303: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1536: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1730: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1731: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1771: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1870: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1910: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1957: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1957: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1990: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: 17 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UPWARD, HELD, NO-NEEDS or UNSECTIONED line was emitted. No replacement checker was written, and the merge order was not changed.

Duplication and scope boundaries:

Part I owns flags, geometric-point cochains, twisted bundles, regularisation and geometric comparisons. Part II extends that work with jets, the abstract detector law and the final assembly. RankTestsAndBlockApproximation owns tests, scores, vaults and exclusion; the specialized vault of a transfer here is an application of its §8.2. SchemeAndStackFoundations owns ordinary cohomology and Frobenius; the three general inputs here state their additional content and natural homes without claiming those existing APIs anew. No supplier addition is proposed. No removed main item, conflicting head, dropped cited id, only-open-revision numbering, or second copy of this roadmap was found.

The closest scopes read were `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md`, open pull request #6991, Scope and ownership at line 962; and `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalGainOfThetaChains/README.md`, main at line 1928 and open pull request #3027 at line 2406. The former owns tensor prices and planar crossing inputs; the latter owns theta-chain lattices and local gains. Its theta-function/Taylor jets are not the two-lattice jets or the graph-detection interface of this roadmap. Ownership searches used objects and hypotheses, not just the proposed names.

Overlap check: read ArithmeticTensorPricesPartII and LocalGainOfThetaChains (main and open head); planar tensor-price existence is owned by ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic and only consumed here; nothing else shared with the closest-roadmap scopes.

Headline and downstream audit:

The README's five headlines are §0.11, the two-lattice sequence and higher vanishing; §8.5, the principal law; §12.4, the detection gap; §14.3, the uniform board score gap; and §15.3, bounded exponent. The additional algebraic acceptance targets named in its Formal statements paragraph are §§0.12, 8.2 and 11.2. That paragraph now separately plans §0.11(b) against ordinary cohomology and identifies the two missing maps for (a),(c). The Godement/twisted-bundle headlines depend on Part I's carriers rather than on the pinned Zariski cohomology carrier. At package stage the acceptance file must make these distinctions explicitly; the present design has no Suggested.lean, so no passing signature check is claimed.

There are zero sorried declarations to probe for padding at this stage, and no Lean imports, section binders, opaque bodies or admitted examples to inspect. Backticked external declarations were resolved at the pins; the algebraic names in the plan are proposed targets. The design-stage absence of Suggested.lean is not a missing-headline finding. Elaboration: not available (this lane does not elaborate; no Lean command was run). There is no metadata.toml to classify yet; the design's algebraic-geometric subject belongs to the core category.

Downstream use: detection law, 7 clauses: finite-dimensional commutative algebra and prime-power stage → §10.1; slots and normalized scores → RankTestsAndBlockApproximation §8.1; one stage-dependent test → §11.2; vacuum and density → §10.4; charged family → §10.4; domination → §10.5; positive score gap → §§12.1–12.4. The square-zero calculation gives 138+1≤145 and the field toy gives 10+1=11. R01 corrects an ancillary plan test, not the law's quantifiers.

Downstream use: uniform score gap, 6 clauses: algebraically closed prime-characteristic board → Part I §1.3; test and δ before n → §14.3; n⁴⁰≤R≤n⁴¹ and over-k tilt → §14.3 with Part I §6.2; Frobenius pushes and n²-letter rows → §14.2 and Part I §§0.8,4.1–4.2; zero-weight correction → Part I §6.4 and §9.5; bad-weight comparison against vacuum → §§14.1–14.2 and Part I §§6.3,7.1–7.2. The repaired matching direction in §9.4 is the one needed by this application.

Downstream use: bounded exponent, 6 clauses: algebraically closed prime-characteristic board → §15.3 and Part I §1.3; compression degree c → §15.2; levels, positive ranks, calm admissible families → §15.2 and Part I §2.8; bound independent of level and family → §15.3 with RankTestsAndBlockApproximation §8.7(b); a nonzero x with |x|≤κ and no badness → §§15.8–15.9; κ=2^n and existence of n → §§15.3,15.10, RankTestsAndBlockApproximation §§4.1,6.2,8.7 and PlanarPricesInPositiveCharacteristic §6.4(c). The perfect-field rank p^(2e) used here is the specialization of the broader finite-p-degree formula.

Source independence: 22 passages compared with 3 source works: the 15 seeded targets, six further passages listed above, and the manuscript-comparison paragraph. No copied prose, source tables, figures or exercise lists found. Largest share: OAI26lib, all 39 target Locator blocks; StacksDualizing additionally supplies three tags in §0.11. Its module organization and dependencies, and OAI26TCD's printed contents on p.7, were compared with the layers: independent mathematical organization. In particular §§8.4–8.5 precede §9.3 through its stated needs, §§11.1–11.2 precede §§12.1–12.4, and §§13.2,14.1–14.3 feed §§15.8–15.10. The manuscript's sections 2–7 have different scopes, and its geometric construction and arithmetic conclusions are outside this roadmap.

Research link: OpenAI (2026), OAI26lib MasterGap and boundedExponent, carries the formal rank-gap/exponent interfaces. OAI26TCD §1.3, Theorem 5.1 and Corollary 7.2 connect the related rank-test method to divisor classes and Tate. This rests on the source texts and the README's comparison, without identifying their different formulations.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection's publication, provenance and fit here. Its modules carry the central interfaces; its preprint connects the method to Tate. The field is algebraic geometry and finite-dimensional linear algebra. The general two-lattice input uses ordinary local cohomology and meets the pinned scheme/cohomology APIs.

## Not verifiable

- Lean elaboration, #check binder inspection and executable one-tactic probes are not available in this design lane. No passing elaboration is claimed.
- The external formal-source proofs were read where needed but not rebuilt. Source verification here concerns the cited statements and relevant proof steps, together with the mathematical computations recorded above.
- The numbered specifications of the named future consumers TwistedBundlesAndHermitianPencilsPartIV and PartV were not available in the provided materials. The downstream audit verifies the interfaces promised by this README, without claiming agreement with an unread consumer.
- No personal author of this design was identified in the brief, so no identity comparison with source authors can be made. The formal source identifies its author as OpenAI; no identity match is inferred.

Automatic checks set aside as false positives: the 17 UNRESOLVED lines reproduced above for RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic. Their board designs contain the cited sections and required statements, resolved individually in the supplier table. No sampled source text remains unreadable.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7677c384ed8c8a22951d7fc5e60b414a30a022e9", "job": "REV-DESIGN-RankGapsOnThickCrossesPartII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
