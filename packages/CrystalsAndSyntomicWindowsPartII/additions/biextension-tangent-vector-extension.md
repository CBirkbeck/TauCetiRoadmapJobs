### A4.15 The vector extension of a biextension

Let `X`, `Y` be commutative group schemes over a scheme `S`, `Y` smooth, `ω_Y` the dual of `Lie(Y)` and
`V(ω_Y)` its vector group, and let `B` be a biextension of `(X, Y)` by `𝔾_m` (A2.12). For `T → S` and
`x ∈ X(T)`, the row extension `1 → 𝔾_m → B_x → Y_T → 0` at `x` is that of A2.12 for the base change of `B`
to `T`; by A2.12 (2), the Baer sum of the rows at `x` and `x′` is the row at `x + x′`, through the first
partial law, and a morphism of biextensions identifies the rows with pull-backs of rows.

- (a) *The extension.* For `T → S` and `x ∈ X(T)` the row `B_x` is a `𝔾_m`-torsor over `Y_T`, so its
  tangent sequence at the origin, `0 → O_T → Lie(B_x) → Lie(Y_T) → 0`, is exact and Zariski-locally
  split. Define `G_B(T)` as the set of pairs `(x, σ)` with `σ` an `O_T`-linear splitting of that
  sequence. Prove that the Baer sums of the rows make `G_B` a sheaf of commutative groups, whose fibre
  over `x = 0` is `Hom(Lie(Y_T), O_T) = Γ(T, ω_Y ⊗ O_T)` by the canonical splitting of the row at `0`;
  that `G_B` is a commutative extension of `X` by `V(ω_Y)`, a `V(ω_Y)`-torsor over `X` trivial
  Zariski-locally on `X`, hence a scheme, affine and smooth over `X`; and that its formation commutes
  with base change in `S`.
- (b) *Functoriality.* For a biextension `C` of `(X′, Y′)` with `Y′` smooth, a morphism of biextensions
  `(1 × g)^*B → (f × 1)^*C` over an adjoint pair `(f : X → X′, g : Y′ → Y)` pulls the row of `B` at `x`
  back along `g` to the row of `C` at `f x`, and induces a homomorphism `G_B → G_C` over `f` whose map on
  the vector parts is the transpose of `dg : Lie(Y′) → Lie(Y)`.
- (c) *Factor sets.* Let `V` be a vector group over `S`, `P → X` a Zariski-locally trivial `V`-torsor and
  `μ` an isomorphism of `V`-torsors from the contracted product of `pr_1^*P` and `pr_2^*P` to `m^*P` over
  `X ×_S X`, symmetric and associative. Then `P` has exactly one structure of commutative group scheme
  for which `V → P → X` is an extension whose sum is `μ`.
- (d) *Groups with a locally free Lie algebra.* The statements of (a) hold, with `ω_Y` the dual of
  `Lie(Y)`, for every commutative group scheme `Y` over `S`, smooth or not, whose Lie algebra is a finite
  locally free `O_S`-module with `Lie(Y_T) = Lie(Y) ⊗ O_T` for every `T → S`: for example `α_p` and
  `μ_p` over an `𝔽_p`-scheme, whose Lie algebra is `O_S`.

Route. (a) A `𝔾_m`-torsor is smooth over its base with fibres `𝔾_m`, whence the exact tangent sequence,
split Zariski-locally because `Lie(Y)` is locally free. The tangent sequence of the row at `x + x′`, the
Baer sum of the rows at `x` and `x′` (A2.12 (2)), is the Baer sum of their tangent sequences (Tau Ceti
`CategoryTheory.ShortComplex.baerSum`, `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`), so
splittings add, associativity and commutativity being those of the first partial law of `B`; negatives
exist because each fibre of `G_B` over `X` is a torsor under the fibre over `0` and splittings exist
locally on `T`; representability by gluing the trivial torsors over an open cover of `X`
(SchemeAndStackFoundations §1.15). (b) The morphism of biextensions identifies the row of `C` at `f x`
with the pull-back along `g` of the row of `B` at `x` (A2.12 (2)), and splittings are pulled back
through it, with the transpose of `dg` on the vector parts. (c) The sum is `μ`; its zero is the one
point `e` of `P` over `0` with `μ(e, e) = e`, neutral by associativity; the negative of a point `a` over
`x` is the one point `b` over `−x` with `μ(a, b) = e`, the fibres being torsors under `V`. (d) The row
is a Zariski-locally trivial `𝔾_m`-torsor over `Y_T` whatever `Y` is, hence smooth over `Y_T`, so its
tangent sequence at the origin is exact; it splits Zariski-locally on `T` because `Lie(Y_T)` is locally
free; and by the hypothesis `Hom(Lie(Y_T), O_T) = Γ(T, ω_Y ⊗ O_T)`, the points over `T` of `V(ω_Y)`,
compatibly with base change. The rest of the route of (a) uses no smoothness of `Y`. For an abelian
scheme `X`, its dual `Y` and the Poincaré biextension, `G_B` and the universal vector extension `E(X)` of
A4.2 are both extensions of `X` by `V(ω_Y)`, and A4.2 gives a homomorphism of extensions `E(X) → G_B`.
*Needs:* A4.2, A2.12; SchemeAndStackFoundations §1.15.

**Checks.**

- `Y = α_p` over `𝔽_p`, `X = 0` and the trivial biextension: the row at `0` is `𝔾_m × α_p`, its tangent
  sequence is `0 → O → O² → O → 0`, and `G_B = 𝔾_a` by (d), although `α_p` is not smooth.
- `Y = μ_p` over `ℤ` does not satisfy the hypothesis of (d): its Lie algebra over a ring `R` is
  `{b ∈ R : pb = 0}`, which is `0` over `ℤ` and `𝔽_p` over `𝔽_p`, so it does not commute with base
  change.
- For the trivial biextension of any `(X, Y)`, `G_B = X × V(ω_Y)`, the split extension.
