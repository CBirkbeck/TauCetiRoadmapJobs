# Review of GeometricMeasureTheory (pull request #6212 at 7da0b3f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 432 changed lines since `5fb24ec`. Checked: the new §1.2 (arclength integral), §2.5 (Jones β-numbers) and Layer 7 (§7.1–§7.3, perimeter on weighted Riemannian manifolds), and the rewritten overview, conventions, layer introductions, dependencies, scope and supplier contracts. Every Check was recomputed, the Tau Ceti and Mathlib names were opened at the pin, and the dependency check and elaboration were run. The mathematics of the new sections holds. One finding blocks: after this change two roadmaps own the chart comparison of perimeters on the round sphere, the new §7.3 *Charts* and RiemannianGeometry R4.9.6a. There are four small corrections (no source for the new sections, an outdated list of consumers, the description's account of the changes, and one remark on untouched text), one format note and one question. Four points are left for the human reviewers.

## R01 (P2) — The chart comparison of perimeters on the round sphere now has two owners: §7.3 *Charts* states it for every Riemannian manifold, and RiemannianGeometry R4.9.6a still constructs it

As things stand, whoever implements R4.9.6a builds the spherical chart and partition-of-unity comparison a second time, and its normalisations can drift from those of §7.3. §7.3 *Charts* (README lines 1242–1252) states that local finiteness of perimeter can be checked in a chart. It also gives the perimeter measure there as the image of `ρ (σᵀ G⁻¹ σ)^{1/2} |Dχ_s̃|`. §7.1's route provides the partition-of-unity step. On the round sphere these are the comparisons that RiemannianGeometry R4.9.6a owned on `main`. At this head R4.9.6a (RiemannianGeometry README line 2065) keeps "Construct the smooth-chart/pullback and partition-of-unity comparisons for spherical finite-perimeter sets here", and its next sentence says that those sets and their perimeter measures are this roadmap's §7.1–§7.3. The description acknowledges the overlap ("RiemannianGeometry R4.9.6a keeps its own chart comparison of perimeters, which overlaps the new GeometricMeasureTheory §7.3").

RiemannianGeometry consumes this roadmap and §7.3 is the general statement, so §7.3 should own the comparison. The smallest repair is to that one sentence of R4.9.6a, which is part of this pull request: it would cite §7.3 *Charts* (and §7.1 for the `C¹` form) instead of constructing the comparison. R4.9.6a's polarization, cap comparison and normalisation would stay where they are.

## C01 — The five new sections cite no source, though §2.5 attributes its numbers to Jones and uses conventions from particular papers

A reader cannot match these sections to the literature they come from. In §2.5 that covers the cube numbers (with `3Q` and `diam Q`), the parabolic numbers and the averaged `L^p` normalisation. It also covers §1.2's convention that a non-rectifiable curve has extended integral `∞` "for the modulus of a family of curves", and the existence theorem of §7.3. §§1.2, 2.5 and 7.1–7.3 (lines 195–249, 435–479, 1110–1301) carry no locator, and the References (lines 1849–1875) are unchanged. Each statement comes with a route, so no stated result is unsupported. Please cite the works each definition is taken from, with theorem or section numbers, and add them to the References: Jones's paper and the papers of the parabolic and `L^p` numbers for §2.5, a text on the modulus of curve families for §1.2, and a text on BV functions or perimeter on Riemannian manifolds for Layer 7.

## C02 — The lists of consumers do not record that GeometricCurrents and RiemannianGeometry now use Layer 7

A reader of this roadmap cannot see who depends on the new layer. Downstream consumers says "GeometricCurrents consumes Layers 2–6" (line 1315) and "RiemannianGeometry consumes Layer 1 and §6.4 … and Layers 3–5" (line 1319). The last bullet of Scope and ownership has GeometricCurrents build "on Layers 2–6" (line 1423). At this head GeometricCurrents G6.2 (its README line 1413, and its supplier table at line 93) and RiemannianGeometry R4.9.6a (line 2065) both cite §7.1–§7.3. Adding "and §7.1–§7.3" to the two consumer entries and to the Scope line would make them accurate.

