# Review of PrimeOrbitTheoremForSuspensionFlows (pull request #6254 at 3281cb4)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 35 lines changed since `84b4e93`, and the one finding of the previous review (the weak-mixing remark of §0.4, false for a reducible relation) is repaired by the hypothesis "for irreducible `A`". The new clause of §2.2, `ρ(M(σ)) > 1` exactly when `σ < h`, was recomputed and is true, agrees between the README and `Suggested.lean`, and now supports the word "unique" in the overview and the description. There are no findings, no small corrections and no format notes; the two facts about sources and external repositories noted before remain for the human reviewers.

## Previous findings

- R01 — repaired: §0.4 now reads "PP, Prop. 5.2 and Prop. 6.2, show that for irreducible `A` and a locally constant roof the suspension flow is weak-mixing exactly when the roof is non-lattice." The same hypothesis was added to the remark of §0.3 on PP, Prop. 6.1.
- C01 — repaired: §2.2 and `roofEntropy_spec` now state "`ρ(M(σ)) > 1` exactly when `σ < h`, so `h` is the only real `σ` with `ρ(M(σ)) = 1`"; the route records the clause; the overview and the description need no change.
- N01 — repaired: the scope section now reads "At the commits cited above, no public Lean development proves the determinant formula of a flow zeta function, a prime orbit theorem for suspension flows or the lattice counts."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 `roofEntropy_spec`, new clause `ρ(M(σ)) > 1 ⇔ σ < h` | one loop `r = L`; full 2-shift `r ≡ 1`; 2-cycle roofs `1, √2`; one symbol, `A` false | `ρ = e^{−σL}`, `h = 0`; `ρ = 2e^{−σ}`, `h = log 2`, `ρ(M(0)) = 2`, `ρ(M(1)) = 0.7358`; `ρ = e^{−1.2071σ}`, `h = 0`; `ρ ≡ 0`, `h = 0`, clause fails at `σ = −1` | holds; irreducibility needed and assumed; strictness from `p(σ+δ) ≤ e^{−δr₀}p(σ)`, `r₀ > 0` | none |
| 2.2 uniqueness sentence (README, docstring, overview) | from the two strict clauses | `σ > h ⇒ ρ < 1`, `σ < h ⇒ ρ > 1`, so `ρ = 1` only at `σ = h` | follows from the stated clauses | none |
| 0.4 remark on weak mixing, irreducible `A` | 2-cycle roofs `1, √2`; loops `1` and `√2` at one symbol pair of the full 2-shift; reducible two loops | sums `k(1+√2)`: lattice, one closed orbit, eigenfunction of frequency `2π/(1+√2)`; `c = (1, √2)`: non-lattice, no `a ≠ 0` with `a, a√2 ∈ 2πℤ`; reducible case now excluded | consistent with PP Prop. 5.2, 6.2 under their standing irreducibility | none |
| 0.3 remark on PP Prop. 6.1, irreducible `A` | full 2-shift `r ≡ 1`; 2-cycle | `h = log 2`, the entropy of the time-one suspension; `h = 0` for a single closed orbit | agrees | none |

The rows for the untouched statements stand as in the previous review, of `84b4e93`.

- Source locators checked against the text: 4 in Parry–Pollicott for the changed passages (irreducibility as the standing hypothesis, Ch. 1, p. 10, `PP line 246`; Prop. 5.2, p. 76, `PP line 1517`; Prop. 6.1, p. 92, `PP line 1825`, with `c` the unique zero of the pressure; Prop. 6.2, p. 93, `PP line 1857`, and the definition of weak-mixing after it); all found where cited.
- Library declarations: no new name is cited by the change; `Matrix.IsIrreducible` (Mathlib, `Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`) is the hypothesis of the changed statement, as before.
- Cross-roadmap citations: the changed sections (§0.3, §0.4, §2.2, the scope sentence) cite no other roadmap; no citation table is due.
- Elaboration: `Suggested.lean` elaborates, 15 `sorry` warnings and nothing else. `#check @roofEntropy_spec` compared with §2.2: four conjuncts, same hypotheses (`Fintype`, `Nonempty`, irreducible, `r > 0` on admissible pairs), equal generality.
- One-tactic probe on a copy: the new statement of `roofEntropy_spec` closes with neither `simp` nor `rfl`.
- Dependency check: `depcheck: 27 roadmaps, 114 edges, 0 problem(s)`. Automatic checks: all passed.
- Pull request text against this head: the title and the description still describe the change (2.2 "the unique zero of `log ρ(M(σ))`" is now a stated clause; 15 theorems, 14 definitions unchanged); nothing outside the folder differs from the base.
- Seeded sample: of its targets, 0.3 and 0.4 fall in the changed passages and were checked as above.

Overlap check: read ArithmeticDirichletSeriesPartII, PeriodicPointsOfHyperbolicToralAutomorphisms, PeriodicNonnegativeMatrices, ClassicalErgodicTheory; Delange's theorem and its two predicates: owner ArithmeticDirichletSeriesPartII, cited; nothing else shared. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages compared with 1 source (the two remarks of §0.3 and §0.4, the statement of §2.2, the docstring of `roofEntropy_spec`, against PP at Prop. 5.2, 6.1, 6.2), none shared; largest share PP, 17 of 23 locators in the layers; contents not compared again, the change adds, removes and reorders no layer.

Research link: The headline is the prime orbit theorem of Parry and Pollicott (1990, Thm 6.9) in the locally constant case, with the lattice case of their Thm 9.3(b); these are the model for prime orbit theorems for hyperbolic and geodesic flows. Rests on the README and PP Ch. 6 and 9.

## Not verifiable

- Delange (1954): cited only through ArithmeticDirichletSeriesPartII §3.2; not opened here.
- The two external Lean repositories named in the scope section: not opened again; their licence files were not read in either round.

## Source issues

- none

## For the human reviewers

- Pollicott's notes [Po] are unpublished lecture notes on the author's page; they are cited for an example and an elementary lemma only (README §0, §1.1, §2.3, §2.5), every main result citing the Astérisque volume.
- The scope section names two external repositories as Apache-2.0 with commit hashes. No declaration of `Suggested.lean` shares a name with the two files read in the previous round; the repository licences were not read.
