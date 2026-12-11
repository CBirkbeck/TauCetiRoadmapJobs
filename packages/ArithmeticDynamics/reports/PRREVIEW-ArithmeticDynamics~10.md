# Review of ArithmeticDynamics (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review of 24 changed lines since `34f1e05`, together with a reading of the pull request's title and description against this head. Both small corrections of the previous review are repaired: §§3.57 and 3.77 now cite EffectiveDiophantineMethods §§3.30–3.31, which this pull request adds and which state the two point lists these sections use, and the supplier contract with PDE names Layer 3, §§3.2–3.4. Accepted: no findings; one small correction, on the description, and no format notes. Nothing is left for a human to decide.

## C01 — The description gives two opposite readings of the rank datum of EffectiveDiophantineMethods §§3.30–3.31

A reader of the description cannot tell whether the two sections close the gaps `gap:x1-16-rational-points` and `gap:x1-18-rational-points` or not. The paragraph on ArithmeticDynamics says that their bound `rank J(ℚ) ≤ 0` is a descent datum on supplied tables, of the same kind as the rank-one bound of §3.27, and concludes "So §§3.57 and 3.77 carry no rank hypothesis". The list under "Gaps that stay declared" says, of the same two slugs in AdelicImagesAndModularCurves, that they are not closed "because the statement the supplier now has carries a hypothesis that the consumer's theorem does not", namely that the sections "give the complete point lists only under a rank datum", and then adds that ArithmeticDynamics cites the same two sections for the same lists.

The head agrees with the first reading: the README has no gap token left, and its contract "From TauCetiRoadmap.EffectiveDiophantineMethods — §§3.30–3.31" consumes both sections under their arithmetic-data hypotheses. The bullet would be right if it gave the reason that holds for AdelicImagesAndModularCurves alone, for instance: "its two gaps stay declared only because this pull request does not change that roadmap; EffectiveDiophantineMethods §§3.30–3.31 state the lists it asks for, under the supplied-table descent datum that ArithmeticDynamics consumes, and a revision of it can cite them the same way", with the opening sentence of that list ("Four gaps … carries a hypothesis") kept for the two ExplicitNumberFields gaps.

## Previous findings

