# Review of EllipticCurveModularityTotallyReal (pull request #5277 at a873d03)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `9d22877`: accepted, with no finding, no small correction and no format note. The one finding of the previous review is repaired: §2.2 (b) now twists the witness by the inverse square root of `ε₅ det r′`, and the determinant was recomputed to be `ε₅⁻¹`. The two format notes are applied as well (the classical weight-two member in §2.4; Wiles' §1.4 at pp.544–545, read at the printed pages). Three questions are left to the humans who approve, as before.

## Previous findings

- R01 — repaired: "twisting `r′` by the inverse of its square root, as Kisin twists his witness in the proof of Theorem (3.5.5), gives `det r′ = ε₅⁻¹`" (§2.2, lines 636–638); `det(r′ ⊗ η^{−1/2}) = η⁻¹ det r′ = ε₅⁻¹`.
- N01 — repaired: "Let `π₂` be the cuspidal representation of a classical specialisation of parallel weight two" (§2.4, lines 821–822).
- N02 — repaired: "§1.4, pp.544–545" in §2.4 (line 839) and in the References (line 1674); §1.4 opens under the running head 544 and its definition ends on the page headed 545.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.2 (b), determinant of the twisted witness | `det r′ = ε₅⁻¹ν`, ν of order 5; and ν = 1 | `η = ε₅ det r′ = ν`; `η^{−1/2} = ν²` (as `ν⁴ = ν⁻¹`); `det(r′ ⊗ ν²) = ν⁴·ε₅⁻¹ν = ε₅⁻¹`; ν = 1: no twist | holds | none |
| §2.2 (b), the twist keeps the hypotheses | `η^{−1/2}` of 5-power order | square root exists and is unique in a group of odd order; values are 5-power roots of unity, `≡ 1` mod 5: same `r̄`; finite order: same monodromy, same potential ordinarity; odd order: trivial on complex conjugations | holds | none |
| §2.2 (b), use downstream of the twist | place above 5 with nonzero monodromy | duals `μ(ε ∗; 0 1)`, `det = ε` gives `μ² = 1`; `μ ≡ 1` mod 5, `−1 ≢ 1`: `μ = 1` for r and r′ | holds, now with its premise | none |
| §2.4, the weight-two member | Wiles88 Theorem 1.4.1; points `(2, ζ)`, ζ of p-power order | infinitely many arithmetic points of weight two; all but finitely many classical cuspidal: a classical one exists; local coefficient ring gives the congruence with π′ | holds | none |
| Wiles88 locator for §1.4 | printed running heads | §1.4 opens on the page headed 544 (Wiles88 line 693, after line 672); the cusp-form condition ends on the page headed 545 (lines 716–740); Theorem 1.4.1 on 546 (line 785) | pp.544–545 correct | none |

The rows for the statements the change does not touch stand as in the previous review, of `9d22877`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | GL2ModularityLifting §5.19 | yes | yes: for ℓ ≠ 5 and under (a), applied to `r^∨` | supplier text unchanged since `9d22877` |
| §2.2 (b) | GL2ModularityLifting §§5.1, 5.3, 5.6, 5.7, 5.20, 5.22 | yes, each heading present | yes: witness, soluble extension, component of a modular point, Kisin's theorem, quaternionic data, the ring of `μ(ε ∗; 0 1)` | supplier text unchanged since `9d22877` |
| §2.2 (b) | LocalGaloisDeformationRings §4.16 | yes | yes: `ζ_p ∈ K`, trivial residual data, one ordinary and at most one nonordinary component | unchanged |
| §2.2 (b) | GL2AutomorphicRepresentationsAndTransfer R16.2.1, R16.3.1 | yes | yes: classification; principal-series parameters | unchanged |
| §2.2 (b) | AutomorphicGaloisRepresentations §§4.4, 4.7 | yes | yes: compatibility away from λ; the coefficient-prime theorem | unchanged |
| §2.2 | NeronModelsAndSemistableAbelianVarieties §§3.10, 5.1, 5.3, 6.10 | yes | yes | unchanged |
| §2.2 | AbelianSchemesAndArithmeticModuli §§A6.2, A6.22 | yes | yes | unchanged |
| §2.2 | AutomorphicGaloisRepresentations §3.10 | yes | yes: the Hilbert constructor | unchanged |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R17.5.8, R17.5.10, R17.5.13 | yes | yes: Langlands–Tunnell, Hilbert weight one, the solvable residual lift | unchanged |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: weight conversion | unchanged |
| §2.4 | GL2ModularityLifting §5.3 | yes | yes | unchanged |
| §2.4 | ArithmeticGaloisRepresentations §§1.7, 1.9, 5.3 | yes | yes: semisimplification, reduction, recognition on a dense set of Frobenius elements | in the re-wrapped sentence; the citation itself is unchanged |
| §2.4 | ArithmeticGaloisRepresentations §§4.1, 6.1–6.2 | yes | yes | unchanged |
| §2.4 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: soluble base change and descent | unchanged |
| §2.4 | AutomorphicGaloisRepresentationsPartII AG2.P | yes | yes | unchanged |
| §2.4 | AutomorphicGaloisRepresentations §3.10 | yes | yes | unchanged |

- Source locators checked against the text: 3 (Wiles88 §1.4 at its printed pages 544–545; Theorem 1.4.1, p.546; Kisin09, proof of Theorem (3.5.5), the twist by a character that equalises determinants, Kisin09 line 4038). The sampled targets 2.2 and 2.4 fall in the changed passages; the other sampled targets are untouched since the previous review.
- Library declarations opened at the pin: 0 (no changed passage names one).
- Cross-roadmap citations resolved: the 16 rows above, each heading found at this head; between `9d22877` and this head only this roadmap's README changed, so the statements read by the previous review are the same text.
- Record against `main`: 4 layers, 0 removed or retitled; 1 heading added (the LocalGaloisDeformationRings contract); 0 Lean declarations changed.
- Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `declaration uses sorry` warnings (lines 58 and 80) and nothing else; the change does not touch it.
- Pull request text: the sentences of the description on this roadmap (§5.19 with alternative (b) stated in §2.2; §2.4 through Wiles' theorem) describe this head; the change since `9d22877` alters nothing they state.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared beyond the imports recorded in the scope (as in the previous review; the change adds no object). No cited id is dropped by an open pull request and this pull request drops none; the open pull request that conflicts with this one does so in other folders; SmoothRepresentationsOfLocalGroups §SR.5.4, added by two open pull requests, is not cited here (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; 3 passages (the twist sentence of §2.2, the weight-two sentence of §2.4, the Wiles88 locator lines) compared with 2 sources (Kisin09, Wiles88), none shared; largest share LeHung26, 18 of 51 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorems of Breuil–Diamond 2014 and Kisin 2009 and Wiles' 1988 ordinary families; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, FLHS15, Kisin09, Wiles88 as read.

## Not verifiable

- Dieulefait–Freitas, Lemma 4.2, as FLHS15 quote it: not among the texts recorded for this roadmap; untouched by the change.
- Wiles88 is an OCR of a scan: the statement of Theorem 1.4.1 and the printed page numbers were read, the displayed formulas of its proof only in part.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft of 7 October 2026 whose Theorem 1.1 rests on OpenAI26, also an unrefereed 2026 preprint; its §3.4 takes the mod-five seed from FLHS15, Theorem 3, with no witness condition.
- Published theorem in question: alternative (b) of §2.2 adds a witness hypothesis to FLHS15, Theorem 2 at p = 5 (published), and its route lowers the level of the witness by an argument written in this roadmap, not taken from a source.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
