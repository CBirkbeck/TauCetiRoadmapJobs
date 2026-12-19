# Review of GeometricCurrents (pull request #7207 at 11f636f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `f50dae0`. These lines are the new Euclidean paragraph of G6.2, unchanged since the previous review, and they are accepted with no finding: the mass identity is the pinned Tau Ceti theorem the paragraph names, and both directions of the equivalence between local perimeter minimality of E and local mass minimality of ∂⟦E⟧ hold against G5's definition, including on a punctured domain and with infinite perimeter. There is one small correction (the statement has no locator and its "layer decomposition" step should name the decomposition that needs no minimality) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The new correspondence cites no source, and the "layer decomposition" of its converse reads as the construction for minimizing currents stated just above it

In the converse route of G6.2 (line 1483), "by the layer decomposition its mass on V is at least the perimeter in V of `F = {χ_E + q ≥ 1}`" follows a paragraph whose layers are built only for a current that is already locally minimizing. The competitor `∂(⟦E⟧ + Q)` is not, so an implementer reads the step as circular. What it uses needs no minimality: the boundary of an integer-multiplicity top-dimensional current with locally finite boundary mass is the sum of the boundaries of its superlevel sets, and the masses add (Simon, *Lectures on Geometric Measure Theory*, Theorem 27.6, p. 151). On the BV side Tau Ceti has it as `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter` (`TauCeti/Analysis/BoundedVariation/IntegerLayers.lean`), whose term n = 0 is P(F; Ω). The first half of the paragraph (multiplicity one on the reduced boundary, mass equal to perimeter) likewise has no locator; Simon's Theorem 14.3, p. 72, and Remark 27.7, pp. 151–152, state it.

A possible wording: "by the decomposition into superlevel sets, valid for every integer-valued BV function (Simon, Theorem 27.6, p. 151; Tau Ceti's `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter`), its mass on V is at least …", and "(Simon, Theorem 14.3, p. 72, and Remark 27.7, pp. 151–152)" after "the perimeter of E there".

## N01 — The Tau Ceti theorem the paragraph names takes a Borel set, while the paragraph's E is Lebesgue measurable

`Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` (`TauCeti/Analysis/Distribution/Rectifiable/Perimeter.lean`) assumes `MeasurableSet A`. Nothing changes mathematically, since ⟦E⟧ and P(E; ·) depend on E only up to null sets (`TauCeti.perimeter_congr_ae`); a clause "formed from a Borel set equal to E almost everywhere" at line 1474 would let the formal statement follow the prose.

## N02 — The *Needs:* line of G6.2 names the new paragraph's GeometricMeasureTheory inputs only in prose

"GMT finite-perimeter structure and coarea" (line 1447) stands for GeometricMeasureTheory §5.3, §6.1 and Layer 4; writing "GeometricMeasureTheory §§5.3 and 6.1 and GeometricMeasureTheory Layer 4" would let a reader and the scheduling tools find them.

## Previous findings

The previous review (of this pull request at `d33daa9`) had no finding. The folder is identical at this head, so its remarks stand as written: C01 ("by the layer decomposition its mass on V is at least the perimeter in V of `F = {χ_E + q ≥ 1}`", still without a locator): not repaired, raised again above as C01; N01 and N02: not changed, raised again. Its notes on untouched text (the norm axioms of G4d, two undeclared names, a pull-request number in the native-floor section) concern text this change does not affect and were not re-read.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| G6.2 mass identity `M_V(∂⟦E⟧) = P(E; V)` | E = ∅; unit disc in ℝ², V = ℝ²; half-line in ℝ | 0 = 0; 2π = 2π; 1 = 1 | true; the pinned theorem states it for every Borel A and every Ω′ ≤ Ω, no finiteness assumed | N01 |
| G6.2 orientation clause | n = 1, E = [0, ∞) | ∂⟦E⟧(φ) = ∫₀^∞ φ′ = −φ(0); outer normal −e₁, outward-first orientation gives −δ₀ | agrees with `∂T(ω) = T(dω)` | none |
| G6.2 forward implication | unit disc E, F = B_{1/2} | set: P(F) = π < 2π; current: Q = −⟦E ∖ B_{1/2}⟧ gives mass π < 2π | both sides: not minimizing | none |
| G6.2 forward, P(E; V) = ∞ on a non-relatively-compact V | F ∆ E ⊆ K ⊂ V′ ⋐ V | P(E; V′) ≤ P(F; V′) from G5; the two perimeter measures agree on V ∖ V′ ⊆ V ∖ K | inequality passes to V, also when both are ∞ | none |
| G6.2 converse, layer step | E = ∅ in ℝ², q = −χ_{B₁} + 2χ_{B_{1/2}} | \|Dq\| = 2·π + 1·2π = 4π; layers {q > 0} = B_{1/2}: π, {q > −1}: 3π; sum 4π ≥ P(F) = π; F ∆ E ⊆ B̄₁ | true by additivity over superlevel sets (Simon 27.6), not by minimality | C01 |
| G6.2 equivalence on a punctured domain | U = ℝ ∖ {0}, E = (−1, 1) ∖ {0} | set: every F with F ∆ E compact in U keeps a boundary point in each V-component that E's does, P(E; V) ≤ P(F; V); current: Q compactly supported in U keeps the augmentation on each component, mass ≥ 2 | both minimizing; G5's competitors `T + ∂Q` (not arbitrary compact cycles) make the two sides agree | none |
| G6.2 ownership sentence | MinimalConesAndBernsteinProblem §§1.4, 1.5, 2.2, 2.3 at this head | Needs lines cite G6.1, G6.2 (§1.4), G4i, G4j, G6.2 (§1.5), G6.3, G6.4 (§2.2), G6.5, G6.6 (§2.3) | as the sentence says; consumer, no supply edge from here | none |
| G6.3 acceptance theorem (seeded) | Simon 23.1 and 22.4 | Theorem 23.1 on printed p. 120 under hypotheses 22.4 (Simon1983 lines 3869, 4030–4039): C^{1,1−n/p} graph, p > n | supports the README's sentence | none |
| G6.2 Check (seeded) | read against the new paragraph | "as above" refers to the varying-metric paragraph; its last sentence on perimeter layers is consistent with the set correspondence | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G6.2 | GeometricMeasureTheory "finite-perimeter structure and coarea" (§5.3, §6.1, Layer 4) | yes, on main | yes: reduced-boundary structure, Gauss–Green with the outer normal, coarea | named in prose; N02 |
| G6.2 | GeometricMeasureTheory §7.1–§7.3 | yes, on main | yes, for the Riemannian paragraphs | unchanged text |
| G6.2 | Tau Ceti `Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` | yes, `Rectifiable/Perimeter.lean` | yes: local boundary mass on Ω′ ≤ Ω equals P(A; Ω′) | Borel A; N01 |
| G6.2 | MinimalConesAndBernsteinProblem, as owner of the perimeter-language theory | yes, in this pull request | yes | consumer, not a supplier |

