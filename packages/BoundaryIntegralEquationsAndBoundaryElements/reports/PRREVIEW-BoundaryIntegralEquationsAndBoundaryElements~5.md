# Review of BoundaryIntegralEquationsAndBoundaryElements (pull request #5482 at 5ebda6b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 274 changed lines since `37f9c0b`. The two new sections 2.5 and 2.6, their nine Lean theorems and the definition `IsC1HolderOn` were recomputed statement by statement (signs, constants, every Check on the sphere and the circle, both negative controls) and the mathematics is right; no layer or item of the README on `main` is removed or renumbered, and the file elaborates. One finding remains: two stated conclusions of 2.6 rest on a whole chapter of Colton–Kress with no theorem number and no route, and for the plane the chapter is not the right place. There are two small corrections and two format notes, none blocking, and one point for the human reviewers (no cited book could be read).

## R01 (P2) — The α-Hölder bound on T φ and the Hölder continuity of the gradient of S 1 are supported only by "Colton–Kress, Chapter 2", which gives no theorem and does not cover the plane

Two steps of 2.6 have neither a locator a reader can open nor a derivation. The first is a stated conclusion, also in `tendstoUniformly_normalDerivative_doubleLayerPotential_of_isC1HolderOn` (`∃ C, HolderWith C α T`): "The Hölder bound on T φ is Colton–Kress, Chapter 2" (`README.md` line 420). The second is the input of the C^{1,α} statement for the single layer: "the gradient of S 1 along the boundary, which is α-Hölder (Colton–Kress, Chapter 2)" (lines 397–398). The proof route of the hypersingular item proves the uniform convergence in full and stops there; nothing in it bounds `|T φ(x) − T φ(x′)|`. An implementer is therefore sent to a whole chapter for the two hardest estimates of the section.

The chapter is also not enough as cited. 2.6 is stated in the plane and in space (`hdim : finrank ℝ E = 1 ∨ finrank ℝ E = 2`), while the companion README of the same pull request says of the same chapter that it treats these potentials in ℝ³ (`TauCetiRoadmap/TimeHarmonicScattering/README.md` line 645). The description says the theorem and chapter numbers "have not been checked against the sources themselves", and the Summary was changed to exempt 2.5 and 2.6 from the roadmap's own rule of a theorem number with its printed page.

The smallest repair is one of two. Either give, for each of the two steps, the theorem number and printed page in Colton–Kress for space and in Kress, Chapter 7, for the plane, read from the books. Or add the route: for T φ, the decomposition already written (constant, linear part, remainder) evaluated at two boundary points x and x′, with the splitting at distance 2|x − x′| used for the single layer; for S 1, the reduction that makes its tangential gradient a weakly singular integral. Both statements are true as written (they agree with the sphere and circle values below), so no statement changes.

## C01 — The other citations of 2.5 and 2.6 are chapters, where 2.4 of the same README already has the theorem numbers

Green's representation, the three uniform jump relations and the Hölder continuity of the single layer each carry a complete proof route, so nothing is unsupported; but "Kress, Chapter 6" (lines 348, 365) points at the chapter whose Theorems 6.18, 6.19 and 6.20 the README cites with pages 89–91 for the same three relations in 2.4, twenty lines earlier. Citing those theorems in 2.5 (and the theorem of Chapter 6 that states Green's representation for functions continuously differentiable up to the boundary) would let the sentence added to the Summary, "except 2.5 and 2.6, which cite chapters", be dropped, and the roadmap would keep one rule for its locators.

## C02 — "The hypersingular operator" now names two operators of opposite sign

2.6 defines T φ as the limit of the normal derivative of D φ, with T Y_n = −n(n + 1) Y_n/(2n + 1), a negative operator. The untouched 4.2 (line 570) says "the hypersingular operator, minus the conormal derivative of the double layer", the positive operator whose form 5.1 bounds below. Both are conventions of the literature, and Calderón's identity T S = K′K′ − 1/4 is right for the T of 2.6 (it reads W V = 1/4 − K′K′ for the operator of 4.2). A reader who carries T into Layer 5 gets the ellipticity with the wrong sign. One clause in 2.6 would settle it: T is minus the hypersingular operator of 4.2 and 5.1.

## N01 — TeX superscripts outside code spans

