# Review of EllipticCurveModularityPartII (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 97 changed lines since `5ae70eb`. The change is the merge of `main`, which brings in the rewriting of §6.0e and of its supplier contracts: the rank-zero theorem for `A_f(ℚ)` is now the case K = ℚ, χ = 1 of KatoEulerSystems §7.9, with ModularIwasawaMainConjecturesPartII §8.7a for CM forms, and the classes and reciprocity laws are cited from KatoEulerSystems §§0.0, 2.0, 3.3 and 3a.3–3a.4. Every new citation resolves and states what is used, the new Kato locators are right, and the description already says so. No finding and no small correction; two format notes, one carried. Nothing is left for the human reviewers.

## N01 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

The needs line of §6.4 (line 801) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, while the section's "geometrically connected over ℚ, since the determinant is surjective on their level subgroups" is the criterion of §5.12. Adding it would let an implementer find it. Carried from the previous two reviews.

## N02 — One contract sentence still speaks of a descent that §6.0e no longer performs

Line 1108 says that §6.0e identifies the weight-two specialization "with the Tate-module realization used for descent". At this head §6.0e deduces finiteness from KatoEulerSystems §7.9 and runs no descent of its own; "used in KatoEulerSystems §7.9" would match. The sentence is as on `main`.

## Previous findings

The previous report had no finding and no small correction; its format notes:

- N01 — repaired: line 663 reads "Theorem 12.5(1), p. 221"; "pp. 221–222" occurs nowhere in the README.
- N02 — not repaired: the needs line of §6.4 (line 801) lists ModularCurvesPartII §3.9, §5.15, §9.5 and §§13.1–13.3, not §5.12; N01 above.
- N03 — repaired: `§H3.6` and `§§R15.5A.1–R15.5A.2` occur nowhere; the scope paragraph and the contracts write §3.6 and §§6.1–6.2.

## Verified sound

The diff since `5ae70eb` changes the route and the citations of §6.0e and the contracts that restate them; the statement of §6.0e (modular-rank-zero) is unchanged.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e, `A_f(ℚ)` finite when `L(f,1)≠0`, as KatoEulerSystems §7.9 at K = ℚ, χ = 1 | k=2, r=1=k/2; G trivial; 11a1; 37a1 | `I_χ`=0 in ℤ[G]=ℤ, so `A(ℚ)^(χ)=A(ℚ)`; `L(A,1)=∏L(f^σ,1)`; 11a1: L≈0.2538≠0, E(ℚ)=ℤ/5; 37a1: L=0, rank 1 | §7.9 part (2) and its Corollary 14.3 target cover it; hypothesis needed; conjugate nonvanishing is §6.0e's first step |
| §6.0e, non-CM and CM branches | admissible place; CM | §7.9: admissibility for all but finitely many p; CM inputs assumed there and supplied by ModularIwasawaMainConjecturesPartII §8.7a ("Corollary 14.3 for the CM factors") | both branches owned; no circularity (§8.7a needs KatoEulerSystems §§7.2, 7.3a, 7.9 only) |
| §6.0e, three Euler operators at k=2, r=r′=1 (KatoEulerSystems §3a.3) | p=7, A_p=2, B_p=1 | `p^(−r)`=1/7, `p^(k−1−2r)`=1/7: 1; 1−2/7=5/7; 1−2/7+1/7=6/7 | as the Check states; §3a.3's side conditions hold at (1,1): one of r,r′ is k−1=1, (k−2,k−1)=(0,1)≠(1,1) |
| §6.0e Check, theta divisor `c²[0]−[c]⁎[0]` (KatoEulerSystems §0.0) | c=5 | order 25−1=24 at 0; −1 at 24 other 5-torsion points; degree 0 | agrees with §0.0's own Check |
| Contract "From KatoEulerSystems", label domain of §2.0, first Check | p=7, N=5, m=2, S={2,7}, c=5, d=11, ξ=0(1) | gcd(55,6)=gcd(11,5)=1; {5,11}∩S=∅; (14,70): 2∣14, 5∣70, 14∣70, prime(14)=S, prime(70)=S∪{5}; (28,140) same | true; raw (2,5): 2∤5 fails prime(M)⊆prime(N) |
| Same contract, matrix label and small primes | ξ=1, S={2,5,7}, c=13; m=4; m=N=1, p=2,3 | prime(mN)={2,5}⊄{2,7}; gcd(143,6)=1, prime(70)=prime(140)=S; 4∣28, 28∣140, 56∣280; (4,4): prime=S={2}, L≥4; (3,9): 3∣9, prime={3} | true as stated |

