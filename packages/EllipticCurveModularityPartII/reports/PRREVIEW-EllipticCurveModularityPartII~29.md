# Review of EllipticCurveModularityPartII (pull request #5277 at 329dc8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 23 changed lines since `9c39f15`. Checked: the replacement of the labelled-pushforward gap by KatoEulerSystems §2.0, compared clause by clause with that section; the rewritten reciprocity contract; the six Kato locators in the changed lines; the supplier citations of §6.0e; the dependency direction; and the elaboration of `Suggested.lean`. The citation of §2.0 is mathematically right (domain, levels, label families and projection all match, and the Checks hold against it), but two findings concern the direction of supply. KatoEulerSystems lists this roadmap among its own suppliers, so the two roadmaps now cite each other as suppliers. The rewritten reciprocity contract concerns KatoEulerSystems' classes yet still asks PadicFamilies, a supplier of KatoEulerSystems, to provide it. There are also two small corrections (one on untouched text), no format notes, and nothing for the human reviewers.

## R01 (P2) — This change makes EllipticCurveModularityPartII and KatoEulerSystems cite each other as suppliers, so no merge order can serve both

With supply running both ways, neither roadmap can come before the other. The dependency check lets it through only because both roadmaps are on main. KatoEulerSystems' Exact supplier contracts have a subsection "From EllipticCurveModularityPartII" (its README line 3314 at this head, line 3250 on main). It takes this roadmap's §6.0e as the owner of rank zero for `A_f(ℚ)` and says that its 7.9 cites it. The change now makes this roadmap consume KatoEulerSystems §2.0 in five places: the §6.0e route (lines 649 and 661), its *Needs:* line (665), the Layer 6 Dependencies (1010) and the supplier-contract heading (1064). In the merge order this roadmap is at #300 and KatoEulerSystems at #392. Run without the exemption for roadmaps on main, the dependency check reports this roadmap's edge as upward at exactly those five lines. With the two roadmaps' order swapped, it reports KatoEulerSystems' edge as upward at its line 3314.

At the level of sections there is no cycle. KatoEulerSystems 7.9 uses nothing from §6.0e: neither its *Needs:* line (line 2881) nor its Layer 7 Dependencies list §6.0e, which is the case `K = ℚ`, `χ = 1` of 7.9's own theorem. So the edge from KatoEulerSystems is an ownership note filed as a supply. The smallest repair lies in this pull request's KatoEulerSystems folder. Move that entry out of its Exact supplier contracts; its Scope and ownership already records the same ownership (line 2997). This roadmap is then purely a consumer of KatoEulerSystems and goes after it in the merge order. Nothing in this folder needs to change for this finding.

## R02 (P2) — The reciprocity contract now concerns the classes of KatoEulerSystems §2.0 but is still addressed to PadicFamilies, which supplies KatoEulerSystems

As rewritten, the contract can be met only if PadicFamilies cites KatoEulerSystems §2.0, yet §2.0 needs PadicFamilies §4.0.1. KatoEulerSystems' *Needs:* line at its line 573 says so, and its line 2917 says PadicFamilies imports nothing from it. The final-level reciprocity that §6.0e needs at `m = 1` therefore has no addressee able to state it. Before the change it had one: the contract's domain was the pushforward requested of PadicFamilies itself. The contract (line 1070) now asks PadicFamilies to work "on precisely the domain of KatoEulerSystems §2.0". The scope paragraph (line 1026) calls this "a required extension of PadicFamilies", and lines 661 and 665 say the same.

PadicFamilies §4.0.2 states the law only for the raw classes of §4.0.1, under the condition that every prime of M divides N. The first Check under the contract (line 1074) shows the labelled domain violating that condition: the pair (2,5). The labelled law is Kato's Theorems 9.6–9.7 (pp. 188–189), which Kato deduces from Theorem 9.5 and his Proposition 4.4. KatoEulerSystems does not state it either: no section there cites Theorems 9.6–9.7. The pull request's own description says the statement belongs in KatoEulerSystems Layer 3.

There are two ways to repair this. One is a new section at the end of KatoEulerSystems Layer 3 in this pull request: §3.5, the next free id there. It would state, in Kato's generality (`1 ≤ r ≤ k−1` with r or r′ equal to `k−1`), that the dual exponential sends labelledZetaClass and labelledNewformClass of §2.0 to the forms `z_m(k,r,r′,ξ,S)` and `z_m(f,r,r′,ξ,S)` of §3.3. It would cite Kato, Theorems 9.6–9.7, pp. 188–189, a locator this README already gives, and its *Needs:* line would cite §§2.0 and 3.3 and PadicFamilies §4.0.2. This roadmap would then cite KatoEulerSystems §3.5 at lines 649, 661, 665, 1010, 1026, 1070 and 1155 in place of the gap. The other is to state the weight-two case in §6.0e itself, if no other roadmap wants it. Either way this roadmap keeps a supply edge to KatoEulerSystems, so R01's repair is needed too.

