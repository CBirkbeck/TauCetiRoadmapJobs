# Review of ClassicalSerreModularity (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `70f8b4d`: the folder is as the previous review accepted it, and this round reads the pull request's title and description against the head. Accepted: no finding. The title and the description's entry for this folder agree with the head; one small correction concerns a sentence of the description's opening paragraph, and there is no format note. One licence question is left for the human reviewers.

## C01 — The description says each new section closes on a *Needs:* paragraph; in this folder five of the seven go on after it

A reader who takes the opening paragraph literally ("numbered sections that close on a *Needs:* paragraph") expects the *Needs:* paragraph to be the last text of a section. At this head that holds for §R27.1.2 (line 559) and §R27.1.4 (line 590) only. §R27.1.1 has its *Needs:* paragraph at line 530 and continues with the suggested predicate, its API and seven Checks to line 550; §R27.1.3 has it at line 571, followed by the sentence on `Suggested.lean` and four Checks; §§R33.1.1, R33.1.2 and R33.1.3 have it at lines 610, 624 and 634, each followed by Checks. Every section does carry exactly one *Needs:* paragraph, so nothing in the README needs to change; the description would be right with "numbered sections, each with its own *Needs:* paragraph".

## Previous findings

- The previous report (of `70f8b4d`) had no finding (no R01), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §R27.1.3, Lemma 8.2 and `auxiliaryPrimes`, which the retargeted citations (lines 31, 254, 672) name | `p = 5`; `q = 409`, `q = 13`, `q = 49` | congruences give `q ≡ 49 (mod 120)`, one class of `φ(120) = 32`; 49, 169, 289 composite, 409 prime; `409 mod (8, 3, 2, 5) = (1, 1, 1, 4)`; `13 mod 8 = 5` | README Checks and Example (lines 576–579, 594) agree with the Lean conditions; `p − 1` has no junk value since `p ≡ 1 (mod 4)` |
| `IsProjConj`, scalar `z` | `z = 0` | `ρ(a)` invertible, so `det ρ(a) = z² det ρ(τbτ⁻¹)` forces `z` a unit | the zero scalar is excluded without a hypothesis |
| Description, entry for this folder: "R27.1 → 4, R33.1 → 3" | headings of the head against the merge base `05dde72` | 4 headings R27.1.1–R27.1.4 and 3 headings R33.1.1–R33.1.3 added, 0 removed; 18 insertions, 4 deletions | true |
| Description: "three citations of … Lemma 8.2, in the Conventions, the API of `auxiliaryPrimes` and Suggested Lean forms, name §R27.1.3" | the folder's diff | lines 31 (Conventions), 254 (API of `auxiliaryPrimes`), 672 (Suggested Lean forms): `R27.1` → `§R27.1.3`; no fourth | true |
| Description: other citations stay layer citations, "among them those in Scope and ownership" | lines 684, 685 | line 684 cites R27.1 for the Dickson collection; line 685 cites R33.1 for the unitary tower and the twist-two vanishing | true |
| Description: one sentence corrected in the route of `I.1/residually-irreducible-ordinary-lifting` | the folder's diff | one changed line in that target (the sentence on [SW01], Lemma 2.2); no other reworded sentence | true |
| Description: merge base `05dde72`, `main` last merged 2026-12-16 | `git merge-base`, last merge commit | merge base `05dde72`; last merge `70f8b4d`, dated 2026-12-16 | true |
| Title, "Divide the remaining large layers into sections" | the folder's change | two layers divided, no layer or item removed, retitled or renumbered; `Suggested.lean` untouched | describes the change |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70f8b4d`. No section changed since that head, so there is no new supplier citation to tabulate; its table of citations stands.

- Change since `70f8b4d`: 0 lines in the folder (`git diff 70f8b4d d6ad8f0` on the folder is empty). The pull request's other changes since then lie in other roadmap folders of the same pull request, each reviewed on its own.
- Changes outside roadmap folders: none; all 108 changed files are a `README.md` or a `Suggested.lean` under 91 roadmap folders.
- Dependency check: `depcheck: 42 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass on this head for this folder; the one note, on the bare `import Mathlib`, is about form and no remark.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else.
- Library declarations opened: none anew; `Suggested.lean` is unchanged (9 declarations).
- Other open changes to this folder: #5417 merges cleanly; #7222 changes one other target here (the source line and an added statement of `I.1/residually-reducible-ordinary-lifting`, on [SW99]) and merges cleanly in this README; its conflicts with this pull request are in six other folders.
- Venues read for the scope line: 4 ([KW-I] by its DOI record, [KW-Ann] on the journal's page, [SW99] on Numdam, [CHT] in the text held locally).

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared: §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 are owned here and cited, not restated, by them.

Source independence: changed passages only; no passage changed since `70f8b4d`, so 0 passages compared with 0 sources. Largest share of the README's locators: [KW-II], 12 of 56 keyed locators. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

Scope: mainstream mathematics — number theory; the pull request adds no target here, only section headings. Headlines: Khare–Wintenberger, Invent. Math. 178 (2009) and Ann. of Math. 169 (2009); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008). Venues read on the DOI record, the journal's page, Numdam and the article. No cited author is the pull request's.

## Not verifiable

- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The description's counts for the whole tree (the figures it reports for cycles, unresolved citations and unsectioned layers, and "thirty-nine layers") were not recomputed: they concern the other folders. The description as read here is cut off after the entry for PadicHodgeTheory; what follows was not read.
- The downstream-use check is not run in an incremental re-review.

Automatic checks set aside as false positives: the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 483): that roadmap's sentence on identifiers maps R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Error** in SW01 at the paragraph before Lemma 2.2 and Lemma 2.2, p. 191: the source says, citing Waldschmidt, that the `ℤ_p`-rank of the minus part of the abelian pro-`p` Galois group attached to `F′` is at most `d/2`; it should be restricted to `F′` not CM (over `ℚ` an imaginary quadratic `F′` has minus rank 1 > 1/2); affects a stated result.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References, lines 770 and 774). The sources service gives `msp.org` no licence class, so [Ri] was not read.
