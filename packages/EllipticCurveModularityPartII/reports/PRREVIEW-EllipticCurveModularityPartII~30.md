# Review of EllipticCurveModularityPartII (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `9c39f15`. Checked: the two former gaps on PadicFamilies, now citations of KatoEulerSystems §2.0 (labelled classes) and of §§4.1, 5.1 and 5.3 (admissible places, generator values of the canonical zeta map, critical interpolation at `n = 0`), each read against the cited section at this head; the new Check under the contract, recomputed; the Kato locators of the changed lines; every supplier citation of §6.0e; the direction of supply; the elaboration of `Suggested.lean`; the description against the head. The reciprocity finding of the previous review is repaired: §5.3 at `k = 2`, `r = 1`, `n = 0`, trivial character states exactly the value §6.0e uses, and restricting to an admissible coefficient place costs the theorem nothing, since one place suffices. No finding remains in this folder; the mutual supplier citation with KatoEulerSystems is deferred to that folder (D01). Two small corrections (one on untouched text) and one format note, none blocking; nothing for the human reviewers.

Previous review's remarks:

- R01 — not repaired: deferred (D01).
- R02 — repaired. The contract no longer addresses PadicFamilies: "Consume KatoEulerSystems §§4.1, 5.1 and 5.3 at k=2, r=1 and n=0, for a coefficient prime λ|p with (f,λ) admissible" (line 1070), and lines 649, 661, 663, 665, 1010, 1026 and 1156 cite the same sections. KatoEulerSystems §5.3 states the law for `1 ≤ r ≤ k−1`, `n ≥ 0` and every character, under the standing admissibility of its Layer 5.
- C01 (untouched gap on ModularCurvesPartII) — not repaired; it lies in untouched text and is C02 below.
- C02 (description) — repaired: the description now lists both gaps of this roadmap as closed and says "These 16 stay declared".

## C01 — In §6.0e the class at `m = 1` is equated with a specialization of the canonical zeta map, without the twist by one that puts the two in the same group

A reader matching line 661 to the supplier finds two different cohomology groups. The sentence reads "the projected class at m=1 on a modular-symbol generator γ is the product of these factors with the specialization at n=0 of the canonical zeta map at γ". The projected class lies in `H¹(ℚ,W_f(1))`. The canonical map of KatoEulerSystems §5.1 takes values in `H¹_Iw(V_E(f))`, whose specialization at `n = 0` lies in `H¹(ℚ,V_E(f))`, with no twist. KatoEulerSystems §5.3 first twists by `k − r = 1`, and the contract at line 1070 says so ("After the twist by one, specialization at ℚ, …"). In line 661, "the specialization at n=0 of the twist by one of the canonical zeta map at γ" would agree with both.

## C02 — Untouched text: the contract at line 1140 of the README still declares `gap:mixed-modular-jacobians` on ModularCurvesPartII, used by §§6.0c and 6.4 (lines 613 and 793)

