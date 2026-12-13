# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The six lines replace citations of EllipticCurves Layer 3 by the sections this pull request gives that layer: §3.3 (the ordinary/supersingular dichotomy) in §§2.17–2.21, and §3.2 (the Frobenius trace and its values 1, −1, 0 at a split node, a nonsplit node and a cusp) in the scope paragraph. Both sections exist at this head and state what is used, and the five F₂ models, their point counts, discriminants, traces and supersingularity, and the traces of the singular cubics, were recomputed against them and against Schröer, Proposition 3.3. There is no finding; one small correction and two format notes, all on text the change leaves as it was, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: the opening summary says the roadmap is built "following" Schröer's paper

The first paragraph of the summary (README line 6) says the roadmap classifies one family of rational elliptic surfaces over F₂ "following Schröer's paper *There is no Enriques surface over the integers*". A roadmap's organisation is meant to come from what its final targets need, and it does not say that it follows a source; read literally, the sentence tells a reader that the plan is the paper's. The layers can still cite the paper as often as they do. The sentence would read correctly as "…to classify one explicit family of rational elliptic surfaces over F₂, the family on which Schröer's proof that there is no Enriques surface over the integers rests." This is for a separate pull request: this change does not touch the sentence.

## N01 — Untouched text: the *Needs:* lines of §§2.17–2.21 still cite all of EllipticCurves Layer 3

The statements of §§2.17–2.21 now name EllipticCurves §3.3, and the point count they use is §3.2, but their *Needs:* lines (README lines 4101, 4119, 4137, 4155, 4173) still name "EllipticCurves Layer 3". That is correct, but citing "EllipticCurves §§3.2–3.3" would let these five targets start without the Hasse bound, the zeta function and the `𝔽_(p²)` material of §§3.4–3.6.

## N02 — Untouched text: §2.3 (README line 3714) writes "EllipticCurves Layer4", without a space

