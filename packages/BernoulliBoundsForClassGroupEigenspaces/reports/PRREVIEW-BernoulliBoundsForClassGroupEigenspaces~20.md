# Review of BernoulliBoundsForClassGroupEigenspaces (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BernoulliBoundsForClassGroupEigenspaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `2eed295`. It checked the CM proviso added to 14.1, the first Check and the Example of Layer 14, headline (4) of the overview, the supplier contract for KatoEulerSystems §7.9 and the module docstring, against KatoEulerSystems §§4.4, 7.2 and 7.9 on `main` and against Kato (2004), Theorem 14.2, p. 235. Accepted: there is no finding. 14.1 now asks for exactly the hypotheses that its only supplier makes for forms with complex multiplication, and the instance used downstream is correctly restricted to forms without it. There are two small corrections and no format notes, none of them blocking: a consumer's description of 14.1 that is now too broad, and the merge order with #3027. One fact about Kato's own hypotheses is left for the human reviewers.

## C01 — UniformWildKernelBounds still describes 14.1 without the proviso for forms with complex multiplication

A reader of the consumer's contract would take 14.1 to hold for every admissible pair, CM forms included. UniformWildKernelBounds keeps a supplier contract under "From BernoulliBoundsForClassGroupEigenspaces" (its README, line 4060). It still reads "§14.1: for a newform `f` of weight `k ≥ 2`, `(f, λ)` admissible over an abelian field `K′`, and `1 ≤ r ≤ k − 1` with `r ≠ k/2`: `H¹_f(K′, V_λ(f)(r)) = 0`". Since this change, 14.1 makes that claim unconditionally only for forms without complex multiplication. No stated result of UniformWildKernelBounds changes, because it applies 14.1 only to a form without complex multiplication (its line 2854: `W` is irreducible on every open subgroup of `G_K`).

The smallest repair is to append to that gloss "for `f` without complex multiplication, as used here (with complex multiplication, under the hypotheses of KatoEulerSystems §7.9)". This pull request already brings other glosses in the family into line with their cited sections, so the repair could go here or in a later pull request.

## C02 — The description does not say in which order this part and #3027 merge

#3027 changes this README too, and the two heads conflict in it: #3027 carries the same 14.1 text and also adds lines next to it. The description says only that #3027 "stays open and is unchanged". One sentence would settle it, for example: "This part merges first; #3027 is then rebased on it, which removes its copy of these corrections."

## Questions for the author

- This concerns untouched text and is carried unanswered from earlier reviews. In 12.1, when `p` divides `[E : F]`, which "`χ⁻¹`-part" of `H²(𝒪_{E′,S}, ℤ_p(n))` is meant? Take `F = ℚ`, `p = 5`, `E = ℚ(ζ₁₁)^+`, `n = 2`, `χ = 1` and `S = {5, 11, ∞}`. An earlier review computed `v₅ = 1` from the formula, `v₅ = 2` for the part cut out by the idempotent of the prime-to-5 subgroup, and `v₅ = 1` for the invariants or coinvariants of all of `Gal(E′/ℚ)`. The case of a non-cyclic Sylow subgroup could not be settled.

## Previous findings

- The previous review, of #3027 at 7a67de5, raised no finding.
- Its C01 is repaired: the first Check now reads "`f` without complex multiplication, of odd weight `k = 2e + 1` …, `(f, λ)` admissible over `K`", and the Example of Layer 14 reads "For `f` without complex multiplication, …".
- Its C02 was about #3027's description, which did not name this roadmap. This pull request's description names the correction to 14.1, which is this folder's only change.
- Its N01 was about the locator for Koecher (1960) in 9.3. That text comes from #3027 and is not in this head.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 14.1, the new proviso for forms with complex multiplication, against KatoEulerSystems §7.9 | `f` without complex multiplication; `f = η(z)³η(7z)³` | Without complex multiplication: no extra hypothesis in either text. With it: both require §4.4's degree-two vanishing and §7.2's elliptic-unit bound and comparison | Agrees clause by clause. KatoEulerSystems is identical on `main` and at this head |
| 14.1: "no such hypothesis enters" for a form without complex multiplication | twist `f_ψ`, `ψ` a character of `Gal(K/ℚ)` | If `f_ψ` had complex multiplication by `φ`, then `a_q(f)ψ(q)(φ(q) − 1) = 0` for almost all `q`, so `f` would have it too | True: the reduction to `ℚ` meets no twist with complex multiplication |
| 14.1 against Kato 2004, Theorem 14.2 (p. 235) | the source's hypotheses | Kato: any `λ`, `1 ≤ r ≤ k − 1`, `r ≠ k/2`, no admissibility; the CM case is finished in §15. 14.1: admissible, plus the CM proviso | 14.1 is narrower than the source, as its supplier §7.9 is (human bullet) |
| The test form with complex multiplication | `η(z)³η(7z)³` | Expansion `q − 3q² + 5q⁴ − 7q⁷ + …`. `a₃ = a₅ = 0`, with 3 and 5 inert in `ℚ(√−7)`. `a₄ = a₂² − χ(2)·4 = 9 − 4 = 5` | Weight 3, nebentypus `(−7/·)`, complex multiplication by `ℚ(√−7)`. The new wording of the Check excludes it |
| First Check and Example of 14.1 | `e = 1, 2` | `1 ≤ 1 ≤ 2`, `1 ≠ 3/2`; `1 ≤ 2 ≤ 4`, `2 ≠ 5/2`. By Shapiro, `H¹_f(K, V) = H¹_f(ℚ, V) ⊕ H¹_f(ℚ, V ⊗ η_K)` | True. "For `p` odd" is not needed with `ℚ_p` coefficients, and is harmless |
| Headline (4) in the overview and the module docstring | against 14.1 | Both read "for `f` with complex multiplication under the hypotheses stated in 14.1" | Agree with 14.1 |
| Supplier contract for KatoEulerSystems §7.9 | against §7.9 | "for a form with complex multiplication under the hypotheses stated there" | Agrees |
| Headline (2), `log_log_card_torsion_groupHomology_GL_le` (unchanged) | `L = ℚ`, `N = 1`, `m = 0` | `H₀ = ℤ`, so the torsion has order 1 and `log log 1 = log 0 = 0`. Right side: `c₂ · 1 · 1 · 1 · log 2 ≥ 0` for `c₂ ≥ 0` | Holds; the elaborated type is unchanged |

