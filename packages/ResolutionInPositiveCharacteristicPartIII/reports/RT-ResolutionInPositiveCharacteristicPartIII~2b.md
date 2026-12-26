<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45787#issuecomment-8083208209 -->
Red team round 2 pass b (claude) of 785e20c

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (OAI26lib, 22 of its files opened at commit 25d68c0, their docstrings and module headers set beside the README's definitions, routes and the docstrings of `Suggested.lean`), none shared beyond technical terms of two or three words; largest share OAI26lib, 25 of 25 source locators; contents compared with OAI26lib's folder tree and import lines: independent (each layer draws on several folders, and the order of the layers is forced by the needs of 1.6, 2.3, 3.3, 4.4 and 5.4).

**Research link:** 5.4 is the refinement theorem that OAI26lib (OpenAI, 2026) proves as `exists_refinement` (S/Extension.lean) and uses in its graded affine resolution; through ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristic it stands behind the divisor-class and Tate–Shafarevich statements of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README's Summary and on the source file read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries all four headlines and (AC) (declarations opened at commit 25d68c0; unrefereed). Field test passes on its own: valuation theory of function fields in characteristic p.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 12 passages compared with 1 source (OAI26lib, 22 of its files opened at commit 25d68c0, their docstrings and module headers set beside the README's definitions, routes and the docstrings of `Suggested.lean`), none shared beyond technical terms of two or three words; largest share OAI26lib, 25 of 25 source locators; contents compared with OAI26lib's folder tree and import lines: independent (each layer draws on several folders, and the order of the layers is forced by the needs of 1.6, 2.3, 3.3, 4.4 and 5.4).

Research link: 5.4 is the refinement theorem that OAI26lib (OpenAI, 2026) proves as `exists_refinement` (S/Extension.lean) and uses in its graded affine resolution; through ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristic it stands behind the divisor-class and Tate–Shafarevich statements of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README's Summary and on the source file read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries all four headlines and (AC) (declarations opened at commit 25d68c0; unrefereed). Field test passes on its own: valuation theory of function fields in characteristic p.

**Summary.** Accepted; three small corrections and one format note, none blocking. The one finding of round 1 (both passes) is repaired, and the repair is correct: I recomputed the new clause 4.2(a) step by step and on the instance of its Check. The full pass was run again on all 24 sections, the three supplier units and the 31 declarations; every statement I could compute holds, every cross-roadmap citation resolves to a section that states what is used, and the 22 source files opened bear out the statements taken from them.

## Round 1 findings at this head

- **Round 1, pass a F01 and pass b F01 (P2), (AC)_k made for every complement while the library and the filed text fix one: repaired.** 4.2 now has clause (a), "Independence of the complement", with a five-step route (lines 770–778), and the status reads "The collection's formal development proves it, at the declaration above, for the scales of the one complement of O(R) that it fixes for each R (VF/Scale.lean); by (a), T1, that gives the statement as made here, for every complement" (line 796). Witness that the premise holds: OAI26lib, VF/Scale.lean, `aboveScaleLinear R := (exists_aboveScale R).choose`, with the complement taken from `Submodule.exists_isCompl` (OAI26lib Scale.lean lines 47–60 of the file), and `isAbhyankar_of_coarsening` takes no complement (S/CappedMotion/Abhyankar.lean, file lines 89–95). Witness that the repair is right: with v′ = β₀∘v, (1) contraction passes by 3.1(b) and 4.1(o); (2) β₀ fixes the values of v′ by idempotence; (3) α₀∘β₀ = α₀ and α₀ = α₀∘α since x − α(x) ∈ O(R) = ker α₀, and α₀(c) = 0 with c ∈ C forces c ∈ C ∩ O(R) = 0; (4) the C₀-form applies; (5) c + s·R ∈ o(R) ⊆ O(R) forces c = 0, then s·R ∈ o(R) forces s = 0, so β₀ is injective on C + ℝ·R. No new error: the Check "The hypothesis on R depends on the complement" computes α₀(1) = 1 + ε², s₀(1) = st(−ε²/ε) = 0, β₀(1) = 1 + ε² ≠ 1 = β(1), which I confirm. The docstring of `AbhyankarFromCoarsening` and the module docstring say the same.
- **Pass a C02 and pass b C02 (the sign in the Check of 3.2): repaired.** Line 551 reads "t − T/t + T²/t³ + T³/t⁵ + …". Recomputed: in characteristic 3 the coefficients of (1 + u)^(1/2) are 1, 1/2 ≡ −1, −1/8 ≡ 1, 1/16 ≡ 1; the cube is 1 − u³ + …, so τ_3(t³) = −t⁻³ and q³·τ_3(t³) = −t³³ for q = t¹².
- **Pass a C03: repaired.** Downstream consumers, line 1029: "By 4.2(a), the statement for one complement of O(R), for each R > 0, gives it for every complement."
- **Pass b C01: repaired.** The unit for DefectOfValuedFields §8.5 now defines valuation p-bases for every valued field of characteristic p and says "By §2.5 that equality says that K is inseparably defectless" and that the "if" of (b) "is also the inseparable case of §8.2". Checked against DefectOfValuedFields §2.5 on main (the equality [K : Kᵖ] = [Γ : pΓ]·[κ : κᵖ] for finite p-degree) and on four instances (table below). No new error.
- **Pass b C03: repaired.** Downstream consumers, lines 1019 and 1028: "Its own argument uses the cases it needs of seven statements here" (seven bullets follow) and "They are owned here, at the generality stated here".
- **Pass a N02 ("written for this roadmap"): repaired.** The phrase occurs nowhere in the README or the units.
- **Pass a C01, pass b N01 (shared supplier ids) and pass a N01 (needs lines by layer and title): not changed, by design of the repair.** See C01 below.

