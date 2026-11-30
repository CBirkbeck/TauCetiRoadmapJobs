# Review of RungeKuttaOrderTheoryAndBSeries (pull request #3240 at de81f64)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 92 lines changed since `bb8d5e6`, and no changed statement, Check or sentence was found false. The previous report had no findings; its three small corrections and two format notes are all repaired, and the repairs were recomputed (the merged order-four condition for scalar autonomous equations, the new conjunct pinning the bijection with Mathlib's rooted trees, the three Layer 8 theorems without the global smoothness of `f`). One small correction remains, on the pull request's description, and no format note. As before, none of the five cited books could be read legally; that and the relation to the author's earlier repository are left to the human reviewers.

## C01 — The description lists three roadmaps as open pull requests that are now on main

The description says "Suppliers, open PRs: none. Boundaries stated in Scope, nothing consumed: … #3216 QuadratureRulesAndPeanoKernels …, #2859 LinearMultistepMethods, #2780 ExponentialIntegrators". The folders `TauCetiRoadmap/QuadratureRulesAndPeanoKernels`, `TauCetiRoadmap/LinearMultistepMethods` and `TauCetiRoadmap/ExponentialIntegrators` are on main, so a reader checking the boundaries is sent to pull requests instead of the texts. The right text marks the three as "(main)", like AdaptiveTimeSteppingForODEs; only WellQuasiOrdersAndKruskal is still open. Nothing is consumed from any of them, so the README needs no change (it could link the three as it links AdaptiveTimeSteppingForODEs).

## Previous findings

The previous report (of `bb8d5e6`) had no findings (no R-numbered remark). Its small corrections and format notes:

- C01 — repaired: "For a scalar autonomous `f`, the trees `[[•],•]` and `[[•,•]]` of order four have the same elementary differential … merge into one"; the order-five statement is now restricted to scalar non-autonomous equations.
- C02 — repaired: `hf` is gone from `exists_globalErrorExpansion`, `exists_globalErrorExpansion_even` and `isBigO_extrapolation`; the Layer 8 preamble says "No smoothness of `f` is assumed beyond this" and gives the slice argument.
- C03 — repaired: `exists_equiv_finiteRootedTree` has a second conjunct, a bijection `Fin m ≃ t'.subtrees` matching the class of each child; the bullet of 2.1 and the docstring state it.
- N01 — repaired: no "recomputed", no "(open pull request)", and the sentence on Mathlib pull requests is removed.
- N02 — repaired: "the two products agree on `•`, `[•]` and `[[•]]` (values `2`, `3/2` and `2/3`), and through order three only `[•,•]` separates them".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions, Order: scalar autonomous merge at order four | `d = 1`, the four trees of order four | `F([[•],•]) = f''·(f'f)·f`, `F([[•,•]]) = f'·f''·f²`, equal; `σ = 1, 2`; `γ = 8, 12`; coefficient `(Φ − 1/γ)/σ` gives the stated sum | true |
| Conventions, Order: scalar non-autonomous, no merge at order four | `F = (1, f)` on `ℝ²` | `[[•],•]`: `(f_x + f_y f)(f_xy + f_yy f)`; `[[•,•]]`: `f_y (f_xx + 2 f_xy f + f_yy f²)`; `f_x f_xy` occurs only in the first | true; consistent with "from order five on" |
| 2.1 `exists_equiv_finiteRootedTree`, second conjunct | `m = 0`; `[•,[•]]`; wrong `e` swapping `[•,•,•]` and `[[[•]]]` | one-point tree has no atom, `Fin 0 ≃ ∅`; atoms `a, b` with `Ici a` one point, `Ici b` a 2-chain; 4-chain has 1 atom, `Fin 3 ≃` it fails | true; wrong model excluded |
| 2.1 README gloss of `RootedTree.subtrees` | definition at the pin | `{x | IsAtom x.root}`, coerced to `Set.Ici x.root`: up-sets of the covers of `⊥` | agrees |
| 8.1 `exists_globalErrorExpansion` without `hf` | `T < t₀`; `T = t₀`; `p = 0`; `f` discontinuous off the slice | vacuous with `e = 0`; `n = 0` gives `0 ≤ C h^(N+1)`; `p = 0` forces `d = 0`; `f = Φ(·,·,0)` on the open slice, so `fderiv ℝ (f t) (y t)` is the smooth one | true |
| 8.2 `exists_globalErrorExpansion_even` without `hf` | same; trapezoidal rule | no term of the conclusion mentions `f`; `e₂(1) = −e/12 = −0.22652` as before | true |
| 8.3 `isBigO_extrapolation` without `hf` | `k = 0`; `k = 1` | `k = 0`: `hw₁` reads `0 = 1`, vacuous; `k = 1`: `w = 1`, defect of `n₁` steps is `O(H^(p+1))` | true |
| 7.4 last Check (reworded) | Euler `a`, exact flow `e` on `•`, `[•]`, `[[•]]`, `[•,•]` | `1 + 1 = 2`; `0 + 1 + 1/2 = 1/2 + 1 + 0 = 3/2`; `1/2 + 1/6 = 1/6 + 1/2 = 2/3`; `1 + 1 + 1/3 = 7/3` against `1/3 + 1 = 4/3` | true |

