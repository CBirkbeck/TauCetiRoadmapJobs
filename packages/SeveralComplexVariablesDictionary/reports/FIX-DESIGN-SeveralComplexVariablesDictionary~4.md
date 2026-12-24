# FIX-DESIGN-SeveralComplexVariablesDictionary~4

Repair of the design of `SeveralComplexVariablesDictionary` after the review
`REV-DESIGN-SeveralComplexVariablesDictionary~3` (one finding, three small corrections, one format note).
Files changed: `packages/SeveralComplexVariablesDictionary/design/README.md`,
`packages/SeveralComplexVariablesDictionary/design/plan.json`,
`packages/SeveralComplexVariablesDictionary/sources.toml`. (The review's summary and tables call the
finding "R01"; its numbered list calls it F01, the id used here.) The two "Questions for the author"
list no finding; each got a one-clause answer in the text (see "For the maintainer").

## F01 (P2) — applied

Old → new: §3.7 "Put `H¹ = HX` and let `H^{j+1}` be spanned by `H^j` and the brackets `[V, W]` of smooth
sections `V` of `H^j` …" → the recursion on `C^∞(X)`-modules: `𝓗¹` the sections of `HX`, `𝓗^{j+1}`
spanned by `𝓗^j` and `[V, W]` (`V ∈ 𝓗^j`, `W ∈ 𝓗¹`), `H^j_x` the values at `x` of `𝓗^j`. The reviewer's
instance is added as a negative-control Check.

Verified: on `X = {Re z₂ + |z₁|⁴ = 0}` with coordinates `(z₁, y₂)`, the tangent field
`L = ∂_{z₁} − 4z₁z̄₁²∂_{z₂}` reads `∂_{z₁} + 2i z₁z̄₁² T` (`∂_{z₂}` acts as `−(i/2)T` on functions of
`(z₁, y₂)`), `[L, L̄] = −8i|z₁|²T`, `L + L̄ = ∂_{x₁} + 4y₁|z₁|²T`, and
`[(Re z₁)T, L + L̄] = (Re z₁)·0 − 1·T = −T`: the pointwise reading gives type `3`. With modules,
`𝓗² = 𝓗¹ + C^∞·|z₁|²T` (`(Re z₁)T ∉ 𝓗²`: along `y₁ = 0`, `x₁ = c x₁²` forces `c = 1/x₁`), `𝓗³` adds
`[|z₁|²T, X_i] = −2x₁T, −2y₁T` (zero at `0`), `𝓗⁴` contains `[x₁T, X₁] = −T`: type `4`, as the Check
`2k` says. SX25 (2.2) (SX25 lines 117–121) writes the recursion on the distributions; the locator now
says so.

Pattern: the equivalent bracket form (the filed one) now says "the values at `x` of" the sections and
brackets; the Levi-flat Check reads `𝓗^j = 𝓗¹`, `H^j_x = H_x X`; the API bullets (type ≥ 2, upper
semicontinuity) hold for the module form (rows below). No other section uses `H^j`. Plan: target 3.7
statement, test `kohnType.check3` text, new test `kohnType.check5` (non-example), placed after
`check2` as in the README.

## Small corrections and the format note

All four were verified and applied; none is disputed, so they need no section by the brief. In short:

- **C01** (`E_X(0)` Noetherian, §1.4). The reviewer is right that KS12 Remark 1.6.9 needs completeness
  (condition (i)), which `E_X(0)` lacks, and that KV14 §2 names `E_X` and `Ê_X` only (KV14 line 334).
  Both of the reviewer's options are taken together: §1.4 now gives the route (the classical proof
  that the structure sheaf is coherent and Noetherian by Weierstrass preparation and division, with
  the microdifferential preparation and division theorems in their place, and the symbol sequence
  `0 → E_X(−1) → E_X(0) → 𝒪_{P*X}(0) → 0`) and cites Sato–Kawai–Kashiwara at **SKK Chapter II**, the
  locator KV14 gives for those theorems (KV14 §4, after Lemma 4.3, KV14 lines 594–597). The sources
  service found the work only behind a paywall (DOI 10.1007/BFb0068143) and recorded it as
  `uncertified` under the new key `SKK73`; I corrected the authors and title the service took from the
  volume. The sentence now says why KS12 Remark 1.6.9 does not apply, using the second Check of §1.4
  (the partial sums of `Σ (j!)² ξ^{−j}` converge in `Ê_X(0)` to an operator outside `E_X(0)`). The
  README's References list gains SKK73. KV14's `sources.toml` locator now includes the §4 passage too.
  Plan: target 1.4 statement.
- **C02** (§4.3). Verified at PP16 §4.1 (PP16 lines 1620–1649): Milnor's item 3 gives, for a fixed
  Milnor ball, that the pieces at nearby levels are diffeomorphic (independence of `δ`), and item 2 the
  independence of the embedded link. It says nothing about the radius or the chart. New text: "For an
  isolated critical point and a fixed Milnor ball, PP16 §4.1 gives the independence of `δ`", and the
  routes for `ε` and the chart now say "for every germ, isolated or not". Plan: locator `where` and
  the api text of 4.3; the PP16 locator in `sources.toml` is scoped the same way.
