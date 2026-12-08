# Review of NormalFormOfSmoothMaps (pull request #4640 at dab8274)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason. The new definition `OpenPartialHomeomorph.centredPartialDiffeomorph` of `Suggested.lean` lost the hypothesis `[I.Boundaryless]` when it was elaborated, so the proof obligation it leaves open (that the chart's target is open) is false on a model with boundary, and the definition cannot be completed as declared. Every other statement, Check and route I recomputed is true, every locator into Diez–Rudolph that I opened supports its statement, and both findings of the previous review are repaired. There are three small corrections and three format notes, none blocking; two scope questions and the unread references are left for the human reviewers.

## R01 (P2) — `centredPartialDiffeomorph` is declared without `[I.Boundaryless]`, and its open-target obligation is then false

The README (3.1) defines the centred chart "for a chart … on a boundaryless model", and the route of 4.3 uses it. In `Suggested.lean` (the definition after `PartialDiffeomorph.exists_maximalAtlas_extend_eq`) the hypotheses `[I.Boundaryless]` and `[IsManifold I n M]` come only from the section's `variable` line. A definition keeps a section instance only if its type or body uses it, and here the four proof fields are `sorry`, so neither is kept: the elaborated type is

    {I : ModelWithCorners 𝕜 E H} → … [ChartedSpace H M] → {n : ℕ∞ω} → (e : OpenPartialHomeomorph M H) →
      e ∈ IsManifold.maximalAtlas I n M → M → PartialDiffeomorph I 𝓘(𝕜, E) M E n

with no boundaryless hypothesis (the two theorems about it, `…_source` and `…_apply`, do keep both). An implementer who fills the fields must prove `open_target` for every model. It is false: on the closed half-line (`M = H = EuclideanHalfSpace 1`, `I = 𝓡∂ 1`, `e` the identity chart, which lies in the maximal atlas) the target is a translate of `range I`, a closed half-line of `ℝ¹`, which is not open. I checked on a probe that the declared definition applies to this instance and yields `IsOpen` of that target.

The smallest repair is to write the two binders in the definition's own signature, `(e : OpenPartialHomeomorph M H) [I.Boundaryless] [IsManifold I n M] (he : …) (x : M)`, and to check afterwards that `#check @OpenPartialHomeomorph.centredPartialDiffeomorph` shows them. `[I.Boundaryless]` is the one the counterexample needs; `[IsManifold I n M]` is the hypothesis of the Mathlib lemmas the route names.

## C01 — Six definitions still carry `sorry`, in proof fields

`coreEquiv`, `immersionEquiv`, `submersionEquiv`, `centredPartialDiffeomorph`, `NormalFormAt.restr` and `NormalFormAt.congr` now have real data (the bodies the previous review asked for), with the inverse laws, the bijectivity or the structure's proof fields admitted. The data is determined, so nothing is unspecified. But the project's rule is that no definition contains `sorry`, and it is applied to the text of the file; and an obligation admitted inside a definition has no name, no docstring and no binder check, which is how R01 arose.

A repair that keeps every definition: state each obligation as a theorem before the definition, with `sorry`, and use it in the body (for `coreEquiv` the two inverse laws of `T` restricted to `C` and `pr_C ∘ S`; for `immersionEquiv` and `submersionEquiv` the kernel and range of the `coprod` and `prod` maps; for the three chart constructions the openness and smoothness statements). Each obligation then is a visible target with its own hypotheses. Alternatively keep `restr`, `congr` and the centred chart as README constructions and state only what 4.3 and `hasNormalFormAt_congr` need of them.

## C02 — The generalized inverse of a Fredholm package is Mathlib's `FredholmPackage.quasiInverse`

In 1.4 the README writes the generalized inverse of an operator with a Fredholm package as `decDom.X₁.subtypeL ∘L equiv.symm ∘L decCodom.proj`, and `FredholmPackage.hasGeneralizedInverse` repeats the formula as its witness. Mathlib defines exactly this map as `ContinuousLinearMap.FredholmPackage.quasiInverse` (in `Mathlib/Analysis/Normed/Operator/Fredholm/Basic.lean`; the two terms are equal by `rfl`, checked on a probe), with `FredholmPackage.isQuasiInverse`. A reader should be told that the object exists: name it in 1.4 and in the supplier list, and state the target as "`pkg.quasiInverse` is a generalized inverse of `T`".

