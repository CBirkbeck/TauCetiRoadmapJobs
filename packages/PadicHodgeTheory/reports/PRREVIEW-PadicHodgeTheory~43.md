# Review of PadicHodgeTheory (pull request #6712 at 774c744)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `4600424`. The change adds §3.8, which proves that the global semistable, potentially semistable and geometric conditions are stable under direct sums, tensor products, duals and subquotients, that geometricity is preserved and detected by finite restriction, and that one faithful test representation is enough for group-valued representations. It also updates four supplier and scope sentences. The statements and the three Checks hold on every instance computed. Each citation to ArithmeticGaloisRepresentations §§1.5, 2.2, 2.10 and 5.13a and to ReductiveGroups Layer 1 states what §3.8 uses, and Milne's Corollary 4.13 and Theorem 4.14 (pp. 88–89) support the faithful-test route as written. There is no finding. There are three small corrections: a citation in §3.8 that omits §5.13a, a title that calls §3.8 a definition section, and one untouched sentence of §4.4. There is one format note, and nothing is left for a human beyond the final approval.

## C01 — In §3.8 the descent clause for `E = ℚ̄_ℓ` cites ArithmeticGaloisRepresentations §2.10, which states it only for the semistable conditions

In the last sentence of §3.8 (line 721), "for `E = ℚ̄_ℓ` the conditions are read on a descent to a finite coefficient field (ArithmeticGaloisRepresentations §§1.5 and 2.10)" also covers the de Rham condition inside geometricity. At this head, §2.10 states agreement with descents only for *IsSemistableAt*, *IsSemistable* and *IsPotentiallySemistable* (its line 2320). For *IsGeometric*, the result that gives it is §5.13a's invariance under coefficient extension along `E ⊆ E′` (its line 3822), so a reader proving the geometric half over `ℚ̄_ℓ` finds nothing in §2.10. Citing "§§1.5, 2.10 and 5.13a" there would fix it.

## C02 — The title and description call all seven sections definition sections, but PadicHodgeTheory §3.8 defines nothing

The title "seven definition sections" and the description's "Adds seven definition sections on Galois representations of number fields" count §3.8 among them. §3.8 takes its predicates from ArithmeticGaloisRepresentations §§2.10 and 5.13a and proves closure and restriction theorems. It adds a section of theorems to a roadmap already on `main`. Either "six definition sections and one section of stability theorems" or just "seven sections" would describe the change.

## C03 — Untouched text: §4.4, line 852, "those of §6.1" points at this roadmap's own §6.1

In §4.4, "finite coefficient and unramified base changes are those of §6.1" sends the reader to this README's §6.1, the rational Fontaine–Laffaille comparison (line 1087). The base changes meant are PhiGammaModulesAndIwasawaCohomology §6.1, "Unramified base and coefficient change". The previous review of this roadmap raised the same point. "are those of PhiGammaModulesAndIwasawaCohomology §6.1" would read correctly. This belongs in a separate pull request.

## N01 — The References entry for Milne, *Algebraic Groups* (2017), line 1655, names only Proposition 3.50

