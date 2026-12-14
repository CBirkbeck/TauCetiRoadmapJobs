# Review of PadicMeasuresIwasawaAlgebras (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head read before (`5a55bde`), and this round read the pull request's title and whole description against this head. Nothing they say about this folder is contradicted by the head, and no change to the folder is left unstated: the change is still §4.8 and its consumer line, as the table of new units says. There are no findings: accepted, with four small corrections and three format notes, none blocking (three corrections and two notes carried from the previous report, one of each added for untouched text of `Suggested.lean`). Nothing is left for a human to decide.

## C01 — The route of §4.8 names "Smith normal form" for a step the pinned Tau Ceti already proves, and its *Needs:* line does not name that lemma

Unchanged at this head (line 2961; the *Needs:* line at 2962–2964). An implementer following the route would prove again that the local length of the cokernel is the valuation of the norm. The pinned Tau Ceti has `TauCeti.length_quotient_span_singleton_eq_ord_norm` (TauCeti/RingTheory/Length/Norm/Basic.lean): for B finite free over a noetherian domain A of dimension at most one and N(b) ≠ 0, length_A(B/bB) = ord_A(N(b)); Mathlib's `Algebra.norm_localization` (Mathlib/RingTheory/Localization/NormTrace.lean) carries N(g) to the localisation at a height-one prime. The smallest change: add these two names to the *Needs:* line of §4.8.

## C02 — Untouched text: §§4.1 and 4.6 do not name the pinned Tau Ceti declarations that realise them, and `Suggested.lean` declares some of them again under the library's own names

For a separate pull request; this one does not touch it. The pin has `TauCeti.Iwasawa.isPseudoNull_iff_finite` (TauCeti/RingTheory/Iwasawa/PseudoNull/Basic.lean), `TauCeti.Iwasawa.IsPseudoIsomorphism` and `TauCeti.Iwasawa.charIdeal` (TauCeti/RingTheory/Iwasawa/Char/Ideal.lean), while `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` declares `IsPseudoNull`, `isPseudoNull_iff_finite` and `charIdeal` in `namespace TauCeti.Iwasawa` (lines 372–476), so the file cannot be imported together with those library modules. The repair keeps every statement in the README, adds *In Tau Ceti:* lines to the items, and drops the restatements from `Suggested.lean`.

## C03 — Untouched text: §4.3 and the supplier contracts still describe the uniformizer-power preparation as a NewtonPolygons target to be transported, which Layer 4's Dependencies and NewtonPolygons itself no longer say

For a separate pull request; this one does not touch these sentences. Layer 4's Dependencies (line 2991) take the preparation from Tau Ceti's `PowerSeries.exists_pow_mul_distinguished_mul_unit`, but the overview (line 74), §4.3 (lines 2318 and 2334), the scope list (line 4245), the Mathlib contract (line 4364) and the table row at line 4464 still say "supplied by NewtonPolygons §6.3, clause 3". A reader of §4.3 would plan a transport that is not needed: the pinned theorem (TauCeti/RingTheory/PowerSeries/Weierstrass/DiscreteValuationRing.lean) is stated for any discrete valuation ring O with `IsAdicComplete (maximalIdeal O) O`, which is §4.3's own O.

The smallest change: in §4.3 say that the preparation is that Tau Ceti theorem (NewtonPolygons, former §6.3), drop the transport sentence, and replace the declaration name in the table row by the library's.

## C04 — Untouched text: `Suggested.lean` has admitted `example`s, which test nothing

For a separate pull request; this one does not touch the file. Thirty-six of its `example`s end in `sorry` (for instance the two values of the Mahler derivation at lines 180–181, and the Dirac and Cartier computations at lines 202–214 and 300–309), so the file's elaboration says nothing about whether the conventions they pin hold. Each either is proved (most are small computations on a definition with a real body) or moves to the README as a Check of its section, where several already stand in prose.

## N01 — §4.8 writes subscripts with TeX braces outside code spans

`Λ_{O′}`, `char_{Λ_O}(M)`, `μ_{O′}(M)` (lines 2943–2972); code spans or bracket-free subscripts, as §2.13 writes `b_(e,k)`, would match the house style.

## N02 — Layer 4's Dependencies list Mathlib `LinearMap.det` but not `Algebra.norm`, which §4.8's *Needs:* line names

One clause there would keep the two lists in step, with the lemmas of C01 if they are added.

## N03 — Untouched text of `Suggested.lean`: `letI` binders in four signatures and `[Fintype K]` beside `[Field K]`

`isHomeomorph_clopenRecombine_weak`, `isClosedEmbedding_map_subtype_weak`, `exists_algEquiv_completedGroupAlgebra` and `tendsto_dirac_prime_pow_weak_not_strong` put the topology in scope with `letI` inside the statement, where an instance binder or a named instance reads more plainly; `cartier_pow_card_mul` (line 295) would take `[Finite K]` with `Nat.card K`. The README's TeX-brace scripts outside §4.8 are of the same kind as N01.

## Previous findings

- none: the previous report (of `5a55bde`) had no finding. Its small corrections C01–C03 and format notes N01–N02 concern text that is unchanged at this head; each was verified again at this head and pin and is written again above.

## Verified sound

