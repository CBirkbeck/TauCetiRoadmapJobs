# Review of VectorValuedModularFunctions (pull request #5705 at 001ea55)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 67 lines changed since `cceb3ba`. The three statements added to `Suggested.lean` for §1.5 and §3.3 use `π` without the real-number notation in scope, so Lean binds it as an arbitrary complex number: two of the three are then false (the value `π = 0` refutes them, one refutation checked in Lean) and the third is not the README's statement. One finding, repaired by one line; no small corrections or format notes. The Knopp–Mason 2003 text is still unreadable from the publisher's host, which a human should know.

## R01 (P1) — In the three added statements `π` is an implicit complex variable, not the real number π, so two of them are false and none says what §1.5 and §3.3 say

`TauCetiRoadmap/VectorValuedModularFunctions/Suggested.lean` opens `MatrixGroups` and `Manifold` but not `Real`, and the file is elaborated with auto-bound implicits on. The `π` in `Complex.exp (2 * π * Complex.I * n * τ / N j)` (lines 109, 127, 141) is therefore a new implicit argument: the elaborated type of each of the three theorems begins `∀ {π : ℂ} {d : ℕ}`, and no `Real.pi` occurs in it. An implementer is asked to prove each statement for every complex number in place of π, and a consumer who applies one gets a hypothesis about an unrelated exponential.

Take `π := 0`, so the exponential is 1 and the expansion hypothesis reads `∑ a j n = F τ j`.

- `nonneg_cuspidal_vanishes`: `d = 1`, `k = 0`, `ρ = 1`, `F = 1`, `N = 1`, `a 1 = 1` and `a n = 0` otherwise. `F` is holomorphic and invariant of weight 0, the coefficients are nonnegative, `a 0 = 0`, and the sum is 1 = `F τ`; the conclusion `F = 0` fails. I proved the negation of the statement, copied verbatim with its `{π : ℂ}` binder, against the pinned Mathlib with this instance (no `sorry`).
- `representation_dependent_coefficient_growth`: for any `A ≥ 0`, take `d = 1`, `ρ = 1`, an integer `k < −2A − 2`, `F = 0`, `N = 1`, `a 0 = −1`, `a n = 1/(n(n+1))` for `n ≥ 1`. The sum telescopes to 0 = `F τ`, every hypothesis holds, and the first conclusion asks `n^(−2) = O(n^(k+2A))` with `k + 2A < −2`, which is false. So no `A` exists.
- `nonneg_weight_zero_is_invariant_constant` survives `π = 0` (then `F` is the constant `∑ a j n`), but it still ranges over every complex value of π, which §3.3 neither states nor proves.

The smallest change: add `Real` to the scoped opens (`open scoped MatrixGroups Manifold Real`), or write `Real.pi` in the three lines. With the first, the file elaborates with `sorry` as the only warning and the three types begin `∀ {d : ℕ}` with `2 * ↑Real.pi * Complex.I` in the exponential; with real π the statements agree with §1.5 and §3.3 (rows below). The pull request's description needs no change once this is done.

## Previous findings

