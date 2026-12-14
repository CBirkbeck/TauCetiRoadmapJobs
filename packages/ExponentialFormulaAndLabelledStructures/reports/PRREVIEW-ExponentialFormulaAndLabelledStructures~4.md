# Review of ExponentialFormulaAndLabelledStructures (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 68 lines changed since `ee30c80`. The new sections 1.3 and 1.4 are mathematically sound: the five identities of 1.3, both recurrences of 1.4 and every Check were recomputed and hold. The one finding of the previous review is not repaired and has grown: 2.4 still takes SymbolicMethodAndCombinatorialClasses §4.5 as a supplier, and 1.3 and 1.4 now take its §1.2 as well, while that roadmap is built on this one's 1.1. There are eight small corrections (two on untouched text) and two format notes, none blocking; Stanley's EC2, the only source of the new sections, could not be read, which is left to the human reviewers.

## R01 (P2) — Sections 1.3, 1.4 and 2.4 take SymbolicMethodAndCombinatorialClasses as a supplier, and that roadmap is built on this one's 1.1, so the two roadmaps supply each other

A roadmap has one direction of supply. SymbolicMethodAndCombinatorialClasses, on `main` and at this head, lists this roadmap under `### From ExponentialFormulaAndLabelledStructures` ("the definitions `egf` and `blockProductSum`, copied verbatim, and 1.1 … Used in 4.1, 4.3, 4.4, 4.5"), and its §4.5 has `*Needs:* ExponentialFormulaAndLabelledStructures 1.1`. This head cites it back in the `*Needs:*` lines of 1.3 (line 181), 1.4 (line 204) and 2.4 (line 375), in the Dependencies of Layer 1 (lines 221–222) and Layer 2 (line 399), and in the supplier contracts (lines 716–718). The chain 2.4 → §4.5 → 1.1 is as in the previous review; the new edge 1.3, 1.4 → §1.2 puts a second one beside it, since `egf_mul_egf` of §1.2 is stated on that roadmap's copy of this roadmap's `egf`. The direction check passes only because neither roadmap is in the merge order.

Neither edge is needed. For 1.3 and 1.4, the two-factor product rule is one comparison of coefficients: `[Xⁿ](egf a · egf b) = ∑_k a(k) b(n − k)/(k! (n − k)!)` by `PowerSeries.coeff_mul`, and `n!/(k! (n − k)!) = (n choose k)` by `Nat.add_choose_mul_factorial_mul_factorial`. Write that as the step of the routes of 1.3 and 1.4 in place of the appeal to §1.2 (it is also `prod_egf` at `k = 2`), and remove SymbolicMethodAndCombinatorialClasses §1.2 from the two `*Needs:*` lines, the Layer 1 Dependencies and the contracts. For 2.4, as before: with `c(0) = 0`, `c(m) = (m − 1)! f(m)`, the `k`-block statement of 1.1 gives `n! [Xⁿ] L_f^k / k!`; multiply by `g(k)`, sum over `k ≤ n`, and read it as `n! [Xⁿ] (egf g).subst L_f` by `PowerSeries.coeff_subst'`; then remove §4.5 from the `*Needs:*` line of 2.4, the Layer 2 Dependencies and the contracts. A sentence in Scope may still say that the two-factor product rule and the set-partition form of the compositional formula are stated in SymbolicMethodAndCombinatorialClasses §§1.2 and 4.5.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SymbolicMethodAndCombinatorialClasses §1.2 | yes, on `main` and at this head | yes: over a commutative `ℚ`-algebra, `egf a · egf b = egf c`, `c(n) = ∑_k C(n, k) a(k) b(n − k)` | stated on a copy of this roadmap's `egf`; mutual supply, R01 |
| 1.4 | SymbolicMethodAndCombinatorialClasses §1.2 | yes | yes, same statement | R01 |
| 2.4 | SymbolicMethodAndCombinatorialClasses §4.5 | yes | yes: inner weights vanishing at `0`, any outer value at `0` | §4.5 needs this roadmap's 1.1; R01 |

## C01 — The description does not say that this roadmap gains a supplier

The paragraph on this roadmap names the new §§1.3–1.4 and §2.4 but not that they depend on SymbolicMethodAndCombinatorialClasses §§1.2 and 4.5, a roadmap that consumes this one. If any of the edges stays, add: "§§1.3–1.4 cite SymbolicMethodAndCombinatorialClasses §1.2 and §2.4 cites its §4.5".

## C02 — The route of 1.3 cites "the relabelling of 1.2" for maps, and the lemma of 1.2 is about set partitions

In the induction step of the product (lines 177–179), the inner sum runs over maps from the complement of `c⁻¹(k)` to `Fin k` and has to be identified with `Ω` at the size of that complement. The lemma of 1.2 (lines 135–138) transports sums over `Finpartition s`, whose blocks are nonempty and unordered; the weak ordered partitions of 1.3 are not of that form. What is used is the same transport along `s ≃ Fin m` applied to maps `s → Fin k`, which preserves fibre sizes. Say that in the route instead of citing 1.2 for it.

