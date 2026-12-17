# DESIGN-ExplicitConsequencesOfAbc

## What the design covers

The design is in `packages/ExplicitConsequencesOfAbc/design/README.md`, and `design/plan.json` holds the same plan as data. It has 10 layers, 34 targets, 104 tests and 1 gap. The plan validator (`validate_plan`) reports no problem. `design_summary` gives "design of ExplicitConsequencesOfAbc: 10 layers, 34 targets, 104 tests, 1 gap (1 for suppliers)".

- **Layer 1, heights and radicals on a number field (1.1–1.3).**
  - The finite and archimedean parts h_fin and h_∞ of Mathlib's absolute height, with their subadditivity.
  - Norm sums of valuations.
  - The radical rad_F(x), its invariance under the six substitutions, the bound rad_F(−1) ≤ log 2, and its form over ℚ (filed §1).
- **Layer 2, abc-type predicates with explicit constants (2.1–2.3).**
  - Towers and the named constants K_n, K′_n, C₁, C₂, C₅ and A₅, with their primitive recursiveness.
  - Q(ε, K) and its signed form Q±, with the equivalence with Tau Ceti's abc conjecture.
  - S(d, ε, C) and N(d, ε, A): monotonicity, positivity, S ⇒ N, C₂ ⇒ C₁, and the equivalence with Q in degree 1 (filed §§2, 3, 5(a)–(c)).
- **Layer 3, radicals of values of polynomials (3.1–3.3).** The predicate P(C); the constants q₁–q₁₅, Φ, Ψ, D_pol and C_pol of the descent, with closed forms; the one-field statement and the reduction from S to P (filed §§4, 5(d)).
- **Layer 4, a Weierstrass equation over a discrete valuation ring (4.1–4.6).** This covers every discrete valuation ring whose fraction field has 6 ≠ 0. It contains:
  - the local invariants m, e, α, β, the tame exponent f, o, s and γ;
  - the ultrametric identities;
  - non-divisibility of a minimal model;
  - the local inequality γ + b ≤ α + β + f + 4s;
  - the ultrametric bounds;
  - the cases j = 0 and j = 1728 (filed §§6–10).
- **Layer 5, weighted sums over a number field (5.1–5.3).** δ, the tame conductor 𝔣 and φ, ᾱ, β̄, γ̄ and n(W); the summed local inequality; the global ultrametric consequences, including the new bound h_fin(j) ≤ δ.
- **Layer 6, Szpiro-type bounds over number fields (6.1–6.4).** The core inequality, slope 6 + 1/(m+1) under S and under N, good reduction outside a finite set, the published constants and computability (filed §§11–12).
- **Layer 7, the covolume of the period lattice and the Faltings height (7.1–7.3).** The lower bound covol ≥ max(abs(c₄)³, abs(c₆)²)^(−1/6), the new comparison 12·h_Fal ≤ n(W) + log 1729, and slope 1/2 + 1/(m+1) for h_Fal under S and under N (filed §13).
- **Layer 8, minimal pairs and modified Szpiro over ℚ (8.1–8.3).** T(x, k), x³ − y² on minimal pairs, and modified Szpiro in terms of T(W) (filed §§14–15).
- **Layer 9, the algorithmic conductor exponent over ℚ (9.1–9.2).** Stopping equations at additive symbols over ℤ_p and ℤ_(p), and the exponents of a globally minimal equation, 2 ≤ f_p ≤ 2 + ord_p 1728, so T(W) ∣ N(W) ∣ 1728·T(W) (filed §16).
- **Layer 10, conductor, Faltings height and Tamagawa product over ℚ (10.1–10.4).** Modified Szpiro with the conductor and the bound for h_Fal(E/ℚ); local Tamagawa numbers 1 ≤ c_p ≤ max(1, ord_p Δ) and tam(W) ≤ d(abs(Δ)); the divisor bound d(n) ≤ (2k)^(2^k)·n^(1/k); the Tamagawa product under Q (filed §§17–18).

The README publishes a table under "Numbering used by the consumers" that maps the filed numbering (§1–§18) to the design sections. ExplicitConsequencesOfAbcPartII cites the filed numbers.

### Decisions beyond the triage brief

