<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47744#issuecomment-8118829644 -->
Review (claude) of 1459b6a

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources, none shared; largest share OAI26lib, 18 of 28 locator lines; contents compared with OAI26lib: independent (the source is a folder of Lean files with no linear table of contents; the four layers regroup files of three of its folders, and inside each layer the order is forced by the needs 1.1 → 1.2 → 1.3 → 1.4, 2.5 → 2.6, 2.7 → 2.8, 3.11 → 3.13 and 3.14, 4.15 → 4.16 → 4.17).

**Research link:** the README's Summary and References place the roadmap under the formal proofs of the OpenAI Math Release collection (OpenAI, 2026) on zeros and ranks of elliptic L-functions over ℚ and on Tate–Shafarevich groups; 1.1 and 1.1a are metric forms of the classical formal-group facts on torsion in the kernel of reduction (rests on the README and on OAI26BSD §3.2.2).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, unrefereed), which carries 1.1, 1.2, 1.4 and 4.17(c); 1.1a is its EC/Parameter.lean read over a general valued field. Field: number theory. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no statement, Check, locator or supplier citation that I recomputed or opened is false, `Suggested.lean` elaborates with `sorry` as its only warning, none of its six theorems closes under a one-tactic probe, and the filed text is carried section by section. There is no finding. There are five small corrections (the *Needs:* lines of six sections can now carry the ids of a supplier that has become an open pull request; one cited section exists only in an open revision; the disc function has another Lean name than in the supplier that owns it; one route parenthetical names a different point count; one clause is a library theorem in the collection's wording) and one format note, none blocking.

## Small corrections

## C01 — LocalDifferentsThroughEmbeddings is now a roadmap in an open pull request, so its section ids can stand on the *Needs:* lines that at present only point to the Dependencies paragraphs.

The *Needs:* lines of 1.1, 1.2, 1.4, 2.5, 2.6 and 2.9 end with "and the sections of … LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section" (lines 64, 120, 164, 198, 215, 279). That wording was chosen while the supplier had no roadmap text that a section id could be resolved against. It has one now: the list of open roadmap pull requests shows LocalDifferentsThroughEmbeddings as a new roadmap (pull request 9539), and its README there has the headings 1.1, 1.2 and 4.10 with the clauses used (1.1(d)–(e), 1.2(b)–(c), 4.10(a)–(b), read at that head). A scheduler that reads the *Needs:* lines section by section gets only the roadmap's name from these six lines. No edge is lost today: the dependency check counts the same edges when the name is removed from the *Needs:* lines alone or from the Dependencies paragraphs alone (1062 both times) and one fewer when it is removed from both (1061).

The smallest change: on those six lines write the ids the Dependencies paragraphs already give, `LocalDifferentsThroughEmbeddings §4.10` for 1.1, 1.2, 1.4, 2.5 and 2.6, and `LocalDifferentsThroughEmbeddings §§1.1 and 1.2` for 2.9. EllipticCurveEnvironmentsPartII is still a package on the board only, so its part of the sentence stays until it has a roadmap pull request.

## C02 — DeligneWeightsAndPurity §0.20 exists only in an open revision of that roadmap, and nothing in the package says which.

The route of 2.9(a) (line 277), the scope paragraph (line 531) and the supplier contracts (line 606) name "clause (vii) of DeligneWeightsAndPurity §0.20". On main that roadmap has §0.5 and no §0.20; the section is defined at the head of the open pull request that adds GlobalAndLocalRegisters (pull request 9167), where the heading "0.20. The cardinality of ℂ_p, isomorphisms extending two embeddings, and fixed fields of automorphism groups" stands and clause (vii) is the fixed-field statement used. The mathematical input of 2.9 does not depend on it: its *Needs:* line cites Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, which is at the pin. The port should name that revision in the pull request's description or merge-order paragraph; nothing in the README needs to change.

## C03 — The disc function carries the Lean name `discRadius` here and `discFunction` in the supplier that owns it, on a different carrier, so a statement of one file cannot be applied to a term of the other without a bridging lemma that neither states.

