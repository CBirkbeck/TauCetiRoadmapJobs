# Roadmap: divisor classes on surfaces over finite fields

**Summary.** Let `k` be a finite field of characteristic `p`, `k̄` an algebraic closure and `ℓ ≠ p` a
prime. For a smooth projective variety `X` over `k`, the Kummer sequences give every line bundle on `X`
a class in `H²(X_k̄, ℤ_ℓ(1))`, and that class is fixed by the geometric Frobenius. The Tate conjecture
for divisors asks that these classes span the Frobenius-fixed part of `H²(X_k̄, ℚ_ℓ(1))`. This roadmap
builds the objects around that statement in characteristic `p` and states what follows from it: the
Frobenius-fixed classes of degree two, the Brauer group and the zeta function of a variety over a
finite field, and, for an abelian variety `A` over a global function field `K`, the Tate–Shafarevich
group over all places, the L-function with all its Euler factors, the regulator and the
leading-coefficient formula of Birch and Swinnerton-Dyer.

Write SurfaceTate(p) for the assertion that divisor classes span the Frobenius-fixed classes for
every smooth projective surface over every finite field of characteristic `p`, at every `ℓ ≠ p`. The
headline theorems are these.

- *Divisors and one-cycles.* Given SurfaceTate(p), for every smooth projective variety `X` over a
  field `K` finitely generated over `𝔽_p` and every `ℓ ≠ p`, `Pic(X) ⊗ ℚ_ℓ` maps onto the Galois
  invariants of `H²(X_{K^sep}, ℚ_ℓ(1))`, one-dimensional cycles span the invariants in degree
  `2 dim X − 2`, and over a finite field `Pic(X) ⊗ ℤ_ℓ` maps onto the invariants with `ℤ_ℓ`
  coefficients.
- *One surface.* If a smooth projective surface `Y` over `𝔽_q` satisfies the divisor statement at one
  `ℓ ≠ p`, then its Brauer group is finite, the pole of `ζ(Y, s)` at `s = 1` has order the Picard
  number of `Y`, and, when `Y` is geometrically connected, the Artin–Tate formula holds.
- *Birch and Swinnerton-Dyer.* Given SurfaceTate(p), for every abelian variety `A` over every global
  function field `K` of characteristic `p`, the group `Ш(A/K)` is finite, the order of `L(A, s)` at
  `s = 1` is the rank of `A(K)`, and the leading coefficient is `#Ш·Reg/(#A(K)_tors·#A^∨(K)_tors)`
  times `q^χ(B, Lie 𝒜)` times the product of the Tamagawa numbers.
- *The surface statement.* For every prime `p`, SurfaceTate(p) holds given a planar input `(P′)_p` on
  spectral points of tensors over `𝔽̄_p` and three joint statements: a rank-test exclusion, a
  construction of twisted bundles on a cross of curves from a Frobenius-fixed class outside the span
  of divisors, and a rank test built from those bundles.

The first three rest on published theorems (de Jong, Morrow, Ambrosi and Kahn; Tate and Milne; Artin,
Grothendieck, Kato and Trihan) applied to their hypotheses. The fourth is the deduction of a
machine-written, unrefereed manuscript. No statement here asserts the planar input or a joint
statement, whose only known proof is that manuscript's, and every statement that uses one names it.

MotivesAndAlgebraicCycles supplies the predicate "Tate in codimension p" and the passage from rational
to integral divisor Tate over finite fields. EtaleCohomologyFoundations supplies the Kummer classes,
adic cohomology and Galois actions. WeilConjectures and DeligneWeightsAndPurity supply the zeta factors,
purity and hard Lefschetz. NeronModelsAndSemistableAbelianVarieties, ArithmeticGaloisRepresentations
and HeightsRationalPointsAndObstructions supply Néron models, local Euler factors and function-field
heights. ArithmeticTensorPrices supplies the geometric prices, which give the planar input.

Layer 1 fixes the Kummer classes and the divisor predicates and proves the case of dimension at most
one. Layer 2 derives finiteness of the Brauer group, the pole order and the Artin–Tate formula from
the divisor statement on one variety. Layer 3 passes from surfaces to all varieties and to finitely
generated fields. Layer 4 builds `Ш`, `L(A, s)`, the regulator and the Birch–Swinnerton-Dyer predicate
over a global function field. Layer 5 proves finiteness of `Ш` and the formula given SurfaceTate(p).
Layers 6–8 state the planar input and the three joint statements. Layer 9 deduces SurfaceTate(p) from
them, and Layer 10 compares the two headlines of the manuscript's formal statement files with the
layers before it.

## Conventions

- **Finite fields and Frobenius.** `k` is a finite field of characteristic `p`, `q = #k`, and `k̄` an
  algebraic closure. Frob is the geometric Frobenius of `Gal(k̄/k)`, the inverse of `x ↦ x^q`. For a
  `k`-scheme `X`, `X_k̄ = X ×_k k̄`, and Frob acts on the cohomology of `X_k̄` by pullback along
  `id_X × Spec(Frob)`. Arithmetic Frobenius is its inverse. A vector is fixed by one iff it is fixed
  by the other, so the divisor predicates do not depend on this choice. The zeta factors use the
  geometric Frobenius.
- **Varieties.** A variety over a field is a separated scheme of finite type over it. *Smooth
  projective* means smooth and projective over the field, not necessarily connected or geometrically
  connected. A *surface* is a smooth projective variety whose connected components all have dimension
  two. The empty scheme is a smooth projective variety of every dimension. The prime `ℓ` is always
  different from `p`.
- **Cohomology.** `Hⁱ(X_k̄, μ_(ℓⁿ))` is étale cohomology on Mathlib's small étale site, as in
  EtaleCohomologyFoundations. `H²(X_k̄, ℤ_ℓ(1))` is the inverse limit over `n` and
  `H²(X_k̄, ℚ_ℓ(1)) = ℚ_ℓ ⊗ H²(X_k̄, ℤ_ℓ(1))`. The twist is by the roots of unity `μ_(ℓⁿ)`.
