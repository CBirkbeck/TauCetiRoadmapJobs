# Review of NilpotentLieHeightsAndFiltrations (pull request #3269 at 77a2b20)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new problem. Witt's per-degree formula in characteristic zero is now attributed to AnabelianGeometryAndNonabelianChabauty §7.3, Lyndon words, their standard factorisation and their count are taken from CombinatoricsOfWords 2.1, 2.3 and 4.1, and the height inequalities of 0.1 are cited from the pinned Mathlib and Tau Ceti; every cited section, declaration and locator was opened and agrees with the text. There are one small correction and two format notes, none blocking; the questions left for a human are the licence and status points below.

## C01 — The basis theorem of 5.1 is stated for an arbitrary alphabet, and the notes cited for its route treat a finite one

The route of 5.1 (line 632) says "This is the argument for Hall sets over a commutative ring in [Casselman], Theorem 9.2", while 5.1 states the Lyndon basis of `FreeLieAlgebra R X` for every totally ordered `X`. The notes fix a finite set `X` at the outset (their text, line 37, p. 1), so a reader who opens the locator finds the theorem for finite alphabets only. Nothing is false: an element of `FreeLieAlgebra R X` involves finitely many letters and `FreeLieAlgebra R X' → FreeLieAlgebra R X` is split injective for `X' ⊆ X`, so the finite case gives the general one. One clause saying that the passage to an infinite alphabet is made here would close the gap.

## N01 — One line of the module docstring of `Suggested.lean` has 148 characters

Line 37 ("heights of rationals in README 0.1 … `dynkinProduct_heisenberg` is a sanity check of the normalisation of") exceeds the 100-character limit; break it after "are not restated."

## N02 — The bounds of 7.1 still carry no locator

Layer 5 now has theorem-level locators; the BCH denominator `n! · lcm(1, …, n)` and the `ℓ¹` bound of 7.1 cite nothing. If they are this roadmap's own computations, a clause saying so would do.

## Previous findings

- R01 — repaired: line 623, "Over a field of characteristic zero, the dimension of the degree-`n` piece is also the case `τ = id` of the Witt character formula of AnabelianGeometryAndNonabelianChabauty §7.3, which owns that statement"; scope section line 979; docstring of `finrank_freeNilpotent`.
- R02 — repaired: line 607, "Lyndon words are those of CombinatoricsOfWords 2.1 (`IsLyndon`)"; standard factorisation from 2.3, count from 4.1; a supplier contract (line 1035) and a scope bullet (line 984) added; the description names the open supplier.
- R03 — repaired: 0.1 (line 156) cites the six Mathlib lemmas and `Rat.mulHeight₁_intCast_div_le`; the supplier contracts list them; `mulHeight₁_le_of_mul_eq_int` is gone from `Suggested.lean`. The remaining targets (height of an integer, heights to integral form) are not in the pins.
- C01 — repaired: 8.1 (line 858) says which parts are GT, Lemma A.2 (i) and which "are proved here"; in 4.3 the locator is on the first and third bullets.
- C02 — repaired: line 20, "(or the bound stated in Layer 1)".
- N01 — partly repaired: 5.1 and 5.2 cite [Casselman], Theorems 8.1, 9.2, 10.6 and Propositions 8.5, 9.1; 7.1 has none (N02).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 cited inequalities | `Height.mulHeight₁_sum_le` on `ℚ`, `n` summands; `add_le`; `q = z/D` | `#s^{totalWeight ℚ} ∏ H = n Hⁿ`, `totalWeight ℚ = finrank ℚ ℚ = 1`; factor `2`; `H ≤ max(|z|, D) ≤ max D M` | cited lemmas say what 0.1 says | none |
| 0.1 Check | `1/2`, `D = 4` | numerator `2`, `max 4 2 = 4 ≥ 2 = H(1/2)` | true | none |
| 5.1 standard bracketing | `xxy`, `xyy`, letters | smallest proper suffix `xy`, `y`; longest proper Lyndon suffix `xy`, `y` (`yy` not Lyndon); `[x,[x,y]]`, `[[x,y],y]`, as in [Casselman] lines 727–728 | well defined; the two descriptions of `v` agree | none |
| 5.1 rank of the degree-`n` piece | `q = 2`, `n ≤ 6`; `q = 1`; `q = 0` | `2, 1, 2, 3, 6, 9`; `1, 0, 0, …` (one-dimensional algebra); `0` | true | none |
| `finrank_freeNilpotent`, `wittNumber` | `q = 2`, `s = 3`; `s = 0`; `n = 0` | `2 + 1 + 2 = 5`; empty sum `0`, quotient by `⊤`; `wittNumber q 0 = 0` and outside `Icc 1 s` | true; statement unchanged, docstring names both owners | none |
| 5.2 Dynkin–Specht–Wever over a commutative ring | `R = 𝔽₂`, degree 2 | `[xy − yx] = 2[x,y] = 0 = 2P`: the stated direction holds; the converse fails (`P = xx`), and 5.2 does not state it | true as stated | none |
| Contract from CombinatoricsOfWords | 2.1, 2.3, 4.1 at the open head | `IsLyndon`; `IsLyndon u ∧ IsLyndon v ∧ u < w ∧ w < v`; `∑_{d ∣ n} d · L(k, d) = kⁿ` for `0 < n` | agrees with the contract | none |
| 8.1 attribution | GT, Lemma A.2 (i) | lemma gives triangular form, degrees `O(1)`, heights `Q^{O(1)}` (previous review) | now split correctly | none |

