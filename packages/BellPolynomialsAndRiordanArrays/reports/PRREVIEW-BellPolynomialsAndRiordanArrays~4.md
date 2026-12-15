# Review of BellPolynomialsAndRiordanArrays (pull request #4358 at 2c40563)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four passages changed since the last review (a Check of 1.1, two Checks of 4.3, the Sheffer bullet of the scope section and the bullet on generalized Riordan arrays) were recomputed and are true, and the Sheffer bullet agrees with the supplier's definition as it is on main. There is one small correction (the description's Sheffer sentence lacks the nontriviality hypothesis the README now states) and one format note, neither blocking. Left to the human reviewers, as before: none of the four cited books could be read from a legal copy.

## C01 — The description's sentence on Sheffer sequences omits the hypothesis the README now carries

The description says, under the supplier SpecialFunctionsOrthogonalPolynomialsGeneral 10.3: "For `g(0) = 1`, `f(0) = 0` and `f'(0) = 1`, the row polynomials of `[g, f]` are Sheffer in that sense". The scope section of the README (the Sheffer bullet, lines 850–858) now says this holds "over a nontrivial `ℚ`-algebra" and that over the zero algebra the degree condition fails, which is right: the supplier's `IsSheffer` requires `natDegree (p n) = n` for every `n`, and over the zero ring every polynomial has `natDegree 0`. A reader of the description alone gets the statement without its hypothesis. Adding "over a nontrivial `ℚ`-algebra" to that sentence makes it agree with the head.

## N01 — "Nonzero constants" in the bullet on generalized Riordan arrays

In "Beyond this roadmap" (line 973) the entries `(cₙ/cₖ) [tⁿ] g fᵏ` divide by `cₖ`, so over the commutative rings of this roadmap the `cₙ` would be invertible rather than nonzero; "of nonzero constants of a field" or "of invertible constants" would say it. The cases given (`cₙ = 1`, and `cₙ = n!` over a `ℚ`-algebra, matching `[g, f]_{n,k} = n!/k! [tⁿ] g fᵏ` of 6.1) are correct.

## Previous findings

- none: the previous review, of `b52ae71`, had no finding, no small correction and no format note to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Check: columns of `(d, 0)` | `k = 0`; `k ≥ 1`; `d = 2 + t` | `h⁰ = 1`, so `[tⁿ] d`: `2, 1, 0, …`; `0ᵏ = 0`, so `0` | holds; agrees with "Column zero" of 1.1 | none |
| 4.3 Check: scaling at `(5, 2)` | `B_{5,2} = 5x₁x₄ + 10x₂x₃`; `xᵢ ↦ a bⁱ xᵢ` | `5·ab·ab⁴ + 10·ab²·ab³ = a²b⁵ (5 + 10)` both terms | holds | none |
| 4.3 negative control (uniform scaling) | `a = 1`, `b = 2`, all `xᵢ = 1`; `B_{5,2}(1,…) = S(5,2) = 15` | uniform: `(ab)² · 15 = 60`; claimed law: `a²b⁵ · 15 = 480` | `60 ≠ 480`; control separates | none |
| Scope: row polynomials of `[g, f]` are Sheffer | diagonal `[g, f]_{n,n}`; zero algebra; supplier's `IsSheffer p g f` | `(n!/n!) g(0) f'(0)ⁿ = 1`; rows `0`, `natDegree 0 ≠ n` at `n = 1`; egf `g e^(y f)`, the supplier's form with its `f := g`, `u := f` | holds over a nontrivial `ℚ`-algebra; fails over `0` as stated | none in the README; C01 for the description |
| Beyond: generalized arrays | `cₙ = 1`; `cₙ = n!` at `(3, 2)` of `(1, eᵗ − 1)` | `[tⁿ] g fᵏ`; `(3!/2!) · [t³](eᵗ−1)² = 3 · 1 = 3 = S(3,2)` | matches 1.1 and 6.1; old `cₙ = 1/n!` would give `k!/n!` | N01 |

The rows for the untouched statements stand as in the previous review, of `b52ae71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (Sheffer bullet) | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, main | yes | generating function `f(t) exp(x u(t))`, `f(0) = 1`, `u(0) = 0`, `u'(0) = 1`, `deg pₙ = n`; characterization by `v(D)` with `v` the compositional inverse of `u`; its `isSheffer_iff` carries `[Nontrivial R]` |

