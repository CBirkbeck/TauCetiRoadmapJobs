# Review of GenusOneCurvesAndJacobians (pull request #3790 at b9fbc8f)

**Verdict:** needs changes

**Summary.** Changes are needed for two findings, both P2 and both sentences inside stated results. In §4.3 the rule `ξ_{−Φ} = −ξ_Φ` is false in degree 4 and has no meaning in degree 2. In §7.2 the sentence on critical models drops the strict henselization and the second alternative in degree 4, so it is false as written. The five findings of the previous review are all repaired. There are also six small corrections and three format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — In §4.3, `ξ_{−Φ} = −ξ_Φ` is false for n = 4 and ill-posed for n = 2; the correct rule is `ξ_{gΦ} = −ξ_Φ` for `det g = −1`.

An implementer who states the bijection of §4.3 with this sign rule (line 926: "Moreover `ξ_{−Φ} = −ξ_Φ`") proves a contradiction in degree 4. With the determinant of Convention 2, `−(Q₁, Q₂) = [−I₂, I₄](Q₁, Q₂)` and `det[−I₂, I₄] = det(−I₂)·det(I₄) = 1`. So `−Φ` is properly equivalent to Φ, and the bijection of the same section gives `ξ_{−Φ} = ξ_Φ`. The stated rule would then force `2ξ_Φ = 0` for every class in `ker Ob_4`, which fails for `ξ = δ(P)` with `2P ∉ 4E(K)`. In degree 2 the model `−(0, g) = (0, −g)` has `c₆ = 32J(−g) = −32J(g)`, so for `J ≠ 0` it is not in the set the bijection is about.

The source states the rule only for n = 5 ([Fi5I], the paragraph after Theorem 6.1, p. 17), where `−Φ = [I₅, −I₅]Φ` has determinant `−1`. It is also right for n = 3 (`[−1, I₃]`). What holds in every degree is: if `det g = −1` then `gΦ` has the invariants `(c₄, c₆)` and `ξ_{gΦ} = −ξ_Φ`, because `γ_g^*ω_Φ = −ω_{gΦ}` (§1.5). Replace the clause by that statement, with `−Φ` as its instance for n = 3 and 5, `(−Q₁, Q₂)` for n = 4 and `(−P, Q)` for n = 2.

## R02 (P2) — In §7.2, "Insoluble minimal models are equivalent to critical models" needs insolubility over `K^sh`, and in degree 4 the source has a second alternative.

As written (lines 1235–1236), with "insoluble" read as in Convention 7 (`C_Φ(K) = ∅`), the bullet is false. Take `K = ℚ_p` with `p ≥ 5`, ε a non-square unit and `g = ε(x² − εz²)² + pz⁴`. Modulo p a primitive solution of `y² = g` needs `x² ≡ εz²` or ε a square, so `C_g(ℚ_p) = ∅`. Over `ℚ_p^nr` the point `(1 : 0 : √ε)` is a solution. Here `I(g) = 16ε⁴ + 12εp` is a unit, so `ℓ(g) = min(⌊0/4⌋, ·) = 0` and g is an integral minimal model of level 0. A critical model is minimal of level at least 1 ([CFS], Lemma 5.4, p. 33), so g is K-equivalent to none.

The sources assume more and, in degree 4, claim less. [CFS], Proposition 5.6, p. 34, takes a `K^sh`-insoluble minimal model: for n = 2, 3 it is `O_K`-equivalent to a critical model; for n = 4 it is K-equivalent to a critical model or to an integral model whose doubling is critical. [Fi5m], Theorem 7.7, p. 19, is stated after replacing K by `K^sh`. Rewrite the bullet with the hypothesis `C_Φ(K^sh) = ∅` and the degree-4 alternative, and cite Proposition 5.6 (already in the locator list) for it.

## C01 — The locator of §4.3 supports the bijection with `ker Ob_n` only for n = 5.

