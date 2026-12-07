# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #4683 at 25d8073)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's finding is repaired: Conrad's structure theorem (8.3) and Russell's theorem (5.5) are now stated in `Suggested.lean`, both agree with their sources and elaborate with `sorry` as the only warning. The earlier small correction and format note are repaired too. All fifteen sampled targets match their sources, and every Check I recomputed is correct. There is one small correction, not blocking: 8.3 says its all-characteristic generality is the source's, but Con15 assumes characteristic `p > 0` throughout. Nothing is left for a human to decide.

## C01 — 8.3 says the field has "any characteristic, as in the source", but Con15 assumes characteristic `p > 0` throughout

A reader who opens Con15 at Theorem 5.4 to check the characteristic-zero case of 8.3 (line 1437) and of `exists_isSplitSolvable_isWoundSolvable` finds it is not covered there. The last sentence of the introduction of Con15 (p. 3) fixes "an arbitrary field with characteristic `p > 0`" for the whole paper, and Remark 2.3 repeats that only positive characteristic is treated. The statement itself is true in characteristic zero. Con15, Example 5.5 gives it for every perfect field, characteristic zero included: `G = T ⋉ U` with `U` split, `G_split = T_split ⋉ U`, which is normal as the preimage of `T_split` in the commutative `G/U`, and `G/G_split = T/T_split` is anisotropic. So only the attribution is wrong.

The smallest change is to replace "as in the source" by something like "Con15 assumes characteristic `p > 0`; over a perfect field, in particular in characteristic `0`, the statement is Con15, Example 5.5", and to add Example 5.5 to the locator in the Lean docstring. The same sentence would then also cover the route's use of 8.2 in characteristic zero: 8.2 stands under the characteristic-`p` convention of Layer 3, and its bullet on extensions by groups of multiplicative type (Con15, Lemma 5.7) is not one of the "unipotent statements" that the last sentence of the route says hold trivially there. With Example 5.5 the characteristic-zero case needs neither.

## Verified sound

