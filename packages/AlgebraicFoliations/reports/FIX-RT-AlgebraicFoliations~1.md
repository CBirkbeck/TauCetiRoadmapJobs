# FIX-RT-AlgebraicFoliations~1: repair round on red-team round 1 (passes a and b)

Both passes accepted the roadmap with no finding (no P1, no P2). Pass a raised three small corrections
(C01–C03) and three format notes (N01–N03); pass b raised four small corrections (C01–C04) and three
format notes (N01–N03). Two corrections overlap (a/C01 = b/C04, a/C03 = b/C03). All are applied; one
part of b/C02 is answered instead of applied (the field hypothesis of 9.3), so b/C02 is "applied
differently". Each item is settled below for the record, the overlapping ones once.

## RT-AlgebraicFoliations~1a/C01, RT-AlgebraicFoliations~1b/C04 (small correction) — applied

2.3, route: "a common denominator `d'` of their powers and of the powers of `α`" → nonzero
`d_0, …, d_{i−1}` clearing the powers of `α, δ_1(α), …, δ_{i−1}(α)` separately and `d' = d_0 ⋯ d_{i−1}`,
so `d'·m ∈ A` for every monomial `m`; each term of the expansion is an integer times `τ_δ(d'αᵃ)` times
`d'·m`. The lowest coefficient `d'²(δ_iα)ⁿ` is unchanged.

## RT-AlgebraicFoliations~1a/C02 (small correction) — applied

Layer 3, Examples: "every derivation preserves the maximal ideal of the vertex (9.3), so 3.2 never
applies" → "no derivation of the completion `Ô` at the vertex has `D(x)` a unit for `x` in its maximal
ideal", proved by the splitting argument already there; 9.3 is now cited only for the `k`-derivations
of the coordinate ring.

## RT-AlgebraicFoliations~1a/C03, RT-AlgebraicFoliations~1b/C03 (small correction) — applied

Scope and ownership: "belongs to *AlgebraicFoliations, Part II*, which starts where this roadmap
stops" → "is outside this roadmap; a second part, …, starting where this roadmap stops, would
contain". Downstream consumers: "builds on", "start from", "use" → "would build on", "would start
from", "can use". The list of what that part would contain, with its locators, is kept.

## RT-AlgebraicFoliations~1a/N01 (format note) — applied

4.2: "For `R = k⟦x⟧`" → "For a field `k`, `R = k⟦x⟧`", which agrees with `[Field k]` on
`coefficientJacobian` (its only consumer, 5.2, is over a perfect field). The Lean binder is unchanged.

## RT-AlgebraicFoliations~1a/N02 (format note) — applied

In the routes of 2.1 and 2.3 the exponent `p` is renamed `n` (`dαⁿ`, `(E(α) − α)ⁿ`, `d²(Dα)ⁿ`, `tⁿ`,
`t^{in}`). No other route uses `p` as an exponent. The Checks still use `p` for the characteristic.

## RT-AlgebraicFoliations~1a/N03 (format note) — applied

9.4: "let `X` be integral" → "let `X` be integral and locally of finite type over `k`", as in the rest
of Layer 9.

## RT-AlgebraicFoliations~1b/C01 (small correction) — applied

11.2: "the conditions are those of §9.10a on exceptional divisors" → the log terminal and log canonical
conditions for `T_X` are the klt and lc inequalities of §9.10a (which that section imposes on every prime
divisor of every model, and 11.2 imposes on exceptional divisors only). The terminal and canonical
conditions have no counterpart there. I checked this at the open head of
MultiplierIdealsOfPairsAndPointSeparation: §9.10a defines klt and lc only, "exceptional or not". I also
added a Check that separates the two notions (`T_{𝔸²}`, `Δ = V(x)`).

## RT-AlgebraicFoliations~1b/C02 (small correction) — applied differently

Three hypotheses were called unused. Two of them are removed; for the third (the field in 9.3), the
claim is not right as the route is written.

- **Saito's criterion (applied).** Over a perfect field every component of `V(h)` is generically
  smooth, so the last item of 10.1 applies (`det ∈ (h)`). Cramer's rule needs no characteristic, and
  the order-one argument at each `D_i` uses only that `h_i` is part of a coordinate system there, which
  holds because `κ(D_i)` is separable over the perfect `k`. Changes: `free_logDerivations_iff` takes
  `[PerfectField k]` instead of `[CharZero k]`; the docstring says why; in 10.2 the criterion bullet says
  "for which `k` need only be perfect" and its route names the generic smoothness. I added
  `PerfectField` to the *Needs* line, and a Check on the perfect characteristic-`2` cusp (basis
  `h∂_x, ∂_y`, determinant `h`). The same Check covers the imperfect `𝔽_p(s)`, `h = x^p − s`, where
  the determinant is `1`, so perfectness is needed. The other items of 10.2 keep characteristic zero:
  the reviewer did not check them, and I have not either.
