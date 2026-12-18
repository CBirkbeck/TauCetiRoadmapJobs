<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37719#issuecomment-7827656830 -->
Red team round 2 pass a (claude) of ce194f8

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (12 files of AAC26: six statement files and six project files, against the Summary, 2.2, 3.4, 5.2, 7.2, 8.2, 8.5, 9.1(b)–(e), 10.3 and two docstrings of `Suggested.lean`); one sentence of the Summary follows a docstring of the source clause by clause (C01), the others share only formulas and runs of at most six words that the mathematics forces; largest share AAC26, 30 of 30 locator lines (it is the only source); contents compared with the file tree of AAC26: independent (its folder ConsecutiveSquareValues feeds Layers 3 and 5–8, DiophantineCorollaries Layers 4, 8 and 10, CrossRatioHeights only 3.3–3.4, IntegerCorollaries only Layer 2; no layer is one folder, and the layer order is forced by the needs lines 2.1 → 1.1, 3.4 → 3.2, 3.3, 6.3 → 5.2, 6.4 → 6.1, 7.1 → 3.1, 3.2, 6.2, 7.2 → 7.1, 8.x → 7.2, 9.1 → 8.1–8.6, 10.3 → 3.4, 4.2, 10.1).

**Research link:** The headline targets are the conditional forms of statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026): sums of k-full numbers under abc, Büchi's problem with an explicit length, square and power values at consecutive integers, asymptotic Fermat with coefficients over number fields of bounded degree. Rests on the AAC26 files I read and on the README summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: 2.1, 2.2, 9.1 and 10.3 are carried by AAC26 as read in its files; 3.4 is carried with the larger constant c_disc, and 10.2(b) is the degree-one instance of 10.1. Field: number theory, which passes on its own. No author of AAC26 matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. The nine remarks of the first round (seven small corrections and two format notes; neither pass had a finding) are all repaired at this head, and no repair introduced an error. I then read every line of `packages/ExplicitConsequencesOfAbcPartII/README.md` (30 sections) and of `Suggested.lean` (24 declarations) again, recomputed every statement, route, constant and Check, reopened the library declarations and the supplier sections the routes lean on, and opened twelve files of the source, nine of them files the first round had not all opened. No stated result is false, unsupported or unowned, and no sentence asserts false mathematics. Accepted; one small correction and three format notes, none blocking.

Source independence: 12 passages compared with 1 source (12 files of AAC26: six statement files and six project files, against the Summary, 2.2, 3.4, 5.2, 7.2, 8.2, 8.5, 9.1(b)–(e), 10.3 and two docstrings of `Suggested.lean`); one sentence of the Summary follows a docstring of the source clause by clause (C01), the others share only formulas and runs of at most six words that the mathematics forces; largest share AAC26, 30 of 30 locator lines (it is the only source); contents compared with the file tree of AAC26: independent (its folder ConsecutiveSquareValues feeds Layers 3 and 5–8, DiophantineCorollaries Layers 4, 8 and 10, CrossRatioHeights only 3.3–3.4, IntegerCorollaries only Layer 2; no layer is one folder, and the layer order is forced by the needs lines 2.1 → 1.1, 3.4 → 3.2, 3.3, 6.3 → 5.2, 6.4 → 6.1, 7.1 → 3.1, 3.2, 6.2, 7.2 → 7.1, 8.x → 7.2, 9.1 → 8.1–8.6, 10.3 → 3.4, 4.2, 10.1).

Research link: The headline targets are the conditional forms of statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026): sums of k-full numbers under abc, Büchi's problem with an explicit length, square and power values at consecutive integers, asymptotic Fermat with coefficients over number fields of bounded degree. Rests on the AAC26 files I read and on the README summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: 2.1, 2.2, 9.1 and 10.3 are carried by AAC26 as read in its files; 3.4 is carried with the larger constant c_disc, and 10.2(b) is the degree-one instance of 10.1. Field: number theory, which passes on its own. No author of AAC26 matches the pull request's author.