- **The eight triage corrections are applied.**
  - 1: the conductor is Tau Ceti's algorithmic conductor. The only new content is the upper bound of 9.1–9.2.
  - 2: c_p and tam(W) are Tau Ceti's `tamagawaNumberAt` and `tamagawaProduct`. 10.2(a) is complete from Tau Ceti.
  - 3: m_v and δ come from Tau Ceti's local minimal discriminant valuation and minimal discriminant ideal (4.1, 5.1).
  - 4: non-divisibility (4.3) and u ∣ 6 (8.3) use `IsGlobalMinimal.dvd_six_of_pow_dvd`.
  - 5: the period area is the covolume of Tau Ceti's period lattice, so the filed "period-area height" is h_Fal (Conventions, 10.1). The new comparison is 7.2.
  - 6: the minimal pair is Tau Ceti's `IsMinimalPairNF` condition (8.2).
  - 7: n(W) has no name. The predicate N is "the predicate with the discriminant outside the bracket".
  - 8: Layer 4 holds over any discrete valuation ring whose fraction field has 6 ≠ 0, residue characteristics 2 and 3 included.
- **New or sharper statements.** Each is checked in the adversarial table.
  - 5.3: h_fin(j) ≤ δ(W), since ord_v j = 3α_v − m_v on a minimal model. Hence h(j) ≤ n(W) and δ(W) ≤ n(W). So the bound for n(W) gives those for δ and h(j) at once.
  - 6.1: the core inequality for n(W) with the constant 8. The source has 8 for max(δ, h(j) − log 1728) and 9 for n(W).
  - Sharper constants, with the published ones kept as particular cases:
    - 6.2: 7C + 56, against the published 7C + 72;
    - 6.3(a): 7(A + 8)(1 + D_F), against 7(A + 12)(1 + D_F);
    - 7.3(a): (4/3)·C + 13, against 2C + 15;
    - 7.3(b): 2(A + 7)(1 + D_F), against 2(A + 12)(1 + D_F).
  - 2.3(c): S(d, ε, C) ⇒ N(d, ε, A) for every A ≥ max(C, (1 + ε)/d) and ε ≥ −1, which is more than the filed particular case.
  - 2.3(e): S(1, ε, C), N(1, ε, C) and Q(ε, e^C) are equivalent for all real ε and C.
  - 2.1(b): C₂ ≤ C₁ for every d, through M₂ ≤ M₁² ≤ 2^M₁ (M₂ ≤ M₁ fails at d = 0).
  - 3.2(a): closed forms of Φ_k and Ψ_k as maxima along the descent orbit.
  - 7.2: 12·h_Fal(E/F) ≤ δ(W) + h_∞(j) + log 1729 for every W, from 7.1 and the lattice expression of EllipticCurvePeriodsAndModularParametrizations §5.2.
  - 7.1: the lower bound is stated for the covolume. The source works with the area integral. The identity covol = 2·∫ is the gap below.
  - 9.1 holds over ℤ_(p) as well as ℤ_p. The stopping condition transports through `WeierstrassCurve.isTateTerminal_map_iff`, since ℤ_(p) → ℤ_p detects divisibility by powers of p.
  - 10.2 is complete from Tau Ceti: the index bound by component counts, the stopping equation and 9.1. The source's route is not used.
- **Own routes where the source closes a case analysis by computation.**
  - 4.4: a three-case argument on f, through 4.3.
  - 8.2(a): prime by prime, with ord_p T ∈ {0, 1, 2}.
  - 8.3(b): the explicit exponent.
- **Routes left to the source.** The Conventions name two, each with the step that carries the difficulty:
  - the one-field statement of 3.3: an induction on the number of non-rational complex roots;
  - the upper bound of 9.1: a case analysis by symbol at p = 2 and 3.

  7.1 rests on the gap. Every other route is complete from Mathlib, Tau Ceti, the cited supplier sections and earlier sections.
- **Generality.**
  - 4.1(c), f = min(f_alg, 2), needs a perfect residue field, as Tate's algorithm does. The rest of Layer 4 needs only 6 ≠ 0 in K.
  - 9.1 is stated over ℤ_p and ℤ_(p). Over a general discrete valuation ring the bound f ≤ 2 + v(1728) would need the identification of the algorithmic exponent with the Artin conductor. EllipticCurves §4.4 names that as a separate project, and the Scope section says so.