This change corrects the same slip ("Layer3") in §§2.17–2.21 but leaves the one in §2.3. The reduction-symbol type that §2.3 imports is in EllipticCurves §4.4 (Tate's algorithm), so the line could cite "EllipticCurves §4.4".

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.17: E1 = `F2Model` 0, `y²+y=x³+x²+1` | `x = 0, 1` over F₂; `y² + y = 0` for both `y` | RHS 1, 1: no affine point, count 1; `Δ = a₃⁴ = 1`; trace `3 − 1 = 2`; `2 ∣ 2` supersingular; `a₁ = 0` so `j = 0` | Pass; Schröer Prop. 3.3: supersingular, `j = 0` |
| §2.18: E2 = `F2Model` 1, `y²+xy=x³+x²+x` | `x = 0`: `y² = 0`; `x = 1`: `y²+y = 1` | 1 affine point, count 2; `Δ = a₁⁴a₄² = 1`; trace 1, odd, ordinary; `j = 1/Δ = 1` | Pass; source: ordinary, `j = 1` |
| §2.19: E3 = `F2Model` 2, `y²+y=x³` | `x = 0`: two `y`; `x = 1`: none | count 3; `Δ = 1`; trace 0; supersingular; `j = 0` | Pass |
| §2.20: E4 = `F2Model` 3, `y²+xy=x³+x` | `x = 0`: `y = 0`; `x = 1`: `y²+y = 0`, two `y` | count 4; `Δ = 1`; trace −1; ordinary; `j = 1` | Pass |
| §2.21: E5 = `F2Model` 4, `y²+y=x³+x²` | `x = 0, 1`: RHS 0, two `y` each | count 5; `Δ = 1`; trace −2; `2 ∣ −2` supersingular; `j = 0` | Pass |
| Changed citation in §§2.17–2.21: EllipticCurves §3.3 | trace criterion `p ∣ a_q` against `a₁ = 0` (that is `j = 0` in characteristic 2) | both give supersingular exactly for E1, E3, E5; Schröer's table agrees; §3.3's own Check (`y²+y=x³+x`, trace −2) agrees | Pass |
| Changed citation in the scope paragraph: EllipticCurves §3.2, values 1, −1, 0 | `y²=x³+x²`, `y²=x³+2x²`, `y²=x³` over F₅ | point counts 5, 7, 6; `6 − count` = 1, −1, 0; Tau Ceti hypotheses: `Δ = 0` with `c₄ ≠ 0` and splitting, with no splitting, with `c₄ = 0` | Pass |
| Headline `genusOne_F2_classification` with `F2Model` (unchanged) | the five tuples `⟨a₁,a₂,a₃,a₄,a₆⟩` against Schröer Prop. 3.3 | each tuple is its row's equation; counts 1–5 pairwise distinct, so the five models are pairwise non-isomorphic and `∃!` is consistent | Pass |
| Other headlines (unchanged) | `genusOne_finiteField_hasPoint` at `q = 2`; Ferrand with `Z = ∅` | Hasse: `#X(F₂) ≥ 3 − 2√2 ≈ 0.17`, so ≥ 1; empty pinch gives `P = Y ⊔ Z′`, `a`, `b` the inclusions | Pass; elaborated, signatures as at the merge base |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.17 (statement) | EllipticCurves §3.3 | yes, at this head (this pull request sections EllipticCurves Layer 3; on `main` and at #5417 the layer has no sections) | yes | supersingularity over `K̄`, the trace criterion over a finite field, the prime tied to the characteristic |
| 2.17 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.18 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17: the dichotomy and the trace criterion over F₂ |
| 2.18 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.19 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17: the dichotomy and the trace criterion over F₂ |
| 2.19 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.20 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17: the dichotomy and the trace criterion over F₂ |
| 2.20 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.21 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17: the dichotomy and the trace criterion over F₂ |
| 2.21 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| scope paragraph | EllipticCurves §3.2 | yes, at this head | yes | the values 1, −1, 0 at split, nonsplit multiplicative and additive reduction, with the F₅ Check |

- Source locators checked against the text: 1. Schröer, Proposition 3.3, printed p. 11 (schroer lines 487–494): the five equations, their orders and their labels. None of the 15 seeded targets lies in the changed or affected passages; the README flags no locator as unverified.
- Library declarations opened at the pin: `WeierstrassCurve.pointCount` and `frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean`, lines 73, 101); `frobeniusTrace_eq_zero_of_c₄_eq_zero`, `frobeniusTrace_eq_one_of_splits`, `frobeniusTrace_eq_neg_one_of_not_splits` (`…/SingularPointCount.lean`, lines 230, 244, 263); `WeierstrassCurve.nodePolynomial` (`…/NodePolynomial.lean`, line 54); `IsSupersingular`, `IsOrdinary` (`…/Supersingular.lean`, lines 90, 95); `isSupersingular_iff_dvd_frobeniusTrace` (`…/Isogeny/Frobenius/Supersingular.lean`, line 150).
- Cross-roadmap citations resolved: 11 rows above. Every other EllipticCurves citation in the README names Layer 1, 3 or 4, all kept at this head. IntegralLattices is cited by Layers 0–1 only and is not affected by this pull request's change to its Layer B.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/Suggested.lean`: exit 0, five `declaration uses sorry` warnings (lines 43, 53, 67, 83, 95), nothing else. The file is unchanged since the merge base; the six elaborated signatures show no dropped binder.
- Automatic checks: all passed. The one note, a bare `import Mathlib`, is about form and is not raised.
- Record: 7 layers at the merge base, all kept with their titles; no heading, item, Check or declaration removed. The pull request changes 87 READMEs, all in folders it owns, and nothing outside them.
- Overlap facts: #5417 also changes this roadmap and merges cleanly with this head. It leaves EllipticCurves Layer 3 without sections and drops no id cited here; no id cited here is defined only by another revision. The previous review of this folder (another pull request, at 82a4d3a) was an acceptance with no open finding.

Overlap check: read FunctionFieldArithmeticPartII, EllipticSurfacesAndUniruledness, SchemeAndStackFoundations; nothing shared with the changed passages. The Frobenius trace, its singular values and the supersingular dichotomy are owned by EllipticCurves §§3.2–3.3 and Tau Ceti and are cited here. EllipticSurfacesAndUniruledness consumes this roadmap's §§2.1, 4.0, 4.1, 4.16 and 6.1, one way.

Source independence: changed passages only; 6 changed lines compared with 1 source (Schröer, Proposition 3.3), none shared (the changed words are section ids); largest share of the README's locators schroer, 105 of 160 cited source paragraphs; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap supplies the genus-one fibration theory and the classification over F₂ used in Schröer, *There is no Enriques surface over the integers* (arXiv:2004.07025v3, 2020); §§2.17–2.22 are that paper's Proposition 3.3. Rests on the README's summary and the source read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
