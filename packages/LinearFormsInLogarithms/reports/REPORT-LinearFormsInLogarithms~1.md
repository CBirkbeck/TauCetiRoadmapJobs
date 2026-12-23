Triage (claude) of REPORT-LinearFormsInLogarithms~1 at 409b285
Verdict: rejected

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/LinearFormsInLogarithms/README.md`, Layer 5, items
5.1–5.6 are the steps of the proof of 5.7; the Conventions and the head of Layer 5 say that they are
"stated without Lean names" because they serve only that proof, and `Suggested.lean` pins none of
them (only 5.7, `SchneiderLang.exists_transcendental_of_linearIndependent`). The anchor is the
statement of 5.6: for the fixed data there are parameters satisfying conditions (1)–(4) *of the
README's own 5.5*, with explicit values indexed by a large integer `q`. Condition (4) of 5.5 is
written against the README's own 1.6 (`norm_le_of_mvTaylorCoeff_eq_zero`, the `5 · 3ⁿ` form for
`5 r ≤ R`). The anchor names no Lean declaration, and the README text of the roadmap is identical
at `73c82ecef7e1` and at main (only `STATUS.md` and `PROGRESS.md` differ).

**What the report claims.** Not that 5.5 or 5.6 is false, but that Tau Ceti proved 5.7 through a
different decomposition (Waldschmidt's conditions (4.15), (4.17), (4.18) and a comparison condition
with the `18ⁿ` constant), so that the README's 5.6 does not feed the landed form of 5.5.

**Checked myself: the README's 5.5–5.7 are consistent as written.**

- *5.5 from 1.6.* With `G = F_p ∘ Yl`, the grid `{0, …, S₁ − 1}ⁿ` has exactly `S₁` points per
  coordinate; take inner radius `r' = S₁ + 2 ‖Yl⁻¹‖` and outer radius `R' = 5 · 3ⁿ E (M) r'`
  (`E ≥ 1`, so `5 r' ≤ R'`). 1.6 with `m = ⌊M / n⌋` gives the factor
  `n (5 · 3ⁿ r' / R') ^ (m S₁) = n E (M) ^ (−⌊M / n⌋ S₁)`; the polydisc of radius `1` about `s · y`
  maps under `Yl⁻¹` into radius `S₁ + ‖Yl⁻¹‖ ≤ r'`, so 1.4 transfers the bound to the Taylor
  coefficient; and `‖Yl z‖ ≤ A_y ‖z‖` gives the sup `Γ (ρ_M)` with exactly the README's `ρ_M`.
  This is condition (4), so 5.5 is the statement that 1.6, 1.4 and 5.3 yield.
- *5.6: the stated parameters satisfy (1)–(4) for large `q`.* With `T = qⁿ`, `U = c₃ q^d log q`,
  `N = U / (4D)`, `S₀ = ⌊q^d / K₁⌋`, `R = q r`, `E (M) = M ^ (1 / d)`:
  - (1): `L ≥ q^(nd)`, `log (R / r) = log q`, `log ∑ M_λ = O (q^(n+1)) = O (q^d)` since `n < d`, so
    `W ≤ (2 + 1 / (4D)) c₃ q^d log q (1 + o (1))`, and the count `(2W)^(n+1) ≤ L N (log q)ⁿ` reduces
    to `4.5^(n+1) c₃ⁿ < 1 / (4D)`, i.e. `4.5^(n+1) < (4D)^(n−1) 6^(n(n+1))`, true for `n ≥ 1`
    (`20.25 < 36` at `n = 1`); `12 n² ≤ W` and `e ≤ q ≤ exp (W / 6)` hold for large `q`.
  - (2): `r = S₁ A_y + 3`.
  - (3): for `M ≤ n S₀`, `log Λ (M) ≤ (n d + (D − 1) n²) q^d log q / K₁ + (D − 1) N + O (q^d)`
    `≤ (c₃ / 8 + c₃ / 4) q^d log q + O (q^d) < U`, by `K₁ ≥ 8 (n d + D n²) / c₃`; the `T`-terms are
    `O (qⁿ log q)`, of lower order because `n < d`.
  - (4): for `M ≥ S₀`, `log q ≤ (log M + log K₁) / d` and `U ≤ c₃ K₁ (M + 1) log q`, so
    `log Λ (M) + log Γ (ρ_M) ≤ (1 + D n / d + c₃ K₁ / d) M log M (1 + o (1))`, the term
    `T A ρ_M = O (qⁿ M^(1/d)) = O (M)` since `M^(1 − 1/d) ≥ c q^(d−1) ≥ c qⁿ`; the gain is
    `⌊M / n⌋ S₁ (log M) / d ≥ M S₁ log M / (2 n d)` and `S₁ > 2 n d (2 + D n / d + c₃ K₁ / d)`.
  - The README's numerical check (`c₃ = 1 / 144`, `K₁ = 3457`, `S₁ = 60` for
    `n = d₀ = d₁ = D = 1`) recomputes correctly.
  The case `n = 0` is vacuous in 5.7 (no `ℚ`-independent family in `ℂ⁰` with `d₁ ≥ 1`).
- Hence 5.7 does follow from the README's 5.5 and 5.6 as written; the report's sentence "5.7 cannot
  be derived from 5.5 and 5.6 as written" is true only with the landed lemma substituted for the
  README's 5.5.
- 1.6 in the `5 · 3ⁿ` form is an open target of Layer 1, not a refuted one. The report does not
  dispute it; for `n = 1` it follows from the Blaschke-product bound
  `(2 r R / (R² − r²))^(mS) ≤ (25 r / (12 R))^(mS)`. I did not re-derive the general constant.

**Taken from the reporter and read as data** (Tau Ceti at merge commit `8258ea1`, files
`TauCeti/NumberTheory/Transcendental/SchneiderLang/Extrapolation.lean` and `Parameters.lean`; these
are newer than the pin, which has only `SchneiderLang/Auxiliary.lean`): the description of the
landed code is accurate. `TauCeti.SchneiderLang.exists_forall_false_auxiliaryExponent` takes
Waldschmidt-style hypotheses (`c₂ … c₈`, `E ≥ e`, `L ≥ 6^(2n+2) n^(2n) c₁`, three inequalities, and
a comparison condition with radius `18ⁿ E' (S₁ + B) ∑ⱼ ‖yⱼ‖`), and
`TauCeti.SchneiderLang.exists_parameters` (`0 < n < d₀ + d₁`, `c₁ > 0`, `X ≥ 0`) produces
parameters meeting exactly those hypotheses. So Tau Ceti proved 5.7 by a different, equally valid
split of the unnamed steps, on the `18ⁿ` form of the Schwarz lemma instead of target 1.6.

**Why this is not an error of the roadmap.** The anchor is true as written, cites only the README's
own 5.5, and carries no Lean name that could be stale. Which constants the internal steps 5.5–5.6
use (the `5 · 3ⁿ` form with `q`-indexed values, or Waldschmidt's `18ⁿ` form) is a choice the
roadmap may make; the only pinned statement of the layer, 5.7, is the one that landed. The
divergence is already recorded where it belongs: `TauCetiRoadmap/LinearFormsInLogarithms/STATUS.md`
marks Layer 5 done and Layer 1 partial ("only the entire-function `18ⁿ` form is proved, and nothing
downstream needs more"), and `PROGRESS.md` names `exists_parameters` as the landed choice of
parameters. Nothing in the README needs restating for a later layer: Layers 6 and 7 consume 5.7
only.

No suspicious instructions were found in the report, the linked commit or the files read.
