# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `ff00df2`. No finding: the one changed sentence, the opening of the References, repairs the previous review's first small correction and is true at this head (the README has no line locator of a source left, and H is cited by a page of the published article). There are two small corrections and no format note, none blocking, both on text that is `main`'s and for a separate pull request (ten inherited supplier gaps; three citation lists the tools may misread). Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts (README, "Exact supplier contracts", lines 1224–1334) still carry ten supplier gaps inherited from main

Sections 0.2, 0.3, 1.1 and later ones rest on statements that no supplier section states, written as "What <Supplier> must provide (gap:…)": gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory). An implementer of those sections finds no statement to build on.

The repair, for a separate pull request, would state each one in its supplier as a new section at the end of the layer the contract names and cite it by its id, or state it here if it is special to this roadmap.

## C02 — Untouched text: three lists of another roadmap's sections (README lines 494, 1110 and 1170) are written so that the repository's tools may drop ids from them

In the Dependencies paragraph at line 494, "AInfCohomology §AI.0:integral.1, AI.1 and §AI.4.1" lists `AI.1` after a singular sign; in the *Needs:* line of §7.4 (line 1110), "AdicSpacesPartV RZ.5 (rigid resolution), RZ.2, RZ.4 and RZ.0", and in Layer 7's Dependencies (line 1170), "AdicSpacesPartV RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5", list ids after a bare name. The tools that build the merge order from these lines drop such an id whenever this roadmap has, or later gains, a section of that number. No section here is numbered `AI.1` or `RZ.n` today, so no supplier edge is lost at this head. All three lists are at the merge base as they are here.

For a separate pull request: "AInfCohomology §§AI.0:integral.1, AI.1 and AI.4.1"; "AdicSpacesPartV §§RZ.5 (rigid resolution), RZ.2, RZ.4 and RZ.0"; "AdicSpacesPartV §§RZ.0, RZ.1, RZ.2, RZ.4 and RZ.5".

## Previous findings

- none: the review of `ff00df2` accepted with no finding (no R-numbered point). Its small corrections: C01 (a References sentence explaining line locators the README no longer has) repaired, the sentence now reads "H is cited by the published page numbers."; C02 (ten inherited gaps) and C03 (three citation lists) are `main`'s text, not repaired here and not asked of this pull request: C01 and C02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| References opening, "H is cited by the published page numbers" | every citation of H in the README; every `line N` of a source | H cited once with a page: §7.7, "§2.6, Proposition 2.18 and proof, p. 279"; entry gives Inventiones 240 (2025), 261–312; 261 ≤ 279 ≤ 312; source line locators: 0 | true at this head | none |
| §7.7, the statement the changed sentence's citation supports (Rᵐg_*ℤ/n on the big smooth étale site is constant) | Z=Spa K, m=0; Y=ℙ¹, m=2 | m=0: constant sheaf ℤ/n on both sides; m=2: sheaf 0 = constant sheaf on H²(Z)=0, while H²(Z×ℙ¹,Λ)=Λ(−1)≠0 | sheaf statement holds; not an equality of groups, as the README says | none |

The rows for the roadmap's other statements stand as in the previous review, of `ff00df2`: the diff changes no statement.

No changed section cites another roadmap, so no table of supplier citations is owed: the changed sentence stands in the References.

- Change since `ff00df2`: 2 lines, one sentence of the References (README line 1366), the pull request's own. Against the merge base `b25317f` the folder differs by 10 lines (5 insertions, 5 deletions), all in the README: the 8 of the previous review and this sentence. No section, target, source or layer is added or removed (7 layers at the merge base and here).
- Source locators checked against the text: 0 new. The changed sentence carries no locator; the page 279 of H was checked only against the page range the References give for the article (H is uncertified and was not read). The seeded sample does not fall in the changed passage.
- Cross-roadmap citations resolved: none in the changed passage; the tools report no citation and no Lean name of the README as found nowhere.
- Library declarations: none new; `Suggested.lean` is unchanged since `ff00df2` and its 8 elaborated types lost no binder.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 149 roadmaps, 774 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check reports no new gap; the ten inherited ones are C01.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, no error.
- Pull-request text: title and description read against this head. The folder has no entry of its own; "In the other changed READMEs only citations change, or names and numbers that belong to one" covers its ten lines (section citations, the name `fpCompactificationLimit`, five line numbers and the sentence that explained them). "91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with the diff against the merge base (91, 15, one other file). `core = true` is set in `metadata.toml`.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; nothing shared has two owners (rigid étale sites and coefficients: ClassicalAdicEtaleCohomology §§1.1–1.4; the one-block semistable chart and tower: AInfCohomology §§AI.6.1–AI.6.2; rigid Zariski geometry and resolution: AdicSpacesPartV RZ.0–RZ.5), as in the previous review. One other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request. The ids the tools list as added twice (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are in other folders of this pull request: the second to merge renumbers its addition and its citations.
- Filed text: none found.

Source independence: changed passages only; 1 passage compared (the References sentence, the roadmap's own statement about its locators, with no counterpart in a source), none shared; largest share Z; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

Scope: mainstream mathematics — arithmetic geometry; the duality headlines are Zavyalov, Annals of Mathematics 201 (2025), 647–773 (journal page read); base change is Bhatt–Hansen, read as arXiv:2101.09759v2, journal not verified; no cited author is the pull request's author; rests on ClassicalAdicEtaleCohomology on main.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives for this roadmap were not checked.
- H (Heuer 2025) is settled as uncertified; its text, and so the printed page 279 of Proposition 2.18, was not read.
- The journal of BH was not verified: its arXiv page carries no journal reference.

## Source issues

- none

## For the human reviewers

- none