## C03 — The description's notes on changes to existing text leave out most of this roadmap's rewritten passages and its new citation of GaussianIsoperimetryAndClusters

For this roadmap the description names only "Conventions 7 and 8" among the changes to existing text, and says "Everything else is new text." At this head the following are also rewritten: the overview's first paragraph and its layer guide, Convention 1, the opening paragraphs and Dependencies of Layers 1 and 2, the Scope paragraph, the DifferentialGeometry entry and the Layer 1 Tau Ceti contract. The head also lists GaussianIsoperimetryAndClusters §2.1 and §3.1 under the roadmaps owned elsewhere and consumed here. Text that would be right: "GeometricMeasureTheory: the overview, the layer guide, Conventions 1, 7 and 8, the introductions and Dependencies of Layers 1 and 2, the Scope and the supplier contracts name the new sections; GaussianIsoperimetryAndClusters §2.1 and §3.1 (in Tau Ceti as `TauCeti.weightedPerimeter` and `TauCeti.Cluster`) are cited as the flat case of §7.1–§7.2. No statement of Layers 1–6 changes."

## C04 — Untouched text: `TauCetiRoadmap/GeometricMeasureTheory/Suggested.lean`, Layer 5 — two theorems restate declarations that the pinned Tau Ceti proves

This is for a separate pull request. As targets, `countablyRectifiable_reducedBoundary` (line 171) and `perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (line 209) ask an implementer for nothing. The pin has `TauCeti.countablyRectifiable_reducedBoundary` (`TauCeti/Analysis/BoundedVariation/Rectifiable.lean`), which holds for any additive Haar measure without the hypotheses `hu` and `hfin`. It also has `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (`TauCeti/Analysis/BoundedVariation/Slicing/Criterion.lean`) with the same binders and conclusion. The repair is to name them on `*In Tau Ceti:*` lines in §5.3 and §5.4 and to drop the two restatements and their mention in the module docstring. The blow-up theorem at the pin assumes dimension at least 2, so the general statement in `Suggested.lean` stays.

## N01 — Layer 7's Dependencies say "No other section of this roadmap is used", but the first Check of §7.3 (line 1284) rests on the second Check of §5.3; add "and, for a Check only, §5.3".

## Questions for the author

