Verdict: design
Name: RankAndOrderOfVanishingForRationalEllipticCurves
Base: none
Owner: none

## Scope

This roadmap is about the rank equality for an elliptic curve E over ℚ: the rank of E(ℚ) equals
the order of vanishing of L(E, s) at s = 1. It states that equality in the forms used by one
public, machine-written source collection, the OpenAI Math Release (December 19, 2026 edition):

- the manuscript OAI26BSD;
- the comparator statement file OAI26CC;
- the formal library OAI26lib.

It relates these forms exactly to the tree's own predicates. It also states the top of the
collection's argument, with every deep input as a named hypothesis.

The roadmap proves no unconditional rank statement. The upper bound (rank ≤ order) and the lower
bound (order ≤ rank) each rest on a joint of the collection. A joint is a statement taken exactly
from the collection, with status T3, meaning that the only proof known to this roadmap is the
collection's:

- The upper bound rests on the arithmetic conjunction T6(a). It contains the Riemann hypothesis
  for L(E, s) and the inequality rk(E) ≤ ord(L, 1) for every E.
- The lower bound rests on the statement on short models, T7.

Between them they contain the Riemann hypothesis for L(E, s) and both inequalities of the rank
conjecture; the inequalities are known only in analytic rank at most 1. Everything above them is stated given them, given modularity as the tree states it, and
given an effective count of primes. The README must say this in its Summary.

What the roadmap owns. No section of the tree states any of these; the searches are listed in the
report.

1. The collection's two formal statements (T1):
   - HM: some meromorphic continuation of the L-series has meromorphic order at 1 equal to
     `Module.finrank`;
   - RI: the internal form, with a unique entire L-function, its analytic order and
     `Module.rank`.
2. The exact relation between HM and the tree's predicates (T3):
   - Tau Ceti's `WeierstrassCurve.WeakBirchSwinnertonDyer`, which realises EllipticCurves §7.3;
   - the weak BSD statement of EllipticCurvePeriodsAndModularParametrizations §3.7.

   It is stated first for an arbitrary coefficient sequence and three notions of continuation.
3. The collection's weaker form of modularity, Mod, and its derivation from
   EllipticCurveModularity R29.3, R29.4 and R29.6 (T4(b)).
4. The effective prime count P with one constant valid on all of [1, ∞), from a zero-free
   half-plane of ζ (T5).
5. The two joints, stated exactly with status T3 (T6, T7).
6. The final deduction: upper bound, lower bound, assembly, and the headline given its four inputs
   (T8–T10).
7. A record of what only the manuscript states (R11).

Generality decisions. Each states the general target; the filed special case becomes a Check.

- **G1. HM over every number field.** The statement file defines its predicate (HM_K) for a
  Weierstrass curve over every number field K, and asserts it only for K = ℚ. T1(a) defines HM_K
  for every K. The independence of the continuation (T1(c)) is stated for an arbitrary
  coefficient sequence a : ℕ → ℂ and any right half-plane. The filed form, with E over ℚ and
  Re s > 3/2, is an instance.
- **G2. The bridge for every coefficient sequence.** The tree has three notions of continuation
  of an L-series:
  - Tau Ceti `LSeries.IsContinuationOn`: connected open domains meeting the half-plane of
    absolute convergence; it is used by `WeakBirchSwinnertonDyer`;
  - EllipticCurvePeriodsAndModularParametrizations §3.3 `IsContinuation`: convex open domains
    containing 1 and the half-plane Re s > 3/2;
  - the collection's: one function meromorphic on ℂ.

  T3 relates them for every a : ℕ → ℂ, point z₀ and natural number n. It then specialises to
  W over every number field K (HM_K ⇒ the §3.7 statement) and to E over ℚ (HM ⇔
  `WeakBirchSwinnertonDyer` given R29.6).

  This also removes a hypothesis from the filing. The filing makes "HM(E) ⇒ H(E)" T1 given the
  summability of R29.6. The implication needs no input at all: if σ_a(E) = ∞, then Mathlib's
  L-series is 0 on the half-plane, so HM(E) fails.
- **G3. The prime count at every exponent.** The filed P is the case σ = 1/2 of P(σ):
  |θ(y) − y| ≤ C·y^σ(1 + log y)² for y ≥ 1. P(σ) follows from a zero-free half-plane Re s > σ of
  ζ, which is the hypothesis of RiemannHypothesisStatementsAndConsequences §9.9 at K = ℚ, for
  every σ ∈ [1/2, 1). T5 states P(σ). The joints keep P = P(1/2), as the collection writes it.
