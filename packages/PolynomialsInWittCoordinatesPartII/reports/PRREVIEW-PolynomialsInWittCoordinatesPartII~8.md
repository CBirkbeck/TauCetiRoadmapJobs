# Review of PolynomialsInWittCoordinatesPartII (pull request #7273 at 89edcc2)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests for AAC26, the unrefereed alpoge-anon-claude repository, read at 91ea0fd: 10.2, 11.2 and 11.4 are in `FactorialCondition.lean`, 6.4 in `GrpOver.lean`; 10.3 and the every-field forms are README corollaries (twist, base change). Field: commutative algebra. No author matches.

**Summary.** Accepted, with no findings, no small corrections and no format notes. This is an incremental re-review of the two README passages changed since `ed11d4f` and of the pull request's title and description: the three small corrections of the previous review are repaired, the rewritten route of 11.3 now follows from 1.1 as stated, the locator of 2.2 agrees with the cited file, and the description agrees with this head. One licence question remains for the human reviewers, as before.

## Previous findings

- none: the previous report (of `ed11d4f`) had no findings. Its three small corrections stand as follows.
- C01 (description, Dependencies paragraph) — repaired: the description now names IntegralClosureOfIdealsAndReductionsPartII §8.3 and IntegralClosureOfIdealsAndReductions (Conventions) as suppliers, and calls PolynomialsInWittCoordinates and the neighbouring roadmaps "neither suppliers nor consumers"; the summary opens "Over any commutative ring".
- C02 (locator of 2.2) — repaired: "which proves D_(s·ε_(l,j))^p = D_(s·ε_(l,j+1)) for every s ∈ ℕ and j + 1 < dep(l) over infinite fields of characteristic p … the case s = 1 over every ring with p·1 = 0 … are this roadmap's statement".
- C03 (route of 11.3) — repaired: the sentence on sums and products is replaced by one application of 1.1 to Ψ = Ξ_l (upper bound e₀·p^(1−n)) and to Ψ(y) = Ξ_l(ω + y) − Ξ_l(ω), which has no constant term (lower bound p^(1−n)).

## Verified sound

Source independence: changed passages only: 2 passages compared with 1 source (AAC26, the files `AH/Submodule.lean` and `APM/NumberFieldAtomBounds/DepWittVector.lean` at commit 91ea0fd; Lean code without prose), none shared. Largest share: AAC26, 47 of 47 locators. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the polynomial-method inputs of the effective abc, Roth–Ridout and subspace applications in the Alpöge–Anonymous–Claude Lean development (AAC26, 2026): elimination into ideals of derivatives (`FactorialCondition.lean`, `GrpOver.lean`) and the zero estimate. This rests on the README's Downstream consumers and the AAC26 files read.

Overlap check: read ArithmeticInterpolationDeterminants (main, the only roadmap of the three closest-roadmap lists); nothing shared. The change adds no object, section or supplier, so ownership is as the previous review of `ed11d4f` found it.

| statement | instances tried | values computed (README / mine) | result | change |
|---|---|---|---|---|
| 2.2 (b) p-th powers, statement (unchanged) | p = 3, depth 2, s = 1 | ∇_0X_1 = −X_0², ∇_0²X_1 = −2X_0, ∇_0³X_1 = −2 ≡ 1 = ∇_1X_1; −(p−1)! = −2 ≡ 1 | holds | none |
| 2.2 locator (changed) | `AH/Submodule.lean` read at its statement | AAC26 (`AH/Submodule.lean`) lines 99–101: D(single (l,i) s)^p = D(single (l,i+1) s), every s, i + 1 < dep l, `[Infinite K]` (line 60), `[CharP K p]`; lines 52–53: top-coordinate vanishing for coefficients only, s ≠ 0 | locator agrees | none |
| 2.2 locator, s = 0 | s = 0 | both sides D_0 = identity, identity^p = identity | "every s ∈ ℕ" holds at 0 | none |
| 11.3 route, upper bound (changed) | p = 2, d = 1, n = 2, Ξ = y² over ℤ | v² = (X_0², 2X_0²X_1 + 2X_1²); weights 1 and 2; bounds p^j·e₀·p^(1−n) = 1 and 2 | holds, sharp | none |
| 11.3 route, lower bound (changed) | Ψ = y² + y, n = 2; Ψ(y) = (ω + y)² − ω² | coordinate 0 = X_0² + X_0, least weight 1/2 = p^(1−n); Ψ = 2ωy + y² has constant term 0 | holds | none |
| 11.3 route, variable weights (changed) | X_(i,k) in R(d, n), ω = 1 | p^(k+1−n) = p^(1−n)·p^k, the weight p^k of 1.1 rescaled | holds | none |
| 11.3 (ii) through F^k | p = 2, n = 2, dep = 1, Ξ = y², k = 1 | ψ(X_(l,0)) = (X_0²)² = X_0⁴, weight 2 = e₀·1; zero coordinates beyond n only remove monomials | holds | none |
| Description against the head | suppliers, consumers, bounds | two suppliers named as in README lines 885 and 906–910; 10.2 with r = 2 for both effective roadmaps (Downstream consumers); κ, Λ, B as in the Summary | agrees | none |

The rows of the previous review for the untouched statements stand as in that review, of `ed11d4f`.

The changed sections 2.2 and 11.3 cite no other roadmap (their needs lines name this roadmap's sections and Mathlib and Tau Ceti declarations only), so there is no supplier citation to tabulate for this change.

- Source locators checked against the text: 2 (2.2 in `AH/Submodule.lean`; 11.3 in `APM/NumberFieldAtomBounds/DepWittVector.lean`, which has the evaluation, weight and vanishing statements with `dep l ≤ n`, total degree ≤ e₀ and `CharP K p`).
- Library declarations: none added or changed by the diff; the route of 11.3 keeps `WittVector.iterate_frobenius_coeff` and `WittVector.truncate`, and uses `wittStructureInt` through 1.1.
- Cross-roadmap citations resolved: none in the changed passages; the description's two suppliers are the README's.
- Automatic checks: all passed. Dependency check: "depcheck: 49 roadmaps, 171 edges, 0 problem(s)", no UPWARD or CYCLE line. Section check: "sections: 0 finding(s)". No change outside the folder; since `ed11d4f` only the README changed (2 insertions, 2 deletions).
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 warnings, all `sorry`; the file is unchanged since `ed11d4f`.
- Title and description: read against this head sentence by sentence; nothing contradicted, and the change (a new roadmap folder with README, `Suggested.lean` and `metadata.toml`, two suppliers on main, no open dependency) is stated.

## Not verifiable

- The description's sentence on how many review and red-team rounds preceded the port: nothing in the repository records it.
- As before, the proof bodies of the source files behind 8.7 and 8.8 were not compared step by step with the README's routes (untouched by this change).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s definitions and the statements of 11.2 and 11.4 (formulas, binder names `d n M`, `Ξ`, `e₀`, `T`, `N θ θ'`) follow `WittCoordinatePolynomials/DepRestrictSupport.lean` and `DerivativeIdealElimination/FactorialCondition.lean` of AndrewVSutherland/alpoge-anon-claude under new names; the README's reference calls it Apache-2.0.
