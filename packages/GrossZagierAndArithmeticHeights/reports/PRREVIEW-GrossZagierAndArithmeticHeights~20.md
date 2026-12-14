# Review of GrossZagierAndArithmeticHeights (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `c50442c`. Checked: the new §§6.19a (Borcherds regularized integral) and 6.19b (regularized theta lift of an even lattice of signature (p, 2) and its raised variant), the new dependence of §6.20a(e) on §6.19b, and the edited build guide, Layer 6 Dependencies, Downstream consumers, Scope, supplier contracts and References. Every definition, Check and well-definedness claim in the new sections was recomputed, including the value −8π for j − 744 and the constant terms of the raised lift; every library name was confirmed at the pins, every supplier and consumer section was opened, and the Bor98 and BEY locators were read at the source. There are no findings. One small correction (a supplier pointer to the wrong MetaplecticAutomorphicForms section), two format notes (one on untouched text) and one question about where the sections should live; nothing is left for the human reviewers.

## C01 — The route of 6.19b and the new contract row credit MetaplecticAutomorphicForms §4.5 with the Weil representation ρ_(L⁻) on the 1_(μ+L̂), which that roadmap states in §4.7

A reader who follows the route of 6.19b (line 1976), its *Needs:* line (line 1984), the Layer 6 Dependencies entry for §§6.19a–6.19b (line 2870) or the new supplier-contract row (line 5508, middle column: "the Weil representation ρ_(L⁻) on ℂ[L′/L]") to MetaplecticAutomorphicForms §4.5 finds only the adelic oscillator action on S(X(𝔸)), with nothing about lattices. The restriction to the finite Schwartz space S_L along Mp₂(ℤ), and the fact that this restriction is the complex conjugate of ρ_L (T acting by exp(−2πiq(μ)), so ρ_(L⁻)), are §4.7 there (`finiteWeil_T`, `finiteWeil_conjugate`). The mathematics in the route is right: §4.7 gives exactly ρ_(L⁻). The fix is to cite "MetaplecticAutomorphicForms §§4.5 and 4.7" in those four places.

## N01 — Two letters stand for two things each in the new text

In the regulator Check of 6.19a (line 1962), λ is first the regulator's scale factor (λ > 0) and, two sentences later, a lattice vector ("the term λ = 0 of θ_L"). In the new supplier-contract row (line 5508), k is the input weight 1 − p/2 − 2j, whereas 6.19b sets k = 1 − p/2 and writes the input weight as k − 2j. One letter per meaning in each place (for example a for the scale factor, and "of weight 1 − p/2 − 2j" in the row) would remove the clash.

## N02 — Untouched text: §7.1 (line 2877) writes `SerreTate.homCriterion` in code font, but no declaration has that name

That name does not occur in the pinned Mathlib or Tau Ceti, or in any `Suggested.lean`. AbelianSchemesAndArithmeticModuli A4.10 gives it only as a proposed name in prose, so a reader who searches for the declaration finds nothing. Writing "the Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would match how the supplier writes it.

## Questions for the author

