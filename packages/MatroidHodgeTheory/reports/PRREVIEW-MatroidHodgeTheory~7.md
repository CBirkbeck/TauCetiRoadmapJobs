# Review of MatroidHodgeTheory (pull request #5471 at 07eae20)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `88ee5be`. The one finding of the previous review is repaired: `Suggested.lean` now defines the independent-set count and states its log-concavity for every finite matroid and every `k ≥ 1`, the statement elaborates at the pins, and it says what §3.3 says. The small correction and the four format notes are repaired as well, and the repairs introduce no new problem. Accepted with one format note, not blocking; the two standing points remain for a human to decide.

## N01 — The foundations-table row that now carries TuttePolynomialAndArrangements §§1.1 and 1.5 is still labelled only for the characteristic polynomial

The row "Characteristic polynomial and broken-circuit counts" (line 14) now also lists §1.1 (the Tutte polynomial) and §1.5 (its evaluation counting independent sets), which §3.3 consumes. The label could read "Tutte and characteristic polynomials, independent-set and broken-circuit counts", so that a reader looking for the owner of `T_M` finds it.

## Previous findings

- R01 — repaired: `Suggested.lean` lines 145–154 declare `indepCount` (finite subsets `I` with `M.Indep I` and `|I| = k`) and `indepCount_log_concave`, with docstrings; §3.3 and "Checks and native signatures" name both.
- C01 — repaired: "Use the supplied dual and MatroidOptimization §3.1's rank-function characterization to construct this matroid directly" (line 354); the clause about an existing free-extension carrier is gone.
- N01 — repaired: the closing lines of §3.3 give the source and the native targets only; no sentence about the submission remains.
- N02 — repaired: "Theorem 9.9(3)", "p. 60", "Advances in Applied Mathematics 51 (2013), 543–545", "DOI 10.1016/j.aam.2013.07.001".
- N03 — repaired: the foundations table lists MatroidOptimization §3.1 and TuttePolynomialAndArrangements §§1.1, 1.5, 2.1–2.2 (the row label is this report's N01).
- N04 — repaired: "Thomas Brylawski, *The broken-circuit complex*, Transactions of the American Mathematical Society 234 (1977), no. 2, 417–433", given as a reference of AHK.

## Supplier citations of the changed passages

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Foundations table; 3.3 | MatroidOptimization §3.1 | yes, on main: "The characterization of rank functions" | yes | `r : Finset α → ℕ` is a matroid rank iff `r S ≤ |S|`, monotone, submodular; no finiteness assumed; this is what the direct construction of `N` applies |
| Foundations table; 3.3 | TuttePolynomialAndArrangements §1.1 | yes, on main | yes | the rank generating function `T_M(x,y)`, used for `T_M(x,1)` |
| Foundations table; 3.3 | TuttePolynomialAndArrangements §1.5 | yes, on main | yes | `T_M(2,1)` is the number of independent sets |
| Foundations table; 3.3 | TuttePolynomialAndArrangements §2.1 | yes, on main | yes | Whitney's form of `χ_M`, the sum the pairing is done in |
| Foundations table | TuttePolynomialAndArrangements §2.2 | yes, on main: "Broken circuits" | yes | broken-circuit expansion of `χ_M`; row unchanged in this respect |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `indepCount M k` is `i_k(M)` of §3.3 | subsets outside `M.E`; `k = 0`; free matroid on `Fin 3`, `k = 2` | `Matroid.Indep.subset_ground` forces `I ⊆ M.E`; only `∅` at `k=0`, value 1; scratch `example` gives 3 = C(3,2) | agrees with the README's count on the actual ground set | none |
| `indepCount_log_concave`, all `k ≥ 1` | empty ground type; rank 0 with loops; `U_(2,4)`; `k > r` | `(1,0,0)`: `1·0 ≤ 0`; `(1,0,…)`: `1·0 ≤ 0`; `(1,4,6)`: `1·6 ≤ 16`, `4·0 ≤ 36`; `k>r`: `0 ≤ 0` | true in every instance; `k − 1` is not truncated since `1 ≤ k` | none |
| README generality against the Lean signature | elaborated type | `∀ {E} [Fintype E] (M : Matroid E) (k : ℕ), 1 ≤ k → indepCount M (k−1) * indepCount M (k+1) ≤ indepCount M k ^ 2`; `indepCount` keeps `[Fintype E]` | equals "every finite matroid, every k ≥ 1"; no loopless or rank hypothesis | none |
| One-tactic probe of `indepCount_log_concave` | `simp [indepCount]` on a scratch copy | goal left: the inequality between the three filtered cardinalities | not padding | none |
| Direct construction of `N` (changed sentence of §3.3) | rank function `min(|X|, rk_M(X)+1)` on `X ⊆ E`, `rk_M(X)+1` on `X∪{p}`; `M` = one loop | bounded by cardinality, monotone; loop `e`: `rk_N({e})=1`, `rk_N({e,p})=1` | hypotheses of MatroidOptimization §3.1 are the three the README asks to verify | none |

Rows for the untouched statements stand as in the previous review, of `88ee5be`.

- Source locators checked against the text: 1 again, AHK arXiv v2 Theorem 9.9(3) and the third paragraph of its proof, printed p. 60 (AHK lines 2685–2707); the two bibliographic entries the README now gives agree with AHK's bibliography (AHK lines 2738–2739 and 2788–2789; AHK adds "no. 5" for Lenz).
- Seeded sample: only 3.3 and the foundations table fall in changed text; 1.1–3.2 are untouched.
- Library declarations opened: `Matroid.Indep.subset_ground` (`Mathlib/Combinatorics/Matroid/Basic.lean`); no free extension, coextension or independent-set count by size in Mathlib's or Tau Ceti's matroid folders at the pins.
- Cross-roadmap citations resolved: 5 (table above), all on main.
- Duplication: no roadmap on main or at an open head states independent-set log-concavity, the free coextension or a declaration named `indepCount`; the one other open pull request that changes this folder merges cleanly with this one.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `TauCetiRoadmap/MatroidHodgeTheory/Suggested.lean` elaborates with seven `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the two new declarations were compared with §3.3 through their elaborated types. Automatic checks: all passed; nothing outside the folder changes.
- Record and pull request text: no layer or item of the README at the merge base is removed or retitled; title and description agree with this head (a revision of a roadmap on main adding §3.3, two Lean declarations, the table's new supplier sections).

Overlap check: read MatroidZetaFunctions, MatroidOptimization, TuttePolynomialAndArrangements (main), MatroidKazhdanLusztigPolynomials and MatroidIntersectionCohomology (open); nothing shared with the change: rank-function characterization is MatroidOptimization §3.1, the Tutte and Whitney polynomials TuttePolynomialAndArrangements §§1.1, 1.5, 2.1, and the free coextension and independent-set numbers have no other owner.

Source independence: changed passages only; 4 changed passages (the bridge sentence, the source line, the native-targets sentences, the two docstrings) compared with 1 source (AHK Theorem 9.9 and its proof), none shared; largest share AHK, every theorem locator of the README; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are the main theorems of Adiprasito–Huh–Katz (2018): Hard Lefschetz and Hodge–Riemann for matroid Chow rings, the Heron–Rota–Welsh log-concavity (Theorem 9.9(1)–(2)) and the Mason–Welsh log-concavity of independent-set numbers (Theorem 9.9(3)). Rests on the README's source section and the arXiv v2 text read.

## Not verifiable

- Lenz's paper and Brylawski's paper: not read; the README gives them as references of AHK and does not rely on their text. Their bibliographic data were compared with AHK's bibliography only.
- The description's statements about an external review and the hosted build run: no record of them is in the repository; the file was elaborated here instead.

## Source issues

- none

## For the human reviewers

- Scope/arrangement: the roadmap rests on one source, AHK (arXiv:1511.02888v2); §3.3 states its Theorem 9.9(3) with a proof route the README writes out itself. Standing point from the earlier reviews.
- Credit: the README's last section credits "Original drafting assistance: **sol 6.1**" (`TauCetiRoadmap/MatroidHodgeTheory/README.md`, "Source and credits"); whether such a credit belongs in a roadmap is a project decision.
