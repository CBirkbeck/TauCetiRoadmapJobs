<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41749#issuecomment-8074702558 -->
Review (claude) of 463b1c9

Verdict: needs_changes

**Source independence:** 19 passages compared with 2 sources, none shared beyond statements of a dozen words that the mathematics forces; largest share OAI26lib, 45 of 47 locators; contents compared with OAI26lib's folder layout (a formal library has no table of contents): Layers 1, 3, 4 and 8 each draw on two or more folders: independent.

**Research link:** the headline 9.2 feeds ResolutionInPositiveCharacteristic, whose log resolution statement over perfect fields of positive characteristic is a named input of DivisorClassesOnSurfacesOverFiniteFields (README Summary); statements are those of OpenAI's formal library (2026), with Teissier (2003) for graded rings of valuations. Rests on the README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries every headline. Field: commutative algebra and valuation theory. Personal mathematics: no cited author matches the pull request's author. Fit: the lowest rung stands on Tau Ceti's p-bases and Mathlib's valuations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary's statement of the headline 2.2 is false as written: every element of A is homogeneous for some weight of A

   The Summary is where a reader, and the package's Lean file after it, takes the headline theorems from, and this one says something else than 2.2(b) proves.

   The sentence is: "For J finite, the elements of the pieces of an ℕ^J-grading of A ⊆ K are exactly the elements of A homogeneous for some weight of A." Read as it stands, the weight may depend on the element. Take A = k[s, t] ⊆ k(s, t) graded by bidegree and f = s + t. By the third Check of 2.1 the trivial weight (W = 0 on K^×, lead the identity) is a weight of every A and makes every element homogeneous, so f is homogeneous for some weight of A; by the first Check of 2.2 it lies in no P_d. So the right-hand set is all of A, and the equality fails. What 2.2(b) proves has the quantifiers the other way round: one weight W, and then f lies in some P_d exactly when f ∈ A is homogeneous for W. The sentence also leaves out "with fraction field K", which 2.2(a) and (b) assume and which the route uses to extend the Hahn embedding from A to K; the Summary's own statement of 9.2 has that hypothesis.

   The smallest change, in the third headline bullet of the Summary: "For J finite and A ⊆ K with fraction field K, every ℕ^J-grading (P_d) of A has a weight W of A such that the elements of the P_d are exactly the elements of A homogeneous for W." On the instance above this is true: for W built from χ(a, b) = a + b·√2, lead(s + t) = t ≠ s + t.

**Summary.** The four findings of the first round are all repaired, and the repaired passages, the fifteen sampled targets and the three headline routes hold up under a second adversarial pass. One finding remains, on a single sentence: the Summary's statement of the headline 2.2 is false as written (the trivial weight refutes it) and drops the hypothesis that A has fraction field K. There are five small corrections and three format notes, none blocking.

## Earlier findings, one by one

- **F01 (shared vocabulary stated twice): repaired.** The Conventions now say "Weights and homogeneous elements, tropical bound pairs and common-maximum formulas, Cartier coefficients, Cartier frames … are those of ResolutionInPositiveCharacteristicPartV §§1.1–1.4 and 2.1–2.4", sections 1.5, 2.1, 3.1, 3.2, 7.1–7.4, 8.1, 8.4 and 9.1 open with the citation, and the contracts have `### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV`. I opened that roadmap at the head of roadmap pull request 7897 and compared each cited section with what the citing section says it proves (the table below, rows 1.5, 2.1, 3.1, 7.2, 7.3, 8.1, 8.4, 9.1): each exists and states what is used. No `*Needs:*` line of that roadmap names this one, so the direction makes no cycle.
- **F02 (p-bases of rings planned twice): repaired.** "Added at the end of Layer 0, as §0.28, *p-bases of rings*, for the p-bases of rings of §0.27." The definition, the Cartier coefficients, the last sentence of (e) and three parts of (g) are now citations of DerivedDeRhamCohomology §0.27, which I read at the head of roadmap pull request 7897 (its clauses (a), (b), (c) are as the contract describes them).
- **F03 (uniqueness of a weight): repaired.** "Two weights of A with the same components on A have the same W and the same lead, and the same component g_d for every g ∈ K and every d ∈ 𝕍 that is not negatively infinite", now under "Let A have fraction field K". I redid the recursion and the counterexample (row 2.1 below).
- **F04 (two filed statements narrowed): repaired.** 4.5 reads "x a finite p-basis of K with homogeneous entries and q homogeneous … with W(0) read as 0", and the planned DefectOfValuedFields §8.5 reads "(a) If trdeg(F/k) is finite, V is without transcendence defect (§8.1) exactly when trdeg_k gr_v F = trdeg_k F".

