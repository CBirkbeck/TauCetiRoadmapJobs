# Review of PadicMeasuresIwasawaAlgebras (pull request #4811 at fac0236)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `b1afaa5`. The change adds §2.13 (the Amice transform of O_(ℂ_p)-valued measures on a finite free ℤ_p-module, with basis change, invariant derivatives and products) and one row for AutomorphicPadicLFunctionsPartII in the table of downstream consumers; the folder is identical to the head the previous review read. Every clause and all four Checks of §2.13 were recomputed and hold, the section is stated nowhere else (other roadmaps, Mathlib, Tau Ceti), and the consumer row is true. There are no findings. Three small corrections concern §2.13 (O-valued linear forms, its *Needs:* line, its coefficient generality); two small corrections and three format notes concern untouched text and are for a separate pull request. Nothing is left for a human to decide.

## C01 — §2.13 states the invariant-derivative law for "a ℤ_p-linear form λ on X", while its consumer integrates O-valued linear maps

A reader who takes λ to be a map X → ℤ_p (third bullet of §2.13, line 1715) does not get what AutomorphicPadicLFunctionsPartII §6.4 uses: its monomials are products of σ(t) for embeddings σ : O_L → O_(ℂ_p), which are ℤ_p-linear maps O_L ⊗ ℤ_p → O, not ℤ_p-valued forms. The law holds verbatim for every λ ∈ Hom_(ℤ_p)(X, O): `weight` is O-linear in its test function, λ = Σ_i λ(e_i)x_i with λ(e_i) ∈ O, and ∂_λ is O-linear in λ. Instance: X = ℤ_p, λ = c·x with c ∈ 𝔪, μ = δ_2; weight λ δ_2 = 2cδ_2 has transform 2c(1 + T)², and c(1 + T)d/dT applied to (1 + T)² is 2c(1 + T)². The smallest change: "For a ℤ_p-linear map λ : X → O".

## C02 — The *Needs:* line of §2.13 cites §2.2 for translation, which §2.2 does not state, and omits two sections the text uses

A reader following the pointers (lines 1721–1723) does not find what is cited.

