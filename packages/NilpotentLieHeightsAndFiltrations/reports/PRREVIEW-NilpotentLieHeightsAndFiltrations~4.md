# Review of NilpotentLieHeightsAndFiltrations (pull request #3269 at e9e4fe2)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and its one small correction and two format notes are all repaired by the twelve changed lines, which introduce no new problem. The reduction of the Lyndon basis theorem from a finite to an arbitrary alphabet (5.1) and the statement that the two bounds of 7.1 are computed in the roadmap were both recomputed and hold. There are no small corrections and no format notes; the questions left for a human are the licence and status points below.

## Previous findings

- C01 — repaired: 5.1, line 635, "The notes take a finite alphabet; the passage to an arbitrary `X` is made here: an element of `FreeLieAlgebra R X` involves finitely many letters, and for `X' ⊆ X` the map … is split injective."
- N01 — repaired: the module docstring of `Suggested.lean` breaks after "are not restated." (lines 37–39); no line of the file exceeds 100 characters.
- N02 — repaired: 7.1, line 764, "Both bounds are computed here; no source states them in this form."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 passage from finite to arbitrary `X` | `X' ⊆ X` finite; `X' = ∅`; a relation among finitely many Lyndon brackets | retraction: letters outside `X'` ↦ 0, a Lie map with `r ∘ i = id`; `FreeLieAlgebra R ∅ = 0`; Lyndon words and bracketings over `X'` are those over `X` | independence and spanning both reduce to finite `X'` | none |
| 7.1 denominators (`bchWordCoeff_den`) | `XY`, `XXY`, degree 4; `j ≤ n` | `2!·2·(1/2) = 2`; `3!·6·(1/12) = 3`; `4!·12·(1/24) = 12`; block factorials divide `n!`, `j` divides `L_n` | true | none |
| 7.1 size (`sum_abs_bchWordCoeff_le`) | `k = 1`; `k = 2, n = 2`; `k = 0`; `n = 0`; `g(ρ)` | sum `1 ≤ 30`; `1/2 + 1/2 = 1 ≤ 180`; empty sum `0 ≤ 0`; `β(∅) = 0 ≤ 20`; `e^{2/3} ≈ 1.9477`, `g(ρ) ≈ 0.9477/0.0523 ≈ 18.1 < 19` | true; `e^{2/3} − 1 < 1`, so the series converges at `ρ` | none |

The rows for the untouched statements stand as in the previous review, of `77a2b20`.

- Changed passages: 3 (two sentences of the README, one re-wrapped docstring paragraph); no statement, layer, supplier or Lean declaration changed.
- Source locators checked against the text: 0 this round (see Not verifiable); the diff adds none.
- Cross-roadmap citations resolved near the changed text: CombinatoricsOfWords 2.1, 2.3, 4.1 with `IsLyndon`, `IsLyndon.standard_factorization`, `sum_divisors_mul_card_lyndon`, all at the head of its open pull request (its `Suggested.lean`, lines 46, 70, 96).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NilpotentLieHeightsAndFiltrations/Suggested.lean`: succeeds, `sorry` the only warning (21 sorried theorems). Only a docstring changed, so the binder comparison and the one-tactic probes of the earlier reviews stand.
- Automatic checks: all pass except the one set aside below. No change outside the roadmap folder; no `set_option`; imports are `Mathlib` and three `TauCeti.*` modules.
- Title and description read against this head: the layer list, the six boundaries, "Depends on #2949" and the consumers agree with the README; nothing contradicted, and the change needs no new sentence there.

Overlap check: read CombinatoricsOfWords (open), ScatteringDiagrams §0.4 and AnabelianGeometryAndNonabelianChabauty §7.3 (main) as in the previous review; the change touches no shared object. Shared: Lyndon words, standard factorisation and their count, owner CombinatoricsOfWords, cited here; Witt's formula per degree in characteristic zero, owner AnabelianGeometryAndNonabelianChabauty §7.3, named here; standard bracketing and the Lyndon basis, owner this roadmap.

Source independence: changed passages only; 2 passages (the new sentences of 5.1 and 7.1) are the roadmap's own arguments and cite no source text; [Casselman] could not be read again this round, so they were compared with 0 sources; largest share GTZ, 9 of 20 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the filtrations, nesting bases and coordinates of the second kind are those of Green–Tao 2012 (Appendix A) and Green–Tao–Ziegler 2012 (§6), both read; the README names Leng–Sah–Sawhney (arXiv:2402.17994) as the consumer of Layers 1, 5 and 6. Rests on GT and GTZ as read, and on the README for the last.

## Not verifiable

- "The notes take a finite alphabet" (5.1): the sources service did not return [Casselman] this round (it did not accept the notes' address as an author's page); the sentence agrees with what the previous review read there (finite `X` fixed on p. 1).
- "no source states them in this form" (7.1): a statement about the literature as a whole; the bounds themselves were recomputed above.
- Corwin and Greenleaf, Chapter 1; Reutenauer, *Free Lie Algebras*; Serre, *Lie Algebras and Lie Groups*: no legal open copy; not read (as in the previous reviews).
- openai/math at `adc7f124` (Provenance): not opened.

Automatic checks set aside as false positives: the Lyndon word `xxx'` in the Check of 5.4 was read as a placeholder marker.

## Source issues

- **Misprint** in [Casselman] at Theorem 9.2, p. 18: the source says a Hall set is a basis of the enveloping algebra of the free Lie algebra; it should be a basis of the free Lie algebra itself, as its proof concludes; affects nothing.
- **Error** in [Casselman] at Theorem 10.6, p. 20: the source says, over any commutative ring, that a degree-`n` tensor `p` is a Lie polynomial if and only if `Ω(p) = n p`; it should assume `n` is a non-zero-divisor for the converse (`R = 𝔽₂`, `p = x ⊗ x`); affects nothing.

(Both carried from the previous review, which read the text; not reread this round.)

## For the human reviewers

- **Licence.** The README's Provenance section says a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0) contains weaker forms of Layers 1–7. That repository was not opened, so `Suggested.lean` was not compared with it.
- **Licence.** The locators of Layer 5 point into unpublished notes (Casselman, *Free Lie algebras*, revised 2020) on the author's university page; Reutenauer and Serre remain cited as books without theorem numbers.
- **Not tested.** Reutenauer and Serre could not be read; wording and arrangement were compared with GT, GTZ and Casselman's notes only, in the earlier reviews.
- **Status.** The description says the pull request is a draft pending the author's own read-through.
