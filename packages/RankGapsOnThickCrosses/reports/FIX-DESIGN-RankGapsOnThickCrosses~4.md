# FIX-DESIGN-RankGapsOnThickCrosses~4

Repair of the design (round 4) against the review REV-DESIGN-RankGapsOnThickCrosses~3 (two
findings F01, F02; two small corrections C01, C02; no format notes). The review's own tables call
the two findings R01 and R02; they are F01 and F02 below. Files changed:
`packages/RankGapsOnThickCrosses/design/README.md` and `packages/RankGapsOnThickCrosses/design/plan.json`.
`sources.toml` is unchanged (no new source).

## F01 (P2) — applied

The finding is right. On the point flag over `𝔽₃` (`x = y = 1`, `w = 0`, trivial bundles) the
identity with `φ = id` gives `1 = 1²`, `0 = 0²`, `1 = (1 + 0)²`, so the unqualified sentence of the
§1.3 Check was false. Since `φ` is linear, `φ(T^*z) = y² + w²`, and `z² − (y² + w²) = 2yw`; in
characteristic 3, 2 is a unit, so `φ(T^*z) = z²` iff `yw = 0`.

Old → new (§1.3 Checks): "a map with `y ↦ y²`, `w ↦ w²` cannot satisfy `z ↦ z²`" → "if `yw ≠ 0`,
… differs from `z²` by `2yw ≠ 0`, as 2 is invertible; on a panel `yw ≠ 0`", plus the point flag over
`𝔽₃` as negative control (it fails only the rank, 1 not 4). Plan test `squares_char3` likewise.

Why `yw ≠ 0` on a panel: `X` is integral, and `(π, [y : w]) : D → Spec k × ℙ¹` is finite flat of
rank `d ≥ 2` at every point, so it is surjective and neither `y|_D` nor `w|_D` vanishes identically.

Pattern search (other panel arguments transferred to general flags): §1.3 API, "φ is determined by
`T`", already assumes `X` integral with `y ≠ 0`; "`φ(T^*z) = z^r` follows when `r` is a power of
`char k`" holds on every flag; §1.3's contractivity statements (repaired last round) are on panels or
carry the `𝔪 = 𝔪²` criterion; §1.4(i) keeps nonempty smooth relative dimension 2 for its negative
identity clause; the §1.1–§1.2 Checks use explicit flags. No other occurrence.

## F02 (P2) — applied

The finding is right: §2.7(iii) and its route identified `H²(Spec K, 𝔾_m)` with `Br(K)` with no
scheduled input for it. Both inputs exist and were checked:

- SchemeAndStackFoundations §2.15 on main (`etale_galois_comparison`: for every field `K` and every
  abelian sheaf `F` on `(Spec K)_ét`, `H^q((Spec K)_ét, F) ≅ H^q_cont(G_K, galoisModule K F)`); its own
  Checks compute `H²(Spec ℝ, 𝔾_m) ≅ H²(ℤ/2, ℂ^×) ≅ ℤ/2`. The five open revisions of
  SchemeAndStackFoundations keep `### 2.15` with the same subject and the same named statement.
- Tau Ceti at the pin `f98bd9c`: `TauCeti.brauerCohomologyEquiv : Additive (BrauerGroup K) ≃+
  continuousCohomology 2 (ofDiscreteModule ℤ (AbsoluteGaloisGroup K) (UnitsCoeff K))`, file
  `TauCeti/Algebra/CrossedProduct/Comparison.lean`; `UnitsCoeff K = Additive (SeparableClosure K)ˣ`
  (`TauCeti/FieldTheory/GaloisCohomology/Coefficients.lean`); `continuousCohomology` is Mathlib's
  (`Mathlib/RepresentationTheory/Homological/ContCohomology/Basic.lean`). Any field, any universe.

Old → new: §2.7(iii) "`H²(Spec K, 𝔾_m) = Br(K)`" → "`H²(Spec K, 𝔾_m) ≅ Br(K)`, by
SchemeAndStackFoundations §2.15 followed by `TauCeti.brauerCohomologyEquiv`"; route (iii) spells out
the composite; new Check over `ℝ`. Updated: Needs line, Dependencies, Scope, both supplier
contracts, plan prerequisites, supplier list and test `field_comparison_reals`.

Other occurrences: the §2.10 Check's `H²(k, 𝔾_m) = Br(k)` now reads `≅ Br(k)` (§2.7(iii)) (§2.10
already needs §2.7). The Layer 2 and Layer 5 Examples that speak of Brauer classes rest on §2.7(iii)
and are unchanged. No other section uses the identification.

## Small corrections applied

