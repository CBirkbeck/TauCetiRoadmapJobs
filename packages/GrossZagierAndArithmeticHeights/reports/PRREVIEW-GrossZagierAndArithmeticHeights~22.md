# Review of GrossZagierAndArithmeticHeights (pull request #6292 at de41e7e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `068d180`: the new §6.79 (Kudla's product expansion of a Borcherds product near a one-dimensional boundary component), the repaired pointers to MetaplecticAutomorphicForms §4.7, the new consumer sentence and the new reference. §6.79 was read against Kudla's Corollary 2.3 and Theorem 2.1 and against Borcherds' Theorem 13.3(3); its coordinates, region, four factors and both Checks were computed again and agree. There are no findings. One small correction (the route and the *Needs:* line of §6.79 leave out inputs the route uses) and two format notes carried from the previous review remain; nothing is left for the human reviewers.

## C01 — The route of 6.79 evaluates all rank-one terms by Kronecker's second limit formula and its *Needs:* line lists only §§6.19a, 6.19b and 6.20a, but the route uses more

An implementer following the route (line 2876) gets the theta quotients of (b) and (c) from the second limit formula, but not the factor η(τ)^(c(0, 0)) of (d): the rank-one terms whose character is trivial (x₀ = 0 and x_J ∈ Λ_j, in particular m = 0, x = 0) have a pole at s = 0, where the second formula does not apply. Kudla evaluates them by the first limit formula (Kud16 (4.22)–(4.24), p. 27), and that is where 2·log|η(τ)|² and the term −c(0, 0)·(log(4π·Im τ·Im τ′) − γ) of the normalization come from. "Evaluate the rank-one terms by Kronecker's first and second limit formulas, the first for the terms with trivial character" would say it.

The *Needs:* line (line 2883) then names none of the route's outside inputs, each of which has an owner on main: the adelic Weil representation whose mixed model is used (MetaplecticAutomorphicForms §4.5, which itself takes partial Fourier transforms from AnalyticNumberTheoryPartII §5.3h); the product formula for ϑ₁, that is the analytic triple product (GeometryOfNumbersAndQuadraticArithmetic §4.3, for 0 < |q| < 1 and x ≠ 0); Mathlib `ModularForm.eta`; and, for the first limit formula, ThetaFunctionsAndUnitsOfCMLattices §5.1 of the ShortGRH family, which states it for real s > 1 only, so the route should say whether it uses that form or proves the formula it needs, as it does for the second. Adding these to the line would let a reader see what §6.79 waits for.

## N01 — Two letters stand for two things each in the text of §§6.19a–6.19b

Carried from the previous review, unchanged. In the regulator Check of 6.19a (line 1962), λ is the scale factor and, one sentence later, a lattice vector. In the supplier-contract row for §6.19b (line 5529), k = 1 − p/2 − 2j, whereas 6.19b sets k = 1 − p/2 and writes the input weight k − 2j.

## N02 — Untouched text: `SerreTate.homCriterion` is in code font in §7.1 and in the contract row for AbelianSchemesAndArithmeticModuli A4.10, but no declaration has that name

Carried from the previous review, unchanged (lines 2898, 2921, 5484). The name is in no file of the pinned Mathlib or Tau Ceti; "the Hom criterion of AbelianSchemesAndArithmeticModuli A4.10", without code font, would match the supplier.

## Previous findings

