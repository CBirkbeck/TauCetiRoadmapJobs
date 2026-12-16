# Review of AdicSpacesPartII (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `711d69a`: the folder is identical to the one the previous review accepted, so this round read the pull request's title and description, which now count 62 sections, against the head. Every sentence of the quoted description that bears on this folder agrees with it: the roadmap is on `main` and is revised, it gains the one section R1.10 with its bookkeeping lines, and no heading, layer or Lean declaration is removed. Accepted with no finding; five small corrections (one new: a conflict in the reference list with another open pull request, with no stated order) and five format notes, none blocking. Left for a human: Jantzen's book, the one source R1.10 cites, has no open copy.

## C01 — Untouched text: R0.22's route for (ii) uses a topologically nilpotent unit near `y`, and its *Needs:* line names nothing that provides one

The sketch (line 8166) makes the residue-field map continuous because both valuation topologies are defined by the powers of a topologically nilpotent unit near `y`. Nothing it cites passes from an analytic point to an open Tate affinoid neighbourhood. A separate pull request could add Tau Ceti `TauCeti.AdicSpace.IsAnalytic` to the *Needs:* line and say that `ϖ` is a topologically nilpotent unit of such a neighbourhood, carried to `x` by R0.21 (v).

## C02 — Untouched text: the consumer paragraph omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

The paragraph at lines 11154–11157 lists the sections of EtaleHomotopyTypes that use R0.19.12 and stops at §6.2. The *Needs:* line of EtaleHomotopyTypes §6.3 cites AdicSpacesPartII §R0.19.12 as well. The list would end "6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` as names of this roadmap, though the pinned Tau Ceti has the carrier

Line 7515 places these suggested names in `TauCetiRoadmap.AdicSpacesPartII`, while R0.19.11–12 identify the carrier with `TauCeti.Pro` (`TauCeti/CategoryTheory/Pro/Basic.lean`). A separate pull request could add an *In Tau Ceti:* line to R0.19.9; the statements stay.

## C04 — Untouched text: 87 of the 96 `example`s of `Suggested.lean` are admitted with `sorry`

An admitted example tests nothing beyond the README Check it mirrors (the first are at lines 112–118). A separate pull request could prove those that close quickly and leave the rest to the README Checks.

## C05 — This pull request and the open pull request #4629 both append an entry at the end of this roadmap's References, and the quoted description states no order between them

Whichever merges second meets a conflict in `TauCetiRoadmap/AdicSpacesPartII/README.md`. A trial merge of the two heads conflicts in this file at one place only: after the last reference, this head adds the entry `[Jantzen]` (for R1.10) and the head of #4629 adds `[LOU17]` (for its new R0.23). The two changes touch no common section or id (R1.10 here, R0.23 there). A sentence in the description would settle it, for example: "#4629 also appends a reference to AdicSpacesPartII; the second of the two to merge is rebased on the first and keeps both entries." (The same trial merge conflicts in `TauCetiRoadmap/PadicHodgeTheory/README.md`, which that folder's review covers.)

## N01 — The last paragraph of R1.10 writes seven proposed declarations in code font without calling them suggested names

At lines 10761–10765, `AdicSpace.lieAlgebra G`, `AdicSpace.lieAlgebra.map`, `.bracket_spec`, `.derivationEquiv`, `.adjoint`, `.analytificationEquiv` and `.baseChangeEquiv` read as declarations; none is in `Suggested.lean` or the pinned libraries. R0.22 labels its own "suggested names"; the same two words here would mark these as proposals.

## N02 — The R1.10 row of the supplier table (line 11334) gives library line numbers after the file names

The numbers (`DualNumber.lean:46`, `Lie/Basic.lean:62,74`, `Affinoid/Basic.lean:690`, `Points.lean:36` and the rest) drift at the next bump of the pins. The file names alone suffice.

## N03 — Untouched text: three links under "From the analytic suppliers" (lines 11414–11416) are pinned to commits

Each could link the README by its path on `main`, or name the roadmap.

## N04 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` by `Classical.choose` (line 189) and has a `letI` in the statement of `IsAdicRing.adicCompletion` (line 202)

Taking the ideal as an argument, and a named instance in place of the `letI`, would state both more cleanly.

## N05 — Untouched text: R0.22's sketch cites `IsFinite.quasiCompact` and `IsFinite.quasiFinite` (lines 8160–8163) as if declared

Neither is in `Suggested.lean`. "Finite morphisms are quasi-compact and, when locally of weakly finite type, quasi-finite (R0.13)" says the same in prose.

## Previous findings

