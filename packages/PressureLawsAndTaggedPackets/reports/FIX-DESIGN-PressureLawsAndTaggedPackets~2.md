# FIX-DESIGN-PressureLawsAndTaggedPackets~2: repair of the design review

One review: REV-DESIGN-PressureLawsAndTaggedPackets (five findings F01–F05, all P2; small
corrections C01, C02; no format notes). Every finding was checked against the OAI26lib modules at
commit 25d68c0, the roadmaps on main (a47988c) and the pinned libraries. All five findings are
correct. Files changed: `packages/PressureLawsAndTaggedPackets/design/README.md`,
`design/plan.json`, `sources.toml`.

## F01 (P2) — applied

Correct: with `har_σ(y) = Re σ(y) + Im σ(y)`, the two embeddings of ℚ(i) give `har(i) = 1` and `−1`.
§1.10 Check: old "`har_σ(i) = 1` for both embeddings … so `abs(har_σ(i)) = 1` and" → new
"`abs(har_σ(i)) = 1` for both embeddings: `σ(i) = ±i` gives `har_σ(i) = Re + Im = ±1`, so `i`
satisfies `Cube(w)` exactly when `e^w ≥ 2`". The plan.json test for 1.10 already gave `±1`.

## F02 (P2) — applied

Correct. OAI26lib `Analytic/DES/Power.lean`: `power` is the full double sum over `insert 0 t`
(OAI26lib Power.lean line 47–48), `power_eq` identifies it with the spectral energy under `RH K`
(lines 84–85), and `power_bound` gives `2(down + payPairs) ≤ power_ℚ(f) + power_K(a f) − power_ℚ(a f)`
when `a 0 = 1` and `f 0 = m` (lines 113–117). The README called the pair sum alone an energy, which
fails at `t = ∅` (pair sum 0, full sum `kernel_K(A,A;0,0) ≈ 0.395375` at ℚ(i), refBand).
§5.6 route: old "`pairs(t, f, ideal_K(A, c))` is an energy …" → new: the full double sum
`power_K(t, f)` (and `power_ℚ`) is a spectral energy; diagonal terms are nonnegative; with
`abs(c_i) ≤ 1`, `c_0 = 1`, `f(0) = m`, `2(down + pairs) ≤ power_ℚ(t, f) + power_K(t, c f) −
power_ℚ(t, c f)`. The route's last step now says why the two rational energies have the same limit
(they did not appear before). *Needs:* of 5.6 gains §5.1 (hue, amount, `ideal_K`), also in
Dependencies and in plan.json's prerequisites; the locator names `power`, `power_eq`, `power_bound`.

## F03 (P2) — applied

Correct: on a fixed spacing `a`, at `u = 2π/a` every phase is 1 and the normalised sum is 1 for every
block. OAI26lib `Analytic/DES/Wash.lean` (`Harm.interval`, `Harm.weight_slot`, `Harm.fee`,
`Harm.avoids_alias`, `wash`; lines 56–57, 93–94, 123–124, 202–203, 232–255) uses blocks with
`N + 1 ≤ H_N ≤ N + 2`, weights `1/((k + 1)H_N)` and spacing `a_N = L + 1/(N + 1)`.
§5.6 route: old "weights `1/(k + 1)` at the times `a(k + 1)` have exponential sums vanishing off
frequency `0`" → new: that construction, with gaps `L`, `energy(t, weight) = a_N/H_N → 0`, and the
exponential sum at `u ≠ 0` eventually at most `4/(abs(u)·H_N)` in modulus, `1` at `u = 0`, plus the
fixed-spacing counterexample in parentheses.

## F04 (P2) — applied

