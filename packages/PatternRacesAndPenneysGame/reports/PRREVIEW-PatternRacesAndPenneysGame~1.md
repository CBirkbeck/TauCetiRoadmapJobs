# Review of PatternRacesAndPenneysGame (pull request #4378 at 5bb9ce7)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and worked example was recomputed in exact rationals (Li's system on the same 8 458 cases, the four bracket inequalities on 26 988 pairs, the margin and the reply's probability for every binary word of length 3 to 16, the length-three table) and all agree with the text; the locators into Miller's paper are right. There is one small correction and one format note, neither blocking. Left for a human: the three locators into Kang's course notes could not be read from a legal place, and the subject's standing as research mathematics.

## C01 — The last clause of the first Check of 2.1 describes its instances as "the other pattern is a suffix of `h`", and a third of them are not

A reader who takes the parenthesis (README line 150–152) as the list of cases with the other pattern at the end of the history will misread what was tested. For `h = HHTT` neither `TH` nor `HH` is a suffix of `h` (it ends in `TT`); that history tests a pattern lying inside the history (`HHT`), not at its end. And the pair `A = HHT`, `B = HH` has `B` a factor of `A`, which is a different relaxation again. The identity itself holds in all of these: I enumerated every family of one or two words of length at most 2 (the empty word, factors and suffixes of the history included), every history of length at most 3 and every `n ≤ 5` (two letters) or `n ≤ 3` (three letters), 50 484 instances with `A j` not a suffix of `h`, with no failure.

Saying what the three histories are would do: for instance "the same holds for `j` alone when the other pattern is a suffix of `h` (`h = TH`, `HH`), is a factor of `A j` (`HH`, `HHT`), or when `h` contains a pattern inside (`h = HHTT`)".

## N01 — Two Lebesgue-integral lemmas are in `Lebesgue/Add.lean`

In the supplier contracts (line 485), `MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone` and `MeasureTheory.lintegral_tsum` are both declared in `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean` at the pin; "`Lebesgue/Basic.lean` and its siblings" could name that file.

## Questions for the author

