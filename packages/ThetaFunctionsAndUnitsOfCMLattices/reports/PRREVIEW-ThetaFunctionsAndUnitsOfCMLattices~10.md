# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 114 changed lines since `c5393aa`. Every new or rewritten passage was checked by computation and against its suppliers: the degree remark of 1.1, the quartic forms of 1.6 rebuilt from Mathlib's `Φ 2` and `ΨSq 2`, the annihilators in 3.1, the closure in 3.5, the Lubin–Tate reading of 4.1, the new 6.4 (f) (`o(p) = p^h` and `o(π_p) = q_p` from the heights and Deuring's criterion), the new 6.5 (d) (an explicit neighbourhood and `β = (ϱκ)^{−1}` from the main theorem), and the remarks in 4.2, 5.3 and 5.4 that point to them. No finding: each new statement holds on the instances tried, and every supplier section it cites says what is used. There are two small corrections (the description does not mention the new supplier, and a library declaration the new route uses is not named) and no format note. As before, four texts cited by untouched sections could not be read; that is left to the human reviewers.

## C01 — The description does not say that this roadmap gains EllipticCohomology as a supplier

A reader of the description learns that 6.4 (f) and 6.5 (d) are written out in the comparison layer, but not that 6.4 (f) makes EllipticCohomology Layer 1 (the height strata of elliptic formal groups) a supplier of this roadmap. The README at the merge base never cites EllipticCohomology. The head cites it in the *Needs* of 6.4 (line 1484) and under "Results taken from other roadmaps" (line 1698). The table of new citations of general roadmaps covers proof layers only, so it does not list this one. After "ThetaFunctions 6.4 (f), 6.5 (d)" the description could add "(6.4 (f) cites EllipticCohomology Layer 1, a new supplier of ThetaFunctionsAndUnitsOfCMLattices)".

## C02 — 6.5 (d) uses the density of `K` in the finite adeles without naming the library's statement of it

The new route of 6.5 (d) needs strong approximation for the finite adeles ("such `s″` exist, `K` being dense in `𝔸_{K,f}`", line 1538), as the route of 6.5 (b) already did, but the *Needs* of 6.5 (lines 1575–1578) names only the carrier `IsDedekindDomain.FiniteAdeleRing`. The pinned Tau Ceti proves the density as `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`, for a Dedekind domain with fraction field `K`. Adding "Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`K` is dense in `𝔸_{K,f}`)" to that line would name every input of the route.

## Verified sound