- C01: the §1.4 Check no longer calls the coordinatewise `p`-th power on the coordinate flag of `ℙ²`
  "the tilt of (ii)". It is now the base change of the Frobenius of the coordinate flag over `𝔽_p`, the
  descent construction of (ii) with `n₀ = 1` and a tilt of scale `p` over `k`. The Check adds that
  this is no instance of (ii): `D` is a line and `[y : w]` has degree 1 (§1.2). Plan test
  `frobenius_P2_coordinatewise` updated.
- C02: the §3.2 trade route now names `N₁ = f′^*U·A_P` and `N₂ = f′^*(U·i^*A)` on `P`, gives
  `χ(U·q^*f_*A) = χ_P(N₁)` and `χ(U·i^*A·f′_*O_P) = χ_P(N₂)` by the projection formula, and gets
  `j^*N₁ = j^*N₂ = U·i^*A` from `f′ ∘ j = id` and (projection `P → X`) ∘ `j = i`. The bound
  sentence now says `N₁`.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 char-3 Check, qualified | ℙ² over `𝔽̄₃`, coordinate flag; point flag over `𝔽₃` | ℙ²: `yw` is a nonzero section of `O(2)`, `z² − (y² + w²) = 2yw = −yw ≠ 0`. Point: `y = 1, w = 0`, `yw = 0`, all three equations `1 = 1`, `0 = 0`, `1 = 1` hold, rank of identity 1 ≠ 4 = 2² | qualified Check true; control separates | F01 |
| §1.3 char-3 Check in char 2 (contrast) | ℙ² over `𝔽̄₂` | `2yw = 0`, so `(y + w)² = y² + w²`; the API clause "follows when `r` is a power of `char k`" holds | Consistent with the API | none |
| "on a panel `yw ≠ 0`" | degree-4 conic panel on ℙ² (Check of §1.2) | `y`, `w` nonzero conics, `X` integral, product a nonzero quartic | holds | new sentence |
| §1.4 coordinate-flag Check | ℙ² over `𝔽̄_p`, `(x:y:w) ↦ (x^p:y^p:w^p)` | `T^*O(1) ≅ O(p)`, `T^*x = x^p`; relative Frobenius of a smooth surface has rank `p² = r²`; `D` line, `[y:w]` degree 1 < 2 | a tilt of scale `p` over `k`, not a panel | C01 |
| §2.7(iii) field clause | `K = ℝ`; `K = ℂ`; `K = 𝔽_q` | ℝ: `H²(ℤ/2, ℂ^×) = ℝ^×/N(ℂ^×) = ℝ^×/ℝ_{>0} = {±1}`, `Br(ℝ) = {[ℝ], [ℍ]}`, `ℍ ↦ −1`. ℂ: both 0. `𝔽_q`: `Br = 0` (Wedderburn) and `H²(Ẑ, 𝔽̄_q^×) = 0` | identification holds at all three | F02 |
| §2.7(iii) generic-line clause on `Spec ℝ` | `g` with the class of `ℍ` | class `−1 ≠ 0` in `H²(Spec ℝ, 𝔾_m)`, so `g` is not a curvature; `H¹(Spec ℝ, 𝔾_m) = 0` (Hilbert 90) | new Check true | F02 |
| §3.2 route, named bundles | `P = Spec k[ε]/(ε²)` over a point, unit classes; Frobenius of `𝔸¹`, `p = 3`, `S` a point | first: `N₁`, `N₂` rank 1, `j^*N₁ = j^*N₂ = k`, `χ_P = 1 + 1 = 2 = dim k²`; second: `P = k[t]/(t³)`, three graded pieces, `χ = 3 =` rank of the bonus | both sides agree | C02 |

## Checks

Dependency check:

```text
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 215 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also run: `design.validate_plan` returns `[]` (8 layers, 38 targets, 55 tests, 0 gaps); `plan.json`
still round-trips in its `indent=1` form; the sign check on supplier ids (`depgraph.sign_problems`)
reports nothing, on the touched lines or on the whole README; `roadmaps resolve` finds no unresolved
cross-roadmap citation or Lean name.

No gate failures were listed for this round. This is a design: there is no `Suggested.lean`, so there
was no elaboration or `#check` binder comparison.

## For the maintainer

- New supplier edges: SchemeAndStackFoundations §2.15 (a new section of a supplier already on the
  list, on main) and the pinned Tau Ceti declaration `TauCeti.brauerCohomologyEquiv`. No new supplier
  roadmap, no supplier addition, no gap; the edge count is unchanged.
- Ownership: the field Brauer comparison is the pinned library's (its record is
  QuadraticFormInvariants §7B), and the étale–Galois comparison is SchemeAndStackFoundations §2.15's;
  this roadmap only composes them. Checked against main and the five open SchemeAndStackFoundations
  revisions; no other open pull request was searched for this object.
- No name changed, and no other roadmap cites this one.
