# Review of PortfolioTheory (pull request #2902 at d4dd9ef)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the four layers, including the new 1.6 and the new simplex-membership target of 3.1, was recomputed at its degenerate inputs (ruin, `m = 0` and `1`, `n = 0`, `p = 0` and `p → 1`, a negative price relative, singular and indefinite matrices), every number printed in a Check was recomputed, and the locators into Algoet–Cover and Cover's typescript were read in the texts. There are two small corrections (Kelly's criterion is tied to log-optimality only by a sentence; one hypothesis of `breiman` follows from the others) and no format note; neither blocks. Breiman, Blum–Kalai and Haugh could not be read from a place the review may use, and three questions are left to the human reviewers.

## C01 — Kelly's criterion is a statement about a function of three reals, and only a sentence ties it to the log-optimal portfolios of 1.1

In 1.5 (line 223) the README says that `kelly_isGreatest` "is the one-period problem of 1.1 for the two-asset market of cash and the bet … at the portfolio `(1 − f, f)`", but neither the README nor `TauCetiRoadmap/PortfolioTheory/Suggested.lean` (line 112) states that link: the theorem mentions `kellyGrowth` only, so an implementer who proves it has no statement about `IsLogOptimal`, and the sentence is left unproved.

The link is true and short. In the market `X = (1, 1 + o)` with probability `p` and `(1, 0)` otherwise, at `b = (1 − f*, f*)` with `f* = p − (1 − p)/o > 0` the returns are `p(1 + o)` and `(1 − p)(1 + o)/o`, so the cash score is `1/(1 + o) + o/(1 + o) = 1` and the bet's score is `p(1 + o)/(p(1 + o)) = 1`; at `f* = 0` the bet's score is `p(1 + o) ≤ 1` exactly when `p − (1 − p)/o ≤ 0`. By 1.2, `(1 − f*, f*)` is log-optimal for `0 ≤ p < 1`. Would either add this as a Check of 1.5 (it tests the formula against 1.2), or state it as a second item of 1.5; the closed-form statement stays as it is.

## C02 — In `breiman` the hypothesis that the total is almost surely positive follows from the other hypotheses

In 2.2 (line 345) and in `TauCetiRoadmap/PortfolioTheory/Suggested.lean` (line 175) the theorem assumes both `∑_j X 0 j > 0` almost surely and that `bstar` is log-optimal for `X 0`. Log-optimality includes admissibility, so `⟨bstar, X 0⟩ > 0` almost surely, and with nonnegative coordinates and weights at most `1`, `⟨bstar, X 0⟩ ≤ ∑_j X 0 j`. A user of the theorem has to supply a fact the statement already contains. Would drop `hsum` from the signature and say in the route that it is recovered from admissibility before 1.2 is applied; keeping it is harmless.

## Verified sound

Earlier remarks (the previous review, at 1eec69c, had no finding):

