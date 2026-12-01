# Review of SmallRamificationAndAbelianVarietyBaseCases (pull request #3391 at 80333b9)

**Verdict:** accepted

**Summary.** Accepted, with no finding. This is an incremental re-review: the folder is unchanged since the review of `673e3d9` (0 changed lines), so this round read the pull request's title and description against the head; the three mismatches the previous review reported are repaired, and no sentence about this folder or about the size of the change is contradicted by the head. There is no small correction; three format notes carry over from untouched text, none blocking. One licence question from earlier reviews remains for a human.

## N01 — The name `ContinuousRep.IsAbsolutelyIrreducible` (README line 218) is in code font, but nothing declares it

Neither the pinned Mathlib and Tau Ceti nor `TauCetiRoadmap/ArithmeticGaloisRepresentations/Suggested.lean` declares it; that roadmap writes it in italics as a proposed name (its README line 627). A reader who searches for it after reading “defines” finds nothing. Italics, as the owner uses, or “a predicate it proposes” would make the status clear.

## N02 — Untouched text: README lines 169, 2135, 2648 write `RankTwoOrdinaryEndpoints` in code font, but nothing declares it

LocalGaloisDeformationRings on `main` has §0.3 under that title and no identifier of that name. Writing the title in prose would avoid suggesting a declaration.

## N03 — Untouched text: three wording slips

“by §5.0d and §5.0d” (§5.11, line 2559) repeats one reference; “ClassicalArithmeticCompletion ClassicalArithmeticCompletion §5.1” (Dependencies of Layer 4) repeats the name; the *Needs:* line of the quaternionic Jacobian target runs into the last Check bullet of §5.0c (line 2000).

## Previous findings

The previous review had no finding (no R-numbered point). Its small correction and format notes are accounted for here:

- C01 (description against the head) — repaired: the B2 row now reads “the irreducibility paragraph of "Further Mathlib and Tau Ceti contracts"”; the description says “the diff (21 files)” and “It changes three `Suggested.lean` files”, and the head's diff is 21 files, three of them `Suggested.lean`.
- N01–N03 — not repaired: the folder's files are identical to those of `673e3d9`; written again above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| README lines 214–219 (the sentence the description's B2 row describes): ArithmeticGaloisRepresentations §1.7 defines “the same notion” as this roadmap's matrix `IsAbsolutelyIrreducible` | `Q₈ ⊂ SL₂(𝔽₃)`, `i = (0,−1;1,0)`, `j = (1,1;1,−1)`, `k = ij = (−1,1;1,1)` (non-abelian) | Span: `aI+bi+cj+dk = 0` gives `2b = 0`, `2a = 0`, `c = d`, `c = −d`: dimension 4. Matrix: eigenvector `(1,−λ)` of `i`, `λ² = −1`; `j`-stable forces `λ = −1`: none | Both: absolutely irreducible |
| Same | Cyclic: `i` alone on `𝔽₃²` (irreducible over `𝔽₃`, `X²+1` has no root) | Span `{I, i}`, `i² = −I`: dimension 2 < 4. Over `𝔽₉` the lines `(1, ∓√−1)` are stable | Both: not absolutely irreducible; separates it from plain irreducibility |
| Description, B2 row: “each now names `ContinuousRep.IsAbsolutelyIrreducible` of `ArithmeticGaloisRepresentations` §1.7. No predicate is removed and no bridge lemma is added” | Folder diff against the merge base `e4921d5` | 3 insertions, 1 deletion, all in README lines 214–219; 0 headings and 0 Lean declarations removed or added; §1.7 on `main` at line 588, definition at 627 | Description agrees with the head |
| Description: “Prose fixes to 18 roadmap READMEs”, “the diff (21 files)”, “It changes three `Suggested.lean` files”, no `STATUS.md`/`PROGRESS.md`, `umbrellas/`, `.github/` | `git diff --stat` of the head against the merge base | 21 files, 121 insertions, 139 deletions; 18 `README.md`; `Suggested.lean` of ExpanderGraphs, LinearFormsInLogarithms, LocalVariationalFieldTheory; none of the excluded paths | Description agrees with the head |

Rows for the untouched statements stand as in the previous review, of `673e3d9`.

- Source locators checked against the text: none. The folder did not change, the README flags no locator as unverified, and no sampled target lies in changed text.
- Library declarations opened at the pin: `IsAbsolutelyIrreducible` searched in the pinned Mathlib and Tau Ceti (no occurrence, as N01 says); `Suggested.lean` lines 106–113 reread (`GeneralLinearGroup.map (algebraMap F (AlgebraicClosure F))`, `toLin`, `Units.coeHom`, `Representation.IsIrreducible`).
- Cross-roadmap citations resolved: 2. ArithmeticGaloisRepresentations §1.7 on `main` (heading line 588, definition lines 627–633); AlgebraicModularFormsAndSerreWeights R15.4, reported as found nowhere, resolves through that README's line 1670 (“R15.1–R15.5 for Layers 1–5”).
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings (lines 61, 72, 98, 143, 148, 153, 188, 209, 233, 236, 239, 242, 245) and nothing else.
- Record: no heading, layer, item or Lean declaration removed, retitled or renumbered against the merge base; the folder's only changed file is `README.md`. Every other changed file lies in a folder that is this pull request's own; nothing outside the roadmap folders changed.
- Pull request text: title and description (as far as quoted; the quote is cut inside “What was verified, and how”) read against the head; no sentence contradicted, no change of this folder left unstated.

Overlap check: read ArithmeticGaloisRepresentations (§1.7), SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, ClassicalSerreModularity (on `main`) and AbelianSurfacesModularity (open), as in the previous review; absolute irreducibility: ArithmeticGaloisRepresentations §1.7 owns the general predicate, this roadmap keeps the `GL₂`-matrix specialisation its headlines need; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; no passage of the folder changed since `673e3d9`, so 0 passages compared with 0 sources at this round. Largest share of locators: schoof, about 33 of roughly 170 (count carried from the earlier reviews). No layer added, removed or reordered, so the arrangement was not compared again: independent.

Research link: Layers 2–5 prove the base cases of Tate (1994), Serre, Fontaine (1985) and Schoof (2005) and Snowden's weight-two realisation (2009), on which Khare–Wintenberger (2009) and Dieulefait–Pacetti rest their proofs of Serre's modularity conjecture; rests on README §§2.5, 5.12 and 6.1.

## Not verifiable

- None in the changed or affected text. The sampled targets lie outside it and were not reread.
- The part of the description after the cut of the quoted text was not read.

## Source issues

- none

## For the human reviewers

- Licence, open from earlier reviews and unaffected by this change: schoof was read from the author's page in a copy bearing the publisher's download stamp, and Fontaine's paper from the scan the README links. Whether these hosts are legal copies is for a human.
