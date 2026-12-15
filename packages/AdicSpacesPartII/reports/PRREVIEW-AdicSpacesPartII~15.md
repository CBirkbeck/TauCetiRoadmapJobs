# Review of AdicSpacesPartII (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `17bb72a`: the folder is identical to the one the previous review accepted, so this round read the pull request's title and description against the head. Every sentence of the description that bears on this folder agrees with it: the roadmap is on `main` and is revised, it gains the one section R1.10 with its bookkeeping lines, and no heading, layer or Lean declaration is removed. Accepted with no finding; the four small corrections and five format notes of the previous review stand unchanged, none blocking. Left for a human: Jantzen's book, the one source R1.10 cites, has no open copy.

## C01 — Untouched text: R0.22's route for (ii) uses a topologically nilpotent unit near `y`, and its *Needs:* line names nothing that provides one

The sketch (line 8166) makes the residue-field map continuous because both valuation topologies are defined by the powers of a topologically nilpotent unit near `y`. Nothing it cites passes from an analytic point to an open Tate affinoid neighbourhood. A separate pull request could add Tau Ceti `TauCeti.AdicSpace.IsAnalytic` to the *Needs:* line and say that `ϖ` is a topologically nilpotent unit of such a neighbourhood, carried to `x` by R0.21 (v).

## C02 — Untouched text: the consumer paragraph omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

The paragraph at lines 11154–11157 lists the sections of EtaleHomotopyTypes that use R0.19.12 and stops at §6.2. The *Needs:* line of EtaleHomotopyTypes §6.3 (line 843 of its README) cites AdicSpacesPartII §R0.19.12 as well. The list would end "6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` as names of this roadmap, though the pinned Tau Ceti has the carrier

Line 7515 places these suggested names in `TauCetiRoadmap.AdicSpacesPartII`, while R0.19.11–12 identify the carrier with `TauCeti.Pro` (`TauCeti/CategoryTheory/Pro/Basic.lean`). A separate pull request could add an *In Tau Ceti:* line to R0.19.9; the statements stay.

## C04 — Untouched text: 87 of the 96 `example`s of `Suggested.lean` are admitted with `sorry`

An admitted example tests nothing beyond the README Check it mirrors (the first are at lines 112–118). A separate pull request could prove those that close quickly and leave the rest to the README Checks.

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

- none: the previous report (of `17bb72a`) had no finding. Its remarks C01–C04 and N01–N05 concern text this head leaves as it was (the folder's diff since `17bb72a` is empty) and are written again above.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Title and first sentence: 57 sections in seventeen roadmaps | rows of the description's table | 5+1+5+6+2+1+4+5+5+3+3+3+6+3+3+1+1 = 57 in 17 rows | true |
| Description: 38 definition sections in twelve roadmaps, 19 in seven | the table split by the first paragraph | 19 = 1+2+3+6+3+3+1 (7 roadmaps); 38 = 5+1+5+6+2+1+4+5+5+2+1+1 (12 roadmaps); 12+7−2 shared = 17 | true |
| Description: AdicSpacesPartII gains R1.10 and bookkeeping only | folder diff against the merge base `c50442c` | 135 insertions, 6 deletions; 1 heading added (line 10685), 0 removed; 0 Lean declarations changed; 0 layers removed or retitled | true |
| Description: each new section has a *Needs:* line and checks | R1.10 at the head | *Needs:* at line 10767; three Checks from line 10777; overview, layer introduction, scope bullet and supplier row name it | true |
| R1.10 bracket (the statement the description names) | `GL₂`, `x = 1+εE₁₂`, `y = 1+ε′E₂₁` | `xyx⁻¹y⁻¹ = 1 + εε′(E₁₂E₂₁ − E₂₁E₁₂) = 1 + εε′·diag(1,−1)`; the inverse commutator gives `diag(−1,1)` | true; agrees with the Check |
| Description (AdicSpacesPartIV paragraph): the square-zero lifting test and Tate-algebra elements are those this roadmap uses | both `Suggested.lean` files | this folder: section `InfinitesimalLifting` (lines 596–658), `restrictedMvPowerSeriesCompletion` (line 522); PartIV: `Pair.Hom.IsFormallyEtale`, same carrier | true |

The rows of the previous review for the untouched statements stand as in that review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `17bb72a`) R1.10, rechecked | RigidAnalyticGeometry §1.1, §§8.2–8.3 | this head, unchanged since `17bb72a` | yes, as the previous review records | |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory scope (this pull request; changed since `17bb72a`) | AdicSpacesPartII §R1.10 | this head, line 9738 of that README | yes | consumer |

- **The change.** `git diff 17bb72a 711d69a` over the folder is empty; 34 files in other folders of the pull request changed, none outside the folders the pull request owns (the listing of changes outside them is empty).
- **Description against the head.** 6 claims bearing on this folder checked (table above); none contradicted, no change of the folder left unstated. The description as quoted is cut near its end; what follows the cut was not read.
- **The record.** README at the merge base against the head: one heading added, none removed, retitled or renumbered; the six deleted lines are rewraps and one reworded clause of the layer introduction.
- **Citations resolved:** 2 rechecked at this head (table above); EtaleHomotopyTypes §6.3 reread for C02.
- **Automatic checks.** Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with exit 0, 158 `sorry` warnings and no other message. The scanner hits all lie in untouched text (C04, N03, N04).
- **Sources.** The diff since `17bb72a` is empty, so none of the 15 seeded targets falls in changed text and no locator was reopened.
- **Overlap check:** read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, ClassicalAdicEtaleCohomology, PerfectoidSpaces, DiamondsAndVStacks (as in the previous review; the folder is unchanged); nothing shared. The two other open pull requests that change this folder merge cleanly with this one; no id cited here is dropped, and this pull request drops none.
- **Source independence:** changed passages only; 0 passages compared with 0 sources, the folder being unchanged since `17bb72a`; largest share of the README's locators is Huber96 (not readable); contents not compared, no layer being added, removed or reordered.
- **Research link:** the roadmap builds Huber's foundations of adic spaces (Huber 1994, 1996), which Scholze–Weinstein's Berkeley lectures (2020) build on; R1.10 supplies the Lie algebra of an analytic group that FiniteFlatGroupsAndIntegralPadicHodgeTheory's scope assigns here. Rests on the README's overview and consumers paragraph.

## Not verifiable

- Jantzen, *Representations of Algebraic Groups* (AMS, 2003), Part I, 7.1 (pp. 95–96), 7.7 (pp. 100–101), 7.9 (p. 102), cited in R1.10 (ii)–(iii): no legal copy was found by the previous review, and the text is unchanged.
- The end of the pull request's description, beyond the point where the quoted copy is cut.

Automatic checks set aside as false positives: the two names `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` were reported as undeclared names presented as this roadmap's declarations, but R0.22 introduces both with the words "suggested names", so they are marked as proposals.

## Source issues

- none

## For the human reviewers

- Not tested: the only source the pull request's change to this folder cites, Jantzen 2003 (R1.10, three locators), has no open copy, so R1.10's wording and the three locators were not compared with it.
