# Review of GeometricMeasureTheory (pull request #6212 at 93fe9e5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 486 changed lines since `5fb24ec`. Checked: the new §1.2, §2.5 and Layer 7 with the source citations added to them (every new locator was read in Hajłasz 2003, Jones 1990, Badger–Schul 2017, Bortz et al. 2023 and Ambrosio–Ghezzi–Magnani 2015, and each normalization identity of §2.5 was recomputed), the rewritten overview, conventions, dependencies, consumers, scope and supplier contracts, the dependency check and the elaboration. No finding remains in this folder; the one earlier finding is deferred to RiemannianGeometry and stands. There are three small corrections (one on the description, one missing hypothesis in an attribution, one on untouched text) and no format note. Three points are left for the human reviewers.

## Deferred findings

- D01 — stands

## C01 — The description says R4.9.6a no longer constructs the spherical chart comparison, but at this head it still does

A reader of the description concludes that the chart comparison of perimeters has a single owner. The description says "R4.9.6a takes the finite-perimeter sets of the round sphere and their comparison with Euclidean ones in charts from GeometricMeasureTheory §7.1–§7.3 … instead of constructing that comparison itself". At this head the paragraph of RiemannianGeometry R4.9.6a (its README, line 2065) still reads "Construct the smooth-chart/pullback and partition-of-unity comparisons for spherical finite-perimeter sets here", followed by the sentence that cites §7.1–§7.3; that file was last changed in the pull request's first commit. Either the sentence of R4.9.6a is brought in line with the description, or the description would say: "R4.9.6a cites GeometricMeasureTheory §7.1–§7.3 for the finite-perimeter sets of the round sphere and their perimeter measures, and still constructs the chart and partition-of-unity comparison itself."

## C02 — §7.1 and §7.3 attribute their statements to Ambrosio–Ghezzi–Magnani for every oriented `M`; the paper's manifolds are also connected

The attribution covers slightly more than the source. §7.1 (line 1159) says "For an oriented `M`, a smooth `W` and `μ(s ∩ U) < ∞` this is the supremum (12)", and §7.3 (line 1255) "When `M` is oriented and `s ∩ U` has finite volume and finite perimeter". The paper's standing assumption (§2.1, p. 492) is a smooth, oriented, connected manifold. No stated result depends on it, since the roadmap's definitions and its chart route do not use connectedness. Writing "oriented and connected" in the two sentences makes the comparison exact.

## C03 — Untouched text: `TauCetiRoadmap/GeometricMeasureTheory/Suggested.lean`, Layer 5 — two theorems restate declarations that the pinned Tau Ceti proves

