# Review of ArithmeticDynamics (pull request #4811 at fd47e42)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `27d4498`, together with a reading of the pull request's title and description against this head. The two changed sentences repair the previous review's corrections C01 and C02: the EffectiveDiophantineMethods gap contract now states the contrast with §§3.30–3.31 correctly and points to §§4.23–4.24 for the C₀(5) and C₁(3₂) lists, and Layer 3's Dependencies paragraph names EisensteinIdealAndRationalTorsion §§8.1, 8.6; the description now states that new supplier edge (C03). Accepted: no findings; one small correction, carried from the previous review and concerning text this pull request does not touch, and no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: the *Needs:* lines of §2.80 and §2.86 (README lines 3042 and 3130) cite PDE by a heading that PDE does not have

A reader following "PDE §lane-c-maximum-principles-and-potential-theory" finds nothing: the PDE README on main has no "lane" heading, and the subject stands there as "Layer 3: maximum principles and potential theory". This pull request did not write these lines; in a separate change, cite "PDE Layer 3" (with the section used, for instance §3.2 for the maximum principles).

## Previous findings

- none: the previous review listed no findings (R-numbered points). Its small corrections: C01 (gap-contract sentence) repaired, line 10339 now reads "§§3.57 and 3.77 are stated without such a premise and take these two lists through the two gaps below"; C02 (Layer 3 Dependencies) repaired, line 5038 ends "EisensteinIdealAndRationalTorsion §§8.1, 8.6 for the rational points of X₁(13)"; C03 (description) repaired, the new-dependencies paragraph names "ArithmeticDynamics on EisensteinIdealAndRationalTorsion §§8.1, 8.6 (closing `gap:x1-13-rational-points`)"; C04 (PDE pointer) unchanged, repeated above as C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Reworded gap-contract sentence (line 10339), clause on §3.26 and §§4.23–4.24 | EffectiveDiophantineMethods §§3.26, 4.23, 4.24 at this head | §3.26: five elliptic lists; §4.23: C₀(5)(ℚ) six points; §4.24: C₁(3₂)(ℚ) eight points; each opens "Under the explicit arithmetic-data hypotheses below" | Matches "under the hypotheses stated there" | none |
| Same sentence, clause on §§3.30–3.31 | EffectiveDiophantineMethods §§3.30, 3.31 | §3.30: v² = u(u²+1)(1+2u−u²), J(ℚ) finite ≅ ℤ/2 × ℤ/10; §3.31: the sextic of X₁(18), J(ℚ) ≅ ℤ/21, six points; both under explicit data hypotheses | Matches | none |
| Same sentence, "§§3.57 and 3.77 are stated without such a premise" | README §3.57 (line 4451), §3.77 (line 4804), their *Needs:* lines | §3.57: no c, x ∈ ℚ with exact period 4, no rank premise, needs `gap:x1-16-rational-points`; §3.77: no premise, needs `gap:x1-18-rational-points` | True; one list per gap | none |
| Layer 3 Dependencies (line 5038) against §3.77's *Needs:* line (line 4810) | suppliers named on each side | both name EisensteinIdealAndRationalTorsion §§8.1, 8.6; §8.1 (level-thirteen model) and §8.6 (order-thirteen exclusion) exist on main | Agree | none |
| Description: gaps that stay declared, and the new edge | README at this head; EisensteinIdealAndRationalTorsion README on main and at this head | `gap:x1-16`, `gap:x1-18` still declared (lines 4457, 4810, 10341, 10343); `gap:x1-13` gone; supplier README mentions ArithmeticDynamics 0 times | Description agrees with the head | none |
| PDE citation at lines 3042, 3130 | PDE README on main | no "lane" heading | Stale pointer, untouched text | C01 |

The rows of the previous review for untouched statements stand as in that review, of `27d4498`.

- Source locators checked against the text: none new; the diff changes no locator and no statement with a source line.
- Roadmap sections opened: EffectiveDiophantineMethods §§3.26, 3.30, 3.31, 4.23, 4.24 at this head; EisensteinIdealAndRationalTorsion headings §8.1, §8.6 on main; this README §§3.57, 3.77, Layer 3 Dependencies and the gap contract.
- Cross-roadmap citations resolved: 4 in the changed sentences (EffectiveDiophantineMethods §3.26, §§4.23–4.24, §§3.30–3.31; EisensteinIdealAndRationalTorsion §§8.1, 8.6), all present where cited.
- Automatic checks: all pass at this head.
- Dependency check: `depcheck: 36 roadmaps, 169 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with eleven warnings, all `declaration uses sorry`; the file is unchanged since the merge base.
- Record check: against the merge base the folder changes 16 lines of the README; no layer, item or heading is removed or retitled, and one supplier-contract heading is added.
- Pull request text: title and the description's sentences on this roadmap (the two gaps kept, the new supplier edge, no Lean change here) read against the head; none contradicted. The description's quoted text is cut near its end; what follows the cut was not read.

Overlap check: read EffectiveDiophantineMethods, TropicalAndBerkovichArithmetic, ArakelovGeometryAndAbelianHeightsPartII (as in the previous review; the change bears on none of their scopes), and EisensteinIdealAndRationalTorsion for the changed sentence. X₁(13)(ℚ): owner EisensteinIdealAndRationalTorsion §8.6, cited here. The X₁(16) and X₁(18) point lists: owner EffectiveDiophantineMethods §§3.30–3.31, requested here through two declared gaps. Nothing has two owners. The other open pull requests that touch this pull request's files conflict in other folders, not in this one.

Source independence: changed passages only; 2 changed sentences compared with the supplier sections they describe and with no source text, since neither restates a source; none shared; contents not compared, since the diff adds, removes or reorders no layer; locator shares not recounted (an earlier report has demarco-krieger-ye-2020 largest, 96 of 799).

Research link: Layer 3's period and cycle exclusions for z² + c are Poonen's classification (1995/1998), Morton's 4-cycle theorem (1998) and Flynn–Poonen–Schaefer's 5-cycle theorem (1997); later layers state adelic equidistribution and DeMarco–Krieger–Ye uniform bounds (2020). Rests on the README Summary and poonen95 §§1–2.

## Not verifiable

- Seeded sample: none of the fifteen targets lies in, or is affected by, the 4 changed lines, so none was reopened.
- The count of 49 closed gaps in the title and description covers all the pull request's folders; only this folder's share (one gap closed, two kept) was checked.
- The settled locator-only sources stay outside text certification: poonen-corrected-descent-certificates, forster-riemann-surfaces, Zieve1996, stoll-1992-quadratic-iterates, silverman-moduli-book-2012, tate-1983.

## Source issues

- none

## For the human reviewers

- none
