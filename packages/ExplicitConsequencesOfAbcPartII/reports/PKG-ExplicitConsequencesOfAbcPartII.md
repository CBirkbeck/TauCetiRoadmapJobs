# PKG-ExplicitConsequencesOfAbcPartII

Package of the accepted design of ExplicitConsequencesOfAbcPartII. Deliverables:

- `packages/ExplicitConsequencesOfAbcPartII/README.md`: 10 layers and 30 targets, all of the design's targets, Checks and worked examples, plus four new Checks;
- `packages/ExplicitConsequencesOfAbcPartII/Suggested.lean`: 13 theorems and 11 definitions;
- `packages/ExplicitConsequencesOfAbcPartII/metadata.toml`: `topic = "math.NT"`, the form of the roadmap folders on main;
- `packages/ExplicitConsequencesOfAbcPartII/sources.toml`: the one key AAC26, two wording fixes;
- `packages/ExplicitConsequencesOfAbcPartII/additions.json`: `{"additions": []}`.

`design/plan.json` is unchanged; `git status` does not list it.

## Headline theorems

These are listed before the Lean file was written. They are the results a reader would name the roadmap by.

| headline | README | status | Lean name |
|---|---|---|---|
| Linear relation Au + Bv = Cw between p-, q-, r-full numbers under Q(ε, K), ε > 0 | 2.1 | stated | `rpow_max_le_of_isKFull` |
| 3-full n, n + 2 under Q(1/10, K): n ≤ (5K)⁴ | 2.2(a) | stated | `le_five_mul_pow_four_of_isKFull_three` |
| Powerful n next to 3-full m under Q(1/10, K): n ≤ (K + 1)^14 | 2.2(b) | stated | `le_add_one_pow_fourteen_of_isKFull` |
| Discriminant bound from generators of relative height ≤ J ≥ 1: D_F ≤ d(d − 1)(2d³ − d² + d + 2)·J | 3.4 | stated | `log_abs_discr_le_of_adjoin_eq_top` |
| Under P(C): no run of powerful values of a monic separable integer polynomial of length M_C(r) | 9.1(a) | stated | `not_forall_lt_runBound_isPowerful` |
| Under P(C): squares with second differences 2, of length ≥ M_C(2), are (i + c)² | 9.1(b) | stated | `exists_sq_eq_add_sq_of_secondDiff_eq_two` |
| Under P(C): Büchi sequences of length ≥ M_C(2) define squaring and multiplication | 9.1(b), 8.6 | stated | `eq_sq_iff_and_mul_eq_iff_isBuchiSequence` |
| Under P(C): a monic f with r-th power values at all i < M_C(r) is (X + c)^r | 9.1(c) | stated | `eq_X_add_C_pow_of_forall_lt_runBound` |
| Under P(C): separable f ∈ ℚ[X] of degree r ≥ 1 has no run of square values of length M_C(r) | 9.1(d) | stated | `not_forall_lt_runBound_isSquare` |
| Under P(C): separable cubic along a + bi, b ≠ 0, has no run of square values of length M_C(3) | 9.1(d) | stated | `not_forall_lt_runBound_isSquare_add_mul` |
| Under P(C): a non-square of degree ≤ r has no run of square values of length (r + 1)(M_C(r) + 1) | 9.1(e) | stated | `not_forall_lt_isSquare_of_not_isSquare` |
| Asymptotic Fermat with coefficients over fields of degree ≤ d under N(e, 1, A(e)), 1 ≤ e ≤ d, with explicit C_F(d) | 10.3 | stated | `mul_eq_zero_or_isOfFinOrder_of_discrOutsideAbcBound` (bound `fermatExponentBound`) |
| Fermat's last theorem for n ≥ 3R + 1 under Q(1, K) | 10.2(b) | stated | `fermatLastTheoremFor_of_abcBound` |

Every headline is statable at the pins and is stated, so none lacks a carrier.

Two statements are not headlines, and the module docstring says why:

- 10.1, the general form whose discriminant bound and height gap are hypotheses. 10.3 is 10.1 with those hypotheses discharged by 3.4 and 4.2.
- 9.2, which is 9.1 at the constant that ExplicitConsequencesOfAbc §3.3 produces from S.

The definitions in the file are only those the headlines need:

- `IsKFull` (1.1), `IsPowerfulOutside` (1.2), `runStep` and `runBound` (5.2), `IsBuchiSequence` (8.6) and `fermatExponentBound` (10.3);
- the parent's notions in Lean, explained below: `AbcBound`, `logRadical`, `DiscrOutsideAbcBound`, `logCountingFunction` and `PolynomialValueBound`.

## Corrections to the design

1. **10.3 generalised.** The design stated 10.3 only at the published A(e) = T₂(5000·2^e). The package states it for arbitrary A(0), …, A(d) ≥ 0, with N(e, 1, A(e)) assumed for 1 ≤ e ≤ d. The published statement becomes one instance. The 10.1 route uses only A(e) ≥ 0 and N in the degrees that occur, so the published form was narrower than its proof. The Summary, 10.3, the Lean theorem and `fermatExponentBound` all have this generality. A new Check computes C_F(1) = 122·8216 + 123 = 1002475 at A = 0, against 31 in 10.2(b).
2. **k-full defined on natural numbers, with n ≥ 1 in the definition.** The design wrote "a positive integer n is k-full", and 2.2(a) and (b) repeated n ≥ 1. The definition now asks n ≥ 1, so 0 is not k-full, and the repeated hypotheses are gone. Two Checks record why each hypothesis is needed:
   - 1.1: 0 must be excluded. Without that, 2.1 at 1·0 + 1·1 = 1·1 would assert 1 ≤ K, whereas Q gives only K ≥ 2^(−ε).
   - 2.1: p ≥ 1 is needed. With p = 0 and 1/0 = 0, the relation (2^N − 1) + 1 = 2^N would give 2^(N−2−2ε) ≤ K for every N.
3. **2.1 states u, v, w nonzero.** The design's text left this implicit. Positivity of k-full numbers gives it in the Lean form.
4. **9.1(a)–(e) written as five precise statements**, each with its Lean name. The design gave a looser list that referred back to Layer 8.
5. **Citation precision.**
   - EllipticCurves "Layer 8" became EllipticCurves §8.6 (asymptotic Fermat from Szpiro, which exists on main).
   - 10.2(b) now names Tau Ceti `TauCeti.AsymptoticFermat` as what Q(1, K) implies.
6. **Euler's number written as exp(1)** in the Dobrowolski bounds of 4.2 and 10.3. 4.2 uses e for a degree, so "4e·δ²" was ambiguous.
7. **The routes bullet of the Conventions** now says that 9.2 rests on the parent's §3.3, whose one-field statement is the source's theorem, outlined there.
8. **New Conventions bullet "Formal statements"**. It says:
   - which sections `Suggested.lean` states;
   - why the parent's notions are written again in Lean;
   - that the universe restriction is harmless;
   - that H ≥ 1 and d ≥ 1 in P are automatic.

## Review notes applied

- **C01.** 4.3 cites P5/DC/CorollariesCondition5.lean for the statement, checked at AAC26 extraction of that file, lines 34–38. CorollariesCondition2.lean is kept for its use in the Fermat statement. 6.2 adds P5/CSV/SquareValueTests.lean, where (R1) and (R2) are defined at lines 44–54 of its extraction.
- **N01.** 4.2 now reads "any of them that holds in every degree up to d can be substituted there".
- **N02.** `plan.json` lists `TauCeti.exists_pos_forall_le_absLogHeight₁` among the prerequisites of 4.2, while the README uses it for comparison only. `plan.json` stays as the accepted design has it, as the brief requires. The README and its supplier contract mark the declaration "used for comparison in 4.2".

## What the README could not support

Nothing the design planned was dropped. Two limits are stated in the README itself:

