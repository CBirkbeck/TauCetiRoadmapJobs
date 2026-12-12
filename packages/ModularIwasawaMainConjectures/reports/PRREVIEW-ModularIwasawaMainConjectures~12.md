# Review of ModularIwasawaMainConjectures (pull request #5337 at 7c3a59e)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 14 lines changed since `7659f44`. §0.3(2) now carries the admissibility and CM hypotheses of the section that supplies it, so the previous finding is repaired where it stood; but §3.9 still asserts, for every elliptic curve including those with complex multiplication, that the Selmer dual is torsion "by Kato's theorem (§0.3)", and §0.3 no longer says that for a CM curve without a hypothesis that only a later roadmap discharges. That is the one finding. There are four small corrections and no format note; two facts are left for the human reviewers.

## R01 (P2) — Schneider's theorem (§3.9) takes torsion of the Selmer dual from §0.3 for every curve, but §0.3(2) now gives it for a CM curve only under a hypothesis proved downstream

§3.9 (line 1308) says "Let E/Q have good ordinary or multiplicative reduction at an odd prime p, let X_ord(E/Q_∞) be the Pontryagin dual of Mazur's Selmer group … a torsion Λ-module by Kato's theorem (§0.3)", and its *Needs:* line lists §0.3. An implementer who takes a CM curve finds no unconditional statement to apply, so the characteristic series `f_E` of the theorem is not known to be nonzero there.

At this head §0.3(2) has two clauses. The elliptic clause is for "E/Q non-CM". The modular clause reads "In the CM case assume also the rational cohomological bound of KatoEulerSystems §7.2 with the CM module structure of §4.4", and KatoEulerSystems §§4.4, 4.4a and 7.2 take the degree-two vanishing and the elliptic-unit inequality as hypotheses for CM forms. The only section that discharges them is ModularIwasawaMainConjecturesPartII §8.7a, which is later in the merge order and whose *Needs:* line lists §0.3 of this roadmap; the new sentence in the supplier contracts (line 1967), "ModularIwasawaMainConjecturesPartII §8.7a supplies the unconditional CM applications", cannot make it a supplier of §3.9. An instance in the uncovered range: y² = x³ − x, of conductor 32, at p = 5, where #E(𝔽₅) = 8, a₅ = −2 is a unit and 5 splits in ℚ(i). Before this change §0.3(2) stated torsion for every p ∤ N, so §3.9 agreed with it; the repair of §0.3 moved the unsupplied case here.

Smallest repair: in §3.9 write that `X_ord` is torsion by §0.3(2) when E has no complex multiplication, and for a CM curve with good ordinary reduction under the hypothesis §0.3(2) states for CM forms (or restrict the torsion clause, and the "equality holds if and only if" clause that uses `f_E`, accordingly). Then say of ModularIwasawaMainConjecturesPartII §8.7a, under Downstream consumers rather than in the supplier contracts, that it discharges that hypothesis and so gives §3.9 for CM curves unconditionally.

## C01 — In §0.3(2) a bare "§4.4" follows "KatoEulerSystems §7.2", and this roadmap has its own §4.4

The new sentence (line 133) reads "the rational cohomological bound of KatoEulerSystems §7.2 with the CM module structure of §4.4". Everywhere else in the README a bare section sign is this roadmap's own, and its §4.4 is "Removing the Coleman-image term". The section meant is KatoEulerSystems §4.4 (generic vanishing of `H²(T)[1/p]` in the CM case). Write "KatoEulerSystems §§4.4 and 7.2", and in the *Needs:* line (line 153) "with the hypothesis of its §7.2".

## C02 — "the two roadmaps" in the overview has three candidates before it

Line 15 now reads "Results resting on the two roadmaps are conditional on their outputs", after two sentences that name SelmerIwasawaCohomology, KatoEulerSystems and AutomorphicCongruences. Name them: "Results resting on KatoEulerSystems and AutomorphicCongruences use the outputs named in the supplier contracts."

## C03 — The description does not state what changes in this folder beyond citations

