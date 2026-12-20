# PKG-RankAndOrderOfVanishingForRationalEllipticCurves

Deliverables: `packages/RankAndOrderOfVanishingForRationalEllipticCurves/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.NT"`, `core = true`), `additions.json` (two own-section records),
`sources.toml` (unchanged: no new source is cited) and this report. `design/plan.json` is unchanged.
No text is requested: `needs-references.toml` was not written.

Pins: Mathlib `9a422c5b43`, Tau Ceti `f98bd9c3c20` (content `lake-manifest.json`); content main `18206f1ca`.

## Headline theorems

| headline | README | status | Lean name |
|---|---|---|---|
| The bridge: (M) implies (C) and (V_τ) for every real `τ` | 1.2 (a) | stated | `hasContinuationOrderAt_of_hasMeromorphicOrderAt` |
| The bridge, converse given a meromorphic continuation | 1.2 (b) | stated | `hasMeromorphicOrderAt_of_hasContinuationOrderAt` |
| The bridge, equivalence given an entire extension and `τ ≥ σ_a` | 1.2 (b) | stated | `hasMeromorphicOrderAt_iff_of_hasEntireExtension` |
| `RI(E)` ⇔ `HM_ℚ(E)` ⇔ Tau Ceti's weak predicate, every elliptic `E/ℚ` | 2.4 (b)–(d) | stated | `internalRankStatement_iff_meromorphicRankStatement` |
| Modularity in coefficient form | 3.2 | stated | `isModularInCoefficientForm` |
| `P(σ)` under a zero-free half-plane, `1/2 ≤ σ < 1` | 4.1 (a) | stated | `uniformPrimeCount_of_zeroFreeRightOf` |
| The rank equality from the two joint statements | 6.3 (b) | stated | `rankEquality_of_jointStatements` |
| The same with `P(1/2)` as a hypothesis | 6.3 (c) | stated | `rankEquality_of_jointStatements_of_uniformPrimeCount` |

Definitions kept to make them statable, each with a real body on native carriers: the three readings
(`HasMeromorphicOrderAt`, `HasContinuationOrderAt`, `HasConvexContinuationOrderAt`), `HasEulerProduct`,
`IsLFunction`, `MeromorphicRankStatement`, `InternalRankStatement`, `traceRecurrence`, `coeffOfTraces`,
`IsModularInCoefficientForm`, `UniformPrimeCount`, `RankBound`, `ZeroFree`, `RadialBound`, `shortModel`,
`ArithmeticJointStatement`, `ShortModelJointStatement`. No sorry'd data, no `set_option`, no `example`.

Not statable at the pins: none. One clause of two headlines is left out of the Lean forms: the weak
assertion of EllipticCurvePeriodsAndModularParametrizations §3.7 in 2.4 and 6.3 (b), a predicate of
that roadmap (`IsContinuation`, `analyticRank`), not of the pinned libraries. The module docstring
and the Conventions bullet *Formal statements* say so; over `ℚ` its content is (V_τ) at `τ = 3/2`,
`z₀ = 1`, which the stated bridge covers. Not headlines, so not in Lean: 1.1, 2.1, the API of 2.2
and 2.3 (the upper and lower statements included), 2.4 (a), 3.1's lemmas, 4.1 (b)–(d), 5.1 (a)–(b),
5.2, 6.1, 6.2, 6.3 (a).

## What the README could not support

Nothing: every target, Check and worked example of the design is in the README.

## Notions moved down from later roadmaps

None. No `*Needs:*` line, contract or citation names a roadmap later in the merge order.

## Corrections to the accepted design

1. **Review note C01 (applied).** Summary, first headline: "the three readings coincide" now carries
   "the convex one taken with a half-plane on which the series converges absolutely", the condition
   `τ ≥ σ_a(a)` of 1.2 (b). The review's instance (11a1 at `τ = 0` against `τ = 3/2`) is added to 1.2
   as a Check and to its Examples.
2. **Wrong library name.** 1.1's route and the Mathlib contract cited `isClopen_setOfPred_meromorphicOrderAt_eq_top`;
   at the pin it is `MeromorphicOn.isClopen_setOfPred_meromorphicOrderAt_eq_top`
   (`Mathlib/Analysis/Meromorphic/Order.lean` line 721, inside `namespace MeromorphicOn`). The bare
   name fails `#check`.
