# Review of ResolutionInPositiveCharacteristicPartII (pull request #9181 at 7ed56ea)
**Verdict:** needs changes

**Summary.** Changes are still needed for the one finding of the previous review (P2), which this head does not repair: three of the supplier sections this pull request adds restate theorems that the open pull request of ResolutionInPositiveCharacteristicPartIII, earlier in the merge order, adds to the same suppliers, and this README cites the restated clauses in four places. The roadmap's own statements, routes, Checks and Lean file were recomputed and re-read against the suppliers' present heads and against the formal library, and no defect was found in them; the filed text is carried without departure. There are two small corrections and no format notes, and one licence question is left for the human reviewers.

## R01 (P2) — Three supplier additions still restate what ResolutionInPositiveCharacteristicPartIII's open pull request (#9170) adds to the same suppliers; the folder and the three sections are unchanged since the previous review

Not repaired. Since the previous review only DefectOfValuedFields changed (the route of §2.7(b), the hypothesis of §2.7(d) and list entries); LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27, DefectOfValuedFields §2.7(c) and §8.5(b), their Lean theorems and this README stand as they were. Part III's pull request is first in this pull request's merge-order paragraph, and that paragraph says each pull request "keeps their text, and re-applies only its own changes". So once both merge, each of the three suppliers states these theorems in two sections, with two sorried declarations each, and an implementer proves them twice.

