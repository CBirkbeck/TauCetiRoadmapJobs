# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 11d52a8)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `9e43b4f` (0 lines), so this round read the pull request's title and description against the head. The one small correction of the previous review is repaired (the description now names all four `Suggested.lean` files whose docstrings change), and what the description says of this roadmap, its two new suppliers, the sections it newly cites and the sections of it that seven other roadmaps of the family cite, agrees with the head. No finding, no small correction and no format note: the folder is accepted. The stated merge order after the tooling pull request is left to the human reviewers.

## Previous findings

- The previous review, of `9e43b4f`, had no finding (R).
- C01 (the description named two changed `Suggested.lean` files; the head changes four) — repaired: "four `Suggested.lean` files change, in their module docstrings only. Those of CrystallineRepresentationsAndKisinModules …, GaloisRepresentationsOfUnitaryEigenforms and HolomorphicDiscreteSeriesOfUnitaryGroups … That of AuxiliaryAlgebraAndAnalysisForThetaLifts …". The repair introduced no new problem: against `main` exactly those four `.lean` files differ (22 insertions, 2 deletions), and no changed line is a declaration, an import or a namespace.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 6.6 (a) (cited by CompositeThetaLiftsAndShortForms, whose README is the only file changed since `9e43b4f`) | `n = 1`, trivial weight, `p = 3`, `k ∈ G_f^{(p)}`, `ξ = 1, 3, 1/3, 1 + 2` | `γ_k(3) = 1/3 = |3|₃·γ_k(1)`; `γ_k(1+2) = 1/3 ≤ max(1, 1)`, strict; `γ_k(1/3) = 3 > 1` and `1/3 ∉ 𝔬_ι` | holds | none |
| Description: "four `Suggested.lean` files change, in their module docstrings only" | `.lean` files differing from `main` | Auxiliary (+3 −2), Crystalline (+6), GaloisRepresentations (+7), HolomorphicDiscreteSeries (+6); 0 declaration lines; this folder's file unchanged | agrees | none |
| Description: this roadmap "gains two suppliers, both on main" | roadmap names in the README, merge base against head | SmoothRepresentationsOfLocalGroups 0 → 9 mentions (§SR.1.2 only); ReductiveGroupsPartII 0 → 2 (RG2.4.4, in 8.7 and the contracts); AbelianSchemes… §10.5 once, beside 8.4, not on a *Needs:* line | agrees | none |
| Description: newly cited sections of existing suppliers | section numbers per supplier, merge base against head | HermitianFormsAndLattices +§§0.1, 2.2; AdelicAlgebraicGroups +§§1.1, 1.4, 3.5; AutomorphicFormsOnReductiveGroups +§§0.6, 2.4, 4.2 (§§7.4, 7.5 at base); HolomorphicDiscreteSeries +§§4.2, 5.2, 9.3–9.5; IntegralRepresentations +§7.1 | agrees | none |
| Description: sections of this roadmap that seven roadmaps cite | their READMEs at the head against `main` | new: §§8.4 (a), (b), 8.5 (SecondMoments); 6.6 (a), (b) (Composite); 8.6 (a), (b) (OneSided); 8.5 (b)–(d) (Weil); 3.9 (c), 4.4 (b), 6.3 (a), 6.4 (c), 6.6, 8.1 (b), 8.5 (c), 8.6 (Norms); 8.1 (b), 8.2, 8.5 (SiegelWeil); 8.5, 8.6 (ThetaLiftChains); each exists here | agrees | none |
| Title and "Each of the 22 roadmaps gains a last layer"; "No numbered statement of the route is removed"; "No `metadata.toml` is touched" | files changed against `main` | 22 folders, a README each and the four `.lean` files, nothing else; here Layer 8 (8.1–8.8) added, 0 headings removed, Layers 1–7 keep ids and titles | agrees | none |

The rows for the statements of the folder stand as in the previous review, of `9e43b4f`: the folder has not changed.

- Source locators: none checked this round. The folder has no changed passage, so no target of the seeded sample (1.1, 1.2, 2.1, 2.2, 3.6, 3.8, 3.9, 4.1, 5.3, 5.4, 6.6, 7.10, 7.13, 8.1, 8.2) falls in one; the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: the sections of this roadmap named by the seven citing roadmaps (headings 3.9, 4.4, 6.3, 6.4, 6.6, 8.1–8.8 and the items (a), (b) of 6.6 and 8.6 opened); 6.6 with its items (a), (b) is also in the README at the merge base, as the description's "on main" says.
- Library declarations opened at the pins: none (no statement changed; `Suggested.lean` has no declaration).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declaration, so there is no `#check` comparison and no one-tactic probe to make.
- Record check: the 7 layers of the README at the merge base keep their ids and titles at the head; Layer 8 is new.
- Changes since `9e43b4f` outside this folder: two lines of `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/README.md`, on the *Needs:* line of its 3.5 and WeilRepresentationsOnBanachSpacesOfData §9.3; they do not mention this roadmap. Changes outside the pull request's 22 folders: none.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main), as in the previous review; the third list is empty. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; `G(s) ≅ U(J)(𝔸_{E⁺})`, owner this roadmap (8.2); the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; the folder has no changed passage since `9e43b4f`, so 0 passages compared with 0 sources this round; largest share `[ShortProof]`, one line in every section of Layers 1–7 and none in Layer 8, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9e43b4f`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts (131 areas, 181 roadmaps, 3,799 items) and on `exclude_layers` rest on another pull request, which this review did not read.
- The description's paragraphs on the suppliers of the other 21 roadmaps were read only where they name sections of this roadmap; the rest belongs to the reviews of those folders. The description as quoted to this review is cut in its last paragraph (on ThetaFunctionsAndUnitsOfCMLattices); what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.