## C03 — The scope section omits three Tau Ceti statements that are special cases of targets here

"Already in the libraries" names `HasStrictFDerivAt.exists_isSliceChart_preimage_zero` as the model-space case of 5.1, but not the following, which an implementer would otherwise rediscover or duplicate:

- `TauCeti.IsRegularPoint.isSubmersionAtOfComplement` (`TauCeti/Geometry/Manifold/RegularValue/Scalar/Submersion.lean`): the submersion theorem for a real-valued `C^n` function at a regular point, with complement the kernel of the derivative. It is the case of target `ℝ` of 4.2.
- `TauCeti.exists_isSliceChart_inter_preimage_zero` and `TauCeti.exists_isSliceChart_inter_of_span_tangentConeAt_sup_eq_top` (`TauCeti/Analysis/Calculus/TransverseIntersection.lean`): slice charts for transverse cuts on a Banach space. They are the model-space neighbours of the transverse-preimage theorem of 5.2.
- `LinearMap.exists_comp_comp_eq_self` (`TauCeti/LinearAlgebra/LinearMap/PseudoInverse.lean`): every linear map of semisimple modules has a `g` with `f ∘ g ∘ f = f`, which that file calls a pseudo-inverse. It is the algebraic form of the predicate of 1.1 and belongs beside the remark on terminology in Conventions.

One clause each, saying how the target here differs (Banach target; manifolds and a split submanifold; continuity of the inverse), would settle it. The pull request's sentence that the Banach submersion theorem is not in Tau Ceti stays true.

## N01 — Mathlib pull-request numbers and dated remarks in the scope section

