# Review of CyclotomicPolynomialsAndMahlerMeasure (pull request #4761 at f1039f3)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 97 lines changed since `ddc7e3e`: the previous review had no finding, and its two small corrections and one format note are all repaired without introducing a new problem. The restated additivity of `m` (hypothesis `PQ ≠ 0`, Mathlib's name) is true, agrees between README and Lean, and the file elaborates with `sorry` as its only warning. There are no small corrections and no format notes. As before, none of the six cited books could be read from a legal place, so the locators, the wording and the arrangement against the sources, the reuse of names from the author's own formalization, and the scope are left to the human reviewers.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: "Seven of them differ from pinned names only in the prefix" (README Conventions, Names; module docstring of `Suggested.lean`). The seven listed are exactly the seven of the 40 declared names that occur at the pins, and the value `1` of `TauCeti.mahlerMeasure_zero` is stated.
- C02 — repaired: "The three restate the definitions and are closed by `rfl` or one `simp`; they are kept as sanity checks of the definitions and as rewriting API, and ask nothing of an implementer" (README 6.1; the three docstrings say the same).
- N01 — repaired: "`m(PQ) = m(P) + m(Q)` for `PQ ≠ 0`, that is for `P, Q ≠ 0` … The name and the hypothesis are those of Mathlib's one-variable `Polynomial.logMahlerMeasure_mul_eq_add_logMahlerMeasure`" (README 6.3).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 additivity of `m`, now with `PQ ≠ 0` | `P=0,Q=2`; `σ=∅`, `P=c`, `Q=d`; `(1+x+y)(2+x)`; `PQ≠0` vs `P,Q≠0` | hypothesis fails, and `0 ≠ log 2`; `log\|cd\|=log\|c\|+log\|d\|`; `0.3230659+0.6931472=1.0162131`; equivalent since `ℂ[x_σ]` is a domain | true; hypothesis needed | none |
| 6.3 multiplicativity of `M` (derived; proof rewritten) | `P=0`; `Q=0`; both nonzero | `0=0·M(Q)`; `0=M(P)·0`; `exp(m(P)+m(Q))=exp m(P)·exp m(Q)` via `mul_ne_zero hP hQ`; proof elaborates | true | none |
| Names paragraph: seven prefix collisions | all 40 declared names searched in the pinned Mathlib and Tau Ceti | hits: `mahlerMeasure_eq_one_iff` (Tau Ceti); `logMahlerMeasure`, `mahlerMeasure`, `mahlerMeasure_zero`, `mahlerMeasure_mul`, `logMahlerMeasure_mul_eq_add_logMahlerMeasure`, `mahlerMeasure_le_sqrt_sum_sq_norm_coeff` (Mathlib); two also in Tau Ceti: 1+6=7 | true | none |
| `mahlerMeasure_zero` in three namespaces | zero polynomial; algebraic number `0` | Mathlib `(0 : ℂ[X]).mahlerMeasure = 0`; Tau Ceti `mahlerMeasure (0 : F) = 1`; this roadmap `0` by `if P ≠ 0 … else 0` | as the text says | none |
| 6.1 unfolding lemmas (docstrings changed) | `torusPoint_apply`, `mahlerMeasure_of_ne_zero`, `mahlerMeasure_zero` | closed by `rfl`, `simp [mahlerMeasure, hP]`, `simp [mahlerMeasure]`, as the text now says | true | none |

The rows for the untouched statements stand as in the previous review, of `ddc7e3e`.

- Source locators checked against the text: 0; the changed passages keep the locators Brunault–Zudilin (3.1), p. 30 and p. 30 unchanged, and the text is still unreadable (see `## Not verifiable`).
- Library declarations opened at the pin: 9, in `Mathlib/Analysis/Polynomial/MahlerMeasure.lean` (`Polynomial.logMahlerMeasure`, `mahlerMeasure`, `mahlerMeasure_zero`, `mahlerMeasure_mul`, `logMahlerMeasure_mul_eq_add_logMahlerMeasure` with the single hypothesis `p * q ≠ 0`, `mahlerMeasure_le_sqrt_sum_sq_norm_coeff`) and `TauCeti/NumberTheory/Height/MahlerMeasure.lean` (`TauCeti.mahlerMeasure`, `mahlerMeasure_zero`, `mahlerMeasure_eq_one_iff`). The two new `#check` lines resolve.
- Cross-roadmap citations: the change adds, removes or alters none; no citation of this README is unresolved on main or at the open heads.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line (the roadmap is not in the merge order yet and is placed after its last supplier). No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 24 `sorry` warnings and nothing else; a single `import Mathlib` and one `TauCeti.*` module, no `set_option`. The elaborated type of the renamed statement is `P * Q ≠ 0 → m(P * Q) = m(P) + m(Q)` with `[Fintype σ]`, equal to the README's. One-tactic probe on it (`rfl`, `simp` with the definition, `simp`/`omega`/`norm_num`/`aesop`): does not close.
- README and Lean agree on the renamed statement: the old name occurs nowhere in the folder as a name of this roadmap (the one remaining occurrence, in "Prior formalization", is the name in the author's other repository).
- Pull request text: the description names the new name and hypothesis of the additivity of `m`, and describes the three unfolding lemmas as the head does; counts (37 theorems: 24 admitted, 8 proved, 5 derived; 3 definitions) agree with the head; no sentence is contradicted.
- Overlap check: read IrreducibilityCriteriaAndPrimeDivisors, SolvingPolynomialEquationsByRadicals, PolynomialRemainderSequencesAndResultants, PolynomialDecompositionAndRittTheory, FactorizationOfPolynomials, PeriodicPointsOfHyperbolicToralAutomorphisms; nothing shared (as in the previous review; the change touches no owned object, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the six cited texts could be read; largest share Brunault–Zudilin, 16 of 40 locators (Prasolov 14); contents not compared (the change adds, removes or reorders no layer). The changed sentences are about Lean names and the form of a hypothesis and have no counterpart in a source.

Research link: Layer 6 is the several-variable Mahler measure of Brunault–Zudilin (2020, Chapter 3), the prerequisite of Smyth's value of `m(1+x+y)`, the Boyd–Lawton theorem and the conjectures of Deninger and Boyd; Layer 5 borders the Lehmer and Dobrowolski items of ClassicalArithmeticCompletion. Rests on the README ("Beyond this roadmap", "Scope and ownership") only.

## Not verifiable

- Brunault–Zudilin, *Many Variations of Mahler Measures* ((3.1) and p. 30, the locators of the changed passages in 6.1 and 6.3): publisher page only; unchecked against the text, as in the previous review.
- Prasolov, Stewart, Bourbaki, Lang, Borwein: no legal copy, as in the previous review; the sampled targets of Layers 1 to 5 are untouched by the change and remain unchecked against the texts.
- The description's list of Tau Ceti declarations added after the pin: not checked, the review reads the pinned library only.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited text could be read legally (Brunault–Zudilin 16 and Prasolov 14 of the README's 40 locators), so no locator, wording or table of contents was compared; the description says the author checked the locators in local copies.
- **Licence.** README "Prior formalization" says many Lean names coincide with lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit `ee86ee8`, `POLY/Cyclotomic/*.lean`, `POLY/IntegerPolynomial/*.lean`), a repository of the pull request's author.
- **Scope.** Layers 3 and 4.2–4.3 cite only textbook exercises (Stewart, Exercises 21.9–21.12; Bourbaki, Chapter V, §11, Exercise 19(b)), 6.5 and 6.6 two exercises of Brunault–Zudilin; no primary paper is cited, and no roadmap on main consumes this one.
