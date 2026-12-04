# Review of SmallRamificationAndAbelianVarietyBaseCases (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** Accepted, with no finding. This is an incremental re-review: the folder is unchanged since the review of `80333b9` (0 changed lines), and the five commits made since then lie in other folders of the pull request. This round read the title and description against the head: the row on this folder, the file counts and the sentences that describe those five commits all agree with it. There is no small correction; three format notes carry over from untouched text, none blocking. One licence question from earlier reviews remains for a human.

## N01 — The name `ContinuousRep.IsAbsolutelyIrreducible` (README line 218) is in code font, but nothing declares it

Neither the pinned Mathlib and Tau Ceti nor `TauCetiRoadmap/ArithmeticGaloisRepresentations/Suggested.lean` declares it; that roadmap writes it in italics as a proposed name (its README line 627). A reader who searches for it after reading “defines” finds nothing. Italics, as the owner uses, or “a predicate it proposes” would make the status clear.

## N02 — Untouched text: README lines 169, 2135, 2648 write `RankTwoOrdinaryEndpoints` in code font, but nothing declares it

LocalGaloisDeformationRings on `main` has §0.3 under that title and no identifier of that name. Writing the title in prose would avoid suggesting a declaration.

## N03 — Untouched text: three wording slips

“by §5.0d and §5.0d” (§5.11, line 2559) repeats one reference; “ClassicalArithmeticCompletion ClassicalArithmeticCompletion §5.1” (Dependencies of Layer 4) repeats the name; the *Needs:* line of the quaternionic Jacobian target runs into the last Check bullet of §5.0c (line 2000).

## Previous findings

The previous review, of `80333b9`, had no finding (no R-numbered point) and no small correction. Its format notes are accounted for here:

- N01–N03 — not repaired: the folder's files are identical to those of `80333b9`; written again above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| README lines 214–219 (the sentence the description's B2 row describes): ArithmeticGaloisRepresentations §1.7 defines “the same notion” (Burnside's form) as this roadmap's matrix `IsAbsolutelyIrreducible` | `GL₂(𝔽₂) ≅ S₃` (non-abelian, `p = 2` divides the order) | Span: `I`, `(1,1;0,1)`, `(1,0;1,1)`, `(0,1;1,1)` give `E₁₂`, `E₂₁`, `E₂₂`, `E₁₁`: dimension 4. Matrix: unipotents fix only `(1,0)`, resp. `(0,1)`, over `𝔽̄₂`: no common line | Both: absolutely irreducible |
| Same | Cyclic: `g = (0,1;1,1)` of order 3 on `𝔽₂²` (`X²+X+1` irreducible over `𝔽₂`) | Span `{I, g}`, `g² = g + I`: dimension 2 < 4. Over `𝔽₄` the roots of `X²+X+1` give two stable lines | Both: not absolutely irreducible; separates it from irreducibility over `𝔽₂` |
| Description, B2 row: “`SmallRamificationAndAbelianVarietyBaseCases` (the irreducibility paragraph of "Further Mathlib and Tau Ceti contracts") … No predicate is removed and no bridge lemma is added” | Folder diff against the merge base `e4921d5` | 3 insertions, 1 deletion, README lines 217–219, under the heading at line 177; 0 headings, 0 Lean declarations removed or added; §1.7 on `main` at line 588, definition at 627 | Description agrees with the head |
| Description: “Prose fixes to 18 roadmap READMEs”, “the diff (21 files)”, “It changes three `Suggested.lean` files” | `git diff --stat` of the head against the merge base | 21 files, 139 insertions, 153 deletions; 18 `README.md`; `Suggested.lean` of ExpanderGraphs, LinearFormsInLogarithms, LocalVariationalFieldTheory | Description agrees with the head |
| Description, sentences on the five commits since `80333b9` (SatoTateGroups §8.2 and Chebotarev contract; AdelicAlgebraicGroups consumer row; ArithmeticStatisticsPartV pp. 26–36; StableHomotopyKTheory row and scope paragraph; LocalVariationalFieldTheory pairing `κ`) | The diff `80333b9..30bbd1b`: 5 files, 26 insertions, 22 deletions | Each sentence set beside its hunk: `J₀(23)`: `K = ℚ`, `E_A = ℚ(√5)`; row “§§7.26, 7.44” with AA.3.4, `main` “builds … on `SL₁(D)`”; “§9 pp.26–36”; one table row removed; “positive definite Ad-invariant” | Description agrees with the head |

Rows for the untouched statements stand as in the previous review, of `80333b9`.

- Source locators checked against the text: none. The folder did not change, the README flags no locator as unverified, and no sampled target lies in changed text.
- Library declarations opened at the pin: none new; `Suggested.lean` line 107 (`IsAbsolutelyIrreducible`) reread for the table's first rows.
- Cross-roadmap citations resolved: 2. ArithmeticGaloisRepresentations §1.7 on `main` (heading line 588, definition line 627); AlgebraicModularFormsAndSerreWeights R15.4, reported as found nowhere, resolves through that README's range “R15.1–R15.5” as in the previous review.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 22 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings (lines 61, 72, 98, 143, 148, 153, 188, 209, 233, 236, 239, 242, 245) and nothing else.
- Record: no heading, layer, item or Lean declaration removed, retitled or renumbered against the merge base; the folder's only changed file is `README.md`. Every other changed file lies in a folder that is this pull request's own; nothing outside the roadmap folders changed.
- Pull request text: title and description (as far as quoted; the quote is cut inside the S4 bullet of “Left for a human decision”) read against the head; no sentence contradicted, no change of this folder left unstated.

Overlap check: read ArithmeticGaloisRepresentations (§1.7), SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, ClassicalSerreModularity (on `main`), as in the previous review; absolute irreducibility: ArithmeticGaloisRepresentations §1.7 owns the general predicate, this roadmap keeps the `GL₂`-matrix specialisation its headlines need; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; no passage of the folder changed since `80333b9`, so 0 passages compared with 0 sources at this round. Largest share of locators: schoof, about 33 of roughly 170 (count carried from the earlier reviews). No layer added, removed or reordered, so the arrangement was not compared again: independent.

Research link: Layers 2–5 prove the base cases of Tate (1994), Serre, Fontaine (1985) and Schoof (2005) and Snowden's weight-two realisation (2009), on which Khare–Wintenberger (2009) and Dieulefait–Pacetti rest their proofs of Serre's modularity conjecture; rests on README §§2.5, 5.12 and 6.1.

## Not verifiable

- None in the changed or affected text. The sampled targets lie outside it and were not reread.
- The part of the description after the cut of the quoted text was not read.

## Source issues

- none

## For the human reviewers

- Licence, open from earlier reviews and unaffected by this change: schoof was read from the author's page in a copy bearing the publisher's download stamp, and Fontaine's paper from the scan the README links. Whether these hosts are legal copies is for a human.
