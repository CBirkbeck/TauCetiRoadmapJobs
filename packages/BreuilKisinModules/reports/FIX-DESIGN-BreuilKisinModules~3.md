# FIX-DESIGN-BreuilKisinModules~3: repair of the design review REV-DESIGN-BreuilKisinModules~2

Starting point: the design at 9a759d2 (`packages/BreuilKisinModules/design/README.md`, `plan.json`,
`sources.toml`); content main 2c9d1fd. I settled each finding on the mathematics, checking it against the
cached sources, FiniteFlatGroupsAndIntegralPadicHodgeTheory on main and the pins. Both findings are
confirmed. For F01 I applied a corrected repair, because the repair the review suggests is itself false.
Files changed: `design/README.md` and `design/plan.json`. `sources.toml` is unchanged: no new work is
cited.

## F01 (P1) — applied differently

Confirmed. `S` has the unique expansions `Σ_j b_j E^j/j!` (`b_j ∈ W[u]`, degree `< e`, `b_j → 0`). Take
`f = Σ_m p^{⌊m/2⌋}E^{p^m}/(p^m)! ∈ Fil¹S`. If `f = Eg`, then `g` has the coefficient `p^{⌊m/2⌋−m}` at
`j = p^m − 1`, which has unbounded denominators. So `Fil¹S_{K₀} ≠ E·S_{K₀}`, and the claimed
`S_{K₀}`-basis is wrong (DuLiu2026 lines 1006–1007).

**Why the suggested repair is wrong.** The review proposes `Fil^h 𝒟_𝔐 = ⊕_j (E^{−h}Fil^h S_{K₀})·α_j`.
That module is not even contained in `𝒟_𝔐`. On the review's first instance it gives
`Fil¹S_{K₀}e₁ ⊕ E^{−1}Fil¹S_{K₀}e₂`, which contains `(f/E)e₂ ∉ 𝒟_𝔐`. On the second instance it gives
`E^{−1}Fil²S_{K₀}e`, which is strictly larger than `Fil¹S_{K₀}e`. The true statement is a membership
test for elements of `𝒟_𝔐`.

3.2 (c): "and an `S_{K₀}`-basis of `Fil^h 𝒟_𝔐`" → "lie in `Fil^h 𝒟_𝔐`; every `x ∈ 𝒟_𝔐` is uniquely
`Σ y_j α_j`, `y_j ∈ E^{−h}S_{K₀}`, and `x ∈ Fil^h 𝒟_𝔐` iff every `y_j ∈ E^{−h}Fil^h S_{K₀}`". The route
now has a one-line proof of (c) (`y = E^{−h}Av`). The new non-basis Check uses `ℤ_p ⊕ ℤ_p(−1)`. The
`𝔖{−1}` Check was recomputed with `h = 2`. The plan's 3.2 statement and tests were updated to match.

Pattern: the 5.2 route (i) was the only consumer; see C02 below. No other passage equates `Fil^h S_{K₀}`
with `E^hS_{K₀}`. The `Fil^i = E^iA^{(2)}` of 4.1 and 4.2 concerns other rings and stays.

## F02 (P2) — applied

Confirmed. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.12 works through Kisin's contravariant
`V_𝔖`, and its Check gives the lattices of `ℚ_p(1)` `E`-height `1`. Gao's Definition 1.1.15 is covariant
(Gao2023 lines 216–219).

1.1: "in the sense of Gao …, and of … §R07.4.12; so `ℤ_p(1)` … not in that effective sense" → "in the
sense of Gao …; in the contravariant sense of §R07.4.12 it says that `T(−n)^∨ = V_𝔖(𝔑)` has finite
`E`-height … while in the sense of §R07.4.12 it is `ℤ_p(1) = V_𝔖(𝔖{−1})` that has `E`-height `1`." The
plan's 1.1 statement was updated to match. Other uses of §R07.4.12 (1.2 (b): `V_𝔖(𝔐(T)) = T^∨`, the 1.2
route) were already correct.

## Small corrections and format notes

- **C01, applied.** In 4.5 (b) the base change of `c` along `e_γ`, `W(L̂♭) ⊗_{ι₀} M ≅ W(L̂♭) ⊗_{γ∘ι₀} M`,
  is now stated as the inverse of the linearised action `a ⊗ m ↦ a·γ(m)`. A clause notes that Du–Liu label
  the two maps the other way round (DuLiu2026 lines 1502–1509, diagram (14) at lines 1586–1592). I kept
  4.3's order, `x ↦ [π♭]` and `y ↦ γ([π♭])`, because the Checks of 4.2 and 4.3 and the map `ι_st` depend on
  it. The same change was made in five more places: the 5.2 route (iii), both cases; 7.3 (b); the 7.3
  route ("the inverse of the linearisation of `τ` is a descent datum"); and the plan's 4.5 and 7.3
  statements. Witness: linearised `τ` on `M̂` goes from `𝔐 ⊗_{i₂} A^{(2)}_st` to `𝔐 ⊗_{i₁} A^{(2)}_st`,
  since `τ(x) = x(1 + 𝔶)` is the second map.
