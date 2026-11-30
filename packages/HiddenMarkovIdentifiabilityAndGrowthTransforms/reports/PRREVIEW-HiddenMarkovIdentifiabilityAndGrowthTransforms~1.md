# Review of HiddenMarkovIdentifiabilityAndGrowthTransforms (pull request #3305 at 90a2568)

**Verdict:** accepted

**Summary.** Accepted: no finding. All ten theorems were re-derived by hand and tested in exact arithmetic on the Lean definitions (zero parameters, likelihood `0`, unnormalized densities, `n = 0`), every number in the Checks was recomputed, and the readable locators (Rabiner, Anandkumar–Hsu–Kakade, Allman–Matias–Rhodes, Faigle–Schönhuth, Zubia–Jansen) agree with the texts. There is one small correction (a step missing in the equality case of the route of 1.1) and two format notes, none blocking. Baum–Sell 1968, the source of five of the fourteen locators, could not be read; that and four other points are left to the human reviewers.

## C01 — The equality case in the route of 1.1 uses that the `x_k` with `w_k > 0` sum to `1` before it has been shown

An implementer following the route gets stuck at "summing, `x_j = w_j / W`" (README line 100). The equality case of Jensen's inequality gives only that the ratios `x_j W / w_j` have a common value `c` on the coordinates with `w_j > 0`; summing gives `c = ∑_{w_k > 0} x_k`, which is `≤ 1`, not `1`. The next sentence (line 101) then justifies `x_j = 0` where `w_j = 0` "because the `x_k` with `w_k > 0` already sum to `1`", which is the same unproved fact.

The fact is true and comes from the second inequality hidden in Gibbs' inequality as stated on lines 94–96: Jensen bounds `∑ (w_j / W) log (x_j W / w_j)` by `log ∑_{w_j > 0} x_j`, and this is `≤ log 1 = 0`. Equality in the block forces both steps to be equalities, so `∑_{w_j > 0} x_j = 1`, hence `c = 1` and `x_j = 0` where `w_j = 0`. Adding that clause before "summing" closes the route; the statement of 1.1 is unaffected (tested below).

## N01 — The file given for `ENNReal.toReal_sum` is a deprecated shim at the pin

In the Mathlib contracts (README line 542) the declaration is placed in `Mathlib/Data/ENNReal/BigOperators.lean`; at the pinned Mathlib that file only re-exports `Mathlib/Basic/ENNReal/BigOperators.lean`, where `toReal_sum` is at line 113.

## N02 — One sentence of the related-work paragraph is tied to a date

