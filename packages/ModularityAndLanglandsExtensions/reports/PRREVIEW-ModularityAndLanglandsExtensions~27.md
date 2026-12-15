# Review of ModularityAndLanglandsExtensions (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the review of `6dc83a9`, and this round read the pull request's title and description, as they stand now, against the head. Every sentence that can be checked against the change (the counts of gaps, units, suppliers, consumers and files, the new sentence on `AnticyclotomicLocalUnits/Suggested.lean`, and what is said of this roadmap's §2.54) agrees with it. No finding and no small correction; one format note carried over, not blocking. Nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## N01 — In §2.54 `ρ̄₂` is the irreducible quotient, while in §2.53's lifting theorem `ρ̄₂` is the extension

§2.54 (line 1267) applies §2.53's theorem "relative to those of `ρ₂`", where `ρ₂` plays the part of §2.53's α and §2.53's `ρ̄₂` is the middle term. Saying "`ρ₂` in the role of α" would let a reader match the two statements.

## Previous findings

- none: the previous report (at `6dc83a9`) had no finding. Its other remarks:
- C01 (of the review that raised D01) — not repaired: deferred (D01)
- N01 — not repaired: "relative to those of `ρ₂`" (line 1267); N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54, third Check (cited by the description and its table of new units) | `K=ℚ_3`, `n=2`, weights `(b,b)` on `ℚ_9`; also `p=2` | exponent on `𝔽_9^×` is `−4b`; Frobenius conjugate `−12b ≡ −4b` mod 8; for `p=2`, `−3b ≡ 0` mod 3 | character Frobenius-invariant, induction reducible, as the Check says | none |
| §2.54, second Check | `K=ℚ_p`, `ρ̄=1⊕ω̄⁻¹`, lift `1⊕ε⁻¹`, `HT(ε)=−1` | weights `0` and `1`, distinct; sum of two crystalline characters | regular, diagonalizable | none |
| Description and title: "45 gap declarations become ordinary citations" | distinct `gap:` slugs per changed README, merge base `72435ad` against head | 12+2+13+1+3+4+8+2 = 45 over eight consumers (one consumer keeps 1 of 3); 25+2+1+17 = 45 | agrees | none |
| Description: "35 new units in 16 supplier roadmaps"; "README files (24) and eight Lean files" | unit headings added against the merge base; files changed | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 in 16 roadmaps; 32 files: 24 READMEs, 8 `Suggested.lean`, all in the 24 named folders | agrees | none |
| Description: `AnticyclotomicLocalUnits/Suggested.lean` no longer states `exists_auxiliaryQuadraticField` | the file's diff; the pinned Tau Ceti; that README's §4.1 | declaration removed, docstring says no headline stated; pin has `TauCeti.NumberField.exists_auxiliaryQuadraticField (p) (hp : p.Prime) (hp2 : p ≠ 2)` with the same conclusion; §4.1 names it | agrees | none |
| Description: row "ModularityAndLanglandsExtensions, §2.54, CompletedCohomologyAndLocalGlobalCompatibilityPartII" | the folder's diff against the merge base; the consumer's README | one unit §2.54 at the end of Layer 2, one contracts subheading, two list lines extended; 22 insertions, 2 deletions; the consumer cites §2.54 | agrees | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes: four headings at this head, §3.6 "Labelled ordinary flags, characters and group-valued data" | yes: crystalline characters by their labelled weights | unchanged since `6dc83a9` |
| §2.54 | LocalGaloisDeformationRings §§3.4, 3.10, 6.8 | yes: "Potentially semistable deformation rings of fixed type"; "Regular crystalline generic fibres …"; "The relation "connects" between potentially crystalline lifts" | yes: crystalline lifting rings, regular generic fibres, the connects relation | unchanged since `6dc83a9`; headings read at this head, which also adds §1.26 there |

- Source locators checked against the text: none this round (no passage of the folder changed).
- Library declarations opened: 1, `TauCeti.NumberField.exists_auxiliaryQuadraticField` in `TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean` at the pin, for the description's new sentence. `Suggested.lean` of this folder is unchanged since the merge base.
- Cross-roadmap citations resolved: the 2 rows above, and the consumer's citations of this roadmap's sections in CompletedCohomologyAndLocalGlobalCompatibilityPartII; the citation search over `main` and the open heads lists none as found nowhere.
- Automatic checks: every check passed. Elaboration of `Suggested.lean`: `sorry` (line 65) the only warning. Dependency check: `depcheck: 29 roadmaps, 161 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Record: against the merge base the folder differs by §2.54, one contracts subheading and two list lines (22 insertions, 2 deletions); the 6 layers keep their ids and titles; no heading removed or renumbered.
- Outside the folder: against the merge base the pull request changes only the 24 roadmap folders it names as its own.
- Title and description, as far as quoted: the four description rows above; the eight Lean files changed are the eight the description describes (four restatements of library theorems dropped, among them the one new since the last reading; four `sorry` proofs given; one renaming of a deprecated lemma; two docstrings); the 13 rows of "Declarations that are not closed" are 13.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII and PotentialAutomorphyInfrastructurePartII; nothing shared, as in the previous review. The open pull requests that conflict with this one do so in other folders, and the description states the order; another open pull request also adds a §SR.5.4 to SmoothRepresentationsOfLocalGroups, so the second to merge renumbers its addition and its citations (the description says so; a matter for that folder's review). No id this README cites is dropped by an open pull request.

Source independence: changed passages only; none changed, so 0 passages compared with 0 sources this round; largest share and contents as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: §2.54 is Emerton–Gee's Theorem 6.4.4(1) (2023), the lift that removes the potential-diagonalizability hypothesis from the patching construction of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin as CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 uses it. Rests on README §2.54, the consumer's §1.2 and emerton-gee-2023.

## Not verifiable

- The part of the description after the quoted text (from "Notes for review" on) is outside this check.
- The description's statements about the mathematics of other folders' new sections were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