Previous findings: the previous review of this folder (of an earlier pull request) raised no finding and no correction, so there is nothing to repair.

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 1.1 *In standard terms*: degree of `z ↦ az` is `[Λ′ : aΛ] = \|a\|²area(Λ)/area(Λ′)` | `Λ = Λ′ = ℤ[i]`, `a = 1 + i`, `a = 2`; `a = 0` | degrees `2`, `4` by the area formula; `a = 0` forces `N = 0` | index of `(1+i)ℤ[i]` is `2`, of `2ℤ[i]` is `4`; ModularCurvesPartII §1.3: degree `[Λ′:uΛ]` for `u ≠ 0` | agrees | none |
| 1.6 `F_c` as homogenised Mathlib `Φ 2`, `ΨSq 2` | `(a₁,…,a₆) = (c,0,0,1,0)` | `b₂ = c²`, `b₄ = 2`, `b₆ = 0`, `b₈ = −1`, `Δ = c⁴ − 64` | `Φ_two`: `X⁴ − 2X² + 1 = (X² − 1)²`; `Ψ₂Sq = 4X³ + c²X² + 4X`; `−b₂²b₈ − 8b₄³ = c⁴ − 64` | agrees | none |
| 1.6 "`F_{a₁}` maps `(θ², σ²)` to `(θ(2z)², σ(2z)²)`" read on `x = σ²/θ²` | `c = 0`, point with `x(z) = 1` | `F₀(1, 1) = (0, 8)`: `θ(2z) = 0` | `x(2z) = 1/x([2]ψ(z)) = ΨSq₂(1)/Φ₂(1) = 8/0`; `[2](1, ·) = (0, 0) = P_C` | agrees | none |
| 3.1 annihilators `(2^{i+1})` of `t_i`, `(2^{i+2})` of `t_{i+1} + t` | ideals over `(2)`: `𝒪_K, 𝔭, 𝔭̄, (2)`; `i = 0, 1` | both divisible by `𝔭` and `𝔭̄` | `ω ∈ 𝔭`, `ωt ∉ Λ` ⇒ `Ann(t) = (2)`; `t_{i+1} + t = (1 + 2^{i+1})t_{i+1}`, odd multiplier | agrees | none |
| 3.5 closure of `{(ι(α), ι(αᾱ))}` | `d = 7`: `p = 2` split, `3` inert, `7` ramified | split `{(a, ab)}`; else `{(δ, N(δ))}` | split: `𝒪_K` dense in `ℤ_p × ℤ_p`, `ι(ᾱ)` the other embedding; else `ι(ᾱ)` the `K_𝔭`-conjugate; `α = ω` gives `(ι(ω), 2)` | agrees | none |
| 4.1 *In standard terms* | `d = 7`, `p = 2, 3, 7` | `π = 2, 3, √−7`; `q = 2, 9, 7`; `ρ = 1, 1/8, 1/12` | roots of `πX + X^q` have `v = v(π)/(q − 1)`; `e = 1, 1, 2`; residue fields `𝔽₂, 𝔽₉, 𝔽₇` | agrees | none |
| 6.4 (f), and the converse added to 4.2 | `d = 7`, `j = −3375`, `p = 2, 3, 7` | `o(2) = 2`, `o(3) = 9`, `o(π₇)² = o(−7) = 49`, `o(π₇) = 7` | `j` odd: ordinary at 2; `j ≡ 0 (3)`, `j ≡ 1728 (7)`: supersingular; Bluher Prop. 6.1: height 1 or 2 | agrees | none |
| 6.5 (d) first clause, the factor `2n` | `κ = 1`, `C^σ = C`, `Ω_κ = Ω₀`, `n = 1`, `x = 0` | `x′ = 2k`: `T¹_{2kΩ₀}θ = θ` | negative control `x′ = 1`: `χ(Ω₀) = (−1)^{n(Ω₀)} = −1`, `n(Ω₀) = 1`; so `n` alone fails | holds; sharp | none |
| 6.5 (d) translation law | `T¹_yf(z) = f(z + y)e^{−(π/A)zȳ − (π/2A)\|y\|²}` | `T¹_{u+l}θ = χ(l)e^{πiE(l,u)}T¹_uθ` | expanded: `T¹_uT¹_l = e^{−πiE(l,u)}T¹_{u+l}`; `E(l,u) = 2E(l/2n, nu)` even | agrees | none |
| 6.5 (d) second clause | `Λ_{C^σ} = w𝔠²`, `Ω′ = wN(𝔠)`; `κ = 1`, `𝔠 = 𝒪_K` | area `\|Ω′\|²√d/2`; `N(𝔠)Ω′ ∈ Λ`; `ϱ = 1`, `β = 1` | 2.1 (c): `\|w\|²N(𝔠)²√d/2`; `N(𝔠) ∈ 𝔠` as `𝔠𝔠̄ = N(𝔠)𝒪_K` | agrees | none |
| 5.3 *In standard terms* (via 6.5 (d)) | as the three rows above | `β = (ϱκ)^{−1}`, neighbourhood `ϱ^{−1}(κ^{−1}x + 2nκ^{−1}Ô)` | open: `Ô` open, multiplication by `ϱ^{−1}`, `κ^{−1}`, `2n` homeomorphisms | agrees | none |
| 5.4 "uses no heights" | the route of 5.4 | (a) and 5.1 | *Needs*: 1.4 (c), 2.1, 5.1, `ζ_K = ζ·L`; no height | true | none |
| Results taken: EllipticCohomology Layer 1 | its Layer 1 text | heights one and two, `p = 2, 3` included | "ordinary height 1 and supersingular height 2 strata … including p=2,3"; `C[p^∞]` connected at supersingular points | supported | none |
| Headline (1), units | `d = 7`, `h = 1`: `(u − 48)³ = −3375(u − 64)` | `a₁⁴ = 63`, `a₁⁴ − 64 = −1` | other Weber roots: sum `−47`, so total `−48`; product `4096`, total `−2¹²` (2.2 (a)) | unit everywhere | none |
| Headline (2), integrality principle (unchanged) | `f = σ² ∈ Sect₂(C)` | `f = θ²R(x)`, `R = X` | `σ² = xθ²` (1.4 (b)); `x ∈ 𝒪[[y]]` (3.2 (b)) | agrees | none |
| Headline (3), formal parameter (unchanged) | `d = 7`, `p = 3` | `\|ϖ\| = 3^{−1/8}` | `ϖ⁸ = −3/b₁`, `b₁` unit: `v(ϖ) = 1/8 = ρ₃` | agrees | none |
| Headline (4), Chowla–Selberg (unchanged) | `d = 7`, `h = 1` | `(L′/L)(1, χ_K) = 0.0156…` (6.6) | `γ + log 2π − Σχ(a)log Γ(a/7) = 0.0156357`; right side of 5.5 `= 13.0819` | agrees | none |
| Lean `norm_discriminant_eq_one_of_cm` (unchanged) | elaborated type; `d = 7` | `‖ι(a₁⁴ − 64)‖ = 1 ∧ ‖ι a₁‖ ≤ 1` | `a₁⁴ = 63`: `‖ι(−1)‖ = 1`; `a₁` root of `X⁴ − 63` integral | holds | none |
| Density used by 6.5 (b), (d) (C02) | `#check` at the pin | used, unnamed | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`, needs `IsFractionRing R K` | exists | name it (C02) |

- Source locators checked against the text, 6: MilneCM Thm 9.17 (printed pp. 80–81; MilneCM line 3364) and p. 76 (line 3197); NIST DLMF (23.10.10) and §20.7(iii) for the Origin of 1.6; Blake, arXiv 1311.5454, Thm 1.1; Bluher, arXiv math/9708215, Props. 3.2 and 6.1 (for 4.2).
- Library declarations opened and elaborated at the pins, 8: Mathlib `WeierstrassCurve.Φ`, `WeierstrassCurve.ΨSq`, `WeierstrassCurve.Ψ₂Sq`, `WeierstrassCurve.Φ_two`, `WeierstrassCurve.ΨSq_two` (`AlgebraicGeometry/EllipticCurve/DivisionPolynomial/Basic.lean`); Tau Ceti `PowerSeries.order_subst` (`RingTheory/PowerSeries/Substitution.lean`, needs only `NoZeroDivisors`), `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` and `isCompact_integralAdeles` (`RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`).
- Cross-roadmap citations resolved, 7, all on main except the last: ModularCurvesPartII §1.3; EllipticCohomology Layer 1; EllipticCurves Layer 1 item (i) and Layer 3 (geometric supersingularity, invariance under base change); ComplexMultiplicationAndExplicitReciprocity §5.1 (split/non-split dichotomy, ramified primes included); ArithmeticDynamics §6.3 (Mathlib `Φ n`, `ΨSq n` homogenised in degree `n²`, resultant `Δ²`, so 3.1's use of it matches the rewritten 1.6); ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 at its open head.
- The record: the README at `c5393aa` against the head, layer by layer: no heading, layer, section or lettered item removed or renumbered; the diff only adds paragraphs and statements (6.4 (f), 6.5 (d)) and rewrites the definition of `F_c` with the same polynomials. Consumers' citations of 3.5 (c), 5.3, 6.4 and 6.5 (b), (c) (DivisibilityOfThetaDerivatives, ZeroFreeRegionsAndPrimesInShortWindows) still resolve.
- Dependency check, run on this head: `depcheck: 50 roadmaps, 244 edges, 0 problem(s)`. The new supplier EllipticCohomology is on main.
- Automatic checks: all passed on this head; my own run for this folder alone flags only files outside the folder, all of them in the family's other folders and its index (set aside below). No file outside `TauCetiRoadmap/ShortGRH/` changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning at line 47; the file is identical to the merge base, so the earlier one-tactic probe and binder check stand.

Overlap check: read ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (open), DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, EllipticFunctionsLiouvilleTheory; the change adds no owned object. The heights of elliptic formal groups belong to EllipticCohomology Layer 1, Deuring's criterion to ComplexMultiplicationAndExplicitReciprocity §5.1 and the division polynomials to Mathlib; all three are cited, not restated. The class-mean Chowla–Selberg formula stays with ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5, cited in 5.4. EllipticFunctionsLiouvilleTheory shares nothing with the change.

Source independence: changed passages only. 6 passages compared with 4 sources (1.6 with NIST DLMF §23.10; the converse in 4.2 and 6.4 (f) with Blake Thm 1.1 and Bluher Prop. 6.1; 5.3's new sentence and 6.5 (d) with MilneCM Thm 9.17); none shared beyond formulas and the dozen-word statement of Deuring's criterion. Largest share [ShortProof], 23 of about 55 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 5–6 state the route's results in the classical theory of CM elliptic curves: Siegel units (Kubert–Lang), the main theorem of complex multiplication (Shimura 1971; Milne 2020, Thm 9.17), Deuring's criterion (Blake, Thm 1.1) and the Chowla–Selberg formula (Selberg–Chowla 1967), which the family's zero-free-region argument uses. Rests on the README's summary, MilneCM and Blake.

## Not verifiable

- Kubert and Lang, *Modular Units*: the unit criterion that the new sentence of 3.1 attributes to the Origin; a book with no open copy. The annihilators it quotes were computed (table).
- Shimura 1971, Thm 5.4 (5.3, 6.5); Selberg–Chowla 1967 and Siegel 1961 (5.1, 5.4, 6.6): no open copy, as in the earlier reviews; untouched by this change.
- Lubin–Tate, *Formal complex multiplication in local fields* (Origin of 4.3, untouched; the Lubin–Tate group is named in 4.1's new paragraph): not read; that paragraph's mathematics was checked by computation (table).

Automatic checks set aside as false positives: run for this folder alone, the check for changes outside the folder lists the files of the family's other roadmaps and of the family's index, which are this pull request's own.

## Source issues

- none

## For the human reviewers

- Texts cited by untouched sections could not be read: Shimura 1971 (5.3, 6.5), Selberg–Chowla 1967 and Siegel 1961 (5.1, 6.6), Kubert–Lang (2.2, 3.1). The wording of the changed passages was compared with MilneCM, NIST DLMF, Blake and Bluher only.
