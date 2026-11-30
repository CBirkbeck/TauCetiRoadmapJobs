# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines: the folder is as the previous review, of `9b3fcb6`, read it, so this round read the pull request's title and description against the head. The folder is accepted with no finding. There is one small correction, to the description and not to the roadmap: its paragraph on this roadmap counts two new suppliers, while three more roadmaps that the README on main named only in remarks are now on *Needs:* lines of Layer 8 and in the list of results taken from other roadmaps. No format note. The stated merge order after the tooling pull request is left to the human reviewers.

## C01 — The description counts two new suppliers of this roadmap; the head has five roadmaps on *Needs:* lines that the README on main had on none

A reader who plans the order of work from the description learns of SmoothRepresentationsOfLocalGroups and ReductiveGroupsPartII only, and reads AutomorphicFormsOnReductiveGroups as a supplier this roadmap already had. The description says: "AdelicUnitaryGroupsAndAlgebraicModularForms gains two suppliers, both on main", and lists AutomorphicFormsOnReductiveGroups (§§0.6, 2.4, 4.2) among the "existing suppliers".

At the merge base the README names three further roadmaps in remarks only, on no *Needs:* line and not in "Results taken from other roadmaps": AnalyticNumberTheoryPartII (§§5.3g, 5.3h, 5.3k, in remarks of Layers 1 and 2), AutomorphicFormsOnReductiveGroups (§§7.4, 7.5, in remarks of Layers 4 and 6) and ArithmeticLocallySymmetricSpaces (ALS.F.6, in the remark of 5.4 that ended "and is not used"). At the head each is on *Needs:* lines and has a bullet in "Results taken from other roadmaps": AnalyticNumberTheoryPartII §5.3k on the line of 8.1 (line 1859); ArithmeticLocallySymmetricSpaces ALS.F.6 on those of 8.3 and 8.5 (lines 1989, 2141), with the bullet at line 2316; AutomorphicFormsOnReductiveGroups §0.6 on that of 8.4, §§2.4, 4.2 on that of 8.5, §7.4 on that of 8.6 and §4.2 on that of 8.8 (lines 2039, 2142, 2198, 2283). The description names neither ArithmeticLocallySymmetricSpaces nor AnalyticNumberTheoryPartII for this roadmap. All three are on main and the dependency check passes, so nothing in the roadmap changes.

Text that would be right: "AdelicUnitaryGroupsAndAlgebraicModularForms gains five suppliers, all on main. Two are new to its text: SmoothRepresentationsOfLocalGroups (§SR.1.2) … and ReductiveGroupsPartII (RG2.4.4), in its 8.7. Three it named before only in remarks, and Layer 8 now needs them: AnalyticNumberTheoryPartII (§5.3k, in 8.1), ArithmeticLocallySymmetricSpaces (ALS.F.6, in 8.3 and 8.5) and AutomorphicFormsOnReductiveGroups (§0.6 in 8.4, §§2.4, 4.2 in 8.5, §7.4 in 8.6, §4.2 in 8.8)", with AutomorphicFormsOnReductiveGroups taken out of the list of existing suppliers that follows.

## Previous findings

