<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41749#issuecomment-8068904709 -->
Review (claude) of c1bd49c

Verdict: needs_changes

**Source independence:** 17 passages compared with 2 sources, none shared; largest share OAI26lib, about 44 of 46 locators; contents compared with OAI26lib's folder layout (a formal library has no table of contents): Layers 1, 3, 4 and 8 each draw on two or more folders: independent.

**Research link:** the headline 9.2 feeds ResolutionInPositiveCharacteristic, whose log resolution statement over perfect fields of positive characteristic is a named input of DivisorClassesOnSurfacesOverFiniteFields (README Summary); statements are those of OpenAI's formal library (2026), with Teissier (2003) for graded rings of valuations. Rests on the README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries every headline. Field: commutative algebra and valuation theory. Personal mathematics: no cited author matches the pull request's author. Fit: the lowest rung stands on Tau Ceti's p-bases and Mathlib's valuations.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Weights, marked algebras, centred valuations, tilts, Cartier frames, tropical bound pairs, valuation families, ideal values and RC_k are stated here and, as its own targets, in the open pull request of ResolutionInPositiveCharacteristicPartV

   An implementer would find two definitions of each carrier, in two roadmaps that each list the other as a downstream consumer, and the statement RC_k of 9.1 could not be discharged by the theorem meant to prove it: that theorem is stated over the other copy of `MarkedAlgebra` and of the finite cover.

   How I know. The README of ResolutionInPositiveCharacteristicPartV at the head of roadmap pull request 7897 (`TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md`) states, with proposed Lean names: weights in its §1.1 (line 61, the same three data and five conditions as 2.1 here); marked algebras and resolving centres in §1.2 (7.1 here); centred valuations, depth, parameters and domination in §1.3 (7.2 here, and the content of 1.3(b)); tilts and the bound from generators in §1.4 (7.3 and 7.4 here); Cartier coefficients, Cartier frames, orthogonality and adapted pairs in §2.1 (the definitions of 3.1 and 3.2 here); tropical bound pairs and common-maximum formulas in §2.2 (the definition of 1.5 here); valuation families, residual values and finite covers in §2.3 (8.1 here); lists, shared maxima and the theorem that common-maximum formulas give ideal values in §2.4 (line 372; 8.4 here, a headline of this design); and the resolving-centre statement in §7.4 (line 1188; RC_k of 9.1 here). Its Scope and ownership lists "the vocabulary of Layers 1 and 2, which it shares with ResolutionInPositiveCharacteristicPartII" among the things it owns (line 1231), and its Downstream consumers names this roadmap as the consumer of its §7.4. This design's Scope and ownership (line 783) claims the same objects ("This roadmap owns weights of multigradings; Cartier frames …; marked algebras, centred valuations, depth, parameters and tilts; valuation families, finite covers, lists and ideal values; the statement RC_k"), and its Downstream consumers (line 777) says Part V "works with" them. Neither text cites the other for any of them. The same README of Part V also says that Parts III and IV own the statement of simultaneous refinement, which this design states as 6.2.

   The two texts are close but not identical, which is what a second copy costs: Part V §1.3(c) proves domination for every K of finite transcendence degree, where 7.2(ii) assumes K essentially of finite type; Part V §2.1 asks a Cartier frame's algebra to have fraction field K, 3.1 does not; Part V §2.3 writes the formula clause for nonzero f and h, 8.1 reads the value at 0 as 0 (the same relation, since (0, 0) is a generator).

   The smallest change. What an open roadmap pull request already states is cited, not restated, and Part V's pull request needs nothing from this roadmap, so it can stand before it. Keep the section numbers 1.5, 2.1, 3.1, 3.2, 7.1–7.4, 8.1, 8.4 and 9.1, and in each replace the duplicated definition or statement by a citation of the Part V section named above, keeping here only what Part V does not state (for instance the substitution and closure clauses 1.5(a), (b); the API of 2.1 on subspaces and leading parts of sums; the denominator API of 3.1; the orthogonality API of 3.2; 7.2(o); RC_k as the name of Part V §7.4). Add `### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV` to the supplier contracts and the plan's suppliers, move Part V out of the consumers, and reconcile the three differences above. The filed text of board issue 40703 has the opposite direction in one sentence ("Part V builds on §§1(a), 2, 3 and 8"); if the author keeps ownership here instead, then the Part V pull request must turn its Layers 1 and 2 and its §7.4 hypothesis into citations of this roadmap before either is accepted, and this design's Scope must say so. Either way one text changes; which, is the author's decision (see the questions below), and the rule on filed statements already stated elsewhere lets them be carried as citations.