The rows for the untouched headlines (1) and (3) and for 13.1 stand as in the previous review.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | KatoEulerSystems §7.9 | yes (`main`, line 2900) | yes | `Sel(K, T)` is finite for admissible `(f, λ)` with `1 ≤ r ≤ k − 1`, `r ≠ k/2`. Its hypotheses for forms with complex multiplication are the ones 14.1 repeats |
| 14.1 | KatoEulerSystems §4.4 (through §7.9) | yes (line 1664) | yes | In the CM case it assumes that `H²(T)[1/p]` vanishes generically on each cyclotomic character component: the degree-two vanishing |
| 14.1 | KatoEulerSystems §7.2 (through §7.9) | yes (line 2632) | yes | In the CM case: the elliptic-unit inequality, with its span identified with `Z(f)` |
| 14.1 | SelmerIwasawaCohomology §4.9 | yes (line 2444) | yes | The Bloch–Kato local condition; citation unchanged |

- Source locators checked against the text: 3 in Kato 2004 (Numdam). Theorem 14.2 is on printed p. 235 (Kato2004 line 4590). The definition of `Sel(K, T)` is in 14.1, pp. 234–235 (lines 4566–4588). The CM case is completed in §15, from p. 250 (line 5838). Of the worker's sample, only 14.1 falls in the change.
- Cross-roadmap citations resolved at this head and on `main`: 4 (the table above), plus UniformWildKernelBounds lines 2853–2855 and 4060, the only roadmap that cites 14.1.
- `lake env lean` on `Suggested.lean`: only the `sorry` warning, at line 79. The change touches only the module docstring, and the elaborated type of the one declaration is as in the worker's signature list.
- Dependency check: `depcheck: 38 roadmaps, 160 edges, 0 problem(s)`. There is no UPWARD or CYCLE line.
- Automatic checks: every check passed. The bare `import Mathlib` is a note about form and gets no remark.
- Changes outside the folders the pull request names as its own: none.
- Removed or renumbered ids: none. The layers at `2eed295` are all present at this head with the same titles.
- Downstream use: UniformWildKernelBounds 4.3 (iii) at type II points, that `H¹_f(ℚ, V_λ(f)(e))` and `H¹_f(ℚ, V_λ(f ⊗ η_K)(e))` vanish; 6 clauses:
  - a newform of weight `2e + 1` → the point of UniformWildKernelBounds 4.3;
  - no complex multiplication → UniformWildKernelBounds 4.1 (irreducibility on open subgroups);
  - admissibility over `K` → 13.1 with KatoEulerSystems §4.1;
  - `1 ≤ e ≤ 2e`, `e ≠ (2e+1)/2` → arithmetic;
  - finiteness of `Sel(K, T)` → KatoEulerSystems §7.9 (1);
  - the Bloch–Kato conditions → SelmerIwasawaCohomology §4.9.

Overlap check: read the scope of UniformWildKernelBounds, HeckeIdealsAndTaylorWilesRelations and ReducibilityIdealsAndUltrafilterPatching (on `main` and at #3027), and of KatoEulerSystems. The change adds no object. The vanishing of `H¹_f(K, V_λ(f)(r))` for newforms is owned here (14.1) and the finiteness of `Sel(K, T)` by KatoEulerSystems §7.9. HeckeIdealsAndTaylorWilesRelations owns the vanishing of adjoint Selmer groups at unitary automorphic points, a different object. Nothing else is shared.

Source independence: changed passages only. 7 passages (the two new sentences of 14.1, the Check, the Example, headline (4), the contract and the docstring) were compared with 1 source (Kato 2004, Theorem 14.2 and the opening of its §14), and no wording is shared. The largest share of locators is [FormalProof], a Lean repository with 45 mentions, which the changed passages do not cite. The arrangement was not compared: no layer was added, removed or reordered.

Research link: Layer 9 continues Soulé's perfect-form method for torsion in the K-theory of rings of integers (Soulé 1999; Bayer-Fluckiger, Emery and Houriet 2014). Layer 14 deduces the vanishing of Bloch–Kato groups from Kato's finiteness theorem for Selmer groups of modular forms (Kato 2004, Theorem 14.2). Basis: the README and the three sources read.

## Not verifiable

- The [FormalProof] declarations named in the untouched part of 14.1 were not opened; the change does not touch them.

## Source issues

- none

## For the human reviewers

- Kato 2004, Theorem 14.2 (p. 235), assumes neither admissibility nor anything for forms with complex multiplication; the CM case is finished in §15. 14.1 assumes both, following KatoEulerSystems §7.9, which says it does not plan the CM inputs.
- Not tested: [FormalProof], the source with the largest share of locators, was not compared; the changed passages cite none of it.
