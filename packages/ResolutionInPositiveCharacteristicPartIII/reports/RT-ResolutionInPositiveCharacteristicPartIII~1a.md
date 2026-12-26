<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45787#issuecomment-8081479700 -->
Red team round 1 pass a (claude) of b190c3e

Verdict: needs_changes

**Source independence:** 10 passages compared with 1 source (OAI26lib, 29 of its files read at commit 25d68c0), none shared beyond technical terms of two or three words; largest share OAI26lib, 24 of 24 source locators (every section cites it and no other source); contents compared with OAI26lib (its folder tree and import lines): independent, the five layers each draw on several of its folders and their order is forced by the needs of 4.4 (1.6, 2.3, 3.3) and 5.4 (4.4, 5.1, 5.2).

**Research link:** The four headlines restate statements of the formal library of the OpenAI Math Release (OpenAI, 2026): simultaneous refinement is the first named input from which ResolutionInPositiveCharacteristicPartII derives the graded affine statement behind the log resolution statement of ResolutionInPositiveCharacteristic. Rests on the README's Summary and on OAI26lib, S/Extension.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headlines and (AC). The field test passes: valuation theory of function fields in characteristic p.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) (AC)_k is stated for every complement of O(R), the filed statement and the cited declaration fix one, and the README gives no argument that the two agree

   Why it matters. Both conditional headlines (4.4 and 5.4, `exists_finite_orthogonality_test` and `exists_refinement`) take `AbhyankarFromCoarsening k` as their hypothesis, and 4.2 gives it the status "proved in the collection's formal development at the declaration above". As written the hypothesis is formally stronger than the statement that status belongs to, so the headlines are conditional on more than the filed text makes them conditional on, and the roadmap that is to prove (AC)_k is pointed at a term that proves less than what is asked.

   How I know. In 4.2 (README line 766) and in the docstring and body of `AbhyankarFromCoarsening` (`Suggested.lean`, the binders `∀ (C : Submodule ℝ ℝ*) (hC : IsCompl (bigO R) C)`), the statement is "made for every choice of the complement C of 1.4". The filed text, §2 of board issue 40707, says "fix a complement and let α_R be the projection along O(R) onto it", and its §12 states the named input with that α_R and β_R. The library does the same: in VF/Scale.lean the projection is obtained from an existence statement by a choice (OAI26lib, Scale.lean lines 47–60, `exists_aboveScale` and `aboveScaleLinear`), and `isAbhyankar_of_coarsening` (S/CappedMotion/Abhyankar.lean, lines 89–95) is a theorem about that one chosen projection for each R. The package's own report records the change ("the statement is now made for every complement") as "same statement", without a bridge. The hypothesis "β_R fixes every value of v" does depend on C (it says that the value group lies in C ⊕ ℝ·R), so the two forms are not the same proposition by inspection.

   They are equivalent, and the roadmap already has every ingredient. Fix R > 0 and complements C, C′ of O(R), with scales α, β and α′, β′; assume the statement for C, and let v satisfy its hypotheses for C′. Put v′ = β∘v.

   - β is injective on the value group of v: a value x with β(x) = 0 lies in o(R) (1.4(b) for C), so β′(x) = 0 (1.4(b) for C′), and β′(x) = x by hypothesis.
   - Every capped motion for M contracts v′ at its cost (3.1(b) with 4.1(o), as in step 6 of 4.3), and β fixes the values of v′ (idempotence, 1.4(a)).
   - α∘v′ = α∘v (1.4(c)). The maps α and α′ are order-preserving with the same kernel O(R) (1.4(b)), so α∘v and α′∘v differ by an order isomorphism of their value groups, and α∘v is Abhyankar because α′∘v is (1.2(b)).
   - The statement for C gives v′ Abhyankar, and 1.2(b) (β injective on values) gives v Abhyankar.

   The smallest repair. Keep the definition as it is, and add to 4.2 one clause to prove, "(a) *Independence of the complement*: for R > 0, if the statement holds for one complement of O(R), it holds for every complement", with the route above (it needs only §§1.2, 1.4, 3.1 and 4.1, which 4.2's needs line has apart from §3.1). Then reword the status so that it says what the declaration proves: the library proves the statement for the complement it fixes for each R, and (a) gives (AC)_k. Tested on the instance that showed the gap: with (a), `AbhyankarFromCoarsening k` follows from the library's statement for its chosen projections, and the hypotheses of 4.4 and 5.4 are again those of the filed §§14 and 18.

**Summary.** One finding (P2), three small corrections and two format notes. The finding is about the named statement (AC)_k: the package states it for every complement of O(R), the filed text and the cited library declaration state it for one fixed complement, and nothing in the README connects the two, although a four-line argument from the roadmap's own 1.2(b), 1.4, 3.1(b) and 4.1(o) does. Everything else I computed or opened holds: the four Lean headlines say what the README says, every supplier citation resolves and states what is used, the three supplier units are true and placed by the rule, and the dependency and section checks are clean.

Source independence: 10 passages compared with 1 source (OAI26lib, 29 of its files read at commit 25d68c0), none shared beyond technical terms of two or three words; largest share OAI26lib, 24 of 24 source locators (every section cites it and no other source); contents compared with OAI26lib (its folder tree and import lines): independent, the five layers each draw on several of its folders and their order is forced by the needs of 4.4 (1.6, 2.3, 3.3) and 5.4 (4.4, 5.1, 5.2).

Research link: The four headlines restate statements of the formal library of the OpenAI Math Release (OpenAI, 2026): simultaneous refinement is the first named input from which ResolutionInPositiveCharacteristicPartII derives the graded affine statement behind the log resolution statement of ResolutionInPositiveCharacteristic. Rests on the README's Summary and on OAI26lib, S/Extension.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headlines and (AC). The field test passes: valuation theory of function fields in characteristic p.

## C01 — Two of the three new supplier sections carry an id that another open roadmap also adds to the same supplier

DerivedDeRhamCohomology §0.27 is added here (*p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*) and by ResolutionInPositiveCharacteristicPartV at the head of its open pull request (*p-bases of local rings and regularity over a perfect field*); LocalFieldsRamificationPartII §5.7 is added here (*the graded ring of a valuation and Gauss valuations*) and by the package ValuationsOfOrderedFields. The second to merge renumbers its addition and its citations. For DerivedDeRhamCohomology that is this roadmap, since ResolutionInPositiveCharacteristicPartV is its supplier and earlier in the merge order: the citations "DerivedDeRhamCohomology §0.27" at README lines 61, 72, 431, 474, 542, 545, 752, 1040, 1068, 1089 and 1094 will then name the other section. I compared the two DerivedDeRhamCohomology units clause by clause: they do not overlap (formal smoothness and regularity of local rings there; the Jacobian criterion, unique lifts with prescribed values, and separating transcendence bases here).

## C02 — The expansion of τ(t) in the Check of 3.2 continues with a plus sign, not a minus

In the Check "The rescaling is needed" (README line 551) the lift is written `t − T/t + T²/t³ − …`. The next term is `+T³/t⁵`: the binomial coefficient of u³ in (1 + u)^(1/2) is 1/16, which is 1 in characteristic 3, and squaring `t − T/t + T²/t³ + c·T³/t⁵` gives the coefficient (2c − 2)/t⁴ at T³, which must vanish. Nothing after it is affected: τ(t)³ = t³ − T³/t³ + … and q³·τ_3(t³) = −t^33 are right. Write `+ …`, or end the expansion at `+ T²/t³ + …`.

## C03 — The equivalence of R01 would also serve the roadmap that proves (AC)_k

ResolutionInPositiveCharacteristicPartVII (a board package at the design stage) restates (AC)_k in its §7.3 with α_R and β_R and no mention of the complement, and says its hypotheses are "exactly the hypotheses of the formal statement". Once 4.2 has the clause of R01, the Downstream consumers entry for that roadmap (README line 1016) can say that it may prove the statement for one complement for each R. This is one sentence and does not block.

## N01 — The needs lines cite the three new supplier sections by layer and title, the prose by id

README lines 149, 409, 449, 538, 649, 679 and 736 (and the Dependencies paragraphs) write "LocalFieldsRamificationPartII Layer 5 (its section on …)" where the prose and the supplier contracts write §5.7, §0.27 and §8.5; the unit for DefectOfValuedFields cites the DerivedDeRhamCohomology unit the same way. A reader following a needs line reaches a layer and has to find the section by its title. Once the ids are settled on main (C01), the needs lines can carry them.

## N02 — "Written for this roadmap" describes how a section came to be

The phrase stands ten times (for example README lines 61, 70–73, 131, 339, 1040–1042, 1073): once the units are in their suppliers they are sections like any other, and the sentence reads as a note on the making of the text. "LocalFieldsRamificationPartII §5.7" alone says what a reader needs. Likewise "the section … that ResolutionInPositiveCharacteristicPartV writes at the end of DerivedDeRhamCohomology Layer 0" (lines 75, 336, 1037) names by description a section that has an id.

## Declarations of Suggested.lean

31 named declarations and 2 instances, each read with its section variables and compared with the recorded elaborated type; none lost a binder.

| Declaration | Context | README | Instances and values | Result |
|---|---|---|---|---|
| `value` | own binders; `Valuation R Γᵐ⁰` | 1.1 | f = 0: log 0 = 0, as "0 otherwise"; f = t, v = −ord_t: −1 | agrees |
| `IsPL` | `[Module ℚ V]`, s, P | 1.5 | s = univ makes `congr` trivial; a = −1 allowed (rational multiples) | agrees |
| `valueFunctions` | K a field | 1.5 | range of f ↦ (v ↦ value_v f), f = 0 gives the zero function | agrees |
| `exists_ultralimit` | `[Algebra.EssFiniteType k K]`, I, U | 1.6 | principal U at i₀: w = v_(i₀); v_i = −ord_t/(i+1): O_w = k[t]_(t), value(t) ≤ 0 transfers; I empty has no ultrafilter | true as typed |
| `HasIndependentSymbols` | k explicit, any B, Γ₀ | 1.2(d) | r = 0: P = c ≠ 0, v(1) ≤ v(c) = 1; x = (0) excluded by `v (x i) ≠ 0`; (s, t) for the φ-valuation fails at X₁ − X₂ (−2 < −1) | agrees |
| `symbolTrdeg`, `IsAbhyankar` | same | 1.2 | line: 1 = 1; trivial valuation of k(t): 1 = 1; φ-valuation of k(s, t): 1 < 2 | agrees with 1.2(a)–(c) |
| `pSum`, `HasOrthogonalPMonomials` | K a field, p any ℕ | 2.1 | N = 0: one e, v(c^p) ≤ v(c^p); (t) for −ord_(t−1): −1 < 0 fails | agrees |
| `cartierCoeff` | `[Fact p.Prime] [ExpChar K p]` | 2.1 | p = 3, x = (t), f = t⁵: C_2 = t, others 0 | same body as ResolutionInPositiveCharacteristicPartV |
| `isAbhyankar_iff_exists_orthogonal_pBasis` | `[CharP K p] [PerfectField k]`, A finitely generated with fraction field K, any Γ₀ | 2.3(ii′) | n = 0: empty p-basis, both sides true; φ-valuation: e·f = p·1 < p², both sides false; k = 𝔽_p(s), K = k: {s} orthogonal for the trivial valuation with n = 0, excluded by `PerfectField` | true as typed |
| `CartierFrame`, `.IsOrthogonal`, `.IsAdapted` | k explicit; A any subalgebra | 2.2 | trdeg infinite: `card_eq` unsatisfiable, no frame; k[t², t³], p = 3: (t², d = t²) is a frame, d = 1 is not (C_0(t³) = t) | agrees; `IsAdapted` takes m a valuation, as 2.2 says |
| `FormalMotion`, `.coeffMap` | A any subalgebra | 3.1 | Taylor shift on k(t): σ_0 = id, σ_j(k[t]) ⊆ k[t] | agrees |
| `.Contracts` | Γ additive, `Γᵐ⁰` | 3.1 | Taylor shift, f = t, j = 1: exp(0)·exp(c) ≤ exp(−1) iff c ≤ −1; σ_j f = 0 gives 0 ≤ m f | agrees |
| `.IsAlgebraic` | | 3.1 | identity motion: the set is K, algebraic | agrees |
| `.HasCutoff` | X, Γ, s, m, c, L | 3.1 | s = ∅: true; polynomial motion: N = N₀, b = 0, 0 ≤ exp(t·c) | agrees (j > N, b indexed by `Fin (N + 1)`) |
| `CappedMotion` | A, M | 4.1 | shift of t by 1 with cost v ↦ value_v(t): marks bound for M = {t} reads v(1)·exp(v(t)) ≤ v(t), equality | agrees |
| two instances, `bigO`, `aboveScale`, `scaleCoefficient`, `atScale` | ℝ* as an ℝ-algebra by `Hyperreal.coeRingHom` | 1.4 | R = 0: `bigO` = ⊥, α = id, s = 0, β = id; R = ε, x = 3ε + ε²: α = 0, s = 3, β = 3ε for every C | agrees; `projectionOnto C (bigO R) hC.symm` is onto C along O(R) |
| `AbhyankarFromCoarsening` | k : Type u, K : Type u | 4.2 | values in ℝ·R: u trivial, Abhyankar; φ-valuation rescaled by ε: hypotheses on R hold, conclusion false, so the contraction hypothesis is needed | agrees with 4.2; see R01 for the quantifier over C |
| `exists_finite_orthogonality_test` | k, K : Type u; hAC; M finite | 4.4 | n = 0: S = ∅, Z = {(∅, 1)}; A = k[t], k infinite: no finite Z serves all −ord_(t−a), so S must exclude all but finitely many | agrees |
| `TropicalBound` | `[Module ℚ Γ]`, Y, P, E | 1.5 | one entry m < g: negation of a non-coincident pair would give −m > −g; only coincident pairs are negated | identical to ResolutionInPositiveCharacteristicPartV |
| `entries`, `ExtensionData`, `.Refines` | A, ι, X | 1.5, 5.3 | g = v refines (the entry pair of (v, v)); X empty: every g refines | agrees |
| `exists_refinement` | k, K, ι, X : Type u; `[Finite ι]`; hAC | 5.4 | X empty: Z = ∅; n = 0: g = v, Z = {(∅, 1)}; the line, ι = ∅, M = {t}: g = v, Z = {((t), 1)} | agrees |

## README targets and the adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, costs | Taylor shift and the shift by t·T on k(t), m = −ord_t | ord(σ_j f) ≥ ord f − j for Hasse derivatives, equality at f = t, j = 1: exactly c ≤ −1; σ_j(t^i) = C(i, j)·t^i: exactly c ≤ 0 | true | none |
| 1.1 Check, coarsening | lexicographic ℤ² on k(s, t), first projection | v(1/t) = (0, 1) > 0, first coordinate 0: in the coarse ring, not in O_v | true | none |
| 1.2(a)–(d) | line; trivial; φ-valuation; x = (0) | as in the table above; (d) both directions rederived by splitting P into its parts of equal value | true | none |
| 1.3 | O = K; O = k[t]_(t); lexicographic rank two | v = 0; −ε·ord_t; v(s/t^m) = −ε + m·ε² < 0; step 3 rechecked with f⁻¹ ∈ O and v(f⁻¹) = 0 | true | none |
| 1.4(a)–(d) | R = 0; R = ε; R = ε² with x = ε; a non-convex kernel ℝ·(1 + ε) | β_0 = id and o(0) = {0}; β_ε(3ε + ε²) = 3ε; α_(ε²)(ε) > 0 and no m has ε ≤ m·ε²; 1 = (1 + ε) − ε projects to −ε < 0; (d) both directions rederived | true | none |
| 1.5(a)–(d) | φ = 2·id; min(f, h); a non-coincident negation | c(2v) = 2c(v); −max(−f, −h); contradiction with f ≤ f′ | true | none |
| 1.6 | principal U; one ring, many scales; representation of sums and multiples | x^(m′)·y^m with m·m′; x^r with m·t, r = 0 gives x = 1 | true | none |
| 2.1(a), (b) and Checks | (t) for −ord_t, −ord_(1/t), −ord_(t−1) | classes mod p distinct; 1 − t has value −1 < 0 | true | none |
| 2.2(i), (ii) and Checks | k[t], k[t², t³] with p = 3; n = 0; k = 𝔽_p(s) | m = 3j + 2e with j ≥ 0 for every m ≥ 2, so t²·t^j ∈ A; [K : K^p] = p with n = 0 | true | none |
| 2.3 | as in the Lean row | e·f = p^n exactly in the Abhyankar case: (Γ : pΓ) ≤ p^(rr), [κ : κ^p] ≤ p^(trdeg κ) | true | none |
| 2.4(o)–(iii) and Checks | y = (t + t^p), (t − 1) for −ord_(t−1), (t^(p+1)) | λ = 0; λ = 0 + 0 − (−1) = 1; J = t^p, λ = 0 | true | none |
| 3.1(a)–(d) | smaller cost in the cutoff bound | u(b_t) + (j − t)·c′ ≤ u(b_t) + (j − t)·c ≤ 0 since j > t | true | none |
| 3.2 Check | k[t², t³], p = 3, x = (t²) | τ(t) = t − T/t + T²/t³ + T³/t⁵ + …; τ_3(t³) = −t^(−3); q³·τ_3(t³) = −t^33 | value used is right; the sign of the continuation is not | C02 |
| 3.3(ii), (iii) and Checks | shift by t on t²; shift by 1 for −ord_(t−1) | σ_1(t²) = 2t², σ_2(t²) = t²; g(σ_1(t − 1)) + 0 = 0 > −1 | true | none |
| 3.4 Check, orbit by hand | Taylor shift, cost c, both ranges of c; f = t + t² at c = 0 | weighted value ≤ −ord f + J·(1 + c) ≤ i*·c for −1 ≤ c < 0, attained at J = i*; ≤ deg·c for c ≥ 0; μ(f) = 0 > m(f) = −1 | true | none |
| 3.5(ii) Check | line, c = −1, M = ∅, f = t, j = 1 | −1 ≤ 0 + (−1); height of {t} is 1 | true | none |
| 3.6(i), (ii) and Checks | r = 0; r = 1 on k[t]; evaluation at 0 | tie case: ν_0(tb) < ν_0(a) = ν_1(a) forces ν_1(tb + a) = ν_1(a); r = 1 > 0 = trdeg when the kernel hypothesis fails | true | none |
| 4.1 Checks | Taylor shift at c = −1; M = {t} and the shift by t | −1 + c ≤ −1 gives c ≤ 0 | true | none |
| 4.2 | rank one at R; φ-valuation rescaled by ε; two complements | α_R∘v trivial; hypotheses on R hold and v is not Abhyankar; statement for C implies statement for C′ | true; the quantifier over C is unbridged | R01 |
| 4.3(i) and Check | v(s) = −ε, v(t) = −ε² | dim(W ∩ O(ε²)) = 1 < 2, R = ε², β(aε + bε²) = a·α(ε) + (a·s₀ + b)·ε², injective | true | none |
| 4.4 Check | A = k[t], k infinite | (y) orthogonal for −ord_(t−a) iff p ∤ ord_(t−a)(y), true at finitely many a | true | none |
| 5.1–5.4 Checks | ι = ∅; no new letters; X empty; n = 0; k = A = 𝔽_p(s) in its perfect closure | μ = m; d = c; Z = ∅; (∅, 1) adapted; d·s^(1/p) ∈ k forces d = 0 | true | none |
| LocalFieldsRamificationPartII §5.7(a)–(e) | t-adic k(t); φ-valuation; lexicographic rank two and its projection; u trivial with weight γ < 1 and weight 1 | 1 = 1 + 0; 1 < 2; 2 = 2 + 0 and 2 = 1 + 1; u_γ = γ^(j₀), the X-adic valuation, against the trivial one at weight 1; empty support gives ⊥ = 0 in the Lean statement | true | none |
| DerivedDeRhamCohomology §0.27(a)–(c) | (t + t^p), (t^p); B = K⟦T⟧, I = (T); K finite over k; k = 𝔽_p(s) | J = 1, J = 0; (a + i)^p = a^p for i ∈ I with I² = 0; ∅ on both sides; one element against trdeg 0 | true | none |
| DefectOfValuedFields §8.5(a)–(c) | t-adic and trivial on k(t); φ-valuation; k = K = 𝔽_p(s) | p = p·1 and p = 1·p; p·1 < p²; {s} with n = 0 | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations) | the unit §5.7 of this package; Layer 5 on main ends with the bold label 5.6 | yes: clauses (a)–(d) | C01 |
| 1.2 | DefectOfValuedFields §8.1 | main | yes: without transcendence defect as the equality case | |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | head of its open pull request | yes: clause (c), every local k-subalgebra, trdeg finite | case R = O |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes: the relation, clauses (a), (b), the closures in its API | |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases of fields | |
| 2.1 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes: C_e, clause (a), frames, orthogonality | |
| 2.2 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes: frames, adapted pairs, the API bullet on denominators | frames read for every subalgebra, said in 2.2 |
| 2.3 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 2.3 | DefectOfValuedFields Layer 8 (its section on valuation p-bases of function fields over a perfect field) | the unit §8.5; Layer 8 on main ends with 8.4 | yes: clauses (b), (c) | |
| 2.3 | DefectOfValuedFields §8.1 | main | yes | |
| 2.4 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 2.4 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | the unit §0.27; Layer 0 on main ends with 0.26 | yes: clause (a) | C01 |
| 3.1 | JetSchemesAndArcSpaces §0.2 | main | yes: infinite-order Hasse–Schmidt derivations as algebra maps | |
| 3.2 | DerivedDeRhamCohomology Layer 0 (the same section) | the unit §0.27 | yes: clauses (b), (c) | |
| 3.4 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 3.5 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit §5.7 | yes: clauses (a), (b) | |
| 3.6 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit §5.7 | yes: clause (a) | |
| 4.1 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | its §3.1(c) is compared only |
| 4.1 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit §5.7 | yes: clause (e), any nonzero weight | |
| 4.1 | DerivedDeRhamCohomology Layer 0 (the same section) | the unit §0.27 | yes: clause (c) | |
| 4.4 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 5.1 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 5.2 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes | |
| 5.3 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | same head | yes | |
| LocalFieldsRamificationPartII §5.7 (unit) | §5.1, §5.3 | main | yes: composites; the Abhyankar inequality | |
| LocalFieldsRamificationPartII §5.7 (unit) | ClassicalAdicEtaleCohomology §5.3 | main | yes: the Gauss valuation at weight 1 | |
| DerivedDeRhamCohomology §0.27 (unit) | §0.23 | main | yes: the criterion by differentials | |
| DefectOfValuedFields §8.5 (unit) | §§0.3, 1.1, 8.1 | main | yes: valuation bases and e·f; the fundamental inequality; finite generation of Γ and κ | |
| DefectOfValuedFields §8.5 (unit) | LocalFieldsRamificationPartII §5.3 | main | yes | |
| DefectOfValuedFields §8.5 (unit) | DerivedDeRhamCohomology §0.23 and DerivedDeRhamCohomology Layer 0 (the same section) | main; the unit §0.27 | yes: clause (c) | DerivedDeRhamCohomology does not cite DefectOfValuedFields: no cycle |

