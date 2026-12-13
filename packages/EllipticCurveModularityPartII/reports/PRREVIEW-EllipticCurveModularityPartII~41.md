# Review of EllipticCurveModularityPartII (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed line is the contract on EllipticCurveModularity (`elliptic-modularity`), which now cites §R29.3.5, the section this pull request creates in that roadmap, in place of the whole Layer R29.3; that section and the unchanged citation of R29.4 state every clause of the contract and everything §§2.2, 3.3, 3.4 and 5.6 take from it. There are no findings. One small correction and one format note remain, both on untouched text and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: three supplier gaps inherited from `main` remain in the contracts

This is not raised against this pull request and does not block. The README still declares `gap:kato-labelled-pushforward` and `gap:kato-labelled-reciprocity` (the route and `*Needs:*` line of §6.0e, lines 649–665; the Layer 6 Dependencies, line 1010; the two "What PadicFamilies must provide" contracts, lines 1068 and 1070) and `gap:mixed-modular-jacobians` (line 1139), so three statements the roadmap uses have no stated owner section. The repair belongs in a separate change: state each as a new section at the end of the supplier layer it belongs to (PadicFamilies, in the layer of §§4.0.1–4.0.3; ModularCurvesPartII, at the end of Layer 13) and cite those sections in place of the tokens. The open gap-closing revision of this README (#5277) and the open revision that gives Kato's reciprocity law its own roadmap (#5337) already do this for the tokens they cover, so this pull request needs no change.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.6 is written §H3.6 in two places

The `*Needs:*` line of §5.0a (line 475) and the Layer 5 Dependencies (line 569) say §3.6; the scope paragraph (line 1028) and the contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1085) say §H3.6. One spelling throughout would read better.

<details><summary>What was checked</summary>

- Earlier findings: the previous review read this pull request at `233ef48` and had no findings. Its C01 (the three inherited gaps) and N01 (§H3.6) are not repaired and lie in untouched text: they are C01 and N01 above. The folder is byte-identical to the head that review read; the two commits since then change only AdicCoefficientsAndComparisons and EllipticCurveModularityTotallyReal.
- Automatic checks: all passed. The bare `import Mathlib` is a note about form. The three inherited gaps are C01.
- Supplier order: every supplier this roadmap cites comes before it in the merge order and no citation closes a cycle (35 roadmaps, 169 supplier edges, no problem).
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` (unchanged against the merge base): 17 `declaration uses sorry` warnings and nothing else.
- The seeded sample: none of its 15 targets lies in the changed line.
- Not verifiable: none.

</details>

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Contract `elliptic-modularity` (line 1111) against EllipticCurveModularity §R29.3.5 | 11a1 | contract: weight 2, χ=1, level N_E=11, a_q equal at good q. §R29.3.5 Check: F_(11a1)=f_11; a₂,a₃,a₅,a₇,a₁₃ = −2,−1,1,−2,4 on both sides | supported |
| same, level clause against R29.4 "The level is the conductor" | 11a1; f_11(2z) at level 22 | R29.4: every attached newform has M=N_E; §R29.3.5 Check: new part at level 22 is zero, so f_11(2z) is no attached newform | supported |
| same, character clause | a weight-2 newform with χ≠1 | §R29.3.2 defines `IsNewformOf` with χ_F=1; §R29.3.5: "character is trivial by attachment" | supported |
| "every good prime" against "almost all" | 11a1 at q=2,3,5,7,13 | §R29.3.2 alone: all but finitely many ℓ; §R29.3.5 API: every good ℓ, "no further exceptional primes" | §R29.3.5 is the right section; §R29.3.2 would be too weak |
| Narrowing Layer R29.3 → §R29.3.5 for §§2.2, 3.3, 3.4, 5.6 | what they use: existence of F_E, level N_E, good-prime coefficients, integrality | §R29.3.5 API: attachment, good-prime coefficients, uniqueness (M=N_E), A_n(F_E)∈ℤ; it needs §§R29.3.2–R29.3.4 itself | nothing dropped |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` (line 1111) | EllipticCurveModularity §R29.3.5 | yes: "R29.3.5 The newform of an elliptic curve", a heading this pull request numbers (unnumbered under Layer R29.3 on `main`) | yes: F_E attached, normalized, weight two, level N_E, trivial character, A_ℓ=a_ℓ at every good ℓ | narrowed from Layer R29.3 |
| contract `elliptic-modularity` (line 1111) | EllipticCurveModularity R29.4, "The level is the conductor" | yes: an unnumbered subsection of Layer R29.4 | yes: M=N_E for every attached newform | unchanged; a layer citation by title |

- Cross-roadmap citations resolved: 2, both in the changed line.
- Library declarations opened: none (the change cites none).
- Source locators checked: none (the changed line cites no source).
- Record: no heading, layer or item removed, retitled or added against `66d1f26`; no Lean declaration changed.
- Outside the folder: 86 other `README.md` files, all in folders the pull request lists as its own; no other file.
- Overlaps: #5277, #5337 and #5417 also change this README; none touches line 1111 and none conflicts in this folder. No id this README cites is dropped by an open pull request.
- Description: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change; "EllipticCurveModularity: R29.1 → 4, R29.3 → 5" matches the head (§§R29.3.1–R29.3.5); "against `main` it changes 87 READMEs" matches the head (87 files).
- Automatic checks: all passed; elaboration 17 `sorry` warnings only; dependency check 0 problems.

Overlap check: read EisensteinIdealAndRationalTorsion (a supplier, §§7.8–7.9 and 8.9), ErdosProgressionPowers (a consumer) and EllipticCurveModularity (a supplier, §R29.3.5 and R29.4) as far as the change touches them; the third list is empty. The newform F_E is owned by EllipticCurveModularity §R29.3.5 and consumed here by contract; nothing shared.

Source independence: changed passages only, 1 passage (line 1111) compared with 0 sources, since it cites none and only a section identifier changed; largest share Lemos2017 by count of source mentions in the README; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

## Not verifiable

- None in the changed line. Kenku1982 (uncertified) is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
