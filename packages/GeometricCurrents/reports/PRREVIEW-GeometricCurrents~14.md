# Review of GeometricCurrents (pull request #7207 at 7a082a3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `11f636f`, together with the pull request's title and description. Accepted with no finding: the change repairs the previous small correction (the Euclidean paragraph of G6.2 now carries Simon's Theorems 14.3 and 27.6 and Remark 27.7 and names the superlevel-set decomposition, which needs no minimality), the locators agree with the text, and the description matches the head. Two format notes carried from the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — The Tau Ceti theorem the paragraph names takes a Borel set, while the paragraph's E is Lebesgue measurable

`Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` (`TauCeti/Analysis/Distribution/Rectifiable/Perimeter.lean`) assumes `MeasurableSet A`. Nothing changes mathematically, since ⟦E⟧ and P(E; ·) depend on E only up to null sets (`TauCeti.perimeter_congr_ae`); a clause "formed from a Borel set equal to E almost everywhere" in the Euclidean paragraph of G6.2 (line 1474) would let the formal statement follow the prose.

## N02 — The *Needs:* line of G6.2 names the paragraph's GeometricMeasureTheory inputs only in prose

"GMT finite-perimeter structure and coarea" (line 1447) stands for GeometricMeasureTheory §5.3, §6.1 and Layer 4; writing "GeometricMeasureTheory §§5.3 and 6.1 and GeometricMeasureTheory Layer 4" would let a reader and the scheduling tools find them.

## Previous findings

The previous review (of `11f636f`) had no finding. Its other remarks:

- C01 — repaired: "by the decomposition into the superlevel sets of `χ_E + q`, valid for every integer-valued function of locally bounded variation (Simon, Theorem 27.6, p. 151; Tau Ceti's `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter`)"; the mass sentence cites Theorem 14.3, p. 72, and Remark 27.7, pp. 151–152. The References entry lists the three locators under G6.2. No new problem introduced.
- N01 — not changed: raised again above as N01.
- N02 — not changed: raised again above as N02.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| G6.2 converse, superlevel-set step (changed) | E = ∅ in ℝ², q = 2χ_{B₁} | \|Dq\|(ℝ²) = 2·2π = 4π; layers n = 0, 1: 2π + 2π = 4π; F = {q ≥ 1} = B₁, P(F) = 2π ≤ 4π | true; the n = 0 term of the pinned sum is P(F; V) | none |
| same, with cancellation | E = B₁, q = −χ_{B₁∖B_{1/2}} + χ_{B₂∖B₁} | χ_E + q = χ_F, F = B_{1/2} ∪ (B₂∖B₁): mass π + 2π + 4π = 7π = P(F); F ∆ E = B₂∖B_{1/2} ⊆ supp q | equality, only the n = 0 layer | none |
| same, negative heights | E = ∅, q = −χ_{B₁} + 2χ_{B_{1/2}} | \|Dq\| = 2π + 2·π = 4π; layers {q > 0} = B_{1/2}: π, {q > −1}: 3π; sum 4π ≥ P(F) = π | true; needs the sum over all n ∈ ℤ, which both Simon 27.6 and the pinned theorem give | none |
| G6.2 mass identity with its new locator | unit disc in ℝ², V = ℝ²; half-line in ℝ | 2π = 2π; 1 = 1; Simon 27.7 (**) gives the local mass of ∂⟦A⟧ as the variation of χ_A, 14.3 its carrier with multiplicity 1 | locators support the sentence as written | N01 |
| `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter` against the README's use | hypothesis read at the pin | assumes only local integrability of the integer height on Ω; holds with infinite variation; superlevel sets `{n < m}` so n = 0 is {χ_E + q ≥ 1} | covers "every integer-valued function of locally bounded variation" | none |

