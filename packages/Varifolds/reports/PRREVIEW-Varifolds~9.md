# Review of Varifolds (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `cb36662`. The change rewrites the first two Checks of 9.1b so that the plane of the cylinder is named (Π₀ = Π) and the height in the first Check has its own letter s; I recomputed every value in both Checks (the k-disc of radius `(r² − s²)^{1/2}`, both excesses, the invariance under dilation, the tilted line in ℝ² for the ball and for the strip, including α = π/2) and each holds and agrees with the bullets of 9.1b it illustrates. Accepted, with no finding and no small correction; one format note, carried over, concerns text this change does not touch. Nothing is left for a human to decide.

## N01 — Untouched text: many locators are "line N" of a text extraction

Carried over. In `TauCetiRoadmap/Varifolds/README.md`, 104 lines (for example the end of 9.2, "Simon1983 line 7443–7454") cite a line of a text extraction, which a reader holding the book or the arXiv version cannot find. Most stand beside a theorem or section number. In a separate pull request, keep that number or the printed page and drop the line numbers. The description of this pull request says that it leaves the point out, and why.

## Previous findings

The previous review (of `56298b1`, the same pull request; this folder has not changed since) had no finding and no small correction. Its one format note, on the line-number locators, lies in untouched text the change does not affect and is written again as N01. The two format notes of the review before it are in the state that review recorded: the cylinder's plane and the letter of the height are repaired ("0 < s < r and V = v(Π + se, 1), a = 0, Π₀ = Π"; "Π₀ = Π = ℓ_0 and a = 0").

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 9.1b Check 1, ball (changed) | Π a k-plane through 0, e ⊥ Π unit, 0 < s < r, V = v(Π + se, 1), a = 0 | slice {p + se : \|p\|² + s² < r²}: k-disc of radius (r² − s²)^{1/2}; d(·, Π) ≡ s | ∫ d² d‖V‖ = s² ω_k (r² − s²)^{k/2}; ℰ_h = r^{−k−2} s² ω_k (r² − s²)^{k/2}, as written | holds | none |
| 9.1b Check 1, cylinder (changed) | same, Π₀ = Π, C_r(0, Π) = {\|P_Π x\| < r}; a = 0 ∈ Π₀ | slice {p + se : \|p\| < r}: the whole r-disc, Hᵏ = ω_k r^k | r^{−k−2} · s² · ω_k r^k = ω_k s²/r², as written | holds | none |
| 9.1b Check 1, dilation law (changed) | (s, r) ↦ (s/λ, r/λ); V_{0,λ} = v(Π + (s/λ)e, 1) | ball value: degree −k−2 + 2 + k = 0 in (s, r) | cylinder value ω_k s²/r²: degree 0; both unchanged | holds | none |
| 9.1b Check 1 against the bullet ℰ_h ≤ ℰ^cyl | k = 1, s = 1/2, r = 1; k = 2, s = 3, r = 5 | 0.25·2·0.866 = 0.433; 5⁻⁴·9·π·16 = 0.724 | 2·0.25 = 0.5; π·9/25 = 1.131; both larger | holds | none |
| 9.1b Check 2, ball (changed) | ℝ², k = 1, V = v(ℓ_α, 1), ℓ_θ = span(cos θ, sin θ) (Conventions), Π₀ = Π = ℓ_0, a = 0 | d(t(cos α, sin α), ℓ_0) = \|t sin α\| | r^{−3} · (2r³/3) sin²α = (2/3) sin²α, independent of r | holds | none |
| 9.1b Check 2, cylinder (changed) | same; strip {\|x_1\| < r} | ℓ_α ∩ strip: \|t\| < r/\|cos α\|; all of the line when α = π/2 | r^{−3}·(2/3)(r/\|cos α\|)³ sin²α = (2/3) sin²α/\|cos α\|³; α = π/2: ∫_ℝ t² dt = ∞; α = π/4: 0.943 ≥ 0.333 | holds | none |
| 9.1b Check 3 (untouched; "the same V" as the changed Check 2) | Π = ℓ_0 ∪ ℓ_{π/2}, Π₀ = ℓ_0 | distance \|t\| min(\|sin α\|, \|cos α\|) | (2/3) min(sin²α, cos²α)/\|cos α\|³; α = π/2: integrand 0, value 0 | holds | none |
| 9.1b, Wickramasekera2014 Section 5, p. 21 (cited by the section of the changed text) | Wickramasekera2014 line 1287–1312, printed page 21 | Ê_V = (∫_{ℝ × B_1} \|x_1\|² d‖V‖)^{1/2}: cylinder over the unit ball of {x_1 = 0} | square root of the unnormalised cylinder version, r = 1, a = 0, Π = Π₀ a hyperplane, as written | holds | none |
| 9.1b, Simon1983 Lemma 22.2, p. 112 | Simon1983 line 3801–3812 (printed page 112) | lemma relating tilt-excess at ρ/2 to height about a subspace T; mean-curvature term in Remark 22.3 | matches the README's description; display formula lost in the OCR | holds | none |
| 9.1b, EdelenSpolaor2023 Section 2.1, p. 6, and Theorem 3.1, p. 10 | EdelenSpolaor2023 line 244–252 (printed page 6), line 398–406 (printed page 10) | ∫_{B_1} d_V² dμ_M for an n-plane V; ∫_{B_1} d_{S_λ}² dμ_M for the leaves S_λ | unnormalised, on B₁, relative to a plane and to the leaves, as written | holds | none |
| Headline theorems (15; no declaration changed) | elaboration of `TauCetiRoadmap/Varifolds/Suggested.lean` | 15 `declaration uses sorry` warnings | no other message | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1b (Checks changed) | no other roadmap: *Needs:* Layer 1.3, Layer 3.2 of this roadmap | this head, 1.3 and 3.2 | yes: ‖V‖ as a measure on E carried by W; the weight of V_{x,λ} scales by λ^{−k} | no cross-roadmap citation in the changed section |