- The previous report (of `068d180`, accepted) had no finding R01, R02, ….
- Its C01 — repaired: "ρ_(L⁻), the complex conjugate of ρ_L, which MetaplecticAutomorphicForms §4.7 calls ω_L"; §4.7 is now cited in the route and *Needs:* of 6.19b, the Layer 6 Dependencies and the contract row. MetaplecticAutomorphicForms §4.7 states exactly this (`finiteWeil_T`, `finiteWeil_conjugate`).
- Its N01 and N02 — not repaired: written again above as format notes.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 6.79 coordinates | w = −τ′e₁ + (ττ′ − Q(w₀))e₂ + w₀ + τe′₁ + e′₂ | [w, w] = 2Q(w₀) + 2(−ττ′ + ττ′ − Q(w₀)) = 0; [w, e₂] = 1; [w, e₁] = τ; −[w, e′₁] = τ′; equals Kud16 (1.5) | agrees | none |
| 6.79 region | Kud16 Theorem 2.1: v′₂ > (A + Q(v₀₁))v₁ + B/v₁ | w₀ = v₀₁τ + v₀₂ ⇒ Q(Im w₀)/Im τ = v₁·Q(v₀₁); README: A·Im τ + (Q(Im w₀) + B)/Im τ | same region | none |
| 6.79 normalization | Bor98 13.3(3); tube representative w = Z + z′ − Q(Z)z | −4·log abs Ψ − 2c·(log abs Y − γ/2 + ½·log 2π) = −2·log abs Ψ² − c·(log Y² + log 2π − γ); [w, w̄] = 2Y² in Borcherds' sign | agrees with Kud16 (2.5) | none |
| 6.79 scaling invariance | w ↦ tw, degree −c/2 | −2·log abs Ψ² gains +2c·log abs t; −c·log(−[w, w̄]/2) gains −2c·log abs t | sum 0 | none |
| 6.79 factors (a)–(d) | Kud16 Corollary 2.3 (a)–(d) | (a) same index set, exponent c(−Q(x))(x); (b) e((x,w) − ½(x_U,w))^(x,e′₁) = e([x,e′₁]([x,w] − ½[x_J,w])); (c) exponent c(0)(x)/2; (d) κ·η^(c(0,0))·q₂^I | agree | none |
| 6.79 type convention | exponent c(−Q(x), x) | Kudla's c_λ(m) with m ∈ −Q(λ) + ℤ, so T acts by e(−Q(λ)); README type ρ_Λ⁻, T acts by e(−Q(μ)) | same | none |
| 6.79 (c) has no zeros | x = ae₁ + be₂ ∈ Λ′ ∩ J, not in Λ ∩ J | [x, w] = aτ + b with (a, b) ∉ ℤ²; zeros of ϑ₁(·, τ) are ℤ + ℤτ | true | none |
| 6.79 (b), (c) independent of τ′ | x ∈ J^⊥ | [x, w] = [x₀, w₀] + [x, e′₁]τ + [x, e′₂]; no e′₁-component of x pairs with −τ′e₁ | true | none |
| 6.79 I is a finite sum | c(−m, x)·σ₁(m − Q(x)) | needs 0 ≤ Q(x₀) ≤ m ≤ order of pole, m − Q(x) ∈ ℤ; x₀ in a positive definite lattice, x_J in a finite group | finite | none |
| 6.79 ϑ₁ | README series against Kud16 (4.17) | both Σ e(½(n + ½)²τ + (n + ½)(z − ½)) | same | none |
| 6.79 Check, Coxeter numbers | f = η^(−24), L₀ Niemeier | η^(−24) = q^(−1) + 24 + 324q; m = 1: 1 − N₂/24; m = 0: 24·(−1/24) = −1; I = N₂/24 = h; E₈³: 720/24 = 30; Leech 0 | true | none |
| 6.79 Check, σ₁(0) = 0 variant | same | I = −(1 + 0 + 0) = −1 for every L₀ | true, separates | none |
| 6.79 Check, weight | leading term κ·η^(24 − 12h)·∏ϑ₁ over 12h roots | (24 − 12h)/2 + 12h/2 = 12 = c(0, 0)/2; without 1/η: 12 + 6h | true | none |
| 6.79 route, η-factor | rank-one terms with trivial character | pole 1/s; constant term γ − log(4πv₂) − 2·log(v₁^(1/2)·abs η²): first limit formula (Kud16 (4.22)–(4.24)) | route names only the second | C01 |
| 6.19b: ρ_(L⁻) = ω_L | T on e_μ | ρ_(L⁻): e(−Q(μ)); MetaplecticAutomorphicForms §4.7 ω_L: exp(−2πiq(μ)); ρ_L its conjugate | true | none |
| Headline `canonicalHeightRat_exists_unique` (unchanged) | elaboration | one `sorry` warning at line 43, no error | elaborates | none |

