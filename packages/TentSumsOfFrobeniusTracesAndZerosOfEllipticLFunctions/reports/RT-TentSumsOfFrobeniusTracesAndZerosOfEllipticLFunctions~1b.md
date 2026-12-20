<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40489#issuecomment-7892769893 -->
Red team round 1 pass b (claude) of 302deb1

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: analytic number theory. Published-mathematics test fails for the headlines 3.4, 4.2 and 6.3 and the notion of tent hypothesis: carried only by OAI26RHE, a preprint in a code repository, not refereed; the one Lean file of OAI26lib read holds no tent sum, so decision 1 is not shown to cover them. Layer 5 rests on Mestre, Compositio Math. 58 (1986), verified on the Numdam scan; Bober and Suzuki venues not verified. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 5 sources, none shared (longest common run five words, in the description of the unitary normalisation in 6.1); largest share OAI26RHE, 21 of 31 citations; contents compared with OAI26RHE through its section headings (1.1, 1.2, 11.1–11.5, 12.1–12.3): independent, Layers 3 and 5 have no counterpart section and the order of criterion and explicit formula is reversed.

**Research link:** Layer 5 is the explicit formula of Weil in Mestre's form (Mestre 1986) and Suzuki's second-primitive formula (Suzuki 2022) for a triangular test function, as Bober (2013) uses to bound analytic ranks under the Riemann hypothesis for `L(E, s)`; Layers 3, 4 and 6 state the criterion of OpenAI (2026). README sources and the texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The bound `|b_m(p^j)| ≤ m + 1` of 6.1 is justified by "the eigenvalues have absolute value at most 1", which no section in the needs of 6.1 states at a prime of additive reduction

   An implementer of 6.1 has nothing to cite for the bad primes that are not multiplicative, and the bound is what gives the absolute convergence of the Euler product of `L_m` on `Re u > 1` (third bullet of 6.1), the summability of the Euler sum of the record `d_m` (6.2) and with them the hypotheses of 5.3 in 6.3.

   How I know. The needs line of 6.1 (line 895) is 1.3, ModularityAndLanglandsExtensions §4.17 and two Tau Ceti declarations. 1.3 gives the normalised roots at good primes and, at a bad prime, only `b(p^j) = (a_p/√p)^j` for `m = 1`. §4.17 (in `TauCetiRoadmap/ModularityAndLanglandsExtensions/README.md`) defines `Λ(Sym^n E, s)` by the Weil–Deligne factors at all primes and states no bound on their roots. The second bullet of 6.1 treats good and multiplicative reduction only. At an additive prime the space `W_p` can be nonzero for `m ≥ 2` although it is zero for `m = 1`: for `y² = x³ − x` and `m = 4`, the roadmap's own example, the middle summand is the trivial character (third Check of 6.2), so the local factor at the additive prime `2` contains the zeta factor `1 − 2^(−u)`, a root of absolute value `1` that neither `b(2^j) = 0` of 1.3 nor §4.17 accounts for. The source proves the bound at such primes by a separate argument (OAI26RHE p. 977, the paragraph on bounds for the local roots, OAI26RHE line 49675: potentially good primes by passing to an extension with good reduction, potentially multiplicative ones by the Tate curve and its ramified quadratic twist); the roadmap keeps the conclusion and drops the input.

   Smallest repair: in 6.1, add to the first bullet its route at the remaining bad primes, in the roadmap's words: at potentially good reduction the monodromy is zero and, over a finite extension with good reduction, a Frobenius lift acts on `H¹` with the two Hasse roots, so every eigenvalue of `r_m(Fr_p)` on `W_p` has absolute value `1` after normalisation; at potentially multiplicative reduction `W_p` is the line with root `±p^(−m/2)` or is zero. Add the owners to the needs line and to the Dependencies paragraph of Layer 6: EllipticCurves §4.3 (Néron–Ogg–Shafarevich) and §4.6 (the Tate curve), and EllipticCurves Layer 3 (the Hasse bound over the residue extension); EllipticCurvePeriodsAndModularParametrizations §3.2 already makes the same case distinction for `m = 1` and can be cited for it. Tested on the instance above: for `y² = x³ − x`, `m = 4`, `p = 2` the repaired bullet gives roots of absolute value `1` on `W_2`, so `|b_4(2^j)| ≤ dim W_2 ≤ 5`, and the coefficient `b_4(2^j) − e_4` of the quotient is bounded as 6.2 needs.

