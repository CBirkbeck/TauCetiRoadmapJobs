# FIX-DESIGN-WeightedBlowUps~2: repair of the design review

Review settled: `REV-DESIGN-WeightedBlowUps` (findings F01–F04, small corrections C01–C03, format notes
N01, N02). Files changed: `packages/WeightedBlowUps/design/README.md`,
`packages/WeightedBlowUps/design/plan.json`, `packages/WeightedBlowUps/sources.toml`. A design has no
`Suggested.lean`, so nothing was elaborated and there is no `#check` comparison to report.

## F01 (P2) — applied

7.3: "with equality for principal `I`" → equal "when `A` is a domain and `I` is a nonzero principal
ideal (Abramovich–Quek, Remark 2.19, over a field)", with the route (each `x′_ρ`, `N_ρ(𝔞) > 0`, is prime
in `A[x′]` and does not divide the weak transform's generator). New Check: the reviewer's
`k[a, c]/(ac)` instance. Plan 7.3 matches.

Verification. The source works over a field (abramovich-quek2024 line 299). I recomputed the
counterexample: `π⁻¹(a + cx) = a + cx′u`, `N_u = min(0, 1) = 0`, `c(a + cx′u) = c²x′u`, so
`c²x′ ∈ ((a + cx′u) : u^∞)`; on the chart `x′` invertible, `u ↦ 0` turns `(a + cx′u)h = c²x′` into
`a·h(0) = c²x′`, false modulo `a` (`k[c][x′^{±1}, y′]`). Over a domain: `π⁻¹f = ∏_ρ x′_ρ^{b_ρN_ρ(f)}·f″`, no
`x′_ρ` divides `f″` (the monomial map is injective, so the minimising monomials survive modulo `x′_ρ`),
and `x′_ρ` is prime because `A[x′]/(x′_ρ)` is a domain. So saturation by the `x′_ρ`, `ρ ∈ E⁺(𝔞)`, adds
nothing. This holds on every chart, since `A[x′][x′_σ⁻¹]` is still a domain.

## F02 (P2) — applied

7.3: weak transform `π⁻¹I·𝒪·∏ x′_ρ^{−b_ρN_ρ(I)}` → `…∏_{ρ: N_ρ(𝔞)>0}…`, "the product over the same rays",
defined for `I ≠ 0` (`N_ρ(0)` has no largest value). New Check: the reviewer's `𝔞 = (y, z)`, `I = (x)`.
Same pattern: index sets written in 7.1 (`∏_{ρ∈E(𝔞)}`), 7.3 total transforms (`∏_{ρ∈Σ_𝔞(1)}`), 7.5
(`∏_{ρ∈E(𝔞_ℓ)}` for `x_i`, `∏_{ρ∈Σ_{𝔞_ℓ}(1)}` for `t⁻¹`).

Verification. Definitions 2.17 and 2.18 both take the product over `E⁺(𝔞) = {ρ : N_ρ(𝔞) > 0}`
(abramovich-quek2024 lines 314, 635, 648). For `𝔞 = (y, z)` the rays are `e_x, e_y, e_z` (all
`N = 0`) and `u = (0, 1, 1)` (`N = 1`); `π⁻¹(x) = x′`, the proper transform is `((x′) : u^∞) = (x′)`, and
over all rays the weak transform would be `(1)`. The other three products: §2.1.3 (i) and Remark 2.9
take `∏_{ρ∈E(𝔞)}` for `x_i` (lines 384–388, 434), and Remark 3.9 takes `∏_{ρ∈Σ(1)}` for `t⁻¹` (lines
1178–1188). Over all rays, `x_i ↦ x′_i·x′_i·…` counts the standard ray twice. Over `E` only, `t⁻¹` for
`𝔞_• = (x^{⌈m/d⌉})` on `𝔸¹` would map to `1` instead of `x′`, giving an empty divisor where 4.1, Checks,
has `E = V(u)`.

## F03 (P2) — applied

7.4: "for `w ∈ ℤ_{>0}^n`" → "for `n ≥ 2`, …". Added: for `n = 1`, `w = (d)`, `d ≥ 2`, `E(𝔞)` is empty
and `Bl^{mw} = 𝔸¹`, while `B_{(d)}` is the generalized blow-up with `b̃ = d`, matching 7.5. 7.1's
generalized form now states its morphism. New Check `w = (2)`; plan 7.4; source note.

