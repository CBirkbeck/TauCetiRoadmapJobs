# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `11d52a8` (0 lines), so this round read the pull request's title and description against the head. What they say of this roadmap agrees with the head: a new Layer 8 with nothing removed, two new suppliers on main, the sections of existing suppliers it newly cites, and the sections of it that seven other roadmaps of the family newly cite. No finding, no small correction and no format note: the folder is accepted. The stated merge order after the tooling pull request is left to the human reviewers.

## Previous findings

- The previous review, of `11d52a8`, had no finding (R), no small correction and no format note; there is nothing to carry over.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 8.4 (a), (b) (the section the description's new-supplier sentence rests on) | `G = S₃`, `K = ⟨s⟩`, `s = (12)`, `g = (123)`, `D = KgK = G∖K`; `a = g`, then `a = g + sg` | `g ⋆ 1_K = 1_{gK}`, not left `K`-invariant (`KgK` has 4 elements, `gK` 2): `g ∉ 𝔄(K)`. `(g+sg) ⋆ 1_K = 1_D`; `1_D ∗ 1_D = 2·1_K + 1_D`; `(g+sg)² ⋆ 1_K = 2·1_K + 1_{g²K} + 1_{sg²K} = 2·1_K + 1_D`; degrees `2·2 = 2·1 + 1·2` | holds | none |
| Description: this roadmap "gains two suppliers, both on main" | roadmap names in the README, merge base against head; the suppliers on main | SmoothRepresentationsOfLocalGroups 0 → 9 mentions, §SR.1.2 only, in the Summary, 1.4, 7.1, 8.4, contracts; ReductiveGroupsPartII 0 → 2, RG2.4.4, in 8.7 and contracts; both headings exist on main | agrees | none |
| Description: sections of existing suppliers newly cited | (roadmap, section) pairs, merge base against head | added: HermitianFormsAndLattices §§0.1, 2.2; AdelicAlgebraicGroups §§1.1, 1.4, 3.5; AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2; HolomorphicDiscreteSeries §§4.2, 5.2, 9.3–9.5; IntegralRepresentations §7.1; none removed | agrees | none |
| Description: "names AbelianSchemes… §10.5 … beside its 8.4, without using it" | mentions at the head | one mention, in the Origin line of 8.4; not on the *Needs:* line of 8.4 | agrees | none |
| Description: sections of this roadmap that other roadmaps newly cite | citation strings of the 21 sibling READMEs, merge base against head | §6.6 (a), (b) (Composite); §8.6 (a) (OneSided); §8.4 (a), (b), §8.5 (SecondMoments); §8.5 (b)–(d) (Weil); §§8.1 (b), 8.2, 8.5 (SiegelWeil); §§8.5, 8.6 (ThetaLiftChains); §§3.9 (c), 4.4 (b), 6.3 (a), 6.4 (c), 6.6, 8.1 (b), 8.5, 8.6 (Norms); every heading exists here | agrees | none |
| Title; "Each of the 22 roadmaps gains a last layer"; "No `metadata.toml` is touched"; "four `Suggested.lean` files change" | files changed against main; last `## Layer` heading of each README | 22 folders, 22 READMEs, each ending in a layer "Comparison with the standard theory"; 4 `.lean` files (+22 −2), none in this folder; 0 `metadata.toml`; here 8.1–8.8 added, 0 headings removed | agrees | none |

The rows for the statements of the folder stand as in the previous review, of `11d52a8`: the folder has not changed.

- Source locators: none checked this round. The folder has no changed passage, so no target of the seeded sample (1.4, 2.1–2.4, 3.1, 3.8, 5.1, 6.2, 6.6, 7.5, 7.6, 7.12, 7.13, 8.1) falls in one; the README flags no locator as unverified.
- Cross-roadmap citations resolved: SmoothRepresentationsOfLocalGroups §SR.1.2 ("Level algebras and the double-coset ring", README line 818 on main) and ReductiveGroupsPartII RG2.4.4 ("Cartan and Iwasawa decompositions", line 5900 on main); the sections of this roadmap named by the seven citing roadmaps (headings 3.9, 4.4, 6.3, 6.4, 6.6, 8.1–8.8).
- Library declarations opened at the pins: none (no statement changed; `Suggested.lean` has no declaration).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declaration, so there is no `#check` comparison and no one-tactic probe to make.
- Record check: the 7 layers of the README at the merge base keep their ids and titles at the head; Layer 8 is new.
- Changes since `11d52a8` outside this folder: five lines of `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/README.md`, in its list of what it owns (the period rings); they do not mention this roadmap. Changes outside the pull request's 22 folders: none.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main), as the previous reviews did; the third list is empty. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; `G(s) ≅ U(J)(𝔸_{E⁺})`, owner this roadmap (8.2); the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; the folder has no changed passage since `11d52a8`, so 0 passages compared with 0 sources this round; largest share `[ShortProof]`, one line in every section of Layers 1–7 and none in Layer 8, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `11d52a8`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts (131 areas, 181 roadmaps, 3,799 items) and on `exclude_layers` rest on another pull request, which this review did not read.
- The description's paragraphs on the suppliers of the other 21 roadmaps were read only where they name sections of this roadmap; the rest belongs to the reviews of those folders. The description as quoted to this review is cut in its closing list of roadmaps; what follows the cut was not read.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone lists the files of the 21 other roadmap folders of the family as changes outside the folder; they are the pull request's own folders, each with its own review, and nothing outside the 22 folders changes.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.
