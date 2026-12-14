# Review of PadicMeasuresIwasawaAlgebras (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines by which the folder differs from the head read before (`3d2f4bb`). All of them are in the generated `STATUS.md` and `PROGRESS.md`, which reached this branch by merging `main` and equal `main`'s copies; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to the folder is still §4.8 and its consumer line. There are no findings: accepted, with three small corrections and two format notes carried from the previous report, none blocking. Nothing is left for a human to decide.

## C01 — The route of §4.8 names "Smith normal form" for a step the pinned Tau Ceti already proves, and its *Needs:* line does not name that lemma

Unchanged at this head (line 2961; the *Needs:* line at 2962–2964). An implementer following the route would prove again that the local length of the cokernel is the valuation of the norm. The pinned Tau Ceti has `TauCeti.length_quotient_span_singleton_eq_ord_norm` (TauCeti/RingTheory/Length/Norm/Basic.lean): for B finite free over a noetherian domain A of dimension at most one and N(b) ≠ 0, length_A(B/bB) = ord_A(N(b)); Mathlib's `Algebra.norm_localization` (Mathlib/RingTheory/Localization/NormTrace.lean) carries N(g) to the localisation at a height-one prime. The smallest change: add these two names to the *Needs:* line of §4.8.

## C02 — Untouched text: §§4.1 and 4.6 do not name the pinned Tau Ceti declarations that realise them, and `Suggested.lean` declares some of them again under the library's own names

For a separate pull request; this one does not touch it. The pin has `TauCeti.Iwasawa.isPseudoNull_iff_finite` (TauCeti/RingTheory/Iwasawa/PseudoNull/Basic.lean), `TauCeti.Iwasawa.IsPseudoIsomorphism` and `TauCeti.Iwasawa.charIdeal` (TauCeti/RingTheory/Iwasawa/Char/Ideal.lean), while `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` declares `IsPseudoNull`, `isPseudoNull_iff_finite` and `charIdeal` in `namespace TauCeti.Iwasawa` (lines 372–476), so the file cannot be imported together with those library modules. The repair keeps every statement in the README, adds *In Tau Ceti:* lines to the items, and drops the restatements from `Suggested.lean`.

## C03 — Untouched text: §4.3 and the supplier contracts still describe the uniformizer-power preparation as a NewtonPolygons target to be transported, which Layer 4's Dependencies and NewtonPolygons itself no longer say

For a separate pull request; this one does not touch these sentences. Layer 4's Dependencies (line 2992) take the preparation from Tau Ceti's `PowerSeries.exists_pow_mul_distinguished_mul_unit`, but §4.3 (lines 2318 and 2333–2343), the scope list (lines 4245 and 4281–4282), the Mathlib contract (line 4364) and the student-roadmap contract (line 4436 and the table row at line 4464) still say "supplied by NewtonPolygons §6.3, clause 3", a roadmap "to be contributed to TauCetiRoadmap ahead of this one". A reader of §4.3 would plan a transport that is not needed: NewtonPolygons is on `main`, lists §6.3 as a former section whose content the pinned Tau Ceti states (its lines 55 and 1043), and the pinned theorem (TauCeti/RingTheory/PowerSeries/Weierstrass/DiscreteValuationRing.lean) is stated for any discrete valuation ring O with `IsAdicComplete (maximalIdeal O) O`, which is §4.3's own O.

The smallest change: in §4.3 say that the preparation is that Tau Ceti theorem (NewtonPolygons, former §6.3), drop the transport sentence, and replace the declaration name in the table row by the library's.

## N01 — §4.8 writes subscripts with TeX braces outside code spans

`Λ_{O′}`, `char_{Λ_O}(M)`, `μ_{O′}(M)` (lines 2943–2972); code spans or bracket-free subscripts, as §2.13 writes `b_(e,k)`, would match the house style.

## N02 — Layer 4's Dependencies list Mathlib `LinearMap.det` but not `Algebra.norm`, which §4.8's *Needs:* line names

One clause there would keep the two lists in step, with the lemmas of C01 if they are added.

## Previous findings

