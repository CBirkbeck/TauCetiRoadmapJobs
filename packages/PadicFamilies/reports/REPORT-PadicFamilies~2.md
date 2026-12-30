Triage (claude) of REPORT-PadicFamilies~2 at c621a64
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/PadicFamilies/README.md`, §5.2 (Hida's ordinary
projector on definite quaternionic forms), defines `T₀(p) = [U_a (1 0; 0 p_p) U_a]` on
`H⁰(X(U_a), R)` and `e = lim T₀(p)^{n!}`, and states that `e` commutes "with pullback and trace
between levels `U_b ⊆ U_a`". The proof paragraph says that the double-coset identities of
Skinner–Wiles show that "the Hecke and level maps commute with `T₀(p)`", and two separate items
follow: `e` commutes with pullback `H⁰(X(U_a), R) → H⁰(X(U_b), R)`, and (the anchor) `e` commutes
with the trace `H⁰(X(U_b), R) → H⁰(X(U_a), R)`. The anchor is present unchanged on main. §5.3
builds the transition maps `T₂(U_b, 𝒪) → T₂(U_a, 𝒪)` from pullback, and §5.5 forms `H_∞(U)` along
pullbacks, so the pullback item is the one the roadmap is built on. The trace is the plain sum
`(tr φ)(x) = Σ_{u ∈ U_a/U_b} φ(xu)` (§5.2 and the Layer 5 *Uses* paragraph).

**The convention (checked in the source).** Skinner–Wiles, §3.1, (3.1), p. 29 (sw line 876–877) set
`[UgU′]f(x) = Σ f(x g_i⁻¹)` for `UgU′ = ⊔ U g_i`. So their `[U_a (1 0; 0 p_p) U_a]` is, in the
convention `f ↦ Σ f(x h_i)` over `UhU = ⊔ h_i U` of the pinned
`TauCeti/GroupTheory/DoubleCoset/WeightedPairing.lean`, the operator of `h = diag(1, p_p)⁻¹`, which
is `diag(p_p, 1)` up to the centre: `T₀(p) f(x) = Σ_j f(x (p j; 0 1))`, `j` modulo `p`. Skinner–Wiles,
§3.2, p. 31 (sw line 922–925), state that the inclusion of level `U_a` in level `V_b` is compatible
with `T₀(p)`. This is the normalisation the roadmap intends, and under it the pullback item is right:
the representatives `(p j; 0 1)` do not depend on the level, which I checked from
`U_a ∩ g U_a g⁻¹ = {b ≡ 0 mod p}` for `g = diag(p_p, 1)` (at `p` the group `U_a` is upper
unipotent modulo `p^a`).

**The trace item is false (my own computation).** Write `g = diag(p_p, 1)`, `h = g⁻¹`,
`q = #(𝒪_F/p)`, `T_a = [U_a g U_a]`, `T_a⁺ = [U_a h U_a]` (its adjoint for the stabiliser-weighted
pairing, Skinner–Wiles p. 34, sw line 1050–1052), `b = a + 1 ≥ 2`, `m = [U_a : U_b]`.
For a function `F` on `X(U_a)` put `(hF)(x) = F(xh)`.

1. `hF` has level `U_b`, since `h⁻¹ U_b h ⊆ U_a` (conjugation divides the lower left entry by `p`).
2. `T_b(hF) = q F`: the terms are `F(x (p j; 0 1) h) = F(x (1 j; 0 1)) = F(x)`.
3. `tr(hF) = (m/q) T_a⁺ F`: `u ↦ F(xuh)` is invariant under `U_a ∩ hU_ah⁻¹`, which has index `q` in
   `U_a` (lower left entry in `p^{a+1}`) and contains `U_b`.
4. For `f` of level `U_a` let `w = q·f|_{U_b} − h(T_a f)`. By 2 and the pullback compatibility,
   `T_b w = q T_a f − q T_a f = 0`. By 3, `tr w = (m/q)(q² − T_a⁺T_a) f`.

If the trace commuted with `T₀(p)`, then `T_a (tr w) = tr(T_b w) = 0`, that is
`T_a (q² − T_a⁺ T_a) = 0` on `H⁰(X(U_a), 𝒪)`. On a common eigenvector (`T_a v = αv`, `T_a⁺ v = α⁺v`)
this says `α(q² − αα⁺) = 0`. Over `ℂ` the operator `T_a⁺` is the Hermitian adjoint of `T_a`, so on an
automorphic constituent whose `U_a`-fixed vectors at `p` form a line, `α⁺ = ᾱ`, and the standard
local values are `|α|² = q` (ramified principal series of conductor the level) or `1` (twisted
Steinberg), never `q²`; only forms factoring through the reduced norm have `αα⁺ = q²`, and `e`
kills those. So the identity fails on every ordinary new eigenform. For `e` itself: with `α` a unit,
`e v = v` and `e w = 0` (as `T_b w = 0`), so `tr(e w) = 0` while `e(tr w) = (m/q)(q² − αα⁺) v ≠ 0`
over `𝒪`. I cross-checked with the classical case `Γ₀(p²) → Γ₀(p)`, `f` new of level `p`, weight 2,
`U_p f = af`, `a = ±1`: `w = f − a f(pz)` is killed by `U_p`, and `tr w = (p − 1/p) f ≠ 0`.

