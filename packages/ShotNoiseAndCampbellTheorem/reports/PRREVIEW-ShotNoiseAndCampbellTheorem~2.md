# Review of ShotNoiseAndCampbellTheorem (pull request #3204 at e946b3c)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding about generality: the mean, covariance, cumulant and Gaussian-limit formulas of Layers 2 and 3 are stated only for the intensity `λ Leb ⊗ ν` with ν a probability measure, although the cited source proves them for a Poisson process with any s-finite intensity and the README's own routes use nothing more. Every statement as written was recomputed on degenerate and two-term instances and is true; all eight source locators agree with the texts; every cited library declaration exists at the pins. There are no small corrections and two format notes; two points are left for the human reviewers.

## R01 (P2) — Layers 2 and 3.2 state for `λ Leb ⊗ ν`, ν a probability measure, what the cited source proves for every s-finite intensity

A consumer whose marks have an infinite measure cannot use 2.1–2.3 or 3.2, and that is the consumer the README names: Scope says Layer 1 serves "Lévy–Itô constructions", where the intensity is `Leb ⊗ ν` with ν a Lévy measure. Instance: `E = (0, 1)`, `ν(dx) = x^{−3/2} dx` (infinite, `∫ x dν = 2`, `∫ x² dν = 2/3`), `g(s, m) = m 1_{[0,1)}(s)`. Then `X(t)` is the sum of the marks in a unit window, with mean `2λ` and variance `2λ/3`; both follow from the formulas, but `[IsProbabilityMeasure ν]` in `integral_markedShotNoise` and `covariance_markedShotNoise`, and Convention 3 ("ν is a probability measure on `E`"), exclude it. The sources do not: Last–Penrose, Lemma 12.2 (p. 112) is for `f, g ∈ L¹ ∩ L²` of an arbitrary s-finite intensity (Chapter 12 fixes "an s-finite measure space", p. 111), Proposition 15.13 (p. 161) is for a Poisson process on `Y × ℝ` with any intensity satisfying (15.19) and (15.21), and Example 15.14 (p. 162) takes "some measure ν" with `∫ |r| dν < ∞`, not a probability measure. Layer 1 is already written for every intensity Λ, so the narrowing begins at Layer 2, and the routes do not need it: the reflection `(s, m) ↦ (t − s, m)` only turns `g` into `f_t`, and the windows `[−L, L] × E` are used only as an exhaustion by sets of finite intensity, which every σ-finite Λ has.

The smallest change that removes it: state the three formulas for a Poisson random measure `N` with σ-finite intensity Λ on a measurable space, as further sections of Layer 1, and keep 2.1–2.3 and 3.2 as they stand, as their instances at `f = f_t`. Namely: for `f ∈ L¹(Λ)`, `∫ f dN` is integrable with mean `∫ f dΛ`; for `f, h ∈ L¹(Λ) ∩ L²(Λ)`, both integrals are square integrable and `Cov(∫ f dN, ∫ h dN) = ∫ f h dΛ`; for `f` bounded and in `L¹(Λ)`, `cgf(θ) = ∫ (e^{θ f} − 1) dΛ`; and for `N_n` with intensities `λ_n Λ`, `λ_n → ∞`, `F ∈ L¹ ∩ L²`, `E exp(i (∫ F dN_n − λ_n ∫ F dΛ)/√λ_n) → exp(−½ ∫ F² dΛ)`. The first three were written against the pins and elaborate (with `[SigmaFinite Λ]`, `Integrable f Λ`, `MemLp f 2 Λ`, and `covariance (fun ω => ∫ x, f x ∂N ω) (fun ω => ∫ x, g x ∂N ω) P = ∫ x, f x * g x ∂Λ`), so they belong in `Suggested.lean` beside the present ones. Replacing "probability measure" by "σ-finite measure" for ν in Convention 3 and the five signatures would repair the instance above but would still leave the formulas tied to a product with Lebesgue measure.

## N01 — "Proved here" is not explained in the README

"(Proved here.)" in 1.5, 2.3 and 3.2, "route proved here" in 3.1 and "proved here" in 1.4 mean that the route is written out in this README; the README does not say so, and a reader may take it for a claim that a formal proof exists. One clause at the first use (1.4) would do.

## N02 — Layer 1 runs 1.1, 1.4, 1.5