- **C02, applied, in corrected form.** The 5.2 route (i) now splits the terms. For `i ≤ h` it uses
  `γ_i(−ℓ_g/E)·E^iN^i(α_j)`, and for `i > h` it uses `(−ℓ_g/E)^i·γ_i(E)N^i(α_j)`, as in DuLiu2026 line 1018.
  These elements lie in `Fil^h 𝒟_𝔐`, so 3.2 (c) puts their coordinates in `E^{−h}Fil^h S_{K₀}`.
  The bound `E^{−h}Fil^h S ⊆ p^{−h}O_max` holds because `v_p(p^{j−h}/j!) ≥ −h`.
  I added one thing the review's wording leaves out: the series converges only if the denominators are
  bounded independently of `i`. That holds because, through `ι_S`, the `N^i(α_j)` stay in one `S`-lattice
  (`N_D` is nilpotent and `N(S) ⊆ S`).
  The powers of `ℓ_g/E` tend to `0` because `ℓ_g/E = c(g)·w·(log(1 + μ)/μ)` and `w^i = i!γ_i(w)`.
- **N01, applied.** 2.1, fourth Check: "`(φ ⊗ 1)(N) = N`" → "`(φ ⊗ 1)(N)` spans `N` over `ι₀(𝔖)`".
- **N02, applied.** 3.3 (b) now reads "Du–Liu, §3.1 (5)–(6), with `N` of the opposite sign, since their
  `N_S = u·d/du`" (DuLiu2026 line 933). The plan's 3.3 locator was updated the same way.
- **N03, no change needed.** I compared the headings "pinned at `1b1ccf4`" and "pinned at `2fd255d`" with
  `lake-manifest.json` (mathlib `1b1ccf4b08…`, TauCeti `2fd255d997…`) and with the plan's `baseline`. They
  agree.

## Checks

Dependency check (gate), run after the edits:

    candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 240 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. `roadmaps resolve` on the README finds no cross-roadmap citation and
no Lean name that is found nowhere. The README and plan contain no machine path, and `plan.json` parses.

There is no `Suggested.lean` at the design stage, so no `#check` elaboration pass was run. No Lean name was
added or removed. No supplier, gap or section citation changed. Ownership is unchanged: no new object is
stated. No source is missing, so no `needs-references.toml` was written.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 3.2 (c), 𝔖-basis | `ℤ_p`, `h = 1`; rank `0`; `h = 0` | `A = 1`, `B = E`, `Av ∈ E𝔖 ⟺ v ∈ E𝔖`; empty basis; `B = A^{−1}`, `Fil⁰ = 𝒟` | true |
| 3.2 (c), criterion | `ℤ_p ⊕ ℤ_p(−1)`, `h = 1`; `𝔖{−1}`, `h = 2`; `ℤ_p`, `h = 1`; `h = 0` | `y = (x₁/E, x₂/c)`, giving `Fil¹S_{K₀}e₁ ⊕ S_{K₀}e₂`; `y = s/(cE)`, `E^{−2}Fil² ∋ y ⟺ s ∈ Fil¹`; `y = v/E`, `Fil¹ = Fil¹S_{K₀}`; `E⁰Fil⁰ = S_{K₀}`, so `α` is a basis | true; agrees with the Checks of 3.1 and 3.2 |
| wrong variant "`α` is an `S_{K₀}`-basis" | `ℤ_p ⊕ ℤ_p(−1)`, `h = 1` | span `ES_{K₀}e₁ ⊕ S_{K₀}e₂`; `f ∈ Fil¹S`, `f/E` has coefficient `p^{⌊m/2⌋−m}` | excluded by the new Check |
| the review's formula `⊕(E^{−h}Fil^hS_{K₀})α_j` | the same instance | contains `(f/E)e₂ ∉ 𝒟_𝔐` | false, not used |
| `E^{−h}Fil^hS ⊆ p^{−h}O_max` | `p = 2`: `(j, h) = (2, 2), (4, 2)`; `j = h = 1` | `v₂(1/2) = −1`, `v₂(4/24) = −1`, `v_p(1) = 0`, all `≥ −h` | true |
| 5.2 (i), convergence | `i > h` terms; `D` with `N_D² = 0` | `γ_i(E) ∈ Fil^hS`; `N^i(α_j) ∈ p^{−c}(S ⊗_φ 𝔐)` uniformly; `(wv)^i = i!γ_i(w)v^i → 0` | true |
| 1.1, new clause | `ℤ_p(1)`, `ℤ_p(−1)`, `n = 0` | `V_𝔖(𝔖{−1}) = T(𝔖{−1})^∨ = ℤ_p(1)`, height `1` (§R07.4.12, Check); `T(𝔖{−1}) = ℤ_p(−1)` is effective for Gao; `ℤ_p(−1) = V_𝔖(𝔑)` would force `𝔑 = 𝔖{1}`, not effective | true |
| 4.5 (b), direction | `γ ∈ H_K`; `γ = τ` on `M̂` | identity, whose inverse is the identity (Check 1); `τ|_𝔖 = i₂`, so the linearisation runs `⊗_{i₂} → ⊗_{i₁}`, inverse to `c` | true |
| 2.1, Check 4 (N01) | `N = ι₀(𝔖)x`, `φ(x) = ax` | `(φ ⊗ 1)(N) = ι₀(φ(𝔖))x`, whose `ι₀(𝔖)`-span is `N` (`a ∈ ℤ_p^×`) | true |
| 3.3 (b), Du–Liu sign (N02) | `N_{DL} = −N` | `Σ N_{DL}^i γ_i(ℓ) = Σ N^i γ_i(−ℓ)` | agrees with (a) |

## For the maintainer

- No Lean name, layer id or section id changed. No other roadmap cites the changed sentences.
- Source issue, now recorded in 3.2 (c): Du–Liu's proof of Theorem 3.2.1 says that `α` is an
  `S[1/p]`-basis of `Fil^h`. It is not, but the theorem still holds through the coordinate criterion,
  with step (i) of 5.2 as now written.
- The review contains no instructions addressed to this job and no suspicious text.
