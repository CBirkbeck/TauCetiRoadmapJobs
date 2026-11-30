# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines: the folder is as the previous review, of `9b3fcb6`, read it, so this round read the pull request's title and description as they stand now against the head. Every sentence they make about this roadmap agrees with the head: a new Layer 8 with no heading and no layer removed, two new suppliers on main, the sections of existing suppliers it newly cites, and the sections of it that seven other roadmaps of the family cite. No finding, no small correction and no format note: the folder is accepted. The stated merge order after the tooling pull request is left to the human reviewers.

## Previous findings

- The previous review, of `9b3fcb6`, had no finding (R), no small correction and no format note; there is nothing to carry over.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 8.4 (a), (b) (the section the description's new-supplier sentence rests on) | `G = S₃`, `K = A₃` (normal); `a = s`, then `a = s − s′`, two transpositions | `s ⋆ 1_K = 1_{sK}`, left `K`-invariant: `s ∈ 𝔄(K)`. `1_{sK} ∗ 1_{sK} = 1_K = s² ⋆ 1_K` (`vol K = 1`). `(s − s′) ⋆ 1_K = 0`; on `W^K`, `π(s)(v − π(s⁻¹s′)v) = 0`. `dim ℋ(G, K) = 2 =` number of double cosets | holds | none |
| 8.4 (a), negative control | `G = S₃`, `K = ⟨s⟩`, `a = g = (123)` | `gK = {g, gs}`, `s·gK = {sg, g⁻¹} ≠ gK`; in the permutation representation on `G/K`, `π(g)δ_K = δ_{gK}` is not `K`-fixed: `g ∉ 𝔄(K)` on both sides | holds | none |
| Description: this roadmap "gains two suppliers, both on main" | roadmap names in the README, merge base against head; headings on main | SmoothRepresentationsOfLocalGroups 0 → 9 mentions, §SR.1.2 only, in the Summary, 1.4, 7.1, 8.4, contracts; ReductiveGroupsPartII 0 → 2, RG2.4.4, in 8.7 and contracts; no other roadmap name is new except the one below | agrees | none |
| Description: sections of existing suppliers newly cited | (roadmap, section) pairs, merge base against head | added: HermitianFormsAndLattices §§0.1, 2.2; AdelicAlgebraicGroups §§1.1, 1.4, 3.5; AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2; HolomorphicDiscreteSeries §§4.2, 5.2, 9.3–9.5; IntegralRepresentations §7.1; none removed | agrees | none |
| Description: "names AbelianSchemes… §10.5 … beside its 8.4, without using it" | mentions at the head | 0 → 1 mention, in the Origin line of 8.4; absent from the *Needs:* line of 8.4 and from the list of results taken from other roadmaps | agrees | none |
| Description: sections of this roadmap that other roadmaps cite | citation strings of the sibling READMEs, merge base against head | new: §6.6 (a), (b) (Composite); §8.6 (a), (b) (OneSided 5.1); §8.4 (a), (b), §8.5 (SecondMoments); §8.5 (b)–(d) (Weil); §§8.1 (b), 8.2, 8.5 (SiegelWeil); §§8.5, 8.6 (ThetaLiftChains); §§3.9 (c), 4.4 (b), 6.3 (a), 6.4 (c), 6.6 (a), (b), (f), 8.1 (b), 8.5 (c), 8.6 (a), (b) (Norms); each item exists here | agrees | none |
| Title; "Each of the 22 roadmaps gains a last layer"; "No `metadata.toml` is touched"; "four `Suggested.lean` files change" | files changed against main; last `## Layer` heading of each README | 22 folders, each README ending in a layer "Comparison with the standard theory"; 4 `.lean` files (+22 −2), none in this folder; 0 `metadata.toml`; nothing outside the 22 folders; here 8.1–8.8 added, 0 headings removed, 7 layer ids kept | agrees | none |

The rows for the statements of the folder stand as in the previous review, of `9b3fcb6`: the folder has not changed.

- Source locators: none checked this round. The folder has no changed passage, so no target of the seeded sample (1.4, 2.1, 3.1, 3.5, 4.3, 4.4, 5.1, 6.2, 6.6, 7.2, 7.3, 7.6, 7.10, 8.3, 8.5) falls in one; the README flags no locator as unverified.
- Cross-roadmap citations resolved (12 headings): on main, SmoothRepresentationsOfLocalGroups §SR.1.2, ReductiveGroupsPartII RG2.4.4, HermitianFormsAndLattices §§0.1, 2.2, AdelicAlgebraicGroups §§1.1, 1.4, 3.5, AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2; at this head, HolomorphicDiscreteSeriesOfUnitaryGroups §§9.3–9.5, IntegralRepresentationsOfGeneralLinearGroups §7.1, AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5.
- Library declarations opened at the pins: none (no statement changed; `Suggested.lean` has no declaration).
- Automatic checks: all pass at this head but the one set aside below. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line. HolomorphicDiscreteSeriesOfUnitaryGroups, a supplier, points to §8.5 here in two remarks and on no *Needs:* line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declaration, so there is no `#check` comparison and no one-tactic probe to make.
- Record check: the 7 layers of the README at the merge base keep their ids and titles at the head; Layer 8 is new. The 31 lines the revision deletes are in the Summary, in remarks that said a comparison was not stated, and in rewrapped lines; no heading goes.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main); the third list is empty. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; `G(s) ≅ U(J)(𝔸_{E⁺})`, owner this roadmap (8.2); the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; the folder has no changed passage since `9b3fcb6`, so 0 passages compared with 0 sources this round; largest share `[ShortProof]`, one line in every section of Layers 1–7 and none in Layer 8, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9b3fcb6`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts (131 areas, 181 roadmaps, 3,799 items) and on `exclude_layers` rest on another pull request, which this review did not read.
- The description's paragraphs on the suppliers of the other 21 roadmaps were read only where they name sections of this roadmap; the rest belongs to the reviews of those folders. The description as quoted to this review is cut in its paragraph on how it was checked; what follows the cut was not read.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone lists the files of the 21 other roadmap folders of the family as changes outside the folder; they are the pull request's own folders, each with its own review, and nothing outside the 22 folders changes.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.
