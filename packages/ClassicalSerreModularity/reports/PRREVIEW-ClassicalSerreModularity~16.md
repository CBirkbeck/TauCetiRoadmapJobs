# Review of ClassicalSerreModularity (pull request #4629 at 7bbc75a)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `d6ad8f0`: the folder is as the previous review accepted it, and this round reads the pull request's title and description, as they stand now, against the head. Accepted: no finding, no small correction and no format note. The one small correction of the previous review, on the description's opening paragraph, is repaired, and the description's entry for this folder agrees with the head. One licence question is left for the human reviewers.

## Previous findings

- The previous report (of `d6ad8f0`) had no finding (no R01).
- C01 — repaired: the description's opening paragraph now reads "numbered sections, each with at least one *Needs:* paragraph of its own"; each of §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 has exactly one (lines 530, 559, 571, 590, 610, 624, 634).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §R27.1.3, Lemma 8.2 and `auxiliaryPrimes`, which the description's entry and the retargeted citations (lines 31, 254, 672) name | `p = 5`; `p = 13`; `p = 2` | `p = 5`: `q ≡ 49 (mod 120)`, least prime 409. `p = 13`: `q ≡ 1 (mod 9240)`, `q ≡ 12 (mod 13)` give `q ≡ 46201 (mod 120120)`, one class of 23040. `p = 2`: `2 % 4 = 2`, excluded | the Lean conditions cut out one residue class prime to the modulus, as the README's Checks say; `p − 1` has no junk value |
| Description, entry for this folder: "R27.1 → 4, R33.1 → 3" | headings of the head against the merge base `05dde72` | 4 headings R27.1.1–R27.1.4 and 3 headings R33.1.1–R33.1.3 added, 0 removed; 18 insertions, 4 deletions | true |
| Description: "three citations of Khare–Wintenberger's Lemma 8.2, in the Conventions, the API of `auxiliaryPrimes` and Suggested Lean forms, name §R27.1.3" | the folder's diff against the merge base | lines 31, 254 and 672 change `R27.1` to `§R27.1.3`; no fourth | true |
| Description: other citations stay layer citations, "among them those in Scope and ownership" | lines 684, 685 | line 684 cites R27.1 for the Dickson collection; line 685 cites R33.1 for the unitary tower and the twist-two vanishing | true |
| Description: one sentence corrected in the route of `I.1/residually-irreducible-ordinary-lifting` | the folder's diff, word by word | one line of that target changes: "whose printed proof bounds, through Waldschmidt's theorem," becomes "which rests on the bound, stated just before it through Waldschmidt's theorem, of"; nothing else reworded | true |
| Description: "each with at least one *Needs:* paragraph of its own" | the seven new sections | 7 sections, 7 *Needs:* paragraphs, one in each | true |
| Description: merge base `05dde72`, `main` last merged 2026-12-16, "91 changed READMEs" | `git merge-base`, the last merge commit, the changed files | merge base `05dde72`; last merge `70f8b4d`, dated 2026-12-16; 108 changed files, 91 of them a `README.md` | true |
| Title, "Divide the remaining large layers into sections" | the folder's change | two layers divided, no layer or item removed, retitled or renumbered; `Suggested.lean` untouched | describes the change |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d6ad8f0`. No section changed since that head, so there is no new supplier citation to tabulate; the earlier table of citations stands.

- Change since `d6ad8f0`: 0 lines in the folder. The pull request's other changes since then lie in DiamondsAndVStacksPartII and EllipticCurveModularity, folders of the same pull request, each reviewed on its own.
- Changes outside roadmap folders: none; all 108 changed files are a `README.md` or a `Suggested.lean` under 91 roadmap folders.
- Dependency check: `depcheck: 50 roadmaps, 191 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against 05dde72c24b2 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all pass on this head for this folder; the one note, on the bare `import Mathlib`, is about form and no remark.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else; 9 declarations, unchanged.
- Main since the merge base: two merged changes touch this README (the Skinner–Wiles locators and Theorem A of `I.1/residually-reducible-ordinary-lifting` with its *Needs:* line, and the *Needs:* line at line 483). A three-way merge of this head with main's README is clean, and neither touches a line this pull request changes.
- Other open changes to this folder: #7280 (three lines, in `I.1/residually-reducible-ordinary-lifting` and after line 483) and #7284 (two lines, the *Needs:* line of §R33.1.1 and one row of the supplier table) each merge cleanly into this README; their conflicts with this pull request are in other folders.

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared: §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 are owned here and cited, not restated, by them.

Source independence: changed passages only; no passage changed since `d6ad8f0`, so 0 passages compared with 0 sources. Largest share of the README's locators: [KW-II], 12 of 56 keyed locators. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

Scope: mainstream mathematics — number theory; the pull request adds no target here, only section headings. Headlines: Khare–Wintenberger, Invent. Math. 178 (2009) and Ann. of Math. 169 (2009); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008). Venues read on the DOI record, the journal's page, Numdam and the article. No cited author is the pull request's.

## Not verifiable

- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The description's counts for the whole tree (the figures it reports for cycles, unresolved citations, held and unsectioned layers, and "thirty-nine layers") were not recomputed: they concern the other folders. The description as read here is cut off inside the entry for KloostermanMomentsAndPotentialAutomorphy; what follows was not read.
- The downstream-use check is not run in an incremental re-review.

Automatic checks set aside as false positives: the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 483): that roadmap's sentence on identifiers maps R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Error** in SW01 at the paragraph before Lemma 2.2 and Lemma 2.2, p. 191: the source says, citing Waldschmidt, that the `ℤ_p`-rank of the minus part of the abelian pro-`p` Galois group attached to `F′` is at most `d/2`; it should be restricted to `F′` not CM (over `ℚ` an imaginary quadratic `F′` has minus rank 1 > 1/2); affects a stated result.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References). The sources service gives `msp.org` no licence class, so [Ri] was not read.
