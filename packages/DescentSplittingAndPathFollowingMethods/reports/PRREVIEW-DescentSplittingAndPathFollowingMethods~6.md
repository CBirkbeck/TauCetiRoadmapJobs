# Review of DescentSplittingAndPathFollowingMethods (pull request #3231 at 4fc7ff9)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 46 lines changed since `a58153f`: no finding, new or carried, no small correction, and one format note that does not block. The change names SpectralSteepestDescent §5.1 as the owner of the descent lemma used in 2.2, replaces the false negative control of 8.7 at `c = 0` by a true one on the start condition, and adds the boundary with KrylovMethodsAndOrthogonalPolynomials §§4.1 and 4.4; each was checked against the cited roadmap on main or recomputed. The three Springer books that carry most locators, and the journal numbering of Chambolle–Pock, could still not be read and are left to the human reviewers.

## N01 — In the *Needs* line of 2.2, "the segments [xₖ, xₖ + pₖ] inside the R₀-thickening" can be read as saying every such segment lies in the thickening

Only the steps with `γΔₖ < R₀` are guaranteed to stay inside it (`xₖ` is in the sublevel set and `‖pₖ‖ ≤ γΔₖ`), and the hypotheses of 2.2 put no relation between `γΔmax` and `R₀` (lines 197–200). The route needs the Taylor bound only for small radii, so the sentence is true when read restrictively; "on those segments [xₖ, xₖ + pₖ] that lie inside the R₀-thickening (in particular when γΔₖ < R₀)" would remove the other reading.

## Questions for the author

- 6.2, forward–backward: does Bauschke–Combettes, Theorem 26.14(ii), assume `inf θₙ > 0` for `Cxₙ → Cz`? The book was not readable here. The statement is true without it (review of `e441923`), so if the source has the extra hypothesis the item is an adaptation and should carry its route.
- 6.2, Douglas–Rachford: is the weak convergence of the shadow sequence `J(γB)yₙ` within "Theorem 26.11(i)–(iii)", or a later item of that theorem? Same obstacle.
- 8.7, the new Check at `c = 0` (lines 623–627): is the bound `λ₊ ≤ λ²(1 + λ + λ/(1 + λ + λ²))` for the step with damping `1/(1 + ξ)` the content of Nesterov's Lemma 5.2.2 at `γ = 0`, or of the theorem on the intermediate Newton step that the lemma uses? The book was not readable here; the claim itself was recomputed (table below).

## Previous findings

The previous report (of `a58153f`) had no finding, no small correction and no format note; there is nothing to account for. Its two questions for the author are repeated above, since the change does not bear on them.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2 *Needs* and the new supplier contract: SpectralSteepestDescent §5.1 gives the two-sided Taylor bound | that README on main, 5.1 (lines 408–421); `f = x²/2`, K = 1, x = 1, p = −½, for f and −f | §5.1 states `f(x+h) ≤ f x + f′(x)h + (L/2)‖h‖²` on a segment; f: 1/8 ≤ 1/8; −f: −1/8 ≤ 1/8; so `|…| = 1/8 = (K/2)p²` | section, hypotheses and conclusion as cited; `‖f′(y) − f′(x)‖ = ‖∇f(y) − ∇f(x)‖` holds in a Hilbert space |
| 2.2 theorems (`IsTrustRegionRun.*`), cited by the changed line | Lean hypotheses read: `DifferentiableOn` and `LipschitzOnWith K (∇ f)` on the open `R₀`-thickening | open set gives differentiability at each segment point; segment inside when `γΔₖ < R₀` | hypotheses suffice for §5.1 on the segments the route uses; see N01 |
| 8.7 negative control, start condition | F = −log x − log(1−x), c = x, τ = 0.29, x₀ = 0.9 | β = 0.126238, γ = 0.163762, λ_F(x₀) = 0.88345, t₁ = 1.64770, x₁ = 0.83222, λ[t₁c+F](x₁) = 1.05365 | as stated (0.883, 1.648, 0.832, 1.054 > β) |
| 8.7 Check at c = 0 | same F, c = 0, τ ∈ {0.02, 0.1, 0.29, ½}, 1999 grid starts with λ_F(x₀) ≤ β, k ≤ 200 | t stays 0; `‖c‖⋆ = 0` makes the t bound 0 ≤ 0 and the gap bound 0 ≤ x/0 = 0; max of λ_F(xₖ) − β: −4.158·10⁻⁴ (τ = 0.02), all negative; β(β)/β ≤ 0.77 at τ = ½ | true; `c ≠ 0` not needed for truth, as the text now says |
| Boundary sentence on KrylovMethodsAndOrthogonalPolynomials §§4.1, 4.4 | that README on main, lines 594–608 and 752–791; [α, β] = [1, 3], k = 1 | 4.1: size k+1, spectrum in [α, β], every `y ∈ K_k` has energy error ≥ `T_k(σ)⁻¹‖e₀‖_A ≥ qᵏ‖e₀‖_A`; V = ½, q = 0.268 ≤ ½; 4.4 heavy ball via 4.1 | as cited (∀k ∃A); 4.2 here is ∃f ∀k on ℓ² and ∀k ∃f with a 1/k² bound: different statements |

