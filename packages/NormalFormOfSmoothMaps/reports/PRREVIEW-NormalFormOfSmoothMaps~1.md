# Review of NormalFormOfSmoothMaps (pull request #4640 at 5298378)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither of them a false statement: every theorem, Check and route I recomputed is true, and every locator into Diez–Rudolph that I opened supports its statement. `Suggested.lean` has three definitions whose body is `sorry` (and three more built on them), and the scope section leaves the local Banach regular-level theorem and the finite-dimensional constant-rank and submersion statements with two owners. There are four small corrections and three format notes, none blocking. Two questions are left for the human reviewers (the refactor targets, and sources not read).

## R01 (P2) — Three definitions of `Suggested.lean` have `sorry` as their body, and three further definitions are built on them

`coreEquiv` (1.3), `AbstractNormalForm.immersionEquiv` and `AbstractNormalForm.submersionEquiv` (2.1) are declared `:= sorry`. `generalizedInverse`, `lyapunovSchmidtMap` and `lyapunovSchmidtChart` have bodies that call `coreEquiv`, so `generalizedInverse_spec`, the three Lyapunov–Schmidt theorems and the two `eqOn_…Equiv` statements are statements about an unspecified term. The module docstring says "Every definition has a real body", which the file contradicts. An acceptance test may not contain data without a body: an implementer cannot tell whether the intended object or some other equivalence is being asked for, except through the `_apply` lemmas.

All three have short real bodies on carriers that exist at the pin, with only proofs left open. For `coreEquiv`: the forward map is the restriction of `T` to `C` with values in `T.range`, the inverse is `C.projectionOntoL T.ker hC.symm ∘L S ∘L T.range.subtypeL` for `S := Classical.choose hT` (this is the formula of the route in 1.3), and the two inverse laws are `sorry`. For the other two, Mathlib's `ContinuousLinearEquiv.ofBijective` applied to `(u, q) ↦ A.linear u + q` and to `u ↦ (A.linear u, pr_ker u)`, with the kernel and range conditions `sorry`. Alternatively drop the three definitions from the Lean file, keep them in the README as constructions, and state 2.1's bridge existentially (`∃ e : (E × A.cokernel) ≃L[𝕜] F, (∀ u q, e (u, q) = A.linear u + q) ∧ EqOn A (e ∘ (·, 0)) A.source`, and likewise for the submersion form). Either way, correct the sentence of the module docstring.

## R02 (P2) — The scope section leaves the Banach regular-level theorem, and the finite-dimensional constant-rank and submersion statements, with two owners

Two things in "Owned elsewhere" do not give one owner per statement.