- **Corrections found in the drafts.** All are fixed in the README and in `plan.json`.
  - 2.1: the route claimed M₂ ≤ M₁. That fails at d = 0, where M₂ = M₁². The route now goes through M₁² ≤ 2^M₁.
  - 9.1 and 10.2: y² = x³ + 5⁵ over ℤ₅ was called IV*. It is II*: 5⁵ ∣ a₆ and 5⁶ ∤ a₆, with nine components, and 10 ≤ 10 ≤ 10.
  - 5.2: the radical in the Check was wrong. It is log(2·3·11·31·41·61) = log 5117046.
  - 8.2: the non-example was replaced by (80, 704), a pair that is not minimal and violates (a).
  - 4.3: β for y² = x³ + 5⁵ is v₅(−864·5⁵) = 5.
  - 4.4: the Check now shows that the term 4s is needed. The witnesses are 11a1 at 3, and 53a1 at 2 (c₄ = −15, c₆ = −297, Δ = −53).
  - 6.1: the Check now uses ε = 1/100 and B′ = 0, which 11a1 admits.
  - 1.3: the Mathlib name is `Rat.logHeight₁_eq_log_max`, not `NumberField.logHeight₁_eq_log_max`.
  - EllipticCurves was listed both as a supplier and as a consumer. It does not cite this roadmap, so it was removed from the consumers. The Scope section now says that 8.3 and 10.1 give its implication "abc implies modified Szpiro" with explicit constants.
  - Two source files that the sources service refuses were cited as locators (see Unreadable sources). They are no longer cited.

## Adversarial pass

Each statement was tested on degenerate cases, a convention witness, generality in both directions, vacuity, the imported lemmas, duplication by object, self-consistency and its interfaces. Three curves recur:

- 11a1 = [0, −1, 1, −10, −20], with c₄ = 496, c₆ = 20008, Δ = −11⁵ and j = −122023936/161051;
- 32a = y² = x³ − x, with c₄ = 48, c₆ = 0 and Δ = 64;
- 53a1 = y² + xy + y = x³ − x².

The real values were computed in floating point. The covolume of 32a was also computed numerically as the area integral (see 7.1).

