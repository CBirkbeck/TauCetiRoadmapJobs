# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #5317 at 3b74168)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since `5c5a00d`, so the round read the pull request's title and description against this head, and ran the dependency check and the elaboration again. The mathematics of §4.10 stands as reviewed. There is one small correction, to a sentence of the description that names a pull request which has since merged, and one format note carried from the previous review; neither blocks, and nothing is left for a human to decide.

## C01 — The description says the token-keeping consumers are edited by #3027, #4856 and #5313, but #5313 has merged

The third bullet of "What this does" reads: "6 more declarations now have their statement but keep their token here, because their consumers are edited by #3027, #4856 and #5313. They become citations once those have merged." A reader takes from it that all six wait on open pull requests. #5313 merged on 2026-12-11, and SymplecticReidemeisterTorsionModSquares, the consumer it edited, is on `main` with `gap:symplectic-universal-cover-kernel` still in a *Needs:* line and its contract paragraph. So for that consumer nothing is pending any more: its token stays for the other reason the description gives further down (LieGroups §5.5 states the contract in part, and the identification with the metaplectic cover belongs with MetaplecticAutomorphicForms §2.4b). The other five consumers are indeed edited by open pull requests (ExceptionalThetaCorrespondencesForG2, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups and BorelRegulators by #4856; AutomorphicFormsOnReductiveGroups by #3027 and #4856).

A sentence that would be right: "6 more declarations now have their statement but keep their token here: five because their consumers are edited by #3027 and #4856, and become citations once those have merged; SymplecticReidemeisterTorsionModSquares because LieGroups §5.5 states its contract only in part (note below)."

## N01 — Untouched text: README.md §5.17, line 1207

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it, in a separate pull request.

## Previous findings

The previous report (of `5c5a00d`) had no finding. Its one format note:

- N01 — not repaired: line 1207 still reads "Numbering of Conventions." alone; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.10(ii), last Check (cited by the description's §4.10 note) | GL₂(ℚ_p), N = U ≅ ℚ_p, χ = ψ trivial on ℤ_p, nontrivial on p⁻¹ℤ_p | Λ(1_(p⁻¹ℤ_p)) = ∫ of a nontrivial character over a compact group = 0; Λ(1_(ℤ_p)) = vol(ℤ_p) > 0; Λ(λ(n₀)f) = χ(n₀)Λ(f) | true | — |
| Description: "7 new units in 5 supplier roadmaps" | the table of new units | SchurWeyl 2 + LieGroups 2 + LieHighestWeight 1 + this roadmap 1 + OrthogonalTamagawaAndLatticeMass 1 = 7, in 5 roadmaps | agrees | — |
| Title: "11 declared supplier gaps"; "16 requests, 4 not closed" | the description's own lists | 6 citations + 5 PDE = 11; 6 citations + 6 tokens kept + 4 not closed = 16 | agrees | — |
| Description: "README files (7)", two `Suggested.lean` and two docstrings | diffstat against `main` | 7 README files and 4 `Suggested.lean` files changed, 11 files in all | agrees | — |
| Description, row "§4.10 … ExceptionalThetaCorrespondencesForG2 (token kept)" | the consumer on `main` | §9.5 *Needs:* still names "gap steinberg-unipotent"; contract paragraph asks for St_H restricted to U ≅ C_c^∞(U(F)) and nonzero (N,χ)-coinvariants = 4.10(i),(ii) | agrees | — |
| Description, row `quasisplit-whittaker` not closed | this README, line 1253; SmoothRepresentationsOfLocalGroups SR.2.3 on `main` | this README cites "the GL₂ multiplicity-one theorem of SR.2.3"; that roadmap is edited by open #3027, #4856 | agrees | — |
| Description, row `relative-generic-isolation` not closed | LocalLanglandsCorrespondenceForG2 on `main`, contract paragraph | the contract is about local components of the globally generic cuspidal spectrum: a global statement | agrees | — |
| Description, bullet on the six kept tokens | state of #5313; SymplecticReidemeisterTorsionModSquares on `main` | #5313 merged 2026-12-11; token still present at its *Needs:* and contract lines | out of date | C01 |

The rows of the previous review for §4.10 (source, the eight steps of the route, GL₂(ℚ_p), the contract entries) stand as in the previous review, of `5c5a00d`: the folder is unchanged since.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no section changed since `5c5a00d`) | — | — | — | the eight rows for 4.10 stand as in the previous review |

- Folder diff since `5c5a00d`: empty; diff against `main`: 27 insertions, 2 deletions, one heading added (4.10), no layer or item removed or retitled.
- Source locators checked this round: none new (no passage changed); the seeded sample falls in no changed passage.
- Cross-roadmap facts resolved on `main` for the description: 4 (ExceptionalThetaCorrespondencesForG2 §9.5 and its two contract paragraphs, LocalLanglandsCorrespondenceForG2 contract, SmoothRepresentationsOfLocalGroups SR.2.3, SymplecticReidemeisterTorsionModSquares token).
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else. The file is unchanged by the pull request.
- No file is changed outside the pull request's own folders.
- Overlaps: #4628 and #4629 conflict with this pull request in the LieGroups README only, not in this folder; #5417 merges cleanly; no cited id is dropped by an open pull request, and none is dropped here.

Overlap check: read SmoothRepresentationsOfLocalGroups (main), GlobalShtukasAndFunctionFieldLanglandsPartII (main) and ExceptionalThetaCorrespondencesForG2 (main); none states the restriction of the Steinberg representation to U or its twisted coinvariants (the last declares it as a need of this roadmap); nothing shared.

Source independence: changed passages only; no passage changed since `5c5a00d`, so 0 passages compared this round (the previous review compared 5 passages of §4.10 with CS20 and GS23, longest shared run 3 words); largest share BHV, 63 of about 265 source-key mentions; no layer added, removed or reordered, so contents were not compared.

Research link: §4.10 is the Steinberg restriction of Chan–Savin (2020) behind Gan–Savin's Lemma 10.3 in the local Langlands correspondence for G₂ (GS23, 2023); SRU.5–7 state the generic temperedness tests of Ciubotaru–Harris on the Ramanujan and Arthur conjectures over function fields (CH26, 2023). Rests on the README summary, CS20 §5 and GS23 §10.

## Not verifiable

- The published pagination of CS20 (Proceedings of the AMS 148, 1487–1497): only the arXiv version was read; the README says it uses the arXiv numbering.
- BM89, KL87, HM07, CS18, Rodier73 (uncertified) and BM94, KS71, Mi73, Rodier81, Steinberg68, Borel79, Ber74 (waived): settled; none lies in a changed passage.

## Source issues

- none

## For the human reviewers

- none
