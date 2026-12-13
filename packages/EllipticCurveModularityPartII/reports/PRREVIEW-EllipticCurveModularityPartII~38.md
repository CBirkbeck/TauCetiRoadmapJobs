# Review of EllipticCurveModularityPartII (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 16 lines changed since `7c3a59e`. The change removes the text left over from the descent that §6.0e no longer carries out (the earlier C01) and writes four citations by the identifiers their suppliers' headings now carry; every changed citation resolves, and §6.0e still matches KatoEulerSystems §7.9 as that section now reads. Two small corrections and one format note, none blocking: the description does not say that EulerSystemsAndKolyvaginSystems is no longer a supplier, and the gap inherited from `main` stands. Nothing is left for a human to decide.

## C01 — The description does not say that this roadmap no longer consumes EulerSystemsAndKolyvaginSystems

This head removes the contract "From TauCetiRoadmap.EulerSystemsAndKolyvaginSystems" and the entry "EulerSystemsAndKolyvaginSystems §§4.3, 4.17(c) and 4.20" of the Layer 6 Dependencies; the README now cites that roadmap nowhere. The description names one dropped supplier only: "EllipticCurveModularityPartII and ModularIwasawaMainConjecturesPartII drop PadicFamilies as a supplier." One clause would do, for example: "EllipticCurveModularityPartII also drops EulerSystemsAndKolyvaginSystems, whose descent is replaced by KatoEulerSystems §7.9."

## C02 — Untouched text: the contract on ModularCurvesPartII still declares `gap:mixed-modular-jacobians`

Inherited from `main`, untouched by this pull request, and not blocking (line 1148). The repair, for a separate change: state the Jacobians over ℚ of the mixed Borel and Cartan-normalizer curves, with their pull-push `T_n` for n prime to p, as a new section at the end of ModularCurvesPartII Layer 13, and cite it in place of the token.

## N01 — ImaginaryQuadraticClassNumber §3.6 is still written §H3.6 in two places

The `*Needs:*` line of §5.0a and the Layer 5 Dependencies now say §3.6, while the scope paragraph (line 1034) and the contract "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1094) keep §H3.6. Both resolve (the supplier's Conventions map H3.6 to §3.6); one spelling would read better.

## Previous findings

- C01 — repaired: the contract and the Dependencies entry on EulerSystemsAndKolyvaginSystems are removed; the `*Needs:*` line of §6.0e ends "… SelmerIwasawaCohomology §2.12a for abelian Kummer theory."; the scope says "ModularIwasawaMainConjecturesPartII §8.7a supplies the CM inputs."
- C02 — repaired: the description says "EllipticCurveModularityPartII and ModularIwasawaMainConjecturesPartII drop PadicFamilies as a supplier." The supplier dropped at this head is C01 above.
- C03 — not repaired: "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)"; untouched text, C02 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e finiteness against KatoEulerSystems §7.9 as reworded at this head (lines 663–668) | K=ℚ, χ=1, A=A_f; f non-CM; f CM | §7.9 now: finite if some p has all constituents admissible and the CM inputs. Non-CM: no CM input, p from large image (§7.5). CM: inputs from §8.7a "at every coefficient prime"; admissible for almost all p | covered in both cases |
| §5.0a citation of ImaginaryQuadraticClassNumber §3.6 for "fields and orders" (line 475) | the nine fields, the thirteen orders | §3.6: nine discriminants; orders f²D: −12=4·(−3), −27=9·(−3), −16=4·(−4), −28=4·(−7), so 9+4=13. Contract (line 1094) lists the same 13 values | match |
| §6.0e citation of AlgebraicModularFormsAndSerreWeights §§6.1–6.2 (line 671) | former ids R15.5A.1, R15.5A.2 | supplier's Provenance: R15.5A.1, R15.5A.2 name §§6.1, 6.2; §6.1 étale and de Rham coefficient systems, §6.2 eigenform representation | same sections, new spelling |
| Removed contract on EulerSystemsAndKolyvaginSystems | every remaining use | occurrences of the roadmap's name in the README at this head: 0; §7.9's own needs line does not cite it | nothing left unsupplied |
| Check on ℤ₅² (line 680), kept | (1,0), (0,5), H¹_f=ℤ₅×{0} | singular images 0 and 5; index [ℤ₅:5ℤ₅]=5 against infinite index of 0 | true |

