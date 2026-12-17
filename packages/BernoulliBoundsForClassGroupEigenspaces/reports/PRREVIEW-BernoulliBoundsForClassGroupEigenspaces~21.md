# Review of BernoulliBoundsForClassGroupEigenspaces (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BernoulliBoundsForClassGroupEigenspaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `2eed295`. It checked the proviso for forms with complex multiplication added to 14.1, the first Check and the Example of Layer 14, headline (4) of the overview, the supplier contract for KatoEulerSystems §7.9 and the module docstring, against KatoEulerSystems §§4.4, 7.2 and 7.9 on `main` and against Kato (2004), Theorem 14.2, p. 235. Accepted: there is no finding; 14.1 now assumes exactly what its supplier assumes for forms with complex multiplication, and the downstream instance is restricted to forms without it. There is one small correction and no format note, not blocking: a consumer's description of 14.1 is now broader than 14.1. One fact about Kato's own hypotheses is left for the human reviewers.

## C01 — UniformWildKernelBounds still describes 14.1 without the proviso for forms with complex multiplication

A reader of the consumer's contract would take 14.1 to assert the vanishing for every admissible pair, forms with complex multiplication included. In UniformWildKernelBounds, under "From BernoulliBoundsForClassGroupEigenspaces" (its README, line 4060), the gloss reads "§14.1: for a newform `f` of weight `k ≥ 2`, `(f, λ)` admissible over an abelian field `K′`, and `1 ≤ r ≤ k − 1` with `r ≠ k/2`: `H¹_f(K′, V_λ(f)(r)) = 0`". After this change 14.1 says that without further hypothesis only for `f` without complex multiplication. No result of UniformWildKernelBounds is affected: it applies 14.1 only where "`f` has no complex multiplication, because `W` is irreducible on every open subgroup of `G_K`" (its 4.3, line 2854).

The smallest repair is to append to that gloss "for `f` without complex multiplication, as used here (with complex multiplication, under the hypotheses of KatoEulerSystems §7.9)". The pull request already aligns other glosses of the family with the sections they cite, so it could go here or in a later pull request.

## Questions for the author

- Untouched text (12.1), carried from earlier reviews: when `p` divides `[E : F]`, which "`χ⁻¹`-part" of `H²(𝒪_{E′,S}, ℤ_p(n))` is meant, the part cut out by the idempotent of the prime-to-`p` subgroup or the invariants (coinvariants) of the whole group? I could not settle the case of a non-cyclic Sylow subgroup.

## Previous findings

