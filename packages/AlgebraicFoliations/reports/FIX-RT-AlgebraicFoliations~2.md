# FIX-RT-AlgebraicFoliations~2: repair round on red-team round 2 (passes a and b)

Pass a (needs changes) raised one finding (F01, P2), two small corrections (C01, C02) and two format
notes (N01, N02). Pass b (accepted) raised no finding, three small corrections (C01–C03) and one format
note (N01). No two items overlap. The finding and every correction and note are applied. Each has its
own section below.

## RT-AlgebraicFoliations~2a/F01 (P2) — applied

3.1, third Check: Brown–Kuan's Example 3 as witness → `O = k⟦y⟧`, char `k = p`, `x = y^p`, Taylor
`τ(f) = f(y + t)`: `δ_p(x) = 1`, the other `δ_i(x) = 0`, and no splitting (`O_1 ≅ O/xO = k[y]/(y^p)` is
not reduced). Example 3 is cited only for the question; its ring is `O_1⟦x⟧`, `O_1 = 𝔽_2[u]/(u²)`.

Verified in brownKuan1972 lines 573–591 (printed page 414). The ring is the completion of
`𝔽_2[X, Y]/(X² + Y²)` at `(x, y)`, which is `𝔽_2⟦X, U⟧/(U²) = (𝔽_2[U]/(U²))⟦X⟧` with `U = X + Y`. The
source's step "`a_0² = 0` and `(1 + a_1)² = 0` give `a_0 = 0`, `a_1 = 1`" needs `O_1` reduced, but here
`a_0 = u` and `a_1 = 1` (`y = u + x`, `y² = x²`). No other place in the package cites Example 3: the
`sources.toml` locator ("Examples 2 and 3") still holds, because the work is still cited there.

## RT-AlgebraicFoliations~2a/C01 (small correction) — applied

8.4: "dominant rational map of integral schemes of finite type over `k`" → "of integral schemes
separated and of finite type over `k` (varieties)". This matches DynamicalDegreesOfRationalMaps §1.1,
whose Conventions take varieties separated, and Layer 11. Supplier contract: "of a dominant rational
map" → "of varieties (integral, separated and of finite type)".

Its only consumer, 11.1, takes the transform along a proper birational `p : X̃ → X` with `X`
separated, so `X̃` is separated too. Mathlib's `Scheme.RationalMap` needs no separatedness, but I chose
the narrower statement so that the import covers exactly what 8.4 uses.

## RT-AlgebraicFoliations~2a/C02 (small correction) — applied

10.2, first item: the sentence comparing the dual of `Ω¹_X(log D)` with LogCalabiYauPairs §7.8 "by this
item and … 10.3" is deleted there. It now stands at the end of 10.3, after the identification it uses,
marked as a remark no target uses. The LogCalabiYauPairs contract now says §7.8 is cited only there.

I checked §7.8 at the open head of LogCalabiYauPairs. It sets "`T_Y(−log D)` the dual of
`Ω¹_Y(log D)`" for cycle pairs over an algebraically closed field of characteristic zero, so the
remark sits in characteristic zero, as 10.3 does.

## RT-AlgebraicFoliations~2a/N01 (format note) — applied

4.1: "For `n = 1` this is FormalLaurentPuiseux §1.6" → "For `n = 1` and `k` a field this is
FormalLaurentPuiseux §1.6". That roadmap's Conventions (item 1) take `K` a field, and its §1.6 states
`δ f = f′·δ(t)` for `K[[t]]`.

## RT-AlgebraicFoliations~2a/N02 (format note) — applied

2.2, third Check: "`A = V⟦t⟧` and `D = d/dt` preserve `A`" → "for a valuation ring `V` of rank two
containing `ℚ` and `A = V⟦t⟧`, `D = d/dt` maps `A` into itself". Checked against seidenberg1966
lines 221–227 (printed page 172).

## RT-AlgebraicFoliations~2b/C01 (small correction) — applied

Module docstring of `Suggested.lean`: "neither library has quasi-coherent submodules … with their
saturation" → Mathlib has `SheafOfModules.Submodule` and `SheafOfModules.IsQuasicoherent`. What
neither library has is the saturation, the bracket on sections of the tangent sheaf, and the
identification of its generic stalk with `Der_k(K)`. 6.1 *Needs*: "Tau Ceti `SheafOfModules` API" →
those Mathlib carriers plus `TauCeti.SheafOfModules.Submodule.homOfLE`.

