# Review of DecisionTreeComplexityPartII (pull request #3330 at 13d298e)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eight theorems were recomputed on small and degenerate cases (including `n = 0`, `m = 0`, `k = 0`) and every numerical Check of the README was reproduced; the seven locators into Buhrman–de Wolf and the two into Huang were read at the text and support the statements. There are two small corrections and one format note, none blocking. One question is left to the human reviewers: five standard results are left out because an outside repository proves them.

## C01 — The example of Layer 3 gives `2|H| = 2^m` for the even inputs, which fails for `m = 0`

In the Examples of Layer 3 (README line 223) the set of even inputs is labelled "(`maxDegreeIn = 0`, `2|H| = 2^m`)". For `m = 0` the only input is even, so `|H| = 1` and `2|H| = 2 ≠ 1 = 2^0`: the set then satisfies the hypothesis of the first statement of 3.1 instead of being excluded by it. The summary promises that statements hold for `n = 0` unless a hypothesis says otherwise, and the Check of 3.1 two paragraphs above already writes "(for `m ≥ 1`)". Adding "for `m ≥ 1`" to the label makes it true.

## C02 — Example 2 and Example 3 of the survey, at p. 11, do not state the value of `D`

4.1 cites "Buhrman–de Wolf, Example 2, p. 11" for `s = C = k` and `deg = D = k²`, and 4.2 cites "Example 3, p. 11" for `s = D = 3^k` and `deg = 2^k`. At those places the preprint gives `deg = n` and `s = bs = C = √n` for Example 2, and `deg = 2^k` and `s = bs = C = n` for Example 3; `D(f) = n` is said of Example 2 only later (p. 16 and p. 22) and of Example 3 on p. 20. Both values of `D` are proved in the routes here (`deg ≤ D ≤ n`, and `s ≤ D ≤ n`), so nothing is unsupported; a reader who opens p. 11 for `D` does not find it. Either add the later page to each locator or say that the value of `D` is the route's.

## N01 — The copied definitions are listed twice with different lengths

1.1 lists fifteen definitions copied from DecisionTreeComplexity; the list in Scope and ownership has thirteen (it leaves out `DecisionTree.eval` and `DecisionTree.depth`). One list, or the same list twice, would do.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Shi–Yao, `degree_eq_iff_card_even_ne_card_odd` | all `f` on 1–4 variables; `n = 0`, `f = false` | criterion equals `deg = n` for all 4, 16, 256, 65536 functions; `n = 0`: counts 0 = 0, `deg = 0 = n` | true; `hn : 0 < n` needed and present |
| 1.2 `degree_blockCompose` | all pairs `m, k ≤ 3`, `mk ≤ 6` (exhaustive for `mk ≤ 4`, a fifth sampled at `mk = 6`); `m = 0`; `k = 0` | pair count 278² − 256² = 11748; `deg(f∘g) = deg f · deg g` on all tried; `m = 0`: 0 = 0 | true |
| 2.1 `sensitivity_le_degree_of_monotone` | all monotone `f`, `n ≤ 4`; `MAJ₃`; `E₁₂` | 2, 3, 6, 20, 168 monotone functions; `s ≤ deg` always; 136 of 168 strict; `MAJ₃`: 2, 3; `E₁₂`: `s = 3`, `deg = 2` | true; monotone needed |
| 2.2 Turán, `succ_le_two_mul_sensitivity_of_symmetric` | all nonconstant weight profiles, `n ≤ 7`; `MAJ_n`; `x ↦ x₀`, `n = 3` | 30 profiles at `n = 4`; `n + 1 ≤ 2s` always; `s(MAJ_n) = 1,2,2,3,3,4,4` = `⌈(n+1)/2⌉`; dictator `s = 1 < 2` | true; both hypotheses needed |
| 3.1 `maxDegreeIn` and Gotsman–Linial | every `H`, `m ≤ 4`; `m = 0` | `s(g) = max(maxDegreeIn H, maxDegreeIn Hᶜ)` for all `H`; `deg g = m ⇔ 2|H| ≠ 2^m` for `1 ≤ m ≤ 4`; `m = 0`: both sides force `h 0 ≤ 0` | true for every `h`; route read step by step |
| 4.1 `measures_andOfOrs` | `k = 0, 1, 2, 3` | `(s, bs, C, deg, D)` = (0,0,0,0,0), (1,1,1,1,1), (2,2,2,4,4), (3,–,3,9,9) | true |
| 4.2 `measures_iterE12` | `k = 0, 1, 2` | `s = D = 1, 3, 9`; `deg = 1, 2, 4`; coefficient of `X₀X₁` in `E₁₂` is −1 | true |
| 4.3 `measures_rubinstein` | `k = 0, 1, 2`; unaligned variant | aligned: `s = 0, 2, 4`, `bs = 0, 2` (`k ≤ 1`); unaligned `k = 2`: `s = 8`; weight-3 block admits one flip only (aligned pairs disjoint) | true; alignment needed |
| C01 even inputs, `m = 0` | `H` = the one input | `2|H| = 2`, `2^0 = 1` | label false at `m = 0` |
| Lean signatures | `#check @name` for the 8 theorems | each elaborated type equals its README statement; no binder lost | no change |

