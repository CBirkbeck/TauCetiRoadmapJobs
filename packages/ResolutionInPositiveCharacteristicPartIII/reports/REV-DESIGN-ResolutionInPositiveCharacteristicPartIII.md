<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41702#issuecomment-8068446867 -->
Review (claude) of 7c2f26b

Verdict: needs_changes

**Source independence:** 22 passages compared with 1 source (OAI26lib; Lean declarations and their one-line docstrings), none shared; largest share OAI26lib, all 28 locators; contents compared with the folder layout of OAI26lib: independent.

**Research link:** 2.3 characterises Abhyankar valuations of function fields over a perfect field, the valuations "without transcendence defect" of Kuhlmann's work as DefectOfValuedFields §8.1 cites it; 5.4 is an input to a log resolution statement in positive characteristic. Rests on the README's Summary and the supplier READMEs I read; the README cites no paper.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): published mathematics, personal mathematics and importance are met for OAI26lib (github.com/openai/math, unrefereed; I opened the declarations of all four headlines). Field: commutative algebra and valuation theory. Lowest rung: Mathlib `Valuation`, `Hyperreal`; Tau Ceti `TauCeti.IsPBasis`.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Cartier frames and common-maximum formulas have two owners: this design states them as its own in 2.1–2.2 and 1.5, and the open roadmap ResolutionInPositiveCharacteristicPartV states the same objects in its §§2.1–2.2 and lists this roadmap as their consumer

   An implementer would formalise the same structures twice, and a reader of either README is told that the other roadmap is the consumer. The Scope section here says the vocabulary "is stated once, here" (line 1038) and the Downstream consumers say that ResolutionInPositiveCharacteristicPartV "states Cartier frames (2.2) and common-maximum formulas (1.5) for its own use" (line 1024). The README of ResolutionInPositiveCharacteristicPartV at the head of its open pull request (the pull request that adds that folder) says the reverse under its Downstream consumers: "ResolutionInPositiveCharacteristicPartIII: its simultaneous refinement needs Cartier frames, which 2.1 states, common-maximum formulas, which 2.2 states, and a C_e-stable finite-dimensional subspace, which 3.1(c) states." I put the texts side by side. Its §2.1 defines the Cartier coefficients C_e through `TauCeti.IsPBasis.fintypeBasis`, a Cartier frame (x_1, …, x_n ∈ A a p-basis of K, a nonzero denominator d ∈ A), orthogonality and adapted pairs, and proves the clauses that are 2.1(a), 2.1(b) and the API bullet of 2.2(ii) here; its Checks are the ones of 2.1 and 2.2 here (the line, `k[t², t³]` with p = 3, the non-example −ord_(t−1)). Its §2.2 defines tropical bound pairs by the same five closure rules and proves the induction principle and the clause that is 1.5(d) here. Its Conventions define log valuations and 𝕍 as the Conventions here do. The same pull request adds to DerivedDeRhamCohomology a section (§0.27 there) on p-bases of commutative rings with p = 0 and their Cartier coefficients, which is the ring-level definition that opens 2.1 here. The plan records the situation without settling it: its entry `cartier-frame-vocabulary` says "whichever of this roadmap and ResolutionInPositiveCharacteristicPartV is placed first owns it".

   The smallest change a design can make: ResolutionInPositiveCharacteristicPartV is an open pull request that adds a new roadmap folder, so it can be a supplier, and its §2.1 needs only DerivedDeRhamCohomology §0.23, Mathlib and Tau Ceti, its §2.2 only Mathlib, so citing them creates no cycle. In 2.1 and 2.2 cite ResolutionInPositiveCharacteristicPartV §2.1 for Cartier coefficients, frames, denominators, orthogonality and adapted pairs, and in 1.5 cite its §2.2 for tropical bound pairs, common-maximum formulas, the induction principle and 1.5(d); keep here what that roadmap does not state (PL functions and 1.5(a), (b), (c), (e); 2.1(c); 2.2(i); the Checks that test those). Put the two sections on the `*Needs:*` lines of 1.5, 2.1, 2.2 and of the sections that use frames or formulas, list them under `## Exact supplier contracts`, move the roadmap from the consumers to the suppliers in the plan, and drop the plan entry `cartier-frame-vocabulary` and the tropical-bound half of `log-valuation-vocabulary`. Where the two texts differ, say so in one clause each: that roadmap's frames assume that A has fraction field K and n is finite (true in every use here: 2.2(i), 2.3, 4.4, 5.4, and 5.2 as applied in 5.4), its pairs take values in any linearly ordered ℚ-vector space (𝕍 is one), and its adapted pairs allow any function m on K. I checked the citation on the instance both texts compute: the frame ((t), 1) of k[t] and the frame ((t²), t²) of k[t², t³] at p = 3 are frames in both definitions, and (t) is orthogonal for −ord_t and not for −ord_(t−1) in both. If the authors prefer this roadmap as the owner, the other roadmap must cite it instead; that is their decision, but one of the two must change before either is accepted with the present wording.