I checked these at the pins:

- `Mathlib/Algebra/Category/ModuleCat/Sheaf/Submodule.lean` has `structure Submodule` (local
  membership), `toSheafOfModules` and the `CompleteLattice` instance.
- `Mathlib/Algebra/Category/ModuleCat/Sheaf/Quasicoherent.lean:247` has `class IsQuasicoherent`.
- `TauCeti/Algebra/Category/ModuleCat/Sheaf/Submodule.lean:154` has `homOfLE`.
- Neither library has a bracket or a dual generic stalk under `TauCeti/AlgebraicGeometry/Modules/Differentials/`.
- `relativeDifferentialsGenericStalkEquiv` is for `Ω` itself.

The Layer 6 Dependencies line and both supplier contracts (From Mathlib, From Tau Ceti) name the new
carriers too.

## RT-AlgebraicFoliations~2b/C02 (small correction) — applied

10.2, third Check, and the docstring of `free_logDerivations_iff`: "free on `d/dx` with determinant
`1`, not a unit times `h`: the criterion needs `k` perfect" → the equivalence holds over `𝔽_p(s)`,
because `h·d/dx` is logarithmic of determinant `h`. But `h·d/dx` spans only `h·logDerivations h`, so the
basis statement (C03) needs `k` perfect.

Recomputed: in `k[x]_{(h)}`, `h = x^p − s`, `d/dx(h) = 0`, so `logDerivations h = O·d/dx`. Both sides of
the equivalence are true. `Submodule.span O {h·d/dx} = h·O·d/dx ≠ O·d/dx`, so with C03 the hypothesis
`[PerfectField k]` is now shown to be needed by the statement as written. The third Check of 10.1 (the
determinant `1 ∉ (h)` against the last item of 10.1) is right and unchanged.

## RT-AlgebraicFoliations~2b/C03 (small correction) — applied

`free_logDerivations_iff`: `Free ↔ ∃ v, …` → `(Free ↔ ∃ v, …) ∧` for every logarithmic `v` with
determinant associated to `h`, `Submodule.span O (Set.range v) = logDerivations h`. The docstring and
10.2 now say such `v` form a basis (linearly independent, the determinant being nonzero in the domain
`O`).

