# Review of AdelicAlgebraicGroups (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 259 changed lines since `d2ef351`. The three new units (§2.8 rational masses of compact open subgroups, §3.9 heights, fibres and volumes on parabolic quotients, §4.15 central characters of a Levi subgroup), the one changed statement (the archimedean condition in the admissible maximal compact subgroup of §3.1, with its new target and Check), the three new consumer rows and the new reference were each recomputed, checked against their sources at the locators, and resolved against the roadmaps they cite; no statement was found false or unsupported. Accepted, with no small correction and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous report had no findings and no small corrections; its format note at this head:

- N01 — not repaired: `PontryaginDual` still appears only on the *Needs* line of 4.15 ("*Needs:* AA.1.2; AA.2.1; AA.3.1; AA.3.4; Mathlib `PontryaginDual`"); written again as N01.

The folder differs from the head the previous review read only by what `main` has gained since (§1.6, §5.4 and a reference, which the merge of `main` brought in); the pull request's own change to the folder is the same 258 insertions and 1 deletion.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.8 compact open masses lie in `ℤ[1/p]`, positive | `G_m/ℚ_p`, `U = 1 + pⁿℤ_p`, `p = 2, n = 1`; `p = 3, n = 2`; `ω = p·dT/T` | `(1 − 1/p)/((p − 1)p^{n−1}) = p^{−n}`: `1/2`, `1/9`; scaled form `p^{−n−1}`: `1/4`, `1/27` | holds |
| 2.8, dimension 0 and a non-subgroup `W` | trivial group over `ℚ_2`, form `2`; `G_a/ℚ_p`, `W = ℤ_p^×` | `\|2\|_2 = 1/2`; `1 − 1/p ∈ ℤ[1/p] ∖ ℤ` | holds; "subset" not "subgroup" matters |
| 2.8 route: `W` is a finite union of cosets `gV` | `W = ⋃ w_iV_i`, `V = ⋂ V_i` | `xV ⊂ w_iV_iV = w_iV_i ⊂ W`; `\|ω\|(V) = \|f(1)\|·N·q^{−md}` | holds |
| 2.8 negative control over `ℝ` | `SO(2)`, `x dy − y dx = dθ` | mass `2π`, irrational | holds |
| 3.1 archimedean condition; Check on `n(x)O(2)n(−x)` | `GL₂/ℚ`, `x ≠ 0`, `diag(a, b)` | `n(−x)diag(a,b)n(x) = [[a, x(a−b)], [0, b]]`; orthogonal iff `a = b = ±1`; meets torus in `{±I}`, index 2 in `{diag(±1, ±1)}` | holds |
| 3.1 `K ∩ M_P(𝔸)` admissible; route at archimedean `v` | split torus `(ℝ^×)^r`; complex place `(ℂ^×)^r` | Cartan involution of a split real torus is inversion (unique maximal compact `{±1}^r`); at a complex place `z ↦ z̄^{−1}`; both invert positive reals, so fix `Cent(A_P)` | holds |
| 3.9 threshold comparison `Y_P^Q(t) ⊂ {d_P^Q > c·min(t, tⁿ)}` | `α = Σ n_β β`, `m = Σ_{β ∉ Δ_0^P} n_β ≥ 1` | `e^{α(H_0)} > c′ t^m`; `t ≤ 1`: `t^m ≥ tⁿ`; `t ≥ 1`: `t^m ≥ t` | holds |
| 3.9 Siegel sets of `P` cover | `g = nmk`, `m = μ p a k_M` | `g = μ ν n′ p a k′`, `n′p` in a compact subset of `N_0(𝔸)M_0(𝔸)^1`; `P = G` gives 3.4's covering | holds |
| 3.9 heights `n_P`; Check for `G_m/ℚ` | class of `t > 0`, translate by `a/b` coprime | finite part `\|ab\|`, real part `sqrt(a²t²/b² + b²/(a²t²))`; product `sqrt(a⁴t² + b⁴t^{−2}) ≥ sqrt(t² + t^{−2})` | holds; `n_P ≥ 1` since local norms ≥ 1 in 3.5 |
| 3.9 fibre bound; Check for `SL₂/ℚ`, `P = B`, `Q = G` | `Im γz > ε` | `\|cz + d\|² < y/ε`, so `c² < 1/(εy)`; count ≤ `(2/√(εy) + 1)(2√(y/ε) + 1)`, `O(ε^{−1})` as `y < 1/ε` when `c ≠ 0`; `P = Q`: one point | holds |
| 3.9 deep separation; both Checks | `ε ≤ 1`, `C = 1/ε`; `z = e^{iθ}`, `π/3 < θ < π/2` | `Im γz ≤ 1/(c²y) < 1/ε` for `c ≠ 0`; `Im z = Im(−z̄) = sin θ > √3/2`, real parts differ by `2cos θ ∈ (0, 1)` | holds; `C = ε` fails |
| 3.9 volumes `≍ e^{−2ρ_0(H_0(g))}` | `SL₂/ℚ`, `g_∞ = diag(y^{1/2}, y^{−1/2})`; `G = G_m` | `2ρ_0(H_0) = log y`, band area `∫ dx dy/y² ≍ 1/y`; `ρ_0 = 0`, constant volume; `ρ_0 = ρ_P + ρ_0^P` | holds |
| 4.15 (i) `Z_M(𝔸)/Z_M^0(𝔸)` compact | `Z_M = μ₂ × G_m`; unramified `v` | `Z_M^0(𝔸)` not open, yet `Z_M(F_v) = Z_M^0(F_v)Z_M(𝒪_v)` a.e. (both quotients ≅ Frobenius-invariant cocharacters), finite index elsewhere | holds |
| 4.15 (ii) affine lattice, finitely many orbits per point | `G_m/ℚ`; `GL₂ ⊃ T`, level 3; `Res_{E/ℚ}G_m`, `E = ℚ(√−5)`; `SL₂` | `k = 0`, one point; two orbits (`χ` mod 3) over one point; even `n`, rank 1, `h_E = 2` each; `c_M = 0`, finite | holds |
| 3.6 *Deep self-intersections* (cited by 3.9) | [BKT], Proposition 2.7(4), p. 9 | source: for fixed `U`, `W`, `t ≫ 0`, `γ𝔖 ∩ 𝔖 = ∅` for `γ ∈ Γ − Γ_P` | locator and statement agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 | ReductiveGroupsPartII, RG2.0 *smooth-group-analytic-charts* | yes, on `main` and at this head | yes: analytic charts on `G(K)` for smooth affine finite-type `K`-groups, `K` locally compact of characteristic zero, with `μ(O_K) = 1` and the normalized absolute value | covers the nonarchimedean characteristic-zero use of 2.8 |
| 3.1 | ReductiveGroupsPartII, RG2.3 *reductive-model* (§RG2.3.1) and *hyperspecial-vertices* (§RG2.3.3) | yes, on `main` and at this head | yes: integral points of a reductive `O`-model are hyperspecial; over a nonarchimedean local field hyperspecial subgroups are the `𝒢_x(O)` at hyperspecial vertices | covers `K_v = 𝓗(𝒪_v)` hyperspecial at almost all `v`; the archimedean clause the change rewrites uses RepresentationTheory/LieGroups, layer 9, not this supplier |
| 3.1 | ReductiveGroupsPartII, RG2.4 *iwasawa-parabolic-integral* (§RG2.4.4) | yes, on `main` and at this head | yes: for `x` special and `K = 𝒢_x(O)` or `𝒢°_x(O)`, `G(K) = KQ(K)` and `K ∩ Q(K) = (K ∩ M_Q(K))(K ∩ N_Q(K))` for every parabolic `Q ⊇ P`; integral form for a reductive model | covers `G(F_v) = P_0(F_v) K_v` and good position at finite `v`; nonarchimedean only, as 3.1 uses it |

