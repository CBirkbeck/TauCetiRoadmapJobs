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
  connected over `k′`, and `(C_ℚ)(X/k, ℓ)` holds iff `(C_ℚ)(X/k′, ℓ)` holds: the `Gal(k̄/k)`-module
  `HQ(X/k)` is induced from the `Gal(k̄/k′)`-module `HQ(X/k′)`.
- (c) For a finite extension `k″/k`, `(C_ℚ)(X_(k″), ℓ)` implies `(C_ℚ)(X, ℓ)`.

Route: (a) by the last bullet of §1.1. (b) `X ×_k k̄` is the disjoint union of the conjugates of
`X ×_(k′) k̄`, permuted transitively. (c) `HQ(X_(k″)) = HQ(X)` with Frobenius `Frob^[k″:k]`, and a
Frob-fixed class `y = Σ a_i cl(L_i)` with `L_i` on `X_(k″)` gives `[k″:k]·y` as the class of the norm of
`Σ a_i L_i`. This is the finite-extension norm of MotivesAndAlgebraicCycles §7.2 (its API), read through
§1.2.

*Needs:* §§1.1–1.2; MotivesAndAlgebraicCycles §7.2.

**Checks.**

- `X = ℙ¹` over `𝔽_(q²)`, viewed over `𝔽_q`, is connected and not geometrically connected.
  `HQ(X) = ℚ_ℓ²`, Frob swaps the coordinates, the fixed part is the diagonal, and `cl(O(1)) = (1, 1)`
  spans it. Over the constant field `𝔽_(q²)`, `HQ = ℚ_ℓ` with trivial Frobenius.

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

- A curve whose closed points all have degrees `2` or `3` still has `cl_X` onto `ℤ_ℓ`, since
  `gcd(2, 3) = 1`. If all closed points had even degree, the image for `ℓ = 2` would be `2ℤ_2`, and
  F. K. Schmidt's theorem is what excludes this.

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
zeta function at `s = 1`, the finiteness of its Brauer group and, for a surface, the Artin–Tate formula.

### 2.1 The Picard number and the pole of the zeta function

Let `Y` be smooth projective over `𝔽_q`. Prove:

- (a) if `(C_ℚ)(Y, ℓ)` holds for one prime `ℓ ≠ p`, it holds for every prime `ℓ ≠ p` (MIL86,
  Proposition 0.3, p. 300; TAT66, Theorem 5.2, p. 436, for surfaces);
- (b) if `Y` is a surface and `(C_ℚ)(Y, ℓ)` holds for one `ℓ ≠ p`, then the multiplicity of `q` as a
  reciprocal root of `P_2(Y, T)` is `ρ(Y)`, equivalently `−ord_(s=1) ζ(Y, s) = ρ(Y)`, and Frob acts
  semisimply on the generalized eigenspace of `HQ(Y)` for the eigenvalue `1` (TAT66, Theorem 5.2
  (ii)–(iv), p. 436; MIL75, Theorem 4.1, p. 525; OAI26TCD, §12.4, last paragraph, p. 61).

Route for (b). On each geometric component the intersection form is nondegenerate on the span `N_ℓ`
of the geometric divisor classes in `HQ(Y)`, by the Hodge index theorem and the agreement of numerical
and homological equivalence for divisors up to torsion (SchemeAndStackFoundations §5.10). Frob acts on
`N_ℓ` through a finite group, and its fixed part has dimension `ρ(Y)` (orbit sums). The orthogonal
complement `N_ℓ^⊥` is Frob-stable, and `(C_ℚ)` excludes a fixed vector, hence any generalized
eigenvector for `1`, in it. So `1` has algebraic multiplicity `ρ(Y)` on `HQ(Y)`, that is `q` on the
untwisted `H²`. By purity (WeilConjectures §3.2) no other `P_i` has `q` as a reciprocal root, which
gives the pole order. Then (a) for surfaces follows, because the multiplicity is independent of `ℓ`;
in general it is the argument of MIL86, Section 8.

*Needs:* §§1.1–1.3; SchemeAndStackFoundations §5.10; WeilConjectures §§1.4 and 3.2.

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
characteristic `≠ 2` MIL75, Theorem 4.1, p. 525.

Route: the source's. Away from `p`, `(C_ℤ)` (§1.2) and the Kummer sequences give that the `ℓ`-primary
part of `H²(Y, 𝔾_m)` has trivial Tate module, hence is finite, and is zero for almost all `ℓ`. At `p`
the source uses the flat cohomology of `μ_(pⁿ)` and the logarithmic de Rham–Witt complex, with the
integral form of the divisor statement.

*Needs:* §§1.1–1.2; §2.1; SchemeAndStackFoundations §2.22.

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
`p ≠ 2`; MIL86, Theorem 0.4 (b), p. 301, with the exponent of MIL88, Remark 6.5, p. 94, and the
corrections of MIL88, §8, p. 100, covers every characteristic; OAI26TCD, Corollary 14.1 and its proof,
pp. 74–76, states this form. The sign `(−1)^(ρ−1)` of `det(D_i·D_j)` is the Hodge index theorem.

