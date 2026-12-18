# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at a9a8991)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `07d4593`, made to read the pull request's title and description as they now stand: accepted. The folder is unchanged; the description's counts that the previous review could not reproduce now agree with this head (186 declarations closed in 28 consumer roadmaps, 51 README files and fifteen Lean files), and what it says of this folder is right. No finding and no small correction; one format note carried from the previous review, not blocking. Nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the description now reads "The pull request changes 51 README files and fifteen Lean files"; the head changes 51 `README.md` and 15 `Suggested.lean`, that of BorelRegulators among them (33 lines against `main`).
- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators in the README (106 lines). Carried as N01 above.
- The question on the title's count — settled: the title and description now say 186 = 139 + 47 in 28 consumer roadmaps, and the head gives 186 in 28 (the count is under Verified sound).
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8, which the description cites for LocalLanglandsCorrespondenceForG2: its first Check, that the trivial and the Steinberg representation of `GL₂` have the same `γ(s, · × χ, ψ)` | `χ = 1`, `ψ` unramified; then `q = 2`, `s = 0` | trivial: `γ(s+½)γ(s−½)` with `γ(s) = (1−q^(−s))/(1−q^(s−1))`; Steinberg: `−q^(½−s)(1−q^(−s−½))/(1−q^(s−3/2))`; quotient `(1−x)/(1−1/x)·(−x)⁻¹ = 1`, `x = q^(½−s)`; at `q=2, s=0`: `(1−√2)/(1−1/√2) = −√2` | equal, as the Check and the Layer 10 example (the monomial `−q^(1/2−s)`) say; genericity is what separates them | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `07d4593`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.8 *Needs:* (unchanged) | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes, at this head: "3.7 Rodier's heredity of genericity" | yes, as in the earlier reviews | no section of the README changed |

- Changed lines in the folder since `07d4593`: 0. Outside it since then: five files of ArithmeticLocallySymmetricSpaces, BorelRegulators and ExcursionOperatorsAndSpectralActionPartII (22 insertions, 81 deletions); this README cites none of the three roadmaps. Folder against the merge base: `README.md` alone, 34 insertions and 7 deletions, 2 headings added, none removed, 11 layers kept, no Lean declaration added or removed.
- Pull request's text against this head: against `main` the pull request changes 66 files in 51 folders, 51 `README.md` and 15 `Suggested.lean` ("51 README files and fifteen Lean files": true), nothing outside those folders. Declarations closed: 179 distinct `gap:` slugs present in a README at the merge base and absent at the head, in 27 READMEs, none added, and 7 of the 19 "must provide" contracts of GSp4NonregularModularityLifting, which carry no slug (12 remain, as the description says): 186 in 28 roadmaps, the title's and the description's figure; 139 + 47 = 186. LocalLanglandsCorrespondenceForG2 cites this roadmap's §10.8 and no longer declares the gln-generic-local-converse gap, as the description says.
- Source locators checked against the text: 0; no passage of the roadmap changed, and the seeded targets lie in untouched text.
- Cross-roadmap citations resolved: 3 (the row above; LocalLanglandsCorrespondenceForG2's citation of §10.8; LocalFactorsOfTwistsAndTypes §6.4, which still does not cite §10.8, so D01 stands).
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 42 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no owned object changed); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Two other open pull requests (#2772, #5417) change this folder and merge cleanly with this one. Ids this pull request adds to other suppliers that another open pull request adds too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11): the second to merge renumbers its addition and its citations; none is in this folder or cited by it. No id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: 0 passages compared, changed passages only, with 0 sources: the folder did not change; none shared. Largest share CFK, as in the previous review. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

Scope: mainstream mathematics — automorphic L-functions (number theory). Headlines: EHLS, Forum Math. Pi 8 (2020), and HEN02, Bull. Soc. Math. France 130 (2002), venues read on the papers' first pages; CFK, Ann. of Math. 200 (2024), read as arXiv v5, venue from the manifest's DOI. No cited author is the pull request's author.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; nothing changed that cites them.
- The description's statements about the other folders (the per-roadmap paragraphs, the split 139 + 47, the 106 new units in 27 suppliers): read only for the totals above and for what bears on this folder; each folder has its own review. The description beyond the length at which it was quoted for this review was not checked.

## Source issues

- none

## For the human reviewers

- none
