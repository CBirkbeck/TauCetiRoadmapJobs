# Review of DeterminantalPointProcesses (pull request #3230 at c756d2b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one small correction and the three format notes of the previous review are all repaired, and the new proof route of the central limit theorem for counts (Lyapunov's condition for a triangular array of independent Bernoulli variables) is correct; no Lean statement changed. There are one small correction (the description still lists two suppliers as open that are now on main) and two format notes, none blocking. The Hough–Krishnapur–Peres–Virág locators could still not be read, and that gap and two licence facts are left to the human reviewers.

## C01 — The description lists SpatialPointProcessFoundations and SecondOrderRandomFields as suppliers in open pull requests; both are on main

A reader deciding the merge order is told to wait for two pull requests that have merged. The description says "Suppliers, open PRs: #3223 SpatialPointProcessFoundations" and "Suppliers, open family PR #3226", and its dependency block lists both as "suppliers still open; they merge first". Main now has both roadmaps (`TauCetiRoadmap/SpatialPointProcessFoundations/` and `TauCetiRoadmap/SecondOrderRandomFields/`), with every cited section (§§1.1–1.3, 2.1, 3.2, 4.1–4.3, 5.1, 5.3, 6.2–6.3, 7.1 and §4.1) under its number, and the 25 copied declarations still agree token for token with the files on main.

The text that would be right: move both under "Suppliers, on main", by roadmap name and section, and drop the two entries of the dependency block.

## N01 — The new route of 4.2 writes subscripts and exponents in TeX outside code spans

README lines 542–547 have `λ_{n,k}`, `e^{it}` and `e^{−t²/2}` in running text. Putting each formula in a code span (for example `∏ₖ (1 − λ_{n,k} + λ_{n,k} e^{it})`) says the same mathematics in the house style.

## N02 — "N(Wₙ) is the sum of independent Bernoulli variables" is an equality in law

In the route of the central limit theorem (README line 542), `count_determinantal` gives the generating function of N(Wₙ), so N(Wₙ) has the law of such a sum; it is not one on the given probability space. "has the law of the sum" would be exact, and is all the route uses.

## Questions for the author

- The power exponential model is cited as "LMR (3.7), p. 863" (README line 766). In the preprint arXiv:1205.4818v5 the power exponential spectral density is (3.22) (LMR line 2246), and (3.7) is the bound `ρδ² ≤ 4/π` of the circular covariance model (LMR line 1849). Is (3.7) the journal's number for the power exponential density? Only the preprint could be read. (Asked in the previous review; the text is unchanged.)

## Previous findings

The previous review had no finding; its small correction and format notes are accounted for here.

- C01 — repaired: the route now reads "The central limit theorem for this triangular array of independent Bernoulli variables is a step proved here"; the *Needs* line, the scope list and the supplier contract say the same.
- N01 — repaired: the module docstring reads "Two statements of the README not stated here, each for the reason given".
- N02 — repaired: the section comments are now "2.2 Simplicity, intensity and pair correlation", "2.3 Change of measure, …", "2.4 The Poisson process, moments and uniqueness" and "7.1 Stationary kernels", each above its README section's targets.
- N03 — repaired: change of measure cites "BBK Remark 5.1.2, p. 228, the direction from μ to fμ, for f ≥ 0", gauge invariance "BBK Remark 5.1.7, p. 230, for real h"; both read at the locator.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 `tendstoInDistribution_count`, new route | λ = 0.3; n i.i.d. λ = 1/2; countably many per row; variance 0 at finitely many n | E\|ξ\|³ = 0.21 · 0.58 = 0.1218 ≤ 0.21; Lyapunov ratio (n/8)/(n/4)^{3/2} = 1/√n ≤ 2/√n = 1/σ; ∑λₖ < ∞ so the product converges; junk quotient 0 harmless | holds | N01, N02 |
| 2.3 `isDeterminantal_withDensity_iff`, new locator | n = 1, 2 with general f; BBK's direction | ∫ K d(fμ) = ∫ √f K √f dμ; 2 × 2 determinant scales by f(x₁)f(x₂) both sides; BBK Remark 5.1.2 gives μ ⇒ fμ for f : G → ℝ₊, as the README says | holds | none |
| 2.3 `isDeterminantal_gauge_iff`, new locator | 2 × 2 with h = (2, −3) | ad − (b · 2/(−3))(c · (−3)/2) = ad − bc; BBK Remark 5.1.7 takes real nowhere-zero h, as the README says | holds | none |

The rows for the untouched statements stand as in the previous review, of `5023a4a`; the diff changes no Lean statement (two docstrings and seven section comments only).

