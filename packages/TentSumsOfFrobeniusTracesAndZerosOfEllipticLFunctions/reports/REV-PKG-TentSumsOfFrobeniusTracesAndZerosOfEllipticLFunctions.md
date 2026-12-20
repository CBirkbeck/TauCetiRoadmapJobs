<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40489#issuecomment-7892191581 -->
Review (claude) of 302deb1

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for two headlines: the tent criterion (3.4, 4.2) and the symmetric-power statement (6.3) are carried only by OAI26RHE, an unrefereed preprint; its Lean guide says the symmetric powers are not formalised, and the 40 Lean files of that repository read here hold no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on Mestre, Compositio Math. 58 (1986), venue read on the Numdam copy; Suzuki (Int. J. Number Theory, 2025) and Bober (ANTS X, 2013), venues from the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 5 sources (OAI26RHE, OAI26lib, Mes86, Bob13, Suz22), none shared beyond formulas, standard names and runs of at most five words (the parenthesis on the unitary normalisation in 6.1 against OAI26RHE line 49609 is the closest); largest share OAI26RHE, 21 of 32 locators; contents compared with OAI26RHE: independent (the roadmap draws on its Sections 1.1–1.2 and 11.3–11.5; the source proves its explicit formula before the deduction and the roadmap after it, and Layers 2, 3 and 5.1–5.3 have no section of the source as counterpart).

**Research link:** Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), which Bober (2013) uses to bound analytic ranks. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the tent criterion and the symmetric-power statement are carried only by an unrefereed preprint, and the Lean files read hold no tent sum. The package is accepted: I recomputed every statement, Check and worked value of the six layers, read all fifteen sampled targets at their locators, opened every cited library declaration at the pins and every cited supplier section, and found no false statement, no missing hypothesis and no unowned prerequisite. `Suggested.lean` elaborates with `sorry` as its only warning and none of its nine theorems is padding. There are three small corrections and three format notes, none blocking.

## C01 — The equivalence of 2.2 between the elliptic Riemann hypothesis and the zero-freeness of `L` on `Re s > 1` is also proved by RankAndOrderOfVanishingForRationalEllipticCurves §5.2, which is earlier in the merge order, and neither text rests on the other

A reader who ports both roadmaps proves the same reflection argument twice, on two differently shaped carriers. RankAndOrderOfVanishingForRationalEllipticCurves §5.2 (an accepted design on the board, not yet on main or in an open pull request) takes an entire `Λ` with `Λ(s) = N^(s/2)(2π)^(−s)Γ(s)·E.LSeries s` on `Re s > 3/2` and `Λ(s) = wΛ(2 − s)`, shows that `L = Λ·N^(−s/2)(2π)^s/Γ` is entire with the relation on `Re s > 0`, and that its zero-free statement holds exactly when every zero of `Λ` has real part `1`; its first two Checks are those of 2.1 and 2.2 here (the junk value `Γ(0) = 0`, the trivial zeros of `L`). The Scope paragraph above says this and says the text is "not used above". Since that roadmap may be consumed, the first bullet of 2.2 would be shorter and have one owner if its route cited that §5.2 for the reflection step and kept here only what is new: the predicate over completions of every level and sign, and zeros read as meromorphic orders. If the two are meant to stay independent, the sentence in the Scope is enough and nothing need change before that roadmap reaches main.

## C02 — The Summary lists "the growth of completed L-functions of cusp forms" among what the neighbouring roadmaps and Tau Ceti supply, while 2.3 proves it here

A reader of the overview concludes that the order-one bound for `CuspForm.frickeCompletedL` is a library fact, and then finds it as a target of this roadmap in 2.3 and under "Owned here" in the Scope. At the pins Tau Ceti has only the general input, `IsStrongFEPair.orderLE_Λ` (`TauCeti/NumberTheory/LSeries/MellinGrowth.lean`); no declaration bounds the growth of `frickeCompletedL` (I searched `TauCeti/NumberTheory/ModularForms/LFunction/`, whose `Order.lean` concerns analytic orders at a point). In the fourth paragraph of the Summary (line 40), say "the growth of completed functions of strong functional-equation pairs", or move the clause to the guide: "Layer 2 ... shows that a completion has order at most one", which the guide already says.

