Triage (claude) of REPORT-QuantumGroupsAtRootsOfUnity~4 at cfd0833
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, Layer 1,
§1.7, first item ("Coset decomposition"); the anchor is still present verbatim on main. The item
says `Rep_q(G)` "is the product of its full subcategories `Rep_q(G)_c`" over `c ∈ X/ℤΦ`, and that
every `Hom` and `Ext` between different factors vanishes. The context fixes what is meant:

- §1.1 defines the objects of `Rep_q(G)` as finite-dimensional modules.
- The Summary and Conventions take `G` to be any root datum of finite type, explicitly including
  non-semisimple data (`GL_n`, tori). `X` is free of finite rank, so `X/ℤΦ` is finite exactly
  when the `αᵢ` span `X_ℚ`, that is, when `G` is semisimple in the roadmap's sense.

So the statement is made for data with infinitely many cosets, and "product" there is a product
of infinitely many categories. `Suggested.lean` pins no statement of the coset decomposition and
is not affected.

**Checked myself: the product is the wrong category when `X/ℤΦ` is infinite.**

- Every coset factor is nonzero: `2ρ ∈ ℤΦ`, so for `λ ∈ c` the weight `λ + 2nρ` lies in `c` and is
  dominant for large `n`, and the simple module of that highest weight (§1.3–1.4) lies in
  `Rep_q(G)_c`.
- An object of the product category is an arbitrary family `(M_c)`. Choose a nonzero `M_c` for
  every `c`. In the product, the endomorphism algebra of this family is `∏_c End(M_c)`, of infinite
  `k`-dimension when there are infinitely many cosets. Every `Hom` space of `Rep_q(G)` is
  finite-dimensional. A `k`-linear equivalence preserves dimensions of `Hom` spaces, so there is no
  `k`-linear equivalence between `Rep_q(G)` and the product, by the canonical functor or any other.
- The smallest case is the reporter's: `X = ℤ`, no roots. Then `Rep_q(G)` is finite-dimensional
  `ℤ`-graded vector spaces (the roadmap says so itself in its §1.8 check for `𝔾_m`), each factor is
  finite-dimensional vector spaces in one degree, and the family `(k)_c` is not a
  finite-dimensional graded space. I verified this by hand; it agrees with the reporter's account.

**Checked myself: what is true.** Each `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` moves weights within a coset, so
for a module `M` the subspaces `M_c = ⊕_(μ∈c) M_μ` are submodules with `M = ⊕_c M_c`; since `M`
is finite-dimensional only finitely many `M_c` are nonzero; a graded morphism preserves the `M_c`,
so `Hom` between different factors vanishes, and `Ext` then vanishes because idempotents of the
decomposition are central. This is the direct sum (restricted product) of the categories
`Rep_q(G)_c`: families `(M_c)` with finitely many nonzero entries. It equals the product exactly
when `X/ℤΦ` is finite.

**Read as data: the named declaration.** It is not in the pinned Tau Ceti; I read it in the merged
commit `1f2b63b` of `TauCetiProject/TauCeti`, file
`TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/OrthogonalDecomposition.lean`.
`TypeOneModuleCat.isOrthogonalDecomposition_hasWeightsIn` states, for an additive map `f : X →+ T`
vanishing on the simple roots, that the inclusions of the full subcategories of modules with
weights in the fibres of `f` form an `IsOrthogonalDecomposition`: full, faithful, zero `Hom`
between different indices, and each identity a finite sum of maps through the pieces
(`exists_sum_eq_id`). `ext_eq_zero_of_rootCoset_ne` gives the `Ext` vanishing for
`f = D.rootCoset`. This is the direct-sum statement above, not a product statement. I did not read
`IsOrthogonalDecomposition.equivalence`; the verdict does not depend on it.

**Scope of the error.** The second sentence of the item (vanishing of `Hom` and `Ext`) is correct
and unchanged. The later uses in §1.7 (the pullback equivalence onto "a sum of coset factors of
`Rep_q(G')`", the reduction "a statement about each coset factor … follows from the same statement
for `G_sc`") and in Layer 7 ("by the coset decomposition of 1.7 applied to `B_k`") use only that
every object is a finite direct sum of objects of the factors with no `Hom` or `Ext` across
factors; they hold with the corrected statement and need no change. The README of the folder
changed between the commit the reporter read and main, but not at the anchor.

## Correction

`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, Layer 1, §1.7, first item. Restate it as:

- Coset decomposition: `Rep_q(G)` is the direct sum of its full subcategories `Rep_q(G)_c` of
  modules with weights in a coset `c ∈ X/ℤΦ`: every module `M` is the direct sum of its submodules
  `M_c = ⊕_(μ∈c) M_μ`, only finitely many of them nonzero, since each `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ`
  moves weights within a coset. Equivalently, `Rep_q(G)` is equivalent to the category of families
  `(M_c)` with `M_c ∈ Rep_q(G)_c` and finitely many `M_c ≠ 0`. This is the product of the
  `Rep_q(G)_c` exactly when `X/ℤΦ` is finite, that is, when `G` is semisimple. Every `Hom` and
  `Ext` between modules in different factors vanishes.

No other item changes. If the same item for `B_k` is spelled out in Layer 7 in a later revision,
it should use the same wording (direct sum, not product).
