<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40470#issuecomment-7894097048 -->
Red team round 2 pass b (claude) of fb9beed

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources, none shared; largest share OAI26lib, 43 of 74 locators; contents compared with OAI26BSD (Parts I and II, Chapters 2–16) and with the folder layout of OAI26lib: independent, the order of Layers 1–6 being forced by the `*Needs:*` lines of 2.4, 3.1, 5.3, 5.4 and 6.3.

**Research link:** The statements of 2.3 are Theorems 1.1–1.3 of OpenAI (2026), OAI26BSD, whose formal library carries the joint statements of Layer 5; the meromorphic statement is the comparator file's; 3.2 rests on the modularity theorem of Wiles, Taylor–Wiles and Breuil–Conrad–Diamond–Taylor through EllipticCurveModularity. Rests on the README and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the rank statements and joint statements, carried by openai/math at commit 25d68c0 (files read, not refereed). Field: number theory. No cited author matches the pull request's author. Fit: Tau Ceti has the weak predicate, continuations, Mordell–Weil and Fricke signs.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Every correction and note of round 1 is repaired at this head, and no repair introduced
an error. The full pass was run again: all 24 declarations of `Suggested.lean` and all 16 README
targets were read in full and recomputed, every supplier citation was opened on main, and the
source locators were read at their places. No stated result was found false, unowned or
overclaimed. Accepted; two small corrections and one format note, none blocking. Four facts are put
to the human reviewers.

## Round 1 findings at this head

Round 1 raised no finding (P1 or P2); its small corrections and format notes are checked one by one.

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a C01 and pass b C01: 6.3 (c) follows from 6.3 (b) in one term | repaired | `Suggested.lean` declares only `rankEquality_of_jointStatements_of_uniformPrimeCount` (line 246); README 6.3 keeps (b) and (c) and says "(b), which is (c) together with 4.1 (c), is stated here only" (line 833); the module docstring says the same (lines 33–36). The deleted name occurs nowhere in either file. |
| pass a C02: Checks cite supplier sections their `*Needs:*` lines omit | repaired | "for a Check only" items on the `*Needs:*` lines of 2.1 (line 289), 2.2 (331), 2.3 (385), 2.4 (436), 5.2 (697), 5.3 (725), 5.4 (753), 6.3 (845), and in the Dependencies paragraphs of Layers 2, 5 and 6. |
| pass a C03: third Check of 1.2 names no point | repaired | "At `τ = 3/2 ≥ σ_a` and `z₀ = 1`, where `L(1) ≠ 0`, the pair `(ℂ, L)` is admissible and (V_(3/2)) holds for `n = 0` only" (lines 212–213); recomputed below. |
| pass a C04 and pass b C03: 2.1 and 4.1 "belong with" suppliers on main | repaired | 2.1: "the indexing by `Nat.Primes` with the `ℚ_p` polynomials is the formal library's form" (lines 266–270); 4.1: "the form with one constant on `[1, ∞)` and `(1 + log y)²` is the formal library's" (lines 594–597). Both reasons are true: OAI26lib `EllipticRank/Statement.lean`, `localFactor`, is indexed by `Nat.Primes` with `Padic p`, and `RankCircuits/Analytic/PNT.lean`, `Effective`, is `∃ C > 0, ∀ x ≥ 0, …(1 + x)²` at exponent `x/2`. |
| pass a N01 and pass b N02: "§x.y there" | repaired | no "there" standing for another roadmap remains (the eleven occurrences of the word are ordinary prose); every such citation carries the roadmap's full name. |
| pass b C02: "known only in analytic rank at most one" | repaired | Summary: "known in general only in analytic rank at most one …, and for single curves of higher analytic rank, such as 389a1 and 5077a1, curve by curve" (lines 38–40); 6.3 Check: "where no general theorem gives `RI(E)`" (line 842). |
| pass b C04: `HM_K(W)` for singular `W` | repaired | 2.3: "For a singular `W` (`Δ(W) = 0`), Mathlib's local polynomials are read on `W.minimal R` … every theorem below that uses `HM_K(W)` takes `W` elliptic" (lines 345–347). True: `WeierstrassCurve.localPolynomial` opens with `W.minimal R` at the pin, and 2.4 (a)–(d) and 6.3 all carry `[W.IsElliptic]` or `[E.IsElliptic]`. |
| pass b N01: file of `LSeries.abscissaOfAbsConv` | repaired | contract line now lists `Convergence.lean` (line 937). |
| pass b N03: `*Needs:*` lines cite whole layers of EllipticCurveModularity | repaired | each such line names the titled unit, for example "EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*)" (line 288); the five titles exist as `###` headings of that README on main. |
| pass b N04: "It enters every theorem" | repaired | "Wherever a joint statement enters a theorem of this roadmap, it enters as a hypothesis; it is proved nowhere" (lines 87–88). |

