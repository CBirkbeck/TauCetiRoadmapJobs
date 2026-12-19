# Review of Varifolds (pull request #7019 at 3506a9d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read (`9d49247`), and the description has, so this round reads the pull request's title and description against the change and the head. The Varifolds row, the sentence that no target's statement changes, the "Left out" bullet on line-number locators and the title's count of fifteen roadmaps are each true of this head. Accepted, with no finding and no small correction; one format note, carried over, concerns text this change does not touch. Nothing is left for a human to decide.

## N01 — Untouched text: many locators are "line N" of a text extraction

Carried over. In `TauCetiRoadmap/Varifolds/README.md`, 104 lines (for example the end of 9.2, "Simon1983 line 7443–7454") cite a line of a text extraction, which a reader holding the book or the arXiv version cannot find. Most stand beside a theorem or section number. In a separate pull request, keep that number or the printed page and drop the line numbers. The description of this pull request says that it leaves the point out, and why.

## Previous findings

The previous review (of `9d49247`, the same pull request) had no finding (no R01) and no small correction. Its one format note, on the line-number locators, lies in untouched text and is written again as N01.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 9.1b Check 1 (the passage the description's Varifolds row describes), ball | Π a k-plane through 0, e ⊥ Π unit, V = v(Π + se, 1), a = 0; k = 2, s = 3, r = 5 | slice: 2-disc of radius (25 − 9)^{1/2} = 4, d(·, Π) ≡ 3; ℰ_h = 5^{−4}·9·π·16 = 144π/625 = 0.724 | README formula as written gives the same; after (s, r) ↦ (1.5, 2.5): 2.5^{−4}·2.25·π·4 = 0.724 | holds | none |
| 9.1b Check 1, cylinder, Π₀ = Π | same; C_r(0, Π) = {\|P_Π x\| < r} | whole 5-disc of Π + 3e, H² = 25π; value 5^{−4}·9·25π = 9π/25 = 1.131 | README ω_k s²/r² = 9π/25; after scaling 2.25π/6.25 = 1.131; ball ≤ cylinder: 0.724 ≤ 1.131 | holds | none |
| 9.1b Check 2, Π₀ = Π = ℓ_0 | ℝ², V = v(ℓ_α, 1), a = 0; α = π/3, α = π/2 | ball: r^{−3}·(2r³/3) sin²α = (2/3)(3/4) = 0.5 | cylinder: \|t\| < r/\|cos α\|, (2/3)(3/4)/(1/8) = 4; at π/2 the cylinder holds the whole line, ∫_ℝ t² dt = ∞ | holds | none |

The rows for the other statements stand as in the previous review, of `9d49247`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1b (the only section the pull request changes) | no other roadmap: *Needs:* Layer 1.3, Layer 3.2 of this roadmap | this head, 1.3 and 3.2 | yes: ‖V‖ as a measure on E carried by W; the weight of V_{x,λ} scales by λ^{−k} | no cross-roadmap citation in the changed section |

- Change since `9d49247`: 0 lines in the folder (the diff of the two heads restricted to the folder is empty; the head moved in PCurvature and PolynomialsOverFiniteFields only). Change against the merge base: 10 lines of the README, two bullets of the Checks of 9.1b; no heading, layer or Lean declaration added, removed or retitled.
- Title and description against the head: the title's "fifteen roadmaps (fourteen from their last reviews)" equals the fifteen roadmap folders the pull request changes (18 files, all inside them; nothing changed outside) and the table's fifteen rows, the fifteenth being the one the description says another review found. The Varifolds row ("name the cylinder's plane, and the height in the first has a letter of its own (values recomputed, unchanged)") matches the diff (`Π₀ = Π` added in both Checks, h → s in the first; values recomputed above). "Nothing here changes what a target states mathematically" holds for this folder. The "Left out" bullet on the line-number locators of Varifolds is true: 104 README lines still carry them. The description says the roadmaps are merged and revised; for Varifolds it removes no section or declaration and adds or drops no supplier. The shared-folders paragraph does not list Varifolds, and no other open pull request changes the folder. No sentence contradicted, no change unstated.
- Source locators opened this round: 0 (no passage changed; the locators of 9.1b were read by an earlier review). The seeded sample falls in no changed passage.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Varifolds/Suggested.lean`: 15 `declaration uses sorry` warnings and nothing else. The `#check` comparison was not repeated, since no declaration changed.
- Dependency check, output: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check, output: `sections: 0 finding(s)` against the merge base.
- Automatic checks: all passed at this head; the bare `import Mathlib` is a note about form and is not raised. The five names not found in the pinned libraries are this roadmap's own declarations in `Suggested.lean`.
- Overlaps: no other open pull request changes this folder. No id dropped, none cited that only an open revision defines, none added twice.

Overlap check: read GeometricCurrents, GeometricMeasureTheory and RiemannianGeometry/MinimalSurfaces as the earlier reviews recorded them; the change adds no object, so nothing new is shared; the height excess of a varifold is owned by Varifolds 9.1b; nothing shared.

Source independence: changed passages only: no passage changed since `9d49247`; the 2 changed Checks of the pull request were compared by an earlier review with the 3 sources 9.1b cites, nothing shared. Largest share Simon1983 (90 of 157 source-key mentions, as counted then). No layer added, removed or reordered, so the contents were not compared.

Research link: Layers 6–8 state the monotonicity, rectifiability and compactness theorems of Allard (1972) and the tangent cones, the inputs of Allard regularity; 9.1b's height excess is the quantity of Wickramasekera (2014, §5) and Edelen–Spolaor (2023, Theorem 3.1). Rests on the README and on those two texts as read.

Scope: mainstream mathematics — headline targets carried by Allard, Ann. of Math. 95 (1972) and Simon, Lectures on Geometric Measure Theory, Proc. Centre Math. Anal. ANU 3 (1983, read from its front matter); 9.1b cites Wickramasekera, Ann. of Math. 179 (2014) and Edelen–Spolaor, Ann. of Math. 198 (2023); journal venues as verified by the previous review, not reopened.

## Not verifiable

- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