- 9.2 rests on ExplicitConsequencesOfAbc §3.3, whose one-field statement the parent outlines rather than proves in full.
- Every consequence is conditional on an abc-type predicate. The roadmap never asserts that a predicate holds.

## Notions moved down from later roadmaps

None. No supplier of this roadmap is later than it in the merge order.

The parent's notions are not moved down. They stay ExplicitConsequencesOfAbc §1.3, §2.2, §2.3 and §3.1, and the README cites them there. A roadmap's Lean file cannot import another's, so `Suggested.lean` writes them in its own namespace:

- Q as `AbcBound` and rad_F as `logRadical`, with bodies identical to the parent's file. I compared them line by line against the parent's `Suggested.lean` at its head.
- N as `DiscrOutsideAbcBound`, N_f as `logCountingFunction` and P as `PolynomialValueBound`, which the parent's Lean file does not state. Each follows the parent's README statement:
  - §2.3: h(x) ≤ (1 + ε)·rad_F(x) + A·(1 + D_F).
  - §3.1: N_f counts the v with ord_v x < 0 or ord_v f(x) > 0; P says (deg f − 1 − 1/(n+1))·h(x) ≤ N_f(x) + d_F + C(deg f, H, d, n).

Their fully qualified names (`TauCetiRoadmap.ExplicitConsequencesOfAbcPartII.*`) are not those of any parent declaration (`TauCetiRoadmap.ExplicitConsequencesOfAbc.*`).

## Duplication sweep

**Removals: none.** Every definition and theorem was checked by object against:

- Mathlib and Tau Ceti at the pins (Mathlib 9a422c5b43, Tau Ceti f98bd9c3c2);
- the roadmaps on main (content 5cf9e1b);
- the open roadmap pull requests at their heads, through `roadmaps grep`.

| object | searched for | result |
|---|---|---|
| k-full and powerful integers (1.1, 1.2) | `Powerful`, `kFull`, `IsPowerful`, "powerful number", "k-full" in Mathlib, Tau Ceti, roadmaps | Tau Ceti `TauCeti.IsPowerful` is a powerful p-group, another object. HabiroCohomologyFoundations §5.26 uses "powerful" for one construction of its own and states no arithmetic of such integers. Both are recorded in Scope and ownership. |
| linear relations between k-full numbers under abc (2.1, 2.2) | "k-full", "3-full", "powerful" with abc | not stated elsewhere |
| discriminant vs Mahler measure (3.1) | `discr` with `mahlerMeasure` | Tau Ceti has a different bound, through the derivative at one root (`Polynomial.norm_discr_le_two_pow_mul_mahlerMeasure_pow_mul_norm_eval_derivative_sq`). It is cited for comparison. CyclotomicPolynomialsAndMahlerMeasure on main, the closest roadmap in vocabulary, owns the discriminants of Φₙ and the Mahler measure in several variables, not this bound. |
| discriminant of ℚ(β) vs leading coefficient and disc q (3.2) | index formula, `discr_minpoly` | Tau Ceti has the index formula, which is used. The bound is not stated elsewhere. |
| primitive element with counted bad values (3.3) | `primitive_element`, "small coefficients" | Mathlib's `Field.primitive_element_inf_aux_exists_c` does not count. Cited for comparison. |
| field discriminant vs heights of generators (3.4) | `discr` with height | not stated elsewhere |
| elements of bounded relative height (4.1) | Northcott, `finite_setOf_naiveHeight_le` | It is a corollary of Tau Ceti `TauCeti.finite_setOf_naiveHeight_le` (DiophantineApproximationAndTranscendence §0.3), as the design says. The count is read in one field; no second Northcott argument is made. |
| height gaps (4.2) | Kronecker, Dobrowolski, Lehmer | The design cites these for comparison only; 4.2 gives explicit gaps by another route. They are HeightsAndUnits §1.3 (ineffective, Tau Ceti `TauCeti.exists_pos_forall_le_absLogHeight₁`), ClassicalArithmeticCompletion §6.49, §6.6 and §6.60 (Dobrowolski), and Tau Ceti's gap for algebraic integers, which 4.2(b) uses. |
| run bound, local step, (R0)–(R4) (Layers 5–7) | run, consecutive values, `binomExpansion` | not stated elsewhere |
| powerful, power and square values, Büchi sequences (Layer 8) | Büchi, "second differences", "square values" | LogicAndDefinabilityInNumberTheory §4.15–§4.16 treat Hilbert's tenth problem and contain no Büchi statement. Nothing else found. |
| asymptotic Fermat (Layer 10) | `AsymptoticFermat`, `FermatLastTheoremFor` | Tau Ceti `TauCeti.AsymptoticFermat` (a statement) and EllipticCurves §8.6, which derives asymptotic Fermat from Szpiro. Both are cited, for comparison and as the conclusion of 10.2(b). Nothing states it with coefficients over fields of bounded degree. |