## C03 — Sections 1.3, 1.4, 2.4 and the Scope cite Stanley's EC1 and EC2, and the References list neither

The change adds "Stanley EC2, Proposition 5.1.15, (5.14)–(5.21), and Proposition 5.1.3" (line 174), "Proposition 5.1.7, (5.7) and (5.8)" (line 197) and "Theorem 5.1.11" (line 650) to the locators of 2.4, and the References still hold only Flajolet–Sedgewick and Wilf. Add the two entries with the locators cited (EC1, second edition, 2012, Theorem 1.3.3; EC2, 1999, Propositions 5.1.3, 5.1.7 and 5.1.15, Corollaries 5.1.8–5.1.9, Theorem 5.1.11, Proposition 7.7.4).

## C04 — The scope still says Pólya's cycle index is not treated, and does not name SymmetricFunctions §4.7

Not repaired. The owned list has "Stanley's cycle indicator of `S_n`" (line 631) and the list below it "Not treated: unlabelled enumeration and Pólya's cycle index" (line 657). One clause settles it: the cycle index of a general permutation group and Pólya's theorem are owned by SymmetricFunctions §4.7; 2.4 owns only the generating function of the polynomials `Z_n` of the full symmetric group.

## C05 — The module docstring of `Suggested.lean` still speaks of "the three definitions they need"

Not repaired: the file has five definitions (`egf`, `blockProductSum`, `permSum`, `cycleSeries`, `ComponentClosedGraphClass`). Change "three" and add the permutation sum and the series `L_f` to the list.

## C06 — The number of cycles `ℓ(σ)` of 2.4 is Tau Ceti's `TauCeti.orbitCount`, and the text names neither it nor StirlingLahAndBellNumbers 3.1

Not repaired: the contracts still say of Tau Ceti that "Nothing is used". A sentence in 2.4 naming `Equiv.Perm.orbitCount_eq_card_parts_partition`, and a clause in Scope that the count by number of cycles is StirlingLahAndBellNumbers 3.1, would connect the two carriers.

## C07 — Untouched text: the Flajolet–Sedgewick entry of the References still ends with "Chapter III, p. 204", which no statement uses

As in the previous review; for a separate change.

## C08 — Untouched text: in 3.1 the first condition of a class closed under components follows from the second

As in the previous review: a sentence saying that invariance under isomorphism is a consequence, with the field kept for convenience, would be accurate.

## N01 — Seven names in code font are declared nowhere

`egf_add`, `X_mul_egf`, `derivative_egf`, `X_mul_derivative_egf`, `prod_egf` (1.3), `succ_eq_sum_of_egf_eq_exp` (1.4) and `sum_finpartition_eq_blockProductSum` (1.2) have no declaration in `Suggested.lean`, so a reader cannot tell a proposed name from a declared one. Write them as proposed names in prose, or declare the ones meant as targets.

## N02 — The docstrings of `egf_permSum` and `egf_sum_prod_cycleWeight` give only a source locator

Not repaired; one clause of mathematics each would match the other docstrings of the file.

## Previous findings

- R01 — not repaired: "*Needs:* 1.1, 1.2, 2.3; SymbolicMethodAndCombinatorialClasses §4.5" stands in 2.4, and 1.3 and 1.4 add "SymbolicMethodAndCombinatorialClasses §1.2". Written again as R01.

The previous small corrections C01–C07 and format notes N01–N02 are not repaired either; they are C01 and C03–C08, N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 `X · egf a`, derivative, `X · d⁄dX` | coefficient of `Xⁿ`, general `n`; `n = 0`; `a ≡ 1` | `a(n−1)/(n−1)! = n a(n−1)/n!`; `(n+1) a(n+1)/(n+1)! = a(n+1)/n!`; `n a(n)/n!`; `n = 0`: `0` both sides; `X eˣ = egf(n)` | hold | none |
| 1.3 product over `Fin k` | random integer `f i`, `k = 0…3`, `n = 0…5`, by enumeration of all maps | `Ω(n)/n! = [Xⁿ] ∏ egf (f i)` in all 24 cells; `k = 0`: `[n = 0]` and empty product `1`; `f ≡ 1`: `kⁿ` | holds | C02 (route) |
| 1.3 Check on surjections | `n = 1`, `k = 2` | 2 maps, 0 surjections; `[X](eˣ − 1)² = 0`, `[X] e^(2X) = 2` | Check true | none |
| 1.4 both recurrences | random integer `f` with `f(0) = 0`, `h = n![Xⁿ] exp(egf f)`, `n = 0…5` | both identities hold in all 6 cells (`h = 1, 2, 2, −4, …`); `k = 0` term is `h(0) f(n+1) = f(n+1)` | holds | none |
| 1.4 Checks | Bell: `n = 2`; `f(n) = (n − 1)!` | `1 = 5 − (2 + 2)`; `∑_k C(n,k) k!(n−k)! = (n+1)·n!`; `Nat.bell_succ` at the pin: `∑ i ≤ n, choose n i * (n − i).bell`, the same after `i ↦ n − i` | Checks true | none |
| 1.4 "1.2 at `n + 1` divided by `n + 1`" | general `n` | `C(n+1, k) k = (n+1) C(n, k−1)`, so 1.2 gives `h(n+1) = ∑_j C(n, j) c(j+1) h(n−j)` | sentence true | none |
| 1.3, 1.4, 2.4 `*Needs:*` SymbolicMethodAndCombinatorialClasses | both READMEs' contracts read at this head and on `main` | §1.2 uses a copy of this roadmap's `egf`; §4.5 needs this roadmap's 1.1 | mutual supply | R01 |