`C^{1,α}` stands in running text five times in 2.6 (lines 388, 393, 402, 404, 422); write it in a code span or as C¹ with an α-Hölder derivative, as the rest of the README does.

## N02 — One *Needs:* line for three items of 2.5 with different needs

The surface estimate needs only 2.1, and the proof route of 2.3 already uses it; the line "2.1, 2.2, 2.3, 2.4; GeometricMeasureTheory §6.2" makes it look as if it waited for 2.3 and 2.4. Would a clause such as "the surface estimate needs 2.1 alone" suit?

## Previous findings

- The previous review (of another pull request, at `70a6e9e`) had no finding, no small correction and no format note open; the line it checked (the second Check of 5.3) is unchanged at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.5 surface estimate | unit sphere, x on it, α = 1, d = 2; r ≤ 2; r = 2 | cap of chord radius t has area πt²; ∫ t⁻¹ d(πt²) = 2πr; at r = 2: 4π = 4π·(S 1) | holds with C = 2π; agrees with S 1 = 1 of 2.2 | none |
| 2.5 surface estimate, x off the boundary | nearest point x′, any y on the boundary | \|x′ − y\| ≤ 2\|x − y\|; exponent α − d ≤ 0 gives factor 2^(d−α); ball radius 2r | bound 2^d·C·r^α | none |
| 2.5 surface estimate, Lean | α = d (exponent 0), y = x | `0 ^ 0 = 1`, `0 ^ negative = 0` in `Real.rpow`, a null set either way | no junk value matters | none |
| 2.5 Green's representation | unit ball, u = x₁ = r Y₁, g = Y₁ | inside r Y₁/3 + 2r Y₁/3 = x₁; outside r⁻²Y₁/3 − r⁻²Y₁/3 = 0 | both clauses hold; sign of D as in `doubleLayerKernel` | none |
| 2.5 negative control | u = \|x\|², unit ball in space | Δu = 6; g = 2; S 2 − D 1 = 2 + 1 = 3 at 0, u(0) = 0 | representation fails without harmonicity | none |
| 2.5 sphere formulas | Y_n, n ≥ 0 | kernel on the sphere is −Φ/2, so K Y_n = −Y_n/(2(2n+1)); K ∓ 1/2 = −(n+1)/(2n+1), n/(2n+1) | D Y_n inside and outside as printed; jumps −Y_n (∂_ν S) and Y_n (D), outside minus inside | none |
| 2.5 uniform jumps, signs against 2.4 | unit sphere, φ = 1 | inside ∂_ν S 1 = 0 = K′1 + 1/2 with K′1 = −1/2; outside −1 = K′1 − 1/2 | same signs as the pointwise 2.4 | none |
| 2.5 continuous extension, Lean | closure of the complement of the closure | equals Ωᶜ for a C² domain; `EqOn` on the open exterior only | the intended closed sides | none |
| 2.6 `IsC1HolderOn` | f intrinsic C¹ with Hölder surface gradient on a C² boundary; φ of the negative control | F = f∘(nearest point)·cut-off is C¹, ∇F = surface gradient on the boundary; the control has no Hölder derivative | definition is the usual class; wrong variant "C¹ only" excluded by the control | none |
| 2.6 single layer Hölder (route) | d = 2 and d = 1, δ = \|x − x′\| | near part ≤ Cδ (space), Cδ log(1/δ) (plane); far part δ·∫ over \|x−y\| > 2δ of \|x−y\|^(−d) ≤ Cδ log(1/δ) | α-Hölder for every α < 1 | none |
| 2.6 hypersingular, linear part | ℓ harmonic, density ∂_ν ℓ | inside: K′g + g/2 − g; outside: K′g − g/2 | one limit K′g − g/2 from both sides | none |
| 2.6 hypersingular, remainder | z = x ∓ hν(x), h ≤ 1/(4L) | \|z − y\|² ≥ \|x − y\|² + h² − 2hL\|x − y\|² ≥ \|x − y\|²/2; integrand O(\|x − y\|^(α−d)) | dominated, uniform by the surface estimate | none |
| 2.6 Hölder bound on T φ | — | no route, chapter citation only | true, unsupported as written | R01 |
| 2.6 Calderón, derivation | u = S χ | K′χ + χ/2 = (K′ + 1/2)(K′χ + χ/2) − T S χ ⇒ T S χ = K′K′χ − χ/4 | identity as stated | none |
| 2.6 Calderón, sphere | Y_n | T S Y_n = −n(n+1)/(2n+1)²; K′K′ − 1/4 = (1 − (2n+1)²)/(4(2n+1)²) = −n(n+1)/(2n+1)² | equal | none |
| 2.6 Calderón, circle | cos nθ, n ≥ 1 | S = 1/(2n), K′ = 0, T = −n/2; both sides −1/4 | equal | none |
| 2.6 negative control | φ = Σ cos(nθ)/(n² log n) | derivative coefficients 1/(n log n) decrease, n·b_n = 1/log n → 0: uniform; −(1/2)Σ r^(n−1)/(n log n) → −∞ | C¹ density with no normal limit at θ = 0 | none |
| T against 4.2 | sphere | T Y_n = −n(n+1)/(2n+1) ≤ 0; 4.2's operator is −T | opposite signs under one name | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | GeometricMeasureTheory §6.2 | yes, on `main` | yes: divergence theorem on bounded Lipschitz domains for compactly supported C¹ fields; C¹ domains included | applied to the parallel set minus a small ball, with a cut-off of the field |