- Source locators checked against the text: Simon1983 Theorem 14.3 (line 2720), Theorem 27.6 (printed p. 151, lines 4906–4924), Remark 27.7 (pp. 151–152, lines 4925–4940), 22.4 and Theorem 23.1 (lines 3869, 4030).
- Library declarations opened at the pin: `Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter`, `Orientation.hasLocallyFiniteMass_massRestrict_integrationCurrent_comp_extDerivCLM_iff`, the mass-measure companion (all `TauCeti/Analysis/Distribution/Rectifiable/Perimeter.lean`), `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter`, `TauCeti.perimeter_congr_ae`.
- Folder and branch: no change to the folder or to the pins since `d33daa9`; nothing changed outside the folders the pull request owns; the pin-bump pull request that also touches this folder merges cleanly with this one.
- Automatic checks: all passed. Dependency check: `depcheck: 49 roadmaps, 172 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration: `Suggested.lean` (not changed by the pull request) gives only the four `sorry` warnings, lines 61, 78, 103, 131. No declaration was added, so no one-tactic probe or signature comparison was due.
- Title and description: the sentence on G6.2 matches the head; "three roadmaps and two small changes to existing ones" holds; no heading, layer, item or declaration is removed.
- Seeded sample: the G6.2 Check and the G6.3 acceptance theorem; the G3a, G4e and G4k targets and the other Checks lie in untouched text the change does not affect.
- Record: 0 headings and 0 layers removed or retitled against the merge base; the change is 18 inserted lines.

Overlap check: read Varifolds, CalibratedGeometry and RiemannianGeometry (main), GeometricMeasureTheory (main), MinimalSurfaces and MinimalConesAndBernsteinProblem (this head); the set–current correspondence is stated only here; perimeter and the reduced boundary are GeometricMeasureTheory's, the varifold of a current Varifolds §9.3, the perimeter-language theory of minimizers MinimalConesAndBernsteinProblem's.

Source independence: changed passages only; 3 passages (the structure and mass sentence, the equivalence with its routes, the ownership sentence) compared with 1 source (Simon1983 at 14.3, 27.6, 27.7), none shared beyond standard terms; no layer added, removed or reordered, so the arrangement was not compared.

Research link: G6.6 is interior regularity of minimizing hypersurfaces through ambient dimension 7, sharp by the Simons cones (Bombieri–De Giorgi–Giusti 1969, G7). Through the new G6.2 correspondence MinimalConesAndBernsteinProblem applies G6 to perimeter minimizers and the Bernstein problem. Rests on the README and BombieriDeGiorgiGiusti1969.

Scope: mainstream mathematics — the added statement is the standard set–current correspondence, stated in Simon's Lectures on Geometric Measure Theory (Proc. Centre Math. Anal. ANU 3, 1983; Theorem 14.3, Theorem 27.6, Remark 27.7), venue read on its title page; G7 rests on Bombieri–De Giorgi–Giusti, Invent. Math. 7 (1969), read on GDZ.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
