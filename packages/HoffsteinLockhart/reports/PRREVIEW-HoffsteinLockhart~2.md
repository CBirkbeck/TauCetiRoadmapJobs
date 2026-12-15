# Review of HoffsteinLockhart (pull request #6279 at 1792790)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons that are both about what the roadmap asks an implementer to do, not about its mathematics, which was recomputed in every section and agrees with the text. Section 1.1 plans again the level-one eigenform theory that the pinned Tau Ceti already proves (the newform basis of `S_k(SL₂(ℤ))`, multiplicity one for prime Hecke operators, multiplicativity and the prime-power recurrence), and `Suggested.lean` states only the `k^ε` corollary although the roadmap's main theorem, the bound with `√log(3k)`, elaborates at the pins. The three findings of the previous review are repaired. There are two small corrections and one format note; two points are left to the human reviewers.

## R01 (P2) — Section 1.1 plans again what the pinned Tau Ceti proves about level-one Hecke eigenforms

An implementer following §1.1 would redo, by induction on Fourier coefficients, results that are already theorems at the pin, and the supplier contract "From Tau Ceti" lists only the operator, its coefficient formula and the `Newform` structure, so nothing tells them otherwise. Each of the following was read in the library at the pinned commit.

- "identify Γ₁(1) with the full group and use the trivial character … the oldspace is zero" (lines 69–72): `TauCeti.cuspFormGamma1OneEquiv`, `TauCeti.cuspFormCharSpace_one_level_one` (`TauCeti/NumberTheory/ModularForms/LevelOne/Eigenbasis.lean`) and `TauCeti.cuspFormsNew_one` (`…/Newforms/Basic.lean`).
- "Match the good-index Hecke operators by their q-expansions": `TauCeti.heckeTCuspLevelOne_cuspFormGamma1OneEquiv` (same file) is that comparison, for every `n ≥ 1`.
- "Identify f/a(1) as a normalized newform", `a(1) ≠ 0` and `Tₙ f = (a(n)/a(1)) f`: `TauCeti.levelOneNewformBasis` is a basis of `CuspForm 𝒮ℒ k` indexed by `Newform 1 k`, `TauCeti.heckeTCuspLevelOne_levelOneNewformBasis` says each basis vector is an eigenvector of every `Tₙ` with eigenvalue `aₙ`, and `TauCeti.levelOneNewformBasis_mem_of_forall_prime` says a subspace stable under every `Tₚ` contains each basis vector occurring in one of its elements. Applied to the line `ℂf` of a simultaneous prime eigenform this gives `f = a(1)·g` for one newform `g`, hence all three statements.
- Multiplicativity on coprime arguments and `λ(p^(j+2)) = λ(p)λ(p^(j+1)) − λ(p^j)` (lines 63–64): `HeckeRing.GL2.EigenformAwayFromLevel.qExpansion_coeff_mul` and `…qExpansion_coeff_prime_pow_add_two` (`…/Newforms/Coefficient.lean`) at `N = 1`, after dividing by `n^((k−1)/2)`.

The smallest change: in §1.1 replace the induction and the newform identification by these citations, keep what is this roadmap's own (the definition of `λ(n)`, its invariance under scaling, the passage from the expanded prime equations to `Tₚ f = Aₚ f`, the divisor-sum identity as a consequence), and list the declarations under "From Tau Ceti".

## R02 (P2) — The main theorem, the bound with √log(3k), is statable at the pins and is not in `Suggested.lean`

The Summary's first headline is `|a(1)| √(Γ(k)/(4π)ᵏ) ≪ N(f) √log(3k)` with an absolute constant; the Lean file states only its corollary with `C(ε) k^ε` for forms of norm one. As an acceptance test the file therefore passes a proof that never obtains the inverse-logarithmic lower bound: any bound `A₁(1) ≫ (log k)^(−B)`, for instance the one with `B = 6` of the earlier text, already gives the `k^ε` statement. The homogeneous statement needs no carrier beyond those the file uses; the following elaborates in a probe copy with the file's two imports (only the `sorry` warning):

```lean
theorem hoffstein_lockhart_level_one_log :
    ∃ C : ℝ, 0 < C ∧
      ∀ k : ℤ, 12 ≤ k → ∀ f : CuspForm 𝒮ℒ k,
      (∀ p : ℕ, p.Prime → ∃ a : ℂ, ∀ m : ℕ,
        a * (qExpansion 1 f).coeff m = (qExpansion 1 f).coeff (m * p) +
        if p ∣ m then (p : ℂ) ^ (k - 1) * (qExpansion 1 f).coeff (m / p) else 0) →
      ‖(qExpansion 1 f).coeff 1‖ *
        Real.sqrt (((k.toNat - 1).factorial : ℝ) / (4 * π) ^ k.toNat) ≤
        C * Real.sqrt (CuspForm.peterssonInnerFd f f).re * Real.sqrt (Real.log (3 * k)) := by
  sorry
```

