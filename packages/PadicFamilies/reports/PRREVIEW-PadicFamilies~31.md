# Review of PadicFamilies (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `61d121e`. The one small correction of the previous review is repaired: the closing line of §1.7a now names the three Tau Ceti declarations of the split case, and each exists at the pin with the meaning the line gives it. The other two changed lines rewrite supplier citations by the ids the suppliers' headings carry (`ModularForms` §8.2 for its former Layer 8G, `AlgebraicModularFormsAndSerreWeights` Layer 5 for R15.5); both resolve to the same sections as before. There is no finding, so the change is accepted, with no small correction and one format note; nothing is left for the human reviewers beyond one line recording that their decision was applied.

## N01 — The same section of ModularForms is cited under two labels

The Dependencies paragraph of Layer 0 (line 975) now cites "`ModularForms`, Layer 4 and §8.2", while the closing lines of §§0.14 and 0.16 (lines 913, 943), the scope paragraph (line 2964) and the supplier contract (line 3042) still say "Layer 8G". Both resolve (ModularForms lists Layer 8G as the former label of its §8.2), so nothing is wrong; using §8.2 throughout would spare a reader the lookup.

## Previous findings

- C01 — repaired: the closing line of §1.7a now ends "Tau Ceti `Subalgebra.supportedIdeal`, `Subalgebra.relCongruenceSubmodule` and `Subalgebra.eq_top_of_separatesPoints` for the split case."

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.7a closing line: `Subalgebra.supportedIdeal` is `𝔠_{ξ_𝒴}` of the split case | `A = {(a,b) ∈ O² : a ≡ b mod ϖⁿ}`, `𝒴 = {1}`; `𝒴 = ∅` | library carrier `{f : ∀ i ∉ s, f i = 0}` gives `ϖⁿO × 0`; §1.7a gives `𝔠_ξ = ϖⁿO × 0`; `∅`: `⊥` (`supportedIdeal_empty`) and `𝔠_0 = 0` | agrees | none |
| §1.7a closing line: `Subalgebra.relCongruenceSubmodule A A 𝒴` is the denominator of the raw-annihilator form | same `A`, `𝒴 = {1}` | library: `A[supportedIdeal 𝒴ᶜ] ⊔ A[supportedIdeal 𝒴] = (ϖⁿO×0) + (0×ϖⁿO) = ϖⁿO²`; §1.7a: `𝔠_ξ ⊕ 𝔠_{1−ξ} = ϖⁿO²`, quotient `O/ϖⁿ` | agrees | none |
| §1.7a closing line: `Subalgebra.eq_top_of_separatesPoints` gives `A[1/ϖ] = Frac(O)^𝒳` | two points, `K = Frac(O)` | library: a subalgebra of `ι → K`, `ι` finite, `K` a field, separating points is `⊤`; §1.7a: the `K`-span of `A_n` contains `(ϖⁿ,0)/ϖⁿ = (1,0)`, so is `K²` | agrees | none |
| Layer 0 Dependencies: `ModularForms` §8.2 for the former Layer 8G | the two labels | ModularForms' table of former labels: "Layer 8G, Galois stability, character field, rationality → §8.2"; §8.2 descends the finite newspace Hecke algebra to `ℚ(χ)` and `ℚ` | same section | N01 |
| §1.8a *Needs*: `AlgebraicModularFormsAndSerreWeights` Layer 5 for the former R15.5 | the two labels | supplier: "identifiers R15.1–R15.5 for Layers 1–5"; Layer 5 is "Deligne–Serre eigenvalue lifting" | same layer | none |
| Description, the clause on §1.7a | description against §1.7a | description: any commutative algebra finite and free over a DVR, any idempotent of the generic fibre; section: the same | agrees | none |

The rows of the previous review, of `61d121e`, stand for every untouched statement.

