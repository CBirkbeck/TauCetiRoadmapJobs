# PKG-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions

Package of the accepted design (6 layers, 22 targets of the plan, one plan gap), written out as
`packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/README.md` (6 layers, 23 sections: the
22 targets and the gap's own section 2.3), `Suggested.lean` (18 declarations, 9 `sorry`),
`metadata.toml` (`topic = "math.NT"`, `core = true`), `sources.toml` (5 sources, all certified) and
`additions.json` (one own-section record). `design/plan.json` is unchanged.

## Headline theorems

| headline | section | status |
|---|---|---|
| Zero criterion: a tent sum of subexponential growth (two-sided) excludes zeros and poles of the function whose negative logarithmic derivative is the Dirichlet series | 3.4 | stated: `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum` |
| Elliptic Riemann hypothesis for `E` over `ℚ` from tent sums of subexponential growth for one width in `(0, log 2]` | 4.2 | stated: `ellipticRiemannHypothesis_of_integrableOn_tentSum` |
| Number fields: neither zeros nor poles on `Re s > 1` for every meromorphic extension of `W.LSeries` | 4.3 | stated: `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum_numberField` (first sentence of 4.3) |
| Explicit formula for tent sums of a record whose entire completion has order at most one | 5.2 | stated: `hasSum_tentSum_of_isEulerSum` |
| Riemann hypothesis of a record from tent sums, with no order hypothesis | 5.3, (v) ⇒ (i) | stated: `generalizedRiemannHypothesis_of_integrableOn_tentSum` |
| Equivalence of the Riemann hypothesis of a record with bounded tent sums | 5.3 | stated: `tfae_generalizedRiemannHypothesis_tentSum` |
| For every `E`: elliptic Riemann hypothesis ⇔ tent hypothesis ⇔ bounded for every width ⇔ bounded for one width in `(0, log 2]` | 5.5 | stated: `tfae_ellipticRiemannHypothesis_tentSum` |
| Centre term `T_(E,h)(x) + r h²` bounded uniformly in the width | 5.5 | stated: `exists_norm_tentSum_add_le_of_ellipticRiemannHypothesis` |
| Weighted count `−R(x) = (r/2)x² + (log(2π/√N) + γ)x + O(1)` | 5.7 | stated: `exists_norm_neg_rampSum_sub_le_of_ellipticRiemannHypothesis` |
| Critical line for `Sym^m E` given `(CFE_m)` and bounded tent sums | 6.3 | not statable at the pins: no completed symmetric-power L-function (Weil–Deligne factors at bad primes, conductor, Hodge gamma factor); the pins have only `TauCeti.symPowerEulerFactor`, the good-prime factor. Named in the module docstring. |

Definitions kept, each needed by a headline: `frobeniusPowerSum`, `ellipticVonMangoldt` (1.1, 1.2),
`IsEllipticCompletion`, `EllipticRiemannHypothesis` (2.1, 2.2), `tent`, `tentKernel`, `tentSum`,
`rampSum` (3.1), `IsEulerSum` (5.1). None has a `sorry` body. The finite-order section 2.3 is an
input, not a headline, and stays in the README.

## Corrections and changes against the accepted design

- **Review C01 (1.2 locator)**: applied. 1.2 now ends with "(OAI26RHE Section 1.1, p. 3, and Bob13
  (arXiv v1) Section 2.1, equation (1), for the expansion over `ℚ`; the form over a number field is
  derived here from the Euler product over the primes of `K`.)". Checked in the extractions: OAI26RHE
  page 3 (`OAI26RHE` line 107 onward, the `−L′/L` expansion at line 112) and Bob13 Section 2.1,
  equation (1) (`Bob13` lines 99 and 115). `sources.toml`: Bob13 `cited_for` gains 1.2 and its locator
  gains "equation (1)".
