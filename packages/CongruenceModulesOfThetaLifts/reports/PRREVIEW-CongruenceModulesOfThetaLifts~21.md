# Review of CongruenceModulesOfThetaLifts (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The four lines re-point citations of AutomorphicGaloisRepresentationsPartII from its layers to its sections §AG2.3.6, §AG2.5.4 and §AG2.0.4. Each of the three sections exists on main under that id and title and states what 7.4 and 7.5 use from it, with the Frobenius and reciprocity conventions of this README. Accepted, with no finding, one small correction (two citations in the same lines still name a layer for a single section, contrary to the description) and one format note on untouched text. Three points are left for the human reviewers.

## C01 — Two citations in the changed lines still name a layer for a single section, though the description says such citations now name the section

The description says that "citations elsewhere that name a single section's title or object now name that section". For this folder the head converts the titled citations of AG2.3 and AG2.5 and the 7.5 citation of AG2.0, but leaves two citations as they were:
- "AG2.6 *Polarized admissibility at the coefficient prime*" (7.4 *Needs*, lines 451–452, and the supplier contract, line 1984). On main that title belongs to exactly one section, §AG2.6.3.
- "AG2.0 (`ℓ`-adic characters of algebraic Hecke characters: … the explicit formula on the ideles …)" (supplier contract, line 1982). The same contract item was converted to §AG2.5.4 on line 1983, and 7.5's *Needs* on line 497 cites the same object as §AG2.0.4. The explicit formula of 7.5 (1), line 470, is §AG2.0.4 as well.

A layer citation still covers its sections, so nothing is wrong, but a reader comparing line 497 with line 1982 sees one object cited two ways. One fix is to write §AG2.6.3 at lines 451 and 1984 and §AG2.0.4 at line 1982. The other is to change the description's sentence to say that some single-section citations remain layer citations.

## N01 — Untouched text: Layer 7, Dependencies, line 1771