The rows for all other statements stand as in the previous review, of `a58153f`: the diff changes no statement and `Suggested.lean` is unchanged.

- Source locators checked against the text: none; the changed passages cite two roadmaps and one Nesterov lemma, which is not readable here. Of the seeded sample only 8.7 falls in a changed passage, and its locators are in Nesterov.
- Library declarations opened at the pin: `IsTrustRegionRun.frequently_norm_gradient_lt`, `IsTrustRegionRun.tendsto_norm_gradient`, `dualLocalNorm`, `pathFollowingStep`, `pathFollowingSeq_spec` in `TauCetiRoadmap/DescentSplittingAndPathFollowingMethods/Suggested.lean` (lines 155–190, 707–749); no descent lemma for a segment-Lipschitz derivative in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 2 new (SpectralSteepestDescent §5.1, KrylovMethodsAndOrthogonalPolynomials §§4.1 and 4.4, both on main); none found nowhere. FirstOrderOptimization on main cites the same §5.1 for the descent lemma, so the lemma has one owner.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. Neither new roadmap cites this one. No change outside the folder.
- Automatic checks rerun on this head: all pass.
- Elaboration of `Suggested.lean` at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): 38 `sorry` warnings and nothing else.
- Pull request text against this head: title and description accurate; they name SpectralSteepestDescent §5.1 as the fifth supplier on main and the Krylov boundary, and the counts (43 headlines, 38 `sorry`, 5 proved) stand. The heading "Beyond this roadmap" lost a parenthesis; nothing links to its old anchor.
- Headline theorems and padding: unchanged since the previous review.

Overlap check: read InteriorPointMethods, FirstOrderOptimization, NewtonAndQuasiNewtonMethods (main), ManifoldOptimization, HypergradientsAndBilevelOptimization, StiefelPolarRetraction (open; it excludes line searches and also consumes SpectralSteepestDescent §5.1), and SpectralSteepestDescent §5.1 and KrylovMethodsAndOrthogonalPolynomials §§4.1, 4.4 (main) for the changed passages; the descent lemma is shared and its owner is SpectralSteepestDescent, cited here; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 5 passages compared with 0 sources (they cite two roadmaps on main; the contract repeats the formula of SpectralSteepestDescent §5.1, which the mathematics forces, and the other wording differs), none shared; largest share Nesterov 2018, 20 of 54 source mentions; contents not compared again (the diff adds, removes or reorders no layer; Nesterov's text and contents remain unreadable here).

Research link: Layer 7 is Theorem 5.1 of Chambolle–Pock 2016, which rests on Chambolle–Pock 2011 and 2015 (chambollepock2016 lines 2377–2378); Layer 4 is the pair of lower bounds of Nesterov that Chambolle–Pock restate as Theorems 4.3–4.4 (lines 1120–1148); Layer 8 is Nesterov's path-following theory, per the README's locators. Rests on the README and chambollepock2016.

## Not verifiable

- The journal numbering of Chambolle–Pock, *Acta Numerica* 25 (that the display of Algorithm 7 is (5.6) and the metric (5.7), p. 213): only the authors' HAL deposit is readable here.
- Every locator into Nocedal–Wright 2006, Nesterov 2018 and Bauschke–Combettes 2017 (the sampled targets of 1.1–3.2, 4.1, 5.1–6.2 and 8.1–8.7, and the new mention of Lemma 5.2.2 in the Check of 8.7): Springer books, paywalled, no copy in the sources cache; unchanged from the earlier reviews, which checked the mathematics independently.
- The two source misprints the README reports (Nocedal–Wright, Theorem 3.6; Nesterov, p. 382): the printed text was not seen, so neither is entered under Source issues.
- Boumal, Lemma 6.15, "p. 130": the author's copy says its page numbering differs from the printed book.

## Source issues

- none

## For the human reviewers

- Not tested: Nesterov 2018 has the largest share of locators (20 of 54), then Nocedal–Wright 2006 and Bauschke–Combettes 2017; none could be read, so wording and arrangement were compared only against Chambolle–Pock and Boumal.
- Licence: the README (Prior formalization) names the pull request author's repository lean-NASC, `NASC/Optimization.lean`, with sorried analogues of six targets; it was not fetched, and the declaration names listed there differ from those in `Suggested.lean`.
- Not tested: README lines 466–467 state how the printed *Acta Numerica* article numbers displays (5.6)–(5.7); only the HAL copy was read, where the numbering differs as the README says.