**Summary.** The design carries every section of the filed text with its status, its mathematics survived the adversarial pass (no false statement found, all 15 sampled targets and the two locators the author could not read agree with the library files), and both mechanical checks are clean. One finding blocks: Cartier frames with their coefficients, and tropical bound pairs with common-maximum formulas, are stated here as this roadmap's own while the open roadmap ResolutionInPositiveCharacteristicPartV already states them and names this roadmap as their consumer, so each roadmap hands the other the role of consumer and the objects have two owners. There are six small corrections and four format notes, none blocking.

## C01 — Mathlib has no `ArchimedeanClass.closedBall` or `ArchimedeanClass.ball` at the pin

In 1.4 (line 203), on its `*Needs:*` line and under "From Mathlib", the two submodules are named `ArchimedeanClass.closedBall` and `ArchimedeanClass.ball`. At the pin the ℝ-submodules are `FiniteArchimedeanClass.closedBall` and `FiniteArchimedeanClass.ball` (Mathlib/Algebra/Order/Module/Archimedean.lean), indexed by a finite class, which is why R ≠ 0 is needed; the additive subgroups indexed by an arbitrary class are `ArchimedeanClass.closedBallAddSubgroup` and `ArchimedeanClass.ballAddSubgroup`. Use the `FiniteArchimedeanClass` names. The identification itself is right: `mk R ≤ mk x` is "|x| ≤ m·|R| for some m".

## C02 — The API bullet of 1.2 on equal symbols needs v(x) ≠ −∞

The section opens with a commutative k-algebra B, and the bullet "sym(x) = sym(y) for x, y ≠ 0 exactly when v(x − y) < v(x)" (line 150) is true on a field but not there: on B = k[t] with v the trivial valuation of k pulled back along t ↦ 0, x = t and y = t² are nonzero with sym(x) = sym(y) = 0, while v(x − y) = −∞ is not below v(x) = −∞. Write "for x, y with v(x), v(y) ≠ −∞", or say that the API is for the field K.

## C03 — The two halves of the route of clause (b) of the planned DefectOfValuedFields section carry each other's arrow

Clause (b) reads "K has a valuation p-basis exactly when the extension is without transcendence defect". The paragraph labelled "(b), ⇒" (line 1152) starts from §8.1 and builds the basis, which is the implication from right to left, and the one labelled "(b), ⇐" derives ρ + τ = n from a basis. Both arguments are correct (I recomputed p^n = e·f ≤ p^(rr + trdeg) ≤ p^n and the count p^(ρ+τ) of the p-monomials); exchange the labels.

## C04 — The planned section for LocalFieldsRamificationPartII is written in this roadmap's convention and under its standing field

