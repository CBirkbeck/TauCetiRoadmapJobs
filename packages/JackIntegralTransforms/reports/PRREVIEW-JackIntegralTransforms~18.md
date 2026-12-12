# Review of JackIntegralTransforms (pull request #5473 at 3ec5a78)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `3ec5a78`: the folder is unchanged, and this round read the pull request's title and description, as they stand now, against the head and against the change from main. Every sentence of the description that can be checked in the repository agrees with the head, and the one format note of the previous review is repaired, so the folder is accepted. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

The previous report (of `3ec5a78`) had no finding; its one format note is accounted for here.

- N01 — repaired: the two clauses about a single round of edits are gone; the description now states once "相對 main 的 docstring 差異為刪除1行、加入3行，合計4行；沒有修改 executable declarations，metadata 不變", which the diff against main confirms.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 constant `c_k=(2π)^(n/2)d_n(k)` (description: Mehta's integral, `c_k⁻¹` and `c_k⁻²` kept apart) | n=1 any k; n=2, k=1 | n=1: `∫e^(−x²/2)dx=√(2π)`, `c_k⁻²=1/(2π)`; n=2: `∫∫e^(−(x²+y²)/2)(x−y)²=4π`, formula `2π·Γ(3)/Γ(2)=4π` | agree |
| 2.3 Gaussian kernel at n=1 (description: k enters neither `c_k`, the kernel nor the composed constant) | n=1 | `(2π)^(−1/2)(2t)^(−1/2)e^(−(x²+z²)/4t)e^(xz/2t)=(4πt)^(−1/2)e^(−(x−z)²/4t)`; γ=0 | as stated, no k |
| 2.3 centred second moment `2t(n+2γ)` (description: moments from Proposition 2.37(1)) | n=1; n=2, k=1 | n=1: 2t (heat kernel variance); n=2, k=1: γ=1, value 8t | consistent with the Normalization control |
| Description: docstring change against main | diff against main | 1 line removed, 3 added in the module docstring of `Suggested.lean`; 0 declarations removed, added or restated; only `README.md` and `Suggested.lean` change | as described |
| Description: headings and layers | diff against main | 2 headings added (`### 2.3 …`, `## Normalization control`), 0 removed; no layer removed or retitled | as described ("新增完整 §2.3"; the n=1 normalisation paragraph) |

The rows for the untouched statements stand as in the previous review, of `3ec5a78`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SpecialFunctionsGamma §10.3 | yes, on main ("The Laguerre and Hermite limits") | yes | Mehta's integral for `Re c > −1/n`, used at `c=k>0`; SpecialFunctionsGamma is already a supplier on main (§10, §10.2), so the change adds no supplier |

- Pull request text, sentence by sentence against the head: the new §2.3 and its three targets; scope, reference list and module docstring updated; the Gaussian route through the survey's Proposition 2.37(2) from formula (2.5) of Proposition 2.19, the points `ia`, `−ib`, the substitution `u=√(2t)y`, moments from part (1); Lemma 4.13's translation route not used; permutation-compatible logarithm branches and the invariant locally constant multiplier; the right-half-plane premise; bounded/continuous, coincident coordinates, the `+a` finite product, the strict majorant index; Jack's original integral and Hankel inversion outside the scope; de Jeu and Rösler–Voit without theorem locators. Each matches the head. The title describes the change.
- Source locators checked against the text: none new; the folder did not change, and the locators of 2.3 stand as verified in the previous review.
- Library declarations opened at the pin: 1 (`integral_gammaMeasure_eq_smul_iteratedDeriv` in `TauCeti/Analysis/LaplaceTransform/PostWidder.lean`, present).
- Cross-roadmap citations resolved: 1 (table above).
- Record of the roadmap: against the merge base no layer, item or id is removed or retitled; nothing changed outside the folder.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (a note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: three `sorry` warnings (lines 38, 43, 49), nothing else; no `set_option`, no sorry'd data.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; nothing shared (SpecialFunctionsGamma owns Mehta's integral, which 2.3 cites). The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round; no layer added, removed or reordered since the previous review, so the arrangement was not compared again (largest share BrenneckenRoesler2022).

Research link: 2.3 states the Cauchy-type inversion and injectivity of Rösler (2020, Theorem 3.6, Corollary 3.7) and the Post–Widder formula of Brennecken–Rösler (2022, Theorem 7.1) for the type-A Dunkl–Laplace transform, the analogue of Faraut–Gindikin's result on symmetric cones; 2.2 is Macdonald's Conjecture (C). Rests on the sources, which I read.

## Not verifiable

- de Jeu, *The Dunkl transform* (1993): not among the roadmap's recorded sources and not read; the README offers it only as an alternative to the stated route and gives no locator.
- Rösler–Voit 1998 (Lévy continuity, used only by the alternative route): not read.
- The description's statements that a hosted build passed at this head and that the author compared the description's text: nothing in the repository records them; the elaboration was repeated here, with the result above.

## Source issues

- none

## For the human reviewers

- none
