# Review of PadicHodgeTheory (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3102341`. The folder's only change extends the citation that closes §3.8's descent clause ("for `E = ℚ̄_ℓ` the conditions are read on a descent to a finite coefficient field") from ArithmeticGaloisRepresentations §§1.5 and 2.10 to §§1.5, 2.10 and 5.13a. §5.13a proves that the geometric predicate is invariant under coefficient extension `E ⊆ E'`, which is the geometric case of the clause and which §2.10 (semistable and potentially semistable only) does not give, so the citation is correct. Checked: the changed sentence, the five supplier citations of §3.8 on `main` and at this head, the Milne locator on the same line, the record against the merge base, the overlaps, the dependency check and the elaboration. The previous review, of this same head, had no findings to repair. Accepted: no findings, no small corrections, no format notes, and nothing left for a human to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.8 descent clause, geometric case (now cited to ArithmeticGaloisRepresentations §5.13a) | `F = ℚ`, `ρ = ℚ̄_ℓ(1)`, descent `ℚ_ℓ(1)` | descent: Ram `= {ℓ}` finite, `dim D_dR = 1 = dim V`, geometric; over `ℚ̄_ℓ`: geometric by §5.13a's invariance under `E ⊆ E'` | agree | none |
| same, negative control | odd `ℓ`, `s ∈ ℤ_ℓ ∖ ℤ`, `⟨χ_ℓ⟩^s` over `ℚ_ℓ` and tensored to `ℚ̄_ℓ` | descent: Ram `⊆ {ℓ}`, Sen weight `s ∉ ℤ` so `dim D_dR = 0 ≠ 1`, not geometric; `ℚ̄_ℓ`: not geometric | agree | none |
| §3.8 descent clause, semistable case (ArithmeticGaloisRepresentations §2.10) | odd `ℓ`, quadratic character `η` of `ℚ(i)/ℚ` | `η(I_2) = {±1}`, `(−1) − 1 = −2 ≠ 0`: not unipotent, not semistable over `ℚ_ℓ` or `ℚ̄_ℓ`; trivial on `G_{ℚ(i)}`: potentially semistable over both | agree | none |
| same sentence: an `E`-linear tensor product is a quotient of the `ℚ_ℓ`-linear one | `E = ℚ_ℓ(√ℓ)`, `V = W = E` | `dim_{ℚ_ℓ} V ⊗_{ℚ_ℓ} W = 4`, `dim_{ℚ_ℓ} V ⊗_E W = 2`; `a ⊗ b ↦ ab` is onto and equivariant, kernel of dimension 2 | true | none |
| same sentence: the `E`-linear dual is the `ℚ_ℓ`-linear one through the trace | `E = ℚ_ℓ(√ℓ)`, basis `(1, √ℓ)`, including `ℓ = 2` | `Tr(1) = 2`, `Tr(√ℓ) = 0`, `Tr(ℓ) = 2ℓ`; Gram determinant `4ℓ ≠ 0` (8 at `ℓ = 2`); both duals of `ℚ_ℓ`-dimension 2 | true | none |
| descent of finitely many `ℚ̄_ℓ`-objects to one `E` (ArithmeticGaloisRepresentations §1.5) | `ℓ = 7`, characters valued in `ℚ_7(ζ_3)` and `ℚ_7(ζ_5)` | both and their tensor product descend to `ℚ_7(ζ_15)`; 7 has order 4 mod 15 (7, 4, 13, 1), degree 4 | true | none |
| §3.8: one faithful `r` suffices; faithfulness is needed | odd `ℓ`, `ρ = ⟨χ_ℓ⟩^s ⊕ ⟨χ_ℓ⟩^{−s}` into `GL₂`, `r = det` (not faithful) | `det ∘ ρ = 1`, geometric; `ρ` has `dim D_dR = 0 ≠ 2`, not geometric | consistent | none |
| Milne locator on the changed line | Corollary 4.13, Theorem 4.14, printed p. 88 on (milne lines 3936–3998) | Cor. 4.13: a finite-dimensional comodule sits in `O(G)^n`, `n = dim V` (line 3961, page headed 88); Thm 4.14: a faithful `V` yields every `W` by tensor products, sums, duals, subquotients (line 3966), proof running onto p. 89 | matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 | ArithmeticGaloisRepresentations §1.5 | yes, on `main` and at this head | yes: every finite-dimensional `ℚ̄_ℓ`-representation is `V_E ⊗_E ℚ̄_ℓ`; finitely many objects and maps descend to one `E` | — |
| §3.8 | ArithmeticGaloisRepresentations §2.2 | yes | yes: `I_L = I_K` for unramified `L/K`; `Ram(ρ ⊗ ρ') ⊆ Ram ρ ∪ Ram ρ'`, `Ram(ρ^∨) ⊆ Ram ρ` | clause unchanged |
| §3.8 | ArithmeticGaloisRepresentations §2.10 | yes | yes: the semistable predicates agree with those of any descent to a finite coefficient field; restriction to `G_{F'}` preserves semistability | — |
| §3.8 | ArithmeticGaloisRepresentations §5.13a | yes | yes: *GaloisRep.IsGeometric*, invariant under isomorphism and under coefficient extension `E ⊆ E'` | the added citation; this pull request changes only the *Needs* line of §5.13a's function-field target |
| §3.8 | ReductiveGroups Layer 1 | yes | yes: the embedding theorem, faithful as closed immersion | the embedding into `O(G)^{dim W}` is carried by the Milne locator |

