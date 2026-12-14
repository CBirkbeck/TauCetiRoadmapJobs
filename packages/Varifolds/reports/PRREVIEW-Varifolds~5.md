# Review of Varifolds (pull request #6212 at 7da0b3f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 382 changed lines since `5fb24ec`. The six new sections (3.2a, 6.3a, 6.3b, 8.3, 9.1a, 9.1b), the exceptions added to 9.2 and the edited *Needs:* line of 7.3 were recomputed statement by statement and Check by Check; every one holds, every pointer to another roadmap resolves to a section that says what is claimed, and no layer or item of the README on `main` is removed, retitled or renumbered. The previous review of this head had no finding to repair. Accepted with four small corrections and three format notes, none blocking: the new sections give no source, the description omits edits to existing Varifolds lines, and two remarks concern untouched text. One point is left to the human reviewers: the new definitions could not be compared with the papers they are said to come from, because the text names none.

## C01 — The six new sections give no source, so a reader cannot tell which of the literature's competing notions each definition is

Several of these notions have more than one form in print. The height excess is normalised by `r^(−k−2)` here and taken over a ball or a cylinder; "branch point" (9.1a) is attached to flat singular points of stationary integral varifolds; "Euclidean volume growth" is, as 6.3a itself says, also the name of a lower bound on geodesic balls; a "tangent cone at infinity" is here a blow-down limit that is dilation invariant, where other texts use the term for any blow-down limit. Sections 3.2a, 6.3a, 6.3b, 8.3, 9.1a and 9.1b (README lines 597–637, 1248–1351, 1882–1930, 1977–2069) carry no locator, while every older section does. No stated result is unsupported, since each "Prove" bullet comes with its argument and I checked each one; what is missing is the identification with the literature.

The smallest change is one locator per definition (definition or theorem number in the paper or book it is taken from) and the matching entry in the References. For 9.1b, Simon1983 §22 (Lemma 22.2, printed p. 112), already in the References, relates the tilt-excess to this height integral.

## C02 — The description says everything but 9.2 is new text, yet other existing lines of the Varifolds README change

The description's notes on existing text list only "Varifolds 9.2" for this roadmap and say "Everything else is new text." At this head the *Needs:* line of 7.3 is rewritten ("Layer 6.3–6.4" becomes "Layer 6.3, Layer 6.4", which keeps the range from taking in 6.3a and 6.3b), and existing lines are extended in the guide to the layers (lines 61–76), the Examples and Dependencies of Layers 3, 6, 8 and 9, three "Owned here" bullets and one new "Owned elsewhere" bullet of the Scope, two new Mathlib contracts, and the Tau Ceti contract for `TauCeti.inducedRiemannianMetric` (line 2455).

A sentence that would be right: "Varifolds 7.3's *Needs:* line names 6.3 and 6.4 separately, so that it does not take in 6.3a–6.3b; the guide to the layers, the Examples and Dependencies of Layers 3, 6, 8 and 9, the Scope and the supplier contracts are extended to name the new sections."

## C03 — Untouched text: the README names none of the varifold declarations that the pinned Tau Ceti now has

This concerns the Conventions and §§1.2–1.4, 3.2 and 4.3 of `TauCetiRoadmap/Varifolds/README.md`; the README has no *In Tau Ceti:* line at all. At the pin Tau Ceti declares, among others, `TauCeti.grassmannBundle` and its `metricChangeHomeomorph` (`TauCeti/Topology/VectorBundle/GrassmannBundle/Basic.lean`, `.../MetricChange.lean`), `VarifoldTendsto` and `exists_subseq_varifoldTendsto` (`TauCeti/Geometry/MeasureTheory/Varifold/Convergence.lean`), the Euclidean `blowUp` (`.../Varifold/BlowUp.lean`), `HasLocallyBoundedFirstVariation` and `firstVariationMass` (`.../Varifold/Stationary.lean`), `densityRatio`, `HasDensity`, `upperDensity` (`TauCeti/Geometry/MeasureTheory/Density.lean`) and `unitBallVolume` (`TauCeti/Geometry/Euclidean/Volume/UnitBall.lean`). Read as a record, the roadmap does not show what is formalised.

