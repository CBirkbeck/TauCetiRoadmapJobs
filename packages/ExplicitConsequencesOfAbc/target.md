Verdict: design
Name: ExplicitConsequencesOfAbc
Base: none
Owner: none

## Scope

This roadmap states abc-type inequalities with explicit constants as named predicates and
deduces from them consequences whose constants are computed from the constants of the
predicates. It is conditional throughout: no section asserts that a predicate holds. Every
theorem that uses an abc-type inequality has the shape "if the predicate holds with constant C,
then the conclusion holds with the constant computed from C". The unconditional parts are the
height and radical calculus, the local theory of Weierstrass equations at a prime, the
comparison of the period area with the covolume of the period lattice, and the bounds for the
conductor exponent and the Tamagawa numbers over ℚ.

What the roadmap owns, organised by the mathematics the final targets need:

1. **The predicates and the implications between them.** The predicate Q(ε, K) over ℚ and its
   signed form Q±(ε, K); the predicates S(d, ε, C) (root discriminant inside the bracket) and
   N(d, ε, A) (log discriminant outside it) over number fields of fixed degree d; the predicate
   P(C) for radicals of values of separable polynomials; the named constants K_n, K′_n, C₁, C₂,
   C₅, A₅, D_pol, C_pol; and the implications Q ⇒ Q±, S ⇒ N, S(C₂) ⇒ S(C₁), and
   S ⇒ P (filed §§1–5).
2. **Local inequalities for a Weierstrass equation at a prime.** At every prime, those above 2
   and 3 included, in terms of the valuations of c₄, c₆ and Δ on a model minimal at the prime:
   divisibility of a minimal model, the local inequality between the tame conductor exponent and
   the valuations of c₄, c₆ and j, the ultrametric bounds, and the cases j = 0 and j = 1728;
   with their weighted sums over the finite primes of a number field (filed §§6–10).
3. **Szpiro-type bounds over number fields.** Under S or N, bounds of slope 6 + 1/(m+1) on the
   tame conductor for the minimal discriminant, the height of j and the quantity
   δ(W) + h_∞(j), and of slope 1/2 + 1/(m+1) for the Faltings height (filed §§11–13).
4. **Szpiro-type bounds over ℚ.** The inequality for x³ − y² on minimal pairs; the modified
   Szpiro inequality with explicit constants in terms of the divisor T(W) of the conductor and in
   terms of the algorithmic conductor; the upper bound f_p ≤ 2 + v_p(1728) for the algorithmic
   conductor exponent; bounds for the Faltings height and the Tamagawa product (filed §§14–18).

Not owned here, imported by name:

- **The objects of elliptic curves** are EllipticCurves' and are implemented in Tau Ceti; the
  design uses them and defines no second version. They are: the local minimal discriminant and
  the reduction predicates (§4.1, `WeierstrassCurve.localMinimalDiscriminantValuation`); the
  subgroup E₀ (§4.2); Tate's algorithm, its stopping conditions, the reduction symbol and
  component count, the algorithmic Ogg exponent and the local index (§4.4,
  `WeierstrassCurve.IsTateTerminal`, `WeierstrassCurve.reductionSymbol`,
  `WeierstrassCurve.algorithmicOggExponent`, `WeierstrassCurve.tamagawaNumberAt`); the minimal
  discriminant ideal, global minimality and semistability (Layer 4.5a,
  `WeierstrassCurve.minimalDiscriminantIdeal`, `WeierstrassCurve.IsGlobalMinimal`); the reduced
  minimal model over ℚ (Layer 4.5b, `WeierstrassCurve.reducedMinimalModel`); the minimal pair,
  the algorithmic conductor and the qualitative abc and Szpiro statements with their implications
  (Layer 8, `WeierstrassCurve.IsMinimalPairNF`, `WeierstrassCurve.algorithmicConductor`,
  `TauCeti.AbcConjecture`, `TauCeti.AlgorithmicModifiedSzpiroConjecture`,
  `TauCeti.AbcConjecture.algorithmicModifiedSzpiroConjecture`). The Tamagawa product over a
  Dedekind domain is `WeierstrassCurve.tamagawaProduct`.
- **Heights.** The absolute height is Mathlib's `absLogHeight₁`. Its independence of the field is
  DiophantineApproximationAndTranscendence §0.2, implemented as Tau Ceti's `absLogHeight₁_map` and
  `absLogHeight₁_eq_div`. Subadditivity and multiplicativity are Mathlib's `logHeight₁_mul_le`,
  `logHeight₁_add_le`, `logHeight₁_inv` and `logHeight₁_pow`.
