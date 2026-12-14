# Review of PrimeOrbitTheoremForSuspensionFlows (pull request #6254 at 84b4e93)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the remark in §0.4 that the suspension flow is weak-mixing exactly when the roof is non-lattice is false at the generality the README works in (any relation `A`), and holds only for irreducible `A`, which is Parry–Pollicott's standing hypothesis. Every stated result, Check and route was recomputed and found correct, the cited library declarations exist at the pins, and `Suggested.lean` elaborates with `sorry` as the only warning. There is one small correction and one format note, neither blocking; two facts about sources and external repositories are left for the human reviewers.

## R01 (P2) — The remark in §0.4 on weak mixing is false for a reducible relation

In §0.4 (line 133) the README says: "PP, Prop. 5.2 and Prop. 6.2, show that for a locally constant roof the suspension flow is weak-mixing exactly when the roof is non-lattice." The README fixes no hypothesis on `A` there, and its Conventions allow any relation, so a reader takes this as a fact about every `A`; it is not one, and Parry–Pollicott do not claim it.

Take two symbols with `A 0 0` and `A 1 1` only, `r(0, 0) = 1`, `r(1, 1) = √2` (the relation the README itself uses as the negative control of §3.2). The periodic sums are `k` and `k√2`, which lie in no common `aℤ`, so the roof is non-lattice in the sense of §0.4. The suspension is two disjoint closed orbits of lengths `1` and `√2`; `e^{2πiy}` on the first and `0` on the second is a nonconstant eigenfunction, so the flow is weak-mixing for no invariant measure. Parry–Pollicott assume throughout that `A` is irreducible (Ch. 1, p. 10; `PP line 246`), and Prop. 6.2 (pp. 93–95) is stated for an equilibrium state of such a shift.

The smallest change: write "for irreducible `A` and a locally constant roof" in that sentence.

## C01 — The uniqueness of `h` is claimed in the overview and a docstring but stated by no target

The overview (line 14) calls `h` "the unique real number at which `M(h)` has spectral radius `1`", and the docstring of `roofEntropy_spec` in `Suggested.lean` says the same; the description of the pull request says "`h` is the unique zero of `log ρ(M(σ))`". The statement of §2.2, and the Lean signature, give `ρ(M(h)) = 1` and `ρ(M(σ)) < 1 ⇔ σ > h`. That leaves `ρ(M(σ)) ≥ 1` for `σ < h`, not `≠ 1`, so uniqueness is not among the things an implementer is asked to prove. It is true: the route of §2.2 shows `log p` strictly decreasing.

Either add the clause "`ρ(M(σ)) > 1` exactly when `σ < h`" to §2.2 and to the Lean statement, or drop "unique" from the three places.

## N01 — A dated sentence in the scope section

