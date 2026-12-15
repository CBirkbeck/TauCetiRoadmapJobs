# FIX-PKG-HigherTeichmullerTheoryDictionary~2

Repair of the review REV-PKG-HigherTeichmullerTheoryDictionary (1 finding, 4 small corrections,
4 format notes). Files changed: `packages/HigherTeichmullerTheoryDictionary/README.md`,
`Suggested.lean` (binder names and one docstring clause), `sources.toml`, `additions.json`, the new
unit `additions/associated-coefficient-change-of-group.md`, and the `gaps` list of
`design/plan.json`. All nine items are applied, F01 differently from either of the review's two
options.

## F01 (P2) — applied differently

The review is right: SchemeAndStackFoundations §1.16 has no module structure. Conventions, 7.1,
7.2 and 8.1 now cite AutomorphicBundles §0.4 `associatedCoefficient`, which is on main: a finite
locally free sheaf of rank `rk V`, with pullback, maps, tensor products, base change and the
frame-torsor Check. The missing change of structure group and exactness are added as
AutomorphicBundles §0.11, a supplier addition.

Why the review's two options were not taken: rule 1 for additions says that when an owner on main
already states something, the roadmap cites it. AutomorphicBundles §0.4 states the sheaf over any
base, for flat affine groups and fpqc torsors, so neither a target here nor a new
SchemeAndStackFoundations section is right. What §0.4 does not state is
`P ×^G f^*V′ ≅ (P ×^G G′) ×^{G′} V′` or exactness in `V`. The README needs both:

- 7.1 functoriality uses `pushforwardTorsor`;
- 7.2 reads `E_σ ×^P k_χ` through `pushforwardTorsor χ E_σ` and `picEquiv` (§1.15), as the review
  suggested;
- 8.1 needs `E_σ ×^{P(λ)} V(λ)` to be a subbundle of `E ×^H V`;
- 9.1 pushes along `P(λ) → L(λ)`.

These statements are general facts about associated coefficients, so they go to the end of
AutomorphicBundles Layer 0 as `### 0.11`. They are recorded in `additions.json` and as a `gaps`
entry of `plan.json` (`validate_plan`: no errors).

Other places with the same pattern, all repaired: the Conventions entry now explains the
right/left torsor convention and why the torsor is affine (§1.1a); the 7.1 stack route
(`associatedCoefficient_baseChange`, §1.1 `qcoh_fpqc_descent`); the base-change item; the `𝔾_m`
and `GL_n`-adjoint Checks of 7.1; the 8.1 polystability subbundle; the 9.1 Rees projection; the
Needs and Dependencies lines of 7.1, 7.2, 8.1, 9.1 and Layers 7–8; Scope; and the supplier
contracts.

## C01 (small correction) — applied

4.3 now reads: "`ρ` is `P_Θ`-Anosov when, for some flow space `Γ̂` of `Γ`, …". A new cited item says
that, for `G` in GGKW17's class, the property does not depend on the flow space. GGKW17 works with
any space having the §2.1.3 properties and does not need their uniqueness (p. 13), and its Theorem
1.3, (1)⇔(3), uses no flow space.

Evidence: GGKW17 lines 579–580 ("we shall not need it") and 151–160 (Theorem 1.3).

## C02 (small correction) — applied

The source's class was added in each place:

- 3.2: GGKW17 Fact 2.18, with the class of §2.2, p. 14;
- 4.1: conjugation, for `G` in GGKW17's class;
- 4.3: GW12 Lemmas 3.1 and 3.3 and Corollary 3.4 "for semisimple `G`", and GGKW17 Theorem 1.3 for
  its class;
- 4.4: openness for GGKW17's class or semisimple `G`, with `GL_d(ℝ)` handled through `PGL_d(ℝ)`.

Conjugation invariance in 4.3 now has its own direct proof.

Evidence: GGKW17 lines 640–644 and GW12 line 475. `GL₂(ℝ)` is outside GGKW17's class, because
`Ad(diag(−1, 1))` is not in `PSL₂(ℝ) = Aut(𝔰𝔩₂(ℝ))⁰`, so the `PGL_d` sentence is needed.

## C03 (small correction) — applied