3. **2.4 (d) per curve.** The design proved "`RI` implies `HM` and conversely" for the families over
   all `E`, by a route that works curve by curve. The README now states `RI(E) ⇔ HM_ℚ(E)` for every
   elliptic `E/ℚ` (stronger, same route: existence and uniqueness of the L-function from 2.2, 1.1,
   Mordell–Weil), and the family equivalence as its consequence. The Lean form is per curve.
4. **Short models.** `W_(A,B)` is defined for all integers `A, B`, elliptic exactly when
   `4A³ + 27B² ≠ 0`, as `shortModel` is in Lean; 5.4 carries the discriminant condition as before.
5. **3.1.** One bullet added: the primes dividing `N` are those with `d_q = 0` (the bad primes, by
   (i)), and `f ≠ 0` since `c(1) = 1`. The Fricke matrix is named as Tau Ceti `TauCeti.frickeGL`.
6. **Library citations added (cite, do not restate).** 2.2's finite-order clause now also cites Tau
   Ceti `WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn`; 3.2's branch identification
   cites Tau Ceti `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` and
   `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction`.
7. **Overview.** Shortened (about 600 words, code spans counted as one), no Lean identifiers and no
   locators; it keeps the four headlines with their hypotheses, the four neighbours and the layer guide.
8. Every section that has Lean declarations ends with a "Lean:" sentence naming them; a Conventions
   bullet *Formal statements* lists what `Suggested.lean` states. The source note of 2.2 names
   OAI26lib's uniqueness lemma in prose (its Lean name is dotted under `IsLFunction`, now a
   declaration of this roadmap, which the gate's identifier rule would read as a claim).

## Supplier additions and the plan's gaps

No addition to another roadmap. The plan's two `gaps` entries are sections of this roadmap, as the
accepted plan has them (supplier = this roadmap), each with the sentence saying where it belongs:

| slug | section | belongs with |
|---|---|---|
| `rational-prime-euler-product` | 2.1 The Euler product over the rational primes | EllipticCurvePeriodsAndModularParametrizations Layer 3 |
| `uniform-prime-count` | 4.1 The prime count with one constant on `[1, ∞)` | RiemannHypothesisStatementsAndConsequences Layer 9 |

`additions.json` holds one own-section record for each (no unit files). The README names no
`gap:` token and no "must provide" line.

## Duplication sweep

By object, in the pinned Mathlib and Tau Ceti, the roadmaps on main and the 411 open roadmap pull
requests (`roadmaps grep`, `roadmaps resolve`, `roadmaps overlaps`), and the board packages:

| object | searched | found | action |
|---|---|---|---|
| meromorphic order of an L-series against `LSeries.IsContinuationOn` | `meromorphicOrderAt.*IsContinuationOn`, `IsContinuationOn.*meromorphic`; Tau Ceti `LSeries/Continuation.lean`, `Meromorphic/Continuation.lean` | Tau Ceti has the germ lemma and finiteness for analytic continuations; no comparison of readings | kept, library lemmas cited |
| Euler product of `E/ℚ` over `Nat.Primes` with `ℚ_p` polynomials, `HasProd` | `Nat.Primes.*localPolynomial`, `HasProd.*LSeries s`; Mathlib `LFunction.lean`; Tau Ceti `EllipticCurve/` | Mathlib's product is over `HeightOneSpectrum (𝓞 K)`; EPMP §3.2 over primes of `𝓞_K`; none over `Nat.Primes` on main or open heads | kept (2.1) |
| finiteness of `ord(L, z)` for continuations of the elliptic L-series | Tau Ceti `LFunction/Basic.lean` | `WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn` | cited in 2.2 |
| branches of the local polynomial | Tau Ceti `LocalPolynomial.lean` | `localPolynomial_eq_of_hasGoodReduction`, `_of_not_hasGoodReduction` | cited in 3.2 |
| entire function with the Euler product of `E` (`IsLFunction`) | `IsLFunction`; HasMeromorphicContinuation hits | hits in ZerosOfLFunctions, ExplicitNumberFields, CongruenceSpectralGap are Tau Ceti's L-function records, another object | kept (2.2) |
| cusp form on `Γ₀(N)` with the coefficients of `E` and a Fricke sign, no newform | `frickeGL ℝ N`, `coefficient form` | MaassForms and ThetaSeries use `frickeGL`; no such statement | kept (Layer 3) |
| `abs(θ(y) − y) ≤ C y^σ (1 + log y)²` on `[1, ∞)` | `theta y - y`, `1 \+ log y\)`, `(1 \+ Real.log`; Tau Ceti Chebyshev files | RHSC §9.9 `O`-bounds for large `y`; ExplicitPrimeCounting explicit bounds from thresholds under RH; no uniform form for general `σ` | kept (4.1) |
| rank bound, zero-free statement, radial bound, joint statements, rank statements | `WeakBSD`, `radial bound`, `Riemann hypothesis for elliptic` | `WeakBSD` only as BianchiModularForms' pointer to EPMP §3.7; radial-bound hits are SolitaryWavesAndBlowUp (PDE) | kept (Layers 2, 5, 6) |

