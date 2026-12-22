# Review of ZerosOfEllipticLFunctions (pull request #7622 at 3cbc086)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 6.3 (symmetric powers) rests only on an unrefereed preprint whose Lean library omits it; a maintainer has ruled the pull request in scope. Accepted: no finding. The previous review's one finding is repaired (2.1 and 2.2 now take the completion-to-L bridge from RankAndOrderOfVanishing §§2.2, 5.1 and 5.2, which state what is used), and the mathematics of every statement, the 15 sampled targets against their sources, the supplier sections and the library declarations were checked again at this head. There is one small correction and one format note, neither blocking; the scope question is the only one left to a human.

## C01 — The description says later roadmaps are to treat the derivation of the tent bound; the README says no roadmap plans it

The summary block's paragraph on why Tau Ceti wants the roadmap opens "Later roadmaps of the series are to treat the manuscript's derivation of the tent bound, and consume the criterion stated here." The README's Scope section says "Not planned in any roadmap: the derivation of the tent hypothesis" (line 1130), its Summary says "that derivation is not part of the roadmap", and its Downstream consumers name no such roadmap; a search of main and of the open roadmap pull requests for tent sums finds this folder only. A reader of the description expects a consumer that the README denies.

The block would open with what the README's Downstream consumers give: the explicit formula and equivalence for records (5.2, 5.3), the centre term and weighted count (5.5, 5.7), and the symmetric-power statement (6.3), which the paragraph already lists after its first sentence. Dropping that first sentence is enough.

## N01 — Three supplier headings name nested roadmaps without their parent

`### From TauCetiRoadmap.RiemannHypothesisStatementsAndConsequences` and `### From TauCetiRoadmap.GeneralizedRiemannHypothesisFromWindowBounds` (and PositivityOfDirichletSeriesWithKernels in the Scope section) are sub-roadmaps of RiemannHypothesisForDirichletLFunctions; a reader who opens `TauCetiRoadmap/RiemannHypothesisStatementsAndConsequences` finds no folder. Naming the parent once would help.

## Earlier findings

