# Review of Varifolds (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `cb36662`. The change rewrites the first two Checks of 9.1b so that the cylinder's plane is named (Π₀ = Π) and the height in the first Check has its own letter s. I recomputed every value in both Checks (the k-disc of radius `(r² − s²)^{1/2}`, both excesses, invariance under dilation, and the tilted line in ℝ² for the ball and for the strip, including α = π/2), and all of them hold and agree with the bullets of 9.1b they illustrate. Accepted, with no finding and no small correction. There is one format note, carried over, about text this change does not touch. Nothing is left for a human to decide.

## N01 — Untouched text: many locators are "line N" of a text extraction

Carried over. In `TauCetiRoadmap/Varifolds/README.md`, 104 lines (for example the route of 2.1 and the end of 9.2) cite a line of a text extraction, which a reader holding the book or the arXiv version cannot easily find, even with the explanation under References. Most of these stand beside a theorem or section number. In a separate pull request, keep that number or the printed page and drop the line numbers. The description of this pull request leaves the point out on purpose and says why.

## Previous findings

The previous review (of `f370337`, pull request #6212, since merged) had no finding and no small correction. Its two format notes:

- N01 (the cylinder's plane left implicit in two Checks of 9.1b, and h used both as the height and as the subscript of `ℰ_h`): repaired. The first Check now reads "0 < s < r and V = v(Π + se, 1), a = 0, Π₀ = Π", and the second reads "Π₀ = Π = ℓ_0 and a = 0".
- N02 (line-number locators): not repaired. This text is untouched and the change does not affect it, so it is written again as N01 above.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 9.1b Check 1, ball (changed) | Π a k-plane through 0, e ⊥ Π unit, 0 < s < r, V = v(Π + se, 1), a = 0 | {p + se : p ∈ Π, \|p\|² + s² < r²}: a k-disc of radius (r² − s²)^{1/2}; d(·, Π) ≡ s | ∫ d² = s² ω_k (r² − s²)^{k/2}; ℰ_h = r^{−k−2} s² ω_k (r² − s²)^{k/2}, as written | holds | none |
| 9.1b Check 1, cylinder (changed) | same, Π₀ = Π, C_r(0, Π) = {\|P_Π x\| < r} | the slice is {p + se : \|p\| < r}, the whole r-disc, H^k = ω_k r^k | ℰ^cyl = r^{−k−2} s² ω_k r^k = ω_k s²/r², as written | holds | none |
| 9.1b Check 1, dilation law (changed) | η_{0,λ}, V_{0,λ} = v(Π + (s/λ)e, 1) (weight λ^{−k}·push-forward, 3.2); (s, r) ↦ (s/λ, r/λ) | ℰ_h is homogeneous of degree −k−2+2+k = 0 in (s, r) | ℰ^cyl = ω_k s²/r² has degree 0; both are unchanged, as the bullet says | holds | none |
| 9.1b Check 1 against the bullet ℰ_h ≤ ℰ^cyl | k = 1, s = 1/2, r = 1 | ℰ_h = (1/4)·2·(3/4)^{1/2} ≈ 0.433 | ℰ^cyl = 2·(1/4) = 0.5 ≥ 0.433; in general (r² − s²)^{k/2} ≤ r^k | holds | none |
| 9.1b Check 2, ball (changed) | ℝ², k = 1, V = v(ℓ_α, 1), ℓ_θ = span(cos θ, sin θ) (Conventions), Π₀ = Π = ℓ_0, a = 0 | d(t(cos α, sin α), ℓ_0) = \|t sin α\| | r^{−3}∫_{−r}^{r} t² sin²α dt = r^{−3}·(2r³/3) sin²α = (2/3) sin²α | holds | none |
| 9.1b Check 2, cylinder (changed) | same; strip {\|x_1\| < r} | ℓ_α ∩ strip: \|t\| < r/\|cos α\| for cos α ≠ 0; all of ℓ_{π/2} when α = π/2 | (2/3) sin²α/\|cos α\|³; at α = π/2, ∫_ℝ t² dt = ∞; α = π/4: 0.943 ≥ ball value 1/3 | holds | none |
| 9.1b Check 3 (untouched; uses "the same V" as Check 2) | Π = ℓ_0 ∪ ℓ_{π/2}, Π₀ = ℓ_0 | distance \|t\| min(\|sin α\|, \|cos α\|) | (2/3) min(sin²α, cos²α)/\|cos α\|³; 0 at α = π/2 | holds | none |
| 9.1b citation of Wickramasekera2014, Section 5, p. 21 (cited by the changed text's section) | Wickramasekera2014 line 1287–1312, printed page 21 | Ê_V = (∫ over ℝ × B_1 of \|x_1\|² d‖V‖)^{1/2}, cylinder over the unit ball of {x_1 = 0} | the square root of the unnormalised cylinder version with r = 1, a = 0, Π = Π₀ a hyperplane, as written | holds | none |
| 9.1b citation of Simon1983, Lemma 22.2, p. 112 | Simon1983 line 3778–3812 (printed page 112) | a lemma relating tilt-excess at ρ/2 to height about a subspace T, with a mean-curvature term (Remark 22.3) | matches the README's description; the display formula is lost in the OCR | holds | none |
| Headline theorems (15; no declaration changed) | elaboration of `TauCetiRoadmap/Varifolds/Suggested.lean` | 15 `declaration uses sorry` warnings | no other message, exit 0 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1b (Checks changed) | no other roadmap: *Needs:* Layer 1.3, Layer 3.2 of this roadmap | this head, 1.3 and 3.2 | yes: ‖V‖ as a measure on E carried by W; the weight of V_{x,λ} scales by λ^{−k} | no cross-roadmap citation in the changed section |

- Record: the README at the merge base and at this head compared layer by layer. All 9 layers are present, none retitled, no heading added or removed, no Lean declaration changed. The diff is confined to two bullets of the Checks of 9.1b.
- Conventions read for the recomputation: ℓ_θ, ω_k (ω_1 = 2), Hᵏ = Lebesgue on k-planes, η_{x,λ}(y) = λ⁻¹(y − x), the weight scaling of 3.2, and the definitions of ℰ_h and ℰ^cyl in 9.1b.
- Source locators reopened: 2 (Wickramasekera2014 §5, p. 21; Simon1983 Lemma 22.2, p. 112). The changed lines add no locator. Venues verified: Simon1983 from its own front matter (Proc. CMA ANU 3, 1983); Allard1972 from its Crossref record (Ann. of Math. 95(3), 1972, 417ff.); Wickramasekera2014 from the Annals page (179(3), 2014, 843–1007); EdelenSpolaor2023 from its Crossref record (Ann. of Math. 198(3), 2023, 1013–1046).
- Elaboration: `lake env lean` on `Suggested.lean`, which is unchanged since the merge base: 15 sorry warnings and nothing else. The 16 declarations whose elaborated types do not mention some section binders are all `def`/`instance`s whose types do not need them, and every theorem carries its hypotheses.
- Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. The bare `import Mathlib` is a note about form and is not raised. The five names the citation resolver could not find in the pinned libraries are declared in this roadmap's own `Suggested.lean` (`Euclidean.IsRectifiable`, `monotonicity_identity`, `Euclidean.IsVarifoldTangent`, `exists_isVarifoldTangent`, `IsVarifoldTangent.isRectifiable`), so they are not defects.
- Files outside the folder: none besides the roadmap folders this pull request owns. One other open pull request (a metadata change marking core roadmaps) changes this folder and merges cleanly with this one. No id of this roadmap is dropped, and none is added twice.
- Title and description: the Varifolds row ("name the cylinder's plane … the height in the first has a letter of its own (values recomputed, unchanged)") and the "Left out" bullet on the line-number locators were read against the diff. Both are true, and the description leaves out nothing a reader must know: no section is removed or renumbered, no declaration is removed and no supplier changes.

Overlap check: read GeometricCurrents, GeometricMeasureTheory and RiemannianGeometry/MinimalSurfaces (main), and MeanCurvatureFlowDictionary (open). The change adds no object. The height excess of a varifold is owned by Varifolds 9.1b. GeometricCurrents G6.3 uses height and tilt estimates as steps of its ε-regularity for currents and defines no varifold height excess. MeanCurvatureFlowDictionary cites Varifolds' dilation convention, which it states as η_(x,r)(y) = r⁻¹(y − x); that matches this README.

Source independence: changed passages only: the 2 changed Checks were compared with the 2 sources 9.1b cites for the notion (Simon1983 §22, Wickramasekera2014 §5), and neither contains these examples; nothing is shared. Largest share: Simon1983, 90 of 157 source-key mentions. The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 6–8 state the monotonicity, rectifiability and compactness theorems of Allard (1972), and the tangent cones. These are the inputs of Allard regularity, which the README places in Varifolds, Part II. 9.1b's height excess is the quantity used by Wickramasekera (2014, §5) and Edelen–Spolaor (2023, Theorem 3.1). This rests on the README and on those texts as read.

Scope: mainstream mathematics — headline targets carried by Allard, Ann. of Math. 95 (1972) (Crossref record) and Simon, Lectures on GMT, Proc. Centre Math. Anal. ANU 3 (1983) (front matter); 9.1b also cites Wickramasekera, Ann. of Math. 179 (2014) (Annals page) and Edelen–Spolaor, Ann. of Math. 198 (2023) (Crossref).

## Not verifiable

- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read. The change adds no locator into them.
- The display formula of Simon1983 Lemma 22.2 is missing from the OCR text. The lemma's subject and the mean-curvature term were read from the surrounding text and Remark 22.3.

## Source issues

- none

## For the human reviewers

- none
