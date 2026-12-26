<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45787#issuecomment-8083108890 -->
Red team round 2 pass a (claude) of 785e20c

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (OAI26lib, its 65 cached files under the four cited folders, compared by shared word runs over all docstrings and by reading), none shared beyond definitional phrases of at most eight words ("a window is a list of letter slots"); largest share OAI26lib, 25 of 25 source locators; contents compared with OAI26lib (its folder tree): independent, each of the five layers draws on several folders, and the order is forced by the needs lines of 4.4 (1.6, 2.3, 3.3, 4.3) and 5.4 (4.4, 5.1, 5.2).

**Research link:** The four headlines restate statements of the formal library of the OpenAI Math Release (OpenAI, 2026). Simultaneous refinement is the first named input from which ResolutionInPositiveCharacteristicPartII derives the graded affine statement behind the log resolution statement of ResolutionInPositiveCharacteristic. Rests on the README's Summary and on OAI26lib, S/Extension.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headlines and (AC). The field test passes: valuation theory of function fields in characteristic p.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding; three small corrections and two format notes, none blocking. The one finding of round 1 (the named statement (AC)_k made for every complement of O(R) without a bridge to the one-complement form the library proves) is repaired by the new clause 4.2(a), which I recomputed step by step and on the instance that showed the gap. The other round-1 remarks are applied or rightly deferred. In the second full pass I compared the hypotheses of the statements round 1 could not read (among them the library's orbit-transfer file) with the README, re-derived the routes written here, recomputed the Checks, and searched main and the open heads by object for second owners. Nothing stated is false, and every supplier citation resolves and states what is used.

Source independence: 12 passages compared with 1 source (OAI26lib, its 65 cached files under the four cited folders, compared by shared word runs over all docstrings and by reading), none shared beyond definitional phrases of at most eight words ("a window is a list of letter slots"); largest share OAI26lib, 25 of 25 source locators; contents compared with OAI26lib (its folder tree): independent, each of the five layers draws on several folders, and the order is forced by the needs lines of 4.4 (1.6, 2.3, 3.3, 4.3) and 5.4 (4.4, 5.1, 5.2).

Research link: The four headlines restate statements of the formal library of the OpenAI Math Release (OpenAI, 2026). Simultaneous refinement is the first named input from which ResolutionInPositiveCharacteristicPartII derives the graded affine statement behind the log resolution statement of ResolutionInPositiveCharacteristic. Rests on the README's Summary and on OAI26lib, S/Extension.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headlines and (AC). The field test passes: valuation theory of function fields in characteristic p.

## Earlier findings at this head

| Round-1 remark | State | Witness at this head |
|---|---|---|
| F01 of both passes (P2): (AC)_k made for every complement, the library and the filed text fix one, no bridge | repaired | 4.2 now has "(a) *Independence of the complement.* … If every log valuation that satisfies the hypotheses of (AC)_k for R and C₀ is Abhyankar, then so is every log valuation that satisfies them for R and C", with a five-step route, and the status reads "proves it … for the scales of the one complement of O(R) that it fixes for each R (VF/Scale.lean); by (a), T1, that gives the statement as made here". I recomputed the route (table below, rows 4.2(a)): every step holds, and each cited clause (1.1, 1.2(b), 1.4(a)–(c), 3.1(b), 4.1(o)) says what the step uses. The needs line of 4.2 now lists §§1.1, 1.2, 1.4, 3.1, 4.1, and the Layer 4 Dependencies paragraph agrees. The Lean definition is unchanged, and its docstring and the module docstring now carry the same sentence. |
| pass a C02, pass b C02: sign of the continuation of τ(t) in the Check of 3.2 | repaired | "τ(t) = t·(1 + T/t²)^(1/2) = t − T/t + T²/t³ + T³/t⁵ + …"; the coefficients 1, −1, 1, 1 are the binomial coefficients of 1/2 modulo 3 (1/2 ≡ −1, −1/8 ≡ 1, 1/16 ≡ 1). |
| pass a C03: a sentence for the roadmap that proves (AC)_k | repaired | Downstream consumers: "By 4.2(a), the statement for one complement of O(R), for each R > 0, gives it for every complement." |
| pass b C03: the consumer entry for ResolutionInPositiveCharacteristicPartII | repaired | "Its own argument uses the cases it needs of seven statements here … They are owned here, at the generality stated here and with the routes and statuses given here." |
| pass b C01: the unit DefectOfValuedFields §8.5 and §§2.5, 8.2 of its roadmap | repaired | The unit defines a valuation p-basis for every valued field of characteristic p, gives the criterion [K : K^p] = (Γ_K : pΓ_K)·[κ_K : κ_K^p] with "By §2.5 that equality says that K is inseparably defectless", compares the "if" of (b) with §8.2, and lists §2.5 on its needs line. Recomputed (rows of the unit below). |
| pass a N02: "written for this roadmap" | repaired | The phrase occurs nowhere in the README, the Lean file or the units. |
| pass a C01, pass b N01 (shared supplier ids), pass a N01 (ids on needs lines) | deferred by the repair, with a reason that holds | The needs lines cite the three units by layer and title, which survive a renumbering; see C01 below for the one remark that remains. |

