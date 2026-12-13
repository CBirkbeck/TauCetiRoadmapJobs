# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at e12f7ae)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f57e67f`, so this round reads the pull request's title and description, which did change (37 gaps, 35 new units in 16 suppliers, 24 READMEs), against this head. Accepted: there is no finding; the new counts agree with the diff and every sentence about this folder holds at this head. Two format notes on untouched text are carried over and one question on a sentence of the description about other pull requests is asked again; none blocks, and nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## Questions for the author

- The note "Other open pull requests that edit these READMEs" still says that #4628 and #4629 "edit twelve of them". The previous review counted 16 of the then 23 READMEs changed by each; the pull request now changes 24 READMEs. Is "twelve" left from an earlier head? I did not recount at the present heads of #4628 and #4629, and the note lies past the point where the copy of the description given to this review is cut, so it is not raised as a correction.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes and question are accounted for here.

- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.

## Verified sound

The diff since `f57e67f` changes no line of this folder; the rows are for what the title and description state, and for one statement they cite.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title: "Close 37 declared supplier gaps" | distinct `gap:` tokens per changed README, merge base `d2ef351` against head | removed 2+2+13+3+3+4+8+2 = 37 in 8 consumers, 0 added; description's split 25+4+1+7 = 37 | Pass | None |
| Description: split of the 37 | tokens removed, by what each now cites | new units 1+2+10+2+3+5+2 = 25; on `main` 2+1+1 = 4; Tau Ceti 1; stated in a consumer 3+1+2+1 = 7 | Pass | None |
| Description: "35 new units in 16 supplier roadmaps", "README files (24) and four Lean files" | table of new units; each id searched as a heading at head; diffstat | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 in 16 rows, all 35 headings found; 28 files = 24 READMEs + 4 Lean | Pass | None |
| Description: this folder's row "§1.4, §1.6, §4.6" for EllipticCurveModularityTotallyReal (§1.4) and CMRankZeroConverse (§§1.6, 4.6, token kept); "§1.4 is followed by §1.6" | headings at head; `1.5` in the README; consumers at head | headings at lines 203, 224, 567; no §1.5 heading, `1.5` only in "ModularCurvesPartII §§1.1–1.5" (lines 784, 914); folder diff 74 insertions, 2 deletions, 0 headings removed; CMRankZeroConverse not in the diff, keeps `cube-sum-full-cm` (3 uses) and `theta-induction-arbitrary-cm-curve` (3) | Pass | None |
| Description: GL2ModularityLifting row "§§5.19–5.22", `gap:totally-real-weight-two-lifting` → §5.19; EllipticCurveModularityTotallyReal §2.4 from R17.5.13, R17.5.14 | both READMEs at head | headings 5.19–5.22 at lines 1253, 1272, 1295, 1310; EllipticCurveModularityTotallyReal has 0 `gap:` tokens (3 removed), cites §5.19 and R17.5.13–R17.5.14 for §2.4 | Pass | None |
| Description: "§2.2 states reciprocity only for automorphisms fixing the reflex field"; ArithmeticKTheoryPartII keeps `cm-arbitrary-automorphism` | ArithmeticKTheoryPartII at head | token occurs 3 times; its tokens 12 → 10; the one line it changed since `f57e67f` is its SchemeKTheoryOperations §6.14 contract, not this roadmap's | Pass | None |
| §1.6 (cited by the description as stated for CMRankZeroConverse) | `y²=x³+1`, `[ζ](x,y)=(ζx,y)` | `(ζx)³+1=x³+1`; `[ζ]^*(dx/y)=ζ·dx/y`, so `ζ²+ζ+1` acts by 0; `deg(1−ζ)=N(1−ζ)=1+1+1=3`; `disc ℤ[ζ]=−3` | Pass | None |

The rows of the earlier reviews for the untouched statements (the two headline theorems and the Checks of §§1.4, 1.6, 4.6) stand as in the previous review, of `f57e67f`.

No section of this folder changed in this round. Of the lines changed outside it since `f57e67f`, those of EllipticCurveModularityTotallyReal that name this roadmap (its §§1.4 and 4.1) are unchanged context or leave the citation as it was. The citations of the sections this pull request adds were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.3.5, R16.5.3, R16.6.1, R17.4.16 | yes, all five headings | yes, as in the earlier reviews; neither side changed since | — |
| §4.6 | AutomorphicGaloisRepresentations §1.5 | yes, "Rank-two newform realisation" | yes, unchanged | — |
| §4.6 | ArithmeticGaloisRepresentations §§3.5, 5.1, 5.3 | yes | yes, unchanged | — |
| Downstream consumers | CMRankZeroConverse §§4.1–4.2, §6.3 | yes | yes; its two tokens on this roadmap stand | — |
| Downstream consumers | EllipticCurveModularityTotallyReal §4.3 | yes | yes: cites §1.4, part 4, in its statement and Needs line | — |

- Source locators read against the text: 0; the folder did not change and the description cites no source for it.
- Library declarations opened at the pin: 0 new; `Suggested.lean` was elaborated again.
- Cross-roadmap citations resolved: 13 section ids in 5 roadmaps, each heading found at this head; the 35 new-unit headings of the description's table found in 16 suppliers.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95). Dependency check output: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed or retitled, three are added (§§1.4, 1.6, 4.6), no Lean declaration changes. Nothing changes outside the folders the pull request names as its own.
- Title and description: every sentence about this folder was read against the head (the title's count, the three new units and what they are for, the skipped id 1.5, the contract ArithmeticKTheoryPartII keeps and its reason, the tokens kept). None is contradicted. The description lists this folder as also changed by #4628, #4629 and #5417 and states the order rule (whichever merges second is rebased on the first).
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. #4629 conflicts in this README and the description names it with an order. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856: the second to merge renumbers its addition and its citations (not this folder's section).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The locators of the seeded sample were not re-read: no sampled target lies in a changed passage (the folder has no changed line), and §1.6, the one sampled target the pull request adds, was checked by computation only.
- The description's statements about other folders (the reasons given for the 14 declarations left open, the notes on corrected supplier sentences) were read only where they name this README; they are for those folders' reviews.

## Source issues

- none

## For the human reviewers

- none