The rows for the untouched statements stand as in the previous review, of `5ae70eb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e (line 670) | KatoEulerSystems §0.0 | yes, "0.0 Geometric classes, moments and norm relations" | yes: theta unit with divisor `c²[0]−[c]⁎[0]`, ordered symbols, zeta classes for M,N≥1, M+N≥5, k≥2, conductor norm factors | new citation; read at this head |
| §6.0e | KatoEulerSystems §2.0 | yes, "2.0 Labelled classes at conductor m" | yes: labels `a(A)` and `SL₂(ℤ)` with S, c, d as the contract writes them; auxiliary levels (M,L) | kept from the previous head |
| §6.0e | KatoEulerSystems §3.3 | yes, "3.3 Eisenstein zeta forms and Betti periods" | yes: period map and the L-value formula of Kato Theorem 6.6(1) | new citation |
| §6.0e | KatoEulerSystems §§3a.3–3a.4 | yes, "3a.3 The two-index reciprocity law and the three Euler operators", "3a.4 Labelled classes and the eigenform formula" | yes: `1≤r,r′≤k−1`, one of them k−1, prime(M)⊆prime(N), the three factors; labelled dual exponential and its eigenform projection | new citation |
| §6.0e | KatoEulerSystems §7.9 | yes, "7.9 Finiteness of Selmer groups over abelian fields" | yes: `A(K)^(χ)` finite for A isogenous to a product of `A_f`, `L(A,χ,1)≠0`, at an admissible p; CM inputs named | new citation; replaces §§4.1, 5.1, 5.3 and EulerSystemsAndKolyvaginSystems |
| §6.0e | ModularIwasawaMainConjecturesPartII §8.7a | yes, "8.7a CM finiteness and ordinary Selmer consequences" | yes: Corollary 14.3 for the CM factors at weight two, unconditionally | new citation; on `main` |
| §6.0e | SchemeKTheoryOperations §§2.2–2.4, 3.6, 6.1 | yes, all five headings | yes, as in the previous review | untouched |
| §6.0e | K2SymbolsBrauer §§6.4, 6.7–6.9, 8.1–8.3 | yes, all seven headings | yes, as in the previous review | untouched |
| §6.0e | K2SymbolsBrauerPartII §§1.1, 5.5 | yes | yes: ordered Kummer cup and the Chern sign | untouched |
| §6.0e | AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes | yes: rank-two summand and eigenforms of weight ≥2 | untouched |
| §6.0e | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes | yes | untouched |
| §6.0e | ModularCurvesPartII §§3.1–3.5, 5.17, 16.2–16.6 | yes | yes | untouched |
| §6.0e | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes | yes: Tate-module decomposition, large image | untouched |
| §6.0e | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes | yes | untouched; one of this pull request's own folders |
| §6.0e | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes | yes: period symbols and period lines | untouched |
| §6.0e | HeightsRationalPointsAndObstructions §1.7; SelmerIwasawaCohomology §2.12a | yes, "1.7 Mordell–Weil", "2.12a Abelian Kummer and Sha interfaces" | yes | untouched |
| Layer 6 Dependencies (line 1018), scope (lines 1024, 1034), contracts (lines 1072–1092, 1108, 1166) | KatoEulerSystems §§0.0, 2.0, 3.3, 3a.1–3a.4, 7.9; ModularIwasawaMainConjecturesPartII §8.7a | yes, as above; "3a.1 The local symbol calculation over the completed modular function field", "3a.2 Comparison of the local and modular dual exponentials" | yes | restate the needs line of §6.0e |

- Change since `5ae70eb`: `README.md` 44 lines, `Suggested.lean` 8 lines (one docstring sentence, no declaration), `PROGRESS.md` and `STATUS.md` as on `main`. Against `main` the folder differs by 8 insertions and 6 deletions only (§6.4, its contract, one scope clause, the docstring sentence); no layer, item or declaration removed.
- Source locators checked: 4, in Kato2004. Theorem 6.6(1) is the period formula for the zeta elements (line 1827, page headed 163); Theorems 9.5–9.6 on p. 188 and 9.7 on p. 189 (lines 2797–2815); Theorem 12.5(1) on p. 221 (lines 4038–4071); §5.2 and §6.3 define the labelled and the projected zeta elements (lines 1430, 1750). No seeded target lies in a changed passage.
- Cross-roadmap citations resolved: 17 rows above, the 6 new ones read in the supplier text at this head, the rest by their headings at this head.
- Description against the head: its sentences on this folder hold ("closed on `main`, which cites KatoEulerSystems §2.0 … and §3a.4"; "One docstring sentence in `EllipticCurveModularityPartII/Suggested.lean` names the sections of KatoEulerSystems and ModularIwasawaMainConjecturesPartII"); 0 gap tokens in the README.
- Overlaps: #4629 conflicts with this pull request only in ComplexMultiplicationAndExplicitReciprocity; #5417 merges cleanly; SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856, and the second to merge renumbers its addition and its citations.
- Dependency check: `depcheck: 29 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass on this head.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); rank zero of `A_f(ℚ)`: the general theorem is owned by KatoEulerSystems §7.9, the case K = ℚ, χ = 1 with its sign and duality comparisons by this roadmap §6.0e, and KatoEulerSystems' scope says the same; Hecke operators on the Jacobians of the mixed curves: owner this roadmap §6.4; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (Kato2004, at Theorems 6.6, 9.5 and 9.6–9.7), none shared beyond the formulas; largest share Kato2004, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2) and Corollary 14.3), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
