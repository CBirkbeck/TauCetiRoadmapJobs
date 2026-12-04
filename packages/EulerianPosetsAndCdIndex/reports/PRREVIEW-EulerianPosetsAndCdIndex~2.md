# Review of EulerianPosetsAndCdIndex (pull request #3547 at eea52ba)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the Hall-sum formula of 3.4 in rank 0) is repaired, as are its three small corrections and its format note, and the repairs introduce no new problem. Stanley's *Enumerative Combinatorics* volume 1 could be read this round (the author's version of 15 July 2011), and every locator of the README, including all those of the changed passages, was found at its place with the hypotheses as stated. There are no small corrections and no format notes. Two points are left to the human reviewers: the single-textbook basis and the comparison of Layer 2 with §3.16 of that book.

## Previous findings

- R01 — repaired: "for a bounded graded `R` of rank `N ≥ 1` (so that `0̂ ≠ 1̂` are the distinct ends of every chain in Hall's sum)". Recomputed at `N = 1`: `−1 = −1 = −1`; at `N = 2` with `m` atoms: `m − 1` on all three sides.
- C01 — repaired: "builds the enumerative theory of these posets on top of Mathlib's incidence algebra; the results are in Stanley's *Enumerative Combinatorics*, volume 1, cited by locator below"; the description's opening sentence now reads the same way.
- C02 — repaired: "Mathlib's `LTSeries` are strictly increasing sequences with a length, but neither Mathlib nor Tau Ceti counts the chains of a given length between two elements"; the added clause on chain sets agrees with `numChains`.
- C03 — repaired: the README and both sentences of the description name Lemma 3.16.4. In EC1 that lemma is the sum over the chains of `P` avoiding `Q`, and its proof is the one line "iterate Lemma 3.16.3", as the README now says.
- N01 — repaired: "adding (3.81) and (3.83) gives `2Ψ_[s,u]` as the free term below plus a sum over `s < t < u` of `Ψ_[s,t]` times a right factor, and `2` is invertible in `ℚ`".

The three questions of the previous review are answered by the text: the References now say that all locators, and the proof of Thm. 3.16.9 discussed in 2.4, refer to the author's version of 2011; and [EC1, Thm. 3.17.2] does state both dimensions, `F_n` and `F_n − 1`.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 3.4 route, Hall-sum formula (changed) | `N = 0`; `N = 1`; `N = 2` with `m` atoms; `B_3` | `N = 0` now excluded (was `1` against `−1`). `N = 1`: `μ = −1`, `∑_T = −α(∅) = −1`, `(−1)^1 β(∅) = −1`. `N = 2`: `m − 1` thrice. `B_3`: `−1 = −1+3+3−6 = −β({1,2})` | holds for `N ≥ 1` | none |
| 3.1 route, step 4 (changed) | sum of (3.81) and (3.83); `k` odd, even; `ρ(s,u)` odd, even | free term `(1 − (−1)^ρ)(a−b)^(ρ−1)`: `2(c²−2d)^((ρ−1)/2)` or `0`. Right factor `(b − (−1)^k a)(a−b)^(k−1)`: `c(c²−2d)^((k−1)/2)`, `−(c²−2d)^(k/2)`; `(a−b)² = a²−ab−ba+b² = c²−2d` | holds | none |
| 3.1 route, `n = 0` and `s < u` (changed) | one-element poset; rank 1 | `Ψ = 1 = σ(1)`; rank 1: (3.81) gives `(a−b)^0 = 1`, the base of the induction, as in EC1 (induction from rank 1) | holds | none |
| 2.3 route, locator (changed) | EC1 Lemmas 3.16.3, 3.16.4, Prop. 3.16.5 | 3.16.3 removes one element; 3.16.4 is the sum over chains off `Q` with sign `(−1)^k`; 3.16.5 has `(−1)^(n−1)` and `Q' = (P − Q) ∪ {0̂, 1̂}` | locator right | none |
| 2.4, the reported gap in EC1 (References changed) | printed first identity at rank 0; printed (3.78) at rank 1 | rank 0: `g + y f = x` against `∑ = 1`. Rank 1: `x(1 − x) + x = 2x − x²` against `g = 1` | README's report is right | none (Source issues) |
| Scope, chain count (changed) | `numChains` at `a = b`, `k = 0`; `LTSeries` | set `{a}`, card 1: count 1. `LTSeries` in `Mathlib/Order/RelSeries.lean` has `length`; no count between two elements in either library | as stated | none |

