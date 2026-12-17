<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37590#issuecomment-7819908483 -->
Review (claude) of 1465aa4

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory (consequences of abc). The only source of every headline target, of the run bound M_C and of the constants is AAC26, a GitHub repository of machine-written Lean, unrefereed (venue read from the fetched files and the manifest's version note). No refereed source found: I searched the README and the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source (34 files of AAC26), none shared beyond two formula-bearing statements (8.2 and 8.6(b), see N04), which the mathematics forces; largest share AAC26, 30 of 30 locator lines; contents compared with the file tree of AAC26: independent (the folder ConsecutiveSquareValues feeds Layers 3, 5, 6, 7 and 8, the folder DiophantineCorollaries feeds Layers 4, 8 and 10; no layer corresponds to a folder).

**Research link:** the headline targets are statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), made conditional on the parent roadmap's abc-type predicates: sums of k-full numbers, Büchi's problem, asymptotic Fermat over number fields of bounded degree. Rests on the README and on AAC26; no refereed source is cited.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Dobrowolski's bound for the Mahler measure gives no height gap in degrees 1 and 2, so it cannot be substituted for g in 10.1

   A reader who follows the last sentence of the route of 10.3 ("Smaller constants follow by substitution: c = c_gen, and the gap of 4.2(b) or of ClassicalArithmeticCompletion §6.60", line 679) has no g(d) to substitute. The hypothesis of 10.1 asks for g(d) > 0 with h(x) ≥ 1/g(d) for every nonzero x of infinite order in every number field of degree at most d, and that always includes elements of degree 1 and 2. ClassicalArithmeticCompletion §6.60, as it stands on main, is stated for degree d ≥ 2 only and reads M(α) ≥ 1 + (1/11700)·(log log d/log d)³. At d = 2 the right side is 1 + (1/11700)·(−0.36651/0.69315)³ = 1 − 1.26·10⁻⁵ < 1, so the bound is the trivial M(α) ≥ 1 (the section says so itself), and at d = 1 it says nothing. The same overclaim is in 4.2 (line 250: "§6.49 and §6.60 (Dobrowolski) give far sharper explicit gaps") and in the comparison list of Scope and ownership (line 729).

   The smallest change: in 10.3 name §6.49 instead of §6.60, with the non-integral case of 4.2(b). §6.49 gives house(α) > 1 + 1/(4e·δ²) for a nonzero algebraic integer of degree δ that is not a root of unity, hence h(α) ≥ (1/δ)·log(1 + 1/(4e·δ²)), which decreases in δ; a non-integral x has h(x) ≥ (log 2)/d by the argument of 4.2(b). So g(d) = d/log(1 + 1/(4e·d²)) satisfies the hypothesis of 10.1. Tested at d = 2 on the golden ratio: h = (1/2)·log 1.618 = 0.2406 ≥ (1/2)·log(1 + 1/(16e)) = 0.0114. In 4.2 and in Scope, say that §6.60 gives a gap in each fixed degree at least 3 and §6.49 in every degree for algebraic integers.

**Summary.** Possibly out of scope: every headline target rests on one unrefereed, machine-written Lean repository; no refereed source is cited for any of them. The mathematics of the design is sound: I recomputed every statement, route and Check of the fifteen sampled sections and of the three headline theorems, and found no false stated result; every cited library declaration exists at the pins and every cited section of the two supplier roadmaps states what is used. One finding blocks: 10.3 says that the height gap of 10.1 can be taken from Dobrowolski's bound for the Mahler measure, which gives no gap in degrees 1 and 2 and so never supplies the hypothesis of 10.1. There are four small corrections and five format notes, none blocking.

Source independence: 22 passages compared with 1 source (34 files of AAC26), none shared beyond two formula-bearing statements (8.2 and 8.6(b), see N04), which the mathematics forces; largest share AAC26, 30 of 30 locator lines; contents compared with the file tree of AAC26: independent (the folder ConsecutiveSquareValues feeds Layers 3, 5, 6, 7 and 8, the folder DiophantineCorollaries feeds Layers 4, 8 and 10; no layer corresponds to a folder).