4.1 now says that KLP17 states its results for subgroups. The inequality makes the kernel of `ρ`
finite and makes `ρ(Γ)` discrete and URU, and hyperbolicity passes from `ρ(Γ)` to `Γ`, which is
quasi-isometric to it. 4.3 applies KLP17 to `ρ(Γ)` in the same way. An Anosov `ρ` has finite kernel
and discrete image because it is a quasi-isometric embedding (GW12, Theorem 5.3, p. 26).

Evidence: KLP17 lines 297–316; GW12 line 1177, on printed page 26.

## C04 (small correction) — applied

"They belong to a Part II of this roadmap …" → "They are outside this roadmap, and so is the
uniqueness … which … no roadmap owns." The review assumed that no roadmap owns the Hilbert metric,
but ProbabilisticAndMetricNumberTheoryPartII §3.3 (on main) owns the Hilbert distance on closed
salient cones. So the scope now says that `d_Ω` (DGK24, (2.1), p. 16) is half that distance.

Evidence (1-dimensional): for `C = (0, ∞)²`, `d_C((1, s), (1, t)) = log(t/s)`, while
`d_Ω = ½ log[0 : s : t : ∞] = ½ log(t/s)`.

## N01 (format note) — applied

4.1: "The sources read give no such statement … and none is made here" → "No such statement is made
here for other reductive targets or over non-archimedean fields." 4.3: "the sources read give no
converse" → "no converse is stated here".

## N02 (format note) — applied

In 3.2 and 4.1 the image of the uniformiser is now `ϖ`, matching Conventions: `IsCartanExponents R ϖ
g a` and `IsIntegralKAnosov R ϖ S k ρ`. In `Suggested.lean` the binders `π`/`ϖ` became `ϖ`/`ϖ₀`. By
the same pattern, the moduli morphism of 9.2 `π` → `ψ`. The `ProperCone` witness now uses
`{x₁ ≥ 0}` containing `±e₂`, in the basis `e₁, e₂`.

## N03 (format note) — applied

A new Check in 2.3 says: Mathlib's `StrictConvex ℝ` of the chart image, taken in `V`, fails as soon
as there are two points, because `{f = 1}` has empty interior in `V`. The notion here is
`StrictConvex` inside the hyperplane, which holds for `B` (the closed unit disc) and fails for
`Δ̄` (a closed triangle in the chart `x₀ + x₁ + x₂ = 1`).

## N04 (format note) — applied

4.4: "GW12, §5, Theorem 5.13" → "GW12, §5.3, Theorem 5.13, p. 28" (GW12 lines 1291–1296). The
`sources.toml` locator was updated with it.

## Checks run

- `lake env lean packages/HigherTeichmullerTheoryDictionary/Suggested.lean`, run from the content
  repository: exit 0, about 5 s. The only output is eight "declaration uses `sorry`" warnings (lines
  92, 127, 137, 147, 202, 209, 215, 225).
- `#check @name` for all 20 declarations, in one scratch copy elaborated once: every type is as
  before. The only change is the binder rename in `IsCartanExponents`, `IsIntegralKAnosov` and the
  two integral theorems (`{ϖ₀ : R} (hϖ₀ : Irreducible ϖ₀) {ϖ : Kˣ} (hϖ : algebraMap R K ϖ₀ = ϖ)`).
  No section binder was lost (`FiniteDimensional`, `Nontrivial`, `Finite ι`, `Finite κ`,
  `IsDiscreteValuationRing` and `IsFractionRing` are all present).
- Dependency check, `gate --depcheck … --movable`: `depcheck: 27 roadmaps, 118 edges, 0
  problem(s)`. There is no UPWARD or CYCLE line. The one new edge is to AutomorphicBundles, which is
  on main.
- Full gate on a scratch repository: every counter is 0 and the result is `OK`.
- Supplier-addition check, `additions.package_problems` with the worker's own code against main:
  `0 problems`. The unit applies at the end of AutomorphicBundles Layer 0 under the id 0.11, and the
  README cites `AutomorphicBundles §0.11`. That README mentions `§0.11` only after
  `ShimuraCompactifications`, so 0.11 is free.
- `roadmaps resolve`: only `CoarseGeometryOfGroupsDictionary §4.3` is flagged. That roadmap is a
  board package placed directly before this one, so this is the known false positive.