- **G4. Main-tree owners first.** The filing takes the Euler product (its §2(a)) and the
  nonvanishing on Re s > 3/2 from the open target TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions.
  The tree already owns both on main:
  - EllipticCurvePeriodsAndModularParametrizations §3.2: the Euler product over the primes of the
    integers of every number field, and `LSeries_ne_zero`;
  - EllipticCurveModularity R29.4, "The bad factors and all Dirichlet coefficients": the
    transport from completions to ℚ_p.

  The design cites these. It cites TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions only for
  what that roadmap alone owns: the collection's notions of L-function, completion and Z(E) with
  their uniqueness lemmas (its T2), the completion given R29.6 (its T3(a)–(b)), and the ℚ_p
  reading of the product as the collection indexes it (its T1(d)).
- **G5. The lower bound needs only its joint.** The filing derives the lower bound (its §9) from
  the upper bound (its §8). It uses §8 only for the finiteness of ord(L, 1). That finiteness holds
  for every L-function: L is entire and nonzero at 2 (T2(b)). So T9 is stated given T7 alone. This
  matches the manuscript's remark that its two inequalities have independent proofs (OAI26BSD,
  paragraph "Organization of the proof", p. 11). The joint T7 still takes T6(a) among its
  hypotheses.

Not in scope:

- **The collection's proofs** of the joints, of Mod and of P, and the manuscript's arguments for
  its two one-sided theorems (its Parts I and II). They are recorded by locator, never restated.
- **The library's second modularity statement** by a newform
  (`Transcendence/Modularity/GalEC/Statement.lean`) and the alternative top file
  `OAI/NumberTheory/BSD.lean`. Neither is on any route here.
- **The manuscript's applications** (its Chapter 16). R11 records them; the computational one
  (Corollary 16.9, a basis algorithm) is excluded outright. A later part may state the others
  given RI.
- **The leading coefficient and Ш(E/ℚ).** EllipticCurves §7.2–§7.3 own the strong statement.
  Ш finiteness is the open design `TorsorPointsAndPairingIncrementsForTateShafarevichClasses`.
- **The statement on zeros.** P(E), Z(E), the tent-sum joint (J_E) and the deduction of Z(E) from
  it are TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions T2–T7. Here Z(E) occurs only as
  clause (ii) of the joint T6(a).

