# Review of OrthogonalTamagawaAndLatticeMass (pull request #5317 at 685601b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `41262a7`, and this round read the pull request's title and description, as they stand now, against the head. Accepted: no finding. §0.4 and the two list sentences stand as reviewed, the description's sentence on the files changed (the small correction of the previous review) is now right, and nothing the title or description says of this folder is contradicted by the head. One format note is carried from the previous review and does not block. One point of information is left for the human reviewers.

## N01 — §0.4's *Needs:* line leaves out two library inputs that its text uses

Route (i) applies `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` at a finite place, which needs the completion K_v to be a nonarchimedean local field: the instance `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion` (`TauCeti/RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean`). The third Check uses `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`. Naming both in the line (the second marked as used by the Check only) would save an implementer the search.

## Previous findings

- The previous review, of `41262a7`, raised no finding (no R01). Its small correction C01 (the description's file count left out TensorProductCombinatorics' `Suggested.lean`) is repaired: the description now reads "README files (7), the `Suggested.lean` of SchurWeyl and of LieGroups, and the module docstrings of the `Suggested.lean` of TensorProductCombinatorics … and of YangMillsConnectionsAndCaloricGauge", which is the eleven files of the diff, and its note on consumer sentences names TensorProductCombinatorics §8.2. Its format note is N01 above: not taken up, the *Needs:* line of §0.4 is unchanged; it does not block.

## Verified sound

| # | Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1 | §0.4 first item, definite real place (cited by the description's table row and its note on §0.4) | ℚ, x²+y²+z², c = 7 and c = −1 | 7 > 0: Q(3,2,1)·Q(1,1,0) = 14·2 = 28 = 7·2², class of 7 attained; −1 < 0 excluded; sums of three of {0,1,4} mod 8 miss 7 | holds | none |
| 2 | §0.4 first item, indefinite real place, V anisotropic | ℚ, x²+y²−3z², u = (1,1,1) | Q(u) = 1+1−3 = −1; pairs give −1·1 = −1, 2·1 = 2, (−3)(−1) = 3, (−3)·1 = −3: classes of −1, 2, 3 all attained; condition empty | holds | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `41262a7`: the folder's two files are byte-identical to that head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | Tau Ceti declarations of its *Needs:* line (16 names) | all 16 found again at the pin `f98bd9c3`, the pin the README's contract sentence names for §0.4 | yes | as in the previous review |
| downstream consumers | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 | on main (`e792e2a`), README line 1247 | yes: its *Needs:* still names the global spinor-norm image as a declared need against OrthogonalSpinGroups | the description says "token kept": true |

- **Change since the previous review.** 0 lines in the folder. The head merges main; the diff against main with the pull request's own folders excluded is empty.
- **Pull-request text.** Title: 11 = 6 declarations turned into citations (three new units, three of main's material) + 5 against PDE; the diff removes exactly those eleven tokens and adds none. Description: 7 new units in 5 suppliers (the seven headings the diff adds: SchurWeyl 7.10, 7.11; LieGroups 5.6, 6.10; LieHighestWeight 9.4; SmoothRepresentationsOfLocalGroupsPartII 4.10; this roadmap's 0.4); 6 + 6 + 4 = 16 requests; 11 files as listed, the two consumers' Lean files changing a docstring only and LieGroups' losing `simplyConnectedSpace_SU2` as stated. For this folder: one new unit §0.4 with no outside source, entries added to its own lists (the pin sentence of the Tau Ceti contract, the downstream-consumers sentence), the consumer's token kept, OrthogonalSpinGroups under `Completed/` and not edited, IntegralLattices 4C citing the rational case from a book (O'Meara 101:8, README line 1902). No sentence contradicted; no change of the folder left unstated.
- **Library declarations opened at the pin: 19**: the 16 of §0.4's *Needs:* line, the two of N01, and the description's `CliffordAlgebra.index_range_spinorNorm_of_finrank_eq_two_of_anisotropic` and `TauCeti.Algebra.IsSplittingField.index_dvd_finrank`, each with the namespace the text gives.
- **Sources.** No locator in changed text; §0.4 cites no source. The seeded sample falls in no changed passage.
- **Dependency check.** `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks.** All passed on this head.
- **Elaboration.** `Suggested.lean` is identical to the merge base; `lake env lean` prints eight `declaration uses 'sorry'` warnings (lines 67, 81, 99, 123, 133, 139, 144, 150) and nothing else; no `set_option`.
- **Overlaps.** No id cited here is dropped by an open pull request, this pull request drops none, and the eight other open pull requests that touch the folder merge cleanly with this one.

Overlap check: read IntegralLattices (main and its open revisions), LevelOneAutomorphicFormsForClassicalGroups, Rank24LatticeConstructions, RootSystems, as in the previous review; the global spinor-norm image is owned by this roadmap's §0.4 alone (IntegralLattices §4C cites the rational case from a book); nothing else shared.

Source independence: changed passages only; none changed in the folder since `41262a7`, so 0 new passages compared; the earlier review compared 6 passages with 0 sources (§0.4 cites none; O'Meara, where the theorem is 101:8, is uncertified and unread); largest share of the README's locators is Cho's, unchanged; contents not compared, no layer added, removed or reordered.

Research link: §0.4 is Kneser's global spinor-norm theorem (O'Meara 1963, 101:8, as IntegralLattices §4C cites it), used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 for the component comparison of Nelson–Venkatesh; the headlines are the mass formulas of Conway–Sloane (1988) and Belolipetsky–Gan (2003). Rests on the READMEs.

## Not verifiable

- O. T. O'Meara, *Introduction to Quadratic Forms*, 101:8, the classical statement of §0.4's theorem: recorded as uncertified, not read. §0.4 does not cite it.
- The description beyond the quoted text, if it is longer than the copy read here, is outside this check.

## Source issues

- none

## For the human reviewers

- **Not tested.** §0.4 (README lines 208–225) cites no source. Its theorem is O'Meara 101:8 (so cited by IntegralLattices §4C), a text recorded as uncertified, so §0.4's wording was compared with no source text.