## The first round's remarks at this head

| remark of round 1 | repaired passage at this head | result |
| --- | --- | --- |
| a/C01 = b/C03: EllipticCurves has no §8.6 on main | Scope and ownership, line 747: "EllipticCurves, Layer 8, the item "Asymptotic Fermat from Szpiro", derives asymptotic Fermat over ℤ from Szpiro's conjecture". On main the bullet is `TauCetiRoadmap/EllipticCurves/README.md` line 2267, under the Layer 8 heading. | repaired |
| a/C02 = b/C02: two sentences said no identifier of the source is used | Conventions, Sources, line 32: "Two of its descriptive names are used, `IsBuchiSequence` (8.6) and `fermatExponentBound` (10.3, with other arguments), and the Lean definitions of a Büchi sequence and of the step function of 5.2 coincide with the source's, as their formulas force." The `version_note` of `sources.toml` says the same. Checked against AAC26 further/statements/BuchiProblem.lean lines 90–92 and AsymptoticFermatCoefficients.lean line 58. | repaired |
| a/C03: "published statement" said of conditional statements | 2.2(c), line 114: "which the source states without the hypothesis Q"; 9.2, line 617: "at which the source states the conclusions of 9.1 without the hypothesis S ((c) for r ≥ 2, the case r = 1 being trivial)"; 10.3, line 692, and its docstring: "which the source asserts without the hypothesis N". Each `Statement` I opened is unconditional (ExplicitAbcConsequences.lean lines 159–166, AsymptoticFermatCoefficients.lean lines 63–65, MonicPowerValues.lean lines 100–104 with `2 ≤ r`). | repaired |
| a/N01: one residue class of two | 10.1, first Check, line 662: "for every n ≡ ±1 (mod 6)". 2·cos(nπ/3) = 2, 1, −1, −2, −1, 1 for n ≡ 0, …, 5. | repaired |
| b/C01: the source line of 10.2 credited the source with (b) | Line 683: "statement (a) at the C_F(d) of 10.3 with A(e) = A₅(e, 0), asserted there without hypothesis … Statement (b), with c(1) = 0 and g(1) = 2, and its route are this roadmap's." | repaired |
| b/C04: 9.1(a) followed the source's docstring | 9.1(a), line 598: "the values f(0), …, f(M_C(r) − 1) are not all powerful"; (d), (e), the Summary bullet on runs and three docstrings are in the same form. | repaired (one more sentence of the same kind: C01) |
| b/N01: two dependency lines | Layer 7 Dependencies, line 476: "Layers 1, 3, 5 and 6"; 8.5 needs line, line 552, no longer lists 8.4. | repaired |

No repair changed a statement, a constant, a Lean signature or an id; the repaired sentences are each true as they stand (checked above against main and against the source).

## C01 — The Summary's sentence on asymptotic Fermat with coefficients follows the source's docstring clause by clause

In the fourth headline bullet of the Summary (line 10) the conclusion runs "for every number field F of degree at most d, nonzero a, b ∈ F and n ≥ C_F(d)·(1 + h(a) + h(b)), a solution of a·xⁿ + b·yⁿ = 1 in F has xy = 0, or x and y roots of unity". The module docstring of the source's statement file has the same five clauses in the same order with the same turn "solution of … in F has xy = 0 or … roots of unity" (AAC26 further/statements/AsymptoticFermatCoefficients.lean lines 13–14; the longest shared run is about eight tokens, formula included). It is one theorem statement and most of it is forced, so it is not a finding; it is the same kind of resemblance as the one removed from 9.1(a) in the last round. The roadmap already has the statement in its own form in 10.1 and 10.3 ("if a·xⁿ + b·yⁿ = 1, then xy = 0 or x and y are both roots of unity"); writing the Summary's sentence in that form removes the resemblance.

## N01 — The Dependencies of Layer 9 omit §2.1 of the parent

