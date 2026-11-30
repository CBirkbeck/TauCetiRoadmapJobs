# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `9b3fcb6`, so this round reads the pull request's title and description against the head. No sentence of them is contradicted by the head; the bullet on this roadmap leaves out that its Layer 10 rests on sections this pull request adds to two sibling roadmaps. No finding, so this folder is accepted; one small correction and one format note (carried over), neither blocking. For the humans: the scope and licence of [ShortProof], as before.

## C01 — The description's bullet on this roadmap does not say that Layer 10 uses sections this pull request adds to CohomologyOfFunctorsOnTestRings and CrystallineRepresentationsAndKisinModules

The bullet reads "AbelianSchemesWithThetaStructuresAndTheirCohomology gains five suppliers, all on main", and then names only PotentialAutomorphyInfrastructurePartII §3.6. A reader concludes that Layer 10 rests on main alone. At this head the *Needs:* line of 10.10 names CohomologyOfFunctorsOnTestRings §8.3 (line 2573) and that of 10.11 names CrystallineRepresentationsAndKisinModules §§7.2–7.4 (line 2610); the Conventions name the two layers as well (lines 126–129). Neither Layer 8 of the first nor Layer 7 of the second exists at the merge base: both are added by this pull request. The bullets on the other roadmaps state such citations ("It also cites the sections this pull request adds to …").

One sentence added to the bullet would do: "It also cites the sections this pull request adds to CohomologyOfFunctorsOnTestRings (Layer 8, in particular §8.3, on the *Needs:* line of its 10.10) and CrystallineRepresentationsAndKisinModules (Layer 7: §§7.2–7.4, on the *Needs:* line of its 10.11)."

## N01 — Ragged line breaks remain in untouched passages: "integral lattice whose dual" on line 525, "this section give the / unitary data of" on lines 691–692, "is," alone on line 2207, and "`X_β` be the set of reflections" on line 2257

## Previous findings

The previous review, of `9b3fcb6`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: lines 525, 691–692, 2207 and 2257 are as before (N01 above); the folder is unchanged.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.2 (a), (c) as `finrank_thetaFunctions_sq_eq_relIndex_dualLattice` (cited by the Summary the description says was rewritten) | `V = ℂ`, `L = ℤ[i]`, `B(u, v) = π·ū·v`; then `B = 2π·ū·v`, `χ = 1` | first: `E_B = Im(ū·v)`, `L^⊥ = L`, index `1`, dimension `1`, `1² = 1`; second: `L^⊥ = ½L`, index `4`, dimension `2`, `2² = 4` | holds | none |
| Description: "gains five suppliers, all on main", with their sections | roadmap names in the README at the merge base `30bd232` against the head | new names: the five listed and PotentialAutomorphyInfrastructurePartII (§3.6, lines 2156, 2715); removed: none; sections cited: §C-1.1; §§0.6, 7.4; §§SR.2.1, SR.2.2, SR.3.2; §§F.4.5, F.4.6; §1.5 | agrees | none |
| Description: this roadmap's use of sections the pull request adds | sibling headings at merge base and head | CohomologyOfFunctorsOnTestRings Layer 8, §8.3: head line 1715, absent at base; CrystallineRepresentationsAndKisinModules §§7.2, 7.3: head lines 1645, 1725, absent at base | unstated | C01 |
| Title: "in 22 roadmaps"; "Each of the 22 roadmaps gains a last layer" | change against the merge base | 22 folders, 26 files (22 `README.md`, 4 `Suggested.lean`), 10854 insertions, 541 deletions; each of the 22 READMEs adds exactly one `##` heading, "Comparison with the standard theory" | agrees | none |
| Description: "four `Suggested.lean` files change, in their module docstrings only"; "No `metadata.toml` is touched" | `.lean` diff against the merge base | the 4 named files; 22 lines added, 2 removed, all docstring prose; no `theorem`, `def`, `import` or `namespace` line; no `metadata.toml` among the 26 files | agrees | none |
| Description: other roadmaps naming this one (§10.5, Layer 10) | grep of the family at this head | AdelicUnitaryGroupsAndAlgebraicModularForms line 1997 names §10.5; GaloisRepresentationsOfUnitaryEigenforms line 32 names Layer 10; both exist here (lines 2374, 2173) | agrees | none |
| Description: "No numbered statement of the route is removed", for this folder | headings and deleted lines of the folder's change | 0 headings removed, 13 added; the 26 deleted lines are rewritten sentences (several were "not compared" remarks that Layer 10 now replaces); 9 paragraphs *In standard terms* added | agrees | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Change since the previous review: 0 lines in the folder, none outside it.
- Seeded sample: the fifteen sampled sections are untouched since the heads the earlier reviews read; not read again. Source locators checked this round: 0.
- Cross-roadmap citations resolved this round: 8 (the five new suppliers' names against the merge base, the two sibling layers of C01 at base and head, the two sibling citations of this roadmap).
- Record: the head keeps the 9 layers of the merge-base README with their ids and titles and adds Layer 10 with 12 sections; no heading removed.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the elaborated type of its one theorem keeps all its binders (`FiniteDimensional`, `DiscreteTopology ↥L`, `IsZLattice ℝ L` present).
- Automatic checks: all passed in the worker's run. A run without the list of the pull request's own folders reports the 25 sibling files as changes outside the folder; they are the family's own folders.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared (as in the previous review; no text of this folder changed).

Source independence: changed passages only. 0 passages compared with 0 sources: the folder has no changed passage. Largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered since the previous review).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The description's sentence on the generated umbrella (131 areas, 181 roadmaps, 3,799 items after a merge with #3225) and its merge-order paragraph: they concern another pull request and a generated page, neither of which was read here.
- The description's statements about the 21 other folders were read only where they name this roadmap, for the list of changed `Suggested.lean` files, and for the count of roadmaps and added layers.
- Mumford (1966) and Shimura (1971), as in the previous reviews: not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the licence of [ShortProof], whose file paths and declaration names close every route section, was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of locators, was not read here; its closing lines are untouched by the change, and none occurs in Layer 10.
