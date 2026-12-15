# FIX-DESIGN-KPZUniversalityClassDictionary~2: repair of the round-2 design review

Files changed: `packages/KPZUniversalityClassDictionary/design/README.md`,
`packages/KPZUniversalityClassDictionary/design/plan.json`,
`packages/KPZUniversalityClassDictionary/sources.toml`. The design stage has no `Suggested.lean`,
so there was no elaboration or `#check @name` step. Every finding, correction and note was
checked against the cached sources and the pins before it was applied. None is disputed.

## F01 (P2) — applied

3.2 "Equivalently … nonincreasing càdlàg π with π(x) = k and π(y) = ℓ" → "over all nonincreasing
càdlàg π, with t_(i−1) = inf{r ∈ [x, y] : π(r) < i}, and t_(i−1) = y when no such r exists; no
endpoint values are prescribed". Added the reviewer's instance as an *Endpoint convention* Check
and as the plan test `endpoint_convention`.

Evidence: Dau2023 line 623–632 ((13) and the empty-set convention); DOV2022 line 47.

## F02 (P2) — applied

7.1 "(CS18 Proposition 2.7; Walsh)" → "(Walsh; CS18 Proposition 2.7 for A, B ≥ 0, that is
μ ≥ 0 ≥ ν; for all real Robin data, the results quoted in BCY §4.1 after (101))". 8.1 changed the
same way ("for A, B ≥ 0, that is u, v ≥ ½"). The CS2018 and BCY2023 manifest locators were updated.

Evidence: CS2018 line 512 ("Let A, B ≥ 0"); BCY2023 line 3057.

## C01 (small correction) — applied

3.1 "pointwise suprema of families … infima" → "suprema of nonempty families … infima of nonempty
families", adding that the empty family gives the constants −∞ and +∞, which are not 0 on the
diagonal. The plan api line was mirrored.

## C02 (small correction) — applied

3.2 now reads the two-sided motion as f_i(t) = B_i(t) for t ≥ 0 and B′_i(−t) for t < 0, with
independent `ProbabilityTheory.IsBrownianReal` motions on ℝ≥0, on the almost sure event where they
are continuous and vanish at 0. Evidence: Mathlib `Probability/BrownianMotion/Basic.lean`,
`structure IsBrownianReal (X : ℝ≥0 → Ω → ℝ)`.

## C03 (small correction) — applied

5.3 "(QRV Definition 11)" → "(QRV Definition 10, its last sentence)". The plan locator was changed
to "Definitions 8 and 10", and Definition 11 was dropped from the QRV2022 manifest locator.
Evidence: QRV2022 lines 554–568 and 576.

## C04 (small correction) — applied

8.3 "proved there for part of the parameter range modulo their Conjecture 4.2, with u + v ≥ 0 due
to earlier work" → "proved there for all real u, v modulo their Conjecture 4.2, and unconditional
for u + v ≥ 0 and L = 1 by the earlier work BCY cite". Evidence: BCY2023 lines 396, 463–464.

## C05 (small correction) — applied

9.1 now reads "AKQ Definition 4.1, stated there from the origin" and "(the point-to-point analogue
of AKQ Lemma 4.2)". The same pattern was repaired at "AKQ §5.1, stated there from (0, 0) to
(1, x)". The plan locator and test were mirrored. Evidence: AKQ2014 lines 556–569 and 827–833.

## C06 (small correction) — applied

In the contract and in the plan gap, the full-support route now runs the restart of
StochasticCalculus §6.1 at times jδ. Reflection (§6.2) is applied per step, a sign is chosen
against the current position, and the bound is `(½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉ > 0`. The bound is
computed in the adversarial table.

## C07 (small correction) — applied

The integrand of the 5.2 Check is now "M_r([0, 1]) taken in its continuous modification (5.1)". It
is made predictable as the almost sure dyadic limit of left-endpoint step integrands, since a
continuous modification need not be adapted when the filtration is not complete. The plan test was
mirrored.

## N01 (format note) — applied

"planned addition to Layer 8" → `StochasticCalculus §8.4`, the next free id at the end of Layer 8
on main (units §8.1–§8.3; no other claimant found by `roadmaps grep` or on the board). The change
covers the 2.1 Needs line, the Positivity bullet, the Layer 2 Dependencies, the contract and the
plan supplier text.

## N02 (format note) — applied

The anisotropy of 7.2 is now α instead of ν, in the README and the plan. The partition times of
9.1 are now s_i, with s₀ = s, instead of t_i. 4.3 keeps t₀ for its partitions, since no initial
time occurs in that strand.

## Checks run

Dependency check (gate), after the last edit:

    candidate: KPZUniversalityClassDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

No UPWARD or CYCLE line, and the edge count is unchanged.

- `validate_plan(plan, "KPZUniversalityClassDictionary")` returned `[]`. The plan still
  round-trips as `json.dumps(indent=1, ensure_ascii=False)` with a trailing newline.
- `roadmaps resolve` on the README lists one lead: "237: StochasticCalculus §8.4: StochasticCalculus
  has no 8.4". This is the supplier addition of gap `wiener-full-support`, which the package stage
  writes as a unit at the end of Layer 8. It is expected.