Earlier findings at this head. R01 (8.3 absent from `Suggested.lean`): repaired. The file now has `IsSplitSolvable`, `IsWoundSolvable` and `exists_isSplitSolvable_isWoundSolvable`, the README names it at 8.3, and the docstring's "intermediate results" sentence is gone; Russell's theorem is stated as `exists_baseChange_iso_additiveGroup_iff`. C01 (two description sentences): repaired ("on matrices over L{τ}"; "Additivity holds over every commutative ring with p = 0, and division over arbitrary rings given a unit leading coefficient"). N01 (`τ(0)` notation): repaired, every instance now reads "constant coefficient".

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 `isAdditivePolynomial_iff_isPPolynomial` (Con15 Def. 1.5, Prop. 1.6, U.2) | `x⁶` over `𝔽_3`; `ℤ/4`, `x²`; constants | `binom(6,3) = 20 ≡ 2 = m′`, a unit, so not additive; cross term `2xy ≠ 0`; `c = 2c` | holds | none |
| 1.2 (Poo22 §3.1; ABCLNP26 Def. 3.1; Con15 U.2(iii)) | `q = 4`, `i = 1`, `c = ω`; `ev(F·a)` | `ω² − ω = 1`, a unit, so `a_1 = 0`; `(ax)ᵖ = aᵖxᵖ = ev(aᵖF)` | holds | none |
| 2.3 (ABCLNP26 Prop. 3.2–3.3, Rem. 3.4) | `V = 𝔽_q`; `τ² − 1`; `f = 1 + ω²τ` over `𝔽_4` | `∏_(c≠0)(−c) = −1`, `e_V = x − x^q`; `(1+τ)(1−τ) = 1 − τ²`; `ker f = 𝔽_2ω`, `ker fτ = 𝔽_2ω²` | holds; the README's corrections of the source are right | none |
| 4.2 (Oes84 V 2.4–2.5; Con15 Cor. 3.9 proof; Mil15 15.60) | `U_3`; `G ×_(G/N) G` | `U_3 ≅ 𝔸³` through `Z ≅ 𝔾_a`; `(g, g′) ↦ (g, g⁻¹g′)` lands in `G × N` | holds | none |
| 4.3 (Oes84 V 2.2; Mil15 15.57; Con15 U.8) | Rosenlicht's group over `k(a^(1/p))`; its Frobenius twist | `(y + a^(1/p)x)ᵖ = yᵖ + axᵖ = x`; `(y + ax)ᵖ = yᵖ + aᵖxᵖ = x` | holds | none |
| 4.5 (Oes84 V 4.1–4.2; Mil15 15.66) | Gabber's identity | `(1−γ)(1−δ) = 1 − γ − δ + γδ = (1−γ) + (1−δ) − (1−γδ)` | holds | none |
| 5.2 (Oes84 V 6.3; Con15 Ex. 2.5) | perfect `k`, `c_1x^(pᵐ) + c_2y^(pⁿ)`; `f = x` | zero `(1, (−c_1/c_2)^(1/pⁿ))`; zero scheme `{0}`, wound | holds | none |
| 5.4 (Mil15 15.52–15.53, 15.57) | Rosenlicht's group | form of `𝔾_a`, split by the finite purely inseparable `k(a^(1/p))` | holds | none |
| 5.5 `exists_baseChange_iso_additiveGroup_iff` (Rus70 Thm 2.1, Lemmas 1.1–1.2) | `n = 0`; `(F, 1 − aF)`; `a_0 = 0`: `yᵖ = xᵖ` | quotient `k[x]`; split over `k(a^(1/p))`; `(y − x)ᵖ = 0`, nonreduced, excluded by `τ.coeff 0 ≠ 0` | holds; generator is primitive, so its ideal is a Hopf ideal | none |
| 5.6 (Rus70 §2.4, Thm 2.5, Prop. 2.6, Thm 3.1, Cor. 3.1.1) | `p = 2`, `c = t`, `i = 1`; action of `(c, cᵖ)` | `t·t⁻² = t⁻¹ = t·(t⁻¹)² ∈ t·k²`; `cᵖ·a_i·c^(−p^(i+1)) = c^(p(1−pⁱ))a_i` | holds | none |
| 6.3 (Con15 Cor. 3.3; Oes84 V 3.3, 4.2 b); Mil15 15.64) | `N = {a = 0, bᵖ = cᵖ = 0} ⊂ U_3` | conjugate `(0, b, c + a′b)`; over `k[ε]/εᵖ` products `(1, ε, ε)` and `(1, ε, 0)` | holds | none |
| 6.4 `exists_isSplitPart`, `isSplitPart_baseChange` (Con15 Thm 3.7; Oes84 V 5, V 7; Mil15 15.67) | `ℤ/p`; `𝔾_a`; preimage of Rosenlicht's group in `U_3` | split part `1`, quotient wound; split part `𝔾_a`; split part `Z` | holds | none |
| 6.5 `isWound_iff_bijective_localizationAway` (Con15 Cor. 3.4, Rem. 3.6, Cor. 3.9) | `h = 0`; `h = t² − a`, `p = 2` | `0` is not separable; `x − ax² = (t² − 2a)/(t² − a)² = t²/(t² − a)² = y²` | holds; separability needed | none |
| 8.1 `IsSplitSolvable`, `IsWoundSolvable` (Con15 Def. 1.3, 5.1, Rem. 2.2) | `𝔾_m`; `μ_2`; norm-one torus over `ℝ` | `x ∈ 𝔾_m(k[x, 1/x])` nonconstant; `μ_2` has no one-dimensional quotient, so not (S′); `(a+ib)(a−ib) = \|c\|²x^(2n) = 1` forces `n = 0` | definitions determine (S′), (W′) | none |
| 8.3 `exists_isSplitSolvable_isWoundSolvable` (Con15 Thm 5.4, paragraph before it, Cor. 5.8, Ex. 5.5) | `𝔾_m`; norm-one torus over `ℝ`; `Res_(k′/k)𝔾_m`; characteristic `0`, `T ⋉ U` | `I = ⊥`, quotient `k`; `I` the augmentation ideal, `G` has (W′); `G_split = 𝔾_m`; `T_split ⋉ U` normal, quotient `T/T_split` | holds in every characteristic | C01 |
| 8.4 (Con15 Prop. 5.11) | `GL_n`; `Res_(k′/k)𝔾_m` | `R_k = 𝔾_m`, split; `R_k = G`, split part `𝔾_m` | holds | none |
| 9.2 (Oes84 VI 2.1) | `K = 𝔽_p(t)`, `{yᵖ = x − txᵖ}`, the `t`-adic place | `t` is a uniformizer of `K_v`, not a `p`-th power; `yᵖ + txᵖ` has no nontrivial zero | holds | none |
| 1.3 `vectorGroupHom_mul`, 6.2, 7.3, 9.1 (other headline theorems) | `[F]·[a]`; `𝔾_a` and the trivial group; `t·x` on `𝔾_a`; `𝔾_a(K) = K` | `y ↦ zᵖ ↦ (ax)ᵖ = ev(aᵖF)`; both sides fail, both hold; `𝔾_a` not wound; noncompact, not wound | holds | none |

