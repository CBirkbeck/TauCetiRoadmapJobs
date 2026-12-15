# Review of Varifolds (pull request #6212 at f370337)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `6ec9059`, together with the pull request's title and description. The change adds eleven *In Tau Ceti:* lines (the convention on densities and items 1.1–1.4, 2.1, 3.2, 4.1–4.4) and rewrites one sentence of the module docstring of `Suggested.lean`; all 103 declarations named resolve at the pinned Tau Ceti under the namespaces given, the docstring's new account of what keeps the varying-metric forms of 7.4 and 7.6 from being stated is true at the pin, and the description states both changes. Accepted with no finding and no small correction; two format notes, both carried over and about text this change does not touch. Nothing is left for a human to decide.

## N01 — Two Checks of 9.1b leave the cylinder's plane implicit, and the first uses h for two things

Carried over. In the first two Checks of 9.1b, `ℰ_h^{cyl}` appears without its plane (Π₀ = Π is meant), and in the first the height h shares its letter with the subscript of `ℰ_h`. "With Π₀ = Π" and another letter for the height would remove both.

## N02 — Untouched text: many locators are "line N" of a text extraction

Carried over. 104 places in the README (for example in 2.1 and 3.2) cite a line of a text extraction, which a reader holding the book or the arXiv version cannot resolve. Most stand beside a theorem or section number; in a separate pull request, keep that number or the printed page and drop the line numbers.

## Previous findings

