# Review of AbelianSchemesAndArithmeticModuli (pull request #9835 at 6b51b47)
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines added since `ec8eeec`: accepted, with no finding. The added sentences are true: the relationship of A4.15 with A5.7, the use of EtaleCohomologyFoundations §F.0.4 in the two supplier lists, and NeronModelsAndHeightsPartII §2.8 among the consumers; the dependency and section checks and the elaboration pass. One small correction (a sentence of the description) and one format note remain, neither blocking; nothing is left for a human to decide beyond final approval.

## C01 — The description says the diff is confined to the roadmap and five supplier READMEs, but the pull request also adds a fingerprint-change record

The Validation paragraph of the description ends “the diff is confined to this roadmap and the five supplier READMEs listed above”. At this head the pull request also adds `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-148afb1f.toml` (311 lines), which classifies, among others, the 18 units of Layer A4 of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md` whose fingerprints move with the sentence added to the layer's Dependencies. A reader of the description does not learn that existing units are re-fingerprinted. The sentence would be right as: “the diff is confined to this roadmap, the five supplier READMEs listed above and the fingerprint-change record `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-148afb1f.toml`, which classifies as editorial the units of the suppliers whose fingerprints the added list lines move”.

## N01 — Introduce the Frobenius roots in A4.15's first Check

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, the first Check of A4.15 (line 2416) uses `α`, `ᾱ` and `qα⁻¹ = ᾱ` without saying what they are. Introduce them as the roots of `X² − aX + q`, with `a = q + 1 − #E(𝔽_q)`.

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: “A5.7 gives the polarized comparison over an algebraic closure when ℓ is prime to the polarization degree; A4.15 removes that restriction over ℚℓ.” (README lines 2401–2402)
- C02 — repaired: “A4.15 uses EtaleCohomologyFoundations §F.0.4 to transport étale cohomology along the universal homeomorphism …” in the Layer A4 Dependencies and in From EtaleCohomologyFoundations; the consumer bullet names NeronModelsAndHeightsPartII §2.8.
- C03 — not repaired: deferred (D01)
- N01 — not repaired: the first Check of A4.15 still uses `α`, `ᾱ` unintroduced; written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Added sentence: A5.7 needs ℓ prime to the polarization degree, A4.15 (2) does not | elliptic curve, `λ = [ℓ] ∘ λ_can` | Isogeny degree `ℓ²`, so A5.7's hypothesis fails; pairing matrix `ℓ·[[0,1],[−1,0]]`, determinant `ℓ²`: not a unit of `ℤ_ℓ`, invertible in `ℚ_ℓ`. | sentence true; A4.15 strictly more general | none |
| Added sentence: A5.7 is "over an algebraic closure" | A5.7 as written, lines 2691–2694 | A5.7 states `H¹_et(A_{K̄}, ℚ_ℓ) = V_ℓ(A)^*` and `V_ℓ(A) ≅ H¹_et(A_{K̄}, ℚ_ℓ)(1)`; A4.15 (2) is the same twist read as `Hom(V, ℚ_ℓ) ≅ V(−1)`. | agrees | none |
| Added Dependencies and contract sentence: §F.0.4 transports cohomology along `Spec Ω̄ → Spec Ω` | `Ω = 𝔽_p(t)^sep`, adjoining `t^(1/p)` | `Ω̄/Ω` purely inseparable: one point on each side, each field embedding extends uniquely; §F.0.4 asks only for a universal homeomorphism, no finiteness. | covered | none |
| Added consumer bullet: NeronModelsAndHeightsPartII §2.8 uses A4.15 for the local Euler factor | `E: y² = x³ − x` over `𝔽₃` | `#E = 4`, `a = 0`, `P(t) = 1 + 3t²`; `P(t/3) = 1 + t²/3`; Frobenius roots `±i√3`, inverses `∓i/√3`, `det(1 − tΦ on V) = 1 + t²/3`. | agrees | none |
| A4.15 first Check (N01) | same curve | `α, ᾱ = ±i√3`, `αᾱ = 3 = q`, `qα⁻¹ = ᾱ`; untwisted eigenvalues have absolute value `3^(−1/2)`. | Check true; symbols unintroduced | N01 |

The rows of the previous review for the untouched statements of A4.15 stand as in the previous review, of `ec8eeec`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | EtaleCohomologyFoundations §F.0.4 | yes, on main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md` lines 423–462 | yes | The paragraph on étale topological invariance covers every universal homeomorphism, with constants, module coefficients and cohomology (through SchemeAndStackFoundations §2.1), and no finiteness or invertibility restriction. |

- Sources: 0 new source locators in the 9 added lines; none of the seeded targets falls in changed or affected text; no locator is flagged unverified in the changed passages.
- Citations: 2 cross-roadmap citations of the added lines resolved: EtaleCohomologyFoundations §F.0.4 (on main) and NeronModelsAndHeightsPartII §2.8 (this pull request, heading at line 564, use of A4.15 at line 577); the six citations of A4.15 in that README are at lines 123, 577, 597, 624, 920 and 1131, as the description says.
- Record: the folder's change against the merge base `8c4420f` is 42 added lines and no removed line; all 8 layers and every id stand; no Lean declaration changes.
- Fingerprints: 18 units of this folder change (Layer A4 and its sections A4.1–A4.14, with A4.5a, A4.7a and A4.CR.7.2), each recorded and read as editorial; each moves only through the sentence added to the layer's Dependencies, which is scoped to A4.15 and adds no obligation to them: editorial is right.
- Automatic checks: every worker check passed, the targeted build and the supplier-gap check included; none set aside. Dependency check, run again: `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` elaborates with 21 `sorry` warnings and no other diagnostic; the change touches no declaration, so no signature or padding probe was owed.
- Changes outside the folder: none beyond the pull request's own folders and its fingerprint-change record.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared with the added lines. The two additions numbered A4.15 (this pull request and #9836) are the deferred D01; the description states the order.

Source independence: changed passages only; 4 added passages (the A5.7 sentence, the two §F.0.4 sentences, the consumer bullet) compared with 1 source, Milne2022, none shared; the added lines carry 0 source locators; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README's degree-one realizations supply arithmetic Galois representations and abelian L-functions; Milne (1986/2022), §§15–16 and 19, gives the cohomology, pairing and zeta-function connection. A4.15 supplies NeronModelsAndHeightsPartII §2.8's local-factor comparison. This rests on the README's Summary, the consumer's statement and the source text.

Scope: mainstream mathematics — the added A4.15 is J. S. Milne, Abelian Varieties, Theorem 15.1 and Remark 15.5, in Cornell–Silverman (eds.), Arithmetic Geometry, Springer, 1986, pp. 103–150 (venue read in the author's 2022 revision, numbering unchanged); field algebraic geometry; no cited author matches the pull request's author; serves L-functions of abelian varieties.

## Not verifiable

- none within the changed and affected passages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
