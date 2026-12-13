# Review of GenusOneCurvesAndJacobians (pull request #5442 at 8d1b967)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7f3a1a6` (0 lines), so this round reads the pull request's title and description, which did change, against this head. Every sentence of the description about this roadmap agrees with the head: §1.6 and what moved into it, the locators, the perfect-field hypothesis, the route of §7.2, the two contract entries, the needs of §§1.4 and 1.5 and the seven citations that now name §1.6. No finding stands; one format note is carried over, not blocking, and nothing is left for a human to decide.

## N01 — Convention 8 still introduces `ω_Φ` "for non-singular Φ", while §1.5 takes models whose curve is smooth of genus one

Convention 8 (line 140) defines `ω_Φ` for non-singular Φ, that is by `Δ(Φ) ≠ 0`, and §1.5 refers to it without using §1.3. The two classes agree by §1.3, so nothing is false; "for Φ whose curve is smooth of genus one" in convention 8 would let §1.5 read from its own *Needs:* line.

## Previous findings

The review of `7f3a1a6` had no finding (R) and no small correction; its format note stands as follows.

- N01 — not repaired: line 140, "For non-singular Φ, `ω_Φ` is …". Written again as N01.

## Verified sound

The diff changes no statement; the rows are for the statements of §1.6 that the description describes.

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §1.6, `SL_m(O)` transitive on `ℙ^{m−1}(K)`, O a principal ideal domain | m = 2, O = ℤ, point `(2 : 3)`; m = 2, O = ℤ[√−5], point `(2 : 1 + √−5)` | every point is the first column of a matrix of determinant 1 | `[[2, 1], [3, 2]]` has determinant 1 and first column `(2, 3)`; `(2, 1 + √−5)` is not principal, so no representative generates the unit ideal: the hypothesis is needed | agrees |
| §1.6 Check, `I(F_{Q^h}) = 16I(h)` | `F = (0, 4, 4c, 4bd − 16ae, 4ad² + 4b²e − 16ace)`, `I = 12a₀a₄ − 3a₁a₃ + a₂²` | `16I(h)` with `I(h) = 12ae − 3bd + c²` | `0 − 12(4bd − 16ae) + 16c² = 16(c² − 3bd + 12ae)` | agrees |
| §1.6 Check, `π_2` of `y² = x³ + Ax + B` | `g = (0, 1, 0, A, B)`; `4g` | `(I, J) = (−3A, −27B)`; `(2⁴(−3A), 2⁶(−27B))` for `4g` | `I = −3·1·A = −3A`; `J = −27·B·1² = −27B`; scaling by 4 multiplies I by 16 and J by 64 | agrees |
| Description: "Seven citations of the moved material, in §§2.4, 2.6 and 7.2, name §1.6" | lines 576, 579; 644, 647, 650; 1295, 1299 | seven | 2 + 3 + 2 = 7 | agrees |

The rows for the untouched statements stand as in the previous review, of `7f3a1a6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | ArithmeticStatisticsPartII §1.7 (projection of a plane cubic from a rational point) | yes, on main, bold unit of §1.7 | yes, as in the previous review | unchanged this round |
| §1.6 | ArithmeticStatisticsPartII §1.7 (primitive vectors extend to special linear matrices, m = 3) | yes, on main, first unit of §1.7 | yes: principal ideal domain, primitive vector of `O³`, a column of a matrix of `SL₃(O)` | unchanged this round |
| §2.6 | ArithmeticStatisticsPartII §1.5 (soluble binary quartic forms) | yes, on main, bold unit of §1.5 | yes: `z² = f(x, y)`, `(x, y) ≠ (0, 0)` | unchanged this round |

- Changed passages in the folder: none (0 lines since `7f3a1a6`); the head's two new commits change AdditivePolynomialsAndWoundUnipotentGroups only, one of the pull request's own folders.
- Pull request's text against the head, 11 claims about this roadmap checked: §1.6 added (one heading added, none removed, no Lean declaration changed); statements and Checks taken from §§1.4 and 1.5; the moved locators and the added [Fi5m] Lemma 2.4; perfect field (line 446, with §0.2 at line 199); transitivity and integrality with [CFS] Lemmas 3.9, 3.10, 3.13 and [Fi5m], proof of Theorem 2.2; the route of §7.2 (lines 1292–1295); `IsPrincipalIdealRing` and the primitive-vector unit in the contracts; §1.4 needs §§1.1–1.2; uniqueness in §1.5; §1.5 on smooth genus-one models; seven citations. No discrepancy. Title and opening paragraph: nine folders changed, as the title's count of roadmaps says; five changes "not about cycles" are five.
- Source locators checked against the text: 3. [Fi], Lemma 5.22 and the proof of Proposition 4.13, p. 24 (Fi lines 1038–1052: uniqueness by reduction to n = 1 through Lemma 5.22, whose proof uses Proposition 5.19 and Lemma 5.20); [Fi], Proposition 5.23 (Fi line 1054); [Fi5m], Lemmas 2.3–2.4, pp. 4–5 (Fi5m lines 129–156: the models (3) and (4) of degrees 4 and 5 have the same invariants).
- Cross-roadmap citations resolved: 3, on main (table above).
- Record: no layer or item removed or retitled against the merge base; 8 layers on both sides.
- Dependency check: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; no change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings and nothing else; the file is unchanged since the merge base, so the earlier signature comparison and padding probe stand.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartI and EllipticSurfacesAndUniruledness (main). The case m = 3 of transitivity, the projection quartic and solubility of binary quartics belong to ArithmeticStatisticsPartII §§1.5 and 1.7 and are cited; general m, the unprojections and their integrality are stated only here; nothing is owned twice. The other open pull request that changes this folder (#5417) merges cleanly with this head.

Source independence: changed passages only; the folder has none, so no passage was compared this round; largest share [Fi], as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010); Layer 7 is their minimisation and reduction, with Fisher (2013) in degree 5. The integral unprojection of §1.6 is the step by which those papers prove the minimisation theorem. Rests on the README and the texts read.

## Not verifiable

- [We] (§2.6): the citation has no theorem number and the text is behind a paywall; not read.
- The description's counts of cycle groups (142 on `main`, 131 with the change, eleven removed): not recomputed.
- The description's paragraphs on the eight other folders: read only for their counts; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
