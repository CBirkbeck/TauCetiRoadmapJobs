### 2.26 The two-lattice sequence

Let `X` be a Noetherian scheme, `S` a finite set of closed points of `X` with `U = X ∖ S` affine,
and `E` a quasi-coherent `O_X`-module. For `s ∈ S` let `Ô_s` be the completion of `O_{X,s}`,
`Ê_s = E_s ⊗_{O_{X,s}} Ô_s`, and `f_s ∈ Ô_s` an element that is a nonzerodivisor on `Ê_s` and whose
zero locus in `Spec Ô_s` is the closed point. A closed point `s′ ≠ s` is not a generisation of `s`,
so the preimage of `S` in `Spec Ô_s` is the closed point and the preimage of `U` is the punctured
spectrum `D(f_s)`; sections over `U` therefore give elements of `Ê_s[1/f_s]`. Prove
*twoLattice_exact*: the sequence
`0 → H⁰(X, E) → E(U) ⊕ ∏_s Ê_s → ∏_s Ê_s[1/f_s] → H¹(X, E) → 0`, whose first map is restriction
and germs and whose second map is the difference of the two natural maps, is exact and natural in
`E`. Prove *twoLattice_vanishing*: `H^i(X, E) = 0` for every `i ≥ 2`. Prove *twoLattice_coker*:
equivalently, `H¹(X, E)` is the cokernel and `H⁰(X, E)` the kernel of
`E(U) → ⊕_s Ê_s[1/f_s]/Ê_s`.

Route. The localisation triangle with supports in `S` (§2.7) gives the long exact sequence
`H^i_S(X, E) → H^i(X, E) → H^i(U, E) → H^{i+1}_S(X, E)`, and `H^i(U, E) = 0` for `i > 0` because
`U` is affine (§2.6). For each `s` choose an affine open `V_s ∋ s` with `V_s ∩ S = {s}`, by prime
avoidance for the finitely many other points; excision, the module comparison on `V_s` and flat
excision along the localisation at `s` (all §2.7) give `H^i_S(X, E) = ⊕_s H^i_{𝔪_s}(E_s)`. The
map `O_{X,s} → Ô_s` is flat with `O_{X,s}/𝔪_s = Ô_s/𝔪_sÔ_s`, so flat excision (§2.7; Stacks,
Lemmas 47.10.3, 47.9.7) gives `H^i_{𝔪_s}(E_s) = H^i_{𝔪̂}(Ê_s)`. The radical of `f_sÔ_s` is
`𝔪̂`, so this is local cohomology along `f_s`, computed by the extended Čech complex
`Ê_s → Ê_s[1/f_s]` (Stacks, Lemma 47.9.1 (0A6R)); since `f_s` is a nonzerodivisor on `Ê_s`, it
is `Ê_s[1/f_s]/Ê_s` in degree one and zero in the other degrees. So `H^i_S(X, E) = 0` for
`i ≠ 1`. This gives *twoLattice_vanishing* and the four-term sequence
`0 → H⁰(X, E) → E(U) → ⊕_s Ê_s[1/f_s]/Ê_s → H¹(X, E) → 0`, which is *twoLattice_coker*;
*twoLattice_exact* follows because `Ê_s → Ê_s[1/f_s]` is injective, and
naturality because every step is functorial in `E`.

*Needs:* §2.6, §2.7; Tau Ceti
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`.

**Checks.**
- *The line, untwisted.* For `X = ℙ¹_k`, `S = {∞}` and `E = O`, with `t` the coordinate on
  `U = 𝔸¹` and `u = 1/t` at `∞`, the middle map is `k[t] ⊕ k[[u]] → k((u))`, `t ↦ u^{−1}`. Its
  kernel is `k` and its cokernel `k((u))/(k[u^{−1}] + k[[u]])` is `0`, so `h⁰ = 1` and `h¹ = 0`.
- *The line, twisted.* For `E = O(−2·∞)`, `E(U) = k[t]` and `Ê = u²k[[u]]`. The kernel is `0`, and
  the cokernel `k((u))/(k[u^{−1}] + u²k[[u]])` is spanned by `u`, so `h¹ = 1`, as for `O(−2)`.
- *Two points.* On `ℙ¹` with `S = {0, ∞}`, `U = 𝔾_m` and `E = O`, the middle map is
  `k[t, t^{−1}] ⊕ k[[t]] ⊕ k[[u]] → k((t)) ⊕ k((u))`, with kernel `k` and cokernel `0`.
- *A double line.* For `X = {x² = 0} ⊂ ℙ²` and `S` the point `[0 : 1 : 0]` of the line, the ring
  of `U` is `k[t][x′]/(x′²)` with `x′ = x/w` and `t = y/w`, and at `S`, `Ô = k[[u]][x″]/(x″²)` with
  `u = w/y`, `x″ = x/y`, so `x′ = x″/u`, `t = 1/u` and `f_S = u`. The kernel is `k`, and both
  components of the cokernel vanish: `k((u)) = k[u^{−1}] + k[[u]]` and
  `k((u)) = u^{−1}k[u^{−1}] + k[[u]]`. So `χ(O_X) = 1`, as the sequence
  `0 → O_L(−1) → O_X → O_L → 0` for the reduced line `L` gives.
- *Affineness is needed.* For `X = ℙ¹`, `S = ∅` and `E = O(−2)`, the sequence would give `H¹ = 0`,
  but `h¹(O(−2)) = 1`; here `U = X` is not affine.
- *The elements `f_s` are needed.* Let `X` be the affine plane over `k` with a doubled origin, `S`
  the second origin and `E = O`. Then `U` is the first copy of `𝔸²`, which is affine, and
  Mayer–Vietoris for the two copies of `𝔸²` gives `H²(X, O) ≅ H¹(𝔸² ∖ {0}, O) ≠ 0`. Here
  `O_{X,s}` has dimension `2`, so by Krull's principal ideal theorem no `f_s ∈ Ô_s` cuts out the
  closed point.
