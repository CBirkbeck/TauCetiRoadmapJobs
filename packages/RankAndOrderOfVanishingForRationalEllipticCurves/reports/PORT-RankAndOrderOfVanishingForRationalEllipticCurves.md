# PORT-RankAndOrderOfVanishingForRationalEllipticCurves

- Branch: `roadmap/rank-and-order-of-vanishing-for-rational-elliptic-curves`, from `7aa8c96`.
- Head commit: `06b5cfb84`, "RankAndOrderOfVanishingForRationalEllipticCurves: roadmap (README, Suggested.lean, metadata)".
- Folder: `TauCetiRoadmap/RankAndOrderOfVanishingForRationalEllipticCurves/` (`README.md`, `Suggested.lean`,
  `metadata.toml`). Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves.Suggested`:

    Build completed successfully (13752 jobs).

7 warnings, all `declaration uses `sorry``: one for each of the seven theorems (lines 78, 85, 92, 134,
176, 190, 245). No other warning or error.

## Gate

    gate RankAndOrderOfVanishingForRationalEllipticCurves: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The first run, before the commit, reported only `dirty=1` (the folder was untracked). After the commit
every counter is 0.

Dependency check (`gate --depcheck … --movable`):

    depcheck: 53 roadmaps, 180 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Sections check (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

Adds the roadmap RankAndOrderOfVanishingForRationalEllipticCurves. Its subject is the rank part of the
Birch and Swinnerton-Dyer conjecture over `ℚ`: for an elliptic curve `E/ℚ`, the rank of `E(ℚ)` equals
the order of vanishing of `L(E, s)` at `s = 1`. The roadmap states this equality in the two exact forms
used by a machine-written manuscript and its Lean library (OpenAI Math Release, December 2026). The
*meromorphic rank statement* is defined over every number field. The *internal rank statement* asks for
exactly one entire function with the Euler product of `E` over the rational primes, of order the rank at
`1`. The roadmap ties both to what Tau Ceti already has. Layer 1 proves a general bridge between three
readings of the order of a continued Dirichlet series at a point: through a meromorphic continuation,
through Tau Ceti's `LSeries.IsContinuationOn`, and through convex continuations. For every `E/ℚ` this
makes the two rank statements and Tau Ceti's `WeierstrassCurve.WeakBirchSwinnertonDyer` equivalent.
Layer 3 derives modularity in coefficient form (a weight-two cusp form on `Γ₀(N)` with the Dirichlet
coefficients of `E`, Hasse-bounded traces, the bad primes those dividing `N`, and a Fricke sign) from
EllipticCurveModularity. Layer 4 proves a prime count `abs(θ(y) − y) ≤ C y^σ (1 + log y)²` with one
constant on `[1, ∞)` under a zero-free half-plane of `ζ`. Layers 5 and 6 state the library's two joint
statements (the rank bound with the Riemann hypothesis for `L(E, s)` and a radial bound; the existence
of independent points on short Weierstrass models) and deduce the rank equality from them. The joint
statements enter only as hypotheses. The roadmap proves no unconditional rank statement, and it says
so.

## Dependencies on roadmaps still in pull requests

None. Every supplier the README cites is on main: EllipticCurveModularity,
EllipticCurvePeriodsAndModularParametrizations, EllipticCurves, ArithmeticStatisticsPartVI (Checks
only), and RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds
(both nested in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`). The overlap report lists
no cited id that an open pull request drops and no id that only an open revision defines.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the rule. It states the seven headline theorems
(the three clauses of the bridge 1.2, its elliptic instance 2.4 (b)–(d), modularity in coefficient form
3.2, the prime count 4.1 (a), and the rank equality 6.3 (c)). Its other declarations are the definitions
those statements need: the three readings, Euler products and L-functions, the two rank statements, the
trace recurrence and coefficients, the coefficient form, the prime count, the rank bound, the zero-free
statement, the radial bound, and the two joint statements. It has no API lemmas, boundary cases,
examples or sorry'd data. The module docstring says that every headline is statable. It also says that
6.3 (b) is 6.3 (c) together with 4.1 (c), and that the weak assertion of
EllipticCurvePeriodsAndModularParametrizations §3.7 is not a carrier at the pins. The file is unchanged
from the package.

