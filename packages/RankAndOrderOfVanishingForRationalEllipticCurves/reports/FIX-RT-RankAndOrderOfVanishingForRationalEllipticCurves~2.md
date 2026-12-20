# FIX-RT-RankAndOrderOfVanishingForRationalEllipticCurves~2

Both red-team passes of round 2 accepted the package. They raise no finding (no P1 or P2). Pass a has three
small corrections and one format note; pass b has two small corrections and one format note. None overlap.
I checked each one and applied all seven; none is disputed. The `## For the human reviewers` sections list
no finding, and I changed nothing because of them.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2a/C01 (small correction) — applied

In 2.1 *Coefficients*, "so `a_(p^(k+2)) = a_p a_(p^(k+1)) − p a_(p^k)` at good `p` and `a_(p^k) = a_p^k`
at bad `p`" → "so the prime-power recurrences of EllipticCurveModularity Layer R29.4 (*The bad factors and
all Dirichlet coefficients*) hold in this form". That unit states both recurrences after
`IsNewformOf.coeff_eq`. The 2.1 *Needs:* line already cites it.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2a/C02 (small correction) — applied

In Scope and ownership, "…beyond the equivalence of 5.2, is outside this roadmap and is stated in no
roadmap" → "…is outside this roadmap". The board's package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions
plans this subject (its target, items 3–7). It is not in the merge order, so it is not cited.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2a/C03 (small correction) — applied

The docstring of `isModularInCoefficientForm` was "…modular in coefficient form, with `N` the level of its
attached newform and `t_q` the newform's `q`-th coefficient". It is now "…modular in coefficient form. The
proof takes for `N` the level of the attached newform and for `t_q` its `q`-th coefficient". README 3.2
already words it as a route ("Take `N = M`").

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2a/N01 (format note) — applied

Added to 5.3: "The formal library states the zero-free clause as the Riemann hypothesis for the completed
function; here it is `ZF(E)` in the form of 5.1, equivalent to the library's by 5.2". The Summary now adds
"and with the zero-free clause of the first in an equivalent form". Witness: OAI26lib
`RankCircuits/Arithmetic.lean` line 76, `HW.EllipticRH`.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2b/C01 (small correction) — applied

Deleted `shortModel` from `Suggested.lean`. `ShortModelJointStatement` now uses
`WeierstrassCurve.shortCurve (A : ℚ) (B : ℚ)` twice, imported from `TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass`.
README changes: Conventions *Short models* names it, and *Formal statements* drops "the short models". The
5.4 Lean line and the 5.4/6.2 *Needs:* lines were updated, as were the Scope list and `### From Tau Ceti`
(`shortCurve`, `shortCurve_a₄_a₆`, `smul_shortCurve`).

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2b/C02 (small correction) — applied

In the 6.2 route, "where `D` is a common denominator" → "where `D` is a positive integer with `D⁴a₄` and
`D⁶a₆` integers (a common denominator of `a₄` and `a₆` is one)". The route now cites `shortCurve_a₄_a₆`
and `smul_shortCurve`. The Check (`D = 2`) now instantiates the route: `2⁴/16 = 1`, `2⁶/64 = 1`.

## RT-RankAndOrderOfVanishingForRationalEllipticCurves~2b/N01 (format note) — applied

In Scope and ownership, "No roadmap on main or in an open pull request states these." → "No other roadmap
states these."

## Evidence checked before applying

- a/C01: EllipticCurveModularity README on main, unit *The bad factors and all Dirichlet coefficients*,
  states for a good prime `a_(ℓ^(t+1)) = a_ℓ a_(ℓ^t) − ℓ a_(ℓ^(t−1))` and for a bad prime `a_(ℓ^t) = a_ℓ^t`,
  after `IsNewformOf.coeff_eq`.
- b/C01: pinned Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean` defines
  `WeierstrassCurve.shortCurve` over any `Zero R` with `a₁ = a₂ = a₃ = 0`, `a₄ = A`, `a₆ = B`. That is the
  body of the deleted `shortModel`, so the substitution is `rfl` and no statement changes. A scratch
  `#check` at the pin gives:
  `smul_shortCurve : ⟨u, 0, 0, 0⟩ • shortCurve A B = shortCurve (u⁻¹ ^ 4 * A) (u⁻¹ ^ 6 * B)` for `u : Rˣ`,
  and `shortCurve_a₄_a₆ : shortCurve W.a₄ W.a₆ = W` for `[W.IsShortNF]`.
- a/C02: `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/target.md` scope: "the
  location of the zeros of the completed L-function" and "tent-weighted sums" over prime powers of
  Frobenius traces. It is not in `ORDER.txt`.

## Checks run

- Elaboration: `lake env lean packages/RankAndOrderOfVanishingForRationalEllipticCurves/Suggested.lean`,
  run from the content checkout. No error; seven `declaration uses 'sorry'` warnings, one for each of the
  seven theorems. The new import's object file was already built.