"No public Lean development proves the determinant formula …" (Scope, line 643) is true only as of a search; "at the commits cited above" would keep it true.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 roof sums, semiflow | golden mean, `r ≡ 1`, `x = 000…`; `y = 1/2`; `y = 1, t = 1` | `n = ⌊1/2 + t⌋`, result `(x, frac)`; second: `min{n : 2 < n+1} = 2`, result `(x, 0)` | both Checks hold | none |
| 0.2 orbits, `π`, `ζ`, `ψ` | golden mean by enumeration, `n ≤ 10`; one loop `r = L` | prime orbits `1,1,1,1,2,2,4,5,8,11`; `π(4) = 4`; `ψ = Σ ℓ⌊T/ℓ⌋ = L⌊T/L⌋` | agree | none |
| 0.3 `M`, `D`, `h` | full 2-shift `c = (1,1), (1,2), (1,√2)`; 2-cycle; one symbol `A` false; empty alphabet | `D = 1 − e^{−sc₀} − e^{−sc₁}`; `h = log 2, log φ, 0.580188`; `D = 1 − e^{−2s}`, `h = 0`; set `= ℝ`, `sInf = 0` | agree | none |
| 0.4 lattice notions | `c = (1,2)`: sums 1, 2; `c = (1,√2)`; 2-cycle; no periodic point | span 1; non-lattice; span 2; every `a` passes so neither predicate holds | Checks hold; remark on weak mixing fails for reducible `A` | R01 |
| 1.1 periods of the semiflow | `x = 0101…`, `y = 0`, `T = 1, 2`; `y = −1`; set `S` empty | `T = 1` gives `(1010…, 0)`; `T = 2` returns; `y = −1` gives `(x, 0)`; empty `S` gives `(x, y + T)` | iff holds, both hypotheses on `y` needed | none |
| 1.2 trace formula | golden mean `n ≤ 7`, `s = 0`; three random weights, complex `s`, `n ≤ 7`; `n = 0` | `1,3,4,7,11,18,29` both sides; difference `< 10⁻¹²`; `n = 0`: `0` against `2` | holds; `n ≥ 1` needed | none |
| 2.1 `h ≥ 0`, `ρ < 1` beyond `h` | one loop `r = −1`; 2-cycle; no admissible pair | `S = (−∞, 0]`, `h = 0`, `ρ(M(1)) = e`; `ρ = e^{−σ}`; `ρ ≡ 0` | holds; `r > 0` needed | none |
| 2.2 entropy, irreducible | full shift `r ≡ 1`; 2-cycle; one symbol `A` false | `h = log 2`, branching; `h = 0`, no branching; `ρ(M(0)) = 0 ≠ 1` | three clauses hold; uniqueness not stated | C01 |
| 2.3 `ζ = 1/D` | `c = (1,2)`; one loop; nilpotent `A`; empty alphabet | `1/(1 − z − z²)`; `−log(1 − e^{−sL})`; sum `0`, `D = 1`; `det` of empty matrix `1` | holds, Jacobi signs rechecked: `(g e^f)′ = 0` | none |
| 2.4 abscissa | one loop; `A 0 1` only | terms `e^{−σnL}/n`, summable iff `σ > 0`; all terms `0`, `h = 0` | holds; irreducibility needed | none |
| 2.5 Euler product | one loop; no periodic point | `(1 − e^{−sL})⁻¹` both sides; `1 = exp 0` | holds; `Re s > h ≥ 0` gives `|e^{−sℓ}| < 1` | none |
| 3.1 simple zero | `c = (1,2)`; `A 0 0, A 1 1` | `D′(h) = 1/φ + 2/φ² = 1.381966 = 3 − φ`; `D = (1 − e^{−s})²`, `D′(0) = 0` | holds; irreducibility needed | none |
| 3.2 zeros on the line | 2-cycle; `c = (1,2)`; reducible with roofs `1, √2`; `n = 0` clause | zeros `t ∈ πℤ` both sides; roots `1/φ, −φ`; `D(2πi) = 0`, `2π√2 ∉ 2πℤ`; `t·0 = 2π·0` | holds; `Cz = z` for `z = v/φ` rechecked | none |
| 4.1 Laplace transform of `ψ` | one loop `L = 0.7`, `s = 1.3`; no admissible pair | series `0.3627658587` = closed form `0.3627658587`; both `0` | holds; predicate unfolds by `Iff.rfl` to the stated integral | none |
| 4.2 `ψ(T)e^{−hT} → 1/h` | `c = (1,2)` at integers `m = 20, 40, 60`; pole data | `ψ(m)/φ^m = 2.61784, 2.6180340, 2.6180340 = φ²`, while `1/h = 2.07809`; `g(h) = 1/h` | lattice case has no limit, as the Check says; Delange inputs met | none |
| 4.3 prime orbit theorem | 2-cycle; lattice `c = (1,2)` along integers | `π = 1`, `h = 0`, limit `0`; `h e^h/(e^h − 1) = 1.2598 ≠ 1` | holds; both bounds of the route rechecked | none |
| 5.1 primitive shift | golden mean `n = 10, 20, 40`; one symbol | `0.894368, 0.991604, 0.999934`; `μ = 1`, `nπ_n = 0` | holds; two symbols needed | none |
| 5.2 lattice, exact length | `c = (1,2)` by enumeration `m ≤ 8`; 2-cycle | `p_m = 1,1,1,1,2,2,4,5`, `Σ d p_d = L_m`; span 2, `h = 0`, one orbit | holds; branching needed | none |
| 5.3 lattice counting function | `c = (1,2)`, `M = 20, 40, 80, 160, 2000` | `2.8690, 2.7372, 2.6740, 2.6452, 2.6202`; limit `φ/(φ−1) = φ² = 2.618034` | holds | none |

