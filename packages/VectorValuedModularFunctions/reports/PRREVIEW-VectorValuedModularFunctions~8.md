# Review of VectorValuedModularFunctions (pull request #4974 at 22c7220)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review of this head, which had no findings; this round read the pull request's title and description as they now stand against the head and the change against the base, and found no sentence the head contradicts and no unstated change. There are no small corrections and no format notes; the previous small correction (the sentence saying a dependency "is removed") is repaired. The two questions for the human reviewers stand.

## Previous findings

The previous report (of this same head, `22c7220`) had no findings. Its one small correction:

- C01 — repaired: the description now reads "The roadmap does not depend on ModularRepresentationCertificates", which the head bears out (`TauCetiRoadmap/VectorValuedModularFunctions/README.md` names that roadmap nowhere).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `compare_via_scalar_sturm` (§4.2; description: "all-cusp Δ^m pole clearing, exact principal-subgroup width N and integer Laurent endpoints") | N=1,k=0,m=1; N=2,k=0,m=0; N=2,k=2,m=0; d=0 | N=1: K=12, index 1, B=1, ℓ∈[−1,0]; Δ(F−G)∈M₁₂ with coefficients 0,1 zero is 0. N=2: index 6; k=0: B=0, ℓ∈[0,0], constants; k=2: B=1, valence 2·6/12=1 in q₂. d=0 trivial | true; `hpole` over all g, `laurentQExpansion ↑N`, integer endpoints, as the description says | none |
| `bounded_unitary_weight_zero_is_invariant_constant` (§3.1; description: "the bounded unitary constant theorem") | V=0; ρ=1, F=1; character with ρ(γ)=−1, F=c | V=0: v=0. ρ=1: v=1 fixed. Character: c=−c gives c=0; j excluded (unbounded at ∞) | true; boundedness at every `g • τ` | none |
| Description: "Suppliers are QSeriesPartitionsAndMockModularForms §§8.1/8.4a, FuchsianOrbifolds §§3.3–3.5/4.1–4.3 and native TauCeti WeakForm/Laurent/Sturm/finite-group unitarization" | supplier table, every *Needs:* line, the sections on main, the pin | QSeries §8.1, §8.4a headings on main; FuchsianOrbifolds §§3.3, 3.4, 3.5, 4.1, 4.2, 4.3 on main; `sturm_bound_finiteIndex_SL2Z` and `exists_isUnitary_congr_of_finite` in pinned Tau Ceti | agrees with the head | none |
| Description: "The general augmented-key theorem explicitly requires the representation-dependent fixed-gauge expansion carrier" | module docstring of `Suggested.lean` | docstring: the principal-part headline "is not statable because no native fixed-gauge cusp-coefficient carrier exists at the pins" | agrees | none |
| Description: "Optional realification and downstream computation or generator-witness uses are not prerequisite edges" | §1.4, closing paragraphs of the README | §1.4: "realification is an optional consumer and is not an input here"; closing text: such uses "are not prerequisites" | agrees | none |
| Description: "Adds VectorValuedModularFunctions, a four-layer roadmap"; "Current-head hosted CI passed for `22c7220…`" | change against the base; the linked run | folder not on the base, 382 insertions, 0 deletions, Layers 1–4, 2 Lean declarations; run 48457791346: completed, success, head `22c7220…` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `22c7220`.

No section changed, so no changed section cites another roadmap and the citation table has no row.

Overlap check: read ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates (open), ModularFormsPartII, NoncongruenceModularForms, ModularForms (main) as in the previous review; the folder and the overlap report are unchanged, so ownership is unchanged: value-span stability, central compatibility, the actual-nonpositive key and the integer-lift transport are this roadmap's; the exponent-dependent principal part is PrincipalPartsOfVectorValuedModularForms'; carrier and cusp expansions are QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; scalar pole clearing is ModularFormsPartII §1.4 and Tau Ceti.

Dependency check output: `depcheck: 31 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 0 new (no passage changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 2 (`sturm_bound_finiteIndex_SL2Z` in `TauCeti/NumberTheory/ModularForms/SturmBound.lean`; `exists_isUnitary_congr_of_finite` in `TauCeti/RepresentationTheory/Compact/Finite.lean`).
- Cross-roadmap citations resolved: 8 section headings on main (QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; FuchsianOrbifolds §§3.3–3.5, 4.1–4.3).
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (two).
- Pull request text: title and four paragraphs of the description read against the head and the change against the base; nothing to correct. No file changed outside the folder.

Source independence: changed passages only; 0 passages compared, since the folder did not change; largest share Knopp–Mason, about 13 of 26 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again (previous result: independent). Diamond–Shurman and Calegari–Dimitrov–Tang were not read.

Research link: §3.2 and the key of §2.2 give the uniqueness side of the principal-part theory of Gannon (2013, §3.2, Theorem 3.2); §2.1 specialises the expansions of Knopp–Mason (2009, Theorem 2.2); the forms are those of Calegari–Dimitrov–Tang (2025) in ModularFormsPartII §7. Rests on the README's references and the two texts read.

## Not verifiable

- Calegari–Dimitrov–Tang, Definition 7.3.1 and Remark 7.3.2 (pp.688–689): paywalled journal article, not fetched; cited only for the convention of the narrower specialization on main, and no target here rests on it.
- Diamond–Shurman §§1.2, 2.4: a Springer book with no open copy; cited only as the source the native weak-form supplier names.

## Source issues

- none

## For the human reviewers

- Not tested: Calegari–Dimitrov–Tang (JAMS 2025) and Diamond–Shurman were not read; wording and locators were not compared with them. Neither has the largest share of locators.
- Scope: §1.4 and §2.2 of `TauCetiRoadmap/VectorValuedModularFunctions/README.md` are written for "certificate" consumers (open roadmaps by the same author on certified computation); whether that family is mathematics the project plans or computation is for you to place.