- The previous review read this same head and raised no finding.
- Its C01 (the gloss of 14.1 in UniformWildKernelBounds) is not repaired: the head is unchanged and the gloss still reads as quoted above. It is C01 here.
- Its C02 (the order of this part and #3027) is settled by the description, which now states for this folder that no order is fixed and that whichever of the two merges second is rebased onto the first.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 14.1, the proviso for forms with complex multiplication, against KatoEulerSystems §7.9 | `f` without CM; `f = η(z)³η(7z)³` | Without CM: neither text adds a hypothesis. With CM: both assume §4.4's degree-two vanishing and §7.2's elliptic-unit bound and comparison for each CM twist | Agree clause by clause; KatoEulerSystems is unchanged by this pull request |
| 14.1, "no such hypothesis enters" without CM | twist `f_ψ`, `ψ` a character of `Gal(K/ℚ)` | If `f_ψ ⊗ φ = f_ψ` then `a_q(f)ψ(q)(φ(q) − 1) = 0` for almost all `q`, so `f ⊗ φ = f` | True: the reduction to `ℚ` meets no CM twist |
| 14.1 against Kato 2004, Theorem 14.2 (1) | the source's hypotheses | Kato: `K` abelian, `1 ≤ r ≤ k − 1`, `r ≠ k/2`, every `λ`, every stable lattice, `Sel(K, T)` finite; CM case completed in his §15 | 14.1 is narrower (admissible; CM proviso), as §7.9 is; human bullet |
| A CM form of the shape of the first Check | `η(z)³η(7z)³`, `e = 1`, `K = ℚ(√−7)` | `q − 3q² + 5q⁴ + …`; `a₃ = 0` (3 inert); `a₄ = a₂² − χ(2)·2² = 9 − 4 = 5` | Weight 3, nebentypus `(−7/·)`, CM; admissible by definition; the new wording "without complex multiplication" excludes it |
| First Check and Example of Layer 14 | `e = 1, 2` | `1 ≤ 1 ≤ 2`, `1 ≠ 3/2`; `1 ≤ 2 ≤ 4`, `2 ≠ 5/2`; Shapiro: `H¹_f(K, V) = H¹_f(ℚ, V) ⊕ H¹_f(ℚ, V ⊗ η_K)` | True |
| Route of 14.1 (untouched, relied on) | `Sel(K, T)` finite of order `M` | image of the `ℚ_p`-space `H¹_f(K, V)` is divisible, so killed by `M` only if zero; kernel is a lattice mod torsion, so `H¹_f(K, V) = 0` | Holds |
| Headline (4), module docstring, supplier contract | against 14.1 and §7.9 | each carries "for `f` with complex multiplication under the hypotheses stated in 14.1" (resp. "stated there") | Agree |
| Headline (2), `log_log_card_torsion_groupHomology_GL_le` (unchanged) | `L = ℚ`, `N = 1`, `m = 0` | `H₀ = ℤ`, torsion of order 1, `log log 1 = log 0 = 0` in Lean; right side `c₂ · log 2 ≥ 0` | Holds; elaborated type unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | KatoEulerSystems §7.9 | yes (`main`, line 2900) | yes | finiteness of `Sel(K, T)` for admissible `(f, λ)`, `1 ≤ r ≤ k − 1`, `r ≠ k/2`; its CM hypotheses are those 14.1 repeats |
| 14.1 | KatoEulerSystems §4.4 (through §7.9) | yes (line 1664) | yes | the CM case assumes vanishing of `H²(T)[1/p]` |
| 14.1 | KatoEulerSystems §7.2 (through §7.9) | yes (line 2632) | yes | the CM case assumes the degree-two vanishing of §4.4 and the elliptic-unit bound |
| 14.1 | SelmerIwasawaCohomology §4.9 | yes (line 2444) | yes | the Bloch–Kato local condition; citation unchanged |

- Source locators checked against the text: 2 in Kato 2004 (Numdam): Theorem 14.2 on printed p. 235 (Kato2004 line 4590), the definition of `Sel(K, T)` in 14.1, pp. 234–235 (lines 4566–4588); the statement that the CM case is completed in §15 at line 4562. Of the seeded sample only 14.1 lies in the change.
- Cross-roadmap citations resolved at this head: the 4 of the table, and UniformWildKernelBounds lines 2853–2855 and 4060, the only roadmap citing 14.1.
- Elaboration of `Suggested.lean`: one warning, the `sorry` at line 79. The change touches only the module docstring.
- Dependency check: `depcheck: 39 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` gets no remark.
- Changes outside the folders the pull request names as its own: none. Removed or renumbered ids: none.
- Pull request text: its line on 14.1 and "No section is added, renumbered or relabelled" agree with the head.
- Downstream use: UniformWildKernelBounds 4.3 (iii), vanishing of `H¹_f(ℚ, V_λ(f)(e))` and `H¹_f(ℚ, V_λ(f ⊗ η_K)(e))`, 6 clauses: newform of weight `2e + 1` → UniformWildKernelBounds 4.3; no complex multiplication → its 4.1; admissibility over `K` → 13.1 with KatoEulerSystems §4.1; `1 ≤ e ≤ 2e`, `e ≠ (2e+1)/2` → arithmetic; finiteness of `Sel(K, T)` → KatoEulerSystems §7.9 (1); Bloch–Kato conditions → SelmerIwasawaCohomology §4.9.

Overlap check: read UniformWildKernelBounds, HeckeIdealsAndTaylorWilesRelations, SelmerLengthBoundsAndLocalLifting (scope sections) and KatoEulerSystems §7.9; the change adds no object; the vanishing of `H¹_f(K, V_λ(f)(r))` is owned here (14.1), the finiteness of `Sel(K, T)` by KatoEulerSystems §7.9; nothing shared.

Source independence: changed passages only; 7 passages (the two new sentences of 14.1, the Check, the Example, headline (4), the contract, the docstring) compared with 1 source (Kato 2004, opening of §14 and Theorem 14.2), none shared; largest share [FormalProof], a Lean repository the changed passages do not cite; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 9 continues Soulé's perfect-form bounds for torsion in K-theory of rings of integers (Soulé 1999; Bayer-Fluckiger, Emery, Houriet 2014); Layer 14 deduces vanishing of Bloch–Kato groups from Kato's finiteness of Selmer groups of modular forms (Kato 2004, Theorem 14.2). Basis: the README and Kato's text.

## Not verifiable

- The [FormalProof] declarations named in the untouched part of 14.1 were not opened; the change does not touch them.

## Source issues

- none

## For the human reviewers

- Kato 2004, Theorem 14.2 (p. 235) assumes neither admissibility nor anything extra for forms with complex multiplication (that case is completed in his §15); 14.1 assumes both, following KatoEulerSystems §7.9.
- Not tested: [FormalProof], the source with the largest share of locators, was not compared; the changed passages cite none of it.
