<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40470#issuecomment-7892009969 -->
Review (claude) of d72316e

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources, none shared beyond forced statements; largest share OAI26lib, 19 of 39 locators; contents compared with OAI26BSD (OAI26lib is a code tree without a table of contents): independent.

**Research link:** the two rank statements are Theorem 1.1 of OpenAI (2026, preprint, OAI26BSD) and its comparator file; the conjecture is Birch and Swinnerton-Dyer (1965), known in analytic rank at most one by Gross–Zagier and Kolyvagin. Rests on the README Summary, OAI26BSD pp. 1–2 and the pinned Tau Ceti statement file.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the test of published mathematics: the joint statements and both rank statements are carried only by openai/math (two unrefereed preprints and its Lean library, read at commit 25d68c0). Field: number theory. Personal mathematics: no cited author or repository owner matches the package's author. Fit: the lowest rung is Tau Ceti's weak Birch–Swinnerton-Dyer predicate.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no upward or cyclic supply, and `Suggested.lean` elaborates with `sorry` as its only warning. Every sampled source locator and every supplier citation resolves and states what is used, and every cited library declaration exists at the pins. There are three small corrections (one statement of `Suggested.lean` that follows from its neighbour, one file pointer, one sentence of the Conventions) and three format notes, none blocking.

## C01 — The formal statement of 6.3 (c) follows from that of 6.3 (b) by one `exact`, so as an acceptance test it asks for nothing beyond (b)

`rankEquality_of_jointStatements_of_uniformPrimeCount` has the hypotheses of `rankEquality_of_jointStatements` plus `hP : UniformPrimeCount (1 / 2)` and the same conclusion. On a copy of the file,
`example (hA) (hS) (hP) (E) [E.IsElliptic] : … := rankEquality_of_jointStatements hA hS E` elaborates. An implementer who proves (b) gets (c) for free, so the file tests one statement twice.

The README's distinction between the two is real and should stay there: (b) discharges `P(1/2)` through `RiemannHypothesis` of GeneralizedRiemannHypothesisFromWindowBounds §5.2, and (c) is the form that does not depend on that roadmap. In `Suggested.lean` one of the two is enough. Either delete (c) from the Lean file (the README keeps 6.3 (c)), or, if the statement that is free of the Riemann hypothesis is the one the author wants tested, keep (c) and drop (b). The author's choice; the first is the smaller change.

## C02 — `LSeries.abscissaOfAbsConv` is not in any of the three Mathlib files the supplier contracts give for it

In the contracts "From Mathlib" (line 899) the declaration is listed under `NumberTheory/LSeries/Basic.lean`, `Deriv.lean` and `Injectivity.lean`. At the pin it is defined in `Mathlib/NumberTheory/LSeries/Convergence.lean` (`noncomputable def LSeries.abscissaOfAbsConv`); the other four names on that line are where the line says. A reader who opens the three files finds nothing. Add `Convergence.lean` to the list.

## C03 — The Conventions say that no statement reads the L-series outside `Re s > 3/2`, but the weak predicate and reading (C) read it on `Re s > σ_a`

In the bullet on the L-series (line 66): "no statement below reads it outside `Re s > 3/2`". Reading (C) of 1.2 and Tau Ceti's `WeierstrassCurve.WeakBirchSwinnertonDyer` compare a continuation with the series on all of `Re s > σ_a(a)` (field `eq_LSeries` of `LSeries.IsContinuationOn`), and the README proves only `1 ≤ σ_a ≤ 3/2` for 11a1 (2.1, 1.2), not `σ_a = 3/2`; the Checks of 1.2 and 2.1 read the series at `0 < Re s < 1` and at `1` on purpose. Nothing is wrong mathematically, since on `Re s > σ_a` the value is the genuine sum, but the sentence is not what the layers do. Suggested: "no statement below reads it outside its half-plane of absolute convergence; the Checks that do so exhibit the junk value".

## N01 — "No roadmap on main or in an open pull request states these" (Scope and ownership, line 851) is process wording; "No other roadmap states these" says the same and stays true after the merge.

