# Review of SoergelBimodules (pull request #7172 at 8cb515e)
**Verdict:** needs changes

**Summary.** Changes are needed. The reduced-homology target of §6.5 is false by the unit factor `q²ν⁻¹` (the unknot gives `q²ν⁻¹`, not `1`); the classification of indecomposables in §2.4 is false as written because "reduced" is missing; Kazhdan–Lusztig positivity is statable against the pinned Hecke algebra but `Suggested.lean` says it is not; and the Summary states the Hom formula and the braid group action more strongly than the layers do. All six findings of the previous review are repaired. There are four small corrections and one format note; nothing is left for a human beyond one fact about arguments written in the roadmap itself.

## R01 (P1) — The reduced homology, "normalized the same way", has Euler characteristic `q²ν⁻¹ · P(L)`, not `P(L)`

The last bullet of §6.5 (line 1279) says "`HHH̄(L)`, normalized the same way, has Euler characteristic `P(L)`". An implementer would be asked to prove an identity that fails already on the unknot.

Take `β = 1 ∈ B_1`, so `n = 1`, `w = 0`. The reduced ring `R̄_1` is `ℚ` (the sum-zero subspace of `ℚ¹` is zero), so `HHH̄` is `ℚ` in tridegree `(0, 0, 0)` and its series is `1`. The normalization of the first bullet multiplies by `(νq⁻²)^{w−n} = q²ν⁻¹` at `t = −1`, while `P(unknot) = 1` (TypeAHeckeAlgebras §2.3). In general §6.2 gives `χ_red = χ/U`, and the second bullet gives `χ̂ = C · P` with `C = q²ν⁻¹U`, so the reduced value is `C · P / U = q²ν⁻¹ · P(L)`.

The smallest change: normalize the reduced theory with the exponent `w − n + 1`, that is by `(t^{1/2}a^{1/2}q⁻²)^{w−n+1}`; then `νq⁻² · q²ν⁻¹ · P = P`, and the reduced homology of the unknot sits in degree `(0, 0, 0)`. Alternatively keep the exponent and state the value `q²ν⁻¹ P(L) = q𝔞⁻¹ P(L)`. Add the unknot as a Check.

## R02 (P2) — The classification of indecomposables in §2.4 needs `y̲` reduced

The Indecomposables bullet of §2.4 (lines 686–688) asks for a summand `B_w` of `B_{w̲}` "that is not a summand of any `B_{y̲}(i)` with `ℓ(y) < ℓ(w)`". In this README `y̲` is any expression and `y` its product (Conventions 1), and then no such summand exists: for `w = s` take `y̲ = (s, s)`, so `y = e` and `ℓ(y) = 0 < 1`, while `B_{(s,s)}(−1) ≅ B_s ⊕ B_s(−2)` by the one-color decomposition of §1.2 contains `B_s`.

Elias–Williamson's Theorem 6.25 excludes summands of `B_{v̲}` for reduced expressions `v̲` of elements `v < w` (EW-SC line 2650), and §1.4 here says "of a shorter expression", which is also correct. Write "any `B_{y̲}(i)` with `y̲` an expression shorter than `ℓ(w)`", or "with `y̲` a reduced expression of some `y < w`".

## R03 (P2) — Kazhdan–Lusztig positivity is statable at the pins, and `Suggested.lean` says it is not

The module docstring of `Suggested.lean` (lines 34–37) says the Kazhdan–Lusztig basis and the positivity of §4.3 "need the Kazhdan–Lusztig polynomials of the KazhdanLusztigCombinatorics roadmap, which are not in the library". But §1.1 and Conventions 5 characterize `b_x` without those polynomials, as the unique self-dual element of `H_x + Σ_y vℤ[v]H_y`, and every carrier of that characterization is at the pin: `CoxeterMatrix.HeckeAlgebra`, `CoxeterMatrix.HeckeAlgebra.T`, `CoxeterMatrix.HeckeAlgebra.basisTw`, `LaurentPolynomial.invert`. So the headline of the Summary's fourth bullet, `h_{y,x} ∈ ℤ_{≥0}[v]` for every Coxeter system (Hodge theory, Corollary 1.2 (1)), is absent although it can be written.

