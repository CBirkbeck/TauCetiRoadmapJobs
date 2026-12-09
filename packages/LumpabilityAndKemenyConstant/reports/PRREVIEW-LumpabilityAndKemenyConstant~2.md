# Review of LumpabilityAndKemenyConstant (pull request #3196 at 3dff577)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the Tau Ceti pin this head adapts to now defines the transition matrix, the stationary matrix and the fundamental matrix of a kernel, so the three definitions `Suggested.lean` copies are second copies of library definitions, and the README's sentence that nothing at the pins treats the fundamental matrix is false. No statement of the roadmap was found false, and the 26 changed lines are correct at the pins. There are four small corrections (two routes that the new pin shortens to a citation, the scope paragraph on matrix lumpability, and the pull request's description) and three format notes, none blocking; the questions for the human reviewers are those of the previous review.

## R01 (P2) — The pinned Tau Ceti defines the transition, stationary and fundamental matrices of a kernel, so the three copied definitions duplicate the library and "nothing at the pins treats … the fundamental matrix" is false

Layer 3 and 1.4 are stated about three definitions local to this roadmap's namespace; an implementer who proves them in Tau Ceti has to restate all five theorems on the library's objects, and a reader of the scope section is told the library has none of this.

At the pin of this head (Tau Ceti `f98bd9c`; the pin of the previously reviewed head had none of these files):

- `TauCeti/Probability/Kernel/Matrix/Transition.lean` declares `ProbabilityTheory.Kernel.transitionMatrix κ = κ.toMatrix.map (↑)` and `MeasureTheory.Measure.stationaryMatrix π` (entries `π.real {y}`, by `Measure.stationaryMatrix_apply`);
- `TauCeti/Probability/MarkovChain/FundamentalMatrix.lean` declares `ProbabilityTheory.Kernel.fundamentalMatrix κ π = (1 - κ.transitionMatrix + π.stationaryMatrix)⁻¹ - π.stationaryMatrix`, with the same junk value `−Π` where the matrix is singular (`fundamentalMatrix_of_not_isUnit`).

Against this, the README says "Nothing at the pins treats lumping or the fundamental matrix" (Scope and ownership, line 412), and the module docstring of `Suggested.lean` says the copies are "made in this namespace because a roadmap's file cannot import another roadmap's module" (line 14); 1.4 (line 148), 3.1 (line 268), the scope bullets (lines 416–420) and the contracts (lines 474, 478) all say "copied verbatim".

The smallest change. In `Suggested.lean`: import `TauCeti.Probability.MarkovChain.FundamentalMatrix` (it brings the other file), delete the three copied definitions, and write `κ.transitionMatrix`, `π.stationaryMatrix`, `κ.fundamentalMatrix π` in 1.4 and 3.1–3.4; I checked that the file so changed elaborates, with the ten `sorry` warnings and nothing else. In the README: replace "Copy verbatim …" in 1.4 and 3.1 by the library names, list the two files under "From Tau Ceti", reduce the MarkovChainMixing and MCMCAsymptoticVariance entries to what is still consumed from them, and correct line 412 to say that the pins have the fundamental matrix with its identities and nothing on lumping or on `trace Z`.

## C01 — 3.1 is the pinned rank-one identity for characteristic polynomials with `u = 𝟙`, `c = 1`, `v = −π`

The route of 3.1 (lines 272–277) passes through rational functions and the determinant lemma. At the pin, `Matrix.charpoly_add_vecMulVec_of_mulVec_eq_smul` (`TauCeti/LinearAlgebra/Matrix/Charpoly/RankOne.lean`) states `(X − c) χ_(A + u vᵀ) = (X − (c + v·u)) χ_A` when `A u = c u`; with `P 𝟙 = 𝟙` (`Kernel.transitionMatrix_mulVec_const`) and `−π·𝟙 = −1` this is 3.1. I proved 3.1 from it in seven lines over `ℝ`; the library proves the same identity over `ℂ` as a private step of `TauCeti/Probability/MarkovChain/SpectralRadius.lean`. No public declaration states 3.1, so the target stays; replace its route and its `*Needs:*` line by this identity, so that nobody formalises the longer argument.

## C02 — The route of 3.2 still proves the invertibility of `I − P + Π₀`, which the pin now has for every nonzero finite `π`