The README route (Cramer's rule with `Δ_i ∈ (h)` from the last item of 10.1) already proves the new
conjunct, and the cusp Check ("so they are a basis") uses it. The name is kept: no other roadmap or
package cites it.

## RT-AlgebraicFoliations~2b/N01 (format note) — applied

5.2: "the two commute by the first item" → "the two commute by the first item, `N` being a convergent
sum of fields resonant for `μ`".

## Checks run

- **Elaboration.** `lake env lean packages/AlgebraicFoliations/Suggested.lean`, run from the content
  checkout, succeeds. The only output is the 9 `declaration uses sorry` warnings, on the 9 theorems. The
  one Tau Ceti import, `TauCeti.RingTheory.FittingIdeal.Basic`, has its object file at the pin, so no
  build was needed.
- **Signatures.** I put `#check @name` for all 12 declarations into one scratch copy of the file and
  elaborated it once. Only `free_logDerivations_iff` changed. Its elaborated type carries
  `[Field k] [PerfectField k] [IsLocalRing O] [Algebra.EssFiniteType k O] [Algebra.FormallySmooth k O]`,
  `b`, `h ≠ 0` and `(Ideal.span {h}).IsRadical` in its own signature, with the new second conjunct. The
  other 11 match the elaborated signatures recorded for the round's head and their README statements.
  The file has no `variable` block.
- **Dependency check** (the brief's command):

      depcheck: 49 roadmaps, 220 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The same command on the README at the round's head gives
  the same count, so this repair adds and drops no edge. The reviews quote 48/217 from their earlier
  index.
- **Full gate** on a scratch git copy of README, `Suggested.lean` and `metadata.toml` (base = the
  round's head): every count is `0`, `OK`.
- **Citations.** `roadmaps resolve` on the edited README finds no cross-roadmap citation and no Lean
  name that resolves nowhere.
- **Ownership.** The repairs add no construction. The comparison moved into 10.3 cites
  LogCalabiYauPairs §7.8 as a remark and owns nothing. The new Mathlib and Tau Ceti names are library
  declarations at the pins.

## The adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 3.1, third Check (new witness) | `p = 2`, `p = 3`; the cited Brown–Kuan ring | `(y + t)^p = y^p + t^p`: `δ_p(x) = 1`, `δ_1(x) = 0` (not a unit, so 3.1 does not apply); `O/xO = k[y]/(y^p)` has `y ≠ 0`, `y^p = 0`; Brown–Kuan: `y = u + x`, `u² = 0`, `Σ a_i²x^{2i} = x²` holds with `a_0 = u` | true; the cited example is a splitting |
| `free_logDerivations_iff`, second conjunct | `O = k` (`n = 0`); `k(t)`; `k[x, y]_{(x,y)}` with `h = xy` and `h = x`; perfect char 2 cusp; `h = x²` (not radical); imperfect `𝔽_p(s)` | `n = 0`: `span ∅ = ⊥ = Der_k(k)`; `k(t)`: `h` a unit, any basis spans; `xy`: `a y + b x ∈ (xy)` iff `x ∣ a`, `y ∣ b`, spanned by `x∂_x, y∂_y` (det `xy`); `x`: `x∂_x, ∂_y` (det `x`); char 2: `h∂_x + ∂_y, ∂_y` (det `h`) span `{a∂_x + b∂_y : h ∣ a}`; `x²` (char 0): log = `O·x d/dx`, `x² d/dx` has det `x²` and does not span, so `hrad` is needed; `𝔽_p(s)`: `h·d/dx` has det `h` and spans `h·O·d/dx`, so `PerfectField` is needed | true under the stated hypotheses; both hypotheses used |
| `free_logDerivations_iff`, equivalence (unchanged) on `𝔽_p(s)` | `h = x^p − s` | log = `O·d/dx` free; `h·d/dx` log with det `h` | both sides true; the Check no longer claims a refutation |
| 10.2 statement "then they form a basis" | cusp, char 0: `E`, `H` | det `−6h`; Cramer: `Δ_i ∈ (h)` | basis, as the Check says |
| 8.4 with "separated" | `𝔸² → 𝔸¹`; `(x, y) ⇢ [x : y]`; 11.1's `p : X̃ → X` | all separated; `X̃` proper over separated `X` | Checks and consumer unchanged |
| 10.3 remark (moved) | `D = V(xy) ⊆ 𝔸²`, char 0 | `Ω¹(log D)` free on `dx/x, dy/y`, dual basis `x∂_x, y∂_y` = stabiliser of `(xy)` | consistent with 10.1, 10.2 and LogCalabiYauPairs §§1.2, 7.8 |
| Module docstring (C01) | the pinned files above | `SheafOfModules.Submodule` present; saturation, bracket and dual generic stalk absent | the reason is narrowed; the conclusion "not statable" stands |
| 4.1 / 2.2 notes | FormalLaurentPuiseux Conventions; Seidenberg p. 172 | field `K`; `V⟦t⟧`, `V` rank 2 ⊇ `ℚ` | as written |

## For the maintainer

- `free_logDerivations_iff` keeps its name, and its statement is now a conjunction (the criterion and
  the basis clause). No other roadmap or board package cites the name.
- Pass a's question about 3.1 (whether `δ_i(x) = 0` for `i ≥ 2` is needed) is not a finding. The
  hypothesis is kept: the route uses it (`τ_δ(x) = x + t` gives `δ_l(xⁱ) = binom(i, l)x^{i−l}` and
  `τ_x(x) = 0`). Brown–Kuan's closing remark weakens it only for domains.
- Pass b's question (whether the bare equivalence fails over some imperfect field) is left open. With
  the basis clause, `[PerfectField k]` is now shown to be needed by the statement as written.
- The source error pass a records in Brown–Kuan's Example 3 (printed page 414) is stated in the 3.1
  Check as mathematics, without process wording.
- No name that other roadmaps cite changed, and no supplier gap was needed (`design/plan.json` is
  unchanged).
