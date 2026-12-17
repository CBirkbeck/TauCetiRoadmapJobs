# Review of PadicHodgeTheory (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3102341`. The only change in the folder adds ArithmeticGaloisRepresentations §5.13a to the citation of the descent clause in §3.8. That clause says that for `E = ℚ̄_ℓ` the conditions are read on a descent to a finite coefficient field. §5.13a's invariance of the geometric predicate under coefficient extension `E ⊆ E'` supplies exactly the geometric case, which §2.10, already cited, does not cover. The citation is correct and the clause now cites a source for each of the three predicates. Checked: the changed sentence, the five supplier citations of §3.8 on `main` and at this head, the Milne locator on the same line, the record against the merge base, the overlaps, the dependency check and the elaboration. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.8 descent clause, geometric case (now cited to ArithmeticGaloisRepresentations §5.13a) | `G_ℚ`, `ρ = ℚ̄_ℓ(1)`, descent `ℚ_ℓ(1)` | descent: Ram `= {ℓ}`, `dim D_cris = 1 = dim V`, geometric; over `ℚ̄_ℓ`: geometric by §5.13a's coefficient invariance | agree | none |
| same, negative control | odd `ℓ`, `s ∈ ℤ_ℓ ∖ ℤ`, `⟨χ_ℓ⟩^s ⊗ ℚ̄_ℓ`, descent over `ℚ_ℓ` | descent: unramified outside `ℓ`, `dim D_dR = 0 ≠ 1`, not geometric; over `ℚ̄_ℓ`: not geometric | agree | none |
| §3.8 descent clause, semistable case (ArithmeticGaloisRepresentations §2.10) | odd `ℓ`, `η` of `ℚ(i)/ℚ` tensored with `ℚ̄_ℓ` | `η(I_2) = {±1}`, `(−1) − 1 = −2 ≠ 0`, so not unipotent: not semistable over `ℚ_ℓ` or `ℚ̄_ℓ`; trivial on `G_{ℚ(i)}`: potentially semistable on both | agree | none |
| same sentence: an `E`-linear tensor product is a quotient of the `ℚ_ℓ`-linear one | `E = ℚ_ℓ(√ℓ)`, `V = W = E` | `dim_{ℚ_ℓ}(V ⊗_{ℚ_ℓ} W) = 4`, `dim_{ℚ_ℓ}(V ⊗_E W) = 2`; `a ⊗ b ↦ ab` onto, kernel of dimension 2, equivariant because the action is `E`-linear | true | none |
| same sentence: the `E`-linear dual is isomorphic to the `ℚ_ℓ`-linear one through the trace | `E = ℚ_ℓ(√ℓ)`, `V = E`; `ℓ = 2` too | trace Gram matrix on `(1, √ℓ)` is `diag(2, 2ℓ)`, `det = 4ℓ ≠ 0` (8 at `ℓ = 2`); both duals have dimension 2 over `ℚ_ℓ`; `ℚ̄_ℓ/ℚ_ℓ` has no trace, which the descent clause covers | true | none |
| descent of several `ℚ̄_ℓ`-objects to one `E` (ArithmeticGaloisRepresentations §1.5) | `ℓ = 7`, characters with values in `ℚ_7(ζ_3)` and `ℚ_7(ζ_5)` | both descend to `E = ℚ_7(ζ_15)`; 7 has order 4 mod 15 (7, 4, 13, 1), so `[E : ℚ_7] = 4`; their tensor product descends to `E` | true | none |
| §3.8 Check: one test representation must be faithful | odd `ℓ`, `ρ = ⟨χ_ℓ⟩^s ⊕ ⟨χ_ℓ⟩^{−s}` into `GL₂`, `r = det` | `det ∘ ρ = ⟨χ_ℓ⟩^{s−s} = 1`, geometric; `ρ` has `dim D_dR = 0 ≠ 2`, not geometric; consistent with the clause and §5.13a's Checks | true | none |
| Milne locator on the changed line | Corollary 4.13 and Theorem 4.14, printed pp. 88–89 (milne lines 3961–3997) | Cor. 4.13: comodule inside `O(G)^n`, `n = dim V`, on p. 88; Thm. 4.14: a faithful `V` builds every `W` by tensor products, direct sums, duals and subquotients, proof ending on p. 89 | matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 | ArithmeticGaloisRepresentations §1.5 | yes, on `main` and at this head | yes: every finite-dimensional `ℚ̄_ℓ`-representation is `V_E ⊗_E ℚ̄_ℓ`, and finitely many objects and maps descend to one `E` | — |
| §3.8 | ArithmeticGaloisRepresentations §2.2 | yes | yes: `I_L = I_K` for unramified `L/K`; `Ram(ρ ⊗ ρ') ⊆ Ram ρ ∪ Ram ρ'`, `Ram(ρ^∨) ⊆ Ram ρ`, quotients | unchanged clause |
| §3.8 | ArithmeticGaloisRepresentations §2.10 | yes | yes: the semistable and potentially semistable predicates agree with those of any descent; restriction preserves semistability | — |
| §3.8 | ArithmeticGaloisRepresentations §5.13a | yes; the number-field target is unchanged by this pull request | yes: invariance under isomorphism and under coefficient extension `E ⊆ E'` (with `E'` allowed to be `ℚ̄_ℓ`) gives the reading on a descent | the added citation |
| §3.8 | ReductiveGroups Layer 1 | yes | yes: the regular representation as the comultiplication coaction; faithful means closed immersion; generation by a faithful representation | the embedding into `O(G)^{dim W}` is carried by the Milne locator |

