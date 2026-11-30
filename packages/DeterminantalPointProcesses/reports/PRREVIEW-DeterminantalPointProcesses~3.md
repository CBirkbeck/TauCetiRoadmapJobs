# Review of DeterminantalPointProcesses (pull request #3230 at 84a735a)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired, and every statement of the roadmap survived recomputation on degenerate cases and on the worked examples (all numerical Checks were recomputed and agree). There are seven small corrections and one format note, none blocking; the most useful is that the Cauchy covariance in `Suggested.lean` is typed through the C*-algebra functional calculus on ℂ instead of the real power. The Hough–Krishnapur–Peres–Virág locators could not be read, and two licence facts and that gap are left to the human reviewers.

## C01 — The power in `cauchyCovariance` is the functional-calculus power on ℂ, not the real power the README writes

An implementer of the Cauchy model must first get rid of an operator-algebra construction that nobody intended. In `TauCetiRoadmap/DeterminantalPointProcesses/Suggested.lean` (line 804) the body `ρ * (1 + (‖x‖ / α) ^ 2) ^ (-(ν + d / 2))` is elaborated with the base in ℂ and the exponent in ℝ. Mathlib has no complex-base, real-exponent power; printing the definition with explicit instances shows `CFC.instPowReal` on ℂ, that is `CFC.rpow a y = cfc (fun x : ℝ≥0 => x ^ y) a` (Mathlib, `Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Basic.lean`, lines 401–405). The same line under plain `import Mathlib` without `open scoped ComplexOrder` fails with "failed to synthesize HPow ℂ ℝ".

The value is the intended one, since the base is a positive real (`CFC.rpow_algebraMap`, line 453 of the same file), so the model theorem is true as stated. Writing the body as `((ρ * (1 + (‖x‖ / α) ^ 2) ^ (-(ν + d / 2)) : ℝ) : ℂ)`, as `maternCovariance` and `gaussianCovariance` already do, gives `Real.rpow` and agrees with README 7.3 (line 717).

## C02 — The global form of the Macchi–Soshnikov theorem and the central limit theorem are statable with the file's own definitions, and the module docstring gives no missing carrier for either

The docstring (lines 43–49) says the global form is absent because it "concerns the operator on all of `L²(μ)`", and the central limit theorem because it is RandomMatrices 8.3's theorem. Neither is a reason of the kind "this carrier does not exist at the pins". The global form (README 5.1, lines 599–603) needs only `IsSpectralKernel K μ`, `Measurable (uncurry K)`, an operator `T` on `Lp ℂ 2 μ` with `HasIntegralKernel T K`, and the conclusion that a determinantal law exists iff `T.IsPositive` and `(1 - T).IsPositive`. I checked that it is true in that form: for `f` supported in a window `W`, `(Tf)(x) = ∫_W K(x, y) f(y) dμ`, so the window operator is the compression `1_W T 1_W`, and `⟨Tf, f⟩` is the limit of the compressed forms along an exhausting sequence.

Would you state the global form, since it is the form in which the theorem is usually quoted, or say in the docstring that it is statable and kept in prose by choice? The eigenvalue and window-operator forms are stated, so nothing depends on it.

## C03 — `intensity_stationary` follows in one line from `intensity_eq_withDensity` of the same file

On a copy of the file, `simpa [stationaryKernel] using intensity_eq_withDensity h` closes it: `stationaryKernel C₀ x x` is `C₀ 0` by unfolding, and a constant density is a scalar multiple. As a target it asks an implementer for nothing beyond 2.2. If it is kept because Lavancier–Møller–Rubak state it separately, say in its docstring that it is the corollary of 2.2 for a stationary kernel.

## C04 — Equation (4.5.2) of Hough–Krishnapur–Peres–Virág is on p. 66 in the README and on p. 65 in `Suggested.lean`

README 1.4 (line 205) cites "HKPV (4.5.2), p. 66"; the docstring of `factorial_mul_det_kernelMatrix_finiteRank` (line 366) cites "HKPV (4.5.2), p. 65". I could not read the book to say which is right. Use one page in both places.

## C05 — The central limit theorem and the Janossy bullet do not say for which process and kernel they hold

In 4.2 (line 533) the statement begins "If Var N(Wₙ) → ∞ along windows Wₙ", and in 4.3 (line 563) "On a bounded window W where every eigenvalue is below 1". Both are about a determinantal process `N` whose kernel has a spectral form on each window concerned (bounded windows `Wₙ` in the first case), which is what the route through `count_determinantal` uses. One clause in each bullet would make the hypotheses exact.

