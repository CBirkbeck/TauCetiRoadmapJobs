# Review of GeometricCurrents (pull request #7207 at d33daa9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `f50dae0`. These lines are the new Euclidean paragraph of G6.2, and it is accepted with no finding. Both directions of the stated equivalence hold, including on the degenerate and infinite-perimeter instances. A set E has locally finite perimeter, and ∂⟦E⟧ is locally mass minimizing exactly when E is locally perimeter minimizing. The Tau Ceti theorem it names exists at the pin and says what the sentence says. The statement can be written against the pinned carriers. The consumer it names cites G6.1–G6.6 as the sentence says. There is one small correction (the new statement has no locator, and its "layer decomposition" step should name the decomposition that needs no minimality) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The new correspondence cites no source, and its converse's "layer decomposition" reads as the construction for minimizing currents just above it

The converse route (G6.2, line 1483) says "by the layer decomposition its mass on V is at least the perimeter in V of `F = {χ_E + q ≥ 1}`". The layers constructed two paragraphs earlier exist only for a current that is already locally minimizing. The competitor `∂(⟦E⟧ + Q)` is not locally minimizing, so as written the step looks circular to an implementer. What the step actually uses is a decomposition that needs no minimality. The boundary of any integer-multiplicity top-dimensional current with locally finite boundary mass is the sum of the boundaries of its superlevel sets `{θ ≥ j}`, and their mass measures add. This is Simon, *Lectures on Geometric Measure Theory*, Theorem 27.6, p. 151, and its j = 1 term is P(F; V). Tau Ceti already proves the BV side: `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter` (`TauCeti/Analysis/BoundedVariation/IntegerLayers.lean`) gives `|Du|(Ω) = Σₙ P({u > n}; Ω)` for an integer-valued u, and its n = 0 term is P(F; Ω). The first half of the paragraph also has no locator: the reduced boundary carries ∂⟦E⟧ with multiplicity one, and its mass is the perimeter. Simon, Theorem 14.3, p. 72, and Remark 27.7, pp. 151–152, state both.

A possible wording: "by the layer decomposition of Simon's Theorem 27.6 (p. 151), which holds for every integer-valued BV function (on the BV side Tau Ceti's `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter`), its mass on V is at least …". Then add "(Simon, Theorem 14.3, p. 72, and Remark 27.7, pp. 151–152)" after "the perimeter of E there", and add the two locators to the References entry for the *Lectures*.

## N01 — The Tau Ceti theorem the paragraph names takes a Borel set, while the paragraph's E is Lebesgue measurable

`Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` (`TauCeti/Analysis/Distribution/Rectifiable/Perimeter.lean`) takes `MeasurableSet A` for the Borel σ-algebra. So does `Distribution.massRestrict`, which forms ⟦E⟧. No statement changes, because ⟦E⟧ and P(E; ·) depend only on E modulo null sets (`TauCeti.perimeter_congr_ae`). A clause such as "⟦E⟧ is formed from a Borel set equal to E almost everywhere" (line 1474) would let the formal statement follow the prose.

## N02 — The *Needs:* line of G6.2 names the new paragraph's GeometricMeasureTheory inputs only in prose