No repair introduced an error: the new Check of 4.2 ("The hypothesis on R depends on the complement") is true as computed below, and the extended sentence of the unit §8.5 follows from DefectOfValuedFields §§0.3 and 2.5 as they stand on main.

## C01 — Two of the three new supplier sections carry ids that open pull requests also add to the same suppliers

LocalFieldsRamificationPartII §5.7 is, at the head of the open pull request of ValuationsOfOrderedFields, the section *Overrings and convex subgroups*; DerivedDeRhamCohomology §0.27 is, at the head of the open pull request of ResolutionInPositiveCharacteristicPartV, the section *p-bases of local rings and regularity over a perfect field*. This package adds *the graded ring of a valuation and Gauss valuations* and *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* under the same two ids. The second to merge renumbers its addition and its citations; for DerivedDeRhamCohomology that is this roadmap, whose supplier ResolutionInPositiveCharacteristicPartV merges first. Until then a reader who follows "DerivedDeRhamCohomology §0.27" from the prose (Conventions, 2.4, 3.2, 4.1, Scope, the contracts) at that open head reaches the other section; the needs lines, which cite by layer and title, do not have this problem.

## C02 — The route of 5.4 uses 1.1(c), and a Check of 1.3 uses 1.2(c), without the needs lines saying so

In step 2 of the route of 5.4 (line 984) the test valuation u is shown trivial on k by 1.1(c), but the needs line of 5.4 (line 979) and the last sentence of the Layer 5 Dependencies paragraph do not list §1.1. In 1.3 the Check "The trivial ring" (line 198) concludes with 1.2(c), which the needs line of 1.3 (line 180) does not list. Neither creates a cycle (1.1 needs Mathlib only; 1.2 does not need 1.3). Add §1.1 to the needs line of 5.4 and to its Dependencies sentence, and either add §1.2 to the needs line of 1.3 or say in the Check that 1.2(c) is used by the Check only.

## C03 — The list of where a prime characteristic is assumed leaves out the definitions and clause (ii) of 2.2

In the Conventions, under "Assumed" (line 57), the hypotheses "perfect and prime `ringChar k`" are given for 2.2(i), and "a prime characteristic p of K" for 2.1, 2.4, 3.3 and 5.2. The opening of 2.2 (line 366) takes p = `ringChar k` prime for its definitions (denominators, Cartier frames) and for 2.2(ii), with no perfectness; these stand in neither list, so the paragraph reads as if they assumed nothing. Add "2.2 (definitions and (ii)), with p = char k" to the second list.

## N01 — "that section" in the Layer 3 Dependencies paragraph

The last sentence (line 704) reads "3.6 needs 1.2 and that section", meaning the section of LocalFieldsRamificationPartII Layer 5 named in the sentence before. The needs line of 3.6 writes the citation in full; the Dependencies sentence would read the same way with the full citation repeated.

## N02 — A suggested extra Check for 4.2(a)

The route of 4.2(a) rests on step 5 (β₀ is injective on values fixed by β). A one-line Check that the hypothesis is used would pin it: for a value ε² at R = ε, which β does not fix, β₀(ε²) = 0, so β₀∘v forgets it.

## Declarations of Suggested.lean

31 named declarations and 2 instances, each read with its section variables against the recorded elaborated types (none lost a binder; the file is unchanged since round 1 apart from two docstrings).

