# Review of ClassicalAdicEtaleCohomologyPartII (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0` (0 lines), so this round read the pull request's title and description against this head. No finding. The description's entry for this roadmap and its counts of sections whose stated needs form a cycle or cite a section that does not exist (the rule that lets the project schedule work section by section) agree with the head, except for one imprecise sentence on the dropped line numbers. Two small corrections are carried from the previous review (the supplier gaps inherited from main; 54 remaining extraction line numbers, with that sentence) and there is no format note; none blocks. Nothing is left for a human to decide.

## C01 — The supplier contracts still carry eleven supplier gaps inherited from main

Sections 0.2, 0.3, 1.1 and later ones rest on statements that no supplier section states, written as "What <Supplier> must provide (gap:…)": gap:valuation-formal-proper-mapping, gap:finite-formal-quotients and gap:polystable-uniformization-zigzag (AdicSpacesPartIII); gap:finite-branched-covers and gap:proper-generic-smoothness (AdicSpacesPartV); gap:valuation-upper-shriek, gap:valuation-duality-amplitude and gap:valuation-canonical-reflexivity (SchemeAndStackFoundations); gap:general-nearby-coherence and gap:integral-toric-field-extension (PadicHodgeTheory); gap:quasi-excellent-direct-images (EtaleCohomologyFoundations). An implementer of, say, §0.3 finds its *Needs:* line pointing at "the valuation-upper-shriek contract" (line 94), which no roadmap states as a section.

The repair would state each one in its supplier as a new section at the end of the layer the contract names and cite it by its id, or state it here if it is special to this roadmap. The gaps are on main already, so this does not block.

## C02 — Fifty-four source locators still end with a line number of a text extraction, one of them in a layer, and the description reads as if the layers were clear of them

A reader holding the arXiv or published text cannot resolve "H line 802". The README at this head has 54 such parts on 22 lines (counted): one in §7.7 (line 1150, "p. 279; H line 802"), the others in the contracts for AdicSpacesPartIII, AdicSpacesPartV, EnhancedDerivedSheaves, PadicHodgeTheory and EtaleCohomologyFoundations (lines 1226–1356) and in the References (lines 1368–1373), whose opening sentence "Line locators refer to the source-service extraction for the specified version" (line 1362) explains them. Each stands beside a theorem number and printed page that locate the statement alone, so deleting the "<key> line N" parts, and that sentence with them, loses nothing.

The description says "Ninety-one line numbers of a text extraction, which ended source locators in the layers, the worked examples, Scope and ownership and that contract, are dropped". The count is right (91 in the diff against the merge base), but §7.7 keeps one. Either drop the remaining 54 as well, or add to the description: "one in §7.7 and those in the other supplier contracts and the References stay".

## Previous findings

- none: the review of `d6ad8f0` accepted with no finding (no R-numbered point). Its small corrections: C01 (inherited gaps) not repaired, C01 above; C02 (line locators and the description's sentence) not repaired, "p. 279; H line 802" still closes §7.7, C02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.5 Poincaré duality for finite mod-p local systems (cited by the unchanged §§5.6–5.7) | d=0, rank r; d=1 elliptic curve, L=𝔽_p; i out of range; Check 3: C₂ Jordan block over 𝔽₂ | point: L⊗L∨→𝔽_p, Gram matrix I_r. Curve: dims (1,2,1) against H^{2−i}(𝔽_p(1)) dims (1,2,1). i<0 or i>2d: 0⊗0. 1+g=[[0,1],[0,0]], on the fixed line e₁ trace∘res=2=0 | perfect in each; Check 3 true, so the prime-to-p Sylow cover is needed | none |

The rows for the roadmap's other statements stand as in the previous review, of `d6ad8f0`: the diff changes no statement (the folder's diff is empty).

No section changed since `d6ad8f0`, so the table `| section | cites | found | states what is used? | note |` has no row this round; the citations the description names were resolved again at this head: §0.3 (line 94) and §1.1 (line 174) cite "AdicCoefficientsAndComparisons §§L2.4, L2.5", Scope and ownership (line 1198) and the contract for SchemeAndStackFoundations (line 1306) likewise, and `fpCompactificationLimit` occurs nowhere in the README.

- Change since `d6ad8f0`: 0 lines in the folder (diff empty); outside it, three files of DiamondsAndVStacksPartII and EllipticCurveModularity, both the pull request's own folders with reviews of their own.
- Pull-request text: title and description (as quoted, to the cut) read against this head. The entry for this roadmap agrees: no layer divided (0 headings added or removed, 7 layers keep id and title against the merge base `05dde72`), the four places cite §§L2.4, L2.5, ninety-one line numbers dropped. The repository's section check run on the whole tree gives 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG, and against `05dde72` in 91 changed READMEs one new CYCLE (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one new UNRESOLVED (DiamondsAndVStacksPartII, AdicSpacesPartIV §R4.10) and one new NO-NEEDS (IntegralLattices 7A): each number and each named line is as the description states; the ten unsectioned layers are the ten it names; the merge of main is dated 2026-12-16. One sentence is imprecise, C02.
- Source locators checked against the text: none new this round (no changed passage; the seeded sample falls in no changed passage).
- Library declarations: none new; `Suggested.lean` is unchanged and its 8 elaborated types lost no binder.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 50 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against 05dde72c24b2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, no error.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; rigid étale sites and coefficients are owned by ClassicalAdicEtaleCohomology §§1.1–1.4, the one-block semistable chart and tower by AInfCohomology §§AI.6.1–AI.6.2 (§3.1 here extends it to products), rigid Zariski geometry and resolution by AdicSpacesPartV RZ.0–RZ.5; nothing shared has two owners. No other open pull request changes this roadmap and no cited id is dropped by one. The one overlap the tools list concerns another folder of this pull request (ReductiveGroups §3A.8, added by two open pull requests: the second to merge renumbers its addition and its citations).

Source independence: changed passages only; 0 passages compared (the folder has no changed passage since `d6ad8f0`); largest share Z; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 develop the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 serves Heuer (2025, H). Rests on the README summary and on Z and AC as read.

Scope: mainstream mathematics — arithmetic geometry; the duality headlines are Zavyalov, Annals of Mathematics 201 (2025), 647–773 (journal page read); base change is Bhatt–Hansen, read as arXiv:2101.09759v2, journal not verified; no cited author is the pull request's author; rests on ClassicalAdicEtaleCohomology on main.

## Not verifiable

- H (Heuer 2025) is settled as uncertified; its venue and the locator of §7.7 were not read.
- The journal of BH was not verified: its arXiv page carries no journal reference.
- The description is quoted to a cut; the entries after KloostermanMomentsAndPotentialAutomorphy were not read.

## Source issues

- none

## For the human reviewers

- none