The needs line of 9.2 (line 621) lists ExplicitConsequencesOfAbc §2.1 (the constant C₅); the Dependencies of Layer 9 (line 636) name only §2.3 and §3.1–§3.3.

## N02 — The route of 10.3 uses ClassicalArithmeticCompletion §6.49, which its needs line does not list

The last sentences of the route of 10.3 (line 694) state alternative constants obtained from ClassicalArithmeticCompletion §6.49 (with §6.6, through 4.2). The needs line (line 696) does not name it; the paragraph is a comparison, and the line could say so ("ClassicalArithmeticCompletion §6.49, for the comparison only"), as the Scope section does.

## N03 — The Conventions cite the field form of the discriminant criterion for an integer polynomial

"A nonzero p ∈ ℤ[X] is separable over ℚ exactly when disc(p) ≠ 0 (Tau Ceti `Polynomial.discr_ne_zero_iff`)" (line 27): that declaration is stated for a polynomial over a field. The form for p ∈ ℤ[X] mapped to ℚ is `Polynomial.separable_map_iff_map_discr_ne_zero`, in the same file `TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`.

## Headline theorems and padding

Headlines of the Summary: the bound for a linear relation between k-full numbers (2.1) with its cases (2.2(a), (b)); the discriminant bounded by heights of generators (3.4); the conclusions at the run bound (9.1(a)–(e), Büchi sequences included); asymptotic Fermat with coefficients (10.3) and Fermat's last theorem for n ≥ 3R + 1 (10.2(b)). Each is statable at the pins and is stated; the module docstring says that 10.1 and 9.2 are not headlines and why. One-tactic probe, by reading: no theorem follows from a definition or one library lemma (2.2 needs 2.1 and a computation with real exponents; the cubic case of 9.1(d) needs a substitution, a degree and a separability argument on top of the first case; the others need the chain of Layers 5–8 or Layers 3–4 and 10.1). The eleven definitions have real bodies and each is used by a stated theorem. No `sorry` in a definition, no `set_option`, no `lemma`, no `#eval`.

## Declarations of `Suggested.lean` against the README

Context for all: `namespace TauCetiRoadmap.ExplicitConsequencesOfAbcPartII`, `universe u`, no `variable` and no `include`; every binder is in the declaration's own signature. I compared the elaborated types recorded for this head with the README statements (no Lean was run in this pass, and nothing changed).