## Verified sound

- Declarations read: 31 named and 2 instances, all of `Suggested.lean`, and the 6 declarations of the three supplier units. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no `#` command; four `sorry`, one in each headline.
- Headline theorems: four in the Summary (1.6, 2.3, 4.4, 5.4); all four are stated, at the README's generality. Nothing is padding: no declaration follows by one tactic or restates a library lemma, and every definition is used by a headline or by `AbhyankarFromCoarsening`. The restated `cartierCoeff`, `CartierFrame` and `TropicalBound` agree with those of ResolutionInPositiveCharacteristicPartV at its head, body for body.
- Targets read: all 24 sections, the Conventions, the five Examples and Dependencies paragraphs, the consumers, scope and contracts. Checks tested: the 62 Checks of the README and the 10 of the units were read against their sections, and the values in the table above recomputed; one slip (C02).
- Locators verified: 83 declaration names in 29 files of OAI26lib at commit 25d68c0, each found in the file the README names, with the statements of `ExtensionData`, `Refines`, `exists_refinement`, `refinement_step`, `CappedMotion`, `cost_map`, `HasCutoff`, `HasCutoff.mono`, `IsAlgebraic`, `isAbhyankar_of_coarsening`, `exists_shift_of_orthogonal`, `exists_finite_orthogonality_test`, `OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`, `chain_length_le_trdeg`, `eq_of_independent_symbols_on` and the scales of VF/Scale.lean compared with the README's.
- Library declarations opened at the pins: Mathlib `FiniteArchimedeanClass.closedBall` and `ball` (upper sets of classes, so O(R) and o(R)), `ArchimedeanClass.stdPart` (0 on infinite inputs, harmless since x − α_R(x) ∈ O(R)), `Submodule.projectionOnto`, `Valuation.IsTrivialOn`, `ValuationSubring.ValueGroup`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `Algebra.FiniteType.isNoetherianRing`, `Algebra.FormallyEtale.iff_isSeparable`; no ℝ-module structure on ℝ* at the pin, so the two instances duplicate nothing. Tau Ceti `TauCeti.IsPBasis`, `IsPBasis.fintypeBasis`, `IsPBasis.coordDerivation`, `IsPBasis.derivationEquiv`.
- Sibling citations checked: the 31 rows above, and the comparisons ValuationsOfOrderedFields §2.3(b) (a board package later in the merge order, cited as a comparison only, on no needs line), SaturationAndQuantifierElimination §§0.4 and 3.2, AdicSpaces §1.2, LocalUniformization §0.2, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, ClassicalAdicEtaleCohomology §5.3, LocalFieldsRamificationPartII §§5.1–5.2: each exists under that id. The consumers ResolutionInPositiveCharacteristicPartII, PartIV, PartVI and PartVII are board packages at the design stage; PartVII's design has the §7.3 the README names, and PartIV's design says it does not restate (AC)_k.
- Supplier units: each is at the end of its layer in the form of the layer's last unit (a bold label after 5.6; headings after 0.26 and 8.4), carries no record line and no source line, and derives from its needs line. No gap token and no "must provide" anywhere.
- Ownership: the graded ring of a valuation, the weighted Gauss valuation over any value group, the Jacobian criterion for p-bases and valuation p-bases of function fields are stated by no roadmap on main (searched by object); against the open pull requests I checked ResolutionInPositiveCharacteristicPartV and the package ValuationsOfOrderedFields by reading them, the rest only through the search tool.
- Policy: the change is the folder and the three units; no pull-request number, date or machine path in the README, the Lean file or the units.
- Dependency check: `depcheck: 140 roadmaps, 695 edges, 0 problem(s)`.
- Section check: it read the citations of ResolutionInPositiveCharacteristicPartV against the head of the open pull request that adds that roadmap, and reported `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).
- Filed text: 18 sections and the preamble compared; departures: R01. The route of the filed §1 through SaturationAndQuantifierElimination was replaced at the design stage after a finding of that review and is a route, not a statement; the filed "Part IV §14(c)" follows its text to ResolutionInPositiveCharacteristicPartVII §7.3.

## Not verifiable

- The truth of (AC)_k, and of the steps taken by statement in 3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2: they are the library's, and I built nothing. That `isAbhyankar_of_coarsening` is a closed term in the import closure of the library's affine resolution module was not checked.
- Locators into files I did not read: LV/Subalgebra.lean, LV/Residue.lean, LV/AssociatedGraded.lean, LV/AdaptedBasis.lean, VF/Ultrapower.lean, FR/PBasis.lean, FR/Jacobian.lean, S/FormalMotion/Word.lean and FractionField.lean, S/CartierFrame/Filtration.lean, S/DegreeFiltration.lean, S/OrbitCutoff/Tensor.lean, Window.lean, Shortening.lean and WindowRealization.lean; and S/CartierFrame/OrbitTransfer.lean, which the sources service did not return.
- Elaboration: I ran no Lean. The comparison of binders rests on the recorded elaborated types of the 31 declarations.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` reuses names and statement shapes of github.com/openai/math, lean/OAI (S/Extension.lean, S/CappedMotion/Basic.lean, S/FormalMotion/Cutoff.lean, VF/Scale.lean): `ExtensionData`, `Refines`, `exists_refinement`, `CappedMotion`, `HasCutoff`, `IsAlgebraic`, `atScale`. Field and binder names differ. The filed text reports Apache-2.0 with an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b190c3ea0209137db41ff99521da87c14a15e0fe", "job": "RT-ResolutionInPositiveCharacteristicPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