This elaborates at the pins with `sorry` as its only warning (imports `Mathlib` and `TauCeti.GroupTheory.Coxeter.Hecke.Basis`; `c₀` is `LaurentPolynomial.T (-1) - LaurentPolynomial.T 1`, i.e. `v⁻¹ − v`):

    theorem kl_coeff_nonneg (bar : M.HeckeAlgebra c₀ →+* M.HeckeAlgebra c₀)
        (hv : ∀ a : LaurentPolynomial ℤ,
          bar (algebraMap _ _ a) = algebraMap _ _ (LaurentPolynomial.invert a))
        (hT : ∀ s, bar (HeckeAlgebra.T M c₀ s) * HeckeAlgebra.T M c₀ s = 1)
        (x : W) (b : M.HeckeAlgebra c₀) (hb : bar b = b)
        (hx : (HeckeAlgebra.basisTw c₀ cs).repr b x = 1)
        (hy : ∀ y ≠ x, ∃ p : Polynomial ℤ, (HeckeAlgebra.basisTw c₀ cs).repr b y =
          LaurentPolynomial.T 1 * Polynomial.toLaurent p)
        (y : W) (n : ℤ) : 0 ≤ ((HeckeAlgebra.basisTw c₀ cs).repr b y).coeff n

The two hypotheses on `bar` determine it (it is fixed on scalars and on generators), so nothing is assumed beyond the definition; the trivial group gives `b = 1` and the coefficient `1`. State this headline (with the bar involution as hypotheses as above, or as a definition through `CoxeterMatrix.HeckeAlgebra.lift`), and correct the docstring's reason; the existence and uniqueness of `b_x` and the positivity of the structure constants can be written the same way. The earlier review of this folder accepted the docstring's reason; the statement above shows it does not hold.

## R04 (P2) — The Summary states the Hom formula without its bars and the braid group action without its hypotheses

A reader who stops at the Summary takes away two statements the layers do not make.

- First bullet (line 21): "the graded rank of `Hom(B, B′)` is the standard form `(ch B, ch B′)`". For `B = B′ = B_s`, §1.4's Check computes `(b_s, b_s) = 1 + v²` and `grk End^•(B_s) = 1 + v⁻²` in the grading of Conventions 4. §1.4 has the correct `\overline{(ch B, \overline{ch B′})}`; use it here.
- Third bullet (lines 31–36): the complexes "satisfy the braid relations, and give a monoidal functor from the Artin–Tits braid group", and "for finite `W` the action is faithful", with no hypothesis on the realization. §3.3 proves the braid relations only in Rouquier's setting and in type `A` and says "No statement is made for other realizations", Scope lists the general case as not sourced, and §5.2 proves faithfulness for the geometric realization of a finite `W` over `ℝ`. Add "in the settings of §3.3" and "for the geometric realization over `ℝ`".

## C01 — The Summary's definition of a realization includes the binomial condition; Conventions 2, §0.1 and the Lean structure do not

The Summary (lines 6–8) defines a realization "together with a condition on two-colored quantum binomials for each finite `m_st`". Conventions 2, §0.1 and `Realization` in `Suggested.lean` define it without that condition, and Conventions 3 calls a realization with it an Abe realization; §0.3 then treats the `A₂` matrix "viewed as a realization of `I₂(6)`", which fails the condition over `ℤ` (`[6 choose 3]` is `±2` at `a_st a_ts = 1`). Drop the clause from the Summary, or say "an Abe realization satisfies moreover …".

## C02 — The Elias–Williamson *Soergel calculus* numbers are those of arXiv v1, which the published version does not share

The README's numbers (Assumption 3.7, Remark 5.3, (3.3), and the rest) match arXiv:1309.0865v1. Hazi, citing the Represent. Theory article, calls the same items Assumption 3.9 and Remark 5.4 (Hazi lines 1229–1238), so a reader holding the journal version will not find them. The References say "arXiv numbering" for Soergel, Jensen and Krasner; say "numbering of arXiv v1" for this entry too.

## C03 — §6.2 points to §0.2 for an "`sl_n` realization" that §0.2 does not define

Line 1160 defines the reduced theory with "the `sl_n` realization `R̄_n` (§0.2)". §0.2 lists the geometric, Soergel, Cartan-matrix, `gl_n` and dihedral realizations, and none under that name; §3.3 uses the name for the geometric representation of `S_n`. Say which is meant in §6.2 (the sentence that follows needs `X` to be the span of the roots `x_i − x_{i+1}`, over `ℚ`), or add it to §0.2.

## C04 — `demazureSurjective_of_isUnit_two` asks an implementer for very little and carries two unused hypotheses

