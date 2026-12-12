# Review of ShotNoiseAndCampbellTheorem (pull request #3204 at 5aeb826)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's one finding is repaired, since the mean, covariance, cumulants and Gaussian limit are now stated for a Poisson random measure with any intensity (1.6–1.9) and Layers 2 and 3.2 are their instances; every statement was recomputed on degenerate and two-term instances and holds, all eight source locators agree with the texts, and every cited library declaration exists at the pins. There are no small corrections and one format note; two points are recorded for the human reviewers.

## N01 — The Summary speaks of characteristic functions where 1.9 states one frequency

The Summary says the standardised integral "has characteristic functions converging to those of the centred normal law", while 1.9 and `tendsto_cexp_standardized_poissonIntegral` state the convergence at frequency one. The two agree, because `u f` is again integrable and square integrable; a clause in 1.9 saying that the frequency `u` is obtained by applying the statement to `u f` would let a reader match the two at once.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 library calculus | pins; Λ = ∞·δ_a | `hasLaw_poissonLaw`, `join_poissonLaw` carry `[SigmaFinite Λ]`; `laplaceFunctional_eq_expNeg`, `restrict`, `map`, `ae_eq_zero` carry no finiteness class | as described | none |
| 1.4 dichotomy | `1/(1+\|s\|)`; `\|s\|^{−1/2}1_{(0,1)}`; Λ = ∞·δ_a; Λ = 0 | ∫min = ∞, `E e^{−F}` = 0; ∫min = λ, ∫f dΛ = 2λ, ∫f² = ∞; `∞·\|f(a)\|` finite iff f(a) = 0; N = 0 | holds both ways | none |
| 1.5 characteristic functional | f = 2π on [0,∞), 1 on [−1,0); f = u 1_B; `f_k` truncation | RHS modulus `exp(−λ(1−cos 1))` < 1, LHS 1; `exp(Λ(B)(e^{iu}−1))` both; `Λ{\|f\| ≥ 1/k} ≤ k∫min` | holds; hypothesis needed | none |
| 1.6 mean | f = 1_B; Λ = `x^{−3/2}dx` on (0,1), f = x; Leb on (0,1), f = 1/x; Λ = ∞·δ_a with f(a) = 0 | Λ(B); `∫₀¹ x^{−1/2}` = 2 with Λ(X) = ∞; ∫min = 1 but `E∫f dN` = ∞; 0 = 0 | holds without σ-finiteness: `{f ≠ 0}` is σ-finite for Λ | none |
| 1.7 covariance | 1_A, 1_B; ν = `m^{−3/2}dm`, f = m 1_{[0,1)}(s); f = h = `1/(1+\|s\|)` | Λ(A∩B); mean 2λ, variance `λ∫m^{1/2}dm` = 2λ/3; LHS 0 (Bochner) vs ∫f² = 2 | holds; `p_k = min(p,k)1{p≥1/k}` increases to p | none |
| 1.8 cumulants | f = u 1_B; `1/(1+\|s\|)`; n = 0 | `Λ(B)(e^{θu}−1)`, cumulants `uⁿΛ(B)`; cgf ≡ 0 vs ∫f² = 2; cgf(0) = 0 vs Λ(X), rightly excluded | holds; bound `exp(2\|θ\|e^{2\|θ\|C}∫\|f\|)` gives uniform integrability | none |
| 1.9 Gaussian limit | 1_B, Λ(B) = 1; `x^{−1/2}` on (0,1); `1/(1+\|s\|)`; some `λ_n` = 0 | `e^{−1/2}`; exponent `2∫_{1/√λ}^∞(e^{iy}−1−iy)y^{−3}dy`, real part → −∞, RHS 1; LHS → 1 vs `e^{−1}`; finitely many junk terms | holds; `\|e^{ix}−1−ix\| ≤ x²/2` gives bound f²/2 | none |
| 2.1 mean | `1_{[0,a)}`; 1/s on (0,1); rate 0 | λa; ∫min = 1 but `E X` = ∞; 0 = 0 | holds, instance of 1.6 by the reflection | none |
| 2.2 covariance | `1_{[0,a)}`; `e^{−s}1_{s≥0}`; `1_{[0,1)}−1_{[1,2)}`, τ = 1; `1/(1+\|s\|)` | `λ(a−\|τ\|)⁺`; `λe^{−\|τ\|}/2`; ∫g(s)g(s+1) = −1; 0 vs 2λ | holds; shift `s + τ` agrees in README and Lean | none |
| 2.3 cumulants | `1_{[0,a)}`; `e^{−s}`; `s^{−1/2}1_{(0,1)}` | `λa(e^θ−1)`; λ/n; `∫₁^∞ e^{θu}2u^{−3}du` = ∞ for θ > 0, left slope 2λ, right slope 0 | holds; boundedness needed | none |
| 3.1 stationarity | ∫min(\|g\|,1) = ∞; s = 0; `1_{[0,1)}` | all X(t) = 0 a.s., both laws δ₀; identity; `σ_*(λ Leb⊗ν) = λ Leb⊗ν` | holds for every measurable g | none |
| 3.2 Gaussian limit | `e^{−s}`; `1_{[0,1)}`, k = 1; `1/(1+\|s\|)`; `s^{−1/2}1_{(0,1)}`; k = 0 | C(τ) = `e^{−\|τ\|}/2`; `e^{−u²/2}`; LHS → 1 vs `e^{−u²}`; exponent `2u²∫_{u/√λ}^∞(…)y^{−3}dy` → −∞; 1 = 1 | holds; `∫F² = Σ u_j u_l C(t_l − t_j)` matches Lean | none |
| Queue example | ν = δ_d; exponential(μ); λ = 0, m = ∞; started empty | (Leb⊗ν)(B_t) = d; λ/μ; 0·∞ = 0; `E(M∧t)`; covariance `λE(M−\|τ\|)⁺` = `(λ/μ)e^{−μ\|τ\|}` | holds; agrees with Popov p. 3 | none |
| N01 | f ↦ u f | `u f ∈ L¹ ∩ L²`, limit `exp(−½u²∫f²)` | Summary and 1.9 agree | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | SpatialPointProcessFoundations §5.1, §5.2, §5.3, Layer 6 | yes, on main | yes: intensity for every Λ, Laplace functional, Mecke equation, operations | a boundary; nothing consumed |
| Scope and ownership | MarkovChainsAndRenewal Layer 7 | yes, on main (7.1–7.4) | yes | a boundary; nothing consumed |
| Scope and ownership | InfinitelyDivisibleLawsAndTriangularArrays | yes, on main | named as a whole (§2.3 compound Poisson approximation) | a boundary; nothing consumed |

