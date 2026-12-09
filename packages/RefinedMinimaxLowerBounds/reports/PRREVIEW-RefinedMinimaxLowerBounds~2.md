# Review of RefinedMinimaxLowerBounds (pull request #3301 at 200aa58)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the six lines changed since `80c321e`: the two Tau Ceti file names in the supplier contracts and the one Tau Ceti import now point at the modules that hold the declarations at the new pins, and `Suggested.lean` elaborates with `sorry` as its only warning. The previous review's one small correction and five format notes are untouched by the change and are repeated below; none blocks. Left for humans as before: the five locators into Duchi's lecture notes could not be read from a legal copy.

## C01 — The supplier contract quotes Mathlib's `minimaxRisk` with a composition that is not the one in the library

A reader who copies the quoted body gets an ill-typed term, and cannot tell which composition the routes should unfold. In the Mathlib contract (README lines 489–491) the body is given as `⨆ θ, ∫⁻ y, ℓ θ y ∂((κ ∘ₘ P) θ)`. At the pin, the definition in `Mathlib/Probability/Decision/Risk/Defs.lean` has `∂((κ ∘ₖ P) θ)`, the composition of kernels; `κ ∘ₘ P` takes a measure on the right and does not apply to the kernel `P`. The Conventions write the same risk correctly as `κ ∘ₘ P θ`. Replace `(κ ∘ₘ P) θ` by `(κ ∘ₖ P) θ` in the contract, and say once that it equals `κ ∘ₘ P θ`, which the routes use.

## N01 — "For `d`, `n ≥ 1`" in 3.1 reads as if `d ≥ 1` were assumed

In 3.1 (README line 309) the Lean statement has only `1 ≤ n`, and the Check `d = 0` treats `d` as unrestricted. Writing "for every `d`, for `n ≥ 1`" removes the ambiguity.

## N02 — The Lean section comment of Layer 3 has another title than the README

`Suggested.lean` line 141 has `Layer 3: consumers`; the README has `Layer 3: three models`.

## N03 — One Nonparametric name is written with a partial namespace

`MathematicalStatisticsNonparametric.mutualInfoUniform_le` (README lines 138, 266, 279, 535) is neither the bare name used for every other declaration of that roadmap nor its full name `TauCetiRoadmap.MathematicalStatisticsNonparametric.mutualInfoUniform_le`. One style throughout would help a reader searching for it.

## N04 — The section holding the two copied definitions of 2.4 declares variables nothing uses

`Suggested.lean` lines 45–46 keep `Y` with `[PseudoMetricSpace Y] [MeasurableSpace Y] [BorelSpace Y]`; neither `uniformMixture` nor `mutualInfoUniform` mentions `Y`. The first copied section has an unused `Y` as well.

## N05 — The second Check of 3.2 could give its value exactly

"About `0.5925`" (README line 380) is `16/27 = 0.59259…`, attained at `p = (1/3, 2/3)`: for `k = n = 2` the expected error is `2p(1 − p)(1 + |1 − 2p|)`. It is the same number as the `k = n = 3` value in the same bullet; saying so, with the maximiser, makes the Check recomputable.

## Questions for the author

- 2.1 is attributed to Yang and Barron through Duchi's notes only. Could it carry a locator into Yang–Barron (1999) itself, the refereed source, beside the notes? Neither text was read: the notes were not readable from a legal copy, and the README gives no locator into the article.

## Previous findings

- The previous review (of `80c321e`) had no finding (no R-numbered remark). Its small correction C01 and format notes N01–N05 concern text this change does not touch; each stands at this head and is written again above under the same number.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 `categorical_minimaxRisk_l1` (uses the re-pointed `categoricalMeasure`) | pin definition; `k = n = 2` | `categoricalMeasure p = ∑ i, p.weights i • dirac i`, mass of `{i}` is `p i`; lower `√1/32 = 0.03125`, empirical-frequency worst case `max 2p(1−p)(1+|1−2p|) = 0.592593 = 16/27`, upper `1` | holds; statement elaborates with the new import | none |
| Contract `etvDist_eq_two_mul_iSup_sub` (re-pointed file) | statement at the pin; two Diracs | pin: `μ univ = ν univ → etvDist μ ν = 2 * ⨆ A measurable, μ A − ν A`, as the README says; `δ₀, δ₁`: `2·1 = 2` | agrees | none |
| Contract `minimaxRisk` | body at the pin | README `(κ ∘ₘ P) θ`; pin `(κ ∘ₖ P) θ` | quotation inexact, as before | C01 |