| Statement | Instances tried | Computed values | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 h_fin and h_∞ | x = 3/2 over ℚ; i and 1 + i over ℚ(i) | h_fin(3/2) = log 2, h_∞(3/2) = log(3/2), sum log 3 = h(3/2); h_fin(i) = h_∞(i) = 0; h_∞(1 + i) = (1/2)·log 2, and (1/4)·log 2 if the complex place lost its multiplicity 2 | holds; multiplicities needed | none |
| 1.2 norm sums | ℚ(i), m = 2; ℚ(√2), m = 6; y = 1/2 over ℚ | 2·log 2 = d·log 2; 2·log 2 + log 9 = 2·log 6; (b) 0 = d·h_fin(2) | holds | none |
| 1.3 rad_F | x = 1/9, 2, −1 over ℚ; x = −1 over ℚ(i) | rad_ℚ(1/9) = log 6, h(1/9) = log 9; rad_ℚ(2) = rad_ℚ(−1) = log 2 (x ↦ 1 − x); rad over ℚ(i) of −1 is (1/2)·log 2 | holds; (b) attained over ℚ | Mathlib name corrected |
| 2.1 towers, constants | T_k at 0 and 3; (d, n) = (1, 0) and (0, n) | T₁(3) = 8, T₂(3) = 256, T₂(0) = 2, T₃(0) = 4; d = 1: M₁ = M₂ = 24^160·4; d = 0: M₂ = M₁² > M₁, and M₁² ≤ 2^M₁ as M₁ ≥ 16 | C₂ ≤ C₁ for every d | route through M₁² ≤ 2^M₁ |
| 2.2 Q, Q± | 1 + 1 = 2; 12 + (−3) = 9; 1 + (3^(2^n) − 1) | K ≥ 2^(−ε), equality for Q(ε, 2^(−ε)) at 1 + 1 = 2; g = 3, reduced 4 = 1 + 3, so 12 ≤ 3K·6^(1+ε); 2^(n+2) divides 3^(2^n) − 1, so c/rad(abc) ≥ 2^(n+1)/3 and Q(0, K) fails for every K | holds for all real ε, K | none |
| 2.3 S, N | x = 1/9 at d = 1; x = −1 over ℚ(i); d = 2, ε = 4 | log 9 ≤ (1 + ε)·log 6 + C is Q at 1 + 8 = 9; positivity (1 + ε)((1/2)·log 2 + d_F) + C ≥ 0; (1 + ε)/d = 5/2 > 2 | holds; the particular case of (c) needs ε ≤ 1 | (c) widened to A ≥ max(C, (1 + ε)/d); (e) added |
| 3.1 P(C) | f = X² + 1, x = 2; f = X(X − 1), x = 1/9; f = X², x = 2^k | N_f(2) = log 5 against (1 − 1/(n+1))·log 2; N_f(1/9) = log 6 = rad_ℚ(1/9); for X², N_f = log 2 against h = k·log 2, unbounded | separability needed | none |
| 3.2 descent constants | (e, H) = (1, 1); e = 0 | q₁ = 3, q₂ = 108, q₄ = 4, q₆ = 4; D_pol(0, H, n) = n + 1; (1, 1, 0)⁺ = (9, q₁₅(1, 1), 1); the closed form of Ψ checked against two unfoldings | holds | closed forms (a) added |
| 3.3 S to P | deg f ≤ 1; f = X(X − 1), H = 1 | conclusion is 3.1(a); P gives (1 − 1/(n+1))·h ≤ rad_F + d_F + C, exponent 1 + 1/n | holds; S is used at the index D_pol, and C′ ≥ 0 is needed for B | index stated explicitly |
| 4.1 local invariants | 11a1 over ℤ_(11) and ℤ_(2); 32a over ℤ_(2) | at 11: m = 5, α = β = 0, f = 1; at 2: m = 0, α = 4, β = 3, s = 1, o = 6, f = 0; 32a: m = 6, α = 4, β = ∞, f = 2 | holds; (c) needs a perfect residue field | none |
| 4.2 ultrametric identities | 11a1 at 2, 3, 11 | (3α, 2β, m + o) = (12, 6, 6), (0, 0, 3), (0, 0, 5); v₂(x) = 6, v₂(x − 1) = 0, v₁₁(x) = −5 | minimum attained twice each time | none |
| 4.3 non-divisibility | 32a over ℤ_(2); y² = x³ + 5⁵ and y² = x³ − 625x over ℤ_(5) | t = 1 ≤ s = 1; β = 5, t = 0; v₅(c₄) = 4, c₆ = 0, t = 1 > s = 0, and indeed the equation is 32a scaled by 5 | minimality needed | β corrected |
| 4.4 local inequality | 11a1 at 2, 3, 11; 53a1 at 2 | 7 ≤ 11; 1 ≤ 4 with α + β + f = 0; 1 ≤ 1; 53a1: γ = 0, b = 1 (v₂(x) = −6), α + β + f = 0 | holds; the term 4s is needed; equality at multiplicative primes | own case analysis |
| 4.5 ultrametric bounds | 11a1 at 2, 3, 11 | (i) 6 ≤ 0 + 6 at 2 and 5 ≤ 5 at 11; (ii) 12 ≤ 6 + 6 at 2; (iii) 0 ≤ 0 at 3 | holds, with equality | none |
| 4.6 j = 0, 1728 | y² = x³ + 5⁵ over ℤ_(5); 32a over ℤ_(2); y² = x³ + 1 over ℤ_(3), ℤ_(2) | m = 10 = 5·2 + 0; m = 6 ≤ 22; m = 3 and m = 4 ≤ 22 | holds, attained at 5 | none |
| 5.1 global invariants | 11a1, 32a over ℚ | δ = 5·log 11, φ = log 11, n(W) = log 122023936; 32a: δ = 6·log 2, φ = log 4, tame conductor 4 divides algorithmic conductor 32 | holds | none |
| 5.2 summed inequality | 11a1; 32a; y² = x³ + 5⁵ | (a) log 5117046 + 6·log 2 ≈ 19.61 ≤ 25.68, locally equal at 31, 41, 61; (b) 6·log 2 ≤ 10·log 2 + 12·log 6; δ ≈ 22.16 ≤ 5·log 900 + 12·log 6 ≈ 55.51 | holds | radical in the Check corrected |
| 5.3 global consequences | 11a1; 32a (j = 1728) | δ + log 1728 = log 278296128 = h_fin(x) + γ̄ (equality); H ≈ 19.44 ≥ n(W) ≈ 18.62; h_fin(j) = 5·log 11 = δ; h_fin(1728) = 0 ≤ δ | holds; h_fin(j) ≤ δ attained | h_fin(j) ≤ δ added |
| 6.1 core inequality | 11a1 with ε = 1/100, B′ = 0; ε = 1/5; the case c₄c₆ = 0 | h(x) ≈ 15.29 ≤ 1.01·15.45; (0.95/6)·18.62 ≈ 2.95 ≤ 1.01·(log 11 + 8) ≈ 10.50; (log 2)/2 + 4·log 6 = 7.514 < 8; c₄c₆ = 0: 4.826 ≤ 7.307; at ε = 1/5 the left side is 0 | holds; ε < 1/5 needed | 8 for n(W), source 9 |
| 6.2 slope under S | m = 0; 11a1; all m | ε = 1/41, slope 7; 18.62 ≤ 7·log 11 + 7C + 56 = 72.79 + 7C; 6(1 + ε)/(1 − 5ε) = 6 + 1/(m+1), 6/(1 − 5ε) = (36m + 41)/(6m + 6) ≤ 7 | holds | 7C + 56, published 72 as particular case |
| 6.3 slope under N | F = ℚ; 11a1 with Σ = {11}; Σ without good reduction outside | n(W) ≤ (6 + 1/(m+1))·φ + 7A + 56; 18.62 ≤ 14·log 11 + 7A + 56; without good reduction outside Σ, φ is not bounded by Σ | good reduction outside Σ needed | 7(A + 8), published 7(A + 12) |
| 6.4 published constants | d = 1, m = 0 | C₂(1, 40): M₂ = 24^160·42²; A₅(1, 40) = T₂(210000); C₅(1, 40) = T₂₀₀(41) | holds; computability by composition | none |
| 7.1 covolume bound | 32a; 11a1; scaling by u | 32a: covol = ϖ² ≈ 6.8752, the area integral 2·∫ abs(4u³ − 4u)⁻¹ ≈ 6.875186, bound 48^(−1/2) ≈ 0.144; 11a1: covol ≈ 1.8515, bound ≈ 0.0368; both sides scale by abs(u)²; on the disc abs(u) < R the cubic is ≤ 5R³ and 2π/5 ≥ 1 | holds | covolume in place of the area integral (gap) |
| 7.2 h_Fal and n(W) | 11a1; 32a; j = 1728 | 11a1: 12·h_Fal ≈ −3.70 ≤ 18.62 + 7.46; 32a: h_Fal = −(1/2)·log 6.8752 ≈ −0.964, 12·h_Fal ≈ −11.57 ≤ 11.61 + 7.46; max(abs(j), abs(j − 1728)) = 1728 ≤ 1729·1728 | holds | new statement |
| 7.3 slope 1/2 | m = 0, 1, large m | ε = 1/8, slope 3/2; ε = 1/11, (12/11)/(12/11) = 1 = 1/2 + 1/2; slope tends to 1/2; 8·(3/2) + (log 1729)/12 ≈ 12.62 < 13 | holds | (4/3)C + 13 and 2(A + 7) |
| 8.1 T(x, k) | T(496, −1728·11⁵), T(48, 64), T(0, k), T(1, k) | 132; 4; rad(k)²; rad(k); T(x, 1728) divides 36 | holds | none |
| 8.2 x³ − y² | (496, 20008); (3, 0); (80, 704) | g = 2⁶, g·rad = 327490944, abs(x)·abs(y)·T = 1309963776, four times it; (3, 0): M = 27 ≤ T⁵ = 9⁵; (80, 704) is not minimal, x³ − y² = 2¹⁴, g = 2¹², g·rad = 450560 does not divide 225280 | minimal pair needed | own route for (a); non-example replaced |
| 8.3 modified Szpiro with T(W) | 32a; 11a1 | 32a: u = 2, (x, y) = (3, 0), u¹²·M = 110592 = 48³ = 1728·64; 11a1: u = 1; (b) with T(W) ≤ N(W) gives Tau Ceti's qualitative theorem again | holds | route of (b) ours |
| 9.1 stopping equations | y² = x³ − 2x over ℤ₂; y² = x³ + 5⁵ over ℤ₅; ord_p 12 in place of ord_p 1728 | III (b₈ = −4, 2³ does not divide b₈): 3 ≤ 9 ≤ 9; II*: 10 ≤ 10 ≤ 10; 9 > 3 + 2 | holds, right side attained; ord_p 1728 cannot be lowered to ord_p 12 | over ℤ_p and ℤ_(p) only |
| 9.2 exponents over ℚ | 11a1; 32a; y² = x³ − 2x | N = T = 11; T = 4, N = 32 divides 6912; f₂ = 9 − 2 + 1 = 8 = 2 + ord₂ 1728, N = 256 | holds, upper bound attained | none |
| 10.1 conductor, h_Fal | n = 0; 11a1; 32a | ε = 1/6, B¹² = 6¹²·K₅^36·(36N)^42; h_Fal ≈ −0.308 ≤ log B since B ≥ 6; 110592 ≤ B(ε, K, 32)¹² | holds | filed period-area height identified with h_Fal |
| 10.2 Tamagawa numbers | 11a1; 32a; y² = x³ + 5⁵ | c₁₁ = 5 = ord₁₁ Δ (split I₅), tam = 5 ≤ d(11⁵) = 6; 32a: c₂ = 2 (III) ≤ 6, tam = 2 ≤ d(64) = 7; II* at 5: c₅ = 1 ≤ 10 | holds, (a) attained at I₅ | route complete from Tau Ceti |
| 10.3 divisor bound | k = 1, 2; n = 720 | d(n) ≤ 4n; d(720) = 30 ≤ 256·√720 ≈ 6869; Tau Ceti's 2√n is sharper at k = 2 | holds | through AnalyticNumberTheoryPartI §3.1c |
| 10.4 Tamagawa product | k = 12; 11a1; semistable W | tam ≤ 24^4096·B; tam = 5 below the bound for every k since B ≥ 6; T(W) = N(W) = rad(Δ) | holds | none |