`#check @name` pass: I temporarily appended `#check @…` for all 23 declarations and `#min_imports` to the
file, built it once, and then restored the file (`git diff` empty before the commit). Each elaborated
type matches its README statement and the type recorded in `signatures.md`. The file has no `variable`
line, so no binder can be lost. Nothing changed. `#min_imports` reported "Imports are minimal, but can
be normalized". The extra modules it marks (`EllipticCurve.LFunction`, `EllipticCurve.VariableChange`,
`Meromorphic.Order`, `LSeries.Continuation`, `LSeries.EntireExtension`) are ones the file uses directly,
so I kept the header as it is. Every imported module exists at the pins (the build resolves them).

## Supplier replacements and duplication removals

None in this port. Both lists below came back empty:

- Every backticked Mathlib and Tau Ceti name in the README was searched in the pinned sources
  (`.lake/packages/mathlib`, `.lake/packages/TauCeti` at the manifest's revisions), and so were the files
  the supplier contracts give. All 62 library lemma and definition names exist at the files stated,
  and so do the basic carriers (`Meromorphic`, `analyticOrderAt`, `HasProd`, `riemannZeta`,
  `RiemannHypothesis`, `CongruenceSubgroup.Gamma0`), for example
  `TauCeti.coe_normalizedFrickeOperatorCusp` in `Fricke/Normalized.lean`, `TauCeti.frickeGL` in
  `Fricke/Matrix.lean` and `LSeries.abscissaOfAbsConv` in `LSeries/Convergence.lean`. The nine names the
  citation resolver lists (`Atlas.StrongAt`, `HW.EllipticRH`, `Join.LowerShort`, `Join.MainStatement`,
  `Radial.ellipticRH`, `Radial.rankBound`, `Rat.weakBSD`, `WeierstrassCurve.Affine.NumberField.WeakBSD`,
  `WeierstrassCurve.Affine.Rat.weakBSD`) are declarations of the sources OAI26lib and OAI26CC. Each is
  cited as a locator next to its file, not as a supplier.
- Duplication sweep by object: I searched main, the 408 open roadmap pull requests (with `roadmaps grep`)
  and the board's packages for each of these objects:
  - a meromorphic continuation of an L-series;
  - the weak predicate and other rank/order statements;
  - an Euler product over `Nat.Primes` with local polynomials;
  - a prime count with `(1 + log y)²`;
  - a radial or logarithmic-derivative bound;
  - the Riemann hypothesis for `L(E, s)` and zeros of `Λ(E, s)`.

  I also searched the pinned Tau Ceti for an elliptic Euler product (`HasProd` with `localPolynomial`),
  a `Chebyshev.theta` bound under `ZeroFreeRightOf`, and a meromorphic-to-`IsContinuationOn` bridge. No
  other owner turned up. The rank statements in the low-rank roadmaps (RankZeroOneBSDPartII,
  GrossZagierAndArithmeticHeightsPartII, CMRankZeroConverse) are analytic rank at most one and are not
  the general statement. The 55 checked-out open heads hold nothing on these objects. "Scope and
  ownership" is unchanged.
- The two planned gaps are recorded as sections of this roadmap (2.1, 4.1), as `additions.json` says.
  Each section carries its reason for being here. No supplier folder was edited.

## README fixes made in the port

1. **Conventions, *The L-series*** (this applies the accepted package review's remark C03, which no
   later repair had applied). The sentence "no statement below reads it outside `Re s > 3/2`" was
   false. Reading (C) of 1.2 and the Tau Ceti weak predicate read the series on `Re s > σ_a`. 1.1, the
   reading (V_τ) for `τ < σ_a`, and several Checks deliberately use the value `0` outside the half-plane
   of absolute convergence. The bullet now says that an L-series is absolutely summable on `Re s > 3/2`
   for an elliptic curve (2.1). It says that the statements read it on its half-plane of absolute
   convergence, except 1.1, the reading (V_τ) for `τ < σ_a(a)` and the Checks that exhibit the value `0`.
2. **Summary, the rank-equality headline.** The bullet read "If, given that count of primes, every `E`
   satisfies …, and if a short Weierstrass model … always has `a` independent rational points, then the
   internal rank statement holds". That omitted the hypothesis `P(1/2)` of 6.3 (c), the one the Lean
   headline carries. As worded, the bullet could only be 6.3 (b), which takes `P(1/2)` from
   `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds. It also gave the
   bare conclusion of the short-model statement in place of the statement, and named only `RI` as the
   conclusion. It now states 6.3 (c) with its three assumptions and its three conclusions (internal and
   meromorphic rank statements and the weak predicate). It then says that the count at `σ = 1/2` follows
   from the Riemann hypothesis, which GeneralizedRiemannHypothesisFromWindowBounds states as a theorem,
   and that this discharges the first assumption (6.3 (b)).
3. **4.1 (c).** "`P(1/2)` holds: (b) with GeneralizedRiemannHypothesisFromWindowBounds §5.2" now names
   what is taken from that section: "(b) with `RiemannHypothesis`, which
   GeneralizedRiemannHypothesisFromWindowBounds §5.2 states as a theorem". This adds no claim. A reader
   should see that (c) has the strength of the Riemann hypothesis and where it comes from.

No other text changed. The package README was already in the required order: overview, Conventions,
Layers 1–6, Worked examples, Downstream consumers, Scope and ownership, Exact supplier contracts,
References. The other remarks of the accepted review and of both red-team rounds were already applied
in the package, as the two fix reports record. I checked each at this head.

## Supplier citations (checked on main)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, `###` heading in Layer R29.4 | yes | local polynomial at every prime, both prime-power recurrences, transport to `ℚ_p` |
| 2.1 | EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*) | yes | yes | summability for `Re s > 3/2` |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product over primes of `𝓞_K`, `LSeries_ne_zero`, `LSeries_pos` for real `s > 3/2` |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes | `IsContinuation` (open, convex, `⊇ {Re s > 3/2}`, `∋ 1`); over `ℚ` the entire continuation from R29.6 |
| 2.4 (Checks of 2.1, 2.2, 5.2, 6.3) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | `analyticRank = (analyticOrderAt F 1).toNat` with finiteness; 11a1 order 0, value ≈ 0.2538419; 37a1 order 1 |
| 2.4, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes | yes | weak assertion: every convex continuation has analytic rank the Mordell–Weil rank |
| 2.3, 6.3 (Checks) | EllipticCurvePeriodsAndModularParametrizations, worked examples `389.a1`, `5077.a1` | yes, heading "`389.a1 = 389a1` and `5077.a1 = 5077a1`" | yes | ranks and orders 2 and 3 |
| 2.2, 2.4, 5.2 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes | yes | entire completed function, `Λ(s) = wΛ(2 − s)` |
| 3.2 | EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*) | yes | yes | attached newform, trivial character |
| 3.2 | EllipticCurveModularity Layer R29.6 (*The three equivalent modularity formulations*) | yes | yes | existence of the attached newform |
| 2.4 | EllipticCurves Layer 6; EllipticCurves §7.3 | yes (`### Layer 6`, `#### 7.3 The statement of BSD over ℚ`) | yes | Mordell–Weil; the statement Tau Ceti's predicate realises |
| 3.2 | EllipticCurves Layer 3 | yes (`### Layer 3 … the Hasse bound`) | yes | Hasse bound |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf`, body of `TauCeti.ZeroFreeRightOf` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes | at `K = ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` with an absolute constant, `σ ∈ [1/2, 1)`; `O(√x log² x)` under `RiemannHypothesis` |
| 4.1 (c) | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `riemannHypothesis : RiemannHypothesis` |
| 2.4, 5.3, 5.4 (Checks) | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) | yes, `####` heading inside Layer 4 | yes | analytic rank ≤ 1 gives the same algebraic rank |

