# Review of ZerosOfEllipticLFunctions (pull request #7622 at 8cae905)
**Verdict:** needs changes

**Summary.** Possibly out of scope: headline 6.3 (symmetric powers) rests only on an unrefereed preprint whose Lean library omits it; a maintainer has ruled the pull request in scope. Changes are needed for one finding: the bridge between the zeros of the completed function and the nonvanishing of `L(E, s)` on `Re s > 1` (2.1, 2.2) is also stated by RankAndOrderOfVanishing §§2.2 and 5.2, and neither roadmap cites the other. The mathematics checked (every statement, the 15 sampled targets against their sources, every supplier section and library declaration) is sound. There are two small corrections and one format note, none blocking; the scope question is the only one left to a human.

## R01 (P2) — The equivalence "every zero of `Λ` has real part `1` ⇔ `L(s) ≠ 0` on `Re s > 1`" has two owners: 2.1–2.2 here and RankAndOrderOfVanishing §§2.2 and 5.2

An implementer of either roadmap would prove the same three facts a second time under other names, and a consumer cannot tell which statement to cite. In 2.1 (lines 229–247) this README proves that `Λ` and `L` have the same orders on `Re s > 0`, that `L(s) = Λ(s) N^(−s/2) (2π)^s / Γ(s)` is entire and extends `E.LSeries`, and the trivial zeros; in 2.2 (lines 279–283) that the hypothesis holds "exactly when `L(s) ≠ 0` for every `s` with `Re s > 1`". RankAndOrderOfVanishing (open, new roadmap) at its head states the same: §2.2 (README lines 304–322) defines the L-functions of `E` as the entire extensions of `E.LSeries`, with uniqueness and existence from EllipticCurveModularity Layer R29.6; §5.2 (lines 680–706) takes an entire `Λ` with level `N ≥ 1`, sign `w = ±1` and `Λ(2 − s) = wΛ(s)`, proves that `Λ·N^(−s/2)(2π)^s/Γ` is the L-function, that the `Γ` relation holds on `Re s > 0`, and that `ZF(E)` (its `ZeroFree`: every L-function nonzero on `Re s > 1`) holds exactly when every zero of `Λ` has real part `1`, with the same two Checks (`Γ(0) = 0`, the trivial zeros of `L`). This README's Scope section says so itself (lines 1106–1109: §5.2 "proves … the equivalence that 2.2 proves"), yet lists the object as owned here with "No other roadmap states these" (line 1047) and "not used above" (line 1099). The difference it names (level and sign as arguments, zeros as meromorphic orders) is packaging: for an entire `Λ` that is not identically zero the two readings agree.

Smallest change: keep here what is this roadmap's own (the definition of a completion with its level and sign, uniqueness of level and sign, reality, the elliptic Riemann hypothesis as a predicate and its bridges to `TauCeti.ZeroFreeRightOf` and to the record of 5.4), and take the shared part by citation: in 2.1 cite RankAndOrderOfVanishing §2.2 for "the `L` of a completion is the L-function of `E`" and §5.2 for the relation on `Re s > 0`; in 2.2 state the first bullet as "the hypothesis holds exactly when `ZF(E)` of RankAndOrderOfVanishing §5.1 holds (§5.2 there)". Add `RankAndOrderOfVanishing §§2.2, 5.1 and 5.2` to the `*Needs:*` lines of 2.1 and 2.2 and to the layer's Dependencies, add a `### From TauCetiRoadmap.RankAndOrderOfVanishing` entry, and correct the two Scope sentences quoted above. RankAndOrderOfVanishing is the earlier of the two in the merge order and does not cite this roadmap, so the citation runs this way; the description's Dependencies paragraph and merge-order paragraph then name that pull request's roadmap as one that merges first.

## C01 — Section 2.3 says it belongs to ZerosOfLFunctions, which is on main, but states the result here

After its route (lines 328–329) 2.3 says "This section belongs with ZerosOfLFunctions Layer 3, beside ZerosOfLFunctions §3.1", and the Scope section repeats it (line 1042). The statement is general (every cusp form on an arithmetic subgroup, every positive level) and uses nothing elliptic, so a reader looking for finite order of completed L-functions will look in ZerosOfLFunctions and not find it. ZerosOfLFunctions is a roadmap on main, where such a statement is added in the same pull request: as a new section at the end of its Layer 3 with the next free id, in that roadmap's style, cited from 2.1/5.4 here as `ZerosOfLFunctions §<id>`; the consequence for a completion of `E` (the last sentence of the statement) stays here. If the section is meant to stay, the sentence saying it belongs elsewhere would go instead.

