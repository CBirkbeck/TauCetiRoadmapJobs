<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39227#issuecomment-7861919580 -->
Review (claude) of d9f2033

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, none shared; largest share AAC26, 42 of 42 source lines; contents compared with AAC26 (file list of its folders): independent.

**Research link:** Layers 1–8 formulate, as mathematics, the framework of filtered binary forms, Frobenius limits and degree bounds for sections of the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups; rests on the README's References and the source files read. No refereed statement of these results was found.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (arithmetic geometry of filtrations and heights). No cited author matches the submitting account.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The averaging identity 6.2(e) is false: the average over θ of `J_g(𝔟; disc_(1,θ)(z))` is `J_g(𝔟; z) − rank 𝔟/2`

   An implementer who states 6.2(e) as written (line 794) states a false theorem, and the route of 6.2(b) (line 804, "the correction terms … contribute −rank J_q/2 to both pairings. So t_q(z) = ∫_0^1 t_q(disc_(1,θ)(z)) dθ exactly") cannot be carried out. The Conventions (line 40) and ContinuousRankLatticesAndFiltrations §3.3(b) give `disc_(δ,θ)(y)` the value `y_(θ + δ⌈(a − θ)/δ⌉)` at a, that is `(s ↦ θ + δ⌊(s − θ)/δ⌋)∘y`: every jump is rounded *down* to the grid θ + δℤ. Averaged over θ ∈ [0, 1] a jump therefore moves down by 1/2, and nothing compensates, because the term `⟨1_(J_q), Π_q 0⟩` of t_q is not discretised.

   Two witnesses, with 𝔟 = const S and 6.2(c) (`J_g(const S; z) = ⟨1_S, z⟩`, `J_g(𝔟; const_c) = c·rank 𝔟`):

   - z = 0 = const_0. For 0 < θ < 1, `disc_(1,θ)(const_0)` has value W at a exactly when `θ + ⌈a − θ⌉ ≤ 0`, that is `a ≤ θ − 1`; so it is `const_(θ−1)`, and `J_g(const S; const_(θ−1)) = (θ − 1)·rank S`. The right side of (e) is `∫_0^1 (θ − 1)·rank S dθ = −rank S/2`; the left side is `J_g(const S; 0) = 0`.
   - z = const_(1/2). `disc_(1,θ)(const_(1/2)) = const_θ` for θ ≤ 1/2 and `const_(θ−1)` for θ > 1/2; the right side is `(1/8 − 1/8)·rank S = 0`, the left side `rank S/2`.

   In general, for each q the layer cake (ContinuousRankLatticesAndFiltrations §8.1(b)) gives `∫_0^1 ⟨1_(J_q), Π_q(disc_(1,θ)(z))⟩ dθ = ⟨1_(J_q), Π_q z⟩ − rank J_q/2`: on (θ + n − 1, θ + n] the level is that of Π_q z at θ + n (as the route says), but the correction `[b ≤ 0]·rank J_q` meets the interval with n = 0 in length 1 − θ, which averages to 1/2 and is not matched on the other side. Dividing by q, `∫_0^1 t_q(disc_(1,θ)(z)) dθ = t_q(z) − rank 𝔟/2`.

   The source states the identity with the shift inside and offset 0 (AAC26, SF/PullEqMul.lean lines 42–43), and that form is exact. The smallest change: in (e) write

       J_g(𝔟; z) = ∫_0^1 J_g(𝔟; disc_(1,0)(shift_θ(z))) dθ,

   and in the route of (b): "On (n − 1, n] the level of Π_q(disc_(1,0)(shift_θ(z))) is ∏_i z_(n−θ−i), the level of Π_q z at n − θ ∈ (n − 1, n]; as θ runs over [0, 1) and n over ℤ, n − θ runs over ℝ, and the correction term [b ≤ 0] is constant on each (n − 1, n], so t_q(z) = ∫_0^1 t_q(disc_(1,0)(shift_θ(z))) dθ exactly." The existence step then needs no shift law: for z equal to W below −A and 0 above A, `disc_(1,0)(shift_θ(z))` has integer steps within ⌈A⌉ + 1. (Equivalently keep `disc_(1,θ)` and add `+ rank 𝔟/2`.) Tested on the witnesses: `disc_(1,0)(shift_θ(const_c)) = const_⌊c+θ⌋`, and `∫_0^1 ⌊c + θ⌋ dθ = c` for c = 0 and c = 1/2 (and for every real c). The extension of the bound in (f) "by (c) and (e)" goes through with the corrected identity, since `⟨1_F, z⟩ = J_g(const F; z)` satisfies the same one. The plan file carries the same statement twice (the statement of 6.2 and its averaging item) and needs the same change.