- Source locators checked against the text: 0 (see Not verifiable); sampled targets falling in the change: 2.5 and 2.6.
- Library declarations opened: `Mathlib/Analysis/Calculus/ContDiffHolder/Pointwise.lean` (`ContDiffPointwiseHolderAt`, a pointwise class, not `IsC1HolderOn`); no layer potential, hypersingular operator or Calderón identity in the pinned Mathlib or Tau Ceti; `TendstoUniformly`, `HolderWith`, `HolderOnWith` elaborate at the pins.
- Cross-roadmap citations resolved: 1 (table above); the new downstream line agrees with the supplier list of `TauCetiRoadmap/TimeHarmonicScattering/README.md` (§§1.4, 2.1–2.6, 3.2, 4.1).
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: 36 `sorry` warnings (27 before the change, 9 new), no error, no other warning; no `set_option`. Elaborated types of the 11 new declarations compared with 2.5 and 2.6: generality equal; `IsC1HolderOn` keeps only the binders its type mentions, which is all it needs.
- Record: the README at the merge base has 5 layers; the head keeps every layer and item and adds 2.5 and 2.6 at the end of Layer 2. The one existing Lean line changed is a docstring pointer (K′ is defined in 2.2, as it now says).
- Pull request text: the description's account of this folder (two sections, `IsC1HolderOn`, nine theorems, three `#check` lines, the exemption of 2.5–2.6 from printed pages) agrees with the head; no file changed outside the two folders of the pull request.
- Padding: none of the nine new theorems is a one-tactic consequence of the library or of a definition; the three uniform statements strengthen the pointwise ones of 2.4, which stay as the record. The downstream-use check belongs to a full review and was not repeated.
- Overlap check: read SecondKindIntegralEquations, FunctionSpacesOnDomainsAndBoundaries, GalerkinMethodsAndLagrangeFiniteElements, PDE; nothing shared in the changed sections (SecondKindIntegralEquations hands layer potentials to this roadmap; Green's representation for the Helmholtz equation in ScalarDiffractionAndFourierOptics is another object).

Source independence: changed passages only; 0 passages compared with 0 sources, since Kress and Colton–Kress, the only sources the new sections cite, could not be read; largest share Kress, about half of some 65 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 2.5–2.6 are the classical Hölder-space theory of layer potentials (Colton–Kress 1983, Chapter 2; Kress 2014, Chapters 6–7) that combined-field integral equations for exterior scattering are built on, used here by TimeHarmonicScattering for Brakhage–Werner and Burton–Miller. Rests on the README's citations, not on a text read.

## Not verifiable

- Kress, *Linear Integral Equations*, Chapters 6 and 7 (2.5, 2.6): the publisher's page is paywalled; no legal copy found.
- Colton–Kress, *Integral Equation Methods in Scattering Theory*, Chapter 2 (2.6): the publisher's page refuses automated access; no legal copy found.
- The other sampled targets (1.2–1.4, 2.1–2.4, 3.1, 3.3, 4.1, 4.2, 5.1, 5.2) lie in untouched text; their Kress and Sauter–Schwab locators stay unverifiable as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress and Colton–Kress, the only sources of 2.5 and 2.6, could not be read; wording and locators were not compared with them. The description says the cited numbers were not checked against the sources.
