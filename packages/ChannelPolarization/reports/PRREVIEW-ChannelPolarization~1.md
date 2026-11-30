# Review of ChannelPolarization (pull request #3356 at 5bfa2bb)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result was recomputed from the Lean definitions (the one-step identities and inequalities on 45 channels, the index order of 3.2 for `n = 2, 3` on asymmetric channels) and every locator was read in the two arXiv texts; all agree. There are four small corrections (two route sentences that misdescribe what the source does, one sentence of the route of 1.5 that is literally false on outputs of probability `0`, and a count in the description) and two format notes, none blocking. The human reviewers are asked about scope (information theory) and about the README's invitation to adapt lemmas from outside Lean developments.

## C01 — The argument for `d² ≤ 1 − Z²` in the route of 1.7 is not the one in Arıkan's Appendix A

In the route of 1.7 (line 186) the bound `d² ≤ 1 − Z²` is said to follow "as in Appendix A, from `|a − b| = |√a − √b| (√a + √b)` and Cauchy–Schwarz". Appendix A proves it (Lemma 3, pp. 20–21; arikan2009 lines 2367–2407) by maximising `Σ √(R_i² − δ_i²)` under the constraint `Σ δ_i = δ` with a stationarity argument; neither the factorisation nor Cauchy–Schwarz appears there. An implementer who opens the source to follow the route finds a different proof. The README's argument is correct as written (`Σ (√a − √b)²/2 = 1 − Z`, `Σ (√a + √b)²/2 = 1 + Z`), so the repair is to drop "as in Appendix A" there, or to say "Lemma 3 of Appendix A states this bound; a direct route is …".

## C02 — The route of 2.3 takes from the source an equality whose proof there uses 2.5, and 2.5 needs 2.3

The route of 2.3 (line 275) says "the source gives `liminf P(Z_n ≤ t_n) = I(W)/log 2`". In Arıkan–Telatar that equality (11) is obtained from Theorem 3, eq. (15), p. 3, which gives `liminf P(Z_n ≤ 2^(−2^(nβ))) ≥ P(Z_∞ = 0)`, together with `P(Z_∞ = 0) = I(W)`, and the latter is derived on p. 2 from their (1), which includes `I + Z ≥ 1` (arikantelatar2009 lines 103–108). Here `I + Z ≥ 1` is 2.5, whose route uses 2.3. The README's own route is not circular, because 2.2 obtains `P(Z_∞ = 0) = I(W)/log 2` from 1.7 alone; but the sentence as written points the implementer at (11) as a black box. Naming the input would settle it: "Theorem 3, (15), gives `liminf P(Z_n ≤ t_n) ≥ P(Z_∞ = 0)` when `0 < Z(W) < 1` (the cases `Z(W) ∈ {0, 1}` are immediate), and `P(Z_∞ = 0) = I(W)/log 2` by the route of 2.2".

## C03 — In the route of 1.5, "only pairs of erasures are erasures of `W⁺`" fails for outputs of probability `0`

Line 151. With the definition of 1.1, an output that no input produces is an erasure. For `bec (1/2)`, take `y₁ = y₂ = 0` (both seen under input `0` only, so neither is an erasure) and `u₁ = 1`: then `W⁺(((0, 0), 1) | 0) = W(0|1) W(0|0)/2 = 0` and `W⁺(((0, 0), 1) | 1) = W(0|0) W(0|1)/2 = 0`, so this output is an erasure of `W⁺` although `(y₁, y₂)` is not a pair of erasures. The total `ε²` is unaffected. The qualifier "(plus pairs of probability `0`)" stands on the `W⁻` sentence (line 148), where it is not needed (a pair with no erased coordinate has exactly one positive row entry), and is missing here. Repair: "the erasures of `W⁺` of positive probability are those with both `y₁` and `y₂` erased".

## C04 — The description counts 19 definitions; the file has 20

The description says "its 12 theorems are `sorry`, and its 19 definitions have real bodies" and then lists twenty names: the nine copied ones, `symmetricCapacity`, `bhattacharyya`, `polarMinus`, `polarPlus`, `IsBinaryErasure`, `BinaryInputChannel` with `step` and `along`, `polarEncode`, `synthesizedChannel`, `signsOfIndex`. `TauCetiRoadmap/ChannelPolarization/Suggested.lean` declares these twenty (18 `def`s and 2 structures). Write "20 definitions".

## N01 — Two phrases in the README are not timeless

"It is not Dover-era mathematics" (Summary, line 4) uses a term the README does not define and that describes a selection process, not the mathematics; "the results date from 2009" already says it. "(listed in the pull request)" (Prior formalization, line 460) points a reader of the merged README at a pull request; list the repositories searched in the README or drop the parenthesis.

## N02 — The parenthesis on Arıkan–Telatar Theorem 1 in 3.3 attributes an averaging the theorem does not state