**Summary.** All nine remarks of the first review are repaired, and the repaired passages are true on the instances that refuted the originals. One stated result that the first review did not compute is false: the averaging identity 6.2(e) is off by `rank 𝔟/2` under the discretisation convention the README itself fixes, and one sentence of the route of 6.2(b) asserts the same wrong equality. The rest of the design recomputes correctly; there are two small corrections and one format note, none blocking.

## C01 — The route of 7.3(2) writes `G_f(z, R)` where the radius must grow with f

Line 1047 says "d(Fr_f, G_f(z, R)) ≤ … and G_f(z, R) does not depend on f by 7.2(b)". G_f(w, R) is defined when every `p^f·w_v` has integer steps within R (7.2), and for z with integer steps within R the dilation `p^f·z` has them within `p^f·R`, not within R (z = const_1, R = 1: `p·z = const_p`). 7.2(b) reads `G_(f+e)(w, q^e·R) = G_f(w, R)`. Write `G_f(z, p^f·R)`, which equals `G_0(z, R)` for every f.

## C02 — The source line of 1.2 locates (f) in a file that states the truncation only for families

Line 107 gives SF/PullEqFam.lean for 1.2(f). That file states the truncation law for the jets of a saturated family (its lines 32–33), which is 2.3(c). The jet map of a single form as truncation composed with the local-coefficient matrix, which is 1.2(f), is the definition in SF/Frobenius.lean (line 46), already cited on the same line for the matrix. Cite SF/Frobenius.lean for (f).

## N01 — Two Dependencies sentences give ranges wider than the Needs lines

"4.6 uses 1.2 and 4.1–4.5" (line 573) against Needs 1.2, 4.1, 4.4, 4.5; "6.7 uses 5.4 and 6.3–6.6" (line 979) against Needs 5.4, 6.3, 6.5, 6.6. The extra sections are implied by listed ones; the two lists could agree.

## Verified sound

**The first review, remark by remark.**

- F01, repaired. Line 1106: "rounding const_(1/2) down to const_0"; line 975: "an equality at c = h_E = const(z) and strict for the tautological filtration against z = 1_L with L ≠ K·(0, 1)". Recomputed: `disc_(1,0)(const_(1/2))_a = W` iff ⌈a⌉ ≤ 1/2 iff a ≤ 0; `T_E(c) = δ − 1 = −1 < 0 = gp(c, h_E)`.
- C01, repaired. Line 1005 cites LC/PowIdentity.lean for the levels, (a) and (b), and LC/ValuationBound.lean for (b) at a Frobenius datum and at p^i. Opened: PowIdentity.lean lines 39–40 (levels), 52–54 (a), 98–100 (b); ValuationBound.lean lines 33–40.
- C02, repaired. Line 217: "ϱ·e − C ≤ rank 𝔟(e) ≤ ϱ·e + C"; line 631: "These are bounds ρ_e·e′ ± C for e′ ≥ e". On the refuting instance (one point, R = 1, z = 1_S, e = 1): `e′·rank S ≤ rank H_1(e′) ≤ (e′ + 2)·rank S`, C = 2·rank S, conclusion rank S = ρ_1.
- C03, repaired. Line 319: "Among the forms of degree p·m, that is in Form_(pm+1), where e_0 = m + 1 and s_0 = 0 … In Form_(pm) they are the Y^(p−1)·F_0(X^p, Y^p) instead." For e = pm: e_0 = m, s_0 = pm − 1 − p(m − 1) = p − 1.
- C04, repaired. Lines 968 and 1083: "a third line ℓ₃, distinct from ℓ₁ and ℓ₂", with "for ℓ₃ = ℓ₁ it reads 1 + 0 ≤ 1".
- C05, repaired. Line 805 cites ContinuousRankLatticesAndFiltrationsPartII §8.1(a) with φ = id and ψ(s) = s + a; line 1299 quotes (a), (d), (e). §8.1(a), (d), (e) read at the open head.
- N01, N02, N03, repaired. Line 983 (one numbering (1)–(10)); line 1254 ("the planned roadmap"); Needs of 3.1 (1.1), 6.2 (1.2), 6.6 (1.3), 7.1 (5.1), all pointing backwards.

