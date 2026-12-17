Verdict: part-ii
Name: ExplicitConsequencesOfAbcPartII
Base: ExplicitConsequencesOfAbc
Owner: none

## Scope

**ExplicitConsequencesOfAbc, Part II: sums of k-full numbers, values of polynomials at consecutive
integers and Büchi sequences, and asymptotic Fermat over number fields of bounded degree.**

The base roadmap ExplicitConsequencesOfAbc (board design DESIGN-ExplicitConsequencesOfAbc, #37411,
submitted) states abc-type inequalities with explicit constants as named predicates (Q, Q±, S, N, P)
and deduces Szpiro-type bounds from them. Its Scope and its "Downstream consumers" section hand the
applications filed here (§§19–28) to this Part II by name. This roadmap continues in the same
direction: it deduces further consequences from the base's predicates, with constants computed from
theirs. Like the base, it never asserts that a predicate holds. Every theorem that uses an abc-type
inequality reads "if the predicate holds with constant C, then … with the constant computed from C".

The unconditional parts are:

- the calculus of k-full numbers and of integers powerful outside a fixed integer;
- the calculus of growth functions and the run bound;
- the local step of filed §21(c): a value powerful outside the discriminant forces a double zero
  at a prime of a number field;
- the chain of implications between run properties (R0) ⇒ (R1) ⇒ (R2) ⇒ (R3) ⇒ (R4), and the passage
  from (R4) to powerful, power and square values and to Büchi sequences;
- the discriminant and height inputs over number fields, the count of elements of bounded height,
  the explicit height gap, and the bound of a radical by heights.

What the roadmap owns, organised by the mathematics the final targets need:

1. **k-full and powerful integers.** k-full positive integers; integers (0 and negatives included)
   powerful outside an integer D; the facts rad(u) ≤ abs(u)^(1/p) for p-full u, and "a square, and
   more generally a value whose prime exponents outside D are all even, is powerful outside D".
2. **Sums of k-full numbers under Q** (filed §19).
3. **Discriminants and heights over number fields.** The bound of the discriminant of a polynomial by
   its Mahler measure. The bound of the discriminant of ℚ(β) by the Mahler measure of β. The bound of
   the discriminant of a field by the heights of a generating set. The count of elements of bounded
   height in a field of degree d. The explicit height gap in bounded degree. The bound of rad_F by
   heights (filed §26, §27 and the discriminant inputs of §22).
4. **Growth functions and the run bound M_C** (filed §20).
5. **Runs of powerful values.** From P(C) to radicals of the values P_J(x), then to values powerful
   outside D, then to Mahler measures, then to the absence of long runs (filed §§21–23).
6. **Powerful, power and square values, and Büchi sequences** (filed §24), and the run bound obtained
   from the predicates (filed §25).
7. **Asymptotic Fermat with coefficients** over number fields of bounded degree, from N (filed §28).

Not owned here, imported by name (never restated):

