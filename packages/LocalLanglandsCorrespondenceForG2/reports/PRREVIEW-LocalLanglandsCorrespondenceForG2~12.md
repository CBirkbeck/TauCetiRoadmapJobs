# Review of LocalLanglandsCorrespondenceForG2 (pull request #4856 at 63d529e)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`, reading the pull request's title and description against this head: accepted, with no finding, one small correction and no format note. The folder's files are byte for byte as the previous review read them, the supplier sections they cite did not change, and every sentence the description writes about this roadmap agrees with the README. The small correction: the description does not say which five supplier contracts of this roadmap become citations, nor that its other 24 stay declared. Nothing is left for a human to decide.

## C01 — The description does not say which contracts of this roadmap the pull request closes, nor that 24 stay declared

A reader of the title ("Close 159 declared supplier gaps …") who looks for this roadmap in the description finds three things: the derivation of the Steinberg vanishing in §§2.3 and 8.1, the move of the ModularityAndLanglandsExtensions §3.15 citations to EndoscopicTransferAndUnitaryTraceComparison §11.0g, and section numbers in place of the SRU labels. They do not learn what the change does to this roadmap's contracts, which the description says for every other consumer it discusses (for example "Its other 16 contracts stay declared" for GSp4NonregularModularityLifting). None of the five contract names occurs in the description.

The README at the merge base declares 29 supplier contracts and the head 24. The five that become citations: gln-generic-local-converse (now AutomorphicLFunctionsAndLocalFactorsPartII §10.8, in §§3.2–3.3 and the supplier contracts), pgsp6-similitude-twist-rule (MetaplecticAutomorphicForms §3.45a), pgsp6-steinberg-pgo6-vanishing (MetaplecticAutomorphicForms §3.45b, with the derivation the description does give), regular-real-unitarity and regular-real-isolation (AutomorphicFormsOnReductiveGroups §§2.18 and 2.21). A sentence would do, for instance: "In LocalLanglandsCorrespondenceForG2, five contracts become citations of new units: gln-generic-local-converse of AutomorphicLFunctionsAndLocalFactorsPartII §10.8, pgsp6-similitude-twist-rule and pgsp6-steinberg-pgo6-vanishing of MetaplecticAutomorphicForms §§3.45a–3.45b, regular-real-unitarity and regular-real-isolation of AutomorphicFormsOnReductiveGroups §§2.18 and 2.21; its other 24 contracts stay declared."

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (R), no small correction of its own and no format note; the one point it carried is accounted for here.

- C01 (of the review before it) — not repaired: deferred (D01)

## Verified sound

