Triage (claude) of REPORT-FormalConnectionsOpers~3 at d72692a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FormalConnectionsOpers/README.md`, Layer 5, §5.1
(F5.1), at main:

- prose, last sentence: "In rank one the inhomogeneous term is projective; higher coefficients
  transform triangularly, not all as primary tensor densities."
- third result bullet (the anchor): "The infinitesimal action of `ε(t)∂_t` on the coordinate `q_i`
  of degree `d_i + 1` is `ε q_i′ + (d_i + 1) ε′ q_i` plus lower-order corrections from the gauge,
  with the Schwarzian term only in the degree-two coordinate."

The coordinates `q_i` are fixed by §4.3 of the same README: `p_i` is a homogeneous basis of
`V_can = ker(ad e)`, the exponents `d_i` are the eigenvalues of `ad(ρ^∨) = ad(h)/2` on it, and the
Drinfeld–Sokolov normal form is `d + f + Σ q_i(t) p_i`. §5.1 defines the action as: substitute
`t ↦ φ(t)`, rescale by `ρ^∨(φ′)`, reapply the unique Drinfeld–Sokolov gauge. So the bullet is a
statement about the `V_can`-coordinates, and it asserts nonzero gauge corrections mixing them (a
triangular law). `Suggested.lean` pins no statement of this law (no coordinate-change or
Schwarzian declaration occurs in it).

**Checked by hand: the gauge corrections vanish.** Start from `d/dt + f + q(t)`,
`q = Σ q_i p_i ∈ V_can((t))`, with `[ρ^∨, p_i] = d_i p_i`, `[ρ^∨, f] = −f`, `h = 2ρ^∨`.

1. Substituting `t = φ(s)` gives `d/ds + φ′ (f + q(φ))`.
2. Gauging by `ρ^∨(φ′)^(±1)` (the sign that restores the coefficient `1` of `f`) multiplies the
   grade-`j` part by `(φ′)^j` and adds the logarithmic derivative term, giving
   `d/ds + f + q̃ − c ρ^∨`, with `q̃ = Σ (φ′)^(d_i + 1) q_i(φ) p_i ∈ V_can((s))` and `c = φ″/φ′`.
3. Gauge by `exp(a e)` for a function `a`. Using `[e, f] = h`, `[e, h] = −2e`, `[e, q̃] = 0`:
   `Ad(exp(a e)) f = f + a h − a² e`, `Ad(exp(a e)) q̃ = q̃`,
   `Ad(exp(a e))(−c h/2) = −c h/2 + c a e`, and the derivative term is `−a′ e`. The result is
   `d/ds + f + q̃ + (a − c/2) h + (−a² + c a − a′) e`.
4. With `a = c/2` the `h`-term vanishes and the `e`-coefficient is
   `c²/4 − c′/2 = −(1/2)(c′ − c²/2) = −(1/2){φ, s}`, the Schwarzian
   `{φ, s} = (φ″/φ′)′ − (1/2)(φ″/φ′)²`.

The result `d/ds + f + q̃ − (1/2){φ, s} e` lies in `f + V_can((s))`, so by the uniqueness of the
Drinfeld–Sokolov gauge (§4.3) it is the normal form. Because `exp(a e)` centralizes `ker(ad e)`,
the gauge does not touch `q̃`: every coordinate transforms as
`q_i ↦ (φ′)^(d_i + 1) q_i(φ)`, except that `(1/2){φ, t}` is subtracted along `e`. Linearizing at
`φ = t + ε`: `δ_ε q_i = ε q_i′ + (d_i + 1) ε′ q_i`, and `−(1/2) ε‴` along `e`. There is no
further correction in any degree. This agrees with the roadmap's own rank-one formula in §5.2,
`δ_ε q = ε q′ + 2ε′ q − ½ε‴`, and with its check `q^φ(t) = a² q(at)` for `φ = at`.

Consequently both sentences are false as written for the coordinates the roadmap has fixed: the
higher coefficients are primary `(d_i + 1)`-differentials (the law is diagonal, not triangular),
and the phrase "plus lower-order corrections from the gauge" names terms that are zero. The final
clause (Schwarzian term only in degree two) is right, with the precision that it sits along `e`
itself: when the degree-one part of `V_can` has dimension greater than one (several simple
factors), only a homogeneous basis containing `e` isolates it in one coordinate; in a basis
`e_1, …, e_k` of per-factor nilpotents it appears in each `e_j`-coordinate, since `e = Σ e_j`.

**Source.** The description of opers as a projective connection together with
`(d_i + 1)`-differentials for `i > 1` is the content of Frenkel, *Langlands correspondence for loop
groups*, §4.2.4, pp. 112–113, which §4.3 of the README already cites for `V_can`. I rely here on
the computation above, not on a reread of that passage (the worker's extraction of the book was
not available in this job).

**The declaration named by the reporter (read as data, in the merged commit `589e824` of
`TauCetiProject/TauCeti`, file `TauCeti/Algebra/Lie/Oper/Coordinate.lean`; it is newer than the
pin and absent from the pinned Tau Ceti).** I read the statements, not only the names:

- `IsSl2Triple.operCoordChange_sum_tmul`: for `p i` in the `d i`-eigenspace of `ad((1/2) h)`,
  `operCoordChange φ (Σ u i ⊗ p i) = Σ substFormEquiv (d i + 1) φ (u i) ⊗ p i − ((1/2){φ, X}) ⊗ e`.
- `IsSl2Triple.operLieDeriv_laurentSeries_sum_tmul`: under the same hypothesis,
  `operLieDeriv a (Σ u i ⊗ p i) = Σ lieDerivForm (d i + 1) a (u i) ⊗ p i − ((1/2) a‴) ⊗ e`.
- `IsSl2Triple.normalForm_connectionPullback_eq_one_tmul_f_add_operCoordChange`: for
  `q ∈ R((X)) ⊗ ker(ad e)`, the normal form of the pullback of `d/dX + f + q` along `φ`, rescaled
  by `(φ′)^ρ`, is `d/dX + f + operCoordChange φ q`. This is what ties the formula to §5.1's
  definition of the action, and it matches steps 1–4.

These statements are the diagonal law derived above. What I take from the reporter is only the
pointer to these declarations; the remark in the account that a triangular law holds for other
coordinates (coefficients of the scalar differential operator) is plausible but was not checked
and is not needed for the verdict.

## Correction

`TauCetiRoadmap/FormalConnectionsOpers/README.md`, Layer 5, §5.1 (F5.1); two items are restated,
none deleted. No change to `Suggested.lean`, to §5.2 or to the checks of §5.1.

1. Prose, last sentence. Replace "In rank one the inhomogeneous term is projective; higher
   coefficients transform triangularly, not all as primary tensor densities." by a statement of
   this content: the gauge restoring the normal form after the rescaling by `ρ^∨(φ′)` is
   `exp((φ″/2φ′) e)`, which centralizes `V_can = ker(ad e)`; hence, in a homogeneous basis `p_i` of
   `V_can` containing `e`, the coordinate of `e` transforms as a projective connection and every
   other coordinate `q_i` transforms as a primary `(d_i + 1)`-differential (Frenkel, §4.2.4,
   pp. 112–113).

2. Third result bullet (the anchor). Restate as: for a homogeneous basis `p_i` of `V_can`
   containing `e`, the action of `φ` is `q_i ↦ (φ′)^(d_i + 1) q_i(φ)`, with `(1/2){φ, t}`
   subtracted from the coordinate of `e`; the infinitesimal action of `ε(t)∂_t` is
   `ε q_i′ + (d_i + 1) ε′ q_i`, with `(1/2) ε‴` subtracted from the coordinate of `e` and no other
   correction. The inhomogeneous (Schwarzian) term is along `e`, which has degree two.

Optionally the bullet may name the Tau Ceti declarations that now prove it,
`IsSl2Triple.operCoordChange_sum_tmul` and `IsSl2Triple.operLieDeriv_laurentSeries_sum_tmul`, once
the pin includes commit `589e824`.