Its only words on this folder are "Update the corresponding citations in `PadicFamilies` and `ModularIwasawaMainConjectures`". The head also adds hypotheses to a stated result, removes the wording that treated two suppliers as proposed, and retitles two contract headings. A sentence that would cover it: "In `ModularIwasawaMainConjectures`, §0.3(2) now assumes admissibility and, for CM forms, the cohomological bound of KatoEulerSystems §7.2; the wording that treated KatoEulerSystems and AutomorphicCongruences as proposed suppliers is dropped and the two contract headings are retitled."

## C04 — Untouched text: nine supplier contracts are still written as "must provide" gaps

Carried from the previous reviews; the change adds none and removes none. The README asks a supplier for a statement instead of citing one in nine places: modular-zeta-extensions and central-critical-specialization (KatoEulerSystems), signed-regulators (PadicHodgeRegulators), tate-twisted-components and central-critical-equality (AutomorphicCongruences), manin-period-comparison (GrossZagierAndArithmeticHeights), approximant-period-units and general-exceptional-zero-families (PadicFamilies), global-flat-duality (ArithmeticGaloisDuality). For each, the repair is to state the result in the supplier as a new section at the end of the layer named in the contract and cite it, or to state it here if it is special to this roadmap. Not blocking.

## Previous findings

- R01 — partly repaired: §0.3(2) reads "Suppose p ∤ N and (f,λ) is admissible … In the CM case assume also the rational cohomological bound of KatoEulerSystems §7.2"; the proof note, *Needs:* line and both contract sentences follow. §3.9 still cites §0.3 unconditionally (R01 above).
- C01 — partly repaired: "proposed" is gone from line 15; "the two roadmaps" is left without an antecedent (C02 above).
- C02 — not repaired: the description is unchanged on this folder (C03 above).
- C03 — not repaired: the nine inherited contracts stand (C04 above).
- The previous question, whether §0.3(2) intends every coefficient place, is answered by the new admissibility hypothesis.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.3(2), first clause, as restated, against KatoEulerSystems §7.3a | Level 32 CM form at p=5; 11a1 at p=7; place over a ramified place of Momose's algebra | Level 32: a₅=−2, CM, hypothesis carried, as §7.3a. 11a1: non-CM, admissible, a₇=−2: supplied. Division place: excluded both sides | Agree | None (C01 on the pointer) |
| §0.3(2) against Kato Theorem 17.4(1) | Kato's hypotheses | Kato: good ordinary at λ only. README: adds admissibility, CM bound; KatoEulerSystems §4.1 explains why 12.8.2 fails at division places | Narrower than the source, with a stated reason | None |
| §3.9, "a torsion Λ-module by Kato's theorem (§0.3)" | y²=x³−x at p=5; 11a1 at p=7 | Level 32: #E(𝔽₅)=8, a₅=−2, CM: §0.3(2) conditional, elliptic clause non-CM only. 11a1: elliptic clause applies | Unsupplied at CM curves | R01 |
| Contract sentence "ModularIwasawaMainConjecturesPartII §8.7a supplies the unconditional CM applications" | Merge order; §8.7a *Needs:* | Part II after this roadmap; §8.7a needs KatoEulerSystems §§7.2, 7.3a, 7.9 and §0.3 here; states the CM case of §0.3(2) | True as a downstream fact; not a supplier | R01 |
| Scope bullet and contract paragraph: rational bounds "under the stated admissibility and CM hypotheses" | KatoEulerSystems §§4.4a, 7.2, 7.3a | §4.4a: admissible pair, CM assumes degree-two vanishing and elliptic-unit bound; §7.2 same; §7.3a admissible, §7.2 bound in the CM case | Agree | None |
| Overview line 15, "the two roadmaps" | Preceding sentences | Three roadmaps named: SelmerIwasawaCohomology, KatoEulerSystems, AutomorphicCongruences | Ambiguous | C02 |