| Statement | Instances tried | Values computed | Other side | Result |
| --- | --- | --- | --- | --- |
| Description, on §§2.3 and 8.1: the Steinberg vanishing at split PGO₆ follows from part (a) of the lower-tower-parameters contract and the Steinberg parameter Sym⁶ | φ_τ any 4-dimensional parameter into SL₄(ℂ); the principal SL₂ of SO₇(ℂ) | 1 ⊕ Λ²φ_τ: dimension 1 + 6 = 7, WD-invariants of dimension ≥ 1 | Sym⁶: dimension 7, irreducible on SL₂, weights 6, 4, …, −6, invariants 0; so not isomorphic | holds; agrees with README §§2.0, 2.3, 8.1 |
| Description: "replaces main's citations of ModularityAndLanglandsExtensions §3.15 by EndoscopicTransferAndUnitaryTraceComparison §11.0g, which its supplier contracts gain, and the labels SRU.x.y by section numbers" | README at merge base against head | head: 0 citations of ModularityAndLanglandsExtensions §3.15 (the four remaining "§3.15" are this roadmap's own section); 0 labels of the shape SRU.x.y; a §11.0g entry in the contracts | supplier heading `### 11.0g Symplectic and orthogonal local classification` exists at this head | agrees |
| Supplier contracts declared (C01) | merge base; head | 29 distinct contract labels at the merge base, 24 at the head; 5 removed | description: names none of the five | description incomplete: C01 |
| MetaplecticAutomorphicForms §3.45a against its use in §§2.3, 10.x (quadratic twist of the similitude lift) | χ trivial; χ quadratic; χ = \|·\|^s | supplier: θ(σ ⊗ χ∘ν_G) ≃ θ(σ) ⊗ χ⁻¹∘ν_H; χ quadratic gives χ⁻¹ = χ; sim(z) = z², so χ∘sim is trivial on the centre | README uses θ(σ ⊗ χ∘sim) = θ(σ) ⊗ χ∘sim_H for quadratic χ only | agrees |
| `griess_conjugacy`, `spin7_not_acceptable`, `spin7_not_acceptable_weilGroup` (Lean, unchanged) | elaborated at this head | three `declaration uses sorry` warnings at lines 124, 143, 158; no error | README §§0.0, 0.7, 0.8 unchanged since `bdfdddf` | holds |

The rows of the previous review for untouched statements stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§2.3, 8.1 (as the description describes them) | MetaplecticAutomorphicForms §3.45b | yes | yes | states the vanishing under a hypothesis on the parametrization of tempered representations of Sp₆(F); README and description both say so and derive it otherwise |
| §2.3, Layer 10 | MetaplecticAutomorphicForms §3.45a | yes | yes | twist rule for split PGSO₈, split PGO₆, PGO(5,1), with the restrictions χ∘det and χ∘Nrd |
| §§3.2–3.3 | AutomorphicLFunctionsAndLocalFactorsPartII §10.8 | yes | yes | characteristic-0 p-adic F, n ≥ 1, generic irreducible π, π′; the Weil–Deligne form included |
| §§1.x, 5.x, 8.x | AutomorphicFormsOnReductiveGroups §§2.18, 2.21 | yes | yes | §2.18 the unitarity bound with C_G; §2.21 isolation and genericity for split G₂ and PGSp₆ |
| §§2.0, 6.x, 10.x | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | heading "Symplectic and orthogonal local classification" |

- The change since `bdfdddf` in the folder: 0 lines. The cited supplier folders MetaplecticAutomorphicForms, AutomorphicFormsOnReductiveGroups, AutomorphicLFunctionsAndLocalFactorsPartII, EndoscopicTransferAndUnitaryTraceComparison, ExceptionalThetaCorrespondencesForG2, ModularityAndLanglandsExtensions and SmoothRepresentationsOfLocalGroups have no changed line since `bdfdddf` either. Against the merge base the folder's change is 91 lines of `README.md`; 11 layers kept, no heading or Lean declaration added or removed.
- Pull request text: the title and the whole description read (not only the quoted part); the three passages that name this roadmap checked sentence by sentence against the word-level diff of the folder against the merge base. No sentence is contradicted; one omission (C01).
- Cross-roadmap citations resolved at this head: 5 sections (table above), each opened and read.
- Source locators: none lies in a changed passage; no target of the seeded sample is touched by the change, and their locators stand as read in the earlier reviews.
- Automatic checks: every check of the worker passes on this head. Dependency check: `depcheck: 33 roadmaps, 140 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings, no error. Against `origin/main`, nothing changes outside the roadmap folders the pull request names as its own.
- Overlaps: one other open pull request (#5417) changes this folder and merges cleanly, and the description lists it under the shared folders; no id this README cites is dropped by an open pull request or defined only by an open revision. The ids that this pull request and another both add to a supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Overlap check: read ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII and ModularityAndLanglandsExtensions; three objects are shared, each with one owner, as in the previous review: the real unitarity bound and isolation for very regular discrete series (AutomorphicFormsOnReductiveGroups §§2.18, 2.21), the generic local converse theorem for GL_n (AutomorphicLFunctionsAndLocalFactorsPartII §10.8) and Arthur's local classification (EndoscopicTransferAndUnitaryTraceComparison §11.0g), each cited here. Nothing else is shared.

Source independence: changed passages only; the diff changes no passage of the folder, so 0 passages compared with 0 sources; largest share GS, 93 of 138 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: the roadmap plans the local Langlands correspondence for G₂ of Gan–Savin (2023) with its gamma-factor characterization (Gan–Savin 2023), built on the exceptional theta correspondences of Gan–Savin (2021), Chenevier–Gan (2023), Kret–Shin (2023) and Harris–Khare–Thorne (2019); rests on the README summary and sources GS, GF, HD, CG, KS, HKT.

## Not verifiable

- Griess and SpV are recorded as uncertified; only untouched text cites them.

## Source issues

- none

## For the human reviewers

- none