| Declaration | Context | README | Instances and values | Result |
|---|---|---|---|---|
| `value` | own binders, `Valuation R Γᵐ⁰` | 1.1 | f = 0: log 0 = 0; v = −ord_t, f = t: −1 | agrees |
| `IsPL` | `[Module ℚ V]`, s, P | 1.5 | a = −1 allowed; s = univ makes `congr` equality of functions | agrees |
| `valueFunctions` | K a field | 1.5 | f = 0 gives the zero function | agrees |
| `exists_ultralimit` | `[Algebra.EssFiniteType k K]`; k, K, I in separate universes | 1.6 | principal U: w = v_(i₀); v_i = −ord_t/(i + 1): O_w = k[t]_(t), value(t) ≤ 0 transfers; empty I carries no ultrafilter | true as typed |
| `HasIndependentSymbols` | k explicit, any B and Γ₀ | 1.2(d) | r = 0: v(1) ≤ v(c) = 1; x = (0) excluded by `v (x i) ≠ 0`; (s, t) for the φ-valuation fails at X₁ − X₂ | agrees |
| `symbolTrdeg`, `IsAbhyankar` | same | 1.2 | line 1 = 1; trivial valuation of k(t) 1 = 1; φ-valuation of k(s, t) 1 < 2 | agrees |
| `pSum`, `HasOrthogonalPMonomials` | K a field | 2.1 | N = 0: v(c^p) ≤ v(c^p); x = (1): c₀ = 1, c₁ = −1 gives v(1) ≤ v(0), false, as the monomials coincide | agrees |
| `cartierCoeff` | `[Fact p.Prime] [ExpChar K p]` | 2.1 | p = 3, x = (t²), f = t³: C₀ = t; f = t⁵: C₁ = t | agrees |
| `isAbhyankar_iff_exists_orthogonal_pBasis` | `[CharP K p] [PerfectField k]`, A finitely generated with fraction field K, any Γ₀ | 2.3(ii′) | n = 0: both sides true with the empty family; φ-valuation: p·1 < p², both false; k = K = 𝔽_p(s): excluded by `PerfectField` ({s} orthogonal with n = 0) | true as typed |
| `CartierFrame`, `.IsOrthogonal`, `.IsAdapted` | k explicit; A any subalgebra | 2.2 | trdeg infinite: `card_eq` has no solution; k[t², t³], p = 3: (t², d = t²) is a frame, d = 1 is not | agrees |
| `FormalMotion`, `.coeffMap` | A any subalgebra | 3.1 | Taylor shift on k(t); the identity motion | agrees |
| `.Contracts` | additive Γ | 3.1 | Taylor shift at f = t, j = 1: exp(c) ≤ exp(−1) iff c ≤ −1 | agrees |
| `.IsAlgebraic` | | 3.1 | identity motion: the generating set is K | agrees |
| `.HasCutoff` | X, Γ, s, m, c, L | 3.1 | s = ∅ true; polynomial motion: b = 0, 0 ≤ exp(t·c) | agrees |
| `CappedMotion` | A, M | 4.1 | cutoff with L = `Set.univ` forces u = v; marks bound for M = {t} and the shift by t: exp(−1)·exp(c) ≤ exp(−1) iff c ≤ 0 | agrees |
| instances, `bigO`, `aboveScale`, `scaleCoefficient`, `atScale` | ℝ* an ℝ-algebra by `Hyperreal.coeRingHom` | 1.4 | R = 0: ⊥, α = id, s = 0, β = id; R = ε, C ∋ 1: β(1) = 1; C₀ ∋ 1 + ε²: β₀(1) = 1 + ε² | agrees; `Submodule.projectionOnto C (bigO R) hC.symm` is onto C along O(R) (Mathlib, LinearAlgebra/Projection) |
| `AbhyankarFromCoarsening` | k, K : Type u | 4.2 | values in ℝ·R: u trivial; φ-valuation times ε: R-hypotheses hold, conclusion false, so contraction is needed; quantifier over (C, hC) as the README says | agrees |
| `exists_finite_orthogonality_test` | k, K : Type u; hAC | 4.4 | n = 0: S = ∅, Z = {(∅, 1)}; A = k[t], k infinite: finitely many a have p ∤ ord_(t−a)(y) | agrees |
| `TropicalBound` | `[Module ℚ Γ]` | 1.5 | negation only on coincident pairs; one entry m < g would give −m > −g otherwise | same constructors as ResolutionInPositiveCharacteristicPartV |
| `entries`, `ExtensionData`, `.Refines` | A, ι, X | 1.5, 5.3 | g = v refines; X empty: the unique function is 0, `zero` applies | agrees |
| `exists_refinement` | k, K, ι, X : Type u; `[Finite ι]`; hAC | 5.4 | X empty: Z = ∅; n = 0: g = v, Z = {(∅, 1)}; the line, ι empty, M = {t}: g = v, Z = {((t), 1)} | agrees |

