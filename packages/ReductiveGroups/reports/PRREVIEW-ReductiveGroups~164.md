# Review of ReductiveGroups (pull request #6318 at ca49325)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 6 lines changed since `1664d81`, and a check of the pull request's title and description against this head. The change makes the one repair the previous review asked for in this folder: the *Needs:* line of §9D.10 and the contract *From TauCetiRoadmap.SchemeAndStackFoundations* now cite SchemeAndStackFoundations §2.3 for the exact sequence of torsor classes and its connecting map, and §2.3 on main states exactly what the route uses. The title and description agree with the head. No finding; one small correction (the id §9D.10 is also added by another open pull request, which the description already says) and three format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different section under the same id §9D.10

The pull request #3027 still appends `### 9D.10 Unitary groups of Hermitian spaces` after §9D.9 (line 6269 of this README at its head), and its head conflicts with this one in this file. The second to merge renumbers its addition and its citations. The description of this pull request says so already; nothing in this folder needs to change.

## N01 — No test separates equivalence classes of inner twists from isomorphism classes of groups

Unchanged from the previous review. For `GL₃` over a p-adic field, `H¹(F, PGL₃) = ℤ/3` gives three classes (`M₃(F)`, D and `D^op` for D of invariant 1/3) but two groups, since `x ↦ x⁻¹` is an F-isomorphism `D^× ≅ (D^op)^×` that is outer over `F^sep`. It would also be a negative control for the last sentence of the route, which holds for quasi-split groups only.

## N02 — §9D.10 cites no source

Unchanged; the derivation is complete, so none is required. Conrad, *Reductive Group Schemes*, Propositions 7.2.2 (p. 252), 7.2.11 (p. 258) and 7.2.12 (pp. 258–259) would give locators for the fibres of `H¹(k, Aut) → H¹(k, Out)` and for the existence and uniqueness up to isomorphism of the quasi-split inner form.

## N03 — The Downstream consumers section does not name the consumer of §9D.10

Unchanged. LanglandsParametersAndPacketsDictionary uses §9D.10 in its §§1.1–1.2; one sentence under Downstream consumers would let a reader of this roadmap find it.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `1664d81`, had no finding (no R01); its other remarks are accounted for here.

- C01 (two sections numbered §9D.10) — not repaired: #3027 still adds `### 9D.10 Unitary groups of Hermitian spaces`; written again as C01, nothing to change in this folder.
- C02 (the route's exact sequence not cited) — repaired: "…forms by nonabelian H¹, and §2.3 for the exact sequence of torsor classes and its connecting map", and the contract sentence "Section 2.3 supplies … §9D.10 uses it for the quasi-split inner form". The repair introduces no new problem.
- C03 — not repaired: deferred (D01).
- N01, N02, N03 — not taken up; written again as format notes.

## Verified sound

### Adversarial table (the statement the changed text cites)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Contract and *Needs:*: SchemeAndStackFoundations §2.3 gives `1 → A(C) → B(C) → Q(C) → H¹(A) → H¹(B) → H¹(Q)` exact as pointed sets, with connecting map; applied to `1 → G*_ad → Aut(G*) → Out(G*) → 1` | `GL₂` over ℝ; `U(1,1)` over ℝ; `D^×` of invariant 1/3 | `H¹(ℝ,PGL₂)` = 2 points ↪ 4 forms `{GL₂, ℍ^×, U(2), U(1,1)}`, fibre over trivial class of `H¹(ℝ,ℤ/2)` is `{GL₂, ℍ^×}`; twisted fibre `{U(1,1), U(2)}` = `H¹(ℝ, PU(1,1))`, 2 points; for `D^×`, `Aut(F) → Out(F) = ℤ/2` not onto, kernel 2 points | holds; existence uses exactness at `H¹(B)`, uniqueness at `H¹(A)` and at `Q(C)`; quasi-split needed | none |

The rows for the statements of §9D.10 itself stand as in the previous review, of `1664d81`: the diff changes no statement.

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9D.10 | SchemeAndStackFoundations §§1.13–1.16 | yes, on main (README lines 3333, 3395, 3463, 3553) | yes, as in the previous review | unchanged citation |
| §9D.10 | SchemeAndStackFoundations §2.3 | yes, on main (README line 4603) | yes: `connecting` (a section of Q goes to its torsor of lifts) and `exact_sequence`, for sheaves of groups on a site, exact as pointed sets | the new citation; §1.15 names §2.3's `NonabelianH1` as its carrier, so the two agree |
| §9D.10 | ModularCurves §0.5 | yes, on main | yes, as in the previous review | unchanged citation |

- Changed passages: two, both read in full (the contract sentence at lines 1196–1198, the *Needs:* line at lines 5880–5883); every line is within 100 characters; no old line of another unit changed. Against `main` the folder's change is two hunks, 69 insertions and no deletion: §9D.10 and the contract sentence.
- Cross-roadmap citations resolved on main (0845513): SchemeAndStackFoundations §§1.13–1.16 and 2.3, ModularCurves §0.5. The citation resolver lists no cross-roadmap citation of this README as unfound.
- Library: no library declaration is named by the changed text. `Suggested.lean` is unchanged; Layer 9D has no signatures there.
- Title and description, read against the head: the statement that ReductiveGroups gains §9D.10 "at the end of a layer" and "a sentence added to the ReductiveGroups supplier contract *From TauCetiRoadmap.SchemeAndStackFoundations* naming SchemeAndStackFoundations §2.3" matches the two hunks; the sentence on #3027 matches that head; no section, headline or declaration of this folder is removed, and no supplier is added beyond a section of one already named. Nothing to correct for this folder.
- Seeded sample (§§1.1, 3.1–3.5, 4.3, 6.1–6.3, 7.2–7.4, 8.1–8.2): none falls in the changed passages; not re-verified.
- Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed on this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroups/Suggested.lean` exits 0 with 13 `sorry` warnings and nothing else.
- Ownership: EndoscopicTransferAndUnitaryTraceComparison §1.6 on main does not yet cite §9D.10 (D01 stands); the §9D.10 of #3027 (C01).

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras, FlagVarieties as in the previous review; nothing shared with the changed passages. The exact sequence of torsor classes is owned by SchemeAndStackFoundations §2.3 and is cited, not restated.

Source independence: changed passages only; 2 passages (the contract sentence, the *Needs:* clause) compared with SchemeAndStackFoundations §2.3 and with 1 source (conrad-rgs §7.2), none shared beyond the formula of the exact sequence, which the mathematics forces; the changed passages cite no source, so no source has a share of their locators; arrangement not compared (no layer added, removed or reordered).

Research link: §9D.10 states over every field the inner forms and quasi-split inner form of Conrad, Reductive Group Schemes (2014), §7.2, which Kaletha's rigid inner forms (2016) and the local Langlands vocabulary of LanglandsParametersAndPacketsDictionary refine. Rests on conrad-rgs §7.2, read in the previous review, and on that README's citations of Kaletha.

## Not verifiable

- Kaletha, *Rigid inner forms of real and p-adic groups*, and Labesse, *Cohomologie, stabilisation et changement de base*, cited by the neighbouring roadmaps for inner twists, are not in the sources cache; §9D.10 cites neither.

Automatic checks set aside as false positives: a run of the checks by hand on this folder alone reports the three files of LanglandsParametersAndPacketsDictionary as changes outside the folder; that folder is the pull request's own new roadmap, not an outside change.

## Source issues

- none

## For the human reviewers

- none