This is for a separate pull request, as in the previous review. `countablyRectifiable_reducedBoundary` (line 171) and `perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (line 209) ask an implementer for nothing: the pin has `TauCeti.countablyRectifiable_reducedBoundary` (`TauCeti/Analysis/BoundedVariation/Rectifiable.lean`, for any additive Haar measure and without the hypotheses `hu` and `hfin`) and `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (`TauCeti/Analysis/BoundedVariation/Slicing/Criterion.lean`, same binders and conclusion). The repair is to name them on `*In Tau Ceti:*` lines in §5.3 and §5.4 and to drop the two restatements and their mention in the module docstring.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.2 definition against Hajłasz Thm 3.2, Def 3.11 | rectifiable `γ`, `ϱ` Borel into `[0, ∞]` | source: `∫_0^{ℓ(γ)} ϱ(γ̃(t)) dt` with `γ̃` the unique 1-Lipschitz arclength factor; README: `∫⁻_{[0, L]} ρ(c(ℓ)) dℓ` | agree | none |
| §1.2 speed formula against Hajłasz Thm 3.12 | `γ(t) = (t², t²)`, `ρ = x` on `[0, 1]` | `∫ t² · 2√2 t dt = √2/2`; via `c`: `∫_0^{√2} ℓ/√2 dℓ = √2/2` | holds; source has Lipschitz `γ`, metric derivative | none |
| §1.2 modulus convention against Hajłasz Def 5.1 | non-rectifiable compact path; constant path | extended integral `∞ ≥ 1`: no constraint on `ρ`; constant path gives `0 < 1`, and the source's family is the nonconstant rectifiable curves | consistent | none |
| §2.5 Jones's number `= β_∞(Σ; 3Q, ℓ/2, 𝒫) = 2√2 β_{1,Σ}(Q)` | `Σ ⊇ 3Q`; `Σ ∩ 3Q = ∅` | width `3ℓ`: Jones `3`; `inf sup d = 3ℓ/2`, `β_{1,Σ}(Q) = 3/(2√2)`, times `2√2` is `3`; empty: `0 = 0` | holds | none |
| §2.5 `β_Σ(3Q) = β_∞(Σ; 3Q, 3ℓ√n, 𝒫) = β_{1,Σ}(Q)/3` | `n = 2`, `Σ ⊇ 3Q` | `diam 3Q = 3ℓ√2`; source `(3ℓ/2)/(3ℓ√2) = 0.3536`; `β_{1,Σ}(Q)/3 = 1.0607/3 = 0.3536` | holds | none |
| §2.5 `β_{k,p}(σ; x, r)` is twice the Badger–Schul number of the ball | three-point `Σ` of the first Check, `r = 2`, `p = 2` | source scale `diam = 4`: `(2/9)^{1/2}/4 = 0.117851`; README `0.235702` | holds (dimension `≥ 1`, so `diam = 2r`) | none |
| §2.5 `r⁻ᵏ` normalization, Badger–Schul (1.9) | same data, `k = 1` | `(σ(A)/r)^{1/2} · 0.235702 = (3/2)^{1/2} · 0.235702 = 0.288675`, the first Check's value `(1/12)^{1/2}` | holds | none |
| §2.5 parabolic `γ` of Bortz et al. | `Σ` parabolic ADR, `(Z, τ) ∈ Σ` | source: `inf_P (⨍_{Σ ∩ C_r} (d_p/r)² dσ)^{1/2}`, `P` hyperplanes containing a line parallel to the time axis; README: `β_2(σ; C_r, r, {H × ℝ})` | agree; `0 < σ(Δ) < ∞` by ADR | none |
| §7.1 against Ambrosio–Ghezzi–Magnani (5), (12), Def 2.1 | `ω = e^{−W} vol_g`; fields `ϕX` | `L_X ω = (div X − dW(X)) ω`; `{ϕX}` with `g(X, X) ≤ 1`, `|ϕ| ≤ 1`, `ϕ` compactly supported is the README's admissible class | agree | C02 |
| §7.3 sign against Ambrosio–Ghezzi–Magnani (9), Thm 3.3 | `u = 1_s` | source: `−∫ u div_ω(ϕX) ω = ∫ ϕ dD_X u`, `D_X u = g(X, ν_u) ‖D_g u‖`; README: `∫_s div X = −∫ g(X, σ_s) d|Dχ_s|` | same sign, `σ_s = ν_u` | none |
| Layer 7 Dependencies, "§5.3 for the first Check of §7.3 only" | unit square, corner `0` | averages of `σ` tend to `(1/2, 1/2)`, norm `0.7071 ≠ 1`: corner excluded, as §5.3's second Check | holds | none |
| D01: R4.9.6a against §7.3 *Charts* | round `S²` | R4.9.6a still constructs the chart comparison; §7.3 states it for every chart | two owners (deferred) | none here |
| C03: `countablyRectifiable_reducedBoundary` | `volume` | pinned: any additive Haar `μ`, no hypotheses; `Suggested.lean` adds `hu`, `hfin`; same conclusion | restated | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | DifferentialGeometry, *Rectifiable curves and geometric measure theory* | yes, on `main` | yes: line integral of 1-forms along rectifiable curves | contrast only, not a need |
| §7.1 | GaussianIsoperimetryAndClusters §2.1 | yes, on `main` | yes: weighted perimeter of a `C¹` weight | flat case |
| §7.1 (Check) | GaussianIsoperimetryAndClusters §2.3 | yes, on `main` | yes: explicit perimeters, half-space value `φ(s)` | Check only |
| §7.2 | GaussianIsoperimetryAndClusters §3.1 | yes, on `main` | yes: clusters, total perimeter `½ Σ` | flat case |
| Scope (owned elsewhere) | GaussianIsoperimetryAndClusters §2.1, §3.1 | yes, on `main` | yes | Layer 7 feeds no section of that roadmap |