"and on main" is process wording that goes out of date. "And outside this family" says the same thing.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head. The check that every supplier stands earlier in the merge order and that no roadmaps cite each other in a cycle read 35 roadmaps and 160 citation edges. It found no supplier later in the order and no cycle, so this roadmap takes nothing from work that merges after it. `Suggested.lean` is unchanged and elaborates with exit 0 and no output. It declares nothing: a single `import Mathlib`, and a module docstring naming the headlines as not statable.
- Previous review (of the other open pull request that changes this folder, at another head): no findings and no small corrections. Its N01 ("nearest published results" in two Origins) does not apply, because that phrase is not in this head's text. Its N02 ("and on main") still stands in untouched text and is N01 above.
- Record: no heading, layer, section or Lean declaration is removed, added or renumbered. Line 1772 still cites AG2.0–AG2.6 as a range, which stays valid.
- Outside the folder: the pull request changes 87 READMEs, all in folders the pull request names as its own. Nothing outside `TauCetiRoadmap/` and no file of the family index changes.
- Not verifiable: [FormalProof], for the 7.4 and 7.5 entries of the sample.
</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.4, line 378: §AG2.3.6 is the determinant of (1) over affinoid Hecke algebras | AG2.3.6 on main | AG2.3.6: degree-`n` determinant on `G_{K,S}` in the reduced affinoid Hecke algebra; good Frobenius char. poly = analytic Hecke polynomial. 7.4 (1): `𝕋`-valued determinant, dimension `r+t` | holds | none |
| 7.4 (1)–(2) via §AG2.5.4 (line 451); rank one, `r+t = 1`, `BC(Π)_w = χ` unramified | AG2.0.7 `P_v = X − t_1`, `t_1 = χ(ϖ)`; AG2.5.4 | AG2.5.4: `r(Frob_geom) = χ(ϖ)`. 7.4: root `β = χ(ϖ)^{−1} = r(Frob_arith)`. Agree | holds | none |
| Same, rank `n`, Satake parameters `α_j` | AG2.0.7 roots `q^{(n−1)/2}α_j` (geometric) | 7.4: `β_j q^{(1−n)/2} = α_j^{−1}q^{(1−n)/2}`, the inverses. Agree after inverting Frobenius | holds | none |
| Negative control: 7.4's `T_{w,k}` read as AG2.0.7's `t_{v,k}` | rank one | root would be `χ(ϖ) ≠ χ(ϖ)^{−1}` unless `χ(ϖ) = ±1`; the normalisation clause of 7.4 (1) rules it out | needed and stated | none |
| 7.5 (1) via §AG2.0.4 (line 497): `χ_c = χ_1·χ_cyc^{−(c−1)}` | `r(‖·‖) = ε_ℓ`, geometric Art | `r(ν|·|^{−r/2−(c−1)}) = r(ν|·|^{−r/2})·ε^{−(c−1)}`; arithmetic Art would give `ε^{+(c−1)}` | holds | none |
| 7.5 (1): Hodge–Tate weights of the block are consecutive | `HT(ε_ℓ) = {−1}` (AG2.0.4 and Conventions) | `HT(χ_c) = HT(χ_1) + (c−1)`, so `h, h+1, …, h+t−1` | holds | none |
| 7.5 (1): `ν|·|^{−r/2}` algebraic (the hypothesis of AG2.0.4) | `ν_τ = (z/z̄)^{−w−1/2}`, `r` odd | exponents `z^{−w−(r+1)/2}`, `z̄^{w−(r−1)/2}`: integers. If `r` were even, they would be half-integers | holds | none |
| 7.5 (1): on the units at `w ∣ ℓ`, the explicit formula gives the Hecke character times an algebraic character | AG2.0.4 formula with `x ∈ 𝒪_w^×` | `r∘Art(x) = χ_w(x)·∏_{τ↦w} τ(x)^{−a_τ}` | holds | none |
| C01: "AG2.6 *Polarized admissibility …*" names one section | AG2.6 headings on main | title occurs once, §AG2.6.3 (line 2227) | layer citation, not wrong | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 (prose) | AutomorphicGaloisRepresentationsPartII §AG2.3.6 | yes, main line 1482 | yes: affinoid determinant, Frobenius char. poly | changed |
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes, layer at line 330 | yes: weights, attachment, Hecke polynomial (AG2.0.7) | layer citation |
| 7.4 | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes, line 1882 | yes: unramified outside the bad set, good-prime polynomial (geometric Frobenius; see table) | changed |
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.6 *Polarized admissibility …* | yes, §AG2.6.3 at line 2227 | yes: de Rham, HT `a_{τ,i}+n−i`, crystalline at spherical `π_v` | C01 |
| 7.4 | ThetaChainsOnDefiniteUnitaryGroups §§2.4, 2.5, 2.9, 2.9a, 2.9c | yes, lines 788, 920, 1285, 1330, 1504 | yes: characters, twisting data, levels at type and twist places | unchanged |
| 7.4 | RowTowerAndRallisIdentities §§5.3, 5.7 | yes, lines 498, 877 | yes: goodness (iii), squarefree labels; highest weights | unchanged |
| 7.4 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §§16.1, 14.1, 15.1, 15.2, 10.34 (iii), 10.35 | yes, lines 976, 720, 847, 952, 357, 504 | yes: 10.35 (b)–(d) has unlinked ⇒ `N = 0`, depth zero ⇔ tame | this pull request changes only citations there |
| 7.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.29, 13.1, 13.4 | yes, lines 2579, 4936, 4996 | yes: Labesse weak base change | unchanged |
| 7.4 | FiniteReductiveGroups §§5.7, 6.3, 6.5 | yes, lines 1749, 2141, 2210 | yes: series idempotents, labels, local type statement | unchanged |
| 7.4, 7.5 | AutomorphicLFunctionsAndLocalFactors AL.3.3.8 | yes, line 1421 | yes: Jacquet–Shalika bound | unchanged |
| 7.4 | IntegralHeckeAndGaloisDeterminants §§4.1, 5.1 | yes, lines 2754, 2955 | yes: labels "Uniqueness from Frobenius density" (2768), "Determinant from a quantified Hecke comparison" (2957) | unchanged |
| 7.4 | SmoothRepresentationsOfLocalGroups SR.2.2, SR.2.3, SR.3.2, SR.4.3 | yes, lines 1643, 1803, 2308, 2953 | yes: geometric lemma, Jacquet's lemma on invariants, Bernstein decomposition, spherical `GL_n` | unchanged |
| 7.4, 7.5 | ArithmeticGaloisRepresentations §5.1; Chebotarev (Completed) | yes, line 3090; `Completed/Chebotarev` | yes: Frobenius density | unchanged |
| 7.5 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, line 433 | yes: `r_{ℓ,ι}(χ)`, local components, de Rham with HT, explicit formula | changed |
| 7.5 | ThetaChainsOnDefiniteUnitaryGroups §§2.1, 2.3, 2.4; RowTowerAndRallisIdentities §§5.3, 5.7 | yes, lines 268, 558, 788; 498, 877 | yes: `r` odd, weight data, characters | unchanged |
| 7.5 | MetaplecticAutomorphicForms §3.14; ThetaKernelsForUnitaryDualPairs §3.21a | yes, lines 680; 155 | yes: type-II and unramified theta | unchanged |
| 7.5 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes, line 976 on main and at this head | yes: Speh-block twists `s_{ij} = (d_i−1)/2 − j − (n−n_i)/2` give `−t/2` for `Σ` and `−r/2−(c−1)` for the `c`-th character, as 7.5's route uses | unchanged |
| 7.5 | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes, line 2579; unchanged by this pull request | yes: Labesse weak base change of `σ` to an isobaric sum (compact infinity gives property (*)) | unchanged |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes, line 1882 | yes | changed, line 1983 |

