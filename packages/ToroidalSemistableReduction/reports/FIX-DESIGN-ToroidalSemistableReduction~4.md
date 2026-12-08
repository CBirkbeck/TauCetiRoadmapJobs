# FIX-DESIGN-ToroidalSemistableReduction~4

Repair of the remarks of `REV-DESIGN-ToroidalSemistableReduction~3`: one finding (F01, called R01 in that review's
adversarial table), three small corrections (C01–C03) and two format notes (N01, N02), all applied. Files edited:
`packages/ToroidalSemistableReduction/design/README.md` and `packages/ToroidalSemistableReduction/design/plan.json`.
`sources.toml` is unchanged: no new work is cited.

## F01 (P2) — applied

Change: 5.1, *Characterization*, "semistable pair exactly when X is regular and flat …" → "exactly when `U ⊆ X_K`, X is
regular and flat …". The route now treats points of `X_s` (reduced `X_s ⊆ X ∖ U` gives `π = u·T_0 ⋯ T_r`) and points
of `X_K` (chart with `r = 0`). New negative-control Check: `X = U = Spec R` and `A¹_R` with `U = X ∖ V(T)`. Plan:
`characterization_perfect` updated, test `U_in_generic_fibre` added.

Verification. The finding is right. In a chart `π = T_0 ⋯ T_r` and U is where `T_0 ⋯ T_m` is invertible, `r ≤ m`, so π
is invertible on U: `U ⊆ X_K`, as the *Consequences* bullet of 5.1 already records. T. Saito's sentence after
Definition 1.6 (saito2004 lines 249–258) is about the complement of a divisor with the special fibre in it, so the
condition is implicit there. For `X = U = Spec R` the old right-hand side holds (regular, flat, `X_K = Spec K` smooth,
`X_s = Spec κ` reduced, `X ∖ U = ∅`) and the left fails, since U contains the closed point.

Pattern. The same condition is present wherever else a pair is characterized: 5.2 assumes `U ⊊ X_K`; 5.3 takes a
morphism of toroidal schemes to `(Spec R, Spec K)`, which carries U into `Spec K`; 5.4 assumes `D ⊇ X_s`; the
*Consequences* bullet lists `U ⊆ X_K`. Nothing in the roadmap uses the characterization (the only other mention, in
the route of 5.3, uses only its argument at points of `X_K`). The perfectness Check and the `x² − π` Check of 5.1 have
`U = X_K` and still separate the conditions they test.

## C01 (small correction) — applied

Change: 0.1, third Check, "is not integral (CR.5:log-algebra.2, *Exact morphisms*, Checks)" → "is not integral: the one
ray of ℕ is positive on both `t_1` and `t_2`, so (ii) fails; equivalently, the map is local and not exact (*Exact
morphisms*, Checks), and an integral local map is exact (*Integral morphisms*)". Plan test `log_diagonal` matches.

Checked in CrystallineCohomology CR.5:log-algebra.2 on main: the Check of *Exact morphisms* says only "not exact", and
*Integral morphisms* says that an integral local map of integral characteristic monoids is exact. The map
`ℕ² → ℕ`, `(a, b) ↦ a + b`, is local (the preimage of 0 is `(0, 0)`) and not exact (`(1, −1) ↦ 0 ∈ ℕ` but
`(1, −1) ∉ ℕ²`).

## C02 (small correction) — applied

Change: second headline of the Summary, "If moreover R has residue characteristic 0 and X is …" → "If R is a discrete
valuation ring of residue characteristic 0 and X is …". The hypotheses now match 6.2 (κ of characteristic 0; X
integral, separated, flat, of finite type with smooth generic fibre), and no toroidal structure is attached.

## C03 (small correction) — applied

Change: 6.1, third Check, "W can be taken to be X when X is semistable" → "W can be taken to be `X ×_R R′` when X is
semistable, a uniformizer π of R being one of R′". For `e(R′/R) = 1` the base change of the chart is
`R′[T]/(T_0 ⋯ T_r − π)` with π a uniformizer of R′. Plan test `unramified` matches.

## N01 (format note) — applied

Change: route of 7.3, "Let `B_{E,j}` be the normalization of B in `k(B)(…)`" → "On each connected component of B (B is
normal, so its connected components are disjoint and integral, and `k(B)` below is the function field of the
component), let `B_{E,j}` be …". Other uses of `k(B)` are in 7.1 (B connected by the standing sentence of Layer 7),
6.3 (already per component) and 6.4 (B irreducible, being dominated by a variety). No other place needed a change.

## N02 (format note) — applied

