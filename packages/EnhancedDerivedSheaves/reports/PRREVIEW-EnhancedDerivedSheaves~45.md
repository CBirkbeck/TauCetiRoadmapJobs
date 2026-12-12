# Review of EnhancedDerivedSheaves (pull request #3923 at 509238c)

**Verdict:** accepted

**Summary.** An incremental re-review of the four lines changed since `02a8f0e`, together with the pull request's title and description read against this head. The two changed sentences of E5:abstract.6 apply the two format notes of the previous review: the cofinal functor of *realization_skeletalFiltration* is now called the forgetful functor, as in HA Lemma 1.2.4.17, and the pointer to Layer E5:descent now names *moduleDescent*, whose proof route is the descent form in question. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review, of `02a8f0e`, had no finding (no R01); its two format notes are accounted for here.

- N01 — repaired: "the forgetful functor to `Δ_{≤n}` from the finite poset of injective maps `[m] → [n]` is right cofinal, so this is a finite colimit (HA Lemma 1.2.4.17, p. 75)".
- N02 — repaired: "The descent form for an augmented cosimplicial ∞-category with left adjointable squares is HA Corollary 4.7.5.3 (p. 705), used in Layer E5:descent (*moduleDescent*)."

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| *realization_skeletalFiltration*, the cofinal functor (changed sentence) | `n = 0`, `n = 1` | `n = 0`: the poset is a point, as is `Δ_{≤0}`. `n = 1`: 3 objects `{0}`, `{1}`, `{0,1}` over 2 objects `[0]`, `[1]`; `{0}`, `{1}` both go to `[0]`, so not an inclusion | "forgetful functor" is right; agrees with HA Lemma 1.2.4.17 (HA line 2900) |
| the same, the colimit for `n = 1` | X a simplicial object, sets as a test | over the poset: pushout `X_0 ←d_1– X_1 –d_0→ X_0`; with `x = s_0 y` the two copies of `X_0` are identified, giving `X_0/(d_0 x ∼ d_1 x)`, the coequalizer over `Δᵒᵖ_{≤1}` | the two colimits agree |
| *unitCobarResolution*, pointer to *moduleDescent* (changed sentence) | `A → A`; the route of *moduleDescent* | Amitsur diagram constant with limit `Mod_A(C)`, `F = id` conservative; the route applies dual Barr–Beck–Lurie to the Amitsur cosimplicial diagram, the setting of HA Corollary 4.7.5.3 (HA line 26863) | the pointer names the target that uses the descent form |

The rows for the statements the diff does not touch stand as in the previous review, of `02a8f0e`.

- Changed passages: 2 sentences (README lines 1556 and 1562), each a wording change; no statement, heading, locator, *Needs* line or Lean declaration changed.
- Source locators checked against the text: 2 (HA Lemma 1.2.4.17; HA Corollary 4.7.5.3). The seeded sample (Sections 0.1–0.4) lies outside the change and was not re-verified.
- Citations inside the roadmap resolved: 1 (*moduleDescent*, Layer E5:descent, with its proof route and *Needs* line naming *barrBeckLurie*).
- Pull request's title and description against the head: unchanged and still accurate; the change of this head alters nothing they describe (35 changed lines against the base, 1 heading added, 0 removed, 0 Lean declarations added or removed; the order with the conflicting #1330 is stated).
- Record: nothing removed or renumbered by the change; no file changed outside the folder.
- Automatic checks at this head: all passed. Dependency check output: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the head: 10 warnings, each `declaration uses sorry`, nothing else. The file is unchanged since `02a8f0e`, so there was nothing new for the one-tactic probe or the `#check @name` comparison.

Overlap check: read QuasicoherentSheavesOnPrestacks and DerivedInfinityCategories (open), LocalizationOfDGCategories (open consumer), DerivedModuleAlgebra, AnalyticStacks and RefinedTraceMethods (main), as in the previous review; nothing shared. The change adds no object. The draft #1330 conflicts with this head in both files; the description states that it is rebased on this change. No cited id is dropped by an open pull request and this pull request drops none.

Source independence: changed passages only, 2 passages compared with 1 source (HA Lemma 1.2.4.17 and Corollary 4.7.5.3), none shared beyond the forced phrase "is right cofinal"; largest share Stacks project, 67 of about 280 source mentions counted by name (HA 57, HTT 44); contents not compared, since the change adds no layer.

Research link: the completion, repleteness and reconstruction layers carry out Bhatt–Scholze's pro-étale theory (2015) and the perfect h-descent of Bhatt–Scholze (2017); the new section is the monadic bar resolution of Lurie's Higher Algebra (2017, §4.7), consumed for bar resolutions of dg modules. Rests on the README's summary and consumers and on HA.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
