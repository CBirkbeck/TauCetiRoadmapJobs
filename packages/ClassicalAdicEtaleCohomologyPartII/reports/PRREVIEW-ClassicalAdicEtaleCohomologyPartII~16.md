# Review of ClassicalAdicEtaleCohomologyPartII (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The change makes §7.7 cite AdicSpacesPartIV §R4.4a for its big smooth étale site, in the statement and in the *Needs:* line. I checked that the cited section exists at this head, that for X = Spa(K, K°) it defines the site §7.7 uses, and that its Check at an algebraically closed K agrees with the value §7.7 asserts at Spa K. There are no findings. There are three small corrections, none blocking: the new supplier is still missing from the supplier contracts and from the Layer 7 Dependencies, and two remarks on untouched text are carried over (the inherited supplier gaps and the extraction line numbers in locators). Nothing is left for a human to decide.

## C01 — The change adds AdicSpacesPartIV as a supplier of §7.7, but neither `## Exact supplier contracts` nor the Dependencies of Layer 7 names it

The supplier contracts are where a reader looks to see what this roadmap takes from each other roadmap. AdicSpacesPartIV occurs in the README only on the two changed lines (1150 and 1162): the contracts have no `### From TauCetiRoadmap.AdicSpacesPartIV` subsection, and the Dependencies paragraph of Layer 7 (line 1170) does not mention it. A reader who uses either list does not see that §7.7 relies on §R4.4a. The description's sentence that "supplier contracts name the new sections" is not true of this folder.

The smallest repair is a short subsection after `### From TauCetiRoadmap.AdicSpacesPartII`, for example: "§R4.4a supplies the big smooth étale site SmRig_{K,ét} of smooth rigid K-spaces with jointly surjective étale coverings, and the continuous and cocontinuous inclusion of the small étale site; §7.7 uses it for X = Spa(K, K°)." It would also help to append "AdicSpacesPartIV §R4.4a for the big smooth étale site of §7.7" to the Layer 7 Dependencies paragraph.

## C02 — Untouched text: the supplier contracts of the README still carry eleven supplier gaps inherited from main

The contracts state eleven statements as "What <Supplier> must provide (gap:…)":

- `valuation-formal-proper-mapping`, `finite-formal-quotients` and `polystable-uniformization-zigzag`, for AdicSpacesPartIII (lines 1224–1234);
- `finite-branched-covers` and `proper-generic-smoothness`, for AdicSpacesPartV (lines 1282–1284);
- `valuation-upper-shriek`, `valuation-duality-amplitude` and `valuation-canonical-reflexivity`, for SchemeAndStackFoundations (lines 1300–1304);
- `general-nearby-coherence` and `integral-toric-field-extension`, for PadicHodgeTheory (lines 1328–1330);
- `quasi-excellent-direct-images`, for EtaleCohomologyFoundations (line 1354).

The repair would state each one in its supplier as a new section at the end of the layer the contract names, and cite it by its id; a statement special to this roadmap could be stated here instead. All eleven were already on main, so this does not block and is not asked of this pull request.

## C03 — Untouched text: 145 source locators in the README end with a line number of a text extraction that no reader can resolve