**Summary.** Possibly out of scope: the tent criterion and the symmetric-power statement are carried only by an unrefereed preprint; the one Lean file of its library read here holds no tent sum. One finding (P2): the bound on the symmetric-power power sums in 6.1 rests, at the primes of additive reduction, on a fact about Frobenius on inertia invariants that no cited section states. Two small corrections and five format notes, none blocking. Every identity, numerical Check and proof route of Layers 1 to 5 was recomputed and holds; every supplier section and every library declaration named in the README exists where it is cited and states what is used; all source locators resolve.

## C01 — Section 2.3 states a general theorem on cusp forms inside this roadmap, although its natural owner, ZerosOfLFunctions, is a roadmap on main

2.3 is stated for every arithmetic subgroup, weight and level, the README itself says that it "belongs with ZerosOfLFunctions Layer 3" (line 324), and `additions.json` records it with this roadmap as its supplier. ZerosOfLFunctions is on main under `TauCetiRoadmap/ZerosOfLFunctions/`, its Layer 3 ends with `### 3.5 Completed growth on fixed vertical strips`, and no line of its README reserves or cites a `§3.6`. A reader who looks for the growth of completed L-functions of cusp forms will look there, beside §3.1 (the same estimate for the Dedekind and Hecke families), and a later revision of that roadmap would state it a second time.

The statement, its route and its three Checks are correct as they stand (the pinned inputs were opened: `CuspForm.frickeCompletedL_eq_cpow_mul_Λ`, `IsStrongFEPair.orderLE_Λ`, `TauCeti.orderLE_cpow_mul`, `TauCeti.OrderLE.mul`, `TauCeti.OrderLE.comp_mul_add`, Mathlib `CuspForm.isStrongFEPair`, `CuspFormClass.exp_decay_atImInfty`; no pinned declaration states the order of `frickeCompletedL`). The repair I would offer: move the first paragraph of 2.3, its route and its Checks to a unit `additions/finite-order-cusp-form-completion.md` headed `### 3.6 Finite order of Fricke-completed L-functions of cusp forms` for ZerosOfLFunctions Layer 3, and keep here only the consequence for a completion of `E` (the last sentence of the first paragraph), citing ZerosOfLFunctions §3.6. If it stays here, nothing else needs to change.

## C02 — The equivalence of 2.2 and the existence and uniqueness of the function `L` in 2.1 are also stated by RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2, which is earlier in the merge order

The README says so itself (lines 1037–1047) and keeps both. I read that roadmap's design on the board: its §2.2 proves that the entire extension of `E.LSeries` exists and is unique, and its §5.2 proves, for an entire `Λ` with level `N ≥ 1`, sign `w = ±1`, the relation on `Re s > 3/2` and the functional equation, that `L = Λ·N^(−s/2)(2π)^s/Γ` is that extension, that the relation holds on `Re s > 0`, and that `L` is zero-free on `Re s > 1` exactly when every zero of `Λ` has real part `1`; its first two Checks are the first Check of 2.2 and the first Check of 2.1 here. What is new here is the pair of predicates (a completion with its level and sign, and the hypothesis quantified over completions), the uniqueness of level and sign, reality, and the order-theoretic reading.

So two roadmaps would prove the same equivalence. The smallest change: in the route of the first bullet of 2.2 and in the uniqueness and existence bullets of 2.1, cite RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2 for the part they state, once that roadmap has a README the tools resolve; until then the present text is self-contained and correct, and the Scope paragraph records the overlap truthfully.

## N01 — Four citations of other roadmaps are written as shorthands
"§3.3 there" and "Layer R29.4 there", "Layer R29.6 there" (lines 1011–1016), "§13.13 there" (line 1032), and the bare "§4.17" three times in 6.2 (lines 905, 917, 920). This roadmap has a section 3.3 of its own, so "§3.3 there" can be read as it. Write the roadmap's name each time.

## N02 — 1.1 cites EllipticCurves "Layers 3 and 4" whole
Layer 4 of that roadmap has numbered sections; the reduction types that 1.1 uses are its §4.1. Layer 3 has no numbered section and is cited correctly.