## C01 — Untouched text: §§6.0c and 6.4 (lines 613 and 793) and the contract at line 1139 still declare `gap:mixed-modular-jacobians` on ModularCurvesPartII

This gap is inherited from main and not touched by the change; it does not block. The repair, for a separate pull request: state the mixed Borel and Cartan-normalizer Jacobians over ℚ with their pull-push `T_n` for n prime to p as a new section of ModularCurvesPartII. It would go at the end of Layer 13 (after §13.9), whose §§13.1–13.3 already give the Jacobians and Hecke maps. Then cite it in place of the token.

## C02 — The description says the gaps it leaves open keep their token, uses and contract unchanged, but this roadmap's `kato-labelled-reciprocity` contract and uses were rewritten

The sentence "These 17 stay declared, with token, uses and contract untouched." does not hold here. The contract at line 1070 now names the domain of KatoEulerSystems §2.0 in place of the closed pushforward gap, and its uses at lines 649, 661, 665, 1010, 1026 and 1155 were reworded. Suggested text: "These 17 stay declared, with token, uses and contract untouched, except that EllipticCurveModularityPartII's `kato-labelled-reciprocity` contract and its uses now name KatoEulerSystems §2.0 in place of the closed pushforward contract."

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Contract on KatoEulerSystems §2.0 (line 1068): coefficients | k = 2, r = r′ = 1 | twist k−r = 1; Sym^(k−2) trivial; `V_(2,ℤ_p)(Y₁(N))(1) ⊗ ℚ_p = W_N(1)` | match |
| same: levels | m = N = 1, a(1), S = {2}; S = {3} | (M,L) = (4,4): prime 4 = {2}, L ≥ 4; (3,9): prime {3}, 9 ≥ 4; both READMEs admit them | match |
| same: label families | N = 5, m = 2, S = {2,7}; SL₂ label, S = {2,5,7} | a(1): (14,70), (28,140) admissible; SL₂: {2,5} ⊄ {2,7}; c = 13: prime 143 ∩ S = ∅, (143,6) = 1 | Checks at lines 1074–1077 hold against §2.0 |
| same: auxiliaries | c = d = 1 | meets §2.0's coprimality conditions; factor c² − c^u = 0 gives the zero class; c,d > 1 here excludes it | consumer domain inside supplier's |
| same: newform norm factor | 11a1, ℓ = 2, σ_ℓ = 1, k = 2, r = 1 | 1 − (−2)/2 + 1/2 = 5/2; #E(𝔽₂)/2 = (2+1+2)/2 = 5/2 | equals inverse Euler factor at s = 1 |
| Reciprocity contract (line 1070): domain | N = 5, m = 2; k = 2, r = r′ = 1 | §4.0.2 needs prime(M) ⊆ prime(N): (2,5) fails; Kato Thm 9.6 needs r or r′ = k−1: 1 = 1 | not in §4.0.2; addressee wrong (R02) |
| Supply direction (R01) | merge order | PadicFamilies #184 < this #300 < KatoEulerSystems #392; edges this → KES (649–1064), KES → this (KES 3314) | no order serves both |
| §6.0e (statement unchanged, route changed) | 11a1; y² = x³ − x; J₀(23); 37a1 | L ≈ 0.2538, ℤ/5; L ≈ 0.6555, (ℤ/2)² (CM); K_f = ℚ(√5), ℤ/11; L = 0, rank 1 excluded | consistent |
| `Suggested.lean` docstring | elaboration | 17 `sorry` warnings, nothing else; no declaration changed | sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e route, line 649 | KatoEulerSystems §2.0 | yes, main and head (line 487) | yes: k ≥ 2, any r, 1 ≤ r′ ≤ k−1 covers k = 2, r = r′ = 1 | |
| §6.0e, line 661 | KatoEulerSystems §2.0 (pushforward, projection) | yes | yes: labelledZetaClass, labelledNewformClass, O_λ-newform quotient | |
| §6.0e, lines 649, 661, 665 | PadicFamilies §§4.0.1–4.0.3 | yes (main lines 2291, 2307, 2320) | yes: raw classes, raw law, CM comparison | use unchanged |
| §6.0e, line 665 | PadicFamilies contract `kato-labelled-reciprocity` | contract only | no: §4.0.2 raw only; addressee supplies KatoEulerSystems | R02 |
| §6.0e, line 665, other items | SchemeKTheoryOperations, K2SymbolsBrauer, K2SymbolsBrauerPartII, EulerSystemsAndKolyvaginSystems | all sections found at head | items unchanged; read 4.17(c), K2 PartII 5.5 sign | |
| §6.0e, line 665 | AlgebraicModularFormsAndSerreWeights §§R15.5A.1–R15.5A.2 | yes (by alias, its line 1693) | yes: coefficient realizations and projection | item unchanged |
| §6.0e, line 665 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes, main and head (line 1011) | yes: continuous sections of the fundamental period sequences, the boundaries used | item unchanged |
| §6.0e, line 665 | ModularCurvesPartII §§3.1–3.5, 5.17, 16.2–16.6 | yes | yes: open curves, universal elliptic curves, `A_f` | items unchanged |
| §6.0e, line 665 | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes | yes: coefficient summands, non-CM large image | items unchanged |
| §6.0e, line 665 | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes, main (lines 123, 211, 367) and head (123, 248, 404), same titles | yes: CM realizations and ideal action, explicit reciprocity, generated class fields | item unchanged; this pull request revises that roadmap and keeps the three layers |
| §6.0e, line 665 | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes, main and head (lines 702, 807, 1045) | yes: at k = 0 the period symbol is 2πi∫f(z)dz, matching ω_f = 2πi f(z)dz; period line one-dimensional over K_f | item unchanged |
| §6.0e, line 665 | HeightsRationalPointsAndObstructions §1.7 | yes, main and head (line 683) | yes: A(K) finitely generated over a number field, so rank 0 gives finiteness | item unchanged |
| §6.0e, line 665 | SelmerIwasawaCohomology §2.12a | yes, main and head (line 569) | yes: Kummer, Selmer and Sha carriers and the isogeny descent sequence | item unchanged; this pull request changes that roadmap but not §2.12a's heading or carriers |
| Layer 6 Dependencies, line 1010 | KatoEulerSystems §2.0 | yes | yes | |
| Scope, line 1026 | KatoEulerSystems §2.0; PadicFamilies extension | yes; no | §2.0 yes; extension cannot be stated there | R02 |
| Contract, line 1068 | KatoEulerSystems §2.0 with PadicFamilies §4.0.1 | yes | yes: S, c, d, labels, levels, independence, norm relations, projection | |
| Contract, line 1070 | PadicFamilies §4.0.2 on KatoEulerSystems §2.0 | yes | no | R02 |
| Target list, line 1155 | PadicFamilies §§4.0.1–4.0.3, KatoEulerSystems §2.0, EulerSystemsAndKolyvaginSystems Layer 4 | yes | yes, except the reciprocity | R02 |