- none: the previous review listed no findings (R-numbered points). Its two small corrections are both repaired. C01 (the PDE contract's "Lane C"): the heading reads "From TauCetiRoadmap.PDE — Layer 3, §§3.2–3.4" and the text "Consume Layer 3, §§3.2–3.4 (C13–C15)". C02 (the two inherited gaps): §§3.57 and 3.77 cite EffectiveDiophantineMethods §3.30 and §3.31 in their text, *Needs:* and source lines, and the contract consumes the two sections; no `gap:` token or "must provide" sentence remains in the README. The repairs introduced no new problem in the folder.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.57 No rational 4-cycles for z² + c | EffectiveDiophantineMethods §3.30 | yes, at this head (added by this pull request at the end of Layer 3) | yes: `C₁₆(ℚ) = {∞, (0,0), (±1,±2)}` on `v² = u(u²+1)(1+2u−u²)`, the model and list §3.57 uses | under supplied `x − T` descent tables (§3.23), as §3.27 is for §3.58; the contract says so |
| §3.77 Which combinations of periods ≤ 3 occur | EffectiveDiophantineMethods §3.31 | yes, at this head (added by this pull request) | yes: `C₁₈(ℚ) = {∞±, (0,±1), (−1,±1)}` on the same sextic as §3.77 | same kind of data hypotheses |
| §3.77 | EisensteinIdealAndRationalTorsion §§8.1, 8.6 | yes, on main | yes (as in the previous review: the level-13 model and its six rational cusps) | unchanged by this diff |
| Contract "From EffectiveDiophantineMethods — §§3.30–3.31" | EffectiveDiophantineMethods §§3.21, 3.23, 3.26, 3.27 | yes, on main | yes: §3.21 admits only algebraic descent bounds (§3.7, §3.11 or §3.23) as rank data and excludes bounds resting on an unproved hypothesis; §3.27(ii) is a §3.23 bound | — |
| Contract "From PDE — Layer 3, §§3.2–3.4" | PDE Layer 3, §§3.2–3.4 | yes, on main, headings tagged (C13), (C14), (C15) | yes (as in the previous review) | PDE has no "Lane" |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.57 with EffectiveDiophantineMethods §3.30: point list on `v² = f(u) = u(u²+1)(1+2u−u²)` | u = 0, 1, −1, 2; reduction mod 3; the change of variables at w = 2, 3, −5/7 | f = 0, 4, 4, 10 (not a square); `#C₁₆(𝔽₃) = 6` = number of listed points; `((u+1)³/4)²(w⁴−1)(w²+2w−1) = f(u)` at all three w | Listed points lie on the curve; supplier's reduction count and README's substitution agree | none |
| §3.77 with EffectiveDiophantineMethods §3.31: point list on `y² = g(x)`, g the X₁(18) sextic | x = 0, −1; reduction mod 5; factor degrees of g mod p, 5 ≤ p ≤ 73 | g = 1, 1; `#C₁₈(𝔽₅) = 6`; degree patterns only (6), (3,3), (1,1,1,3), (2,2,2) | Points on the curve; patterns compatible with a Galois-stable pair of triples, so the supplier's kernel index 1 (needed for a rank bound 0 with J(ℚ)[2] = 0) is not excluded | none |
| §3.77, X₁(13) substitution `y = 2y′ + x³ + x² + 1` (same changed paragraph) | x = 2, −3, 5/3 | `(x³+x²+1)² + 4(x²+x) = x⁶+2x⁵+x⁴+2x³+6x²+4x+1` at each | Matches the stated sextic | none |
| Contract sentence: "§§3.57 and 3.77 above therefore carry no rank hypothesis, as §3.85 above says of the C₀(5) list" | §3.85 at this head; supplier §§3.21, 3.27 | §3.85: "Morton's elliptic list and the FPS C₀(5) six-point list are unconditional targets"; rank premises kept there for E11, C₁(3₂), X₀^dyn(6) | True at this head | none |
| Description, ArithmeticDynamics paragraph | head lines of §§2.80, 2.86, 3.57, 3.77 and the two contracts | all as described; §§3.30–3.31 are new in this pull request (77 added lines in the supplier) | True; contradicted only by the description's own "Gaps that stay declared" bullet | C01 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `34f1e05`.

- Source locators checked against the text: 2 (morton98 line 172–183, printed p. 93: Proposition 3, Theorem 4 and the six points attributed to Washington; poonen95 lines 202–223, p. 6: X₁(18) and X₁(13) have six rational points each, all cusps).
- Roadmap sections opened: EffectiveDiophantineMethods §§3.21, 3.23, 3.26, 3.27, 3.30, 3.31 at this head; this README §§3.57, 3.77, 3.85 and the contracts; headings of EisensteinIdealAndRationalTorsion §§8.1, 8.6 and PDE §§3.2–3.4 on main.
- Cross-roadmap citations resolved: 5 rows above, all present where cited; all three suppliers are on main and earlier in the merge order.
- Automatic checks: all pass at this head; the only note is the bare `import Mathlib`, which is not a remark.
- Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with eleven warnings, all `declaration uses sorry`; the file is unchanged since the merge base.
- Record check: against the merge base the folder changes 34 lines of the README (18 insertions, 16 deletions); no layer, item or id is removed or retitled; two supplier-contract headings are reworded and one added; no Lean declaration changes.
- Pull request text: the title and the description's sentences on this roadmap (the PDE citation, the two gaps closed through §§3.30–3.31, the new supplier edge to EisensteinIdealAndRationalTorsion §§8.1, 8.6, no Lean change here) read against the head; C01 is the one inconsistency.

Overlap check: read EffectiveDiophantineMethods, TropicalAndBerkovichArithmetic, HeightsRationalPointsAndObstructionsPartII (scopes as in the earlier reviews), and PDE and EisensteinIdealAndRationalTorsion for the changed lines. The X₁(16) and X₁(18) point lists: owner EffectiveDiophantineMethods §§3.30–3.31, cited here. X₁(13)(ℚ): owner EisensteinIdealAndRationalTorsion §8.6, cited here. Classical Euclidean potential theory: owner PDE Layer 3, cited here. Nothing has two owners. Two open pull requests (the tree-wide citation and section-division revisions) conflict with this one in this README; the description states that whichever merges second is rebased on the other, and its order for this folder names the first of them.

Source independence: changed passages only; 6 changed passages compared with 2 sources (morton98, poonen95), none shared beyond the formulas and point lists the mathematics forces; contents not compared, since the diff adds, removes or reorders no layer; locator shares not recounted (an earlier report has demarco-krieger-ye-2020 largest, 96 of 799).

Research link: Layer 3's period and cycle exclusions for z² + c are Poonen's classification (1995/1998), Morton's 4-cycle theorem (1998) and Flynn–Poonen–Schaefer's 5-cycle theorem (1997); later layers state adelic equidistribution and DeMarco–Krieger–Ye uniform bounds (2020). Rests on the README Summary and poonen95 §§1–2.

## Not verifiable

- Seeded sample: none of the fifteen targets lies in, or is affected by, the 24 changed lines, so none was reopened.
- Whether the `x − T` descent tables that EffectiveDiophantineMethods §§3.30–3.31 take as data exist with bound 0 (trivial fake 2-Selmer group) was not computed: no computer algebra system with class-group routines was at hand. The factor patterns above show no obstruction for X₁(18); the sections belong to that folder's own review.
- The counts of the title and description (78 gaps, 27 suppliers, 28 consumers) cover all the pull request's folders; only this folder's share (three gaps closed, two citations repointed) was checked.
- The settled locator-only sources stay outside text certification: poonen-corrected-descent-certificates, forster-riemann-surfaces, Zieve1996, stoll-1992-quadratic-iterates, silverman-moduli-book-2012, tate-1983.

Automatic checks set aside as false positives: the citation resolver reads the book locator "Forster, Lectures on Riemann Surfaces, §§1.9, 1.12–1.16" as a citation of a roadmap named Surfaces; it is a source locator, and the lead is dropped. Four proposed names of the form `BerkovichAnalyticSpace.…` in the contract table are reported as found nowhere; they stand in text this change does not touch and that the earlier reviews passed.

## Source issues

- none

## For the human reviewers

- none
