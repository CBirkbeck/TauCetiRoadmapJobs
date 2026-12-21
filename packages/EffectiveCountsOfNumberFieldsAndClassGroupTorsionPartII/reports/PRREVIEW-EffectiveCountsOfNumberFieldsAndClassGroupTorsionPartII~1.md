# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (pull request #7644 at 96e24ea)
**Verdict:** accepted

**Summary.** Accepted with no findings. Every headline theorem, the fifteen sampled targets and every numerical Check were recomputed, and all of them hold. Exact counts confirm the discriminant tallies, the bit margins and the class-group data. There is one small correction (a Check in 10.3 claims more than its example shows) and one format note on the pull-request description. Two things are left for a human: whether maintainers' decision 1 covers Layer 7's notions, which the Alpöge–Anonymous–Claude release names only through its proof steps, and the licence of LSABC26, whose `IsRelativeMinimum` the Lean repeats.

## C01 — The first Check of 10.3 refutes only the bound [L:k], not every bound linear in the degree.

ℚ(√2, √3) has degree 4 and five subfields. That excludes "at most [L:k]" but not, say, 2·[L:k], so the Check's opening sentence claims more than its example shows. Either write "The bound [L:k] is false", or add the family that the cited Tau Ceti count already covers: ℚ(√p₁, …, √p_r) has degree 2^r and one subfield for each subspace of (ℤ/2)^r. That is more than C·2^r for every fixed C once r is large.

## N01 — The pull-request description announces a list of dependencies and then gives none.

The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, …)" goes straight on to the merge order without naming any roadmap. Either name the four suppliers, all on main (EffectiveCountsOfNumberFieldsAndClassGroupTorsion, ArithmeticStatisticsPartI, ArithmeticStatisticsPartIV, ArithmeticGaloisDuality), or drop the sentence.

## Verified sound