The repaired pattern (an Examples line against its Checks) was compared in all eight layers: no other mismatch.

**Principles.** No route-specific shortcut (8.1(a) characterises the primes with reduced data; 8.2 holds for every finite set of primes off supp ν); no re-planned roadmap; supply in one direction; no copied passage; no algorithm. No gap token and no "must provide" line: product filtrations are stated in 6.1 as a section of its own, with the sentence naming ContinuousRankLatticesAndFiltrationsPartII Layer 8, which is the rule for a supplier that is still a pull request.

**Dependency check** (output):

    candidate: HeightsOfFilteredBinaryForms is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
    depcheck: 48 roadmaps, 166 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Sources: the seeded sample (15 targets; 25 files of AAC26 read at commit 91ea0fd).** The author flagged no locator as unverified.

- 1.2: SF/FreeAlgebraLePow2.lean lines 51–52 (c), 100–101 (d), 87–88 (e); SF/Frobenius.lean lines 33–34, 46. Holds; (f) is C02.
- 1.3: SF/TendstoCofinite.lean lines 46–47 (rank A = rank ev_p(A) + rank of the preimage under p₂X − p₁Y). Holds.
- 3.1: SF/TendstoCofinite.lean lines 91–93 (a), 125–126 (b, with `Infinite K`). Holds.
- 5.1: SF/Data.lean lines 36–37 (the hull, with min(e, 2ΣR + 1)); SF/SaturatedHull.lean lines 204, 217, 223, 228, 233, 239. Holds.
- 5.2: SF/OtherEqOfForallGeIff.lean lines 68, 71; SF/SaturatedHull.lean line 325. Holds.
- 5.5: SF/OtherEqOfForallGeIff.lean lines 109–117 (radii); SF/SubSat.lean lines 23–26, 86–87 (shifts). Holds.
- 5.7: SF/SubSat.lean lines 93–94, 47–49; SF/ValueEqZero.lean lines 25–26, 125–126; SF/SaturatedHull.lean lines 338–339. Holds.
- 6.2: SF/SaturatedFiltration.lean lines 20–28; SF/PullEqMul.lean lines 33–34, 38, 42–47, 51, 59–63, 72–76. Holds for (a)–(d) and (f); (e) is R01 (the source's form differs from the README's).
- 6.3: SF/SaturatedFiltration.lean lines 63–64; SF/LimUnderLeMatrix.lean lines 27–40, 50–51; SF/SqrtBound.lean line 72. Holds.
- 6.5: SF/PullEqFam.lean lines 41–45 and SF/ConstSubSub.lean lines 56–68 (a); SF/ValueEqZero.lean lines 72–73, 133–135; SF/Data.lean lines 41–42. Holds.
- 6.6: SF/StepBound.lean lines 53–54, 65–66; SF/ValueEqZero.lean lines 83–84, 103–104, 114–115. Holds.
- 6.7: SF/ValueEqZero.lean lines 151, 157, 159. Holds.
- 7.2: PLC/OneCoordSub.lean lines 28–41; BSF/TendstoFinsetSumOnePoint.lean lines 38, 52, 69–70, 106–107, 114–115; PLC/DetNeZeroOnePoint.lean lines 78–80, 88–94. Holds.
- 7.3: BSF/TendstoFinsetSumOnePoint.lean lines 124, 137, 148, 153; PLC/AppRangeCondition.lean lines 34, 37, 55, 61. Holds.
- 8.1: MDD/ScalarColumnImage.lean lines 44–53; FH/TruncTerm.lean lines 26–32, 54–55, 88–89, 113, 128–130, 143; FH/LogDegCondition.lean lines 19–33; FH/EHp.lean line 21. Holds.