2. **F02** (P2) The planned section "p-bases of rings" for DerivedDeRhamCohomology Layer 0 restates the section that the pull request of ResolutionInPositiveCharacteristicPartV adds to the same layer under the same number

   Two sections of one supplier layer would define p-independent, p-spanning and p-basis families of a ring and their Cartier coefficients, and the id §0.27 that this design's Conventions (line 31) and its DefectOfValuedFields §8.5 needs line (line 887) expect is already taken.

   How I know. At the head of roadmap pull request 7897, `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` has `### 0.27 p-bases of local rings and regularity over a perfect field` (line 409): the same definition through the map (c_e) ↦ Σ c_e^p·x^e, the Cartier coefficients with c_e(a^p·r) = a·c_e(r), and three statements: a ring with a p-basis is formally smooth over every perfect ring (the last sentence of clause (e) here); members of a p-basis in the maximal ideal are part of a regular system of parameters, the derivation count embdim R + trdeg_k κ, and "a p-spanning family with at most trdeg_k R members is a p-basis and R is regular" (parts of clause (g) here). The README of Part V says of this roadmap that it owns "the further clauses of its addition on p-bases of rings" (line 1241). DerivedDeRhamCohomology on main ends its Layer 0 at §0.26.

   The smallest change. In the plan's entry `ddr-p-bases-of-rings` and in the README's entry under `### From TauCetiRoadmap.DerivedDeRhamCohomology`, cite DerivedDeRhamCohomology §0.27 for the definition, the Cartier coefficients and the three statements it has, and plan as the new section only the further clauses ((a)–(d), the rest of (e), (f), and what (g) adds), under the next free id; make the citations at lines 31 and 887 follow. This makes that pull request a dependency, to be named in the description.

3. **F03** (P2) The uniqueness bullet of 2.1 is false: two weights of A with the same components on A can differ on K

   A reader would take a weight to be determined by its restriction to A and might identify two weights by comparing them on A; the components of elements outside A at infinitely negative degrees are not determined.

   How I know. Take A = k[t] ⊆ K = k(t) with the degree weight of the Checks: W = deg, lead the leading term at infinity, f_d the term of degree d of the expansion in t⁻¹ for d ∈ ℤ and 0 otherwise. Let ω ∈ 𝕍 be positive infinite and λ : K → K any k-linear map vanishing on k[t, t⁻¹] with λ(1/(1 + t)) = 1 (it exists: k[t, t⁻¹] is a proper k-subspace). Put f′_d = f_d + t^r·λ(t^(−r)·f) for d = −ω + r, r ∈ ℤ, and f′_d = f_d otherwise. Every axiom of 2.1 holds for (W, lead, f′): the new term vanishes on A and on every lead f = c·tⁿ; W(f) is real, so f′_(W(f)) = f_(W(f)) and no d = −ω + r exceeds W(f); and (c·tⁿ·g)′_d = c·tⁿ·g′_(d − n), because t^r·λ(t^(n−r)·g) = tⁿ·t^(r−n)·λ(t^(−(r−n))·g). The two weights have the same W, the same lead and the same components on A, but (1/(1 + t))′_(−ω) = 1 ≠ 0 = (1/(1 + t))_(−ω). The route's sentence "each degree after finitely many steps because the weights of the components of b are real" is where it fails: from d = −ω the recursion climbs by real steps and never reaches W(b⁻¹). The formal library has no such statement (OAI26lib, G/Weight/Basic.lean: the structure `Weight` and its lemmas, lines 36–224).

   The smallest change, in the bullet at line 157: "Two weights of A with the same components on A have the same W, the same lead, and the same components f_d for every d that is not negatively infinite" (the recursion then ends, as the bullet argues). On the example above this is true: the two weights differ only at degrees −ω + r.

