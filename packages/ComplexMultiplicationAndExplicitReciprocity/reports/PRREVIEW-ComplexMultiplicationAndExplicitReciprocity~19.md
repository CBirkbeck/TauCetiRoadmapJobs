# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6dc83a9`, so this round reads the pull request's title and description against the head. Accepted: there is no finding and no small correction. Every sentence of the title and description that bears on this folder agrees with the head (three new sections §§1.4, 1.6 and 4.6, nothing removed or renumbered, no Lean declaration changed; 45 gap tokens removed, 24 READMEs and eight Lean files changed, the order with the other open revision of this README stated). Three format notes on text this pull request does not write are carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## N03 — The README cites the same supplier sections under two labels

Eleven lines cite "ImaginaryQuadraticClassNumber §3.1" while fifteen other places (for example the Layer 1 Dependencies, line 246) still write "§H3.1"; likewise §1.1 has "ModularCurves §§1.1–1.4 and 2.4" and line 246 "§§1A–1D, 2A, 2D–2E". Both forms resolve through the suppliers' tables of former labels, so nothing is broken; this text is `main`'s. One label per section would read better when the README is next revised.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes are accounted for here.

- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.
- N03 — not repaired: "§H3.1" still occurs on 15 lines beside "§3.1"; untouched text of `main`, carried as N03.

## Verified sound

The folder's diff since `6dc83a9` is empty, so no statement changes. The rows are for the statements the changed text (the description) cites of this folder, and for what the title and description assert about the change.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.6, theta newforms of a CM curve over `K` (description: "§4.6 … token kept") | `A: y²=x³−x` over `ℚ(i)`; `ℓ=3` inert, `ℓ=5` split | conductor `(1+i)³`, level `4·8=32`; `a₃=0`; `a₅=(−1+2i)+(−1−2i)=−2`; `5−(−2)+1=8=#A(𝔽₅)` (points: ∞, `x=0,±1`, `x=2,3` with two `y` each) | Pass | None |
| Title "45"; "35 new units in 16 supplier roadmaps"; "README files (24) and eight Lean files" | distinct `gap:` tokens on removed and added lines of the diff against `main`; the table of new units; the name list of the diff | 45 removed, 0 added; 16 rows, `1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1=35`; 24 READMEs in 24 folders, 8 `Suggested.lean`, no other file | Pass | None |
| Description row "ComplexMultiplicationAndExplicitReciprocity: §1.4, §1.6, §4.6"; "§1.4 is followed by §1.6"; "No existing statement … moved or renumbered" | headings of the folder at the head against the merge base `72435ad` | three headings added, none removed or retitled; 74 insertions, 2 deletions, README only; 6 layers kept; "§1.5" stands on old lines as other roadmaps' section number (ModularCurvesPartII §§1.1–1.5, AutomorphicGaloisRepresentations §1.5) | Pass | None |
| Description: CMRankZeroConverse keeps its token and is not changed; EllipticCurveModularityTotallyReal cites §1.4 | the two consumers at this head | CMRankZeroConverse: 0 files in the diff, `gap:theta-induction-arbitrary-cm-curve` on 3 lines; EllipticCurveModularityTotallyReal cites §1.4 at lines 1138, 1173, 1259, 1361, 1575 | Pass | None |
| Description: ArithmeticKTheoryPartII §5.5 "CM reciprocity for automorphisms that need not fix the reflex field (ComplexMultiplicationAndExplicitReciprocity Layer 2)" | that §5.5 at the head against this README's Layer 2 | §5.5 takes any `σ∈Aut(ℂ)`; this README's §§2.2–2.3 state reciprocity over the reflex field only (line 355), so nothing is stated twice | Pass | None |
| Description: "#4629 conflicts with this head in ComplexMultiplicationAndExplicitReciprocity …; whichever of the two merges second is rebased on the first" | the overlap of open revisions of this README | one other open revision conflicts in this README; the order is stated | Pass | None |

The rows for the untouched statements (the two headline theorems, §§1.4, 1.6, 2.2, the class-polynomial rows) stand as in the previous review, of `6dc83a9`.

No section of this folder changed, so no supplier citation of a changed section is to be resolved. The citations of §4.6, the section the description names, were resolved again on main (`4b96b38`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.3.5, R16.5.3, R16.6.1, R17.4.16 | yes: "The explicit archimedean GL₂ cases", "Conductor, twists and additive-character change", "Classical and unitary L-function normalization", "Primitive newforms and holomorphic cuspidal classes", "Quadratic automorphic induction" | yes, as in the review of `6dc83a9` | headings found again; text not re-read |
| 4.6 | AutomorphicGaloisRepresentations §1.5 | yes, "1.5 Rank-two newform realisation" | yes, as before | heading found again |
| 4.6 | ArithmeticGaloisRepresentations §§3.5, 5.1, 5.3 | yes: "Induction and the conductor–discriminant formula", "Density of Frobenius elements", "Recognition on a dense subset" | yes, as before | headings found again |

- Source locators read against the text: 0. No locator lies in a changed passage (there is none); the seeded sample falls wholly in untouched text.
- Library declarations opened at the pin: 1, for the description's new sentence on AnticyclotomicLocalUnits: `TauCeti.NumberField.exists_auxiliaryQuadraticField` in `TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean`, named at that README's §4.1 and in its Lean docstring.
- Elaboration: `Suggested.lean` is unchanged and elaborates with `sorry` warnings only (lines 72 and 95).
- Cross-roadmap citations resolved: 9 section ids of §4.6 in 3 rows, each heading found on main; the two consumer statements of the description checked at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 27 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against `main` the folder's diff is 74 insertions and 2 deletions in `README.md` alone; no layer or heading removed or retitled.
- Title and description: eight assertions bearing on this folder or on the pull request's counts computed against the head (table above); none contradicted, and no change of this folder is left unstated.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. #4629 conflicts with this pull request in this README, and the description states the order. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856: the second to merge renumbers its addition and its citations (not this folder's section; the description says so).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since no layer is added.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The description's statements about other folders were checked only for the counts above and where they name this roadmap; the rest, including that the eight Lean files build, is for those folders' reviews.
- The locators of the seeded sample were not re-read: none lies in a changed passage.

## Source issues

- none

## For the human reviewers

- none
