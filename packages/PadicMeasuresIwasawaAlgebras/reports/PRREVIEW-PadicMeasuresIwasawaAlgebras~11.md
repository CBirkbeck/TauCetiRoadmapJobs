# Review of PadicMeasuresIwasawaAlgebras (pull request #4811 at e2faae5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 30 lines changed since `fac0236`: §5.3 (finite free coefficient extension commutes with inverse limits of topological modules) and one line of the downstream consumers naming AnticyclotomicLocalUnits. Both reached this branch by the merge of `main`, which already has them word for word; against `main` the pull request still changes this folder only by §2.13 and its consumer row. The statement of §5.3 and both of its Checks were recomputed and hold, and the consumer line agrees with AnticyclotomicLocalUnits at this head. There are no findings. Five small corrections and four format notes are carried or added (three on §2.13, the rest on text that is `main`'s), none blocking; nothing is left for a human to decide.

## C01 — §2.13 states the invariant-derivative law for "a ℤ_p-linear form λ on X", while its consumer integrates O-valued linear maps

Not repaired since the previous review. A reader who takes λ to be a map X → ℤ_p (third bullet of §2.13) does not get what AutomorphicPadicLFunctionsPartII §6.4 uses: its monomials are products of σ(t) for embeddings σ : O_L → O_(ℂ_p), which are ℤ_p-linear maps O_L ⊗ ℤ_p → O, not ℤ_p-valued forms. The law holds verbatim for every λ ∈ Hom_(ℤ_p)(X, O): `weight` is O-linear in its test function, λ = Σ_i λ(e_i)x_i with λ(e_i) ∈ O, and ∂_λ is O-linear in λ. Instance: X = ℤ_p, λ = c·x with c ∈ 𝔪, μ = δ_2; weight λ δ_2 = 2cδ_2 has transform 2c(1 + T)², and c(1 + T)d/dT applied to (1 + T)² is 2c(1 + T)². The smallest change: "For a ℤ_p-linear map λ : X → O".

## C02 — The *Needs:* line of §2.13 cites §2.2 for translation, which §2.2 does not state, and omits two sections the text uses

Not repaired since the previous review.

