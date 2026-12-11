# Review of AdicSpacesPartII (pull request #5304 at be66b89)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `1afd819`, whose review had no finding, so this round read the pull request's title and description against the head and re-checked the citations of this roadmap in the sibling folders that did change. The description's statements about AdicSpacesPartII (the four new units and their consumers, the four declarations against it that stay open and why, the library names, the merge order of the folder) all agree with the head. Accepted; five small corrections (four carried over unchanged from the previous review, one on a sentence of the description about another folder) and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — R0.22's route for (ii) uses a topologically nilpotent unit near `y`, and its *Needs:* line names nothing that gives one

Unchanged from the previous review. The sketch (line 8156) makes the residue-field map continuous because both valuation topologies are "defined by the powers of a topologically nilpotent unit near `y` (R0.21 (iii))". R0.21 takes such a section as a hypothesis, and R0.11 defines an analytic adic space pointwise, so an implementer has to pass from analytic points to an open Tate affinoid neighbourhood unaided. At the pin this is `TauCeti.AdicSpace.IsAnalytic` (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyTate.lean`). Add it to the *Needs:* line (line 8167) and say in the sketch that `ϖ` is a topologically nilpotent unit of an open Tate affinoid neighbourhood of `y`, carried to `x` by R0.21 (v).

## C02 — The consumer paragraph omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

Unchanged from the previous review, and still so at this head: the paragraph of `## Downstream consumers` (line 11020) says of EtaleHomotopyTypes that "its §§0.1, 3.0a, 3.1 and 6.2 use R0.19.12", while the *Needs:* line of EtaleHomotopyTypes §6.3 (line 843 of its README) cites AdicSpacesPartII §R0.19.12 too. Read "§§0.1, 3.0a, 3.1, 6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` as names of this roadmap, though the pinned Tau Ceti has them

Unchanged from the previous review. R0.19.9 (line 7505) says its suggested names lie in `TauCetiRoadmap.AdicSpacesPartII`, while R0.19.11 and R0.19.12 identify the carrier with `TauCeti.Pro` (`TauCeti/CategoryTheory/Pro/Basic.lean`, `TauCeti/CategoryTheory/Pro/Hom.lean`). A separate pull request could add an *In Tau Ceti:* line naming them in R0.19.9; the statements stay.

## C04 — Untouched text: most `example`s of `Suggested.lean` are admitted

Unchanged from the previous review. 87 of the 96 `example`s are stated with `sorry` (the first at lines 112–118), so they test nothing beyond the README Checks they mirror. A separate pull request could prove those that close quickly and leave the others to the README Checks.

## C05 — The description's sentence on the Lean files changed leaves out StableReductionPartII's `Suggested.lean`

This concerns another folder of the same pull request and is noted here because the sentence reads as a complete list. The description says the change touches, besides the READMEs, "one sentence of the module docstring of DeligneWeightsAndPurityPartII's `Suggested.lean`, and in that of HabiroCohomologyFoundations the word "conditional"". Against `main` the head changes three Lean files: those two and `TauCetiRoadmap/StableReductionPartII/Suggested.lean` (5 insertions, 8 deletions). Add a clause saying what changed there. For AdicSpacesPartII itself the description is right: no Lean declaration is added, removed or restated.

## N01 — The new units write proposed Lean names in code font

Unchanged. R0.22 labels `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` as suggested names and its sketch cites `IsFinite.quasiCompact` and `IsFinite.quasiFinite` as if declared; none is in `Suggested.lean`. In the sketch, "finite morphisms are quasi-compact and, when locally of weakly finite type, quasi-finite (R0.13)" says the same in prose. Likewise for the suggested names of R0.19.11, R0.19.12 and R0.21.

## N02 — Untouched text: three links under "From the analytic suppliers" (lines 11277–11279) are pinned to commits

Link each README by its path on main, or name the roadmap.

## N03 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` by `Classical.choose` (line 189) and has a `letI` in the statement of `IsAdicRing.adicCompletion` (line 202)

Taking the ideal as an argument, and a named instance in place of the `letI`, would state both more cleanly.

## Previous findings

- none — the review of `1afd819` had no finding (no R01); its four small corrections and three format notes concern text that did not change and are written again above as C01–C04 and N01–N03.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| R0.21 (ii), (iv), as DiamondsAndVStacksPartII D7.2's new sketch uses it | `g ∈ 𝔪_x`, `ϖ = p`; `Spa(ℚ_p, ℤ_p)`, `n = 2` | `v_x(g/pⁿ) = 0 ≤ 1` so `g ∈ pⁿO⁺`; both quotients `ℤ/p²`; statement is for `n ≥ 1` | true; D7.2's use ("locally affinoid pre-adic space", kernel in `pⁿO⁺`) matches R0.21's hypotheses |
| R0.22 (i), (iii), as D7.1 and the consumer's control cite it | unramified quadratic extension of `ℚ_p`; identity | degree `2 ≠ 1`, one prolongation, `B` local so `k(x)⁺^∧ = B`; identity: `ι` bijective, rings equal | true; agrees with the consumer's line "degree 2, not equality" |
| R0.7 existence, against the description's "one factor locally of weakly finite type" | cases (a), (b) | (a) `f` locally of finite type ⇒ locally of weakly finite type; (b) `f` locally of weakly finite type, `g` adic | description's sentence true |
| R0.22 *Needs:*, against "cites Tau Ceti's `ValuationSubring.extensionEquivMaximalSpectrum` and no further roadmap" | the *Needs:* line | items: R0.11, R0.13, R0.14, R0.21 and five Tau Ceti names; declaration in `TauCeti/RingTheory/Valuation/Integral/Prufer.lean` | true |

The rows for the untouched statements stand as in the previous review, of `1afd819`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DiamondsAndVStacksPartII D7.2 (sketch changed since `1afd819`) | AdicSpacesPartII R0.21 | this head | yes: locally affinoid pre-adic spaces, `𝔪_x ⊆ ϖⁿO⁺`, quotient comparison | |
| DiamondsAndVStacksPartII D7.1 | AdicSpacesPartII R0.22, R0.13 | this head | yes | |
| EtaleHomotopyTypes §1.4 (*Needs:* changed since `1afd819`) | AdicSpacesPartII §R0.19.9 | this head | yes: the Pro category and its Hom formula | token dropped as the description says |
| EtaleHomotopyTypes §§0.1, 1.2, 3.0a, 3.1, 6.2, 6.3 | AdicSpacesPartII §R0.19.11, §R0.19.12 | this head | yes | §6.3 is missing from the consumer paragraph (C02) |

- The change: 0 lines in the folder since `1afd819`; against `main` 275 insertions, 0 deletions, four headings added, no layer or item removed or retitled, no Lean declaration changed.
- The pull request's text, read whole (the live body, about 34,500 characters): the title's 35 = 32 citations + 3 stated in consumers; the table's 46 units in 17 suppliers recounted (4+9+4+5+6+3+1+2+1+1+1+1+2+3+1+1+1); 37 README files and 3 Lean files changed against `main` (C05); the row for this roadmap, the four open declarations against it (tokens found in DiamondsAndVStacksPartII, EtaleHomotopyTypes, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower at this head) and the folder's merge order agree with the head.
- Library declarations opened at the pin: `ValuationSubring.extensionEquivMaximalSpectrum` and `isCenteredAt_extensionEquivMaximalSpectrum` (`TauCeti/RingTheory/Valuation/Integral/Prufer.lean`); `TauCeti.Pro.levelArrowIso`, `TauCeti.Pro.exists_nonempty_iso_comp_lim` (`TauCeti/CategoryTheory/Pro/LevelRepresentation.lean`, single morphisms and composable chains, as the description says); `TauCeti/CategoryTheory/Pro/Reindex.lean`; `TauCeti/CategoryTheory/Filtered/CofiniteDirected.lean`.
- Cross-roadmap citations resolved: 10 (table above).
- Source locators: none in changed passages; no target of the seeded sample lies in them.
- Automatic checks: the dependency check prints `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; `Suggested.lean` elaborates with exit 0, 158 `sorry` warnings and no other message. What the scanners flagged (commit-pinned links, admitted examples, `Classical.choose` and `letI`, two proposed names in code font) is real and is N02, C04, N03 and N01.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks; shared: the stalk of `O⁺` modulo `ϖ`, of which PerfectoidSpaces P4.5 states the perfectoid case `n = 1` and R0.21, which names it, owns the general statement; nothing else shared. No open pull request conflicts inside this folder, drops an id it cites or adds one of its four new ids; the description gives the folder's order against the other pull requests that change it.
- Source independence: changed passages only; the folder has no changed passage this round, so 0 passages compared; as in the previous review, largest share Huber96 (268 mentions), not readable; contents not compared (no layer added, removed or reordered).
- Research link: R0.21 and R0.22 supply the stalk and residue-field steps of the universal-homeomorphism argument of Scholze–Weinstein (Berkeley Lectures, 2020, §10.2) through DiamondsAndVStacksPartII D7.1–D7.2; R0.19.11–12 serve étale homotopy types through EtaleHomotopyTypes. Rests on the README's consumer paragraph and those roadmaps' locators.

## Not verifiable

- Huber96 (no open copy): (1.4.4) p. 61 and Lem. 1.5.2 p. 66, behind the untouched R0.13 and R0.14 on which R0.22 (i) rests; the README's reference list records the book as not freely available, and no other host was tried.

## Source issues

- none

## For the human reviewers

- none