For a separate pull request: after each such item's statement, which stays, a line *In Tau Ceti:* naming the declarations that realise it.

## C04 — Untouched text: the module docstring of `Suggested.lean` says the identification of §1.2 between the Grassmann bundles of two metrics is missing at the pins, and Tau Ceti has one

Lines 50–51 of `TauCetiRoadmap/Varifolds/Suggested.lean` give "What is missing is the identification of §1.2 between the Grassmann bundles of two metrics" as the reason the C²-metric forms of §7.4 and §7.6 are not stated. The pinned Tau Ceti defines `metricChangeHomeomorph` for Grassmann bundles in `TauCeti/Topology/VectorBundle/GrassmannBundle/MetricChange.lean`.

For a separate pull request: decide again whether those two forms are statable, and rewrite the sentence accordingly.

## N01 — The new lines write subscripts and superscripts with TeX braces outside code spans

For example `P_{df_x(T_xΣ)}` (line 610), `Θ^{*k}(μ, ∞)` (line 1256), `F_{x₀,t₀}` (from line 1308) and `ℰ_h^{cyl}` (9.1b) in running text, 52 places in all. The older text keeps such expressions in code spans; backticks or Unicode would match it.

## N02 — Two Checks of 9.1b leave the cylinder's plane implicit, and the first uses h for two things

In the first two Checks of 9.1b (lines 2052–2061), `ℰ_h^{cyl}` appears without its plane; Π₀ = Π is meant, the shorthand the definition introduces. In the first Check the height h shares its letter with the subscript of `ℰ_h`. "With Π₀ = Π" and another letter for the height would remove both.

## N03 — Untouched text: many locators are "line N" of a text extraction

