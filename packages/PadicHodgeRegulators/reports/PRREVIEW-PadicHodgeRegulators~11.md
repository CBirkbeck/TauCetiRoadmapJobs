# Review of PadicHodgeRegulators (pull request #3432 at c0afd66)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `e412571`: accepted, with no finding. The previous report's three small corrections and its format note are all repaired, the three supplier sections the new *Needs* lines name exist on `main` and say what they are cited for, and the two reworded Checks are now true on the general base. There is one small correction (the description does not name the two suppliers the change adds) and there are two format notes, none blocking; one point is left for the human reviewers, namely that the new Kato1993 page and item numbers could not be read here.

## C01 — The description does not name the two suppliers this change adds

The description says the change "named the generic continuous-cochain/limit suppliers with their domain limitations". Two of the three are new to this roadmap: PerfectoidTowers §P9.0 and DerivedModuleAlgebra §1.T.1 occur nowhere in the README at the merge base and now stand on the *Needs* lines of §1.0 (lines 99–100) and §1.4 (line 219). A reader of the description cannot tell that the roadmap gained suppliers. Text that would be right: "…named the suppliers of the continuous-cochain and limit machinery (ArithmeticGaloisDuality §R02.1.2, and the new suppliers PerfectoidTowers §P9.0 and DerivedModuleAlgebra §1.T.1), with their domain limitations".

## N01 — The two new suppliers are absent from the supplier contracts

`## Exact supplier contracts` (line 2468) names ArithmeticGaloisDuality §R02.1.2 for continuous cohomology but neither PerfectoidTowers §P9.0 nor DerivedModuleAlgebra §1.T.1. One clause there ("with PerfectoidTowers §P9.0 for cochains into inverse limits and DerivedModuleAlgebra §1.T.1 for the Milnor sequence") would keep that section complete.

## N02 — Two wordings in the changed lines

The Kato1993 entry of the References (line 2867) ends "checked against the scanned typescript", which narrates how the entry was made; "Locators use the printed pagination" suffices. In the *Needs* line of §1.0 (line 102), "These are profinite-group constructions with no finite-`K` assumption" follows directly on the §F.6 item, which is the finite-field one; "The first three are…" removes the ambiguity.

## Previous findings

The previous report (of `e412571`) had no finding R01, R02, …; its other remarks stand as follows.

- C01 — repaired: the §4.3 Check (line 669) now reads "K/ℚ_p is infinite, so §4.2's comparison, stated for finite K/ℚ_p, does not apply"; §4.2 (line 646) is indeed stated for a finite extension K of ℚₚ.
- C02 — repaired: the last Check of §1.2 (line 162) opens "For K/ℚₚ finite and V = Q_p(1)".
- C03 — repaired: the *Needs* lines of §1.0 and §1.4 name ArithmeticGaloisDuality §R02.1.2, PerfectoidTowers §P9.0 and DerivedModuleAlgebra §1.T.1, and say the period sections and limit hypotheses remain targets here.
- N01 — repaired: `c⁺_{K,ℚₚ}` in the second Check of §1.4 (line 224) is in a code span.
- Question on Kato1993 Proposition 1.2.3 — answered by the author with page numbers (p. 119); still not readable here (below).

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.2 last Check, now for K/ℚₚ finite | K=ℚₚ; K=ℚₚ(√p) | ℚₚ: H¹_f(ℚₚ(1))=ℤₚ^×⊗ℚ, dimension 1; H¹=(p-adic completion of ℚₚ^×)⊗ℚ, dimension 2. Degree 2: 2 against 3 | True; the infinite case (equal cardinals) is no longer asserted |
| §4.3 second Check | K=completion of ℚₚ^ur | §1.0 admits K; §4.2 line 646 asks K/ℚₚ finite; here [K:ℚₚ] infinite | Consistent with §§1.0, 1.3, 4.2 |
| §1.0 *Needs*: lifting along discrete surjections gives no section of the period maps | B_dR⁺→C_K (θ); ℝ→ℝ/ℤ | Supplier lift needs a discrete target (PerfectoidTowers §P9.0: identity of ℝ/ℤ has no lift); C_K and B_dR/B_dR⁺ are not discrete | True; sections stay targets of §§1.0, 1.4 |
| §1.4 source line: transpose identification needs finite residue field | K=ℚₚ; K=Frac W(F̄ₚ) | ℚₚ: H²(K,ℚₚ(1))=ℚₚ, pairing exists. Frac W(F̄ₚ): G_K has p-cohomological dimension 1, H²(K,ℚₚ(1))=0, no pairing | Hypothesis needed, as the line says; Rubin2000 line 2197 cites the same theorem as II.1.4.1(iv) |
| §1.0/§1.4 *Needs*: suppliers have no finite-K assumption | ArithmeticGaloisDuality §R02.1.2; PerfectoidTowers §P9.0; DerivedModuleAlgebra §1.T.1 | R02.1.2 (README line 164): any profinite G. P9.0 (line 1605): any profinite G, any topological space for the lift. §1.T.1: towers over any ring | True for the three; G_K is profinite for every admitted K |

