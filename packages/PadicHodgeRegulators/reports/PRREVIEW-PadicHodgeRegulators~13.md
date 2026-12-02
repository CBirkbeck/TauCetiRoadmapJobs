# Review of PadicHodgeRegulators (pull request #3432 at c810a4c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `c0afd66`: accepted, with no finding. The previous report's small correction and its two format notes are all repaired, and the repairs introduce no new problem: the supplier contracts now name PerfectoidTowers §P9.0 and DerivedModuleAlgebra §1.T.1, both of which exist on `main` under those ids, and the description names them as new suppliers. There are no small corrections and no format notes; one point remains for the human reviewers, namely that the Kato1993 page and item numbers could not be read here.

## Previous findings

The previous report (of `c0afd66`) had no finding R01, R02, …; its other remarks stand as follows.

- C01 — repaired: the description now reads "named the continuous-cochain and limit suppliers (ArithmeticGaloisDuality §R02.1.2, and the new suppliers PerfectoidTowers §P9.0 and DerivedModuleAlgebra §1.T.1), with their domain limitations".
- N01 — repaired: the supplier contracts (line 2469) add "with PerfectoidTowers §P9.0 for cochains into inverse limits and DerivedModuleAlgebra §1.T.1 for the Milnor sequence, on their stated domains", and say the period-specific sections remain targets of §§1.0 and 1.4.
- N02 — repaired: the Kato1993 entry (line 2868) ends "Locators use the printed pagination."; the *Needs* line of §1.0 (lines 102–103) now names the three suppliers that have no finite-`K` assumption.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.0 *Needs*: the machinery of ArithmeticGaloisDuality, PerfectoidTowers, DerivedModuleAlgebra has no finite-`K` assumption | K=ℚₚ; K=completion of ℚₚ^ur | R02.1.2 (its README line 164) and P9.0 (line 1605): any profinite G, any space X for the lift; §1.T.1: towers over any ring. G_K profinite in both cases | True; §F.6, the finite-field item, is no longer covered by the sentence |
| Supplier contracts: period-specific sections remain targets of §§1.0, 1.4 | θ: B_dR⁺→C_K; ℤ/4→ℤ/2 | P9.0 lifts only onto a discrete target (ℤ/4→ℤ/2 lifts); C_K is not discrete, so no section is supplied. §1.0 (line 71) and §1.4 (line 194) exist and state them | True; agrees with the §1.0 and §1.4 *Needs* lines |
| §1.4 source line: Theorem 1.4.1(4) needs finite residue field (cited by the changed Kato1993 entry) | K=ℚₚ; K=Frac W(F̄ₚ) | ℚₚ: H²(K,ℚₚ(1))=ℚₚ, pairing exists. Frac W(F̄ₚ): cd_p(G_K)=1, H²(K,ℚₚ(1))=0, no pairing | Hypothesis needed, as the entry says |

The rows of the previous review, of `c0afd66`, stand for the untouched statements.

- Source locators checked against the text: 0 new. None of the seeded sample (§§1.5, 4.6, 5.5, 6.1, 6.4, 7.11, 8.5, 8.10, 8.18, 9.15, 9.23, 9.27, 9.30a, 9.31, 9.35) lies in a changed passage or cites one; the README flags no locator as unverified.
- Cross-roadmap citations resolved on `main`: 3 (ArithmeticGaloisDuality §R02.1.2, README line 164; PerfectoidTowers §P9.0, line 1605; DerivedModuleAlgebra §1.T.1, which that README resolves at line 2779 to its tower targets, the Milnor sequence among them).
- Record: no layer or item removed or retitled against the merge base (10 layers); the diff since `c0afd66` touches no heading and no Lean file.
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean` exits 0 with `sorry` at lines 48, 86, 107 as the only warnings; the file is unchanged since `c0afd66`, so signatures and one-tactic probes stand.
- Dependency check: `depcheck: 42 roadmaps, 372 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside-folder diff against the merge base: 0 paths.
- Title and description read against the head: no sentence contradicted, no change left unstated.

Overlap check: read CohomologyComparisonsPartII, ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, KatoEulerSystems, PadicFamilies, Polylogarithms; nothing shared. The change adds no object; the cochain and limit machinery is cited from its owners, not restated. No conflicting head, dropped id or second copy.

Source independence: changed passages only; 3 passages (the *Needs* line of §1.0, the supplier-contract sentence, the Kato1993 reference entry) compared with 1 source (Rubin2000, for the lifting remark P9.0 cites), none shared, the changed text being supplier lines and a locator list; Kato1993 could not be read; largest share LLZ2011, 43 of 297 keyed mentions as counted earlier; no layer added, removed or reordered, contents not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II: p. 115, Proposition 1.2.3 (p. 119), Definition 1.2.4 and §1.2.5 (p. 120), §§1.2.6–1.2.7 (p. 121), §§1.3.3–1.3.4 (pp. 122–123), §1.4 (p. 124): paywalled, not in the sources cache; only Theorem 1.4.1(4) is corroborated (Rubin2000 line 2197). The statements were checked against Kato2004 §§9.1–9.3 in an earlier review and by computation.
- BK1990: cited by locator only, as before.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the Kato1993 locators (README lines 30, 94–97, 218, 2868) were checked by the author against a privately held scan, as the description says; the text is paywalled and was not read in this review.