For example "Simon1983 line 7336–7338" in 3.2 and "Simon1983 line 7775–7881" on the line of 7.3 that this change edits; 104 places in the README. A reader holding the book or the arXiv version cannot resolve them. Most stand beside a theorem or section number; in a separate pull request, keep that number or the printed page and drop the line numbers.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 3.2a A_f, V_f (Check 1) | f(z) = z² on S¹ | g_f = 4dθ²; arc of length ℓ has two preimage arcs, vol_f = 2·2·(ℓ/2) = 2ℓ | A_f = 2H¹⌞S¹, mass 4π; [S¹] mass 2π | holds | none |
| 3.2a Checks 2–3 | t ↦ (cos t, sin t) on ℝ; inclusion of (0, ∞) | every arc has infinitely many preimage arcs: A_f = ∞ | f⁻¹(closed disc) = (0, 1] not compact; A_f = H¹⌞half-line locally finite | holds | none |
| 3.2a embedding, proper, dilation bullets | 2.3 (H^k(Σ ∩ K) < ∞); 3.1 isometric immersion J = 1; η_{x,λ} | 2.3: ‖[Σ]‖ = H^k⌞Σ = pushed Riemannian volume | g_{η∘f} = λ⁻²g_f, volume × λ^(−k) = 3.2's factor | holds | none |
| 3.2a carriers | `TauCeti.inducedRiemannianMetric` with n = 0 | C¹ map with injective differential gives `ContMDiffRiemannianMetric I 0` | `TauCeti.riemannianVolume` needs a continuous metric, Lindelöf: second countable suffices | holds | none |
| 6.3a centre independence; Λ criterion | x₁ at distance d; r₀ < R < R₀ | ratio about x₁ at R ≤ ratio about x₀ at R + d times (1 + d/R)^k → 1 | middle radii: μ(B_R) ≤ μ(B_{R₀}) r₀^(−k) R^k | holds | none |
| 6.3a catenoid | h = 1; h → ∞ | area 2πh + π sinh 2h = 17.68 at h = 1 | 2πR² = π(1 + cosh 2h) + 2πh² = 21.24; ratio to πR² → 2 | holds | none |
| 6.3a helicoid, cylinder | R = 2 | ∫∫_{disc} \|s\| = 4R³/3 = 10.67, order R³ | cylinder 4π√3 = 21.77 < 8π; Θ²(∞) = 0; intrinsic band 4πr | holds | none |
| 6.3a centre-dependent bound (Check 4) | v(L, 1) + δ_{(0,P)} | about (1, 0): 2R (R ≤ 1), 2R + 1 ≤ 3R (R > 1) | about 0: 2R + 1 > ΛR for R < 1/Λ | holds | none |
| 6.3a stationary bullet | Simon1983 40.3 (line 7534–7540) | ratio non-decreasing for all R when V stationary in E | limit in [0, ∞], bounds Θ(x₀) and all ratios | holds | none |
| 6.3b scaling, normalisation | μ_{x₀,√t₀}; k-plane at distance d | (4π)^(−k/2) t₀^(−k/2) ∫e^(−\|z−x₀\|²/4t₀)dμ both sides | plane: e^(−d²/4t₀); with N: (4πt₀)^((k−N)/2) ≠ 1 | holds | none |
| 6.3b radial form, bound Λ/ω_k | μ(B_r) ≤ Λr^k; u = r²/4t₀ | ∫₀^∞ r^(k+1)(2t₀)⁻¹e^(−r²/4t₀)dr = (4t₀)^(k/2)Γ(k/2 + 1) | Λπ^(−k/2)Γ(k/2 + 1) = Λ/ω_k; plane gives 1 | holds | none |
| 6.3b limits | r = √t₀u; atom at x₀ plus growth | t₀ ≥ 1: integrand ≤ (Cu^k + μ(B_{R₀}))u e^(−u²/4) | t₀ ↓ 0: ratio bounded for all r when Θ(x₀) finite | holds | none |
| 6.3b circles; catenoid | C_R, k = 1 | √π R e^(−R²/4), derivative zero at R = √2 | √(2π/e) = 1.5203; catenoid F < 2π/ω₂ = 2 | holds | none |
| 6.3b against GaussianIsoperimetryAndClusters | its Conventions; hyperplane through 0 | e^(−W) = (4πt₀)^(−(N−1)/2)e^(−\|x−x₀\|²/4t₀) | γ^(N−1) = (2π)^(−1/2)F_{0,1/2}; 0.3989 = φ(0) | holds | none |
| 6.3b against RiemannianGeometry R4.9.6b | Euclidean ℝ², k = 1 | Θ_χ = ∫χ_y(4πτ)^(−1/2)e^(−d²/4τ)ds | F_{y,τ}(χ_y H¹⌞C_{T−τ}) | holds | none |
| 8.3 existence; bounded part | growth; V⌞B; k = 0 control δ₀ | lim sup R^(−k)‖V‖(B_{Rρ}) = Θ*ω_kρ^k | mass R^(−k)‖V‖(B) → 0 needs k ≥ 1, the convention from Layer 6 on; k = 0 would fail | holds | none |
| 8.3 line; catenoid | L_a; ends of 𝒞 | L_{a/R} → L₀ | heights arcosh(Rs)/R → 0; plane distance 1/cosh x₃ = 1/(Rs); mass near 0 < 2πε² | holds | none |
| 8.3 non-conical limit (Check 3) | Σ_j v(S_{4^(j²)}, 1) | Σ_{i≤J} 4^(i²) ≤ (4/3)4^(J²): J = 2 gives 260 ≤ 341.3 | along 4^(j²+j): exponents ≤ −j or ≥ j + 1, limit 0 | holds | none |
| 9.1a θ = Θ, integrality, monotone in r | 7.2 ball masses; 8.2 | ‖C‖(B_ρ) = Θω_kρ^k = θω_kρ^k | integral C: θ ∈ ℕ; sing^r ⊆ sing^(r′) | holds | none |
| 9.1a w² = z³ (Check 2) | f(s) = (s², s³) | area element 4\|s\|² + 9\|s\|⁴; a⁴(1 + a²) = ρ²: 2πρ²(1 + ρ/2 + …) | Θ² = 2; λ⁻¹Γ = {w² = λz³} → v({w = 0}, 2) | holds | none |
| 9.1a \|t\|^(3/2) graph (Check 3) | k = 1 | ∫_{−ρ}^{ρ}(3/4)\|t\|^(−1/2)dt = 3ρ^(1/2) → 0 | u″ unbounded: in reg¹ ∖ reg² | holds | none |
| 9.1b parallel plane (Check 1) | k = 1, h = 1, r = 2 | ball: (1/8)·1·2·√3 = 0.433 | cylinder: 2·1/4 = 0.5 ≥ ball | holds | none |
| 9.1b tilted line (Checks 2–3) | α = π/4 | ball (2/3)sin²α = 1/3; cylinder (2/3)(1/2)/(2^(−3/2)) = 0.943 | Π = ℓ₀ ∪ ℓ_{π/2}: 0 at α = π/2 against ∞ | holds | none |
| 9.1b dilation | λ | (r/λ)^(−k−2)·λ^(−k)·λ^(−2) = r^(−k−2) | equal | holds | none |
| 9.2 exceptions | line through 0 restricted to B₁(0); plane strip mapped to a cylinder | density at infinity 1 → 0; F_{0,1}: 1 → erf(½) = 0.5205 | ambient distances 3π/2 − 0.2 against π/2 + 0.2: height excess not isometry invariant | holds | none |
| 7.3 *Needs:* edit | the range read at this head | "6.3–6.4" would take in 6.3a, 6.3b | "6.3, 6.4" is what `main` meant | holds | none |
| Sample 2.1 (Simon1983 Theorem 11.8, printed pp. 62–63, line 2352–2364) | Lebesgue on ℝ², k = 1 | μ_{x,λ}(B₁) = πλ → 0: no tangent line | source: θ ∈ (0, ∞) a.e. gives rectifiable M, μ = θHⁿ⌞M | holds | none |
| Sample 9.1 (Agnoletto et al. Definition 1.2, line 89–92; Simon2023 line 73–83) | two crossing lines; \|t\|^(3/2) graph | sing^r = {0}; reg¹ ∖ reg² ∋ 0 | sources: C¹ case and smooth hypersurfaces, as cited | holds | none |
| Sample 6.4 (cited by the edited 7.3 line) | 9.1's use of 6.4 | θ₀[spt ∩ U] on connected C² pieces | L₁ ∪ L₂ with weights 1, 2: connected support alone insufficient | holds | none |
| Headline theorems (15, `Suggested.lean` unchanged) | elaboration | 15 `sorry` warnings | nothing else | holds | none |

