# Review of ModularDataClassificationCertificates (pull request #4815 at be7c9b1)

**Verdict:** accepted

**Summary.** Accepted: the two format notes of the previous round are repaired, and the repairs change no statement and introduce no problem. In 2.1 the sentence on Nobs–Wolfart now says that those results are not inputs and that the corresponding statements are owned targets, the source is named in full, and the reference list carries Nobs–Wolfart with the bibliographic data Ng–Wang–Wilson give. One format note, not blocking. The scope questions of the earlier rounds remain with the human reviewers.

## N01 — One "NWW" remains, as a subscript, in 2.1

In 2.1 (line 174) the convention sentence writes `s_NWW=s⁻¹`; the abbreviation is still introduced nowhere, although the sentence's own subject ("The source") makes the meaning recoverable. Writing "the source's s is s⁻¹ here", or `s_source`, would remove the last undefined abbreviation.

## Previous findings

- N01 — repaired: "Those results are not inputs here: the corresponding statements are the owned targets above."
- N02 — repaired: "Ng–Wang–Wilson cites Nobs–Wolfart Hauptsatz 1 (its Theorem 4.7) …"; the reference list adds Nobs–Wolfart, Comment. Math. Helv. 51(4) (1976), 491–526. One subscript `s_NWW` remains (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 attribution of the model results to Nobs–Wolfart (cited by the changed sentence) | NWW2023 lines 475, 495, 570 | Theorem 4.7 is headed "[22, Hauptsatz 1]"; special models "[22, Sec. 6]"; unary `λ≥2` "[22, Satz 8]" | as the README says | none |
| 2.1 unary decomposition behind Satz 8 | `p=3, λ=2`; `p=5, λ=2`; `p=3, λ=3` | `p^λ = 2·(p²−1)p^{λ−2}/2 + p^{λ−2}`: 9 = 4+4+1; 25 = 12+12+1; 27 = 12+12+3 | dimensions consistent with two new constituents plus the level-`p^{λ−2}` part | none |
| New reference entry against the bibliography of Ng–Wang–Wilson | NWW2023 lines 661–664 | [22] = Nobs and Wolfart, part II, Comment. Math. Helv. 51(4), 491–526, 1976; [21] = Nobs alone, part I, 465–489 | README entry agrees with [22] in authors, title, part, volume, pages, year | none |
| 2.1 ownership sentence against the rest of 2.1 | lines 150–154 and 167–173 | invariance, unitary subrepresentation and selected irreducibility are owned; Hauptsatz 2 (general classification) stays outside, as line 170–173 says | the new sentence agrees with both | none |

The rows for the untouched statements stand as in the previous review, of `c99b37a`.

- Source locators checked against the text: 4 in the changed passages (Ng–Wang–Wilson arXiv:2203.15701v1: Theorem 4.7, the paragraph after Proposition 4.9 citing §6, the citation of Satz 8 in §4.4, bibliography items [21]–[22]). Of the seeded sample only 2.1 falls in the changed passages.
- Library declarations opened at the pin: none; the diff touches no Lean statement, and `Suggested.lean` and `metadata.toml` are byte-identical to `c093044`, as the description says.
- Cross-roadmap citations resolved: none in the changed passages; BraidedFusionAndModularData §3.2 is unchanged by the diff.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else.
- Pull request text: read against this head; the opening paragraph states this change (timeless wording, the source's name written out, the Nobs–Wolfart reference, no target or declaration changed); no sentence is contradicted and no change is left unstated.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts, the symmetric-sum lemma, the Weil models and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 2 passages compared with 1 source (Ng–Wang–Wilson v1), none shared beyond the bibliographic data of a reference; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts.

## Not verifiable

- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read; the new reference entry was checked against the bibliography of Ng–Wang–Wilson only, which is what the entry says it rests on.
- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1, which was.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the earlier reviews.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest; Ng–Wang–Wilson was read from the arXiv text.

## Source issues

- none

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which the source takes from Nobs–Wolfart (Hauptsatz 1, §6, Satz 8); that text, now in the reference list, was read by neither the author nor this review.
