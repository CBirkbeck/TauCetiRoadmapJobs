<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39227#issuecomment-7862680331 -->
Review (claude) of 0b5912c

Verdict: accepted

**Source independence:** 20 passages compared with 1 source, none shared; largest share AAC26, 42 of 42 source lines; contents compared with AAC26 (file list of its folders): independent.

**Research link:** Layers 1–8 formulate, as mathematics, the framework of filtered binary forms, Frobenius limits and degree bounds for sections of the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups; rests on the README's References and the source files read. No refereed statement of these results was found.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (arithmetic geometry of filtrations and heights). No cited author matches the submitting account.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding, the two small corrections and the format note of the previous review are all repaired, and the repaired passages are true on the instances that refuted the originals. The fifteen sampled targets, the headline theorems and every passage the repairs touched were recomputed and checked against the source files and the supplier sections as they are now; no stated result or sentence was found false. There is one small correction (an equivariance in the outlined route of 7.1 written without the closure hypothesis it needs) and one format note, neither blocking.

## C01 — The equivariance of pullbacks in the route of 7.1(a) holds for families closed under linear forms, not for every graded family

The outlined route of the per-point lemma (7.1(a), "Equivalently, it is the equivariance γ·pull_q(𝔟) = pull_q(γ^(q)·𝔟) of pullbacks under substitution") names no hypothesis on 𝔟, and 2.5 defines pull_q for every graded family. An implementer who states the equivariance at that generality states something false. Take q = 2, K of characteristic 2, γ = [[1, 1], [0, 1]] (so γ^(2) = γ), and the graded family with 𝔟(1) = W, 𝔟(2) = 0. In degree 3, e_0 = 2 and e_1 = 1, so pull_2(𝔟)(3) = {f_1·XY}; then γ·pull_2(𝔟)(3) = {f_1·(XY + Y²)}, while γ^(2)·𝔟 = 𝔟 and pull_2(γ^(2)·𝔟)(3) = {f_1·XY}. These differ when W ≠ 0.

For 𝔟 closed under linear forms the identity holds: a component X^r·Y^(s_r)·F_r(X^q, Y^q) is sent to (γX)^r·(γY)^(s_r)·(F_r∘γ^(q))(X^q, Y^q), and (γX)^r·(γY)^(s_r), of degree below 2q − 1, splits into residue components whose cofactors are K-valued forms of degree at most 1 in X^q, Y^q, so every new component is a constant or a linear form times some F_r∘γ^(q). The lemma applies it to LC_g(A), which is closed by 1.2(d), so the statement 7.1(a) is unaffected (checked at q = 2, γ as above, 𝔟 = LC_1(A), degree 3: both sides are {h : h_1 ∈ A_0, h_2 ∈ A_1, h_0 + h_2 ∈ A_0}). The smallest change: "the equivariance γ·pull_q(𝔟) = pull_q(γ^(q)·𝔟), for 𝔟 closed under linear forms, …".

## N01 — 8.2 and 8.3(B) take e ≥ 1 where the source bounds e only from above

The source states the bound of 8.3(B) for every e ≤ 2ΣR + 1 (AAC26, FH/LogDegCondition.lean lines 51–56). The case e = 0 is trivial (S(0) = 0, deg 0, and D ≥ 0), so nothing is lost; a Check saying so would let a reader match the two statements.

## Verified sound

**The previous review, remark by remark.**