[Fi5I], Theorem 6.1, p. 16, is the case n = 5, over a perfect field of characteristic not 2, 3 or 5; its proof refers to an earlier paper for n = 3. §4.3 states the bijection for `n ∈ {2, …, 5}`, so the cases n = 2 and n = 4 carry no source. The proof sketch in the README covers them, so either say that these two cases are proved here by the same argument, or add a locator (for n = 2, [CF] treats the equivalence of binary quartics with the same invariants).

## C02 — §1.1 defines `G_n` as "`ker det` restricted to the commutator subgroup"; it is the commutator subgroup, and `ker det` is larger.

For n = 3, `[8, ½·I₃]` has `det = 8·(1/8) = 1` and is not in `SL₃`. [Fi], §4, p. 8, takes `G_n` to be the commutator subgroup of `𝒢_n` (for n = 2, the `[1, r, B]` with `B ∈ SL₂`). The groups listed in the parenthesis are right and the ring of invariants is the same for both, so only the defining phrase (line 260) needs changing.

## C03 — Four pointers do not land where they say.

- §7.4 needs "GeometryOfNumbersAndQuadraticArithmetic Layer 0 (reduced bases)". Layer 0 of that roadmap is lattices and covolumes. LLL-reduced bases are its Layer 5 (§5.1, `IsLLLReduced`). It has no Minkowski-reduced bases; IntegralLattices names `IsMinkowskiReduced`.
- §7.3 needs "GlobalNumberFields (class number one rings of integers)", with no section. That roadmap has no item on class number one, and it is missing from the supplier contracts.
- §7.3 cites "[Fi5m], §1, p. 2" for the global statement in degree 5. The remark on number fields of class number one is in the Introduction, p. 1; §1 on p. 2 is the theorem on invariants.
- The docstring of `fisherC4_smul_fisherC6_smul` points at "README §2.7, Checks". The statement it formalises is in the body of §2.7 ("homogeneous of degrees 4 and 6 in the coefficients of Ω"); point there.

## C04 — The module docstring of `Suggested.lean` says the Brauer group of a field is not in the pinned libraries; Mathlib has it.

`BrauerGroup` is declared in `Mathlib/Algebra/BrauerGroup/Defs.lean` at the pin. What the bijection of §4.3 lacks is `H¹(K, E[n])` with the obstruction map `Ob_n`, and Pfaffians (absent, as the docstring says). Name those as the missing carriers (lines 38–40).

## C05 — §7.2 restricts invariance of the minimal level under unramified extensions to n ≤ 4; the source has it for n = 5 as well.

[Fi5m], §2, p. 3, and §7, p. 19, state that the minimal level of a degree-5 model is unchanged by an unramified extension, and the strong minimisation theorem for n = 5 in the same §7.2 rests on it. Write "for `n ∈ {2, …, 5}`" at line 1234, with [CFS], Theorem 3.6, for n ≤ 4 and [Fi5m] for n = 5.

## C06 — The pull request's description of `Suggested.lean` predates §2.7.

The paragraph beginning "`Suggested.lean` states what is statable" lists neither Fisher's invariants `fisherC4`, `fisherC6` of an alternating matrix of quadratic forms nor their invariance and weight theorems. The sentence "Its module docstring names what is not statable at the pins (the Jacobian theorem, invariants of models of degree 3 to 5, `ker Ob_n`, minimisation, the Jacobian fibration)" leaves out the Jacobian theorem in arbitrary degree. Add both.

## N01 — The docstring of `ratFuncMapDegree` in `Suggested.lean` cites "README convention 11"; the degree of a rational function is Convention 10.

## N02 — "The identity degree-five model of `y² = x³ − x`" (§2.4 Checks, line 548) is not a defined term; "the Weierstrass model `π_5`" is meant.

## N03 — In §4.2, "if `C(K) ≠ ∅` then `Ob_n = 0`" (lines 895–896) should read `Ob_n(ξ) = 0`: the map is not zero, the class is.

## Questions for the author