- R01 of the previous review (two owners of "every zero of `Λ` has real part `1` ⇔ `L ≠ 0` on `Re s > 1`"): repaired. 2.1 now reads "RankAndOrderOfVanishing §5.2 proves that `L(s) = Λ(s) N^(−s/2) (2π)^s / Γ(s)` is the L-function of `E` and that the relation holds on `Re s > 0`" and cites §2.2 for uniqueness of `L`; 2.2 reads "exactly when the zero-free statement `ZF(E)` of RankAndOrderOfVanishing §5.1 holds", with §5.2 as the route. The `*Needs:*` lines of 2.1 and 2.2, the layer's Dependencies, a `### From TauCetiRoadmap.RankAndOrderOfVanishing` entry and the two Scope sentences were changed to match; the description names that roadmap as merging first. RankAndOrderOfVanishing does not cite this roadmap.
- C01 (2.3 said it belongs to ZerosOfLFunctions): repaired by the second option offered; the sentence is gone and the Scope section says instead that ZerosOfLFunctions §3.1 covers the Dedekind and Hecke records only, which is what that section states.
- C02 (description sentence ending on a colon): repaired; the paragraph now gives both directions with 4.2 and 5.5.
- N01 (whole-layer citations of EllipticCurveModularity Layer R29.6): repaired; each citation names its subsection, and the six subsection titles exist in that README.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 power sums | 11a1 at 2, `P = 1+2X+2X²`; series `−XP′/P` | `−X(2+4X)(1−2X+2X²…)`: `a_1 = −2`, `a_2 = 4−4 = 0`; `Σ αX/(1−αX)` gives `α^j+β^j` | agrees | none |
| 1.2 von Mangoldt coefficients | `n = 1`; `n = 0`; bound at `p^k` | no pair with `N𝔭^j = 1` or `0`; `|Λ_W(n)/n| ≤ 2[K:ℚ]Λ(n)n^(−1/2)`, summable for `σ > 1/2` | agrees | none |
| 1.3 `ℚ_p` factors | 11a1 at 2 | `cos θ = −1/√2`, `2cos(3jπ/4) = −√2, 0, √2, −2` = `b_j` of 1.1 | agrees | none |
| 2.1 completions | two completions; relation at `s = 0`; `N = 0` | `(N′/N)^(1−s/2) wΛ = w′(N′/N)^(s/2)Λ` on `0 < Re s < 2` ⇒ `N′ = N`; `Γ(0) = 0` vs `Λ(0) = wΛ(2) ≠ 0`; `0^(s/2) = 0` | agrees | none |
| 2.2 statement on zeros | zero at `1.1+it`; `ZF(E)` with unique `L` | reflects to `0.9−it`; RankAndOrderOfVanishing §5.2 hypotheses = clauses of a completion (`w = ±1` makes `Λ(s) = wΛ(2−s)` the same relation) | agrees | none |
| 2.3 finite order | `k ≤ 0`; real `σ → ∞`; `Γ` | form `0`; `Γ(σ) ~ exp(σ log σ)`, not `O(exp(σ^A))`, `A < 1`; `e^(−t)` → poles at `−n` | agrees | none |
| 3.1 tents | `x = 0`; `h = log 2`, `a = 1_{n=2}`; `h = 1` | `h − 0 + 0 = h`; `T(0) = τ(−log 2) = 0`; `T(0) = 1 − log 2 > 0` | agrees | none |
| 3.2 Laplace transform | `a = 1_{n=1}`, `z = 0`; ramp | one-sided `h²/2` vs `K_h(0) = h²`; `∫(x−log n)₊e^(−zx) = n^(−z)/z²` | agrees | none |
| 3.3 holomorphy | `a = Λ(n)/√n` | `T ~ K_h(1/2)e^(d/2)`: integrable against `e^(−εd)` iff `ε > 1/2` | agrees | none |
| 3.4 zero criterion | `a = ∓Λ(n)/√n`; `σ₁ = σ_a`; `a = 0` | zero/pole of `ζ^(∓1)(z+1/2)` at `1/2`, growth fails; vacuous-free (hypothesis `hFa`); constant `F`, order `0` | agrees | none |
| 4.1 tent hypothesis | squares; 11a1 at `d = log 2` | `≤ 2h(log 4)e^((d+h)/2)e^(−(d−h)/2) = 2h(log 4)e^h`; `−(log 2)²` | agrees | none |
| 4.2 Riemann hypothesis from tents | `σ_a = 1/2`, `σ₁ = 0`, `F = L(1+z)` | hypotheses of 3.4 met by 1.2; `L ≠ 0` on `Re s > 1`, then 2.2 | agrees | none |
| 4.3 number fields | `K = ℚ`; 11a1 over `ℚ(√5)` | zero-free half of 4.2; `−2+2 = 0`, `−8−8 = −16` (in `log 2`) | agrees | none |
| 5.2 explicit formula | `ζ`: pole at 1; `g_u` | term `−(−1)K_h(1/2)e^(x/2) > 0`; `∫₀^∞ τ_h(x−t)e^(ut)dt = K_h(u)e^(ux)` for `x ≥ h` | agrees | none |
| 5.3 equivalence for records | line zeros; trivial zeros; shift `−1/2` | `|K_h(it)| = 4sin²(ht/2)/t² ≤ 4/t²`; `Re(−μ−2k) ≤ 1/2`, `ord ≥ 0`; centre order `r₀+1` | agrees | none |
| 5.4 elliptic record | completed function; 11a1 conductor | `Γ_ℂ(s+1/2) = 2(2π)^(−s−1/2)Γ(s+1/2)` ⇒ `2N^(−1/4)Λ(s+1/2)`; `11·4·5 = 220` | agrees | none |
| 5.5 elliptic equivalence | pair `1 ± iu`; trivial zeros `u = −n` | `2(2sin(hu/2)/u)²cos ux = (4/u²)(1−cos uh)cos ux ≤ 8/u²`; `K_h(−n)e^(−nx) ≤ e^(−n(x−h))/n² ≤ 1/n²` | agrees | none |
| 5.6 ramp sum | partial fractions; pair; `x = 0` | `(1/(z−u)+1/u)/z² = 1/(uz(z−u))` = transform of `(e^(ux)−1)/u²`; `2m(1−cos tx)/t²`; `0 = 0` | agrees | none |
| 5.7 weighted count | `−κ` for `d_E`; 11a1 | `−½log N + log 2π − ψ(1) = log(2π/√N) + γ`; `1.837877 − 1.198948 + 0.577216 = 1.216145` | agrees | none |
| 6.1 symmetric-power local data | 11a1, `m = 2`, `p = 2`; ramified twist | `1 + 2cos(3π/2) = 1`; `η^m = 1` for even `m`: root `p^(−m/2) ≤ 1`, none for odd `m` | agrees | none |
| 6.2 completed quotient | `m = 1`; gamma shifts | `Q_1 = 2Λ(E,u+1/2)`; `u + (m−2k)/2 = s − k`; `11^(1/4) = 1.821` | agrees | none |
| 6.3 symmetric powers | `e_m = 1` | `Q_m(1) ≠ 0`, `Q_m(0) = ε_m Q_m(1) ≠ 0` ⇒ simple poles at `m/2`, `m/2+1` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | RankAndOrderOfVanishing §2.2 | yes (open head) | yes | entire extension of `E.LSeries` from `Re s > 3/2` is the L-function; two are equal |
| 2.1 | RankAndOrderOfVanishing §5.2 | yes (open head) | yes | for entire `Λ`, `N ≥ 1`, `w = ±1`: the quotient is the L-function, relation on `Re s > 0` |
| 2.2 | RankAndOrderOfVanishing §§5.1, 5.2 | yes (open head) | yes | `ZF(E)`; `ZF(E)` ⇔ every zero of `Λ` has real part `1` |
| 1.2, 2.1, 4.2, 4.3 | EllipticCurvePeriodsAndModularParametrizations §§3.2, 3.3 | yes | yes | Euler product, nonvanishing on `Re s > 3/2`; continuations |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | analytic ranks of 11a1, 37a1 |
| 1.2, 1.3, 2.1, 4.2, 4.3, 5.5 | EllipticCurveModularity Layers R29.3, R29.4, R29.6 | yes | yes | the six named subsections exist under those layers |
| 2.2, 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | zero-free half-planes, translation |
| 5.3, 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | Riemann hypothesis of a record |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `RiemannHypothesis` |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | newform analytic conductor |
| 5.4 | LFunctions Layer 0 | yes | yes | normalisation translation |
| 6.1, 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | completed `Λ(Sym^n E, s)` |
| 1.1, 6.1 | EllipticCurves Layer 3, §§1.12, 4.1, 4.3 | yes | yes | Hasse, Frobenius quadratic, reduction, Néron–Ogg–Shafarevich |
| 6.1 | ArithmeticGaloisRepresentations §§2.4, 6.1, 6.3 | yes | yes | Weil–Deligne adapter, Tate module, Tate curve |
| 6.1 | PadicHodgeTheory §9.3 | yes | yes | multiplicative reduction, twist of a Tate curve |