- F01 (P1), repaired. 6.2(e) now reads "J_g(𝔟; z) = ∫_0^1 J_g(𝔟; disc_(1,0)(shift_θ(z))) dθ", and the route of (b) "Put w_θ = disc_(1,0)(shift_θ(z)). On (n − 1, n] the level of Π_q(w_θ) is ∏_i z_(n−θ−i) … the correction term [b ≤ 0]·rank J_q is constant on each (n − 1, n]". Recomputed: w_θ has value z_(⌈a⌉−θ) at a; for z = const_c it is const_⌊c+θ⌋ and ∫_0^1 ⌊c + θ⌋ dθ = n(1 − r) + (n + 1)r = c for c = n + r; [n − θ ≤ 0] = [n ≤ 0] for integer n and 0 ≤ θ < 1. The source has this form (AAC26, SF/PullEqMul.lean lines 42–43). The new Check ("Shift before rounding in (e)") is true on both of its halves. The plan file carries the same statement.
- C01, repaired. The route of 7.3(2) reads "p^f·z_v has integer steps within p^f·R, so d(Fr_f, G_f(z, p^f·R)) ≤ … and G_f(z, p^f·R) = G_0(z, R) for every f by 7.2(b)". Recomputed at z = const_1, R = 1, p = 2, f = 1: 2·const_1 = const_2 has integer steps within 2, not within 1.
- C02, repaired. The source line of 1.2 reads "SF/Frobenius.lean for the local-coefficient matrix and for (f)"; the truncated matrix is AAC26, SF/Frobenius.lean line 46.
- N01, repaired. "4.6 uses 1.2, 4.1, 4.4 and 4.5"; "6.7 uses 5.4, 6.3, 6.5 and 6.6": both equal their Needs lines.