The imported names were checked at the pins, Mathlib 9a422c5 and Tau Ceti f98bd9c. Every backticked name in the README's supplier contracts was found at the file path given there. Three of the identifications the routes rest on were read in the Tau Ceti source:

- `WeierstrassCurve.Affine.index_nonsingularReduction_le_componentCount` bounds the index by the component count of the symbol at which the algorithm stops.
- `WeierstrassCurve.IsTateTerminal.pow_componentCount_add_one_dvd_Δ` gives the lower bound of 9.1.
- `WeierstrassCurve.isTateTerminal_map_iff` transports the stopping condition along a map of discrete valuation rings that detects divisibility by powers of the uniformizer.

## Notions moved down

- *The covolume of the period lattice as an area integral* moves to EllipticCurvePeriodsAndModularParametrizations Layer 1, as a new section after its 1.6.
  - It is the complex analogue of that section's real-period integral. Neither that roadmap nor Tau Ceti states it.
  - 7.1 cites it. It is recorded as the gap `covolume-area-integral`, and it is written out with its route under Scope and ownership.
- Nothing else moves down.
  - The split h = h_fin + h_∞ of 1.1 is close to DiophantineApproximationAndTranscendence §0.2. Mathlib's `NumberField.logHeight₁_eq` already gives it, and only this roadmap uses the two parts, so 1.1 stays here. It uses only Mathlib and could move unchanged.