The smallest change: add this statement (the unit-norm corollary may stay beside it, since the description names a consumer for it) and point to it from the first display of §4.1.

## C01 — The module docstring does not say that the zero-free disc is not statable

The Summary's "second result", that `A₁` has no zero in `|s − 1| ≤ c/log(3k)` (§3.3), also needs the carrier `A₁`. The docstring of `Suggested.lean` names the residue identity of §2.2 and the lower bound of §4.1 as waiting for that carrier and is silent on §3.3, so a reader cannot tell whether the disc was left out by choice. Add §3.3 to that sentence.

## C02 — Three hypotheses of `hoffstein_lockhart_level_one` are implied by the others

`f ≠ 0` follows from `√(Re⟨f, f⟩) = 1`, and `12 ≤ k` and `Even k` follow from `f ≠ 0` by `TauCeti.subsingleton_cuspForm_levelOne` (`TauCeti/NumberTheory/ModularForms/LevelOne/Newform.lean`). The statement is true with or without them. Would the author either drop them or say in the docstring that they are kept for readability.

## N01 — One formula in the prose of §1.2 uses TeX subscript syntax

Line 92, `λ(pʲ) = ∑_{r=0}^j αₚ^(j−2r)`, stands in running text with `_{…}^…`; put it in a code span or an indented block like the other displays.

## Earlier findings

