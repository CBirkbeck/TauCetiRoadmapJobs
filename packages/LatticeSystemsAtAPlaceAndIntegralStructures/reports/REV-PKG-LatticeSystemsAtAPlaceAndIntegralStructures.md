<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40822#issuecomment-7902378918 -->
Review (codex) of 0b91d7a

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source; no copied expressive passage found; largest share LSABC26, 22 of 22 target locator paragraphs; source file contents compared: dependency-forced order and a separate concrete DVR layer.

**Research link:** Sernau's 2026 rewrite of the Alpöge–Anonymous–Claude development places these local lattices and rays in arithmetic Gaussian and adelic models (LSABC26 Basic.lean module docstring, lines 10–26; GenericFibre.lean, lines 11–24). IntegralStructure.lean, lines 11–26, connects the index to the local error term of the slope inequality.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian formal development and its carried notions here, meeting publication, personal-mathematics and research-fit tests. LSABC26's declarations and the original repository establish that connection. The field is mathematics; the concrete DVR extension meets the pinned library through full lattices, length indices and completion.

1. **F01** (P2) The normalized field calculus is already a dimension module in the supplier roadmap.

   The first assertion of §6.5(a) schedules the same result twice. In `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md`, line 604 asks to prove that M is a dimension module, line 611 supplies a new proof route for its axioms, and line 710 explicitly assigns that proof to §6.5. But `packages/DimensionModulesAndDefinableSubspaces/design/README.md`, §6.1, line 634 already states that the normalized field calculi of K^n are dimension modules. Its Conventions, line 39, specify the same objects, matrix action, operations and value dim_K/n. This is the earlier supplier in the merge order; the available supplier is its board design, not an open pull request.

   Take M as that supplied dimension module and start the new assertion with the saturated-lattice integral structure. Replace the first clause by a citation to DimensionModulesAndDefinableSubspaces §6.1, remove the repeated proof of M's axioms from the route, and remove only the first conjunct at `packages/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean`, line 606. Keep the construction of lat and its eventual index formula. This changes neither the new result nor its generality: for K = 𝔽₂ and d = 2, the supplier's and this package's arity-one values are identically 0, 1/2, 1, and both use dim(A)/2 in every arity. There is no distinct variant to prove here.

**Summary.** Changes are needed because §6.5 assigns this roadmap a dimension-module assertion already stated by its supplier. The mathematical checks found no counterexample, and the Lean file elaborates with only the ten expected `sorry` warnings. There is one P2 finding, one small correction and one format note.

## C01 — The assertions about identical supplier Lean bodies cannot describe the available supplier files.

The formal-statement paragraph in `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md`, lines 35 and 712, and the module docstring in `packages/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean`, lines 37–43, say that supplier definitions are restated with identical bodies, including a body attributed to DimensionModulesAndDefinableSubspacesPartII. Both suppliers are available here as designs, without companion Lean files; the base design already gives the exact-map condition in §7.3, line 726. Say that these predicates encode the cited mathematical definitions, and cite the base §7.3 for exact maps. Do not claim a checked identity with an unavailable Lean body or imply a dependency on the later Part II. The predicates themselves agree with the base design's stated conditions.

## N01 — Give single supplier-section references their section signs.

In the Needs lines and Dependencies paragraphs, references such as `DimensionModulesAndDefinableSubspaces 1.2` would be clearer as `DimensionModulesAndDefinableSubspaces §1.2`. Each item presently repeats the full supplier name, so this is not the ambiguous mixed-list citation defect and does not block.

## Verified sound

All 22 numbered sections, their routes and Checks, all 36 explicit Lean declarations, the metadata, the sole source entry and the empty additions manifest were read. The 15 seeded targets were checked below. There was no previous review and no maintainer note to resolve. No package implementation file was edited. Source-service retrieval preserved the author's source-entry values; its incidental field reordering was restored.

The package keeps arbitrary residue fields, all DVRs including incomplete ones, arbitrary commutative coefficient rings in the abstract theory, nonzero finite-dimensional models of every dimension, and empty arities. No algorithm target, sorry-defined data, `set_option`, machine path, or forbidden import was found. All definitions in the Lean file have bodies; the existential presentations specify actual rays, operations, values and saturated lattices. They are not free predicates standing for unspecified constructions. The companion definitions are used by the headline statements rather than padding an API catalogue. R01 concerns the repeated theorem, not the definitions needed to state the new theorem.

**Elaboration and headlines.** At the pins Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, `lake env lean` on the package's Suggested.lean, from the content checkout, exited 0. Only the ten declaration-uses-sorry warnings appeared. The imported Tau Ceti object files were present; no build was needed. A separate copy with `#check @name` for every one of the 36 declarations also elaborated. No necessary binder disappeared: the nontriviality of V, the full-lattice hypotheses, the uniformizer condition, the scalar towers, the base-change hypothesis, and `NeZero d` are retained where needed. A full lattice supplies finite dimensionality; it was not silently dropped.