- **Periods and the Faltings height.** The period lattice of a complex elliptic curve and its
  covolume are EllipticCurvePeriodsAndModularParametrizations §§1.1, 1.4 and 2.3 (Tau Ceti
  `WeierstrassCurve.periodLattice`; Mathlib `ZLattice.covolume`). Its lattice formulas for the
  Faltings height are §5.1 over ℚ and §5.2 over a number field. The Faltings height itself is
  ArakelovGeometryAndAbelianHeights §§2.9 and 3.1.
- **Divisor bound.** The bound from local factors is AnalyticNumberTheoryPartI §3.1c.
- **Out of scope.** The proofs of abc-type inequalities belong to EffectiveAbcInequalities (#37249,
  a consumer of E1 here, filed §2) and to the later number-field parts it announces. The radical
  inequality for values of binary forms is EffectiveRothRidoutAndSubspaceTheorems. The uniform-in-degree
  and relative (L/K) shapes of abc are not here. Sums of k-full numbers, values of polynomials at
  consecutive integers, Büchi sequences and asymptotic Fermat over fields of bounded degree are
  ExplicitConsequencesOfAbcPartII (#36893, §§19–28).

### Corrections to the filed text that the design must make

The filed statement is mathematically sound: every Check it gives was recomputed in this triage,
and the constants of §5(d) agree with the source. But it defines several objects anew that
Tau Ceti already has. The principles require these to be imported:

1. **The conductor (filed §16).** The filed text defines the conductor exponent through "normal
   forms", which are the stopping conditions of Tate's algorithm. Tau Ceti's
   `WeierstrassCurve.IsTateTerminal` has the same conditions for every symbol except Iₙ: Tau Ceti
   asks for the translated form ϖ ∣ a₃, a₄, a₆ with ϖ ∤ b₂, where the source asks only for
   ord Δ = n and p ∤ c₄. Facts (i) and (ii) of the filed §16 are Tau Ceti's termination and
   invariance of Tate's algorithm. The conductor is therefore EllipticCurves' algorithmic
   conductor, `algorithmicConductor ℤ`. The design states the theorem for it and does not add a
   second conductor. The half T(W) ∣ N(W) is already in the library: a prime divides N exactly
   when it divides Δ, and its square divides N exactly when it divides Δ and c₄
   (`IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`,
   `IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff`). The lower bound
   ϖ^(m+1) ∣ Δ at additive symbols is `IsTateTerminal.pow_componentCount_add_one_dvd_Δ`. The only
   new content is the upper bound ord_p Δ ≤ m + 1 + ord_p 1728 on a stopping equation of an
   additive symbol, equivalently f_p ≤ 2 + ord_p 1728. Its proof is the source's (T3).
2. **Tamagawa numbers (filed §18).** c_p is `tamagawaNumberAt`, the index [E(ℚ_p) : E₀(ℚ_p)] on a
   minimal model, and tam(W) is `tamagawaProduct`. Bound (a), 1 ≤ c_p ≤ max(1, ord_p Δ_min), then
   follows from Tau Ceti: the index is at most the component count
   (`index_nonsingularReduction_le_componentCount`), it equals ord_p Δ_min at split multiplicative
   reduction, and m + 1 ≤ ord_p Δ at additive symbols. This makes (a) T1 rather than T3.
3. **Local invariants (filed §6).** m_v is `localMinimalDiscriminantValuation` over the
   localisation 𝒪_(v). δ(W) is (1/d)·log N(𝔇_{E/F}) for the minimal discriminant ideal 𝔇_{E/F},
   which is defined for every W over F. f_v is 0, 1 or 2 according to the reduction of a minimal
   model, that is min(f_v^alg, 2) for the algorithmic exponent f_v^alg. The filed §6(b) becomes
   the definition, and the "least n over models" description becomes a theorem.
4. **Indivisibility of a minimal model (filed §7) and u ≤ 6 (filed §15(a))** are corollaries of
   Tau Ceti's `IsGlobalMinimal.dvd_six_of_pow_dvd`, which holds over any Dedekind domain and gives
   u ∣ 6. Apply it over the discrete valuation ring 𝒪_(v) with u = π^t for §7, and over ℤ for
   §15(a).
5. **Period area and the Faltings height (filed §§13, 17(b)).** For a complex W the integral
   area(W) = 2∫_ℂ |4z³ + b₂z² + 2b₄z + b₆|⁻¹ dλ equals ZLattice.covolume(periodLattice W). The
   map z ↦ ℘(z) − b₂/12 is two-to-one from ℂ/Λ onto ℂ, and |℘′|² is the modulus of the cubic.
   Hence ℓ(W) of the filed §13(b) is EllipticCurvePeriods §5.2's lattice expression, which equals
   the Faltings height h_Fal(E/F) of ArakelovGeometryAndAbelianHeights §3.1. For globally minimal
   W over ℤ, h_A(W) = −½ log area(W) is h_Fal(E/ℚ) (EllipticCurvePeriods §5.1). The source itself
   names h_A a Faltings height. The design states the slope-1/2 bound and the bound of §17(b) for
   the Faltings height, and proves the comparison area = covolume as a theorem of its own (target
   E6(a)). Without that comparison the library would gain a second "period-area height" with no
   link to the one it has.
6. **Minimal pairs (filed §14).** A "scaling-minimal pair" is an integer pair (x, y) with no prime
   p such that p⁴ ∣ x and p⁶ ∣ y. This is the minimal-pair condition of EllipticCurves Layer 8,
   Tau Ceti's `IsMinimalPairNF` applied to (a₄, a₆) = (x, y). The design reuses that condition and
   gives it no second name.
7. **Names.** The filed n(W) = δ(W) + h_∞(j) must not be called "naive height". EllipticCurves
   Layer 8's `naiveHeight` is max(4·abs(a₄)³, 27·a₆²) on the minimal pair, and Mathlib's
   `Point.naiveHeight` is a height of points. The source calls N a "relative" inequality; the
   roadmap should not, since "relative" names the L/K shape it excludes.
8. **Generality of Layer 2.** The local statements of filed §§6(a), (c), (d), 7, 8, 9(i)–(iii)
   and 10 are valuation-theoretic. They hold over any discrete valuation ring R whose fraction
   field K has 6 ≠ 0, with s = v(6) and o = v(1728). In residue characteristic ≥ 5 they read
   s = o = 0. The design should state them at that generality and obtain the number-field sums by
   specialising to the localisations 𝒪_(v). The filed number-field statements become
   corollaries, and their Checks (the curve [0, −1, 1, −10, −20] at 2, 3 and 11) stay as Checks.

## Final targets

Notation as filed: F is a number field of degree d, v a finite prime of F, N(v) its norm,
D_F = log abs(disc F) and d_F = D_F/d. h is `absLogHeight₁`. rad_F(x) is (1/d)·Σ log N(v) over the
v at which x or x − 1 is not a unit. T_k is the k-fold tower of 2. T(x, k) is the product over
the primes p ∣ k of p² if p ∣ x and of p otherwise. Locators are files of the readable edition
AAC26 at the pinned commit. P5 is `projects/05-szpiro-fueter-polya-faltings-cosets/src/P`, P10
is `projects/10-szpiro-over-rationals/src/P`, MD is `SzpiroConjecture/MinimalDiscriminants`, SA
is `SzpiroConjecture/SzpiroFromAbc`, AS is `AbcPolynomialMethod/AbcStatements` and PVR is
`DiophantineApplications/PolynomialValueRadicals`.

**E1. Predicates over ℚ and over number fields (filed §§2, 3, 5(a)–(c)).**

- Definitions. Q(ε, K) says c ≤ K·rad(abc)^(1+ε) for all coprime positive integers a, b with
  c = a + b. Q±(ε, K) says max(abs(a), abs(b), abs(c)) ≤ K·g·rad(abc/g³)^(1+ε) for all nonzero
  integers with a + b = c, where g = gcd(a, b).
- S(d, ε, C) says h(x) ≤ (1 + ε)(rad_F(x) + d_F) + C for every F of degree d and every
  x ∈ F ∖ {0, 1}. N(d, ε, A) says h(x) ≤ (1 + ε)·rad_F(x) + A(1 + D_F) under the same conditions.
- Constants: K_n = T₃(12n + 90), K′_n = T₃(36n + 180), C₁, C₂, C₅ = T_(100(d+1))(d + n) and
  A₅ = T₂(2500·2^d·(n + 2)), as filed.
- Theorems:
  - monotonicity of all four predicates in their constants;
  - Q(ε, K) ⇒ K ≥ 2^(−ε);
  - K_n ≤ K′_n;
  - Q(ε, K) ⇒ Q±(ε, K) for all real ε and K;
  - positivity of the constants of S and N for ε > −1, by testing x = −1;
  - S(d, ε, C) ⇒ N(d, ε, max(C, 2)) for 0 ≤ ε ≤ 1;
  - C₂ ≤ C₁ for d ≥ 1.
- Check: `TauCeti.AbcConjecture` holds exactly when for every ε > 0 some K gives Q(ε, K). This
  is Tau Ceti's `abcConjectureWithExponent_iff_nat` at exponent 1.
- Status T1.
- Locators: `statements/AbcInequalityRationals.lean`, `statements/AbcInequalityFields.lean`;
  P5/AS/NaturalAndRelativeAbc.lean and SharpInequalityAt.lean; P5/AbcPolynomialMethod/
  TowerConstants/AbcStatementTower.lean and AbcInequality.lean;
  P5/SzpiroConjecture/ExplicitConstants/IntegerConstant.lean; P10/MD/GcdGcdPosOfNeZeroLeft.lean.

**E2. Radicals of values of polynomials (filed §§4, 5(d)).**

- Definition. N_f(x) counts the poles of x and the zeros of f(x). P(C) says
  (deg f − 1 − 1/(n+1))·h(x) ≤ N_f(x) + d_F + C(deg f, H, d, n). It ranges over every f ∈ ℤ[X]
  separable over ℚ with coefficients of absolute value at most H, every F of degree d and every
  x ∈ F with f(x) ≠ 0.
- Theorem. Suppose C′ : ℕ² → ℕ satisfies S(d, 1/(t+1), C′(d, t)) for all d ≥ 1 and all t. Then
  P(C) holds with C(e, H, d, n) = C′(d, D_pol(e, H, n)) + C_pol(e, H, n). The functions D_pol and
  C_pol are the explicit functions of the filed §5(d).
- This triage checked all fifteen auxiliary functions, the descent step, Φ_k, Ψ_k, D_pol, C_pol
  and the final constant against `further/statements/BuchiProblem.lean`. They agree.
- Status: the reduction from S is T1. The one-field statement (an induction on the number of
  non-rational roots of f) is T3, with the source's proof in P5/PVR (Corollaries4, 6, 9 and 12,
  DescendedBlowupData, QualitativeNaturalAbcCondition, ExplicitConstantsFormLamIdentity).