- Source locators checked against the text this round: about 60, covering the fifteen sampled targets and the two newly stated theorems: Con15 (22), Oes84 V–VI (14), Mil15 (12), Rus70 (9), ABCLNP26 (4), Poo22 (1). No locator in the README is flagged as unverified.
- Library declarations opened at the pins: Tau Ceti `geometricallySolvablePointsCommHopfAlgProperty` and `smoothCommHopfAlgProperty` (`TauCeti/Algebra/AlgebraicGroup/Solvable/Basic.lean`, `…/Smooth/CommHopfAlgCat.lean`), `HopfIdeal.toIdeal`, the solvable radical (`…/Solvable/Radical/`); Mathlib `LaurentPolynomial.instHopfAlgebra` (`Mathlib/RingTheory/HopfAlgebra/MonoidAlgebra.lean`). Every other declaration the Lean file uses is confirmed by its elaboration.
- Cross-roadmap citations resolved on main: ReductiveGroups (Three synchronized models, Layers 0–5, 5P, 7, 9D, 'Radical descent and quotient comparison', 'Native unipotent radical'), ReductiveGroupsPartII (RG2.0.1, RG2.0.2 with its three named items, RG2.0a.1–2), SchemeAndStackFoundations (§§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9, 2.10, 2.11), GroupSchemesOverABase (§§3.5, 4.5, 4.6), FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1, GlobalFields §2.1, AnabelianGeometryAndNonabelianChabauty Layer 2 (a), BordismFormalGroups §§1.1 and 1.4, FunctionFieldArithmetic §3.1, HeightsRationalPointsAndObstructions §3.3b, DrinfeldModulesAndTModulesPartII §0. All are there. The six declared gaps carry the same slug, supplier and section in the plan and in the README contracts.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 50 roadmaps, 227 edges, 0 problem(s)`. Nothing changes outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eleven `declaration uses sorry` warnings and nothing else. I compared the 20 elaborated types with their README statements: no binder is lost and the generality matches (8.3 carries no characteristic hypothesis, as 8.3 says; the other group-scheme theorems carry `CharP k p`). Nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor` with `exact`) on a copy: none of the eleven theorems closes, so nothing is padding.
- Downstream use: Conrad's structure theorem (8.3), 6 clauses: smooth → `smoothCommHopfAlgProperty`; connected → `geometricallyConnectedCommHopfAlgProperty`; solvable → `geometricallySolvablePointsCommHopfAlgProperty`; (S′) → `IsSplitSolvable` (8.1); normal with quotient → `HopfIdeal.IsNormal`, `CommHopfAlgCat.coinvariants`; (W′) → `IsWoundSolvable` (8.1).
- Downstream use: Oesterlé's criterion (9.1), 6 clauses: local field → Mathlib `IsNonarchimedeanLocalField`; characteristic `p` → `CharP`; `K`-group → `FiniteTypeCommHopfAlgCat`; smooth unipotent → `smoothUnipotentCommHopfAlgProperty`; topology on `G(K)` → `TauCeti.PointTopology.topology` (ReductiveGroupsPartII RG2.0.1); wound → `IsWound` (Conventions, 5.1). Downstream use: morphisms of Anderson t-modules in DrinfeldModulesAndTModulesPartII §0, 4 clauses: `L{τ}` with `τc = c^qτ` → Conventions (Mathlib `SkewPolynomial`); matrices of homomorphisms → 1.3 `vectorGroupHom_bijective`; 𝔽_q-linear entries → 1.2; composition → 1.3 `vectorGroupHom_mul`.

