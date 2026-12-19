# Review of HigherLocalClassFieldTheoryFoundations (pull request #1813 at 4936ba9)
**Verdict:** needs changes

**Summary.** Changes are needed, all three in or about Layer 2 and all small: §2.1 says that `ρ_m` kills the second summand when `p ∤ m`, which is false (it is `∓m⁻¹ρ_m(dω, 0)`) and contradicts §2.3; the same section quotes a `p`-th power congruence that does not hold; and two headline theorems that can be written at the pins today (finite extensions, and `K_{n+1}(F)/p ≠ 0`) are missing from `Suggested.lean`. The route of §2.2, which is the roadmap's own, was checked step by step and holds. There are four small corrections and one format note, none blocking; one point is left for the human reviewers.

## R01 (P2) — For `p ∤ m` the symbol map `ρ_m` does not kill the second summand

In "Below the top" of 2.1 (line 302) the text says that for `0 < m < e'` and `p ∤ m`, "`ρ_m` factors through `Ω^{q−1}_k` … (it kills the second summand)". An implementer who proves this bullet as written proves something false, and Kato §1.1 and Fesenko §2.8 take the shape of `gr^m` from here.

The second summand is not killed. From `{1 + π^m x, −π^m x} = 0` one gets `m{1 + π^m x, π} = −{1 + π^m x, −x}`, so for `ω = x·dlog y_1 ∧ ⋯ ∧ dlog y_{q−2}`

    ρ_m(0, ω) = (−1)^{q+1} m⁻¹ · ρ_m(dω, 0),

that is, `ρ_m` kills the pairs `(dω, (−1)^q m ω)`, which is the map `θ` of [Bloch–Kato 1986, (4.5)(ii) and (4.7)] for `s = 0`. An instance: `F = ℚ_p{{t}}`, `p` odd, `q = 2`, `m = 1`, `ω = t`. Then `ρ_1(0, t) = {1 + pt, p} = −{1 + pt, t} = −ρ_1(dt, 0)`, and `ρ_1(dt, 0) ≠ 0` by the second Check of 2.3 (`gr^1 k_2(F) ≅ Ω^1_k`, spanned by the classes `{1 + px, t}`). So 2.1 as written contradicts 2.3.

The smallest change: replace the parenthesis by "its restriction to the first summand is already onto, and `ρ_m(0, ω) = (−1)^{q+1} m⁻¹ ρ_m(dω, 0)`", so that the isomorphism of 2.3 for `p ∤ m` is the one induced by the first summand. [Nakamura 2000, §4.2] states it in this form ("induces a surjection from `Ω^{q−1}_k`").

## R02 (P2) — The congruence `(1 + π^m x)^p ≡ 1 + pπ^m x^p` quoted in 2.1 is not true

In the symbol-maps bullet of 2.1 (line 301) the proof is said to run "with `(1 + π^m x)^p ≡ 1 + pπ^m x^p` modulo higher terms". No term `pπ^m x^p` occurs in the binomial expansion: the leading term is `π^{mp} x^p` when `m < e/(p − 1)`, it is `pπ^m x` when `m > e/(p − 1)`, and at `m = e/(p − 1)` it is `(a x + x^p) π^{e'}`. Instance: `K = ℚ_p{{t}}`, `p` odd, `m = 1`, `x = t`: `(1 + pt)^p ≡ 1 + p²t` modulo `p³`, not `1 + p²t^p`, and `t ≢ t^p` modulo `p`. Someone who follows the sketch derives the wrong relations at and below `e'`.

Replace it by the two congruences the source uses: `(1 + π^m x)^p ≡ 1 + π^{mp} x^p` modulo `π^{mp+1}` when `m(p − 1) < e` [Bloch–Kato 1986, (4.4)], and `(1 + π^{e/(p−1)} x)^p ≡ 1 + (a x + x^p) π^{e'}` modulo `π^{e'+1}` [proof of (5.1)].

## R03 (P2) — Two headline theorems can be stated at the pins and are absent from `Suggested.lean`