## C06 — The *Needs* lines of 2.2 and 2.4 point at each other

The simplicity route of 2.2 takes "finiteness from 2.4" (line 268), but the *Needs* line of 2.2 (line 274) lists only 1.1–1.2 and 2.1, while the *Needs* line of 2.4 (line 366) lists 2.1–2.3. Read literally, 2.2 and 2.4 need each other. As far as I can see, nothing in 2.4 uses 2.2 or 2.3: domination needs 1.1 and 2.1, the exponential bound and the void series need domination, uniqueness needs 2.1 and the supplier's moment determinacy, and the Poisson equivalence needs uniqueness. Listing the domination bound of 2.4 under 2.2 and dropping 2.2–2.3 from 2.4 would remove the loop.

## C07 — Two sentences of 3.2 need a qualifier

"On each window the kernel is Hermitian" (line 407): the definition constrains `K` on the carrier only, and on the null set `W \ D` the kernel is arbitrary, so the kernel is Hermitian on the carrier. In the last Check (line 447), the spectrum of `0.95 · uu*/|u|²` is `{0, 0.95}` when the set has at least two points; on a one-point set it is `{0.95}`.

## N01 — A sentence of the README is tied to the day it was written

"No roadmap on main or among the open pull requests consumes this one" (line 778) will be out of date as soon as a consumer appears; "No roadmap consumes this one" says the same without the state of the repository.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Hadamard `det_kernelMatrix_mem_Icc` | n = 0; `[[2,1+i],[1−i,3]]`; `[[1,2],[2,1]]`; tridiagonal 3 × 3 | 1 ≤ 1; 6 − 2 = 4 ≤ 6; −3 < 0 without PSD; 4 ≤ 8 | holds | none |
| 1.2 weights and pair correlation | x = y; T/5 with p = (0.3, 0.7, 0.5, 0.9); sine kernel r = 1/2 | g = 0 and det 0; 0.0945 · 0.008 = 0.000756 both sides; 1 − (2/π)² = 0.594715 | holds | none |
| 1.3 Schur complement, reduced kernel | K(u,u) = 0; T/5 at u = 0 | junk division returns K, PSD forces K(x,u) = 0; 0.4 · 0.02 = 0.008, eigenvalue sum 1.1 | holds | none |
| 1.4 Cauchy–Binet | r < n; README example r = 4, n = 3 | both sides 0; `n! det K = 8.7` and sum over 64 maps `= 8.7` | holds | C04 (page) |
| 2.1 `IsDeterminantal`, product-density form | n = 0; K = 0; one point with K = 2 | P(univ) = 1 = empty determinant; N = 0 a.s.; E N(N−1) = 0 against E N = 2 | holds | none |
| 2.2 intensity, simplicity | atom of μ; no local integrability; rank-one on 3 points | diagonal determinant 0 at atoms; intensity extends by σ-additivity alone; minors 1/9 − 1/9 = 0 | holds | C06 |
| 2.3 change of measure, gauge, congruence, restriction, thinning | f = 1/2; f = 0 on a set; h ≡ 2; `1{x=y}` against 0; D = {0,1} in T/5 | 2⁻ⁿ det K against (μ/2)ⁿ; both null where ∏f = 0; gauged kernel = K; diagonal needed; det(I − K_D) = 0.32 | holds | none |
| 2.4 Poisson iff, domination, tails, uniqueness, void series | μ(W) = 1; λ = (0.9, 0.5, 0.2); n = 0 term | ∑(−1)ⁿ/n! = e⁻¹; E 2^N = 3.42 ≤ e^1.6 = 4.953; term 1 | holds | C06 |
| 3.1 `existsUnique_hasIntegralKernel` | `1{x=y}` on [0,1]; 1/\|x−y\| with f = 1_[0,1/2], x = 3/4 | operator 0; integral log 3 = 1.098612, clause holds there | holds | none |
| 3.2 `exists_ae_eq_spectralForm` | μ(W) = 0; well-ordering kernel under CH | K′ = 0 with empty carrier; iterated integrals 0 and 1, so measurability is needed and now assumed | holds | none |
| 3.2 `SpectralForm.integralOperator`, `IsSpectralKernel.isAEPSDKernel` | μ(W) = 0; `1{x=y}` on [0,1]; non-measurable carrier | all λ = 0, spectrum empty; trace 0 against ∫K(x,x) = 1; a.e. equality still gives ∑λₖ | holds | C07 |
| 3.3 `isSpectralKernel_of_continuous` | W = {0} ∪ [1,2], K = (1 − \|x−y\|)₊; μ(W) = 0 | ∑λₖ\|φₖ(0)\|² = 0 against K(0,0) = 1 on W ∩ supp μ; carrier W ∩ supp(μ\|W) = [1,2] works | holds | none |
| 4.1 projection processes | J = ∅; n = 1 | K = 0, empty process, count 0; Var N = n − ∑\|⟨φⱼ,φₖ⟩\|² = 0 | holds | none |
| 4.2 mixture, `count_determinantal` | λ = (0.9, 0.5, 0.2); T/5; some λₖ > 1; z = 0 | law (0.04, 0.41, 0.46, 0.09); eₙ = 1.6, 0.84, 0.16, 0.008, value 0.238641 at z = 0.3; product vanishes at 1 − 1/λₖ; 0⁰ = 1 | holds | C05 |
| 4.3 Janossy densities | T/5, n = 2, 3; total over subsets | 0.816 = 2 · 0.408 and 0.768 = 6 · 0.128 without 1/n!; total 1.0, det(I − K) = 0.088 | holds | C05 |
| 5.1 Macchi–Soshnikov, operator and global forms | one point K = 2; diag(1.5, 2, 0.5, 0.2); no window operator; μ only σ-finite | eigenvalue 2, no process; det(I − K) = 0.2 > 0; a window operator always exists, so the operator form is not vacuous; diagonal still locally integrable | holds | C02 |
| 6.1 reduced Palm kernel | Poisson; rank-one projection; u with K(u,u) = 0 | Kᵘ differs from `1{x=y}` at (u,u) only; Kᵘ = 0; such u are null for the intensity | holds | none |
| 7.1 stationarity, intensity | gauge kernel at (0.1, −0.8, 1.3), shift 0.37; f(x) 1{x=y} | entries 0.136984 and 0.229187; both 3 × 3 determinants 0.0935476353; 1.01 against 1.2209 | holds | C03 |
| 7.2 spectral condition and construction | d = 0; unbounded φ | constant c, exists iff c ≤ 1; truncation and Fatou give a window form above 1 | holds | none |
| 7.3 models | Gaussian α = 0.7 and d = 2; Matérn d = 1, ν = 1.5; Cauchy; power exponential ν = 1, 2, 5; d = 0 | 1.240718, 0.710066, 127.324; ρ_max α = 0.25, ∫C₀ = 2.8, 1.090979; 1.099557, 2.199115, 0.974418; 2.857143, 2.532077, 2.623339; bound 1 | holds | C01 |