4. **F04** (P2) Two filed statements are carried with a hypothesis the filed text does not have

   The filed text is the specification, and both narrowings drop cases it covers.

   In 4.5 (line 386) the theorem asks "q ≠ 0 homogeneous". The filed §6(b) of board issue 40703 says "q is homogeneous", and the declaration it cites has no such hypothesis (OAI26lib, G/Weight/BasisShift.lean, `gradedMotion_of_shift`, lines 157–161: `hq : W.Homogeneous q` only). The case q = 0 is true and is the degenerate one: 0 is homogeneous, the shift fixes every x_l, so by uniqueness of the lift through a p-basis it is the constant map and σ_j = 0 for j ≥ 1. The smallest change: delete "≠ 0" and read W(0) as 0 in the degree, as 7.2 and 8.1 already do.

   In the planned DefectOfValuedFields §8.5 (line 880), clause (a) stands under "Let F/k be a function field". The filed clause (in the addition to LocalFieldsRamificationPartII, clause (c)) is for every field K ⊇ k with trdeg(K/k) finite, and DefectOfValuedFields §8.1 on main defines "without transcendence defect" for every extension of finite transcendence degree. An instance the filed clause covers and (a) does not: an algebraic closure of k(t) with a prolongation of the t-adic valuation (transcendence degree 1, not finitely generated, value group ℚ of rational rank 1). The smallest change: state (a) for a field F ⊇ k of finite transcendence degree and keep "function field" for (b), in the README and in the plan's entry. (That (a) moved from LocalFieldsRamificationPartII to DefectOfValuedFields is forced by the order of the two suppliers and is no departure.)

**Summary.** The design is mathematically careful and its fifteen sampled locators all hold, but it needs changes on four points. Eleven of its sections, and one of its planned supplier sections, state what the open roadmap pull request for ResolutionInPositiveCharacteristicPartV already states and claims as its own, so the shared objects have two owners (R01, R02). One API bullet of 2.1, the uniqueness of a weight, is false as written (R03). Two filed statements are carried with a hypothesis the filed text does not have (R04). There are eight small corrections and three format notes, none blocking.

## C01 — The expected id LocalFieldsRamificationPartII §5.7 is taken at an open head

Roadmap pull request 8690 adds `**5.7 Overrings and convex subgroups.**` to Layer 5 of LocalFieldsRamificationPartII (line 1385 of that README at its head), a different statement. The second to merge renumbers its addition and its citations; here those are lines 29, 822, 873, 878, 882 and 885.

## C02 — Nine examples use a one-element p-basis of k(t), or a two-element one of k(s, t), without saying that k is perfect

Over k = 𝔽₂(u) the field k(t) has degree 4 over its squares, so (t³), (t) and (1 + t) are not p-bases and ((t³), t²) is no Cartier frame. The second Check of 3.1 says "with k perfect"; the third Check of 3.1 (line 228), the Checks of 3.4, 3.5, 3.6, 4.3, 4.4, 5.3 and "Covered" in 8.1, and the worked example of the cusp do not, and the layer headers assume only p prime. Add "k perfect" (and "of characteristic p" in 8.1) to each, or once in the Examples conventions.

## C03 — The Check "Negation is only for coincident pairs" of 1.5 needs Y nonempty

For Y = ∅ the weakening rule derives every pair from (0, 0), so (0, −1) is derived and "every derived pair has f ≤ f′ on Y" tells nothing (line 126). Say "for Y nonempty".

## C04 — The Mathlib lemma cited for 2.2 does not cover the boundary case of 2.2(c)

`Module.Free.exists_linearMap_injective_of_lift_rank_lt` (Mathlib/LinearAlgebra/Dimension/Free.lean) asks a strict inequality of ranks. For the finitely supported functions ℝ → ℕ, which (c) names (|J| ≤ |ℝ|), the rank of the divisible hull equals `Real.rank_rat_real`, the continuum. Cite `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le` (same file) with a ℚ-basis of ℝ for (c); the cited lemma suffices for (b).

## C05 — The paragraph "Moved down here from ResolutionInPositiveCharacteristicPartIII" points at sections no README has

"its §1", "its §10(ii)", "its §6", "its §7(i)", "its §16" (line 785) are numbers of a text that exists only as a filed target on the board; a reader of the repository cannot follow them, and "moved down" narrates. Name the notions and say that ResolutionInPositiveCharacteristicPartIII uses them at this generality, without its section numbers.