- **Picard and Brauer groups.** `Pic X` is the group of isomorphism classes of line bundles (Tau
  Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`). For `X` smooth over a field it is `CH¹(X)`.
  `Br(X)` is the torsion subgroup of `H²(X, 𝔾_m)`, the cohomological Brauer group of
  SchemeAndStackFoundations §2.22.
- **Zeta functions.** For `X` smooth projective over `𝔽_q`, `P_i(X, T) ∈ ℤ[T]` is the factor of
  WeilConjectures §3.2, `det(1 − T·Frob)` on `Hⁱ(X_k̄, ℚ_ℓ)`, and `ζ(X, s) = Z(X, q^(−s))` with
  `Z(X, T) = ∏_i P_i(X, T)^((−1)^(i+1))` (WeilConjectures §1.4).
- **Picard numbers.** `ρ(X)` is the rank of `Pic X` modulo numerical equivalence. For a surface
  this is the rank of the image of `Pic X` in the Néron–Severi group `NS(X_k̄)`.
- **Global function fields.** A global function field of characteristic `p` is a field `K` with
  `TauCeti.IsFunctionField 𝔽_q K` in which `𝔽_q` is algebraically closed. Equivalently `K = 𝔽_q(B)`
  for a smooth projective geometrically connected curve `B` over `𝔽_q`. Its places are the
  `TauCeti.Place 𝔽_q K`, equivalently the closed points `v` of `B`. `K_v` is the completion
  `TauCeti.Place.Completion`, `κ(v)` the residue field, `deg v = [κ(v) : 𝔽_q]` (`TauCeti.Place.degree`)
  and `q_v = q^(deg v)`. `K^s` is a separable closure and `G_K = Gal(K^s/K)`. For each place one
  embedding of `K^s` into a separable closure of `K_v` is fixed, which makes `G_(K_v)` a closed
  subgroup of `G_K`; another choice conjugates it.
- **Logarithms.** Heights use natural logarithms, with weight `log q_v` at `v`. Prices and spectral
  points of tensors use logarithms to base 2.
- **Conditional statements.** A statement that uses SurfaceTate(p), the planar input `(P′)_p` or a
  joint statement of Layers 7–8 has it as a hypothesis in its own text.

## Layer 1: Kummer classes fixed by Frobenius

This layer fixes the objects of the divisor statement over a finite field, relates the predicates to
MotivesAndAlgebraicCycles §7.2 and proves the statement in dimension at most one.

### 1.1 The adic groups, the Kummer class and Frobenius

Let `X` be smooth projective over `k`. Define `HZ(X) = H²(X_k̄, ℤ_ℓ(1))`, the inverse limit of the
finite groups `H²(X_k̄, μ_(ℓⁿ))` along the maps induced by `μ_(ℓ^(n+1)) → μ_(ℓⁿ)`, `ζ ↦ ζ^ℓ`, and
`HQ(X) = ℚ_ℓ ⊗_(ℤ_ℓ) HZ(X)`. The Kummer class `cl_X : Pic X → HZ(X)` is the limit over `n` of the
Kummer first Chern classes `Pic X → H²(X, μ_(ℓⁿ))` (EtaleCohomologyFoundations §0.9), followed by
pullback along `X_k̄ → X`. Frob acts on `HZ(X)` and `HQ(X)` as in the Conventions.

- `HZ(X)` is a finitely generated `ℤ_ℓ`-module and `HQ(X)` a finite-dimensional `ℚ_ℓ`-vector space.
  `HZ(X)` is the cohomology of the classical adic realization of the `μ_(ℓⁿ)` tower, and the limit has
  no `lim¹` term, the finite levels being finite (EtaleCohomologyFoundations §§F.3, F.4.2, F.4.4,
  F.4.5).
- `cl_X` is additive, natural for pullback along morphisms of smooth projective `k`-varieties, and
  compatible with the transition maps at every level.
- Every class `cl_X(L)` is fixed by Frob. The Galois group acts continuously on `HZ(X)` (§F.4.6 of
  EtaleCohomologyFoundations), so a vector of `HZ(X)` or `HQ(X)` is fixed by Frob iff it is fixed by
  all of `Gal(k̄/k)`.
- For a disjoint union `X = X₁ ⊔ X₂`, `HZ(X) = HZ(X₁) ⊕ HZ(X₂)` compatibly with `cl` and Frob.

*Needs:* EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4, F.4.5 and F.4.6; SchemeAndStackFoundations
§3.4; Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass`.

**Checks.**

- For `X = ℙ¹_k`, `HZ(X) = ℤ_ℓ`, generated by `cl(O(1))`, whose trace is `1`, and Frob acts trivially.
  On the untwisted group `H²(ℙ¹_k̄, ℤ_ℓ)` geometric Frobenius acts by `q` (MotivesAndAlgebraicCycles
  §2.7, Checks) and has no nonzero fixed vector, so a predicate written with untwisted cohomology
  would fail already for `ℙ¹`.
- For `X = Spec k′` with `k′/k` finite, `HZ(X) = 0`, since the second cohomology of a finite set of
  points over `k̄` vanishes.

### 1.2 The divisor predicates and Tate in codimension one

For `X` smooth projective over `k`, let `(C_ℚ)(X, ℓ)` say that the `ℚ_ℓ`-span of `cl_X(Pic X)` is the
Frob-fixed subspace of `HQ(X)`, and `(C_ℤ)(X, ℓ)` that the `ℤ_ℓ`-span of `cl_X(Pic X)` is the Frob-fixed
submodule of `HZ(X)`. For a prime `p`, SurfaceTate(p) says that `(C_ℚ)(S, ℓ)` holds for every finite
field `k` of characteristic `p`, every surface `S` over `k` and every prime `ℓ ≠ p`.

Prove: for `X` smooth projective over a finite field `k`,

- (a) `(C_ℚ)(X, ℓ)` holds iff `X` satisfies Tate in codimension one at `ℓ` in the sense of
  MotivesAndAlgebraicCycles §7.2, with `k^sep = k̄` and `G_k = Gal(k̄/k)`;
- (b) `(C_ℤ)(X, ℓ)` holds iff `CH¹(X) ⊗ ℤ_ℓ → H²(X_k̄, ℤ_ℓ(1))^(G_k)` is onto, the map being the Kummer
  class on `Pic X = CH¹(X)`;
- (c) `(C_ℤ)(X, ℓ)` implies `(C_ℚ)(X, ℓ)`, and `(C_ℚ)(X, ℓ)` implies `(C_ℤ)(X, ℓ)`.

Route. Each connected component of `X` is regular, so locally factorial (PurityForFlatCohomology §7.4),
and `Pic X → CH¹(X)` is an isomorphism (SchemeAndStackFoundations §§3.4, 5.1). In codimension one the
cycle class of MotivesAndAlgebraicCycles §2.7 is §2.4's `cycleClassFromChern` for the Kummer first Chern
class, and the leading-term formula there gives `cl[D] = c₁(O(D))`. Its `H²(X_k̄, ℤ_ℓ(1))` is the
derived limit of the finite levels, which is `HZ(X)` by §1.1. Frob-fixed and Galois-invariant vectors
agree by §1.1. This gives (a) and (b). For the first half of (c), let `y = x/ℓ^m` be Frob-fixed with
`x ∈ HZ(X)`. Then `Frob x − x` is torsion, hence killed by some `ℓ^N` (`HZ(X)` is finitely generated),
so `ℓ^N x` is Frob-fixed and lies in the `ℤ_ℓ`-span of `cl_X(Pic X)`. The second half is the target of
MotivesAndAlgebraicCycles §7.2 that over a finite field rational divisor Tate implies integral divisor
Tate, read through (a) and (b) (Kummer argument: CTS09, §2).

*Needs:* §1.1; MotivesAndAlgebraicCycles §§2.4, 2.7 and 7.2; SchemeAndStackFoundations §§3.4 and 5.1;
PurityForFlatCohomology §7.4; EtaleCohomologyFoundations §§F.3, F.4.2, F.4.4 and F.4.6.

**Checks.**

- `ℙ²` over `𝔽_p` satisfies `(C_ℤ)` and `(C_ℚ)`: `HZ = ℤ_ℓ`, spanned by the class of a line.
- Let `X` be an Enriques surface over `k`, `p ≠ 2`, and `ℓ = 2`. The torsion of `HZ(X)` is `ℤ/2`, the
  class of the canonical bundle `ω_X`, which is defined over `k`. So the Frob-fixed torsion lies in the
  `ℤ_2`-span of `cl_X(Pic X)`, as `(C_ℤ)` requires. A predicate that dropped torsion would not see
  this class.
- For `X = Spec k ⊔ Spec k` both groups are zero and both predicates hold.

### 1.3 Components, constant fields and finite extensions

Prove, for `X` smooth projective over a finite field `k`:

- (a) If `X = ⊔_i X_i` is the decomposition into connected components, `(C_ℚ)(X, ℓ)` holds iff
  `(C_ℚ)(X_i, ℓ)` holds for every `i`; likewise for `(C_ℤ)`.
- (b) If `X` is connected with field of constants `k′ = H⁰(X, O_X)`, then `X` is geometrically
  connected over `k′`, and `(C_ℚ)(X/k, ℓ)` holds iff `(C_ℚ)(X/k′, ℓ)` holds; likewise for `(C_ℤ)`. The
  `Gal(k̄/k)`-module `HZ(X/k)` is induced from the `Gal(k̄/k′)`-module `HZ(X/k′)`, and so is `HQ`.
- (c) For a finite extension `k″/k`, `(C_ℚ)(X_(k″), ℓ)` implies `(C_ℚ)(X, ℓ)`.

Route: (a) by the last bullet of §1.1. (b) `X ×_k k̄` is the disjoint union of the conjugates of
`X ×_(k′) k̄`, permuted transitively. Projection to the factor of the fixed embedding `k′ → k̄` maps the
`Gal(k̄/k)`-invariants of the induced module isomorphically onto the `Gal(k̄/k′)`-invariants of
`HZ(X/k′)`, and `cl_(X/k)(L)` to `cl_(X/k′)(L)` for the same group `Pic X`, so it carries `ℤ_ℓ`- and
`ℚ_ℓ`-spans onto spans. (c) `HQ(X_(k″)) = HQ(X)` with Frobenius `Frob^[k″:k]`, and a
Frob-fixed class `y = Σ a_i cl(L_i)` with `L_i` on `X_(k″)` gives `[k″:k]·y` as the class of the norm of
`Σ a_i L_i`. This is the finite-extension norm of MotivesAndAlgebraicCycles §7.2 (its API), read through
§1.2.

*Needs:* §§1.1–1.2; MotivesAndAlgebraicCycles §7.2.

**Checks.**

- `X = ℙ¹` over `𝔽_(q²)`, viewed over `𝔽_q`, is connected and not geometrically connected.
  `HQ(X) = ℚ_ℓ²`, Frob swaps the coordinates, the fixed part is the diagonal, and `cl(O(1)) = (1, 1)`
  spans it. Over the constant field `𝔽_(q²)`, `HQ = ℚ_ℓ` with trivial Frobenius. Integrally the fixed
  part of `HZ(X) = ℤ_ℓ²` is `ℤ_ℓ·(1, 1)`, which projects onto `HZ(X/𝔽_(q²)) = ℤ_ℓ`, so `(C_ℤ)` holds over
  both fields.

### 1.4 Dimension at most one

Prove that `(C_ℤ)(X, ℓ)` and `(C_ℚ)(X, ℓ)` hold for every smooth projective `X` of dimension at most
one over a finite field and every `ℓ ≠ p`.

Route. By §1.3 (a), (b) one may take `X` connected and geometrically connected over `k`. In dimension
zero `X = Spec k` and `HZ(X) = 0`. For a smooth projective geometrically connected curve the trace
(EtaleCohomologyFoundations §0.11, normalized as in MotivesAndAlgebraicCycles §2.7) gives
`HZ(X) ≅ ℤ_ℓ` with trivial Frobenius and `cl_X(L) = deg L`. A curve over a finite field has a divisor
of degree one (FunctionFieldArithmetic §0.2), so `cl_X` is onto `ℤ_ℓ`.

*Needs:* §§1.1–1.3; EtaleCohomologyFoundations §0.11; MotivesAndAlgebraicCycles §2.7;
FunctionFieldArithmetic §0.2.

**Checks.**

- A curve with no rational point but with closed points of degrees `2` and `3` has a divisor of degree
  `3 − 2 = 1`, so `cl_X` is onto `ℤ_ℓ`. If all closed points had even degree, the image for `ℓ = 2` would
  be `2ℤ_2`, and F. K. Schmidt's theorem is what excludes this.

### Examples

`ℙ¹` and `ℙ²` over `𝔽_q`; a conjugate pair of lines `ℙ¹_(𝔽_(q²))` over `𝔽_q`; an Enriques surface with
its canonical class at `ℓ = 2`.

### Dependencies

§1.1 uses EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4, F.4.5 and F.4.6, SchemeAndStackFoundations
§3.4 and Tau Ceti's line-bundle classes. §1.2 uses §1.1, MotivesAndAlgebraicCycles §§2.4, 2.7 and 7.2,
SchemeAndStackFoundations §§3.4 and 5.1, PurityForFlatCohomology §7.4 and EtaleCohomologyFoundations
§§F.3, F.4.2, F.4.4 and F.4.6. §1.3 uses §§1.1–1.2 and MotivesAndAlgebraicCycles §7.2. §1.4 uses
§§1.1–1.3, EtaleCohomologyFoundations §0.11, MotivesAndAlgebraicCycles §2.7 and FunctionFieldArithmetic
§0.2.

## Layer 2: Brauer groups and zeta functions of varieties over finite fields

This layer deduces, from the divisor statement on one variety over `𝔽_q`, the order of the pole of its
zeta function at `s = 1`, the finiteness of its Brauer group and, for a surface, the Artin–Tate formula,
with the flat and crystalline statements at `p` that these need.

### 2.1 The Picard number and the pole of the zeta function

Let `Y` be smooth projective over `𝔽_q`, of any dimension. Prove:

- (a) if `(C_ℚ)(Y, ℓ)` holds for one prime `ℓ ≠ p`, it holds for every prime `ℓ ≠ p` (MIL86, Proposition
  0.3, p. 300, and Remark 8.5, p. 347; TAT66, Theorem 5.2, p. 436, for surfaces);
- (b) `(C_ℚ)(Y, ℓ)` holds iff the multiplicity of `q` as a reciprocal root of `P_2(Y, T)` is `ρ(Y)`,
  equivalently iff `−ord_(s=1) ζ(Y, s) = ρ(Y)`; and when it holds, Frob acts semisimply on the
  generalized eigenspace of `HQ(Y)` for the eigenvalue `1` (MOR19, Proposition 4.1, (i) ⇔ (iv), and its
  proof, for `Y` geometrically connected; MIL86, Proposition 0.3 and Section 8; for surfaces TAT66,
  Theorem 5.2 (ii)–(iv), p. 436, MIL75, Theorem 4.1, p. 525, and OAI26TCD, §12.4, last paragraph, p. 61).

Route for (b). Both sides split over the connected components of `Y`, `P_2` being multiplicative and `ρ`
additive. A connected `Y` with field of constants `k′`, `#k′ = q^f`, is geometrically connected over
`k′`, and `P_2(Y/𝔽_q, T) = P_2(Y/k′, T^f)`, in which `q` has the multiplicity of `q^f` in `P_2(Y/k′, T)`;
with §1.3 (a), (b) this reduces (b) to `Y` geometrically connected, of dimension `d`. Write `V = HQ(Y)`,
`V′ = H^(2d−2)(Y_k̄, ℚ_ℓ(d − 1))`, `F` for Frob, `V_1` for the generalized eigenspace of `F` on `V` for
`1`, `C ⊆ V^F` for the `ℚ_ℓ`-span of `cl_Y(Pic Y)`, and `C′ ⊆ V′^F` for the span of the classes of
one-cycles on `Y`. Cup product and the trace give a perfect `F`-invariant pairing `V × V′ → ℚ_ℓ`, equal
to the intersection number on `C × C′` (MotivesAndAlgebraicCycles §§2.2 and 2.7). A numerically trivial
line bundle on `Y` has finite order (AlgebraicModuliForArithmeticGeometryPartII §2.12 (b)), so `cl_Y`
factors through the group `Num(Y)`, free of rank `ρ(Y)` (AlgebraicModuliForArithmeticGeometryPartII
§1.2); curves `Z_j` on `Y` with `det(D_i·Z_j) ≠ 0` for a basis `(D_i)` of `Num(Y)` show that
`C ≅ Num(Y) ⊗ ℚ_ℓ` and that no nonzero vector of `C` is orthogonal to `C′`. The twist divides the
eigenvalues of untwisted `H²` by `q`, so `dim V_1` is the multiplicity of `q` in `P_2(Y, T)`, and
`C ⊆ V^F ⊆ V_1`. If that multiplicity is `ρ(Y) = dim C`, the three spaces agree, which is `(C_ℚ)`.
Conversely let `C = V^F`. If `(F − 1)²u = 0`, then `c = (F − 1)u` lies in `V^F = C`, and
`⟨c, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0` for every `c′ ∈ C′`, so `c = 0`. Hence `V_1 = V^F`, `F` is the
identity there and `dim V_1 = ρ(Y)`. By purity (WeilConjectures §3.2) no `P_i` with `i ≠ 2` has `q` as a
reciprocal root, so this multiplicity is `−ord_(s=1) ζ(Y, s)` (WeilConjectures §1.4). Then (a) follows
from (b): the multiplicity does not depend on `ℓ` (WeilConjectures §3.2), and `ρ(Y)` does not involve
`ℓ`.

*Needs:* §§1.1–1.3; MotivesAndAlgebraicCycles §§2.2 and 2.7; AlgebraicModuliForArithmeticGeometryPartII
§§1.2 and 2.12; WeilConjectures §§1.4 and 3.2.

**Checks.**

- `ℙ²`: `ρ = 1` and `P_2 = 1 − qT`. `ℙ¹ × ℙ¹`: `ρ = 2` and `P_2 = (1 − qT)²`.
- For an ordinary elliptic curve `E` over `𝔽_q` with Frobenius eigenvalues `α, ᾱ`, the surface `E × E`
  has `P_2 = (1 − qT)²·(1 − α²T)(1 − ᾱ²T)(1 − qT)²`. Here `α² ≠ q`, so `q` has multiplicity `4`, and
  `ρ(E × E) = 2 + rank End(E) = 4`.
- `Y = ℙ²` over `𝔽_(q²)`, viewed over `𝔽_q`, has `ζ(Y, s) = ζ(ℙ²/𝔽_(q²), s)`, with the factor
  `1 − q^(2−2s) = (1 − q^(1−s))(1 + q^(1−s))`, so the pole at `s = 1` is simple, and `ρ(Y) = 1`. The
  geometric Picard number `ρ(Y_k̄) = 2` would give the wrong order: the theorem uses `ρ(Y)`.

### 2.2 Finiteness of the Brauer group

Let `Y` be smooth projective over `𝔽_q`, of any dimension. Prove: if `(C_ℚ)(Y, ℓ)` holds for one prime
`ℓ ≠ p`, then `H²(Y, 𝔾_m)` is finite. In particular `Br(Y)` is finite, its `p`-primary part included
(MIL86, Lemma 9.1 for `r = 1`, p. 349, with the corrections of MIL88, §8, p. 100; as used in OAI26TCD,
Lemma 13.1, p. 62). For the part prime to `p` see also TAT66, Theorem 5.2, p. 436, and for surfaces in
characteristic `≠ 2` MIL75, Theorem 4.1, p. 525. The route uses Gabber's theorem, stated here as part of
this section in the case used: for `Y` smooth projective over the finite field `𝔽_q` of characteristic
`p` and all but finitely many primes `ℓ ≠ p`, the groups `Hⁱ(Y_k̄, ℤ_ℓ)` are torsion-free for every `i`
(GAB83, the theorem of the note; applied in MIL86, proof of Proposition 6.3, p. 333).

Route. `H²(Y, 𝔾_m)` is torsion, `Y` being regular, and is the product of its values on the connected
components, which do not depend on the base field; by §1.3 (a), (b) take `Y` geometrically connected. For
every `ℓ ≠ p`, `(C_ℤ)(Y, ℓ)` holds (§§2.1 (a) and 1.2 (c)); with the Kummer sequences
(SchemeAndStackFoundations §2.11) and the Hochschild–Serre sequence (SchemeAndStackFoundations §2.15) it
makes `Pic(Y) ⊗ ℤ_ℓ → H²(Y, ℤ_ℓ(1))` onto, so the `ℓ`-adic Tate module of `H²(Y, 𝔾_m)` is zero. The
`ℓ`-primary part is of cofinite type, `H²(Y, μ_ℓ)` being finite (EtaleCohomologyFoundations §F.3), hence
finite; it is the torsion of `H³(Y, ℤ_ℓ(1))`, which vanishes for all but finitely many `ℓ` by Gabber's
theorem and MIL86, Lemma 6.1, Proposition 6.3 and Corollary 6.4. At `p`, §§2.1 (b) and 2.4 (d) make the
crystalline Chern class onto `H²_crys(Y)^(F = p)`; with §2.4 (b), (c) and the Hochschild–Serre sequence
this gives `rank H²(Y, ℤ_p(1)) = ρ(Y)` (MIL86, Lemma 6.2, for the connected part over `k̄`). The fppf
Kummer sequence (SchemeAndStackFoundations §2.11) gives
`0 → Pic(Y) ⊗ ℤ_p → H²(Y, ℤ_p(1)) → T_p H²(Y, 𝔾_m) → 0`, so `T_p H²(Y, 𝔾_m) = 0`, and the `p`-primary
part, of cofinite type by §2.4 (a), (b), is finite.

*Needs:* §§1.2, 1.3, 2.1 and 2.4; SchemeAndStackFoundations §§2.11, 2.15 and 2.22;
EtaleCohomologyFoundations §F.3.

**Checks.**

- `Br(ℙ²_(𝔽_q)) = 0`. In dimension zero, `H²(Spec 𝔽_q, 𝔾_m) = Br(𝔽_q) = 0`, in agreement with Tau
  Ceti's `TauCeti.subsingleton_brauerGroup_of_finite`.
- For elliptic curves `E`, `E′` over `𝔽_q` with traces `a ≠ b`, §2.3 gives `#Br(E × E′) = (a − b)²`, a
  finite square.

### 2.3 The Artin–Tate formula

Let `Y` be a smooth projective geometrically connected surface over `𝔽_q` such that `(C_ℚ)(Y, ℓ)` holds
for one `ℓ ≠ p`. Let `N` be the image of `Pic Y` in `NS(Y_k̄)`, the group `Pic(Y_k̄)` modulo algebraic
equivalence (MotivesAndAlgebraicCycles §0.4), so that `ρ(Y)` is the rank of `N`. Let `D₁, …, D_ρ ∈ N`
lift a basis of `N/N_tors`, and put `α(Y) = χ(Y, O_Y) − 1 + dim Pic⁰`, where `dim Pic⁰` is the dimension
of the Picard variety of `Y`. Prove

    lim_(s→1) P_2(Y, q^(−s)) / (1 − q^(1−s))^ρ(Y)  =  #Br(Y) · abs(det(D_i·D_j)) / ( q^α(Y) · (#N_tors)² ).

Locators: the formula is TAT66, §4, Conjecture (C), p. 426; MIL75, Theorem 6.1, p. 528, proves it for
`p ≠ 2`; in every characteristic it is MIL88, Proposition 6.4, p. 94 (MIL86, Theorem 0.2, p. 299, with
the corrected exponent) for `r = 1`, whose terms MIL88, Remarks 6.5 and 6.7, pp. 94–95, identify with
those of TAT66's Conjecture (C), with MIL86, Proposition 9.2, p. 350, for the determinant; OAI26TCD,
Corollary 14.1 and its proof, pp. 74–76, states this form. The sign `(−1)^(ρ−1)` of `det(D_i·D_j)` is the
Hodge index theorem (SchemeAndStackFoundations §5.10).

Route. The hypothesis of MIL88, Proposition 6.4, for `r = 1` is that for every prime, `p` included,
Frobenius is semisimple on the generalized `1`-eigenspace of `H²(Y_k̄, ℚ_ℓ(1))`: this is §2.1 (b) for
`ℓ ≠ p` and §2.4 (c), (d) at `p`. Its right side is built from the torsion of `H³(Y, Ẑ(1))`, the torsion
of the Galois invariants of `H²(Y_k̄, Ẑ(1))`, the determinant of the cup product `ε²` with the Frobenius
class, and `q^(α₁(Y))`. By §2.2 and the Kummer sequences (SchemeAndStackFoundations §2.11) the first
torsion group is `Br(Y)`. Over `k̄` the Kummer sequences make the torsion of `H²(Y_k̄, ℤ_ℓ(1))` that of
`NS(Y_k̄) ⊗ ℤ_ℓ`, and `N` is the group of Galois invariants of `NS(Y_k̄)` (`Br(𝔽_q) = 0`, and Lang's
theorem for the Picard variety, ReductiveGroupsPartII §RG2.3.7), so the second is `N_tors`. Since
`Pic(Y) ⊗ ℤ_ℓ → H²(Y, ℤ_ℓ(1))` is onto for every `ℓ` (§2.2) and `N/N_tors` is `Num(Y)`
(AlgebraicModuliForArithmeticGeometryPartII §2.12), MIL86, Proposition 9.2, gives `abs(det(D_i·D_j))` for
the determinant; and `α₁(Y) = χ(Y, O_Y) − 1 + dim Pic⁰` (MIL88, Remark 6.5).

*Needs:* §§1.2, 2.1, 2.2 and 2.4; MotivesAndAlgebraicCycles §0.4; SchemeAndStackFoundations §§2.11 and
5.10; ReductiveGroupsPartII §RG2.3.7; AlgebraicModuliForArithmeticGeometryPartII §2.12; WeilConjectures
§3.2.

**Checks.**

- `ℙ²`: the left side is `1`; `Br = 0`, `D₁` a line with `D₁² = 1`, `N_tors = 0` and `α = 1 − 1 + 0 = 0`,
  so the right side is `1`.
- Let `E`, `E′` be elliptic curves over `𝔽_q` with traces `a ≠ b`, so not isogenous, and
  `Y = E × E′`. Then `ρ = 2`, `N = ℤ²` with intersection matrix `((0, 1), (1, 0))`, of absolute
  determinant `1`, and `α(Y) = 0 − 1 + 2 = 1`. The four products of Frobenius eigenvalues give the left
  side `∏_(i,j)(1 − α_iβ_j/q) = q^(−4)·q²·Res(x² − ax + q, x² − bx + q) = q^(−4)·q²·q(a − b)² = (a − b)²/q`,
  so `#Br(Y) = (a − b)²`. With `q^α(Y)` in the numerator instead, `#Br(Y)` would be `(a − b)²/q²`, not an
  integer when `a − b = ±1`: the exponent belongs in the denominator.

### 2.4 The p-adic side: logarithmic Hodge–Witt and crystalline divisor classes

Let `Y` be smooth projective over `k = 𝔽_q`, `q = p^m`, of pure dimension `d`. Write `W = W(k)`,
`K₀ = W[1/p]`, `H^i_crys(Y) = H^i_crys(Y/W) ⊗_W K₀` with its `σ`-semilinear absolute Frobenius `F`, and
`W_nΩ^r_(Y,log)` for the logarithmic Hodge–Witt sheaves of CrystallineCohomology §CR.4.8 on the small
étale site of `Y`. Prove:

- (a) for `n ≥ 1` and all `i`, `r`, the groups `H^i(Y, W_nΩ^r_(Y,log))` are finite; there is a trace
  `H^(d+1)(Y, W_nΩ^d_(Y,log)) → ℤ/pⁿ`, the sum of the traces of the connected components of `Y` and an
  isomorphism when `Y` is connected; and cup product followed by the trace pairs
  `H^i(Y, W_nΩ^r_(Y,log))` and `H^(d+1−i)(Y, W_nΩ^(d−r)_(Y,log))` perfectly (MIL86, Corollary 1.12,
  p. 309, and Theorem 1.14 (a), p. 310, for a connected `Y` over its field of constants);
- (b) `dlog` gives isomorphisms `H^i_fppf(Y, μ_(pⁿ)) ≅ H^(i−1)(Y, W_nΩ¹_(Y,log))`, compatible with `n`,
  with the Kummer maps and with base change to `k̄`; so `H^i(Y, ℤ_p(1)) = lim_n H^i_fppf(Y, μ_(pⁿ))` is a
  finitely generated `ℤ_p`-module (MIL86, the notation after Corollary 1.12, p. 309);
- (c) over `k̄`, `H^i(Y_k̄, ℤ_p(1)) ⊗ ℚ_p` is the kernel of `F − p` on `H^i_crys(Y_k̄)`, and `F − p` is
  onto there (MIL86, Proposition 1.15, p. 310, with the step supplied in MIL88, §8, p. 100);
- (d) for `Y` geometrically connected the following are equivalent: `(C_ℚ)(Y, ℓ)` for one `ℓ ≠ p`; the
  multiplicity of `q` as an eigenvalue of `F^m` on `H²_crys(Y)` is `ρ(Y)`; the crystalline Chern class
  `Pic(Y) ⊗ ℚ_p → H²_crys(Y)^(F = p)` is onto. When they hold, `F^m` is semisimple on its generalized
  eigenspace for `q` (MOR19, Proposition 4.1, (i) ⇔ (iii) ⇔ (iv), and its proof).

Route. (a)–(c) are the source's: Milne's duality for the sheaves `W_nΩ^r_log` (MIL86, Theorem 1.11, by
induction on `n` from Theorem 1.4) and the degeneration of the slope spectral sequence after inverting `p`
(MIL86, proof of Proposition 1.15), on the de Rham–Witt theory of CrystallineCohomology §§CR.4.7 and
CR.4.8. In (a) every group splits as the direct sum over the connected components of `Y`; a connected `Y`
is smooth, projective and geometrically connected over its field of constants, and its étale cohomology
does not depend on the base field, so the source's case gives `ℤ/pⁿ` and a perfect pairing on each
component, and the sum of the component traces pairs the direct sums perfectly. In (b), `dlog` identifies
the étale sheaf `𝔾_m/(𝔾_m)^(pⁿ)` with `W_nΩ¹_log`, and the fppf Kummer sequence (SchemeAndStackFoundations
§2.11), with the comparison of fppf and étale cohomology of `𝔾_m` (SchemeAndStackFoundations §2.10), gives
the isomorphism; finite generation follows from (a) for `n = 1` by Nakayama's lemma for compact
`ℤ_p`-modules. For (d), the Katz–Messing theorem (PadicDifferentialEquationsAndRigidCohomology §RD.7.7)
makes `det(1 − T·F^m)` on `H²_crys(Y)` equal to `P_2(Y, T)`, and the crystalline realization
(MotivesAndAlgebraicCycles §2.9 (b), (c)) supplies Poincaré duality, cycle classes of divisors and of
one-cycles, fixed by `p^(−j)F` in degree `2j`, and intersection numbers, so the argument of §2.1 (b) runs
with `q^(−1)F^m` in place of Frob. On the `K₀`-subspace where `F^m = q`, `ψ = p^(−1)F` is a `σ`-semilinear
bijection with `ψ^m = 1`, so Galois descent along the cyclic extension `K₀/ℚ_p` makes that subspace the
`K₀`-span of the vectors with `F = p`.

*Needs:* §2.1; CrystallineCohomology §§CR.4.7 and CR.4.8; SchemeAndStackFoundations §§2.10 and 2.11;
PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9.

**Checks.**

- For `Y = ℙ¹_k`, `H²_crys(Y) = K₀·h` with `F(h) = p·h` for `h = c₁(O(1))`, so the vectors with `F = p`
  form the line of `h`, `F^m = q` there with multiplicity `1 = ρ(ℙ¹)`, and `H²(ℙ¹_k̄, ℤ_p(1)) = ℤ_p` by
  the fppf Kummer sequence, `Br(ℙ¹_k̄)` being zero. The untwisted condition `F = 1` has no nonzero
  solution in `H²_crys(ℙ¹)`, so a predicate written with it would fail for `ℙ¹`.
- For `Y = Spec k`, (b) with `i = 1` reads `k^×/(k^×)^(pⁿ) ≅ H⁰(Spec k, W_nΩ¹_log)`, and both sides are
  trivial: every element of the finite field `k` is a `p`-th power, and `Ω¹_k = 0`.
- For `Y = Spec k ⊔ Spec k`, `d = 0` and `n = 1`, `W_1Ω⁰_log` is the constant sheaf `ℤ/p` and
  `H¹(Y, ℤ/p) = H¹(k, ℤ/p)² = (ℤ/p)²`, so the top group is not `ℤ/p` for a disconnected `Y`. The trace is
  `(b₁, b₂) ↦ b₁ + b₂`, and `H⁰(Y, ℤ/p) = (ℤ/p)²` pairs with `H¹` by `a₁b₁ + a₂b₂`, which is perfect.

### Examples

`ℙ²`, `ℙ¹ × ℙ¹`, `E × E` and `E × E′` over `𝔽_q`; `ℙ²` over `𝔽_(q²)` viewed over `𝔽_q`; `ℙ¹` and
`Spec 𝔽_q` in flat and crystalline cohomology; `Spec 𝔽_q ⊔ Spec 𝔽_q` for the duality of logarithmic
Hodge–Witt cohomology.

### Dependencies

§2.1 uses §§1.1–1.3, MotivesAndAlgebraicCycles §§2.2 and 2.7, AlgebraicModuliForArithmeticGeometryPartII
§§1.2 and 2.12 and WeilConjectures §§1.4 and 3.2. §2.2 uses §§1.2, 1.3, 2.1 and 2.4,
SchemeAndStackFoundations §§2.11, 2.15 and 2.22 and EtaleCohomologyFoundations §F.3. §2.3 uses §§1.2,
2.1, 2.2 and 2.4, MotivesAndAlgebraicCycles §0.4, SchemeAndStackFoundations §§2.11 and 5.10,
ReductiveGroupsPartII §RG2.3.7, AlgebraicModuliForArithmeticGeometryPartII §2.12 and WeilConjectures
§3.2. §2.4 uses §2.1, CrystallineCohomology §§CR.4.7 and CR.4.8, SchemeAndStackFoundations §§2.10 and
2.11, PadicDifferentialEquationsAndRigidCohomology §RD.7.7 and MotivesAndAlgebraicCycles §2.9.

## Layer 3: Divisor and one-cycle Tate classes in characteristic p

This layer passes from surfaces over finite fields to all smooth projective varieties over all fields
finitely generated over `𝔽_p`, and from divisors to one-cycles.

### 3.1 From surfaces to all varieties over a finite field

Let `k` be a finite field of characteristic `p` and `ℓ ≠ p`. Prove: if `(C_ℚ)(S, ℓ)` holds for every
surface `S` over every finite extension of `k`, then `(C_ℚ)(X, ℓ)` holds for every smooth projective
`X` over `k` (de Jong's theorem, as proved in MOR19, Theorem 4.3, with Lemma 4.2, Proposition 4.1 and
Corollary 1.5; the step from dimension `d + 1` to `d ≥ 3` as in KAH23, proof of Théorème 2; OAI26TCD,
Corollary 14.1, proof, pp. 74–75).

Route. By §1.3 take `X` geometrically connected of dimension `d`; dimensions `≤ 2` are the hypothesis and
§1.4. For `Z` smooth projective and geometrically connected over a finite extension `k′` of `k`, write
`μ(Z/k′)` for the multiplicity of `#k′` as an eigenvalue of Frobenius on untwisted `H²`, the same in
`ℓ`-adic and in crystalline cohomology (PadicDifferentialEquationsAndRigidCohomology §RD.7.7). By §§2.1
(b) and 2.4 (d), `(C_ℚ)(Z)` says `ρ(Z) = μ(Z/k′)`, and then the crystalline classes of divisors span the
generalized eigenspace. For `d = 3`, after a finite extension take a Lefschetz pencil of `X` in a high,
very ample multiple of an ample class (LefschetzPencilsAndVanishingCycles §§3.4 and 3.5), so that its
smooth members are ample surfaces to which crystalline weak Lefschetz applies (CrystallineCohomology
§CR.3.5). By Deligne's least common multiple theorem for the pencil (LefschetzPencilsAndVanishingCycles
§5.11, whose hypothesis is DeligneWeightsAndPurity §9.12), some smooth member `S`, defined over a further
extension `k″`, has `μ(S/k″) ≤ μ(X/k″)`. Restriction `H²(X) → H²(S)` is injective and
Frobenius-equivariant in both theories (EtaleCohomologyFoundations §F.7; CrystallineCohomology §CR.3.5),
so it identifies the two generalized eigenspaces. By the hypothesis on `S` these are spanned by
crystalline classes of divisors on `S`; each such class lifts to `H²_crys(X_k″)`, hence by Morrow's
lifting criterion (§3.5 (b)) is the restriction of the class of a rational divisor on `X_k″`. So
`ρ(X_k″) ≥ μ(X/k″)`, `(C_ℚ)(X_k″)` holds by §2.1 (b), and `(C_ℚ)(X)` follows by §1.3 (c). For `d ≥ 4`,
after a finite extension, as for `d = 3`, restriction to a smooth member `S` of a high, very ample
multiple of an ample class is an isomorphism on `H²` in both theories (EtaleCohomologyFoundations §F.7;
CrystallineCohomology §CR.3.5), and §3.5 (b) lifts the divisors of `S`; induct on `d`, and descend to `k`
by §1.3 (c) (KAH23, proof of Théorème 2).