- Previous findings: R01 repaired (3.2 and `exists_ae_eq_spectralForm` now assume a measurable kernel, "Let K be a measurable kernel with an integral operator"); R02 repaired ("the carrier is W ∩ supp(μ|W)"); R03 repaired (the Check now says the equation "would read (Tf)(x) = 0 at every x for that f"); R04 repaired ("Hermitian exactly when |h(x)| = |h(y)| at every pair with K(x, y) ≠ 0"). The eight earlier small corrections are all applied.
- Source locators checked against the text: 25 into BBK (hal-02460214), all at the stated item and printed page (BBK lines 8498–10593); 10 results of LMR found in arXiv:1205.4818v5 under the preprint's numbers (LMR lines 1454–2262).
- Library declarations opened at the pins: `Matrix.PosSemidef` (Mathlib `LinearAlgebra/Matrix/PosDef.lean`:62), `CFC.rpow` and its `Pow` instance (`Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Basic.lean`:401–405, 453), `ContinuousLinearMap.nuclearENorm` (Tau Ceti `Analysis/OperatorIdeal/Nuclear/Basic.lean`:53, the sum of singular values), `MeasureTheory.Lp.fourierTransformₗᵢ` (Mathlib `Analysis/Fourier/LpSpace.lean`:51), `NullSingletonClass`, and the fourteen `#check` lines; neither pinned library has a point-process or integral-operator file.
- Cross-roadmap citations resolved: SpatialPointProcessFoundations §§1.1–1.3, 2.1, 3.2, 4.1–4.3, 5.1, 5.3, 6.2–6.3, 7.1 and SecondOrderRandomFields §4.1 at their open heads; RandomMatrices 8.3, OperatorIdeals OI-B29, OI-B30, OI-B32, OI-C14 and AnalyticNumberTheoryPartI §2.1a on main. The 31 copied declarations agree with the suppliers' text (one supporting instance is the file's own and says so).
- Dependency check: `depcheck: 47 roadmaps, 415 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 41 `sorry` warnings and no error; no `set_option`, no sorry'd data. Elaborated types compared with the README: every theorem keeps its Polish, locally compact and Borel binders; the binders reported as dropped are unused ones on definitions. One body differs from the prose (C01).
- One-tactic probes on a copy: none of the 41 sorried theorems closes by `simp`, `rfl` or `infer_instance`; one closes from another target of the file (C03).
- Description against the head: 45 bold headlines, 41 with a Lean name, 41 `sorry`, four proved supporting steps, the four Tau Ceti imports, the pins 1b1ccf4 and 2fd255d and the supplier list all agree with the head.

Overlap check: read SpatialPointProcessFoundations, FiniteGibbsPointProcesses, PointProcesses, SecondOrderRandomFields, ShotNoiseAndCampbellTheorem, RandomMatrices; the configuration space, moment and Janossy measures, Palm kernels, the Poisson property, markings and stationarity are owned by SpatialPointProcessFoundations and copied here; Mercer's theorem, accepted kernels, joint count laws and the Bernoulli central limit theorem by RandomMatrices 8.3, which excludes general existence and uses Hadamard's bound only as a proof step; the Matérn family by SecondOrderRandomFields; PointProcesses names determinantal processes as outside its scope; nothing else shared.

Source independence: 16 passages compared with 2 sources (BBK, LMR preprint), none shared beyond formulas and standard names; largest share BBK, 29 of 72 citations; contents compared with BBK Chapter 5: independent (Layer 1 has no counterpart in the chapter, Layer 3 precedes Layer 4 where BBK §5.2.1 precedes §§5.2.2–5.2.3, BBK §§5.3, 5.4, 5.7 are absent; the order definition, existence, Palm, stationary is forced by the *Needs* lines of Layers 4–7); HKPV not read.

Research link: the headline targets are the existence theorem of Macchi (1975) and Soshnikov (2000), the Palm kernel of Shirai–Takahashi (2003), the Bernoulli-mixture theorem of Hough–Krishnapur–Peres–Virág (2009) and the stationary models of Lavancier–Møller–Rubak (2015), used in spatial statistics; README References and the LMR preprint read.

## Not verifiable

- Hough–Krishnapur–Peres–Virág 2009: every locator (Definition 4.2.1, Lemma 4.2.2, Assumption 4.2.3, Remarks 4.2.4–4.2.5, Lemma 4.2.6, Lemma 4.4.1, Lemma 4.5.1, Exercise 4.5.2, Theorems 4.5.3, 4.5.5, 4.6.1, the displayed equations and the pages). No legal copy was found: the publisher's page is closed and two addresses on university hosts were refused as not naming an author.
- Lavancier–Møller–Rubak 2015, journal version: its theorem, equation and table numbers and its pages; only arXiv:1205.4818v5 was read, where the same results are Theorems 2.3, 2.6, 2.8, Proposition 3.1, Corollary 3.3 and (3.8)–(3.13), (3.22).
- Anderson–Guionnet–Zeitouni Lemma 4.2.13 and Theorem 4.2.25: read only as RandomMatrices 8.3 cites them.
- The statement that `IsIntegerValued`, `IsPoissonRandomMeasure` and `expNeg` are in the Tau Ceti library at commit `d395922`: that commit is not in the pinned checkout. That the pinned Tau Ceti lacks them was confirmed.

Automatic checks set aside as false positives: the five hits for a roadmap name the project no longer uses are the directory `PointProcesses/` inside file paths of the external lean-MSSS repository (README lines 920–940), not a citation of a roadmap.

## Source issues

- **Misprint** in BBK at Lemma 5.1.3, proof, p. 228: the source says the product of retention probabilities runs to index n while the tuple has k points; it should be a product over the k points; affects nothing.
- **Gap** in BBK at Example 5.6.12, p. 282: the source says the bound of the Fourier transform by its value at 0 is taken for shape η in [1/2, d/2); it should be every η > 0, since the covariance is nonnegative and integrable; affects a stated result.

## For the human reviewers

- **Licence.** The README (lines 917–940) says parts were first formalised in the author's repository lean-MSSS at commit 6826ba2, and `pairCorrelation_determinantal` shares its name; that repository and its licence were not read.
- **Licence.** The source with the largest share of citations, BBK, is a book manuscript on HAL (hal-02460214v2, 2024), not a published volume; the same results are also cited from an AMS book and a journal article.
- **Not tested.** Hough–Krishnapur–Peres–Virág (25 of 72 citations) could not be read, so its wording and contents were not compared; Lavancier–Møller–Rubak was compared in its preprint only.
