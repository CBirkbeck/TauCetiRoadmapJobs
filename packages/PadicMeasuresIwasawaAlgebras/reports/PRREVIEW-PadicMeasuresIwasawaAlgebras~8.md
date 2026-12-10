# Review of PadicMeasuresIwasawaAlgebras (pull request #4811 at 8b6fcbf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `b1afaa5`. The change adds §2.13, the Amice transform of O_(ℂ_p)-valued measures on a finite free ℤ_p-module with its basis change, invariant derivatives and products, and one row for its consumer AutomorphicPadicLFunctionsPartII in the table of downstream consumers. Every clause and all four Checks were recomputed and hold, and the section is not already stated in another roadmap, in Mathlib or in Tau Ceti. There are no findings. There are three small corrections on §2.13 (the linear forms its consumer integrates take values in O, its *Needs:* line, its coefficient generality), and, for separate pull requests, two small corrections and three format notes on untouched text; nothing is left for a human to decide.

## C01 — §2.13 states the invariant-derivative law for ℤ_p-valued linear forms, but its consumer integrates O-valued ones

If an implementer reads "a ℤ_p-linear form λ on X" (§2.13, line 1715) as a map X → ℤ_p, the clause does not cover the use AutomorphicPadicLFunctionsPartII §6.4 makes of it (line 966 there). That section builds its monomials from σ(t) for embeddings σ : O_L → O_(ℂ_p), and these are ℤ_p-linear maps X = O_L ⊗ ℤ_p → O, not maps into ℤ_p. The law holds unchanged for every λ ∈ Hom_(ℤ_p)(X, O): `weight` is O-linear in its test function, λ = Σ_i λ(e_i)x_i with λ(e_i) ∈ O, and A_e(weight x_i μ) = (1 + T_i)∂/∂T_i A_e(μ) by the Mahler recurrence of §2.1. For example, on X = ℤ_p with λ = c·x, c ∈ 𝔪 and μ = δ_2, weight λ δ_2 = 2cδ_2 has transform 2c(1 + T)², which is c(1 + T)d/dT applied to (1 + T)². The smallest change: "For a ℤ_p-linear map λ : X → O".

## C02 — The *Needs:* line of §2.13 cites §2.2 for something §2.2 does not state, and leaves out two sections the text relies on

A reader who follows the pointers does not find what is cited (line 1721–1723).

- "§2.2 (translation)": §2.2 has no statement about translation. Its units are `divideByP`, `restrictMultiples`, the supplied φ and ψ, `unitRestriction` and `psiSeries`. The translation clause of §2.13 follows from its own convolution clause, since the translate of μ by y is δ_y ⋆ μ (§1.2).
- "For n = 1 the transform restricts on D(ℤ_p, ℤ_p) to that of §2.1": D(ℤ_p, ℤ_p) is not contained in D(ℤ_p, O), because a ℤ_p-valued measure is a functional on C(ℤ_p, ℤ_p). The comparison goes through the extension I_O of §2.5 (`extendIntegralCoefficients`, defined for complete ultrametric R, which O is), and the *Needs:* line does not cite §2.5. A simpler comparison is available: for n = 1 and e = (1), A_e is Mathlib's `AbstractMeasure.amiceTransform` with R = O, since both have k-th coefficient μ(binom(·, k)).
- The ℤ_p-algebra structure on O makes b_(e,k) an O-valued test function, and the ℤ_p-module structure on C(ℤ_p^(n−1), ℂ_p) is what the route through `PadicInt.mahlerEquiv` needs. Both come from §2.4's integral coefficient embedding j : ℤ_p → O. At the pins, instance search finds neither `Algebra ℤ_[p] 𝓞_ℂ_[p]` nor `Module ℤ_[p] C(Fin 1 → ℤ_[p], ℂ_[p])`.

The smallest change: "*Needs:* §1.2 (convolution; translation is convolution with δ_y); §2.1 (…); §2.4 (the coefficient embedding j); §2.5 (I_O, for the comparison at n = 1); Mathlib `PadicInt.mahlerEquiv`", with the n = 1 sentence naming the map it compares along.

