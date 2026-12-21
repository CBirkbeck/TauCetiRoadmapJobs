<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40822#issuecomment-7903249582 -->
Review (codex) of fac1e11

Verdict: accepted

**Source independence:** 20 README passages compared with 1 source, with additional Lean-definition checks; no copied expressive passage found. Largest share LSABC26, 22 of 22 target locator paragraphs; source file organisation compared with LSABC26: independent mathematical scope, with the layer order forced by the displayed dependencies.

**Research link:** Sernau's 2026 rewrite of the Alpöge–Anonymous–Claude development places these local lattices and rays in arithmetic Gaussian and adelic models (LSABC26 Basic.lean module docstring, lines 10–26; GenericFibre.lean, lines 11–24). IntegralStructure.lean, lines 11–26, connects the index to the local error term of the slope inequality.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian formal development and its carried notions here, meeting publication, personal-mathematics and research-fit tests. LSABC26's declarations and the original repository establish that connection. The field is mathematics; the concrete DVR extension meets the pinned library through full lattices, length indices and completion.

**Summary.** Accepted: the previous ownership finding is repaired, and the independent checks found no blocking defect. The supplier definitions are available and agree with the package; the repaired integral-structure statement preserves its hypotheses and mathematical content. Elaboration passes with only ten `sorry` warnings; there are no small corrections and one nonblocking format note.

## N01 — Single-section supplier references still omit their section signs.

The Needs lines and Dependencies paragraphs of `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md`, for example lines 64 and 616, use `DimensionModulesAndDefinableSubspaces 7.3`. The house form is `DimensionModulesAndDefinableSubspaces §7.3`. Each reference repeats the complete roadmap name and names only one section, so this is not the ambiguous mixed-list defect; both prescribed checks pass.

## Verified sound

Reviewed the package at `fac1e11520a00190f8cb7c6e9b868366ffe19731`: all 22 numbered sections, their routes and Checks, all 36 explicit Lean declarations, metadata, the source manifest and the empty additions manifest. There were no maintainer notes. The previous report's computed adversarial rows were retained for untouched material; the repaired passages and all 15 seeded sections were checked again. No implementation or source-manifest file was changed.

**Previous remarks, checked first.**

| previous remark | status | current evidence |
|---|---|---|
| F01, duplicated dimension-module assertion | repaired | README §6.5, line 602, now takes M as “a dimension module over K (DimensionModulesAndDefinableSubspaces §6.1, Checks)”. Part (a), line 604, now states “L(S) = (lat(S, n))_n = Ψ(F·S) (6.1) is an integral structure of M in P over O.” The repeated proof of M's axioms is gone. `Suggested.lean`, line 606, starts the conclusion with `∃ lat`; the `IsDimensionModule` conjunct is absent. |
| C01, supplier Lean bodies and attribution of exact maps | repaired, with the original availability premise refuted | README line 35 says the definitions are “restated with the bodies its companion Lean file gives them” and that `IsExactMap` states the two conditions of the base supplier's §7.3. The supplier's `packages/DimensionModulesAndDefinableSubspaces/Suggested.lean` exists at `f006b90f9` and at the repair head `524a24a`; those files are identical. All ten named definitions match token for token after removing comments and whitespace. The later Part II is no longer named. |
| N01, section signs | not repaired; remains nonblocking | The bare single-section references remain, including the two references in §6.5's Needs line. The repair's explanation does not change their form, but no supplier edge is missing in the prescribed dependency check. This report retains the matter only as N01. |

For F01, the supplier's current README at `524a24a`, Conventions line 39 and §6.1 line 645, supplies precisely the normalised field calculus and its dimension-module property. Searching the rest of the package found no remaining proof target for this assertion. The statements in §§6.2 and 6.4 instead identify a calculus over O with rays; they are not a second assertion about the supplier's calculus over K. The supplier's §7.3, line 741, specifies preservation of differences of values and commutation with relative preimages, exactly the predicate at `Suggested.lean`, line 198.

**Principles and generality.** The abstract theory keeps arbitrary commutative coefficient rings. The concrete model covers arbitrary DVRs, complete or incomplete, with arbitrary residue fields, and nonzero finite-dimensional V. Finite arities include the empty arity. Nontriviality of V is needed for the normalisation, rather than a restriction to convenient primes. No computational algorithm, sorry-defined data, `set_option`, machine path, supplier gap, forbidden import, upward supply or cyclic supply occurs in the five implementation files. `core = true` agrees with the number-theoretic subject and the repository's filing rule. The package is new to main; no duplicate folder or removed main-roadmap item was found.

**Elaboration and statement coverage.** The pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Running the prescribed `lake env lean` command from the content checkout exits 0, with precisely ten declaration-uses-`sorry` warnings and no other warnings. The imported Tau Ceti object files were already present. A copy with `#check @name` for every one of the 36 declarations also exits 0. No required binder disappears: the strictness/completeness axioms, ball properties, ray hypotheses, least-object hypotheses, full lattices, `Nontrivial V`, base-change map, uniformiser condition, compatible scalar towers and `NeZero d` are present where used.

The initial attempt to elaborate the signature copy from the board directory found no default toolchain; it was rerun successfully from the prescribed content directory. No toolchain or library file was changed.

The README's three summary headlines, expanded by its formal-statement paragraph, are represented as follows. All ten admitted theorems were tested on a copy with closing attempts using `simp`, `rfl`, `infer_instance` and `assumption`; none closes. Reading the native library statements below found no single-library-lemma proof of an entire headline. In particular, descent of an individual full lattice is not the ray-to-subspace correspondence. No padding declaration was found.