- Pins: no Tau Ceti or Mathlib file at the pins states full support of Wiener measure. A grep of the
  files that mention `wienerMeasure` for support, small-ball or `IsOpen` statements found nothing.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | StochasticCalculus §1.4 | yes (main) | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes (main) | yes | reflection `P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a)`, used by a Check |
| 2.1 | StochasticCalculus Layer 8 | yes (main) | yes | `cameronMartin_equivalence` for finite horizons |
| 2.1, 2.2 | StochasticCalculus §8.4 | no: planned addition | statement given in the contract | gap `wiener-full-support`; next free id |
| contract §8.4 route | StochasticCalculus §6.1 | yes (main) | yes | restart (`brownian_strongMarkov`), used at deterministic times |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 path form = jump-time form | bijection π(r) = min{i : t_i ≤ r}; x = y, k = 3, ℓ = 2 | inf{r : π(r) < i} = t_(i−1), empty set gives y = t_(ℓ−1); at x = y all jump times 0, value 0 | agree | F01 |
| 3.2 endpoint Check | f₃ = f₂ = 0, f₁ = 2t, π ≡ 1 | t₃ = t₂ = t₁ = 0, t₀ = 1, value 0 + 0 + 2 = 2; endpoint-prescribed form: π = 3 on [0, η), value ≤ 2 − 2η < 2 | sup 2 attained only without endpoints | Check added |
| 3.2 Recursion at y = x | same instance, z = 1, m = 1 | f[(0,3)→(0,2)] + f₁(1) − f₁(0) = 0 + 2 = 2 | max attained | none |
| 3.1 closure (C01) | empty family; e₁ = y − x, e₂ = x − y on ℝ | sup ∅ = −∞ ≠ 0 on diagonal; sup{e₁, e₂} = abs(y − x), a metric | nonempty needed | C01 |
| 3.2 two-sided reading (C02) | s = −1, t = 2 | Var(B(2) − B′(1)) = 2 + 1 = 3 = t − s; B(0) has law N(0, 0) | standard two-sided motion | C02 |
| §8.4 route (C06) | ε = 1, T = 1, δ = 1/16; ε = 0.1, T = 1 | P(N ≥ 1) ≈ 0.159, q ≥ ½(1 − 0.635) ≈ 0.18, bound 0.18^16 > 0; reflection alone at ε = 0.1: 1 − 4·0.46 = −0.84; with δ = 0.0013 the step bound is positive | route works for all ε, T | C06 |
| §8.4 sign step | B(jδ) ∈ [0, ε/2), increment in (−ε/4, 0) | B((j+1)δ) ∈ (−ε/4, ε/2); within the block abs(B) < 3ε/4 | invariant kept | none |
| 5.2 Check integrand (C07) | left-endpoint step integrands along dyadic partitions | each predictable; limit equals the continuous modification off one null set (countably many dyadic times) | predictable version exists | C07 |
| 7.1 / 8.1 existence (F02) | BCY u = v = 0 | μ = −½ < 0, so A < 0: outside CS18 Prop. 2.7 | needs BCY §4.1 citation | F02 |
| 8.3 attribution (C04) | BCY Theorem 1.8 | "for any u, v ∈ ℝ … modulo Conjecture 4.2"; earlier work: u + v ≥ 0, L = 1 | as now written | C04 |
| 7.2 kernel with α (N02) | α = 1, ς = δ₀; ∫ q_t | (2πt)^(−1) exp(−abs(x)²/(2t)) = QRV (2); ∫ q_t = (2πt√α)^(−1) · √(2παt) · √(2πt) = 1 | normalised | rename only |
| 9.1 point-to-line at β = 0 (N02) | Z(·; 1, ∗) = 1 | densities ∏ g_(s_i − s_(i−1))(x_i − x_(i−1)), Brownian from x | holds | rename only |
| 2.1 measurability route | admissible data, Borel A | integrand 1_A(Φ(data, X)) 1_NC(f, g, Φ(data, X)) jointly Borel, Φ continuous; NC open by compactness of [a, b]; C([a, b], [−∞, +∞]) separable metrizable | Tonelli applies | route added |

## For the maintainer

- The README now cites the planned supplier unit as `StochasticCalculus §8.4`. At the package
  stage the unit goes to `additions/` with id `8.4` at the end of "Layer 8: Cameron–Martin and
  Wiener translations". Its route should carry the restart of §6.1 and reflection of §6.2 as now
  stated in the contract. The plan keeps `gap:wiener-full-support` in the prerequisites of 2.1 and
  its `gaps` record, which `validate_plan` needs.
- No name that another roadmap cites changed. The renamed letters (α in 7.2, s_i in 9.1) are
  local to their sections.
- Ownership against open pull requests: the only new citation is StochasticCalculus §8.4, checked
  with `roadmaps grep` against main and the open heads.
- No new source was fetched, and `needs-references.toml` was not written. The general-Robin-data
  existence is cited through BCY §4.1 (in the manifest) rather than through the second source BCY
  quotes, which is not in the manifest.
- The review's question for the author (2.1, measurability in the data) is answered in the
  README: the bullet now carries a route (the bridge map is jointly continuous, NC is jointly
  open in barriers and paths, Tonelli, then divide by Z > 0), mirrored in the plan api line.
