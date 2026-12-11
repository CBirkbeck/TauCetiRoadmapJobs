# Review of ModularIwasawaMainConjectures (pull request #5337 at 7659f44)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 39 lines changed since `1f9774c`. The re-pointed citations all resolve, and the previous corrections on ownership wording are repaired, but one of them now lands on a section that is narrower than the statement citing it: §0.3(2) asserts torsion of the ordinary Selmer dual for every good ordinary form, while KatoEulerSystems §7.3a at this head proves it for CM forms only under a hypothesis that a later roadmap discharges. That is the one finding. There are three small corrections and no format note; two facts are left for the human reviewers.

## R01 (P2) — §0.3(2) covers CM forms, but the section now cited for it proves the CM case only under a hypothesis that is discharged after this roadmap

§0.3(2) says "If p ∤ N, then X is Λ-torsion (Kato 17.4(1))" for every ordinary datum with trivial character, and its proof note (line 145) and *Needs:* line (line 153) now give KatoEulerSystems §7.3a as the supplier "in the good ordinary case". An implementer who follows the citation at a CM form finds no unconditional statement. Kato's Theorem 17.4(1) (p. 273) has no CM restriction, so the statement is true; what fails is the supply.

At this head §7.3a opens "Let `f` be a newform … with stable lattice `T` as in §4.4 and with the rational cohomological bound of §7.2 in the CM case". §7.2 obtains that bound for CM forms "under the hypotheses of §4.4a", and §§4.4 and 4.4a say "For the CM branch, assume generic vanishing of `H²(T)[1/p]`" and "assume … the cyclotomic elliptic-unit bound". KatoEulerSystems' own consumer list says ModularIwasawaMainConjecturesPartII §§7.8–7.9 and 8.4–8.6 supply these CM instances, and those sections need §§0.1, 0.6 and 0.7 of this roadmap. The section this citation replaced (§4.0 at the head previously reviewed) said "Include the CM case through its induced-character decomposition and the corresponding elliptic-unit argument", so the restriction is new. A datum in the uncovered range: the weight-two newform of level 32 attached to y² = x³ − x at p = 5, where 5 ∤ 32, 5 splits in ℚ(i) and a₅ = 5 + 1 − 8 = −2 is a unit.

Smallest repair: in §0.3(2), its proof note and its *Needs:* line, say that KatoEulerSystems §7.3a gives torsion for forms without CM, and for a CM form under the rational bound of KatoEulerSystems §7.2 that §7.3a assumes there; carry that hypothesis in the statement for CM forms, or restrict the first clause of (2) to forms without CM. The same clause belongs in the two contract sentences that say §§4.4a and 7.3a "supply … the rational bounds" (the KatoEulerSystems bullet of Scope and ownership, line 1920, and the first paragraph of the KatoEulerSystems contract, line 1967). Scope and ownership can then name ModularIwasawaMainConjecturesPartII as the downstream roadmap that proves the CM instances, without making it a supplier.

## C01 — The overview still speaks of "the two proposed roadmaps"

The change removes "proposed" from the two preceding sentences of the overview and from Scope and ownership, but the next sentence (line 15) still reads "Results resting on the two proposed roadmaps are conditional on their outputs", which now has no antecedent and contradicts the new scope paragraph. KatoEulerSystems and AutomorphicCongruences are both on main. Drop the sentence, or write "Results resting on KatoEulerSystems and AutomorphicCongruences use the outputs named in the supplier contracts".

## C02 — The description does not say that the README stops treating its two suppliers as proposed

The description's only words on this folder are "Update the corresponding citations in `PadicFamilies` and `ModularIwasawaMainConjectures`". The head also replaces the scope paragraph that made every KatoEulerSystems and AutomorphicCongruences interface "conditional on publication", removes the matching sentence from the opening of the supplier contracts, and retitles the two contract headings (to "From KatoEulerSystems and the analytic/regulator suppliers" and "From AutomorphicCongruences"; no roadmap links to the old anchors). One sentence would cover it: "In `ModularIwasawaMainConjectures`, drop the wording that treated KatoEulerSystems and AutomorphicCongruences as proposed suppliers, and retitle the two contract headings."

