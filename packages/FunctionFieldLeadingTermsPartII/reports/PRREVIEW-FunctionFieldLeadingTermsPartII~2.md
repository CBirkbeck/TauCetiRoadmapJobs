# Review of FunctionFieldLeadingTermsPartII (pull request #9869 at ccd0601)
**Verdict:** accepted

**Summary.** Accepted: a second, independent pass over the whole roadmap found no finding. The four headline statements, the fifteen sampled targets and the section added to NeronModelsAndSemistableAbelianVarieties agree with the formal library's declarations, with Milne's text and with the supplier sections they cite, and every Check recomputes to the value written. The head is the one the previous review read, so its four small corrections stand unrepaired and are repeated here (a section id that another open pull request also takes, a supplier heading that changed, a Mathlib equivalence to cite, one sentence of the description); there are no format notes, and nothing is left for a human to decide.

## C01 — NeronModelsAndSemistableAbelianVarieties §6.16 is added twice, as two different sections; the second to merge renumbers its addition and its citations.

Pull request 8864 (DivisorClassesOnSurfacesOverFiniteFieldsPartIII, at f01f9a3) adds "§6.16 The localization description over a Dedekind scheme of finite type over `ℤ`" at the end of Layer 6, and its own §2.3 cites that section as §6.16. This pull request adds "§6.16 Connected Néron localization over an open of a curve over a finite field" at the same place, and its route takes the other section as an input, so it merges second and becomes §6.17. Until the README follows, each of its citations of §6.16 (Conventions, 3.10 and its *Needs:* line, the Layer 3 Dependencies, Provenance, Scope and ownership, the contracts, References) would name the localization description, which has no clause (d).

## C02 — The title under which 2.7(c), the *Needs:* line of 2.24 and the contracts cite HeightsRationalPointsAndObstructions §1.20 is not its heading.

At the head of the pull request that adds it (NeronModelsAndHeightsPartII, 37595dd) the heading is "The Néron–Tate pairing over the function field of a curve by Néron models"; the section is stated over any constant field. The README writes "over a global function field by Néron models" in 2.7(c) (line 547), on the *Needs:* line of 2.24 (line 662), which cites the section by layer and title only, and in the contract (line 1503). A reader who searches Layer 1 for that title finds nothing. Use the heading as it is, or cite §1.20 by its id as the Layer 2 Dependencies paragraph does. Clauses (a) and (e), which 2.24 uses, are there.

## C03 — The Laurent-polynomial half of 1.4(a) is in Mathlib and should be cited.

The route of 1.4(a) says "The same for Laurent polynomials" (line 325). Mathlib's `AddMonoidAlgebra.scalarTensorEquiv` (Mathlib/RingTheory/TensorProduct/MonoidAlgebra.lean), `A ⊗[R] R[M] ≃ₐ[A] A[M]` with `scalarTensorEquiv_tmul` giving `a ⊗ p ↦ a • (coefficientwise image of p)`, is that bijection for `M = ℤ`, `R = 𝔽_p`, `A = k_p`, since `LaurentPolynomial R` is `AddMonoidAlgebra R ℤ`. Cite it in the route and under `### From Mathlib`; only `L_p ⊗ k_p ≅ L_p^g` then needs the basis argument written there.

## C04 — The description's validation line says that the diff has no path outside this roadmap's folder, while the head changes `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md`.

The description's validation line gives the number of changed paths outside this roadmap's folder as 0, which reads as if no other roadmap were touched; the head adds 59 lines to that README (the new §6.16). The paragraph above it declares the supplier addition, so the count evidently leaves it out. "No file outside this folder changes apart from the supplier addition to NeronModelsAndSemistableAbelianVarieties" would be accurate.

## Verified sound

