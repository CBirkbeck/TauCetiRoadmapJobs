# FIX-RT-HarmonicMapsDictionary~2

This round settles red-team round 2 (passes a and b, head d1e535c). Each pass raises one finding,
and both are the same question: one step of a route in 1.2. It is applied. The small corrections
and the format note are applied too. Files changed: `packages/HarmonicMapsDictionary/README.md`
and `packages/HarmonicMapsDictionary/Suggested.lean`. `metadata.toml`, `sources.toml`,
`additions.json` and `design/plan.json` are unchanged.

## RT-HarmonicMapsDictionary~2a/F01, RT-HarmonicMapsDictionary~2b/F01 (P2) — applied

1.2, real-valued maps. The first route step used to bound difference quotients by the directional
energy (KS93, out of scope) and then apply the difference-quotient criterion. It is now a duality
argument: the approximate densities give |∫ f div Y dµ| ≤ (2E(f; U))^(1/2) ‖Y‖_(L²). In charts,
`TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le` then gives L² weak
derivatives. Evidence below.

## RT-HarmonicMapsDictionary~2a/C01, RT-HarmonicMapsDictionary~2b/C01 (small correction) — applied

In the leaf-space Check of 1.3, "(1.2 Check 3)" now reads "(1.2, the ι ∘ f Check)". The value is
unchanged: |d(2 Im w)|² = 4, and ½ · 4 · ∫|Φ| = 2‖Φ‖. A search for "Check N" finds no other
numbered pointer to a Check.

## RT-HarmonicMapsDictionary~2a/C02 (small correction) — applied

5.1: "Prove the forward direction" now reads "Prove that a nonconstant u has u⁻¹(S^k) = ∂M". That
is the implication `preimage_sphere_eq_boundary_of_freeBoundary` states (hypothesis `hnc`). The
other "forward direction" in the README, in 2.1 (critical ⇒ τ(u) = 0, for
`forall_hasDerivAt_energyOn_iff_tensionField_eq_zero`), is correct and unchanged.

## RT-HarmonicMapsDictionary~2b/N01 (format note) — applied

In `Suggested.lean`, two lines of `mvfderiv_coe_tensionField_sphere` are rewrapped to under 100
characters: the second docstring line and the `WithLp.toLp 2 …` line. The elaborated type is
identical, token for token, to the one recorded before the change.

## Evidence: the new route of 1.2 (for 2a/F01, 2b/F01)

Both reviews are right. The old first step said "The directional energy of the item above bounds
∫_K Ze_ε dµ as ε → 0". The item above says only that the existence of the directional energy is
KS93's. The Scope lists "the existence of the Korevaar–Schoen density and directional energies
(KS93 Theorem 1.10)" under *Outside this roadmap*. So the proof plan of
`exists_harmonic_factor_of_isRegularPoint`, which goes through "1.2, real-valued maps", rested on
a theorem with no owner.

The new route takes the form both reviews proposed, with three changes. The vector field is
named Y, because the converse sub-item already uses W for a set. The constant is made exact. The
Jacobian step names its inputs. The argument:

- Let U be relatively compact and open, and Y smooth with compact support in a chart domain
  inside U. Set I_ε = ∫ dµ(x) ∫ over S_x of ⟨θ, Y(x)⟩ (f(exp_x(εθ)) − f(x))/ε dσ_x(θ). By
  Cauchy–Schwarz in (x, θ) and ∫ over S_x of ⟨θ, w⟩² dσ_x = (ω_(n−1)/n)|w|²:
  |I_ε| ≤ (ω_(n−1)/n)^(1/2) ‖Y‖ (c_n⁻¹ ∫ φ e_ε)^(1/2) = (ω_(n−1)/n) ‖Y‖ (∫ φ e_ε)^(1/2),
  since c_n⁻¹ = ω_(n−1)/n.
- Limit of I_ε. The f(x) term vanishes, because θ ↦ ⟨θ, Y(x)⟩ is odd. In the other term, put
  θ = Θ_a(x) for a ∈ S^(n−1) and change variables along Ψ_ε(x) = exp_x(εΘ_a(x)). This map is a
  diffeomorphism near supp Y for small ε, by the same fact the first API bullet of 1.2 already
  uses. Its µ-Jacobian is 1 + ε div Θ_a + O(ε²). In a chart this is
  |det DΨ_ε| · √det g(Ψ_ε)/√det g, whose ε-derivative is ∂_j Θ^j + Θ(log √det g) = div Θ. That
  is the chart form of DifferentialGeometry §12.4's `d(ι_X dV) = (div X) dV`.
  - The image of the measure ⟨Θ_a, Y⟩ µ therefore has density ⟨Θ_a, Y⟩ − ε div(⟨Θ_a, Y⟩Θ_a) + O(ε²),
    uniformly on a fixed compact set. Integrating over a, with ∫ a^b a^c dσ(a) = (ω_(n−1)/n)δ^(bc),
    gives I_ε → −(ω_(n−1)/n) ∫ f div Y dµ.
  - Hence |∫ f div Y dµ| ≤ (limsup ∫ φ e_ε)^(1/2) ‖Y‖ ≤ (2E(f; U))^(1/2) ‖Y‖, since
    limsup ∫ φ e_ε ≤ ℰ(f|U) = 2E(f; U) for φ ∈ C_c(U) with 0 ≤ φ ≤ 1.