- R01 — partly repaired: the three statements are now in `Suggested.lean`, named in its docstring and in two rows of the interface table, but they bind `π` as an arbitrary complex number (R01 of this report).
- N01 — repaired: "Knopp–Mason 2003 Lemma 4.2, printed pp. 123–124", "Section 1.5", "Sections 1.5 and 3.3", "Acta Arithmetica 110.2 (2003), 117–124".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `nonneg_cuspidal_vanishes` as at head | π:=0, d=1, k=0, ρ=1, F=1, a=δ₁ | hypotheses: sum = 1 = F, a(0)=0, a≥0; conclusion F=0 is 1=0 | false (negation proved in Lean) | R01 |
| `representation_dependent_coefficient_growth` as at head | π:=0, ρ=1, k<−2A−2, F=0, a(0)=−1, a(n)=1/(n(n+1)) | sum −1+1=0=F; a(n)≍n^(−2), bound n^(k+2A) with exponent <−2 | false for every A | R01 |
| `nonneg_weight_zero_is_invariant_constant` as at head | π:=0; π:=−Real.pi | π=0: F=∑a constant, ρ(γ)F=F by automorphy, holds; π=−π: negative-power expansions, outside §3.3 | wider than the README | R01 |
| growth theorem with real π | ρ=1, A=0: E₄, Δ, constant 1, k<0; d=0 | σ₃(n)≤n⁴; τ(n)=O(n⁶); a=δ₀=O(1); negative weight gives F=0; Fin 0 → F=0 | consistent with §1.5 | none beyond R01 |
| growth theorem, quantifier order | A before k, F, N, a | `∃ A, 0 ≤ A ∧ ∀ k F …`: A depends on ρ only, as "depending only on ρ" in §1.5 | agrees | none |
| growth theorem, junk values | n=0 with negative exponent; N j = 0 | `=O[atTop]` ignores n=0; `0 < N j` assumed, so no division by zero | harmless | none |
| cuspidal vanishing with real π | E₄ (a(0)=1); Δ (τ(2)=−24); d=0 | E₄ excluded by a(0)=0; Δ excluded by nonnegativity; empty family F=0 | consistent with §3.3 | none beyond R01 |
| weight-zero constancy with real π | F=1, ρ=1; j | a=δ₀, v=1 invariant; j has a pole, no expansion over n≥0 | consistent with §3.3 | none beyond R01 |
| interface-table rows (README lines 352–353) | against the Lean names | three names declared; "one A_ρ for all weights/forms" matches the quantifier order | agree | none |

The rows for the untouched statements stand as in the previous review, of `cceb3ba`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | QSeriesPartitionsAndMockModularForms §8.4a | yes, on main | yes | unchanged citation in a section whose text changed by spacing only |

- Source locators checked against the text: 0 (the only source the changed passages cite, Knopp–Mason 2003, is unreadable; see below).
- Library declarations opened at the pin: the `π` notation is scoped to `Real` in Mathlib and is not opened by this file; `SlashAction.map`, `HasSum`, `Asymptotics.IsBigO` resolve in the elaborated types.
- `#check @name` on the five declarations: the two older types are unchanged; the three new ones each carry the extra binder `{π : ℂ}`; no section binder is lost.
- Cross-roadmap citations resolved: 1 of 1 in the changed sections; the three new declaration names occur in no other roadmap, on main or open.
- Seeded sample: only §1.5 and §3.3 fall in the change (spacing in their citations, and their new Lean statements); the other ten targets are untouched.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: five `sorry` warnings, nothing else. No file outside the folder changed; 4 layers at the merge base, 0 removed or retitled.
- Dependency check: `depcheck: 31 roadmaps, 124 edges, 0 problem(s)`.
- Pull request text: its sentences agree with the head (five `sorry` declarations, three added signatures, both sections named in the interface table).
- Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, ModularFormsPartII; nothing shared (none states a coefficient growth bound, lower-weight vanishing or nonnegative-coefficient rigidity; their Knopp–Mason citations are of the 2009 paper's Theorem 3.11).

Source independence: changed passages only; 4 passages (the three new docstrings and the interface paragraph) compared with 1 source (arXiv:0910.3976v1 §4), none shared; Knopp–Mason 2003, the source the change cites, could not be read, so nothing was compared with it; arrangement not compared (no layer added, removed or reordered).

Research link: §1.5 and §3.3 specialise Knopp–Mason (2003); Knopp–Mason (2009, arXiv:0910.3976v1, introduction and Theorem 4.1) extend those bounds to logarithmic forms and report applications to rational vertex operator algebras. Rests on the README's references and that text.

## Not verifiable

- Knopp–Mason, Acta Arith. 110.2 (2003): the coefficient theorem (p.118), its proof (pp.121–123), Lemma 4.1 (p.123), Lemma 4.2 (pp.123–124). The DOI's publisher host again answered HTTP 502; no arXiv version exists. The README statements were verified by computation in the previous review.

## Source issues

- **Misprint** in Knopp–Mason, *Logarithmic vector-valued modular forms* (arXiv:0910.3976v1) at References, entry [KM1], p.21: the source says the 2003 Acta Arithmetica paper occupies pages 117-122; it should be 117–124, as the DOI's record gives; affects nothing.

## For the human reviewers

- Not tested: Knopp–Mason 2003 (DOI 10.4064/aa110-2-2), the only source the change cites, could not be read; the wording of §§1.5 and 3.3 and its four locators were not compared with it.
