# Review of DeterminantalPointProcesses (pull request #3230 at 5023a4a)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three statements added to `Suggested.lean` since the last review (the central limit theorem for counts, the Janossy densities and the global form of the Macchi–Soshnikov theorem) are true as stated, and every other statement survived recomputation on degenerate cases; all numerical Checks were recomputed and agree. There are one small correction and three format notes, none blocking. The Hough–Krishnapur–Peres–Virág locators could still not be read, and that gap and two licence facts are left to the human reviewers.

## C01 — The route of the central limit theorem takes from RandomMatrices 8.3 a statement that section makes only for continuous kernels

An implementer of `tendstoInDistribution_count` for a measurable spectral kernel cannot apply the supplier's theorem as it is stated. In 4.2 (README line 541) the route says the result "is the central limit theorem for sums of independent Bernoulli variables, which RandomMatrices 8.3 proves", and the scope list (line 832) says the same; the supplier contract (line 894) says "the central limit theorem for counts". RandomMatrices 8.3 on main (its "One set" bullet) states the theorem for the counts of an accepted kernel, which is continuous by definition, and has no separate target for a triangular array of independent Bernoulli variables with parameters `λ_{n,k}` and `∑ₖ λ_{n,k}(1 − λ_{n,k}) → ∞`. That array form is what `count_determinantal` reduces the present theorem to, with countably many variables in each row.

