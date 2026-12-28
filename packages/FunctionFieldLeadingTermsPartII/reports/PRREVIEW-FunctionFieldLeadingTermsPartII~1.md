# Review of FunctionFieldLeadingTermsPartII (pull request #9869 at ccd0601)
**Verdict:** accepted

**Summary.** Accepted. The mathematics checks out. The arithmetic package, heights as local orders, the depth package and the soundness of the unit condition agree with the formal library at the cited declarations and with every supplier section they cite. The one Lean headline, `unitCondition_sound`, is true as stated and elaborates. I found no finding. There are four small corrections and no format notes: a section id that another open pull request also takes in the same supplier, a supplier title that changed at its head, a Mathlib equivalence that one clause of 1.4(a) should cite, and one sentence of the description. Nothing is left for a human to decide.

## C01 — NeronModelsAndSemistableAbelianVarieties §6.16 is also added by the pull request of DivisorClassesOnSurfacesOverFiniteFieldsPartIII, as a different section; the second to merge renumbers its addition and its citations.

That pull request (8864, at f01f9a3) adds "§6.16 The localization description over a Dedekind scheme of finite type over `ℤ`" at the same place, the end of Layer 6 after §6.15. The connected localization added here takes that section as an input: its route and its *Needs:* line cite it by title. So in practice this addition is the one renumbered, to §6.17. The README would then change everywhere it writes §6.16 for the new section: Conventions, 3.10 with its *Needs:* line, the Layer 3 Dependencies, Provenance, Scope and ownership, the contracts and References.

## C02 — The title by which 2.7(c), 2.24 and the contracts cite HeightsRationalPointsAndObstructions §1.20 is no longer the heading at the head of the pull request that adds it.

At NeronModelsAndHeightsPartII's head (80f6899), the heading of §1.20 reads "The Néron–Tate pairing over the function field of a curve by Néron models". It is now stated over any constant field, with clauses (a) and (e) unchanged in substance. The README writes "over a global function field by Néron models" in three places: 2.7(c) (line 546), the *Needs:* line of 2.24 (line 662), which cites the section by its layer and title only, and the contract heading text (line 1503). A reader who searches Layer 1 for that title finds nothing. Use the current title, or cite §1.20 by id in those three places as the Dependencies paragraph already does. What 2.24 uses still holds.

## C03 — The Laurent-polynomial half of 1.4(a) is already in Mathlib and should be cited there.

1.4(a) asks for a proof that `G_p ⊗_(𝔽_p) k_p → G_p^g` is bijective, and its route says "The same for Laurent polynomials". Mathlib's `AddMonoidAlgebra.scalarTensorEquiv` (Mathlib/RingTheory/TensorProduct/MonoidAlgebra.lean), `A ⊗[R] R[M] ≃ₐ[A] A[M]`, gives it with `M = ℤ`. It sends `a ⊗ p` to `a` times the coefficientwise image of `p` (`scalarTensorEquiv_tmul`). I elaborated `k_p ⊗[𝔽_p] LaurentPolynomial 𝔽_p ≃ₐ LaurentPolynomial k_p` from it at the pin. The fix is to cite it in the route of 1.4(a) and under `### From Mathlib`. Only the Laurent-series half, `L_p ⊗ k_p ≅ L_p^g`, needs the route written there.

## C04 — The description's validation line says no file outside this roadmap's folder changes, but the head changes `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md`.

A pull request may change another roadmap's folder only to add a supplier section, so someone reading that line would conclude the Néron roadmap is untouched and might skip reviewing its new section. The paragraph above the line declares that change as the supplier addition, so the count presumably leaves it out. Saying "no file outside this folder changes apart from the supplier addition to NeronModelsAndSemistableAbelianVarieties" would be accurate.

## Verified sound

