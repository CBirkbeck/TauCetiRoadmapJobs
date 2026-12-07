# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 114 changed lines since `c5393aa`. The folder is the same as at the head the previous review read, and every added or rewritten passage was computed again and read against its suppliers: the degree remark of 1.1, the quartic forms of 1.6 built from Mathlib's `Φ 2` and `ΨSq 2`, the annihilators in 3.1, the closure in 3.5, the Lubin–Tate reading of 4.1, the new 6.4 (f) and 6.5 (d), and the remarks of 4.2, 5.3 and 5.4 that point to them. No finding. The two small corrections of the previous review are not yet applied and are repeated (the description does not name the new supplier; a library declaration the new route uses is not named); no format note. Four texts cited by untouched sections could not be read, which is left to the human reviewers.

## C01 — The description does not say that this roadmap gains EllipticCohomology as a supplier

A reader of the description learns that 6.4 (f) and 6.5 (d) are written out in the comparison layer ("ThetaFunctions 6.4 (f), 6.5 (d)"), but not that 6.4 (f) makes EllipticCohomology Layer 1 a supplier of this roadmap. The README at the merge base never cites EllipticCohomology; the head cites it in the *Needs* of 6.4 (line 1484) and under the results taken from other roadmaps (line 1699), and the description's table of newly cited general roadmaps has no row for this roadmap. After "ThetaFunctions 6.4 (f), 6.5 (d)" the description could add "(6.4 (f) cites EllipticCohomology Layer 1, a new supplier of ThetaFunctionsAndUnitsOfCMLattices)".

## C02 — 6.5 (d) uses the density of `K` in the finite adeles without naming the library's statement of it

The route of 6.5 (d) needs it ("such `s″` exist, `K` being dense in `𝔸_{K,f}`", line 1538), as the route of 6.5 (b) does, but the *Needs* of 6.5 names only the carrier `IsDedekindDomain.FiniteAdeleRing`, so an implementer cannot tell whether the density is an input to be proved. The pinned Tau Ceti proves it as `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`). Adding "Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`K` is dense in `𝔸_{K,f}`)" to that line would name every input of the route.

## Verified sound