This is C01 of the previous review, unchanged in the text (lines 296–301, 318 and 478–479), and the new pin settles it: `Kernel.isUnit_one_sub_transitionMatrix_add_stationaryMatrix` (`TauCeti/Probability/MarkovChain/FundamentalMatrix.lean`) gives `IsUnit (1 − P + Π)` for an irreducible Markov kernel and any nonzero finite `π`, stationary or not. With it the route no longer needs the stationary law `π₀`: `det(I − P + Π) = q(1) ≠ 0` directly. Cite the declaration in the route and the `*Needs:*` line of 3.2, and drop "with its proof kept in 3.2" from the contract; MarkovChainsAndRenewal §3.2 is then needed by 3.2 only if the author keeps `π₀` for another reason.

## C03 — The scope names one of the two open roadmaps that plan strong lumpability of a stochastic matrix, and does not say that it plans this notion

C02 of the previous review; the paragraph (lines 427–431) is unchanged. EquitableOperatorReduction, Layer 5 (its README line 186), and DiscreteQuantumWalks, Layer 4 (its README line 144), both list strong lumpability of a stochastic matrix with its quotient matrix. Neither declares a Lean name or states 1.1, 1.2 or 1.4, so no statement has two owners; say in that paragraph that both plan the block condition `P U = U P̂` on matrices, that this roadmap owns the kernel predicate and its path-law meaning, and that the two agree through `Kernel.coe_toMatrix_apply`.

## C04 — The description of the pull request describes two suppliers as open and the libraries as empty of the subject

"MCMCAsymptoticVariance, …/pull/2741 (declared dependency)" and "HittingAndCoverTimes, …/pull/2796 (declared dependency)": both roadmaps are on main, with the cited 1.1 and 2.3 (`sum_mul_meanHittingTime_eq_trace`) in place; say "on main", as for the other two. "A search of the pinned Mathlib and Tau Ceti found no lumping, fundamental matrix or Kemeny constant" is no longer true of the fundamental matrix (R01), and "3 of them copied verbatim" changes with the repair of R01.

## N01 — `Module.End.hasEigenvalue_iff_mem_spectrum` still stands after the wrong file

In "From Mathlib" (lines 447–451) `Matrix.spectrum_mulVecLin` is now under `Mathlib/LinearAlgebra/Eigenspace/Matrix.lean`, correctly; `Module.End.hasEigenvalue_iff_mem_spectrum`, which follows it after a semicolon, is in `Mathlib/LinearAlgebra/Eigenspace/Basic.lean`.

## N02 — Four locators in the References are cited nowhere in the text

BHLMT Theorem 3.2, p. 4, and CGRW Definitions 2.2 and 2.3, p. 16, and Theorem 10.1, p. 65 (lines 496–499), as in the previous review: cite each where it is used or drop it.

## N03 — "(an open roadmap, not on main)" will date

Line 427, as in the previous review: it describes the state of the repository, not the mathematics.

## Previous findings

- The previous review, of `920f509`, had no finding (R). Its small corrections and format notes, for the record:
- C01 (previous) — not repaired: "(This argument is the one listed in MCMCAsymptoticVariance 1.1.)" stands; now C02, with the pinned declaration.
- C02 (previous) — not repaired: the scope paragraph on EquitableOperatorReduction is unchanged; now C03.
- N01 (previous) — partly repaired: `Matrix.spectrum_mulVecLin` has its file; `Module.End.hasEigenvalue_iff_mem_spectrum` has not; now N01.
- N02 (previous) — not repaired; now N02.
- N03 (previous) — not repaired; now N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `transitionMatrix`, `stationaryMatrix`, `fundamentalMatrix` against the library's | bodies at the pin; identity kernel on two states, uniform `π` | same bodies up to `replicateRow`; `1 − P + Π = Π`, `det = 0`, inverse `0`, `Z = −Π`, trace `−1` on both | same objects | R01 |
| 3.1 `charpoly_sub_stationaryMatrix` | `P = [[2/3,1/3],[1/2,1/2]]`, `π = (1,0)`; rank-one identity with `c = 1`, `v·u = −1` | `P − Π = [[−1/3,1/3],[−1/2,1/2]]`, trace `1/6`, det `0`: `(X−1)·X(X−1/6) = X·(X−1)(X−1/6)`; identity gives `(X−1)χ_(P−Π) = Xχ_P` | holds; seven-line proof elaborates | C01 |
| 3.2 invertibility of `I − P + Π` | same chain, non-stationary `π = (1,0)` | `M = [[4/3,−1/3],[1/2,1/2]]`, `det = 5/6 = q(1) = 1 − 1/6` | pinned theorem covers every `π` | C02 |
| 3.3 route (changed citations) | rotation on `ℤ/3`; two-state chain above | disc centre `0`, radius `1`, `|ω| = 1`; `2·Re 1/(1−ω) = 2·(3/2)/3 = 1 = (3−1)/2`; `1/6 ∈` disc `[0,1]`, `6/5 ≥ 1/2` | holds; `eigenvalue_mem_ball` takes `A.mulVecLin`, matching `spectrum_mulVecLin` | none |
| Contract: prefix formula "for every initial `ν`" | signature at the pin | `markovChainLaw_map_prefix_apply_singleton` has no `SFinite` hypothesis (the s-finite form is a private step) | true | none |

