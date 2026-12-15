# Review of GrossZagierAndArithmeticHeights (pull request #6292 at 068d180)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `c50442c`. Checked: the new §§6.19a (Borcherds regularized integral) and 6.19b (regularized theta lift of an even lattice of signature (p, 2) and its raised variant), the new dependence of §6.20a(e) on §6.19b, and the edited build guide, Layer 6 Dependencies, Downstream consumers, Scope, supplier contracts and References. The folder's text is the one the previous review read; every formula, Check and well-definedness claim of the new sections was computed again (π/3, −8π, the constant terms of the lift and of the raised lift), each library name was opened at the pins, each supplier and consumer section was opened, and the Bor98 and BEY locators were read in the sources. There are no findings. One small correction (a supplier pointer one section off) and two format notes (one on untouched text) remain from the previous review, with one question; nothing is left for the human reviewers.

## C01 — The route of 6.19b and the new contract row credit MetaplecticAutomorphicForms §4.5 with the Weil representation ρ_(L⁻) on the 1_(μ+L̂), which that roadmap states in §4.7

A reader who follows the route of 6.19b (line 1976), its *Needs:* line (line 1984), the Layer 6 Dependencies entry for §§6.19a and 6.19b (line 2870) or the new supplier-contract row (line 5508, "the Weil representation ρ_(L⁻) on ℂ[L′/L]") to MetaplecticAutomorphicForms §4.5 finds the adelic oscillator action on S(X(𝔸)) and nothing about lattices. The restriction to the finite Schwartz space S_L along Mp₂(ℤ), with T multiplying e_μ by exp(−2πiq(μ)), is §4.7 there (`finiteWeil_T`, `finiteWeil_conjugate`); that is ρ_(L⁻) in the convention ρ_L(T)e_μ = e(Q(μ))e_μ which QSeriesPartitionsAndMockModularForms fixes by the same §4.7. The mathematics of the route is right. Citing "MetaplecticAutomorphicForms §§4.5, 4.7 and 5.1" in those four places would make the pointer land on the statement used.

## N01 — Two letters stand for two things each in the new text

In the regulator Check of 6.19a (line 1962), λ is the scale factor (λ > 0) and, one sentence later, a lattice vector ("the term λ = 0 of θ_L"). In the new supplier-contract row (line 5508), k is the input weight 1 − p/2 − 2j, whereas 6.19b sets k = 1 − p/2 and writes the input weight k − 2j. Another letter for the scale factor, and "of weight 1 − p/2 − 2j" in the row, would remove the clash.

## N02 — Untouched text: §7.1 (lines 2877 and 2900) and the contract row for AbelianSchemesAndArithmeticModuli A4.10 (line 5463) write `SerreTate.homCriterion` in code font, but no declaration has that name

The name occurs in no file of the pinned Mathlib or Tau Ceti and in no `Suggested.lean`; AbelianSchemesAndArithmeticModuli A4.10 gives it as a proposed name in prose. A reader who searches for the declaration finds nothing. "The Hom criterion of AbelianSchemesAndArithmeticModuli A4.10", without code font, would match the supplier.

## Questions for the author

- MetaplecticAutomorphicForms' scope claims theta lifts on covering groups, and QSeriesPartitionsAndMockModularForms' scope sends "theta lifting" to MetaplecticAutomorphicForms Layers 5–6; neither states Borcherds' regularized integral or the singular theta lift, so §§6.19a–6.19b create no second owner. Was placing them in MetaplecticAutomorphicForms Layer 5, beside its §5.8, considered? The two later consumers (GrossZagierAndArithmeticHeightsPartII §12.4, ComplexMultiplicationAndExplicitReciprocityPartII §4.2) would then take them from a general supplier. Whether that roadmap's scope sentence is meant to cover this lift is its author's intent, which its text does not settle.

## Verified sound

