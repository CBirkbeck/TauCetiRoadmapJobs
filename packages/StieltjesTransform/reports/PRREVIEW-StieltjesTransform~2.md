# Review of StieltjesTransform (pull request #6096 at ab08d66)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs are correct. The route of 1.5 now ends with `μ([0, ε]) = 0`, which does contradict the hypothesis, and the Check of 1.1 is restricted to the cut plane. The six small corrections and the format note were taken up as well, and the new comparison argument in the route of 4.2 was recomputed and holds. There is one format note, not blocking. No cited book can be read legally, so the source locators, the licence of the reused formalization and the scope remain for the human reviewers.

## N01 — The entry for `TauCeti.hasDerivAt_stieltjesExtension` under *From Tau Ceti* still says "(1.1, 1.5)"

The *Needs* line of 1.5 no longer names it (the route now uses `TauCeti.iteratedDeriv_integral_inv_add`), and 1.1 does not name it either; the entry could say where it is used, or the reference to 1.5 could go.

## Previous findings

- R01 — repaired: "Tonelli turns the series into `∫ ∑ₙ (1 + ε)^n (1 + x)^{−n−1} dμ(x)` … convergence of the series forces `μ([0, ε]) = 0`, which contradicts `μ([0, ε)) > 0`."
- R02 — repaired: "false at every `s` of the cut plane, since the truncations `log((s + R)/s)` diverge. On the cut, at `s = −1/2`, the truncations for `R > 1/2` are the junk value `0`".
- C01 — repaired: "the right side of the conditional form converges for `Re s > 0` and equals there the transform of order `1` of `f`, which is holomorphic on the cut plane (1.3)", with a negative control for `Re s < 0`.
- C02 — repaired: "`H(u) = ψ(u) + K/u` is the Laplace transform of `t f(t) + K ≥ 0`, so it is nonincreasing … comparison on `[u, λu]` and on `[u/λ, u]` … `u H(u) → K`".
- C03 — repaired: the *Needs* line of 1.5 names `TauCeti.iteratedDeriv_integral_inv_add` in `TauCeti/Analysis/CompletelyMonotone/Stieltjes/CompletelyMonotone.lean`.
- C04 — repaired: the route of 5.1 uses `Complex.integral_cpow_mul_add_cpow` "at `a = β`, `b = ρ − β`" and `Complex.integral_cpow_neg_mul_inv_add`; AsymptoticExpansions §9.1 is no longer a supplier.
- C05 — repaired: "the sine transform of `u/(u² + z)` and the cosine transform of `1/(u² + z)`".
- C06 — repaired: the docstring reads "A proved sanity check of the definition, that the limit and `limUnder` agree; not a target."
- N01 — repaired: the docstring of `hilbertTruncated` says the named theorem "is that roadmap's and is not declared here".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Check, `f = 1`, `ρ = 1` | `s` in the cut plane; `s = −1/2`, `R > 1/2` | truncation `log((s+R)/s)` diverges; `(t − 1/2)⁻¹` not interval integrable, truncation is junk `0` | Check true as restricted | none |
| 1.5 route | `μ = δ₀`; Lebesgue on `[0,1]`; general `μ` | inner sum `(x−ε)⁻¹` for `x>ε`, `+∞` for `x≤ε`; `δ₀`: series `∑(1+ε)ⁿ = ∞`, `∫_{x>ε} = 0`; `μ([0,ε]) ≥ μ([0,ε)) > 0` | route sound | none |
| 1.5 derivative at `1` | pinned statement at `t = 1` | `iteratedDeriv n … 1 = (−1)ⁿ n! ∫ (1+x)^{−1−n} dμ`, hypothesis `Integrable stieltjesWeight μ`, `t > 0` | matches the route | none |
| 2.1 converse | `∫₀^∞ f` convergent; `f = e^{−t}` | inner transform bounded on `(0,∞)`, so outer integral converges absolutely for `Re s>0`; equality on `s>0` extends by identity theorem; `∫e^{−sx}/(1+x)` diverges for `Re s<0` | true | none |
| 2.2 route, last step | supplier's corollary with `g = 0` | supplier states it for `f, g : ℝ → E`, agreement on `Re s > x₁`; here `x₁ = 0` | covered | none |
| 4.2 route, comparison of `H` | `[u, λu]`; `[u/λ, u]`; `K = 0` | `K(λ−1)u + o(u) ≤ H(u)(λ²−1)u²/2` gives `uH ≥ 2K/(λ+1)`; `K(1−1/λ)u + o(u) ≥ H(u)(1−λ⁻²)u²/2` gives `uH ≤ 2λK/(λ+1)`; `K=0`: `uH → 0` | true | none |
| 5.1 route, powers | `a = β`, `b = ρ − β` in the pinned statement | `∫ t^{β−1}(x+t)^{−ρ} dt = Γ(β)Γ(ρ−β)/Γ(ρ) · x^{−(ρ−β)}`, needs `0 < Re β`, `0 < Re(ρ−β)`, `x>0` | matches the headline on `z>0` | none |
| 5.1 route, `ρ = 1` | `α = 1 − β`, `β = 1/2`, `z = 1` | pinned: `0<α<1`, `z` in slit plane, `π/sin(πα) · z^{−α}`; value `π` | matches | none |
| 5.3 route | parity of `1/(u²+z)` | even, so the two integrals are sine transform of `u/(u²+z)` and cosine transform of `1/(u²+z)` | wording right | none |