| README target | theorem in Suggested.lean | one-tactic result |
|---|---|---|
| §1.2, general DVR model | `isLatticeSystemAtPlace_fullLatticeCalculus` | does not close |
| §3.3(a), existence of limit rays | `CalculusData.IsLatticeSystemAtPlace.exists_isLimitRayOf` | does not close |
| §3.3(b), universal property | `CalculusData.IsLatticeSystemAtPlace.forall_mem_homSet_iff_of_isLimitRayOf` | does not close |
| §4.1, module of rays | `CalculusData.IsLatticeSystemAtPlace.exists_isDimensionModule_rays` | does not close |
| §4.2, dimension as growth | `CalculusData.IsLatticeSystemAtPlace.tendsto_condCount_div` | does not close |
| §5.2, nonnegative increasing index | `CalculusData.IsIntegralStructure.truncIndex_nonneg_monotone` | does not close |
| §5.3(a), image conditions | `CalculusData.IsIntegralStructure.condCount_sub_le_truncIndex` | does not close |
| §5.3(b), kernel conditions | `CalculusData.IsIntegralStructure.truncIndex_le_condCount_kernel` | does not close |
| §6.4, completed subspaces | `bijOn_completionSubspace` | does not close |
| §6.5, saturated integral structure and eventual index | `exists_isIntegralStructure_saturatedLattice` | does not close |

The existence formulations specify the actual carriers and operations. The ray-calculus theorem includes a bijection with the depth-shift-fixed sequences, the depthwise hom relation, both limiting operations and the rank. The completion theorem includes bijectivity, preservation and reflection of hom, the rank formula and the scalar-extension comparison. The universal properties determine its compatibility with operations. The final theorem fixes the underlying lattice at every depth, not merely its value, and asserts eventual equality with the normalised length index. Together with §5.2 this gives the finite supremum asserted in the README. Every package-owned backticked identifier resolves to a declaration in its Lean file, and every explicit Lean declaration is named in the README.

