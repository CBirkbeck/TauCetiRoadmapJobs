# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e12f7ae`, so this round reads the pull request's title and description, which did change (47 gaps instead of 37, ArithmeticKTheoryPartII now stating its ten remaining contracts itself, among them CM reciprocity for arbitrary automorphisms as its §5.5), against this head. Accepted: there is no finding; the new counts agree with the diff, and every sentence about this folder, including the one on what §2.2 covers, holds at this head. Two format notes on untouched text are carried over and one question on a sentence of the description about other pull requests is asked again; none blocks, and nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## Questions for the author

- The note "Other open pull requests that edit these READMEs" said, when last read, that #4628 and #4629 "edit twelve of them", while the pull request changes 24 READMEs. Is "twelve" left from an earlier head? The note lies past the point where the copy of the description given to this review is cut, and I did not recount at the present heads of #4628 and #4629, so it is not raised as a correction.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes and question are accounted for here.

- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.

## Verified sound

The diff since `e12f7ae` changes no line of this folder; the rows are for what the title and description state, and for the statement of this roadmap that the changed text outside the folder cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title: "Close 47 declared supplier gaps" | distinct `gap:` tokens per changed README, merge base `d2ef351` against head | removed 12+2+13+3+3+4+8+2 = 47 in 8 consumers, 0 added; description's split 25+4+1+17 = 47 | Pass | None |
| Description: "17 of sections that their consumers now state themselves" | the description's own enumeration | 3 (CompletedCohomology… PartII) + 1 (EllipticCurveModularityPartII) + 2 (IntegralIwasawaTheoryPartII) + 1 (EllipticCurveModularityTotallyReal) + 10 (ArithmeticKTheoryPartII) = 17 | Pass | None |
| Description: "ArithmeticKTheoryPartII's remaining ten"; "These 13 stay declared" | tokens of ArithmeticKTheoryPartII; rows of the table | 12 → 0 tokens: 10 stated in it, 1 on `main` (SchemeKTheoryOperations §6.14), 1 new unit (IntegralIwasawaTheory §12.7); table has 13 rows, none of ArithmeticKTheoryPartII | Pass | None |
| Description: "README files (24) and four Lean files"; "35 new units in 16 supplier roadmaps" | diffstat; the table of new units | 28 files = 24 READMEs + 4 Lean; rows sum 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 in 16 rows | Pass | None |
| Description: this folder's row "§1.4, §1.6, §4.6"; "§1.4 is followed by §1.6" | headings at head, folder diff against the merge base | three headings added, none removed; 74 insertions, 2 deletions; no Lean declaration changed | Pass | None |
| Description: "ComplexMultiplicationAndExplicitReciprocity §2.2 states reciprocity only for automorphisms fixing the reflex field"; §5.5 "belongs to Layer 2" | §2.2 at head (line 296); Layer 2 title | §2.2 takes `σ∈Aut(ℂ/E*)` with `Art(t)=σ` on `E*ab`; Layer 2 is "Polarized lattices and explicit reciprocity"; no statement here for σ not fixing `E*` | Pass | None |
| §2.2, elliptic case, "the lattice is `a⁻¹I` under arithmetic `Art(a)`" (cited by the new Check of ArithmeticKTheoryPartII §5.1 and the description's note on the Artin formula) | `E=ℚ(√−23)`, `I=O_E`, `𝔭∣2`, `σ=Frob_𝔭` | `−23≡1 mod 8`, so 2 splits; `x²+xy+6y²` takes 1, 4, 6, 8, … and never 2, so `𝔭` is not principal; `h=3`; conjugate is `ℂ/𝔭⁻¹`, class `[𝔭]⁻¹≠[𝔭]` since the order is 3 | Pass | None |

The rows of the earlier reviews for the untouched statements (the two headline theorems and the Checks of §§1.4, 1.6, 4.6) stand as in the previous review, of `e12f7ae`.

No section of this folder changed in this round. Outside it, the lines changed since `e12f7ae` that name this roadmap are in ArithmeticKTheoryPartII (its §§5.1, 5.5, Layer 5 Dependencies, and the removed contract); EllipticCurveModularityTotallyReal changed no line that names it. Those citations, resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ArithmeticKTheoryPartII §5.5 | ComplexMultiplicationAndExplicitReciprocity §1.2 | yes, "Serre tensoring by a CM ideal" | yes: the tensor `L⊗X` by an invertible module | — |
| ArithmeticKTheoryPartII §5.5 | ComplexMultiplicationAndExplicitReciprocity §2.1 | yes, "Polarized classification in every dimension" | yes: polarized lattices with CM action and their classification | — |
| ArithmeticKTheoryPartII §5.5 | ComplexMultiplicationAndExplicitReciprocity §2.2 | yes, "Reflex ideals, torsion and polarization" | yes, for σ fixing the reflex field only, as §5.5 itself says; the case of every σ is §5.5's own statement | no second owner: this README states nothing for σ outside `Aut(ℂ/E*)` |
| ArithmeticKTheoryPartII §5.1 (Check) | ComplexMultiplicationAndExplicitReciprocity §2.2, elliptic case | yes, line 319 | yes: lattice `a⁻¹I` under arithmetic `Art(a)` | value recomputed above |

- Source locators read against the text: 0; the folder did not change and the description cites no source for it.
- Library declarations opened at the pin: 0 new; `Suggested.lean` was elaborated again.
- Cross-roadmap citations resolved: 4 (table above), each heading found at this head; this README does not cite ArithmeticKTheoryPartII.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95). Dependency check output: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed or retitled, three are added (§§1.4, 1.6, 4.6), no Lean declaration changes. Nothing changes outside the folders the pull request names as its own.
- Title and description: every sentence about this folder was read against the head (the title's count, the three new units and what they are for, the skipped id 1.5, what §2.2 covers and why §5.5 is stated in ArithmeticKTheoryPartII, the normalisation in the note on the Artin formula). None is contradicted.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. #4629 conflicts in this README and the description, as last read, names it with an order. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856: the second to merge renumbers its addition and its citations (not this folder's section).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The locators of the seeded sample were not re-read: no sampled target lies in a changed passage (the folder has no changed line).
- The description's statements about other folders (the reasons given for the 13 declarations left open, the notes on corrected supplier sentences, the mathematics of ArithmeticKTheoryPartII §5.5 for σ not fixing the reflex field) were read only where they name this README; they are for those folders' reviews. The description past the point where the copy given to this review is cut was not read.

## Source issues

- none

## For the human reviewers

- none