Map from the filed sections (board issue #40270) to the targets. The design should keep section
numbers 1–10 for T1–T10 and 11 for R11, so that the filing's cross-references stay readable.

| Filed | Target | Change |
| --- | --- | --- |
| §1(a)–(c) | T1 | HM_K over every number field; independence for every coefficient sequence |
| §2(a)–(b) | T2 | cites main-tree owners first (G4) |
| §3(a)–(c) | T3 | general bridge with three continuation notions (G2); (a) needs no input |
| §4(a)–(b) | T4 | unchanged; (b) aims at T1 |
| §5 | T5 | P(σ) for every σ ∈ [1/2, 1) (G3) |
| §6 | T6 | unchanged; adds the low-rank and zeros Checks |
| §7 | T7 | unchanged; adds the low-rank Check |
| §8 | T8 | nonvanishing on Re s > 3/2 taken unconditionally |
| §9 | T9 | given T7 only (G5) |
| §10 | T10 | adds the §3.7 predicate to the headline |
| §11 | R11 | PDF statement numbers added |

## Final targets

Conventions:

- E is a `WeierstrassCurve ℚ` with `IsElliptic`. K is a number field, and W is a
  `WeierstrassCurve K` with `IsElliptic`.
- E(ℚ) is Mathlib's group `E.toAffine.Point`, including the point at infinity.
  - rk(E) = `Module.rank ℤ E(ℚ)` is a cardinal.
  - frk(E) = `Module.finrank ℤ E(ℚ)` is a natural number: it equals rk(E) when rk(E) is finite
    and is 0 otherwise.
  - Points P_1, …, P_m are independent when they are ℤ-linearly independent. Equivalently, no
    combination with a nonzero coefficient vector has finite order.
- L(E, s) is Mathlib's `WeierstrassCurve.LSeries`, the L-series of the coefficients of
  `WeierstrassCurve.LFunction`. It takes the value 0 where the series does not converge
  absolutely. σ_a is Mathlib's `LSeries.abscissaOfAbsConv`.
- P_p(E, T) is Mathlib's local polynomial of E base-changed to ℚ_p, over ℤ_p.
  - A function f has *the Euler product of E* if, for every s with Re s > 3/2, the family
    p ↦ 1/P_p(E, p^(−s)) over the primes has product f(s) in the sense of `HasProd`.
  - An *L-function of E* is an entire function with the Euler product of E.
  - A *completion of E*, and the statement *Z(E)*, are as in
    TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions T2(b)–(c).
- ord(f, z) is `analyticOrderAt` and mord(f, z) is `meromorphicOrderAt`. They agree where f is
  analytic (Mathlib `AnalyticAt.meromorphicOrderAt_eq`).
- θ is Mathlib's `Chebyshev.theta`.
- W_(A,B) is y² = x³ + Ax + B over ℚ, for integers A, B with 4A³ + 27B² ≠ 0. "E is carried to
  W_(A,B)" means that a change of variables over ℚ (Mathlib's action) takes E to W_(A,B).
- Statuses are as in the filing:
  - T1: the route is complete from Mathlib, the tree and earlier targets.
  - T2: exact statement with an outline of the route.
  - T3: exact statement, no route; the only known proof is the collection's.
  - "Given X" makes X a hypothesis of the statement.
- Library locators (OAI26lib) are paths below `lean/OAI/NumberTheory/` with declaration names.

**T1. The two formal statements (filed §1).**

- (a) For a number field K and W over K, *HM_K(W)* says the following. There is L : ℂ → ℂ,
  meromorphic at every point (`Meromorphic`), with L(s) = `W.LSeries s` for every s with
  Re s > 3/2, and mord(L, 1) = `Module.finrank ℤ W(K)`.

  The formal headline is HM(E) := HM_ℚ(E) for every elliptic E over ℚ.
- (b) *RI* says: for every elliptic E over ℚ,
  - E has exactly one L-function;
  - for every L-function L of E there is a ∈ ℕ with ord(L, 1) = a and rk(E) = a.
- (c) Independence. Let a : ℕ → ℂ and σ ∈ ℝ, and let L₁, L₂ be meromorphic on ℂ and equal to
  `LSeries a` on Re s > σ. Then mord(L₁, z) = mord(L₂, z) for every z.

  If moreover σ_a(a) < ∞ and a_n ≠ 0 for some n ≥ 1, then mord(L₁, z) ≠ ⊤ for every z. If instead
  σ_a(a) = ∞, then mord(L₁, z) = ⊤ for every z. Hence HM(E) is false, not vacuous, when the
  L-series vanishes on the half-plane.
- (d) RI is stronger than HM in three ways (the step between them is T3(d)):
  - the continuation is entire, unique and pinned by the Euler product;
  - the order is an analytic order and is finite;
  - the rank is a cardinal equal to a natural number. RI excludes reading an infinite rank as
    frk = 0.

Checks:

- A function equal to an entire continuation except at s = 1 satisfies (a), because mord ignores
  the value at the point. It is not analytic at 1, so T3 must pass to Mathlib's normal form
  `toMeromorphicNFOn`.
- If rk(E) were infinite, HM(E) would read mord(L, 1) = 0.

Against EllipticCurves §7.3, the README lists what HM omits:

- the leading coefficient, Ш and the regulator;
- every base field other than ℚ in the headline;
- finite generation (EllipticCurves Layer 6, Tau Ceti `fg_point_of_numberField`);
- completions, conductors and functional equations.

Status: T1. Route of (c): L₁ − L₂ is meromorphic on the connected ℂ and has order ⊤ on an open
set. The order-⊤ set is clopen (Mathlib `isClopen_setOfPred_meromorphicOrderAt_eq_top`).

Locators:

- OAI26CC `BSD.lean`: `HasseWeil.HasMeromorphicContinuation`,
  `WeierstrassCurve.Affine.NumberField.WeakBSD`, `WeierstrassCurve.Affine.Rat.weakBSD`; also
  `BSD.json` (the solution module and the permitted axioms).
- OAI26lib: `BSD/Statement.lean` (`MainStatement`); `EllipticRank/Statement.lean` (`pointRank`,
  `localFactor`, `IsLFunction`).
- OAI26BSD Theorem 1.1 (p. 1).

**T2. The Euler product and the L-series (filed §2).**

- (a) L(E, ·) has the Euler product of E. It is nonzero on Re s > 3/2.
- (b) Every function with the Euler product of E equals L(E, ·) on Re s > 3/2.
  - E has at most one L-function (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions T2(i)).
  - Every L-function L of E satisfies L(2) ≠ 0, so ord(L, 1) ∈ ℕ.

Route:

- (a) comes from EllipticCurvePeriodsAndModularParametrizations §3.2 (the product over the primes
  of the integers of ℚ, and `LSeries_ne_zero`). It is read over the rational primes through R29.4's
  transport from completions to ℚ_p. That reading is
  TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions T1(d).
- (b): limits in ℂ are unique. An entire function nonzero at one point has finite analytic order
  everywhere.

The route uses no modularity. The collection's own route to the identity (OAI26lib
`BSD/WeakBSD.lean`, private `lSeries_eq`) takes the collection's Mod; it is not followed.

Status: T1, given two targets of the tree:
- EllipticCurveModularity R29.6, "Elliptic coefficient summability";
- R29.4's transport.

Neither uses modularity.

Locators: OAI26lib `RankCircuits/Analytic/HW/Radial.lean` (`IsLFunction.unique`);
`RankCircuits/Arithmetic.lean` (`HW.Euler`).

**T3. The bridge to the tree (filed §3, general form G2).**

