# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 9e43b4f)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `7660caf` (0 lines), so this round read the pull request's title and description against the head. What they say of this roadmap is right: the two suppliers it gains, the sections of existing suppliers it newly cites, and the sections of it that seven other roadmaps of the family cite all agree with the head, and the one small correction of the previous review is repaired. No finding, so the folder is accepted; there is one small correction (a sentence of the description on the `Suggested.lean` files of the pull request, which concerns two other folders) and no format note. The stated merge order after the tooling pull request is left to the human reviewers.

## C01 — The description names two changed `Suggested.lean` files; the head changes four

Under "What does not change" the description says: "the `Suggested.lean` changes are the docstring of CrystallineRepresentationsAndKisinModules described above and that of AuxiliaryAlgebraAndAnalysisForThetaLifts". Against `main` the head also changes the module docstrings of `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/Suggested.lean` (7 lines added: the readings 10.4–10.6 of its first three headlines are not statable at the pins) and of `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/Suggested.lean` (6 lines added: the comparisons 9.3, 9.4, 9.5, 9.7, 9.9 and what they lack). The first half of the sentence stays true: no declaration is added, removed or restated in any of the four files, and this roadmap's `Suggested.lean` is unchanged.

The sentence would be right as: "the `Suggested.lean` changes are docstrings only: those of CrystallineRepresentationsAndKisinModules (described above), GaloisRepresentationsOfUnitaryEigenforms and HolomorphicDiscreteSeriesOfUnitaryGroups, which name the comparisons of their last layers among the statements not statable at the pins, and that of AuxiliaryAlgebraAndAnalysisForThetaLifts, which says that the two sections of its Layer 4 are not among its headline results."

## Previous findings

- The previous review, of `7660caf`, had no finding (R).
- C01 (the description did not say that this roadmap gains two suppliers) — repaired: "AdelicUnitaryGroupsAndAlgebraicModularForms gains two suppliers, both on main: SmoothRepresentationsOfLocalGroups (§SR.1.2) … and ReductiveGroupsPartII (RG2.4.4), in its 8.7."

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 8.4 (a), (b) (cited by the description for SecondMomentsOfPoincareSeries 6.1) | `G = ℤ/2 = {1, s}`, `K = 1`, counting measure; `G = K = S₃`, `vol(K) = 1` | `(δ_s ∗ δ_s)(1) = 1 = ((s·s) ⋆ 1_K)(1)`; `a ⋆ 1_G = (∑c_b)·1_G`, `1_G ∗ 1_G = 1_G`, kernel the augmentation ideal, which kills `W^G` | holds | none |
| Description: this roadmap "gains two suppliers, both on main" | roadmap names in the README at `30bd232` and at the head | newly named: SmoothRepresentationsOfLocalGroups (lines 28, 316, 1402, 1996–2038, 2324), ReductiveGroupsPartII (2245, 2326), AbelianSchemesWithThetaStructuresAndTheirCohomology (1997, Origin of 8.4 only, not on its *Needs:* line) | agrees | none |
| Description: newly cited sections of existing suppliers | section numbers per supplier, base against head | HermitianFormsAndLattices §§0.1, 2.2; AdelicAlgebraicGroups §§1.1, 1.4, 3.5 (§§3.1, 3.4, 4.2 at base); AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2; HolomorphicDiscreteSeriesOfUnitaryGroups §§4.2, 5.2, 9.3–9.5; IntegralRepresentationsOfGeneralLinearGroups §7.1 (c) | agrees | none |
| Description: sections of this roadmap that others cite | the READMEs of the seven citing roadmaps at the head, against `main` | new citations found: §§8.4 (a), (b), 8.5 (SecondMoments); 6.6 (a), (b) (Composite); 8.6 (a) (OneSided); 8.5 (b)–(d) (Weil); 3.9 (c), 6.4 (c), 6.6, 8.1 (b), 8.6 (b) (Norms); 8.1 (b), 8.2, 8.5 (SiegelWeil); 8.5, 8.6 (ThetaLiftChains); each item exists here | agrees | none |
| Description: "Each of the 22 roadmaps gains a last layer"; "No numbered statement of the route is removed" | this folder against `30bd232` | 22 folders changed; here Layer 8 (8.1–8.8) added, 0 headings removed, layers 1–7 keep ids and titles | agrees | none |
| Description: "no Lean declaration is added, removed or restated; the `Suggested.lean` changes are the docstring of … and that of …" | `.lean` files changed against `main` | four files, docstring lines only (22 insertions, 2 deletions); two of the four are not named | first half agrees, second incomplete | C01 |

The rows of the previous review for the statements of the folder stand as in the previous review, of `7660caf`: the folder has not changed.

- Source locators: none checked this round. The folder is unchanged, so no target of the seeded sample (1.1, 3.4–3.6, 3.8, 4.1, 4.2, 6.2, 6.6, 7.4, 7.6, 7.10, 8.3, 8.7, 8.8) falls in a changed passage; the README flags no locator as unverified.
- Cross-roadmap citations resolved: on `main`, SmoothRepresentationsOfLocalGroups §SR.1.2 (heading "Level algebras and the double-coset ring") and ReductiveGroupsPartII RG2.4.4 (heading "Cartan and Iwasawa decompositions"); at this head, HolomorphicDiscreteSeriesOfUnitaryGroups §§4.2, 5.2, 9.3, 9.4, 9.5, IntegralRepresentationsOfGeneralLinearGroups §7.1, AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5.
- Library declarations opened at the pins: none this round (no statement changed).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declaration (its docstring names the headlines as not statable), so there is no `#check` comparison and no one-tactic probe to make; it is unchanged from `main`.
- Record check: the 7 layers of the README at `30bd232` keep their ids and titles at the head; Layer 8 is new.
- Changes outside the roadmap folders of the pull request and outside the family index: none.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main), as in the previous review; the third list is empty. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; `G(s) ≅ U(J)(𝔸_{E⁺})`, owner this roadmap (8.2); the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; the folder has no changed passage since `7660caf`, so 0 passages compared with 0 sources this round; largest share `[ShortProof]`, one line in every section of Layers 1–7 and none in Layer 8, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `7660caf`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts (131 areas, 181 roadmaps, 3,799 items) and on `exclude_layers` rest on another pull request, which this review did not read.
- The description's paragraphs on the suppliers of the other 21 roadmaps were read only where they name sections of this roadmap; the rest belongs to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.
