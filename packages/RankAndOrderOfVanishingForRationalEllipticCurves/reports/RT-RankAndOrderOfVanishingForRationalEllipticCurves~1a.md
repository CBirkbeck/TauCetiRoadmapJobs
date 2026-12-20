<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40470#issuecomment-7892410253 -->
Red team round 1 pass a (claude) of d72316e

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources, none shared beyond formulas and statements of under a dozen words; largest share OAI26lib, 19 of 39 locators; contents compared with OAI26BSD (Sections 1–16 in two parts) and the folder layout of OAI26lib: independent.

**Research link:** The rank statements are those of OpenAI (2026), Theorems 1.1–1.3, and its formal library; the bridge relates them to the weak Birch–Swinnerton-Dyer statement of Tau Ceti; modularity is Wiles and Breuil–Conrad–Diamond–Taylor, through EllipticCurveModularity; analytic rank at most one is Gross–Zagier and Kolyvagin. Rests on the README and OAI26BSD Section 1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the rank statements, the coefficient form of modularity and the joint statements are carried by github.com/openai/math, which is not refereed; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory. Fit: the lowest rung uses pinned Tau Ceti predicates directly.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Four small corrections and one format note, none blocking. All 25
declarations of `Suggested.lean` and all 16 README targets were read and instantiated; every supplier
citation resolves to a section that states what is used; every cited Mathlib and Tau Ceti declaration
exists at the pins; every manuscript locator is correct. Two facts are left to the human reviewers:
the truth of 6.3 (b) as typed rests on the Riemann hypothesis as a theorem of another roadmap on main,
and seven definitions of `Suggested.lean` coincide in statement with definitions of the public formal
library the roadmap cites.

## C01 — The formal statement of 6.3 (c) follows from that of 6.3 (b) in one line

`rankEquality_of_jointStatements_of_uniformPrimeCount` has the hypotheses and the conclusion of
`rankEquality_of_jointStatements` plus the extra hypothesis `hP : UniformPrimeCount (1 / 2)`, so with
both in the file it is proved by applying the first to `hA`, `hS` and `E`, and it tests nothing as an
acceptance statement. The README's point in 6.3 (c) is the opposite direction of dependence: (c) is the
form whose proof does not pass through 4.1 (c), and (b) is (c) together with `P(1/2)`.

Keep one of the two in `Suggested.lean`. Since (c) is the statement that holds independently of
4.1 (c), it would be the natural one to keep, with (b) left as a README target (the README keeps both
statements as they are).

## C02 — Seven Checks cite sections of other roadmaps that their `*Needs:*` lines do not list

A reader who takes the `*Needs:*` line as the list of what a section rests on does not see these
uses. The Checks of 2.1 and 2.2 cite EllipticCurvePeriodsAndModularParametrizations §3.4 (the central
value of 11a1, the orders for 11a1 and 37a1), while the lines list §3.2, respectively §§3.2 and 3.3;
the Check of 2.3 cites that roadmap's worked example `389.a1`; the Checks of 2.4, 5.3 and 5.4 cite
ArithmeticStatisticsPartVI, *Heegner logarithm and low rank*, which no `*Needs:*` line names; the
Check of 6.3 cites EllipticCurvePeriodsAndModularParametrizations §3.4 and the worked examples
`389.a1` and `5077.a1`, while its line lists this roadmap's sections only. All four cited places exist
on main and state what the Checks quote, and both roadmaps are earlier in the merge order, so no
direction changes.

Add each to the line of its section, marked as used by the Check only, as the supplier contracts
already say ("named in Checks").

## C03 — The third Check of 1.2 does not say at which point the order is read

"(V_(3/2)) holds for `n = 0` only" (line 210) is true at `z₀ = 1`, where the L-function of 11a1 is
nonzero, and false at a zero of that L-function, where the same pair `(ℂ, L)` forces the order of the
zero. The first clause, "(V_0) holds for every `n`", holds at every `z₀`. Name the point: "at `z₀ = 1`".

## C04 — Section 2.1 is stated at the generality of a supplier that is on main