The rows of the previous review for untouched statements stand as in that review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0a (line 475) | ImaginaryQuadraticClassNumber §3.6 | yes, "3.6 Recovering D and the field theorem" | yes: nine fields and the thirteen order discriminants | respelled from §H3.6 |
| §5.0a (line 475) | EisensteinIdealAndRationalTorsion §§7.8–7.9, 8.9 | yes | yes, as passed before; text untouched | |
| §5.0a (line 475) | EllipticCurves Layers 1–2, 4 | yes | yes, as passed before | |
| §5.0a (line 475) | ModularCurvesPartII §§5.2, 13.1–13.3, 16.2 | yes | yes, as passed before | |
| §5.0a (line 475) | ComplexMultiplicationAndExplicitReciprocity Layer 3 | yes, "Class polynomials and generated class fields" | yes, as passed before | |
| §6.0e (line 671) | AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes | yes: coefficient realizations (§6.1), eigenform attachment (§6.2) | respelled from §§R15.5A.1–R15.5A.2 |
| §6.0e (lines 663, 671) | KatoEulerSystems §7.9 | yes | yes: read in full at this head; statement reworded with explicit CM inputs, first row above | supplier text changed |
| §6.0e (line 671) | KatoEulerSystems §§0.0, 2.0, 3.3, 3a.3–3a.4 | yes | yes; since `7c3a59e` only ModularCurves section spellings changed in them | |
| §6.0e (lines 667, 671) | ModularIwasawaMainConjecturesPartII §8.7a | yes | yes: CM inputs at every coefficient prime, Corollary 14.3 for CM factors; its consumers list names §6.0e | supplier text extended |
| §6.0e (line 671) | SchemeKTheoryOperations §§2.2–2.4, 3.6, 6.1 | yes | yes, as in the previous review | |
| §6.0e (line 671) | K2SymbolsBrauer §§6.4, 6.7–6.9, 8.1–8.3 | yes | yes, as in the previous review | |
| §6.0e (line 671) | K2SymbolsBrauerPartII §§1.1, 5.5 | yes | yes, as in the previous review | |
| §6.0e (line 671) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes | yes, as in the previous review | |
| §6.0e (line 671) | ModularCurvesPartII §§3.1–3.5, 5.17, 16.2–16.6 | yes | yes, as in the previous review | |
| §6.0e (line 671) | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes | yes, as in the previous review | |
| §6.0e (line 671) | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes | yes, as in the previous review | |
| §6.0e (line 671) | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes | yes, as in the previous review | |
| §6.0e (line 671) | HeightsRationalPointsAndObstructions §1.7; SelmerIwasawaCohomology §2.12a | yes | yes, as in the previous review | |
| Layer 5 Dependencies (line 569), Layer 6 Dependencies (line 1016), contract (line 1106) | ImaginaryQuadraticClassNumber §3.6; AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes | as above | |

- Source locators checked against the text: 6, all in §6.0e, the one target of the seeded sample in a changed passage (Kato2004 line 1827 Theorem 6.6, printed p. 163; line 2548 §8.4, p. 182; lines 2797, 2806, 2815 Theorems 9.5–9.7, pp. 188–189; line 4052 Theorem 12.5, p. 221); Corollary 14.3 at line 4609, p. 235, as the supplier cites it. The README flags no locator as unverified; the other fourteen sampled targets are untouched.
- Cross-roadmap citations resolved at this head: 46 section headings of the two changed `*Needs:*` lines found; KatoEulerSystems §7.9, ModularIwasawaMainConjecturesPartII §8.7a, ImaginaryQuadraticClassNumber §3.6 and AlgebraicModularFormsAndSerreWeights §§6.1–6.2 read.
- Dependency check: `depcheck: 35 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form; the one inherited gap is C02.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else. The file is unchanged since `7c3a59e` and against `main`; no declaration to probe.
- Record: no layer or item removed, retitled or added against the merge base; the two headings removed and the two added are supplier-contract headings.
- Outside the folder: nothing but the eight other roadmap folders of the pull request.
- Title and description against the head: the sentences about this folder are true; C01 names what they leave out. The order against the conflicting open revision of this README is stated in the description.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity as far as the change touches them (the third list is empty); nothing shared. Finiteness of `A_f(ℚ)` for `L(f,1)≠0`: proof owned by KatoEulerSystems §7.9, stated here in §6.0e as its case K=ℚ, χ=1.

Source independence: changed passages only, 2 passages (lines 671 and 1032) compared with 1 source (Kato2004, at Theorem 6.6 and Corollary 14.3), none shared (the change adds identifiers and removes sentences); largest share Lemos2017 and Kato2004, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2 and Corollary 14.3), the input of Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