## C06 — The plan entry `dvf-valuation-p-bases` plans two sections in two layers under one slug

Its `section` reads "Layer 2: defectless fields; and Layer 8: …", which is no layer heading of DefectOfValuedFields, and the package records one addition, with one layer, per slug. Split it into two entries (§2.7 in Layer 2, needed by 3.3; §8.5 in Layer 8), each with its own `gap:` prerequisite.

## C07 — 1.2(b) is close to a statement of ValuationsOfOrderedFields at its open head, and says nothing of it

ValuationsOfOrderedFields §4.2(a), (b) (roadmap pull request 8690) proves for Mathlib's `Hyperreal` that an increasing and a decreasing sequence with a_n < b_m have an element strictly between; 1.2(b) is the same fact for two countable sets, obtained here as an instance of the planned SaturationAndQuantifierElimination section. One sentence in Scope and ownership saying how the two compare would spare a reader the search; 1.2(b) itself asks an implementer for nothing beyond that instance.

## C08 — The manifest's note that two files were not read is out of date

`sources.toml` says of OAI26lib that S/Extension.lean and S/CartierFrame/Jacobian.lean were not accepted by the sources service. Both texts are readable now and I checked the names cited from them (below); the `version_note` can drop the exception.

## N01 — "Route (outline, the Lean's)" in 5.3 and 8.4 leaves "the Lean's" without a referent; "following OAI26lib" says it.

## N02 — Three library facts are used unnamed: the prime of 8.2 step 5 is Tau Ceti `Valuation.centerIdeal` with `Valuation.isPrime_centerIdeal` (TauCeti/RingTheory/Valuation/Center.lean), and for a field the facts that 3.4 and 5.3 take from *p-bases of rings* (b) are `TauCeti.IsPBasis.derivationEquiv` and `TauCeti.IsPBasis.kaehlerBasis` (TauCeti/RingTheory/Kaehler/PBasis.lean).

## N03 — The Characteristic paragraph of the Conventions lists neither 6.2 (perfect k) nor the frames of 8.1; and the contract for LocalUniformization §0.1 says "every local subring of a field", where that section says "every local domain with fraction field K" (the use in 7.2 satisfies it, since R ⊇ A).

## Questions for the author

