# Review of ArithmeticDynamics (pull request #4811 at 34f1e05)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `fd47e42`, together with a reading of the pull request's title and description against this head. The two changed *Needs:* lines (§2.80 and §2.86) repair the previous review's one small correction: they now cite PDE Layer 3 (§§3.2–3.4), which exists on main and states the classical maximum-principle, Harnack and potential-theory input these sections use, and the description states the change. Accepted: no findings; two small corrections, both on text this change does not touch, and no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contract with PDE still names its target by a "Lane C" that PDE does not have

A reader who goes from the repaired *Needs:* lines of §2.80 and §2.86 to the contract finds another name for the same supplier sections. The contract's heading reads "From TauCetiRoadmap.PDE — Lane C" and its text "Consume Lane C, targets 13–15" (in Exact supplier contracts, line 10522); the PDE README on main has no heading or sentence with the word "Lane", and the targets meant are its §§3.2–3.4, whose headings carry the tags (C13), (C14), (C15). The text would be right as "Consume Layer 3, §§3.2–3.4 (C13–C15)"; the heading can stay or follow, as the author prefers.

## C02 — Two supplier gaps inherited from main remain declared: the complete rational-point lists of the genus-2 models of X₁(16) and X₁(18)

§3.57 and §3.77 take these lists through `gap:x1-16-rational-points` and `gap:x1-18-rational-points`, and the contract with EffectiveDiophantineMethods says what that roadmap "must provide". The roadmap had both on main and the description explains why they stay: EffectiveDiophantineMethods §§3.30–3.31 state the lists only under a rank datum `rank J(ℚ) ≤ 0` with supplied descent tables, and §§3.57, 3.77 carry no such premise. Not blocking. The repair is the usual one: state the unconditional lists as new sections at the end of EffectiveDiophantineMethods Layer 3 and cite them, or give §§3.57 and 3.77 the rank premise and cite §§3.30–3.31.

## Previous findings