- R01 of the previous review (no `Suggested.lean`): repaired. The file exists, states `theorem hoffstein_lockhart_level_one … := by sorry` in `namespace TauCetiRoadmap.HoffsteinLockhart`, and its docstring names `A₁` as the missing carrier.
- R02 (Layers 1–3 planned library results again): repaired for the four developments it named. §2.1 now reads "Use `TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein` at N = 1"; §3.2 applies the two Tau Ceti lemmas with radii `1, 5/4, 3/2`; §3.1 applies `PhragmenLindelof.vertical_strip`; the contracts "From Tau Ceti" and "From Mathlib" exist. The further overlap in §1.1 is R01 above.
- R03 (second owner of the lower bound at one): repaired. §4.1 reads "Apply the lower bound in ModularityAndLanglandsExtensions §4.41 … with F = ℚ, T = k and ν = 1", the bound is `√L`, the transport section is gone and the scope paragraph says how §3.3 differs.
- C01 (locators): repaired. §3.3 cites Goldfeld–Hoffstein–Lieman, pp. 178–180; §§1.3 and 3.1 cite Newton–Thorne, Theorem A; §4.1 cites Marshall, (77).
- C02 (the `*Needs:*` line of the former §3.4): moot, the section is removed.
- N01 (LaTeX delimiters): repaired except for the one formula of N01 above. N02 ("triangular sums"): repaired, the term is gone.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 prime equations | `m = 0, 1, p`; `a(1) = 0`; `p ∤ m` step | `m=0`: `A·0 = 0 + p^(k−1)·0`; `m=1`: `Aₚ = a(p)/a(1)`; `m=p`: `λ(p²) = λ(p)² − 1`; `a(1)=0` forces all `a(n)=0` by strong induction | holds | R01 |
| 1.2 local parameters | `α = 1, i`; twist by `χ`; `D_k(2−k)⊗|det|^((k−2)/2)` | `λ(p) = 2, 0`; `|λ(pʲ)| ≤ j+1`; `χ² = 1`, unramified, `χ∞(−1) = 1`, `χₚ(p) = 1`, so `χ = 1`; twist gives `D_k(0)` | holds | N01 |
| 1.3 adjoint function | `k` even; `Sym²` of `Ind θ_(k−1)` | `Ind θ_(2(k−1)) ⊕ sgn`: `Γℝ(s+1)Γℂ(s+k−1)`; equals `Γℝ(s+1)Γℝ(s+k−1)Γℝ(s+k)` by duplication; trace `α²+1+α⁻² = λ(p)²−1` | holds | none |
| 2.1 strip residue | `N = 1`, trivial character | index of `Γ₁(1)·{±1}` is 1; limit `3/(π·1)·Re⟨f,f⟩`; integrand `‖f‖² y^k y^s dμ` equals `I(s)` | holds | none |
| 2.2 identity | residue at `s = 1`; `f ↦ cf` | Mellin `Γ(k+s−1)(4πn)^(−(k+s−1))`; local series `(1+X)/((1−X)(1−α²X)(1−α⁻²X))`; `(3/π)·ζ(2) = π/2`; both sides scale by `|c|²` | holds | none |
| 3.1 bounds for `A₁, A₂` | `j = 1, 2`; lines `Re s = −1, 2` | `Sym⁴`: `Γℝ(s)Γℂ(s+k−1)Γℂ(s+2k−2)`; `z(z+1)B(z+3/2,1/2)/Γ(1/2) = Γ(z+3/2)/Γ(z)`; `Re(z+3/2) = 1+δ/2`; `1/Γ` identity checked by reflection; `1/2 < π/3` | holds | none |
| 3.2 local log-derivative | `M = (3k)^B`, radii `1, 5/4, 3/2` | zero count `≤ B·L/log(6/5)`; error `A·B·L`; `Re 1/(σ−ρ) = (σ−Re ρ)/|σ−ρ|² ≥ 0` for `Re ρ ≤ 1 < σ` | holds | none |
| 3.3 zero-free disc | `x = α^(2m)+α^(−2m) ∈ [−2,2]`; `x = −2`; square for cube | `2+3(1+x)+(x²+x−1) = (2+x)²`; `x=−2` gives 0; `3·(9/10)/(11/10)² = 270/121 ≈ 2.23 > 2`; square gives `180/121 ≈ 1.49 < 2` | holds | C01 |
| 4.1 estimates | `T = k`, `ν = 1`; ratio of scales | `k ≥ k¹`; `A₁(1) ≫ 1/log k ≥ 1/L`; `|a(1)|²Γ(k)(4π)^(−k) = (π/2)N²/A₁(1) ≪ N²L`; ratio `4π/(k−1)` | holds | R02 |
| headline, Lean | `m = 0`; `k = 14`; `k` odd; `B = 6` route | `a·0 = 0 + p^(k−1)·0`; `(k.toNat−1)! = Γ(k)`; vacuous at `k = 14` and odd `k`; `L⁶ ≪_ε k^(2ε)` also proves it | elaborates, true | R02, C02 |
| headline with `√log(3k)` | probe copy at the pins; `f = 0` | elaborates, `sorry` the only warning; at `f = 0` both sides are 0 | statable | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GL2AutomorphicRepresentationsAndTransfer §R16.6.1 | yes, on main | yes | `N = 1`: `π∞ = D_k`, `α_p+β_p = a_p p^(−(k−1)/2)`, `α_pβ_p = χ(p) = 1` |
| 1.2 | AutomorphicFormsOnReductiveGroups §5.2 | yes, on main | yes | its Check: `D_k(2−k)` pairs with `Sym^(k−2)`; `D_k(μ) = D_k(0)⊗|det|^(μ/2)` in its Conventions |
| 1.2 | AutomorphicFormsOnReductiveGroups §§7.2–7.3 | yes, on main | yes | unitary adelization with `π∞ = D_k(0)`; eigenvalue `a_p/p^((k−1)/2)` |
| 1.2 | AutomorphicGaloisRepresentations §4.2 | yes, on main | yes | `π⊗|det|^(w/2)` tempered at every finite place, regular cohomological `π` |
| 1.3 | ModularityAndLanglandsExtensions §1.12 | yes, on main | yes | lift in the all-place sense through its §4.15 |
| 1.3 | ModularityAndLanglandsExtensions §1.15 | yes, on main | yes | non-CM RAC, `n ≤ 5`: `Sym^(n−1)π` exists, RAESDC |
| 1.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.9 (AL.3.9.4) | yes, on main | yes | pair of ranks `n, m`: entire, strip-bounded, functional equation outside the pole case, which needs equal ranks |
| 1.3, 4.1 | ModularityAndLanglandsExtensions §4.41 | yes, on main | yes | full level, trivial central character, Ramanujan, `k_i ≥ T^ν`: `L₁ ≫ (log T)⁻¹` as a target |
| 3.1 | ModularityAndLanglandsExtensions §1.15 | yes, on main | yes | `n = 5` |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §§AL.3.9.2–AL.3.9.4 | yes, on main | yes | strip boundedness predicate, pinned niceness with `N` and `ε`, the pair instance |
| Scope | AutomorphicLFunctionsAndLocalFactors §AL.3.16 | yes, on main | yes | Maass adjoint value and Petersson norm |