- **3.1 and 3.2, Noetherian (applied).** The route uses only that `O` is local and `m`-adically
  separated and complete. Convergence of `τ_x` and of the expansion needs completeness. The step
  `⋂ xʲO = 0` follows from `⋂ mʲ = 0`, which is part of `IsAdicComplete`, so Krull's intersection
  theorem is not needed. Continuity of `δ_l` and `D'` follows from `δ_l(mʲ) ⊆ m^{j−l}` (Leibniz).
  Changes: `[IsNoetherianRing O]` is removed from `exists_powerSeries_equiv_of_higherDerivation` and
  `exists_powerSeries_equiv_ker_derivation`, and their docstrings now read "local ring, separated and
  complete for its maximal ideal (not necessarily Noetherian)". In the README the hypotheses read the
  same way. The first item of 3.1 now says `O_1` is local, separated and complete for `m ∩ O_1`, and a
  complete local ring when `O` is Noetherian. *Needs:* `Ideal.iInf_pow_eq_bot_of_isLocalRing` →
  `IsHausdorff`. While editing that sentence I also repaired the non-zero-divisor step: `xz = 0` gives
  `z = −xδ_1(z)` but not `xδ_1(z) = 0`. The step is now "if `xⁿz = 0`, applying `δ_n` gives `z ∈ xO`",
  followed by induction.
- **9.3, the field (not applied).** The route takes the Lie derivative `L_D` from NashBlowups §4.2.
  NashBlowups works under the convention "`k` is a field" (its Conventions, first bullet). So the
  route as written uses the hypothesis through its supplier. The statement is in fact true over any
  ring: lift `D` to `Σ g_i ∂/∂x_i` on `k[x]`, which preserves `J`, and use Cauchy–Binet on the
  gradients of elements of `J`. But stating it that way would mean re-planning that supplier's
  construction in more generality or replacing the route. Every consumer in Layer 9 is over a field.
  `[Field k]` stays.

## RT-AlgebraicFoliations~1b/N01 (format note) — applied

At the end of the duality item of 10.2 I added that the dual of `Ω¹_X(log D)` is the definition of
`T_Y(−log D)` in LogCalabiYauPairs §7.8. By this item and the identification of forms in 10.3, it
agrees with the stabiliser of 10.1. I checked §7.8 at its open head (`k` algebraically closed of
characteristic zero, cycle pairs, "the dual of `Ω¹_Y(log D)`"). The reviewer's reason, that the clause
"would let it cite this one", is not usable: LogCalabiYauPairs supplies this roadmap (§1.2, in 10.3),
so a citation back would make a cycle. The clause is kept as a comparison only.

## RT-AlgebraicFoliations~1b/N02 (format note) — applied

3.1, route: the example on `k⟦x, y⟧` now says "char `k ≠ 2`". In characteristic `2` the expansion
coefficient `−1` of `x²` and `τ_x(δ_2 y) = 1` coincide, and `a_i = τ_x(δ_i y) = 0` for `i ≥ 3`, so
the example no longer separates the two.

## RT-AlgebraicFoliations~1b/N03 (format note) — applied

10.1, fifth item: "(always in characteristic zero)" → "(always when `k` is perfect)". This is the same
parenthesis as the fourth item. It is true because a reduced scheme of finite type over a perfect field
is generically smooth.

## Checks run

- **Elaboration.** `lake env lean packages/AlgebraicFoliations/Suggested.lean`, run from the content
  checkout: 9 warnings "declaration uses `sorry`" (lines 68, 83, 93, 108, 120, 136, 170, 191, 217), no
  error. The only `TauCeti.*` import, `TauCeti.RingTheory.FittingIdeal.Basic`, already had its object
  file.
- **`#check @name`.** All 12 declarations are in one scratch copy of the file. Each elaborated type was
  compared with its README statement. Every binder the statement needs is in the declaration's own
  signature. The changes are exactly the ones intended:
  `exists_powerSeries_equiv_of_higherDerivation` and `exists_powerSeries_equiv_ker_derivation` no
  longer carry `[IsNoetherianRing O]`, and `free_logDerivations_iff` carries `[PerfectField k]` where it
  had `[CharZero k]`. The other nine types are as recorded in `signatures.md`. No section-variable loss
  is possible: the file has no `variable` block.