Let a : ℕ → ℂ, z₀ ∈ ℂ and n ∈ ℕ. Consider three formulations of "the L-series of a has order n
at z₀":

- (M) Some L meromorphic on ℂ equals `LSeries a` on some right half-plane and has
  mord(L, z₀) = n.
- (C) Some (F, U) satisfies Tau Ceti `LSeries.IsContinuationOn a F U` with z₀ ∈ U. Every such
  (F, U) with z₀ ∈ U has ord(F, z₀) = n.
- (V) Fix σ ≥ σ_a(a). Let F be analytic on an open convex U that contains z₀ and Re s > σ, with F equal to
  `LSeries a` on Re s > σ. Then every such F has ord(F, z₀) = n. This is the universal clause of
  EllipticCurvePeriodsAndModularParametrizations §3.3–§3.7, at σ = 3/2 and z₀ = 1.

Statements:

- (a) (M) implies (C), and (M) implies (V). No hypothesis on a is needed.
- (b) Suppose `LSeries a` has some meromorphic continuation to ℂ from a right half-plane. Then (C)
  implies (M). With an entire extension (Tau Ceti `LSeries.HasEntireExtension`), (M), (C), and
  (V) together with the existence of one such F are equivalent.
- (c) Instances.
  - For every number field K and W over K, HM_K(W) implies the weak BSD statement of
    EllipticCurvePeriodsAndModularParametrizations §3.7 for W.
  - Over ℚ, HM(E) implies `WeierstrassCurve.WeakBirchSwinnertonDyer E`, with no input.
  - Conversely, `WeakBirchSwinnertonDyer E` implies HM(E) given an entire function equal to
    L(E, ·) on Re s > 3/2. R29.6, "Continuation and the functional equation", supplies one.
  - So, given R29.6, HM(E), `WeakBirchSwinnertonDyer E` and the §3.7 statement for E are
    equivalent.
- (d) RI implies HM(E) for every elliptic E over ℚ.

Route:

- (a): Let H₀ = {Re s > σ_a(a)}. If σ_a(a) = ∞, then (M) fails (T1(c)). Otherwise L agrees with
  `LSeries a` on H₀ off a discrete set. Mathlib's normal form F of L is analytic exactly where
  mord ≥ 0. The pole set P is closed, discrete and countable, so U = ℂ ∖ P is open and
  path-connected (Mathlib `Set.Countable.isPathConnected_compl_of_one_lt_rank`). Then (F, U) is a
  continuation with z₀ ∈ U. Every continuation (G, V) on a connected V ∋ z₀ meeting H₀ agrees with
  L off a discrete subset of V, so ord(G, z₀) = mord(L, z₀).
- (b): L itself is the witness.
- (d): Take the L-function L. By T2(b), L = L(E, ·) on Re s > 3/2. L is entire, so mord = ord. And
  rk(E) = a is finite, so frk(E) = a.

Checks:

- If the continuation in (M) has a pole on the segment from z₀ to the half-plane, then (M) holds
  but no convex domain as in (V) exists. So the existence clause in (b) needs the entire extension.
- §3.3 of EllipticCurvePeriodsAndModularParametrizations explains why it uses convex domains:
  continuations on two connected domains may disagree at 1. Under (M) the universal clause of (C)
  still holds, because L is defined on all of ℂ.

Status: (a), (b), (c) T1; the converse instance in (c) is given R29.6. (d) T1 given T2.

Locators:

- Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Statement.lean`
  (`WeakBirchSwinnertonDyer`);
- Tau Ceti `TauCeti/NumberTheory/LSeries/Continuation.lean` (`IsContinuationOn`,
  `HasEntireExtension.exists_isContinuationOn_univ`, `IsContinuationOn.eqOn_of_subset`);
- OAI26lib `BSD/WeakBSD.lean` (`Rat.weakBSD`, which passes from `MainStatement` to the statement
  file's predicate).

**T4. Modularity as the tree states it, and the collection's form (filed §4).**

Inputs: EllipticCurveModularity R29.3 (the attached newform F_E), R29.4 (the level is N_E, and all
local factors and Dirichlet coefficients) and R29.6 (the three formulations, and the entire
completed function with its sign).

- (a) Given R29.6: E has exactly one L-function L_E, and (L_E, Λ) is a completion of E, the only
  one. This is TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions T3(a)–(b) with T2(i).
- (b) *Mod* says: for every elliptic E over ℚ there are
  - a cofinite set G of primes;
  - integers t_q with t_q² ≤ 4q for every prime q, and |t_q| ≤ 1 for q ∉ G;

  with the following property. Put d_q = q on G and 0 off G. Let c be the multiplicative sequence
  with c(0) = 0, c(1) = 1, c(q) = t_q and c(q^(k+2)) = t_q·c(q^(k+1)) − d_q·c(q^k). Then:
  - (i) P_q(E, T) = 1 − t_q·T + d_q·T² for every prime q;
  - (ii) for some natural N > 0, G is exactly the set of primes not dividing N. For q ∉ G,
    t_q ≠ 0 exactly when v_q(N) = 1.
  - (iii) some Mathlib cusp form f of weight two on Γ₀(N) has q-expansion Σ c(n)e^(2πinz) on the
    upper half-plane, and f|W_N = ±f. Here W_N is the weight-two slash by the matrix with rows
    (0, −1) and (N, 0), its determinant factor included.

  Given R29.3, R29.4, R29.6 and EllipticCurves Layers 3–4: Mod.

Mod is weaker than R29.3 with R29.4. It has no newform and no Hecke structure. Of the level it
keeps only the primes and the exponent 1 at multiplicative primes, not N = N_E.

Route of (b): take N = N_E and t_q = A_q(F_E).
- The Hasse bound (Tau Ceti `WeierstrassCurve.hasse_bound`) applies to the reduction of a minimal
  model at good q.
- The bad-prime conditions are R29.4 with the Conventions of EllipticCurveModularity.
- c(n) = a_n by the shared prime-power recurrence.
- The cusp form on Γ₀(N) and the sign come from Tau Ceti: `Newform.toCuspFormGamma0`,
  `cuspFormCharSpaceOneEquiv`, `coe_normalizedFrickeOperatorCusp`,
  `atkinLehnerNormalizer_weight_two`, `Newform.normalizedFrickeOperatorCusp_eq_frickeSign_smul` and
  `Newform.frickeSign_eq_one_or_neg_one`.

Status: (a) T1 given R29.6. (b) T2 as filed: the reduction step at good primes is not written
out. The design should aim at T1.

Locators: OAI26lib `RankCircuits/XL/Modularity.lean` (`Modularity`, `Modularity.completion`);
`RankCircuits/XL/Classic/Atlas.lean` (`Atlas`, `Strong`); `RankCircuits/XL/Classic/Stages.lean`;
`RankCircuits/LT/Coda.lean` (`modularity`, the collection's own closed term).

**T5. The effective count of primes (filed §5, general form G3).**

For σ ∈ [1/2, 1), *P(σ)* says: there is C > 0 such that |θ(y) − y| ≤ C·y^σ(1 + log y)² for every
y ≥ 1. *P* is P(1/2). Equivalently, |θ(e^x) − e^x| ≤ C·e^(x/2)(1 + x)² for every x ≥ 0, which is
the collection's form.

- (a) If `riemannZeta` is zero-free on Re s > σ (`ZeroFreeRightOf`,
  RiemannHypothesisStatementsAndConsequences §9.2), then P(σ).
- (b) In particular, `RiemannHypothesis` implies P. GeneralizedRiemannHypothesisFromWindowBounds
  §5.2 is where the tree states `RiemannHypothesis` as a target.

Route: RiemannHypothesisStatementsAndConsequences §9.9, rational paragraph, gives
θ(y) − y = O(y^σ log² y). On [1, Y], bound by θ(Y) + Y.

Check: at y = 1 the left side is 1. At y = 2 it is 2 − log 2.

Record (no status). The collection's closed term for P (OAI26lib
`BSD/RADCOM/Hub/Heavy.lean`, `pnt_effective`) comes from its own statement on zeros of its own zeta
functions of number fields, Z(ℚ). The filing traces this through `EllipticRank/Production.lean`
and `RankCircuits/Analytic/DES/Response.lean`. No statement here takes Z(K).

Status: (a), (b) T1.

Locators: OAI26lib `RankCircuits/Analytic/PNT.lean` (`W`, `Effective`).

**T6. Joint: the arithmetic conjunction (filed §6).**

- (a) Given P: for every elliptic E over ℚ,
  - (i) for every L-function L of E there is a ∈ ℕ with ord(L, 1) = a and rk(E) ≤ a;
  - (ii) Z(E): for every completion (L, Λ) of E, every zero of Λ has real part 1;
  - (iii) some R with the Euler product of E is analytic and nonzero at every s with Re s > 1.
    Moreover, for every natural r ≤ rk(E) and every real c < r,
    c < x·Re(R′(1 + x)/R(1 + x)) for all sufficiently small real x > 0.
- (b) For each E, (iii) implies (i) and (ii).

Given R29.6, (ii) applies to the completion of T4(a). So every zero of R29.6's Λ has real part 1:
this is the Riemann hypothesis for L(E, s).

Route of (b):
- R agrees with every L-function on Re s > 1, so L(2) ≠ 0 and ord(L, 1) = a is finite.
- x·L′/L(1 + x) → a as x → 0⁺, so every r ≤ rk(E) is at most a.
- A zero of Λ with Re s < 1 reflects to a zero with Re s > 1, where L has none.

Checks:

- Low rank: given modularity, if ord(L, 1) ≤ 1 then (i) is the Gross–Zagier–Kolyvagin theorem.
  ArithmeticStatisticsPartVI §4.22, "Heegner logarithm and low rank", owns it.
- The zeros clause: (ii) is the conclusion of TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions
  T6 given that roadmap's joint (J_E). Given modularity, that roadmap's T7(d) makes (J_E)
  equivalent to it. So (ii) is no weaker an input than the Riemann hypothesis for L(E, s).
- At rk(E) = 0, the clause r = 0 of (iii) fails for a function with a pole at 1.

Status: (a) T3 given P; (b) T1.

Locators:
- OAI26lib `RankCircuits/Arithmetic.lean`: `HW.RankBound`, `HW.EllipticRH`, `HW.Radial`,
  `Arithmetic`, `CompletionExistence`;
- `RankCircuits/Analytic/HW/Radial.lean`: `Radial.rankBound`, `Radial.ellipticRH`,
  `IsCompletion.zero_iff`;
- `RankCircuits/Analytic/HW.lean`: `Tests`, `arithmetic_of_window`;
- `EllipticRank/Main.lean`: `arithmetic`;
- OAI26BSD Theorem 1.2 (p. 2). The manuscript obtains its order of vanishing from OAI26RHE
  Corollary 1.4 (OAI26BSD p. 4; OAI26RHE p. 3).

**T7. Joint: independent points on short models (filed §7).**

Given Mod, the conclusion of T6(a) for every elliptic curve over ℚ, and P: for all integers A, B
with 4A³ + 27B² ≠ 0 and every natural a > 0, suppose some elliptic E over ℚ carried to W_(A,B)
has an L-function L with ord(L, 1) = a. Then W_(A,B)(ℚ) contains a independent points.

Check: at a = 1, given modularity, the point is the Gross–Zagier–Kolyvagin point
(ArithmeticStatisticsPartVI §4.22).

Status: T3 given Mod, T6(a) and P. The collection assembles it from twenty-six named statements of
its own.

Locators: OAI26lib `BSD/RADCOM/HasOrder.lean` (`HasOrder`, `LowerShort`);
`BSD/RADCOM/EC/Defs.lean`; `BSD/RADCOM/Join/Part24.lean` (`Join.LowerShort`). OAI26BSD Theorem 1.3
(p. 2) and Theorem 15.1 (p. 873).

**T8. The upper bound (filed §8).**

Given R29.6 and the conclusion of T6(a): for every elliptic E over ℚ,
- E has exactly one L-function L;
- L(s) ≠ 0 for Re s > 3/2;
- ord(L, 1) = a ∈ ℕ with rk(E) ≤ a.

Route: existence and uniqueness come from T4(a). The nonvanishing comes from T2(a)–(b), with no
joint. The order comes from T6(a)(i).

Status: T1 given R29.6 and T6(a).

Locators: OAI26lib `EllipticRank/Statement.lean` (`Upper`); `EllipticRank/UpperOfArithmetic.lean`
(`upper_of_arithmetic`); `EllipticRank.lean` (`upper`).

**T9. The lower bound (filed §9, G5).**

Given the conclusion of T7: for every elliptic E over ℚ, every L-function L of E and every natural
m ≤ ord(L, 1), E(ℚ) contains m independent points. In particular m ≤ rk(E).

Route:
- m = 0: take the empty family.
- m > 0: ord(L, 1) = a is finite by T2(b). Carry E to a short model (Mathlib
  `exists_variableChange_isShortNF`), then to integral A, B by scaling.
- Apply T7, and transport the points back. Tau Ceti `Affine.Point.addEquivVariableChange` gives
  the group isomorphism.

Status: T1 given T7.

Locators: OAI26lib `BSD/Statement.lean` (`Lower`); `BSD/RADCOM/ShortBridge.lean` (`reduce_short`,
`torsion_indep`, `independent_of_short`, `lower_of_short`); `BSD/RADCOM.lean` (`independent`).

**T10. The assembly and the headline (filed §10).**

- (a) The conclusions of T8 and T9 imply RI.
- (b) Assume:
  1. EllipticCurveModularity R29.3, R29.4 and R29.6;
  2. P, which follows from `RiemannHypothesis` (T5(b));
  3. the statement T6(a);
  4. the statement T7.

  Then for every elliptic E over ℚ:
  - RI, HM(E) and `WeierstrassCurve.WeakBirchSwinnertonDyer E` hold;
  - the weak BSD statement of EllipticCurvePeriodsAndModularParametrizations §3.7 holds for E;
  - with EllipticCurves Layer 6, rk(E) = frk(E) is the analytic order at 1 of the entire
    continuation of L(E, ·).

Route:
- (b): 1 gives T4(a), and with EllipticCurves Layer 3 it gives Mod (T4(b)).
- Then 2 and 3 give T6(a)'s conclusion and hence T8, and 4 gives T7's conclusion and hence T9.
- Then (a). HM(E) follows by T3(d); the tree's predicates follow by T3(c).

Checks: 11a1 has rank 0 and analytic rank 0; 37a1 has 1 and 1; 389a1 has 2 and 2; 5077a1 has 3 and
3 (LMFDB data). These are consistency checks, not routes.

Status: (a) T1. (b) T1 given 1–4; its step from 1 to Mod is T4(b), which has status T2.

Locators: OAI26lib `BSD/Assembly.lean` (`of_bounds`); `BSD/RADCOM.lean` (`main`);
`BSD/RADCOM/Join/Part24.lean` (`Join.MainStatement`, `Join.Lower`); OAI26CC `BSD.lean`.

**R11. What only the manuscript states (filed §11; record, no status).**

The manuscript's statements, by its own PDF numbers:

- Theorem 1.1 (p. 1) is the rank equality. Theorems 1.2 and 1.3 (p. 2) are the two inequalities.
  Their formal counterparts are T1, T8 and T9.
- The paragraph "Organization of the proof" (p. 11) makes three remarks:
  - the two proofs are independent;
  - neither uses finiteness of Ш;
  - the companion manuscripts enter. The Dedekind-zeta statement enters through OAI26RHE.
- Part I: Theorem 2.8 (p. 17), a lower bound for the score by the rank; Proposition 2.16 (p. 19),
  the mean of the score; Proposition 3.1 (p. 21), the arithmetic comparison. It cites Elkies'
  supersingular primes (p. 15) and the Sato–Tate theorem (Theorem 6.2, p. 354). For E without
  complex multiplication the tree records Sato–Tate at SatoTateGroups §10.7.
- Part II: Theorems 12.1 (p. 756), 13.6 (p. 796), 14.3 (p. 828) and 15.1 (p. 873).
- Chapter 16 corollaries:
  - 16.1, a weighted count, and 16.3, ranks of sign components (p. 889);
  - 16.5, Selmer coranks (p. 890);
  - 16.7, Tunnell's criterion (p. 891);
  - 16.9, a basis algorithm (p. 892; computational, excluded).

  No formal counterpart was found for any of them.

## Suppliers

All are on main except TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, which must precede
this roadmap in the merge order.

- **EllipticCurves:**
  - §7.3, the statement-only milestone, realised by Tau Ceti `WeakBirchSwinnertonDyer`;
  - Layer 3, the Hasse bound;
  - Layer 4, reduction and minimal models;
  - Layer 6, Mordell–Weil (Tau Ceti `fg_point_of_numberField`).
- **EllipticCurveModularity:**
  - Conventions;
  - R29.3, "The newform of an elliptic curve";
  - R29.4, "The level is the conductor" and "The bad factors and all Dirichlet coefficients";
  - R29.6, "The three equivalent modularity formulations", "Elliptic coefficient summability" and
    "Continuation and the functional equation".
- **EllipticCurvePeriodsAndModularParametrizations:**
  - §3.2, the Euler product and `LSeries_ne_zero`;
  - §3.3, `IsContinuation`;
  - §3.4, `analyticRank_congr`;
  - §3.7, the weak BSD statement over K.
- **RiemannHypothesisForDirichletLFunctions:**
  - RiemannHypothesisStatementsAndConsequences §9.2 (`ZeroFreeRightOf`) and §9.9, the prime counts
    at K = ℚ;
  - GeneralizedRiemannHypothesisFromWindowBounds §5.2, where `RiemannHypothesis` is a target.
- **TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions** (open target #40269, triaged as a
  design, at no position in the merge order yet):
  - T1(d), the ℚ_p reading of the Euler product;
  - T2(a)–(c) and T2(i), the L-function, completion, Z(E) and uniqueness;
  - T3(a)–(b), the completion given R29.6.

  Its triage keeps its Layer 1 as §§1–3, so the filed citations resolve to those ids.
- **SatoTateGroups:** §10.7 (record R11 only).
- **ArithmeticStatisticsPartVI:** §4.22, "Heegner logarithm and low rank" (Checks of T6, T7 only).
- **Mathlib:**
  - `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries`, `WeierstrassCurve.localPolynomial`,
    `WeierstrassCurve.baseChange`;
  - `LSeries`, `LSeries.abscissaOfAbsConv`, `LSeries_analyticOnNhd`, `HasProd`;
  - `Meromorphic`, `meromorphicOrderAt`, `analyticOrderAt`, `AnalyticAt.meromorphicOrderAt_eq`,
    `isClopen_setOfPred_meromorphicOrderAt_eq_top`, `toMeromorphicNFOn`;
  - `Set.Countable.isPathConnected_compl_of_one_lt_rank`, `Complex.Gamma`;
  - `CuspForm`, `CongruenceSubgroup.Gamma0`;
  - `Module.rank`, `Module.finrank`, `Chebyshev.theta`, `RiemannHypothesis`;
  - `WeierstrassCurve.VariableChange`, `exists_variableChange_isShortNF`.
- **Tau Ceti:**
  - `WeierstrassCurve.WeakBirchSwinnertonDyer`, `LSeries.IsContinuationOn`,
    `LSeries.HasEntireExtension`;
  - `WeierstrassCurve.hasse_bound`, `WeierstrassCurve.Affine.fg_point_of_numberField`,
    `WeierstrassCurve.Affine.Point.addEquivVariableChange`;
  - the newform and Fricke declarations of T4(b).

  Pins: Mathlib 9a422c5b, Tau Ceti f98bd9c3.

## Consumers

No roadmap of the tree cites this one yet. Likely consumers:

- Readers of EllipticCurves §7.3 and of EllipticCurvePeriodsAndModularParametrizations §3.7, for
  the bridge T3 between the three continuation formalisms.
- A later part stating the manuscript's applications given RI: weighted counts, ranks of twists,
  and Tunnell's criterion. The Selmer-corank corollary would also need the Ш design
  `TorsorPointsAndPairingIncrementsForTateShafarevichClasses`.

TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is a supplier, never a consumer. Its triage
excludes the rank side and does not cite this target.

## Sources

All are recorded in `packages/RankAndOrderOfVanishingForRationalEllipticCurves/sources.toml`. All
are certified, licence class author-page.

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. It is paper.pdf in the authors'
  repository openai/math, commit 25d68c0, Apache-2.0.
  - 896 pages; printed page numbers equal the page positions.
  - Cited by its own theorem numbers. The filing cited it by chapter only; the numbers are added
    here.
  - Machine-written, not refereed.
- **OAI26RHE.** The companion manuscript, *The Riemann hypothesis for elliptic curves over ℚ and
  their symmetric powers* (same repository and commit). It is cited only for Corollary 1.4
  (p. 3).
- **OAI26lib.** The formal library, folder lean/OAI/NumberTheory, same commit. It is consulted as
  text and was not built. It is cited by path and declaration name. Lean's acceptance of its
  proofs is recorded only by the repository's own account.
- **OAI26CC.** The statement file lean/ComparatorChallenges/BSD.lean with BSD.json. It carries the
  Formal Conjectures Authors' Apache-2.0 header.

No book or paper outside the collection is needed: the routes written here use Mathlib, Tau Ceti
and the cited roadmaps. No text needs to be requested.

## Risks

- **The headline is only as strong as its joints.**
  - T6(a) contains the Riemann hypothesis for L(E, s) and rk ≤ ord for every E.
  - T7 contains ord ≤ rk.
  - Outside analytic rank ≤ 1 (Gross–Zagier–Kolyvagin), both are open problems.

  The roadmap proves equivalences and conditional statements, never the rank conjecture. The
  manuscript (896 pages, machine-written, unrefereed) and the library's proof are not checked here.
  The library's closed terms pass through its own Mod and its own statements on zeros of zeta
  functions of number fields. Its documents for this family do not announce these terms. The
  README must say this in prose and must not rely on them.
- **Dependence on an unmerged supplier.** T2(b), T4(a) and T6(a)(ii) use the notions of
  TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions T2–T3. That roadmap is a triaged target
  with no design yet.
  - The design of this roadmap must follow it in the merge order.
  - If its design renumbers, the ids above change. Its triage commits to keeping Layer 1 as §§1–3.
  - The notions are short Mathlib definitions, but they must be imported, not re-planned.
- **Tree targets under T2.** The ℚ_p reading of the Euler product rests on R29.4's transport.
  TentSums records that this transport rests on two lemmas on minimal models not located in
  Mathlib. So T2(a) is T1 only given that tree target.
- **Mod (T4(b)).** The q-expansion and Fricke normalisation are supplied by Tau Ceti declarations,
  checked at the pin. The open step is the trace of the reduction at good primes, which Mathlib's
  `localPolynomial` defines. Low risk.
- **Lean carriers.** HM, RI, the Euler product, the completions, Mod, P, the joints and
  `WeakBirchSwinnertonDyer` are all expressible in Mathlib and Tau Ceti at the pins, so no
  foundation above the library is missing.
  - R29.3–R29.6 are roadmap targets, not declarations. In `Suggested.lean` they enter T10(b) as
    explicit hypotheses, in the shape of EllipticCurveModularity's `Suggested.lean`.
  - EllipticCurvePeriodsAndModularParametrizations §3.3's `IsContinuation` lives in that
    roadmap's `Suggested.lean`, not in the library. T3's clause (V) is stated with its fields
    written out, or in prose.
- **Source edition.** The December 19, 2026 edition at commit 25d68c0 is the repository head on
  2026-12-20. A later edition would need its locators rechecked. This edition is not one of the
  replaced OAI-collection sources that hold other board targets.
