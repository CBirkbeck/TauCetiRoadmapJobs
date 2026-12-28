# Review of HeightsRationalPointsAndObstructions (pull request #7685 at 73c59de)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `5e30586` found no finding. The one change, in §2.30, writes the direct image of twisted modules in prose where a code-font name stood that nothing declares, and it alters no statement. The previous blocking finding is settled: the head no longer changes `goals/GRH-items.md` or `goals/LMFDB-items.md`, and it merges into main without conflict. One small correction on untouched text and one format note remain, neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README, References, line 3102, the Lieblich entry gives arXiv math/0511244 the wrong title

§2.30 cites "Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1", and the reader's way to the paper is the entry "M. Lieblich, Moduli of twisted sheaves (arXiv math/0511244), §3.1". The paper at that arXiv id is *Twisted sheaves and the period-index problem*, and the locators of §§2.6a, 2.6c and 2.30 are in it; only the title is wrong. For a separate pull request: correct the title and widen the locator to §§3.1 and 4.1.1.

## N01 — The name this head took out of §2.30 still stands in code font in RankGapsOnThickCrosses

§2.30 now says "own the direct image of twisted modules along f_𝒢", but the supplier contract of RankGapsOnThickCrosses for this section (its README, *From TauCetiRoadmap.HeightsRationalPointsAndObstructions*, line 1858) still ends "(`TwistedModule.pushforward`)", a name that no file of the pull request declares and that the cited section no longer uses. Dropping the parenthesis there, or writing it as a proposed name in prose, would make the two agree.

## Deferred findings

- D01 — stands
- D02 — resolved: the head changes no file outside its four roadmap folders and its fingerprint-change record, and a trial merge into main (`ece7efb`) has no conflict.

## Previous findings

- R01 — repaired: deferred as D02 and now settled; against the merge base `8c4420f` the head changes neither `goals/GRH-items.md` nor `goals/LMFDB-items.md`, and it merges into main cleanly.

Of the previous report's other remarks: C01 (Lieblich title) is not repaired, untouched text, carried as C01; N01 (code-font name in §2.30) is repaired, line 1440 now reads "own the direct image of twisted modules along f_𝒢". The repair introduced no problem in the folder; N01 above is what it leaves behind in the consumer.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main and at this head (README line 1908) | yes: gerbes with local nonemptiness and local isomorphism, stable under base change | unchanged since `5e30586` |
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, on main and at this head (README line 1982) | yes: abelian bandings compatible with restriction, so the μ_n-band restricts to 𝒢 ×_X X′ | unchanged since `5e30586` |
| 2.30 | SchemeAndStackFoundations §0.33 | yes, added at this head (README line 2683) | yes: constant rank of direct images along finite locally free morphisms of constant rank, the projection formula, base change of f_* for affine f | unchanged since `5e30586`; id also added by other open pull requests (D01) |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.30, statement as reworded (weight kept, rank d·r, projection formula) | n=3, i=2, two-point étale cover, r=1; d=0 (empty cover); E=O | rank 1·2=2 on both sides; inertia acts by ζ² (weight 2), whereas ζ⁴=ζ would be weight 1≠2; empty cover gives rank 0=0·r; E=O gives (f_𝒢)_*F′ on both sides | holds; the two Checks agree with the statement, and the rewording removes only a name | none |

The rows of the previous review for untouched statements stand as in the previous review, of `5e30586`.

- Source locators checked against the text: none new; the changed line alters no locator. The README flags no locator as unverified, and of the fifteen seeded targets only "2.30 Direct images of twisted modules" lies in the changed passage, where the locators (Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1, read in arXiv v4 in earlier rounds) are untouched.
- Library declarations: none newly opened; the change removes the only name the passage carried, and `Suggested.lean` is unchanged since `5e30586`.
- Cross-roadmap citations resolved: 3 (table above); RankGapsOnThickCrosses cites HeightsRationalPointsAndObstructions §2.30 (its README lines 696 and 1856–1858), which this head has.
- Record: against the merge base `8c4420f` the folder has 12 insertions and no deletion; no heading, layer, item or Lean declaration removed.
- Automatic checks: every check passed. Dependency check: `depcheck: 159 roadmaps, 1058 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26`.
- Elaboration of `Suggested.lean`: 7 `declaration uses sorry` warnings, no error.
- Changes outside the folder: none beyond the pull request's own three other roadmap folders and its fingerprint-change record. Title and description read against the head: every sentence about this folder holds (a paragraph in Layer 2's Dependencies, a bullet among the contracts, 229 units, the §2.30 of #8224), and the change since `5e30586` needs no mention.
- Filed text: none found.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArakelovGeometryAndAbelianHeights; nothing shared. The §2.30 of #8224 (twisted modules on 𝔾_m-banded gerbes) shares only the id, which the description states.

Source independence: changed passages only; the one changed clause carries no source locator and no source's wording, so 0 passages were compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: §2.30 is the direct image of twisted sheaves along finite locally free maps that Lieblich (2008) uses to reprove Gabber's theorem and in period-index reductions; this README's §§2.6a–2.6d use it. Rests on the README's sections and on the source as read.

Scope: mainstream mathematics — the added §2.30 is stated in the proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1 of Lieblich, *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008) 1–31. The venue was verified through its DOI's Crossref record, and the text read at arXiv math/0511244v4. The field is algebraic geometry. The author of the pull request is not the source's author.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made. Run by hand against the merge base, the repository's fingerprint-change check reports 240 sections of 2 roadmaps changed, all classified, and no problem with the record; the kinds the record gives were not judged here.
- The numbering of the published Compositio version of Lieblich's paper (paywalled); the locators were read in arXiv v4 in earlier rounds.

## Source issues

- none

## For the human reviewers

- none