**Adversarial table** (values computed in this round; the first review's rows with values stand for the text no repair touched).

| statement | instance | computed | result |
|---|---|---|---|
| 6.2(e) | 𝔟 = const S, z = const_0 | left 0; right ∫(θ − 1)·rank S = −rank S/2 | false (R01) |
| 6.2(e) | 𝔟 = const S, z = const_(1/2) | left rank S/2; right 0 | false (R01) |
| 6.2(e), repaired form | const_c, c = 0, 1/2, n + r | ∫⌊c + θ⌋ dθ = (1 − r)n + r(n + 1) = c | true |
| 6.2(b), integer steps | level of Π_q z on (n − 1, n], R ≤ n ≤ q − R | 0^(n−R) × ∏_(j<2R) z_(R−j) × W^(q−n−R); difference with Π_q 0 is rank(J_(2R) ∩ Λ) − R·rank 𝔟 | agrees |
| 6.2(c), constants | 𝔟 = const S | Σ_i (⟨1_S, z⟩ + i·rank S) − Σ_i i·rank S = q·⟨1_S, z⟩ | agrees |
| 6.2(c), Lipschitz | any z, z′ | (1/q)·(q·rank 𝔟)^(1/2)·q^(1/2)·d = (rank 𝔟)^(1/2)·d | agrees |
| 6.2(f), Check 2 | z = 2·1_L, L = K·(0, 1) | levels L, L, W, W force u_0 = 0: rank 3, J = 1 < 2 | agrees |
| 6.2(f), unit window | jumps at a + 0.3, a + 0.7 | each level of Π_q z constrains one coordinate: 0^m × z_s × W^r | equality holds |
| 6.3, Check 2 | tautological filtration, 1_L | ⟨1_(K·s), 1_L⟩ = 1 at one point, 0 elsewhere; gp = 0 | agrees |
| 6.4, definition and (a) | c_a = const W | J_g(const W; z) = ⟨const_1, z⟩ = m(z); integrand 0 for a ≪ 0 | agrees |
| 6.4(d) | quadruple inequality with pairings | norms cancel; d(x, x′)² ≤ q·gd² | agrees |
| 6.5(b) | from (a), Q = 2ΣR | (e + Q − ΣR)·rank 𝔟 + Σ_v j_v − degree | agrees |
| 6.5, Check | tautological line, z = 1_L, L ≠ K·(0, 1) | rank e − 2, Φ = −1 | agrees |
| 6.6(a), equality | two lines, H_2 = const W | Φ = ⟨1_W, 1_(ℓ₁)⟩ + ⟨1_W, 1_(ℓ₂)⟩ = 2 = rank S(2) − 0·ρ_2 | agrees |
| 6.7(c) (headline) | two lines, h_E = const(const_1) | T_E = 1 + 1 − 0 = 2 = ‖const_1‖² | agrees |
| 6.7, Check 2 (headline) | tautological filtration, one point | T = δ − 1 ≤ 0 = gp, equality iff L = K·(0, 1) | agrees |
| 6.8(a) (headline) | four uses of 6.7 and 6.4(d) | gd² ≤ Σ_v d(z_v, z′_v)·gd | route complete |
| 1.2, Check 1 | g′ = [[1, 0], [1, 1]] | condition gives K·(X + Y) ≠ K·Y | agrees |
| 1.2, Taylor witness | f = X², a | (λ + aY)² gives a², 2a, 1 | agrees |
| 1.3(c) | l(f − g₁) = l_p·g₂ | u = l_p·h, v = l·h | agrees |
| 1.4, Check 2 (headline) | 0 and ∞ | c_0 at ∞ is (−1)^(e+1)·f_(e+1) | agrees |
| 2.2(g), two-sided | mass 1, u ∈ 𝔟(d) | e − d + 1 ≤ rank ≤ e, ϱ = 1, C = d − 1 | agrees |
| 2.5, e_r and s_r | q = 2, e = 4, 5; e = pm | (2, 2), (3, 2); s_0 = p − 1 | agrees |
| 2.5(b) | l^(q) = α^q·X + β^q·Y | nonzero when l is; l^q·f multiplies each F_r | route complete |
| 3.1(b), F_2 Check | e = 4 | rank 5 > 4; (a) reads 5 ≤ 3 + 2 | agrees |
| 3.2(b) | expansion as e → ∞ | t·ϱ − deg − deg′ + deg∧ ≤ t(r + r′) − Σ rank(fib ∩ fib′) − deg∨ | identity holds |
| 4.3(b) (headline) | rank Λ_E | Σ_v Σ_(−R<i≤R) rank (z_v)_i = Σ_v (m(z_v) + R_v·mass) | agrees |
| 4.5(c) | induction step | h ∈ S(e′ − 1), l·h = g₂ ∈ G(e, e′) | route complete |
| 5.3(a) | upper and lower bound | ρ_e·e′ ± C, C = rank S(e) + (2ΣR + e)·ρ_e | 2.2(g) applies |
| 5.3 and 5.4 | two lines, radii 1 | ρ = 0, 2, 2, 2; h_E(p) = const_1; 24 = 2 + 10 + 12 | agrees |
| 5.4(d), second identity | N = ΣR | both sides 2·Σ_(−N<i≤N) (N + i)·r_i | identity holds |
| 5.5, raising a radius | R_v + 1 | S′(e + 1) = λ_v·S(e); n′ = n + 1, or both 0, or (0, 1) with H′_1 = H_0 | agrees |
| 5.5, shifts | radii R + 2·abs(q), R + 2·abs(q) + q | shift_q(z) is W at −(R + 2·abs(q) + q) | data exist |
| 5.7(c), Check | lax map of two lines | ranks 1, 2, 4, 6: 26 − 22 = 4 > 2 | agrees |
| 7.1(a), levels | integer steps within R | (q·z)_(qR−j) = z_⌈R − j/q⌉ = z_(R−⌊j/q⌋); q·z within qR | agrees |
| 7.1(b) | level indices | qΣR − ⌈a⌉ + 1 ≤ q(ΣR − ⌈a/q⌉ + 1) | agrees |
| 7.2(b) | standard matrices | (1, −φ^(−e)a)^(q^e) = (1, −a), with (−1)^q = −1 for additive q | agrees |
| 7.2(d) | dilation of lab_f | both sides have value x_(⌈a⌉/q^f) | agrees |
| 7.3, Check 1 (headline) | const_(1/2) | const_(p^(−f)⌊p^f/2⌋) → const_(1/2) | agrees |
| 7.4(10) | data (g_v·γ) | points γ⁻¹P_v, fibre h_E(γp): FL(γN, z∘γ⁻¹, γs) = FL(N, z, s) | agrees |
| 7.5(9) | f ≥ e | both sides p^(e−f) × the same fibre | agrees |
| 8.1(b) | m = [[1, −1], [0, 1]], e = 3 | rows (1, 1, 1), (0, 1, 2), (0, 0, 1) | agrees |
| 8.2 (headline) | supplier §4.1, card ι = e, card κ = 2ΣR | error 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR) | agrees |
| 8.3, constant | μ = 1, 2 | log 14 ≈ 2.64 ≤ 2.77; log 28 ≈ 3.33 ≤ 11.09; 6·log 2H + 84·log 2μ ≤ 90·log 2Hμ | agrees |
| 8.3(A), ΣR = 0 | k ≥ 1 | z_v = const_0, S(e) = W^e, D_ν(const_0) is an empty sum | agrees |