## N03 — The Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4, which the Dependencies paragraph of Layer 5 does not mention
The paragraph marks the Check-only use of ZerosOfLFunctions §2.4 in 5.4; the same sentence is missing for §3.4 in 5.5 (the supplier list has it, line 1142).

## N04 — "in an open pull request" (line 994) is process wording
"No other roadmap states these" says the same.

## N05 — In 6.1, `P_(m,p)` is identified with `TauCeti.symPowerEulerFactor m (e^(iθ_p)) (e^(−iθ_p))`, which lacks the variable
The library's function takes the variable as its fourth argument: `P_(m,p)(X) = symPowerEulerFactor m e^(iθ_p) e^(−iθ_p) X`.

## Declarations of `Suggested.lean`

No section `variable` is in force; every binder is in the declaration's own signature. The elaborated types were compared with the README statements.

| declaration | README | context and binders | values computed | result |
|---|---|---|---|---|
| `frobeniusPowerSum` | 1.1 | `R` DVR, `F` its fraction field, `W` over `F`, `j : ℕ`; real body | 11a1 at 2: `P = 1 + 2X + 2X²`, coefficients of `−XP′/P`: `0, −2, 0, 4, −8` | agrees, `j = 0` gives `0` |
| `ellipticVonMangoldt` | 1.2 | number field `K`, `W`, `n`; nested `finsum` over `(v, j)` with `0 < j`, `N v ^ j = n` | `n = 0, 1`: empty, `0`; 11a1: `Λ(2) = −2 log 2`, `Λ(4) = 0`, `Λ(16) = −8 log 2`; over `ℚ(√17)`: `Λ(2) = −4 log 2` | agrees |
| `IsEllipticCompletion` | 2.1 | `E L Λ N w`; seven fields | `N = 0`: excluded by `level_pos`; relation on `Re s > 0` only; `Λ(0) = wΛ(2) ≠ 0` consistent | agrees |
| `EllipticRiemannHypothesis` | 2.2 | all `L Λ N w` | zero function excluded through `level_pos`; trivial zeros of `L` not read | agrees |
| `tent`, `tentKernel` | 3.1 | real bodies | `τ_h(0) = h`, `K_h(0) = h²`, `K_(log 2)(1/2) = 16 sinh²(0.1733) = 0.4853` | agrees |
| `tentSum`, `rampSum` | 3.1 | `n = 0` term set to `0` | indicator of `2`, `h = log 2`: `T(0) = 0`; `h = 1`: `T(0) = 1 − log 2`; `R(x) = 0` for `x ≤ 0` | agrees |
| `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum` | 3.4 | `a 1 = 0`, `0 < h ≤ log 2`, `0 ≤ σ₁ ≤ σa`, all explicit | `a = ∓Λ/√n`: hypothesis fails at `σ₁ < 1/2`, as the pole or zero of `ζ(z + 1/2)^(±1)` at `1/2` requires; `σ₁ = σa`: trivial | true as typed |
| `ellipticRiemannHypothesis_of_integrableOn_tentSum` | 4.2 | `[E.IsElliptic]`, `ε > 0` | 3.4 at `σa = 1/2`, `σ₁ = 0`, `F = L(1 + ·)` | agrees |
| `meromorphicOrderAt_eq_zero_of_integrableOn_tentSum_numberField` | 4.3 | `K`, `W`, `[W.IsElliptic]`, `F` meromorphic on `Re s > 1` | same instance, `F(1 + ·)` | agrees |
| `IsEulerSum` | 5.1 | record `d`, `c` | `ζ`: `c = Λ`, `Λ(1) = 0` | agrees |
| `hasSum_tentSum_of_isEulerSum` | 5.2 | `hD hM hO hc`, `0 < h ≤ x` | `ζ`: pole at `1` gives `+K_h(1/2)e^(x/2)`; terms `≤ 4/|u|²` for `Re u ≤ 0`, `x ≥ h`; `x = h` by continuity | true as typed |
| `generalizedRiemannHypothesis_of_integrableOn_tentSum` | 5.3 (v) ⇒ (i) | no pole or order hypothesis | shift `−1/2 + it`: allowed by the pinned lemma | agrees |
| `tfae_generalizedRiemannHypothesis_tentSum` | 5.3 | `hpol : d.polarOrder = 0`, `hO` | `ζ` excluded by `hpol`; all `ord_w ≥ 0`, `Re w ≤ 1/2` | agrees |
| `tfae_ellipticRiemannHypothesis_tentSum` | 5.5 | `E` only | order of items as in the README | agrees |
| `exists_norm_tentSum_add_le_of_ellipticRiemannHypothesis` | 5.5 | constant before `h` | bound `8 Σ m_u/u² + π²/6`, independent of `h` | agrees |
| `exists_norm_neg_rampSum_sub_le_of_ellipticRiemannHypothesis` | 5.7 | `x ≥ 0` | 11a1: linear coefficient `1.837877 − 1.198948 + 0.577216 = 1.216145`; `|B| ≤ 4 Σ m_u/u² + π²/6` | agrees |

