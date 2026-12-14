# Review of EllipticCurveModularityPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 88 lines changed since `0c812c7`. All of them come from merging `main` into the branch: §6.0e and its contracts now take Kato's classes, reciprocity and rank-zero theorem from KatoEulerSystems and the CM case from ModularIwasawaMainConjecturesPartII, as on `main`, and the pull request's own change to this folder is still the one line that cites EllipticCurveModularity §R29.3.5. Every new supplier citation resolves and states what §6.0e uses, and two of the three inherited supplier gaps are closed by the merge. There are no findings; one small correction and one format note remain, both on untouched text and neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: one supplier gap inherited from `main` remains in the contracts

This is not raised against this pull request and does not block. The contract on ModularCurvesPartII still reads "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)" (line 1148), so the Jacobians of the mixed Borel and Cartan-normalizer curves with their prime-to-p Hecke correspondences, which §6.4 uses, have no stated owner section. The repair is to state them, either as a new section at the end of Layer 13 of ModularCurvesPartII or as a target of §6.4 here that derives them from ModularCurvesPartII §§13.1–13.2, and to cite that in place of the token. The open gap-closing revision of this README (#5277) does the second; it merges with this head without conflict in this folder, so this pull request needs no change.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.6 is written §H3.6 in two places

The `*Needs:*` line of §5.0a (line 475) and the Layer 5 Dependencies (line 569) say §3.6, which is the heading that roadmap has; the scope paragraph (line 1034) and the contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1094) say §H3.6. One spelling throughout would read better.

## Questions for the author

- The description says "After merging main on 2026-12-08 the tree has 446 unresolved and 2 cycles before and after". The head merges `main` again on 2026-12-14. Do the two counts still hold at this head? The section checker is not in the tree at this head, so I could not recompute them.

<details><summary>What was checked</summary>