No new error from the repairs: the sentences added in 1.2, 2.1, 2.3, 4.1, the Summary and 6.3 were
each recomputed (rows marked "repair" in the adversarial table).

## Small corrections

## C01 — `shortModel` is the pinned `WeierstrassCurve.shortCurve` at rational arguments

`Suggested.lean` (line 214) defines `shortModel A B` as the structure with `a₁ = a₂ = a₃ = 0`,
`a₄ = A`, `a₆ = B` over `ℚ`. The pinned Tau Ceti already has this object:
`WeierstrassCurve.shortCurve` in `TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean`,
with the same five fields over any type with a zero, together with its `IsShortNF` instance, its
behaviour under maps and base change, and the reduction of the discriminant to
`−16(4A³ + 27B²)` that the route of 6.2 uses. An implementer who starts from `shortModel` would
have to reprove that API or first show `shortModel A B = WeierstrassCurve.shortCurve (A : ℚ) (B : ℚ)`
(true by `rfl`). The smallest change: in `ShortModelJointStatement` write
`WeierstrassCurve.shortCurve (A : ℚ) (B : ℚ)` (or keep `shortModel` as an abbreviation with that
body), add the import of that module, name the declaration in the Conventions bullet *Short
models* and list it under `### From Tau Ceti` for 5.4 and 6.2. No stated result changes.

## C02 — The Check of 6.2 uses `D = 2`, which is not a common denominator of `1/16` and `1/64`

The route of 6.2 (line 792) takes `u = 1/D` "where `D` is a common denominator" of `a₄` and `a₆`,
and its Check (line 809) applies it to `y² = x³ + x/16 + 1/64` "with `D = 2`". The computation of
the Check is right (`2⁴ · 1/16 = 1`, `2⁶ · 1/64 = 1`), but `2` is not a common denominator of the
two coefficients (the least one is `64`, which gives `A = 2²⁰`, `B = 2³⁰`), so the Check does not
instantiate the route as worded. Either say in the route "a positive integer `D` with `D⁴a₄` and
`D⁶a₆` integers, for instance a common denominator", or run the Check with a curve whose
coefficients have denominator `D` (for `y² = x³ + x/2 + 1/2` and `D = 2`: `A = 8`, `B = 32`).

## Format notes

## N01 — "or in an open pull request" in Scope and ownership

Line 888 ("No roadmap on main or in an open pull request states these") describes the state of the
repository at one moment; once the roadmap is on main the sentence is out of date. "No other
roadmap states these" says the same without it.

## Verified sound

Counts: 24 declarations of `Suggested.lean` read (17 definitions, 7 theorems) and compared with
their elaborated types; 16 README targets read (1.1–6.3); 21 source locators opened in OAI26BSD and
OAI26RHE (every theorem, corollary, section and printed page the README and References give), 4
declarations of OAI26CC and 22 declarations in 12 files of OAI26lib read, none wrong; 41 Checks and
worked examples recomputed; 27 supplier citations opened on main; every backticked library name of
the README (97 names) searched at the pins, and the definitions the statements rest on opened
(`WeierstrassCurve.localPolynomial`, `LFunction`, `LSeries`; `LSeries.IsContinuationOn`,
`LSeries.HasEntireExtension` with `of_extension_of_eq_on_lt_re` and `exists_isContinuationOn_univ`;
`WeierstrassCurve.WeakBirchSwinnertonDyer`; `TauCeti.ZeroFreeRightOf`;
`TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`; `TauCeti.frickeGL`;
`TauCeti.coe_normalizedFrickeOperatorCusp`; `TauCeti.atkinLehnerNormalizer_weight_two`;
`HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff`, `toCuspFormGamma0`,
`coe_toCuspFormGamma0`; Mathlib's `slash_def` for `GL (Fin 2) ℝ`, `Module.le_rank_iff`,
`WeierstrassCurve.exists_variableChange_isShortNF`).