## README targets and the adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2(a) step 1 | v′ = β₀∘v | cost(v′) = β₀(cost(v)) by 4.1(o); contraction at β₀(c) by 3.1(b) | true | none |
| 4.2(a) step 3 | x = 3ε + 1 at R = ε, C ∋ 1, C₀ ∋ 1 + ε² | α(x) = 1; α₀(x) = 1 + ε² = α₀(α(x)); α₀(c) = 0 with c ∈ C gives c ∈ O(R) ∩ C = 0 | true | none |
| 4.2(a) step 5 | c + s·R ∈ o(R) | c = (c + sR) − sR ∈ O(R) ∩ C = 0; s·R ∈ o(R) with R > 0 forces s = 0 | true | none |
| 4.2(a), C = C₀ | — | v′ = v; the claim is the hypothesis | true | none |
| 4.2(a), hypothesis used | a value ε² at R = ε, not fixed by β | β₀(ε²) = 0: β₀ not injective | hypothesis needed | N02 |
| 4.2 Check, dependence on C | R = ε, C ∋ 1, C₀ ∋ 1 + ε² | β(1) = 1; α₀(1) = 1 + ε², s₀(1) = st(−ε) = 0, β₀(1) = 1 + ε² | true | none |
| Conventions, costs | Taylor shift; shift by t·T | σ₁(t) = 1: c ≤ −1 exactly; σ_j(t^i) = C(i, j)·t^i: c ≤ 0 exactly | true | none |
| 1.1 Check, coarsening | lexicographic ℤ² on k(s, t) | v(1/t) = (0, 1) > 0, first coordinate 0 | true | none |
| 1.2(d) | P split by value; x = (0); (s, t) for the φ-valuation | top part nonzero ⇔ v(P(x)) = max; v(s − t) ≤ −2 < −1 | true | none |
| 1.3 | O = K; k[t]_(t); rank two | v = 0; −ε·ord_t; −ε + m·ε² < 0; step 3 with f⁻¹ ∈ O, v(f⁻¹) = 0 | true | none |
| 1.4(a)–(d) | R = 0; R = ε; R = ε², x = ε; kernel ℝ·(1 + ε) | β₀ = id; β_ε(3ε + ε²) = 3ε; α(ε) > 0; 1 ↦ −ε < 0; β order-preserving re-derived from x − β(x) ∈ o(R) and idempotence | true | none |
| 1.5(a)–(d) | φ = 2·id; minimum; non-coincident negation | c(2v) = 2c(v); −max(−f, −h); contradiction with f ≤ f′ | true | none |
| 1.6 | representation of sums, multiples by r/t with r < 0, maxima | x^(m′)·y^m; x^r in the field K; comparability first | true | none |
| 2.1 | (t) for −ord_t, −ord_(1/t), −ord_(t−1); C_e(t^m) for m < 0 | distinct classes mod p; 1 − t has value −1 < 0; ⌊m/p⌋ with e = m − p⌊m/p⌋ | true | none |
| 2.2 | k[t², t³], p = 3; n = 0; k = 𝔽_p(s) | m = 3j + 2e has j ≥ 0 for m = 0 and m ≥ 2, so t²·t^j ∈ A; [K : K^p] = p with n = 0 | true | none |
| 2.3 | n = 0; line; φ-valuation | as in the Lean row | true | none |
| 2.4(o)–(iii) | y = (t + t^p); (t − 1) for −ord_(t−1); (t^(p+1)); (i) with det = 0 | λ = 0; λ = 1; λ = 0; third condition fails at −∞ | true | none |
| 3.1(c), (d) | f = a/b; smaller cost | m(σ_j f) + m(b) ≤ m(a) − j·c by induction; −(j − t)·c′ ≥ −(j − t)·c | true | none |
| 3.2 Check | k[t², t³], p = 3, x = (t²) | (1 + u)^(3/2) = (1 + u³)^(1/2) = 1 − u³: τ₃(t³) = −t⁻³; q³·τ₃(t³) = −t³³ | true | none |
| 3.3(ii), (iii) | shift by t on t²; shift by 1 for −ord_(t−1); d_i = 0 | 2t², t²; 0 > −1; hypothesis of (iii) fails at −∞ | true | none |
| 3.4 Check | Taylor shift at cost c, four ranges of c | weighted value max over i ≥ J of J(1 + c) − i: i·c at J = i for c ≥ −1, −min i for c < −1; c = 0 gives the trivial valuation | true | none |
| 3.4(iv) | f = 0; m ≤ g not assumed | entry of 0; the g-side is bounded by contraction of g alone | true | none |
| 3.5(ii) | line, c = −1, M = ∅, f = t, j = 1 | −1 ≤ 0 − 1; strictness for M from C > c and j > 0 | true | none |
| 3.6(i), (ii) | r = 1 on k[t]; evaluation at 0; valuations not trivial on F | 0 < 1; r = 1 > 0 when the kernel hypothesis fails; ν₀ = ν_r on F suffices | true | none |
| 4.1(ii) | route through (i) with B = 0, D = 1 | σ₁(y_i) = d ≠ 0, σ_j(y_l) = 0 for j > 1, tests by 3.3(ii) | true | none |
| 4.3(i) and Check | v(s) = −ε, v(t) = −ε² | dim(W ∩ O(aε + bε²)) = 2 for a ≠ 0, 1 for a = 0: R = ε² | true | none |
| 4.4 Check | A = k[t], k infinite and perfect | e·f = p·1 forces values in all classes mod p: orthogonal iff p ∤ ord_(t−a)(y) | true | none |
| 5.1–5.4 | ι = ∅; no new letters; X = ∅; n = 0; k = A = 𝔽_p(s) in its perfect closure; the induction on r | μ = m; d = c; Z = ∅; (∅, 1); d·s^(1/p) ∈ k forces d = 0; h(M) + 1 + r ≤ h(N) + r ≤ n | true | none |
| LocalFieldsRamificationPartII §5.7 (unit) | t-adic k(t); φ-valuation; rank two and its projection; trivial u with weight γ < 1 | 1 = 1 + 0; 1 < 2; 2 = 2 + 0 = 1 + 1; γ^(j₀), the X-adic valuation | true | none |
| DerivedDeRhamCohomology §0.27 (unit) | (t + t^p), (t^p); I² = 0; I = B; k = 𝔽_p(s) | J = 1, 0; (b + i)^p = b^p; excluded since a separated B with I = B is 0; one element against trdeg 0 | true | none |
| DefectOfValuedFields §8.5 (unit) | t-adic and trivial on k(t); φ-valuation; K perfect; 𝔽_p(s) | p = p·1 = 1·p; p·1 < p²; 1 = 1·1 with the empty family; {s} with n = 0 | true | none |

