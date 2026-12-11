# Review of ArithmeticDirichletSeriesPartII (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review: since `7633b39` the folder gained only the generated `STATUS.md` and `PROGRESS.md`, which arrived with a merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the previous review accepted them. Accepted, with no finding. The merge also moved the pinned Tau Ceti, and one declaration the README cites in §2.2a has a new name at the new pin: one small correction. One format note is carried from the previous review. Neither blocks, and nothing is left for a human to decide.

## C01 — The Abel inequality that §2.2a cites is `TauCeti.sum_range_smul_le_sum_range_smul` at the pin; `TauCeti.sum_range_mul_le_sum_range_mul` no longer exists

A reader who searches the pinned Tau Ceti for the name in step 1 of the proof sketch of §2.2a (line 748), in its *Needs:* line (line 790) and in the *From Tau Ceti* bullet (line 1548) finds nothing. The merge of `main` moved the Tau Ceti pin from `2fd255d` to `f98bd9c`. At the old pin `TauCeti/Algebra/Order/BigOperators/Sum/ByParts.lean` declared `sum_range_mul_le_sum_range_mul`; at the new pin the same file states the comparison for a module, `∑_{i<N} w i • f i ≤ ∑_{i<N} w i • g i` when the partial sums of `f` are dominated by those of `g` and `w` is antitone with `0 ≤ w (N − 1)`, under the name `sum_range_smul_le_sum_range_smul`, and `TauCeti/NumberTheory/LSeries/WienerIkehara/Approximation.lean` uses it under that name. The mathematics of §2.2a is unaffected (the real case is the module `ℝ` over itself).

Replace the name by `TauCeti.sum_range_smul_le_sum_range_smul` in the three places. The other 24 `TauCeti.*` names of the README are present at the new pin.

## N01 — The *From Mathlib* bullet on `LSeries_eq_mul_integral` can be read as giving all three lemmas a summability hypothesis

Lines 1496–1497 read "assuming `LSeriesSummable f s` (absolute convergence) and partial sums of `f` that are `O(n^r)`, or partial sums of `‖f‖`, or …". Only `LSeries_eq_mul_integral` (`Mathlib/NumberTheory/LSeries/SumCoeff.lean`) takes `LSeriesSummable`; `LSeries_eq_mul_integral'` and `LSeries_eq_mul_integral_of_nonneg` derive it from the bound. "Assuming either `LSeriesSummable f s` and partial sums of `f` that are `O(n^r)`, or partial sums of `‖f‖` (or of a nonnegative real `f`) that are `O(n^r)`" would remove the ambiguity.

## Previous findings

- The previous review had no finding and no small correction.
- N01 — not repaired: the bullet at lines 1494–1499 reads as before ("assuming `LSeriesSummable f s` (absolute convergence) and partial sums of `f` that are `O(n^r)`, or partial sums of `‖f‖`, or of a nonnegative real `f`"). Carried above as N01; it does not block.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Abel's inequality cited in §2.2a (C01), as stated at the pin | `w = (2, 1)`, `f = (0, 2)`, `g = (1, 1)`; then `w = (1, 2)` | partial sums `0, 2 ≤ 1, 2`; `∑ w f = 2 ≤ 3 = ∑ w g`. Non-antitone `w`: `4 > 3`, hypothesis fails | holds; antitone needed |
| §2.2a step 1 with that inequality | `‖f n‖ = 1`, `C = 1`, `σ = 2`, `N = 3` | `∑ ‖f n‖ n^(−2) = 1 + 1/4 + 1/9 = 49/36 ≤ C ∑ n^(−2) = 49/36` | holds (equality) |
| §5.2 dyadic count ratio, cited by `STATUS.md` ("along `c · 2^j` tends to `2^(m+1)/c`") | `2^m ≤ c < 2^(m+1)`; `c = 1`, `c = 3/2` | `S(c 2^j) = 2^(j+m+1) − 1`; ratio `→ 2^(m+1)/c`: `2` for `c = 1`, `4/3` for `c = 3/2` | holds; no limit |
| §4.1 bridge, cited by `STATUS.md` (`S_c(eᵗ)` has transform `F(s)/s`) | `c = δ₁`, `s = 1` | `S_c(eᵗ) = 1` on `t ≥ 0`: `∫₀^∞ e^(−t) dt = 1`; `F(1)/1 = 1` | holds |

The rows for the untouched statements stand as in the previous review, of `7633b39`.

- Change since `7633b39`: 59 added lines, all in `STATUS.md` (38) and `PROGRESS.md` (21), both generated and identical to the files on `main`; `README.md`, `Suggested.lean` and `metadata.toml` unchanged. Against the merge base the folder's change is as before: 160 insertions and 15 deletions, 6 layers kept, no heading or declaration removed, §§0.1b and 4.1a and `hasLaplace_landau` added.
- Pull request text: unchanged claims about this roadmap ("§4.1a, at a point of absolute convergence, is derived from its §4.1"; the new §0.1b with `hasLaplace_landau`) agree with the head; no section, headline, declaration or supplier of this roadmap is removed.
- Source locators: none in changed passages; the seeded sample falls in untouched text and was not re-read.
- Library declarations opened at the new pin: `TauCeti/Algebra/Order/BigOperators/Sum/ByParts.lean` (`sum_range_smul_le_sum_range_smul`, `sum_range_mul_le_sum_range_of_sum_le`, `sum_range_mul_le_sum_range_of_sum_eq`, `abs_sum_Ioc_mul_le`), `TauCeti/NumberTheory/LSeries/WienerIkehara/Approximation.lean` (its use of the renamed lemma); all 25 `TauCeti.*` names of the README searched at the pin, 24 present.
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no citation table; no citation of the README is unresolved on main or at the open heads.
- Elaboration at the new pins: `lake env lean` of `Suggested.lean` gives 20 `sorry` warnings and nothing else; no `set_option`; imports `Mathlib` and `TauCeti.Order.Northcott.Basic`.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no upward line and no cycle. The worker's automatic checks all passed at this head.
- Overlap check: read AnalyticNumberTheoryPartIII, ProbabilisticAndMetricNumberTheoryPartII, PositivityOfDirichletSeriesWithKernels, TauberianBoundaryConvergence as in the previous review (the README is unchanged); nothing shared. One other open pull request changes this folder (metadata only) and merges cleanly with this head; the ids two pull requests both add lie in other folders of this pull request and are for their reviews.

Source independence: changed passages only; the two changed files are generated status text with no source locator, so no passage was compared this round (the earlier full review compared 6 passages with 2 sources, none shared); largest share delange1954, about 24 of 116 locators; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: Delange's Tauberian theorem for poles of integer order (Delange 1954) underlies counts with higher-order poles, such as Wood 2019 and Gamburd–Magee–Ronan 2019. §0.1b is Landau's 1905 theorem, which Montgomery–Vaughan 2007, Lemma 15.1, apply to one-sided bounds for prime sums. Rests on the README's statement of purpose and on landau1905 as read in an earlier review.

## Not verifiable

- Montgomery–Vaughan (2007), chapter 15, Lemma 15.1 (§0.1b): no legal open copy; cited by its locator alone. The statement of §0.1b is supported by Landau (1905) independently.

## Source issues

- none

## For the human reviewers

- none