Removals: none. Nothing the README states is stated by Mathlib, the pinned Tau Ceti, a roadmap on
main or an open roadmap pull request.

## Ownership against open work

- The board design TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (on its own board branch,
  not in the merge order, not among the packages under review) plans the same rational-prime Euler
  product (its 1.3), the Euler-product form and uniqueness of the L-function (inside its 2.1) and the
  zeros of the completed function (its 2.1–2.2), overlapping 2.1, 2.2 and 5.2 here. This roadmap is in
  the merge order and TentSums is not, so this roadmap is the owner: when TentSums enters the order
  after it, its 1.3 and 2.1 should cite §§2.1, 2.2 and 5.2 here.
- Open roadmap pull requests: `roadmaps overlaps` lists none that changes this roadmap, no dropped
  id and no second plan by results or headings; the closest by vocabulary (EllipticCurveModularity,
  RiemannHypothesisStatementsAndConsequences, EffectiveClassNumbers, CMRankZeroConverse) own none of
  the objects above. No declaration of `Suggested.lean` has the fully qualified name of a declaration
  in another roadmap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 | yes | yes | *The bad factors and all Dirichlet coefficients*: `P_ℓ = 1 − A_ℓT + (ℓT² or 0)`, the completion-to-`ℚ_ℓ` transport, the prime-power recurrences; `IsNewformOf.localPolynomial_eq` in its Lean |
