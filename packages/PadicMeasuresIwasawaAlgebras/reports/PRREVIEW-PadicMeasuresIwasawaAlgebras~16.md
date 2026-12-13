# Review of PadicMeasuresIwasawaAlgebras (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines by which the folder differs from the head read before (`010f360`). The one changed sentence, in Layer 4's Dependencies, now names the Tau Ceti theorem `PowerSeries.exists_pow_mul_distinguished_mul_unit` for Weierstrass preparation with a uniformizer power instead of NewtonPolygons §6.3, clause 3; it reached this branch by merging `main`, which has it word for word, and it is true at the pin. The pull request's own change to the folder is still §4.8 and its consumer line. There are no findings: accepted, with three small corrections (two carried, one about text the changed sentence now disagrees with) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The route of §4.8 names "Smith normal form" for a step the pinned Tau Ceti already proves, and its *Needs:* line does not name that lemma

Unchanged at this head (line 2961; the *Needs:* line at 2962–2964). An implementer following the route would prove again that the local length of the cokernel is the valuation of the norm. The pinned Tau Ceti has `TauCeti.length_quotient_span_singleton_eq_ord_norm` (TauCeti/RingTheory/Length/Norm/Basic.lean): for B finite free over a noetherian domain A of dimension at most one and N(b) ≠ 0, length_A(B/bB) = ord_A(N(b)); Mathlib's `Algebra.norm_localization` (Mathlib/RingTheory/Localization/NormTrace.lean) carries N(g) to the localisation at a height-one prime. The smallest change: add these two names to the *Needs:* line of §4.8.

## C02 — Untouched text: §§4.1 and 4.6 do not name the pinned Tau Ceti declarations that realise them, and `Suggested.lean` declares some of them again under the library's own names

For a separate pull request; this one does not touch it. The pin has `TauCeti.Iwasawa.isPseudoNull_iff_finite` (TauCeti/RingTheory/Iwasawa/PseudoNull/Basic.lean), `TauCeti.Iwasawa.IsPseudoIsomorphism` (TauCeti/RingTheory/Iwasawa/PseudoIsomorphism.lean) and `TauCeti.Iwasawa.charIdeal` (TauCeti/RingTheory/Iwasawa/Char/Ideal.lean), while `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` declares `IsPseudoNull`, `isPseudoNull_iff_finite` and `charIdeal` in `namespace TauCeti.Iwasawa` (lines 372–476), so the file cannot be imported together with those library modules. The repair keeps every statement in the README, adds *In Tau Ceti:* lines to the items, and drops the restatements from `Suggested.lean`.

## C03 — Untouched text: §4.3 and the supplier contracts still describe the uniformizer-power preparation as a NewtonPolygons target to be transported, which the changed Dependencies sentence and NewtonPolygons itself no longer say

For a separate pull request; this one does not touch these sentences, and the changed sentence came from `main`. Layer 4's Dependencies (line 2992) now take the preparation from Tau Ceti's `PowerSeries.exists_pow_mul_distinguished_mul_unit`, but §4.3 (lines 2318 and 2333–2343), the overview (lines 42–43 and 74), the scope list (lines 4245 and 4281–4282), the Mathlib contract (line 4364) and the student-roadmap contract (lines 4436–4442 and the table row at line 4464) still say "Supplied by NewtonPolygons §6.3, clause 3", a roadmap "to be contributed to TauCetiRoadmap ahead of this one", whose statement lives on a valuation ring and has to be transported to the abstract O. A reader of §4.3 would plan a transport that is not needed and look for three things that are not there: NewtonPolygons is on `main`, lists §6.3 as a former section whose content the pinned Tau Ceti states, has no heading "Targets requested by the Tau Ceti PadicMeasuresIwasawaAlgebras roadmap", and its `Suggested.lean` declares no `TauCetiRoadmap.NewtonPolygons.exists_pow_mul_distinguished_mul_unit`.

The pinned theorem (TauCeti/RingTheory/PowerSeries/Weierstrass/DiscreteValuationRing.lean) is stated for any discrete valuation ring O with `IsAdicComplete (maximalIdeal O) O`, which is §4.3's own O, so no fraction-field norm and no identification with a valuation ring are needed. The smallest change: in §4.3 say that the preparation is that Tau Ceti theorem (NewtonPolygons, former §6.3), drop the transport sentence, and replace the declaration name in the table row by the library's; the mention of the ℤ₂[i] check would point to NewtonPolygons §6.5.

## N01 — §4.8 writes subscripts with TeX braces outside code spans

`Λ_{O′}`, `char_{Λ_O}(M)`, `μ_{O′}(M)` (lines 2943–2972); code spans or bracket-free subscripts, as §2.13 writes `b_(e,k)`, would match the house style.

## N02 — Layer 4's Dependencies list Mathlib `LinearMap.det` but not `Algebra.norm`, which §4.8's *Needs:* line names

One clause there would keep the two lists in step, with the lemmas of C01 if they are added.

## Previous findings

