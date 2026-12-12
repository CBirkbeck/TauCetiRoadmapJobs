# Review of SchemeAndStackFoundations (pull request #4787 at fd575f2)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the head the previous review read, and this round reads the pull request's title and description against it. The description now gives the QuasicoherentSheavesOnPrestacks revision's sections as 1.28 and 1.29, which is what that head carries, and every other sentence about this folder (insertions only, §1.26, §1.27, the §1.18 line, the consumers sentence, the two places where the heads conflict) agrees with the head. Accepted with no finding and no small correction; three format notes carried over, none blocking. Nothing is left for a human to decide.

## N01 — Layer 1's opening paragraph lists what the layer builds and stops at Galois gerbs; one clause each for coarse spaces of finite locally free quotients (§1.26) and graded quasi-coherent algebras on stacks (§1.27) would keep that guide complete.

## N02 — §1.27 carries no locator. The 2-Yoneda lemma that §1.18 cites (Stacks, Categories, Lemma 4.41.2 (004B)) would anchor *ofSchemeEquiv*, and §1.22's citation (Stacks, Definition 96.11.1 (06WG)) the family description.

## N03 — §1.18's statement writes the fibrewise-equivalence predicate in code font as `IsFibrewiseEquiv`, while the *In Tau Ceti:* line beneath it names `StackInGroupoids.Hom.IsFiberwiseEquiv`; a reader who searches the library for the first spelling finds nothing. Using the library's spelling in the statement would align the two.

## Previous findings

The previous report (of `fd575f2`) had no finding; its one small correction and three format notes are accounted for here.

- C01 — repaired: the description now reads "also adds two sections to Layer 1 of SchemeAndStackFoundations, numbered 1.28 and 1.29 at its head, directly after §1.25", and that head (`3c18bfc`) has exactly those two headings.
- N01 — not repaired: Layer 1's opening paragraph still ends at "and the Galois gerbs of Langlands–Rapoport"; carried as N01.
- N02 — not repaired: §1.27 still has no source locator; carried as N02.
- N03 — not repaired: §1.18 still writes `IsFibrewiseEquiv` above a line naming `IsFiberwiseEquiv`; carried as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.26 *finiteLocallyFree_quotient_coarse*, as the description states it | `G = 1`; `μ₂` on `𝔸¹` over `ℤ`; description against README | `G = 1`: `a^♯(f) = 1 ⊗ f`, `A^G = A`. `μ₂`: `a^♯(xⁿ) = ζⁿ ⊗ xⁿ`, `ζⁿ = 1` in `ℤ[ζ]/(ζ² − 1)` iff `n` even, `A^G = ℤ[x²]`. Both texts: affine base, finite locally free `G`, uniform | description agrees with §1.26 | none |
| Description: "by insertions alone" | diff of the folder against the merge base | 162 insertions, 0 deletions, README only; 2 headings added, none removed; no Lean declaration changed | true | none |
| Description: consumers sentence | README Downstream consumers; WeightedBlowUps supplier contract | README: 0.3 uses §1.26, through it 1.3, 2.2, 2.3, 4.5, 6.3; 1.5, 3.5 use §1.27, through them 4.7, 4.8, 6.5. Description: the same lists | true | none |
| Description: the other revision's sections and the conflict | head `3c18bfc` of the QuasicoherentSheavesOnPrestacks pull request; trial merge of the two heads | headings 1.28 and 1.29 after 1.25; conflict hunks at two places: after §1.25 and in Downstream consumers | true | none |
| Description: §4.8 of WeightedBlowUps on StackPointsAndResidualGerbes §§0.3, 0.4 | WeightedBlowUps 4.8 *Needs:*; the supplier on main | 4.8 cites §§0.3, 0.4; main has 0.3 (immersions and substacks) and 0.4 (closed substacks, quasi-coherent ideals) | true | none |

The rows of the previous review, of `fd575f2`, stand for every statement not listed: the folder has not changed since.

- Source locators checked against the text: 0 this round (no passage changed; the seeded sample falls entirely in unchanged text, read by the reviews this one continues).
- Library declarations opened at the pin: 0 new; the folder and the pins are those of the previous review.
- Cross-roadmap citations resolved: 4 (WeightedBlowUps 0.3, 1.5, 4.8 at this head; StackPointsAndResidualGerbes §§0.3, 0.4 on main; the two section headings of the other open revision at its head).
- The pull request's text: title unchanged; the description states the revision of a roadmap on main, its extent, the two added sections, the §1.18 line, the consumers sentence and the order against the other open revision, each as the head has it. Nothing removed or renumbered to report.
- The record: 162 insertions and no deletion against the merge base; no layer or item removed or retitled.
- Automatic checks: all pass on this head; a run by hand reports only the three files of the pull request's own second folder (set aside below). Dependency check output: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 66 `sorry` warnings, no other diagnostic. No declaration changed, so the binder comparison and the one-tactic probe had nothing new to test.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, StackPointsAndResidualGerbes, EtaleCohomologyFoundations and QuasicoherentSheavesOnPrestacks; nothing shared. The QuasicoherentSheavesOnPrestacks revision conflicts textually with this head in this README and the description states the order (this pull request first); the third open pull request that touches the folder merges cleanly with this head.

Source independence: changed passages only; none changed, so 0 passages compared this round (the previous review compared 6 passages with 2 sources, none shared); largest share stacks-project, 906 tagged locators of roughly 2,000; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is the finite locally free case (Grothendieck–Gabriel, as Rydh 2013, Theorem (4.1)) beneath Layer 1's Keel–Mori theorem and the tame stacks of Abramovich–Olsson–Vistoli 2008; §§1.26–1.27 serve the weighted blow-ups of Abramovich–Temkin–Włodarczyk and Quek through WeightedBlowUps. Rests on the README (§1.23, Downstream consumers) and rydh-2013 §4.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand, the check for changes outside the roadmap folder names the three files of `TauCetiRoadmap/WeightedBlowUps`, the new roadmap folder this pull request itself adds.

## Source issues

- none

## For the human reviewers

- none
