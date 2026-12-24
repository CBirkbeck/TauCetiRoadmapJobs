### 0.2 The completed path algebra

The completed path algebra k⟨⟨Q⟩⟩ of a finite quiver Q is the completion of kQ along the
path-length grading: the formal series Σ_d f_d with f_d in the span of the paths of length d,
multiplied by the Cauchy product, in the later-factor-first convention of §0.1 (Derksen, Weyman and
Zelevinsky, *Quivers with potentials and their representations I: mutations*, Selecta Math. 14
(2008), Definition 2.2). It is Tau Ceti's `TauCeti.gradedCompletion` of the grading
`TauCeti.PathAlgebra.grade k Q`, and `TauCeti.toGradedCompletion` embeds kQ in it. Let 𝔪 be the
ideal of series with f₀ = 0 and 𝔪ⁿ the series with f_d = 0 for d < n (Derksen–Weyman–Zelevinsky,
(2.2)). The 𝔪-adic topology has the 𝔪ⁿ as a basis of neighbourhoods of 0, and the closure of a
subset U is the intersection of the U + 𝔪ⁿ (Derksen–Weyman–Zelevinsky, (2.3)). The order of a
nonzero series is the least d with f_d ≠ 0.

Prove that k⟨⟨Q⟩⟩ is a complete separated topological k-algebra in which kQ is dense, that
𝔪ⁿ ∩ kQ is `TauCeti.pathSpan k Q n`, the span of the paths of length at least n, and that 𝔪ⁿ is the
n-th power of the ideal 𝔪, since there are finitely many paths of each length. Let Q′ be a second
finite quiver on the same vertex set. An algebra homomorphism k⟨⟨Q⟩⟩ → k⟨⟨Q′⟩⟩ that fixes every
vertex idempotent maps 𝔪 into 𝔪′: the corners eᵢ(−)eⱼ with i ≠ j have no constant terms, and an
element f of 𝔪 in a corner eᵢk⟨⟨Q⟩⟩eᵢ whose image had constant term λeᵢ with λ ≠ 0 would make
f − λeᵢ a unit of that corner with image in 𝔪′, which holds no unit of the corner. Hence it is
continuous and determined by its values on the arrows, and it is an
isomorphism exactly when its linear part, the induced map from the arrow span of Q to that of Q′,
is one (Derksen–Weyman–Zelevinsky, §2 and Proposition 2.4).

**Checks.**

- One loop x gives k[[x]], the commutative power series ring `PowerSeries k`, and the substitution
  x ↦ x + x² is an automorphism with linear part the identity. The assignment x ↦ 1 + x defines an
  endomorphism of kQ = k[x] but none of k[[x]]: the series Σ_n xⁿ would go to Σ_n (1 + x)ⁿ, whose
  constant term diverges.
- An acyclic quiver has finitely many paths, so f_d = 0 for d large in every series and
  k⟨⟨Q⟩⟩ = kQ.
- Two loops x and y give the noncommutative power series k⟨⟨x, y⟩⟩, in which xy ≠ yx, and
  Σ_d (xy)^d is a series that does not lie in kQ.

*Needs:* §0.1; Tau Ceti `TauCeti.gradedCompletion`, `TauCeti.PathAlgebra.grade`,
`TauCeti.toGradedCompletion`, `TauCeti.pathSpan`.