*Needs:* §§2.1–2.2; MotivesAndAlgebraicCycles §0.4; SchemeAndStackFoundations §5.10; WeilConjectures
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

### Examples

`ℙ²`, `ℙ¹ × ℙ¹`, `E × E` and `E × E′` over `𝔽_q`; `ℙ²` over `𝔽_(q²)` viewed over `𝔽_q`.

### Dependencies

§2.1 uses §§1.1–1.3, SchemeAndStackFoundations §5.10 and WeilConjectures §§1.4 and 3.2. §2.2 uses
§§1.1–1.2, §2.1 and SchemeAndStackFoundations §2.22. §2.3 uses §§2.1–2.2, MotivesAndAlgebraicCycles §0.4,
SchemeAndStackFoundations §5.10 and WeilConjectures §3.2.

## Layer 3: Divisor and one-cycle Tate classes in characteristic p

This layer passes from surfaces over finite fields to all smooth projective varieties over all fields
finitely generated over `𝔽_p`, and from divisors to one-cycles.

### 3.1 From surfaces to all varieties over a finite field

Let `k` be a finite field of characteristic `p` and `ℓ ≠ p`. Prove: if `(C_ℚ)(S, ℓ)` holds for every
surface `S` over every finite extension of `k`, then `(C_ℚ)(X, ℓ)` holds for every smooth projective
`X` over `k` (de Jong's theorem, as proved in MOR19, Theorem 4.3, with Lemma 4.2, Proposition 4.1 and
Corollary 1.5; the step from dimension `d + 1` to `d ≥ 3` as in KAH23, proof of Théorème 2; OAI26TCD,
Corollary 14.1, proof, pp. 74–75).

Route: the source's. By §1.3 take `X` geometrically connected of dimension `d`; dimensions `≤ 2` are
the hypothesis and §1.4. For `d = 3`, after a finite extension choose a smooth ample surface section in
a Lefschetz pencil (LefschetzPencilsAndVanishingCycles §3.4) whose multiplicity of the eigenvalue `q`
on untwisted `H²` is at most that of `X`, by Deligne's least common multiple theorem; weak Lefschetz
identifies the two generalized eigenspaces. The equality of `ℓ`-adic and crystalline multiplicities
(PadicDifferentialEquationsAndRigidCohomology §RD.7.7, Katz–Messing), crystalline weak Lefschetz and
Morrow's lifting criterion for crystalline divisor classes (MOR19, Corollary 1.5) lift the divisors of
the section to rational divisors on `X`. For `d ≥ 4` restriction to a smooth hyperplane section is an
isomorphism on `H²` and the same comparison runs by induction.

*Needs:* §§1.2–1.4; LefschetzPencilsAndVanishingCycles §3.4; PadicDifferentialEquationsAndRigidCohomology
§RD.7.7; MotivesAndAlgebraicCycles §2.9.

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

Route: Kahn's. Extend the statement to smooth open varieties over the same field (KAH23, Théorème 1:
semi-purity for the localization sequence, weights of `H¹` of a smooth variety, an alteration by a
smooth projective variety). Then spread a smooth projective `K`-variety out to a smooth projective
family over a smooth model of the field of constants, and use the degeneration of the Leray spectral
sequence given by hard Lefschetz (DeligneWeightsAndPurity §9.6) to make
`H²(𝒳, ℚ_ℓ(1))^G → H²(X, ℚ_ℓ(1))^(G_K)` onto.

*Needs:* §1.2; MotivesAndAlgebraicCycles §7.2; DeligneWeightsAndPurity §9.6.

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
(DeligneWeightsAndPurity §9.6) makes `η^(e−2) ∪ − : H²(1) → H^(2e−2)(e − 1)` a `G_K`-equivariant
isomorphism. It sends `cl(D)` to the class of `D·L^(e−2)`, so §3.3 (a) gives the one-cycle statement.

*Needs:* §3.3; DeligneWeightsAndPurity §9.6; MotivesAndAlgebraicCycles §2.7.

**Checks.**

- For `e = 2` the statement is §3.3 (a).
- For `X = ℙ³`, `H⁴(ℙ³, ℚ_ℓ(2)) = ℚ_ℓ` is spanned by a line, the image of a plane under `η`.

### Examples

`ℙ³` with a smooth quadric section; an Enriques surface at `ℓ = 2`.

### Dependencies