Dependency check (output):

    depcheck: 52 roadmaps, 177 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Sections check (output):

    sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The merge order lists this roadmap directly after EllipticCurveModularity, its last supplier that
is not yet on main; the other five suppliers are on main (RiemannHypothesisStatementsAndConsequences
and GeneralizedRiemannHypothesisFromWindowBounds inside the folder
`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`). No citation uses a shorthand, a bare
list after a singular opener or an unsigned id. The pull request changes only this package's folder
(`README.md`, `Suggested.lean`, `additions.json`, `metadata.toml`, two reports). `additions.json`
records 2.1 and 4.1 as sections of this roadmap, with the titles their headings carry; no unit is
added to another roadmap and no gap is stated. No `set_option`, `lemma`, sorry'd data, `example`,
`#eval`, pull-request number or machine path in the README or the Lean file.

Headline theorems (Summary): the bridge (1.2 (a), (b)): three theorems; its elliptic instance
(2.4 (b)–(d)): one; modularity in coefficient form (3.2): one; the prime count (4.1 (a)): one; the
rank equality from the joint statements (6.3 (c)): one. All are stated; the module docstring says
that every headline is statable, that 6.3 (b) is 6.3 (c) with 4.1 (c) and stays in the README, and
why the assertion of EllipticCurvePeriodsAndModularParametrizations §3.7 is not a carrier at the
pins. Padding: the one-tactic probe finds none among the seven theorems (each needs a route of its
section; none is a library lemma, a restated definition or a boundary case); C01 is the only
duplication of a pinned object.

Ownership by object: searched the roadmaps on main and the open heads for a meromorphic or internal
rank statement, a predicate "L-function of `E`", an Euler product over `Nat.Primes` with `ℚ_p`
polynomials, modularity without a named newform, a prime count with one constant, a radial bound
and the Riemann hypothesis for `L(E, s)`: no other owner, and no roadmap cites this one. The pinned
Tau Ceti has no Euler product for `WeierstrassCurve.LSeries`, no bridge from a meromorphic
continuation to `LSeries.IsContinuationOn`, and no bound for `Chebyshev.theta` under a zero-free
half-plane; what it has (the weak predicate, continuations, entire extensions, the finiteness of
the order, newforms and Fricke signs) is cited and not restated, with the exception of C01.

### Declarations of `Suggested.lean` and README targets

All declarations lie in `namespace TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves`
under `noncomputable section`; the file has no `variable` line, so every binder is in the
signature, and the elaborated types show none lost.