- **Dependency check** (command of the brief):

      depcheck: 48 roadmaps, 217 edges, 0 problem(s)

  This has no UPWARD, CYCLE or `moved:` line. The same command on the README at the round's head gives
  the same count, so no supplier edge was added or lost. The reviews quote 50/255, which comes from
  their own index.
- **Full gate on a scratch copy** of the three package files: every check is `0` except `git=1`
  ("not a git repository"). That failure is an artefact of the scratch copy, which is not a git
  checkout; `latex`, `tex`, `readme-ids-missing`, `statement-hygiene`, `round-labels` and `imports` are
  all `0`.
- **Citations.** `roadmaps resolve` on the edited README reports no cross-roadmap citation and no Lean
  name found nowhere. The new Mathlib names `IsHausdorff` and `PerfectField` were checked at the pin:
  `RingTheory/AdicCompletion/Basic.lean` (`class IsHausdorff`, which `IsAdicComplete` extends) and
  `FieldTheory/Perfect.lean` (`class PerfectField`).

## The adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 route (`n` for `p`) | `n = 0`; `n = 1`; cusp `k[t², t³]`, `D = t d/dt`, `α = t`, `d = t²` | `n = 0`: `d·E(d)` has `t⁰`-coefficient `d² = d²(Dα)⁰`; `n = 1`: `d·E(d)(E(α) − α)` has `t¹`-coefficient `d²·Dα = t⁵ ∈ A` | true | rename only |
| 2.3 route, `d' = d_0 ⋯ d_{i−1}` | `i = 2`, exponential of `t d/dt` on `k(t)` over the cusp, `α = t`, `δ_1α = t`, `δ_2α = t/2` | `d_0 = d_1 = t²`, `d' = t⁴`; `d'·tᵃ·tᵇ ∈ A`, `d'tᵃ ∈ A`; lowest coefficient `t⁸(t/2)ⁿ ∈ A` at `t^{2n}` | true | applied (C01/C04) |
| Layer 3 Examples, cone | `Ô = k⟦x, y, z⟧/(xz − y²)`, char 0 | embedding dimension `3 > 2`, so not regular; a splitting `Ô = O_1⟦x⟧` forces `O_1` non-regular (else `O_1⟦x⟧` regular), and then `m_1O_1⟦x⟧` is a singular prime with one-dimensional closure; `Sing Ô = {m̂}` since the cone is excellent with isolated singularity | true | applied (a/C02) |
| 3.1 without Noetherian | `O = R⟦x⟧`, `R = k ⊕ V`, `V² = 0`, `dim_k V = ∞` (local, not Noetherian); Taylor `f ↦ f(x + t)` | `mⁿ = xⁿO + xⁿ⁻¹V⟦x⟧`, so `m`-adic = `x`-adic, complete and separated; `τ_x(f) = f(0)`, `O_1 = R`, `O = R⟦x⟧`; `m ∩ O_1 = V`, `R` complete and separated for `V` (`V² = 0`), not Noetherian | true | applied (b/C02) |
| 3.1 non-zero-divisor step | `xⁿz = 0` | `δ_n(xⁿz) = z + Σ_{l<n} binom(n,l)x^{n−l}δ_{n−l}(z)`, so `z ∈ xO`; `z = xz'`, `x^{n+1}z' = 0`; induction gives `z ∈ ⋂ xʲO ⊆ ⋂ mʲ = 0`. The old step `xz = 0 ⇒ z = −xδ_1(z)` gives `x²δ_1(z) = 0` only | true | repaired |
| 3.2 without Noetherian | same `O = R⟦x⟧`, `k ⊇ ℚ`, `D = d/dx`, `x` | `D(Σ a_i xⁱ) = Σ i a_i x^{i−1} = 0` iff `a_i = 0` for `i ≥ 1`, so `ker D = R`, `O = R⟦x⟧`; `D(mʲ⁺¹) ⊆ mʲ` | true | applied (b/C02) |
| 3.1 route example, char `≠ 2` | char 2 and char 3 | `a_2 = −1` vs `τ_x(δ_2 y) = 1`: equal in char 2, differ in char 3 | true | applied (b/N02) |
| 4.2, field `k` | `D = y∂_x`, `x∂_x + (2y + x²)∂_y` | entry `(x, y) = 1`; `diag(1, 2)` | true | wording (a/N01) |
| 9.4, hypothesis | `𝔸²`, `I = m_0`, `x∂_x + y∂_y`; `∂_x` | lift `x∂_x` (`∂(t) = 0`); `∂_x(y/x) = −t/x`, no lift | true | wording (a/N03) |
| 10.1 fifth item, "when `k` perfect" | perfect char 2 cusp; `𝔽_p(s)`, `x^p − s` | `det(h∂_x, ∂_y) = h ∈ (h)`; imperfect: `det = 1 ∉ (h)` (component not generically smooth) | true | applied (b/N03) |
| `free_logDerivations_iff` over perfect `k` | `n = 0` (`O = k`); `h` a unit; `𝔽_p`, `k[x]_{(x)}`, `h = x`; `h = x^p` (char `p`); `k[x, y]_{(x,y)}`, `h = x^p − y`; char 2 cusp; char 3 cusp; imperfect `𝔽_p(s)`, `h = x^p − s` | `n = 0`: empty determinant `1`, `h` a unit, both sides true; unit `h`: `v = b`, `det = 1 ∼ h`; `h = x`: basis `x d/dx`, `det = x`; `h = x^p`: `(h)` not radical, excluded by `hrad` (else `d/dx` basis, `det = 1 ≁ x^p`); `x^p − y`: basis `∂_x, h∂_y`, `det = h`; char 2 cusp: `∂_x h = x²`, `∂_y h = 0`, basis `h∂_x, ∂_y`, `det = h`; char 3 cusp: `∂_x h = 0`, `∂_y h = 2y`, basis `∂_x, h∂_y`, `det = h`; imperfect: `det = 1 ≁ h`, excluded by `PerfectField` | true | applied (b/C02) |
| 10.2 duality clause (LogCalabiYauPairs §7.8) | cycle pair `(Y, D)`, char 0 | §7.8's `T_Y(−log D) = Ω¹_Y(log D)^∨`; 10.3 identifies `Ω¹_Y(log D)` with 10.1's; the duality item gives `(Ω¹(log D))^∨ = T(−log D)` of 10.1 | true | applied (b/N01) |
| 11.2 comparison with §9.10a | `T_{𝔸²}`, `Δ = ½V(x)`; `Δ = V(x)`; `Δ = 0` | `½V(x)`: `a(V(x)) = −½ > −1`, klt; `V(x)`: exceptional `a ≥ 0` (first blow-up `1 − 1 = 0`, snc minimum `min(1, 1 − 1) = 0`), so canonical and log terminal in 11.2, while `a(V(x); 𝔸², V(x)) = −1`, lc not klt; `Δ = 0`: `a(E) = 1` | true; the two notions differ only on non-exceptional divisors | applied (b/C01), Check added |
| Downstream / Part II wording | — | no statement | — | wording (C03) |

