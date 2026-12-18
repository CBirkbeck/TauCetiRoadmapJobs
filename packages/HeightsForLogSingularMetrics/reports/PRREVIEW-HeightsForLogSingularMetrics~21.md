# Review of HeightsForLogSingularMetrics (pull request #6707 at 5004c1e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeightsForLogSingularMetrics/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `d76762b`, which this round spends on the pull request's title and description. Every sentence of the description that bears on this folder holds at this head: the one change is the Maillot entry in References, no section is added, renumbered or relabelled, and the entry is word for word the one #3027 carries. There is one small correction, to the description's list of the other parts of #3027, and no format note. Two facts are left to the human reviewers, as before.

## C01 — The description's list of the other parts of #3027 omits #6706 and does not say that #6696 has merged

A reader who uses the opening sentence to find the sibling parts misses one of them. The sentence reads "other parts so far: #6696, #6701, #6704". The repository has four other pull requests titled "(part of #3027)": #6696, which is merged, and #6701, #6704 and #6706 ("Complex geometry, Arakelov geometry and algebraic moduli: 45 sections in eight roadmaps"), which are open. The text that would be right: "other parts: #6696 (merged), #6701, #6704, #6706". Nothing in this folder depends on it, and #6706 changes none of the folders this pull request changes.

## Previous findings

- None to repair: the review of `d76762b` had no finding, small correction or format note, and the folder has not changed since.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 14.2 Check, `N = 3` (the statement the changed References entry supports): `ĥ_{Fl}(ℓ_λ⁴) = ½·b(a−b)(10a²+ab−b²)`, `41/2` at `λ = (2,1,0)` | `Fl₃ = div(Σx_iy_i) ⊂ ℙ²×ℙ²`, `h(ℙ²) = 5/4`; `E log‖s‖ = ∫₀¹(1−t)log t dt = −3/4`; `ℓ = h₁ + h₂` | `h₁³h₂ = h₁h₂³ = 5/4`, `h₁²h₂² = 5/2 − 3/4 = 7/4`; `4·5/4 + 6·7/4 + 4·5/4 = 41/2`; formula: `½·1·1·(40+2−1) = 41/2` | holds |
| Description: "No section is added, renumbered or relabelled" (this folder) | headings and Lean declarations, merge base `2eed295` against head | 0 headings removed, 0 added; 0 declarations removed, added or restated; 1 line changed (References) | holds |
| Description: the Maillot bullet | the changed line at head | old: Mém. SMF 80 (2000), toric varieties; new: *Un calcul de Schubert arithmétique*, Duke Math. J. 80 (1995), "background for 14.2" | holds |
| Description: "The wording of each correction is carried unchanged from #3027" (this folder) | the entry at the head of #3027 (`5181fd7`) | identical line, 0 words differ | holds |
| Description: "The three `Suggested.lean` files that change" | files changed against the merge base | 16 files, 3 of them `Suggested.lean` (BernoulliBoundsForClassGroupEigenspaces, CongruenceModulesOfThetaLifts, DiscreteSeriesCoefficientsAndAutomorphicMetrics) | holds |
| Description: "the five corrected `*Needs:*` lines" | the listed lines against the diff | D2.7, 5.7c, 6.12, 6.2c, 10.1: five | holds |

The rows of the previous review for untouched statements stand as in the previous review, of `d76762b`. No section changed since then, so there is no new supplier citation to tabulate; the four citations of 14.2 stand as resolved there.

- Folder: `git diff d76762b HEAD` on the folder is empty; the folder's change against the merge base is the one References line.
- Description against #3027 for the other folders, line by line: every added line of this pull request is either verbatim at the head of #3027 or lies on a line the description names as differing (D2.7, 6.12, the routes of 10.1–10.2 and the *Needs:* line of 10.1, the CongruenceModulesOfThetaLifts docstring), or on a line where #3027 carries a further change of its own beside the same correction (five lines: BernoulliBoundsForClassGroupEigenspaces, LocalFactorsOfTwistsAndTypes twice, RiemannHypothesisStatementsAndConsequences, SeesawForThetaChains).
- Changes outside the folder: all 15 other changed files lie in the pull request's own folders; none in the family's index and none elsewhere.
- Sources: venues read from the texts' own title pages: Zhang, J. Amer. Math. Soc. 8 no. 1 (1995); Roy–Thunder, J. reine angew. Math. 476 (1996), 1–26; Moret-Bailly, Compositio Math. 75 no. 2 (1990), 203–217; Bost, Séminaire Bourbaki, Astérisque 237 (1996). No locator changed, so none was rechecked.
- Seeded sample: 0.4, 4.3a, 4.3b, 14.1, 14.2 and 16.1 are untouched since `d76762b`; 14.2 is the first row above.
- Automatic checks: the worker's checks all passed. My own run reports only the 15 files of the pull request's other folders (set aside below).
- Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and nothing to probe. The head merges into `main` (1089c02) without conflict.

Overlap check: read ChowFormsAndHeightsOfSubvarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties as the previous review did; nothing shared by the change. #3027 also changes this README and carries the same Maillot entry; the description states that whichever of the two merges second is rebased on the first.

Source independence: changed passages only; no passage changed since `d76762b`, so none was compared; the one line the pull request changes is a bibliographic entry, compared in the previous review with Tamvakis's entry [Ma] (shared: only the title, journal, volume and year); largest share [FormalProof], 49 file locators of about 74; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 0 and 4 extend the arithmetic intersection and volume theory of Gillet–Soulé (1990), Zhang (1995) and Moriwaki (2009) to log-log singular metrics; 14.2 continues the heights of Grassmannians and flag varieties of Maillot (1995) and Tamvakis (1999); 16.1 sharpens Bost (1996). Rests on the README's overview and References and on Tamvakis's §1.

Scope: mainstream mathematics — adds no section or target; it corrects a References entry to Maillot, Duke Math. J. 80 (1995). Zhang (J. Amer. Math. Soc. 8, 1995), Roy–Thunder (J. reine angew. Math. 476, 1996), Moret-Bailly (Compositio Math. 75, 1990): venues read from title pages. No cited author is the pull request author.

## Not verifiable

- Maillot (1995) itself: Duke Math. J. is not open. Its data were checked in the previous review against the Crossref record and Tamvakis's bibliography; nothing about it changed since.
- "#3027 stays open and is unchanged": #3027 is open; whether its content has changed since this part was split off was not checked.

Automatic checks set aside as false positives: my own run of the checks reported the 15 files that the pull request changes in its other roadmap folders as changes outside this folder; each of those folders is the pull request's own.

## Source issues

- none

## For the human reviewers

- Not tested: [FormalProof], the public Lean repository of the announced proof, has the largest share of the locators (49 file locators against about 25 into published sources). This round compared no passage with it; the arrangement was not compared.
- Scope fact: the roadmap's purpose is stated through [Announcement] (Alpöge, 20 November 2026) and [FormalProof], neither of them refereed. Its layers rest on refereed sources cited in References (Gillet–Soulé 1990, Zhang 1995, Moriwaki 2009, Bost 1996).