## N02 — The third Check of 1.2 ("half-plane below the abscissa") never names `z₀`; "(V_(3/2)) holds for `n = 0` only" is true at `z₀ = 1`, where the L-function of 11a1 does not vanish. Say "at `z₀ = 1`".

## N03 — Several Checks use sections their `*Needs:*` lines do not list: 1.2 uses 2.2 (the entire extension for 11a1), 2.1–2.3 use EllipticCurvePeriodsAndModularParametrizations §3.4 and its worked examples, and 2.3 does not list that roadmap at all. The supplier contracts already say "named in Checks"; a clause "used by the Checks only" beside each `*Needs:*` line would make the lines agree.

## Questions for the author

- Section 2.1 is recorded as a section of this roadmap that "belongs with EllipticCurvePeriodsAndModularParametrizations Layer 3". That roadmap is on main, and its §3.2 already owns the Euler product over the primes of a number field. Was the reindexing over the rational primes with the `ℚ_p` polynomials kept here because a text on that roadmap's subject would not state it so, or would it read better as a new §3.8 there? I did not treat it as a finding: the README says exactly how 2.1 differs from §3.2 and cites §3.2 for the nonvanishing, and the two statements have different index sets and different local rings.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RankAndOrderOfVanishingForRationalEllipticCurves/Suggested.lean` exits 0; the eight warnings are the eight `declaration uses sorry` (lines 74, 81, 88, 130, 172, 186, 243, 250). No `set_option`, no `lemma`, no sorried `def`, no `variable` (every binder is in its own signature; the 8 theorem signatures printed by `#check @name` agree with the README statements, nothing changed). The file is 256 lines, none over 100 characters.

**Padding probe, all 8 sorried theorems.** Each was tried with `simp`, `rfl`, `infer_instance`, `trivial`, `aesop` and `tauto` on a copy: 48 attempts, none closes. The only one-step closure is C01.

**Headline theorems (README Summary) against `Suggested.lean`.** The bridge: three theorems of Layer 1, present. Its elliptic instance 2.4 (b)–(d): `internalRankStatement_iff_meromorphicRankStatement`, present. Modularity in coefficient form 3.2: `isModularInCoefficientForm`, present. The prime count 4.1 (a): `uniformPrimeCount_of_zeroFreeRightOf`, present. The rank equality 6.3: present. The one clause not stated, the weak assertion of EllipticCurvePeriodsAndModularParametrizations §3.7, is named in the module docstring with the correct reason (its predicate lives in that roadmap, not in the pinned libraries). All 25 declarations of the file are named in the README, and every backticked name the README gives as this roadmap's own is declared.

**Downstream use.**

