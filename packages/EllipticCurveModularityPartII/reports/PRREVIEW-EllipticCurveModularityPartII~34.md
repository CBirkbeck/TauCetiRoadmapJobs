# Review of EllipticCurveModularityPartII (pull request #5337 at 7c3a59e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 27 lines changed since `7659f44`. Both earlier findings are repaired: the central L-value in §6.0e is now taken from the period formula of KatoEulerSystems §3.3 (Kato, Theorem 6.6(1)), and the finiteness of `A_f(ℚ)` is now deduced from KatoEulerSystems §7.9 at K=ℚ, χ=1, with ModularIwasawaMainConjecturesPartII §8.7a for the CM case, so the statement has one proof. Three small corrections and no format note, none blocking: text left over from the removed descent, one sentence missing from the description, and the gap inherited from `main`. Nothing is left for a human to decide.

## C01 — Four passages still describe the descent that §6.0e no longer carries out

The repair removed the descent paragraph of §6.0e and EulerSystemsAndKolyvaginSystems from its `*Needs:*` line, and KatoEulerSystems §7.9 does not use that roadmap's Layer 4 (its `*Needs:*` line is its own 4.1–4.2, 5.1, 5.3, 7.2–7.3 and SelmerIwasawaCohomology). No section of this README now uses EulerSystemsAndKolyvaginSystems, yet a reader of the bookkeeping is told that §6.0e does:

- the contract "From TauCetiRoadmap.EulerSystemsAndKolyvaginSystems" (line 1094) ends "Section 6.0e proves the modular arithmetic application and verifies those hypotheses", and the scope paragraph (line 1032) keeps "EulerSystemsAndKolyvaginSystems supplies conditional descent";
- the Layer 6 Dependencies (line 1016) keep "EulerSystemsAndKolyvaginSystems §§4.3, 4.17(c) and 4.20";
- the `*Needs:*` line of §6.0e (line 671) ends "No input from a later Heegner application is used by generic descent", and its last Check (the classes (1,0) and (0,5) in ℤ₅², line 680) tests the singular-localization step, which now lives in the supplier; the Check is true (index 5 against infinite index);
- the scope paragraph says "NonordinaryCMSpecialValues and ModularIwasawaMainConjecturesPartII supply the CM inputs", while NonordinaryCMSpecialValues is cited nowhere else in the README: the CM input is ModularIwasawaMainConjecturesPartII §8.7a alone.

The smallest repair: in the contract, replace the last sentence by one saying that the descent of §6.0e is carried out in KatoEulerSystems §7.9 (or remove the contract and the Dependencies entry if nothing else is to use them); drop the sentence about generic descent from the `*Needs:*` line; and drop NonordinaryCMSpecialValues from the scope sentence. The Check may stay as an illustration of why the class of §7.9 is not finite at p.

## C02 — The description does not say that this roadmap no longer consumes PadicFamilies

The description now states the suppliers gained ("take the modular classes and period formulas directly from KatoEulerSystems and the CM application from ModularIwasawaMainConjecturesPartII") and the specialization of §7.9. It leaves unstated that the heading "From TauCetiRoadmap.PadicFamilies" and every citation of PadicFamilies are removed from this README. One clause would do: "EllipticCurveModularityPartII no longer cites PadicFamilies."

## C03 — Untouched text: the contract on ModularCurvesPartII still declares `gap:mixed-modular-jacobians`

Inherited from `main`, untouched by this pull request, and not blocking. The repair, for a separate change: state the Jacobians over ℚ of the mixed Borel and Cartan-normalizer curves, with their pull-push `T_n` for n prime to p, as a new section at the end of ModularCurvesPartII Layer 13, and cite it in place of the token.

## Previous findings

- R01 — repaired: "(KatoEulerSystems §§3.3 and 3a.4; Kato, Theorem 6.6(1), Theorems 9.6–9.7, pp. 188–189, and Theorem 12.5(1), p. 221)"; §3.3 is also in the `*Needs:*` line, the Layer 6 Dependencies and the contract.
- R02 — repaired: "Deduce finiteness of `A_f(ℚ)` from KatoEulerSystems §7.9 at `K = ℚ` and `χ = 1`"; the scope paragraph and the target line say the same. The leftovers are C01.
- C01 — repaired: the four Checks stand directly under the contract "From KatoEulerSystems"; "From ModularIwasawaMainConjecturesPartII" follows them.
- C02 — partly repaired: "The supplier contracts of EllipticCurveModularityPartII now take the modular classes and period formulas directly from KatoEulerSystems and the CM application from ModularIwasawaMainConjecturesPartII"; the dropped supplier is C02 above.
- C03 — not repaired: "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)"; untouched text, C03 above.
- N01 — repaired: "Theorem 12.5(1), p. 221".

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e finiteness from KatoEulerSystems §7.9 (line 663) | K=ℚ, χ=1, A=A_f | G trivial: I_χ=ker(ℤ→ℂ)=0, so A(ℚ)^(χ)=A(ℚ). Least m=1, S=prime(1)=∅, so L_S=L. §7.9: finite if L(A,1,1)≠0; §6.0e: finite if L(f,1)≠0 | match |
| Hypothesis L(A,χ,1)≠0 against L(f,1)≠0 | K_f of degree d | §7.9: L(A,1,s)=∏_σ L(f^σ,s), d factors; §6.0e first step: nonvanishing preserved by every embedding, so all d factors nonzero | covered |
| Tate-module normalization (line 663, "retaining the chosen arithmetic … normalization") | k=2, trivial character | §7.9: arithmetic representation is V_λ(f*)(1)≅Hom(V_λ(f),E); f*=f for real coefficients, so V_λ(f)(1); §6.0e: W_f(1) | match |
| "any positive level" against ModularCurvesPartII §16.2 (N≥5) | N=1,…,10 | S₂(Γ₀(N))=0 for N≤10, first newform at N=11≥5 | no level lost |
| Non-CM case (line 665) | f without CM | §7.9 needs one admissible p; AutomorphicGaloisRepresentations §7.5 gives open image, hence a unipotent with one-dimensional fixed space, for all but finitely many λ | covered |
| CM case (line 666) against ModularIwasawaMainConjecturesPartII §8.7a | f with CM | §7.9 assumes degree-two vanishing and the elliptic-unit bound for CM; §8.7a supplies both (its §§7.8, 7.9, 8.4) and states Corollary 14.3 for CM factors | covered |
| L-value at m=1 (line 661) against KatoEulerSystems §3.3 | k=2, r=1, χ=1 | sign (−1)^(k−r−1)χ(−1)=+; (2πi)^(k−r−1)=(2πi)⁰=1; value L_S(f*,1)·δ⁺ with the c,d smoothing factor; Kato2004 line 1827: Theorem 6.6, between printed pp. 162 and 164 | match |