- 2.1, 2.2 and 3.1 take their locators (Lemma 2.4 and its steps, Theorem 3.1 and equation (3.1)) from D. H. Kang's course notes, which are hosted on the course page of the instructor and not on a page of their author, so I could not read them from a legal place; Li's article (Ann. Probab. 8 (1980), 1171–1176) is the primary source and Project Euclid did not serve it to me either. Do Li's own theorem and equation numbers agree with the notes', so that 3.1 could carry the locator into the published article (with the notes as a secondary pointer)? The statements themselves do not depend on the answer: their routes are written out in the README and I checked them independently.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Correlation (Conventions, `correlation`, `chainPayoff`) | fair coin `HH/HH`, `HHT/THH`, `THH/HHT`, `HTH/HTH`; `c(u,[])`; zero-probability letter | 6, 2, 6, 10; empty sum 0; payoff `0⁻¹ = 0` so term 0 | agrees with README and Lean body | none |
| 1.1 `correlation_eq_of_isSuffix` | all `u, v` ≤ 3, `s` ≤ 5 over law (1/2,1/3,1/6); `u = []`; control `u=H, s=v=TH` | 32 572 triples equal; `u=[]` forces `v=[]`, 0 = 0; control 4 ≠ 0 | true; hypothesis needed | none |
| 2.1 `integral_correlation_stopped` | 50 484 instances incl. empty word, factor families, other pattern a suffix of `h`, `n = 0`; controls `H` from `h = H`; `μ{b} = 0` | all equal; `n=0`: `c(h,A)=c(h,A)`; controls 1 ≠ 3 and 0 ≠ n | true; both hypotheses needed | none (C01 on the Check's wording) |
| 2.2 `race_terminates` | 39 360 tail instances, any history, block counts `j ≥ 0`; `HH` fair; control `A i = []` | tail ≤ `(1−p)^j` always; `E τ = 6 ≤ 8`; control `1 > 0` | true; `A i ≠ []` needed | none |
| 3.1 `li_race_system` | 8 458 cases (1–3 patterns, three laws, histories ≤ 3) by absorbing chain; `HHH,THT,HTT`; control `T, HT`; one-letter alphabet | all satisfy both; `q=(9/28,11/28,2/7)`, `E τ=9/2`; control `Σq = 3/2`; `τ=1=c(a,a)` | true; no-factor hypothesis needed; `Nonempty ι` needed (empty sum 0 ≠ 1) | none |
| 4.1 `conway_brackets_pos` | 26 988 ordered pairs, lengths 1–4, four laws; `HH, TH`; control `H, TH` | all four hold; brackets 4, 4, 6, 2; control `2 − 2 = 0 < 1` | true | none |
| 4.2 `two_pattern_race` | every two-pattern case of the 3.1 run with histories; `HHT/THH`; `μ(H)=1/3`, `HH/TH`; `HH/TH` from `h=H`; `HTH/HHT` | formulas equal chain; `3/4`, `13/2`; `1/9`, `4`; `1/2`, `2`; `2/3`, `6` | true | none |
| 5.1 `conwayReply_margin` | every binary word, `m = 3..16`; proof steps 1–6 re-derived; `conwayReply HTH` by `decide` | minima 4, 4, 8, 20, 36, 72, 148, 292, 584, 1172, 2340, 4680, 9364, 18724 ≥ `2^(m−3)`; `HHT` | true; README list exact | none |
| 5.2 `penney_length_three` | all 56 ordered pairs by the chain | best replies `THH,THH,HHT,HHT,TTH,TTH,HTT,HTT`, unique; `7/8,3/4,2/3,2/3,2/3,2/3,3/4,7/8`; `HTH` vs `THH` = 1/2 | true; Lean `if` table matches | none |
| 5.3 `penney_nontransitive` | every binary word `m = 3..16`; biased control `μ(H)=9/10`, `HHH` | minimum `7/12` at `HHTH`, `HTHHH` (m = 4, 5); `2/3` at m = 3; control `271/1000 < 1/2` | true; fair coin needed | none |
| `raceTime`, `FirstWins`, `observed` | history ending in a pattern; `T, HT` overlap | race does not end at 0; overlapping events give `Σq = 3/2` | definitions match Conventions | none |
| Layer 5 cycle example | `HHT→THH→TTH→HTT→HHT` | `3/4, 2/3, 3/4, 2/3` | true | none |

- Downstream use: Li's system (README summary), 6 clauses: i.i.d. letters → `IsIIDLetters`; patterns/history → `List α`; hypotheses → 3.1; `q_i` → `FirstWins`; `E τ` → `raceTime`, finite by 2.2; `c` → `correlation`.
- Downstream use: Conway's odds and mean length, 4 clauses: brackets positive → 4.1; `D > 0`, `q_A`, `q_B`, `E τ` → 4.2 (from 3.1); empty-history form → `hA = hB = 0`.
- Downstream use: Penney nontransitivity, 4 clauses: fair coin → `fairCoin`; reply → `conwayReply`; margin → 5.1; `q_B > 1/2` → 5.3 via 4.2. All three are stated in `Suggested.lean`.
- Source locators checked against the text: 7 into miller2019 (§2 printed p. 9 at miller2019 lines 346–355; eq. (3) line 437; eqs. (4)–(5) lines 450–453; §3.1 eqs. (6)–(7) lines 471–490; eqs. (8)–(10) lines 514–542; §4.2 and Figure 2a lines 581–597; version stamp line 32). 3 into Kang's notes not readable.
- Library declarations opened at the pin: 12, all present (`List.suffix_or_suffix_of_suffix` is in Lean core; `iIndepFun.indepFun_finset` and `measure_inter_preimage_eq_mul` in `Probability/Independence/Basic.lean`; `lintegral_tsum`, `lintegral_tendsto_of_tendsto_of_monotone` in `Integral/Lebesgue/Add.lean`; `ENNReal.tsum_geometric`, `infinitePi_map_eval`, `iIndepFun_iff_map_fun_eq_infinitePi_map₀`, `IndepFun.integral_mul_eq_mul_integral`, `tendsto_integral_of_dominated_convergence`, `List.IsSuffix.isInfix`, `List.IsSuffix.length_le`). No `Penney`, pattern-race or word-correlation declaration in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 3 (CombinatoricsOfWords and OptimalStopping on main, TransferMatrixMethod at its open head, `overlapPoly` read there); none is a supplier. Dependency check output: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (9). `#check @name` types compared with the README for all 17 declarations: nothing lost; the three definitions `observed`, `raceTime`, `FirstWins` do not carry the measurable-space instances because their bodies do not use them. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 9 theorems. Automatic checks: all passed.
- Outside credit: the file `DieExpectation.lean` at the named commit of google-deepmind/formal-papers-2026 contains `integral_wordWaitTime_eq_sum_wordOverlaps` (finite alphabet, `iidMeasure`), with definitions of a different shape from this file's; the KnowledgeSense/math commit resolves.
- Overlap check: read OddsTheoremAndSecretaryVariants, SequentialAnalysis, PortfolioTheory, PolyaUrnsAndExchangeableSequences, TransferMatrixMethod, CombinatoricsOfWords, OptimalStopping; nothing shared (TransferMatrixMethod's `overlapPoly` weights the letters after a proper overlap, a different object from the correlation here).
- Source independence: 10 passages compared with 1 source (miller2019), none shared; largest share miller2019, 5 of 8 in-layer locators; contents compared with miller2019 (§1 introduction, §2 intransitivity, §3 general odds, §4 waiting time and biased coins): independent, the layers run correlations, fair-game identity, Li's system, two patterns, Penney. Kang's notes (3 of 8 locators) could not be read: wording not compared with them.
- Research link: Layer 3 is the theorem of Li (Ann. Probab. 1980), Layer 4 the odds formula attributed to Conway, as derived in Miller (arXiv:1904.09888v3, accepted in Theory and Decision), which also cites Guibas–Odlyzko 1981; rests on the README's references and miller2019 §1, §4.1. No later theory using the headlines was found.

## Not verifiable

- Kang's notes (2.1: Lemma 2.4, steps 2–3; 2.2: step 1; 3.1: Theorem 3.1, equation (3.1); References: Definition 2.2, (2.3), (3.2)): the only copy named is on another person's course page, which is not a legal place to read it.
- Li 1980, Ann. Probab. 8, 1171–1176 (the primary source behind those locators): the DOI's Project Euclid page gave the sources service no text.

## Source issues

- **Misprint** in miller2019 at §2, printed p. 9: the source says Bob's winning payoff, at most 4, arises when A precedes B, and concludes that A precedes B with probability at least 3/5; it should be B precedes A in both places; affects nothing.
- **Misprint** in miller2019 at §4.1, printed p. 14 (text after Figure 2): the source says expressions (8) and (9) follow from the payoffs and from equation (5); it should be expressions (9) and (10); affects nothing.
- **Misprint** in miller2019 at §3, eq. (3), printed p. 11: the source runs the product over i from 0 to k−s+1, one factor past the end of A; it should be i from 0 to k−s; affects nothing.

## For the human reviewers

- **Scope.** The headline subject is Penney's coin game. Sources read by the author: an arXiv paper accepted in Theory and Decision and course notes (README References); Li 1980 (Ann. Probab.) is refereed but was not read. I found no later theory using the headlines.
- **Licence.** D. H. Kang's notes are cited by a URL on the instructor's course page (README line 501), not an author's page or an open repository; three locators rest on it.
- **Not tested.** Wording and arrangement were compared with miller2019 only; Kang's notes (3 of 8 in-layer locators) and Li 1980 could not be read.
