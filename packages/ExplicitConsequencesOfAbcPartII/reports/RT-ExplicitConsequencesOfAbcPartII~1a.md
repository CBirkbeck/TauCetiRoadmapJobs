<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37719#issuecomment-7825544955 -->
Red team round 1 pass a (claude) of 926d730

Verdict: accepted

**Source independence:** 14 passages compared with 1 source (the docstrings and statements of the 12 statement files of AAC26 against README 2.2, 8.1–8.6, 9.1, 10.2, 10.3 and the docstrings of `Suggested.lean`), none shared beyond one-sentence theorem statements (longest common run about 10 words, "that is separable over ℚ does not take powerful values", AAC26 further/statements/PowerfulValues.lean line 11); two Lean bodies agree with the source (C02); largest share AAC26, 30 of 30 source lines (it is the only source); contents compared with AAC26's folder structure: independent (ConsecutiveSquareValues feeds Layers 3 and 5–8, DiophantineCorollaries feeds Layers 4, 8 and 10, CrossRatioHeights only 3.3–3.4, IntegerCorollaries only Layer 2; no layer is one folder and the layer order is forced by the `*Needs:*` lines 5.1 → 6.3 → 6.4 → 7.1 → 7.2 → 8.x → 9.1 and 3.4, 4.2, 4.3 → 10.1).

**Research link:** The headline targets are the statements of AAC26 (Alpöge, readable edition Sutherland, 2026): sums of k-full numbers under abc, Büchi's problem with an explicit length, square and power values at consecutive integers, asymptotic Fermat with coefficients over number fields of bounded degree. They consume the abc-type predicates of ExplicitConsequencesOfAbc. Rests on the AAC26 statement files, which I read, and the README summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for AAC26, the unrefereed Alpöge–Anonymous–Claude repository (commit 91ea0fd), whose statement files I read and which carry every headline; field: number theory; no AAC26 author is the pull request's author; the lowest rung rests directly on Mathlib.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Three small corrections and one format note, none blocking. Every statement, route, Check and worked example of the README was recomputed (tables below); all 24 declarations of `Suggested.lean` were compared, in their elaborated form, with the README; every library declaration the README names was opened at the pins; every cited section of another roadmap was opened; all 56 source files the README cites were fetched at the cited commit and 22 of them read against the claims made about them.

Source independence: 14 passages compared with 1 source (the docstrings and statements of the 12 statement files of AAC26 against README 2.2, 8.1–8.6, 9.1, 10.2, 10.3 and the docstrings of `Suggested.lean`), none shared beyond one-sentence theorem statements (longest common run about 10 words, "that is separable over ℚ does not take powerful values", AAC26 further/statements/PowerfulValues.lean line 11); two Lean bodies agree with the source (C02); largest share AAC26, 30 of 30 source lines (it is the only source); contents compared with AAC26's folder structure: independent (ConsecutiveSquareValues feeds Layers 3 and 5–8, DiophantineCorollaries feeds Layers 4, 8 and 10, CrossRatioHeights only 3.3–3.4, IntegerCorollaries only Layer 2; no layer is one folder and the layer order is forced by the `*Needs:*` lines 5.1 → 6.3 → 6.4 → 7.1 → 7.2 → 8.x → 9.1 and 3.4, 4.2, 4.3 → 10.1).

Research link: The headline targets are the statements of AAC26 (Alpöge, readable edition Sutherland, 2026): sums of k-full numbers under abc, Büchi's problem with an explicit length, square and power values at consecutive integers, asymptotic Fermat with coefficients over number fields of bounded degree. They consume the abc-type predicates of ExplicitConsequencesOfAbc. Rests on the AAC26 statement files, which I read, and the README summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for AAC26, the unrefereed Alpöge–Anonymous–Claude repository (commit 91ea0fd), whose statement files I read and which carry every headline; field: number theory; no AAC26 author is the pull request's author; the lowest rung rests directly on Mathlib.

Dependency check (the command of the brief, run on the package README): `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

`#check` of the declarations: I ran no Lean (this pass is read-only). I compared the elaborated type of each of the 24 declarations, as the worker elaborated them at this head, with its README statement; nothing differs and no declaration lost a binder (the file has no `variable` line, every binder is in the signature).

## C01 — The comparison with EllipticCurves cites a §8.6 that EllipticCurves does not have on main