## Adversarial mathematics pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions Check, 11a1 mod 2 | `y² + y = x³ + x²` over `𝔽₂` | affine points `(0,0),(0,1),(1,0),(1,1)` + `∞` = 5; `a₂ = 2 + 1 − 5 = −2`; `P₂ = 1 + 2T + 2T²` | holds | none |
| Conventions Check, Euler factors at `s = 2` | `p = 2`, `p = 11` | `1 + 2/4 + 2/16 = 13/8` → `8/13`; `1 − 1/121 = 120/121` → `121/120`; reciprocal convention gives `13/8`, `120/121` | holds, convention pinned | none |
| Conventions, independence | `(5,5)` on 11a1; empty family | `25 + 5 = 30 = 125 − 25 − 50 − 20`, order 5, so `5·P = 0`, not independent; empty family independent | holds | none |
| Conventions, L-series reading | 1.2 (C) at 11a1; 1.1 divergence; 2.2 Check | (C) reads `Re s > σ_a` with `1 ≤ σ_a ≤ 3/2`; 1.1 uses `LSeries a ≡ 0` for `σ_a = +∞`; `E.LSeries ≡ 0` on `Re s ≤ 1` | old sentence ("never outside `Re s > 3/2`") false | sentence rewritten (fix 1) |
| 1.1 finite order | `a = δ₀`; `a(n) = n!`; `a ≡ 1` | `δ₀`: `σ_a = −∞`, series `≡ 0`, order `∞` though `a ≠ 0`; `n!`: `σ_a = +∞`, order `∞`; `ζ`: orders `−1, 0, 1` at `1, 0, −2`, `ζ(0) = −1/2` | both hypotheses needed; clause "`n ≥ 1`" right | none |
| 1.2 (a), (V_τ) for `τ < σ_a` | 11a1, `τ = 0` | admissible `F` would vanish on `0 < Re s < 1` (junk `0`), hence on `U`, while series at `2` ≈ `8/13 · 121/120 ·…` ≠ 0 | no admissible pair; (V_0) vacuous for all `n` | none |
| 1.2 (a), (V_τ) for `τ ≥ σ_a` | convex `U ⊇ {Re s > τ}` | `U ∩ {Re s > σ_a}` convex, `F` and series agree on `{Re s > τ}`, so on `U ∩ Ω` | convex pair is a continuation | none |
| 1.2 Check, pole on the segment | `a ≡ 1`, `z₀ = 0` | segment `[0, max(τ,1) + 1] ∋ 1`; `ζ` has a pole at 1; for `τ < 1` the junk strip forces `F ≡ 0` against `ζ(2) = π²/6` | no admissible pair, (V_τ) holds for `n = 0` and `n = 5` | none |
| 1.2 Check, prime zeta | `z₀ = 2` | `P(2) ≈ 0.4522 > 0`, order 0; `P(s) − log(1/(s−1))` bounded at `1⁺`, not meromorphic | (C) holds, (M) fails, so (b) needs `hL` | none |
| 1.2 (b), second clause | `τ = σ_a`; `σ_a = −∞` | entire `G` equals series on `Re s > σ_a ⊇ Re s > τ`, so `(ℂ, G)` admissible; `HasEntireExtension` requires `σ_a < ⊤` | holds | none |
| 2.1 coefficients | 11a1 at 2 (good), 11 (split) | `1/(1 + 2T + 2T²) = 1 − 2T + 2T² + 0T³ − 4T⁴`; `a₄ = (−2)² − 2 = 2`; `1/(1 − T)` gives `a₁₂₁ = 1`, good recurrence would give `1 − 11 = −10` | holds | none |
| 2.1 Euler product | good `p`, `Re s > 3/2`; bad `p` | `abs(α p^(−s)) = p^(1/2 − Re s) < p^(−1) < 1`; `abs(±p^(−s)) < 1` | factors nonzero, local sums converge | none |
| 2.1 Check, junk at 1 | 11a1, `p ≡ 1 (mod 5)` | `5 ∣ #Ẽ(𝔽_p)` so `a_p ≡ p + 1 ≡ 2 (mod 5)`, `abs a_p ≥ 1`; `Σ_(p≡1 (5)) 1/p = ∞` | `E.LSeries 1 = 0 ≠ 0.2538` | none |
| 2.2 uniqueness | series cut off at `3/2` | equals the series on `Re s > 3/2` (Euler product), `0` at `1`, not continuous at `Re s = 3/2` | "entire" needed | none |
| 2.3 `Upper ∧ Lower ⇒ RI` | `rk = ℵ₀`; `rk = 2`, order 2 | `ℵ₀`: `Lower` true (every `m ≤ ℵ₀`), `Upper` false; `2`: `m = 2` gives `2 ≤ rk`, `Upper` gives `rk ≤ 2` | holds | none |
| 2.3 Check, 389a1 | `(−1, 1)`, `(0, 0)` on `y² + y = x³ + x² − 2x` | `1 + 1 = −1 + 1 + 2 = 2`; `0 = 0` | holds | none |
| 2.4 (c) | `WeakBSD ⇒ HM` via 1.2 (b) | entire extension from 2.2 (`of_extension_of_eq_on_lt_re`); (M) on some half-plane moved to `Re s > 3/2` by 1.1 independence | holds | none |
| 2.4 (d) | infinite rank | `HM` would assert order `0 = finrank`; `RI` false; Mordell–Weil (`fg_point_of_numberField`) gives `rk = frk` | holds | none |
| 3.1 (ii) | 11a1 at 11; 32a2 at 2; 37a1 at 37 | `t₁₁ = 1`, `v = 1`; `t₂ = 0`, `v₂(32) = 5`; `t₃₇ = −1`, `v = 1`; root number of 37a1 `= a₃₇ = −1` (rank 1) | holds | none |
| 3.1 coefficients | 11a1 | `c(4) = t₂c(2) − 2c(1) = 4 − 2 = 2 = a₄`; `c(121) = 1`; `c(1) = 1` (empty product); `c(0) = 0` | holds | none |
| 3.1 (iii), slash | `W_N`, weight 2; `W_N² = −N·I` | `abs(det)^(k−1)(Nz)^(−2) = N^(−1)z^(−2)`; scalar `−N`: `(N²)^1·(−N)^(−2) = 1`; factorless variant: `f = N² f` | Mathlib slash right; variant excluded | none |
| 3.2 Check | 11a1 | Fricke eigenvalue `−1`, root number `−(−1) = +1`, `t₂² = 4 ≤ 8` | holds | none |
| 4.1 (a) on `[1, y₀]` | any `y₀` | left `≤ θ(y₀) + y₀`, right `≥ C·1·1` | one constant exists | none |
| 4.1 Checks | `y = 1`, `y = 2`, `σ = 1/2` | `abs(0 − 1) = 1 ≤ C`; with `log² y` right side `0`; `2 − log 2 = 1.307`, `√2(1 + log 2)² = 1.4142 × 2.8667 = 4.054` | holds; `1 + log y` needed | none |
| 4.1 (d) | `σ = 1` | `abs(θ − y) ≤ max(θ, y) ≤ (log 4)y`, `log 4 = 1.386 ≥ 1`, `(1 + log y)² ≥ 1` | `P(1)` holds | none |
| 4.1 (c) | `P(1/2)` | `θ − y = O(√y log² y)` gives `ψ − y = O(√y log² y)`, so `ζ ≠ 0` on `Re s > 1/2` | (c) has the strength of RH, from GeneralizedRiemannHypothesisFromWindowBounds §5.2 | source of `RiemannHypothesis` named (fix 3) |
| 5.1 (a) | 37a1; simple pole; rank `ℵ₀` | `x L′/L(1 + x) → 1`; with `−L′/L`: `−1`, clause `r = 1`, `c = 1/2` fails; pole: `→ −1`, clause `r = 0`, `c = −1/2` fails; `ℵ₀`: `r₀ + 1 ≤ rk` would give `r₀ + 1 ≤ r₀` | holds; sign pinned | none |
| 5.2 | `s = 0`; `s = −k`; 11a1 | Mathlib `Γ(0) = 0` while `Λ(0) = wΛ(2) ≠ 0`; `1/Γ(−k) = 0` (junk `1/0 = 0` equals the true value) so `L(−k) = 0`, `Λ(−k) = wΛ(2 + k) ≠ 0`; `√11/(2π) = 0.52786`, `× 0.25384 = 0.13399` | relation only on `Re s > 0`; statement reads `Λ` | none |
| 5.3 | 11a1, 37a1 | rank bound `0 ≤ 0`, `1 ≤ 1` | holds | none |
| 5.4 Check | 37a1, `X = 4x`, `Y = 8y + 4` (`u = 1/2`, `t = −1/2`) | `Y² = 64(y² + y) + 16 = 64(x³ − x) + 16 = X³ − 16X + 16`; `4(−16)³ + 27·16² = −16384 + 6912 = −9472`; `(0,4)`: `16 = 16` | holds | none |
| 6.2 scaling | `y² = x³ + x/16 + 1/64`, `D = 2` | `smul_shortCurve` with `u⁻¹ = 2`: `16·(1/16) = 1`, `64·(1/64) = 1`; `u = 2`: `(1/16)/16 = 1/256` | holds; direction pinned | none |
| 6.2 discriminant | `W_(1,1)` | `Δ = −16(4 + 27) = −496 ≠ 0`; `Δ(u•E) = u^(−12)Δ(E)` | `4A³ + 27B² ≠ 0` ⇔ `E` elliptic | none |
| 6.3 (c), Lean | hypotheses `hA hS hP` | `hA hP` gives `RB ∧ ZF ∧ Rad` for all `E`; `hS` needs 3.2, that and `hP`; then 6.2, 6.1, 6.3 (a), 2.4 | conclusion not contained in any one hypothesis; needs existence of L-functions (2.2) and the change of model | none |
| Summary, rank equality | 6.3 (b) vs (c) | old bullet had no `P(1/2)` hypothesis and only `RI` as conclusion, unlike the Lean headline 6.3 (c) | mismatch with the stated headline | bullet rewritten (fix 2) |
| Lean `RadialBound` | coercion of `1 + x` | `R (1 + x)` with `x : ℝ` elaborates as `R (1 + ↑x)`; `x * (…).re : ℝ` | matches README | none |
| Lean `IsModularInCoefficientForm` | `N = 0` | `NeZero (N : ℝ)` excludes it; README "`N > 0`" | agree | none |
| Lean `MeromorphicRankStatement`, `InternalRankStatement` | `DecidableEq ℚ` instance | both use the canonical instance; `#check` shows `[DecidableEq K]` explicit for the number-field form | agree | none |

## Unresolved, for the maintainers

- The opening overview is 741 words, against the guide's "up to about 500 for a long roadmap". The
  package's was 684. The 57 words I added restore the hypothesis `P(1/2)` and the conclusions of the
  headline 6.3 (c). I did not shorten the overview further, so that no claim is lost.
- The questions the red team put to the human reviewers still stand. 4.1 (c) and 6.3 (b) hold only
  through `RiemannHypothesis` taken as a theorem from GeneralizedRiemannHypothesisFromWindowBounds §5.2
  (`Suggested.lean` states 6.3 (c), which does not use it). The two joint statements together contain
  `rank ≤ order` and `order ≤ rank`; the Summary and Conventions say so. Several definitions of
  `Suggested.lean` follow declarations of openai/math (Apache-2.0) closely.
- Ownership against open pull requests: checked with `roadmaps grep` over the heads of all 408 open
  roadmap pull requests and main, and against the 55 checked-out heads listed for this job. Nothing
  found.
- Untrusted text: nothing in the package, its reports or the cited roadmaps asked for an action outside
  this job.


Pull request: #7620 (roadmap/rank-and-order-of-vanishing-for-rational-elliptic-curves at 06b5cfb)