## Proposed Part IIs

None beyond ExplicitConsequencesOfAbcPartII, which is already filed. The Scope section and "Downstream consumers" list what that Part II owns: k-full numbers, powerful values, power and square values of polynomials, Büchi sequences, and asymptotic Fermat over fields of bounded degree.

## Gaps

`plan.json` has one gap record, `covolume-area-integral`.

- Needed by: 7.1, and through it 7.2, 7.3, 10.1(b) and 10.4.
- Supplier: EllipticCurvePeriodsAndModularParametrizations, section "Layer 1: the period lattice of a complex Weierstrass equation (a new section after 1.6: the covolume as an area integral)".
- Statement: for an elliptic W over ℂ, abs(4z³ + b₂z² + 2b₄z + b₆)⁻¹ is Lebesgue integrable on ℂ and covol(periodLattice W) = 2·∫_ℂ abs(4z³ + b₂z² + 2b₄z + b₆)⁻¹ dλ(z).
- Route:
  - z ↦ ℘(z) − b₂/12 maps a fundamental parallelogram, minus the four 2-torsion points, two-to-one onto ℂ minus the three roots (Tau Ceti `PeriodPair.weierstrassPoint_surjective`).
  - The Jacobian is abs(℘′)², and ℘′² is the cubic at ℘.
  - Mathlib's change of variables applies on each sheet.
  - Integrability: O(1/distance) near each simple root, and O(abs(z)⁻³) at infinity.
