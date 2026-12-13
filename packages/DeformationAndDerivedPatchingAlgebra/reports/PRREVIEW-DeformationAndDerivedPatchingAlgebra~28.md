# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e12f7ae`, so this round reads the title and description against this head. It is accepted with no finding. The description's paragraph on #3027, the small correction of the previous review, is now right, and nothing else in the title or description is contradicted by this head for this folder. One format note on untouched text remains, not blocking. Nothing is left for the human reviewers.

## N01 — Untouched text: §2.5's source line (line 420) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `e12f7ae`, had no finding (no R01). Its small correction and format note are accounted for here.
- C01 (the description said #3027 conflicts in this README) — repaired: "#3027 makes the same correction of §3.2 and of the PurityOfBranchLocus §0.3 contract (Notes for review), in the same words, and adds §3.12a …; it merges with this pull request without conflict."
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `e12f7ae` changes no statement of this folder (0 lines). The rows are for the statements the description cites, recomputed at this head.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §4.8, second Check (reduced, not a domain) | `A=B=O[[x]]/(x²−p)`, `p` not a square in `E` | `(x−y)(x+y)=x²−y²=p−p=0` in `O[[x,y]]/(x²−p,y²−p)` | ring `O`-free on `1,x,y,xy` (rank 4 = 2·2), so `x±y≠0` | zero divisors, generic fibre `E(√p)×E(√p)` reduced; as stated |
| §4.8, flatness Check | `A=k[[x]]`, `B=O[[y]]/(y²−π)` | `π=0` in `A`, so `A⊗̂_O B=k[[x,y]]/(y²)` | `y≠0`, `y²=0` | nonzero nilpotent; flatness needed, as stated |
| §4.9, second Check | `A=O[[u,v]]/(uv)` | `A/(u)=O[[v]]`, `A/(v)=O[[u]]`; `π` regular on `A` | each of dimension `1+1=2`; a domain after every `⊗_O O′` | as stated; `A` is `O`-flat, so inside the hypotheses |
| §4.9, flatness Check | `A=k[[x]]`, `E″/E′` of ramification index `e>1` | `k′[[x]]⊗_{O′}O″=(O″/π′O″)[[x]]` | `π″≠0`, `(π″)^e=unit·π′=0` | nonzero nilpotent; as stated |
| §3.2 and the PurityOfBranchLocus §0.3 contract, as the description's note describes them | pinned statement; a field, a discrete valuation ring | `globalDimension R = ringKrullDim R` for a regular local ring: 0=0, 1=1 | README line 522: "global dimension equal to `dim A`"; line 1968: "global dimension `d`" | agrees with the pin and with the description's note |

Rows for all other statements stand as in the previous review, of `e12f7ae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 1901) | CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 | yes (this pull request; lines 99 and 108 of that README cite §§4.8–4.9) | yes | a consumer entry, not a supplier citation; no section of this folder changed since `e12f7ae` |

- Pull request's text against this head, read in full from the live pull request (head `dee488e`): 28 files change, 24 README files and 4 Lean files, in 24 folders, all the pull request's own (16 suppliers and 8 consumers, as the description counts); the table of new units sums to 35 in 16 suppliers; 25+4+1+17 = 47, as the title says, and the 17 are 3+1+2+1+10; for this folder the change against `main` is 33 insertions and 3 deletions: two new headings (§§4.8, 4.9), the two corrected sentences (§3.2, the PurityOfBranchLocus contract), one sentence appended in Downstream consumers and two entries appended to References, all of which the description states. No heading or Lean declaration is removed. The description has no summary block.
- Open pull requests at their present heads: #3027 (`f9436a3`) merges with this head without conflict, has the two corrected sentences in identical words and adds §3.12a; #5289 (`b9c2d6d`) conflicts in this README only, in the last lines of the References list, and has the two sentences in identical words; both as the description says. No id is dropped or shared; the double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 with #4856 belongs to that folder's review and the description states it.
- Files changed outside the folder since `e12f7ae` (the READMEs of ArithmeticKTheoryPartII and EllipticCurveModularityTotallyReal): neither change mentions this roadmap.
- Library at the pin, opened: `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`); `IsRegularLocalRing.globalDimension_le`, the former name, occurs in neither pinned library, as the description says.
- Source locators: the diff changes none; none of the 15 seeded targets lies in changed text (there is none). The README flags no locator as unverified.
- Record: 9 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, LocalGaloisDeformationRings; nothing shared (as in the previous review; the folder did not change).

Source independence: 0 passages compared, changed passages only (the folder has no changed passage since `e12f7ae`); the comparisons of the previous reviews stand; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
