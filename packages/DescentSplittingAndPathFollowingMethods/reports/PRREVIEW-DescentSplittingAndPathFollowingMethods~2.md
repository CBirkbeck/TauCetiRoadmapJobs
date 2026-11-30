# Review of DescentSplittingAndPathFollowingMethods (pull request #3231 at e441923)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` failed the adversarial pass, and both findings of the previous review are repaired (the lower bounds of 4.2 now prescribe the distance `R = ‖x₀ − x⋆‖ > 0`, and the negative control of 1.1 is stated for `c₁ ≤ 1`). There is one small correction, carried over from the previous review (the metric of the PDHG route is display (5.6), not (5.7)), and one format note; neither blocks. The three Springer books that carry most locators could not be read, so their locators, wording and arrangement are left to the human reviewers, and two questions about Bauschke–Combettes item numbers remain open for the author.

## C01 — The metric of the PDHG route is display (5.6), p. 212, not (5.7), p. 213

In the route of the weak-convergence headline of Layer 7 (README line 462) the text reads "with the metric M of (5.7), p. 213". A reader who opens Chambolle–Pock there finds the three-term problem `f(Kx) + g(x) + h(x)`, not a metric. The metric `M` and its positive definiteness for `τσ‖K‖² < 1` are display (5.6), which stands directly under (5.5) on the page of Algorithm 6, printed page 212 (chambollepock2016 lines 2312–2320; (5.7) is line 2341). This was C01 of the previous review and the sentence is unchanged. Write "in the form (5.5) with the metric M of (5.6), p. 212".

## N01 — "supplies" for a roadmap that is not a supplier

The overview (line 26) says NonlinearProgrammingOptimality "supplies the optimality conditions that the methods target", while Scope and ownership (line 670) says nothing of it is consumed and the supplier contracts do not list it. "states" or "owns" would avoid the suggestion of a supplier edge.

## Questions for the author

- 6.2, forward–backward (line 425): does Bauschke–Combettes, Theorem 26.14(ii), assume `inf θₙ > 0` for `Cxₙ → Cz`? I recall that it does and could not open the book. The statement here is true without it: with `T = J(γΓ)(Id − γC)`, firm nonexpansiveness of the resolvent and cocoercivity give `γ(2β − γ)‖Cx − Cz‖² ≤ ‖x − z‖² − ‖Tx − z‖² ≤ 2‖x − z‖‖x − Tx‖`, and `Txₙ − xₙ → 0` with `xₙ` bounded. If the source has the extra hypothesis, the item is an adaptation and should carry this route instead of the bare locator.
- 6.2, Douglas–Rachford (line 432): the weak convergence of the shadow sequence `J(γB)yₙ` is cited within "Theorem 26.11(i)–(iii)". Is it not a later item of that theorem? The book was not readable here.

## Verified sound