- Source locators read at the text: 9 (Buhrman–de Wolf Lemma 4 p. 12, Examples 1–3 pp. 9 and 11, Propositions 2 and 4 pp. 21–22; Huang Theorem 1.3 and the Rubinstein sentence, p. 2).
- Library declarations opened at the pin: 9 Mathlib (`Nat.sInf_le` Order/Lattice/Nat.lean:86, `Finset.le_sup` Data/Finset/Lattice/Fold.lean:119, `Finset.exists_max_image` Data/Finset/Max.lean:386, `Finset.card_compl` Data/Fintype/Card.lean:135, `Fintype.card_fun` Data/Fintype/BigOperators.lean:202, `Finset.sum_powerset_neg_one_pow_card` Data/Nat/Choose/Sum.lean:210, `finProdFinEquiv` Logic/Equiv/Fin/Basic.lean:330, `MvPolynomial.aeval` Eval.lean:572, `MvPolynomial.totalDegree` Degrees.lean:433); the pinned Tau Ceti has no decision-tree or sensitivity material.
- Cross-roadmap citations resolved on main: DecisionTreeComplexity 1.1–1.4, 2.1, 2.2, 5.1, 5.2 and the six theorem names; the 15 copied definitions agree with its `Suggested.lean` token for token.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `sorry` the only warning (8). One-tactic probe (`simp`, `rfl`, `decide`, `simp` with unfolding, `aesop`, `omega`): none of the 8 closes; no padding.
- Automatic checks: all passed.

Overlap check: read DecisionTreeComplexity, ThresholdFunctionsAndMargins, CharacteristicPolynomialsAndStarComplements, CommunicationComplexity; nothing shared (Huang's theorem stays with DecisionTreeComplexity 5.1; its graph form with CharacteristicPolynomialsAndStarComplements 4.4; composition, the Gotsman–Linial equivalence and the three families occur in no other roadmap).

Source independence: 13 passages compared with 2 sources, none shared; largest share BuhrmanDeWolf2002, 7 of 9 locators; contents compared with BuhrmanDeWolf2002: independent (its order is measures, relations, symmetric, monotone; composition and the equivalence are not in it).

Research link: Layer 3 is the Gotsman–Linial (1992) equivalence through which Huang (2019) proved the Sensitivity Conjecture; Layers 1, 2 and 4 are results and separating examples of the Buhrman–de Wolf (2002) survey (Shi–Yao, Turán, Nisan–Szegedy, Rubinstein). Rests on the README's references and both texts as read.

## Not verifiable

- The statements the README attributes to `leanprover/cslib` and `cslib-community/cslib-frontier` at commit `eaa0503e8`: the files named exist in the repository's default branch and one was read, but the theorem names and the absence of `sorry` were not checked at that commit.
- `formal-conjectures`, `StrongSensitivityConjecture.lean`: not opened.
- The published pagination of Buhrman–de Wolf (TCS 288): only the authors' preprint was read, which is the version the README cites.

## Source issues

- **Error** in BuhrmanDeWolf2002 at Example 1, p. 9: the source says a block is accepted when any two consecutive variables are 1 and the rest 0, and claims sensitivity √n; it should be pairs `x_{2j−1}, x_{2j}` only, since the unaligned function on 16 variables has sensitivity 8, not 4; affects a stated result.
- **Gap** in BuhrmanDeWolf2002 at Lemma 4, p. 12: the source says full degree holds exactly when the even and odd true-counts differ, with no condition on n; it should be assumed that n ≥ 1, since the zero function on no variables has degree 0 = n; affects nothing.

## For the human reviewers

- **Scope.** README lines 332–354 leave out five standard results (Nisan's monotone theorem, `D = n` for symmetric functions, Nisan–Szegedy for approximate degree, the approximate degree of `OR`, Midrijānis) because the outside repository `cslib-community/cslib-frontier` proves them; neither Mathlib nor Tau Ceti has them.
- **Licence.** The README says nothing is taken from `cslib-frontier` (Apache-2.0); the Lean definitions here are DecisionTreeComplexity's and were not compared with that repository's files.