The three summary headlines are the module of rays and its growth formula (§§4.1–4.2), the truncated index and the image-condition bound (§§5.2–5.3), and the DVR model, completion comparison and saturated integral structure (§§1.2, 6.4–6.5). The extended formal-statement list also includes limit rays with their universal property (§3.3) and the kernel-condition bound (§5.3). All are represented by the ten theorems listed in the module docstring. The bijection, hom criterion and value formula in `bijOn_completionSubspace` determine compatibility with the two operations by their universal properties; this is not a weakened substitute for the exact comparison. Eventual equality of truncated indices in §6.5, combined with their monotonicity, supplies the asserted finite supremum.

Every admitted theorem was probed with `simp`, `rfl`, `infer_instance` and `assumption`, each required to close its goal. All ten failed to close; the output had precisely one failure at each replaced proof. Inspection of the pinned declarations found no one-library-lemma proof of an entire headline. In particular, the completion lemmas concern individual full lattices, not the ray-to-subspace correspondence. No boundary-case or Check-only admitted theorem was found. R01 remains a supplier duplication even though a one-tactic proof against the pins is unavailable.

**Adversarial computations.** Write B_a = ϖ^a O in rank one, with val B_a = −a. The following entries give actual values, including negative controls; “retain” means no mathematical change. Exponent computations apply equally to residue characteristics 2 and 3 and to k[[x]], including infinite k. In the general-dimension rows the value is divided by d, as required.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| Calculus data, P3–P6, strictness | A=O, t=ϖ, B=ϖ²O; zero ring | image=ϖO, preimage=ϖO; P6 is −1−1=0−2; zero-ring hom contains 1=0, forcing all comparable values equal | axioms pin operations; zero ring cannot satisfy A5 | retain |
| Distance, completeness, least/greatest objects | B_2,B_5; constant versus Cauchy sequences | d=2(−2)−(−2)−(−5)=3=abs(2−5); integer-distance Cauchy sequences eventually have distance 0; B_s values range over all integers | no least/greatest nonempty-arity lattice; completeness is meaningful | retain |
| Boxes and exact maps | diagonal line in K² versus coordinate box; multiplication by ϖ | diagonal contains (1,1) but not (1,0), so a required coordinate inclusion fails; shifted value difference (−a−1)−(−b−1)=b−a | wrong box excluded; shift exact despite moving absolute values | retain |
| §1.1 A1–A5 | d=1, s=−1,0,1; reverse shift; double value; empty arity | val=1,0,−1; inverse convention gives ϖ⁻¹O not contained in O; double value gives −2≠−1; empty arity gives 0=−s·0 | direction and normalization distinguished | retain |
| §1.1 arity-dependent constants and real flows | c_1=0,c_2=1; integer-time real flow | at arity two and s=0, shifted value is 1≠0; shift_(−s) has ind −s·#ι, exactly A5 | all-arity normalization needed; real-flow restriction valid | retain |
| §1.2 DVR calculus | d=1 and 2; diagonal basis (1,1),(0,1) | val(ϖ^aO)=−a; val(O⊕ϖO)=−1/2; O(ϖ,ϖ)+ϖ³O² has elementary exponents 1,3 and value −4 | normalized lengths agree | retain |
| §1.2 counting and nonlocal model | O=ℤ₂; widths 0,1,2,3,4; full ℤ-lattices | subgroup counts in two coordinates are 1,5,15,37,83; in one coordinate width4 gives5; length_ℤ(ℤ/p)=1, so val(pℤ)=−1 | stated counts and ℤ example correct | retain |
| §1.3 balls and absorption | φ=2,s=−1; X=B_2; failed containment in (c) | π^(−1)B_2=B_1, val −1; (e) at s=1 is −1=−2−(−1), at s=3 is 0=−2−(−2); without B_0≤T, sides O and ϖO differ | hypotheses effective | retain |
| §1.4 symmetries | coordinate swap; h=diag(ϖ,1), d=2 | swap fixes O² and val0; h(O²) has val−1/2 rather than0 | exactness alone does not make a symmetry | retain |
| §2.1 windows (a)–(d) | s=2,n=3, φ=4,1,9; nonprimitive diagonal example | output depths2,0,3 and values−2,0,−3; nonprimitive example has window value−2=−4−(−2) | both forms and value agree | retain |
| §2.1 telescoping and composition | B_2,n=3; k=0,m=1,s=n=1 | width-one values−1,−1,0 sum to−2; without s+n≤m, composite B_0 differs from B_1 | bound is essential | retain |
| §2.2 condition count and chain rule | coordinate conditions modϖ and modϖ²; a=ϖ²,e=3; a=0 | total3=1+2; scalar count1=3−min(2,3); zero map count0 | signs and zero map correct | retain |
| §2.2 monotone difference | X=ϖO⊆O=X′, u=1,D=ϖ²O | counts1,2; difference1 lies between0 and valX′−valX=1 | upper bound sharp | retain |
| §3.1 rays and depth shifts | primitive and nonprimitive diagonal; empty arity | primitive ray depthn has val−n and shift unchanged; nonprimitive depth1=B_1 becomes O(1,1)+B_1 after D_(1,0), with values−2 and−1; empty ray rank0 | fixed-point condition distinguishes saturation | retain |
| §3.1 scalar images/solutions | t=ϖ², depths0…4 | image values0,−1,−2,−2,−2; k≥2 gives constant O; l≥2 gives solution balls B_n | the two shift directions agree with image/kernel | retain |
| §3.2 monotone nets | bounded sublattices; unbounded B_j | bounded integer-valued monotone chains stabilize; unbounded valB_j=−j and d(B_j,B_(j+1))=1 | bound prevents nonexistent limit | retain |
| §3.3 limit rays and universal property | scalar image of ϖ²; scalar solutions; t=1 or0 between the two | limits O and B_n; 1 fails both hom conditions for n>4 since 2<n−2; 0 satisfies both at every depth | both directions tested; correct limits | retain |
| §3.3 least ray | X_n=O(ϖ,ϖ)+B_n | X_1=B_1 has value−2; least upper ray has first value−1 and rank1 | limit is not the unmodified sequence | retain |
| §3.4 growth hypotheses | X_n=B_(2n); scalar images of ϖ² | growth−2 versus limit first value−1; scalar image quotient−min(2,m)/m→0=valO | additional increment hypothesis necessary | retain |
| §4.1 module of rays | diagonal line; ranks0 and2; empty arity | line valA_1=−1 and rank1=−1+2; balls rank0=−2+2; top rank2=0+2; empty rank0 | all endpoints and normalization correct | retain |
| §4.1 joins and meets | lines (1,0),(1,ϖ); lines (1,0),(1,ϖ⁵) | depth-one join value−1 versus ray-join value0; second pair's intersection values at depths5,7 are−5,−9 versus ray-meet values−10,−14 | depthwise operations are correctly replaced by limits | retain |
| §4.2 growth of conditions | diagonal ray, rows (1,−1),(1,0), including characteristic2 | conditions0 and m; after division limits0 and1, equal to image dimensions; at m=0 Lean quotient is0, irrelevant to atTop | characteristic and zero-denominator checks pass | retain |
| §4.3 symmetry action | π on a nonempty-arity ray; identity symmetry | shifted depth-zero object B_1 has value−#ι, while ray depth zero must have value0; identity keeps both0 | π is correctly excluded as a symmetry | retain |
| §5.1 integral structure | identity on rays; proposed constant-zero assignment | identity keeps dimension differences1−0=1; constant-zero assignment gives0−0=0≠1 | I2 excludes the wrong assignment | retain |
| §5.2 scalar and matrix indices | t=ϖ²; diag(ϖ,ϖ²); 0 and1 | scalar0,1,2,2,…; diagonal0,2,3,3,…; zero and identity indices0 | nonnegativity and monotonicity hold | retain |
| §5.2 kernel/increment forms | t=ϖ²,n=k=1 | i_2−i_1=2−1=1; val((O∩ϖ^(−2)B_2)+B_1)−valB_1=0−(−1)=1 | same index in both forms | retain |
| §5.2 extended supremum | unbounded nonnegative family n | real supremum's library default0, ENNReal supremum∞ | intended index avoids false finite value | retain |
| §5.3 image bound | t=ϖ²,u=1,n=3,D=B_3; forbidden D=B_3 at n=1 | allowed difference3−1=2=i_3; forbidden difference3−1=2>i_1=1 | deep-ball hypothesis needed | retain |
| §5.3 kernel bound | m=2,n=1,k=1,u=1 | middle2−max(0,1)=1=i_k, upper i_(n+k)=2; n=k=0 gives0≤0≤0 | lower bound sharp; zero depth works | retain |
| §5.4 composites and stacked kernels | a=b=1,n=1 and3; t=(1,0),u=(0,ϖ),S=K² | composite bounds1≤1≤2 and1≤2≤2; kernel u-index1 equals stacked diag(1,ϖ) index1 for n≥1 | both composite bounds and kernel bound correct | retain |
| §6.1 ray of subspace | W=0, whole space, diagonal line; d=2 line | rays B_n, B_0, O(1,1)+B_n; ranks0,2,1; d=2 arity-one line rank1/2 | injectivity and normalization agree | retain |
| §6.1 incomplete base | irrational α∈ℤ_p, rational approximants α_n | A_n/ p^n equals the line generated by (1,α mod p^n); rational slope β would require v_p(β−α)≥n for every n, hence β=α, impossible | incompleteness does not force surjectivity of Ψ | retain |
| §6.2 complete DVR | ray of (1,α) over ℤ_p; scalar ϖ⁻¹ | intersection ℤ_p(1,α), K-span ℚ_p(1,α), reconstructs every A_n; ϖ⁻¹O≠O although ϖ⁻¹K=K | completeness and integral matrix restriction used | retain |
| §6.3 completion | O=ℤ_(2), X=O(1,1)+2³O² | extension/intersection recovers X; both quotient lengths3 and log volumes−3; width4 gives83 lattices on each side | native lattice descent fits comparison | retain |
| §6.4 completed subspaces | zero, whole space, irrational line; d=2 line | Φ ranks0,2,1; inverse lattices recover each sequence; d=2 rank1/2=1/2 | bijection differs from rational Ψ-surjectivity | retain |
| §6.5 normalized field calculus | K=𝔽₂,d=2, arity1 | both supplier and package have dimension spectrum {0,1/2,1}; axioms and objects coincide | duplicate assertion, not false mathematics | R01 |
| §6.5 saturation and finite index | O=ℤ,K=ℚ,R=ℤ₂; diag(2,4), triangular rows(2,2),(0,2) | eventual indices3=length(ℤ₂/2)+length(ℤ₂/4), and2; truncated triangular index2min(1,n) | correct determinant and length normalization | retain |
| §6.5 noninjective O→K and equivariance | O=ℤ[x],x↦0; coordinate swap | tS=0 and both index lattices B_n, difference0; swap sends Λ(Ke₁)=Re₁ to Re₂=Λ(Ke₂) | nonzero image condition and equivariance correct | retain |