Verification. `𝔞 = (x)`, `P_𝔞 = [1, ∞)`, whose only facet `{1}` has normal `e₁`, a standard ray. So
`E(𝔞) = ∅`, `J_Σ = (1)` (the empty product for the one maximal cone), and the quotient is `𝔸¹`. By
6.1, Checks, `B_{(d)} = [𝔸¹_u/μ_d]`. For the generalized form (Remark 2.9, line 423), `β̃^∨ = ·d` on `ℤ`,
`coker = ℤ/d`, `D(ℤ/d) = μ_d`, `x ↦ x′^d`. For `n ≥ 2` the normal `w/gcd(w)` has every coordinate
positive, so it is not standard: `w = (3, 2)` (normal `(3, 2)`, `b = 1`); `w = (2, 4)` (normal `(1, 2)`,
`b = 2`). The source's Example 2.10 (line 448) asserts the statement for every `n`. The design's
correction is recorded in the `version_note` of `abramovich-quek2024`. 6.4 is unaffected for `n = 1`: its
sublattice `w₁ℤ` of index `w₁` gives `[𝔸¹/μ_{w₁}]`.

## F04 (P2) — applied differently

`k ≥ 1` alone does not restore uniqueness: the family `(1)` is weighted regular parameters, so
`0 = (1^a)` for every `a`. 6.5 now has `k ≥ 1`, uniqueness for nonzero centres, and the unit centre
`0 = v(𝒪_Y)` presented by `(1)`, with `R₀ = 𝒪_Y[t]` and blow-up `Y`. A new Check refutes `k = 0`.
Pattern: 5.1, 6.2, 6.3.

Verification. With the roadmap's definitions, `k = 0` gives `min ∅` in 5.1 (no section of `Γ_{ℚ+}`), and
6.1 gives the zero Rees algebra with empty blow-up (4.1). Abramovich–Temkin–Włodarczyk agree: "If
`k = 0` the ideal is `(0)`" (abramovich-temkin-wlodarczyk2024 line 876), and the unit ideal has centre
`(1)` (line 670). For `J ≠ 0` some `v` has `J_v > 0`, whose centre lies in `V(x^{(i)})`, so the
generic-point argument applies. Then `ℓ` generates the cyclic group `⋂ a_jℤ`, and `gcd(ℓ/a_j) = 1` exactly
at its generator. Same pattern elsewhere, repaired:
- 5.1: `(f₁^{a₁}, …)` is now defined for `k ≥ 1` with not all `f_i` zero. Before, an empty family or an
  all-zero family gave `∞`. `v(I)` now needs `I` nonzero at the generic point, since `v(0) = ∞`, and the
  covering sets are taken over the `i` with `f_i ≠ 0`.
- 6.2, last clause, and 6.3, last item: "`Y` integral" became "`Y` integral and `k ≥ 1`", since
  `γ = (x^{1/w})` is defined only for `k ≥ 1`.

Plan 5.1, 6.2, 6.3 and 6.5 were changed to match, and 6.5 has a new test.

## C01 (small correction) — applied

`SetLike.GradeZero.instAlgebra` → Mathlib's instance `Algebra (𝒜 0) A`
(`SetLike.GradeZero.instAlgebraSubtypeMemOfNat`), in the Conventions, the Needs line of 0.1, "From
Mathlib", and the plan's 0.1 prerequisite.

Verification. In `Mathlib/Algebra/DirectSum/Internal.lean` at the pin, `instAlgebra` is
`Algebra S (A 0)` (line 404), and the unnamed `instance : Algebra (A 0) R` (line 359) is the one that
makes `A` an `A₀`-algebra. Its generated name is `SetLike.GradeZero.instAlgebraSubtypeMemOfNat`. Mathlib
uses this name at `Mathlib/RingTheory/GradedAlgebra/TensorProduct.lean` line 73 (under `open SetLike`),
and the string is in the pinned `Internal.olean`.

## C02 (small correction) — applied

0.3: "`[Spec A/D(M)]` is tame" → stabilisers linearly reductive; tame over `Spec A₀` "when `A` is
moreover of finite presentation over `A₀`". 1.2: "`𝒫roj_X(R)` is tame" → stabilisers linearly
reductive; tame over `X` "when `R` is a finitely presented `B`-algebra", the inertia being finite by
1.2's finite diagonal. Plan 0.3, 1.2 match.

Verification. SchemeAndStackFoundations §1.23 (main) defines `IsTame X` "for an algebraic stack `X`
locally of finite presentation over `S` with finite inertia". 2.3 is unchanged, because cyclotomic
stacks are locally of finite presentation by definition.