The other sampled targets (1.2, 2.2, 3.3, 4.1, 5.2, 6.2, 6.5, 7.1, 7.4, 8.1, 9.3, 9.4) lie in untouched text the change does not affect and were not re-read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3b | GaussianIsoperimetryAndClusters, Conventions | `main`, README lines 27–31 | yes: codimension-one measure e^(−W)·μHE[n−1], Gaussian weight ‖x‖²/2 + (n/2) log 2π, half-space perimeter φ(s) | comparison, not in *Needs:*; earlier in the merge order |
| 6.3b, Scope | RiemannianGeometry R4.9.6b | this head, line 2147 | yes: Θ_χ(y, T; τ) with the same kernel | comparison only |
| 8.3 | GeometricCurrents G4i, G4j | this head, lines 1086, 1158 | yes, for currents; G4j's catenoid Check points back to 8.3 | scope pointer |
| 9.1a | GeometricCurrents G4k | this head, line 1210 | yes: flat singular points of currents, tangent cone Q[[π]] | scope pointer |
| 9.1a | RiemannianGeometry/MinimalSurfaces 6.3b | this head, line 1420 | yes: branched minimal immersions of Riemann surfaces | distinction only |
| 9.2 | HopfRinow Layer 1 | *Needs:* line unchanged since `main` | yes (uniqueness of geodesics) | the change only narrows the statement |