Supplier citations of the changed passages (the Dependencies paragraph of Layer 0, line 975; the *Needs* line of §1.8a, line 1210), each resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | IntegralIwasawaTheory §9.0 | yes, "9.0 Rational ordinary towers and their specialization maps" | yes: ordinary towers, `rationalOrdinaryControl`, the ordinary Eisenstein family | |
| Layer 0 Dependencies | IntegralIwasawaTheory §§5.0, 6.3 | yes, "5.0 The canonical Kubota–Leopoldt object", "6.3 Deligne–Ribet and Kubota–Leopoldt on the same arithmetic action" | yes: `kubotaLeopoldt_interpolation` and the arithmetic normalisation | roadmap name now explicit |
| Layer 0 Dependencies | ModularForms Layer 4, §8.2 | yes, "Layer 4: primitive associates", "8.2 Galois stability and rational Hecke algebras" | yes: newform eigenproperties; the rational newspace Hecke algebra | §8.2 is the former Layer 8G |
| Layer 0 Dependencies | ModularCurvesPartII §§3–5, 7, 13–17 | yes, Layers 3, 4, 5, 7, 13–17 | yes: integral level stacks, cusps, coarse curves, Hodge sections, Jacobians, cohomology, change of level | unchanged text |
| Layer 0 Dependencies | PadicMeasuresIwasawaAlgebras §§1, 5.2 | yes, Layer 1, "5.2 Compact inverse systems and topological Nakayama" | yes | unchanged text |
| Layer 0 Dependencies | DirichletPadicLFunctions §§1.6, 5.4–5.9 | yes, 1.6 and 5.4–5.9 | yes: full-character Eisenstein constants and interpolation | unchanged text |
| 1.8a | SerreWeightAndLevelOptimisation §§2.13, 3.1, 3.5–3.7, Layer 4 | yes, all six headings | yes: descent to the Serre level, ordinary local form, companion and weight results | unchanged text |
| 1.8a | AlgebraicModularFormsAndSerreWeights Layer 5 | yes, "Layer 5: Deligne–Serre eigenvalue lifting" | yes | the former R15.5 |
| 1.8a | ModularForms Layer 4 | yes | yes | unchanged text |

- Library declarations opened at the pin: 3, all Tau Ceti: `Subalgebra.supportedIdeal` and `Subalgebra.eq_top_of_separatesPoints` (TauCeti/Algebra/Algebra/Subalgebra/Pi.lean), `Subalgebra.relCongruenceSubmodule` (TauCeti/RingTheory/CongruenceModule/RelativeLength.lean).
- Cross-roadmap citations resolved: 9 (the table above), each at this head.
- Source locators: the changed lines add or change none; the seeded sample does not fall in the changed passages (no sampled section cites §1.7a or the two rewritten citation lines) and was not re-read.
- Record: against the merge base the folder still changes by 29 lines (28 insertions, 1 deletion): §1.7a and one clause of the scope paragraph. No layer or heading is removed or renamed; `Suggested.lean` is unchanged. The two citation rewrites are main's own text, taken in by the merge.
- Outside the folder the pull request changes only roadmap folders that are its own; nothing under `.github` or `Completed` differs from main in the pull request's diff.
- Automatic checks: all passed, none set aside. Dependency check output: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Elaboration: `lake env lean TauCetiRoadmap/PadicFamilies/Suggested.lean` gives three `declaration uses sorry` warnings (lines 58, 94, 120) and nothing else; no `set_option`, no sorried data.
- Other open pull requests that change this roadmap: two merge cleanly with this head; the third conflicts only in another folder (KatoEulerSystems). The two ids that this pull request and another both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this folder; the second to merge renumbers its addition and its citations.

Overlap check: read LengthBoundsInPadicFamilies and CongruenceModulesOfThetaLifts (this pull request), ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations and OrdinaryAutomorphicFormsAndModularityLifting (main), as in the previous review; the change adds no object. Shared object, unchanged: LengthBoundsInPadicFamilies §1.7a owns the module form along a central idempotent and names PadicFamilies §1.7a as owner of the published algebra case.

Source independence: 3 passages compared with 0 sources (changed passages only): the three changed lines are citation lines naming sections and declarations, with no source wording to compare; largest share of the changed passages' locators: none; the arrangement was not compared, as no layer is added, removed or reordered.

Research link: §1.7a is the module of congruences of Hida (1986), the finite-level object that his Λ-adic congruence modules (§1.10) interpolate; the roadmap's headlines are Hida's control theorem and the family p-adic L-functions of Emerton–Pollack–Weston (2006) and Bellaïche (2012). Rests on the README's summary and references and on hida pp. 232 and 254.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Your decision that published theorems live in the general roadmaps was applied: LengthBoundsInPadicFamilies §1.7a keeps its module form and names PadicFamilies §1.7a for the published algebra case, which §1.7a (README lines 1143–1168) does state.
