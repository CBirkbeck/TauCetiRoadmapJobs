# Review of ResolutionInPositiveCharacteristicPartVII (pull request #9143 at dc779b7)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, which is about the plan rather than the mathematics. The needs lines cite Parts III, IV and VI with no section sign. Because of that, the content repository's section check cannot see 85 citations of Parts III and IV, and neither of those roadmaps is on main or in a pull request. I checked the fifteen sampled sections, the four headline theorems and the two supplier additions against the OpenAI library and against the suppliers, and found them sound. There are three small corrections and one format note. Two facts are left for the human reviewers: the suppliers are not merged, and there is a licence note on the Lean definitions.

## R01 (P2) — Without a section sign on the needs lines, nothing in the project's checks records that this roadmap rests on Parts III and IV, which are neither on main nor in a pull request

The project schedules pull requests and holds them back using these lines. As written, nothing ties this roadmap to its two largest suppliers. It could therefore be approved and merged while about 170 of its citations point at sections that exist nowhere in the repository.

All 188 citations of Part III (40), Part IV (130) and Part VI (18) on the needs lines and in the Dependencies paragraphs are bare. For example, the needs line of 1.1 (line 184) reads "ResolutionInPositiveCharacteristicPartIV 3.1; ResolutionInPositiveCharacteristicPartIV 3.5". The content repository's section script (`.github/scripts/gen_umbrella.py`, its pattern for names not in the tree) reads a citation of a roadmap that is not in the tree only when `§`, `Section` or `Layer` follows the name, so at this head it reports nothing. I made a copy of the README that changes nothing except inserting `§` before each bare id, and ran the same check on it. It reports 85 unresolved needs citations, 65 of Part IV and 20 of Part III, each with "no roadmap has that name". Part VI's citations resolve against its draft pull request #9165.

The smallest change is to write the sign on the needs lines and Dependencies paragraphs of Layers 1–8, for example `ResolutionInPositiveCharacteristicPartIV §3.1`, `ResolutionInPositiveCharacteristicPartIII §4.1` and `ResolutionInPositiveCharacteristicPartVI §10.4`. This is a mechanical edit. The check will then hold this pull request back until Parts III and IV are in pull requests, which is the order the merge order already gives.

## C01 — The description says the README names no prerequisite outside main and the open pull requests

