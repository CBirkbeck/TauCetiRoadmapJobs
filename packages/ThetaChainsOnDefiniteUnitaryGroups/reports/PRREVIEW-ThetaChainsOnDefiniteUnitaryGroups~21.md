# Review of ThetaChainsOnDefiniteUnitaryGroups (pull request #6707 at 6e1b7e6)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `d76762b` (0 lines), its one change against `main` is still the gloss of ThetaKernelsForUnitaryDualPairs §4.4a (5) in 3.3, and the dependency check and the elaboration pass. This round read the title and description against the head: two small corrections, both to the description (a new citation of this roadmap's §2.3b that it does not state and that makes its count of changed `*Needs:*` lines wrong; a part of the split listed as open that has merged), and one format note carried on untouched text. None blocks; nothing new is left for a human beyond the two standing facts at the end.

## C01 — The description does not state that ThetaChainsAndFrobeniusPrimeSums 10.5 now cites this roadmap's §2.3b, and its "five corrected `*Needs:*` lines" are now six

A reader of the description learns of the move from §2.3 to §2.3b only for LocalGainOfThetaChains, and is told that "the only new needs are those of the five corrected *Needs:* lines". At this head ThetaChainsAndFrobeniusPrimeSums 10.5 also points to ThetaChainsOnDefiniteUnitaryGroups §2.3b, not §2.3, for the top weights (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsAndFrobeniusPrimeSums/README.md`, line 899), and its `*Needs:*` line (line 934) gains `ThetaChainsOnDefiniteUnitaryGroups §2.3b`: a sixth changed `*Needs:*` line and a new need edge, named neither in the bullet on `*Needs:*` lines nor under "Checks run". The other pull request of the split keeps §2.3 in 10.5, so the two differ there as well, which the description says of LocalGainOfThetaChains only. The citation itself is right: the top window is defined in §2.3b (line 673 of this README), and §2.3 only refers to it.

Text that would be right: after the paragraph on LocalGainOfThetaChains, "In ThetaChainsAndFrobeniusPrimeSums, 10.5 points to ThetaChainsOnDefiniteUnitaryGroups §2.3b, not §2.3, for the top weights `a_τ`, and its *Needs:* line cites §2.3b; #3027 keeps §2.3 there, so the two pull requests differ there as well."; and under "Checks run", "the only new needs are those of the six corrected *Needs:* lines", with ThetaChainsAndFrobeniusPrimeSums 10.5 (§2.3b of ThetaChainsOnDefiniteUnitaryGroups) added to the bullet that lists them.

## C02 — The first sentence lists #6704 among the open parts; it has merged

"(other parts: #6696 (merged), #6701, #6704, #6706)" marks only #6696 as merged. #6704 merged on 2026-12-18; #6701 and #6706 are open. Write "#6696 and #6704 (merged), #6701, #6706".

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.1 is cited under its former label H3.1 in three places

In the README of this folder, the route of 2.6 (line 1057), the Layer 2 Dependencies (line 1552) and the supplier contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 2528) cite "H3.1", while the `*Needs:*` line of 2.6 cites §3.1. All resolve, since the supplier's Conventions map H3.1 to §3.1, but a reader meets two ids for one section. Writing §3.1 in the three places, in a separate pull request, would make them agree.

## Previous findings

- none to account for: the review of `d76762b` had no finding and no small correction. Its format note N01 (the label H3.1) holds at this head on untouched text and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (this README / the citing text) | Result |
|---|---|---|---|
| §2.3b top window, as ThetaChainsAndFrobeniusPrimeSums 10.5 now cites it (`|a_τ/b − x| ≤ 1`) | 2.1: `a = x·b`, `x > 1`; §2.3b: `a ≤ a_τ ≤ a(1 + θ_a)`, `θ_a = 1/(k·x^{A_w/2})`, `A_w ≥ 2`; `k ≥ 6` | `a_τ/b − x ∈ [0, x·θ_a]`; `x·θ_a = x^{1−A_w/2}/k ≤ 1/k ≤ 1/6` | holds; §2.3b is the section that states the window |
| Same, boundary `A_w = 2` and `x → 1⁺` | `A_w = 2`: `x·θ_a = 1/k` exactly | `1/k ≤ 1/6 < 1` at every scale, no size predicate needed | holds |
| §2.3 as the former citation | §2.3 at this head | §2.3 says "`λ_0(τ) = a_τ` at a top place (2.3b)": it names `a_τ` and defers the window to 2.3b | §2.3b is the right target |
| 3.3, the gloss of §4.4a (5) (this folder's one change against `main`) | §4.4a (5) at this head (ThetaKernelsForUnitaryDualPairs README, line 1033) | 3.3: theta function of `ω(g,h)φ` continuous in `(g,h)`; §4.4a (5): continuity for every `φ ∈ S(X(𝔸))` and `w ∈ 𝕎(𝔸)` | agree, as at `d76762b` |

The rows of the previous review for untouched statements stand as in the previous review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | ThetaKernelsForUnitaryDualPairs §4.4a | yes | yes | property (5), unchanged since `d76762b`; no section of this folder changed in this round |

- Folder: 0 lines changed since `d76762b`; against `main` 2 insertions and 2 deletions, the gloss in 3.3; no heading, layer or Lean declaration removed, added or retitled.
- Files changed outside the folder since `d76762b`: eight, all in folders this pull request owns; the two that cite this roadmap's sections anew (LocalGainOfThetaChains 4.16c (c), 4.17, 4.17a, 4.17c; ThetaChainsAndFrobeniusPrimeSums 10.5) cite §2.3b, which exists at this head and on `main` and states the windows used (first three rows).
- Source locators checked against the text: none; the round changes no passage with a source locator, and the seeded sample falls in no changed passage.
- Library declarations opened: none; the changed text names none.
- Automatic checks: the worker's run passed every check (its one note, the full `import Mathlib`, is never a remark). Run again by hand with the base `origin/main`, the checks of this folder pass and the tool lists the pull request's other folders as changes outside it; they are the pull request's own. Dependency check: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave no message; the file is unchanged and declares nothing, so there is no signature to compare and no declaration to probe.
- The pull request's text against the head: the title, "property (5) of ThetaKernelsForUnitaryDualPairs §4.4a in ThetaChainsOnDefiniteUnitaryGroups 3.3", "No section is added, renumbered or relabelled" (no heading line in the whole diff against `main`) and "#3027 stays open and is unchanged" (its head is still `5181fd7`) hold; the head merges with `main` without conflict; C01 and C02 are the two sentences that do not hold. The description has no summary block.
- Overlap check: read ThetaChainsAndFrobeniusPrimeSums, SeesawForThetaChains, GluedTargetAndDivisionInequality, LocalGainOfThetaChains, RowTowerAndRallisIdentities, CongruenceModulesOfThetaLifts; nothing shared: the round adds no object. No open pull request drops an id this README cites; the other open pull request that changes this folder does not conflict in it, and the description states the order (whichever merges second is rebased on the first).

Source independence: changed passages only; no passage of the folder changed since `d76762b`, so none was compared; its one changed passage against `main` was compared in the previous review with its one cited text (ThetaKernelsForUnitaryDualPairs §4.4a, a roadmap of this project), no external source's wording shared; largest share [FormalProof], not counted again; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the step operator of 3.3 and the chain lift are steps of Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (2026, `Announcement`), built on Gross's algebraic modular forms (1999) and the theta correspondence for compact pairs (Kashiwara–Vergne 1978). This rests on the README.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on `main` adds: one corrected gloss in 3.3 of a section of another roadmap of the project, and no section, target or source, so it passes without more. Field: number theory. No venue was verified this round; no cited author is the pull request's author.

## Not verifiable

- none for this round. The sources of the sampled targets ([FormalProof]; Kashiwara–Vergne and Gross, settled as uncertified) lie in untouched text and were not read again.

## Source issues

- none

## For the human reviewers

- Standing, not changed by this pull request: the source with the largest share of locators, [FormalProof], is a Lean formalisation announced in 2026 (`Announcement`), not a refereed publication.
- Standing, not changed by this pull request: [FormalProof] states no licence; the README cites its file paths and declaration names only.