Change: route of 5.3, after "the chart lemma of 5.1 gives a Zariski chart", added: at a point of `X_K` the chart has
`r = 0` (`T_0 = π`, target `R[T_1, …, T_n]`). `(X_K, U)` is log smooth over K with trivial log structure, so `X_K` is
smooth with relative strict normal crossings boundary (AdicCoefficientsAndComparisonsPartII §4.8 (i), already among
the *Needs* of 5.3). The same gap in the route of 5.1's characterization is repaired under F01.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 characterization, new right-hand side | `X = U = Spec R`; `A¹_R`, `U = X ∖ V(T)`; `xy − π`, `U = X_K`; `x² − π`; X = ∅; `X = Spec K`, `U = X` or `U = ∅` | `U ⊄ X_K` (closed point, resp. the line `A¹_κ`, lies in U): both sides fail. `xy − π`: both hold. `x² − π`: `X_s = V(x²)` not reduced, both fail. ∅: both hold vacuously. `Spec K`, U = X: chart `n = m = r = 0`, open immersion into `Spec R`, both hold. U = ∅: `X ∖ U` has codimension 0, not a divisor; a chart would need `n = 0`, so U = X; both fail | holds | F01 |
| Route at points of `X_s` | `xyz = π`; `xyz = π` with horizontal `V(w)` in `R[x, y, z, w]`; `x²y = π` | `π = xyz`, `r = m = 2`; `r = 2`, `m = 3`, stratum `x = y = z = w = 0` regular, in `X_s`; `π = x²y` has exponent 2, so `X_s` is not reduced and is excluded | holds | none |
| Route at points of `X_K` (5.1 and 5.3) | `xy = π`; `R[x, y, z]/(xy − π)` with horizontal `V(z)`; `A¹_R`, `U = X_K ∖ V(T)` | `X_K = Spec K[x, x⁻¹] → A¹_K` open immersion, `r = m = 0`, `n = 1`, U the whole of V; `X_K ≅ G_m × A¹`, chart `(z, x)` to `A²_K`, étale, `m = 1`; identity chart `R[T_0, T_1]/(T_0 − π)`, U where `πT` is invertible | holds | N02 |
| 0.1, log diagonal | `ℕ² → ℕ`, `(a, b) ↦ a + b` | `v = id` on `σ_ℕ = ℝ≥0`: `v(t_1) = v(t_2) = 1`, so (ii) fails; preimage of 0 is `(0, 0)`, local; `(1, −1) ↦ 0` with `(1, −1) ∉ ℕ²`, not exact. In the (i) ⇒ (ii) route: `α = β = 1`, `f = 0`, `b₂ = 0`, `θ(e₁) = θ(e₂) = 1`; Kato's criterion would force `u(f) ≥ 1` | holds | C01 |
| Summary, second headline against 6.2 | the 6.2 hypothesis list | κ of characteristic 0; X integral, separated, flat, of finite type, `X_K` smooth; `R′ = R[π^{1/e′}]`: identical; no toroidal hypothesis in either | holds | C02 |
| 6.1, third Check | completion `R → R̂`; e = 1 with purely inseparable residue extension; e = 2 | `v_{R̂}(π) = 1`: chart `R̂[x, y]/(xy − π)`, semistable; same with `R′`; for e = 2, π is not a uniformizer of R′ and the running witness `xy = ϖ²` is singular, so the identity is not W there | holds | C03 |
| 7.3 route per component | `B = P¹ ⊔ P¹` with toric boundaries | `k(B) = k(t) × k(t)` is not a field; on each component the cover is the cyclic cover of 7.1, regular | holds | N01 |

## Checks

- Dependency check, output:

  ```
  candidate: ToroidalSemistableReduction is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
  depcheck: 47 roadmaps, 178 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line.
- `plan.json`: parses; the worker's `design.validate_plan` returns no problems; summary "9 layers, 32 targets, 61
  tests, 2 gaps (2 for suppliers)". The test count rises by one (`U_in_generic_fibre`) from the last round's plan.
- No LaTeX delimiter, machine path or process word in the changed text.
- This is a design: there is no `Suggested.lean`, so nothing was elaborated and no `#check` comparison applies.

## For the maintainer

- No Lean name, section number, layer id or target id changed. The one new supplier use, AdicCoefficientsAndComparisonsPartII
  §4.8 (i) in the route of 5.3, is a roadmap on main already in that target's *Needs* and the plan's prerequisites.
- No new construction was introduced, so no ownership question arises. Ownership against the open pull requests is
  unchanged from earlier rounds; this round's text adds no object.
- The review's "For the human reviewers" items (ToroidalEmbeddings' status as a board package, licences of
  `yoshioka1995`, `abramovich-rojas1998`, `alt2019`, and the uncertified `kkms1973`) were not acted on, as instructed.
