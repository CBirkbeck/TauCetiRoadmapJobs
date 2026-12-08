# Review of NormalFormOfSmoothMaps (pull request #4640 at 5b06559)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired (the centred chart now carries `[I.Boundaryless]` and its four proof fields are proved), and so are its three small corrections. I recomputed every statement, Check and route, opened every Diez–Rudolph and Glöckner locator, and found no false statement; the file elaborates with `sorry` as the only warning. There are two small corrections and one format note, none blocking. Two scope questions (library refactors as targets; the main source is the author's own paper) and the unread references are left for the human reviewers.

## C01 — `immersionEquiv_apply` and `submersionEquiv_apply` hold by unfolding the definitions

In `Suggested.lean` (Layer 2, after the two equivalences) both statements are left as `sorry`, but each closes with one tactic (`rfl` or `simp`, tried on a copy of the file): the equivalences are `ContinuousLinearEquiv.ofBijective` of exactly the maps the statements name. As targets they ask an implementer for nothing. The file already proves `coe_coreEquiv_apply` in place as a sanity check and says so in its module docstring; would do the same for these two, so that the docstring's "except for a few that follow in one line" covers them.

## C02 — The reason given for `ρ` being a partial diffeomorphism in the route of 5.2 is not the one the route uses

Step 2 of the route of 5.2 (line 822) says `ρ = (ρ_W ∘ pr_W + pr_Z) ∘ ψ` is "a partial diffeomorphism because its derivative at `f x` is that of `ψ`". That reason calls for an inverse function theorem and gives `ρ` only on an unspecified smaller domain, while step 3 uses that `ρ_W` is injective on its whole source. The map `w + z ↦ ρ_W(w) + z` is the product of `ρ_W` with the identity of `Z`, a `C^n` diffeomorphism from `ρ_W.source + Z` onto `ρ_W.target + Z` with explicit inverse, and `ρ` is its composite with `ψ`. Saying so keeps the route free of a second inverse function theorem, as the route of 2.3 does for its shear.

## N01 — Item labels and a few book locators

Proposition 3.3 and Remarks 3.6 are cited as 3.3(1), (2), (3) and 3.6(1), (2); arXiv version 2 of [DR] labels the items (i), (ii), (iii). [La, Chapter II], [AMR, §2.5] (in 4.2), [Ch, §1.3] and [MS, Appendix A] are cited by chapter or section without a theorem number.

## Verified sound

Previous review (at dab8274), remark by remark:

- R01 (`centredPartialDiffeomorph` without `[I.Boundaryless]`): repaired. The elaborated type now reads `… {n : ℕ∞ω} → [I.Boundaryless] → (e : OpenPartialHomeomorph M H) → e ∈ IsManifold.maximalAtlas I n M → M → PartialDiffeomorph I 𝓘(𝕜, E) M E n`, and `open_target` is proved from `e.isOpen_extend_target`, which needs the instance. `[IsManifold I n M]` is absent because no proof field uses it.
- C01 (`sorry` inside six definitions): repaired. `coreEquiv` uses the two theorems `projectionOntoL_apply_apply_of_comp_comp_eq` and `apply_projectionOntoL_apply_of_comp_comp_eq`; `immersionEquiv` and `submersionEquiv` use `ker_coprod_subtypeL`, `range_coprod_subtypeL`, `ker_prod_projectionOntoL`, `range_prod_projectionOntoL`; the centred chart, `restr` and `congr` are proved. No definition contains `sorry`.
- C02 (the package's quasi-inverse): repaired. 1.4 states "Mathlib's `FredholmPackage.quasiInverse` … is a generalized inverse of `T`" and the Lean target is `comp_quasiInverse_comp`.
- C03 (three Tau Ceti neighbours): repaired. The scope section names `IsRegularPoint.isSubmersionAtOfComplement`, the two transverse-cut slice charts and, in Conventions, `LinearMap.exists_comp_comp_eq_self`, each with its difference.
- N01 repaired (no Mathlib pull-request numbers or dated remarks in the README). N02 partly (Glöckner's Theorems A, F, H now cited with the `r ≥ 2` caveat; see N01 here). N03 kept by the author as sanity checks, stated as such in the module docstring.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definition, closure | `T = 0`; shift `R`; `S' = STS`; `e ∘ T` | `T S' T = TSTST = T`; `S' T S' = STS`; `(eT)(Se⁻¹)(eT) = eTST = eT`; `LR = 1 ⇒ RLR = R` | true |
| 1.2 characterizations | id `(c₀₀, ℓ¹) → (c₀₀, sup)`; `D e_k = e_k/(k+1)`; injective `T` | `T(U) = {y ∈ range : Sy ∈ U + ker T}` open; id: inverse unbounded; `D`: range dense, not closed; `T(STx − x) = 0 ⇒ ST = 1` | true; strictness needed off Banach |
| 1.3 core, reflexive inverses | `T = 0`; reflexive `S`, `C = range S`, `Q = ker S` | `pr_C(STc) = c`; `T pr_C(Sy) = TSTx = y`; `range S = range ST`, `ker S = ker TS`; `S r = STx ∈ C`, `T(STx) = r`; `T = 0`: `S = 0` | true |
| 1.4 Fredholm, package, finite rank, Hilbert | package `u = ι ∘ equiv ∘ proj`; finite rank on non-complete spaces | `u ∘ quasiInverse ∘ u = ι equiv proj ι equiv⁻¹ proj ι equiv proj = u`; `E/ker` finite-dimensional Hausdorff ⇒ strict; index `= finrank ker − finrank (N ⧸ range)` | true |
| 2.1 abstract normal form, bridge | `x²`; `(x, x²)`; `ker = ⊥`; `cokernel = ⊥` | `ker = ⊥ ⇒ coimage = ⊤ ⇒ s = 0`; `(u,q) ↦ Tu + q` bijective; `u ↦ (Tu, pr_ker u)`: `Tu = 0, pr_ker u = 0 ⇒ u = 0`, onto via `c + k`; `(x,x²)`: `s = x² ≠ 0` on `ℝ` | true (C01) |
| 2.2 Lyapunov–Schmidt chart | `T = 0`; `T` onto; Mathlib's implicit chart | derivative `pr_ker + T̂⁻¹ pr_range T = pr_ker + pr_C = 1`; `T y = pr_range(f x − f a)`; `pr_ker y = pr_ker(x − a)`; onto: `(f a + T y, P y) = (f x, P(x − a))` | true |
| 2.3 `exists_normalForm` | `(x, x²)` at 0; `x³` at 0 | `S g y = S T y = pr_C y`; `ρ f κ⁻¹ y = T y + pr_Q(g y − g pr_C y)`; `ρ(f a + w + pr_Q g S w) = w`; `Ds(0) = pr_Q T pr_ker = 0`; example `ρ = (y₁, y₂ − y₁²)` | true |
| 2.4 `normalFormMap_eq` | package complements `C = decDom.X₁`, `Q = decCodom.X₀` | `proj(f a + T(LS x)) = proj(f a) + proj(f x − f a) = proj(f x)`; `pr_X₀(LS x) = pr_X₀(x − a)` | agrees with `normalFormMap` at the pin |
| 3.1 normal-form charts | boundaryless `I`; `n = 0`; half-line model | `(I.symm ∘ e).extend I = e` as functions and on source, target; chain rule on `codChart ∘ f = A ∘ domChart`; `f = codChart⁻¹ ∘ A ∘ domChart` so `f` is `C^n` on the source | true; centred chart now boundaryless |
| 3.2 normal form theorem | identity; constant; `D` | identity: linear `1`; constant: linear `0`, cokernel `⊤`; `D`: no generalized inverse, so no charts; chart derivatives `1` by `mfderiv_extChartAt_self` | true |
| 3.3 finite-dimensional source or target | `E` finite, `E'` infinite and reverse | range of the derivative finite-dimensional in both cases; 1.4 applies over `RCLike` | true |
| 4.1 immersions with complement | shift `R`; `D`; chart form `equiv ∘ (·, 0)` | range `= Dψ⁻¹ equiv(E × 0)`, complement `Dψ⁻¹ equiv(0 × F) ≅ F`; `R`: complement `span{e₀}`; `D` not split | true |
| 4.2 submersions | `(x,y) ↦ x`; `‖x‖²`; chart form `fst ∘ equiv` | kernel `≅ F`; `2⟪x,·⟫` onto with kernel `xᗮ`, zero at 0; complement universe is that of `E`, where the kernel lives | true |
| 4.3 subimmersions, constant rank | `x³`, `x²` at 0; `(x,y) ↦ (x,0)`; constant map; `D`; centring | rank `0` then `1`; `L(y + φx) − ψ(fx) = Ly`; `pr_range DA(y) = T` onto, equal finite rank ⇒ `Ds(y)|ker = 0`; segment `pr_C y → y` ⇒ `s = 0`; constant needs a chart centred at `y₀` | true |
| 5.1 level sets, Fredholm reduction | `x² − y²`; `x₁²` on `ℝ³`; sphere | `f p = f x ⇔ A(dom p) = 0 ⇔ dom p ∈ ker ∧ s = 0` (injectivity of `codChart`); diagonals; index `3 − 1 = 2`; slice onto `xᗮ` | true |
| 5.2 linear transversality | `Z = ⊥`; `Z = ⊤` | onto `W ⇔ range T + Z = ⊤`; right inverse `R` ⇒ idempotent `R pr_W T` with kernel `T⁻¹Z`; converse by open mapping on a complement | true |
| 5.2 relative normal form, transverse preimage | `P = {f x}`; `P = N`; `t ↦ (t, t²)`, `P = ℝ × 0` | `n ∈ P ⇔ pr_W ψ n = 0 ⇔ ρ_W(pr_W ψ n) = 0 ⇔ ρ n ∈ Z`; `ρ f κ⁻¹ = A + pr_Z ψ f κ⁻¹`; example: component `0`, Kuranishi `t²`, preimage `{0}` | true (C02) |

- Downstream use: normal form theorem (`ContMDiffOn.hasNormalFormAt_iff`), 5 clauses: `C^n` on an open set → Mathlib `ContMDiffOn`; boundaryless Banach manifolds → Mathlib `IsManifold`, `ModelWithCorners.Boundaryless`, `CompleteSpace`; normal-form charts → 3.1; generalized inverse → 1.1; derivative → Mathlib `mfderiv`. Stated in Lean; elaborates.
- Downstream use: Banach submersion theorem (`ContMDiffOn.isSubmersionAt_iff_hasRightInverse_mfderiv`), 3 clauses: `IsSubmersionAt` → Mathlib; `HasRightInverse` → Mathlib; converse → Tau Ceti `Manifold.IsSubmersionAt.hasRightInverse_mfderiv`. Probe at this head: from `NormalFormAt` with trivial cokernel, `exists_maximalAtlas_eqOn`, `submersionEquiv` and `eqOn_submersionEquiv` feed Mathlib's `IsSubmersionAtOfComplement.mk_of_charts` with no further hypothesis; likewise `immersionEquiv` for immersions (two examples, 5 lines each, elaborate).
- Downstream use: constant rank theorem (`ContMDiffOn.isSubimmersionAt_of_eventually_rank_eq`), 3 clauses: rank → Mathlib `Module.rank` of the range; subimmersion → 4.3; charts → 3.1 with Mathlib `LiftSourceTargetPropertyAt`. Stated in Lean.
- Source locators checked against the text: 22 into DR (arXiv version 2, an OCR text): §2.1, Definition 2.1, (2.3), Lemma 2.2, Corollary 2.6, Remark 2.7, Definition 2.9 and the sentence after it, Definition 3.1, (3.2), Definition 3.2 and the paragraph after it, Proposition 3.3 and proof, Remark 3.4, Theorem 3.5 and proof with (3.6), the Lyapunov–Schmidt comparison, Remarks 3.6, Theorem 3.7, Theorem 3.15, (3.31); 3 into Gl (Theorems A, F, H, with the `r ≥ 2` conditions as the README states them).
- Library declarations opened at the pins: about 90 names resolved (Mathlib and Tau Ceti), among them `Topology.IsStrictMap`, `IsFredholm` (fields `isStrictMap`, `closedComplemented_ker`), `IsFredholm.closedComplemented_range` (`[CompleteSpace 𝕜]`), `FredholmPackage` (`eq_equiv`, `ker_eq`, `range_eq`, `quasiInverse`), `LinearMap.index`, `SubmersionAtProp`, `IsSubmersionAt`, `IsSubmersionAtOfComplement.mk_of_charts`, `LocalPresentationAt`, `IsLocalSourceTargetProperty`, `TauCeti.IsSliceChart`, `FredholmPackage.normalFormMap`, `HasStrictFDerivAt.contDiffAt_toOpenPartialHomeomorph_symm`, `PartialDiffeomorph.restrOpen`. No continuous generalized-inverse predicate, subimmersion, Banach submersion theorem or Banach constant rank theorem at either pin.
- Cross-roadmap citations resolved on main: 8 (LieGroupoidsPoisson G0.1 and G5.2, AbelianSchemesAndArithmeticModuliPartII B2.10, HeegaardFloer F0.0, DeRhamCohomologyAndDuality §5.3, AlgebraicTopology §8.13, TangentialBordism, AdicSpacesPartV §6.1). No open roadmap pull request changes this roadmap, drops an id it cites, or cites it.
- Dependency check: `depcheck: 51 roadmaps, 205 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only (79). Elaborated types of all 103 declarations compared with the README: the definitions that do not carry completeness or the manifold instances (`lyapunovSchmidtMap`, `NormalFormAt`, `HasNormalFormAt`, `NormalFormAt.restr`, `NormalFormAt.congr`, `SubimmersionAtProp`, `IsSubimmersionAt`, the centred chart for `[IsManifold I n M]`) do not need them; no theorem lost a hypothesis. One-tactic probe on every sorried theorem: two close (C01), 77 do not.
- Headline theorems (normal form theorem, submersion, immersion with complement, constant rank, Kuranishi description with Fredholm reduction, relative normal form, transverse preimages): all stated in `Suggested.lean`; none is named as not statable.
- Overlap check: read HolderMapsBetweenManifolds (the one roadmap of the closest lists; nothing shared), and LieGroupoidsPoisson, AbelianSchemesAndArithmeticModuliPartII, AdicSpacesPartV; shared objects: Banach split-regular-level theorem, owner LieGroupoidsPoisson G5.2 (5.1 is a kept variant with its difference stated); finite-dimensional constant rank and submersion comparison, owners LieGroupoidsPoisson G0.1, AbelianSchemesAndArithmeticModuliPartII B2.10 and AdicSpacesPartV §6.1 (4.2 and 4.3 are the Banach statements).

Source independence: 30 passages compared with 2 sources (the 25 locators read and 5 further: the Conventions paragraph on generalized inverses, the routes of 2.3, 4.3 and 5.2, the docstring of `AbstractNormalForm`) (DR, Gl), none shared; largest share DR, 24 of 39 locators; contents compared with DR: independent (DR §2 is uniform regularity of families, Fredholm and elliptic operators, §3 runs Banach, Banach target or domain, Nash–Moser, elliptic, relative; the roadmap's split into Banach spaces and manifolds, the bridge of 2.1, Layer 4 and 5.1 have no section there, and the Dependencies lines of Layers 2–5 force the order). AMR, MO, La, Ch, Ku, MS, Sm were not read.

Research link: the headline is Theorem 3.5 of Diez–Rudolph (Ann. Global Anal. Geom. 2021), whose equivariant form gives Kuranishi structures on moduli spaces; the Fredholm case feeds Smale's Sard theorem (1965) and the Fredholm transversality of the HeegaardFloer roadmap. Rests on the README's scope section and DR §§1, 3.

## Not verifiable

- [AMR] Theorems 2.5.12, 2.5.14, 2.5.15, [MO] Theorem 5.1.8, [La] Chapter II, [Ch] §1.3, [Ku], [MS] Appendix A, [Sm]: not read; DR's Remarks 3.6 and the sentence after Proposition 3.3 cite the same AMR and MO theorem numbers for the same facts.
- [DR] in the published version: read as arXiv version 2 (dated October 2021); whether the journal's numbering and item labels agree was not checked.
- "Operator theory also says *relatively regular*" (Conventions): no source opened.
- The state of the Mathlib pull requests named in the pull request's description: not read.

Automatic checks set aside as false positives: the report that `coreEquiv` chooses its datum. The equivalence is determined by its forward map, `T` restricted to `C` (`coe_coreEquiv_apply` holds by `rfl`); the chosen generalized inverse only supplies a formula for the inverse, and the two inverse laws are stated for every generalized inverse.

## Source issues

- none

## For the human reviewers

- **Scope.** 2.4 and the "Refactor" paragraph of 4.1 set as targets the re-proof of two existing Tau Ceti files (`Analysis/Fredholm/NormalForm.lean`, `Geometry/Manifold/Immersion/Differential.lean`) with statements unchanged. Whether a roadmap plans refactors of library files is yours to decide.
- **Scope.** The pull request's author states in its description that the main source [DR] is their own paper; it is a refereed article and carries 24 of 39 locators.
- **Not tested.** Wording and locators were checked against DR (arXiv version 2) and Glöckner's preprint only; the seven other references were not read.
