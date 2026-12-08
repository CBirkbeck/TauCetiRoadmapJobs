# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 5d484a7)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the README credits three declarations and two library modules of `GraphSpectra` that exist nowhere, so the two Layer 1 "checks" it calls supplied are in fact supplied by nobody (one is this roadmap's own target, the other is a Mathlib lemma). Every stated identity, inequality and limit was recomputed and is true as written, and the file elaborates with `sorry` as its only warning. There are four small corrections and four format notes, none blocking. Two questions are left for the human reviewers: the scope (the headline constant appears in no refereed source) and the relation to an existing public formalisation of the same results.

## R01 (P2) — Sections 1.2, 1.3, the Summary and the scope section credit `GraphSpectra` with declarations and modules that do not exist

An implementer reading "Check (supplied by `GraphSpectra` §2.6 …)" in 1.2 (line 19) and "supplied by `GraphSpectra` §3.4, `SimpleGraph.largestEigenvalue_pathGraph_four`" in 1.3 (lines 25–26) concludes there is nothing to prove here and looks for the supplier's lemma; there is none.

What I found. `GraphSpectra` on main has, for the path, exactly one adjacency target: `adjSpectrum_pathGraph` in 2.6, the multiset `2cos(πj/(n + 1))`, `j = 1, …, n`. It states no sine-eigenvector lemma (2.6 only says the spectra come "from explicit eigenvectors"), and its 3.4 has no statement about the largest eigenvalue of a path, at `n = 4` or in general: the nearest is `IsTree.le_largestEigenvalue` (a tree on `n` vertices has `θ₁ ≥ 2cos(π/(n+1))`). The names `largestEigenvalue_pathGraph` (Summary, line 3; scope, line 75) and `SimpleGraph.largestEigenvalue_pathGraph_four` occur in no roadmap on main, no open roadmap and neither pinned library. The scope section's "sit in `GraphSpectra` (`TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum` and `LapSpectrum` …)" names two modules the pinned Tau Ceti does not have: it has `TauCeti/Combinatorics/SimpleGraph/PathGraph.lean` only, with no spectrum in it; `adjSpectrum_pathGraph` is a `sorry`'d target of the `GraphSpectra` roadmap, not a library declaration.

The smallest repair. In 1.2, say that the eigenvector equation is this roadmap's own target (it is: the Lean file states it with `sorry`, and nothing else states it), keep the Brouwer–Haemers locator (§1.4.4, p. 9, which I confirmed), and cite `GraphSpectra` 2.6 `adjSpectrum_pathGraph` only as the consumer of such eigenvectors or drop the supplier line. In 1.3, replace the supplier by Mathlib's `Real.cos_pi_div_five` (`cos (π / 5) = (1 + √5) / 4`, in `Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`), from which the identity follows in one rewrite. In the Summary and the scope bullet, cite `GraphSpectra` 2.6 (`adjSpectrum_pathGraph`) alone, as a roadmap target, and delete the two module names and `largestEigenvalue_pathGraph`.

## C01 — The decimal value of `C_N(4)²` in 3.2 is wrong in its last two digits

Section 3.2 (line 55) gives `(99 - 42√5) / 5 ≈ 1.01699`. The value is `1.0170289890…` (`42√5 = 93.914855…`), so it rounds to `1.01703`; the pull request's description has it right (`1.017028989`). Replace `1.01699` by `1.01703`.

## C02 — The README says it "introduces" `C_N(d)` and never says which ratio it is; the closed form and the Layer 3 results are those of the physlib files the README already cites

A reader cannot tell from the Conventions (line 9, "This roadmap introduces `CoherenceConstant d`") or the Summary ("the dimensionless ratio `C_N(d)`") what `C_N(d)` is a ratio of. In `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/UncertaintyRatio.lean` defines `uncertaintyRatio = √(Var H · Var X) / |a t cos (π / (N + 1))|` in the maximal current state, and `LongChainLimit.lean` gives its square the closed form `uncertaintyRatioSqForm n`, with `n = N + 1`; substituting `π² sinc²(π/n) = n² sin²(π/n)` and `n = d + 1` gives exactly `CoherenceConstantSq d`. The four results of 3.1–3.3 are there as `uncertaintyRatio_eq_one_iff`, `uncertaintyRatioSqForm_strictMonoOn` (on `n ≥ 5`), `tendsto_uncertaintyRatioSqForm` / `tendsto_uncertaintyRatio` and `one_lt_sqrt_pi_sq_div_three_sub_two`.

