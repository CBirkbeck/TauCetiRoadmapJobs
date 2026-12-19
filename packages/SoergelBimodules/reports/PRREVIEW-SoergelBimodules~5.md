# Review of SoergelBimodules (pull request #7172 at 7878061)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason. Layer 2 takes the image of the `2m_st`-valent vertex under the functor to bimodules from Elias's dihedral construction, and the linear independence of double leaves from *Soergel calculus* alone, at a generality (Demazure surjectivity and the Abe condition over a domain) where Elias–Williamson themselves say those arguments do not apply; the `A₂` root lattice over `𝔽₃` satisfies every hypothesis of the layer and Elias's construction is not available for it. All four findings of the previous review are repaired. There is one small correction and no format note; nothing is left for a human beyond the arguments written in the roadmap itself.

## R01 (P2) — §2.2 defines `ℱ` on the `2m_st`-valent vertex by a morphism that does not exist at the layer's generality, and §2.3 takes the double leaves basis from a proof its authors withdrew at that generality

§2.2 (lines 632–640) sends the `2m_st`-valent vertex "to the morphism `B_{sts⋯} → B_{tst⋯}` of Elias, *The two-color Soergel calculus*" and asks to prove well-definedness "for any realization satisfying the hypotheses of the layer", on the strength of *Soergel calculus* Claim 5.13. An implementer who follows this builds on a construction that is not defined for some realizations the layer admits, and on a claim its authors corrected.

Elias builds that morphism from the Frobenius extension `R^{s,t} ⊂ R` with trace `∂_{s,t} = ∂_s∂_t⋯`, which needs more than Demazure surjectivity (Elias, Proposition 3.27: local non-degeneracy and lesser invertibility; the sentence before it says that surjectivity of `∂_s` and `∂_t` does not give surjectivity of `∂_s∂_t`). Elias–Williamson, *Localized calculus for the Hecke category* (arXiv:2011.05432), §5 (the paragraphs before §5.1, and §5.3), say that Claim 5.13 was in error in assuming only Demazure surjectivity, that Elias's formula needs `R` Frobenius over `R^{s,t}` with trace `∂_{s,t}`, and that in the generality of Abe's condition the image of the vertex is Abe's. A witness inside the layer: the Cartan realization of `A₂` on the root lattice (§0.2 with `P` the root lattice), base-changed to `𝔽₃`. It is over a domain, Demazure surjective (`α_s^∨(α_t) = −1`, and the fundamental coweight is `1` on `α_s`), satisfies the Abe condition (`[3]_s = a_st a_ts − 1 = 0`), and has no `H₃`. But `∂_s∂_t∂_s` on the cubics in the roots takes the values `−6, 3, 3, −6` on `α_t³, α_sα_t², α_s²α_t, α_s³` (computed in `ℤ[x₁, x₂, x₃]` with `α_s = x₁ − x₂`, `α_t = x₂ − x₃`), so it vanishes modulo `3` in degree `6`, does not reach `1 ∈ R^{s,t}`, and is not a Frobenius trace.

The same passage of *Localized calculus* (§5, before §5.1, and §5.2) says that the linear independence of double leaves in *Soergel calculus* was argued through a localization functor defined by way of Elias's `ℱ`, that this argument was faulty in general, and that the functor is constructed in general in that paper; with it, the basis theorem needs the rotatable Jones–Wenzl projectors (the Abe condition, by Hazi Theorem B) and Demazure surjectivity, which are the layer's hypotheses. So the statement of §2.3 (lines 655–658) and of the Summary's second bullet is right, but Theorem 6.11 and Corollary 6.13 of *Soergel calculus* alone do not prove it at that generality.

The smallest change. In §2.2, take the image of the `2m_st`-valent vertex from Abe, *A homomorphism between Bott–Samelson bimodules*, Theorem 1.2 (his Theorem 3.9): over a domain, with `S` finite, Demazure surjectivity and his Assumption 1.1, there is a bimodule map between the two alternating Bott–Samelson bimodules sending `1 ⊗ ⋯ ⊗ 1` to `1 ⊗ ⋯ ⊗ 1`; say that Elias's formula gives it when `R` is Frobenius over `R^{s,t}`, and cite *Localized calculus* §5.3 for the correction of Claim 5.13. In §2.3, add *Localized calculus* (its construction of the localization functor, and §5.2) beside Theorem 6.11 as the source of linear independence. Add the work to the References, and the `𝔽₃` example as a Check of §2.2.

## C01 — §2.5 derives Elias–Khovanov's theorem over every field of characteristic `≠ 2` from an equivalence stated for infinite fields