- Numerical check on 32a: the integral is 6.875186, and the covolume is ϖ² = 6.8752, with ϖ = 2.62206 the least real period. Twice ϖ is LMFDB's Ω = 5.24411, since Δ > 0 gives two real components.
- Supplier status:
  - EllipticCurvePeriodsAndModularParametrizations is on main. It is not in `merge-order/ORDER.txt`, which is allowed for a roadmap on main.
  - The only open pull request that changes it is #5417 ("meta: mark the core roadmaps"). That pull request drops no section cited here.

## Suppliers and their status

- **EllipticCurves**, on main. Sections cited: §4.1, §4.2, §4.4, Layer 4.5a, Layer 4.5b and Layer 8. Open pull requests #4629 and #5417 change it and drop no cited id. Every cited section is implemented in Tau Ceti at the pin, and the README's Tau Ceti contracts name the declarations.
- **EllipticCurvePeriodsAndModularParametrizations**, on main. Sections cited: Layer 1 (with the addition), §2.6, §5.1 and §5.2. Open pull request #5417 drops no cited id.
- **ArakelovGeometryAndAbelianHeights**, on main and in the merge order. Section cited: §3.1. Open pull requests #3027, #5417, #6706 and #6719 change it, and each keeps §3.1.
- **DiophantineApproximationAndTranscendence**, on main. Section cited: §0.2.
- **AnalyticNumberTheoryPartI**, on main and in the merge order. Section cited: §3.1c. Every open pull request that changes it keeps §3.1c: #3027, #5417, #6696, #6714 and #7026.
- **Mathlib and Tau Ceti:** the README's "Exact supplier contracts" lists the names and file paths.
- **Forbidden suppliers:** none of the roadmaps on the brief's forbidden list is cited.
- **Consumers:** ExplicitConsequencesOfAbcPartII (filed) and EffectiveAbcInequalities (filed; its proof of Q(1/(n+1), K_n) instantiates 8.3 and Layer 10). Neither supplies this roadmap.

## Sources

- AAC26 is the only source: author-page, certified, the readable edition at commit 91ea0fd.
  - Every section ends with a locator line naming the files of the edition that it uses, under the abbreviations of the Conventions (P5, P10, MD, SA, AS, PVR, ST, FS).
  - The cached extractions from the triage job were read through the sources service.
  - Two more files were fetched into scratch manifests to confirm their locators: P5/MD/TwoCubic.lean and P5/MD/WeierstrassCurveHeightOneSpectrum.lean. They have the same content hashes as the copies under P10/MD that were read, so the P5 locators stand.
- Changes to `sources.toml`:
  - `cited_for` now lists the 34 design ids "1.1" … "10.4" in place of E1–E11.
  - The locator points at "each section of the design README" in place of the triage brief.
  - The version note adds "The files that a design section uses are cited at that section."
  - No key was added.
- `manifest_text_problems` reports no problem.
- Nothing was requested, so there is no `needs-references.toml`.

## Unreadable sources

The sources service refuses two files of the edition as "an unrecognised file, not a document": P5/MD/LogTameCondDivNonneg.lean and P10/MD/SubNeZeroOneLeIffNeZero.lean. Both exist at the commit. The triage job recorded this, and the version note of AAC26 says so.

