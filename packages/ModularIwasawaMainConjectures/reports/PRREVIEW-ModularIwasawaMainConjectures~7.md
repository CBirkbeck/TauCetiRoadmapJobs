# Review of ModularIwasawaMainConjectures (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `a0d9a08`. The change drops the contract gap:automorphic-endpoints and cites AutomorphicCongruences §7.10 directly. That citation is sound. On main, §7.10 has exactly the hypotheses of Burungale–Castella–Skinner Theorem 1.1.2(b): p > 3, good ordinary reduction, E[p] irreducible, and (im). The correction-unit condition appears only in the unsaturated route of AutomorphicCongruences §7.7. So the new sentences are true, and §3.5 keeps its hypotheses and its source range. There is no finding. One small correction concerns untouched text, there are no format notes, and two facts about the board's design plan and two open revisions of AutomorphicCongruences are left for the human reviewers.

## C01 — Untouched text: the README still calls KatoEulerSystems and AutomorphicCongruences "proposed", though both are on main

A reader is told that every interface of these two roadmaps waits on "publication of its complete owner specification in TauCetiRoadmap" (Scope and ownership, line 1909). The change now relies on AutomorphicCongruences §7.10 exactly as main states it. Both folders are on main, at merge-order positions 392 and 408, just before this roadmap at 409. The same wording stands in the overview (line 15), in the preamble of the supplier contracts (line 1932), in the two contract headings and paragraphs (lines 1962, 1966, 1980, 1982), and in the bullet on line 1919. The change edits lines 1919 and 1982 but keeps the word there. The smallest repair is to drop "proposed" and the publication clause at those places. The sentences saying that results resting on these roadmaps are conditional on their outputs would stay. This can be done in a separate pull request, or in the same edit as lines 1919 and 1982.

## Previous findings

The previous review, of the pull request that added this roadmap, left no open finding. Its two deferred points about the board's design plan are settled. The plan now lists gap:tate-twisted-components and gap:central-critical-equality, and its gap:manin-period-comparison now has the README's wording: the fractional period ratio, with the p-unit clause only under E[p] irreducible.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.5 (import sentence and *Needs:* line changed): integral MMC(E,p) from AutomorphicCongruences §7.10 | 11a1 at p=7 | a₇=−2 (ordinary); only 5-isogenies, so E[7] is irreducible; v₁₁(Δ)=5, 7∤5, so the inertia element at 11 is a unit transvection fixing μ_{7^∞}, so (Im) holds | Inside both §3.5 and §7.10 | None |
| Same | y²=x³−4x+7 at p=5 (the example in AutomorphicCongruences §7.10) | Δ=−16·11·97; a₅=2; a₃=−3, X²+3X+3 has discriminant 2, a non-square mod 5; split at 11 (−c₆ ≡ 9 = 3²); 1−1/11 has v₅=1 | In §7.10's range; outside the old correction-unit range | None |
| Same | CM curve, split ordinary p | σ∈G_K: diag(a,a⁻¹), cokernel ℤ_p² or finite; σ∉G_K: det(σ−1)=1−bc=2, a unit, cokernel 0 | (Im) never holds, so the integral clause is non-CM in effect, as BCS Remark 1.1.3(i) says | None |
| Same | 11a1 at p=5; p=3 | E[5] reducible (rational 5-torsion); p=3 fails p>3 | Excluded on both sides | None |
| Scope bullet, line 1919: "§7.10 is stated in the full source range needed here" | Hypothesis lists | BCS Thm 1.1.2(b) (BCS line 59–68): good ordinary, p>3, (irr_Q), (im). §7.10: "exactly the preceding rational endpoint hypotheses" plus a free rank-one quotient; the unit condition p∤r·∏ℓ_q(q⁻¹) appears only in §7.7 | Equal | None |
| Contract paragraph, line 1982: "§7.10 supplies the full BCS integral endpoint under (Im)" | §7.10 on main, at this head, and at the two open revisions of AutomorphicCongruences | Statement and assumption paragraphs are identical in all four texts; on main versus this head, §§7.6–7.10 differ only in AutomorphicCongruences' consumer sentence of §7.9 | The citation resolves with no drift | None |
| BCS contract paragraph (line 2015, "with gap:…" dropped) | BCS Thm 1.1.2(a),(b) | (a) p>3, ordinary, (irr_Q): equality in Λ⊗ℚ_p; (b) plus (im): equality in Λ; no hypothesis (mult) (BCS line 58), no non-CM hypothesis | The README agrees | None |
| Layer 3 Dependencies (line 1367) | AutomorphicCongruences §§7.9, 7.10 | Headings at lines 2091, 2108 on main; §7.10 *Needs:* names no section of this roadmap; merge-order positions 408 < 409 | No upward or cyclic edge | None |
| Headline `ellipticImage_of_residual_surjective` (§3.6, cited in §3.5) | p=5, u=[[1,1],[0,1]] and the identity | (u−1)(x,y)=(y,0), so the cokernel is ℤ₅; the identity gives ℤ₅² | Existential conclusion correct; `Suggested.lean` unchanged | None |