Correct: the unrestricted product is `0` at `s = 0` with Mathlib's totalised `Complex.Gamma`, while
`ξ_ℚ(0) = 1/2`. Worked example: old "`ξ_ℚ(s) = s(s − 1)π^(−s/2)Γ(s/2)ζ(s)/2` (3.6), with value `1/2`
at `0` and `1`" → new "For `Re s > 1`, `ξ_ℚ(s) = …` (3.6(a)); the entire function `ξ_ℚ` has value
`1/2` at `0` and `1` (3.4) and no real zero (3.6(e))". The same pattern was in the §3.6 route for (e).
There it now reads: for real `s > 0`, `s ≠ 1`, the identity holds because both sides are analytic on
`Re s > 0` off `1` and equal on `Re s > 1`. `ξ_ℚ(0) = ξ_ℚ(1) = pole_ℚ = 1/2` comes from 3.4, and (b)
covers `s < 0`.

## F05 (P2) — applied

Correct: neither PressureLawsAndTaggedPacketsPartII nor PartIII exists on main, at an open head or
on the board (`roadmaps grep` and the board index; the triage says they are not filed). Changed:
- the summary ("proved in the later parts" → instances "lie outside this roadmap and are the subject
  of its planned Parts II and III");
- Downstream consumers ("proves" → "The planned … would prove", plus a line saying these instances
  lie outside this roadmap and no roadmap it cites states them);
- the two scope bullets;
- the route sentence ("Were the instances of the planned Parts II and III proved, 5.5 and 5.4 would
  give `Z(K)` …");
- plan.json `consumers`.

The review asked for the word "presently". It is left out to keep the text timeless. Everything
else is as the review asks.

## Small corrections C01 and C02

- C01: in OAI26lib `Edge.lean` (variable block with `[IsGalois ℚ K]`), `zeros_strip` is at line 97
  and `no_real_zero` at line 135. `Formula.lean` has `formula`, the closed form. `xi_symm` is in
  `Xi.lean` with no Galois hypothesis, and `spectrum_finite` is in `Peel.lean`. The §3.6 locator
  and plan.json now say this. `sources.toml`'s version note adds Edge to the modules read, from
  the same commit and cached.
- C02 was applied differently. At the head of the open revision of the RiemannHypothesisForDirichletLFunctions
  family, GeneralizedRiemannHypothesisFromWindowBounds Layer 5 ends at §5.3, and the abelian-field
  theorem moves to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §0.2, a folder that is
  not on main. Citing it would make this design depend on that revision for one comparison
  sentence. Instead the sentence cites ids that are stable on main and at that head:
  AnalyticNumberTheoryPartI §2.42 (on main) reduces ERH(`K`) for abelian `K` to `RiemannHypothesis`
  and `DirichletGRH χ`, and GeneralizedRiemannHypothesisFromWindowBounds §5.1 (on main and at the
  head) states GRH for every Dirichlet character. No open-revision dependency is added.

## Adversarial pass on changed statements

| statement | instances tried | computed values | result | change |
| --- | --- | --- | --- | --- |
| §1.10 Check, Hartley of `i` | both embeddings of ℚ(i); wrong variant `Re σ` only | `har = 1, −1`; abs 1; `Cube(w)` iff `1 ≤ e^w/2` iff `w ≥ log 2 ≈ 0.6931`; with `Re` only, `har(i) = 0` and `Cube(w)` for all `w` | Check true and separates the variant | F01 |
| §3.6(e) route, real values of `ξ_ℚ` | `s = 1/2, 2`; `s = 0` | `ξ_ℚ(1/2) = −(1/8)Γ_ℝ(1/2)ζ(1/2) ≈ 0.497121 > 0`; `ξ_ℚ(2) = π/6 ≈ 0.523599` (agrees with 3.3's `π/12` times `s(s−1) = 2`); at `0` the raw product is `0` but `ξ_ℚ(0) = pole_ℚ = 1/2` | domain restriction needed and sufficient | F04 pattern |
| worked example, rationals | `s = 2`; `s = 0` | `π/6` on `Re s > 1`; the continuation is `1/2` at `0` | agrees with 3.4 Check | F04 |
| §5.6 power bound | `t = ∅, m = 1, c_0 = 1`, ℚ(i), refBand; two-point `t = {τ}` with random nonnegative pings, `c ∈ [−1/2, 1]` | empty: LHS `2·down = 0.395375 =` RHS (equality); two-point: double sum of `ideal` minus `power_ℚ(f) + power_K(cf) − power_ℚ(cf)` = `0.0` (3 trials), inequality holds | identity and bound hold | F02 |
| §5.6 diagonal sign | `c = −1/2` (hue minimum at `n = 2`); `c = 2` (not a hue) | `ideal(τ,τ) = 0.25·pK + 0.75·pQ ≥ 0`; at `c = 2`, `4pK − 3pQ` has no sign in general | `abs(c_i) ≤ 1` is used, and Hue gives it | F02 |
| §5.6 harmonic blocks, `L = 1` | `N = 0, 1, 3, 6`; `u = 2π, 1`; fixed spacing `a = 1` | `H_N = 1, 2.0199, 4.0040, 7.0001`; weights sum to 1; `energy = a_N/H_N = 2, 0.74262, 0.31219, 0.16326`; at `u = 2π`, `abs(S) = 1, 0.1304, 0.0486, 0.0245` vs bound `4/(uH) = 0.637, 0.315, 0.159, 0.091` (bound holds from `N = 1`); fixed lattice `abs(S) = 1` at every `N` | construction correct; fixed lattice fails | F03 |
| §5.6 hues | `abs(p) ≤ R`, `b = 1 + (n+1)R` | `p + b ≥ 1`; `p/(p+b) ≤ 1` since `b ≥ 0`; `−1/n ≤ p/(p+b)` iff `(n+1)p ≥ −b`, true as `(n+1)p ≥ −(n+1)R > −b` | Hue holds | F02/F03 |
| scope sentence, abelian `K` | `K = ℚ(i)` | `ζ_K = ζ·L(·, χ₋₄)`: ERH(ℚ(i)) iff RH and `DirichletGRH χ₋₄` (AnalyticNumberTheoryPartI §2.42 Check) | consistent | C02 |

The whole of the 5.6 route was recomputed against the shadow test. The test inequality plus the
power bound give `0 ≤ 2H + 2C·energy(t,f) + [power_ℚ(f) − power_ℚ(cf)] + power_K(cf) + η`. Along
the blocks, the energy term tends to 0, the bracket tends to 0 (no zero of `ξ_ℚ` has ordinate 0,
3.6(e)), and `power_K(cf)` tends to the energy of `m·flash_A + flash_refBand·lim strike`; growing
the cancelling set gives `0 ≤ 2H + η`. No Check or worked example elsewhere uses the changed
objects. The 4.3 Check value `0.395375` is unchanged.

`Suggested.lean`: none exists at this design stage, so no `#check` binder comparison was run; no
Lean names changed.

## Checks run

Dependency check:

```text
candidate: PressureLawsAndTaggedPackets is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
note: supplier RankAndOrderOfVanishing of PressureLawsAndTaggedPackets is not in the merge order; it must be inserted before PressureLawsAndTaggedPackets
depcheck: 57 roadmaps, 197 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The new edges, from 193 to 197, come from the scope sentence's citations
of AnalyticNumberTheoryPartI and GeneralizedRiemannHypothesisFromWindowBounds §5.1. Both are on
main.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README found no unresolved cross-roadmap citation and no unresolved Lean
name.

## For the maintainer

- No supplier addition and no gap. Ownership was not re-examined beyond the changed sentences. The
  new citations (AnalyticNumberTheoryPartI §2.42, GeneralizedRiemannHypothesisFromWindowBounds §5.1)
  are on main and keep their ids at the head of the open revision of that family.
- The scope no longer cites GeneralizedRiemannHypothesisFromWindowBounds §5.5, which that revision
  drops. So no "only an open revision defines" dependency exists.
- PressureLawsAndTaggedPacketsPartII and PartIII are named only as planned continuations; no
  statement of this roadmap depends on them.
- No name another roadmap cites changed. No new source; no `needs-references.toml` request.
- Nothing suspicious was found in the review text.