- The previous review, of `9b3fcb6`, had no finding (R), no small correction and no format note; there is nothing to carry over.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 8.4 (a), (b) (cited by the description's sentence on new suppliers) | `G = S₃`, `K = ⟨s⟩` (not normal), `g = (123)`, `a = g + g⁻¹`, `vol K = 1` | `a ⋆ 1_K = 1_{gK} + 1_{g⁻¹K} = 1_{KgK}`, left `K`-invariant; `π(s)π(a)v = π(a)v` on `W^K`. `1_{KgK} ∗ 1_{KgK} = 2·1_K + 1_{KgK}`; `a² = 2 + g + g⁻¹`, same image | holds | none |
| 8.4 (a), (b), degenerate | `G = K = ℤ/2`, `a = c₁ + c₂t` | `a ⋆ 1_K = (c₁+c₂)1_G`; `π(a)v = (c₁+c₂)v` on `W^G`; kernel `c₁ + c₂ = 0` on both sides; product `(c₁+c₂)(d₁+d₂)` on both sides | holds | none |
| Description: "gains two suppliers, both on main" | roadmaps on *Needs:* lines, merge base against head | merge base 0 → head: SmoothRepresentationsOfLocalGroups 1, ReductiveGroupsPartII 1, AnalyticNumberTheoryPartII 1, ArithmeticLocallySymmetricSpaces 2, AutomorphicFormsOnReductiveGroups 5 lines | two of five stated | C01 |
| Description: sections of existing suppliers newly cited | (roadmap, section) pairs, merge base against head | new: HermitianFormsAndLattices §§0.1, 2.2; AdelicAlgebraicGroups §§1.1, 1.4, 3.5; AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2; HolomorphicDiscreteSeries §§4.2, 5.2, 9.3–9.5; IntegralRepresentations §7.1; none removed | sections agree; "existing" is wrong for one (C01) | C01 |
| Description: "names AbelianSchemes… §10.5 … beside its 8.4, without using it" | mentions at the head | 1 mention, in the Origin line of 8.4; on 0 *Needs:* lines; no bullet in the list of results taken | agrees | none |
| Description: sections of this roadmap cited by other roadmaps | citation strings of 8 sibling READMEs at the head | §6.6 (a), (b) (Composite); §8.6 (a) (OneSided); §§8.4 (a), (b), 8.5 (SecondMoments); §8.5 (b)–(d) (Weil); §§8.1 (b), 8.2, 8.5 (SiegelWeil); §§8.5, 8.6 (ThetaLiftChains); §§8.1 (b), 8.5 (c), 8.6 (a), (b) (Norms); all exist here | agrees | none |
| Title, "22 roadmaps"; "No `metadata.toml` is touched"; "four `Suggested.lean` files change" | files changed against main | 26 files in 22 folders; 22 READMEs, each ending in a layer "Comparison with the standard theory"; 4 `.lean` files (+22 −2), none here; 0 `metadata.toml`; nothing outside the 22 folders | agrees | none |

The rows for the statements of the folder stand as in the previous review, of `9b3fcb6`: the folder has not changed.

- Source locators: none checked this round. The folder has no changed passage, so no target of the seeded sample falls in one; the README flags no locator as unverified.
- Cross-roadmap citations resolved (17 headings): on main, SmoothRepresentationsOfLocalGroups §SR.1.2, ReductiveGroupsPartII RG2.4.4, HermitianFormsAndLattices §§0.1, 2.2, AdelicAlgebraicGroups §§1.1, 1.4, 3.5, AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2, 7.4, 7.5, AnalyticNumberTheoryPartII §5.3k, ArithmeticLocallySymmetricSpaces ALS.F.6; at this head, HolomorphicDiscreteSeriesOfUnitaryGroups §§4.2, 5.2, 9.3–9.5, IntegralRepresentationsOfGeneralLinearGroups §7.1, AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5.
- Library declarations opened at the pins: none (no statement changed; `Suggested.lean` has no declaration).
- Automatic checks: rerun at this head; all pass but the one set aside below. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declaration and no `set_option`, so there is no `#check` comparison and no one-tactic probe to make.
- Record check: the 7 layers of the README at the merge base keep their ids and titles at the head; Layer 8 (8.1–8.8) is new; 0 headings removed.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main); the third list is empty. Shared objects, unchanged since the previous review: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; the folder has no changed passage since `9b3fcb6`, so 0 passages compared with 0 sources this round; largest share `[ShortProof]`, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9b3fcb6`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts (131 areas, 181 roadmaps, 3,799 items) and on `exclude_layers` rest on another pull request, which this review did not read.
- The description's paragraphs on the suppliers of the other 21 roadmaps were read only where they name sections of this roadmap; the rest belongs to the reviews of those folders. The description as quoted to this review is cut in its paragraph on how it was checked; what follows the cut was not read.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone lists the 25 changed files of the 21 other roadmap folders of the family as changes outside the folder; they are the pull request's own folders, each with its own review, and nothing outside the 22 folders changes.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.