**Adversarial table.** Values computed in this round.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Frobenius | `p = 2`, `α³ = α + 1` in `𝔽_8` | `φ = a² `: `φ(α) = α⁴ = α·(α + 1) = α² + α` | as written | none |
| Conventions, fibre sign | `0 → ℤ` in degree 0 | fibre `ℤ` in degree 1; cycle `1 ↦ (0, −1)` | `δ(1) = −1` | none |
| 1.2 (sample) | unit condition on `𝔾_m` | `loc(cT^i) = (i, −i)`; `ker = 𝔽_p^×`; cokernel `ℤ` by `a + b`; `Pic G_p = 0` | exact; library `Condition.low` same data | none |
| 1.3 (sample) | chain of (c) rewritten; `A₁ = 0`, `A₂ = A₃ = 𝔾_m` | `wide(−∂_c z) = −∂cup_n b = cup_n(−∂b) = wide(cup_n endPair u)`; `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×` | signs equal `Exact.boundary`, `Exact.cup_boundary` | none |
| 1.4(a) | `𝔽_(p^m)((u))`; non-periodic series | `𝔽_p((u)) ⊗ 𝔽_(p^m) = 𝔽_(p^m)((u))`, union is `L_p^g`; coefficients in an infinite tower lie in none | true | C03 |
| 1.5(a) | proof redone; `X = M = ℤ`, `f = id` | `(1 − φ)(nz − i y) = 0`, `n(z − φ^d z) = 0`, `z − φ^(nd) z = n c = 0`; control: `1 − id = 0`, `2` not onto `ℤ` | true; hypothesis needed | none |
| 1.5(b) | `p = 2`, `x = α ∈ 𝔽_4`; `a = b = 0` | `z = α²`: `φ(z)x = α·α = z`; `x^q = 0` only at `0` | true | none |
| 1.5(c) / `unitCondition_sound` | coinvariants computed independently | `𝔽_q[[u]]^×/(1 − φ) ≅ 𝔽_p[[u]]^×` by norm (Hilbert 90); transition maps `e`-th powers; colimit uniquely divisible | true; all units fail: `ord` onto `ℤ` | none |
| 1.23 (sample) | `Spec κ`, `F = ℤ`; `F = ℤ/m` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H²(fib hs) = ℚ`; `ℤ/m`: both `ℤ/m, ℤ/m` | good, not quasi-isomorphism; supplier clause covers both | none |
| 2.6 (sample) | `E₀ × 𝕋_p`; `𝔾_m` | `A(𝕋_p) = E₀(𝔽_p) = A_η(K)`; `T + 1 ∉ G_p^×` | Néron property needed; `ratA`, `ratD` as library | none |
| 2.7 | zero family, `e = cT^i` | `ord ι_0 = i`, `ord ι_∞ = −i`, sum `0`; with `ι_∞ = ι_0`: `2i` | matches `Calibration` fields | none |
| 2.8 (sample) | `t(a, b′) = a + 2b′`; `v = 2·id` | strip `ℤ(−2, 1) → Z₀` bijective; second: strip `{2a + b′ = 0}` onto `2ℤ` only | as written; `Band.ses` same three clauses | none |
| 2.24, heights as local orders | `E₀ × 𝕋_p`; units of `N⁰ ×_(ℙ¹) N⁰` | frame `c·T^i`: `i + (−i) = 0` = degree of trivial line; units are `𝔽_p^×` | consistent; §1.20(a), (e) state the extensions | C02 |
| 3.9, arithmetic package (sample) | `n = 1`; zero frame; `h = 1/2` | `frac_1 = 0`; zero maps satisfy all clauses; no integer equals `1/2` | fields equal library `Package`, `Arithmetic` | none |
| 3.10 | `E₀ × 𝕋_p` | `Br(E₀ × ℙ¹) = 0`, `Ш = 0` | consistent with Milne II 5.5 | C01 |
| 3.11 | `z = 1`, `n = 3` | `1/3 ≠ 2/3` | sign seen by pairing clause only | none |
| 3.12 (sample) | `u = (ι_0(T), 1)`; `u = res(cT^i)`, `i = 1`, `n = 4` | orders sum `1`; global: `0`; difference of orders `2`, `frac_4(2) = 1/2 ≠ 0` | steps equal `Proof.lean`; five classes exactly | none |
| 4.13, depth package | `y² = x³ − x` over `𝔽_3` | points `(0,0), (1,0), (2,0), ∞`; `3·(4/3)² = 16/3`; `(4·3^(j−1))² = 16·3^(2j−2)` | matches `Good.card` | none |
| 4.14 (sample) | `𝔾_m`; `𝔾_a`, `e = u⁻¹`, `j = 2, 3, 4` | `((p−1)/p)·p = p − 1`; `cell_1(j) = u^(j+1) + u^(2j−2)`: `u²` at `j = 2`, `u^(j+1)` from `j = 3`; lattice `u^(j+1)` | true; README's "`j ≥ 4`" holds | none |
| 4.15 | `d = 2` on `ℤ`; charts of `ℙ¹` | `1·2 = 2·1`; `#κ^χ·1 = #κ`, `χ = 1`; `P = 0` not a cut | as written | none |
| 4.16 (sample) | line bundle of degree `e`, `d = 1` | `#Q_0·#Q_∞ = p^(j+e₀)·p^(j+e_∞) = p^(e+1)·p^(2j−1)` | formula holds; needs `j ≥ −e_v`, given by the slack | none |
| 4.17 (sample) | `E₀ × 𝕋_3` | `(4/3)·3^j = 4·3^(j−1)` | matches `ar_volume`, `deep_volume` | none |
| 4.18 (sample) | `n = p` on `𝔾_m` | `(1 + u^l k[[u]])^p ⊂ 1 + u^(pl)k[[u]]`; `level(j+γ) ⊄ level(2j−2γ)` iff `3γ < j` | coprimality needed, as `deep_geo_bij` | none |
| 4.19 (sample) | `E₀ × 𝕋_3`, `P ≠ 0` | `P ∉ level(1) ⊇ cell`; `ker loc = 0` | as `deep_torsFree` | none |
| 4.20 (sample) | room inequality; `ℓ = 2, p = 3, N₁ = 12`; `ℓ = p = 2, N₁ = 3, r = 3` | `(C + c)(s₀+1)⁴ ≤ 2^(s₀+1)/2^(N₁+1) = 2^r`; `4 ∣ 3⁵·12`; order `8` needs `2³` | true; library bounds by `v_ℓ(N₁) ≤ N₁` | none |
| 4.21 (sample) | (kills) without finite generation | `p^r·N₁` kills `A(L_p)/ar_v` for any `A(𝕋_p)` | clause (4) of NeronModelsAndHeights §2.2(b) has no hypothesis | none |
| 4.25 (sample) | constant family, any `γ`, `3γ < j` | index `4·3^(j−1)` independent of `γ` | supplier §3.9 defines `deep_(b,γ)` | none |
| addition §6.16 | `U = B`; `z² = T` over `ℙ¹ ∖ {0, ∞}`, `p = 3` | `U = B` gives Milne III 9.2 sequence; class of `T` ramified, images of `(E₀/H)(O_0)` unramified | true | C01 |

