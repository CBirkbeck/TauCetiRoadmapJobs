# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7280 at 70d7067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 137 changed lines since `7bd4391`. Accepted: no finding remains. The one finding of the previous review is repaired: `Suggested.lean` now states the structure theorem in transcendence degree one (3.1), the Makar-Limanov invariant of the Danielewski surfaces with `n ≥ 2` (4.5) and of the Koras–Russell cubic (4.6), and that the cubic is not affine three-space over any field. Each of the four was checked against its source and by computation, and none closes by one tactic. There are two small corrections and one format note, all on text this pull request does not touch, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` asks an implementer for nothing

This theorem follows in one step from the theorem before it: `exact nonempty_algEquiv_mvPolynomial_fin_two (((MvPolynomial.uniqueAlgEquiv A (Fin 1)).symm.restrictScalars k).trans e)` closes it at the pins (the file then has 15 `sorry` warnings instead of 16, and no error). Either mark it as a sanity check of the vocabulary, or keep the second bullet of 5.5 in the README only.

## C02 — Untouched text: README 1.3, 2.1 and 5.5 never name four declarations of `Suggested.lean`

`exists_toAlgHom_eq_taylorExpPolynomial` (1.3), `ExponentialMap.isFactoriallyClosed_invariants` (the second bullet of 2.1), `nonempty_algEquiv_mvPolynomial_fin_two_of_mvPolynomial` and `nonempty_algEquiv_of_polynomial_algEquiv_of_ufd` (5.5) occur nowhere in the README, so a reader cannot match these formal statements to their items. Name each declaration in its item, as the change now does for 3.1, 4.5 and 4.6.

## N01 — Untouched text: References, the entries for Kojima (Colloq. Math.) and for Saha (arXiv:2603.26289) give no year

## Verified sound

Previous findings, against this head:

| previous | passage at this head | status |
|---|---|---|
| R01 | `Suggested.lean`: `ExponentialMap.invariants_eq_algebraicClosure_of_trdeg_one`, `makarLimanov_danielewski`, `makarLimanov_korasRussell`, `isEmpty_algEquiv_korasRussell_mvPolynomial`; docstring: "It states the roadmap's headline theorems" | repaired |
| C01 | description: "three results the Summary lists as headline theorems (3.1, 4.5 and 4.6) … now stated there"; "AdditivePolynomialsAndWoundUnipotentGroups §1.1, which becomes a supplier" | repaired |
| C02 | `Fin 1` variant unchanged | untouched: C01 |
| C03 | four declarations unnamed in the README | untouched: C02 |
| N01 | the Names convention is gone; 4.4 "**Tensor product theorem.**", 5.1 "**Residue criterion.**", "**Factorial domains over an algebraically closed field.**", 5.2 "**Descent of a polynomial structure.**" | repaired |
| N02 | years still missing | untouched: N01 |

| target | instances tried | README / Lean side | computed / source side | result |
|---|---|---|---|---|
| 3.1, `invariants_eq_algebraicClosure_of_trdeg_one` | `k[x]`, `x ↦ x + tᵖ` over 𝔽_p; `ℚ(i)[x]` over ℚ; `k(x)`; `k[x,1/x]` | `A^φ = Subalgebra.algebraicClosure k A` and `∃ s`, `aeval s` bijective | invariants `k` = closure, `A = k[x]`; `ℚ(i)`, `s = x`; field and `k[x,1/x]`: units invariant, so `φ` trivial, hypothesis fails | holds |
| 3.1, derivation | trdeg count; slice coefficient | `L` a field; polynomial ring over `A^φ` | `1 = trdeg A^φ + 1` gives `A^φ` algebraic, and it is algebraically closed, so `= L`; `c ∈ Lˣ`, `s/c` is a slice, 2.2 applies | holds |
| 3.1, library carrier | pin | `Subalgebra.algebraicClosure k A` | `Mathlib/RingTheory/Algebraic/Integral.lean`: carrier `{s | IsAlgebraic R s}`, needs `[IsDomain R]`; a field qualifies | agrees |
| 3.1, sources | CML 2005 Lemma 2.3; Sai Krishna Lemma 2.7 | cited "for `L = k`" | Lemma 2.3 proof: `A^φ = k`, `A ⊆ k[x]`, `A = k[x]` (`k` algebraically closed there); Lemma 2.7 assumes `k` algebraically closed in `B` | supports |
| 4.5, `makarLimanov_danielewski` | `n = 2, h = 1` in char 0 and 2; `deg h ≥ n`; `n = 1` | any field, `2 ≤ n`, `h(0) ≠ 0`: `ML = k[x̄]`; relation `xⁿy − z² − h(x)z` | Crachiola §3: field of characteristic `p ≥ 0`, `n ≥ 2`, `h(0) ≠ 0`; Thm 3.1 `R^φ = k[x]`, Cor 3.2; `deg h < n` by `Y ↦ Y + h₀X^(d−n)Z`, fixing `x` and `h(0)`; `n = 1` excluded | holds |
| 4.5, exponential map in char 2 | `(z + xⁿt)² + h(z + xⁿt)` | `y ↦ y + (2z + h)t + xⁿt²` | `= z² + hz + xⁿ((2z + h)t + xⁿt²)`; nontrivial, so `ML ⊆ k[x]` | holds |
| 4.6, `makarLimanov_korasRussell` | variables `X 0..X 3` as `x, y, z, w`; chars 2, 3 | `[IsAlgClosed k]`, `ML = k[x̄]`, relation `x + x²y + z² + w³` | Crachiola 2006 Thm 3.1: `k` algebraically closed, arbitrary characteristic; `(w + x²s)³` and `x²·(−3w²s − 3wx²s² − x⁴s³)` cancel | holds |
| 4.6, `isEmpty_algEquiv_korasRussell_mvPolynomial` | base change to `k̄` | every field; no `≃ₐ[k]` onto `MvPolynomial (Fin 3) k` | Cor 3.2 "for any `k`"; an isomorphism would give `ML(k̄ ⊗ R) = k̄`, but it is `k̄[x]` | holds |
| new statements, one-tactic probe | `rfl`, `simp`, `infer_instance`, `constructor <;> rfl` on each | four `sorry`s | all four fail on each statement | not padding |
| 1.5 (statement the change cites) | ℤ: `2t`, `t²`; 𝔽_p[x]: `t + xtᵖ` | `c t` in char 0; `∑ cⱼ t^(pʲ)` in char `p` | `t²` has cross term `2st`; supplier §1.1 states both cases | holds |
| 5.5 `Fin 1` variant (C01) | one `exact` | restatement | closes; 15 warnings left | padding |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes, on main | yes: p-polynomial criterion when `p = 0` in `R`; `c·x` over a nonzero ℚ-algebra | char 0 through `Frac B` |
| Layer 1 Dependencies | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes | yes | — |
| Supplier contracts | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes | yes; `isAdditivePolynomial_iff_isPPolynomial` is declared in its `Suggested.lean` | — |
| 3.2 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes: `exists_polynomial_eq_adjoin`, `mem_adjoin_polynomial_iff` | — |
| 4.4 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main | yes: for `A ⊆ k[x]` of transcendence degree one, `Frac A` contains a nonconstant polynomial, so `Frac A = k(y)` with `y` a polynomial (`exists_polynomial_eq_adjoin`), and `A ⊆ k(y) ∩ k[x] = k[y]` (`mem_adjoin_polynomial_iff`) | any field `F`; the route's Lüroth step |