The repaired pattern (a discretisation applied where the supplier's convention rounds down) was looked for in the rest of the text: 7.2 (the placed fibre and lab_f), 7.2 Checks, 7.3 Checks and 7.4 ("Real shifts c_v are approximated by ⌊c_v·p^f⌋/p^f") all round down, consistently with ContinuousRankLatticesAndFiltrations §3.3(b).

**Principles.** No route-specific shortcut (pullbacks for every additive q; reduced data characterised at every prime, 8.1(a); no good-prime restriction); no re-planned roadmap; supply in one direction; no copied passage; no algorithm. No gap token and no "must provide" line: product filtrations are stated in 6.1 as a section of its own with the sentence naming ContinuousRankLatticesAndFiltrationsPartII Layer 8, the rule for a supplier that is still a pull request; that roadmap's Layers 6 and 8 were read again and state products of CAT(0) spaces and maps of lattices, not product filtrations of Sub(q).

**Dependency check** (output):

    candidate: HeightsOfFilteredBinaryForms is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
    depcheck: 48 roadmaps, 166 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Sources: the seeded sample (15 targets; 24 files of AAC26 read at commit 91ea0fd).** The author flagged no locator as unverified.

- 1.2: SF/FreeAlgebraLePow2.lean lines 51–52 (c, with monotone levels and proportional first rows), 100–101 (d, the condition g₀₀β ≠ g₀₁α is l(P_g) ≠ 0), 87–88 (e); SF/Frobenius.lean lines 33–34 and 46 (f). Holds.
- 1.3: SF/TendstoCofinite.lean lines 46–47 (d, for p ≠ 0), 50–51. Holds.
- 2.5: SF/GradedFamily.lean lines 26–28 (the index count (e + q − 1 − r)/q = ⌈(e − r)/q⌉); SF/Frobenius.lean lines 48–58; LC/ExpandCondition.lean lines 141–144 (b, for a saturated and closed family); SF/PullEqFam.lean lines 74–78 (c, d). Holds.
- 4.3: SF/SaturatedHull.lean lines 71–72 (V·Form_e ⊆ S(e + 2ΣR)), 108–109 (b); FH/ExistsIdealMvPolynomial.lean lines 152, 158. Holds.
- 5.3: SF/SaturatedHull.lean lines 276 (rank H_e = ρ_e), 273 and 298 (b, off the points). Holds.
- 5.6: SF/StepBound.lean lines 73–74, 87 (a); SF/SubSat.lean lines 106–108 (b). Holds.
- 5.7: SF/SubSat.lean lines 93–94 (a), 47–49 (b); SF/ValueEqZero.lean line 125 (c, lax); SF/SaturatedHull.lean line 339 (d). Holds.
- 6.1: SF/SaturatedFiltration.lean line 20 (Π_q z); SF/PullEqMul.lean lines 22, 24, 26–27 (d). Holds.
- 6.2: SF/SaturatedFiltration.lean lines 25–28; SF/PullEqMul.lean lines 33–34, 38–39 (b), 42–43 (e), 44–47, 51 (c), 59–60, 72, 74–76 (d), 62–63 (f, with the hypotheses z_a = W and z_b = 0 for b > a + 1). Holds.
- 6.8: SF/ValueEqZero.lean lines 164, 177–178 (a), 182–183 (b), 192 (c); LC/SqEqSqValueNonnegLe.lean lines 20, 24, 28–30. Holds.
- 7.1: LC/PowIdentity.lean lines 39–40 (levels), 52–54 (a), 66 (level indices), 81–83 and 98–100 (b, the second without a hypothesis on radii); LC/ValuationBound.lean lines 33–40. Holds.
- 7.3: BSF/TendstoFinsetSumOnePoint.lean lines 52, 106–107, 114–115, 137, 148, 153; PLC/AppRangeCondition.lean lines 34, 37, 55, 61. Holds.
- 7.4: PLC/AppRangeCondition.lean lines 47, 50–51, 58 (3), 63 (5), 66, 68 (6), 73–74, 77–78 (7), 80, 85 (8), 106–107, 112–114 (10). Holds.
- 8.3: FH/GeneralTypeAdjoin.lean lines 18–19 (the constant, for e ≤ 3m, R ≤ m, m ≥ 1, H ≥ 1), 80–81 (A), 92–94 (B); FH/LogDegCondition.lean lines 49–56, 63–81. Holds; N01 is the one difference.
- 8.4: FH/GeneralTypeAdjoin.lean lines 57–58 (C), 65–66 (D); FH/LogDegCondition.lean lines 41–42; LDP/HpSumLeSum2.lean lines 92–93. Holds.

**Adversarial table** (values computed in this round).

| statement | instance | computed | result |
|---|---|---|---|
| 1.2(a) | any g | λ′_g(P_g) = g₁₀(−g₀₁) + g₁₁g₀₀ = det g; ev = (det g)^(e−1)·c_0 | agrees |
| 1.2(c), Check 1 | g′ = [[1, 0], [1, 1]], X_0 = K, X_1 = 0, e = 2 | f = c_0(X + Y) + c_1X; condition gives K·(X + Y); at g = 1 it gives K·Y | hypothesis needed |
| 1.2(d), Check 2 | l = λ_g, X_0 = 0, X_j = W | λ_g·w has c_0 = 0, c_1 = w: in LC(2); w ∉ LC(1) = 0 | hypothesis needed |
| 1.2, Taylor witness | f = X², g = [[1, −a], [0, 1]] | (λ + aY)² = a²Y² + 2aλY + λ²: a², 2a, 1 | agrees |
| 1.3(a), Check | a = (1, 1)ᵀ, J = (1 −1), b = (1 0), s = (0, −1)ᵀ | b·a = 1, J·s = 1, J·a = 0, a·b + s·J = [[1, 0], [1, 0]] + [[0, 0], [−1, 1]] = 1 | agrees |
| 1.3(b) | p = 0 | ev_0 = 0 on Form_(e+1), e ≥ 1; l_0 = 0 | p ≠ 0 needed |
| 1.4, Check 2 (headline) | 0 and ∞, q = (1, 1) | g_1 = [[0, 1], [−1, 0]]: λ = Y, λ′ = −X, c_0 = (−1)^(e+1)·f_(e+1) | agrees |
| 2.5, e_r and s_r | q = 2, e = 4, 5; e = pm, pm + 1 | (2, 2), (3, 2); s_0 = p − 1, 0 | agrees |
| 2.5(b), closure under X | r = q − 1 | e_(q−1) = ⌈(e + 1)/q⌉ − 1, new e_0 = ⌈(e + 1)/q⌉: X·F_(q−1) lands in 𝔟(e_0′) | agrees |
| 2.5(d), Check 1 | tautological line, q = 2 | rank pull(4) = 1 + 1, rank pull(5) = 2 + 1; e − rank = 2 = 2·degree | agrees |
| 4.3(b) (headline) | rank Λ_E | Σ_v Σ_(−R_v<i≤R_v) rank (z_v)_i = Σ_v (m(z_v) + R_v·mass); for 1_S: mass + rank S − mass = rank S | agrees |
| 4.4(d) | n(a) at a = −ΣR, ΣR + 1 | 2ΣR + 1 > 2ΣR gives W; 0 gives S(0) = 0 | integer steps within ΣR |
| 5.3(a) | e ≤ 2ΣR + 1, e′ ≥ e | rank S(e) + (e′ − e)ρ_e ≤ rank H_e(e′) ≤ rank S(e) + (e′ + 2ΣR − e)ρ_e; e′ρ_e − rank H_e(e′) ≤ eρ_e − rank S(e) | agrees |
| 5.3, Check 2 | one point | fibre_P(H_e) = z_(R−e+1); ev_P(S(e)) = (det g)^(e−1)·c_0 ∈ z_R | (b) needs p off the points |
| 5.4(d), identity | N = ΣR, r_i = rank y_i | both sides 2·Σ_(−N<i≤N) (N + i)·r_i; mass terms N² − 2N² − N + N² + N = 0 | identity holds |
| 5.6(a) | w ∈ ⋂_v (z_v)_(a_v), j_v = R_v − ⌈a_v⌉ | w·∏λ_v^(j_v) ∈ S(1 + Σj_v); w ∈ h_E(p)_(Σ⌈a_v⌉) ⊆ h_E(p)_(Σa_v) | agrees |
| 5.6(a), k = 0 | empty intersection | W ⊆ (const_0)_0 = W | agrees |
| 5.7(a) | data (g_v·γ) | c^(gγ)(f) = c^g(f∘γ⁻¹); points γ⁻¹P_v; fibre h_E(γp) | agrees |
| 5.7(c), Check | two lines, lax map to V/ℓ × 0 | ranks 0, 2, 4, 6: 24 − 10 − 12 = 2; ranks 1, 2, 4, 6: 26 − 22 = 4 = ‖2·1_U‖² | agrees |
| 6.1(a)–(b) | Π_q 0 and 0^q | measures mass·Σ_(i<q) δ_i and q·mass·δ_0; m = mass·q(q − 1)/2 and 0 | agrees |
| 6.1(c) | criterion of the supplier's §4.2(f) | ‖w‖² = Σ_i ‖x_i ⊞ y_i‖² = ‖∏x ⊞ ∏y‖²; ⟨w, ∏x⟩ + ⟨w, ∏y⟩ = Σ_i (‖x_i‖² + ‖y_i‖² + 2⟨x_i, y_i⟩) = ‖w‖² | applies |
| 6.1(d), Check 2 | const_0, const_1 | q·d² = q·mass | agrees |
| 6.2, one-step identity | x integer steps within ρ, n ≥ 2ρ | Σ_(i<n) rank(S ∩ x_(ρ−i)) = Σ_(−ρ<m≤ρ) rank(S ∩ x_m) + (n − 2ρ)·rank S = ⟨1_S, x⟩ + (n − ρ)·rank S | agrees |
| 6.2(b), integer steps | level on (n − 1, n], R ≤ n ≤ q − R | 0^(n−R) × ∏_(j<2R) z_(R−j) × W^(q−n−R); minus (q − n)·rank 𝔟 gives rank(J_(2R) ∩ Λ) − R·rank 𝔟 | agrees |
| 6.2(e) | z = const_c | w_θ = const_⌊c+θ⌋; average c·rank 𝔟 | true |
| 6.2(e), existence | z = W below −A, 0 above A | w_θ(−R) = z_(−R−θ) = W and w_θ(R + 1) = z_(R+1−θ) = 0 for R = ⌈A⌉ + 1 | integer steps within R |
| 6.2(f), equality | window (a, a + 1] | exactly one integer n with a < n − θ ≤ a + 1: one intermediate level U; rank(J_n ∩ (U × W^(n−1))) = rank(fibre ∩ U) + (n − 1)·rank 𝔟 | equality |
| 6.2(f), Check 2 | tautological line, z = 2·1_L, L = K·(0, 1) | levels L, L, W, W force u_0 = 0: rank 3; J = 3 − 2 = 1 < 2 | strict |
| 6.5(b) | from (a), Q = 2ΣR | rank(…)(e + Q) − (e + Q − ΣR)·rank 𝔟 → Σ_v j_v − degree | agrees |
| 6.7(c) (headline) | tautological filtration, one point, z = 1_L | T = δ − 1 ≤ 0 = gp; equality iff L = K·(0, 1) | agrees |
| 6.8(a) (headline) | four uses of 6.7 | the four ∫degree terms cancel; gd² ≤ Σ_v d(z_v, z′_v)·gd by 6.4(d) | route complete |
| 6.8(b), Check | two lines, y = 1_(ℓ₃) | 0 + 0 < 1·m(1_(ℓ₃)) = 1; ℓ₃ = ℓ₁: 1 + 0 ≤ 1 | agrees |
| 6.8(c) | two lines | (1_(ℓ₁) ∗ 1_(ℓ₂))_c = W for c ≤ 1, ℓ₁ ∩ ℓ₂ = 0 for c > 1: const_1; m = 2 = 1 + 1 | agrees |
| 7.1(a), levels | integer steps within R | (q·z)_(qR−j) = z_⌈R − j/q⌉ = z_(R−⌊j/q⌋); q·z within qR since ⌈a/q⌉ = ⌈⌈a⌉/q⌉ | agrees |
| 7.1(a), lemma at g′ = 1 | f_(qj+r) ∈ A_j | both sides {f : f_i ∈ A_⌊i/q⌋} | agrees |
| 7.1(a), equivariance | q = 2, char 2, 𝔟(1) = W, 𝔟(2) = 0 | {f_1(XY + Y²)} against {f_1·XY} | fails without closure (C01) |
| 7.1(b) | level indices | qΣR − ⌈a⌉ + 1 ≤ q(ΣR − ⌈a/q⌉ + 1), as q⌈a/q⌉ ≤ ⌈a⌉ + q − 1; moments both q·Σ_v m(z_v) | agrees |
| 7.1, points | q additive | (−1)^q = −1 from (X − Y)^q at X = Y = 1, so P_g is the q-th power of P_(g′) | agrees |
| 7.2(b) | level f + e against f | G_(f+e) = q^(−f−e)·q^e·h_E(φ^(−f)s) | agrees |
| 7.2(c) | level F = f + f′ | q^(−F)·Σ_v d(q^F·w_v, q^F·w′_v) = Σ_v d(w_v, w′_v) | agrees |
| 7.3(2) | z integer steps within R | G_f(z, p^f·R) = G_0(z, R) = Fib(N, z, R, s) | agrees |
| 7.3(4) | z′ = 0 | ‖x‖ = d(x, const_0); FL(N, 0, s) = 0 | agrees |
| 7.3, Check 1 (headline) | const_(1/2) | const_(p^(−f)⌊p^f/2⌋) → const_(1/2); equal for p = 2, f ≥ 1 | agrees |
| 7.4(5) | approximants | Σ_v ⟨w_v, u⟩ = q^(−2f)·Σ_v ⟨q^f·w_v, q^f·u⟩ ≤ q^(−2f)·⟨h, q^f·u⟩ = ⟨q^(−f)·h, u⟩ | agrees |
| 7.4(7) | shifts | q^f·shift_c(w) = shift_(q^f·c)(q^f·w); d(shift_c x, shift_(c′) x) = abs(c − c′)·mass^(1/2) | agrees |
| 7.4(10) | data (g_v·γ) | FL(γN, z∘γ⁻¹, γs) = FL(N, z, s) | agrees |
| 7.5(9) | f ≥ e | both sides p^(e−f) × the fibre at φ^(−f)s of (φ^(−f)N, p^f·z∘φ^f) | agrees |
| 8.1(b), Check | m = [[1, −1], [0, 1]], e = 3 | rows (1, 1, 1), (0, 1, 2), (0, 0, 1); 2 ≤ 4 | agrees |
| 8.2 (headline) | supplier §4.1, card ι = e, card κ = 2ΣR, N = (2H)^(e−1) | error 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR); e = 1, ΣR = 1: 15·log 10 | agrees |
| 8.2(b) | trivial ν | Σ δ_P·log P ≤ ΣD + deg(co_e·W^e + Λ_E) + error ≤ ΣD + error | agrees |
| 8.3, constant | μ = 1, 2 | log 14 ≈ 2.64 ≤ 2.77; log 28 ≈ 3.33 ≤ 11.09; 6μ²·log 2H + 84μ²·log 2μ ≤ 90μ²·log 2Hμ | agrees |
| 8.3, Check 2 | e = 3, ΣR = H = 1 | 4·log 2 + 21·log 14 ≈ 58.19 < 62.38 | agrees |
| 8.3(A) | ΣR = 0; k = 0; e = 0 | z_v = const_0, S(e) = W^e, both sides 0 or right side ≤ 0 with log 0 = 0 | agrees |
| 8.3(B) | μ = ΣR | e ≤ 2ΣR + 1 ≤ 3ΣR; dropping −deg(co_e·W^e + Λ_E) ≥ 0 weakens the left side | agrees |
| 8.4, Checks | one point; trivial filtrations | ranks Σ_(j<e) rank z_(R−j) and max(e − ΣR, 0) on both sides: jump 0 | agrees |