The same fact in adjoint form: pullback and trace are adjoint for the weighted pairings
(Skinner–Wiles p. 35, sw line 1070–1075), so "`T₀(p)` commutes with pullback" is equivalent to
"the trace commutes with `T₀(p)⁺`", not with `T₀(p)`. With the other normalisation (`diag(1, p_p)`
in the `Σ f(x h_i)` convention) the two roles swap; in no normalisation do both items of §5.2 hold.

**From the reporter (read as data).** The merged file
`TauCeti/GroupTheory/DoubleCoset/WeightedPairing/Transition.lean` (TauCeti commit `b4828eb`, newer
than the pin) states `TauCeti.levelTrace_adjointAlgEquiv_factorialIdempotent`:
`tr (e_t⁺ h) = (e_{t_U})⁺ (tr h)` for perfect weighted pairings at both levels and `V` of finite
index in `U`, with `t_U` the image of `t` under the transition map. I read the statement; it is the
corrected form above. Its companion `TauCeti.levelTrace_factorialIdempotent` gives the unadjointed
identity only under `V ∩ g⁻¹Ug ≤ g⁻¹Vg`, which fails for `T₀(p)` between distinct `p`-power levels
(the matrix `(1 0; p^b 1)`); I verified that failure by hand. The reporter's remarks on another
roadmap's §1.5 are outside this job and were not checked.

**The source.** Skinner–Wiles p. 35 (sw line 1068–1070) says the trace is compatible with the
actions of `t` and of its adjoint; the extraction is damaged there, but the definitions of
`M⁺_∞(U)` and `H⁺_∞(U)` on the same page use both compatibilities. The computation above shows
that only the adjoint one holds for `T₀(p)`; the roadmap inherited the slip.

## Correction

`TauCetiRoadmap/PadicFamilies/README.md`, Layer 5:

- **§5.2, statement.** Fix the normalisation explicitly: `T₀(p) f(x) = Σ f(x g_i⁻¹)` for
  `U_a (1 0; 0 p_p) U_a = ⊔ U_a g_i` (Skinner–Wiles (3.1)), equivalently, up to the centre,
  `f ↦ (x ↦ Σ_{j mod p} f(x (p j; 0 1)))`. Replace "with pullback and trace between levels" by:
  `e` commutes with pullback between levels `U_b ⊆ U_a`, `b ≥ a ≥ 1`; the trace commutes with the
  adjoint projector, `tr(e⁺ φ) = e⁺ tr(φ)`, where `e⁺ = lim (T₀(p)⁺)^{n!}` is the adjoint of `e` for
  the stabiliser-weighted pairings, at levels where those pairings are perfect.
- **§5.2, item "`e` commutes with the trace `H⁰(X(U_b), R) → H⁰(X(U_a), R)`"** (the anchor).
  Restate as: the trace `H⁰(X(U_b), R) → H⁰(X(U_a), R)` commutes with `e⁺` (and with `t⁺` for `t`
  in the Hecke algebra, through the transition map), at levels with perfect weighted pairings; it
  does not commute with `T₀(p)` or `e` for `b > a`. This is
  `TauCeti.levelTrace_adjointAlgEquiv_factorialIdempotent`. A check worth adding: for `b = a + 1`
  and `f` of level `U_a`, `w = q·f|_{U_b} − (T_a f)(· g⁻¹)` satisfies `T₀(p) w = 0` and
  `tr w = (m/q)(q² − T₀(p)⁺T₀(p)) f`.
- **§5.2, proof paragraph.** Replace "the Hecke and level maps commute with `T₀(p)`" by: pullback
  commutes with `T₀(p)` because the coset representatives are level-independent; the trace then
  commutes with `T₀(p)⁺` by the adjunction of pullback and trace; the operators away from `p` and
  the diamond operators commute with both.
- **§5.5.** The towers that are right as written are `H_∞(U)` (pullbacks, original action) and
  `M_∞(U) = lim_← eH⁰(X(U_a), 𝒪)⁺` (traces, adjoint action, underlying modules `e⁺H⁰`). The other
  two, `M⁺_∞(U)` along traces with the original action and `H⁺_∞(U)` along pullbacks with the
  adjoint action, rest on the false compatibility, as does the sentence "`e` is compatible with
  adjoints" if read as `e = e⁺`. They need transition maps that intertwine the other action (for
  instance the traces and pullbacks conjugated by the level-`p^a` involutions that exchange `T₀(p)`
  and `T₀(p)⁺` up to the centre), or to be dropped where only `M_∞(U)` and `H_∞(U)` are used. §5.6
  ("the identical argument for the adjoint Hecke action for `M⁺`") and §5.14 (`P⁺_𝔪`) follow that
  choice. This is a design decision for the person correcting the roadmap; I did not check which
  later sections need `M⁺_∞`.
- `TauCetiRoadmap/PadicFamilies/Suggested.lean` pins none of these statements; no change there.