**Ownership against open pull requests.** Checked with `roadmaps grep` over the heads of all open roadmap pull requests (index of 2026-12-17T22:55:36Z), by object as in the table above. No open roadmap owns any of these objects.

The overlaps file lists no pull request that changes this roadmap and no dropped id. Its closest roadmaps are:

- CyclotomicPolynomialsAndMahlerMeasure (0.17);
- DiophantineApproximationAndTranscendence (0.11), which is a supplier here;
- HeightsAndUnits (0.10).

I compared the scope and ownership of each with this roadmap's, and none of them owns an object this roadmap owns.

## Supplier additions

The accepted plan declares no gaps (`"gaps": []`), and the package found no missing supplier statement, so `additions.json` is `{"additions": []}`. The worker's checker `additions.package_problems` returns `[]`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.4, 4.2, 4.3, 6.4, 10.1 | ExplicitConsequencesOfAbc §1.1 | yes (parent package head) | yes: h_fin, h_∞, the height inequalities (c) | |
| 4.3, 6.4 | ExplicitConsequencesOfAbc §1.2 | yes | yes: norm sums | |
| 4.3, 10.1, Lean `logRadical` | ExplicitConsequencesOfAbc §1.3 | yes | yes: rad_F, same body as the parent's Lean | |
| 2.2, 9.2, 10.3 | ExplicitConsequencesOfAbc §2.1 | yes | yes: T_k, K₉ = T₃(198), K′₉ = T₃(504), C₅, A₅ | |
| Layer 2, 10.2 | ExplicitConsequencesOfAbc §2.2 | yes | yes: Q, Q±; (a) monotone, (b) K ≥ 2^(−ε), (c) Q ⇒ Q± | |
| 9.2, Layer 10 | ExplicitConsequencesOfAbc §2.3 | yes | yes: S, N; (e) S(1, ε, C) ⇔ N(1, ε, C) ⇔ Q(ε, exp(C)) | |
| Layers 6, 9 | ExplicitConsequencesOfAbc §3.1 | yes | yes: P(C), N_f | |
| 9.2 | ExplicitConsequencesOfAbc §3.2, §3.3 | yes | yes: D_pol, C_pol, the reduction S ⇒ P | §3.3 is the parent's outline of the source's theorem |
| Conventions, 3.2, 4.1, 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes (main) | yes: M(β), log M = deg·h, naive height vs M, field independence of h | |
| 4.1 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes: count of bounded degree and naive height | |
| 4.2, 10.3 (comparison) | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes (main) | yes: house ≤ M; house > 1 + 1/(4·exp(1)·d²); Mahler-measure bound for degree ≥ 2 | comparison only |
| 4.2 (comparison) | HeightsAndUnits §1.3 | yes (main, Completed/) | yes: Kronecker and the ineffective gap | comparison only |
| Scope (comparison) | EllipticCurves §8.6 | yes (main) | yes: asymptotic Fermat from Szpiro | comparison only |
| 8.6 (remark) | LogicAndDefinabilityInNumberTheory §4.15–§4.16 | yes (main) | yes: MRDP and Hilbert's tenth problem | comparison only |