Headline theorems of the README: the zero criterion (3.4), the elliptic Riemann hypothesis from tent sums (4.2) and its number-field form (4.3), the explicit formula (5.2), the equivalence for records (5.3), the elliptic equivalence with its centre term (5.5), the weighted count (5.7), the critical line for symmetric powers (6.3). All but 6.3 are stated; 6.3 is named in the module docstring as not statable, with the missing carrier, and the pins indeed have only `TauCeti.symPowerEulerFactor`. No declaration is padding: each definition is used by a stated headline, and none of the theorems follows from the pins by one lemma.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 power sums, Newton | 11a1 at 2 | `a = (−2, 0, 4, −8)`, `c = (1, −2, 2, 0, −4)`; `2c₂ = 4 = a₁c₁ + a₂c₀` | holds | none |
| 1.1 point counts | `𝔽_2 … 𝔽_16` | `3+2`, `5−0`, `9−4`, `17+8` = `5, 5, 5, 25` | holds | none |
| 1.1 over `ℚ(√5)` | prime of norm 4 | `P = 1 + 4X²`, `a₂ = −8`, `b₂ = −2 = b₄` over `ℚ` | holds | none |
| 1.2 bound | `ℚ(√17)`, `n = 2` | `4 log 2 ≤ 4√2 log 2`; without the degree `2√2 log 2 < 4 log 2` | holds, degree needed | none |
| 1.2 base change | `ℚ(√5)`, `n = 2, 16` | `0 = −2 log 2 + 2 log 2`; `−16 log 2 = −8 log 2 − 8 log 2` | holds | none |
| 1.3 angles | 11a1 at 2 | `θ = 3π/4`, `2cos(jθ) = −√2, 0, √2, −2` | holds | none |
| 2.1 uniqueness | `N′ = 44`, `N = 11` | `4^(s−1)`: `1` at `1`, `4` at `2` | holds | none |
| 2.1 level | `N = 0` | `Λ = 0`, infinite order everywhere | excluded | none |
| 3.1 second difference | `x = 0` | `h − 0 + 0 = h` | holds | none |
| 3.2 one-sided transform | indicator of `1`, `z = 0` | `h²/2` against `K_h(0) = h²`; bilateral `h²` | hypothesis `a(1) = 0` needed | none |
| 3.4 | `a = −Λ/√n`, `F = 1/ζ(z + 1/2)` | `T ≤ 0`, `T ~ −K_h(1/2)e^(d/2)`; zero at `1/2` | two-sided bound needed | none |
| 4.1 squares | any `d` | `≤ 2h·θ(e^((d+h)/2))·e^(−(d−h)/2) ≤ 2h(log 4)e^h` | holds | none |
| 4.2 Check | `y² = x³ − x` | `#E(𝔽_5) = 8`, `a_5 = −2`, weight `−(2/5)log 5` | holds | none |
| 5.2 sign | `ζ` | residue `−1` at `w = 1`: `+K_h(1/2)e^(x/2)`, as the prime number theorem gives | holds | none |
| 5.3 centre | shift `−1/2` | order of `continuedL` at `1/2` is `r₀ + 1` | holds | none |
| 5.4 record | 11a1 | `N^(s/2)Γ_ℂ(s+1/2)L(E,s+1/2) = 2N^(−1/4)Λ(s+1/2)`; root number `w`; conductor `11·4·5 = 220` | holds | none |
| 5.5 pair of zeros | `1 ± iu` | `2(2 sin(hu/2)/u)² cos ux = (4/u²)(1 − cos uh) cos ux`, `≤ 8/u²` | holds | none |
| 5.6 inversion | one zero `u` | `(1/(z−u) + 1/u)/z² = 1/(uz(z−u))`, transform of `(e^(ux) − 1)/u²` | holds | none |
| 5.6 `A₀` | functional equation | `A₀ = −conj A₀`; real on the axis gives `A₀ = 0` | holds | none |
| 5.7 linear term | `d_E` | `−κ = −(1/2)log N + log 2π + γ`; consistent with `Σ_(p ≤ X) a_p log p/p ≈ (1/2 − r) log X` | holds | none |
| 6.1 | 11a1, `m = 2`, `p = 2`; `y² = x³ − x`, `m = 4`, `p = 3` | `1 + 2cos(3π/2) = 1`; `1 − 1 + 1 − 1 + 1 = 1 = e₄` | holds | none |
| 6.1 bound | `y² = x³ − x`, `m = 4`, `p = 2` | `W_2 ≠ 0`, root of modulus `1`, no owner | unowned | R01 |
| 6.2 normalisation | `m = 1`, 11a1 | `Q_1 = 11^(1/4) · 2·11^(−1/4)Λ`, `11^(1/4) = 1.821` | holds | none |
| 6.3 poles | `e_m = 1` | `Q_m(1) ≠ 0`, `Q_m(0) = ε_m Q_m(1)`; `ε_m² = 1` | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layers 3 and 4 | yes | yes | Hasse bound and zeta function; reduction predicates (N02) |
| 1.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product and nonvanishing over every number field |
| 1.2 | EllipticCurveModularity Layer R29.6 | yes | yes | coefficient summability; quadratic base change, with the same examples |
| 1.3 | EllipticCurveModularity Layer R29.4 | yes | yes | equality of local polynomials over the completion and over `ℤ_[p]` |
| 2.1 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | |
| 2.1 | EllipticCurveModularity Layers R29.3, R29.4, R29.6 | yes | yes | newform, level is the conductor, entire `Λ` with `Λ(s) = w_E Λ(2 − s)`, sign `+1` for 11a1 |
| 2.2 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | reflection and translation clauses; the value clause is recalled there |
| 4.2 | EllipticCurvePeriodsAndModularParametrizations §3.2; EllipticCurveModularity Layer R29.6 | yes | yes | |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §§3.2 and 3.3 | yes | yes | `IsContinuation` on convex domains |
| 5.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | uncompleted form under the shift hypothesis |
| 5.4 | RiemannHypothesisStatementsAndConsequences §9.2; LFunctions Layer 0 | yes | yes | translation with the factor `N^(−w/4)` |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | `N(‖s + 1/2‖ + 3)(‖s + 3/2‖ + 3)` at `k = 2` |
| 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes | |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | orders `0` and `1` for 11a1 and 37a1 (N03) |
| 6.1 | ModularityAndLanglandsExtensions §4.17 | yes | in part | defines the factors; states no bound on the roots (R01) |
| 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | `n = 1` and `n = 2` Checks as quoted |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | states `RiemannHypothesis` as a theorem |