- none: the previous review listed no findings (R-numbered points). Its one small correction, C01 (the PDE pointer in the *Needs:* lines of §2.80 and §2.86): repaired, lines 3042 and 3130 now read "PDE Layer 3 (§§3.2–3.4)". The repair introduced no new problem; the contract's older wording is C01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.80 Complex canonical measure comparison and support | PDE Layer 3 (§§3.2–3.4) | yes, on main: "Layer 3: maximum principles and potential theory", §3.2 (C13), §3.3 (C14), §3.4 (C15) | yes: maximum principles, Harnack inequalities, the planar logarithmic kernel, continuous subharmonic functions with comparison, Perron's method | the sphere Laplacian itself is this roadmap's Layer 2 construction, as the contract says |
| §2.86 Power-map acceptance across places | PDE Layer 3 (§§3.2–3.4) | yes, as above | yes: the same Euclidean input, for the Laplacian of log max(\|z\|,1) | PDE is on main; no upward edge |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| *Needs:* of §2.80, §2.86 (lines 3042, 3130): "PDE Layer 3 (§§3.2–3.4)" | PDE README on main: Layer 3 headings; this README's PDE contract | PDE has §3.1 (C12), §3.2 (C13), §3.3 (C14), §3.4 (C15); contract consumes "targets 13–15" = C13–C15 = §§3.2–3.4 | Citation resolves and matches the contract's targets | none (contract wording: C01) |
| §2.86, escape rate log max(\|z\|,1) for z^d (statement the changed line belongs to) | d = 2, z = 2; z = 1/2; \|z\| = 1 | G(z²) = log 4 = 2·log 2 = d·G(z); G = 0 on \|z\| ≤ 1 and G(z²) = 0; Laplacian supported on \|z\| = 1 | Functional equation G∘f = d·G holds; support is the unit circle as stated | none |
| Contract "From EisensteinIdealAndRationalTorsion — §§8.1, 8.6" (part of the folder's change against the base; description cites it) | substitution y = 2y′ + x³ + x² + 1 on y′² + (x³+x²+1)y′ = x² + x | (x³+x²+1)² + 4(x²+x) = x⁶+2x⁵+x⁴+2x³+6x²+4x+1; (0,0)→(0,1), (0,−1)→(0,−1), (−1,0)→(−1,1), (−1,−1)→(−1,−1) | Matches the stated sextic and points | none |
| Description: "§§2.80 and 2.86 cite PDE Layer 3 (§§3.2–3.4, the targets its supplier contract with PDE consumes) in place of a heading that PDE does not have" | head lines 3042, 3130, 10522–10524; PDE README | both lines read so; contract names targets 13–15; no "lane" heading in PDE | True at this head | none |
| Description: two ArithmeticDynamics gaps stay declared; new edge to EisensteinIdealAndRationalTorsion §§8.1, 8.6 | README at head; supplier headings at head | `gap:x1-16`, `gap:x1-18` present, `gap:x1-13` absent; §8.1, §8.6 exist; EffectiveDiophantineMethods §§3.26, 3.30, 3.31, 4.23, 4.24 exist | True at this head | C02 (inherited gaps) |

The rows of the previous review for untouched statements stand as in that review, of `fd47e42`.

- Source locators checked against the text: none new; the diff changes no locator and no statement with a source line.
- Roadmap sections opened: PDE Layer 3 opening and §§3.2, 3.3, 3.4 on main; this README §§2.80, 2.86 and the contracts with PDE and EisensteinIdealAndRationalTorsion; headings of EisensteinIdealAndRationalTorsion §§8.1, 8.6 and EffectiveDiophantineMethods §§3.26, 3.30, 3.31, 4.23, 4.24 at this head.
- Cross-roadmap citations resolved: 2 in the changed lines (PDE Layer 3 §§3.2–3.4, twice), present where cited.
- Automatic checks: all pass at this head; the only note is the bare `import Mathlib`, which is not a remark.
- Dependency check: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with eleven warnings, all `declaration uses sorry`; the file is unchanged since the merge base.
- Record check: against the merge base the folder changes 20 lines of the README (11 insertions, 9 deletions); no layer, item or heading is removed or retitled, one supplier-contract heading is added, no Lean declaration changes. The pull request's 47 changed files all lie in roadmap folders it lists as its own.
- Pull request text: the title and the description's sentences on this roadmap (the PDE citation, the two gaps kept, the new supplier edge, no Lean change here) read against the head; none contradicted and no change of this folder left unstated. The quoted description is cut near its end; what follows the cut was not read.

Overlap check: read EffectiveDiophantineMethods, TropicalAndBerkovichArithmetic, HeightsRationalPointsAndObstructionsPartII (scopes as in the earlier reviews; the change bears on none), and PDE for the changed lines. Classical Euclidean potential theory: owner PDE Layer 3, cited here; the measure-valued Laplacian on the sphere: owner this roadmap's Layer 2. X₁(13)(ℚ): owner EisensteinIdealAndRationalTorsion §8.6, cited here. The X₁(16) and X₁(18) lists: owner EffectiveDiophantineMethods §§3.30–3.31, asked for here through two declared gaps (C02). Nothing has two owners. Two open pull requests (the tree-wide citation and section-division revisions) conflict with this one in this README, with no stated order: whichever merges second is rebased on the other; the changed lines here need no restating.

Source independence: changed passages only; 2 changed *Needs:* lines compared with the supplier headings they name and with no source text, since neither restates a source; none shared; contents not compared, since the diff adds, removes or reorders no layer; locator shares not recounted (an earlier report has demarco-krieger-ye-2020 largest, 96 of 799).

Research link: Layer 3's period and cycle exclusions for z² + c are Poonen's classification (1995/1998), Morton's 4-cycle theorem (1998) and Flynn–Poonen–Schaefer's 5-cycle theorem (1997); later layers state adelic equidistribution and DeMarco–Krieger–Ye uniform bounds (2020). Rests on the README Summary and poonen95 §§1–2.

## Not verifiable

- Seeded sample: none of the fifteen targets lies in, or is affected by, the 4 changed lines, so none was reopened.
- The counts of the title and description (49 gaps, 17 suppliers, 27 consumers) cover all the pull request's folders; only this folder's share (one gap closed, two kept, two citations repointed) was checked.
- The settled locator-only sources stay outside text certification: poonen-corrected-descent-certificates, forster-riemann-surfaces, Zieve1996, stoll-1992-quadratic-iterates, silverman-moduli-book-2012, tate-1983.

Automatic checks set aside as false positives: the citation resolver reads the book locator "Forster, Lectures on Riemann Surfaces, §§1.9, 1.12–1.16" (line 1498) as a citation of a roadmap named Surfaces; it is a source locator, and the lead is dropped.

## Source issues

- none

## For the human reviewers

- none