## C03 — §2.13 fixes the coefficients to O_(ℂ_p), although neither its statements nor its route use more than a complete ultrametric ring of norm at most 1

As written, §2.13 gives nothing for ℤ_p- or O_K-valued measures on ℤ_p^n, because the roadmap does not state a multivariable coefficient extension. The route does not need ℂ_p. Mathlib's `PadicInt.mahlerEquiv` holds for every complete ultrametric normed ℤ_p-module E with bounded action, and `AbstractMeasure.amiceTransform` is defined over every topological ℤ_p-algebra R. The bijection onto R⟦T_1, …, T_n⟧ needs only that every element of R has norm at most 1: over ℚ_p only bounded coefficient families arise. This matches Layer 2's own standing hypotheses (R a normed commutative ℤ_p-algebra with bounded action, complete and ultrametric where a statement says so). The section would serve later consumers better stated for such an R (ℤ_p, O_K, O_(ℂ_p)), with the orthonormal basis of C(X, E) for every complete ultrametric E and O_(ℂ_p) kept for the reading on characters. Alternatively, one clause could say how the other coefficient rings are reached. This is a suggestion; the consumer is served as the section stands.

## C04 — Untouched text: three items of §4.5 that the pinned Tau Ceti proves should name their declarations

For a separate pull request. In `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/README.md` §4.5 (line 2510), Fitt⁰ ⊆ Ann, Fitt⁰ of a product and Fitt⁰ = R iff M = 0 are asked for as new API. The pin proves them for finite modules: `TauCeti.fittingIdeal_zero_le_annihilator` (`TauCeti/RingTheory/FittingIdeal/Determinant.lean`), `TauCeti.fittingIdeal_prod_zero` (`…/FittingIdeal/Prod.lean`) and `TauCeti.fittingIdeal_zero_eq_top_iff` (`…/FittingIdeal/BaseChange.lean`). The item keeps its statement and would gain an *In Tau Ceti:* line, and its `sorry`'d restatement in `Suggested.lean` (`fittingIdeal_le_annihilator`, line 606) would leave the Lean file.

## C05 — Untouched text: 36 `example`s of `Suggested.lean` are closed by `sorry`, and an admitted example tests nothing

For a separate pull request. Lines 180, 181, 202 and 203 of `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` are examples, and there are 32 more. Each would be proved, or left to the README Check it mirrors.

## N01 — Untouched text: sub- and superscripts in TeX style outside code spans throughout `README.md` (for example `T^{p^n}`, line 110)

The new §2.13 writes them with parentheses and is clean.

## N02 — Untouched text: `[Fintype K]` beside `[Field K]` in `cartier_pow_card_mul` (`Suggested.lean`, line 294) would be `[Finite K]` with `Nat.card K`

The `letI` topology binders (lines 50–52, 59–60, 125, 266) could instead pass the named weak topology explicitly with `@`. That still keeps the Conventions' rule that a measure topology is never an instance.

## N03 — Untouched text: "MassFormula #226" with a pull-request link stands at `README.md` lines 3644 and 4157

A roadmap is cited by its name and section.

## Previous findings