**Supplier citations** (each section opened as it is now: at the open heads; CATZeroSpaces on main; ArakelovDegreesOnArithmeticGaussianGeometriesPartII in its board package).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ContinuousRankLatticesAndFiltrations §§9.2 and 10.2 | yes | yes | products distinguished; rank of products |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 2.5 | ContinuousRankLatticesAndFiltrations §§9.2 and 10.2 | yes | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations §§4.3 and 10.2 | yes | yes | |
| 5.7 | ContinuousRankLatticesAndFiltrations §§3.4, 9.4, 12.1 and 12.4 | yes | yes | §12.4(a): a lax morphism preserves rank and W^ι |
| 6.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1, 7.2, 9.2 and 10.2 | yes | yes | §7.2(a): x ∗ const_c = shift_c(x) |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §§1.1, 4.2 and 7.2 | yes | yes | §1.1(d); §4.2(a), (f) |
| 6.2 | ContinuousRankLatticesAndFiltrations §§1.3, 3.3, 8.1 and 10.2 | yes | yes | §3.3(b): shift_c = (s ↦ s + c)∘x and the discretisation rounds down; §8.1(b) |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2, 8.1 and 8.2 | yes | yes | §4.1(d); §8.1(a), (e); §8.2(c), (d) |
| 6.8 | ContinuousRankLatticesAndFiltrations §§7.1, 7.2 and 8.1 | yes | yes | §8.1(d): x ≤ y and m(y) ≤ m(x) force x = y |
| 7.1 | ContinuousRankLatticesAndFiltrations §§3.3 and 8.1 | yes | yes | |
| 7.3 | ContinuousRankLatticesAndFiltrations §6.2 | yes | yes | completeness |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (d) discretisation, (e) truncation |
| 7.4 | ContinuousRankLatticesAndFiltrations §§5.2, 6.3 and 12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | |
| 6.4 | CATZeroSpaces §1.3 | yes | yes | on main |
| 8.1 | ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 | yes | yes | (N1)–(N5), (a)–(c), (e); (A15)–(A21), ldef_ℓ |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and its Conventions | yes | yes | (D1), (D2); the step family |
| 8.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1 | yes | yes | Layer 4 standing: Λ step-generated, t integer; N ≥ 1 real; s disjoint from supp ν |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3 | yes | yes | §3.1(a): D ≥ 0; §3.3(b), (d) |
| 8.4 | ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 | yes | yes | |
| 8.4 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 | yes | yes | |

