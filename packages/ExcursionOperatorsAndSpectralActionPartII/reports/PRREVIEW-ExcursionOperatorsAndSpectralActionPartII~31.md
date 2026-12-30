# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this citation-only revision. The 33 incremental changed lines are generated progress and status text inherited from main; the README and Lean file are unchanged since the previous review. Two small corrections and two format notes on inherited text remain for a separate pull request; no additional question needs a human decision.

## C01 — Untouched text: README, Exact supplier contracts retains eleven inherited supplier gaps

The eleven contracts at lines 639–709 still request prerequisites rather than cite statements providing them, including the general parabolic excursion comparison at line 655. The same eleven gap names occur at the merge base; this pull request changes only the section citation inside that contract. In a separate pull request, state the missing results in their suppliers, or here when specific to this roadmap, and replace the requests with citations. The suppliers concerned are SmoothRepresentationsOfLocalGroups, HeckeStacksAndLocalShtukas, EndoscopicTransferAndUnitaryTraceComparison and BunGAndNewtonStrata.

## C02 — Untouched text: README, Layer 1 Dependencies mixes a layer and sections after a bare opener

At line 286, “HeckeStacksAndLocalShtukas HS1 and §§HS3.8, HS3.10” leaves the layer citation implicit. All three units exist in the supplier. A separate repair would write “HeckeStacksAndLocalShtukas Layer HS1 and HeckeStacksAndLocalShtukas §§HS3.8 and HS3.10”, making every dependency explicit to the scheduling tools.

## N01 — Untouched text: README uses private extraction line numbers as source locators

There remain 128 references of the form “line N” on 64 lines, for example “H26 line 77” in §4.3, line 489. In a separate pull request, retain the source's theorem, section and printed page and omit the extraction line numbers.

## N02 — Untouched text: README, §0.0 cites a layer with a section sign

Lines 60 and 64 write “ReductiveGroupsPartII §RG2.5”; the supplier's heading is “Layer RG2.5: integral dual data”. A separate repair would use “Layer RG2.5”, or the particular section needed.

## Previous findings

- The review of `5ec944d` had no R-numbered findings.
- C01 — not repaired: the eleven inherited supplier-gap contracts remain at lines 639–709; the gap set agrees with the merge base.
- C02 — not repaired: Layer 1 Dependencies, line 286, retains “HeckeStacksAndLocalShtukas HS1 and §§HS3.8, HS3.10”.
- N01 — not repaired: the README retains 128 extraction-line references on 64 lines.
- N02 — not repaired: §0.0's two needs paragraphs retain “ReductiveGroupsPartII §RG2.5”.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §0.3 stable annihilator and stabiliser action, cited by the inherited progress update | U=span{(1,−1)}, stable functional (3,3); diagonal operators (2,2) and (1,0) | (2,2)(1,−1)=(2,−2)∈U; (3,3)(2,2)=(6,6) annihilates U. Control gives (1,0)∉U and functional (3,0). | Preservation and the dual action agree; the unequal-diagonal control fails both. | none |
| §4.3 invariant-coordinate characterization, whose supplier citation the PR revises | Unramified semisimple GL₂ parameters: Frobenius diag(2,5), diag(5,2); control diag(3,4) | First pair: trace 7=7, determinant 10=10, conjugate by swap. Control: trace 7=7, determinant 10≠12. | Full invariant data distinguish the control; trace alone does not. | none |

The other adversarial rows stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, on main | yes | Normalized geometric action and the parameter characterized by excursion evaluations. |
| §4.3 | LanglandsParameterStacks §3.6 | yes, on main | yes | Continuous semisimple parameter classes classified by the full invariant family. |
| §4.3 | LanglandsParameterStacks §3.9 | yes, on main | yes | Excursion evaluations characterize the parameter of a Schur object. |

- Incremental diff: 33 lines in PROGRESS.md and STATUS.md, both identical to the merge base; README.md and Suggested.lean are byte-for-byte unchanged since `5ec944d`. The PR's own diff remains 17 citation replacements, with no heading or Lean declaration removed.
- Description: “In the other changed READMEs only citations change, or names and numbers that belong to one” remains accurate here; the opening explains narrowing citations to sections. All 107 changed files against the merge base belong to the declared PR-owned folders or its fingerprint record.
- Source locators reopened: 2, H26 §1.1, printed pp. 1–2, and Corollary 1.2, printed p. 2. The seeded §0.3 was checked as the inherited progress text cites it; no seeded target changed in the reviewed README or Lean file.
- Supplier sections reopened: AutomorphicGaloisRepresentationsPartII §AG2.6.13 and LanglandsParameterStacks §§3.6, 3.9. The earlier supplier audit otherwise stands. No changed Lean declaration required a library near-match, one-tactic or elaborated-signature probe: the file declares none.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; the eleven reported gaps are inherited. No failed check was set aside.
- Dependency check rerun: `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check rerun: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration rerun with `lake env lean`: exit 0, no output or warnings. The library checkouts match their manifest pins. Metadata retains `core = true`; no unlisted outside change was found.
- Filed text: none found.

Overlap check: read the scopes of HeckeStacksAndLocalShtukas, LanglandsParametersAndPacketsDictionary, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison on main and at #6810, and the dictionary's scope at #9352. AutomorphicGaloisRepresentationsPartII owns the geometric spectral action; HeckeStacksAndLocalShtukas owns its Hecke extensions; EndoscopicTransferAndUnitaryTraceComparison owns local harmonic analysis; this folder owns the stable-centre applications. The dictionary's new DeBacker–Reeder layer explicitly makes no stability claim. #6810's README for this folder equals main. No dropped or revision-only supplier id was reported; the two addition-id collisions concern other folders with their own reviews.

Source independence: changed passages only; 0 changed README or Lean passages to compare, and no layer added, removed or reordered. The previous wording and arrangement review stands; H26 remains the previously identified source with the largest locator share. The generated progress/status changes are inherited from main.

Research link: The roadmap plans Hansen's theorem (H26, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, its atomic-packet corollary and the inner-form map of centres. It rests on Fargues–Scholze (FS24), Hansen–Kaletha–Weinstein (HKW22) and Fu (FU25). Rests on the README's summary and H26 §1.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Hansen, Forum of Mathematics, Pi 14 (2026); background Fargues–Scholze, Astérisque (2026); Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022); Fintzen–Kaletha–Spice, Duke Math. J. 172 (2023). Venues verified from Crossref records; no cited author is the pull request's author.

## Not verifiable

- Fingerprint classifications: the worker could not produce the fingerprint report; the record's kinds were not guessed or checked.
- The inherited progress/status updates describe Tau Ceti revision `28c6021`, beyond this PR's pin `9843f4f`; their distribution-realisation and annihilator claims were not certified against that later revision.
- Counts and descriptions concerning other roadmap folders were not independently audited in this folder's review.

## Source issues

- none

## For the human reviewers

- none