- §3.2 says the Hesse polynomials `𝔇`, `𝔠₄`, `𝔠₆` have coefficients in `ℤ[1/6][c₄, c₆]`. In [FiH], §8, p. 20, `𝔠₆` is defined with the factor `1/(deg 𝔇 · deg 𝔠₄)`, which for n = 5 is `1/240`. Is 5 really absent from the denominators in degree 5? I did not compute the degree-5 Hesse polynomials.

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| Conv. 2, §1.1 groups, `det`, weights (sample; [Fi] §§3–4, Lemma 4.3 p. 8; [CFS] Defs 2.1–2.4) | `[2,0,diag(2,1)]` on `x⁴−y⁴`; `[t⁻²I₂,tI₄]`; `[aI₅,a⁻²I₅]` | det 4, `Q = 4(16x⁴−y⁴)`; det 1 | `μ²·Q∘M = 4(16x⁴−y⁴)`; `I` ratio `−3072/−12 = 4⁴`; `t⁻⁴t⁴ = 1`; `a¹⁰a⁻¹⁰ = 1`; `k = (6−n)d/n` gives 4 for d = 4, 8, 20 | agrees; C02 wording |
| §0.1 `E⟨c₄,c₆⟩`, `E_{I,J}` | general; `x⁴+x²y²+y⁴` | `Δ = 2⁶3⁹(c₄³−c₆²)`; `j = 35152/9` | `16·78732 = 1259712 = 2⁶3⁹`; `(13,70)`, `3888/27 = 144`, `256·2197/144` | agrees |
| §0.2–0.3 scaling, `β_u` | `λ = 1/6`; `(12,0)` vs `(3,0)` | `(6⁴c₄,6⁶c₆)` to `(c₄,c₆)`; not ℚ-isomorphic | `6⁻⁴·6⁴c₄`; `d(X/u²)/(2Y/u³) = uω`; `u⁴ = 4` has no rational root | agrees |
| §1.2 curve of a model (sample; [Fi] Prop 4.6, 5.10, Lemmas 5.16, 5.18) | `γ_{gh}`; `(x²−y²)²`; `xyz` | `γ_{gh} = γ_h∘γ_g`; singular | sources `C_{ghΦ} → C_{hΦ} → C_Φ` compose; rank bound `≤ n−2` is Lemma 5.16(i) | agrees (earlier R01 repaired) |
| §1.3 invariants (headline 1) | `(P,Q)` random integers; Fermat cubic; `y²+xzy = 0` | `c₄ = I(P²+4Q)`, `2c₆ = J(P²+4Q)`; `(0, 5832)`; `(1, −1, 0)` | 20 random models: both identities hold; `H(H) = 108³xyz = 216c₆·xyz`, `c₆ = 5832`; `Δ = −3⁹` | agrees |
| §1.4 Weierstrass models (sample; [Fi] Prop 4.7, 4.13, §6) | `π_5` at `(1:x:y:x²:xy)`; `Q^h` | Pfaffians cut out the curve; `F_{Q^h}` as printed, `I = 16I(h)` | Pfaffians `(0,0,W,0,−W)` or `(0,0,W,0,−xW)`, W the Weierstrass polynomial; `det = 2μ·det₃` matches; `−48bd+192ae+16c²` | agrees |
| §1.5 invariant differential (sample; [Fi] Prop 5.19 p. 22, 5.20–5.23 p. 24) | n = 3, `M = λ·1` | `γ^*ω_Φ = (det g)ω_{Φ'}` | `ω_{λ³U} = λ⁻³ω_U`, `γ^*ω_U = ω_U = λ³ω_{λ³U}`; weights: `(det g)⁴c₄` both sides | agrees |
| §2.4 Jacobian theorem (headline 2; [Fi] Thm 4.4(iii), [CFS] Thm 2.8(iii)) | Weierstrass cubic; Fermat | `X³+1296AX+46656B`; `X³−314928` | `27·48 = 1296`, `54·864 = 46656`; `54·5832 = 314928 = 432·3⁶` | agrees |
| §2.5 `a`-invariants ([CFS] Lemma 2.9, Thm 2.10) | `π_2(φ)`; `P = 0` | `W_a(π_2 φ) = φ`; `16I, 32J, 16Δ` | substituting `l = 0, m = a₁, n = a₃, a = 0, b = 1` returns `a₁…a₆`; Lean `example`s close by `ring` | agrees |
| §2.6 degrees 2–4 (sample; [CFS] Def 2.4) | `−x⁴−y⁴`; `2x⁴−34y⁴`; quadric scaling | `E_{12,0}`; `(−816, 0)`; `Δ(Q) = 2⁻⁸Δ(F_Q)` | `12·(−1)(−1) = 12`; `12·2·(−34)`; `2⁻⁴·2⁴I`, `2⁻⁶·2⁵J`, `2⁻¹²·2⁴Δ` | agrees (earlier R02 repaired) |
| §2.7 arbitrary degree (sample; [FiJ] Thms 1.1, 1.2, Cor 1.3, 2.3, 9.1) | `y²z−x³−Axz²−Bz³`, `(A,B) = (2,5), (−1,3)`; Fermat; `3Ω` | `Ω_13 = −2yz`; `c₄(Ω) = −48A`, `c₆(Ω) = −864B` | `(−96, −4320)`, `(48, −2592)`; Fermat `(0, 5832)`; scaling `(−7776, −3149280) = (3⁴·−96, 3⁶·−4320)` | agrees |
| §3.2 covariants (sample; [FiH] Lemma 2.6, Thm 2.7, 8.2, 8.5) | n = 3 `𝔇` | Hesse identity of §1.3 | `𝔇 = λ⁴−6c₄λ²μ²−8c₆λμ³−3c₄²μ⁴`: `∂_λ𝔇/4`, `−∂_μ𝔇/4` give both coefficients; `deg 𝔇 = 3,4,6,12` | agrees |
| §3.3–3.4 covering map (sample; [CF] §1, Lemma 5; [Fi5c] Lemma 8.3) | syzygy; four quartics | `(27g₆)² = (3g₄)³ − …`; `Res(g,g₆) = Δ³`; degrees 50, 110, 165 | 27 times the syzygy; `Res(g,g₆)/Δ³ = 1` on four quartics; `2·110 = 20 + 4·50`, `2·165 = 3·110` | agrees |
| §3.5 cubic invariant, `covering_image_eq_μ_fibre` | point with `z ≠ 0`; `(−3,12)` on `x³−43x+42` | μ-class of `G_g` | `ξ − T = (3/(2z))²·(g₄/3 − (4g/9)T)`; Tau Ceti `μX x` is the class of `x − T`; `(−4,−9,4)` | agrees |
| §4.3 models with given invariants (sample, headline 3; [Fi5I] Thm 6.1) | n = 4 `[−I₂,I₄]`; n = 2 `(0,−g)` | `ξ_{−Φ} = −ξ_Φ` | `det = 1`, so `ξ_{−Φ} = ξ_Φ`; `c₆(0,−g) = −32J` | R01; C01 |
| §5.1–5.2 bounds, generic fibre (sample) | `x⁴+tx²y²+y⁴`; `x³y+tx²y²−y⁴`; `x⁴+ty⁴` | `(t²+12, −2t³+72t, 16(t²−4)²)`; `(t², 27−2t³, 4t³−27)`; `j = 1728` | at `t = 2`: `4·4096 − 128² = 0`; at 0: `6912/27 = 256`; `(4t⁶−(27−2t³)²)/27`; `256·1728t³/256t³` | agrees |
| §5.3 gcd formula (sample), `ratFuncMapDegree_div` | `N = 0`; `(t−1)/(t−1)` | `max − deg gcd` | `deg D − deg D = 0`; `1 − 1 = 0` | agrees |
| §5.4 j-degree (`ratFuncMapDegree_jMap`) | `x³y−txy³−ty⁴`, `(α,β) = (1,0)` | degree 1; weighted form | `max(3,3) − 2 = 1`; `6 − (2 at t) − (3 at ∞) = 1` | agrees (earlier R04 repaired) |
| §5.5–5.6 certificate, specialization | `3t/(t²(4t−27))`; `x³y+sx²y²−ty⁴`, `s ↦ 0` | `G = t`; degree 2 drops to 0 | `N₁ = 3`, `D₁ = t(4t−27)` coprime; `Δ = t(4s³−27t)`, `φ(Δ) = −27t² ≠ 0`, `j ↦ 0` | agrees |
| §6.1 minimal data (sample; [Mi], [Si] not read), `isMinimalShortData_unique` | `(t⁴,t⁶)`; `(−81t,−729t)`; `A = 0` | `(1,1)`, d = 0; d = 1; uniqueness | chart `s⁴, s⁶`; `v_∞(A) = 3 < 4`; `v_p(u⁶) ∈ 6ℤ ∩ [−5,5] = 0` forces u constant | agrees |
| §6.2–6.3 index, fibres (sample) | three families of the table | `2+2+8`, `2+1+9`, `III, III*`, `3I₁, I₃*` | `v_∞(A,B,Δ) = (2,3,8)`; `(3,5,9)`; `(3,∞,9)`; `(2,3,9)`; sums 12 | agrees |
| §7.1 level (sample; [CFS] Def 3.1, Lemma 3.2, Def 3.3) | `[π,0,1]` | level rises by 1 | `Q ↦ π²Q`, `det = π`, `v(Δ)` rises by 12 | agrees |
| §7.2 minimisation (headline 4; [CFS] Thms 3.4–3.6, Prop 5.6; [Fi5m] Thms 2.1, 7.1, 7.7) | `ε(x²−εz²)²+pz⁴` over `ℚ_p` | insoluble minimal ⇒ critical | insoluble over `ℚ_p`, level 0, critical models have level ≥ 1 | R02; C05 |
| §7.4 reduction (sample; [CFS] Thm 6.1, Cor 6.3, Def 6.4) | formula | `Σ |det M_T|^{−2/n} M_T^*M_T` | `h = α⁻¹M_T`, `αⁿ = det M_T`: `h̄ᵗh = |det M_T|^{−2/n} M̄_Tᵗ M_T` | agrees |
| Lean padding probe | 15 sorried theorems | targets | none closes by `rfl`, `simp` or `infer_instance` | no padding |