- In §2.5, `β_p` is normalised by the average `σ(A)⁻¹`, and the first Check names the normalisation by `r⁻¹` (that is `r⁻ᵏ` for `k = 1`) as the variant to exclude. Is the averaged form the one used by the papers that motivated the section? The `L^p` numbers of David and Semmes, as I recall them, use `r⁻ᵏ`. The two differ by the factor `(σ(A)/rᵏ)^{1/p}`, which is bounded above and below only for Ahlfors-regular `σ`. What stopped me: the section names no source, and I did not open those papers.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.2 definition, first Check | `γ(t) = (t, t)` and `(t², t²)` on `[0, 1]`, `ρ = x`; `c(ℓ) = (ℓ/√2, ℓ/√2)` | `∫ t√2 = √2/2`; `∫_0^{√2} ℓ/√2 = √2/2`; `∫ t²·2√2 t = √2/2`; without speed `1/2`, `1/3` | holds | none |
| §1.2 second Check | out-and-back path on `[0, 2]`, `ρ = 1`; a constant path | integral `2` against `H¹(trace) = 1`; `L = 0` gives `0` | holds | none |
| §1.2 extended integral, third Check | `(t, t sin(1/t))` on `[0, 1]` and on `(0, 1]` | variation `≥ Σ 1/(kπ) = ∞`, so the `[0, 1]` term is `∞`; compact subarcs of `(0, 1]` are rectifiable, `ρ = 0` gives `0` | holds | none |
| §1.2 speed formula | graph `t ↦ (t, h(t))` | `‖γ'‖ = √(1 + h'²)`; change of variables `ℓ = s(t)`, `s' = ‖γ'‖` a.e. | holds | none |
| §1.2 reversal | decreasing `φ` onto `[a, b]` | pinned `…_comp_of_antitoneOn` gives `ℓ ↦ c(L − ℓ)`; `∫_0^L ρ(c(L − ℓ)) = ∫_0^L ρ(c(ℓ))` | holds | none |
| §1.2 multiplicity | `γ` pausing at `y₀` on `[t₁, t₂]`; `L = 0` | `#γ⁻¹(y₀) = ∞` against a finite `#c⁻¹(y₀)`, at countably many `y₀` (`H¹`-null); `∞ · 0 = 0` | holds | none |
| §2.5 first Check | `Σ = {(−1,0), (1,0), (0,1)}`, counting `σ`, `r = 2`, `k = 1` | scatter eigenvalues `2`, `2/3`: `β₂ = √(1/18) = 0.2357`; least altitude `1`: `β_∞ = 1/4`; `r⁻¹` form `√(1/12) = 0.2887` | holds | none |
| §2.5 `β_p ≤ β_q ≤ β_∞` | same data, `p = 1` | best `L¹` line `y = 0`, sum `1`: `β₁ = 1/6 = 0.1667 ≤ 0.2357 ≤ 0.25` | holds | none |
| §2.5 second Check | `TauCeti.ParabolicSpaceTime ℝ`, `Σ = {(s, s)}`, radius `2`, `k = 0` | `|s| + √|s| ≤ 2 ⇔ |s| ≤ 1`; `min_h max_{|s|≤1} |s − h| = 1` at `h = 0`: `β_∞ = 1/2`; Euclidean `0` | holds | none |
| §2.5 cube numbers, competitors meeting `3Q` | `Σ ∩ 3Q` empty or not | empty: `0` either way; else the Chebyshev centre lies in `conv(Σ ∩ 3Q) ⊆ 3Q`, so nothing is lost | holds | none |
| §2.5 parabolic distance and dilation | `(y, s)`, `H × ℝ`; `(λy, λ²s)` | `inf ‖y − h‖ + |s − t|^{1/2} = d(y, H)` at `t = s`; distances scale by `λ`, `r ↦ λr` | holds | none |
| §7 weighted divergence | `W` of class `C¹`, field `X` | `div(e^{−W}X) = e^{−W} div X − e^{−W} dW(X)` (pinned `divergence_smul_function`) `= e^{−W} div_μ X` | holds | none |
| §7.1 first Check | Gaussian weight, `{x₁ < 0}`; ball, `W = 0` | `φ(0) = (2π)^{−1/2} = 0.398942`; `n ω_n r^{n−1}` (`TauCeti.perimeter_ball`) | holds | none |
| §7.1 second Check, constant weights | hemisphere of `S¹`, `S²` | `S¹`: `1·ω₁ = 2`, normalised `2/2π = 1/π`; `S²`: `2π/4π = 1/2`; field `−(e_{n+1} − x_{n+1}x)/√(1 − x²_{n+1})` points outward | holds | none |
| §7.1 third Check | Gaussian on `ℝ` without `−dW(X)` | `sup ∫ X'φ = ∫ |φ'| = ∫ |t| φ = 2φ(0) = 0.797885`, against `0` with the term | holds | none |
| §7.2 weight comparison | `Y = e^{−W}X / max`, `X = m e^{W} Y` | `‖Y‖ ≤ 1`; `‖X‖ ≤ m / e^{−W(x)} ≤ 1`; integrals scale by `max` and `m` | holds | none |
| §7.2 first Check | `s = ⋃ (1/(2k+1), 1/(2k))` in `(0, 1)` and `(−1, 1)` | relatively compact `V` meets finitely many endpoints; `P(s; (0,1)) = Σ 2 = ∞`; near `0` infinitely many | holds | none |
| §7.2 third Check | the 3-cluster on `S²` | cells `2π` each (equator; `π + π`); `½ · 6π = 3π = π + π + π` | holds | none |
| §7.3 *Charts* | `τ = G⁻¹σ/λ`, `λ = (σᵀG⁻¹σ)^{1/2}` | `g(X, σ_s) ρλ = ρ X̃ᵀσ`, matching the pinned polar identity; `τᵀGτ = 1` | holds | none |
| §7.3 complements | `M ∖ s` | divergence theorem: `∫_{M∖s} div X = −∫_s div X`, so same `|Dχ|`, `σ ↦ −σ`, `ν ↦ −ν` | holds | none |
| §7.3 *Frames* | trivializations differing by `Φ_y` | `‖avg(Φ_y τ) − Φ_x avg(τ)‖ ≤ sup_{B_r} ‖Φ_y − Φ_x‖ · sup ‖τ‖ → 0` | holds | none |
| §7.3 cap Check | `S¹`, `S²`, cap `x_{n+1} > t` | masses `2` and `2π√(1 − t²)` `= n ω_n (1 − t²)^{(n−1)/2}`; normal points into `{x_{n+1} < t}` | holds | none |
| §7.3 lune Check | vertex `e₃`, chart `(x₁, x₂)` | arcs of length `r` each; `e₁ ↦ (1,0)`, `e₂ ↦ (0,1)`; average `(1/2, 1/2)`, norm `0.7071 ≠ 1`; `dφ` isometric at `e₃` | holds | none |
| §7.3 first Check against §5.3 | unit square, corner `0` | sides carry `σ = e₁`, `e₂`; average `(1/2, 1/2)`, so corners excluded, as §5.3's Check says | holds | N01 |
| R01: R4.9.6a against §7.3 *Charts* | round `S²`, `G` from `TauCeti.sphereRoundMetric` | both give the chart form of the spherical perimeter measure; §7.3 covers every chart of `S²` | two owners | R01 |
| C04: `countablyRectifiable_reducedBoundary` | `volume`, additive Haar | pinned: no hypotheses, any Haar `μ`; `Suggested.lean` adds `hu`, `hfin`; same conclusion | restated | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | DifferentialGeometry, *Rectifiable curves and geometric measure theory* | yes, on `main` | yes: line integral of 1-forms, sign reversal under decreasing reparametrization | contrast only, not a need |
| §7.1 | GaussianIsoperimetryAndClusters §2.1 | yes, on `main` | yes: weighted perimeter of a `C¹` weight, `TauCeti.weightedPerimeter` at the pin | flat case, consumed through Tau Ceti |
| §7.1 (Check) | GaussianIsoperimetryAndClusters §2.3 | yes, on `main` | yes: `P_γ` of a half-space is `φ(s)` | Check only |
| §7.2 | GaussianIsoperimetryAndClusters §3.1 | yes, on `main` | yes: `q`-clusters, total perimeter `½ Σ`, `TauCeti.Cluster` at the pin | flat case |
| Scope (owned elsewhere) | GaussianIsoperimetryAndClusters §2.1, §3.1 | yes | yes | that roadmap uses Layers 2, 5, 6; no cycle between sections, since Layer 7 feeds none of them |