The rows for the untouched statements stand as in the previous review, of `920f509`.

- Incremental re-review of the 26 changed lines since `920f509`; the Tau Ceti and Mathlib pins changed between the two heads, so every changed library name was opened at the new pins.
- Library declarations opened at the pins: Mathlib 3 (`Matrix.spectrum_mulVecLin` in `LinearAlgebra/Eigenspace/Matrix.lean`, with `spectrum_toLin'` now deprecated; `Module.End.hasEigenvalue_iff_mem_spectrum` in `LinearAlgebra/Eigenspace/Basic.lean`; `eigenvalue_mem_ball`); Tau Ceti 12 (`Kernel.toMatrix`, `Kernel.coe_toMatrix_apply` in `Probability/Kernel/Matrix/Basic.lean`; the prefix formula, the prefix-law characterization, `Measure.markovChainLaw_map_eval`; `Kernel.reaches_def`, `Kernel.isIrreducible_count_iff_forall_reaches`; `Kernel.transitionMatrix`, `Measure.stationaryMatrix`, `Kernel.fundamentalMatrix`, `Kernel.isUnit_one_sub_transitionMatrix_add_stationaryMatrix`, `Matrix.charpoly_add_vecMulVec_of_mulVec_eq_smul`).
- Cross-roadmap citations resolved again: MCMCAsymptoticVariance 1.1 and HittingAndCoverTimes 2.3, now on main; MarkovChainMixing 2.1 and MarkovChainsAndRenewal §3.1, §3.2 on main; EquitableOperatorReduction and DiscreteQuantumWalks at their open heads.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` at this head elaborates with ten `sorry` warnings and nothing else. A copy with the three definitions deleted and the library's used in their place elaborates with the same ten warnings; on it, 3.1 is proved in seven lines from the rank-one identity. No other theorem was probed again (no statement changed).
- The worker's automatic checks all passed. No file outside the folder is changed against main.
- Pull-request text read against this head: the import named in it is the current one; C04 lists what is out of date.

Overlap check: read HittingAndCoverTimes, MCMCAsymptoticVariance, MarkovChainMonteCarloGuarantees (main) and searched CountableMarkovChainErgodicTheoremAndCLT, MetastabilityAndCapacitiesOfMarkovChains, RuntimeAnalysisOfEvolutionaryAlgorithms, PerfectSamplingAndMixingTimes, CoverTimeBoundsByEffectiveResistance for lumping and Kemeny's constant (no mention); fundamental matrix: MCMCAsymptoticVariance, realised in Tau Ceti (R01); random target lemma: HittingAndCoverTimes; block condition for stochastic matrices: EquitableOperatorReduction and DiscreteQuantumWalks (C03); nothing else shared.

Source independence: changed passages only; 4 changed passages compared, they consist of library names and one clause on the prefix formula, no source wording involved; largest share CGRW, 5 of 13 locators, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 2 states the Burke–Rosenblatt theorem (1958) and a case of the time-reversal duality of Crane, Gutiérrez, Russell and Wildon (2024) for weak lumping; Layer 3 states the eigenvalue formula and lower bound for Kemeny's constant of Hunter (2014), used by Bini, Hunter, Latouche, Meini and Taylor (2018). Rests on the README's references and the texts read.

## Not verifiable

- Kemeny and Snell (1960) and Burke and Rosenblatt (1958): no open copy; the README gives no locator into either and credits them through GT Definition 7 and CGRW Theorem 2.23 (as in the previous review; not reopened).

## Source issues

- none

## For the human reviewers

- **Scope.** 3.4, the equality case of 3.3 and the multiplicity statement of 1.4 carry no source locator ("Proved here"); their routes were checked by hand in the previous review, but no refereed statement of them was found in the five sources read.
- **Licence.** CGRW, the source with the largest share of locators (5 of 13), is an arXiv preprint (v1); the two classical primary sources are cited second-hand.