- **Review C02 (route of the finite-order unit)**: applied differently. The unit is now this roadmap's
  2.3. Its route goes through pinned declarations: Tau Ceti `CuspForm.frickeCompletedL_eq_cpow_mul_Λ`
  (`TauCeti/NumberTheory/ModularForms/LFunction/FunctionalEquation.lean`, line 230), Mathlib
  `CuspForm.isStrongFEPair` (`Mathlib/NumberTheory/ModularForms/LFunction.lean`, line 214), Tau Ceti
  `IsStrongFEPair.orderLE_Λ` (`TauCeti/NumberTheory/LSeries/MellinGrowth.lean`, line 287), and
  `TauCeti.orderLE_cpow_mul` and `TauCeti.OrderLE.mul` (`TauCeti/Analysis/Complex/GrowthOrder.lean`,
  lines 297 and 174). The split-Mellin estimate is done inside `IsStrongFEPair.orderLE_Λ`, so the route
  quotes no Γ-integral bound, and the `R = 0` defect cannot recur.
- **Review C03 (4.1 second bullet)**: applied, second option. The sentence is now a paragraph after the
  list, outside "Prove", and states the asymptotic precisely: the majorant is asymptotic to
  `2 K_h(1/2) e^(d/2)`.
- **Review N01**: applied. 2.2 and 4.1 cite Tau Ceti `TauCeti.Isogeny.LFunction_eq`
  (`TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.lean`, line 78; for elliptic curves over
  any number field), in place of "EllipticCurves Layer 7". The owner of the statement is EllipticCurves
  §7.2 ("isogenous curves have the same local Euler factors", read at content main). Scope names it,
  and the Needs lines cite the library declaration, so no scheduling edge runs to §7.2. The
  EllipticCurves contract keeps Layers 3 and 4.
- **2.1 new Check (from the adversarial pass)**: the level must be positive. With `N = 0`,
  `0^(s/2) = 0` for `s ≠ 0`, so `(L, 0)` would satisfy both relations, and the elliptic Riemann
  hypothesis would then fail for every curve. The `level_pos` field excludes this.
- **2.1 Uniqueness route**: now says why `Λ` is not identically zero (`E.LSeries` does not vanish on
  `Re s > 3/2`) and why two completions share `L` (both entire, both equal to `E.LSeries` there). The
  needs line lost 1.3 and EllipticCurvePeriodsAndModularParametrizations §3.3, which only the deleted
  bullet used.
- **5.7**: says that `N` is the level of the completion. The Lean statement is per completion, so it
  needs no conductor carrier.
- **Downstream consumers**: rewritten. The plan listed RankAndOrderOfVanishingForRationalEllipticCurves
  as a consumer, but it is earlier in the merge order (`board/merge-order/ORDER.txt` line 226, this
  roadmap line 288) and cites nothing of this roadmap. The bullets now name kinds of later work only.
- **Summary**: no Lean identifier and no section locator. The design's `WeierstrassCurve.LSeries` in the
  neighbours paragraph was replaced by prose.

## Plan gap and supplier additions

`gap:finite-order-cusp-form-completion` (supplier ZerosOfLFunctions Layer 3) is realised as **this
roadmap's own section 2.3**, "Finite order of Fricke-completed L-functions of cusp forms". It is stated
in the supplier's generality: every arithmetic subgroup, every integer weight, every positive level.
It carries the sentence "This section belongs with ZerosOfLFunctions Layer 3, beside ZerosOfLFunctions
§3.1". `additions.json` has one record: supplier = this roadmap, layer "Layer 2: …", id `2.3`, and the
title. There is no unit file. The README has no `gap:` token and no "must provide" line.

Why not an addition to ZerosOfLFunctions: the package lane's section check (`sections.check_overlay`)
writes only this README into a clone of content main and does not apply additions. A citation of the
new supplier section can therefore never resolve. I probed it on a scratch copy whose 5.4 needs line
cites `ZerosOfLFunctions §3.6`: `UNRESOLVED: …README.md:743: ZerosOfLFunctions §3.6: not in the README`
and `sections: 1 finding(s) against 18206f1ca23f`. The own section passes every check.

Duplication check for 2.3: neither main nor the open pull requests state a growth or order bound for
`frickeCompletedL`. A regular-expression search for `OrderLE` before `frickeCompletedL`, or for
"order at most one" after it, finds nothing, and neither does `IsStrongFEPair\.orderLE|orderLE_Λ`. The pinned Tau Ceti has the
general theorem for strong functional-equation pairs but not this corollary, so the section is stated
and its route cites the pinned declarations.