- Previous review's remarks: R01 — not repaired: deferred (D01). C01 (no sources) — repaired: §1.2, §2.5, §7.1 and §7.3 cite five works, all read at their locators. C02 (consumers) — repaired: Downstream consumers and the last Scope entry name §7.1–§7.3. C03 (description) — repaired for this folder; see C01 for another sentence. C04 — not repaired, untouched text (C03 here). N01 — repaired ("§5.3 for the first Check of §7.3 only"). The question on the averaged normalization is answered by the new paragraph of §2.5 and Badger–Schul (1.6), (1.9).
- Record: the merge-base README has 6 layers; the head keeps every id, subject, item and anchor and adds Layer 7. The 33 deleted lines are paragraphs rewritten with their content kept.
- Source locators read against the text, 17: Hajlasz2003 Theorem 3.2 (line 310), Definition 3.11 (line 500), Theorem 3.12 (line 515), Definition 5.1 (line 661); Jones1990 §1, printed p. 2 (lines 77–85); BadgerSchul2017 (1.6), (1.7) and the sentence after (lines 237–253), (1.9) (lines 274–284), Definition 3.3 and Theorem 3.4 (lines 521–531); BortzEtAl2023 Definition 2.9 (line 333), the definition of `γ` before (2.17) (lines 375–396), with (2.1) and (2.5) for the cube and the surface measure; AmbrosioGhezziMagnani2015 (5) (line 237), Definition 2.1 (line 323), (12) (line 339), Remark 2 (line 676), Theorem 3.3 (line 974), and (9) for the sign. The seeded targets 2.5 and 7.3 fall in the change; the others lie in untouched text the change does not affect.
- Library declarations: the two pinned theorems of C03 were opened again (`TauCeti/Analysis/BoundedVariation/Rectifiable.lean`, `…/Slicing/Criterion.lean`). The declarations named by §1.2, §2.5 and Layer 7 were opened at the pin in the previous review; no name was added since, and the pins are unchanged.
- Cross-roadmap citations resolved: GaussianIsoperimetryAndClusters §2.1, §2.3, §3.1 and the DifferentialGeometry section on `main`; RiemannianGeometry R4.9.6a (line 2065) and GeometricCurrents G6.2 (line 1413) and its supplier table (line 93) at this head.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No file outside the pull request's own folders is changed.
- Elaboration: `Suggested.lean` gives 14 `sorry` warnings and nothing else. The file is unchanged by this pull request, so no `#check` comparison changed.
- Downstream use: GeometricCurrents G6.2, perimeter for a Riemannian metric, 5 clauses: metric → Mathlib `RiemannianBundle`; volume → `TauCeti.riemannianVolume`; divergence → `TauCeti.Manifold.divergence`; perimeter and local finiteness → §7.1, §7.2; perimeter measure in charts → §7.3. RiemannianGeometry R4.9.6a, finite-perimeter sets of the round `S²`, 4 clauses: metric → `TauCeti.sphereRoundMetric`; distance → `TauCeti.riemannianEDist_sphere`; perimeter → §7.1–§7.2; chart comparison → §7.3 *Charts* and R4.9.6a both (D01).

Overlap check: read Isoperimetry, GaussianIsoperimetryAndClusters and Varifolds (on `main` and at this head), FirstDirichletEigenvalueAndFaberKrahn (open) and GeometricCurrents (this head). Shared objects: the flat weighted perimeter and clusters, owned by GaussianIsoperimetryAndClusters §2.1 and §3.1 and cited here; the chart description of Riemannian perimeter, owned here and also constructed in RiemannianGeometry R4.9.6a (D01). A search of the READMEs on `main` and of the open roadmap pull requests for β-numbers, arclength integrals of functions, the modulus of curve families and perimeter on Riemannian manifolds found no other owner. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 12 added passages were compared with 5 sources (Hajlasz2003, Jones1990, BadgerSchul2017, BortzEtAl2023, AmbrosioGhezziMagnani2015); none reproduces a source's sentence, and the longest shared run is the 6 words of a standard phrase ("of the traveling salesman theorem in"). Largest share: Simon1983, 11 of 36 locators. Layer 7 is added; contents compared with Simon1983 and with AmbrosioGhezziMagnani2015 (§§2.1–2.4, 3): independent, since §7.1–§7.3 do not map onto a run of either's sections.

Research link: Layers 2 and 5 are the rectifiability and De Giorgi–Federer theory of Simon 1983 and Maggi 2012. §2.5 states the β-numbers of Jones 1990, Badger–Schul 2017 and Bortz et al. 2023; Layer 7 the perimeter of Ambrosio–Ghezzi–Magnani 2015 in the Riemannian case, used by GeometricCurrents G6.2. This rests on the README and those sources.

## Not verifiable

- Federer1969 4.5.11 (§5.4, untouched): paywalled, cited by locator only.
- Maggi2012 §13.2 and Chapter 16 (Layer 5, untouched): only the author's extract is legally readable.
- Jones1990 was read from an OCR of the scan; the formula on p. 2 is garbled there, and the definition was taken from the surrounding sentences (strip of least width containing `K ∩ 3Q`, bound `0 ≤ β ≤ 3`).

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- Licence: the README's References list prior formalisations (MovingSofa, a Hugging Face problem archive, hojonathanho/isoperimetric and its LeanPool copy, kim-em/isoperimetric). The declarations of `Suggested.lean`, unchanged here, were not compared with them.
- Licence: Hajłasz 2003 is linked and was read from the author's own page at sites.pitt.edu; the published volume is Contemp. Math. 338.
- Scope: the description says the new sections were selected from an external census of definitions used in recent papers (a cbirkbeck.github.io page). The README now cites refereed sources for each new section.
