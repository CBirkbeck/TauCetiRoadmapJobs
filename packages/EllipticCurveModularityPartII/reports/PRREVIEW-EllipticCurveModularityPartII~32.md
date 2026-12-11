# Review of EllipticCurveModularityPartII (pull request #5337 at 7659f44)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `45dc7df`. Every changed sentence of §6.0e, the Layer 6 Dependencies, the downstream consumers, the scope paragraph and the supplier contracts was read against the sections of KatoEulerSystems, NonordinaryCMSpecialValues and ModularIwasawaMainConjecturesPartII it now cites, at this head, and against Kato's Theorems 9.5–9.7 and 12.5. Two findings: the step from the reciprocity law to the central L-value is attributed to KatoEulerSystems §3a.4, which stops at the modular form, and the rank-zero theorem of §6.0e is now also proved, as a special case, by the supplier KatoEulerSystems §7.9 that this roadmap consumes, with neither citing the other. Three small corrections and one format note, none blocking; nothing for the human reviewers.

## R01 (P2) — KatoEulerSystems §3a.4 gives a modular form, not the central L-value that §6.0e takes from it

In §6.0e (README line 661) the changed sentence reads "For m=1 identify the projected dual-exponential value, paired with the fixed Betti/de Rham comparison, with the central L-value and its Euler and smoothing factors (KatoEulerSystems §3a.4; Kato, Theorems 9.6–9.7 …)". An implementer who follows the `*Needs:*` line (line 665: KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4) reaches the labelled zeta form in `S(f) ⊗ ℚ(ζ_m)` and has no input that turns its period into `L(f,1)`: that is a separate theorem (the Rankin–Selberg evaluation, Kato Theorem 6.6(1)), and the nonvanishing that the descent needs rests on it.

KatoEulerSystems §3a.4 at this head states only that the semilocal dual exponential sends the labelled class to "the labelled smoothed Eisenstein zeta form of §3.3", and on the newform quotient to `c,d-z_m(f,r,r′,ξ,S)`; Kato's Theorems 9.6 and 9.7 (pp. 188–189) say the same and no more. The L-value is KatoEulerSystems §3.3 (its period formula, `∑_b χ(b) per_f(σ_b z_m(f,r,r′,ξ,S))^± = L_S(f*,χ,r)·(2πi)^(k−r−1)·δ(f,r′,ξ)^±`, with the smoothing factors for the c,d version), or §5.3 for the canonical map, which is the content of the Theorem 12.5(1) the sentence also cites. At k=2, r=1, m=1, χ=1 the sign is +, the power of 2πi is 0, and for an `SL₂(ℤ)` label with c=5, d=7 the smoothing factor is 20·42=840. Neither §3.3 nor §5.3 is cited anywhere in this README.

The smallest repair: add KatoEulerSystems §3.3 (the period formula at k=2, r=r′=1, with its `δ(f,1,ξ)` and smoothing factors) to the parenthesis at line 661, to the `*Needs:*` line of §6.0e, to the Layer 6 Dependencies (line 1010) and to the contract "From KatoEulerSystems"; or cite §5.3 at n=0, r=1, χ=1 in its place if the canonical map is meant.

## R02 (P2) — The rank-zero theorem of §6.0e is now a special case of the supplier section KatoEulerSystems §7.9, and each roadmap presents it as its own

The scope paragraph (README line 1026, changed) says "Section 6.0e specializes those inputs at k=2, r=r′=1 and owns … the unconditional modular abelian rank-zero application", and §6.0e proves it by its own descent from the classes of KatoEulerSystems §§0.0, 2.0 and 3a.3–3a.4. KatoEulerSystems is now a supplier of this roadmap, and at this head its §7.9 proves Kato's Corollary 14.3 for every abelian variety isogenous to a product of `A_f` (finiteness of `A(K)^(χ)` when `L(A,χ,1) ≠ 0`), with a `*Needs:*` line that does not name this roadmap; it says of the finiteness of `A_f(ℚ)` for trivial character that it "is the case `m = 1` of the character-part signature below" (KatoEulerSystems README line 2913). On `main` KatoEulerSystems had a contract "From EllipticCurveModularityPartII" taking that case from §6.0e; this pull request removes it. So after the merge two roadmaps prove the same statement by two routes, one of them a supplier of the other, and a reader cannot tell which proof the library is to carry.