- Source locators checked against the text: none. The changed lines cite only supplier sections. In the seeded sample, the changed lines fall in 7.4 and 7.5, whose sources are [FormalProof] file paths and author attributions without locators. The other sampled targets lie outside the change.
- Cross-roadmap citations resolved: every section id in the *Needs* of 7.4 and 7.5, in the comparison paragraph of 7.4 and in the changed contract line (45 citations, 13 roadmaps), read on main and at this head. AutomorphicGaloisRepresentationsPartII is unchanged between the merge base and main, and the open revision that touches it keeps §§AG2.0.4, AG2.3.6, AG2.5.4 and AG2.6.3.
- The other open pull request that changes this README (the one that moves the published theory into the general roadmaps) still has the old layer forms. A three-way merge of its head, this head and the merge base gives no conflict in this README.
- Automatic checks: all passed for the worker. My rerun of the gate without the pull request's list of folders flags only the 86 other roadmap folders the pull request changes, each reviewed on its own. The dependency check reports `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. With no declarations, there is no `#check` comparison and no one-tactic probe to run.
- Overlap check: read the scope of LengthBoundsInPadicFamilies, ThetaChainsAndFrobeniusPrimeSums, GluedTargetAndDivisionInequality, ThetaChainsOnDefiniteUnitaryGroups and RowTowerAndRallisIdentities. The change adds no object, and the owners stay as on main: congruence modules belong to LengthBoundsInPadicFamilies §1.7a and PadicFamilies §1.7, and the Galois representations to AutomorphicGaloisRepresentationsPartII and BaseChangeAndGaloisRepresentationsForUnitaryGroups. No open pull request drops an id this README cites.
- Source independence: changed passages only; 4 changed lines compared with 0 sources (they cite supplier sections, no source text); largest share [FormalProof], 88 citations against 4 numbered locators of other sources; not readable; contents not compared, since no layer is added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups, in the line of Hida (1981) and Ribet (1976), with Bloch–Kato (1990) and Bellaïche–Chenevier (2009), as steps of Alpöge's announced proof of GRH for Dirichlet L-functions (2026). This rests on the README's summary and References.

## Not verifiable

- [FormalProof] (a Lean repository on GitHub) was not read. The sources service has no licence class for its host, and it holds the locators of 7.4 and 7.5. Neither appears in the changed lines.

## Source issues

- none

## For the human reviewers

- Scope: 17 of the 20 sections of Layer 7 carry a *NEW* origin label. The README's main references are [FormalProof] (a Lean repository, 88 citations) and [Announcement] (Alpöge, 20 November 2026). Neither is refereed (README, References).
- Licence: the sources service could not classify the [FormalProof] repository on GitHub, and its licence was not read.
- Not tested: [FormalProof] holds most of the locators and was not opened, so the wording and arrangement checks were not made against it.
