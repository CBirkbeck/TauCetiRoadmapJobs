# Review of ClassicalAdicEtaleCohomologyPartII (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `17bb72a`, and of the pull request's title and description against this head. The change adds the supplier-contract subsection for AdicSpacesPartIV and names §R4.4a in the Dependencies of Layer 7, which repairs the one correction of the previous review that this pull request caused; the new contract agrees, clause by clause, with §R4.4a as it stands at this head. There are no findings. Two small corrections on untouched text are carried over, neither blocking (the eleven supplier gaps inherited from main, and the extraction line numbers in locators). Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts still carry eleven supplier gaps inherited from main

The contracts state eleven statements as "What <Supplier> must provide (gap:…)":

- `valuation-formal-proper-mapping`, `finite-formal-quotients` and `polystable-uniformization-zigzag`, for AdicSpacesPartIII (lines 1224–1234);
- `finite-branched-covers` and `proper-generic-smoothness`, for AdicSpacesPartV (lines 1286–1288);
- `valuation-upper-shriek`, `valuation-duality-amplitude` and `valuation-canonical-reflexivity`, for SchemeAndStackFoundations (lines 1304–1308);
- `general-nearby-coherence` and `integral-toric-field-extension`, for PadicHodgeTheory (lines 1332–1334);
- `quasi-excellent-direct-images`, for EtaleCohomologyFoundations (line 1358).

The repair would state each one in its supplier as a new section at the end of the layer the contract names, and cite it by its id; a statement special to this roadmap could be stated here instead. All eleven were already on main, so this does not block and is not asked of this pull request.

## C02 — Untouched text: 145 source locators in the README end with a line number of a text extraction that no reader can resolve

Examples are "Z line 831" in §1.1 and "BH line 1102" in §7.5; "H line 802" stands in the statement of §7.7 (line 1150), which this pull request edits. They sit on 92 lines. A reader holding the arXiv or published text has no such line numbers. Each stands beside a theorem number and a printed page, which locate the statement without it, so deleting the "<key> line N" parts loses nothing. On line 1150 it could be done in this pull request, since the line is already edited.

## Previous findings

The previous report (at `17bb72a`) had no finding R01, R02, …; its three small corrections are accounted for here.

- C01 of the previous report — repaired: "### From TauCetiRoadmap.AdicSpacesPartIV … Section R4.4a supplies the big smooth étale site of an adic space X locally of finite type over Spa(K, K°)"; Layer 7 Dependencies now name "AdicSpacesPartIV §R4.4a for the big smooth étale site of §7.7".
- C02 of the previous report — not repaired (untouched text, inherited from main): C01 above.
- C03 of the previous report — not repaired (untouched text): C02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| New contract "From TauCetiRoadmap.AdicSpacesPartIV" against AdicSpacesPartIV §R4.4a | each of its four clauses read against §R4.4a (README line 430 at this head) | objects: smooth over X, all X-morphisms (same); coverings: jointly surjective étale families (same); sheaves in universe u+1 (same); small site full, inclusion continuous and cocontinuous (same, part (b)); X=Spa(K,K°) gives SmRig_{K,ét} (same, last sentence) | contract states nothing §R4.4a does not | none |
| §7.7 (cited by the changed text) at X=Spa K, K algebraically closed | Z=∅; Z=pt; Z two points; n=1 | ∅: all sheaves 0. pt: R⁰=ℤ/n, Rᵐ=0 for m>0. Two points: R⁰=(ℤ/n)². n=1: coefficient ring 0, all 0. §R4.4a Check: every covering sieve of Spa K is maximal, so the value at Spa K is Hᵐ(Z,ℤ/n) | consistent with the contract's "K complete algebraically closed over ℚ_p" | none |
| Contract clause "sheafification exists" in the next universe | X=∅; K=ℚ_p, L=ℚ_p(√p) | ∅ covered by the empty family; Spa L→Spa ℚ_p a covering with no section, so the sieve is not maximal over non-closed K | the contract's restriction of §7.7 to algebraically closed K matters | none |

The rows for untouched statements stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7 Dependencies (for §7.7) | AdicSpacesPartIV §R4.4a | yes, at this head (added by this pull request; unchanged since `17bb72a`) | yes: the big smooth étale site SmRig_{/X,ét} for X locally of finite type over Spa(K, K°) | now listed in the supplier contracts |
| Supplier contract "From TauCetiRoadmap.AdicSpacesPartIV" | AdicSpacesPartIV §R4.4a | yes | yes: site, coverings, universe of sheaves, inclusion of the small étale site | — |

- Change since `17bb72a`: 1 line of the README replaced (Layer 7 Dependencies) and 4 added (the contract subsection). No statement, heading of a layer, or Lean declaration changed; against the merge base the 7 layers keep their ids and subjects.
- Cross-roadmap citations resolved: 2 rows above; §7.7's own citations (lines 1150 and 1162) are unchanged since the previous review.
- Seeded sample: none of its targets lies in the changed lines or in text they cite; none was re-read this round.
- Dependency check: `depcheck: 33 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIV is on main and its README names ClassicalAdicEtaleCohomologyPartII nowhere.
- Automatic checks: all passed at this head. No file outside the pull request's own folders changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, and no error. The file is unchanged since main; its 8 elaborated signatures are as in the previous review. Its docstring's statement that §7.7 is not statable still holds: §R4.4a is a README target, not a declaration.
- Pull-request text: title and description read against this head. For this folder the description's "ClassicalAdicEtaleCohomologyPartII §7.7 takes its big smooth étale site from AdicSpacesPartIV §R4.4a" and its Bookkeeping sentence that Dependencies and supplier contracts name the new sections are now both true here; the folder's change (a supplier added, no section, headline or declaration removed or renumbered) is stated. The table's seventeen rows match the title's count. The shared-folder paragraph of the description states the order against the two other open pull requests that change this folder.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV (and AdicSpacesPartIV §R4.4a, the new supplier); nothing shared.

Source independence: changed passages only; the 5 added lines were compared with AdicSpacesPartIV §R4.4a (the only text they restate, a roadmap section, not a source) and share no wording with any source; largest share Z, 65 of the 145 line-tagged locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 are the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 is the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 is the input Heuer's p-adic Simpson correspondence uses (2025, H, Proposition 2.18). Rests on the README summary and its source list.

## Not verifiable

- H (Heuer 2025), Proposition 2.18 at the locator of §7.7: the source is settled as uncertified, so whether Heuer's site has exactly the jointly surjective étale coverings of §R4.4a was not compared with the text.

## Source issues

- none

## For the human reviewers

- none
