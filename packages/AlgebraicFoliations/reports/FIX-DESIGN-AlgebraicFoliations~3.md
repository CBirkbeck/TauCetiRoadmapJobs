# FIX-DESIGN-AlgebraicFoliations~3: repair report

Review settled: `REV-DESIGN-AlgebraicFoliations~2` (two findings F01–F02, no small corrections, three
format notes N01–N03). Files changed: `packages/AlgebraicFoliations/design/README.md`,
`packages/AlgebraicFoliations/design/plan.json`. `sources.toml` is unchanged: the edits cite no new work
(the toric surface of the new Check is a standard construction computed in place) and use no new
locator.

## F01 (P2) — applied

7.5: "Define the canonical divisor … Prove: the sum is finite" on `X` locally of finite type → a new
sentence "Let `X` moreover be of finite type over `k` (equivalently quasi-compact), so that `X` is
Noetherian" before the definition, with a route for finiteness. The DVR statement stays at local finite
type. Conventions item and plan.json 7.5 match. New Check: the toric counterexample.

Verification. `TauCeti.AlgebraicGeometry.SchemeWeilDivisor X` is `WeilDivisor (CodimensionOnePoint X)`
(`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/Basic.lean:45`). `WeilDivisor X` is `X →₀ ℤ`
(`…/WeilDivisor/Basic.lean:43`), so it is finitely supported. I recomputed the reviewer's surface myself.
The fan has rays `(1, n)`, `n ∈ ℤ`, and the dual basis of the cone `⟨(1, n), (1, n+1)⟩` is
`(n+1, −1)`, `(−n, 1)`. So `u = x^{n+1}y⁻¹` and `v = x⁻ⁿy`, with `uv = x` and `uⁿv^{n+1} = y`. Then
`dx ∧ dy = [(n+1) − n]·uⁿv^{n+1} du ∧ dv`, and `ord_{V(u)}(∂_x ∧ ∂_y) = −n`. This agrees on the overlap
with the chart of `⟨(1, n−1), (1, n)⟩`, where `V(v)` has order `−((n−1)+1) = −n`. So the coefficients
are nonzero for every `n ≠ 0`, and the claim was false.

The repair is the one the reviewer proposes, and it is right. A locally finite sum (Stacks,
Definition 31.27.2, which SchemeAndStackFoundations §3.4 uses) would need a carrier that the pinned
Tau Ceti lacks. The new route goes as follows. `F` is coherent (6.1, since `X` is Noetherian and `F` is
saturated in `T_X`), so `∧^r F` modulo torsion is free on `θ` over a nonempty open `U`. The complement of
`U` has finitely many irreducible components, and a prime divisor inside it is one of them. For this
reason 6.1 is added to the `*Needs:*` line of 7.5 and to its plan prerequisites.

Pattern search. Every other use of `K_F` already assumes finite type: 8.3 (none uses `K_F`), 9.5, 9.6,
10.4 (smooth of finite type), Layer 11 and its Checks. 9.1 uses only the DVR statement of 7.5, which
keeps its hypothesis. Finite type also makes `X` Noetherian. That is what
AlgebraicModuliForArithmeticGeometryPartII §0.7 needs for the injectivity of the Cartier-to-Weil map
behind "`ℚ`-Gorenstein" (checked on main). 8.2 keeps "locally of finite type", because it uses no
divisor.

## F02 (P2) — applied

The Examples sentences of Layers 0, 2 and 10 now open with "In characteristic zero", and the Layer 9
sentence reads "when char `k ≠ 2`, `(x − y)` is not". Each sentence also names its failing instance:
`d(t³) = 0` in characteristic 3; `D(t) = t⁻²` on the cusp in characteristic 2; `x + y = x − y` in
characteristic 2; and `−6h = 0` in characteristics 2 and 3, with the true basis `h∂_x, ∂_y` in
characteristic 2.

Verification (all values in the table below):

- **Layer 2, characteristic 2.** `D(t^m) = m·t^{m−3}`, which is `0` for even `m` and lies in
  `k[t², t³]` for odd `m ≥ 3`. So `D` preserves `A`, while `D(t³) = 1` and `D(t) = t⁻² ∉ k[t]`.
- **Layer 2, characteristic 0.** A derivation has `a = D(t²) ∈ A` with `ta = (2/3)D(t³) ∈ A`, so
  `a ∈ t²k[t]`. Then `D(t) = a/(2t) ∈ t·k[t]`, and the sentence holds.