§3.1 uses §§1.2–1.4, LefschetzPencilsAndVanishingCycles §3.4, PadicDifferentialEquationsAndRigidCohomology
§RD.7.7 and MotivesAndAlgebraicCycles §2.9. §3.2 uses §1.2, MotivesAndAlgebraicCycles §7.2 and
DeligneWeightsAndPurity §9.6. §3.3 uses §§1.2, 3.1 and 3.2. §3.4 uses §3.3, DeligneWeightsAndPurity §9.6
and MotivesAndAlgebraicCycles §2.7.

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
(NeronModelsAndSemistableAbelianVarieties §2.2), and `χ(B, Lie 𝒜)` the Euler characteristic of the Lie
algebra of `𝒜`, the locally free sheaf of rank `g` on `B` given by the tangent spaces along the zero
section. Prove that `c_v ≥ 1` for every `v` and `c_v = 1` at every place of good reduction.

Define BSD(A) to say: `Ш(A/K)` is finite; `ord_(s=1) L(A, s) = r`, where `r = rank A(K)`; and

    lim_(s→1) L(A, s)/(s − 1)^r  =  #Ш(A/K) · Reg(A/K) · q^χ(B, Lie 𝒜) · ∏_v c_v / ( #A(K)_tors · #A^∨(K)_tors ).

Prove that the formula is equivalent to the form with `(1 − q^(1−s))^r` on the left and the regulator
of HeightsRationalPointsAndObstructions' normalization on the right (GS20, Corollary 4.5). Locators:
OAI26TCD, §1.2 and formula (1.1), p. 2; GS20, Conjecture 2.1, Proposition 4.4 and Corollary 4.5; TAT66,
§1.

*Needs:* §§4.1–4.4; NeronModelsAndSemistableAbelianVarieties §§1.9 and 2.2.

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
§4.5 uses §§4.1–4.4 and NeronModelsAndSemistableAbelianVarieties §§1.9 and 2.2.

## Layer 5: Finiteness of Ш and the Birch–Swinnerton-Dyer formula

This layer proves finiteness of `Ш` and the formula for every abelian variety over a global function
field of characteristic `p`, given SurfaceTate(p).

### 5.1 Regular models and the Artin–Grothendieck comparison

Let `Γ` be a smooth projective geometrically connected curve over `K` with a `K`-point.

- (a) There is a proper flat `π : Y → B` with `Y` regular, projective and integral, generic fibre `Γ`,
  `π_*O_Y = O_B`, geometric fibres connected and a section; `Y` is a smooth projective geometrically
  connected surface over `𝔽_q`. Route (OAI26TCD, Proposition 13.2, proof, p. 63): normalize a projective
  closure of `Γ` over `B` and resolve the resulting excellent surface (AdicCoefficientsAndComparisonsPartII
  §0.11); flatness by torsion-freeness over the local rings of `B`; `π_*O_Y = O_B` by normality of `B` and
  geometric integrality of `Γ`; connected fibres by Stein factorization; smoothness because `𝔽_q` is
  perfect; the section by properness.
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

Route. For `g = 0` there is nothing to prove. Otherwise, `K` being infinite, the addition to
JacobianChallenge Layer E (Exact supplier contracts) gives a curve `Γ ⊂ A^∨` through `0` with a closed
immersion `i : A → J = Jac(Γ)`. Take `Y` as in §5.1 (a). It is a surface over `𝔽_q`, so `(C_ℚ)(Y, ℓ)`
holds by SurfaceTate(p), `Br(Y)` is finite by §2.2, and `Ш(J/K)` is finite by §5.1 (b). For the kernel
of `i_* : H¹(K, A) → H¹(K, J)`: a complement `B′ ⊆ J` and a homomorphism `e : J → B′` with `e ∘ i = 0`
and `(ker e)/A` finite (AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5) make the `G_K`-invariants of
`J(K^s)/A(K^s)` an extension of a subgroup of `B′(K)`, finitely generated by §4.4 (a), by a finite
group. So the kernel of `i_*`, a quotient of those invariants, is finitely generated, and torsion by
§4.2, hence finite. Then `Ш(A/K) → Ш(J/K)` has finite kernel and finite image.

*Needs:* §§1.2, 2.2, 4.2, 4.4 and 5.1; JacobianChallenge Layer E, with its addition;
AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5.

**Checks.**

- For `A` an elliptic curve with a rational point one may take `Γ = A^∨ ≅ A` and `J = A`, and the route
  reduces to §5.1 (b) and §2.2.

### 5.3 The theorem of Kato and Trihan

Prove: let `A` be an abelian variety over a global function field `K`. If for some prime `ℓ`, `ℓ = p`
allowed, the `ℓ`-primary part of `Ш(A/K)` is finite, then BSD(A) holds (KT03, the main theorem of
Chapter I, p. 541; stated in this form in OAI26TCD, §1.1, p. 2, and §13.2, p. 63; GS20, §1 and
Conjecture 2.2). Kato and Trihan define `Ш` with fppf cohomology, which for `A` agrees with the group of
§4.2.

Route: the source's proof. For the primes `ℓ ≠ p` it extends the theorem of Schneider recalled in
GS20, §1.