- `#check @name` for all 23 declarations, in one scratch copy of the file. Each elaborated type equals the
  one recorded in `signatures.md` for this head. `shortModel` is gone, and `ShortModelJointStatement : Prop`
  is unchanged as a type; its body was changed only by the definitional substitution above. No section
  binder can be lost, because the file has no `variable` line.
- Dependency check:

      depcheck: 53 roadmaps, 180 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The head before my edits gives the same `53 roadmaps, 180 edges` on
  this checkout. So the change from the `52 roadmaps, 177 edges` quoted in the reviews comes from the
  checkout, not from this round.
- Sections check:

      sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: no cross-roadmap citation or Lean name found nowhere. On this host it
  checks only names under TauCetiRoadmap, so I checked the three new Tau Ceti names with `#check` (above).
- Package gate, run on a scratch copy of README, `Suggested.lean` and `metadata.toml`: every counter is 0,
  `OK`.
- No gate failures were listed in the brief. `additions.json`, `design/plan.json`, `metadata.toml` and
  `sources.toml` are unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.2 route, `u = 1/D` | `y² = x³ + x/16 + 1/64`, `D = 2`; same, `D = 64`; integral `a₄, a₆`, `D = 1` | `smul_shortCurve` with `u⁻¹ = D`: `(16·1/16, 64·1/64) = (1, 1)`; `(2²⁴/2⁴, 2³⁶/2⁶) = (2²⁰, 2³⁰)`; identity change | every positive `D` with `D⁴a₄, D⁶a₆ ∈ ℤ` works; a common denominator is one such `D` | route reworded (b/C02) |
| 6.2 discriminant | `W_(1,1)` from the Check | `Δ = −16(4 + 27) = −496 ≠ 0`; `Δ(u • E) = u⁻¹² Δ(E) = D¹² Δ(E)` | `4A³ + 27B² ≠ 0` exactly when `E` is elliptic | none |
| 6.2 Check, `u = 2` | same curve | `a₄ ↦ 2⁻⁴/16 = 1/256` | not integral, as the Check says | none |
| `ShortModelJointStatement` with `shortCurve` | 37a1 ↦ `(−16, 16)` | `4(−16)³ + 27·16² = −16384 + 6912 = −9472 ≠ 0`; `(0, 4)`: `16 = 0 − 0 + 16` | same proposition (`rfl` substitution) | `shortModel` deleted (b/C01) |
| 2.1 *Coefficients* | 11a1 at `2` (good), at `11` (split) | `1/(1 + 2T + 2T²) = 1 − 2T + 2T² + 0T³ − 4T⁴`, so `a₄ = (−2)² − 2 = 2`; `1/(1 − T)` gives `a₁₂₁ = 1 = a₁₁²` | the inverse-series form gives both recurrences of R29.4 | wording only (a/C01) |
| 5.3, library's form | completion `(L₀, Λ₀)` from R29.6; an L-function `L` | `ZF ⇒` zeros of `Λ` lie on `Re s = 1` (by `Γ ≠ 0` on `Re s > 0` and reflection); conversely, `EllipticRH` gives `L₀ ≠ 0` on `Re s > 1`, and `L = L₀` (2.2) | equivalent given the completed function, as 5.2 states | sentence added (a/N01) |
| Summary, "equivalent form" | the second joint statement | `LowerShort` has the same conclusion with no hypothesis; only the first statement's clause changes form | true | clause added (a/N01) |
| `isModularInCoefficientForm` docstring | 11a1 | a witness `N = 11`, `t₂ = −2` comes from the newform; the predicate itself names none | docstring now matches the statement | a/C03 |
| Scope, "No other roadmap states these" | roadmaps on main; open heads; board packages | the resolver finds no other owner. TentSums is a board package (not a roadmap), later and unordered | true | b/N01 |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes, main | yes | both prime-power recurrences, after `IsNewformOf.coeff_eq`; already on the 2.1 *Needs:* line |

No other cross-roadmap citation was added or changed. The new Tau Ceti citations are
`WeierstrassCurve.shortCurve`, `WeierstrassCurve.shortCurve_a₄_a₆` and `WeierstrassCurve.smul_shortCurve`.
They are library declarations at the pin, not supplier sections.

## For the maintainer

- Renamed or removed declaration: `TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves.shortModel`
  is gone. Its uses now go to Tau Ceti's `WeierstrassCurve.shortCurve`. No other roadmap cites the old name:
  it occurs only in this package's earlier reports.
- `Suggested.lean` gains the import `TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass`. Its object
  file is built at the pin.
- Ownership against open pull requests: the citation resolver checked the heads of the 408 open roadmap
  pull requests. For the short-curve object I used the pinned Tau Ceti, so this round owns no new object.
- No supplier addition was written or changed. `additions.json` still records 2.1 and 4.1 as sections of
  this roadmap.
