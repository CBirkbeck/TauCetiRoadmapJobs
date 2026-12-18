# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of 45 changed lines since `05a3627`: accepted. The folder's only change is the two generated progress files (`PROGRESS.md`, `STATUS.md`), which arrived with a merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are as the previous review accepted them, and the supplier sections the README cites still exist under the ids it cites. No finding; one small correction (the description's count of Lean files) and one format note carried from the previous review, neither blocking. One question for the author on the title's count. Nothing is left for the human reviewers.

## C01 — The description says the pull request changes fourteen Lean files; at this head it changes thirteen

A reader who checks the description against the change finds one Lean file fewer than announced. The sentence is "The pull request changes 51 README files and fourteen Lean files." Against `main` the pull request changes 64 files: 51 `README.md` and 13 `Suggested.lean`. The same paragraph says that in BorelRegulators "`Suggested.lean` drops its restatement", but `TauCetiRoadmap/BorelRegulators/Suggested.lean` is unchanged against `main` (that folder's change is `README.md` alone, 7 insertions and 7 deletions). Write "thirteen Lean files" and drop BorelRegulators from that clause, or make the change to that file that the sentence describes; which of the two is right is for that folder's own review.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Questions for the author

- The title and the description say 183 gap declarations are closed (136 that become citations and 47 closed by the consumer) and that citations change in 28 consumer roadmaps. Counting the distinct `gap:` slugs of each changed README at the merge base that are absent at this head gives 181, in 27 READMEs, and none added. Is the difference of two a matter of how a declaration is counted (one slug declared towards two suppliers, say), or is the count from an earlier head? I could not reproduce the description's own per-roadmap tally, which is spread over the other folders' paragraphs.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators in the README (108 lines). Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 covariance `δ_mod^(1/2)·χ(det Δ)·δ_EHLS^(−s/n)·|ν|^(sn/2)`, which the new progress entry cites for the compact picture (its extension factor is `δ^(1/2)χ(det Δ)⁻¹|det Δ|_E^s|ν|^(−sn/2)` with the library's modulus `|ν|^(−n²)|det Δ|_E^n`) | `n=1`, `χ=1`, `λ=1`, `|B|_E=4`; then the scalar `B=z∈F×`, `λ=z²` | README: `4^(−1/2)·4^(−s)=2^(−1−2s)`; library: modulus `4`, factor `2·4^s=2^(1+2s)`; product `1`. Scalar: `δ_mod=1` both ways, `|z|^(−ns)` against `|z|^(ns)` | the two are inverse characters, as §1.1's "explicit inverse-character" passage allows; at `s=0` README gives `1/2`, its own Check | none |
| §0.2 `δ_mod(m(B,λ))=|λ|^(n²)|det B|_E^(−n)` against the progress entries' `|ν|^(−n²)|det Δ|_E^n` | `B=2I_n`, `λ=4` over `ℂ/ℝ`; `n=1`, `|B|_E=4`, `λ=1` | `4^(n²)·4^(−n²)=1` on both; `1/4` (README) against `4` (library) | inverse conventions, consistent; the README's Check value `1/4` stands | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| generated status text, frontier item on §0.0/§0.3 (the README's §0.0 *Needs:*, unchanged) | ReductiveGroups Layer 7; ReductiveGroupsPartII RG2.0a and RG2.5 | yes, at this head: "Layer 7: structure theory"; RG2.0a.1–RG2.0a.4 (the last on Hermitian forms and unitary group schemes); RG2.5.1–RG2.5.2 | yes, as in the earlier reviews | no section of the README changed |
| README citations of SmoothRepresentationsOfLocalGroups (unchanged) | SR.0.4, SR.2.1–SR.2.3, SR.3.1, SR.3.3, SR.5.1–SR.5.3 | yes, at this head, one heading each | yes, as in the earlier reviews | since `05a3627` that roadmap gained SR.5.4 from `main` and its former SR.5.4–SR.5.5 became SR.5.5–SR.5.6; this README cites none of the moved ids |

- Changed lines in the folder since `05a3627`: 45, all in `PROGRESS.md` (7 added) and `STATUS.md` (19 added, 19 removed); both files are identical to `main`'s. `README.md` and `Suggested.lean`: 0 lines. Folder against the merge base: `README.md` alone, 34 insertions and 7 deletions, 2 headings added, none removed, 11 layers kept, no Lean declaration added or removed.
- Supplier folders changed since `05a3627` among those this README cites: SmoothRepresentationsOfLocalGroups (new SR.5.4, renumbering above), AutomorphicLFunctionsAndLocalFactors (new AL.4.1.3 only), AutomorphicFormsOnReductiveGroups (the density theorem of its §2.1 now named by its Tau Ceti declaration; this README cites no name from it). EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, MetaplecticAutomorphicForms, ReductiveGroupsPartII: 0 lines. SmoothRepresentationsOfLocalGroupsPartII §3.7 and LocalFactorsOfTwistsAndTypes §6.4 are present at this head.
- Pull request's text against this head: 51 README files agrees (51 folders); Lean files 13 against "fourteen" (C01); the title's 183 = 136 + 47 agrees with the description and is the subject of the question above; what the description says of this folder (LocalLanglandsCorrespondenceForG2 cites §10.8) is right. Against `main` the pull request changes nothing outside its 51 folders.
- Source locators checked against the text: 0; no passage of the roadmap changed, and the seeded targets lie in untouched text. Venues read for the scope check: 3 (EHLS and HEN02 from their first pages, CFK from its arXiv text and the manifest's DOI).
- Cross-roadmap citations resolved: 14 (the rows above, and the two sections of the last bullet but two).
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 41 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no owned object changed); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Two other open pull requests (#2772, #5417) change this folder and merge cleanly with this one. Ids this pull request adds to other suppliers that another open pull request adds too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11): the second to merge renumbers its addition and its citations; none is in this folder or cited by it. No id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: 0 passages compared, changed passages only, with 0 sources: the change adds no prose of the roadmap (two generated progress files, which cite no source); none shared. Largest share CFK, as in the previous review. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

Scope: mainstream mathematics — automorphic L-functions (number theory). Headlines: EHLS, Forum Math. Pi 8 (2020), and HEN02, Bull. Soc. Math. France 130 (2002), venues read on the papers' first pages; CFK, Ann. of Math. 200 (2024), read as arXiv v5, venue from the manifest's DOI. No cited author is the pull request's author.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; nothing changed that cites them.
- The description's statements about the other folders (the per-roadmap paragraphs, the split 136 + 47, the 106 new units): read only for the counts above and for what bears on this folder; each folder has its own review.
- The generated progress files' statements about the library (the compact-picture declarations they link): not opened at the pin; they are `main`'s generated text and not this pull request's change.

## Source issues

- none

## For the human reviewers

- none