Line 401: Theorem 1 (p. 2) bounds `P_e(N, R)`, defined there as the best achievable block error probability under successive cancellation decoding; the averaging over frozen bits is Arıkan's Proposition 2, (13), cited next. Would read correctly as "(for `I(W) > 0`; best block error probability under successive cancellation decoding `o(2^(−N^β))`)".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `polarMinus`, `polarPlus`, `IsBinaryErasure` | Against Arıkan (19), (20), p. 6, and BEC definition p. 1; four-output channel `(2/3,0,1/3,0)`, `(0,2/3,1/3,0)` | Formulas identical; erasures are outputs 2, 3 with mass `1/3 + 0 = 1/3` | holds | none |
| 1.1 `bhattacharyya` | BSC crossover `1/4` | `2√(3/16) = 0.8660254 = √3/2` | holds | none |
| 1.2 `I(W⁻) + I(W⁺) = 2 I(W)` | BSC(1/4), Z-channel, bec(1/2), useless, noiseless, 40 random 3-output channels | Max deviation `< 1e-12`; BSC: `I = 0.1308120 = (3/4) log 3 − log 2`, `I(W⁺) = 0.2300401 = (9/8) log 3 − (5/8) log 5` | holds | none |
| 1.3 `I(W⁻) ≤ I(W) ≤ I(W⁺)` | Same 45 channels; equality cases useless (`0,0,0`) and noiseless (`log 2` thrice) | No violation; BSC example reduces to `3125 < 6912` | holds | none |
| 1.4 `Z(W⁺) = Z²`, `Z ≤ Z(W⁻) ≤ 2Z − Z²` | Same 45; BSC(1/4); bec(1/2) | BSC: `Z(W⁻) = 0.9682458 = √15/4`, bounds `0.8660 < 0.9682 < 0.9821`; bec: `3/4 = 2·(1/2) − 1/4` equality | holds | none |
| 1.5 erasure closure | General `ε`: non-erased pair mass `(1−ε)²/2 + (1−ε)²/2`; `W⁺` mass `Σ_{u₁} ε·ε/2`; bec(1/2); `ε = 1/3` | `1 − (1−ε)² = 2ε − ε²`; `ε²`; `3/4, 1/4`; `5/9, 1/9` | holds | C03 (route sentence) |
| 1.6 `I = (1 − ε) log 2`, `Z = ε` | bec(1/2), bec 0, bec 1, four-output `ε = 1/3` | `Z = 1/2, 0, 1, 1/3`; `I = (1/2) log 2, log 2, 0, (2/3) log 2` | holds | none |
| 1.7 `log (2/(1+Z)) ≤ I ≤ log 2 · √(1 − Z²)` | Same 45; BSC(1/4) | BSC: `0.0693 ≤ 0.1308 ≤ 0.3466`; `4096 ≤ 2619 + 1512√3 ≈ 5237.9`; `27 ≤ 64`; route: `Σ(√a−√b)²/2 = 1−Z` | holds | C01 (attribution) |
| 2.2 polarization | `δ = 0`: both sets empty; `δ = log 2`, bec(1/2): first fraction `1`; bec(1/2), `n = 2` | Fractions `0, 0` vs limits summing to `1`; `1 ≠ 1/2`; average of `I(W_s)` is `(1/2) log 2` | hypotheses needed; holds | none |
| 2.3 rate | `β = 0`: threshold `2^(−1) = 1/2`; `β < 0`: `2^(nβ) → 0`, threshold `→ 1` | Limit equals `P(Z_∞ = 0)`; lower bound on `β` used only for `t_n ≤ 1/2` | holds | C02 (route input) |
| 2.4 sharpness | Noiseless channel: `Z(W_s) = 0`; `z ∈ (0,1)`: `2^(−2^(nβ)) ≤ z^(2^k)` iff `k + log₂ log₂(1/z) ≤ nβ` | Fraction `0` without `I < log 2`; binomial mean `n/2 < nβ` | hypothesis needed; holds | none |
| 2.5 `(1 − Z) log 2 ≤ I` | Same 45; BSC(1/4); `z = 1/2` comparison with 1.7 | BSC: `0.0929 < 0.1308`; `2²³ = 8388608 < 27⁵ = 14348907`; `log(4/3) = 0.288 < 0.347` | holds | none |
| 3.1 `polarEncode`, `signsOfIndex` | `n = 1`: `(1,0), (0,1)`; `n = 2`: `(0,0,0,1)`, `(1,0,0,0)`; `signsOfIndex 3 6` | `(1,0), (1,1)`; `(1,1,1,1)`, `(1,0,0,0)`; `[true, true, false]`; `F^{⊗n}_{ij} = 1` iff `i &&& j = j` | holds | none |
| 3.2 synthesized channels | From the definition: Z-channel `n = 2, 3`; random 3-output `n = 2`; bec(1/2) `n = 2`; both digit orders | Z-channel `n = 3`, `i = 1`: `Z = 0.983654` (MSB first `0.983654`, LSB first `0.933568`); bec: `15/16, 9/16, 7/16, 1/16`; all 20 indices match in `I` and `Z` | holds; order pinned | none |
| 3.3 polar coding theorem | `I(W) = 0`: `R < 0`, `A = ∅`, one message; `β < 0`; route arithmetic | `exp(N R) ≤ 1 = 2⁰`, error `0`; threshold weaker than `β = 0`; `N · 2^(−N^β') ≤ 2^(−N^β)` eventually for `β < β'` | holds | N02 (parenthesis) |
| Description, definition count | Names listed in the description against the Lean file | 20 listed, 20 declared, "19" written | off by one | C04 |