The previous AI review of this folder read another pull request (#3403, at `b0ef9fd`) and had no findings. Its C01 and C02 concerned §5.1a and that pull request's text, which are not at this head. Its C03, N01, N02 and N03 still apply to the untouched text here and are carried as C04, N01, N02 (with the admitted examples split off as C05) and N03. Its C04, on the Dasgupta–Kakde locator of §6.5, is not carried: the source was not re-read in this review.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.13 Mahler basis b_(e,k) of C(X, ℂ_p) | n = 0; n = 1, p = 2, f = x² | n = 0: a = f(0), ‖f‖ = \|f(0)\|. x² = 2b_2 + b_1: max(\|1\|, \|2\|₂) = 1 = ‖x²‖ | holds |
| A_e bijective onto O⟦T⟧ | rank 1, δ_(−1); wrong model R = ℚ_p | coefficients (−1)^k bounded, not null, lie in O⟦T⟧; over ℚ_p only bounded families arise | holds for O (C03) |
| Convolution to product | δ_1 ⋆ δ_1; Vandermonde at x = y = 1, k = 2 | (1+T)(1+T) = (1+T)² = A(δ_2); binom(2,2) = 1 = binom(1,1)·binom(1,1) | holds |
| A_e(δ_y) | y = (2, 3) on ℤ_p² | coefficient of T_1T_2: δ_y(x_1x_2) = 6 = binom(2,1)·binom(3,1) | holds |
| Basis change | e′ = (e_1, e_1 + e_2), y = (y_1, y_2) | y′ = (y_1 − y_2, y_2); substituting 1+T′_1 = 1+T_1, 1+T′_2 = (1+T_1)(1+T_2) returns (1+T_1)^(y_1)(1+T_2)^(y_2) | holds |
| Check 4 (rank one, basis −e) | δ_1 | (1+T′)⁻¹ with 1+T′ = (1+T)⁻¹ gives 1+T; linear T′ = −T gives (1−T)⁻¹, T²-coefficient 1 ≠ 0 | true; excludes linear substitution |
| Reading on characters | ℤ_p, ψ(x) = (1+t)^x, t ∈ 𝔪, μ = δ_2, bases e and −e | A_e(t) = (1+t)² = ψ(2); A_(−e) = (1+t′)^(−2) at t′ = (1+t)⁻¹ − 1 gives (1+t)² | holds, basis-free |
| Invariant derivative, ℤ_p-valued λ | λ = x, μ = δ_2 | weight x δ_2 = 2δ_2 ↦ 2(1+T)²; (1+T)d/dT (1+T)² = 2(1+T)² | holds |
| Invariant derivative, O-valued λ | λ = c·x, c ∈ 𝔪, μ = δ_2 | both sides 2c(1+T)² | holds; reading needed by consumer (C01) |
| Checks 2–3 (moments) | δ_2 on ℤ_p; δ_(2,3) on ℤ_p² | ∂²(1+T)² at 0 = 4 = 2², ordinary second derivative 2; ∂_(λ_1)∂_(λ_2) gives 6 = 2·3 | true; ordinary derivative excluded |
| Products | δ_a on X′, δ_b on X″ | μ′ ⊗ μ″ = δ_(a,b); transform (1+T′)^a(1+T″)^b on both sides | holds |
| Check 1 (rank zero) | X = 0 | C(0, O) = O, D(0, O) = O by μ ↦ μ(1); A(μ) = μ(b_()) = μ(1) | true |
| Comparison at n = 1 | δ_(−1) ∈ D(ℤ_p, ℤ_p) | Mathlib transform: coefficients (−1)^k; A_e(I_O δ_(−1)): (−1)^k | holds through I_O (C02) |
| Consumer row (line 4160) | L totally imaginary of degree 2d | rank of O_L ⊗ ℤ_p is 2d; §§6.4, 7.1 cite §2.13 (lines 988, 1026 there) | true |
| Headline theorems (the four of the overview) | change touches none | `Suggested.lean` unchanged against `main`; 106 `sorry` warnings, no error | unaffected |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | §1.2 (convolution) | yes | yes: Mathlib's convolution ring on D(G, R) | additive X through `Multiplicative X`, as Mathlib's `amiceTransformₐ` does for ℤ_p |
| §2.13 | §2.1 (`weight`, Mahler derivation, one-variable transform) | yes | yes | the Mahler recurrence gives the derivative clause |
| §2.13 | §2.2 (translation) | yes | no: no translation statement | C02; the clause follows from §2.13's convolution clause |
| §2.13 | Mathlib `PadicInt.mahlerEquiv` | yes, `Mathlib/NumberTheory/Padics/MahlerBasis.lean` | yes, for complete ultrametric E with bounded ℤ_p-action | ℤ_p-structures on ℂ_p not instances at the pin (C02) |
| consumer row, line 4160 | AutomorphicPadicLFunctionsPartII §§6.4 and 7.1 | yes, at this head | they cite §2.13 for bijectivity, basis change, derivatives, products | rank 2d correct |

Downstream use: AutomorphicPadicLFunctionsPartII §7.1, μ_Eis in Meas(O_L ⊗ ℤ_p, O_(ℂ_p))_Γ matched to θ_Γ, 5 clauses: measures → Mathlib `AbstractMeasure`; isomorphism with O_(ℂ_p)⟦T⟧ → §2.13 bullet 1; basis independence and Γ-equivariance → §2.13 bullet 2 (A_e(u_*μ) = A_(u⁻¹e)(μ)); moments of σ-monomials → §2.13 bullet 3 read with O-valued forms (C01); products → bullet 4.

- Source locators: none in the change (§2.13 has no source line); no locator of the README is flagged unverified; of the seeded sample only §2.13 falls in the change.
- Library declarations opened at the pins: `PadicInt.mahlerEquiv`, `PadicInt.ext_mahler` (`Mathlib/NumberTheory/Padics/MahlerBasis.lean`); `AbstractMeasure.amiceTransform`, `amiceTransformEquiv` (ℤ_p only), `amiceTransformₐ` (`Mathlib/NumberTheory/Padics/Measure/AmiceTransform.lean`); `PowerSeries.binomialSeries`, `binomialSeries_add` (`Mathlib/RingTheory/PowerSeries/Binomial.lean`); `PadicComplexInt` (`Mathlib/NumberTheory/Padics/Complex.lean`); Tau Ceti `TauCeti/NumberTheory/Padics/MahlerBasis/Product.lean` (one variable). Neither library has a multivariable Mahler or Amice statement.
- Probe: `#check` of `PadicInt.mahlerEquiv` at `C(Fin 1 → ℤ_[p], ℂ_[p])` and of `AbstractMeasure.amiceTransform` at `𝓞_ℂ_[p]` fails on the instances named in C02.
- Cross-roadmap citations: AutomorphicPadicLFunctionsPartII at this head cites §2.13 in §6.4, §7.1, its Layer 6 and 7 Dependencies, Scope and its supplier contract; no other roadmap, on `main` or at an open head, adds or cites a §2.13 of this roadmap.
- Record: against `b1afaa5` no layer, section or item is removed, renumbered or retitled. §2.13 is the next free id of Layer 2 (the old README writes no bare §2.13) and stands after §2.12, before the layer's Examples. The new row ends the table of downstream consumers.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD and no CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 106 warnings, all "declaration uses `sorry`"; the file is unchanged against `main`.
- The added lines hold no HTML, no link and no zero-width or bidirectional character; nothing changes outside the folders the pull request owns.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries and LocallyAnalyticDistributions (main), IntegralIwasawaTheory (open revisions), and LocallyAnalyticDistributionsPartII and NoncommutativeAndEquivariantIwasawa (main), and searched the open heads for several-variable Mahler or Amice statements. Nothing is shared. LocallyAnalyticDistributionsPartII §1.5 uses d-variable Mahler coefficients of locally analytic functions without stating the continuous expansion, and NoncommutativeAndEquivariantIwasawa names Λ(ℤ_p^d) ≅ ℤ_p⟦T₁, …, T_d⟧ in an example; both consume this roadmap. §2.13 owns the bounded multivariable Amice transform.

Source independence: changed passages only; 2 passages (§2.13 and the consumer row), neither citing a source, so 0 passages compared with a source text. The largest share of the README's source mentions is RJW, 67 of 184. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: Layer 2's Mahler–Amice calculus is the measure theory behind p-adic L-functions (README overview; RJW 2025). The new §2.13 is the several-variable transform that AutomorphicPadicLFunctionsPartII §7.1 uses for the CM Eisenstein measure of Kings and Sprang on O_L ⊗ ℤ_p (KS-v4, Definition 5.21 and Theorem 5.22, as that README cites). This rests on the two READMEs.

## Not verifiable

- §2.13 cites no source; its statements were checked by computation and against the pinned libraries, not against a text.

Automatic checks set aside as false positives: none. The three that fired (TeX-style scripts in prose, admitted examples, and the form of signatures in the Lean file) are real and lie in untouched text: N01, C05 and N02.

## Source issues

- none

## For the human reviewers

- none
