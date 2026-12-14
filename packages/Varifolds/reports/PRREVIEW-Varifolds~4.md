# Review of Varifolds (pull request #6212 at 7da0b3f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 382 changed lines since `5fb24ec`. The six new sections (3.2a, 6.3a, 6.3b, 8.3, 9.1a, 9.1b) and the rewritten exceptions of 9.2 are sound: every Check and every "Prove" bullet holds on the instances recomputed, every pointer to another roadmap resolves to a section that says what is claimed, and no item of the README on `main` is removed or renumbered. Accepted with four small corrections and three format notes, none blocking. The corrections are that the new sections cite no source, that the description leaves out edits to existing Varifolds lines, and two remarks on untouched text that predates the varifold library now in the pinned Tau Ceti. One point is left to the human reviewers: the new sections could not be compared with the papers they come from, because they cite none.

## C01 — The six new sections cite no source, so a reader cannot tell which notion of the literature each definition is

The description presents these as notions that research papers need. Several have competing forms in the literature: the height excess is normalised by r^{−k−2} and taken over a ball or a cylinder, "branch point" is used for flat singular points, and "Euclidean volume growth" means a lower bound for Riemannian manifolds, as 6.3a itself notes. Without a locator, a reader cannot check that 3.2a, 6.3a, 6.3b, 8.3, 9.1a and 9.1b (README lines 597–637, 1248–1351, 1882–1930, 1977–2069) are the papers' notions. Every older section carries a locator. The proofs are given in place, so no stated result is unsupported.

The fix is to add, for each definition, the definition or theorem number in the paper or book it is taken from, with an entry in the References. For 9.1b, Simon1983 §22, which is already in the References, relates the tilt-excess to this height quantity (Lemma 22.2, printed p. 112) and may serve.

## C02 — The description says the rest is new text, but existing lines of the Varifolds README also change

The notes in the description end with "Everything else is new text." At this head, 7.3's *Needs:* line is rewritten: "Layer 6.3–6.4" becomes "Layer 6.3, Layer 6.4", so that the range does not take in the new 6.3a and 6.3b. Existing lines are also extended in several places: the guide to the layers (lines 61–76), the Examples and Dependencies of Layers 3, 6, 8 and 9, two "Owned here" bullets of the Scope, and the Tau Ceti contract for `TauCeti.inducedRiemannianMetric` (line 2455).

A sentence such as this would cover it: "Varifolds 7.3's *Needs:* line names 6.3 and 6.4 separately, so that it does not take in 6.3a–6.3b. The guide to the layers, the Examples and Dependencies of Layers 3, 6, 8 and 9, the Scope, and the Tau Ceti contract for `TauCeti.inducedRiemannianMetric` are extended to name the new sections."

## C03 — Untouched text: the README names none of the declarations of the varifold library that the pinned Tau Ceti now has

This affects the Conventions and §§1.2, 1.3, 1.4, 3.2 and 4.3 of `TauCetiRoadmap/Varifolds/README.md`. Read as a record, the roadmap does not show what is already formalised.

At the pin, Tau Ceti declares the following, and the README has no *In Tau Ceti:* line for any of them:

- `TauCeti.grassmannBundle` with `TauCeti.grassmannBundle.weight`, and §1.2's canonical homeomorphism between the bundles of two metrics, `TauCeti.grassmannBundle.metricChangeHomeomorph` (`TauCeti/Topology/VectorBundle/GrassmannBundle/MetricChange.lean`);
- `Euclidean.weight`;
- `TauCeti.VarifoldTendsto` with `TauCeti.exists_subseq_varifoldTendsto`;
- `Euclidean.blowUp`;
- `Euclidean.IsStationary`, `Euclidean.HasLocallyBoundedFirstVariation` and `Euclidean.firstVariationMass`;
- `MeasureTheory.Measure.densityRatio`, `MeasureTheory.Measure.HasDensity` and `MeasureTheory.Measure.upperDensity`, with `TauCeti.unitBallVolume`.

The fix belongs in a separate pull request: after each item's statement, which stays, an *In Tau Ceti:* line naming the declarations that realise it.

## C04 — Untouched text: `Suggested.lean`'s module docstring says that §1.2's identification of the Grassmann bundles of two metrics is missing at the pins; Tau Ceti has it

