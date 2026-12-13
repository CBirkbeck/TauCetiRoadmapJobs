# Review of EllipticCurveModularityPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed line is the contract on EllipticCurveModularity (`elliptic-modularity`). It now cites the section §R29.3.5 that this pull request creates in that roadmap instead of the whole Layer R29.3. That section, together with the unchanged citation of R29.4, states everything the contract claims and everything §§2.2, 3.3, 3.4 and 5.6 take from it. There are no findings. There is one small correction and one format note, both on untouched text and neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: three supplier gaps inherited from `main` remain in the contracts

This is not raised against this pull request and does not block. The README on `main` still declares `gap:kato-labelled-pushforward` and `gap:kato-labelled-reciprocity`: they are in §6.0e's route and `*Needs:*` line (lines 649–665), in the Layer 6 Dependencies (line 1010) and in the two "What PadicFamilies must provide" contracts (lines 1068 and 1070). It also declares `gap:mixed-modular-jacobians` (line 1139). The repair belongs in a separate change: state each needed statement as a new section at the end of the supplier layer it belongs to (PadicFamilies, in the layer of §§4.0.1–4.0.3; ModularCurvesPartII, at the end of Layer 13), and cite those sections instead of the tokens. The open gap-closing revision of this README (#5277) already replaces all three tokens with citations of PadicFamilies and ModularCurvesPartII sections. The open revision that gives Kato's reciprocity law its own roadmap (#5337) removes the two Kato tokens. This pull request therefore needs no change for them.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.6 is written §H3.6 in two places

The `*Needs:*` line of §5.0a (line 475) and the Layer 5 Dependencies (line 569) say §3.6, but the scope paragraph (line 1028) and the contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1085) say §H3.6. Both spellings resolve, because the supplier's Conventions map H3.6 to §3.6, but using one spelling throughout would read better.

<details><summary>What was checked</summary>

- Earlier findings: the previous review read a different revision of this folder (#5337). Its C01 was about that pull request's description and does not apply to this one: this head keeps `main`'s contract on EulerSystemsAndKolyvaginSystems, line 1079. Its C02 (`gap:mixed-modular-jacobians`) is not repaired and is in untouched text: it is C01 above, together with the two Kato gaps that `main` still carries. Its N01 (§H3.6) is not repaired and is in untouched text: it is N01 above.
- Automatic checks: all passed. The bare `import Mathlib` is a note about form. The three inherited gaps are C01.
- Supplier order: every supplier this roadmap cites comes before it in the merge order, and its citations form no cycle, so nothing holds the merge back. Across 35 roadmaps and 169 supplier edges, no citation points later in the order and none closes a cycle.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` (unchanged against the merge base): 17 `declaration uses sorry` warnings and nothing else.
- The seeded sample: none of its 15 targets is in the changed line. The four sections that consume the changed contract (§§2.2, 3.3, 3.4, 5.6) use it unchanged in statement.
- Not verifiable: none.

</details>

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Contract `elliptic-modularity` (line 1111) against EllipticCurveModularity §R29.3.5 + R29.4 | 11a1 | contract: weight 2, χ=1, level N_E=11, a_q equal at good q. §R29.3.5: F_(11a1)=f_11; point counts a₂,a₃,a₅,a₇,a₁₃ = −2,−1,1,−2,4 = f_11 coefficients | supported |
| same, level clause | 37a1; level-22 oldform | R29.4 "The level is the conductor": every attached newform has M=N_E. 37a1: a₂=−2, a₃=−3, N=37. f_11(2z) is old at 22, excluded by newness | supported |
| same, character clause | weight-2 newform with χ≠1 | §R29.3.2 defines attachment with χ_F=1; §R29.3.5: "character is trivial by attachment"; §R29.3.3 Check: central character of π_E trivial | supported |
| same, CM and additive curves | 32a1 (CM by ℤ[i]), 27a1 (CM by ℤ[ζ₃], additive at 3) | a_p=0 at p=3,7,11 for 32a1 and at p=2,5,11 for 27a1. §R29.3.3 includes geometric CM curves; N_E=32, 27 from the §5.3a conductor (Ogg) | supported, no CM exclusion |
| "every good prime" against "almost all" | 11a1 at q=2,3,5,7,13 | contract: every good q; §R29.3.5 API: A_ℓ(F_E)=a_ℓ(E) at every good ℓ, "with no further exceptional primes"; §R29.3.2 alone gives only almost all | §R29.3.5 is the right section, not §R29.3.2 |
| Narrowing Layer R29.3 → §R29.3.5 for the consumers §§2.2, 3.3, 3.4, 5.6 | what they take: existence of F_E (§3.3 "Modularity of E is the parent input"), integrality | §R29.3.5 API: attachment, good-prime coefficients, uniqueness, A_n(F_E)∈ℤ; it depends on §§R29.3.2–R29.3.4 itself | nothing dropped |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` (line 1111) | EllipticCurveModularity §R29.3.5 | yes, "R29.3.5 The newform of an elliptic curve", added by this pull request | yes: F_E attached, normalized, weight two, level N_E, trivial character, A_ℓ=a_ℓ at every good ℓ | narrowed from Layer R29.3 |
| contract `elliptic-modularity` (line 1111) | EllipticCurveModularity R29.4, "The level is the conductor" | yes, an unnumbered subsection of Layer R29.4 (not sectioned by this pull request) | yes: M=N_E for every attached newform; N_E = generator of the §5.3a conductor ideal | unchanged; a layer citation, valid |

- Cross-roadmap citations resolved: 2 in the changed line. EllipticCurves layer citations elsewhere in the README (Layers 1, 2, 4, 4.5b, 5, 6), whose layers this pull request divides, still resolve: the layer headings at the head match the merge base.
- Library declarations opened: none (the change cites no declaration).
- Source locators checked: none in the changed line (it cites no source).
- Record: no heading, layer or item removed, retitled or added against `66d1f26`; no Lean declaration changed.
- Outside the folder: 86 other README.md files, all in folders this pull request lists as its own; no other file.
- Overlaps: #5337, #5277 and #5417 each keep the old line 1111. The only nearby hunk is #5337's at base line 1097, a separate hunk, so the folder merges cleanly. No id of this README is dropped by an open pull request.
- Description: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change. "EllipticCurveModularity: R29.1 → 4, R29.3 → 5" matches the head (§§R29.1.1–R29.1.4, §§R29.3.1–R29.3.5). "against main it changes 87 READMEs" matches the head (87 files).

Overlap check: read EisensteinIdealAndRationalTorsion (a supplier, §§7.8–7.9, 8.9), ErdosProgressionPowers (a consumer of EC.0–EC.4 and `deletionLevel`) and EllipticCurveModularity (a supplier, §R29.3.5 and R29.4) as far as the change touches them; the third list is empty. The newform F_E is owned by EllipticCurveModularity §R29.3.5 and consumed here by contract; nothing is shared.

Source independence: changed passages only, 1 passage (line 1111) compared with 0 sources, since it cites none and only an identifier changed; largest share Lemos2017, about 33 of 177 source mentions; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses. Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. This rests on the README's summary and references.

## Not verifiable

- None in the changed line. Kenku1982 (uncertified) is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