The Type `A` bullet of §2.5 (lines 745–750) states the result "over a field of characteristic `≠ 2`" and asks to "derive Theorem 1 there from the equivalence above", but the equivalence above is for an infinite field (the hypotheses of §1.3), and Elias–Khovanov also quote Soergel for an infinite field of characteristic `≠ 2` (EK lines 229–230, 344–345). Write "infinite field" in the bullet, or say how the finite fields are reached.

## Source issues

- **Error** in EW-SC at Claim 5.13, §5.3 (arXiv v1, p. 45): the source says the functor to Bott–Samelson bimodules is well defined under Demazure surjectivity alone; it should require also that the image of the `2m`-valent vertex exists (Elias's Frobenius hypotheses, or Abe's Assumption 1.1); affects a stated result; corrected in print at Elias–Williamson, *Localized calculus for the Hecke category*, §5.
- **Gap** in EW-SC at Theorem 6.11 (arXiv v1, p. 63): the source says double leaves are linearly independent by a localization functor defined through the functor of §5.3; it should construct that functor independently; affects the proof; corrected in print at *Localized calculus for the Hecke category*, §§4–5.2.
- **Misprint** in EW-SC at §3.1, the paragraph after Definition 3.5 (arXiv v1, p. 21): the source says the two-colored quantum numbers are taken at `x = a_st`, `y = a_ts`; it should be `x = −a_st`, `y = −a_ts`, since otherwise the `A₂` Cartan matrix, called balanced there, has `[2] = −1`; affects a stated result.
- **Misprint** in Hazi at (15), §5 (arXiv v3, p. 15): the source says, for `m_st = 2`, that the pairing of `α_s^∨` with `α_t` equals a pairing written with two coroots; it should be the pairing of `α_t^∨` with `α_s`; affects nothing.

## Previous findings