Previous findings: R01 (lower bounds of 4.2 vacuous) repaired — README lines 300–317 and both Lean statements now read "a minimizer x⋆ with ‖x₀ − x⋆‖ = R" for every `R > 0`, and the witness `f = 0` now fails for `L > 0` (gap 0 against `3LR²/(32(k + 1)²) > 0`); the negative control was reworded to "no quadratic witness serves for k ≥ n". R02 repaired — line 116 reads "for any c₁ ≤ 1". C01 not repaired (C01 above). C02 repaired (lines 321–323). N01–N04 addressed (Unicode indices, no pull-request numbers, explicit instances in the Checks, a `*Needs:*` line per section).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 strong Wolfe existence; Checks | `x²`, x=1, p=−1, c₁=.1, c₂=.9; p=+1 | steps `[0.1, 1.8]`; p=+1 needs `α ≤ 2c₁ − 2`, empty iff c₁ ≤ 1 | true |
| 1.2 Zoutendijk | L=0; rotation control | L=0: `(c₂−1)⟨g,p⟩ ≤ 0` contradicts descent; `√(π/sinh π) = 0.521564` | true; c₁ < c₂ unused |
| 1.2 quasi-Newton angle | B=0; B=diag(2,−1), m=−1, p=(0,1) | B=0: 0 ≤ 0; control: −0.5 ≤ −1 false | true |
| 2.1 Cauchy decrease | g=(1,0), B=diag(−1,2); g=B=1, Δ=2; B=0, g=(3,4) | model −1.5 vs −0.25; −0.5 = −0.5; −5 vs −2.5 | true |
| 2.2 trust-region limits | `x²/2`, B=2; f=−x, B=0; γ ≤ 0 | ratio 3/2, xₖ = 2⁻ᵏ; ratio 1, ‖∇f‖=1; γ ≤ 0 forces p=0 against (4.20) | true |
| 3.1 unit step | `x²/2 + x³`, Newton p; c₁=½, .49 | excess `= p³`: 5.359e−3, 1.099e−6, 1.001e−12; α=½ Wolfe, x₁=−0.004840; c₁=.49 accepted at −1e−3, −1e−4 | true for c₁ < ½ |
| 3.2 BFGS posDef, global, superlinear | ∇f(xₖ)=0 at finite k; the ℝ⁴ Check | p=0, s=y=0, update returns B, ratios 0/0=0; x⋆=(.6758,.9404,.9404,.6758), α₀=½, 9 steps, ratios .168,.0285,.0511,.00224 | true |
| 4.1 chain quadratic, span lemma | k=1..4, L=2; p=0, p>n | values −.125,−.1667,−.1875,−.2; norms² .25,.556,.875,1.2 ≤ (k+1)/3; p=0 reads as p=1 | true |
| 4.2 smooth convex bound | f=0; L=0; k=0..5, n=2k+1 | f=0: 0 vs `3LR²/(32(k+1)²)` fails; gaps .0625,.03125,.0208,.0156,.0125,.0104 vs .0234,.0205,.0159,.0128,.0107,.0092 | true, not vacuous |
| 4.2 strongly convex bound | L=μ; L=4, 25 with μ=1 | q=0: `R² ≤ R²` at k=0, then 0; q=1/3, 2/3; tail `Σ_{i>k} q²ⁱ = q²ᵏR²` | true |
| 5.1 TFAE | rotation by π/2; D=∅ | `⟨x−y, R(x−y)⟩ = 0 < ‖R(x−y)‖²`; all five vacuous on ∅ | true |
| 5.2 Minty, resolvents, prox | {(0,0)}; rotation graph; `{(Tz, z−Tz)}`; `g x = ⊤` | range {0}; `(I+γR)⁻¹`; resolvent at γ=1 is `Tz` uniquely; pinned subdifferential empty at ⊤ | true |
| 6.1 Fejér | C=∅, `xₙ = n e₁` | hypotheses vacuous, no weak cluster point | nonemptiness needed |
| 6.2 KM, PPA, FB, DR | rotation; normal cone of [1,∞) with Id | `‖½(I+R)‖ = 1/√2`; FB: `P(−2.5) = 1`; DR: `y ↦ y/2 + 1`, y→2, shadow→1; FB: `Cxₙ → Cz` holds without `inf θₙ > 0` | true |
| 7 PDHG gap, weak convergence | 1-D Check; start (100,100), pair (70,140); K=0 | max of lhs − rhs = −0.3563 at k=199, (0,0); 11720 vs 5780; first iterate (50.17, 44.81), slack 7975 | true; matches (5.10) |
| 7 route (C01) | displays (5.5)–(5.7) | M at (5.6), file page 53 = printed 212; (5.7) is a minimization problem | locator wrong |
| 8.1 barriers | −log; identity; ι empty | `v²/x² ≤ 1·v²/x²`; `1 ≤ ν·0` false; F=0, ν=0: 0 ≤ 0 | true |
| 8.2 barrier calculus | F=−log x−log(1−x); 0 with ν=−1 | `F′²/F″ = (1−2x)²/(x²+(1−x)²) < 1`; `0 + (−log)`: `1/x² ≤ 0` false | true |
| 8.3 barrier inequality | x=.07, y=.005; constant F, ν=0 | 0.858679 < 2; 0 < 0 false | true |
| 8.4 Newton decrement | `x − log x` at .6; `3x−log x−log(1−x)` at .3; U=(0,½), x=.45 | .16 ≤ .444; λ=.302, λ₊=.0705 ≤ .187; x₊=.6975 ∉ U | true |
| 8.5 central points | t=1, 10, 100; U=(0,∞), t=−1 | .381966, .090098, .009900; `−x − log x` unbounded below | true |
| 8.6 gaps | ν=0; zero space, ν<0; x⋆(t) ≤ 2/t | ν=0 gives DF=0, gap 0; bound negative against gap 0; .382 ≤ 2, .0901 ≤ .2, .0099 ≤ .02 | true |
| 8.7 path following | τ=.29, ½; k ≤ 79 | β=.126238, γ=.163762, 1/γ=6.1064; β(½)=.4464; t₁=.4632 ≥ .3963; t₄₀=850.82 ≥ 20.38; all four conclusions hold | true |