*Needs:* §§1.2–1.4, 2.1, 2.4 and 3.5; LefschetzPencilsAndVanishingCycles §§3.4, 3.5 and 5.11;
DeligneWeightsAndPurity §9.12; EtaleCohomologyFoundations §F.7; CrystallineCohomology §CR.3.5;
PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9.

**Checks.**

- `X = ℙ³`: `HQ(X) = ℚ_ℓ` is spanned by a plane, and a smooth quadric section has `HQ = ℚ_ℓ²`, both
  classes of lines, of which the plane class restricts to their sum.

### 3.2 From finite fields to finitely generated fields

Let `p` be a prime and `ℓ ≠ p`. Prove: if `(C_ℚ)(X, ℓ)` holds for every smooth projective `X` over every
finite field of characteristic `p`, then

- (a) every smooth projective variety over every field `K` finitely generated over `𝔽_p` satisfies Tate
  in codimension one at `ℓ` (MotivesAndAlgebraicCycles §7.2); and
- (b) for every smooth `K`-variety `X`, not necessarily proper, `Pic(X) ⊗ ℚ_ℓ → H²(X_(K^s), ℚ_ℓ(1))^(G_K)`
  is onto.

Locators: AMB18, Corollaries 1.2.2 and 1.2.3; KAH23, Proposition 3 and Théorème 1 (arXiv v3
numbering).

Route: Kahn's. Extend the statement to smooth open varieties over the same field (KAH23, Théorème 1). Its
inputs are an alteration of a smooth compactification by a smooth projective variety
(SchemeAndStackFoundations §4.19, after a finite purely inseparable extension of the field, which changes
neither `Pic(X) ⊗ ℚ_ℓ` nor the Galois module `H²`), semi-purity for the cohomology with supports along a
closed subset (EtaleCohomologyFoundations §F.6, applied to a stratification by smooth pieces), and the
vanishing of the Galois invariants of `H¹` of a smooth variety, whose weights are at least `1`
(DeligneWeightsAndPurity §7.12 (ii), at the closed points of a model of the field,
DeligneWeightsAndPurity §8.3). Then spread a smooth projective `K`-variety out to a smooth projective
family `𝒳 → S` over a smooth model `S` of `K` over its field of constants, and use the degeneration of
the Leray spectral sequence given by hard Lefschetz (DeligneWeightsAndPurity §9.6; KAH23, proof of
Proposition 3, step 3) to make `H²(𝒳, ℚ_ℓ(1))^G → H²(X, ℚ_ℓ(1))^(G_K)` onto. Hard Lefschetz is stated
over an algebraically closed field; it applies over `K^s` because `X_K̄ → X_(K^s)` is a universal
homeomorphism, so that the two have the same étale cohomology (EtaleCohomologyFoundations §F.0.4), and
`Gal(K^s/K) = Aut(K̄/K)`.

*Needs:* §1.2; MotivesAndAlgebraicCycles §7.2; SchemeAndStackFoundations §4.19;
EtaleCohomologyFoundations §§F.0.4 and F.6; DeligneWeightsAndPurity §§7.12, 8.3 and 9.6.

### 3.3 Divisor Tate in characteristic p

Prove, for every prime `p`, given SurfaceTate(p):

- (a) every smooth projective variety over every field finitely generated over `𝔽_p` satisfies Tate in
  codimension one (MotivesAndAlgebraicCycles §7.2) at every `ℓ ≠ p`, and (b) of §3.2 holds for every
  smooth variety over such a field;
- (b) over a finite field of characteristic `p`, `(C_ℤ)(X, ℓ)` holds for every smooth projective `X` and
  every `ℓ ≠ p`.

Locators: OAI26TCD, Main Theorem, p. 1, and Corollary 14.1, pp. 74–75; GEI21, Corollary 5.4,
(1) ⇔ (2), pp. 21–22, for the equivalence of (a) over finite fields with SurfaceTate(p).

Route: (a) is §3.1 for each finite field, then §3.2. (b) is (a) with §1.2 (c).

*Needs:* §§1.2, 3.1 and 3.2.

**Checks.**

- Over a finite field, the surfaces case of (a) is SurfaceTate(p) itself, so (a) over finite fields is
  equivalent to SurfaceTate(p).
- For an Enriques surface at `ℓ = 2`, (b) includes the torsion class of `ω_X` (§1.2, Checks).

### 3.4 One-cycles