The section (line 1080) defines gr_v B only for a valuation trivial on a field k and "in the log convention", with the supplier's own convention mentioned as "−v". LocalFieldsRamificationPartII writes valuations additively or through Mathlib's `Valuation`, and the graded ring, the initial forms and clause (a) need no field k: a text on valuations defines them for every valuation of a commutative ring. Define gr_v and prove (a) for any valuation, in the supplier's convention, and let k enter at (b), where the transcendence degree needs it. The clauses themselves are sound (table below), are not stated on main or at any open head I searched, and Mathlib's `Polynomial.gaussNorm` is real-valued only, so (e) is not a restatement.

## C05 — The expected id §5.7 is taken at an open head, and §0.28 presumes another open addition

An open revision of LocalFieldsRamificationPartII (the pull request that adds ValuationsOfOrderedFields) already adds a unit "5.7 Overrings and convex subgroups" to Layer 5, so two adders want the same id: the second to merge renumbers its addition and its citations. Likewise §0.28 of DerivedDeRhamCohomology is free only after the pull request of ResolutionInPositiveCharacteristicPartV adds §0.27; on main the next free id is 0.27. The `*Needs:*` lines already cite the sections by layer and title, which is the robust form; the prose citations by id (lines 65, 75–77, 131, 154, 439, 550, 755, 1046–1048) will follow whatever ids the package gives.

## C06 — The manifest's version note is out of date

`sources.toml` says that `Simultaneous/Extension.lean` and `Simultaneous/CartierFrame/Jacobian.lean` could not be read. Both can be read now through the sources service, and both bear the design out (rows 2.4, 5.3 and 5.4 of the table). The package stage should correct the note; the service added "2.4" to the entry's `cited_for` when I fetched the second file, and nothing else in the manifest changed.

## N01 — Process words in the text

"(as filed)", "*Status (as filed):*", "the status its filing gave", "Its filing states special cases" and "added below" describe how the text was made; a reader a year on needs only the status and the statement.

## N02 — `ValuationSubring.valuation` does not have the carrier the Conventions fix

1.1(b) cites it for "its own valuation in the log convention", but its values lie in `ValuationSubring.ValueGroup`, not in `WithZero (Multiplicative Γ)`; say that Γ is the group of units of that value group, read additively.

## N03 — An index slip in the route of 3.6(i)

The t_i are indexed by i < r, that is t_0, …, t_(r−1), while the polynomial maps send X_l to t_l for 1 ≤ l ≤ i; X_l ↦ t_(l−1) is meant.

## N04 — ι′ has two meanings

In 5.1(ii) ι′ ⊆ ι is the set of new letters; in 5.3(c) ι′ ⊇ ι is the enlarged letter set.

## Questions for the author

- none

## Adversarial table