Section 1.1a says that ρ is "the disc function of EllipticCurveEnvironmentsPartII §2.7a" and names it `discRadius` (line 80). That supplier's section defines the same function as `discFunction`, for an absolute value and an arbitrary Weierstrass curve `W`, with value `max 1 (v x) ^ (-(1/2))`, and states its ultrametric law for `W` with `[W.IsShortNF]`, `v W.a₄ ≤ 1`, `v W.a₆ ≤ 1`. Here the function is defined on `(shortCurve a b).toAffine.Point` with value `(Real.sqrt (max 1 (v x)))⁻¹`. The two agree (a short normal form is `shortCurve W.a₄ W.a₆`, and `t^(−1/2) = (√t)⁻¹` for `t ≥ 1`), and a file may not import the other, so a local definition is right; but an implementer who proves 1.1a(d) from the supplier's `ρ(nP) ≤ ρ(P)` meets two names, two carriers and two formulas for one object. Would the author either give the definition the supplier's name, carrier and body, or say in its docstring and in 1.1a that it is the supplier's `discFunction` restricted to `shortCurve a b`?

## C04 — The parenthetical in the route of 3.14 cites `WeierstrassCurve.variableChange_pointCount` for "point counts", but that declaration counts solutions of the equation, not the points that 3.14(c) counts.

The route says "3.11 gives the bijection of points (Tau Ceti `WeierstrassCurve.variableChange_pointCount` gives the equality of point counts for every curve)" (line 391), and the contract line repeats "point counts … singular curves included" (line 567). At the pin, `WeierstrassCurve.pointCount` (TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean) is the number of pairs satisfying the equation plus one, singular solutions included, whereas 3.14(c)–(e) count Mathlib's `WeierstrassCurve.Affine.Point`, the nonsingular points; the Check of 3.14 itself separates the two (six against five on y² = x³ over 𝔽₅). Nothing stated is wrong, since the bijection of 3.11 gives the count of 3.14(c) and the two counts agree on an elliptic curve. One clause would remove the ambiguity: "the number of solutions with the point at infinity, which is the number of points when the curve is elliptic".

## C05 — The second sentence of 4.16(c), niceness at the Frobenius angle, is Tau Ceti's factorisation of the local polynomial read in the collection's predicate, and the scope paragraph does not list it among the statements of that kind.

At a prime of good reduction, `WeierstrassCurve.map_localPolynomial_eq_mul` (TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.lean) gives lp_E(p) = (1 − √p·e^(iθ)X)(1 − √p·e^(−iθ)X) over ℂ, and expanding the product at X = p^(−s) is the defining identity of "nice at p with angle θ_p(E)". The status line calls the clause "T1, argued here" (line 460), and the last sentence of the paragraph "Already in the library" (line 533) lists 3.10(a), 3.11, 3.13 and 3.14(a)–(d), (f) as "the collection's forms of these declarations" but not this one. Adding "and niceness at the Frobenius angle (4.16(c))" to that sentence would tell an implementer that the clause asks only for the unfolding. The first sentence of (c), nonvanishing on Re s > 1/2, is not in the library and stays as it is.

## Format notes

## N01 — 4.15(b) cites the local polynomial as "P_p(E, T) of RankAndOrderOfVanishing §2.1" while 4.15(a) and the contract line say "its Conventions"; that roadmap defines P_p(E, T) and rk(E) in its Conventions and uses them in §2.1. One wording for both would do.

## Questions for the author

None.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EllipticCurveEnvironmentsPartIII/Suggested.lean` from the content checkout: six warnings, all `declaration uses 'sorry'` (the six theorems), no error and no other message. No `set_option`, no sorried data; the two definitions have real bodies; imports are two Mathlib modules and one Tau Ceti module, all at the pins.

**One-tactic probe, all six theorems.** On a copy, each `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | (simp_all; done) | (intros; linarith) | sorry`: all six still report `sorry`, so none closes that way. None restates a definition, mirrors a Check or treats a boundary case. No padding.

**Headline theorems (README Summary) against the Lean file.**

| Headline | README | In `Suggested.lean` |
| --- | --- | --- |
| local parameter and torsion over a nonarchimedean field | 1.1a(a), (b), (d), (f) | `abs_localParam_eq_discRadius`, `abs_localParam_add_sub_le`, `discRadius_nsmul_eq`, `abs_prime_le_discRadius_pow_four` |
| the same on a theta model at a place over a prime | 1.1 | named as not statable (theta models and their disc function are not at the pins): correct, the carriers are declared only in the Lean files of roadmaps that are still pull requests or packages |
| sampling | 1.2(b) | named as not statable (metrized theta models, S(d, z), weights, slack): correct |
| coefficients at every place of ℂ | 1.4(a) | `norm_coeff_mul_pow_le_of_complexAut`, `norm_coeff_mul_pow_le_of_padicComplex` |
| environments for every elliptic curve over ℚ | 4.17(c) | named as not statable (Hamel projections, environments, angles, the existence statement): correct |

All eight Lean names appear in the README in backticks, and every backticked name the README gives as its own is declared. Elaborated types (`#check`) agree with the README statements: the four theorems on ρ carry `[Field K] [DecidableEq K]`, `v`, `IsNonarchimedean ⇑v`, `v a ≤ 1`, `v b ≤ 1`; the two definitions carry `[Field K]` only, which is all their bodies use.