- The record against the merge base: 10 layers at `3102341` and at this head, none removed or retitled; no heading or Lean declaration removed or added. The only change at word level is `§§1.5 and 2.10` → `§§1.5, 2.10 and 5.13a`. `main` has not changed this folder or ArithmeticGaloisRepresentations since the merge base.
- Source locators checked against the text: 1 (Milne, *Algebraic Groups*, Cor. 4.13 and Thm. 4.14, pp. 88–89). The seeded sample (§§0.2–9.2) lies outside the changed and affected text and was not re-verified.
- Cross-roadmap citations resolved: 5 (above), on `main` and at this head. The supplier contracts of this README (the paragraph on ArithmeticGaloisRepresentations and the Ordering paragraph of Layer 3) agree with the new citation.
- Library declarations opened: none needed, since the change touches no Lean. Elaboration of `Suggested.lean` (unchanged): exit 0, with one warning, `declaration uses sorry` at line 70.
- Automatic checks: all passed. The note about a bare `import Mathlib` concerns form only.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: #6712's README of this roadmap is identical to this head. #4629 conflicts with this head in this README, but `git merge-tree` gives the same single conflict block against `main`: the block is at §3.8, which #4629's older head lacks. So this change adds no conflict. No id this README cites is dropped, and this pull request drops none. Ownership: `GaloisRep.IsGeometric` and tensor stability appear only in ArithmeticGaloisRepresentations §5.13a and this §3.8, searched on `main` and in the open pull requests.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology and CohomologyComparisons. None of them shares an object with the changed text. Stability of semistable and geometric representations under tensor operations is owned by this roadmap's §3.8, to which ArithmeticGaloisRepresentations §§2.10 and 5.13a hand it.

Source independence: changed passages only; 1 passage (the changed sentence of §3.8, with its line) compared with 1 source (Milne iAG2017 pp. 88–89); nothing shared beyond formula fragments; largest share BC (Brinon–Conrad), about 32 of 131 parenthetical locators; contents not compared (no layer added, removed or reordered).

Research link: §3.8 proves the stability of the Fontaine–Mazur notion of geometric representations, the definition Khare–Wintenberger (Serre's modularity conjecture, 2009, §5.1) use and ArithmeticGaloisRepresentations §5.13a cites. The comparison headlines are those of Scholze 2013 and Bhatt–Morrow–Scholze 2018. The line rests on the README's overview and references.

Scope: mainstream mathematics — the change is a citation correction and adds no target. Headline sources: Scholze, Forum Math. Pi 1 (2013) e1; Colmez–Fontaine, Invent. Math. 140 (2000); Berger, Invent. Math. 148 (2002); Fontaine, Astérisque 295 (2004). Venues read from the Numdam header and from bibliographies in cached arXiv texts.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