**Adversarial computations.** Below B_a denotes ϖ^a O in rank one, with val B_a = −a. Values for a d-dimensional coefficient space are divided by d. These rows cover all sampled sections, all headline theorems and all changed mathematical assertions. Untouched checks beyond these rows retain the preceding review's explicit computed witnesses.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| Calculus data, modular law and distance | A=O, t=ϖ, B=ϖ²O; B_2,B_5 | image and preimage are ϖO; P6 is −1−1=0−2; distance is −4+2+5=3=abs(2−5) | operations and signs agree | none |
| §1.1, A1–A5 | rank one, s=−1,0,1; reverse shift; double value; empty arity | values 1,0,−1; inverse shift gives ϖ⁻¹O not contained in O; double value gives −2≠−1; empty arity gives 0=−s·0 | direction and unit are fixed | none |
| §1.1, arity normalisation and zero ring | add c_2=1,c_1=0 to val; zero ring | val(o²)=1≠0; over the zero ring strictness identifies every object, so A5 would force 0=−1 | negative controls work | none |
| §1.1, real-flow restriction | shift_(−s), arity two, s=1 | ind changes by −2, equal to −s·#ι; positive shift gives +2 | supplier convention agrees | none |
| §1.2, normalised DVR model | V=K²; X=O(ϖ,ϖ)+ϖ³O² in the rank-one model | val(O⊕ϖO)=−1/2; X has elementary exponents 1,3, so val X=−4=−1−3 | factor 1/d is necessary | none |
| §1.2, finite and infinite residue fields | O=ℤ₂, quotient depths 0…4; O=k[[x]], k infinite | counts in arity two are 1,5,15,37,83; in arity one at depth 4 there are 5; lines over infinite k all have value −1 between values −2 and 0 | length is independent of residue cardinality | none |
| §1.3, balls and the cut-and-shift identity | X=B_2; s=1,3 | at s=1, val(B_0∩ϖ⁻¹X)=−1=−2−(−1); at s=3 it is 0=−2−(−2); ϖ⁻¹B_2=B_1 | signs and both regimes agree | none |
| §1.4, symmetries | coordinate swap; h=diag(ϖ,1) on K² | swap fixes o and value 0; h(o)=ϖO⊕O has value −1/2≠0 | exactness alone does not imply symmetry | none |
| §2.1, windows | s=2,n=3, a=4,1,9; nonprimitive diagonal lattice | depths 2,0,3 and values −2,0,−3; win_(1,2)(X) has value −2=−4−(−2) | both descriptions and value formula agree | none |
| §2.1, telescoping and composition | B_2,n=3; k=0,m=s=n=1 | width-one values −1,−1,0 sum to −2; inadmissible composition gives B_0 versus B_1 | bound s+n≤m excludes the counterexample | none |
| §2.2, condition count and chain rule | coordinate conditions modulo ϖ and ϖ²; scalar ϖ² modulo ϖ³; zero map | total 3=1+2; scalar count 1=3−min(2,3); zero count 0 | modularity and zero case agree | none |
| §2.2, monotone difference | ϖO⊆O, u=1,D=ϖ²O | counts 1 and 2; difference 1 equals val O−val ϖO=1 | upper bound sharp | none |
| §3.1, ray predicate and depth shifts | primitive vector (1,1); vector (ϖ,ϖ); empty arity | primitive ray has val −n; nonprimitive depth-one value −2 becomes −1 after D_(1,0); empty ray rank 0 | wrong nonsaturated sequence is excluded | none |
| §3.2, bounded monotone convergence | lattices in a fixed bounded interval; unbounded B_j | bounded monotone integer values stabilise; for B_j, val=−j and d(B_j,B_(j+1))=1 | bound has mathematical content | none |
| §3.3, limit rays and universal property | images of ϖ² and solutions of ϖ²x∈ϖ^nO | image exponents min(2,n) shift to 0; solution exponents max(n−2,0) shift to n; t=1 fails the original and limiting hom conditions at large n; t=0 satisfies both | both directions checked | none |
| §3.3, least upper ray | X_n=O(ϖ,ϖ)+B_n | X_1 has value −2; the least ray above has first value −1 and rank 1 | taking X unchanged would be wrong | none |
| §3.4, growth and increment hypothesis | X_n=B_(2n); images of ϖ² | first limit has value −1 but original growth −2; image growth −min(2,m)/m→0=val O | extra hypothesis excludes wrong growth | none |
| §4.1, dimension module | rays of 0, a line and K²; d=2 arity-one line | ranks −2+2=0, −1+2=1, 0+2=2; normalised line rank −1/2+1=1/2 | endpoints and normalisation agree | none |
| §4.1, limiting operations | lines (1,0),(1,ϖ); lines (1,0),(1,ϖ⁵) | first depthwise join has value −1, ray join value 0; second depthwise intersection at n=7 has value −9, ray meet value −14 | depthwise operations would fail | none |
| §4.2, growth of conditions | diagonal ray, rows (1,−1),(1,0), also characteristic 2 | counts 0 and m; limits 0 and 1 equal image dimensions; division at m=0 is 0 and does not affect atTop | characteristic and total-division cases agree | none |
| §4.3, symmetry action | shift π on a nonempty ray; identity | π sends depth-zero value 0 to −#ι, hence is not a ray action; identity keeps 0 | symmetry restriction matters | none |
| §5.1, integral structure | identity on rays; constant-zero assignment | identity keeps dimension difference 1−0=1; constant-zero assignment gives 0−0=0≠1 | I2 excludes the wrong assignment | none |
| §5.2, truncated index | scalar ϖ²; diag(ϖ,ϖ²); 0 and 1 | scalar values 0,1,2,2,…; diagonal values 0,2,3,3,…; zero and identity give 0 | nonnegativity and monotonicity agree | none |
| §5.2, kernel and increment formulas | scalar ϖ²,n=k=1 | i_2−i_1=2−1=1; right side val(O)−val(B_1)=0−(−1)=1 | increment agrees | none |
| §5.2, extended supremum | family n | real supremum is the default 0; extended nonnegative supremum is ∞ | index avoids default finite value | none |
| §5.3(a), image bound | t=ϖ²,u=1; n=3,D=B_3; n=1,D=B_3 | allowed difference 3−1=2=i_3; forbidden case 3−1=2>i_1=1 | deep-ball hypothesis is essential | none |
| §5.3(b), kernel bound | scalar valuation 2,n=k=1; n=k=0 | middle 2−max(0,1)=1=i_k≤i_2=2; at zero depths all three terms are 0 | lower bound sharp | none |
| §5.4, composition | scalar valuations a=b=1,n=1 and 3 | 1≤1≤2 and 1≤2≤2 | both inequalities agree | none |
| §6.1, Ψ and incomplete base | 0, whole space, diagonal line; irrational α∈ℤ_p | ranks 0,2,1; Ψ of a rational slope β would require v_p(α−β)≥n for every n, hence α=β, impossible | injectivity does not assert incomplete surjectivity | none |
| §6.2, inverse over a complete DVR | ray of (1,α), α∈ℤ_p; forbidden scalar ϖ⁻¹ | intersection is ℤ_p(1,α), span ℚ_p(1,α), reconstructing A_n; ϖ⁻¹O≠O although ϖ⁻¹K=K | completeness and O-matrix restriction used | none |
| §6.3, completion comparison | O=ℤ_(2), X=O(1,1)+2³O² | extension/intersection gives X; quotient lengths are 3 on both sides, values −3; width-four counts are 83 on both sides | descent and value preservation agree | none |
| §6.4, Φ and scalar-extension comparison | zero, top, diagonal and irrational lines; d=2 | ranks 0,2,1,1; a d=2 arity-one line has rank 1/2=dim/2; rational diagonal extends to the same completed diagonal | all clauses agree | none |
| repaired §6.5, supplied field calculus | K=𝔽₂,d=2, arities 0,1,2 | arity-one values 0,1/2,1; top in arity two 4/2=2; empty arity 0; unnormalised arity-one top 2≠1 | same object as supplier §6.1 | duplication removed |
| repaired §6.5(a), saturated integral structure | S=ℚ(1,1), O=ℤ,R=ℤ₂,d=1; d=2 line | val lat(S,1)=−1, val lat(0,1)=−2, difference 1=dim S; d=2 line gives −1/2=1/2−1 | I1 and I2 follow from actual saturated lattices | none |
| repaired §6.5(b), eventual index | O=ℤ,K=F=ℚ,R=ℤ_(2), t=2,S=ℚ | i_n=0−(−min(1,n))=min(1,n); lengthIndex(R,2R)=1, attained exactly for n≥1 | eventual quantifier is needed | none |
| §6.5(c), determinant and coefficient maps | diag(2,4); rows (2,2),(0,2); x↦0 from ℤ[x] | eventual indices 3 and 2 equal valuations of determinants 8 and 4; x acts as 0, so both relevant lattices are B_n and index is 0 | nonzero image in K is essential | none |
| §6.5(d) and changed exact-map wording | coordinate swap; lattice scaling by ϖ | swap sends Λ(Ke₁)=Re₁ to Re₂=Λ(Ke₂); scaling changes both values by the same −#ι, so their difference is unchanged | equivariance and exact-map predicate agree | none |