- Source passages read at their locators: 6 (Simon1983 line 2352–2364, 3802–3816, 7510–7540, 7733–7760; Simon2023 line 73–84; AgnolettoCorreaHoyosDaSilvaNardulli2025 line 87–101), plus EdelenSpolaor2023 line 104–112 for wording.
- Library declarations opened at the pins: `TauCeti.inducedRiemannianMetric` (`TauCeti/Geometry/Manifold/Riemannian/Induced.lean`), `TauCeti.riemannianVolume` (`TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean`), `GaussianFourier.integral_rexp_neg_mul_sq_norm` (`Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`), `MeasureTheory.lintegral_eq_lintegral_meas_lt` (`Mathlib/MeasureTheory/Integral/Layercake.lean`, any measure), and the Tau Ceti varifold files of C03. None of the six new objects is in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 6 of 6. No range citation in this README or, by search, in another roadmap takes in a new section id.
- Record: every word the diff deletes returns in a reflowed or extended line; no layer or item is removed, retitled or renumbered; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. No file changes outside the roadmap folders the pull request owns.
- Automatic checks: the only failure in this folder is the form check on TeX syntax (N01); the bare `import Mathlib` is a note about form, not raised.
- Elaboration of `Suggested.lean`: 15 `declaration uses sorry` warnings and nothing else.
- Downstream use: the Gaussian area of an immersion (6.3b), 4 clauses: C¹ immersion → 3.2a; area measure A_f → 3.2a with `TauCeti.riemannianVolume`; kernel and normalisation → 6.3b; finiteness → 6.3a. Definitions only, so nothing is owed to `Suggested.lean`.

Overlap check: read GeometricCurrents, GeometricMeasureTheory, RiemannianGeometry, RiemannianManifoldsWithConvexBoundary, ManifoldOptimization (open) and GeometricCurrents, GeometricMeasureTheory, MinimalSurfaces (main). Blow-down limits, tangent cones at infinity and flat singular points: GeometricCurrents G4j, G4k own them for currents, Varifolds 8.3, 9.1a for varifolds, each pointing to the other. The weighted codimension-one measure: GaussianIsoperimetryAndClusters. The cut-off ratio Θ_χ: RiemannianGeometry R4.9.6b. No object has two owners; searches of the open heads for Gaussian area, height excess, Euclidean volume growth, blow-down and the varifold of an immersion found no other owner. The other open pull request that changes this folder merges cleanly with this one and the description states the order.

Source independence: changed passages only; 7 passages compared with 4 sources and one roadmap (3.2a, 6.3a against Simon1983 §40; 8.3 against Simon1983 §42; 9.1a against EdelenSpolaor2023 Definition 1.1.1 and Simon2023; 9.1b against Simon1983 Lemma 22.2; 6.3b against GaussianIsoperimetryAndClusters' Conventions), none shared beyond formulas and standard names; largest share Simon1983, 89 of 146 locators; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 7–9 give the tangent-cone and singular-set notions in which Simon (2021, Theorem 1.1) and Edelen–Spolaor (2019) state their results, as §9.4 records (README; Simon2023 and EdelenSpolaor2023 read). The description says the new sections are notions recent papers need; the README names no such paper.

## Not verifiable

- The six new sections name no source, so their agreement with the notions of the papers the description refers to (through an external census page, not read) was not checked against those papers.
- Federer1969, Allard1972 and Maggi2012 are cited by locator only and were not read.

## Source issues

- none

## For the human reviewers

- Not tested: sections 3.2a, 6.3a, 6.3b, 8.3, 9.1a, 9.1b of `TauCetiRoadmap/Varifolds/README.md` cite no source; their wording was compared only with Simon1983, Simon2023, EdelenSpolaor2023 and Scharrer2022, not with the papers the description says they come from.