- Earlier findings: the previous review, of `0c812c7`, had no findings. Its C01 (three inherited gaps) is partly repaired by the merge of `main`: `gap:kato-labelled-pushforward` and `gap:kato-labelled-reciprocity` are gone, and one gap remains (C01 above). Its N01 is not repaired (N01 above).
- The change: `git diff origin/main HEAD` on this folder is one line (the `elliptic-modularity` contract, as reviewed before); the other 87 changed lines are `main`'s text.
- Automatic checks: all passed. The bare `import Mathlib` is a note about form. The inherited gap is C01.
- Supplier order: the dependency check (every supplier this roadmap names must be on `main` or earlier in the merge order, with no cycle) read 24 roadmaps and 124 edges and reported 0 problems; no UPWARD or CYCLE line. KatoEulerSystems and ModularIwasawaMainConjecturesPartII are on `main`; their mentions of §6.0e here are consumer notes, not `*Needs:*` edges.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` (unchanged): 17 `declaration uses sorry` warnings and nothing else.
- The seeded sample: one of its 15 targets, §6.0e, lies in the changed passages and was checked against Kato's text; the other 14 are untouched.
- Overlaps: #5277 and #5417 also change this README and both merge with this head without conflict in this folder (the conflict of #5277 is in ComplexMultiplicationAndExplicitReciprocity, which has its own review). No id this README cites is dropped by an open pull request.
- Not verifiable: none.

</details>

## Previous findings

- (The previous report has no R findings.) C01 — partly repaired: lines 649–670 and 1070–1079 cite KatoEulerSystems §§0.0, 2.0, 3.3, 3a.3–3a.4, 7.9; "gap:mixed-modular-jacobians" stays at line 1148.
- N01 — not repaired: "ImaginaryQuadraticClassNumber §H3.6" at lines 1034 and 1094, "§3.6" at lines 475 and 569.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e, three Euler operators at k=2, r=r′=1 (line 659) against KatoEulerSystems §3a.3 | p=7, A_p=2, B_p=1 | §3a.3: 1; 1−p^(−r)A_p; 1−p^(−r)A_p+p^(k−1−2r)B_p → 1, 5/7, 6/7. README Check (line 678): 1, 5/7, 6/7 | agree |
| §6.0e Check, raw support condition (line 678) | p=7, c=5, d=11; (M,N)=(1,5), (2,5) | gcd(5,42)=1, gcd(11,210)=1, M+N=6≥5, prime(1)⊆{5}: holds. (2,5): gcd(5,84)=1 but 2∤5: fails | Check true |
| Contract: "M≥2 for (r,r′)=(k−2,k−1) does not apply" (line 1072) | k=2 | (k−2,k−1)=(0,1)≠(1,1); §3a.3 also needs r≥1, so (0,1) is outside its range | true |
| §6.0e rank zero from KatoEulerSystems §7.9 at K=ℚ, χ=1 | A_f, L(f,1)≠0; d=[K_f:ℚ]>1 | §7.9: χ-part of A(K) finite when L(A,χ,1)≠0; L(A_f,1)=∏_σ L(f^σ,1), nonzero by the embedding step of §6.0e | supported; Kato Cor. 14.3(2), p. 235 |
| §6.0e, CM case | f with CM | §7.9 is conditional on CM inputs; ModularIwasawaMainConjecturesPartII §8.7a supplies them: "Corollary 14.3 for the CM factors" | supported |
| Twist and degree at k=2, r=1 | — | twist k−r=1; Sym degree k−2=0; §0.0: twist k−r, weight k−2 local system | agree |

The rows of the previous review for untouched statements stand as in that review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e | KatoEulerSystems §0.0 | yes, "Geometric classes, moments and norm relations" | yes: theta/Siegel units, ordered symbols, classes for M,N≥1, M+N≥5, gcd(c,6pM)=gcd(d,6pN)=1, norm factors | symbols need M,N≥2, as the contract says |
| §6.0e | KatoEulerSystems §2.0 | yes, "Labelled classes at conductor m" | yes: labels a(A) and SL₂(ℤ), S, c,d with (cd,6)=(d,N)=1 | Kato (5.1.1), (8.1.2) |
| §6.0e | KatoEulerSystems §3.3 | yes, "Eisenstein zeta forms and Betti periods" | yes: S(f), period map, Kato 6.3–6.5 | |
| §6.0e | KatoEulerSystems §3a.3 | yes, "The two-index reciprocity law and the three Euler operators" | yes: prime(M)⊆prime(N), three operators | Kato Thm 9.5 |
| §6.0e | KatoEulerSystems §3a.4 | yes, "Labelled classes and the eigenform formula" | yes: dual exponential of labelled class, eigenform quotient | Kato Thms 9.6–9.7 |
| §6.0e | KatoEulerSystems §7.9 | yes, "Finiteness of Selmer groups over abelian fields" | yes: names the K=ℚ, χ=1 Mordell–Weil conclusion as used by §6.0e | |
| §6.0e | ModularIwasawaMainConjecturesPartII §8.7a | yes, "CM finiteness and ordinary Selmer consequences" | yes: Corollary 14.3 for CM factors | |
| §6.0e | AlgebraicModularFormsAndSerreWeights §§6.1–6.2 | yes, "The classical rank-two cohomological summand", "Classical eigenforms of weight at least two" | yes: étale and de Rham coefficient realizations, eigenform projection | |
| §6.0e | SchemeKTheoryOperations §§2.2–2.4, 3.6, 6.1 | yes, "Derived pullback and its spectrum maps", "Proper images and transfers", "Base change and projection formulas", "Unit loops, DVR boundaries and specialization", "Tensor, external and relative products" | yes: pullback, transfer for proper perfect maps, projection formula, unit classes λ_A, products | finite locally free transfers are proper perfect |
| §6.0e | K2SymbolsBrauer §§6.4, 6.7–6.9, 8.1–8.3 | yes, "The Steinberg symbol", "The Steinberg identity", "The symbol of a unit and its negative", "Skew-symmetry…", "The product of two unit classes and its numerical sign", "The graded map from Milnor to Quillen K-theory", "Degree-two identification with the classical Matsumoto map" | yes: ordered symbols, skew-symmetry, product-normalized θ₂♮ | |
| §6.0e | K2SymbolsBrauerPartII §§1.1, 5.5 | yes, "The ordered Kummer-cup dictionary", "The product-normalized finite étale Chern comparison" | yes: Kummer cup of ordered units; cup = −c₂,₂ on the reduction of θ₂♮, any field F, m invertible | the sign of the {3,7} Check at m=3 |
| §6.0e | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes, "Fundamental period sequences with continuous sections" | yes: fundamental exact sequence and its boundary maps | |
| §6.0e | ModularCurvesPartII §§3.1–3.5, 5.17 | yes, "Integral full, point and cyclic level structures" … "Fine loci and bad-level inertia"; "The elliptic opens are the Katz–Mazur level problems" | yes: level structures, open curves Y_H as moduli of elliptic curves with level structure | |
| §6.0e | ModularCurvesPartII §§16.2–16.6 | yes, "The modular abelian variety `A_f`", "Tate module and Shimura's dimension theorem", "Differentials on `A_f`", "Trivial character: the quotient of `J₀(N)`", "Oldforms: `A_f` inside `J₁(M)` for N \| M" | yes: A_f, dim A_f=[K_f:ℚ], rank-two Tate module, J₀(N) quotient | §§16.2, 16.5 assume N≥5; no weight-two trivial-character newform has level below 11 |
| §6.0e | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes, "Weight-two Tate-module decomposition", "Residual newform representation", "Ribet–Momose classical large image" | yes: V_ℓ(A_f) split along λ\|ℓ; non-CM image contains a conjugate of SL₂(𝔽_ℓ) for almost all ℓ | |
| §6.0e | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes, "Ideal lattices and CM realizations", "Polarized lattices and explicit reciprocity", "Class polynomials and generated class fields" | yes: CM curves, ideal action, class fields | cited by layer, not by section |
| §6.0e | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes, "Duality with the homological symbols", "Period symbols and the Eichler–Shimura isomorphism", "Period lines and integral periods" | yes: period symbol of a cusp form, period lines, algebraic periods | |
| §6.0e | HeightsRationalPointsAndObstructions §1.7 | yes, "Mordell–Weil" | yes: A(K) finitely generated over a number field | the ℚ/ℤ Check |
| §6.0e | SelmerIwasawaCohomology §2.12a | yes, "Abelian Kummer and Sha interfaces" | yes: Kummer, Selmer and Sha carriers for abelian varieties and isogenies over number fields | |
| Layer 6 Dependencies; Downstream consumers; Scope; contracts "From KatoEulerSystems", "From ModularIwasawaMainConjecturesPartII"; target line for §6.0e | the same seven sections, and KatoEulerSystems §§3a.1–3a.2 | yes | yes | §§3a.1–3a.2: local symbol calculation, comparison of dual exponentials |
| contract on AlgebraicModularFormsAndSerreWeights (line 1106) | §§6.1–6.2 | yes, "The classical rank-two cohomological summand", "Classical eigenforms of weight at least two" | yes: étale and de Rham realizations, primitive projector | KatoEulerSystems §0.0 uses §6.2 the same way |
| contract `elliptic-modularity` | EllipticCurveModularity §R29.3.5 and R29.4 | yes (lines 594 and 741 of that README at this head) | yes | unchanged since the previous review |

- Source locators checked against Kato's text: 7 (§5.1 p. 152, Kato2004 line 1394; Theorem 6.6(1), line 1827; §§8.9–8.11 pp. 185–186, lines 2671, 2713; Theorem 9.5 p. 188, line 2797; Theorems 9.6–9.7 pp. 188–189, lines 2806, 2815; Theorem 12.5(1) p. 221, line 4052; Corollary 14.3 p. 235, line 4609). Printed page = page marker + 115.
- Cross-roadmap citations resolved: 11 sections of 4 roadmaps, as in the table.
- Library declarations opened: none (the change cites none; `Suggested.lean` is unchanged).
- Record: against the merge base, no heading, layer or item removed, retitled or added; no Lean declaration changed.
- Outside the folder: 86 other `README.md` files and 5 `Suggested.lean` files, all in folders the pull request lists as its own.
- Automatic checks: all passed; elaboration 17 `sorry` warnings only; dependency check 0 problems.

Overlap check: read KatoEulerSystems (§§0.0, 2.0, 3.3, 3a.1–3a.4, 7.9 and its consumer notes), ModularIwasawaMainConjecturesPartII (§8.7a) and EllipticCurveModularity (§R29.3.5, R29.4) as far as the change touches them; EisensteinIdealAndRationalTorsion and ErdosProgressionPowers as in the previous review; the third list is empty. Kato's classes, reciprocity and the Selmer finiteness theorem are owned by KatoEulerSystems; the standalone statement for A_f(ℚ) is owned here in §6.0e, and KatoEulerSystems §7.9 says so; nothing shared.

Source independence: changed passages only, 6 passages (lines 649, 659, 661, 663–668, 1072–1079, 1164) compared with 1 source (Kato2004), none shared; largest share Lemos2017 by count of source mentions in the README; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

## Not verifiable

- None in the changed passages. Kenku1982 (uncertified) is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