- Sources: 6 Kato2004 locators in changed lines checked against the text, all correct: §5.1 p. 152 (Kato2004 line 1394), §5.2 p. 153 (1430), §8.1 p. 180 (2465), §§8.9–8.12 pp. 185–186 (2671–2715), Theorems 9.5–9.6 p. 188 (2797, 2806), Theorem 9.7 p. 189 (2815), Theorem 12.5 pp. 221–222 (4052); printed pages read from the running heads. No seeded target lies in the changed or affected passages.
- Cross-roadmap citations resolved: 27, at this head and on main; KatoEulerSystems §2.0 and its contract with this roadmap also stand at the head of the other open pull request editing KatoEulerSystems (its lines 488 and 3297).
- Dependency check, as given: `depcheck: 31 roadmaps, 166 edges, 0 problem(s)`. Without the on-main exemption: `UPWARD: EllipticCurveModularityPartII (#300) -> KatoEulerSystems (#392) at README lines [649, 661, 665, 1010, 1064]`; KatoEulerSystems with the two roadmaps swapped in the order: `UPWARD: KatoEulerSystems (#391) -> EllipticCurveModularityPartII (#467) at README lines [3314]`.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only; the two inherited gaps are R02 and C01.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else; no declaration changed, so the one-tactic probe and the binder check are not re-run.
- Outside the folder: only the pull request's own roadmap folders; main has not changed this roadmap, KatoEulerSystems or PadicFamilies since `9c39f15`; PadicFamilies is not edited by this pull request.
- Previous review: no findings, so nothing to check for repair.
- Downstream use: §6.0e, 7 clauses: newform f → Tau Ceti newforms; `A_f` → ModularCurvesPartII §16.2; L(f,1) → ModularSymbolsPadicLFunctions §1.1; labelled classes → KatoEulerSystems §2.0; labelled reciprocity → no provider (R02); descent → EulerSystemsAndKolyvaginSystems §4.17(c); Mordell–Weil → HeightsRationalPointsAndObstructions §1.7.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third closest list is empty), and for the changed passages KatoEulerSystems and PadicFamilies; labelled classes: owner KatoEulerSystems §2.0, cited here; labelled reciprocity: no possible owner as addressed (R02); rank zero of `A_f`: owner this roadmap §6.0e, which KatoEulerSystems 7.9 defers to; nothing else shared. The two other open pull requests that change this README conflict textually; the description says whichever merges second takes main.

Source independence: changed passages only, 7 passages (lines 649, 661, 665, 1026, 1068, 1070 and the `Suggested.lean` docstring) compared with 1 source (Kato2004), none shared; largest share Kato2004, about 20 of some 85 locators by a pattern count; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