The repair keeps §6.0e and its statement under its id. Either derive the finiteness from KatoEulerSystems §7.9 at K=ℚ, χ=1 (add §7.9 to the `*Needs:*` line and to the contract, and keep as §6.0e's own work the cup/Chern sign and Tate-module duality comparisons, which §7.9 does not state), and change "owns … the unconditional modular abelian rank-zero application" in the scope paragraph and in the line "Target §6.0e (modular-rank-zero)" (line 1159) to say that it is that case of §7.9; or, if the independent descent is to stay, say in the scope paragraph that the statement is the case K=ℚ, χ=1 of KatoEulerSystems §7.9 and what the second route is kept for. With the first option R01 is settled as well, since §7.9 rests on §5.3.

## C01 — The Checks on the labelled classes now stand under the heading for the complex-multiplication suppliers

The new subsection "From NonordinaryCMSpecialValues and ModularIwasawaMainConjecturesPartII" (line 1072) was inserted between the contract "From KatoEulerSystems" and the four Checks that belong to it (lines 1076–1081: the auxiliary levels (14,70) and (28,140), the matrix label, the conductor m=4, and m=N=1 at p=2,3). They test the domain of KatoEulerSystems §2.0 and say nothing about elliptic units, so a reader takes them for Checks of the wrong contract. Moving the new subsection below the Checks block repairs it; the Checks themselves are true against §2.0 (values in the report on the board).

## C02 — The description does not say which suppliers this roadmap gains and loses

The description says of this folder only that it "consumes the labelled classes and reciprocity directly" and that its references "cite the KatoEulerSystems sections directly". The head also removes PadicFamilies as a supplier (the heading "From TauCetiRoadmap.PadicFamilies" and every citation of its §§4.0.1–4.0.3 are gone), adds NonordinaryCMSpecialValues §2.6 and ModularIwasawaMainConjecturesPartII §§7.5–7.9 and 8.4 as suppliers of the CM case of §6.0e, and replaces the two declared contracts on PadicFamilies for the labelled pushforward and its reciprocity by citations of KatoEulerSystems §§2.0 and 3a.4. A sentence saying so would be right, for example: "EllipticCurveModularityPartII no longer cites PadicFamilies; §6.0e takes the classes and reciprocity from KatoEulerSystems §§0.0, 2.0 and 3a.3–3a.4, which closes its two declared contracts on PadicFamilies, and its CM input from NonordinaryCMSpecialValues §2.6 and ModularIwasawaMainConjecturesPartII §§7.5–7.9 and 8.4."

## C03 — Untouched text: the contract at README line 1143 still declares `gap:mixed-modular-jacobians` on ModularCurvesPartII

Inherited from `main`, not touched by this change, and not blocking. The repair, for a separate pull request: state the Jacobians over ℚ of the mixed Borel and Cartan-normalizer curves, with their pull-push `T_n` for n prime to p, as a new section at the end of ModularCurvesPartII Layer 13, and cite it in place of the token.

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Line 661 cites "Theorem 12.5(1), pp. 221–222". Part (1) ends on p. 221 (Kato2004 lines 4052–4071, running head 221 at line 4038; p. 222 begins at part (3)); "p. 221" would match KatoEulerSystems §5.3.

## Previous findings

The previous review read this folder in another pull request, whose text of §6.0e differs from this one; it had no finding. Its remarks:

- C01 (inherited gap on ModularCurvesPartII) — not repaired: "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)" at line 1143; untouched text, C03 above.
- N01 (pp. 221–222) — not repaired: "Theorem 12.5(1), pp. 221–222" at line 661; N01 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e, three Euler operators (line 659) against KatoEulerSystems §3a.3 and Kato Theorem 9.5 | k=2, r=1; p=7, A_p=2, B_p=1 | README: 1, 1−A/p, 1−A/p+B/p = 1, 5/7, 6/7. §3a.3: p^(−r)=1/7, p^(k−1−2r)=1/7: same. Kato2004 lines 2797–2804: same three cases | match |
| Hypotheses of §3a.3 at (r,r′)=(1,1) (line 1066) | k=2 | r=k−1=1 holds; excluded pair (k−2,k−1)=(0,1)≠(1,1), so M≥2 not needed; prime(M)⊆prime(N) kept | match |
| Raw domain (lines 672, 1066) against §0.0 | p=7, c=5, d=11; (M,N)=(1,5), (2,5) | gcd(5,42)=1, gcd(11,210)=1, M+N=6; prime(1)=∅⊆{5}. M=2: gcd(5,84)=1, {2}⊄{5}. Symbols on (7,35): both ≥2 | match |
| Twist and degree (line 672) | k=2, r=1 | §0.0: twist k−r=1, local system degree k−2=0, 0!=1; README: W(1), no factorial | match |
| Labelled domain (line 1068) against §2.0 | p=7, N=5, m=2, S={2,7}, c=5, d=11, ξ=0(1) | (14,70): 2∣14, 5∣70, 14∣70, prime(14)=S, prime(70)=S∪{5}, L≥4; (28,140) likewise. gcd(55,6)=gcd(11,5)=1 | match; Checks true |
| Matrix label Check (line 1079) against §2.0 | same data; S={2,5,7}, c=13 | prime(mN)={2,5}⊄{2,7}: fails; with S∋5, c=5∈S fails; c=13: gcd(143,6)=1, L=70,140 have prime set S | true |
| m=N=1 Check (line 1081) | p=2: (4,4); p=3: (3,9) | prime(4)={2}=S, L=4≥4; prime(9)={3}, L=9; gcd(35,6)=1; M+L=8, 12 ≥5 | true |
| L-value at m=1 (line 661) against §§3a.4, 3.3, 5.3 | k=2, r=1, χ=1 | §3a.4: form in `S(f)⊗ℚ(ζ_m)`, no L-value. §3.3: L_S(f*,1)·(2πi)⁰·δ⁺, smoothing 20·42 at c=5, d=7 | R01 |
| Rank zero of A_f(ℚ) (lines 647, 1026, 1159) against KatoEulerSystems §7.9 | K=ℚ, χ=1, trivial character | §7.9: A(K)^(χ) finite if L(A,χ,1)≠0, Needs without this roadmap; §6.0e: A_f(ℚ) finite if L(f,1)≠0 | same statement twice: R02 |
| CM input (lines 663, 1074) | NonordinaryCMSpecialValues §2.6; ModularIwasawaMainConjecturesPartII §§7.5–7.9, 8.4 | §2.6: Σχ(σ)per = L_pf(ψ̄,χ,r)γ, Kato Prop. 15.9; §§7.5–7.6 descent (15.13–15.14); §8.4: elliptic units ↦ z_γ′(f) (15.16) | sections state what is used |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e (lines 649, 665) | KatoEulerSystems §0.0 | yes | yes: theta units, ordered symbols, Chern moments, trace and conductor relations, M,N≥1, M+N≥5, gcd conditions | |
| §6.0e (lines 661, 665) | KatoEulerSystems §2.0 | yes | yes: labelled class and newform projection on the stated label, level and smoothing domain; auxiliary independence | |
| §6.0e (lines 659, 665, 672) | KatoEulerSystems §3a.3 | yes | yes: two-index reciprocity, three Euler operators, prime(M)⊆prime(N) | |
| §6.0e (lines 661, 665) | KatoEulerSystems §3a.4 | yes | partly: the modular-form value; not the L-value | R01 |
| §6.0e (lines 663, 665) | NonordinaryCMSpecialValues §2.6 | yes | yes: elliptic-unit reciprocity | |
| §6.0e (lines 663, 665) | ModularIwasawaMainConjecturesPartII §§7.5–7.9 | yes | yes: descent lemmas, length lemma, generation at height zero, lattice inequality | |
| §6.0e (lines 663, 665) | ModularIwasawaMainConjecturesPartII §8.4 | yes | yes: elliptic units become the modular zeta elements | |
| §6.0e (line 665) | SchemeKTheoryOperations §§2.2–2.4, 3.6, 6.1 | yes | yes: derived pullback, proper transfers, base change and projection formulas, unit loops and DVR boundaries, products | part of the Needs line the change keeps |
| §6.0e (line 665) | K2SymbolsBrauer §§6.4, 6.7–6.9, 8.1–8.3 | yes | yes: Steinberg symbol and its identities, the product of two unit classes with its sign, the Milnor-to-Quillen map and its Matsumoto comparison | kept part |
| §6.0e (lines 653, 665) | K2SymbolsBrauerPartII §§1.1, 5.5 | yes | yes: ordered Kummer-cup dictionary; product-normalized finite étale Chern comparison for every field and m invertible | kept part |
| §6.0e (line 665) | EulerSystemsAndKolyvaginSystems Layers 2 and 4, §§4.3, 4.17(c), 4.20 | yes | yes: Euler systems; Hyp(K,T) and Hyp(K,V), index of divisibility; passage from the strict Selmer group when the singular localization is nonzero; Kolyvagin-system bound | kept part |
| §6.0e (line 665) | AlgebraicModularFormsAndSerreWeights §§R15.5A.1–R15.5A.2 | yes (its §§6.1, 6.2 under those identifiers) | yes: the rank-two cohomological summand with its realizations; the eigenform representation, ℓ dividing the level allowed | kept part |
| §6.0e (line 665) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes | yes: fundamental period sequences with continuous sections | kept part |
| §6.0e (line 665) | ModularCurvesPartII §§3.1–3.5, 5.17 | yes | yes: integral level structures and stacks, fine loci, elliptic opens as Katz–Mazur level problems with the universal curve | kept part |
| §6.0e (line 665) | ModularCurvesPartII §§16.2–16.6 | yes | yes: A_f for N≥5, rank two over ℚ_ℓ⊗K_f, differentials, the J₀(N) quotient for trivial character, oldform factors | kept part |
| §6.0e (line 665) | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes | yes: Tate-module decomposition along λ, residual newform representation, Ribet–Momose large image for non-CM newforms | kept part |
| §6.0e (line 665) | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes | yes: ideal lattices and CM realizations, explicit reciprocity, generated class fields | kept part |
| §6.0e (line 665) | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes | yes: duality with homological symbols, period symbols and Eichler–Shimura, period lines and integral periods | kept part |
| §6.0e (line 665) | HeightsRationalPointsAndObstructions §1.7 | yes | yes: Mordell–Weil over a number field, finite torsion | kept part |
| §6.0e (line 665) | SelmerIwasawaCohomology §2.12a | yes | yes: abelian Kummer, Selmer and Sha carriers for an isogeny over a number field | kept part |
| Layer 6 Dependencies (line 1010) | the same seven | yes | as above | |
| Downstream consumers (line 1016) | KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4 as used by ModularIwasawaMainConjectures | yes | yes: that README cites §§0.0, 3a.3–3a.4 and Layer 2 | |
| Scope (line 1026) | KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4; the two CM roadmaps | yes | yes | ownership: R02 |
| Contract "From KatoEulerSystems" (lines 1066–1070) | KatoEulerSystems §§0.0, 2.0, 3a.1–3a.4 | yes | yes; §3a.1 has the finite p-basis calculation | |
| Contract (line 1101) | KatoEulerSystems §3a.3 | yes | yes, through its §§3a.1–3a.2 | |
| Target line (line 1159) | KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4 | yes | as above | R01, R02 |

- Source locators checked against the text: 4 (Kato Theorems 9.5, 9.6, 9.7 at Kato2004 lines 2797–2820, pp. 188–189; Theorem 12.5 at lines 4052–4079, pp. 221–222). No target of the seeded sample lies in a changed passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 10 sections (KatoEulerSystems §§0.0, 2.0, 3a.1–3a.4, 3.3, 5.3, 7.9; NonordinaryCMSpecialValues §2.6; ModularIwasawaMainConjecturesPartII §§7.5–7.9, 8.4), each opened; the 12 further roadmaps the kept part of the §6.0e Needs line cites were opened on `main` at each cited section (rows above). All three roadmaps are on `main`. None of NonordinaryCMSpecialValues, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, PadicFamilies, LocalExplicitReciprocity names this roadmap; KatoEulerSystems names it four times, as a consumer.
- Dependency check: `depcheck: 28 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only; the one inherited gap is C03.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else. The file is unchanged against `main`, so no declaration was added, removed or restated, and the one-tactic probe and the downstream-use check of a full review were not repeated.
- Record: the README at the merge base has 6 layers; the head keeps all six with their titles; no item removed. One contract heading replaced ("From TauCetiRoadmap.PadicFamilies" by "From KatoEulerSystems") and one added.
- Outside the folder: only the seven other roadmap folders of the pull request.
- Title and description against the head: the two sentences about this folder are true; C02 lists what they leave out. The order against the other open pull requests that change this README is stated ("the branch that lands second in each pair", and separately for the gap-closing pull request).

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty) as far as the change touches them: nothing shared there; for the changed passages KatoEulerSystems: the two-index and labelled classes and their reciprocity: owner KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4, cited here; finiteness of `A_f(ℚ)` when `L(f,1)≠0`: stated by both KatoEulerSystems §7.9 and this roadmap §6.0e (R02). Three other open pull requests conflict textually in this README; the description states the order for each.

Source independence: changed passages only, 6 passages (lines 649, 659, 661, 663, 1066, 1070) compared with 1 source (Kato2004, at Theorems 9.5–9.7 and 12.5), none shared; largest share Lemos2017 and Kato2004, 8 and 7 of 41 parenthesised locators by a pattern count; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2 and Corollary 14.3), the input of Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