Say in the Conventions that `C_N(d)` is the energy–position uncertainty ratio of the maximal current state of the `d`-site chain, given here by its closed form, and add those files to the physlib bullet of the scope section and to the references as the prior formalisation. The statements stay targets here: they are on Mathlib carriers, and physlib is not a dependency.

## C03 — Twelve of the twenty theorems in `Suggested.lean` ask an implementer for nothing

The three symmetry statements of 1.1 are already proved in the file in one line each from `SimpleGraph.isHermitian_adjMatrix`, `Matrix.IsHermitian.smul` and `Matrix.isHermitian_diagonal`. On a scratch copy, 1.3 closes by rewriting with `Real.cos_pi_div_five` and `ring`; 2.1 by unfolding, `abs_mul`, `abs_of_pos` and `field_simp`; 2.3 by unfolding, `norm_num` and `ring`; `deltaInf_pos` by `Real.lt_sqrt` and `nlinarith [Real.pi_gt_three]`; 2.2 from `Real.cos_pos_of_mem_Ioo` and `positivity`. Section 2.4 is the definition of `tau_step` rearranged (`ħ / (2 · 1/(2|t|c)) = ħ|t|c`), a statement about free real scalars; calling it the Mandelstam–Tamm identity is also loose, since Mandelstam and Tamm's relation is an inequality between an energy spread and a time. `CoherenceConstantSq_two`, `_three` and `geometricGap_four_pos` evaluate one formula at one point.

These are the README's Checks, not its headline theorems. The smallest repair is to mark them in their docstrings as sanity checks of the definitions, or to keep them in the README as Checks and leave in the Lean file the statements that carry the content: the eigenvector equation of 1.2, the variance bridge, the saturation equivalence, the strict monotonicity, the limit, and the two bounds of Layer 4 (with `CoherenceConstantSq_four_eq` if the closed value at `d = 4` is wanted as a witness).

## C04 — The description uses labels a reader cannot resolve, and repeats a name that does not exist

"**F01 repaired:**", "**F02 repaired:**" and "**F03:**" refer to a list of findings that is not in the pull request; drop the labels and keep the content. In the Layer 1 bullet, "(`adjSpectrum_pathGraph`, `largestEigenvalue_pathGraph`)" should read "(`adjSpectrum_pathGraph`)", and "§2.6, §3.4" should read "§2.6" (see R01).

## N01 — Issue and pull-request numbers in the scope section

The "Consumers" bullet (line 77) cites `TauCeti#54296`, `TauCeti#54100` and `TauCetiRoadmap#4632`. Name the roadmap (`TightBindingAlphaModel`, its 1.1) and say in words what the two library items are.

## N02 — Line numbers of files in another repository

"`SpeedLimit.lean`, line 58" and "`VelocityBand/Basic.lean` (line 127)" (lines 8, 76, 84) are right today (`maxCurrent` and `threshold` are at those lines) and drift with the next commit there. Cite the declaration name and the file, with a commit hash if a fixed place is wanted.

## N03 — Three "Checks" are proof hints or targets

"Check (supplied by …): verify that …" in 1.2 is a theorem to prove; "*Check:* Direct closed-form evaluation …" (3.1) and "*Check:* Direct asymptotic evaluation via `Real.sinc` …" (3.3) describe a proof route and test nothing. Call the first a target and the other two proof sketches. Layers 2 to 4 carry no source locator and no *Needs:* line; Ashcroft–Mermin and Mandelstam–Tamm are in the references but cited by no target.

## N04 — A consequence the prose states has no name, and three names are not in library style

"`1 < C² < π²/3 − 2` for every `d ≥ 4`" (3.2) is the form the consumer `TightBindingAlphaModel` 1.1 uses (`0 < CM d` for `d ≥ 4`); it could be a named statement. `tau_step`, `Nreal` and `CoherenceConstantSq` would be `tauStep`, `nReal` (or simply `(d : ℝ) + 1`) and `coherenceConstantSq` under Mathlib's naming of definitions.

## Questions for the author

