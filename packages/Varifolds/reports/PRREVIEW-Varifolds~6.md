# Review of Varifolds (pull request #6212 at 6ec9059)

**Verdict:** accepted

**Summary.** An incremental re-review of the 118 lines changed since `7da0b3f`, together with the pull request's title and description. The change adds a source locator to each of the six new sections (3.2a, 6.3a, 6.3b, 8.3, 9.1a, 9.1b), three References entries, and code spans around formulas; every new locator was read in its source and supports what the README says of it, and the title and description agree with this head. Accepted with two small corrections and two format notes, none blocking, all carried over from the previous review and all about text this pull request does not touch. Nothing is left for a human to decide.

## C01 — Untouched text: the README names none of the varifold declarations that the pinned Tau Ceti has

Carried over from the previous review. The Conventions and §§1.2–1.4, 3.2 and 4.3 of `TauCetiRoadmap/Varifolds/README.md` state objects that Tau Ceti declares at the pin, and the README has no *In Tau Ceti:* line, so as a record it does not show what is formalised. Examples at the pin: `TauCeti.grassmannBundle` (`TauCeti/Topology/VectorBundle/GrassmannBundle/Basic.lean`), `VarifoldTendsto` and `exists_subseq_varifoldTendsto` (`TauCeti/Geometry/MeasureTheory/Varifold/Convergence.lean`), `HasLocallyBoundedFirstVariation` (`TauCeti/Geometry/MeasureTheory/Varifold/Stationary.lean`), the Euclidean blow-up (`TauCeti/Geometry/MeasureTheory/Varifold/BlowUp.lean`).

For a separate pull request: after each such item's statement, which stays, a line *In Tau Ceti:* naming the declarations that realise it.

## C02 — Untouched text: the module docstring of `Suggested.lean` says the identification of §1.2 between the Grassmann bundles of two metrics is missing at the pins, and Tau Ceti has one

Carried over from the previous review. Lines 50–51 of `TauCetiRoadmap/Varifolds/Suggested.lean` give that missing identification as the reason the C²-metric forms of §7.4 and §7.6 are not stated; the pinned Tau Ceti defines `TauCeti.grassmannBundle.metricChangeHomeomorph` in `TauCeti/Topology/VectorBundle/GrassmannBundle/MetricChange.lean`.

For a separate pull request: decide again whether those two forms are statable, and rewrite the sentence accordingly.

## N01 — Two Checks of 9.1b leave the cylinder's plane implicit, and the first uses h for two things

In the first two Checks of 9.1b (lines 2068–2078), `ℰ_h^{cyl}` appears without its plane (Π₀ = Π is meant), and in the first the height h shares its letter with the subscript of `ℰ_h`. "With Π₀ = Π" and another letter for the height would remove both.

## N02 — Untouched text: many locators are "line N" of a text extraction

104 places in the README (for example in 3.2 and 7.3) cite a line of a text extraction, which a reader holding the book or the arXiv version cannot resolve. Most stand beside a theorem or section number; in a separate pull request, keep that number or the printed page and drop the line numbers. The locators this change adds are all theorem, equation, section and printed-page numbers.

## Previous findings

