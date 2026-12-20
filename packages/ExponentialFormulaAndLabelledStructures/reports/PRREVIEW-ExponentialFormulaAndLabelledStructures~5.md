# Review of ExponentialFormulaAndLabelledStructures (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 294 changed lines since `04537b0`. The finding of the previous review is repaired: 1.3, 1.4 and 2.4 no longer take SymbolicMethodAndCombinatorialClasses as a supplier, and their routes are self-contained. Every statement the change adds (the relabelling lemma of 1.2, the five operations of 1.3, the two recurrences of 1.4, the four statements of 2.4) was recomputed on small cases and holds, the file elaborates with `sorry` as its only warning, and no layer or item of the text on `main` is removed. Accepted; two small corrections and no format note, none blocking. Stanley's two volumes, which carry the locators of the new sections, could not be read, which is left to the human reviewers.

## C01 — `egf_add` holds by unfolding `egf`, so as a target it asks an implementer for nothing

In `Suggested.lean` (line 75), `egf (a + b) = egf a + egf b` closes with `ext n; simp [egf, mul_add]`: it is linearity of the defining formula. The three coefficient comparisons beside it (`X_mul_egf`, `derivative_egf`, `X_mul_derivative_egf`) did not close in one step, and `prod_egf` and the recurrences are real targets. Would you mark `egf_add` as a sanity check of the definition in its docstring, or keep it in 1.3 of the README only?

## C02 — The description does not say that 1.2 gains a statement, nor that 2.4 uses Tau Ceti

The line on this roadmap reads "§§1.3, 1.4 (operations and recurrences) and §2.4 (permutations weighted by their cycles); no new supplier". The head also adds the relabelling lemma `sum_finpartition_eq_blockProductSum` to 1.2 (the change file classifies 1.2 as strengthened), and `Suggested.lean` now imports `TauCeti.GroupTheory.Perm.OrbitCount.Basic`, where the contracts said before that nothing of Tau Ceti is used. A text that would be right: "§1.2 gains the relabelling lemma; §§1.3, 1.4 and §2.4 are new; no new roadmap supplier; 2.4 names Tau Ceti's `TauCeti.orbitCount`".

## Previous findings

