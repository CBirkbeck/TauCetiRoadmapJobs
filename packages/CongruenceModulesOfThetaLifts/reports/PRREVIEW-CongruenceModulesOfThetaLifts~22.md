# Review of CongruenceModulesOfThetaLifts (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The four changed lines re-point citations of AutomorphicGaloisRepresentationsPartII from its layers to its sections §AG2.3.6, §AG2.5.4 and §AG2.0.4; each section exists on main and at this head under that id and title, and states what 7.4 and 7.5 use from it, with the Frobenius and reciprocity conventions of this README. Accepted, with no finding, one small correction (two citations in the same lines still name a layer for a single section, which the description says no longer happens) and one format note on untouched text. Three points are left for the human reviewers.

## C01 — Two citations in the changed lines still name a layer for a single section, though the description says such citations now name the section

The description says that "citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this roadmap. The head converts the titled citations of AG2.3 and AG2.5 and the 7.5 citation of AG2.0, but leaves two as they were:

- "AG2.6 *Polarized admissibility at the coefficient prime*" (7.4 *Needs*, lines 451–452, and the supplier contract, line 1984). On main that title belongs to exactly one section, §AG2.6.3.
- "AG2.0 (`ℓ`-adic characters of algebraic Hecke characters: … the explicit formula on the ideles …)" (supplier contract, line 1982). The same contract item was converted to §AG2.5.4 on line 1983, and 7.5's *Needs* on line 497 cites the same object as §AG2.0.4.

A layer citation still reaches its sections, so nothing stated is wrong, but a reader comparing line 497 with line 1982 sees one object cited two ways. Either write §AG2.6.3 at lines 451 and 1984 and §AG2.0.4 at line 1982, or add an entry for this roadmap to the description saying that these stay layer citations.

## N01 — Untouched text: Layer 7, Dependencies, line 1771

"and on main" is process wording that goes out of date; "and outside this family" says the same thing.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head. The check that every supplier stands earlier in the merge order and that no two roadmaps cite each other in a cycle reports no problem. `Suggested.lean` is unchanged, declares nothing (its docstring names the headlines as not statable) and elaborates with exit 0 and no output.
- Previous review (of this pull request at an earlier head; this folder's text has not changed since): it had no finding. Its C01 is not repaired (lines 451, 1982 and 1984 are as they were, and the description's sentence is unchanged) and is C01 above. Its N01, in untouched text, still stands and is N01 above.
- Record: no heading, layer, section or Lean declaration is removed, added or renumbered. Line 1772 still cites AG2.0–AG2.6 as a range, which stays valid.
- Outside the folder: the pull request changes nothing outside the roadmap folders it names as its own, and no file of the family index.
- Not verifiable: none in the changed lines.
</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.4, line 378: §AG2.3.6 is the determinant of (1) over affinoid Hecke algebras | AG2.3.6 on main and at head | AG2.3.6: degree-`n` determinant on `G_{K,S}` in the reduced affinoid Hecke algebra, good Frobenius polynomial = Hecke polynomial. 7.4 (1): rank `r+t`, same | holds | none |
| 7.4 (1) via §AG2.5.4 (line 451), rank one, `BC(Π)_w = χ` unramified | AG2.5.4: `det(X − r(Frob^geom)) = P_v` | AG2.5.4 root at geometric Frobenius `χ(ϖ)`; 7.4 (1) states arithmetic Frobenius, root `χ(ϖ)^{−1}`. Inverses, consistent | holds | none |
| Negative control: 7.4 (1) read with geometric Frobenius | rank one | root would be `χ(ϖ)`, equal to `χ(ϖ)^{−1}` only if `χ(ϖ) = ±1`; 7.4 (1) says "arithmetic" | excluded by the text | none |
| 7.5 (1) via §AG2.0.4 (line 497): `χ_c = χ_1·χ_cyc^{−(c−1)}` | AG2.0.4: `r(‖·‖) = ε_ℓ`, geometric `Art` | `r(ν‖·‖^{−r/2−(c−1)}) = r(ν‖·‖^{−r/2})·ε^{−(c−1)}`; arithmetic `Art` would give `ε^{+(c−1)}` | holds | none |
| 7.5 (1): Hodge–Tate weights of the block are `t` consecutive integers | `HT(ε_ℓ) = {−1}` (AG2.0.4) | `HT(χ_c) = HT(χ_1) + (c−1)`, `c = 1..t`: `h, …, h+t−1`; `t = 1` gives one weight | holds | none |
| 7.5 (1): on units at `w ∣ ℓ` the character is Hecke character times an algebraic character | AG2.0.4 explicit formula at `x ∈ 𝒪_w^×`, other components 1 | `r∘Art(x) = ι^{−1}χ_w(x)·∏_{τ↦w} τ(x)^{−a_τ}` | holds | none |
| 7.4 *Needs*: "AG2.6 *Polarized admissibility …*" | headings of AG2.6 on main | title occurs once, §AG2.6.3: de Rham, `HT_τ = {a_{τ,i}+n−i}`, crystalline at spherical `π_v` | layer citation, not wrong | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 (prose) | AutomorphicGaloisRepresentationsPartII §AG2.3.6 | yes | yes: affinoid determinant, Frobenius polynomial | changed |
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes (layer) | yes | layer citation, unchanged |
| 7.4 | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes | yes: unramified outside the excluded set, good-prime polynomial at geometric Frobenius | changed |
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.6 *Polarized admissibility …* | yes, §AG2.6.3 | yes | C01 |
| 7.5 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: `r_{ℓ,ι}(χ)`, local components, de Rham with HT numbers, explicit formula | changed |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes | yes | changed, line 1983 |
| 7.4, 7.5 (other items of the two *Needs* lines) | ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities, BaseChangeAndGaloisRepresentationsForUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, MetaplecticAutomorphicForms, ThetaKernelsForUnitaryDualPairs, AutomorphicLFunctionsAndLocalFactors, ArithmeticGaloisRepresentations, Chebotarev | not re-read this round | resolved in the review of the earlier head; text unchanged by this pull request | unchanged items |
| 7.4 | FiniteReductiveGroups §§5.7, 6.3, 6.5 | yes, all three (a sub-roadmap of this family; README identical on main and at this head) | yes: §5.7 the semisimple label and the central series idempotent `z_m`; §6.3 the label of a depth-zero representation; §6.5 the local type statement `π ≅ π₁ × ((χ∘det) ⊗ π_sph)` for a label in which the orbit of `α` does not occur, as 7.4 (7) uses it | unchanged items |
| 7.4 | IntegralHeckeAndGaloisDeterminants §§4.1, 5.1 | yes, both (README identical on main and at this head) | yes: §4.1 *Uniqueness from Frobenius density* (equal characteristic polynomials on a conjugacy-dense Frobenius set give equal continuous determinants, Hausdorff coefficients); §5.1 *Determinant from a quantified Hecke comparison*, stated for every `J`, so the use with `J = 0` is covered | unchanged items |
| 7.4 | SmoothRepresentationsOfLocalGroups SR.2.2, SR.2.3, SR.3.2, SR.4.3 | yes, all four (README identical on main and at this head) | yes for SR.2.2 (*geometric-lemma*: the filtration of `r_Q ∘ i_P`), SR.3.2 (inertial classes and the inertial support) and SR.4.3 (spherical representations of `GL_n`, Satake generators); SR.2.3 (*jacquet-invariants*) gives the surjection of invariants onto those of the Jacquet module, and the route of 7.4 (8) names Moy–Prasad beside it for the depth-zero form with a character | unchanged items |