| declaration | README | values computed on each side | result |
| --- | --- | --- | --- |
| `AbcBound` | Q, parent §2.2 | body equal to the parent's `Suggested.lean` lines 71–73; at 1 + 1 = 2: K ≥ 2^(−ε) | agrees |
| `logRadical` | rad_F, parent §1.3 | body equal to the parent's lines 61–64; x = 1/9: primes 2, 3, value log 6; x = 0, 1: infinite support, value 0 | agrees |
| `DiscrOutsideAbcBound` | N, parent §2.3 | (1 + ε)·rad_F + A·(1 + D_F), D_F not divided by d; fields in `Type u` | agrees |
| `logCountingFunction` | N_f, parent §3.1 | valuation of x above 1 or of f(x) below 1; f = X(X − 1), x = 1/2: log 2 | agrees |
| `PolynomialValueBound` | P(C), parent §3.1 | n coerced to ℝ before the division (the real number 1/(n + 1)); C at (deg f, H, finrank, n); deg f ≤ 1: left side ≤ 0 | agrees |
| `IsKFull` | 1.1 | 72: 2-full, not 3-full; 0 excluded | agrees |
| `IsPowerfulOutside` | 1.2 | (D, m) = (3, 12) yes, (2, 6) no, (D, 0) yes, (0, m) yes | agrees |
| `rpow_max_le_of_isKFull` | 2.1 | exponents 1/p in ℝ; at 1 + 8 = 9, (3, 100, 2): 9^(217/3000) = 1.1723 ≤ K, and Q(1/10, K) forces K ≥ 1.2539 | agrees |
| `le_five_mul_pow_four_of_isKFull_three` | 2.2(a) | exponent 767/3000, 2^2.1 = 4.287 < 5, 3000/767 = 3.911 ≤ 4 | agrees |
| `le_add_one_pow_fourteen_of_isKFull` | 2.2(b) | exponent 217/3000, 3000/217 = 13.82 ≤ 14; same shape as the source's statement (m = n + 1 or n = m + 1) | agrees |
| `log_abs_discr_le_of_adjoin_eq_top` | 3.4 | real subtraction; d = 1: 0 = log 1; d = 2: 32·J; ℚ(i), J = 1: 1.386 ≤ 32 | agrees |
| `runStep`, `runBound` | 5.2 | C = 0: 4, 27 at b = 0, 1; 99⁵ iterates | agrees |
| `IsBuchiSequence` | 8.6 | u(i) = (x + i)²: first difference 2x + 1, second differences 2 | agrees |
| `not_forall_lt_runBound_isPowerful` | 9.1(a) | `IsPowerfulOutside 1`; X² excluded by separability; X² + 2 fails at 0 | agrees |
| `exists_sq_eq_add_sq_of_secondDiff_eq_two` | 9.1(b) | 36, 529, 1024, 1521: second differences 2, 2, no c; M_C(2) ≥ 256 | agrees |
| `eq_sq_iff_and_mul_eq_iff_isBuchiSequence` | 9.1(b), 8.6 | (2, 3, 6): 25 − 4 − 9 = 12 = 2·6 | agrees |
| `eq_X_add_C_pow_of_forall_lt_runBound` | 9.1(c) | r = 1: f = X + c; X²(X + 1): exponents (2, 1) below 3 | agrees |
| `not_forall_lt_runBound_isSquare` | 9.1(d) | f = X: 2 is not a square | agrees |
| `not_forall_lt_runBound_isSquare_add_mul` | 9.1(d) | b ≠ 0 present; with b = 0 the values would be constant | agrees |
| `not_forall_lt_isSquare_of_not_isSquare` | 9.1(e) | r = 0, f = 2: one value, not a square; f = 0 is a square and excluded | agrees |
| `fermatExponentBound` | 10.3 | the sum for g_B reads (Σ B(e)) + 1, as the source's; d = 1, A = 0: S = 7, R = 122, g = 8216, value 1002475 | agrees |
| `mul_eq_zero_or_isOfFinOrder_of_discrOutsideAbcBound` | 10.3 | hypothesis and F in the same universe (the route passes to ℚ(a, b, x, y) ⊆ F); sixth roots of unity in ℚ(√−3) satisfy the conclusion | agrees |
| `fermatLastTheoremFor_of_abcBound` | 10.2(b) | K = 1: L = 0, R = 10, n ≥ 31; C_F(1) = 2R + R + 1 | agrees |

