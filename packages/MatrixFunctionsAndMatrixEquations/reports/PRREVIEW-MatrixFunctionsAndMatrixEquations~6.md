# Review of MatrixFunctionsAndMatrixEquations (pull request #3256 at 1fe279e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review that accepted it, and this round read the pull request's title and description against the head. Every count, pin, supplier and boundary the description states agrees with the head; one sentence about the consuming roadmaps is out of date. There are no findings, one small correction and no format notes. No cited source could be read legally, so locators and wording remain unchecked against a text; that is left to the human reviewers.

## C01 — The description says the two consuming roadmaps "will be filed after it"; both are open now

A reader of the description looks for the consumers and is told they do not exist yet. The sentence is "The numerical-analysis roadmaps on backward error analysis of matrix algorithms … and on parametric model reduction … consume this one; they will be filed after it." Both are open pull requests at this date: BackwardErrorAnalysisOfMatrixAlgorithms cites §3.2 of this roadmap (its README, lines 173 and 183) and ParametricApproximationAndModelReduction cites §6.2 (its README, lines 70 and 641). A third open roadmap, StiffStabilityDAEsAndGeometricIntegration, consumes the Padé polynomials of §4.1 (its README, lines 163 and 188) and is not mentioned.

The smallest change: replace "they will be filed after it" by the names, for example "BackwardErrorAnalysisOfMatrixAlgorithms (§3.2), ParametricApproximationAndModelReduction (§§6.2–6.3) and StiffStabilityDAEsAndGeometricIntegration (§4.1), all open, consume this one."

## Previous findings

The previous report had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 `reachabilityGramian_spec` (named by the description as a proved sanity check) | n = 1, A = −a with a > 0, B = b; b = 0 | P = ∫₀^∞ e^(−2at)·abs(b)² dt = abs(b)²/(2a) ≥ 0; AP + PAᴴ + BBᴴ = −abs(b)² + abs(b)² = 0; b = 0 gives P = 0, unique | holds; proof term has no `sorry` | none |
| 6.1 `isHermitian_of_lyapunov` (same) | n = 1, A = a, C = c real; Re a = 0 | Re a ≠ 0: X = c/(2 Re a), real. Re a = 0: map X ↦ 2 Re(a) X is zero, hypothesis false | holds; proved | none |
| 1.3 `commute_primaryFunction` (same) | interpolant exists; junk branch | f(A) = p(A): X commutes with each c·Aᵏ. No interpolant: value 0, commutes | holds; proved | none |
| Description: "25 definitions, one structure and 48 theorems: 45 `sorry` targets and three proved" | count in `Suggested.lean` | 25 `def`, 1 `structure`, 48 `theorem`; 45 `sorry` warnings on elaboration; 48 − 45 = 3 | agrees | none |
| Description: "57 bold headlines with a Lean name" | count in the README | 67 bold bullets: 57 with a Lean name, 7 conventions, 3 headlines without (the three the module docstring lists) | agrees | none |
| Description: pins "Mathlib 1b1ccf4 and Tau Ceti 2fd255d", "four `TauCeti.*` modules" | manifest and import lines | mathlib 1b1ccf4b, TauCeti 2fd255d9; imports `Mathlib` and 4 `TauCeti.*` modules | agrees | none |

The rows for the untouched statements stand as in the previous review, of `1fe279e`.

- Source locators checked against the text: 0 (no cited source readable; the folder did not change).
- Library declarations: the three Tau Ceti declarations the description names (`TauCeti.conditionNumber`, `Module.End.exists_jordanChainBasis`, `ContinuousLinearMap.sylvester`) resolve at the pin through the file's own `#check` lines (`Suggested.lean` lines 703, 720, 723).
- Cross-roadmap citations of the description resolved: 9. On main: BanachAlgebras §§2.1 (line 367), 2.2 (line 540); LinearSystemsAndControl §§1.1, 4.1, 5.2 (lines 86, 401, 507); OperatorTheory/SpectralSubspacePerturbation §B.1 (line 81); OperatorMonotoneFunctionsAndMatrixMeans §3.1 (line 365); ConditioningAndPerturbation; ExponentialIntegrators Layer 2 (line 181); MatrixFactorizationsAndSparseElimination. Open: ChebyshevSeriesAndRationalApproximation §§8.1–8.2 (lines 614, 632), a boundary, not a supplier, as the description says.
- Title and description against the head: the roadmap is new (not on main), 42 headings and 74 declarations added, none removed; the description says so in substance and states no removal. "Suppliers, open PRs: none" agrees with the README's supplier contracts.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Automatic checks: all passed on this head (rerun); none set aside. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and no other warning or error.

Overlap check: read ParametricApproximationAndModelReduction, BackwardErrorAnalysisOfMatrixAlgorithms (open; both cite this roadmap as owner of §3.2 and §§6.2–6.3 and restate neither), LinearSystemsAndControl, ConditioningAndPerturbation and MatrixFactorizationsAndSparseElimination (main, as in the previous reviews; the folder did not change); nothing shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources (none readable); largest share H08, 40 of 97 locators; contents not compared with H08 (its text and contents page could not be read); no layer added, removed or reordered.

Research link: the headline targets are the theory behind scaling and squaring for the matrix exponential (Higham 2008; Higham and Al-Mohy 2010), Keldysh's theorem as used for contour-integral nonlinear eigensolvers (Güttel and Tisseur 2017), and the Gramians of balanced truncation (Benner, Gugercin and Willcox 2015); this rests on the README's sources and Downstream consumers.

## Not verifiable

- H08, GT, Hb, H96, SS, HJ, D, BGM, HA, BGW: no legal copy found in the earlier rounds; not attempted again, since no passage changed.
- The description's account of lean-NASC (commit 92a6dba, what it proves without `sorry`): that repository was not opened; the description agrees with the README's "Prior formalization" section.

## Source issues

- none

## For the human reviewers

- Not tested: H08 carries 40 of the 97 locators; neither its text nor its contents page could be read, and no other cited source could be read either. Wording and arrangement were not compared with any source.
- Licence: the README's "Prior formalization" section credits lean-NASC (`NASC/MatrixFunctions.lean`, stated Apache-2.0, by the pull request's author) for §§1.1 and 2.1; that repository was not opened, so its licence and the resemblance of `jordanBlock` and `aeval_jordanBlock` were not checked.