Additional finite checks verified the window-value identity on 350 exponent instances (φ=−4,…,9 and s,n=0,…,4), the admissible window compositions on that grid, and the composite inequality on 252 triples (a,b=0,…,5; n=0,…,6). The increment and scalar kernel formulas were checked on the corresponding finite grids. These computations supplement the routes, not replace general proofs. Ramification changes v(p), not v(ϖ)=1: for e=2 the scalar p has i_n=min(2,n), whereas a uniformizer has min(1,n). No step uses finite residue cardinality; for infinite k the interval between B_1 and B_0 in k((x))² has infinitely many intermediate lines, each of value−1.

**Source sample.** All source-code locators below were opened at commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16` through the sources service. These are declaration/file locators, not numbered printed theorems: there is no printed page number to verify. LSABC26 initially cached only its README; Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean were retrieved separately under the existing source key. The table distinguishes source assertions from new derivations rather than treating a model mentioned in a docstring as a proved theorem.

| seeded target | source locator opened | result |
|---|---|---|
| 1.1 | LSABC26 Basic.lean, PlaceModule, twist_add, val_twist; extraction lines 102–114,131–147 | A1–A5 and shift-value formula match; abstract calculus presentation uses the supplier's representation theory. Nonexistence of extrema is a new elementary deduction. |
| 1.2 | Basic.lean module docstring, lines 20–26 | Only the p-adic model is pictured. Package explicitly supplies its general DVR derivation; native full lattices and length index support its route. |
| 1.3 | Basic.lean ball through val_ball_inf_twist, lines 124–196 | Signs, containment hypotheses and all displayed identities agree. |
| 2.1 | Basic.lean layer through layer_layer, lines 202–260; app_layer,289 | Width/depth variables and s+n≤m match; no hypothesis dropped. |
| 2.2 | Basic.lean Sub.conditions through conditions_sub_mem_Icc, lines 53–91 | Source has strict valued modules; extension of the modular equality to a non-strict calculus is correctly derived from P6. |
| 3.3 | Ray.lean tendsto_limitRay, isRay_limitRay, mem_hom_limitRay_iff, lines 101–160; IsRay.limitRay_eq,198 | Enlarging/shrinking assumptions match. Least/greatest ray claim is in the source docstring and follows by identity matrices. |
| 4.1 | GenericFibre.lean rayModule, complete-space instance, genericFibre, lines 48–76,101–133 | Operations, rank, boundedness and completeness agree. |
| 4.2 | GenericFibre.lean tendsto_conditions_div,137–142 | Source limit is image dimension; package's limit-ray rank is that same dimension. |
| 5.1 | IntegralStructure.lean IntegralStructure,45–46; lattice,54; val_lattice,59; isLax_lattice,63; lattice_bot,74 | Rings and scalar maps agree; equal-mass argument supplies the absolute rank normalization. |
| 5.4 | IntegralStructure.lean truncatedIndex_map_le,205–211; truncatedIndex_infKer_le,214–221 | Lower and stacked-kernel bounds match. Upper bound follows from package 5.3(a); ENNReal extension is identified as new. |
| 6.1 | Ray.lean module docstring,12–17; IntegralStructure.lean module docstring,14–20 | Model only, as reported. Saturation, free quotient and Krull intersection supply the stated new result. |
| 6.2 | GenericFibre.lean genericFibre docstring,119–124 | Completion interpretation is asserted but not formalized there. Package's compatible-lift argument uses completeness and the full ray identities. |
| 6.3 | TauCeti/Algebra/Module/Lattice/Completion.lean,45,72,106; IndexBaseChange.lean,64 | Descent and preservation of lengths are native inputs; windows and rays are new consequences. |
| 6.4 | GenericFibre.lean genericFibre docstring,119–124 | Source contains the intended completion interpretation only; proof route through 6.2–6.3 supplies the actual theorem. |
| 6.5 | IntegralStructure.lean module docstring,14–20; truncatedIndex/index docstrings,82–98 | Only the motivating model and scalar index are given. General field/DVR saturation and eventual constancy are new derivations; their preliminary dimension-module claim duplicates the supplier (R01). |

The seven remaining sourced sections were also compared: Basic.lean symmetries/app_twist/app_ball/val_app (§1.4); Ray.lean depthShift, IsRay and its identities (§3.1), exists_tendsto_of_mem_Icc (§3.2), tendsto_val_div_val_limitRay and IsRay growth results (§3.4); GenericFibre.lean rayAction (§4.3); IntegralStructure.lean index and truncatedIndex_add_sub/truncatedIndex_mono (§5.2), and its two condition bounds (§5.3). The directed-preorder extension in 3.2 is justified by its separately resolved monotone-net supplier. The source's real supremum at unbounded families is deliberately replaced by ENNReal; its own index docstring already describes that limitation, so it is not an undisclosed source error.

**Pinned library evidence.** The following declarations were opened at the pins. Paths here are library-relative; numbers locate this reviewed revision. The definitions do not themselves assert more than recorded below.

| library file and line | declarations and content used |
|---|---|
| Mathlib/Algebra/Module/Lattice/Full.lean:39,70,133 | `Submodule.IsFullLattice`, its unit-smul instance and `of_le_of_fg`: finite generation and spanning, not a chosen topology or nonzero ambient space. |
| Mathlib/Algebra/Module/Lattice/Basic.lean:70 | `Submodule.IsLattice`: finite generation and transfer of linear independence; the full-lattice extension adds spanning. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38 | `LinearMap.quotKerEquivRange`, with the range restriction giving the quotient in P6. |
| Mathlib/RingTheory/DiscreteValuationRing/Basic.lean:56 | `IsDiscreteValuationRing`: local PID domain, explicitly not a field. |
| Mathlib/RingTheory/OrderOfVanishing/Noetherian.lean:189 | `Ring.ordFrac_irreducible`: uniformizer has multiplicative order `WithZero.exp 1`, hence additive order1. |
| Mathlib/RingTheory/AdicCompletion/Basic.lean:57 | `IsAdicComplete` includes both Hausdorffness and precompleteness. |
| Mathlib/RingTheory/Filtration.lean:424 | `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`: Noetherian local ring, finite module, proper ideal. All apply to the quotient in 6.1. |
| Mathlib/LinearAlgebra/FreeModule/PID.lean:349 | `Module.free_of_finite_type_torsion_free`, for a finite spanning family and torsion-free module over a PID. |
| Mathlib/RingTheory/IsTensorProduct.lean:324; RingTheory/Flat/Basic.lean:114 | `IsBaseChange` is the tensor universal property, not merely a linear map; `Module.Flat` supplies tensor injectivity. |
| Mathlib/RingTheory/Noetherian/Basic.lean:379 | `Submodule.FG.of_le`, with the Noetherian hypothesis required by the relative-preimage definition. |
| Mathlib/Data/Matrix/ColumnRowPartitioned.lean:35 | `Matrix.fromRows` stacks rows using the sum type; the chain-rule order is consistent. |
| Mathlib/LinearAlgebra/Pi.lean:95; LinearAlgebra/StdBasis.lean:119 | `LinearMap.compLeft` acts coordinatewise; `Pi.basisFun` gives the standard basis defining R^d. |
| Mathlib/Topology/Constructions.lean:794,834 | `continuous_pi`, `tendsto_pi_nhds`, used depthwise. |
| Mathlib/Topology/Separation/Hausdorff.lean:179; Topology/Neighborhoods.lean:357 | `tendsto_nhds_unique`, `IsClosed.mem_of_tendsto`: proper filters are required and present for the directed nets. |
| Mathlib/Order/Filter/AtTopBot/Prod.lean:53; Analysis/Asymptotics/SpecificAsymptotics.lean:191 | `Filter.tendsto_atTop_diagonal`, `Filter.Tendsto.cesaro`; the depth-diagonal and increment argument fit exactly. |
| Mathlib/Topology/Order/MonotoneConvergence.lean:175; Algebra/Order/Archimedean/Real/Basic.lean:183 | `tendsto_atTop_iSup`, `Real.iSup_of_not_bddAbove`; the latter returns 0, explaining the extended index choice. |
| TauCeti/Algebra/Module/Lattice/LengthIndex.lean:81,91,95,117 | `lengthIndex`, `neg_lengthIndex`, `lengthIndex_of_le`, `lengthIndex_map`; infinite lengths are totalized by `toNat`, so finite-length hypotheses matter. |
| TauCeti/Algebra/Module/Lattice/LengthIndex.lean:178,196,263,291 | additivity, monotonicity, determinant and homothety formulas; the Noetherian dimension≤1 hypotheses and nonzero determinants are respected. |
| TauCeti/Algebra/Module/Lattice.lean:680,932,943 | basis-span full lattice, clearing denominators and `exists_maximalIdeal_pow_smul_le`. For6.5 the latter is applied inside F·tS, where tΛ(S) is full. |
| TauCeti/Algebra/Module/Lattice/Completion.lean:45,72,106 | `comap_span_image_completion`, `span_image_comap_completion`, `isFullLattice_comap_completion`, with a genuine base-change map. |
| TauCeti/Algebra/Module/Lattice/BaseChange.lean:74; IndexBaseChange.lean:64 | `IsBaseChange.isFullLattice_span_image`, `lengthIndex_baseChange`; the residue-length multiplier is1 because the completed maximal ideal is the extended original ideal. |
| TauCeti/Topology/Algebra/ValuativeRel/Completion.lean:104,110,117,124 | maximal-ideal extension, DVR and adic-completeness instances, and the irreducibility equivalence used in 6.3. |

The name `IsComplete` in Mathlib/Topology/UniformSpace/Cauchy.lean, line 35, concerns a subset of a uniform space. It is not a same-object match for this package's sequence-completeness predicate on a calculus. Object searches for lattice systems, fixed-depth-shift rays, the lattice-to-ray construction and integral structures found no pinned implementation of the ten whole headlines. The existing length-index and descent results remain imports, with their declarations named in the package. Every backticked name claimed as this package's declaration resolves in Suggested.lean; the companion's 36 names are accounted for in the README.

**Supplier and ownership audit.** DimensionModulesAndDefinableSubspaces is available as `packages/DimensionModulesAndDefinableSubspaces/design/README.md`; it is not on main or in the supplied open-head index. Its actual sections were read, rather than treating the failed open-roadmap lookup as proof of absence. Its §1.1 is at line 55, §1.2 at101, §1.3 at128, §2.1 at153, §2.4 at229, §3.1 at271, §3.2 at290, §3.4 at328, §4.1 at382, §6.1 at609, and §§7.1–7.4 at681,704,724,751. These respectively supply the calculus axioms; metric/contraction; products; strictness; representation; modular lattice; boxes; images/kernels; relative value and completeness; dimension modules; and lax maps, reductions, exact maps and equal-mass consequences. Each supplies the generality used here. The earlier-board-design status is not a missing mathematical contract.

At open head #7443, `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md`, §1.2 (line 72) gives the sorting-lattice completeness criterion, §2.2 (line 143) the rank pseudometric, exponent-one sorting and comparable-family convergence, and §4.2 (line 329) monotone-net convergence. At #7030, `TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/README.md`, §§3.1–3.3 (lines 270,300,325) supply the real-flow axioms, index and powers; the integer-time check uses precisely these. ContinuousRankLatticesAndFiltrations §1.1 supplies the real-valued-lattice definition. No upward mathematical dependence on DimensionModulesAndDefinableSubspacesPartII is needed; its attribution is C01.

The per-section supplier table follows. “Yes” means the mathematical section was opened in the provider just identified, not that it has already been implemented in Tau Ceti.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | Board design, same section; see provider ledger. |
| 1.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | Board design, same section; see provider ledger. |
| 1.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 1.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.3 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | Board design, same section; see provider ledger. |
| 1.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | Board design, same section; see provider ledger. |
| 1.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.4 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | Board design, same section; see provider ledger. |
| 1.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 2.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | Board design, same section; see provider ledger. |
| 2.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | Board design, same section; see provider ledger. |
| 2.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | Board design, same section; see provider ledger. |
| 2.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 2.2 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 2.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 2.2 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | Board design, same section; see provider ledger. |
| 2.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | Board design, same section; see provider ledger. |
| 2.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 3.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 3.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes | yes | Open head, same section; see provider ledger. |
| 3.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 3.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | Board design, same section; see provider ledger. |
| 3.3 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 3.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 3.4 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §6.1 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | Board design, same section; see provider ledger. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.2 | yes | yes | Open head, same section; see provider ledger. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | Open head, same section; see provider ledger. |
| 4.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 5.1 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | Board design, same section; see provider ledger. |
| 5.1 | DimensionModulesAndDefinableSubspaces §6.1 | yes | yes | Board design, same section; see provider ledger. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | Board design, same section; see provider ledger. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.2 | yes | yes | Board design, same section; see provider ledger. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.4 | yes | yes | Board design, same section; see provider ledger. |
| 5.2 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | Board design, same section; see provider ledger. |
| 5.2 | DimensionModulesAndDefinableSubspaces §6.1 | yes | yes | Board design, same section; see provider ledger. |
| 5.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | Board design, same section; see provider ledger. |
| 5.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | Board design, same section; see provider ledger. |
| 6.2 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 6.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 6.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 6.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 6.5 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | Board design, same section; see provider ledger. |
| 6.5 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | Board design, same section; see provider ledger. |
| 6.5 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | Board design, same section; see provider ledger. |
| 6.5 | DimensionModulesAndDefinableSubspaces §6.1 | yes | yes | Board design, same section; see provider ledger. |
| 6.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Board design, same section; see provider ledger. |
| 1.1 Checks | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | The represented calculus makes the subspace argument literal. |
| 1.1 Checks | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | Relative value and the metric normalization. |
| 1.1 Checks | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | Complete real-flow system, restricted to integer times. |
| 1.1 Checks | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | Index convention, giving the negative sign. |
| 1.1 Checks | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes | yes | Powers and their flow. |
| Conventions | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | Real-valued lattices and the relative-rank convention. |

Both prescribed mechanical checks completed successfully:

```text
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 22 Needs paragraphs were read, including the internal prerequisites, and there is no upward edge, cycle or supplier addition. The substantive layer order is forced: windows use balls and shifts (2.1, line 186); rays use windows (3.1, line 253); the ray calculus uses their limits and growth (4.1, line 352); integral structures use that calculus (5.1, line 424). The DVR comparison uses the concrete lattice model and the ray calculus (6.1, line 525), then completeness and base change (6.4, line 591). This supplies a mathematical reason for the order shared with parts of the source.