The previous review (of `7da0b3f`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: each of 3.2a, 6.3a, 6.3b, 8.3, 9.1a, 9.1b now ends with a parenthesised locator (Scharrer2022, Simon2021, ColdingMinicozzi2012, Wickramasekera2014, Simon1983, EdelenSpolaor2023), and the References list each.
- C02 — repaired: the description now lists the 7.3 *Needs:* edit, the guide, Examples, Dependencies, Scope, the Mathlib and Tau Ceti contracts, the new locators and the three new References entries.
- C03 — not repaired (untouched text, offered for a separate pull request): written again as C01.
- C04 — not repaired (untouched text, offered for a separate pull request): written again as C02.
- N01 — repaired: the braces of the new sections now stand inside code spans, e.g. `` `Θ^{*k}(μ, ∞) < ∞` `` in 6.3a.
- N02 — not repaired: written again as N01.
- N03 — not repaired (untouched text): written again as N02.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 3.2a locator (Scharrer2022 Lemma 2.3, Example 2.4; lines 498–506, 674–690) | source's hypotheses against the README's gloss | source: smooth proper immersion of a compact manifold with boundary into (N, g); ‖V‖ = f_#μ_{f*g}, Θ = #f⁻¹{x} | README: A_f pushed volume, multiplicity counted; z ↦ z² on S¹ gives 2H¹⌞S¹ | holds | none |
| 6.3a locator (Simon2021 1.9, printed p. 3; line 99–102) | measure finite on bounded sets | source: sup over R > 1 of R^(−n−ℓ)μ(M ∩ B_R) < ∞, named finite density at ∞ | README: lim sup of μ(B_R)/(ω_k R^k) finite; equivalent, k = n + ℓ | holds | none |
| 6.3b locator (ColdingMinicozzi2012 (0.5), printed p. 4; line 160–167) | hypersurface in ℝⁿ⁺¹, k = n; plane through x₀ | source factor (4πt₀)^(−n/2), kernel e^(−\|x−x₀\|²/4t₀) | README (4πt₀)^(−k/2), same kernel; plane: 1 on both | holds | none |
| 8.3 locator (Simon2021 Lemma 2.9 and proof, printed p. 6; line 255–281) | tangent cone at ∞ in the proof | source: stationary integer-multiplicity varifold with λC = C for all λ > 0 | README: blow-down limit with (η_{0,λ})_#C = C for all λ > 0 | holds | none |
| 9.1a locator (Wickramasekera2014 §1, printed p. 5, line 227–232; Remark (c), printed p. 13, line 584–592) | multiplicity 1 and ≥ 2 planes; z² = w³ | source: multiplicity-1 plane regular by Allard, higher may or may not be; z² = w³ a branch point | README Check: w² = z³ (coordinates exchanged), Θ² = 2, tangent cone v({w = 0}, 2) | holds | none |
| 9.1b locator, cylinder form (Wickramasekera2014 §5, printed p. 21; line 1309–1312) | r = 1, a = 0, Π = Π₀ = {x₁ = 0}, k = n | source: Ê_V = (∫ over ℝ × B₁ of \|x₁\|² d‖V‖)^(1/2) | README: 1^(−k−2)∫ over C₁(0, Π₀) of dist² = Ê_V² | holds | none |
| 9.1b locator, ball form (Simon1983 Lemma 22.2, printed p. 112, line 3801–3806; EdelenSpolaor2023 §2.1, printed p. 6, line 244–249; Theorem 3.1, printed p. 10, line 401–406) | plane; leaves S_λ, λ = 0 the cone | Simon: tilt-excess at ρ/2 against height and mean curvature; E–S: ∫ over B₁ of d_V², d_{S_λ}², no factor | README: ρ^(−k−2)∫ over B_ρ of dist²; r = 1 gives the E–S integrals | holds | none |
| Headline theorems (15, `Suggested.lean` unchanged) | elaboration | 15 `declaration uses sorry` warnings | nothing else | holds | none |

The rows for the statements this change does not touch stand as in the previous review, of `7da0b3f`. The diff changes no statement: it adds locators and References entries and puts formulas in code spans (each reflowed formula compared with its old line, no symbol changed).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3b | GaussianIsoperimetryAndClusters, Conventions | `main`, README lines 27–31 | yes: codimension-one measure `e^{−W} · μHE[n−1]`, Gaussian weight, half-space perimeter φ(s) | comparison, not in *Needs:* |
| 6.3b | RiemannianGeometry R4.9.6b | this head, README line 2147 | yes: Θ_χ with the same kernel, identified there with §6.3b for the flat ℝ² | comparison only |
| 8.3 | GeometricCurrents G4i, G4j | this head, README lines 1106, 1180 | yes, for currents | scope pointer |
| 9.1a | GeometricCurrents G4k | this head, README line 1236 | yes: flat singular points of currents | scope pointer |

- Source passages read at their locators: 10, in 6 sources (Scharrer2022 line 498–506, 674–690; Simon2021 line 99–102, 255–281; ColdingMinicozzi2012 line 160–167; Wickramasekera2014 line 227–232, 584–592, 1287–1312; Simon1983 line 3801–3816; EdelenSpolaor2023 line 200–252, 401–417). Printed page numbers read from the running heads.
- Seeded sample: 6.3b and 9.1b fall in the changed passages and are in the table; the other sampled targets lie in untouched text.
- Library declarations opened at the pin: `TauCeti.grassmannBundle.metricChangeHomeomorph` (`TauCeti/Topology/VectorBundle/GrassmannBundle/MetricChange.lean`) and the varifold files of C01.
- Cross-roadmap citations of the changed sections resolved again: 4 of 4. No id is dropped by an open pull request; the other open pull request that changes this folder merges cleanly and the description states the order.
- Record: no layer or item removed, retitled or renumbered; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the roadmap folders the pull request owns.
- Automatic checks: every check passed on this head; the bare `import Mathlib` is a note about form, not raised.
- Title and description: "34 sections in five roadmaps" recounted (13 + 6 + 5 + 5 + 5); the Varifolds paragraph compared sentence by sentence with the diff against `main` (six headings added, none removed, no Lean declaration changed); nothing contradicted or left out.

Overlap check: read GeometricCurrents, GeometricMeasureTheory, RiemannianGeometry (this head) and MeanCurvatureFlowDictionary (open) and GeometricCurrents, GeometricMeasureTheory, MinimalSurfaces (main); the change adds no object, and ownership stands as in the previous review: blow-down limits and flat singular points of currents are GeometricCurrents G4j, G4k, of varifolds Varifolds 8.3, 9.1a; the weighted codimension-one measure is GaussianIsoperimetryAndClusters'; Θ_χ is RiemannianGeometry R4.9.6b's.

Source independence: changed passages only; 6 added locator sentences compared with 6 sources (Scharrer2022, Simon2021, ColdingMinicozzi2012, Wickramasekera2014, Simon1983, EdelenSpolaor2023), none shared beyond formulas and standard names; largest share Simon1983; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 7–9 give the tangent-cone and singular-set notions in which Simon (2021, Theorem 1.1) and Edelen–Spolaor (2019) state their results, as §9.4 records; the new sections state notions used by Simon (2021), Colding–Minicozzi (2012) and Wickramasekera (2014), now cited (README; those texts read).

## Not verifiable

- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read; the change adds no locator into them.
- The displayed inequality of Simon1983 Lemma 22.2 is illegible in the scanned text; its statement was read from the surrounding sentences (the lemma relates tilt-excess and height) and Remark 22.3.

## Source issues

- none

## For the human reviewers

- none