The rows of the previous review for untouched statements stand as in that review, of `7659f44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e (lines 661, 671) | KatoEulerSystems §3.3 | yes | yes: the period formula with L_S(f*,χ,r), Kato Theorem 6.6(1) | new |
| §6.0e (lines 663, 671) | KatoEulerSystems §7.9 | yes | yes: Corollary 14.3 for abelian varieties isogenous to products of A_f, χ-part of A(K) finite | new |
| §6.0e (lines 667, 671) | ModularIwasawaMainConjecturesPartII §8.7a | yes | yes: unconditional CM inputs, Corollary 14.3 for CM factors | new |
| §6.0e (line 671) | KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4 | yes | yes, as in the previous review; text unchanged at this head for the cited parts | |
| §6.0e (lines 665, 671) | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes | yes: Tate-module decomposition; §7.5 Ribet–Momose large image | |
| §6.0e (line 671) | SchemeKTheoryOperations §§2.2–2.4, 3.6, 6.1 | yes (headings on `main`) | yes, as in the previous review | kept part |
| §6.0e (line 671) | K2SymbolsBrauer §§6.4, 6.7–6.9, 8.1–8.3 | yes | yes, as in the previous review | kept part |
| §6.0e (line 671) | K2SymbolsBrauerPartII §§1.1, 5.5 | yes | yes, as in the previous review | kept part |
| §6.0e (line 671) | AlgebraicModularFormsAndSerreWeights §§R15.5A.1–R15.5A.2 | yes (its Layer 6 units under those identifiers) | yes, as in the previous review | kept part |
| §6.0e (line 671) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes | yes, as in the previous review | kept part |
| §6.0e (line 671) | ModularCurvesPartII §§3.1–3.5, 5.17, 16.2–16.6 | yes | yes; §16.2 has N≥5 (row above) | kept part |
| §6.0e (line 671) | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes | yes, as in the previous review | kept part |
| §6.0e (line 671) | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes | yes, as in the previous review | kept part |
| §6.0e (line 671) | HeightsRationalPointsAndObstructions §1.7; SelmerIwasawaCohomology §2.12a | yes | yes: Mordell–Weil; abelian Kummer and Selmer carriers | kept part |
| Layer 6 Dependencies (line 1016) | KatoEulerSystems §§3.3, 7.9; ModularIwasawaMainConjecturesPartII §8.7a | yes | as above | EulerSystemsAndKolyvaginSystems entry: C01 |
| Scope (line 1032), contracts (lines 1078–1079, 1090), target line (line 1168) | KatoEulerSystems §§3.3, 7.9; ModularIwasawaMainConjecturesPartII §8.7a | yes | as above | |

- Source locators checked against the text: 2 in the changed passages (Kato Theorem 6.6(1), Kato2004 line 1827, printed p. 163; Theorem 12.5(1), p. 221, as in the previous review). No target of the seeded sample lies in a changed passage; the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: KatoEulerSystems §§3.3 and 7.9 and ModularIwasawaMainConjecturesPartII §8.7a read in full; the 33 further cited section headings of the §6.0e `*Needs:*` line found on `main`.
- Dependency check: `depcheck: 35 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder; the bare `import Mathlib` is a note about form; the one inherited gap is C03.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else. The file is unchanged since `7659f44` and against `main`; no declaration to probe.
- Record: no layer or item removed; §6.0e keeps its id, title and statement; only its route changed.
- Outside the folder: only the seven other roadmap folders of the pull request.
- Title and description against the head: the two sentences about this folder are true; C02 names what they leave out. The order against the three open pull requests that conflict in this README is stated in the description.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity as far as the change touches them (the third list is empty); nothing shared. For the changed passages: finiteness of `A_f(ℚ)` when `L(f,1)≠0` is proved in KatoEulerSystems §7.9 and stated here in §6.0e as its case K=ℚ, χ=1, each README saying so; owner of the proof KatoEulerSystems, owner of the weight-two sign and duality comparisons this roadmap.

Source independence: changed passages only, 2 passages (lines 661 and 663–668) compared with 1 source (Kato2004, at Theorem 6.6 and Corollary 14.3), none shared; largest share Lemos2017 and Kato2004, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2 and Corollary 14.3), the input of Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