**E3. Local inequalities at a prime (filed §§6–8, 10).**

Setting: R is a discrete valuation ring with fraction field K in which 6 ≠ 0, s = v(6),
o = v(1728), and W is a Weierstrass equation over K with Δ ≠ 0. The invariants m, e, α, β and γ
are as in the filed §6, read on a model minimal over R. f is 0, 1 or 2 according to good,
multiplicative or additive reduction of a minimal model. The statements are:

- (a) Divisibility. A minimal model with v(c₄) ≥ 4t and v(c₆) ≥ 6t has t ≤ s.
- (b) The local inequality. If c₄c₆ ≠ 0, then γ + b ≤ α + β + f + 4s, where b records whether
  x = j/1728 or x − 1 is not a unit.
- (c) j ∈ {0, 1728}. If c₄c₆ = 0, then m ≤ 5f + 12s.
- (d) Supporting facts: the identities and the twice-attained minimum of the filed §6(c), and
  0 ≤ o ≤ 6s.

Global form over F: weight by log N(v)/d and sum over the finite primes. This gives
rad_F(x) + γ̄(W) ≤ ᾱ(W) + β̄(W) + φ(W) + 4 log 6 and δ(W) ≤ 5φ(W) + 12 log 6, where φ(W) is the
weighted sum of f_v. Check: the curve [0, −1, 1, −10, −20] (Cremona 11a1) at 2, 3 and 11, as
filed. Status T1. (a) is a corollary of
`IsGlobalMinimal.dvd_six_of_pow_dvd` over R. Locators: P5/MD/WeierstrassCurveHeightOneSpectrum.lean,
HWMinDiscOrd.lean, IsModelAtDivAt.lean, LogTameCondDivNonneg.lean (not fetchable, see Sources) and
HeightOneSpectrumLog.lean.