- MetaplecticAutomorphicForms' scope claims "theta lifts on covering groups", and QSeriesPartitionsAndMockModularForms' scope sends "theta lifting" to MetaplecticAutomorphicForms Layers 5–6. Neither states Borcherds' regularized integral or the singular theta lift, so placing them in this roadmap creates no second owner. Was it considered to add §§6.19a–6.19b to MetaplecticAutomorphicForms Layer 5 instead, beside its §5.8 (GQT's regularization)? There the two later consumers (GrossZagierAndArithmeticHeightsPartII §12.4 and ComplexMultiplicationAndExplicitReciprocityPartII §4.2) would take them from a general supplier. Whether the supplier's scope sentence is meant to cover this lift is that roadmap's intent, which its text does not settle.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 6.19a domain and measure | Mathlib `truncatedFundamentalDomain y` vs F_t; `volume_def` | {τ ∈ 𝒟 : im τ ≤ y}, 𝒟 = {normSq ≥ 1, abs re ≤ 1/2} = F_t; density 1/y² = dμ | agrees | none |
| 6.19a I_F formula | rectangle F_t∖F_1; term c·v^α | v > 1 ⇒ u²+v² > 1; ∫₁^t c v^(α−s−2) → c/(s+1−α) for Re s > Re α − 1; b-integral needs Re s > −ε | holds | none |
| 6.19a constant coefficient | α_j = 1 vs α_j ≠ 1 | c/s gives constant 0; c/(s+1−α) at 0 gives c/(1−α) | matches stated formula | none |
| 6.19a decomposition independence | F = 1 with m = 0 vs m = 1, α = 0, c = 1 | (π/3 − 1) + 1 = π/3 both ways | holds | none |
| 6.19a Check F = 1 | ∫_(F_1) dμ | ∫(1/√(1−u²) − 1)du = 2arcsin(1/2) − 1 = π/3 − 1; total π/3 = area | true | none |
| 6.19a Check j − 744 | Stokes with Ê₂ | ∂Ê₂/∂τ̄ = 3i/(2πv²); dτ̄∧dτ = 2i du∧dv; CT((j−744)Ê₂) = −24; top edge +24; ∫ = −(π/3)·24 = −8π | true | none |
| 6.19a regulator Check | λ^(−s)(c/s + C) | = c/s + C − c·log λ + O(s) | true | N01 (notation) |
| 6.19b theta weight | v(γτ) = v/abs(cτ+d)²; Θ weight (p/2, 1) | v·Θ weight p/2 − 1 = (p−2)/2; f weight 1 − p/2; product weight 0 | true | none |
| 6.19b duality ρ_L, ρ_(L⁻) | T-action; Metaplectic §4.7 | ρ_L(T) = e(Q(μ)), ρ_(L⁻)(T) = e(−Q(μ)) = ω_L(T); product invariant | true | C01 (pointer) |
| 6.19b constant term, j = 0 | u-integration of f⁺ against θ term | keeps m = −Q(λ); term v·c⁺·exp(4πvQ(λ_z)), = v·c⁺ iff λ_z = 0 | c·v + O(e^(−δv)) | none |
| 6.19b δ > 0 | λ ∉ z⊥ with c⁺(−Q(λ)) ≠ 0 | Q(λ) ≤ M; abs Q(λ_z) < 1 ⇒ majorant ≤ M+2 ⇒ finitely many ⇒ inf abs Q(λ_z) > 0 | holds | none |
| 6.19b majorant | orthogonal splitting | Q(λ_(z⊥)) − Q(λ_z) = Q(λ) − 2Q(λ_z) = Q(λ) + 2·abs Q(λ_z) | true | none |
| 6.19b = Bor98 §6 lift | M = (L, −Q), v⁺ = z | conj Θ_M component = Σ e(Q(λ_z)τ̄ + Q(λ_(z⊥))τ); y^(b⁺/2) = v; ρ_M(T) = e(−Q(μ)) | identical | none |
| 6.19b raising formula | R_κ(q^m v^(−a)) | 2i·2πim = −4πm; 2i·(−a v^(−a−1)/(2i)) = −a/v; total (−4πm + (κ−a)/v) | true | none |
| 6.19b raised constant term | P_m(0) = (−4πm)^j, m = −Q(λ) | b₀ = (4π)^j ΣQ(λ)^j c⁺; λ = 0: v·P₀ ∝ v^(1−j) → b_j only | true; matches BEY (5.2) weight m^j | none |
| 6.19b Check 1 | L = ⟨x²⟩ ⊕ U ⊕ U | signature (1,0)+(1,1)+(1,1) = (3,2); L′ = ½ℤ; Q(1/2) = 1/4; e(2·1/4) = −1 | true | none |
| 6.19b Check 2 | λ ∈ z⊥ | c⁺·e(−Q(λ)τ)·v·e(Q(λ)τ) = v·c⁺, u-free | true | none |
| 6.19b Check 3 (j = 1) | R_(k−2)(q^(−m)) | (4πm + (k−2)/v)q^(−m); pairs to 4πm·v + k − 2; λ = 0: (k−2)c⁺(0,0) | true | none |
| 6.19b hypotheses of QSeries §8.5 | k ≠ 1; central parity | weight 1 − p/2 − 2j ≤ 1/2; σ(L⁻) = 2 − p, k − σ/2 = −2j ⇒ F_h = F_(−h) | covered | none |
| 6.20a(e) route via 6.19b | weakly holomorphic f, p ≥ 3 | f ∈ H⁺ (QSeries §8.3: ξf = 0 cuspidal); type ρ_Λ⁻, weight 1 − p/2 match 6.19b | consistent | none |
| Sample 0.4 (unit index) | ℚ(i), ℚ(√−3), ℚ(√−7) | u = 4/2 = 2, 6/2 = 3, 2/2 = 1; CST Thm 1.1 u = [O_c× : ℤ×]; gz86 p. 230 "2u roots of unity" | true (untouched) | none |
| Headline `canonicalHeightRat_exists_unique` (unchanged) | W(K) torsion | ℚ ⊗ W(K) = 0, unique q = 0, ĥ = 0 on torsion | consistent; elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.19b | QSeriesPartitionsAndMockModularForms §8.2 (main) | yes | yes: R_k = 2i∂τ + k/y, R: A_k → A_(k+2) | |
| 6.19b | QSeriesPartitionsAndMockModularForms §8.3 (main) | yes | yes: H_k⁺ = ξ-preimage of cusp forms; weakly holomorphic forms embed | |
| 6.19b | QSeriesPartitionsAndMockModularForms §8.5 (main) | yes | yes: F⁺/F⁻, a⁺ = O(exp(C√n)), n ≥ 0 nonholomorphic coefficients vanish on H⁺; k ≠ 1 holds | |
| 6.19b | MetaplecticAutomorphicForms §4.5 (main) | yes | the adelic Weil action yes; its restriction to S_L as ρ_(L⁻) is §4.7 | C01 |
| 6.19b | MetaplecticAutomorphicForms §5.1 (main) | yes | yes: θ_φ(g) = Σ (ω(g)φ)(x) | |
| 6.19a (contrast) | MetaplecticAutomorphicForms §5.8 (main) | yes | yes: GQT regularization by Hecke/central operator and E_H; distinct object | |
| 6.19a (consumer) | GrossZagierAndArithmeticHeightsPartII §12.4 (this head) | yes | yes: integrates ⟨f, θ(τ,z,g)⟩ regularized by §6.19a; Needs §§6.19a–6.19b | |
| 6.20a | §6.19b (this roadmap) | yes | yes: Φ_(Λ_j)(·, f) for weakly holomorphic f of weight 1 − p/2, type ρ_Λ⁻ | |
| 6.20a | ShimuraVarieties §0.5 (main) | yes | yes: finite decomposition ⨿_a Γ_a∖X⁺ ≅ G(ℚ)∖(X × G(𝔸_f)/K); gives the components Γ_j∖D′⁺ of (e) | |
| 6.20a | ShimuraVarieties §2.3 (main) | yes | yes: graded ring of Γ-invariant sections of K_D^⊗n with boundary condition; L^⊗p ≅ K_D′ is 6.20a's own claim | |
| 6.20a | ShimuraVarieties §2.7 (main) | yes | yes: Baily–Borel, normal quasi-projective model in a normal projective minimal compactification | |
| 6.20a | ShimuraVarieties §2.8 (main) | yes | yes: no ℚ-quotient PGL₂ ⇒ boundary codimension ≥ 2 and Koecher extension; holds for SO(U), p ≥ 3 | |
| 6.20a | ShimuraVarieties §6.2 (main) | yes | cited only to say it does not apply (Hodge-type existence); consistent: weight not defined over ℚ when F₀ ≠ ℚ | |
| 6.20a | ShimuraVarieties §6.7 (main) | yes | yes: canonical towers for abelian type in §P.1's sense (central derived isogeny, same connected adjoint datum as a Hodge-type datum), which Del79 2.3.10 supplies | |
| 6.20a | ShimuraVarieties §8.1 (main) | yes | yes: canonical level tower with descended level maps π_(K,L) over the reflex field | |
| 6.20a | QSeriesPartitionsAndMockModularForms §8.5 (main) | yes | yes: ρ_L exponents in ℤ + Q(h); F_h = exp(πi(k − σ/2))F_(−h); k = 1 + p/2, σ = p − 2 gives factor 1; weights 1 ± p/2 ≠ 1 | |
| 6.20a | ArithmeticLocallySymmetricSpaces ALS.5b.1 (main) | yes | yes: H^*(X_K, V) ≅ H^*_dR ≅ (𝔪_G, K_∞)-cohomology of 𝒞_V(G)^K ⊗ V | |
| 6.20a | ArithmeticLocallySymmetricSpaces ALS.5b.4 (main) | yes | yes: under FrankeInput, ι_𝒜 is an isomorphism with {G}-summand cuspidal; anisotropic SO(U) has no proper {P} | |
| 6.20a | AutomorphicSpectralTheory §5.10 (main) | yes | yes: Franke's comparison, clause (a) of FrankeInput | |
| 6.20a | AutomorphicSpectralTheory §5.12 (main) | yes | yes: cuspidal-support decomposition, clause (b) of FrankeInput | |
| 6.20a | AutomorphicSpectralTheory §5.14 (main) | yes | yes: clause (c); its Check gives Matsushima's formula for G anisotropic modulo its centre | |
| 6.20a | AutomorphicFormsOnReductiveGroups §5.4 (main) | yes | yes: unitary π with nonzero cohomology is an A_𝔮(λ), cohomology zero below R = dim(𝔲 ∩ 𝔭); minimum for 𝔰𝔬(p, 2) is in 6.20a's Checks | |
| 6.20a | ComplexKahlerGeometry §4.5 (main) | yes | yes: holomorphic exponential sequence, Pic_hol(M) ≅ H¹(M, O^×), connecting map the integral c₁ | |
| 6.20a | ComplexKahlerGeometry §6.3 (main) | yes | yes: b_k = Σ h^(p,k−p) on compact Kähler M; b₁ = 0 gives h^(0,1) = 0 | |
| 6.20a | ComplexComparisonPartII §C1.9 (main) | yes | yes: Coh(X) ≃ Coh(X^an) and cohomology comparison for closed X ⊂ P^r_ℂ; proper case too | |
| 6.20a | MetaplecticAutomorphicForms §4.5 (main) | yes | yes: adelic Weil action ω on S(X(𝔸)), used in (c)–(d) for ω(g′_f)⁻¹·1_(N·Λ̂) and the Gaussian | |
| 6.20a | MetaplecticAutomorphicForms §5.1 (main) | yes | yes: θ_φ(g) = Σ_x (ω(g)φ)(x), invariant under the rational group; gives θ_(φ₂) of W | |
| 6.20a | SchemeAndStackFoundations §5.1 (main) | yes | yes: CH_k = Z_k/RatEquiv for locally Noetherian X, with the divisor class comparison | |
| 6.20a | SchemeAndStackFoundations §5.3 (main) | yes | yes: c₁(L) on CH_k, additive in L, with flat pullback and projection formula | |
| Downstream consumers | ComplexMultiplicationAndExplicitReciprocityPartII §4.2 (this head) | yes | yes: regularizes Φ(f) by §6.19a; Needs line names it | |