The roadmaps named only in the Scope section were opened as well, and each section exists with the content described: ZerosOfLFunctions §§0.1, 3.1, 5.5, 8.4; AnalyticNumberTheoryPartI §1.8; ArithmeticDirichletSeriesPartII §0.1; RiemannHypothesisStatementsAndConsequences §§8.4a, 9.5; PositivityOfDirichletSeriesWithKernels Layer 6; ModularityAndLanglandsExtensions §4.13; ModularityAndLanglandsExtensionsPartII §§13.13, 14.6; SatoTateGroups §§10.6, 10.7; EllipticCurves §7.2; RankAndOrderOfVanishingForRationalEllipticCurves §§2.1, 2.2, 5.2 (in its design on the board).

## The mechanical checks

The dependency check printed `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The section check printed `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. I ran no Lean build; the elaborated types the worker supplied were compared with the README, one by one, and nothing changed.

## Verified sound

- 18 declarations of `Suggested.lean` read and compared with their elaborated types; 9 theorems, 9 definitions; no `sorry` in a definition, no `set_option`, no `lemma`, one module docstring that names the headline not stated.
- 23 numbered sections read in full, each with a needs line; 60 Check bullets read and evaluated, every numerical one recomputed; none false, none vacuous: each excludes a named wrong variant (the Dirichlet coefficient in place of the power sum, the residue characteristic in place of the norm, a relation on all of `ℂ`, level `0`, a one-sided bound, the opposite sign in the explicit formula, the order of the completed function in place of that of the continued one).
- 69 library declarations named in the README opened at the pins, in the files the supplier list gives; all exist. No pinned declaration states a target of this roadmap (searched by object: tent, triangle weight, Euler sum, power sums of the local polynomial, the order of `frickeCompletedL`).
- 18 supplier citations in needs lines and 16 further sections named in the Scope section opened; all exist and state what is used, except the part reported in R01.
- 31 source citations: every locator of OAI26RHE (pp. 1–7, 15, 121, 923, 968, 970, 972–978, 981), Mes86 (Section I.2, pp. 212–215; Section II, p. 215), Bob13 (Section 2.1, (1), Lemma 2.1, (2), (3)) and Suz22 (Section 2.1 (S5′); Theorem 4.1, (4.2)–(4.6)) found at the place given; the conditions (i)–(iii) of Mes86 hold for a shifted tent; the sign of the linear term of 5.6 agrees with Suz22 (4.2).
- Ownership: no roadmap on main, no open pull request and no board package states tent sums, the zero criterion, Euler sums of records, the Frobenius power sums or the elliptic von Mangoldt coefficients; the overlap with one earlier roadmap is C02.