A reader who opens `TauCetiRoadmap/EllipticCurves/README.md` to compare 10.2(b) with the derivation from Szpiro finds no section 8.6: on main the item is the unnumbered bullet "Asymptotic Fermat from Szpiro" under the heading "Layer 8: selected ℚ-specific database adapters" (README line 2267), and the numbering §8.6 exists only at the head of an open revision of EllipticCurves. The citation is in "Scope and ownership", under "For comparison only" (line 747); no `*Needs:*` line uses it, so nothing depends on it, but as written it makes that open revision a dependency of this roadmap. Cite it as it is on main: "EllipticCurves, Layer 8, the item 'Asymptotic Fermat from Szpiro' (Tau Ceti `TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat`)". The Tau Ceti declaration exists at the pin in `TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.lean`.

## C02 — Two definitions and one name of `Suggested.lean` are the source's, although the README and the manifest say that none is

The Conventions say that "none of the source's machine-made identifiers is used" (README line 32), and the `version_note` of `sources.toml` says that "no identifier or line of it is reused". Three places contradict the second sentence, and a reader checking provenance would be misled:

- `IsBuchiSequence` (`Suggested.lean` lines 187–189) has the name, the binder names `M x u` and the three-line body of the source's definition (AAC26 further/statements/BuchiSquaringDefinable.lean lines 100–102);
- the body of `runStep` (lines 174–176) is, token for token and with the same line break and bound names `e H d n`, the body of the source's step function (AAC26 further/statements/BuchiProblem.lean lines 90–92);
- `fermatExponentBound` is the source's name for its exponent bound (AAC26 further/statements/AsymptoticFermatCoefficients.lean line 58), with a different signature.

