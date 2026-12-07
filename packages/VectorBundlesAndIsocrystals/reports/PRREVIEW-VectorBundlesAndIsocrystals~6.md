# Review of VectorBundlesAndIsocrystals (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. The change replaces five citations of PadicPeriodRings §1.5 by §§3.1–3.3 in `TauCetiRoadmap/VectorBundlesAndIsocrystals/README.md`; each was resolved against PadicPeriodRings as this pull request renumbers it, and the content this roadmap consumes (the de Rham completion as a complete discrete valuation ring, its canonical topology, the uniformizer `t` and the filtration) is in exactly those three sections. No finding, no small correction and no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous review (of another head, before this roadmap merged) left no finding open: nothing to repair.

## Verified sound

The diff changes no statement; the rows are the statements the changed citations rest on.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| "The finite-`K` topological period rings are supplied by PadicPeriodRings §§3.1–3.3" (README 122, 130, 164) | merge-base §1.5 item by item against head §§3.1, 3.2, 3.3; `K = ℚ_p`; general `C` | base §1.5: completion at `ker θ`, DVR, residue `ℂ_p`, action → head 3.1; inverse-limit and inductive-limit topologies → 3.2; `t`, `g(t)=χ(g)t`, `Filⁱ`, `grⁱ` → 3.3. Nothing of §1.5 lies outside 3.1–3.3 | the range is exact: neither too narrow nor wider than consumed | none |
| Completed local ring at a geometric point is `B_dR⁺(C_x^♯)` for `E = ℚ_p` (README 119, untouched, depends on the citation) | `C_x^♯` not of the form `C_K`; `C_x^♯ = ℂ_p` | head §3.1 states ring, residue, complete-DVR and fraction-field assertions for every complete algebraically closed `C` of characteristic 0 and residue characteristic p; only the Galois clauses need `C = C_K` | the supplier covers an arbitrary untilt, as line 119 needs | none |
| Check: length of `B_dR⁺/t^m` is `m`; localized ring is not the DVR (README 128) | m = 0, 1, 2 | §3.3: `t` uniformizer of a DVR, so lengths 0, 1, 2; m = 1 gives `B_dR⁺/(t) ≃ C` (§3.3 Check); in `B_dR`, `t` is a unit, length 0 for all m | agrees with §§3.1, 3.3 | none |
| "PadicPeriodRings §§3.1–3.3 supplies the finite-`K` topological de Rham rings; PadicHodgeTheory §§0.2–0.5 supplies their filtrations and semistable … counterparts" (README 2015, 2050) | head PadicHodgeTheory headings 0.2–0.5, 2.2, 3.5, 7.5, 7.6 | all eight headings present at the head with the subjects cited (0.2 theta ideal and de Rham filtration; 0.3 topologies and `t`; 0.4 crystalline; 0.5 maximal, semistable); PadicHodgeTheory's heading list is unchanged from the merge base | division of supply between the two roadmaps unchanged by the renumbering | none |
| `dieudonneManinEqualChar` (the one Lean headline; untouched) | elaborated at the pins | signature as before: `k` algebraically closed of characteristic p, `V` finite-dimensional over `LaurentSeries k`, `Φ` bijective semilinear over `coefficientFrobenius p f k`; existence of a decomposition with slopes independent of the decomposition | unchanged; no Lean line in the diff | none |

- Cross-roadmap citations resolved: 5 changed (all PadicPeriodRings §§3.1–3.3, at this head) and the neighbouring ones on the same lines (PadicHodgeTheory §§0.2–0.5, 2.2, 3.5, 7.5–7.6). The README has no other citation of PadicPeriodRings (5 lines name it, all changed), so no stale §1.5 remains.
- Layers: 7 at the merge base, 7 at the head, none removed, retitled or added; no heading and no Lean declaration changed.
- Other suppliers this pull request edits and this README cites (PadicHodgeTheory, PrismaticCohomologyPartIII, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicDifferentialEquationsAndRigidCohomology): heading lists identical at merge base and head, so no cited id moved.
- Automatic checks: all passed on this head, targeted build included. Dependency check: `depcheck: 53 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The four elaborated signatures were compared with the README statements: no binder lost. The one-tactic probe was not rerun, the file being unchanged.
- Changes outside the folder: all lie in the other roadmap folders this pull request owns; nothing else.
- Pull request text against the head: the description's statement that the affected citations across the roadmaps are updated describes this folder's change (README only, documentation only, no Lean change). Another open pull request, "Divide the remaining large layers into sections", conflicts with this one in this README; the description states the order (this renumbering first, the other rebased), so nothing is asked.
- Source locators checked against the text: 0; the changed passages add or alter no literature locator.

Overlap check: read RelativeFarguesFontaine, VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontainePartII (scope sections on main); the change adds no object and no new citation, so nothing shared; all three leave the de Rham period rings to PadicPeriodRings, as this roadmap does (§§3.1–3.3 at this head). The scopes of PadicHodgeTheory and FarguesFontaineDiamonds were not read again; of PadicHodgeTheory only the cited headings were checked.

Source independence: changed passages only; 5 passages compared with 0 sources (each changes a section number of another roadmap and no prose), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states the Dieudonné–Manin classification and the classification of vector bundles on the Fargues–Fontaine curve (Fargues–Fontaine, *Courbes et fibrés vectoriels*), with Banach–Colmez spaces as used by Fargues–Scholze, *Geometrization of the local Langlands correspondence*, and Kedlaya–Liu's relative p-adic Hodge theory; from the README's summary and references.

## Not verifiable

- The fifteen seeded sample labels are all the word "API" and identify no target; none can be matched to a passage.

## Source issues

- none

## For the human reviewers

- none