The description contains this sentence: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." That is not so. Parts III and IV are suppliers on most needs lines. Part II is a supplier through its three units in DerivedDeRhamCohomology, DefectOfValuedFields and LocalFieldsRamificationPartII, and its §§6.2–9.2 appear in 8.1. None of these three has a pull request, and Part VI is draft #9165. A sentence that would be right: "It also rests on ResolutionInPositiveCharacteristicPartII, …PartIII and …PartIV, which are on the board with no pull request yet, and on …PartVI (#9165). All four are earlier in the merge order, and this pull request merges after them."

In the same paragraph, "nothing else in those folders changes" leaves out a change: DerivedDeRhamCohomology's `Suggested.lean` gains an import and two theorems for its new §0.27.

## C02 — Three pull requests add a DerivedDeRhamCohomology §0.27

Three pull requests add a different §0.27 at the end of DerivedDeRhamCohomology Layer 0:

- #7897 (Part V), on p-bases of local rings and regularity;
- #9165 (Part VI), on lifting along a p-basis and the p-rank in algebraic extensions;
- this pull request, on intersections and the Frobenius chain.

The second and third to merge renumber their additions and their citations. Here those citations are in the Conventions, 2.1, 4.1, the Dependencies of Layers 2 and 4, Scope and ownership, and the contract entry. #9165 also adds DefectOfValuedFields §4.2 at the place where this pull request's §4.3 goes. The two ids do not clash, but whichever pull request merges second must be rebased onto the first.

## C03 — The claim that 7.3 is "proved in the collection's Lean development" holds for one choice of complement only

7.3 makes two claims about the library: that its hypotheses "are exactly the hypotheses of the formal statement", and that it "is proved in the collection's Lean development". Item (c) of 8.1 repeats this.

The library states its scales as `aboveScale R` and `atScale R`, taking R alone (S/CappedMotion/Abhyankar.lean, `isAbhyankar_of_coarsening`). So it proves `(AC)_k` for the one complement of O(R) that it fixes. ResolutionInPositiveCharacteristicPartIII §1.4, whose scales this roadmap uses, lets α_R and β_R depend on any complement, and its §4.2(a) carries the statement from one complement to all of them.

Adding "for the complement the library fixes; ResolutionInPositiveCharacteristicPartIII §4.2(a) gives every complement" in both places would make the claims exact. The result itself stands.

## N01 — The new Lean declarations are not named in the supplier's README

DerivedDeRhamCohomology's README names every declaration of its `Suggested.lean` except the two that this pull request adds, `isPBasis_iInf_of_directed` and `isPBasis_iInf_frobeniusChain`. Naming them in §0.27, after clauses (1) and (2), would let a reader match each statement with its declaration.

## Questions for the author

- Part VI's pull request #9165 adds a DerivedDeRhamCohomology §0.27 that states lifting along a p-basis into power series, and the p-rank in finite and algebraic extensions. These are clause (d) and the first part of clause (f) of Part II's unit "p-bases of rings", which this README cites in 1.2, 2.1, 4.4, 5.1, 6.3, 6.4, 7.1 and 7.2. Will these citations follow #9165's unit where it states the clause, or will Part II's package still carry (d) and (f)? I could not tell, because Part II is still a design.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
|---|---|---|---|---|
| 1.1 automorphisms, agreement at p-power roots | 𝔽_p((t)), ‖t‖=½, g: t↦t+t²; Y=(0), u=1 | ‖g(y)−y‖ ≤ ‖t‖^(n+1) = ½‖y‖; g(t)≠t, t has no p-th root; a²u=½ / a²u=1 | true; FR/Perturbation (`perturb_unique`, `eq_of_iterated_roots`, `exists_isometricEquiv_of_close`) same hypotheses | none |
| 1.2 levels | 𝔽_(p²)((t))/𝔽_p((t)); u^p−u=t⁻¹; trivially normed D | ‖ω^p−ω‖=1: a level; ‖u‖=2^(1/p)>1, integral x moved <1: not a level; trivial D: every finite Galois M is a level and unramified | consistent with (g) | none |
| 1.3, 1.4 close maps, finite groups | σ(y)(t)=y(2t), p≠2; σ(s)=s(1+t) on 𝔽_p(s)((t)) | ‖σ(t)−t‖=‖t‖, so not close; σ^m(s)=s(1+t)^m≠s, infinite group, p-rank 2, Y={t} | Checks true | none |
| 2.1 intersections of coordinate bases | P_i = perfect closure of 𝔽_p(u_i, u_(i+1), …) | each P_i(t) has p-basis (t); ⋂ P_i(t) = 𝔽_p(t), p-basis (t) | (a) holds on a chain with no last member | none |
| 2.3 reflection of closeness | 𝔽_(p²)((t))/𝔽_p((t)), Frobenius γ | γ identity on C; ‖γω−ω‖=1: "C-embeddings close" fails | consistent; `ReflectsCloseness.of_embeddings`: alg. closed, ultrametric, char p, finite separable | none |
| 2.5 groups of marked embeddings | r=0; `exists_realizing_group`, `exists_fixed_field` | (iv) M=D, H={1}; (v) C=D; source: (iv) without completeness, (v) with it | matches | none |
| 2.7 diagonal stability | q=1; squares in ℚ_3; four source theorems | C=D; 2 is a non-square mod 3; (a) no ultrametric, (b)–(c) ultrametric, (d) antitone chain | matches; (d) asks char p, which the source does not | none |
| 3.1(ii) unit balls | y=(1,1+t), g=1, σ: t↦t+t², v=(−t⁻³(1+t), t⁻³) | v·y=0; σ(v)·y = −t²/(t+t²)³, norm 2 > 1 | Check true | none |
| 3.3 order bound | s=1, N=1, r=0; `jetCount`, `degreeBound`, `card_le_degreeBound` | q=2, J=2, B=p²; jetCount = m·n²·p^(m r), degreeBound = p^jetCount(N(d+1)), d=N | agrees with Part VI §7.1 | none |
| 4.1 and DDR §0.27(2)–(3) | 𝔽_p(s,t), y=(t); y=∅ in 𝔽_p(t) and 𝔽_p(s,t) | K_j=𝔽_p(s^(p^j),t), B=𝔽_p(t); B=𝔽_p; s^(p^j) alone in rank 2: not a p-basis | true | none |
| DDR §0.27(1) | K=𝔽_p(s), L=𝔽_p(s^p) | (s^p) a p-basis of L; in K, s^p = 1^p·y = s^p·y⁰, two expansions | true; ambient independence not needed | none |
| 4.3 oscillation | Taylor shift on trivially normed 𝔽_p(s) | F_(n+1)(s)=1; F_1(s^p)=0=F_0(s)^p; F_2(s^p)=1=F_1(s)^p | true | none |
| 4.4 full residue rank | `descend_fullResidueRank`, `fullResidueRank_of_extension` | gD, gL; y ⊆ Ĉ; X ⊆ C(y); κ_C infinite; k ⊆ C: same hypotheses | matches; (iii) at n=0 is vacuous | none |
| 5.1 the nontrivial shift | Hahn 𝔽_p(s)((t^ℝ)), x=(s), ‖c‖=1 | τ(1/s)=Σ(−1)^m s^(−1−m)T^m, coefficients of norm 1, not Tate; ‖τ_1(s)‖=1, dist=1 | both fail, as (i) allows; `exists_maximal_shift` same | none |
| 5.3 losing a coordinate | d=0; X_i = t_(e(i))^(p^(a(i))) | (∅;B) admissible contradicts 4.4(iii); X_0^(p^m) ∈ k[t] | matches `exists_admissibleBasis_tail` | none |
| 5.4 DE_p (headline) | n=0; `DefectField.isEmpty` | empty family p-independent, so (defect) fails; source: complete, alg. closed, ultrametric, char p | = Part IV §9.1 | none |
| 6.1 PA_p (headline, Lean) | n=0; Hahn field; constant arc | n=0: hres false; Hahn: s̄ p-independent, hypothesis fails; constant arc: coefficients m≠0 are 0, not potent (probe `example` elaborated) | Lean = README = Part IV §9.2 = source; one-tactic probe fails | none |
| 6.2 Gauss monomial families | ‖K^×‖=2^ℤ; ultrametric F | e^(1/2)=1.6487, distance to 2^ℤ is 0.351 > 0.35; ‖Σa_j z^j‖ = max‖a_j‖ | true; source: NormedAlgebra K F, densely normed ultrametric K | none |
| 6.3 perfect subfields, p-bases, residues | p=2; four source theorems | τ(1,0)=τ(½,0)², norms e and e^(½); K ultrametric follows from the isometric K→F | matches | none |
| 6.4 potent extensions (headline) | 𝔽_p(t,s), t-adic; n=0 | gr = 𝔽_p[τ^(±1)], trdeg 1 < 2; a finite-distortion 2-element p-basis would be a p-basis of 𝔽_p((t)), of rank 1 | consistent; `hasPotentExtension_of_graded_trdeg_lt` same | none |
| 7.1 motions passing finite tests | σ = id, c=0, d=0 | tests: w(σ_0 f)=w(f), w(0)=−∞; violation needs w(y)<w(y) or w(y)<−∞ | Check true; definition = `HasMotionForFiniteTests` | none |
| 7.2 first non-Abhyankar scale | v=−ε·ord_t f(φ,t) on k(s,t) | values in ℤε fixed by β_ε; α_ε∘v=0, Abhyankar; rr 1 + trdeg 0 < 2 | in scope; `exists_motion_of_not_isAbhyankar` same | none |
| 7.3 (AC)_k (headline) | ‖x‖=2, p=3, N=1; `isAbhyankar_of_coarsening` | C = ‖x‖²(p−1)N = 8; source C = (card ι·(p−1))·(card ι·N) = 8; scales take R alone | holds; complement nuance | C03 |
| 7.4 rescaling | k[t²,t³], p=3, x=(t²); σ(t)=t+Σt^(−j²)T^j | σ_3(t³)=−t^(−3); q=(b·a²)^p=t^12; q³σ_3(t³)=−t^33 ∈ A; ord(q^jσ_j(t)) = j·ord q − j² < 0 | true; `exists_rescaling` q=(b·a²)^p | none |
| 8.1 record | source lines | RationalPotency applies `DefectField.isEmpty` (l.120); Abhyankar applies 7.2 (l.101) and `exists_rescaling` (l.106); FiniteMotion applies RankOne (l.204); RankOne applies PA_p (l.147) | chain as stated | none |
| DVF §4.3 Krasner, closed-subfield form | ℚ ⊆ ℚ_7, x=√2; trivial norm; ℂ ⊇ ℚ, x=i | 3²≡2 mod 7; ε=1/(2K+2), Kε<½, error halves; closed subfields of ℂ containing ℚ: ℝ, ℂ; ‖y−i‖≥1 for real y | true; generalises the source's nontrivially normed F | none |
| DDR §0.27 Lean | elaboration, `#check` | two theorems, `sorry` only; chain = closure(range Frob^j ∪ range y) = K^(p^j)(y) | matches (1) and (2) | N01 |
| needs-line signs | copy with `§` restored | 85 UNRESOLVED (Part IV 65, Part III 20), Part VI 0 (#9165) / 0 lines at the head | edges invisible | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.3, 1.4, 2.4, 4.2, 4.3, 5.2, 6.3, 7.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | board design | yes: distortion, (b), (c), Checks | bare id (R01) |
| 4.4, 5.2, 5.3, 5.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | board design | yes: (b) | bare |
| 5.4, 6.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | board design | yes | bare |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 3.4 | board design | yes: (b) | bare |
| 1.1, 1.3, 1.4, 5.3, 5.4, 7.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | board design | yes: (a)–(c) | bare |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 3.6 | board design | yes: (b), Checks | bare |
| 1.4, 2.5, 3.1 | ResolutionInPositiveCharacteristicPartIV 1.2 | board design | yes: (b)–(d) | bare |
| 3.2, 4.3, 5.1 | ResolutionInPositiveCharacteristicPartIV 2.1, 2.2 | board design | yes | bare |
| 3.3, 4.4, 5.2 | ResolutionInPositiveCharacteristicPartIV 5.1, 5.4, 5.5 | board design | yes | bare |
| 5.4, 6.1, 6.3, 6.4, 7.1 | ResolutionInPositiveCharacteristicPartIV 6.1, 6.2, 6.4 | board design | yes: §6.1 = `IsPotentArc` clause by clause | bare |
| 2.1, 2.4, 2.7, 4.3, 5.2, 5.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | board design | yes: (a)–(c) | bare |
| 2.1–2.6, 3.2–6.1 | ResolutionInPositiveCharacteristicPartIV 7.1, 8.3, 9.1, 9.2 | board design | yes: powered coordinates, (i)–(ii), DE_p, PA_p | bare |
| 6.3, 6.4, 7.1–7.4, 8.1 | ResolutionInPositiveCharacteristicPartIII 1.1, 1.2, 1.4, 2.1–2.4, 3.1, 3.3, 4.1, 4.2 | board package | yes: 1.2(a), (c); 1.4(d); 2.2(i); 2.4(ii); 3.1(a), (b); 3.3(ii), (iii); 4.1(o), (i), (ii) | bare |
| 3.3, 4.4, 5.1, 5.2 | ResolutionInPositiveCharacteristicPartVI 4.3, 5.4, 7.1, 8.4, 10.3, 10.4 | #9165 and board package | yes: J = m·n²·(p^m)^ρ, Λ; 10.4(b), (c) | bare |
| 1.2, 2.1, 4.4, 5.1, 6.3, 6.4, 7.1, 7.2 | DerivedDeRhamCohomology Layer 0 (Part II's p-bases of rings) | Part II design plan | planned (a), (d), (f) | see question |
| 6.4, 7.2 | DefectOfValuedFields Layer 2 (Part II's valuation p-bases) | Part II design plan | planned (a), (b), (d) | C01 |
| 6.2, 6.3 | LocalFieldsRamificationPartII Layer 5 (Part II's graded rings) | Part II design plan | planned (a), (b) | C01 |
| 2.1, 4.1 | DerivedDeRhamCohomology §0.27 | this pull request | yes: (1); (2), (3) | C02 |
| 6.3 | DefectOfValuedFields §4.3 | this pull request | yes | |
| 2.1, 4.4, 7.2 | DefectOfValuedFields §§1.1, 4.1, 8.1 | main | yes: fundamental inequality; finite over complete; f.g. Γ, κ | |
| 1.2, 7.2 | LocalFieldsRamificationPartII §§2.2, 2.3, 5.1 | main | yes: inertia fixes Kᵘ; henselian correspondence; composites | |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | main | yes, with q=p and M normal | |
| 6.2, 6.3, 7.1 | MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5, 6.4 | #7675 | yes: 5.5(a) completeness; 6.4(a) | |

Downstream use: (AC)_k, the result Part III §4.3(iii) consumes (7.3), 9 clauses: k perfect of characteristic p → Mathlib `PerfectField`, `CharP`; K over k in one universe → Mathlib; A finitely generated with fraction field K → Mathlib `Algebra.FiniteType`, `IsFractionRing`; M finite → Mathlib `Set.Finite`; v a log valuation trivial on k → Part III §1.1; capped motions, costs, contraction → Part III §§4.1, 3.1; R > 0 in 𝕍 → Mathlib `Hyperreal`; β_R fixing values, α_R∘v → Part III §1.4; Abhyankar → Part III §1.2.
Downstream use: PA_p (6.1, Part IV §9.2), 8 clauses: F complete ultrametric of characteristic p → Mathlib; k a perfect subfield → Mathlib `Subfield`, `PerfectRing`; all radii → hypothesis; x a p-basis → `TauCeti.IsPBasis`; k(x) dense → `Dense`, `Subfield.closure`; κ_F → `Subring.unitClosedBall`, `IsLocalRing.ResidueField`; p-independence → `TauCeti.IsPIndependent`; potent arc → `IsPotentArc` (Part IV §6.1). The statement elaborates.
Downstream use: DE_p (5.4, Part IV §9.1), 3 clauses: Z complete, algebraically closed, ultrametric, characteristic p → Mathlib; a defect field of p-degree n → Part IV §7.1, which needs MetricUltraproductsOfNormedRings Layer 3 and Part IV §6.3; not statable at the pins, as the docstring says.

- Source locators: 33 OAI26lib locators in the README, all to one source; the 15 sampled sections were checked in 28 files at commit 25d68c0.
- Library declarations opened at the pins: Mathlib `IsKrasner`, `IsKrasner.of_completeSpace`, `spectralNorm_unique`, `trace_eq_sum_embeddings`, `mapClusterPt_one_atTop_pow`, `mapClusterPt_iff_ultrafilter`, `Matrix.det_vandermonde`, `PowerSeries.rescale`, `FixedPoints.finrank_eq_card`, `IsGalois.fixedField_fixingSubgroup`, `isUltrametricDist_iff_forall_norm_natCast_le_one`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.isPIndependent_option_iff`, `TauCeti.exists_isPIndependent_subset_adjoin_eq`, `TauCeti.isPBasis_empty_iff_perfectRing`. No potent arc in either library.
- Cross-roadmap citations resolved: 55 distinct sections. Part IV: 20, on its board design. Part III: 11, on its board package. Part VI: 6, at #9165 and on its board package. Part II: 3 planned units, in its design plan. MetricUltraproductsOfNormedRings: 6, at #7675. On main: 7. Added by this pull request: 2.
- Automatic checks at this head. Gate: every check passed. Dependency check: "depcheck: 146 roadmaps, 742 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 689413f35e3f". On the copy with `§` restored, the section check gives 88 lines: 85 for Parts III and IV, and 3 that are artefacts of that run's tree lacking the supplier units.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning, and so does DerivedDeRhamCohomology's `Suggested.lean` with the addition. The `#check` types agree clause by clause with README 6.1 and Part IV §6.1, and no binder is lost. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) does not close the theorem.
- Filed text: 19 sections compared, with the filed supplier additions and the end goal; departures: none. The names "Frobenius tower" and "Gauss cylinder" become "Frobenius chain" and "Gauss monomial family" (Conventions). The filed "v∘α_R" is written as α_R∘v, its correct reading. Krasner's lemma in closed-subfield form is stated for every normed field, and the filed nontrivially normed form is stated as following from it.
- Overlap check: read ResolutionInPositiveCharacteristicPartV (#7897), MetricUltraproductsOfNormedRings (#7675), ValuationsOfOrderedFields (#8690), and LocalUniformization and DefectOfValuedFields on main; nothing shared. MetricUltraproductsOfNormedRings owns specialisation of polynomial norms, cited as its §6.4. DefectOfValuedFields owns Krasner's lemma over henselian fields (§4.1); this pull request adds §4.3 to it as a supplier unit.

Source independence: 21 passages compared with 1 source (OAI26lib, its declarations and docstrings in 28 files); none shares wording beyond formulas. Largest share: OAI26lib, 33 of 33 locators (the README cites no other source). Contents compared with OAI26lib's file layout: independent. The layers follow the needs lines: 5.4 needs 4.4 and 5.3, 6.1 needs 5.4, 6.4 needs 6.1, 7.2 needs 6.4 and 7.1, and 7.3 needs 7.2 and 7.4.
Research link: The four headlines are the defect-field, potent-arc and Abhyankar-step statements through which the OpenAI collection (OAI26lib, 2026) reaches log resolution in characteristic p. That resolution statement is the input DivisorClassesOnSurfacesOverFiniteFields names for function-field BSD. This rests on the README and on the closed terms of OAI26lib.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: openai/math, lean/OAI at 25d68c0 (unrefereed) carries all four headlines, whose declarations I opened. Field: valuation theory and algebraic geometry, mathematics. No cited author matches the pull request's author. Lowest rung: Tau Ceti p-bases and unit balls.

## Not verifiable

- Parts II and IV exist only as accepted designs on the board, and Part III as a board package. Their section ids were checked against those READMEs, which may renumber at packaging.
- Ownership against the open pull request #6810 (DefectOfValuedFields) was not checked: no checkout was available. Of #9165, only its DefectOfValuedFields and DerivedDeRhamCohomology READMEs and the section check's reading of Part VI were checked.
- OAI26lib files outside the sample (Unramified/Trace, LogValuation/Refinement, the scale file) were not opened.

## Source issues

- none

## For the human reviewers

- Parts II, III and IV, which most needs lines cite, have no pull request; they are designs or a package on the board. Part VI is draft #9165. This pull request cannot merge before them (R01, C01).
- Licence: `IsPotentArc` in `Suggested.lean` has OAI26lib's name, its argument order (r, a) and its five clauses (see the fields used in GaussCylinder/Reduction.lean). The headline theorem restates `exists_potent_arc_of_residue_rank_lt` (Arcs/RationalPotency.lean). The README records the repository as Apache-2.0.