- "§2.2 (translation)": §2.2 states `divideByP`, `restrictMultiples`, the supplied φ and ψ, `unitRestriction` and `psiSeries`, and nothing on translation. The translation clause of §2.13 needs none: translating μ by y is δ_y ⋆ μ, so it follows from the section's own convolution clause and §1.2.
- "For n = 1 the transform restricts on D(ℤ_p, ℤ_p) to that of §2.1": a ℤ_p-valued measure is a functional on C(ℤ_p, ℤ_p), so D(ℤ_p, ℤ_p) is not a subset of D(ℤ_p, O). The comparison runs along the coefficient extension I_O of §2.5 (or: for n = 1 and e = (1), A_e is Mathlib's `AbstractMeasure.amiceTransform` at R = O).
- The b_(e,k) are O-valued test functions through the embedding j : ℤ_p → O of §2.4, which the line does not cite.

The smallest change: "*Needs:* §1.2 (convolution; translation is convolution with δ_y); §2.1 (…); §2.4 (the coefficient embedding j); Mathlib `PadicInt.mahlerEquiv`", and the n = 1 sentence naming what it compares with.

## C03 — §2.13 fixes the coefficients to O_(ℂ_p), although Layer 2 otherwise works over a general coefficient ring R

Not repaired since the previous review; an offer, not a requirement. The route does not use ℂ_p: Mathlib's `PadicInt.mahlerEquiv` is stated for every complete ultrametric normed ℤ_p-module with bounded action (`Mathlib/NumberTheory/Padics/MahlerBasis.lean`), so the transform is a bijection onto R⟦T_1, …, T_n⟧ for such R with all norms at most 1. The section would then serve ℤ_p- and O_K-valued measures on ℤ_p^n, with O kept for the reading on characters; or one clause could say how other coefficient rings are reached.

## C04 — Untouched text: three items of §4.5 that the pinned Tau Ceti proves do not name their declarations

For a separate pull request. §4.5 asks for Fitt⁰ ⊆ Ann, Fitt⁰ of a product and Fitt⁰ = R iff M = 0. The pin has `TauCeti.fittingIdeal_zero_le_annihilator` (`TauCeti/RingTheory/FittingIdeal/Determinant.lean`), `TauCeti.fittingIdeal_prod_zero` (`…/FittingIdeal/Prod.lean`) and `TauCeti.fittingIdeal_zero_eq_top_iff` (`…/FittingIdeal/BaseChange.lean`). The items keep their statements and would gain an *In Tau Ceti:* line; the `sorry`'d restatement `fittingIdeal_le_annihilator` would leave `Suggested.lean`.

## C05 — Untouched text: the `example`s of `Suggested.lean` closed by `sorry` test nothing

For a separate pull request. For instance the two `mahlerDerivation` examples and the two `weight` examples on ℤ_3, and some thirty more. Each would be proved, or left to the README Check it mirrors.

## N01 — Untouched text: TeX-style sub- and superscripts outside code spans throughout `README.md` (for example `T^{p^n}` in the Conventions)

§2.13 and §5.3 write them with parentheses or plain carets and have none.

## N02 — Untouched text: `[Fintype K]` beside `[Field K]` in `cartier_pow_card_mul` would be `[Finite K]` with `Nat.card K`

Likewise the `letI` topology binders in four signatures (for example `isHomeomorph_clopenRecombine_weak`) could pass the named weak topology explicitly.

## N03 — Untouched text: "MassFormula #226" with a pull-request link in the Layer 6 text and in the table of downstream consumers

A roadmap is cited by name and section.

## N04 — `main`'s text: the Dependencies paragraph of Layer 5 does not name what §5.3 rests on

§5.3's own *Needs:* line gives Mathlib `TensorProduct`, `Module.Free`, `Module.Finite`, `Module.Basis`; the layer's Dependencies list has none of the last three. One clause there would keep the two in step. For a separate pull request, since the passage is `main`'s.

## Previous findings

The previous review (at `fac0236`) had no findings, so there is no R-numbered point to account for. Its small corrections C01–C03 on §2.13 are not repaired (§2.13 is unchanged) and are carried above under the same numbers; its C04, C05 and N01–N03 on untouched text are carried likewise. None blocks.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §5.3 topology on W ⊗_A N independent of basis | d = 2, base change g ∈ GL_2(A) | g acts on N² by (n_1,n_2) ↦ (g_11n_1+g_12n_2, …): continuous since each a· and + are; inverse g⁻¹ likewise | holds |
| §5.3 canonical map is a homeomorphism | d = 0; d = 1; A = ℤ_p, W = ℤ_p², M_n = ℤ/p^n; empty index set | d = 0: both sides 0. d = 1: identity. (lim M_n)² = ℤ_p² = lim (ℤ/p^n)², product and limit topologies agree. Empty system: both sides 0 | holds |
| §5.3 W-linearity and equivariance | W = ℤ_p[i], p = 3, multiplication by i on M_n = ℤ/3^n; endomorphism m ↦ 2m | i acts on N² by (a,b) ↦ (−b,a) on both sides; 2· acts coordinatewise on both sides | holds |
| §5.3 compact Hausdorff clause | M_n = ℤ/p^n; M_i = ℝ/ℤ constant | lim of finite discrete: profinite; (ℝ/ℤ)^d compact Hausdorff both sides | holds |
| §5.3 arithmetic cases free of finite rank | ℤ_p → O (O of a finite K/ℚ_p); O → W finite unramified | finitely generated torsion-free over a discrete valuation ring: free of ranks [K:ℚ_p] and [W:O] | holds; matches the Conventions' O |
| §5.3 Check 1 (W = ℚ_p) | M_n = ℤ/p^n | ℚ_p ⊗ ℤ_p = ℚ_p ≠ 0; ℚ_p ⊗ ℤ/p^n = 0 as p is invertible, so the limit is 0 | true; map not injective |
| §5.3 Check 2 (unramified quadratic, p = 5) | level n = 1, 2 | #O/5^nO = 5^(2n) = 25, 625 = 25^n; ℤ_5² topology = 5-adic on O; discrete O → lim O/5^n bijective, not open | true |
| Consumer line for AnticyclotomicLocalUnits | its §§0.2, 1.3, 2.3, 2.4 at this head | *Needs:* of §0.2 cites §5.3; §§1.3, 2.3, 2.4 cite §§1.7, 5.2–5.3; its supplier contract says O → W and ℤ_p → O | true |
| §2.13 invariant derivative, O-valued λ (C01) | λ = c·x, c ∈ 𝔪, δ_2 | 2c(1+T)² both sides | holds; text says "form" |

The rows of the previous review for untouched statements stand as in that review, of `fac0236`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.3 | Mathlib `TensorProduct`, `Module.Free`, `Module.Finite`, `Module.Basis` | yes, at the pin (`Module.Basis` in `Mathlib/LinearAlgebra/Basis/Defs.lean`) | yes | no other roadmap cited |
| consumer line | AnticyclotomicLocalUnits §§0.2, 1.3, 2.3–2.4 | yes, at this head | they cite §5.3 for ℤ_p → O and O → W | a consumer, not a supplier |

- Record: against `fac0236`, 30 insertions and no deletion, all in `README.md`; `Suggested.lean` unchanged. The README at this head is `main`'s with §2.13 and its consumer row (38 insertions against `main`); §5.3 and the AnticyclotomicLocalUnits line are in `main`'s README word for word. No layer, section or item removed or renumbered; §5.3 follows §5.2 and precedes the layer's Examples.
- Source locators: none in the change (§5.3 cites no source; its route, a basis and limits commuting with finite products, is in its text). The seeded sample does not fall in the changed passages; no locator is flagged unverified.
- Library at the pins: `Module.Basis` (`Mathlib/LinearAlgebra/Basis/Defs.lean`), `TensorProduct.piScalarRight` (`Mathlib/LinearAlgebra/TensorProduct/Pi.lean`, the algebraic identification only); neither library states the topological comparison with inverse limits.
- Cross-roadmap: on `main` only AnticyclotomicLocalUnits cites §5.3. CompletedCohomologyPartII (its lattice–compact tensor `L⊗̂_O N = lim_Q (L⊗_O Q)`) and EnhancedDerivedSheaves (perfect complexes and derived limits) state different objects.
- Dependency check output: `depcheck: 33 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0; 106 warnings, all "declaration uses `sorry`"; no error.
- Pull request text: its sentence on §2.13 agrees with the head; §5.3 is not this pull request's change, so the text rightly does not mention it.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries, InertAnticyclotomicCMMainConjecture (main) and IntegralIwasawaTheory (open); nothing shared. §5.3 is the only statement of finite free coefficient extension of topological inverse limits; §2.13 the only owner of the bounded several-variable Amice transform.

Source independence: changed passages only; 2 passages (§5.3, the consumer line), neither citing a source, so 0 compared with a source text; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: Layer 2 is the Mahler–Amice measure theory behind p-adic L-functions (README overview, RJW). §2.13 is the several-variable transform AutomorphicPadicLFunctionsPartII §7.1 uses for the CM Eisenstein measure of Kings–Sprang (KS-v4, Definition 5.21, Theorem 5.22, as that README cites). Rests on the two READMEs.

## Not verifiable

- §5.3 and §2.13 cite no source; they were checked by computation and against the pinned libraries, not against a text.

Automatic checks set aside as false positives: none. Those that fired (TeX-style scripts in prose, admitted examples, signature form) are real and lie in untouched text: N01, C05, N02.

## Source issues

- none

## For the human reviewers

- none