The closest open scopes were compared at their supplied heads: #7443 ContinuousRankLatticesAndFiltrationsPartIII, #7030 LatticeSystemsWithRealScalingAndPlaces, #7255 ArithmeticGaussianGeometriesPartII, #7270 ArakelovDegreesOnArithmeticGaussianGeometries and #7271 ArakelovDegreesOnArithmeticGaussianGeometriesPartII. In the corresponding `TauCetiRoadmap/<name>/README.md` files, the latter three scope sections are at lines 666,876,1006. Their closed-system realization defects, global degree inequalities and changes of integral structure do not duplicate this package's construction of rays from an integer shift action and their truncated local index. Their broader uses of words such as lattice, index and integral structure do not identify their underlying carriers.

On main, `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`, scope line 585, concerns arithmetic counting and its log-tangent lattices. `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/README.md`, §4.0b, line 1019, already records the length-index input; this package cites its native realization rather than recreating it. `TauCetiRoadmap/ReductiveGroupsPartII/README.md`, RG2.2.4, line 3076, concerns periodic graded lattice chains, not the fixed-depth-shift rays here. The scope distinction about Kolyvagin divisibility was also verified in `TauCetiRoadmap/EulerSystemsAndKolyvaginSystems/README.md`, lines 3287 and3648, and `TauCetiRoadmap/HeegnerPointEulerSystems/README.md`, line 1363: their finite-depth index is maximal-ideal divisibility of a class, not the lattice image defect here. No second copy of this roadmap on main, conflicting modification, dropped cited section, or colliding supplier addition was found. The only same-object ownership conflict found is R01.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII (owns metric-rank completeness and monotone convergence), LatticeSystemsWithRealScalingAndPlaces (owns the real flow whose integer restriction is checked here), ArithmeticGaussianGeometriesPartII (owns closed-system realization defects), ArakelovDegreesOnArithmeticGaussianGeometries (owns global degrees and their defect calculus), ArakelovDegreesOnArithmeticGaussianGeometriesPartII (owns changes of integral structure), and EffectiveCountsOfNumberFieldsAndClassGroupTorsion (no shared abstract construction). This roadmap owns the integer-shift ray construction and its local truncated index; DimensionModulesAndDefinableSubspaces owns the normalized field calculus and its dimension-module property (R01).