**Library names** (opened at the pins). Mathlib: `Polynomial.homogenize` (`Algebra/Polynomial/Homogenize.lean`), `MvPolynomial.IsHomogeneous`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Infinite.exists_notMem_finset`, `Filter.cofinite`, `OnePoint`, `add_pow_char_pow`, `PerfectRing`, `frobeniusEquiv`, `Polynomial.expand`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.log`, `ZMod`: all 15 in the files the contracts name. Tau Ceti: `MvPolynomial.linearSubst`, `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix`, `TauCeti.SpecialLinear.frobeniusBinaryForms`, `TauCeti.SpecialLinear.binaryForms`: all 5 in the files named.

**Duplication audit.** Searched main and the open heads again for saturated families, product filtrations, Frobenius limits, jet pairings, hull families, local-condition subspaces and binary forms with coefficients: the hits are other objects (saturated families of minimal surfaces and of formal-group vectors, product filtrations of probability spaces and of fundamental groups, inverse Frobenius limits of perfectoid rings). The suppliers name this roadmap as a planned consumer and state none of its objects. No open pull request changes this roadmap or drops an id it cites.

Overlap check: read ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModelsPartII, ContinuousRankLatticesAndFiltrations; nothing shared.

**Completeness.** All 42 sections carry hypotheses, a route, a Needs line and a source line; the layers are named by their mathematics and ordered by the Needs lines (1 → 2 → 3, 1 → 4 → 5 → 6 → 7, and 4, 5 → 8). No process words, pull-request numbers or machine paths in the README. A design has no Lean file.