## C03 — The `*Needs:*` line of 6.2 does not list 5.1, whose notion of an Euler sum its statement uses

6.2 asserts that the record `d_m` "satisfies `HasDirichletAgreement` ..." and that "its Euler sum is `n ↦ (log p)(b_m(p^j) − e_m)`"; an Euler sum of a record is defined in 5.1. The line (line 931) lists 6.1, ModularityAndLanglandsExtensions §4.17 and two library names, so 6.2 can be scheduled before 5.1 exists. Add `5.1` to that line and to the sentence on 6.2 in the Dependencies of Layer 6.

## N01 — Process words in the Scope

"No roadmap on main or in an open pull request states these" (line 994) describes the state of the repository on one day. "No other roadmap states these" says the same without it.

## N02 — A Check-only citation missing from a Dependencies paragraph

The first Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4 (the analytic ranks of 11a1 and 37a1). The supplier contracts record it; the Dependencies paragraph of Layer 5 records the like uses for 5.4 and not this one. One clause would do: "the first Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4".

## N03 — The level is a natural number in `IsEllipticCompletion` and a positive natural number in the record of 5.4

Writing the record `d_E` of 5.4 against the file needs the level as `ℕ+` (the field `conductor` of `AnalyticLFunctionData`), obtained from `level_pos`. It changes no statement; a sentence in 5.4 saying that the conductor of `d_E` is the level with its positivity would save an implementer the search.

## Verified sound

**Mechanical checks.** The dependency check prints `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`: no UPWARD or CYCLE line. The section check prints `sections: 0 finding(s)`. `Suggested.lean` elaborates from the content repository with nine `declaration uses sorry` warnings and nothing else; no `set_option`, no `lemma`, no sorried data, no bare `import Mathlib`, no line over 100 characters. Five Tau Ceti modules the README cites had no object file and were built first with the targeted build (`FrobeniusAngle`, `LaplaceTransform.Fourier`, `Data.Normalization`, `Continued.PoleCleared`, `EulerProduct.SymPower`).

**Padding probe.** Each of the nine sorried theorems was tried with `first | rfl | simp | infer_instance | decide` on a copy: all nine fail. None restates a definition, mirrors a Check or treats a boundary case. The elaborated types of the 18 declarations were compared with the README statements: each theorem carries its own binders (`[E.IsElliptic]`, `[W.IsElliptic]`, `[NumberField K]`), and nothing was lost.

**Headline theorems.** From the Summary: the zero criterion (3.4, stated); the Riemann hypothesis for `E` from tent sums (4.2, stated) and its number-field form (4.3, stated); the converse and equivalence for `E` with the centre term (5.5, stated, two declarations); the weighted count (5.7, stated); the equivalence for records (5.3, stated, with the implication free of the order hypothesis) and the explicit formula behind it (5.2, stated); symmetric powers (6.3, named in the module docstring as not statable). The docstring's reason holds at the pins: `TauCeti/NumberTheory/SatoTate/SymPowerLFunction.lean` and `TauCeti/NumberTheory/ModularForms/Newforms/SymPower.lean` have the Euler product over the good primes only, and ModularityAndLanglandsExtensions declares no completed symmetric-power function in its own Lean file.

