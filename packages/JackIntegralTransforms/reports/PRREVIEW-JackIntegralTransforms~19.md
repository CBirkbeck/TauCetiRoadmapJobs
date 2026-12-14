# Review of JackIntegralTransforms (pull request #5473 at 3ec5a78)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `3ec5a78`: the folder is unchanged, and this round read the pull request's title and its rewritten description against the head and against the change from main. Every sentence of the description that can be checked in the repository agrees with the head, so the folder is accepted. There are no findings and no small corrections; one format note (a credit paragraph of the description appears twice) does not block, and nothing is left for a human to decide.

## N01 — The description gives the credit for the choice of scope twice

The paragraph beginning "The scope was selected by Jin-Cheng Guu" and the one after it, beginning "Scope selected by Jin-Cheng Guu", say the same thing; one of them would do.

## Previous findings

The previous report (of `3ec5a78`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 Gaussian reproduction (description: survey Proposition 2.37(2) at `ia`, `−ib`, then `u=√(2t)y`) | general n, k; n=1 | 2.37(2) at `ia/√(2t)`, `−ib/√(2t)`: `(2t)^(γ+n/2)∫e^(−t‖y‖²)E(ia,y)E(−ib,y)ω = c_k e^(−(‖a‖²+‖b‖²)/4t)E(a/√(2t),b/√(2t))`; divide by `c_k²` | equals `Γ_k(t,a,b)` as the README defines it |
| 2.3 constants at n=1 (description: k enters neither `c_k`, the kernel nor the composed constant; `c_k⁻¹` and `c_k⁻²` distinct) | n=1 | `c_k=√(2π)`, `c_k⁻²=1/(2π)`; kernel `(4πt)^(−1/2)e^(−(x−z)²/4t)`, γ=0, second moment 2t | as stated |
| 2.3 Post–Widder multiplier (description: the "+a" finite product) | general; n=1, η=(1) | `[μ_ν]_(η⁺)/ν^|η|` with `μ_ν=ν+k(n−1)+1`: factors `(ν+1+k(n−j)+a)/ν`; n=1: Gamma law of shape ν+1, rate ν/ξ, mean `(ν+1)ξ/ν` | product as displayed; limit 1 |
| Description: docstring change against main | diff against main | module docstring of `Suggested.lean`: 1 line removed, 3 added; 0 declarations removed, added or restated; only `README.md` and `Suggested.lean` change | as described |
| Description: headings and layers | diff against main | 2 headings added (`### 2.3 …`, `## Normalization control`), 0 removed; no layer removed or retitled | as described (adds §2.3 to the roadmap on main; the n=1 normalisation) |

The rows for the untouched statements stand as in the previous review, of `3ec5a78`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SpecialFunctionsGamma §10.3 | yes, on main ("The Laguerre and Hermite limits") | yes | Mehta's integral for `Re c > −1/n`, used at `c=k>0`; SpecialFunctionsGamma is already a supplier of the README on main (§10, §10.2), so the change adds no supplier |

- Pull request text, sentence by sentence against the head: the new §2.3 with its three targets; scope, reference list and module docstring updated, declarations and metadata unchanged; the Gaussian route through Proposition 2.37(2), derived from formula (2.5) of Proposition 2.19, moments from part (1); positivity, mass one, concentration, density and contractivity as proof targets; Lemma 4.13's translation route not used as an independent proof; permutation-compatible logarithm branches and the invariant locally constant multiplier where every coordinate is nonzero; the right-half-plane premise; bounded and continuous at ξ, coincident coordinates, the finite product, the strict majorant index; Jack's original integral and Hankel inversion outside the scope; de Jeu and Rösler–Voit cited without theorem locators. Each matches the head. The title describes the change, and the first sentence says that it revises the roadmap on main.
- Source locators checked against the text: 7 (Roesler2002 Proposition 2.19 with (2.5), line 355; Proposition 2.37(1),(2), lines 610–618, proof from (2.5), line 621; Theorem 2.41, line 671; Lemma 4.13, line 1231; Theorem 4.15 proved from Lemma 4.13, lines 1266–1278; Roesler2020 Theorem 3.6 and Corollary 3.7, lines 476, 527; BrenneckenRoesler2022 Theorem 7.1 and Lemma 7.2, lines 1320, 1343).
- Library declarations opened at the pin: 1 (`TauCeti.integral_gammaMeasure_eq_smul_iteratedDeriv` in `TauCeti/Analysis/LaplaceTransform/PostWidder.lean`, present).
- Cross-roadmap citations resolved: 1 (table above).
- Record of the roadmap: against the merge base no layer, item or id is removed or retitled; nothing changed outside the folder.
- Dependency check: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (a note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: three `sorry` warnings (lines 38, 43, 49), nothing else; no `set_option`, no sorry'd data.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; nothing shared (SpecialFunctionsGamma owns Mehta's integral, which 2.3 cites). The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round; no layer added, removed or reordered since the previous review, so the arrangement was not compared again (largest share BrenneckenRoesler2022).

Research link: 2.3 states the Cauchy-type inversion and injectivity of Rösler (2020, Theorem 3.6, Corollary 3.7) and the Post–Widder formula of Brennecken–Rösler (2022, Theorem 7.1) for the type-A Dunkl–Laplace transform, the analogue of Faraut–Gindikin's result on symmetric cones; 2.2 is Macdonald's Conjecture (C). Rests on the sources, which I read.

## Not verifiable

- de Jeu, *The Dunkl transform* (1993): not among the roadmap's recorded sources and not read; the README offers it only as an alternative to the stated route and gives no locator.
- Rösler–Voit 1998 (Lévy continuity, used only by the alternative route): not read.
- The description's statements that a hosted build passed at this head, that the author compared the description's text, and that no local Lean computation was run: nothing in the repository records them; the elaboration was repeated here, with the result above.

## Source issues

- none

## For the human reviewers

- none