- Previous review (of an earlier pull request, at `a6197f3`): no findings, so nothing to repair.
- Record: the merge-base README has 6 layers; the head keeps every id, subject, item, Check and the anchors `g1--…` and `g3--…`, and adds Layer 7. The 30 deleted lines are paragraphs rewritten with their content kept.
- Source locators: Simon 1983 Theorem 14.3 (p. 72; line 2720) and 6.1 (p. 35; line 1451), the sections §7.3 relies on, were read. Seeded targets 2.5 and 7.1–7.3 carry no locator (C01). The other seeded targets lie in untouched text that the change does not affect.
- Library declarations opened at the pin: about 40. Among them are the arclength lemmas (`TauCeti/Topology/MetricSpace/Arclength/Basic.lean`), the curve area formula (`TauCeti/MeasureTheory/Function/AreaFormula/Curve.lean`) and `TauCeti.ParabolicSpaceTime`. They also include the Riemannian volume, divergence, divergence theorem, chart Gram matrix and density, the round sphere, `TauCeti.existsUnique_restrict_eq`, and the weighted perimeter, cluster, polar density, reduced boundary and outer normal; each matches its supplier contract.
- Cross-roadmap citations resolved: GaussianIsoperimetryAndClusters §2.1, §2.3, §3.1; the DifferentialGeometry section; RiemannianGeometry R4.9.6a (line 2063 on `main`, 2065 at the head); GeometricCurrents G6.2 (line 1413) and its supplier table (line 93); Varifolds 9.1b.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` gives 14 `sorry` warnings and nothing else. The file is unchanged by this pull request, so its `#check` comparison stands from earlier reviews. C04 was decided by reading the pinned statements.
- Downstream use: GeometricCurrents G6.2, perimeter for a Riemannian metric, 5 clauses: metric → Mathlib `RiemannianBundle`; volume → `TauCeti.riemannianVolume`; divergence → `TauCeti.Manifold.divergence`; perimeter and local finiteness → §7.1, §7.2; perimeter measure in charts → §7.3. RiemannianGeometry R4.9.6a, finite-perimeter sets of the round `S²`, 4 clauses: metric → `TauCeti.sphereRoundMetric`; distance → `TauCeti.riemannianEDist_sphere`; perimeter → §7.1–§7.2; chart comparison → §7.3 *Charts* and R4.9.6a both (R01).