- Source locators checked against the text: 14 (Arıkan: Propositions 1, 2, 3 with (21), 4, 5, 6, 11, 16, Theorem 1, Propositions 8–10, the labelling of Section IV, Appendices A, C, D, Section V-B; Arıkan–Telatar: Theorems 1, 2, 3, eqs. (11), (12), (16)–(19)); all on the pages given.
- Library declarations opened at the pin: 14 Mathlib names of the supplier contracts, each elaborated with `#check` and found in the file the README names (for instance `Mathlib/Probability/Martingale/Convergence.lean` line 213, `Mathlib/Probability/ProductMeasure.lean` line 373, `Mathlib/Probability/Moments/Variance.lean` line 398).
- Cross-roadmap citations resolved: ChannelCoding 1.1, 1.4, 1.5, 2.1 at its open head (the nine copied definitions are textually identical; `channelMutualInformation_eq_sum` and `bec` are declared there with the hypotheses the contract states); ProbabilisticAndMetricNumberTheory §5.1a, §5.2 and MathematicalStatisticsNonparametric §1.1 on main.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; the elaborated type of each declaration was compared with its README statement, no binder lost, nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `norm_num`) on a scratch copy: 0 of 12 theorems close.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder.
- Automatic checks on this head: all passed.
- Duplication by object: no Bhattacharyya parameter, symmetric capacity, polar transform or erasure-channel class in the pinned Mathlib or Tau Ceti, nor in any roadmap on main or open, other than those the README names.

Overlap check: read ChannelCoding, RateDistortionTheory, BlahutArimotoAndAlternatingMinimization (and EntropyAndSourceCoding, DeletionCorrectingCodes, GaussianChannelsAndWaterFilling); shared objects: channels as matrices, mutual information, the product channel, codes, error probabilities and `bec`, owner ChannelCoding (this roadmap copies the definitions for statability and cites 1.1, 1.4, 1.5, 2.1); the Hellinger affinity of two measures, owner MathematicalStatisticsNonparametric §1.1 (not used here; the Bhattacharyya parameter of the two rows of a matrix channel is this roadmap's). Nothing else shared.

Source independence: 9 passages compared with 2 sources (the erasure-channel definition, the routes of 1.2, 1.4, 1.5, 1.7, 2.2, 2.4, 2.5 and the docstring of `synthesizedChannel`), none shared; the routes of 2.2 and 2.4 follow the sources' arguments in the README's own words and Mathlib terms; largest share arikan2009, 11 of 14 locator lines; contents compared with arikan2009 (Sections I–XI): independent (Layer 1 draws on Sections I and III and the Appendix, Layer 2 on Section IV and Arıkan–Telatar, Layer 3 on Sections I-C, II, V-B and VII; the source's Section II precedes its Section III, here it is in the last layer).

Research link: Layers 1–3 state Arıkan's channel polarization and polar coding theorems (Arıkan 2009) with the rate of polarization of Arıkan and Telatar (2009), the starting point of the polar-coding literature; rests on the README and on both arXiv texts as read.

## Not verifiable

- The five outside Lean developments described under "Prior formalization" (their files, declaration names, commits and licences) were not opened: they are not sources of a stated result.
- Gallager's cutoff-rate bound, to which Arıkan's Appendix A refers for (1), was not read; the README's own route for the lower bound of 1.7 was checked instead and is complete.

## Source issues

- **Misprint** in arikan2009 at Appendix D, sentence introducing Lemma 4, p. 22: the source says the parameter `Z` is a convex function of the transition probabilities; it should be concave, as inequality (88) and its use for (28) show; affects nothing.
- **Misprint** in arikantelatar2009 at Section I-B, eq. (7), p. 1, against Definition 1, eqs. (13)–(14), p. 2: the source assigns `B_n = 1` to the minus transform in (7) and to squaring (the plus transform) in (13); it should use one convention; affects nothing.

## For the human reviewers

- Scope: the subject is information theory (math.IT); both sources are refereed (IEEE Trans. Inform. Theory 55 (2009); Proc. IEEE ISIT 2009). Whether coding-theoretic results of this kind are within the project's scope is yours to decide.
- Licence: the README (lines 498–500) says an implementer may adapt lemmas from cslib-frontier (stated Apache-2.0) and from the repository `lemma` (no licence stated in the README); these repositories were not opened in this review.
- Supplier: ChannelCoding is still an open pull request (#2799) by the same author; this roadmap copies nine of its definitions verbatim and must merge after it.
