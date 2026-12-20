Verdict: design
Name: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions
Base: none
Owner: none

## Scope

This roadmap links two things for an elliptic curve E over ℚ:

- tent-weighted sums over prime powers of the normalised Frobenius traces of E;
- the location of the zeros of the completed L-function Λ(E, s), in the normalisation in which
  the functional equation exchanges s and 2 − s, so that the critical line is Re s = 1.

It also links the corresponding sums to the zeros of the completed L-functions of the symmetric
powers of E. The source is one public, machine-written manuscript of the OpenAI Math Release
collection (OAI26RHE, December 19, 2026 edition) and the collection's Lean library (OAI26lib).

The roadmap proves no unconditional statement about zeros. The manuscript's bound for tent sums
(the joint, T5) is stated exactly, with status T3 ("manuscript only") and with its named
inputs. Everything above it is stated given it. T7 shows that, given modularity, the joint is
*equivalent* to the statement on zeros. So the joint is not a weaker input than the conclusion;
it carries the whole difficulty. The README must say this in its Summary.

What the roadmap owns. No section of the tree states any of these; the searches are listed in
the report.

1. The Euler product and the logarithmic derivative of Mathlib's `WeierstrassCurve.LSeries`, over
   every number field (T1). EllipticCurveModularity R29.6 owns only the summability of the
   coefficients.
2. The formal library's notions, stated exactly: L-function of E, completion, the formal
   statement on zeros Z(E) and the existence statement. Also their uniqueness lemmas (T2).
3. The predicate P(E), "every zero of Λ(E, ·) has real part 1", with its bridge to Z(E) and to the
   nearest predicates of the tree (T3).
4. A general criterion: tent sums of subexponential growth exclude zeros and poles of the function
   whose logarithmic derivative they transform (T4).
5. The joint (J_E) and its symmetric-power form (J_{E,m}), stated exactly with status T3 (T5).
6. The deduction of Z(E) and P(E) from bounded tent sums, with a zero-free form over number fields
   (T6).
7. The explicit formula for ramp and tent sums under P(E): the weighted count of prime powers, the
   converse (P(E) gives bounded tent sums for every width), and the equivalence of P(E) with
   (J_E) given modularity (T7).
8. The symmetric powers: every zero of the completed L-function of Sym^m E (as defined in
   ModularityAndLanglandsExtensions §4.17) lies on Re s = (m + 1)/2, given its continuation and
   functional equation and given (J_{E,m}) (T8).

Generality decisions. Each states the general target; the filed special case becomes a Check.

- **G1. Base field.** Mathlib defines `WeierstrassCurve.LFunction` and `WeierstrassCurve.LSeries`
  over every number field, with local factors at the completions at all maximal ideals.
  EllipticCurveModularity R29.6 proves summability on Re s > 3/2 over every number field. So the
  Euler product, the weights b(𝔭^j) and the logarithmic derivative (T1) are stated over every
  number field K. The filed form uses rational primes and local polynomials over ℚ_p. It is the
  case K = ℚ, read through R29.4's completion-to-ℚ_p transport (T1(d)). The zero-free consequence
  of bounded tent sums (T6(c)) is also stated over every K. P(E) and Z(E) stay over ℚ. The tree's
  completed function (R29.6), the formal statement and the manuscript's joint are all over ℚ only.
- **G2. The criterion.** The filed criterion (§4) has real coefficients bounded on the rational
  prime powers and asks that T be bounded. T4 instead takes:
  - complex coefficients, bounded, on the prime powers of any number field;
  - the weaker growth hypothesis that T(d)·e^(−εd) is integrable on (0, ∞) for every ε > 0.

  Polynomial growth (the formal library's nearest object, filed §7) therefore suffices. The bound
  must still be two-sided (Check of T4).
- **G3. Symmetric powers.** The manuscript's main theorem is for every m ≥ 1 (OAI26RHE Theorem 1.3
  and Theorem 11.17). The tree defines Λ(Sym^m E, s) (ModularityAndLanglandsExtensions §4.17)
  and states nothing on its zeros. So the filed §9(a), "without formal counterpart, no status",
  becomes the stated target T8. It is given the continuation and functional equation, which have
  owners in the tree for m = 1 and for E without complex multiplication, and given (J_{E,m}).