The statement itself is true (bounded independent summands with diverging variance satisfy Lyapunov's condition). The smallest change is to name the array form as the input in the route and in the *Needs* line of 4.2, either as a step proved here or as the proof step of RandomMatrices 8.3 it is, and to make the three places use the same words.

## N01 — The module docstring counts the bridge of 3.3 among the bold headlines

`Suggested.lean` (lines 43–46) lists two "bold headlines of the README not stated here"; the bridge from continuous kernels to RandomMatrices 8.3 (README lines 464–467) is not a bold headline, and the README has 45 bold headlines of which 44 carry a Lean name. "Two statements of the README not stated here" would agree with both.

## N02 — Three section comments of `Suggested.lean` do not match the README sections of the targets under them

`### 2.2 First properties` (line 431) is followed by the targets of 2.3 and by `isDeterminantal_poisson_iff`, which the README has in 2.4, before `### 2.4 Moments and uniqueness` (line 490); `### 7.1 Intensity and pair correlation` (line 804) stands for the README's "7.1 Stationary kernels". A reader matching a Lean target to its README section by the comment lands one section off.

## N03 — Two targets of 2.3 have a readable locator in a source already cited

Change of reference measure cites only "HKPV §4.2, observation (4)", and gauge invariance cites nothing. BBK Remark 5.1.2 (p. 228, for measurable `f ≥ 0`) and BBK Remark 5.1.7 (p. 230, for real nowhere-zero `h`) state them (BBK lines 8514 and 8602); adding them would give both a locator a reader can open.

## Questions for the author

- The power exponential model is cited as "LMR (3.7), p. 863". In the preprint arXiv:1205.4818v5 the power exponential spectral density is (3.22) (LMR line 2246), and (3.7) is the bound `ρδ² ≤ 4/π` of the circular covariance model (LMR line 1849). Is (3.7) the journal's number for the power exponential density? I could read only the preprint.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Hadamard `det_kernelMatrix_mem_Icc` | n = 0; `[[2,1+i],[1−i,3]]`; `[[1,2],[2,1]]`; tridiagonal 3 × 3 | 1 ≤ 1; det 4 ≤ 6; −3 < 0 without PSD; 4 ≤ 8 | holds | none |
| 1.2 weights, pair correlation | T/5 with p = (0.3, 0.7, 0.5, 0.9); x = y; sine kernel r = 1/2 | 0.000756 = 0.0945 · 0.008; g = 0 and det 0; 0.594715 | holds | none |
| 1.3 Schur complement, `reducedKernel` | T/5, u = 0; K(u,u) = 0 | 0.4 · 0.02 = 0.008; reduced matrix `[[1.5,1,0],[1,2,1],[0,1,2]]/5`, claimed eigenvalues are roots to 6·10⁻⁸; junk division returns K, still PSD | holds | none |
| 1.4 Cauchy–Binet | README example r = 4, n = 3; r < n; derivation from the Tau Ceti expansion | 3! det K = 8.7 and sum over 64 maps = 8.7; both 0; orderings of one image sum to the squared modulus | holds | none |
| 2.1 `IsDeterminantal`, product-density form | n = 0; K = 0; one point with K = 2 | P(univ) = 1 = empty determinant; E N(B) = 0; E N(N−1) = 0 against E N = 2 | holds | none |
| 2.2 intensity, simplicity | extension from bounded windows; rank-one on 3 points; diagonal of S × S | countable disjoint bounded pieces suffice, no local finiteness of μ needed; minors 1/9 − 1/9 = 0; determinant 0 on repeated points | holds | none |
| 2.3 change of measure, gauge, congruence, restriction, thinning | f = 1/2; f = 0 on a set; `1{x=y}` against 0; D = {0,1} in T/5 | 2⁻ⁿ det K against (μ/2)ⁿ; both sides null where ∏f = 0; diagonal hypothesis needed; det(I − K_D) = 0.32 | holds | N03 |
| 2.4 Poisson iff, domination, tails, uniqueness, void series | μ(W) = 1; λ = (0.9, 0.5, 0.2); μ = 0 | ∑(−1)ⁿ/n! = e⁻¹; E 2^N = 3.42 ≤ e^1.6 = 4.953; tail constant c = log 2; empty process is Poisson(0) | holds | none |
| 3.1 `existsUnique_hasIntegralKernel` | `1{x=y}` on [0,1]; 1/\|x−y\|, f = 1_[0,1/2], x = 3/4 | operator 0; integral log 3 = 1.098612 | holds | none |
| 3.2 `exists_ae_eq_spectralForm`, `SpectralForm.integralOperator`, `IsSpectralKernel.isAEPSDKernel` | μ(W) = 0; non-measurable K under CH; two kernels of one operator; rank-one 0.95 on one point | K′ = 0, empty carrier; iterated integrals 0 and 1; kernels agree on a countable π-system, hence a.e.; spectrum {0.95} | holds | none |
| 3.3 `isSpectralKernel_of_continuous` | W = {0} ∪ [1,2], K = (1 − \|x−y\|)₊; μ(W) = 0 | Parseval forces λₖφₖ(0) = 0, so ∑λₖ\|φₖ(0)\|² = 0 ≠ K(0,0) = 1; empty support | holds | none |
| 4.1 projection processes | J = ∅; n = 1; μ only σ-finite | K = 0, Dirac law at the empty configuration; Var N = 1 − 1 = 0; finite configurations are locally finite | holds | none |
| 4.2 `isDeterminantal_mixture`, `count_determinantal` | λ = (0.9, 0.5, 0.2); T/5; some λₖ > 1; a factor λₖ = 1 outside J | law (0.04, 0.41, 0.46, 0.09); eₙ = 1.6, 0.84, 0.16, 0.008; 0.2386408 both sides at z = 0.3; zero at 1 − 1/λₖ; `tprod` 0 | holds | none |
| 4.2 `tendstoInDistribution_count` (new) | variance 0 at finitely many n; countably many Bernoulli per row; supplier's statement | junk quotient 0 is harmless; summands bounded by 1, Lyapunov ratio ≤ Var^(−1/2) → 0; RandomMatrices 8.3 states continuous kernels only | holds | C01 |
| 4.3 `janossyMeasure_determinantal` (new) | n = 0; T/5, n = 1,…,4; off the carrier | mass 0.088 both sides; masses 0.368, 0.408, 0.128, 0.008, total 1.0; without 1/n! 0.816, 0.768; series summable on the carrier by Cauchy–Schwarz | holds | none |
| 5.1 `exists_isDeterminantal_iff`, `_spectrum` | one point K = 2; diag(1.5, 2, 0.5, 0.2); no window operator | eigenvalue 2, no process; det(I − K) = 0.2 > 0; the operator ∑λₖ⟨φₖ,·⟩φₖ has kernel K, so not vacuous | holds | none |
| 5.1 `exists_isDeterminantal_iff_isPositive` (new) | f supported in a window; unbounded μ(W); rank-one λ = 2 | ⟨Tf,f⟩ = ∑λₖ\|⟨φₖ,f⟩\|² ≥ 0, so T ≥ 0 always; windowed f dense; ⟨(1−T)φ,φ⟩ = −1 and no process | holds | none |
| 6.1 reduced Palm kernel | Poisson; rank-one projection; T/5, u = 0; only a.e. PSD | Kᵘ differs at (u,u) only; Kᵘ = 0; Schur matrix of 1.3; intensity-a.e. u has K(u,u) > 0 and PSD Schur complement | holds | none |
| 7.1 stationarity, intensity | gauge kernel at (0.1, −0.8, 1.3), shift 0.37; f(x) 1{x=y} | entries 0.136984 and 0.229187; both determinants 0.0935476353; 1.01 against 1.2209 | holds | none |
| 7.2 spectral condition, construction | d = 0; ρ < 0 | constant c, exists iff c ≤ 1, transform is c; one-point determinant negative | holds | none |
| 7.3 models | Gaussian α = 0.7, 0.05; Matérn ν = 1.5; Cauchy d = 1, 2; power exponential ν = 1, 2, 5; d = 0 | 1.240718, 127.324, 0.864665; ∫C₀ = 2.8, ρ_max α = 0.25, wrong convention 2.243995; 1.099557, 2.199115, 0.974418; 2.857143, 2.532077, 2.623339; every bound 1 | holds | none |

- Previous review (accepted, no finding): its seven small corrections and one format note are all applied. `cauchyCovariance` is now "a real power cast to `ℂ`"; the global form, the central limit theorem and the Janossy densities are stated; `intensity_stationary` is marked as the case of 2.2; (4.5.2) is on p. 66 in both files; 4.2 and 4.3 name the process and kernel; 2.2 takes "finiteness from Hadamard's inequality (1.1)" and 2.4 needs "1.1, 2.1"; 3.2 says "On the carrier of each window the kernel is Hermitian"; "No roadmap consumes this one."
- Source locators checked against the text: 26 items of BBK (Definition 5.1.1 to Proposition 5.6.13, BBK lines 8498–10606), each at the stated number and printed page (the file's page marker minus 16); 8 results of LMR in arXiv:1205.4818v5 (LMR lines 1468–2246) under the preprint's numbers.
- Library declarations opened at the pins: `ContinuousLinearMap.nuclearENorm` (Tau Ceti `Analysis/OperatorIdeal/Nuclear/Basic.lean`:53, the sum of singular values), `MeasureTheory.TendstoInDistribution` (Mathlib `MeasureTheory/Function/ConvergenceInDistribution.lean`:64), `NullSingletonClass` (Mathlib `MeasureTheory/Measure/Typeclasses/NullSingletonClass.lean`:31), and the sixteen `#check` lines; neither pinned library has a point-process, integral-kernel or determinantal-process declaration, and the pinned Tau Ceti has no `IsIntegerValued`, `IsPoissonRandomMeasure` or public `expNeg`.
- Cross-roadmap citations resolved: SpatialPointProcessFoundations §§1.1–1.3, 2.1, 3.2, 4.1–4.3, 5.1, 5.3, 6.2–6.3, 7.1 and SecondOrderRandomFields §4.1 at their open heads; RandomMatrices 8.3, OperatorIdeals OI-B29, OI-B30, OI-B32, OI-C14 and AnalyticNumberTheoryPartI §2.1a on main. The 25 copied declarations (22 and 3) agree token for token with the suppliers' files, `janossyMeasure` included; one supporting instance is the file's own and says so.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 44 `sorry` warnings and no error; no `set_option`, no sorry'd data. Elaborated types compared with the README: every theorem keeps its Polish, locally compact and Borel binders; the 16 declarations reported as losing binders are definitions that do not use them and one proved supporting step; `d / 2` is a real division everywhere.
- One-tactic probes on a copy: none of the 44 sorried theorems closes by `rfl`, `simp` or `infer_instance`; `intensity_stationary` closes from another target of the file and its docstring says so.
- Description against the head: 45 bold headlines, 44 with a Lean name, 44 `sorry`, four proved supporting steps, the four Tau Ceti imports and the supplier list all agree with the head.

Overlap check: read SpatialPointProcessFoundations, FiniteGibbsPointProcesses, PointProcesses, SecondOrderRandomFields, ShotNoiseAndCampbellTheorem, RandomMatrices; the configuration space, moment and Janossy measures, Palm kernels, the Poisson property, markings and stationarity are owned by SpatialPointProcessFoundations and copied here; Mercer's theorem, accepted kernels, joint count laws and the central limit theorem for counts of continuous kernels by RandomMatrices 8.3, which excludes general existence and kernels defined up to null sets; the Matérn family by SecondOrderRandomFields; both family roadmaps name this one as their consumer; PointProcesses names determinantal processes as outside its scope; nothing else shared.

Source independence: 34 passages compared with 2 sources (BBK, LMR preprint), none shared beyond formulas and standard names; largest share BBK, 22 of 62 citations in the layers (HKPV 21, LMR 17); contents compared with BBK Chapter 5: independent (Layer 1 has no counterpart, BBK §5.2 is spread over Layers 3–5 with the operator theory before the projection processes where BBK §5.2.1 precedes §§5.2.2–5.2.3, BBK §§5.3, 5.4, 5.7 are absent; the order definition, spectral form, mixture, existence, then Palm and stationary is forced by the *Needs* lines of 4.2, 5.1, 6.1 and 7.2); HKPV not read.

Research link: the headline targets are the existence theorem of Macchi (1975) and Soshnikov (2000), the Palm kernel of Shirai–Takahashi (2003), the Bernoulli-mixture theorem of Hough–Krishnapur–Peres–Virág (2009) and the stationary models of Lavancier–Møller–Rubak (2015), used in spatial statistics; README References, BBK Chapter 5 and the LMR preprint read.

## Not verifiable

- Hough–Krishnapur–Peres–Virág 2009: every locator (Definition 4.2.1, Lemma 4.2.2, Assumption 4.2.3, Remarks 4.2.4–4.2.5, Lemma 4.2.6, Lemma 4.4.1, Lemma 4.5.1, Exercise 4.5.2, Theorems 4.5.3, 4.5.5, 4.6.1, the displayed equations and the pages). No legal copy: the publisher's page is closed and the address on the second author's page was refused as not naming an author. BBK (line 8941) and LMR (lines 1582, 1605) cite Theorem 4.5.3 and Lemma 4.4.1 for the same results.
- Lavancier–Møller–Rubak 2015, journal version: its theorem, equation and table numbers and its pages; only arXiv:1205.4818v5 was read, where the same results are Definition 2.1, Theorems 2.3, 2.6, 2.8, Proposition 3.1, Corollary 3.3 and (3.8)–(3.13), (3.22).
- Anderson–Guionnet–Zeitouni Lemma 4.2.13 and Theorem 4.2.25: read only as RandomMatrices 8.3 cites them.
- The statement that `IsIntegerValued`, `IsPoissonRandomMeasure` and `expNeg` are in the Tau Ceti library at commit `d395922`: that commit is not in the pinned checkout. That the pinned Tau Ceti lacks them was confirmed.

Automatic checks set aside as false positives: the five hits for a roadmap name the project no longer uses are the directory `PointProcesses/` inside file paths of the external lean-MSSS repository (README lines 935–955), not a citation of a roadmap.

## Source issues

- **Misprint** in BBK at Lemma 5.1.3, proof, p. 228: the source says the product of retention probabilities runs to index n while the tuple has k points; it should be a product over the k points; affects nothing.

## For the human reviewers

- **Licence.** The README (lines 932–955) says parts were first formalised in the author's repository lean-MSSS at commit 6826ba2, and `pairCorrelation_determinantal` shares its name; that repository and its licence were not read.
- **Licence.** The source with the largest share of citations, BBK, is a book manuscript on HAL (hal-02460214v2, 2024), not a published volume; the same results are also cited from an AMS book and a journal article.
- **Not tested.** Hough–Krishnapur–Peres–Virág (21 of 62 citations) could not be read, so its wording and contents were not compared; Lavancier–Møller–Rubak was compared in its preprint only.
