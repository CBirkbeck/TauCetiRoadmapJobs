# FIX-DESIGN-MetricUltraproductsOfNormedRings~2

Repair of the review `REV-DESIGN-MetricUltraproductsOfNormedRings` of the design at c956927. I
checked all seven findings against the README, the plan, the pinned Mathlib
(`9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`) and the cached sources. All seven are right, and so is
C01. Every repair is local: a hypothesis, a case split in a route, or a qualified formula. Each
repair has a new negative-control Check in the README and a matching test in `design/plan.json`. No
layer, section id, target id or supplier edge changed. There is no `Suggested.lean` at the design
stage, so no Lean name changed.

## F01 (P2) — applied

§3.4, old: "`∏_U R_i` is a normed division ring with `[x]^(−1) = [(x_i^(−1))]`". New: "… a normed
division ring; for `[x] ≠ 0` the family `(x_i^(−1))` is bounded on a member of `U` and
`[x]^(−1) = [(x_i^(−1))]` (§1.3); the inverse of `0` is `0`". The route already assumed `[x] ≠ 0`.

Evidence: along a nonprincipal `U` on `ℕ`, `x_i = 1/(i+1)` represents `0`, but `(i+1)` has no class.
OAI26lib `Represents.inv` asks for `a ≠ 0` (OAI26lib line 421 of `Ultraproduct/Basic.lean`).

Also changed: a new Check in §3.4 (this example, and the constant `2` with inverse class `[(1/2)]`).
Plan target 3.4 has the same statement and a matching test.

Pattern: §2.6(a) already assumes bounded inverses, §2.6(b) starts from a unit, and §3.6 is algebraic.
None of them states an unrestricted inverse formula.

## F02 (P1) — applied

§1.5, old: "uniformly continuous there with the modulus `δ` for `R`". New: "if `δ` is the family's
modulus for `R` and `ε/2`, then `‖t(ξ) − t(ξ′)‖ ≤ ε/2 < ε` for `ξ, ξ′` in that ball with
`‖ξ − ξ′‖ < δ`". A one-sentence route says why: a `limsup` of strict bounds is only a weak bound.
The bound `M` and the Lipschitz constant `L` are unchanged.

Evidence: I recomputed the review's example. Take `t_i = (1 − 1/(i+2))·min(max(y,0),1)`. It is
bounded by `1` and `1`-Lipschitz. `δ = 2` serves for `ε = 1` in every factor, since every difference
of values is at most `1 − 1/(i+2) < 1`. Along the cofinite filter, the classes of the constants `0`
and `1` are at distance `1 < 2`, and their images are at distance `1`, which is not below `1`.

Also changed: this example is now a Check in §1.5. Plan target 1.5 had "with the same constants"; it
now states the modulus for `ε/2` and has a matching test.

Pattern: the induced-map conclusions of §3.2 (`Φ_U` "uniformly continuous on bounded sets") and §5.3
(`Φ_F` well defined) claim no inherited modulus, so they stand.

## F03 (P2) — applied

§2.3, old: "`‖T_i x‖ ≤ C_i‖x‖` and `sup_i C_i < ∞`". New: "for real constants `C_i ≥ 0` with
`sup_i C_i < ∞`", with a note that `NormedAddGroupHom.opNorm_le_bound` asks for a nonnegative bound
(`Mathlib/Analysis/Normed/Group/Hom.lean:259`, `(hMp : 0 ≤ M)`). There is a new Check (zero groups,
`C_i = −1`), and the Needs line and the plan cite the lemma. Plan 2.3 has the hypothesis
`C_i ≥ 0` and a matching test.

Pattern: the biadditive clause of §2.3 has the same defect, so it now reads "one `C ≥ 0`".
Counterexample to the old clause, along the cofinite filter on `ℕ`:
- `E_i = ℝ` for even `i` and `ℝ` with the zero seminorm for odd `i`, and `E′_i` the other way round;
  `B_i = 0` and `C = −1`.
- The hypothesis holds, since `‖x‖‖y‖ = 0` in every factor.
- The constant families `1` have classes of norm `1` in both reduced products, so the old conclusion
  would read `0 ≤ −1`.