- Which roadmap is to own the shared vocabulary of R01? The filed text has Part V building on this roadmap; the Part V pull request has it the other way and is self-contained. I could not settle this from the files.
- Part V §1.3 reaches domination through Mathlib's Hahn embedding and needs no saturation. If 7.2(ii) becomes a citation of it, is 1.2(c) still used by a statement of this roadmap, or only by ResolutionInPositiveCharacteristicPartIII?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | ℚ(t), A = ℤ[t], p-adic | v ≤ 0 on ℤ[t], v(p) = −1; (c): v(c) ≤ w(c) = 0 and v(c⁻¹) ≤ 0 | holds; k ⊆ A needed | none |
| 1.4 | k[s, t], u = deg, v = (1, 1/2); kernel argument | v ≤ u, r = 1 < 2 = trdeg gr_u, v(t) = 1/2 ≠ 1; a kernel element gives a relation with constant term c₀ ≠ 0 mapping to 0 | holds; t a unit of B so u(t) ≠ ⊥ | none |
| 1.5 | x² with P = {id}; entry (0, 1); Y = ∅ | φ(2) = 4 ≠ 2 = 2φ(1); f ≤ f′ invariant; with Y = ∅ every pair is derived | holds for Y ≠ ∅ | C03 |
| 2.1 uniqueness | k[t], f′_(−ω+r) = f_d + t^r·λ(t^(−r)f) | all axioms hold; (1/(1+t))′_(−ω) = 1 ≠ 0 | false | R03 |
| 2.1 other API | h = f − lead f | h_d = 0 for d ≥ W(f), so W(h) < W(f); f_e ≠ 0 gives W(f_e) = e | holds | none |
| 2.2 (headline) | χ = a + b√2; χ = a + b; J = ∅; M = ℕ^(ℝ) | W(s+t) = √2, lead t; s+t homogeneous in no P_d; trivial weight; rank = continuum, not < | holds | C04 |
| 3.1 | n = 0; k[t]; cusp p = 2; k = 𝔽₂(u) | C_∅ = f^(1/p); C_0(t²) = t ∉ A, t²·t^j ∈ A; [k(t) : k(t)²] = 4 | holds for k perfect | C02 |
| 3.2 | p = 2, −ord_t, (t), (1+t), the tuple (0) | parities −2a and −2b − 1 differ; g(t) = −1 < 0; (0) is orthogonal, 3.3 excludes it by "nonzero" | holds | none |
| 3.3 | −ord_t on k(t); pair (t, 1+t) | gr = k[τ, τ⁻¹]; symbols (τ, 1): 1·1 − 1 = 0 | holds | none |
| 3.4 | x = (t): y = (1+t), (t^(p+1)); x = (1+t), y = (t); (i) | λ = −1; −p − 1 + (p+1) = 0; λ = 1; λ ≤ Σv(x) − Σw + b ≤ b | holds; constant N(p−1) as in the source | C02 |
| 3.5 | p = 2, (s, t), (s+t², t) | (s+t²) + t² = s, weight 1 < 2 | holds | C02 |
| 3.6 | cusp, a = t² + t³ | components t², t³ denominators; t² ∉ q | holds | C02 |
| 4.3 | σ(t) = t + t²T; shift of 1+t by t | −2 + 1 = −1; σ(t) = t(1+T): 0 > −1 | holds | C02 |
| 4.5 | q = 1+t; u = t + t², p odd; q = 0 | σ₁(t) = 1+t; σ₁(t) = 1/(1+2t); q = 0 gives σ_j = 0, graded of every degree | holds; q = 0 excluded without need | R04 |
| 6.2 | X = ∅; trivial valuation | Z = ∅; 0 ≤ 0 on nonzero p-sums | instances hold; statement not asserted | none |
| 7.2 | ±ε·ord_t, −ord_t; R = k[t]_(t) | depth ε; +ε positive at t; x(f) = 0 iff ord_t f = 0 | holds | none |
| 8.3 (headline) | k[t], M = {t}; steps 2, 3, 5 | tilt_x = (1 − depth)·deg; attaining word empty or of degree ≥ 1: value ≤ W(f) − depth; m(x)(x_i) ≥ W(x_i) | route consistent with 4.2–5.3, 7.4 | none |
| 8.4 (headline) | tilt family, deg f = a; marks | r_x(f) = a·x(t) = x(t^a) − x(1); max r_x over M = −depth | holds | none |
| 9.2 (headline) | cusp; J = ∅ | marked cusp, I = a; trivial weight | holds given SR_k, RC_k | none |
| DefectOfValuedFields §8.5(a) | algebraic closure of k(t) | trdeg 1, rr(ℚ) = 1, not a function field | filed clause covers it, (a) does not | R04 |
| DerivedDeRhamCohomology §0.27 (a), (g) | empty family; k[x]/(x²); k[x, y]/(xy) at the origin | injectivity of c ↦ c^p is reducedness; 1 + 0 > 0, 2 + 0 > 1: not regular, no equality | holds | R02 (ownership) |
| SaturationAndQuantifierElimination §3.5(iii) | L = {0}, U = {b/|e(g)|} | δ·|e(g)| < b for every rational b > 0 | holds | none |

## Verified sound