## The adversarial pass: one row per statement

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b) | n = 1, 8, 72, 12, 0; k = 0, 1 | rad(72)² = 36 ≤ 72; rad(8)³ = 8; 3 ∥ 12; 0 fails n ≥ 1 | true | none |
| 1.2(a)–(d) | (D, m) = (3, 12), (2, 6), (2, 18), (0, m), (D′ = 0); c·m square with m = 0 | 4 ∣ 12; 3 ∥ 6; 9 ∣ 18; no prime is prime to 0 | true | none |
| 2.1, statement and route | 1 + 8 = 9; u = v = w = 2^(4N); p = 0; p = q = r = 1; negative exponent with K < 1 | exponent 217/3000; ord_ℓ g ≤ ord_ℓ of A, B or C in each of the three cases; X ≤ K·abs(ABC)^(2+ε)·X^((1+ε)s) holds whatever the sign of the exponent; X = 2^(4N+1) against abs(ABC) = 2; 2^(N−2−2ε) ≤ K false | true; gcd and p ≥ 1 needed | none |
| 2.2(a)–(c) | exponents; K = 2^(−1/10) | 767/3000 > 1/4; 5K ≥ 4.66 ≥ 1; 217/3000 > 1/14; K₉ = T₃(198), K′₉ = T₃(504), the source's (5·K(9))⁴ and (K(9) + 1)^14 with K(n) = T₃(36n + 180) | true | none |
| 3.1(a), (b) | X² + 1, X² − 2, X^e − 1, e = 1, crossover | 4 ≤ 16; 8 ≤ 64 and 8 ≤ 16; e^e ≤ e^(2e); e = 1: 1 = 1; (b) smaller for 2 ≤ e ≤ 6, (a) from e = 7 (2e·log e < e(e − 1)·log 2 first at 7) | true | none |
| 3.2(a), (b) | X² + 1, 2X² + 1, 2X³ − 1, e = 1 | a^(e(e−1))/a^(2e−2) = a^((e−1)(e−2)); −432 = 2²·(−108); ((e − 1)(e − 2) + 2e − 2)·e = e²(e − 1) | true | none |
| 3.3 | ℚ(√2, √3); ℚ(i) with β = −i; n = 1; m = 1 | one bad c per pair of embeddings at most, n(n − 1)/2 pairs; n = 2: one bad value, two needed | true | none |
| 3.4 | d = 1, 2, 3; Σ = ∅ in ℚ; J = 0 at Σ = {i} | 2d³(d−1)² + d²(d−1) + d³(d−1) + 2d(d−1) = c_gen(d) for d < 40; c_gen = 0, 32, 300; c_disc = 7, 180, 1683; c_disc − c_gen = 2d⁶ − 2d⁵ + 5d⁴ + 2d for d < 40; log 4 > 0 at J = 0 | true; J ≥ 1 needed | none |
| 4.1 | (ℚ, 1), (ℚ(i), 0); d ≤ 6, J ≤ 5 | 7 against 121 and 4107; 5 against 1458 = 1458; B_TC ≤ B in all 36 cases | true | none |
| 4.2(a), (b), comparison | d = 1, 2, 3 | e·(B(e, 1) + 1)/g_B(d) ≤ e/(d + 1) < 1; g_B(1) = 8216; λ(1) = 0.0693 = the library's constant at 1; log(1 + 1/(4·e·d²)) = 0.0880, 0.0227, 0.0102 against λ(d) = 0.0693, 0.00032, 1.1·10⁻⁷ | true | none |
| 4.3 | x = 4, s = {2, 3}; x = 1/9; s = ∅ | log 6 ≤ 2·log 6; x and x − 1 units everywhere gives 0 ≤ 0 | true | none |
| 5.1, 5.2 | G = identity; G^[2] against G^[99]; C = 0 | identity fails at b = 0; G^[99] > G^[2]; step₀ = 4, 27; L_j = L_i^[99^(j−i)] | true | none |
| 6.1(a), (b) | deg p = 0, 1; X² + 1 at v = (2 − i), i = 7 and 2; 2X − 1 | a unit constant has no root; (i − 7)/(2 − i)² = −1 − i, ord 2; i − 2 = −(2 − i), ord 1 with 5 not powerful outside 4 | true | none |
| 6.2, 6.3 | J ≤ 2, J ≤ 4, J = 0; P₃ | left sides ≤ 0; coefficients 1, 3, 2 sum to 3!; g! ≤ (g + 2)^(g+2) for g < 60 | true | none |
| 6.4 | 2X − 1, J = 2; a ramified field F ⊋ ℚ(x) | N = log 2 = log abs(D); the route stays in the given F, so no change of field enters; h(x − i) ≤ h(x) + log(2i) | true | none |
| 7.1 | r = 1, 2, 3 | J = 12, 30, 60 ≤ 27, 256, 3125; r + (2r − 2)r + r(r − 1) = 3r² − 2r; 6r² + r + 6 = 13, 32, 63 | true | none |
| 7.2 | r = 1, B = 27; all B < 500 | 29³ = 24389 ≥ 164; (B + 2)³ ≥ (B + 1)(3B + 1); the two translates lie in one block since 2B + 1 + B = L | true | none |
| 8.1–8.3 | X², X² + 2; 6², 23², 32², 39²; X²(X + 1) | second differences 2, 2; a = 492, b = 36, values 36, 529, 1024, 1521; exponents (2, 1) | true | none |
| 8.4, 8.5 | f = X; λ = 12; λ < 0; r = 0; X²(X + 2) | c = 3; c = −1 allowed, c ∣ r! still; ℓ > r gives r + 1 roots mod ℓ; e = X, t = X + 2 | true | none |
| 8.6, 9.1, 9.2 | x = 3; (2, 3, 6); M = 1; chain L₀ … L₅ | 25 = 4 + 9 + 12; each L_j lifts the previous one; C = C₅(d, D_pol) + C_pol is the parent's §3.3 with C′ = C₅ and the source's constant (AAC26 BuchiProblem.lean lines 27, 84–88, 98) | true | none |
| 10.1 | ℚ(√−3); (3/5, 4/5, n = 2); S_d = 0 | n·μ ≤ 5σ + log 2 + S + S²d(1 + σ) ≤ (R/2)(1 + σ); μ ≤ R/(2(R·g + 1)) < 1/g; R ≥ 10 always | true | none |
| 10.2(a), (b), 10.3 | K = 1; K ≤ e; d = 1, A = 0 | R = 10, n ≥ 31; R ≤ 14, n ≥ 43; 122·8216 + 123 = 1002475 | true | none |