**Headline theorems and downstream use.** Headlines: 4.3, 6.7 with 6.8, 7.3–7.5, 8.2–8.4, each stated in the layers with the summary's hypotheses.

- Downstream use: the slope inequality T_E(c) ≤ gp(c, h_E) with equality at h_E (summary; consumer HeightsOfFilteredBinaryFormsPartII), 6 clauses: K infinite → Layer 6 standing; data E → 4.1; saturated filtration c → 2.6; T_E → 6.5(c) with J_g of 6.4 and ∫degree of 2.6; gp → 6.3; h_E → 5.4.
- Downstream use: the Frobenius limit with its laws (consumers PrimePowerFiltrationSystems and its Part II), 6 clauses: K infinite perfect of characteristic p → Mathlib `PerfectRing`, `frobeniusEquiv`; placed data and approximants → 7.2; the limit → 7.3(1); Lipschitz bound → 7.3(4); laws (3), (5), (8) → 7.4; values at all points → 7.3(2), 7.4(6).
- Downstream use: the master inequality (consumers HeightsOfFilteredBinaryFormsPartII, FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry), 9 clauses: 𝔄 → ArithmeticGaussianGeometriesPartII §5.1; deg → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; integral data, H → 8.1; ν, deg_ν, D_ν → ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3; s disjoint from supp ν → the same §4.1; co_e, Λ_E, S(e) → 4.1; δ_P = ldef_P → ArithmeticGaussianGeometriesPartII §5.1, finite by (D1); λ → Part II Conventions; step-generation of Λ_E and S(e) → 8.1(c).