- Source locators checked against the text: 9 in Chambolle–Pock ((3.12) p. 178, (3.15), Theorems 4.3 and 4.4 p. 187, the conjugate-gradient remark p. 187, Algorithm 6 p. 212, (5.5), (5.6)/(5.7), Theorem 5.1 with (5.9)–(5.10) pp. 213–214) and 1 in Boumal (Lemma 6.15); 1 wrong (C01).
- Library declarations opened at the pin: `subdifferential` (TauCeti/Analysis/Convex/Subdifferential.lean:89), `fenchelConjugate` (TauCeti/Analysis/Convex/Conjugate.lean:119); a search of the pinned Mathlib and Tau Ceti for Wolfe steps, trust regions, maximal monotone sets, firm nonexpansiveness, the proximal-point algorithm and self-concordance finds no declaration. Mathlib's root `resolvent` is the spectral resolvent, another object.
- Cross-roadmap citations resolved on main: NewtonAndQuasiNewtonMethods 1.1, 3.1, 3.2, 4.1; FirstOrderOptimization 3.1, 3.2, 3.4, 4.2, 4.3; ConvexAnalysisAndDuality 4.4; InteriorPointMethods 1.1, 1.2, 2.1–2.4, 3.2, 3.4, 3.5, 4.1, 4.3; NonlinearProgrammingOptimality. The nine local copies agree with the owners' definitions. At open heads: ManifoldOptimization O4.2–O4.5 and VariationalAnalysisAndMetricRegularity 2.4 exist with the stated content.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. The automatic checks all passed on this head.
- Elaboration of `Suggested.lean` at the pins: 38 `sorry` warnings and nothing else; single `import Mathlib` plus two existing Tau Ceti modules; no `set_option`, no sorried data.
- Comparison of the 78 elaborated signatures with the README: the 15 declarations without `[CompleteSpace]` or another section instance are definitions (and `resolvent_mem`) that do not use it; every theorem that needs completeness or finite dimension carries it. Nothing changed.
- One-tactic probe, by reading: no sorried theorem closes in one tactic; the five proved statements are marked as checks in their docstrings and in the README.
- Headline theorems: the 38 remaining named headlines are all stated; none is declared not statable.

Overlap check: read InteriorPointMethods, FirstOrderOptimization, NewtonAndQuasiNewtonMethods (main), NewtonTypeMethodsAndAlgorithmicDifferentiation, VariationalAnalysisAndMetricRegularity, ManifoldOptimization (open), and KrylovMethodsAndOrthogonalPolynomials 4.4 (open); nothing shared. InteriorPointMethods lists barrier parameters and short-step path following as not treated; FirstOrderOptimization and ConvexAnalysisAndDuality list lower bounds, splitting, Minty and resolvents as outside; NewtonTypeMethodsAndAlgorithmicDifferentiation leaves line searches and trust regions to optimization; the Krylov lower bound is for polynomial methods on quadratics, another statement than 4.2. Ownership against the open pull requests was checked by object search over their heads.

Source independence: 10 passages compared with 2 sources (chambollepock2016, boumal2023), none shared; largest share Nesterov 2018, 19 of 53 source mentions; contents not compared with it (text and contents unreadable here). By the README's own locators, Layer 8 draws on §§5.1–5.3 of Nesterov out of their order (8.4 from §§5.1–5.2 between items of §5.3) and Layer 3 on Chapters 3 and 6 of Nocedal–Wright, so no run of layers maps one to one onto a run of chapters.

Research link: Layer 7 is Theorem 5.1 of Chambolle–Pock 2016, which rests on Chambolle–Pock 2011 and 2015 (chambollepock2016 lines 2377–2378); Layer 4 is the pair of lower bounds of Nesterov that Chambolle–Pock restate as Theorems 4.3–4.4 (lines 1120–1148); Layer 8 is Nesterov's path-following theory, per the README's locators. Rests on the README and chambollepock2016.

## Not verifiable

- Every locator into Nocedal–Wright 2006, Nesterov 2018 and Bauschke–Combettes 2017 (the sampled targets of 1.1–3.2, 4.1–4.2, 5.1–6.2 and 8.1–8.6): Springer books; the sources service resolves each DOI only to a paywalled page, and the sources cache holds no copy and no restatement with these theorem numbers. The mathematics was checked independently (table above).
- The two source misprints the README reports (Nocedal–Wright, Theorem 3.6, printed with `c₁ ≤ 1/2`; the display for `t₁` in Nesterov, p. 382): the counterexample and the derivation are correct, the printed text was not seen, so neither is entered under Source issues.
- Boumal, Lemma 6.15, "p. 130": the author's copy has the lemma with the stated content and says its page numbering differs from the printed book.
- Printed page numbers of Chambolle–Pock were inferred from the HAL copy (printed page = file page + 159); this agrees with every page the README cites except the one in C01.

## Source issues

- none

## For the human reviewers

- Not tested: Nesterov 2018 has the largest share of locators (19 of 53), then Nocedal–Wright 2006 (15) and Bauschke–Combettes 2017 (13); none could be read, so wording and arrangement were compared only against Chambolle–Pock and Boumal.
- Licence: the README (Prior formalization) names the pull request author's repository lean-NASC, `NASC/Optimization.lean`, with sorried analogues of six targets; it was not fetched, and the declaration names listed there differ from those in `Suggested.lean`.
