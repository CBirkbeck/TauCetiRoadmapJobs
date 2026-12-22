### 4.27 Connectedness of zero schemes of regular sections of ample line bundles

Let `k` be a field, `X` a connected proper `k`-scheme, `L` an ample invertible sheaf on `X` and
`s ∈ Γ(X, L)` a section that is a nonzerodivisor in every local ring of `X`. Prove:

- (a) if `depth 𝒪_{X,x} ≥ 2` at every closed point `x` of `X`, the zero scheme `Z(s)` of `s` is
  connected (Stacks, Varieties, Lemma 33.48.3 (0FD9), resting on the Enriques–Severi–Zariski
  vanishing of Lemma 33.48.2 (0FD8));
- (b) if `X` is projective, geometrically normal and geometrically connected over `k`, of dimension
  at least 2, then `Z(s)` is geometrically connected.

For (b), apply (a) over an algebraic closure `k̄`: `X_k̄` is normal and connected, hence integral,
of dimension at least 2, so its local rings at closed points have dimension at least 2 and, by
Serre's condition `(S_2)` (§4.13), depth at least 2; `L` stays ample, and `s` stays a nonzerodivisor
in every local ring after the flat base change.

*Needs:* §4.13; Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`.

**Checks.**
- Connectedness of `X` is needed: for `X = ℙ²_k ⊔ ℙ²_k`, `L = 𝒪(1)` on both copies and `s` a
  coordinate on each, `Z(s)` is two disjoint lines.
- The depth condition is needed: on a smooth projective curve (depth 1 at closed points), a
  section of an ample invertible sheaf of degree 2 with two simple zeros has zero scheme two
  points.
- On `ℙ²_k` with `L = 𝒪(2)` and `s = xy`, `Z(s)` is the pair of lines `x = 0`, `y = 0`, connected
  but not irreducible: (a) gives connectedness only.