Research link: the headline targets are statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), made conditional on the parent roadmap's abc-type predicates: sums of k-full numbers, Büchi's problem, asymptotic Fermat over number fields of bounded degree. Rests on the README and on AAC26; no refereed source is cited.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory (consequences of abc). The only source of every headline target, of the run bound M_C and of the constants is AAC26, a GitHub repository of machine-written Lean, unrefereed (venue read from the fetched files and the manifest's version note). No refereed source found: I searched the README and the manifest.

## C01 — Four source files are cited at a section whose statement they do not contain

A reader who opens the file finds another step of the argument. In 6.3 (line 397), P5/CSV/RangeMemRange.lean proves the bound of N_(P_J)(x) by the part above D and the sum over i of the places with ord_v(x − i) ≥ 2 (AAC26, that file, line 118 onwards of its text): this is the middle step of 6.4, not of 6.3. In 8.3 (line 517), P5/CSV/HpPrime.lean proves "c·m a square implies m powerful outside c" (its line 12), which is 1.2(d) and is used in 8.4. In 8.5 (line 551), P5/CSV/Corollaries.lean contains 8.1 and 8.2 only (its lines 29–63) and no statement on square values of non-squares; FS/SquareValues.lean, cited beside it, does state 8.5. In 1.2 (line 72), P5/CSV/SquareValueTests.lean uses "powerful outside D" without defining it; the definition is in P5/CSV/CoprimeConditionCondition.lean. Move the first two to 6.4 and to 1.2 or 8.4, drop or replace the third, and add the fourth.

## C02 — The auxiliary exponent 100 in 2.2 is the source's, not a choice made outside it

The route of 2.2 ends "The route is the filer's; the auxiliary exponent 100 is the filer's choice" (line 110). The source applies its form of 2.1 with the same triples: (3, 3, 100) for n and n + 2 in P5/IC/CastNonnegLeTrans.lean (line 24 of its text) and (3, 2, 100), (2, 3, 100) with the exponent 217/3000 in P5/IC/NatAbsNatCast.lean (lines 20–24 and 43). Say that the route and the exponent 100 are the source's.

## C03 — The Check of 5.1 on G^[2] states a condition that never holds

"G^[2] lifts G only when G^[2] ≥ G^[99]" (line 302) is true by definition, but for a run-admissible G the condition fails at every b: by 5.1(a) and (b), G^[99](b) = G^[97](G^[2](b)) > G^[2](b). As a negative control the Check should say that G^[2] does not lift G; as written it suggests that it sometimes does.

## C04 — The example of Layer 6 reads (R2) as a bound on the length of a run, which it is only for elements of very large height

The inequality J ≤ 4 + 2·(log abs(D) + d_F + G(g))/h(x) (line 416) is true for J ≤ g, but since G(g) ≥ (g + 2)^(g+2) > g ≥ J it restricts J only when h(x) exceeds about 2·G(g)/g. For every other x it follows from J ≤ g. The use made of (R2) in 7.1 is the other reading: a long run bounds h(x). One clause saying so would keep a reader from expecting a run bound here.

## N01 — "The filer", "the filed route" and "the filed property" (eleven places, for example lines 90, 435 and 449) refer to a submission the reader of the roadmap cannot see. Say "the source's" where that is meant and "ours" otherwise.

## N02 — The third Check of 2.1 (line 98) says "(a) says little", but 2.1 has no part (a); "the bound" is meant.

## N03 — The Needs lines of 3.2 and 7.1 omit declarations their routes use and the supplier contracts list: the positivity of the index and Mathlib's bound of the leading coefficient by the Mahler measure in 3.2, the squarefree criterion and Gauss's lemma in 7.1.

## N04 — The statement of 8.2 (line 491) and of 8.6(b) (line 558) coincide, formula for formula and with the same connecting words, with the module docstrings of FS/BuchiProblem.lean and FS/BuchiMultiplicationDefinable.lean (AAC26, lines 11–12 of each text; about 25 and 17 consecutive tokens, mostly formulas). The statements can hardly be written otherwise, so this is no finding; the author would be safer with the quantifiers in another order ("Let M ≥ G(2). If the squares of x(0), …, x(M − 1) have second differences 2, then …").

## N05 — In 8.2 and 8.6 the conditions "G(2) ≥ 2" and "max(G(2), 2)" are always met: the Check of 8.2 shows G(2) ≥ 5 for every G with (R4)_G. A clause saying that the maximum is kept for agreement with the source would do.

## Questions for the author

- Büchi's problem, sums of powerful numbers and asymptotic Fermat as consequences of abc-type hypotheses have, as far as I remember, a refereed literature (Vojta on diagonal quadratic forms, Pasten on powerful values of polynomials, the standard lists of consequences of abc). I did not read any of it for this review. Should the README cite such sources for the statements, with AAC26 for the constants?
- 8.2 says that its second form is the formal-conjectures statement of Büchi's problem (FC/BuchiBridge.lean). 8.2 was not in the sample and I did not open that file.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 k-full, rad(n)^k ≤ n | 72; 8; 12; k = 1 | 72 = 2³·3²: 2-full, not 3-full, 6² = 36 ≤ 72; rad(8)³ = 8; 3 ∥ 12 | true | none |
| 1.2 powerful outside D | m = 0, ±1; D = 0; 12 outside 3; 6 outside 2; 18 outside 2 | every prime divides 0 and ℓ² ∣ 0; no prime is prime to 0; 4 ∣ 12; 3 ∥ 6; 9 ∣ 18 | true | none |
| 2.1 linear relation | 8 + 1 = 9 with (3, 100, 2); u = v = w = 2^(4N); p = q = r = 1 | 1 − 1.1·253/300 = 217/3000; 9^(217/3000) = 1.172; 9/6^1.1 = 1.254; exponent −2 − 3ε with X ≥ 2 and K ≥ 2^(−ε) | true; gcd hypothesis needed | none |
| 2.2 (headline 1) | (3, 100, 3); (2, 100, 3); K₉, K′₉ | 1 − 1.1·203/300 = 767/3000 > 1/4; 2^2.1 = 4.287 < 5; 5K ≥ 4.67; 217·14 = 3038 > 3000; T₃(198), T₃(504) as in the source | true | C02 |
| 3.1 disc against Mahler measure | X² + 1; X² − 2; e = 1; X^e − 1; e = 2…7 | 4 ≤ 16; 8 ≤ 64; 1 = 1; e^e ≤ e^(2e); e^(2e) against 2^(e(e−1)): 16/4, 729/64, 65536/4096, 9.77·10⁶/1.05·10⁶, 2.18·10⁹/1.07·10⁹, 6.78·10¹¹/4.40·10¹² | true; crossover at e = 7 | none |
| 3.4 and c_gen ≤ c_disc (used by 10.1) | d = 1, 2, 3; J = 0 at ℚ(i) | c_gen = 0, 32, 300; c_disc = 7, 180, 1683; difference 2d⁶ − 2d⁵ + 5d⁴ + 2d; the four terms sum to d(d − 1)(2d³ − d² + d + 2); log 4 > 0 at J = 0 | true; J ≥ 1 needed | none |
| 4.1 count | ℚ, J = 1; ℚ(i), J = 0 | 7 elements, B_TC = 11² = 121, B = 3·37² = 4107; 5 elements, B_TC = B = 2·9³ = 1458 | true | none |
| 4.2 gaps | B(0, 1), B(1, 1); λ(1); 2^(1/n) | g_B(1) = 2·4108 = 8216; λ(1) = (log 2)/10; e·k·h < e(B(e, 1) + 1)/g_B < 1 | true | R01 for the comparison sentence |
| 5.1 run-admissible, lifts | b ↦ (b + 2)^(b+2); identity; G^[2] | G^[k](b) ≥ G(b) from G^[k−1](b) ≥ b; G^[99] > G^[2] pointwise | true | C03 |
| 5.2 step_C, M_C | C = 0; b = 0, 1; r = 2 | 4, 27; M_C(2) ≥ 256; the source's step and 99⁵ iterations agree | true | none |
| 6.3 P ⇒ (R0) ⇒ (R1) | P₃; J = 0; g″ = (g + 2)^(g+2) | 1 + 3 + 2 = 3!; J! ≤ g″; (deg f, g, d, g) lies in the box of step_C(g); G(g″) ≤ G(G(g)) | true | C01 |
| 6.1, 6.4 (used by 7.2) | X² + 1 at 7 and 2, v = (2 − i); 2X − 1 at 1/2 | (i − 7)/(2 − i)² = −1 − i, so ord = 2; i − 2 = −(2 − i), ord 1 with p(2) = 5; N_(P₂)(1/2) = log 2; (g/2)·log(2g) ≤ g² | true | C04 |
| 7.1 (used by 7.2) | r = 1, 2; filed J at r = 1…4 | r + (2r − 2)r + r(r − 1) = 3r² − 2r; J/2 − 2 = 3r² + 1; 13 ≤ 27, 32 ≤ 256; 19, 152, 657, 1930 against 27, 256, 3125, 46656 | true | none |
| 7.2 no long run | r = 1, B = 27; p = 1 | (B + 2)³ = 24389 ≥ (r + 1)(3B + 1) = 164; translates by j = 0 and 2B + 1 stay in a block of length 3B + 1; 2B + 1 ≤ 2B is absurd | true; deg ≥ 1 needed | none |
| 8.1 (headline 2) | X²; X² + 2; X at r = 1 | X² not separable; value 2 at 0; X gives G(1) ≥ 3 | true | none |
| 8.2 (headline 2) | 6², 23², 32², 39²; x(i) = i + 7; M ≤ 1 | differences 493, 495, 497; X² + 492X + 36 gives 36, 529, 1024, 1521; hence G(2) ≥ 5 | true | N04, N05 |
| 8.3 power values | X²(X + 1), r = 3; r = 1; negative r-th powers | e = (2, 1), both < 3; ord_ℓ f(i) = e_k not a multiple of r | true | C01 |
| 8.5 non-squares | r = 0; X²(X + 2); t constant | (r + 1)(M(r) + 1) ≥ 1 value; e = X, t = X + 2; M(r′) ≤ M(r) | true | C01 |
| 8.6 (headline 2) | x = 3; (2, 3, 6); M = 1 | 2c + 1 = 2x + 1 gives c = x; 25 = 4 + 9 + 12 | true | N04, N05 |
| 10.1 (headline 3) | ζ₆ + ζ₆⁻¹ = 1; (3/5)² + (4/5)² = 1 | n·μ ≤ (5 + S + S²d)(1 + σ); n − R ≥ (Rg + 1)(1 + β); μ ≤ R/(2(Rg + 1)) < 1/g | true; roots of unity must be allowed | none |
| 10.2 (headline 3) | K = 1; K = e; direct bound from Q(1, K) | R = 10, 3R + 1 = 31; R ≤ 14, 43; S₁ = L, g(1) = 2 as log 2 ≥ 1/2; directly c^(n−6) ≤ K gives n ≤ 6 + L/log 3, below 3R + 1 | true | none |
| 10.3 published constants | A₅(e, 0); c_disc(0); §6.60 at d = 2 | T₂(2500·2^e·2); 0; 1 − 1.26·10⁻⁵ | statement true; route sentence false | R01 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes | yes | Q ⇒ Q± for all real ε, K |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes | K_n ≤ K′_n; monotone; K ≥ 2^(−ε) |
| 3.2 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | log M = deg·h |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes | h of sums, products, integers |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes | naive height ≤ 2^d·M; the count d(2⌊B⌋ + 1)^(d+1) |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes | h ≥ h_fin |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes | h_fin, norm sums, rad_F |
| 6.2, 6.3 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C), N_f |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes | §1.2(a) for D, §1.2(b) for x − i |
| 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | log M = deg·h |
| 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C) |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | C₅; S; D_pol, C_pol; the reduction with C′ : ℕ² → ℕ |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes | N(d, ε, A) |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes | N(1, ε, C) ⇔ Q(ε, e^C) |
| 10.3 | ExplicitConsequencesOfAbc §2.1 | yes | yes | A₅(d, n) = T₂(2500·2^d·(n + 2)) |