§3.8 now also cites Corollary 4.13 and Theorem 4.14 (pp. 88–89). Adding them to the entry would keep the list in step with the text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8: semistability at `v ∤ ℓ` stable under ⊕, ⊗, dual, subquotient | `u = 1+n`, `n² = 0`, `dim 2`; `u⊗u`; `(u⁻¹)ᵀ` | `u⊗u − 1 = n⊗1+1⊗n+n⊗n`, cube `0 ≤ dim 4`; `(u⁻¹)ᵀ = 1−nᵀ` unipotent; restriction to a stable line: `1` | holds | none |
| §3.8: at `v ∣ ℓ`, E-linear operations | `[E:ℚ_ℓ] = 2`, `V, W` of E-dimension 1 | `V⊗_{ℚ_ℓ}W` has ℚ_ℓ-dim 4 and surjects onto `V⊗_E W`, dim 2; `Hom_E(V,E) ≅ Hom_{ℚ_ℓ}(V,ℚ_ℓ)` by `Tr`, both dim 2 | holds (BC Thm 5.2.1(2)–(3)) | none |
| §3.8: potential semistability under ⊗ | `η₁` of `ℚ(i)/ℚ`, `η₂` of `ℚ(√−3)/ℚ` | `η₁η₂` is the character of `ℚ(√3)/ℚ`; trivial, hence semistable, on `G_{ℚ(i,√−3)}` | holds | none |
| §3.8: geometricity under ⊕, ⊗, dual, subquotient | `χ_ℓ ⊗ η₁`; `⟨χ_ℓ⟩^s ⊕ 1` | `Ram ⊆ {2, ℓ}`, de Rham at `ℓ`; the second has a non-de Rham summand, so it is not geometric, as closure under subquotients requires | holds | none |
| §3.8: restriction preserves and detects geometricity | `η₁`, `F′ = ℚ(i)`; `⟨χ_ℓ⟩^s`, `F′ = ℚ(i)` | `Ram η₁ = {2} ⊆ ram(F′/ℚ)`; `η₁∣ = 1`; `⟨χ_ℓ⟩^s∣` still not de Rham (BC Prop 6.3.8) | holds | none |
| §3.8: one faithful `r` suffices | `G = 𝔾_m`, `r = id`; trivial `G`, `r = 0`; `G = GL₂`, `r = det` | `z^k = χ^{⊗k}` or `(χ^∨)^{⊗−k}`; trivial G: every W trivial, `O(GL₀) = E`; `det` fails (Check 1) | holds; faithfulness needed | none |
| §3.8: route via Milne Thm 4.14 | `det^{−e}·E[x_ij]_{≤d}` under `x ↦ xg` | `det(xg)^{−e} = det(x)^{−e}det(g)^{−e}`, degree kept; linear forms are `n` copies of `V_r`; `det⁻¹ ⊂ (V_r^∨)^{⊗n}` | agrees with Milne pp. 88–89 | none |
| §3.8: descent for `E = ℚ̄_ℓ` | AGR §2.10 and §5.13a at this head | §2.10 covers only the semistable predicates; §5.13a gives the coefficient-extension invariance of *IsGeometric* | citation incomplete | C01 |
| Check 1 | odd `ℓ`, `s ∈ ℤ_ℓ∖ℤ`, `ρ = ⟨χ⟩^s ⊕ ⟨χ⟩^{−s}` | `det∘ρ = 1`; `⟨χ⟩^sχ^j = ω^j⟨χ⟩^{s+j}`, `s+j ≠ 0`, infinite on inertia, `C(·)^G = 0` | true | none |
| Check 2 | `η₁`, odd `ℓ`, `σ ∈ I_2` with `η₁(σ) = −1` | `(−1 − 1)¹ = −2 ≠ 0`, not unipotent; `η₁∣G_{ℚ(i)} = 1`; finite image, so geometric | true | none |
| Check 3 | `η₁ ⊗ η₁` | `η₁² = 1`, semistable; `η₁` is not | true | none |
| Layer 3 Dependencies, Scope, From ReductiveGroups, From AGR (lines 737, 1540, 1617, 1633) | against §3.8 and the cited sections | each names exactly §3.8's inputs; Scope's clause matches §3.8's statements | true | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged against `main`; one `sorry` warning (line 70), no error | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §1.5 | yes, on `main` (line 535) | yes: finitely many objects and maps descend to one finite `E` | — |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §2.2 | yes, on `main` (line 1521) | yes: `Ram(ρ⊗ρ′) ⊆ Ram ρ ∪ Ram ρ′`, `Ram(ρ^∨) ⊆ Ram ρ`, quotients; `I_L = I_K ∩ G_L`, `= I_K` if unramified | — |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §2.10 | yes, added by this pull request (line 2304) | yes: the two predicates, restriction preserves semistability, `ℚ̄_ℓ` agrees with descents | — |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §5.13a | yes, added by this pull request (line 3810) | yes: *IsGeometric*, linear and `G`-valued (every `r`), coefficient-extension invariance | needed also for the `ℚ̄_ℓ` clause (C01) |
| §3.8 (line 721) | ReductiveGroups Layer 1 | yes, on `main` (lines 1398–1465) | yes: regular representation as the comodule `O(G)`; faithful ⇔ closed immersion ⇔ `ρ*` surjective | `W ⊂ O(G)^{dim W}` is Milne Cor 4.13, cited inline |
| Layer 3 Dependencies (line 737) | ArithmeticGaloisRepresentations §§1.5, 2.2, 2.10, 5.13a; ReductiveGroups Layer 1 | yes | yes, as above | — |
| From ReductiveGroups (line 1617) | ReductiveGroups Layer 1 | yes | yes | — |
| From ArithmeticGaloisRepresentations (line 1633) | its §§1.5, 2.2, 2.10, 5.13a | yes | yes; §5.13a defers the geometric restriction statement to §3.8, as the sentence's last clause says | — |