- **Layer 10, characteristic 2.** `∂(y² + x³) = x²a`, so the logarithmic fields are exactly those
  with `a ∈ (h)`.

Pattern search over every Examples paragraph and every Check of a section stated in all
characteristics found one more instance. The Check of 3.2, "`D = (1 + x)∂_y`: `ker D = k⟦x⟧`", fails in
characteristic `p` (`y^p ∈ ker D`). It now carries "char `k = 0`" and names that instance, like the
first Check of 3.1.

The plan tests that state char-0 Checks without the hypothesis now carry it, as in the README:
`2.2/cusp_conductor`, `3.1/kxy`, `3.2/ker_D` and `7.1/cusp_tangent`.

The other Examples sentences hold in every characteristic, or sit under a layer-wide hypothesis of
characteristic zero:

- Layer 1: `(x², xy)`, `(x)`, `(x, y)` and `(x, y)²` are `D`-stable in every characteristic.
- Layer 3 and Layer 5: already "characteristic zero".
- Layer 4: already split by characteristic.
- Layer 6: holds in every characteristic.
- Layer 7: the rank-one foliations of `𝔸²` are the `O·(a∂_x + b∂_y)` in every characteristic, by 7.2.
- Layers 8 and 11: standing characteristic zero.
- Layer 10, second clause: LogCalabiYauPairs §1.2 holds in every characteristic.

## Format notes

- **N01: applied, and extended to the same pattern.** Layer 4 Dependencies: "Layers 0 and 3 for the
  formal setting" became the Tau Ceti declarations its `*Needs:*` lines actually cite
  (`Derivation.continuous_adic`, `MvPowerSeries.pderiv_subst`, `TauCeti.mem_stableDerivations_pow`).
  No 4.x target uses Layer 0 or Layer 3, in either the README or the plan prerequisites.
  - Comparing each layer's Dependencies with its targets' prerequisites found two more mismatches.
    Layer 1 named Layer 0, which no 1.x target uses; it was dropped. Layer 8 omitted Layer 6, which
    8.2 and 8.3 need through 6.2; it was added.
  - All other layers agree.
- **N02: applied.** In 6.2, "`G → G^{∨∨} → E/G` is zero generically" was replaced by the composite
  `G^{∨∨} → E^{∨∨} = E → E/G`. That composite is zero generically, hence zero because `E/G` is
  torsion free. So the torsion-free `G^{∨∨}`, which maps injectively to `E`, lies in `G`, and
  `G = G^{∨∨}`. The double dual occurs nowhere else in an argument of this shape.
- **N03: not a text of this package.** The three suppliers are JetSchemesAndArcSpaces,
  FormalLagrangeInversion and LogCalabiYauPairs. Checked this round: each is an open new-roadmap pull
  request (`roadmaps list`), none is on main, and none is in the merge order. The pull request text is
  the worker's, so this note goes to the maintainer below.

## Checks run

Dependency check, on the edited README:

```
candidate: AlgebraicFoliations is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
note: supplier JetSchemesAndArcSpaces of AlgebraicFoliations is not in the merge order; it must be inserted before AlgebraicFoliations
depcheck: 51 roadmaps, 256 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The counts are those of the review's run.

`roadmaps resolve` on the edited README against main and the 374 open heads lists no cross-roadmap
citation and no Lean name that it cannot find. The Tau Ceti names now in the Layer 4 Dependencies were
opened at the pin:

- `Derivation.continuous_adic`: `TauCeti/RingTheory/Derivation/AdicTopology.lean:39`
- `MvPowerSeries.pderiv_subst`: `TauCeti/RingTheory/MvPowerSeries/Derivative.lean:145`
- `TauCeti.mem_stableDerivations_pow`: `TauCeti/Algebra/Lie/Derivation/Ideal.lean:64`

`plan.json` round-trips byte for byte through `json.dumps(…, ensure_ascii=False, indent=1)` before and
after the edits. Its new content:

- target 7.5: one hypothesis, one prerequisite, one test (`toric_not_quasicompact`) and its statement;
- four test statements gain "char `k = 0`".

There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check`
comparison.