**Supplier citations** (each section opened as it is now: at the open heads; CATZeroSpaces on main; ArakelovDegreesOnArithmeticGaussianGeometriesPartII in its board package).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ContinuousRankLatticesAndFiltrations §§1.3, 10.2, 10.3 and 12.1 | yes | yes | §1.3(b) joins of directed sets; §10.2 rank–nullity |
| 2.5 | ContinuousRankLatticesAndFiltrations §§9.2 and 10.2 | yes | yes | additivity of rank on products |
| 3.1 | ContinuousRankLatticesAndFiltrations §§1.3 and 10.2 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations §§1.3, 3.3, 8.1 and 10.2 | yes | yes | §3.3(b): the discretisation rounds down, which is what refutes 6.2(e) |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2, 8.1 and 8.2 | yes | yes | §8.1(a) with φ = id, ψ(s) = s + a |
| 6.6 | ContinuousRankLatticesAndFiltrations §§8.1 and 10.2 | yes | yes | |
| 6.8 | ContinuousRankLatticesAndFiltrations §§7.1, 7.2 and 8.1 | yes | yes | §8.1(d): x ≤ y and m(y) ≤ m(x) force x = y |
| 7.1 | ContinuousRankLatticesAndFiltrations §§3.3 and 8.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §§5.2, 6.3 and 12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | |
| 6.4 | CATZeroSpaces §1.3 | yes | yes | on main |
| 8.1 | ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 | yes | yes | (N1)–(N5), (a), (b), (c), (e); (A15)–(A21) and ldef_ℓ |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and its Conventions | yes | yes | open pull request; (D1), (D2); products follow from ⊕ |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3 | yes | yes | board package; §3.3(b), (d) |
| 8.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1 | yes | yes | §4.1: Λ step-generated, t integer, N ≥ 1, s disjoint from supp ν |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1 and 3.3 | yes | yes | |
| 8.4 | ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 | yes | yes | |
| 8.4 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 | yes | yes | |

