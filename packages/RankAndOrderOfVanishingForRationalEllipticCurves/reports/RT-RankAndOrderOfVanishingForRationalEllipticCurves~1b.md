<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40470#issuecomment-7892477021 -->
Red team round 1 pass b (claude) of d72316e

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources, none shared; largest share OAI26lib, 43 of 74 locators; contents compared with OAI26BSD (its contents page, Chapters 2–16 in two parts) and with the folder layout of OAI26lib: independent, the order of Layers 1–6 being forced by the `*Needs:*` lines of 2.4, 3.1, 5.3, 5.4 and 6.3.

**Research link:** The statements of 2.3 are Theorems 1.1–1.3 of OpenAI (2026), OAI26BSD, whose formal library carries the joint statements of Layer 5; the meromorphic statement is the comparator file's; 3.2 rests on the modularity theorem through EllipticCurveModularity. Rests on the README and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the rank statements and joint statements, carried by openai/math at commit 25d68c0 (files read, not refereed). Field: number theory. No cited author matches the pull request's author. Fit: Tau Ceti has the weak predicate, continuations, Mordell–Weil and Fricke signs.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No stated result was found false, unowned or overclaimed: all 25 declarations of
`Suggested.lean` and all 16 README targets were read in full, every supplier citation resolves on
main with the content used, every cited pinned declaration exists with the statement the routes
use, and every source locator that could be opened is right. Accepted; four small corrections and
four format notes, none blocking. Four facts are put to the human reviewers (the dependence of
6.3 (b) on the Riemann hypothesis of a supplier, the shape of the headline 6.3, reuse of the
formal library's statements, and a design on the board that plans the same objects).

## Small corrections

## C01 — Statement 6.3 (c) follows from 6.3 (b) in one term, so the two together test one thing

In `Suggested.lean`, `rankEquality_of_jointStatements_of_uniformPrimeCount` (line 250) has the
hypotheses and the conclusion of `rankEquality_of_jointStatements` (line 243) plus one more
hypothesis `hP`; it is `fun hA hS _ E => rankEquality_of_jointStatements hA hS E`. As an acceptance
test it asks an implementer for nothing beyond (b). In the other direction (b) is (c) together
with 4.1 (c). Keep one of the two in `Suggested.lean` and leave both in 6.3 of the README. By the
rule on padding the one to delete is (c). If the human reviewers prefer that the file not rest on
GeneralizedRiemannHypothesisFromWindowBounds §5.2 (first bullet of the last section), delete (b)
instead and keep (c), which needs no supplier outside the elliptic ones.

## C02 — "Known only in analytic rank at most one" contradicts the roadmap's own examples

The Summary (line 38) says that both inequalities are known only in analytic rank at most one,
and the Check of 6.3 (line 810) says of 389a1 and 5077a1 that they lie "outside analytic rank at
most `1`, where `RI` is not a theorem". The same Check, the Check of 2.3 (line 368) and the worked
examples (lines 829–831) state as facts that 389a1 has rank 2 and order 2 at `1`, and 5077a1 rank 3
and order 3: for these two curves both inequalities are then known, curve by curve. A reader
cannot tell whether the listed orders are theorems or numerical data. What is true is that no
general theorem covers analytic rank at least two. Say "known in general only in analytic rank at
most one; for single curves such as 389a1 and 5077a1 the equality is verified curve by curve", and
in the Check of 6.3 "where no general theorem gives `RI`".

## C03 — Sections 2.1 and 4.1 say they belong with a layer of a roadmap that is on main

Section 2.1 (line 263) and section 4.1 (line 571), and the scope paragraph (lines 844–849), say
that the section "belongs with" EllipticCurvePeriodsAndModularParametrizations Layer 3 and with
RiemannHypothesisStatementsAndConsequences Layer 9. Both roadmaps are on main (the second in the
folder `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`), so a statement that belongs
there would be added there, at the end of the layer, and cited; a reader of this README is not
told why it is stated here instead. For 4.1 the reason is visible: the form with
`(1 + log y)²` and one constant on `[1, ∞)` is the formal library's and is special to this
roadmap; saying so in place of "belongs with" would settle it. Section 2.1 (the Euler product of
`E/ℚ` over `Nat.Primes` with the `ℚ_p` polynomials, and `a_(p^k)` from the inverse polynomial) is
what a text on the supplier's Layer 3 would state after its §3.2. It would either move there as a
supplier addition (the layer's units end at §3.7), or keep its place here with one sentence
saying why. No stated result changes either way.

## C04 — The meromorphic rank statement is defined for singular `W`, where it depends on a choice the README does not mention

In 2.3 (line 334) and in `MeromorphicRankStatement` (line 112), `HM_K(W)` is defined for every
`W : WeierstrassCurve K`, and 2.4 (a) (line 385) discusses "a singular `W`". For `Δ(W) = 0`
Mathlib's `WeierstrassCurve.localPolynomial` is computed from `W.minimal R`, a choice among models
that is not determined by `W` in the way it is for an elliptic curve; the docstring of
`WeierstrassCurve.WeakBirchSwinnertonDyer` in
`TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Statement.lean` gives this as the
reason that predicate requires `[E.IsElliptic]`. The generality is the comparator file's
(OAI26CC line 46: no `IsElliptic` in `WeakBSD`), and nothing stated is false, since every theorem
that uses `HM` takes an elliptic curve. One sentence in 2.3 would do: for a singular `W` the
proposition is about Mathlib's chosen model and no theorem here uses it.

## Format notes

## N01 — `LSeries.abscissaOfAbsConv` is in `NumberTheory/LSeries/Convergence.lean`

The Mathlib contract (line 899) lists it under `Basic.lean`, `Deriv.lean` and `Injectivity.lean`;
at the pin it is defined in `Mathlib/NumberTheory/LSeries/Convergence.lean`.

## N02 — "§3.2 there" in 2.1 names a number this roadmap also has

Line 264 ("of §3.2 there") and the scope paragraph (line 857, "§§3.3, 3.4 and 3.7 there") cite the
periods roadmap by a shorthand. This roadmap has a §3.2 of its own, so the first reads as a forward
reference to it. Write `EllipticCurvePeriodsAndModularParametrizations §3.2`. (The `*Needs:*` lines
and the Dependencies paragraphs carry the full names and are right.)

## N03 — The `*Needs:*` lines cite whole layers of EllipticCurveModularity where one titled unit is used

The routes name the unit (*The bad factors and all Dirichlet coefficients*, *Elliptic coefficient
summability*, *Continuation and the functional equation*, *The three equivalent modularity
formulations*); the `*Needs:*` lines of 2.1, 2.2, 2.4, 3.2 and 5.2 say only "Layers R29.4 and
R29.6". Adding the titles there would make the edge as exact as the route.

## N04 — "It enters every theorem of this roadmap as a hypothesis"

In the Conventions (line 86) this sentence about joint statements reads as if the bridge, 3.2
and 4.1 carried them. Meant: wherever a joint statement enters a theorem, it enters as a
hypothesis.

## Verified sound

Counts: 25 declarations of `Suggested.lean` read (17 definitions, 8 theorems) and compared with
their elaborated types; 16 README targets read (1.1–6.3); 63 source locators verified (17 in
OAI26BSD, 2 in OAI26RHE, 4 in OAI26CC, 40 declarations in 20 files of OAI26lib), none wrong;
39 Checks recomputed or tested against their sections; 19 supplier citations opened on main;
about 50 pinned declarations (Mathlib and Tau Ceti) opened at the pins, every name of the
`*Needs:*` lines among them.

Dependency check (output): `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`. Sections check
(output): `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
UNSECTIONED (a roadmap new to main) block)`. All six supplier roadmaps are on main; the merge
order has this roadmap after EllipticCurveModularity. No overlap with an open pull request: no
second copy, no dropped id, no shared addition id. The package adds no unit to another roadmap
(`additions.json` records 2.1 and 4.1 as sections of this roadmap; see C03). The pull request
changes only this package's folder. No `set_option`, no `lemma`, no sorry'd data, no `example`,
no pull-request number, no machine path in the README or the Lean file.

Headline theorems (README Summary): the bridge (1.2 (a), (b)); its elliptic instance (2.4
(b)–(d)); modularity in coefficient form (3.2); the prime count (4.1 (a)); the rank equality from
the joint statements (6.3 (b), (c)). Each is stated in `Suggested.lean`; the module docstring says
that every headline is statable and why the §3.7 assertion of the periods roadmap is left out.
Padding: only C01.

Ownership by object: searched the roadmaps on main and the open heads for the meromorphic and
internal rank statements, an Euler product over `Nat.Primes` with `ℚ_p` polynomials, a predicate
"L-function of `E`", modularity without a named newform, a prime count with one constant, a
radial bound: no other owner. The pinned Tau Ceti has `WeierstrassCurve.WeakBirchSwinnertonDyer`,
`LSeries.IsContinuationOn`, `LSeries.HasEntireExtension` and the newform and Fricke material, all
cited and not restated; it proves `RiemannHypothesis` nowhere (only conditional statements), and
has no Euler product for `WeierstrassCurve.LSeries`.

### Declarations of `Suggested.lean` and README targets

All declarations are in `namespace TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves`,
under `noncomputable section`, with no `variable` line: every binder is in the signature.

| declaration | README | binders and instances | values computed | agrees |
|---|---|---|---|---|
| `HasMeromorphicOrderAt a z₀ n` | 1.2 (M) | `n : ℕ` cast to `ℤ` | `a ≡ 1`, `z₀ = 0`: `ζ`, order `0`; `a(n) = n!`: only order `∞`, false for every `n` | yes |
| `HasContinuationOrderAt` | 1.2 (C) | existence clause and universal clause, as Tau Ceti's weak predicate | `a ≡ 1`, `z₀ = 0`: `(ζ, ℂ∖{1})`, order `0`; `a = 0` off `0`: order `∞`, false | yes |
| `HasConvexContinuationOrderAt` | 1.2 (V_τ) | `τ : ℝ`; universal only | `a ≡ 1`, `z₀ = 0`: no pair, true for all `n`; 11a1, `τ = 0`: no pair; `τ = 3/2`: `n = 0` only | yes |
| `hasContinuationOrderAt_of_hasMeromorphicOrderAt` | 1.2 (a) | no hypothesis on `a` | proof rechecked for `τ ≥ σ_a` and `τ < σ_a`, `σ_a = ±∞` | yes |
| `hasMeromorphicOrderAt_of_hasContinuationOrderAt` | 1.2 (b), first | `hL` some meromorphic continuation | prime zeta: (C) at `2` with `n = 0`, (M) false, `hL` false | yes |
| `hasMeromorphicOrderAt_iff_of_hasEntireExtension` | 1.2 (b), second | `hτ : abscissaOfAbsConv a ≤ ↑τ` in `EReal` | `a = 0` off `0`: all three false; 11a1 at `τ = 0 < σ_a`: excluded by `hτ` | yes |
| `HasEulerProduct E f` | Conventions, 2.2 | `[E.IsElliptic]`; `Fact p.Prime` inside | 11a1, `s = 2`: factors `8/13`, `121/120` | yes |
| `IsLFunction` | 2.2 | `Differentiable ℂ L ∧ HasEulerProduct` | `E.LSeries` fails (zero on `Re s < 1`, nonzero at `2`) | yes |
| `MeromorphicRankStatement W` | 2.3 `HM_K(W)` | `[Field K] [NumberField K] [DecidableEq K]`, no `IsElliptic` | infinite rank: asserts order `0` | yes (C04) |
| `InternalRankStatement E` | 2.3 `RI(E)` | `Module.rank` as a cardinal equal to `↑r` | rank `ℵ₀`: false | yes |
| `internalRankStatement_iff_meromorphicRankStatement` | 2.4 (b)–(d) | `E.LSeries` is `LSeries (↑ ∘ E.LFunction)` by definition; both sides use `finrank` | 11a1: `0 = 0`; 37a1: `1 = 1` | yes |
| `traceRecurrence`, `coeffOfTraces` | 3.1 `c_q`, `c` | `t : ℕ → ℤ`, read at primes only | 11a1: `c(4) = 2`, `c(16) = −4`, `c(121) = 1`, `c(1) = 1`, `c(0) = 0` | yes |
| `IsModularInCoefficientForm E` | 3.1 | `∃ N (_ : NeZero (N : ℝ)) t`; cusp form on `(Gamma0 N).map (mapGL ℝ)` | 11a1: `N = 11`, `t₂ = −2`, `t₁₁ = 1`; 32a2 at `2`: `t = 0`, `v = 5`; 37a1: `t₃₇ = −1` | yes |
| `isModularInCoefficientForm` | 3.2 | every elliptic `E/ℚ` | route checked against the Tau Ceti statements | yes |
| `UniformPrimeCount σ` | 4.1 `P(σ)` | `C > 0`, all `y ≥ 1` | `y = 1`: `1 ≤ C`; `y = 2`: `1.307 ≤ 4.054 C` | yes |
| `uniformPrimeCount_of_zeroFreeRightOf` | 4.1 (a) | `1/2 ≤ σ < 1` | `σ < 1/2`: hypothesis false; `σ = 1`: Chebyshev | yes |
| `RankBound`, `ZeroFree`, `RadialBound` | 5.1 | over all L-functions; `R` only with the Euler product | 37a1: limit `1`, with `−L′/L` limit `−1`; simple pole: `−1`, fails at `r = 0` | yes |
| `shortModel A B` | Conventions | `a₄ = A`, `a₆ = B` cast to `ℚ` | 37a1 ↦ `(−16, 16)`, `4A³ + 27B² = −9472` | yes |
| `ArithmeticJointStatement` | 5.3 | `UniformPrimeCount (1/2) → ∀ E, …` | vacuous when `P(1/2)` fails | yes |
| `ShortModelJointStatement` | 5.4 | three hypotheses, then `A`, `B`, `a > 0` | 37a1, `a = 1`: `(0, 4)` | yes |
| `rankEquality_of_jointStatements` | 6.3 (b) | `hA`, `hS` only | true if `P(1/2)`; see the last section | yes |
| `rankEquality_of_jointStatements_of_uniformPrimeCount` | 6.3 (c) | `hA`, `hS`, `hP` | follows from (b) | yes (C01) |

Targets with no Lean form (1.1, 2.1, 2.2 clauses, 2.3 upper and lower statements, 2.4 (a), 4.1
(b)–(d), 5.1 (a)–(b), 5.2, 6.1, 6.2, 6.3 (a)) are in the next table.

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 independence | `L₁ = ζ`, `L₂ = ζ` changed at one point | same punctured germ, same order | holds | none |
| 1.1 finite order | `a(n) = n!`; `a = δ₀`; `a ≡ 1` | orders `∞`; `∞`; `−1, 0, 1` at `1, 0, −2` | hypotheses `σ_a < ∞`, some `n ≥ 1` both needed | none |
| 1.1 divergence | `a(n) = n!` | `LSeries a s = 0` for all `s` | holds | none |
| 1.2 (a), (C) | `L` with a wrong value at `z₀`; poles of `L` | normal form analytic at `z₀`, same order; `U = ℂ∖P` connected | holds | none |
| 1.2 (a), (V_τ) | `τ ≥ σ_a`; `τ < σ_a`; `σ_a = −∞` | pair is a continuation; no pair (junk `0` on the strip forces `F = 0`); as first | holds for every real `τ` | none |
| 1.2 (b) first | `U` a disc not meeting `Re s > σ` | `F`, `L` agree through `Re s > σ_a`, where both equal the series | holds | none |
| 1.2 (b) second | `a = 0` off `0` (`σ_a = −∞`); `σ_a = +∞` | all readings false; excluded by `HasEntireExtension` | holds | none |
| 2.1 coefficients | 11a1 at `2`, `11` | `1/(1 + 2T + 2T²) = 1 − 2T + 2T² + 0T³ − 4T⁴`; `1/(1 − T)` | holds | none |
| 2.1 nonvanishing of factors | good `p`, `Re s > 3/2` | roots of size `p^(−1/2) > p^(−3/2)` | holds | none |
| 2.1 Check, divergence at `1` | primes `p ≡ 1 (mod 5)` | `a_p ≡ 2 (mod 5)`, so `abs a_p ≥ 1`; `Σ 1/p` diverges | holds | none |
| 2.2 uniqueness, finite order | two L-functions; `L(2)` | equal on `Re s > 3/2`; `L(2) ≠ 0` | holds | none |
| 2.3 `Upper ∧ Lower ⟹ RI` | rank `ℵ₀` | `Lower` true, `Upper` false | holds | none |
| 2.4 (a) | §3.7 reads `toNat` of the order | order is a natural number, so `toNat` loses nothing | holds | none |
| 2.4 (b) | fields of the weak predicate | (C) at `z₀ = 1`, `n = finrank` is the structure field by field | holds | none |
| 2.4 (c), (d) | infinite rank | `HM` asserts `0`; `RI` false; Mordell–Weil excludes the case | holds | none |
| 3.1 slash | `W_N`, weight `2` | `N · (Nz)^(−2) f(−1/(Nz)) = N^(−1) z^(−2) f(−1/(Nz))`; `W_N² = −N`, acting by `N²(−N)^(−2) = 1` | README formula right | none |
| 3.1 wrong level | `N = M q^j` at an additive `q` | `f ∣ W_N` is proportional to `f(q^j z)`, not `±f` | level pinned by (iii) | none |
| 3.2 (ii) | trivial character | `v_q(M) = max(1, 0) = 1` exactly when `t_q ≠ 0` | holds | none |
| 4.1 (a) route | `[1, y₀]` | left `≤ θ(y₀) + y₀`, right `≥ C` | holds | none |
| 4.1 (d) | `σ = 1` | `abs(θ − y) ≤ (log 4) y` | holds | none |
| 5.1 (a) | rank `ℵ₀`; no L-function | every `r ≤ r₀` contradiction; vacuous | holds | none |
| 5.1 (b) | `R = L` | limit `r₀ ≥ r > c` | holds | none |
| 5.2 | zeros of `L` at `0, −1, …`; `s = 0` | `Λ(−k) = wΛ(2 + k) ≠ 0`; `Γ(0) = 0` in Mathlib | statement on `Λ` and on `Re s > 0` right | none |
| 5.2 Check | 11a1 | `√11/(2π) = 0.5279`, times `0.2538` is `0.1340` | holds | none |
| 6.2 | `y² = x³ + x/16 + 1/64`, `u = 1/2` | `a₄ ↦ 16 a₄ = 1`, `a₆ ↦ 64 a₆ = 1` | holds | none |
| 5.4 Check | 37a1, `X = 4x`, `Y = 8y + 4` | `Y² = X³ − 16X + 16`; `u = 1/2`, `t = −1/2` | holds | none |
| 6.3 (b) | `P(1/2)` false | both joint statements vacuously true; the conclusion is then the unconditional rank equality | true through 4.1 (c) only | last section |
| Conventions Check | 11a1 mod `2`; `(5, 5)` | 4 affine points, `a₂ = −2`; `30 = 30` | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 | yes, main | yes | unit *The bad factors and all Dirichlet coefficients*: transport from completions to `ℚ_p`, prime-power recurrences |
| 2.1 | EllipticCurveModularity Layer R29.6 | yes, main | yes | unit *Elliptic coefficient summability*, `Re s > 3/2` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, main | yes | Euler product over primes of `𝓞_K`, nonvanishing, positivity |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, main | yes | nonvanishing on `Re s > 3/2` |
| 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes, main | yes | `IsContinuation`, and over `ℚ` the entire one |
| 2.2 | EllipticCurveModularity Layer R29.6 | yes, main | yes | unit *Continuation and the functional equation* |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes, main | yes | open convex `U ⊇ {Re s > 3/2}`, `1 ∈ U` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes, main | yes | `analyticRank = (analyticOrderAt F 1).toNat`; values for 11a1, 37a1 |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes, main | yes | weak assertion over a number field; worked examples `389.a1`, `5077.a1` exist |
| 2.4 | EllipticCurves Layer 6 | yes, main | yes | Mordell–Weil |
| 2.4 | EllipticCurves §7.3 | yes, main | yes | statement-only BSD over `ℚ` with a continuation of the actual series |
| 2.4 | EllipticCurveModularity Layer R29.6 | yes, main | yes | entire completed function |
| 3.2 | EllipticCurveModularity Layer R29.3 | yes, main | yes | attached newform, trivial character, integer coefficients |
| 3.2 | EllipticCurveModularity Layer R29.4 | yes, main | yes | `P_ℓ(E, T) = 1 − A_ℓ(F)T + (ℓT² or 0)` at every prime |
| 3.2 | EllipticCurveModularity Layer R29.6 | yes, main | yes | unit *The three equivalent modularity formulations*; Fricke eigenvalue `−1` for 11a1 |
| 3.2 | EllipticCurves Layer 3 | yes, main | yes | Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9 | yes, main | yes | `ZeroFreeRightOf`; at `K = ℚ`, `θ(x) − x = O(x^σ log² x)` with an absolute constant, `σ ∈ [1/2, 1)` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, main | yes | states `RiemannHypothesis` as a theorem; used by (c) only |
| 5.2 | EllipticCurveModularity Layer R29.6 | yes, main | yes | `Λ(s) = w Λ(2 − s)`, `w = ±1`, level the conductor |

Also opened, cited in Checks only: ArithmeticStatisticsPartVI, *Heegner logarithm and low rank*
(on main; it states that analytic rank zero or one gives the same algebraic rank over `ℚ`).

## Not verifiable

- The licence of the formal library: the manifest's note says Apache-2.0; only the header of the
  comparator file was read (OAI26CC lines 6–20).
- The sentence of the scope paragraph that the formal library closes both statements "through
  its own statements on the zeros of zeta functions of number fields": the files read
  (`EllipticRank/Main.lean`, `RankCircuits/Analytic/HW.lean`) show an effective prime count and
  window tests as inputs, and not where those come from.
- The numerical values `L(E, 1) ≈ 0.2538` and the ranks and orders of 389a1 and 5077a1 are taken
  from the periods roadmap and were not recomputed.
- No Lean was run in this pass: the elaborated types of the 25 declarations were read, not
  recomputed.
- Ownership against board packages was checked only for packages whose README is in this
  checkout.

## Source issues

- none

Source independence: 9 passages compared with 4 sources, none shared; largest share OAI26lib, 43 of 74 locators; contents compared with OAI26BSD (its contents page, Chapters 2–16 in two parts) and with the folder layout of OAI26lib: independent, the order of Layers 1–6 being forced by the `*Needs:*` lines of 2.4, 3.1, 5.3, 5.4 and 6.3.

Research link: The statements of 2.3 are Theorems 1.1–1.3 of OpenAI (2026), OAI26BSD, whose formal library carries the joint statements of Layer 5; the meromorphic statement is the comparator file's; 3.2 rests on the modularity theorem through EllipticCurveModularity. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the rank statements and joint statements, carried by openai/math at commit 25d68c0 (files read, not refereed). Field: number theory. No cited author matches the pull request's author. Fit: Tau Ceti has the weak predicate, continuations, Mordell–Weil and Fricke signs.

## For the human reviewers

- Statement 6.3 (b) (`Suggested.lean` line 243) is true only through 4.1 (c): `RiemannHypothesis` from GeneralizedRiemannHypothesisFromWindowBounds §5.2 (README line 567). Were `P(1/2)` false, both joint statements would hold vacuously.
- The two hypotheses of 6.3 jointly contain its conclusion: the rank bound gives `rank ≤ order`, the short-model statement `order ≤ rank`; the deduction (6.1–6.3) is a change of model and assembly. README lines 35–39 say so.
- Licence: eleven definitions of `Suggested.lean` restate declarations of openai/math (`MainStatement`, `IsLFunction`, `HW.RankBound`, `HW.Radial`, `Atlas`, `StrongAt`, `PNT.Effective`, `HasOrder`, `LowerShort`; comparator `WeakBSD`, whose file carries an Apache-2.0 header of The Formal Conjectures Authors).
- The board's design TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (not accepted) plans the rational-prime Euler product, the L-function of `E` and the zero criterion, naming this roadmap as consumer; this package states them itself (2.1, 2.2, 5.2).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d72316e364ddee998eddcb05882aca1c7b80afd1", "job": "RT-RankAndOrderOfVanishingForRationalEllipticCurves~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