## C03 — Untouched text: nine supplier contracts are still written as "must provide" gaps

Carried from the previous review; the change adds none and removes none. The README asks a supplier for a statement instead of citing one in nine places: modular-zeta-extensions and central-critical-specialization (KatoEulerSystems), signed-regulators (PadicHodgeRegulators), tate-twisted-components and central-critical-equality (AutomorphicCongruences), manin-period-comparison (GrossZagierAndArithmeticHeights), approximant-period-units and general-exceptional-zero-families (PadicFamilies), global-flat-duality (ArithmeticGaloisDuality). For each, the repair is to state the result in the supplier as a new section at the end of the layer named in the contract and cite it, or to state it here if it is special to this roadmap. Not blocking.

## Questions for the author

- KatoEulerSystems §7.3a takes its lattice "as in §4.4", and §4.4 and §§5.1–5.3, which §7.3a needs, are stated for admissible (f, λ) only. Does §0.3(2) intend every coefficient place of a form without CM, including a place over a ramified place of Momose's quaternion algebra? I did not check whether such a place can be good ordinary with trivial character, nor how Kato's proof of 17.4(1) treats it, so I raise no change.

## Previous findings

The previous review, of `1f9774c`, left no finding (no R-numbered point). Its four small corrections:

- C01 — repaired: the sentence "remain owned by PadicFamilies §4.0" is gone; line 1971 reads "rational in KatoEulerSystems §7.3a"; the supply-order chain is replaced by "KatoEulerSystems supplies the geometric classes, reciprocity and single-form bounds"; the bullet is "KatoEulerSystems and its extension contract".
- C02 — repaired: all seven places cite KatoEulerSystems (§7.3a in §§0.3 and 1.3; §§3a.3–3a.4 in §§0.10 and 4.1; §§0.0, 3a.3–3a.4 in the Layer 0 Dependencies). The new target of the §0.3 citation is narrower than the statement: R01.
- C03 — partly repaired: "proposed" is removed from Scope and ownership, the contract headings and their paragraphs; line 15 keeps "the two proposed roadmaps" (C01 above).
- C04 — not repaired: the nine inherited contracts stand (C03 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.3(2), first clause, with its new supplier KatoEulerSystems §7.3a | Level 32 CM form at p=5; 11a1 at p=7; Kato 17.4(1) | Level 32: #E(𝔽₅)=8, a₅=−2 unit, 5∤32, CM: §7.3a conditional. 11a1: a₇=−2, non-CM, admissible: supplied. Kato: no CM restriction | True; unsupplied at CM forms | R01 |
| §1.3, "hold rationally by KatoEulerSystems §7.3a" for f and f⊗χ_K | q∥N with trivial character; CM form | q∥N forces Steinberg at q; a CM newform has no prime exactly dividing its level, so f and its twist are non-CM | Supplied: §7.3a rational bound, p∤N, a_p unit | None |
| §0.10 and §4.1 *Needs:*, "KatoEulerSystems §§3a.3–3a.4 for geometric reciprocity" | Weight 2, r=1, three cases p∣M; p∤M, p∣N; p∤MN | §3a.3 Euler operators of degree 0, 1, 2: 1; 1 − p⁻¹T′(p)⟨1/p,1⟩; plus p⁻¹⟨1/p,1/p⟩ term. §3a.4: eigenform formula | States what is used | None |
| Scope bullet and contract paragraph: integral bounds in §§4.4a, 7.3a "retain the full integral SL₂(ℤ_p)-image hypothesis"; no rank-one-coinvariant shortcut | p=2; σ=[[1,1],[0,1]] | §4.4a and §7.3a both: p odd, image ⊇ SL₂(ℤ_p). p=2 excluded both sides. coker(σ−1)=ℤ_p rank one, group generated ≅ ℤ_p ⊉ SL₂(ℤ_p) | Agree | None |
| Contract paragraph: "moment and norm relations", "local degree-two correction at exceptional characters" | k=2, r=1, ℓ∤N and ℓ∣N | §0.0 norm factor 1 − A_ℓ/ℓ + B_ℓ/ℓ and 1 − A_ℓ/ℓ; §4.4a keeps the weight-two potentially multiplicative exceptional term | Supplied | None |
| Same sentences: "supply … the rational cohomological and ordinary bounds" | CM form | §4.4a: CM case assumes degree-two vanishing and the elliptic-unit bound; §7.3a assumes the §7.2 bound | Conditional at CM | R01 |
| New scope paragraph: "AutomorphicCongruences supplies the reverse bounds" | Its §§1.11, 2.21 on main; dependency check | §1.11 Skinner–Urban divisibility, §2.21 Fouquet–Wan reverse divisibility; no edge from it to this roadmap | True | None |
| Overview line 15: "the two proposed roadmaps" | Both roadmaps on main | Both present on main; no sentence at this head calls either proposed | Out of date | C01 |

The rows of the previous review for untouched statements, including the headline `ellipticImage_of_residual_surjective`, stand as in the previous review, of `1f9774c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.3, proof note and *Needs:* | KatoEulerSystems §7.3a | yes, at this head | no for CM forms (hypothesis); yes otherwise for admissible pairs | R01; question |
| §0.3, proof note and *Needs:* | SelmerIwasawaCohomology §§3.18–3.20 | yes, on main | yes: structure hypotheses, surjective localization, no pseudo-null submodule, each under Greenberg's stated hypotheses | unchanged item of a changed line |
| §0.3, proof note and *Needs:* | SelmerIwasawaCohomology §3.21 | yes, on main | yes: Fitting equals characteristic for torsion X with no finite submodule over `O[[T]]` | unchanged item of a changed line |
| §0.10, route and *Needs:* | SelmerIwasawaCohomology §§2.19, 3.12 | yes, on main | yes: Poitou–Tate for Selmer groups; Iwasawa duality with involution and local errors | untouched lines |
| §0.10, route and *Needs:* | PadicHodgeRegulators §§8.8, 8.22 | yes, on main | yes for the crystalline regulator and the elliptic ordinary Coleman map; general-weight ordinary map is the inherited contract | untouched lines; C03 |
| §0.10 | KatoEulerSystems §§6.2, 6.4 | yes | yes: scalar regulator, equality with Kato's p-adic L-function | unchanged sections |
| §0.10 | KatoEulerSystems §§3a.3–3a.4 | yes | yes: two-index law and eigenform formula | — |
| Layer 0 Dependencies | KatoEulerSystems §§0.0, 3a.3–3a.4, Layers 2, 4–7 | yes | yes | Layers 4 and 7 hold §§4.4a, 7.3a |
| §1.3, text and *Needs:* | KatoEulerSystems §7.3a | yes | yes: forms there are non-CM | — |
| §1.3 *Needs:* | KatoEulerSystems §4.3; AutomorphicCongruences §1.11 | yes | yes | unchanged items of a changed line |
| §4.1 *Needs:* | KatoEulerSystems §§3a.3–3a.4, 7.9; AutomorphicCongruences §4.5; SelmerIwasawaCohomology §3.11 | yes | yes | only the reciprocity item changed |
| §5.4, route and *Needs:* | AutomorphicCongruences §4.5 | yes, on main | yes for the equality on the untwisted family point and Cor. 5.3; the twist r=k/2 is the inherited contract | unchanged item of a changed line; C03 |
| §5.4, route and *Needs:* | SelmerIwasawaCohomology §3.11 | yes, on main | yes: restriction control with invariant and localization error terms, discrete p-primary A | unchanged item of a changed line |
| §5.4 *Needs:* | KatoEulerSystems §§7.9, 3a.3–3a.4 | yes | yes: central-critical finiteness; two-index law and eigenform formula | reciprocity item changed |
| Scope bullet, KatoEulerSystems | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.4a, 7.3a | yes | yes, with the CM hypothesis unstated here | R01 |
| Scope bullet, KatoEulerSystems | KatoEulerSystems §§2.2, 4.2–4.3, 5.1–5.4, 6.2–6.6, 7.2, 7.4, 7.6, 7.9 | yes, all headings present | yes, as in the previous review | only "proposed" removed |
| Contract paragraphs, KatoEulerSystems | the same sections; §7.3a for the rational ordinary divisibility | yes | yes | — |
| Contract paragraph, AutomorphicCongruences | AutomorphicCongruences §§1.11, 2.21, 3.4, 3.7–3.9, 4.3, 4.5–4.6, 7.9–7.10 | yes, on main | yes: titles match the uses named | only "proposed" removed |

- Source locators checked against the text: Kato Theorem 17.4(1)–(3) (Kato line 6071–6084, printed p. 273). Of the fifteen seeded targets, §§0.3, 0.10 and 1.3 fall in changed passages; only §0.3's changed sentence carries a source locator, and it is right.
- Cross-roadmap citations resolved: KatoEulerSystems §§0.0, 3a.3, 3a.4, 4.4, 4.4a, 7.2, 7.3a at this head; AutomorphicCongruences, eleven sections, on main; no citation of PadicFamilies §4.0 remains in the README.
- Record: 2 contract headings retitled, 0 layers removed, retitled or added; 7 layers at the merge base, all kept; no Lean declaration changed.
- Dependency check: `depcheck: 28 roadmaps, 142 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass; nine inherited supplier gaps (C03). No file changes outside the pull request's eight roadmap folders.
- Elaboration of `TauCetiRoadmap/ModularIwasawaMainConjectures/Suggested.lean`: three `declaration uses sorry` warnings (lines 53, 68, 87), nothing else; the file is unchanged since `1f9774c`, so its four signatures stand as compared there.
- Pull request text: the sentences on this folder agree with the head except for the omission in C02.

Overlap check: read KatoEulerSystems and PadicFamilies (at this head), AutomorphicCongruences and ModularIwasawaMainConjecturesPartII (main, and Part II at this head); nothing shared: KatoEulerSystems owns the classes, reciprocity and single-form bounds, AutomorphicCongruences the reverse bounds, Part II the CM instances (R01 concerns their order, not their owner).

Source independence: changed passages only; 3 changed passages compared with 2 texts (Kato Theorem 17.4, KatoEulerSystems §§4.4a and 7.3a), none shared beyond the forced hypothesis on the SL₂(ℤ_p) image; largest share FW, 32 of 181 linked locators (count of an earlier full review, locators unchanged); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 transport the cyclotomic main conjectures of Skinner–Urban (2014), Fouquet–Wan (2022) and Burungale–Castella–Skinner (2025) for modular forms and elliptic curves, with Kato's (2004) Euler-system divisibility as the other inclusion; Schneider's leading-term theorem (1985) and p-adic BSD consequences build on them. Rests on the README overview and Kato §§12, 17.

## Not verifiable

- Nothing in the change. BSDGP, Kobayashi, Silverman and GS stay settled as uncertified, Serre and Jones as waived; no source was requested.

## Source issues

- none

## For the human reviewers

- The merge order lists PadicFamilies before KatoEulerSystems; at this head PadicFamilies §§4.0.1–4.0.3 take their single-form inputs from KatoEulerSystems, reversing that supply. The dependency check reports no problem for either roadmap.
- Not tested: source independence was checked on the changed passages only; the wording and arrangement comparisons of the earlier full reviews were not repeated.
