# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `3c1951c` (0 lines), so this round read the pull request's title and description against the head. They now agree with it: the description's counts of files and of corrected sentences, which the previous review found stale, match the diff against `main`, and everything it says about this folder (the new §§4.8–4.9, their consumer, one corrected contract sentence) is what the head shows. The folder is accepted with no finding and no small correction; one carried format note, not blocking. Nothing is left for the human reviewers.

## N01 — Untouched text: §2.5's source line (line 433) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts, after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `3c1951c`, had no finding (no R01).
- C01 (description counts eight Lean files and three corrected declaration names) — repaired: the diff against `main` now has 24 `README.md` and eight `Suggested.lean` files (AnticyclotomicLocalUnits is the eighth, and is described); the text reads "one because it named a declaration that neither pinned library has" and "Fourteen existing sentences".
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `3c1951c` changes no statement of this folder. One row, for a statement the description cites (§4.8, which it names as closing declarations of CompletedCohomologyAndLocalGlobalCompatibilityPartII):

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §4.8: `A⊗̂_O B` reduced for reduced `O`-flat `A`, `B`; flatness needed | `A=B=O[[x]]/(x²−p)`, `p` a non-square in `E`; `A=k[[x]]`, `B=O[[y]]/(y²−π)` | `O[[x,y]]/(x²−p,y²−p)`: `(x−y)(x+y)=x²−y²=p−p=0`, both factors nonzero; generic fibre `E(√p)×E(√p)`, reduced | `k[[x,y]]/(y²−π)=k[[x,y]]/(y²)` since `π=0`: `y≠0`, `y²=0` | holds: reduced and not a domain with flatness; nilpotent without it, as the Checks say |

Rows for all other statements stand as in the previous review, of `3c1951c`.

No section of this folder changed since `3c1951c`, so there is no table of supplier citations this round; those of the earlier reviews stand.

- Title and description against the head: the table of new units gives 35 units in 16 suppliers (summed row by row: 35), DeformationAndDerivedPatchingAlgebra §§4.8, 4.9 among them; the diff of this folder against `main` is 32 insertions and 2 deletions: §§4.8–4.9, one consumer sentence, one corrected contract sentence, two references, as the description says ("35 new units", "one because it named a declaration that neither pinned library has", "entries added to their own lists"). The description as quoted is cut near its end; what follows the cut was not read.
- Cross-roadmap citations resolved: 1. CompletedCohomologyAndLocalGlobalCompatibilityPartII at this head cites §§4.8–4.9 in its §2.1 (route, needs line, scope and supplier contract) for reducedness and the splitting extension, as this README's consumer sentence and the description state; that README has no `gap:` token left.
- Library declarations opened at the pin: `Ideal.isFiniteLength_quotient_of_isMaximal_radical` (`TauCeti/RingTheory/Length.lean`, hypothesis `I.radical.IsMaximal`, as the corrected contract sentence says); `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` is present and used at the pin.
- Record against `main`: 9 layers kept, 0 headings removed, 2 added (§§4.8, 4.9, at the end of Layer 4 before its Examples), no Lean declaration removed, added or restated.
- Files changed outside the folder since `3c1951c`: `AnticyclotomicLocalUnits/README.md` and `Suggested.lean`, a folder the pull request names as its own, with its own review. Against `main` the pull request changes only its 24 roadmap folders.
- Open pull requests: no id dropped or defined only by a revision; #3027 and #5417 merge cleanly with this one. The double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 (the second to merge renumbers its addition and its citations) belongs to that folder's review.
- Dependency check: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else.
- Source locators: none re-read this round; no passage changed and none of the 15 seeded targets lies in a changed passage. The README flags no locator as unverified.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, HilbertModularVarietiesAndShimuraCurvesPartII; nothing shared (as in the previous review; no scope changed in this folder).

Source independence: 0 passages compared, changed passages only (the folder has no changed passage since `3c1951c`); arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- The end of the pull request's description, beyond the point where the quoted copy is cut: outside this check.

## Source issues

- none

## For the human reviewers

- none
