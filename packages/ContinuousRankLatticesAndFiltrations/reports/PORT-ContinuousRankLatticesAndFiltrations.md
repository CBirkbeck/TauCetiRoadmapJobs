# PORT-ContinuousRankLatticesAndFiltrations

- Branch: `roadmap/continuous-rank-lattices-and-filtrations`, from main at `1fe07c7`.
- Head commit: `326b1b4` ("ContinuousRankLatticesAndFiltrations: roadmap (README, Suggested.lean, metadata)").
- Folder: `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/` (`README.md`, `Suggested.lean`, `metadata.toml`). Nothing outside the folder changed.

## Checks

- **Build** (`lake build TauCetiRoadmap.ContinuousRankLatticesAndFiltrations.Suggested`): `Build completed successfully (5404 jobs).` It gives 16 warnings, all `declaration uses `sorry``, one per sorried theorem. No other warning and no error.
- **Gate**: `gate ContinuousRankLatticesAndFiltrations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check** (command of the brief, run on the folder's README): `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **`roadmaps resolve`** on the folder's README finds no cross-roadmap citation and no Lean name that resolves nowhere. It was checked against main `ed20c12` and 380 open heads. The four leads in the supplied citations list are this roadmap's own declarations, and `Suggested.lean` declares all four: `IsRealValuedLattice.exists_metricSpace`, `IsContinuousRankLattice.isLUB_inf_image`, `IsContinuousRankLattice.isGLB_sup_image` and `IsFiniteMassSystem.isContinuousRankLattice`.
- **Signatures.** I appended `#check @name` for all 33 named declarations to the file and ran the build once, then removed the lines. Exit 0, 33 infos. A script compared each elaborated type with the supplied signatures: all 33 are identical. Only `existsUnique_measure_Ici_prod_Ici`, which has no implicit binder, prints without the `@`, and its content agrees. Each type was compared with its README statement and matches it, including the hypotheses of 4.1 (bound, nonnegativity, 2-increasing, left-continuity in each variable, uniform tails), the `[Fintype ι]` of 10.3 and the universe `max u v` of 11.2. The file has no `variable` or `include`, so no binder can drop. This port changed nothing in the Lean declarations; only the module docstring changed.
- `additions.json` stays `{"additions": []}`. The README has no gap and no supplier addition.

## Draft pull request body