The rows for the untouched statements stand as in the previous review, of `ab0f0a2`.

- Source locators checked against the text: 5, all in [Casselman] (Theorem 8.1 at its text line 666, Proposition 8.5 at 724, Proposition 9.1 at 736, Theorem 9.2 at 792, Theorem 10.6 at 873; the commutative ring `R` is fixed at line 16).
- Library declarations opened at the pins: 11 (Mathlib NumberTheory/Height/Basic.lean: `one_le_mulHeight₁` 126, `mulHeight₁_inv` 596, `mulHeight₁_mul_le` 772, `mulHeight₁_sum_le` 857, `mulHeight₁_neg` 889, `mulHeight₁_add_le` 899; NumberField.lean: `NumberField.totalWeight_eq_finrank` 157, `Rat.mulHeight₁_eq_max` 532, `Rat.mulHeight₁_natCast` 553; ArithmeticFunction/Moebius.lean: `sum_eq_iff_sum_mul_moebius_eq` 257; Tau Ceti NumberTheory/Height/Rat.lean: `Rat.mulHeight₁_intCast_div_le` 123). Neither pin has Lyndon words.
- Cross-roadmap citations resolved: CombinatoricsOfWords 2.1, 2.3, 4.1 and its three names at the head of its open pull request (its scope leaves the Lie basis outside); AnabelianGeometryAndNonabelianChabauty §7.3 on main (line 8618, Witt character at 8639).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NilpotentLieHeightsAndFiltrations/Suggested.lean`: succeeds, `sorry` the only warning (21 sorried theorems). No statement changed, so the binder comparison and the one-tactic probes of the previous review stand.
- Automatic checks: all pass except the one set aside below. No change outside the roadmap folder.
- Title and description read against this head: Layer 5 line, the two new boundaries and "Depends on #2949" agree with the README; nothing contradicted.

Overlap check: read CombinatoricsOfWords (open), AnabelianGeometryAndNonabelianChabauty §7.3 and ScatteringDiagrams §0.4 (main); the other closest roadmaps as in the previous review. Shared: Lyndon words, standard factorisation and their count, owner CombinatoricsOfWords, cited here; Witt's formula per degree in characteristic zero, owner AnabelianGeometryAndNonabelianChabauty §7.3, named here; standard bracketing and the Lyndon basis, owner this roadmap (CombinatoricsOfWords excludes them).

Source independence: changed passages only; 4 passages (the definition of the standard bracketing, the route of 5.1, the identity of 5.2, the new paragraph of 0.1) compared with 1 source ([Casselman]), none shared; largest share GTZ, 9 of 20 locators; no layer added, removed or reordered, so the contents were not compared again. Corwin–Greenleaf, Reutenauer and Serre were not read.

Research link: the filtrations, nesting bases and coordinates of the second kind are those of Green–Tao 2012 (Appendix A) and Green–Tao–Ziegler 2012 (§6), both read; the README names Leng–Sah–Sawhney (arXiv:2402.17994) as the consumer of Layers 1, 5 and 6. Rests on GT and GTZ as read, and on the README for the last.

## Not verifiable

- Corwin and Greenleaf, Chapter 1; Reutenauer, *Free Lie Algebras*; Serre, *Lie Algebras and Lie Groups*: no legal open copy; not read (as in the previous review).
- openai/math at `adc7f124` (Provenance): not opened.

Automatic checks set aside as false positives: the Lyndon word `xxx'` in the Check of 5.4 was read as a placeholder marker.

## Source issues

- **Misprint** in [Casselman] at Theorem 9.2, p. 18: the source says a Hall set is a basis of the enveloping algebra of the free Lie algebra; it should be a basis of the free Lie algebra itself, as its proof concludes; affects nothing.
- **Error** in [Casselman] at Theorem 10.6, p. 20: the source says, over any commutative ring, that a degree-`n` tensor `p` is a Lie polynomial if and only if `Ω(p) = n p`; it should assume `n` is a non-zero-divisor for the converse (`R = 𝔽₂`, `p = x ⊗ x`); affects nothing.

## For the human reviewers

- **Licence.** The README's Provenance section says a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0) contains weaker forms of Layers 1–7. That repository was not opened, so `Suggested.lean` was not compared with it.
- **Licence.** The new locators of Layer 5 point into unpublished notes (Casselman, *Free Lie algebras*, revised 2020), read on the author's own university page; Reutenauer and Serre remain cited as books without theorem numbers.
- **Not tested.** Reutenauer and Serre could not be read; wording and arrangement were compared with GT, GTZ and Casselman's notes only.
- **Status.** The description says the pull request is a draft pending the author's own read-through.