The rows for the untouched statements stand as in the previous review, of `a18d34c`.

- Source locators checked against the text: 21 of 21 README locators into EC1, all found (EC1 lines 14751, 14824, 15763–15787, 15826, 15837–15881, 16630–16708, 16762, 16804–16843, 16891–16992): (3.18), Prop. 3.8.5, §3.12, Prop. 3.12.1, Example 3.12.2, §3.13, Props. 3.16.1, 3.16.2, (3.72), (3.73), Lemmas 3.16.3–3.16.4, Prop. 3.16.5, Cor. 3.16.6, Example 3.16.8, Thm. 3.16.9 with (3.78), (3.79), Thm. 3.17.1 with (3.80)–(3.83) and the example after it (`c³ + 3cd + 2dc`), Thm. 3.17.2. This covers the nine sampled targets (3.2 has no locator: it is proved in the README).
- Library declarations opened at the pin: `LTSeries` (`Mathlib/Order/RelSeries.lean`) for the changed Scope sentence; the others stand as before.
- Cross-roadmap citations: unchanged by the diff (3, resolved in the previous review; the citation resolver lists none missing at this head).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 9 `sorry` warnings and nothing else.
- Automatic checks: all passed at this head; nothing set aside. No file changed outside the folder.
- The pull request's text against this head: title and description agree with the head (new roadmap, 9 theorems, 12 definitions, no supplier roadmap, Lemma 3.16.4, locators to the author's version).
- Overlap check: read DifferentialPosets, AmitsurLevitzki, PeckOrdersAndGaussianUnimodality, TuttePolynomialAndArrangements, SymmetricChainDecompositions; nothing shared (as in the previous review; no layer or owned object changed).

Source independence: changed passages only: 7 passages compared with 1 source (EC1), none shared (the longest common run is the formula-forced "an expression for `2Ψ_[s,u]`" idea, reworded); largest share EC1, 21 of 21 locators; contents not compared again, since the diff adds, removes or reorders no layer (see the note to the human reviewers).

Research link: the headlines are the generalized Dehn–Sommerville relations and the dimension theorem of Bayer and Billera (1985), the cd-index of Bayer and Klapper (1991) with the proof of Stanley (1994), and Stanley's toric h-vector; nonnegativity of the cd-index (Stanley, Karu) is named as the continuation. Rests on the README's References and Scope.

## Not verifiable

- Agreement of the numbering of the author's version of 2011 with the printed 2012 edition: only the author's version was read; the README and the description now say that all locators refer to it.
- The three research articles in the References (Bayer–Billera 1985, Bayer–Klapper 1991, Stanley 1994) are cited from EC1 and were not opened.

## Source issues

- **Error** in EC1 at the proof of Theorem 3.16.9, printed pp. 357–358 (author's version of 15 July 2011): the source says that `g + (x − 1) f` equals the sum of `g(Q)(x − 1)^(ρ(P) − ρ(Q))` over all `Q ≤ P`, inverts it over every lower interval, and uses (3.79) for every `Q < 1̂`; it should be restricted to rank at least 1, the one-element interval having value `1` in place of `x` (in rank 1 the printed (3.78) gives `2x − x²`, not `1`); affects the proof.

## For the human reviewers

- **Scope.** The roadmap rests on one textbook (Stanley, EC1, Chapter 3); the three research articles in the References are cited from it, not read.
- **Not tested.** This re-review compared only the changed passages with EC1. Fact for a full comparison: 2.1–2.4 take their results from §3.16 in its order (3.16.1, 3.16.2, 3.16.5, 3.16.9); Layers 1 and 3 draw on §§3.8, 3.12, 3.13, 3.16.6, 3.17.
- **Licence.** The cited text is the author's version at `math.mit.edu/~rstan/ec/ec1.pdf`; the sources service accepted it this round as the author's own page.
- **Licence.** Scope and ownership names `facebookresearch/atlas-lean` (Philip Hall's theorem, `mu_eq_sum_chainCount`) and says its licence restricts machine-learning use and that nothing is taken; `numChains` was not compared with that repository.