- Source locators checked against the text: 3, all [FormalProof] declarations named in the two changed *Needs* blocks (`…SumRepresentations.At.MonodromyInertiaType`, `…At.ConclusionG5` in `Formalism/SharpRestriction/LevelLetterCocycles/SumRepresentations.lean`; `…PairedCharacterCondition.tieChi` in `Formalism/SharpRestriction/LevelLetterCocycles/PairedCharacterCondition.lean`): files and declarations exist in the copy the operator holds. The changed lines themselves cite supplier sections only; of the seeded sample only 7.4 and 7.5 fall in the change.
- Cross-roadmap citations resolved: the four AutomorphicGaloisRepresentationsPartII sections (§§AG2.0.4, AG2.3.6, AG2.5.4, AG2.6.3), read on main and at this head; the supplier's README is identical at both. Also the nine sections 7.4 cites in FiniteReductiveGroups (§§5.7, 6.3, 6.5), IntegralHeckeAndGaloisDeterminants (§§4.1, 5.1) and SmoothRepresentationsOfLocalGroups (SR.2.2, SR.2.3, SR.3.2, SR.4.3), read on main; each README is identical at this head.
- Library declarations opened: none (the change names none).
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no output. No declarations, so no `#check` comparison and no one-tactic probe.
- The other open pull request that changes this README (the one moving the published theory to the general roadmaps) still has the old layer forms on these four lines; a three-way merge of its README, this head and the merge base gives no conflict in this file.
- Overlap check: read the scope of LengthBoundsInPadicFamilies, ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities, ThetaChainsAndFrobeniusPrimeSums and GluedTargetAndDivisionInequality; the change adds no object, nothing newly shared (congruence modules stay with LengthBoundsInPadicFamilies §1.7a and PadicFamilies §1.7, the Galois representations with AutomorphicGaloisRepresentationsPartII and BaseChangeAndGaloisRepresentationsForUnitaryGroups). No open pull request drops an id this README cites.
- Source independence: changed passages only; 4 changed lines compared with 0 sources (they hold supplier section ids and titles, no source text), none shared; largest share [FormalProof], a Lean repository cited by file path; contents not compared, since no layer is added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups, in the line of Hida (1981) and Ribet (1976) with Bloch–Kato (1990) and Bellaïche–Chenevier (2009), as steps of Alpöge's announced proof (2026) of GRH for Dirichlet L-functions; rests on the README's summary and References.

## Not verifiable

- none in the changed lines; the sampled targets other than 7.4 and 7.5 lie outside the change and were not re-read.

## Source issues

- none

## For the human reviewers

- Scope: most sections of Layer 7 carry a *NEW* origin label, and the README's main references are [FormalProof] (a Lean repository) and [Announcement] (Alpöge, 2026); neither is refereed (README, References).
- Licence: [FormalProof] is a Lean repository whose licence was not read; the copy consulted is the one the operator holds.
- Not tested: wording and arrangement were not compared with [FormalProof], which holds most locators; the change adds no prose and no layer.