- Source locators checked against the text: 5 of 7. Newton–Thorne, Theorem A (printed p. 2, statement for every `n ≥ 2`, level one); Holowinsky–Soundararajan (2.1) and (2.2) in arXiv v1 (its text, lines 273 and 290); Marshall (77) on printed p. 49 of arXiv v2 (its text, line 2428); Hoffstein–Lockhart Corollary 0.3 and the remark, printed p. 164.
- Library declarations opened at the pin: 22, among them `CuspForm.peterssonInnerFd`, `TauCeti.qExpansion_coeff_heckeTCuspLevelOne`, `CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im`, `TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein`, `AnalyticOnNhd.sum_divisor_le_log_div_log`, `TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le`, `PhragmenLindelof.vertical_strip`, `HeckeRing.GL2.Newform`, and the nine of R01.
- Cross-roadmap citations resolved: 11 of 11, all on main.
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: one failed, the TeX syntax of line 92, real, raised as N01. `Suggested.lean` elaborates with `sorry` as the only warning; the elaborated type of its one declaration was compared with §4.1 (no binder lost: the file has no `variable`).
- One-tactic probe: the statement is not closed by `simp`, `rfl` or one library lemma (it needs the lower bound of §4.1); no padding.
- Downstream use: the unit-norm bound (description: input of a sup-norm project; §4.1), 6 clauses: level-one cusp form → Mathlib `CuspForm 𝒮ℒ k`; prime Hecke eigenform → §1.1 / `TauCeti.heckeTCuspLevelOne`; norm one → `CuspForm.peterssonInnerFd`; `a(1)` → Mathlib `qExpansion`; scale `Γ(k)/(4π)ᵏ` → Mathlib factorial and powers; `C(ε)k^ε` → §4.1 with ModularityAndLanglandsExtensions §4.41.
- Downstream use: the homogeneous bound (Summary), the same clauses with `N(f)` → `Real.sqrt (peterssonInnerFd f f).re` and `√log(3k)` → Mathlib `Real.log`: every clause has a provider, the statement is absent (R02).

Overlap check: read ModularityAndLanglandsExtensionsPartII, ModularForms and MaassForms on main (scope sections and a search for the adjoint value, the first coefficient and zero-free regions), nothing shared; the lower bound for `L(1, Sym²π)`: owner ModularityAndLanglandsExtensions §4.41, cited; the Maass adjoint value: owner AutomorphicLFunctionsAndLocalFactors §AL.3.16, cited. The open revisions of ModularityAndLanglandsExtensionsPartII and LevelOneAutomorphicFormsForClassicalGroups were not among the heads available to read: ownership against them was not checked.

Source independence: 8 passages compared with 4 sources (Hoffstein–Lockhart pp. 162–166, Newton–Thorne pp. 1–2, Holowinsky–Soundararajan §2, Marshall §9), none shared; largest share the Goldfeld–Hoffstein–Lieman appendix, 4 of 13 locators, whose text and contents could not be read; contents compared with Hoffstein–Lockhart (§1 residues and zero-free regions, §2 auxiliary results, §3 Theorem 0.2): independent, and the route of §§3.2–3.3 (local logarithmic derivative) is not that paper's integral transform.

Research link: Layer 4 is the holomorphic weight-aspect case of Hoffstein–Lockhart (1994, remark p. 164) with the appendix of Goldfeld–Hoffstein–Lieman, the bound `L(1, sym² f) ≫ 1/log k` that Holowinsky–Soundararajan (2010, (2.2)) and Marshall (2011, (77)) use for mass equidistribution; rests on the README's references and those texts.

## Not verifiable

- Goldfeld–Hoffstein–Lieman, the appendix (pp. 177–181): the DOI resolves to a paywalled page; the remark on p. 178, the lemma on pp. 178–179 and "Their lemma counts real zeros" in §3.3 were not read. The argument of §3.3 itself was recomputed and does not depend on it.
- Holowinsky–Soundararajan, the printed page 1523: the linked publisher file could not be fetched; the equation numbers (2.1)–(2.2) and §2 agree with arXiv v1.
- The oleans of `TauCeti.NumberTheory.ModularForms.LevelOne.Eigenbasis` are not built here; the declarations of R01 were read in the source at the pin, not elaborated.

## Source issues

- **Misprint** in Marshall (arXiv:1006.3305v2) at §9, printed pp. 48–49: the source says the appendix on the zero-free region is by Goldfeld, Hoffstein and Lockhart; it should be Goldfeld, Hoffstein and Lieman; affects nothing.

## For the human reviewers

- Licence: the README's link for Holowinsky–Soundararajan points at the Annals of Mathematics site (README line 399), a host the sources service does not classify; the arXiv version (0809.1636) was read instead.
- Not tested: the source with the largest share of locators, the Goldfeld–Hoffstein–Lieman appendix (4 of 13, README lines 255 and 394–396), could not be read, so wording and arrangement were not compared with it.