Examples are "Z line 831" in §1.1 and "BH line 1102" in §7.5; "H line 802" stands on lines 1150, 1166 and 1368, the first being the statement of §7.7 that this change edits. A reader holding the arXiv or published text has no such line numbers. Each stands beside a theorem number and a printed page, which locate the statement without it, so deleting the "<key> line N" parts loses nothing. On line 1150 it could be done in this pull request, since the line is already edited.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.7 (changed: site now AdicSpacesPartIV §R4.4a) | Z=∅; Z=pt; Z two points; Z=ℙ¹, m=2; Z=pt, Y=ℙ¹, m=2; n=1 | ∅: all sheaves 0. pt: R⁰=Λ, Rᵐ=0 for m>0. Two points: R⁰=Λ². ℙ¹: R²=constant Λ(−1). pt×ℙ¹: H²=Λ(−1), sheaf 0. n=1: Λ=0, all 0 | statement and its three Checks agree | none |
| §7.7 against the §R4.4a Check at algebraically closed K | X=Spa K; value of Rᵐg_* at Spa K | every étale Spa K-space is a disjoint union of points, so every covering sieve is maximal; sheafification keeps the presheaf value Hᵐ(Z,ℤ/n), as §7.7 asserts | consistent | none |
| AdicSpacesPartIV §R4.4a (cited supplier) | K=ℚ_p, L=ℚ_p(√p); X=∅ | Spa L→Spa ℚ_p is a covering with no section (no ℚ_p-algebra map L→ℚ_p), so its sieve is not maximal; ∅ is covered by the empty family | over non-closed K the base sheaf is a Galois module, as §7.7's route says | none |
| ClassicalAdicEtaleCohomology §§1.1–1.4 (cited by §7.7; this pull request edits them) | diff since c50442c | needs pointers "layer R4" replaced by §R4.3, §R4.4 or §R4.8; no statement of §§1.1–1.4 changed; §1.11 added after them | still supplies the étale and pro-étale coefficients | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.7 | ClassicalAdicEtaleCohomology §§1.1–1.4 | yes, at this head | yes | only needs pointers changed in this pull request |
| §7.7 | AdicSpacesPartIV §R4.4a | yes, added by this pull request (README line 430) | yes: SmRig_{/X,ét} for X locally of finite type over Spa(K, K°), any K; for X=Spa(K, K°) the site of smooth rigid K-spaces; sheafification in universe u+1 | not listed in the contracts (C01) |

- Change: 2 lines of the README replaced (statement and *Needs:* of §7.7). No heading, layer or Lean declaration removed, added or restated; the 7 layers at c50442c are all kept with their subjects.
- Previous review (at 00ef3d5): no findings. Its C01 (new supplier absent from the contracts) is not repaired and is C01 here; its C02 and C03, on untouched text, are C02 and C03 here. Between that head and this one the folder did not change; §R4.4a changed only by gaining a source locator on its last sentence.
- Seeded sample: none of its targets lies in changed or affected text; none was re-read this round.
- Cross-roadmap citations resolved: 2 rows above. Ownership: searched main and the open heads for SmRig, "big smooth étale" and "big étale site of smooth rigid"; only AdicSpacesPartIV §R4.4a states the site, and the only other hits are this roadmap's own §7.7 and its summary.
- Dependency check: `depcheck: 26 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIV is on main and its README cites ClassicalAdicEtaleCohomologyPartII nowhere.
- Automatic checks: all passed at this head. No file outside the pull request's own folders changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, and no error. The file is unchanged since main. Its docstring's statement that §7.7 is not statable (no big smooth rigid étale site, no proper higher direct-image sheaf) still holds: §R4.4a is a README target, not a declaration.
- Pull-request text: "ClassicalAdicEtaleCohomologyPartII §7.7 takes its big smooth étale site from AdicSpacesPartIV §R4.4a", and the sentence that each citation is also added to the section's *Needs:* line, agree with the head. The description beyond the quoted part was not read.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV (and AdicSpacesPartIV §R4.4a, the new supplier); nothing shared. Open pull requests #4629 and #5417 also change this folder and merge cleanly with this head.
- Source independence: changed passages only; the 2 changed lines add a section citation and share no wording with any source. Largest share Z, 65 of the 145 line-tagged locators. Arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–5 are the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 is the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 is the input Heuer's p-adic Simpson correspondence uses (2025, H, Proposition 2.18). Rests on the README summary and its source list.

## Not verifiable

- H (Heuer 2025), Proposition 2.18 at the locator of §7.7: the source is settled as uncertified, so whether Heuer's site has exactly the jointly surjective étale coverings of §R4.4a was not compared with the text.

## Source issues

- none

## For the human reviewers

- none