- none: the previous report (of `010f360`) had no finding. Its small corrections C01 and C02 and its format notes N01 and N02 are not taken up at this head (the text they concern is unchanged) and are written again above, each re-verified at this head and pin.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Layer 4 Dependencies: preparation f = ϖ^μ·u·P from Tau Ceti `PowerSeries.exists_pow_mul_distinguished_mul_unit` | O = ℤ_p, f = p² + pX | coefficient valuations 2, 1: μ = 1, λ = 1; f = p·1·(X + p), X + p distinguished of degree 1 | holds |
| same | O = ℤ_p, f = p + X + X² | valuations 1, 0, 0: μ = 0, λ = 1; reduction X + X² has order 1 = deg P | holds |
| same | equal characteristic, O = k⟦ϖ⟧, f = ϖ + X | μ = 0, λ = 1, P = X + ϖ, u = 1; the theorem assumes no characteristic and no finite residue field | holds |
| same, hypotheses against §4.3 | O a complete DVR as in §4.3 | theorem: `[IsDomain O] [IsDiscreteValuationRing O] [IsAdicComplete (maximalIdeal O) O]`, π irreducible, f ≠ 0 | covers §4.3; f = 0 excluded on both sides |
| same, order of factors | README: power, polynomial, unit; theorem: `C (π ^ m) * u * P` | Λ commutative, so the two orders agree | holds |

The rows for the untouched statements, §4.8 and §2.13 among them, stand as in the previous review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 4 Dependencies | Tau Ceti `PowerSeries.exists_pow_mul_distinguished_mul_unit` | yes, at the pin (TauCeti/RingTheory/PowerSeries/Weierstrass/DiscreteValuationRing.lean) | yes: exponent μ(f), degree λ(f), P distinguished at the maximal ideal | replaces the citation of NewtonPolygons §6.3, clause 3; no roadmap cited by the changed sentence |
| Layer 4 Dependencies (unchanged words of the same sentence) | PadicFunctionalAnalysis §5.3, clause 4, and §3.4, clause 4 | as in the previous review | as in the previous review | not changed |

- The change since `010f360`: 1 insertion and 1 deletion, in `README.md` line 2992; identical to `main` (the folder's diff against `main` is the 37 lines of §4.8 and its consumer line, as before). No layer, section or item removed or renumbered; `Suggested.lean` unchanged.
- Source locators: none in the changed sentence. The seeded-sample targets (§4.3 among them) are not altered; §4.3's use of the preparation was read against the pinned theorem, its NSW locators were not opened again.
- Library at the pins, opened: Tau Ceti `PowerSeries.exists_pow_mul_distinguished_mul_unit` (statement and variable block), `TauCeti.length_quotient_span_singleton_eq_ord_norm`, `TauCeti.Iwasawa.isPseudoNull_iff_finite`, `TauCeti.Iwasawa.IsPseudoIsomorphism`, `TauCeti.Iwasawa.charIdeal`; Mathlib `Algebra.norm_localization`. The pins did not move since `010f360`.
- Cross-roadmap: NewtonPolygons on `main` read for §6.3 (a former section resolved to Tau Ceti declarations in its scope table; its §6.4 *Needs:* names the same theorem) and for the heading and declaration that C03 reports missing.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration of `Suggested.lean`: exit 0, 106 warnings, all "declaration uses `sorry`", no error. The file is unchanged, so no signature was compared again.
- Changes outside the folders the pull request owns: none against `main`. The description's statements about this folder (§4.8 for InertAnticyclotomicCMMainConjecture; the two `TauCeti.Iwasawa` declarations cited for the character-prime multiplicity) agree with the head; the changed sentence is `main`'s and needs no mention.

Overlap check: read PadicFunctionalAnalysis, IntegralIwasawaTheory, LocallyAnalyticDistributions; nothing shared.

Source independence: changed passages only; 1 passage (the Dependencies sentence of Layer 4), which cites no source, so none compared with a source text; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is the structure theory and characteristic ideals of Iwasawa modules used in main conjectures (README overview; NSW, RJW). §4.8 lets InertAnticyclotomicCMMainConjecture §4.6 state the main conjecture of Burungale–Kobayashi–Ota (2021, Theorem 6.1) over O⟦T⟧. Rests on the two READMEs.

## Not verifiable

- The changed sentence cites no source: checked against the pinned Tau Ceti and by computation, not against a text.
- The seeded-sample targets lie in text the change does not alter; their sources were not opened in this incremental re-review.

Automatic checks set aside as false positives: the report that the README presents `PowerSeries.exists_pow_mul_distinguished_mul_unit` as a declaration of this roadmap's own `Suggested.lean`; the sentence labels it "Tau Ceti", and it is a theorem of the pinned library. The other hits (TeX scripts outside code spans, admitted `example`s, `letI` binders and `[Fintype K]` in signatures) are real and lie in text this change does not touch; the TeX scripts of §4.8 are N01.

## Source issues

- none

## For the human reviewers

- none