**E4. Ultrametric bounds and their sums (filed §9).**

- Local bounds over R as in E3: m + o ≤ max(0, −v(x)) + γ, 3α ≤ max(0, v(x)) + γ and
  2β ≤ max(0, v(x − 1)) + γ.
- Over F, with H = h(x) + γ̄(W):
  - δ(W) + log 1728 ≤ h_fin(x) + γ̄(W);
  - δ(W) ≤ H, 3ᾱ(W) ≤ H and 2β̄(W) ≤ H + log 2;
  - h(j) − log 1728 ≤ h(x);
  - δ(W) + h_∞(j) ≤ H.
- Status T1. Locators: P5/MD/JInvHxdef.lean, WeierstrassCurveHeightOneSpectrum.lean, TwoCubic.lean.

**E5. Szpiro-type bounds over number fields (filed §§11–12).**

- (a) One field at a time. Let 0 < ε < 1/5 and B′ ≥ −(1 + ε) log 2, and suppose
  h(x) ≤ (1 + ε)·rad_F(x) + B′ when c₄c₆ ≠ 0. Then
  ((1 − 5ε)/6)·max(δ(W), h(j) − log 1728) ≤ (1 + ε)(φ(W) + 8) + B′ and
  ((1 − 5ε)/6)·n(W) ≤ (1 + ε)(φ(W) + 9) + B′.