- **From the base, ExplicitConsequencesOfAbc** (cited by the base design's ids, see the table below):
  - h_fin, the norm sums and rad_F (1.1–1.3);
  - the towers and the constants K_n, K′_n, C₅, A₅ (2.1);
  - Q and Q±, monotonicity, K ≥ 2^(−ε) and Q ⇒ Q± (2.2);
  - S and N, and S(1, ε, C) ⇔ N(1, ε, C) ⇔ Q(ε, e^C) (2.3);
  - P(C) and N_f(x) (3.1);
  - D_pol and C_pol (3.2);
  - the reduction S ⇒ P (3.3).
- **DiophantineApproximationAndTranscendence §0.2–§0.3.** The Mahler measure of an algebraic number
  (Tau Ceti `TauCeti.mahlerMeasure`), log M(x) = deg(x)·h(x)
  (`TauCeti.log_mahlerMeasure_eq_mul_absLogHeight₁`), the comparison of the naive height with M
  (`TauCeti.naiveHeight_le_two_pow_mul_mahlerMeasure`), and the count of algebraic elements of
  bounded degree and naive height (`TauCeti.finite_setOf_naiveHeight_le`, with the bound
  d·(2⌊B⌋ + 1)^(d+1)).
- **Mathlib.** `Polynomial.mahlerMeasure`, `Polynomial.leadingCoeff_le_mahlerMeasure` and
  `Polynomial.mahlerMeasure_mul`; `Polynomial.discr`, `Polynomial.resultant_deriv` and
  `Polynomial.exists_mul_add_mul_eq_C_resultant` (lc·disc = ±Res(p, p′) = U·p + V·p′); separability,
  squarefree decomposition, Gauss's lemma, `IsSquare`, `IsOfFinOrder`, `NumberField.discr`,
  `Height.logHeight₁` (= h_F) and `NumberField.absLogHeight₁` (= h).
- **Tau Ceti.**
  - The discriminant root formula `Polynomial.discr_eq_leadingCoeff_pow_mul_prod_roots_sub_sq`.
  - Hadamard's ℓ¹ bound `Matrix.abs_det_le_prod_sum_abs'`.
  - `Polynomial.norm_discr_le_two_pow_mul_mahlerMeasure_pow_mul_norm_eval_derivative_sq`.
  - The explicit height gap for nonzero algebraic integers of infinite order,
    `TauCeti.NumberField.Units.unitHeightLowerBound_le_logHeight₁_of_isIntegral` (EffectiveBounds).
  - The ineffective gap `TauCeti.exists_pos_forall_le_absLogHeight₁`.
  - `TauCeti.AsymptoticFermat`.

Out of scope:

- The filed "Not in this roadmap" list:
  - integrality and primitive divisors of multiples of a point on an elliptic curve;
  - power-free and squarefree values and gaps between squarefree numbers;
  - the Goormaghtigh-type equation;
  - perfect powers in arithmetic progressions (compare ErdosProgressionPowers);
  - the remaining integer consequences of the source's `ExplicitAbcConsequences.lean`;
  - anything resting on the radical inequality for binary forms (EffectiveRothRidoutAndSubspaceTheorems).
- Proofs of abc-type inequalities (EffectiveAbcInequalities #37249 and later number-field parts).
- Dobrowolski's bounds and Lehmer's problem: ClassicalArithmeticCompletion 6.49 and 6.60.
- The DPRM theorem and the undecidability of Hilbert's tenth problem: LogicAndDefinabilityInNumberTheory
  §§4.15–4.16. In particular the undecidability consequence of a positive answer to Büchi's problem is
  not claimed.
- Asymptotic Fermat over ℤ from Szpiro's conjecture: EllipticCurves Layer 8, Tau Ceti
  `TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat`.

### Corrections to the filed text that the design must make

The filed statement is mathematically sound. This triage recomputed every route and every Check.
The constants of §§19, 20, 25, 26–28 agree with the source's statement files. The corrections below
come from the principle "imported by name, never planned again", and from the organisation.

1. **The count of elements of bounded height (filed §26(b)) is not T3; it is a corollary of the
   library.** For t in a number field F of degree d with h_F(t) ≤ J, the degree e of t is at most d,
   M(t) = exp(e·h(t)) ≤ e^J and the naive height is at most 2^d·e^J (DiophantineApproximation
   AndTranscendence §0.2). Tau Ceti's count `TauCeti.finite_setOf_naiveHeight_le` (§0.3) then gives
   at most B_TC(d, J) = d·(2⌊2^d·e^J⌋ + 1)^(d+1) such t. Since e^J ≤ 9^(dJ) and 3^J ≥ 1, B_TC ≤ B(d, J).
   - The design states the count with B_TC, derives the source's B as a corollary, and marks both T1.
   - It must not plan a second Northcott count.
   - Check: B_TC(2, 0) = 1458 = B(2, 0), and B_TC(1, 1) = 121 ≤ B(1, 1) = 4107.
2. **The height gap (filed §27(a)) already exists in the library in explicit and ineffective form.**
   - Tau Ceti `TauCeti.NumberField.Units.unitHeightLowerBound_le_logHeight₁_of_isIntegral` proves an
     explicit gap for nonzero algebraic integers of infinite order. It uses the same pigeonhole on
     powers, from the count `TauCeti.finite_setOf_isIntegral_house_le`.
   - At a non-integral x one has h(x) ≥ h_fin(x) ≥ (log 2)/[F:ℚ].
   - `TauCeti.exists_pos_forall_le_absLogHeight₁` is the ineffective gap.
   - ClassicalArithmeticCompletion 6.49 (house > 1 + 1/(4ed²)) and 6.60 (Dobrowolski) give far sharper
     explicit gaps.

   §27(a) stays a T1 lemma, because it yields the constant g_B of the source's published §28(c). But
   the design must cite these, and must not present g_B as the library's height gap. §28(a) already
   takes the gap g as a hypothesis, so a sharper gap gives a smaller C_F(d) by substitution.
3. **The discriminant inputs of §22 and §26(a) are one piece of mathematics. Place it once, below
   both consumers.** The filed text leaves "upper bounds for log abs(disc p) and for d_F linear in
   log 𝓜(p)" to the source (§22, T2), and states §26(a) separately in Layer 7 (T3). Both come from:
   - (i) log abs(disc q) ≤ 2e·log e + (2e − 2)·log 𝓜(q) for q ∈ ℤ[X] of degree e. This is T1 from the
     root formula, Mathlib `Matrix.det_vandermonde` and the ℓ¹ Hadamard bound. Mahler's ℓ² form,
     with e·log e, is optional.
   - (ii) for q primitive irreducible with root β, leading coefficient a and F = ℚ(β): the monic
     minimal polynomial of aβ is a^(e−1)·q(X/a), with discriminant a^((e−1)(e−2))·disc(q). The order
     ℤ[aβ] has full rank in 𝒪_F (Mathlib `Algebra.discr_mul_isIntegral_mem_adjoin`, `NumberField.discr`),
     so D_F ≤ (e − 1)(e − 2)·log abs(a) + log abs(disc q). With (i) and log 𝓜(q) = e·h(β), this gives
     d_F ≤ e(e − 1)·h(β) + 2·log e.

   With log 𝓜(p) ≤ r·h(β) for β a root of largest height (Mathlib `mahlerMeasure_mul`, Gauss's lemma),
   the right side of (R2) in §22 has coefficient at most 3r² in h(β). This is far below
   J/2 − 2 = 3r³(r + 1) + 1. So the route of §22 can be completed from the library, and the design
   should aim for T1 there, writing the absorption into G′. (R3) does not depend on J.

   §26(a) (D_F ≤ c_disc(d)·J for a generating set Σ) follows the same pattern: reduce to finitely
   many generators, take a primitive element with small integer coefficients, then apply (i)–(ii).
   It may stay T3 if the design does not reach c_disc(d) exactly; its statement is exact as filed.
   Note that (ii) at Σ = {β} is sharper than §26(a) and is the form §22 needs: c_disc(d) ≈ 2d⁶ would
   exceed J/2 − 2.
4. **Asymptotic Fermat over ℚ is a Check through `TauCeti.AsymptoticFermat`, not a new predicate.**
   §28(b) at d = 1 gives FermatLastTheoremFor n (Mathlib) for every n ≥ C_F(1), since the roots of
   unity in ℚ are ±1. N(1, 1, A) ⇔ Q(1, e^A) by base 2.3(e), §26(a) in degree 1 holds with c(1) = 0
   (D_ℚ = 0), and g(1) = 2 is a gap over ℚ (h ≥ log 2 off {0, ±1}). So under Q(1, K) Tau Ceti's
   `TauCeti.AsymptoticFermat` holds with an explicit N. The design states this Check against the
   existing definition and defines no second "asymptotic Fermat" over ℤ. Over a field of degree d ≥ 2
   the conclusion is genuinely weaker than Mathlib's `FermatLastTheoremWith F n`, because roots of
   unity give solutions: x⁷ + y⁷ = 1 in ℚ(√−3).
5. **Citations of the base.** The filed text cites the base by filed sub-letters (§1(a)–(d), §2(b),
   §5(a), §5(d)). The base design's table "Numbering used by the consumers" maps §1 only to 1.1–1.3 as
   a whole, so the design must cite the base's design ids, as below. The base README's consumer line
   also says that this Part II uses its 6.2–6.4. It does not: nothing here uses the Szpiro-type
   bounds. That line should be corrected in the base.
6. **The definability sentence of §24(f)** ("for a fixed M they describe the graphs of squaring and of
   multiplication by existential formulas …") is a remark, not a target. It stays prose unless the
   design states it with an explicit formalism (Mathlib's `FirstOrder` languages). It never becomes a
   claim of undecidability, which would need LogicAndDefinabilityInNumberTheory §4.16.
7. **Names.** The words "admissible" and "lifts" (§20) are generic, and the base already uses
   "admissible" informally in 3.3. Give the growth-function notions a qualified name (for example
   "run-admissible"). k-full, "powerful outside D", "Büchi sequence" and "run bound" clash with
   nothing in Mathlib, Tau Ceti or the roadmaps; none of them exists there.

| Filed citation of the base in #36893 | Base design id |
| --- | --- |
| §1(a), h independent of the field | Conventions; DiophantineApproximationAndTranscendence §0.2 |
| §1(b), height calculus | 1.1(c) |
| §1(c), Σ_v max(0, ord_v y)·log N(v) = d·h_fin(1/y) ≤ d·h(y) | 1.2(b), with h_fin of 1.1(a) |
| §1(d), Σ_v ord_v(m)·log N(v) = d·log abs(m) | 1.2(a) |
| rad_F | 1.3 |
| §2, Q, K_n, K′_n, towers; §2(b), K ≥ 2^(−ε) | 2.1, 2.2; 2.2(b) |
| Q(1/10, K₉) ⇒ Q(1/10, K′₉) | 2.1(b) with 2.2(a) |
| §3, S, N, C₅, A₅ | 2.1, 2.3 |
| §4, P(C) and N_f | 3.1 |
| §5(a), Q ⇒ Q± | 2.2(c) |
| §5(d), S ⇒ P with D_pol, C_pol | 3.2, 3.3 |

## Final targets

Notation as in the base (Conventions and Layer 1):
- h = `NumberField.absLogHeight₁`, h_F = `Height.logHeight₁` = d·h on F of degree d;
- D_F = log abs(disc F) and d_F = D_F/d;
- 𝓜 = Mathlib's polynomial Mahler measure;
- P_J = ∏_(0 ≤ i < J)(X − i);
- G^[k] is the k-fold iterate.

Status words T1/T2/T3 as filed.

Locators are files of the readable edition AAC26 at the pinned commit:
- P5 = projects/05-szpiro-fueter-polya-faltings-cosets/src/P;
- CSV = DiophantineApplications/ConsecutiveSquareValues;
- NFB = DiophantineApplications/EffectiveNumberFieldBounds;
- IC = ExplicitAbcCorollaries/IntegerCorollaries;
- DC = SzpiroConjecture/DiophantineCorollaries;
- CRH = DiophantineApplications/CrossRatioHeights;
- FS = further/statements;
- FC = further/formal-conjectures.

Target ids P19–P28 follow the filed section numbers.

**P19. Sums of k-full numbers (filed §19).**

- (a) Suppose Q(ε, K) holds with ε > 0. Let A, B, C, u, v, w be nonzero integers with gcd(u, v, w) = 1
  and Au + Bv = Cw, and let p, q, r ≥ 1 with abs(u) p-full, abs(v) q-full and abs(w) r-full. Put
  X = max(abs(Au), abs(Bv), abs(Cw)). Then X^(1 − (1+ε)(1/p + 1/q + 1/r)) ≤ K·abs(ABC)^(2+ε).
- (b) Under Q(1/10, K), every n ≥ 1 with n and n + 2 both 3-full satisfies n ≤ (5K)⁴.
- (c) Under Q(1/10, K), every powerful n ≥ 1 with a 3-full m such that abs(m − n) = 1 satisfies
  n ≤ (K + 1)^14.
- Checks:
  - the exponents 767/3000 > 1/4 and 217/3000 > 1/14;
  - n = 9, m = 8: K ≥ 9/6^1.1 ≈ 1.25, and (a) asks 9^(217/3000) ≈ 1.17 ≤ K;
  - the source's published constants (5·K′₉)⁴ and (K′₉ + 1)^14, with K′₉ = T₃(504). They follow from
    Q(1/10, K₉) by base 2.1(b) and 2.2(a). The bounds with K₉ = T₃(198) itself are smaller.
- Status T1. The route through Q± (base 2.2(c)) is complete. The auxiliary exponent 100 is the
  filer's.
- Locators:
  - FS/ExplicitAbcConsequences.lean (the published bounds);
  - P5/IC/PrimeConditionCondition.lean, PowStrictBound.lean, ArithmeticExplicitInequalities2.lean,
    CastNonnegLeTrans.lean, NatAbsNatCast.lean;
  - P5/ExplicitAbcCorollaries/PrimrecConstants/ComputableGt.lean;
  - P5/DiophantineApplications/AbcStatementSettings/QualitativeNaturalAbcPrimeCondition.lean;
  - P5/AbcPolynomialMethod/TowerConstants/AbcStatementTower.lean.

**P20. Growth functions and the run bound (filed §20).**

Definitions:
- G : ℕ → ℕ is run-admissible if it is monotone and G(b) ≥ (b+2)^(b+2).
- G′ lifts G if G is run-admissible and G′ ≥ G^[99] pointwise.
- For C : ℕ⁴ → ℕ, step_C(b) = (b+2)^(b+2) + (b+1)·Σ_(e,H,d,n ≤ b) C(e, H, d, n).
- L_j = step_C^[99^j], and M_C = L₅ is the run bound.

Theorems:
- (a) step_C is run-admissible.
- (b) For run-admissible G: b ≤ G(b); G^[k] is run-admissible for k ≥ 1; G^[i] ≤ G^[j] for i ≤ j; and
  any G′ lifting G satisfies G′ ≥ G^[2] ≥ G.
- (c) L_j lifts L_i for i < j. M_C is monotone and M_C(r) ≥ (r+2)^(r+2) ≥ r + 1.

Status T1. Locators: FS/BuchiProblem.lean (step_C and M_C exactly as defined there);
P5/EffectiveFaltingsCosets/EffectiveSpecialisation/Bounded.lean; P5/CSV/NaiveHeightLE.lean;
P5/NFB/CorollariesCondition3.lean.

**P21. From radicals of polynomial values to values powerful outside D (filed §21).**

The three properties (R0)_G, (R1)_G and (R2)_G are as filed:
- (R0) is the instance of P at H = n = g, with constant G(g).
- (R1) concerns P_J for J ≤ g.
- (R2): for all g and J ≤ g, every number field F of degree ≤ g, every p ∈ ℤ[X], every root x ∈ F of
  p and every nonzero integer D divisible by lc(p)·disc(p): if p(i) is nonzero and powerful outside D
  for every i < J, then (J/2 − 2)·h(x) ≤ log abs(D) + d_F + G(g).

Theorems:
- (a) P(C) and G ≥ step_C give (R0)_G.
- (b) (R0)_G and G′ lifting G give (R1)_G′.
- (c) (R1)_G and G′ lifting G give (R2)_G′.
- The local step is unconditional and is a theorem of its own. Let v be a finite prime of F above
  ℓ ∤ D and i an integer with p(i) ≠ 0 powerful outside D.
  - If x is not v-integral, then v divides lc(p).
  - If x is v-integral and ord_v(x − i) ≥ 1, then ord_v(x − i) ≥ 2. Hence p′(x) is a v-unit, by
    lc·disc = U·p + V·p′, and Taylor's formula at x excludes ord_v(x − i) = 1.

Status T1. The route of the local step is the filer's. The bound
N_(P_J)(x) ≤ log abs(D) + Σ_(i<J) h(x − i)/2 uses base 1.2(a), (b). Locators: P5/CSV/NaiveHeightLE.lean,
MaxIterateOne.lean, FinrankHcount.lean, RangeMemRange.lean, ValuationValuationLeOne.lean,
CorollariesCondition2.lean, SquareValueTests.lean.

**P22. A bound on Mahler measures (filed §22).**

- (R3)_G: for every r, every primitive p ∈ ℤ[X] with deg p ≤ r and disc(p) ≠ 0, and every nonzero
  integer c dividing r!: if p(i) is nonzero and powerful outside c·lc(p)·disc(p) for every i < G(r),
  then 𝓜(p) ≤ G(r).
- Theorem: (R2)_G and G′ lifting G give (R3)_G′.
- Status: filed T2. With P26(i)–(ii) the design should make it T1 (correction 3). The constant J of
  the route is the design's choice.
- Locators: P5/CSV/LiftCondition2.lean, CastRingHomMinpoly.lean, CastRingHomMahlerMeasure.lean,
  HboundIsIntegral.lean, SquareValueTests.lean.

**P23. No long run (filed §23).**

- (R4)_G: for every r, every primitive p ∈ ℤ[X] with 1 ≤ deg p ≤ r and disc(p) ≠ 0, and every nonzero
  integer c dividing r!, the values p(i), i < G(r), are not all "zero or powerful outside
  c·lc(p)·disc(p)".
- Theorem: (R3)_G and G′ lifting G give (R4)_G′.
- Status T1. The route translates p into a root-free block and uses 𝓜 ≥ abs(z) for every root z; the
  translates at j = 0 and j = 2B + 1 suffice.
- Locators: P5/CSV/HdiscAddBound.lean, SquareValueTests.lean.

**P24. Powerful, power and square values; Büchi sequences (filed §24).** Let G satisfy (R4)_G.

- (a) For r ≥ 1, a monic f ∈ ℤ[X] of degree r, separable over ℚ, does not take powerful values (0
  counts) at all of 0, …, G(r) − 1.
- (b) For M ≥ G(2), every x : ℕ → ℤ with x(i+2)² − 2x(i+1)² + x(i)² = 2 for i + 2 < M has
  x(i)² = (i + c)² for all i < M and some c ∈ ℤ. In particular, if G(2) ≥ 2 and (x + i)² + a is a
  square for all i < G(2), then a = 0.
- (c) For r ≥ 2, a monic f ∈ ℤ[X] of degree r whose values at i < G(r) are r-th powers of integers is
  (X + c)^r.
- (d) If G′ ≥ G and G′(r) ≥ r + 1, then:
  - a separable f ∈ ℚ[X] of degree r ≥ 1 does not take square values in ℚ at all i < G′(r);
  - for a separable cubic g and a, b ∈ ℚ with b ≠ 0, the values g(a + bi), i < G′(3), are not all
    squares.
- (e) If M is monotone and satisfies the first assertion of (d), then an f ∈ ℚ[X] of degree ≤ r that
  is not a square in ℚ[X] does not take square values at all of 0, …, (r+1)(M(r) + 1) − 1.
- (f) Büchi sequences of length M ≥ 2 for x are as filed. For M ≥ max(G(2), 2):
  - y = x² iff some Büchi sequence u for x has u(0) = y;
  - xy = z iff there are Büchi sequences u, v, w for x + y, x and y with u(0) = v(0) + w(0) + 2z.
- Checks: 6², 23², 32², 39² (second differences 2, not of the form (i + c)²), so G(2) ≥ 5; the
  quadratic is X² + 492X + 36.
- The second form of (b) is the Formal Conjectures statement of Büchi's problem. The source bridges
  it in FC/BuchiBridge.lean, where "sorry" occurs only in a comment describing the bridged statement.
- Status T1. The routes of (c) and (d) are the filer's; the route of (f) is the source's.
- Locators:
  - FS/PowerfulValues.lean, MonicPowerValues.lean, SeparableSquareValues.lean,
    CubicSquareProgressions.lean, SquareValues.lean, BuchiSquaringDefinable.lean,
    BuchiMultiplicationDefinable.lean;
  - FC/BuchiBridge.lean;
  - P5/CSV/Corollaries.lean, EqOrLtCoeff.lean, InjectiveAlgebraMap.lean, HpPrime.lean,
    SeparableEvalComp.lean, AddGt.lean, SquareValueTests.lean;
  - P5/DC/BuchiDefinesSquaring.lean, MaxCondition2.lean, LeRfl.lean.

**P25. The run bound from the predicates (filed §25).**

- (a) If P(C) holds, then (R4) holds for every L_j with j ≥ 4, and every conclusion of P24 holds with
  G = M_C. For P24(d) take G = L₄ and G′ = L₅; for P24(e) take M = L₅.
- (b) If S(d, 1/(t+1), C₅(d, t)) holds for all d ≥ 1 and t, then P(C) holds with
  C(e, H, d, n) = C₅(d, D_pol(e, H, n)) + C_pol(e, H, n) (base 3.3). So (a) applies to that C, which is
  the source's constant: `valueRunBound polyValueAbcConstant` in the statement files.
- Status: T1 given P22, and, for (b), given the base's one-field statement of 3.3 (T3).
- Locators: FS/BuchiProblem.lean, PowerfulValues.lean, MonicPowerValues.lean,
  SeparableSquareValues.lean, CubicSquareProgressions.lean, SquareValues.lean;
  P5/NFB/ComputableJump.lean, CorollariesCondition3.lean.

**P26. Discriminants and heights; elements of bounded height (filed §26 and the inputs of §22).**

- (i) For q ∈ ℤ[X] of degree e ≥ 1: log abs(disc q) ≤ 2e·log e + (2e − 2)·log 𝓜(q). Status T1, from
  the library (correction 3).
- (ii) For q primitive irreducible of degree e with leading coefficient a, root β and F = ℚ(β):
  D_F ≤ (e − 1)(e − 2)·log abs(a) + log abs(disc q). Hence d_F ≤ e(e − 1)·h(β) + 2·log e. Status T1.
- (a) For every number field F of degree d, every subset Σ generating F over ℚ and every real J ≥ 1
  with h_F(t) ≤ J on Σ: D_F ≤ c_disc(d)·J, where c_disc(d) = 2d²(d⁴ + d² + d) + d². Status: T3 as
  filed, or T2 with the route of correction 3. Check: ℚ(i), Σ = {i}, J = 1 gives log 4 ≤ 180.
- (b) For every number field F of degree d and J ∈ ℕ:
  #{t ∈ F : h_F(t) ≤ J} ≤ d·(2⌊2^d·e^J⌋ + 1)^(d+1) ≤ B(d, J) = 3^J·d·(2^(d+1)·9^(dJ) + 1)^(d+1).
  Status T1 (correction 1). Checks: ℚ with J = 1 gives seven elements; ℚ(i) with J = 0 gives five.
- Locators:
  - FS/AsymptoticFermatCoefficients.lean (c_disc and B);
  - P5/CRH/MvPolynomialNumberFieldCondition.lean, ArithmeticExplicitInequalities.lean,
    ComputableRange.lean, HTcardExistsNatLeMulHeight.lean;
  - P5/DC/CorollariesCondition2.lean, ComputableCondition.lean, LogHeightIcc.lean.

**P27. A height gap and a radical bound (filed §27).**

- (a) If B bounds the counts of P26(b), then h(x) ≥ 1/g_B(d) for every nonzero x of infinite order in
  a field of degree ≤ d, where g_B(d) = (d+1)·(Σ_(e ≤ d) B(e, 1) + 1).
- (b) For x ∈ F ∖ {0, 1} and a finite set s of nonzero elements of F, such that every prime at which
  x or x − 1 is not a unit is one at which some z ∈ s is not a unit: rad_F(x) ≤ 2·Σ_(z∈s) h(z).
- Check: x = 4, s = {2, 3} over ℚ gives log 6 ≤ 2·log 6.
- Status T1 for both. The design states (a) against the library's gaps (correction 2).
- Locators: P5/DC/CorollariesCondition2.lean, CorollariesCondition5.lean, ComputableCondition.lean;
  P5/CRH/MvPolynomialNumberFieldCondition.lean.

**P28. Asymptotic Fermat with coefficients over fields of bounded degree (filed §28).**

- (a) Let d ≥ 1, and let A(e), c(e) ≥ 0 (0 ≤ e ≤ d) be such that N(e, 1, A(e)) holds and P26(a) holds
  with c(e) in place of c_disc(e), for 1 ≤ e ≤ d. Let g(d) > 0 be a height gap in degree ≤ d. Put
  S_d = Σ_(e≤d)(A(e) + c(e)), R_d = 2(5 + S_d + S_d²·d) and C_F(d) = R_d·g(d) + R_d + 1. Then for every
  number field F with [F:ℚ] ≤ d, all a, b ∈ F with ab ≠ 0, all x, y ∈ F and all
  n ≥ C_F(d)·(1 + h(a) + h(b)): if a·xⁿ + b·yⁿ = 1, then xy = 0 or x and y are both roots of unity.
- (b) The case a = b = 1, with n ≥ C_F(d).
- (c) If N(e, 1, A₅(e, 0)) holds for every e ≥ 1, with A₅(e, 0) = T₂(5000·2^e), then (a) and (b) hold
  with A(e) = T₂(5000·2^e), c = c_disc and g = g_B. This is the source's published constant.
- Checks:
  - in ℚ(√−3), x = (1 + √−3)/2 and y = (1 − √−3)/2 have x⁷ + y⁷ = 1 and are roots of unity;
  - over ℚ, (3/5)² + (4/5)² = 1 has n = 2;
  - at d = 1, under Q(1, K), Tau Ceti's `TauCeti.AsymptoticFermat` holds with an explicit N
    (correction 4).
- Status: T1 for (a) and (b). (c) is T1 given P26(a).
- Locators: FS/AsymptoticFermatCoefficients.lean, AsymptoticFermat.lean; P5/DC/CastNonneg.lean,
  CorollariesCondition2.lean, IccFilter2.lean, ComputableCondition.lean;
  P5/DiophantineApplications/ExplicitConsequences/MultiplesSquaresAndPowers.lean.

**Headlines for `Suggested.lean`:** P19(a)–(c), the local step of P21, P23 (as "(R3) ⇒ (R4)"),
P24(b) and (f), P25(a), P26(b) and P28(a)–(b).

All are statable against the pinned Mathlib and Tau Ceti: `Polynomial.discr`,
`Polynomial.mahlerMeasure` of the image in ℂ[X], `IsSquare`, `Nat.iterate`, `NumberField.discr`,
`Height.logHeight₁`, `NumberField.absLogHeight₁`, `IsOfFinOrder` and
`IntermediateField.adjoin`, and "powerful outside D" as a simple definition.

The base's predicates Q, S, N and P are not yet Lean declarations anywhere (the base is a design). If
the base's `Suggested.lean` is not importable, `Suggested.lean` here must restate them as simple
definitions identical to the base's and say so (see Risks).

## Suppliers

- **ExplicitConsequencesOfAbc** (board design DESIGN-ExplicitConsequencesOfAbc, #37411, submitted;
  ahead of this roadmap in the merge order once its pull request opens). Used: 1.1–1.3 (heights, norm
  sums, rad_F), 2.1 (towers, K_n, K′_n, C₅, A₅), 2.2(a)–(c) (Q, monotonicity, K ≥ 2^(−ε), Q ⇒ Q±),
  2.3 (S, N, and 2.3(e) for the Check of P28), 3.1 (P, N_f), 3.2–3.3 (D_pol, C_pol, S ⇒ P).
- **DiophantineApproximationAndTranscendence** (main) §0.2 (the Mahler measure of an algebraic
  number, log M = deg·h, naive height ≤ 2^d·M, Kronecker) and §0.3 (the count of bounded naive
  height, Northcott). These are used in P22, P26 and P27.
- **ClassicalArithmeticCompletion** (main) 6.49 and 6.60. Optional: a sharper explicit height gap
  for P28. Otherwise they are for comparison in P27(a).
- **Tau Ceti and Mathlib** as listed under Scope. In particular the EffectiveBounds unit height gap
  and Tau Ceti's discriminant and Hadamard lemmas.
- For comparison only:
  - EllipticCurves Layer 8 and `TauCeti.AsymptoticFermat` (P28 Check);
  - LogicAndDefinabilityInNumberTheory §§4.15–4.16 (P24(f) remark);
  - EffectiveAbcInequalities (#37249). Its §10, Q(1/(n+1), K_n), makes P19 hold with K₉.

## Consumers

No roadmap on main or in an open pull request cites these statements. Likely consumers:

- **Roadmaps that prove S or N over number fields of fixed degree.** PrimeVanishingOverNumberFields
  and its part II (#37351, #37352) announce abc-type inequalities over number fields. They obtain
  P25 and P28 unconditionally by substituting their constants.
- **A roadmap combining EffectiveAbcInequalities with this one**, for unconditional P19.
- **A future roadmap on Büchi's problem and diagonal quadratic forms.** It would join P24(f) with
  LogicAndDefinabilityInNumberTheory §4.16.

The base ExplicitConsequencesOfAbc is a supplier only: it does not cite this Part II except in its
consumer list.

## Sources

- **AAC26.** Levent Alpöge (original release) and Andrew V. Sutherland (readable edition), the
  readable edition of the Alpöge–Anonymous–Claude Lean proofs. GitHub repository
  AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14 (still the
  head on 2026-12-17), Apache-2.0.
  - Recorded as `author-page` (the raw URLs name Sutherland), status `certified`.
  - This is the same key and work as the base's manifest entry, with one key for the whole
    repository.
  - The manifest locator is folder-level. The per-target file names are under Final targets.
- **What was read.** All 55 files the filed text cites were read through the sources service at the
  pinned commit:
  - 43 under P5;
  - 11 in further/statements;
  - FC/BuchiBridge.lean.

  All exist. None contains a sorry or an axiom (BuchiBridge mentions "sorry'd" in a comment only).
  The statement files state the published results without proof, by design.
- **No other published work** is needed by the filed statements. The routes proposed in
  corrections 1–3 use only Mathlib, Tau Ceti and the roadmaps above.
  - Mahler's discriminant inequality (K. Mahler, Michigan Math. J. 11 (1964), Theorem 1) is optional:
    the ℓ¹ Hadamard bound suffices. The sources service found no PDF on its Project Euclid landing
    page, so it is not recorded and not requested.
  - A design that wants the ℓ² constant may ask for it.

## Risks

- **The base is a design under review, not a merged roadmap.** Its ids (1.1–3.3) may move in review,
  and this Part II must follow its pull request. Its 3.3 one-field statement is T3, so P25(b) inherits
  that status.
- **Suggested.lean and the base's definitions.** Until the base's predicates exist as declarations,
  the headline theorems need Q, S, N and P restated as simple definitions here. The restatement must
  match the base's exactly (same quantifiers, natural-valued constants, d ≥ 1, h = `absLogHeight₁`) to
  avoid a second, subtly different predicate.
- **P22.** The filed route leaves the discriminant bounds and the absorption to the source. Correction
  3 shows that the library suffices, but the absorption into G′ is unwritten arithmetic with tower-type
  functions. A careless J breaks it. Through Tau Ceti's derivative form of the discriminant bound,
  the exponent of 𝓜 is about 4d − 6 instead of 2d − 2, and needs a larger J.
- **P26(a).** The exact constant c_disc(d) is the source's. A route through a primitive element with
  small coefficients may give another constant; then (a) stays T3, while (i)–(ii) carry §22.
- **The source is a machine-written, unrefereed Lean development.** Its statements were checked
  against its own statement files, and every Check was recomputed here. Its identifiers are
  machine-made and must not be reused.
- **No foundations above the library are missing.** Everything needed (Mahler measure, polynomial
  discriminants and resultants, number field discriminants, heights, Northcott counts, iterates) is in
  Mathlib or Tau Ceti.
