# Review of ModularityAndLanglandsExtensions (pull request #4867 at bc16063)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 48 changed lines since `a0d9a08`. Checked: the new §2.53 against Böckle–Iyengar–Paškūnas and Emerton–Gee; the new §3.33 against Chenevier–Taïbi's restatement of Arthur's Theorem 1.5.3(b) (Arthur's own text was not available); the new PadicHodgeTheory contract; the two consumer lines; and the two reference entries. Both statements and all six Checks are correct. There is one finding: §2.53's proof route rests on Emerton–Gee's Theorem 6.3.2, but no section here, no supplier and no pinned declaration provides it, and the *Needs:* line names only p-adic Hodge theory. There is one small correction (the new reference entries list the consumer's locators instead of this README's) and no format notes. One point is left for the human reviewers: Arthur's text was not read.

## R01 (P2) — The proof route of §2.53 rests on Emerton–Gee's Theorem 6.3.2, which nothing in the plan provides

The *Needs:* line of §2.53 (line 1258, "PadicHodgeTheory §§3.3–3.6") reads as the complete list of prerequisites. An implementer of §2.53 would therefore expect a result about periods and characters. So would CompletedCohomologyAndLocalGlobalCompatibilityPartII §5.2, which builds its "local route, every p" on §2.53. In fact the inductive step is the lifting theorem for extensions. Its only known proof goes through the Emerton–Gee moduli stacks of étale (φ,Γ)-modules.

How I know: the paragraph after the statement (line 1248) says the proof "uses Emerton–Gee's Theorem 6.3.2". Böckle–Iyengar–Paškūnas's proof of Proposition 2.7 (p. 7) applies that theorem at every step of the induction. Emerton–Gee's Theorem 6.3.2 (printed p. 165) is a statement about a component of the crystalline lifting ring `Spec R^{crys,λ}`. In §1.2 (p. 2) Emerton and Gee say they do not know how to prove the existence of crystalline lifts without the stacks. PadicHodgeTheory §§3.3–3.6 on main supply periods, labelled weights, determinants with their filtrations and crystalline characters. §3.3 also has the criterion for an extension to be de Rham, which is the analogue of Emerton–Gee's Lemma 6.3.1. None of these sections lifts a residual extension class. No roadmap on main and none at an open head states Theorem 6.3.2 or the Emerton–Gee stack. LocalGaloisDeformationRings §4.14.1 is only the rank-two comparison with Breuil–Kisin modules.

Smallest change: the input could be stated in §2.53 as a second target sentence, with its hypotheses. Take `ρ̄_d` with a crystalline lift of labelled weights λ, an extension of an irreducible `ᾱ` by `ρ̄_d`, and a crystalline lift of `ᾱ` whose weights are slightly greater than λ. In Emerton–Gee's convention, which is this README's (`HT(ε)=−1`), that means: at every τ, each weight of the lift of `ᾱ` is at least one more than each weight in λ, and at least two more at some τ. Then the extension has a crystalline lift whose subrepresentation is a crystalline lift of `ρ̄_d` of weights λ (Emerton–Gee, Theorem 6.3.2, p. 165). The sentence would say that its proof uses the Emerton–Gee stack, owned here. The *Needs:* line would then add LocalGaloisDeformationRings §3.4, which supplies the crystalline lifting rings the theorem is stated on. Alternatively, declare this input as a supplier gap on a roadmap that will own the stack.

## C01 — The two new reference entries list the consumer's locators, not this README's