The summary lists six headline theorems; the Lean file states the first only. Its docstring explains the absence of the degree map, and says for the rest that Kato's norm and the norm residue isomorphism are not at the pins. Those are inputs of the proofs, not carriers of the statements. Two of the headlines need nothing beyond `IsHigherLocalField` and the pinned `TauCeti.MilnorK.degree`; the following elaborates against the pins with only the `sorry` warnings (with `IsHigherLocalField` as in the file):

    theorem finite_ext {n : ℕ} (h : IsHigherLocalField n F) (L : Type) [Field L] [Algebra F L]
        [FiniteDimensional F L] :
        ∃ _ : ValuativeRel L, ValuativeExtension F L ∧ IsHigherLocalField n L := sorry

    theorem top_ne_zero {n : ℕ} (p : ℕ) [Fact p.Prime] (h : IsHigherLocalField n F) [CharZero F]
        [CharP 𝓀[F] p] (ζ : F) (hζ : IsPrimitiveRoot ζ p) :
        ∃ x ∈ TauCeti.MilnorK.degree F (n + 1),
          ∀ y ∈ TauCeti.MilnorK.degree F (n + 1), x ≠ p • y := sorry

The first is the first half of 0.5, the second is 2.2. Add them (importing `TauCeti.RingTheory.MilnorK.Basic`), and let the docstring name what is then still not statable and why: the degree formula of 0.5 and `Gal(F^pur/F) ≅ Ẑ` (the chain `K_i` and `q` are not carried by the predicate), the degree map and its norm formula, and the graded quotients of 2.3.

## C01 — The exponent `ℓ` of the example `𝔽_p((t₁))(t₁^{1/ℓ})((t₂))` is used in two incompatible ways

The conventions (line 73) call this extension "unramified at the top", which needs the residue extension `𝔽_p((t₁))(t₁^{1/ℓ})/𝔽_p((t₁))` separable, so `ℓ ≠ p`. Section 0.5 (line 204) says inseparable extensions occur "in the Check", whose only example is the same field, which is inseparable only for `ℓ = p`. Say in the Check of 0.5 that `ℓ = p` is allowed and gives a purely inseparable extension, and in the conventions that `ℓ ≠ p`.

## C02 — The surface example of the summary names the wrong ring

The summary (line 6) says the two-dimensional fields include "the fraction fields of completed local rings of a surface at a point on a curve". Read as written this is `Frac Ô_{S,x} = Frac 𝔽_q[[u, v]]`, which is not a complete discretely valued field. The field of [Zhukov 2000, §1.1] is the fraction field of the completion, along the curve, of the localization of `Ô_{S,x}` at the curve. One more clause fixes it.

## C03 — Depth zero of 2.1 is already proved at the pin in integral form

The depth-zero bullet of 2.1 argues that `(λ_π, ∂)` has kernel `U^1` on `K_q(K)`. The pinned Tau Ceti has this for every `ℤᵐ⁰`-valued valuation: `Valuation.serreMap_eq_zero_iff_of_mem_degree` (in `TauCeti/RingTheory/MilnorK/PrincipalUnits.lean`) says that the kernel of `(λ_t, ∂_v)` on `K_{n+1}(F)` is `U¹·K_n(F)`. Name it in the bullet and under "From Mathlib and Tau Ceti", so that the target is the reduction modulo `p` and the surjectivity, not the kernel computation again. The pinned `TauCeti.MilnorK.dlog` (`DifferentialSymbol.lean`) is likewise the map of the last sentence of that bullet.

## C04 — `metadata.toml` lacks `core = true`

The file holds `topic = "math.NT"` only. A number-theory roadmap is core, and workers that choose a roadmap for themselves pass over one without the key. Add the line `core = true` after the topic.

## N01 — The uniqueness sketch of 0.1 covers residue fields of dimension at least one only