Additional finite arithmetic checks gave 350 window-value equalities, 2,450 admissible window-composition equalities and 252 composite-index inequalities, all passing. The finite-quotient counts above were recomputed as Σ_(0≤a,b≤n) 2^min(a,n−b). For ramification index e=2, the scalar p has i_n=min(2,n), whereas a uniformiser has min(1,n); equal-characteristic k[[x]] has the same exponent computations. No use of finite residue cardinality enters the theorems. Nonabelian groups and nonreduced coefficient DVRs are not admitted by the statements; zero source modules and zero matrices are admitted and were checked. A field is excluded by Mathlib's DVR definition, and rank zero for V is excluded exactly where division by its dimension is used.

**Seeded source verification.** The cached texts were read at LSABC26 commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16`. Its locators are source files and declaration names; there are no printed pages or numbered published theorems. The general DVR results are explicitly marked as new derivations, not attributed to a theorem that the source lacks.

| target | locator read, under src/New/Foundations/Place | verification |
|---|---|---|
| 1.1 Lattice systems at a place | Basic.lean, `PlaceModule`, `twist_add`, `val_twist`; LSABC26 lines 102–114,131–147 | Completeness, integer action, base containment and all-arity value normalisation agree. The abstract calculus representation is supplied separately. |
| 1.2 The lattice system of a discrete valuation ring | Basic.lean, module docstring, lines 20–26 | The source describes the p-adic model only. The package correctly identifies its arbitrary-DVR theorem as its own and derives it from the pinned length and full-lattice API. |
| 1.3 Balls | Basic.lean, `ball` through `val_ball_inf_twist`, lines 124–196 | Depth signs, absorption hypotheses and value identity agree. |
| 1.4 Symmetries | Basic.lean, `symmetries`, `app_twist`, `app_ball`, `val_app`, lines 270–295 | Fixing the base and commuting with every shift are both present; symmetry does not silently mean surjectivity. |
| 2.1 Windows | Basic.lean, `layer` through `layer_layer`, lines 202–260; `app_layer`,289 | Formulas and the bound s+n≤m agree, as do laxness and continuity. |
| 2.2 Numbers of conditions | Basic.lean, `Sub.conditions`, `conditions_eq`, `infComap_fromRows`, `conditions_fromRows`, `conditions_sub_mem_Icc`, lines 53–91 | Source setting is a strict valued module. Extending the first equality to a non-strict calculus follows directly from P6, as stated. |
| 3.3 Limit rays | Ray.lean, `tendsto_limitRay`, `isRay_limitRay`, `mem_hom_limitRay_iff`, lines 101–160; `IsRay.limitRay_eq` | Enlarging/shrinking assumptions and both directions of the universal property agree. The least/greatest-ray formulation is correctly distinguished from the formal source theorem. |
| 3.4 Growth rates | Ray.lean, `tendsto_val_div_val_limitRay`, lines 121–139; `IsRay.mapSup_sup_ball`, `IsRay.val_infComap_sup_ball`, `IsRay.tendsto_val_mapSup_div`, `IsRay.tendsto_val_infComap_div`, lines 209–250 | Increment hypothesis and the Cesàro route agree; it is not asserted for arbitrary enlarging sequences. |
| 4.1 The module of rays | GenericFibre.lean, `rayModule`, completeness instance, `genericFibre`, lines 48–76,101–133 | The operations, depthwise hom, rank, boundedness and completeness agree. |
| 4.2 Dimension as a growth rate | GenericFibre.lean, `tendsto_conditions_div`, lines 135–142 | Source limit is the dimension of the image, the rank of the same limit ray used in Lean here. |
| 5.1 Integral structures | IntegralStructure.lean, `IntegralStructure`, `lattice`, `isRay`, `val_lattice`, `isLax_lattice`, `lattice_app`, `lattice_bot`, lines 32–74; image/kernel inclusions,108–116 | Both ring maps, depthwise laxness and preservation of dimension differences agree. |
| 5.2 Truncated index and index | IntegralStructure.lean, `truncatedIndex`, `index`, `HasFiniteIndex`, lines 82–101; kernel/increment/monotonicity declarations,145–168 | Truncated formulas agree. The README expressly replaces the source's real supremum by an extended nonnegative supremum, so it does not inherit the unbounded-family default. |
| 6.2 Complete DVR rays | GenericFibre.lean, docstring of `genericFibre`, lines 119–124 | The source describes the correspondence but supplies no general proof. The complete-DVR lifting and saturation argument is the package's own. |
| 6.3 Comparison along completion | Tau Ceti, Lattice/Completion.lean and Lattice/IndexBaseChange.lean, declarations listed below | Native descent is explicitly cited; the comparison of calculi and rays is derived. Flat local base change has residue-length factor 1 here. |
| 6.5 Saturated integral structures | IntegralStructure.lean, module docstring and docstrings of `truncatedIndex` and `index`, lines 11–26,82–97; supplier §6.1 | The source motivates the rational/p-adic example. The general saturated-lattice theorem is explicitly new; its finite-index route uses commensurability in the image subspace. The duplicate field-calculus assertion is now supplied. |

No locator was marked unverified by the author. All 22 target locator paragraphs refer to the sole recorded work, LSABC26; no missing work needed fetching or a new manifest entry.

**Pinned library evidence.** The following declarations were opened at the pins and compared with their uses. Paths are relative to the respective library repositories. The finite-length condition matters: native `lengthIndex` uses `ENat.toNat`, so infinite lengths become 0; the roadmap applies its length interpretation only to finite quotients. The saturated lattices in §6.5 are full in their common image subspace, where commensurability supplies finiteness.

| file and line | declarations opened | consequence for this review |
|---|---|---|
| Mathlib/Algebra/Module/Lattice/Full.lean:39,70,127,133,140 | `Submodule.IsFullLattice`, its `smul`, `sup`, `of_le_of_fg`, `inf` | Finite generation plus full span; closure hypotheses cover the operations in §1.2. No topology or completeness is part of this definition. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38 | `LinearMap.quotKerEquivRange` | The quotient isomorphism used for P6. |
| Mathlib/RingTheory/OrderOfVanishing/Noetherian.lean:189 | `Ring.ordFrac_irreducible` | Uniformiser normalisation, with value `WithZero.exp 1`. |
| Mathlib/RingTheory/DiscreteValuationRing/Basic.lean:56 | `IsDiscreteValuationRing` | Local PID, not a field. |
| Mathlib/RingTheory/AdicCompletion/Basic.lean:57 | `IsAdicComplete` | Contains both Hausdorffness and precompleteness. |
| Mathlib/RingTheory/Filtration.lean:424 | `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` | Requires Noetherian local base, finite module and proper ideal; all hold in §6.1's quotient. |
| Mathlib/LinearAlgebra/FreeModule/PID.lean:349 | `Module.free_of_finite_type_torsion_free` | Applied to the finite torsion-free quotient of o^ι. |
| Mathlib/RingTheory/IsTensorProduct.lean:324; Mathlib/RingTheory/Flat/Basic.lean:114 | `IsBaseChange`, `Module.Flat` | Concrete scalar extension and flatness, not an arbitrary map labelled a comparison. |
| Mathlib/Data/Matrix/ColumnRowPartitioned.lean:35; Mathlib/LinearAlgebra/Matrix/Defs.lean:115 | `Matrix.fromRows`, `Matrix.map` | Row stacking and entrywise coefficient change agree with the signatures. |
| Mathlib/RingTheory/Noetherian/Basic.lean:379 | `Submodule.FG.of_le` | Relative preimages remain finitely generated. |
| Mathlib/LinearAlgebra/Pi.lean:95; Mathlib/LinearAlgebra/StdBasis.lean:119 | `LinearMap.compLeft`, `Pi.basisFun` | Coordinatewise base change and the specified standard lattice. |
| Mathlib/Topology/Constructions.lean:794,834 | `continuous_pi`, `tendsto_pi_nhds` | Depthwise product topology. |
| Mathlib/Topology/Separation/Hausdorff.lean:179; Mathlib/Topology/Neighborhoods.lean:357 | `tendsto_nhds_unique`, `IsClosed.mem_of_tendsto` | Hausdorffness and nontrivial filters are available for the limits used. |
| Mathlib/Order/Filter/AtTopBot/Prod.lean:53; Mathlib/Analysis/Asymptotics/SpecificAsymptotics.lean:191 | `Filter.tendsto_atTop_diagonal`, `Filter.Tendsto.cesaro` | The diagonal subnet and scalar Cesàro limit in §3.4. |
| Mathlib/Topology/Order/MonotoneConvergence.lean:175; Mathlib/Basic/ENNReal/Basic.lean:104; Mathlib/Algebra/Order/Archimedean/Real/Basic.lean:183 | `tendsto_atTop_iSup`, `ENNReal`, `Real.iSup_of_not_bddAbove` | Extended supremum is correct; the README's real-supremum negative control is correct. |
| Mathlib/Topology/UniformSpace/Cauchy.lean:35 | `IsComplete` | This is completeness of a set in a uniform space, not the package's calculus predicate. |
| TauCeti/Algebra/Module/Lattice/LengthIndex.lean:81,91,95,117,178,196,263,291 | `Submodule.lengthIndex`, `neg_lengthIndex`, `lengthIndex_of_le`, `lengthIndex_map`, `lengthIndex_add_lengthIndex`, `lengthIndex_mono_left`, `lengthIndex_map_right_self_eq_log_ordFrac_det`, `lengthIndex_smul_right_self` | Signs, injectivity, full-lattice hypotheses and nonzero determinant agree. These inputs are cited rather than reproved as targets. |
| TauCeti/Algebra/Module/Lattice.lean:627,680,932,943 | `Submodule.IsFullLattice.pi`, `Module.Basis.isFullLattice_span_range`, `Submodule.IsLattice.exists_ne_zero_forall_smul_mem`, `Submodule.IsFullLattice.exists_maximalIdeal_pow_smul_le` | Product lattices, standard lattice and denominator/commensurability bounds. |
| TauCeti/Algebra/Module/Lattice/Completion.lean:45,72,106 | `Submodule.IsFullLattice.comap_span_image_completion`, `span_image_comap_completion`, `isFullLattice_comap_completion` | Mutually inverse extension and descent under the displayed scalar towers and base-change hypothesis. |
| TauCeti/Algebra/Module/Lattice/BaseChange.lean:74; TauCeti/Algebra/Module/Lattice/IndexBaseChange.lean:64 | `IsBaseChange.isFullLattice_span_image`, `Submodule.lengthIndex_baseChange` | Fullness after extension and the residue-length multiplier; the latter equals 1 for completion. |
| TauCeti/Topology/Algebra/ValuativeRel/Completion.lean:104,110,117,124 | `UniformSpace.Completion.map_maximalIdeal_integer`, `isDiscreteValuationRing_integer`, `isAdicComplete_maximalIdeal_integer`, `irreducible_algebraMap_integer_iff` | Completion preserves the relevant maximal ideal, DVR, completeness and uniformiser. |

**Supplier resolution and order.** The base calculus supplier was read at board repair head `524a24a`; its declaration bodies were also compared with `f006b90f9`. The open suppliers were read through the roadmap service at their supplied heads: ContinuousRankLatticesAndFiltrations (#6941), ContinuousRankLatticesAndFiltrationsPartIII (#7443), and LatticeSystemsWithRealScalingAndPlaces (#7030). The section ledger below records the actual mathematical providers, not unresolved-name search results.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | DimensionModulesAndDefinableSubspaces §1.2 | README:104–114 | yes | pseudometric, zero-distance quotient and continuity |
| §1.1 | DimensionModulesAndDefinableSubspaces §2.1 | README:156–176 | yes | strictness and its lattice interpretation |
| §1.1 | DimensionModulesAndDefinableSubspaces §3.2 | README:293–300 | yes | products and their hom relation |
| §1.1 | DimensionModulesAndDefinableSubspaces §7.1 | README:696–702 | yes | lax maps and compatibility with operations |
| §1.1 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §1.2 | DimensionModulesAndDefinableSubspaces §2.1 | README:156–176 | yes | strictness and its lattice interpretation |
| §1.2 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §1.3 | DimensionModulesAndDefinableSubspaces §1.1 | README:56–89 | yes | calculus data, matrix hom relation and axioms |
| §1.3 | DimensionModulesAndDefinableSubspaces §2.4 | README:232–250 | yes | finite subobject representation in a strict calculus |
| §1.3 | DimensionModulesAndDefinableSubspaces §3.2 | README:293–300 | yes | products and their hom relation |
| §1.3 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §1.4 | DimensionModulesAndDefinableSubspaces §7.1 | README:696–702 | yes | lax maps and compatibility with operations |
| §1.4 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §2.1 | DimensionModulesAndDefinableSubspaces §1.2 | README:104–114 | yes | pseudometric, zero-distance quotient and continuity |
| §2.1 | DimensionModulesAndDefinableSubspaces §3.1 | README:274–279 | yes | modular lattice structure, including empty arity |
| §2.1 | DimensionModulesAndDefinableSubspaces §7.1 | README:696–702 | yes | lax maps and compatibility with operations |
| §2.1 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §2.2 | DimensionModulesAndDefinableSubspaces §1.1 | README:56–89 | yes | calculus data, matrix hom relation and axioms |
| §2.2 | DimensionModulesAndDefinableSubspaces §2.1 | README:156–176 | yes | strictness and its lattice interpretation |
| §2.2 | DimensionModulesAndDefinableSubspaces §2.4 | README:232–250 | yes | finite subobject representation in a strict calculus |
| §2.2 | DimensionModulesAndDefinableSubspaces §3.2 | README:293–300 | yes | products and their hom relation |
| §2.2 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §3.1 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §3.2 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §3.2 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | README:329–334 | yes | bounded directed monotone convergence |
| §3.3 | DimensionModulesAndDefinableSubspaces §1.1 | README:56–89 | yes | calculus data, matrix hom relation and axioms |
| §3.3 | DimensionModulesAndDefinableSubspaces §1.2 | README:104–114 | yes | pseudometric, zero-distance quotient and continuity |
| §3.3 | DimensionModulesAndDefinableSubspaces §2.1 | README:156–176 | yes | strictness and its lattice interpretation |
| §3.3 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §3.4 | DimensionModulesAndDefinableSubspaces §1.2 | README:104–114 | yes | pseudometric, zero-distance quotient and continuity |
| §4.1 | DimensionModulesAndDefinableSubspaces §1.1 | README:56–89 | yes | calculus data, matrix hom relation and axioms |
| §4.1 | DimensionModulesAndDefinableSubspaces §1.2 | README:104–114 | yes | pseudometric, zero-distance quotient and continuity |
| §4.1 | DimensionModulesAndDefinableSubspaces §2.1 | README:156–176 | yes | strictness and its lattice interpretation |
| §4.1 | DimensionModulesAndDefinableSubspaces §3.4 | README:333–340 | yes | least objects, images and relative preimages |
| §4.1 | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | valuation metric and completeness |
| §4.1 | DimensionModulesAndDefinableSubspaces §6.1 | README:620–645 | yes | dimension-module axioms and normalised field example |
| §4.1 | DimensionModulesAndDefinableSubspaces §7.1 | README:696–702 | yes | lax maps and compatibility with operations |
| §4.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.2 | README:72–75 | yes | sorting inequality and convergence of monotone Cauchy sequences imply completeness |
| §4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | README:143–156 | yes | Lipschitz lattice operations and comparison of rank metrics |
| §4.3 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §5.1 | DimensionModulesAndDefinableSubspaces §3.4 | README:333–340 | yes | least objects, images and relative preimages |
| §5.1 | DimensionModulesAndDefinableSubspaces §6.1 | README:620–645 | yes | dimension-module axioms and normalised field example |
| §5.1 | DimensionModulesAndDefinableSubspaces §7.1 | README:696–702 | yes | lax maps and compatibility with operations |
| §5.1 | DimensionModulesAndDefinableSubspaces §7.2 | README:719–723 | yes | coefficient reduction and continuity |
| §5.1 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §5.1 | DimensionModulesAndDefinableSubspaces §7.4 | README:766–770 | yes | equal-mass criterion for exactness |
| §5.2 | DimensionModulesAndDefinableSubspaces §3.4 | README:333–340 | yes | least objects, images and relative preimages |
| §5.2 | DimensionModulesAndDefinableSubspaces §6.1 | README:620–645 | yes | dimension-module axioms and normalised field example |
| §5.3 | DimensionModulesAndDefinableSubspaces §3.2 | README:293–300 | yes | products and their hom relation |
| §5.4 | DimensionModulesAndDefinableSubspaces §3.4 | README:333–340 | yes | least objects, images and relative preimages |
| §6.2 | DimensionModulesAndDefinableSubspaces §1.1 | README:56–89 | yes | calculus data, matrix hom relation and axioms |
| §6.2 | DimensionModulesAndDefinableSubspaces §2.1 | README:156–176 | yes | strictness and its lattice interpretation |
| §6.3 | DimensionModulesAndDefinableSubspaces §1.1 | README:56–89 | yes | calculus data, matrix hom relation and axioms |
| §6.4 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §6.5 | DimensionModulesAndDefinableSubspaces §6.1 | README:620–645 | yes | dimension-module axioms and normalised field example |
| §6.5 | DimensionModulesAndDefinableSubspaces §7.3 | README:739–747 | yes | exact maps: value differences and relative preimages |
| §1.1 comparison Check | LatticeSystemsWithRealScalingAndPlaces §3.1 | README:270–281 | yes | L1–L7 specialise along negative integer time. |
| §1.1 comparison Check | LatticeSystemsWithRealScalingAndPlaces §3.2 | README:300–306 | yes | Balls and relative operations, with the reversed time parameter. |
| §1.1 comparison Check | LatticeSystemsWithRealScalingAndPlaces §3.3 | README:325–330 | yes | Products, powers and their index formula. |
| §1.1 comparison Check | ContinuousRankLatticesAndFiltrations §1.1 | README:42–50 | yes | Valued modular lattices; its completeness refinement is supplied by Part III. |
| Conventions, powers | DimensionModulesAndDefinableSubspaces §1.3 | README:131–133 | yes | Existence of products, combined with §3.2 for their properties. |
| §1.1 zero-ring Check | DimensionModulesAndDefinableSubspaces §2.4 | README:232–250 and its Checks | yes | The point representation collapses a strict calculus over the zero ring. |
| §1.1 real-flow Check | DimensionModulesAndDefinableSubspaces §4.1 | README:389–397 | yes | Completeness agrees with the real-valued-lattice condition. |

Every Needs line and every supplier-contract entry was read, including the two external citations in repaired §6.5. The remaining supplier citations in routes use the same sections in this ledger. All suppliers are earlier than this package in the merge order. The package adds no supplier units. The dependency and section commands give:

```text
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership and overlap.** The current main tree, board package index and available open heads were searched by objects, including full lattices, rays, saturation and truncated indices. The following comparisons distinguish similar names from duplicated constructions:

| other roadmap and version | passage read | owner and boundary |
|---|---|---|
| DimensionModulesAndDefinableSubspaces, board repair head `524a24a` | README §§1.1–1.3, 2.1, 2.4, 3.1–3.4, 4.1, 6.1 and 7.1–7.4 | Owns generic calculi, metric and exact-map notions, and normalised field dimension modules. This package imports those and constructs the ray dimension module. The repaired §6.5 respects that division. |
| ContinuousRankLatticesAndFiltrationsPartIII, #7443 | README §§1.2, 2.2, 4.2 and Scope and ownership | Owns general metric-lattice completeness and bounded monotone convergence. This package applies them to rays and windows. |
| LatticeSystemsWithRealScalingAndPlaces, #7030 | README §§3.1–3.3, 12.1 and Scope and ownership | Owns real-flow lattice systems and constant-speed Hadamard rays. The present package's discrete shifts and depth-shift-fixed sequences are different objects; §1.1 gives the comparison. |
| ArithmeticGaussianGeometriesPartII, #7255 | README Layer 3 and Scope and ownership | Owns saturated realisations in closed systems and their local image defect. Its ambient closed systems and relative-index defect differ from integral structures into the ray module and the index of §5.2. |
| ArakelovDegreesOnArithmeticGaussianGeometries, #7270 | README Scope and ownership and its local-defect discussion | Owns arithmetic Gaussian degrees and the closed-system defects entering them. No second construction of the abstract ray module or its integral-structure index was found. |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII, #7271 | README §3.3 and Scope and ownership | A change of integral structure selects index-zero points in local closed-system spaces. It does not own the lax-map datum of §5.1. |
| EffectiveCountsOfNumberFieldsAndClassGroupTorsion, main | README Scope and ownership, line 585 onward | Owns arithmetic counting estimates and their number-field inputs. Its lattice vocabulary does not introduce this package's calculus or ray construction. |
| RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices, main | README §4.0b, line 1019 onward | Owns the ordinary two-full-lattice length index; the present package uses the pinned `Submodule.lengthIndex`. |
| ReductiveGroupsPartII, main | README RG2.2.4, line 3076 onward | Owns periodic lattice chains for the building of GL(V), rather than a calculus in all finite arities. |
| EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems, main | README lines 3287 and 3648 of the former, line 1363 of the latter | Their truncated indices measure divisibility of Kolyvagin classes, not the defect of a lax map into rays. |