- **C03** (§4.3, independence of the chart). The reviewer is right that interlaced inclusions give only a
  homotopy equivalence. The route now applies the `ε` argument to the family
  `ρ_t = (1 − t)ρ₀ + tρ₁`. By curve selection, `dρ₀|S` and `dρ₁|S` are never negative multiples of
  each other near `x`, so no `ρ_t` is critical on a stratum. Thom's condition and compactness in `t`
  give a `δ` that works for every `t`, and the fibres `{ρ_t < r²} ∩ f⁻¹(f(x) + δ)` form a trivial
  family over `[0, 1]` (Ehresmann for manifolds with boundary). Plan: api text of 4.3.
- **N01** (Conventions 11). The reviewer is right: `⊕_ℕ 𝒜` is pseudo-coherent and not locally finitely
  generated. New text: "(this second condition, pseudo-coherence, is equivalent to: every locally
  defined, locally finitely generated submodule is locally finitely presented)", following KS12 §1.1
  (KS12 lines 313–321).

## Checks

Dependency check (`gate --candidate … --only SeveralComplexVariablesDictionary`), after the last edit:

```
candidate: SeveralComplexVariablesDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 501 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`), after the last edit:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan: `validate_plan` returns `[]`; 4 layers, 31 targets, 120 tests (one added), 3 gaps; the three
`gap:` prerequisites are exactly the three declared entries (checked by a script). The README has no
gap token, "must provide", TeX delimiter, machine path or pull-request number (grep). A design has no
`Suggested.lean`, so no Lean was elaborated and no `#check` pass applies; no Mathlib or Tau Ceti name
was added or changed.

## Adversarial pass

