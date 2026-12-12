# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at 21ea728)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `069e2a6`, so this round reads the pull request's title and description against this head and re-resolves what the three added sections cite after `main` was merged in. Accepted: there is no finding, the cited sections and library declarations still resolve, and the counts of the title and description agree with the diff. One small correction: a bullet of the description still gives, for the tokens CMRankZeroConverse keeps, a reason that the head no longer supports. Two format notes on untouched text are carried over; none of these blocks, and nothing is left for a human to decide.

## C01 — The description's bullet on the eight declarations that "keep their token" is out of date for CMRankZeroConverse and RankZeroOneBSDPartII

A reader of that bullet expects the tokens for §§1.6 and 4.6 of this roadmap to become citations as soon as two other pull requests merge, and that is no longer what the head shows. The bullet reads: "8 more declarations now have their statement but keep their token here, because their consumers (CMRankZeroConverse, RankOneConverse, RankZeroOneBSDPartII) are edited by #4811 and #4856. They become citations once those have merged." At this head #4811 is on `main` and merged into the branch; CMRankZeroConverse still declares `gap:cube-sum-full-cm` and `gap:theta-induction-arbitrary-cm-curve` (its §§4.1–4.2 and 6.3 and its supplier contracts), this pull request does not change that README, and #4856 does not edit it either (it edits RankOneConverse and ZagierConjecturePolylogarithms). RankZeroOneBSDPartII has no token left at all. The description's own later paragraph says as much ("of the eight declarations listed above as keeping their token, seven do; CMRankZeroConverse's four are left for a later pass"), so the two passages disagree.

Text that would be right for the bullet: "8 more declarations now have their statement. Seven keep their token: CMRankZeroConverse's four are left for a later pass, now that #4811 has merged; RankOneConverse's two and ZagierConjecturePolylogarithms's one become citations once #4856, which edits those READMEs, has merged. The eighth, RankZeroOneBSDPartII's, is closed on `main` through other sections."

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes are accounted for here.

- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.

## Verified sound

The diff since `069e2a6` changes no statement; the rows are for the statements the description cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 (description: new unit, stated for CMRankZeroConverse) | short model with `j=0`; `u=ζ`; `y²=x³+1` | `j=1728·4a₄³/(4a₄³+27a₆²)=6912a₄³/(…)`, so `a₄=0`; `Δ=−432a₆²≠0`; `ζ⁻⁶=1`, `(ζ⁻²x,ζ⁻³y)=(ζx,y)`; fixed points `O,(0,±1)`: 3 = `N(1−ζ)` | Pass | None |
| §1.4 (description: closes EllipticCurveModularityTotallyReal's declaration) | `y²=x³−x`, `α=(−x,iy)`; multiplication by `n` | `(iy)²=−y²=(−x)³−(−x)`; `α^*ω=−dx/(2iy)=iω`; conjugate gives `−i`; `[n]=n∈K` | Pass | None |
| §4.6 (description: new unit, token kept) | `y²=x³−x` at 5 and 7 | `#A(𝔽₅)=1+1+2+2+1+1=8`, `a₅=6−8=−2=(−1+2i)+(−1−2i)`, norm `1+4=5`; 7 inert, `#A(𝔽₇)=8`, `a₇=0` | Pass | None |
| Description: "§2.2 states reciprocity only for automorphisms fixing the reflex field" | §2.2, "Normalized idele and torsion dictionary" | `σ∈Aut(ℂ/E*)`, `f=NΦ(t)⁻¹`, arithmetic `Art(t)=σ`; ArithmeticKTheoryPartII still declares its contract on this roadmap | Pass | None |
| Title and description: counts | tokens per README, merge base against head; table of new units | Tokens removed: 1+2+13+3+1+4+8+2 = 34 = 30 closed + 4 of IntegralIwasawaTheoryPartII; 8 consumers; units 1+3+3+2+2+1+1+1+6+1+1+1+1+6+1 = 31 in 15 suppliers; 23 READMEs, 3 Lean files | Pass | None |
| Description: tokens kept (first bullet) | CMRankZeroConverse, RankZeroOneBSDPartII, RankOneConverse at this head | CMRankZeroConverse: both tokens on this roadmap present, README untouched by this pull request and by #4856; RankZeroOneBSDPartII: 0 tokens | Bullet out of date | C01 |

The rows of the earlier reviews for the untouched statements (the two headline theorems and the Checks of §§1.4, 1.6, 4.6) stand as in the previous review, of `069e2a6`.

No section changed in this round. The supplier citations of the sections the pull request adds were resolved again, since `main` was merged in after `069e2a6` and changed ArithmeticGaloisRepresentations and CMRankZeroConverse:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.3.5, R16.5.3, R16.6.1, R17.4.16 | yes, all five headings on `main` | yes, as in the earlier review; the folder is unchanged since | archimedean parameter, conductor, `L`-normalisation, newform bijection, quadratic induction |
| §4.6 | AutomorphicGaloisRepresentations §1.5 | yes, "Rank-two newform realisation" | yes, unchanged since | — |
| §4.6 | ArithmeticGaloisRepresentations §§3.5, 5.1, 5.3 | yes | yes; the merge of `main` changed that README only in §3.2, its lists and a new supplier subsection | — |
| Downstream consumers | CMRankZeroConverse §§4.1–4.2, §6.3 | yes | yes; the merge changed two Needs lines there only to cite ModularForms §7.2, the two tokens on this roadmap stand | "needs", not "uses", is exact |
| Downstream consumers | EllipticCurveModularityTotallyReal §4.3 | yes | yes: cites §1.4, part 4, in its statement and its Needs line | its declaration is removed |

- Source locators read against the text: 0; nothing in the folder changed and the description cites no source for this folder.
- Library declarations opened at the pin (unchanged pins): 14 names of §§1.4 and 1.6 found again in their files, among them `TauCeti.Isogeny.Hom.map_injective` (`Isogeny/Hom/BaseChange.lean`), `TauCeti.Isogeny.Hom.mapRingHom` (`Isogeny/Hom/Ring.lean`), `WeierstrassCurve.j_of_isShortNF` (`Mathlib/AlgebraicGeometry/EllipticCurve/NormalForms.lean`).
- Cross-roadmap citations resolved: 13 section ids in 5 roadmaps, each at this head.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95). Dependency check output: `depcheck: 37 roadmaps, 176 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed or retitled, three are added (§§1.4, 1.6, 4.6), two old list lines gain a sentence at their end, no Lean declaration changes. Nothing changes outside the folders the pull request names as its own.
- Title and description: every sentence about this folder was read against the head (the three new units and what they are for, the skipped id 1.5, the contract ArithmeticKTheoryPartII keeps and its reason, the tokens kept, the open pull requests editing this README and the stated order against the one that conflicts). One is out of date (C01).
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. The one open pull request whose head conflicts in this README is named in the description, with an order.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The locators of the seeded sample were not re-read: no sampled target lies in a changed passage (the folder has no changed line), and §1.4, the one sampled target the pull request adds, cites no source.
- The description past the point where the quoted copy is cut was read only for its sentence on the pull requests that conflict in this README.

## Source issues

- none

## For the human reviewers

- none
