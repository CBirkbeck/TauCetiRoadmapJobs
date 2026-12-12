# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #5317 at 685601b)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since `3b74168`, so the round read the pull request's title and description, as they stand now, against this head, and ran the dependency check and the elaboration again. The description agrees with the head in everything it says about this folder, and the sentence the previous review corrected now reads correctly; the mathematics of §4.10 stands as reviewed. There is no finding and no small correction; one format note is carried from the previous review, and nothing is left for a human to decide.

## N01 — Untouched text: README.md §5.17, line 1207

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it, in a separate pull request.

## Previous findings

The previous report (of `3b74168`) had no finding. Its small correction and its format note:

- C01 — repaired: the description now reads "five because their consumers are edited by #3027 and #4856 … one, SymplecticReidemeisterTorsionModSquares `gap:symplectic-universal-cover-kernel`, because LieGroups §5.6 states only part of what it asks for".
- N01 — not repaired: line 1207 still reads "Numbering of Conventions." alone; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.10(ii), last Check (cited by the description's §4.10 note) | GL₂(ℚ_p), N = U ≅ ℚ_p, χ = ψ trivial on ℤ_p, nontrivial on p⁻¹ℤ_p | Λ(1_(p⁻¹ℤ_p)) = integral of a nontrivial character over a compact group = 0; Λ(1_(ℤ_p)) = vol(ℤ_p) > 0 | true | — |
| 4.10(i), third Check | trivial representation of GL₂(F), ψ generic on U | trivial rep: ℂ/(1 − ψ(n))ℂ = 0; C_c^∞(U): Λ(1_(U₀)) = vol(U₀) > 0, so coinvariants ≠ 0 | true | — |
| Description: "7 new units in 5 supplier roadmaps" | the table of new units | SchurWeyl 2 + LieGroups 2 + LieHighestWeight 1 + this roadmap 1 + OrthogonalTamagawaAndLatticeMass 1 = 7, in 5 roadmaps | agrees | — |
| Title: "11 declared supplier gaps"; "16 requests, 4 not closed" | the description's own lists | 6 citations + 5 PDE = 11; 6 citations + 6 tokens kept + 4 not closed = 16 | agrees | — |
| Description: six kept tokens, "five … edited by #3027 and #4856", one for LieGroups §5.6 | files of #3027 and #4856 (both open); the consumers on `main` | #4856 edits ExceptionalThetaCorrespondencesForG2, QuantitativeOrbitMethod… (2 tokens), BorelRegulators, AutomorphicFormsOnReductiveGroups; #3027 the last: 5. SymplecticReidemeisterTorsionModSquares: 1 | agrees | — |
| Description: "README files (7)", two `Suggested.lean` and two docstrings | diffstat against `main` | 7 README files and 4 `Suggested.lean` files, 11 files in all | agrees | — |
| Description, row "§4.10 … ExceptionalThetaCorrespondencesForG2 (token kept)" | the consumer on `main` | §9.5 *Needs:* still names "gap steinberg-unipotent"; the contract asks for St_H restricted to U and nonzero twisted coinvariants = 4.10(i),(ii) | agrees | — |
| Description, note on §4.10's sources and route | this README, §4.10; CS20 | README cites CS20 §5, Proposition 5 and Corollary 7 (CS20 lines 317, 349; odd residual characteristic at line 70) and GS23 Lemma 10.3; *Needs:* names ReductiveGroups Layers 7, 7C, 3A | agrees | — |
| Description, row `quasisplit-whittaker` not closed | this README, the Whittaker multiplicity-one contract; open #3027, #4856 | contract cites "the GL₂ multiplicity-one theorem of SR.2.3"; both pull requests edit SmoothRepresentationsOfLocalGroups | agrees | — |
| Description, row `relative-generic-isolation` not closed | LocalLanglandsCorrespondenceForG2 on `main`, its contract line | contract speaks of local components of the globally generic cuspidal spectrum: a global statement | agrees | — |

The rows of the earlier reviews for §4.10 (source, the steps of the route, the contract entries) stand as in the previous review, of `3b74168`: the folder is unchanged since.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no section changed since `3b74168`) | — | — | — | the rows for 4.10 stand as in the earlier reviews |

- Folder diff since `3b74168`: empty; diff against `main`: 27 insertions, 2 deletions, one heading added (4.10), no layer or item removed or retitled, no Lean declaration changed.
- Source locators checked this round: 1 (CS20 §5, Proposition 5 and Corollary 7, for the description's note); the seeded sample falls in no changed passage.
- Library declarations opened: 1 (`TauCeti.TitsSystem.generalizedSteinberg`, in `TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean` at the pin).
- Cross-roadmap facts resolved on `main` for the description: 4 (ExceptionalThetaCorrespondencesForG2 §9.5 and its two contract paragraphs, LocalLanglandsCorrespondenceForG2 contract, SymplecticReidemeisterTorsionModSquares token, the Whittaker contract against SmoothRepresentationsOfLocalGroups SR.2.3); pull-request states: #3027 and #4856 open, #5313 and #4172 merged.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else. The file is unchanged by the pull request.
- No file is changed outside the pull request's own folders (the diff against `main` outside them is empty).
- Overlaps: #4628, #4629 and #5417 also change this roadmap and merge cleanly with this head; no cited id is dropped by an open pull request, and none is dropped here.

Overlap check: read SmoothRepresentationsOfLocalGroups (main), GlobalShtukasAndFunctionFieldLanglandsPartII (main) and ExceptionalThetaCorrespondencesForG2 (main); none states the restriction of the Steinberg representation to U or its twisted coinvariants (the last declares it as a need of this roadmap); nothing shared.

Source independence: changed passages only; no passage changed since `3b74168`, so 0 passages compared this round (the review of §4.10 compared 5 passages with CS20 and GS23, longest shared run 3 words); largest share BHV, 63 of about 265 source-key mentions; no layer added, removed or reordered, so contents were not compared.

Research link: §4.10 is the Steinberg restriction of Chan–Savin (2020) behind Gan–Savin's Lemma 10.3 in the local Langlands correspondence for G₂ (GS23, 2023); SRU.5–7 state the generic temperedness tests of Ciubotaru–Harris on the Ramanujan and Arthur conjectures over function fields (CH26, 2023). Rests on the README summary, CS20 §5 and GS23 §10.

## Not verifiable

- The published pagination of CS20 (Proceedings of the AMS 148, 1487–1497): only the arXiv version was read; the README says it uses the arXiv numbering.
- BM89, KL87, HM07, CS18, Rodier73 (uncertified) and BM94, KS71, Mi73, Rodier81, Steinberg68, Borel79, Ber74 (waived): settled; none lies in a changed passage.
- The description's sentences about the other six folders of the pull request (their units, their `Suggested.lean` files, the list of pull requests adding a LieGroups §5.5) were not checked here: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