## Supplier citations

All sections are new. ExplicitConsequencesOfAbc is read at the head of its open pull request (a new roadmap, earlier in the merge order); the others on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes | yes | Q ⇒ Q± with the factor g, all real ε, K |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes | K_n ≤ K′_n; monotonicity; K ≥ 2^(−ε) |
| 3.2 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | Mahler measure of an algebraic number, log M = deg·h |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes | heights of products, sums, integers |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes | the count d(2⌊B⌋ + 1)^(d+1) in any field of characteristic zero |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes | h = h_fin + h_∞ |
| 4.2, 10.3, Scope (comparison) | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes | yes | house ≤ M for r > 0; house > 1 + 1/(4ed²); §6.60 for d ≥ 2 with constant 1/11700 |
| 4.2, Scope (comparison) | HeightsAndUnits §1.3 | yes (completed) | yes | |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes | §1.2(b) and rad_F |
| 6.2, 6.3 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C), N_f with poles counted |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes | |
| 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | |
| 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | reduction for C′ : ℕ² → ℕ; C₅ is natural-valued |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes | |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes | N(1, ε, C) ⇔ Q(ε, e^C) |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes | yes | A₅(d, n) = T₂(2500·2^d·(n + 2)) |
| 8.6, Scope (comparison) | LogicAndDefinabilityInNumberTheory §4.15–§4.16 | yes | yes | |
| Scope (comparison) | EllipticCurves, Layer 8, "Asymptotic Fermat from Szpiro" | yes | yes | |
| Scope (vocabulary) | HabiroCohomologyFoundations §5.26 | yes | yes | |

