# Review of PadicHodgeRegulators (pull request #4880 at 8ee6911)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has 0 changed lines since `e0cd262`, and the two commits since then change six other roadmaps of the pull request, none of them NoncommutativeAndEquivariantIwasawa. The one finding of the previous review therefore stands unrepaired: PadicHodgeRegulators and NoncommutativeAndEquivariantIwasawa still name each other as suppliers (P2). The three small corrections and two format notes of the previous review are carried unchanged, none blocking; the changes to PhiGammaModulesAndIwasawaCohomology and PadicHodgeTheory break no citation of this README. A human still has the unread Kato1993 to weigh.

## R01 (P2) — PadicHodgeRegulators and NoncommutativeAndEquivariantIwasawa each cite the other as a supplier

A roadmap has one direction of supply, and NoncommutativeAndEquivariantIwasawa precedes this roadmap in the merge order (line 32 against line 357), so an implementer of its §7.15 is sent to a later roadmap whose own §1.6 waits on §F.6.

At this head the finite-complex paragraph of §F.6 in `TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md` (line 3941) still reads "Its adjunction with the exponential and the annihilator theorem for the finite subspaces of `V` and `V*(1)` use finite local Tate duality (PadicHodgeRegulators §§1.4 and 1.6)", and the *Needs* line of its §7.15 (line 4068) still lists "PadicHodgeRegulators §1.6 (finite-condition annihilators)". On `main` that README does not name PadicHodgeRegulators at all (0 occurrences). In the other direction this README's §§1.0, 1.1, 1.6 and 7.7 (*Needs* lines 82, 111, 238, 1263) and its supplier contract consume §F.6. The dependency check reports no problem only because it reads the other roadmap from `main`.