## C03 (small correction) — applied

Downstream consumers: each of WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps,
WeightedBlowUpsPartII and ToroidalEmbeddings is now called "a proposed roadmap" (or "a proposed Part II").
The plan's consumers say "proposed" too. "Not in this roadmap" now names ResolutionOfSingularitiesCharacteristicZero
(ordinary blow-ups along marked ideals) and ToricWeakFactorization (weak factorization of regular fans).

Verification. None of the four names is on main, in the merge order, or among the board's packages.
ResolutionOfSingularitiesCharacteristicZero is on main, and ToricWeakFactorization is the last line of
the merge order. Neither consumes this roadmap, so both are named in the scope and not in the consumers
list. The dependency check shows no new edge.

## N01 (format note) — applied

Summary: added "and `+∞` when there is none". The same junk case was repaired. With `γ = +∞`, the
condition at `n = 0` reads `0·∞`, but `v(f₀) ≥ 0` always holds. So the Summary and 5.3 now quantify over
`n ≥ 1`, and 5.3 notes that the `n = 0` condition is automatic. Plan 5.3 changed to match.

## N02 (format note) — applied

`gap:ssf-graded-algebras-on-stacks` is removed from plan 6.5's prerequisites, and `6.5` from the gap's
`neededBy`. Plan and README now agree: the gap is needed by 1.5, 3.5 and 4.7. 6.5 uses the gap only
through 4.7, which its Needs line names.

## Dependency check

    candidate: WeightedBlowUps is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 200 edges, 0 problem(s)

There is no UPWARD and no CYCLE line, and the edge count is the same as before the edits (200).
`roadmaps resolve` on the edited README lists one lead: "LocalUniformization §1.2: no roadmap
LocalUniformization on main or in an open pull request". LocalUniformization is a board package
earlier in the merge order (`packages/LocalUniformization`), so the citation is permitted. It reports
no Lean name found nowhere. The tool notes that it did not check names outside TauCetiRoadmap on this
host, so I checked the one changed Mathlib name by hand (C01).

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.3 equality, domain | `A = k`, `𝔞 = (x, y)`, `f = x + y`; `A = ℤ`, `f = 2 + x` | `π⁻¹f = u(x′ + y′)`, weak `(x′ + y′)` = proper; `2 + x′u` prime (primitive, linear in `u`), `u` a nonzerodivisor mod it, weak = proper | true | stated for domains |
| 7.3 equality, non-domain | `A = k[a, c]/(ac)`, `f = a + cx` | `c²x′u ∈ (f′)`, `c²x′ ∉ (f′)` (mod `a`, `u = 0`) | false | Check added |
| 7.3 weak ⊆ proper, index | `𝔞 = (y, z)`, `I = (x)` | all rays: `(1)`; `N_ρ(𝔞) > 0`: `(x′)`; proper `(x′)` | true with `E⁺` only | index written, Check |
| 7.3 weak transform, `I = 0` | `I = 0` | every `n` satisfies the defining bound, no largest | undefined | `I ≠ 0` |
| 7.1 morphism index | `(x², y³, z³)`, `b = 1` | over `E`: `x = x′u³`; over all rays: `x = x′²u³` | `E` only | `∏_{ρ∈E(𝔞)}` |
| 7.5 `t⁻¹` index | `𝔞_ℓ = (x)` on `𝔸¹`, `ℓ = d` | over `Σ(1)`: `t⁻¹ ↦ x′`, `x ↦ x′^d` (matches 4.1, Checks); over `E = ∅`: `t⁻¹ ↦ 1` | `Σ(1)` | indexed |
| 7.4, `n = 1` | `w = (2)`, `(d)` | `P = [1, ∞)`, `E = ∅`, `Bl^{mw} = 𝔸¹` vs `[𝔸¹/μ_d]` | false for `d ≥ 2` | `n ≥ 2`, Check |
| 7.4, `n ≥ 2` | `(3, 2)`, `(2, 4)` | normals `(3, 2)`, `(1, 2)`; `b = 1, 2`; `b u = w` | true | none |
| 7.1 generalized, `n = 1` | `b̃ = d` | `coker(·d) = ℤ/d`, `μ_d`, `x = x′^d` | `= B_{(d)}` | morphism stated |
| 6.5 uniqueness | `(x², y³)`; `(x^{1/2}, y^{1/2})`; `J = 0` | `ℓ = 6`, `w = (3, 2)`; `ℓ = 1/2`, `w = (1, 1)`; `0 = (1^a)` for all `a` | true for `J ≠ 0` only | "nonzero centre" |
| 6.5 unit centre | `x = (1)`, `w = (1)` | `I_{x,w,m} ∋ 1`, unit Rees algebra, `R₀ = 𝒪_Y[t]`, blow-up `Y` | true | stated |
| 6.5, `k = 0` | empty family | `min ∅` (no section); 6.1: `I_m = 0` for `m ≥ 1`, blow-up `∅` | not the unit centre | Check |
| 5.1 `(f^a)` | `f = (0, x)`, `a = (1, 1/2)`; `f = (0)` | `min(∞, v(x)/2) = v(x)/2`; `∞` | needs some `f_i ≠ 0` | hypothesis |
| 5.1 `v(I)` | `I = 0` | `v(0) = ∞ ∉ Γ₊` | needs `I ≠ 0` generically | hypothesis |
| 6.2 `I_{x,w} = R_γ` | `k = 0`; `k = 1`, `x`, `w = 2` on `𝔸¹` | zero algebra vs undefined `γ`; `(x^{⌈m/2⌉}) = I_{mγ}` | needs `k ≥ 1` | `k ≥ 1` |
| 6.2 slice Check | `p` odd, `x = a + a^p + a^{p+1}`, `w = (p)` | `x′(a) = (1 + a)^p`, `x(−1) = −1`, `gcd(x, x′) = 1`; at `(−1, −1)`: `f = x − u^p`, `∂_a f = ∂_u f = 0`, `f ∈ m²`; `u ≠ 0` there | slice singular, `W` regular | Check added |
| 0.3 tame | `M = ℤ/2`, `A = k[x]`; `A = k ⊕ k^{(ℕ)}`, `A₁² = 0` | finitely presented over `k[x²]`, tame; second not locally of finite presentation, `IsTame` undefined, pushforward still exact | hypothesis needed for the carrier | C02 |
| 1.2 tame | `ℤ[x₀, x₁]`, degrees `(1, 2)` | finitely presented, inertia finite (finite diagonal), `μ₂` linearly reductive | true | C02 |
| Summary, 5.3 at `n = 0` | `R = A` | `γ = +∞`; `0·∞` ambiguous; `v(f₀) ≥ 0` holds for all `f₀ ∈ A` | `n ≥ 1` equivalent | N01 |
| 7.2 Check, Example 2.11 | vertex `(2, 0, 0)` | rays `e_y, e_z, u₁, u₂`; weights `x′ (3, 1)`; `{s³t = 1} ≅ 𝔾_m` | true, computed here | locator reworded |