Values are mine, computed by hand; "line" is K = k(t) with k perfect of characteristic p.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, costs | Taylor shift and shift by t on −ord_t | σ_j(t^i) = C(i,j)·t^(i−j): −i + j + j·c ≤ −i iff c ≤ −1; shift by t: σ_j(t^i) = C(i,j)·t^i, needs j·c ≤ 0 | true | none |
| 1.1 | lexicographic v on k(s,t), v(s) = (−1,0), v(t) = (0,−1); (c) on c, c⁻¹ | first projection w: w(1/t) = 0 ≤ 0, v(1/t) = (0,1) > 0, so O_w ⊋ O_v; 0 ≤ w(c) and 0 ≤ −w(c) | true | N02 |
| 1.2 | −ord_t; v(f) = −ord_t f(φ,t) with φ transcendental; trivial v; a non-domain B | trdeg gr = 1 = n; Γ = ℤ, κ = k, trdeg gr = 1 < 2; gr = K; on k[t] through t ↦ 0 the symbol bullet fails at (t, t²) | true on fields | C02 |
| 1.3 (headline input) | rank 1, rank 2, O = K; class order in Mathlib | −ε·ord_t has ring k[t]_(t); v(s/t^m) = −ε + m·ε² < 0 for all m; least class ↦ ε, the largest scale, so the map is strictly monotone | true | none |
| 1.4 | R = ε, ε², 0; non-convex projection; each clause | β_ε(3ε + ε²) = 0 + st(3 + ε)·ε = 3ε; β_ε(ε²) = 0; α_0 = β_0 = id and o(0) = {0}; projecting along ℝ(1+ε) sends 1 = (1+ε) − ε to −ε < 0; β idempotent since α(R) = 0 and st(s) = s | true | C01 |
| 1.5 | negation of a non-coincident pair; min; s = ∅ | (m, g) with m < g gives (−m, −g) with −m > −g, against (d); min = −max(−f, −h); max(2a, 0) = 2·max(a, 0) | true | R01 (owner) |
| 1.6 (headline) | principal U; v_i = −ord_t/(i+1) | w = v_(i₀); value(t) ≤ 0 transfers and 0 ≤ value(t) fails for all i, so O_w = k[t]_(t), w(t) < 0; value(t) ≤ −1/2 holds for i = 0, 1 only and is not PL | true | none |
| 2.1 | line; g = −ord_(t−1) | t^m = (t^⌊m/p⌋)^p·t^(m mod p); g(1 − t) = −1 < 0 = g(1), so (t) is not orthogonal; (t − 1) has term values ≡ −e mod p, distinct | true | R01 (owner) |
| 2.2 | A = k[t², t³], p = 3; n = 0 | m = 3j + 2e: m = 3 gives C_0 = t ∉ A; j = −1 only for m = 1 ∉ A, so t²·t^j ∈ A; n = 0: A = K, frame (∅, 1) | true | R01 (owner) |
| 2.3 (headline) | line; f(φ,t) valuation; n = 0; k imperfect in the planned section | (t) orthogonal for −ord_t; v(s) = v(t) = −1, v(s − t) ≤ −2; e·f = p < p² | true | none |
| 2.4 | y = (t + t^p), (t − 1) for g, (t^(p+1)); routes (i)–(iii) | λ = 0; λ_g = 0 + 0 − (−1) = 1; J = t^p, λ = 0 for every v; (i): λ ≤ Σv(x_i) − Σw_i + b; (iii)⇐: det = 1, 0 ≥ Σw − Σc − 0 | true; agrees with `logVolumeBound_of_jacobianDet`, `cartierTerm_le` (factor N(p−1)), `logVolumeBound_zero_iff` | none |
| 3.1 | (c) on a/b; (d) smaller costs; s = ∅ | each term of σ_j(a) − Σ σ_t(f)σ_(j−t)(b) has value ≤ m(a) − j·c; u(b_t) ≤ −(j−t)·c weakens as c decreases since j > t | true | none |
| 3.2 | characteristic 3, A = k[t², t³], x = (t²), d = t² | (1+u)^(1/2) = 1 − u + u² + u³ − … mod 3; τ_3(t³) = −t^(−3) ∉ A; after q = t^12: q^(3i)·τ_(3i)(t³) has exponent 3 + 30i, in A | consistent; T2 | none |
| 3.3 | shift by t on t²; g = −ord_(t−1) | σ_1 = 2t², σ_2 = t², both of value −2; g(σ_1(t−1)) + 0 = 0 > −1; (iii): Σm(d_i) ≥ Σm(x_i) − Σc_i − N·b | true | none |
| 3.4 | Taylor shift, m = −ord_t, cost c | word of order j on t^i: −i + j(1+c), maximal at j = i when c ≥ −1 (value i·c), at j = 0 when c < −1; c = 0, f = t + t²: μ = 0 > −1 | true | none |
| 3.5 | M = ∅, N = {t}, c = −1 | v(t) = −1 ≤ v(1) + (−1); h({t}) = 1 | true | none |
| 3.6 | r = 0, 1; ψ = evaluation at 0; a kernel inside the support | ν_0 = 0, ν_1 = deg: 0 < 1, r = 1 ≤ 1; with ψ(t) = 0 and ν_1(t) = 1: 1 > 0; valuations through t ↦ a agree on F, no strict step | true | N03 |
| 4.1 | Taylor shift with cost v ↦ value_v(t), M = {t} | v(σ_1 t) + c(v) = value_v(t) ≤ v(t) for every v; shift by t: −1 + c ≤ −1 | consistent; (i) T2, hypotheses equal to `exists_of_finite_tests` (J(d) = p·d + d·N(p−1)) | none |
| 4.2 | v = ε·(−ord_t f(φ,t)), R = ε | values in ℤ·ε fixed by β_ε; α_ε∘v trivial, Abhyankar; v not Abhyankar: the contraction hypothesis is needed | named statement, equal to `isAbhyankar_of_coarsening` | none |
| 4.3 | v(s) = −ε, v(t) = −ε²; rank 1 | dim(W ∩ O(ε²)) = 1 < 2; β_(ε²) has kernel o(ε²) ∩ W = 0; α_(ε²) kills ε², rank 1 | true | none |
| 4.4 (headline) | n = 0; k infinite, the family −ord_(t−a) | (y) orthogonal iff p ∤ ord_(t−a)(y) (e·f = p, κ = k perfect), true for finitely many a; cost value_v(t) is 0 at a ≠ 0 while the Taylor shift needs c ≤ −1 | true given (AC) | none |
| 5.1, 5.2 | ι = ∅; no new letters; n = 0 | μ = m, M = L, D = 0; d = c; (∅, 1) adapted since m(1) = g(1) = 0 | consistent; T2 | N04 |
| 5.3, 5.4 (headline) | X = ∅; n = 0; line with no motions; the induction | entry pair (value_v f, value_v f) coincident; Z = {(∅,1)}; Z = {((t),1)}; h(M) + 1 + r ≤ h(N) + r ≤ n, and r = n + 1 excludes it | true given (AC); equal to `ExtensionData`, `Refines`, `exists_refinement` | none |
| Planned LocalFieldsRamificationPartII section | line; f(φ,t); rank two and its coarsening; u_0 on k(X) | 1 = 1 + 0; 1 < 2; 2 = 2 + 0 and 2 = 1 + 1; residue field k(X), trdeg gr = 1 | true | C04, C05 |
| Planned DerivedDeRhamCohomology section | (t + t^p), (t^p); square-zero lift; 𝔽_p(s^(1/p)) over 𝔽_p(s) | J = 1, J = 0; (a + i)^p = a^p when I² = 0; one-element p-basis with trdeg 0 | true | C05 |
| Planned DefectOfValuedFields section | t-adic and trivial valuation on the line; f(φ,t); imperfect k | values 0..p−1 distinct mod p; 1, t, …, t^(p−1) a basis of κ over κ^p; p·1 < p²; {s} has 1 ≠ 0 = n elements | true | C03 |

