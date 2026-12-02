# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `14d8d67`, so this round read the pull request's title and description, which have since gained the bullet on 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups, against this head. Every sentence of the description that I could test holds, and the new openness hypothesis agrees with this roadmap, whose Layers 3 to 6 assume an open image throughout. The folder is accepted with no finding; there is one small correction (the family index keeps, on a line this pull request changes, the wording the description says it corrected in a Summary) and two format notes carried over, none blocking. Three facts are left for the human reviewers.

## C01 — The family index still says the chain is applied to "the Poincaré series" of a source form, the wording the description says was corrected

The description says that in the Summary of CompositeThetaLiftsAndShortForms the chain of lifts is now applied to the image of a ramified source form under the Poincaré map, the orthogonal projection of a Poincaré series to the forms of principal level, and that "the sentence said 'the Poincaré series' of the source form". The family index, `TauCetiRoadmap/ShortGRH/README.md` lines 134–135, which this pull request rewrites for the name ("The chain identity says that the chain `Θ_ϑ` applied to the Poincaré series of a ramified source form is a nonzero constant …"), keeps the wording that was replaced there. ThetaLiftChainsAndTheSeesawIdentity states the identity for the projected series (its Summary, line 54, and the standard-terms paragraph of 3.20, lines 1777–1782).

Either the index sentence would follow ("applied to the projection to the forms of principal level of the Poincaré series of a ramified source form"), or the description would say that the index keeps the short form. Nothing in this folder depends on it.

## N01 — The opening overview uses "value-field modules" with no gloss

Line 29 of `README.md` ends "The proof uses value-field modules over Kummer charts." The term is the route's and is defined only in 3.3a and in CrystallineRepresentationsAndKisinModules §5.6. A clause would place it for a reader of the overview, for example "(modules of periods on which every form takes values in the value field of the chart; they play the part of Breuil–Kisin modules and are not identified with them)".

## N02 — Untouched text: the *Origin* lines of 4.4 and 6.1 name Bloch and Kato (1990) with no locator

In `README.md`, 4.4 (line 1174), 6.1 (line 1521) and the References entry (line 1852). Giving the section or page each *Origin* line draws on would let a reader find it. For a separate pull request.

## Previous findings

- The previous review, of `14d8d67`, had no finding (no R item) and no small correction.
- N01 and N02 of that review — not repaired, the folder being unchanged; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Description: 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups now claims potential crystallinity only for open image; "the sentence made the claim for every `Γ`, the trivial group included" | `Γ = 1` | image `{1}`, not open in `G_{ℚ_p}`; fixed field `ℚ̄_p`, infinite over `ℚ_p`: not a group over `G_p` (supplier Conventions, line 61), so §3.1 and §7.2 (g) do not apply | true; head line reads "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice in a class is potentially crystalline" |
| This README against that hypothesis: lattices of a class used as potentially crystalline (3.1 line 612; 4.4 (b) line 1187; 4.7 line 1288) | the standing hypothesis of each | line 606: `j` of open image for all of Layer 3; lines 1182, 1187, 1281: open embedding or open image | consistent; no statement here uses the claim for non-open image |
| 3.3a, lines 767–773 and 780–785: `𝒩(L)` consists "like the value-field module" of elements with all forms valued in `𝒦₀`, and contains it | `r` = the empty product `1` | with `r = 1` the conditions of `𝒩_A(L)` are those of `N_A(L)` (lines 903–904); both then ask `μ(x) ∈ 𝒦₀` | true: `N(L) ⊆ 𝒩(L)` |
| Description: "five passages that it corrects (the last five bullets below)" | the bullets of "What changes" | 11 bullets; the last five: Composite Summary, Determinants 5.9, Norms docstring, Idelic docstring with 10.1 (1), Idelic 5.1 (2) | true |
| Description: "Fifteen section headings are retitled, and so is the title" | added and removed heading lines of the family diff | 15 added and 15 removed at `##` or deeper; the title in the README and in `Suggested.lean` | true |
| Description: "The family index follows in four places" | diff of the index against the merge base | seesaw → chain identity at lines 134–135 and 277; title at 362; "value-field modules" at 365 = 4 | true (see C01 for line 135) |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | diff of every `Suggested.lean` of the family | 5 files; changed lines 4–46, 43–46, 29–30, 24, 36, each before the closing `-/` (lines 47, 47, 36, 29, 42) | true |
| Description: oddness only for `e > 0`; 10.1 (1) gains the sentence on `Sha_0` | Idelic docstring lines 43–46; 10.1 (1) | docstring: "and, for `e > 0`, odd under complex conjugation"; 10.1 (1): "`Sha_0(O, ν)` contains the homomorphisms with `z(g^c) = z(g)` as well" | true |
| Description: the supplier calls none of its objects a Kisin module; scope leaves Breuil–Kisin modules to FiniteFlatGroupsAndIntegralPadicHodgeTheory | every "Kisin" in the supplier's README | all occurrences are Breuil–Kisin objects of the literature, [ShortProof] names or references; §5.6 lines 1314–1320; scope lines 2095–2096 | true |
| Description: `umbrellas/GRH-targets.md` prints the former titles | that file at the head | 3 lines read "Kisin modules" (lines 2342, 2344, 2345) | true |
| Description: change to this folder is names only apart from the sentences at the definitions | folder diff against the merge base | 41 lines, 8 passages: 7 exchange the name, the paragraph of 3.3a is rewritten; 0 headings, 0 Lean declarations, 0 layers changed | true |