- Changed passages: 4 (22 lines, README only); each recomputed (table above). No statement of `Suggested.lean` changed.
- Seeded sample in the changed passages: 4.3 only (its Checks); the Comtet locators of 4.3 are untouched and remain unverified against the text (see Not verifiable).
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, unchanged since the previous review): `PowerSeries.coeff_subst'`, `PowerSeries.coeff_subst_finite'` (`Mathlib/RingTheory/PowerSeries/Substitution.lean`).
- Cross-roadmap citations resolved for the changed text: 1 of 1 (SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 on main, whose README changed with the merge of main; 10.3, its conventions and `IsSheffer` in its `Suggested.lean` read again).
- Dependency check output: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder differs from main.
- Elaboration of `Suggested.lean` at the pins: 29 warnings, all `declaration uses sorry`; no error; no `set_option`.
- Automatic checks: all pass except the one on backticked names (set aside below); the bare `import Mathlib` is noted and is not a remark.
- The pull request's text read against the head: title, supplier list, pins and counts agree; one sentence is short of a hypothesis (C01).

Overlap check: read FiniteOperatorCalculus (open), StirlingLahAndBellNumbers, EulerAndNorlundPolynomials, ExponentialFormulaAndLabelledStructures (main); nothing shared beyond what the previous review recorded (`egf` and block-product sums: ExponentialFormulaAndLabelledStructures 1.1, cited; the Riordan group and exponential arrays: this roadmap, consumed by FiniteOperatorCalculus; Sheffer sequences: SpecialFunctionsOrthogonalPolynomialsGeneral 10.3, cited and not restated). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the four texts could be read); largest share Shapiro et al., 36 of 68 locators; contents not compared with Shapiro et al. The change adds, removes or reorders no layer. The changed lines are Checks, a scope bullet and a formula, in the roadmap's own notation.

Research link: Layers 1–3 and 6 state the Riordan group theory of Shapiro, Sprugnoli, Barry, Cheon, He, Merlini and Wang (2022), with Rogers' `A`-sequence characterization; Layers 4–5 the Bell-polynomial calculus of Comtet (1974) and the moment–cumulant inversion as in Pitman (2006). FiniteOperatorCalculus (open) consumes Layer 6 for the Sheffer correspondence. Rests on the README.

## Not verifiable

- Shapiro et al., *The Riordan Group and Applications* (Springer, 2022), all 36 locators, including §§6.2 and 6.5 for the generalized arrays of the changed bullet and the sampled 1.3, 2.1, 2.3, 3.1, 3.3, 6.1–6.3: no legal copy found; the formula of the bullet was checked only against 1.1 and 6.1 of the README.
- Comtet, *Advanced Combinatorics* (Reidel, 1974), all 17 locators, including Theorem 3.3A, p. 134, and p. 135 for the sampled 4.3: no open copy known.
- Charalambides, *Enumerative Combinatorics* (CRC, 2002), all 6 locators: no legal copy found.
- Pitman, *Combinatorial Stochastic Processes* (LNM 1875, 2006), all 9 locators: the README cites the Springer pages; no text obtained.

Automatic checks set aside as false positives: two names ending in a prime, `PowerSeries.coeff_subst'` and `PowerSeries.coeff_subst_finite'`, were read as declarations this roadmap claims to make; they are Mathlib's (`Mathlib/RingTheory/PowerSeries/Substitution.lean`), the README cites them as such, and the Lean file pins both with `#check`.

## Source issues

- none

## For the human reviewers

- Not tested: Shapiro et al. (Springer, 2022) has the largest share of the locators (36 of 68); neither its text nor its contents page was read, so wording and arrangement were not compared with it, nor with Comtet, Charalambides or Pitman.
- Licence: by the README's section "Prior formalization", `Suggested.lean` shares names and statements with the author's own public repository `bjbraams/lean-COMB` at commit 8341dcc (`COMB/RiordanArray/`, `COMB/Bell/`), described there as Apache-2.0; the repository itself was not opened.
