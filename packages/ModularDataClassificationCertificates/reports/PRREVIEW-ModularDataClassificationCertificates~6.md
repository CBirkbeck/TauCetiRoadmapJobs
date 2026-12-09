# Review of ModularDataClassificationCertificates (pull request #4815 at af499b7)

**Verdict:** accepted

**Summary.** Accepted: the small correction of the previous round is repaired (2.1 now asks for unitarity and `N | ord(ρ_α(t))` only for `T` of finite order `N = ord(T) > 0`), and the question about the symmetric basis is answered with Ng–Wang–Wilson, whose seven locators agree with arXiv v1. One small correction (the decomposition is stated for every FullAdmissible datum, while its route covers only the irreducibles of the rank ≤ 12 lists and does not name the classification the general case needs) and one format note; neither blocks. The scope questions of the earlier rounds remain with the human reviewers.

## C01 — The decomposition of 2.1 is stated for every FullAdmissible datum, but its route only reaches the irreducibles of the rank ≤ 12 lists

In 2.1 (lines 131–149) the target is, for a FullAdmissible datum of any rank and each lift of finite level `n`, a unitary equivalence with a direct sum of irreducibles in symmetric form. The route added at this head constructs "the needed prime-power Weil subspace bases" and verifies "the identifications of the particular irreducibles used in the rank≤12 lists". For a datum outside those lists that is not enough: the cited Proposition 2.11 covers every irreducible of `SL₂(ℤ/p^λ)` only because its proof (§4.5, p. 12) takes from Nobs–Wolfart, Hauptsatz 2, that each one is standard, special, unary or a tensor product of two of these, and the reduction of Theorem 2.10 to prime powers also uses the tensor factorisation of irreducibles of a product group. Neither input is named in the route or in the *Needs:* line, so an implementer of the statement as written meets a classification nobody owns.

Would you either restrict the decomposition target to the lifts whose irreducible constituents are the ones identified in 3.2 (which is what the route proves), or keep the general statement and name the Nobs–Wolfart classification of the irreducibles of `SL₂(ℤ/p^λ)` as an input of the route?

## N01 — The page for Definition 2.1 of Ng–Wang–Wilson

In the source line of 2.1 (lines 160–162), "Definition 2.1, Theorem 2.10 and Proposition 2.11 (p. 5)" reads as if all three were on page 5; Definition 2.1 is on p. 2 of arXiv v1 (the other two are on p. 5).

## Previous findings

- C01 — repaired: "For T of finite order `N=ord(T)>0`, prove unitarity, symmetry and `N|ord(ρ_α(t))` … CoreConditions alone allows an arbitrary twist exponent and does not give this divisibility."
- Question (symmetric basis) — answered: 2.1 cites Ng–Wang–Wilson Theorem 2.10 with Lemma 2.9, Proposition 3.2 and Propositions 4.9–4.11, states the generator adapter `s_NWW = s⁻¹`, and keeps the identifications as owned targets; see C01 for the generality.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `N \| ord(ρ_α(t))` for `N = ord(T) > 0` | rank one; semion; ℤ/3; general argument | `N=1`, order 1; `N=4`, `c=1`, entries `e(−1/24)`, `e(5/24)`, order 24; `N=3`, `c=2`, entries `ζ₁₂⁻¹`, `ζ₁₂³`, order 12; (0,0) entry forces scalar^m = 1, then `T^m = 1` | true | none |
| 2.1 unitarity under the new hypothesis | CoreConditions clauses | `SS† = D²I` and `D > 0` give `S/D` unitary; finite order gives `|θᵢ| = 1`; scalar factors have modulus 1 since `c ∈ ℚ` | true | none |
| 2.1 adapter `s_NWW = s⁻¹` | `s = [0 −1; 1 0]`, `t = [1 1; 0 1]`; source `s = [0 1; −1 0]` | `(st)³ = −I = s²`; `s_NWW·t = [0 1; −1 −1]`, trace −1, cube `I ≠ s_NWW²`; so README `s` is the inverse; unitary symmetric `u` has `u⁻¹ = conj(u)`, symmetric | true | none |
| 2.1 unitary intertwiner by polar decomposition | `Aρ = ρ′A`, both unitary | `A*A` commutes with `ρ`, so `U = A(A*A)^(−1/2)` is unitary and intertwines | true | none |
| 2.1 decomposition, generality | source proof of Proposition 2.11 (§4.5) and of Theorem 2.10 | proof rests on Nobs–Wolfart Hauptsatz 2 and the tensor factorisation over prime powers; README route names bases for the listed irreducibles only | statement true (published); route narrower | C01 |

The rows for the untouched statements stand as in the previous review, of `c093044`.

- Source locators checked against the text: 8 (Ng–Wang–Wilson arXiv:2203.15701v1: Definition 2.1 p. 2, Lemma 2.9 p. 4, Theorem 2.10 and Proposition 2.11 p. 5, Proposition 3.2 p. 6, Propositions 4.9 and 4.10 p. 10, Proposition 4.11 p. 12; printed page = PDF page). The Crossref record of DOI 10.1090/proc/16205 has the title, the three authors, the journal and the year as the README gives them.
- Library declarations opened at the pin: none new; `CoreConditions` read in `Suggested.lean` (the clause `θᵢ^N = 1` only, as the new sentence says).
- Cross-roadmap citations resolved: unchanged by the diff (BraidedFusionAndModularData §3.2 on the *Needs:* line of 2.1).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` is unchanged since `c093044` and elaborates with five `sorry` warnings only.
- Pull request text: read against this head (README-only revision, `Suggested.lean` and metadata unchanged, the finite-order hypothesis, the new source and its v1 locators, one open supplier); no sentence contradicted.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts, the symmetric-basis decomposition and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 5 passages compared with 1 source (Ng–Wang–Wilson v1), none shared beyond the nine forced words of Theorem 2.10; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 now uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts.

## Not verifiable

- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1, which was.
- Nobs–Wolfart, Hauptsatz 2 (cited inside the proof of Proposition 2.11): not read.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the previous review.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest; both were read from the arXiv PDFs.

## Source issues

- none

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