**Library names.** All 107 backticked Mathlib and Tau Ceti names of the README and the Lean file have a declaration at the pins, and each of the 42 Tau Ceti names of the contract list is in the file the list names. Opened and compared with what the README says of them: `WeierstrassCurve.shortCurve` and `instIsShortNFShortCurve` (ShortWeierstrass.lean); `WeierstrassCurve.localPolynomial` (Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean: 1 − aX + qX², 1 − X, 1 + X, 1, as 4.15(b) says); `HasGoodReductionAt`, `hasGoodReductionAt_smul`, `hasGoodReductionAt_baseChange_of_not_dvd` (MinimalModel/GoodPrimes.lean); `localPolynomial_eq_of_hasGoodReduction`, `localPolynomial_eq_of_not_hasGoodReduction` (LocalPolynomial.lean); `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul` (FrobeniusAngle.lean); `valuation_Δ_eq_of_isMinimal_smul`, `VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`, `exists_smul_reduction_eq_of_isMinimal_smul` (both need the first curve elliptic, as the route of 3.14 says), `exists_smul_eq_minimal` (MinimalModel/Basic.lean); `exists_minimalPairModel` (MinimalPairModel.lean); `hasse_bound` (HasseBound.lean); `Affine.finite_point` (over a finite commutative ring); `Affine.Point.mapAlongAddEquiv` (MapAlong.lean); `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq` and `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm`, neither of which is 1.4(a) (the first bounds a coefficient of one homogeneous term on a polycircle of ℂ, the second attains a Gauss norm at roots of unity over a complete ultrametric field), so 1.4(a) is not a restatement of the library.