The rows of the previous review for untouched statements stand as in the previous review, of `068d180`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.79 | §§6.19a, 6.19b, 6.20a (this roadmap) | yes | yes: regularized integral, lift Φ_(Λ_j), Ψ_j(f) with its degree and divisor | route uses more, C01 |
| 6.19b | MetaplecticAutomorphicForms §4.7 (main) | yes | yes: finite Weil representation ω_L, T by exp(−2πiq(μ)), ρ_L its conjugate | |
| 6.19b | MetaplecticAutomorphicForms §§4.5, 5.1 (main) | yes | yes, as in the previous review | |
| 6.19b | QSeriesPartitionsAndMockModularForms §§8.2, 8.3, 8.5 (main) | yes | yes: R_k = 2i∂τ + k/y (§8.2); H_k⁺ as the ξ_k-preimage of cusp forms (§8.3); Fourier parts of type ρ_L, exponents in ℤ + Q(h), for k ≠ 1 (§8.5) | the lift's weights 1 − p/2 − 2j are never 1 for p ≥ 1 |
| Layer 6 Dependencies | MetaplecticAutomorphicForms §§4.5, 4.7, 5.1 (main) | yes | yes | |
| Downstream consumers | GrossZagierAndArithmeticHeightsPartII §12.5 (this head), consumer | yes | yes: its *Needs:* line cites GrossZagierAndArithmeticHeights §§6.20a(e) and 6.79 | |

- Source locators checked against the text: 4, all correct. Kud16 Theorem 2.1 and (2.5) on p. 10 (Kud16 lines 484–544), Corollary 2.3 on p. 13 (lines 660–695); Bor98 Theorem 13.3(3), p. 48 (Bor98 line 2603).
- Library declarations opened at the pins: Mathlib `ModularForm.eta` (NumberTheory/ModularForms/DedekindEta.lean), `jacobiTheta₂` (NumberTheory/ModularForms/JacobiTheta/TwoVariable.lean); neither library has a triple product identity or Kudla's expansion.
- Cross-roadmap citations resolved: 6 (table above), on main or at this head.
- Record: no heading, layer or item removed or retitled since `068d180`; one heading added (6.79, after 6.78 and before the layer's Examples); `Suggested.lean` unchanged; nothing changed outside the pull request's own folders.
- Dependency check: `depcheck: 29 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`declaration uses sorry`, line 43) and no error.
- Ownership and the pull request's text: no roadmap on main or in this pull request states Kudla's expansion or Kronecker's second limit formula for lattice sums with a character; the description's paragraph on this folder (the new §6.79, Kud16 Corollary 2.3, its use by GrossZagierAndArithmeticHeightsPartII §12.5(b)) and its summary row agree with the head.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, RankOneConverse, MetaplecticAutomorphicForms; the product expansion of §6.79 is owned here and consumed by GrossZagierAndArithmeticHeightsPartII §12.5; the finite Weil representation is owned by MetaplecticAutomorphicForms §4.7 and cited here; nothing else shared.

Source independence: 5 passages compared with 2 sources (Kud16 Theorem 2.1, Corollary 2.3, §2.3 and the outline of the proof on pp. 4–5; Bor98 Theorem 13.3(3)), changed passages only; none shared beyond formulas and standard phrases of under seven words; Kud16 carries 2 of the 3 locators in the changed passages; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: §§6.19a–6.19b are the singular theta correspondence of Borcherds (1998), from which 6.20a(e) builds the Borcherds products behind Borcherds' higher-dimensional Gross–Kohnen–Zagier theorem (1999); the raised lift is the higher Green function of Bruinier–Ehlen–Yang (2021); §6.79 is Kudla's boundary product (2016). Rests on README §§6.19a–6.20a, 6.79 and on Bor98, BEY, Kud16 as read.

## Not verifiable

- The 15 seeded sample targets (0.4, 6.3, 6.24, 6.35, 6.66, 6.73, 6.76, 7.18, 7.36, 7.62, 7.70, 7.76, 7.88, 7.90, 8.18) all lie in untouched sections the change does not affect and were not checked again.
- The absolute convergence of factor (a) on the region was not recomputed; Kud16 Remark 2.2(1) states convergence and the limit 1.

## Source issues

- none

## For the human reviewers

- none