The rows for untouched statements stand as in the previous review, of `11f636f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G6.2 | GeometricMeasureTheory "finite-perimeter structure and coarea" (§5.3, §6.1, Layer 4) | yes, on main | yes: structure theorem, Gauss–Green on the reduced boundary, coarea | named in prose; N02 |
| G6.2 | GeometricMeasureTheory §7.1–§7.3 | yes, on main | yes, for the Riemannian paragraphs | unchanged text |
| G6.2 | Tau Ceti `Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` | yes, `TauCeti/Analysis/Distribution/Rectifiable/Perimeter.lean` | yes: local boundary mass on Ω′ ≤ Ω equals P(A; Ω′) | Borel A; N01 |
| G6.2 | Tau Ceti `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter` | yes, `TauCeti/Analysis/BoundedVariation/IntegerLayers.lean` | yes: total variation of an integer height is the sum over n ∈ ℤ of the perimeters of `{n < m}` | new citation |
| G6.2 | MinimalConesAndBernsteinProblem, as owner of the perimeter-language theory | yes, in this pull request | yes: its §§1.4, 1.5, 2.2 cite G6.1–G6.4 and G6.2 | consumer, not a supplier |

- Source locators checked against the text: 3, all in Simon1983: Theorem 14.3 (Simon1983 line 2720; the printed page 72 begins at line 2699 and the statement runs onto 73), Theorem 27.6 (printed p. 151, lines 4906–4924), Remark 27.7 (printed pp. 151–152, lines 4925–4940).
- Library declarations opened at the pin: 2 (the two named in the table above, with their hypotheses).
- Cross-roadmap citations resolved: GeometricMeasureTheory §§5.3, 6.1, 7.1–7.3 and Layer 4 on main; MinimalConesAndBernsteinProblem's citations of G6.2 at this head.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration: `Suggested.lean` (not changed by the pull request) gives only the four `sorry` warnings, lines 61, 78, 103, 131. No declaration was added or changed, so no one-tactic probe or signature comparison was due.
- Title and description, read in full against this head: "three roadmaps and two small changes to existing ones" holds (three new folders; 25 lines in GeometricCurrents, 13 in MinimalSurfaces); the G6.2 sentence matches the paragraph (mass equals the perimeter measure, minimality equivalence); the suppliers named for AllenCahnPhaseTransitions match its supplier contracts; BanachAlgebras §8.2 is cited in MinimalConesAndBernsteinProblem §3.4; the MinimalSurfaces consumers list names the three roadmaps the description names; each new folder has a `Suggested.lean`. No heading, layer, item or declaration of this roadmap is removed. Nothing changed outside the folders the pull request owns.
- Seeded sample: none of the sampled targets falls in the changed lines; the G6.2 Check, next to them, is unchanged and stays consistent with the reworded converse.
- Record: 0 headings and 0 layers removed or retitled against the merge base. The other open pull request that touches this folder (the pin bump) merges cleanly with this one.

Overlap check: read Varifolds, CalibratedGeometry and RiemannianGeometry (main), GeometricMeasureTheory (main), MinimalSurfaces and MinimalConesAndBernsteinProblem (this head); nothing shared: the set–current correspondence is stated only here, perimeter and the reduced boundary are GeometricMeasureTheory's, the varifold of a current Varifolds §9.3, the perimeter-language theory of minimizers MinimalConesAndBernsteinProblem's.

Source independence: changed passages only; 2 passages (the mass sentence with its locator, the converse route with the superlevel-set decomposition) compared with 1 source (Simon1983 at 14.3, 27.6, 27.7), none shared beyond standard terms; no layer added, removed or reordered, so the arrangement was not compared.

Research link: G6.6 is interior regularity of minimizing hypersurfaces through ambient dimension 7, sharp by the Simons cones (Bombieri–De Giorgi–Giusti 1969, G7). Through the new G6.2 correspondence MinimalConesAndBernsteinProblem applies G6 to perimeter minimizers and the Bernstein problem. Rests on the README and BombieriDeGiorgiGiusti1969.

Scope: mainstream mathematics — the added statement is the standard set–current correspondence, stated in Simon's Lectures on Geometric Measure Theory (Proc. Centre Math. Anal. ANU 3, 1983; Theorem 14.3, Theorem 27.6, Remark 27.7), venue read on its title page; G7 rests on Bombieri–De Giorgi–Giusti, Invent. Math. 7 (1969), read on GDZ.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
