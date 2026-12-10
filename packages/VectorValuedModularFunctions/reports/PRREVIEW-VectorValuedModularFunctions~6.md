# Review of VectorValuedModularFunctions (pull request #4974 at 22c7220)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. This is an incremental re-review of the 12 lines changed since `056bf0c`; the previous review had no findings, and its one small correction (§4.2 now cites Mathlib's strict-width lemma for Γ(N) instead of asking for the identification) and its one format note (the module docstring) are both repaired correctly. There are no new findings, small corrections or format notes. The two questions for the human reviewers from the previous review stand.

## Previous findings

The previous report (of `056bf0c`) had no findings R01, …; its two non-blocking remarks are accounted for here.

- C01 — repaired: "Here w∞=N by `CongruenceSubgroup.strictWidthInfty_Gamma` in `Mathlib/NumberTheory/ModularForms/Cusps.lean`, for the image of Γ(N) in GL₂(ℝ) used by Sturm"; the lemma also stands in the *Needs:* line of §4.2.
- N01 — repaired: "this file is not the roadmap"; "not statable because no native fixed-gauge cusp-coefficient carrier exists at the pins"; "The hweight hypothesis is kept to match §4.1's nonnegative clearing-weight convention; it is redundant for truth".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2, `w∞ = N` by the Mathlib lemma, "for the image of Γ(N) in GL₂(ℝ) used by Sturm" | N=1, 2, 3; the coercion against Sturm's subgroup | Lemma: `strictWidthInfty (Gamma N : Subgroup (GL (Fin 2) ℝ)) = N`; coercion is `Γ.map (mapGL ℝ)`, the subgroup in `sturm_bound_finiteIndex_SL2Z`; N=1: width 1 (T∈SL₂(ℤ)); N=2: T²∈Γ(2), T∉Γ(2) | true; same subgroup on both sides | none |
| §4.2 bound B and `compare_via_scalar_sturm` (statement untouched; cited by the changed text) | k=0, m=0; k=−12, m=1, N=1 | Sturm hypothesis `(k·index).toNat/12 < order` at `strictWidthInfty`; k=0,m=0: B=0, ℓ∈[0,0]; k=−12,m=1,N=1: K=0, B=0, ℓ∈[−1,−1] | README bound equals the supplier's | none |
| Docstring: `hweight` "redundant for truth" | k=−13, m=1 (K=−1); k=−24, m=1, N=2 (K=−12) | K<0: `Δ^m(F_j−G_j)` is holomorphic, Γ(N)-invariant of weight K, bounded at all cusps by `hpole`, hence 0; Δ has no zero, so F=G without `hcoeff` | sentence true | none |
| Docstring: principal-part headline not statable, carrier from QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | search of the pins and of that roadmap on main | §8.1 (real-analytic modular spaces) and §8.4a (Fourier expansion with general parabolic monodromy) exist on main; no vector-valued cusp-coefficient carrier at the pins | sentence true | none |

The rows for the untouched statements stand as in the previous review, of `056bf0c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `Suggested.lean` module docstring (changed sentence) | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | vector-valued spaces and shifted expansions with general parabolic monodromy; the changed lines of §4.2 cite no other roadmap |

Overlap check: read ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates (open), ModularFormsPartII, NoncongruenceModularForms, ModularForms (main) as in the previous review; the change adds no object and no layer, and ownership is unchanged: value-span stability and central compatibility for finite-index Γ, the actual-nonpositive key and its injectivity, and the local integer-lift transport are this roadmap's; the exponent-dependent `P_λ` is PrincipalPartsOfVectorValuedModularForms'; carrier and cusp expansions are QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; scalar pole clearing by Δ is ModularFormsPartII §1.4 and Tau Ceti.

Dependency check output: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 0 new (the changed passages carry no source locator; the seeded sample falls in them only at §4.2, whose changed citations are library declarations).
- Library declarations opened at the pin: 3 (`CongruenceSubgroup.strictWidthInfty_Gamma` in `Mathlib/NumberTheory/ModularForms/Cusps.lean`; the coercion `Subgroup SL(2, ℤ) → Subgroup (GL (Fin 2) ℝ)` in `Mathlib/NumberTheory/ModularForms/ArithmeticSubgroups.lean`; `ModularForm.sturm_bound_finiteIndex_SL2Z` in `TauCeti/NumberTheory/ModularForms/SturmBound.lean`).
- Cross-roadmap citations resolved: 1 on main (QSeriesPartitionsAndMockModularForms §§8.1, 8.4a).
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (two); the diff changes docstring text only, so both elaborated types are those compared with §3.1 and §4.2 in the previous review.
- Pull request text: title and description read against this head; no sentence is contradicted, and the change since `056bf0c` (a library citation and docstring wording) alters nothing they describe. No file changed outside the folder.

Source independence: changed passages only; 3 passages compared (the §4.2 paragraph, its *Needs:* line, the docstring sentences), which cite library declarations and no source, none shared; largest share Knopp–Mason, about 13 of 26 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again (previous result: independent). Diamond–Shurman and Calegari–Dimitrov–Tang were not read.

Research link: §3.2 and the key of §2.2 give the uniqueness side of the principal-part theory of Gannon (2013, §3.2, Theorem 3.2); §2.1 specialises the expansions of Knopp–Mason (2009, Theorem 2.2); the forms are those of Calegari–Dimitrov–Tang (2025) in ModularFormsPartII §7. Rests on the README's references and the two texts read.

## Not verifiable

- Calegari–Dimitrov–Tang, Definition 7.3.1 and Remark 7.3.2 (pp.688–689): paywalled journal article, not fetched; cited only for the convention of the narrower specialization on main, and no target here rests on it.
- Diamond–Shurman §§1.2, 2.4: a Springer book with no open copy; cited only as the source the native weak-form supplier names.

## Source issues

- none

## For the human reviewers

- Not tested: Calegari–Dimitrov–Tang (JAMS 2025) and Diamond–Shurman were not read; wording and locators were not compared with them. Neither has the largest share of locators.
- Scope: §1.4 and §2.2 of `TauCetiRoadmap/VectorValuedModularFunctions/README.md` are written for "certificate" consumers (open roadmaps by the same author on certified computation); whether that family is mathematics the project plans or computation is for you to place.