- none: the previous report (of `3d2f4bb`) had no finding. Its small corrections C01–C03 and format notes N01–N02 concern text that is unchanged at this head; each was re-verified at this head and pin and is written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Changed `PROGRESS.md` text: p·φ(ψF) = Σ_{i<p} P(ζ^i(1+T) − 1)/Q(ζ^i(1+T) − 1) for integral F = P/Q (§2.10; Tau Ceti `IsPrimitiveRoot.mul_map_subst_psiSeries_eq_sum_div`) | F = 1 + T (Q = 1) | right: (1+T)·Σ ζ^i = 0; left: ψ(1+T) = 0, so 0 | holds |
| same | F = (1+T)^p | right: Σ ζ^{ip}(1+T)^p = p(1+T)^p; left: ψ = 1+T, φ gives (1+T)^p, times p | holds |
| same | F = 1 | right: p; left: ψ(1) = 1, φ(1) = 1, times p | holds; a version without the factor p fails here |
| same, hypotheses | library statement | `IsUnit (Q.coeff 0)`, `Q * F = P`, ζ primitive p-th root in ℂ_p; φ written as substitution (1+X)^p − 1 | agrees with "integral series F = P/Q" |
| Changed `PROGRESS.md` text (unchanged line of context): Φ_{p^{n+1}}(1+t) ≡ p mod p² when p divides t^{p^k} and n > k | p = 2, t = 2, k = 0, n = 1 | Φ₄(3) = 10 ≡ 2 mod 4 | holds |
| same | p = 3, t = 3, k = 0, n = 1 | Φ₉(4) = 1 + 64 + 4096 = 4161 = 9·462 + 3 ≡ 3 mod 9 | holds |
| same, n > k needed | p = 2, t = 2, k = 0, n = 0 | Φ₂(3) = 4 ≡ 0 mod 4, not 2 | hypothesis n > k is used |

The rows for the untouched statements, §4.8, §2.13 and the Layer 4 preparation among them, stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `STATUS.md`, Layer 3a coverage (generated) | PadicFunctionalAnalysis (universal character and generic fibre) | yes, on `main`; README Layer 3a cites it the same way | as in the previous review | generated text, identical to `main`'s; no README section changed |

- The change since `3d2f4bb`: 29 insertions and 16 deletions, all in `STATUS.md` and `PROGRESS.md`; both files are identical to `main`'s. `README.md` and `Suggested.lean` have no difference from `3d2f4bb`; the folder's diff against `main` is the 37 lines of §4.8 and its consumer line. No layer, section or item removed or renumbered; the pins (Tau Ceti `f98bd9c`) did not move.
- Source locators: none in the changed text. The seeded-sample targets lie in `README.md`, which is unchanged; their sources were not opened again.
- Library at the pin, opened or located: `IsPrimitiveRoot.mul_map_subst_psiSeries_eq_sum_div` (statement read), `AbstractMeasure.extendCoefficients_restrictClopen`, `TauCeti.Iwasawa.hasProjectiveDimensionLE_one_iff_forall_finite_eq_bot`, `TauCeti.ModuleTower.lTensorLimWithTopologyEquiv`, `Submodule.eq_bot_of_le_smul_of_isCompact`, `Polynomial.sq_dvd_eval_cyclotomic_prime_pow_comp_X_add_one_sub`, `TauCeti.detLineShortExactEquiv` (all present); for C01–C03 again `TauCeti.length_quotient_span_singleton_eq_ord_norm`, `TauCeti.Iwasawa.isPseudoNull_iff_finite`, `TauCeti.Iwasawa.charIdeal`, `PowerSeries.exists_pow_mul_distinguished_mul_unit`.
- Cross-roadmap: NewtonPolygons on `main` read again for the former §6.3; InertAnticyclotomicCMMainConjecture §4.6 at this head still cites §4.8 (its line 558 region), as the consumer line says.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration of `Suggested.lean`: exit 0, 106 warnings, all "declaration uses `sorry`", no error. The file is unchanged, so no signature was compared again.
- The pull request's text: the description's statements about this folder (§4.8 for InertAnticyclotomicCMMainConjecture, in its table of new units) agree with the head; the merged `STATUS.md` and `PROGRESS.md` are `main`'s and need no mention. Changes outside this folder all lie in folders the pull request owns.
- Overlaps: another open pull request conflicts with this one in SelmerIwasawaCohomology's README, and another adds SmoothRepresentationsOfLocalGroups §SR.5.4 as this one does (the second to merge renumbers its addition and its citations); both concern other folders, and this README cites neither.

Overlap check: read PadicFunctionalAnalysis, IntegralIwasawaTheory, LocallyAnalyticDistributions; nothing shared.

Source independence: changed passages only; the changed text (generated status and progress prose) cites no source, so 0 passages compared with a source text; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is the structure theory and characteristic ideals of Iwasawa modules used in main conjectures (README overview; NSW, RJW). §4.8 lets InertAnticyclotomicCMMainConjecture §4.6 state the main conjecture of Burungale–Kobayashi–Ota (2021, Theorem 6.1) over O⟦T⟧. Rests on the two READMEs.

## Not verifiable

- The changed text cites no source: checked against the pinned Tau Ceti and by computation, not against a text.
- The seeded-sample targets lie in text the change does not alter; their sources were not opened in this incremental re-review.

Automatic checks set aside as false positives: the report that the README presents `PowerSeries.exists_pow_mul_distinguished_mul_unit` as a declaration of this roadmap's own `Suggested.lean`; the sentence labels it "Tau Ceti", and it is a theorem of the pinned library. The other hits (TeX scripts outside code spans, admitted `example`s, `letI` binders and `[Fintype K]` in signatures) are real and lie in text this change does not touch; the TeX scripts of §4.8 are N01.

## Source issues

- none

## For the human reviewers

- none
