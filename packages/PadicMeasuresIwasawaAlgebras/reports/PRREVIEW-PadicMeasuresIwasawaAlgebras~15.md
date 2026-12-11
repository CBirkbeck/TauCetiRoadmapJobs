# Review of PadicMeasuresIwasawaAlgebras (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines by which the folder differs from the head read before (`5eb64da`). All 38 are §2.13 (measures on a finite free ℤ_p-module, the Amice transform in several variables) and its consumer row, and they reached this branch by merging `main`, which already has them word for word; the pull request's own change to the folder is still §4.8 and its consumer line, unchanged. I recomputed §2.13's statements and its four Checks, and they hold. There are no findings: accepted, with two small corrections and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The route of §4.8 names "Smith normal form" for a step the pinned Tau Ceti already proves, and its *Needs:* line does not name that lemma

Unchanged at this head (line 2961; the *Needs:* line at 2962–2964). An implementer following the route would prove again that the local length of the cokernel is the valuation of the norm. The pinned Tau Ceti has `TauCeti.length_quotient_span_singleton_eq_ord_norm` (TauCeti/RingTheory/Length/Norm/Basic.lean): for B finite free over a noetherian domain A of dimension at most one and N(b) ≠ 0, length_A(B/bB) = ord_A(N(b)); Mathlib's `Algebra.norm_localization` (Mathlib/RingTheory/Localization/NormTrace.lean) carries N(g) to the localisation at a height-one prime. The smallest change: add these two names to the *Needs:* line of §4.8.

## C02 — Untouched text: §§4.1 and 4.6 do not name the pinned Tau Ceti declarations that realise them, and `Suggested.lean` declares some of them again under the library's own names

For a separate pull request; this one does not touch it. The pin has `TauCeti.Iwasawa.isPseudoNull_iff_finite` (TauCeti/RingTheory/Iwasawa/PseudoNull/Basic.lean), `TauCeti.Iwasawa.IsPseudoIsomorphism` (TauCeti/RingTheory/Iwasawa/PseudoIsomorphism.lean) and `TauCeti.Iwasawa.charIdeal` (TauCeti/RingTheory/Iwasawa/Char/Ideal.lean), while `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` declares `IsPseudoNull`, `isPseudoNull_iff_finite` and `charIdeal` in `namespace TauCeti.Iwasawa` (lines 372–476), so the file cannot be imported together with those library modules. The repair keeps every statement in the README, adds *In Tau Ceti:* lines to the items, and drops the restatements from `Suggested.lean`.

## N01 — §4.8 writes subscripts with TeX braces outside code spans

`Λ_{O′}`, `char_{Λ_O}(M)`, `μ_{O′}(M)` (lines 2943–2972); code spans or bracket-free subscripts, as §2.13 writes `b_(e,k)`, would match the house style.

## N02 — Layer 4's Dependencies list Mathlib `LinearMap.det` but not `Algebra.norm`, which §4.8's *Needs:* line names

One clause there would keep the two lists in step, with the lemmas of C01 if they are added.

## Previous findings

- none: the previous report (of `5eb64da`) had no finding. Its small corrections C01 and C02 and its format notes N01 and N02 are not taken up at this head (the text they concern is unchanged) and are written again above, each re-verified at this head and pin.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.13: A_e(δ_y) = ∏(1+T_i)^(y_i) | n = 2, y = (2,3) | Σ_k binom(2,k_1)binom(3,k_2)T^k = (1+T_1)²(1+T_2)³ | holds |
| §2.13: basis change | e′_j = Σ_i g_ij e_i, μ = δ_x | x_i = Σ_j g_ij x′_j; ∏_j(∏_i(1+T_i)^(g_ij))^(x′_j) = ∏_i(1+T_i)^(x_i) | holds; substituted series has zero constant term |
| §2.13: value at a character ψ | t_i = ψ(e_i) − 1, &#124;t_i&#124; < 1 | Σ_k μ(b_k)t^k = μ(x ↦ ∏(1+t_i)^(x_i)) = μ(ψ); t^k → 0 | holds, independent of e |
| §2.13: A_e(weight λ μ) = ∂_λ A_e(μ) | μ = δ_x | left λ(x)∏(1+T_i)^(x_i); right Σ_i λ(e_i)x_i ∏(1+T_i)^(x_i) | equal |
| §2.13: bijection onto O⟦T_1,…,T_n⟧ | coefficients c_k ∈ O arbitrary | μ(Σ a_k b_k) = Σ a_k c_k converges since a_k → 0; &#124;μ(f)&#124; ≤ ‖f‖ | holds |
| §2.13: product measure | μ′ = δ_x′, μ″ = δ_x″ | δ_(x′,x″), transform ∏(1+T′)^(x′)∏(1+T″)^(x″) | holds |
| Check, rank zero | X = 0 | C(0, C_p) = C_p, D(0, O) = O, A(μ) = μ(1) | true |
| Check, δ_2 | ((1+T)d/dT)² (1+T)² at 0; d²/dT² | 4 = 2²; 2 | true |
| Check, δ_(2,3) | ∂_(λ_1)∂_(λ_2)(1+T_1)²(1+T_2)³ at 0 | 2·3 = 6 = δ_(2,3)(x_1x_2) | true |
| Check, e ↦ −e | δ_1, g = −1 | A_(−e) = (1+T′)⁻¹; 1+T′ = (1+T)⁻¹ gives 1+T; T′ = −T gives (1−T)⁻¹ | true |
| §2.13 route: Mahler basis | `PadicInt.mahlerEquiv` with E = C(ℤ_p^(n−1), C_p) | E is a complete ultrametric normed ℤ_p-module, as the declaration requires | applies |