**Copyright and scope.** The source is Lean code with machine-made names and no prose. Compared: the 15 sampled statements and five further passages (integer steps in the Conventions with SF/Frobenius.lean lines 26–27; the pullback of 2.5 with SF/GradedFamily.lean lines 26–28; the definition of 2.6 with SF/SaturatedFiltration.lean lines 37–44; 7.5 with PLC/AppRangeCondition.lean lines 89–97; 8.3 with FH/LogDegCondition.lean lines 49–56). No sentence is shared; what agrees is the formulas. The source is a flat folder of files, one file serving several layers (SF/SaturatedHull.lean serves 1.4, 4.1–4.5 and 5.1–5.4), so the layers map to no run of it. No table, figure or data is taken over.

Source independence: 20 passages compared with 1 source, none shared; largest share AAC26, 42 of 42 source lines; contents compared with AAC26 (file list of its folders): independent.

Research link: Layers 1–8 formulate, as mathematics, the framework of filtered binary forms, Frobenius limits and degree bounds for sections of the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups; rests on the README's References and the source files read. No refereed statement of these results was found.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (arithmetic geometry of filtrations and heights). No cited author matches the submitting account.

## Not verifiable

- The routes of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1 rest on LatticeSystemsWithRealScalingAndPlaces §§13.3 and 13.5, which the Conventions call outlined; the statements were read, not those routes.
- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- The per-point lemma of 7.1(a), whose route the README calls outlined, was checked at g′ = 1, at one substitution in characteristic 2 and against LC/PowIdentity.lean lines 52–54; it was not rederived in general.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII was read in its board package, not in a pull request of the roadmap repository.
- Ownership against open pull requests was checked through the search of the open heads, not by reading each of them.

Automatic checks set aside as false positives: the citation of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 reported as found nowhere. That roadmap is a board package, stands earlier in the merge order, and its §3.3 exists and states what is used.

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is an Apache-2.0 GitHub repository (machine-written Lean, unrefereed); `packages/HeightsOfFilteredBinaryForms/sources.toml` records it with class author-page. No Lean file exists yet, so no reuse of its declarations arises.
- Fit: of the seven supplier roadmaps only CATZeroSpaces is on main; five are open pull requests and one is a board package, so the lowest rung is several unmerged roadmaps above the library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0b5912c1909850575d2c632a8175d307fa7b5349", "job": "REV-DESIGN-HeightsOfFilteredBinaryForms~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