How I know, reading both heads again (Part III's at 73c8dcc):

- **LocalFieldsRamificationPartII.** Here, **5.7 Graded rings of valuations**: (a) gr_v A is a graded domain whose homogeneous elements are the symbols, and independent symbols lift to independent elements; (c) trdeg_k gr_v A ≤ trdeg_k A, trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v, and the coarsening inequality. Part III's **5.7 The graded ring of a valuation and Gauss valuations** states the same in its (a), (b), (c) and (d).
- **DerivedDeRhamCohomology.** Here, the last sentence of §0.27(f) (over a perfect k, the finite p-bases of a finitely generated K are its separating transcendence bases), with the field cases of (b) (Jacobian criterion) and (d) (lifts into power series). Part III's §0.27 *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* states them as (c), (a), (b). In Lean, `DerivedDeRham.isPBasis_iff_isTranscendenceBasis_and_isSeparable` here and `DerivedDeRham.isPBasis_iff_isTranscendenceBasis` there have the same equivalence as their statement.
- **DefectOfValuedFields.** Here, §2.7(c) (a valuation p-basis exists exactly when [K : Kᵖ] = (Γ : pΓ)·[κ : κᵖ], with entries in any subring with fraction field K) and §8.5(b) (over a perfect k, no transcendence defect exactly when a valuation p-basis exists, which then has trdeg(F/k) members). Part III's §8.5 *Valuation p-bases of function fields over a perfect field* states both, with its own definition `IsValuationPBasis` and the theorem `exists_isValuationPBasis_iff`; here the theorem is `exists_valuation_pBasis_iff_isInseparablyDefectlessField`.

This README rests on the restated clauses: 1.4 takes gr_v and the symbols from §5.7(a) (line 101); step 3 of 8.3 takes trdeg_k gr_W K ≤ n from §5.7(c) (line 648); 4.2, the second Check of 6.2 and step 2 of 8.2 take the separating transcendence basis from §0.27(f) (lines 342, 521, 628); 3.2 takes the definition of a valuation p-basis from §2.7 (line 228), where Part III's §2.1 takes it from its §8.5.

The description now says, for DefectOfValuedFields §8.5 only, that the second to merge "cites the other's definition and criterion instead of restating them"; for LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27 it speaks of renumbering alone.

The smallest change, which can be made at this head because the other section is cited by its title (as §0.27 here already cites *p-bases of local rings and regularity over a perfect field*, a section another open pull request adds): Part III keeps the shared statements as the earlier owner, and each addition here keeps what Part III's does not state and says it goes on from Part III's section.

- §5.7 keeps the linear-independence criterion for symbols, the least-monomial value of a polynomial in elements with independent symbols, the ℤ-independence criterion over κ_v, Gauss valuations on monoid algebras with unique sums and the graded-domain clause, the clause on ring maps and localisations, and the finitely generated equality case.
- §0.27 keeps the ring statements (a), (c), (e), (g), the ring forms of (b) and (d), and the p-rank statements of (f); the sentence on separating transcendence bases and its Lean theorem become a citation of Part III's clause (c).
- DefectOfValuedFields keeps §2.7(a), (b), (d) and §8.5(a); the existence criterion, the choice of entries in a subring, §8.5(b) and the Lean theorem of §2.7(c) become citations of Part III's §8.5.

Then lines 101, 228, 342, 521, 628 and 648 of this README, its Conventions list of added sections (lines 30–35) and the entries under Exact supplier contracts (lines 811, 820, 825, 826) name the section that states each clause. The other way round works too (Part III cites the sections here, and the merge order is reversed for the three folders); what cannot stand is both.

## C01 — Three supplier ids used here are also taken by other open pull requests; the second to merge renumbers its addition and its citations

DerivedDeRhamCohomology §0.27 is added by #7897, #9143, #9165 and #9170 as well, LocalFieldsRamificationPartII §5.7 by #8690 and #9170, DefectOfValuedFields §8.5 by #9170. The description now says so, and names the citations that follow. Until this pull request renumbers, "DerivedDeRhamCohomology §0.27(f)" in 4.2, 6.2 and 8.2 would read, after #7897 merges, as a clause of *p-bases of local rings and regularity over a perfect field*, which has only (a)–(c).

## C02 — The library declaration cited for 4.2(b) assumes more than 4.2(b) states

In 4.2 (line 335) the locator "S/FormalMotion/Rescaling.lean: isAlgebraic_of_cutoff" stands at the head of the clauses to prove, and (b) is stated for every k-subalgebra A, with K finitely generated over k. The declaration at that locator assumes A finitely generated over k with fraction field K (its instance arguments are `Algebra.FiniteType k A` and `IsFractionRing A K`): it is the form of ResolutionInPositiveCharacteristicPartIII §3.2(iii), as the next sentence of (b) says of that section but not of the library. The statement of (b) is true as written and its route is complete (x is a separating transcendence basis, so K is algebraic over k[x]); a reader who looks the declaration up finds the narrower one. One clause would do: "(OAI26lib, …: isAlgebraic_of_cutoff, there for A finitely generated with fraction field K)".

## Verified sound

k is perfect of characteristic p in the rows that need it; ε is a positive infinitesimal of 𝕍; deg is the degree log valuation.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (b), (c) | A ⊇ k, c and c⁻¹; p-adic on ℤ[t] ⊆ ℚ(t) | v(c) ≤ 0 and −v(c) ≤ 0 give 0; v(p) = −1 where 1/p ∉ A | true; Check right | none |
| 1.1 locator | OAI LV/Basic.lean, LV/Subalgebra.lean; Part III §1.1 | (a) is its (d); its (c) transfers triviality from v to w, the opposite of (c) here | supports text | none |
| 1.2, 1.3 | L = {0}, U = {1/m}; ℤ² lex ↦ aε + bε²; O = k[t]_(t) | 0 < ε < 1/m; sign of aε + bε² is that of (a, b); x = −ε·ord_t has {x ≤ 0} = O | true | none |
| 1.4 | (1, ½)-weights on k[s, t]; coordinates (s, t − s) | r = 1 < 2 = trdeg gr_u: v(t) = ½ ≠ 1; v(t − s) = 0 < 1, symbols of s, t equal | both hypotheses needed | none |
| 1.4 locator | OAI LV/AbhyankarExtension.lean `eq_of_independent_symbols_on` | hypotheses: v ≤ u on S, x_i ∈ S, v(x_i) = u(x_i), independent v-symbols, trdeg gr_u ≤ card ι, `IsFractionRing S A` | matches | none |
| 1.5 Checks | P = {id}, no entries; entry (0, 1) | PL sandwich φ(2x) = 2φ(x): 4 = φ(2) = 2φ(1) = 2; (−1, 0) by weakening (0, 0), (0, −1) violates f ≤ f′ | true | none |
| 2.1 uniqueness | degree weight of k[t]; λ(1/(1 + t)) = 1 | recursion b_E·g_(d−E) = a_d − Σ b_e·g_(d−e) climbs by positive reals; new term c·t^r·λ(t^(n−r)g) on both sides of the product rule | true; Check right | none |
| 2.2 (a)–(c) | χ = a + b√2; χ = a + b; M = ℤ/2; J = ∅ | lead(s + t) = t; collapsed lead(s + t) = s + t ∉ P_d; 2χ(1) = 0 forces non-injective; trivial weight | true | none |
| 2.2 locator | OAI G/Weight/HahnEmbedding.lean `Weight.exists_of_multigrading` | `[Fintype J] [IsFractionRing A K]`, `IsGrading A P`; conclusion (∃ d, f ∈ P d) ↔ f ∈ A ∧ homogeneous | matches (b) | none |
| 3.1 | p = 2, A = k[t², t³], x = (t³) | C_0(t²) = t ∉ A; C_e(t^m) = t^j, t²·t^j ∈ A | d = 1 fails, t² works | none |
| 3.2 | p = 2, −ord_t; (t), (1 + t) | values −2·ord c_0 and −2·ord c_1 − 1 differ mod 2; 1 + (1 + t) = t has −1 < 0 | true | none |
| 3.2 locator | OAI S/CartierFrame/Basic.lean `IsAdaptedPair` | fields: orthogonal for g, m(d) = g(d), with m, g log valuations; README's m any function, said | consistent | none |
| 3.3 | k(t), −ord_t; pair (t, 1 + t) | symbol of t is τ, transcendental; symbol of 1 + t is 1 = 1^p | true | none |
| 3.3 locator | OAI LV/GradedPRank.lean | `independent_principalSymbol` (faithful v, x_i ≠ 0); `algebraicIndependent` adds `CharP k p`, `PerfectRing k p`, v trivial on k | matches both clauses | none |
| 3.4 | x = (t): y = (1 + t), (t^(p+1)); x = (1 + t), y = (t) | λ = 0 − 1 − 0 = −1; −p − 1 + (p + 1) = 0; 0 + 0 + 1 = 1 > 0 | agrees with 3.2 | none |
| 3.5 | p = 2, degree weight of k(s, t): (s, t), (s + t², t) | (s + t²) + t²·1 = s: weight 1 < 2 of both terms | true; homogeneity needed | none |
| 3.5 locator | OAI G/Weight/BasisShift.lean `orthogonalPMonomials_of_homogeneous` | hypotheses: every y_i homogeneous, `IsPIndependent p y`; conclusion orthogonal for W | matches | none |
| 3.6 | cusp, p = 2, a = t² + t³ | a·g ∈ t²k[t] ⊆ A; components t², t³ denominators; t² ∉ (t³)k[t] ∩ A | true | none |
| 4.2 | cusp, shift of t³ by 1 and by t⁸ | σ(t²) = t²(1 + t⁻⁶T²)^(1/3): T²-coefficient t⁻⁴ ∉ A; with t⁸: multiples of t^(2+10m) | true; denominator needed | none |
| 4.2 locator | OAI S/FormalMotion/Rescaling.lean | `exists_shift_of_denominator`: shift by d^(2p) ✓; `isAlgebraic_of_cutoff` has `FiniteType k A`, `IsFractionRing A K` | (a) matches; (b) wider than the declaration | C02 |
| 4.3 | σ(t) = t + t²T on −ord_t; p = 2, shift of 1 + t by t | −2 + c ≤ −1 iff c ≤ 1; σ₁(t) = t: −1 + 1 = 0 > −1 | true; orthogonality needed | none |
| 4.4 | shift of t by t², b = 0 | −1 ≤ −2 + 1 + 0, bound N·b = 0 | orthogonal, as 3.2 | none |
| 4.4 locator | OAI S/CartierFrame/Contraction.lean `logVolumeBound_of_shift`; Jacobian.lean `logVolumeBound_zero_iff` | v(x_i) ≤ v(d_i) + c_i + b gives bound card ι • b; bound 0 ↔ orthogonal | matches | none |
| 4.5 | Taylor shift; u = t + t², p odd; q = 0 | σ_j(t^m) of degree m − j; σ₁(t) = 1/(1 + 2t), lead 1/(2t) ≠ it; σ_j = 0 graded vacuously | true | none |
| 4.5 locator | OAI G/Weight/Motion.lean `GradedMotion`; BasisShift.lean `gradedMotion_of_shift` | `IsPBasis p x`, x_i and q homogeneous, `IsShift x i q`; degree value(x_i) − value(q), value(0) = 0 | matches, incl. W(0) read as 0 | none |
| 4.7 | Taylor shift, f = t^a, R = 1 | words of degree > a kill t^a; weighted values a − deg w | true | none |
| 5.1 | Taylor shift, cost c, f = Σ a_i t^i | weighted values ≤ n − deg w + c·deg w ≤ n·max(1, c); word (1, n) gives n·c | orbit is max(1, c)·deg | none |
| 5.2 | X = ℝ≥0, c(x) = x, m = deg | value at t: max of entry (1, max(1, x)) and (0, 0) + (x, x) | true | none |
| 5.2 locator | OAI S/FormalMotion/OrbitFamily.lean `OrbitOn.tropicalBounds` | costs `CommonMax s P (entries A m) (entries A g)`, g contracted; conclusion `TropicalBounds` of (μ f, g f), f ∈ A | matches | none |
| 5.3 | Taylor shift, c = 2, μ = g = 2·deg | (t, t): μ(t) = g(t) = 2, m(t) = 1; (t, 1): 0 = 0 | true | none |
| 6.1, 6.2 | L = {t}, g = 2·deg; X = ∅; k = 𝔽_p(u), A = K = k | g(t) = 2 ≠ 1 on a mark; Z = ∅; frame would need K = K^p, u ∉ K^p | true | none |
| 7.1, 7.2 | cusp; x = −ε·ord_t on k[t], M = {t} | smooth off (t², t³); depth ε; +ε·ord_t positive at t, −ord_t not infinitesimal | true | none |
| 7.1, 7.2 locator | OAI G/MarkedAlgebra/Basic.lean | `MarkedAlgebra` fields as 7.1; `CenteredValuation`: \|value\| < every real b > 0, ≤ 0 on A; depth = −sup′ over marks | matches | none |
| 7.3 | k[t], x = −ε·ord_t, f = 1 + t | tilt = 1 − ε; W + x gives 1 > max(0, 1 − ε); route: g(f − lead f) < tilt_x(f) ≤ g(f) | true | none |
| 7.3, 7.4 locator | OAI G/MarkedAlgebra/Tilt.lean | `valuation_lead_of_bounds`: tilt ≤ g ≤ W on A gives g(lead f) = g(f), f ∈ A; `le_weight` takes `v.Trivial k` | matches | none |
| 7.4 | k[t], G = {1, t}; k[s, t], M = {s} | ½·deg ≤ W on G; v(s) = 1, v(t) = 2 > 1 | true | none |
| 8.1 | tilt family on k[t], M = {t} | tilt_x = (1 + x(t))·deg, depth = −x(t); gap g(t) − 1 = −depth; frame ((t), 1) | valuation family with cover | none |
| 8.2 | cusp, p = 2, depth 0 and 2ε | x(t) = 0: tilt(t²) = 2 = W(t²); denominators c·t^a, a ≥ 2: a − aε < a | true; route steps 1–5 close | none |
| 8.3 headline | route 1–7 on a general marked algebra | m(x)(x_i) ≥ W(d^(2p)) + W(x_i) − W(d^(2p)); mark gap ≤ W(f) − deg(w)·depth; 1.4 with r = n | complete given SR_k | none |
| 8.3 locator | OAI G/MarkedAlgebra/Orbit.lean `exists_finite_frame_cover` | context: perfect k, prime `ringChar k`, `EssFiniteType k K`; ∃ c : ValuationFamily s, c.HasFiniteCover | matches (SR_k is a theorem there) | none |
| 8.4 | tilt family, f = t^a | N = 1, b = {t^a}, b′ = {1}: r_x(t^a) = a·x(t) = b(x), r_x(1) = 0 | true | none |
| 9.2 headline | cusp graded by degree; J = ∅ | marks m = {t², t³}, I = a; trivial weight; Lean: `CharP K p` from `CharP k p`, universes of X = Centred and ι fit SR_k | true given SR_k, RC_k | none |
| 9.2 locator | OAI G/AffineResolution.lean `affine_resolution` | perfect k, `Fact (ringChar k).Prime`, `Fintype J`, finite type, fraction ring; I ≠ 0 homogeneous span resolving a | matches | none |
| R01: three supplier sections | this head against Part III's head 73c8dcc | LFR-II §5.7 (a), (c) vs its (a)–(d); DDR §0.27(f) vs its (c); DVF §§2.7(c), 8.5(b) vs its §8.5 | stated twice | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | open head | yes | (c), (d) |
| 1.2 | SaturationAndQuantifierElimination §0.4 | main | yes | Keisler, nonprincipal on ℕ |
| 1.2 | SaturationAndQuantifierElimination §3.1 | main | yes | language of ordered groups |
| 1.2 | SaturationAndQuantifierElimination §3.5 | this head (addition) | yes | (i), (iii) |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | Abhyankar inequality |
| 1.4 | ResolutionInPositiveCharacteristicPartIII §3.6 | open head | yes | (ii), same hypotheses |
| 1.4 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | (a); see R01 |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | definition, (a), (b), API |
| 1.5 | ResolutionInPositiveCharacteristicPartIII §1.5 | open head | yes | (c), (d), API |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | definition, (a)–(c), API |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | ℕ^J-gradings |
| 2.2 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | graded-domain clause of (b) |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | (a), (d), API |
| 3.1 | ResolutionInPositiveCharacteristicPartIII §2.2 | open head | yes | denominator |
| 3.2 | ResolutionInPositiveCharacteristicPartIII §2.1 | open head | yes | (a), (b) |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | orthogonal, adapted |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | valuation basis |
| 3.2 | DefectOfValuedFields §2.7 | this head (addition) | yes | definition; see R01 |
| 3.3 | DefectOfValuedFields §2.7 | this head (addition) | yes | (a) |
| 3.3 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (a); see C01 |
| 3.3 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | gr_m K a domain over k |
| 3.4 | ResolutionInPositiveCharacteristicPartIII §2.4 | open head | yes | (o)–(iii) |
| 4.1 | ResolutionInPositiveCharacteristicPartIII §3.1 | open head | yes | definitions, (a)–(d) |
| 4.1 | JetSchemesAndArcSpaces §0.2 | main | yes | infinite order |
| 4.2 | ResolutionInPositiveCharacteristicPartIII §3.2 | open head | yes | (i); (iii) compared |
| 4.2 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (f); see R01, C01 |
| 4.3 | ResolutionInPositiveCharacteristicPartIII §3.3 | open head | yes | (ii) |
| 4.4 | ResolutionInPositiveCharacteristicPartIII §2.4 | open head | yes | (iii) |
| 4.4 | ResolutionInPositiveCharacteristicPartIII §3.3 | open head | yes | (iii) |
| 4.5 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (a); (d) for a Check |
| 4.6 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | words, (a) |
| 5.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | open head | yes | (c) |
| 5.1 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | (i)–(iii) |
| 5.2 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | (iv) |
| 5.3 | ResolutionInPositiveCharacteristicPartIII §5.2 | open head | yes | outline there, said |
| 6.1 | ResolutionInPositiveCharacteristicPartIII §5.3 | open head | yes | definitions, (a), (b) |
| 6.2 | ResolutionInPositiveCharacteristicPartIII §5.4 | open head | yes | same hypotheses and conclusion |
| 6.2 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (f), second Check only |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | definition, (a), (b) |
| 7.1 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | smooth off, resolves, cusp Check |
| 7.1 | ResolutionInPositiveCharacteristic §4.2 | open head | yes | unit-span Check |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | (a)–(c) |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | (c) |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (a)–(c) |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (d) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | definitions, (a), (b) |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | regular ⟺ formally smooth |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | depth-0 criterion (API) |
| 8.2 | DerivedDeRhamCohomology §0.27 | this head (addition) | yes | (a), (f), (g); see C01 |
| 8.3 | LocalFieldsRamificationPartII §5.7 | this head (addition) | yes | (c) inequality; see R01 |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head | yes | (a), (b) |
| 9.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | resolving centre |
| 9.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | finite cover |
| 9.1 | ResolutionInPositiveCharacteristicPartV §7.4 | open head | yes | same statement |
| 9.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | Lean definitions identical |
| 9.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | gradings, homogeneous spans |
| 9.2 | ResolutionInPositiveCharacteristic §4.2 | open head | yes | `GAR` identical |

Downstream use: 9.2 (SR_k and RC_k imply GAR_k), 9 clauses: k perfect of characteristic p → Mathlib `PerfectField`, `CharP`; K and finite J → Mathlib; A finitely generated with fraction field K → `Subalgebra.FG`, `IsFractionRing`; the grading → ResolutionInPositiveCharacteristic §4.1; a nonzero finite homogeneous span → its §4.1; smooth off → its §3.3; SR_k → 6.2 / ResolutionInPositiveCharacteristicPartIII §5.4; RC_k → 9.1 / ResolutionInPositiveCharacteristicPartV §7.4; resolves → ResolutionInPositiveCharacteristic §3.3.

Downstream use: 8.3 (finite frame cover given SR_k), 7 clauses: K of characteristic p essentially of finite type → Mathlib; marked algebra → 7.1 / Part V §1.2; valuation family → 8.1 / Part V §2.3; common-maximum formulas → 1.5 / Part V §2.2 with the parameters of 7.2 and the tilts of 7.3; Cartier frames → 3.1 / Part V §2.1 on `TauCeti.IsPBasis`; adapted pairs → 3.2; SR_k → 6.2.

Downstream use: 2.2(b) (weights of multigradings), 4 clauses: finite J and fraction field → Mathlib; grading → ResolutionInPositiveCharacteristic §4.1; weight → 2.1 / Part V §1.1; homogeneous → `Weight.IsHomogeneous`.

- Earlier findings: R01 not repaired (above); C01 stands, and the description now states it; C02 repaired: the description now reads "new sections at the end of a layer, with their declarations appended to `Suggested.lean`" and lists what DefectOfValuedFields gains.
- Source locators checked against the text: the 15 sampled targets, in 21 files of OAI26lib at commit 25d68c0 read through the sources service (the declarations named in the table). No README locator is flagged unverified.
- Library declarations opened at the pins: Mathlib `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `…_of_linearIndependent_of_lift_rank_le` (LinearAlgebra/Dimension/Free.lean), `Real.rank_rat_real`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `RingHom.rangeRestrictFieldEquiv`, `WithZero.log` (with `log_zero`), `WithZero.exp`, `LocalSubring.exists_le_valuationSubring`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.coordDerivation`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Valuation.le_gauss_iff`.
- Cross-roadmap citations resolved: 57 on *Needs:* lines (table above), read at main or at the open heads of Part III (73c8dcc), Part V (7146d9a) and ResolutionInPositiveCharacteristic (02752b8).
- Lean: the file elaborates with three `sorry` warnings only. The elaborated types of the three theorems match README 2.2(b), 8.3 and 9.2. The restated definitions agree body for body with the Lean files of ResolutionInPositiveCharacteristic, Part V and Part III up to names of binders and fields; `CartierFrame.IsAdapted` is wider, as 3.2 says. On a scratch copy, `rfl`, `trivial`, `infer_instance`, `simp` and `aesop` close none of the three; `WithZero.log 0 = 0` and `0 < ArchimedeanClass.mk 0` hold, so the value at 0 and the zero valuation are read as the README says.
- Automatic checks, rerun here: every check passed; dependency check 0 problems; section check 0 findings; no supplier gap; no change outside the folders the pull request names.
- Filed text: 11 sections compared (board issue 40703); departures: none. The repair of R01 carries the filed additions as citations of the sections that state them, which is no departure.

Overlap check: read ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI and LocalUniformization. Part III owns log valuations, orthogonal p-monomials, log volume, formal motions, orbits, extension data and SR_k, cited here. Part V owns weights, marked algebras, centred valuations, tilts, Cartier frames, valuation families, ideal values and RC_k, cited here, and its scope agrees. The graded ring of a valuation, p-bases of function fields and valuation p-bases are added to the same suppliers by Part III and by this pull request (R01). Three sentences in other folders are out of date and are for their own reviews: Part III's scope gives weights, marked algebras, valuation families and ideal values to this roadmap, and the scopes of Parts IV and VI give it formal motions. LocalUniformization shares nothing this roadmap owns.

Source independence: 16 passages compared with 1 source (the README's statements of the 15 sampled targets and of 9.2 against OAI26lib's declarations and docstrings), none shared beyond formulas and statements of a dozen words; largest share OAI26lib, 48 of 48 locators; contents compared with OAI26lib's module folders: independent (Layers 3, 4 and 8 each draw on three or more folders, and the *Needs:* lines force the order). Tei03 carries no locator in this folder's layers and was not compared in this round.

Research link: the graded ring of a valuation and its transcendence-degree formula, used in 1.4 and 8.3, are tools of Teissier's valuative programme for local uniformization (Teissier 2003, §2.3 and Proposition 3.5; README References). GAR_k is the affine core of log resolution in positive characteristic (README Summary).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published, personal and importance tests: openai/math, lean/OAI at 25d68c0 (unrefereed, read at the repository), carries `affine_resolution`, `exists_finite_frame_cover`, `Weight.exists_of_multigrading` and the central notions. Field: algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `MarkedAlgebra`, `ValuationFamily` and `ExtensionData` in `Suggested.lean` follow, field for field with new names, the structures of openai/math (lean/OAI/AlgebraicGeometry/Resolution, commit 25d68c0, Apache-2.0). Whether a notice is needed is for a human to decide.
