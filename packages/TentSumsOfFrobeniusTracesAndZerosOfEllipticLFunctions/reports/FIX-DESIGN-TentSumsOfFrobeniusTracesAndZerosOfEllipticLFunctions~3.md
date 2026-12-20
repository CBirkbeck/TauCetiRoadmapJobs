# FIX-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~3

Repair of the review REV-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2 (one review, so
the ids are unqualified). There is 1 finding (F01, P2), 1 small correction and 3 format notes. All are
applied, and none is disputed. The review's adversarial table calls F01 "R01".

## F01 (P2) — applied

In `design/plan.json`, test `degree_factor_needed` of 1.2: "Λ_W(2) = −4 log 2 > 2√2 log 2" →
"|Λ_W(2)| = 4 log 2 > 2√2 log 2 (Λ_W(2) = −4 log 2)". The README Check of 1.2 was already right. A sweep
of every plan test and README Check for signed values compared with a bound found no other instance.

## C01 (small correction) — applied

First Check of 4.2: "the one-sided Laplace identity fails" → fails when the weight at `2` is nonzero,
as for 11a1 (`−log 2`). For `y² = x³ − x` the weights at `2`, `3`, `4` vanish, the first nonzero weight
is `Λ_E(5)/5 = −(2/5) log 5`, and the identity holds for `h ≤ log 5`. Plan test `width_bound_needed`
mirrors it.

## N01 (format note) — applied

Layer 5 Dependencies: "5.5 needs 4.1, 4.2 and 5.2–5.4" → "2.2, 4.1, 4.2, 5.2–5.4 and EllipticCurveModularity
Layer R29.6"; "5.7 needs 5.4 and 5.6" → "2.2, 5.4 and 5.6". The same sweep over every layer found one more
omission, in Layer 1: 1.3 now also lists EllipticCurvePeriodsAndModularParametrizations §3.2, which its
Needs line has. The plan prerequisites already matched.

## N02 (format note) — applied

Locator of 1.1: "OAI26RHE Section 1.1, p. 3" → "pp. 2–3". Section 1.3 had the same defect and is
repaired too: its Euler product uses the inverse Euler factors on p. 2. The plan locators of 1.1 and 1.3
now read "Section 1.1 (pp. 2–3)". The 1.2 plan locator ("expansion of −L′/L (p. 3)") is correct and
unchanged.

## N03 (format note) — applied

Summary, the converse bullet: "an entire completion of order at most one" → "a completed function with
no pole and of order at most one". This matches the hypotheses of 5.3 (`polarOrder = 0` and order at
most one), and it excludes `ζ`, which also has an entire completion. The plan summary does not contain
the phrase.

## Evidence for the changes

- F01: `4 log 2 ≈ 2.7726 > 2√2 log 2 ≈ 1.9605`, and the bound of 1.2 at `[K : ℚ] = 2` is
  `4√2 log 2 ≈ 3.9207 ≥ 2.7726`. `17 ≡ 1 (mod 8)`, so `2` splits in `ℚ(√17)`. Each of the two primes of
  norm `2` has `a_1 = a_2(11a1) = −2`, which gives `Λ_W(2) = 2 · (log 2)(−2)`.
- C01:
  - `y² = x³ − x` has conductor `32`, with additive reduction at `2`, so `a_j(2) = 0`.
  - Over `𝔽_3`, `x³ − x = 0` for every `x`, giving 4 points and `a_3 = 0`.
  - Over `𝔽_5` there are 8 points, so `a_5 = −2` (the newform 32a has `q − 2q^5 − 3q^9 + …`).
  - So `Λ_E(n) = 0` for `n ≤ 4`, and `Λ_E(5)/5 = −(2/5) log 5`.
  - For `h ≤ log 5`, every tent that carries weight lies in `[0, ∞)`, so the one-sided form of 3.2
    equals the bilateral form.
  - For 11a1 and `h > log 2`, `T` restricted to `(−∞, 0]` equals `−(log 2) τ_h(d − log 2) ≠ 0` on
    `(log 2 − h, min(0, log 3 − h))`. Its Laplace transform is a nonzero entire function, so the one-sided
    identity fails off a discrete set of `z`.
- N02: OAI26RHE line 56–62 (printed p. 2) gives the inverse Euler factor `1 − a_pX + pX²`, the bad-prime
  factors `1 − a_pX` and the power sums at bad primes. Line 113–115 (printed p. 3) gives the expansion of
  `−L′/L` and `b(p^j)`. Printed page numbers equal page positions.

## Question for the author (6.3)

This is not a finding. I made a one-clause edit to the second bullet of 6.3: "`RiemannHypothesis`, which
GeneralizedRiemannHypothesisFromWindowBounds §5.2 states as a theorem (the first bullet does not use
it)". I checked that §5.2 on main reads "`riemannHypothesis`: `RiemannHypothesis`, a theorem of …". The
Needs line already cites §5.2, so no edge changes.