- (b) Under S. Let C : ℕ² → ℕ satisfy S(d, 1/(t+1), C(d, t)) for all d ≥ 1 and all t. Then
  δ(W), h(j) and δ(W) + h_∞(j) are each at most (6 + 1/(m+1))(φ(W) + d_F) + 7·C(d, 36m + 40) + 72,
  for every m, every F of degree d and every W over F with Δ ≠ 0.
- (c) Under N. Let A satisfy N(d, 1/(t+1), A(d, t)) for all d ≥ 1 and all t. Then the same three
  quantities are at most (6 + 1/(m+1))·φ(W) + 7(A(d, 36m + 40) + 12)(1 + D_F).
- (d) Good reduction outside Σ. Under the hypothesis of (c), if W has good reduction outside a
  finite set Σ, then h(j) ≤ (14/d)·Σ_(v∈Σ) log N(v) + 7(A(d, 40) + 12)(1 + D_F).
- (e) Constants and computability. Substituting C₅, C₂ and A₅ gives the published constants. The
  function (d, m) ↦ 7·C₅(d, 36m + 40) + 72 is primitive recursive (Mathlib `Primrec`,
  `Computable₂`), and computability passes from C to the bound.
- Check: the curve [0, −1, 1, −10, −20] over ℚ, as filed.
- Status T1.
- Locators: `statements/SzpiroConjecture.lean` (the published form with C₅ and its
  computability); `statements/SzpiroConjectureSharp.lean` (the forms with C₂ for δ, h(j) and
  δ + h_∞(j)); P5/SA/KeyNumberField.lean, CorollariesCondition.lean, ComputableSzpiroIndex.lean;
  P5/AS/SzpiroIndex.lean; P5/SzpiroConjecture/ExplicitConstants/SzpiroConjectureConstantComputable.lean.

**E6. Period area and the Faltings height (filed §13, corrected).**

- (a) Comparison and lower bound. For an elliptic W over ℂ,
  area(W) = ZLattice.covolume(periodLattice W) ≥ max(abs(c₄)³, abs(c₆)²)^(−1/6). The integrand
  is integrable.
- (b) Over F, h_Fal(E/F) equals the filed ℓ(W) (EllipticCurvePeriods §5.2 together with (a)),
  and 12·h_Fal(E/F) ≤ δ(W) + h_∞(j) + log 1729.
- (c) Under the hypothesis of E5(b),
  h_Fal(E/F) ≤ (1/2 + 1/(m+1))(φ(W) + d_F) + 2·C(d, 3m + 7) + 15. Under that of E5(c),
  h_Fal(E/F) ≤ (1/2 + 1/(m+1))·φ(W) + 2(A(d, 3m + 7) + 12)(1 + D_F).
- Status: the lower bound and the bounds are T1. The comparison area = covolume is to be written
  by the design through the two-to-one map z ↦ ℘(z) − b₂/12 on ℂ/Λ, using Tau Ceti's lattice
  point map and ModularCurvesPartII §1.2. It has no source-development route, and the design may
  give it status T2.
- Locators: P5/MD/TwoCubic.lean; P10/MD/NotLtLeAntisymm.lean, ClosedBallIndicator.lean,
  HComp.lean; `statements/SzpiroConjectureSharp.lean` (the period area and the height built
  from it).

**E7. x³ − y² on minimal pairs (filed §14).**

- (a) Let (x, y) be a minimal pair in the sense of EllipticCurves Layer 8, with xy ≠ 0 and
  x³ ≠ y², and let g = gcd(x³, y²). Then g·rad of the product of x³/g, y²/g and (x³ − y²)/g
  divides abs(x)·abs(y)·T(x, x³ − y²).
