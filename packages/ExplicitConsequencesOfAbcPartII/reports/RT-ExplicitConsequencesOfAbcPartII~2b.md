<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37719#issuecomment-7827786274 -->
Red team round 2 pass b (claude) of ce194f8

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (AAC26, the only source cited), none shared beyond what the formulas force, one Summary sentence close to a source docstring (C01); largest share AAC26, 30 of 30 source lines; contents compared with AAC26's folder layout (further/statements, and under project 05 the folders ConsecutiveSquareValues, EffectiveNumberFieldBounds, CrossRatioHeights, IntegerCorollaries, DiophantineCorollaries): independent, since every layer from 3 to 10 draws on two or more of these folders and no layer is one folder.

**Research link:** The headline targets are consequences of abc-type inequalities: bounds for sums of k-full numbers, Büchi's problem on sequences of squares with second difference 2, and asymptotic Fermat with coefficients over number fields, as formalised by Alpöge–Anonymous–Claude (2026, AAC26 further/statements); rests on the README and on the AAC26 statement files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline target is carried by AAC26 (github.com/AndrewVSutherland/alpoge-anon-claude, unrefereed Lean development, commit 91ea0fd, statement files read), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: number theory, mathematics. Lowest rung: Mathlib heights, discriminants, Mahler measures.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and one format note, none blocking. Every earlier remark is repaired at this head and no repair introduced an error. The second pass recomputed every statement, constant, Check and route of the README, compared the 24 elaborated signatures with the README, resolved every cross-roadmap citation and every library name at the pins, and opened the source at 20 of its files. No statement is false, no hypothesis is missing, no prerequisite is unowned.

Source independence: 12 passages compared with 1 source (AAC26, the only source cited), none shared beyond what the formulas force, one Summary sentence close to a source docstring (C01); largest share AAC26, 30 of 30 source lines; contents compared with AAC26's folder layout (further/statements, and under project 05 the folders ConsecutiveSquareValues, EffectiveNumberFieldBounds, CrossRatioHeights, IntegerCorollaries, DiophantineCorollaries): independent, since every layer from 3 to 10 draws on two or more of these folders and no layer is one folder.

Research link: The headline targets are consequences of abc-type inequalities: bounds for sums of k-full numbers, Büchi's problem on sequences of squares with second difference 2, and asymptotic Fermat with coefficients over number fields, as formalised by Alpöge–Anonymous–Claude (2026, AAC26 further/statements); rests on the README and on the AAC26 statement files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline target is carried by AAC26 (github.com/AndrewVSutherland/alpoge-anon-claude, unrefereed Lean development, commit 91ea0fd, statement files read), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: number theory, mathematics. Lowest rung: Mathlib heights, discriminants, Mahler measures.

## Earlier remarks, verified at this head

No earlier pass raised a finding (P1 or P2). The seven small corrections and two format notes of round 1 are all repaired.