The README has no 1.2 or 1.3 and does not say that the numbers are unused. A reader looks for the missing sections; a sentence in 1.1, or the numbers 1.2 and 1.3 for the two targets, would settle it. (Under R01's repair the new sections may not take 1.2 and 1.3 if anything is meant to keep citing the old ones.)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 library calculus | Λ = 0; Λ = ∞·δ_a; pins | `hasLaw_poissonLaw`, `join_poissonLaw` carry `[SigmaFinite Λ]`; `laplaceFunctional_eq_expNeg` has no finiteness class; `lintegral_intensity` needs a.e.-measurable `N` | as described | none |
| 1.4 dichotomy | `1/(1+\|s\|)`; `\|s\|^{−1/2}1_{(0,1)}`; f ≡ 0; Λ = 0; Λ = ∞·δ_a | ∫min = ∞, `E e^{−F}` = 0; ∫min = λ, ∫f dΛ = 2λ; 0 < ∞; N = 0; `∞·\|f(a)\|` finite iff f(a) = 0 | holds both ways; P probability forced by the predicate | none |
| 1.5 characteristic functional | f = 2π on [0,∞), 1 on [−1,0); f = u 1_B; Λ = 0 | RHS modulus `exp(−λ(1−cos 1))` < 1, LHS 1 (Bochner junk 0); `exp(Λ(B)(e^{iu}−1))` both; 1 = 1 | holds under ∫min < ∞; hypothesis needed | none |
| 1.5 finite-window formula | simple f; w = θ; bound on `s_k` | `Π_j exp(Λ(A_j)(e^{w c_j}−1))`; dominating `e^{\|θ\|(C+1)N(A)}` has finite mean (Poisson mgf); `Λ(A_k) ≤ k∫min` | holds | none |
| 2.1 mean | `1_{[0,a)}`; `1/s` on (0,1); rate 0; g only a.e.-measurable | λa; ∫min = 1 but `E X` = ∞; 0 = 0·∫g; null set uncharged by `ae_eq_zero` | holds; integrability needed | none |
| 2.2 covariance | `1_{[0,a)}`; `e^{−s}1_{s≥0}`; `1_{[0,1)}−1_{[1,2)}`, τ = 1; `1/(1+\|s\|)`; `s^{−1/2}1_{(0,1)}` | `λ(a−\|τ\|)⁺`; `λe^{−\|τ\|}/2`; ∫g(s)g(s+1) = −1, so −λ = −Var N(t−1,t]; LHS 0 vs 2λ; `E X²` = ∞ | holds; shift `s + τ` agrees README and Lean | none |
| 2.3 cumulants | `1_{[0,a)}`; `e^{−s}`; `s^{−1/2}1_{(0,1)}`; `1/(1+\|s\|)`; rate 0 | `λa(e^θ−1)`; `λ/n`; `∫₁^∞ e^{θu}2u^{−3}du` = ∞, left slope 2λ, right slope 0; cgf ≡ 0 vs 2λ at n = 2; 0 = 0 | holds; both hypotheses needed; n = 0 rightly excluded | none |
| 3.1 stationarity | ∫min(\|g\|,1) = ∞; `1_{[0,1)}`; s = 0 | all X(t) = 0 a.s., both laws δ₀; `σ_*(λ Leb⊗ν) = λ Leb⊗ν`; identity | holds for every measurable g | none |
| 3.2 Gaussian limit | `1_{[0,1)}`, k = 1; `e^{−s}`; `1/(1+\|s\|)`; `s^{−1/2}1_{(0,1)}`; k = 0; some `λ_n` = 0 | `e^{−u²/2}`; C(τ) = `e^{−\|τ\|}/2`; LHS → 1 vs `e^{−u²}`; exponent `2u²∫_{u/√λ}^∞(e^{iy}−1−iy)y^{−3}dy`, real part → −∞; 1 = 1; finitely many terms | holds; index order `t_l − t_j` matches Lean | none |
| Queue example | ν = δ_d; exponential(μ); m = ∞, λ = 0; started empty | Leb⊗ν(B_t) = d; λ/μ; 0·∞ = 0; `E(M∧t)`; covariance `λE(M−\|τ\|)⁺` = `(λ/μ)e^{−μ\|τ\|}` | holds; agrees with Popov p. 3 | none |
| R01 instance | ν(dx) = `x^{−3/2}dx` on (0,1), g = m 1_{[0,1)}(s) | mean `λ∫x dν` = 2λ; variance `λ∫x² dν` = 2λ/3; ν(E) = ∞ | true by the source, excluded by the README | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | SpatialPointProcessFoundations §5.1, §5.2, §5.3, Layer 6 | yes, on main | yes: intensity, Laplace functional, Mecke equation, operations | a boundary; nothing consumed |
| Scope and ownership | MarkovChainsAndRenewal Layer 7 | yes, on main (7.1–7.4) | yes | a boundary; nothing consumed |
| Scope and ownership | InfinitelyDivisibleLawsAndTriangularArrays | yes, on main | named as a whole | a boundary; nothing consumed |

- Source locators checked against the text: 8 (Last–Penrose, authors' version of 21 August 2017: Proposition 2.7 p. 13, Theorem 3.9 p. 23, Proposition 12.1 p. 111, Lemma 12.2 p. 112, (15.18)–(15.20) and Proposition 15.13 p. 161, Example 15.14 p. 162, Exercise 15.10 p. 165, printed page = file page − 12; Popov p. 3, mean `λE(S∧t)`).
- Library declarations opened at the pins: 29 (Tau Ceti: `IsPoissonRandomMeasure`, `.hasLaw`, `.iIndepFun`, `.ae_lt_top`, `.ae_eq_zero`, `.ae_eq_top`, `.map`, `.isProbabilityMeasure` in `PointProcess/Poisson/Basic.lean`; `.identDistrib` in `Law.lean`; `.hasLaw_poissonLaw`, `join_poissonLaw`, `poissonLaw`, `isPoissonRandomMeasure_poissonLaw` in `Construction.lean`; `.laplaceFunctional_eq_expNeg`; `laplaceFunctional`; `intensity`, `lintegral_intensity`; `mgf_id_map_cast_poissonMeasure`; `isPoissonRandomMeasure_renewalArrivalMeasure_of_expMeasure`. Mathlib: the fourteen of the contracts, each in the file named; `StronglyMeasurable.integral_kernel` omits the s-finite kernel class, as the contract says).
- Cross-roadmap citations resolved: 3 (table above). Duplication by object: no characteristic functional, real integral, covariance or shot noise of a Poisson random measure in the pinned Mathlib or Tau Ceti.
- Automatic checks: all passed; dependency check `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the eight elaborated types were compared with the README, no binder lost.
- One-tactic probe: `rfl`, `simp`, `simp [markedShotNoise]` close none of the seven theorems.
- Headline theorems (1.4, 1.5, 2.1, 2.2, 2.3, 3.1, 3.2): all seven stated; none unstatable.
- Previous review: no findings to repair. Its N01 (the PointProcesses paragraph) is repaired, the paragraph is gone; N02 is not (N01 here); N03 is moot, the half-line model is no longer a target.

Downstream use: Campbell's theorem for shot noise (Summary), 6 clauses: Poisson random measure → Tau Ceti `IsPoissonRandomMeasure`; intensity `λ Leb ⊗ ν` → Mathlib `Measure.prod`; kernel in `L¹ ∩ L²` → Mathlib `Integrable`, `MemLp`; shot noise → `markedShotNoise`; mean → 2.1; covariance → 2.2.
Downstream use: real Poisson integrals for Lévy–Itô constructions (Scope, "Downstream"), 4 clauses: integrability → 1.4; characteristic functional → 1.5; mean of `∫ f dN` for a general intensity → no provider; isometry `Cov(∫ f dN, ∫ h dN) = ∫ f h dΛ` → no provider (R01). Scratch statement: `covariance (fun ω => ∫ x, f x ∂N ω) (fun ω => ∫ x, g x ∂N ω) P = ∫ x, f x * g x ∂Λ` under `[SigmaFinite Λ]`, `Integrable`, `MemLp _ 2`; elaborates.

Overlap check: read SpatialPointProcessFoundations (main and its open revision), PointProcesses, SpatialCoxAndClusterProcesses, QueueingTheory, LindleyRecursionAndQueueRuinDuality (open), QueueingModels, QueueingNetworksAndReversibility, MarkovChainsAndRenewal (main); shared: the intensity and Laplace functional of a Poisson random measure, owner SpatialPointProcessFoundations §5.1–5.2 and the library (cited in 1.1 and Scope, not restated); moments of shot-noise fields in `[0, ∞]`, SpatialCoxAndClusterProcesses §4.1 (open; a different carrier, real signed integrals here); the infinite-server queue with general service, which QueueingNetworksAndReversibility leaves out and LindleyRecursionAndQueueRuinDuality (open) says this roadmap owns: here it is a worked example, not a target.

Source independence: 13 passages compared with 2 sources, none shared (the inequality `1 − e^{−y} ≥ (1 − e^{−1}) min(y, 1)` in 1.4 is the source's, and is mathematics); largest share Last–Penrose, 7 of 8 locators; contents compared with Last–Penrose: independent (Layer 1 draws on its Chapters 2, 3 and 12, Layer 2 on §15.4 and Chapter 12, Layer 3 on one exercise).

Research link: Layers 1–2 are the Poisson integral calculus of Last–Penrose (2017), Propositions 2.7, 12.1, 15.13 and Lemma 12.2, going back to Campbell (1909); the worked example is the Poisson representation Popov (2024) uses for transience of M/G/∞ queues. Rests on the README's references and both texts as read.

## Not verifiable

- none

## Source issues

- **Misprint** in Last–Penrose (authors' version of 21 August 2017) at Lemma 12.3, p. 112: the source says the truncations lie in the first-power space of P and converge in the second-power space of P; it should be those spaces for the intensity measure λ; affects nothing.

## For the human reviewers

- **Licence.** Last–Penrose was read in the authors' version of 21 August 2017 from an author's institutional page; its title page prohibits commercial reproduction. The README uses locators only (References).
- **Scope.** SpatialCoxAndClusterProcesses §4.1 (open, another author) states first, second and all moments of nonnegative shot-noise fields in `[0, ∞]`; this roadmap states mean and covariance of signed real shot noise. Neither cites the other.