Library statements compared with the README in this pass (hypotheses and conclusion, from the cached files): `exists_finite_adaptedPairs_of_orbitOn` (S/CartierFrame/OrbitTransfer.lean line 391: any subalgebra A, any Γ, `ringChar k` prime, ι finite — as 5.2), `uniform_cutoff` (S/OrbitCutoff/Stabilization.lean line 394 — as 5.1(i)), `AdjustedCosts` and `exists_adjustedCosts` (S/Costs.lean lines 44 and 237 — as 5.1(ii), four properties), `symbolHeight_add_one_le` (S/SymbolHeight.lean line 193 — as 3.5(ii)), `logVolumeBound_of_jacobianDet`, `LogVolumeBound.cartierTerm_le`, `logVolumeBound_zero_iff` (S/CartierFrame/Jacobian.lean — as 2.4), `contracts_shift_of_orthogonalPMonomials`, `logVolumeBound_of_shift` (S/CartierFrame/Contraction.lean — as 3.3), `exists_shift_of_denominator`, `exists_shift`, `isAlgebraic_of_cutoff` (S/FormalMotion/Rescaling.lean — as 3.2), `exists_of_finite_tests` (S/CappedMotion/FiniteTests.lean line 352 — as 4.1(i)), `exists_shift_of_orthogonal`, `isAbhyankar_of_coarsening` (S/CappedMotion/Abhyankar.lean), `exists_last_scale`, `isAbhyankar_last_induction` (LV/FiniteRankInduction.lean — as 4.3), `exists_infinitesimal_of_subring` (LV/Center.lean), `exists_denominator` (S/CartierFrame/Denominators.lean), `CartierFrame` (S/CartierFrame/Basic.lean: length `(enatTrdeg k K).toNat`, as 2.2 reports), and the two theorems of LV/OrthogonalPBasis.lean (any Γ, as 2.3(ii′)). No hypothesis of a library statement is missing from the README's form.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations) | the unit 5.7 of this package; Layer 5 on main ends with the label 5.6 | yes: clauses (a)–(d) | C01 |
| 1.2 | DefectOfValuedFields §8.1 | main | yes: without transcendence defect, finite transcendence degree | |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | head of its open pull request (7146d9a) | yes: clause (c), every local k-subalgebra, trdeg finite | |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes: the relation, clauses (a), (b), closures in its API | |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases of fields | |
| 2.1 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes: Cartier coefficients, clause (a) | |
| 2.2 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes: frames, orthogonality, adapted pairs | |
| 2.3 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 2.3 | DefectOfValuedFields Layer 8 (its section on valuation p-bases of function fields over a perfect field) | the unit 8.5; Layer 8 on main ends with 8.4 | yes: clauses (b), (c) | |
| 2.3 | DefectOfValuedFields §8.1 | main | yes | |
| 2.4 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 2.4 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | the unit 0.27; Layer 0 on main ends with 0.26 | yes: clause (a) | C01 |
| 3.1 | JetSchemesAndArcSpaces §0.2 | main | yes: infinite-order Hasse–Schmidt derivations as algebra maps A → B⟦u⟧ | |
| 3.2 | DerivedDeRhamCohomology Layer 0 (the same section) | the unit 0.27 | yes: clauses (b), (c) | |
| 3.4 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 3.5 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit 5.7 | yes: clauses (a), (b) | |
| 3.6 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit 5.7 | yes: clause (a) | |
| 4.1 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | its §3.1(c) is compared only |
| 4.1 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit 5.7 | yes: clause (e), any nonzero weight | |
| 4.1 | DerivedDeRhamCohomology Layer 0 (the same section) | the unit 0.27 | yes: clause (c) | |
| 4.4 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 5.1 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 5.2 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 5.3 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | same head | yes | |
| 5.7 (unit) | LocalFieldsRamificationPartII §5.1, §5.3 | main | yes: composites; the Abhyankar inequality | |
| 5.7 (unit) | ClassicalAdicEtaleCohomology §5.3 | main | yes: the Gauss valuation at weight 1 | |
| 0.27 (unit) | DerivedDeRhamCohomology §0.23 | main | yes: the criterion by differentials | |
| 8.5 (unit) | DefectOfValuedFields §§0.3, 1.1, 2.5, 8.1 | main | yes: valuation bases of finite extensions and e·f; the fundamental inequality; inseparable defect; finite generation of Γ and κ | |
| 8.5 (unit) | LocalFieldsRamificationPartII §5.3 | main | yes | |
| 8.5 (unit) | DerivedDeRhamCohomology §0.23 and DerivedDeRhamCohomology Layer 0 (the same section) | main; the unit 0.27 | yes: clause (c) | |

