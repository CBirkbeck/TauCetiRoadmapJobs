# Review of NormalAndPoissonApproximationForDependentSums (pull request #3278 at 5af577d)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence of false mathematics: the explicit isolated-vertex bound of 3.2 is said to be of order `1/s` when `n^α p → c` with `1 ≤ α < 2`, but for `α > 1` its second term is larger by the factor `n^(α−1)` and the bound diverges once `α > 4/3`. Every stated theorem, every Check and every sampled locator was recomputed or read and found correct, including the variance count of 1.2 and the counterexample to the weak hypothesis. There is one small correction (4.1 uses a larger `b₃` than the source's theorem) and one format note; nothing is left for a human beyond the usual scope reading.

## R01 (P2) — The explicit bound of 3.2 is not of order `1/s` when `n^α p → c` with `1 < α < 2`, and at `p = 1/2` it grows with `n`

A reader is told, at the end of the statement of 3.2 (README lines 395–396), that "If `n^α p → c ∈ (0, ∞)` with `1 ≤ α < 2`, the bound is of order `1/s`", and the Examples of Layer 3 (lines 437–438) repeat "at rate `1/s` in 3.2". For the bound as stated this holds only at `α = 1`. The second term is `μ s⁻³ (e₂ + 2e₁ + 1) ≥ μ/s³`, and in this regime `μ ≍ n`, `s² ≍ 2c n^(2−α)`, so `μ/s³ ≍ n^(3α/2 − 2)`, against `1/s ≍ n^(α/2 − 1)`: the ratio is `n^(α−1)`, and the bound does not even tend to `0` for `α ≥ 4/3`. Computed with `p = n^(−3/2)`: the bound is `2.49`, `6.44`, `19.9` at `n = 10³, 10⁵, 10⁷`, while `1/s` is `0.129`, `0.040`, `0.013`. The loss is in the step `E(Dᵢ + 1[dᵢ > 0])² ≤ E(Dᵢ + 1)²` of the route: the `+1` is of order `1`, whereas the true quantity is of order `n^(1−α)`, which is what Ross's proof of Theorem 3.17 uses. The Examples sentence also says the bounds "are informative only for larger `n`" directly after `p = 1/2`, `n = 6`; for 3.2 at `p = 1/2` the bound is `3.11`, `7.41`, `162` at `n = 6, 10, 20`, since `s → 0`.

The smallest change is to the two sentences: claim the order `1/s` for `n p → c` only, and in the Examples say that 3.2 is informative when `n p` stays bounded. A better one, which keeps the citation of Ross's Theorem 3.17 true: since `Dᵢ > 0` forces `dᵢ > 0`, `E(Dᵢ + 1[dᵢ > 0])² = e₂ + 2e₁ + 1 − r^(n−1)` exactly, so replace `e₂ + 2e₁ + 1` by `e₂ + 2e₁ + 1 − r^(n−1)` in the statement, the route and `wassersteinEDist_isolatedCount_le`. With that term the bound times `s` stays near `3.6` at `α = 3/2` for the three values of `n` above, and the sentence holds on the whole range `1 ≤ α < 2`.

## C01 — 4.1 states the theorem of Arratia, Goldstein and Gordon with `b₃`, where their Theorem 1 has the smaller `b₃′`

In 4.1 (README lines 448–461) the third term conditions on the σ-algebra of all coordinates outside `Nᵢ`. On p. 10 the source defines two quantities, `b₃′`, which conditions on the single variable `∑_{j ∉ Nᵢ} xⱼ`, and `b₃ ≥ b₃′`, and its Theorem 1 (p. 11) carries `b₃′` in the first inequality. The statement here is therefore true but weaker than the one cited, and the route already proves the stronger one: it uses only that `f(Vᵢ + 1)` is measurable for `Vᵢ = ∑_{j ∉ Nᵢ} xⱼ`. Would you state 4.1 and `tvDist_le_of_neighbourhoods` with the conditional expectation given `Vᵢ` (the comap of `x ↦ ∑_{j ∉ Nᵢ} xⱼ`), and keep the present form as the corollary `b₃′ ≤ b₃`? Failing that, the locator sentence should say that the source's theorem has `b₃′` and that the larger `b₃` is used here.

## N01 — Layer 5 has one title in the README and another in the Lean file