**Supplier citations of the changed sections** (every section is new). Read at: FunctionFieldLeadingTerms 8ed44a0, CrystalsAndSyntomicWindows aac8f86, Part VI bf1adea, Part VII 01b9836, AbelianDualityOnTori 149600b, Part II 5da47b8, AbelianDualityAndLifting 205cb48, NeronModelsAndHeights 5ba7b08, Part II 37595dd, DivisorClassesOnSurfacesOverFiniteFieldsPartIII f01f9a3, RankGapsOnThickCrosses 73c59de; the rest on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms §1.27 | yes | yes | (a) |
| 1.1 | NeronModelsAndHeights §1.1 | yes | yes | (a), (b) |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (d)(i), (g) |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | yes | yes | |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | (a) |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (h)–(j), cospan form |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a) |
| 1.2 | SchemeAndStackFoundations Layer 2 | yes | yes | §2.28 at the RankGapsOnThickCrosses head |
| 1.2 | FunctionFieldLeadingTerms §5.18 | yes | yes | (b) |
| 1.2 | AbelianDualityOnTori §1.5 | yes | yes | (a), (c); Check only |
| 1.3 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (c), (e), (j) |
| 1.3 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 1.3 | FunctionFieldLeadingTerms §5.18 | yes | yes | (b), (d) |
| 1.3 | AbelianDualityOnTori §2.8 | yes | yes | (c); Check only |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (a) |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e), (i) |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a), (c) |
| 1.4 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g): soundness in the three clauses of the Lean statement |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (a), (b) |
| 1.5 | AbelianDualityOnTori §1.5 | yes | yes | (a) |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | heading "Lang's theorem and lifting" |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | (c) |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a), (e), (i) |
| 1.23 | SchemeAndStackFoundations Layer 2 | yes | yes | Godement section |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 | yes | yes | §2.7(a) at f01f9a3: torsion stalks, and every sheaf modulo `m` |
| 1.23 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 2.6 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 2.6 | NeronModelsAndHeights §2.2 | yes | yes | (a) |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes | yes | main |
| 2.7 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 2.7 | AbelianDualityAndLifting §3.6 | yes | yes | (a)–(d) |
| 2.7 | AbelianDualityOnTori §1.5 | yes | yes | (c) |
| 2.7 | AbelianDualityOnTori §3.9 | yes | yes | (a) |
| 2.7 | NeronModelsAndHeights §2.3 | yes | yes | (c) |
| 2.7 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b) |
| 2.8 | AbelianDualityOnTori §1.5 | yes | yes | (a) |
| 2.8 | AbelianDualityOnTori §2.8 | yes | yes | (a) |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g): base change sends `ar_v` into `geo_v` |
| 2.24 | NeronModelsAndHeights §2.2 | yes | yes | (a) |
| 2.24 | NeronModelsAndHeights §2.3 | yes | yes | (b), (c) |
| 2.24 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b) |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 | yes | yes | §1.20(a), (e) at 37595dd; heading differs (C02) |
| 2.24 | SchemeAndStackFoundations §3.4 | yes | yes | `picard_excision_sequence` |
| 2.24 | AbelianDualityAndLifting §3.6 | yes | yes | (a), (d) |
| 2.24 | AbelianDualityOnTori §1.5 | yes | yes | (b), (c) |
| 2.24 | AbelianDualityOnTori §3.9 | yes | yes | (a) |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (g) |
| 3.9 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a), (b), (g)–(i) |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | (b) |
| 3.9 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b) |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 3.10 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a)–(c), proved there |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (c): `G_p → K → K_v` is `ι_v` |
| 3.10 | NeronModelsAndHeights §1.1 | yes | yes | (b) |
| 3.10 | NeronModelsAndSemistableAbelianVarieties §6.16 | yes (this pull request) | yes | (d); id shared (C01) |
| 3.10 | SchemeAndStackFoundations Layer 2 | yes | yes | Godement section |
| 3.11 | FunctionFieldLeadingTerms §5.18 | yes | yes | (d) |
| 3.11 | AbelianDualityOnTori §2.6 | yes | yes | (b) |
| 3.12 | FunctionFieldLeadingTerms §5.18 | yes | yes | (c) |
| 3.12 | AbelianDualityAndLifting §3.6 | yes | yes | (c) |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | clause (1), main |
| 3.12 | AbelianDualityOnTori §2.14 | yes | yes | |
| 3.12 | AbelianDualityOnTori §3.9 | yes | yes | (b)–(e): calibrated trace, compatible pairing, duality with `D(U_p)` finitely generated |
| 3.12 | AbelianDualityOnToriPartII §3.12 | yes | yes | (b), given (RE) and with none |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | |
| 3.12 | SchemeAndStackFoundations Layer 2 | yes | yes | §2.28 at f01f9a3, torsion above the non-torsion locus |
| 3.12 | AbelianDualityOnTori §2.8 | yes | yes | (c); Check only |
| 4.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (h) |
| 4.13 | CrystalsAndSyntomicWindows §2.3 | yes | yes | (g) |
| 4.13 | NeronModelsAndHeights §3.4 | yes | yes | (c) |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (c) |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (e), (f) |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (b), (c), (e), (f): levels, lattices, cells, sandwich |
| 4.14 | AbelianDualityAndLifting §1.1 | yes | yes | (g) |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes | yes | §1.13 at the NeronModelsAndHeights head |
| 4.15 | NeronModelsAndHeights §3.4 | yes | yes | (c) |
| 4.15 | SchemeAndStackFoundations §2.6 | yes | yes | main |
| 4.16 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (a), (f), (g) |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (e), (f) |
| 4.16 | AbelianDualityAndLifting §1.1 | yes | yes | (g) |
| 4.16 | NeronModelsAndHeights §3.4 | yes | yes | (b), (c) |
| 4.16 | CrystalsAndSyntomicWindows §2.3 | yes | yes | (g) |
| 4.17 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.17 | NeronModelsAndHeights §2.2 | yes | yes | (b)(4) |
| 4.17 | NeronModelsAndHeights §3.4 | yes | yes | (c) |
| 4.17 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (c), (g) |
| 4.18 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (b)–(e) |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (f): `n·level(l) ≤ level(2l)`; Check only |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (f) |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (c) |
| 4.20 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (f) |
| 4.21 | NeronModelsAndHeights §2.2 | yes | yes | (b): clauses (1), (3), (4) take no hypothesis |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (c)–(e) |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §3.9 | yes | yes | asks the geometric gap only; the README's admissible `γ` has it |
| §6.16 (addition) | NeronModelsAndSemistableAbelianVarieties Layer 6 | yes (f01f9a3, its §6.16) | yes | localization description |
| §6.16 (addition) | ReductiveGroupsPartII §RG2.3.7 | yes | yes | |
| §6.16 (addition) | AbelianSchemesAndArithmeticModuliPartII §F5.1 | yes | yes | |
| §6.16 (addition) | SchemeAndStackFoundations §0.14 | yes | yes | |
| §6.16 (addition) | SchemeAndStackFoundations §1.15 | yes | yes | |
| §6.16 (addition) | SchemeAndStackFoundations Layer 2 | yes | yes | §2.27 at f01f9a3 |