- `validate_plan` on `design/plan.json`: `[]`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `ProperCone` witness | `{x₁ ≥ 0}`; `{x₁ > 0} ∪ {0}` | `±e₂ = (0, ±1)`, `x₁ = 0 ≥ 0`: both in; the second set is not closed | holds; not salient | N02 |
| right action from §1.15's left action | `e·p := p⁻¹·e` | `(e·p)·q = q⁻¹p⁻¹·e = e·(pq)` | holds | F01 |
| `E_σ ×^P k_det = det F` | `(ηp, c)` against `(η, det(p_W)c)`, `p_W` the restriction of `p` to the span | `(ηp)(e₁)∧⋯∧(ηp)(e_r) = det(p_W)·η(e₁)∧⋯` | holds, matches §0.4's `(tg, v) ∼ (t, ρ(g)v)` | F01 |
| 7.1 `𝔾_m`, weight 1 | `E ≅ Isom(O, M)`, `[M] = picEquiv [E]` | §0.4 Check: frame torsor, `χ(g) = g` gives `M` | holds | F01 |
| 7.1 `GL_n`, adjoint | `𝔤𝔩_n ≅ kⁿ ⊗ (kⁿ)^∨` | `g(v f^T)g⁻¹` = action on `v ⊗ f∘g⁻¹` | `End(W)` | F01 |
| 7.1 `SL₂(ℝ)` push to `SL₂` | `SO₂ ≅ 𝔾_m`, `k²` with weights `±1` | §0.11 gives `E ×^{SO₂} k² = M ⊕ M⁻¹` | agrees with the existing Check | F01 |
| 7.1 `V = 0` | rank-0 bundle | the only section is `0` | a pair is a torsor | none |
| 7.2 degree via `picEquiv` | `GL_n`, `λ = diag(z1_r, 1)`; `λ = 0` | class of the frame torsor of `det F`, so `deg F`; trivial torsor, `O`, `0` | holds | F01 |
| 8.1 subbundle | `SL₂` on `k²`, `λ = diag(z, z⁻¹)` | `V(λ) = ke₁`, `E_σ ×^B ke₁ = M ⊆ W` with quotient `W/M` (exactness) | holds | F01 |
| 8.1 vortices against the new wording | `𝔾_m`, `V = k` weight 1, `n > 0`, `n < 0` | `V(nλ) = k` gives all sections; `V(−λ) = 0` gives `0 ∌ φ ≠ 0` | Check unchanged | none |
| 9.1 projection is equivariant | `SL₂` adjoint, `p = [[a, b], [0, a⁻¹]]` | `pHp⁻¹ = H − 2abE`, `pr₀ = H = ℓ(p)·H` | holds | F01 |
| §0.11 `c_f` well defined | `(tg, g′) ∼ (t, f(g)g′)` | `[t, ρ′(f(g)g′)v] = [tg, ρ′(g′)v]` | holds | addition |
| §0.11 wrong inverse | `𝔾_m`, `f = id`, weight 1, `(t·2, g′/2)` | `[t, g′⁻¹v]` against `[t, 4g′⁻¹v]` | not well defined; it is the Check | addition |
| §0.11 `χ = det` | frame torsor of `W` | `[η, c] ↦ c·η(e₁)∧⋯∧η(e_n)`, giving `det W` on both sides | holds | addition |
| 2.3 `StrictConvex` Check | `B` with `x₀ = 1`; `Δ̄` with `Σx_i = 1`; `dim V = 1` | `(±1, 0)` have midpoint `0`, interior in `ℝ²`, but `interior_V = ∅`; `(½, ½, 0)` lies on an edge; a singleton is vacuous | holds | N03 |
| 3.2 Fact 2.18 class | `SL₂(ℝ)`: `g₁ = diag(2, ½)`, `g₂ = g₁⁻¹`; `GL₂(ℝ)` | `‖0 − μ(g₁)‖ = √2 log 2 = ‖μ(g₂)‖`; `Ad(diag(−1, 1)) ∉ Aut(𝔰𝔩₂)⁰` | holds; qualifier needed | C02 |
| 4.1 KLP17 translation | `ℤ`, `diag(2, ½)`; `ℤ × ℤ/2` | `α(μ)/‖μ‖ = √2`; the kernel `ℤ/2` is finite and the image is `≅ ℤ` | holds | C03 |
| 4.3 "for some flow space" | finite `Γ`; `ℤ` | the only flow space is `∅`, so every `ρ`; `A = 1`, `a = 2 log 2` | Checks unchanged | C01 |
| 4.3 direct conjugation | `g = [[1, 1], [0, 1]]` | `gρ(1)g⁻¹ = [[2, −3/2], [0, ½]]`, eigenlines `ℝe₁` and `ℝ(1, 1) = g·ℝe₂` | holds | C02 |
| 4.4 `GL_d` through `PGL_d` | `ρ(1) = diag(4, 1)`; `[[4, ε], [0, 1]]` | image `[diag(2, ½)]`, `gap_1 = log 4` per step | holds; stays in the locus | C02 |
| Scope: Hilbert metric | `C = (0, ∞)²` | `d_C = log(t/s)`, `d_Ω = ½ log(t/s)` | factor `½` | C04 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SchemeAndStackFoundations §1.15 | yes | yes | `IsTorsor` with a left action `a : G × P → P` |
| Conventions, 7.1 | SchemeAndStackFoundations §1.16 | yes | yes | `contractedProduct`, `pushforwardTorsor` |
| Conventions, 7.1 | SchemeAndStackFoundations §1.1a | yes | yes | effective descent along a flat surjective lfp `p`, with a model affine over `S` |
| Conventions, 7.1, 7.2 | AutomorphicBundles §0.4 | yes | yes | the rank `rk V` sheaf for a right fpqc torsor under a flat affine group; `_pullback`, `_map`, `_tensor`, `_baseChange`; the frame-torsor Check |
| 7.1, 7.2, 8.1, Layer 8 | AutomorphicBundles §0.11 | addition of this package | yes | `c_f`, naturality, base change, exactness |
| 7.1 | SchemeAndStackFoundations §1.1 | yes | yes | `qcoh_fpqc_descent` |
| 7.2 | SchemeAndStackFoundations §1.15 | yes | yes | `picEquiv` and its frame-torsor inverse |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | the Hilbert distance on a closed cone with `C ∩ −C = {0}` in a real Banach space |