Prove, for every prime `p`, given SurfaceTate(p): for every smooth projective `X` of pure dimension
`e ≥ 2` over a field `K` finitely generated over `𝔽_p` and every `ℓ ≠ p`, the classes of
one-dimensional cycles span `H^(2e−2)(X_(K^s), ℚ_ℓ(e − 1))^(G_K)` over `ℚ_ℓ` (MIL86, Remark 8.7, p. 348;
GEI21, Corollary 5.4, (1) ⇔ (3); OAI26TCD, Corollary 14.1, p. 74).

Route. Choose an ample line bundle `L` on `X` over `K` with class `η`. Hard Lefschetz
(DeligneWeightsAndPurity §9.6), applied over `K̄` and carried to `K^s` through the universal
homeomorphism `X_K̄ → X_(K^s)` (EtaleCohomologyFoundations §F.0.4), with `Gal(K^s/K) = Aut(K̄/K)`, makes
`η^(e−2) ∪ − : H²(1) → H^(2e−2)(e − 1)` a `G_K`-equivariant isomorphism. It sends `cl(D)` to the class of
`D·L^(e−2)`, so §3.3 (a) gives the one-cycle statement.

*Needs:* §3.3; DeligneWeightsAndPurity §9.6; EtaleCohomologyFoundations §F.0.4; MotivesAndAlgebraicCycles
§2.7.

**Checks.**

- For `e = 2` the statement is §3.3 (a).
- For `X = ℙ³`, `H⁴(ℙ³, ℚ_ℓ(2)) = ℚ_ℓ` is spanned by a line, the image of a plane under `η`.

### 3.5 Morrow's variational theorem for divisors and the lifting criterion

Let `k` be a perfect field of characteristic `p`, `W = W(k)`, and write `H²_crys(−)` for
`H²_crys(−/W) ⊗_W W[1/p]`, with its absolute Frobenius `F`. Prove:

- (a) let `f : 𝒳 → S` be a smooth projective morphism of smooth `k`-varieties, `s ∈ S` a closed point and
  `L ∈ Pic(𝒳_s) ⊗ ℚ`. Then `c₁(L) = c₁(L̃)|_(𝒳_s)` for some `L̃ ∈ Pic(𝒳) ⊗ ℚ` iff `c₁(L)` is the
  restriction of a class of `H²_crys(𝒳)`, iff it is the restriction of a class `x` with `F(x) = p·x`
  (MOR19, Theorem 1.4, which is its Theorem 0.2);
- (b) let `X` be smooth projective over `k`, `Y ⊂ X` a smooth divisor with `O_X(Y)` very ample and
  `L ∈ Pic(Y) ⊗ ℚ`. Then `c₁(L) = c₁(L̃)|_Y` for some `L̃ ∈ Pic(X) ⊗ ℚ` iff `c₁(L)` lifts to
  `H²_crys(X)`, iff it lifts to a class `x` with `F(x) = p·x` (MOR19, Corollary 1.5).

Route. (a) is the source's. The two cohomological conditions agree by the crystalline form of Deligne's
fixed-part theorem (MOR19, Theorem 2.6). A line bundle is first produced over the completed strict local
ring of `S` at `s` (MOR19, Corollary 3.4, proved there with topological cyclic homology) and then
descended by Néron–Popescu approximation (SchemeAndStackFoundations §0.15), a section of a smooth algebra
over the strictly henselian local ring (SchemeAndStackFoundations §0.14), an étale neighbourhood of `s`,
the strict local ring being the limit of the étale neighbourhoods (SchemeAndStackFoundations §0.12), and
an alteration of the base (SchemeAndStackFoundations §4.19). (b) Over an infinite field, Bertini's theorem
for `Y` in the embedding given by `|O(Y)|` (SchemeAndStackFoundations §4.13) gives a second member `Y′` of
`|O(Y)|` with `Y ∩ Y′` smooth of codimension one in `Y`; over a finite `k` such a `Y′` exists over a
finite extension `k′`. Put `Y` in the pencil spanned by `Y` and `Y′`. On the blow-up `X′` of `X` along the
base locus `Y ∩ Y′`, `X′ → ℙ¹` is smooth near the point whose fibre is `Y`; apply (a) over that smooth
locus and extend the resulting class over `X′`. By the blow-up formula `Pic(X′) ⊗ ℚ` is spanned by
`Pic(X) ⊗ ℚ` and the exceptional divisor (SchemeAndStackFoundations §§5.1 and 5.7), and the exceptional
divisor and `O(Y)` restrict to the same class on `Y` (MOR19, proof of Corollary 1.5). MOR19 states
Corollary 1.5 for an ample `Y`; its proof needs this pencil, which an ample `Y` alone in its linear system
does not have. When `k′ ≠ k` this gives `L̃′` on `X_(k′)`, and `L̃ = [k′:k]⁻¹·Norm(L̃′)`, the norm along
`X_(k′) → X` (SchemeAndStackFoundations §3.5), serves over `k`: its pullback to `X_(k′)` is `[k′:k]⁻¹`
times the sum of the Galois conjugates of `L̃′`, the `c₁` of each conjugate restricts on `Y_(k′)` to the
pullback of `c₁(L)`, `L` being defined over `k`, and pullback to `k′` is injective on rational crystalline
cohomology (CrystallineCohomology §CR.3.2).

*Needs:* MotivesAndAlgebraicCycles §2.9; CrystallineCohomology §§CR.3.2, CR.3.3 and CR.3.4;
SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5, 4.13, 4.19, 5.1 and 5.7.

**Checks.**

- For `X = ℙ²` and a line `Y`, `H²_crys(Y)` is the line spanned by `c₁(O_Y(1))`, the restriction of
  `c₁(O(1))`; so every `L ∈ Pic(Y) ⊗ ℚ` is the restriction of a rational multiple of `O(1)`, and the
  three conditions of (b) hold together.

### Examples

`ℙ³` with a smooth quadric section; an Enriques surface at `ℓ = 2`; a line in `ℙ²` for the lifting
criterion.

### Dependencies

§3.1 uses §§1.2–1.4, 2.1, 2.4 and 3.5, LefschetzPencilsAndVanishingCycles §§3.4, 3.5 and 5.11,
DeligneWeightsAndPurity §9.12, EtaleCohomologyFoundations §F.7, CrystallineCohomology §CR.3.5,
PadicDifferentialEquationsAndRigidCohomology §RD.7.7 and MotivesAndAlgebraicCycles §2.9. §3.2 uses §1.2,
MotivesAndAlgebraicCycles §7.2, SchemeAndStackFoundations §4.19, EtaleCohomologyFoundations §§F.0.4 and
F.6 and DeligneWeightsAndPurity §§7.12, 8.3 and 9.6. §3.3 uses §§1.2, 3.1 and 3.2. §3.4 uses §3.3,
DeligneWeightsAndPurity §9.6, EtaleCohomologyFoundations §F.0.4 and MotivesAndAlgebraicCycles §2.7. §3.5
uses MotivesAndAlgebraicCycles §2.9, CrystallineCohomology §§CR.3.2, CR.3.3 and CR.3.4 and
SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5, 4.13, 4.19, 5.1 and 5.7.

## Layer 4: Abelian varieties over global function fields

