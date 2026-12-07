# Review of BordismFormalGroups (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f141f54`. The change moves the pointer "F3.1 identifies (V,VT) with (BP_*,BP_*BP)" out of F1.5's *Needs:* paragraph into a sentence of its own, so F1.5 no longer appears to need F3.1. The pointer is true: F3.1 proves that Hopf-algebroid isomorphism at Ravenel, Theorem 4.1.19, p. 113, which I checked at the text. There are no findings. One small correction and one format note concern untouched text a few lines further down in F1.5 and do not block. Nothing is left for a human to decide.

## C01 — Untouched text: README F1.5, line 554: ModularCurves does not consume the classification this sentence says F1.5 supplies to it

The sentence "This supplies ModularCurves' height-classification application." describes a supply that does not exist, so a reader who follows it to ModularCurves will not find F1.5 cited there. ModularCurves §7.3 (PD-5) uses Lazard's classification of one-dimensional formal groups of height two over an algebraically closed field. Its *Needs:* line calls that classification "a target of this section". The name BordismFormalGroups occurs nowhere in the ModularCurves README, either on main or at this head. The repair belongs to a separate pull request: either ModularCurves §7.3 cites F1.5 for the height-two case, or this sentence goes.

## N01 — Untouched text: README F1.5, lines 554–556: two consumer notes still run on from the classification's *Needs:* paragraph

The sentences about ModularCurves and about EllipticCurves' ownership follow "…not inputs of the statement." with no blank line, so they read as part of the *Needs:* paragraph. This change fixes the same problem for the F3.1 pointer at line 465. A blank line before line 554 would fix it here too.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| F1.5, line 465: F3.1 identifies (V,VT) with (BP_*,BP_*BP) | ranks over ℚ; p=2 in degrees 2, 4, 6; p=3 in degree 4 | VT: ranks 2, 3, 6 ({v₁,t₁}; v₁²,v₁t₁,t₁²; six monomials incl. v₂,t₂); V⊗V⊗ℚ: ranks 2, 3, 6; p=3: both rank 2 | consistent with Ravenel's rational step; F3.1 states the isomorphism | — |
| Right unit under the identification | Ravenel 4.1.18(iv) at n=1, Hazewinkel v₁=pℓ₁ | η_R(ℓ₁)=ℓ₀t₁+ℓ₁t₀^p=t₁+ℓ₁, so η_R(v₁)=v₁+pt₁: v₁+2t₁ (p=2), v₁+3t₁ (p=3); η_L(v₁)=v₁ | η_R≠η_L; agrees with the Checks of F1.5 and F3.1 | — |
| F3.1 locator: Ravenel Theorem 4.1.19, p. 113 | ravenel-green lines 6356, 6370–6397 | running head shows printed page 113; theorem states (π_*BP,BP_*BP)≅(V,VT); structure maps are Theorem 4.1.18 | locator and statement agree | — |
| F1.5 *Needs:*, lines 458–463: "nothing here uses F2 or F3" | inputs of the p-typical paragraph, lines 395–456 | uses FormalGroup, IsComm, the Lazard ring, log over L⊗ℚ, n-series, F1.2's Hopf algebroid; no spectrum; F3.1's *Needs:* lists F1.5 | only the edge F3.1→F1.5 remains; Layer 1 Dependencies (lines 601–605) agree | — |
| C01: F1.5 note, line 554, against ModularCurves §7.3 | ModularCurves README at this head and on main | "BordismFormalGroups": 0 occurrences in both; PD-5 *Needs:* (line 3456 at this head) calls the height-two classification "a target of this section" | the note names a consumer that does not consume | C01 |

- Source locators read at the text: 1 (ravenel-green Theorem 4.1.19 with Theorem 4.1.18, printed p. 113). None of the seeded targets falls in the changed or affected passages. The changed lines cite F1.1–F1.3 as inputs, and none of those changed.
- Cross-roadmap citations resolved: ModularCurves §7.3 at this head (heading line 3390, *Needs:* line 3456) and on main; EllipticCurves on main exists. The pointer agrees with the guide to the build at line 80.
- Earlier review: it was of another pull request and raised no findings. It kept one deferred item, D01, on the completion comparison with GeneralizedCohomology G3.9 in Layer 2. That text is untouched, and the change does not affect it.
- Automatic checks and Lean: the worker's checks all pass, and running them again here gives only the false positive set aside below. The dependency-direction check reports 51 roadmaps, 247 edges and 0 problems, with no UPWARD or CYCLE line. The diff restricted to folders this pull request does not own is empty. `Suggested.lean` is unchanged since `f141f54`. `lake env lean` gives three `sorry` warnings (lines 75, 90, 116) and nothing else.
- Record and pull request text: the change removes, renumbers or retitles no layer, heading, item or Lean declaration. The description lists BordismFormalGroups among the roadmaps where "a forward pointer or consumer note leaves the *Needs:* paragraph", which matches the head.
- Overlap check: read ChromaticHomotopyTheory, EllipticCohomology and GeneralAlgebraicKTheoryPartII (the list of closest roadmaps by results is empty). Each cites BordismFormalGroups F1–F3, F5 or F6, and none owns (V,VT) or BP_*BP, whose owner is F1.5/F3.1 here. The changed passage adds no owned object, and no open pull request drops an id this roadmap cites.
- Source independence: changed passages only. I compared 2 passages (lines 458–465) with 1 source (ravenel-green lines 6356–6397), and they share no wording beyond the notation (V,VT). The largest share of locators is ravenel-green, 63 of 91 parenthesised locators in the layers. The diff adds, removes and reorders no layer, so the arrangement was not compared.
- Research link: F1.5 and F3.1 give the p-typical formal-group algebra and its identification with BP_*BP (Quillen 1969, Adams 1974, as Ravenel Theorem 4.1.19 credits them). The Adams–Novikov and chromatic layers (F4–F6) build on this, through Landweber 1976 and Devinatz–Hopkins–Smith 1988. This rests on the README's sources and ravenel-green §4.1.

## Not verifiable

- none

Automatic checks set aside as false positives: run here without the pull request's list of owned folders, the check that a pull request changes nothing outside the roadmap folder under review flags the 41 other roadmap folders this pull request changes. All of them belong to the pull request, and nothing outside them changes.

## Source issues

- none

## For the human reviewers

- none