Downstream use: the arithmetic package (3.9(b); what FunctionFieldLeadingTermsPartIII takes at every prime, by the README's consumers). 11 clauses: family → FunctionFieldLeadingTerms §1.27; `IsHeight` → NeronModelsAndHeightsPartII §3.3(b); `D_η(K)` finitely generated → Mathlib `Module.Finite`; sound → CrystalsAndSyntomicWindowsPartVI §1.1(g); near zero → 1.1; torsion-free `ker loc` → Part VI §1.1(i); the frame → Part VI §1.1(h); good, `cup_n` → Part VI §1.1(a), (b); `Splits`, `frac_n` → AbelianDualityOnTori §2.6(b), Conventions; `Q(C)`, `Ш(A_η)` → Part VI §1.1(i), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; `X`, `Y` and the instance → 2.6, 3.12(b).

Downstream use: the depth package (4.13(b); Part III's killing bound and bijectivity at `ℓ ≠ p`). 9 clauses: family → FunctionFieldLeadingTerms §1.27; tangent basis → CrystalsAndSyntomicWindows §2.3(g); `deep_b(j)` → CrystalsAndSyntomicWindowsPartVII §1.1(h); sound → Part VI §1.1(g); near zero → 1.1; volume → NeronModelsAndHeights §3.4(c); `ℓ`-primary part → Mathlib `AddCommGroup.primaryComponent`; `⌊√m⌋` → `Nat.sqrt`; instance and every slack → 4.21(b), 4.25.

Downstream use: `unitCondition_sound` (1.5(c), the Lean headline). 6 clauses: `k_p` → `AlgebraicClosure (ZMod p)`; `k_p((u))`, `L_p` → `LaurentSeries`; `φ` → `frobeniusEquiv` inverse through `HahnSeries.map` (`geomFrob`); returning → `Function.periodicPts`; order `0` → `HahnSeries.order` with `x ≠ 0`; coinvariants → the quotient by the `z / geomFrob p z`, division in the field `LaurentSeries k_p`. All at the pins; the file elaborates.

Overlap check: read AbelianDualityOnTori, FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVII (open, by vocabulary), none on main by vocabulary, NeronModelsAndHeightsPartII (by results); nothing shared. Each lists this roadmap as a consumer of the sections cited and states none of 1.1–4.25. CrystalsAndSyntomicWindowsPartVII §2.8 (Lang on congruence levels `j ≥ 1`) is not 1.5(b) (all units of order `0`), and its §3.9 states tails, not the volumes and killing of 4.25. Clause (d) of the added §6.16 agrees with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(b), which 3.10 says.

- Previous review (same head, accepted, no finding): its corrections C01–C04 are not repaired, the folder being unchanged; each was checked again and stands, with the head of NeronModelsAndHeightsPartII now 37595dd.
- Sources: OAI26lib at commit 25d68c0, 21 files read through the sources service; all fifteen sampled targets agree with their declarations (`Condition.low`; `Preserves`, `Exact`, `Exact.boundary`, `Exact.cup_boundary`; class `HS` with `good`, `qiso`; `ratA`, `ratD`; `Band`, `Band.ses`, `Calibration.exact`, `local_lifts`; `Package`, `Arithmetic`; the instance in `Proof.lean`; `Cost`, `Cost.levels`, `Cost.cell`, `cost_base`; `read_cut`, `lie_euler`; `along_ar`, `ar_volume`, `deep_volume`; `deep_sound`, `deep_geo_bij`; `deep_near`, `deep_torsFree`; `room`, `kill`, `killed_end`; `instPackageOfNeron`). 1.23 and 4.25 have no counterpart there, as the README says. The assembly file's closed terms are as Provenance lists them (OAI26lib assembly file lines 86, 120, 203, 317, 323, 402).
- OAI26TCD printed pages read from the running heads: §1.2 p. 2, §13.1 p. 62, Definition 13.3 p. 63, §13.2.1 and Definition 13.5 p. 64, Definition 13.6 and Lemma 13.7 p. 65, §13.3 p. 67, §13.4 p. 69, §13.4.1 p. 70. MilneADT: I Proposition 3.8 p. 46, II Lemma 5.5 and (5.5.1) pp. 201–202, III Proposition 9.2 p. 295 with proof p. 296 (MilneADT lines 1767, 7365, 10583).
- Library declarations opened at the pins: Tau Ceti `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (`A * B.map σ = B`, `f ≠ 0`), `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`, the instance `subsingleton_cohomology_succ_of_isAffine`, `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`, `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `AddMonoidAlgebra.scalarTensorEquiv`, `LaurentPolynomial`. Names, namespaces and files are as the contracts give them.
- Cross-roadmap citations resolved: the 112 rows above, the comparison citations (SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, GrossZagierAndArithmeticHeights §1.1, HeightsRationalPointsAndObstructions §§0.10, 1.11, 5.13b, NeronModelsAndSemistableAbelianVarieties §6.4b, ResolutionInPositiveCharacteristic §8.1, DivisorClassesOnSurfacesOverFiniteFields §10.6, CrystalsAndSyntomicWindowsPartIV §3.4, CrystalsAndSyntomicWindowsPartVII §§2.8, 3.5, FunctionFieldLeadingTerms §2.7) and the three ids only an open revision defines (NeronModelsAndSemistableAbelianVarieties §§1.13, 2.11, HeightsRationalPointsAndObstructions §1.20), which the merge-order paragraph names. Every supplier is on main or earlier in the merge order; FunctionFieldLeadingTermsPartIII and TransferToTheTorus, named as consumers, are packages on the board.
- Automatic checks: all passed at this head. Rerun: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`; `sections: 0 finding(s)`; no supplier gap; the only change outside the folder is the 59-line addition to NeronModelsAndSemistableAbelianVarieties, whose old lines are untouched. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration: `Suggested.lean` gives one warning, `78:8: declaration uses sorry`. `#check @geomFrob`, `@geoUnits`, `@unitCondition_sound` on a copy keep `(p : ℕ) [Fact (Nat.Prime p)]` and the theorem's four clauses equal 1.5(c). `simp`, `rfl`, `infer_instance` and `decide` do not close the headline: not padding.
- Filed text: 22 sections compared (board issue 45411, §§1–22 with the addition written in §10); departures: none. Citations follow the board's numbering (the family to FunctionFieldLeadingTerms §1.27, the height section to HeightsRationalPointsAndObstructions §1.20, (R₀) to ResolutionInPositiveCharacteristic §8.1); the addition stands at the end of Layer 6, not beside §6.4b, as the rule on additions places it; §22 is the Provenance section. Beyond the filed text: 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b), 4.25, the Milne locators of the addition, and the Lean statement.

Source independence: 21 passages compared with 3 sources (the sampled sections and 1.1, 2.7 against their OAI26lib declarations; Provenance against OAI26TCD §13.2.1, Definition 13.6, Lemma 13.7 and its proof; §6.16 against MilneADT I 3.8, II 5.5, III 9.2), none shared beyond phrases the mathematics forces (at most six consecutive words, OAI26TCD line 3216); largest share OAI26lib, 21 of about 45 locators; contents compared with OAI26lib's folders: independent (its SelmerComplexes folder is spread over Layers 1–3 and Heights over Layers 1–2; the order is forced by 2.8 → 1.3, 1.5, by 3.12 → 2.8, 2.24, and by 4.21 → 4.17–4.20).

Research link: the two packages and the height calibration are the arithmetic inputs of the function-field Birch–Swinnerton-Dyer argument of OpenAI (2026), OAI26TCD §13 with Lemma 13.7, formalised in OAI26lib; the added Néron localization is Milne (2006), Arithmetic Duality Theorems III 9.2 and II 5.5. Rests on the README's Provenance section and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and fit tests for OAI26lib (github.com/openai/math, commit 25d68c0, not refereed), which carries all four headlines (`Arithmetic`, `HeightCalibration`, `Depth.Package`, `units_sound`). Field: arithmetic geometry. No cited author (OpenAI; J. S. Milne) matches CBirkbeck. Lowest rung: Mathlib Laurent series.

## Not verifiable

- What FunctionFieldLeadingTermsPartIII takes from 3.12(b), 4.21(b) and 4.25 (Downstream consumers): that roadmap is a package on the board whose text was not among the files given; it is a consumer, and no statement here rests on it.

## Source issues

- none

## For the human reviewers

- none