- Source locators checked against the text this round: 6 (Crachiola on Danielewski surfaces, §3 standing hypotheses, Theorem 3.1, Corollary 3.2; Crachiola 2006, Theorem 3.1, Corollary 3.2, Lemma 3.3; Crachiola and Makar-Limanov 2005, Lemma 2.3; Sai Krishna, Lemma 2.7).
- Library declarations opened at the pin: Mathlib `Subalgebra.algebraicClosure`, `Subalgebra.mem_algebraicClosure`; the supplier's `isAdditivePolynomial_iff_isPPolynomial`.
- Cross-roadmap citations resolved: 2 roadmaps, 5 uses. AutomorphismsOfTheAffinePlane cites §§1.4, 1.5, 4.2, 5.3, 5.5 of this roadmap; no id changes.
- Record: the head keeps all 5 layers of the README at the merge base, with no heading removed or retitled; one heading added (`### From TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups`).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives 16 `sorry` warnings and no error. `#check @name` of the four new declarations: each carries its own binders (`[Field k]`, `[IsDomain A]`, `[IsAlgClosed k]` where stated), none lost.
- No file changed outside the folders the pull request names. `metadata.toml` has `topic = "math.AC"` and `core = true`.
- Downstream use: not repeated (a review of the change); the three statements the previous round found unstated are now in the Lean file.

Overlap check: read AutomorphismsOfTheAffinePlane (the one closest roadmap), AdditivePolynomialsAndWoundUnipotentGroups, PolynomialDecompositionAndRittTheory. Additive polynomials: owned by AdditivePolynomialsAndWoundUnipotentGroups §1.1, cited. Lüroth in polynomial form: PolynomialDecompositionAndRittTheory §2.1, cited. Exponential maps, `ML`, Danielewski surfaces and the Koras–Russell cubic: owned here; no other roadmap, on main or open, states them, and none declares the four new names.

Source independence: changed passages only. 5 passages added since the previous round (the four new docstrings and the sentence of 3.1) compared with 4 sources at their locators, none shared beyond forced formulas and standard terms; the other changed passages are identical to the text the previous round compared (9 passages, 3 sources). Largest share: Kuroda, 20 of about 59 source mentions, as counted in the previous round. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 4 and 5 are the exponential-map proof of cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic. This rests on the README's motivation and Kuroda §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Not verifiable

- Nothing in the changed passages. The paywalled sources (Crachiola and Makar-Limanov 2008, Crachiola 2009, Bhatwadekar and Gupta 2015, Freudenburg 2017) are cited only by untouched text, which this review did not recheck.

Automatic checks set aside as false positives: the citation resolver reported the Lean names of the slice theorem and of the new theorem of 3.1 as found nowhere, but this roadmap's own `Suggested.lean` declares both, and the resolver does not search that file.

## Source issues

- none

## For the human reviewers

- none