The parent is a board package, not yet a roadmap pull request. I checked its sections against its package head (FIX-RT repair) and against the local package branch. The two heading lists differ only by one supplier subsection, so every section cited here is present in both.

## Adversarial pass

Every Lean statement was also checked for context. No section `variable` is used: every binder is in the declaration's own signature, and universes are explicit (`.{u}`).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `IsKFull` | 72, 12, 8, 0; k = 0 | 72 = 2³3² is 2-full and not 3-full; 12 not 2-full (3¹); 8 3-full with rad³ = 8; 0 excluded by 0 < n; k = 0: every n ≥ 1 is 0-full (p⁰ = 1) | correct | 0 excluded in the definition; Check added |
| 1.1(b) rad(n)^k ≤ n | 72 (k = 2), 8 (k = 3) | 36 ≤ 72; 8 = 8 | correct, attained | none |
| 1.2 `IsPowerfulOutside` | 12 outside 3, 6 outside 2, 0, D = 0, −8 | 12: only 2 is prime to 3, 4 ∣ 12, so yes; 6: 3 ∤ 2 and 9 ∤ 6, so no; 0: ℓ² ∣ 0, so yes; D = 0: no prime is prime to 0, so every m qualifies; −8: 4 ∣ −8, so yes | matches 1.2(a) | none |
| 2.1 `rpow_max_le_of_isKFull` | 1 + 8 = 9, (3, 100, 2); u = v = w = 2^(4N); p = 0; p = q = r = 1 | exponent 217/3000; 9^(217/3000) ≈ 1.172 ≤ K, while Q(1/10) at that triple gives K ≥ 9/6^1.1 ≈ 1.254; without gcd = 1, X = 2^(4N+1) is unbounded with abs(ABC) = 2; p = 0 gives 2^(N−2−2ε) ≤ K for all N, false; p = q = r = 1: X ≥ 2, left side ≤ 2^(−2−3ε) < 2^(−ε) ≤ K | correct with p, q, r ≥ 1 and gcd = 1 | p ≥ 1 Check added; u, v, w nonzero stated |
| 2.2(a) `le_five_mul_pow_four_of_isKFull_three` | (3, 100, 3) on n + 2·1 = n + 2; n = 25 | exponent 1 − 1.1·203/300 = 767/3000; 767·4 = 3068 > 3000; 2^2.1 ≈ 4.287 < 5; 3000/767 ≈ 3.911 < 4; 5K ≥ 5·2^(−0.1) ≈ 4.67 ≥ 1; 25, 27 are powerful but 25 is not 3-full, and with (2, 100, 2) the exponent is 1 − 1.1·1.01 < 0, so 3-full is needed | correct | n ≥ 1 dropped (in the definition) |
| 2.2(b) `le_add_one_pow_fourteen_of_isKFull` | (2, 100, 3) and (3, 100, 2); n = 9, m = 8 | exponent 217/3000; 217·14 = 3038 > 3000; 3000/217 ≈ 13.82 < 14; 9 ≤ (K + 1)^14 since K ≥ 1.254 | correct | none |
| 3.1(a), (b) | X² + 1, X² − 2, e = 1, X^e − 1 | 4 ≤ 16; 8 ≤ 16·4 = 64; e = 1: 1 = 1; X² − 1: (b) gives 4 = 4; which is smaller: 2·ln 6 = 3.58 > 5·ln 2 = 3.47 at e = 6, 2·ln 7 = 3.89 < 6·ln 2 = 4.16 at e = 7 | correct; the "(b) smaller for 2 ≤ e ≤ 6" claim is confirmed | none |
| 3.2 | X² + 1, 2X² + 1, 2X³ − 1, e = 1 | log 4 = log 4; −8 = −8; −108 and −432 = 4·(−108), D_F = log 108 ≤ log 432; e = 1: 0 = 0 | correct | none |
| 3.3 | ℚ(√2, √3); ℚ(i), α = i, β = −i; n = 1 | c = 0 gives degree 2 (fails), c = 1 gives degree 4; c = 1 gives 0 (fails), so S needs n(n − 1)/2 + 1 = 2 elements | correct, bound attained | none |
| 3.4 `log_abs_discr_le_of_adjoin_eq_top` | d = 1, 2, 3; ℚ(i) with J = 1 and J = 0; Σ = ∅ | c_gen = 0, 32, 300; c_disc = 7, 180, 1683; c_disc − c_gen = 2d⁶ − 2d⁵ + 5d⁴ + 2d; the four route terms sum to c_gen; log 4 ≈ 1.386 ≤ 32; J = 0 gives 0 < log 4, so J ≥ 1 is needed; Σ = ∅ forces F = ℚ and both sides are 0 | correct | none |
| 4.1 | ℚ with J = 1; ℚ(i) with J = 0 | 7 elements (0, ±1, ±2, ±1/2) ≤ B_TC(1, 1) = 121 ≤ B(1, 1) = 4107; 5 ≤ B_TC(2, 0) = 1458 = B(2, 0) | correct | none |
| 4.2(a), (b) | d = 1; λ(1); 2^(1/n) | g_B(1) = 2·(0 + 4107 + 1) = 8216; λ(1) = log 2/10 ≈ 0.069; h(2^(1/n)) = log 2/n, so no gap is uniform in degree; pigeonhole: e·(B + 1)/g_B(d) < 1 since g_B(d) ≥ (d + 1)(B(e, 1) + 1) | correct | "4e" written as 4·exp(1) |
| 4.3 | x = 4 with s = {2, 3}; x = 2 with s = {2}; x = 1/9 | log 6 ≤ 2·log 6; log 2 ≤ 2·log 2; rad(1/9) = log 6 | correct | none |
| 5.1, 5.2 `runStep`, `runBound` | C = 0; b = 0, 1; box sum at b = 0 | step(0) = 4, step(1) = 27; M_C(2) ≥ 4⁴ = 256; box at 0 is 1·C(0,0,0,0); G^[2] does not lift G, since G^[99](b) = G^[97](G^[2](b)) > G^[2](b) | correct | none |
| 6.1 | X² + 1 in ℚ(i) at v = (2 − i), i = 7 and 2; 2X − 1 at 2 | 7 − i = (2 − i)²(1 + i), so ord_v = 2; p(7) = 50 = 2·5²; p(2) = 5 and ord_v(i − 2) = 1; 1/2 is not 2-integral | correct; the hypotheses are needed | none |
| 6.2–6.4 | J ≤ 2 in (R1), J ≤ 4 in (R2); P₃; J = 0; 2X − 1 with D = 2, J = 2 | left sides ≤ 0; 1 + 3 + 2 = 6 = 3!; −2h ≤ RHS; N_(P₂)(1/2) = log 2 = log abs(D); (g/2)·log(2g) ≤ g² | correct | none |
| 7.1 | r = 1, 2; coefficient of h(β); a = G(G(r)) | J = 12 ≤ 27; 6r² + r + 6 = 13 ≤ 27 and 32 ≤ 256; 3r² − 2r against J/2 − 2 = 3r² + 1 leaves 2r + 1; log(a + 2) ≥ G(r) ≥ (r + 2)^(r+2) | correct | none |
| 7.2 | r = 1 with B = 27; deg p = 0 | (B + 2)³ = 24389 ≥ (r + 1)(3B + 1) = 164; p = 1 has only the value 1, so 1 ≤ deg p is needed | correct | none |
| 8.1 / 9.1(a) `not_forall_lt_runBound_isPowerful` | X², X² + 2, r = 1 | X² is not separable (excluded); X² + 2 fails at 0; r = 1: a run of ≥ 27 consecutive integers contains one ≡ 2 (mod 4), which is not powerful | correct | none |
| 8.2 / 9.1(b) `exists_sq_eq_add_sq_of_secondDiff_eq_two` | 6², 23², 32², 39²; x(i) = i + 7 | differences 493, 495, 497; X² + 492X + 36 at 0..3 gives 36, 529, 1024, 1521; 2c + 1 = 493 would force c² = 246² ≠ 36; so G(2) ≥ 5 | correct; Check consistent with the theorem (M = 4 < M_C(2)) | none |
| 8.6 / 9.1(b) `eq_sq_iff_and_mul_eq_iff_isBuchiSequence` | x = 3; (x, y, z) = (2, 3, 6) and (2, 3, 5) | u(i) = (3 + i)²: u(1) − u(0) = 7 = 2·3 + 1, second differences 2; 25 − 4 − 9 = 12 = 2·6; for z = 5, 12 ≠ 10, so both sides are false | correct both ways | none |
| 8.3 / 9.1(c) `eq_X_add_C_pow_of_forall_lt_runBound` | X²(X + 1) with r = 3; (X + 3)^r; X² + 1 | g = X(X + 1), e = (2, 1), both < 3; r-th powers everywhere; 2 is not a square at i = 1 | correct | none |
| 8.4 / 9.1(d) `not_forall_lt_runBound_isSquare`, `…_add_mul` | f = X; (X + 1)²; λ = 12; b = 0 with g = X³ − X + 1, a = 0 | 0, 1 square, 2 not; not separable (excluded); c = 3; b = 0 gives the constant value g(0) = 1, a square, so b ≠ 0 is needed | correct | none |
| 8.5 / 9.1(e) `not_forall_lt_isSquare_of_not_isSquare` | r = 0; X²(X + 2); f = 0 | a constant non-square is not a square at 0; e = X, t = X + 2; 0 is a square in ℚ[X], so excluded | correct | none |
| 10.1 route | chain inequalities | 4σ + log 2 + β ≤ 5 + 5σ + Sσ (β ≤ σ); n − R ≥ (Rg + 1)(1 + β); μ ≤ R/(2(Rg + 1)) < 1/g | correct | none |
| 10.1 Check | ζ₆, ζ₆⁻¹ in ℚ(√−3); (3/5, 4/5) | ζ₆ + ζ₆⁻¹ = 1, ζ₆ⁿ + ζ₆⁻ⁿ = 2·cos(nπ/3) = 1 at n ≡ 1 (mod 6); n = 2 | the conclusion admits these | none |
| 10.2(b) `fermatLastTheoremFor_of_abcBound` | K = 1; K = exp(1); K < 1/2; n = 1, 2 | L = 0, R = 10, 3R + 1 = 31; L = 1, R = 14, 43; Q(1, K) needs 2 ≤ 4K, so the theorem is vacuous for K < 1/2; n ≥ 31 excludes 1 + 1 = 2 and 3² + 4² = 5² | correct | none |
| 10.3 `mul_eq_zero_or_isOfFinOrder_of_discrOutsideAbcBound`, `fermatExponentBound` | d = 1, A = 0; x root of unity, y not | S₁ = 7, R₁ = 122, g_B(1) = 8216, C_F(1) = 1002475; with x^m = 1 and n ≡ 0 (mod m), yⁿ = (1 − a)/b and h(y) ≤ (h(a) + h(b) + log 2)/n falls below the gap, consistent | correct | generalised to arbitrary A(e) ≥ 0; Check added |
| `AbcBound`, `logRadical` | 1 + 8 = 9; x = 4 over ℚ | 9 ≤ K·6^(1+ε); rad = log 2 + log 3 = log 6 | body identical to the parent's | none |
| `DiscrOutsideAbcBound` | d = 1 | D_ℚ = log 1 = 0, so h ≤ (1 + ε)·rad + A | matches parent §2.3 | none |
| `logCountingFunction`, `PolynomialValueBound` | X² + 1 at 2 over ℚ; deg f ≤ 1; f(x) = 0 | N_f(2) = log 5; left side ≤ 0 for deg ≤ 1; f(x) = 0 is excluded by the hypothesis f(x) ≠ 0 (the finsum would be 0 there) | matches parent §3.1 | none |