**Names.** All 18 backticked names the README gives as this roadmap's own are declared in `Suggested.lean`. All 99 Mathlib and Tau Ceti names in the `*Needs:*` lines and the supplier contracts resolve at the pins (one `#check` file, no error), each in the file the contracts name: for example `WeierstrassCurve.localPolynomial` (`Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean`, on the minimal model, with the four forms the Conventions list), `CuspForm.frickeCompletedL` (level in `ℕ+`), `TauCeti.OrderLE` (order as `O(exp ‖s‖^A′)` for every `A′ > A`), `TauCeti.HasLaplace` (integrability with the value, default measure on `(0, ∞)`), `AnalyticLFunctionData.HasFunctionalEquation` (through the dual, `conj ∘ Λ ∘ conj`), `HasFunctionalEquation.generalizedRiemannHypothesis_iff_zeroFreeRightOf_continuedL_of_shifts` (shifts of real part `≥ −1/2`, as 5.3 assumes), `orderLE_poleClearedContinuedL` (needs `1 ≤ A`, met at `A = 1`), `NormalizationTranslation.completed_eq` (`N^(−w/4)·Λ_arith(s + w/2)`, which at `w = 1` is the `2N^(−1/4)Λ(s + 1/2)` of 5.4), `TauCeti.symPowerEulerFactor` (the product `∏(1 − α^j β^(n−j) x)`, the inverse factor, as 6.1 uses it).