## Questions for the author (the review's)

- The singular slice in 6.2 is the phenomenon meant. Both points of the sentence hold: slices can fail
  to be regular even away from `E`, and regularity is therefore stated on `W`. I added the reviewer's
  instance as a 6.2 Check, recomputed above (squarefree `x`, singular point `(−1, −1)` with `u ≠ 0`),
  and as a plan test.
- 7.2's Check: Example 2.11 (abramovich-quek2024 lines 487–518) gives only the weights. The stabiliser
  `{s³t = 1} ≅ 𝔾_m` is the roadmap's own computation. The Check now reads "computed from the weights of
  Abramovich–Quek, Example 2.11".

## Sources

No source was fetched and no `needs-references.toml` was written. Every locator checked is in a cached
text:
- abramovich-quek2024 lines 295–336, 340–540, 600–673, 1100–1192;
- abramovich-temkin-wlodarczyk2024 lines 425–465, 660–680, 868–882.

`sources.toml`: the `version_note` of `abramovich-quek2024` now records the two corrections the design
makes. Example 2.10 holds only for `n ≥ 2`. The equality of Remark 2.19 is used over a domain only.

## For the maintainer

- No plan target name changed, and no other roadmap cites this one. 7.4 now requires `n ≥ 2`. 7.3's
  equality now requires a domain, and the weak transform is defined only for nonzero `I`. A future
  consumer of either must carry these hypotheses.
- Ownership: no new construction was added. I searched main and the open heads for `multi-weighted`,
  `weak transform` and `weighted blow-up`. ResolutionOfSingularitiesCharacteristicZero and
  AlgebraicModuliForArithmeticGeometry have weak transforms, but only under ordinary blow-ups. No other
  roadmap owns the transforms of 7.3.
- The scope now names ResolutionOfSingularitiesCharacteristicZero and ToricWeakFactorization. The
  dependency check counts neither as a supplier: the edge count and the placement are unchanged.