The formulas are forced by the mathematics and the source is Apache-2.0, so nothing need change in the Lean; the smallest repair is to make the two sentences true, for example "the source's names `IsBuchiSequence` and `fermatExponentBound` are kept; the definitions of Büchi sequences and of the step function coincide with the source's, as the formulas force" (or rename the two declarations and keep the sentences, with "line" dropped from the manifest's note). The licence question is listed for the human reviewers below.

## C03 — "This is the source's published statement" is said of conditional statements, while the source states the conclusions without hypothesis

In 10.3 (line 692: "With A(e) = A₅(e, 0) … this is the source's published statement"), in 2.2(c) (line 114, "the published bounds") and in 9.2 (line 617, "its published run bound") the README's statement has an abc-type predicate as hypothesis. The source's statement files assert the conclusions outright, with those constants: `Statement` is the bare bound in AAC26 further/statements/AsymptoticFermatCoefficients.lean lines 63–65, BuchiProblem.lean line 105 and ExplicitAbcConsequences.lean (the conjunction with (5·K′₉)⁴ and (K′₉ + 1)^14, lines 102–116), each with "Proved in the source as …" in its docstring. A reader comparing the two would take the source to state an implication. One clause repairs it, for example in 10.3: "its conclusion, with this C_F(d), is the source's published statement, which the source asserts without the hypothesis N"; and likewise once in 2.2(c) and 9.2, or once in the Conventions under "Sources".

## N01 — The check on sixth roots of unity names one residue class of two

In the first Check of 10.1 (line 662), xⁿ + yⁿ = 2·cos(nπ/3) = 1 holds for n ≡ 1 and for n ≡ 5 (mod 6); "for every n ≡ ±1 (mod 6)" would say all of it. The sentence as written is true.

## Headline theorems and padding

Headlines named by the README summary: the bound for a linear relation between k-full numbers (2.1) and its case for 3-full numbers two apart (2.2(a)); the discriminant bounded by heights of generators (3.4); the five conclusions at the run bound (9.1(a)–(e), Büchi sequences included); asymptotic Fermat with coefficients (10.3) and Fermat's last theorem for n ≥ 3R + 1 (10.2(b)). All are statable at the pins and all are stated; the module docstring names 10.1 and 9.2 as not headlines and says why. 9.2 would need the parent's C₅, D_pol and C_pol (some twenty definitions) for one substitution, so leaving it to the README is right.

Padding: none found. The one-tactic probe on each theorem: 2.2(a), (b) need 2.1 and a real-exponent computation; the two halves of 9.1(b) and of 9.1(d) each need the chain of Layers 5–8; none restates a definition, mirrors a Check or computes a value. The 11 definitions are the parent's notions (5), the roadmap's own (k-full, powerful outside D, step, run bound, Büchi sequence) and the constant of 10.3; each is used by a stated theorem, each has a real body, none is `sorry`.

## Declarations of `Suggested.lean` against the README

Context for all: `namespace TauCetiRoadmap.ExplicitConsequencesOfAbcPartII`, `universe u`, no `variable`, no instance in scope beyond those in each signature.

| declaration | README | compared, with the value computed | result |
| --- | --- | --- | --- |
| `AbcBound` | Q of the parent §2.2 | body identical to `packages/ExplicitConsequencesOfAbc/Suggested.lean` line 71; at 1 + 1 = 2 gives K ≥ 2^(−ε) | agrees |
| `logRadical` | rad_F, parent §1.3 | body identical to the parent's line 61; x = 1/9 over ℚ: primes 2, 3, value log 6 | agrees |
| `DiscrOutsideAbcBound` | N, parent §2.3 | (1+ε)·rad_F + A·(1 + D_F), discriminant not divided by d | agrees |
| `logCountingFunction` | N_f, parent §3.1 | poles of x (valuation > 1) or zeros of f(x) (valuation < 1); f = X(X−1), x = 1/9: log 6 | agrees |
| `PolynomialValueBound` | P(C), parent §3.1 | H, n natural, coefficients ≤ H, f(x) ≠ 0, d = finrank; deg f ≤ 1 makes the left side ≤ 0 | agrees |
| `IsKFull` | 1.1 | n = 0 excluded by `0 < n`; 72 is 2-full, not 3-full | agrees |
| `IsPowerfulOutside` | 1.2 | D = 1 gives powerful; m = 0 passes; 12 outside 3 passes, 6 outside 2 fails | agrees |
| `rpow_max_le_of_isKFull` | 2.1 | casts: max in ℤ then ℝ; 1/p in ℝ; at 8 + 1 = 9, (3, 100, 2): 9^(217/3000) = 1.172 ≤ K, and Q(1/10, K) forces K ≥ 1.254 | agrees, true |
| `le_five_mul_pow_four_of_isKFull_three` | 2.2(a) | exponent 767/3000 > 1/4, 2^2.1 = 4.287 < 5, 3000/767 = 3.91 ≤ 4 | agrees |
| `le_add_one_pow_fourteen_of_isKFull` | 2.2(b) | exponent 217/3000 > 1/14 (3000/217 = 13.82); n = 9, m = 8 | agrees |
| `log_abs_discr_le_of_adjoin_eq_top` | 3.4 | subtractions are in ℝ (casts at the leaves); d = 1: 0; d = 2: 32·J; ℚ(i), J = 1: log 4 ≤ 32 | agrees |
| `runStep` | 5.2 | C = 0: 4 at b = 0, 27 at b = 1; ranges are 0..b | agrees |
| `runBound` | 5.2 | 99⁵ iterates; value at 2 is ≥ 256 | agrees |
| `IsBuchiSequence` | 8.6 | u(i) = (x+i)²: u(1) − u(0) = 2x + 1, second differences 2 | agrees |
| `not_forall_lt_runBound_isPowerful` | 9.1(a) | `IsPowerfulOutside 1`; f = X² excluded by separability | agrees |
| `exists_sq_eq_add_sq_of_secondDiff_eq_two` | 9.1(b) | 36, 529, 1024, 1521 is a length-4 run with no c, so the length must exceed 4; M_C(2) ≥ 256 | agrees |
| `eq_sq_iff_and_mul_eq_iff_isBuchiSequence` | 9.1(b), 8.6 | M ≥ 256 ≥ 2 so u(1) is constrained; (2, 3, 6): 25 − 4 − 9 = 12 | agrees |
| `eq_X_add_C_pow_of_forall_lt_runBound` | 9.1(c) | r = 1: f = X + c trivially; f = X²(X+1) has exponents (2, 1) < 3 | agrees |
| `not_forall_lt_runBound_isSquare` | 9.1(d) | f = X: value 2 at i = 2 is not a square | agrees |
| `not_forall_lt_runBound_isSquare_add_mul` | 9.1(d) | b ≠ 0 present; b = 0 would allow constant square values | agrees |
| `not_forall_lt_isSquare_of_not_isSquare` | 9.1(e) | r = 0: one block of M_C(0) + 1 ≥ 1 values; f = 0 is a square and excluded | agrees |
| `fermatExponentBound` | 10.3 | the sum for g_B parses as (Σ …) + 1; d = 1, A = 0: S = 7, R = 122, g = 8216, value 1002475 | agrees |
| `mul_eq_zero_or_isOfFinOrder_of_discrOutsideAbcBound` | 10.3 | hypothesis and field in the same universe; x, y sixth roots of unity in ℚ(√−3) satisfy the conclusion | agrees |
| `fermatLastTheoremFor_of_abcBound` | 10.2(b) | K = 1: L = 0, R = 10, n ≥ 31; C_F(1) = 2R + R + 1 | agrees |

## The adversarial pass: one row per statement

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b) | n = 1, 8, 72, 12, 0; k = 0, 1 | rad(72)² = 36 ≤ 72; rad(8)³ = 8 = 8; 3¹ ∥ 12; 0 fails `0 < n` | true | none |
| 1.1 Check on 0 | 1·0 + 1·1 = 1·1 in 2.1 | X = 1, left side 1, right side K; Q(1, K) only forces K ≥ 1/2 | Check sound | none |
| 1.2(a)–(d) | m = 0, ±1, 12, 6, 18; D = 0, 1, 2, 3 | 12 outside 3: only 2, and 4 ∣ 12; 6 outside 2: 3 ∥ 6; c·m square, ℓ ∤ c: ord_ℓ m even | true | none |
| 2.1 | (8, 1, 9), (3, 100, 2); no gcd: 2^(4N) thrice; p = 0; p = q = r = 1 | exponent 217/3000; X = 2^(4N+1) against abs(ABC) = 2; 2^(N−2−2ε) ≤ K false; 2^(−2−3ε) < 2^(−ε) ≤ K | true; three hypotheses shown necessary | none |
| 2.1 route | g = gcd(Au, Bv) | ord_ℓ g ≤ ord_ℓ of A, B or C; X ≤ K·abs(ABC)^(2+ε)·X^((1+ε)s) | sound | none |
| 2.2(a)–(c) | exponents; K₉, K′₉ | 1 − 1.1·203/300 = 767/3000; 1 − 1.1·253/300 = 217/3000; T₃(198), T₃(504) | true | none |
| 3.1(a), (b) | X² + 1, X² − 2, X^e − 1, e = 1, crossover | 4 ≤ 16 and 4 ≤ 4; 8 ≤ 64; e^e ≤ e^(2e); 2·ln e against (e − 1)·ln 2: 3.584 > 3.466 at e = 6, 3.892 < 4.159 at e = 7 | true, crossover at 7 correct | none |
| 3.2(a), (b) | X² + 1, 2X² + 1, 2X³ − 1, e = 1 | −4; −8 = disc ℚ(√−2); −108, X³ − 4 has −432 = 2²·(−108); coefficient (e−1)(e−2)e + (2e−2)e = e²(e−1) | true | none |
| 3.3 | ℚ(√2, √3); ℚ(i) with β = −i; n = 1 | c = 0 bad, c = 1 good; one bad value of two; S = {0} | true; bound n(n−1)/2 attained at n = 2 | none |
| 3.4 | d = 1, 2, 3; J = 0 at Σ = {i} | c_gen = 0, 32, 300; c_disc = 7, 180, 1683; c_disc − c_gen = 2d⁶ − 2d⁵ + 5d⁴ + 2d; four terms sum to d(d−1)(2d³ − d² + d + 2) | true; J ≥ 1 needed | none |
| 4.1 | ℚ, J = 1; ℚ(i), J = 0 | 7 elements against 121 and 4107; 5 against 1458 = 1458 | true; matches `TauCeti.finite_setOf_naiveHeight_le` with B = 2^d·e^J | none |
| 4.2(a) | pigeonhole | e·(B(e,1)+1)/g_B(d) ≤ e/(d+1) < 1; g_B(1) = 2·4108 = 8216 | true | none |
| 4.2(b) | d = 1; non-integral x | λ(1) = log 2/10 = 0.0693, equal to `unitHeightLowerBound 1`; (log 2)/d ≥ λ(d)/d | true | none |
| 4.2 comparison | d = 1, 2 | log(1 + 1/(4e)) = 0.088 > 0.0693 > 1/8216; log log 2 < 0 makes §6.60 trivial at d = 2 | true | none |
| 4.3 | x = 4, s = {2, 3}; x = 2, s = {2}; x = 1/9 | log 6 ≤ 2·log 6; log 2 ≤ 2·log 2; log 6 | true | none |
| 5.1, 5.2 | G = (b+2)^(b+2); identity; G^[2] against G^[99] | 4, 27; identity fails at b = 0; G^[99] > G^[2] strictly | true | none |
| 6.1(a), (b) | X² + 1 at 7 and at 2, v = (2 − i); 2X − 1 | i − 7 = −(1 + i)(2 − i)², ord 2; i − 2 = −(2 − i), ord 1 and 5 is not powerful outside 4; 1/2 not integral at 2 | true | none |
| 6.2 | J ≤ 2, J ≤ 4 | left sides ≤ 0, right sides ≥ 0 since log abs(D) ≥ 0 | Checks sound | none |
| 6.3(a), (b) | P₃; J = 0 | coefficients 1, 3, 2 sum to 3!; J! ≤ (g+2)^(g+2); J − 2 ≤ J − 1 − 1/(g″+1) | true | none |
| 6.4 | 2X − 1, J = 2 | N = log 2 = log abs(D); (g/2)·log(2g) ≤ g² ≤ G(g); 2G(g) ≤ G(G(g)) | true | none |
| 7.1 | r = 1, 2 | J = 12 ≤ 27, 30 ≤ 256; coefficient r + (2r−2)r + r(r−1) = 3r² − 2r against 3r² + 1; 13 ≤ 27, 32 ≤ 256; r + 3r³ + 2r² ≤ (r+2)^(r+2): 6 ≤ 27, 34 ≤ 256 | true | none |
| 7.2 | r = 1, B = 27 | 29³ = 24389 ≥ 164; j + i < 3B + 1; two discs of radius B at distance 2B + 1 | true | none |
| 8.1–8.3 | X², X² + 2; 6², 23², 32², 39²; X²(X+1) | differences 493, 495, 497; a = 492, b = 36, 492² ≠ 144; exponents (2, 1) | true | none |
| 8.4, 8.5 | f = X; λ = 12; r = 0; X²(X+2) | 0, 1 squares, 2 not; c = 3; prime ℓ ∣ c with ℓ > r gives r + 1 roots mod ℓ; e = X, t = X + 2 | true | none |
| 8.6 | x = 3; (2, 3, 6); M = 1 | 9; 25 = 4 + 9 + 12; u(1) unconstrained | true | none |
| 9.1 | chain | L₀ → L₁ → L₂ → L₃ → L_j, j ≥ 4, each a lift by 5.2(b); 8.4 at (L₄, L₅) | true | none |
| 9.2 | constant | C₅(d, D_pol(e,H,n)) + C_pol(e,H,n), equal to the source's (BuchiProblem.lean lines 27, 84–88, 98) and to the parent's §3.3 with C′ = C₅ | true | none |
| 10.1 | route constants | n·μ ≤ 5σ + log 2 + S + S²d(1+σ) ≤ (R/2)(1+σ); μ ≤ R/(2(Rg + 1)) < 1/g | true | none |
| 10.2(a), (b) | K = 1; K ≤ e | R = 10, n ≥ 31; R ≤ 14, n ≥ 43; g(1) = 2 since log 2 ≥ 1/2 | true | none |
| 10.3 | d = 1, A = 0 | 122·8216 + 123 = 1002475; A₅(e, 0) = T₂(5000·2^e) | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes | yes | Q ⇒ Q± for all real ε, K, with the gcd factor |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes | K_n ≤ K′_n; monotonicity; K ≥ 2^(−ε) |
| 3.2 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | log M = deg·h |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes | h of products, sums and integers |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes | naive height ≤ 2^d·M; the count d(2⌊B⌋+1)^(d+1) |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes | h = h_fin + h_∞ |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes | §1.2(b) and rad_F |
| 6.2, 6.3 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C) and N_f |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes | §1.2(a) for the primes above D, §1.2(b) for the zeros |
| 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | Mahler measure of a root |
| 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | the reduction with C′ = C₅ |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes | N(d, ε, A) |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes | S(1) ⇔ N(1) ⇔ Q(ε, e^C) |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes | yes | A₅ |
| 4.2, 10.3, Scope (comparison) | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes | yes | house ≤ M; house > 1 + 1/(4ed²); the Mahler-measure bound for d ≥ 2 |
| 4.2, Scope (comparison) | HeightsAndUnits §1.3 | yes (`Completed/HeightsAndUnits`) | yes | the ineffective gap |
| 8.6, Scope (comparison) | LogicAndDefinabilityInNumberTheory §4.15–§4.16 | yes | yes | |
| Scope (comparison) | EllipticCurves §8.6 | no such number on main | the content is there, unnumbered | C01 |
| Scope (vocabulary) | HabiroCohomologyFoundations §5.26 | yes | yes | "powerful" = 2-full, line 1959 |