F. K. Schmidt's theorem is used for `𝓀[F]` of dimension `n ≥ 1`. For `n = 0` the statement in `Suggested.lean` also asserts uniqueness, which holds because a finite field has only the trivial valuation; one clause would say so.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `IsHigherLocalField`, uniqueness | `n = 0` (finite `𝓀[F]`); `n ≥ 1`; `ℚ_p` trivial relation | finite field: only trivial valuation, one relation; `n ≥ 1`: two inequivalent rank-one henselian valuations force separably closed, `F_d` exist | true | N01 |
| 0.1 dimension one | `ℚ_p`, `𝔽_p⸨X⸩`; `n = 0` inner clause | residue clause reduces to `Nonempty (ValuativeRel 𝓀) ∧ Finite 𝓀`; complete, discrete, finite residue ⇔ locally compact | true | none |
| 0.2 `K{{t}}`, `LaurentField` | `∑ p^i t^{−i}`, `∑ t^{−i}`; residue of `ℚ_p{{t}}` | first: `v(a_{−i}) = i → ∞`, in `ℚ_p{{t}}` not `ℚ_p((t))`; second: `v = 0`, in neither; residue `𝔽_p((t̄))` | true; Zhukov §1.1 Ex. 3 and Remark agree | none |
| 0.3 rank-`n` valuation, `R` | `t_2' = t_1t_2`; `1 + t_1`, `1 + t_1²`; `ℚ_p`, `ℚ_2` | `𝐯'(t_2) = (−1, 1)`; `1 + t_1 ∈ U_{(1,0)} ∖ U_{(2,0)}`; `2 ∉ R` for every `p` | true; README right where Zhukov is not (Source issues) | none |
| 0.4 classification | `char p` with given parameters; `X_1 ↦ X_1 + X_2` | coefficient field through the `p`-basis `t_1..t_{n−1}` exists and is unique; substitution converges, inverse `X_1 − X_2` | true | none |
| 0.5 finite extensions | `t₁^{1/ℓ}` example, `ℓ = p` and `ℓ ≠ p` | `e_1 = ℓ`, `e_2 = 1`, `f = 1`, degree `ℓ`; inseparable iff `ℓ = p` | true | C01, R03 |
| 0.6 `F_d`, `F^pur` | `ℚ_p(μ_ℓ)`; all `e_i = 1` extension of degree `f` | degree = order of `q` mod `ℓ`; contains `F_f` of degree `f`, so equals it | true; Fesenko §10.1 (A1) agrees | none |
| 1.1 degree map | `{t_1..t_n}`, `{t_2, t_1}`, `{θ, t_2..t_n}`, `L = F(t₁^{1/ℓ})` | `1`, `−1`, `v_{K_1}(θ̄) = 0`, `v_L{t_1,t_2} = ℓ = e_1e_2` | true | none |
| 1.2 norm | `n = 1`; `F_d/F`; `N ∘ i` | `v_F(Nx) = f v_L(x)`; `d·v`; `f∏e_i = [L:F]` both sides | true | none |
| 2.1 symbol maps | `ℚ_p{{t}}`, `q = 2`, `m = 1`, `ω = t`; `(1 + pt)^p` | `ρ_1(0,t) = −ρ_1(dt,0) ≠ 0`; `1 + p²t` vs claimed `1 + p²t^p` | two sentences false | R01, R02 |
| 2.1 depth zero, top | `q = 1`; `K = ℚ_p` | `kˣ/p ⊕ ℤ/p`; `e' = p/(p−1)`, only `m = 1`; `ℚ_pˣ/p = (ℤ/p)²` for `p` odd | true | C03 |
| 2.2 nonvanishing | `n = 1`, `n = 2`; `ℚ_p` without `μ_p` | `𝔽_p/(x^p − x) = 𝔽_p`; `λ(dlog t) = 1`, `λ(dt) = 0`; `k_2(ℚ_p) = μ_{p−1}/p = 0` | true; each step of the route checked | R03 |
| 2.3 graded quotients | reduction to `F(μ_p)`; `ℚ_p(μ_{p²}){{t}}`, `m = p` | form map `(ω_1, ω_2) ↦ (ū^m ω_1 + ū^m ω_2 ∧ dlog ū, e ū^m ω_2)` injective as `p ∤ e`; `e' = p²`, `k/k^p ≠ 0` | true | none |
| `isHigherLocalField_laurentField` | `n = 0`; `n ≥ 1` | residue field `≅ K`, relation transported | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | K2SymbolsBrauer §9.11 | yes | yes | residue, uniformizer last |
| 1.1 | K2SymbolsBrauer §9.15 | yes | yes | independence of the uniformizer |
| 1.1 | K2SymbolsBrauer §9.16 | yes | yes | last-slot normalization |
| 1.1 | K2SymbolsBrauer §9.18 | yes | yes | any embedding, `ord_w = e·ord_v` |
| 1.2 | K2SymbolsBrauer §10.24 | yes | yes | every finite extension |
| 1.2 | K2SymbolsBrauer §10.26 | yes | yes | `F` complete, no separability |
| 2.1 | K2SymbolsBrauer §5.4 | yes | yes | |
| 2.1 | K2SymbolsBrauer §9.11 | yes | yes | `λ_t` and `∂_v` |
| 2.1 | KTheoryFiniteLocalFields §3.0 | yes | yes | `dlog : K_n/p ≅ ν(n)`, every field of characteristic `p` |
| 2.2 | KTheoryFiniteLocalFields §3.0 | yes | yes | |
| 2.2 | KTheoryFiniteLocalFields §3.0a | yes | yes | `m` invertible; naturality from the sheaf comparison |
| 2.2 | ArithmeticGaloisDuality §R02.2.1 | yes | yes | discrete module, jointly continuous action |
| 2.2 | LocalFieldsRamificationPartII §2.2 | yes | yes | `D/I ≅ G_κ`, `D = G_K` for henselian `K` |
| 2.2 | K2SymbolsBrauer §10.24 | yes | yes | only through §10.25 |
| 2.2 | K2SymbolsBrauer §10.25 | yes | yes | its filtered-colimit part |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes | yes | |
| 2.2 | ProfiniteCohomology §11.9 | yes (this pull request) | yes | |
| 2.3 | DerivedDeRhamCohomology §0.23 | yes | yes | `[k : k^p] = p^d` gives `dim Ω^d = 1` |