- Its small correction (Layer 3 said it used no other layer): repaired. The overview now reads "Layer 3 uses only the definition of portfolios from Layer 1", the *Needs* lines of 3.1 and 3.2 open with "§1.1", and the Dependencies of Layer 3 open with "§1.1".
- Its first format note (Cover cited in the typescript's numbering only): not taken up, and no longer needed: the reference now says "read in the typescript dated 23 October 1996 … whose numbering is cited" with the address, and the three locators were read there.
- Its second format note (title of the Layer 2 section comment): repaired; `Suggested.lean` line 137 reads "Layer 2: asymptotic optimality of log-optimal investment".

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions and Checks | cash-and-stock market; fair race at `(1,0)`; `m = 1`; `m = 0` | rate `0.134589 − 0.104612 = 0.029977`; scores `1.0`, `1.0`; face value `0 > −log 2`; one asset: rate `log 1 = 0`; no portfolio | true | none |
| 1.2 Kuhn–Tucker iff | `(3/5,2/5)`; `(1,0)`; `X = (0,1)` at `(1,0)`; `X = (1,½)`; `m = 0` | scores `1`, `1`; stock score `0.8 + 0.36 = 1.16`; `∞` in `ℝ≥0∞` against junk `0`; `1` and `½`; hypothesis `0 < 0` a.s. fails | true both ways | none |
| 1.2 route | `λ ≤ ½`, `Z ≥ −1` | `log(1 − λ)/λ ≥ 2 log ½ = −1.386`; `E t ≤ m`; `∑ b_j score_j = 1` forces `score_j = 1` on the support | sound | none |
| 1.3 existence, uniqueness | uniform portfolio; two equal assets; `X = (1,½)` | relative return `≥ 1/m`, rate `≥ −log m`; every split optimal, equal returns; unique `(1,0)` | true | none |
| 1.4 horse race | `b_j = 0` with `P{j} = 0` and `> 0`; odds `(2,2)`, `p = 0.6`; `Fin 0` | score `P{j}/b_j`, `0·∞ = 0`, `∞`; `0.693147 − 0.673012 = 0.020135`; no probability measure | true | none |
| 1.5 Kelly | `(0.6,1)`; `(0.3,3)`; `(0.2,3)`; `p = 0`; `p = 1`; 2000 random `(p,o)` on a grid of 2000 | `0.2`, growth `0.020136`; `1/15`; `0`; `0`; no maximum on `[0,1)`; grid maximum never above the value at `f*` | true | none |
| 1.5 against 1.2 (C01) | cash-and-bet market at `(1 − f*, f*)` | scores `1/(1+o) + o/(1+o) = 1` and `1`; at `f* = 0` bet score `p(1+o) ≤ 1` | consistent | Check offered |
| 1.6 growth-rate form | Kelly coin `p = 0.9` at `(0,1)`; `X = (Y,Y)`; `X = (−1,1)` | junk `0.9 log 2 = 0.6238 > 0.368064`; relative return `½`, no integrable log return; relative rates all `0`, `log ½ < 0` | true; each hypothesis needed | none |
| 2.1 asymptotic optimality | `n = 0`; market of 1.1, `b 0 = (1,0)`; `X = (0,1)`, `bstar = (1,0)` | ratio `1`; `0.285714 + 0.714286 = 1`; junk quotients `0`, wealth `1` against `0` | true; positivity needed | none |
| 2.1 route | junk division; truncation at `K` | `(ac)/(bd) = (a/b)(c/d)` with inverses of `0`; `E[min(R,K) Q] ≤ E R ≤ 1` | sound | none |
| 2.2 Breiman | market of 1.1; stock alone; `X 0 = (Y,Y)`; total positivity (C02) | `0.029977`; `0.277259 − 0.306495 = −0.029237`; rate `+∞`; `⟨bstar, X⟩ ≤ ∑ X` | true | `hsum` redundant |
| 3.1 wealth identity | `m = 0, n = 0`; `x 0 = (1,−1)` twice; `U_i = 0` | `1` against `0`; `0` against `E(b₁ − b₂)² = ⅓`; later wealths `0`, product `0` | true; hypotheses needed | none |
| 3.1 simplex membership | `x 0 = (3/2,−1)`; `x 0 = 0`; `n = 0` | `U₁ = ¾ − ½ = ¼`, portfolio `(4/3, −1/3)`; `U₁ = 0`, junk `0`; `(1/m,…,1/m)` | true; hypotheses needed | none |
| 3.2 Cover's bound | `m = 1`; `n = 0`; all `e_1`, `m = 2`, `n = 4`; `x 0 = (1,−1)`; `m = 0` | equality; `1 ≤ 1`; `1!·4!/5! = 1/5`; `1` against `2·0`; no portfolio | true | none |
| 3.2 route and range Check | Beta integral; halving-and-doubling market | `n·B(n,m) = n!(m−1)!/(n+m−1)!`; `0.950972`, `1.041315`, first above `1` at `n = 74`; `1.083333`, `134.6899`; `0.021958`, `0.001555`, `0.147379` | true | none |
| 4.1 frontier iff | `diag(1,4)`, `μ = (0,1)`, `w = (0.8,0.2)`; `S = −I`; equal means | variance `0.8`, `S w = (0.8,0.8)`; `S w = −⅓·1`, variance unbounded below; span reduces to `1` | true | none |
| 4.2 existence | all-ones matrix; no asset; means `c ≠ r` | every portfolio variance `σ²`; empty sum `0 ≠ 1`; no feasible vector | true | none |
| 4.3 two-fund, any `S` | `diag(1,1,−1)`, `μ = (0,0,1)`; example of 4.1, `α = 0.8` | minimum of `w₁² + w₂² − r²` at `w₁ = w₂ = (1 − r)/2`; `(0.8,0.2)`, mean `0.2` | true | none |
| 4.4 closed form | example of 4.1; `μ = c·1`; one asset | `A = B = ¼`, `C = 5/4`, `D = ¼`; `a + c r = (C r² − 2 B r + A)/D = 1, 0.8, 4`; minimum `1/C` at `B/C`; `D = 0` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | StatisticalLearningTheory 1.3 | yes, on main | yes: the logarithmic-loss identity with `q j > 0` wherever `p j > 0` | boundary, not a supplier |
| Scope and ownership | ConvexAnalysisAndDuality 5.2 | yes, on main | yes: necessity under Slater, with subgradients | boundary, not a supplier |
| Scope and ownership | OnlineConvexOptimization (scope) | yes, on main | yes: exp-concave losses and the online Newton step are outside it | boundary |
| Scope and ownership | RegretMinimizationAndEquilibria 1.1, 1.2 | yes, on main | yes: 1.1 defines `simplex`, 1.2 is Hedge | boundary; the simplex is taken from Tau Ceti |
| Scope and ownership | EntropyAndSourceCoding (scope) | yes, on main | yes: universal coding outside it | boundary |
| Scope and ownership | DiscreteTimeFinance, FinancialMathematics (scope) | yes, on main | yes: portfolio optimization is left out; one asset and a bond in continuous time | boundary |

- Source locators checked against the text: 10 in Algoet–Cover (Definition (15), Theorem 1 and (19), p. 881; existence and uniqueness of the return, p. 882; (20)–(23), p. 882; Theorem 2, p. 883; Theorem 5 and its proof with the remark on the Kuhn–Tucker condition, pp. 888–889; §6, p. 889; Theorem 6; §8, p. 895), 3 in Cover's typescript (equations (3) and (7), p. 3; Lemma 1, p. 6).
- Library declarations opened at the pins: 30 of Mathlib, each in the file the supplier contracts name, and 10 of Tau Ceti; `dirichletMeasure` is `0` unless the index type is nonempty and every parameter positive (`TauCeti/Probability/Distributions/Dirichlet/Basic.lean`), `simplex` is the range of the weights of `StdSimplex ℝ ι` (`TauCeti/Analysis/Convex/StdSimplex/ProbabilitySimplex.lean`).
- Duplication by object: neither pinned library and no roadmap, on main or open, states log-optimal portfolios, Kelly's criterion, constant rebalanced or universal portfolios, or the mean–variance frontier; the hits for "portfolio" in Tau Ceti are the arbitrage files of `TauCeti/Probability/Finance/`.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; the pull request changes nothing outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else; the 30 signatures were compared with the README, no binder lost.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp_all` with the definitions unfolded) on a copy: none of the 15 theorems closes; all headline theorems of the README are stated.
- The automatic checks all passed on this head. The description was read against the head (15 theorems, 15 definitions of which two abbreviations, two Tau Ceti imports, the suppliers and boundaries): as stated.
- Downstream use: the README names no consumer; the three statements are taken from the headline list of its overview.

Downstream use: Kuhn–Tucker characterization, 6 clauses: probability measure → Mathlib; measurable nonnegative `X` with positive total → hypotheses of 1.2; portfolio → Tau Ceti `TauCeti.simplex`; log-optimal → 1.1; score in `ℝ≥0∞` → 1.2; equality on the support → 1.2.

Downstream use: asymptotic optimality, 7 clauses: filtration, supermartingale → Mathlib; wealth → 2.1; nonanticipating portfolio-valued strategies → 1.1 and hypotheses; positivity, integrability, conditional scores → hypotheses of 2.1; limit of mean at most `1` → 2.1; exponential bound → 2.1; independent case → 2.2 with 1.2.

Downstream use: Cover's bound, 5 clauses: nonnegative market sequence → hypothesis; constant rebalanced wealth → 3.1; uniform law on the simplex → Tau Ceti `dirichletMeasure`; universal wealth and portfolio, their identity → 3.1; binomial constant → Mathlib `Nat.choose`, with `m ≥ 1` from the portfolio. All three are in `Suggested.lean` and elaborate with the instance arguments the README names.

Overlap check: read DiscreteTimeFinance, FinancialMathematics, RiskMeasures, MarketImpact, BinomialToBlackScholes, OddsTheoremAndSecretaryVariants, PatternRacesAndPenneysGame; nothing shared (DiscreteTimeFinance leaves portfolio optimization out of its scope; the simplex is Tau Ceti's).

Source independence: 11 passages compared with 2 sources (8 with Algoet–Cover, 3 with Cover), none shared; largest share Algoet–Cover, 10 of 25 locators in the layers (Breiman 5, Blum–Kalai 4, Cover 3, Haugh 3); contents compared with Algoet–Cover: independent (1.1–1.3 draw on §§2–3, 1.4 on §8, 2.1 on §5, 2.2 on the opening of §6; §4 and §7 absent, §8 placed before §5, and 1.5, 1.6, Layers 3 and 4 from elsewhere). Breiman, Blum–Kalai and Haugh could not be read.

Research link: Layers 1 and 2 are the Kuhn–Tucker conditions and asymptotic optimality principle of Algoet and Cover (1988), extending Breiman (1961); Layer 3 is the universal portfolio of Cover (1991) with the bound of Blum and Kalai (1999). Rests on the README's references and on the texts of Algoet–Cover and Cover.

## Not verifiable

- Breiman (1961), the coin on p. 66, Propositions 1–3, pp. 67–68, Theorem 2, p. 72: the open archive refused the request, and the university collection's host is one the review cannot classify.
- Blum–Kalai, the example of p. 1, Definition 1, equation (1), Theorem 1 with its proof, Theorem 2: the journal is paywalled and the preprint's address could not be accepted as an author's page. The statement of 3.2, the integral of its route and the numbers of its Check were proved or recomputed independently.
- Haugh's notes, §1.1, problem (2) and Exercise 2, p. 2: the address could not be accepted as an author's page. The statements of Layer 4 are proved in the roadmap and were checked directly.
- Algoet–Cover, the number (41) of the display in §6, p. 889: the display is not legible in the scan's text; the sentence around it, attributing the rate to Breiman, is.

## Source issues

- none

## For the human reviewers

- Scope: Layer 4 (the mean–variance frontier) cites only lecture notes (Haugh, Columbia, 2016), for the problem and one exercise; its four theorems are marked "Proved here". `TauCetiRoadmap/PortfolioTheory/README.md`, 4.1–4.4 and References.
- Licence: three sources were read by the author from hosts this review could not classify: Blum–Kalai's preprint (a TTIC page), Haugh's notes (a Columbia page), Breiman's paper (the University of California digital collection). `README.md`, References.
- Not tested: parts 1 and 2 of the copyright check were not run against Breiman, Blum–Kalai and Haugh (12 of the 25 locators); the source with the largest share, Algoet–Cover, was read.