ExplicitConsequencesOfAbc is not on the content repository's main branch and has no open pull request; it is the package `packages/ExplicitConsequencesOfAbc` on the board's main branch, earlier in the merge order, and I read it there. The four names it shares with this package's Lean file (`AbcBound`, `logRadical` among them) live in different namespaces, so no fully qualified name is declared twice.

Ownership against open work: searched the roadmaps on main, the board's packages and the open roadmap pull requests for Büchi sequences, k-full or cube-full numbers, a discriminant bound by the Mahler measure, a primitive element with bounded coefficients, and for the eight definition names of `Suggested.lean`. No second owner and no name collision. Tau Ceti has one discriminant bound through the Mahler measure (`Polynomial.norm_discr_le_two_pow_mul_mahlerMeasure_pow_mul_norm_eval_derivative_sq`), which the README names and which is a different inequality.

## Verified sound

- Declarations read: 24 of 24 (table above); README targets read: 30 sections (1.1–10.3), with every Check (79 bullets) and every Examples paragraph recomputed.
- Library declarations: the README names 69 (in `*Needs:*`, routes and the supplier contracts). All were searched at the pins and found under the stated names (`Int.natAbs` and `Nat.iterate` are core Lean); 45 were opened and their statements read against the use the route makes of them, in particular `TauCeti.finite_setOf_naiveHeight_le` (the count of 4.1), `TauCeti.NumberField.Units.unitHeightLowerBound` (λ(d) of 4.2(b), sum from k = 0 to d), `Polynomial.discr_C` and `Polynomial.discr_of_degree_eq_one` (the convention that constants and linear polynomials have discriminant 1), `Polynomial.resultant_deriv` (needs positive degree, which 6.1 has), `TauCeti.NumberField.IntegralPrimitiveElement.discr_minpoly_eq_index_sq_mul_discr`, `TauCeti.AsymptoticFermat`.
- Source locators: 56 files cited (11 statement files, 1 bridge file, 44 project files); all 56 exist at commit 91ea0fd. Read against the README's claims: the 12 statement and bridge files in full, and 10 project files (the statement of 2.1 with gcd, nonzero and p, q, r ≥ 1; the triples with 100 last; c_disc; the statement of 3.4 with J ≥ 1 and the relative height; the count of 4.1 with natural J; 4.3; run-admissible functions and lifts with 99; (R2), (R3), (R4) and the four lift implications; J = 6r³(r+1) + 6 in the source's 7.1; g(g+1) in the source's 6.4). All agree with what the README says of them. The source states 8.3 for r ≥ 2; the README's r ≥ 1 adds only the trivial case.
- The constant c_gen of 3.4 is the roadmap's own (the source has c_disc); I rederived it from 3.1(a), 3.2(b) and 3.3: h(θ) ≤ 2d·log d + J + d·log 2, D_F ≤ d²(d−1)·h(θ) + 2d·log d, and the four terms.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, gap token or "must provide" in the README or the Lean file; `additions.json` is empty and the pull request changes only this package's folder; every section has a source line.
- Sibling citations checked: 20 rows above.

