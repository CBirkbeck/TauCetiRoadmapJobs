# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The six changed lines replace citations of EllipticCurves Layer 3 by the sections this pull request gives that layer: §3.3 (the ordinary/supersingular dichotomy) in §§2.17–2.21 and §3.2 (the Frobenius trace and its values 1, −1, 0 at a split node, a nonsplit node and a cusp) in the scope paragraph. Both sections exist at this head, are unchanged since the head last reviewed, and state what is used; the five F₂ models and the three singular cubics over F₅ were recomputed against them and against Schröer, Proposition 3.3. There is no finding; one small correction and two format notes, all on text the change leaves as it was, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: the opening summary (README line 6) says the roadmap is built "following" Schröer's paper

The first paragraph of the summary says the roadmap classifies one family of rational elliptic surfaces over F₂ "following Schröer's paper *There is no Enriques surface over the integers*". A roadmap's organisation comes from what its final targets need, and it does not say that it follows a source; read literally, the sentence tells a reader that the plan is the paper's. The sentence would read correctly as "…to classify one explicit family of rational elliptic surfaces over F₂, the family on which Schröer's proof that there is no Enriques surface over the integers rests." This is for a separate pull request: the change does not touch the sentence.

## N01 — Untouched text: the *Needs:* lines of §§2.17–2.21 (README lines 4101, 4119, 4137, 4155, 4173) still cite all of EllipticCurves Layer 3

The statements of §§2.17–2.21 now name EllipticCurves §3.3, and the point count they use is §3.2, but their *Needs:* lines still name "EllipticCurves Layer 3". That is correct, since the layer contains both; citing "EllipticCurves §§3.2–3.3" would let these five targets start without the Hasse bound, the zeta function and the `𝔽_(p²)` material of §§3.4–3.6.

## N02 — Untouched text: §2.3 (README line 3714) writes "EllipticCurves Layer4", without a space