This roadmap builds the theory of continuous rank lattices. These are lattices with a real rank that is modular, strictly monotone, zero at the bottom and continuous along bounded monotone sequences. The submodule lattice of a module of finite length, the measure algebra of a finite measure and the projection lattice of a von Neumann algebra with a faithful normal tracial state are all of this kind. On these lattices the roadmap develops two theories that neither Mathlib nor Tau Ceti has, each with a general statement. The first is square-integrable filtrations, ℝ-indexed decreasing left-continuous families that generalise the level sets of an L² random variable. They get a joint rank measure on ℝ² from a two-variable survival-function theorem, a complete L² metric in which finite-step filtrations are dense, a sup-convolution whose rank measure is the image under addition, and superadditivity of integrated supermodular degrees. The second is submodule systems over a commutative ring: families of distinguished submodules of every W^ι closed under matrix images and preimages. They come with measured and finite-mass relative sizes, the theorem that each distinguished lattice of a finite-mass system is a continuous rank lattice, congruence quotients, ultraproducts, completions, sub-quotients and the coordinate algebra. The roadmap uses VonNeumannAlgebras (projection lattices, Vigier's theorem, normal traces) and the Tau Ceti measure algebra. It feeds ContinuousRankLatticesAndFiltrationsPartII (the CAT(0) geometry of filtrations) and RealisationOfMatrixRankFunctionals.

## Roadmaps this one depends on that are still pull requests

None. The only roadmap supplier is VonNeumannAlgebras, which is on main (Layer 2, V4.Core, V4.Normality, Layer 5; V5.LatticeFinite as a boundary). MatroidOptimization, CooperativeGames and CopulasAndDependenceBounds are cited for comparison or boundaries only, and all three are on main.

## What moved from the Lean to the README

Nothing in this port. The package's `Suggested.lean` already holds only the headline theorems and the definitions they need. A red-team round of the package had already moved the rank–nullity statement of 10.2 to the README, because it follows from three axioms of 10.1. The port made two changes so that the README and the Lean agree on what is a headline:

- The overview no longer lists rank–nullity among the headline theorems; 10.2 keeps it in full.
- The Conventions sentence and the module docstring now say "Every headline theorem … is stated here", and name rank–nullity among the other targets.

## Supplier replacements and duplication removals

None needed. "Scope and ownership" is unchanged in substance. The checks:

- **Library, by object.** Neither pinned Mathlib nor pinned Tau Ceti has these objects: a real-valued modular rank on a lattice, a two-variable Stieltjes or quadrant-function theorem, ℝ-indexed lattice filtrations, sup-convolution, submodule systems, Sylvester-type relative sizes or a coordinate algebra. I grepped for submodule system, Sylvester rank, rank function, modular rank equations, quadrant and 2-increasing, bivariate measures, and supConv. The only hits are `SupConvergenceClass`, K₀ rank functions and modular bilinear forms, all unrelated.
- **Suppliers confirmed at the pin.** Tau Ceti: `TauCeti.FiniteMeasuredSets` (line 115), `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk` and `mk_le_mk_iff` (lines 286–322 of `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`). `TauCeti.IsSubmodular` (`TauCeti/Order/Lattice/Submodular.lean`, line 56). `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`, line 88: ℕ-valued, strictly monotone, modular, no `BoundedOrder`).
- **Mathlib names confirmed in the files the contracts give.** `Module.length_eq_add_of_exact` and `Submodule.height_strictMono` are in `RingTheory/Length.lean` (the latter under `[IsArtinian R M] [IsNoetherian R M]`). `MeasureTheory.Measure.ext_of_Ici` needs only `[IsFiniteMeasure μ]`. `Metric.complete_of_cauchySeq_tendsto` and `Metric.complete_of_convergent_controlled_sequences` are in `Topology/MetricSpace/Cauchy.lean`. `Matrix.Module.matrixModule` and `smul_apply` are in `LinearAlgebra/Matrix/Module.lean`. Also confirmed: `Subtype.boundedOrder` and `rnDeriv_le_one_of_le`. Two names were added to the Mathlib contract for the new 13.1 text: `Module.End` (`Algebra/Module/LinearMap/End.lean`) and `AlgHom` (`Algebra/Algebra/Hom.lean`).
- **Roadmaps on main and open heads, by object.** I ran `roadmaps grep` over all open heads and main for: submodule system, Sylvester, rank function, survival function, 2-increasing, continuous geometry, modular rank, rank metric, von Neumann regular, sup-convolution, positive valuation, metric lattice, quadrant function, joint rank, and measure algebra. The results:
  - Survival functions in AgeingClassesAndCoherentSystems, StandardDistributions and StochasticOrders are one-dimensional laws. GaussianTailsAndOrthantProbabilities computes Gaussian quadrant probabilities. CopulasAndDependenceBounds (line 443) leaves aside the function-level characterisation, as 4.1 says. None states the two-variable survival-function correspondence.
  - VonNeumannAlgebras Layer 2 owns the finite measure algebra; Forcing and MarcinkiewiczSpaces consume it. The README already records this, and 1.4(b) uses the Tau Ceti carrier.
  - NoncommutativeFlatness's von Neumann regular rings and MatroidOptimization's rank functions are other objects. The only "submodule system" hit, in PadicFamilies, is its open-submodule system, which the README already separates.