- R01 (1.3, 1.4 and 2.4 took SymbolicMethodAndCombinatorialClasses as a supplier) — repaired. The `*Needs:*` lines now read "1.1; Mathlib `PowerSeries.coeff_mul`, …" (1.3), "1.1, 1.3; Mathlib …" (1.4) and "1.1, 1.2, 2.3; Tau Ceti …; Mathlib …" (2.4); step 1 of the route of 1.3 proves the two-factor product by `PowerSeries.coeff_mul`, and the route of 2.4 derives the compositional form from the `k`-block statement of 1.1. The Scope keeps one sentence naming SymbolicMethodAndCombinatorialClasses §§1.2 and 4.5.
- C01 (description silent on the supplier) — moot, the edge is gone; the description says "no new supplier".
- C02 (route of 1.3 cited the lemma of 1.2 for maps) — repaired: "Composition with a bijection `Sᶜ ≃ Fin (n − #S)` is a bijection … that preserves the sizes of the fibres".
- C03 (References lacked Stanley) — repaired: both volumes are listed with the locators cited.
- C04 (Pólya's cycle index) — repaired: "The cycle index of a general permutation group and Pólya's theorem are SymmetricFunctions §4.7".
- C05 (module docstring said three definitions) — repaired: "the five definitions they need".
- C06 (`TauCeti.orbitCount`) — repaired in 2.4, in the Scope and in the contracts.
- C07 ("Chapter III, p. 204") — repaired, the locator is gone.
- C08 (first condition of 3.1 follows from the second) — repaired: "It also implies the first …; the first is kept as a field".
- N01 (names in code font declared nowhere) — repaired: all seven are declared in `Suggested.lean`.
- N02 (docstrings with a locator only) — repaired.

No changed section cites another roadmap on a `*Needs:*` line, so there is no table of supplier citations. The four roadmaps the changed Scope names were opened at this head: SymbolicMethodAndCombinatorialClasses §1.2 and §4.5, StirlingLahAndBellNumbers §3.1, SymmetricFunctions §4.7, ExponentialStructuresAndPartitionLattice (Theorem 5.1.11 in its Layer 2); each exists and states what the Scope says.

Checked automatically: the targeted build, the check that every supplier this roadmap names is on main or earlier in the merge order, so that no supply runs upward or in a cycle (52 roadmaps, 175 edges, 0 problems; no UPWARD or CYCLE line) and the section check (`sections: 0 finding(s) against 04537b094da9`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 `sum_finpartition_eq_blockProductSum` | `s = ∅`; `g ≡ 1`; `#s = 3`, `g(k) = [k = 2]` | `∅`: one partition, `g(0)` both sides; `g ≡ 1`: `1 · ∏ = blockProductSum c #s`; `3 c(1)c(2)` both sides | holds | none |
| 1.3 `X_mul_egf`, `derivative_egf`, `X_mul_derivative_egf` | random integer `a`, `n = 0…5`; `n = 0` | `a(n−1)/(n−1)! = n a(n−1)/n!`; `(n+1) a(n+1)/(n+1)! = a(n+1)/n!`; `n = 0`: `0 = 0·a(0)` (junk `a(0 − 1)` killed by the factor) | hold | none |
| 1.3 `egf_add` | one-step probe | closes by `ext n; simp [egf, mul_add]` | true by unfolding | C01 |
| 1.3 `prod_egf` | random integer `f i`, `k = 0…3`, `n = 0…5`, all maps enumerated | equal in all 24 cells; `k = 0`: `Ω = (1, 0, 0, …)` and empty product `1` | holds | none |
| 1.4 `succ_eq_sum_of_egf_eq_exp` | random integer `f`, `f(0) = 0`, `n = 0…4` | `h = 1, −2, 5, −12, 29, −64`; both identities hold in every cell; `k = 0` term is `h(0) f(n+1)` | holds | none |
| 1.4 Wilf comparison | general `n` | `C(n+1, n+1−k)(n+1−k) = (n+1) C(n, k)`, so Wilf 3.10.1 at `n + 1` is `(n+1)` times the first identity | sentence true | none |
| 2.4 `card_perm_orbit_eq` | all set partitions of `0…4` points | count of permutations with that orbit partition `= ∏ (#B − 1)!` in every case; `α` empty: `1 = 1` | holds | none |
| 2.4 `egf_permSum` | random integer `f, g`, `n = 0…5`, all permutations | `P_{f,g}(Fin n) = 2, −2, 5, −7, 23, 146` on both sides; `n = 0`: `g(0)` | holds | none |
| 2.4 `egf_sum_prod_cycleWeight`, `Z_n` | same `f`; `Z_3` | equal for `n = 0…5`; `Z_3 = (t_1³ + 3t_1t_2 + 2t_3)/6` | holds | none |
| 2.4 Check `∑ s^ℓ(σ)` | `n = 3` | `s(s+1)(s+2) = s³ + 3s² + 2s`; with `cycleType` the identity would get `s⁰` | Check true, separates | none |
| 2.4 `permSum_congr` | transport along `α ≃ β` | conjugation preserves `Equiv.Perm.partition` | holds | none |
| 3.1 added sentence | isomorphic `G`, `H` | components correspond with isomorphic induced graphs, so the second condition gives the first | true | none |

- Source locators checked against the text: 3 (Flajolet–Sedgewick §II.2, (2), p. 100, `FlajoletSedgewick2009 line 5316`; Theorem II.3 in §II.6.1, p. 137, `line 7383`; Proposition II.4, `line 6520`); all support the text.
- Library declarations opened at the pin: `PowerSeries.derivative`, `coeff_derivative`, `derivative_subst` (`Mathlib/RingTheory/PowerSeries/Derivative.lean`), `derivative_exp`, `constantCoeff_exp` (`…/PowerSeries/Exp.lean`), `coeff_succ_X_mul` (`…/PowerSeries/Basic.lean`), `Nat.add_choose_mul_factorial_mul_factorial` (`Mathlib/Data/Nat/Choose/Basic.lean`), `Equiv.Perm.partition` (`Mathlib/GroupTheory/Perm/Cycle/Type.lean`: cycle type plus one `1` per fixed point), `TauCeti.orbitCount`, `Equiv.Perm.orbitCount_eq_card_parts_partition` (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`).
- Cross-roadmap citations resolved: 5 (the four of the Scope, and SpanningTreesAndShortestPaths §5.2).
- Record against the merge base: 3 layers, none removed, retitled or renumbered; 3 headings and 13 Lean declarations added, none removed. The change file under `goals/fingerprint-changes/` classifies Layer 1, 1.2 and Layer 2 as strengthened, which is what the change does.
- Elaboration of `Suggested.lean`: 20 `sorry` warnings and nothing else. Elaborated types of the 13 new declarations compared with the README: same generality (1.2 over a commutative semiring, 1.3–1.4 and 2.4 over a commutative `ℚ`-algebra); no binder lost.
- One-tactic probe of the 11 new theorems with `simp [egf]`, `rfl` and coefficient extraction: only `egf_add` closes (C01).
- Headline theorems (the four of the Summary, with 1.1 and 3.1): all stated in `Suggested.lean`, unchanged by this pull request.

Overlap check: read SymbolicMethodAndCombinatorialClasses, StirlingLahAndBellNumbers, BellPolynomialsAndRiordanArrays, RandomMappingsAndFunctionalGraphs, ExponentialStructuresAndPartitionLattice, SymmetricFunctions. The product of `k` exponential generating functions: owner this roadmap 1.3; its two-factor form is SymbolicMethodAndCombinatorialClasses §1.2, a consumer of 1.1, named in the Scope. The compositional formula over set partitions: SymbolicMethodAndCombinatorialClasses §4.5. Permutations by number of cycles alone: StirlingLahAndBellNumbers §3.1. The cycle index of a permutation group: SymmetricFunctions §4.7. Multiplicative functions on partition lattices: ExponentialStructuresAndPartitionLattice Layer 2. Nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (Flajolet–Sedgewick), none shared beyond formulas; largest share Wilf, 20 of 42 named locators, text not held here; Stanley's volumes could not be read; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The exponential formula and its permutation form are the labelled-enumeration input of Flajolet and Sedgewick (2009) and Stanley (1999); the cycle-weighted form over a `ℚ`-algebra is what symmetric-function identities such as `∑ hₙ tⁿ = exp ∑ pₙ tⁿ/n` use. Rests on the README's 2.4 and References, and on Flajolet–Sedgewick Chapter II as read.

Scope: mainstream mathematics — the added sections are stated in Flajolet–Sedgewick, Analytic Combinatorics, Cambridge University Press 2009 (imprint read in the text) and cited to Stanley, Enumerative Combinatorics 1–2, Cambridge University Press 2012 and 1999 (volume 2's imprint read in Flajolet–Sedgewick's bibliography; texts not opened). No cited author is the pull request's author.

## Not verifiable

- Stanley EC2, Propositions 5.1.3, 5.1.7 with (5.7)–(5.8), 5.1.15 with (5.14)–(5.21), Corollaries 5.1.8–5.1.9, Theorem 5.1.11, Proposition 7.7.4, and EC1 Theorem 1.3.3: neither volume is among the texts held here. The statements were verified by computation; the numbers were not.
- Wilf, Theorem 3.10.1, p. 87 (cited again in 1.4): the text is not held here; the comparison with the first recurrence was verified from the statement as 1.2 gives it.

Automatic checks set aside as false positives: the file under `goals/fingerprint-changes/` was reported as a change outside the roadmap's folder, while the repository's own rule requires a revision to classify its changed sections there; two names of this roadmap's own in code font were reported as found nowhere in the libraries, one declared in `Suggested.lean` and one a declaration of another repository cited as related work.

## Source issues

- none

## For the human reviewers

- **Not tested.** The locators of the new sections 1.3, 1.4 and 2.4 point to Stanley's EC1 and EC2, which could not be read; the description says the EC2 numbers rest on the Axiom formalization's labels and a colleague's locators.
- **Licence.** The description says the Axiom Math formalization (Apache-2.0) was read to shape the API; the 13 declarations this pull request adds to this folder's `Suggested.lean` were not compared with that repository.
