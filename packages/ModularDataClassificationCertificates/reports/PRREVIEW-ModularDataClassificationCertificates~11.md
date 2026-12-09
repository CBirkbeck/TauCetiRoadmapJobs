# Review of ModularDataClassificationCertificates (pull request #4815 at 8669313)

**Verdict:** accepted

**Summary.** Accepted: the one format note of the previous round is repaired. The convention sentence of 2.1 now writes `s_source=s⁻¹`, whose subscript is explained by the sentence's own subject, and no "NWW" remains in the folder; the change touches no statement and introduces no problem. No finding, no small correction and no format note. The scope questions of the earlier rounds remain with the human reviewers.

## Previous findings

- N01 — repaired: "The source uses `s_source=s⁻¹`; inverting a symmetric matrix preserves symmetry and leaves the diagonal t-matrix unchanged." No occurrence of "NWW" remains in the README or the Lean file.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 convention sentence: replacing s by s⁻¹ keeps symmetry and t (the changed line) | generators `𝔰=[[0,−1],[1,0]]`, `𝔱=[[1,1],[0,1]]`; pointed ℤ/3 datum; semion datum | `𝔰⁻¹=[[0,1],[−1,0]]=𝔰³`, 𝔱 untouched; ℤ/3: `S⁻¹=S̄`, entries `1,ω²,ω` over √3, symmetric; semion: `S⁻¹=S`; in general `(S⁻¹)ᵀ=(Sᵀ)⁻¹=S⁻¹` | true as written; the renamed subscript changes no value | none |
| 2.1 non-symmetric control for the same sentence | `M=[[1,1],[0,1]]` | `M⁻¹=[[1,−1],[0,1]]`, not symmetric: symmetry of the inverse does use symmetry of S | sentence's hypothesis is used | none |

The rows for the untouched statements stand as in the previous review, of `be7c9b1`.

- Source locators checked against the text: none; the changed line carries no locator, and of the seeded sample only 2.1 contains it.
- Library declarations opened at the pin: none; the diff touches no Lean statement, and `Suggested.lean` and `metadata.toml` are byte-identical to `c093044`, as the description says.
- Cross-roadmap citations resolved: none in the changed passage; the citation of BraidedFusionAndModularData §3.2 in the Needs line of 2.1 is unchanged.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else.
- Pull request text: read against this head; its first paragraph states this change (the subscript `s_source` in §2.1, statements and Lean file unchanged); no sentence is contradicted and no change is left unstated.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts, the symmetric-sum lemma, the Weil models and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 1 passage compared with 0 sources (the changed line is a one-token renaming in the roadmap's own notation, with nothing of a source's wording to compare); largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts.

## Not verifiable

- That Ng–Wang–Wilson's generator convention is the inverse of the README's: not read again this round (the text is not among the roadmap's recorded sources); the previous reviews passed the sentence, and this change alters only its subscript.
- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read, as before.
- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the earlier reviews.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest.

## Source issues

- none

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which the source takes from Nobs–Wolfart (Hauptsatz 1, §6, Satz 8); that text, in the reference list, was read by neither the author nor this review.