- **The 40 sibling checkouts.** Grepping the 37 readable checkouts for the same objects finds nothing. Three listed checkouts are absent on disk (GlobalNumberFields, OneParameterSemigroups, OrthogonalSpinGroups). Their heads were covered by the `roadmaps grep` search above, and their subjects are unrelated.
- **Ownership.** This roadmap is the owner of each object it defines: no roadmap on main, open head or board package states any of them (the package reviews' search, repeated above). No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap.

## Review remarks applied

The accepted review (REV-PKG~2) left four non-blocking remarks; the red-team rounds applied two of them before the port.

- **C01 (applied).** 13.1 now states that every morphism φ : M → N of submodule systems induces an R-algebra homomorphism E(M) → E(N), with graph(f_φ) = φ(graph f), compatible with images. Its route is added and its *Needs* is now 9.1–9.3. A Check on the zero morphism of a field system (K → 0) shows the map need not be injective. 13.2(d) keeps what rank preservation adds, ρ-preservation and injectivity, with a shorter route through that compatibility. Layer 13's Dependencies now read 13.1 uses 9.1–9.3. The source locator is extended to the algebra homomorphism at the end of KillScalar.lean.
- **C02 (already applied in the package).** "planned for" wording for the roadmaps named in the scope.
- **C03 (applied).** In the 4.1 Check "2-increasing is needed", the text now says "each slice is identically 0 or the indicator of a closed half-line".
- **N01 (already applied in the package).** The Li21 year in `sources.toml`.

## Fixes from the upstream read

- **13.2(a), route.** The old text, "the second projection of graph(f) ∩ (A × W), whose rank equals rank(A)", could be read as rank(f(A)) = rank(A), which is false: take f = 0. It now says that the intersection has rank rank(A) by rank–nullity for the first projection, and that its second projection f(A) has rank ≤ rank(A) by rank–nullity for the second.
- **13.2(d), route.** This is now the computation ρ(f_φ) = rank(φ(f(W))) = ρ(f), plus additivity and 13.2(a). The old route through the graph criterion and the equality of masses is no longer needed. The statement now names the source and target as finite-mass systems.
- **Overview.** It is rewritten as the overview of the house shape, adding no claim. It was cut from about 750 to about 600 words, close to the overviews of comparable roadmaps on main. Rank–nullity is dropped from the headline list (see above). The codirected distributive law, which the Lean file states (`isGLB_sup_image`), is added to headline 1, and "on a lattice L" was restored to its hypothesis.

I re-read the README for vacuity, missing hypotheses and unsourced claims. Beyond these fixes I found no false or vacuous statement; the table below has the computations.

## Adversarial pass (changed statements and the Lean headlines)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 13.1 morphism → algebra hom | Γ = graph f, φ any morphism; zero morphism of the field system of K | p₁φ(Γ) = φ(p₁Γ) = φ(W) = W_N; φ(0 × W) = φ(p₁⁻¹0) = p₁⁻¹φ(0) = 0 × W_N; φ(Γ) ∩ (0 × W_N) = φ(Γ ∩ (0 × W)) = φ(0) = 0. Zero morphism: E = K → E = 0, with 1 ↦ 0 = 1 in the zero ring | φ(Γ) is a graph; algebra map, not injective | new statement and Check |
| 13.1 compatibility with images | A ∈ Sub(1), f ∈ E(M) | f(A) = p₂(Γ ∩ p₁⁻¹A); φ of this is p₂(φΓ ∩ (φA × W_N)) = f_φ(φA) | true | new |
| 13.2(a) route | f = 0, A = W; f = id | graph(0) ∩ (W × W) has rank mass, its image 0 has rank 0 ≤ mass; for id the image has rank mass = mass | old wording "whose rank equals rank(A)" fails on f = 0 under one reading | reworded |
| 13.2(d) | n = 2 field system with dim/2, φ = id; zero morphism (not rank-preserving) | ρ(e₁₁) = 1/2 is kept; ρ(f_φ − g_φ) = ρ(f − g); K → 0 sends ρ(1) = 1 to 0, consistent with the hypothesis being needed | true | route replaced |
| 4.1 Check, 2-increasing | slices at b = 2, b = 0, b = −3 | b = 2: identically 0; b = 0: 1 on (−∞, 0]; b = −3: 1 on (−∞, 1]. Rectangle sum at (−1, 0), (0, 1): 1 − 1 − 1 + 0 = −1 | Check true, wording exact | reworded |
| 4.1 headline (Lean) | G = 1 on {a ≤ 0} (no tail in b); product F₁(a)F₂(b); total mass | sup_a G(a, b) = 1 for all b, so htail₂ fails, as it must (mass at b = +∞); product gives μ₁ ⊗ μ₂; ν(ℝ²) = lim G(−n, −n), so uniqueness holds via π-system and total mass | true, hypotheses needed | none |
| 1.1 modularity (Lean) | pentagon; [0, 1]; ℤ with val(nℤ) = Σ_p 2^(−p)2^(−v_p(n)) | pentagon forces val(a) = val(c); on 2ⁿℤ the limit is Σ_(p≠2) 2^(−p) ≠ 0 = val(0), so (iv) fails | true; (iv) independent | none |
| 1.3(d) (Lean, both laws) | D = ∅; three lines in K²; dual lattice with val(⊤) − val | ∅: b ⊓ ⊥ = ⊥ = LUB ∅; non-directed: ℓ₃ against 0; Lᵒᵈ is continuous rank with val′(⊥ᵒᵈ) = 0, giving the codirected law | true; directedness needed | headline 1 names the codirected law |
| 5.1(b) (Lean) | const_c, const_e; 1_(ℓ₁), 1_(ℓ₂) | I(x, y, r) = ∫(s − t − r)⁺ dν; 2∫_0^∞(u − r)⁺ dr = (u⁺)²; d² = val(⊤)(c − e)²; d² = 1/2 + 1/2 = 1 | true | none |
| 7.1 (Lean) | 1_(ℓ₁) ∗ 1_(ℓ₂); X uniform, Y = −X | const_1, image of (δ_(1,0) + δ_(0,1))/2 under + is δ₁; N₀ = ⊥, (x ∗ y)₀ = ⊤ | true; regularisation needed | none |
| 8.2 (Lean) | deg = val; deg = −val² on K²; deg ≡ 1 | equality; −1/2 > −1 (fails, as deg is not supermodular); deg(⊥) = 1 ≠ 0 excluded | true; both hypotheses needed | none |
| 8.3 (Lean) | z = 1_(ℓ₁), 1_(ℓ₃); x = 1_(ℓ₁), y = 1_(ℓ₂) | 1/2 + 0 = 1/2; 0 + 0 < 1/2 | true | none |
| 10.3 (Lean) | ι empty; field system, ι = 2 | W^∅ = 0, so ⊤ = ⊥, total 0 = 0·mass; total rank 2 = 2·1 | true | none |
| 10.2 rank–nullity (README only) | K², A = K(1,1), t = (1 1), char 2 and char ≠ 2; K[x], t = 0 | 1 = 0 + 1; 1 = 1 + 0; ∞ = 0 + ∞ | true in every measured system | no longer a headline in the overview |
| 11.2 (Lean) | ≼ = inclusion; ≼ total; kernel preorder of a surjection | φ injective; zero system; N ≅ target | consistent with 9.3, 11.1 | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes, on main | yes | "Prove Vigier's monotone convergence theorem with identification of the supremum and SOT limit", the complete projection lattice, "Kaplansky's parallelogram law `p∨q-p ~ q-p∧q`" |
| 1.4(c) | VonNeumannAlgebras V4.Core | yes, on main | yes | "Define normality of a bounded positive functional by preservation of bounded increasing positive nets", `IsNormalFunctional` |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, on main | yes | "own the tracial predicate" |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes, on main | yes | `exists_faithful_tracialState` (in its `Suggested.lean`, line 358); "obtain every trace value in [0,1]" |
| 1.4 (boundary) | VonNeumannAlgebras V5.LatticeFinite | yes, on main | yes | "`P(M) is modular ↔ M is finite`"; not an input |
| Scope (boundary) | VonNeumannAlgebras Layer 2, measure algebra | yes, on main | yes | "For finite measures develop the measure algebra modulo null sets with metric `μ(A△B)`" |
| 8.2 (comparison) | MatroidOptimization 4.2–4.3, CooperativeGames 2.3 | yes, on main | comparison only | unchanged |
| 4.1, Scope (boundary) | CopulasAndDependenceBounds | yes, on main | yes | line 443: the function-level characterisation is not treated there |

## Unresolved

- **Main has moved.** The branch is cut from `1fe07c7` as the brief requires; the resolver saw main at `ed20c12`. Main does not have this folder, and the resolver and depcheck find every citation there.
- **Questions for human reviewers** from the accepted review, unchanged:
  - AAC26, a machine-written and unrefereed Lean development, carries 114 of 117 locators.
  - The licence class of the AAC26 host.
  - The five structures of `Suggested.lean` have the same fields as AAC26's under different names.
- **Roadmaps named in the scope that exist nowhere.** The scope names ArithmeticGaussianGeometriesPartII and EntropyProfilesAndGaussianModels with its Part II as planned owners. They have no package, merge-order entry or text; the wording says "planned under the names", as the review asked.
- No passage in the files read asked for an action outside this job. Nothing suspicious to report.


Pull request: #6941 (roadmap/continuous-rank-lattices-and-filtrations at 326b1b4)
