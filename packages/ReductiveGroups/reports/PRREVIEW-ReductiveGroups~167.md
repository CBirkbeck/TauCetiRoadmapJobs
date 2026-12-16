# Review of ReductiveGroups (pull request #6318 at 695983c)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of 0 changed lines since `ca49325`, together with a check of the pull request's title and description against this head. The folder is unchanged; §9D.10 and the contract sentence stand as accepted, and the sections they cite are still on main with the statements they use. There is no finding. One small correction: the description names #3027 as the other pull request adding a §9D.10 to ReductiveGroups, but #6701 now adds one as well. Three format notes are carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description names one other pull request that adds a §9D.10 to ReductiveGroups; there are now two

A reader of the description learns that only #3027 competes for the id, so the author of #6701 and a maintainer ordering the merges are not told that this pull request's §9D.10 and its citations may have to be renumbered against #6701 too. The description says: "#3027 also adds a section numbered §9D.10 to ReductiveGroups; whichever of the two merges second renumbers its addition and the citations of it." At their heads both #3027 and #6701 (`6e8ac8e`) append `### 9D.10 Unitary groups of Hermitian spaces` after §9D.9 (line 6270 of `TauCetiRoadmap/ReductiveGroups/README.md` at each head), and each head conflicts with this one in that file.

The text that would be right: "#3027 and #6701 each also add a section numbered §9D.10 to ReductiveGroups (the same section, *Unitary groups of Hermitian spaces*); the first of the three pull requests to merge keeps the id, and each later one renumbers its addition and the citations of it." Nothing in this folder needs to change.

## N01 — No test separates equivalence classes of inner twists from isomorphism classes of groups

Unchanged from the previous review. For `GL₃` over a p-adic field, `H¹(F, PGL₃) = ℤ/3` gives three classes (`M₃(F)`, D and `D^op` for D of invariant 1/3) but two groups, since `x ↦ x⁻¹` is an F-isomorphism `D^× ≅ (D^op)^×` that is outer over `F^sep`. It would also be a negative control for the last sentence of the route, which holds for quasi-split groups only.

## N02 — §9D.10 cites no source

Unchanged; the derivation is complete, so none is required. Conrad, *Reductive Group Schemes*, Propositions 7.2.2 (p. 252), 7.2.11 (p. 258) and 7.2.12 (pp. 258–259) would give locators for the fibres of `H¹(k, Aut) → H¹(k, Out)` and for the existence and uniqueness up to isomorphism of the quasi-split inner form.

## N03 — The Downstream consumers section does not name the consumer of §9D.10

Unchanged. LanglandsParametersAndPacketsDictionary uses §9D.10 in its §§1.1–1.2 and four later sections; one sentence under Downstream consumers would let a reader of this roadmap find it.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `ca49325`, had no finding (no R01); its other remarks are accounted for here.

- C01 (two sections numbered §9D.10) — not repaired, and now wider: #3027 and #6701 both add `### 9D.10 Unitary groups of Hermitian spaces`; the description names only #3027. Written again as C01.
- N01, N02, N03 — not taken up (the folder did not change); written again as format notes.

## Verified sound

### Adversarial table (a statement the description's sentence on §9D.10 cites; the diff changes no statement)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §9D.10: inner twists of G up to equivalence ↔ `H¹(F, G_ad)`; inner automorphisms are points of `G_ad`, not images of `G(F^sep)` | `GL₂` over a nonarchimedean local field; a torus; `SL_p` over separably closed F of characteristic p, `F ≠ F^p` | `H¹(F, PGL₂) = Br(F)[2] = ℤ/2`: 2 classes (`GL₂`, `D^×`). Torus: `G_ad = 1`, 1 class. `PGL_p(F)/im SL_p(F) = H¹_fppf(F, μ_p) = F^×/F^×p ≠ 1` | holds; the description's "inner twists over an arbitrary field" matches | none |

The rows for the other statements stand as in the previous review, of `ca49325`: the folder is unchanged.