## C01 — The id 0.27 of the new DerivedDeRhamCohomology section is taken, at the head this roadmap depends on, by another section

A reader who resolves "clause (c) of DerivedDeRhamCohomology §0.27" (Conventions, line 61, and sixteen further places) against ResolutionInPositiveCharacteristicPartV, which this roadmap needs and which therefore merges first, finds there `### 0.27 p-bases of local rings and regularity over a perfect field`, the section the README itself cites by title in 2.1 as a different one. Likewise LocalFieldsRamificationPartII §5.7 is, at the head of ValuationsOfOrderedFields, "Overrings and convex subgroups". The second to merge renumbers its addition and its citations; for DerivedDeRhamCohomology that is certainly this roadmap. The `*Needs:*` lines already cite the units by layer and title and survive; the prose citations by id (Conventions, 2.4, 3.2, 4.1, Scope, the contracts, and "README 0.27(a)" in the unit's Lean docstrings) are what must follow the new id at the port.

## C02 — The list of where a prime characteristic is assumed leaves out 2.2

Conventions, "Assumed" (line 57), lists 2.2(i) among the statements with k perfect, and 2.1, 2.4, 3.3 and 5.2 as those assuming only a prime characteristic. Section 2.2 opens with "Let k be a field with p = `ringChar k` prime" for its definitions (denominators, frames) and for (ii), which need no perfectness; they are in neither list, so the list reads as if 2.2 outside (i) assumed nothing. Adding "2.2 (definitions and (ii)), with p = char k" to the second list makes it complete.

## C03 — "The localisation of k(t)[s] at s" in the Check of 1.1 means the localisation at the prime (s)

In the Check "Coarsening" (line 125) the ring of the first-coordinate coarsening is called "the localisation of k(t)[s] at s". Read as inverting s this is k(t)[s, s⁻¹], which is not the ring meant: 1/s has value +1 there. The ring of −ord_s on k(t)(s) is k(t)[s] localised at the prime ideal (s), written k(t)[s]_(s) as 1.3 writes k[t]_(t). The rest of the Check (1/t lies in it and not in O_v, since v(1/t) = (0, 1) > 0) is right.

## N01 — "that section" in the Dependencies paragraph of Layer 3

"3.6 needs 1.2 and that section" (line 704) names LocalFieldsRamificationPartII's section by a pronoun; the `*Needs:*` line of 3.6 has the full citation, so no edge is lost, but the paragraph would read on its own with the citation written out as for 3.5.

## Declarations of Suggested.lean

31 named declarations and 2 instances read; elaborated types compared with the README. No section binder is lost (each `def` and `structure` carries its binders in its own signature or in a `variable` its type mentions).

| declaration | section, context | README | compared |
|---|---|---|---|
| `value` | Values; `Valuation R Γᵐ⁰` | 1.1 | `WithZero.log (v f)`; at v f = 0 gives 0, as "0 otherwise" |
| `IsPL` | Values; `Module ℚ V` | 1.5 | six constructors = 0, P, +, max, ℚ-multiples, agreement on s |
| `valueFunctions` | Values | 1.5 | range of f ↦ (v ↦ value v f) |
| `exists_ultralimit` | `[Algebra.EssFiniteType k K]`, any I | 1.6 | same quantifiers; trivial on k on both sides; library statement identical (S/FieldValues.lean) |
| `HasIndependentSymbols` | CommRing B, any Γ₀ | 1.2(d) | v(x_i) ≠ 0 and v(x^α) ≤ v(P(x)); x = (0) excluded by the first clause; x = (t, t) fails at P = X₁ − X₂ |
| `symbolTrdeg`, `IsAbhyankar` | same | 1.2(d) | supremum in ℕ∞; r = 0 always admitted (constants) |
| `pSum`, `HasOrthogonalPMonomials` | Field K, any Γ₀ | 2.1 | N = 0 gives v(c^p) ≤ v(c^p), true |
| `cartierCoeff` | `[ExpChar K p]` | 2.1 | `fintypeBasis` at e is ∏ x_i^(e_i) (`TauCeti.IsPBasis.fintypeBasis_apply`), so f = Σ C_e^p x^e |
| `isAbhyankar_iff_exists_orthogonal_pBasis` | `[CharP K p] [PerfectField k]`, A f.g., fraction field, any Γ₀ | 2.3(ii′) | both conjuncts; length as `(n : Cardinal) = Algebra.trdeg k K` |
| `CartierFrame`, `.IsOrthogonal`, `.IsAdapted` | Frames | 2.2 | infinite trdeg: no frame, as the README says |
| `FormalMotion`, `coeffMap`, `Contracts`, `IsAlgebraic`, `HasCutoff` | Motions | 3.1 | `m(σ_j f)·exp(j•c) ≤ m f`; cutoff bound `u(b_t)·exp(j•c) ≤ exp(t•c)` |
| `CappedMotion` | Capped | 4.1 | X = all valuations, s = trivial on k, m = id, L = univ; same fields as the library's |
| instances `Algebra ℝ ℝ*`, `PosSMulMono ℝ ℝ*` | Scales | 1.4 | `Hyperreal` is a `def`, so no instance of the germ type applies: no second structure |
| `bigO`, `aboveScale`, `scaleCoefficient`, `atScale` | Scales; complement explicit | 1.4 | `projectionOnto C (bigO R) hC.symm` projects onto C along O(R) (Mathlib: `projectionOnto (h : IsCompl p q) : E →ₗ p`) |
| `AbhyankarFromCoarsening` | `(k : Type u)` | 4.2 | quantifies over C and hC; u = α_R∘v through `WithZero.map'` |
| `exists_finite_orthogonality_test` | `{k K : Type u}` | 4.4 | as README; library statement identical up to (AC) |
| `TropicalBound`, `entries` | any ordered ℚ-module | 1.5 | negation on coincident pairs only |
| `ExtensionData`, `.Refines` | Refinement | 5.3 | fields match the library's structure, renamed |
| `exists_refinement` | `{k K ι X : Type u}`, `[Finite ι]` | 5.4 | hypotheses = the library's (perfect, prime `ringChar`, `CharP`, `EssFiniteType`, `FiniteType`, `IsFractionRing`) plus (AC) |

Headlines: 1.6, 2.3, 4.4, 5.4; all four are stated, none through a stand-in. Padding: none found (every definition is used by a headline or by `AbhyankarFromCoarsening`).

## README targets and the adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, log valuation | ord_t at (1, t − 1) | ord_t(t) = 1 > 0 = max(0, 0) | witness right | none |
| Conventions, costs | Taylor shift, f = t; shift by t | m(1) + c ≤ −1 ⇒ c ≤ −1; σ_j(t^i) = C(i,j)·t^i ⇒ c ≤ 0 | right | none |
| 1.1(c) | c, c⁻¹ ∈ k | 0 ≤ w(c), 0 ≤ −w(c) | true | none |
| 1.1 Check, coarsening | v(s) = (−1, 0), v(t) = (0, −1) | u(1/t) = 0, v(1/t) = (0, 1) > 0 | true; wording C03 | C03 |
| 1.2(d) | P_γ the top part of P; x = (0); x = (t, t); r = 0 | P_γ(sym x) = in_γ(P_γ(x)); (0) passes the inequality and is excluded by v ≠ −∞; (t, t): v(t) ≤ v(0) fails | iff holds both ways | none |
| 1.2 Checks | φ = t + a₂t² + … | v(s − t) = −ord(φ − t) ≤ −2 < −1 | true | none |
| 1.3 | f ∈ O_v ∖ O | f⁻¹ ∈ O, v(f⁻¹) = 0, second condition gives f ∈ O | true | none |
| 1.3 Check, rank two | s/t^m | −ε + m·ε² < 0 | true | none |
| 1.4(a)–(d) | R = 0; R = ε; x = 3ε + ε²; R = ε², x = ε | α₀ = β₀ = id, o(0) = {0}; β_ε(3ε + ε²) = 3ε; α_(ε²)(ε) > 0; β(β x) = β x since α(R) = 0 | true | none |
| 1.4(d), β | α(x) = α(y), s(x) < s(y) | y − x − qR = (Δs − q)R + o(R) > 0 | true | none |
| 1.4 Check, convexity | projection along ℝ(1 + ε) | 1 = (1 + ε) − ε ↦ −ε < 0 | true | none |
| 1.4, Mathlib balls | `mem_closedBall_iff`, `mk_le_mk` | c ≤ mk a ⇔ ∃ n, |a| ≤ n·|R| | O(R), o(R) as claimed | none |
| 1.5(a) | φ = 0; φ = 2·id | c(trivial) = 0 = φ(c(v)); max(2a, 0) = 2·max(a, 0) | true | none |
| 1.5(c) | negative multiple; agreement on s | neg on (f, f), then scale; weaken both sides | true | none |
| 1.6 | principal U; v_i = −ord_t/(i + 1) | w = v_(i₀); O_w = k[t]_(t), value(t) ≤ 0 transfers | true | none |
| 1.6 route | multiple by r/t with r < 0, r = 0 | x^r in the field; x⁰ = 1, value 0 | representation holds | none |
| 2.1(b) | a_i^p·x_i | x′^e = (a^e)^p·x^e, absorbed in c_e | true | none |
| 2.1 Checks | C_e(t^m), m < 0; g = −ord_(t−1) | t^m = (t^⌊m/p⌋)^p·t^e; g(1 − t) = −1 < 0 | true | none |
| 2.2(i) | A = k[t², t³], p = 3 | m = 3j + 2e with e ≡ 2m: j ≥ 0 for m = 0, 2, 3, 4, 5, …; t²·t^j ∈ A | true | none |
| 2.2 Check, n = 0 | k = 𝔽_p(s) = A = K | [K : K^p] = p, a frame has 0 elements | true | none |
| 2.3 | trivial v on k(t); n = 0; the φ-valuation | (t) orthogonal (sum nonzero has value 0); every v trivial; e·f = p < p² | true | none |
| DefectOfValuedFields §8.5(b), ⇒ | e ≤ p^rr, f ≤ p^trdeg | p^n = e·f ≤ p^(rr + trdeg) ≤ p^n | true | none |
| §8.5, general sentence | 𝔽_p(t); φ-valuation; K perfect; 𝔽_p(s) trivial | p = p·1; p² > p·1; 1 = 1·1; p = 1·p | true | none |
| 2.4(i) | terms of det(D_j y_i) | value ≤ Σ v(y_i) − Σ c_j; λ ≤ Σ v(x_i) − Σ w_i + b | true | none |
| 2.4(ii) | deg f = 0; e_i ≥ 1 | C_(e−1_i)(∂_i f) = e_i·C_e(f) since e_i^p = e_i in 𝔽_p; bound deg(f)·b ≤ N(p − 1)·b | true | none |
| 2.4 Checks | y = t + t^p; y = t − 1 at g; y = t^(p+1) | λ = 0; λ = 1; J = t^p, λ = 0 | true | none |
| 3.1(c), (d) | f = a/b; smaller cost | m(σ_j f) + m(b) ≤ m(a) − jc; (t − j)·c grows as c falls, t ≤ N < j | true | none |
| 3.2 Check | p = 3, A = k[t², t³] | τ(t) = t − T/t + T²/t³ + T³/t⁵; τ_3(t³) = −t⁻³; rescaled −t³³ ∈ A | true | none |
| 3.3(ii) | d = 0; r ≥ 1 | σ = id; pr ≤ j ⇒ r < j | true | none |
| 3.3(iii) | det = ∏ d_i | Σ m(d_i) ≥ Σ w_i − Σ c_i − N·b | bound N·b | none |
| 3.4 Check, orbit | f = t^i, c ≥ −1, c < −1; f = t + t², c = 0 | −i + j(1 + c), maximal at j = i: i·c; empty word: −i; Gauss g with weight max(c, −1) is contracted and ≥ m, so bounds every word; μ(f) = 0 > m(f) = −1 | true | none |
| 3.4(iv) | f = 0; σ_w f = 0 | entry of 0; such words dropped (value 0 ≠ −∞) | true | none |
| 3.5(ii) | M = ∅, N = {t}; h(M) = ∞ | 1 ≤ 1; ∞ + 1 ≤ ∞ | true | none |
| 3.5 route | minimal relation of z′ over B | b₀ ≠ 0 is a multiple of z′, constant term 0, yet b₀ ∈ B | contradiction holds | none |
| 3.6(i) | S = k[t], ν₀ = 0, ν₁ = deg; ψ = evaluation at 0; S a field | 1 ≤ 1; ψ(t) = 0 with ν₁(t) = 1 excluded; on a field ν₀ ≤ ν₁ forces equality, so r = 0 | true | none |
| 3.6(i), tie | ν_i(tb) < ν_(i+1)(tb) = ν_(i+1)(a) = ν_i(a) | ν_(i+1)(tb + a) ≥ ν_i(tb + a) = ν_i(a) | true | none |
| 3.6(ii) | S = k[t], x = (t) | u(Σ a_i t^i) ≤ max(−i) = v(f) | true | none |
| 4.1(i) | D = 0 | σ fixes y, so σ = id, first hypothesis fails: vacuous | consistent | none |
| 4.1(ii) | line, Taylor shift | c = v(t) − v(1) = −1, D = 1, B = 0 | true | none |
| 4.2(a) | C = C₀; R = ε, C ∋ 1, C₀ ∋ 1 + ε² | v′ = v; β₀(m) = m(1 + ε²), injective on ℤ | true | none |
| 4.2 Check, contraction needed | ε·(φ-valuation) | values in ℤε, α_ε∘v trivial, trdeg gr = 1 < 2 | true | none |
| 4.3(i) | v(s) = −ε, v(t) = −ε² | dim W ∩ O(ε²) = 1 < 2; R = ε²; β injective (a·α(ε) + c·ε² = 0 ⇒ a = c = 0) | true | none |
| 4.3(ii) | Π ≡ true | hypothesis fails by 4.2's Check | consistent | none |
| 4.4 route (b) | index set of pairs | sets {J′ ≥ J} have the finite intersection property | true | none |
| 4.4 Check | A = k[t], −ord_(t−a) | (y) orthogonal ⇔ p ∤ ord_(t−a)(y) (f = 1, so values of 1, y, …, y^(p−1) must be distinct mod p); nonzero order at finitely many a | true | none |
| 5.1(ii) | bid at discount t | weighted value − t·(new degree) ≤ m(f) ⇔ t ≥ bid | true | none |
| 5.2 Check | k = A = 𝔽_p(s), K perfect closure | d·s^(1/p) ∈ k ⇒ d = 0 | true | none |
| 5.3(a), Check | g = v; X = ∅ | entry pair (value_v f, value_v f); the only function on ∅ is 0 | true | none |
| 5.4 route | r = 0; step | h ≤ n; h(M) + 1 + r ≤ h(N) + r ≤ n | true | none |
| 5.4 Checks | n = 0; line | Z = {(∅, 1)}; Z = {(t, 1)}, v(1) = g(1) | true | none |
| LocalFieldsRamificationPartII §5.7(d) | lexicographic rank two and its coarsening | 2 = 2; rr(φΓ) + rr(ker) + trdeg κ_v ≤ rr(φΓ) + trdeg κ_(φ∘v) | true | none |
| §5.7(e) | u trivial, t = γ < 1; t = 1 | u_γ = γ^(least j): X-adic; t = 1: trivial | true | none |
| DerivedDeRhamCohomology §0.27(b) | I² = 0 | (a + i)^p = a^p; multiplicativity through x^(e+e′) = (x^q)^p·x^ρ and b^(e+e′) = (b^q)^p·b^ρ | true | none |
| §0.27(c) | k = 𝔽_p(s), K = k(s^(1/p)) | p-basis of one element, trdeg 0 | perfectness needed | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations) | the unit 5.7 of this package, a bold label after 5.6 on main | yes: clauses (a)–(d) | id shared, C01 |
| 1.2 | DefectOfValuedFields §8.1 | main | yes: without transcendence defect | |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | its open head 7146d9a | yes: clause (c), domination, finite transcendence degree | |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes: tropical bound pairs, clauses (a), (b), closure in its API | |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases of fields | |
| 2.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes: Cartier coefficients, clauses (a), (c) | |
| 2.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes: frames, orthogonality, adapted pairs | it fixes A with fraction field K; the README says how it reads them |
| 2.3 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | |
| 2.3 | DefectOfValuedFields Layer 8 (its section on valuation p-bases of function fields over a perfect field) | the unit 8.5 of this package | yes: clauses (b), (c) | |
| 2.3 | DefectOfValuedFields §8.1 | main | yes | |
| 2.4 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | |
| 2.4 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | the unit 0.27 of this package | yes: clause (a) | id shared, C01 |
| 3.1 | JetSchemesAndArcSpaces §0.2 | main | yes: infinite-order Hasse–Schmidt derivations as algebra maps to power series | |
| 3.2 | DerivedDeRhamCohomology Layer 0 (same section) | unit 0.27 | yes: clauses (b), (c) | |
| 3.4 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | |
| 3.5 | LocalFieldsRamificationPartII Layer 5 (same section) | unit 5.7 | yes: clause (a) | |
| 3.6 | LocalFieldsRamificationPartII Layer 5 (same section) | unit 5.7 | yes: clause (a) | |
| 4.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | |
| 4.1 | LocalFieldsRamificationPartII Layer 5 (same section) | unit 5.7 | yes: clause (e) | |
| 4.1 | DerivedDeRhamCohomology Layer 0 (same section) | unit 0.27 | yes: clause (c) | |
| 4.4 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | |
| 5.1 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | |
| 5.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | |
| 5.3 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | |
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | open head | yes | |
| 5.7 | LocalFieldsRamificationPartII §5.1, §5.3 | main | yes: composed valuations; the Abhyankar inequality | |
| 5.7 | ClassicalAdicEtaleCohomology §5.3 | main | yes: the Gauss valuation max_i \|a_i\|, its multiplicativity and extension to K(T) | |
| 0.27 | DerivedDeRhamCohomology §0.23 | main | yes | |
| 8.5 | DefectOfValuedFields §§0.3, 1.1, 2.5, 8.1 | main | yes: valuation bases; the fundamental inequality; finite p-degree; finitely generated Γ and κ | |
| 8.5 | LocalFieldsRamificationPartII §5.3 | main | yes | |
| 8.5 | DerivedDeRhamCohomology §0.23 and Layer 0 (same section) | main; unit 0.27 | yes: clause (c) | |