The rows for the untouched statements, §4.8 among them, stand as in the previous review, of `5eb64da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | §1.2 convolution | yes | yes | own section |
| §2.13 | §2.1 `weight`, Mahler derivation, one-variable transform | yes | yes; D(X,R) is Mathlib's `AbstractMeasure`, R = O allowed | own section |
| §2.13 | §2.2 translation | yes | yes | own section |
| §2.13 | Mathlib `PadicInt.mahlerEquiv` | yes (Mathlib/NumberTheory/Padics/MahlerBasis.lean) | yes | |
| consumer row | AutomorphicPadicLFunctionsPartII §§6.4, 7.1 | yes, both sections | their *Needs:* lines cite §§2.1–2.2 and 2.13, with O_(ℂ_p) coefficients and rank 2d | a consumer, not a supplier |

- The change since `5eb64da`: 38 insertions, no deletion, all in `README.md`; identical to `main` (the folder's diff against `main` is the 37 lines of §4.8 and its consumer line, as before). No layer, section or item removed or renumbered; §2.13 follows §2.12 and precedes Layer 2's Examples.
- Source locators: none in the changed passage (§2.13 cites no source; its statements follow from its *Needs:* items by the computations above). The seeded-sample targets lie outside it.
- Library at the pins, opened: Mathlib `PadicInt.mahlerEquiv`, `Algebra.norm_localization`; Tau Ceti `TauCeti.length_quotient_span_singleton_eq_ord_norm`, `TauCeti.Iwasawa.isPseudoNull_iff_finite`, `TauCeti.Iwasawa.charIdeal`. The pins did not move since `5eb64da`.
- Cross-roadmap: consumer citations resolved in AutomorphicPadicLFunctionsPartII (§§6.4, 7.1) and InertAnticyclotomicCMMainConjecture (§4.6) at this head.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration of `Suggested.lean`: exit 0, 106 warnings, all "declaration uses `sorry`", no error. The file is unchanged, so no signature was compared again.
- Changes outside the folders the pull request owns: none. The description's statements about this folder (§4.8 for InertAnticyclotomicCMMainConjecture) agree with the head; §2.13 is `main`'s and needs no mention.

Overlap check: read PadicFunctionalAnalysis, IntegralIwasawaTheory, LocallyAnalyticDistributions; nothing shared.

Source independence: changed passages only; 2 passages (§2.13, its consumer row), neither citing a source, so none compared with a source text; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is the structure theory and characteristic ideals of Iwasawa modules used in main conjectures (README overview; NSW, RJW). §4.8 lets InertAnticyclotomicCMMainConjecture §4.6 state the main conjecture of Burungale–Kobayashi–Ota (2021, Theorem 6.1) over O⟦T⟧. Rests on the two READMEs.

## Not verifiable

- §2.13 cites no source: checked by computation and against the pinned Mathlib, not against a text.
- The seeded-sample targets lie in text the change neither alters nor affects; their sources were not opened in this incremental re-review.

Automatic checks set aside as false positives: none. The hits (TeX scripts outside code spans, admitted `example`s, `letI` binders and `[Fintype K]` in signatures) are real and lie in text this change does not touch; the TeX scripts of §4.8 are N01.

## Source issues

- none

## For the human reviewers

- none