The rows of the previous reviews for untouched statements, including the headline `ellipticImage_of_residual_surjective`, stand as in the previous review, of `7659f44`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.3, statement | KatoEulerSystems §4.1 | yes, at this head | yes: admissible places, admissible_of_split, the division-algebra boundary; the definition itself is in its conventions | — |
| §0.3, statement | KatoEulerSystems §7.2 | yes | yes: rational bound for admissible pairs, CM case under the degree-two and elliptic-unit hypotheses | — |
| §0.3, statement | "§4.4" (KatoEulerSystems §4.4) | yes | yes: CM case assumes generic vanishing of `H²(T)[1/p]` | C01 |
| §0.3, proof note and *Needs:* | KatoEulerSystems §7.3a | yes | yes: torsion for admissible pairs, p ∤ N, unit a_p, §7.2 bound in the CM case | hypotheses now match |
| §0.3, proof note and *Needs:* | KatoEulerSystems §§7.4, 7.6 | yes | yes: non-CM elliptic torsion; no finite submodule, non-CM, odd p | unchanged items |
| §0.3, proof note and *Needs:* | SelmerIwasawaCohomology §§3.18–3.20, 3.21 | yes, on main | yes: headings 3.18–3.21 as cited | unchanged items of a changed line |
| Scope bullet, KatoEulerSystems | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.4a, 7.3a | yes | yes | — |
| Scope bullet, KatoEulerSystems | KatoEulerSystems §§2.2, 4.2–4.3, 5.1–5.4, 6.2–6.6, 7.2, 7.4, 7.6, 7.9 | yes, all headings present | yes, as in the previous review | unchanged items of a changed line |
| Contract paragraph, KatoEulerSystems | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.4a, 7.3a | yes | yes | — |
| Contract paragraph, KatoEulerSystems | ModularIwasawaMainConjecturesPartII §8.7a | yes, at this head (not on main) | states the CM torsion; later in the merge order, so no supplier | R01 |
| §3.9 *Needs:* (untouched) | §0.3 of this roadmap | yes | no for CM curves | R01 |

- Source locators checked against the text: Kato Theorem 17.4(1)–(3) (Kato line 6071–6084, printed p. 273). None of the fifteen seeded targets falls in a changed passage.
- Cross-roadmap citations resolved: KatoEulerSystems §§0.0, 3a.3, 3a.4, 4.1, 4.4, 4.4a, 7.2, 7.3a, 7.4, 7.6, 7.9 at this head; SelmerIwasawaCohomology §§3.18–3.21 on main; ModularIwasawaMainConjecturesPartII §8.7a at this head.
- Record: 0 layers removed, retitled or added since `7659f44`; 7 layers at the merge base, all kept; no Lean declaration changed.
- Dependency check: `depcheck: 35 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass; nine inherited supplier gaps (C04). No file changes outside the pull request's eight roadmap folders.
- Elaboration of `TauCetiRoadmap/ModularIwasawaMainConjectures/Suggested.lean`: three `declaration uses sorry` warnings (lines 53, 68, 87), nothing else; the file is unchanged since `7659f44`, so its four signatures stand as compared before.
- Pull request text: the sentences on this folder agree with the head except for the omission in C03.

Overlap check: read KatoEulerSystems (at this head), AutomorphicCongruences (main) and ModularIwasawaMainConjecturesPartII (main and this head); nothing shared: KatoEulerSystems owns the single-form bounds, AutomorphicCongruences the reverse bounds, Part II the CM instances (R01 concerns their order, not their owner).

Source independence: changed passages only; 3 changed passages compared with 2 texts (Kato Theorem 17.4, KatoEulerSystems §§4.1, 7.2 and 7.3a), none shared beyond the forced list of hypotheses; largest share FW, 32 of 181 linked locators (count of an earlier full review, locators unchanged); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 transport the cyclotomic main conjectures of Skinner–Urban (2014), Fouquet–Wan (2022) and Burungale–Castella–Skinner (2025) for modular forms and elliptic curves, with Kato's (2004) Euler-system divisibility as the other inclusion; Schneider's leading-term theorem (1985) and p-adic BSD consequences build on them. Rests on the README overview and Kato §§12, 17.

## Not verifiable

- Nothing in the change. BSDGP, Kobayashi, Silverman and GS stay settled as uncertified, Serre and Jones as waived; no source was requested.

## Source issues

- none

## For the human reviewers

- The merge order lists PadicFamilies before KatoEulerSystems; at this head PadicFamilies §§4.0.1–4.0.3 take their single-form inputs from KatoEulerSystems, reversing that supply. The dependency check reports no problem for either roadmap.
- Not tested: source independence was checked on the changed passages only; the wording and arrangement comparisons of the earlier full reviews were not repeated.