Two other constant bounds are true as stated and were left unchanged:
- The Lipschitz constant `L` of §1.5. With `L < 0`, the `R`-balls of the factors have diameter `0`,
  so the conclusion holds trivially.
- The constant `C` of §2.1. With `C ≤ 0`, unital factors satisfy `‖x‖ = ‖x·1‖ ≤ 0`, so the reduced
  product is the zero ring and `C·‖·‖ = 0` on it.

## F04 (P2) — applied

§2.3 route for `≥`, old: "let `L = limsup_F ‖T_i‖`, `ε > 0`, … Then `0 < ‖[x]‖ ≤ 1`". New: the case
`L = 0` is settled by `‖T‖ ≥ 0`. For `L > 0` take `0 < ε < L/2`. Then any `x_i` with
`‖T_i x_i‖ > (L − 2ε)‖x_i‖` has `‖x_i‖ ≠ 0`, which `rescale_to_shell_semi_normed` needs
(`Mathlib/Analysis/Normed/Module/Seminorm/Norm.lean:82`, `(hx : ‖x‖ ≠ 0)`). The theorem itself is
unchanged.

Evidence: with zero spaces, `L = 0`, and the old route would ask for `0 > (−2ε)·0`.

## F05 (P2) — applied

§4.1, old: "continuous `k`-linear operators `φ_s : A → A` … with `‖φ_s‖ ≤ 1`" over an arbitrary
normed field `k`. New: "`k`-linear operators `φ_s : A → A` with `‖φ_s(x)‖ ≤ ‖x‖` for every `x`". Such
operators are continuous (`LinearMap.mkContinuous`, for any ring of scalars). When `k` is
nontrivially normed, the condition is the same as operator norm at most `1`
(`ContinuousLinearMap.opNorm_le_bound`, `ContinuousLinearMap.le_opNorm`).

Evidence: at the pin, `ContinuousLinearMap.opNorm` and `hasOpNorm` are declared
(`Mathlib/Analysis/Normed/Operator/Basic.lean:170–174`) under the binder `[NontriviallyNormedField 𝕜]`
(line 51). `LinearMap.mkContinuous` takes only `[Ring 𝕜]`
(`Mathlib/Analysis/Normed/Operator/ContinuousLinearMap.lean:47–56`).

The new Check is the review's example. Over the trivially normed `𝔽₂`, the algebra `𝔽₂[t]` with
`‖f‖ = 2^(deg f)` is a normed algebra with `‖1‖ = 1` and the discrete topology. The linear map
`t^n ↦ t^(n²)` is continuous there, but its ratios `2^(n²−n)` are unbounded.

Propagated to:
- §4.2: the induced operators satisfy `‖φ_s(ξ)‖ ≤ ‖ξ‖`, by §2.3 with `C_i = 1`.
- The §4.1 Needs line.
- The Mathlib contracts: `LinearMap`, `LinearMap.mkContinuous`, `ContinuousLinearMap.opNorm_le_bound`
  and `ContinuousLinearMap.le_opNorm` are now listed, and `rescale_to_shell_semi_normed` is noted
  "for a vector of nonzero seminorm".
- Plan targets 4.1 (statement, prerequisites, test) and 4.2 (statement).

§§4.3–4.4 only refer to "structures", so they needed no change. The Layer 4 Examples (contractions)
already fit the new condition.

## F06 (P2) — applied

§6.2(d) route, old: "a limit `r > 0` of `ρ^(n_i)` forces `n_i` to take finitely many values". New:
if `ρ = 1`, every nonzero element of `K_i` has norm `1` for `U`-most `i`, hence so has every nonzero
class (§3.1); the exponent argument is used only for `ρ ≠ 1`. The statement is unchanged.

Evidence: with `ρ = 1` and `n_i = i`, `1^(n_i) = 1` while `n_i` is bounded on no member of a
nonprincipal `U`. This is now a degenerate-case Check in §6.2 and a test in plan target 6.2.

## F07 (P2) — applied

§6.5(c), old: "distortion at most `a`". New: "distortion at most one real number `a`". The distortion
invariant keeps `∞` as a value (definition of §6.5, unchanged). Plan target 6.5 now has the
hypothesis "the distortion bound `a` is a real number (finite)", says "or ∞" in its definition, and
has a matching test.

