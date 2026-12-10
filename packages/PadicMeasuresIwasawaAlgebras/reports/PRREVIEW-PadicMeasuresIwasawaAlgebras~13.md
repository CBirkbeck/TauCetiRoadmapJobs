# Review of PadicMeasuresIwasawaAlgebras (pull request #4811 at 560cf8e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `e2faae5`: they lie only in the generated `STATUS.md` and `PROGRESS.md`, reached this branch by the merge of `main`, and are `main`'s word for word; `README.md` and `Suggested.lean` are unchanged, and against `main` the pull request still changes this folder only by §2.13 and its consumer row. The identities the new status text quotes were recomputed on instances and hold. There are no findings. Six small corrections (three on §2.13, carried; one new, on the pull request's title) and four format notes remain, none blocking; nothing is left for a human to decide.

## C01 — §2.13 states the invariant-derivative law for "a ℤ_p-linear form λ on X", while its consumer integrates O-valued linear maps

Not repaired (§2.13 is unchanged). A reader who takes λ to be a map X → ℤ_p (third bullet of §2.13) does not get what AutomorphicPadicLFunctionsPartII §6.4 uses: its monomials are products of σ(t) for embeddings σ : O_L → O_(ℂ_p), which are ℤ_p-linear maps O_L ⊗ ℤ_p → O, not ℤ_p-valued forms. The law holds verbatim for every λ ∈ Hom_(ℤ_p)(X, O): `weight` is O-linear in its test function, λ = Σ_i λ(e_i)x_i with λ(e_i) ∈ O, and ∂_λ is O-linear in λ. Instance: X = ℤ_p, λ = c·x with c ∈ 𝔪, μ = δ_2; weight λ δ_2 = 2cδ_2 has transform 2c(1 + T)², and c(1 + T)d/dT applied to (1 + T)² is 2c(1 + T)². The smallest change: "For a ℤ_p-linear map λ : X → O".

## C02 — The *Needs:* line of §2.13 cites §2.2 for translation, which §2.2 does not state, and omits two sections the text uses

Not repaired.

- "§2.2 (translation)": §2.2 states `divideByP`, `restrictMultiples`, the supplied φ and ψ, `unitRestriction` and `psiSeries`, and nothing on translation. The translation clause of §2.13 needs none: translating μ by y is δ_y ⋆ μ, so it follows from the section's own convolution clause and §1.2.
- "For n = 1 the transform restricts on D(ℤ_p, ℤ_p) to that of §2.1": a ℤ_p-valued measure is a functional on C(ℤ_p, ℤ_p), so D(ℤ_p, ℤ_p) is not a subset of D(ℤ_p, O). The comparison runs along the coefficient extension I_O of §2.5 (or: for n = 1 and e = (1), A_e is Mathlib's `AbstractMeasure.amiceTransform` at R = O).
- The b_(e,k) are O-valued test functions through the embedding j : ℤ_p → O of §2.4, which the line does not cite.

The smallest change: "*Needs:* §1.2 (convolution; translation is convolution with δ_y); §2.1 (…); §2.4 (the coefficient embedding j); Mathlib `PadicInt.mahlerEquiv`", and the n = 1 sentence naming what it compares with.

## C03 — §2.13 fixes the coefficients to O_(ℂ_p), although Layer 2 otherwise works over a general coefficient ring R

Not repaired; an offer, not a requirement. The route does not use ℂ_p: Mathlib's `PadicInt.mahlerEquiv` is stated for every complete ultrametric normed ℤ_p-module with bounded action (`Mathlib/NumberTheory/Padics/MahlerBasis.lean`), so the transform is a bijection onto R⟦T_1, …, T_n⟧ for such R with all norms at most 1. The section would then serve ℤ_p- and O_K-valued measures on ℤ_p^n, with O kept for the reading on characters; or one clause could say how other coefficient rings are reached.

## C04 — Untouched text: three items of §4.5 that the pinned Tau Ceti proves do not name their declarations

For a separate pull request. §4.5 asks for Fitt⁰ ⊆ Ann, Fitt⁰ of a product and Fitt⁰ = R iff M = 0. The pin has `TauCeti.fittingIdeal_zero_le_annihilator` (`TauCeti/RingTheory/FittingIdeal/Determinant.lean`), `TauCeti.fittingIdeal_prod_zero` (`…/FittingIdeal/Prod.lean`) and `TauCeti.fittingIdeal_zero_eq_top_iff` (`…/FittingIdeal/BaseChange.lean`). The items keep their statements and would gain an *In Tau Ceti:* line; the `sorry`'d restatement `fittingIdeal_le_annihilator` would leave `Suggested.lean`.

## C05 — Untouched text: the `example`s of `Suggested.lean` closed by `sorry` test nothing

For a separate pull request. For instance the two `mahlerDerivation` examples and the two `weight` examples on ℤ_3, and some thirty more. Each would be proved, or left to the README Check it mirrors.

## C06 — The pull request's title counts 77 closed supplier gaps and its description 78

The title reads "Close 77 declared supplier gaps …"; the first paragraph of the description says "This pull request closes 78 of them". A reader cannot tell which count the change has. One of the two numbers would be corrected so that they agree. The description's sentence on this folder (the new §2.13, no source line, derived from this roadmap's own sections) agrees with the head.

## N01 — Untouched text: TeX-style sub- and superscripts outside code spans throughout `README.md` (for example `T^{p^n}` in the Conventions)