*Needs:* §§4.2–4.5.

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
SchemeAndStackFoundations §§2.1 and 2.22. §5.2 uses §§1.2, 2.2, 4.2, 4.4 and 5.1, JacobianChallenge
Layer E with its addition and AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5. §5.3 uses §§4.2–4.5.
§5.4 uses §§5.2–5.3.

## Layer 6: The planar input

This layer states the input on spectral points of tensors placed at finitely many points of the
Euclidean plane, and derives it from a geometric price.

### 6.1 Spectral points on finite planar sets

For a field `κ` and a finite set `S ⊂ ℝ²`, a tensor on `S` over `κ` is a Tau Ceti `TauCeti.CoordTensor κ S`,
one leg at each point, with `⊕`, `⊗` and restriction (`TauCeti.CoordTensor.restrictLE`). For `#S ≥ 2`, a
spectral point on `S` over `κ` is an element of `TauCeti.asymptoticSpectrum` for restriction on tensors
on `S` (AsymptoticSpectra §§1.2 and 3.1): a nonnegative function, additive under `⊕`, multiplicative
under `⊗`, monotone under restriction and `1` at the unit tensor. For `x ≠ y` in `S` the binary wire
`w_xy` is the unit tensor `e₁ ⊗ e₁ + e₂ ⊗ e₂` with legs at `x` and `y` and one-dimensional legs
elsewhere.

The planar input `(P′)_p` says: for every finite `S ⊂ ℝ²` with `#S ≥ 2` there are a spectral point `F` on
`S` over `𝔽̄_p` and a real `a > 0` such that `a·log₂ F(w_xy) = ‖x − y‖` for all `x ≠ y` in `S` (OAI26TCD,
Theorem 2.20, p. 15, where `a` is the scale `a·log₂ F(Δ_S(2))`). It is a named input: no statement here
asserts it.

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
`V₁(S)·log₂ Φ_S` on nonzero tensors on `S` for a spectral point `Φ_S` on `S` over `𝔽̄_p`, and §§9.2 (b)
and 9.3 (c) there give the wire `w_xy` the value `V₁({x, y})·log₂ 2 = ‖x − y‖`.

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
`u₁(a), …, u_D(a) ∈ End M_t`, with `u₀(a) = id`. The letters *admit simultaneous approximation* if `D`
grows at most polynomially in `t`, `dim M_t ≤ exp(O(t))`, and at each level one list of templates
(`D`-tuples of endomorphisms of nonzero spaces), of small length and small maximal dimension, serves
every symbol: `(u₁(a), …, u_D(a))` lies in the Zariski closure in `End(M_t)^D`, with these bounds fixed,
of the tuples obtained from a direct sum of templates (repetitions allowed), one identification of its
space with `M_t` for the whole tuple, and errors `R_j` with `codim ⋂_j ker R_j ≤ η_t·dim M_t`, where
`η_t ≤ t^(−10)` (OAI26TCD, Definitions 2.1–2.3, p. 8).

- `ρ(D ⊗ D′) = ρ(D)ρ(D′)`, `ρ(∏ D_i − ∏ D′_i) ≤ Σ ρ(D_i − D′_i)` and `1 − ρ(∏ D_i) ≤ Σ (1 − ρ(D_i))`.

*Needs:* nothing beyond Mathlib's linear algebra.

**Checks.**

- With `π_j = diag(I_j, 0)` on `κ^128`, the rank distance of `diag(π₃₇, π₃₈)` and `I₂ ⊗ π₄₀` is
  `(3 + 2)/256 = 5/256`.
- `ρ(id) = 1` and `ρ(0) = 0`; for `D = π_j ⊗ π_k` on `κ^128 ⊗ κ^128`, `ρ = jk/128²`.

### 7.2 Rank tests and their inputs

A test has `h` rows with signs `ε_i ∈ {1, −1}`, `0 ≤ i < h`, and `s + 1` columns, with set of cells `I`.
For symbols `a = (a_e)_(e∈I)` it is the endomorphism of `M_t^(⊗I) ⊗ W` given by
`T(a) = Σ_ν (⊗_(e∈I) u_(α(ν,e))(a_e)) ⊗ D_ν`, where the workspace `W ≠ 0`, the finite index set, the
indices `α(ν, e) ∈ {0, …, D}` and the `D_ν ∈ End W` do not depend on `a`. For a subgroup `H_t ⊂ ℤ/n` of
bounded order, an array whose rows satisfy `Σ_j a_ij = ε_i ξ` for one `ξ ∈ ℤ/n` is *zero-sum* if `ξ = 0`
and *charged* if `ξ ∉ H_t` (OAI26TCD, Definitions 2.5 and 2.6, p. 9).

*Needs:* §7.1.

**Checks.**

- For `n = 25` and `H_t = 5ℤ/25ℤ`, an array with `ξ = 10` is neither zero-sum nor charged, so a test is
  constrained only at `ξ = 0` and at the twenty values outside `H_t`.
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