This layer builds the objects of the Birch–Swinnerton-Dyer formula over a global function field `K`
with all places and all Euler factors. Throughout, `K = 𝔽_q(B)` as in the Conventions and `A` is an
abelian variety over `K` (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`) of dimension `g`.

### 4.1 Points, duals and Néron models

Let `A(L)` be the group of `L`-points of `A` for a field `L` over `K` (HeightsRationalPointsAndObstructions
§1.0a), `A^∨` the dual abelian variety with its Poincaré bundle (JacobianChallenge §E.3), and `𝒜 → B`
the Néron model of `A` (NeronModelsAndSemistableAbelianVarieties §§1.1 and 1.9). Make `A(K^s)` a
discrete `G_K`-module.

- `G_K` acts on `A(K^s)` through its action on `Spec K^s`, every point is fixed by an open subgroup,
  and `A(K^s)^(G_K) = A(K)`.
- A homomorphism `A → A′` induces a `G_K`-equivariant homomorphism `A(K^s) → A′(K^s)`.
- The same holds over each `K_v` for `A(K_v^s)`, and `A(K^s) → A(K_v^s)` is `G_(K_v)`-equivariant.

*Needs:* HeightsRationalPointsAndObstructions §1.0a; JacobianChallenge §§E.3 and E.4;
NeronModelsAndSemistableAbelianVarieties §§1.1 and 1.9; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`,
`TauCeti.Place`, `TauCeti.Place.Completion`.

### 4.2 The Tate–Shafarevich group

Define `Ш(A/K)` as the kernel of `H¹(G_K, A(K^s)) → ∏_v H¹(G_(K_v), A(K^s))` over all places `v`, in
continuous cohomology of the discrete module. This is Mathlib's `ContinuousCohomology.tateShafarevich`
in degree one for the family of completions. Prove:

- `Ш(A/K)` does not depend on the chosen embeddings `K^s → K_v^s`;
- a homomorphism `A → A′` induces `Ш(A/K) → Ш(A′/K)`, functorially, and `Ш(A × A′) = Ш(A) ⊕ Ш(A′)`;
- `H¹(G_K, A(K^s))` is torsion: a class split by a finite separable extension of degree `m` is killed by
  `m`;
- `Ш(A/K)` is the kernel of `H¹(K, A) → ∏_v H¹(K_v, A)` with `H¹(K_v, A) = H¹(G_(K_v), A(K_v^s))`, because
  the henselization and the completion at `v` give the same local condition (OAI26TCD, Proposition 13.2,
  proof, p. 63); and for `A` smooth this Galois cohomology is étale and fppf `H¹`, so the `p`-primary
  part is included.

*Needs:* §4.1; Mathlib `ContinuousCohomology.tateShafarevich`.

**Checks.**

- `A = 0` gives `Ш = 0`.
- For a constant elliptic curve `E₀ ×_(𝔽_q) K` over `K = 𝔽_q(t)`, §5.1 identifies `Ш` with
  `Br(E₀ × ℙ¹) = Br(E₀) = 0`, in agreement with the value `#Ш = 1` forced by the formula of §4.5.

### 4.3 The L-function with all Euler factors

For a place `v` let `P_v(T)` be the local Euler factor of `A ⊗_K K_v` of ArithmeticGaloisRepresentations
§6.3, `det(1 − T·Φ_v)` on the inertia invariants of `H¹_ℓ = V_ℓ(A)^∨` with geometric Frobenius `Φ_v`,
for any `ℓ ≠ p`. Define `L(A, s) = ∏_v P_v(q_v^(−s))^(−1)`. Prove:

- (a) `P_v ∈ ℤ[T]`, `P_v(0) = 1`, `P_v` does not depend on `ℓ`, and its reciprocal roots have absolute
  value `1` or `q_v^(1/2)` (NeronModelsAndSemistableAbelianVarieties §5.6); `deg P_v ≤ 2g`, with
  equality iff inertia acts trivially on `H¹_ℓ` (ArithmeticGaloisRepresentations §6.3);
- (b) the product converges absolutely and locally uniformly on `Re s > 3/2`;
- (c) there are polynomials `N, D ∈ ℚ[T]` with constant term `1` such that `L(A, s) = N(q^(−s))/D(q^(−s))`
  on `Re s > 3/2`; so `L(A, s)` extends to a meromorphic function on `ℂ`, and `ord_(s=1) L(A, s)` is
  its order there (Mathlib `meromorphicOrderAt`).

Route for (c): with `j : U → B` the inclusion of the locus of good reduction and `V` the lisse sheaf
`H¹_ℓ` on `U`, `P_v(T)^(−1)` is the local factor of `j_*V` at `v`, whose stalk is the inertia invariants.
The rational trace formula (InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3) writes `L(A, s)` as
`∏_i det(1 − Frob·q^(−s) | Hⁱ_c(B_k̄, j_*V))^((−1)^(i+1))`, with finite-dimensional groups
(EtaleCohomologyFoundations §F.4.5). Locators: OAI26TCD, §1.2, p. 2; GS20, §2.

*Needs:* §4.1; ArithmeticGaloisRepresentations §6.3; NeronModelsAndSemistableAbelianVarieties §5.6;
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; EtaleCohomologyFoundations §F.4.5.

**Checks.**

- `A = 0` gives `L = 1`.
- Let `E₀` be an elliptic curve over `𝔽_q` with Frobenius eigenvalues `α, ᾱ` and `N₀ = #E₀(𝔽_q) =
  (1 − α)(1 − ᾱ)`, and `A = E₀ ⊗ 𝔽_q(t)`. At a place of degree `d`, `P_v = (1 − α^d T)(1 − ᾱ^d T)`, so
  `L(A, s) = Z(ℙ¹, αq^(−s))·Z(ℙ¹, ᾱq^(−s))` with `Z(ℙ¹, T) = 1/((1 − T)(1 − qT))`, and
  `L(A, 1) = 1/((1 − α/q)(1 − ᾱ/q)(1 − α)(1 − ᾱ)) = q/N₀²`. For `q = 2` and trace `1`: `N₀ = 2` and
  `L(A, 1) = 1/2`.
- A split multiplicative place has `P_v = 1 − T`. Arithmetic Frobenius on the homological invariants
  would give `1 − qT` (NeronModelsAndSemistableAbelianVarieties §5.6, Checks).

### 4.4 Heights, the regulator and finite generation

Prove:

- (a) `A(K)` is finitely generated: `A(K)` modulo the image of the trace points `Tr(A)(𝔽_q)` is finitely
  generated (HeightsRationalPointsAndObstructions §1.10), and `Tr(A)(𝔽_q)` is finite.
- (b) Define the Néron–Tate pairing `⟨ , ⟩ : A(K) × A^∨(K) → ℝ` through the Poincaré bundle, with natural
  logarithms and weight `log q_v` at `v`. It is `log q` times the pairing of
  HeightsRationalPointsAndObstructions §0.21 for the polarized function field of §0.10 there, whose
  weights are `deg v`, so that `⟨P, φ_L(P′)⟩ = (log q)·b_L(P, P′)` for a symmetric ample `L`. It is
  bilinear and vanishes on torsion.
- (c) `⟨ , ⟩` is nondegenerate modulo torsion (HeightsRationalPointsAndObstructions §1.11, the trace
  points being finite), and `rank A(K) = rank A^∨(K)`.
- (d) Define `Reg(A/K)` as the absolute value of `det(⟨P_i, Q_j⟩)` for bases `(P_i)` of `A(K)/tors` and
  `(Q_j)` of `A^∨(K)/tors`, equal to `1` in rank zero. Then `Reg(A/K) ≠ 0`, and it does not depend on
  the bases.

*Needs:* §4.1; HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11; JacobianChallenge
§E.3.

**Checks.**

- Rank zero gives `Reg = 1`.
- For an elliptic curve with the principal polarization, `⟨P, φ(P)⟩ = (log q)·b(P, P)`, and
  HeightsRationalPointsAndObstructions §0.21 has `b(P, P) = 2ĥ_(O)(P)`, the canonical height there. With
  HeightsRationalPointsAndObstructions' normalization the regulator is divided by `(log q)^r`, which is
  the factor between `(s − 1)^r` and `(1 − q^(1−s))^r` at `s = 1` (§4.5, GS20 form).

### 4.5 Tamagawa numbers, the Lie Euler characteristic and the Birch–Swinnerton-Dyer predicate

Let `c_v` be the number of `κ(v)`-rational points of the component group of the fibre of `𝒜` at `v`
(NeronModelsAndSemistableAbelianVarieties §2.2), and `Lie 𝒜` the Lie algebra of `𝒜`: the `O_B`-dual of
`ω_𝒜 = e^*Ω¹_(𝒜/B)`, the pullback of the relative differentials along the zero section `e`, a locally
free sheaf of rank `g` on `B` (NeronModelsAndSemistableAbelianVarieties §1.11). Its Euler characteristic
is `χ(B, Lie 𝒜) = dim H⁰(B, Lie 𝒜) − dim H¹(B, Lie 𝒜)`, dimensions over `𝔽_q` (SchemeAndStackFoundations
§2.6). Prove that `c_v ≥ 1` for every `v` and `c_v = 1` at every place of good reduction.

Define BSD(A) to say: `Ш(A/K)` is finite; `ord_(s=1) L(A, s) = r`, where `r = rank A(K)`; and

    lim_(s→1) L(A, s)/(s − 1)^r  =  #Ш(A/K) · Reg(A/K) · q^χ(B, Lie 𝒜) · ∏_v c_v / ( #A(K)_tors · #A^∨(K)_tors ).

Prove that the formula is equivalent to the form with `(1 − q^(1−s))^r` on the left and the regulator
of HeightsRationalPointsAndObstructions' normalization on the right (GS20, Corollary 4.5). Locators:
OAI26TCD, §1.2 and formula (1.1), p. 2; GS20, Conjecture 2.1, Proposition 4.4 and Corollary 4.5; TAT66,
§1.

*Needs:* §§4.1–4.4; NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11 and 2.2;
SchemeAndStackFoundations §2.6.

**Checks.**

- `A = 0`: `Ш = 0`, `r = 0`, `Reg = 1`, `Lie 𝒜 = 0` so `χ = 0`, every `c_v = 1`, `L = 1`: both sides are `1`.
- For `A = E₀ ⊗ 𝔽_q(t)` of §4.3: `A(K) = E₀(𝔽_q)` (a map `ℙ¹ → E₀` is constant), so `r = 0`, `Reg = 1` and
  both torsion orders are `N₀`; the Néron model is `E₀ × ℙ¹`, `Lie 𝒜 = O_(ℙ¹)`, `χ = 1` and `c_v = 1`. The
  formula reads `q/N₀² = #Ш·q/N₀²`, so `#Ш = 1`, as §4.2 found. With `q^(−χ)` the formula would force
  `#Ш = q²`, which is false.

### Examples

The zero abelian variety; a constant elliptic curve over `𝔽_q(t)`.

### Dependencies

§4.1 uses HeightsRationalPointsAndObstructions §1.0a, JacobianChallenge §§E.3 and E.4,
NeronModelsAndSemistableAbelianVarieties §§1.1 and 1.9 and Tau Ceti's abelian varieties, places and
completions. §4.2 uses §4.1 and Mathlib's Tate–Shafarevich group. §4.3 uses §4.1,
ArithmeticGaloisRepresentations §6.3, NeronModelsAndSemistableAbelianVarieties §5.6,
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and EtaleCohomologyFoundations §F.4.5. §4.4 uses
§4.1, HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11 and JacobianChallenge §E.3.
§4.5 uses §§4.1–4.4, NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11 and 2.2 and
SchemeAndStackFoundations §2.6.

## Layer 5: Finiteness of Ш and the Birch–Swinnerton-Dyer formula

This layer proves finiteness of `Ш` and the formula for every abelian variety over a global function
field of characteristic `p`, given SurfaceTate(p).

### 5.1 Regular models and the Artin–Grothendieck comparison

Let `Γ` be a smooth projective geometrically connected curve over `K` with a `K`-point.

- (a) There is a proper flat `π : Y → B` with `Y` regular, projective and integral, generic fibre `Γ`,
  `π_*O_Y = O_B`, geometric fibres connected and a section; `Y` is a smooth projective geometrically
  connected surface over `𝔽_q`. Route (after OAI26TCD, Proposition 13.2, proof, p. 63): take the
  normalization of the closure of `Γ` in a projective space over `B` and a resolution of it
  (AdicCoefficientsAndComparisonsPartII §0.11). `Y` is integral and dominates the Dedekind scheme `B`, so
  `π` is flat. `π_*O_Y` is a finite `O_B`-algebra inside `H⁰(Γ, O_Γ) = K`, hence equal to `O_B` because
  `B` is normal, and Stein factorization gives connected geometric fibres. `Y` is regular and of finite
  type over the perfect field `𝔽_q`, hence smooth, and the valuative criterion of properness extends the
  `K`-point to a section.
- (b) For every `π` as in (a), with `J` the Jacobian of `Γ` (JacobianChallenge §D.8), `Br(Y) ≅ Ш(J/K)`
  (TAT66, Theorem 3.1, p. 424, with `Br(B) = 0`; GEI21, Theorem 1.1 and formula (1), pp. 1–2, the
  section making all the indices one). Route: the source's, the Leray spectral sequence of `π` for
  `𝔾_m`, with the local conditions of §4.2.

*Needs:* §4.2; AdicCoefficientsAndComparisonsPartII §0.11; JacobianChallenge §D.8;
SchemeAndStackFoundations §§2.1 and 2.22.

**Checks.**

- `Γ = E₀ ⊗ K` for an elliptic curve `E₀` over `𝔽_q` and `B = ℙ¹`: `Y = E₀ × ℙ¹`, and
  `Br(Y) = Br(E₀) = 0`, the Brauer group of a curve over a finite field being zero; so `Ш = 0`, as §4.5
  requires.

### 5.2 Finiteness of Ш

Prove, for every prime `p`, given SurfaceTate(p): `Ш(A/K)` is finite for every abelian variety `A` over
every global function field `K` of characteristic `p` (OAI26TCD, Proposition 13.2, pp. 62–63; compare
KAH23, Remarque 1, and GEI21, Corollary 5.4, proof).

Route. For `g = 0` there is nothing to prove. Otherwise, `K` being infinite, the section this roadmap
adds at the end of JacobianChallenge Layer E (abelian varieties in Jacobians, under Exact supplier
contracts below) gives a curve `Γ ⊂ A^∨` through `0` with a closed immersion `i : A → J = Jac(Γ)`. Take
`Y` as in §5.1 (a). It is a surface over `𝔽_q`, so `(C_ℚ)(Y, ℓ)`
holds by SurfaceTate(p), `Br(Y)` is finite by §2.2, and `Ш(J/K)` is finite by §5.1 (b). For the kernel
of `i_* : H¹(K, A) → H¹(K, J)`: a complement `B′ ⊆ J` and a homomorphism `e : J → B′` with `e ∘ i = 0`
and `(ker e)/A` finite (AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5) make the `G_K`-invariants of
`J(K^s)/A(K^s)` an extension of a subgroup of `B′(K)`, finitely generated by §4.4 (a), by a finite
group. So the kernel of `i_*`, a quotient of those invariants, is finitely generated, and torsion by
§4.2, hence finite. Then `Ш(A/K) → Ш(J/K)` has finite kernel and finite image.

*Needs:* §§1.2, 2.2, 4.2, 4.4 and 5.1; JacobianChallenge §E.3 and the section this roadmap adds at the
end of JacobianChallenge Layer E (abelian varieties in Jacobians); AbelianSchemesAndArithmeticModuli
§§A6.3 and A6.5.

**Checks.**

- For `A` an elliptic curve with a rational point one may take `Γ = A^∨ ≅ A` and `J = A`, and the route
  reduces to §5.1 (b) and §2.2.

### 5.3 The theorem of Kato and Trihan

Let `A` be an abelian variety over a global function field `K`, `U ⊆ B` a dense open subscheme over which
`A` has good reduction, and `L(U, A, s) = ∏_(v∈U) P_v(q_v^(−s))^(−1)` the product of the Euler factors of
§4.3 over `U`. For each place `v` put on `K_v` the Haar measure giving its ring of integers measure `1`,
transport it by a nonzero invariant top form `ω` of `A` to `Lie(A)(K_v)` and to `A(K_v)`, and let
`vol(∏_(v∉U) A(K_v))` be the product of the measures of the `A(K_v)`, `v ∉ U`, divided by the measure of
`Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)`; it does not depend on `ω`. Prove:

- (a) if for some prime `ℓ`, `ℓ = p` allowed, the `ℓ`-primary part of `Ш(A/K)` is finite, then `Ш(A/K)`
  is finite, `ord_(s=1) L(U, A, s) = r` and `lim_(s→1) L(U, A, s)/(s − 1)^r` equals
  `#Ш(A/K) · Reg(A/K) · vol(∏_(v∉U) A(K_v))` divided by `#A(K)_tors · #A^∨(K)_tors` (KT03, the main
  theorem of Chapter I, p. 541, in the normalization of GS20, Conjecture 2.2, and the end of GS20, §1;
  stated in the form "one primary part finite implies BSD" in OAI26TCD, §1.1, p. 2, and §13.2, p. 63).
  Kato and Trihan define `Ш` with fppf cohomology, which for `A` agrees with the group of §4.2;
- (b) for every `A` and `U` as above,
  `vol(∏_(v∉U) A(K_v)) = ∏_v c_v · q^χ(B, Lie 𝒜) · ∏_(v∉U) P_v(q_v^(−1))`, and `L(A, s)/L(U, A, s)` tends
  to `∏_(v∉U) P_v(q_v^(−1))^(−1) ≠ 0` as `s → 1`; hence the order and the formula of (a) for one `U` are
  equivalent to those of BSD(A) (GS20, Propositions 3.2, 4.1–4.3 and 4.4).

So if one primary part of `Ш(A/K)` is finite, BSD(A) holds.

Route. (a) is the published theorem, used in the normalization that GS20 records (Conjecture 2.2, from
KT03, 1.3.1, 1.4.1 and 1.8.1); its proof extends the theorem of Schneider recalled in GS20, §1, to all
primes. (b) follows GS20, §§3–4. The measure of `Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)` is `q^(−χ(B, Lie 𝒜))` times that
of `Lie(𝒜)(𝒪_𝔸)`, by the adelic description of `H⁰` and `H¹` of `Lie 𝒜` on `B` (SchemeAndStackFoundations
§§2.6 and 3.3). At each place `v`, `𝒜(𝒪_v) → 𝒜(κ(v))` is onto with kernel of measure `q_v^(−g)` times
that of `Lie(𝒜)(𝒪_v)`; `#𝒜(κ(v)) = c_v · #𝒜⁰(κ(v))` by Lang's theorem for the identity component
(ReductiveGroupsPartII §RG2.3.7; NeronModelsAndSemistableAbelianVarieties §2.2); and
`#𝒜⁰(κ(v)) = q_v^g · P_v(q_v^(−1))`, because the inertia invariants of the Tate module of `A` are the
Tate module of the identity fibre, whose Chevalley decomposition
(NeronModelsAndSemistableAbelianVarieties §2.3) splits the count into a torus factor, a unipotent factor
equal to `q_v^(dim U)` and an abelian-variety factor (GS20, Proposition 4.1). The Haar measures are
Mathlib's `MeasureTheory.Measure.addHaarMeasure`.

*Needs:* §§4.2–4.5; NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2 and 2.3; ReductiveGroupsPartII
§RG2.3.7; SchemeAndStackFoundations §§2.6 and 3.3; Mathlib `MeasureTheory.Measure.addHaarMeasure`.

**Checks.**

- For `A = E₀ ⊗ 𝔽_q(t)` and `U = B = ℙ¹`, every place is good, so `vol` is `1` divided by the measure of
  `Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)`; with `ω` the invariant differential of `E₀`, which generates `ω_𝒜` everywhere,
  that measure is `q^(−χ)` with `χ = χ(ℙ¹, O) = 1`: `vol = q`, and (b) reads `q = 1 · q^1 · 1`. Then (a)
  gives `L(A, 1) = #Ш · q/N₀²`, which is the computation of §4.5.

### 5.4 The Birch–Swinnerton-Dyer formula

Prove, for every prime `p`, given SurfaceTate(p): BSD(A) holds for every abelian variety `A` over every
global function field of characteristic `p` (OAI26TCD, Theorem 1.2 and formula (1.1), p. 2).

Route: §5.2 gives finiteness of `Ш(A/K)`, so of every primary part, and §5.3 gives BSD(A).

*Needs:* §§5.2–5.3.

**Checks.**

- For `A = E₀ ⊗ 𝔽_q(t)` the conclusion is the computation of §4.5, Checks, with `Ш = 0`.

### Examples

Constant elliptic curves over `𝔽_q(t)`; Jacobians of curves with a rational point.

### Dependencies

§5.1 uses §4.2, AdicCoefficientsAndComparisonsPartII §0.11, JacobianChallenge §D.8 and
SchemeAndStackFoundations §§2.1 and 2.22. §5.2 uses §§1.2, 2.2, 4.2, 4.4 and 5.1, JacobianChallenge §E.3,
the section this roadmap adds at the end of JacobianChallenge Layer E and
AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5. §5.3 uses §§4.2–4.5,
NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2 and 2.3, ReductiveGroupsPartII §RG2.3.7,
SchemeAndStackFoundations §§2.6 and 3.3 and Mathlib's Haar measures. §5.4 uses §§5.2–5.3.

## Layer 6: The planar input

This layer states the input on spectral points of tensors placed at finitely many points of the
Euclidean plane, and derives it from a geometric price.

### 6.1 Spectral points on finite planar sets

For a field `κ` and a finite set `S ⊂ ℝ²`, a tensor on `S` over `κ` is a Tau Ceti
`TauCeti.CoordTensor κ S`, one leg at each point, with `⊕`, `⊗` and restriction
(`TauCeti.CoordTensor.restrictLE`). For `#S ≥ 2`, a spectral point on `S` over `κ` is an element of
`TauCeti.asymptoticSpectrum` for restriction on tensors on `S` (AsymptoticSpectra §§1.2 and 3.1): a
nonnegative function, additive under `⊕`, multiplicative under `⊗`, monotone under restriction and `1` at
the unit tensor. These are the spectral points of the Conventions of SpectralPointsOfPlacedTensors. The
label `Δ_S(2) = e₁ ⊗ ⋯ ⊗ e₁ + e₂ ⊗ ⋯ ⊗ e₂`, one leg at each point of `S`, is the unit tensor `⟨2⟩` on
`S`, so `F(Δ_S(2)) = 2` for every spectral point `F`. For `x ≠ y` in `S` the binary wire `w_xy` is the
unit tensor `e₁ ⊗ e₁ + e₂ ⊗ e₂` with legs at `x` and `y` and one-dimensional legs elsewhere: the wire
`E_xy(2)` that SpectralPointsOfPlacedTensors defines and that ArithmeticTensorPrices §9.2 (b) evaluates.

The planar input `(P′)_p` says: for every finite `S ⊂ ℝ²` with `#S ≥ 2` there are a spectral point `F` on
`S` over `𝔽̄_p` and a real `a > 0` such that `a·log₂ F(w_xy) = ‖x − y‖` for all `x ≠ y` in `S` (OAI26TCD,
Definition 2.18 and Theorem 2.20, p. 15, where `a` is the scale `δ(S) = H(Δ_S(2))` of `H = a·log₂ F`). It
is a named input: no statement here asserts it.

*Needs:* AsymptoticSpectra §§1.2 and 3.1; Tau Ceti `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`,
`TauCeti.asymptoticSpectrum`.

**Checks.**

- For `#S = 2`, matrix rank is a spectral point, `F(w_xy) = 2`, and `a = ‖x − y‖` satisfies `(P′)_p`.
- *Non-example.* For three non-collinear points the flattening rank across `{x}` is a spectral point
  with wire values `2, 2, 1` on `w_xy, w_xz, w_yz`; then `a·log₂ F` takes the values `a, a, 0`, never three
  positive distances. So `(P′)_p` is a condition on `F`.
- Since `1 ≤ F(w_xy) ≤ rank(w_xy) = 2`, any solution has `a ≥ diam S`.

### 6.2 Geometric prices give the planar input

Prove: if a geometric price over `𝔽̄_p` exists (ArithmeticTensorPrices §8.5), then `(P′)_p` holds, with
`a = V₁(S)`, the first intrinsic volume of the convex hull of `S`.

Route. For `#S ≥ 2`, `V₁(S) ≥ diam S > 0`. ArithmeticTensorPrices §9.3 (b) gives the price as
`V₁(S)·log₂ Φ_S` on nonzero tensors on `S` for a spectral point `Φ_S` on `S` over `𝔽̄_p`. The wire `w_xy`
is `E_xy(2)` (§6.1), so §§9.2 (b) and 9.3 (c) there give it the price `V₁({x, y})·log₂ 2 = ‖x − y‖`;
hence `V₁(S)·log₂ Φ_S(w_xy) = ‖x − y‖`.

*Needs:* §6.1; ArithmeticTensorPrices §§8.5, 9.2 and 9.3.

**Checks.**

- For the unit square, `V₁ = 2` (half the perimeter); a side gives `2·log₂ Φ(w) = 1`, so `Φ(w) = √2`, and a
  diagonal gives `Φ(w) = 2^(√2/2) ≈ 1.633 ≤ 2`.

### Examples

Two points, three points and the unit square in `ℝ²`.

### Dependencies

§6.1 uses AsymptoticSpectra §§1.2 and 3.1 and Tau Ceti's coordinate tensors and asymptotic spectrum.
§6.2 uses §6.1 and ArithmeticTensorPrices §§8.5, 9.2 and 9.3.

## Layer 7: Rank tests and simultaneous approximation

This layer states the first joint statement: square matrices built from tuples of matrices that admit
a common approximation by small blocks cannot separate zero sums from charged sums by rank. Fix primes
`p` and `ℓ ≠ p` and put `κ = 𝔽̄_p`. All vector spaces are finite-dimensional over `κ`. A level is an
integer `t → ∞` with `n = ℓ^t`, and a positive size is *small* if it is `exp(o(t))`.

### 7.1 Rank fractions, letters and simultaneous approximation

For `D ∈ End V`, `V ≠ 0`, the rank fraction is `ρ(D) = rk D/dim V`, and the rank distance of `D, D′` is
`ρ(D − D′)`. At each level fix a memory `M_t ≠ 0` and, for each symbol `a ∈ ℤ/n`, letters
`u₁(a), …, u_D(a) ∈ End M_t`, with `u₀(a) = id`. The letters *admit simultaneous approximation* when
`D = O(t^C)` for some `C`, `log dim M_t = O(t)`, and each level has a finite stock `𝒯_t` of tuples
`τ ∈ End(V_τ)^D`, `V_τ ≠ 0`, with `log #𝒯_t = o(t)` and `log max_τ dim V_τ = o(t)`, such that for every
symbol `a` the tuple `(u₁(a), …, u_D(a))` lies in the Zariski closure, in `End(M_t)^D`, of the tuples
`(g·(⊕_k τ^(k)_j)·g⁻¹ + R_j)_(1≤j≤D)`, where `τ^(1), τ^(2), …` run through `𝒯_t` with repetitions, `g` is
an isomorphism from `⊕_k V_(τ^(k))` onto `M_t`, and the map `v ↦ (R₁v, …, R_Dv)` has rank at most
`t^(−10)·dim M_t` (OAI26TCD, Definitions 2.1–2.3, p. 8).

- `ρ(D ⊗ D′) = ρ(D)ρ(D′)`, `ρ(∏ D_i − ∏ D′_i) ≤ Σ ρ(D_i − D′_i)` and `1 − ρ(∏ D_i) ≤ Σ (1 − ρ(D_i))`.

*Needs:* nothing beyond Mathlib's linear algebra.

**Checks.**

- With `π_j = diag(I_j, 0)` on `κ^16`, replacing `diag(π₅, π₆)` on `κ^32` by two copies of one block,
  `I₂ ⊗ π₈`, costs rank distance `(3 + 2)/32 = 5/32`.
- `ρ(id) = 1` and `ρ(0) = 0`; for `D = π_j ⊗ π_k` on `κ^16 ⊗ κ^16`, `ρ = jk/256`.

### 7.2 Rank tests and their inputs

A test is given by `h` rows with signs `ε_i ∈ {1, −1}` (`0 ≤ i < h`), `s + 1` columns, whose cells form
the set `I`, a workspace `W ≠ 0`, and a finite family of summands, each consisting of a letter index
`α(ν, e) ∈ {0, …, D}` for every cell `e ∈ I` and an operator `D_ν ∈ End W`; none of these depends on the
symbols. On an array `a = (a_e)_(e∈I)` of symbols the test is the operator
`T(a) = Σ_ν (⊗_(e∈I) u_(α(ν,e))(a_e)) ⊗ D_ν` of `M_t^(⊗I) ⊗ W`. Fix a subgroup `H_t ⊂ ℤ/n` of bounded
order. The inputs are the arrays for which some `ξ ∈ ℤ/n` has `Σ_j a_(ij) = ε_i ξ` in every row `i`; such
an input is *zero-sum* if `ξ = 0` and *charged* if `ξ ∉ H_t` (OAI26TCD, Definitions 2.5 and 2.6, p. 9).

*Needs:* §7.1.

**Checks.**

- For `n = 27` and `H_t = 9ℤ/27ℤ`, an input with `ξ = 9` is neither zero-sum nor charged, so a test is
  constrained only at `ξ = 0` and at the `24` values outside `H_t`.
- With `W = κ` and one summand using only `u₀`, `T(a) = id` and `ρ(T(a)) = 1` on every input: a test
  separates the two kinds of input only through its letters.

### 7.3 The rank-test exclusion

The joint statement J6 at `p` says: assume `(P′)_p`. Let `h ≥ 1` and the signs be fixed, let `#H_t` be
bounded, let `s = s_t` be a prime power with `s ≍ t²`, and let `δ > 0`. If the letters admit
simultaneous approximation, there is no family of tests, over an unbounded set of levels, with
`log dim W = o(st)`, `ρ(T(a)) ≥ 1 − t^(−10)` on every zero-sum input and `ρ(T(a)) ≤ 1 − δ` on every
charged input (OAI26TCD, Theorem 2.7, p. 9, whose proof uses `(P′)_p` through Lemma 2.12, p. 10, and
Theorem 2.20, p. 15). It is a named input: no statement here asserts it.

*Needs:* §§6.1, 7.1 and 7.2.

### Examples

Rounding two diagonal blocks to one; tests with `n = 27` and a subgroup of order three.

### Dependencies

§7.1 needs only linear algebra. §7.2 uses §7.1. §7.3 uses §§6.1, 7.1 and 7.2.

## Layer 8: Twisted bundles on a cross

This layer states the two joint statements on surfaces: a Frobenius-fixed class outside the span of
divisors gives Brauer classes of growing order and twisted bundles whose transition matrices at a
crossing point admit simultaneous approximation, and these bundles give rank tests. Notation is that
of Layer 7, with `n = ℓ^t` prime to `p`.

### 8.1 Banded gerbes, pointings and charges

For a `κ`-scheme `Y`, a `μ_n`-gerbe over `Y` is an étale gerbe (AlgebraicModuliForArithmeticGeometry
§4.1) with a banding by `μ_n` (§4.2 there): the automorphism sheaf of every local object is identified
with `μ_n`, compatibly with all morphisms. Up to banded equivalence these gerbes are the classes of
`H²(Y, μ_n)` (§4.3 there). Over a closed subscheme `Z ⊂ Y`, a pointing is a section of the gerbe over
`Z`; a gerbe with a pointing has a class in the relative group `H²(Y, Z; μ_n)`, mapping to its class in
`H²(Y, μ_n)`. A locally free sheaf of finite rank on a gerbe has charge `a ∈ ℤ/n` when each `ζ ∈ μ_n`,
acting on its fibres through the banding, acts as multiplication by `ζ^a`; along a pointing such a
twisted bundle pulls back to an ordinary vector bundle on `Z`, its pointed restriction (OAI26TCD,
Definitions 3.2–3.4, p. 19).

- Charges add under `⊗`; a bundle of charge `0` is the pullback of a bundle on `Y`; and for the morphism
  of gerbes that composes the banding with `ζ ↦ ζ^a`, whose target has `a` times the class of the source,
  pullback multiplies charges by `a`.

*Needs:* AlgebraicModuliForArithmeticGeometry §§4.1–4.3.

**Checks.**

- On the trivial gerbe `Y × Bμ_n` a bundle of charge `a` is a bundle on `Y` tensored with the character
  `ζ ↦ ζ^a`, and the charges of a tensor product add in `ℤ/n`.

### 8.2 Crosses, corners, frames and letters

Let `X` be a smooth projective surface over `κ`. A cross on `X` is a pair of smooth connected curves
`H₁, H₂ ⊂ X` with `H₁² = H₂² = 0`, meeting transversally in a single point `z` (so `H₁·H₂ = 1`), such
that `H = H₁ + H₂` is ample; `y` and `x` denote local equations of `H₁` and `H₂` at `z`. For `d ≥ 1` the
corner `Z_d = dH₁ ∩ dH₂` is `Spec κ[x, y]/(x^d, y^d)`. Let `U` be a twisted bundle that a pointing makes
an ordinary bundle along `dH`, `D₀` an effective divisor not through `z`, and `M` a `κ`-vector space with
`dim M = rk U`. A frame on the branch `dH_i` with poles bounded by `D₀` is a morphism
`e_i : M ⊗ O_(dH_i)(−D₀) → U|_(dH_i)` that is an isomorphism near `z`. On `Z_d` the comparison of the two
frames expands as `e₂⁻¹e₁ = Σ_(0≤i,j<d) u_ij x^i y^j` with `u_ij ∈ End M`; these `d²` endomorphisms,
listed in a fixed order, together with `u₀ = id`, are the letters of `U` (OAI26TCD, Definitions 3.5 and
3.6, pp. 19–20).

*Needs:* §§7.1 and 8.1.

**Checks.**

- For `d = 2` and `M = κ²`, the transition `1 + x·E₂₁ + xy·E₁₂` has letters `u₀₀ = I`, `u₁₀ = E₂₁`,
  `u₁₁ = E₁₂` and `u₀₁ = 0`. The term `xy·E₁₂` vanishes modulo `x` and modulo `y`, so neither reduced
  branch sees `u₁₁`; only the thickened corner does.

### 8.3 Root stacks, finite étale monodromy and source bundles

Let `Y` be a fixed smooth projective curve or surface over `κ` with a norm on `N¹(Y)_ℝ`. Given a reduced
simple normal crossings divisor `D = Σ D_i` and orders `e_i` prime to `p`, the root stack of
SchemeAndStackFoundations §1.21 adjoins an `e_i`-th root of each pair `(O(D_i), s_(D_i))`; one may also
adjoin gerbes of `e`-th roots, `e` prime to `p`, of line bundles on `Y`. The twisting gerbes are the
gerbes whose bands record charges, and `ρ` is the morphism to their product that forgets the roots and
the other gerbes. A line bundle `L` on such a stack has numerical class `(1/m)·c₁(N) ∈ N¹(Y)_ℚ` when
`L^(⊗m)` is the pullback of a line bundle `N` on `Y`. A bundle `V` has finite étale monodromy when
`V ≅ 𝒱 ⊗_𝔽 O` for a locally constant étale sheaf `𝒱` of finite-dimensional vector spaces over a finite
field `𝔽 ⊂ κ`. A source bundle on the product of the twisting gerbes is a bundle with a given charge on
each twisting band and a filtration by subbundles whose successive quotients have the form `ρ_*(V ⊗ L)`,
with `V` of finite étale monodromy and `L` a line bundle whose numerical class is bounded uniformly over
the family considered (OAI26TCD, Definitions 3.7–3.10, pp. 20–21).

*Needs:* §8.1; SchemeAndStackFoundations §1.21.

### 8.4 Transition matrices from a Frobenius-fixed class

The joint statement J7 at `p` says: suppose that for some surface `S` over a finite field of
characteristic `p` and some prime `ℓ₀ ≠ p`, `(C_ℚ)(S, ℓ₀)` fails. Then for an odd prime `ℓ ≠ p`, which may
be taken arbitrarily large, there are a smooth connected projective surface `X` over `κ`, a cross `H`, a
simple normal crossings boundary transverse to the branches and a pole bound `D₀`, all with their
components defined over one finite field `𝔽_q`, and a class `α ∈ H²(X, H; ℤ_ℓ(1))` fixed by `Gal(κ/𝔽_q)`,
such that for every thickness `d = d(t) ≥ 1` bounded by a polynomial in `t`, for all large `t`:

- (i) the image `β_t ∈ Br(X)` of the absolute class of `α mod n` has order at least `cn` for a fixed
  `c > 0`, so `H_t = ker(a ↦ aβ_t)` has order at most `1/c`;
- (ii) on the pointed gerbe of `α mod n` there are source bundles `T_a` of charge `a` for all `a ∈ ℤ/n`, of
  one positive rank, with the fixed boundary, whose pointed restrictions to the reduced branches are
  source bundles, all bounds uniform in `a` and `t`; for a power `P` of `q` with `P ≍ t^12·d³`,
  `U_a = F_(P,*)T_a`, of charge `a/P`, where `F_P` is the `P`-power Frobenius of the `𝔽_q`-model lifted to
  the pointed gerbe (pullback by it multiplies charges by `P`);
- (iii) the pointed restrictions of `U_a` to `dH₁` and `dH₂` have frames with poles bounded by `D₀` and a
  common memory `M_t` of dimension `P²·rk T_a`;
- (iv) the letters of (iii) admit simultaneous approximation (§7.1), with one list per level whose length
  and dimensions are bounded by polynomials in `t` and `d`.

Locators: OAI26TCD, Lemma 3.1, p. 18, Theorem 3.11, p. 21, and §3.5.1, p. 22, for the Frobenius lift.
It is a named input: no statement here asserts it. The manuscript's proof of it cites log resolution
of threefolds.

*Needs:* §§1.2, 7.1, 8.1, 8.2 and 8.3.

### 8.5 A rank test from the cross

The joint statement J8 at `p` says: for data as in §8.4 (i)–(iii) for one odd `ℓ ≠ p` and every
thickness `d`, with `P` any power of `q` common to all symbols at each level, there are `A ∈ ℤ_(>0)`,
`C > 0` and `δ > 0`, depending only on the fixed geometry and the uniform bounds and not on `P`, with
this property. For all `s = s_t → ∞` and all powers `R = R_t` of `q` with `s/R → 0` and `d ≥ qAR`, for
all large `t` there is a test (§7.2) in the letters of §8.4 (iii) with `h = q + 1` rows, `ε₀ = 1`,
`ε_i = −1` for `1 ≤ i ≤ q`, `s + 1` columns and workspace of dimension `O(R^(2(q+1)))`, each summand using
non-identity letters in at most one row, such that `ρ(T(a)) ≥ 1 − Cs/R` on zero-sum inputs and
`ρ(T(a)) ≤ 1 − δ` on charged inputs, for `H_t` as in §8.4 (i) (OAI26TCD, Theorem 5.1, p. 25). It is a
named input: no statement here asserts it.

*Needs:* §§7.2, 8.2 and 8.4.

### Examples

The corner `Z₂` with a unipotent transition.

### Dependencies

§8.1 uses AlgebraicModuliForArithmeticGeometry §§4.1–4.3. §8.2 uses §§7.1 and 8.1. §8.3 uses §8.1 and
SchemeAndStackFoundations §1.21. §8.4 uses §§1.2, 7.1, 8.1, 8.2 and 8.3. §8.5 uses §§7.2, 8.2 and 8.4.

## Layer 9: The surface statement

### 9.1 The surface statement from the planar input and the three joints

Prove, for every prime `p`: if `(P′)_p` and the joint statements J6 (§7.3), J7 (§8.4) and J8 (§8.5) hold
at `p`, then SurfaceTate(p) holds (OAI26TCD, Theorem 1.1, first assertion, p. 1, and its proof in §12.4,
p. 61). The inputs are needed at the one characteristic `p`. With §2.1 (b) it gives the second
assertion of that theorem, `−ord_(s=1) ζ(S, s) = ρ(S)` for every surface `S` over a finite field of
characteristic `p`.

Route. Suppose `(C_ℚ)(S, ℓ₀)` fails. J7 with `d = t^14` gives an odd `ℓ` and data (i)–(iv), with `H_t` of
order at most `1/c`. Let `s` be the power of `2` in `[t², 2t²)` and `R` the least power of `q` with
`R ≥ t^13`. With the constants `A, C, δ` of J8: `qAR < q²A·t^13 ≤ t^14 = d` once `t ≥ q²A`, and
`Cs/R < 2C·t^(−11) ≤ t^(−10)` once `t ≥ 2C`. J8 then gives tests with `q + 1` rows whose workspace has
dimension `O(R^(2(q+1))) = O(t^(26(q+1)))`, so `log dim W = O(log t) = o(st)`, with the gap `1 − t^(−10)`
against `1 − δ`, in letters that admit simultaneous approximation by J7 (iv). J6, which uses `(P′)_p`,
excludes such tests.

*Needs:* §§1.2, 6.1, 7.3, 8.4 and 8.5.

**Checks.**

- For `q = 4`, `A = 1`, `C = 1`: `t ≥ 16` gives `qAR < 16·t^13 ≤ t^14`, and `t ≥ 2` gives
  `Cs/R < 2t^(−11) ≤ t^(−10)`.
- `s = 2^k` with `t² ≤ 2^k < 2t²` exists for every `t ≥ 1`; for `t ≥ 2` it is a prime power (`t = 2` gives
  `s = 4`, `t = 3` gives `s = 16`), while `t = 1` gives `s = 1`, which is not. Since J6 is asymptotic in `t`,
  `s ≍ t²` is all it requires.

### Examples

The parameter choice `d = t^14`, `R ≍ t^13`, `s ≍ t²`.

### Dependencies

§9.1 uses §§1.2, 6.1, 7.3, 8.4 and 8.5.

## Layer 10: The statement-file forms

The manuscript's formal statement files state the two headlines over existential packages of data on
Mathlib's objects. This layer defines those packages, shows that they are determined up to isomorphism, and derives the two headlines from the layers above.

### 10.1 Line packages and étale packages

Sheaves are sheaves of abelian groups on Mathlib's small étale site of a scheme in universe `0`, with
values one universe up, and `Hⁱ` is Mathlib's `CategoryTheory.Sheaf.H`. Define, after OAI26CC
(TateDivisorsSurface.lean, the definitions before `Comparator.tate_divisors_surface`):

- a *Picard package*: an abelian group `Pic_P X` for every scheme `X`, additive pullbacks, and a class map
  from lines (atlases of units satisfying the cocycle condition) onto `Pic_P X`, such that two lines have
  the same class iff their ratio is a coboundary, some line with atlas the ratio of `L` and `M` has class
  `cl L − cl M`, and some line with the pulled-back atlas has the pulled-back class;
- an *inverse-image package* for `f : X → Y`: an additive exact left adjoint of the push-forward, with
  generator-preserving isomorphisms on constant sheaves; it induces pullback on `Hⁱ`;
- an *adic package* of degree `i` at `ℓ`: sheaves `F_n(X)` with transition maps, inverse-image packages and
  coefficient maps, a `ℤ_ℓ`-module `HZ_P(X)` that is the plain inverse limit of the `Hⁱ(X, F_n(X))`, and
  `ℤ_ℓ`-linear pullbacks `pullZ`; `HQ_P = ℚ_ℓ ⊗ HZ_P` and `pullQ = ℚ_ℓ ⊗ pullZ`;
- a *Kummer package* for a Picard package at `ℓ`: an adic package of degree two with `F_n(X)` the kernel of
  `ℓⁿ` on `𝔾_m`, Kummer exactness where `ℓ` is a unit, an additive bijection `Pic_P X ≅ H¹(X, 𝔾_m)` through
  extension classes, and `c₁ : Pic_P X → HZ_P(X)` through the connecting maps;
- for `X` smooth over a field `k` with `ℓ ≠ 0` in `k` and an algebraic closure `Ω`, the cycle maps
  `cycleZ : ℤ_ℓ ⊗ Pic_P X → HZ_P(X_Ω)` and `cycleQ`, and the action of `Frob_X` by `pullZ`, `pullQ`.

*Needs:* §1.1; Mathlib `CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`.

**Checks.**

- `F₀(X) = 0`, the kernel of `ℓ⁰ = 1`.
- For `X` empty both sides of the divisor headline are zero.

### 10.2 Uniqueness and existence of the packages

Prove:

- (a) any two Picard packages are isomorphic compatibly with class maps and pullbacks; an inverse-image
  package is unique up to unique isomorphism; and any two Kummer packages are isomorphic compatibly with
  `c₁`, `cycleZ`, `cycleQ` and the Frobenius actions, `c₁` being determined in each by the extension
  classes of its Kummer sequences; so the headlines of §§10.3 and 10.5 hold for one choice iff for every
  choice;
- (b) the standard packages exist: `Pic_P X` the line-bundle classes, `F_n(X) = μ_(ℓⁿ)`,
  `HZ_P(X) = lim_n H²(X, μ_(ℓⁿ))` and `c₁` the Kummer class of EtaleCohomologyFoundations §0.9, up to a
  universal sign fixed by the convention for connecting maps, which changes no image; through the
  universe comparison that this roadmap adds at the end of SchemeAndStackFoundations Layer 2 (Exact
  supplier contracts) their `HZ_P`, `cycleQ` and Frobenius are `HZ`, `cl` and Frob of §1.1.

*Needs:* §§1.1 and 10.1; EtaleCohomologyFoundations §0.9; SchemeAndStackFoundations §2.1 and the section
this roadmap adds at the end of SchemeAndStackFoundations Layer 2 (universe invariance of sheaf
cohomology).

**Checks.**

- An adic package whose transition maps are zero has `HZ_P = 0`, the inverse limit along zero maps. In a
  Kummer package the transition relation (the transition map followed by the inclusion into `𝔾_m` is `ℓ`
  times the inclusion one level up) excludes it: on `ℙ¹_k̄` the inclusion of `μ_(ℓ^(n+1))` into `𝔾_m`,
  multiplied by `ℓ`, is nonzero for `n + 1 ≥ 2`.

### 10.3 The divisor headline in statement-file form

Prove, given SurfaceTate(p) for every prime `p`:

- (a) there is a Picard package `P` such that for every prime `ℓ` there is a Kummer package for `P` at `ℓ`
  with the following property: for every finite field `k`, every smooth projective `X` over `k` of Krull
  dimension at most two, every algebraic closure `Ω` of `k` and `ℓ ≠ 0` in `k`, the range of `cycleQ` is the
  subspace of `HQ_P(X_Ω)` fixed by `pullQ(Frob_X)`;
- (b) the same with `cycleZ`, `HZ_P` and `pullZ`.

Locators: OAI26CC, `Comparator.tate_divisors_surface` and `Comparator.tate_divisors_surface_integral`.

Route: take the standard packages of §10.2 (b). Components of dimension at most one are §1.4 and those
of dimension two are SurfaceTate(p), combined by §1.3 (a); (b) follows by §1.2 (c).

*Needs:* §§1.2–1.4 and 10.2.

**Checks.**

- The file allows `X` of dimension zero or one and the empty scheme, where the statement holds without
  hypothesis (§1.4).

### 10.4 The function-field notions of the statement file

Define, after OAI26CC (FunctionFieldBSD.lean): good bases (a finite field `k`, a smooth projective
geometrically connected curve `X` over `k` with integral, locally noetherian `X` all of whose closed points
have finite residue fields and coheight one); the setup conditions at a place `v` (the algebraic closure
of `K` inside the chosen algebraic closure of `K_v` is an algebraic closure of `K`, the integral closure
of the completed local ring at `v` in that algebraic closure is local, and some element of the local
Galois group is a geometric Frobenius at `v`); completions; degrees `deg : Pic_P X → ℝ` with
`deg(cl L) = Σ_v log(q_v)·ord_v`; duals `Dual(D, L)` by the universal property of `0`-families; Néron–Tate
functions `NT(h)` through heights of extending sections of proper models; `Regulator(h, reg)`; systems of
`H¹`-packages and families of local polynomials `P_v(t) = det(1 − (t/q_v)σ)` on inertia invariants;
continuations `(num, den)` in the variable `q^(1−s)`; Néron models by the mapping property; `c_v`; volume
data with `χ = d₀ − d₁`; restriction data and `Ш(A/K; R)`; and the formula, with `Nat.card` and `finprod`.
Prove the comparison with Layer 4: a base is good iff it is a base in the sense of the Conventions; every
place satisfies the setup conditions, because the relative algebraic closure of `K` in an algebraically
closed field is algebraically closed, the integral closure of a complete discrete valuation ring in an
algebraic extension of its fraction field is local, and the Frobenius of the residue field lifts to the
decomposition group; completions are the `K_v`; `deg` is `log q` times the degree of divisors; `Dual`
determines `A^∨` with its
Poincaré bundle; `NT` determines the pairing of §4.4; `Regulator` gives `Reg(A/K)`; a family of local
polynomials is `P_v(t) = P_v(A, t/q_v)` of §4.3; continuations are the rational continuation of §4.3 in
`q^(1−s)`; Néron models are those of NeronModelsAndSemistableAbelianVarieties §1.1; volume data give
`χ(B, Lie 𝒜)`; `Ш(A/K; R)` is `Ш(A/K)` for every choice of restriction data; and the formula is the right
side of BSD(A), `Nat.card` being `0` only when `Ш` is infinite.

*Needs:* §§4.1–4.5 and 10.2; NeronModelsAndSemistableAbelianVarieties §§1.1 and 2.2.

**Checks.**

- For `A = Spec K`: `A(K) = 0`, `Ш = 0`, every `P_v = 1`, `num = den = 1` is a continuation, the Néron model is
  `X`, `Lie = 0`, `χ = 0`, every `c_v = 1`; the order is `0` and the formula is `1`.

### 10.5 The function-field headline in statement-file form

Prove, given SurfaceTate(p) for every prime `p`: there are a Picard package and a system of
`H¹`-packages such that every base is good and, with completions and degrees for it, every place
satisfies the setup conditions of §10.4 and, for every abelian
variety `A` over its function field there are restriction data and volume data for every Néron model with
the following: `Ш(A/K; R)` is finite; `A(K)` is finitely generated with finite torsion; a dual exists; for
every dual `rank A = rank D`, there is exactly one `h` with `NT(h)` and for it exactly one `reg` with
`Regulator(h, reg)`; a Néron model exists; there is exactly one family of local polynomials; every such
family has a continuation; and for all these data the continued `L` is meromorphic on `ℂ`, has order
`rank A` at `1`, the formula `c` is nonzero, and `L(s)/(s − 1)^(rank A) → c` (OAI26CC,
`Comparator.birch_swinnerton_dyer`).

Route: the standard packages of §10.2; §10.4 carries every clause to Layer 4 and gives the setup
conditions; finite generation and the
dual are §§4.4 and 4.1, existence of Néron models is NeronModelsAndSemistableAbelianVarieties §1.9,
uniqueness and existence of local polynomials and continuations are §4.3, and finiteness of `Ш`, the order
and the leading coefficient are §5.4.

*Needs:* §§4.1, 4.3, 4.4, 5.4, 10.2 and 10.4; NeronModelsAndSemistableAbelianVarieties §1.9.

### Examples

The zero abelian variety; the empty scheme and `ℙ¹` in the divisor headline.

### Dependencies

§10.1 uses §1.1 and Mathlib's sheaf cohomology on the small étale site. §10.2 uses §§1.1 and 10.1,
EtaleCohomologyFoundations §0.9, SchemeAndStackFoundations §2.1 and the section this roadmap adds at the
end of SchemeAndStackFoundations Layer 2. §10.3 uses §§1.2–1.4
and 10.2. §10.4 uses §§4.1–4.5 and 10.2 and NeronModelsAndSemistableAbelianVarieties §§1.1 and 2.2. §10.5
uses §§4.1, 4.3, 4.4, 5.4, 10.2 and 10.4 and NeronModelsAndSemistableAbelianVarieties §1.9.

## Downstream consumers

No roadmap takes divisor Tate in characteristic `p`, or the Birch–Swinnerton-Dyer formula over global
function fields, as an input. GrossZagierAndArithmeticHeightsPartII §2.2 proves Tate classes for one
family of varieties and does not assert the general conjecture. MotivesAndAlgebraicCycles, on which this
roadmap builds, does not cite it. The natural consumers are a roadmap that proves the joint statements
J6–J8, and roadmaps on the arithmetic of abelian varieties over global function fields that need
finiteness of `Ш` or the leading coefficient.

## Scope and ownership

This roadmap owns:

- the Kummer-class predicates over finite fields, the surface statement SurfaceTate(p) and the case of
  dimension at most one (Layer 1);
- the consequences of the divisor statement for one variety over a finite field: independence of `ℓ`, the
  pole order, finiteness of the Brauer group and the Artin–Tate formula, with the flat and crystalline
  statements at `p` they use (Layer 2). The pole order and the Artin–Tate formula need the zeta factors
  of WeilConjectures, which builds on MotivesAndAlgebraicCycles;
- the reductions of de Jong–Morrow and Ambrosi–Kahn, Morrow's variational theorem for divisors, and their
  consequences in characteristic `p` (Layer 3), which need PadicDifferentialEquationsAndRigidCohomology,
  a roadmap that also builds on MotivesAndAlgebraicCycles;
- the Tate–Shafarevich group with all places, the L-function with all Euler factors, the regulator, the
  Tamagawa and Lie factors and the Birch–Swinnerton-Dyer predicate for abelian varieties over global
  function fields (Layer 4). HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology
  define `Ш` over number fields only;
- the Artin–Grothendieck comparison, finiteness of `Ш` and the formula given SurfaceTate(p), and the
  theorem of Kato and Trihan with the comparison of its normalization with that of Layer 4 (Layer 5);
- the statements of the planar input and of the joint statements J6–J8, and the deduction of
  SurfaceTate(p) from them (Layers 6–9);
- the statement-file packages, their uniqueness and the two statement-file headlines (Layer 10).

It leaves to other roadmaps, by section:

- the predicate "Tate in codimension p", its finite-extension API and the implication from rational to
  integral divisor Tate over finite fields: MotivesAndAlgebraicCycles §7.2. That section also records, as
  proof targets, the equivalence, for a surface fibred with connected fibres over a curve with smooth
  generic fibre of Jacobian `J`, of divisor Tate, finiteness of the Brauer group, finiteness of `Ш(J)`
  and BSD for `J`. This roadmap proves three arrows of it in other forms: §2.2 proves that divisor Tate
  at one `ℓ` makes the whole group `H²(Y, 𝔾_m)` finite, its `p`-part included, for every smooth
  projective `Y` over a finite field, fibred or not, of every dimension; §5.1 (b) proves the isomorphism
  `Br(Y) ≅ Ш(J/K)` for regular models with a section; and §5.3 proves that finiteness of one primary part
  of `Ш(A/K)` gives BSD(A) for every abelian variety `A`, with the L-function, `Ш` and the formula of
  Layer 4, which §7.2 does not define. The converse arrows, from finiteness of the Brauer group or of
  `Ш(J)` back to divisor Tate and from BSD for `J` to the other three, and the equivalence itself remain
  MotivesAndAlgebraicCycles §7.2's;
- Weil cohomology, cycle classes and the étale and crystalline realizations: MotivesAndAlgebraicCycles
  §§2.2, 2.4, 2.7 and 2.9; Kummer classes, traces, adic realizations, continuous actions, topological
  invariance, purity and weak Lefschetz: EtaleCohomologyFoundations §§0.9, 0.11, F.0.4, F.3, F.4.2–F.4.6,
  F.6 and F.7; numerical classes and the finiteness of numerically trivial classes over finite fields:
  AlgebraicModuliForArithmeticGeometryPartII §§1.2 and 2.12; crystalline cohomology, crystalline weak
  Lefschetz, base change and the logarithmic Hodge–Witt sheaves: CrystallineCohomology §§CR.3.2–CR.3.5,
  CR.4.7 and CR.4.8;
- zeta factors and purity: WeilConjectures §§1.4 and 3.2; weights, hard Lefschetz and the orthogonality
  of invariant and vanishing cohomology: DeligneWeightsAndPurity §§7.12, 8.3, 9.6 and 9.12; Lefschetz
  pencils and Deligne's least common multiple theorem: LefschetzPencilsAndVanishingCycles §§3.4, 3.5 and
  5.11; the trace formula: InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; Lang's theorem:
  ReductiveGroupsPartII §RG2.3.7;
- Néron models, invariant differentials, component groups, the Chevalley decomposition and local Euler
  polynomials: NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9, 1.11, 2.2, 2.3 and 5.6,
  ArithmeticGaloisRepresentations §6.3; function-field heights, Lang–Néron and
  positivity: HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11; duals and Jacobians:
  JacobianChallenge §§D.8, E.3 and E.4; Poincaré reducibility: AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5;
- resolution of excellent surfaces: AdicCoefficientsAndComparisonsPartII §0.11;
- geometric prices: ArithmeticTensorPrices §§8.5, 9.2 and 9.3; spectral points: AsymptoticSpectra §§1.2
  and 3.1. SpectralPointsOfPlacedTensors defines spectral points on a party set and the wires `E_ab(q)`
  in the same way; this roadmap uses its definitions through those two roadmaps;
- gerbes and root stacks: AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and SchemeAndStackFoundations
  §1.21; strict local rings, henselian lifting and Néron–Popescu desingularization, quasi-coherent
  cohomology, the comparison of fppf and étale cohomology, the Kummer sequences, Hochschild–Serre,
  Riemann–Roch on curves, norms of line bundles, Bertini's theorem, de Jong's alterations and the Chow
  blow-up formula: SchemeAndStackFoundations §§0.12, 0.14, 0.15, 2.6, 2.10, 2.11, 2.15, 3.3, 3.5, 4.13,
  4.19 and 5.7.

Outside this roadmap: the proofs of the joint statements J6–J8, which occupy the manuscript's Parts I
and II, and the manuscript's second computation of the leading coefficient through Weil-étale
cohomology (OAI26TCD, §13.2), which the route of Layer 5 does not need. Tate classes in codimension at
least two other than one-cycles, and characteristic zero, are not treated.

**Provenance of the formal statements.** The formal library that accompanies the manuscript (OAI26lib)
reaches the function-field headline by another route: it uses a planar statement of a different form
for every field of characteristic `p` (its class `Prices.Existence`) and resolution of singularities in
every dimension in characteristic `p` (`SupportedLogResolution`), for which it supplies its own terms.
Resolution in every dimension is not known in the literature beyond dimension three
(AdicCoefficientsAndComparisonsPartII §§0.11–0.12). No statement of this roadmap takes either as a
hypothesis: the route of Layer 5 uses only SurfaceTate(p) and published theorems, and the planar input
of Layer 6 is the one the manuscript uses.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Sheaf.H` (Ext from the constant sheaf) and `AlgebraicGeometry.Scheme.smallEtaleTopology`,
  for the finite levels and the statement-file packages (§§1.1, 10.1).
- `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean): the
  intersection of the kernels of restriction to the absolute Galois groups of a family of field
  extensions; used in degree one for the completions (§4.2). It quantifies over an arbitrary family of
  fields; the family of all completions is the choice made here.