## Adversarial pass (every statement added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.5 `K_F` needs finite type | toric rays `(1, n)`; `n = 0`, `n = −1` charts | `n = 0`: `u = x/y`, `v = y`, Jacobian `v`, order `0`; `n = −1`: `u = y⁻¹`, `v = xy`, Jacobian `u⁻¹`, `θ = u·∂_u ∧ ∂_v`, order `1 = −n` | infinite support without quasi-compactness | finite type added; Check added |
| 7.5 finiteness route | `ℙ¹`, `T`; `𝔸²`, radial; `F = 0`; `dim X = 0` | `U = 𝔸¹`, complement `{∞}`, `div = 2[∞]`; `U = 𝔸²`, `div = 0`; `r = 0`, `θ = 1`, `div = 0`; no prime divisors, `div = 0` | finite in each | none |
| 7.5 DVR statement (kept locally of finite type) | toric `X`, `R = O_{X,D_n}`, `F = T_X` | `F_R = R∂_u ⊕ R∂_v`, rank `2` | holds with no quasi-compactness | none |
| Conventions, canonical divisor | `ℙ¹_k` witness | `∂_x = −u²∂_u`, `div = 2[∞]`, `K_F = −2[∞]` | holds (finite type) | hypothesis added |
| Layer 0 Examples | char 0, 2, 3 | `d(t³) = 3t²`; char 2: `t² ≠ 0`; char 3: `0` | true in char 0 (also 2); false in char 3 | prefix and char-3 clause |
| Layer 2 Examples | char 0; char 2, `D(t) = t⁻²`; char 3, `D(t) = t⁻¹` | char 0: `a ∈ t²k[t]`, `D(t) = a/2t ∈ tk[t]`; char 2: `D(t²) = 0`, `D(t³) = 1`, `D(t⁵) = t²`; char 3: `D(t²) = 2`, `D(t³) = 0`, `D(t⁴) = t²` | true in char 0; false in 2, 3 | prefix and char-2 clause |
| 3.2 Check, `ker D` | char 0; char `p` | `D(Σ a_i(x)yⁱ) = (1 + x)Σ i·a_i y^{i−1}`: char 0 forces `a_i = 0` (`i ≥ 1`); char `p`: `D(y^p) = 0` | true in char 0 only | "char `k = 0`" added |
| Layer 9 Examples, `(x − y)` | char 0, 2, 3 | `x + y ∈ (x − y)` iff `2y ∈ (x − y)`: no for char ≠ 2 (char 3: `2y = −y`); char 2: `x + y = x − y` | true iff char ≠ 2 | "when char `k ≠ 2`" |
| Layer 10 Examples, cusp | char 0, 2, 3 | `det(E, H) = −6h`; char 2: `∂(h) = x²a`, basis `h∂_x, ∂_y` (det `h`); char 3: `∂(h) = 2yb`, basis `∂_x, h∂_y`, `E = 2x∂_x`, `H = 2y∂_x` | true in char 0; false in 2, 3 | prefix and char-2 basis |
| 6.2 reflexivity (N02) | `G = O·(x, y) ⊆ O²`; `G = m·(1, 0)` (not saturated) | saturated: `G ≅ O`, composite `0`; non-saturated: `G^{∨∨} = O·(1, 0)`, image of `(1, 0)` a nonzero torsion class in `E/G` | argument holds and uses torsion-free `E/G` | composite corrected |
| Dependencies of Layers 1, 4, 8 (N01) | prerequisites of 1.x, 4.x, 8.x | 1.x: no `target:0.*`; 4.x: no `target:0.*` or `3.*`; 8.2, 8.3: `target:6.2` | text now agrees with the Needs lines | three Dependencies lines |

## Ownership

This round adds no target and no construction. The canonical divisor of a foliation and its
finiteness are this roadmap's (7.5); the review found no other owner, and none appears on main or at
the open heads (`roadmaps resolve`).

## Notes for the maintainer

- N03: the merge-order paragraph of the eventual pull request should name all three suppliers that are
  open new-roadmap pull requests. They are JetSchemesAndArcSpaces (§0.2), FormalLagrangeInversion
  (§§3.1–3.2) and LogCalabiYauPairs (§1.2). The dependency check's note mentions only the first.
- No name that another roadmap cites changed. This is a design: there is no `Suggested.lean`, and the
  proposed names (italic) are unchanged.
- No text quoted from the review was suspicious.