- none: the previous report (of `711d69a`) had no finding. Its remarks C01–C04 and N01–N05 concern text this head leaves as it was (the folder's diff since `711d69a` is empty) and are written again above.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Title and first sentence: 62 sections in seventeen roadmaps | rows of the description's table | 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62 in 17 rows | true |
| Description: 38 definition sections in twelve roadmaps, 24 in eight | the table split by the first paragraph | 24 = 9+1+2+3+2+3+3+1 (8 roadmaps); 38 = 5+1+5+6+2+1+4+5+5+2+1+1 (12 roadmaps); 12+8−3 shared = 17 | true |
| Description: AbelianSchemesAndArithmeticModuli gains 14 sections, A7.1–A7.9 among them | headings its README adds against `origin/main` | 17 headings added, 0 removed: 14 sections, the Layer A7 heading, its Examples and Dependencies | true |
| Description: AdicSpacesPartII gains R1.10 and bookkeeping only | folder diff against the merge base `c50442c` | 135 insertions, 6 deletions; 1 heading added (line 10685), 0 removed; 0 Lean declarations changed; 0 layers removed or retitled | true |
| Description: each new section has a *Needs:* line and checks | R1.10 at the head | *Needs:* at line 10767; Checks from line 10777 (computation, degenerate case and more); the supplier row at line 11334 names it | true |
| R1.10 bracket (the statement the description names) | `GL₂`, `x̃ = 1+εE₁₂`, `ỹ = 1+ε′E₂₁` | `x̃ỹx̃⁻¹ỹ⁻¹ = 1 + εε′(E₁₂E₂₁ − E₂₁E₁₂) = 1 + εε′·diag(1,−1)`; the inverse commutator gives `diag(−1,1)`; `det(1+εX) = 1+ε·tr X` | true; agrees with the Check |
| Order against #4629 (C05) | trial merge of the two heads | 1 conflict hunk in this README: `[Jantzen]` against `[LOU17]` at the end of References; headings added: R1.10 here, R0.23 there | conflict; no order stated |

The rows of the previous review for the untouched statements stand as in that review, of `711d69a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `711d69a`) R1.10, rechecked | RigidAnalyticGeometry §1.1 | this head, unchanged since `711d69a` | yes, as the earlier reviews record | |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory scope (this pull request) | AdicSpacesPartII §R1.10 | this head, heading at line 10685 | yes | consumer; the only citation of R1.10 from another folder |

- **The change.** `git diff 711d69a 559db08` over the folder is empty; 8 files in 6 other folders of the pull request changed, none of whose changed lines cites AdicSpacesPartII; the listing of changes outside the folders the pull request owns is empty.
- **Description against the head.** 6 claims bearing on this folder checked (table above); none contradicted, no change of the folder left unstated. The description as quoted is cut near its end; what follows the cut was not read.
- **The record.** README at the merge base against the head: one heading added, none removed, retitled or renumbered; no layer lacking.
- **Citations resolved:** 2 rechecked at this head (table above).
- **Automatic checks.** Dependency check: `depcheck: 34 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with exit 0, 158 `sorry` warnings and no other message. The scanner hits all lie in untouched text (C04, N03, N04).
- **Sources.** The diff since `711d69a` is empty, so none of the 15 seeded targets falls in changed text and no locator was reopened.
- **Overlap check:** read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks (as in the previous reviews; the folder is unchanged); nothing shared. Of the three other open pull requests that change this folder, two merge cleanly and #4629 conflicts in the reference list (C05); no id cited here is dropped, and this pull request drops none.
- **Source independence:** changed passages only; 0 passages compared with 0 sources, the folder being unchanged since `711d69a`; largest share of the README's locators is Huber96 (not readable); contents not compared, no layer being added, removed or reordered.
- **Research link:** the roadmap builds Huber's foundations of adic spaces (Huber 1994, 1996), which Scholze–Weinstein's Berkeley lectures (2020) build on; R1.10 supplies the Lie algebra of an analytic group that FiniteFlatGroupsAndIntegralPadicHodgeTheory's scope assigns here. Rests on the README's overview and consumers paragraph.

## Not verifiable

- Jantzen, *Representations of Algebraic Groups* (AMS, 2003), Part I, 7.1 (pp. 95–96), 7.7 (pp. 100–101), 7.9 (p. 102), cited in R1.10 (ii)–(iii): no legal copy was found by the earlier reviews, and the text is unchanged.
- The end of the pull request's description, beyond the point where the quoted copy is cut; whether it states an order against #4629 there could not be read.

Automatic checks set aside as false positives: the two names `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` were reported as undeclared names presented as this roadmap's declarations, but R0.22 introduces both with the words "suggested names", so they are marked as proposals.

## Source issues

- none

## For the human reviewers

- Not tested: the only source the pull request's change to this folder cites, Jantzen 2003 (R1.10, three locators), has no open copy, so R1.10's wording and the three locators were not compared with it.