## Duplication removals and ownership

- **1.3, second bullet (removed)**: the `HasProd` Euler product of `E.LSeries` over `Nat.Primes` with the
  `ℚ_p` polynomials. It is RankAndOrderOfVanishingForRationalEllipticCurves §2.1, which is earlier in
  the merge order. I read it in that package's README at board commit d72316e36: "the family
  `p ↦ P_p(E, p^(−s))^(−1)` over `Nat.Primes` has product `E.LSeries s` in the sense of `HasProd`",
  `Re s > 3/2`. Deferred in Scope.
- **2.1, "Euler-product form" bullet (removed)**: an entire `L` with the Euler product is unique and
  nonzero on `Re s > 3/2`, and is a continuation of EllipticCurvePeriodsAndModularParametrizations
  §3.3. This is RankAndOrderOfVanishingForRationalEllipticCurves §2.2 (characterisation, uniqueness,
  existence, the library's continuations). Deferred in Scope.
- **Kept, with the difference stated in Scope**: 2.2 against RankAndOrderOfVanishingForRationalEllipticCurves
  §5.2. That section proves "ZF(E) holds exactly when every zero of `Λ` has real part `1`" for one
  given triple; 2.2 is this roadmap's predicate on its completions of every level and sign, with zeros
  read as meromorphic orders. 2.1's existence bullet keeps its two-line route, through
  EllipticCurveModularity Layer R29.6, which is on main.
- These deferrals appear only in Scope prose. Nothing in this roadmap uses the deferred statements, so
  no needs line cites RankAndOrderOfVanishingForRationalEllipticCurves. Such a line would also be
  UNRESOLVED in the overlay section check until that package reaches main. `roadmaps resolve` lists the
  Scope mention as "no roadmap … on main or in an open pull request", an expected lead for
  a board package that is in the merge order.
- **EllipticCurves Layer 7**: replaced by the pinned `TauCeti.Isogeny.LFunction_eq` (N01 above).
- **Ownership against open pull requests**: checked with `roadmaps grep` over the 412 open roadmap pull
  requests and main (index of 2026-12-20T17:47:29Z). Searches:
  - `Frobenius power sum` and `elliptic von Mangoldt`: no match;
  - `\btent (sum|function|weight|kernel)s?\b|τ_h\(`: only unrelated tent functions (AnalysisOnTheSierpinskiGasket, Takagi series in BanachAlgebras);
  - `Euler sum (of|c\b)|\(S5`: no Selberg-class Euler sum outside this roadmap.
  `scratch/overlaps.md` lists no pull request that changes this roadmap and no dropped id. The closest
  roadmaps (RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions,
  GeneralizedRiemannHypothesisFromWindowBounds, SelbergClassZeros, AnalyticNumberTheoryPartI,
  WeilPositivityAndLiCriterion) own only what Scope already compares (the explicit formula in Mestre's
  and Weil's forms).
- **Notions moved down from later roadmaps**: none.
- **No Suggested.lean declaration** reuses the fully qualified name of a declaration in a readable
  roadmap. The namespace is `TauCetiRoadmap.TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`.
  The completion predicate is named `IsEllipticCompletion`, not `IsCompletion`, so that the cited
  OAI26lib name `IsCompletion.zero_iff` is not read as one of this roadmap's dotted names.

## What the README could not support

- 6.3 has no Lean statement (headline table). `(CFE_m)` remains a hypothesis. For `E` with complex
  multiplication, no roadmap assembles the continuation of `Q_m` (Scope).
- 3.4 keeps the design's hypotheses `a(1) = 0` and `h ≤ log 2`, which its route uses through the
  one-sided transform of 3.2. Observation, not changed: the criterion also holds without them. The
  part of `T_h[a]` on `(−∞, 0]` is a finite sum of tents with compact support, so its Laplace transform
  is entire, and the bilateral form of 3.2 gives the same quotient `G`. A later revision could widen 3.4,
  4.2 and 5.3 (iv)–(v) to every width. The source works with small widths, and this package does not
  re-plan the accepted statements.

## Suggested.lean

- Header: `module`, then
  - `public import Mathlib.AlgebraicGeometry.EllipticCurve.LFunction`, `Mathlib.Analysis.CStarAlgebra.Classes`, `Mathlib.Analysis.Meromorphic.Divisor` and `Mathlib.NumberTheory.Harmonic.EulerMascheroni`;
  - `TauCeti.Analysis.Complex.GrowthOrder` and `TauCeti.NumberTheory.LFunctions.{Continued.Basic, Zeros.Completion.Basic, Zeros.Completion.GeneralizedRiemannHypothesis}`.

  This is the `#min_imports` suggestion plus four modules the file uses directly; the file was
  re-elaborated with this header. No `set_option`, no `lemma`, no sorry'd data.
- The olean of `TauCeti.NumberTheory.LFunctions.Zeros.Completion.GeneralizedRiemannHypothesis` (and of
  `Zeros.Completion.Basic`) was missing. It was built first with `lake build` of that module from the
  content checkout: "Build completed successfully (9012 jobs)".
- **Elaboration**: `lake env lean <Suggested.lean>` from the content checkout exits 0, with exactly
  **9** warnings `declaration uses 'sorry'` (lines 117, 134, 146, 174, 188, 207, 229, 243 and 254) and no
  other message.
- **`#check @name` pass**: all 18 declarations were `#check`ed in one scratch file. Each elaborated
  type matches its README statement: every hypothesis is in the signature, no section `variable` is
  used, and `IsEllipticCompletion` carries `N` and `w` as arguments as 2.1 says. Nothing changed.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `frobeniusPowerSum` (1.1) | `P = 1`, `1 − X`, `1 + X`, `1 + 2X + 2X²`; `j = 0` | `−X·0 = 0`; `X/(1 − X)` gives `a_j = 1`; `−X/(1 + X)` gives `(−1)^j`; `−(2X + 4X²)(1 − 2X + 2X² + 0X³ − 4X⁴)` gives `(−2, 0, 4, −8)`, the `X⁴` term `2·0 + 4·2 = 8`; coefficient at `X⁰` is `0` | agrees with 1.1 and its Checks | none |
| `ellipticVonMangoldt` (1.2) | `n = 0, 1`; 11a1 over `ℚ(√17)` | maximal ideals of `𝓞 K` have norm at least `2`, so no pair with `N𝔭^j ∈ {0, 1}`; `Λ_W(2) = −4 log 2 = −2.7726`, bound `4√2 log 2 = 3.9210`, degree-free bound `2√2 log 2 = 1.9605` | junk values are `0`; bound needs `[K : ℚ]` | locator (C01) |
| 1.3 `HasProd` bullet | text of RankAndOrderOfVanishingForRationalEllipticCurves §2.1 | same family over `Nat.Primes`, same half-plane `Re s > 3/2`, same `ℚ_p` polynomials | duplicate | deleted, Scope deferral |
| `IsEllipticCompletion` (2.1) | `N = 0`; relation on all of `ℂ`; sign | `0^(s/2) = 0` for `s ≠ 0`, so `(L, 0)` passes and `meromorphicOrderAt 0 s = ⊤ > 0` makes 2.2 false; `Γ(0) = 0` would force `Λ(0) = 0` against `Λ(0) = wΛ(2) ≠ 0`; applying the functional equation twice gives `w² = 1` | `level_pos` and the `Re s > 0` relation are needed | Check added (N = 0) |
| `EllipticRiemannHypothesis` (2.2) | `L` against `Λ`; isogeny | `L(−n) = 0` (`1/Γ`), `Λ(−n) = wΛ(2 + n) ≠ 0`; `TauCeti.Isogeny.LFunction_eq` asks `[W₁.IsElliptic] [W₂.IsElliptic]` and an isogeny over a number field | reads `Λ`; isogeny invariant | citation (N01) |
| 2.3 finite order | 11a1 on the real axis; `Γ = mellin e^(−t)`; weight `k ≤ 0`; pinned hypotheses | `log Λ(20) ≈ 10·2.3979 − 20·1.8379 + 39.3399 = 26.56` against `20^0.9 = 14.82`; `log Λ(100) ≈ 119.90 − 183.79 + 359.13 = 295.24` against `100^0.9 = 63.10`; `e^(−t) → 1` at `0` and `Γ` has poles; `f = 0` gives `0`; `frickeCompletedL_eq_cpow_mul_Λ` needs `[Γ.IsArithmetic]`, `0 < k`; `orderLE_Λ` needs `O(exp(−c u^α))` for both kernels | order exactly `1`; both kernels needed | new own section (gap) |
| 3.4 Lean statement | `a = 0`; `a = −Λ(n)/√n`, `F = 1/ζ(z + 1/2)`; `σ₁ < 0` | constant `F`, order `0`; `T ≤ 0`, `T ~ −K_h(1/2)e^(x/2)` with `K_(log 2)(1/2) = 16 sinh²(0.17329) = 0.48531`, so two-sided growth fails as it must; zeros of `K_h` at `2πik/h` on `Re z = 0` | holds; `0 ≤ σ₁` needed | none (observation above) |
| 4.2 Lean statement | hypotheses of 3.4 for `a = Λ_E(n)/n` | `a(1) = 0`; `abs(Λ_E(n)/n) ≤ 2Λ(n)/√n`, so `σ_a = 1/2`; `F(z) = L(1 + z)` nonzero on `Re z > 1/2`; zero at `s` with `Re s < 1` reflects to `2 − s` with `Re > 1` | holds | none |
| 4.3 Lean statement | `K = ℚ`; `F` only pointwise equal on `Re s > 3/2` | `F` agrees with an analytic function on an open set, so it is analytic there; `σ_a = 1/2` from `2[K : ℚ]Λ(n)/√n` | holds; `K = ℚ` is the zero-free half of 4.2 | none |
| 4.1 remark (C03) | majorant at `h = log 2` | `∫ e^(u/2)·2τ_h(d − u) du = 2e^(d/2)K_h(1/2) = 0.9706·e^(d/2)` (`K_h` even) | asymptotic stated as commentary | moved out of "Prove" |
| `IsEulerSum` (5.1) | `ζ`, `c = Λ`; wrong `c = log` | `Λ(1) = 0`; `−ζ′/ζ = LSeries Λ` on `Re s > 1`; `LSeries log = −ζ′`, which differs from `−ζ′/ζ`; `ne_zero` forces summability of `d.coeff` (a non-summable `LSeries` is `0`) | separates the right Euler sum from the wrong one | none |
| `hasSum_tentSum_of_isEulerSum` (5.2) | `ζ`; one zero; `x ≥ h` | pole of order `−1` at `1` gives `+K_h(1/2)e^(x/2)`; `g_u(x) = K_h(u)e^(ux)` once `[x − h, x + h] ⊂ [0, ∞)`; `K_h(u)e^(ux) = (e^(u(x+h)) − 2e^(ux) + e^(u(x−h)))/u²`, at most `4/abs(u)²` for `Re u ≤ 0` | sign and summability agree with 5.2 | none |
| `tfae_generalizedRiemannHypothesis_tentSum` and the (v) ⇒ (i) theorem (5.3) | (iii) ⇒ (iv); (iv) ⇒ (v); `ζ`; shift `−1/2` | `h = min(h₀/2, log 2)`; a bounded continuous function times `e^(−εx)` is integrable on `(0, ∞)`; `ζ` has a pole and `T ~ 0.4853·e^(x/2)` at `h = log 2`; shift `−1/2` gives `r = r₀ + 1` | `polarOrder = 0` and order one enter only (i) ⇒ (ii) | Lean split into two theorems |
| 5.4 (citation of 2.3) | entire completion of `d_E` | `polarOrder = 0` gives polar polynomial `1` and `entireCompletion = completed`; `N^(s/2)·2(2π)^(−s−1/2)Γ(s + 1/2) = 2N^(−1/4)·N^((s+1/2)/2)(2π)^(−(s+1/2))Γ(s + 1/2)` | order at most one via 2.3 and a translate | needs 2.3, not ZerosOfLFunctions Layer 3 |
| `tfae_ellipticRiemannHypothesis_tentSum` and the centre bound (5.5) | trivial zero `n = 1` at `h = x = 1`; pair `1 ± iu` | `K_1(−1)e^(−1) = (2 sinh(1/2))²e^(−1) = 1.0862 × 0.3679 = 0.3996 ≤ 1`; `(4/u²)(1 − cos uh)` at most `8/u²`; `analyticOrderNatAt L 1` equals the order of `d_E.continuedL` at `1/2` (shift `1/2`, not `−1/2`) | constant independent of `h` | none |
| weighted count (5.7) | 11a1; `x = 0` | `L′/L(1 + z) = r/z − (1/2) log N + log 2π + γ + O(z)`, so `−κ = log(2π/√N) + γ`; `1.837877 − 1.198948 + 0.577216 = 1.216145`; `rampSum` at `0` is `0` | agrees with OAI26RHE (1.1) | "level of its completion" |
| `tent`, `tentKernel`, `tentSum`, `rampSum` (3.1) | `z = 0`; `n = 0`; `h = 1`, `a = 1` at `2` only | `tentKernel h 0 = h²`; the sums skip `n = 0`, where `Real.log 0 = 0` would add `a(0)τ_h(x)`; `T(0) = 1 − log 2 = 0.3069` | junk values excluded | none |

## Dependency check

```
depcheck: 52 roadmaps, 179 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap is in the merge order (line 288) after all its
suppliers.

## Section check

```
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- Full gate on a scratch copy (`gate <scratch>/gatewt TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`):
  - every count is `0`, including `readme-ids-missing`, `latex`, `tex`, `statement-hygiene`, `imports`, `metadata`, `layer-ids` and `depcheck`;
  - the only exception is `git=1` ("not a git repository"), an artefact of the scratch copy.
- The worker's own checks, run locally with the worker's Python, all return `[]`:
  - `depgraph.sign_problems`;
  - `additions.package_problems`;
  - `board.file_problems` for each of the five deliverables;
  - `gates.manifest_text_problems`.
- `roadmaps resolve`: one lead, the Scope mention of RankAndOrderOfVanishingForRationalEllipticCurves
  §2.1, a board package (see above). Every backticked library name in the README was also grepped at
  the pins, since the resolver had no pinned packages on this host. Each one exists. The names not
  found in Mathlib or Tau Ceti are:
  - mathematical notation;
  - file names;
  - the cited OAI26lib names `HW.IsLFunction`, `HW.EllipticRH` and `CompletionExistence`, attributed to that library;
  - this roadmap's Suggested.lean declarations.
- Supplier citations: content main is 18206f1, the commit at which the accepting review checked every
  needs citation; none changed. New in this package:
  - EllipticCurves §7.2 (Scope prose): heading "7.2 The BSD quotient and Cassels' isogeny-invariance", which proves that isogenous curves have the same local Euler factors;
  - ZerosOfLFunctions §3.1 (the sentence placing 2.3): heading "3.1 Finite order from split Mellin integrals";
  - RankAndOrderOfVanishingForRationalEllipticCurves §§2.1, 2.2 and 5.2 (Scope prose only), read at board commit d72316e36.

## Sources

No new fetch. `sources.toml`:
- OAI26lib's locator drops `HW.Euler`, which the README no longer cites;
- Bob13 adds equation (1) and `cited_for` 1.2.

All five entries stay `certified`. No `needs-references.toml` request.

## Notes for the maintainers

- Once RankAndOrderOfVanishingForRationalEllipticCurves reaches main, 2.1 could cite its §2.2 for the
  identification of the function `L` of a completion with its L-functions. No statement here depends on
  that.
- The gap's own section 2.3 exists because the package lane's overlay section check applies no
  supplier additions (probe above). Moving it to ZerosOfLFunctions Layer 3 is a later revision, with
  5.4's needs line citing the new id there.