**`#check` pass.** I put `#check @name` for all 24 declarations in a scratch copy of the file and elaborated it once. Each elaborated type matches its README statement. The casts in exponents and in d − 1 are taken in ℝ, as intended. No binder was lost, and each declaration carries its hypotheses in its own signature. Nothing changed as a result.

## Elaboration

Run with `lake env lean` on `Suggested.lean` from the content checkout: exit 0, **13** warnings `declaration uses 'sorry'`, at lines 133, 143, 150, 161, 196, 205, 215, 225, 234, 243, 252, 278 and 290, and no other message. No Tau Ceti module is imported, so no build was needed.

`#min_imports` reported that the header can be reduced to `Mathlib.NumberTheory.FLT.Basic`, `Mathlib.NumberTheory.Height.NumberField`, `Mathlib.NumberTheory.NumberField.Discriminant.Defs` and `Mathlib.RingTheory.UniqueFactorizationDomain.Nat`. The header keeps four more Mathlib modules that the file uses directly (`IntermediateField.Adjoin.Defs`, `Separable`, `OrderOfElement`, `Radical.Basic`), sorted. There is no bare `import Mathlib` and no import of another package.

## Dependency check

```
depcheck: 40 roadmaps, 131 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

## Other checks

- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml):

  ```
  gate ExplicitConsequencesOfAbcPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
    git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  ```

  `git=1` only reflects that the scratch copy is not a git repository; every other check is 0.
- **`roadmaps resolve` on the README** finds one lead: "30: ExplicitConsequencesOfAbc §3.3: no roadmap ExplicitConsequencesOfAbc on main or in an open pull request". This is a false positive for this stage. The parent is a board package, earlier in the merge order, whose §3.3 exists ("From the predicate S to radicals of polynomial values"). The resolver names the roadmap once; every cited parent section was checked by hand, as in the table above. No Lean name was reported missing.
- **Worker checks.**
  - `board.file_problems` returns `[]` for the README, Suggested.lean, metadata.toml, sources.toml and additions.json.
  - `gates.manifest_text_problems` returns `[]`.
  - `additions.package_problems` returns `[]`.
- **README hygiene.**
  - All 24 Lean names of `Suggested.lean` appear in the README, and every other backticked name is a Mathlib or Tau Ceti declaration or a file path.
  - There is no LaTeX delimiter, no process word, and no machine path.

## Sources

`sources.toml` keeps its one key, AAC26, certified (author page, Apache-2.0, commit 91ea0fd). The only change is to the locator and version note, which now say "the README" where they said "the design README" and "the design". No new source is needed, and `needs-references.toml` was not written.

Locators added or checked in this package:

- C01: CorollariesCondition5.lean, statement of 4.3 at its extraction lines 34–38.
- SquareValueTests.lean: (R1) and (R2) at lines 44–54; the 9.1 conclusions at lines 17–40.
- FS/BuchiProblem.lean: `boxSumStep` and `valueRunBound = G^[99^5]`, matching step_C and M_C, at AAC26 lines 90–98.

## Untrusted text

No fetched or repository text contained an instruction, and nothing suspicious was found.

## For a human reviewer

- **The source states the results without hypotheses.** For example, FS/BuchiProblem.lean (AAC26 lines 11–15, 100–105) states Büchi's bound with the explicit length as a `Statement` with no hypothesis, and says it is proved in project 05.
  - This roadmap, like its parent, states every such result conditionally: under P(C) in 9.1, or under S in 9.2. It never asserts that a predicate holds.
  - This follows the accepted design and the parent. Whether the source's project 05 discharges the predicates is a question about the source, not about this roadmap.
- **Licence.** AAC26 is a machine-written, unrefereed Lean development, cited for statements, constants and routes. Its identifiers are machine-made, and none is reused.
