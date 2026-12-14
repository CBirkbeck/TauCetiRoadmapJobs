# Review of ModularityAndLanglandsExtensions (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the review of `3d2f4bb`, and this round read the pull request's title and description against the head; every sentence that can be checked against the change (the counts of gaps, units, suppliers, consumers and files, and what is said of this roadmap's §2.54) agrees with it. No finding and no small correction; one format note carried over, not blocking. Nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## N01 — In §2.54 `ρ̄₂` is the irreducible quotient, while in §2.53's lifting theorem `ρ̄₂` is the extension

§2.54 (line 1267) applies §2.53's theorem "relative to those of `ρ₂`", where `ρ₂` plays the part of §2.53's α and §2.53's `ρ̄₂` is the middle term. Saying "`ρ₂` in the role of α" would let a reader match the two statements.

## Previous findings

- none: the previous report (at `3d2f4bb`) had no finding. Its other remarks:
- C01 — not repaired: deferred (D01)
- N01 — not repaired: "relative to those of `ρ₂`" (line 1267); N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54 (cited by the description and its table of new units), base-case twist | `p=2`, `K=ℚ_2`, `n=2`, weights `(b,b)`, `q=4`, `m=(0,1)` | new weights `(b, b−3)`, distinct; `σ(u)^{q−1}≡1` in a residue field of 4 elements, so the twist reduces to 1 | lift keeps `ψ̄`, regular; `p=2` included as stated | none |
| Description: "45 gap declarations become ordinary citations" | distinct `gap:` slugs per changed README, merge base against head | 12+2+13+1+3+4+8+2 over the eight consumers = 45; and 25+2+1+17 = 45 | agrees | none |
| Description: "35 new units in 16 supplier roadmaps"; "README files (24) and eight Lean files" | rows of the table of new units; files changed against the merge base | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 in 16 rows; 24 READMEs (16 suppliers, 8 consumers), 8 Lean files | agrees | none |
| Description: row "ModularityAndLanglandsExtensions, §2.54, CompletedCohomologyAndLocalGlobalCompatibilityPartII" | the folder's diff against the merge base; the consumer's needs lines | one new heading §2.54 at the end of Layer 2, 22 insertions, 2 deletions; the consumer's §1.2 needs line cites §2.54, its §5.2 cites §2.53 | agrees | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes: four headings, §3.6 "Labelled ordinary flags, characters and group-valued data" | yes: §3.6 characterises crystalline characters by their exponents on all units | unchanged since `3d2f4bb` |
| §2.54 | LocalGaloisDeformationRings §§3.4, 3.10, 6.8 | yes: "Potentially semistable deformation rings of fixed type"; "Regular crystalline generic fibres …"; "The relation "connects" between potentially crystalline lifts" | yes: crystalline lifting rings, regular generic fibres, the connects relation | unchanged since `3d2f4bb` |

- Source locators checked against the text: none this round (no passage of the folder changed; the title and description cite no source for this roadmap beyond §2.54's own heading).
- Library declarations opened: none; `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved: 2 rows above, and the consumer's citations of §§2.1, 2.53, 2.54 here (CompletedCohomologyAndLocalGlobalCompatibilityPartII §§1.2, 5.2 and its supplier contracts); the citation search over `main` and the open heads lists none as found nowhere.
- Automatic checks: every check passed. Elaboration of `Suggested.lean`: `sorry` (line 65) the only warning. Dependency check: `depcheck: 28 roadmaps, 159 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Record: against the merge base the folder differs by §2.54 and three list lines (22 insertions, 2 deletions); the 6 layers keep their ids and titles; no heading removed or renumbered.
- Outside the folder: the pull request changes only the 24 roadmap folders it names as its own.
- Title and description, as far as quoted: the four computed rows above; also the 13 rows of "Declarations that are not closed" and the count "8 more declarations … seven keep their token" (4+2+1, and one closed on `main`) are consistent with the text; the eight Lean files changed are the eight the description describes, each change as described (three restatements of library theorems dropped, four `sorry` proofs of IntegralIwasawaTheory given, two renamings of a deprecated lemma, two docstrings).

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII and PotentialAutomorphyInfrastructurePartII; nothing shared, as in the previous review. The open pull requests that conflict with this one do so in other folders; another open pull request also adds a §SR.5.4 to SmoothRepresentationsOfLocalGroups, so the second to merge renumbers its addition and its citations (a matter for that folder's review). No id this README cites is dropped by an open pull request.

Source independence: changed passages only; none changed, so 0 passages compared with 0 sources this round; largest share and contents as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: §2.54 is Emerton–Gee's Theorem 6.4.4(1) (2023), the lift that removes the potential-diagonalizability hypothesis from the patching construction of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin as CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 uses it. Rests on README §2.54, the consumer's §1.2 and emerton-gee-2023.

## Not verifiable

- The part of the description after the quoted text (from "Notes for review" on) was not available and was not checked.
- The description's statements about the mathematics of other folders' new sections were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
