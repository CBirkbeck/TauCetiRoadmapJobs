# Review of ModularDataClassificationCertificates (pull request #4815 at 74d4960)

**Verdict:** accepted

**Summary.** Accepted: both remarks of the previous round are repaired. The symmetric irreducible-sum target of 2.1 is now restricted to lifts whose constituents lie in a supplied family of candidate models, the Nobs–Wolfart classification and the product-group factorisation are named as inputs of the general theorem only, and Definition 2.1 and Remark 2.2(ii) of Ng–Wang–Wilson are located on p. 2, which the text confirms. Two small corrections (an idle rank bound, and the candidate family read once as a parameter and once as a specific unlisted family); neither blocks. The scope questions of the earlier rounds remain with the human reviewers.

## C01 — The bound "rank at most 12" plays no role in the restricted symmetric-sum target of 2.1

In 2.1 (line 133) the target opens "For a FullAdmissible datum of rank at most 12 and a lift of finite level n". With the membership hypothesis in place, the conclusion uses neither the rank nor admissibility: a unitary representation of the finite group `SL₂(ℤ/n)` is an orthogonal direct sum of irreducibles; if each is equivalent to a model that is in symmetric form, the direct sum of those models has `t` diagonal and `s` symmetric (Remark 2.2(ii)), and polar decomposition makes the intertwiner unitary. The same argument runs at rank 13 or for any unitary representation of finite level. A reader would look for where rank ≤ 12 enters and find nothing. Would you either drop the bound from the statement (keeping "the lifts that occur in §3.2" as the intended use), or say in one clause that it records the intended use and is not needed by the proof?

## C02 — 2.1 treats the candidate family both as a parameter and as one specific family that is not listed

In 2.1 (lines 134–139) the family is "explicitly supplied" and membership is "an additional hypothesis", which reads as a statement quantified over an arbitrary finite family of models. The next sentences ("Define the candidate-family data and construct its symmetric bases here", line 138; "construct the needed prime-power Weil subspace bases", line 146) read as one definite family, the irreducibles occurring in the lists of §3.2, which the README does not enumerate (by level, dimension or Nobs–Wolfart type). Both readings give true statements, but they ask an implementer for different work: under the first the models arrive already symmetric and nothing from Ng–Wang–Wilson §§3–4 is built; under the second the construction is the content and its extent is unknown. Would you say which is meant: either "for every finite family of irreducible models given in symmetric form", with the construction of the particular models a separate target, or a description of the specific family (for instance the prime-power levels and the standard, special and unary types that the rank ≤ 12 lists use)?

## Previous findings

- C01 — repaired: "restrict the symmetric irreducible-sum target to lifts whose irreducible constituents belong to an explicitly supplied finite family of candidate models … family membership is an additional hypothesis here"; Nobs–Wolfart named as outside the target.
- N01 — repaired: "Ng–Wang–Wilson, arXiv 2203.15701v1, Definition 2.1 and Remark 2.2(ii) (p. 2), Theorem 2.10 and Proposition 2.11 (p. 5)".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 restricted symmetric-sum target | rank one; semion lift; general argument | rank one: 1×1, trivially symmetric; semion `α=0`: `ρ(s)=S/√2` symmetric, `ρ(t)=diag(e(−1/24), e(5/24))`, itself a model; general: Maschke + Remark 2.2(ii) + polar part | true | none |
| 2.1 same, hypotheses | drop rank ≤ 12; drop FullAdmissible | argument above uses only unitarity, finite level and membership; holds for any rank | true; bound idle | C01 |
| 2.1 candidate family, two readings | arbitrary family of symmetric models; the specific §3.2 family | both true; first needs no Weil-basis construction, second needs it for an unlisted set | readings agree in truth, differ in work | C02 |
| 2.1 symmetric bases under ⊗ and ⊕ with `s_NWW = s⁻¹` | `A`, `B` unitary symmetric | `(A⊗B)ᵀ = Aᵀ⊗Bᵀ = A⊗B`; `(A⊗B)⁻¹ = A⁻¹⊗B⁻¹ = conj(A)⊗conj(B)`, symmetric; block sums likewise; `t` stays diagonal | true | none |
| 2.1 "Theorem 2.10 uses Nobs–Wolfart Hauptsatz 2 and product-group factorisation" | source proof of 2.10 (p. 5) and §4.5 (p. 12) | 2.10 reduces by CRT and a cited tensor-factorisation theorem to 2.11; §4.5 opens with Hauptsatz 2 | as the README says | none |
| 2.1 → 3.2 order | *Needs:* lines of 2.1 and 3.2 | 2.1 needs 1.1–1.2 and the supplier only; 3.2 needs 2.1; no completeness statement of 3.2 is used in 2.1 | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `af499b7`.

- Source locators checked against the text: 5 in the changed passage (Ng–Wang–Wilson arXiv:2203.15701v1: Definition 2.1 and Remark 2.2(ii) on p. 2, NWW2023 lines 75–87; Theorem 2.10 and Proposition 2.11 on p. 5, lines 255–263; §4.5 and Hauptsatz 2 on p. 12, line 609); Lemma 2.9 (p. 4), Proposition 3.2 (p. 6), Propositions 4.9–4.11 (pp. 10–12) re-located.
- Library declarations opened at the pin: none; the diff touches no Lean statement.
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData §3.2 "Projective modular action", present at its open head).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` is byte-identical to `c093044` and elaborates with five `sorry` warnings only.
- Pull request text: read against this head (README-only revision, restricted target, candidate-family hypothesis, p. 2 locators, one open supplier); no sentence contradicted.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts, the restricted symmetric-sum target and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 5 passages compared with 1 source (Ng–Wang–Wilson v1), none shared beyond forced phrases of at most five words; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts.

## Not verifiable

- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1, which was.
- Nobs–Wolfart, Hauptsatz 2, and the tensor-factorisation theorem cited in the proof of Theorem 2.10: not read; the README names them as outside its target.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the earlier reviews.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest; Ng–Wang–Wilson was read from the arXiv PDF.

## Source issues

- none

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
