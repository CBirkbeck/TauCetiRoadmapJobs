# Review of EllipticCurveModularityPartII (pull request #5277 at 5ae70eb)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 8 changed lines since `dee488e`. The change is the merge of `main`, which re-points four citations of this README to the section ids their suppliers now carry (ImaginaryQuadraticClassNumber §3.6, twice; AlgebraicModularFormsAndSerreWeights §§6.1–6.2, twice); both resolve and state what is used, and the description now says that #4628, #4355 and #4396 are on `main`. No finding and no small correction; three format notes, two carried from the previous review. Nothing is left for the human reviewers.

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1072 of the README cite "Theorem 12.5(1), pp. 221–222"; "p. 221" would match KatoEulerSystems §§5.1 and 5.3. Untouched text, carried from the previous review.

## N02 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

The needs line of §6.4 (line 795) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, while the section's "geometrically connected over ℚ, since the determinant is surjective on their level subgroups" is the criterion of §5.12. Adding it would let an implementer find it. Carried from the previous review.

## N03 — The same two supplier sections are now cited under two ids

The layers cite ImaginaryQuadraticClassNumber §3.6 (lines 475, 569) and AlgebraicModularFormsAndSerreWeights §§6.1–6.2 (lines 665, 1012), while the scope paragraph and the supplier contracts still write `§H3.6` (lines 1030, 1088) and `§§R15.5A.1–R15.5A.2` (line 1100). Both old ids resolve through the suppliers' sentences on former identifiers, and `main` has the same mixture, so nothing is broken; writing §3.6 and §§6.1–6.2 in those three lines too would spare a reader the lookup.

## Previous findings

The previous report had no finding; its remarks:

- C01 — repaired: `main` is merged in; lines 665 and 1012 keep KatoEulerSystems §§2.0, 4.1, 5.1 and 5.3 and read "AlgebraicModularFormsAndSerreWeights §§6.1–6.2"; the description says "#4355, #4396 and #4628 are on `main`, which is merged into this pull request".
- C02 — repaired: the description reads "#3403 also edits PadicMeasuresIwasawaAlgebras, without conflict with this pull request there", and lists #4355 and #4396 as on `main`.
- N01 — not repaired: "Theorem 12.5(1), pp. 221–222" at lines 661 and 1072; N01 above.
- N02 — not repaired: the needs line of §6.4 (line 795) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, not §5.12; N02 above.

## Verified sound

The diff since `dee488e` changes no statement of the folder (four citation ids in two needs lines and two Dependencies lines); the rows are for the statements those lines cite.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §5.0a needs line: ImaginaryQuadraticClassNumber §3.6 for "exhaustion of the class-number-one fields and orders" | orders `O_f` of discriminant `f²D`, `h(f²D)=h(D)·f·∏(1−(D/p)/p)/[O^×:O_f^×]`; D=−3 f=2,3; D=−4 f=2; D=−7 f=2; D=−8 f=2 | (2/3)(3/2)=1; (3/3)·1=1; (2/2)·1=1; 2·(1/2)=1; D=−8: 2·1=2, excluded. 9 fields + 4 nonmaximal = 13, as §3.6 states (−12, −27, −16, −28) | §3.6 states both the nine-field theorem and the thirteen order discriminants; the citation covers the use |
| §5.0a: prime isogeny degrees, CM degrees removed | list of 12 primes minus {19, 43, 67, 163} | 12−4=8: {2,3,5,7,11,13,17,37}, as the README lists; 19, 43, 67, 163 are among the nine class-number-one values of §3.6 | consistent |
| §6.0e needs line: AlgebraicModularFormsAndSerreWeights §§6.1–6.2 for "coefficient realizations and projection" | weight k=2, 11a1 at p=7 (a_7=−2, trivial character) | §6.1: `Sym⁰`, primitive f-summand of dimension 2; §6.2: Frobenius polynomial `X²−a_pX+p^(k−1)` = `X²+2X+7`, value at 1 is 10 = p+1−a_p, the numerator of the README's removed factor 10/7 | consistent with §6.0e |