The rows of the previous review for the untouched statements (1.1–1.4, 2.1, 3.1, 3.3, the Conventions, the Examples and the copied definitions) stand as in the previous review, of `80c321e`.

- Changed passages: 3 (two file names in the Tau Ceti contract, one import), each checked at the pins: `TauCeti/MeasureTheory/Measure/TotalVariation/Basic.lean` declares `etvDist_eq_two_mul_iSup_sub`; `TauCeti/Probability/Distributions/Categorical/Basic.lean` declares `categoricalMeasure`; the old single-file modules no longer exist.
- Other contract files re-resolved at the new pins: 9 (Mathlib `Risk/Defs.lean`, `TotalVariation/Defs.lean`, `KullbackLeibler/DataProcessing.lean`, `Gaussian/Multivariate.lean`; Tau Ceti `Pinsker.lean`, `ChainRule.lean`, `Finite.lean`, `Convex.lean`, `MeasurableSpace/StdSimplex.lean`), all present with the named declarations.
- Cross-roadmap citations re-resolved on main: MathematicalStatisticsNonparametric 1.2, 1.3, 1.4, 2.2, 2.4, 2.5, 2.6 with their ten named declarations, and MathematicalStatisticsAsymptotic 7.5; the three copied definitions are still identical to Nonparametric's bodies.
- Source locators: none in the changed passages; the seeded sample falls outside them and stands as verified or listed as not verifiable in the previous review.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the new pins, `sorry` the only warning (8 theorems); no declaration lost a section binder.
- Pull request text: the description names the import `TauCeti.Probability.Distributions.Categorical.Basic`, as the head has it; title and description agree with the head. The pull request changes nothing outside the roadmap folder.
- No other open pull request changes this roadmap, and none drops an id it cites.

Overlap check: read MathematicalStatisticsNonparametric, RenyiDivergenceAndPrivacy, MathematicalStatisticsHighDimensional (as in the previous review; the change adds no object); shared objects `chiSqDiv`, `uniformMixture`, `mutualInfoUniform`: owner MathematicalStatisticsNonparametric (1.2, 2.4), copied here under this roadmap's namespace and declared as copies; nothing else shared.

Source independence: changed passages only: 3 passages (library file names and an import), no source wording involved, none shared; no layer added, removed or reordered, so the arrangement was not compared again. Largest share Duchi's lecture notes, 5 of 10 locators; its text and table of contents could not be read.

Research link: Layer 1 generalises the distance-based Fano inequality of Duchi–Wainwright (2013) and the f-divergence bounds of Guntuboyina (2011); Layer 2 is the covering bound of Yang–Barron (1999); 3.2 is the rate in Canonne (2020). Rests on the README's references and the three texts read.

## Not verifiable

- Duchi, Thm 10.1.1, p. 258 (1.1): no legal copy readable; the course URL is not accepted as an author's page.
- Duchi, Lemma 8.5.2 and (8.5.2), pp. 195–196 (1.4): same text.
- Duchi, Prop 8.7.1, p. 206, and Cor 8.7.2, p. 207 (2.1): same text. The three statements were verified by computation in the previous review, not against the notes.
- Yang–Barron (1999): cited without a locator; not opened.
- The three outside Lean developments described in the scope section (Causalean, atlas-lean, lean-CKSD): not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Duchi's lecture notes carry 5 of the README's 10 source locators (1.1, 1.4, 2.1); no legal copy was readable, so wording and arrangement were not compared with them.
- **Licence.** The same notes are unpublished course notes cited by a dated version (December 6, 2023) and printed page (README References); whether such a source is acceptable for three targets is yours to decide.
- **Scope.** The roadmap extends Layers 1 and 2 of MathematicalStatisticsNonparametric (on main) under its own title rather than as a "Part II" of it; its summary and scope section say where that roadmap stops.
- **Licence.** The scope section describes three public Lean developments and says none is used; they were not opened, so `Suggested.lean` was not compared with them.
