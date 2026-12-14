# Review of EllipticCurveModularityPartIIGL2TypeAbelianVarieties (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of 60 changed lines since `0c812c7`. Eight of them (four lines of the README) repair the previous small correction: the three citations of “The newform of an elliptic curve” now name EllipticCurveModularity §R29.3.5 and the second citation in step 1 of §4.3 names AutomorphicGaloisRepresentationsPartII §AG2.P.4; both sections were opened at this head and state what is used. The other 52 lines are the generated `STATUS.md` and `PROGRESS.md`, which arrived by merging `main`. No statement, layer or `Suggested.lean` declaration changes. Accepted, with no small correction and one format note carried from the previous review; nothing is left for the human reviewers.

## N01 — The scope sentence says the imports are at the layers “specified below”

Line 1473 ends “imported at the layers specified below”, but `## Scope and ownership` stands after Layers 1–6: “above”.

## Previous findings

The previous review had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: lines 972, 979 and 1508 read “§R29.3.5 (The newform of an elliptic curve)”, “the newform of `E₀` of §R29.3.5”, and “(§R29.3.5, The newform of an elliptic curve)”; line 928 reads “likewise preserved by §AG2.P.4”. With this the description's sentence on citations by title holds in this folder.
- N01 — not repaired: line 1473 still ends “imported at the layers specified below”. It is N01 above.

The format notes of earlier rounds on untouched text (the pointers “above”/“below” at lines 82, 1088 and 1495; `TateModule.lambdaTateModule` and `TateModule.residualRep` in code font; §1.1's phrase on D acting “on `End⁰_ℚ(A)`”; §6.3's own deduction; §1.3 step 4) are unchanged and lie in text this change does not affect.

**Automatic checks.** All passed at this head. The check of the direction of supply (a roadmap may cite only roadmaps on `main` or earlier in the merge order) reports 24 roadmaps, 116 edges and 0 problems, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with `declaration uses sorry` three times and nothing else. Against `main`, the pull request changes only the README of this folder (8 insertions, 8 deletions) and nothing outside the roadmap folders it lists as its own.

**The pull request's text.** The title and description were read against this head. The description has no entry for this folder; its general sentence (“Citations elsewhere that name a single section's title or object now name that section”) now describes the folder's whole change, the eight citation lines. Nothing in it is contradicted here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.5 (dimension-one compatibility), citing EllipticCurveModularity §R29.3.5 | 11a1; a second attached newform at level M | 11a1: `E = ℚ`, `ε = 1`, `K_f = ℚ`, level 11, `a₂ = −2`, `a₃ = −1`. §R29.3.5's uniqueness: any attached F at level M has `M = N_E`, equal coefficients | §R29.3.5 defines `F_E` with attachment, good coefficients, uniqueness, integrality: what §4.5 and its step 2 use | none |
| §4.3 step 1 (coefficient extension preserves Strict), citing §AG2.P.4 | cyclotomic rank one under `E ⊂ E′`; dual | Cyclotomic: `P_v = X − q⁻¹`, label −1 unchanged by extension; dual gives `X − q`, label +1 | §AG2.P.4 proves Weak and Strict preserved under the raw operations of §5.0d, which list coefficient extension and dual | none |
| Supplier table (line 1508), §R29.3.5 and §R29.3.1 | as row 1 | as row 1; §R29.3.1 heading stands at this head | both ids resolve with the quoted titles | none |

The rows of the previous review for untouched statements (the headlines `ribetTheorem21`, `totallyRealOrCm`, `ribetTheorem61`, §1.4, §3.4, the scope sentence on §S6.3) stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.3 (step 1) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, at this head | yes: preservation of Weak and Strict under the supplied raw operations | both citations in the step now name the section |
| §4.3 (step 1, *Needs:*) | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: carrier whose API transports data under coefficient extension, dual, restriction, sum, tensor, Tate twist | unchanged |
| §4.3 (step 1, *Needs:*) | AutomorphicGaloisRepresentations §§3.11, 4.9, 7.3 | yes | yes, as in the previous review; those sections did not change since | unchanged |
| §4.5 (statement, step 2) | EllipticCurveModularity §R29.3.5 | yes, at this head | yes: `F_E`, `IsNewformOf E F_E`, uniqueness at any positive level | |
| §4.5 (statement, step 2, *Needs:*) | EllipticCurveModularity R29.4–R29.6 | yes | yes, as in the previous review; R29.4 is an undivided layer and “The level is the conductor” a target in it | unchanged |
| §4.5 (good-prime comparison, *Needs:*) | EllipticCurves Layers 3–4 and 4.5a | yes, at this head | yes: Layer 3 defines the Frobenius trace `#F + 1 − #E(F)`; Layer 4 has minimality, good reduction and the exponent `v(Δ) − m + 1` (`I₀`: 0, `Iₙ`: n − n + 1 = 1); §4.5a.7 semistability | unchanged in this README; since the previous head EllipticCurves changed only *Needs:* lines in these layers (library names qualified, §1.12 added), no statement or id |
| Supplier table | EllipticCurveModularity §§R29.3.1, R29.3.5 | yes, at this head | yes | |

- Source locators checked against the text: none; no changed line carries a source locator (the Carayol sentence of §4.3 step 1 is unchanged and was checked in the previous review). The seeded sample's targets lie in untouched sections.
- Library declarations opened: none; `Suggested.lean` is unchanged (0 declarations added, removed or restated).
- Cross-roadmap citations resolved: the 4 changed citations and the other citations of §4.3 step 1 and §4.5. Since the previous head, EllipticCurveModularity changed two *Needs:* paragraphs (not in §R29.3.1 or §R29.3.5's statements) and SerreModularityByCompatibleSystems one *Needs:* paragraph; no section this README cites changed its statement or id.
- Merge base against head: 0 headings removed, added or retitled; no layer id changed.
- Automatic checks: all passed; direction of supply 24 roadmaps, 116 edges, 0 problems.
- Elaboration: `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings (lines 77, 92, 101), nothing else.
- Downstream use: not repeated (incremental); the change alters no clause, only the id of one provider: the newform of `E₀` → §R29.3.5.
- Overlap check: read EllipticCurveModularity (it hands GL₂-type modularity to this roadmap, which cites its R29 for dimension one), EllipticCurveModularityTotallyReal, ClassicalSerreModularity; nothing shared, and the change adds no object. The other open pull request that changes this README merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 0 sources (each cites suppliers only, and no wording other than a section id changed), none shared; largest share Ribet92, 54 of 84 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Ribet's 1992 theorems on GL₂-type abelian varieties and ℚ-curves, unconditional by Khare–Wintenberger 2009; Freitas–Le Hung–Siksek 2015 and Caraiani–Newton 2023 use modularity of ℚ-curves over quadratic fields. Rests on the README's statement of purpose and its sources Ribet92, KW-I, FLHS15, CN23.

## Not verifiable

- None in the changed passages.

## Source issues

- none

## For the human reviewers

- none