- **1a/C01 = 1b/C03 (EllipticCurves has no §8.6 on main): repaired.** The comparison in Scope and ownership (README line 747) now reads "EllipticCurves, Layer 8, the item "Asymptotic Fermat from Szpiro"". On main that item is at `TauCetiRoadmap/EllipticCurves/README.md` line 2267, and it names `TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat`, which exists in `TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.lean`.
- **1a/C02 = 1b/C02 (two identifiers are the source's): repaired, with one omission (C02 below).** The Sources paragraph of the Conventions (line 32) now says "Two of its descriptive names are used, `IsBuchiSequence` (8.6) and `fermatExponentBound` (10.3, with other arguments), and the Lean definitions of a Büchi sequence and of the step function of 5.2 coincide with the source's". Checked: AAC26 further/statements/BuchiSquaringDefinable.lean lines 100–102, BuchiProblem.lean lines 90–92, AsymptoticFermatCoefficients.lean line 58.
- **1a/C03 (conditional statements called the source's published statements): repaired.** 2.2(c) (line 114) ends "which the source states without the hypothesis Q"; 9.2 (line 617) "at which the source states the conclusions of 9.1 without the hypothesis S ((c) for r ≥ 2, the case r = 1 being trivial)"; 10.3 (line 692) and its Lean docstring "which the source asserts without the hypothesis N". Each source `Statement` is unconditional, and MonicPowerValues.lean line 101 has `2 ≤ r`.
- **1a/N01 (one residue class of two): repaired.** The first Check of 10.1 (line 662) reads "n ≡ ±1 (mod 6)". Recomputed: xⁿ + yⁿ = 2cos(nπ/3) = 2, 1, −1, −2, −1, 1 for n ≡ 0, …, 5.
- **1b/C01 (10.2(b) credited to the source): repaired.** The source line of 10.2 (line 683) now attributes (a) to the source and says "Statement (b), with c(1) = 0 and g(1) = 2, and its route are this roadmap's."
- **1b/C04 (9.1(a) follows the source's docstring): repaired.** 9.1(a) (line 598) reads "the values f(0), …, f(M_C(r) − 1) are not all powerful"; (d), (e), the Summary bullet on runs and three docstrings were reworded the same way. The mathematics is unchanged (signatures identical to round 1).
- **1b/N01 (two dependency lines): repaired.** Layer 7 Dependencies (line 476) lists "Layers 1, 3, 5 and 6"; the needs line of 8.5 (line 552) no longer lists 8.4, which its route does not use.

No repair introduced an error: the reworded sentences were re-evaluated on f = X (value 2 at i = 2 is neither powerful nor a square), f = X² (excluded, not separable) and r = 0 with f = 2 in (e).

## C01 — The Summary's sentence on asymptotic Fermat follows the source's docstring clause for clause

A reader who sets the two texts side by side finds the last headline bullet (README line 10, from "for every number field F of degree at most d" to "roots of unity") running through the same clauses in the same order as the module docstring of AAC26 further/statements/AsymptoticFermatCoefficients.lean (lines 13–14): field of degree at most d, nonzero a and b, the bound on n, then "a solution of … in F has xy = 0 or … roots of unity". The quantifier order and the formulas are forced by the mathematics, and the longest run of shared words outside formulas is seven, so this is not a copied passage; but the turn "a solution of the equation in F has xy = 0" is the source's, while 10.1 and 10.3 already state the same theorem in the roadmap's own form. Round 1 corrected the same closeness in 9.1(a), and this sentence was not among those reworded.

The smallest change is to reuse the wording of 10.3 in the Summary: "… for every number field F with [F : ℚ] ≤ d, all a, b ∈ F with ab ≠ 0 and every n ≥ C_F(d)·(1 + h(a) + h(b)): if a·xⁿ + b·yⁿ = 1 with x, y ∈ F, then xy = 0 or x and y are both roots of unity."

## C02 — Four Lean definitions have the source's bodies, and the Conventions name two

The Sources paragraph of the Conventions (line 32) and the note of the manifest say that the Lean definitions of a Büchi sequence and of the step function coincide with the source's. Two more do: `IsKFull` has the body of the source's k-full predicate (AAC26 further/statements/ExplicitAbcConsequences.lean line 38, with the prime named l instead of p), and `IsPowerfulOutside` has the body of the source's "powerful outside D" predicate (AAC26 P5/CSV/CorollariesCondition2.lean lines 46–47, identical binders). Both are the only natural way to write the definition, so nothing is wrong with the Lean; but a reader who takes the sentence as the full list of what coincides is misled, and the humans who read the licence rely on that list.

The smallest change is to extend the sentence: "… and the Lean definitions of a k-full number, of an integer powerful outside D, of a Büchi sequence and of the step function of 5.2 coincide with the source's, as their formulas force", and the same four in the `version_note` of `sources.toml`.

## N01 — In the route of 8.5, "if t is constant, f is a square" leaves out why the constant is a square

In the route of 8.5 (line 550) the step holds because t takes a square value on the root-free block, so the constant t is a square of ℚ; without that clause the sentence reads as false for f = 2X² (t = 2). Add "its value is then a square of ℚ, so".

## Headline theorems and padding

Headlines of the README (Summary, lines 7–10): the bound for Au + Bv = Cw between k-full numbers (2.1) with the case of 3-full numbers two apart (2.2(a)); the discriminant bounded by heights of generators (3.4); the run bound under P(C) (9.1(a)–(e), Büchi sequences included); asymptotic Fermat with coefficients (10.3) and Fermat's last theorem for n ≥ 3R + 1 under Q(1, K) (10.2(b)). All are statable at the pins and all are stated in `Suggested.lean`; the module docstring says so and explains why 10.1 and 9.2 are not headlines. No stand-in, no `True`, no sorry'd data, no `set_option`, no `lemma`, no import of all of Mathlib.

Padding: none. The eleven definitions are each used by a stated theorem (`logRadical` by `DiscrOutsideAbcBound`, `logCountingFunction` by `PolynomialValueBound`, `IsPowerfulOutside` by 9.1(a), and so on); no theorem follows from one library lemma or restates a definition. 2.2(a) and (b) are short consequences of 2.1 but need the exponent computations 767/3000 > 1/4 and 217/3000 > 1/14 and are headlines of the source.

## Declarations of `Suggested.lean` against the README

The 24 elaborated signatures were read and compared with the README statements; none lost a binder (the file has no `variable`). I ran no Lean and changed no file, so nothing was re-elaborated.

| declaration | section, context | README statement | agreement |
| --- | --- | --- | --- |
| `AbcBound` | Conventions; none | Q(ε, K) of the parent §2.2 | same body as the parent's `AbcBound` (parent `Suggested.lean`), read |
| `logRadical` | Conventions; `F` number field | rad_F of the parent §1.3 | same body as the parent's; x = 0, 1 give the finsum value 0, used nowhere |
| `DiscrOutsideAbcBound` | Conventions; universe u | N(d, ε, A): h ≤ (1+ε)·rad_F + A·(1 + D_F) | matches parent §2.3 (discriminant not divided by d) |
| `logCountingFunction` | Conventions; `F` number field | N_f: poles of x or zeros of f(x) | `1 < v(x) ∨ v(f(x)) < 1`, matches parent §3.1 |
| `PolynomialValueBound` | Conventions; universe u | P(C) | matches parent §3.1; H ≥ 1 and d ≥ 1 automatic, as the README says |
| `IsKFull` | 1.1 | n ≥ 1 and p^k ∣ n for p ∣ n | equal |
| `IsPowerfulOutside` | 1.2 | ℓ² ∣ m for ℓ ∣ m, ℓ ∤ D | equal |
| `rpow_max_le_of_isKFull` | 2.1 | X^(1 − (1+ε)σ) ≤ K·abs(ABC)^(2+ε) | equal; u, v, w ≠ 0 follow from `IsKFull` of `natAbs`; 1/p is real division, `1 ≤ p` present |
| `le_five_mul_pow_four_of_isKFull_three` | 2.2(a) | n ≤ (5K)⁴ | equal |
| `le_add_one_pow_fourteen_of_isKFull` | 2.2(b) | n ≤ (K + 1)^14 | equal; `m = n + 1 ∨ n = m + 1` is abs(m − n) = 1 |
| `log_abs_discr_le_of_adjoin_eq_top` | 3.4; `F` number field | D_F ≤ d(d − 1)(2d³ − d² + d + 2)·J | equal; all casts are to ℝ before the subtraction (elaborated form read) |
| `runStep`, `runBound` | 5.2 | step_C, M_C = step_C^[99⁵] | equal; ranges are `range (b + 1)` |
| `IsBuchiSequence` | 8.6 | Büchi sequence of length M for x | equal |
| `not_forall_lt_runBound_isPowerful` | 9.1(a) | monic, separable, degree r ≥ 1 | equal; powerful is `IsPowerfulOutside 1` |
| `exists_sq_eq_add_sq_of_secondDiff_eq_two` | 9.1(b) | x(i)² = (i + c)² for i < M | equal |
| `eq_sq_iff_and_mul_eq_iff_isBuchiSequence` | 9.1(b) | the two equivalences of 8.6 | equal; M ≥ M_C(2) ≥ 256 ≥ 2 holds for every C |
| `eq_X_add_C_pow_of_forall_lt_runBound` | 9.1(c) | f = (X + c)^r | equal |
| `not_forall_lt_runBound_isSquare` | 9.1(d) | separable f ∈ ℚ[X], degree r ≥ 1 | equal |
| `not_forall_lt_runBound_isSquare_add_mul` | 9.1(d) | cubic along a + bi, b ≠ 0 | equal |
| `not_forall_lt_isSquare_of_not_isSquare` | 9.1(e) | degree ≤ r, not a square | equal; f = 0 is a square, so excluded |
| `fermatExponentBound` | 10.3 | C_F(d) with c_disc and g_B | equal; the `+ 1` after the sum of B lies outside the sum, as in g_B |
| `mul_eq_zero_or_isOfFinOrder_of_discrOutsideAbcBound` | 10.3; universe u | asymptotic Fermat with coefficients | equal; `F : Type u` and `hN` at the same universe, and ℚ(a, b, x, y) ⊆ F stays in it |
| `fermatLastTheoremFor_of_abcBound` | 10.2(b) | FLT for n ≥ 3R + 1 | equal |

## The adversarial pass: one row per statement

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 k-full, (b) | 72; 8; 12; 0 | 72 is 2-full, not 3-full, 36 ≤ 72; rad(8)³ = 8; 3 ∥ 12; 0 excluded by n ≥ 1 | true | none |
| 1.1 Check on 0 | 1·0 + 1·1 = 1·1 | X = 1, bound would read 1 ≤ K; Q gives only K ≥ 2^(−ε) | Check true | none |
| 1.2 (a)–(d) | m = 0, ±1; D = 0; 12 outside 3; 6 outside 2; c·m square | every prime divides 0; no prime avoids 0; 4 ∣ 12; 3 ∥ 6; ord_ℓ(m) = ord_ℓ(cm) even | true | none |
| 2.1 | 1 + 8 = 9 at (3, 100, 2); u = v = w = 2^(4N); p = 0; p = q = r = 1 | exponent 217/3000, 9^(217/3000) ≈ 1.172 ≤ K against K ≥ 9/6^1.1 ≈ 1.254; X = 2^(4N+1) unbounded without gcd; 2^(N−2−2ε) ≤ K false; left ≤ 2^(−2−3ε) < 2^(−ε) | true; hypotheses needed | none |
| 2.1 route | g = gcd(Au, Bv) | ord_ℓ g ≤ ord_ℓ of A, B or C; X ≤ K·abs(ABC)^(2+ε)·X^((1+ε)σ) | true | none |
| 2.2(a) | (3, 100, 3) | σ = 203/300, exponent 767/3000, 767·4 = 3068 > 3000, 2^2.1 ≈ 4.287 < 5, 5K ≥ 4.66 | true | none |
| 2.2(b) | (2, 100, 3); n = 9, m = 8; K < 1 | exponent 217/3000, 217·14 = 3038; K < 1 makes the hypothesis impossible (X ≥ 2) | true | none |
| 2.2(c) | n = 9 | K₉ = T₃(198), K′₉ = T₃(504); source constants (5·K(9))⁴, (K(9)+1)^14 with K = T₃(36n + 180) | true | none |
| 3.1 (a), (b) | X² + 1; X² − 2; X^e − 1; e = 1; e = 6, 7 | 4 ≤ 16; 8 ≤ 64; e^e ≤ e^(2e), (b) = 4 at e = 2; 1 = 1; 2 ln 6 = 3.58 > 5 ln 2 = 3.47, 2 ln 7 = 3.89 < 6 ln 2 = 4.16 | true, crossover at 7 as stated | none |
| 3.2 (a), (b) | X² + 1; 2X² + 1; 2X³ − 1; e = 1 | log 4 = log 4; disc −8 = disc ℚ(√−2); −432 = 2²·(−108), D_F = log 108; 0 = 0; exponents (e−1)(e−2) + 2e − 2 = e(e − 1) | true | none |
| 3.3 | ℚ(√2, √3); ℚ(i) with α = i, β = −i; n = 1 | c = 0 fails, c = 1 works; one bad value, bound 2; S = {0} | true | none |
| 3.4 | d = 1, 2, 3; ℚ(i), J = 1; J = 0; S = ∅ | c_gen = 0, 32, 300; c_disc = 7, 180, 1683; c_disc − c_gen = 2d⁶ − 2d⁵ + 5d⁴ + 2d; log 4 ≤ 32; J = 0 fails; d = 1 gives 0 ≤ 0 | true, J ≥ 1 needed | none |
| 4.1 | ℚ, J = 1; ℚ(i), J = 0 | 7 elements, B_TC = 121, B = 4107; 5 elements, 1458 = 1458 | true; matches `TauCeti.finite_setOf_naiveHeight_le` (d·(2⌊B⌋₊ + 1)^(d+1)) | none |
| 4.2 (a) | d = 1 | g_B(1) = 2·4108 = 8216; e·(B(e,1) + 1)/g_B(d) < 1 | true | none |
| 4.2 (b) | d = 1; non-integral x | λ(1) = (log 2)/10 ≈ 0.069 (`unitPowerCountBound 1` = 9); h ≥ (log 2)/d | true | none |
| 4.2 comparison | d = 1; degree 2 | log(1 + 1/(4e)) ≈ 0.088 > 0.069 > 1/8216; log log 2 < 0 | true | none |
| 4.3 | x = 4, s = {2, 3}; x = 2; x = 1/9 | log 6 ≤ 2 log 6; log 2 ≤ 2 log 2; log 6 | true | none |
| 5.1, 5.2 | C = 0; G^[2] against G^[99] | step(0) = 4, step(1) = 27, M_C(2) ≥ 256; G^[99] = G^[97]∘G^[2] > G^[2] | true | none |
| 6.1 | X² + 1 at i = 7 and i = 2, v = (2 − i); 2X − 1 at 2; deg p = 1 | (i − 7)/(2 − i)² = −1 − i, ord 2; ord 1 at i = 2 with p(2) = 5 not powerful outside 4; 1/2 not integral; p(y) = a(y − x) | true | none |
| 6.2 Checks | J ≤ 2; J ≤ 4 | left sides ≤ 0, right sides ≥ 0 | true | none |
| 6.3 | P₃; J = 0 | 1 + 3 + 2 = 6 = 3!; J! ≤ (g + 2)^(g+2) | true | none |
| 6.4 | 2X − 1, x = 1/2, D = 2, J = 2 | N_(P₂)(1/2) = log 2 = log abs(D); (g/2)·log(2g) ≤ g² | true | none |
| 7.1 | r = 1, 2 | J = 12, 30 ≤ 27, 256; coefficient r + 2r² − 2r + r² − r = 3r² − 2r against 3r² + 1; 13 ≤ 27, 32 ≤ 256 | true | none |
| 7.2 | r = 1, B = 27; p = 1 | 24389 ≥ 164; largest index used bL + 3B < (b + 1)L; 2B + 1 ≤ 2B contradiction | true, deg ≥ 1 needed | none |
| 8.1, 8.2 | 6², 23², 32², 39²; x(i) = i + 7 | differences 493, 495, 497; a = 492, disc = 492² − 144 = 241920 ≠ 0; so G(2) ≥ 5 | true | none |
| 8.3 | X²(X + 1), r = 3; r = 1 | e = (2, 1) < 3; f = X + c | true | none |
| 8.4 | f = X; λ = 12; f(i) = 0 | value 2 not a square; c = 3; 0 is a square and c·g₀(i) = 0 | true | none |
| 8.5 | r = 0; X²(X + 2); 2X² | f(0) non-square; e = X, t = X + 2; t = 2 is not a square value, so the block excludes it | true (N01) | none |
| 8.6 | x = 3; (2, 3, 6); M = 1 | u(0) = 9; 25 = 4 + 9 + 12; u(1) outside the range | true | none |
| 9.1 | chain L₀, …, L₅ | (R0)_L₀, (R1)_L₁, (R2)_L₂, (R3)_L₃, (R4)_L_j for j ≥ 4; 8.4 at G = L₄, G′ = L₅ | true | none |
| 9.2 | parent §3.3 | C = C′(d, D_pol(e, H, n)) + C_pol(e, H, n) with C′ = C₅ | matches parent | none |
| 10.1 | ℚ(√−3) sixth roots; (3/5)² + (4/5)² | 2cos(nπ/3) = 1 for n ≡ ±1; nμ ≤ (R/2)(1 + σ); μ ≤ R/(2(Rg + 1)) < 1/g | true | none |
| 10.2(b) | K = 1; K = e | L = 0, R = 10, C_F(1) = 2R + R + 1 = 31; R ≤ 14, n ≥ 43 | true | none |
| 10.3 | d = 1, A = 0 | S₁ = 7, R₁ = 122, g_B(1) = 8216, C_F(1) = 1002475; A₅(e, 0) = T₂(5000·2^e) | true; equals the source's constant | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.1, 2.2 | ExplicitConsequencesOfAbc §2.2(a), (b), (c) | yes, open head | yes | monotonicity, K ≥ 2^(−ε), Q ⇒ Q± with g·rad((a/g)(b/g)(c/g)) |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b) | yes | yes | K_n ≤ K′_n |
| 3.2, 4.1, 7.1, Conventions | DiophantineApproximationAndTranscendence §0.2 | yes, main | yes | log M = deg·h, naive height ≤ 2^d·M |
| 4.1 | DiophantineApproximationAndTranscendence §0.3 | yes, main | yes | count d(2⌊B⌋₊ + 1)^(d+1) |
| 3.4, 4.2, 4.3, 6.4, 10.1 | ExplicitConsequencesOfAbc §1.1, §1.2, §1.3 | yes | yes | h_fin, height inequalities, norm sums, rad_F |
| 4.2, 10.3, Scope | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes, main | yes | comparison only; §6.60 is for degree ≥ 2 and says its bound is below 1 at degree 2 |
| 4.2, Scope | HeightsAndUnits §1.3 | yes, completed on main | yes | comparison only |
| 6.2, 6.3, 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C), N_f with poles counted |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | C₅, S, D_pol, C_pol, the reduction |
| 10.1, 10.2, 10.3 | ExplicitConsequencesOfAbc §2.1, §2.2(a), §2.3, §2.3(e) | yes | yes | N with the discriminant outside the bracket; S(1) ⇔ N(1) ⇔ Q(ε, e^C); A₅ |
| 8.6, Scope | LogicAndDefinabilityInNumberTheory §4.15–§4.16 | yes, main | yes | comparison only |
| Scope | HabiroCohomologyFoundations §5.26 | yes, main | yes | "powerful" for m ≥ 1 with v_p(m) ≥ 2 |
| Scope | EllipticCurves, Layer 8, item "Asymptotic Fermat from Szpiro" | yes, main | yes | comparison only |

Dependency check: `depcheck: 41 roadmaps, 134 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

## Verified sound

- Declarations read: 24 of 24, each against its elaborated signature and its README statement.
- Targets read: all 30 sections of Layers 1–10, with their routes, Checks, examples and needs lines; every constant and every numerical Check recomputed (table above).
- Earlier remarks verified: 9 of 9 repaired.
- Library names: 69 Mathlib and Tau Ceti names resolved at the pins; 14 opened and compared with the use made of them, among them `TauCeti.finite_setOf_naiveHeight_le`, `TauCeti.NumberField.Units.unitHeightLowerBound_le_logHeight₁_of_isIntegral` (relative height, integral, nonzero, not of finite order), `TauCeti.NumberField.IntegralPrimitiveElement.discr_minpoly_eq_index_sq_mul_discr`, `Matrix.norm_det_le_prod_sum_norm_of_nonempty` (the ℓ¹ row form the route of 3.1 uses), `Polynomial.discr_ne_zero_iff` (nonzero polynomial over a field), `TauCeti.AsymptoticFermat`, `Field.primitive_element_iff_algHom_eq_of_eval'`, `IsFractionRing.exists_sq_mul_squarefree`.
- Sibling citations checked: 13 rows above, all found with the content used.
- Source locators verified: 20 files of AAC26 opened, among them all eleven statement files; the definitions (R0)–(R4), lifts, the statement of 3.4 with c_disc, of 4.3, and the constants B, c_disc, A₅ and C_F agree with the source.
- Checks tested: 79 (every Check bullet of the README), none false, none vacuous.
- Ownership: no roadmap on main or open states k-full numbers, Büchi sequences, a discriminant bound by the Mahler measure in the forms of 3.1, a primitive element with bounded natural coefficients, or the discriminant bound by heights of generators; Tau Ceti has only the derivative form of the discriminant bound, which 3.1 names. No fully qualified name of `Suggested.lean` occurs in another roadmap's file (the parent uses another namespace).
- Supplier additions: none (`additions.json` is empty), and none is needed: no gap, no "must provide".
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or algorithm in the README or the Lean file; every target has a locator.

## Not verifiable

- The one-field statement of the parent's §3.3, on which 9.2 rests: it is the source's theorem, outlined in the parent, and is not this roadmap's target. Its proof was not checked here.
- Whether P(C), N(e, 1, A) or Q(ε, K) holds for any constants: they are hypotheses, and the roadmap never asserts them.
- The proofs inside the 60 or so project files of AAC26: the statements and definitions were compared at the cited files, the Lean proofs were not replayed.
- Elaboration: no Lean was run in this pass; the signatures are those recorded for this head.

## Source issues

- none

## For the human reviewers

- Licence: `IsKFull`, `IsPowerfulOutside`, `IsBuchiSequence`, `runStep` and the statements of 9.1(a)–(e), 3.4 and 10.3 in `Suggested.lean` agree in body or shape with github.com/AndrewVSutherland/alpoge-anon-claude (Apache-2.0), further/statements and P5/CSV/CorollariesCondition2.lean.
- Licence: AAC26 is an unrefereed, machine-written Lean repository; the manifest classes its raw GitHub URL as `author-page` and records the Apache-2.0 NOTICE (`sources.toml`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ce194f8e5f8da036dd2af231f74b24774f7c2d7f", "job": "RT-ExplicitConsequencesOfAbcPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