The smallest repair keeps the finite-`K` annihilator theorem where §7.15 can reach it without this roadmap: restore to §F.6 the sentence that `main` has (the exponential/dual-exponential adjunction and the exact annihilators for finite `K/ℚₚ`, from §F.3's local duality and its own finite complex), drop "PadicHodgeRegulators §1.6" from §7.15's *Needs*, and let §1.6 here cite §F.6 for `H¹_f(V*(1))=H¹_f(V)^⊥` while keeping its own `e`/`g` statements. If the annihilator theorem is meant to be proved through the adjunction of §1.4, then the general-base definition of exp* and the adjunction belong in §F.6 as well and §1.4 cites them. Either way only one of the two roadmaps names the other.

## C01 — The ownership paragraph still says §§1.0–1.4 and 1.7 own the general-base extension and the agreement with the supplied finite-field maps

In "Scope and ownership" (line 2437), "Sections 1.0–1.4 and 1.7 own the extension to complete discretely valued bases with arbitrary perfect residue field, the cup-product construction of exp*, and agreement with the supplied maps on finite K/ℚₚ" describes the text on `main`. At this head §1.0 begins "Use NoncommutativeAndEquivariantIwasawa §F.6's general-base fundamental, pullback and crystalline companion sequences", and no section proves an agreement on finite `K` any more. The paragraph would be right as: §F.6 supplies the period boundaries, `H¹_e`, `H¹_f` and the exponential on the general base; this roadmap owns `H¹_g`, the exact sequences of §1.2, the cup-product definition of exp* (§1.4) and the trace compatibilities of §1.7.

## C02 — The subspace `H¹_e` is called blochKatoHe in three bullets and blochKatoE in three others

§§1.1–1.2 (lines 99, 102, 127) use the supplier's name, while §1.3 (lines 155, 157) and line 330 keep blochKatoE, so the logarithm of §1.3 appears to be defined on a different subspace from the range of the exponential of §1.2. Use the supplier's name in all six places.

## C03 — "Let `K` be a p-adic field" in §1.4 uses a term this README does not define and elsewhere uses for finite extensions of ℚₚ

The paragraph "Definition on the general base" (line 176) means the general base of the Conventions; the Conventions never define "p-adic field", and line 580 uses "p-adic fields" for factors of finite étale ℚₚ-algebras. Write "Let K be a general base as above", as §§1.1, 1.2 and 1.7 do.

## N01 — Two *Needs* lines do not list what their sections use

§1.1 keeps "The integral and torsion comparisons with SelmerIwasawaCohomology §4.9" while its *Needs* line (111) omits §4.9; §1.4's adjunction "uses finite local Tate duality" but its *Needs* line (202) names no local-duality section, and §1.7's projection formula for cup products is not on its line either.

## N02 — The conventions, the ownership paragraph and the supplier contract list PadicPeriodRings §§5.1–5.6 while every *Needs* line cites §§5.1, 5.5–5.6

README lines 25, 2437, 2457; the range is not wrong, only wider than what the layers use.

## Previous findings

- R01 — not repaired: §F.6 of the supplier still has "use finite local Tate duality (PadicHodgeRegulators §§1.4 and 1.6)" and §7.15's *Needs* still has "PadicHodgeRegulators §1.6 (finite-condition annihilators)". R01 above.

The previous small corrections C01–C03 and format notes N01–N02 are in text that did not change; they are written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| Layer 9 étale comparison (line 2260): the Herr–Galois comparison of PhiGammaModulesAndIwasawaCohomology §§3.4–3.4a carries the (φ,Γ) dual exponential to §1.4's | `K=F_n=ℚₚ`, `V=ℚₚ`, `D=R`; classes `(a,b)=(0,1)` and `(1,0)`, φ-first | Herr side: `(0,1)↦[1]∈H¹(Γ,D_dif)↦1/log χ(γ)`; `(1,0)↦0`. Galois side: `τ(γ)=1` is `log χ/log χ(γ)↦1/log χ(γ)`; unramified `↦0` | Agree; §3.4a at this head still gives the comparison for finite `K/ℚₚ`, now through its new §3.4.1 |
| R01: mutual supply | both READMEs at this head and on `main`; the merge order | `main`: 0 mentions of this roadmap in the supplier; head: lines 3941 and 4068 cite §§1.4, 1.6; this README's *Needs* lines 82, 111, 238, 1263 cite §F.6 | Finding, unchanged |

Rows for the untouched statements stand as in the previous review, of `e0cd262`.

- Change since `e0cd262`: 0 lines in the folder; outside it BreuilKisinModules, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, ProetaleCohomologyOfPAdicCurvesAndTowers, SmallRamificationAndAbelianVarietyBaseCasesPartII (all the pull request's own); NoncommutativeAndEquivariantIwasawa unchanged.
- Cross-roadmap citations resolved again where a supplier changed: PhiGammaModulesAndIwasawaCohomology §§1.0, 1.6, 3.4–3.4a, 3.9, 5.3, 5.5, 5.6a, 5.7, 6.2 (headings present; the change adds §§3.4.1 and 3.6a and removes none; §3.4a keeps the finite-`K` Herr–Galois comparison this README consumes); PadicHodgeTheory §§4.2, 4.5, 5.2, 6.1–6.2 (headings present, no heading changed).
- Source locators checked against the text: 0. No target of the seeded sample (0.1, 1.2, 2.1, 5.4a, 5.6, 6.6, 7.2, 7.7, 8.1, 8.4, 8.11, 8.21, 9.2, 9.17, 9.30) lies in a changed passage, since none changed; the README flags no locator as unverified.
- Library declarations opened: none new (no Lean change).
- Record: 10 layers at the merge base, none removed, retitled or added; no heading and no Lean declaration removed.
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only. No `#check @name` comparison was needed (no Lean change).
- Dependency check output: `depcheck: 36 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line (it reads the other roadmaps from `main`, hence R01 is not in it).
- Title and description against the head: the second paragraph (single construction of the exponential in §F.6; §1.4's cup-product dual exponential; adjunction over finite extensions of ℚₚ; trace compatibility by the projection formula) agrees with §§1.0, 1.4, 1.7; the paragraphs added for the two later commits describe other folders; no heading or declaration of this folder is removed, so nothing is left unstated.

Overlap check: read NoncommutativeAndEquivariantIwasawa §F.6 (head), PhiGammaModulesAndIwasawaCohomology §§3.4.1–3.6a and 5.7 (head), PadicHodgeTheory and ColemanIntegration (as in the previous review); the general-base period boundary and exponential are owned by NoncommutativeAndEquivariantIwasawa §F.6 and consumed here (C01); the dual exponential, adjunction and annihilator theorem are owned here and cited back by §F.6 and §7.15 (R01). Eight other open pull requests conflict with this one in this README (tree-wide revisions); one is rebased on the other before either merges, and the description names no order.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared.

Research link: The Bloch–Kato exponential and Kato's dual exponential (Bloch–Kato 1990; Kato 1993, 2004) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, Proposition 1.2.3, Definition 1.2.4, §§1.2.5–1.2.7, cited by §1.4: paywalled, not in the sources cache.
- Kato2004 §§9.1–9.3, cited by §1.4: not in the sources cache.
- BK1990: cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Not tested: §1.4 rests on Kato1993, Chapter II, §1.2 (cup-product isomorphism over a perfect residue field); that text is paywalled and was not read, so the general-base claim was checked by computation on `V=ℚₚ`, `ℚₚ(1)` only.