The rows of the earlier reviews for the statements of this folder stand as in the previous review, of `14d8d67`: no statement changed.

- Folder diff since `14d8d67`: 0 lines. Folder diff against the merge base: 41 lines in `README.md`, 0 in `Suggested.lean`; no layer or heading removed, retitled or added.
- Source locators checked against the text: 0 new (the seeded sample falls in untouched text; no changed passage flags a locator as unverified).
- Cross-roadmap citations resolved at this head: CrystallineRepresentationsAndKisinModules Conventions (line 61), §3.1 (lines 575–612), §5.6 (lines 1310–1320), §7.2 (g) (line 1782); IdelicReciprocityCountsAndCyclotomicClassGroups 5.1 and 10.1; ThetaLiftChainsAndTheSeesawIdentity Summary and 3.20.
- Library declarations opened: none; `Suggested.lean` declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Dependency check: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. Automatic checks: all passed on this head.
- No file changes outside the ShortGRH folders named as the pull request's own and the family index (the diff against main outside them is empty).
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies, CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews (no change in this folder since); the value-field module `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here, the localised module `𝒩(L)` is owned here (3.3a); nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; none changed since `14d8d67`, so 0 new passages compared; the earlier comparison stands (8 passages with 2 sources, none shared; largest share [ShortProof], 45 of about 50 locators); no layer added, removed or reordered, so contents not compared.

Research link: Layers 2–5 bound twisted Selmer groups for the Ribet-type argument of CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results named: Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006), Caraiani–Emerton–Gee–Savitt (2022) §3.1. Rests on the README.

## Not verifiable

- The description's first sentence, on what an earlier pull request added in 22 roadmaps, and its count of the GRH target list (102 areas, 149 roadmaps, 2,705 items): not recomputed; neither bears on this folder.
- The description's account of how the change was checked (two readers, two corrections): a statement about process, not testable against the head.
- The description's bullet on DeterminantsOfThetaLiftChains 5.9: the paragraph was not read against WeilRepresentationsOnBanachSpacesOfData 7.4 (c) in this review; it does not bear on this folder.
- Bloch–Kato (1990), named without locator in 4.4 and 6.1: not opened. No changed text rests on it.

## Source issues

- none

## For the human reviewers

- Scope: about 45 of 50 source locators point to [ShortProof], an unrefereed Lean repository at a pinned commit (References, line 1847); most *Origin* lines read "particular to this proof".
- Naming: the description leaves the folder name CrystallineRepresentationsAndKisinModules for reviewers to decide; its title no longer mentions Kisin modules. This README cites the folder name 31 times.
- Not tested: [ShortProof] has the largest share of locators; one of its files was read in an earlier review. Wording and arrangement were not compared with the rest.