**Adversarial table.** Values computed this round.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Frobenius | `p = 2`, `α³ = α + 1` in `𝔽_8` | `a(α) = α²`; `φ(α) = α⁴ = α·α³ = α² + α`; `a(φ(α)) = α⁸ = α` | `φ = a⁻¹` as stated | none |
| Conventions, end maps | `ι_∞(T + T⁻²)` | `T ↦ u⁻¹`, `T⁻² ↦ u²`: `u⁻¹ + u²` | matches NeronModelsAndHeights §1.1 Check | none |
| Conventions, fibre sign | `f = 0 : 0 → ℤ` in degree 0 | fibre is `ℤ` in degree 1; `δ(1) = [(0, −1)] = −1` | matches CrystalsAndSyntomicWindowsPartVI §0.8(a) | none |
| 1.1 near zero | `geo = 0`; constant `E₀ × 𝕋_p`, `P ≠ 0` | `z = 0` reduces to `0`; only lift of `P` is the constant section, reduction `P ≠ 0` | separates; library `NearZero` same clauses | none |
| 1.2 low degree | unit condition on `𝔾_m` | `loc(cT^i) = (i, −i)`; kernel `𝔽_p^×`; cokernel `ℤ` via `a + b`; `Pic G_p = 0`, so `H¹(D) ≅ ℤ` | exact | none |
| 1.3 (sample) | `u_v = res_v(w)`; `A₁ = 0`, `A₂ = A₃ = 𝔾_m` | `endPair(u) = 0` gives `∂b = 0` (b lifts); `H⁰(D₂) = 𝔽_p^×` vs `H⁰(D₃) = G_p^×`, `H¹(D₁) = 0` | signs equal `Exact.boundary`, `Exact.cup_boundary` | none |
| 1.4(a) | series with `c_i` generating `𝔽_(p^(2^i))`; Laurent polynomials | the series lies in no `L_p ⊗ 𝔽_(p^m)`; the polynomial half is `AddMonoidAlgebra.scalarTensorEquiv` | true; half in Mathlib | C03 |
| 1.5(a) (sample) | `X = M = ℤ`, `f = φ = id`; constants of `k̄^×` with `n = p` | `1 − φ^d = 0`, `2` not onto `ℤ`; `z/φ(z) = w^(p−1)` is onto `k̄^×`, so coinvariants are `0` | hypothesis needed; both halves of the proof re-derived | none |
| 1.5(b) (sample) | `p = 2`, `n = 1`, `x = α ∈ 𝔽_4∖𝔽_2`; `a = b = 0` | `z = α²`: `φ(α²) = α`, `φ(z)x = α² = z`; `x^q = 0` only at `0` | true; `artin`, `unit_lang` agree | none |
| 1.5(c) / `unitCondition_sound` | all units `(L_p^g)^×`; `n = p` | `ord` is `φ`-invariant and onto `ℤ`: `ℤ` summand, `2` not onto; elaborated type is the README's four clauses | true; order 0 needed | none |
| 1.23 (sample) | `X = Spec κ`, `F = ℤ`; `F = ℤ/m` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H²(fib hs) = ℚ`, uniquely divisible: good, not quasi-isomorphism; `ℤ/m`: quasi-isomorphism | (a), (b) consistent; GaloisActionOnEtaleCohomology §2.7(a) covers both | none |
| 2.6 | `E₀ × 𝕋_p`; `𝔾_m` | `A(𝕋_p) = E₀(𝔽_p) = A_η(K)`; `G_p^× → K^×` misses `T + 1` | Néron property needed | none |
| 2.7 (sample) | zero family, `e = cT^i`, `h = 0` | `val_0 + val_∞ = i + (−i) = 0`; with `ι_∞ = ι_0`: `2i` | matches `Calibration` fields | none |
| 2.8 bands | `t(a, b′) = a + 2b′`; `v = 2·id` | strip `ℤ·(−2, 1) ≅ Z₀`; with `v = 2`: strip maps onto `2ℤ` | as stated | none |
| 2.24, heights as local orders | `E₀ × 𝕋_p`, `x, y ∈ E₀(𝔽_p)` | frame `c·T^i`: `val_0 = i`, `val_∞ = −i`, sum `0` = degree of trivial line = `h` on torsion | consistent; HeightsRationalPointsAndObstructions §1.20(a), (e) state the extensions | C02 |
| 3.9 (sample) | `n = 1`; zero frame; `h = 1/2` | `frac_1 = 0`; all-zero maps form a package; no integer `z` for `1/2` | one `z` for all `n`, as library `Package.pairing` | none |
| 3.10 (sample) | `E₀ × 𝕋_p` | `Ш(E₀ ⊗ K) = 0` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 Check) so `ker H¹(diffMap) = 0` | matches `Condition.sha [ShaOpen]` | none |
| 3.11 (sample) | `z = 1`, `n = 3` | `frac_3(1) = 1/3 ≠ 2/3 = frac_3(−1)` | `−d` as library's `-(d x y)` | none |
| 3.12 (sample) | `u = (ι_0(T), 1)`; `u = res(cT^i)` | order sum `1` gives `frac_n(1)`; global unit gives `0`; `ord_0 − ord_∞` gives `2/4 ≠ 0` at `i = 1`, `n = 4` | steps (1)–(5) match `Proof.lean` | none |
| arithmetic package, 3.9(b) with 3.12(b) | each class replaced by its owner | (HS) 1.23; Ш class DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; (Rig) AbelianSchemesAndArithmeticModuli §A0.3; duality AbelianDualityOnToriPartII §3.12(b); calibration 2.24 | each section found and states the class; (b) marked T2 | none |
| 4.13 (sample) | `E₀ : y² = x³ − x` over `𝔽_3`, slack 0 | `#E₀(𝔽_3) = 4`; volume `3·(4/3)² = 16/3`; asked `16·3^(2j−2)` = `(4·3^(j−1))²` | matches `Good.card` exponent `(2*j − 1)*d` | none |
| 4.14 | `𝔾_m`; `𝔾_a` with `e = u⁻¹`, `j = 4` and `j = 2` | `p − 1 = ((p−1)/p)·p`; cell = lattice = `u⁵`, index `p⁵`; `j = 2`: `u²` vs `u³` | matches CrystalsAndSyntomicWindowsPartVII §1.1(f) Check | none |
| 4.15 (sample) | `d = 2` on `ℤ`; charts of `ℙ¹`; `P = 0` | `1·2 = 2·1`; `#κ^χ = #κ`, `χ = 1`; `P = 0` gives `χ = 0`, false | matches `Cut`, `mv_cut` hypotheses | none |
| 4.16 | `E₀ × 𝕋_p`, `d = 1`; line bundle of degree `e` with rational basis | `p^(1+2j−1) = p^j·p^j`; general `p^(2j+e) = p^(e+1)·p^(2j−1)` | formula consistent | none |
| 4.17 (sample) | `E₀ × 𝕋_3` | `(4/3)·3^j = 4·3^(j−1)` = index of level `j` | matches `ar_volume` | none |
| 4.18 (sample) | `n = p` on `𝔾_m` | `(1 + u^l k[[u]])^p ⊂ 1 + u^(pl)k[[u]]`; `level(j+γ) ⊄ level(2j−2γ)` when `3γ < j` | coprimality needed; `deep_geo_bij` takes `n.Coprime p` | none |
| 4.19 (sample) | `E₀ × 𝕋_3`, `P ≠ 0` | `P ∉ level(1) ⊇` cell, so `ker loc = 0` | `deep_torsFree` takes finite generation | none |
| 4.20 (sample) | `ℓ = 2, p = 3, N₁ = 12, r = 5`; `ℓ = p = 2, N₁ = 3, r = 3` | `2^(v_2(12)) = 4` kills order 4; `2^3 = 8` minimal for order 8; `K₀(s₀+1)⁴ ≤ 2^(s₀+1)` gives `≤ 2^r` | matches `room`, `kill`, `killed_end` | none |
| depth package, 4.13(b) with 4.21(b) | (kills) without finite generation | `p^r·N₁` kills `A(L_p)/ar_v` whatever `A(𝕋_p)` is | NeronModelsAndHeights §2.2(b)(4) proved with no hypothesis | none |
| 4.25 (sample) | constant family, `γ = 0` and `γ = 5`, `j > 15` | index of `cell_γ(j)` = `4·3^(j−1)` for both | CrystalsAndSyntomicWindowsPartVII §3.9 defines `deep_(b,γ)` | none |
| addition §6.16 | `U = B = ℙ¹`, constant `E₀`; `U = ℙ¹∖{0, ∞}`, torsor `z² = T`, `p = 3` | `Φ_v = 0`, `H¹(B, G) ≅ Ш = 0`; `T` has odd valuation, unramified images even, nonzero in `H¹(K_0, A)` | true; Milne III 9.2, II 5.5 support | C01 |