- Source locators checked against the text: 19 in Parry–Pollicott (Prop. 5.1 and proof pp. 74–76, Prop. 5.2 p. 76, Prop. 6.1 p. 92, Prop. 6.2 pp. 93–95, Thm 6.3 and Cor. 6.3.1 p. 96, Thm 6.4 p. 97, closed orbits p. 99, Euler product pp. 99–100, Thm 6.5 p. 104, p. 106, Thm 6.7 p. 107, Lemma 6.8 and Thm 6.9 p. 109, Thm 9.3 p. 145 from the page image), 5 in Pollicott (§1.2, Example 1.6, Definition 1.7, Lemma 1.8, Remark 1.9); all found where cited.
- Library declarations opened at the pins: 20 Tau Ceti (among them `TauCeti.HasLaplace` in `TauCeti/Analysis/LaplaceTransform/Basic.lean`, `TauCeti.HigherPoleTauberian.PoleBoundary`, `SymbolicDynamics.FullShift.wordEquivPeriodicPair`, `Function.finsum_fixedPoints_iterate_eq_finsum_ite`, the Perron–Frobenius lemmas with their `Nonempty` and irreducibility hypotheses) and 20 Mathlib; all exist with the hypotheses the README records. `Matrix.IsIrreducible` requires paths of positive length, as the Conventions say.
- Cross-roadmap citations resolved: ArithmeticDirichletSeriesPartII §§0.1, 0.2, 3.2; ClassicalErgodicTheory §3.3, §8.5; HyperbolicDynamicsAndThermodynamicFormalism §§9.2–9.3; PeriodicPointsOfHyperbolicToralAutomorphisms §0.4; ExpanderGraphs Layer 6; IharaZetaFunction. All on main.
- Elaboration: `Suggested.lean` elaborates, 15 `sorry` warnings and nothing else. Elaborated types of the 29 declarations compared with the README statements: equal generality; no binder lost. `roofEntropy` needs no `DecidableEq` because `spectralRadius` at the pin takes a non-unital ring.
- One-tactic probe on a copy: none of the 15 theorems closes with `simp`, `rfl` or `infer_instance`.
- Dependency check: `depcheck: 25 roadmaps, 101 edges, 0 problem(s)`. Automatic checks: all passed.
- Headline theorems (2.3, 2.5, 3.1, 3.2, 4.3, 5.2, 5.3 from the overview): all stated in `Suggested.lean`; none declared not statable.
- Downstream use: prime orbit theorem (4.3), 5 clauses: finite alphabet and relation → Conventions; irreducible → Mathlib `Matrix.IsIrreducible` on `TauCeti.sftTransitionMatrix`; `r > 0` → hypothesis; non-lattice → §0.4; `π`, `h` → §0.2, §0.3.
- Downstream use: `ζ = 1/D` (2.3), 4 clauses: `ζ` → §0.2; `D` → §0.3; `Re s > h` → §0.3; convergence → stated in the conclusion.
- Downstream use: lattice count (5.3), 5 clauses: irreducible, `r > 0`, branching → hypotheses; span `a` → §0.4; `⌊T/a⌋₊` → Mathlib `Nat.floor`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | ArithmeticDirichletSeriesPartII §3.2 | yes, on main | yes | `a = h > 0` (§2.2), `A = 1/h > 0`, `k = 0`; `ψ ≥ 0` nondecreasing; transform for every `Re s > h` from §4.1; limit `A/0! = 1/h` |

Overlap check: read ArithmeticDirichletSeriesPartII, PeriodicPointsOfHyperbolicToralAutomorphisms, PeriodicNonnegativeMatrices, ClassicalErgodicTheory (also HyperbolicDynamicsAndThermodynamicFormalism, IharaZetaFunction, ExpanderGraphs); Delange's theorem and its two predicates: owner ArithmeticDirichletSeriesPartII, cited; nothing else shared (the Artin–Mazur zeta of PeriodicPointsOfHyperbolicToralAutomorphisms §0.4 is a formal power series of a self-map; PeriodicNonnegativeMatrices places Wielandt's comparison outside its scope). A search of the open roadmap pull requests at their heads for the prime orbit theorem, flow zeta functions and suspension semiflows found no other owner.

Source independence: 30 passages compared with 2 sources (24 locators and six passages of prose: the semiflow of §0.1, the routes of §1.1, §2.5, §4.3, the statement of §2.2, the docstring of `flowZeta`), none shared; largest share PP, 17 of 23 locators in the layers; contents compared with PP: independent (the trace formula precedes the entropy, the shift count of PP Thm 6.5 comes after the flow theorem, and the lattice layer has no counterpart chapter).

Research link: The headline is the prime orbit theorem of Parry and Pollicott (1990, Thm 6.9) in the locally constant case, with the lattice case of their Thm 9.3(b); these are the model for prime orbit theorems for hyperbolic and geodesic flows. Rests on the README and PP Ch. 6 and 9.

## Not verifiable

- Delange (1954): cited only through ArithmeticDirichletSeriesPartII §3.2; not opened here.
- The two external Lean repositories named in the scope section: one file of each was read through a page fetch that summarises; the three declarations named exist there with the statements described, but the repositories' licence files were not opened.

## Source issues

- **Misprint** in PP at Theorem 9.3(a), p. 145: the source writes the counting function with argument t and the asymptotic with x; it should use one variable; affects nothing.
- **Error** in PP at Theorem 9.3(b), p. 145: the source gives the non-weak-mixing asymptotic with the integer part of t and no normalisation of the periods; it should assume the least periods generate ℤ, or carry the span a as in §5.3 here; affects a stated result.

## For the human reviewers

- Pollicott's notes [Po] are unpublished lecture notes on the author's page; they are cited for an example and an elementary lemma only (README §0, §1.1, §2.3, §2.5), every main result citing the Astérisque volume.
- The scope section names two external repositories as Apache-2.0 with commit hashes. No declaration of `Suggested.lean` shares a name with the two files read; the header of the fetched `ZetaFormula.lean` names a CC BY 4.0 paper. The repository licences were not read.