- Chart step. Take Y = (det g)^(−1/2) ψ ∂_i. Then div Y = (det g)^(−1/2) ∂_i ψ, so
  ∫ f div Y dµ = ∫ f ∂_i ψ dx and ‖Y‖²_(L²(µ)) = ∫ g_ii (det g)^(−1/2) ψ² dx ≤ C′‖ψ‖²_(L²(dx)).
  The pinned criterion (Tau Ceti `TauCeti/Analysis/Sobolev/TestFunctionLp/Basic.lean`, the theorem
  `exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le`) has hypotheses
  `LocallyIntegrableOn u Omega mu`, `0 ≤ C` and
  `|∫ x, lineDeriv ℝ φ x v * u x ∂mu| ≤ C * (eLpNorm φ 2 mu).toReal` for every test function φ.
  It concludes `∃ g : Lp ℝ 2 (mu.restrict Omega), ‖g‖ ≤ C ∧ HasWeakLineDerivOn mu Omega u g v`.
  Here u is the chart representative of f (L²_loc, hence locally integrable), v = e_i and mu is
  Lebesgue measure. SobolevMapsBetweenManifolds §4.1 defines membership through chart
  representatives and proves it local and independent of the atlas. So small charts covering Ω
  give f ∈ W^(1,2)_loc(Ω; ℝ).

The constant is sharp. For smooth f, ∫ f div Y = −∫⟨∇f, Y⟩, with equality in Cauchy–Schwarz at
Y = ∇f on the support, and 2E(f; U) = ∫_U |∇f|².

The definition of directional energies stays in 1.2, as does the Scope's sentence putting their
existence outside the roadmap. After the change, no route uses that existence. A search of every
route in the README for KS93 confirms it. 2.3 cites KS93 §2.2 only for an equivalence it does not
use, and 7.3 cites KS93 Theorem 2.4.6, while its Lean statement assumes continuity. Changed
lines that follow from the repair:

- The *Needs:* line of 1.2: `TauCeti.flowOf` stays "for directional energies"; it gains
  DifferentialGeometry §§12.3 and 12.4 and Mathlib
  `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` (`Mathlib/MeasureTheory/Function/Jacobian.lean`,
  at the pin); the old Tau Ceti criterion is replaced by the duality criterion.
- Layer 1 Dependencies, the Mathlib and Tau Ceti contracts, and the DifferentialGeometry contract
  (1.2 added to the sections using 12.3–12.5; 12.4 described with its `d(ι_X dV) = (div X) dV`).
- `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le` no longer
  appears in the README.