**Supplier citations of the changed sections** (every section is new; open heads read at FunctionFieldLeadingTerms 8ed44a0, CrystalsAndSyntomicWindows aac8f86, Part VI bf1adea, Part VII 01b9836, AbelianDualityAndLifting f3fbafb, AbelianDualityOnTori 149600b, Part II 5da47b8, NeronModelsAndHeights 5ba7b08, Part II 80f6899, DivisorClassesOnSurfacesOverFiniteFieldsPartIII f01f9a3, RankGapsOnThickCrosses 73c59de; the rest on main 40d2a39).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms §1.27 | yes | yes | (a) families, via Part VII §1.10 |
| 1.1 | NeronModelsAndHeights §1.1 | yes | yes | line, ends |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) conditions |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (d)(i) separated, (g) geometric path |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | yes | yes | families over a window |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | (a) fibre, sign |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (h)–(j), cospan form of (j) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a) sections are morphisms |
| 1.2 | SchemeAndStackFoundations Layer 2 | yes | yes | §2.28 Godement cochains at RankGaps head |
| 1.2 | FunctionFieldLeadingTerms §5.18 | yes | yes | (b) wide map |
| 1.2 | AbelianDualityOnTori §1.5 | yes | yes | (a), (c), Check only |
| 1.3 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (c), (e), (j) boundary |
| 1.3 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 1.3 | FunctionFieldLeadingTerms §5.18 | yes | yes | (b), (d) |
| 1.3 | AbelianDualityOnTori §2.8 | yes | yes | (c), Check |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (a) `ℓ`, returning |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (e), (i) |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a), (c) |
| 1.4 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) soundness |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (a) fixed, (b) returning |
| 1.5 | AbelianDualityOnTori §1.5 | yes | yes | (a) unit condition |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | pro-algebraic form |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 | yes | yes | (c) unique divisibility |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a), (e), (i) |
| 1.23 | SchemeAndStackFoundations Layer 2 | yes | yes | Godement section |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 | yes | yes | §2.7(a) at 8864 head: mod `m` and torsion |
| 1.23 | FunctionFieldLeadingTerms §5.17 | yes | yes | (b) |
| 2.6 | FunctionFieldLeadingTerms §1.27 | yes | yes | generic triple |
| 2.6 | NeronModelsAndHeights §2.2 | yes | yes | (a) mapping property |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes | yes | main |
| 2.7 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 2.7 | AbelianDualityAndLifting §3.6 | yes | yes | (a)–(d) |
| 2.7 | AbelianDualityOnTori §1.5 | yes | yes | (c) Pic trivial |
| 2.7 | AbelianDualityOnTori §3.9 | yes | yes | (a) extension at a point |
| 2.7 | NeronModelsAndHeights §2.3 | yes | yes | (c) identity models |
| 2.7 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b) `IsHeight` |
| 2.8 | AbelianDualityOnTori §1.5 | yes | yes | (a) |
| 2.8 | AbelianDualityOnTori §2.8 | yes | yes | (a) onto on local rings |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 2.24 | NeronModelsAndHeights §2.2 | yes | yes | (a) |
| 2.24 | NeronModelsAndHeights §2.3 | yes | yes | (b), (c) for `N⁰` unconditionally |
| 2.24 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b) |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 | yes | yes | §1.20(a), (e); title changed (C02) |
| 2.24 | SchemeAndStackFoundations §3.4 | yes | yes | excision, main |
| 2.24 | AbelianDualityAndLifting §3.6 | yes | yes | (a) normalised, (d) lifting criterion |
| 2.24 | AbelianDualityOnTori §1.5 | yes | yes | (b), (c) |
| 2.24 | AbelianDualityOnTori §3.9 | yes | yes | (a) |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (g) |
| 3.9 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (a), (b), (h), (i) |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | (b) Splits |
| 3.9 | NeronModelsAndHeightsPartII §3.3 | yes | yes | (b) |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | Ш |
| 3.10 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a)–(c), = library `ShaOpen` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (c) completed fields |
| 3.10 | NeronModelsAndHeights §1.1 | yes | yes | (b) window |
| 3.10 | NeronModelsAndSemistableAbelianVarieties §6.16 | yes (this pull request) | yes | (d); id shared (C01) |
| 3.10 | SchemeAndStackFoundations Layer 2 | yes | yes | Godement section |
| 3.11 | FunctionFieldLeadingTerms §5.18 | yes | yes | (d) |
| 3.11 | AbelianDualityOnTori §2.6 | yes | yes | (b) |
| 3.12 | FunctionFieldLeadingTerms §5.18 | yes | yes | (c) |
| 3.12 | AbelianDualityAndLifting §3.6 | yes | yes | (c) existence given (Rig) |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | main, (Rig) |
| 3.12 | AbelianDualityOnTori §2.14 | yes | yes | top class |
| 3.12 | AbelianDualityOnTori §3.9 | yes | yes | (b)–(e) |
| 3.12 | AbelianDualityOnToriPartII §3.12 | yes | yes | (b) given (RE) |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | |
| 3.12 | SchemeAndStackFoundations Layer 2 | yes | yes | §2.28 torsion section at 8864 head |
| 3.12 | AbelianDualityOnTori §2.8 | yes | yes | (c), Check |
| 4.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (h) deep condition |
| 4.13 | CrystalsAndSyntomicWindows §2.3 | yes | yes | (g) tangent bases |
| 4.13 | NeronModelsAndHeights §3.4 | yes | yes | (c) volume |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (c) finitely many points |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (e) matching, (f) cells |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (b), (c), (e), (f) |
| 4.14 | AbelianDualityAndLifting §1.1 | yes | yes | (g) |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes | yes | §1.13 at 9780 head |
| 4.15 | NeronModelsAndHeights §3.4 | yes | yes | (c) `χ` |
| 4.15 | SchemeAndStackFoundations §2.6 | yes | yes | affine vanishing, main |
| 4.16 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (a) charts, (f), (g) |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (e), (f) |
| 4.16 | AbelianDualityAndLifting §1.1 | yes | yes | (g) any ring |
| 4.16 | NeronModelsAndHeights §3.4 | yes | yes | (b), (c) |
| 4.16 | CrystalsAndSyntomicWindows §2.3 | yes | yes | (g) |
| 4.17 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.17 | NeronModelsAndHeights §2.2 | yes | yes | (b)(4) |
| 4.17 | NeronModelsAndHeights §3.4 | yes | yes | (c) |
| 4.17 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | (c), (g) |
| 4.18 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | (g) |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (b)–(e) descent, Lang on disks |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (f), Check |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (f) |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (c) complete disks |
| 4.20 | CrystalsAndSyntomicWindowsPartVII §2.2 | yes | yes | (f) `n·level(l) ≤ level(2l)`, sandwich |
| 4.21 | NeronModelsAndHeights §2.2 | yes | yes | (b)(4) hypothesis-free |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes | yes | |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §2.3 | yes | yes | (c)–(e) with `BothGaps(γ)` |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §3.9 | yes | yes | `deep_(b,γ)` |
| §6.16 (addition) | NeronModelsAndSemistableAbelianVarieties Layer 6 | yes (8864 head, §6.16) | yes | localization description |
| §6.16 (addition) | ReductiveGroupsPartII §RG2.3.7 | yes | yes | Lang |
| §6.16 (addition) | AbelianSchemesAndArithmeticModuliPartII §F5.1 | yes | yes | |
| §6.16 (addition) | SchemeAndStackFoundations §0.14 | yes | yes | lifting over henselian |
| §6.16 (addition) | SchemeAndStackFoundations §1.15 | yes | yes | torsors as algebraic spaces |
| §6.16 (addition) | SchemeAndStackFoundations Layer 2 | yes | yes | §2.27 henselian cohomology at 8864 head |