| target | what was tested | README value | value computed here | agree |
|---|---|---|---|---|
| 7.1 | δ at √2, μ = X² − 2, u_(a₀) = 1, u_(a₁) = 0 | δ = −√2 | −(2!)²·1/μ′(√2) = −4/(2√2) = −√2 | yes |
| 7.2 | {4+ϑ} and {1, 4+ϑ} at w = 2, c = 0, r = 1 | second slow, first not | a = 1/4 allowed alone, velocity 1/4 has abs 4 > 1; with 1 present abs(a)_2 ≤ 1 | yes |
| 7.6 | ι empty, N = 0 | one row (1, [η]_c); holds iff r ≥ 0 | matrix 1×2, empty family slow iff r ≥ 0; 7.2(ii) gives r ≥ 0 | yes |
| 7.7 | (m(8m+1)+2)^(n+1) < 2^m at m = 50(n+1)², n ≤ 11 | holds, at least 35 bits spare | exact integers: 35.7 bits at n = 0, 164 at n = 1, 6857 at n = 11 | yes |
| 7.7 | (m+1)^k ≤ k^k·2^m route, k = 4(n+1) | 3k² ≤ m | 3·16(n+1)² = 48(n+1)² ≤ 50(n+1)²; chain to (m+1)⁴ checked | yes |
| 7.8 | (g+3)·2^g + g ≤ 2^(3g) | fails g = 1, holds g ≥ 2 | g = 1: 9 > 8; g = 2: 22 ≤ 64; ratio decreasing afterwards | yes |
| 7.9 | hypotheses for 7.11's family at d = 1 | 1800 ≤ 7776; 87 ≤ 7776 | 200·3² = 1800, 6⁵ = 7776; 3·(8+14+6+1) = 87 | yes |
| 7.10 | vel Φ(Z) = −f_T·vel Z₀ | minor triangular mod ϑ | entries (i, i−1) are −ϑ·vel Z_i; column 0 is (−ϑ vel Z₀, 0, …) as Z₁ = 0 | yes |
| 7.10 | coefficient bound for τ_I | ≤ 2^(3(d+1)²) | (d+1)!, 2^(d(d+1)), d! each ≤ 2^((d+1)²); f_T multinomial divides d! | yes |
| 7.11 | d = 1 size counts | 3·t^11 ≤ g₁ | 3·6^11 = 1088391168 ≤ 6^12 = 2176782336 | yes |
| 8.1 | 1 + √3 a relative minimum of ℚ(√3) | yes | norm −2; smaller β would be ±(2+√3)^k with k ≥ 1 and k ≤ 0 | yes |
| 8.2 | m = 4 at p = 2 | pole bound lost | coordinate ∗ gives abs(2c)_2 ≤ 1, so abs(c)_2 ≤ 2 > 2^(1/e) | yes |
| 8.3 | heights and rigidity route | h(z_f) ≤ G_d(2d+1)(h(α)+1) | 7.14 with g = G_d; w(δ) ≤ e^(G_d − R₀)w(α) < w(α) | yes |
| 8.4 | tower step x = d·2^(2σ(s+1)) | x ≤ 2^(σ(s+26)) | d < σ(s) gives x < 2^(3σ(s+1)) ≤ 2^(σ(s+2)) by base §2.9(i) | yes |
| 9.1 (headline) | ℚ(√2), Y = e²√8 | α = 3 + 2√2, h ≤ 1.520 | conjugates 5.83, 0.172 ≤ e⁻¹; h = 0.881 ≤ 1 + (log 8)/4 = 1.520 | yes |
| 9.1 (Lean) | box and height bound | h ≤ 1 + log abs(D)/(2n) | Y₀^(m₀) = eⁿ·abs(D)^(1/2) beats (2/π)^(r₂)·abs(D)^(1/2); h ≤ (m₀/n)·log Y₀ | yes |
| 9.1 (Lean) | generation over k | adjoin k {α} = ⊤ | w₀(α) ≥ 1 > e⁻¹ forces ψ ∈ {φ, φ̄}; hk excludes φ̄ | yes |
| 10.1 (Lean) | ℚ(ζ₈)/ℚ(i), S = {(1+i)} | log 4 ≤ 2.5·log 2; exponent 4 ≤ 5 | N(𝔇_(L/ℚ)) = 2⁸, (1+i)² = P⁴, 8 − 4 = 4; 1 + v_P(2) = 5 | yes |
| 10.1 | wild term | ≤ log lcm(1, …, n) after division | v_P(e_P) = e(P|p)·v_p(e_P); Σ_(P|p) e·f = [L:ℚ] | yes |
| 10.3 (C01) | ℚ(√2, √3) | "a bound linear in the degree is false" | five subfields against degree 4: refutes only [L:k] | see C01 |
| 11.1 | log m + 14σ + 2 ≤ 32σ·log m at σ = m = 2 | holds | 30.69 ≤ 44.36; 32σ³(2σ+1) = 1280 ≤ σ^11 = 2048 | yes |
| 11.3 (headline) | 2(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)), d ≤ 60 | least spare 62 bits, at d = 0 | exact integers: least spare 62 bits, at d = 0 | yes |
| 11.3 | (d+1)(d+79) + 39² = (d+40)² | identity | d² + 80d + 79 + 1521 = d² + 80d + 1600 | yes |
| 11.3 | #U(2, m) | 2^r (m odd), 2^(r+2) (m even) | enumerated fundamental discriminants for every m ≤ 300: no mismatch | yes |
| 11.4 | n ≥ 1 needed | fails at n = 0 | A(·, 0) = 65536; 2³·65536 > 65536 | yes |
| 12.1 | cyclic cubic, disc 49 | floorRoot 2 49 = 7 | largest b with b² dividing 49 is 7 | yes |
| 12.3 (headline) | ℚ(√−5), l = 2 | M = ℚ(√−5, √2), unramified outside 40 | (2, 1+√−5)² = (2); M ramified only at 2, 5 | yes |
| 12.3 | ℚ(√−105), l = 2 | Cl ≅ (ℤ/2)³ | reduced forms of discriminant −420 with composition: h = 8, #Cl[2] = 8 | yes |
| 13.2 | at most two quadratic fields per abs(D), first pair | first pair at 8 | D and −D the only candidates; −3, −4, 5, −7 single; 8 and −8 both fundamental | yes |
| 13.3 | quadratic fields, abs(D) ≤ 10, 10², 10³, 10⁴ | 6, 61, 607, 6086 | exact enumeration: 6, 61, 607, 6086 | yes |
| 13.4 (Lean) | embeddingIndex against base §1.1 | [K:ℚ] − #orbits of τ ↦ γ∘τ | arrowCongr refl γ sends τ to γ∘τ; orbits of zpowers are its cycles | yes |
| 13.5 (headline) | #Cl[3] at −23 and −3299 | 3; 9 with Cl ≅ ℤ/3 × ℤ/9 | composition of forms: h = 3; h = 27, #Cl[3] = 9, #Cl[9] = 27 | yes |
| 13.5 | 2-torsion 2, 4, 8, 16 first at −15, −84, −420, −5460 | as stated | #Cl[2] computed 2, 4, 8, 16; −60, −105 not fundamental | yes |
| 13.5 | exponents of B(2, l, n) | 2025 (l = 2), 2209 (l = 3) | (2·2+41)² = 45², (2·3+41)² = 47² | yes |
| 13.5 (Lean) | B(d, l, n) | A(d·l+1, n) | fieldCountConstant (d·l+1) n = T₄((n+1)^2^((d·l+41)²)), as LSABC26 Statements.lean | yes |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | ord, step, |x|_𝔭 = exp(−ord·step), scaling under restriction |
| 7.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.7 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.8 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.9 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | ord, step, |x|_𝔭 = exp(−ord·step), scaling under restriction |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 7.12 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 7.14 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set; sum, product and counting rules |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | ord, step, |x|_𝔭 = exp(−ord·step), scaling under restriction |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes | yes | lattice Λ_z; (i) the pole criterion with ρ = 1 |
| 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes | slow log tangent vectors and R(g, C, η, H) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes | slow log tangent vectors and R(g, C, η, H) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes | count T₄(σ(s+26))·e^(H/σ(s))·e^(Ση) under 𝒮 |
| 10.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 10.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields of a field of characteristic 0 |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes | σ_X; (i) σ_X(0) = X+2, (iii) bound, (v) tower shift |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes | σ_X; (i) σ_X(0) = X+2, (iii) bound, (v) tower shift |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 12.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 12.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields of a field of characteristic 0 |
| 12.3 | ArithmeticStatisticsPartIV §3.1 | yes | yes | torsion counts h_l(K) = #Cl(K)[l] |
| 12.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 13.5 | ArithmeticStatisticsPartIV §3.1 | yes | yes | torsion counts h_l(K) = #Cl(K)[l] |
| 13.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |
| 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes | torsion counts h_l(K) = #Cl(K)[l] |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮, repeated verbatim as ShortTangentStatement |