- Source locators checked against the text: BCS Theorem 1.1.2(a),(b), Remark 1.1.3(i),(iii) (BCS line 59–77, p.2), and the proof of Theorem 1.1.2 with (5.2)–(5.4) (BCS line 531–545, p.12). None of the fifteen seeded targets falls in a changed or affected passage.
- Cross-roadmap citations resolved on main: AutomorphicCongruences §§1.11, 2.21, 3.4, 3.7, 3.8, 3.9, 4.3, 4.5, 4.6, 7.9, 7.10, all headings. No roadmap on main, at this head or at an open head cites this roadmap's dropped slug as one of its contracts. The only remaining mentions are in AutomorphicCongruences' own sentences, on main and in two open revisions.
- Dependency check: `depcheck: 47 roadmaps, 193 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass at this head. When rerun by hand, the only failure lists the thirty other folders of this pull request.
- Elaboration of `Suggested.lean` (unchanged by this pull request): three `declaration uses sorry` warnings, at lines 53, 68 and 87, and nothing else. The four elaborated signatures agree with README §§1.2, 3.6 and 3.7, and none has lost a section binder.
- Downstream use: integral MMC(E,p) of §3.5, 7 clauses: E/ℚ → Mathlib `WeierstrassCurve`; p>3 good ordinary → §3.1; (irr_Q) → §1.1; (Im) → §3.5 hypothesis, witnessed by §§1.2 and 3.6; X_ord(E/ℚ_∞) → §3.3 on SelmerIwasawaCohomology; L_p(E/ℚ) → §3.2; equality in Λ → AutomorphicCongruences §7.10.

Overlap check: read AutomorphicCongruences (on main and at two open heads), KatoEulerSystems and ModularIwasawaMainConjecturesPartII (on main). Nothing new is shared. AutomorphicCongruences owns the BCS endpoints, which this roadmap transports. KatoEulerSystems states no BCS endpoint. Part II covers CM forms at every prime.

Source independence: changed passages only. Six changed passages were compared with BCS Theorem 1.1.2 and AutomorphicCongruences §§7.9–7.10; they share nothing beyond the forced formula T/(σ−1)T ≅ ℤ_p. The largest share of locators is FW, 32 of 181 linked locators. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layer 3 transports Burungale–Castella–Skinner's cyclotomic main conjecture for elliptic curves (2025, Theorem 1.1.2), and Layers 1–2 transport the Skinner–Urban (2014) and Fouquet–Wan (2022) main conjectures. Schneider's leading-term theorem (1985) and the p-adic BSD consequences build on them. This rests on the README overview and BCS §1.1.

## Not verifiable

- Nothing in the change. BSDGP, Kobayashi and Silverman stay settled as uncertified, and Serre and Jones as waived; no source was requested.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folders it carries (so that a review of one folder sees every change it must answer for) flagged, on a run by hand that was not told which folders this pull request carries, the thirty other roadmap folders it changes; these are this pull request's own folders, each with a review of its own, and no file outside them changes.

## Source issues

- none

## For the human reviewers

- The board's design plan (`packages/ModularIwasawaMainConjectures/design/plan.json`) still lists gap:automorphic-endpoints with supplier AutomorphicCongruences. The README at this head no longer declares that contract, and the intake reads the plan.
- The open revisions #4458 and #4629 of AutomorphicCongruences keep the eight AutomorphicCongruences sentences saying that this roadmap consumes its endpoints "through its gap automorphic-endpoints". This pull request rewrites those sentences, so whichever merges later must re-read them.
- Not tested: source independence was checked on the changed passages only. The wording and arrangement comparisons of the earlier full reviews were not repeated.