Downstream use: the arithmetic package (3.9(b), headline; FunctionFieldLeadingTermsPartIII's input at every prime). 11 clauses: family → FunctionFieldLeadingTerms §1.27; `IsHeight` → NeronModelsAndHeightsPartII §3.3(b); `D_η(K)` finitely generated → Mathlib `Module.Finite`, true for every family by HeightsRationalPointsAndObstructions §5.13b; sound → CrystalsAndSyntomicWindowsPartVI §1.1(g); near zero → 1.1; torsion-free `ker loc` → CrystalsAndSyntomicWindowsPartVI §1.1(i); frame of `C` → Part VI §1.1(h); good, cup → Part VI §1.1(a), (b); `Splits`, `frac_n` → AbelianDualityOnTori §2.6(b), Conventions; `Q(C)`, `Ш(A_η)` → Part VI §1.1(i), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; `X`, `Y` → 2.6; instance → 3.12(b).

Downstream use: the depth package (4.13(b); Part III's killing bound and bijectivity at `ℓ ≠ p`). 9 clauses: family → FunctionFieldLeadingTerms §1.27; tangent basis → CrystalsAndSyntomicWindows §2.3(g); `deep_b(j)` → CrystalsAndSyntomicWindowsPartVII §1.1(h); sound → Part VI §1.1(g); near zero → 1.1; volume → NeronModelsAndHeights §3.4(c); `ℓ`-primary part → Mathlib `AddCommGroup.primaryComponent`; `⌊√m⌋` → `Nat.sqrt`; instance → 4.21(b), every slack → 4.25.

Downstream use: `unitCondition_sound` (1.5(c), the Lean headline). 6 clauses: `k_p` → Mathlib `AlgebraicClosure (ZMod p)`; `L_p`, `k_p((u))` → `LaurentSeries`; `φ` → `frobeniusEquiv` inverse via `HahnSeries.map` (`geomFrob`); returning → `Function.periodicPts`; order → `HahnSeries.order` (with `x ≠ 0` against the junk value); coinvariants → quotient by `z / geomFrob p z` in the field `LaurentSeries k_p`. All are carriers at the pins; the file elaborates.

Overlap check: read FunctionFieldLeadingTerms, AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVII (open, by vocabulary), none on main by vocabulary, NeronModelsAndHeightsPartII and NeronModelsAndHeights (by results); nothing shared: each is a supplier cited by section. The isomorphism `L_p ⊗ k ≅ L_p^g`, which AbelianDualityOnTori asserts in its Conventions with no target, is owned here (1.4(a)). The bands of CrystalsAndSyntomicWindowsPartVII §3.5 are a homonym that the Conventions separate. Clause (d) of the added §6.16 coincides with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(b) as a corollary of (a)–(c), and 3.10 says so.

- Sources: OAI26lib read at commit 25d68c0 in 26 files fetched through the sources service; every sampled target agreed (1.3 `Preserves`, `Exact.boundary`, `Exact.cup_boundary`; 1.5 `coinv`, `artin`, `unit_lang`, `fixed_φL`, `units`, `units_sound`; 1.23 class `HS` with `good`, `qiso`; 2.7 `Calibration`, `HeightCalibration`; 3.9 `Package`, `Arithmetic`; 3.10 `Condition.sha [ShaOpen]`, `Window.endKer`; 3.11 `Condition.assemble`; 3.12 the instance on exactly five classes; 4.13 `Good`, `Package`; 4.15 `Cut`, `mv_cut`; 4.17 `along_ar`, `ar_volume`, `deep_volume`; 4.18 `deep_sound`, `deep_geo_bij`; 4.19 `deep_near`, `deep_torsFree`; 4.20 `room`, `kill`, `killed_end`; 4.21 `instPackageOfNeron`). Neither 1.23 nor 4.25 has a counterpart in the library, as the README says. The closed terms in the assembly file are as Provenance says.
- OAI26TCD printed pages checked: §1.2 and (1.1) p. 2, §13.1 p. 62, Definition 13.3 p. 63, §13.2.1 and Definition 13.5 p. 64, Definition 13.6 and Lemma 13.7 p. 65, §13.3 pp. 67–69, §13.4 p. 69, §13.4.1 p. 70. MilneADT: I Proposition 3.8 p. 46, II Lemma 5.5 with (5.5.1) pp. 201–202 (II §5 is for global fields, function fields included), III Proposition 9.2 p. 295 with proof p. 296.
- Library declarations opened at the pins: Tau Ceti `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`, `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, `…subsingleton_cohomology_of_two_le_of_isAffineOpen`, `…eulerCharBelow`, `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq`, `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`, `Opens.mayerVietorisSquare`, `AddCommGroup.primaryComponent`, `CategoryTheory.ShortComplex.SnakeInput`, `AddMonoidAlgebra.scalarTensorEquiv` (C03).
- Cross-roadmap citations resolved: 112 rows above, plus the comparisons (SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, GrossZagierAndArithmeticHeights §1.1, HeightsRationalPointsAndObstructions §§0.10, 1.11, 5.13b, NeronModelsAndSemistableAbelianVarieties §6.4b, CrystalsAndSyntomicWindows §1.1(k), CrystalsAndSyntomicWindowsPartVII §2.8, ResolutionInPositiveCharacteristic §8.1, DivisorClassesOnSurfacesOverFiniteFields §10.6) and the homonym pointers of the Conventions. Every supplier is earlier in the merge order or on main. The three ids that only an open revision defines (§§1.13, 2.11 of NeronModelsAndSemistableAbelianVarieties, HeightsRationalPointsAndObstructions §1.20) are named in the merge-order paragraph.
- Automatic checks: all passed at this head. Rerun here, the dependency check gave `depcheck: 164 roadmaps, 1110 edges, 0 problem(s)` and the section check `sections: 0 finding(s) against 01b6db9e5158`. The supplier-gap check found no gap.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `78:8: declaration uses sorry`. On a copy of the file, `#check @geomFrob`, `@geoUnits` and `@unitCondition_sound` keep `(p : ℕ) [Fact (Nat.Prime p)]`, and the four clauses equal README 1.5(c). One-tactic probes (`simp`, `simpa`, `exact` with one lemma) fail on the headline, so it is not padding. `metadata.toml` has `topic = "math.NT"` and `core = true`, which is correct.
- Filed text: 22 sections compared (board issue 45411, §§1–22 and the addition of §10); departures: none. Citations follow the board's renumbering, and the family citation follows the text to FunctionFieldLeadingTerms §1.27. §22 is the Provenance section. Beyond the filed text: 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b), 4.25, the two further headlines and the Lean statement.
- Source independence: 22 passages compared with 3 sources: the 15 sampled targets against their OAI26lib declarations; OAI26TCD at §1.2, Definition 13.6, Lemma 13.7 and §13.2.1; MilneADT at I 3.8, II 5.5 and III 9.2. Nothing is shared beyond phrases the mathematics forces (at most six consecutive words, OAI26TCD line 3216). Largest share OAI26lib, 21 of about 38 locators. Contents compared with OAI26lib's folder structure: independent. SelmerComplexes is spread over Layers 1–3 and Heights over Layers 1–2, and the order is forced by 2.8 → 1.3, 1.5, 3.12 → 2.8, 2.24 and 4.21 → 4.17–4.20.

Research link: the two packages and the height calibration are the arithmetic inputs of the function-field Birch–Swinnerton-Dyer argument of OpenAI (2026), OAI26TCD §13 (Lemma 13.7, p. 65), with OAI26lib's assembly file. The Néron localization addition is Milne (2006), Arithmetic Duality Theorems III Proposition 9.2 and II Lemma 5.5. Rests on the README's Provenance section and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and fit tests for OAI26lib (github.com/openai/math, commit 25d68c0, not refereed). It carries all four headlines (`Arithmetic`, `HeightCalibration`, `Depth.Package`, `units_sound`), and its manuscript builds on arithmetic tensor geometry (OAI26TCD §1.3). Field: arithmetic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none. Ownership against the open pull requests was checked in the listed checkouts.

## Source issues

- none

## For the human reviewers

- none