- Record: the README at the merge base and at this head differ only in two bullets of the Checks of 9.1b; all 9 layers present, no heading added, removed or retitled, no Lean declaration changed.
- Conventions read for the recomputation: ℓ_θ, ω_k (ω_1 = 2), η_{x,λ}(y) = λ⁻¹(y − x), the weight scaling of 3.2, the definitions of ℰ_h and ℰ^cyl in 9.1b.
- Source locators opened: 4 (Wickramasekera2014 §5, p. 21; Simon1983 Lemma 22.2, p. 112; EdelenSpolaor2023 §2.1, p. 6, and Theorem 3.1, p. 10). The changed lines add no locator. Of the seeded sample only 9.1b lies in changed or affected text.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged since the merge base): 15 sorry warnings and nothing else. The `#check` comparison was not repeated, since no declaration changed.
- Dependency check, output: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; the bare `import Mathlib` is a note about form and is not raised. The five names not found in the pinned libraries are this roadmap's own declarations in `Suggested.lean`.
- Files outside the folder: none besides the roadmap folders this pull request owns. One other open pull request (a metadata change marking core roadmaps) changes this folder and merges cleanly. No id dropped, none added twice.
- Title and description: the Varifolds row ("name the cylinder's plane, and the height in the first has a letter of its own (values recomputed, unchanged)") and the "Left out" bullet on the line-number locators were read against the diff; both are true, and no section, declaration or supplier change goes unstated.

Overlap check: read GeometricCurrents, GeometricMeasureTheory and RiemannianGeometry/MinimalSurfaces (main), searched for a height excess and for their statements about varifolds: none defines a height excess (no occurrence of the term), GeometricMeasureTheory leaves varifolds to Varifolds, MinimalSurfaces works without them, GeometricCurrents G6.1 keeps only the auxiliary varifold of a current. The change adds no object; the height excess of a varifold is owned by Varifolds 9.1b; nothing shared.

Source independence: changed passages only: the 2 changed Checks compared with the 3 sources 9.1b cites (Simon1983 §22, Wickramasekera2014 §5, EdelenSpolaor2023 §2.1 and §3), none of which contains these examples; nothing shared. Largest share Simon1983, as the previous review counted (90 of 157 source-key mentions). The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 6–8 state the monotonicity, rectifiability and compactness theorems of Allard (1972) and the tangent cones, the inputs of Allard regularity; 9.1b's height excess is the quantity of Wickramasekera (2014, §5) and Edelen–Spolaor (2023, Theorem 3.1). Rests on the README and on those two texts as read.

Scope: mainstream mathematics — headline targets carried by Allard, Ann. of Math. 95 (1972) and Simon, Lectures on Geometric Measure Theory, Proc. Centre Math. Anal. ANU 3 (1983, read from its front matter); 9.1b cites Wickramasekera, Ann. of Math. 179 (2014) and Edelen–Spolaor, Ann. of Math. 198 (2023); journal venues as verified by the previous review, not reopened.

## Not verifiable

- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read; the change adds no locator into them.
- The display formula of Simon1983 Lemma 22.2 is missing from the OCR text; the lemma's subject and the mean-curvature term were read from the surrounding text and Remark 22.3.

## Source issues

- none

## For the human reviewers

- none
