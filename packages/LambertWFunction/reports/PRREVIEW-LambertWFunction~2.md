# Review of LambertWFunction (pull request #4657 at 0b13f56)

**Verdict:** accepted

**Summary.** Accepted: the change since the last review adds credits to outside Lean formalisations and sets `core = true`; it changes no statement, and the mathematical identifications it makes (the reparametrisation of 4.4, the integral form of 2.3, the case `y = 1` of 4.2) were recomputed and hold. There are three small corrections (one new: a sentence about PaperLib's second `W₀` that its current files contradict; two carried from the last review, not yet addressed) and one format note, none blocking. Ten source locators remain unverified against the text, and the relation to the outside formalisations is left to the human reviewers.

## C01 — The left-continuity lemma cited in 1.1 and 1.2 has a surjectivity hypothesis that the branches do not satisfy

Carried from the previous review; the text is unchanged (the `*Needs:*` lines of 1.1 and 1.2, lines 61–63 and 85–87, and the Mathlib contract, lines 610–611). An implementer who follows the route of 1.1 gets stuck on the left-hand lemma: at the pin, `StrictMonoOn.continuousWithinAt_left_of_surjOn` (`Mathlib/Topology/Order/MonotoneContinuity.lean`) asks for `SurjOn f s (Iio (f a))`, and the image of `W₀` is `[−1, ∞)`, so `−2 < W₀(a)` is never attained. The same holds for `−W₋₁`, whose image is `[1, ∞)`.

The smallest change: replace the left-hand lemma, in the two `*Needs:*` lines, the two routes and the Mathlib contract, by `StrictMonoOn.continuousWithinAt_left_of_image_mem_nhdsWithin` or `StrictMonoOn.continuousWithinAt_left_of_exists_between` from the same file.

## C02 — The negative control of 4.1 shows that a step of the route fails below `e`, not that the theorem does

Carried from the previous review; the Check is unchanged (line 294). It exhibits `L₁ − L₂ ≈ 1.00371 > W₀(2.5) ≈ 0.95859`, which is step (c) of the route and none of the three stated bounds, so a reader takes away that the stated lower bound fails at `2.5`. It does not: there the stated lower bound is `≈ 0.95601` and the bound `L₁ − L₂/2` is `≈ 0.96000`, both valid; only the bound with `e/(e − 1)` fails (`≈ 0.85278 < 0.95859`).

The smallest change: keep the Check and add the value that separates the theorem itself, for instance "at `x = 2.5` the upper bound with `e/(e − 1)` is `≈ 0.85278 < W₀(2.5) ≈ 0.95859`; the other two stated bounds still hold there".

## C03 — PaperLib's second `W₀` no longer has the value `0` off its domain

Two sentences of "Scope and ownership" say that `PaperLib.Real.lambertW0` is `0` off `[−1/e, ∞)`: "defined a second time, as `PaperLib.Real.lambertW0` with value `0` off its domain" (lines 546–547) and "(its second `W₀`, `lambertW0`, is `0` there)" (line 586). That was so at the commit the README used to name (`91adefe64`, where the definition is a case split returning `0`), but at the commit the description now gives for PaperLib (`1e485778`) `PrincipalLambertW.lean` defines `lambertW0 x := _root_.Real.lambertW x`, the `Function.invFunOn` branch, whose value off the domain is an unspecified choice like that of `Real.lambertW`. A reader comparing the junk-value conventions is misled; no statement of the roadmap depends on it.

The smallest change: in the first sentence say "defined a second time, as `PaperLib.Real.lambertW0`, equal by definition to `Real.lambertW`", and delete the parenthesis in the second.

## N01 — Three dependency lines list more, or less, than the routes use

Carried from the previous review, unchanged: the `### Dependencies` of Layer 5 names Layer 4, which no target of Layer 5 uses; the route of 5.3 takes `h = aʰ` from "5.2, fixed point" while its `*Needs:*` lists 1.1 only; the `*Needs:*` of 4.4 lists 1.3 and `Real.add_one_le_exp`, which its route does not use.

## Previous findings

- none: the previous report (of `318e611`) had no finding. Its two small corrections and its format note are not addressed at this head and are written again above as C01, C02 and N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.4, as the changed text identifies it with PaperLib's bounds through `u = 1/y + log y − 1` | `y = 2`; range of `u` over `y > 1`; direction of each `≤` | `u = 0.193147`; `−e^(−u−1) = −0.303265 = −e^(−1/2)/2`; `u′ = (y − 1)/y² > 0`, `u(1) = 0`, so `u` covers `(0, ∞)`; `c = 2/3` gives the upper bound, `c = 1` the lower | identification true | none |
| 2.3, as the changed text identifies it with `∫₀ˣ W₀ = e^W + xW − x − 1` | algebra with `W eᵂ = x`; `x = e` | `F(W) − F(0) = (W² − W + 1)eᵂ − 1 = xW − x + eᵂ − 1`; at `e`: `e + e − e − 1 = 1.718282 = F(1) − F(0)` | identification true | none |
| 4.2, as the changed text identifies `W₀(x) ≤ log(1 + x)` with its case `y = 1` | `y = 1`; `x = e`, `x = 0` | `log((x + 1)/(1 + log 1)) = log(1 + x)`; `1 ≤ 1.313262`; equality at `x = 0 = y log y` | identification true | none |
| 3.1 (changed section; cites FormalLagrangeInversion 7.2) | coefficients of `T = X e^T` | `1, 1, 3/2, 8/3, 125/24`, the Checks of the supplier's 7.2 | supplier states what is used | none |

The rows for the untouched statements stand as in the previous review, of `318e611`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | FormalLagrangeInversion 7.2 | yes, on main (`### 7.2 The tree function`) | yes: `PowerSeries.treeFunction_eq`, `T = X e^T` over a commutative `ℚ`-algebra, declared in that roadmap's `Suggested.lean` as `treeFunction A = X * (exp A).subst (treeFunction A)` | the supplier has reached main since the previous review |

- Outside declarations opened (the changed text's claims): 31 names in 8 PaperLib files at commit `1e485778`, and one file each of formal-papers-2023 (`07aeb630`), formal-papers-2024 (`ddfd8d4f`), formal-papers-2025 (`c35046c6`) and LMLExplore (`777fb057`); every file named is free of `sorry`, every credited name exists with the statement the README gives it, except the off-domain value of `lambertW0` (C03).
- Source locators checked against the text: none in the changed passages (the change adds no locator); the three Chatzigeorgiou locators of 4.4 stand as checked before.
- Cross-roadmap citations resolved: 1 (FormalLagrangeInversion 7.2, on main).
- Dependency check: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` (unchanged since `318e611`) elaborates, 14 `sorry` warnings and nothing else. Automatic checks: all passed.
- `metadata.toml`: `topic = "math.CA"`, `core = true`; real analysis of a special function, so the key is right.
- Pull request text: title and description agree with the head (new roadmap; supplier FormalLagrangeInversion on main; the PaperLib commit and the removal of `LambertWm1.lean` are stated; `core = true` stated); no change outside the folder against main.
- Filed text: none found.

Overlap check: read ExplicitExpLogBounds and RandomMappingsAndFunctionalGraphs (open), AnalyticCombinatoricsSingularityAnalysis and FormalLagrangeInversion (main); nothing shared. RandomMappingsAndFunctionalGraphs 3.1 takes the complex tree function near `1/e` from AnalyticCombinatoricsSingularityAnalysis 5.2 and does not state the Lambert function; ExplicitExpLogBounds does not mention it.

Source independence: changed passages only: 12 added passages compared with 5 outside developments (docstrings of the PaperLib files and of the four other repositories), none shared; largest share CorlessEtAl1996, 6 of 12 locator lines, as before; contents not compared again (the change adds, removes and reorders no layer), and the texts of CorlessEtAl1996 and HoorfarHassani2007 remain unread.

Research link: The headline bounds are Hoorfar–Hassani (2008) and Chatzigeorgiou (2013, used there for outage analysis in cooperative communications); the series, calculus and power tower follow Corless–Gonnet–Hare–Jeffrey–Knuth (1996). For `φ = exp` the tree function of AnalyticCombinatoricsSingularityAnalysis 5.2 is `−W₀(−z)`. Rests on the README and on Chatzigeorgiou2013 as read.

Scope: mainstream mathematics — real analysis of a classical special function (DLMF §4.13). Corless et al., Adv. Comput. Math. 5 (1996) 329–359, Springer, and Chatzigeorgiou, IEEE Commun. Lett. 17 (2013) 1505–1508, verified in Crossref; Hoorfar–Hassani, J. Inequal. Pure Appl. Math. 9(2) (2008), as cited in Chatzigeorgiou's reference list. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- CorlessEtAl1996 and HoorfarHassani2007: the ten locators into them remain unverified against the text, as in the previous review; the change adds none.
- The statements that a result is "not in PaperLib" (the bound `L₁ − L₂/2`, 4.2, 4.3, the divergence half of 3.1, the convexity of `W₀`, 2.3 in integral form, 5.2, 5.3): checked by search in the twelve Lambert and logarithmic-mean files of `PaperLib/Analysis/SpecialFunctions/` only, not in the whole library.
- lean-DLMF and atlas-lean: not opened (their paragraph changed only by dropping the commit ids).
- The journal page of Hoorfar–Hassani (JIPAM) could not be opened; its venue is taken from the reference list of Chatzigeorgiou2013 (Chatzigeorgiou2013 line 463).

## Source issues

- none

## For the human reviewers

- **Not tested.** CorlessEtAl1996 has the largest share of the locators (6 of 12 locator lines) and its text and table of contents could not be read: wording and arrangement were not compared with it. The same holds for HoorfarHassani2007.
- **Licence.** The pull request read Corless et al. from a University of Waterloo technical-report server and Hoorfar–Hassani from the Victoria University repository; neither host is in a licence class known to the sources service.
- **Licence.** `README.md` ("Prior formalization") says google-deepmind/formal-papers, formal-papers-2023/2024/2025 and LeanMachineLearning/LMLExplore (all Apache-2.0) already prove much of Layers 1–4. `lambertW` is a name PaperLib and LMLExplore also use (`Real.lambertW`); definitions and statements here differ.
- **Downstream use.** The README names no downstream consumer in Tau Ceti; 5.2 (the power tower) is, by the pull request's account, stated in its source without proof and proved in the README.