Inherited from `main` and not touched by this change; it does not block. The repair, for a separate pull request: state the Jacobians over ℚ of the mixed Borel and Cartan-normalizer curves, with their pull-push `T_n` for n prime to p, as a new section at the end of ModularCurvesPartII Layer 13, whose §§13.1–13.3 already give the Jacobians and Hecke maps, and cite it in place of the token.

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1070 cite "Theorem 12.5(1), pp. 221–222". Part (1) ends on p. 221 (Kato2004 lines 4052–4071, running head 221 at line 4038); p. 222 begins with part (3). "p. 221" would match KatoEulerSystems §§5.1 and 5.3.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Reciprocity at `m = 1` (line 1070) against KatoEulerSystems §5.3 | k = 2, r = 1, n = 0, χ = 1 | §5.3: twist k−r = 1; power of 2πi: k−r−1 = 0; sign (−1)⁰·χ(−1) = +; value `L_({p})(f*,1)γ⁺`. README: the same | match |
| `f* = f` for trivial character | 11a1; the level-23 newform | Hecke operators self-adjoint, so `a_n` real: integers; `K_f = ℚ(√5)` totally real | holds |
| Removed Euler factor at s = 1, p∤N | p = 7, a₇ = −2; p = 2, a₂ = −2; extreme `a_p = 2√p` | 1 − a_p/p + 1/p = (p+1−a_p)/p: 10/7; 5/2; (√p−1)²/p > 0 | nonzero, as stated |
| New Check (line 1078) | 11a1 at p = 7; minus generator; 37a1 | 0.2538·10/7 = 0.3626; γ⁺ = 0 gives 0; L(f,1) = 0 gives 0 | true; separates hypothesis from law |
| Admissible places (lines 663, 1070) against §4.1 and the Conventions | CM f; non-CM, λ over a split place; λ over a division-algebra place | admissible by definition; unipotent with x ≠ 0, fixed space of dimension 1; every element ≠ 1 has fixed space 0 | "every λ" for CM, "all but finitely many" otherwise: match |
| One admissible λ suffices for §6.0e | `A_f(ℚ) ⊗ ℚ` of `K_f`-dimension s | its λ-component has `K_f,λ`-dimension s; zero at one λ forces s = 0 | restriction to admissible λ loses nothing |
| Class at `m = 1` as bottom of the tower (line 1070) | S ∋ p, norm from `p^n` to 1; c = 5, k = 2, j = 1 | §2.0 norm factor over S′∖S = ∅ is 1; smoothing `c² − c^(k+1−j)σ_c` after the twist: 25−5 = 20 or 25−125 = −100; at ℓ = 11 for 11a1: 1 − 1/11 = 10/11 | factors nonzero; twist missing in line 661 (C01) |
| Labelled classes (line 1068) against §2.0 | m = N = 1, a(1), S = {p}, p = 2, 3; N = 5, m = 2, S = {2,7} | (4,4), (3,9) admissible in both; (14,70), (28,140) admissible; raw pair (2,5) fails prime(M) ⊆ prime(N) | match; Checks hold |
| §6.0e statement (unchanged, route changed) | 11a1; 37a1 | L ≈ 0.2538, `E(ℚ) = ℤ/5` finite; L = 0, rank 1, excluded by hypothesis | consistent |
| Supply direction | KatoEulerSystems §§4.1, 5.1, 5.3 *Needs:* lines; its 7.9 | none cites this roadmap; 7.9 names §6.0e as owner of a case only | no cycle between sections; D01 stands for the contracts list |
| `Suggested.lean` docstring | elaboration | 17 `sorry` warnings, nothing else; no declaration changed | sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e route, line 649 | KatoEulerSystems §2.0 | yes (its line 487) | yes: k ≥ 2, any r, 1 ≤ r′ ≤ k−1; labelledZetaClass, labelledNewformClass | |
| §6.0e route, line 649 | KatoEulerSystems §5.3 | yes (line 1839) | yes: 1 ≤ r ≤ k−1, n ≥ 0, every χ, admissible (f,λ) | |
| §6.0e, line 661 | KatoEulerSystems §2.0 | yes | yes: pushforward and newform projection | |
| §6.0e, line 661 | KatoEulerSystems §5.1 | yes (line 1689) | yes: generator values are the labelled newform classes at conductors `p^n`, factors divided out | twist by one omitted in the README sentence (C01) |
| §6.0e, line 661 | KatoEulerSystems §5.3 at n = 0, r = 1, χ = 1 | yes | yes: plus period `L_({p})(f*,1)γ⁺` | |
| §6.0e, line 663 | KatoEulerSystems §4.1 | yes (line 1210) | yes: admissibility at split places, almost all λ; CM by the Conventions | |
| §6.0e, line 665 | PadicFamilies §§4.0.1–4.0.3 | yes (its lines 2291, 2307, 2320) | yes: raw classes, raw law with prime(M) ⊆ prime(N), CM comparison | use unchanged |
| §6.0e, line 665 | KatoEulerSystems §§2.0, 4.1, 5.1, 5.3 | yes | yes, as above | |
| §6.0e, line 665 | SchemeKTheoryOperations §§2.2–2.4, 3.6, 6.1 | yes (lines 464, 586, 957) | item unchanged | |
| §6.0e, line 665 | K2SymbolsBrauer §§6.4, 6.7–6.9, 8.1–8.3; K2SymbolsBrauerPartII §§1.1, 5.5 | yes (820, 881, 909; 50, 812) | item unchanged; §5.5 is the product-normalized Chern comparison | |
| §6.0e, line 665 | EulerSystemsAndKolyvaginSystems Layers 2, 4, §§4.3, 4.17(c), 4.20 | yes (1351, 2524, 2632, 3110) | item unchanged | |
| §6.0e, line 665 | AlgebraicModularFormsAndSerreWeights §§R15.5A.1–R15.5A.2 | yes, by alias (its line 1693) | item unchanged | |
| §6.0e, line 665 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 | yes (line 1011) | item unchanged | |
| §6.0e, line 665 | ModularCurvesPartII §§3.1–3.5, 5.17, 16.2–16.6 | yes (667, 791, 1877) | items unchanged | |
| §6.0e, line 665 | AutomorphicGaloisRepresentations §§6.1–6.2, 7.5 | yes (2562, 2575, 3250) | items unchanged | |
| §6.0e, line 665 | ComplexMultiplicationAndExplicitReciprocity Layers 1–3 | yes (123, 248, 404) | item unchanged; this pull request keeps the three layers | |
| §6.0e, line 665 | ModularSymbolsPadicLFunctions §§0.6–0.7, 1.1 | yes (702, 807, 1045) | item unchanged | |
| §6.0e, line 665 | HeightsRationalPointsAndObstructions §1.7; SelmerIwasawaCohomology §2.12a | yes (683; 569) | items unchanged | |
| Layer 6 Dependencies, line 1010 | KatoEulerSystems §§2.0, 4.1, 5.1, 5.3 | yes | yes | |
| Scope, line 1026 | KatoEulerSystems §§2.0, 5.1, 5.3 | yes | yes | |
| Contract, line 1068 | KatoEulerSystems §2.0 with PadicFamilies §4.0.1 | yes | yes: S, c, d, labels, levels, independence, norm relations, projection | |
| Contract, line 1070 | KatoEulerSystems §§4.1, 5.1, 5.3; PadicFamilies §4.0.2 (dual exponential) | yes | yes | |
| Target list, line 1156 | PadicFamilies §§4.0.1–4.0.3; KatoEulerSystems §§2.0, 5.3; EulerSystemsAndKolyvaginSystems Layer 4 | yes | yes | |

