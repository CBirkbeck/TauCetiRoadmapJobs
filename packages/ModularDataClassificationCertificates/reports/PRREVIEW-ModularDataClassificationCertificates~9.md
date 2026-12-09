# Review of ModularDataClassificationCertificates (pull request #4815 at c99b37a)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections of the previous round are repaired and the repairs introduce no mathematical problem. In 2.1 the supplied models are now unitary, the model parameters are located in §§4.1–4.4 of Ng–Wang–Wilson with the special models for `p = 2` and the unary ones for odd `p`, and invariance of the selected spans and the irreducibility needed in §3.2 are owned targets. Two format notes on the new wording, none blocking. The scope questions of the earlier rounds remain with the human reviewers.

## N01 — The new sentence on Nobs–Wolfart in 2.1 narrates what was read

In 2.1 (lines 154–157) "those original results have not been read or assumed as implemented inputs here" describes the state of the drafting, not the mathematics. The timeless content is already in the preceding sentence ("These are owned targets, not supplied consequences…"); the clause would read, for example, "those results are not inputs here: the corresponding statements are the targets above".

## N02 — "NWW" and "Nobs–Wolfart" are used without being introduced

In 2.1 (line 154) "NWW cites" uses an abbreviation the README defines nowhere (elsewhere the source is "Ng–Wang–Wilson"), and Hauptsatz 1, §6 and Satz 8 of Nobs–Wolfart are located without a bibliographic entry in the reference list. Writing the three names out, and adding the Nobs–Wolfart reference as Ng–Wang–Wilson give it, lets a reader find the results.

## Previous findings

- C01 — repaired: "every finite family of irreducible unitary models supplied in symmetric form (s symmetric, t diagonal)"; the *Needs:* paragraph likewise says "a finite family of unitary models already in symmetric form".
- C02 — repaired: "the admissible parameters of Ng–Wang–Wilson §§4.1–4.4, construct their standard, special (p=2 only) and unary (odd p only) prime-power Weil subspace models".
- C03 — repaired: "prove that every selected span is preserved by s and t and is a unitary subrepresentation; prove the irreducibility required by the §3.2 constituent identifications for the selected models. These are owned targets". Wording notes N01, N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 symmetric-sum lemma, models now unitary | rank one; semion lift `α=0`; the non-unitary model of the previous round | 1×1 trivial; semion `ρ(s)=[[1,1],[1,−1]]/√2` symmetric unitary, itself a model; `P s Pᵀ` with `P` complex orthogonal, `P†P≠I`, is not unitary, so excluded | true as stated | none |
| 2.1 lemma against Definition 2.1 of the source | NWW2023 line 75–78 | source: symmetric means unitary matrix representation, `ρ(s)` symmetric, `ρ(t)` diagonal; README: unitary, s symmetric, t diagonal | agree | none |
| 2.1 model types by prime | `p=2`; `p=3, λ=1`; `p` odd, `λ≥2` | special: §4.3 is for `SL₂(ℤ/2^λ)` only; unary: `p` odd, `R₃(r)` of dim 3 splits 2+1, both irreducible; `λ≥2` needs the level-`p^λ` constituent | README's "p=2 only", "odd p only" correct | none |
| 2.1 locator §§4.1–4.4 | NWW2023 lines 339, 380, 491, 562 | §4.1 p. 7, §4.2 p. 7, §4.3 p. 10, §4.4 pp. 11–12; unary parameters in §4.4 | locator now covers all three types | none |
| 2.1 attribution of Nobs–Wolfart results | NWW2023 lines 475, 495, 570 | Theorem 4.7 is cited as Hauptsatz 1 (standard); "Sec. 6" for special; Satz 8 gives `R_{p^λ}(r) ≅ (R⁺)₁ ⊕ (R⁻)₁ ⊕ R_{p^{λ−2}}(r)` | as the README says | none |
| 2.1 route: Lemma 2.9(ii) with owned invariance | NWW2023 line 233–238 | 2.9(ii) assumes a subrepresentation of a symmetric representation and a `ϕ`-fixed orthonormal `t`-eigenbasis; README now owns the subrepresentation step | route closed | none |
| 2.1 ↔ 3.2 order | *Needs:* of 2.1 (1.1–1.2, supplier §3.2) and of 3.2 (1.2, 2.1, 2.2) | irreducibility is proved in 2.1 for models; 3.2 supplies tuples; 2.1 uses no completeness statement of 3.2 | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `843f697`.

- Source locators checked against the text: 8 in the changed passage (Ng–Wang–Wilson arXiv:2203.15701v1: Definition 2.1 and Remark 2.2(ii) p. 2; Lemma 2.9 p. 4; §4.1 p. 7; Theorem 4.7 p. 9; Proposition 4.9 and §4.3 p. 10; §4.4 pp. 11–12; Proposition 4.11 p. 12). Of the seeded sample only 2.1 falls in the changed passages.
- Library declarations opened at the pin: none; the diff touches no Lean statement.
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData §3.2, unchanged by the diff, at its open head).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; it is unchanged since the previous review.
- Pull request text: read against this head (README-only follow-up; unitary models; §§4.1–4.4 with the prime restrictions; owned invariance and irreducibility; one open supplier); no sentence contradicted and no change left unstated.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts, the symmetric-sum lemma, the Weil models and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 4 passages compared with 1 source (Ng–Wang–Wilson v1), none shared beyond forced phrases of at most four words; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts.

## Not verifiable

- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1, which was.
- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read; known here only through the citations of Ng–Wang–Wilson at Theorem 4.7 and §§4.3–4.5.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the earlier reviews.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest; Ng–Wang–Wilson was read from the arXiv text.

## Source issues

- none

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
- Scope: 2.1 now owns irreducibility and invariance of the selected Weil models, which the source takes from Nobs–Wolfart (Hauptsatz 1, §6, Satz 8); that text was read by neither the author nor this review.