- `meromorphicOrderAt`, for the order of `L(A, s)` at `s = 1` (§4.3).
- `MeasureTheory.Measure.addHaarMeasure` (MeasureTheory/Measure/Haar/Basic.lean), for the Haar measures
  of the comparison of §5.3 (b).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.LineBundleClass` (AlgebraicGeometry/LineBundle/Class.lean): Picard groups.
- `TauCeti.AlgebraicGeometry.AbelianVariety` (AlgebraicGeometry/AbelianVariety/Basic.lean): abelian
  varieties.
- `TauCeti.IsFunctionField`, `TauCeti.Place`, `TauCeti.Place.Completion`, `TauCeti.Place.degree`
  (FieldTheory/FunctionField): global function fields, places, completions and degrees.
- `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.asymptoticSpectrum`: tensors on a
  finite party set, restriction and spectral points (Layer 6).
- `TauCeti.subsingleton_brauerGroup_of_finite`: the Brauer group of a finite field is trivial (a Check of
  §2.2).

### From TauCetiRoadmap.MotivesAndAlgebraicCycles

§0.4 (algebraic equivalence), §2.2 (classical Weil cohomology: Poincaré pairings and cycle classes
compatible with products and degrees), §2.4 (`cycleClassFromChern` and the leading-term formula), §2.7
(the étale realization, its Kummer Tate line and the trace normalization), §2.9 (the crystalline
realization, its Poincaré duality and the Frobenius on cycle classes) and
§7.2 (Tate in codimension `p`, its finite-extension norm and rational ⇒ integral divisor Tate over finite
fields, assumed as stated there).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§0.9 (Kummer first Chern classes at finite level), §0.11 (the smooth trace and curve duality), §F.0.4
(étale topological invariance), §F.3 (finiteness), §F.4.2 (classical adic realization and finite-level
limits), §F.4.4 (integral finiteness), §F.4.5 (rational realization and finite dimension), §F.4.6
(continuous Galois actions), §F.6 (smooth purity and Gysin maps), §F.7 (weak Lefschetz).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.12 (étale neighbourhoods and strict local rings), §0.14 (henselian pairs and lifting along smooth
algebras), §0.15 (Néron–Popescu desingularization), §1.21 (root stacks), §2.1 (pullback on sites), §2.6
(quasi-coherent cohomology), §2.10 (fppf and étale cohomology of smooth groups), §2.11 (the Kummer
sequences, fppf included), §2.15 (Hochschild–Serre), §2.22 (the cohomological Brauer group), §3.3
(Riemann–Roch for vector bundles on curves), §3.4 (Picard groups and divisor classes), §3.5 (norms of
line bundles), §4.13 (Bertini's theorem over an infinite field), §4.19 (de Jong's alteration theorem),
§5.1 (Chow groups and `Pic = CH¹`), §5.7 (the Chow blow-up formula), §5.10 (Hodge index on surfaces).

**Addition to Layer 2 (sites and scheme cohomology), a section the package adds at the end of that
layer.** Let `C` be a site whose topology has a dense subsite that is essentially `u`-small (as the
affine étale schemes are in the small étale site of a scheme), so that its categories of abelian sheaves
in universes `u` and `u + 1` are Grothendieck abelian, and let `G` be a sheaf of abelian groups with
values in universe `u`. The lift of `G` to universe `u + 1` induces isomorphisms `Hⁱ(G) ≅ Hⁱ(G↑)` on
Mathlib's `CategoryTheory.Sheaf.H` for every `i`, natural in `G`, compatible with the connecting maps of
short exact sequences and with pullback along morphisms of sites. Route: the lift is exact, fully
faithful and commutes with sheafification and with constant sheaves; every cover is refined by one drawn
from the dense subsite and indexed in universe `u`, and the lift carries injectives to objects acyclic
for the Čech complexes of those covers; both sides are universal `δ`-functors agreeing in degree zero.
Used in §10.2.

### From TauCetiRoadmap.PurityForFlatCohomology

§7.4 (regular local rings are factorial).

### From TauCetiRoadmap.WeilConjectures

§1.4 (the cohomological expression of `Z(X, T)`) and §3.2 (integral, `ℓ`-independent factors `P_i` with
reciprocal roots of absolute value `q^(i/2)`).

### From TauCetiRoadmap.DeligneWeightsAndPurity

§7.12 (weight bounds for `Hⁱ_c` and `Hⁱ` over a finite field), §8.3 (generic mixedness of `R^i f_*`),
§9.6 (hard Lefschetz over an algebraically closed field, Galois-equivariant for a model over a subfield),
§9.12 (invariant and vanishing cohomology of a hyperplane section are orthogonal complements).

### From TauCetiRoadmap.InverseGaloisAndArithmeticFundamentalGroups

§IG.0.T3 (the rational constructible trace formula for all powers of Frobenius).

### From TauCetiRoadmap.LefschetzPencilsAndVanishingCycles

§3.4 (existence of Lefschetz pencils after a Veronese embedding), §3.5 (characteristic two and finite
fields), §5.11 (Frobenius polynomials of the fibres: Deligne's least common multiple theorem).

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.7.7 (equality of crystalline and `ℓ`-adic Weil factors, Katz–Messing).

### From TauCetiRoadmap.CrystallineCohomology

§CR.3.2 (base change), §CR.3.3 (cup products, `c₁` and the Leray spectral sequence), §CR.3.4 (Frobenius
and Künneth), §CR.3.5 (crystalline weak Lefschetz with bounded line-bundle cohomology), §CR.4.7 (the
crystalline comparison, Frobenius and slopes), §CR.4.8 (logarithmic Hodge–Witt sheaves and the exact
sequences of Illusie and Shiho).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

§1.2 (the numerical group of a proper scheme over a field is free of finite rank), §2.12 (over an
algebraic extension of a finite field, numerically trivial line bundles have finite order).

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.3.7 (Lang's theorem for smooth connected groups over a finite field).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§1.1 (the Néron mapping property), §1.9 (existence over Dedekind schemes), §1.11 (the
invariant-differential lattice `ω`, whose dual is `Lie 𝒜`), §2.2 (component groups), §2.3 (the Chevalley
decomposition of the identity fibre), §5.6
(integrality and `ℓ`-independence of local Euler polynomials over a nonarchimedean local field, equal
characteristic included).

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

§6.3 (the local Euler factor `det(1 − TΦ_v)` on inertia invariants of `V_ℓ(A)^∨`).

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

§0.10 (polarized function fields, weights `deg v`), §0.19 (Néron–Tate heights), §0.21 (the bilinear form and
its Poincaré comparison), §1.0a (points of abelian varieties), §1.10 (Lang–Néron), §1.11 (the height kernel
over a function field).

### From TauCetiRoadmap.JacobianChallenge

§D.8 (the Jacobian over any field), §E.3 (the dual abelian variety and Poincaré bundle), §E.4 (duality API).

**Addition to Layer E (abelian varieties), a section the package adds at the end of that layer.** Let `A`
be an abelian variety of dimension `g ≥ 1` over an infinite field `K`. There is a smooth projective
geometrically connected curve `Γ ⊂ A^∨` through `0`, a complete intersection of `g − 1` members of a very
ample linear system (for `g = 1`, `Γ = A^∨`), such that restriction of line bundles
`A ≅ Pic⁰(A^∨) → Pic⁰(Γ) = Jac(Γ)` is a closed immersion. Route (after OAI26TCD, Proposition 13.2, proof,
pp. 62–63): cut `Γ` out by `g − 1` general members through `0` of a high multiple of a very ample system
`|H|` (Bertini over an infinite field, SchemeAndStackFoundations §4.13). Every `M` in `Pic⁰` of `A^∨_K̄`
makes `M(−jH)`, `j ≥ 1`, a translate of `O(−jH)`, so by Serre duality and Serre vanishing it has no
cohomology in degrees below `g`; the Koszul resolution of `O_Γ` then shows that restriction to `Γ` is
bijective on `H⁰(M)` and injective on `H¹(M)`. For `M = O` this makes `Γ` geometrically connected and the
map to `Jac(Γ)` injective on tangent spaces `H¹(O)`. If `M|_Γ` is trivial, `M` has a nonzero section,
whose divisor is effective and numerically trivial, hence zero, so `M ≅ O`. A homomorphism of abelian
varieties that is injective on geometric points and on tangent spaces is a closed immersion. Used in
§5.2.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A6.3 (images of homomorphisms) and §A6.5 (Poincaré complete reducibility).

### From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII

§0.11 (universal resolvability of quasi-excellent surfaces).

### From TauCetiRoadmap.FunctionFieldArithmetic

§0.2 (a function field over a finite field with exact constants has a divisor of degree one).

### From TauCetiRoadmap.ArithmeticTensorPrices

§8.5 (geometric prices), §9.2 (b) (labels and wires), §9.3 (b)–(c) (prices for the trivial absolute value
are scaled logarithms of spectral points, with wire pseudometric the Euclidean distance and shared-bit
price `V₁`).

### From TauCetiRoadmap.AsymptoticSpectra

§1.2 (the duality theorem and asymptotic spectra) and §3.1 (restriction and tensor rank).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§4.1 (gerbes), §4.2 (bandings), §4.3 (neutralizations and the `H²` classification).

## References

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19, 2026
  edition, OpenAI Math Release preprint, not peer reviewed. Main Theorem, Theorems 1.1, 1.2, 2.7, 2.20,
  3.11, 5.1, Lemmas 2.12, 3.1, 13.1, Proposition 13.2, Corollary 14.1, §§3.5.1, 12.4, 13.2, Definitions
  2.1–2.6, 2.18 and 3.2–3.10.
- **OAI26CC.** OpenAI, statement files TateDivisorsSurface.lean and FunctionFieldBSD.lean
  (`Comparator.tate_divisors_surface`, `Comparator.tate_divisors_surface_integral`,
  `Comparator.birch_swinnerton_dyer`), 2026. In the files these names lie in the namespace
  `OAI.ArithmeticGeometry.FunctionField`, which this README omits throughout.
- **OAI26lib.** OpenAI, the formal library accompanying the OpenAI Math Release preprints, 2026,
  consulted as text for the provenance note.
- **GEI21.** T. H. Geisser, *Tate's conjecture and the Tate–Shafarevich group over global function
  fields*, J. Inst. Math. Jussieu 20 (2021); arXiv:1801.02406v2. Theorem 1.1, Corollary 5.4.
- **GS20.** T. H. Geisser and T. Suzuki, *A Weil-étale version of the Birch and Swinnerton-Dyer formula
  over function fields*, J. Number Theory 208 (2020); arXiv:1812.03619v2. Conjectures 2.1, 2.2,
  Propositions 3.2, 4.1–4.4, Corollary 4.5.
- **MOR19.** M. Morrow, *A variational Tate conjecture in crystalline cohomology*, J. Eur. Math. Soc. 21
  (2019); arXiv:1408.6783v2. Theorem 1.4 (Theorem 0.2), Corollary 1.5, Theorem 2.6, Corollary 3.4,
  Proposition 4.1, Lemma 4.2, Theorem 4.3.
- **AMB18.** E. Ambrosi, *A note on the behaviour of the Tate conjecture under finitely generated field
  extensions*, Pure Appl. Math. Q. 14 (2018); arXiv:1810.06480v3. Corollaries 1.2.2, 1.2.3.
- **KAH23.** B. Kahn, *Sur la conjecture de Tate pour les diviseurs*, Essent. Number Theory 2 (2023);
  arXiv:2205.05287v3, whose numbering is cited. Théorèmes 1, 2 and the proof of Théorème 2, Proposition 3
  and its proof, Remarque 1.
- **CTS09.** J.-L. Colliot-Thélène and T. Szamuely, *Autour de la conjecture de Tate à coefficients `ℤ_ℓ`
  pour les variétés sur les corps finis*, arXiv:0902.1666v3. §2.
- **TAT66.** J. Tate, *On the conjectures of Birch and Swinnerton-Dyer and a geometric analog*, Séminaire
  Bourbaki, Exposé 306 (1964–1966). §1, Theorem 3.1, §4 Conjecture (C), Theorem 5.2.
- **MIL75.** J. S. Milne, *On a conjecture of Artin and Tate*, Ann. of Math. 102 (1975). Theorems 4.1, 6.1.
- **MIL86.** J. S. Milne, *Values of zeta functions of varieties over finite fields*, Amer. J. Math. 108
  (1986). Theorem 0.2, Proposition 0.3, Theorems 1.4, 1.11, Corollary 1.12, Theorem 1.14, Proposition
  1.15, Lemmas 6.1, 6.2, Proposition 6.3, Corollary 6.4, Remarks 8.5, 8.7, Lemma 9.1, Proposition 9.2.
- **MIL88.** J. S. Milne, *Motivic cohomology and values of zeta functions*, Compositio Math. 68 (1988).
  Proposition 6.4, Remarks 6.5, 6.7, §8.
- **KT03.** K. Kato and F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic
  p > 0*, Invent. Math. 153 (2003). The main theorem, p. 541, in the form of GS20, Conjecture 2.2.
- **GAB83.** O. Gabber, *Sur la torsion dans la cohomologie l-adique d'une variété*, C. R. Acad. Sci.
  Paris Sér. I Math. 297 (1983), no. 3, 179–182. The theorem of the note.
