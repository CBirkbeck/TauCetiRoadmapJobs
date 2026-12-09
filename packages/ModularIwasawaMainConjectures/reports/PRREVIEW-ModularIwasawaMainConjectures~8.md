# Review of ModularIwasawaMainConjectures (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `a0d9a08`. The change removes the contract gap:automorphic-endpoints and cites AutomorphicCongruences §7.10 directly, in §3.5, the Layer 3 Dependencies, the scope bullet and the supplier contract. I checked each new sentence against §§7.7, 7.9 and 7.10 of AutomorphicCongruences (on main, at this head and at its two open revisions) and against Burungale–Castella–Skinner Theorem 1.1.2: §7.10 has exactly the hypotheses of part (b), and the correction-unit condition belongs only to the unsaturated route of §7.7, so the new sentences are true. Accepted with no finding; one small correction on untouched text, no format note, and two facts left for the human reviewers.

## C01 — Untouched text: the README still calls KatoEulerSystems and AutomorphicCongruences "proposed", though both are on main

A reader of Scope and ownership (line 1909) is told that every interface of these two roadmaps is "conditional on publication of its complete owner specification in TauCetiRoadmap" and "not an interface asserted to be present on main", while the change now relies on AutomorphicCongruences §7.10 exactly as main states it. Both folders are on main, at positions 392 and 408 of the merge order, before this roadmap at 409. The same word stands in the overview (line 15), the preamble of the supplier contracts (line 1932), the two contract headings (lines 1962, 1980), the Kato bullet (line 1917) and the AutomorphicCongruences bullet and contract paragraph that the change edits (lines 1919, 1982). The smallest repair drops "proposed" and the publication clause at those places; the sentence that results resting on these roadmaps are conditional on their outputs stays true (§7.10 itself rests on AutomorphicCongruences' own contract for the saturated Kato-to-Néron comparison). A separate pull request is the right place, apart from lines 1919 and 1982, which this one already touches.

## Previous findings

The previous review read a head at which this folder and `TauCetiRoadmap/AutomorphicCongruences/` are identical to the present ones; it left no finding. Its one small correction (C01 above) is not repaired; it lies in untouched text and does not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.5, import sentence and *Needs:* line: integral MMC(E,p) from AutomorphicCongruences §7.10 | 11a1 at p=7 | a₇=−2, ordinary; isogeny class has only 5-isogenies, so E[7] irreducible; Δ=−11⁵, 7∤5, so inertia at 11 gives a unit transvection: (Im) | Inside §3.5 and §7.10 | None |
| Same | y²=x³−4x+7 at p=5 (the Check of §7.10) | Δ=−16·1067=−16·11·97; #E(𝔽₅)=4, a₅=2; 10/11 has v₅=1, so the §7.7 unit condition fails | In §7.10's range, outside the unit range: §7.10 is the wider statement | None |
| Same | σ=[[1,p],[0,1]]; σ=1; p=3; 11a1 at p=5 | cokernels ℤ_p⊕ℤ/p and ℤ_p²: (Im) fails; p=3 fails p>3; E[5] reducible | Excluded on both sides | None |
| Scope bullet (line 1919): §7.10 "is stated in the full source range needed here" | Hypothesis lists | BCS Thm 1.1.2(b) (BCS line 59–68): good ordinary, p>3, (irr_Q), (im). §7.10: the §7.9 hypotheses plus the free rank-one quotient; unit condition only in §7.7 | Equal | None |
| Contract paragraph (line 1982): "§7.10 supplies the full BCS integral endpoint under (Im)" | §7.10 on main, at this head, at the two open revisions | The text from the §7.10 heading to the layer's Examples is byte-identical in all four | Citation resolves, no drift | None |
| BCS contract paragraph (line 2015) | BCS Thm 1.1.2(a),(b), Remark 1.1.3 | (a) equality in Λ⊗ℚ_p under p>3, ordinary, (irr_Q); (b) in Λ with (im); (mult) removed (BCS line 58); no non-CM hypothesis | README agrees | None |
| Layer 3 Dependencies (line 1367): §§7.9–7.10 "for the two BCS branches" | AutomorphicCongruences headings and *Needs:* | §7.9 and §7.10 exist; their *Needs:* name no section of this roadmap; merge order 408 < 409 | No upward or cyclic edge | None |
| §3.4 (untouched, affected: cites §7.9) | 11a1 at p=7; p=3 | §7.9: p>3 ordinary, E[p] irreducible, equality after inverting p; same as §3.4 | Agrees | None |
| Headline `ellipticImage_of_residual_surjective` (§3.6, used by §3.5) | u=[[1,1],[0,1]], u=1 over ℤ₅ | (u−1)(x,y)=(y,0): cokernel ℤ₅, rank one; identity: ℤ₅² | Existential conclusion right; file unchanged | None |

- Source locators checked against the text: BCS Theorem 1.1.2(a),(b) and Remark 1.1.3(i),(iii) (BCS line 59–77, printed p.2). None of the fifteen seeded targets lies in a changed or affected passage.
- Cross-roadmap citations resolved: AutomorphicCongruences §§7.7, 7.9, 7.10 on main, at this head and at both open revisions; no file of this pull request's tree still names gap:automorphic-endpoints.
- Record: 0 headings removed, 0 added; 7 layers at the merge base, all kept with their titles; no Lean declaration changed.
- Dependency check: `depcheck: 36 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass. No file outside the pull request's own roadmap folders changes.
- Elaboration of `TauCetiRoadmap/ModularIwasawaMainConjectures/Suggested.lean`: three `declaration uses sorry` warnings (lines 53, 68, 87), nothing else. The four elaborated signatures were compared with README §§1.2, 3.6, 3.7; none lost a section binder.
- Downstream use: integral MMC(E,p) of §3.5, 7 clauses: E/ℚ → Mathlib `WeierstrassCurve`; p>3 good ordinary → §3.1; (irr_Q) → §1.1; (Im) → hypothesis of §3.5, witnessed by §§1.2, 3.6; X_ord(E/ℚ_∞) → §3.3 on SelmerIwasawaCohomology; L_p(E/ℚ) → §3.2; equality in Λ → AutomorphicCongruences §7.10.
- Pull request text: its statement that one gap becomes a citation of sections main already had (AutomorphicCongruences §§7.9–7.10), and that eight AutomorphicCongruences lines are reworded, agrees with the head (eight lines changed there, six here).

Overlap check: read AutomorphicCongruences (main and its two open revisions), KatoEulerSystems and ModularIwasawaMainConjecturesPartII (main); nothing shared: AutomorphicCongruences owns the BCS endpoints that this roadmap only transports, KatoEulerSystems states no BCS endpoint, Part II treats CM forms.

Source independence: changed passages only; 6 changed passages compared with 2 texts (BCS Theorem 1.1.2 and AutomorphicCongruences §§7.9–7.10), none shared beyond the forced formula T/(σ−1)T ≅ ℤ_p; largest share FW, 32 of 181 linked locators (count of the previous review, text unchanged); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 3 transports the cyclotomic main conjecture for elliptic curves of Burungale–Castella–Skinner (2025, Theorem 1.1.2); Layers 1–2 transport Skinner–Urban (2014) and Fouquet–Wan (2022); Schneider's leading-term theorem (1985) and p-adic BSD consequences build on them. Rests on the README overview and BCS §1.1.

## Not verifiable

- Nothing in the change. BSDGP, Kobayashi, Silverman and GS stay settled as uncertified, Serre and Jones as waived; no source was requested.

## Source issues

- none

## For the human reviewers

- The board's design plan (`packages/ModularIwasawaMainConjectures/design/plan.json`) still lists gap:automorphic-endpoints with supplier AutomorphicCongruences; the README at this head no longer declares it, and the intake reads the plan.
- The open revisions #4458 and #4629 of AutomorphicCongruences each keep eight sentences saying this roadmap consumes its endpoints "through its gap automorphic-endpoints"; this pull request rewrites those sentences, so whichever merges later must re-read them.
- Not tested: source independence was checked on the changed passages only; the wording and arrangement comparisons of the earlier full reviews were not repeated.