- Is the factor `4 (d − 1) sin²θ / (N cos²θ)` in the variance bridge of 3.1 meant to be `Var H / (t cos θ)²` in the maximal current state, so that the bridge is half of `C² = Var H · Var X / (a t cos θ)²`? I could not check this against the roadmap, because it defines neither that state (it is complex, and the README's `ℓ²` is real) nor the energy variance in it. If that identity is the headline, the README should say so and say what it lacks to state it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 symmetry of `openChainAdj`, `openHamiltonian`, `positionOp` | `N = 0, 1`; `t = 0`; `a = 0` | adjacency symmetric; real scalar multiple; diagonal. All three proved in the file | true | C03 |
| 1.2 `openHamiltonian_mulVec_pathSinVec` | `N = 0`; `j = 0`; `j = N + 1`; `j > N + 1`; `N = 2, j = 1` | boundary terms `sin 0 = 0`, `sin(πj) = 0` for every `j ∈ ℕ`; `N=2,j=1`: `A v = v`, `2cos(π/3) = 1` | true for all `N, j` | R01 (supplier) |
| 1.3 `2 cos(π/5) = φ` | — | `2·(1+√5)/4 = (1+√5)/2 = 1.6180…`; Mathlib `Real.cos_pi_div_five` | true, one rewrite | R01, C03 |
| 2.1 `a / maxCurrent = tau_step`, `0 < a` | `t = 0`; `N = 0`; `N = 1`; `a < 0` | `t=0`: `a/0 = 0 = 1/0`; `N=0`: both `−1/(2|t|)`; `N=1`: both `0`; `a<0`: sides differ in sign, so `0 < a` (or `a ≠ 0` with `|a|`) is needed | true | C03 |
| 2.2 `0 < tau_step`, `t ≠ 0`, `2 ≤ N` | `N = 0, 1, 2`; `t = 0` | `N=0`: `−1/(2|t|) < 0`; `N=1`: `0`; `N=2`: `1/|t| > 0`; `t=0`: `0`. Both hypotheses needed | true | C03 |
| 2.3 `maxCurrent t a 4 = φ |a t|` | `a t = 0`; `a t = 1` | `0 = 0`; `2cos(π/5) = 1.6180 = φ` | true | C03 |
| 2.4 `ħ/(2 τ_step) = ħ |t| cos(π/(N+1))` | `t = 0`; `N = 1`; `N = 0` | `τ = 0`: `ħ/0 = 0 = ħ·0`; `N=0`: `ħ/(2·(−1/(2|t|))) = −ħ|t| = ħ|t|cos π` | true by unfolding | C03 |
| 3.1 `C²(2) = 1`, `C²(3) = 1` | exact | `d=2`: `(8/3)(11/8 − 1) = 1`; `d=3`: `2·(3·½ − 1) = 1` | true | C03 |
| 3.1 `C²(4) = (99 − 42√5)/5` | exact and numeric | `12(3−√5)/5 · (29−9√5)/16 = (396−168√5)/20`; both `1.0170289890` | true | C01 (decimal in 3.2) |
| 3.1 variance bridge, `2 ≤ d`, `a ≠ 0` | `d = 2..11` numerically; `d = 0`; `a = 0` | sides agree to `1e-14` (`d=5`: `1.037037037`); `d=2`: `Var(X/a) = 1/4`; `d=0`: LHS `2`, RHS `0`; `a=0`: RHS `0`. Hypotheses needed (`d ≥ 1` would do) | true | question |
| 3.1 `C²(d) = 1 ↔ d = 2 ∨ d = 3`, `2 ≤ d` | `d = 0, 1`; `d = 4..3000` | `C²(0) = 2`, `C²(1) = 0` (division by `cos² = 0`); `C²(d) > 1` for `4 ≤ d ≤ 3000` | true; junk values excluded by `2 ≤ d` | none |
| 3.2 `0 < geometricGap 4`; `StrictMonoOn C² {3 ≤ d}` | `d = 3..3000` | `1, 1.01703, 1.03704, 1.05622, 1.07359, …`; no descent in 2997 steps; `C²(2) = C²(3)` so `{2 ≤ d}` would be false | true | C01, C03 |
| 3.3 limit and `0 < deltaInf` | `d = 10⁵` | `C²(10⁵) = 1.289842`, `π²/3 − 2 = 1.289868`; `√ = 1.1357 > 1` since `π² > 9` | true | C03 |
| 4.1 `connected_bounds` | `n = 1`; `k = 0`; `l1 < 0` with `n ≥ 2`; repeated eigenvalue | difference is `Σ_{j≠i0} μ_j^k c_j²`; `n=1`: `0 ≤ 0 ≤ 0`; `k=0`: equality; `l1<0`, `n≥2`: hypothesis unsatisfiable | true | none |
| 4.2 `connected_le_exp` | `k = 0`; `x = e_{i0}`; `l1 → μ` | `exp(−k log(μ/l1)) = (l1/μ)^k`; `k=0`: `‖x‖² − c² ≤ ‖x‖²`; `x = e_{i0}`: `0 ≤ 1` | true | none |
| README Summary, `maxCurrent = |a t| λ₁(P_N)` | `N = 4` | `λ₁(P₄) = 2cos(π/5) = φ` from `GraphSpectra` 2.6 | true | R01 (name cited) |

Downstream use: `TightBindingAlphaModel` 1.1, "`CM 2 = 0`, `CM 3 = 0`, `0 < CM d` for `d ≥ 4`", 4 clauses: `CoherenceConstantSq` → Conventions and `Suggested.lean`; value at 2 → 3.1; value at 3 → 3.1; `1 < C²(d)` for `d ≥ 4` → 3.2 (`StrictMonoOn` on `{3 ≤ d}`) with 3.1 at `d = 3`. All provided; the last has no name of its own (N04).

- Source locators checked against the text: 1 of 3 (Brouwer–Haemers §1.4.4, p. 9: eigenvalues `2cos(πj/(n+1))`, eigenvectors as differences `u(ζ) − u(ζ⁻¹)`, i.e. sines; f003eb44 lines 726–734).
- Outside formalisation opened: 7 physlib files on `master` (`SpeedLimit.lean` line 58 `maxCurrent`, `VelocityBand/Basic.lean` line 127 `threshold`, `MaxCurrentState/MandelstamTamm.lean`, `UncertaintyRatio.lean`, `LongChainLimit.lean`, `LongChainMonotonicity.lean`, `Saturation.lean`); the three cited places exist as cited.
- Library declarations opened at the pin: `Real.cos_pi_div_five` (Trigonometric/Basic.lean), `Real.goldenRatio` (NumberTheory/Real/GoldenRatio.lean), `Real.continuous_sinc` (Trigonometric/Sinc.lean), `Real.pi_gt_three` (Analysis/Real/Pi/Bounds.lean); Tau Ceti `Combinatorics/SimpleGraph/PathGraph.lean` (no spectrum).
- Cross-roadmap citations resolved: `GraphSpectra` 2.6 `adjSpectrum_pathGraph` exists on main; `largestEigenvalue_pathGraph`, `SimpleGraph.largestEigenvalue_pathGraph_four` and the two module names exist nowhere (R01).
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only supplier, `GraphSpectra`, is on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives 17 `sorry` warnings and nothing else. The file has no `variable` block, so no declaration can lose a binder; the 38 elaborated signatures agree with the README statements.
- Padding probe on a scratch copy: 5 of the 17 `sorry`'d statements closed in one to three tactics, 3 more are proved in the file, 3 are point evaluations (C03).
- Automatic checks: all passed; no change outside the folder; `Suggested.lean` has no `set_option` and no sorry'd data.

Overlap check: read TightBindingAlphaModel, WeisfeilerLemanAndFractionalIsomorphism, LineSystemsAndSwitching, GraphSpectra, SpectralGraphBounds; the path spectrum is owned by GraphSpectra 2.6 and cited here; `CoherenceConstantSq` is owned here and cited by TightBindingAlphaModel (which repeats the definition in its own namespace); nothing else shared.

Source independence: 6 passages compared with 2 sources (Brouwer–Haemers §1.4.4; five physlib module overviews and docstrings), none shared; largest share Brouwer–Haemers, 2 of 4 locators; contents compared with Brouwer–Haemers: independent. Ashcroft–Mermin and Mandelstam–Tamm could not be read.

Research link: none found for the headline constant `C_N(d)` in refereed literature. The README cites Mandelstam–Tamm 1945 and Ashcroft–Mermin 1976 as background only; the one prior statement of the Layer 3 results I read is the 2026 physlib formalisation. Rests on the README and those files.

## Not verifiable

- Ashcroft–Mermin, *Solid State Physics*, Ch. 10: no legal copy; cited by no target.
- Mandelstam–Tamm, J. Phys. (USSR) 9 (1945), 249–254: no legal copy; cited by no target, and 2.4 does not use its inequality.
- The items `TauCeti#54296` and `TauCeti#54100` named as consumers: not opened.
- Ownership against open pull requests was checked through the search over all open heads and the files of `TightBindingAlphaModel`; the other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- **Scope.** The Layer 3 headline results on `C_N(d)` are cited to no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/` in physlib (2026). Layers 1–2 and 4 are elementary linear algebra and trigonometry.
- **Scope.** The named consumer `TightBindingAlphaModel` (open) describes its framework ("Elemental Dimensional Uncertainty", a "boundary-bit cosmological constant") as new definitions with no external source.
- **Licence.** `maxCurrent` has the name and formula of physlib's `SpeedLimit.lean` (Apache 2.0), and `CoherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; those files' stated author has the name of this pull request's commit author.
- **Not tested.** Ashcroft–Mermin and Mandelstam–Tamm could not be read; no wording was compared with them.