- Downstream use: `RI(E)` for every elliptic `E/ℚ` given the two joint statements (README Summary, 6.3), 6 clauses: curve and point group → Mathlib `WeierstrassCurve`, `toAffine.Point`; Euler product over rational primes → 2.1 with EllipticCurveModularity R29.4 and R29.6; unique entire L-function → 2.2 with EllipticCurveModularity R29.6; order at 1 a natural number → 2.2; rank as a cardinal → Mathlib `Module.rank`, finiteness from `RB` (5.1); the two hypotheses → 5.3, 5.4, with `P(1/2)` from 4.1 (c) and modularity from 3.2.
- Downstream use: `HM_ℚ(E) ↔ E.WeakBirchSwinnertonDyer` (2.4), 4 clauses: meromorphic continuation from `Re s > 3/2` → 1.1; continuation on a connected open set → Tau Ceti `LSeries.IsContinuationOn`; passage between them → 1.2 (a), (b); entire extension → 2.2.
- In Lean, on a copy: `fun E _ => (rankEquality_of_jointStatements hA hS E).2.2 : ∀ E [E.IsElliptic], E.WeakBirchSwinnertonDyer` elaborates; `E.WeakBirchSwinnertonDyer ↔ HasContinuationOrderAt ((↑) ∘ E.LFunction) 1 (Module.finrank ℤ E.toAffine.Point)` is proved by `⟨fun h => ⟨h.1, h.2⟩, fun h => ⟨h.1, h.2⟩⟩`, so reading (C) is exactly the library's predicate; `MeromorphicRankStatement E → HasMeromorphicOrderAt ((↑) ∘ E.LFunction) 1 (finrank)` is the anonymous constructor with `σ = 3/2`. No hidden instance or hypothesis appeared.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions Check, 11a1 | reduction mod 2; `s = 2` | `y²+y = x³+x²` over `𝔽₂`: 4 affine points + 1, `a₂ = 3 − 5 = −2`; factor at 2: `1 + 2/4 + 2/16 = 13/8`, inverse `8/13`; at 11: `121/120`; `(5,5)`: `25+5 = 30 = 125−25−50−20` | true | none |
| 1.1 finite order / divergence | `a(n) = n!`; `a = δ₀`; `a ≡ 1` | `σ_a = +∞`, series `≡ 0`, order `∞`; `δ₀`: series `≡ 0` although `a ≠ 0`; `ζ`: orders `−1, 0, 1` at `1, 0, −2`, `ζ(0) = −1/2` | true; the clause "some `n ≥ 1`" is needed | none |
| 1.2 (a) (M) ⇒ (C) ∧ ∀τ (V_τ) | `σ_a = +∞`; `a ≡ 0` on `n ≥ 1`; `τ < σ_a`; pole of `L` at `z₀` | `+∞`: (M) false (order `∞ ≠ n`); `a ≡ 0`: same; `τ < σ_a`: `F = 0` on the strip ⇒ `F ≡ 0` ⇒ series `≡ 0` ⇒ `σ_a = −∞`, contradiction, so (V_τ) vacuous; pole: `mord < 0 ≠ n` | true with no hypothesis on `a` | none |
| 1.2 (b), first clause | `U ∩ Ω` bounded, left of `σ`; `σ_a = +∞` | `L − LSeries` meromorphic on `Ω`, zero right of `max(σ, σ_a)`, so zero germ on `Ω`, then `F − L` on connected `U`; `+∞`: no continuation exists, (C) false | true | none |
| 1.2 (b), second clause | `τ < σ_a` (11a1, `τ = 0`); `a ≡ 0`; `a ≡ 1`, `z₀ = 0` (no entire extension) | 11a1 at `τ = 0`: (V_0) holds for every `n`, (M) only for `n = 0` at `z₀ = 1`, so `τ ≥ σ_a` is needed; `a ≡ 0`: all three false (order `∞`); `ζ`: (V_τ) vacuous for `n = 0` and `n = 5`, so the entire extension is needed | true as stated | none |
| 1.2 Check, prime zeta | `z₀ = 2` | `P(2) > 0` so (C) with `n = 0`; `P(s) − log(1/(s−1))` bounded at `1⁺`, a meromorphic germ is bounded or `≥ c/(s−1)` | true | none |
| 2.1 coefficients | 11a1 at 2 and 11 | inverse of `1+2T+2T²`: `1, −2, 2, 0, −4`; `a₁₂₁ = 1` vs good recurrence `1 − 11 = −10` | true | none |
| 2.1 Check, junk value | 11a1, `p ≡ 1 (5)` | `a_p ≡ p+1 ≡ 2 (mod 5)`, so `abs a_p ≥ 1` on a set of primes with divergent `Σ 1/p`; `Σ abs(a_n)/n = ∞`, `E.LSeries 1 = 0 ≠ 0.2538` | true | none |
| 2.2 uniqueness | `E.LSeries` itself; series cut off at `3/2` | zero on `Re s < 1`, nonzero at 2: not entire; cut-off function has the Euler product, is not entire | "entire" is what pins the object | none |
| 2.3 `RI`, `Upper`, `Lower`, `HM` | `rk = ℵ₀`; 389a1 | `frk = 0`, `HM` would assert order 0; `Lower` true, `Upper` and `RI` false; `(−1,1)`: `1+1 = −1+1+2`; `(0,0)` on the curve | consistent | none |
| 2.4 (b)–(d) | direction (c) without continuation; infinite rank | (c) needs the entire extension (2.2); (d) needs Mordell–Weil for `rk = frk` | hypotheses present in the route | none |
| 3.1 (iii), slash factor | `W_N = [[0,−1],[N,0]]`, weight 2 | Mathlib `slash_def`: `abs(det)^(k−1)·denom^(−k)` gives `N·(Nz)^(−2) f(−1/(Nz)) = N^(−1)z^(−2)f(−1/(Nz))`; `W_N² = −N`: `N²·(−N)^(−2) = 1`; factorless variant: `f = N²f` | true; wrong variant excluded | none |
| 3.1 (ii) | 11a1 at 11; 32a2 at 2; 37a1 at 37 | `t₁₁ = 1`, `v₁₁ = 1`; `t₂ = 0`, `v₂(32) = 5`; `t₃₇ = −1`, `v₃₇ = 1`; `c(4) = (−2)(−2) − 2 = 2 = a₄` | true | none |
| 3.2 route | `q ∣ M`, trivial character | `qExpansion_coeff_prime_ne_zero_iff`: `a_q ≠ 0 ↔ v_q(M) = max(1, 0) = 1`; normaliser in weight 2 is `1` (`atkinLehnerNormalizer_weight_two`) | route holds at the pin | none |
| 4.1 `P(σ)` | `y = 1`; `y = 2`; `σ ≤ σ′`; `σ = 1` | `abs(0 − 1) = 1 ≤ C`; with `log² y` the right side is `0`; `2 − log 2 = 1.307`, `√2(1+log 2)² = 4.054`; `y^σ ≤ y^σ′` for `y ≥ 1`; `abs(θ−y) ≤ max(θ, y) ≤ (log 4) y` | true | none |
| 5.1 `Rad ⇒ RB ∧ ZF` and converse | 37a1; simple pole; infinite rank | `x L′/L(1+x) → 1`; with `−L′/L`: `−1`, clause `r = 1`, `c = 1/2` fails; pole: `→ −1`, clause `r = 0`, `c = −1/2` fails; infinite rank: every `r ≤ r₀`, impossible | true; sign pinned | none |
| 5.2 `ZF ⇔` zeros of `Λ` on `Re s = 1` | `s = 0`; `s = −k`; 11a1 | `Γ(0) = 0` in Mathlib, `Λ(0) = wΛ(2) ≠ 0`: identity only on `Re s > 0`; `L(−k) = 0`, `Λ(−k) ≠ 0`; `√11/(2π) = 0.5279`, `× 0.2538 = 0.1340` | true | none |
| 5.4 / 6.2 short models | 37a1; `y² = x³ + x/16 + 1/64` | `X = 4x, Y = 8y+4`: `Y² = 64(x³−x)+16 = X³−16X+16`; `4(−16)³+27·16² = −9472`; `u = 1/2`: `a₄ ↦ 16/16 = 1`, `a₆ ↦ 64/64 = 1`; `u = 2`: `1/256` | true; direction pinned | none |
| 6.3 (b), (c) | without `P(1/2)`; (c) from (b) | `hA` is `P(1/2) → …`, so (b) needs 4.1 (c); (c) is (b) with one more hypothesis | true; see C01 | C01 |
| Headline: bridge, Lean | quantifiers of the three `def`s | (M): `∃ σ L`; (C): existence ∧ universal; (V_τ): universal over `(U, F)`; all as README 1.2 | agree | none |