## For the maintainer

- **New supplier.** This roadmap now depends on AutomorphicBundles (§§0.4, 0.11). It is on main and
  at line 194 of `ORDER.txt`, so it is earlier, and the depcheck reports no problem.
- **Supplier addition.** The port must apply `AutomorphicBundles §0.11` ("Change of structure group
  and exactness of associated coefficients") at the end of its Layer 0, before `### Examples`. The
  unit has no `*Lean:*` line, matching that layer's units ("specified in the README only"), and adds
  no list line.
- **Names.** No declaration name changed; only binder names did (`π` → `ϖ`, `ϖ` → `ϖ₀`).
- **Questions for the author** (not findings; no definition changed). For disconnected `H` the
  README keeps `Z_V ⊆ X_*(Z)` without asking for `H`-fixedness, so in the `O(2)` Check `M ⊕ M⁻¹`
  with `deg M = 0` is α-stable. This extends GGM09's Lie-algebraic exclusion literally. A convention
  using `X_*(Z)^H` would make that bundle polystable and not stable, as Ramanathan's convention
  does. The choice is the human reviewers' (their scope item). The CoarseGeometryOfGroupsDictionary
  section numbers cited (§§1.2, 1.4, 2.1, 2.2, 3.1–3.3, 4.1, 4.3) are those of its package README;
  if its port renumbers them, these citations follow.
- **Source issue recorded.** BCGGO24's Definition 6.1 includes `s = 0` in the strict inequality.
  This is now noted in that source's `version_note`, next to the 8.1 Check that already discusses
  it.
- **Ownership checks.** I searched open pull requests and main by object (associated vector bundle,
  change of structure group, Hilbert metric/distance, polystable) with `roadmaps grep`. The only
  general change-of-group statements are RelativeFarguesFontaine §7.0, which works over `O_E` or
  `E` only, and VStackSheavesAndLisseCategories, which works on v-stacks. Neither covers a curve
  over an arbitrary field. No board package adds a §0.11 to AutomorphicBundles.