**Library names** (opened at the pins). Mathlib: `Polynomial.homogenize` (`Algebra/Polynomial/Homogenize.lean`), `MvPolynomial.IsHomogeneous`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Infinite.exists_notMem_finset`, `Filter.cofinite`, `OnePoint`, `add_pow_char_pow`, `PerfectRing`, `frobeniusEquiv`, `Polynomial.expand`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.log`, `ZMod`: all 15 in the files the contracts name. Tau Ceti: `MvPolynomial.linearSubst` (`aeval fun i ↦ ∑ j, C (M i j) * X j`), `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix` (`p.homogSubst n (M * N) = (p.homogSubst n M).homogSubst n N`, a right action), `TauCeti.SpecialLinear.frobeniusBinaryForms` (degree `p * m`, in the range of `MvPolynomial.expand p`, under `CharP k p`), `TauCeti.SpecialLinear.binaryForms`: all 5 in the files named.

**Duplication audit.** Searched main and the open heads for product filtrations, saturated families, jet pairings, hull families, Frobenius limits, local-condition subspaces and integer steps: the hits are other objects (tensor-product filtrations, saturated families of vectors over a valuation ring, inverse Frobenius limits of perfectoid rings). The suppliers name this roadmap as a planned consumer and state none of its objects. No open pull request changes this roadmap or drops an id it cites.

Overlap check: read ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModelsPartII, ContinuousRankLatticesAndFiltrations; nothing shared.

**Completeness.** Every section has hypotheses, a route, a Needs line and a source line; the layers are named by their mathematics and ordered by the Needs lines (1 → 2 → 3, 1 → 4 → 5 → 6 → 7, and 4, 5 → 8). No process words, pull-request numbers or machine paths in the README.

