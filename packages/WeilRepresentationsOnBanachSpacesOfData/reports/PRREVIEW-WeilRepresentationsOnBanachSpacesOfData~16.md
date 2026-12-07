# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `619b15a`, and a reading of the pull request's title and description against this head. The one change is the repair of the previous small correction: the last sentence of the paragraph on 7.2 in 3.4 now carries the qualifier of clause 3 of 7.2, and it agrees with that clause word for word. The title and the visible part of the description state what this folder changes (one new supplier, in 3.9; no section, statement or declaration removed). Accepted with no finding, no small correction and two format notes on untouched text, carried from the previous review; one fact on scope is noted for the human reviewers.

## N01 — Untouched text: the heading of 8.8 (line 2420) says "over a Bessel group"; the overview and the Layer 8 introduction say "Bessel or Fourier–Jacobi"

For even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi group. A heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3109, writes `m(a)` and `n(0, z)` for 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1.

## Previous findings

The previous review (at `619b15a`) had no finding (no R-numbered remark).

- C01 (the qualifier in 3.4) — repaired: lines 646–648 now read "every `f ∈ 𝒮(V)` and every theta kernel on `𝒮(V)` whose real points act on real insertions through `ω_∞`, not only on the data of the finite part". The repair introduces no new problem.
- N01, N02 — not repaired; both are untouched text and are carried as format notes under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 3.4, last sentence of the paragraph on 7.2 (changed) | clause 3 of 7.2 (line 1952); clause 4 (line 1955) | 3.4: kernels "whose real points act on real insertions through `ω_∞`"; clause 3: the same words; clause 4: "all such kernels, `f` and `y`" | agrees; quantifiers `V`, kernel, `f` as in 7.2 |
| 3.4, same sentence, the claim "not only on the data of the finite part" | `f` ranging over `𝒮(V)` against the finite part of 3.7 | clause 3 quantifies "every `f ∈ 𝒮(V)`", the whole space of data; the finite part is a proper subspace | holds |
| 3.4, same sentence, vacuity of the qualifier | the real pair action `ω_∞` of 6.2 (b) with weights `γ`, `γ′` | 7.2 fixes `ω_∞` before the clauses; the theta kernels of 6.4 built from it satisfy the qualifier, so the class is not empty | not vacuous |

The rows of the previous reviews for untouched statements stand as in the previous review, of `619b15a`.

- Changed passages: one sentence of the README (3.4, lines 646–648); `Suggested.lean` unchanged. No heading, layer, `*Needs:*` line or supplier citation changed. No seeded target falls in the changed passage.
- Internal citations of the changed sentence resolved: 7.2 clauses 3 and 4; 6.4 (the theta kernels); 6.2 (b) (the real pair action).
- Sections of this folder that the description says sibling roadmaps cite: §9.2 (Hecke operators and Hecke polynomials at split places), §6.4, §7.3 (c), §3.9 — each exists at this head under that number and subject.
- The pull request's text against this head: the table row "WeilRepresentationsOnBanachSpacesOfData | 3.9: AutomorphicLFunctionsAndLocalFactors" matches the only new `*Needs:*` edge of the folder (3.9, formerly "none"); the folder's change against the base removes or renames no heading and no Lean declaration; the family has 25 folders, as the description says; the other additions (the paragraphs *In standard terms* of 3.1, the paragraph on 7.2 in 3.4, the Origin of 7.4, the derivation in 9.3) create no dependency and fall under the description's general paragraphs. No sentence of the visible text is contradicted by the head. The description is cut in the quote; what follows the cut was not read.
- Files changed outside the folder since `619b15a`: 15 files in sibling folders of the family, which the pull request names as its own; nothing outside `TauCetiRoadmap/ShortGRH/`.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The automatic checks on this head all passed. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output. The file declares nothing (its docstring names each headline as not statable at the pins), so there was no one-tactic probe and no `#check` comparison to run.
- Library declarations opened: none (the change names none).

Overlap check: read ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups, DeterminantsOfThetaLiftChains, ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups and SeesawForThetaChains as in the previous reviews; the change touches no owned object, and the shared objects stand as recorded there (the local Gauss sum owned by AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 and cited by 3.9; the split unramified correspondence owned by ThetaKernelsForUnitaryDualPairs §3.21a; the seesaw identity owned by MetaplecticAutomorphicForms §6.15). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 1 passage (the sentence of 3.4) compared with clause 3 of 7.2 of this README, whose words it takes; no external source is paraphrased and no source locator was added. The largest share of locators is [ShortProof], unchanged. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: 9.3 is the split case of the unramified theta correspondence (Rallis 1982; Mínguez 2008, Théorème 1); 3.9 is Tate's local Gauss sum (Tate 1950, §2.5); Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). Rests on the README's Origin lines and References.

## Not verifiable

- The seeded targets (3.1, 3.7, 3.9, 4.2, 4.4, 5.5, 6.2, 6.5, 6.7, 6.10, 7.1, 8.2, 8.10, 10.2, 10.9) lie in text the change since `619b15a` does not touch or affect, so they are outside this incremental review.
- The part of the pull request's description after the cut of the quote was not read.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication. The family's scope was decided when it merged, and this pull request does not change it.