4.2, whose needs line the repair changed, cites no other roadmap. The comparisons (ValuationsOfOrderedFields §2.3(b), SaturationAndQuantifierElimination §§0.4 and 3.2, AdicSpaces §1.2, LocalUniformization §0.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, LocalFieldsRamificationPartII §§5.1–5.2) each exist under that id and stand on no needs line.

## Dependency check

```
depcheck: 142 roadmaps, 702 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (pull request 7897 at 7146d9a)
sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 31 named and 2 instances of `Suggested.lean`, and the 6 declarations of the three units. No `set_option`, no `lemma`, no sorry'd data, no placeholder; four `sorry`, one in each headline.
- Headline theorems: the four of the Summary (1.6, 2.3, 4.4, 5.4) are stated, at the README's generality; the module docstring says so. Nothing is padding: every definition is used by a headline or by `AbhyankarFromCoarsening`, and the two instances are what `bigO` needs (the pinned Mathlib has no ℝ-module structure on ℝ*: `Hyperreal` is a `def` with its own `Field` and `LinearOrder` instances).
- Targets read: all 24 sections, the Conventions, the five Examples and Dependencies paragraphs, consumers, scope and contracts. Checks tested: the 63 Check items of the README and the 10 of the units, with the values above.
- Locators verified: 94 declaration names of the README's 25 locator groups, each found in the file named (all 65 files of the four cited folders are now readable, including S/CartierFrame/OrbitTransfer.lean, which round 1 could not read); about 30 signatures compared, listed above. None of the cited files contains `sorry` or an axiom.
- Library declarations opened at the pins: Mathlib `FiniteArchimedeanClass.closedBall`, `ball`, `mem_closedBall_iff`, `mem_ball_iff`, `ArchimedeanClass.stdPart` (0 on infinite inputs), `Submodule.exists_isCompl`, `Submodule.projectionOnto`, `Hyperreal.coeRingHom`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `Algebra.FiniteType.isNoetherianRing`, `Algebra.FormallyEtale.iff_isSeparable`, `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`; Tau Ceti `TauCeti.IsPBasis`, `IsPBasis.fintypeBasis`, `IsPBasis.coordDerivation`, `IsPBasis.derivationEquiv`, `isPBasis_iff_linearIndependent_and_span_D`.
- Sibling citations checked: the 31 rows above and the seven comparisons.
- Ownership, by object, on main and in the checkouts of the open pull requests: Abhyankar valuations are cited to DefectOfValuedFields §8.1 here as in LocalUniformization; valuation p-bases of normed (height one) fields are PadicDifferentialEquationsAndRigidCohomology §RD.0.48, which the unit §8.5 and 2.1 cite for height one, and which MetricUltraproductsOfNormedRings (open) also cites; formal motions, orbit valuations, capped motions and extension data are stated nowhere else; Cartier frames and tropical bound pairs are cited to ResolutionInPositiveCharacteristicPartV. The roadmap states nothing a roadmap on main or an open head already states.
- Supplier units: each stands at the end of its layer in the form of the layer's last unit, with a needs line, no record line, no source line and no gap wording; DerivedDeRhamCohomology and LocalFieldsRamificationPartII do not cite DefectOfValuedFields, so the unit §8.5 creates no cycle.
- Policy: the change is the folder and the three units; no pull-request number, process word, date of work or machine path in the README, the Lean file or the units.
- Filed text: 18 sections and the preamble compared; departures: none. The filed §12 is carried as corrected: the row `corrected:` of the round-1 repair's report matches F01 of round 1, with the filed wording (one fixed complement, "proved in the collection's Lean development") beside the new one. The filed §1 statement is carried as the citation of ResolutionInPositiveCharacteristicPartV §1.3(c); Part II's additions follow their text to the three units.

## Not verifiable

- The truth of (AC)_k and of the steps taken by statement in 3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2: they are the library's, and nothing was built. That `isAbhyankar_of_coarsening` lies in the import closure of the library's affine resolution module was not checked.
- Elaboration: I ran no Lean; the comparison of binders rests on the recorded elaborated types.
- The designs of ResolutionInPositiveCharacteristicPartII, PartIV, PartVI and PartVII are board texts not yet accepted as packages; I read PartVII's §7.3 and PartII's consumer lines in the board checkout, not at their own heads.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` reuses declaration names and statement shapes of github.com/openai/math, lean/OAI (S/Extension.lean, S/CappedMotion/Basic.lean, S/FormalMotion/Cutoff.lean, VF/Scale.lean): `ExtensionData`, `Refines`, `exists_refinement`, `CappedMotion`, `HasCutoff`, `atScale`. The filed text reports Apache-2.0 with an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "785e20c009c92b2913d15e7879c3cf2455a85622", "job": "RT-ResolutionInPositiveCharacteristicPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