- R01 (reduced homology off by `q²ν⁻¹`): repaired. §6.5: "Normalize `HHH̄(β)` (§6.2) with the exponent `w − n + 1` in place of `w − n`", with the reduced unknot as a Check; recomputed, `νq⁻² · C · P/U = P` and the unknot gives `1`.
- R02 (classification in §2.4 needs `y̲` reduced): repaired. "any `B_{y̲}(i)` with `y̲` a reduced expression of some `y < w` in the Bruhat order", which is Theorem 6.25 of *Soergel calculus* (EW-SC line 2650).
- R03 (positivity statable and absent): repaired. `IsBarInvolution`, `IsKazhdanLusztigElement`, `IsKazhdanLusztigElement.coeff_nonneg`, `exists_structureConstants_nonneg` and `exists_inverseKazhdanLusztig_nonneg` are stated on `CoxeterMatrix.HeckeAlgebra`, and the docstring no longer says they are not statable.
- R04 (Summary's Hom formula and braid action): repaired. "the graded rank of `Hom^•(B, B′)` over `R` is `\overline{(ch B, \overline{ch B′})}`"; the third bullet now names Rouquier's setting, type `A`, and "for finite `W` and its geometric realization over `ℝ`".
- C01–C04, N01: applied (Abe's condition separated from the definition in the Summary; "cited in the numbering of arXiv v1" in the References; the `sl_n` realization defined in §6.2; the one-line Demazure declaration removed; "not sourced, and not a target here").

## Verified sound

| target | instances tried | values on each side | result |
|---|---|---|---|
| 0.1 realizations, base change | `A₁` with `(α, α^∨) = (2, id)`, `(1, 2·id)`; `m = 3`, `a = −1` | `s = −1` both; `[3]_s = 0`, `st(α_s) = α_t` | sound; EW-SC Definition 3.1 and the text after it |
| 0.2 examples | `I₂(4)`, `a = −√2`; `gl_2` | `[4]_s = x(xy − 2) = 0`, `[4 choose 2] = (xy−2)(xy−1) = 0`; `s(x₁) = x₂` | sound; EW-SC Example 3.2 |
| 0.3 conditions | `I₂(8)` at `xy = 2`; both `A₁` lattices | `[8 choose 4] = (−2)(−1)(−1)(−1)/1 = 2 ≠ 0`; `f(α) ∈ 2ℤ`, `λ(h) ∈ 2ℤ` | sound; Assumption 3.7, Definition 3.8, Hazi (15) |
| 0.4 Demazure operators, Frobenius | pairing of `{1, δ}` with `{α − δ, 1}`; uniqueness of `gδ + h` over a non-domain | Gram matrix `(1,0;0,1)`; `gα = 0 ⇒ g = 0` by regularity | sound; Claim 3.9, Remarks 3.10, 3.12; Elias Claims 3.25, A.7 |
| 0.5 two-colored JW (Lean) | `n = 0, 1, 2`; left-killed against two-sided | `JW = 1`; `1 + [2]_s⁻¹e₁`; `ι(f)f = f = ι(f)` | sound; Hazi §1, Theorems A, B |
| 1.1 Hecke algebra, comparison maps | `ι : v ↦ v⁻¹` on `c = v − v⁻¹`; `C′_s` | parameter `v⁻¹ − v`; `T_s + v⁻¹ ↦ H_s + v` | sound; pin: `T_mul_self`, `T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` |
| 1.2 Bott–Samelson bimodules | `z_s` against EW's `Δ_s` | `δ⊗1 − 1⊗s(δ) = δ⊗1 + 1⊗(α − δ)` | sound; EW-SC §3.3–3.4 |
| 1.3–1.4 character, Hom formula | `B_s`; `(R, R(1))` | `H_s + v`; `v` on both sides (bar needed) | sound; EW-Hodge §3.3, Theorem 3.6 |
| 2.1 generators and relations | Definition 5.2, Remark 5.3; Hazi Corollary C, Remark 5.3 | relations (5.1)–(5.12), `H₃` incomplete | sound |
| 2.2 functor `ℱ` | `A₂` root lattice over `𝔽₃` | hypotheses hold; `∂_s∂_t∂_s` on root cubics `= −6, 3, 3, −6 ≡ 0` | R01 |
| 2.3 double leaves | `Hom(s, s)`; Theorem 6.11, Corollary 6.13, Proposition 6.22, Remark 2.13 | two leaves, degrees `0, 2`: `1 + v⁻²` | statement sound; source incomplete (R01) |
| 2.4 Karoubi envelope | `w = s`; Lemma 6.24, Theorem 6.25, Definition 6.23, Corollaries 6.26, 6.27 | reduced `y̲` of `y < w`: only `y = e`, `B_∅ ≠ B_s` | sound |
| 2.5 equivalence | Theorem 6.28, Remark 6.29; EK Theorem 1, Proposition 2.11 | "Soergel realization"; EK: infinite field | sound up to C01 |
| 3.1 monoidal `K^b` | `R[1] ⊗ R[1]` | zero differentials, `R[2]` | sound |
| 3.2 inverses | terms of `F_s ⊗ F_s⁻¹` | `B_s(−1)`; `B_sB_s ⊕ R`; `B_s(1)` | sound |
| 3.4 Rouquier's formula | `(x, y) = (s, e)`; LW Theorem 1.1, Remark 3 | `Hom(F_s, R) = 0`; source has `Hom(F_x, F_{y⁻¹}⁻¹[i])` | sound |
| 4.1 forms, Lefschetz | `x = s` | `α_s^∨(ρ − ρ(α_s^∨)δ_s) = 0`; `ρ` acts by `ρ(α_s^∨)` | sound; EW-Hodge §§1.1, 3.3, Lemma 3.7 |
| 4.2 Soergel's conjecture, HL, HR (headline) | `x = s`; Corollary 4.3 | sign `(−1)^0`; "`HR(x, s)` and `S(y)`, `y < xs`, give `S(xs)`" | sound; Theorems 1.1, 1.3, 1.4 |
| 4.3 KL positivity (headline, Lean) | uniqueness of `b_x` without a Bruhat condition; `b_s²` | top coefficient in `vℤ[v] ∩ v⁻¹ℤ[v⁻¹] = 0`; `v + v⁻¹` | sound; Corollary 1.2 |
| 4.4 linearity, inverse positivity (Lean) | `x = s`; `x = st` in `S₃` | `g_e = −v`; `H_{st} = b_{st} − vb_s − vb_t + v²`, signs `(−1)^{ℓ(x)−ℓ(z)}` | sound; Lemma 6.4, Proposition 6.8, Theorem 6.9, Remark 6.10 |
| 4.5 characteristic-zero transfer | `B₂` rescaling | `−√2, −√2`, same reflections | sound |
| 6.1 Hochschild cohomology | `n = 1`; `HH(B_s)`, `n = 2` | `U`; `a⁰`: `q/(1−q²)²`, `a²`: `q⁻⁵/(1−q²)²` | sound; Hog Proposition 3.10, Definition 3.1 |
| 6.4 Euler characteristic (headline) | `Uz`, `Ub`; Hopf | `−q⁻¹`, `q⁻³a`; both forms equal iff `U(1 − q²) = 1 + q⁻²a` | sound |
| 6.5 normalized invariant | unknot; reduced unknot | `C = (𝔞⁻¹ − 𝔞)/(q⁻¹ − q)`; `(νq⁻²)⁰ · 1 = 1` | sound; Hog Corollary 3.13 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | KacMoody §§0.1–0.3, 2.1 | yes | yes | §0.3: `P`, `Y` in perfect pairing with `α_i ∈ P`, `h_i ∈ Y` |
| §0.4 | KLRAlgebras §0.1 | yes | yes | `∂_r` on `MvPolynomial (Fin n) k`, over every `k` |
| §0.5 | TemperleyLieb Layer 2, Layer 6 | yes | yes | |
| §1.1 | KazhdanLusztigCombinatorics §§1.1–1.3 | yes | yes | §1.2: bar involution at `c = v − v⁻¹` |
| §1.1 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | `(T_s − v)(T_s + v⁻¹) = 0`, bar involution, KL basis |
| §1.4 | TwoKacMoodyAlgebras §0.5 | yes | yes | `SplitK0`, `LaurentK0` |
| §2.1 | TwoKacMoodyAlgebras §§0.2–0.4 | yes | yes | |
| §2.2 | TwoKacMoodyAlgebras §0.3 | yes | yes | |
| §2.3 | TemperleyLieb §5.1 | yes | yes | cellular algebras; categories added here |
| §2.4 | TwoKacMoodyAlgebras §§0.4–0.5 | yes | yes | §0.4 has the field case, as the README says |
| §§3.1, 4.4, 6.3 | EquivariantGlNLinkHomology §1.5 | yes | yes | Gaussian elimination in any additive category |
| §4.3 | KazhdanLusztigCombinatorics §1.3 | yes | yes | |
| §4.4 | KazhdanLusztigCombinatorics §1.4 | yes | yes | `Q = εJ`, so nonnegativity is the claim for `Q` |
| §4.5 | KacMoody §0.1 | yes | yes | |
| §6.1 | HochschildHomologyAndHKR §§1.2, 4.4, 4.5, 8.2, 8.4 | yes | yes | §4.4 needs `A` projective over `k`: true for `R_n` |
| §6.1 | KhovanovArcAlgebras §6.1 (open, declared in the description) | yes, at its head | yes | internal degree on Hochschild chains and cochains |
| §§6.3, 6.5 | GeometricTopology §§4.2, 4.6 | yes | yes | |
| §6.4 | TypeAHeckeAlgebras §2.1, Conventions 1–3 | yes | yes | |
| §6.5 | TypeAHeckeAlgebras §2.3 | yes | yes | `Cλa = 1 = Cλ⁻¹b`, unknot value `1` |

- Source locators checked against the text this round: about 70, in 10 works (EW-SC v1, EW-Hodge v2, Hazi v3, Elias v2, LW, Hog, EK, JW, Abe-BS, and Elias–Williamson's *Localized calculus*, which the README does not cite).
- Library declarations opened at the pin: `CoxeterMatrix.HeckeAlgebra`, `T_mul_self`, `lift`, `unitT`, `Tw`, `Tw_wordProd`, `T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` (`GroupTheory/Coxeter/Hecke/Basic.lean`), `basisTw`, `regularRep` (`Hecke/Basis.lean`), `reverse`, `reverse_Tw` (`Hecke/Reverse.lean`), `SymmetricAlgebra.isLeftRegular_ι`, `dividedDifference` (`LinearAlgebra/SymmetricAlgebra/DividedDifference.lean`), `geometricRepresentation`, `isLiftable_geometricReflection`, `BruhatLE`, `matsumoto`, `TemperleyLieb.jonesWenzl`, `KhovanovSeidelRelations`, `bimoduleMonoidalCategory`, `bimoduleTensorShiftIso`.
- Cross-roadmap citations: 19 rows above, resolved on main and at the KhovanovArcAlgebras head.
- Overlap check: read BGGCategoryO, AnnularKhovanovHomology, TensorProductAlgebrasAndKnotHomology, KhovanovArcAlgebras, EquivariantGlNLinkHomology, TypeAHeckeAlgebras, TwoKacMoodyAlgebras; shared objects and owners: finite-Weyl Kazhdan–Lusztig basis, SpringerResolutionAndCharacteristicCycles §11.3 (cited and compared in §1.1); `gl_n` Demazure operators, KLRAlgebras §0.1 (cited); Gaussian elimination, EquivariantGlNLinkHomology §1.5 (cited); the Ocneanu trace, TypeAHeckeAlgebras (cited). BGGCategoryO names this roadmap as the owner of Soergel bimodules and owns nothing stated here.
- Dependency check: `depcheck: 52 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `UNRESOLVED: TauCetiRoadmap/SoergelBimodules/README.md:1154: KhovanovArcAlgebras §6.1: no roadmap has that name`, one line, set aside below.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (nine). The elaborated types were compared with the README (no lost binder). One-tactic probe on a copy (`rfl`, `simp_all`, `infer_instance`, `aesop`): none of the nine theorems closes. The pull request's description was read against the head: no sentence contradicts it.
- Downstream use: Soergel's conjecture for the Cartan realization of a finite Weyl group over a field `K` of characteristic `0` (BGGCategoryO; §4.5), 7 clauses: `W` → Mathlib `CoxeterSystem`, KacMoody §2.1; realization over `ℚ` → §0.2, KacMoody §§0.1–0.3; base change → §0.1; reflection faithful over `K` → §§0.3, 4.5; `SBim`, `B_x` → §§1.2, 1.4; `ch` → §1.3; `b_x` → §1.1. Its route passes through `ℱ` of §2.2 (R01; in characteristic `0` Elias's formula applies). Not statable (no graded `B_s`).
- Downstream use: Kazhdan–Lusztig positivity for every Coxeter system, 4 clauses: `(W, S)` → Mathlib; `H`, `H_y` → Tau Ceti `CoxeterMatrix.HeckeAlgebra`, `basisTw`; bar involution and `b_x` → §1.1, `IsBarInvolution`, `IsKazhdanLusztigElement`; proof → §§4.2–4.3. Stated in `Suggested.lean`.
- Downstream use: `χ(β) = (−q)^w U^n ·` Ocneanu trace, 6 clauses: `β` → `TauCeti.BraidGroup`; `F^H(β)` → §3.3; `HH` → §6.1 and its suppliers; `w` → `TauCeti.ArtinGroup.exponentSum`; trace → `TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace`; `U`, `z` → §6.4. Not statable (no `HHH`).

Source independence: 14 passages compared with 8 sources (EW-SC, EW-Hodge, Hazi, Elias, LW, Hog, EK, Abe-BS), none shared beyond what the mathematics forces (Hazi's definition of the projector and Theorems A and B, the definition of an invariant form, the three steps of the fullness argument of Remark 6.29); largest share EW-SC, 37 of about 165 locators in the layers; contents compared with EW-SC: independent (§§2.1–2.5 run in the order of its §§5.2, 5.3, 6.1–6.4, 6.5–6.6, 6.7, an order the *Needs:* lines of §§2.2–2.5 force, and each adds matter from Hazi, Jensen–Williamson, Elias–Khovanov; Layers 0, 1 and 3–6 are arranged otherwise).

Research link: Layer 4 is Elias–Williamson's proof of Soergel's conjecture and Kazhdan–Lusztig positivity (2014); Layer 5 the `p`-canonical basis of Jensen–Williamson (2017); Layer 6 Khovanov's triply graded homology (2007) in Hogancamp's normalization (2018); BGGCategoryO uses §4.5 for the Kazhdan–Lusztig conjecture. Rests on the README and the sources read.

Scope: mainstream mathematics — Elias–Williamson, Ann. of Math. 180 (2014) and Represent. Theory 20 (2016); Soergel, J. Inst. Math. Jussieu 6 (2007); Khovanov, Int. J. Math. 18 (2007); Hogancamp, Geom. Topol. 22 (2018); Hazi, Bull. Lond. Math. Soc. 56 (2024). Venues read from Hazi's reference list and the arXiv records; no cited author matches the pull request's author.

## Not verifiable

- The published versions of Hazi and of Elias–Williamson's *Soergel calculus*: only the arXiv versions were read (Hazi v3, EW-SC v1).
- Abe, *A bimodule description of the Hecke category*, Rouquier's and Soergel's papers, Krasner, Jensen and Elias–Krasner: not reopened this round; their locators were checked by the previous review.
- EW-SC Remark 2.4 (arXiv v1, p. 15): the text extraction shows the exponent of `v` as twice the length difference, which would be a misprint; the page could not be rendered to confirm it. The README takes the formula from EW-Hodge Remark 3.2, which is correct.

Automatic checks set aside as false positives: the section check reports the citation of KhovanovArcAlgebras §6.1 as naming no roadmap, because it reads main only; the roadmap is a new folder of an open pull request that the description declares as a dependency, and its §6.1 exists at that head and states what is used.

## For the human reviewers

- Four arguments are written in the README itself and not taken from a source, as it says: base change of the type `A` braid relations (§3.3), the `gl_n` adaptation of Rouquier's proof (§3.3), the characteristic-zero transfer (§4.5), base change of stabilization (§6.3).
