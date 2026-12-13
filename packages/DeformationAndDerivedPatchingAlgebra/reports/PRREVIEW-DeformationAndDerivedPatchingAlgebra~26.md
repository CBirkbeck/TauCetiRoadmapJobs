# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at e12f7ae)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f57e67f`, so this round checks the title and description against this head, and the text of other folders of the pull request that newly cites this roadmap. It is accepted with no finding. One small correction (the description still says that #3027 words two sentences of this README differently and conflicts with this pull request there; at #3027's present head the wording is identical and the two merge cleanly) and one format note on untouched text remain, neither blocking. Nothing is left for the human reviewers.

## C01 — The description says #3027 conflicts with this pull request in this README; at #3027's present head it does not

A maintainer who reads the paragraph "Other open pull requests that edit these READMEs" will expect a conflict, and a rule for resolving it, that no longer exists. The description says: "#3027 conflicts with this pull request only in DeformationAndDerivedPatchingAlgebra: it makes the correction of §3.2 and of the PurityOfBranchLocus §0.3 contract (Notes for review) in other words, so the two heads differ on exactly those two lines". At #3027's head `a4a420e` the §3.2 sentence (line 522 here) and the PurityOfBranchLocus §0.3 contract (line 1968 here) are character for character the same as at this head, and a trial merge of `a4a420e` with `e12f7ae` reports no conflict in any file.

The text that would be right: "#3027 makes the same correction of §3.2 and of the PurityOfBranchLocus §0.3 contract, in the same words, and adds §3.12a to DeformationAndDerivedPatchingAlgebra; it merges with this pull request without conflict." The sentence that follows ("Whichever of #3027 and this pull request merges second keeps this pull request's wording of both lines …") can then go. The sentence on #5289 stays as it is: it is still true (one conflict, at the end of the References list of this README, and nowhere else).

## N01 — Untouched text: §2.5's source line (line 420) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `f57e67f`, had no finding (no R01). Its small correction and format note are accounted for here.
- C01 (the description did not announce the conflict with #3027) — repaired, then overtaken: the description now states the conflict, "#3027 conflicts with this pull request only in DeformationAndDerivedPatchingAlgebra", but #3027 has since taken this wording: C01 above.
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `f57e67f` changes no statement of this folder (0 lines). The rows are for the statements the description and the newly changed text of other folders cite.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §4.8, second Check (reduced, not a domain) | `A=B=O[[x]]/(x²−p)`, `p` not a square in `E` | `(x−y)(x+y)=x²−y²=p−p=0` in `O[[x,y]]/(x²−p,y²−p)` | `x±y≠0`: the ring is `O`-free on `1,x,y,xy` | zero divisors; generic fibre `E(√p)×E(√p)` reduced; as stated |
| §4.8, flatness Check | `A=k[[x]]`, `B=O[[y]]/(y²−π)` | `A⊗̂_O B=k[[x,y]]/(y²−π)=k[[x,y]]/(y²)` since `π=0` in `k` | `y≠0`, `y²=0` | nonzero nilpotent; flatness needed, as stated |
| §4.8, first Check | `O[[X]]⊗̂_O O[[Y]]` | `O[[X,Y]]` | regular of dimension 3, a domain | as stated |
| §4.9, first Check | `A=O[[x]]/(x²−π)`, `E′=E(a)`, `a²=π` | `x²−π=(x−a)(x+a)` over `O′` | `(x−a)−(x+a)=−2a≠0` in characteristic 0: two distinct minimal primes, quotients `O′` | as stated |
| §4.9, comparison with Mathlib's notion | `O[[x,y]]/(xy−π)` | regular, so a domain, also after `⊗_O O′` for `O′` with uniformiser `ϖ`, `π=uϖ^e`: `xy−uϖ^e` irreducible | special fibre `k[[x,y]]/(xy)`: `x·y=0` | geometrically integral in the README's sense, special fibre not a domain; as stated |
| §3.2 / contract, as the description's note describes them | pinned statement | `globalDimension R = ringKrullDim R` for `[IsRegularLocalRing R]` | README: "global dimension equal to `dim A`" | agrees; description's note agrees with lines 522 and 1968 |

Rows for all other statements stand as in the previous review, of `f57e67f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 1901) | CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 | yes (this pull request, lines 99 and 108 of that README) | yes: §2.1 applies §§4.8–4.9 "for reducedness and the splitting extension" to the auxiliary Kisin rings, and lists them in its needs | a consumer entry, not a supplier citation |
| GL2ModularityLifting §5.20 needs line (new since `f57e67f`, another folder) | DeformationAndDerivedPatchingAlgebra §§5.2–5.8 | yes: §5.2 Finite decorated data … §5.8 Characteristic-zero patching and a uniform cotangent bound | the sections exist with their subjects; whether they cover that use is for the review of GL2ModularityLifting | no id of this roadmap is renumbered |

- Pull request's text against this head: 28 files change, 24 README files and 4 Lean files, in 24 folders, all the pull request's own (description: "README files (24) and four Lean files"); the table of new units sums to 35 units in 16 suppliers (1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1), as the title's bullet says; 25+4+1+7 = 37, as the title says; for this folder the change against `main` is 33 insertions and 3 deletions: two new headings (§§4.8, 4.9), the two corrected sentences (§3.2, the PurityOfBranchLocus contract), one sentence appended inside Downstream consumers and two entries appended to References, all of which the description states. No heading or Lean declaration is removed. The description was read in full from the live pull request (head `e12f7ae`).
- Open pull requests at their present heads: #3027 (`a4a420e`) merges with this head without conflict and has the two sentences in identical words (C01); #5289 (`c804fa7`) conflicts only in this README, at the end of the References list, and has the two sentences in identical words, as the description says. No id is dropped or shared; the double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 with #4856 belongs to that folder's review and the description states it.
- Library at the pin, opened: `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`).
- Source locators: the diff changes none; none of the 15 seeded targets lies in changed text (there is none). The README flags no locator as unverified.
- Record: 9 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, LocalGaloisDeformationRings; nothing shared (as in the previous review; the folder did not change).

Source independence: 0 passages compared, changed passages only (the folder has no changed passage since `f57e67f`); the comparisons of the previous reviews stand; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