Evidence: the example of the existing completeness Check, with `s` a unit. For the constant
`K = 𝔽_p(t, s)` with p-basis `(t, s)`:
- `C = 2` bounds the generators, and the distortion is `∞`.
- Along a countably incomplete `U`, `K^U ≅ 𝔽_p((t))^U` by §5.2. This is a ring isomorphism, since
  multiplicative maps pass by §2.3.
- There, `s = Σ_(e<p) μ_e^p t^e` is a relation with coefficient `1` at `s`, so `(t, s)` is not a
  p-basis.

This is now a Check in §6.5. The route's coefficient bound `‖c_(e,i)‖^p ≤ a‖y_i‖C^(r(p−1))` needs `a`
finite. OAI26lib's bound is real as well: `{c : ℝ} (hx : PMonomialBound p x c)` in
`Saturation/PBasis.lean`, extraction line 38. §6.5(d) takes the distortion of a complete field,
which is finite by (b), so it needed no change.

## C01 (small correction) — applied

`## Downstream consumers` now opens with "The intended consumers are three planned parts of
ResolutionInPositiveCharacteristic; the interfaces and sections each is to use are these." The bullets
keep their interfaces and section numbers. Roadmaps on main word their future consumers the same way
(EffectiveCountsOfNumberFieldsAndClassGroupTorsion, EinsteinConstraintEquations). No supplier edge
changed.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 modulus (new) | clipped `t_i`, `ε = 2`, `δ = 2` (modulus for `ε/2 = 1`) | constants 0 and 1: image distance `1 ≤ 1 < 2` | holds | new wording |
| 1.5 modulus (new) | same `t_i`, `ε = 1`, modulus `1/2` for `ε/2` | classes of 0 and `1/4`: image distance `limsup (1−1/(i+2))/4 = 1/4 ≤ 1/2 < 1` | holds | — |
| 1.5 modulus (old) | same `t_i`, `ε = 1`, `δ = 2` | image distance `1`, not `< 1` | old false | Check added |
| 1.5 principal filter | `F = pure i₀` | limsup is the value at `i₀`, `< ε/2 < ε` | holds | — |
| 2.3 bound, `C_i ≥ 0` | zero groups, `C_i = 0` | `‖T‖ = 0 ≤ 0` | holds | — |
| 2.3 bound | `ℝ`, `T_n` = multiplication by alternating 2, 1, cofinite | `‖T‖ = 2 ≤ limsup C_i = 2` | holds | — |
| 2.3 bound (old) | zero groups, `C_i = −1` | `0 ≤ −1` | old false | `C_i ≥ 0`, Check |
| 2.3 biadditive | `B_i(x,y) = xy` on `ℝ`, `C = 1`, `x = y` alternating `1, 0`, cofinite | `‖ξη‖ = 1 ≤ 1·1·1` | holds | — |
| 2.3 biadditive (old) | alternating zero-seminorm factors, `B = 0`, `C = −1` | `0 ≤ −1·1·1` | old false | `C ≥ 0` |
| 2.3 route `≥` | zero spaces | `L = 0`; `‖T‖ = 0 ≥ 0` | holds | case split |
| 2.3 route `≥` | alternating 2, 1 on `ℝ`; `L = 2`, `ε = 1/2`, `c = 2` | `S` = evens, `x_i = 1/2` there (in the shell `[1/2, 1]`); `‖T_i x_i‖ = 1 > 1/2 = (L−2ε)‖x_i‖`; `‖[x]‖ = 1/2`, `‖T[x]‖ = 1 ≥ 1·(1/2)` | holds | — |
| 3.4 inverse (new) | `x_i = 1/(i+1)`, nonprincipal `U` | `[x] = 0`, inverse `0`; formula not applied | holds | qualified formula |
| 3.4 inverse | constant `2` | `‖x_i^(−1)‖ = 1/2 < 2/‖[x]‖ = 1`; inverse class `[1/2]`, product `[1]` | holds | Check |
| 3.4 inverse | `x_0 = 0`, `x_i = 1` for `i ≥ 1`, nonprincipal `U` | `[x] = Δ(1) ≠ 0`; `(x_i^(−1)) = (0, 1, 1, …)` is bounded with class `Δ(1)` | holds | — |
| 4.1 operator condition | identity on trivially normed `𝔽₂`-algebra | `‖x‖ ≤ ‖x‖` | admitted | — |
| 4.1 operator condition | `t^n ↦ t^(n²)` on `(𝔽₂[t], 2^deg)` | ratio `2^(n²−n)`: `n = 2` gives 4, `n = 3` gives 64 | excluded although continuous | Check |
| 4.1 over `ℝ` | `φ = id/2` | `‖φx‖ = ‖x‖/2 ≤ ‖x‖`; `opNorm_le_bound` gives `‖φ‖ ≤ 1` | agrees with opNorm form | — |
| 4.1 bound `b` | `φ_s(w)` | `‖φ_s(w(a))‖ ≤ ‖w(a)‖ ≤ b(w)` | holds | — |
| 4.2 induced operator | `A_n = ℝ`, `φ_n x = (−1)^n x`, cofinite | `‖φ(ξ)‖ = limsup ‖x_i‖ = ‖ξ‖ ≤ ‖ξ‖` | holds | wording |
| 6.2(d), `ρ = 1` | trivially normed `𝔽_p`, nonprincipal `U` | nonzero class has `‖x_i‖ = 1` for `U`-most `i`, norm 1; `{1} = 1^ℤ` | holds | case split, Check |
| 6.2(d), `ρ ≠ 1` | `ℚ_p`, `ρ = 1/p`, norms `p^(−n_i) → r > 0` | `n_i ∈ [−log_p 2r, −log_p(r/2)]` on a member; one value `n`; `r = p^(−n)` | holds | — |
| 6.5(c), `a` real | `𝔽_p((t))`, basis `(t)`, `a = 1`, `C = 2` | coefficient bound `‖c‖^p ≤ 2‖y‖`; valuation p-basis `[t]` | holds | — |
| 6.5(c), `a = ∞` (old) | constant `𝔽_p(t, s)`, `(t, s)`, `C = 2` | relation `s − Σ μ_e^p t^e = 0` in `K^U` | old false | `a` real, Check |
| 6.5(c), `r = 0` | perfect `K_i`, `a = 1` | `y_i = c_i^p`, `‖c_i‖ = ‖y_i‖^(1/p)` bounded; `[c]^p = y` | holds | — |