The README heading is "Layer 5: Poisson approximation of counts"; the section comment of `Suggested.lean` (line 241) adds "in random graphs and coin tossing". Use one.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsDependencyGraph`, variable model | signs `ε₁ε₂, ε₂ε₃, ε₁ε₃`; `(ε₁, ε₁ζ, ε₂, ε₂ζ)`; `vbl i = ∅`; `A = ∅` | product `= 1` vs pairwise independent; `X₁X₂X₃X₄ = 1`, `E[X₁X₂] = 0`; `Nᵢ = {i}`; empty family trivially independent | definition excludes the weak notion; Checks true | none |
| 1.2 largest-neighbourhood bound | Step 3 count on moving sums, star, 4 copies, 3 pairs; weak-hypothesis pairs; one summand | `Var T = 116, 108, 512/81, 8748/625` vs `6912, 12288, 4096/27, 134028/625`; `E T = s²` each; `c = 10.3831`, gap `0.09078`, threshold `13082.6` | route and constant `4/√π` correct; Checks true | none |
| 2.1 exchangeable pairs | sign sums; `W = W′ = 0`; `W′ = −W`; non-integrable `W′ = W` | `4/(3√n)`, `n = 1`: `4/3` vs `0.5354`; `√(2/π)` both sides; `a = 2` gives `4/3`; right side `√(2/π)` vs `W₁ = ∞` | true; `a ≤ 1`, `E W² = 1` unused by route | none |
| 2.2 size-bias (normal) | binomial `n = 4, p = 1/2`; Poisson; `X = −Y` | `1.399` vs `0.2571`; `λ^(−1/2)`; right side `−1.399 < 0` | true; sign hypothesis needed | none |
| 3.1 triangles, normal | variance at `(3,½), (4,½), (5,⅓), (5,¾)`; moments at `q = ½`; `n = 6, p = ½` | `7/64, 5/8, 380/729, 12285/2048` exact = formula; `1/8` vs `3/32`; bound `32.59` | true; rate `1/n` and `α < 2/9` confirmed | none |
| 3.2 isolated vertices, normal | exact laws `n ≤ 5`; `n = 2`; `n = 6, p = ½`; `p = n^(−α)` | `s²`, `V₁`, `e₁`, `e₂` match enumeration (`V₁ = 3/4, 9/8, 8480/6561, 1155/4096`); bound `3.106`; `α = 3/2`: `2.49, 6.44, 19.9` | inequality true; rate sentence false | R01 |
| 4.1 term `b₃` | two equal indicators; Markov chain of three; `λ = 0`; `Nᵢ = univ` | `b₃ = 1`, bound `2.632` vs `0.8964`; `b₃ = 9/2500`, bound `0.2892` vs `0.01641`; both sides `0`; `b₃ = 0` | true; weaker than source's `b₃′` | C01 |
| 4.2 size-bias and increasing couplings | Bernoulli `p = ½`; two equal indicators; mixture of four; independent | `0.3935 = 0.3935`; `1.264` vs `0.8964`; `0.1805` vs `0.0473`; `∑ pᵢ²` | true; algebra `Var W − λ + 2∑pᵢ²` rechecked | none |
| 5.1 triangles, Poisson | `(3, 0.3), (4, 1), (4, ½), (5, 0.2), (6, 0.1), (5, 0.9)`; `n < 3` | distance/bound: `0.001438/0.001438`, `1.6093/1.9634`, `0.132/0.393`, `0.0208/0.0308`, `0.00274/0.00325`, `1.049/2.428`; `0/0` | true | none |
| 5.2 isolated vertices, Poisson | `n = 0, 1`; `(2, ½), (3, 0.3), (4, ½), (5, 0.6), (6, 0.4)`; `p = 0, 1` | `n = 1`: `1.2642 = 1.2642`; `0.896/1.264`, `0.649/1.402`, `0.132/0.393`, `0.0222/0.0431`, `0.0672/0.2513`; `p = 1`: `0/0` | true; natural exponents harmless | none |
| 5.3 head runs | all `1 ≤ k ≤ n ≤ 12`, `p ∈ {0, ⅓, ½, ¾, 0.9, 1}`; `HHHTHH`, `k = 2` | mean `= λ` each; largest distance/bound `0.550`; `P(W = 0)` clause holds; count `2` (naive `3`), also by `decide` in Lean | true | none |
| Copied definitions | `triangleCount`, `isolatedCount`, `occurrences`, `intensity` | text identical to RandomGraphs and PoissonApproximation `Suggested.lean` on main | verbatim | none |

- Source locators checked against the text: 25 (Ross 20, Arratia–Goldstein–Gordon 3, Chatterjee 2); all at the stated numbers and pages.
- Library declarations opened at the pins: 26 by `#check` (22 Mathlib, 4 Tau Ceti incl. `TauCeti.wassersteinEDist` printed), 2 Tau Ceti by reading the files (`MeasureTheory/Measure/Weighted.lean` line 35, `Probability/Distributions/Poisson/SizeBias.lean` line 88).
- Cross-roadmap citations resolved on main: 12 (SteinsMethodForNormalApproximation 3.1, 4.2; PoissonApproximation 1.1, 2.2, 2.3, 3.1, 3.2, 3.4; RandomGraphs 11.1, 11.2, 11.3; StandardDistributions 7.12).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (12). `#check @name` pass: `IsDependencyGraph` drops `[Fintype ι]`, which its body does not need; all other signatures equal the README statements.
- One-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`, `positivity`): closes none of the 12 theorems.
- Automatic checks: all passed; nothing set aside.
- Overlap check: read BranchingProcessesAndRandomGraphs, PolyaUrnsAndExchangeableSequences, CouplingFromThePast, PoissonApproximation, SteinsMethodForNormalApproximation, MalliavinSteinAndFourthMoment; nothing shared (the two Stein roadmaps on main list exchangeable pairs, size-bias couplings, the largest-neighbourhood bound and `b₃` as not treated).

Source independence: 9 passages compared with 3 sources, none shared; largest share Ross (arXiv:1109.1880v1), 20 of 25 locators; contents compared with Ross: independent (theory Layers 1, 2, 4 and application Layers 3, 5 regroup its §§3.2–3.4 and 4.2–4.3; 4.1 is from another source).

Research link: the bounds are those of Stein's method for local dependence and couplings as in Ross (2011), Arratia–Goldstein–Gordon (1989), Baldi–Rinott (1989), Goldstein–Rinott (1996) and Barbour–Holst–Janson (1992), used for random-graph counts and longest runs; rests on the README's sources and the three texts read.

## Not verifiable

- Stein (1972), Chen (1975), Baldi–Rinott (1989), Goldstein–Rinott (1996), Barbour–Holst–Janson (1992): cited through the two surveys only; the surveys' attributions were read, the works themselves were not opened.
- The published version of Ross's survey (Probability Surveys 8): not compared; the README cites the numbering and pages of arXiv v1, which is the text read.

## Source issues

- **Error** in Ross, arXiv:1109.1880v1 at Theorem 3.5 with Definition 3.1, p. 12: the source says the bound holds when each variable is independent of those outside its neighbourhood; it should be assumed that subfamilies with no neighbour relation are independent, as its proof uses; affects a stated result.
- **Misprint** in Ross, arXiv:1109.1880v1 at §3.2.1, display on p. 15: the source says the Kolmogorov distance is bounded; it should be the Wasserstein distance, which Theorem 3.5 bounds; affects nothing.
- **Error** in Ross, arXiv:1109.1880v1 at Example 3.9, pp. 26–27: the source says two non-adjacent vertices both have degree one with a factor `(n − 1)²`; it should be `(n − 2)²`, giving `1/4` instead of `5/8` at `n = 3`, `p = 1/2`; affects nothing.
- **Gap** in Ross, arXiv:1109.1880v1 at Theorem 3.17, p. 27: the source says the result follows from the displayed bound by `E(D₁ + 1)²`, which is of order one; it should use the exact second moment, with `P(d₁ > 0)` in place of `1`; affects the proof.
- **Misprint** in Ross, arXiv:1109.1880v1 at the proof after Corollary 3.16, p. 25: the source says Corollary 3.23; it should be Corollary 3.15; affects nothing.

## For the human reviewers

- Reuse: the README (Scope and ownership) names a public Lean development, ProbabilityApproximation (Apache-2.0), and says nothing is taken from it; that repository was not opened in this review.