**Downstream statements.** The following three statements were taken from the opening summary and the formal-statement list. Their native signatures in the package, plus the fully elaborated signature probe, provide the statement-writing test; no substitute carrier was required. The actual consumer `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/design/README.md`, opening summary and Conventions, uses precisely the windows, conditions and rays supplied here. Its homogeneous-count theorem requires its own additional homogeneity input; the present growth theorem does not claim that stronger finite-depth equality without it.

Downstream use: the module of rays and dimension as a growth rate, 6 clauses: complete strict calculus and integer action → §1.1 and DimensionModulesAndDefinableSubspaces §§2.1, 4.1, 7.3; ray condition → §3.1; limiting operations and hom condition → §3.3; dimension-module axioms and normalization → §4.1; number of conditions → §2.2; asymptotic equality → §4.2 and `IsLatticeSystemAtPlace.tendsto_condCount_div`.

Downstream use: truncated index bounds for an integral structure, 6 clauses: source dimension module → DimensionModulesAndDefinableSubspaces §6.1; reduction along the coefficient map → §5.1 and supplier §7.2; associated lattices and normalization → §5.1; nonnegative monotone truncated index → §5.2 and `IsIntegralStructure.truncIndex_nonneg_monotone`; image bound with the deep-ball hypothesis → §5.3(a) and `IsIntegralStructure.condCount_sub_le_truncIndex`; kernel bound with both depths → §5.3(b) and `IsIntegralStructure.truncIndex_le_condCount_kernel`.