Previous review (accepted at 17bb72a, no findings): the folder is unchanged since that head. Its C01, N01 and N02 are not repaired and are repeated above; none blocks.

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 6.19a (sampled): domain and measure | Mathlib `truncatedFundamentalDomain y`, `volume_def` | {τ ∈ 𝒟, im τ ≤ y}, image {abs re ≤ 1/2, 1 ≤ ‖z‖, im ≤ y} = F_t; density (1/im)² = dμ | agrees | none |
| 6.19a I_F formula | F_t∖F_1; term c·v^α; remainder b | v > 1 ⇒ abs τ > 1; ∫₁^∞ c·v^(α−s−2) = c/(s+1−α) for Re s > Re α − 1; b needs Re s > −ε | holds | none |
| 6.19a constant coefficient at 0 | α = 1; α ≠ 1 | c/s has constant coefficient 0; c/(s+1−α) gives c/(1−α); ∫ b·v^(−2) converges (v^(−1−ε)) | matches | none |
| 6.19a independence of decomposition | F = 1: m = 0, b = 1 vs m = 1, α = 0, c = 1, b = 0 | (π/3 − 1) + 1 vs (π/3 − 1) + 1/(1−0) | equal | none |
| 6.19a Check F = 1 | area of F_1 | ∫(1/√(1−u²) − 1)du = 2·arcsin(1/2) − 1 = π/3 − 1; total π/3 | true | none |
| 6.19a Check j − 744 | Stokes with Ê₂ | ∂(1/v)/∂τ̄ = −i/(2v²) ⇒ ∂Ê₂/∂τ̄ = 3i/(2πv²); dτ̄∧dτ = 2i du∧dv; dω = −(3/π)F dμ; CT = q⁻¹·(−24q) = −24; top edge +24; ∫ = −8π | true | none |
| 6.19a regulator Check | λ^(−s)(c/s + C) | c/s + C − c·log λ + O(s) | true | N01 |
| 6.19b weight of θ_L | Siegel theta weight (p/2, 1), times v | weight p/2 − 1 = (p−2)/2; with f of weight 1 − p/2: total 0 | true | none |
| 6.19b type duality | T | θ_L gains e(Q(μ)); ρ_(L⁻) gives e(−Q(μ)); Metaplectic §4.7 ω_L(T) = e(−q(μ)) | invariant | C01 |
| 6.19b constant term, j = 0 | f⁺ term m against theta term λ | u-integral keeps m = −Q(λ); product v·c⁺·exp(4πv·Q(λ_z)); = v·c⁺ iff λ_z = 0 | c·v + O(e^(−δv)) | none |
| 6.19b δ > 0 and finiteness | Q(λ) ≤ M, λ ∉ z^⊥; large n = −Q(λ) | majorant ≤ M + 2R ⇒ finitely many with abs Q(λ_z) ≤ R; abs Q(λ_z) ≥ n beats exp(C√n) | holds | none |
| 6.19b majorant | orthogonal splitting | Q(λ_(z⊥)) − Q(λ_z) = Q(λ) − 2Q(λ_z) = Q(λ) + 2·abs Q(λ_z) | true | none |
| 6.19b = Bor98 §6 | M = (L, −Q), b⁺ = 2 | weight b⁺/2 − b⁻/2 = 1 − p/2; y^(b⁺/2) = v; ρ_M = ρ_(L⁻); pairing (e_γ, e_δ) = δ_(γ+δ,0) with ē_γ = e_(−γ) | same integral | none |
| 6.19b raising formula | R_κ(q^m·v^(−a)) | 2i·2πim = −4πm; 2i·(−a/v)/(2i) = −a/v; total −4πm + (κ − a)/v | true | none |
| 6.19b raised constant term | m = −Q(λ); λ = 0 | P_m(0) = (4πQ(λ))^j ⇒ b₀ = (4π)^j·ΣQ(λ)^j·c⁺; P₀ ∝ v^(−j) ⇒ v^(1−j), b_j only | true | none |
| 6.19b Check 1 | L = ⟨x²⟩ ⊕ U ⊕ U | signature (3, 2); (x, y) = 2xy ⇒ L′ = ½ℤ ⊕ U ⊕ U; Q(1/2) = 1/4; e(1/2) = −1 | true | none |
| 6.19b Check 3 (j = 1) | R_(k−2)(q^(−m)), R_(k−2)(1) | (4πm + (k−2)/v)q^(−m) ⇒ 4πm·v + k − 2; λ = 0: (k − 2)·c⁺(0, 0) | true | none |
| 6.19b hypotheses of QSeries §8.5 | k ≠ 1 | 1 − p/2 − 2j = 1 only for p = 0, j = 0; p ≥ 1 | covered | none |
| 6.20a(e) via 6.19b | weakly holomorphic f, p ≥ 3 | M! ⊂ H⁺ (ξf = 0); weight 1 − p/2, type ρ_Λ⁻ as in 6.19b | consistent | none |
| Headline `canonicalHeightRat_exists_unique` (unchanged) | elaboration | one `sorry` warning, no error | elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.19b | QSeriesPartitionsAndMockModularForms §8.2 (main) | yes | yes: R_k = 2i∂τ + k/y, A_k → A_(k+2) | |
| 6.19b | QSeriesPartitionsAndMockModularForms §8.3 (main) | yes | yes: H_k⁺ = ξ-preimage of cusp forms; weakly holomorphic forms embed | |
| 6.19b | QSeriesPartitionsAndMockModularForms §8.5 (main) | yes | yes: F⁺/F⁻, exponents in ℤ + Q(h), a⁺ = O(exp(C√n)), nonholomorphic coefficients of index n ≥ 0 vanish on H⁺ | |
| 6.19b | MetaplecticAutomorphicForms §4.5 (main) | yes | the adelic action yes; its restriction to S_L is §4.7 | C01 |
| 6.19b | MetaplecticAutomorphicForms §5.1 (main) | yes | yes: θ_φ(g) = Σ_x (ω(g)φ)(x) | |
| 6.19a | MetaplecticAutomorphicForms §5.8 (main), as contrast | yes | yes: GQT regularization by a Hecke or central operator against E_H | |
| 6.19a | GrossZagierAndArithmeticHeightsPartII §12.4 (this head), consumer | yes | yes: regularizes ⟨f, θ(τ, z, g)⟩ in the sense of §6.19a | |
| 6.20a | §6.19b (this roadmap) | yes | yes | |
| 6.20a | ShimuraVarieties §§0.5, 2.3, 2.7, 2.8, 6.7, 8.1 (main) | yes, all six | yes: component decomposition, automorphic graded ring, Baily–Borel, Koecher and boundary codimension, abelian-type canonical towers, level tower | |
| 6.20a | QSeriesPartitionsAndMockModularForms §8.5 (main) | yes | yes | |
| 6.20a | ArithmeticLocallySymmetricSpaces ALS.5b.1, ALS.5b.4 (main) | yes | yes: Betti–de Rham–relative Lie algebra comparison; automorphic comparison under Franke's input | |
| 6.20a | AutomorphicSpectralTheory §§5.10, 5.12, 5.14 (main) | yes | yes: Franke comparison, cuspidal-support decomposition, Kostant weights | |
| 6.20a | AutomorphicFormsOnReductiveGroups §5.4 (main) | yes | yes: Vogan–Zuckerman modules in every degree | |
| 6.20a | ComplexKahlerGeometry §§4.5, 6.3 (main) | yes | yes: exponential sequence and holomorphic Picard group; compact Kähler Hodge decomposition | |
| 6.20a | ComplexComparisonPartII §C1.9 (main) | yes | yes: projective and proper coherent GAGA | |
| 6.20a | MetaplecticAutomorphicForms §§4.5, 5.1 (main) | yes | yes: adelic Weil action and theta kernel, used in (c)–(d) | |
| 6.20a | SchemeAndStackFoundations §§5.1, 5.3 (main) | yes | yes: Chow groups, first Chern class | |
| Downstream consumers | ComplexMultiplicationAndExplicitReciprocityPartII §4.2 (this head) | yes | yes: Φ(f) "regularized as in GrossZagierAndArithmeticHeights §6.19a" | |