The rows for the untouched statements stand as in the previous review, of `9a7a8dc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LaplaceTransformConditionalConvergenceAndAbscissae §§1.1, 1.2, 1.4, 1.5 | yes, at its open head | yes | definitions, representation through the bounded primitive, abscissa as growth bound, holomorphy on `Re s > σ_c` |
| 2.1 | AsymptoticExpansions §4.1 | yes, on main | yes | `Re s > 0`, `Re z > 0`, principal power |
| 2.2 | LaplaceTransformConditionalConvergenceAndAbscissae §1.5 | yes | yes | holomorphy of the improper transform |
| 2.2 | LaplaceTransformConditionalConvergenceAndAbscissae §4.1 | yes | yes | the uniqueness corollary is now stated there for `f, g : ℝ → E`, with its own reduction to scalars |
| 4.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes, on main | yes | headline at `s ↓ 0` and the prose target "the form at the origin" |

- Source locators checked against the text: 0 (no cited book is legally readable; unchanged from the previous review). The changed passages were recomputed instead, as in the table.
- Library declarations opened at the pin: `TauCeti.iteratedDeriv_integral_inv_add` (`TauCeti/Analysis/CompletelyMonotone/Stieltjes/CompletelyMonotone.lean`), `Complex.integral_cpow_mul_add_cpow` and `Complex.integral_cpow_neg_mul_inv_add` (`TauCeti/Analysis/SpecialFunctions/Beta/Complex.lean`); all three exist under the names the README gives.
- Cross-roadmap citations resolved: 5 rows above; AsymptoticExpansions §§9.1–9.2 (scope only) exist on main.
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, 21 `sorry` warnings and nothing else; the diff changes docstrings and removes one `#check`, no statement.
- Changes outside the folder: none against the merge base.
- Pull request text: read against this head; it names the `E`-valued uniqueness corollary, the three Tau Ceti theorems, AsymptoticExpansions §4.1 as the only section consumed there, and 21 `sorry`; nothing contradicted.

Overlap check: read AbelianAndTauberianTheoremsForLaplaceIntegrals, LaplaceTransformConditionalConvergenceAndAbscissae, ConjugateFunctionAndFiniteHilbertTransform, InfinitelyDivisibleLawsAndTriangularArrays (as in the previous review; the Laplace roadmap again at its present head); nothing shared. The change adds no object; the Beta-type integral of 5.1 is Tau Ceti's and AsymptoticExpansions §9.1's, cited and not restated.

Source independence: changed passages only; 0 passages compared with 0 sources (none of Widder, Zayed, King, Debnath–Bhatta is legally readable); largest share Widder, 47 of 82 source mentions; contents compared with Widder: not possible. The diff adds, removes or reorders no layer.

Research link: classical theory of Widder (1946, Chapters V and VIII) with the Hardy–Littlewood Tauberian theorem, and King (2009) for the Hilbert relation; the README's consumers are ConjugateFunctionAndFiniteHilbertTransform and, through Tau Ceti's measure form, FreeProbability §5.3 and RandomMatrices §3.1. No research article is named. Rests on the README.

## Not verifiable

- Widder, *The Laplace Transform* (all locators of 1.1–1.5, 2.1, 2.2, 3.1, 3.3, 4.1, 4.2): no legal copy; not in the cache.
- Zayed, *Handbook of Function and Generalized Function Transformations*: no legal copy.
- King, *Hilbert Transforms*, vol. 1 (3.2, 4.3, 5.2): the publisher's paywalled page only.
- Debnath–Bhatta, *Integral Transforms and Their Applications* (2.1, 3.1, 3.3, 4.3, Layer 5): the publisher's paywalled page only; the two misprints the README reports there could not be confirmed in the book.
- The two questions of the previous review on Widder's Definition 9 (p. 345) and Theorem 4c (p. 335) stay open for the same reason; neither bears on a stated result.

## Source issues

- none

## For the human reviewers

- **Not tested.** Widder's book carries the largest share of the locators (47 of 82 source mentions) and could not be read: neither the wording nor the arrangement was compared with it, nor with the other three books.
- **Licence.** `Suggested.lean` and the README's "Prior formalization" section follow the author's own lean-SFIT and lean-DLMF (stated Apache 2.0, commits `33d8c89`, `6f46232b`); the docstring of `hilbertTruncated` says its form is that of `SFIT.Hilbert.Basic.PrincipalValue`.
- **Scope.** All sources are textbooks, a handbook and tables (1946–2015); the README names no research article and its consumers are other roadmaps of the same family. The subject is classical analysis with a refereed literature.
