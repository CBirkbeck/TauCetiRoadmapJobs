Triage (claude) of REPORT-TensorTriangularGeometryDictionary~1 at ba9855c
Verdict: confirmed

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/TensorTriangularGeometryDictionary/README.md`:

- §0.1 fixes the rule: R is ε-commutative if rs = ε(|r|, |s|)·sr for homogeneous r, s, where ε is
  multiplicative in each variable and ε(m, n)·ε(n, m) = 1.
- §3.1 ("Twisted graded rings") defines R•_φ = ⊕_m Hom(1, φ(m)) for a monoidal functor φ from the
  discrete monoidal category of a commutative monoid M, "multiplied through the structure maps
  φ(m) ⊗ φ(n) ≅ φ(m + n)". The only reading that needs no further choice is
  f·g = μ_(m,n) ∘ (f ⊗ g) ∘ (1 ≅ 1 ⊗ 1) for f of degree m and g of degree n.
- §3.1(i) says R•_φ is ε_φ-commutative in the sense of §0.1, with ε_φ(m, n) "the scalar by which
  the symmetry of φ(m) ⊗ φ(n), read through φ(m + n) = φ(n + m), acts".

The anchor is unchanged between the commit the reporter read and main.

**Checked by hand.** Write β for the symmetry φ(m) ⊗ φ(n) → φ(n) ⊗ φ(m) and s(m, n) ∈ R_K^× for
the scalar acting on φ(m + n) as μ_(n,m) ∘ β ∘ μ_(m,n)⁻¹. This is the scalar the anchor describes.
Naturality of the symmetry gives β ∘ (f ⊗ g) = (g ⊗ f) ∘ β_(1,1), and β_(1,1) is the identity
after 1 ⊗ 1 ≅ 1. Hence

  g·f = μ_(n,m) ∘ (g ⊗ f) = μ_(n,m) ∘ β ∘ (f ⊗ g) = s(m, n)·(f·g),

so f·g = s(m, n)⁻¹·(g·f). Comparing with §0.1, the sign function of R•_φ is
ε_φ(m, n) = s(m, n)⁻¹. Since β_(n,m) ∘ β_(m,n) = id, s(n, m) = s(m, n)⁻¹, so ε_φ(m, n) = s(n, m):
the scalar of the symmetry of φ(n) ⊗ φ(m), not of φ(m) ⊗ φ(n). With ε_φ = s as written, 3.1(i)
asserts f·g = s(m, n)·(g·f). Combined with the identity just proved, this would give
(s(m, n)² − 1)·(g·f) = 0 for all f and g, which fails in general (next paragraph).

**The two readings really differ.** A family need not be a braided functor, so s need not take
values ±1. Take K = D(k) for a field k, M = ℤ × ℤ, q ∈ k^× with q² ≠ 1, φ(a, b) = k in degree 0, and
structure maps μ_((a,b),(c,d)) = multiplication by q^(bc) (a bicharacter, hence a 2-cocycle, so φ is
monoidal). The symmetry of k ⊗ k is the swap, so s((a,b),(c,d)) = q^(ad − bc). For x = 1 in
degree (1, 0) and y = 1 in degree (0, 1): x·y = 1 and y·x = q, both in degree (1, 1). Thus
x·y = q⁻¹·(y·x), while s((1,0),(0,1)) = q. The statement as written gives x·y = q·(y·x), false
when q² ≠ 1. (The reporter's example has the opposite cocycle, so q and q⁻¹ are exchanged; the
conclusion is the same.)

**Where the statement is unaffected.** For the powers of one invertible u, ε_u² = 1 (1.1(i)), so
s(m, n) = ε_u^(mn) = s(n, m) and "ε_φ(m, n) = ε_u^(mn) (Prop 3.3)" stands. The later uses (§3.1
Checks, the items that assume "ε_φ takes values ±1", End*(1) with (−1)^(mn)) all have s = s⁻¹ and
are unaffected. `TauCetiRoadmap/TensorTriangularGeometryDictionary/Suggested.lean` does not pin
ε_φ; no change is needed there.

**From the reporter, read as data.** The merged commit `6db2d7106ca0` of `TauCetiProject/TauCeti`
(newer than the pin) defines the product as `(λ_ (𝟙_ C)).inv ≫ (f ⊗ₘ g) ≫ φ.discreteμ h`
(`homMul`, `TauCeti/CategoryTheory/Monoidal/GradedCentralRing/Basic.lean`), i.e. the reading
above, and defines `braidingSign φ m n` from the inverse braiding
(`TauCeti/CategoryTheory/Monoidal/GradedCentralRing/Commutativity.lean`), with module text
`f * g = braidingSign φ m n * (g * f)`. This agrees with the hand computation; the verdict rests
on the computation, not on the commit.

## Correction

Layer 3, §3.1, Prove item (i) of `TauCetiRoadmap/TensorTriangularGeometryDictionary/README.md`.
Restate the definition of ε_φ so that it matches the rule rs = ε(|r|, |s|)·sr of §0.1:

- State the product explicitly: for f of degree m and g of degree n, f·g is f ⊗ g followed by the
  structure map φ(m) ⊗ φ(n) → φ(m + n) (this can go in the "Twisted graded rings" bullet).
- Define ε_φ(m, n) ∈ R_K^× as the inverse of the scalar by which the symmetry
  φ(m) ⊗ φ(n) → φ(n) ⊗ φ(m), read as an automorphism of φ(m + n) through the two structure maps,
  acts; equivalently, the scalar of the symmetry φ(n) ⊗ φ(m) → φ(m) ⊗ φ(n). Then
  f·g = ε_φ(m, n)·(g·f).
- Keep "for the powers of u, ε_φ(m, n) = ε_u^(mn) (Prop 3.3)" and add that the two directions
  agree whenever the scalar has square 1, in particular for the powers of one object and for the
  ±1-valued families used later.
- The bimodule clause of the same item ("left and right actions agree up to ε_φ") should use the
  same ε_φ, with the direction fixed by the same convention.

No other layer, Check or `Suggested.lean` declaration changes. A Check with a non-±1 sign (the
ℤ × ℤ family above in D(k), giving the quantum plane relation) would pin the direction.