- Source locators checked against the text: 5, all correct. Bor98 §6 begins on p. 22 (Bor98 line 1169; the regularization at lines 1212–1221) and runs to p. 27; Theorem 13.3 is on p. 48 (Bor98 line 2589). BEY §1.2, p. 6 (BEY lines 286–293), §3.1, p. 11 (lines 487–492), (5.1), p. 20 (line 945).
- Library declarations opened at the pins: 9. Mathlib `ModularGroup.truncatedFundamentalDomain`, `ModularGroup.isCompact_truncatedFundamentalDomain` (NumberTheory/Modular.lean), `UpperHalfPlane.volume_def` (Analysis/Complex/UpperHalfPlane/Measure.lean), `EisensteinSeries.E2` (E2/Defs.lean), `EisensteinSeries.E2_eq_tsum_cexp` (E2/Summable.lean), `EisensteinSeries.E2_slash_action` (E2/Transform.lean), `MeromorphicAt` (Analysis/Meromorphic/Basic.lean); Tau Ceti `TauCeti.ModularForm.j`, `TauCeti.ModularForm.j_smul_SL2Z` (Analysis/Complex/ModularForms/LevelOne/JInputs.lean).
- Cross-roadmap citations resolved: 30 (table above), on main or at this head.
- Record: no heading, layer or item removed or retitled; two headings added (6.19a, 6.19b); `Suggested.lean` unchanged; nothing changed outside the pull request's own folders.
- Dependency check: `depcheck: 27 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`declaration uses sorry`, line 43) and no error. The worker's automatic checks all passed.
- Ownership: Borcherds' regularized integral and the singular theta lift are stated by no other roadmap on main or at the open heads searched. GrossZagierAndArithmeticHeightsPartII §12.4 and ComplexMultiplicationAndExplicitReciprocityPartII §4.2 cite §6.19a at this head. The pull request's text for this folder ("it now needs the new 6.19b. Its Bor98 reference gains a §6 locator") agrees with the head.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, RankOneConverse, MetaplecticAutomorphicForms, RationalTwoTorsionTwoConverse. Shared: the regularized integral and theta lift, owned here and consumed by GrossZagierAndArithmeticHeightsPartII §12.4; theta kernels and the GQT regularized integral, owned by MetaplecticAutomorphicForms and cited here; nothing else shared. The two other open pull requests that change this folder both merge cleanly with it in this folder (trial merge at their live heads).
- Downstream use: 6.20a(e) Borcherds products, 4 clauses: lift → §6.19b; regularization → §6.19a; input space H⁺ ⊃ weakly holomorphic forms → QSeriesPartitionsAndMockModularForms §8.3; Weil type ρ_Λ⁻ → QSeriesPartitionsAndMockModularForms §8.5 and MetaplecticAutomorphicForms §4.7.

Source independence: 7 passages compared with 2 sources (Bor98 §6 p. 22 and Theorem 13.3 p. 48; BEY §1.2 pp. 5–6, (2.4)–(2.7) p. 10, §3.1 p. 11, Proposition 4.7 and (5.1) p. 20), changed passages only; none shared beyond formulas and standard phrases of under ten words; Bor98 and BEY carry 3 each of the 6 locators in the changed passages; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: §§6.19a–6.19b are the singular theta correspondence of Borcherds (1998), from which 6.20a(e) builds the Borcherds products behind Borcherds' higher-dimensional Gross–Kohnen–Zagier theorem (1999); the raised lift is the higher Green function of Bruinier–Ehlen–Yang (2021). Rests on README §§6.19a–6.20a and on Bor98 §6, BEY §1.2 as read.

## Not verifiable

- Of the 15 seeded sample targets, 14 (0.3, 2.10, 6.7, 6.17, 6.20, 6.31, 6.51, 6.78, 7.25, 7.60, 7.61, 7.107, 8.1, 8.19) lie in untouched sections the change does not affect and were not checked again; 6.19a was checked in full.

## Source issues

- none

## For the human reviewers

- none