- Downstream use: the quotient Harish-Chandra function of AutomorphicSpectralTheoryPartII §2.4, 4 clauses: `[G]_P` with its quotient measure → AA.3.9 (AA.2.2); admissible `K` and its Levi intersections → AA.3.1; Siegel sets of `P` → AA.3.9 (AA.3.4); `vol([g]U) ≍ e^{−2ρ_0(H_0(g))}` → AA.3.9 *parabolic-quotient-volumes*.
- Source locators checked against the text, 8: [Witte Morris], §19.4, Exercise 1, p. 402 (`witte-morris` line 16834); [Arthur], §8, pp. 37–38 (`arthur` lines 2030–2077) and §4, pp. 23–24 (lines 1270–1295); [BPCZ] §2.4, pp. 202–208, (2.4.1.3), p. 202 (`bpcz` line 869), Lemma 2.4.4.1 (3) and (4), p. 207 (lines 1044–1052), (2.4.5.23) and its proof, p. 208 (lines 1121–1132); [BKT], Proposition 2.7(4), p. 9 (`bkt` line 389).
- Internal targets the new units cite, opened at this head, 11: *split-centre-decomposition* (2.1), *Compact sets lift to a closed homogeneous quotient* (2.2), the gauge-form measure and *Weil's volume formula for integral points* (2.4), *Siegel sets cover*, *Siegel property*, *class-number-finite* and *Anisotropic groups have compact quotients* (3.4), *adelic-height* and *Comparison of heights* (3.5), *Deep self-intersections come from the parabolic* (3.6).
- Cross-roadmap citations resolved at this head, 6: ReductiveGroupsPartII RG2.0, RG2.3 and RG2.4 (table); AutomorphicSpectralTheoryPartII names §3.9 in the *Needs* lines of §§2.1–2.4 and §4.15 in those of §§4.1, 4.5, 4.7, 4.8; BorelRegulators §3.5 names §2.8. The three new consumer rows say this.
- The roadmap as a record: no layer, item or id removed or renumbered against the merge base; `Suggested.lean` is `main`'s, unchanged.
- Description against this head, sentences on this roadmap: the row "§2.8, §3.9, §4.15" of the table of new units; the changed definition in §3.1; the three consumer rows; the stated conflicts. Merge simulations at this head: #3027 one conflict, at the end of Layer 2; #4172 and #4628 one conflict each, in the downstream-consumer table; none of the three conflicts with `main` in this README. The pins named (Tau Ceti `f98bd9c`, Mathlib `9a422c5`) are those of the manifest.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared. No other roadmap, on `main` or at an open head, states the targets of §2.8, §3.9 or §4.15; AutomorphicSpectralTheoryPartII §§2.1–2.4 consume §3.9 for their weighted spaces.

Source independence: 7 passages compared with 3 sources (changed passages only: the opening of 3.9 and its four targets with [BPCZ] §2.4, the P-Siegel sets with [Arthur] §8, the archimedean paragraph of 3.1 with [Witte Morris] §19.4), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