On a copy of the file it is closed by `intro s; obtain ⟨u, hu⟩ := h` followed by the two witnesses `u⁻¹ • P.coroot s` and `u⁻¹ • P.root s`, each checked by `simp [P.coroot_root, ← hu]`, with `[Module.Free k X]` and `[Module.Finite k X]` removed. If it is kept as a sanity check on `DemazureSurjective`, mark it as one and drop the two instance hypotheses; the same two hypotheses are also not needed by the route given for `isLeftRegular_root_of_demazureSurjective` (the splitting `X = kα_s ⊕ ker f` needs only `f(α_s) = 1`).

## N01 — A process phrase in Scope

"not yet sourced" (Scope, line 1360) describes the state of the text; "not sourced, and not a target here" says the same timelessly.

## Questions for the author

- Is the graded `B_s` really out of reach at the pins? The docstring says the regrading of Conventions 4 and the graded tensor product over `R^s` are not available, but Tau Ceti has `TauCeti.InternalGrading.ofDecomposition` and `TauCeti.GradedModuleCat.bimoduleTensor`. If `B_s` can be built as a short definition, the type `A` braid relations become statable as `Nonempty (TauCeti.KhovanovSeidelRelations …)`. I did not attempt the construction.

## Previous findings

- R01 (sign of balance and of the odd Demazure braid relation): repaired. §0.3 now has "*odd-balanced* means `[m_st − 1]_s = [m_st − 1]_t = −1`" and §0.4 "`∂_s∂_t⋯∂_s = −[m − 1]_s · ∂_t∂_s⋯∂_t`"; recomputed for `m = 3` and `m = 5` (table below).
- R02 (Demazure surjectivity for Cartan realizations): repaired. §0.3: "so it is a hypothesis on a realization from a generalized Cartan matrix, not a consequence", with both `A₁` lattices as Checks and KacMoody §0.3 cited.
- R03 (setting of Rouquier's formula): repaired. §3.4: "For a reflection faithful realization over an infinite field of characteristic `≠ 2` … whose Rouquier complexes satisfy the braid relations of §3.3".
- R04 (positivity in §1.4): repaired. "with self-dual `h_y ∈ 𝒜` … Nothing is claimed here about the signs".
- R05 (second owner of the finite-Weyl basis): repaired. §1.1 adds the comparison with SpringerResolutionAndCharacteristicCycles §11.3, and Scope and the supplier contracts name it.
- R06 (three false sentences): repaired, all three (`n = 2`; `−δ_s · s(δ_s)`; the induction step with Corollary 4.3 and §1.2.5).
- C01–C06, N01, N02: applied (padding declarations removed, Hazi's numbers in arXiv v3 form, Elias–Krasner §§5.1–5.2, Elias–Khovanov Proposition 2.11, §6.5 of Soergel calculus, §4.5 on the *Needs:* line of §5.1, the description updated, pull-request numbers removed, docstring names in prose).

## Verified sound

| target | instances tried | values on each side | result |
|---|---|---|---|
| 0.3 Demazure surjectivity | `2` a unit; `P = ℤω` and `P = ℤα` for `A₁` over `ℤ`, `𝔽₂` | `α^∨(α/2) = 1`; `f(α) ∈ 2ℤ`; `λ(h) ∈ 2ℤ` | sound; EW-SC Assumption 3.7 at line 874 |
| 0.3 balance; 0.4 braid relation | `m = 3`: `(−1,−1)`, `(2,½)`, `(1,1)`; `m = 5`: `(−2,−φ²/2)`, `(3,φ²/3)`, `(3,φ⁻²/3)`; `m = 4, 6` | ratios `1, −2, −1`; `1.236, −1.854, 4.854`, each `= −[m−1]_s`; even `m`: equal | sound; Elias Claim A.7 `λ = [m−1]_y` |
| 0.3 Abe condition | `m = 2`; `I₂(8)` with `a = −√2` | Hazi (15): `a_st = a_ts = 0`; `[8 choose 4] = ±2 ≠ 0` at `xy = 2` | sound |
| 0.3 reflection faithful | Soergel 1.5, 1.7, 1.8; EW-SC 3.8 | infinite dihedral: every non-identity element fixes a hyperplane | sound |
| 0.5 Theorem A (Lean) | `n = 0, 1, 2, 3, 4`; trivial ring | `[2 choose 1]_s = x`; `[3 choose j] = xy−1`; `[4 choose 2]_s = (xy−2)(xy−1)`; `Nontrivial` needed | matches Hazi's same-color binomial |
| 1.1 Hecke algebra, KL basis | `b_s`; `S₃`; Springer map | self-dual; `b_sb_tb_s = b_sts + b_s`; `C′_s = T_s + v⁻¹ ↦ H_s + v` | sound |
| 1.2 Bott–Samelson | `z_s`; `δ → δ + c` | `μ(z_s) = α_s`; `c⊗1 − 1⊗c = 0` for invariant `c` | sound |
| 1.3 character (Check) | `r = δ_s` | difference `δ(2δ−α)⊗1 − δ⊗(2δ−α) = 0` | sound |
| 1.4 Hom formula, `𝔻` | `(R, R(1))`, `(R(1), R)`, `(B_s, B_s)`; `𝔻R_x` | `v`, `v⁻¹`, `1 + v⁻²` both sides; `f₁·r = x(r)·f₁` gives `R_x` | sound; Summary differs (R04) |
| 2.1 relations | split then merge; barbell | `f∂_s(1)⊗g = 0`; `α_s` | sound; EW-SC Def. 5.2, Remark 5.3; Hazi Cor. C |
| 2.2 functor | barbell image | `1 ↦ z_s ↦ α_s` | sound; EW-SC Def. 5.12, Claim 5.13 |
| 2.4 Karoubi envelope | `w = s`, `y̲ = (s, s)` | `B_{(s,s)}(−1) ≅ B_s ⊕ B_s(−2)`, `ℓ(e) = 0 < 1` | R02; rest sound (Lemma 6.24, Def. 6.23, JW 3.3–3.4) |
| 3.1 monoidal `K^b` | `R[1] ⊗ R[1]` | zero differentials, `R[2]` | sound; Mathlib instance at `Algebra/Homology/Monoidal.lean` |
| 3.2 Rouquier complexes | terms of `F_s ⊗ F_s⁻¹`; characters | `B_s(−1)`, `B_sB_s ⊕ R`, `B_s(1)`; `H_s`, `H_s⁻¹` | sound |
| 3.3 `gl_n`, 6 invertible | span of `α_i, α_j` against fixed space | zero iff `3a = 0` (adjacent), `2a = 0` (distant) | sound; Rouquier needs `2m_st` a unit |
| 3.4 Rouquier's formula | `(x, y) = (s, e)`, `(s, s)` | `Hom(F_s, R) = 0`; `End^•(B_s)/(ημ) = R·id` | sound; LW Theorem 1.1, Remark 3 |
| 4.1 forms, Lefschetz | `x = s` | `(ρ − ρ(α^∨)δ)(α^∨) = 0`; `ρ` acts by `ρ(α_s^∨)` | sound |
| 4.2 Soergel's conjecture, HL, HR (headline) | `x = s`; induction step | sign `(−1)^0`; Corollary 4.3: `HR(x,s)` and `S(y)`, `y < xs` | sound |
| 4.3 KL positivity (headline) | `S₃`; `b_s²`; trivial group in Lean form | `P = 1`; `v + v⁻¹`; coefficient `1` | sound; statable (R03) |
| 4.5 characteristic-zero transfer | `B₂` rescaling; `a_st a_ts`; fixed spaces | `−√2, −√2`; `{0,1,2,3}`; rank of a rational matrix | sound |
| 5.1 `p`-canonical basis | JW Proposition 4.2 (1)–(7), Lemma 4.3 | seven clauses match the bullet | sound |
| 6.1–6.4 Euler characteristic (headline) | `σ₁^{±1}`; Hopf | `U`, `−q⁻⁴aU`; `Uz = −q⁻¹`, `Ub = q⁻³a`; three Hopf forms equal | sound |
| 6.2 `HHH` | trivial braid; reduced, `n = 1` | `U^n`; `R̄_1 = ℚ`, series `1` | sound; `sl_n` pointer (C03) |
| 6.5 normalized invariant | unknot from `1`, `σ₁`, `σ₁⁻¹`; unlink; Hopf skein; reduced unknot | `C`, `C`, `C`; `C²`; skein holds; reduced `q²ν⁻¹ ≠ 1` | R01; unreduced sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | KacMoody §§0.1–0.3, 2.1 | yes | yes | §0.3: lattices `P`, `Y` in perfect pairing with `α_i ∈ P`, `h_i ∈ Y` |
| §0.4 | KLRAlgebras §0.1 | yes | yes | `∂_r` on `MvPolynomial (Fin n) k` |
| §0.5 | TemperleyLieb Layer 2, Layer 6 | yes | yes | diagrams; one-colored projectors |
| §1.1 | KazhdanLusztigCombinatorics §§1.1–1.3 | yes | yes | bar involution at `c = v − v⁻¹` |
| §1.1 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | `(T_s − v)(T_s + v⁻¹) = 0`; it does not name its basis `C′`, the README does |
| §1.4 | TwoKacMoodyAlgebras §0.5 (and §0.4) | yes | yes | graded Krull–Schmidt over a field |
| §2.1 | TwoKacMoodyAlgebras §§0.2–0.4 | yes | yes | one-object case |
| §2.2 | TwoKacMoodyAlgebras §0.3 | yes | yes | universal property |
| §2.3 | TemperleyLieb §5.1 | yes | yes | cellular algebras; categories added here |
| §2.4 | TwoKacMoodyAlgebras §§0.4–0.5 | yes | yes | complete local case added here |
| §§3.1, 4.4, 6.3 | EquivariantGlNLinkHomology §1.5 | yes | yes | Gaussian elimination in any additive category |
| §4.3 | KazhdanLusztigCombinatorics §1.3 | yes | yes | |
| §4.4 | KazhdanLusztigCombinatorics §1.4 | yes | yes | |
| §4.5 | KacMoody §0.1 | yes | yes | |
| §6.1 | HochschildHomologyAndHKR §§1.2, 4.4, 4.5, 8.2, 8.4 | yes | yes | §4.4 needs `A` projective over `k`: true for `R_n` |
| §6.1 | KhovanovArcAlgebras §6.1 (open, declared dependency) | yes, at its head | yes | internal grading on Hochschild chains |
| §§6.3, 6.5 | GeometricTopology §§4.2, 4.6 | yes | yes | |
| §6.4 | TypeAHeckeAlgebras §2.1, Conventions 1–3 | yes | yes | |
| §6.5 | TypeAHeckeAlgebras §2.3 | yes | yes | `F_n = C^{n−1}λ^w τ`, unknot value `1` |

- Source locators checked against the text this round: about 60, in 14 works (EW-SC v1, EW-Hodge v2, Hazi v3, Elias, Soe, Rou, LW, Hog, Kh, JW, Jensen, EK, EKr, Kr).
- Library declarations opened at the pin: `CoxeterMatrix.HeckeAlgebra` and `T`, `T_mul_self`, `lift`, `unitT`, `Tw` (`GroupTheory/Coxeter/Hecke/Basic.lean`), `basisTw`, `regularRep` (`Hecke/Basis.lean`), `reverse` (`Hecke/Reverse.lean`), `CoxeterMatrix.geometricForm` (`Coxeter/Geometric/Basic.lean`), `TauCeti.TemperleyLieb.Rel` (`Algebra/TemperleyLieb/Basic.lean`), `ocneanuTrace` and `existsUnique_isMarkovTrace` (`Algebra/TypeAHeckeAlgebra/OcneanuTrace/Basic.lean`), `heckeBraidInvariant` (`KnotTheory/Hecke/Trace.lean`), `SplitK0`, `exists_equiv_iso_of_iso_biproduct`, Mathlib `HomologicalComplex.monoidalCategory`.
- Cross-roadmap citations: 19 rows above, resolved on main and at the KhovanovArcAlgebras head.
- Overlap check: read BGGCategoryO, AnnularKhovanovHomology, TensorProductAlgebrasAndKnotHomology, KhovanovArcAlgebras, EquivariantGlNLinkHomology, TypeAHeckeAlgebras, TwoKacMoodyAlgebras; shared objects and owners: finite-Weyl Kazhdan–Lusztig basis, SpringerResolutionAndCharacteristicCycles §11.3 (cited and compared); `gl_n` Demazure operators, KLRAlgebras §0.1 (cited); Gaussian elimination, EquivariantGlNLinkHomology §1.5 (cited); the Ocneanu trace, TypeAHeckeAlgebras (cited). BGGCategoryO consumes §§1.2–1.4, 4.2, 4.5 and owns nothing stated here.
- Dependency check: `depcheck: 49 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed, the targeted build included.
- Elaboration: the 21 elaborated types were compared with the README (no lost binder; `X` free and finite are instance hypotheses of the theorems, not of `Realization`, as its docstring says). One-tactic probes on a copy: `aesop` closes neither `demazureSurjective_of_isUnit_two` nor `isJonesWenzl_unique`, `simp` does not close `exists_twoColoredBinomial`; the first closes in three lines (C04); the other theorems were judged by reading. The statement of R03 elaborates.
- Computations: Demazure braid ratios for eleven Cartan pairs with `m = 3, 4, 5, 6` (exact division checked); all Layer 6 identities re-derived by hand (`Uz`, `Ub`, `Clz`, `Cl⁻¹b`, `C^n l^w`, the three unknots, Hopf in three forms, the skein relation, the reduced unknot).
- Downstream use: Soergel's conjecture for the Cartan realization of a finite Weyl group over a field `K` of characteristic `0` (BGGCategoryO; §4.5), 7 clauses: `W` → Mathlib `CoxeterSystem`, KacMoody §2.1; realization over `ℚ` → §0.2, KacMoody §§0.1–0.3; base change → §0.1; reflection faithful over `K` → §0.3, §4.5; `SBim`, `B_x` → §§1.2, 1.4; `ch` → §1.3; `b_x` → §1.1. Not statable (no graded `B_s`).
- Downstream use: Kazhdan–Lusztig positivity for every Coxeter system, 4 clauses: `(W, S)` → Mathlib; `H`, `H_y` → Tau Ceti `CoxeterMatrix.HeckeAlgebra`, `basisTw`; bar involution and `b_x` → §1.1, expressible by two hypotheses; proof → §§4.2–4.3. Statable (R03).
- Downstream use: `χ(β) = (−q)^w U^n ·` Ocneanu trace, 6 clauses: `β` → `TauCeti.BraidGroup`; `F^H(β)` → §3.3; `HH` → §6.1 and its suppliers; `w` → `TauCeti.ArtinGroup.exponentSum`; trace → `TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace`; `U`, `z` → §6.4. Not statable (no `HHH`).

Source independence: 16 passages compared with 8 sources (EW-SC, EW-Hodge, Hazi, Soe, LW, Rou, Hog, JW), none shared beyond what the mathematics forces (Hazi's Theorems A and B, the definition of an invariant form, the diagram description of `2TL`); largest share EW-SC, 38 of about 210 locators; contents compared with EW-SC: independent (Layer 0 draws on its §3.1–3.3 and on Hazi before the Hecke algebra of its §2; Layer 1 merges §2 with §§3.4–3.5; §§4 and 7 have no layer; Layers 3–6 come from other sources).

Research link: Layer 4 is Elias–Williamson's proof of Soergel's conjecture and Kazhdan–Lusztig positivity (2014); Layer 5 the `p`-canonical basis of Jensen–Williamson (2017); Layer 6 Khovanov's triply graded homology (2007) in Hogancamp's normalization (2018); BGGCategoryO uses §4.5 for the Kazhdan–Lusztig conjecture. Rests on the README and the sources read.

Scope: mainstream mathematics — Elias–Williamson, Ann. of Math. 180 (2014) and Represent. Theory 20 (2016); Soergel, J. Inst. Math. Jussieu 6 (2007); Khovanov, Int. J. Math. 18 (2007); Hogancamp, Geom. Topol. 22 (2018); Hazi, Bull. Lond. Math. Soc. 56 (2024). Venues read from Hazi's and Elias–Krasner's reference lists and the arXiv records; no cited author matches the pull request's author.

## Not verifiable

- Hazi, Bull. Lond. Math. Soc. 56 (2024), and the published Elias–Williamson *Soergel calculus*: only the arXiv versions were read (Hazi v3, EW-SC v1); the published numbering of EW-SC is known only through Hazi's citations (C02).
- Abe, *A bimodule description of the Hecke category*: cited only through Hazi; not read.
- Jensen's and Jensen–Williamson's standing hypotheses beyond the statements cited (their §§2–3) were read only where a locator pointed.

## Source issues

- **Misprint** in EW-SC at §3.1, the paragraph after Definition 3.5 (arXiv v1, p. 21): the source says the two-colored quantum numbers are taken at `x = a_st`, `y = a_ts`; it should be `x = −a_st`, `y = −a_ts` as in Elias's appendix, since otherwise the `A₂` Cartan matrix, called balanced there, has `[2] = −1`; affects a stated result.
- **Misprint** in Hazi at (15), §5 (arXiv v3, p. 15): the source says, for `m_st = 2`, that the pairing of `α_s^∨` with `α_t` equals a pairing written with two coroots; it should be the pairing of `α_t^∨` with `α_s`; affects nothing.

## For the human reviewers

- Four arguments are written in the README itself and not taken from a source, as it says: base change of the type `A` braid relations (§3.3), the `gl_n` adaptation of Rouquier's proof (§3.3), the characteristic-zero transfer (§4.5), base change of stabilization (§6.3). The results are classical; the routes are the roadmap's.