## Checks run

Dependency check:

```text
candidate: MetricUltraproductsOfNormedRings is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- **Plan validator** (`design.validate_plan`): no problems. Summary: "design of
  MetricUltraproductsOfNormedRings: 6 layers, 33 targets, 73 tests, 0 gaps".
- **`roadmaps resolve` on the README:** no cross-roadmap citation and no Lean name found nowhere.
- **Pinned names:** every Mathlib name added to the README was checked at the pin. They are
  `NormedAddGroupHom.opNorm_le_bound` (Hom.lean:259), `LinearMap.mkContinuous`
  (ContinuousLinearMap.lean:56), `ContinuousLinearMap.opNorm_le_bound` (Operator/Basic.lean:196) and
  `ContinuousLinearMap.le_opNorm` (Operator/Basic.lean:234), plus `LinearMap`.
- **Lean elaboration:** there is no `Suggested.lean` at the design stage, so there was no
  `#check @name` comparison to run, and none was run.

## For the maintainer

- **Sources:** no new source was cited, no source was fetched into the manifest, and
  `sources.toml` is unchanged. No `needs-references.toml` was written.
- **Ownership:** no new object or target was added. The repairs change hypotheses, routes and Checks
  only, so the ownership against open pull requests stands as the design established it.
- **Cited ids:** no section id, target id or plan name changed. Consumers that cite §§1.5, 2.3, 3.4,
  4.1–4.2, 6.2 or 6.5 keep their ids, with these effects:
  - §1.5: uniform continuity now has the modulus for `ε/2`.
  - §2.3: the constants must be nonnegative.
  - §3.4: the inverse formula is stated for nonzero classes.
  - Layer 4: the operators are linear contractions `‖φ_s(x)‖ ≤ ‖x‖`.
  - §6.5(c): the distortion bound must be finite.
- **ResolutionInPositiveCharacteristicPartIV, PartVI, PartVII:** their transfer of a finite p-basis
  goes through §6.5(c)–(d), so they should state a finite distortion bound or use (d) for a complete
  field.