Overlap check: read ReductiveGroups, ReductiveGroupsPartIII and GroupSchemesOverABase (scope sections on main; the open revisions of ReductiveGroups through the search below); nothing shared. A search of every roadmap on main and at the open heads finds wound groups, the cckp-kernel, p-polynomials, forms of `𝔾_a` and division in skew polynomial rings planned nowhere else, and no other definition of an anisotropic torus; no `Suggested.lean` declares any of this file's names.

Source independence: 19 passages compared with 6 sources (Con15, Oes84, Mil15, Rus70, ABCLNP26, Poo22), none shared beyond formula-forced phrases; the routes of 4.5 and 8.4 condense the sources' proofs in the roadmap's own words and order. Largest share: Con15, 74 of 188 source citations. Contents compared with Con15 §§1–5: independent. Layers 7 and 8 have the scope of §§4 and 5, in an order the *Needs:* lines force (7.3 needs 6.3, 8.3 needs 7.3); Layers 3, 5 and 6 take their own scope from Mil15 §15, Rus70 and Oes84 V, and Layers 1, 2, 4 and 9 have no counterpart.

Research link: Layers 6 and 9 are Tits' structure theory and Oesterlé's compactness criterion (Oesterlé 1984), used in his Tamagawa-number results and in Conrad's finiteness theorems over function fields (Conrad 2012). Layer 8 is Conrad's 2015 structure theorem; Rosengarten's permawound groups (2023) build on Layer 3. This rests on the README's sources, which I read.

## Not verifiable

- Con15, Lemma 1.11: the extraction prints "n> 1", and renders "≥" as ">" elsewhere, so the README's "n ≥ 1 as printed" is inferred, not seen.
- Rus70, example after Theorem 2.5 (p. 534): the exponent of the action of `c` on `W_i` is illegible in the scan; the README's `c^(p(1 − pⁱ))` was recomputed from the action (*) of §2.4 instead.
- Oes84 V 2.4, V 5 and V 7 b): some statement lines are garbled by the OCR; their content was confirmed from the legible surrounding lines.
- CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96 and Tit67 are cited by locator only, as attributions; they were not opened.

## Source issues

- **Misprint** in ABCLNP26 at Proposition 3.2 (§3.1.1, p. 14): the source says the kernels range over finite-dimensional subspaces linear over the base field; it should be Galois-stable subspaces linear over `𝔽_q`; affects a stated result.
- **Error** in ABCLNP26 at Remark 3.4 (p. 15): the source says `f` and `fτ` have the same kernel because the `q`-Frobenius permutes each Galois-stable `𝔽_q`-subspace; it should be `τf`, since for `f = 1 + ω²τ` over `𝔽₄` the kernels are `𝔽₂ω` and `𝔽₂ω²`; affects a stated result.
- **Misprint** in ABCLNP26 at §3.1.1 (pp. 14–15): the source calls the bijection and the definition of Ore polynomials "Theorem 3.2" and "Theorem 3.1", though they are printed as Proposition 3.2 and Definition 3.1; it should use those names; affects nothing.
- **Gap** in Mil15 at Proposition 15.50, proof (p. 265): the source treats the cyclic factor `A/Ag` only for `g = 0`, `g = Fʳ` and `g` not divisible by `F`; it should also treat `g = hFʳ` with `r ≥ 1` and `h` nonconstant with nonzero constant term; affects the proof.
- **Misprint** in Con15 at Lemma 1.12, proof (p. 7): the source orders the exponents decreasingly, then normalises `a_n = 1` by dividing by `a_n^(p^(m_n − m_i))`, a fractional power; it should normalise the coordinate with the largest exponent; affects the proof.
- **Gap** in Con15 at Proposition 5.11, proof (p. 31): the source cites Corollary 5.8 for `(R_k(G)_split)_K = R_K(G_K)_split`, which also needs `R_k(G)_K = R_K(G_K)`; it should use `(R_k(G)_K)_split`, which Corollary 5.8 gives and the argument needs; affects the proof.
- **Misprint** in Poo22 at §3.1 (first paragraph): the source describes `τ` as the operator `x ↦ xᵖ` and `τ²` as `x ↦ x^(p²)`; it should be `x ↦ x^q` and `x ↦ x^(q²)`, as its rule `τa = a^qτ` requires; affects nothing.
- **Misprint** in Mil15 at Proposition 15.52 (p. 265): the source says "commutative commutative group"; it should say the word once; affects nothing.

## For the human reviewers

- none