- Source locators checked against the text: 96, in [Fi] (27), [CFS] (25), [FiJ] (15), [Fi5m] (10), [CFONSS1] (8, number and page only), [FiH] (5), [Fi5I] (3), [CF] (2), [Fi5c] (1); all on the stated pages except the [Fi5m] item of C03.
- Library declarations opened at the pin: 17 in Tau Ceti (all names of the Tau Ceti contract; `μX` is the class of `x − T`, `ofCInvariants c₄ c₆ = shortCurve (−c₄/48) (−c₆/864)`), 4 in Mathlib (`RatFunc.finrank_eq_max_natDegree`, `WeierstrassCurve.IsMinimal`, `BrauerGroup`, `Matrix.ProjGenLinGroup`).
- Cross-roadmap citations resolved: about 30 sections or declarations in 16 roadmaps (15 on main, EllipticSurfacesAndUniruledness at its open head); all present except the two of C03.
- Dependency check output: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else. `#check` of the elaborated types against the README: generality agrees; no binder lost.
- Earlier findings R01–R05 and corrections C01–C08 of the previous review: all repaired at this head (§1.2 line 292, §2.6 line 616, §2.1 line 461, §5.4 line 1043, `covering_image_eq_coset` and `covering_linearFactorForm_eq_two_smul`).