**Supplier citations** (every `*Needs:*` citation of another roadmap, each opened on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layers 3 and 4 | yes | yes | Layer 3: Hasse bound and the zeta function over `𝔽_q`; Layer 4: reduction classes over a DVR |
| 1.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product over the primes of `𝓞_K` and `W.LSeries s ≠ 0` on `Re s > 3/2` |
| 1.2 | EllipticCurveModularity Layer R29.6 | yes | yes | coefficient summability over every number field; quadratic base change (Check only) |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes | yes | transport of the local polynomial from the completion of `ℚ` to `ℚ_p` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | nonvanishing on `Re s > 3/2` |
| 2.1 | EllipticCurveModularity Layers R29.3, R29.4, R29.6 | yes | yes | attached newform with integer coefficients; level is the conductor; entire `Λ` with `Λ(s) = w_E Λ(2 − s)` |
| 2.2 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf` as order `≤ 0`, with the translation and conjugation clauses |
| 4.2 | EllipticCurvePeriodsAndModularParametrizations §3.2; EllipticCurveModularity Layer R29.6 | yes | yes | as for 1.2 and 2.1 |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.3 | yes | yes | `IsContinuation W U F` on a convex open `U` containing the half-plane and `1` |
| 5.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | the uncompleted form under shifts `≥ −1/2`; the record of `ζ` |
| 5.4 | RiemannHypothesisStatementsAndConsequences §9.2; LFunctions Layer 0 | yes | yes | translation clause; the normalisation translation |
| 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes | existence of the completion |
| 6.1, 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | `Λ(Sym^n E, s) = N_n^(s/2) γ_n(s) ∏ L_p`, Weil–Deligne factors at all primes; its `n = 1` and `n = 2` Checks are the ones 6.2 quotes |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3; GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | §5.2 there states `RiemannHypothesis` as a theorem; only the second bullet of 6.3 uses it, and says so |

The citations in the Scope were opened as well: ZerosOfLFunctions §§0.1, 2.4, 3.1, 5.5, 8.4; AnalyticNumberTheoryPartI §1.8; ArithmeticDirichletSeriesPartII §0.1; ModularityAndLanglandsExtensions §4.13; ModularityAndLanglandsExtensionsPartII §§13.13 and 14.6; SatoTateGroups §§10.6–10.7; RiemannHypothesisStatementsAndConsequences §§8.4a and 9.5; EllipticCurves §7.2; RankAndOrderOfVanishingForRationalEllipticCurves §§2.1, 2.2, 5.2 (read in its accepted design on the board). Each exists and says what the Scope says of it.

**The section stated here for a supplier.** 2.3 (finite order of `frickeCompletedL`) is stated in this roadmap with the sentence that it belongs with ZerosOfLFunctions Layer 3, and `additions.json` records it as a section of this roadmap. It is stated for every arithmetic subgroup, weight and level, not for the newform of `E`; its route uses only pinned declarations (`frickeCompletedL_eq_cpow_mul_Λ`, `CuspForm.isStrongFEPair`, `CuspFormClass.exp_decay_atImInfty`, `IsStrongFEPair.orderLE_Λ`, `orderLE_cpow_mul`, `OrderLE.mul`, `OrderLE.comp_mul_add`); no roadmap on main or at an open head and no pinned declaration states it. No `gap:` token and no "must provide" line anywhere in the package.

**Adversarial table** (values computed here).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 power sums | 11a1 at `2`: `P = 1 + 2X + 2X²`, `α, β = −1 ± i` | `a = (−2, 0, 4, −8)` by `a_(j+1) = a·a_j − 2a_(j−1)` from `j = 2`; `b = (−√2, 0, √2, −2)`; `1/P = 1 − 2X + 2X² + 0X³ − 4X⁴`; Newton at `j = 2`: `2·2 = (−2)(−2) + 0`; counts `5, 5, 5, 25` | holds | none |
| 1.1 value at `j = 0` | coefficient of `X⁰` in `−XP′/P` | `0`, not `2`; the recurrence is rightly started at `j = 2` with `a_2 = a² − 2q` given | holds | none |
| 1.1 over `ℚ(√5)` | `2` inert, `q = 4` | trace `a_2(ℚ) = 0`, `P = 1 + 4X²`, `a_2 = −8`, `b_2 = −2`; with `p = 2` in place of `q`: `−4` | holds | none |
| 1.2 bound | `n = 2` over `ℚ(√17)` (`2` splits) | `Λ_W(2) = −4 log 2`, bound `4√2 log 2`; without `[K:ℚ]`: `2√2 log 2 < 4 log 2` | holds, factor needed | none |
| 1.2 twist identity | `ℚ(√5)`, `n = 2, 16` | `0 = −2 log 2 + 2 log 2`; `−16 log 2 = −8 log 2 − 8 log 2` | holds | none |
| 2.1 uniqueness | two levels `N, N′` | on `0 < Re s < 2`: `w′(N′/N)^(s/2) = w(N′/N)^(1−s/2)`, so `(N′/N)^(s−1)` constant; `4^(s−1)` is `1, 4` at `s = 1, 2` | holds | none |
| 2.1 junk and degenerate | relation on all of `ℂ`; `N = 0` | `Γ(0) = 0` forces `Λ(0) = 0 ≠ wN(2π)^(−2)L(E, 2)`; `0^(s/2) = 0` admits `(L, 0)`, order `⊤` everywhere | both excluded by the definition | none |
| 2.2 the statement on zeros | reflection of `1.1 + it`; zeros of `L` at `0, −1, …` | `2 − s = 0.9 − it`; `L(−n) = 0` with `Λ(−n) = wΛ(2 + n) ≠ 0`, so the statement must read `Λ` | holds | none |
| 2.3 finite order | real `σ → ∞` for 11a1; weight `≤ 0` | `Λ(σ) ~ 11^(σ/2)(2π)^(−σ)Γ(σ)`, of size `exp(σ log σ)`: order exactly one; zero form, zero function | holds | none |
| 3.1 tents and kernel | `∫τ_h e^(−zx)`; `h = 1`, indicator of `2` | `(e^(hz) + e^(−hz) − 2)/z² = (2 sinh(hz/2)/z)²`; zeros `2πik/h`, `k ≠ 0`; `T(0) = 1 − log 2 > 0`, and `0` at `h = log 2` | holds; `h ≤ log 2` needed | none |
| 3.2 one-sided transform | indicator of `n = 1`, `z = 0` | one-sided `h²/2`, bilateral `h² = K_h(0)` | `a(1) = 0` needed | none |
| 3.4 zero criterion | `a = ∓Λ(n)/√n`, `F = ζ(z + 1/2)^(∓1)`; `a = 0`; `σ₁ = σ_a` | zero (resp. pole) at `z = 1/2`, `T ~ ∓K_h(1/2)e^(d/2)`, hypothesis fails at every `σ₁ < 1/2`; constant `F`; conclusion is the hypothesis | holds, two-sided | none |
| 4.1 tent hypothesis | squares; 11a1 at `2` | `2h·θ(e^((d+h)/2))·e^(−(d−h)/2) ≤ 2h(log 4)e^h`; weight `−log 2`, contribution `−(log 2)²` at `d = log 2`, `0` at `d = 0` | holds | none |
| 4.2 | `a(n) = Λ_E(n)/n`, `σ_a = 1/2`; `y² = x³ − x` | `abs a(n) ≤ 2Λ(n)/√n`; point count over `𝔽_5` is `8`, `a_5 = −2`, first nonzero weight `−(2/5) log 5` | holds | none |
| 4.3 | `K = ℚ`; several primes of one norm | reduces to 4.2's zero-free half; bound of 1.2 gives summability for `σ > 1/2` | holds | none |
| 5.1 Euler sums | junk value of a divergent `LSeries` | the field `ne_zero` on `Re s > 1` excludes the junk value `0`, so absolute convergence of the series of `d` is forced | no vacuous instance | none |
| 5.2 explicit formula | `ζ`; term bounds; `h = log 2` | pole of order `−1` gives `+K_h(1/2)e^(x/2)`, matching `∫e^(u/2)τ_h(x − u)du`; `abs(K_h(u)e^(ux)) = abs(e^((x+h)u) + e^((x−h)u) − 2e^(xu))/abs(u)² ≤ 4/abs(u)²` for `Re u ≤ 0`, `x ≥ h`; `16 sinh²((log 2)/4) = 0.4853` | holds, sign fixed | none |
| 5.3 equivalence | `ζ` (a pole); shift `−1/2` | (ii) fails whatever the zeros; `Γ_ℝ(s − 1/2)` has its pole at `1/2`, so `r = r₀ + 1`; poles of the gamma factor have `Re ≤ 1/2` under the shift hypothesis, so every `ord_w ≥ 0` | holds; no-pole hypothesis needed | none |
| 5.4 elliptic record | completed function; functional equation; conductor Check | `N^(s/2)Γ_ℂ(s + 1/2)L(E, s + 1/2) = 2N^(−1/4)Λ(s + 1/2)`; `w·conj Λ(3/2 − conj s) = w²Λ(s + 1/2)`; `11·4·5 = 220`, and `11·3.5·4.5 = 173.25` | holds | none |
| 5.5 | pair `1 ± iu`; trivial zeros | `2K_h(iu)cos(ux) = (4/u²)(1 − cos uh)cos(ux)`, at most `8/u²`; `K_h(−n)e^(−nx) ≤ e^(−n(x−h))/n²` | holds | none |
| 5.6, 5.7 | Laplace pairs; constant for 11a1 | `(1/(z−u) + 1/u)/z² = 1/(uz(z−u))`, inverse `(e^(ux) − 1)/u²`; `−κ = log 2π − (1/2)log N + γ = 1.837877 − 1.198948 + 0.577216 = 1.216145` | holds | none |
| 6.1 | `m = 2` at `2`; CM curve at `3`, `m = 4` | `1 + 2cos(3π/2) = 1 = (−√2)² − 1`; `1 − 1 + 1 − 1 + 1 = 1 = e_4` | holds | none |
| 6.2 | `m = 1`; root number | `Q_1 = 2Λ(E, u + 1/2)`, `11^(1/4) = 1.821`; applying the equation twice gives `ε_m² = 1`, so root number `ε_m` or its inverse is the same | holds | none |
| 6.3 | poles; use of `RiemannHypothesis` | `Λ(Sym^m) = Q_m·Λ_0` with `Q_m(0), Q_m(1) ≠ 0`: simple poles at `u = 0, 1`; zeros of `Λ_0` enter only the second bullet | holds as stated | none |

**Downstream use.**

- Downstream use: 4.2 (second headline of the Summary; the theorem of the cited manuscript given its bound), 8 clauses: `E` → Mathlib `WeierstrassCurve ℚ` with `IsElliptic`; local polynomial → Mathlib `localPolynomial`; power sums → 1.1; `Λ_E` → 1.2; tent sum → 3.1; width and growth hypothesis → 3.2, 3.3; completion → 2.1 with EllipticCurveModularity Layer R29.6; conclusion → 2.2. Stated in the file.
- Downstream use: 5.5 (the converse), 5 further clauses: record `d_E` → 5.4; order at most one → 2.3; explicit formula → 5.2; equivalence → 5.3 with RiemannHypothesisStatementsAndConsequences §9.3; `r` → order of `L` at `1`, 2.1. Stated in the file. Probe: the record of 5.4 and the statement "it has Dirichlet agreement, the functional equation, the Euler sum `Λ_E(n)/√n`, and its Riemann hypothesis is that of `E`" elaborate against the file with no hypothesis beyond those of 5.4 (the level as `ℕ+`, N03).
- Downstream use: 6.3 (symmetric powers), 6 clauses: `Λ(Sym^m E, s)` → ModularityAndLanglandsExtensions §4.17 (no carrier at the pins); `e_m` → 6.1; continuation hypothesis → 6.2; record `d_m` → 6.2 (with 5.1, C03); tent hypothesis → 6.3; `RiemannHypothesis` → GeneralizedRiemannHypothesisFromWindowBounds §5.2.

**Sources, the seeded sample.** All fifteen sampled targets were read at their locators. OAI26RHE: the completed function and Theorem 1.1 (p. 1); Section 1.1, Definition 1.2 with `Λ_1(u) = 2N^(−1/4)Λ(E, u + 1/2)`, Theorem 1.3 and the paragraph after it (p. 2); the expansion of `−L′/L`, `b(p^j)` and Corollary 1.4 with (1.1) (p. 3); (1.2) (p. 4); the overlap length, one width, only `j = 1` (p. 6); (1.3) and the paragraph after Figure 1 (p. 7); Definition 11.12 (p. 972); Lemma 11.13 with (11.8)–(11.9) and its proof (pp. 973–974); Definition 11.16 (p. 975); Theorem 11.17, its proof, (11.12) and the proof of Corollary 1.4 (pp. 976–978); also Lemma 3.20 (p. 121), Proposition 9.40 (p. 923), Lemma 11.11 (p. 970) and the paragraph on inputs (p. 15), cited in the Scope. The rectangle form of 5.3 was recomputed: for `I = (0, h)`, `J = (x, x + h)` and `h ≤ log 2` the atoms at `−j log p` miss the rectangle and `K_E[I, J] = −T_(E,h)(x)`, so (11.9) reads `T = −r h² + O(1)`, the sign of 5.5. OAI26lib: `HW.localFactor`, `HW.IsLFunction`, `HW.IsCompletion`, `HW.EllipticRH`, `CompletionExistence` in `RankCircuits/Arithmetic.lean`; `IsLFunction.unique` and `IsCompletion.zero_iff` in `RankCircuits/Analytic/HW/Radial.lean`. Suz22: condition (S5′) in Section 2.1; Theorem 4.1 with (4.2)–(4.6). Mes86: Section I.2 on printed pp. 212–215 with conditions (i)–(iii); Section II from p. 215. Bob13: Section 2.1, (1), Lemma 2.1 with (2), and (3). The manifest records all five works.

**Organisation.** The layers are named by their mathematics and their order is forced by the dependency lines (3 needs nothing elliptic; 4 needs 1–3; 5.4 on needs 1, 2 and 5.1; 6 needs 1 and 5). No sentence says the roadmap follows a source. No machine path, pull-request number or date of work in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`, as a number-theory roadmap should.

**Duplication by object.** Searched on main, at the open heads and in the pinned libraries for tent and ramp sums, Frobenius power sums, the elliptic von Mangoldt coefficients, completions of `L(E, s)`, Euler sums of a record and a growth bound for the Fricke completion: no other owner on main or at an open head. The explicit formula for a test function has owners (AnalyticNumberTheoryPartI §1.8 in Mestre's setting, ZerosOfLFunctions §8.4 for Dedekind zeta functions); the Scope states in one clause each how 5.2 differs (no functional equation, an Euler sum in place of an Euler product of fixed degree, trivial zeros written as zeros of the continued function, stated on records), and I checked that a shifted tent meets the admissibility conditions of §1.8. The equality of L-functions of isogenous curves is cited from Tau Ceti, not restated. The one overlap with a roadmap that is neither on main nor open is C01.

Overlap check: read RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, AnalyticNumberTheoryPartI, SelbergClassZeros, LFunctions; the explicit formula for a general test function is owned by AnalyticNumberTheoryPartI §1.8 (and for Dedekind zeta functions by ZerosOfLFunctions §8.4), its tent form on L-function records by this roadmap; nothing else shared.

Source independence: 16 passages compared with 5 sources (OAI26RHE, OAI26lib, Mes86, Bob13, Suz22), none shared beyond formulas, standard names and runs of at most five words (the parenthesis on the unitary normalisation in 6.1 against OAI26RHE line 49609 is the closest); largest share OAI26RHE, 21 of 32 locators; contents compared with OAI26RHE: independent (the roadmap draws on its Sections 1.1–1.2 and 11.3–11.5; the source proves its explicit formula before the deduction and the roadmap after it, and Layers 2, 3 and 5.1–5.3 have no section of the source as counterpart).

Research link: Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), which Bober (2013) uses to bound analytic ranks. Rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for two headlines: the tent criterion (3.4, 4.2) and the symmetric-power statement (6.3) are carried only by OAI26RHE, an unrefereed preprint; its Lean guide says the symmetric powers are not formalised, and the 40 Lean files of that repository read here hold no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on Mestre, Compositio Math. 58 (1986), venue read on the Numdam copy; Suzuki (Int. J. Number Theory, 2025) and Bober (ANTS X, 2013), venues from the manifest.

## Not verifiable

- Whether the Lean development of OAI26lib holds tent sums in files other than the 40 read (its `lean/OAI/NumberTheory` modules cached for the cited declarations, the comparator files and the guide): the rest of that repository was not read.
- The published numbering and venues of Suz22 and Bob13: the arXiv versions the README cites were read, and their text carries no journal reference.
- The weight in Bob13's equation (3): the extraction garbles the inner sum (Bob13 line 192), so only its shape (a triangle in `k log p / 2π∆`) was confirmed.
- RankAndOrderOfVanishingForRationalEllipticCurves was read in its accepted design, the only text of it on the board.

Automatic checks set aside as false positives: the report of a citation "found nowhere" for RankAndOrderOfVanishingForRationalEllipticCurves §2.1 (the roadmap is an accepted design on the board, earlier in the merge order, and its §§2.1, 2.2 and 5.2 exist); the two names `HW.EllipticRH` and `HW.IsLFunction` reported as occurring nowhere in the pinned libraries (they are declarations of the cited source OAI26lib, and the README presents them as such).

## Source issues

- none

## For the human reviewers

- Scope: the headline targets of Layers 3, 4 and 6 are carried by OAI26RHE (unrefereed); the guide of its Lean development says the elliptic statement is formalised and the symmetric-power extension is not. Whether decision 1 covers the roadmap is yours.
- Licence: the fields `completed_eq`, `sign` and `functional_equation` of `IsEllipticCompletion` in `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/Suggested.lean` agree term for term with `HW.IsCompletion` of openai/math, `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean` (the manifest records Apache-2.0).
- Scope: the second bullet of 6.3 uses `RiemannHypothesis` as a theorem, through GeneralizedRiemannHypothesisFromWindowBounds §5.2 on main; the first and third bullets do not.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "302deb13cfd1bf40e1568cf058270469a51d4ded", "job": "REV-PKG-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