## Not verifiable

- The proofs inside the 34 project files of AAC26 that I fetched but did not read line by line: their existence at the cited paths is verified, their content only where listed above.
- The source's claim that its statements are proved: outside this pass; the roadmap does not rely on it (every statement here is conditional on a predicate or proved in the README's route).
- Elaboration of `Suggested.lean`: not run by me; the elaborated signatures I compared are the worker's.
- The one-field statement of ExplicitConsequencesOfAbc §3.3, on which 9.2 rests: it belongs to the parent package and was not re-derived here.

## Source issues

- none

## For the human reviewers

- Licence: `IsBuchiSequence` (name, binders, body) and the body of `runStep` in `packages/ExplicitConsequencesOfAbcPartII/Suggested.lean` agree with further/statements/BuchiSquaringDefinable.lean and BuchiProblem.lean of github.com/AndrewVSutherland/alpoge-anon-claude; the manifest records Apache-2.0.
- Not carried by the source: the Lean headline 3.4 has the constant d(d−1)(2d³−d²+d+2), the roadmap's own; AAC26 states the weaker 2d²(d⁴+d²+d)+d². The derivation is README 3.1–3.4; I recomputed it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "926d73090975b32e1752a53b130665ede46e944a", "job": "RT-ExplicitConsequencesOfAbcPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