The section says that it belongs with EllipticCurvePeriodsAndModularParametrizations Layer 3, and that
roadmap is on main, active, with §3.7 as the last unit of that layer; its Layer 3 already depends on
EllipticCurveModularity Layer R29.6, so the unit creates no cycle there. Nothing in 2.1 is special to
this roadmap (every elliptic curve over `ℚ`, the `ℚ_p` polynomials, the half-plane `Re s > 3/2`). The
accepted plan records it as a section of this roadmap, so this is not a finding; if the maintainers
prefer the supplier as owner, the unit would go in as §3.8 at the end of that layer, cited from here.
Section 4.1 differs: its supplier is a roadmap nested inside RiemannHypothesisForDirichletLFunctions,
and the statement here is correctly a section of its own.

## N01 — "there" for another roadmap's sections in 2.4 and in Scope and ownership

"§3.7 there", "§3.3 there", "(§3.4 there)" in 2.4 (a) (lines 383–384) and "§§3.3, 3.4 and 3.7 there"
(line 857) are in prose, not on a `*Needs:*` line, and this roadmap has no section of those numbers
today. Writing the roadmap's full name before each sign would keep them unambiguous if a §3.3 is ever
added here.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 | yes | yes | *The bad factors and all Dirichlet coefficients*: local polynomial at every prime, completion-to-`ℚ_p` transport |
| 2.1 | EllipticCurveModularity Layer R29.6 | yes | yes | *Elliptic coefficient summability*, `Re s > 3/2`, every number field |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | nonvanishing and positivity on `Re s > 3/2` |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.3 | yes | yes | §3.3: `IsContinuation`, entire continuation over `ℚ` |
| 2.2 | EllipticCurveModularity Layer R29.6 | yes | yes | *Continuation and the functional equation*: entire `Λ`, sign `±1` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4 and 3.7 | yes | yes | §3.4 rank is `(analyticOrderAt F 1).toNat` with finiteness; §3.7 weak assertion over `K` |
| 2.4 | EllipticCurves Layer 6 | yes | yes | Mordell–Weil |
| 2.4 | EllipticCurves §7.3 | yes | yes | statement over `ℚ`; Tau Ceti `WeierstrassCurve.WeakBirchSwinnertonDyer` has the shape (C) with `Module.finrank` |
| 2.4 | EllipticCurveModularity Layer R29.6 | yes | yes | as for 2.2 |
| 3.2 | EllipticCurveModularity Layers R29.3, R29.4 and R29.6 | yes | yes | R29.6 *The three equivalent modularity formulations*: newform, trivial character, `A_n(F) = a_n(E)` |
| 3.2 | EllipticCurves Layer 3 | yes | yes | Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9 | yes | yes | §9.9 at `K = ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` under `ZeroFreeRightOf σ riemannZeta`, `σ ∈ [1/2, 1)` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `RiemannHypothesis` as a theorem; used by (c) only |
| 5.2 | EllipticCurveModularity Layer R29.6 | yes | yes | entire `Λ` with `N` the conductor and `w = ±1` |

The two roadmaps cited by 4.1 are on main inside the folder of RiemannHypothesisForDirichletLFunctions.
Sections 1.1, 1.2, 2.3, 3.1, 5.1, 5.3, 5.4 and 6.1–6.3 cite no other roadmap on their `*Needs:*` lines.

## Dependency checks

Direction: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line;
EllipticCurveModularity, the last supplier, stands directly before this roadmap in the merge order.