The rows for the untouched statements stand as in the previous review, of `bb8d5e6`.

- Source locators checked against the text: 0; the one locator in a changed passage (HNW, Exercise II.2.3, p. 154) is unchanged and its text was not readable.
- Library declarations opened at the pin: `RootedTree` (`Mathlib/Order/SuccPred/Tree.lean:105`), `SubRootedTree` (`:128`), the `SetLike` coercion to `Set.Ici` (`:150`), `SubRootedTree.coeTree` (`:162`), `RootedTree.subtrees` (`:177`).
- Cross-roadmap citations in the changed passages: none new; QuadratureRulesAndPeanoKernels, LinearMultistepMethods and ExponentialIntegrators confirmed on main, WellQuasiOrdersAndKruskal not on main.
- Automatic checks: all passed when run again on this head; dependency check `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (43). The one-tactic probe (`simp`, `rfl`, `infer_instance`) on the four changed theorems closed none. The elaborated type of `exists_equiv_finiteRootedTree` was compared with the bullet of 2.1; the three Layer 8 signatures with the preamble: they agree.
- Pull-request text read against the head: the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`), the count of 43 and `RootedTree.subtrees` among the Mathlib suppliers agree; see C01. No file outside the folder is changed.
- Pins: 43 `sorry`, one `import Mathlib`, no `set_option`, no sorry'd data.

Overlap check: read LinearMultistepMethods, DiffusionODESamplerGuarantee, ExponentialIntegrators, OneStepMethodsForODEs, AdaptiveTimeSteppingForODEs as in the previous review; nothing shared. The changed passages add no object of this roadmap's own (the new conjunct uses Mathlib's `RootedTree.subtrees`).

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the five cited books could be read legally; largest share HNW, 44 of 105 citations; contents not compared with HNW's text, and the diff adds, removes or reorders no layer. The changed passages are the roadmap's own arguments (the slice argument of Layer 8, the scalar merge, the subtree conjunct) and cite no new source.

Research link: the order conditions and barriers are Butcher's (1964, 1965, 1985), the error expansion Gragg's (1964); B-series, collocation and the Butcher group are the tools of geometric integration and backward error analysis (Hairer–Lubich–Wanner 2006; Butcher 2021). Rests on the README's citations and its Downstream consumers section.

## Not verifiable

- HNW (Hairer–Nørsett–Wanner 1993): every locator, including Exercise II.2.3, p. 154, of the changed Conventions passage and those of 8.1–8.3; the publisher's page is paywalled and no legal copy was found.
- HLW (Hairer–Lubich–Wanner 2006), HW (Hairer–Wanner 1996), Butcher 2016, Butcher 2021: every locator, as in the previous review; no legal copy found.
- The proofs of the second and third barriers (Butcher 1965, 1985), cited in 5.2 without locators.

## Source issues

- none

## For the human reviewers

- Not tested: HNW has the largest share of the citations (44 of 105) and its text and table of contents could not be read; the wording and arrangement checks were not made against it or the other four books.
- Licence: the README (Prior formalization) says the author's repository lean-NASC, `NASC/InitialValueProblems.lean`, states five of these targets; whether `Suggested.lean` reuses its declarations, and under what licence, was not checked.