- Source locators checked against the text: 2 (BBK Remark 5.1.2 at BBK line 8514, printed p. 228; BBK Remark 5.1.7 at BBK line 8602, printed p. 230), with the hypotheses (f ≥ 0 and one direction; real h). Of the seeded sample only 2.3 and 4.2 fall in changed passages; HKPV Theorem 4.6.1 (4.2) is not readable.
- Cross-roadmap citations resolved: RandomMatrices 8.3 on main (its "One set" bullet states the count law and the central limit theorem for accepted, hence continuous, kernels, as the changed text says); SpatialPointProcessFoundations §§1.1–1.3, 2.1, 3.2, 4.1–4.3, 5.1, 5.3, 6.2–6.3, 7.1 and SecondOrderRandomFields §4.1, now on main; the 22 and 3 copied declarations compared with the suppliers' files on main, all identical.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 44 `sorry` warnings and no error; one `import Mathlib` and four `TauCeti.*` modules, no `set_option`, no sorry'd data. No signature changed, so the comparison of elaborated types with the README of the previous review stands.
- Padding probes: no statement changed; the previous review's probes stand.
- Description against the head: 45 headlines, 44 with a Lean name, 44 `sorry`, and the RandomMatrices line (the triangular-array step proved in §4.2) agree with the head; the two supplier paragraphs are out of date (C01).
- Automatic checks: the TeX hits are real (N01); the dropped-name hits are set aside (below).

Overlap check: read SpatialPointProcessFoundations, FiniteGibbsPointProcesses, PointProcesses, SecondOrderRandomFields, ShotNoiseAndCampbellTheorem, RandomMatrices; the configuration space, moment and Janossy measures, Palm kernels, the Poisson property, markings and stationarity are owned by SpatialPointProcessFoundations (now on main) and copied here; Mercer's theorem, accepted kernels, joint count laws and the central limit theorem for counts of continuous kernels by RandomMatrices 8.3, with the triangular-array step for spectral kernels proved here and said so in both directions of the text; the Matérn family by SecondOrderRandomFields (now on main); nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (BBK Remarks 5.1.2 and 5.1.7; the new route of 4.2 has no counterpart in a readable source), none shared beyond formulas; largest share BBK, 24 of 64 citations in the layers (HKPV 21, LMR 17); the diff adds, removes or reorders no layer, so the comparison of contents with BBK Chapter 5 stands as in the previous review: independent; HKPV not read.

Research link: the headline targets are the existence theorem of Macchi (1975) and Soshnikov (2000), the Palm kernel of Shirai–Takahashi (2003), the Bernoulli-mixture theorem of Hough–Krishnapur–Peres–Virág (2009) and the stationary models of Lavancier–Møller–Rubak (2015), used in spatial statistics; README References, BBK Chapter 5 and the LMR preprint read.

## Not verifiable

- Hough–Krishnapur–Peres–Virág 2009: every locator, among them Theorem 4.6.1, p. 72 (the central limit theorem of 4.2) and §4.2, observation (4), pp. 48–49 (change of measure in 2.3). No legal copy was found in the previous rounds; BBK and LMR cite the book for the same results.
- Lavancier–Møller–Rubak 2015, journal version: its theorem, equation and table numbers and its pages; only arXiv:1205.4818v5 was read.
- Anderson–Guionnet–Zeitouni Theorem 4.2.25: read only as RandomMatrices 8.3 cites it; that its proof goes through the Bernoulli array, as the changed text says, was not checked in the book.
- The statement that `IsIntegerValued`, `IsPoissonRandomMeasure` and `expNeg` are in the Tau Ceti library at commit `d395922`: that commit is not in the pinned checkout.

Automatic checks set aside as false positives: the five hits for a roadmap name the project no longer uses are the directory `PointProcesses/` inside file paths of the external lean-MSSS repository (README lines 948–968), not a citation of a roadmap.

## Source issues

- none

## For the human reviewers

- **Licence.** The README (lines 945–968) says parts were first formalised in the author's repository lean-MSSS at commit 6826ba2, and `pairCorrelation_determinantal` shares its name; that repository and its licence were not read.
- **Licence.** The source with the largest share of citations, BBK, is a book manuscript on HAL (hal-02460214v2, 2024), not a published volume; the same results are also cited from an AMS book and a journal article.
- **Not tested.** Hough–Krishnapur–Peres–Virág (21 of 64 citations) could not be read, so its wording and contents were not compared; Lavancier–Møller–Rubak was compared in its preprint only.
