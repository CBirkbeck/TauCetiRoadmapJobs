# Review of PairsOfFramesAtOnePlace (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/PairsOfFramesAtOnePlace/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `619b15a`, so this round read the pull request's title and description against the folder's change from `main`, and resolved again the citations into the two sibling roadmaps that changed since (HolomorphicDiscreteSeriesOfUnitaryGroups §4.1, SecondMomentsOfPoincareSeries). No statement is false and every citation still resolves: accepted, with no finding, one small correction (the description names none of this roadmap's changes outside its paragraphs *In standard terms*) and no format note. One point is left for the human reviewers: the formal proof that the roadmap follows could not be opened.

## C01 — The description does not state the two changes of this roadmap that are not paragraphs *In standard terms*

A reader of the description learns of this roadmap only through the general sentence "a paragraph with that heading names the theorem and creates no dependency". That sentence covers the eleven paragraphs *In standard terms* that the change adds (overview, Conventions, 1.2, 2.1, 2.2, 3.2, 4.3, 5.1, 5.2, 6.2, 8.6), but the change against `main` also does two things outside such a paragraph, which the description (read in full, including its sections "What does not change" and "Dependencies and the target list") does not mention:

- the definition of a finite place in 2.1 (a) (README line 305) is reworded. On `main` it opens "A finite place is a place `A` that is a finite product of non-archimedean local fields, in the following form"; at this head the product of local fields is "the instance in view" and no longer part of the definition, and a clause says that open units are not among the conditions and are assumed in 6.3;
- the standing paragraph of Layer 8 (lines 1425–1427) identifies `μ_l` with the weight `Λ = λ + ρ_n − ρ_c` of HolomorphicDiscreteSeriesOfUnitaryGroups §4.1 and cites AutomorphicFormsOnReductiveGroups §2.4, a roadmap this one did not cite on `main`, in running text and not under the heading that the description says creates no dependency. The Conventions (lines 54–56) gain the rule by which a bare roadmap name may now mean a general roadmap of the library.

One sentence under "What changes" would be right, for example: "PairsOfFramesAtOnePlace: 2.1 (a) states the conditions of a finite place as a structure, the product of local fields being the instance in view and not a condition; the opening of Layer 8 reads `μ_l` as the weight `Λ` of HolomorphicDiscreteSeriesOfUnitaryGroups §4.1 and of AutomorphicFormsOnReductiveGroups §2.4, an identification on which no statement rests; all other additions are paragraphs *In standard terms*."

## Previous findings

- none: the previous report (of `619b15a`) accepted with no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer 8 opening: `μ_l = λ + ρ − 2ρ_c` is `Λ = λ + ρ_n − ρ_c` of HolomorphicDiscreteSeries §4.1 (supplier text moved since `619b15a`) | `ε = (+,+,−)`, `l = (4,2,−2)`; all signs `+` | `ρ = (1,0,−1)`, `ρ_c = (½,−½,0)`: left `(3,1,−2) − (1,−1,0) = (2,2,−2)`, right `(2½,1½,−2) − (½,−½,0) = (2,2,−2)`; all `+`: `ρ_c = ρ`, both `λ − ρ` | holds | none |
| 2.1 (a), finite place (C01 touches it) | `A = E_T`, `T = {w}`; conditions at `main` against head | every listed condition identical at both; `E_w^×` open in `E_w`, so the instance satisfies 6.3's extra assumption | holds | none |

The rows of the previous review for the untouched statements stand as in that review, of `619b15a`.

- The folder against `619b15a`: 0 lines changed (README and `Suggested.lean` identical).
- Cross-roadmap citations resolved again where the cited text changed since `619b15a`: HolomorphicDiscreteSeriesOfUnitaryGroups §4.1 (c) still defines the gap and `Λ = λ + ρ − 2ρ_c`, and the reading `Λ = λ + ρ_n − ρ_c` with AutomorphicFormsOnReductiveGroups §2.4 now stands in the paragraph *In standard terms* of the same §4.1, so "of that section" still resolves; AutomorphicFormsOnReductiveGroups §2.4 on main states the lowest compact type `λ+ρ_n−ρ_c`. The changes of SecondMomentsOfPoincareSeries since `619b15a` are in its §3.3 remark on parities and its §4 route on `𝖴`; §3.1, §3.3 (Bessel functions of a type), §3.5, §3.6, §4.1, §4.3 and §4.10 as cited here are untouched. HolomorphicDiscreteSeriesOfUnitaryGroups 9.5 (b), restated since, is not cited by this roadmap.
- The pull request's text against this folder, sentence by sentence: "covers the 25 roadmaps of the family" (25 folders, this one among them); "No section of a proof layer is removed, renumbered or reordered, and no lettered statement of a proof layer is removed" (0 headings removed, the 8 layers keep ids and titles, 2.1 (a) keeps its letter); "No Lean declaration is removed or restated" (this folder's `Suggested.lean` is unchanged from `main`); the family index names this roadmap as one of the two without a comparison layer (its last layer is Layer 8, the supplement on discrete series); the pull request is a draft, as the description says. None is contradicted; what is left unstated is C01.
- Record against the merge base `c5393aa`: no layer, section or lettered statement removed, renumbered or retitled.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is nothing to `#check` and nothing to probe for padding.
- Automatic checks: all passed at this head.
- The seeded sample falls in no changed passage; the downstream-use check belongs to a full review and was not run.

Overlap check: read HolomorphicDiscreteSeriesOfUnitaryGroups, RemainingAndMainTermsOfSecondMoments, SecondMomentsOfPoincareSeries and SiegelWeilAndRallisFormulasOnUnitaryGroups; shared objects and owners as in the previous review: the Bessel subgroup `𝖴H` and `σ`, SecondMomentsOfPoincareSeries §3.1 and HolomorphicDiscreteSeriesOfUnitaryGroups §§2.1–2.3; Eichler elements and Heisenberg measures, HolomorphicDiscreteSeriesOfUnitaryGroups §§2.3, 3.5; place data, the Bessel vector and scaled orbital integrals, owned here. No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; the folder has no changed passage since `619b15a`, so 0 passages compared with 0 sources this round; largest share `[ShortProof]`, the 31 pointer lines of the 31 sections, and its text could not be read; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the local estimates behind the spanning theorem of the ShortGRH route to GRH for Dirichlet L-functions (`[ShortProof]`, unpublished). The change places the frame and the period of 8.6 in Gan–Gross–Prasad's Bessel data; Layer 8 adapts Nelson–Venkatesh (2021) and He (2017). Rests on the README's Summary and Origin lines.

## Not verifiable

- The `[ShortProof]` pointers of the sampled sections (files under `New/Spanning/Frames` and `New/Appendix/DiscreteSeries` at commit `72fead1`): the sources service has no licence class for the host of the repository and no copy is held locally. Nothing in the folder changed since the previous review.
- The published works of the Origin lines (Knapp, Helgason, Jacquet–Ye, Weil, Nelson–Venkatesh, He, Sun) are cited without locators and were not read.
- The description's count of the umbrella's items and roadmaps ("3,233 items in 172 roadmaps") was not recomputed; it is not a statement about this folder.

## Source issues

- none

## For the human reviewers

- Not tested: `[ShortProof]`, the source with the largest share of the locators (every section's pointer line; References, README line 1724), could not be opened: the sources service has no licence class for its host. Wording and arrangement were not compared with it.