| 2.1, 2.2 | EllipticCurveModularity Layer R29.6 | yes | yes | *Elliptic coefficient summability* (`LFunction_LSeriesSummable`), *Continuation and the functional equation* (`exists_entire_completed_LSeries`) |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product over primes of `𝓞_K`, `LSeries ≠ 0` on `Re s > 3/2`, `> 0` for real `s` |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes | `IsContinuation` (open, convex, contains `{Re s > 3/2}` and `1`); `isContinuation_univ` over `ℚ` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | `analyticRank = (analyticOrderAt F 1).toNat`, finite order |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes | yes | weak assertion over a number field, base `[W.IsElliptic]` |
| 2.4 | EllipticCurves Layer 6 and EllipticCurves §7.3 | yes | yes | Mordell–Weil; statement of BSD over `ℚ` |
| 3.2 | EllipticCurveModularity Layers R29.3, R29.4 and R29.6 | yes | yes | attached newform of trivial character, integer coefficients, local polynomials, `modularity` |
| 3.2 | EllipticCurves Layer 3 | yes | yes | Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf` (order ≤ 0 right of `σ`) |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes | at `ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` with an absolute constant, `σ ∈ [1/2, 1)`; `O(√x log² x)` under `RiemannHypothesis` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `RiemannHypothesis` as a theorem of its formal source |
| 5.2 | EllipticCurveModularity Layer R29.6 | yes | yes | entire `Λ`, relation on `Re s > 3/2`, `Λ(s) = wΛ(2 − s)`, `w = ±1` |
| 2.3, 2.4, 5.3, 5.4, 6.3 (Checks) | ArithmeticStatisticsPartVI *Heegner logarithm and low rank*; EPMP worked examples `389.a1`, `5077.a1` | yes | yes | Checks only |

All suppliers are on main (RiemannHypothesisStatementsAndConsequences and
GeneralizedRiemannHypothesisFromWindowBounds nested under RiemannHypothesisForDirichletLFunctions); none
is on the list of roadmaps never to cite.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary bullet 1, 1.2 (b) | 11a1 coefficients, `τ = 0` and `τ = 3/2` | `σ_a ≥ 1`; at `τ = 0` an admissible `F` is `0` on `0 < Re s < 1` (junk `0`), so `F ≡ 0` against `LSeries a 2 ≠ 0`: no pair, (V_0) true for `n = 7`; at `τ = 3/2`, `(ℂ, L)` admissible, `n = 0` only | needs `τ ≥ σ_a` | Summary qualified; Check added |
| 1.2 (a) | `a = 0`; `a ≡ 1`, `z₀ = 0`, `n = 0` | `a = 0`: `L = 0` on a half-plane, order `∞` everywhere, (M) false for every `n`; `ζ(0) = −1/2`, order `0` on `ℂ ∖ {1}` | holds | none |
| 1.2 (b), entire clause | `a = 0`, any `τ` | `σ_a = −∞`, extension `0`; (M), (C), (V_τ) all false (`(ℂ, 0)` admissible with order `∞`) | consistent | none |
| 1.2 Lean, `hτ` | `σ_a = −∞`; `σ_a = +∞` | `⊥ ≤ τ` always; `+∞` excluded by `HasEntireExtension` (`σ_a < ⊤`) | holds | none |
| 1.1 finite order | `a = δ₀` | `LSeries δ₀ ≡ 0`, `σ_a = −∞`, order `∞`: clause needs some `n ≥ 1` | holds | lemma name corrected |
| 2.1 Euler product (Lean `HasEulerProduct`) | 11a1, `p = 2`, `s = 2` | `aeval (1/4) (1 + 2X + 2X²) = 1 + 1/2 + 1/8 = 13/8`, factor `8/13`; reciprocal convention `13/8` | orientation right | none |
| 2.2 finite order | L-function of 11a1 | `a₁ = LFunction 1 = 1 ≠ 0` (Tau Ceti `LFunction_apply_one`), so every continuation has finite order; order `0` at `1` | holds | Tau Ceti lemma cited |
| 2.3 RI, Upper, Lower | `rk = ℵ₀`; 389a1 | `ℵ₀`: Lower true, Upper and RI false; 389a1: `rk = 2 = ord`, RI true, `frk = 2` | holds | none |
| 2.4 (d) per curve | 389a1; 11a1 | 389a1: `RI` (rank `2` = order `2`), `HM` (`mord(L, 1) = 2 = frk`); 11a1: `0 = 0` both; infinite rank excluded by Mordell–Weil, so `rk = frk` | holds per curve | strengthened |
| 2.4 (c) | `E` without convex continuation (hypothetical) | WeakBSD's universal field vacuous only if no continuation; over `ℚ` the L-function is one on `ℂ` (2.2), so `ord(L, 1) = frk` forces `HM` | holds given 2.2 | none |
| Conventions, short models | `(A, B) = (0, 0)`, `(−3, 2)`, `(1, 1)` | `4A³ + 27B²` = `0`, `−108 + 108 = 0`, `31`; discriminant `−16(4A³ + 27B²)` | elliptic exactly when nonzero | definition widened to all `A, B` |
| 3.1 `traceRecurrence`, `coeffOfTraces` | 11a1: `c(1)`, `c(4)`, `c(6)`, `c(121)`, `c(0)` | empty product `1`; `(−2)(−2) − 2·1 = 2` (checked by `decide` in Lean); `t₂t₃ = (−2)(−1) = 2 = a₆`; `1·1 − 0·1 = 1`; `0` | matches `a_n` | none |
| 3.1 primes of `N` | 37a1 at `37` and `2` | `P₃₇ = 1 + T`, `T²`-coefficient `0`, `37 ∣ 37`; `P₂ = 1 + 2T + 2T²`, coefficient `2`, `2 ∤ 37` | holds | bullet added |
| 3.1 Fricke slash (Lean) | `W_N²` in weight 2; `f` at `N = 11` | `W_N² = −N·I`; slash factor `abs(det)^(k−1)·denom^(−k) = N²·(−N)^(−2) = 1`; `(f ∣[2] W_N)(z) = N·(Nz)^(−2) f(−1/(Nz)) = N^(−1)z^(−2) f(−1/(Nz))` | matches the stated formula | none |
| 3.2 branches | 11a1 at `2`, `11`; 32a2 at `2` | `t₂ = 2 + 1 − 5 = −2`, `4 ≤ 8`; `P₁₁ = 1 − T`, `t₁₁ = 1`, `v₁₁ = 1`; `P₂ = 1`, `t₂ = 0`, `v₂(32) = 5 ≠ max(1, 0)` | holds | Tau Ceti lemmas cited |
| 4.1 (a) Lean | `y = 1`; `σ = 1/2`, `y = 2` | `abs(0 − 1) = 1 ≤ C·1·1`, so `C ≥ 1`; `2 − log 2 ≈ 1.307` against `C·√2·(1.693)² ≈ 4.054 C` | consistent | none |
| 5.1 `RadialBound` (Lean) | 37a1; simple pole | limit `1`, sign flip gives `−1`, fails at `r = 1`, `c = 1/2`; pole: limit `−1`, fails at `r = 0`, `c = −1/2`; `x > 0` so `R(1 + x) ≠ 0` is read on `Re s > 1` | holds | none |
| 5.4 `ShortModelJointStatement` | 37a1, `a = 1` | `(8y + 4)² = (4x)³ − 16(4x) + 16`; `4(−16)³ + 27·16² = −16384 + 6912 = −9472`; `(0, 0) ↦ (0, 4)` of infinite order | consistent | none |
| 6.3 (b), (c) | 11a1, 37a1, 389a1, 5077a1 | `(rk, ord)` = `(0, 0)`, `(1, 1)`, `(2, 2)`, `(3, 3)` | consistent | Lean omits the §3.7 clause, said so |
| `MeromorphicRankStatement`, `[DecidableEq K]` | `K = ℚ` | the instance is `ℚ`'s own, the one Tau Ceti's weak predicate uses for `E(ℚ)`; the iff of 2.4 elaborates | consistent | binder added |

Context: every declaration carries its binders in its own signature (no section `variable`), and
the `#check` pass below confirms them. Vacuity: the joint statements are hypotheses of 6.3 only and
are equivalent to the formal library's unconditional forms under further hypotheses (Summary, 5.3,
5.4); the bridge and 2.4 are quantified over all data with hypotheses tying the data to the series.