The eight small corrections and three format notes of the first round are applied, except C01 of that round, which no design can settle (it is C01 below).

## C01 — Two open texts add a §5.7 to LocalFieldsRamificationPartII

ValuationsOfOrderedFields, at the head of roadmap pull request 8690, cites a LocalFieldsRamificationPartII §5.7 on overrings of a valuation ring and convex subgroups of its value group, from its Layer 2 and in its supplier contracts, a section that pull request adds; this design expects §5.7 for *graded rings of valuations*. The second to merge renumbers its addition and its citations.

## C02 — The planned DerivedDeRhamCohomology §0.28 stands on a section that only an open pull request defines

§0.27 is not on main (Layer 0 ends at §0.26 there); roadmap pull request 7897 adds it together with ResolutionInPositiveCharacteristicPartV. The dependency is sound, since this roadmap already needs that roadmap, but nothing a reader of the package will see says that §0.28 cannot be written before §0.27 exists: applied to main as it is, the unit would take the id 0.27 and refer to itself. The package's description should name that pull request as a dependency of the addition, and the README's entry under *Sections added to suppliers* could say "after §0.27, which ResolutionInPositiveCharacteristicPartV adds".

## C03 — "LogVolumesOfLabelledMatrices" is not the name of a roadmap

The last Boundaries bullet of Scope and ownership names LogVolumesOfLabelledMatrices. The roadmap in the merge order is LogVolumesOfLabelledMatricesAndTheirModels (with a Part II); no roadmap carries the shorter name, so a search for it finds nothing. Use the full name.

## C04 — The statement added in 7.2 holds by unfolding the definition

"The depth of a centred x equals −x(f) for some mark f" is the fact that a maximum over the finite nonempty set M is attained, as its one-line route says, so as a target it asks an implementer for nothing. If it is kept as a remark for 8.3, say so in a sentence rather than under "Prove further".

## C05 — 7.3 letters the clauses of ResolutionInPositiveCharacteristicPartV §1.4 differently from that section

That section has (a) log valuation, (b) tilt_x ≤ W on A, (c) the gap W(f) < tilt_x(g), (d) the bound from generators. 7.3 recalls its first three clauses as "(a)" and "(b)", calls its own new statement "(c)", and proves it "by (b)"; 7.4 and the contract then cite "§1.4(d)" in that section's lettering. A reader who follows "(b)" or "(c)" into §1.4 lands on the wrong clause. Recall the clauses under their letters there (§1.4(a)–(c)), and give the new statement a label that §1.4 does not use.

## N01 — 3.1 describes the Cartier coefficients as coordinates in `TauCeti.IsPBasis.basis`; ResolutionInPositiveCharacteristicPartV §2.1, which it cites for them, uses `TauCeti.IsPBasis.fintypeBasis`. Both exist in TauCeti/FieldTheory/Frobenius/PBasis.lean; name the one the cited definition uses.

## N02 — The Summary calls DivisorClassesOnSurfacesOverFiniteFields "the planned roadmap"; it is an open roadmap (pull request 8015), and its §10.6 states the two inputs. "The roadmap" suffices.

## N03 — In the planned LocalFieldsRamificationPartII section, clause (c), Teissier's Proposition 3.5 is cited after the formula over k. The proposition computes the transcendence degree of the graded ring of a local domain over that domain's residue field; it gives the first equality (over κ_v, with the valuation ring as the domain) and the second follows by additivity. Placing the citation after "is the rational rank of Γ_v" would say so.

## Questions for the author