The rows of the previous review, of `e412571`, stand for the untouched statements.

- Source locators checked against the text: 1 (Theorem II.1.4.1(4) of Kato1993, through Rubin2000 line 2197, printed p. 48). None of the seeded sample (§§1.5, 1.9, 4.6, 5.2, 5.5, 6.1, 7.6, 8.9, 8.17, 8.21, 9.1, 9.16, 9.18, 9.28, 9.30) lies in a changed passage or cites one.
- Cross-roadmap citations resolved on `main`: 3 (ArithmeticGaloisDuality §R02.1.2 with its own citation of the other two; PerfectoidTowers §P9.0; DerivedModuleAlgebra §1.T.1, which that README resolves to its tower targets, among them *The Milnor sequence for towers of complexes*).
- Record: no layer or item removed or retitled against the merge base (10 layers, as before); the diff since `e412571` touches no heading.
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean` exits 0 with `sorry` at lines 48, 86, 107 as the only warnings. The Lean file is unchanged since `e412571`, so signatures and one-tactic probes stand.
- Dependency check: `depcheck: 42 roadmaps, 372 edges, 0 problem(s)`; no UPWARD or CYCLE line (one edge more than before, DerivedModuleAlgebra, on `main`). Outside-folder diff against the merge base: 0 paths.
- Title and description read against the head: no sentence contradicted; one omission (C01).

Overlap check: read CohomologyComparisonsPartII, ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, KatoEulerSystems, PadicFamilies, Polylogarithms; nothing shared. The change adds no object; the cochain and limit machinery it now names is cited from its owners, not restated. No conflicting head, dropped id or second copy.

Source independence: changed passages only; 3 passages (the *Needs* lines of §§1.0 and 1.4, the source line of §1.4) compared with 1 source (Rubin2000), none shared, the changed text being locator lists and supplier lines; Kato1993 could not be read; largest share LLZ2011, 43 of 297 keyed mentions as counted earlier; no layer added, removed or reordered, contents not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II: p. 115, Proposition 1.2.3 (p. 119), Definition 1.2.4 and §1.2.5 (p. 120), §§1.2.6–1.2.7 (p. 121), §§1.3.3–1.3.4 (pp. 122–123), §1.4 (p. 124): paywalled, not in the sources cache; only Theorem 1.4.1(4) is corroborated (Rubin2000 line 2197). The statements were checked against Kato2004 §§9.1–9.3 in the previous review and by computation.
- BK1990: cited by locator only, as before.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the new Kato1993 locators (README lines 30, 94–97, 217, 2867) were checked by the author against a privately held scan, as the description says; the text is paywalled and was not read in this review.
