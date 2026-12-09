# Review of ModularDataClassificationCertificates (pull request #4815 at 843f697)

**Verdict:** accepted

**Summary.** Accepted: both small corrections of the previous round are repaired. In 2.1 the symmetric-sum lemma is now stated for any finite level, any finite-dimensional unitary representation and any finite family of models already in symmetric form, with the rank bound named as intended use only, and the construction of the standard, special and unary Weil models is a separate target with the §3.2 tuples as explicit obligations. Three small corrections on the new wording (unitarity of the supplied models is left implicit; the unary models are in §4.4 of the source, not §§4.1–4.3; the Nobs–Wolfart facts behind the model subspaces are unnamed); none blocks. The scope questions of the earlier rounds remain with the human reviewers.

## C01 — The symmetric-sum lemma of 2.1 needs the supplied models to be unitary, and the gloss "(s symmetric, t diagonal)" leaves that out

In 2.1 (lines 133–138) the family is "supplied in symmetric form (s symmetric, t diagonal)" and the conclusion is `ρ = U ρ_isum U†` with `U` unitary. With the cited Definition 2.1 of Ng–Wang–Wilson, where a symmetric representation is by definition a unitary matrix representation, this is true. Read with the parenthesis alone it is not: take a unitary symmetric irreducible model `(s, t)` in which `t` has a repeated eigenvalue (the 6-dimensional principal series of `SL₂(𝔽₅)` for a character of order 4 has `t`-eigenvalue 1 twice, since its restriction to the unipotent subgroup is trivial ⊕ regular), and conjugate by the complex orthogonal, non-unitary `P = [[cosh a, i sinh a], [−i sinh a, cosh a]] ⊕ I` on that eigenspace. Then `s' = P s Pᵀ` is symmetric and `t' = t` is diagonal, the model is equivalent to the original, but `s'` is not unitary: unitarity would force `P†P` to commute with `s` and `t`, hence to be scalar, hence `I`. So no unitary `U` conjugates `ρ` to a sum of such models. Would you write "unitary models in symmetric form (s symmetric, t diagonal)", or "symmetric in the sense of Definition 2.1"? The models built in the next paragraph have orthonormal bases, so nothing else changes.

## C02 — The unary models are in §4.4 of Ng–Wang–Wilson, and the three types do not exist for every prime

In 2.1 (lines 146–148) the parameters are those "of Ng–Wang–Wilson §§4.1–4.3" for "a prime p, λ>0", and the models are "standard, special and unary". In arXiv v1, §4.1 (p. 7) sets up the prime-power Weil representations, §4.2 the standard ones (Definition 4.8, p. 10), §4.3 the special ones, which exist only for `p = 2` (Table 3, p. 10), and the unary ones are in §4.4 (pp. 11–12), for odd `p` only. A reader who follows the locator finds no unary parameters. The locator would be right as "§§4.1–4.4", with a clause such as "special for p = 2, unary for odd p".

## C03 — The route to the model bases rests on Nobs–Wolfart facts that 2.1 does not name

In 2.1 (lines 148–149) the inputs listed for the models and their bases are Lemma 2.9, Proposition 3.2 and Propositions 4.9–4.11. Lemma 2.9(ii) (p. 4) applies to a subrepresentation with a given eigenbasis, and the source takes from Nobs–Wolfart that the relevant subspaces are subrepresentations and irreducible: Hauptsatz 1 for the standard models (quoted as Theorem 4.7, p. 9), their §6 for the special ones (§4.3, p. 10) and Satz 8 for the unary ones with `λ ≥ 2` (§4.4, pp. 11–12). The sentence "no classification of all irreducibles is used" is correct (Hauptsatz 2 is not needed), but an implementer cannot tell whether invariance of the spans of the Table 3 and §4.4 bases under `s` is to be proved here or taken from that source. One clause would settle it: either "prove that each listed span is a subrepresentation" as part of the construction target (irreducibility then comes with the §3.2 identifications), or name those three Nobs–Wolfart results as inputs.

## Previous findings

- C01 — repaired: "For any finite level n>0, any finite-dimensional unitary representation ρ of SL₂(ℤ/n) … Neither rank≤12 nor FullAdmissible is needed for this lemma; its intended use is the lifts in §3.2."
- C02 — repaired: "Keep the construction of particular models as a separate target … The table-to-tuple translation and these application-specific identifications remain targets; no already enumerated family is claimed." New slips in the rewritten passage are C01–C03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 parameterized symmetric-sum lemma, models unitary | rank one; semion lift `α=0`; general | 1×1 trivially; semion: `ρ(s)=S/√2` symmetric, `ρ(t)` diagonal, itself a model; general: Maschke, block sum keeps `s` symmetric and `t` diagonal, polar part of intertwiner unitary | true | none |
| 2.1 same lemma, models only "s symmetric, t diagonal" | model `P s Pᵀ`, `P` complex orthogonal on a 2-dim `t`-eigenspace, `a ≠ 0` | `s'` symmetric, `t'=t`; `s'` unitary iff `P†P` commutes with `s`,`t` iff `P†P = I`; fails | false without unitarity | C01 |
| 2.1 lemma, hypotheses dropped | rank ≤ 12, FullAdmissible | argument uses unitarity, finite group, membership only | as the README now says | none |
| 2.1 model-construction target, locators | NWW v1 §§4.1–4.4, Table 3, Props 4.9–4.11 | standard: any `p` (§4.2); special: `p=2` only (§4.3); unary: odd `p`, §4.4, not in §§4.1–4.3 | locator one section short | C02 |
| 2.1 model-construction route inputs | Lemma 2.9(ii), Prop 3.2, Thm 4.7, §4.3, §4.4 | 2.9(ii) assumes a subrepresentation; source cites Nobs–Wolfart Hauptsatz 1, §6, Satz 8 for it | inputs unnamed | C03 |
| 2.1 → 3.2 order | *Needs:* of 2.1 and 3.2 | 2.1 needs 1.1–1.2 and the supplier; 3.2 needs 2.1 and supplies tuples; no completeness statement of 3.2 used in 2.1 | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `74d4960`.

- Source locators checked against the text: 9 in the changed passage (Ng–Wang–Wilson arXiv:2203.15701v1: Definition 2.1 and Remark 2.2(ii) p. 2, NWW line 75–87; Lemma 2.9 p. 4, line 233; Theorem 2.10 and Proposition 2.11 p. 5, lines 255–262; Proposition 3.2 p. 6, line 315; §§4.1–4.3 pp. 7–10, lines 339–519; Propositions 4.9–4.11 pp. 10–12, lines 489, 519, 607; §4.5 line 608).
- Library declarations opened at the pin: none; the diff touches no Lean statement.
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData §3.2 "Projective modular action", present at its open head).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` is unchanged since `c093044` and elaborates with five `sorry` warnings only.
- Pull request text: read against this head (README-only revision, parameterized lemma, separate model construction, rank bound as intended use, one open supplier); no sentence contradicted.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts, the symmetric-sum lemma, the Weil models and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 6 passages compared with 1 source (Ng–Wang–Wilson v1), none shared beyond forced phrases of at most five words; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts.

## Not verifiable

- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1, which was.
- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read; known here only through the citations of Ng–Wang–Wilson at Theorem 4.7, §§4.3–4.5.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the earlier reviews.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest; Ng–Wang–Wilson was read from the arXiv text.

## Source issues

- none

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