Every Check that uses a changed object was recomputed: the 10.1 Checks (cusp, `xy`, `x^p − s` twice),
the 10.2 Checks (cusp `det = −6h`, `xy`, the new characteristic-`2` / imperfect Check), the 11.2 Checks
(radial `a = −1`, saddle `a = 0`, `T_{𝔸²}` `a = 1`, the new `Δ = V(x)` Check), the 3.1 and 3.2 Checks
(exponential of `∂_y` gives `O_1 = k⟦x⟧`; `(1 + x)∂_y` has kernel `k⟦x⟧`), and the Layer 10 Examples
(char 2 cusp). All hold.

## For the maintainer

- **Lean signatures changed** (this roadmap is new; `roadmaps grep` finds no other roadmap citing these
  names):
  - `exists_powerSeries_equiv_of_higherDerivation` and `exists_powerSeries_equiv_ker_derivation` lost
    `[IsNoetherianRing O]` (more general);
  - `free_logDerivations_iff` takes `[PerfectField k]` instead of `[CharZero k]` (more general, since a
    field of characteristic zero is perfect).

  No name was added or removed.
- **New cross-roadmap citation.** The 10.2 comparison clause cites LogCalabiYauPairs §7.8 (an open
  roadmap pull request that is already a supplier through §1.2). The dependency check is unchanged.
- **Not edited.** `metadata.toml`, `sources.toml` (no new source) and `design/plan.json` (no gap: every
  prerequisite of the changed statements is owned here or already supplied).
- **Ownership.** No construction was added. Ownership against open pull requests was checked only for
  the comparison above, at the open head of LogCalabiYauPairs.
- **Sources.** No missing texts. `needs-references.toml` was not written.