§2.13 and §5.3 write them with parentheses or plain carets and have none.

## N02 — Untouched text: `[Fintype K]` beside `[Field K]` in `cartier_pow_card_mul` would be `[Finite K]` with `Nat.card K`

Likewise the `letI` topology binders in four signatures (for example `isHomeomorph_clopenRecombine_weak`) could pass the named weak topology explicitly.

## N03 — Untouched text: "MassFormula #226" with a pull-request link in the Layer 6 text and in the table of downstream consumers

A roadmap is cited by name and section.

## N04 — `main`'s text: the Dependencies paragraph of Layer 5 does not name what §5.3 rests on

§5.3's own *Needs:* line gives Mathlib `TensorProduct`, `Module.Free`, `Module.Finite`, `Module.Basis`; the layer's Dependencies list has none of the last three. For a separate pull request, since the passage is `main`'s.

## Previous findings

The previous review (at `e2faae5`) had no findings, so there is no R-numbered point to account for. Its small corrections C01–C03 on §2.13 are not repaired (§2.13 is unchanged) and are carried above under the same numbers, as are C04, C05 and N01–N04 on untouched text. None blocks.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.4 averaging identity p·φ(ψF) = Σ_(i<p) F(ζ^i(1+T) − 1), as the status text quotes it | F = 1 + T; F = (1 + T)^p | F = 1+T: ψF = 0, left 0; right (Σζ^i)(1+T) = 0. F = (1+T)^p: ψF = 1+T, left p(1+T)^p; right Σ ζ^(ip)(1+T)^p = p(1+T)^p | holds |
| §6.5a quotient formula Fitt_k(M/IM) = Σ_j I^j·Fitt_(j+k)(M) | M = R, k = 0; M = R², k = 0, 1 | M = R: I·Fitt_1 = I = Fitt_0(R/I). M = R²: k = 0 gives I² = Fitt_0((R/I)²); k = 1 gives I = Fitt_1((R/I)²) | holds |
| Ann(M)·Fitt_(k+1)(M) ⊆ Fitt_k(M) | M = (R/a)², k = 0 | (a)·(a) = (a²) = Fitt_0(M): equality | holds |
| Φ_(p^(n+1))(1+t) ≡ p mod p² when p divides t^(p^k), n > k | t = 0; p = 2, t = 2, k = 0, n = 1; control n = k = 0 | t = 0: Φ(1) = p. Φ_4(3) = 10 ≡ 2 mod 4. Control: Φ_2(3) = 4 ≡ 0 ≠ 2 mod 4, so n > k is needed | holds |
| §2.13 invariant derivative, O-valued λ (C01) | λ = c·x, c ∈ 𝔪, δ_2 | 2c(1+T)² both sides | holds; text says "form" |

The rows of the previous review for untouched statements stand as in the previous review, of `e2faae5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the README changed) | — | — | — | the changed status text cites only this roadmap's own §§2.4, 4.2, 4.6, 5.1, 5.3, 6.1, 6.5a, all present at this head |

- Record: against `e2faae5`, 23 insertions and 24 deletions, all in `STATUS.md` and `PROGRESS.md`; `README.md` and `Suggested.lean` unchanged. Against `main` the folder differs only by the 38 inserted lines of `README.md` (§2.13 and its consumer row); the two generated files are identical to `main`'s. No layer, section or item removed or renumbered.
- Source locators: none in the change; the seeded sample does not fall in the changed passages, and no locator is flagged unverified.
- Library at the pins: of the declarations the status text links, `IsPrimitiveRoot.mul_map_subst_psiSeries_eq_sum_div_of_injective` (`TauCeti/NumberTheory/Padics/Measure/RootAveraging/Rational.lean`) and `Polynomial.sq_dvd_eval_cyclotomic_prime_pow_comp_X_add_one_sub` (`TauCeti/RingTheory/Polynomial/Cyclotomic/PrimePow.lean`) are at the pin; the quotient formula for Fitting ideals is not yet at the pin (the status text describes a later library commit, `de90b9f`, and says so). The README claims none of them.
- Cross-roadmap: AutomorphicPadicLFunctionsPartII §§6.4, 7.1, its Layer 7 Dependencies and its scope paragraph cite §2.13 at this head, as the consumer row says. No open pull request changes this folder; none drops an id it cites.
- Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0; 106 warnings, all "declaration uses `sorry`"; no error.
- Pull request text: its sentence on §2.13 agrees with the head; the generated status files are `main`'s and need no mention; the title and the description disagree on the count (C06).

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries, IntegralIwasawaTheory (main, and its open revisions); nothing shared. §2.13 remains the only owner of the bounded several-variable Amice transform.

Source independence: changed passages only; the change is generated status text citing no source, so 0 passages compared with a source text; arrangement not compared, since the change adds, removes and reorders no layer.

Research link: Layer 2 is the Mahler–Amice measure theory behind p-adic L-functions (README overview, RJW). §2.13 is the several-variable transform AutomorphicPadicLFunctionsPartII §7.1 uses for the CM Eisenstein measure of Kings–Sprang (KS-v4, Definition 5.21, Theorem 5.22, as that README cites). Rests on the two READMEs.

## Not verifiable

- §2.13 cites no source; it was checked by computation and against the pinned libraries, not against a text.

Automatic checks set aside as false positives: none. Those that fired (TeX-style scripts in prose, admitted examples, signature form) are real and lie in untouched text: N01, C05, N02.

## Source issues

- none

## For the human reviewers

- none