**Headline theorems and downstream use.** A design has no Lean file. Headlines: 4.3, 6.7 with 6.8, 7.3–7.5, 8.2–8.4, each stated in the layers with the summary's hypotheses.

- Downstream use: the slope inequality T_E(c) ≤ gp(c, h_E) with equality at h_E (summary; consumer HeightsOfFilteredBinaryFormsPartII), 6 clauses: K infinite → Layer 6 standing; data E → 4.1; saturated filtration c → 2.6; T_E → 6.5(c) with J_g of 6.4 and ∫degree of 2.6; gp → 6.3; h_E → 5.4. None of them uses 6.2(e) except through the existence of J_g, which the corrected identity gives.
- Downstream use: the Frobenius limit with its laws (consumers PrimePowerFiltrationSystems and its Part II), 6 clauses: K infinite perfect of characteristic p → Mathlib `PerfectRing`, `frobeniusEquiv`; placed data and approximants → 7.2; the limit → 7.3(1); Lipschitz bound → 7.3(4); laws (3), (5), (8) → 7.4; values at all points → 7.3, 7.4(6).
- Downstream use: the master inequality (consumers HeightsOfFilteredBinaryFormsPartII, FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry), 9 clauses: 𝔄 → ArithmeticGaussianGeometriesPartII §5.1; deg → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; integral data, H → 8.1; ν, deg_ν, D_ν → ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3; s disjoint from supp ν → the same §4.1; co_e, Λ_E, S(e) → 4.1; δ_P = ldef_P → ArithmeticGaussianGeometriesPartII §5.1, finite by (D1); λ → Part II Conventions; step-generation of Λ_E and S(e) → 8.1(c).

**Copyright and scope.** The source is Lean code with machine-made names and no prose. Compared: the 15 sampled statements and five further passages (the local coefficients of the Conventions with SF/Frobenius.lean; the definition of 2.6 with SF/SaturatedFiltration.lean; the kernel lemma 4.5(c) with SF/SaturatedHull.lean; lab_f of 7.2 with BSF/TendstoFinsetSumOnePoint.lean; 8.3 with FH/LogDegCondition.lean). No sentence is shared. The source is a flat folder of files, one file serving several layers, so the layers map to no run of it. No table, figure or data is taken over.

Source independence: 20 passages compared with 1 source, none shared; largest share AAC26, 42 of 42 source lines; contents compared with AAC26 (file list of its folders): independent.

Research link: Layers 1–8 formulate, as mathematics, the framework of filtered binary forms, Frobenius limits and degree bounds for sections of the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups; rests on the README's References and the source files read. No refereed statement of these results was found.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (arithmetic geometry of filtrations and heights). No cited author matches the submitting account.

## Not verifiable

- The routes of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1 rest on LatticeSystemsWithRealScalingAndPlaces §§13.3 and 13.5, which the Conventions call outlined; the statements were read, not those routes.
- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- The per-point lemma of 7.1(a), whose route the README calls outlined, was not rederived; its statement was checked on one point and against LC/PowIdentity.lean lines 52–54.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII was read in its board package, not in a pull request of the roadmap repository.

Automatic checks set aside as false positives: the citation of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 reported as found nowhere. That roadmap is a board package, stands earlier in the merge order, and its §3.3 exists and states what is used.

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is an Apache-2.0 GitHub repository (machine-written Lean, unrefereed); `packages/HeightsOfFilteredBinaryForms/sources.toml` records it with class author-page. No Lean file exists yet, so no reuse of its declarations arises.
- Fit: of the seven supplier roadmaps only CATZeroSpaces is on main; five are open pull requests and one is a board package, so the lowest rung is several unmerged roadmaps above the library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d9f2033e0e75dd3d5673c107b0462e44ea69a658", "job": "REV-DESIGN-HeightsOfFilteredBinaryForms~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
