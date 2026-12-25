### 3.68 Torsion lengths and modules of type (B^m) over a principal ideal domain

Let R be a principal ideal domain, π a prime element of R and M a finitely generated R-module with π^n M = 0 for some n ∈ ℕ; ℓ denotes the length of an R-module. By [The structure theorem in invariant-factor form, over a principal ideal domain](#341-the-structure-theorem-in-invariant-factor-form-over-a-principal-ideal-domain), M ≅ R/(π^(λ_1)) ⊕ ⋯ ⊕ R/(π^(λ_k)) with λ_1 ≥ ⋯ ≥ λ_k ≥ 1, a partition λ called the *type* of M, and by [Uniqueness of invariant factors over a principal ideal domain](#34-uniqueness-of-invariant-factors-over-a-principal-ideal-domain) the number λ′_j = #{i : λ_i ≥ j} is the dimension of π^(j−1)M/π^jM over R/(π), so the type is determined by M. For t ∈ ℕ put d_M(t) = ℓ(M/π^tM). Then:

- (i) d_M(t) = ℓ(M[π^t]) = λ′_1 + ⋯ + λ′_t. So d_M(0) = 0, d_M is nondecreasing and concave (its increments λ′_t are nonincreasing), it is constant from t = λ_1 on, and s·d_M(t) ≤ t·d_M(s) for 0 ≤ s ≤ t.
- (ii) If M = πM, then M = 0.
- (iii) For B, m ∈ ℕ, M has type (B^m), that is M ≅ (R/(π^B))^m, if and only if d_M(t) = min(t, B)·m for every t ∈ ℕ. For B ≥ 2 it suffices that π^B M = 0, ℓ(M) = Bm and ℓ(π^s M) ≥ (B − s)m for one integer s with 0 < s < B.
- (iv) Let B ≥ 1 with π^B M = 0, and let f : M → M′ be a homomorphism of R-modules. If ker f and f(M) have types (B^k) and (B^l), then M has type (B^(k+l)). If M has type (B^m) and f(M) has type (B^l), then ker f has type (B^(m−l)); if M has type (B^m) and ker f has type (B^l), then f(M) has type (B^(m−l)). A direct summand of length Bk of a module of type (B^m) has type (B^k). If M has type (B^m), then M/π^tM has type (t^m) for every t ≤ B.

For R = ℤ and π = p these modules are the finite abelian p-groups, with ℓ(M) = log_p #M; every module of finite length over a discrete valuation ring is one of them, for π a uniformiser.

R is a principal ideal domain, π is a prime element and M is finitely generated and killed by a power of π; in (iv), B ≥ 1 and π^B M = 0.

(Keith Conrad, [Modules over a PID](#keith-conrad--modules-over-a-pid), Theorem 5.7, p. 16.) Its proof counts the dimensions of π^(i−1)T/π^iT over R/(π), the numbers λ′_i here, from which (i) reads d_M; Example 5.32 (p. 23) shows that the number of summands in a decomposition into cyclic modules with prime-power annihilators is an invariant of the module; for M killed by a power of π it is λ′_1 = d_M(1), the number that (iii) controls.

To prove this, ℓ((R/(π^a))[π^t]) = min(a, t) = ℓ((R/(π^a))/π^t), so ℓ(M[π^t]) = Σ_i min(λ_i, t) = Σ_(j ≤ t) λ′_j = ℓ(M/π^tM), the equality of the two ends being also that of the kernel and the cokernel of a scalar on a module of finite length (Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy`); concavity is the monotonicity of λ′, and the ratio form follows from concavity and d_M(0) = 0.

For (ii), M = πM gives M = π^n M = 0.

For (iii), the first form reads λ′ off the increments of d_M. For the second, π^B M = 0 gives λ_1 ≤ B and d_M(B) = ℓ(M) = Bm, and ℓ(π^s M) = ℓ(M) − d_M(s) gives d_M(s) ≤ sm. The ratio form at (1, B) gives d_M(1) ≥ d_M(B)/B = m, and concavity at 1 < s < B gives (B − s)·d_M(1) ≤ (B − 1)·d_M(s) − (s − 1)·d_M(B) ≤ (B − 1)sm − (s − 1)Bm = (B − s)m, so d_M(1) = m: M has λ′_1 = m cyclic summands, each of length at most B and of total length Bm, so each of length B.

For (iv), S = R/(π^B) is a local ring, and it is self-injective by Baer's criterion (Mathlib `Module.Baer.injective`): its ideals are the π^jS, and a homomorphism π^jS → S sends π^j into the annihilator of π^(B−j), which is π^jS, so it is multiplication by an element of S. A module of type (B^m) is free of rank m over S, hence projective and injective over S; a finitely generated projective S-module is flat, hence free (Mathlib `Module.free_of_flat_of_isLocalRing`), of rank its length divided by B. In each case of (iv) the sequence 0 → ker f → M → f(M) → 0 of S-modules splits, because f(M) is projective or ker f is injective, and the remaining term is a direct summand of a free S-module, hence free of the rank its length gives. Finally (R/(π^B))/π^t = R/(π^t) for t ≤ B.

**Checks.**

- ℤ/p ⊕ ℤ/p³ has type (3, 1), λ′ = (2, 1, 1) and d_M(t) = 0, 2, 3, 4, 4 at t = 0, …, 4: the increments 2, 1, 1, 0 do not increase.
- (ℤ/p³)² has d_M(t) = 2·min(t, 3), so it has type (3²).
- ℤ/p ⊕ ℤ/p⁵ has ℓ(M) = 6 = 3·2 and ℓ(pM) = ℓ(ℤ/p⁴) = 4 ≥ (3 − 1)·2, yet it is not of type (3²): the hypothesis p³M = 0 of the second form of (iii) fails, as p³M ≅ ℤ/p².
- The bound π^B M = 0 in (iv) is needed: for B = 1, multiplication by p on M = ℤ/p² has kernel and image pℤ/p² ≅ ℤ/p, both of type (1¹), while M has type (2), not (1²); here pM ≠ 0.

*Needs:* [Uniqueness of invariant factors over a principal ideal domain](#34-uniqueness-of-invariant-factors-over-a-principal-ideal-domain); [The structure theorem in invariant-factor form, over a principal ideal domain](#341-the-structure-theorem-in-invariant-factor-form-over-a-principal-ideal-domain); Mathlib `Module.length`; Tau Ceti `TauCeti.length_quotSMulTop_eq_length_torsionBy`; Mathlib `Module.Baer.injective`; Mathlib `Module.free_of_flat_of_isLocalRing`.