- Record against the merge base: 10 layers at `3102341` and at this head; no layer, heading, item or Lean declaration removed, retitled or added. The word-level change is `§§1.5 and 2.10` → `§§1.5, 2.10 and 5.13a`, and §3.8's *Needs* line already listed §5.13a.
- Source locators checked against the text: 1 (Milne, *Algebraic Groups* (2017), Cor. 4.13 and Thm 4.14). The seeded sample lies outside the changed and affected text and was not re-verified.
- Cross-roadmap citations resolved: 5 (table above), each on `main` and at this head.
- Library declarations opened: none; the change touches no Lean. `Suggested.lean` (unchanged, 3 declarations) elaborates with exit 0 and one warning, `declaration uses sorry` at line 70.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only.
- Dependency check: `depcheck: 42 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: `main` has changed eight other passages of this README since the merge base, none in §3.8; a trial merge of this head with `main` is clean. No id this README cites is dropped by an open pull request, and this pull request drops none. #4629 changes this README too, with no fixed order; the description's shared-folders paragraph says so. The description's row for this folder ("§3.8 descent clause cites ArithmeticGaloisRepresentations §5.13a") matches the head.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared with the changed text. The predicates of §3.8 are owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a and cited here; their stability under tensor operations is §3.8's.

Source independence: changed passages only; 1 passage (the changed sentence of §3.8) compared with 1 source (Milne, *Algebraic Groups*, pp. 88–89), nothing shared beyond formula fragments; largest share Brinon–Conrad, as in the previous review (about 32 of 131 locators); contents not compared (no layer added, removed or reordered).

Research link: §3.8 gives the stability properties of Fontaine–Mazur geometric representations, the notion Khare–Wintenberger (2009, §5.1) use and ArithmeticGaloisRepresentations §5.13a defines; the comparison headlines are those of Scholze 2013 and Bhatt–Morrow–Scholze 2018. Rests on the README's overview and references.

Scope: mainstream mathematics — the change is a citation correction and adds no target. Headline sources: Scholze, Forum Math. Pi 1 (2013) e1; Colmez–Fontaine, Invent. Math. 140 (2000); Berger, Invent. Math. 148 (2002); Fontaine, Astérisque 295 (2004). Venues read from the Numdam header and from bibliographies in cached arXiv texts.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