- Source locators checked: 4. Milne 2017 (author's copy, the published numbering), Corollary 4.13 and Theorem 4.14 with proof, printed pp. 88–89 (`milne` lines 3948–4009); BC Theorem 5.2.1, statement on printed p. 68 (`BC` lines 2836–2853, proof to p. 70); BC Proposition 6.3.8, printed p. 80 (`BC` lines 3339–3349).
- Seeded sample: none of the fifteen targets lies in changed text. §3.1 is the one §3.8 rests on: its BC Theorem 5.2.1 gives closure under subobjects, quotients, tensor products and duals, as §3.8 uses. §3.3's finite-extension clause is BC Prop 6.3.8. The other fourteen lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved: the 8 rows above, ArithmeticGaloisRepresentations at this head and ReductiveGroups on `main` (`8cfa2e6`). Elaboration of `Suggested.lean`: one `sorry` warning and no error.
- Duplication: no roadmap on `main`, none of the 39 listed open pull requests, and neither FiniteFlatGroupsAndIntegralPadicHodgeTheory at #5417, #6292, #6636 and #6719 nor PhiGammaModulesAndIwasawaCohomology at #3027 states the stability of global semistable or geometric representations. FiniteFlatGroupsAndIntegralPadicHodgeTheory's `IsSemistable` is the local predicate.
- The record: the merge-base README and this head have the same 10 layers. No heading, layer or item is removed or retitled, and `Suggested.lean` is unchanged. #4629 adds §4.7 and no §3.8, so the ids do not collide. #6292 carries this README byte-identically, as the description says. The merge-order block states the rebase rule for #4629 and #4856, which conflict textually.
- Dependency check: `depcheck: 37 roadmaps, 164 edges, 0 problem(s)`, with no UPWARD or CYCLE line. ArithmeticGaloisRepresentations (position 63) comes before this roadmap (134), and all of them are on `main`.
- Automatic checks: all passed. The bare `import Mathlib` note is about form and raises no remark. The headline list and the docstring's list of statements that cannot be written in Lean yet are unchanged. §3.8 is not a headline and adds no Lean name, so the one-tactic probe was not rerun. The downstream-use check does not apply to a review of a change.
- Previous review (of #6704 on this roadmap): no finding. Its one small correction, on §4.4 now at line 852, is still in untouched text and is C03.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory (on `main` and at #5417, #6292, #6636, #6719), PhiGammaModulesAndIwasawaCohomology (on `main` and at #3027), CohomologyComparisons. The objects the change touches are the global semistable and geometric predicates and their stability. The predicates are owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a and the stability by this roadmap's §3.8. None of the three roadmaps shares them.

Source independence: changed passages only. 7 changed passages (the §3.8 statement, its three Checks, and the Dependencies, Scope and two supplier sentences) were compared with 2 sources (Milne 2017 pp. 88–89; BC p. 68 and p. 80). The longest shared run is four words ("every finite-dimensional representation of"), which the mathematics forces; the route is the standard proof in the roadmap's own words. The largest share of locators is BC, about 67 of roughly 260 by an approximate count by key, unchanged by the diff. Contents were not compared, because the diff adds, removes or reorders no layer.

Research link: the headlines are the de Rham comparison with coefficients (Scholze 2013), the crystalline and semistable comparisons for proper models, and the crystalline good-reduction criterion. §3.8 adds the closure properties of geometric representations in the sense of Fontaine–Mazur, as used by Khare–Wintenberger 2009 (I), §5.1. This rests on the README's summary and references and on ArithmeticGaloisRepresentations §5.13a.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