Rounding two diagonal blocks to one; tests with `n = 25` and a subgroup of order five.

### Dependencies

§7.1 needs only linear algebra. §7.2 uses §7.1. §7.3 uses §§6.1, 7.1 and 7.2.

## Layer 8: Twisted bundles on a cross

This layer states the two joint statements on surfaces: a Frobenius-fixed class outside the span of
divisors gives Brauer classes of growing order and twisted bundles whose transition matrices at a
crossing point admit simultaneous approximation, and these bundles give rank tests. Notation is that
of Layer 7, with `n = ℓ^t` prime to `p`.

### 8.1 Banded gerbes, pointings and charges

For a `κ`-scheme `Y`, a `μ_n`-gerbe over `Y` is an étale gerbe (AlgebraicModuliForArithmeticGeometry §4.1)
with a band identifying every automorphism sheaf with `μ_n` (§4.2 there). Banded gerbes up to banded
equivalence are classified by `H²(Y, μ_n)` (§4.3 there). A pointing on a closed subscheme `Z ⊂ Y` is a
section of the gerbe over `Z`. It defines a pointed class in the relative group `H²(Y, Z; μ_n)` over the
absolute class in `H²(Y, μ_n)`. A twisted bundle of charge `a ∈ ℤ/n` is a locally free sheaf of finite
rank on the gerbe on which the band acts on fibres by `ζ ↦ ζ^a`. Its pointed restriction is its pullback
along the pointing, a vector bundle on `Z` (OAI26TCD, Definitions 3.2–3.4, p. 19).

- Tensor products add charges, charge zero bundles descend to `Y`, and pullback along the map of gerbes
  that changes the band by `a`-th powers multiplies charges by `a`.

*Needs:* AlgebraicModuliForArithmeticGeometry §§4.1–4.3.

**Checks.**

- On the trivial gerbe `Y × Bμ_n` a bundle of charge `a` is a bundle on `Y` tensored with the character
  `ζ ↦ ζ^a`, and the charges of a tensor product add in `ℤ/n`.

### 8.2 Crosses, corners, frames and letters

Let `X` be a smooth projective surface over `κ`. A cross is an ample divisor `H = H₁ + H₂` of two smooth
connected curves with `H_i² = 0` meeting transversally in one point `z`. Choose parameters `x, y` at `z`
with `H₁ = (y)` and `H₂ = (x)`. For an integer `d ≥ 1` the thickenings `dH_i` meet in the corner
`Z_d = Spec κ[x, y]/(x^d, y^d)`. Let `U` be a twisted bundle that becomes an ordinary bundle along `dH`
through a pointing, `D₀` an effective divisor avoiding `z`, and `M` a `κ`-space of dimension `rk U`. A
frame with poles bounded by `D₀` on branch `i` is a map `e_i : M ⊗ O_(dH_i)(−D₀) → U|_(dH_i)` that is an
isomorphism near `z`. The letters of `U` are the `d²` endomorphisms `u_ij` of `M` with
`e₂⁻¹e₁ = Σ_(0≤i,j<d) u_ij x^i y^j` on `Z_d`, listed in a fixed order, with `u₀ = id` (OAI26TCD,
Definitions 3.5 and 3.6, pp. 19–20).

*Needs:* §§7.1 and 8.1.

**Checks.**

- For `d = 2` and `M = κ²`, the transition `1 + xy·E₁₂` is the identity modulo `x` and modulo `y` but
  sends the frame vector `(0, 1)` to `(xy, 1)`. Its letters are `u₀₀ = I`, `u₁₁ = E₁₂` and `u₀₁ = u₁₀ = 0`.

### 8.3 Root stacks, finite étale monodromy and source bundles

Let `Y` be a fixed smooth projective curve or surface over `κ` with a norm on `N¹(Y)_ℝ`. For a reduced
simple normal crossings divisor `D = Σ D_i`, use the root stack of orders `e_i` prime to `p` along the
`D_i` (SchemeAndStackFoundations §1.21) and gerbes of roots of line bundles of orders prime to `p`, and
let `ρ` forget these roots and extra gerbes and keep the twisting gerbes. A line bundle `L` on such a
stack has numerical class `(1/m)·c₁(N)` if `L^m` descends to `N` on `Y`. A bundle has finite étale
monodromy if it comes by extension of scalars from an étale local system of vector spaces over a finite
subfield of `κ`. A source bundle on the product of the twisting gerbes has a specified charge on each
twisting band and a filtration by subbundles with graded pieces `ρ_*(V ⊗ L)`, with `V` of finite étale
monodromy and `L` a line bundle of numerical class bounded uniformly in the family (OAI26TCD,
Definitions 3.7–3.10, pp. 20–21).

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
order at most `1/c` and `q + 1` rows. Let `s` be the power of `2` in `[t², 2t²)` and `R` the least power of
`q` with `R ≥ t^13`. With the constants `A, C, δ` of J8: `qAR < q²A·t^13 ≤ t^14 = d` once `t ≥ q²A`, and
`Cs/R < 2C·t^(−11) ≤ t^(−10)` once `t ≥ 2C`. J8 then gives tests whose workspace has dimension
`O(R^(2(q+1))) = O(t^(26(q+1)))`, so `log dim W = O(log t) = o(st)`, with the gap `1 − t^(−10)` against
`1 − δ`, in letters that admit simultaneous approximation by J7 (iv). J6, which uses `(P′)_p`, excludes
such tests.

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
  package is unique up to unique isomorphism; any two Kummer packages are isomorphic compatibly with
  `cycleZ`, `cycleQ` and the Frobenius actions, up to a universal sign of `c₁`, which changes no image; so
  the headlines of §§10.3 and 10.5 hold for one choice iff for every choice;