The folder's diff since `5a55bde` is empty, so the rows are for the statements the description cites for this folder.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §4.8, char over O⟦T⟧ of M is (N(f)) (description: table of new units) | O′ = O[√ϖ], M = Λ_O′/(T − √ϖ) | N = (T − √ϖ)(T + √ϖ) = T² − ϖ; directly M ≅ O′, T acts by ((0, ϖ), (1, 0)), characteristic polynomial T² − ϖ | holds |
| same | O′ unramified of degree 2, M = Λ_O′/(ϖ) | N(ϖ) = ϖ²; M ≅ (Λ_O/(ϖ))², μ_O = 2; contraction would give (ϖ), μ = 1 | holds; contraction excluded |
| same | O′ = O | d = 1, N(f) = f | holds |
| `TauCeti.Iwasawa.charDivisor_apply_eq_rootMultiplicity_sub_one` (description: "order of vanishing … of the characteristic polynomial") | M = Λ/(T²), ζ = 1 (n = 0), φ(X) = 0, 𝔭 = (T) | left: length of Λ_(T)/(T²) = 2; right: root multiplicity of T² at 0 = 2 | holds; hypotheses at the pin: K of characteristic zero, p in the maximal ideal, ζ^(p^n) = 1, M torsion |
| same | M = Λ/(T), ζ = −1, p = 2, n = 1, φ(X) = −2 | left: (T + 2) ≠ (T), multiplicity 0; right: T has no root at −2, 0 | holds |
| `TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly` (description: "that polynomial times a power of the uniformiser and a unit") | M = Λ/(ϖT) | μ = 1, F_M = T; char = (ϖ)(T) = (ϖT) | holds; a generator is ϖ^μ·F_M up to a unit |

The rows for the untouched statements stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this README changed since `5a55bde`) §4.8, as against `main` | no other roadmap; §§4.1, 4.2, 4.6 of this README, Mathlib `Algebra.norm`, `LinearMap.det` | yes | yes | `Algebra.norm` is in Mathlib/RingTheory/Norm/Defs.lean |
| InertAnticyclotomicCMMainConjecture §4.6 (consumer, this pull request) | PadicMeasuresIwasawaAlgebras §§4.6, 4.8 | yes, at this head | yes: R is the ring of integers of a finite extension of Frac(O), hence finite free over the complete discrete valuation ring O | matches the consumer line added under Downstream consumers |

- The pull request's text, read whole (the description runs past the quoted cut): the title's 45 closed declarations equal the 45 `gap:` tokens that the changed READMEs have at the merge base and lack at the head (12, 2, 13, 1, 3, 4, 8, 2 by consumer; 8 consumer roadmaps; none added); the table of new units sums to 35 units in 16 suppliers; 24 README files and 8 Lean files are changed, as it says. For this folder: the row "PadicMeasuresIwasawaAlgebras | §4.8 | InertAnticyclotomicCMMainConjecture", the sentence on `gap:character-prime-multiplicity` (both Tau Ceti theorems exist at the pin and the consumer's §5.5 *Needs:* line names them), "no existing statement of a supplier is moved or renumbered" (0 deletions in this folder, no heading removed) and "#3403 also edits PadicMeasuresIwasawaAlgebras, without conflict with this pull request there" (trial merge: that pull request adds a §5.1a to this README; the only conflict is in SelmerIwasawaCohomology's README) all agree with the head.
- Change since `5a55bde`: none in the folder; `lake-manifest.json` unchanged. Against `main`: 37 added lines in `README.md`, no deletion, no layer or item removed or renumbered, no Lean declaration changed.
- Library at the pin, opened: `TauCeti.Iwasawa.charDivisor_apply_eq_rootMultiplicity_sub_one` (TauCeti/RingTheory/Iwasawa/RootMultiplicity.lean), `TauCeti.Iwasawa.charIdeal_eq_span_C_pow_mul_charPoly` (TauCeti/RingTheory/Iwasawa/LambdaInvariant.lean), and for C01–C03 again `TauCeti.length_quotient_span_singleton_eq_ord_norm`, `TauCeti.Iwasawa.isPseudoNull_iff_finite`, `PowerSeries.exists_pow_mul_distinguished_mul_unit`.
- Source locators: none in changed text; the seeded-sample targets lie in the unchanged README and their sources were not opened again.
- Dependency check: `depcheck: 25 roadmaps, 102 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration of `Suggested.lean`: exit 0, 106 warnings, all "declaration uses `sorry`", no error. The file is unchanged, so no signature was compared again.
- Overlaps: two other open pull requests change this folder, one adding §5.1a to the README and one a line to `metadata.toml`; both merge with this head without conflict in the folder. Another pull request adds a SmoothRepresentationsOfLocalGroups §SR.5.4 as this one does (the second to merge renumbers its addition and its citations); the description says so, and this README does not cite that section. No id this README cites is dropped by an open pull request, and this pull request drops none.
- Changes outside this folder all lie in the 23 other folders the pull request owns.

Overlap check: read PadicFunctionalAnalysis, IntegralIwasawaTheory, LocallyAnalyticDistributions; nothing shared.

Source independence: changed passages only; no passage of the folder changed since `5a55bde`, so 0 passages compared with a source text; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is the structure theory and characteristic ideals of Iwasawa modules used in main conjectures (README overview; NSW, RJW). §4.8 lets InertAnticyclotomicCMMainConjecture §4.6 state the main conjecture of Burungale–Kobayashi–Ota (2021, Theorem 6.1) over O⟦T⟧. Rests on the two READMEs.

## Not verifiable

- No text of the folder changed, and the description's statements about it cite no source: they were checked against the head, the pinned Tau Ceti and by computation, not against a text.
- The seeded-sample targets lie in text the change does not alter; their sources were not opened in this incremental re-review.

Automatic checks set aside as false positives: the report that the README presents `PowerSeries.exists_pow_mul_distinguished_mul_unit` as a declaration of this roadmap's own `Suggested.lean`; the sentence labels it "Tau Ceti", and it is a theorem of the pinned library. The other hits (TeX scripts outside code spans, admitted `example`s, `letI` binders and `[Fintype K]` in signatures) are real, lie in text this pull request does not touch except for §4.8's scripts, and are C04, N01 and N03.

## Source issues

- none

## For the human reviewers

- none