The paragraph "**Mathlib.** Open pull requests in this area" lists five Mathlib pull requests by number, says what happens "when #40643 or #34005 lands", and that one "has had no activity for more than six months". A reader a year from now cannot tell what state this describes. Would keep the mathematical content (which statements would take Mathlib's names once Mathlib has the manifold inverse function theorem and the immersion criterion) and move the tracking to the pull request's description.

## N02 — Some references are cited without a locator

`[Gl]` in 4.1 and 4.2 has no locator; in the arXiv version the statements are Theorem A (submersions) and Theorem H (immersions). Note that Theorem A asks for `r ≥ 2` when the target is a Banach manifold and the source only locally convex, so it is a comparison and not a source for the `C^1` statement. `[Ha]`, `[Di]`, `[La, Chapter II]` and `[AMR, §2.5]` are likewise cited by book or chapter. In arXiv version 2 of [DR] the items of Proposition 3.3 are labelled (i), (ii), (iii), where the README writes 3.3(1), (2), (3).

## N03 — Seven declarations are proved in place

`hasGeneralizedInverse_zero`, `coe_coreEquiv_apply`, the finite-dimensional source and target items of 1.4, `singular_eq_zero_of_cokernel_eq_bot`, `hasNormalFormAt_congr` and `ker_projectionOntoL_comp` carry proofs of one line, as the module docstring says. They test nothing an implementer must supply; the README already states each, so they would be equally well served there alone. No sorried theorem of the file closes in one tactic (tried `rfl`, `simp`, `infer_instance`, `simp_all`, `ext; simp` on all 72).

## Verified sound

Previous review (at 5298378), finding by finding:

- R01 (three definitions with body `sorry`): repaired. `coreEquiv` is `ContinuousLinearEquiv.equivOfInverse` of `T` restricted to `C` and `pr_C ∘ S`; the other two are `ContinuousLinearEquiv.ofBijective`; the docstring's "Every definition has a real body; only proofs of propositions are left as `sorry`" is now accurate. See C01 for what remains.
- R02 (two owners): repaired. Scope now reads "**LieGroupoidsPoisson G5.2** owns the Banach split-regular-level theorem for `C^k` maps … The local regular value theorem of 5.1 is a variant", and "Those roadmaps own their finite-dimensional statements and their routes"; the sentence "Whichever of the two is formalized first" is gone.
- C01 repaired by the author's choice (proved in place, N03). C02 repaired (3.3 cites Theorem 3.5 with Lemma 2.2 and Theorem 3.7; 1.4 cites Lemma 2.2). C03 repaired (the route names `isStrictMap`; the README states `[CompleteSpace 𝕜]`). C04 repaired (the clause after the definitions of 4.3, and the Check on `D`). N01–N03 repaired (every backticked name is declared; `_root_` is used throughout; docstrings present).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definition, closure | `T = 0`; shift `R`; `S' = STS` | `T S' T = TSTST = T`; `S' T S' = STS`; `(eT)S'(eT) = eT ⇒ T(S'e)T = T` | true |
| 1.2 characterizations | id `(c₀₀, ℓ¹) → (c₀₀, sup)`; `D e_k = e_k/(k+1)` | `T(U) = {y ∈ range : Sy ∈ U + ker T}` open; id: inverse unbounded; `D`: range dense, not closed | true; strictness needed |
| 1.3 `coreEquiv`, `generalizedInverse`, reflexive ones | `T = 0`; reflexive `S` | `pr_C(STc) = c`; `T pr_C(Sy) = TSTx = y`; `range S = range ST`, `ker S = ker TS`; `T = 0`: `C = ⊥`, `S = 0` | true |
| 1.4 Fredholm, package, finite rank, Hilbert | Mathlib `IsFredholm` fields; package witness | fields `isStrictMap`, `closedComplemented_ker`; witness `= pkg.quasiInverse` by `rfl`; `index = finrank ker − finrank (N ⧸ range)` | true (C02) |
| 2.1 abstract normal form, bridge | `x²`; `(x, x²)`; `ker = ⊥`; `cokernel = ⊥` | `x²`: linear 0, zeros `{0}`; `(x,x²)`: `s = (0,x²) ≠ 0` on `ℝ`; `(u,q) ↦ Tu + q` bijective; `u ↦ (Tu, pr_ker u)` bijective | true |
| 2.2 Lyapunov–Schmidt chart | `T = 0`; `T` onto; implicit chart | derivative `pr_ker + pr_C = 1`; `T y = pr_range(f x − f a)`; `P(LS x) = P(x − a)`; `T = 0`: `x − a` | true |
| 2.3 `exists_normalForm` | `(x, x²)` at 0; `x³` | `S g y = pr_C y ∈ V'`; `ρ f κ⁻¹ y = T y + pr_Q(g y − g pr_C y)`; `Dρ = 1 − pr_Q T S = 1`; `ρ = (y₁, y₂ − y₁²)` | true |
| 2.4 `normalFormMap_eq` | package complements | `proj(f a + T(LS x)) = proj(f x)`; `pr_X₀(LS x) = pr_X₀(x − a)` | agrees with `normalFormMap` at the pin |
| 3.1 normal-form charts | boundaryless `I`; half-line model; `n = 0` | `(I.symm ∘ e).extend I = e`; `f = cod⁻¹ ∘ A ∘ dom` on source, so `C^n`; half-line: target closed, not open | true; R01 for the centred chart |
| 3.2 normal form theorem | identity; constant; `D` | identity: linear 1; constant: linear 0, cokernel `⊤`; `D`: no generalized inverse | true |
| 3.3 finite-dimensional source or target | `E` finite, `E'` infinite | derivative of finite rank, 1.4 applies | true |
| 4.1 immersions with complement | shift `R`; `D`; bridge probe | `R`: complement `span{e₀}`; `D` not split; `mk_of_charts` accepts `immersionEquiv`, `eqOn_immersionEquiv` | true |
| 4.2 submersions | `(x,y) ↦ x`; `‖x‖²`; bridge probe | derivative `2⟪x,·⟫`, kernel `xᗮ`, zero at 0; `mk_of_charts` accepts `submersionEquiv`, `eqOn_submersionEquiv` | true (C03) |
| 4.3 subimmersions, constant rank | `x³`, `x²` at 0; `(x,y) ↦ (x,0)`; `D`; centring | rank 0 then 1; `L(y + φx) − ψ(fx) = Ly`; rank equality gives `Ds(y)|ker = 0`, segment `pr_C y → y` gives `s = 0` | true |
| 5.1 level sets, Fredholm reduction | `x² − y²`; `x₁²` on `ℝ³`; sphere | `f p = f x ⇔ A(dom p) = 0`; diagonals; index `3 − 1 = 2`; slice onto `xᗮ` | true |
| 5.2 relative normal form, transverse preimage | `P = {f x}`; `P = N`; `t ↦ (t, t²)`, `P = ℝ × 0` | `n ∈ P ⇔ pr_W ψ n = 0 ⇔ ρ n ∈ Z`; `P = N`: `W = ⊥`, kernel `E`; example: component 0, Kuranishi `t²`, preimage `{0}` | true (C03) |
| 5.2 linear transversality | `Z = ⊥`; `Z = ⊤` | onto `W ⇔ range T + Z = ⊤`; `pr_W T|C : C → W` bijective between Banach spaces, so split | true |

- Downstream use: normal form theorem (`ContMDiffOn.hasNormalFormAt_iff`), 5 clauses: `C^n` on an open set → Mathlib `ContMDiffOn`; boundaryless Banach manifolds → Mathlib `IsManifold`, `ModelWithCorners.Boundaryless`, `CompleteSpace`; normal-form charts → 3.1; generalized inverse → 1.1; derivative → Mathlib `mfderiv`. Stated in Lean; elaborates.
- Downstream use: Banach submersion theorem (`ContMDiffOn.isSubmersionAt_iff_hasRightInverse_mfderiv`), 3 clauses: `IsSubmersionAt` → Mathlib; `HasRightInverse` → Mathlib; converse → Tau Ceti `Manifold.IsSubmersionAt.hasRightInverse_mfderiv`. Stated in Lean. Probe: from `NormalFormAt` with trivial cokernel, `exists_maximalAtlas_eqOn`, `submersionEquiv` and `eqOn_submersionEquiv` feed Mathlib's `IsSubmersionAtOfComplement.mk_of_charts` with no further hypothesis (12 lines, elaborates); likewise for immersions.
- Downstream use: constant rank theorem (`ContMDiffOn.isSubimmersionAt_of_eventually_rank_eq`), 3 clauses: rank → Mathlib `Module.rank` of the range; subimmersion → 4.3; charts → 3.1 with Mathlib `LiftSourceTargetPropertyAt`. Stated in Lean.
- Source locators checked against the text: 33 into DR (arXiv version 2, an OCR text), at the cited numbers: §2.1, Definition 2.1, (2.3), Lemma 2.2, Corollary 2.6, Remark 2.7, Definition 2.9, Definition 3.1, (3.2), Definition 3.2 and the paragraph after it, Proposition 3.3 and proof, Remark 3.4, Theorem 3.5 and proof with (3.6), Remarks 3.6, Theorem 3.7, Theorem 3.15, (3.31); Gl Theorems A and H.
- Library declarations opened at the pins: 58 (Mathlib 38, Tau Ceti 20), among them `Topology.IsStrictMap`, `IsFredholm`, `FredholmPackage` and `quasiInverse`, `Submodule.ClosedComplemented.of_finiteDimensional`, `SubmersionAtProp`, `IsSubmersionAtOfComplement.mk_of_charts`, `LocalPresentationAt`, `IsLocalSourceTargetProperty`, `TauCeti.IsSliceChart`, `FredholmPackage.normalFormMap`, `HasStrictFDerivAt.contDiffAt_toOpenPartialHomeomorph_symm`; every cited name resolves. No continuous generalized-inverse predicate, subimmersion, Banach submersion theorem or Banach constant rank theorem at either pin.
- Cross-roadmap citations resolved on main: 8 (LieGroupoidsPoisson G0.1 and G5.2, AbelianSchemesAndArithmeticModuliPartII B2.10, HeegaardFloer F0.0, DeRhamCohomologyAndDuality §5.3, AlgebraicTopology §8.13, TangentialBordism, AdicSpacesPartV §6.1). No open roadmap pull request states a generalized inverse, a subimmersion or a Lyapunov–Schmidt chart, and none cites this roadmap.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: the file elaborates with `sorry` warnings only (79). `#check` of every declaration compared with the README: `centredPartialDiffeomorph` lost `[I.Boundaryless]` and `[IsManifold I n M]` (R01); `lyapunovSchmidtMap`, `NormalFormAt`, `HasNormalFormAt`, `NormalFormAt.restr`, `NormalFormAt.congr`, `SubimmersionAtProp`, `IsSubimmersionAt` do not carry completeness or the manifold instances, which they do not need; no theorem lost a hypothesis.
- Headline theorems (normal form theorem, submersion, immersion with complement, constant rank, Kuranishi description with Fredholm reduction, relative normal form, transverse preimages): all stated in `Suggested.lean`; none is named as not statable.
- Overlap check: read HolderMapsBetweenManifolds (the one roadmap of the closest lists; nothing shared), and LieGroupoidsPoisson, SmoothBundlesConnections B1.0, AbelianSchemesAndArithmeticModuliPartII, AdicSpacesPartV; shared objects: Banach split-regular-level theorem, owner LieGroupoidsPoisson G5.2 (5.1 is a kept variant with its difference stated); finite-dimensional constant rank and submersion comparison, owners LieGroupoidsPoisson G0.1, B2.10 and AdicSpacesPartV §6.1 (4.2 and 4.3 are the Banach statements); finite-dimensional regular fibres and transverse fibre products as manifolds, owner SmoothBundlesConnections B1.0 (not built here).

Source independence: 18 passages compared with 2 sources (DR, Gl), none shared; largest share DR, about 33 of 50 locators; contents compared with DR: independent (Layer 4 corresponds to Proposition 3.3, which precedes Theorem 3.5 in the source; the Banach-space and manifold split of Layers 2 and 3, the explicit shear as target chart and the bridge of 2.1 are the roadmap's own; the order is forced by the Dependencies lines of Layers 2–5). AMR, MO, La, Ch, Ha, Ku, MS, Sm, Di were not read.

Research link: the headline is Theorem 3.5 of Diez–Rudolph (Ann. Global Anal. Geom. 2021), whose equivariant form gives Kuranishi structures on moduli spaces; the Fredholm case feeds Smale's Sard theorem (1965) and the Fredholm transversality of the HeegaardFloer roadmap. Rests on the README's scope section and DR §§1, 3.

## Not verifiable

- [AMR] Theorems 2.5.12, 2.5.14, 2.5.15, [MO] Theorem 5.1.8, [La] Chapter II, [Ch] §1.3, [Ha], [Ku], [MS] Appendix A, [Sm]: no open legal copy looked for; DR's Remarks 3.6 and the paragraph after Proposition 3.3 cite the same AMR and MO theorem numbers for the same facts.
- [DR] in the published version: read as arXiv version 2 (dated October 2021); whether the journal numbering agrees was not checked.
- [Di]: not opened; cited without locator, alongside DR.
- The state of the five Mathlib pull requests named in the scope section: not read.
- "Operator theory also says *relatively regular*" (Conventions): no source opened.

Automatic checks set aside as false positives: the report that `coreEquiv` chooses its datum. The equivalence is determined by its forward map, `T` restricted to `C` (`coe_coreEquiv_apply` holds by `rfl`); the chosen generalized inverse only supplies the formula for the inverse, which is the same for every choice.

## Source issues

- none

## For the human reviewers

- **Scope.** 2.4 and the "Refactor" paragraph of 4.1 set as targets the re-proof of two existing Tau Ceti files (`Analysis/Fredholm/NormalForm.lean`, `Geometry/Manifold/Immersion/Differential.lean`) with statements unchanged. Whether a roadmap plans refactors of library files is yours to decide.
- **Scope.** The pull request's author states in its description that the main source [DR] is their own paper; it is a refereed article and carries about 33 of 50 locators.
- **Scope.** The README's scope section tracks five open Mathlib pull requests by number and says which statements change name when they merge (N01).
- **Not tested.** Wording and locators were checked against DR (arXiv version 2) and Glöckner's preprint only; the nine other references were not read.