Downstream use: DVR rays as completed subspaces and saturated integral structures, 7 clauses: nonzero finite-dimensional lattice model → §1.2 and `isLatticeSystemAtPlace_fullLatticeCalculus`; ray of a subspace → §6.1; inverse for a complete DVR → §6.2; descent and length preservation along completion → §6.3 and the native lattice-completion declarations above; bijection with rank and matrix-hom compatibility → §6.4 and `bijOn_completionSubspace`; normalized field dimension module → DimensionModulesAndDefinableSubspaces §6.1 (R01); saturated integral structure and eventual normalized length index → §6.5 and `exists_isIntegralStructure_saturatedLattice`.

**Expression and scope.** The wording comparison covered the source-supported passages in §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1–3.4, 4.1–4.3 and 5.1–5.4, plus the opening overview and the Lean docstrings for windows, the ray-module theorem and integral structures: 20 passages. Shared formulas, hypotheses and conventional names express the mathematics; no copied expressive paragraph, table, figure or exercise list was found. The source's file outline was read in Basic.lean and the four module docstrings. Basic supplies two layers here, Ray supplies one, GenericFibre one, IntegralStructure one, and the concrete DVR comparison is developed separately. The dependencies just recorded force their mathematical order; the package does not adopt an independently reorderable chapter plan.

