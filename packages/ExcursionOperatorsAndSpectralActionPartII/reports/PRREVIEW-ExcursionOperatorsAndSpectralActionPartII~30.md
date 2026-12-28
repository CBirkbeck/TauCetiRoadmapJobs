# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: this folder is unchanged since the accepted review of `ff00df2`, and the current title and description correctly cover its citation-only revision. No blocking finding remains. Two small corrections and two format notes on inherited text remain for a separate pull request; no additional question needs a human decision.

## C01 — Untouched text: README, Exact supplier contracts retains eleven inherited supplier gaps

The eleven contracts at lines 639–709 still request prerequisites rather than cite statements providing them, including the general parabolic excursion comparison at line 655. The same eleven gap names occur at the merge base; this pull request changes only the section citation inside that contract. In a separate pull request, state the missing results in their suppliers, or here when specific to this roadmap, and replace the requests with citations. The suppliers concerned are SmoothRepresentationsOfLocalGroups, HeckeStacksAndLocalShtukas, EndoscopicTransferAndUnitaryTraceComparison and BunGAndNewtonStrata.

## C02 — Untouched text: README, Layer 1 Dependencies mixes a layer and sections after a bare opener

At line 286, “HeckeStacksAndLocalShtukas HS1 and §§HS3.8, HS3.10” leaves the layer citation implicit. All three units exist in the supplier. A separate repair would write “HeckeStacksAndLocalShtukas Layer HS1 and HeckeStacksAndLocalShtukas §§HS3.8 and HS3.10”, making every dependency explicit to the scheduling tools.

## N01 — Untouched text: README uses private extraction line numbers as source locators

There remain 128 references of the form “line N” on 64 lines, for example “H26 line 77” in §4.3, line 489. In a separate pull request, retain the source's theorem, section and printed page and omit the extraction line numbers.

## N02 — Untouched text: README, §0.0 cites a layer with a section sign

Lines 60 and 64 write “ReductiveGroupsPartII §RG2.5”; the supplier's heading is “Layer RG2.5: integral dual data”. A separate repair would use “Layer RG2.5”, or the particular section needed.

## Previous findings

- The review of `ff00df2` had no R-numbered findings.
- C01 — not repaired: the eleven inherited supplier-gap contracts remain at lines 639–709; they introduce no new gap in this revision.
- C02 — not repaired: Layer 1 Dependencies, line 286, retains “HeckeStacksAndLocalShtukas HS1 and §§HS3.8, HS3.10”.
- N01 — not repaired: the README retains 128 extraction-line references on 64 lines.
- N02 — not repaired: §0.0's two needs paragraphs retain “ReductiveGroupsPartII §RG2.5”.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §4.3 invariant-coordinate characterization, whose supplier citation the description covers | Unramified semisimple GL₂ parameters: Frobenius diag(2,3), diag(3,2); control diag(1,4) | First pair: trace 5=5, determinant 6=6, conjugate by the swap matrix. Control: trace 5=5, determinant 6≠4. | Full invariant data distinguish the control; equal trace alone is insufficient. | none |

The other adversarial rows stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes, on main | yes | Normalized geometric action and the parameter characterized by excursion evaluations. |
| §4.3 | LanglandsParameterStacks §3.6 | yes, on main | yes | Continuous semisimple parameter classes classified by the full invariant family. |
| §4.3 | LanglandsParameterStacks §3.9 | yes, on main | yes | Excursion evaluations characterize the parameter of a Schur object. |

- Incremental diff: 0 changed lines; base diff: 17 line replacements in the README, replacing 27 layer references by §AG2.6.12, §AG2.6.13 or both; every heading retained; no Lean declaration changed.
- Description: “In the other changed READMEs only citations change, or names and numbers that belong to one” holds here. Its opening also describes narrowing citations to sections. No supplier, target or layer is added or removed in this folder.
- Source locators reopened: 1, H26 Corollary 1.2, printed p. 2, supporting §4.3. None of the 15 seeded targets lies in the empty incremental diff; their settled reviews were not repeated.
- Supplier sections reopened: AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.13 and LanglandsParameterStacks §§3.6, 3.9; all supply the cited objects. No new library declaration or Lean signature needed inspection: Suggested.lean declares none.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; the eleven reported gaps are inherited. No failed check was set aside.
- Dependency check rerun: `depcheck: 163 roadmaps, 1092 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration rerun with `lake env lean`: exit 0, no output or warnings. No admitted theorem requires a one-tactic or elaborated-signature probe. Metadata retains `core = true`; no changes beyond the declared pull-request-owned files were found.
- Filed text: none found.

Overlap check: read the scopes of HeckeStacksAndLocalShtukas, LanglandsParametersAndPacketsDictionary, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison on main. The geometric Hecke functor and spectral action remain AutomorphicGaloisRepresentationsPartII's; local harmonic analysis belongs to EndoscopicTransferAndUnitaryTraceComparison; this folder owns their stable-centre applications. The earlier ownership audit otherwise stands. The newly listed #6810 has this folder's README identical to main; it introduces no competing target or incompatible change here. No dropped or revision-only supplier id was reported.

Source independence: changed passages only; 0 new roadmap passages to compare with sources, and no layer added, removed or reordered. The previous wording and arrangement review stands; H26 remains the previously identified source with the largest locator share.

Research link: The roadmap plans Hansen's theorem (H26, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, its atomic-packet corollary and the inner-form map of centres. It rests on Fargues–Scholze (FS24), Hansen–Kaletha–Weinstein (HKW22) and Fu (FU25). Rests on the README's summary and H26 §1.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Hansen, Forum of Mathematics, Pi 14 (2026); background Fargues–Scholze, Astérisque (2026); Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022); Fintzen–Kaletha–Spice, Duke Math. J. 172 (2023). Venues verified from Crossref records; no cited author is the pull request's author.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so no merged fingerprint report could be made; the record's kinds were not guessed or checked.
- Counts and descriptions concerning the other roadmap folders were not independently audited in this folder's review.

## Source issues

- none

## For the human reviewers

- none