- Sources, the seeded sample (15 targets) and the two files the author could not read, each against OAI26lib at commit 25d68c0: 1.1 (LV/Basic.lean `LogValuation` line 42, LV/Subalgebra.lean `LeOn` line 33, `antisymm`, `trivial_iff`); 1.4 (LV/AbhyankarExtension.lean `eq_of_independent_symbols_on` line 413: same five hypotheses, `IsFractionRing S A`); 1.5 (S/CommonMax.lean `TropicalBounds` line 19 with the eight constructors, `CommonMax` line 36, `rebase` line 173); 3.1 (FR/PBasis.lean `IsPBasis` line 121, `coeff` line 149; S/CartierFrame/Basic.lean `CartierFrame` line 29; Denominators.lean `IsDenominator` line 39); 3.2 (LV/OrthogonalPMonomials.lean line 31; `IsAdaptedPair` line 48); 3.3 (LV/GradedPRank.lean lines 156 and 167, perfect k only in the second); 3.4 (S/CartierFrame/Jacobian.lean `logVolumeChange` line 239, `LogVolumeBound` 256, `logVolumeBound_of_jacobianDet` 284, `cartierTerm_le` 341 with the constant card·(p − 1), `logVolumeBound_zero_iff` 347); 3.5 and 3.6 (G/Weight/BasisShift.lean lines 60 and 106); 4.3 (S/CartierFrame/Contraction.lean line 123); 4.5 (G/Weight/Motion.lean `GradedMotion` line 37; BasisShift.lean line 157); 6.2 (S/Extension.lean `ExtensionData` line 53, `Refines` 74, `exists_refinement` 286 under the variables of lines 160 and 250: fraction field, finite type, perfect, prime, char K); 7.2 (G/MarkedAlgebra/Basic.lean lines 79–142); 8.4 (G/HomogeneousGenerators.lean line 29; G/ValuationFamily/Basic.lean lines 187–210; IdealValues.lean line 225); 9.2 (G/AffineResolution.lean line 28: no hypothesis beyond the statement's). Tei03: §2.3 (line 497) and Proposition 3.5 (line 929) hold what the planned LocalFieldsRamificationPartII section cites them for, taking R the valuation ring.
- Supplier citations resolved, as each supplier is now: ResolutionInPositiveCharacteristic §§3.3, 4.1, 4.2 and the Checks of 3.3 and 4.2 that 7.1 cites (head of roadmap pull request 7690); on main LocalFieldsRamificationPartII §5.3, SaturationAndQuantifierElimination §§0.2, 0.4, 3.1, 3.2, DerivedDeRhamCohomology §0.23, DefectOfValuedFields §§0.3, 2.5, 8.1, LocalUniformization §§0.1, 1.2, JetSchemesAndArcSpaces §0.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, NashBlowups §§5.1–5.3, EnhancedDerivedSheaves §E1.6, ClassicalAdicEtaleCohomology §5.3: 21 citations, all found; those in *Needs:* lines and routes state what is used, and the four comparison citations (LocalUniformization §1.2, NashBlowups, EnhancedDerivedSheaves, ClassicalAdicEtaleCohomology) were checked by heading. The supplier layers end at 5.6, 3.4, 0.26, 2.6 and 8.4 on main.
- Planned additions (4 entries, 5 sections): each supplier is on main; each statement is general and belongs to its layer; none is stated on main, in Mathlib or in Tau Ceti (searched for the graded ring of a valuation, Gauss valuations on monoid algebras, valuation p-bases, embeddings of countable ordered groups into saturated ones; LocalUniformization uses "the graded ring of R for v" in a route without defining it). The exception is R02.
- Library names at the pins: the README's 40 backticked names all occur as declarations in the pinned Mathlib or Tau Ceti; opened individually, for instance `LocalSubring.exists_le_valuationSubring` (Mathlib/RingTheory/Valuation/LocalSubring.lean), `HahnSeries.orderTop` and `HahnSeries.leadingCoeff` (Mathlib/RingTheory/HahnSeries/Basic.lean), `Real.rank_rat_real` (Mathlib/LinearAlgebra/Complex/FiniteDimensional.lean), `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean), `Filter.hyperfilter`, `ArchimedeanClass.mk`, `Algebra.trdeg`, `Algebra.EssFiniteType`, `IsRegularLocalRing`; `TauCeti.IsPBasis`, `TauCeti.IsPBasis.basis` (TauCeti/FieldTheory/Frobenius/PBasis.lean), `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial` (…/PIndependent.lean), `TauCeti.IsPBasis.coordDerivation` (TauCeti/RingTheory/Derivation/PBasis.lean).
- Principles: no gap token, no "must provide", no machine path, no pull-request number, no algorithm in the README; the nine layers mix the library's folders and follow the dependencies. Lean: a design has no `Suggested.lean`; this lane does not elaborate.
- Dependency check: `candidate: ResolutionInPositiveCharacteristicPartII is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)` and `depcheck: 131 roadmaps, 618 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at 02752b8)` and `sections: 0 finding(s) against 9155e5f81465`.
- Overlap check: read ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings, ValuationsOfOrderedFields, ResolutionInPositiveCharacteristic, LocalUniformization, DefectOfValuedFields; shared with ResolutionInPositiveCharacteristicPartV: weights, marked algebras, centred valuations, tilts, Cartier frames, tropical bound pairs, valuation families, ideal values, RC_k and p-bases of rings, with two owners (R01, R02); countable cuts of `Hyperreal` are stated in sequence form by ValuationsOfOrderedFields §4.2, which owns that form (C07); nothing else shared.
- Downstream use: 9.2 (SR_k and RC_k imply GAR_k), 9 clauses: k perfect of prime characteristic → Mathlib; A finitely generated with fraction field K → Mathlib; ℕ^J-grading and finite homogeneous span → ResolutionInPositiveCharacteristic §4.1; smooth off, resolves → §3.3; GAR_k → §4.2; SR_k → 6.2 over 6.1, 4.1, 3.1, 3.2, 1.5; RC_k → 9.1 over 7.1, 8.1; weight of the grading → 2.2; marked algebra from the span → 2.3, 7.1. Every clause has a provider; the providers of the RC_k clause are doubly owned (R01).
- Downstream use: RC_k as ResolutionInPositiveCharacteristicPartV proves it, 4 clauses: marked algebra, valuation family, finite cover, resolving centre → that roadmap's own §§1.2, 2.3, not 7.1 and 8.1 here: the interface does not meet until R01 is settled.
- Filed text: 11 sections compared (§§1–11 of board issue 40703, with its four additions and its end goal); departures: R04.
- Source independence: 17 passages compared with 2 sources, none shared; largest share OAI26lib, about 44 of 46 locators; contents compared with OAI26lib's folder layout (a formal library has no table of contents): Layers 1, 3, 4 and 8 each draw on two or more folders: independent.
- Research link: the headline 9.2 feeds ResolutionInPositiveCharacteristic, whose log resolution statement over perfect fields of positive characteristic is a named input of DivisorClassesOnSurfacesOverFiniteFields (README Summary); statements are those of OpenAI's formal library (2026), with Teissier (2003) for graded rings of valuations. Rests on the README and OAI26lib.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries every headline. Field: commutative algebra and valuation theory. Personal mathematics: no cited author matches the pull request's author. Fit: the lowest rung stands on Tau Ceti's p-bases and Mathlib's valuations.

## Not verifiable

- The routes marked outline (2.2, 2.3, 5.1(ii), 5.3, 8.4) were read for consistency with their statements, not checked step by step against the library's proofs.
- That OAI26lib proves SR_k, RC_k and the graded affine theorem was checked on signatures only (no SR or RC hypothesis in `affine_resolution` or `exists_refinement`); nothing was built.
- Elaboration: not available in this lane, and a design has no Lean file.
- Automatic checks set aside as false positives: the two leads "cited sections found nowhere" (SaturationAndQuantifierElimination §3.5, DefectOfValuedFields §8.5) and the lead that only an open revision defines DerivedDeRhamCohomology §0.27 and LocalFieldsRamificationPartII §5.7: all four are sections this design plans to add; the id collisions behind the last two are real and are R02 and C01.

## Source issues

- none

## For the human reviewers

- Scope: decision 1 was applied by source (OAI26lib carries every headline). The subject is resolution of singularities in positive characteristic, not tensor geometry; whether the decision's wording covers it is the maintainers' reading.
- Scope: with ResolutionInPositiveCharacteristic, the statements SR_k, RC_k and GAR_k give log resolution over perfect fields of positive characteristic with no bound on the dimension (README Summary); the only source is a machine-written, unrefereed library read as text.
- Ownership: the filed text makes Part V build on this roadmap; roadmap pull request 7897 makes Part V self-contained and this roadmap its consumer (R01). One direction has to be chosen.
- Licence: `sources.toml` records OAI26lib with `licence_class = "author-page"` for a raw.githubusercontent.com URL; the filed text reports Apache-2.0 with an unfilled copyright line. `design/plan.json` proposes some names equal to the library's (for instance `realizes_countable_cut`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c1bd49c40c0486f632b9736290285b06cac5a5bc", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