The docstring gives this as the reason why the C²-metric forms of §7.4 and §7.6 are not stated. Line 50 of `TauCetiRoadmap/Varifolds/Suggested.lean` says "What is missing is the identification of §1.2 between the Grassmann bundles of two metrics". The pinned Tau Ceti defines it as `TauCeti.grassmannBundle.metricChangeHomeomorph`, for two continuous Riemannian metrics on a bundle read through `TauCeti.WithFiberMetric`.

The fix belongs in a separate pull request: decide again whether those two forms are now statable, and rewrite the docstring sentence. The same pull request could replace the file's local `grassmannBundle`, `weight`, `VarifoldTendsto`, `blowUp`, `unitBallVolume`, `densityRatio`, `HasDensity` and `upperDensity` with the Tau Ceti declarations listed in C03.

## N01 — About forty new lines write subscripts and superscripts with TeX braces outside code spans

Examples: `P_{df_x(T_xΣ)}` (line 610), `Θ^{*k}(μ, ∞)` (line 1256), `F_{x₀,t₀}` (from line 1308), `η_{0,R}` (line 1885) and `ℰ_h^{cyl}` (9.1b). The older text puts such expressions in code spans. Put them in backticks, or write them in Unicode.

## N02 — Two of 9.1b's Checks leave the cylinder's plane implicit, and the first reuses the letter h

In 9.1b's first two Checks (lines 2052–2061), `ℰ_h^{cyl}` is written without its plane Π₀; Π₀ = Π is meant, the shorthand of the definition. In the first Check, the height h also shares its letter with the subscript of `ℰ_h`. Saying "with Π₀ = Π" and renaming the height would remove both ambiguities.

## N03 — Untouched text: many locators of the README are "line N" of a text extraction

