# Review of ExponentialFormulaAndLabelledStructures (pull request #6060 at ee30c80)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 107 changed lines since `d091f12`. The new section 2.4 and the relabelling lemma of 1.2 are mathematically sound: the orbit decomposition, the compositional form, the exponential form and every Check were recomputed by brute force for `n ≤ 6` with random weights and agree with the README and with `Suggested.lean`, which elaborates with `sorry` as its only warning. One finding blocks: 2.4 makes SymbolicMethodAndCombinatorialClasses a supplier, while that roadmap is on `main` as a consumer of this one, so the two now supply each other. There are seven small corrections (two of them on untouched text) and two format notes, none blocking; Stanley's EC2 could not be read, which is left to the human reviewers.

## R01 (P2) — Section 2.4 takes SymbolicMethodAndCombinatorialClasses §4.5 as a supplier, and that roadmap is built on this one's 1.1, so the two roadmaps now supply each other

A roadmap has one direction of supply. On `main`, SymbolicMethodAndCombinatorialClasses lists this roadmap under `### From ExponentialFormulaAndLabelledStructures` ("1.1, the exponential formula … Used in 4.1, 4.3, 4.4, 4.5"), copies `egf` and `blockProductSum` from it, and its §4.5 has the line `*Needs:* ExponentialFormulaAndLabelledStructures 1.1`. This head adds the reverse edge in three places: the `*Needs:*` line of 2.4 (line 322), the Dependencies of Layer 2 (line 347) and the new `### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses` (line 659). The chain is 2.4 → SymbolicMethodAndCombinatorialClasses §4.5 → 1.1, so whichever roadmap is implemented first waits on the other; the direction check passes only because both roadmaps are on `main` and neither is in the merge order.

The edge is not needed. §4.5 itself is a two-line corollary of the `k`-block statement of 1.1, and the same two lines prove the compositional form here: with `c(0) = 0`, `c(m) = (m − 1)! f(m)`, the partitions with `k` blocks contribute `n! [Xⁿ] L_f^k / k!` by 1.1; multiply by `g(k)`, sum over `k ≤ n`, and read the result as `n! [Xⁿ] (egf g).subst L_f` by `PowerSeries.coeff_subst'`. The smallest repair is to write that in the route of 2.4 in place of the appeal to §4.5 and to remove SymbolicMethodAndCombinatorialClasses from the `*Needs:*` line, the Layer 2 Dependencies and the supplier contracts (a sentence in Scope may still say that the set-partition form of the compositional formula is owned there). The alternative is to move the compositional form (`permSum`, `permSum_congr`, `egf_permSum`) to SymbolicMethodAndCombinatorialClasses as a new unit after its 4.5, keeping here the orbit decomposition and the exponential form, which need only 1.1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | SymbolicMethodAndCombinatorialClasses §4.5 | yes, on `main` (unchanged by this pull request) | yes: for inner weights vanishing at `0`, `egf h = (egf f).subst (egf g)` over a commutative `ℚ`-algebra, any value of the outer weight at `0` | §4.5 needs this roadmap's 1.1: mutual supply, R01 |

## C01 — The description does not say that this roadmap gains a supplier

A reader of the description learns that 2.4 is added and "reuses its route", but not that the roadmap now depends on SymbolicMethodAndCombinatorialClasses §4.5, a roadmap that consumes it; SymbolicMethodAndCombinatorialClasses appears only under "Builds on", for the new roadmap. If the edge stays in any form, add to the paragraph on this roadmap: "§2.4 cites SymbolicMethodAndCombinatorialClasses §4.5 (the compositional formula)". The sentence "Suggested forms are added and still elaborate" is true of 2.4; the relabelling lemma of §1.2 has no form in `Suggested.lean` (N01).

## C02 — The scope still says Pólya's cycle index is not treated, and does not name SymmetricFunctions §4.7, which owns the cycle index of a permutation group