## Not verifiable

- The files `RankCircuits/Analytic/HW/Radial.lean` and the guide of OAI26lib: only `RankCircuits/Arithmetic.lean` is in the cache, so the two declarations cited from `Radial.lean` (2.1, 2.2) were not opened.
- The venues of Bob13 and Suz22: the arXiv texts read carry no journal reference; the venues are as the README gives them.
- That the file elaborates: no build was run in this pass.

## Source issues

- none

Source independence: 14 passages compared with 5 sources, none shared (longest common run five words, in the description of the unitary normalisation in 6.1); largest share OAI26RHE, 21 of 31 citations; contents compared with OAI26RHE through its section headings (1.1, 1.2, 11.1–11.5, 12.1–12.3): independent, Layers 3 and 5 have no counterpart section and the order of criterion and explicit formula is reversed.

Research link: Layer 5 is the explicit formula of Weil in Mestre's form (Mestre 1986) and Suzuki's second-primitive formula (Suzuki 2022) for a triangular test function, as Bober (2013) uses to bound analytic ranks under the Riemann hypothesis for `L(E, s)`; Layers 3, 4 and 6 state the criterion of OpenAI (2026). README sources and the texts read.

Scope: POSSIBLY OUT OF SCOPE — field: analytic number theory. Published-mathematics test fails for the headlines 3.4, 4.2 and 6.3 and the notion of tent hypothesis: carried only by OAI26RHE, a preprint in a code repository, not refereed; the one Lean file of OAI26lib read holds no tent sum, so decision 1 is not shown to cover them. Layer 5 rests on Mestre, Compositio Math. 58 (1986), verified on the Numdam scan; Bober and Suzuki venues not verified. No source author matches the pull request's author.

## For the human reviewers

- Scope: the tent criterion (3.4, 4.2) and the symmetric-power statement (6.3) have OAI26RHE as their only source; `RankCircuits/Arithmetic.lean` of its Lean library defines completions and the elliptic hypothesis but no tent sum. Whether decision 1 covers them is yours.
- Licence: `IsEllipticCompletion` and `EllipticRiemannHypothesis` in `Suggested.lean` agree in binder names and in the two displayed relations with `HW.IsCompletion` and `HW.EllipticRH` of openai/math, `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean` (the manifest records Apache-2.0).
- Scope: the second bullet of 6.3 uses `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2, a roadmap on main whose source is a formal proof, not a refereed article.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "302deb13cfd1bf40e1568cf058270469a51d4ded", "job": "RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