- Source locators checked against the text: 21 (Zhukov §§1.1, 1.2, 1.3.1, 1.4.2; Fesenko §§6.4.1, 6.8.1, 10.1; Bloch–Kato (4.1)–(4.8), (5.1)–(5.3) with pp. 121–125 and references [11], [12]; Nakamura §§4.2, 4.4.1).
- Library declarations opened at the pin: 19 (among them `ValuativeRel.IsDiscrete`, `IsNontrivial`, `IsRankLeOne`, `IsNonarchimedeanLocalField`, `LaurentSeries.valued`, `spectralNorm_unique`, `TauCeti.MilnorK.degree`, `Valuation.milnorResidue`, `Valuation.milnorSpecialization`, `TauCeti.zHat`, `TauCeti.cohomologicalDimensionAt`).
- Cross-roadmap citations resolved on main and at this head: 18, all found; Kato §1.1 and Fesenko's citations of §§0.1–2.3 agree with the ownership stated here.
- Automatic checks: all passed; dependency check `0 problem(s)`, section check `0 finding(s)`, no change outside the pull request's own folders.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings only; the five elaborated types agree with the README; neither sorried theorem closes with `simp`, `rfl` or `infer_instance`.
- Downstream use: Fesenko §2.2 (descent of `v_F`), 3 clauses: `n`-dimensional local field → 0.1; `K_n(F)` → K2SymbolsBrauer §5.4; `v_F` → 1.1.
- Downstream use: Kato §1.1 (2)–(3) by embedding, 3 clauses: `K''` a `(d+1)`-dimensional local field → 0.1 with 0.5; filtration and `ρ_m` → 2.1 (after R01); isomorphism → 2.3.
- Downstream use: axiom (A2), `v_F ∘ N_{L/F} = f·v_L`, 3 clauses: `N_{L/F}` → K2SymbolsBrauer §10.24; `f(L/F)` → 0.5; identity → 1.2.

Overlap check: read QuadraticFormInvariantsPartII, LocalExplicitReciprocity, KTheoryFiniteLocalFields, NormResidueIsomorphism and ClassicalAdicEtaleCohomology §4.7; nothing shared (the last owns the sheaf filtration on nearby cycles over a perfect residue field, not the filtration of `K_q(K)/p` of a field).

Source independence: 12 passages compared with 4 sources, none shared; largest share Zhukov 2000, 10 of 30 locators; contents compared with Zhukov 2000 §1: independent (its §1.1 is split over 0.1–0.4 in another order, §§1.3–1.4 are not here).

Research link: Layers 0–1 are the setting of Fesenko's and Kato's higher local class field theory (Invitation to higher local fields, 2000, sections 1, 6, 10); Layer 2 is Bloch–Kato 1986, §§4–5, with the nonvanishing of Kato 1980. Rests on the README and the texts read.

Scope: mainstream mathematics — Bloch–Kato, Publ. Math. IHÉS 63 (1986), read at Numdam; Zhukov, Nakamura and Fesenko in Invitation to higher local fields, Geom. Topol. Monogr. 3 (2000), venue read from the chapters' headers. No cited work is the pull request author's. Lowest rung: Mathlib's valuative relations.

## Not verifiable

- Kato 1980 and Kato 1982: not readable legally from here; the README cites them only through Bloch–Kato and Nakamura, which were read.
- Serre, *Local Fields*, II §2, Proposition 3: no legal copy; the statement was checked as mathematics only.

## Source issues

- **Error** in Zhukov 2000 at §1.1, p. 6: the source says that when the first residue field has characteristic `p` the set of Teichmüller representatives is a field isomorphic to `K_0`; it should be closed under multiplication only, a field exactly when `char K = p`; affects nothing.

## For the human reviewers

- The proof route of 2.2 (README lines 328–377) is the roadmap's own and replaces Kato 1980, §1, Theorem 2, which nobody here could read; the statement is Kato's. Each step was checked as mathematics in this review.