Downstream use: the Jacobian theorem `jacobian C_Φ ≅ E_Φ` (§2.4; second headline), 7 clauses: K of characteristic not 2, 3 → hypothesis; `Φ ∈ X_n(K)` → §1.1; `Δ(Φ) ≠ 0` → §1.3; `C_Φ` smooth of genus one → §§1.2–1.3; `jacobian C_Φ` → SchemeAndStackFoundations §3.6 (`jacobian`, `picardComponent_zero`); `E_Φ` as an abelian variety → Tau Ceti `WeierstrassCurve.shortCurve`, `WeierstrassCurve.toAbelianVariety`; the isomorphism → §§1.5, 2.2, 2.3 with SchemeAndStackFoundations §0.11. Not statable at the pins (no `C_Φ` scheme, no Jacobian); the docstring says so.

Downstream use: models with invariants `(c₄, c₆)` up to proper equivalence ≅ `ker Ob_n` (§4.3; third headline), 6 clauses: K perfect, `char ∤ 6n` → Layer 4 preamble; models and invariants → §§1.1, 1.3; proper equivalence → Convention 2; `H¹(K, E[n])` and its three readings → §4.1 over EllipticCurves Layers 5, 7; `Ob_n` → §4.2 over SchemeAndStackFoundations §3.6 and ClassFieldTheory Layer 5; the sign rule → R01. Not statable at the pins; docstring reason corrected in C04.