The converse sub-item of 1.2 is unchanged. Its pointer "as in the first item above" now lands on
a sub-item that changes variables along the same map.

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | DifferentialGeometry §12.3 | yes | yes | `TauCeti.Manifold.divergence`, the trace of the Levi-Civita connection, read on main (dc0e3e4) |
| 1.2 | DifferentialGeometry §12.4 | yes | yes | its targets include `d(ι_X dV) = (div X) dV`, the first-order Jacobian of the route, read on main |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows, now for the definition of directional energies only |
| 1.2 | SobolevMapsBetweenManifolds §4.1 | yes | yes | membership through chart representatives, local and atlas-independent, read on main |
| 1.2 | SobolevMapsBetweenManifolds §2.3 | yes | yes | mollification, used by the unchanged converse |
| 1.2 | Completed/HopfRinow Layers 1 and 2; RiemannianGeometry §R4.6 | yes | yes | unchanged |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| bound on I_ε | n = 1, f = x, Y = ψ∂_x | abs(I_ε) = 2 abs(∫ψ); right side 2‖ψ‖(∫φ)^(1/2) | holds (Cauchy–Schwarz) | new |
| limit of I_ε | f = x on ℝ; f = x² on ℝ | I_ε = 2∫ψ for every ε, and −2∫xψ′ = 2∫ψ; I_ε = Σ_θ ∫ψ(2x + εθ) → 4∫xψ, and −2∫x²ψ′ = 4∫xψ | sign and constant right | new |
| abs(∫ f div Y) ≤ (2E(f; U))^(1/2)‖Y‖ | f = x on U = (a, b); f = abs(x); Heaviside; smooth f | abs(∫ψ) ≤ (b − a)^(1/2)‖ψ‖; e_ε ≤ 1, abs(∫ sign · ψ) ≤ (b − a)^(1/2)‖ψ‖; ∫φe_ε ≈ φ(0)/ε → ∞, no bound, and abs(∫Hψ′) = abs(ψ(0)) is not L²-bounded; ‖∇f‖‖Y‖ with equality at Y = ∇f | holds, sharp | new |
| µ-Jacobian 1 + ε div Θ | flat ℝ, Θ = ±∂_x; g = e^(2x)δ on ℝ², Θ = e^(−x)∂_1 | Ψ = x ± ε, Jacobian 1 = 1 + 0; Lebesgue factor 1 − εe^(−x), density ratio 1 + 2εe^(−x), product 1 + εe^(−x), and div Θ = −e^(−x) + 2e^(−x) = e^(−x) (DifferentialGeometry 12.3 Check formula) | holds | new |
| sphere moments | n = 1; n = 2 | counting measure on {±1}: ∫θ² = 2 = ω_0/1; ∫cos² t dt over [0, 2π] = π = ω_1/2 | hold | none |
| chart step | g = e^(2x)δ on ℝ², Y = e^(−2x)ψ∂_1 | div Y = ∂_1(e^(−2x)ψ) + 2e^(−2x)ψ = e^(−2x)∂_1ψ; ∫ f div Y dµ = ∫ f ∂_1ψ dx; ‖Y‖² = ∫e^(2x)e^(−4x)ψ²e^(2x)dx = ‖ψ‖²_(dx) | holds | new |
| pinned criterion's hypotheses | chart representative of f; v = e_i; Lebesgue mu | L²_loc ⇒ `LocallyIntegrableOn`; `lineDeriv ℝ φ x e_i` = ∂_iφ; C = (2E)^(1/2) sup(g_ii(det g)^(−1/2))^(1/2) ≥ 0 | match | new name |
| dim Ω = 0 | n = 0 | no nonzero vector field, no derivative to produce; every locally L² f is in the class | vacuous, consistent | none |
| 1.3 leaf-space Check (C01) | p = 2 Im w locally | ι ∘ f Check gives density of 2 Im w, abs(d(2 Im w))² = 4; ½ · 4 · ∫abs(Φ) = 2‖Φ‖ | holds | pointer |
| 5.1 direction (C02) | constant u ∈ S^k; affine [0, L] → B¹ with antipodal ends | preimage M ≠ ∂M, excluded by `hnc`; preimage {0, L} = ∂M, λ = 2/L > 0 | the stated implication is nonconstant ⇒ preimage = ∂M | wording |
| `mvfderiv_coe_tensionField_sphere` (N01) | elaborated type before and after | identical | unchanged | rewrap |

## Suggested.lean: signatures

I appended `#check @name` for all 16 declarations to a scratch copy of the file and elaborated it
once. Each elaborated type matches its README statement. The only declaration whose text changed
is `mvfderiv_coe_tensionField_sphere`. Its type is identical to the one recorded before the
change, compared token by token. No binder was lost, and no Lean name was added or removed.

## Checks run

Elaboration of `Suggested.lean` (`lake env lean`, from the content checkout) gives no errors and
six `declaration uses 'sorry'` warnings (lines 166, 214, 239, 291, 311, 353). No `TauCeti.*`
module needed building: all five imported modules had their object files.

Direction of supply:

    depcheck: 50 roadmaps, 174 edges, 0 problem(s)

Needs of the sections:

    sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check prints an UPWARD, CYCLE, UNRESOLVED or HELD line.

`roadmaps resolve` on the README found no cross-roadmap citation and no Lean name missing. That
tool does not check Mathlib and Tau Ceti names on this host, so I checked the two new names at the
pins directly. `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` is in
`Mathlib/MeasureTheory/Function/Jacobian.lean`.
`TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le` is in
`TauCeti/Analysis/Sobolev/TestFunctionLp/Basic.lean`.

A scratch run of the package gate (README, Suggested.lean and metadata in a throwaway repository)
printed `OK` with every counter at 0. Its own section check was skipped, because that checkout has
no section script.

## For the maintainer

- No supplier changes direction. The two new citations, DifferentialGeometry §12.3 and §12.4, are
  sections of a roadmap on main that 1.1 and 2.1 already cite.
- `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le` is no longer
  a supplier name of this roadmap. Its replacement is the duality criterion
  `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le`.
- No new target and no supplier addition. The planned gap `four-point-cat-zero` is still recorded
  as this roadmap's own 2.4.
- Ownership: the repair adds no construction. It uses only a pinned Tau Ceti theorem and sections
  this roadmap already consumes, so there is no new ownership question against open work.