- The design no longer cites either file. The locator lines of 1.2, 2.3, 4.4, 5.2, 6.1 and 8.2 now name only files that were read.
- No route depends on them. The route of 4.4 (the local inequality) is ours, a three-case argument through 4.3. So is the route of 8.2(a), prime by prime.
- Since AAC26 is certified, the two files are not missing, and no request was filed.

## Ownership

`roadmaps resolve` ran on the design README against main (dd95b70) and 341 open roadmap pull requests. No cross-roadmap citation and no Lean name was found nowhere.

`roadmaps overlaps` refuses a design that is not yet a roadmap, so it ran on each cited supplier instead (main 037bf9f and 342 open roadmap pull requests):

- No open pull request drops an id that this README cites.
- No cited id is defined only by an open revision.
- EllipticCurves' closest open roadmap in vocabulary includes #5539 TameSzpiro (0.12), discussed below.

Searches of main for duplication by object, all recorded in the README's Scope section:

- "logarithmic radical", "radical of x", rad_F: none outside this roadmap's subject.
- "tame conductor": used for Galois representations and Hecke characters (the prime-to-p part of a conductor). That is another object, named in Scope.
- "Szpiro": EllipticCurves Layer 8 owns the qualitative statements, and this roadmap imports them. ArithmeticDynamics, ArakelovGeometryAndAbelianHeights and HeightsRationalPointsAndObstructions mention it only as an author's name. ErdosProgressionPowers consumes EllipticCurves Layer 8.
- "minimal pair": EllipticCurves Layer 8 and Tau Ceti `IsMinimalPairNF` own it. ArithmeticStatistics I and VI count with it. 8.2 imports the condition.
- "Tamagawa product": HyperellipticCurves and others use it for other objects. The elliptic one is Tau Ceti's `tamagawaProduct`, imported.
- "coprime triple": EffectiveDiophantineMethods uses it for another purpose.
- "naive height": EllipticCurves Layer 8 and Mathlib's `Point.naiveHeight` use it. n(W) is unnamed so as not to clash.
- Covolume or area integral of the period lattice: nothing on main or in Tau Ceti, hence the gap.

TameSzpiro (#5539) is an open pull request and is not in the merge order, so it cannot be cited.

- Its §1.2 proves, over any discrete valuation ring with perfect residue field in which 2 and 3 are units, that the algorithmic exponent at additive reduction is exactly 2.
- Here that fact appears only over ℚ at p ≥ 5, as 9.2's consequence of 9.1 with ord_p 1728 = 0. 4.1(c) needs only min(f_alg, 2), from Tau Ceti.
- Its Layer 3 bounds H = max(abs(c₄)³, c₆², 1728·abs(Δ)) by class products at p ≥ 5, with an unspecified constant C_ε. 8.3 and 10.1 give explicit constants in terms of T(W) and N(W). So the two state different theorems.
- If TameSzpiro merges first, the p ≥ 5 clause of 9.2 can cite its §1.2. It does not cite this roadmap, so there is no question of direction.

## Dependency check

`tauceti-roadmap … gate --candidate …/design/README.md --only ExplicitConsequencesOfAbc --order …/merge-order/ORDER.txt --content …`:

```
candidate: ExplicitConsequencesOfAbc is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
depcheck: 39 roadmaps, 129 edges, 0 problem(s)
```

Exit status 0. There is no UPWARD and no CYCLE line. "Not in the merge order" is expected at the design stage.

The full gate also ran on a scratch copy of the README, with a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml` with topic math.NT:

```
gate ExplicitConsequencesOfAbc: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: ExplicitConsequencesOfAbc (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  note: Suggested.lean line 1, about form: `import Mathlib` imports all of Mathlib; the aim is the Mathlib modules the file needs (`#min_imports` gives a starting list). Never a finding.
```

Both failures come from the scratch copy and the design stage. Every style check passes. No Lean command was run: the design has no `Suggested.lean`.

## Untrusted text

No issue, pull request, source file or fetched page contained an instruction to run a command, change files outside the job, use a credential or change the way of working. There is nothing suspicious to quote.