The previous review (of `6ec9059`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: the convention on densities and 1.1, 1.2, 1.3, 1.4, 2.1, 3.2, 4.1, 4.2, 4.3, 4.4 each end with an *In Tau Ceti:* line; every statement stays; "in E" marks 2.1, 3.2, 4.4.
- C02 — repaired: the docstring now names `TauCeti.grassmannBundle.metricChangeHomeomorph` as at the pins and gives as the obstacle that nothing relates the `TauCeti.WithFiberMetric g` copies to the `TauCeti.WithMetric g` copies.
- N01 — not repaired (untouched text): written again as N01.
- N02 — not repaired (untouched text): written again as N02.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| Densities convention against `MeasureTheory.Measure.densityRatio`, `HasDensity` (`TauCeti/Geometry/MeasureTheory/Density.lean`) | μ = H¹⌞L, L a line of ℝ², k = 1, x ∈ L | README: μ(B_ρ(x)) = 2ρ, ω_1 = 2, ratio 1, Θ¹ = 1; open balls | pin: μ(eball x ρ)/(unitBallVolume 1 · ρ) = 2ρ/(2ρ) = 1; open ball, limit along ρ → 0⁺ | holds | none |
| 2.1 against `MeasureTheory.Measure.HasApproxTangentSpace`, `.unique` (`TauCeti/Geometry/MeasureTheory/ApproximateTangentSpace.lean`) | μ = H¹⌞L; θ = 0 | README: blow-ups λ⁻ᵏμ(x + λA) → θHᵏ⌞T on C_c, θ ∈ (0, ∞); L, θ = 1 | pin: `μ.blowUp (finrank T) x r` → θ·μHE[k]⌞T on C_c, field `θ ≠ 0`, θ : ℝ≥0; in E only, as the line says | holds | none |
| 3.2 against `Euclidean.blowUp`, `Euclidean.weight_blowUp` (`TauCeti/Geometry/MeasureTheory/Varifold/BlowUp.lean`) | V = v([0,1] × {0}, 1), k = 1 | README: mass of V_{0,λ} is λ⁻¹ | pin: (ofReal r)⁻¹ ^ k • map along (y, P) ↦ (r⁻¹(y − x), P): mass r⁻¹ · 1 | holds | none |
| 4.1 against `TauCeti.grassmannBundle.firstVariation`, `firstVariation_zero_dim`, `firstVariation_finrank` (`TauCeti/Geometry/MeasureTheory/Varifold/Bundle/FirstVariation.lean`) | k = 0; k = N | README: δV = 0; δV(X) = ∫ div X d‖V‖ | pin: `firstVariation I V X = 0` on `G 0`; `= ∫ Manifold.divergence I X ∂weight V` on `G (finrank ℝ E)` | holds | none |
| 4.2 against `TauCeti.exists_apply_eq_integral_inner_section` and the uniqueness (`TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Section.lean`) | hypotheses compared | README: L bounded on fields of norm ≤ 1 supported in each compact set; μ, η with \|η\| = 1 a.e. | pin: same bound per compact K; μ finite on compacts, ‖η‖ = 1 a.e., μ W = sup L X on opens; stated for bundle sections | holds | none |
| Docstring of `Suggested.lean`, 7.4 and 7.6 for varying metrics | search of the pinned Tau Ceti for a file naming both copies | `metricChangeHomeomorph : grassmannBundle F (WithFiberMetric g) k ≃ₜ grassmannBundle F (WithFiberMetric h) k` (fibre copies, one base) | `WithMetric g` is a copy of M with its own `RiemannianBundle` instance; 0 files mention both `WithFiberMetric` and `WithMetric` | holds | none |
| Headline theorems (15, no declaration changed) | elaboration of `TauCetiRoadmap/Varifolds/Suggested.lean` | 15 `declaration uses sorry` warnings | nothing else, exit 0 | holds | none |

The rows for the statements this change does not touch stand as in the previous review, of `6ec9059`. The diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GeometricCurrents G6 | this head, README "G6.1. Intrinsic varifolds and variation" | yes: Grassmann bundle, compactness over compact base regions, Radon compactness | unchanged *Needs:* line |
| 1.4 | GeometricCurrents G6 | this head, same section | yes: Radon compactness | unchanged |
| 2.1 | GeometricCurrents G2 | this head, "G2. Integer rectifiability, integration, pushforward and slicing" | yes: manifold/chart comparison of rectifiable sets | unchanged |
| 2.1 | GeometricMeasureTheory Layer 2 (also written G2) | this head, "Layer 2: rectifiability, area and coarea"; its table of former numbering maps G2 to Layer 2 | yes: approximate tangent planes, area formula | unchanged |
| 2.1, 3.2 | HopfRinow Layers 1–2 | `Completed/HopfRinow/README.md`, Layers 1 and 2 | yes: exponential map, normal balls, local minimizing theory | unchanged |

- *In Tau Ceti:* lines: 103 declaration names resolved at the pin with their namespaces (file of each recorded), 0 missing; six opened and compared with their items (rows above).
- Seeded sample: 1.1, 1.3, 2.1 and 4.1 fall in sections that gained a line; the lines add no source locator, so no source was reopened. The other sampled targets lie in untouched text.
- Cross-roadmap citations of the sections touched: 5 of 5 resolved; the change adds none.
- Record: no layer or item removed, retitled or renumbered; no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the roadmap folders the pull request owns.
- Automatic checks: every check passed on this head; the bare `import Mathlib` is a note about form, not raised.
- Title and description: the Varifolds paragraph read against the diff from `main` (six headings added, none removed, no Lean declaration changed, eleven *In Tau Ceti:* lines, the docstring sentence): its last sentence states the lines, the items, "in E only for 2.1, 3.2 and 4.4" and the docstring change; nothing contradicted or left out.
- Overlaps: one other open pull request changes this folder and merges cleanly; the description's merge-order block states the order. No id dropped or added twice.

Overlap check: read GeometricCurrents, GeometricMeasureTheory, RiemannianGeometry (this head), MeanCurvatureFlowDictionary (open) and GeometricCurrents, GeometricMeasureTheory, MinimalSurfaces (main); the change adds no object, and ownership stands as in the previous review: blow-down limits and flat singular points of currents are GeometricCurrents G4j, G4k, of varifolds Varifolds 8.3, 9.1a; the weighted codimension-one measure is GaussianIsoperimetryAndClusters'; Θ_χ is RiemannianGeometry R4.9.6b's.

Source independence: changed passages only; the 11 added lines and the rewritten docstring sentence name library declarations and cite no source, so there was no passage to compare (0 passages, 0 sources); largest share Simon1983; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 7–9 give the tangent-cone and singular-set notions in which Simon (2021, Theorem 1.1) and Edelen–Spolaor (2019) state their results, as §9.4 records; the new sections state notions used by Simon (2021), Colding–Minicozzi (2012) and Wickramasekera (2014), now cited (README; those texts read).

## Not verifiable

- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read; the change adds no locator into them.
- The declarations on the *In Tau Ceti:* lines were resolved by reading the pinned sources (declaration and enclosing namespace), not by elaborating `#check`: several of their modules have no built object file in this checkout.

## Source issues

- none

## For the human reviewers

- none