First, the README says LieGroupoidsPoisson G5.2 "owns the global split-regular-level Banach manifold of its path spaces" and that 5.1 only adds the local slice chart. G5.2 on main says more: it sets as a target the Banach split-regular-level theorem for `C^k` maps, `1 ≤ k ≤ ∞`, by the inverse function theorem on a complement of the kernel, with the level as a `C^k` graph over the kernel (in the paragraph of G5.2 that constructs `P(A)`, and again among that roadmap's kept variants). That is the statement of `ContMDiffOn.exists_isSliceChart_preimage` in 5.1 for `n ≤ ∞`. A roadmap on main is the earlier owner. The smallest repair is in 5.1 and in the scope bullet: describe G5.2 as it is, and either cite it for the local regular-level statement, or keep 5.1's statement as a variant and say in one clause how it differs (stated on manifolds with a centred `PartialDiffeomorph` as slice chart, `n = ω` included, obtained as the case `Q = ⊥` of 3.2).

Second, for LieGroupoidsPoisson G0.1, AbelianSchemesAndArithmeticModuliPartII B2.10 and AdicSpacesPartV §6.1 the README says "Whichever of the two is formalized first, the other is derived from it" (and "the same rule applies"). That hands the finite-dimensional chart statements back and forth and prescribes a route to three roadmaps on main, each of which fixes its own route (an invertible minor; the analytic inverse theorem over a complete field of characteristic zero). State the relation in one direction instead: those roadmaps own their finite-dimensional statements and routes; 4.2 and 4.3 are the Banach statements (finite rank instead of finite dimension, `1 ≤ n ≤ ω`, the subimmersion predicate), and the finite-dimensional real and complex chart statements are consequences of them after a linear change of coordinates. I checked that G0.1 itself restricts its comparison to finite-dimensional real models and asserts nothing for Banach manifolds, so 4.2 and 4.3 as stated are not duplicates.

## C01 — Two statements of `Suggested.lean` close in one step from the definitions

On a copy of the file, `AbstractNormalForm.singular_eq_zero_of_cokernel_eq_bot` is closed by `simpa [h] using A.singular_mem_cokernel x hx`, and `ContinuousLinearMap.ker_projectionOntoL_comp` by `ext x; simp`. As targets they ask an implementer for nothing. Mark them as sanity checks, or keep them in the README only (2.1 and 5.2 already state both).

## C02 — Two source locators point at a neighbouring statement

In 3.3 the theorem is for `E` or `E'` finite-dimensional, with "[DR, Theorem 3.5, last sentence]". That sentence is about maps between finite-dimensional manifolds (both). The one-sided statement is true, by the README's own route (3.2 with the finite-rank item of 1.4); the locator that supports the finite-rank input is [DR, Lemma 2.2] with `P = {0}`. In 1.4 the source line gives only "Definition 2.9 and the remark after it", which is the Fredholm item; the finite-rank item is again Lemma 2.2. (Numbering read in the arXiv version 2 of the paper.)

## C03 — The route for `IsFredholm.hasGeneralizedInverse` omits strictness, which the Lean statement needs

The README derives it "from the fields `closedComplemented_ker` and `IsFredholm.closedComplemented_range`". The Lean statement does not assume `E` and `F` complete, and there 1.2 requires `Topology.IsStrictMap T` as well: the identity from finitely supported sequences with the `ℓ¹` norm to the same space with the sup norm is a continuous bijection with complemented kernel and range and no generalized inverse. The statement is true because Mathlib's `IsFredholm` has the field `isStrictMap`; name it in the route (or go through `IsFredholm.fredholmPackage` and the package item). The README also does not mention the hypothesis `[CompleteSpace 𝕜]` that the Lean statement carries.

## C04 — The subimmersion of 4.3 is not quite the notion of the paragraph it is sourced to

4.3 cites "[DR, the paragraph after Definition 3.2]" for subimmersions. There a subimmersion is a map locally equivalent to a linear map; `SubimmersionAtProp` asks in addition that the linear map have a generalized inverse. The addition is needed for `isSubimmersionAt_iff_exists_normalFormAt` (the operator `D` of 1.2, read in identity charts, is linear with no generalized inverse and has no normal-form charts by 3.2). Say in one clause that the definition adds this condition, and `D` would make a good negative Check.

## N01 — Backticked names that `Suggested.lean` does not declare

About twenty names in code font are declared nowhere (for example `hasGeneralizedInverse_equiv_comp_iff`, `NormalFormAt.mfderiv_eq`, `NormalFormAt.mem_maximalAtlas_domChart`, `isSubimmersionAt_const`, `OpenPartialHomeomorph.centredPartialDiffeomorph`, `ContDiffOn.isSubmersionAt_iff_hasRightInverse`), so a reader cannot tell a proposed name from a declared one. Write them as proposed names in prose, or declare them.

## N02 — The `ContMDiffOn.…` and `ContMDiff.…` statements are declared inside the roadmap's namespace

`ContDiffOn.isSubmersionAt_of_hasRightInverse` and three others use `_root_`, but `ContMDiffOn.hasNormalFormAt_iff`, `ContMDiffOn.isSubmersionAt_of_hasRightInverse_mfderiv` and the rest become `TauCetiRoadmap.NormalFormOfSmoothMaps.ContMDiffOn.…`, so `hf.isSubmersionAt_of_hasRightInverse_mfderiv` does not resolve (tried). One convention for all would be clearer.

## N03 — Docstrings

`coe_coreEquiv_apply`, `immersionEquiv_apply` and `submersionEquiv_apply` have no docstring.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definition, closure | `T = 0`; shift `R`; projection `P` | `S = 0` works; `R L R = R` from `L R = 1`; `P P P = P` | true |
| 1.2 `hasGeneralizedInverse_iff` (normed) | incomplete: id `(c₀₀, ℓ¹) → (c₀₀, sup)`; `D e_k = e_k/(k+1)` | id: ker, range complemented, not strict, `S = T⁻¹` unbounded; `D`: range dense, not closed | iff true both ways; strictness needed |
| 1.2 injective/surjective forms | `T` injective with `S` | `T(STx − x) = 0 ⇒ ST = 1`; surjective: `TS = 1` | true without completeness |
| 1.3 `coreEquiv`, `generalizedInverse_spec`, `isTopCompl_of_reflexive` | `T = 0`; reflexive `S` | inverse of `T|C` is `pr_C ∘ S`; `T = 0`: `C = ⊥`, `S = 0`; `range S = range ST`, `ker S = ker TS` | true; definition body missing (R01) |
| 1.4 Fredholm, package, finite rank, Hilbert | Mathlib `IsFredholm` fields; `ℝᵐ → ℝⁿ` | fields include `isStrictMap`; index `= finrank ker − finrank (N ⧸ range)`; finite rank: kernel finite codimension | true; route incomplete (C03) |
| 2.1 abstract normal form, bridge | `x²`; `(x, x²)`; `ker = ⊥`; `cokernel = ⊥` | `x²`: linear 0, zero set `{0}`; `(x,x²)`: `s = (0,x²) ≠ 0` on coimage `ℝ`; `ker = ⊥ ⇒ coimage = ⊤ ⇒ s = 0` | true; one padding item (C01) |
| 2.2 Lyapunov–Schmidt chart | `T = 0`; `T` onto; general | derivative `pr_ker + T̂⁻¹ pr_range T = 1`; `T y = pr_range(f x − f a)`; `T = 0`: `x − a`; onto: `f a + T y` | true |
| 2.3 `exists_normalForm` | `f = (x, x²)`; `x³` at 0 and `a ≠ 0` | `S g y = pr_C y`; `ρ f κ⁻¹ y = T y + pr_Q(g y − g pr_C y)`; `Dρ = 1 − pr_Q T S = 1`; example `ρ = (y₁, y₂ − y₁²)` | true |
| 2.4 Fredholm normal form | package complements | `proj(f a) + T(LS x) = proj(f x)`; `pr_ker(LS x) = pr_ker(x − a)` | agrees with `normalFormMap` at the pin |
| 3.1 normal-form charts | boundaryless `I`; `n = 0` | `(I.symm ∘ dom).extend I = dom` as partial equivalences (both functions agree everywhere since `range I = univ`) | true |
| 3.2 normal form theorem | identity; constant; `D` | identity: linear 1; constant: linear 0; `D`: no normal form | true |
| 3.3 finite-dimensional source or target | `E` finite, `E'` infinite | derivative has finite rank, so 1.4 applies | true; locator (C02) |
| 4.1 immersions with complement | shift `R`; `D` | `R`: complement `span{e₀}`; `D`: injective, not split; range complement `Dψ⁻¹ equiv(0 × F) ≅ F` | true |
| 4.2 submersions | `(x,y) ↦ x`; `‖x‖²` at 0 and `x ≠ 0` | kernel `equiv⁻¹(0 × F) ≅ F`; `‖x‖²`: derivative `2⟪x,·⟫`, zero at 0 | true |
| 4.3 subimmersions, constant rank | `x³`, `x²` at 0; `(x,y) ↦ (x,0)`; centring | rank 0 at 0, 1 nearby; `L(y + φx) − ψ(fx) = L y`; rank equality forces `Ds(y)|ker = 0`, segment `pr_C y → y` gives `s = 0` | true; definition vs source (C04) |
| 5.1 level sets, Fredholm reduction | `x² − y²`; `x₁²` on `ℝ³`; sphere | zero set two diagonals; index `3 − 1 = 2`; slice onto `xᗮ` | true; overlap with G5.2 (R02) |
| 5.2 relative normal form, transverse preimage | `P = {f x}`; `P = N`; `t ↦ (t, t²)`, `P = ℝ × 0` | `ρ = (ρ_W pr_W + pr_Z) ψ`; `ρ n ∈ Z ⇔ ψ n ∈ Z`; example: component 0, Kuranishi map `t²`, preimage `{0}` | true |

- Downstream use: normal form theorem (`ContMDiffOn.hasNormalFormAt_iff`), 5 clauses: `C^n` on open set → Mathlib `ContMDiffOn`; boundaryless Banach manifolds → Mathlib `IsManifold`, `ModelWithCorners.Boundaryless`, `CompleteSpace`; normal-form charts → 3.1; generalized inverse → 1.1; `mfderiv` → Mathlib. Stated in Lean; elaborates.
- Downstream use: Banach submersion theorem (`ContMDiffOn.isSubmersionAt_iff_hasRightInverse_mfderiv`), 3 clauses: `IsSubmersionAt` → Mathlib; `HasRightInverse` → Mathlib; converse → Tau Ceti `Manifold.IsSubmersionAt.hasRightInverse_mfderiv`. Stated in Lean.
- Downstream use: constant rank theorem (`ContMDiffOn.isSubimmersionAt_of_eventually_rank_eq`), 3 clauses: rank → Mathlib `Module.rank` of the range; subimmersion → 4.3; charts → 3.1 via Mathlib `LiftSourceTargetPropertyAt`. Stated in Lean.
- Source locators checked against the text: 29 into DR (arXiv version 2), all at the cited numbers: §2.1, Definition 2.1, (2.3), Corollary 2.6, Remark 2.7, Definition 2.9, Definition 3.1, (3.2), Definition 3.2, Proposition 3.3, Remark 3.4, Theorem 3.5 and proof with (3.6), Remarks 3.6, Theorem 3.15, (3.31).
- Library declarations opened at the pin: 46 (Mathlib 31, Tau Ceti 15), among them `Submodule.IsTopCompl`, `ClosedComplemented`, `IsFredholm`, `FredholmPackage`, `LinearMap.index`, `ImmersionAtProp`, `SubmersionAtProp`, `LiftSourceTargetPropertyAt`, `IsLocalSourceTargetProperty`, `TauCeti.IsSliceChart`, `HasStrictFDerivAt.contDiffAt_toOpenPartialHomeomorph_symm`, `ContMDiffOn.isImmersionAt_of_hasLeftInverse_mfderiv`, `FredholmPackage.normalFormMap`; all cited names resolve. No generalized-inverse predicate, subimmersion or Banach submersion theorem at either pin.
- Cross-roadmap citations resolved on main: 8 (LieGroupoidsPoisson G0.1 and G5.2, AbelianSchemesAndArithmeticModuliPartII B2.10, HeegaardFloer F0.0, DeRhamCohomologyAndDuality §5.3, AlgebraicTopology §8.13, TangentialBordism, AdicSpacesPartV §6.1).
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: the file elaborates with `sorry` warnings only; a probe copy with one-tactic attempts closed the two statements of C01; `#check` of every declaration compared with the README: the definitions `lyapunovSchmidtMap`, `NormalFormAt`, `HasNormalFormAt`, `SubimmersionAtProp`, `IsSubimmersionAt` do not carry `[CompleteSpace]`, which they do not need; `hasGeneralizedInverse_iff_isClosed_range` rebinds `E`, `F` as inner product spaces, so the section's `NormedSpace` instances are rightly absent; no theorem lost a hypothesis.
- Headline theorems (normal form theorem, submersion, immersion with complement, constant rank, Kuranishi description with Fredholm reduction, relative normal form, transverse preimages): all stated in `Suggested.lean`.
- Overlap check: read SobolevMapsBetweenManifolds, HolderMapsBetweenManifolds (closest by vocabulary; nothing shared), and LieGroupoidsPoisson, AbelianSchemesAndArithmeticModuliPartII, AdicSpacesPartV; shared objects: Banach split-regular-level theorem, owner LieGroupoidsPoisson G5.2; finite-dimensional constant rank and submersion comparison, owner LieGroupoidsPoisson G0.1 (with B2.10 and AdicSpacesPartV §6.1 for their regularities); see R02.

Source independence: 16 passages compared with 2 sources (DR, Gl), none shared; largest share DR, about 29 of 47 locators; contents compared with DR: independent (Layer 4 corresponds to Proposition 3.3, which precedes Theorem 3.5 in the source; the Banach-space/manifold split of Layers 2 and 3 and the explicit target chart are the roadmap's own; the order is forced by the Dependencies lines of Layers 2–5). AMR, MO, La, Ch, Ha, Ku, MS, Sm were not read.

Research link: the headline is Theorem 3.5 of Diez–Rudolph (Ann. Global Anal. Geom. 2021), whose equivariant form gives Kuranishi structures on moduli spaces; the Fredholm case feeds Smale's Sard theorem (1965) and the Fredholm transversality of the HeegaardFloer roadmap. Rests on the README's scope section and DR §§1, 3.

## Not verifiable

- [AMR] Theorems 2.5.12, 2.5.14, 2.5.15, [MO] Theorem 5.1.8, [La] Chapter II, [Ch] §1.3, [Ha], [Ku], [MS] Appendix A, [Sm]: books and journal articles with no open legal copy looked for; DR's Remarks 3.6 and the paragraph after Proposition 3.3 cite the same AMR and MO theorem numbers for the same facts.
- [DR] in the published version: read as arXiv version 2 (dated October 2021); whether the journal numbering agrees was not checked.
- [Di]: not opened; cited only alongside DR.
- "Operator theory also says *relatively regular*" (Conventions): no source opened.

## Source issues

- none

## For the human reviewers

- **Scope.** 2.4 and the "Refactor" paragraph of 4.1 set as targets the re-proof of two existing Tau Ceti files (`Analysis/Fredholm/NormalForm.lean`, `Geometry/Manifold/Immersion/Differential.lean`) with statements unchanged. Whether a roadmap plans refactors of library files is yours to decide.
- **Scope.** The pull request's author states in its description that the main source [DR] is their own paper; it is a refereed article and carries about 29 of 47 locators.
- **Not tested.** Wording and locators were checked against DR (arXiv version 2) and Glöckner's preprint only; the eight other references were not read.
