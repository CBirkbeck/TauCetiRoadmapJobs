Triage (claude) of REPORT-MultilevelAndDomainDecompositionMethods~2 at be00a1c
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/MultilevelAndDomainDecompositionMethods/README.md`,
Layer 4. The introduction of the layer fixes the smoother as "Richardson's iteration with a bound
`Λ_k ≥ λ_max(A_k)` [BS, (6.3.2), p. 160]"; no other condition on `Λ_k` is stated anywhere in the
layer. §4.1 then states, as headlines without a Lean pin: the two-grid bound
`‖M^TG‖_A ≤ C* m^(−1/2)` with `C*` independent of `k` (the anchor), the finite element W-cycle
(contraction `ζ` at every level for `m > (C*/(ζ − ζ²))²`) and the finite element V-cycle
(contraction `C*/(m + C*)`). So the layer asserts a level-independent `C*` for every damping
sequence that only dominates the spectral radii. The README and `Suggested.lean` are identical at
the commit the reporter read (`dfa6cec7f469`) and at main (`be00a1c`); only `PROGRESS.md` and
`STATUS.md` differ. `Suggested.lean` has no statement of the three finite element headlines; its
Layer 4 pin `energyOpNorm_multigridMatrix_le_of_twoGrid` takes the two-grid bound as a hypothesis
and is not affected.

**The source has the hypothesis the roadmap dropped.** Brenner–Scott, Definition 6.3.1, pp. 159–160
(BS line 7593–7595): `Λ_k` is an upper bound for the spectral radius of `A_k` *satisfying*
(6.3.2), and (6.3.2) is the upper bound `Λ_k ≤ C h_k⁻²`, not the lower bound. The proof of the
smoothing property uses it explicitly: its last step bounds `Λ_k sup_x (1 − x)^(2m) x · …` by
`C h_k⁻² m⁻¹ …` "by 6.3.2" (Theorem 6.5.7, p. 164; BS line 7738–7745), and Theorem 6.5.8, p. 164 (BS line
7749–7751) rests on that. The roadmap cites (6.3.2) for the inequality `Λ_k ≥ λ_max(A_k)`, which
is the wrong direction for that locator, and omits `Λ_k ≤ C h_k⁻²`.

**Counterexample, checked by hand.** In the Galerkin setting of §3.1 at a fine level with a proper
coarse space, let `K = I − p A_c⁻¹ r A` (the energy projection onto the energy-orthogonal
complement of the coarse space) and `S = I − Λ⁻¹ A`, so `M^TG(m, 0) = K S^m`. Take
`Λ = t λ_max(A)` with `t ≥ 1`. `S` is a polynomial in `A`, symmetric, with eigenvalues in
`[1 − 1/t, 1)`, so `S^m` is invertible, commutes with `A`, and `‖S^(−m) y‖_A ≤ (1 − 1/t)^(−m) ‖y‖_A`.
The coarse space is proper, so there is `y ≠ 0` with `K y = y`; with `x = S^(−m) y`,
`M^TG x = y`, hence `‖M^TG(m, 0)‖_A ≥ (1 − 1/t)^m`. With `Λ_k = k² λ_max(A_k)` (which satisfies
`Λ_k ≥ λ_max(A_k)`) and `m = k ≥ 2`, Bernoulli gives `(1 − 1/k²)^k ≥ 1 − 1/k ≥ 1/2`, while the
claimed bound is `C* k^(−1/2) < 1/2` once `k > 4 C*²`. So no `C*` independent of `k` exists for
this one hierarchy and this one sequence `Λ`; the dyadic degree-one hierarchy on the unit square is
an instance of Layer 4 (convex polygon, nested quasi-uniform meshes, `h_k = h_{k−1}/2`, strictly
nested spaces). This is the reporter's argument; I re-derived every step.

**The other two headlines fail the same way** (my own check, extending the above). Fix `m` and let
`Λ_k = k² λ_max(A_k)`.
- W-cycle: `M_k = (K + p M_{k−1}^γ A_c⁻¹ r A) S^m`. For `y` with `K y = y` the coarse term
  vanishes on `y` (`A_c⁻¹ r A y = 0`), so with `x = S^(−m) y` again `M_k x = y` and
  `‖M_k‖_A ≥ (1 − 1/k²)^m → 1` as `k → ∞`; no `ζ < 1` works at every level for a fixed `m`.
- Symmetric V-cycle: `M_k = S^m (K + p M_{k−1} A_c⁻¹ r A) S^m`; for the same `y` and
  `x = S^(−m) y`, `M_k x = S^m y`, and `‖S^m y‖_A ≥ (1 − 1/k²)^m ‖y‖_A`,
  `‖x‖_A ≤ (1 − 1/k²)^(−m) ‖y‖_A`, so `‖M_k‖_A ≥ (1 − 1/k²)^(2m) → 1`, against the fixed
  `C*/(m + C*) < 1`.

**The corrected statement is true.** With `λ_max(A_k) ≤ Λ_k ≤ κ h_k⁻²` it is Brenner–Scott's own
hypothesis, and Theorems 6.5.8, 6.5.9 and 6.6.12 are stated under it, with constants depending on
the constant of (6.3.2).

**From the reporter (read as data).** Tau Ceti commit `2798ea1c213b` (pull request 72803, closed
with the title "[Merged by Bors]"), file
`TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Multigrid.lean`, newer than the roadmap's pin
(the name does not occur in the pinned Tau Ceti). I read the statement of
`TauCeti.exists_energyOpNorm_twoGridMatrix_lagrangeHierarchy_le`: for `σ, Creg, ρ, κ` there is
`C ≥ 0` such that, for nested Lagrange spaces with `H²` regularity, shape constant `σ`,
`h_ℓ ≤ ρ h_{ℓ+1}`, a basis with `‖y‖ ≤ c ‖∑ yᵢ bᵢ‖_{L²}` on the coarse-orthogonal vectors,
`‖A_{ℓ+1}‖ ≤ Λ_{ℓ+1}` **and** `Λ_{ℓ+1} (c h_{ℓ+1})² ≤ κ`, the two-grid energy norm is at most
`C/√((2ν₁+1)(2ν₂+1))` and, without post-smoothing, `√C/√(2ν₁+1)`. The file contains no `sorry`;
its W-cycle and V-cycle theorems (`exists_energyOpNorm_multigridMatrix_lagrangeHierarchy_le`,
`exists_energyOpNorm_vCycle_lagrangeHierarchy_le`) take the same `κ`. I did not elaborate the file;
the verdict rests on the hand computation and on the source locators above.

## Correction

Layer 4 of `TauCetiRoadmap/MultilevelAndDomainDecompositionMethods/README.md` only; nothing is
deleted, and `Suggested.lean` needs no change.

- **Introduction of Layer 4.** Replace "the smoother is Richardson's iteration with a bound
  `Λ_k ≥ λ_max(A_k)` [BS, (6.3.2), p. 160]" by: the smoother is Richardson's iteration with
  damping `Λ_k⁻¹`, where `Λ_k` is an upper bound of the spectral radius of the order of the
  spectral bound, `λ_max(A_k) ≤ Λ_k ≤ κ h_k⁻²` with `κ` independent of `k` [BS, Definition 6.3.1
  with (6.3.2), pp. 159–160; such `Λ_k` exist by Lemma 6.2.8, p. 158]. In coordinates that are not
  orthonormal for the mesh-dependent inner product but stable with constant `c`
  (`‖y‖ ≤ c ‖∑ yᵢ bᵢ‖_{L²}`), the condition reads `Λ_k (c h_k)² ≤ κ`.
- **§4.1, "Two-grid convergence".** State: with `m` Richardson steps and
  `λ_max(A_k) ≤ Λ_k ≤ κ h_k⁻²`, `‖M^TG‖_A ≤ C* m^(−1/2)` with `C*` independent of `k`, depending
  on `κ` (and on the shape, regularity and approximation constants) [BS, Theorem 6.5.8, p. 164;
  the upper bound enters through the smoothing property, Theorem 6.5.7, p. 164]. Route unchanged.
- **§4.1, "The finite element W-cycle" and "The finite element V-cycle".** Both use the same `C*`
  and so hold under the same two-sided condition on `Λ_k`; say so in each item (or once, by
  reference to the layer's introduction). The abstract item "W-cycle convergence from the two-grid
  bound" (`energyOpNorm_multigridMatrix_le_of_twoGrid`) is correct as written with only
  `Λ_ℓ ≥ ‖A_ℓ‖`, since it assumes the two-grid bound.
- **§4.1 Checks.** The existing checks use `Λ_ℓ = 4` on the Poisson matrices, which is of the order
  of `λ_max`, and stay. A negative control for the new hypothesis may be added: with
  `Λ = t λ_max(A)` the two-grid energy norm with `m` pre-smoothing steps is at least
  `(1 − 1/t)^m`, so `Λ_k = k² λ_max(A_k)` and `m = k` give energy norm at least `1/2` at every
  level `k ≥ 2`, and no level-independent `C*` exists.