No conflicting head, dropped cited section, second copy on main or competing addition was found. Searches of the pinned libraries found the full-lattice, length-index and completion inputs listed above, rather than a native carrier already implementing the new abstract ray calculus. No identical fully qualified package declaration was found in the suppliers.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, ArakelovDegreesOnArithmeticGaussianGeometries, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces and EffectiveCountsOfNumberFieldsAndClassGroupTorsion; general metric-lattice convergence belongs to ContinuousRankLatticesAndFiltrationsPartIII, real-flow lattice systems to LatticeSystemsWithRealScalingAndPlaces, and closed-system saturated realisations and defects to ArithmeticGaussianGeometriesPartII. The other three scopes introduce no shared construction; this package owns the discrete-place ray module and its lax-map integral structures.

**Downstream use.** The statements selected are the three summary goals, with the local-window and growth interface also compared with `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/design/README.md`. That consumer's additional homogeneity requirement for exact counts is not confused with this package's general asymptotic formula. The elaborated headline copies give the native mathematical statements and retain their needed assumptions; no extra implicit finiteness, residue-characteristic or completeness assumption was required beyond those stated.

Downstream use: ray module and dimension as growth, 6 clauses: complete strict calculus with normalised integer shifts → §1.1 and DimensionModulesAndDefinableSubspaces §§2.1, 4.1, 7.3; ray carrier and shift fixed points → §3.1; limit existence and hom criterion → §3.3; dimension-module structure → §4.1; finite-depth condition count → §2.2; its limiting slope → §4.2 and `CalculusData.IsLatticeSystemAtPlace.tendsto_condCount_div`.