- Source locators checked against the text: Bor98 §6 p. 22 (definition of the regularization), §6 range pp. 22–27 (§7 starts on p. 27), Theorem 13.3 p. 48; BEY §1.2 p. 6, §3.1 p. 11, (5.1) p. 20, (2.6)–(2.7) p. 10; sample 0.4: CST Theorem 1.1 p. 2 and gz86 Ch. I §6 p. 230. All correct.
- Library declarations opened at the pins: Mathlib `ModularGroup.truncatedFundamentalDomain`, `ModularGroup.isCompact_truncatedFundamentalDomain` (NumberTheory/Modular.lean), `UpperHalfPlane.volume_def` (Analysis/Complex/UpperHalfPlane/Measure.lean), `EisensteinSeries.E2` (E2/Defs.lean), `EisensteinSeries.E2_eq_tsum_cexp` (E2/Summable.lean), `EisensteinSeries.E2_slash_action` (E2/Transform.lean), `MeromorphicAt` (Analysis/Meromorphic/Basic.lean); Tau Ceti `TauCeti.ModularForm.j`, `TauCeti.ModularForm.j_smul_SL2Z` (Analysis/Complex/ModularForms/LevelOne/JInputs.lean). All exist as cited.
- Cross-roadmap citations resolved: 30 (table above, 21 of them in the *Needs:* line and route of 6.20a), on main or at this head.
- Record: no heading, layer or item removed or retitled; 2 headings added (6.19a, 6.19b); `Suggested.lean` unchanged.
- Dependency check: `depcheck: 25 roadmaps, 137 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration: `lake env lean` on `Suggested.lean`, one warning (`declaration uses sorry`, line 43); the elaborated type of its single declaration matches README §0.2; worker gate: all checks passed.
- Ownership: no roadmap on main, or among the 319 open pull requests' heads states (the board's package index lists no package under review) Borcherds' regularized integral or the singular theta lift. MetaplecticAutomorphicForms §5.8 is GQT's regularization (a different object), and 6.71 here is a specific Mellin computation. This roadmap is a valid owner: it is the earliest roadmap that needs the lift (6.20a(e)), and both consumers are later in the merge order (see the question above).
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, RankOneConverse, MetaplecticAutomorphicForms, RationalTwoTorsionTwoConverse. Shared: the regularized integral and theta lift are owned here and consumed by GrossZagierAndArithmeticHeightsPartII §12.4; theta kernels and the GQT regularized integral are owned by MetaplecticAutomorphicForms and cited here; RationalTwoTorsionTwoConverse's weighted ternary theta lift is a different object; nothing else shared. Open pull requests #4629 and #5417 also change this roadmap and merge cleanly with this head.
- Downstream use: 6.20a(e) Borcherds products, 4 clauses: lift → §6.19b; regularization → §6.19a; input space H⁺ ⊃ weakly holomorphic → QSeries §8.3; Weil type ρ_Λ⁻ → QSeries §8.5 and Metaplectic §4.7.

Source independence: 8 passages compared with 2 sources (Bor98 §6 p. 22 and Theorem 13.3 p. 48; BEY §1.2 p. 6, (2.6)–(2.7) p. 10, §3.1 p. 11, (5.1) p. 20), changed passages only. None is shared beyond formulas and standard phrases ("constant term of the Laurent expansion", "fundamental domain of SL₂(ℤ)"). Bor98 and BEY have 3 each of the 6 locators the changed passages carry. Arrangement not compared: the change adds no layer and removes or reorders none.

Research link: §§6.19a–6.19b are Borcherds' singular theta correspondence (Borcherds 1998), which 6.20a(e) uses to build the Borcherds products behind Borcherds' higher-dimensional Gross–Kohnen–Zagier theorem (1999). The raised lift is the higher Green function of Bruinier–Ehlen–Yang (2021). Sources for this line: README §§6.19a–6.20a, Bor98 §6 and BEY §1.2.

## Not verifiable

- The 15 seeded sample targets all lie in untouched sections that the change does not affect (0.4–8.19). They were not re-checked, except 0.4, which was verified as a spot check.

## Source issues

- none

## For the human reviewers

- none