- (b) Under Q(ε, K) with 0 < ε < 1/5 and K ≥ 1, M^((1−5ε)/6) ≤ K·T(x, x³ − y²)^(1+ε), where
  M = max(abs(x)³, y², abs(x³ − y²)).
- Check: (496, 20008), as filed. This triage recomputed 327490944 and the factor 4.
- Status T1. Locators: P10/MD/SubNeZeroOneLeIffNeZero.lean (not fetchable, see Sources) and
  WeierstrassCurveHeightOneSpectrum.lean.

**E8. Modified Szpiro over ℚ in terms of T(W) (filed §15).**

For W globally minimal over ℤ with Δ ≠ 0, put T(W) = T(c₄, Δ). Then δ(W) = log abs(Δ) and
φ(W) = log T(W). Put B(ε, K, N) = 6·(K·(36N)^(1+ε))^(1/(2(1−5ε))).

- (a) If u⁴ ∣ c₄ and u⁶ ∣ c₆, then u ∣ 6. This is from `IsGlobalMinimal.dvd_six_of_pow_dvd`.
- (b) Under Q(ε, K) with 0 < ε < 1/5 and K ≥ 1, max(abs(c₄)³, c₆², 1728·abs(Δ)) ≤ B(ε, K, N)¹²
  for every positive N divisible by T(W).
- (c) Under Q(1/(t+1), K(t)) for every t,
  max(abs(c₄)³, c₆², abs(Δ)) ≤ 6¹²·36⁷·max(K(36m + 40), 1)⁷·T(W)^(6 + 1/(m+1)).
- Check: y² = x³ − x, as filed.
- Check: with T(W) ≤ N(W) from E9, (c) reproves Tau Ceti's
  `AbcConjecture.algorithmicModifiedSzpiroConjecture`.
- Status T1. Locators: P10/MD/CRelationKey.lean, OnePosFindGreatest.lean,
  LeOfDvdPosOfDvdOfPos.lean; P10/SzpiroConjecture/LSeriesBounds/SizeRoot.lean;
  P5/AS/SzpiroIndex.lean.

**E9. The algorithmic conductor exponent over ℚ (filed §16, corrected).**

- For a prime p and a Weierstrass equation over ℤ_p (or ℤ_(p)) on which Tate's algorithm stops
  at an additive symbol with m components (`IsTateTerminal`),
  m + 1 ≤ ord_p Δ ≤ m + 1 + ord_p 1728.
- Hence, for W globally minimal over ℤ with Δ ≠ 0, the algorithmic Ogg exponent satisfies:
  f_p = 0 if p ∤ Δ; f_p = 1 if p ∣ Δ and p ∤ c₄; and 2 ≤ f_p ≤ 2 + ord_p 1728 otherwise.
  Therefore T(W) ∣ N(W) ∣ 1728·T(W), where N(W) is the norm of `algorithmicConductor ℤ`.
- Status: the upper bound is T3, with the source's proof in P10/SzpiroConjecture/TamagawaNumbers/
  NonsingularPoints.lean, HcoverHsing2.lean and CorollariesCondition2.lean, and in
  P10/SzpiroConjecture/ConductorCounting/PrimeConditionConductorCondition.lean and
  ExistsComputableNcardCondition.lean. Everything else is T1 from Tau Ceti.
- Check: [0, −1, 1, −10, −20] has N = 11 = T(W). For y² = x³ − x, T(W) = 4, and N(W) = 32 divides
  1728·4 = 6912.
- A bound of the same shape for the ramification-theoretic conductor over any discrete
  valuation ring is classical. It is not needed here: E9 compares nothing with that conductor,
  and the general-DVR form of the upper bound is optional.