Downstream use: integral structures and index estimates, 6 clauses: source dimension module → DimensionModulesAndDefinableSubspaces §6.1; coefficient reduction and laxness → §5.1 and DimensionModulesAndDefinableSubspaces §7.2; ball-normalised lattice realisation → §5.1; nonnegative monotone truncated index and extended supremum → §5.2; image estimate with a deep-ball bound → §5.3(a); kernel estimate with both depth bounds → §5.3(b). The three index-estimate headlines are present in Lean with these hypotheses.

Downstream use: DVR comparison and saturated integral structure, 7 clauses: arbitrary DVR model with nonzero finite-dimensional coefficient space → §1.2; ray attached to a subspace → §6.1; recovery under completeness → §6.2; completion descent and index comparison → §6.3 and the pinned completion declarations above; completed-subspace bijection with hom and rank compatibility → §6.4 and `bijOn_completionSubspace`; normalised field source dimension module → DimensionModulesAndDefinableSubspaces §6.1; saturated lattice formula and eventual finite length index → §6.5 and `exists_isIntegralStructure_saturatedLattice`.

**Expression, arrangement and scope.** The 15 sampled sections and five further sections (§§3.1, 3.2, 4.3, 5.3 and 5.4) were compared with the relevant source declarations and explanations. The Lean definitions and module explanation were also read. No copied expressive passage, example list, table or figure was found. Shared formulas, standard mathematical terminology and theorem names serve as specifications and locators, not reproduced exposition. No declaration was identified whose name, binder names and complete statement reproduce a non-pinned public formalisation.