## C02 — The description's second paragraph ends on a colon with nothing after it

"It proves that tent sums control the zeros of the completed L-function `Λ(E, s)` in both directions:" is followed directly by the paragraph on the folder's files. Either end the sentence with a full stop, or give the two directions: "bounded tent sums for one width `h ∈ (0, log 2]` put every zero on `Re s = 1` (4.2), and conversely the Riemann hypothesis for `L(E, s)` bounds the tent sums for every width (5.5)."

## N01 — Citations of EllipticCurveModularity Layer R29.6 name the whole layer

Layer R29.6 has titled subsections without ids; 1.2 uses *Elliptic coefficient summability* and *Quadratic base change factorization*, 2.1 and 4.2 use *Continuation and the functional equation*. Naming the subsection after the layer (as RankAndOrderOfVanishing §5.2 does) would let the three uses be scheduled apart.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 power sums | 11a1 at 2, `P = 1+2X+2X²`; Newton identity; `ℚ(√5)`, `q = 4` | roots `−1±i`: `a = (−2,0,4,−8)`; `c = (1,−2,2,0,−4)`; counts `5,5,5,25`; `q=4`: `a_2 = −8`, `b_2 = −2` | agrees | none |
| 1.2 von Mangoldt coefficients | bound at `n = p^k`; `ℚ(√17)` at 2; `ℚ(√5)` at 2, 16; `n = 1` | `Σ f·2 log p·√n ≤ 2[K:ℚ]Λ(n)√n`; `−4 log 2 ≤ 4√2 log 2`; `0`, `−16 log 2`; empty sum | agrees | none |
| 1.3 `ℚ_p` factors | 11a1: `cos θ_2 = −1/√2`; 37a1 at 37 | `θ_2 = 3π/4`: `2cos(jθ) = −√2, 0, √2, −2` = `b_j` of 1.1; `a_37 = −1` | agrees | none |
| 2.1 completions | two completions `(N,w)`, `(N′,w′)`; `N = 0`; relation at `s = 0` | `w′(N′/N)^(s/2) = w(N′/N)^(1−s/2)` ⇒ `N′=N`; `0^(s/2) = 0` admits `Λ = 0`; `Γ(0) = 0` vs `Λ(0) = wΛ(2) ≠ 0` | agrees | R01 (ownership) |
| 2.2 statement on zeros | zero at `1.1+it`; trivial zeros of `L` | reflects to `0.9−it`; `1/Γ(−n) = 0`, `Λ(−n) = wΛ(2+n) ≠ 0` | agrees | R01 (ownership) |
| 2.3 finite order | `k ≤ 0`; real `σ → ∞` for 11a1; `Γ` as Mellin of `e^(−t)` | form is `0`; `Λ(σ) ~ exp(σ log σ)`; poles at `−n` when one kernel does not decay | agrees | C01 |
| 3.1 tents | `x = 0` in second difference; `h = log 2`, `a = 1_{n=2}`; `h = 1` | `h − 0 + 0 = h`; `T(0) = τ(−log 2) = 0`; `T(0) = 1 − log 2 > 0`; zeros of `K_h` at `2πik/h` | agrees | none |
| 3.2 Laplace transform | `a = 1_{n=1}` at `z = 0`; ramp term | one-sided `h²/2` vs `K_h(0) = h²`; `∫(x−log n)₊e^(−zx) = n^(−z)/z²` | agrees | none |
| 3.4 zero criterion | `a = ∓Λ(n)/√n`; `a = 0`; `σ₁ = σ_a` | `F = ζ^(±1)(z+1/2)`, zero/pole at `1/2`, `T ~ ∓K_h(1/2)e^(d/2)` fails two-sided; constant `F`; trivial | agrees | none |
| 4.1 tent hypothesis | squares term; 11a1 at `d = log 2` | `≤ 2h·θ(e^((d+h)/2))e^(−(d−h)/2) ≤ 2h(log 4)e^h`; weight `−log 2`, contribution `−(log 2)²` | agrees | none |
| 4.2 Riemann hypothesis from tents | `σ_a = 1/2`: `|a(n)| ≤ 2Λ(n)n^(−1/2)`; `y² = x³ − x` | summable for `σ > 1/2`; `#E(𝔽_5) = 8`, `a_5 = −2`, first weight `−(2/5)log 5` | agrees | none |
| 4.3 number fields | `K = ℚ`; 11a1 over `ℚ(√5)` at `n = 2, 16` | zero-free half of 4.2; `−2+2 = 0`, `−8−8 = −16` (in `log 2`) | agrees | none |
| 5.1 Euler sums | `ζ`: `c = Λ`; record with `exp(conj s)` on `Re s ≤ 1` | `Λ(1) = 0`; Dirichlet agreement holds, `continuedL = 0 ≠ ζ(2)` | agrees | none |
| 5.2 explicit formula | `ζ`: pole at 1; `h = log 2`; term bound | `g_u(x) = K_h(u)e^(ux)` for `x ≥ h`; main term `+K_h(1/2)e^(x/2)`; `16 sinh²(0.17329) = 0.4853`, `h² = 0.4805`; `≤ 4/|u|²` for `Re u ≤ 0` | agrees | none |
| 5.3 equivalence for records | `ζ` (pole); shift `−1/2`; FE dropped | (ii) fails by `K_h(1/2)e^(x/2)`; centre order `r₀+1`; `ord_w ≥ 0` since `Re(−μ−2k) ≤ 1/2` | agrees | none |
| 5.4 elliptic record | completed function; root number; 11a1 conductor | `N^(s/2)Γ_ℂ(s+1/2)L = 2N^(−1/4)Λ(s+1/2)`; `ε = w`; `11·4·5 = 220` vs `11·3.5·4.5 = 173.25` | agrees | none |
| 5.5 elliptic equivalence | pair `1 ± iu`; trivial zeros | `2K_h(iu)cos(ux) = (4/u²)(1−cos uh)cos(ux)`, `≤ 8/u²`; `K_h(−n)e^(−nx) ≤ 1/n²` | agrees | none |
| 5.6 ramp sum | partial fractions; pair `1/2 ± it`; `x = 0` | `(1/(z−u)+1/u)/z² = 1/(uz(z−u))` ↔ `(e^(ux)−1)/u²`; `2m(1−cos tx)/t²`; `0 = 0` | agrees | none |
| 5.7 weighted count | `−κ` for `d_E`; 11a1 | `−½log N + log 2π − ψ(1) = log(2π/√N) + γ`; `1.837877 − 1.198948 + 0.577216 = 1.216145` | agrees | none |
| 6.1 symmetric-power local data | 11a1, `m = 2`, `p = 2`; `y² = x³−x`, `m = 4`, `p = 3` | `1 + 2cos(3π/2) = 1 = a_1²/2 − 1`; `1−1+1−1+1 = 1 = e_4` | agrees | none |
| 6.2 completed quotient | `m = 1`; gamma shifts; `ε_m` | `Q_1 = 2Λ(E,u+1/2)`, `11^(1/4) = 1.821`; `u+(m−2k)/2 = s−k`; `ε_m² = 1` | agrees | none |
| 6.3 symmetric powers | `e_m = 1`: poles of `Λ_0` | `Q_m(0), Q_m(1) ≠ 0` ⇒ simple poles at `m/2`, `m/2+1`; zeros on `Re u = 1/2` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 6.1 | EllipticCurves Layer 3, §§1.12, 4.1, 4.3 | yes | yes | Hasse bound, Frobenius quadratic, `j`-integrality, Néron–Ogg–Shafarevich (ii) |
| 1.2, 2.1, 4.2, 4.3 | EllipticCurvePeriodsAndModularParametrizations §§3.2, 3.3 | yes | yes | Euler product, nonvanishing on `Re s > 3/2`; `IsContinuation` |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | ranks 0 and 1 of 11a1, 37a1 |
| 1.2, 1.3, 2.1, 4.2, 5.5 | EllipticCurveModularity Layers R29.3, R29.4, R29.6 | yes | yes | newform, level = conductor, `ℚ_p` transport, summability, completion, base change (N01) |
| 2.2, 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | translation clause present |
| 5.3, 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | half-plane form |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `RiemannHypothesis` stated as a theorem |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | `N(‖s+(k−1)/2‖+3)(‖s+(k+1)/2‖+3)` |
| 5.4 | LFunctions Layer 0 | yes | yes | normalisation translation, weight 1 gives `N^(−1/4)` |
| 6.1, 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | all-prime factors; `n = 1` and `n = 2` Checks |
| 6.1 | ArithmeticGaloisRepresentations §§2.4, 6.1, 6.3 | yes | yes | `N = 0` ⇔ finite inertia image; Frobenius; `Sp(2)` |
| 6.1 | PadicHodgeTheory §9.3 | yes | yes | twist of a Tate curve when `v(j) < 0` |