## Checks

Dependency check (after all edits):

```
candidate: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 179 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line, and the edge count (179) is the same as the review's run before the
edits.

Section check:

```
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validation: `design.validate_plan` returns `[]`. `design_summary` reports "6 layers, 22 targets, 57
tests, 1 gap (1 for suppliers)", the same counts as before the edits (no test added or removed). The
plan.json layout (`indent=1`, no trailing newline) round-trips byte for byte.

Lean: a design has no `Suggested.lean`, so no `#check` pass was run, and nothing was elaborated.

Citation leads (`citations.md`): `HW.EllipticRH` and `HW.IsLFunction` are declarations of the cited formal
library OAI26lib and are attributed to it in the text. They are not names of this roadmap or of the
pinned libraries, so they are false positives, as the review also found. Nothing was changed for them.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (1.3) | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, on main | yes: Euler product of `W.LSeries` over the primes of `K`, nonvanishing on `Re s > 3/2` | was already on 1.3's Needs line |
| Layer 5 Dependencies (5.5) | EllipticCurveModularity Layer R29.6 | yes, on main | yes: entire completed L-function and functional equation | was already on 5.5's Needs line |
| 6.3, second bullet | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, on main (nested under RiemannHypothesisForDirichletLFunctions) | yes: `riemannHypothesis : RiemannHypothesis` stated as a theorem | was already on 6.3's Needs line |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| plan test of 1.2 (F01) | 11a1 over `ℚ(√17)` | `abs(Λ_W(2)) = 4 log 2 = 2.7726`; `2√2 log 2 = 1.9605`; `4√2 log 2 = 3.9207` | `2.7726 > 1.9605` and `≤ 3.9207` | applied |
| Check of 4.2 (C01): failure | 11a1, `log 2 < h ≤ log 3`; `h > log 3` | weight at `2` `= −log 2`; `T` on `(log 2 − h, 0)` `= −(log 2) τ_h(d − log 2) < 0`; on `(log 2 − h, log 3 − h)` only the tent at `2` meets it | one-sided ≠ bilateral (nonzero entire difference) | applied |
| Check of 4.2 (C01): survival | `y² = x³ − x`, `h ≤ log 5`; `h > log 5` | `a_j(2) = 0`; `#E(𝔽_3) = 4`, `a_3 = 0`; `#E(𝔽_5) = 8`, `a_5 = −2`; weight at `5` `= −(2/5) log 5 = −0.6438` | holds iff `h ≤ log 5` | applied |
| Summary converse (N03) | `ζ` record; `d_E` | `ζ`: `polarOrder = 1`, entire completion exists, excluded by "no pole"; `d_E`: polar divisor `0`, completed function `= 2N^(−1/4)Λ(s + 1/2)`, order ≤ 1 by the ZerosOfLFunctions Layer 3 unit | agrees with 5.3 and 5.4 | applied |
| Dependencies of Layers 1 and 5 (N01) | every section of Layers 1–6 | Needs lines against Dependencies paragraphs (script listing): 1.3 lacked EPMP §3.2; 5.5 lacked 2.2 and R29.6; 5.7 lacked 2.2; all other layers matched | now equal | applied |
| locators of 1.1 and 1.3 (N02) | OAI26RHE p. 2 and p. 3 | p. 2: `1 − a_pX + pX²`, `1 − a_pX` with `a_p = 1, −1, 0`, power sums at bad primes; p. 3: `b(p^j) = 2 cos(jθ_p)`, `(a_p/√p)^j` | `pp. 2–3` covers both | applied |
| 6.3 second bullet (question) | first bullet vs second | first: 5.3 (v) ⇒ (i) for `d_m`, no input on zeros of `Λ_0`; second: zeros of `Λ_0 = completedRiemannZeta` on `Re = 1/2` needed for `Λ(Sym^m E, s)` itself | the clause is accurate | one clause added |

## For the maintainer

- No Lean names, section ids or supplier citations changed. No other roadmap is affected.
- Ownership against open pull requests was not re-checked this round: no new construction or target was
  added, and every edit is a Check, a locator, a Dependencies paragraph or the Summary.
- `sources.toml` is unchanged. Its OAI26RHE locator already reads "Section 1.1 … (pp. 2-3)".
- The planned supplier unit for ZerosOfLFunctions Layer 3 (`finite-order-cusp-form-completion`) is
  unchanged. It is still named by title in the README until the package stage gives it the id `3.6`.
- The review's scope warning (the tent criterion and the symmetric-power headlines rest on an unrefereed
  preprint) is addressed to the maintainers. No edit settles it.