LSABC26 supplies all 22 target locator paragraphs. Its source file organisation was compared with the layers: Basic.lean supplies Layers 1 and 2, Ray.lean supplies Layer 3, GenericFibre.lean supplies Layer 4, IntegralStructure.lean supplies Layer 5, and Layer 6 develops the stated DVR extension. This is not a one-to-one reproduction of source sections. The dependency order is forced: windows (§2.1) use balls and symmetries; rays (§3.1) use windows; limit rays (§3.3) use monotone convergence; the ray dimension module (§4.1) uses those limits and their growth; integral structures (§5.1) use that module; the final comparison uses §§6.1–6.3. The roadmap states its own local goals and checks, including the general DVR statements not supplied by that source.

The field is abstract algebra and arithmetic geometry. LSABC26 is an unrefereed formal repository, not a journal publication; its repository introduction explicitly identifies it as a rewrite of the Alpöge–Anonymous–Claude proofs. Its place-module docstrings connect these constructions with arithmetic Gaussian models and the local error term of the slope inequality. The previous review's scope determination under the still-applicable maintainers' decision is retained. The concrete DVR extension rests directly on the pinned full-lattice, length and completion theory, and does not introduce a disconnected subject.

Source independence: 20 README passages compared with 1 source, with additional Lean-definition checks; no copied expressive passage found. Largest share LSABC26, 22 of 22 target locator paragraphs; source file organisation compared with LSABC26: independent mathematical scope, with the layer order forced by the displayed dependencies.

Research link: Sernau's 2026 rewrite of the Alpöge–Anonymous–Claude development places these local lattices and rays in arithmetic Gaussian and adelic models (LSABC26 Basic.lean module docstring, lines 10–26; GenericFibre.lean, lines 11–24). IntegralStructure.lean, lines 11–26, connects the index to the local error term of the slope inequality.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian formal development and its carried notions here, meeting publication, personal-mathematics and research-fit tests. LSABC26's declarations and the original repository establish that connection. The field is mathematics; the concrete DVR extension meets the pinned library through full lattices, length indices and completion.

## Not verifiable

No sampled locator or required supplier text was inaccessible, and no new reference request is needed. The source is Lean code with declaration locators, not a paginated publication; no printed-page claim was inferred from extraction page markers. The source's complete proofs were not rebuilt, and the general DVR targets are original derivations specified by the package rather than theorems attributed to LSABC26. The signature build checks elaboration; truth was assessed separately by the sources, routes and computations above.

The automated near-match search had failed semantic-search responses, so it was not treated as an exhaustive duplication check. The object searches and pinned declaration comparisons recorded above supply the review's evidence instead.

Automatic checks set aside as false positives: unresolved package-owned names are defined in this package's `Suggested.lean`; the base supplier's Lean definitions are present at the checked board head; a same-name `IsComplete` search hit concerns a different native notion and is not the package's complete-calculus predicate. None is used as a finding.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "fac1e11520a00190f8cb7c6e9b868366ffe19731", "job": "REV-PKG-LatticeSystemsAtAPlaceAndIntegralStructures~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