- (b) the standard packages exist: `Pic_P X` the line-bundle classes, `F_n(X) = μ_(ℓⁿ)`,
  `HZ_P(X) = lim_n H²(X, μ_(ℓⁿ))` and `c₁` the Kummer class; through the universe comparison added to
  SchemeAndStackFoundations Layer 2 (Exact supplier contracts) their `HZ_P`, `cycleQ` and Frobenius are
  `HZ`, `cl` and Frob of §1.1.

*Needs:* §§1.1 and 10.1; SchemeAndStackFoundations Layer 2, with its addition; SchemeAndStackFoundations
§2.1.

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
have finite residue fields and coheight one); completions; degrees `deg : Pic_P X → ℝ` with
`deg(cl L) = Σ_v log(q_v)·ord_v`; duals `Dual(D, L)` by the universal property of `0`-families; Néron–Tate
functions `NT(h)` through heights of extending sections of proper models; `Regulator(h, reg)`; systems of
`H¹`-packages and families of local polynomials `P_v(t) = det(1 − (t/q_v)σ)` on inertia invariants;
continuations `(num, den)` in the variable `q^(1−s)`; Néron models by the mapping property; `c_v`; volume
data with `χ = d₀ − d₁`; restriction data and `Ш(A/K; R)`; and the formula, with `Nat.card` and `finprod`.
Prove the comparison with Layer 4: a base is good iff it is a base in the sense of the Conventions;
completions are the `K_v`; `deg` is `log q` times the degree of divisors; `Dual` determines `A^∨` with its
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
`H¹`-packages such that every base is good and, with completions and degrees for it, for every abelian
variety `A` over its function field there are restriction data and volume data for every Néron model with
the following: `Ш(A/K; R)` is finite; `A(K)` is finitely generated with finite torsion; a dual exists; for
every dual `rank A = rank D`, there is exactly one `h` with `NT(h)` and for it exactly one `reg` with
`Regulator(h, reg)`; a Néron model exists; there is exactly one family of local polynomials; every such
family has a continuation; and for all these data the continued `L` is meromorphic on `ℂ`, has order
`rank A` at `1`, the formula `c` is nonzero, and `L(s)/(s − 1)^(rank A) → c` (OAI26CC,
`Comparator.birch_swinnerton_dyer`).

Route: the standard packages of §10.2; §10.4 carries every clause to Layer 4; finite generation and the
dual are §§4.4 and 4.1, existence of Néron models is NeronModelsAndSemistableAbelianVarieties §1.9,
uniqueness and existence of local polynomials and continuations are §4.3, and finiteness of `Ш`, the order
and the leading coefficient are §5.4.

*Needs:* §§4.1, 4.3, 4.4, 5.4, 10.2 and 10.4; NeronModelsAndSemistableAbelianVarieties §1.9.

### Examples

The zero abelian variety; the empty scheme and `ℙ¹` in the divisor headline.

### Dependencies

§10.1 uses §1.1 and Mathlib's sheaf cohomology on the small étale site. §10.2 uses §§1.1 and 10.1,
SchemeAndStackFoundations Layer 2 with its addition and SchemeAndStackFoundations §2.1. §10.3 uses §§1.2–1.4
and 10.2. §10.4 uses §§4.1–4.5 and 10.2 and NeronModelsAndSemistableAbelianVarieties §§1.1 and 2.2. §10.5
uses §§4.1, 4.3, 4.4, 5.4, 10.2 and 10.4 and NeronModelsAndSemistableAbelianVarieties §1.9.

## Downstream consumers

No roadmap on main or in an open roadmap pull request takes divisor Tate in characteristic `p`, or the
Birch–Swinnerton-Dyer formula over global function fields, as an input. GrossZagierAndArithmeticHeightsPartII
§2.2 proves Tate classes for one family of varieties and does not assert the general conjecture.
MotivesAndAlgebraicCycles precedes this roadmap in the merge order and does not cite it. The natural
consumers are a roadmap that proves the joint statements J6–J8, and roadmaps on the arithmetic of
abelian varieties over global function fields that need finiteness of `Ш` or the leading coefficient.