"Tau Ceti's main branch, after the pinned version, has the model and its joint density" (README lines 521–523) is true today (the folder `TauCeti/Probability/HiddenMarkovModel` is absent at the pin and present on Tau Ceti's main branch) but will read wrongly after the next pin change. It would be timeless as "Tau Ceti's `TauCeti/Probability/HiddenMarkovModel/Basic.lean` realises HiddenMarkovModels 1.1".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `eval_le_eval_growthTransform` | `x₁ + x₂²` at `(3/5, 2/5)`; `P = 0`; `P = x₁` with a second block; `−x₁x₂² + x₁²x₂²/2` at `(3/4, 1/4)` | transform `(15/23, 8/23)`, `19/25 → 409/529`; `(1/2,1/2)` fixed, `P = 3/4`; negative control `(1/6, 5/6)`, `−15/512 → −275/2592` | true; hypothesis needed | C01 (route only) |
| 1.2 `growthTransform_eq_self_iff` | `x₁ + 2x₂` at `(1,0)`; `x₁ − x₂` at `(1/2,1/2)`; `x₁ + x₂` at `(1,1)`; empty `σ` | fixed with derivative `1` along `(−1,1)`; block total `0`, derivative `−2`; transform `(1/2,1/2)` with constant gradient | true; each hypothesis needed | none |
| `growthTransform`, `blockTotal`, `ProdSimplex` (definitions) | block of total `0`; wrong variant: bare quotient | kept block stays in simplex; quotient gives `0/0 = 0`, block sum `0 ≠ 1` | determined | none |
| 2.1 `params_mul_pderiv_likelihoodPoly` | `E` along `(a,a,b)`; 400 random models, 1–3 states, 1–3 symbols, `n ≤ 3`, 45 with likelihood `0`, densities not summing to `1` | `L = 15/128`; partials `(3/16, 3/64)`, `(21/128, 15/64; 3/64, 7/128)`, `(31/128, 3/16; 27/128, 3/32)`; `63/512 = 15/128 · 21/20`; identity exact in all 400 | true | none |
| `likelihoodPoly` (definition) | elaborated body | emission index is `y (↑t + 1)`, transition `(x t.castSucc, x t.succ)`; matches `jointDensity` | intended object | none |
| 2.2 `isBaumWelchStep_iff_growthTransform` | `E`; 400 random pairs `M, M'` and `M'` built from the transform; `n = 0`; likelihood `0` | transform `(4/5,1/5)`, `(21/31,10/31)`, `(2/9,7/9)`, `(31/39,8/39)`, `(3/7,4/7)`; block totals `15/128, 93/512, 27/512, 117/512, 63/512`; both sides agree in all 800 | true | none |
| 2.3 `isBaumWelchStep_self_iff_critical` | uniform model along `(a,b)` and `(a,a)`; one state with `pure a` | partials `1/4, 1/8, 1/4` constant, own update; `(a,a)`: emission partials `(1/2, 0)`, not own update; boundary: own update, partials `(1, 0)` | true; positivity needed | none |
| 3.1 `expectedHamming_eq` | three-state model, `n = 1`; likelihood-`0` model; 400 random models, all decodings | smoothing `(3/7,4/7,0)`, `(3/7,2/7,2/7)`; losses `(1,0) ↦ 1`, `(0,0) ↦ 8/7`; likelihood `0`: left `0`, right `1` | true; hypothesis needed | none |
| 3.2 `isLeast_expectedHamming_iff` | same 400 models by brute force over all decodings, ties, likelihood `0` | minimizer set equals the pointwise-argmax set every time; nine values `1, 8/7, 8/7, 8/7, 9/7, 9/7, 11/7, 12/7, 12/7`; Viterbi path `(0,0)`, density `3/7` | true, both directions | none |
| 4.1 `rank_hankel_le` | `E` on words of length `≤ 3`; a split three-state model; 300 random models | `E`: minor `(1, 1/2; 1/2, 9/32)`, determinant `1/32`, rank `2`; split model rank `2 < 3`; rank `≤ card S` in all 300, maximum `3` | true | none |
| 4.2 `likelihood_eq_of_forall_le` | `r = r' = 1` (bound `0`, no junk from `−`); `r = 1, r' = 2`; state splitting | dimension count: `r + r'` nested spaces of dimension between `1` and `r + r' − 1`; `P(a)`: `1/2 = 1/2`, `P(aa)`: `1/4 ≠ 1/2`; split model equal at horizons `0–5` | true | none |
| 4.3 `exists_perm_of_likelihood_two_eq` | all 3125 two-state, two-symbol models on the quarter grid; three dropped-hypothesis pairs; swap of `E` | 2400 coincidences of three-observation laws under the hypotheses, all relabellings, 0 violations; each negative pair has equal laws (all `1/8`; `a,a,a` with probability `1`) | true; each hypothesis needed | none |
| `wordProb`, `expectedHamming` (definitions) | empty word; padding; wrong variant: per-time quotient | `wordProb [] = 1 = ∑ init`; value depends on `y 0 … y n` only; single quotient gives `0` at likelihood `0` | determined | none |
| Copied definitions | text of the eleven declarations against `TauCetiRoadmap/HiddenMarkovModels/Suggested.lean` on main | all eleven identical | verbatim | none |

- Source locators checked against the text: 9 of 14 (Rabiner 1989, its text lines 485–487, 490–514, 518–527; Anandkumar–Hsu–Kakade v3 lines 339–340, 493–523; Allman–Matias–Rhodes lines 590–664; Faigle–Schönhuth lines 127–159; Zubia–Jansen lines 304–309). The remaining 5 are Baum–Sell 1968.
- Library declarations opened at the pin: 16, all present (`MvPolynomial.as_sum` `Algebra/MvPolynomial/Basic.lean:965`, `pderiv_monomial` `PDeriv.lean:69`, `eval_eq` `Eval.lean:259`, `ConcaveOn.le_map_sum` `Analysis/Convex/Jensen.lean:72`, `StrictConcaveOn.map_sum_eq_iff` same file, `strictConcaveOn_log_Ioi` `SpecificFunctions/Basic.lean:66`, `Matrix.rank_mul_le_left` `Rank.lean:181`, `rank_mul_le_right` `:186`, `rank_le_card_width` `:173`, `rank_eq_finrank_span_row` `:577`, `exists_mulVec_eq_zero_iff` `ToLinearEquiv.lean:160`, `det_mul` `Determinant/Basic.lean:141`, `toReal_sum` (N01), `Submodule.finrank_mono`, `Submodule.eq_of_le_of_finrank_eq`, `Module.finrank_fintype_fun_eq_card`). No hidden Markov, growth-transform or word-Hankel declaration exists in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: HiddenMarkovModels 1.1, 2.1 (`forward_eq_tsum`, `Suggested.lean` line 151), 3.1, 3.2, 5.1, 5.2, 5.3 and its Checks (the counts `21/20`, `31/20`, the update of `E`, `15/128`); MathematicalStatisticsSemiparametric Layer 7 (7.2, 7.3). All on main, all say what is cited.
- Elaboration: `lake env lean` on `Suggested.lean`, ten `sorry` warnings and nothing else. `#check`-level reading of the 31 elaborated types against the README: two definitions (`paramBlock`, `likelihoodPoly`) do not carry `[MeasurableSpace Y]`, which their statements do not need; no hypothesis lost; nothing changed.
- One-tactic probe (`simp`, `rfl`, `simp` with the definitions unfolded, `aesop`, `exact?`): none of the ten theorems closes. No padding.
- Headline theorems: the ten of 1.1–4.3; all stated in `Suggested.lean`; none unstatable.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Pull request text read against the head: counts (10 theorems, 11 copied and 10 own definitions), suppliers and boundaries agree with the files.

Overlap check: read HiddenMarkovModels, MathematicalStatisticsSemiparametric, EvidenceLowerBound, DiscriminantAnalysisAndLogisticRegression; the model, forward and backward variables, smoothing laws, counts and `IsBaumWelchStep` are owned by HiddenMarkovModels (copied here only to make the statements elaborate, cited by section); the EM algorithm with its stationarity for positive densities is owned by MathematicalStatisticsSemiparametric Layer 7, and Layer 2 here is the finite polynomial case with the converse; nothing shared with the other two. A search of every open roadmap head and of main for growth transforms, posterior decoding, Hankel matrices of word probabilities and hidden Markov identifiability found no other owner.

Source independence: 11 passages compared with 5 sources, none shared (longest common run 6 words, with Rabiner 1989, its text line 486); largest share Baum–Sell 1968, 5 of 14 locators; contents not compared with Baum–Sell 1968, whose text and table of contents could not be read; the four layers treat four subjects with five other sources, so no single table of contents can be followed.

Research link: Layers 1–2 are the growth-transform theory of Baum–Eagon 1967 and Baum–Sell 1968 behind Baum–Welch; Layer 4 states the equivalence bound of Paz 1971 and a deterministic form of the three-observation identifiability used by Anandkumar–Hsu–Kakade 2012 and Allman–Matias–Rhodes 2009, the hypothesis of maximum-likelihood consistency; rests on the README and the texts read.

## Not verifiable

- Baum and Sell 1968 (Theorem 9, p. 224; p. 217; p. 219; §3): the DOI resolves to msp.org, which the sources service does not read, and no restatement is cached. The five locators in 1.1, 1.2, 2.2 and 2.3 were not checked; the statements they accompany are proved in the README and were verified independently.
- Baum and Eagon 1967 and Paz 1971: not opened; the README cites them only through Baum–Sell, Allman–Matias–Rhodes (its text line 629, which gives Chapter 1, Corollary 3.4) and Zubia–Jansen.
- The outside Lean repositories named in the related-work paragraph were not opened.

## Source issues

- none

## For the human reviewers

- **Scope (title).** The README opens "This roadmap continues the theory of hidden Markov models … of the roadmap HiddenMarkovModels" (line 3), yet the folder is not named as a Part II; HiddenMarkovModels lists identifiability as out of scope (its README line 1013).
- **Not tested.** Baum–Sell 1968 has the largest share of the locators (5 of 14); its text and contents could not be read, so wording and arrangement were not compared with it.
- **Licence.** README lines 508–514 say `facebookresearch/atlas-lean` (`PosteriorDecoding.lean`) proves 3.1 in complementary form and one direction of 3.2; the repository was not opened here, so its licence and the independence of `expectedHamming` rest on the README.
- **Scope (source).** Zubia–Jansen, arXiv:2610.09104, is an unrefereed 2026 preprint; it is used only to attribute the bound of 4.2 to Paz 1971, a book not opened.
- **Library.** Tau Ceti's main branch already has `TauCeti/Probability/HiddenMarkovModel/Basic.lean` (absent at the pin); after a pin change the eleven copied definitions in `Suggested.lean` would stand beside a library model.