Examples are "Simon1983 line 7295–7300" in 1.1, and the same form for Scharrer2022, AgnolettoCorreaHoyosDaSilvaNardulli2025, Simon2023 and EdelenSpolaor2023. A reader holding the book or the arXiv version cannot resolve these, although the References (line 2514) explain them. Most also give the theorem or section number. In a separate pull request, keep the theorem, section or printed page and drop the line numbers.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result | Change |
|---|---|---|---|---|---|
| 3.2a V_f, A_f (Check 1) | f(z) = z² on S¹ | vol_f(S¹) = ∫₀^{2π} 2 dθ = 4π | 2H¹(S¹) = 4π; [S¹] has mass 2π | holds | none |
| 3.2a local finiteness (Check 2) | f(t) = (cos t, sin t) on ℝ | each arc has infinitely many preimage arcs: A_f(arc) = ∞ | no varifold, as stated | holds | none |
| 3.2a no properness (Check 3) | inclusion of (0, ∞) in ℝ² | f⁻¹(closed unit disc) = (0, 1], not compact | A_f(B_1(0)) = 1 = H¹((0, 1) × {0}); V_f = [Σ] | holds | none |
| 3.2a smooth proper case; dilations | f proper; η_{x,λ} | f_#[Σ] with J = 1 is ∫1_A(f, df T) dvol_f = V_f | g_{η∘f} = λ⁻²g_f: volume × λ⁻ᵏ, 3.2's factor | holds | none |
| 3.2a Tau Ceti carriers | `TauCeti.inducedRiemannianMetric` with n = 0; `TauCeti.riemannianVolume` | a C¹ map with injective differential gives a C⁰ metric | volume needs `IsManifold I 1`, Lindelöf, continuous metric: second countable Σ suffices | holds | none |
| 6.3a centre independence; Λ criterion | x₁ at distance d; radii r₀ < R < R₀ | ratio_{x₁}(R) ≤ ratio_{x₀}(R + d)(1 + d/R)^k | middle radii: μ(B_R) ≤ μ(B_{R₀}) r₀^{−k} R^k | holds | none |
| 6.3a catenoid | h = 1, h = 5 | area 2πh + π sinh 2h = 17.677 at h = 1 | 2πR² = 21.244; ratio to πR² 1.9926 at h = 5, limit 2 | holds | none |
| 6.3a helicoid, cylinder | R = 2 | helicoid area ≥ 4R³/3 = 10.67, order R³ | cylinder 4π√3 = 21.77 < 8π = 25.13; Θ² = 0; intrinsic ball 4πr | holds | none |
| 6.3a centre-dependent bound | v(L, 1) + δ_{(0,P)} | about (1, 0): 2R, then 2R + 1 ≤ 3R | about 0: 2R + 1 > ΛR for R < 1/Λ | holds | none |
| 6.3b normalisation | k-plane at distance d; k = 1, N = 2, t₀ = 1 | (4πt₀)^{−k/2}(4πt₀)^{k/2}e^{−d²/4t₀} = e^{−d²/4t₀} | N-normalisation: (4π)^{−1/2} = 0.282 ≠ 1 | holds | none |
| 6.3b radial form, bound Λ/ω_k | μ(B_r) ≤ Λr^k | ∫₀^∞ r^{k+1}(2t₀)⁻¹e^{−r²/4t₀}dr = (4t₀)^{k/2}Γ(k/2 + 1) | Λπ^{−k/2}Γ(k/2 + 1) = Λ/ω_k; k = 2: 0.3183Λ | holds | none |
| 6.3b circles (Check 2) | C_R, k = 1 | √π R e^{−R²/4}; derivative zero at R = √2 | maximum √(2π/e) = 1.5203 | holds | none |
| 6.3b limits; catenoid (Check 3) | t₀ → ∞ and t₀ ↓ 0, r = √t₀ u | dominated by (Cu^k + μ(B_{R₀}))u e^{−u²/4} | catenoid: F < 2, tends to 2 and to 0 | holds | none |
| 6.3b against GaussianIsoperimetryAndClusters | its Conventions; hyperplane through 0 | e^{−W} = (4πt₀)^{−(N−1)/2}e^{−\|x − x₀\|²/4t₀} | γ^{N−1} = (2π)^{−1/2}F_{0,1/2}: 0.39894 = φ(0), half-space perimeter (its §2.3) | holds | none |
| 6.3b against RiemannianGeometry R4.9.6b | Euclidean ℝ², k = 1 | Θ_χ = ∫χ_y(4πτ)^{−1/2}e^{−d²/4τ}ds | = F_{y,τ}(χ_y H¹⌞C_{T−τ}) | holds | none |
| 8.3 existence; behaviour at infinity | V with growth; V⌞B, B bounded | lim sup R^{−k}‖V‖(B_{Rρ}) = Θ*ω_kρ^k | (V⌞B)_{0,R} has mass R^{−k}‖V‖(B) → 0 for k ≥ 1, constant for k = 0 | holds | none |
| 8.3 line; catenoid (Checks 1–2) | L_a; ends of 𝒞 | η_{0,R}L_a = L_{a/R}, density R⁻¹·R = 1 | tilt sin = 1/cosh x₃ = 1/ρ; limit v(plane, 2), ‖C‖(B_1) = 2π | holds | none |
| 8.3 non-conical limit (Check 3) | Σ_j v(S_{4^{j²}}, 1) | J = 2: 4 + 256 = 260 ≤ (4/3)·256 = 341.3 | along 4^{j²+j}: exponents ≤ −j or ≥ j + 1, limit 0 | holds | none |
| 9.1a θ = Θ; integrality | 7.2 (line 1525), 8.2 (line 1861) | ‖C‖(B_ρ) = Θω_kρ^k = θω_kρ^k | integral C forces θ ∈ ℕ; Sing_f^r ⊆ Sing_f^{r'} by 9.1 | holds | none |
| 9.1a w² = z³ (Check 2) | f(s) = (s², s³) | area element 4\|s\|² + 9\|s\|⁴; a⁴(1 + a²) = ρ² gives 2πρ²(1 + ρ/2 + …) | Θ = 2; λ⁻¹Γ = {w² = λz³} → v({w = 0}, 2) | holds | none |
| 9.1a \|t\|^{3/2} graph (Check 3) | k = 1, ρ = 0.01 | ∫_{−ρ}^{ρ}(3/4)\|t\|^{−1/2}dt = 3ρ^{1/2} = 0.3 → 0 | u″ unbounded: 0 ∈ reg¹ ∖ reg², C²-flat only | holds | none |
| 9.1b parallel plane (Check 1) | k = 1, h = 1, r = 2; then (½, 1) | ball: (1/8)·2·√3 = 0.433, scaled 0.433 | cylinder: 2·1/4 = 0.5, scaled 0.5 | holds | none |
| 9.1b tilted line; two comparison sets | α = π/4; α = π/3 | ball (2/3)sin²α = 1/3; cylinder 0.943 | Π = ℓ_0 ∪ ℓ_{π/2}: 4/3, against 4 for Π = ℓ_0 | holds | none |
| 9.1b dilation; one-sidedness | λ; half-line | λ^{−k}·λ^{−2}·(r/λ)^{−k−2} = r^{−k−2} | half-line inside Π: ℰ_h = 0 | holds | none |
| 9.2 new exceptions | v(L, 1), L through 0, restricted to B_1(0) | density at infinity 1 → 0 | F_{0,1}: 1 → erf(½) = 0.5205 | holds | none |
| 7.3 *Needs:* edit | "Layer 6.3–6.4" read at this head | range would take in 6.3a and 6.3b | the split keeps exactly 6.3 and 6.4, as on main | holds | none |
| Sample 1.1–1.3 (Simon1983 §38, printed pp. 228–229, line 7294–7317) | ℓ_θ, θ = π/6 | ‖P_{ℓ_θ} − P_{ℓ_0}‖ = \|sin θ\| = 0.5 | source: projection metric, G_n(A) = A × G, weight π_*V, mass, restriction | holds | none |
| Sample 1.4 (Theorem 4.4, line 1038–1045) | δ_{(je₁,P)} | masses 1, limit 0 | source: Radon compactness under local mass bounds, as 8.3 uses | holds | none |
| Sample 6.1 (40.1–40.3, line 7510–7540) | unit circle, ρ = 2 | left 2π/ρ = π | right 2π − 2π(1 − ½) = π | holds | none |
| Sample 6.3 | triple junction | ‖V‖(B_ρ(0)) = 3ρ | Θ = 3ρ/(2ρ) = 3/2 | holds | none |
| Sample 7.2, 8.2 (42.1, 42.6, 42.8; line 7733–7912) | two planes through 0 | VarTan(V, 0) = {V}, Θ = 2 | source: decay 42.1, cone 42.6, integrality 42.8, as 9.1a uses | holds | none |
| Sample 2.1 (11.8, line 2352–2364) | Lebesgue on ℝ², k = 1 | μ_{x,λ}(B_1(0)) = πλ → 0 | source: θ ∈ (0, ∞) μ-a.e. gives μ = θHⁿ⌞M | holds | none |
| Sample 9.4 (Simon2023 Theorem 1.1, line 84–96) | n = 3, m = 5, ℓ = 1 | n + m = 8 ≥ 8, ambient ℝ⁹ | source: n ≥ 3, m ≥ 2, n + m ≥ 8, ℓ ≥ 1, sing = {0}×{0}×K | holds | none |
| Headline theorems (15, `Suggested.lean` unchanged) | `monotonicity_identity` on the circle; ratio on S² | ρ = 2: π = π | f(π/2) = 8/π = 2.546 < π: curvature term needed | holds | none |

Samples 2.2, 4.5, 5.2 and 7.1 lie in untouched text that the change does not affect; they were checked in the previous round and not re-read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3b | GaussianIsoperimetryAndClusters, Conventions | main, README line 27–29 | yes: e^{−W}·μHE[n−1] for C¹ W; Gaussian weight ‖x‖²/2 + (n/2) log 2π | comparison, no *Needs:*; earlier in the merge order |
| 6.3b, Check 4 | GaussianIsoperimetryAndClusters §2.3 | main, line 129 | yes: half-space at distance s has P_γ = φ(s) | Check only |
| 6.3b, Scope | RiemannianGeometry R4.9.6b | main line 2145; head line 2147 | yes: Θ_χ(y, T; τ) = ∫χ_y(4πτ)^{−1/2}e^{−d²/4τ}ds | comparison only |
| 8.3 | GeometricCurrents G4i, G4j | this head, lines 1086 and 1158 (added by this pull request) | yes, for currents; G4j's catenoid Check points back to 8.3 | scope pointer, no *Needs:* |
| 9.1a | GeometricCurrents G4k | this head, line 1210 | yes: the same definition for currents (Q[[π]], Q ≥ 1) | scope pointer |
| 9.1a | RiemannianGeometry/MinimalSurfaces 6.3b | this head, line 1420 | yes: branched minimal immersions; their branch points lie in the parameter surface | distinction only |
| 9.2 | HopfRinow Layer 1 | main (Completed), README line 346–348 | yes: local existence and uniqueness of the geodesic from (p, v), on the overlap of two intervals; applied in M and M' | *Needs:* line unchanged since `main`; the statement it supports is narrowed by the change |

- Source passages read at their locators: 12 (Simon1983 §§4, 11, 22, 38, 40, 42 at line 1038–1045, 2352–2364, 3804–3814, 7294–7341, 7510–7540, 7733–7912; Simon2023 line 73–96; EdelenSpolaor2023 line 100–135; Scharrer2022 line 496–520). Each supports the statement as written.
- Library declarations opened at the pins: `TauCeti.inducedRiemannianMetric` (`TauCeti/Geometry/Manifold/Riemannian/Induced.lean`), `TauCeti.riemannianVolume` (`…/Riemannian/VolumeDensity/Volume.lean`), `GaussianFourier.integral_rexp_neg_mul_sq_norm` (`Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`, needs `[MeasurableSpace V] [BorelSpace V]`), `MeasureTheory.lintegral_eq_lintegral_meas_lt` (`Mathlib/MeasureTheory/Integral/Layercake.lean`, any measure), `TauCeti.grassmannBundle.metricChangeHomeomorph`, and the Tau Ceti varifold files of C03. None of the six new objects is in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 7 of 7 (table above). No range citation of this README, or of another roadmap citing Varifolds, takes in a new section.
- Record: the 33 deleted lines all return rewrapped or extended; no layer or item is removed, retitled or renumbered.
- Dependency check, run again: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.
- Automatic checks, run again: the only failure in this folder is the form check for TeX syntax, 52 hits, all on new lines (N01). `Suggested.lean` keeps a bare `import Mathlib` (a note about form, not raised).
- Elaboration (`lake env lean` on `Suggested.lean`): 15 `declaration uses sorry` warnings and nothing else. The file is unchanged since `main`, so its elaborated signatures are those the previous round compared.

Overlap check: read GeometricCurrents, GeometricMeasureTheory, RiemannianGeometry, RiemannianManifoldsWithConvexBoundary, ManifoldOptimization (open lists) and GeometricCurrents, GeometricMeasureTheory, MinimalSurfaces (main). The shared objects and their owners:

- blow-down limits, tangent cones at infinity and flat singular points: GeometricCurrents G4j and G4k own them for currents, this roadmap's 8.3 and 9.1a for varifolds, and each points to the other;
- the weighted codimension-one measure: GaussianIsoperimetryAndClusters (Conventions);
- the cut-off ratio Θ_χ: RiemannianGeometry R4.9.6b. Section 6.3b only compares with these two.

No object has two owners. Ownership against the open pull requests was checked through the roadmap search over their heads.

Source independence: changed passages only. 7 passages compared, with 4 sources and one roadmap:

- 3.2a against Scharrer2022 Lemma 2.3 (line 498–520);
- 6.3a against Simon1983 40.2–40.3 (line 7510–7540);
- 8.3 against Simon1983 §42 (line 7733–7745);
- 9.1a against EdelenSpolaor2023 Definition 1.1.1 (line 104–112) and against Simon2023 (line 73–83);
- 9.1b against Simon1983 Lemma 22.2 (line 3804–3814);
- 6.3b against GaussianIsoperimetryAndClusters' Conventions.

Nothing is shared beyond formulas and standard names; the longest run is 3 words, "some tangent cone", 9.1a against EdelenSpolaor2023 line 110. The largest share of locators is Simon1983, 89 of 146. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 7–9 give the tangent-cone and singular-set notions in which Simon (Annals 2023, Theorem 1.1) and Edelen–Spolaor (2019, Theorem 1.4) are stated, as §9.4 shows (README; Simon2023 and EdelenSpolaor2023 read). The description says that the new sections are notions recent papers need; the README names no such paper.

## Not verifiable

- The six new sections cite no source, so their identity with the notions of the papers the description refers to (through an external census page, not read) was not checked against those papers.
- Allard1972, Federer1969 and Maggi2012 are uncertified in the manifest (cited by section only) and were not read.

Automatic checks set aside as false positives: a rerun of the check for changes outside the folder, made without the pull request's list of its own folders, flagged the seven other roadmap folders this pull request revises. They are its own, and each has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: the six new sections of `TauCetiRoadmap/Varifolds/README.md` (lines 597–637, 1248–1351, 1882–1930, 1977–2069) cite no source. Their wording was compared only with the cached Simon1983, Scharrer2022, Simon2023 and EdelenSpolaor2023, not with the research papers the description says they come from.