- "§2.2 (translation)": despite its title, §2.2 states `divideByP`, `restrictMultiples`, the supplied φ and ψ, `unitRestriction` and `psiSeries`; it has no statement on translation. The translation clause of §2.13 needs none: translating μ by y is δ_y ⋆ μ, so it follows from the section's own convolution clause and §1.2.
- "For n = 1 the transform restricts on D(ℤ_p, ℤ_p) to that of §2.1": a ℤ_p-valued measure is a functional on C(ℤ_p, ℤ_p), so D(ℤ_p, ℤ_p) is not a subset of D(ℤ_p, O). The comparison runs along the coefficient extension I_O of §2.5 (or, more simply: for n = 1 and e = (1), A_e is Mathlib's `AbstractMeasure.amiceTransform` at R = O, both having k-th coefficient μ(binom(·, k))).
- The b_(e,k) are O-valued test functions through the embedding j : ℤ_p → O of §2.4, which the line does not cite.

The smallest change: "*Needs:* §1.2 (convolution; translation is convolution with δ_y); §2.1 (…); §2.4 (the coefficient embedding j); Mathlib `PadicInt.mahlerEquiv`", and the n = 1 sentence naming what it compares with.

## C03 — §2.13 fixes the coefficients to O_(ℂ_p), although Layer 2 otherwise works over a general coefficient ring R

As written the section gives nothing for ℤ_p- or O_K-valued measures on ℤ_p^n, and the roadmap states no multivariable coefficient extension that would reach them. The route does not use ℂ_p: Mathlib's `PadicInt.mahlerEquiv` is stated for every complete ultrametric normed ℤ_p-module E with bounded action (`Mathlib/NumberTheory/Padics/MahlerBasis.lean`), and `AbstractMeasure` is the continuous dual, so the transform is a bijection onto R⟦T_1, …, T_n⟧ whenever every element of R has norm at most 1 (over ℚ_p only bounded coefficient families arise, as δ_(−1) with coefficients (−1)^k shows the bound is attained). The section would serve later consumers stated for such R, with O kept for the reading on characters; or one clause could say how other coefficient rings are reached. An offer, not a requirement: the consumer is served as it stands.

## C04 — Untouched text: three items of §4.5 that the pinned Tau Ceti proves do not name their declarations

For a separate pull request. `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/README.md` §4.5 asks for Fitt⁰ ⊆ Ann, Fitt⁰ of a product and Fitt⁰ = R iff M = 0. The pin has `TauCeti.fittingIdeal_zero_le_annihilator` (`TauCeti/RingTheory/FittingIdeal/Determinant.lean`), `TauCeti.fittingIdeal_prod_zero` (`…/FittingIdeal/Prod.lean`) and `TauCeti.fittingIdeal_zero_eq_top_iff` (`…/FittingIdeal/BaseChange.lean`). The items keep their statements and would gain an *In Tau Ceti:* line; the `sorry`'d restatement `fittingIdeal_le_annihilator` (`Suggested.lean`, line 606) would leave the Lean file.

## C05 — Untouched text: the `example`s of `Suggested.lean` closed by `sorry` test nothing

For a separate pull request. For instance lines 180, 181, 202 and 203 of `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean`, and some thirty more. Each would be proved, or left to the README Check it mirrors.

## N01 — Untouched text: TeX-style sub- and superscripts outside code spans throughout `README.md` (for example `T^{p^n}`, lines 109–110)

The new §2.13 writes them with parentheses and has none.

## N02 — Untouched text: `[Fintype K]` beside `[Field K]` in `cartier_pow_card_mul` (`Suggested.lean`, line 295) would be `[Finite K]` with `Nat.card K`

Likewise the `letI` topology binders in four signatures (for example `isHomeomorph_clopenRecombine_weak`) could pass the named weak topology explicitly.

## N03 — Untouched text: "MassFormula #226" with a pull-request link at `README.md` lines 3644 and 4157

A roadmap is cited by name and section.

## Previous findings

The previous review of this folder (at `8b6fcbf`) had no findings. The folder has not changed since that head, so its three small corrections on §2.13 stand unrepaired and are carried as C01–C03 (none blocks); its remarks on untouched text are carried as C04, C05 and N01–N03.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.13 Mahler basis b_(e,k) of C(X, ℂ_p) | n = 0; n = 1, p = 2, f = x² | n = 0: b_() = 1, a = f(0), ‖f‖ = \|f(0)\|. x² = 2b_2 + b_1: max(\|2\|₂, 1) = 1 = ‖x²‖ | holds |
| A_e bijective onto O⟦T⟧ | rank 1, δ_(−1); f with ‖f‖ ≤ \|c\| | coefficients (−1)^k, bounded not null; f = c·g with g ∈ C(X, O), so \|μ(f)\| ≤ \|c\|: Σ a_k μ(b_k) converges for any coefficients in O | holds |
| Convolution to product | δ_1 ⋆ δ_1; Vandermonde x = y = 1, k = 2 | (1+T)² = A(δ_2); binom(2,2) = 1 = binom(1,1)·binom(1,1) | holds |
| A_e(δ_y) = ∏(1+T_i)^(y_i) | y = (2, 3) | T_1T_2-coefficient: binom(2,1)·binom(3,1) = 6 on both sides | holds |
| Basis change | e′ = (e_1, e_1 + e_2); e′ = −e | x_i = Σ_j g_ij x′_j; ∏_j(∏_i(1+T_i)^(g_ij))^(x′_j) = ∏_i(1+T_i)^(x_i). y = (y_1,y_2): y′ = (y_1 − y_2, y_2), both sides (1+T_1)^(y_1)(1+T_2)^(y_2) | holds, direction as stated |
| Check 4 | δ_1, e′ = −e | A_(−e) = (1+T′)⁻¹; 1+T′ = (1+T)⁻¹ gives 1+T; T′ = −T gives (1−T)⁻¹ ≠ 1+T | true, excludes linear substitution |
| Reading on characters | ψ(x) = (1+t)^x, t ∈ 𝔪, μ = δ_2, bases e, −e | (1+t)² = ψ(2); (1+t′)^(−2) at 1+t′ = (1+t)⁻¹ is (1+t)² | holds, basis-free |
| Invariant derivative, ℤ_p-valued λ | δ_y, λ arbitrary; λ = x, δ_2 | weight λ δ_y = λ(y)δ_y; ∂_λ(1+T)^y = Σ λ(e_i)y_i (1+T)^y = λ(y)(1+T)^y; 2(1+T)² both sides | holds |
| Invariant derivative, O-valued λ | λ = c·x, c ∈ 𝔪, δ_2 | 2c(1+T)² both sides | holds; consumer's reading (C01) |
| Checks 2–3 | δ_2; δ_(2,3) | ∂²(1+T)² = 4(1+T)², at 0: 4 = 2²; ordinary second derivative 2. ∂_(λ_1)∂_(λ_2) gives 2·3 = 6 | true |
| Products | δ_a ⊗ δ_b | δ_(a,b); (1+T′)^a(1+T″)^b both sides | holds |
| Check 1, rank 0 | X = 0 | C(0, O) = O, D(0, O) = O, A(μ) = μ(1) | true |
| n = 1 comparison | δ_(−1) ∈ D(ℤ_p, ℤ_p) | coefficients (−1)^k in ℤ_p⟦T⟧ and, after extension to O, in O⟦T⟧ | holds along the coefficient extension (C02) |
| Consumer row (line 4160) | consumer's §§6.4, 7.1 at this head | both cite §2.13 in *Needs:*; §7.1 says "finite free rank 2d module" with the Γ-action of §6.3 | true |
| Headline theorems of the overview | change touches none | `Suggested.lean` identical to `main` | unaffected |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | §1.2 (convolution) | yes | yes | additive X |
| §2.13 | §2.1 (`weight`, Mahler derivation, one-variable transform) | yes | yes | Mahler recurrence over a coefficient algebra gives the derivative clause |
| §2.13 | §2.2 (translation) | yes | no translation statement | C02; clause follows from §2.13's own convolution clause |
| §2.13 | Mathlib `PadicInt.mahlerEquiv` | yes, `Mathlib/NumberTheory/Padics/MahlerBasis.lean` | yes, complete ultrametric E with bounded ℤ_p-action | |
| consumer row | AutomorphicPadicLFunctionsPartII §§6.4, 7.1 | yes, at this head | they use bijectivity, basis change, derivatives | O-valued forms: C01 |

Downstream use: AutomorphicPadicLFunctionsPartII §7.1, μ_Eis matched to θ_Γ, 5 clauses: measures → Mathlib `AbstractMeasure`; isomorphism with O⟦T⟧ → §2.13 bullet 1; basis independence → bullet 2; moments of embedding monomials → bullet 3 with O-valued λ (C01); products → bullet 4.

- Source locators: none in the change (§2.13 cites no source and derives from §§1.2, 2.1 and `PadicInt.mahlerEquiv`; the route is visible in its text). Of the seeded sample only §2.13 lies in the change; no locator is flagged unverified.
- Library declarations opened at the pins: `PadicInt.mahlerEquiv`, `PadicInt.hasSum_mahler` (`Mathlib/NumberTheory/Padics/MahlerBasis.lean`); `AbstractMeasure` (continuous linear maps, `Mathlib/NumberTheory/Padics/Measure/Basic.lean`), `prodMk'`; `amiceTransform`, `amiceTransformEquiv`, `amiceTransformₐ` (one variable, `…/Measure/AmiceTransform.lean`); Tau Ceti `NumberTheory/Padics/MahlerBasis`, `Distribution/Amice` (one variable); the three Fitting-ideal theorems of C04. No multivariable Mahler or Amice statement in either library.
- Cross-roadmap: search of `main` and the open heads for a several-variable Amice or Mahler statement found only this section and its consumer's citations.
- Record: against `b1afaa5`, 38 insertions and no deletion; no layer, section or item removed or renumbered; §2.13 follows §2.12 and precedes the layer's Examples; the new row ends the consumers table. Added lines contain no HTML, link, or zero-width or bidirectional character.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0; 106 warnings, all "declaration uses `sorry`"; no error.
- Pull request text: its sentence on §2.13 (O_(ℂ_p)-valued measures on a finite free ℤ_p-module of any rank, no source line, derived from §§1.2, 2.1–2.2 and `PadicInt.mahlerEquiv`) agrees with the head.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries, LocallyAnalyticDistributions (main) and IntegralIwasawaTheory (open); nothing shared. §2.13 is the only owner of the bounded several-variable Amice transform.

Source independence: changed passages only; 2 passages (§2.13, the consumer row), neither citing a source, so 0 compared with a source text; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: Layer 2 is the Mahler–Amice measure theory behind p-adic L-functions (README overview, RJW). §2.13 is the several-variable transform AutomorphicPadicLFunctionsPartII §7.1 uses for the CM Eisenstein measure of Kings–Sprang (KS-v4, Definition 5.21, Theorem 5.22, as that README cites). Rests on the two READMEs.

## Not verifiable

- §2.13 cites no source; it was checked by computation and against the pinned libraries, not against a text.

Automatic checks set aside as false positives: none. Those that fired (TeX-style scripts in prose, admitted examples, signature form) are real and lie in untouched text: N01, C05, N02.

## Source issues

- none

## For the human reviewers

- none