| declaration | README | binders and instances | values computed on each side | agrees |
|---|---|---|---|---|
| `HasMeromorphicOrderAt a z₀ n` | 1.2 (M) | `n : ℕ` cast to `ℤ`; `σ`, `L` existential | `a ≡ 1`, `z₀ = −2`: `ζ`, order `1`, so true for `n = 1` only; `a(n) = n!`: `L ≡ 0` near every point, order `∞`, false for all `n` | yes |
| `HasContinuationOrderAt a z₀ n` | 1.2 (C) | existence clause and universal clause over `LSeries.IsContinuationOn` | prime indicator, `z₀ = 2`: `F(2) = P(2) > 0` for every continuation, true for `n = 0` only; `σ_a = +∞`: no continuation, false | yes |
| `HasConvexContinuationOrderAt a τ z₀ n` | 1.2 (V_τ) | `τ : ℝ`; universal only | `a ≡ 1`, `z₀ = 0`: the hull of `0` and a half-plane contains `1`, no pair, true for all `n`; 11a1, `τ = 0`: no pair; `τ = 3/2`, `z₀ = 1`: `n = 0` only | yes |
| `hasContinuationOrderAt_of_hasMeromorphicOrderAt` | 1.2 (a) | none on `a` | witness `U = ℂ ∖ poles` meets `Re s > σ_a` because (M) forces `σ_a < ⊤`; `τ < σ_a`: junk `0` on the strip forces `F ≡ 0`, no pair | yes |
| `hasMeromorphicOrderAt_of_hasContinuationOrderAt` | 1.2 (b), first | `hL` a meromorphic continuation from some half-plane | prime indicator: (C) true at `2`, (M) false, `hL` false (logarithmic singularity at `1`) | yes |
| `hasMeromorphicOrderAt_iff_of_hasEntireExtension` | 1.2 (b), second | `ha`; `hτ : abscissaOfAbsConv a ≤ ↑τ` | `a = δ₀`: `G ≡ 0`, all three readings false for every `n`; 11a1, `τ = 0`: excluded by `hτ` (`σ_a ≥ 1`) | yes |
| `HasEulerProduct E f` | Conventions, 2.2 | `[E.IsElliptic]`; `Fact p.Prime` built inside | 11a1, `s = 2`: factors `8/13` at `2`, `121/120` at `11` | yes |
| `IsLFunction E L` | 2.2 | `Differentiable ℂ L ∧ HasEulerProduct E L` | `E.LSeries` for 11a1: `0` on `Re s < 1`, nonzero at `2`, not entire | yes |
| `MeromorphicRankStatement W` | 2.3 `HM_K(W)` | `[Field K] [NumberField K] [DecidableEq K]`, no ellipticity | rank `ℵ₀`: `finrank = 0`, asserts order `0` | yes |
| `InternalRankStatement E` | 2.3 `RI(E)` | `Module.rank` equal to `↑r` as a cardinal | rank `ℵ₀`: false for every `r` | yes |
| `internalRankStatement_iff_meromorphicRankStatement` | 2.4 (b)–(d) | `E.LSeries` unfolds to `LSeries (↑ ∘ E.LFunction)`, the sequence of the weak predicate; both sides read `finrank` | 11a1: `0 = 0`; 37a1: `1 = 1` | yes |
| `traceRecurrence`, `coeffOfTraces` | 3.1 `c_q`, `c` | `t : ℕ → ℤ`, read at primes only | 11a1: `c_2 = 1, −2, 2, 0, −4`; `c(121) = 1`; `c(1) = 1` (empty product); `c(0) = 0` | yes |
| `IsModularInCoefficientForm E` | 3.1 | `∃ N (_ : NeZero (N : ℝ)) t`; form on `(Gamma0 N).map (mapGL ℝ)` | 11a1: `N = 11`, `t₂ = −2` (`4 ≤ 8`), `t₁₁ = 1`, `v₁₁ = 1`; `y² = x³ − x` at `2`: `t = 0`, `v = 5`; 37a1: `t₃₇ = −1`, `v = 1` | yes |
| `isModularInCoefficientForm` | 3.2 | every elliptic `E/ℚ` | weight `2`: normalizer `(√N)^(2 − k) = 1`, so the Fricke sign is the eigenvalue of the plain slash | yes |
| `UniformPrimeCount σ` | 4.1 `P(σ)` | `C > 0`, all `y ≥ 1` | `y = 1`: `1 ≤ C`; `y = 2`, `σ = 1/2`: `1.307 ≤ 4.054 C` | yes |
| `uniformPrimeCount_of_zeroFreeRightOf` | 4.1 (a) | `1/2 ≤ σ`, `σ < 1`, `ZeroFreeRightOf σ riemannZeta` | `σ = 1`: Chebyshev gives `abs(θ − y) ≤ (log 4) y`; `σ < 1/2`: hypothesis false | yes |
| `RankBound`, `ZeroFree`, `RadialBound` | 5.1 | universal over L-functions; `R` existential with the Euler product | 37a1: `x L′/L(1 + x) → 1`, clause holds for `r = 0, 1`; simple pole: limit `−1`, clause fails at `r = 0`, `c = −1/2` | yes |
| `shortModel A B` | Conventions | integers cast to `ℚ` | 37a1 ↦ `(−16, 16)`, `4A³ + 27B² = −16384 + 6912 = −9472` | yes (C01) |
| `ArithmeticJointStatement` | 5.3 | `UniformPrimeCount (1/2) → ∀ E [E.IsElliptic], …` | 11a1: `0 ≤ 0`; 37a1: `1 ≤ 1` for the rank clause | yes |
| `ShortModelJointStatement` | 5.4 | three hypotheses, then `A`, `B`, `a > 0`; `E.IsElliptic` bound inside the existential | 37a1, `a = 1`: `(0, 4)` on `y² = x³ − 16x + 16`, `16 = 16` | yes |
| `rankEquality_of_jointStatements_of_uniformPrimeCount` | 6.3 (c) | `hA`, `hS`, `hP`, `[E.IsElliptic]` | derivation checked: `hA hP` gives the three clauses, `hS` with 3.2 gives the short-model conclusion, then 6.1, 6.2, 6.3 (a), 2.4 | yes |

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 independence | `ζ` and `ζ` altered at `1` and at `0` | same punctured germs, orders `−1` and `0` | holds | none |
| 1.1 finite order | `a = δ₀` (`a(0) = 1` only); `a(n) = n!`; `a ≡ 1` | series `≡ 0`, order `∞`; `σ_a = +∞`, order `∞`; orders `−1, 0, 1` at `1, 0, −2` | both hypotheses needed | none |
| 1.1 divergence | `a(n) = n!` | not summable at any `s`, so `LSeries a s = 0` | holds | none |
| 1.2 (a), normal form | `L` with a wrong value at `z₀`; a pole of `L` in `Re s > σ_a` | normal form analytic at `z₀` with the same order; impossible, since `L` agrees with the analytic series off a discrete set | holds | none |
| 1.2 (a), (V_τ) | `τ ≥ σ_a`; `τ < σ_a`; `σ_a = −∞` | convex pair is a continuation; no pair; as the first | holds for every real `τ` | none |
| 1.2 (b), first clause | `U` a disc around `z₀` far left of the half-plane of `L` | `F` and `L` agree off a discrete set on `U ∩ {Re s > σ_a}`, hence `mord(L, z₀) = ord(F, z₀)` | holds | none |
| 1.2 (b), second clause | `τ = σ_a` exactly; `σ_a = +∞` | `(ℂ, G)` admissible, since `G` is the series on `Re s > σ_a`; excluded twice (`HasEntireExtension` asks `σ_a < ⊤`, and `hτ`) | holds | none |
| 1.2 Check 3 (repair) | 11a1 at `τ = 0`, any `z₀`; at `τ = 3/2`, `z₀ = 1` | no pair; `F = L` near `1`, `L(1) ≈ 0.2538 ≠ 0`, order `0` | holds as reworded | none |
| 2.1 coefficients | 11a1 at `2` and `11`; additive prime | `1/(1 + 2T + 2T²) = 1 − 2T + 2T² + 0T³ − 4T⁴`; `1/(1 − T)`, `a₁₂₁ = 1`; `1/1`, `a_(p^k) = 0^k` with `a₁ = 1` | holds | none |
| 2.1 Euler factors | good `p`, `Re s > 3/2`; bad `p` | `abs(α p^(−s)) = p^(1/2 − Re s) < 1`; `abs(p^(−s)) < 1` | nonzero | none |
| 2.1 Check, junk at `1` | 11a1, `p ≡ 1 (mod 5)` | `a_p ≡ p + 1 ≡ 2 (mod 5)`, so `abs a_p ≥ 1` and `Σ abs(a_p)/p` diverges | holds | none |
| 2.2 characterisation | the function equal to the series right of `3/2` and `0` elsewhere | has the Euler product, not entire | "entire" needed | none |
| 2.3 (repair) singular `W` | `y² = x³ + x²` over `ℚ_p` | integral models with `c₄` a unit and with `c₄ = 16p⁴` both have `Δ = 0` | statement about the choice, as the README now says | none |
| 2.3 `Upper ∧ Lower ⟹ RI` | rank `ℵ₀` | `Lower` true, `Upper` and `RI` false | holds | none |
| 2.4 (a) | the weak assertion reads `(analyticOrderAt F 1).toNat` | order finite (nonvanishing on the half-plane), so `toNat` loses nothing | holds | none |
| 2.4 (b) | the two fields of the weak predicate | reading (C) at `z₀ = 1`, `n = finrank`, field by field | holds | none |
| 2.4 (c), (d) | infinite rank | `HM` would assert `0`, `RI` false; Mordell–Weil excludes it | holds | none |
| 3.1 slash | `W_N`, weight `2`, Mathlib's `abs(det)^(k − 1) · denom^(−k)` | `N · (Nz)^(−2) f(−1/(Nz)) = N^(−1) z^(−2) f(−1/(Nz))`; `W_N² = −N·1` acts by `N² · (−N)^(−2) = 1` | README formula right | none |
| 3.1 Check, variant without the factor | 11a1 | would force `f ∣ W = ±11 f` and `f = 121 f` | excluded | none |
| 3.2 (ii) | trivial character | `v_q(M) = max(1, 0)` exactly when the coefficient is nonzero | holds | none |
| 3.2 Check | 11a1 | root number `+1 = −(−1)`: Fricke eigenvalue `−1` | holds | none |
| 4.1 (a) | `[1, y₀]` | left side `≤ θ(y₀) + y₀`, right side `≥ C` | one constant exists | none |
| 4.1 Check, `log²` variant | `y = 1` | left `1`, right `0` | variant fails; `1 + log y` needed | none |
| 4.1 (repair) | OAI26lib `Effective` | `x = log y`: `abs(θ(e^x) − e^x) ≤ C e^(x/2) (1 + x)²`, `x ≥ 0` | is `P(1/2)` | none |
| 5.1 (a) | rank `ℵ₀`; `r₀ = 0` | every natural `r` would be `≤ r₀`, contradiction; clause at `r = 0` only | holds | none |
| 5.1 (b) | `R = L` | limit `r₀ ≥ r > c` | holds | none |
| 5.2 | zeros of `L` at `0, −1, …`; `s = 0` | `Λ(−k) = wΛ(2 + k) ≠ 0`; `Complex.Gamma 0 = 0` | statement on `Λ` and on `Re s > 0` right | none |
| 5.2 Check | 11a1 | `√11/(2π) = 0.5279`; `0.5279 × 0.2538 = 0.1340` | holds | none |
| 5.4 Check | 37a1, `X = 4x`, `Y = 8y + 4` | `Y² = 64(y² + y) + 16 = X³ − 16X + 16`; `(0, 0) ↦ (0, 4)` | holds | none |
| 6.2 | `y² = x³ + x/16 + 1/64`, `u = 1/2` | `a₄ ↦ 16 a₄ = 1`, `a₆ ↦ 64 a₆ = 1` | computation holds; `D = 2` is not a common denominator | C02 |
| 6.3 Check (repair) | 389a1; 5077a1 | `(−1, 1)`: `1 + 1 = −1 + 1 + 2`; `(0, 0)`: `0 = 0`; ranks and orders `2, 2` and `3, 3` | "no general theorem" true | none |
| Conventions Check | 11a1 modulo `2`; `(5, 5)` | points `(0, 0), (0, 1), (1, 0), (1, 1), ∞`, `a₂ = 3 − 5 = −2`; `25 + 5 = 125 − 25 − 50 − 20` | holds | none |
| Conventions, independence | a torsion point; the empty family | `k·P = 0` with `k ≠ 0`; independent | the two formulations agree | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, main | yes | local polynomial at every prime; transport from the completion at `v` to `ℚ_ℓ` |
| 2.1 | EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*) | yes, main | yes | `LSeriesSummable` for `Re s > 3/2`, every number field |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, main | yes | product over the primes of `𝓞_K`, nonvanishing, positivity for real `s` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.4 (Check only) | yes, main | yes | 11a1: order `0`, value about `0.2538419` |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, main | yes | nonvanishing on `Re s > 3/2` |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes, main | yes | `IsContinuation`, and over `ℚ` the entire one |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.4 (Checks only) | yes, main | yes | 11a1 order `0`, 37a1 order `1` |
| 2.2 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes, main | yes | entire completed function |
| 2.3 | EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1` (Check only) | yes, main | yes | heading "`389.a1 = 389a1` and `5077.a1 = 5077a1`" |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes, main | yes | open convex `U ⊇ {Re s > 3/2}`, `1 ∈ U`, equality on the half-plane |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes, main | yes | `analyticRank = (analyticOrderAt F 1).toNat`, with finiteness |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes, main | yes | weak assertion: every continuation has analytic rank the Mordell–Weil rank |
| 2.4 | EllipticCurves Layer 6 | yes, main | yes | Mordell–Weil |
| 2.4 | EllipticCurves §7.3 | yes, main | yes | the statement the pinned weak predicate realises |
| 2.4 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes, main | yes | entire continuation of `L(E, s)` |
| 2.4 | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) (Check only) | yes, main | yes | analytic rank at most one gives the same algebraic rank |
| 3.2 | EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*) | yes, main | yes | attached newform, trivial character |
| 3.2 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, main | yes | `1 − A_ℓ(F)T + (ℓT² or 0)`, `A_ℓ` an integer, `±1` or `0` at bad primes |
| 3.2 | EllipticCurveModularity Layer R29.6 (*The three equivalent modularity formulations*) | yes, main | yes | existence of the attached newform; the 11a1 Fricke eigenvalue `−1` is in the unit on the functional equation |
| 3.2 | EllipticCurves Layer 3 | yes, main | yes | Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes, main | yes | `ZeroFreeRightOf` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes, main | yes | at `K = ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` with an absolute constant, `σ ∈ [1/2, 1)`; `O(√x log² x)` under `RiemannHypothesis` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, main | yes | states `RiemannHypothesis` as a theorem; used by (c) only |
| 5.2 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes, main | yes | `Λ(s) = w Λ(2 − s)`, `w = ±1`, level the conductor |
| 5.2 | EllipticCurvePeriodsAndModularParametrizations §3.4 (Check only) | yes, main | yes | central value of 11a1 |
| 5.3, 5.4 | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) (Checks only) | yes, main | yes | as for 2.4 |
| 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.4 and worked examples `389.a1`, `5077.a1` (Check only) | yes, main | yes | orders `0, 1` and ranks and orders `2, 3` |

## Not verifiable

- The numerical values (`L(E, 1) ≈ 0.2538` for 11a1; the ranks and orders of 389a1 and 5077a1) are
  taken from EllipticCurvePeriodsAndModularParametrizations and were not recomputed.
- The sentence of the scope section that the formal library closes both joint statements "through
  its own form of modularity and its own statements on the zeros of zeta functions of number
  fields": the files read show an effective prime count and window tests as the inputs of
  `arithmetic_of_window` and a closed term `modularity`, not where the prime count comes from.
- OAI26lib files outside the 12 read (the deeper files of `RankCircuits/` and `BSD/RADCOM/Join/`
  beyond their cited declarations) were not opened; no README statement rests on them.
- No Lean was run in this pass; the elaborated types were read, not recomputed.
- The board's package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions has no README in this
  checkout (reports and a target only), so its text could not be compared with 2.1, 2.2 and 5.2.

## Source issues

- none

Source independence: 12 passages compared with 4 sources, none shared; largest share OAI26lib, 43 of 74 locators; contents compared with OAI26BSD (Parts I and II, Chapters 2–16) and with the folder layout of OAI26lib: independent, the order of Layers 1–6 being forced by the `*Needs:*` lines of 2.4, 3.1, 5.3, 5.4 and 6.3.

Research link: The statements of 2.3 are Theorems 1.1–1.3 of OpenAI (2026), OAI26BSD, whose formal library carries the joint statements of Layer 5; the meromorphic statement is the comparator file's; 3.2 rests on the modularity theorem of Wiles, Taylor–Wiles and Breuil–Conrad–Diamond–Taylor through EllipticCurveModularity. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the rank statements and joint statements, carried by openai/math at commit 25d68c0 (files read, not refereed). Field: number theory. No cited author matches the pull request's author. Fit: Tau Ceti has the weak predicate, continuations, Mordell–Weil and Fricke signs.

## For the human reviewers

- README 4.1 (c) and 6.3 (b) hold only through `RiemannHypothesis` taken as a theorem from GeneralizedRiemannHypothesisFromWindowBounds §5.2 (README lines 590, 824); `Suggested.lean` now states only 6.3 (c), which does not use it.
- The two hypotheses of 6.3 jointly contain its conclusion (rank bound: `rank ≤ order`; short-model statement: `order ≤ rank`); the deduction is a change of model and assembly. README lines 35–37 say so.
- Licence: eleven definitions of `Suggested.lean` restate declarations of openai/math almost token for token (`HW.Radial`, `HW.RankBound`, `IsLFunction`, `MainStatement`, `Atlas` with `StrongAt`, `PNT.Effective`, `HasOrder`, `LowerShort`; comparator `WeakBSD`, Apache-2.0 header of The Formal Conjectures Authors).
- The board holds a package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (target and design reviews only in this checkout) on the zeros of `L(E, s)`; whether it plans the objects of 2.1, 2.2 and 5.2 could not be read here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fb9beeddb5b95bb5506da9b1907e5c11154576dc", "job": "RT-RankAndOrderOfVanishingForRationalEllipticCurves~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