LSABC26 is a formal-code repository, not a refereed publication. Its cached README identifies the rewrite of the Alpöge–Anonymous–Claude development, and the original development's [repository README](https://github.com/AndrewVSutherland/alpoge-anon-claude) identifies that rewrite. The local lattice, ray and integral-structure objects are carried by this development, as the sampled declaration locators establish. Their field is mathematics; the concrete DVR extension rests directly on the pinned lattice, length and completion theory. No claim of independent verification of the full external formalization is made.

Source independence: 20 passages compared with 1 source; no copied expressive passage found; largest share LSABC26, 22 of 22 target locator paragraphs; source file contents compared: dependency-forced order and a separate concrete DVR layer.

Research link: Sernau's 2026 rewrite of the Alpöge–Anonymous–Claude development places these local lattices and rays in arithmetic Gaussian and adelic models (LSABC26 Basic.lean module docstring, lines 10–26; GenericFibre.lean, lines 11–24). IntegralStructure.lean, lines 11–26, connects the index to the local error term of the slope inequality.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian formal development and its carried notions here, meeting publication, personal-mathematics and research-fit tests. LSABC26's declarations and the original repository establish that connection. The field is mathematics; the concrete DVR extension meets the pinned library through full lattices, length indices and completion.

## Not verifiable

- The claimed identity with supplier Lean bodies cannot be checked: the available DimensionModulesAndDefinableSubspaces and its Part II are designs without those files. Their mathematical definitions were checked; C01 addresses the wording.
- The source does not contain formal proofs of the general DVR statements in §§1.2 and 6.1–6.5. These are explicitly new derivations in the package. Their routes, native inputs, signatures and test cases were checked; elaboration with `sorry` does not certify their proofs.
- No requested source text remains unread or inaccessible. External source code was read, not downloaded and executed.

Automatic checks set aside as false positives: unresolved-name leads that are the package's own declarations resolve in its Suggested.lean; the supplier absent from the open-roadmap lookup is present as a board design; the library's subset predicate `IsComplete` is not this package's calculus-completeness predicate. None establishes a missing supplier or a duplicate theorem.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0b91d7a32ada3365be1ada6857c46a8aef3f8e1e", "job": "REV-PKG-LatticeSystemsAtAPlaceAndIntegralStructures", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
