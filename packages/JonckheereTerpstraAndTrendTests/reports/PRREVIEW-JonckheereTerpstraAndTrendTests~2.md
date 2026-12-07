# Review of JonckheereTerpstraAndTrendTests (pull request #4387 at 3e15469)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct. The new comparison of `Var J ≤ N³/4` with Terpstra's (5.4) in 4.3 was recomputed (the expansion, the thresholds for groups of size one and for equal groups, and every quoted value), and the three numerators now written out in the last Check of 3.1 give the same variance as the two-term formula. There are no findings, no small corrections and no format notes; two facts remain for the human reviewers.

## Previous findings

- R01 — repaired: 4.3 now says the bound "is not comparable with his (5.4)", states (5.4), gives the difference `(2N³ + 10 Σ nᵢ³ + 3 Σ nᵢ² − 18 N Σ nᵢ² − 3N²)/24` and the cases on each side; all recomputed.
- C01 — repaired: the description now reads "the 14 definitions have real bodies".
- N01 — repaired: the last Check of 3.1 defines `A`, `B` and `C`; the three-term form equals the formula of 3.1 on every layout tried.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.3, comparison of `N³/4` with (5.4) | 20000 random size vectors (sizes `0..8`, up to 14 groups); singletons `N = 1, 2, 9, 10, 12`; `k` equal groups of size `m`, `k ≤ 13`, `m ≤ 59`; sizes `(5, 5)` | expansion exact on all; `0 < 1/4`, `1/4 < 2`, `177 < 729/4`, `1005/4 > 250`, `913/2 > 432`; `(5,5)`: `225/4 = m²(2m−1)/4 < 250` | holds | none |
| 4.3, thresholds by algebra | singletons; `k` equal groups of size `m` | numerator `N(2N² − 21N + 13)`, roots `≈ 0.66, 9.84`; `km²[m(2k² − 18k + 10) + 3 − 3k]`: `k ≤ 8` negative, `k = 9` gives `10m − 24`, `k = 10` gives `30m − 27` | positive exactly as stated (`N ≥ 10`; `k ≥ 10`; `k = 9`, `m ≥ 3`) | none |
| 4.3, statement of (5.4) | Terpstra p. 331: variance `¼(1 − ε²)`, covariance bounds `¼(1 − εε') ≤ ½` and `≤ 0` | within a pair of groups `¼ nᵢnⱼ(nᵢ + nⱼ − 1)`; across three groups `2·(½ + ½ + 0)·nᵢnⱼn_k = 2 nᵢnⱼn_k` | agrees with the README's form | none |
| 3.1, three-term form | 20000 random pairs (sizes, tie sizes), `0 ≤ N ≤ 30`, empty groups included, `0/0 = 0`; enumeration: `(2,2)`/`(1,1,2,3)`, `(1,2,2)`/`(1,1,2,2,3)`, `(2,3,2)`/`(1,1,2,2,2,3,4)`, `(1,1)`/`(5,5)`, all tied `(2,2,1)` | two-term = three-term on all; enumeration `(2, 3/2)`, `(4, 49/15)`, `(8, 306/35)`, `(1/2, 0)`, `(4, 0)`, each equal to both forms | holds | none |
| 4.3 Check, count of size vectors | multisets of at most twelve sizes in `{0, …, 8}` | `Σ_{k ≤ 12} C(k + 8, 8) = C(21, 9) = 293930`; with 20000 random ones, `313930` | consistent | none |

The rows for the statements the change does not touch stand as in the previous review, of `443e3e0`.

- Source locators checked against the text: 2 (Terpstra §5, (5.4), p. 331, terpstra1952 line 190, with the covariance bounds at lines 181–188; Theorem IV begins on p. 331, line 194).
- Library declarations opened at the pin: none new; the change cites no library declaration that the previous review did not open.
- Cross-roadmap citations resolved: none added or changed by the diff.
- Automatic checks: all passed; dependency check `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; nothing changed outside the folder; `Suggested.lean` is unchanged since `443e3e0`.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else.
- The pull request's text against this head: no sentence contradicted; the change adds no statement, section or supplier the description would have to name.
- Overlap check: read FriedmanAndBlockedRankTests, MathematicalStatisticsNonparametric, MathematicalStatisticsAsymptotic; nothing shared (as in the previous review; the change adds no object).
- Source independence: changed passages only: 2 passages compared with 1 source (the source paragraph and the new Check of 4.3 against Terpstra §5), none shared beyond the formula (5.4) itself; largest share terpstra1952, 9 of 9 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.
- Research link: The headline targets are the results of Terpstra (1952), §§3–6: decomposition, null moments, normal limit, consistency, tied moments; 3.2, 4.2 and 4.3 are stated under weaker hypotheses than his. Rests on the source read and the README.

## Not verifiable

- The glyph of the first coefficient of Terpstra's (5.4) is not legible in the text of the scan (terpstra1952 line 190); `¼` was derived from his variance and covariance bounds on the same page, which force it.
- Kendall, *Rank Correlation Methods* (the origin of the tied variance of 3.1 and of its three-term form): not read; both forms were checked against each other and by enumeration.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's only reference is Terpstra (1952); Jonckheere's 1954 paper, Mann (1945) and Kendall's book, whose names the roadmap carries, are neither cited in References nor were they read (the description says so).
- **Licence.** The README credits google-deepmind/formal-papers (Apache-2.0, commit `91adefe64`) as related work; the declarations of `Suggested.lean` share no name or statement with the two files read there (previous review; unchanged).