**Library declarations opened at the pins.** Mathlib `AlgebraicGeometry/EllipticCurve/LFunction.lean`: `localPolynomial` (four branches as the Conventions say, over a DVR `R` with fraction field `K`), `localPowerSeries`, `LFunction`, `WeierstrassCurve.LSeries` (no ellipticity assumed, so `HM_K(W)` is statable for every `W`); `NumberTheory/ModularForms/SlashActions.lean`: `slash_def`; `ModularForm.hasSum_qExpansion` (checked by `#check`). Tau Ceti: `LSeries.IsContinuationOn` (five fields: open, preconnected, analytic, meets `σ_a < Re s`, agreement there; it does not ask that `U` contain a half-plane), `LSeries.HasEntireExtension` (`σ_a < ⊤` and an entire `F` equal to the series on `σ_a < Re s`), `HasEntireExtension.exists_isContinuationOn_univ`, `.of_extension_of_eq_on_lt_re`, `IsContinuationOn.eqOn_of_subset`, `WeierstrassCurve.WeakBirchSwinnertonDyer` (existence field and universal field with `Module.finrank`), `analyticOrderAt_ne_top_of_isContinuationOn`, `isMultiplicative_LFunction`, `hasse_bound`, `localPolynomial_eq_of_hasGoodReduction`, `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`, `TauCeti.meromorphicContinuation`, `TauCeti.ZeroFreeRightOf`, `TauCeti.frickeGL`, `coe_normalizedFrickeOperatorCusp`, `atkinLehnerNormalizer_weight_two`, `Newform.normalizedFrickeOperatorCusp_eq_frickeSign_smul`, `Newform.frickeSign_eq_one_or_neg_one`, `Newform.toCuspFormGamma0`, `coe_toCuspFormGamma0`, `qExpansion_coeff_prime_ne_zero_iff`, `fg_point_of_numberField`, `Point.addEquivVariableChange`. All 47 Mathlib and 24 Tau Ceti names of the README's supplier contracts exist; one file pointer is off (C02).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 | yes, *The bad factors and all Dirichlet coefficients* | yes | the transport from completions of `ℚ` to `ℚ_p` is stated there with the same two local polynomials |
| 2.1 | EllipticCurveModularity Layer R29.6 | yes, *Elliptic coefficient summability* | yes | `LSeriesSummable` for `3/2 < Re s`, every number field |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | nonvanishing and positivity on `Re s > 3/2` |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §§3.2, 3.3 | yes | yes | §3.3 gives the entire continuation over `ℚ` |
| 2.2 | EllipticCurveModularity Layer R29.6 | yes, *Continuation and the functional equation* | yes | entire completed function, sign `w` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4, 3.7 | yes | yes | §3.7 reads `(analyticOrderAt F 1).toNat`; §3.4 gives the order finite, so the clause is (V_(3/2)) at `z₀ = 1` |
| 2.4 | EllipticCurves Layer 6; EllipticCurves §7.3 | yes | yes | Mordell–Weil; the statement-only milestone the Tau Ceti predicate realises |
| 2.4 | EllipticCurveModularity Layer R29.6 | yes | yes | as for 2.2 |
| 3.2 | EllipticCurveModularity Layers R29.3, R29.4, R29.6 | yes | yes | newform of trivial character; `P_ℓ = 1 − A_ℓ T + (ℓT² or 0)`; *The three equivalent modularity formulations* |
| 3.2 | EllipticCurves Layer 3 | yes | yes | the Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §§9.2, 9.9 | yes (nested under RiemannHypothesisForDirichletLFunctions) | yes | §9.9 at `K = ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes (nested likewise) | yes | states `RiemannHypothesis` as a theorem; its §6.4 already draws `θ(x) − x = O(√x log² x)` |
| 5.2 | EllipticCurveModularity Layer R29.6 | yes | yes | `Λ(E,s) = w_E Λ(E,2−s)` |
| 2.4, 5.3, 5.4 (Checks) | ArithmeticStatisticsPartVI, *Heegner logarithm and low rank* | yes | yes | analytic rank 0 or 1 implies the same algebraic rank |

**Dependency check.** `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line. **Section check.** `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Every one of the 15 sections has a `*Needs:*` line; no cited roadmap is on the list of roadmaps never to cite; ArithmeticStatisticsPartVI and EllipticCurveModularity are earlier in the merge order, the others are on main.

**Sources.** All 15 sampled sections checked. OAI26BSD: Theorem 1.1 and the Euler product on p. 1 (line 48, lines 18–25); Theorems 1.2 and 1.3 with the sentence before them and Section 1.1 on p. 2 (lines 53–60); "From points to vanishing" with [36, Corollary 1.4] on p. 4 (lines 153–178); "Organization of the proof" on p. 11 (line 530); Theorems 12.1 (p. 756, line 38010), 13.6 (p. 796, line 39999), 14.3 (p. 828, line 41653), 15.1 (p. 873, line 43931); Corollaries 16.1, 16.3 (p. 889), 16.5 (p. 890), 16.7 (p. 891), 16.9 (p. 892, an algorithm, as the README says). Printed page numbers equal page positions (running heads read). OAI26RHE: Theorem 1.1 on p. 1 (line 27), Corollary 1.4 with (1.1) on p. 3 (line 116). OAI26lib: every path and declaration the README names was opened at the recorded commit: `BSD/Statement.lean` (`MainStatement`, `Lower`), `Assembly.lean` (`of_bounds`), `RADCOM.lean` (`main`, `independent`), `RADCOM/HasOrder.lean` (`HasOrder`, `LowerShort`), `RADCOM/ShortBridge.lean` (`reduce_short`, `independent_of_short`, `lower_of_short`), `RADCOM/EC/Defs.lean` (`Curve`), `RADCOM/Join/Part24.lean` (`Join.LowerShort`, `Join.Lower`, `Join.MainStatement`), `BSD/WeakBSD.lean` (`Rat.weakBSD`), `EllipticRank/Statement.lean` (`localFactor`, `IsLFunction`, `Upper`), `EllipticRank/UpperOfArithmetic.lean`, `EllipticRank.lean` (`upper`), `EllipticRank/Main.lean` (`arithmetic`), `RankCircuits/Arithmetic.lean` (`HW.Euler`, `HW.IsCompletion`, `HW.RankBound`, `HW.EllipticRH`, `HW.Radial`, `Arithmetic`), `Analytic/HW.lean` (`arithmetic_of_window`), `Analytic/HW/Radial.lean` (`IsLFunction.unique`, `Radial.rankBound`, `Radial.ellipticRH`, `IsCompletion.zero_iff`), `Analytic/PNT.lean` (`W`, `Effective`, the form at `σ = 1/2` in `x = log y`), `XL/Modularity.lean`, `XL/Classic/Atlas.lean`, `XL/Classic/Stages.lean` (`Score`, `Atlas.StrongAt`), `LT/Coda.lean` (`modularity`), `Transcendence/MixedTate/Modular/Newform.lean` (`fricke`, the slash with determinant by `!![0, -1; N, 0]`). OAI26CC: `BSD.lean` (the three declarations) and `BSD.json` (solution module and theorem name). The README's statements match the sources' at each locator; where the README's joint statements carry more hypotheses than the library's (`P(1/2)`, modularity), it says so. All four cited works are in the manifest, with no local path.

**Duplication and overlap.** No other roadmap on main or at an open head declares or states the two rank statements, the three readings, the coefficient form of modularity, the prime count with one constant on `[1, ∞)` or the joint statements (searched by object: the meromorphic order against `finrank`, the local polynomial over `ℤ_[p]` indexed by `Nat.Primes`, `1 + log y`, the weak predicate, the manuscript's title). EllipticCurveModularity states the transport of local polynomials and the newform; this roadmap cites both and restates neither. No pinned declaration matches any of the 8 theorems. The package drops no id and no open pull request changes or drops a cited id.

Overlap check: read EllipticCurveModularity, RiemannHypothesisStatementsAndConsequences (with GeneralizedRiemannHypothesisFromWindowBounds), CMRankZeroConverse (and RankZeroOneBSDPartII, EllipticCurvePeriodsAndModularParametrizations); the Euler product of `L(E, s)` is owned by EllipticCurvePeriodsAndModularParametrizations §3.2 over the primes of a number field and only reindexed here over the rational primes (2.1, see the question above); prime counts under a zero-free half-plane are owned by RiemannHypothesisStatementsAndConsequences §9.9 as `O`-bounds, the uniform form on `[1, ∞)` is this roadmap's; nothing else shared.

**Organisation, wording, reuse.** The six layers are the roadmap's own (analysis of continuations, L-functions and rank statements, modularity, primes, joint statements, deduction); the manuscript is organised as an introduction, Part I for one inequality, Part II for the other and a chapter of applications, and no run of layers maps onto it. Twelve passages compared (Summary against the abstract of OAI26BSD; Conventions on local polynomials, 2.2, 2.3 and 5.1 against the docstrings of `EllipticRank/Statement.lean`, `BSD/Statement.lean` and `RankCircuits/Arithmetic.lean`; 5.2 against OAI26RHE Theorem 1.1; 5.3 and 6.2 against OAI26BSD pp. 2, 4 and 11; 4.1 against `PNT.lean`; three docstrings of `Suggested.lean` against OAI26CC and OAI26lib): the only shared runs are statements the mathematics forces (the rank equality, "every zero of Λ has real part 1", the four branches of the local polynomial). No table, figure or list is taken over.

Source independence: 12 passages compared with 4 sources, none shared beyond forced statements; largest share OAI26lib, 19 of 39 locators; contents compared with OAI26BSD (OAI26lib is a code tree without a table of contents): independent.

Research link: the two rank statements are Theorem 1.1 of OpenAI (2026, preprint, OAI26BSD) and its comparator file; the conjecture is Birch and Swinnerton-Dyer (1965), known in analytic rank at most one by Gross–Zagier and Kolyvagin. Rests on the README Summary, OAI26BSD pp. 1–2 and the pinned Tau Ceti statement file.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the test of published mathematics: the joint statements and both rank statements are carried only by openai/math (two unrefereed preprints and its Lean library, read at commit 25d68c0). Field: number theory. Personal mathematics: no cited author or repository owner matches the package's author. Fit: the lowest rung is Tau Ceti's weak Birch–Swinnerton-Dyer predicate.

## Not verifiable

- The numerical values `L(11a1, 1) ≈ 0.2538` and the orders of vanishing of 37a1, 389a1 and 5077a1 were not recomputed; they agree with EllipticCurvePeriodsAndModularParametrizations §3.4 and its worked examples, which I read.
- That OAI26lib's proofs are accepted by Lean was not checked (the library was read as text, as the manifest says); nothing in the roadmap relies on it, since the joint statements are hypotheses.
- The headings of the cited sections of EllipticCurveModularity at its two open heads were not opened one by one; the citations were resolved on main, and no open pull request is reported to drop a cited id.
- Venues of Birch–Swinnerton-Dyer (1965) and of the Gross–Zagier and Kolyvagin papers were taken from the reference list of the pinned Tau Ceti statement file and from OAI26BSD, not from the publishers.

Automatic checks set aside as false positives: the nine "Lean names found nowhere" (`Atlas.StrongAt`, `HW.EllipticRH`, `Join.LowerShort`, `Join.MainStatement`, `Radial.ellipticRH`, `Radial.rankBound`, `Rat.weakBSD`, `WeierstrassCurve.Affine.NumberField.WeakBSD`, `WeierstrassCurve.Affine.Rat.weakBSD`) are declarations of the sources OAI26lib and OAI26CC, each cited with its file as a locator and each found there; and the signature listing's entry "`for` (instance, line 26)" is the word "for" in the module docstring, not a declaration.

## Source issues

- none

## For the human reviewers

- **Licence.** Seven definitions of `Suggested.lean` have bodies that agree, up to names and notation, with openai/math at commit 25d68c0: `IsLFunction`, `RankBound`, `RadialBound`, `InternalRankStatement`, `MeromorphicRankStatement`, `traceRecurrence`, `coeffOfTraces` (files `EllipticRank/Statement.lean`, `RankCircuits/Arithmetic.lean`, `BSD/Statement.lean`, `XL/Classic/Atlas.lean`, `ComparatorChallenges/BSD.lean`). The manifest records Apache-2.0.
- **Licence.** `ComparatorChallenges/BSD.lean` carries an Apache-2.0 header of The Formal Conjectures Authors with the line "This file was modified"; the manifest classes it as an author's page of OpenAI.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d72316e364ddee998eddcb05882aca1c7b80afd1", "job": "REV-PKG-RankAndOrderOfVanishingForRationalEllipticCurves", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