## Scope and ownership

This roadmap owns:

- the Kummer-class predicates over finite fields, the surface statement SurfaceTate(p) and the case of
  dimension at most one (Layer 1);
- the consequences of the divisor statement for one variety over a finite field: independence of `ℓ`,
  the pole order, finiteness of the Brauer group and the Artin–Tate formula (Layer 2). MotivesAndAlgebraicCycles
  §7.2 cannot hold them, because they need the zeta factors of WeilConjectures, which comes later in the
  merge order;
- the reductions of de Jong–Morrow and Ambrosi–Kahn and their consequences in characteristic `p` (Layer
  3), which need PadicDifferentialEquationsAndRigidCohomology, also later than MotivesAndAlgebraicCycles;
- the Tate–Shafarevich group with all places, the L-function with all Euler factors, the regulator, the
  Tamagawa and Lie factors and the Birch–Swinnerton-Dyer predicate for abelian varieties over global
  function fields (Layer 4). HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology
  define `Ш` over number fields only;
- the Artin–Grothendieck comparison, finiteness of `Ш` and the formula given SurfaceTate(p), and the
  theorem of Kato and Trihan (Layer 5);
- the statements of the planar input and of the joint statements J6–J8, and the deduction of
  SurfaceTate(p) from them (Layers 6–9);
- the statement-file packages, their uniqueness and the two statement-file headlines (Layer 10).

It leaves to other roadmaps, by section:

- the predicate "Tate in codimension p", its finite-extension API and the implication from rational to
  integral divisor Tate over finite fields: MotivesAndAlgebraicCycles §7.2. The equivalences that §7.2
  records for fibred surfaces between divisor Tate, finiteness of the Brauer group, finiteness of
  `Ш(J)` and BSD for `J` are stated there; this roadmap states the parts that need its own carriers of
  Layer 4 (§§5.1–5.4) and does not restate the rest;
- cycle classes and the étale realization: MotivesAndAlgebraicCycles §§2.4 and 2.7; Kummer classes,
  traces, adic realizations and continuous actions: EtaleCohomologyFoundations §§0.9, 0.11, F.3 and F.4.2–F.4.6;
- zeta factors and purity: WeilConjectures §§1.4 and 3.2; hard Lefschetz: DeligneWeightsAndPurity §9.6;
  the trace formula: InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3;
- Néron models, component groups and local Euler polynomials: NeronModelsAndSemistableAbelianVarieties
  §§1.1, 1.9, 2.2 and 5.6, ArithmeticGaloisRepresentations §6.3; function-field heights, Lang–Néron and
  positivity: HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11; duals and Jacobians:
  JacobianChallenge §§D.8, E.3 and E.4; Poincaré reducibility: AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5;
- resolution of excellent surfaces: AdicCoefficientsAndComparisonsPartII §0.11;
- geometric prices: ArithmeticTensorPrices §§8.5, 9.2 and 9.3; spectral points: AsymptoticSpectra §§1.2
  and 3.1;
- gerbes and root stacks: AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and SchemeAndStackFoundations
  §1.21.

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

§0.4 (algebraic equivalence), §2.4 (`cycleClassFromChern` and the leading-term formula), §2.7 (the étale
realization, its Kummer Tate line and the trace normalization), §2.9 (the crystalline realization) and
§7.2 (Tate in codimension `p`, its finite-extension norm and rational ⇒ integral divisor Tate over finite
fields, assumed as stated there).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§0.9 (Kummer first Chern classes at finite level), §0.11 (the smooth trace and curve duality), §F.3
(finiteness), §F.4.2 (classical adic realization and finite-level limits), §F.4.4 (integral finiteness),
§F.4.5 (rational realization and finite dimension), §F.4.6 (continuous Galois actions).

### From TauCetiRoadmap.SchemeAndStackFoundations

§1.21 (root stacks), §2.1 (pullback on sites), §2.22 (the cohomological Brauer group), §3.4 (Picard groups
and divisor classes), §5.1 (Chow groups and `Pic = CH¹`), §5.10 (Hodge index and numerical equivalence).

**Addition to Layer 2 (sites and scheme cohomology), a section the package adds at the end of that
layer.** For a site whose categories of abelian sheaves in universes `u` and `u + 1` are Grothendieck
abelian, and a sheaf `G` of abelian groups with values in universe `u`, the lift of `G` to universe `u + 1`
induces isomorphisms `Hⁱ(G) ≅ Hⁱ(G↑)` on Mathlib's `CategoryTheory.Sheaf.H` for every `i`, natural in `G`,
compatible with the connecting maps of short exact sequences and with pullback along morphisms of sites.
Route: the lift is exact, fully faithful and commutes with sheafification and with constant sheaves; it
carries injectives to objects acyclic for Čech covers indexed in universe `u`, which refine every cover;
both sides are universal `δ`-functors agreeing in degree zero. Used in §10.2.