- ResolutionInPositiveCharacteristicPartV says in its Scope that "ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartIV own the statement of the simultaneous refinement". This design states it (6.2) and claims it in its Scope, as the filed text of board issue 40703 (§4) has it, and the triage of Part III reads the same way. I take the sentence in Part V to be the one that is off; is that the intention?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, headline 2.2 | k[s, t], f = s + t, trivial weight | lead f = f for the trivial weight; f in no P_d | false as worded | R01 |
| 1.2 (sample) | L = {0}, U = {1/m}; ℤ² lex | germ of (1/m) lies between; a·ε + b·ε² > 0 iff a > 0 or a = 0 < b | holds; source has countable L, U and `[Countable G]` | none |
| 1.3 | O = k[t]_(t); O = K | x = −ε·ord_t, x(1/t) = ε > 0; trivial group gives x = 0 | holds | none |
| 1.4 | u = deg, v = (1, 1/2) on k[s, t] | r = 1 < 2; class of s ↦ v-symbol since v ≤ u; v(t) = 1/2 ≠ 1 | holds | none |
| 1.5 (changed) | x², P = {id}; entry (0, 1), Y ≠ ∅; minima | φ(2) = 4 ≠ 2·φ(1) = 2; f ≤ f′ invariant excludes (0, −1); min(f, h) = −max(−f, −h) on coincident pairs | holds; restriction to Y′ ⊆ Y is weakening | none |
| 2.1 uniqueness (changed) | b·g = a, E = W(b); k[t] with λ; A = k | a_d = Σ_e b_e·g_(d−e); from d ≥ r at most (W(g) − r)/min(E − e) + 1 steps; (c·tⁿ·g)′_(−ω+r): both sides c·t^r·λ(t^(n−r)g); (1/(1+t))′_(−ω) = 1 ≠ 0 | holds with both hypotheses | none |
| 2.1 API | f, g homogeneous of degree d | (f + g)_e = 0 for e ≠ d, so W(f + g) = d and lead = f + g | holds | none |
| 2.2 (headline) | M = 0; χ(a, b) = a + b; M = ℕ^(ℝ) | trivial weight; s + t homogeneous, in no P_d; rank = continuum, so the non-strict lemma is the one needed | (a)–(c) hold | R01 (Summary only) |
| 2.3 (sample) | k[t], m = {t²} | G = {1, t, t²}; k[t²] ≠ k[t] | holds; source: `[Algebra.FiniteType k A]`, m ⊆ s, 1 ∈ s | none |
| 3.1 (sample) | n = 0; k[t]; cusp, p = 2 | C_∅(f) = f^(1/p); C_0(t²) = t ∉ A; t²·t^j ∈ A | holds; the source's frame has no fraction-field clause, the design's (Part V's) does | none |
| 3.3 | (t); (t, 1 + t) for −ord_t | a relation Σ γ_e^p·ξ^e = 0 in one degree lifts to a sum of value below its terms; symbol of 1 + t is 1 = 1^p | holds | none |
| 3.4 | x = (t): y = (1 + t), (t^(p+1)); x = (1 + t), y = (t) | λ = −1; −p − 1 + (p + 1) = 0; 1 | holds; constant N(p − 1) as in the source | none |
| 3.6 (sample) | cusp, a = t² + t³, q = t³k[t] ∩ A | (t² + t³)·t^j ∈ A; components t², t³; t² ∉ q | holds; source: a ∈ A, q an ideal of A | none |
| 4.1 (sample) | Taylor shift on k[t] | deg σ_j f ≤ deg f − j; cost 2 fails at σ_1(t) = 1: 0 + 2 > 1; σ_j(t^p) = 0 for 0 < j < p | holds; cutoff matches `HasCutoff` (b_0, …, b_N, j > N) | none |
| 4.2 | δ-bound; cusp shift by 1 and by t^8 | δ(C_e g) ≤ ⌈a/p⌉ + 1; r ≥ 1: p·2pr ≤ 2pj as pr ≤ j; coefficient of T² is t^(−4) ∉ A, then t^(2+10m) ∈ A | holds | none |
| 4.3 | σ(t) = t + t²T; x = (1 + t), p = 2 | −2 + 1 = −1; σ_1(t) = t gives 0 > −1 | holds | none |
| 4.4 (sample) | shift of t by t²; of 1 + t by t | −1 ≤ −2 + 1 + 0; needs c ≥ 1 but contracts only for c ≤ 0 | holds; source gives bound card·b | none |
| 4.5 (sample, changed) | q = 1; q = 1 + t; q = 0; u = t + t², p odd | degree 1 = W(t) − W(1); σ_1(t) = 1 + t; σ_j = 0 for j ≥ 1; σ_1(t) = 1/(1 + 2t), lead = 1/(2t) | holds; source has only `W.Homogeneous q` | none |
| 4.6 (sample) | words (1, 2) and (1, 1)(1, 1) on t², p = 2 | σ_2(t²) = 1, value 2; σ_1σ_1(t²) = 0, value ⊥ | holds | none |
| 4.7 | t^a; R = 1 | a′_u of degree cost(u) − cost(w); −R·deg w ≤ −R·deg u; values a − deg w | holds | none |
| 5.1 (sample) | Taylor shift, cost c; ι = ∅ | M(f) = max(1, c)·deg f: σ_a f = leading coefficient, value a·c; empty word a | holds; source: `[Finite ι]`, fraction ring for (ii), (iii) | none |
| 5.2 | X = [0, ∞), c(x) = x | max of (1, max(1, x)) and (x, x) is (max(1, x), max(1, x)) | holds | none |
| 5.3 (sample) | frames (t, t), (t, 1), c = 2 | μ(t) = g(t) = 2, m(t) = 1 | holds; hypotheses as `exists_finite_adaptedPairs_of_orbitOn` | none |
| 6.1 (sample) | ι = ∅; L = {t}, g = 2·deg | entry itself; g(t) = 2 ≠ 1; cutoff holds with N = max deg | holds | none |
| 6.2 (sample) | X = ∅; trivial valuation | Z = ∅; 0 ≤ 0 on nonzero p-sums | instances hold; hypotheses equal those of `exists_refinement` | none |
| 7.2 (changed) | k[t], M = {t} | depth(−ε·ord_t) = ε | holds; cited clauses are Part V §1.3(a)–(c) | C04 |
| 7.3 (sample, changed) | tilt_x ≤ g ≤ W, f ≠ lead f | g(f − lead f) ≤ W(f − lead f) < tilt_x(f) ≤ g(f); 1 + x(1 + t) = 1 > 1 − ε | holds | C05 |
| 8.1 (sample) | tilt family on k[t] | tilt_x = (1 − depth)·deg on K; r_x(f) = −deg f·depth; frame (t, 1) adapted | holds | none |
| 8.2 | cusp, depth 0 and depth 2ε | x(t) = 0 gives tilt(t²) = 2; homogeneous denominators are c·t^m, m ≥ 2 | holds | none |
| 8.3 (headline) | mark gap; step 3; cutoff of step 4 | word of degree ≥ 1: value ≤ W(f) − deg(w)·depth; m(x)(x_i) ≥ W(d^(2p)) + c = W(x_i); v ≥ m(x) on A gives v(c) = 0, then 7.4 | route closes from the cited sections | none |
| 8.4 (sample) | f of degree a on the line | r_x(f) = a·x(t) = x(t^a) − x(1) | holds; cited as Part V §2.4(b) | none |
| 9.1, 9.2 (headline) | M = {1}; cusp; J = ∅ | S = {1}; I = a; trivial weight | hold given SR_k, RC_k | none |
| planned SQE §3.5 | H ≤ G; L = {0} | quantifier elimination makes the map on H elementary; δ·|e(g)| < b | holds | none |
| planned DDR §0.28 | empty family; q in (e), (g) | c ↦ c^p injective is reducedness; k[x]/(x²): 1 > 0, no p-basis | holds | C02 |
| planned DVF §§2.7, 8.5 | trivial valuation; converse of (b) | any p-basis; p^n ≤ p^(rr Γ + trdeg κ) ≤ p^n | holds | none |

## Verified sound

- Sources: the fifteen sampled targets, each read against the formal library at commit 25d68c0, in these files, fetched from the repository of its author: VF/Ultrapower.lean and VF/Embedding.lean (`realizes_countable_cut`, `exists_embedding`, `exists_infinitesimal_embedding`); G/Weight/HahnEmbedding.lean (`exists_of_multigrading`, `exists_homogeneous_generators`); FR/PBasis.lean, S/CartierFrame/Basic.lean, Denominators.lean; G/Weight/BasisShift.lean (`orthogonalPMonomials_of_homogeneous`, `exists_homogeneous_denominator`, `gradedMotion_of_shift`); G/Weight/Motion.lean; S/FormalMotion/Basic.lean, Cutoff.lean, FractionField.lean (`contracts_of_frac`), Word.lean, Orbit.lean, OrbitFamily.lean, Rescaling.lean; S/CartierFrame/Contraction.lean (`contracts_shift_of_orthogonalPMonomials`, `logVolumeBound_of_shift`), Jacobian.lean, OrbitTransfer.lean; S/Extension.lean (`ExtensionData`, `Refines`, `exists_refinement`); G/MarkedAlgebra/Tilt.lean (`valuation_lead_of_bounds`, `le_weight`); G/ValuationFamily/Basic.lean, IdealValues.lean; G/HomogeneousGenerators.lean. Every declaration named exists, with the hypotheses the README states. Tei03 §2.3 and Proposition 3.5 are where the manifest puts them. No locator was flagged as unverified by the author.
- Library names at the pins, opened: `Module.Free.exists_linearMap_injective_of_lift_rank_lt` and `…_of_linearIndependent_of_lift_rank_le` (Mathlib/LinearAlgebra/Dimension/Free.lean), `Real.rank_rat_real`, `Hyperreal`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, the field instance of Hahn series (Mathlib/RingTheory/HahnSeries/Summable.lean), `Filter.hyperfilter`; `TauCeti.IsPBasis.kaehlerBasis`, `derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (TauCeti/RingTheory/Kaehler/PBasis.lean), `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal` (TauCeti/RingTheory/Valuation/Center.lean), `TauCeti.IsPBasis.coordDerivation`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.basis`.
- Supplier citations resolved as each supplier is now: ResolutionInPositiveCharacteristicPartV §§1.1–1.4, 2.1–2.4, 7.4 and DerivedDeRhamCohomology §0.27 (head of roadmap pull request 7897); ResolutionInPositiveCharacteristic §§3.3, 4.1, 4.2 with the Checks 7.1 cites (head of roadmap pull request 7690); on main LocalFieldsRamificationPartII §5.3, SaturationAndQuantifierElimination §§0.2, 0.4, 3.1, 3.2, DerivedDeRhamCohomology §0.23, DefectOfValuedFields §§0.3, 2.5, 8.1, JetSchemesAndArcSpaces §0.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, LocalUniformization §§0.1, 1.2, NashBlowups §§5.1–5.3, EnhancedDerivedSheaves §E1.6, ClassicalAdicEtaleCohomology §5.3; ValuationsOfOrderedFields §4.2 (head of roadmap pull request 8690). All found, and those on `*Needs:*` lines state what is used.
- Planned additions (5 entries): each supplier is on main, each `section` is a layer heading the supplier has (the layers end at 5.6, 3.4, 0.26, 2.6 and 8.4 on main), every `gap:` prerequisite of the plan is declared, and no roadmap, Mathlib or Tau Ceti states any of them (searched by object: the graded ring of a valuation, Gauss valuations on monoid algebras, valuation p-bases beyond the height-one notion of PadicDifferentialEquationsAndRigidCohomology §RD.0.48, countable ordered groups in saturated ones, p-bases of rings beyond §0.27). The entry for DefectOfValuedFields §8.5 serves no target of this roadmap; it carries two filed clauses, and the plan says so.
- Principles: no gap token, no "must provide", no machine path, no pull-request number, no algorithm, no copied passage in the README; the layers follow the dependencies and mix the library's folders. A design has no `Suggested.lean`; this lane does not elaborate.
- Dependency check: `candidate: ResolutionInPositiveCharacteristicPartII is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)`; `note: supplier ResolutionInPositiveCharacteristicPartV of ResolutionInPositiveCharacteristicPartII is not in the merge order; it must be inserted before ResolutionInPositiveCharacteristicPartII`; `depcheck: 138 roadmaps, 682 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)`; `sections: 0 finding(s) against ef641917ab37`.
- Overlap check: read ResolutionInPositiveCharacteristicPartV, ValuationsOfOrderedFields, ResolutionInPositiveCharacteristic, DefectOfValuedFields, LocalUniformization (the cited sections) and MetricUltraproductsOfNormedRings (its uses of valuation p-bases, which cite PadicDifferentialEquationsAndRigidCohomology §RD.0.48); the vocabulary of Part V's Layers 1 and 2 and RC_k: owner ResolutionInPositiveCharacteristicPartV, cited here; p-bases of rings: DerivedDeRhamCohomology §0.27 with the further clauses planned as §0.28; countable cuts of `Hyperreal` in sequence form: ValuationsOfOrderedFields §4.2, compared in Scope; the statement SR_k: this roadmap (see the question above); nothing else shared.
- Downstream use: 9.2 (SR_k and RC_k imply GAR_k), 9 clauses: k perfect of prime characteristic → Mathlib; A finitely generated with fraction field K → Mathlib; ℕ^J-grading and finite homogeneous span → ResolutionInPositiveCharacteristic §4.1; smooth off, resolves → §3.3; GAR_k → §4.2; SR_k → 6.2 over 6.1, 4.1, 3.1, 3.2, 1.5; RC_k → 9.1, the statement of ResolutionInPositiveCharacteristicPartV §7.4 over its §§1.2, 2.3; weight of the grading → 2.2(b); marked algebra from the span → 2.3, 7.1.
- Downstream use: 8.3 (finite frame cover given SR_k), 5 clauses: marked algebra → Part V §1.2; valuation family and finite cover → Part V §2.3; SR_k → 6.2; frames at depth 0 → 8.2; orbit family and its transfer → 5.1–5.3. The cover 8.3 produces is in the terms of Part V §2.3, so it meets the hypothesis of that roadmap's §7.4.
- Filed text: 11 sections compared (§§1–11 of board issue 40703, with its four additions and its end goal); departures: none. Carried as citations of ResolutionInPositiveCharacteristicPartV: §§1(a), 2, 3, 8, 9; the two rows marked corrected in the repair's report (F03, F04) agree with those findings.
- Source independence: 19 passages compared with 2 sources, none shared beyond statements of a dozen words that the mathematics forces; largest share OAI26lib, 45 of 47 locators; contents compared with OAI26lib's folder layout (a formal library has no table of contents): Layers 1, 3, 4 and 8 each draw on two or more folders: independent.
- Research link: the headline 9.2 feeds ResolutionInPositiveCharacteristic, whose log resolution statement over perfect fields of positive characteristic is a named input of DivisorClassesOnSurfacesOverFiniteFields (README Summary); statements are those of OpenAI's formal library (2026), with Teissier (2003) for graded rings of valuations. Rests on the README and OAI26lib.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries every headline. Field: commutative algebra and valuation theory. Personal mathematics: no cited author matches the pull request's author. Fit: the lowest rung stands on Tau Ceti's p-bases and Mathlib's valuations.

## Not verifiable

- The routes marked outline (2.2, 2.3, 5.1(ii), 5.3) were read for consistency with their statements and against the signatures of the library's declarations, not step by step against its proofs.
- That the formal library proves SR_k, RC_k and the graded affine theorem was checked on signatures only; nothing was built.
- Elaboration: not available in this lane, and a design has no Lean file.
- Automatic checks set aside as false positives: the three leads "cited sections found nowhere" (SaturationAndQuantifierElimination §3.5, DerivedDeRhamCohomology §0.28, DefectOfValuedFields §8.5) are sections this design plans to add; the two leads "only an open revision defines" are real and are C01 and C02.

## Source issues

- none

## For the human reviewers

- Ownership: the filed text of board issue 40703 has Part V building on this roadmap; the repair made ResolutionInPositiveCharacteristicPartV (roadmap pull request 7897) the owner of the shared vocabulary and a supplier here. That pull request must merge first.
- Decision 1 was applied by source: OAI26lib carries every headline. The subject is resolution of singularities in positive characteristic; whether the decision's wording covers it is the maintainers' reading.
- Licence: `sources.toml` records OAI26lib with `licence_class = "author-page"` for a raw.githubusercontent.com address of the repository openai/math; the filed text reports Apache-2.0 with an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "463b1c91def43b674d38ba0d2bf15f3e942336cf", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
