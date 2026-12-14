# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `3d2f4bb`, so this round reads the pull request's title and description against the head. Accepted: there is no finding and no small correction. Every sentence of the title and description that bears on this folder agrees with the head (three new sections §§1.4, 1.6 and 4.6, nothing removed or renumbered, no Lean declaration changed; 45 gap tokens removed, 24 READMEs and eight Lean files changed). Three format notes on text this pull request does not write are carried from the previous review, none blocking; nothing is left for a human to decide.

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

The folder's diff since `3d2f4bb` is empty, so no statement changes. The rows are for the statements the title and description cite of this folder, and for what they assert about the change.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6, Eisenstein multiplication on `j=0` curves (description: "§1.6 … CMRankZeroConverse") | `y²=x³+1` over `ℚ(ζ)` and over `ℚ`; change of variables `u=ζ` | `a₆ ↦ ζ⁻⁶a₆=a₆`; point map `(ζ⁻²x,ζ⁻³y)=(ζx,y)`; `j=6912a₄³/(4a₄³+27a₆²)=0 ⇔ a₄=0`; `Δ=−432a₆²`; `ker(1−ρ)={O,(0,±1)}`, order `3=N(1−ζ)`; over `ℚ` only scalars in `ℚ` descend | Pass | None |
| §1.4, differential scalar (description: "§1.4 … EllipticCurveModularityTotallyReal") | `y²=x³−x`, `α(x,y)=(−x,iy)`; Frobenius in characteristic `p` | `α^*ω=d(−x)/(2iy)=iω`; conjugate `−α` has scalar `−i=g(i)`; Frobenius: `d(x^p)=0`, scalar 0 for a nonzero map, so characteristic zero is needed | Pass | None |
| §4.6, theta newforms of a CM curve over `K` (description: "§4.6 … token kept") | `A: y²=x³−x` over `ℚ(i)`; `ℓ=3` inert, `ℓ=5` split | `f(ψ)=(1+i)³`, level `4·8=32`; `a₃=0`; `a₅=(−1+2i)+(−1−2i)=−2`, the value of the weight-two newform of level 32; `5−(−2)+1=8=#E(𝔽₅)` | Pass | None |
| Title "45"; "35 new units in 16 supplier roadmaps"; "README files (24) and eight Lean files" | distinct `gap:` tokens on removed and on added lines of the diff against `main`; the table of new units; the name list of the diff | 45 removed, 0 added; table rows 16, units 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1=35; 24 READMEs, 8 Lean files | Pass | None |
| Description row "ComplexMultiplicationAndExplicitReciprocity: §1.4, §1.6, §4.6"; "§1.4 is followed by §1.6"; "No existing statement … moved or renumbered" | headings of the folder at the head against the merge base | three headings added, none removed or retitled; 74 insertions, 2 deletions; 6 layers kept; no Lean declaration changed; "1.5" occurs as another roadmap's section number (line 246), so it was skipped | Pass | None |
| Description: CMRankZeroConverse keeps its token; EllipticCurveModularityTotallyReal cites §1.4 | the two consumers at this head | CMRankZeroConverse unchanged by the pull request, `gap:theta-induction-arbitrary-cm-curve` at its lines 292 and 658; EllipticCurveModularityTotallyReal cites §1.4 at lines 1138, 1173, 1259, 1361 | Pass | None |

The rows for the untouched statements (the two headline theorems, §2.2, the class-polynomial rows) stand as in the previous review, of `3d2f4bb`.

No section of this folder changed, so no supplier citation of a changed section is to be resolved. The citations of §4.6, the section the description names, were resolved again on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.3.5, R16.5.3, R16.6.1, R17.4.16 | yes: "The explicit archimedean GL₂ cases", "Conductor, twists and additive-character change", "Classical and unitary L-function normalization", "Primitive newforms and holomorphic cuspidal classes", "Quadratic automorphic induction" | yes: `D₂` parameter, conductor of the parameter, `L(s,π)=L(f,s+1/2)`, newform of the conductor, cuspidal induction | unchanged since `3d2f4bb` |
| 4.6 | AutomorphicGaloisRepresentations §1.5 | yes, "1.5 Rank-two newform realisation" | yes: the `p`-adic realization with Frobenius traces `a_ℓ` | unchanged |
| 4.6 | ArithmeticGaloisRepresentations §§3.5, 5.1, 5.3 | yes: "Induction and the conductor–discriminant formula", "Density of Frobenius elements", "Recognition on a dense subset" | yes: conductor of an induced parameter, Chebotarev, recognition by traces | unchanged |

- Source locators read against the text: 0. No locator lies in a changed passage (there is none); the seeded sample falls wholly in untouched text.
- Library declarations opened at the pin: 0 new. `Suggested.lean` is unchanged and elaborates with `sorry` warnings only (lines 72 and 95).
- Cross-roadmap citations resolved: 9 section ids of §4.6 in 3 rows, each found on main (`78eb2b0`); the two consumer statements of the description checked at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against `main` the folder's diff is 74 insertions and 2 deletions in `README.md` alone; no layer or heading removed or retitled.
- Title and description: seven assertions bearing on this folder or on the pull request's counts computed against the head (table above); none contradicted, and no change of this folder is left unstated.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. #4629 conflicts with this pull request in this README: one is rebased on the other before the second merges. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856: the second to merge renumbers its addition and its citations (not this folder's section).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since no layer is added.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The description as quoted for this review is cut inside "Notes for review"; what follows the cut was not read.
- The description's statements about other folders were checked only for the counts above and where they name this roadmap; the rest is for those folders' reviews.
- The locators of the seeded sample were not re-read: none lies in a changed passage.

## Source issues

- none

## For the human reviewers

- none