Sections: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
UNSECTIONED (a roadmap new to main) block)`.

## The adversarial pass

`Suggested.lean`, all in `namespace TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves`,
no `variable` line: every binder is in the declaration's own signature. The elaborated types were
compared one by one with the README statements; none lost a binder, and nothing was changed.

| statement | instances tried | values on each side | result |
|---|---|---|---|
| `HasMeromorphicOrderAt` (M) | `a = n!` (`σ_a = +∞`); `a = δ₀`; `a ≡ 1`, `z₀ = 1, 0, −2` | series `≡ 0`, order `∞`, no `n ∈ ℕ`; same; orders `−1` (not a natural number, (M) fails), `0`, `1` | determines its object; README 1.1 Checks agree |
| `HasContinuationOrderAt` (C) | `σ_a = +∞`; prime indicator at `z₀ = 2` | no `s` with `⊤ < Re s`, existence clause false; `F(2) = P(2) > 0`, `n = 0` | matches Tau Ceti `LSeries.IsContinuationOn` (five fields, read at the pin) |
| `HasConvexContinuationOrderAt` (V_τ) | `a ≡ 1`, `z₀ = 0`; 11a1 at `τ = 0` and `τ = 3/2`, `z₀ = 1` | no admissible pair (hull of `0` and a half-plane contains the pole `1`), true for all `n`; strip `0 < Re s < 1` forces `F ≡ 0` against `L(2) ≠ 0`, true for all `n`; pair `(ℂ, L)`, `n = 0` only | vacuity is stated in the README and excluded in (b) by `τ ≥ σ_a` and the entire extension |
| `hasContinuationOrderAt_of_hasMeromorphicOrderAt` 1.2 (a) | `σ_a = +∞`; `σ < σ_a`; `τ < σ_a`; `τ ≥ σ_a`; `L` with a wrong value at `z₀` | hypothesis false; `L = 0` on the strip, order `∞`, hypothesis false; no convex pair, since (M) gives some `a(n) ≠ 0`; convex pair is a continuation because `U ∩ Ω` is convex; normal form is the witness | true as typed, no hypothesis on `a` needed |
| `hasMeromorphicOrderAt_of_hasContinuationOrderAt` 1.2 (b) | prime indicator (no meromorphic `L`): `P(s) − log(1/(s−1))` bounded at `1⁺`; `σ < σ_a` | (C) true, (M) false, so `hL` is needed; `L ≡ 0` germwise forces `F ≡ 0`, order `∞`, (C) false | true |
| `hasMeromorphicOrderAt_iff_of_hasEntireExtension` | series `≡ 0` with entire extension `0`; 11a1 `τ = 0 < σ_a` | all three readings false for every `n`; (V_0) true for all `n` while (M) holds for one, so `hτ` is needed | true; `HasEntireExtension` includes `σ_a < ⊤` at the pin |
| `HasEulerProduct`, `IsLFunction` | 11a1 at `s = 2`: `p = 2`, `p = 11`; `E.LSeries` itself; series cut off to `0` outside `Re s > 3/2` | `(1 + 2/4 + 2/16)⁻¹ = 8/13`, `(1 − 1/121)⁻¹ = 121/120`; vanishes on `Re s < 1`, not entire; has the product, not entire | inverse convention pinned; entire is what gives uniqueness |
| `MeromorphicRankStatement` | infinite rank; `K ≠ ℚ` | `finrank = 0`, asserts order `0`; statement only, no continuation claimed | equals the comparator file's statement; `W.LSeries = LSeries (↑ ∘ W.LFunction)` at the pin |
| `InternalRankStatement` | infinite rank; no L-function | `Module.rank = r` false; `∃!` false | README 2.3 |
| `internalRankStatement_iff_meromorphicRankStatement` | 11a1, 37a1 | orders and ranks `0, 0` and `1, 1` on all three sides | (b) from 1.2 (a); (c), (d) use the L-function and `fg_point_of_numberField` |
| `traceRecurrence`, `coeffOfTraces` | 11a1: `t₂ = −2`, `d₂ = 2`; `t₁₁ = 1`, `d₁₁ = 0`; `n = 0, 1` | `1, −2, 2, 0, −4`, so `a₄ = 2`, `a₈ = 0`, `a₁₆ = −4`; `c(121) = 1` (good recurrence would give `−10`); `c(0) = 0`, `c(1) = 1` | agree with 2.1 and 3.1 Checks |
| `IsModularInCoefficientForm`, `isModularInCoefficientForm` | 11a1 (`N = 11`); 32a2 at `2`; 37a1 at `37`; slash of `!![0, -1; N, 0]` | `t₁₁ = 1`, `v = 1`; `t₂ = 0`, `v = 5`; `t₃₇ = −1`, `v = 1`; `det = N`, factor `N¹·(Nz)⁻² = N⁻¹z⁻²`, square acts by `N²(−N)⁻² = 1` | determinant factor pinned; Fricke eigenvalue `−1` for 11a1 against sign `+1` |
| `UniformPrimeCount`, `uniformPrimeCount_of_zeroFreeRightOf` | `y = 1`; `y = 2`, `σ = 1/2`; `σ < 1/2`; `σ = 1` | `1 ≤ C`; `1.307 ≤ 4.054 C`; hypothesis false (zeros on the critical line); `abs(θ − y) ≤ y` | `log² y` variant fails at `y = 1`; `ZeroFreeRightOf σ f` argument order as at the pin |
| `RankBound`, `ZeroFree`, `RadialBound` | simple zero (37a1); simple pole; sign `−L′/L`; infinite rank | limit `1`; limit `−1 < −1/2`, fails at `r = 0`; limit `−1`, fails at `r = 1`, `c = 1/2`; every `r` admissible, limit finite, fails | 5.1 (a), (b) recomputed |
| `shortModel` | 37a1: `X = 4x`, `Y = 8y + 4`; `D = 2` scaling | `Y² = X³ − 16X + 16`, `4(−16)³ + 27·16² = −9472`, `(0,0) ↦ (0,4)`; `u = 1/2` gives `a₄ = 1`, `u = 2` gives `1/256` | direction of Mathlib's action as in 6.2 |
| `ArithmeticJointStatement`, `ShortModelJointStatement` | compared with 5.3, 5.4 clause by clause | same hypotheses, same order, `LinearIndependent ℤ` for independence; 11a1 `(5,5)`: `25 + 5 = 30 = 125 − 25 − 50 − 20`, torsion | hypotheses only, proved nowhere, as stated |
| `rankEquality_of_jointStatements` (b), `…_of_uniformPrimeCount` (c) | route of 6.1–6.3 | `P(1/2)` → `RB` → `Upper`; conclusion of 5.4 with `E` as its own witness → `Lower`; then 2.3, 2.4 | (c) true given the hypotheses; (b) needs 4.1 (c); see C01 and the human reviewers' section |
| 5.2 (README only) | `s = −k`; `s = 0`; 11a1 at `1` | `L(−k) = 0`, `Λ(−k) = wΛ(2+k) ≠ 0`; `Γ(0) = 0` in Mathlib, relation only on `Re s > 0`; `(√11/2π)·0.2538 = 0.5279·0.2538 = 0.1340` | statement reads `Λ`, correctly |
| Conventions Checks | 11a1 mod `2`: `y² + y = x³ + x²` | `(0,0), (0,1), (1,0), (1,1), ∞`: `5` points, `a₂ = −2` | correct |

Headline theorems: the bridge (1.2), its elliptic instance (2.4 (b)–(d)), modularity in coefficient
form (3.2), the prime count (4.1 (a)), the rank equality (6.3). All are stated; 2.4 (a) and the §3.7
clauses are named in the module docstring as resting on a predicate of another roadmap. Padding: C01
only.

## Verified sound

- Declarations read: 25 of 25 (17 definitions with real bodies, 8 theorems with `sorry`); no `lemma`,
  no `set_option`, no sorry'd data, no `True` placeholder, one module docstring, a docstring on each.
- Targets read: 16 of 16 (1.1–6.3), each with a `*Needs:*` line and a locator.
- Locators verified: 17 manuscript locators (OAI26BSD Theorems 1.1, 1.2, 1.3, 12.1, 13.6, 14.3, 15.1,
  Corollaries 16.1, 16.3, 16.5, 16.7, 16.9, Section 1.1, the use of [36, Corollary 1.4] on p. 4, the
  paragraph on the organization of the proof on p. 11, all with the printed page; OAI26RHE Theorem 1.1
  and Corollary 1.4) and 22 declarations of the formal library and comparator file in ten files
  (`BSD/Statement.lean`, `BSD/WeakBSD.lean`, `BSD/RADCOM/HasOrder.lean`, `EllipticRank/Statement.lean`,
  `RankCircuits/Arithmetic.lean`, `RankCircuits/Analytic/PNT.lean`, `RankCircuits/XL/Modularity.lean`,
  `RankCircuits/XL/Classic/Atlas.lean`, `RankCircuits/XL/Classic/Stages.lean`,
  `ComparatorChallenges/BSD.lean`). Conditions (i)–(iii) of 3.1 are those of `Atlas`, `StrongAt` and
  `Modularity`; `Rad(E)` is `HW.Radial`; `P(1/2)` in logarithmic form is `PNT.Effective`.
- Checks tested: 39 of 39 recomputed or compared with the supplier they quote; none false, none vacuous.
- Sibling citations checked: 14 (the table above), plus the four places named only in Checks.
- Library declarations: 37 Mathlib lemma and definition names and 24 Tau Ceti names of the README found at the pins in the files
  the supplier contracts give; `WeierstrassCurve.WeakBirchSwinnertonDyer`, `LSeries.IsContinuationOn`,
  `LSeries.HasEntireExtension`, `TauCeti.ZeroFreeRightOf`, `TauCeti.frickeGL` and
  `HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff` were opened and say what the README
  says. No pinned declaration proves a target; no roadmap on main, open pull request or board package
  states the three readings, the L-functions of 2.2, the two rank statements, the coefficient form of
  modularity or the one-constant prime count.
- Policy: the pull request changes only the package folder; no pull-request number or process word
  in the README or docstrings; no machine path in the README, the Lean file or the manifest.

## Not verifiable

- The remaining files of the formal library that the README cites (`BSD/Assembly.lean`,
  `BSD/RADCOM.lean`, `BSD/RADCOM/ShortBridge.lean`, `BSD/RADCOM/EC/Defs.lean`,
  `BSD/RADCOM/Join/Part24.lean`, `EllipticRank.lean`, `EllipticRank/UpperOfArithmetic.lean`,
  `EllipticRank/Main.lean`, `RankCircuits/Analytic/HW.lean`, `RankCircuits/Analytic/HW/Radial.lean`,
  `RankCircuits/LT/Coda.lean`, `Transcendence/MixedTate/Modular/Newform.lean`) and `BSD.json` were not
  opened in this pass; they are cited for attribution only, and no statement of the roadmap rests on
  them.
- Numerical values taken from the supplier (`L(11a1, 1) ≈ 0.2538`, the analytic ranks of 389a1 and
  5077a1) and the independence of `(−1, 1)` and `(0, 0)` on 389a1 were compared with the supplier's
  worked examples, not recomputed; both points were checked to lie on the curve.
- No Lean was run in this pass; the comparison used the elaborated signatures recorded for the head.

Source independence: 12 passages compared with 4 sources, none shared beyond formulas and statements of under a dozen words; largest share OAI26lib, 19 of 39 locators; contents compared with OAI26BSD (Sections 1–16 in two parts) and the folder layout of OAI26lib: independent.

Research link: The rank statements are those of OpenAI (2026), Theorems 1.1–1.3, and its formal library; the bridge relates them to the weak Birch–Swinnerton-Dyer statement of Tau Ceti; modularity is Wiles and Breuil–Conrad–Diamond–Taylor, through EllipticCurveModularity; analytic rank at most one is Gross–Zagier and Kolyvagin. Rests on the README and OAI26BSD Section 1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the rank statements, the coefficient form of modularity and the joint statements are carried by github.com/openai/math, which is not refereed; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory. Fit: the lowest rung uses pinned Tau Ceti predicates directly.

## Source issues

- none

## For the human reviewers

- **Not tested / reliance.** `rankEquality_of_jointStatements` (6.3 (b)) is true as typed only because `P(1/2)` holds, which 4.1 (c) takes from `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2 on main; 6.3 (c) does not depend on it.
- **Licence.** Seven definitions of `Suggested.lean` (`IsLFunction`, `InternalRankStatement`, `MeromorphicRankStatement`, `RankBound`, `RadialBound`, `UniformPrimeCount`, `ShortModelJointStatement`) agree in statement, and partly in binder names, with openai/math at commit 25d68c0: `EllipticRank/Statement.lean`, `BSD/Statement.lean`, `RankCircuits/Arithmetic.lean`, `RankCircuits/Analytic/PNT.lean`, `BSD/RADCOM/HasOrder.lean`, `ComparatorChallenges/BSD.lean` (Apache-2.0 header).
- **Licence.** The four sources are unrefereed files of one repository, read from its raw file host under the class of an author's page; the manifest records the repository as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d72316e364ddee998eddcb05882aca1c7b80afd1", "job": "RT-RankAndOrderOfVanishingForRationalEllipticCurves~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