- Source locators: all 35 LSABC26 locators of the README resolve to declarations at commit 6b1a33c. Statements were compared with the source's at 19 of them: the 15 sampled targets and 7.1, 7.2, 7.9, 7.12. All support the README as written; 7.10, 9.1 and 10.1 state forms of the roadmap's own, as the README says.
- Library declarations: all 118 backticked Mathlib and Tau Ceti names resolve at the pins. Opened: Mathlib `NumberField.absLogHeight₁` (Mathlib/NumberTheory/Height/NumberField.lean:145), `NumberField.rootDiscr` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:80), `Nat.lcmUpto` (Mathlib/NumberTheory/Chebyshev.lean:210) and `Nat.floorRoot`; Tau Ceti `Valuation.ord_mul` (TauCeti/RingTheory/Valuation/Discrete/Order.lean:156), `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, the wild different bound, `Nat.lcmUpto_le_four_pow`, the Kummer ramification lemma and `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow`.
- Cross-roadmap citations: 62 rows above, in 13 distinct supplier sections; all exist at the merge base a47988c and state what is used.
- Lean: `lake env lean` on Suggested.lean exits 0. The only warnings are 7 "declaration uses `sorry`", one per theorem, with no `set_option` and no sorried data. The elaborated statements were compared with the README. The 11 base definitions repeated in the Lean agree token for token with the base's Suggested.lean; the 7 new definitions match base §§1.1 and 1.2 and ArithmeticStatisticsPartI §0.7.
- Automatic checks: all passed. The citation, fingerprint (no unit changed), signature (no lost binder) and library-match checks are clean; metadata has `topic = "math.NT"` and `core = true`.
- Exact computations: the 13.3 counts; the 7.7 and 11.3 margins; #U(2, m) for m ≤ 300; class groups at −15, −23, −84, −420, −3299 and −5460 by composition of reduced forms.
- Wording: the 35 locators and 6 further passages (prose of 7.6, 7.7, 7.10, 8.2, 10.1, 12.3) were compared with LSABC26. The longest run of consecutive words shared with the 128 cached LSABC26 files is 12 words, a generic sentence about relative heights.

Downstream use: 9.1 `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le`, 5 clauses: number field, embedding, infinite places → Mathlib; IsRelativeMinimum → 8.1 (this roadmap); `IntermediateField.adjoin` → Mathlib; `absLogHeight₁` → Mathlib; `discr` → Mathlib.
Downstream use: 10.1 `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem`, 4 clauses: `rootDiscr` → Mathlib; `Algebra.IsUnramifiedIn` → Mathlib; `Ideal.absNorm` → Mathlib; `Nat.lcmUpto` → Mathlib.
Downstream use: 11.3 `finite_and_ncard_fieldsUnramifiedOutside_le`, 4 clauses: 𝒮 → base §3.1 (`ShortTangentStatement`); U(d, m) → base §1.2 (convention of ArithmeticGaloisDuality §R02.3.1); embedded fields → ArithmeticStatisticsPartI §0.7; A(d, n) → base §1.2 with Tau Ceti `Nat.tower`.
Downstream use: 12.3 `card_pow_eq_one_classGroup_le_pow_mul_ncard`, 3 clauses: #Cl(K)[l] → ArithmeticStatisticsPartIV §3.1 and Mathlib `ClassGroup`; U(d·l, l·abs(disc K)) → base §1.2; its finiteness, which makes `ncard` the count → base §1.2(ii).
Downstream use: 13.2 `finite_and_ncard_embeddedFields_discr_eq_le`, 4 clauses: 𝒮 → base §3.1; embedded fields → ArithmeticStatisticsPartI §0.7; discriminant → Mathlib `NumberField.discr`; A(d, n) → base §1.2.
Downstream use: 13.4 `finite_and_ncard_satisfiesIndexCondition_le`, 5 clauses: 𝒮 → base §3.1; Ind(a) and ind(K, γ) → base §1.1; embedded fields → ArithmeticStatisticsPartI §0.7; discriminant → Mathlib; A(d, n) → base §1.2.
Downstream use: 13.5 `card_pow_eq_one_classGroup_le_fieldCountConstant`, 4 clauses: 𝒮 → base §3.1; #Cl(K)[l] → ArithmeticStatisticsPartIV §3.1 and Mathlib; B(d, l, n) = A(d·l+1, n) → base §1.2(iii); discriminant → Mathlib.

Overlap check: read EffectiveCountsOfNumberFieldsAndClassGroupTorsion, NumberFieldArithmetic and EffectiveBoundsPartII (main); SubspaceTheorem and ArithmeticTensorPrices (#5447, #7134); ExplicitConsequencesOfAbcPartII (#7201). Shared objects, each cited and not restated:
- the counted objects, places, sizes, tangent spaces, rigid points, 𝒮 and the rigid-point count, owned by the base;
- the wild different bound, owned by NumberFieldArithmetic and realised in Tau Ceti.

EffectiveBoundsPartII counts fields of bounded discriminant by Couveignes's method, and ExplicitConsequencesOfAbcPartII bounds discriminants by heights; neither shares a statement with this roadmap. No other pull request changes this roadmap.

Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`
Section check: `sections: 0 finding(s) against a47988c64e2e`