The change adds "Stanley's cycle indicator of `S_n`" to the owned list (line 578) while the untouched list below it keeps "Not treated: unlabelled enumeration and Pólya's cycle index" (line 602), so a reader cannot tell which holds. On `main`, SymmetricFunctions §4.7 defines the cycle index `Z_G` of a subgroup `G` of `Equiv.Perm (Fin n)` as a symmetric function and proves `|G| · Z_G = Σ_(g ∈ G) p_(cyc(g))` with `cyc(g) = Equiv.Perm.partition g`; under `t_i ↦ p_i` the polynomial `Z_n` of 2.4 is its case `G = S_n`. One clause would settle it: the cycle index of a general permutation group and Pólya's theorem are owned by SymmetricFunctions §4.7; 2.4 owns only the generating function of the polynomials `Z_n` of the full symmetric group, as an instance of the exponential form.

## C03 — Section 2.4 cites Stanley's EC1 and EC2, and the References list neither

The locators "Stanley EC2, Corollaries 5.1.8 and 5.1.9", "Stanley EC1, Theorem 1.3.3" and "Stanley EC2, Proposition 7.7.4" (lines 312–315) point at books the References section does not contain, so the edition and the place the numbering comes from are not given. Add the two entries with the locators cited (EC1, second edition, 2012, Theorem 1.3.3 with (1.25)–(1.26); EC2, 1999, Corollaries 5.1.8–5.1.9 and Proposition 7.7.4).

## C04 — The module docstring of `Suggested.lean` still speaks of "the three definitions they need"

The file now has five definitions (`egf`, `blockProductSum`, `permSum`, `cycleSeries`, `ComponentClosedGraphClass`), and the docstring's list names only the first two and the graph class. Change "three" and add the permutation sum and the series `L_f` to the list.

## C05 — The number of cycles `ℓ(σ)` of 2.4 is Tau Ceti's `TauCeti.orbitCount`, and the first Check is the counting form of StirlingLahAndBellNumbers 3.1; the text names neither