- Source locators checked against the text: 24 of OAI26RHE (pp. 1–4, 6–7, 15, 121, 923, 970, 972–978), 5 of Bob13, 3 of Suz22, 3 of Mes86, 7 names of OAI26lib in its two files; all hold.
- Library declarations opened at the pins: 22 of Mathlib and 41 of Tau Ceti, all present; definitions read in full for `localPolynomial`, `LFunction`, `AnalyticLFunctionData` and its three predicates, `continuedL`, `GeneralizedRiemannHypothesis`, `…_of_shifts`, `OrderLE`, `ZeroFreeRightOf`, `HasLaplace`, `NormalizationTranslation`, `frickeCompletedL`.
- Cross-roadmap citations resolved: 44 section or layer citations in 16 roadmaps (15 on main, RankAndOrderOfVanishing at its open head); all exist.
- Dependency check: `depcheck: 65 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/ZerosOfEllipticLFunctions/Suggested.lean`: nine `sorry` warnings, nothing else. The 18 elaborated signatures were compared with the README statements; no binder lost, generality equal. No theorem closes by one tactic (decided by reading: each needs 3.4 or the Hadamard expansion); no padding.
- Headlines: 3.4, 4.2, 4.3, 5.2, 5.3, 5.5 (two), 5.7 stated; 6.3 named as not statable, and no roadmap on main declares a completed symmetric-power L-function.
- Downstream use: elliptic equivalence (5.5), 4 clauses: `E` → Mathlib `WeierstrassCurve`; Riemann hypothesis → 2.1, 2.2; tent sums → 1.2, 3.1; existence of a completion → EllipticCurveModularity Layer R29.6. Downstream use: zero criterion (3.4), 5 clauses: all → 3.1–3.3 and Mathlib. Downstream use: symmetric powers (6.3), 5 clauses: `Λ(Sym^m E, s)` → ModularityAndLanglandsExtensions §4.17; `(CFE_m)`, `d_m` → 6.2; tent hypothesis → 6.3; conclusion → 5.3; `RiemannHypothesis` → GeneralizedRiemannHypothesisFromWindowBounds §5.2.
- Filed text: none found.