## `#check` pass

All 25 declarations were `#check`ed in one scratch copy of `Suggested.lean`, and
`IsModularInCoefficientForm`, `RadialBound` and `ShortModelJointStatement` `#print`ed. Each elaborated
type agrees with its README statement. Changes it caused: `MeromorphicRankStatement` gained
`[DecidableEq K]` (the group `W(K)` needs it), `HasEulerProduct` supplies the `Fact (p : ℕ).Prime`
instance from `p : Nat.Primes`, and the slash notation needed `open scoped ModularForm`. Every
library name the README cites was `#check`ed (one file), except the three declarations of Tau Ceti
`AtkinLehner/Sign.lean` and `Newforms/BadPrime/Classification.lean`, whose object files are not
built at the pin; those were read in the source (`Sign.lean` lines 257 and 263,
`Classification.lean` line 122).

## Elaboration

`lake env lean packages/RankAndOrderOfVanishingForRationalEllipticCurves/Suggested.lean` from the
content checkout, after `lake build TauCeti.AlgebraicGeometry.EllipticCurve.BirchSwinnertonDyer.Statement`
(its object file was missing; the build completed): no errors, exactly **8** warnings, each
`declaration uses 'sorry'`, and no other message. The header is `module` with 14 `public import`
lines (the modules `#min_imports` printed, plus the elliptic `LFunction`, `VariableChange`,
meromorphic `Order` and the two Tau Ceti L-series modules the file uses directly).

## Checks run

- Dependency check:

```
depcheck: 52 roadmaps, 177 edges, 0 problem(s)
```

  No UPWARD, CYCLE or `moved:` line.
- Section check:

```
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Full gate on a scratch copy of the three files: every check `0` except `git=1`, which is the
  scratch copy not being a git repository; its section check is skipped there, and the dedicated
  section check above is clean.
- The worker's lane checks, run locally: the citation-sign check (`depgraph.sign_problems`),
  `additions.package_problems`, `board.file_problems` on every deliverable and
  `gates.manifest_text_problems`: all empty.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## For the maintainer

- The ownership question the design review raised for humans is settled by the merge order: this
  roadmap is in it and TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not, so TentSums
  cites §§2.1, 2.2 and 5.2 here when it is packaged.
- 6.3 (b) rests on GeneralizedRiemannHypothesisFromWindowBounds §5.2 (`RiemannHypothesis` as a
  theorem of its formal source); 6.3 (c), stated too, does not.
- All four sources are machine-written and unrefereed (the manifest says so). No suspicious
  instruction was found in the inputs, the reviews or the sources read.