### From TauCetiRoadmap.PurityForFlatCohomology

§7.4 (regular local rings are factorial).

### From TauCetiRoadmap.WeilConjectures

§1.4 (the cohomological expression of `Z(X, T)`) and §3.2 (integral, `ℓ`-independent factors `P_i` with
reciprocal roots of absolute value `q^(i/2)`).

### From TauCetiRoadmap.DeligneWeightsAndPurity

§9.6 (hard Lefschetz over an algebraically closed field, Galois-equivariant for a model over a subfield).

### From TauCetiRoadmap.InverseGaloisAndArithmeticFundamentalGroups

§IG.0.T3 (the rational constructible trace formula for all powers of Frobenius).

### From TauCetiRoadmap.LefschetzPencilsAndVanishingCycles

§3.4 (existence of Lefschetz pencils after a Veronese embedding).

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.7.7 (equality of crystalline and `ℓ`-adic Weil factors, Katz–Messing).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§1.1 (the Néron mapping property), §1.9 (existence over Dedekind schemes), §2.2 (component groups), §5.6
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
`A ≅ Pic⁰(A^∨) → Pic⁰(Γ) = Jac(Γ)` is a closed immersion. Route (OAI26TCD, Proposition 13.2, proof,
pp. 62–63): Bertini over an infinite field (SchemeAndStackFoundations §4.13); for `M ∈ Pic⁰(A^∨_K̄)` and
`j ≥ 1`, `H^a(A^∨_K̄, M(−jH)) = 0` for `a < g`; the Koszul resolution of `M|_Γ` makes restriction an
isomorphism on `H⁰` and injective on `H¹`; so the kernel has one geometric point and zero tangent space.
Used in §5.2.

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
  2.1–2.6 and 3.2–3.10.
- **OAI26CC.** OpenAI, statement files TateDivisorsSurface.lean and FunctionFieldBSD.lean
  (`Comparator.tate_divisors_surface`, `Comparator.tate_divisors_surface_integral`,
  `Comparator.birch_swinnerton_dyer`), 2026.
- **OAI26lib.** OpenAI, the formal library accompanying the OpenAI Math Release preprints, 2026,
  consulted as text for the provenance note.
- **GEI21.** T. H. Geisser, *Tate's conjecture and the Tate–Shafarevich group over global function
  fields*, J. Inst. Math. Jussieu 20 (2021); arXiv:1801.02406v2. Theorem 1.1, Corollary 5.4.
- **GS20.** T. H. Geisser and T. Suzuki, *A Weil-étale version of the Birch and Swinnerton-Dyer formula
  over function fields*, J. Number Theory 208 (2020); arXiv:1812.03619v2. Conjectures 2.1, 2.2,
  Proposition 4.4, Corollary 4.5.
- **MOR19.** M. Morrow, *A variational Tate conjecture in crystalline cohomology*, J. Eur. Math. Soc. 21
  (2019); arXiv:1408.6783v2. Corollary 1.5, Proposition 4.1, Lemma 4.2, Theorem 4.3.
- **AMB18.** E. Ambrosi, *A note on the behaviour of the Tate conjecture under finitely generated field
  extensions*, Pure Appl. Math. Q. 14 (2018); arXiv:1810.06480v3. Corollaries 1.2.2, 1.2.3.
- **KAH23.** B. Kahn, *Sur la conjecture de Tate pour les diviseurs*, Essent. Number Theory 2 (2023);
  arXiv:2205.05287v3, whose numbering is cited. Théorèmes 1, 2, Proposition 3, Remarque 1.
- **CTS09.** J.-L. Colliot-Thélène and T. Szamuely, *Autour de la conjecture de Tate à coefficients `ℤ_ℓ`
  pour les variétés sur les corps finis*, arXiv:0902.1666v3. §2.
- **TAT66.** J. Tate, *On the conjectures of Birch and Swinnerton-Dyer and a geometric analog*, Séminaire
  Bourbaki, Exposé 306 (1964–1966). §1, Theorem 3.1, §4 Conjecture (C), Theorem 5.2.
- **MIL75.** J. S. Milne, *On a conjecture of Artin and Tate*, Ann. of Math. 102 (1975). Theorems 4.1, 6.1.
- **MIL86.** J. S. Milne, *Values of zeta functions of varieties over finite fields*, Amer. J. Math. 108
  (1986). Proposition 0.3, Theorem 0.4, Remark 8.7, Lemma 9.1.
- **MIL88.** J. S. Milne, *Motivic cohomology and values of zeta functions*, Compositio Math. 68 (1988).
  Remark 6.5, §8.
- **KT03.** K. Kato and F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic
  p > 0*, Invent. Math. 153 (2003). The main theorem, p. 541.