2.4 defines `ℓ(σ)` as the number of parts of `Equiv.Perm.partition σ`, and the supplier contracts say of Tau Ceti that "Nothing is used". The pinned Tau Ceti has `TauCeti.orbitCount` (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`) with `Equiv.Perm.orbitCount_eq_card_parts_partition : orbitCount σ = σ.partition.parts.card`, and StirlingLahAndBellNumbers 3.1 states `∑_σ y^(c(σ)) = y^(n↑)` on that carrier, which is the first Check of 2.4. So two roadmaps on `main` would state the same statistic on two carriers with no visible bridge. A sentence in 2.4 naming the comparison lemma, and a clause in Scope that the count by number of cycles is StirlingLahAndBellNumbers 3.1 (a boundary, not a supplier: that roadmap consumes this one), would do.

## C06 — Untouched text: README, References, the Flajolet–Sedgewick entry still ends with "Chapter III, p. 204", which no statement uses

No layer, Check or docstring cites that page; the count by number of components in 3.1 is attributed to Theorem II.1. Removing "; Chapter III, p. 204" is for a separate pull request.

## C07 — Untouched text: README 3.1, the first condition of a class closed under components follows from the second

If `φ : G ≃g H`, the components of `H` are the images of those of `G` and `H.induce (φ C)` is isomorphic to `G.induce C`, so the component condition for `G` and for `H` is the same statement; invariance under isomorphism is a consequence. A sentence saying so, with the field kept for convenience, would be accurate; for a separate pull request.

## N01 — `sum_finpartition_eq_blockProductSum` is in code font in 1.2 and is declared nowhere

A reader who searches `Suggested.lean` for the relabelling lemma (line 133) finds nothing and cannot tell a proposed name from a declared one. Either state it in the Lean file (it is statable: a sum over `Finpartition s` for a finset `s`, depending only on `#s`) or write the name in prose.

## N02 — The docstrings of `egf_permSum` and `egf_sum_prod_cycleWeight` give only a source locator

"2.4 Stanley EC2, Corollary 5.1.8." does not say what is proved; one clause of mathematics each (the series of `P_{f,g}` is `(egf g)` composed with `L_f`; the cycle-weighted sum has series `exp L_t`) would match the other docstrings of the file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 `card_perm_orbit_eq` | every set partition of `Fin n`, `n = 0…5` (1, 1, 2, 5, 15, 52 partitions); `α` empty | permutations with that orbit partition = `∏ (#B − 1)!` in every case; empty type: 1 = empty product 1; `01\|2`: 1; one block of 3: 2 | holds | none |
| 2.4 `permSum`, `cycleSeries` (definitions) | `f ≡ 1`, `g(k) = 2ᵏ` on `Fin 3` in Lean (`decide`); `cycleType` in place of `partition` | 24 = 2·3·4; with `cycleType` the identity would get `g(0)`, not `g(3)`; `Equiv.Perm.partition` read at the pin: `cycleType + replicate (card − #support) 1` | the definition is the intended object | none |
| 2.4 `permSum_congr` | `simp [permSum, h]` probe | does not close; statement follows from transport along `α ≃ β` | holds, not padding | none |
| 2.4 `egf_permSum` | three random integer `f, g` with `g(0) ∈ {0, 3, −3}`, coefficients `n = 0…6` | `P_{f,g}(Fin n)/n! = [Xⁿ] ∑ₖ g(k) L_f^k/k!` in all 21 cells; `n = 0`: `g(0)` on both sides; `n = 3` values 18, −18, 72 | holds with no condition on `g(0)` | none |
| 2.4 `egf_sum_prod_cycleWeight` | same random `t`, `n = 0…6`; `t ≡ 1`; `t = [m ≤ 2]` (also in Lean on `Fin 3`: 4) | equal coefficientwise; `n!`; involutions `1, 1, 2, 4, 10, 26` | holds | none |
| 2.4 cycle indicator | `Z_2`, `Z_3` from `exp(t₁X + t₂X²/2 + t₃X³/3)` | `X²`: `t₁²/2 + t₂/2`; `X³`: `t₁³/6 + t₁t₂/2 + t₃/3` = `(t₁³ + 3t₁t₂ + 2t₃)/6` | Check true; agrees with EC1 (1.25)–(1.26) | C02 (owner of `Z_G`) |
| 2.4 Check `∑ s^ℓ(σ)` | `n = 3` symbolic; `n = 4`, `s = 2` | `s(s+1)(s+2) = s³ + 3s² + 2s`; 120 = 2·3·4·5 | Check true | C05 |
| 2.4 Check `⊤` on `Fin 3` | Mathlib `OrderTop (Finpartition a)` at the pin; `decide` | `⊤` is the one-block partition (`indiscrete`), 1 part | Check true | none |
| 1.2 relabelling lemma | statement read against step 1 of the route and `permSum_congr` | sum over partitions of `s` of `g(#P) ∏ c(#B)` is transported by `s ≃ Fin n`, block sizes and number of blocks preserved; `g ≡ 1`: `blockProductSum c n` | holds | N01 |
| 2.4 `*Needs:*` SymbolicMethodAndCombinatorialClasses §4.5 | both READMEs' supplier contracts read on `main` and at this head | §4.5 `*Needs:*` this roadmap's 1.1; this head's 2.4 needs §4.5 | mutual supply | R01 |

- Source locators checked against the text: 1 (Stanley EC1, Theorem 1.3.3 with the definition (1.25) of `Z_n`, in the author's version of the second edition; `StanleyEC1` lines 1536–1556); the Flajolet–Sedgewick locators are untouched.
- Library declarations opened at the pin: `Equiv.Perm.partition` and `parts_partition` (`Mathlib/GroupTheory/Perm/Cycle/Type.lean`), `Equiv.Perm.card_of_cycleType_singleton` (`Mathlib/GroupTheory/Perm/Centralizer.lean`), `OrderTop (Finpartition a)` and `Finpartition.indiscrete` (`Mathlib/Order/Partition/Finpartition.lean`), `TauCeti.orbitCount` and `Equiv.Perm.orbitCount_eq_card_parts_partition` (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`).
- Cross-roadmap citations resolved: 1 new (SymbolicMethodAndCombinatorialClasses §4.5, on `main`); the citations of 2.4 from PermutationStatistics (Scope) resolve at this head.
- Record against the merge base: 3 layers, none removed, retitled or renumbered; no item removed; 6 Lean declarations added, none removed or restated.
- Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`, no UPWARD or CYCLE line; the mutual supply of R01 was found by reading the two supplier contracts. No change outside the three folders of the pull request.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else. The file has no section variables; the 6 new elaborated types were compared with 2.4 and agree (`CommRing` for `permSum` and `permSum_congr`, `Algebra ℚ R` added where a series enters).
- One-tactic probes on a copy (`simp`, `simp` with the definitions unfolded) on the four new theorems: none closes.
- Downstream use: cycle-weighted permutation series (Stanley EC2 Proposition 7.7.4, per the README), 4 clauses: weights in a commutative `ℚ`-algebra → `R` of Conventions; cycle lengths with fixed points → Mathlib `Equiv.Perm.partition`; `L_t` → `cycleSeries`; `exp L_t` → `(PowerSeries.exp R).subst`.

Overlap check: read RandomMappingsAndFunctionalGraphs, SymbolicMethodAndCombinatorialClasses, BellPolynomialsAndRiordanArrays, StirlingLahAndBellNumbers, FormalLagrangeInversion, and SymmetricFunctions §4.7. The compositional formula over set partitions: owner SymbolicMethodAndCombinatorialClasses §4.5 (R01). The cycle index of a permutation group: owner SymmetricFunctions §4.7 (C02). Permutations counted by number of cycles: owner StirlingLahAndBellNumbers 3.1, here only a Check (C05). Nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (StanleyEC1: the definition of `Z_n`, Theorem 1.3.3, its proof against the route of 2.4, Proposition 1.3.2 against the orbit decomposition, the displayed `Z_2`, `Z_3`), none shared beyond formulas the mathematics forces; the change adds 4 locators, all to Stanley (EC1 1, EC2 3), and EC2 could not be read; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The exponential formula and its permutation form are the labelled-enumeration input of Flajolet and Sedgewick (2009) and of Stanley (1999), where the cycle-weighted form gives `∑ hₙ tⁿ = exp ∑ pₙ tⁿ/n` for symmetric functions (EC2 Proposition 7.7.4); rests on the README's 2.4 and References, and on Stanley EC1 Theorem 1.3.3 as read.

## Not verifiable

- Stanley EC2, Corollaries 5.1.8 and 5.1.9 and Proposition 7.7.4 (cited in 2.4): no legal copy of Volume 2 was found in the texts held here; the statements of 2.4 were verified by computation, the numbers and the remark that 7.7.4 takes weights in a ring of symmetric functions were not.
- The Wilf locators of the untouched text, as in the earlier review of this roadmap.

Earlier review: it was written for another pull request of this roadmap and found no finding; its two small corrections (the stray page in the References, the redundant first condition of 3.1) are not repaired and lie in untouched text: C06 and C07.

## Source issues

- none

## For the human reviewers

- **Not tested.** Three of the four locators the change adds point to Stanley's EC2 (Corollaries 5.1.8, 5.1.9, Proposition 7.7.4), whose text could not be read; wording was compared with EC1 only.
- **Licence.** The pull request's description says the roadmaps were written from Stanley's book and from the Axiom Math formalization (Apache-2.0); the six declarations added to this folder's `Suggested.lean` were not compared with that repository.
