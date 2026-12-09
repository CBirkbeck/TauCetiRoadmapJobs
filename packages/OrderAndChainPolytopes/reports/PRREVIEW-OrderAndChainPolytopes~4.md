# Review of OrderAndChainPolytopes (pull request #4813 at 72516ba)

**Verdict:** accepted

**Summary.** Accepted: the twelve changed lines repair both small corrections and the wording note of the previous review, and introduce no new defect. The analytic `sec + tan` identity is now cited at ClassicalArithmeticCompletion §2.49, which states it on `|z| < π/2`, and the description names SymmetricFunctions §5.2 for the P-partition theorem. There are no findings, no small corrections and no format notes. One scope question remains for the human reviewers.

## Previous findings

The previous review (of `640c2e4`) had no findings; its small corrections and format note are accounted for here.

- C01 — repaired: the description now reads "consume the P-partition fundamental theorem from SymmetricFunctions §5.2 and compare the sorting cells with the Kuhn cells of TopologicalCombinatorics §1.1".
- C02 — repaired: 2.3 says "its §2.49 supplies the analytic identity on |z|<π/2"; its *Needs:* line and the ownership paragraph cite §§2.4, 2.29–2.30, 2.49. §2.31 is no longer cited and is not needed directly (§2.49 uses it itself).
- N01 — repaired: the Conventions say "The convention of SymmetricFunctions §5.2 is weakly increasing"; the ownership section names `Suggested.lean`. The offered Lean statement of Corollary 4.4 was not taken up, which was the author's choice.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 2.3 fence series `Σ vol(C(F_n)) zⁿ = sec z + tan z`, with ClassicalArithmeticCompletion §§2.4, 2.30, 2.49 | `n = 0..4`; fence `a<b>c` | `E_n/n!` = 1, 1, ½, ⅓, 5/24; `sec z + tan z = 1 + z + z²/2 + z³/3 + 5z⁴/24 + …`; `∫₀¹(1−t)²dt = ⅓ = 2/3!` | agrees; §2.49 states the identity for `|z| < π/2` | none |
| Conventions: SymmetricFunctions §5.2 is weakly increasing | 2-chain `s<t`, natural γ | §5.2 requires `f(s) ≤ f(t)` for `s < t`, strict only when `γ(s) > γ(t)`; natural γ: never strict, so `C(m+1,2)` maps below `m` | agrees | none |

Statements the change does not touch stand as in the previous review, of `640c2e4`.

- Cross-roadmap citations resolved on main: ClassicalArithmeticCompletion §2.4 (zigzag numbers by the odd-index recursion), §2.29 (alternating permutations), §2.30 (formal `sec X + tan X`), §2.49 (the analytic identity on `|z| < π/2`); SymmetricFunctions §5.2 (the convention `f(s) ≤ f(t)` for `s < t`).
- Source locators: the change touches none; the twelve locators into Stanley 1986 stand as checked in the previous review.
- Library declarations: none touched; `Suggested.lean` is unchanged since `640c2e4`.
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings, nothing else.
- Pull request text read against this head: the supplier sections, the three files added and the count of nine theorem targets agree with the head. No change outside the roadmap folder.
- Overlap check: read MacdonaldPolynomials, UnimodularTriangulationsAndKnudsenMumfordWaterman, CombinatorialConvexPolytopes (open), SymmetricFunctions, EulerianPosetsAndCdIndex (main), as in the previous review, and found no dropped or newly defined id; shared: P-partitions and linear extensions, owner SymmetricFunctions; Kuhn cells, owner TopologicalCombinatorics; Euler numbers and `sec + tan`, owner ClassicalArithmeticCompletion; the cube's sorting cells and their volume, owner this roadmap (2.2).
- Source independence: changed passages only; 4 changed passages (Conventions, 2.3, its *Needs:* line, the ownership section) compared with 2 sources (Stanley 1986, Gessel), none shared; largest share Stanley 1986, 12 of 13 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.
- Research link: the targets are the theorems of Stanley, *Two poset polytopes* (1986), with the descent generating function from Stanley's P-partition theory as surveyed by Gessel (arXiv 2015, §2); rests on the README's references, on Stanley's text and on Gessel §2. The README names no later consumer.

## Not verifiable

- none

## Source issues

- **Gap** in Stanley 1986 at Definition 3.1, equation (7), printed p. 14: the source says the transfer at `x` is the least difference `f(x) − f(y)` over elements `y` covered by `x`, which is a minimum over the empty set at a minimal `x`; it should be `f(x)` there (adjoin a bottom element with value 0); affects nothing.

## For the human reviewers

- Scope: the README states no later theory that uses these results and names no downstream consumer; its sources are one refereed article (Stanley 1986) and one survey (Gessel, arXiv:1506.03508).