The rows for the untouched statements stand as in the previous review, of `dee488e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0a (line 475) | ImaginaryQuadraticClassNumber §3.6 | yes, "3.6 Recovering D and the field theorem" | yes: the nine fundamental discriminants and `pic_eq_one_iff_discr_mem` for the thirteen orders | formerly cited as §H3.6; the supplier records "H3.6 … now … 3.6" |
| §5.0a (line 475) | EisensteinIdealAndRationalTorsion §§7.8–7.9 and 8.9 | yes, "7.8 The split-torsion isogeny contradiction", "7.9 Formal immersion at cusps", "8.9 Residual invariant vectors and Eisenstein support" | yes: formal immersion of the optimal new quotient at the cusp for every level N and the fixed-vector exclusion for P>7; §8.9 says a stable line with a nontrivial character is not excluded there, which is what §5.0a's route adds | untouched by the change |
| §5.0a (line 475) | EllipticCurves Layers 1–2 and 4 | yes, "Layer 1: isogenies, the dual, the invariant differential, and formal groups", "Layer 2: torsion, the Weil pairing, and the Tate module", "Layer 4: elliptic curves over local fields" | yes: isogenies and their degrees, torsion subgroups, reduction types and the Tate curve | untouched by the change |
| §5.0a (line 475) | ModularCurvesPartII §§5.2, 13.1–13.3 and 16.2 | yes, "5.2 Integral coarse modular curves", "13.1 Modular Jacobians and norms", "13.2 Upper and lower Jacobian Hecke operators", "13.3 The geometric integral Hecke algebra", "16.2 The modular abelian variety `A_f`" | yes: the coarse `X₀(N)` over ℤ, `J₀(N)` with its Hecke action, and the quotient `A_f` | untouched by the change |
| §5.0a (line 475) | ComplexMultiplicationAndExplicitReciprocity Layer 3 | yes, "Layer 3: Class polynomials and generated class fields" | yes: normalized CM values and the full-order class polynomial for a negative order discriminant (§3.1), the singular values used for degrees 19, 43, 67, 163 | untouched by the change; the folder is one of this pull request's own and Layer 3 stands at this head |
| Layer 5 Dependencies (line 569) | ImaginaryQuadraticClassNumber §3.6 | yes | yes, as above | restates the needs line of §5.0a |
| §6.0e (line 665) | AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes, "6.1 The classical rank-two cohomological summand", "6.2 Classical eigenforms of weight at least two" | yes: the étale/de Rham coefficient system and the newspace eigenprojector with its two-dimensional summand (§6.1), the attached `ρ_{f,λ}` (§6.2), weight k≥2 covering k=2 | formerly §§R15.5A.1–R15.5A.2; the supplier records the correspondence |
| §6.0e (line 665) | PadicFamilies §§4.0.1–4.0.3 | yes, "4.0.1 Geometric classes, moments and norm relations", "4.0.2 Modular explicit reciprocity", "4.0.3 Cyclotomic torsion and the Euler-system bound" | yes: the modular zeta classes for weight k≥2, the dual-exponential reciprocity for `1≤r,r′≤k−1`, and the Euler-system bound for a cuspidal eigenform | untouched by the change; read at this head |
| §6.0e (line 665) | KatoEulerSystems §2.0, §4.1, §§5.1 and 5.3 | yes, "2.0 Labelled classes at conductor m", "4.1 Admissible coefficient places and the CM boundary", "5.1 The rational Kato zeta morphism", "5.3 Critical interpolation of the canonical map" | yes: classes for every conductor m≥1 (so m=1), admissible λ with the inner-twist group, and the dual exponential of the specialized class for `1≤r≤k−1` | untouched by the change; read at this head |
| §6.0e (line 665) | SchemeKTheoryOperations §§2.2–2.4, 3.6 and 6.1 | yes, "2.2 Derived pullback and its spectrum maps", "2.3 Proper images and transfers", "2.4 Base change and projection formulas", "3.6 Unit loops, DVR boundaries and specialization", "6.1 Tensor, external and relative products" | yes: pullbacks, transfers for proper perfect maps, the unit map `A^× → K₁` and the products that form symbols | untouched by the change |
| §6.0e (line 665) | K2SymbolsBrauer §§6.4, 6.7–6.9 and 8.1–8.3 | yes, "6.4 The Steinberg symbol", "6.7 The Steinberg identity", "6.8 The symbol of a unit and its negative", "6.9 Skew-symmetry …", "8.1 The product of two unit classes and its numerical sign", "8.2", "8.3 Degree-two identification with the classical Matsumoto map" | yes: the symbol, its relations, and the sign `θ₁[a]·θ₁[b]=θ₂({a,b}⁻¹)` | untouched by the change |
| §6.0e (line 665) | K2SymbolsBrauerPartII §§1.1 and 5.5 | yes, "1.1 The ordered Kummer-cup dictionary", "5.5 The product-normalized finite étale Chern comparison" | yes: the ordered cup of Kummer classes and the Chern comparison for m invertible in the field, the cup/Chern sign named | untouched by the change |
| §6.0e (line 665) | EulerSystemsAndKolyvaginSystems Layers 2 and 4, §§4.3, 4.17(c) and 4.20 | yes, "Layer 2: Euler systems", "Layer 4: Descent and bounded errors", "4.3 Rubin's hypotheses, index of divisibility and error terms", "4.17 Rubin's bound with error terms", "4.20 The Kolyvagin system bound" | yes: `Hyp(K,T)` and `Hyp(K,V)`; part (c) of §4.17 passes from the strict Selmer group to the finite one through the singular localization at p with a finite index, as §6.0e applies it | untouched by the change |
| §6.0e (line 665) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes, "R07.P3 Fundamental period sequences with continuous sections" | yes: the continuous sections of the fundamental sequence and its boundary maps | untouched by the change |
| §6.0e (line 665) | ModularCurvesPartII §§3.1–3.5 and 5.17; §§16.2–16.6 | yes, "3.1" to "3.5 Fine loci and bad-level inertia", "5.17 The elliptic opens are the Katz–Mazur level problems", "16.2 The modular abelian variety `A_f`" to "16.6 Oldforms: `A_f` inside `J₁(M)` for N ∣ M" | yes: the open curves `Y_H` with their elliptic curves, `A_f=J₁(N)/B_f`, `V_ℓ(A_f)` free of rank two over `ℚ_ℓ⊗K_f`, the `J₀(N)` quotient | untouched by the change; §16.2 asks N≥5 |
| §6.0e (line 665) | AutomorphicGaloisRepresentations §§6.1–6.2 and 7.5 | yes, "6.1 Weight-two Tate-module decomposition", "6.2 Residual newform representation", "7.5 Ribet–Momose classical large image" | yes: the λ-factors of `V_ℓ(A_f)`, and large image for a non-CM newform of weight k≥2 outside a finite set, with the inner-twist field kept | untouched by the change |
| §6.0e (line 665) | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes, "Layer 1: Ideal lattices and CM realizations", "Layer 2: Polarized lattices and explicit reciprocity", "Layer 3: Class polynomials and generated class fields" | yes: CM realizations with the ideal action, explicit reciprocity and the generated class fields for the CM branch | untouched by the change; read at this head |
| §6.0e (line 665) | ModularSymbolsPadicLFunctions §§0.6–0.7 and 1.1 | yes, "0.6 Duality with the homological symbols", "0.7 Period symbols and the Eichler–Shimura isomorphism", "1.1 Period lines and integral periods" | yes: the period symbol of a cusp form of weight k+2, k≥0, and the one-dimensional period lines `L_f^±` over `K_f` | untouched by the change |
| §6.0e (line 665) | HeightsRationalPointsAndObstructions §1.7 | yes, "1.7 Mordell–Weil" | yes: `A(K)` finitely generated for an abelian variety over a number field, used for "Kummer theory and Mordell–Weil then give rank 0 and finiteness" | untouched by the change |
| §6.0e (line 665) | SelmerIwasawaCohomology §2.12a | yes, "2.12a Abelian Kummer and Sha interfaces" | yes: Kummer maps, Selmer and Sha carriers for abelian varieties over a number field and their isogenies | untouched by the change; read at this head |
| Layer 6 Dependencies (line 1012) | AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes | yes, as above | restates the needs line of §6.0e |

- Change since `dee488e`: 4 insertions and 4 deletions in `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, all four being the ids above; the four lines now agree word for word with `main` (`685e3d5`) in those ids. Against the merge base the folder changes by 18 insertions and 15 deletions, no layer, item or declaration removed.
- Trial merge of this head with `main` at `685e3d5`: clean. Outside the folder the pull request changes only its 23 other roadmap folders (24 READMEs and five Lean files in all, as the description says).
- Source locators checked: 1 (the locator in the changed needs line of §5.0a): Mazur's Step 4 is on the page with running head "Rational Isogenies of Prime Degree 133" (Mazur1978 line 177). No seeded target lies in a changed passage.
- Cross-roadmap citations resolved: 21 (table above): the 4 whose ids changed, read in the suppliers at this head and on `main`, which agree, and the 17 other citations of the needs lines of §5.0a and §6.0e, read in the suppliers at this head.
- Description against the head: read at its full length from the pull request, whose head has since moved to `4321b8e`; that head changes ArithmeticKTheoryPartII, PadicFamilies and SelmerIwasawaCohomology only, not this folder. Its sentences on this folder hold: no gap token in this README (0 occurrences), #4629 no longer conflicts here (only in ComplexMultiplicationAndExplicitReciprocity), #5337 conflicts in EllipticCurveModularityPartII and KatoEulerSystems and the paragraph states the order rule. The description has no summary block.
- Two adders of one id: SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856; the second to merge renumbers its addition and its citations (the description says so).
- Dependency check: `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass on this head.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else; the file is unchanged since `dee488e`.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); Hecke operators on the Jacobians of the mixed Borel and Cartan-normalizer curves: owner this roadmap §6.4, built on ModularCurvesPartII §§13.1–13.2; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e at this head, which #5337 would move and the description says so; nothing else shared.

Source independence: changed passages only, 4 lines changed, each by a section id alone, so no prose to compare (0 passages, 0 sources); largest share Kato2004, about 20 of some 85 locators by a pattern count, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