Previous findings: the previous review raised no finding. Its two small corrections are not repaired: the folder did not change since the head it read, and the description still has no mention of EllipticCohomology for this roadmap (C01, C02 above).

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 1.1 *In standard terms*: degree of `z ↦ az` | `Λ = Λ′ = ℤ[i]`, `a = 1 + i`, `2`; `a = 0` | `\|a\|²area(Λ)/area(Λ′)` = `2`, `4`; `a = 0` only with `N = 0` | `area(aΛ)/area(Λ′) = [Λ′ : aΛ]` = `2`, `4`; ModularCurvesPartII §1.3: degree `[Λ′:uΛ]`, `u ≠ 0` | agrees | none |
| 1.6 `F_c` from Mathlib `Φ 2`, `ΨSq 2` | `(a₁,a₂,a₃,a₄,a₆) = (c,0,0,1,0)` | `b₂ = c²`, `b₄ = 2`, `b₆ = 0`, `b₈ = −1`; `Δ = c⁴ − 64` | `Φ_two`: `X⁴ − 2X² + 1`; `Ψ₂Sq`: `4X³ + c²X² + 4X`; `−b₂²b₈ − 8b₄³ = c⁴ − 64` | agrees | none |
| 1.6 homogenisation | degree 4 in `(w₀, w₁)` | `((w₀² − w₁²)², w₀w₁(4w₀² + c²w₀w₁ + 4w₁²))` | `w₀⁴Φ₂(w₁/w₀) = (w₁² − w₀²)²`; `w₀⁴ΨSq₂(w₁/w₀) = w₀w₁(4w₁² + c²w₀w₁ + 4w₀²)` | agrees; matches (b), (d) | none |
| 3.1 annihilators of `t_i`, `t_{i+1} + t` | ideals over `(2)`: `𝒪_K`, `𝔭`, `𝔭̄`, `(2)`; `i = 0` | `(2^{i+1})`, `(2^{i+2})`, both divisible by `𝔭`, `𝔭̄` | `N(ω) = (1+d)/4` even, so `ω ∈ 𝔭`; `ωt, ω̄t ∉ Λ` ⇒ `Ann(t) = (2)`; `t₁ + t = 3t₁` | agrees | none |
| 3.5 closure of `{(ι(α), ι(αᾱ))}` | `d = 7`: `p = 2` split, `3` inert, `7` ramified | split `{(a, ab)}`; else `{(δ, N(δ))}` | split: image dense in `ℤ_p × ℤ_p`; else `ι(ᾱ)` is the `K_𝔭`-conjugate; both sets compact, so closed | agrees | none |
| 4.1 *In standard terms* | `d = 7`, `p = 2, 3, 7` | `π = 2, 3, √−7`; `q = 2, 9, 7`; `ρ = 1, 1/8, 1/12` | roots of `πX + X^q`: `v = v(π)/(q − 1)` = `1, 1/8, 1/12`; `e = 1, 1, 2`; residue fields `𝔽₂, 𝔽₉, 𝔽₇` | agrees | none |
| 6.4 (f), and the converse in 4.2 | `d = 7`, `a₁⁴ = 63`, `j = −3375`; `p = 2, 3, 7` | `o(2) = 2`, `o(3) = 9`, `o(π₇)² = o(−7) = 49`, `o(π₇) = 7` | `j = 15³/(−1)`; odd `j`: ordinary at 2; `j ≡ 0 (3)`, `j ≡ 1728 (7)`: supersingular; so `p^h = q_p`, and `7² = d²` | agrees | none |
| 6.4 (f) route is not circular | inputs of (f) | (c), first and last steps of (d), 4.2 (a) | (c) rests on 3.4 (c), 3.2 (a); those steps of (d) on 2.2 (d), 5.2, 2.3, 6.2; none on 4.2 (b)–(d), 4.3 | true | none |
| 6.5 (d) translation law | `T¹_yf(z) = f(z+y)e^{−(π/A)zȳ − (π/2A)\|y\|²}` | `T¹_{u+l}θ = χ(l)e^{πiE(l,u)}T¹_uθ` | `T¹_uT¹_l/T¹_{u+l} = e^{−(πi/A)Im(ul̄)}`; `E(l,u) = 2E(l/2n, nu)` even; `n(2l′) = 4n(l′)` | agrees | none |
| 6.5 (d) first clause, the modulus `2n` | `M = 2n²`, `s = 1/M`; `κ = 1`, `n = 1`, `x = 0`, `x′ = 1` | `xw₀ − κ^{−1}x ∈ 2nκ^{−1}Ô` | `x·2n²Ô = 2n(nx)Ô ⊂ 2nÔ`; control `x′ = 1`: `χ(Ω₀) = (−1)^{n(Ω₀)} = −1`, so `n` alone fails | holds; sharp | none |
| 6.5 (d) second clause | `Λ_{C^σ} = w𝔠²`, `Ω′ = wN(𝔠)`; `κ = 1`, `𝔠 = 𝒪_K` | area `\|Ω′\|²√d/2`; `N(𝔠)Ω′ ∈ Λ`; `ϱ ∈ K^×` | `\|w\|²N(𝔠)²√d/2`; `N(𝔠)² ∈ 𝔠²`; `Ω_κ^{−1}w𝔠² = (ϱ/N(𝔠))𝔠² = κ^{−1}𝒪_K ⊂ K`; trivial case `ϱ = β = 1` | agrees | none |
| 5.3 *In standard terms* (via 6.5 (d)) | the clauses of 5.3 (b) one by one | `β = (ϱκ)^{−1}`, `U = ϱ^{−1}(κ^{−1}x + 2nκ^{−1}Ô)` | `U` open, contains `βx`; `x′ ∈ K ∩ U` ⇒ `ϱx′ − κ^{−1}x ∈ 2nκ^{−1}Ô`, `ϱx′Ω_κ = x′Ω′` | agrees | none |
| 5.4 "uses no heights" | route and *Needs* of 5.4 | (a) and 5.1 | *Needs*: 1.4 (c), 2.1, 5.1, `ζ_K = ζ·L`, class Dirichlet series; no height | true | none |
| Headline, Lean `norm_discriminant_eq_one_of_cm` (unchanged) | `d = 7` | `‖ι(a₁⁴ − 64)‖ = 1 ∧ ‖ι a₁‖ ≤ 1` | `a₁⁴ = 63`: `a₁⁴ − 64 = −1`, `a₁` a root of `X⁴ − 63` | holds | none |
| Density used by 6.5 (b), (d) (C02) | declaration at the pin | used, unnamed | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap : DenseRange (algebraMap K (FiniteAdeleRing R K))` | exists | name it (C02) |

- Source locators checked against the text, 5: MilneCM Thm 9.17 (MilneCM line 3364) and the reciprocal convention for `art` on printed p. 76 (line 3197), for 6.5; Blake, arXiv 1311.5454, Thm 1.1 (split ⇔ ordinary, inert or ramified ⇔ supersingular); Bluher, arXiv math/9708215, Props. 3.2 and 6.1 (height one or two), for 4.2 and 6.4 (f).
- Library declarations opened at the pins, 6: Mathlib `WeierstrassCurve.Ψ₂Sq`, `WeierstrassCurve.ΨSq`, `WeierstrassCurve.ΨSq_two`, `WeierstrassCurve.Φ_two` (`AlgebraicGeometry/EllipticCurve/DivisionPolynomial/Basic.lean`); Tau Ceti `PowerSeries.order_subst` (`RingTheory/PowerSeries/Substitution.lean`) and `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`).
- Cross-roadmap citations resolved on main, 4: ModularCurvesPartII §1.3 (degree `[Λ′:uΛ]`); EllipticCohomology Layer 1 (ordinary height 1 and supersingular height 2 strata, `p = 2, 3` included; `C[p^∞]` connected at supersingular points); EllipticCurves Layer 3 (geometric supersingularity and its invariance under base change); ComplexMultiplicationAndExplicitReciprocity §5.1 (ordinary split and supersingular non-split reduction).
- The record: the README at `c5393aa` against the head: no heading, layer, section or lettered item removed, renumbered or retitled; the diff adds paragraphs and the statements 6.4 (f), 6.5 (d), and rewrites the definition of `F_c` with the same polynomials.
- Dependency check on this head: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line. EllipticCohomology, the one new supplier, is on main.
- Automatic checks: all passed on this head. No file outside `TauCetiRoadmap/ShortGRH/` changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning at line 47. The file is identical to the merge base, so its one headline, its binders (the elaborated type has every hypothesis of the README statement) and the earlier one-tactic probe were not redone.
- Downstream use: not repeated (a review of the change; the headline statements and `Suggested.lean` are unchanged).

Overlap check: read DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, EllipticFunctionsLiouvilleTheory; the change adds no owned object. Heights of elliptic formal groups stay with EllipticCohomology Layer 1, Deuring's criterion with ComplexMultiplicationAndExplicitReciprocity §5.1, the division polynomials with Mathlib; each is cited, not restated.

Source independence: changed passages only. 5 passages compared with 3 sources (the converse in 4.2 and 6.4 (f) with Blake Thm 1.1 and Bluher Props. 3.2, 6.1; the new sentence of 5.3 and 6.5 (d) with MilneCM Thm 9.17); none shared beyond formulas and the short statement of Deuring's criterion. Largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 place the route's results in the classical theory of CM elliptic curves: the main theorem of complex multiplication (Shimura 1971; Milne 2020, Thm 9.17), Deuring's criterion (Blake, Thm 1.1), Siegel units (Kubert–Lang) and the Chowla–Selberg formula (Selberg–Chowla 1967), used by the family's zero-free-region argument. Rests on the README's summary, MilneCM and Blake.

## Not verifiable

- Kubert and Lang, *Modular Units*: the unit criterion that the new sentence of 3.1 attributes to the Origin; no open copy. The annihilators it quotes were computed (table).
- Shimura 1971, Thm 5.4 (5.3, 6.5); Selberg–Chowla 1967 and Siegel 1961 (5.1, 5.4, 6.6): no open copy; untouched by the change.
- Lubin–Tate, *Formal complex multiplication in local fields* (named in 4.1's new paragraph): not read; the paragraph's mathematics was computed (table).
- NIST DLMF §§20.7, 23.10 (Origin of 1.6, untouched): not reopened this round; the rewritten definition of `F_c` was checked against Mathlib instead.

## Source issues

- none

## For the human reviewers

- Texts cited by untouched sections could not be read: Shimura 1971 (5.3, 6.5), Selberg–Chowla 1967 and Siegel 1961 (5.1, 6.6), Kubert–Lang (2.2, 3.1). The changed passages were compared with MilneCM, Blake and Bluher only.