The dependency check on this README against the merge order prints `depcheck: 41 roadmaps, 134 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line.

## Verified sound

- Counts: 24 declarations read; 30 sections read in full, with every Check and example evaluated (24 numerical values recomputed by a script: the exponents of 2.1 and 2.2, c_gen and c_disc and both polynomial identities for d < 40, B_TC ≤ B on 36 pairs, g_B(1), λ(1), the crossover of 3.1, the inequalities of 7.1 and 7.2, the Büchi run, C_F(1)); 12 source files opened for the locators of 2.2, 3.4, 4.1, 4.2, 4.3, 5.2, 7.2, 8.3, 8.4, 8.5, 9.1, 9.2, 10.1 and 10.3; 66 library names of the supplier contracts found in the files named, 21 of their statements read; 20 groups of cross-roadmap citations resolved.
- Library statements read at the pins and found to say what the routes use: `TauCeti.finite_setOf_naiveHeight_le` (degree at most d, bound d·(2⌊B⌋₊ + 1)^(d+1)), `TauCeti.naiveHeight_le_two_pow_mul_mahlerMeasure`, `TauCeti.log_mahlerMeasure_eq_mul_absLogHeight₁`, `NumberField.absLogHeight₁_eq_div`, `TauCeti.NumberField.Units.unitHeightLowerBound` (log 2 over 1 + Σ_(k ≤ d) k(2·4^k + 1)^k) and its bound for integral elements (relative height), `discr_minpoly_eq_index_sq_mul_discr`, `index_pos`, `primitiveMinpoly_eq_of_irreducible` (positive leading coefficient, hence the ± of 3.2), the root formula, `discr_C_mul`, `discr_comp_X_add_C`, the ℓ¹ row bound for determinants, the derivative bound named for comparison in 3.1, `TauCeti.AsymptoticFermat`, `Polynomial.resultant_deriv` (positive degree, which a polynomial with a root and unit leading coefficient has), `Polynomial.exists_mul_add_mul_eq_C_resultant`, `Polynomial.discr_C`, `Polynomial.discr_of_degree_eq_one`, `Field.primitive_element_iff_algHom_eq_of_eval'`, `IsFractionRing.exists_sq_mul_squarefree`, `Rat.isSquare_intCast_iff`.
- Source: the published bounds of 2.2 are (5·K(9))⁴ and (K(9) + 1)^14 with K(9) = T₃(504); the statement of 3.4 with real J ≥ 1 and the relative height; the count of 4.1 for natural J; the gap constant (d + 1)(Σ B(e, 1) + 1), whose sum parses as in `fermatExponentBound`; 4.3; the step function and the 99⁵-fold iterate; the route of 7.2 with B = G(r), L = 3B + 1 and the two translates; 8.3 through a monic separable g with g ∣ f ∣ g^r; 8.5 with a monotone M and (r + 1)(M(r) + 1); the conditional form of 10.1 with A at index 0 and the constants of 10.3.
- Ownership: searched the roadmaps on main and the open roadmap pull requests, by object, for Büchi sequences, k-full or cube-full numbers, powerful integers, asymptotic Fermat from abc, a discriminant bounded by a Mahler measure and a primitive element with bounded coefficients. No second owner; the parent names this roadmap as its Part II for exactly these subjects. The four definition names shared with the parent's Lean file live in another namespace.
- Policy: the pull request changes only the package folder; `additions.json` is empty and the README states no gap; no pull-request number, process narrative, machine path, hidden character or line number of a source in the README, the Lean file or the manifest.

## Not verifiable

- No Lean was run (the pass is read-only): the comparison of signatures rests on the elaborated types recorded for this head.
- 45 of the 57 cited source files were not opened in this round; the statements they are cited for were recomputed independently, and the first round opened 33 files.
- ExplicitConsequencesOfAbc is still a pull request; its section numbers may change before it merges.
- Of the 43 sibling checkouts, only ExplicitConsequencesOfAbc is a supplier or a neighbour; the others were searched through the index of open heads, not read.

## Source issues

- none

## For the human reviewers

- Licence: beside `IsBuchiSequence`, the step function and the name `fermatExponentBound`, the body of `IsKFull` (`Suggested.lean` lines 118–119) equals a definition of AAC26 further/statements/ExplicitAbcConsequences.lean (line 38); the repository is Apache-2.0 per the manifest.
- Licence: the manifest classes the GitHub repository AndrewVSutherland/alpoge-anon-claude as an author page and records it as unrefereed, machine-written Lean; it is the roadmap's only source.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ce194f8e5f8da036dd2af231f74b24774f7c2d7f", "job": "RT-ExplicitConsequencesOfAbcPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
