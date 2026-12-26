Triage (claude) of REPORT-FormalConnectionsOpers~2 at d72692a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FormalConnectionsOpers/README.md`, Layer 5, §5.1
(F5.1), present on main as in the commit the reporter read. The opening paragraph ends: "In rank
one the inhomogeneous term is projective; higher coefficients transform triangularly, not all as
primary tensor densities." Its third result bullet says which coefficients are meant: "The
infinitesimal action of `ε(t)∂_t` on the coordinate `q_i` of degree `d_i + 1` is
`ε q_i′ + (d_i + 1) ε′ q_i` plus lower-order corrections from the gauge, with the Schwarzian term
only in the degree-two coordinate." The coordinates `q_i` of degree `d_i + 1` are those of §4.3:
a homogeneous basis `p_i` of `V_can = ker(ad e)`, and the unique `N((t))`-gauge representative
`d + f + v(t)`, `v ∈ V_can((t))`; §5.2 builds `Fun Op` on the same `q_(i,j)`. The action is the
one §5.1 defines (substitute `t ↦ φ(t)`, rescale by `ρ^∨(φ′)`, reapply the Drinfeld–Sokolov
gauge). So the roadmap asserts that in the canonical coordinates the gauge step mixes
coordinates of different degrees. `Suggested.lean` pins nothing for this statement (no
occurrence of the Schwarzian or of a coordinate change there).

**Checked by hand: the gauge step mixes nothing.** Conventions of §4.3: `[h, e] = 2e`,
`[h, f] = −2f`, `[e, f] = h`, `h = 2ρ^∨`, `[ρ^∨, p_i] = d_i p_i`. Start from
`∂_t + f + q(t)`, `q = Σ q_i p_i ∈ V_can((t))`.

1. Substituting `t = φ(s)` gives `∂_s + φ′ (f + q(φ))`.
2. Gauge by `g = ρ^∨(φ′)`: `Ad_g f = (φ′)⁻¹ f`, `Ad_g p_i = (φ′)^(d_i) p_i`,
   `g′g⁻¹ = c ρ^∨` with `c = φ″/φ′`. Result: `∂_s + f + q̃ − c ρ^∨`, with
   `q̃ = Σ (φ′)^(d_i + 1) q_i(φ) p_i ∈ V_can((s))`.
3. Gauge by `exp(a e)`: `Ad f = f + a h − a² e` (using `[e, h] = −2e`), `Ad p_i = p_i` because
   `p_i ∈ ker(ad e)`, `Ad ρ^∨ = ρ^∨ − a e`, and the derivative term is `−a′ e`. Result:
   `∂_s + f + q̃ + (2a − c) ρ^∨ + (a c − a² − a′) e`. With `a = c/2` the `ρ^∨` term vanishes and
   the `e` coefficient is `c²/4 − c′/2 = −½ (c′ − ½c²) = −½ {φ, s}`.

The result `∂_s + f + q̃ − ½{φ, s} e` lies in `f + V_can((s))`, so by the uniqueness of the normal
form in §4.3 it is the canonical representative. Hence, for a homogeneous basis with `e` as a
member, `q_i ↦ (φ′)^(d_i + 1) q_i(φ)` for every `p_i ≠ e`, and the coordinate of `e` (degree two)
picks up `−½{φ, s}`. Linearising at `φ = t + ε`: `δ_ε q_i = ε q_i′ + (d_i + 1) ε′ q_i`, minus
`½ ε‴` on the coordinate of `e`, with no further terms. This agrees with the roadmap's own
rank-one formula in §5.4, `δ_ε q = ε q′ + 2ε′ q − ½ε‴`. The gauge is `exp((c/2) e)`, which
centralises `V_can`; there is nothing triangular. So the anchor sentence and the words "plus
lower-order corrections from the gauge" are false for the roadmap's coordinates.

**Checked in the source the roadmap cites.** Frenkel, *Langlands correspondence for loop
groups*, §4.2.4, equations (4.2-6)–(4.2-8), p. 114, and the sentence after them, pp. 114–115
(`Frenkel2007` lines 5077–5112): the gauge is the exponential of `½ (φ″/φ′) p_1` times the
`ρ^∨`-rescaling; `v_1` transforms with weight two and the term `−½{φ, s}`; `v_j`, `j > 1`,
transforms by `(φ′)^(d_j + 1)` alone, i.e. as a `(d_j + 1)`-differential; whence (4.2-9),
opers = projective connections × `⊕_(j ≥ 2)` of `(d_j + 1)`-differentials. This is the opposite
of "not all as primary tensor densities".

**From the reporter, as data.** The declarations `IsSl2Triple.operCoordChange_sum_tmul` and
`IsSl2Triple.operLieDeriv_laurentSeries_sum_tmul` are not in the pinned Tau Ceti (no
`operCoordChange` there). I read only the message of the merged commit `589e8248` of
`TauCetiProject/TauCeti` (pull request 20438 there), which describes the law
`q^φ = φ′ (φ′)^ρ (q(φ)) − ½{φ, X} e`; it matches the computation above. I did not elaborate
the Lean statements; the verdict rests on the hand computation and on Frenkel (4.2-6)–(4.2-8).

**One refinement beyond the report.** "The Schwarzian term only in the degree-two coordinate"
is right for simple `𝔤` (the degree-one part of `V_can` is the line of `e`). The roadmap's §4.3
allows semisimple `𝔤`, where that part has one dimension per simple factor; the Schwarzian term
is then a multiple of `e` only, so the basis must contain `e` and the other degree-two
coordinates are primary quadratic differentials. A triangular law is true for other coordinate
systems (the coefficients of the scalar operator of §5.3's Hessenberg elimination), which is
presumably where the sentence came from, but §5.1 states it for the `q_i`.

## Correction

`TauCetiRoadmap/FormalConnectionsOpers/README.md`, Layer 5, §5.1 (F5.1). Two items are
restated; nothing is deleted.

1. Last sentence of the opening paragraph. Replace "In rank one the inhomogeneous term is
   projective; higher coefficients transform triangularly, not all as primary tensor densities."
   by, in substance:

   After the rescaling the connection is `d + f + q̃ − (φ″/φ′) ρ^∨` with `q̃ ∈ V_can`, and the
   restoring gauge is `exp(½ (φ″/φ′) e)`, which centralises `V_can`. So, in a homogeneous basis
   `p_i` of `V_can` containing `e`, the action is diagonal:
   `q_i ↦ (φ′)^(d_i + 1) q_i(φ)` for `p_i ≠ e`, and the coordinate of `e` becomes
   `(φ′)² q_e(φ) − ½{φ, t}` (Frenkel, §4.2.4, equations (4.2-6)–(4.2-8), p. 114). The coordinate
   of `e` is a projective connection and every other `q_i` is a primary `(d_i + 1)`-differential,
   giving `Op_G ≅ Proj × ⊕_(p_i ≠ e) Ω^(d_i + 1)` (Frenkel, (4.2-9)–(4.2-10), p. 115). The
   coefficients of the scalar differential operator of §5.3 are a different coordinate system and
   do transform triangularly.

2. Third result bullet. Restate as:

   - The infinitesimal action of `ε(t)∂_t` on the coordinate `q_i` of degree `d_i + 1` is
     `ε q_i′ + (d_i + 1) ε′ q_i`, with the single extra term `−½ ε‴` on the coordinate of `e`
     (degree two); there are no other corrections from the gauge.

A suggested addition to the **Checks** of §5.1: for `𝔰𝔩₃` with `V_can = ⟨e, e²⟩` (degrees two
and three) and `φ = t + t²`, the degree-three coordinate of `(0, q_2)` is `(1 + 2t)³ q_2(t + t²)`
and the degree-two coordinate is `−½{φ, t} = 3/(1 + 2t)²`, independent of `q_2`.

Nothing else depends on the false clause: §5.2's `Fun Op` and §5.4's rank-one formula are
consistent with the corrected law, the phrase "triangularly" occurs nowhere else in the README
in this sense, and `Suggested.lean` has no statement to change.