## Verified sound

- Dependency check: `candidate: ResolutionInPositiveCharacteristicPartIII is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)` and `depcheck: 131 roadmaps, 618 edges, 0 problem(s)`. No UPWARD, no CYCLE.
- Section check: `sections: 0 finding(s) against 306c69b34f2b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Sources, the seeded sample and the unverified locators: for all 24 sections every declaration name the README attributes to OAI26lib exists in the file it names (99 names checked mechanically), and I read the statements for the 15 sampled targets and for 2.4, 5.3 and 5.4: `LogValuation` (four axioms with max), `value`, `IsAbhyankar` (equality of `enatTrdeg`), `BigO`, `SmallO`, `aboveScale`, `atScale`, `atScale_lt_iff` (0 < R), `aboveScale_le_iff`, `PiecewiseLinear` (six constructors), `TropicalBounds` (eight constructors, negation on coincident pairs only), `exists_ultralimit` (`Algebra.EssFiniteType`, comparison of PL functions on all valuations), `OrthogonalPMonomials`, `IsPBasis`, `CartierFrame` (length `(enatTrdeg k K).toNat`), `IsDenominator`, `exists_denominator` (finite type, perfect, prime `ringChar`), `FormalMotion`, `Contracts`, `IsAlgebraic`, `HasCutoff`, `exists_shift_of_denominator` (shift by d^(2p), no finiteness), `exists_shift`, `isAlgebraic_of_cutoff`, `IsOrbit`, `OrbitOn`, `symbolHeight_add_one_le`, `chain_length_le_trdeg`, `eq_of_independent_symbols_on`, `CappedMotion`, `CappedMotion.cost_map`, `exists_of_finite_tests`, `isAbhyankar_of_coarsening`, `exists_finite_orthogonality_test`, `AdjustedCosts`, `logVolumeChange`, `LogVolumeBound`, `logVolumeBound_of_jacobianDet`, `LogVolumeBound.cartierTerm_le`, `logVolumeBound_zero_iff`, `logVolumeBound_of_shift`, `ExtensionData`, `Refines`, `exists_refinement`. Hypotheses and quantifier order agree with the README in each.
- Library declarations opened at the pins: Mathlib `hahnEmbedding_isOrderedAddMonoid` (RingTheory/HahnSeries/HahnEmbedding.lean), `Hyperreal.archimedeanClassMk_epsilon_pos` (Analysis/Real/Hyperreal.lean), `ArchimedeanClass.stdPart` (Algebra/Order/Ring/StandardPart.lean; junk value 0 on infinite inputs, harmless since x − α_R(x) ∈ O(R)), `Submodule.exists_isCompl`, `Algebra.trdeg`, `Algebra.EssFiniteType`, `Algebra.FiniteType.isNoetherianRing`, `Filter.hyperfilter`, `ValuationSubring.valuation`, `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`, `Algebra.FormallyEtale.iff_isSeparable`; Tau Ceti `TauCeti.IsPBasis` and `TauCeti.IsPBasis.fintypeBasis` (FieldTheory/Frobenius/PBasis.lean), `TauCeti.IsPBasis.coordDerivation` (RingTheory/Derivation/PBasis.lean, a derivation over K^p), `TauCeti.IsPBasis.derivationEquiv` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (RingTheory/Kaehler/PBasis.lean). All exist; the two names of C01 do not.
- Cross-roadmap citations resolved on main: LocalFieldsRamificationPartII §§5.1, 5.2, 5.3 (the Abhyankar inequality, for arbitrary extensions) and Layer 5 "composition and finite height"; DerivedDeRhamCohomology §0.23 and Layer 0; DefectOfValuedFields §§0.3, 1.1, 8.1, 8.4 and Layer 8; JetSchemesAndArcSpaces §0.2 (infinite-order Hasse–Schmidt derivations as algebra maps into power series); SaturationAndQuantifierElimination §§0.4, 3.2; LocalUniformization §0.2; PadicDifferentialEquationsAndRigidCohomology §RD.0.48; AdicSpaces §1.2 (completed). The three planned sections are not stated on main, at an open head, in Mathlib or in Tau Ceti; each is listed under its supplier as a section the package adds, in a layer the supplier has.
- Overlap check: read ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings, ValuationsOfOrderedFields, NonstandardExtensionsAndTransfer, LocalUniformization, LogicAndDefinabilityInNumberTheoryPartII, DefectOfValuedFields; Cartier frames, Cartier coefficients, tropical bound pairs and common-maximum formulas: shared with ResolutionInPositiveCharacteristicPartV, owner unsettled (R01); O(R) and o(R): Mathlib's balls, compared in ValuationsOfOrderedFields §2.3, which names this roadmap's splittings as this roadmap's own; valuation p-bases in rank one: PadicDifferentialEquationsAndRigidCohomology §RD.0.48, compared; nothing else shared.
- Downstream use: simultaneous refinement (5.4, the first named input of ResolutionInPositiveCharacteristicPartII, from the Summary and the plan's consumers), 12 clauses: k perfect of prime characteristic → Mathlib `PerfectField`, `ringChar`; K essentially of finite type → Mathlib `Algebra.EssFiniteType`; A finitely generated with fraction field K → Mathlib; ι finite, X arbitrary, one universe → Conventions; (AC)_k → 4.2; log valuations in 𝕍 trivial on k → Conventions and 1.1 (Mathlib `Valuation`, `Hyperreal`); marks → 5.3; formal motions → 3.1 over JetSchemesAndArcSpaces §0.2; contraction, algebraicity, cutoff → 3.1; refinement → 5.3; common-maximum formulas → 1.5 and ResolutionInPositiveCharacteristicPartV §2.2 (two providers, R01); Cartier frames and adapted pairs → 2.2 and ResolutionInPositiveCharacteristicPartV §2.1 (two providers, R01).
- Downstream use: the finite orthogonality test (4.4), 6 clauses: standing hypotheses → as above; finite M ⊆ K → statement; capped motions and their costs → 4.1; contraction at the cost → 3.1; Cartier frames → 2.2 (R01); orthogonality → 2.1.
- Organisation: the five layers are forced by the needs (2.3 needs 1.2; 3.2 and 3.3 need Layer 2; 4.1 needs 3.1–3.3; 5.4 needs 4.4), no layer is named after a file or folder of the library, and no layer maps onto one folder of it (Layer 1 draws on three folders, Layer 3 on three).
- Filed text: 18 sections and the preamble compared; departures: none. The four additions that the filed text cites as written in ResolutionInPositiveCharacteristicPartII's needs exist nowhere (that roadmap is a board package with a filed text only), so three are planned here as sections of the same suppliers and the fourth is replaced, in the route of 1.3 only, by Mathlib's Hahn embedding with the filed citation kept as a comparison; every statement and status is as filed, and (AC)_k is neither asserted nor weakened.
- Source independence: 22 passages compared with 1 source (OAI26lib; Lean declarations and their one-line docstrings), none shared; largest share OAI26lib, all 28 locators; contents compared with the folder layout of OAI26lib: independent.
- Research link: 2.3 characterises Abhyankar valuations of function fields over a perfect field, the valuations "without transcendence defect" of Kuhlmann's work as DefectOfValuedFields §8.1 cites it; 5.4 is an input to a log resolution statement in positive characteristic. Rests on the README's Summary and the supplier READMEs I read; the README cites no paper.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): published mathematics, personal mathematics and importance are met for OAI26lib (github.com/openai/math, unrefereed; I opened the declarations of all four headlines). Field: commutative algebra and valuation theory. Lowest rung: Mathlib `Valuation`, `Hyperreal`; Tau Ceti `TauCeti.IsPBasis`.

## Not verifiable

- The status of 4.2 says the library's declaration lies in the import closure of its affine resolution module. I read the declaration (a theorem with a proof) and did not trace the import closure.
- The three files that 5.1(i) takes by statement (`OrbitCutoff/Window.lean`, `Shortening.lean`, `WindowRealization.lean`) and the inner lemmas of `FiniteTests.lean` and `OrbitTransfer.lean` behind the T2 outlines were not read line by line; the statuses are as filed.
- ResolutionInPositiveCharacteristicPartII has no README anywhere; the sentence of 5.4 about its named input was compared with its filed text only.
- This lane does not elaborate, and a design has no Lean file.
- Automatic checks set aside as false positives: the two citations reported as found nowhere (DerivedDeRhamCohomology §0.28, DefectOfValuedFields §8.5) are planned additions, which a design may cite.

## Source issues

- none

## For the human reviewers

- **Scope.** Decision 1 glosses the OpenAI collection as "tensor geometry and what is built on it". The headline declarations here lie under `lean/OAI/AlgebraicGeometry/Resolution/Simultaneous` and `lean/OAI/RingTheory`; I applied the decision by the source and did not check that these rest on tensor geometry.
- **Licence.** OAI26lib is recorded as `author-page`, Apache-2.0 by the filed text; its Lean files carry no copyright line. No Lean file is written at this stage.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7c2f26b9b88482a23880b28afb0e0acb1058b4bd", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
