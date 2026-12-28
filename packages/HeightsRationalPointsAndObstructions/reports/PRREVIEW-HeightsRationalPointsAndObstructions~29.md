# Review of HeightsRationalPointsAndObstructions (pull request #7685 at 5e30586)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 72 lines changed since `096c981`. The folder's own changes are correct: §2.30 now cites SchemeAndStackFoundations §0.33, which is where the section it uses stands after the merge of main, and the two supplier lists now record what §2.30 takes. One finding blocks: the merge commit rewrote the generated files `goals/GRH-items.md` and `goals/LMFDB-items.md`, which lie outside the pull request's folders and now conflict with main. There is also one small correction on untouched text and one format note, neither blocking, and nothing is left for a human to decide.

## R01 (P2) — The merge commit rewrites `goals/GRH-items.md` and `goals/LMFDB-items.md`, which are not the pull request's files, and the head no longer merges into main

The pull request cannot merge as it stands, and the two files are ones a roadmap pull request is not meant to carry: they are generated from the READMEs on main by the repository's own synchronisation, and the contribution rules say that the author of a README change is not asked to regenerate them. Against the merge base `703fe0c` the head changes 98 lines of `goals/GRH-items.md` and 71 of `goals/LMFDB-items.md` (the fingerprints and needs of the AlgebraicModuliForArithmeticGeometry and SchemeAndStackFoundations entries, and new entries for the added sections; no entry of HeightsRationalPointsAndObstructions). No commit of the branch before the merge commit `5e30586` touches them, and the head before it (`0b32a83`) changes nothing under `goals/` except the fingerprint-change record. A trial merge of the head into main as it is now (`a8baa29`) reports content conflicts in exactly these two files and in no other, since main has regenerated them again in the meantime. The content is what the generator writes for this head (run on a copy of the head, it reports both goals in sync), so nothing in them is false; the defect is that the pull request carries them at all. The description does not mention them either.

The smallest change: restore both files to main's text (for instance by merging main again and taking main's version of each), so that the pull request changes only its four roadmap folders and its fingerprint-change record. Main's synchronisation writes the new entries after the merge.

## C01 — Untouched text: README, References, line 3102, the Lieblich entry gives arXiv math/0511244 the wrong title

§2.30 cites "Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1", and the reader's way to the paper is the entry "M. Lieblich, Moduli of twisted sheaves (arXiv math/0511244), §3.1". The paper at that arXiv id is *Twisted sheaves and the period-index problem*, and the locators of §§2.6a, 2.6c and 2.30 are in it; only the title is wrong. For a separate pull request: correct the title and widen the locator to §§3.1 and 4.1.1.

## N01 — `TwistedModule.pushforward` is in code font, but `Suggested.lean` declares no such name

In §2.30 (line 1440) a reader cannot tell it from a declaration. Write it as a proposed name in prose, or declare it.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `096c981`) had no finding. Of its remarks: C01 (supplier lists) repaired, line 110 "Section 2.30 uses SchemeAndStackFoundations §0.33 (…) and AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2" and line 1459 in Layer 2's Dependencies; C02 (description and the §2.30 of #8224) repaired, the description now has the paragraph "In HeightsRationalPointsAndObstructions, TwistedBundlesAndHermitianPencilsPartIV (#8224) adds a differently titled §2.30 …"; C03 (Lieblich title) not repaired, untouched text, carried as C01; N01 (code-font name) not repaired, carried as N01. The repairs introduced no problem inside the folder; the merge of main that came with them introduced R01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main and at this head | yes: gerbes with local nonemptiness and local isomorphism, stable under base change | untouched by this pull request |
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, on main and at this head | yes: abelian bandings compatible with restriction, so the μ_n-band restricts to 𝒢 ×_X X′ | untouched by this pull request |
| 2.30 | SchemeAndStackFoundations §0.33 | yes, added at this head (README line 2683); main's §0.32 is now "Flat monomorphisms induce isomorphisms of local rings" | yes: *rank_pushforward* (constant rank for f finite, flat, locally of finite presentation of constant rank r), the projection formula for finite locally free E, base change of f_* for affine f | id also added by two other open pull requests (D01) |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.30 route and *Needs:*, now SchemeAndStackFoundations §0.33 | d=2, r=1; d=0 (empty cover); E=O | supplier rank r·m: 2·1=2 and 0·r=0, equal to §2.30's d·r; projection formula with E=O gives (f_𝒢)_*F′ on both sides | the renumbered section covers the use; §0.32 at this head is a different subject, so the old id would have been wrong | none |
| Contracts bullet, line 110 | each of its three clauses against §0.33's items | "local freeness and rank": *rank_pushforward* and the finite-local-freeness sentence; "projection formula": present; "base change along affine morphisms": present for every cartesian square | true | none |
| Layer 2 Dependencies sentence, line 1459 | against the *Needs:* line of §2.30 | both list §2.6a, AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2, SchemeAndStackFoundations §0.33 | agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `096c981`.

- Source locators checked against the text: none new; the changed lines alter no locator. The README flags no locator as unverified, and none of the fifteen seeded targets lies in the changed passages or cites them.
- Library declarations: none newly opened; the changed lines name none of this roadmap's. The names in SchemeAndStackFoundations §0.33 belong to that folder's review.
- Cross-roadmap citations resolved: 3 (table above); RankGapsOnThickCrosses cites HeightsRationalPointsAndObstructions §2.30 (its README lines 696, 771, 1671), which this head has.
- Record: against the merge base `703fe0c` the folder has 12 insertions and no deletion; no heading, layer, item or Lean declaration removed; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 159 roadmaps, 1040 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 703fe0c9c547`.
- Elaboration of `Suggested.lean`: 7 `declaration uses sorry` warnings, no error.
- Title and description read against the head: the sentences about this folder hold (a paragraph in Layer 2's Dependencies, a bullet among the contracts, 229 units, §0.32 and §2.26 on main, the §2.30 of #8224); the one omission is the change of R01.
- Filed text: none found.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArakelovGeometryAndAbelianHeights; nothing shared. The §2.30 of #8224 (twisted modules on 𝔾_m-banded gerbes) shares only the id, which the description now states.

Source independence: changed passages only; the changed passages (a renumbered citation, the contracts bullet, the Dependencies sentence) carry no source locator and no source's wording, so 0 passages were compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: §2.30 is the direct image of twisted sheaves along finite locally free maps that Lieblich (2008) uses to reprove Gabber's theorem and in period-index reductions; this README's §§2.6a–2.6d use it. Rests on the README's sections and on the source as read.

Scope: mainstream mathematics — the added §2.30 is stated in the proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1 of Lieblich, *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008) 1–31. The venue was verified through its DOI's Crossref record, and the text read at arXiv math/0511244v4. The field is algebraic geometry. The author of the pull request is not the source's author.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made, because the head conflicts with main (R01), so there is no merge to check. Run against the merge base `703fe0c` instead, the repository's fingerprint-change check reports 240 sections of 2 roadmaps changed, all classified, and no problem with the record; the kinds the record gives were not judged here.
- The numbering of the published Compositio version of Lieblich's paper (paywalled); the locators were read in arXiv v4 in the previous rounds.

## Source issues

- none

## For the human reviewers

- none