ExplicitConsequencesOfAbc is not on main and is in no open pull request: it is a design on the board, accepted in its second round, and I read its README at that state. The merge order of this checkout does not list it yet. The dependency check reports:

    candidate: ExplicitConsequencesOfAbcPartII is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModelsPartII (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 127 edges, 0 problem(s)

No UPWARD or CYCLE line. The design declares no gap and no supplier addition, and I found no dependency named only in prose.

Overlap check: read CyclotomicPolynomialsAndMahlerMeasure, HeightsAndUnits, DiophantineApproximationAndTranscendence; the ineffective height gap in bounded degree is owned by HeightsAndUnits §1.3 and the count of algebraic numbers of bounded degree and naive height by DiophantineApproximationAndTranscendence §0.3, both cited and not restated; nothing else shared.

## Verified sound

- All 30 sections read; every statement, route and Check of the 15 sampled sections recomputed (table above), and the routes of 3.2, 3.3, 3.4, 4.3, 6.1, 6.4, 7.1, 8.2, 8.4, 9.1, 9.2 and 10.1 as well, since the sampled sections and the headlines rest on them. No stated result is false and no Check is false.
- Sources, 15 sampled sections: the statements agree with AAC26 at the files cited. 1.1 and 2.2 with FS/ExplicitAbcConsequences.lean (k-full with n > 0; the bounds (5·T₃(504))⁴ and (T₃(504) + 1)^14); 2.1 with P5/IC/PrimeConditionCondition.lean (same hypotheses, exponent and right side); 3.1(b) with P5/CSV/CastRingHomMahlerMeasure.lean; 4.1 and 4.2(a) with P5/DC/ComputableCondition.lean and CorollariesCondition2.lean; 5.1 with P5/EffectiveFaltingsCosets/EffectiveSpecialisation/Bounded.lean; 5.2 with FS/BuchiProblem.lean; 6.3 with P5/CSV/NaiveHeightLE.lean and MaxIterateOne.lean; 7.2 with P5/CSV/HdiscAddBound.lean (L = 3B + 1) and SquareValueTests.lean; 8.1, 8.3, 8.5 with the three statement files (the source has r ≥ 2 in 8.3; r = 1 is immediate); 8.6 with FS/BuchiSquaringDefinable.lean, BuchiMultiplicationDefinable.lean and P5/DC/MaxCondition2.lean; 10.2(a) with FS/AsymptoticFermat.lean. 10.2(b) is the design's own corollary and I checked its derivation. The author flagged no locator as unverified.
- Library, at the pins: all 40 Mathlib and 22 Tau Ceti declarations of the supplier contracts exist in the files named. Opened for their statements: `TauCeti.finite_setOf_naiveHeight_le` (finiteness and the count d(2⌊B⌋₊ + 1)^(d+1), in `TauCeti/NumberTheory/Height/Counting.lean`), `TauCeti.naiveHeight_le_two_pow_mul_mahlerMeasure`, `TauCeti.log_mahlerMeasure_eq_mul_absLogHeight₁`, `TauCeti.NumberField.Units.unitHeightLowerBound` (log 2/(1 + Σ_(k ≤ d) k(2·4^k + 1)^k)) and its bound for nonzero integral elements of infinite order, `Polynomial.discr_ne_zero_iff` (nonzero polynomial over a field), `TauCeti.discr_C_mul`, `Polynomial.discr_comp_X_add_C`, `Polynomial.discr_eq_leadingCoeff_pow_mul_prod_roots_sub_sq`, `Polynomial.norm_discr_le_two_pow_mul_mahlerMeasure_pow_mul_norm_eval_derivative_sq` (degree ≥ 2, as the README says), `Matrix.norm_det_le_prod_sum_norm_of_nonempty`, the index formula, `TauCeti.primitiveMinpoly_eq_of_irreducible` (positive leading coefficient, hence "±q"), `TauCeti.AsymptoticFermat`, and Mathlib's `Polynomial.discr_C`, `Polynomial.discr_of_degree_eq_one`, `Polynomial.resultant_deriv` (positive degree), `Polynomial.exists_mul_add_mul_eq_C_resultant`, `Field.primitive_element_iff_algHom_eq_of_eval'`, `FermatLastTheoremWith`.
- Duplication by object: Mathlib has no k-full or powerful integers; Tau Ceti has no bound of a discriminant by the Mahler measure alone, no primitive element with a counted set of coefficients and no count of elements of bounded height in one number field; no roadmap on main or open states Büchi sequences, values powerful outside an integer or asymptotic Fermat with coefficients. `TauCeti.IsPowerful` and HabiroCohomologyFoundations §5.26 are other uses of the word, as the README says.
- Organisation: the order of the layers is forced by the dependency lines (2 needs 1; 6 needs 1 and 5; 7 needs 3, 5, 6; 8 needs 7; 9 needs 5–8; 10 needs 3–4); no layer is named after a source's file or folder.
- Downstream use: Büchi's problem under P(C) (9.1(b)), 4 clauses: P(C) → ExplicitConsequencesOfAbc §3.1; the length M_C(2) → 5.2; the sequence condition and the conclusion → 8.2; the chain from P(C) to (R4) → 6.3, 6.4, 7.1, 7.2.
- Downstream use: asymptotic Fermat with coefficients (10.1), 7 clauses: number field of degree at most d → Mathlib `NumberField`; N(e, 1, A(e)) → ExplicitConsequencesOfAbc §2.3; discriminant bound c(e) → 3.4; gap g(d) → 4.2; h → Mathlib `NumberField.absLogHeight₁`; C_F(d) → 10.1; root of unity → Mathlib `IsOfFinOrder`.
- Downstream use: 3-full numbers two apart (2.2(a)), 3 clauses: Q(1/10, K) → ExplicitConsequencesOfAbc §2.2; 3-full → 1.1; the bound → 2.1.
- The plan file agrees with the README on the eight targets I compared (2.1, 3.4, 4.1, 4.2, 5.2, 7.1, 8.6, 10.1), and counts 30 targets and 78 tests.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline and padding probes do not apply at this stage.
- The source files cited only at sections outside the sample (FS/SeparableSquareValues.lean, CubicSquareProgressions.lean, FC/BuchiBridge.lean, the files of P5/CRH, and several of P5/CSV and P5/DC) were not opened.
- The licence of AAC26 is taken from the manifest's note; I did not read the repository's licence file.
- Automatic checks set aside as false positives: the lead that ExplicitConsequencesOfAbc exists nowhere (it is the accepted design on the board described above).

## Source issues

- none

## For the human reviewers

- Scope: every headline target (2.2, 9.1, 10.1–10.3) has AAC26 as its only source, a GitHub repository of machine-written Lean, unrefereed (`packages/ExplicitConsequencesOfAbcPartII/sources.toml`); no refereed source is cited.
- Scope: the authors of AAC26 (Alpöge; Sutherland) do not match the account that owns this work; no statement rests on the author's own manuscripts.
- Scope: the source's statement files assert these results without hypothesis (for example FS/BuchiProblem.lean, its lines 11–15 and 105); the design states them only as implications from the predicates.
- Licence: AAC26 is recorded as Apache-2.0, class author-page; the statements of 8.2 and 8.6(b) coincide with two docstrings of the source in their formulas and connecting words (N04).
- Order: the parent ExplicitConsequencesOfAbc is an accepted board design, not on main and not in the merge order of this checkout; this roadmap can merge only after it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1465aa4df9610169d4502eabd5a4cd951cd2a45a", "job": "REV-DESIGN-ExplicitConsequencesOfAbcPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