Overlap check: read RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, SelbergClassZeros, WeilPositivityAndLiCriterion; shared: the completion-to-L bridge of 2.1–2.2 with RankAndOrderOfVanishing §§2.2, 5.2 (owner: RankAndOrderOfVanishing, R01); nothing else shared.

Source independence: 8 passages compared with 4 sources, none shared; largest share OAI26RHE, 28 of 39 locators; contents compared with OAI26RHE (chapters 1–12): independent (Layers 3–4 precede Layer 5, the source's §11.3 precedes §11.5; Layers 1–2 have no chapter).

Research link: Layer 5 is the explicit formula of Mestre (1986) and the second-primitive formula of Suzuki (2025) for tent weights; 5.5 and 5.7 feed the conditional analytic-rank bounds of Mestre and Bober (2013); 6.3 is the hypothesis of effective Sato–Tate estimates. Rests on the README and on Mes86, Bob13, Suz22 as read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics fails for headline 6.3 and the tent criterion in symmetric-power form: only OAI26RHE (OpenAI preprint, unrefereed) states them, and its formal library's guide says symmetric powers are not formalised, so decision 1 covers the elliptic statements only. Field: number theory. Verified venues: Mes86, Compositio Math. 58 (1986); Bob13, Open Book Series 1 (2013); Suz22, Int. J. Number Theory 21 (2025). No cited author is the pull request's author. A maintainer has decided the pull request is in scope.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: 6.3 (symmetric powers) has no refereed source; OAI26RHE Theorems 1.3 and 11.17 state it, and openai/math's `lean/docs/386.md` says that extension is not formalised. Here it is conditional on `(CFE_m)` and a tent bound.
- Licence: `IsEllipticCompletion` and `EllipticRiemannHypothesis` model `HW.IsCompletion` and `HW.EllipticRH` of openai/math `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, with other names and signatures; that repository's licence was not read.