The three units were read as additions: each stands at the end of its layer in the form of the layer's last unit (a bold label after **5.6**, `###` headings after 0.26 and 8.4), in the supplier's generality, with a route that derives it from the sections its needs line cites, no source line and no record line. `IsWithoutTranscendenceDefect` and `DerivedDeRham.IsPBasis`, which the units' Lean uses, are declared in the suppliers' files on main.

## Dependency check

```
depcheck: 142 roadmaps, 702 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 31 named and 2 instances; elaborated types compared with the README for all of them; no lost binder, no `set_option`, no `lemma`, no sorry'd data, 4 `sorry` (the four headlines).
- Targets read: 24 sections of the README and 3 supplier units, every line; 54 rows of computed instances above.
- Locators verified: 22 files of OAI26lib opened at commit 25d68c0 (Extension, Scale, CappedMotion/{Basic, FiniteTests, Abhyankar, Orthogonality}, CartierFrame/{Basic, OrbitTransfer}, Costs, OrbitCutoff/Stabilization, FormalMotion/{Rescaling, Cutoff, Orbit, OrbitFamily}, SymbolHeight, FieldValues, CommonMax, LV/{Chain, AbhyankarExtension, FiniteRankInduction, OrthogonalPBasis, Abhyankar}); the declarations named in 1.4, 1.6, 2.3, 3.2, 3.4, 3.5, 3.6, 4.1, 4.2, 4.3, 4.4, 5.1, 5.2, 5.3 and 5.4 exist there with the hypotheses the README states.
- Checks tested: the 63 Check bullets of the README and the 10 of the three units, each evaluated as read (the table above shows the computed ones); all true, none vacuous (each fails for a named wrong variant: the min convention, a non-convex complement, the shift without rescaling, evaluation at 0, the test without contraction).
- Sibling citations checked: 31 needs-line citations (table) and 9 comparison citations (ValuationsOfOrderedFields §2.3(b), SaturationAndQuantifierElimination §§0.4 and 3.2, AdicSpaces §1.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, LocalUniformization §0.2, LocalFieldsRamificationPartII §§5.1–5.2, DefectOfValuedFields §0.3, ResolutionInPositiveCharacteristicPartV §3.1(c)); all exist. ResolutionInPositiveCharacteristicPartVII §7.3 exists in that roadmap's design on the board and proves (AC)_k as the README says.
- Library declarations at the pins: `TauCeti.IsPBasis`, `.fintypeBasis`, `.fintypeBasis_apply` (FieldTheory/Frobenius/PBasis.lean), `.coordDerivation` (RingTheory/Derivation/PBasis.lean), `.derivationEquiv` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (RingTheory/Kaehler/PBasis.lean); Mathlib `FiniteArchimedeanClass.closedBall`, `.ball`, `mem_closedBall_iff`, `ArchimedeanClass.stdPart`, `Submodule.exists_isCompl`, `Submodule.projectionOnto`, `Hyperreal.coeRingHom`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `RingHom.rangeRestrictFieldEquiv`, `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`, `Algebra.FormallyEtale.iff_isSeparable`. No pinned declaration states a headline. The valuation folders of the pinned Mathlib and Tau Ceti have no graded ring of a valuation (no initial forms or principal symbols), and no file about p-bases has a Jacobian criterion. Mathlib's `Polynomial.gaussNorm v c` (RingTheory/Polynomial/GaussNorm.lean) is the weighted Gauss norm of a real-valued `v`, a real number and not a `Valuation` with values in an arbitrary Γ₀, so it does not state clause (e) of the new LocalFieldsRamificationPartII section; ClassicalAdicEtaleCohomology §5.3 already records the comparison with it for weight 1.
- Ownership against open work: searched the open heads and main for log valuations, formal motions, capped motions, Cartier frames, tropical bound pairs, orbit valuations and the symbol height; formal motions, capped motions, orbit valuations and the symbol height occur nowhere else, the two hits on main for the other words are unrelated uses (a pivot valuation, a Cartier operator), and the only other owner is ResolutionInPositiveCharacteristicPartV (frames, Cartier coefficients, tropical bound pairs, domination), which the README cites and whose notions `Suggested.lean` restates in this roadmap's own namespace.
- Policy: the pull request changes only this package's folder; no machine path, pull-request number or process narrative in the README, the Lean file or the units.
- Filed text: 18 sections and the preamble compared; departures: none (§12 is carried as corrected by the round-1 finding F01 of both passes; §1's statement is carried as the citation of ResolutionInPositiveCharacteristicPartV §1.3(c); the filed additions follow their text to LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5).

## Not verifiable

- That `isAbhyankar_of_coarsening` is in the import closure of the library's affine resolution theorem: the declaration is a proved theorem in the file read, but I did not trace the closure, and nothing was built.
- The interior of the four outlines marked T2 (3.2 rescaling, 3.4(ii), 4.1(i), 5.1(i), 5.2): their statements were compared with the library's declarations; their proofs there were not followed line by line.
- The LeanSearch half of the library near-match search returned errors; duplication was checked by grep of the pinned sources instead.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` follows github.com/openai/math, lean/OAI/AlgebraicGeometry/Resolution/Simultaneous (Extension.lean, CappedMotion/Basic.lean, FormalMotion/Cutoff.lean) in structure and statements, with fields renamed; the filed text reports Apache-2.0 with an unfilled copyright line.
- **Decision coverage.** Decision 1 describes the OpenAI collection as "tensor geometry and what is built on it"; the declarations carrying the headlines lie in its resolution and ring-theory folders. The decision was applied by the source, as in the earlier rounds.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "785e20c009c92b2913d15e7879c3cf2455a85622", "job": "RT-ResolutionInPositiveCharacteristicPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
