# Review of OrthogonalTamagawaAndLatticeMass (pull request #5317 at 41262a7)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `56ea216`, and this round read the pull request's title and description against the head. Accepted: no finding. §0.4 and the two list sentences stand as reviewed, and what the description says of this folder (one new unit §0.4, derived from the library's Hasse–Minkowski theorem with no outside source, the consumer's token kept) agrees with the head. There is one small correction, to a sentence of the description that the head contradicts, and one format note carried from the previous review; neither blocks. One point of information is left for the human reviewers.

## C01 — The description's file count leaves out the change to TensorProductCombinatorics' `Suggested.lean`

The description says "README files (7) and SchurWeyl's `Suggested.lean`", and its notes list SchurWeyl's Lean file as the only one touched. At this head the pull request changes nine files: the seven READMEs, `TauCetiRoadmap/RepresentationTheory/SchurWeyl/Suggested.lean`, and `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean`, whose module docstring now gives another reason why the overgroup restriction comparison of §2.7 is not stated (the carriers are ClassicalGroups Layer 6A's, declared only in that roadmap's file, instead of "a declared ClassicalGroups gap"). A reader who trusts the count does not look at that file.

The text that would be right: "README files (7), SchurWeyl's `Suggested.lean`, and the module docstring of TensorProductCombinatorics' `Suggested.lean` (the reason given for §2.7; no declaration changes)", with a clause to the same effect in the note "Consumer sentences that change beyond the tokens". That note could also name the sentence of TensorProductCombinatorics §8.2 that now identifies its evacuation with the semistandard evacuation of SchurWeyl §7.2.

## N01 — §0.4's *Needs:* line leaves out two library inputs that its text uses

Route (i) applies `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` at a finite place, which needs the completion K_v to be a nonarchimedean local field: the instance `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion` (`TauCeti/RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean`). The third Check uses `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`. Naming both in the line (the second marked as used by the Check only) would save an implementer the search.

## Previous findings

- The previous review, of `56ea216`, raised no finding (no R01). Its one format note is N01 above: not taken up, the *Needs:* line of §0.4 is unchanged; it does not block.

## Verified sound

| # | Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1 | §0.4 first item, two definite real places (cited by the description's table row and by the downstream-consumers sentence) | ℚ(√2), x²+y²+z²; c = √2, 1+√2, 2+√2 | √2 ↦ −√2 < 0 and 1+√2 ↦ 1−√2 < 0: excluded; 2+√2 totally positive: Q(1, 1+√2, 0)·Q(1,1,0) = (4+2√2)·2 = (2+√2)·2² | holds | none |
| 2 | §0.4 "in particular", no real place | ℚ(i), x²+y²+z² | (1, i, 0): 1 − 1 + 0 = 0, isotropic; condition empty; θ onto | holds | none |

The rows of the previous review, of `56ea216`, for the untouched statements stand as written there: the folder's two files are byte-identical to that head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | Tau Ceti declarations of its *Needs:* line | at the pin `f98bd9c3`, unchanged since the previous review; five of them reopened this round | yes | as in the previous review |
| downstream consumers | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 | on main (`cba441d`), README line 1247 | yes: its *Needs:* still names the global spinor-norm image as a declared need | the description says "token kept": true |

- **Change since the previous review.** 0 lines in the folder; outside it, six files of the pull request's own other folders (each has its own review).
- **Sources.** No locator in changed text; §0.4 cites no source. The seeded sample falls in no changed passage.
- **Library declarations reopened at the pin: 5** (`TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank`, `QuadraticForm.not_anisotropic_iff_isLocallyIsotropic`, `TauCeti.QuadraticMap.spinorNorm_reflectionPairSpecialOrthogonal`, `QuadraticForm.atRealPlace_smul`, `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`); the manifest pins Tau Ceti `f98bd9c3`, as the README's contract sentence says.
- **Dependency check.** `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- **Automatic checks.** All passed on this head. No change outside the pull request's own folders (the diff against main, with those folders excluded, is empty).
- **Elaboration.** `Suggested.lean` is identical to the merge base; `lake env lean` prints eight `declaration uses 'sorry'` warnings (lines 67, 81, 99, 123, 133, 139, 144, 150) and nothing else; no `set_option`.
- **Pull-request text.** Read against the head: 7 units in 5 suppliers (2 + 2 + 1 + 1 + 1), 6 + 6 + 4 = 16 requests, the row "OrthogonalTamagawaAndLatticeMass §0.4 … token kept", the note on §0.4's derivation and on IntegralLattices 4C, the note on SmoothRepresentationsOfLocalGroupsPartII §4.10 (Chan–Savin, Layers 3A, 7, 7C) and on SchurWeyl's `stableLittlewoodRichardson` agree with it. One sentence does not: C01.
- **Overlaps.** No id cited here is dropped by an open pull request, and this pull request drops none; the other open pull requests that touch this pull request conflict in LieGroups' README only, which the description's shared-folder order and its note on LieGroups §5.5 state.

Overlap check: read IntegralLattices (main and its open revisions), LevelOneAutomorphicFormsForClassicalGroups, Rank24LatticeConstructions, RootSystems, as in the previous review; the global spinor-norm image is owned by this roadmap's §0.4 alone (IntegralLattices §4C cites the rational case from a book); nothing else shared.

Source independence: changed passages only; none changed in the folder since `56ea216`, so 0 new passages compared; the previous review compared 6 passages with 0 sources (§0.4 cites none; O'Meara, where the theorem is 101:8, is uncertified and unread); largest share of the README's locators is Cho's, unchanged; contents not compared, no layer added, removed or reordered.

Research link: §0.4 is Kneser's global spinor-norm theorem (O'Meara 1963, 101:8, as IntegralLattices §4C cites it), used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 for the component comparison of Nelson–Venkatesh; the headlines are the mass formulas of Conway–Sloane (1988) and Belolipetsky–Gan (2003). Rests on the READMEs.

## Not verifiable

- O. T. O'Meara, *Introduction to Quadratic Forms*, 101:8, the classical statement of §0.4's theorem: recorded as uncertified, not read. §0.4 does not cite it.
- The description beyond the quoted text, if it is longer than the copy read here, is outside this check.

## Source issues

- none

## For the human reviewers

- **Not tested.** §0.4 (README lines 208–225) cites no source. Its theorem is O'Meara 101:8 (so cited by IntegralLattices §4C), a text recorded as uncertified, so §0.4's wording was compared with no source text.