Overlap check: read Isoperimetry, GaussianIsoperimetryAndClusters and Varifolds (on `main` and at this head), FirstDirichletEigenvalueAndFaberKrahn (open) and GeometricCurrents (this head). Shared objects:
- The flat weighted perimeter and clusters are owned by GaussianIsoperimetryAndClusters §2.1 and §3.1 (in Tau Ceti) and cited here.
- The chart description of Riemannian perimeter has two owners, this roadmap and RiemannianGeometry R4.9.6a (R01).
- The Varifolds 9.1b height excess, relative to a fixed set, is distinct from the β-numbers of §2.5, which take an infimum over planes.

Searches of the READMEs of the open roadmap pull requests and of `main` for β-numbers, arclength integrals of functions and perimeter on manifolds found no other owner.

Source independence: changed passages only. 9 added passages were compared with 3 sources (Simon1983, the Maggi2012 extract, AnzellottiGiaquinta1978); the longest shared run is 7 words, the standard phrase "a set of locally finite perimeter in". Largest share: Simon1983, 11 of 19 locators. Layer 7 is added; contents compared with Simon1983 (§§1–42 and the appendices): independent, with no chapter on arclength integrals, β-numbers or Riemannian perimeter.

Research link: Layers 2 and 5 are the rectifiability, area–coarea and De Giorgi–Federer theory of Simon 1983 (§§11–14) and Maggi 2012 on which varifold and current regularity rest. The new Layer 7 carries that perimeter theory to weighted Riemannian manifolds for GeometricCurrents G6.2 and RiemannianGeometry R4.9.6a. This rests on the README and Simon 1983.

## Not verifiable

- The sources behind §1.2, §2.5 and Layer 7: the README names none, so none could be read (C01, and the question).
- Federer1969 4.5.11 (§5.4, untouched): paywalled, cited by locator only.
- Maggi2012 §13.2 and Chapter 16 (Layer 5, untouched): only the author's extract (contents, synopses, index) is legally readable.
- C04 was not elaborated: the two Tau Ceti modules have no built object files at the pin, so it was decided by reading the pinned statements.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- Licence: the Maggi2012 extract was read from the CVGMT server of the Scuola Normale Superiore, which the README's References link; it is classed as an institutional copy.
- Licence: the README's References list prior formalisations (MovingSofa, a Hugging Face problem archive, hojonathanho/isoperimetric and its LeanPool copy, kim-em/isoperimetric). The declarations of `Suggested.lean` were not compared with them.
- Not tested: the new sections cite no source, so their wording and hypotheses were compared only with Simon1983, the Maggi2012 extract and AnzellottiGiaquinta1978.
- Scope: the description says the new sections were selected from an external census of definitions used in recent papers (a cbirkbeck.github.io page). The README names none of those papers.
