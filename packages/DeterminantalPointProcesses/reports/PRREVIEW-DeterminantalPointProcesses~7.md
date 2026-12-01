# Review of DeterminantalPointProcesses (pull request #3230 at c3aac77)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The small correction and the two format notes of the previous review are repaired: the description now lists every supplier as on main, the formulas of the route in 4.2 are in code spans, and the count is said to have the law of a sum of independent Bernoulli variables, which is what the stated generating function gives and what the readable source states. No Lean statement changed. The Hough–Krishnapur–Peres–Virág locators could still not be read; that gap and two licence facts are left to the human reviewers.

## Questions for the author

- The power exponential model is cited as "LMR (3.7), p. 863" (README line 768). In the preprint arXiv:1205.4818v5 the power exponential spectral density is (3.22) (LMR line 2246), and (3.7) is the bound `ρδ² ≤ 4/π` of the circular covariance model (LMR line 1849). Is (3.7) the journal's number for the power exponential density? Only the preprint could be read. (Asked in the two previous reviews; the text is unchanged.)

## Previous findings

The previous review had no finding; its small correction and format notes are accounted for here.

- C01 — repaired: the description lists SpatialPointProcessFoundations and SecondOrderRandomFields under "Suppliers, on main", by section, and reads "Suppliers, open PRs: none"; both folders are on main with every cited section.
- N01 — repaired: the route of 4.2 now has `λ_{n,k}`, `∑ₖ λ_{n,k} (1 − λ_{n,k})`, `∏ₖ (1 − λ_{n,k} + λ_{n,k} e^{it})` and `e^{−t²/2}` in code spans.
- N02 — repaired: "N(Wₙ) has the law of the sum of independent Bernoulli variables with means `λ_{n,k}`"; the title of the count law in the README and its docstring say "has the law of" as well.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 `count_determinantal` (title and docstring reworded; statement unchanged) | one eigenvalue λ; eigenvalues (1/2, 1/4) at z = 0.3; no nonzero eigenvalue; λ = 2 | Bernoulli(λ): 1 − λ + λz, mean λ, variance λ(1 − λ), void 1 − λ. Product 0.65 · 0.825 = 0.53625; series 1 − 0.7 · 0.75 + 0.49 · 0.125 = 0.53625. Empty product 1 = P(N(W) = 0). λ = 2: product vanishes at z = 1/2, a generating function does not, so λ ≤ 1 | holds; the generating function on [0, 1] determines the law, so "has the law of" is what is stated | none |
| 4.2 `tendstoInDistribution_count`, route reworded | λ = 0.3; n rows of λ = 1/2 | E\|ξ\|³ = 0.21 · (0.49 + 0.09) = 0.1218 ≤ 0.21; Lyapunov ratio (n/8)/(n/4)^{3/2} = 1/√n ≤ 2/√n = 1/σ | holds; the route uses only the law of the count | none |

The rows for the untouched statements stand as in the previous review, of `c756d2b`; the diff changes no Lean statement (one docstring).

- Source locators checked against the text: 1 in the changed passages (LMR Theorem 2 and (2.10), read in the preprint as Theorem 2.6 and (2.9), LMR lines 1583–1606: the count is distributed as the sum of independent Bernoulli variables with means λₖ, with the mean and variance stated, and HKPV Theorem 4.5.3 is named there for the same result). None of the seeded sample's sections is in a changed passage.
- Cross-roadmap citations resolved on main: SpatialPointProcessFoundations §§1.1–1.3, 2.1, 3.2, 4.1–4.3, 5.1, 5.3, 6.2–6.3, 7.1 (README lines 75–607); SecondOrderRandomFields §4.1 (line 590); RandomMatrices 8.3 (line 998); AnalyticNumberTheoryPartI §2.1a (line 1111); OperatorIdeals OI-B29, OI-B30, OI-B32, OI-C14. The five new relative links point at folders that exist on main. The two suppliers' folders have not changed on main since the previous review compared the copied declarations, and the diff touches no copy.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 44 `sorry` warnings and no error; one `import Mathlib` and four `TauCeti.*` modules, no `set_option`, no sorry'd data. The elaborated type of `count_determinantal` keeps the binders of S, μ (σ-finite), P (probability) and the spectral form, as the README states it.
- Padding probes: no statement changed; the earlier probes stand.
- Description against the head: the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), 44 `sorry`, the four imported Tau Ceti modules and the supplier list agree with the head; nothing the change does is left unstated.
- Automatic checks: one kind of hit, set aside (below).

Overlap check: read SpatialPointProcessFoundations, RandomMatrices, SecondOrderRandomFields, PointProcesses, FiniteGibbsPointProcesses, ShotNoiseAndCampbellTheorem; the configuration space, moment and Janossy measures, Palm kernels, the Poisson property, markings and stationarity are owned by SpatialPointProcessFoundations (on main) and copied here; Mercer's theorem, accepted kernels, joint count laws and the central limit theorem for counts of continuous kernels by RandomMatrices 8.3; the Matérn family by SecondOrderRandomFields (on main); nothing else shared. The change moves no object between owners.

Source independence: changed passages only: 2 passages compared with 1 source (the title of the count law and the reworded route of 4.2, against LMR lines 1583–1606), none shared beyond the standard phrase and formulas; largest share BBK, 24 of 64 citations in the layers (HKPV 21, LMR 17); the diff adds, removes or reorders no layer, so the comparison of contents with BBK Chapter 5 stands as in the earlier reviews: independent; HKPV not read.

Research link: the headline targets are the existence theorem of Macchi (1975) and Soshnikov (2000), the Palm kernel of Shirai–Takahashi (2003), the Bernoulli-mixture theorem of Hough–Krishnapur–Peres–Virág (2009) and the stationary models of Lavancier–Møller–Rubak (2015), used in spatial statistics; README References, BBK Chapter 5 and the LMR preprint read.

## Not verifiable

- Hough–Krishnapur–Peres–Virág 2009: every locator, among them Theorem 4.5.3, p. 67 (the count law) and Theorem 4.6.1, p. 72 (the central limit theorem); no legal copy was found in the earlier rounds. LMR cites Theorem 4.5.3 for the count law.
- Lavancier–Møller–Rubak 2015, journal version: its theorem, equation and table numbers and its pages; only arXiv:1205.4818v5 was read.
- Anderson–Guionnet–Zeitouni Theorem 4.2.25: read only as RandomMatrices 8.3 cites it.
- The statement that `IsIntegerValued`, `IsPoissonRandomMeasure` and `expNeg` are in the Tau Ceti library at commit `d395922`: that commit is not in the pinned checkout.

Automatic checks set aside as false positives: the five hits for a roadmap name the project no longer uses are the directory `PointProcesses/` inside file paths of the external lean-MSSS repository (README lines 952–972), not a citation of a roadmap.

## Source issues

- none

## For the human reviewers

- **Licence.** The README (lines 945–972) says parts were first formalised in the author's repository lean-MSSS at commit 6826ba2, and `pairCorrelation_determinantal` shares its name; that repository and its licence were not read.
- **Licence.** The source with the largest share of citations, BBK, is a book manuscript on HAL (hal-02460214v2, 2024), not a published volume; the same results are also cited from an AMS book and a journal article.
- **Not tested.** Hough–Krishnapur–Peres–Virág (21 of 64 citations) could not be read, so its wording and contents were not compared; Lavancier–Møller–Rubak was compared in its preprint only.