### Supplier citations of §9D.10 (unchanged section; resolved again on main)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9D.10 | SchemeAndStackFoundations §§1.13–1.16 | yes, on main (README lines 3333, 3395, 3463, 3553) | yes, as in the previous review | unchanged |
| §9D.10 | SchemeAndStackFoundations §2.3 | yes, on main (README line 4603) | yes: connecting map and exact sequence of pointed sets | unchanged |
| §9D.10 | ModularCurves §0.5 | yes, on main (README line 604) | yes, as in the previous review | unchanged |

- Changed passages: none. `git diff ca49325 695983c` touches only `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/README.md` (171 insertions, 42 deletions), the pull request's own new roadmap. Against `main` this folder's change is still two hunks, 69 insertions and no deletion.
- Cross-roadmap citations resolved on main (8cfa2e6): 3 (table above). In-folder ids the section needs (§§9D.3, 9D.4, 9D.5, 9D.8, Layer 7): all present at this head. The lines of LanglandsParametersAndPacketsDictionary changed since `ca49325` cite ReductiveGroups §7.2 and §9B.6 beside §9D.10; all three ids exist at this head.
- Title and description, read against the head: "ReductiveGroups §9D.10 (inner twists over an arbitrary field) … a new section at the end of a layer" and "a sentence added to the ReductiveGroups supplier contract *From TauCetiRoadmap.SchemeAndStackFoundations* naming SchemeAndStackFoundations §2.3" match the two hunks; "outside the roadmap's folder the diff has only the two supplier additions" matches the diff (5 files: the new folder's three, and the two supplier READMEs); no section, headline or declaration of this folder is removed; no supplier added beyond a section of one already named. One omission, C01. The description's validation sentences concern the new roadmap's `Suggested.lean`, not this folder's.
- Overlaps checked at the heads: #3027 and #6701 add §9D.10 (C01) and conflict in this README; #2450, #4629, #5417, #6303, #6682 merge cleanly with this head. No id this README cites is dropped by an open pull request; this pull request drops none.
- Seeded sample (§§1.1, 3.1, 3.2, 3.4, 4.1–4.3, 6.1–6.3, 7.2–7.4, 8.1–8.2): none falls in a changed passage (there is none); not re-verified. No locator is flagged unverified by the changed text.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed on this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroups/Suggested.lean` exits 0 with 13 `sorry` warnings and nothing else. The file is unchanged; Layer 9D has no signatures there, so no `#check` comparison was needed.
- Ownership: EndoscopicTransferAndUnitaryTraceComparison §1.6 on main does not cite §9D.10 (D01 stands).

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras, FlagVarieties as in the previous review; nothing shared with the changed passages (there are none). The exact sequence of torsor classes is owned by SchemeAndStackFoundations §2.3 and is cited, not restated.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change since `ca49325` (the previous review compared the 2 changed passages with SchemeAndStackFoundations §2.3 and conrad-rgs §7.2, none shared); the changed passages cite no source, so no source has a share of their locators; arrangement not compared (no layer added, removed or reordered).

Research link: §9D.10 states over every field the inner forms and quasi-split inner form of Conrad, Reductive Group Schemes (2014), §7.2, which Kaletha's rigid inner forms (2016) and the local Langlands vocabulary of LanglandsParametersAndPacketsDictionary refine. Rests on conrad-rgs §7.2, read in an earlier review, and on that README's citations of Kaletha.

## Not verifiable

- Kaletha, *Rigid inner forms of real and p-adic groups*, and Labesse, *Cohomologie, stabilisation et changement de base*, cited by the neighbouring roadmaps for inner twists, are not in the sources cache; §9D.10 cites neither.

Automatic checks set aside as false positives: a run of the checks by hand on this folder alone reports the three files of LanglandsParametersAndPacketsDictionary as changes outside the folder; that folder is the pull request's own new roadmap, not an outside change.

## Source issues

- none

## For the human reviewers

- none