**Sources: the seeded sample and every locator.** A script checked the declaration names of the 18 `Locators:` lines (243 names) against the cached files of OAI26lib at commit 25d68c0: every name is declared in the file its line names. For the fifteen sampled targets I read the statements: EC/Parameter.lean (`v_param`, `param_add`, `param_nsmul`, `rho_exact`, `rho_unit`, `rho_grid_unit`, `rho_grid`, `rho_exact_deep`, `rho_tors`: hypotheses and constants as 1.1(a)–(g), the bound r⁵, the radius 1/p); EC/DiskMax.lean (`World.exists_between` with 0 < a < b, `Model.exists_between` with 0 < b ≤ 1, `rim` as the comap of the left neighbourhoods, `schwarz` with slack 1 and 0 < r ≤ 1, `ell_schwarz`, `ell_lipschitz`: as 1.3); EC/Coefficient.lean (`cauchy` with `Set.InjOn`, `coeff_bound` with the exponent 4d + 2, `mon_bound` with 2d: as 1.4); EC/Coin.lean, EC/CoeffField.lean, EC/Fix.lean (`arithmetic`, `kill` with `K.index ∣ H.index * Nat.card A`, `radicals` with `n ^ Nat.card ι`: as 2.9); EC/Standard.lean; HW/Variable.lean; Reef/Pt.lean; Reef/Transport.lean; HW/Reduction.lean (`good_of_iso`, `iso_lift` and `reduction_card` with 2 and 3 units, `point_card_congr`, `point_card_bound` with 2·#K + 1: as 3.14(a)–(e)); Arithmetic.lean (`pointRank` as `Module.rank ℤ`, `localFactor`); HW/Local.lean (`den_ne` and `localFactor_reg` for 1 ≤ Re s, `Nice`); HW/Model.lean (`exists_short`, `eventually_lp`, `exists_env` with `(r : Cardinal) ≤ pointRank E` and the conclusion of 4.17(c)). The manuscript locators of "Relation to the manuscripts" are right, with printed pages read from the running heads: OAI26BSD §3.2 (p. 24), Theorem 3.7 (p. 25, clause (ii) with the two bounds quoted in item 7), §3.2.2 (pp. 26–27; items 1–4 on p. 26, the Tate-algebra step of item 5 on p. 27), §3.2.4 (p. 28, residues and the maximum principle); OAI26TSF §2.2 and Definition 2.7 (p. 20), Definition 2.9 (p. 22). `sources.toml` records the three works the README cites and no other is cited.

**Adversarial table** (my own computations; absolute values written v).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1a(a), `abs_localParam_eq_discRadius` | y² = x³ − 2, Q = (3, 5), 2Q, 4Q, 8Q at 2 and 5; point at infinity; y² = x³ + p⁻⁶, x = 1/p | 2Q = (129/100, −383/1000); at 2: v₂(x) = −2, −4, −6 and v₂(t) = 1, 2, 3, so ρ = v(t) = 1/2, 1/4, 1/8; at 5: v₅(x) = −2 and v₅(t) = 1 for all three; at 0 both sides 0; with v(b) = p⁶: v(t) = p⁻² against ρ = p^(−1/2) | holds; v(a), v(b) ≤ 1 needed |
| 1.1a(b), `abs_localParam_add_sub_le` | pairs (2Q, 2Q), (2Q, 4Q), (4Q, 4Q), (2Q, 6Q) at 2; y² = x³ + 17 with P = (−2, 3), Q = (−1, 4); r < 0, r = 0; P + Q = 0 in characteristic 2 | 2-adic valuations of the defect 9, 9, 16, 10 against 5·(exponent of r) = 5, 5, 10, 5; key identity −51 = −51 and defect −17/36 on both sides; r < 0 impossible as ρ ≥ 0; r = 0 forces P = Q = 0, defect 0; t(P) + t(−P) = 2t(P) = 0 in characteristic 2 | holds |
| 1.1a(b), quotient form | ℚ₅, y² = x³ + 3x, P = (0, 0), Q = (1, 2) | m = 2, τ = 0, P + Q = (3, −6); both sides of the key identity 0; defect 0 + 1/2 + 1/2 = 1 with yvY = 0; all ρ = 1 | the guard "y, v, Y nonzero" is needed and stated |
| 1.1a(d), `discRadius_nsmul_eq` | P = 2Q, n = 2, 4 at 2; n = 2 at 5; n = 0; the general form [n]t = nt + (terms of degree ≥ 5) on a short equation | ρ(4Q) = 1/4 = v(2)·1/2, ρ(8Q) = 1/8 = v(4)·1/2; at 5, ρ(4Q) = 1/5 = 1·1/5; n = 0: hypothesis ρ⁴ < 0 false; weights: the coefficient of t^k in [n]t has weight k − 1 in a₄ (weight 4), a₆ (weight 6), so it vanishes for k = 2, 3, 4 | holds; the threshold ρ⁴ < v(n) is the right one |
| 1.1a(f), `abs_prime_le_discRadius_pow_four` | 𝔽₂((u)), y² = x³, P = (u⁻², u⁻³); a field of characteristic q ≠ p; p-torsion in the kernel of reduction of a short equation with integral coefficients | 2P = 0, ρ = 1/2, v(2) = 0 ≤ 1/16 (the bound 1/2 ≤ 1/16 would fail); in characteristic q ≠ p, p^(q−1) = 1 so v(p) = 1 and the hypothesis v(p) < 1 excludes it; [p]t = pt + Σ_(k≥5) c_k t^k with integral c_k (no terms of degree 2, 3, 4 on a short equation, by weights), so a nonzero root has valuation at most val(p)/(k − 1) ≤ val(p)/4, which is v(p) ≤ ρ⁴ | holds |
| 1.1(g) | archimedean place; place over p with n·ρ < 1 | n·(norm of g·P) ≥ 1 on G_n ∖ 0; ρ⁴ ≤ ρ < 1/n ≤ v(n) gives 0 = ρ(nP) = v(n)ρ(P) | holds |
| 1.3(a), (b) | a ≤ 0; r = 1; r > 1; f = σ | for a ≤ 0 any z with v(z) > b⁻² ≥ 1 gives ρ = v(z)^(−1/2) < b; at r > 1 the sets {a < ρ < r} with 1 ≤ a are empty, so the rim is not proper; σ: quotient = δ = ρ, bound B = r attained | holds; 0 < r ≤ 1 needed |
| 1.4(a), the two Lean theorems | f = 1 + X at x = 1 and x = −1; p₀ = p₁ = 0, c = (1, −1); s empty; A < 0; X^p − X on the unit circle of ℚ_p and of ℂ_p | max on the circle 2 ≥ 1; f(−1) = 0 with v(c₀) = 1; the sum is 0 with v(c₀) = 1; vacuous; hypothesis fails at z = x; z^p ≡ z gives v ≤ 1/p on ℤ_p^× while a unit with residue outside 𝔽_p gives 1 | holds; injectivity, the whole circle and the large field needed |
| 1.4(b) | d = 0; the chain of constants | I₀ = {0}, bound s²A; v(2)·v(U₀) ≤ loss(2)·AR^d gives s²AR^d since 1 ≤ v(2)·s; 3s ≤ s⁸ needs s ≥ 3^(1/7), true as s ≥ 2 at archimedean places; R ↓ s⁴ gives s^(4d+2)A | holds |
| 2.6 | ℓ = 11, k = 100; k = 99; the telescoping sum | log d = 239.79 ≤ 10⁴; log N = 3.47 + 32·239.79 = 7676.7 ≤ 10⁶; 100·99³ > 99⁴; Σ_(i<N) m(iP, P) = ζ(NP) − Nζ(P) with the two terms at iP = 0 and (i + 1)P = 0 equal to 0; exponents 5 = 1 + 4 for x, 11 = 5 + 6 for y, 6 = 5 + 1 for ζ | holds |
| 2.8 | d = 5 | weights 0, 2, 3, 4, 5 give (d − i) + 2a + 3b = 5 each | holds |
| 2.9 | ℚ(i); ℚ(2^(1/3)); x = √2, n = 2; A infinite; [G : H] infinite | index 2, degree 2; index 3, not stable; index 2 divides 1·2; the product reads 0 and every index divides 0; the trivial subgroup has index read 0 | holds |
| 3.10 | y² = x³ + 1 over 𝔽₅ and 𝔽₃ | Δ = −432; six points 0, (0, ±1), (2, ±3), (4, 0); over 𝔽₃ the solution (2, 0) is singular | holds |
| 3.11, 3.13(b) | c = (2, 0, 0, 0), y² = x³ − 16x + 16 | c·E: a₄ = −1, a₆ = 1/4; (0, 1/2) ↦ (0, 4), 16 = 16; (0, 1/16) is not on E; inverse (0, 4) ↦ (0, 1/2) | direction c·E → E confirmed |
| 3.12 | y² = x³ + 17, P = (−2, 3), Q = (−1, 4); the identities with general a₁, a₂, a₃ by hand | slope 1; second equation 7 = 7; P + Q = (4, −9); (−1)(−6) = 6 = 12 − 6; symmetry is "second(P, Q) − second(Q, P) = a₁·first"; the last identity is "second − (m + a₁)·first" | holds |
| 3.14(e) | all 32, 243 and 3125 Weierstrass curves over 𝔽₂, 𝔽₃, 𝔽₅ | largest numbers of nonsingular points with 0: 5, 7, 10 against 5, 7, 11; smallest 1, 1, 2; y² + y = x³ + x has 5, y² = x³ + 2x + 1 has 7; y² = x³ over 𝔽₅: 6 solutions with 0, 5 nonsingular | holds |
| 3.14(f) | u = ϖ⁻¹; y² = x³ + p | Δ scales by ϖ¹²; v(Δ) = 2 < 12 | consistent with the cited declarations |
| 4.15, 4.16 | y² = x³ + 1 at 5, 7, 3; z real and non-real with v(z) ≤ 1/p; s = 1/2 + iπ/(2·log 5) | counts 6 and 12, a = 0 and −4, L₅(1) = 5/6, L₇(1) = 7/12; real z: 1 − az + pz² ≥ pz² with equality only at 0 where the value is 1; non-real: a = 2p·Re z forces p·v(z)² = 1 > 1/p; 5^(1−2s) = −1; cos θ₇ = −2/√7 | holds; 1/2 cannot be lowered |
| 4.17(b), (d) | y² = x³ + 1 at 2, 3, 5; y² = x³ + x at 3 | tr_W(5) = 0 = a₅; tr_W(3) = 4 − 3 = 1 while lp(3) = 1 (v₃(Δ) = 3 < 12, cuspidal reduction); Δ(y² = x³ + x) = −64, so 3 is covered by (d) though not by (b)'s route | holds |
| 4.17(c) | r = 0; r ≥ 1; against `exists_env` | no untwistedness for r = 0; r = r_e and radicand 1 otherwise; same hypotheses and conclusion as the declaration | holds |
| Summary headlines | the four, against 1.1 and 1.1a, 1.2(b), 1.4(a), 4.17(c) | same hypotheses; the general-field torsion bound is v(p) ≤ ρ⁴, the place form 1/p ≤ ρ⁴ | agree |

**Supplier citations** (each *Needs:* item that cites another roadmap, with the Dependencies paragraph of its layer; EllipticCurveEnvironments, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions and LocalDifferentsThroughEmbeddings read at the heads of their open pull requests, EllipticCurveEnvironmentsPartII in its package on the board, EllipticCurves on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EllipticCurveEnvironments §§1.1 and 3.10 | yes | yes | n·(norm of P) ≥ 1 on G_n ∖ 0 for n ≥ 1; the isomorphism keeping x, y; the action of automorphisms |
| 1.1 | EllipticCurveEnvironmentsPartII §2.7 | yes | yes | ρ_w at both kinds of place |
| 1.1 | LocalDifferentsThroughEmbeddings §4.10 | yes | yes | v(p) = 1/p over p; 1/n ≤ v(n) |
| 1.1a | EllipticCurveEnvironments §3.9 | yes | yes | chord identities, clause (f) for coefficients in a field |
| 1.1a | EllipticCurveEnvironmentsPartII §2.7a | yes | yes | (i) ρ(P + Q) ≤ max, ρ(nP) ≤ ρ(P); (ii) the two identities; only v(a), v(b) ≤ 1 assumed |
| 1.2 | EllipticCurveEnvironments §§1.1, 2.5, 2.6 and 2.7 | yes | yes | #G_n = n²; S(d, z); products; factorisation and the d = 0 form |
| 1.2 | EllipticCurveEnvironmentsPartII §§2.7, 4.14 and 4.15 | yes | yes | quasi-ultrametric law; ρ ≤ sδ, δ ≤ s, loss(2) ≤ s; 4.15(b)–(d) |
| 1.2 | LocalDifferentsThroughEmbeddings §4.10 | yes | yes | the loss factor |
| 1.3 | EllipticCurveEnvironments §§2.5 and 2.7 | yes | yes | regularity on a set; division by ψ_a |
| 1.3 | EllipticCurveEnvironmentsPartII §§1.3, 2.7, 4.14 and 4.15 | yes | yes | translation of elliptic functions; 2.7(a), (b), (d); δ = ρ at a standard place |
| 1.4 | EllipticCurveEnvironments §4.11 | yes | yes | places; 2 is not good |
| 1.4 | EllipticCurveEnvironmentsPartII §§1.1, 1.6, 2.7, 4.14 and 4.15 | yes | yes | 1.6(a); 4.14(b), (c), (e), (f) with the constants used |
| 1.4 | LocalDifferentsThroughEmbeddings §4.10 | yes | yes | roots of unity have absolute value 1; the sum bound |
| 2.5 | EllipticCurveEnvironments §4.12; LocalDifferentsThroughEmbeddings §4.10 | yes | yes | 𝔅 and "p ∉ 𝔅 is at least 11" |
| 2.6 | EllipticCurveEnvironments §§3.8, 4.12 and 4.13 | yes | yes | m = ζ(P + Q) − ζ(P) − ζ(Q); k ≥ 100, ℓ ≤ k < d, N prime to p ∉ 𝔅 |
| 2.6 | EllipticCurveEnvironmentsPartII §4.14; LocalDifferentsThroughEmbeddings §4.10 | yes | yes | 4.14(a), (c), (d), (e) |
| 2.7 | EllipticCurveEnvironments §§4.11, 4.12 and 4.13; EllipticCurveEnvironmentsPartII §2.8 | yes | yes | density within C; ν(g·P) = ν(P) on Γ_n, n ≥ 1; f(nx) = n²f(x) |
| 2.8 | EllipticCurveEnvironments §§2.7 and 4.13; EllipticCurveEnvironmentsPartII §§1.1, 1.6 and 3.11 | yes | yes | vanishing over more than d points; 1.6(b); 3.11(b) |
| 2.9 | LocalDifferentsThroughEmbeddings §§1.1 and 1.2 | yes | yes | 1.1(d)–(e); 1.2(b)–(c) |
| 3.10 | EllipticCurveEnvironments §3.9 | yes | yes | (a), (c), (e) |
| 3.14 | EllipticCurves §4.1 | yes | yes | reduction predicates |
| 4.15 | RankAndOrderOfVanishing §§2.1, 2.2, 5.1, 5.2 and 5.3 | yes | yes | P_p(E, T), rk(E), L-functions, RB, ZF, Rad, the joint statement (N01) |
| 4.15 | ZerosOfEllipticLFunctions §§1.3, 2.1 and 2.2 | yes | yes | the ℚ_p factors, completions, the elliptic Riemann hypothesis |
| 4.16 | EllipticCurves Layer 3 | yes | yes | the Hasse bound |
| 4.17 | EllipticCurveEnvironments §§4.11, 4.13 and 4.14; EllipticCurves Layer 8 | yes | yes | tr_W(p) with nonsingular points; environments; angles, matching, admissibility (a₁ = a₂ = a₃ = 0, Δ ≠ 0), the existence statement |

No citation is upward: every supplier is earlier in the merge order or on main. No gap token, no "must provide" line; `additions.json` is empty and the plan declares no supplier statement.

**Dependency check.**

```text
depcheck: 177 roadmaps, 1062 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Duplication audit.** By object, on main and at the heads of the open roadmap pull requests: the bound #W(K) ≤ 2·#K + 1, the local parameter x/y with the disc function, nonvanishing of local factors on Re s > 1/2, subfields of ℂ with fixing subgroup of finite index, and the coefficient bound by averaging over roots of unity have no other owner (the hits are this roadmap's consumer lines in EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings, and unrelated uses of the words). At the pins: no declaration bounds the points of an arbitrary Weierstrass curve over a finite field by 2q + 1, none evaluates the local polynomial at p^(−s), and the two coefficient lemmas named above are not 1.4(a). The overlap facts: no other open pull request changes this roadmap, no cited id is dropped, one id is defined only by an open revision (C02).

Overlap check: read EllipticCurveEnvironments, RankAndOrderOfVanishing, LocalDifferentsThroughEmbeddings, ZerosOfEllipticLFunctions, ExplicitConsequencesOfAbc, EllipticLegendreCharacterInterfaces, GenusOneCurvesAndJacobians, EllipticCurves; shared objects and owners: theta models, places, environments and the existence statement (EllipticCurveEnvironments, cited); absolute values of integers at places and fixed fields in ℂ (LocalDifferentsThroughEmbeddings, cited); the local polynomial, the rank and the L-function predicates (RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, cited by name in 4.15); reduction, the Hasse bound and minimal-pair models (EllipticCurves, cited); the disc function over a valued field (EllipticCurveEnvironmentsPartII §2.7a, cited; C03 on its Lean name); nothing else shared.

**Downstream use.**

Downstream use: 4.17(c) (the statement the consumers and the filed text name), 9 clauses: Hamel projection β → EllipticCurveEnvironments §1.3(a); existence statement at β → EllipticCurveEnvironments §4.14(d); elliptic curve over ℚ → Mathlib `WeierstrassCurve.IsElliptic`; r ≤ rk(E) as cardinals → 4.15(a), Mathlib `Module.rank`; environment → EllipticCurveEnvironments §4.13(c); rank r_e and "untwisted" → EllipticCurveEnvironments §§4.12 and 4.14(a); "nice at p with angle" → 4.16(b); angle α_p → EllipticCurveEnvironments §4.14(a); "all but finitely many primes" and integrality of 2√p·cos α_p → 4.17(b) and the matching of EllipticCurveEnvironments §4.14(b). Not statable in Lean at the pins, as the docstring says.

Downstream use: 1.1(d)–(f) at a place over p (cited by the torsor-point roadmaps, Part IV and EllipticJetMatrixKits), 5 clauses: theta model → EllipticCurveEnvironments §3.10(c); place over p and its absolute value → EllipticCurveEnvironments §4.11(a), LocalDifferentsThroughEmbeddings §4.10; ρ_w → EllipticCurveEnvironmentsPartII §2.7(a); G_n → EllipticCurveEnvironments §1.1(b); the laws → 1.1a. In Lean: an `example` appended to a copy of the file states 1.1(f) for `g : ℂ ≃+* ℂ_[p]`, integers a, b and the absolute value `(NormedField.toAbsoluteValue ℂ_[p]).comp g.injective`, and derives it from `abs_prime_le_discRadius_pow_four`; it elaborates, the only inputs left open being that this absolute value is nonarchimedean, bounded by 1 on integers and equal to 1/p at p (LocalDifferentsThroughEmbeddings §4.10(a)). No hidden hypothesis.

Downstream use: 1.4(a) (cited by ArcsAndDiscsOnAmbientAbelianVarieties), 4 clauses: place of ℂ → EllipticCurveEnvironments §4.11(a), in Lean a ring isomorphism g; finite family with injective exponents → the statement; the circle v(z) = v(x) → the statement; conclusion → `norm_coeff_mul_pow_le_of_complexAut`, `norm_coeff_mul_pow_le_of_padicComplex`.

**Completeness and form.** Every section has a *Needs:* line, a locator line and a status; every layer ends with Examples and Dependencies; no LaTeX delimiters, no pull-request numbers, no machine path, no process narrative in the three files; `metadata.toml` has `topic = "math.NT"` and `core = true`, right for a number-theory roadmap. All Checks I recomputed are true and each separates a wrong variant (the table).

**Copyright and reuse.** A 7-gram comparison of the whole README and of the Lean file with the two manuscripts and with the eighteen cached library files finds only the manuscripts' titles, one section title of each manuscript and three formulas; the eight items of "Relation to the manuscripts" were read beside their passages and describe them in other words (longest shared run four words, "a nonzero algebraic vector"). The six further passages compared (the route of 1.1a, the route of 1.4(a), 2.5, the route of 2.9(a), the route of 3.14(e), the docstring of `abs_prime_le_discRadius_pow_four`) share no wording with the library's files, which are tactic proofs with almost no prose. No table, figure or data is taken over.

Source independence: 14 passages compared with 3 sources, none shared; largest share OAI26lib, 18 of 28 locator lines; contents compared with OAI26lib: independent (the source is a folder of Lean files with no linear table of contents; the four layers regroup files of three of its folders, and inside each layer the order is forced by the needs 1.1 → 1.2 → 1.3 → 1.4, 2.5 → 2.6, 2.7 → 2.8, 3.11 → 3.13 and 3.14, 4.15 → 4.16 → 4.17).

Research link: the README's Summary and References place the roadmap under the formal proofs of the OpenAI Math Release collection (OpenAI, 2026) on zeros and ranks of elliptic L-functions over ℚ and on Tate–Shafarevich groups; 1.1 and 1.1a are metric forms of the classical formal-group facts on torsion in the kernel of reduction (rests on the README and on OAI26BSD §3.2.2).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, unrefereed), which carries 1.1, 1.2, 1.4 and 4.17(c); 1.1a is its EC/Parameter.lean read over a general valued field. Field: number theory. No cited author matches the pull request's author.

Filed text: 18 sections compared; departures: none. Statements, hypotheses, constants and statuses of §§1–17 are carried under the ids 1.1–4.17 and §18 as "Relation to the manuscripts"; §1 is carried as corrected by the first design review (the row `corrected: F02`: the quotient form of the key identity now requires y, v, Y nonzero, checked above on y² = x³ + 3x); the filed citation of GlobalAndLocalRegisters follows that text to DeligneWeightsAndPurity §0.20 (C02); the filed comparison of §4 with LinearFormsInLogarithms §1.4 is not carried, that roadmap being one this board never cites, and its mathematics stays as Cauchy's inequality through Mathlib's maximum modulus principle. Beyond the filed text and reviewed above: 1.1a, 3.14(f), 4.16(c), 4.17(d), the added Checks and the Lean file.

## Not verifiable

- The section check did not run on this host, twice: "sections: the check itself failed (no copy of the content checkout to check in: error: invalid object … for 'TauCetiRoadmap/AbelianSchemesAndArithmeticModuliPartII/README.md'); nothing was checked, and this is not a finding against the roadmap". The needs of the sections were read by hand instead (the citation table above); I found no cycle and no section without a *Needs:* line.
- The collection's Lean was read as text and not built, so the filed status "proved there by a closed term" is checked only to the extent that each cited declaration exists with the statement the README gives.
- EllipticCurveEnvironmentsPartII has no roadmap pull request; its cited sections were read in its package on the board, which may still change under review.

Automatic checks set aside as false positives: the citation lead "EllipticCurveEnvironmentsPartII §2.7: no roadmap of that name on main or in an open pull request" (the supplier is a package on the board, earlier in the merge order, and its §2.7 states what is used); the lead that `discRadius` and `localParam` lost `[DecidableEq K]` (their bodies do not use it, and the theorems carry it).

## Source issues

- none

## For the human reviewers

- **Licence.** The six theorems of `Suggested.lean` restate, under other names and carriers, declarations of the Apache-2.0 library openai/math (EC/Parameter.lean: `v_param`, `param_add`, `rho_exact`, `rho_tors`; EC/Coefficient.lean: `World.cauchy`); the README says the collection is machine-written and unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1459b6a72f23538b2cefe8b017818aa095aca45b", "job": "REV-PKG-EllipticCurveEnvironmentsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