- Sources: 4 Kato2004 locators in the changed lines read at the text: Theorem 12.5(1), p. 221 (Kato2004 lines 4052–4071; N01), Theorems 9.6 and 9.7 (lines 2806, 2815), (12.8.1)–(12.8.2), p. 223 (lines 4131, 4138), Theorem 14.2, p. 235 (line 4590, running head at 4578). No seeded target lies in a changed or affected passage.
- Cross-roadmap citations resolved at this head: 31 sections in 14 roadmaps; the four KatoEulerSystems sections cited are on `main` too (this pull request adds only §4.10 and list lines there).
- Dependency check: `depcheck: 30 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only; the one inherited gap is C02.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else; the change is one docstring sentence, so the one-tactic probe and the binder check were not re-run.
- Outside the folder: only the pull request's own 13 other roadmap folders; since the head the previous review read, only this folder changed.
- Description against the head: the two closures, the count of 16, the supplier added and the stated order with the two other open pull requests that change this README all agree with the head.
- Downstream use: §6.0e, 7 clauses: newform f → Tau Ceti newforms; `A_f` → ModularCurvesPartII §16.2; L(f,1) → ModularSymbolsPadicLFunctions §1.1; labelled classes → KatoEulerSystems §2.0; reciprocity at m = 1 → KatoEulerSystems §§5.1, 5.3 at an admissible place (§4.1); descent → EulerSystemsAndKolyvaginSystems §4.17(c); Mordell–Weil → HeightsRationalPointsAndObstructions §1.7.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and ModularForms (the third list is empty), and for the changed passages KatoEulerSystems and PadicFamilies; labelled classes and the canonical zeta map with its interpolation: owner KatoEulerSystems §§2.0, 5.1, 5.3, cited here; raw classes and raw reciprocity: owner PadicFamilies §4.0, cited here; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e, which KatoEulerSystems 7.9 defers to; nothing else shared. The two other open pull requests that change this README conflict textually; the description fixes the order (this one first).

Source independence: changed passages only, 8 passages (lines 649, 661, 663, 665, 1026, 1068, 1070, 1078 and the `Suggested.lean` docstring sentence) compared with 1 source (Kato2004), none shared; largest share Kato2004, about 20 of some 85 locators by a pattern count; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