- Source locators checked against the text: 26 of OAI26RHE (pp. 1–4, 6–7, 972–978), 3 of Mes86 (pp. 212–216), 4 of Bob13 (Section 2.1, (1), Lemma 2.1 with (2), (3)), 3 of Suz22 (Section 2.1 (S5′), Theorem 4.1, (4.2)–(4.6)), 7 names of OAI26lib in its two files; all hold. The rectangle form of 5.3 was recomputed: `K_E[(0,h),(x,x+h)] = −T_(E,h)(x)` when `h ≤ log 2`.
- Library declarations opened at the pins: 19 of Mathlib and 40 of Tau Ceti by name; definitions read for `OrderLE`, `HasLaplace`, `ZeroFreeRightOf`, `continuedL`, `GeneralizedRiemannHypothesis`, `IsStrongFEPair.orderLE_Λ`, `polarOrder`.
- Cross-roadmap citations resolved: every section and layer cited, in 16 roadmaps (15 on main, three of them nested under RiemannHypothesisForDirichletLFunctions; RankAndOrderOfVanishing at its open head 56a4ac7).
- Dependency check: `depcheck: 79 roadmaps, 292 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: `signs: 0 problem(s)`. No change outside the folder.
- Elaboration of `TauCetiRoadmap/ZerosOfEllipticLFunctions/Suggested.lean`: nine `sorry` warnings, nothing else. The 18 signatures were compared with the README statements: generality equal, no binder lost. No theorem closes by one tactic (decided by reading: each needs 3.4 or the Hadamard expansion); no padding.
- Headlines: 3.4, 4.2, 4.3, 5.2, 5.3 (two), 5.5 (two), 5.7 stated; 6.3 named in the docstring as not statable, and no roadmap on main declares a completed symmetric-power L-function.
- Downstream use: elliptic equivalence (5.5), 4 clauses: `E` → Mathlib `WeierstrassCurve`; Riemann hypothesis → 2.1, 2.2; tent sums → 1.2, 3.1; existence of a completion → EllipticCurveModularity Layer R29.6 with RankAndOrderOfVanishing §5.2. Downstream use: zero criterion (3.4), 5 clauses: all → 3.1–3.3 and Mathlib. Downstream use: symmetric powers (6.3), 5 clauses: `Λ(Sym^m E, s)` → ModularityAndLanglandsExtensions §4.17; `(CFE_m)`, `d_m` → 6.2; tent hypothesis → 6.3; conclusion → 5.3; `RiemannHypothesis` → GeneralizedRiemannHypothesisFromWindowBounds §5.2.
- Filed text: none found.

Overlap check: read RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, LFunctions, PressureLawsAndTaggedPackets; the completion-to-L bridge is owned by RankAndOrderOfVanishing §§2.2, 5.1, 5.2 and cited here; nothing else shared (the zero criterion of PressureLawsAndTaggedPackets is for four-corner kernels of Dedekind zeta functions, which have a pole and fall outside 5.3).

Source independence: 10 passages compared with 4 sources, none shared; largest share OAI26RHE, 28 of 39 locators; contents compared with OAI26RHE (Sections 1.1–1.2 and 11.3–11.5): independent (Layers 3–4 precede Layer 5, the source's §11.3 precedes §11.5; Layers 1–2 have no section there).

Research link: Layer 5 is the explicit formula of Mestre (1986) and the second-primitive formula of Suzuki (2025) for tent weights; 5.5 and 5.7 feed the conditional analytic-rank bounds of Mestre and Bober (2013); 6.3 is the hypothesis of effective Sato–Tate estimates. Rests on the README and on Mes86, Bob13, Suz22 as read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics fails for headline 6.3 and the tent criterion in symmetric-power form: only OAI26RHE (OpenAI preprint, unrefereed) states them, and its formal library's guide says symmetric powers are not formalised, so decision 1 covers the elliptic statements only. Field: number theory. Verified venues: Mes86, Compositio Math. 58 (1986); Bob13, Open Book Series 1 (2013); Suz22, Int. J. Number Theory 21 (2025). No cited author is the pull request's author. A maintainer has decided the pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: 6.3 (symmetric powers) has no refereed source; OAI26RHE Theorems 1.3 and 11.17 state it, and openai/math's `lean/docs/386.md` says that extension is not formalised. Here it is conditional on `(CFE_m)` and a tent bound.
- Licence: `IsEllipticCompletion` and `EllipticRiemannHypothesis` model `HW.IsCompletion` and `HW.EllipticRH` of openai/math `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, with other names and signatures; that repository's licence was not read.