## Not verifiable

- 𝒮 is assumed, as in the base. Its proof in LSABC26 (New/Vojta/TangentVectors/Main.lean) was not checked.
- LSABC26 and the Alpöge–Anonymous–Claude release were read, not built. Whether their proofs compile at the cited commits was not checked.
- One file of the release outside the cached copy could not be read legally. The scope evidence rests on the cached release files of project 11.
- ExplicitConsequencesOfAbcPartII was read as packaged for its port, not at the head of #7201.

## Source issues

- none

Source independence: 35 locators and 6 further passages were compared with 1 source, LSABC26; no passage is shared, and the longest common run is 12 words of generic phrasing. Largest share: LSABC26, 35 of 35 locators. Contents compared with LSABC26: independent. Layers 7, 8 and 10 each draw on three or more of its folders, and the order of the layers is the one the *Needs:* lines force.
Research link: Layer 13 gives explicit forms, conditional on 𝒮, of bounds toward the l-torsion conjecture (Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh), the discriminant-multiplicity conjecture and Malle's upper bound (Malle 2002), as LSABC26 Statements.lean names them. Relative minima go back to Voronoi (1896), per LSABC26 SmallGenerator.lean.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests through the Alpöge–Anonymous–Claude release. Its project 11, Statements/ClassGroupsAndFieldsProved, carries the unramified, discriminant, Malle and torsion counts. Field: number theory. LSABC26 is an unrefereed rewriting of the release, and the PR author matches no cited author.

## For the human reviewers

- Decision 1 and Layer 7. The release carries the five counts, and its proof of them runs through steps named for root speeds, dual roots, separation, integrality, generated fields, discriminants and short tangents. It names no derivative minors, slow sets or relative minima: these appear under these names only in LSABC26's rewriting. Do these notions count as carried by the release, or do they need their own source? Relative minima are classical (Voronoi 1896).
- Licence. Suggested.lean's `IsRelativeMinimum` agrees in name, binder and its three conditions with LSABC26 (github.com/lsernau/abc-lean, src/Lib/NumberField/House/SmallGenerator.lean), stated as a conjunction where the source has a structure. No licence file was read for that repository.
- Every count of Layers 8, 11 and 13 holds under 𝒮, which no roadmap plans to prove.