One row per statement added or changed this round. Absolute values are written abs(·).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.7, module recursion | `S³` at `(1, 0)`; `Re z₂ + abs(z₁)^{2k}`, `k = 1, 2`; Levi-flat `Im z₂ = 0`; `n = 1` | Levi form `abs(v₂)² > 0`, type `2`; `k = 1`: `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, type `2`; `k = 2`: `𝓗²` adds `abs(z₁)²T`, `𝓗³` adds `x₁T, y₁T` (zero at `0`), `𝓗⁴ ∋ −T`, type `4`; `𝓗^j = 𝓗¹`, type `∞`; `HX = 0`, all `𝓗^j = 0`, type `∞` | every Check of §3.7 holds | F01 |
| §3.7, pointwise reading (negative control) | `k = 2`, `V = (Re z₁)T`, `W = L + L̄` | `V(0) = 0 ∈ H_0`, `V(p) ∈ T_pX = H²_p` for `z₁ ≠ 0`; `[V, W] = −W(x₁)T = −T` | pointwise type `3 ≠ 4` | added as a Check |
| §3.7, the two forms agree | `k = 2`, `[[[L, L̄], L], L̄]` | `[L, L̄] = −8i abs(z₁)²T`; `[·, L] = 8i z̄₁T`; `[·, L̄] = −8iT` | first transverse value at length `4`, as for `𝓗⁴` | wording "values at `x`" |
| §3.7, type ≥ 2, `= 2` iff Levi form ≠ 0 | `S³`; `k = 2` at `0` and at `z₁ ≠ 0` | `H²_x = H_x + ℝ·[X₁, X₂](x)`, `[X₁, X₂] = −16 abs(z₁)²T` | `2` exactly where `abs(z₁) ≠ 0`, i.e. Levi form `≠ 0` | none |
| §3.7, upper semicontinuity | `k = 2` near `0` | `r(0) = 4`, `r = 2` on `z₁ ≠ 0`; finitely many fields of `𝓗⁴` span `T_0X`, hence nearby | `r(y) ≤ r(0)` | none |
| Conventions 11, pseudo-coherence clause | `⊕_ℕ 𝒜`; `𝒜`; zero module | a locally finitely generated submodule of `⊕_ℕ 𝒜` lies locally in some `𝒜^N`, so finitely presented, while `⊕_ℕ 𝒜` is not locally finitely generated; `𝒜` coherent ring; `0` coherent | the clause is equivalent to the second condition only | N01 |
| §1.4, `E_X(0)` route | `n = 1` near `ξ ≠ 0`; `n = 0`; partial sums `S_N = Σ_{j ≤ N} (j!)² ξ^{−j}` | `E(0)/E(−1) ≅ 𝒪_{P*ℂ}(0)`, `σ₀(x) = x`, `σ₀(∂_x⁻¹∂_x) = 1`; `P*X = ∅`; `S_N ∈ E(0)`, `S_N − S_M ∈ E(−M−1)`, limit `∉ E(0)` (second Check of §1.4) | symbol sequence exact; KS12 (1.6.9)(i) fails | C01 |
| §4.3, PP16 scope | `zᵏ` on `ℂ` (isolated) | fixed `ε`: `k` points for all `0 < abs(δ) < εᵏ` | PP16 item 3 gives the `δ`-independence only | C02 |
| §4.3, `ε` route for every germ | `x²` on `ℂ²` (non-isolated); shell `ε₁ ≤ abs(z) ≤ ε₂` | on `{x = ±√δ}`, `abs(z)²` is critical only at `y = 0`, where `abs(z)² = abs(δ) < ε₁²` | collar | wording "for every germ" |
| §4.3, chart route | `ρ₁ = abs(Az)²` (linear change); `x² + y²` with `φ₁ = (x + y², y)`; `x²` with `φ₁ = (x + y², y)` | conic stratum: `dρ₀(p) = 2abs(p)² > 0`, `dρ₁(p) = 2abs(Ap)² > 0` along the radial tangent `p`; on `x = iy`, `ρ₀ = 2abs(y)²`, `ρ₁ = abs(y)²(abs(i + y)² + 1)`, radial derivatives `4s`, `2s(2 + O(s))`, both `> 0`; stratum `{x = 0}`: `ρ₀ = abs(y)²`, `ρ₁ = abs(y)⁴ + abs(y)²`, derivatives `2s`, `2s + 4s³ > 0` | never negatively proportional; `ρ_t` has no critical point on strata | C03 |
| §4.3, family over `[0, 1]` | total space `{(t, z) : ρ_t(z) ≤ r², f(z) = f(x) + δ}` | interior projects submersively; boundary submersive when `{ρ_t = r²}` is transverse to the fibre, which holds for every `t` | Ehresmann with boundary: the fibres at `t = 0` and `t = 1` are diffeomorphic | C03 |
| §4.6, conic representative | `A₁`, `V ∩ B_ε` | `p_g = dim H¹(Ṽ, 𝒪) = 0` both for `V ∩ B_ε` and for the stalk | same value | clarifying clause |
| §2.5, `m = 0` | `Y` any; `Y = ∅` | `ℂ⁰` a point, `fₖ = f`; for `Y = ∅` no `f` exists (a neighbourhood of the point is nonempty), so the condition is vacuous | `m = 0` adds nothing; empty manifold still Oka | clarifying clause |

## Beyond the filed text

- §1.4: the route and the source SKK73 (Chapter II, uncertified) for the target, beyond the filed text,
  that `E_X(0)` is Noetherian.
- §3.7: the recursion on modules of vector fields (the design's first form of the definition) and the
  negative-control Check from the review's instance.
- §4.3: the interpolation route for the independence of the chart.
- §2.5 and §4.6: one clarifying clause each (the case `m = 0`; what a conic representative is).

## Doubts about the filed text

None new. SKK73 could not be read (paywalled); it is cited only at the locator KV14 gives (Chapter II,
the Weierstrass preparation and division theorems for microdifferential operators).

## For the maintainer

- **Questions for the author**, answered in one clause each, nothing else changed: §2.5 now says that
  allowing `m = 0`, as §2.6 does, changes nothing (the point `ℂ⁰` and `f` its own approximant), so the
  asymmetry is harmless; §4.6 now says a conic representative is one cut out by a squared distance
  function, such as `V ∩ B_ε` in a Milnor ball (PP16 §3.3 uses the term this way, PP16 lines
  1129–1132 and 1367).
- **New source**: SKK73 (Sato–Kawai–Kashiwara 1973), `uncertified`, DOI 10.1007/BFb0068143. The board
  package Hyperfunctions records the same work under the key `SatoKawaiKashiwara1973`. Each manifest has
  its own keys, so this is noted, not changed.
- No needs line, supplier, gap entry or section id changed; no name other roadmaps cite changed. Plan
  test added: `TauCeti.SeveralComplexVariables.kohnType.check5`.
- Ownership against open pull requests: no new construction was added this round, so no new search
  was needed; the module-of-fields recursion is part of the definition this roadmap already owns
  (§3.7).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Kohn finite type | §3.7 | reworded: the filed bracket form stays as the "equivalently" form, now saying "the values at `x` of" the sections and brackets; the design's added first form is now on modules of fields (F01); filed Check 3 (Levi-flat) stands, with `𝓗^j = 𝓗¹` |
| Microdifferential operator | §1.4 | same; the route and SKK73 concern the target beyond the filed text that `E_X(0)` is Noetherian (C01) |
| Milnor fiber | §4.3 | same statement and status ("Milnor's theorems stated as targets"); PP16 locator scoped to the `δ`-independence (C02); chart route rewritten (C03) |
| Oka manifold | §2.5 | same ("for every `m ≥ 1`" kept); one sentence added on `m = 0` |
| Geometric genus of a normal surface singularity | §4.6 | same; clause on what a conic representative is |