The rows for the untouched statements stand as in the previous review, of `ee30c80`.

- Source locators checked against the text: 0; every locator the change adds is to Stanley's EC2 (see Not verifiable).
- Library declarations opened at the pin: `PowerSeries.coeff_succ_X_mul` (`Mathlib/RingTheory/PowerSeries/Basic.lean`), `PowerSeries.coeff_derivative`, `PowerSeries.derivative_subst` (`Mathlib/RingTheory/PowerSeries/Derivative.lean`), `PowerSeries.derivative_exp`, `PowerSeries.constantCoeff_exp` (`Mathlib/RingTheory/PowerSeries/Exp.lean`), `Nat.bell_succ` (`Mathlib/Combinatorics/Enumerative/Bell.lean`).
- Cross-roadmap citations resolved: SymbolicMethodAndCombinatorialClasses §1.2 and §4.5 (exist, state what is used); ExponentialStructuresAndPartitionLattice (in this pull request; its Layer 2 has Theorem 5.1.11 and its Scope hands Propositions 5.1.3, 5.1.7, 5.1.15 to this roadmap, consistently).
- Record against the merge base: 3 layers, none removed, retitled or renumbered; 4 headings and 6 Lean declarations added, none removed.
- Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`, no UPWARD or CYCLE line; the mutual supply of R01 was found by reading the two supplier contracts. No change outside the folders of the pull request.
- Elaboration of `Suggested.lean` (unchanged since `ee30c80`): 13 `sorry` warnings and nothing else. The change adds no Lean statement; 1.3 and 1.4 are not headline theorems.
- Duplication: no other roadmap on `main` or in an open pull request states the derivative or shift rules of 1.3 or the recurrences of 1.4; the two-factor product is SymbolicMethodAndCombinatorialClasses §1.2 and is cited, not restated.

Overlap check: read RandomMappingsAndFunctionalGraphs, SymbolicMethodAndCombinatorialClasses, BellPolynomialsAndRiordanArrays, StirlingLahAndBellNumbers, FormalLagrangeInversion, ExponentialStructuresAndPartitionLattice. The two-factor product of exponential generating functions and the compositional formula over set partitions: owner SymbolicMethodAndCombinatorialClasses §§1.2, 4.5 (R01). The cycle index of a permutation group: owner SymmetricFunctions §4.7 (C04). Permutations counted by number of cycles: owner StirlingLahAndBellNumbers 3.1 (C06). Multiplicative functions on partition lattices: owner ExponentialStructuresAndPartitionLattice Layer 2, named in Scope. Nothing else shared.

Source independence: changed passages only; 0 passages compared with a source, since the 5 locators the change adds are all to Stanley's EC2, which could not be read; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The exponential formula and its permutation form are the labelled-enumeration input of Flajolet and Sedgewick (2009) and of Stanley (1999), where the cycle-weighted form gives `∑ hₙ tⁿ = exp ∑ pₙ tⁿ/n` for symmetric functions (EC2 Proposition 7.7.4); rests on the README's 2.4 and References, and on Stanley EC1 Theorem 1.3.3 as read.

## Not verifiable

- Stanley EC2, Proposition 5.1.15 with (5.14)–(5.21), Proposition 5.1.3, Proposition 5.1.7 with (5.7)–(5.8) and Theorem 5.1.11 (1.3, 1.4, Scope), and Corollaries 5.1.8–5.1.9 and Proposition 7.7.4 (2.4): no legal copy of Volume 2 is among the texts held here. The statements were verified by computation; the numbers were not.
- The Wilf locators of the untouched text, as in the earlier reviews.

Automatic checks set aside as false positives: the name of the product rule in code font in 1.3 and 1.4 was read as a declaration of this roadmap, while the text cites it as SymbolicMethodAndCombinatorialClasses' own.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator the change adds points to Stanley's EC2 (Propositions 5.1.3, 5.1.7, 5.1.15, Theorem 5.1.11), whose text could not be read; the description says these numbers rest on the Axiom formalization's labels.
- **Licence.** The description says the roadmaps were written from Stanley's book and from the Axiom Math formalization (Apache-2.0); the six declarations this pull request adds to this folder's `Suggested.lean` were not compared with that repository.