"Reference: bipd-2022" (line 3468) lists Corollary 2.8, Theorem 3.3, the proof of Theorem 4.2, Lemma 5.1 and Corollary 5.2, and no section of this README cites any of them. "Reference: emerton-gee-2023" (line 3472) lists Theorem 1.2.2, Definition 6.4.2 and Theorem 6.4.4(1), also not cited here. It omits Theorem 6.3.2, p. 165, which is the only Emerton–Gee locator §2.53 cites. Both entries are word for word the BIPD and EG entries of CompletedCohomologyAndLocalGlobalCompatibilityPartII's reference list. As a result, a reader looking for the result §2.53 rests on is pointed at Theorem 6.4.4, the potentially diagonalizable version that §2.53 explicitly does not assert. The fix is to list "Propositions 2.6–2.7, pp. 6–7" and "Theorem 6.3.2, p. 165". All of the page numbers as printed are correct.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.53 statement vs BIP Prop. 2.7 | hypotheses at p. 7; abstract; p = 2 | BIP: any ρ̄, crystalline ψ lifting det ρ̄, enlarge L; abstract says all p-adic fields; README adds embeddings into E′, matching BIP §1.4 | matches, p = 2 supported | none |
| §2.53, n = 1 | ρ̄ a character | ρ = ψ, reduction det ρ̄ = ρ̄, one weight per τ, regularity vacuous | Check true | none |
| §2.53, K = ℚ_p, ρ̄ = 1⊕ω̄⁻¹, ψ = ε⁻¹ | p odd and p = 2 | weights {0,1} with HT(ε) = −1; det ε⁻¹; reduction 1⊕ω̄⁻¹ (= 1⊕1 at p = 2) | Check true | none |
| §2.53 Check 3 (weight sum) | n = 2, ψ of weight w at τ | w = 0 → {1,−1}; w = 3 → {0,3}; jump of ∧² equals the sum of the jumps | true | none |
| §2.53 route | inputs of BIP Props. 2.6–2.7 | Lemma 2.1, Conrad B.4 → PH §3.6; unramified induction → PH §3.3; BIP-21 Lemma 6.5 → PH §3.6; EG Thm. 6.3.2 → no owner | unowned input | R01 |
| §3.33 statement | F = ℚ; S₁₈ form × trivial; π × π | opposite type: ε = i¹⁸ = −1 (excluded); same type π × π: +1; CT footnote 7 attributes the same-type result to Arthur Thm. 1.5.3(b) | true | none |
| §3.33 Check 1 | Λ(s,π) = Γ_ℂ(s+17/2)L(f,s+17/2) | dim S₁₈(SL₂ℤ) = 1; ε = (−1)^{18/2} = −1; LevelOne §1.8's Check gives the same | true | none |
| §3.33 Check 2 | trivial character over ℚ(√5) | `Λ₀(s) = 5^{1/2−s} Λ₀(1−s)`; value 1 at s = 1/2; matches AL.3.6.2's own Check | true | none |
| §3.33 Check 3 | primitive quadratic χ mod q | `ε(s,χ) = W(χ)q^{1/2−s}`; τ(χ) = √q or i√q gives W(χ) = 1 | true | none |
| PH §§3.3–3.6 contract | main README lines 604–700 | §3.3: de Rham functor preserves determinants with filtrations; §3.6: labelled weights, crystalline-character criterion. PH weights = −jumps; only distinctness used | resolves | none |
| Reference entries | BIP pages; EG page | Props 2.6/2.7 pp. 6/7; Cor 2.8 p. 7; Thm 3.3 p. 8; proof of 4.2 p. 10; 5.1/5.2 p. 11; EG 6.3.2 p. 165 | pages right, lists mismatched | C01 |
| Headline §4.34 (Lean) | Suggested.lean unchanged | `satoTate_elliptic` elaborates; `sorry` the only warning; other headlines named as not statable in docstring | unchanged | none |

- Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §5.2, local route, 3 clauses. A crystalline ψ with prescribed values on `μ_p∞` comes from PadicHodgeTheory §3.6. A regular crystalline lift with determinant ψ comes from §2.53 (the statement fits; the route is R01). Placement on each component comes from the consumer's own gap on framed-ring components.
- Downstream use: LevelOneAutomorphicFormsForClassicalGroups §1.8, 3 clauses. The type comes from §3.4. `ε(1/2,π×π′)` comes from AutomorphicLFunctionsAndLocalFactors §AL.3.6.2. Its value 1 for pairs of the same type comes from §3.33, stated over any number field, which contains the case over ℚ the consumer asks for.
- Source locators checked against the text: 9, in 3 sources: bipd-2022 lines 243, 281–313, 314, 349, 428, 454, 464; Emerton–Gee lines 188–190, 770, 6794, 6816–6828; Chenevier–Taïbi lines 750–754, 1683.
- Cross-roadmap citations resolved: PadicHodgeTheory §§3.3–3.6, AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 and EndoscopicTransferAndUnitaryTraceComparison §11.0h on main. The [Trace inputs] anchor (line 3093) resolves. At this head, CompletedCohomologyAndLocalGlobalCompatibilityPartII cites §2.53 at lines 319, 329 and 600, and LevelOneAutomorphicFormsForClassicalGroups cites §3.33 at lines 342, 383 and 3113.
- Dependency check: `depcheck: 47 roadmaps, 216 edges, 0 problem(s)`; no UPWARD or CYCLE line. In the merge order AutomorphicLFunctionsAndLocalFactors (102), PadicHodgeTheory (133) and EndoscopicTransferAndUnitaryTraceComparison (161) all come before this roadmap (270).
- Automatic checks: all passed on the worker's run. Elaboration of `Suggested.lean` (unchanged by the diff): `sorry` at line 65 is the only warning. The pull request changes nothing outside its 31 roadmap folders.
- Record: the merge-base README has 6 layers and this head keeps all of them, retitling none; 5 headings are added and none removed. No id is dropped and no open pull request drops an id this README cites.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text. They stand as accepted on main and were not re-verified. The README flags no locator as unverified.
- Previous review of this folder: it had no finding or correction outstanding, so there was nothing to repair.
- Overlap check: read AutomorphicGaloisRepresentationsPartII, PotentialAutomorphyInfrastructurePartII and ModularityAndLanglandsExtensionsPartII (the closest lists), and by object LocalGaloisDeformationRings, CompletedCohomologyAndLocalGlobalCompatibility and its Part II, EndoscopicTransferAndUnitaryTraceComparison and LevelOneAutomorphicFormsForClassicalGroups. Nothing is shared: Böckle–Iyengar–Paškūnas's Proposition 2.7 and Arthur's Theorem 1.5.3(b) are stated only here. Their consumers had asked for them in gap contracts addressed to this roadmap. Nobody states Emerton–Gee's Theorem 6.3.2 (R01).

Source independence: changed passages only; 6 passages compared with 3 sources: the statement, route paragraph and Checks of §2.53 with bipd-2022 Props. 2.6–2.7 and Emerton–Gee Thm. 6.3.2; the statement, route paragraph and Checks of §3.33 with Chenevier–Taïbi's restatement. Nothing is copied; the longest shared run is 3 words ("crystalline character ψ"). No layer is added, removed or reordered, so the arrangement was not compared again (in previous reviews the largest share was blggt-2014-v4, contents independent).

Research link: §2.53 is the step (crystalline lifts with fixed determinant) that makes Böckle–Iyengar–Paškūnas's Zariski density of crystalline points (2022) hold for every p. Density in completed-cohomology local–global compatibility consumes it. §3.33 is Arthur's Theorem 1.5.3(b) (2013), which Chenevier–Taïbi use in their level-one classification. This rests on the README's references and the texts read.

## Not verifiable

- Arthur 2013, Theorem 1.5.3(b), pp. 47–48 of the 2011 manuscript (cited by §3.33 and §3.4): there is no copy in the sources cache, and the Clay archive URL tried returned HTTP 404. The content was checked only against Chenevier–Taïbi's footnote 7 and §5.1, which attribute the same statement to it; the pages were not checked.
- The publication of bipd-2022 in Proc. Natl. Acad. Sci. USA 120 (2023): not checked (arXiv v1 read).

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder (so that a review sees every file it would merge) flagged, when I reran it, the 30 other roadmap folders this pull request adds or revises; they belong to the pull request itself and each has its own review, so they are not changes outside the folder.

## Source issues

- none

## For the human reviewers

- Not tested: Arthur's *Endoscopic Classification* (§3.33's only source; README "Reference: arthur-2013") could not be read from a legal copy. Wording and page locators were not compared; only the statement was checked, against Chenevier–Taïbi's restatement.
