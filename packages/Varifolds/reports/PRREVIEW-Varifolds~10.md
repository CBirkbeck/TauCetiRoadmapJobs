# Review of Varifolds (pull request #7019 at 9d49247)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read (`635f4b1`), so this round checks the pull request's title and description against the change and the head. The Varifolds row of the description, the sentence that no target's statement changes, and the "Left out" bullet on line-number locators are each true of this head; the title's count of fifteen roadmaps matches the fifteen folders changed. Accepted, with no finding and no small correction; one format note, carried over, concerns text this change does not touch. Nothing is left for a human to decide.

## N01 — Untouched text: many locators are "line N" of a text extraction

Carried over. In `TauCetiRoadmap/Varifolds/README.md`, 104 lines (for example the end of 9.2, "Simon1983 line 7443–7454") cite a line of a text extraction, which a reader holding the book or the arXiv version cannot find. Most stand beside a theorem or section number. In a separate pull request, keep that number or the printed page and drop the line numbers. The description of this pull request says that it leaves the point out, and why.

## Previous findings

The previous review (of `635f4b1`, the same pull request) had no finding (no R01) and no small correction. Its one format note, on the line-number locators, lies in untouched text and is written again as N01.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 9.1b Check 1 (the passage the description's Varifolds row describes), ball | Π a k-plane through 0, e ⊥ Π unit, 0 < s < r, V = v(Π + se, 1), a = 0; k = 1, s = 1/2, r = 1 | slice: k-disc of radius (r² − s²)^{1/2}, d(·, Π) ≡ s; ℰ_h = r^{−k−2} s² ω_k (r² − s²)^{k/2} = 0.25·2·0.866 = 0.433 | README formula, as written; bullet ℰ_h ≤ ℰ^cyl: 0.433 ≤ 0.5 | holds | none |
| 9.1b Check 1, cylinder, Π₀ = Π | same; C_r(0, Π) = {\|P_Π x\| < r} | whole r-disc of Π + se, Hᵏ = ω_k r^k; value r^{−k−2}·s²·ω_k r^k = ω_k s²/r² = 0.5 | as written; degree 0 under (s, r) ↦ (s/λ, r/λ), as is the ball value (−k−2+2+k = 0) | holds | none |
| 9.1b Check 2, Π₀ = Π = ℓ_0 | ℝ², V = v(ℓ_α, 1), a = 0; α = π/4, α = π/2 | ball: r^{−3}·(2r³/3) sin²α = (2/3) sin²α = 0.333 at π/4 | cylinder: \|t\| < r/\|cos α\|, (2/3) sin²α/\|cos α\|³ = 0.943 at π/4; ∫_ℝ t² dt = ∞ at π/2 | holds | none |

The rows for the other statements stand as in the previous review, of `635f4b1`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1b (the only section the pull request changes) | no other roadmap: *Needs:* Layer 1.3, Layer 3.2 of this roadmap | this head, 1.3 and 3.2 | yes: ‖V‖ as a measure on E carried by W; the weight of V_{x,λ} scales by λ^{−k} | no cross-roadmap citation in the changed section |

- Change since `635f4b1`: 0 lines in the folder (the diff of the two heads restricted to the folder is empty). Change against the merge base: 10 lines, two bullets of the Checks of 9.1b; no heading, layer or Lean declaration added, removed or retitled.
- Title and description against the head: the title's "fifteen roadmaps" equals the fifteen roadmap folders the pull request changes (18 files, all inside them; nothing changed outside). The Varifolds row ("name the cylinder's plane, and the height in the first has a letter of its own (values recomputed, unchanged)") matches the diff (`Π₀ = Π` added in both Checks, h → s in the first; values recomputed above). "Nothing here changes what a target states" holds for this folder. The "Left out" bullet on the line-number locators of Varifolds is true: 104 README lines still carry them. The description says the roadmaps are on main and revised, removes no section and adds or drops no supplier of Varifolds. No sentence contradicted, no change unstated.
- Source locators opened this round: 0 (no passage changed; the four locators of 9.1b were read by the previous review). The seeded sample falls in no changed passage.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Varifolds/Suggested.lean`: 15 `declaration uses sorry` warnings and nothing else. The `#check` comparison was not repeated, since no declaration changed.
- Dependency check, output: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; the bare `import Mathlib` is a note about form and is not raised. The five names not found in the pinned libraries are this roadmap's own declarations in `Suggested.lean`.
- Overlaps: one other open pull request (a metadata change marking core roadmaps) changes this folder and merges cleanly. No id dropped, none cited that only an open revision defines, none added twice.

Overlap check: read GeometricCurrents, GeometricMeasureTheory and RiemannianGeometry/MinimalSurfaces as the previous review recorded them; the change adds no object, so nothing new is shared; the height excess of a varifold is owned by Varifolds 9.1b; nothing shared.

Source independence: changed passages only: no passage changed since `635f4b1`; the 2 changed Checks of the pull request were compared by the previous review with the 3 sources 9.1b cites, nothing shared. Largest share Simon1983 (90 of 157 source-key mentions, as counted then). No layer added, removed or reordered, so the contents were not compared.

Research link: Layers 6–8 state the monotonicity, rectifiability and compactness theorems of Allard (1972) and the tangent cones, the inputs of Allard regularity; 9.1b's height excess is the quantity of Wickramasekera (2014, §5) and Edelen–Spolaor (2023, Theorem 3.1). Rests on the README and on those two texts as read.

Scope: mainstream mathematics — headline targets carried by Allard, Ann. of Math. 95 (1972) and Simon, Lectures on Geometric Measure Theory, Proc. Centre Math. Anal. ANU 3 (1983, read from its front matter); 9.1b cites Wickramasekera, Ann. of Math. 179 (2014) and Edelen–Spolaor, Ann. of Math. 198 (2023); journal venues as verified by the previous review, not reopened.

## Not verifiable

- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
