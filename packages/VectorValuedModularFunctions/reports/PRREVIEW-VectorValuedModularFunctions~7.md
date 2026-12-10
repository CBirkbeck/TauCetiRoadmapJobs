# Review of VectorValuedModularFunctions (pull request #4974 at 22c7220)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review of this same head, which had no findings; this round read the pull request's title and description against the head and found no sentence the head contradicts and no unstated change. There is one small correction (a sentence of the description that narrates the branch's history, not the change against the base) and no format note. The two questions for the human reviewers stand.

## C01 — The description says a dependency "is removed", but against the base the pull request removes nothing

The sentence "The stale ModularRepresentationCertificates dependency is removed" describes an earlier head of this branch. A reader who sets the description beside the change sees a pull request that adds a new folder (382 insertions, no deletion) and looks in vain for a supplier that was dropped. The head is consistent with the intent: `TauCetiRoadmap/VectorValuedModularFunctions/README.md` names ModularRepresentationCertificates nowhere, and its supplier table lists only QSeriesPartitionsAndMockModularForms §§8.1, 8.4a, FuchsianOrbifolds §§3.3–3.5, 4.1–4.3 and library modules, as the description's preceding sentence says. The sentence would be right as "The roadmap does not depend on ModularRepresentationCertificates", or it could be dropped.

## Previous findings

The previous report (of this same head, `22c7220`) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `compare_via_scalar_sturm` (§4.2; the description: "all-cusp Δ^m pole clearing, exact principal-subgroup width N and integer Laurent endpoints") | N=1, k=0, m=1, F=j, G=j+c and G=0; N=2, k=0, m=0; d=0 | N=1: K=12, I=1, B=1, ℓ∈[−1,0]; j vs j+c differ at ℓ=0 unless c=0, j vs 0 at ℓ=−1; `Δ(F−G)` ∈ M₁₂ (dim 2) with coefficients 0,1 zero is 0. N=2: I=6, B=0, ℓ∈[0,0], bounded weight 0 ⇒ constant, killed at ℓ=0. d=0: F=G trivially | true; signature has `hpole` over all g ∈ SL₂(ℤ), `laurentQExpansion ↑N`, endpoints in ℤ, as the description says | none |
| `bounded_unitary_weight_zero_is_invariant_constant` (§3.1; the description: "the bounded unitary constant theorem") | V=0; V=ℂ, ρ=1, F=1; one-dimensional ρ with some ρ(γ)=−1, F=c | V=0: v=0. ρ=1: v=1, fixed. Character: `c = −c` forces c=0, v=0 fixed; j excluded since unbounded at ∞ | true; boundedness is required at every `g • τ`, g ∈ SL₂(ℤ) | none |
| Description: "Suppliers are QSeriesPartitionsAndMockModularForms §§8.1/8.4a, FuchsianOrbifolds §§3.3–3.5/4.1–4.3 and native TauCeti …" | the supplier table and every *Needs:* line of the README; the sections on main | QSeries §8.1 "real-analytic modular spaces", §8.4a "Fourier expansion with general parabolic monodromy" on main; FuchsianOrbifolds §§3.3, 3.4, 3.5, 4.1, 4.2, 4.3 on main; ModularFormsPartII and Mathlib Derivative rows are marked "ownership boundary, not an input" | sentence agrees with the head | none |
| Description: "The general augmented-key theorem explicitly requires the representation-dependent fixed-gauge expansion carrier" | module docstring of `Suggested.lean` | docstring: the principal-part headline "is not statable because no native fixed-gauge cusp-coefficient carrier exists at the pins" | agrees | none |
| Description: "Optional realification and downstream computation or generator-witness uses are not prerequisite edges" | §1.4, §2.2, the closing paragraph of the README | §1.4: "realification is an optional consumer and is not an input here"; §2.2: "No reverse dependency … is introduced"; closing: generator-certificate roadmaps "are not prerequisites" | agrees | none |
| Title and "four-layer roadmap" | README headings | Layers 1–4: integral-weight specialization; semisimple shifted coordinates; weight-zero principal-part uniqueness; scalar finite-coefficient comparison | agrees | none |

The rows for the untouched statements stand as in the previous review, of `22c7220`.

No section changed, so no changed section cites another roadmap and the citation table has no row.

Overlap check: read ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates (open), ModularFormsPartII, NoncongruenceModularForms, ModularForms (main) as in the previous review; nothing changed in the folder and ownership is unchanged: value-span stability and central compatibility, the actual-nonpositive key and its injectivity, and the local integer-lift transport are this roadmap's; the exponent-dependent `P_λ` is PrincipalPartsOfVectorValuedModularForms'; carrier and cusp expansions are QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; scalar pole clearing by Δ is ModularFormsPartII §1.4 and Tau Ceti.

Dependency check output: `depcheck: 33 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 0 new (no passage changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 new; the two elaborated types were read again against §3.1 and §4.2.
- Cross-roadmap citations resolved: 2 on main (QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; FuchsianOrbifolds §§3.3–3.5, 4.1–4.3), as the description names them.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (two).
- Pull request text: title and four paragraphs of the description read against the head and the change against the base; one small correction (C01). The description's statement that hosted CI passed for this head names the head's own hash; the CI run itself was not opened. No file changed outside the folder.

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