The phrase "GMT finite-perimeter structure and coarea" (line 1447) stands for three things the new paragraph uses: GeometricMeasureTheory §5.3 (De Giorgi's structure theorem), §6.1 (Gauss–Green with the outer normal) and Layer 4 (the scalar coarea formula). Writing "GeometricMeasureTheory §§5.3 and 6.1 and GeometricMeasureTheory Layer 4" would let a reader find them.

## Previous findings

The previous review of this folder was of another pull request, at `ee374c0`, and had no finding. Its other remarks:

- C01 (the Euclidean case of G4b): repaired on main. `Suggested.lean` states it as `exists_isIntegralCurrent_tendsto_subseq`.
- N01 (the norm axioms of G4d omit |0| = 0, line 900), N02 (`integralCurrentHomologySingularIso` at line 473 and `locallyMinimizingIntegralHypersurface_regular` at line 1714 are not declared in `Suggested.lean`) and N03 (a Mathlib pull-request number at line 153): these still stand. They are in untouched text that this change does not affect, and are left for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (README or Lean side / other side) | Result | Change |
|---|---|---|---|---|
| G6.2 mass identity `M_V(∂⟦E⟧) = P(E; V)` | E = ∅; half-space {x₁ < 0}, V = B_r(0); unit disc in ℝ², V = ℝ² | ∅: 0 = 0, proved in a Lean probe by `simp` from the named theorem; half-space: ω_{n−1} r^{n−1} on both sides; disc: 2π on both sides | true; the pinned theorem states it for every Borel A, with no finiteness hypothesis | N01 |
| G6.2 multiplicity and orientation clause | n = 1, U = ℝ, E = [0, ∞) | ∂⟦E⟧(φ) = ∫₀^∞ φ′ = −φ(0), so −δ₀; outward-first orientation of {0} with outer normal −e₁ gives sign −1 | agrees with the README's convention `∂T(ω) = T(dω)` | none |
| G6.2 forward implication | unit disc E in ℝ², U = ℝ² | current: Q = −⟦E ∖ B_{1/2}⟧ gives mass π < 2π; set: F = B_{1/2}, F ∆ E in the closed annulus, P(F) = π < 2π | both sides: not minimizing | none |
| same, infinite perimeter | quadrant in ℝ²; V = ℝ² versus bounded V | V = ℝ²: ∞ ≤ ∞ for every F; bounded V: cutting the corner gives √2 t < 2t on both sides | the README quantifies over every open V, as needed | none |
| G6.2 converse, layer step | E = ∅ in ℝ², q = −χ_{B₁} + 2χ_{B_{1/2}} | \|Du\|(ℝ²) = 2·π + 1·2π = 4π; layers {u ≥ 1} = B_{1/2} (π) and {u ≥ 0} (3π) sum to 4π ≥ P(F) = π; F ∆ E ⊆ B̄₁ | true; uses Simon 27.6 additivity, not minimality | C01 |
| G6.2 equivalence in dimension one | U = ℝ; E = [0, ∞) and E = [0, 1] | [0, ∞): T + ∂Q keeps augmentation −1, mass ≥ 1, and every F keeps a boundary point. [0, 1]: Q = −⟦E⟧ and F = ∅ both give 0 < 2 | both sides agree in each case | none |
| G6.2 equivalence, written in Lean | test statement over `Opens V`, `Fact (finrank ℝ V = k + 1)`, Borel A | elaborates with `IsCompactlySupportedIntegralCurrent Q`, `dsupport Q ⊆ W`, `localMass`, `TauCeti.perimeter`; needs no hypothesis absent from the README | statable at the pin | N01 |
| G6.2 ownership sentence | MinimalConesAndBernsteinProblem §§1.4, 2.2, 2.3 and its G6.2 contract | uses G6.1 (§1.4), G6.3–G6.4 (§2.2), G6.5–G6.6 (§2.3); its contract restates this paragraph with the same hypotheses | consistent, one owner each; G7's Simons region stays here | none |
| G6.3 acceptance theorem (seeded) | Simon 23.1 with 22.4 | Theorem 23.1, p. 120, under 22.4, p. 114 (Simon1983 lines 3869–3876, 4030–4039) | supports the sentence | none |
| G6.2 Check (seeded) | read against the new paragraph | its "as above" still refers to the varying-metric paragraph; no clause conflicts with the set equivalence | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G6.2 | GeometricMeasureTheory "finite-perimeter structure and coarea" (§5.3, §6.1, Layer 4) | yes, on main | yes: \|Dχ_E\| = Hⁿ⁻¹⌊∂*E, Gauss–Green with the outer normal, scalar coarea | named in prose; N02 |
| G6.2 | GeometricMeasureTheory §7.1–§7.3 | yes, on main | yes: Riemannian perimeter and its charts, used by the earlier paragraphs | unchanged |
| G6.2 | Tau Ceti `Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` | yes, `Rectifiable/Perimeter.lean` | yes: local boundary mass on Ω′ ≤ Ω equals P(A; Ω′) for measurable A | Borel A; N01 |
| G6.2 | MinimalConesAndBernsteinProblem, named as owner, not as a supplier | yes, in this pull request | yes: it cites G6.1, G6.2 and G6.3–G6.6 as the sentence says | consumer; no supply edge |

- Source locators checked against the text: Simon1983 Theorem 14.3 (p. 72, lines 2720–2724), Theorem 27.6 (p. 151, lines 4906–4924) with its proof's superlevel sets (line 4963), Remark 27.7 (pp. 151–152, lines 4925–4940), §37 and 37.1 (pp. 215–216, lines 6881–6898), 22.4 and 23.1 (pp. 114, 120).
- Library declarations opened at the pin: the four `Orientation.*_massRestrict_integrationCurrent_comp_extDerivCLM_*` theorems of `Rectifiable/Perimeter.lean`; `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter` and `TauCeti.variationMeasure_intCast_eq_sum` (`BoundedVariation/IntegerLayers.lean`); `TauCeti.perimeter_congr_ae`; `Distribution.massRestrict` (`Mass/Extension.lean`); `Distribution.IsCompactlySupportedIntegralCurrent` (`Rectifiable/Integral.lean`).
- Folder and branch: main has not changed this folder since `f50dae0`. The pull request changes nothing outside the folders it owns, and the two other open pull requests that touch this roadmap merge cleanly with it.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `Suggested.lean`, unchanged by the pull request, prints only the four `sorry` warnings (lines 61, 78, 103, 131). A test statement of the G6.2 equivalence elaborates with `sorry` alone.
- Title and description: the sentence on GeometricCurrents G6.2 matches the head; "three roadmaps and two small changes to existing ones" holds; no heading, layer, item or declaration is removed.
- Seeded sample: the G6.2 Check and the G6.3 acceptance theorem fall in or near the change and were checked. The G3a, G4e and G4k targets lie in untouched text that the change does not affect, and were not re-read.
- Scope tests on the addition: the field is geometric measure theory. The statement is published in Simon 1983 (Proc. Centre Math. Anal. ANU 3). No cited author or repository is the pull request's author. It is the interface that G7 and MinimalConesAndBernsteinProblem use, and its lowest rung is the pinned Tau Ceti perimeter theorem.

Overlap check: read Varifolds, GeometricMeasureTheory and CalibratedGeometry (on main), RiemannianGeometry/MinimalSurfaces and MinimalConesAndBernsteinProblem (at this head), and searched main and the open heads for the set–current correspondence. No other roadmap states it. Perimeter, the reduced boundary and De Giorgi's theorem are GeometricMeasureTheory's. The varifold of a current is Varifolds §9.3. The perimeter-language theory of minimizers is MinimalConesAndBernsteinProblem's, which cites G6.1–G6.6 and G7 for the regularity theory. The minimality of the Simons region stays G7's.

Source independence: changed passages only; 3 passages (the mass and structure sentence, the equivalence with its two routes, the ownership sentence) compared with 1 source (Simon1983 at 14.3, 27.6, 27.7 and §37), none shared beyond standard terms; largest share of source mentions Ambrosio–Kirchheim, 10 of 50 by name. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: G6.6 is interior regularity of minimizing hypersurfaces through ambient dimension 7, with the minimality of the Simons cones (Bombieri–De Giorgi–Giusti 1969) as its sharpness in G7. Through the new G6.2 correspondence, MinimalConesAndBernsteinProblem applies G6 to perimeter minimizers and the Bernstein problem, and PositiveMass §3 uses G6–G7. Rests on the README and BombieriDeGiorgiGiusti1969.

Scope: mainstream mathematics — the added statement is the standard set–current correspondence, stated in Simon's Lectures on Geometric Measure Theory (Proc. Centre Math. Anal. ANU 3, 1983; Theorem 14.3, Theorem 27.6, Remark 27.7), venue read on its title page; G7 rests on Bombieri–De Giorgi–Giusti, Invent. Math. 7 (1969), read on GDZ.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