- The case p ≥ 5 (f_p = 2 at additive reduction) is also claimed by TameSzpiro §1.2 (#5539);
  see Risks.

**E10. Modified Szpiro with the conductor, and the Faltings height over ℚ (filed §17).**

- Under Q(ε, K) with 0 < ε < 1/5 and K ≥ 1, every globally minimal W with Δ ≠ 0 satisfies
  max(abs(c₄)³, c₆², 1728·abs(Δ)) ≤ B(ε, K, N(W))¹² and
  h_Fal(E/ℚ) ≤ log B(ε, K, T(W)) ≤ log B(ε, K, N(W)).
- At ε = 1/(n+6) and K = K_(n+5) this is the source's published statement over ℚ, with
  B¹² = 6¹²·K^(6(n+6)/(n+1))·(36·N(W))^(6 + 36/(n+1)).
- Status T1, given E6(a), E8 and E9.
- Locators: P10/SzpiroConjecture/ExplicitConstants/SzpiroOverRationals.lean;
  `statements/SzpiroConjecture.lean`; `statements/SzpiroConjectureSharp.lean`.

**E11. The Tamagawa product over ℚ (filed §18, corrected).**

For W globally minimal over ℤ with Δ ≠ 0, let c_p = `tamagawaNumberAt` at p and
tam(W) = `tamagawaProduct`.

- (a) 1 ≤ c_p ≤ max(1, ord_p Δ).
- (b) tam(W) ≤ d(abs(Δ)), the number of divisors.
- (c) d(n) ≤ (2k)^(2^k)·n^(1/k) for k, n ≥ 1, from AnalyticNumberTheoryPartI §3.1c.
- (d) Under Q(ε, K) with 0 < ε < 1/5 and K ≥ 1,
  tam(W) ≤ (2k)^(2^k)·B(ε, K, T(W))^(12/k) ≤ (2k)^(2^k)·B(ε, K, N(W))^(12/k).
- Check: [0, −1, 1, −10, −20] has c₁₁ = 5 ≤ ord₁₁ Δ = 5.
- Status T1 for all parts, (a) from Tau Ceti as in correction 2.
- Locators: P10/SzpiroConjecture/TamagawaNumbers/NonsingularPoints.lean, HcoverHsing2.lean;
  P10/SA/EqZeroOrPosDivisorsZero.lean; P10/MD/LeOfDvdPosOfDvdOfPos.lean;
  `statements/SzpiroConjectureSharp.lean`.

The headline theorems for `Suggested.lean` are E1 (Q ⇒ Q± and S ⇒ N), E2, E5(b), E6(c), E8(b),
E9 and E10. All are statable against the pinned Mathlib and Tau Ceti: `absLogHeight₁`,
`NumberField.discr`, `IsDedekindDomain.HeightOneSpectrum`, `WeierstrassCurve`,
`minimalDiscriminantIdeal`, `algorithmicConductor`, `IsTateTerminal`, `reducedMinimalModel`,
`IsGlobalMinimal`, `tamagawaProduct` and `periodLattice` with `ZLattice.covolume`. The Faltings
height can be stated through the lattice expression, or through the integral definition of
area(W), which is a simple definition.

## Suppliers

All are on main.

- **EllipticCurves**:
  - §4.1: the local minimal discriminant and the reduction predicates;
  - §4.2: E₀;
  - §4.4: Tate's algorithm, the stopping conditions, the reduction symbol, the component count,
    the algorithmic Ogg exponent and the local index;
  - Layer 4.5a: the minimal discriminant ideal, global minimality and semistability;
  - Layer 4.5b: the reduced minimal model over ℚ;
  - Layer 8: the minimal pair, the algorithmic conductor, and the qualitative abc and Szpiro
    statements, used for comparison and Checks.

  These are cited at layer level. The open revision #4629 numbers subsections inside Layers 4.5a,
  4.5b and 8: 4.5a.3 the minimal discriminant ideal, 4.5a.7 semistability, 4.5b.4 the reduced
  minimal equation, 8.1 the minimal pair, 8.4 the Szpiro ratio and the conjectures, 8.5 the
  implications. Sections 4.1, 4.2 and 4.4 are unchanged at #4629 and #5417. Nearly all the cited
  objects are already Tau Ceti declarations (Scope).
- **DiophantineApproximationAndTranscendence** §0.2: the absolute height and its field
  independence.
- **AnalyticNumberTheoryPartI** §3.1c: divisor bounds from local factors.
- **EllipticCurvePeriodsAndModularParametrizations**: §1.1 (the period lattice), §1.4 (the periods
  of ω), §2.3 (the covolume at a complex place), and §§5.1–5.2 (the lattice formulas for the
  Faltings height).
- **ArakelovGeometryAndAbelianHeights**: §2.9 (the Faltings height of an elliptic curve) and §3.1
  (the Faltings height of an abelian variety).
- **ModularCurvesPartII** §1.2: the pointed elliptic uniformization, for the comparison E6(a).
- **Mathlib**: heights on number fields and the product formula, `NumberField.discr`,
  Weierstrass curves and changes of variables, `UniqueFactorizationMonoid.radical`, the Lebesgue
  integral on ℂ, `ZLattice.covolume`, `Primrec` and `Computable₂`.

## Consumers

- **ExplicitConsequencesOfAbcPartII** (target #36893, §§19–28). It imports the heights, radicals,
  the predicates Q, Q±, S, N and P, and the named constants (E1, E2).
- **EffectiveAbcInequalities** (target #37249). It imports Q(ε, K), K_n, K′_n and the towers from
  E1 (filed §2 and Notation), and filed §5(a) for comparison. It proves Q(1/(n+1), K_n)
  conditionally, so the consequences here then hold with the status of its §10.
- **Future number-field abc targets.** PrimeVanishingOverNumberFields (#37351) announces planned
  abc-type inequalities over number fields of fixed degree. They would state S or N.
- **EllipticCurves Layer 8.** Its milestone "abc implies modified Szpiro" (now Tau Ceti's
  qualitative theorem) gains the explicit forms E8 and E10.
- **TameSzpiro** (#5539, open). Its Layer 3 hypothesis ("K bounds every nonzero coprime triple") is
  Q± of E1, and it could cite E1 for the passage from positive to signed triples.

## Sources

- **AAC26.** Levent Alpöge (original) and Andrew V. Sutherland (readable edition), the readable
  edition of the Alpöge–Anonymous–Claude Lean proofs, GitHub AndrewVSutherland/alpoge-anon-claude
  at commit 91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14, 2026. Apache-2.0. Recorded as `author-page`
  (the raw URLs name Sutherland), status `certified`, one manifest key for the whole repository.
- **Files read.** The files read are `statements/SzpiroConjecture.lean`,
  `statements/AbcInequalityRationals.lean`, `statements/AbcInequalityFields.lean`,
  `statements/SzpiroConjectureSharp.lean`, `further/statements/BuchiProblem.lean`,
  `further/statements/ExplicitAbcConsequences.lean`, and 43 of the 45 project files the filed text
  cites under P5 and P10.
- **Two files the service refuses.** P5/MD/LogTameCondDivNonneg.lean and
  P10/MD/SubNeZeroOneLeIffNeZero.lean are refused as "an unrecognised file, not a document", twice
  each. Both exist at the pin. The work is certified under AAC26, so no text is requested. The
  design should read them on the repository page if it needs their routes.
- **The manifest locator is folder-level.** The per-target files are listed under Final targets.
- No other work is needed. Every route is in Mathlib, Tau Ceti, the cited roadmaps, or AAC26 for
  the parts of status T3. The comparison E6(a) is classical and its ingredients are already
  cited by EllipticCurvePeriodsAndModularParametrizations. No bound for the
  ramification-theoretic conductor is cited, since none is used.

## Risks

- **T3 cores.** E2's one-field statement (the descent on non-rational roots of f) and E9's upper
  bound on stopping equations are taken from the source without a written route. They carry the
  difficulty of their sections, and the design must say so in their Status lines.
- **The comparison E6(a).** It needs the two-to-one Weierstrass map and a change of variables
  for the Lebesgue integral. If the design finds the uniformization interface of ModularCurvesPartII
  §1.2 insufficient at the pin, it should keep area(W) as an integral, state the comparison as a
  T2 target, and still state the bounds for h_Fal through it. The alternative, a parallel
  "period-area height", is not acceptable.
- **The Iₙ clause of the normal forms.** The source's Iₙ condition (ord Δ = n and p ∤ c₄) differs
  from Tau Ceti's stopping condition. Agreement of the conductor needs Tau Ceti's invariance of
  Tate's algorithm, and the design must use Tau Ceti's form.
- **Overlap with an open roadmap pull request.** TameSzpiro (#5539, not in the merge order) §1.2
  plans "the algorithmic exponent at additive reduction is 2 when 2 and 3 are units", over any
  discrete valuation ring with perfect residue field. That is the case p ≥ 5 of E9 in greater
  generality. If TameSzpiro merges first, E9 cites it for p ≥ 5 and keeps only p = 2, 3.
  Otherwise E9 owns all primes over ℤ_p, and TameSzpiro's general-DVR statement remains its own.
  The two are not duplicates: TameSzpiro's Layer 3 bound (weights by reduction type at p ≥ 5) and
  E8(b) (T(W), all primes) are different inequalities from the same kind of hypothesis.
- **Renumbering.** EllipticCurves #4629 adds subsection numbers. Citing layers with their names
  survives both heads.
- **Size of the constants.** The towers and D_pol, C_pol are natural-number functions. Statements
  must use them as functions, never evaluate them. Their primitive recursiveness (E5(e)) needs
  only Mathlib's `Primrec` closure.
- **Licence and attribution.** The source is Apache-2.0 Lean code with machine-made identifiers.
  The roadmap restates every definition in its own words, copies no line, and uses none of the
  machine-made names.