- **G4. The converse.** The filed §8 (weighted count, status T2) is extended. Given modularity
  with its newform and P(E), the tent sums are bounded for every width; the manuscript states this
  in rectangle form, OAI26RHE Lemma 11.13, (11.9). So, given modularity, P(E), (J_E) and
  boundedness at one width are equivalent (T7(d)). The general form is stated for entire
  completed functions of order at most one with bounded normalised log-derivative coefficients.
  This is the setting of Suz22 (the extended Selberg class) and of Mes86 §I.2. The elliptic case
  and the symmetric-power quotients of T8 are its instances.
- **G5. Width.** The criterion needs h ≤ log 2: no tent may reach d < 0. The converse holds for
  every h > 0. Both are kept, each with its Check.

Not in scope:

- **Filed §3(d) and §7.** These cover the library's own modularity statement "Mod"; its route to
  Z(E) through the rank argument; its effective count of primes; its environments and cell tests;
  and its polynomial-growth bound for a truncated sum. They belong to the rank argument of the open
  target `TARGET-RankAndOrderOfVanishingForRationalEllipticCurves` (#40270): its §4(b) states
  Mod, its §5 the effective count, and its §6 the arithmetic conjunction, including the step from
  its radial clause to Z(E). That target consumes this one (it cites the filed §§1–3), so this
  roadmap cannot cite it. The README may mention the library's route in prose, without a Needs
  entry.
- **Filed §9(b).** The manuscript's central multiplicity statement (OAI26RHE Theorem 11.4) and
  its uniform Gaussian-clipping estimates (Theorem 12.3) are estimates on the rank side. They are
  not stated.
- **The manuscript's proof of the joint** (its chapters 2–11): not restated.
- **The extended Riemann hypothesis, Sato–Tate equidistribution, modularity and symmetric power
  functoriality.** These are named hypotheses, each with its owner in the tree.

Map from the filed sections (board issue #40269) to the targets:

| Filed | Target | Change |
| --- | --- | --- |
| §1(a)–(c) | T1 | over every number field; the ℚ_p reading is T1(d) |
| §2 | T2 | unchanged |
| §3(a)–(c) | T3 | unchanged |
| §3(d) | none | rank side, consumer #40270 §4(b) |
| §4 | T4 | complex coefficients, number fields, subexponential growth |
| §5 | T5 | adds the symmetric-power form (J_{E,m}) |
| §6 | T6 | adds the number-field form T6(c) |
| §7 | none | rank side, consumer #40270 §§5–6 |
| §8 | T7 | adds finite order, the converse and the equivalence |
| §9(a) | T8 | promoted from a record to a target |
| §9(b) | none | rank-side estimates |

The consumer target #40270 cites the filed §§1(a)–(c), 2(a)–(c), 2(i) and 3(a)–(b). The design
should keep these statements as Layer 1 under section numbers 1–3, so that those citations still
resolve. If it renumbers them, the report must give the new ids for that target's triage.

## Final targets

Conventions:

- E is a `WeierstrassCurve ℚ` with `IsElliptic`. K is a number field, and W is a
  `WeierstrassCurve K` with `IsElliptic`.
- 𝔭 runs over the maximal ideals of 𝓞_K, with norm q = N𝔭; p runs over the rational primes; j ≥ 1.
- τ_h(x) = max(h − |x|, 0) is the tent of half-width h.
- A zero is a point of positive `meromorphicOrderAt`.
- Statuses are as in the filing. T1: the route is complete from Mathlib, the tree and earlier
  targets. T2: exact statement with an outline. T3: exact statement, no route. "Given X" makes X a
  hypothesis of the statement.

**T1. Local data, the Euler product and its logarithmic derivative (every number field).**

Let P_𝔭 ∈ ℤ[X] be Mathlib's local polynomial of W base-changed to the completion K_𝔭, over its
valuation ring; these are the factors that `WeierstrassCurve.LFunction` uses. Factor
P_𝔭(X) = (1 − α_𝔭X)(1 − β_𝔭X) over ℂ, with β_𝔭 = 0 when deg P_𝔭 ≤ 1 and both roots 0 when
P_𝔭 = 1. Put b(𝔭^j) = (α_𝔭^j + β_𝔭^j)·q^(−j/2).

- (a) b(𝔭^j) is real and |b(𝔭^j)| ≤ 2. At good 𝔭, |α_𝔭| = |β_𝔭| = √q (Hasse). At bad 𝔭,
  b(𝔭^j) = (a_𝔭/√q)^j with a_𝔭 ∈ {1, −1, 0}.
- (b) Let Re s > 3/2. Then P_𝔭(q^(−s)) ≠ 0 for every 𝔭. The family 𝔭 ↦ P_𝔭(q^(−s))^(−1) has
  product `W.LSeries s` in Mathlib's sense `HasProd`, and the product converges absolutely. So
  `W.LSeries s ≠ 0`.
- (c) `W.LSeries` is analytic on Re s > 3/2, and there −L′/L(W, s) = Σ_𝔭 Σ_j (log q)(α_𝔭^j +
  β_𝔭^j)·q^(−js), with absolute convergence.
- (d) K = ℚ. Index the factors by the rational primes and use the local polynomial of E over ℚ_p
  and ℤ_p. The factors are the same as in (b), by EllipticCurveModularity R29.4 ("The bad factors
  and all Dirichlet coefficients", the transport from completions to ℚ_p). So (b) holds as
  `HasProd` over `Nat.Primes` with the ℚ_p factors; this is the formal library's Euler product
  (T2(a)). At good p, b(p^j) = 2cos(jθ_p), with θ_p Tau Ceti's `WeierstrassCurve.frobeniusAngle`.

Checks:

- 11a1 at p = 2: P_2 = 1 + 2X + 2X², so b(2) = −√2, b(4) = 0, b(8) = √2 and b(16) = −2. The
  Dirichlet coefficients are a_4 = 2 and a_8 = 0, so the weights are power sums of the normalised
  roots, not normalised Dirichlet coefficients.
- 11a1 at its split multiplicative prime: P_11 = 1 − X and b(11^j) = 11^(−j/2).
- 11a1 over ℚ(√5), where 2 is inert. The prime above 2 has norm 4, P_𝔭 = 1 + 4X², b(𝔭) = 0 and
  b(𝔭²) = −2 = b(2⁴). Normalising by p instead of N𝔭 would give b(𝔭²) = −4.

Status: T1 given EllipticCurveModularity R29.6 ("Elliptic coefficient summability", over every
number field, no modularity used) and EllipticCurves Layer 3 (the Hasse bound). Part (d) is also
given R29.4's transport.

Locators: OAI26RHE Section 1.1 (pp. 2–3), for the weights at good and bad primes and the
expansion of −L′/L. OAI26lib `RankCircuits/Arithmetic.lean` (`HW.localFactor`, `HW.Euler`), for
the ℚ_p factor of the formal library.

**T2. The formal statement on zeros (filed §2, unchanged).**

Definitions:

- (a) An *L-function of E* is an entire L such that, for every s with Re s > 3/2, the ℚ_p factors
  of T1(d) have product L(s) over `Nat.Primes` in the sense of `HasProd`.
- (b) A *completion of E* is a pair (L, Λ): L as in (a) and Λ entire, such that:
  - for some N ∈ ℕ with N ≥ 1, Λ(s) = N^(s/2)(2π)^(−s)Γ(s)L(s) for Re s > 0 (principal powers);
  - for some w ∈ {1, −1}, Λ(2 − s) = wΛ(s) for every s ∈ ℂ.

  N and w are not part of the data.
- (c) The statement *Z(E)*: for every completion (L, Λ) of E, every zero of Λ has real part 1.
- (d) The *existence statement*: every E has a completion.

Lemmas:

- (i) E has at most one L-function. It agrees with `E.LSeries` on Re s > 3/2 and is nonzero there.
- (ii) If (L, Λ) is a completion, then Λ and L have the same zeros on Re s > 0.
- (iii) E has at most one completion, and it determines N and w.
- (iv) If a completion exists, Z(E) holds exactly when L has no zero on Re s > 1. If none exists,
  Z(E) holds vacuously.

Check: the relation (b) is asked only on Re s > 0. Mathlib's Γ takes the junk value 0 at its pole
0. A relation on all of ℂ would force Λ(0) = 0, while Λ(0) = wΛ(2) ≠ 0. So no completion would
exist and Z(E) would be vacuous.

Status: T1 from T1(d). The route of (iii) is this roadmap's. It compares two relations on
0 < Re s < 2, where (N′/N)^(1−s) is constant only if N′ = N.

Record, with no status: by the repository's own account, Lean accepts a term
`EllipticRank.arithmetic : Arithmetic`, and the second conjunct of `Arithmetic` for each E is
Z(E). The guide places this inside the rank argument and says the symmetric-power extension is not
formalised. Nothing was built here.

Locators (OAI26lib, by path and declaration):

- `RankCircuits/Arithmetic.lean`: `HW.Euler`, `HW.IsLFunction`, `HW.IsCompletion`,
  `HW.EllipticRH`, `Arithmetic`, `CompletionExistence`;
- `RankCircuits/Analytic/HW/Radial.lean`: `IsLFunction.unique`, `IsCompletion.zero_iff`;
- `EllipticRank/Main.lean`: `arithmetic`;
- guide `lean/docs/386.md`, section "Scope".

**T3. The predicate on Λ(E, ·) and the bridge (filed §3(a)–(c)).**

Let (M) be EllipticCurveModularity R29.6, "Continuation and the functional equation", for E. As
pinned there, it gives:

- a natural number N ≥ 1, the level of an attached newform, equal to N_E by R29.4 ("The level is
  the conductor");
- an entire Λ(E, ·) equal to N^(s/2)(2π)^(−s)Γ(s)·L(E, s) on Re s > 3/2;
- a sign w_E with Λ(E, s) = w_E·Λ(E, 2 − s).

The statements:

- (a) Define P(E): every zero of Λ(E, ·) has real part 1. Put L_E(s) = Λ(E, s)N^(−s/2)(2π)^s/Γ(s),
  which is entire. Then P(E) holds exactly when L_E has no zero on Re s > 1, and exactly when
  `ZeroFreeRightOf 1 Λ(E, ·)` (RiemannHypothesisStatementsAndConsequences §9.2).
- (b) The bridge. (L_E, Λ(E, ·)) is a completion in the sense of T2(b), with N and w = w_E, and it
  is the only one. So, given (M), Z(E) is equivalent to P(E) and is not vacuous, and T2(d) holds.
- (c) The tree's nearest predicates:
  - For a record d of LFunctions Layer 0 whose completed function is s ↦ c·Λ(E, s + 1/2) with
    c ≠ 0, RiemannHypothesisStatementsAndConsequences §9.3's `GeneralizedRiemannHypothesis d`
    is P(E). This uses the normalisation translation of ZerosOfLFunctions §§2.3–2.4.
  - For the cuspidal π_E, LocalFactorsOfTwistsAndTypes §5.1's predicate is P(E) after the shift
    by 1/2, through ModularityAndLanglandsExtensions §4.17 at n = 1.
  - No section of the tree states P(E).

Status: (a) and (b) T1 given (M); (c) T1 given (M) and R29.4.

Locator: OAI26RHE, the paragraph before Theorem 1.1 (p. 1), which uses the same completed
function and normalisation.

**T4. A criterion by tent sums (general form of filed §4).**

Let c = (c_(𝔭,j)) be complex numbers with |c_(𝔭,j)| ≤ C, indexed by the maximal ideals 𝔭 of 𝓞_K
and j ≥ 1, and let 0 < h ≤ log 2. Put:

- T(d) = Σ (log q)q^(−j/2)c_(𝔭,j)·τ_h(d − j log q), a finite sum for each real d;
- D(z) = Σ (log q)q^(−j/2)c_(𝔭,j)·q^(−jz), for Re z > 1/2.

The statements:

- (a) T is continuous and vanishes on (−∞, 0]. For Re z > 1/2, ∫_0^∞ T(d)e^(−zd) dd converges
  absolutely and equals (2 sinh(hz/2)/z)²·D(z).
- (b) Suppose ∫_0^∞ |T(d)|e^(−εd) dd < ∞ for every ε > 0; this holds if T is bounded or of
  polynomial growth. Then the transform Φ is analytic on Re z > 0. So is
  G(z) = (z/(2 sinh(hz/2)))²·Φ(z), and G = D on Re z > 1/2.
- (c) Under (b), let F be meromorphic on Re z > 0, analytic and nonzero on Re z > 1/2, with
  −F′/F = D there. Then `meromorphicOrderAt F z = 0` for every z with Re z > 0.

Checks:

- c = 0: T = 0, and F is a nonzero constant.
- K = ℚ and c = −1: F = 1/ζ(z + 1/2) has a zero at z = 1/2, and T grows like h²e^(d/2), so (b)
  fails, as it must.
- A one-sided bound does not suffice. A real zero of order k at β > 0 gives Φ a pole at β with
  leading coefficient −k(2 sinh(hβ/2)/β)², which PositivityOfDirichletSeriesWithKernels §6.4(c)
  allows under T ≤ C.
- For h > log 2 the tent at 2^1 meets d < 0, and (a) fails.
- The zeros of sinh(hz/2) lie on the imaginary axis, so they cannot cancel a pole of D in
  Re z > 0.

Status: T1, from PositivityOfDirichletSeriesWithKernels §6.1(a) (with ArithmeticDirichletSeriesPartII
§0.1), the identity theorem and Fubini–Tonelli.

Locators: OAI26RHE display (1.3) (p. 7) and the end of the proof of Theorem 11.17 (pp. 977–978).
Both have the same transform and conclusion for the elliptic and symmetric-power weights.

**T5. The joint (filed §5, with its symmetric-power form).**

For h > 0 put T_(E,h)(d) = Σ_(p,j) (log p)p^(−j/2)b(p^j)·τ_h(d − j log p), with the weights of
T1(d).

- (J_E): there is h_0 > 0, depending on E, such that T_(E,h) is bounded on [0, ∞) for every
  0 < h < h_0.
- (J_(E,m)), for m ≥ 1: the same statement with b_m(p^j) − e_m in place of b(p^j) (T8).

Both are stated given:

- (i) `ExtendedRiemannHypothesis K` for every number field K (RiemannHypothesisStatementsAndConsequences
  §9.5). At K = ℚ it is equivalent to Mathlib's `RiemannHypothesis` (same section), which the
  manuscript uses for its scalar rectangle estimate.
- (ii) Equidistribution of the Frobenius classes of E: SatoTateGroups §10.7 if E has no complex
  multiplication, §10.6 if it has.
- (iii) The further results that the manuscript's chapters 2–11 cite on the way. Among them are
  statements of earlier manuscripts of the same collection: the geometry of the tensor spectrum and
  the existence of modular flats, named in its paragraph on inputs (p. 15).

(i)–(iii) are not claimed to be all that the manuscript's argument takes.

Status: T3, manuscript only. No declaration of the formal library states (J_E). The library's
guide says that symmetric powers are not formalised.

Locators (OAI26RHE):

- display (1.2) (p. 4), and the remark that one width suffices (p. 6);
- Lemma 3.20 (p. 121), where (i) enters;
- Proposition 9.40 (p. 923), where (ii) enters;
- Lemma 11.11 (p. 970);
- Lemma 11.13 with (11.8) (p. 973);
- Lemma 11.15 with (11.11) (p. 974);
- the proof of Theorem 11.17 with display (11.12) (pp. 976–977). At m = 1, (11.12) is (J_E):
  e_1 = 0 and b_1 = b.

The README must state T7(d) next to (J_E): given (M), (J_E) is equivalent to P(E).

**T6. The statement on zeros from bounded tent sums (filed §6, with a number-field form).**

- (a) Suppose T_(E,h) satisfies the growth hypothesis of T4(b) for one h ∈ (0, log 2]; (J_E)
  implies this. Then Z(E) holds.
- (b) Under the same hypothesis and (M): P(E) holds, every zero of Λ(E, s) has real part 1, and
  Z(E) is not vacuous.
- (c) Every number field. If T_(W,h), formed with the weights of T1, satisfies T4(b) for one
  h ∈ (0, log 2], consider any function meromorphic on Re s > 1 that equals `W.LSeries` on
  Re s > 3/2. It has neither zero nor pole on Re s > 1.

Through T5, (a) and (b) hold given (i)–(iii) of T5.

Route: apply T4 with c_(p,j) = b(p^j) to F(z) = L(1 + z), using T1(c) and T2(i). Then use T2(iv);
for (b) also use T3(b).

Checks: h ≤ log 2 is needed (T4); and the sinh factor cannot cancel a pole.

Status: T1, given the hypothesis named in each part.

Locators: OAI26RHE Theorem 1.1 (p. 1), Theorem 11.17 and its proof (pp. 976–978), and the passage
to arithmetic normalisation after that proof (p. 978).

**T7. Explicit formula, weighted count, converse and equivalence (filed §8, extended).**

Assume (M) together with the newform F_E of EllipticCurveModularity R29.3, whose Mellin transform
R29.6 uses.

- (a) Λ(E, ·) is entire of order at most one. Route: split the Mellin integral of F_E at height
  1/√N and reflect the lower part by the Fricke involution, as ZerosOfLFunctions §3.1 does for its
  families.
- (b) Assume P(E) as well. Let r = ord_(s=1) L_E, and let γ be Euler's constant. Put
  H(x) = −Σ_(p^j ≤ e^x) (x − j log p)(log p)p^(−j/2)b(p^j). Then, for x ≥ 0,
  H(x) = (r/2)x² + (log(2π/√N) + γ)·x + B(x), with B bounded on [0, ∞). Explicitly,
  B(x) = Σ_u m_u(2/u²)(1 − cos ux) − Σ_(n≥1) (1 − e^(−nx))/n², the first sum running over the
  zeros 1 ± iu (u > 0) of multiplicity m_u. This is the weighted count of OAI26RHE Corollary 1.4.
- (c) Under P(E), for every h > 0, T_(E,h)(d) = −rh² + O_(E,h)(1) on [h, ∞). In particular T_(E,h)
  is bounded on [0, ∞). Route: T_(E,h) is minus the second difference of H at step h.
- (d) Given (M) with its newform, these are equivalent: P(E); (J_E); T_(E,h) is bounded for one
  h ∈ (0, log 2]; T_(E,h) is bounded for every h > 0. One direction is T6, the other is (c).

General form (G4): state (b)–(d) for an entire function of order at most one, not identically
zero, with:

- a functional equation that reflects about a vertical line;
- a gamma factor that is a product of Γ(α + βz) with α, β > 0;
- a logarithmic derivative of the form D of T4 with bounded coefficients.

The elliptic case and the quotients of T8 are its instances.

Checks:

- For 11a1 the linear coefficient is log(2π/√11) + γ ≈ 1.2161.
- A zero at s = 1 contributes x²/2.
- A pair 1 ± iu contributes 2(1 − cos ux)/u² ∈ [0, 4/u²], which is bounded.
- Σ m_u/u² < ∞ because the order is at most one.

Status: expected T1, given (M) with its newform, ZerosOfLFunctions §5.5 (Hadamard at order at most
one) and uniqueness of the Laplace transform. The filing has T2.

Locators:

- OAI26RHE: Corollary 1.4 with (1.1) (p. 3) and its proof (p. 978); Lemma 11.13 and its proof
  (pp. 973–974), whose (11.9) is (c) in rectangle form.
- Mes86 §I.2, the explicit formula for test functions satisfying its conditions (i)–(iii)
  (pp. 212–215). §II gives its form for newforms of weight k on Γ₀(N), with an even test function
  and the same weights b(p^m) (pp. 215–216), and §II.1 applies it (pp. 216–219).
- Bob13 (arXiv v1) §2.1: Lemma 2.1 with equation (2), and equation (3) for a test function whose
  Fourier transform is a triangle.
- Suz22 (arXiv v2) Theorem 4.1 with (4.2)–(4.6): the second primitive under GRH, in the extended
  Selberg class.

**T8. Symmetric powers (filed §9(a), promoted).**

Let m ≥ 1. Let Λ(Sym^m E, s) be the completed function of ModularityAndLanglandsExtensions §4.17:
Weil–Deligne factors at all primes, conductor N_m and Hodge gamma factor. Put e_m = 1 if E has
complex multiplication over ℚ̄ and 4 | m, and e_m = 0 otherwise; put Λ_0(s) = Γ_ℝ(s)ζ(s). In the
unitary variable u = s − m/2, let b_m(p^j) be the sum of the j-th powers of the reciprocal roots
of the local factor at p.

- (a) |b_m(p^j)| ≤ m + 1. At good p, b_m(p^j) = Σ_(k=0)^m e^(i(m−2k)jθ_p). The Euler product of
  L(Sym^m E, u + m/2) converges absolutely on Re u > 1, and there its logarithmic derivative is
  −Σ (log p)b_m(p^j)p^(−ju).
- (b) Hypothesis (CFE_m): Λ(Sym^m E, s)/Λ_0(s − m/2)^(e_m) is entire and satisfies a functional
  equation s ↔ m + 1 − s up to a constant of modulus one. Owners:
  - m = 1: EllipticCurveModularity R29.6;
  - m ≥ 2 without complex multiplication: ModularityAndLanglandsExtensionsPartII §14.6 for
    entireness, with the functional equation of the standard L-function, whose owner the design
    locates;
  - complex multiplication: the decomposition into Hecke L-functions, whose owner the design
    locates.
- (c) Given (CFE_m) and (J_(E,m)): every zero of the quotient in (b) has real part (m + 1)/2. Given
  also `RiemannHypothesis`: every zero of Λ(Sym^m E, s) has real part (m + 1)/2, and its only poles
  are simple poles at s = m/2 and s = m/2 + 1, present exactly when e_m = 1.
- (d) At m = 1, (c) is T6(b).

Checks:

- Compare the manuscript's Λ_m(s − m/2) (its Definition 1.2) with §4.17's Λ(Sym^m E, s). If the
  factors agree one by one, they differ by the constant N_m^(−m/4), so the zeros agree. The design
  verifies this.
- For CM curves, m = 2 gives a quadratic character and no pole; m = 4 gives a ζ factor and the
  two poles.

Status: T1 given (CFE_m), (J_(E,m)) and, for the poles, `RiemannHypothesis`. (J_(E,m)) is T3,
manuscript only (T5).

Locators: OAI26RHE Definition 1.2 and Theorem 1.3 (p. 2); Definition 11.16 (p. 975); Theorem
11.17 and its proof, including the bound on local roots (pp. 976–978).

## Suppliers

All are on main; none is later in the merge order.

- **EllipticCurveModularity:**
  - Conventions;
  - R29.3, "One newform with exact coefficients" (the newform F_E; T7);
  - R29.4, "The level is the conductor" (T3(c)) and "The bad factors and all Dirichlet
    coefficients" (the transport from completions to ℚ_p; T1(d));
  - R29.6, "Elliptic coefficient summability" (over every number field; T1) and "Continuation and
    the functional equation" ((M); T3, T6, T7, T8).

  The open pull requests #4629 and #7218 change this roadmap and keep these headings.
- **EllipticCurves:** Layer 3 (the Hasse bound; Tau Ceti `WeierstrassCurve.hasse_bound`) and
  Layer 4 (reduction over a discrete valuation ring and minimal models) (T1).
- **RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences:** §9.2
  (`ZeroFreeRightOf`), §9.3 (the predicate on records) and §9.5 (`ExtendedRiemannHypothesis`).
  QuasiRiemannHypothesis §1.1, for the base API of `ZeroFreeRightOf`.
- **RiemannHypothesisForDirichletLFunctions/PositivityOfDirichletSeriesWithKernels:** §6.1(a) for
  the holomorphy of Laplace transforms, and §6.4(c) for the one-sided Check. Also
  ArithmeticDirichletSeriesPartII §0.1 (`HasLaplace`).
- **ZerosOfLFunctions:** §§2.3–2.4 (the normalisation translation), §3.1 (the split-Mellin growth
  argument, as a pattern) and §5.5 (Hadamard at order at most one).
- **LFunctions:** Layer 0 (the records of T3(c)).
- **RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes:** §5.1.
- **ModularityAndLanglandsExtensions:** §4.17 (Λ(Sym^n E, s)).
  **ModularityAndLanglandsExtensionsPartII:** §14.6 (entireness for E without CM and n ≥ 2).
- **SatoTateGroups:** §§10.6–10.7 (hypothesis (ii) of T5).
- **Mathlib:**
  - `WeierstrassCurve.localPolynomial`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries`;
  - `ArithmeticFunction.eulerProduct`, `isMultiplicative_eulerProduct`, `ofPowerSeries_apply_pow`;
  - `EulerProduct.eulerProduct_hasProd`, `logDeriv_tprod_eq_tsum`, `LSeries_analyticOnNhd`;
  - `meromorphicOrderAt`, `Complex.Gamma`, `Complex.differentiable_one_div_Gamma`,
    `RiemannHypothesis`;
  - `Rat.HeightOneSpectrum.adicCompletion.padicEquiv` and
    `Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv`.
- **Tau Ceti:** `WeierstrassCurve.frobeniusAngle`, `WeierstrassCurve.cos_frobeniusAngle`,
  `WeierstrassCurve.map_localPolynomial_eq_mul`, `WeierstrassCurve.isMultiplicative_LFunction` and
  `TauCeti.ZeroFreeRightOf`. Pins: Mathlib 9a422c5b, Tau Ceti f98bd9c3.

## Consumers

- `TARGET-RankAndOrderOfVanishingForRationalEllipticCurves` (#40270, open). It cites the filed
  §§1(a)–(c), 2(a)–(c), 2(i) and 3(a)–(b), which are T1(d), T2 and T3(a)–(b) here. It takes Z(E)
  inside its arithmetic conjunction and the Euler product of T1(d) for its passage to
  EllipticCurves §7.3.
- Likely later consumers:
  - conditional rank bounds from explicit formulas (Mestre, Bober), which T7 supplies;
  - effective Sato–Tate statements that assume the Riemann hypothesis for symmetric powers
    (T8);
  - readers of EllipticCurves §7.3.

  No roadmap of the tree cites this one yet.

## Sources

All are recorded in `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/sources.toml`.

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors'
  repository openai/math, commit 25d68c0, as paper.pdf (988 pages, Apache-2.0); licence class
  author-page, certified.
  - Printed page numbers equal the page positions (there is no front matter).
  - The PDF's theorem numbers differ from the labels in the LaTeX source. Example: the lemma
    "Two short intervals" is Lemma 11.15 in the PDF and has label st:11.5 in the source. The
    filing cited `build/main.tex` by line. Its locators were converted to the PDF's numbering, and
    only that numbering is cited (the conversion table is in the report).
  - Not refereed. Machine-written.
- **OAI26lib.** The formal library in the same repository and commit (Lean 4). It is cited by path
  and declaration name only: `RankCircuits/Arithmetic.lean`,
  `RankCircuits/Analytic/HW/Radial.lean`, `EllipticRank/Main.lean` and the guide
  `lean/docs/386.md`. Licence class author-page, certified. It is consulted as text and was not
  built.
- **Mes86.** J.-F. Mestre, *Formules explicites et minorations de conducteurs de variétés
  algébriques*, Compositio Math. 58 (1986), 209–232. Numdam, certified. Cited for §I.2 and §II
  (T7).
- **Bob13.** J. W. Bober, *Conditionally bounding analytic ranks of elliptic curves*, Open Book
  Series 1 (2013), 135–144. Read and cited as arXiv:1112.1503v1, §2.1, Lemma 2.1 with equations
  (2)–(3); the published version letters its sections (§2A). Certified (T7).
- **Suz22.** M. Suzuki, *Screw functions of Dirichlet series in the extended Selberg class*.
  Read and cited as arXiv:2209.12832v2, Theorem 4.1 with (4.2)–(4.6); published in IJNT 21 (2025).
  Certified (T7, G4).

Not cited directly:

- Dummigan–Martin–Watkins (PAMQ 5, 2009), §§4.1–4.2, for the bad-prime roots in T8(a). The
  supplier ModularityAndLanglandsExtensions §4.17 owns the Weil–Deligne factors through it. Its
  open copy is on International Press's archive host, to which the sources service gives no
  licence class.

No text needs to be requested.

## Risks

- **The conclusion is only as strong as the joint, and the joint is the conclusion.** Given
  modularity, (J_E) is equivalent to P(E) (T7(d)). The roadmap therefore proves an equivalence and
  a conditional statement, never the Riemann hypothesis for E. The manuscript's argument for the
  joint (978 pages, machine-written, unrefereed) is not checked here.
- **Finite order of Λ(E, ·) has no owner.** No section of the tree states that Λ(E, ·) is of order
  at most one. T7(a) must prove it from the Mellin transform of F_E. That needs the decay of F_E at
  the cusps and the Fricke involution. Tau Ceti has `CuspForm.frickeCompletedL` with
  `frickeCompletedL_functional_equation`, and the Fricke sign of a newform, but no growth bound.
- **Symmetric powers depend on owners still to be located.** T8 needs the functional equation of
  Λ(Sym^m E, s) for m ≥ 2 (ModularityAndLanglandsExtensionsPartII §14.6 states only entireness)
  and the Hecke decomposition for CM curves. The design must locate both owners or keep them as
  named hypotheses inside (CFE_m). The Weil–Deligne factors of §4.17 are probably not formal in
  Lean. T8 is then a prose target only, with no statement in `Suggested.lean`.
- **Lean carriers.**
  - The completed function of R29.6 is not in Tau Ceti. `Suggested.lean` can state Z(E), P(E) and
    the deduction through the completion pairs of T2, which Mathlib alone expresses.
  - The tent sums are `tsum`s over `Nat.Primes × ℕ` with finite support at each d.
  - The weights at bad primes need the recurrence of the power sums, or the roots of the local
    polynomial.
  - The summability supplier (R29.6) is a target, not a declaration, so T1's `HasProd` statement
    carries a `sorry`.
- **The consumer depends on stable ids.** If the design renumbers the filed §§1–3, target #40270's
  citations break. Keep Layer 1 as §§1–3, or report the new ids.
- **Source edition.** Other OAI-collection targets on the board are held because their source was
  replaced. This target cites the December 19, 2026 edition pinned at commit 25d68c0, which is the
  repository head as of 2026-12-20. A later edition would need its locators rechecked.
