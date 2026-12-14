# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `5a55bde`: one sentence of the "From Tau Ceti" supplier contract now names the pinned declaration `Ideal.isFiniteLength_quotient_of_isMaximal_radical` with its actual hypothesis, which repairs the previous small correction; no statement, citation of another roadmap or source locator moved. The pull request's title and description, read against this head, say nothing the folder contradicts and leave no change of the folder unstated. The folder is accepted with no finding and no small correction; one format note is carried over on untouched text, not blocking. Nothing is left for the human reviewers.

## N01 — Untouched text: §2.5's source line (line 420) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `5a55bde`, had no finding (no R01). Its small correction and format note are accounted for here.
- C01 (declaration name absent from the pin) — repaired: "`TauCeti.RingTheory.Length` also supplies `Ideal.isFiniteLength_quotient_of_isMaximal_radical` for an ideal of a Noetherian ring whose radical is maximal" (line 1960); name and hypothesis agree with the pin.
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `5a55bde` changes no statement of the roadmap. The rows are for the two library statements the changed sentence cites, computed at this head.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| Contract of line 1960: `A/I` has finite length for `A` Noetherian and `√I` maximal | `A=ℤ` (not local), `I=(4)`; `A=k[[x]]`, `I=(x²)`; `A=ℤ`, `I=0` (radical not maximal) | `√(4)=(2)` maximal, `length ℤ/4=2`; `length k[[x]]/(x²)=2` | `I=0`: `√0=0` not maximal, `length ℤ=∞` | holds; `ℤ` shows the new wording "Noetherian ring", without "local", is the pinned generality (`[CommRing A] [IsNoetherianRing A]`, `I.radical.IsMaximal`) |
| Same line: `length_A A=∞` when `dim A>0` | `A=ℤ`; `A=k`; the zero ring | `dim ℤ=1>0`, `length=∞`; `dim k=0`, hypothesis fails, `length=1` | zero ring: `dim=⊥`, hypothesis fails, `length=0` | holds; hypothesis `0 < ringKrullDim A` excludes both finite-length cases; the README names it without restating hypotheses |

Rows for all other statements stand as in the previous review, of `5a55bde`.

- The changed sentence cites no other roadmap, so there is no table of supplier citations this round; those of the earlier reviews stand.
- Library at the pin, opened: `Ideal.isFiniteLength_quotient_of_isMaximal_radical` (`TauCeti/RingTheory/Length.lean`, section with `[CommRing A] [IsNoetherianRing A]`, hypothesis `I.radical.IsMaximal`, conclusion `IsFiniteLength A (A ⧸ I)`); `TauCeti.length_self_eq_top_of_ringKrullDim_pos` (same file, `[CommRing A]`); `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`), which the description's count of corrected declaration names also covers. The old name `isFiniteLength_quotient_of_radical_eq_maximalIdeal` occurs nowhere in the pinned libraries or in the folder.
- Pull request's text against this head: for this folder, the table row (new units §§4.8, 4.9 for CompletedCohomologyAndLocalGlobalCompatibilityPartII), "No existing statement of a supplier is moved or renumbered" (0 headings removed, 9 layers kept, no Lean declaration changed) and "README files (24) and eight Lean files" (24 and 8 in the diff against `main`) agree with the head. The three sentences of this folder that named a declaration absent from the pins (two for the regular-local global dimension, one for the finite-length quotient) are within the description's "three because they named a declaration that neither pinned library has". The description as quoted is cut inside "Notes for review"; what follows was not read this round.
- Against `main` the folder's change is 34 insertions and 4 deletions in `README.md`: §§4.8, 4.9, three corrected sentences, one consumer sentence, two reference entries.
- Files changed outside the folder since `5a55bde`: `README.md` and `Suggested.lean` of ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibility and GL2ModularityLifting, all folders the pull request names as its own, each with its own review; none is cited by the changed sentence.
- Open pull requests: no id dropped or defined only by a revision; #3027 and #5417 merge cleanly; #5289 conflicts in this README, as at `5a55bde`, where the description was read to state the order (that part lies after the cut of this round's quote). The double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 belongs to that folder's review.
- Source locators: the diff changes none and none of the 15 seeded targets lies in the changed passage; the README flags no locator as unverified.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed on this head. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, LocalGaloisDeformationRings; nothing shared (as in the previous review; the change touches a Tau Ceti contract sentence only).

Source independence: 0 passages compared, changed passages only (the changed sentence names a library declaration and has no source wording); the comparisons of the previous reviews stand; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
