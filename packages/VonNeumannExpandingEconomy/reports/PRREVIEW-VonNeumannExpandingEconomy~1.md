# Review of VonNeumannExpandingEconomy (pull request #4689 at 2ff627f)

**Verdict:** accepted

**Summary.** Accepted: every statement, route, Check and Example was recomputed and none is false, the Lean file elaborates with `sorry` as its only warning, and its ten theorems match the README at the same generality. There is one small correction (the value of a matrix game is defined here and, by the same formula, in the open roadmap ZeroSumStochasticGames) and two format notes, none blocking. No cited source could be read from a legal place through the sources service, so every source locator is unverified; that, and the fact that Gale and Kemeny–Morgenstern–Thompson are cited through secondary texts, is left to the human reviewers.

## C01 — The value of a matrix game is defined here as `gameValue` and, by the same formula, as the matrix value of ZeroSumStochasticGames 1.2, and neither text names the other or the statement on main that both specialise

A reader who meets both roadmaps finds two names for `⨆ x : simplex ι, ⨅ y : simplex κ, x ⬝ᵥ (M *ᵥ y)` and cannot tell that they are one object. In the Games convention (README line 57) and in `Suggested.lean` line 96 the value is this supremum of infima; the open roadmap ZeroSumStochasticGames (pull request #3424, README 1.2, lines 116–118) defines its matrix value by the identical expression. The roadmap RegretMinimizationAndEquilibria on main already states that expression, as the left-hand side of `Matrix.iSup_iInf_payoff_eq` in its 2.1, without naming it. No theorem is stated twice: 2.4 here concerns only `B − γ A`.

The smallest change: add to the Games convention that `gameValue M` is the left-hand side of `Matrix.iSup_iInf_payoff_eq` of RegretMinimizationAndEquilibria 2.1, so that the definition is anchored to the statement on main and a later reader can identify the two names.

## N01 — The supplier contract places `Convexity.StdSimplex` in the wrong Mathlib file

In "From Mathlib" (README line 437) the structure is located in `Mathlib/Analysis/Convex/StdSimplex.lean`; at the pin it is declared in `Mathlib/Geometry/Convex/ConvexSpace/Defs.lean` (namespace `Convexity`), and the file named holds lemmas about it. Name the declaring file, or both.

## N02 — Three attributions carry no theorem or page number

1.1 cites "Tucker 1956", and 2.2 and 3.1 cite Kemeny, Morgenstern and Thompson, without a theorem, section or page. Since all three are proved in the README the statements do not depend on them; a number (or "attribution only") would let a reader find the place.

## Questions for the author

- 3.3 attributes the definition of an independent set of goods and of irreducibility to Gale, and the theorem to Gale's Theorem 9.10 "as stated in QuantEcon". Is the definition in the README (some set `T` of processes with `a_ij = 0` for `i ∈ T`, `j ∉ S`, and every `j ∈ S` produced by some `i ∈ T`; no nonempty proper independent `S`) Gale's own, checked in the book, or the lecture's rewording? Neither text could be read here.
- 1.1 says Stolwijk's Theorem 2.3 states the strong theorem of the alternative "for central optimal strategies", and 3.2 attributes the bound to Stolwijk's Theorem 2.6 "after Moeschlin" with no reference for Moeschlin. Could the reference be added? The thesis could not be read here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 strictly complementary pair | `M=[[1]]`, `[[−1]]`, `0`, matching pennies, empty `ι` | `[[1]]`: `p=0`, `x>0`; `[[−1]]`: `x=0`, `p>0`; pennies `x=p=(1,1)`: `xM=Mp=0`, strict terms `1`; empty `ι`: `p=1` works | true; route from Tucker checked sign by sign (`p=−q`, `xM=w`) | none |
| 2.1 greatest growth factor | `A=[[1]],B=[[0]]`; `A=[[0]],B=[[1]]`; empty `ι`; `A=[[1,1]],B=[[2,1]]` | growth sets `(−∞,0]`; `ℝ`; `∅`; `(−∞,1]` | true; (K1), (K2), nonempty `ι` each needed | none |
| 2.2 least interest factor | `A=[[1]],B=[[0]]`; `A=[[1,1]],B=[[2,1]]` | interest sets `[0,∞)` (least `0`, not positive); `[1,∞)` at `p=(0,1)` | true | none |
| 2.3 interval | `A=I₃,B=diag(4,2,1)`; `B` with negative entries allowed | `α₀=4` (`x=e₁`), `β₀=1` (`p=e₃`); midpoint argument needs only `A≥0` and 1.1 | true at the stated generality (`B` arbitrary) | none |
| 2.4 game form | `diag(1,−1,−2)`, `diag(−1,−3,−4)`, `diag(3.5,1.5,0.5)` | values `0` (row 1 against column 2), `−12/19`, `21/62`; both directions of each iff via a saddle point | true; nonempty `ι`, `κ` present in Lean | none |
| 3.1 existence at `α₀`, `β₀` | `A=[[1]],B=[[0]]`; `diag(4,2,1)` at `γ=2,3`; zero row in `A` | `α₀=β₀=0`, `xBp=0` always; `γ=2`: `xBp=2`; `γ=3`: forces `x₂=x₃=p₁=0`, `xBp=0`; zero row makes every `α` a growth factor, so `IsGreatest` implies (K1) | true; both `γ'` constructions checked on and off the supports | none |
| 3.2 at most `min(m,n)` | `diag(4,2,1)`; `A=[[1,1]],B=[[2,1]]`; empty `ι` | 3 factors = `min(3,3)`; one factor `1` with `p=(0,1)`, `min(1,2)=1`; empty set, `0 ≤ 0` | true; both injectivity arguments recomputed | none |
| 3.3 irreducible technologies | cyclic `A`, `B=I₃`; `diag(4,2,1)`; one good, two processes `A=(1,1)ᵀ,B=(1,2)ᵀ`; `A=[[1]],B=[[0]]` | cyclic: independent `S` closed under successor, `α₀=β₀=1`; diag: `S={1}` independent, 3 factors; one good: `α₀=β₀=2`; without (K2): factors `∅ ≠ {0}` | true; (K2) needed | none |
| 3.4 `A+B>0` | `A=I₂`, `B` all ones; `A>0,B=0`; `A=[[0,1],[1,0]],B=I₂` | `α₀=β₀=2`, `S={1}` independent with `T={1}`; `α₀=β₀=0`, no solution; factor `1` | true; not a case of 3.3; (K2) needed | none |
| 4.1 closed Leontief | `[[1,2],[3,0]]`; `diag(1,2)`; `[[0,1],[1,0]]`; `1×1` `[[a]]`, `a>0`; `[[0]]` | eigenvalues `3,−2`, `wA=(9,6)=3w`, `Au=(3,3)`; factors `1` and `1/2`; `r=1`; `r=a`, bound `1/a`; `[[0]]` not irreducible at the pin (paths of positive length) | true; `r` is forced positive by `hr` | none |
| Conventions: one factor in place of two | `α xAp = xBp = β xAp`, `xBp>0` | `xAp ≠ 0`, so `α=β` | true | none |
| `simplex` | membership | equals nonnegative vectors of sum 1 (proved by `simp` with `Convexity.StdSimplex.range_toFun_comp_weights`) | agrees with the copy on main | none |
| `gameValue` (C01) | compared with ZeroSumStochasticGames 1.2 and main's `Matrix.iSup_iInf_payoff_eq` | identical expression in all three | one object, two names | C01 |

- Source locators checked against the text: 0 of 13 (no text readable; see Not verifiable).
- Library declarations opened at the pin: 9 (Tucker in `TauCeti/Geometry/Convex/Cone/Alternative.lean`; three Perron–Frobenius declarations in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/`; `Matrix.IsIrreducible`, its `transpose`, `Matrix.spectralRadius_transpose`, `Convexity.StdSimplex`, `Mathlib/Topology/Sion.lean`); all exist with the hypotheses the contracts state, except the file of N01.
- Cross-roadmap citations resolved on main: 3 (RegretMinimizationAndEquilibria Conventions `simplex` and 2.1 `Matrix.exists_mixedNash`; RegularSplittingsAndMMatrices 1.3), each saying what is cited.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both roadmap suppliers are on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning; no `set_option`, no sorried data, single `import Mathlib`. Signatures compared with the README by `#check`: the two flagged binders (`simplex` without `Fintype`, as on main; the per-definition `Fintype`) change no statement.
- One-tactic probe: `simp` with the definitions unfolded closes neither 3.2 nor the first half of 2.4; no declaration restates a definition or follows from one library lemma. No padding.
- Downstream use: existence of both expansion factors with economic solutions at each, and value zero of `B − γA` exactly on `[β₀, α₀]`, under (K1), (K2), nonempty `ι`, 9 clauses: nonnegativity, (K1), (K2) → hypotheses of 2.1; `α₀`, `β₀` → 2.1, 2.2; `β₀ ≤ α₀` and the interval → 2.3; economic solutions → 3.1; value → `gameValue` and 2.4; nonempty `κ` → from (K1). Written in Lean from the five sorried targets and elaborated; no hidden hypothesis. Downstream use: closed Leontief model, 4 clauses: irreducible `A` → Mathlib; `r` → `spectralRadius` hypothesis; the three conclusions → 4.1.
- Overlap check: read ReducibleNonnegativeMatrices, GeneralEquilibriumTheory, ApproximateNashEquilibria, FictitiousPlay, ZeroSumStochasticGames (open), RegretMinimizationAndEquilibria, BrauerOvalsAndMinimalGersgorinSets, RegularSplittingsAndMMatrices (main); the only shared object is the value of a matrix game (this roadmap and ZeroSumStochasticGames, both specialising RegretMinimizationAndEquilibria 2.1; C01). Growth factors, economic solutions and strict complementarity occur in no other roadmap, on main or open.
- Source independence: 0 passages compared with 0 sources (no text readable); largest share Stolwijk 1987, 8 of 13 locators; contents compared with Stolwijk: not possible. The layers are ordered by their dependency lines (1.1 → 2.3, 3.1, 3.2; 3.1 → 3.3, 3.4).
- Research link: the headline targets are the theorems of Kemeny, Morgenstern and Thompson (1956) generalising von Neumann (1945), with the uniqueness theorems of Gale (1960, Chapter 9); rests on the README's own references, no source read.

## Not verifiable

- Stolwijk 1987 (Theorems 2.2, 2.2(f), 2.3, 2.4, 2.5, 2.6, p. 30): the university repository page is in no licence class of the sources service; not read.
- QuantEcon lecture (Gale's Lemma 9.4 and Theorems 9.3, 9.10, 9.11 as stated there): the host is in no licence class and the page names no author; not read.
- von Neumann 1945, §§10–11: publisher page refused (paywall); not read.
- Kemeny, Morgenstern and Thompson 1956; Gale 1960; Tucker 1956: no legal copy found; not read.
- The credits to outside Lean repositories in the scope section (file names, declaration names, commits, licences) were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source could be read legally, so the wording and arrangement checks were not made against any of them; Stolwijk's thesis has the largest share (8 of 13 locators, README References).
- **Scope.** Gale's and Kemeny–Morgenstern–Thompson's theorems are cited through a 1987 thesis and an online lecture ("as stated in QuantEcon", README lines 132, 171, 313, 379, 465); the primary refereed sources are listed but not given locators.
- **Licence.** The scope section credits four outside Lean repositories and says nothing is taken from them (README lines 408–428); the comparison of `Suggested.lean` with those files was not made.