Downstream use: `deg j_g = max(3 deg I, deg Δ) − deg gcd(I³, Δ)` (§5.4; consumer EllipticSurfacesAndUniruledness §4.1), 6 clauses: k with 2, 3 ≠ 0 → hypotheses; g over `k[t]` → `BinaryQuartic k[X]`; `Δ ≠ 0` → `disc`; `j_g` → `jMap`; degree → `ratFuncMapDegree` (EllipticSurfacesAndUniruledness Convention 10, local copy); gcd → Mathlib `EuclideanDomain.gcd`. Stated as `ratFuncMapDegree_jMap`; elaborates.

Overlap check: read EllipticSurfacesAndUniruledness (open), ArithmeticStatisticsPartII, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI, HyperellipticCurves (main); shared objects and owners: `ratFuncMapDegree`, `HasWeightAtMost`, Weierstrass data on `ℙ¹` → EllipticSurfacesAndUniruledness Conventions 9–10, §3.2 (local copies here, and it lists the quartic j-map as not its own); binary quartics, I, J, Δ → ArithmeticStatisticsPartI §0.3; `g₄`, `g₆`, `curveIJ`, cubic invariant, orbit parametrizations → ArithmeticStatisticsPartII §§1.5–1.7; double covers at genus one → HyperellipticCurves Layer 0; none owned twice. No other roadmap, open or on main, states genus-one models or `Ob_n`.

Source independence: 14 passages compared with 6 sources ([Fi], [CFS], [FiJ], [Fi5m], [FiH], [Fi5I]), none shared beyond formulas and forced definitions (the proof plan of §2.5 takes the route of [CFS], Theorem 2.10, in different words); largest share [Fi], 21 of 94 locators; contents compared with [Fi] (§§2–10 against §§0.2, 1.1–1.5, 2.1–2.4): independent, the roadmap's order differs and Layers 3–7 rest on other sources. [Si], [Mi] not read.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010); §2.7 is Fisher (2018); Layer 4 is the obstruction map of Cremona–Fisher–O'Neil–Simon–Stoll (2008) used in explicit n-descent; Layer 7 their minimisation and reduction. Rests on the README and on the texts read.

## Not verifiable

- [Si] Silverman, *The Arithmetic of Elliptic Curves* (§§0.1, 0.3, 2.2, 2.5, 5.4, 6.1): the sources service found no legal copy.
- [Mi] Miranda, *The Basic Theory of Elliptic Surfaces* (§§5.4, 6.1, 6.3): no legal copy found.
- [Ca] Cassels, *Lectures on Elliptic Curves* (§3.4): no legal copy found.
- [AKMMMP] (§3.3), [ARVT] (§2.5), [We] (§2.6): each resolves only to a paywalled page; the citations carry no theorem number.
- [BS] Theorem 3.2 (Convention 5) and [CFONSS2] §2: not opened this round.

## Source issues

- **Misprint** in Fi at Lemma 2.5, proof, printed p. 5: the source writes the torsor action with the isomorphism α : C → E and its inverse interchanged; it should be α⁻¹(P + α(Q)); affects nothing.
- **Misprint** in Fi at §3.5, printed p. 7: the source sums the degree-5 coordinate substitution over i from 1 to 4; it should be the sum over i from 1 to 5; affects nothing.

## For the human reviewers

- none