- Previous review: R01 (Layers 2 and 3.2 narrower than the source) is repaired: "For a Poisson random measure `N` with intensity Λ on a measurable space `X` and `f : X → ℝ` integrable against Λ" (1.6), likewise 1.7–1.9, each in `Suggested.lean`, and the instance ν(dm) = `m^{−3/2} dm` is a Check of 1.7. Its N01 is repaired (Convention 5), its N02 is repaired ("Layer 1 has no sections numbered 1.2 and 1.3").
- Source locators checked against the text: 8 (Last–Penrose, authors' version of 21 August 2017: Proposition 2.7 p. 13 at line 856, Theorem 3.9 p. 23 at line 1320, Proposition 12.1 p. 111 at line 4941, Lemma 12.2 p. 112 at line 4970, (15.18)–(15.20) and Proposition 15.13 p. 161 at lines 7389–7409, Example 15.14 p. 162 at line 7414, Exercise 15.10 p. 165 at line 7559; Popov arXiv:2406.03517v2 p. 3, lines 110–113).
- Library declarations opened at the pins: 31 (Tau Ceti: `IsPoissonRandomMeasure`, `.iIndepFun`, `.hasLaw`, `.ae_lt_top`, `.ae_eq_zero`, `.ae_eq_top`, `.map`, `.restrict`, `.isProbabilityMeasure` in `PointProcess/Poisson/Basic.lean`; `.identDistrib` in `Law.lean`; `.hasLaw_poissonLaw`, `join_poissonLaw`, `isPoissonRandomMeasure_poissonLaw` in `Construction.lean`; `.laplaceFunctional_eq_expNeg`; `laplaceFunctional`; `intensity`, `lintegral_intensity`; `mgf_id_map_cast_poissonMeasure`; the renewal existence theorem. Mathlib: the sixteen of the contracts; `StronglyMeasurable.integral_kernel` omits the s-finite kernel class, as the contract says).
- Duplication by object: no real integral, characteristic functional, covariance, cumulant or limit theorem for a Poisson random measure in the pinned Mathlib or Tau Ceti (`RandomMeasure/Intensity.lean` has the `[0, ∞]` formula only). The PaperLib credits of Scope were read at commit 6fbdced1b: the ten named theorems exist in the four named files with the stated hypotheses.
- Cross-roadmap citations resolved: 3 (table above). Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`. No change outside the folder.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the twelve elaborated types were compared with the README, no binder lost, every integral followed by a subtraction is parenthesised as the README reads.
- One-tactic probe: `rfl`, `simp [markedShotNoise]`, `infer_instance` close none of the eleven theorems. Headline theorems (1.4–1.9, 2.1–2.3, 3.1, 3.2): all eleven stated; none unstatable.
- Text of the pull request: the description agrees with the head (eleven theorems, one definition, the sections listed, no roadmap supplier).

Downstream use: Campbell's theorem for shot noise (Summary), 6 clauses: Poisson random measure → Tau Ceti `IsPoissonRandomMeasure`; intensity `λ Leb ⊗ ν` → Mathlib `Measure.prod`; kernel in `L¹ ∩ L²` → Mathlib `Integrable`, `MemLp`; shot noise → `markedShotNoise`; mean → 2.1; covariance → 2.2.
Downstream use: real Poisson integrals for Lévy–Itô constructions (Scope, "Downstream"), 4 clauses: integrability → 1.4; characteristic functional → 1.5; mean for a general intensity → 1.6; isometry `Cov(∫ f dN, ∫ h dN) = ∫ f h dΛ` → 1.7. Scratch statement: the isometry for the intensity `volume.prod ν` with ν any measure, closed by `(covariance_poissonIntegral hN hf₁ hf₂ hh₁ hh₂).2`; elaborates with no further instance.

Overlap check: read SpatialPointProcessFoundations (main), PointProcesses, SpatialCoxAndClusterProcesses, QueueingTheory, LindleyRecursionAndQueueRuinDuality (open), QueueingNetworksAndReversibility, PointProcessLikelihood, MarkovChainsAndRenewal (main); shared: the intensity and Laplace functional of a Poisson random measure, owner SpatialPointProcessFoundations §5.1–5.2 and the library (named in Scope, not restated); moments of nonnegative shot-noise fields in `[0, ∞]`, owner SpatialCoxAndClusterProcesses §4.1 (open; another carrier, signed real integrals here); the infinite-server queue with general service, which QueueingNetworksAndReversibility leaves out and LindleyRecursionAndQueueRuinDuality (open) attributes to this roadmap: here a worked example, not a target.

Source independence: 14 passages compared with 2 sources, none shared (the inequality `1 − e^{−y} ≥ (1 − e^{−1}) min(y, 1)` of 1.4 is the source's and is mathematics; the first half of 1.4 and the routes of 1.6 and 1.7 differ from the source's proofs); largest share Last–Penrose, 7 of 8 locators; contents compared with Last–Penrose: independent (Layer 1 draws on its Chapters 2, 3 and 12, Layer 2 on §15.4, Layer 3 on one exercise of Chapter 15).

Research link: Layers 1–2 are the Poisson integral calculus of Last–Penrose (2017), Propositions 2.7, 12.1, 15.13 and Lemma 12.2, going back to Campbell (1909); the worked example is the Poisson representation Popov (2024) uses for transience of M/G/∞ queues. Rests on the README's references and both texts as read.

## Not verifiable

- That PaperLib states no cumulants, Gaussian limit or path stationarity (Scope, last sentences of "Prior formalization"): only the five files the README names were read; they hold none.

## Source issues

- **Misprint** in Last–Penrose (authors' version of 21 August 2017) at Lemma 12.3, p. 112: the source says the truncations lie in the first-power space of P and converge in the second-power space of P; it should be those spaces for the intensity measure λ; affects nothing.

## For the human reviewers

- **Licence.** Last–Penrose was read in the authors' version of 21 August 2017 from an author's institutional page; its title page prohibits commercial reproduction. The README uses locators only (References).
- **Licence.** PaperLib (google-deepmind/formal-papers, Apache 2.0) proves analogues of 1.4–1.7; the names, binders and hypothesis forms in `TauCetiRoadmap/ShotNoiseAndCampbellTheorem/Suggested.lean` differ from its declarations, and the README credits it in Scope.
