# Review of ModularDataClassificationCertificates (pull request #5442 at 3460ee3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. This head is accepted. The folder's change is the same as at the head read before: a paragraph break in the *Needs:* paragraph of 2.1, after which the ownership sentence on the model constructions, the remark that §3.2 supplies the application tuples, and the source lists stand in a paragraph of their own, word for word as on `main`. I checked that 2.1 uses nothing of §3.2 while §3.2 needs 2.1, that the *Needs:* paragraph as it now reads no longer contains the remark, the one supplier citation of 2.1, the Ng–Wang–Wilson locators of the paragraph, the description's sentences on this folder, and the elaboration. There are no findings, no small corrections and no format notes. One point is left for the human reviewers: the source cited most was not reread.

## Previous findings

- none: the previous review of this folder (at `ca148cb`) had no findings, small corrections or format notes, and the folder has not changed since that head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 symmetric-sum lemma ("the lemma" of the changed paragraph) | level 1; level 2; a constituent outside the family | Level 1: ρ=1⊕1, family {(1)}, U=I₂. Level 2: s=[[−½,√3/2],[√3/2,½]], t=diag(1,−1): s²=I, st = rotation by 2π/3, (st)³=I=s² | holds; for the sign character ρ(t)=−1 with family {trivial} no U exists, so membership is needed | none |
| 2.1 lift relations on the presentation of BraidedFusionAndModularData §3.2 | s=[[0,−1],[1,0]], t=[[1,1],[0,1]] | st=[[0,−1],[1,1]]; (st)²=[[−1,−1],[1,0]]; (st)³=−I=s²; s⁴=I | relations hold | none |
| 2.1: "The source uses `s_source=s⁻¹`; inverting a symmetric matrix preserves symmetry" | NWW2022 line 64 and footnote 1 (line 53); level-2 model | source s=[[0,1],[−1,0]] = inverse of the s above; in the level-2 model s⁻¹=s, symmetric, t unchanged | agrees | none |
| Changed paragraph: "§3.2 supplies and verifies the finite application tuples before using the lemma" | *Needs:* of §3.2; body of 2.1 | §3.2: "*Needs:* 1.2,2.1, …"; 2.1: the model construction "consumes no §3.2 list-completeness theorem" | 3.2 → 2.1 is a need; 2.1 → 3.2 is a remark on a consumer | none |
| Description: in §2.1 "the remark on §3.2's use of the lemma" leaves the *Needs:* paragraph | the *Needs:* text of 2.1 as the repository's reader of needs delimits it, base and head | base: runs from line 232 to "These locators refer to v1.", so includes "§3.2 supplies …"; head: ends at "constituent-membership hypothesis." | agrees | none |
| Description: outside two other roadmaps "no statement, hypothesis, source locator or Check changes" | the folder's diff | one line split into three (sentence end, blank line, "The separate"); no word added or removed; `Suggested.lean` identical to `main` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BraidedFusionAndModularData §3.2 (main) | yes, "3.2 Projective modular action" | yes: it sets as a target the presentation `SL₂(ℤ)=⟨s,t ∣ (st)³=s², s⁴=1⟩` that 2.1's lift relations instantiate | that folder is unchanged by this pull request |

- Source locators: 9 Ng–Wang–Wilson v1 locators of the changed paragraph read in arXiv v1 (printed page = page position): Definition 2.1 and Remark 2.2(ii) (p. 2; NWW2022 lines 75, 84), Lemma 2.9 (p. 4; line 233), Theorem 2.10 and Proposition 2.11 (p. 5; lines 255, 261), Proposition 3.2 (p. 6; line 315), Propositions 4.9, 4.10, 4.11 (pp. 10, 10, 12; lines 489, 519, 607); Theorem 4.7 = Hauptsatz 1 (line 475) and Hauptsatz 2 used in §4.5 (line 609) as 2.1's prose says. All agree.
- Record: the README at the merge base is `main`'s; no heading, layer, item, Check or Lean declaration is removed, renumbered or retitled.
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData §3.2 on main).
- Dependency check: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note of form (a bare `import Mathlib`) is not a remark.
- Elaboration of `Suggested.lean` (identical to `main`): nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- No file changed outside the pull request's own nine roadmap folders; main has not changed this folder since the merge base.
- Other open pull requests changing this folder (#5417, #5448): both heads merge cleanly with this one, and the description's shared-folders list names both.

Overlap check: read QuantumGroupModularData (open), BraidedFusionAndModularData (main); the third list is empty. The trace S-matrix, Verlinde formula, Gauss sums and the SL₂(ℤ) presentation are owned by BraidedFusionAndModularData and cited here; QuantumGroupModularData owns the quantum-group specialisation and consumes this roadmap's §2.1; nothing is owned twice.

Source independence: changed passages only: 1 changed passage (a paragraph break, no new wording) compared with Ng–Wang–Wilson v1 at its nine locators, none shared; largest share Ng–Rowell–Wen v2 (not recounted: no locator changed, and its text was not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 2.1 uses the symmetric congruence representations of Ng–Wang–Wilson (2022); 3.3 builds on the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README and the Ng–Wang–Wilson text read.

## Not verifiable

- Ng–Rowell–Wen v2 locators of the changed paragraph (Proposition II.4 items 1–13, equations (16)–(17)/(39), Definition II.5, equation (41), §III): the text is not in the sources cache and an attempt to read arXiv:2308.09670v2 through the sources service did not return a text in the time of this review. Their wording and locators are unchanged from `main`.
- The other targets of the seeded sample (1.1–1.3, 2.2, 3.1–3.3) lie in untouched text the change does not affect; not reread.

## Source issues

- none

## For the human reviewers

- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, could not be read this round; the changed paragraph's locators into it are unchanged from `main`.
