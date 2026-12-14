# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `3d2f4bb`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, brought in by the merge of `main`, and they are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so no statement, citation or locator moved. The folder is accepted with no finding. There are one small correction and one format note, both on untouched text and neither blocking. Nothing is left for the human reviewers.

## C01 — Untouched text: the supplier contract names a Tau Ceti declaration that the pin has under another name

In "From Tau Ceti" (line 1960) the README says that `TauCeti.RingTheory.Length` supplies `Ideal.isFiniteLength_quotient_of_radical_eq_maximalIdeal`. A reader who searches the pinned library for that name finds nothing: no file of the pinned Tau Ceti or Mathlib contains it. The module `TauCeti/RingTheory/Length.lean` at the pin has the statement as `isFiniteLength_quotient_of_isMaximal_radical`, for an ideal `I` of a Noetherian commutative ring whose radical is maximal, concluding that `A ⧸ I` has finite length (it is called as `Ideal.isFiniteLength_quotient_of_isMaximal_radical` in `TauCeti/AlgebraicGeometry/AlgebraicCycle/Pullback.lean`). Writing that name in the sentence repairs it; the hypothesis the README gives ("for a Noetherian local ring") is the special case and may stay.

## N01 — Untouched text: §2.5's source line (line 420) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `3d2f4bb`, had no finding (no R01). Its format note is accounted for here.
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `3d2f4bb` changes no statement. The rows are for the two statements of §3.1 that the changed status text cites, for the Check that stands with them, and for the statement C01 touches, computed at this head.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.1, `pd_(A/xA)(M/xM)=pd_A M` for `x∈m` regular on `A` and `M` | `A=k[[x]]`, `M=A`; `A=k[[x]]`, `M=k` (x not regular on `M`) | `M=A`: `pd_A A=0`; `M=k`: `pd_A k=1` | `M=A`: `pd_k k=0`; `M=k`: `pd_k k=0≠1` | holds with the hypothesis, fails without regularity on `M`; README states both regularities |
| §3.1 Check (line 518): `A=k[[x,y]]`, `M=A/(y)`, element `x` | the instance itself | `pd_A M=1` (resolution `0→A --y→ A`) | `M/xM=k` over `A/x=k[[y]]`: `pd=1` | equal, as stated |
| §3.1, `depth M≤dim A/p` for `p∈Ass M` | `M=A=k[[x,y]]/(xy)`; `M=A=k[[x,y]]/(x²,xy)` | depth `1`; depth `0` | `dim A/(x)=dim A/(y)=1`; `m∈Ass`, `dim A/m=0`, and `dim A/(x)=1` | `1≤1`; `0≤0` and `0≤1`; the bound is attained at the embedded prime |
| Contract of line 1960, finite length of `A/I` when `√I` is maximal | `A=k[[x]]`, `I=(x²)`; `I=0` (radical not maximal) | `length A/(x²)=2` | `I=0`: `length A=∞` | pinned theorem asks `I.radical.IsMaximal`, which separates the two; only the name differs (C01) |

Rows for all other statements stand as in the previous review, of `3d2f4bb`.

- No changed section cites another roadmap (the README is unchanged since `3d2f4bb`), so there is no table of supplier citations this round; the seven citations of the previous review stand.
- The 49 changed lines: `STATUS.md` (44) and `PROGRESS.md` (5), both generated and byte-identical to `main`'s at this head. Against `main` the folder's change is what it was at `3d2f4bb`: 33 insertions and 3 deletions in `README.md` (the headings of §§4.8, 4.9, the two corrected sentences, one consumer sentence, two reference entries). No heading or Lean declaration is removed; 9 layers at the merge base, none removed, retitled or added.
- Library at the pin, opened: `isFiniteLength_quotient_of_isMaximal_radical` and `TauCeti.length_self_eq_top_of_ringKrullDim_pos` (`TauCeti/RingTheory/Length.lean`); `depth_le_ringKrullDim_quotient_of_isAssociatedPrime` (`TauCeti/RingTheory/Depth/Basic.lean`), which the status text names for §3.1.
- Cross-roadmap names resolved: `HeckeImage.derived_hom_finite` and `HeckeImage.ghost_nilpotence` (line 1979) are targets of IntegralHeckeAndGaloisDeterminants §§2.1–2.2, declared in that roadmap's `Suggested.lean` and named on its `*Lean:*` lines; they are not library names and the citation is right.
- Pull request's text, read from the live pull request: for this folder its table row (§§4.8, 4.9), its note on §3.2 and the PurityOfBranchLocus §0.3 contract, and its sentences on the other open pull requests agree with this head. The live head is past the one reviewed here; the later commits change ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibility and GL2ModularityLifting only, which is why the description counts seven Lean files where this head changes five.
- Open pull requests at their present heads: #3027 and #5417 merge with this head without conflict; #5289 conflicts in this README only, at the end of the References list, and the description states it and the order ("whichever merges second keeps both additions"). No id dropped or shared for this folder; the double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 belongs to that folder's review.
- Source locators: the diff changes none; none of the 15 seeded targets lies in a changed passage, since no passage of the README changed. The README flags no locator as unverified.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed on this head. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, LocalGaloisDeformationRings; nothing shared (as in the previous review; the change touches no README text).

Source independence: 0 passages compared, changed passages only (the changed passages are generated status text with no source wording); the comparisons of the previous reviews stand; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