The change corrects the same slip ("Layer3") in §§2.17–2.21 and leaves this one. The reduction-symbol type that §2.3 imports is in EllipticCurves §4.4 (Tate's algorithm), so the line could cite "EllipticCurves §4.4".

## Verified sound

Earlier findings: the previous review of this folder (at 233ef48) was an acceptance with no finding; its one small correction and two format notes are on untouched text, stand as they were, and are repeated above. The folder has not changed since that head; EllipticCurves has (four *Needs:* lines of §§3.4, 3.5 and Layer 4.5 only), and §§3.2 and 3.3 are word for word as then.

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.17: E1 = `F2Model` 0 = `⟨0,1,1,0,1⟩`, `y²+y=x³+x²+1` | `x = 0, 1` over F₂; `y²+y = 0` for both `y` | RHS 1, 1: no affine point; count 1; trace `3 − 1 = 2`; `2 ∣ 2` supersingular; `a₁ = 0` | Pass; Schröer Prop. 3.3: supersingular, `j = 0` |
| §2.18: E2 = `F2Model` 1 = `⟨1,1,0,1,0⟩`, `y²+xy=x³+x²+x` | `x = 0`: `y² = 0`; `x = 1`: `y²+y = 1` | 1 affine point; count 2; trace 1, odd: ordinary | Pass; source: ordinary, `j = 1` |
| §2.19: E3 = `F2Model` 2 = `⟨0,0,1,0,0⟩`, `y²+y=x³` | `x = 0`: two `y`; `x = 1`: none | count 3; trace 0; supersingular | Pass |
| §2.20: E4 = `F2Model` 3 = `⟨1,0,0,1,0⟩`, `y²+xy=x³+x` | `x = 0`: `y = 0`; `x = 1`: `y²+y = 0`, two `y` | count 4; trace −1; ordinary | Pass |
| §2.21: E5 = `F2Model` 4 = `⟨0,1,1,0,0⟩`, `y²+y=x³+x²` | `x = 0, 1`: RHS 0, two `y` each | count 5; trace −2; `2 ∣ −2` supersingular | Pass |
| Changed citation in §§2.17–2.21: EllipticCurves §3.3 | trace criterion `p ∣ a_q` against the source's table | supersingular exactly for traces 2, 0, −2 (E1, E3, E5); source table agrees; §3.3's Check (`y²+y=x³+x`, trace −2 ≠ 0) agrees with "j=0 alone is not the definition" | Pass |
| Changed citation in the scope paragraph: EllipticCurves §3.2, values 1, −1, 0 | `y²=x³+x²`, `y²=x³+2x²`, `y²=x³` over F₅ (squares 0, 1, 4) | affine counts 4, 6, 5; projective 5, 7, 6; `6 − count` = 1, −1, 0; nonsingular-only count would give 2, 0, 1 | Pass |
| Headline `genusOne_F2_classification` with `F2Model` (unchanged) | the five tuples against Schröer Prop. 3.3 | each tuple is its row's equation; counts 1–5 pairwise distinct, so `∃!` is consistent | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.17 (statement) | EllipticCurves §3.3 | yes, at this head (this pull request sections Layer 3; on `main` the layer has no sections) | yes | supersingularity over `K̄`, the trace criterion over a finite field |
| 2.17 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.18 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17 |
| 2.18 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.19 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17 |
| 2.19 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.20 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17 |
| 2.20 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| 2.21 (statement) | EllipticCurves §3.3 | yes, at this head | yes | as for 2.17 |
| 2.21 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| scope paragraph | EllipticCurves §3.2 | yes, at this head | yes | the values 1, −1, 0 at split multiplicative, nonsplit multiplicative and additive reduction, with the F₅ Check |

- Source locators checked against the text: 1. Schröer, Proposition 3.3, printed p. 11 (schroer lines 487–494; the running head "12" opens the next page): the five equations, their orders and their labels. None of the 15 seeded targets lies in the changed or affected passages; the README flags no locator as unverified.
- Library declarations opened at the pin: `WeierstrassCurve.pointCount`, `frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean`); `frobeniusTrace_eq_zero_of_c₄_eq_zero` (`Δ = 0`, `c₄ = 0`), `frobeniusTrace_eq_one_of_splits` (`Δ = 0`, `c₄ ≠ 0`, node polynomial splits), `frobeniusTrace_eq_neg_one_of_not_splits` (`Δ = 0`, not split) (`…/SingularPointCount.lean`); `nodePolynomial` (`…/NodePolynomial.lean`); `IsSupersingular`, `IsOrdinary` (`…/Supersingular.lean`); `isSupersingular_iff_dvd_frobeniusTrace` (`…/Isogeny/Frobenius/Supersingular.lean`).
- Cross-roadmap citations resolved: the 11 rows above. Every other EllipticCurves citation in the README names Layer 1, 3 or 4, all kept at this head.
- Dependency check: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/Suggested.lean`: five `declaration uses sorry` warnings (lines 43, 53, 67, 83, 95), nothing else. The file is unchanged since the merge base; the six elaborated signatures show no dropped binder.
- Automatic checks: all passed. The one note, a bare `import Mathlib`, is about form and is not raised.
- Record: 7 layers at the merge base, 7 at the head, with their titles; no heading, item, Check or declaration removed. The pull request changes only README files, all in folders it owns.
- Overlap facts and the pull request's text: #5417 changes only `metadata.toml` in this folder and in EllipticCurves and merges cleanly with this head (trial merge); it drops no id cited here. The description's sentence that citations naming a single section's object now name that section covers this folder's change, and its entry "EllipticCurves: 3 → 6" matches §§3.1–3.6 at the head.

Overlap check: read FunctionFieldArithmeticPartII, EllipticSurfacesAndUniruledness, SchemeAndStackFoundations; nothing shared with the changed passages. The Frobenius trace, its singular values and the supersingular dichotomy are owned by EllipticCurves §§3.2–3.3 and Tau Ceti and are cited here.

Source independence: changed passages only; 6 changed lines compared with 1 source (Schröer, Proposition 3.3), none shared (the changed words are section ids); largest share of the README's locators schroer; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap supplies the genus-one fibration theory and the classification over F₂ used in Schröer, *There is no Enriques surface over the integers* (arXiv:2004.07025v3, 2020); §§2.17–2.21 are that paper's Proposition 3.3. Rests on the README's summary and the source read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
