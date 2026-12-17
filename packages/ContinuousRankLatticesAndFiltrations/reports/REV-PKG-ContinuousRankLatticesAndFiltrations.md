<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37004#issuecomment-7796583366 -->
Review (claude) of e3136de

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources, none shared; largest share AAC26, 47 of 50 locators; contents compared with AAC26: its file tree could not be listed, and against the folders its locators name the layers are independent (five layers draw on one folder, six on another, in an order the dependency lines force).

**Research link:** Layer 10's relative sizes are compared with bivariant Sylvester rank functions (Li, 2021) and Layer 1's rank distance with valuation metrics on lattices (Lochmann, 2010); the statements themselves come from the Alpöge–Anonymous–Claude Lean development (2026, unrefereed). This rests on the README's Sources and References and on the three texts as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The overview says that Tau Ceti's lattices with an integer-valued modular rank are continuous rank lattices; they are real-valued lattices, and need have neither a greatest element nor rank 0 at the bottom

   A reader placing the roadmap from its overview is told that every `TauCeti.RankDegree` lattice can carry the L² filtrations of Layers 3–8, which need ⊤, ⊥ and val(⊥) = 0. The sentence is in the paragraph "Four neighbours place the roadmap" of `packages/ContinuousRankLatticesAndFiltrations/README.md` (line 15): "lattices with an integer-valued modular rank, which are continuous rank lattices".

   At the pin, `TauCeti.RankDegree L 𝕜` (`TauCeti/Order/HarderNarasimhan/Basic.lean`) asks only for `[Lattice L]`, a strictly monotone `rank : L → ℕ` with `rank (a ⊔ b) + rank (a ⊓ b) = rank a + rank b`, and a supermodular degree; there is no `BoundedOrder` and no condition on `rank ⊥`. The chain ℕ with rank(n) = n and degree 0 is such a structure, and the roadmap's own Check "Chains" of 1.1 records that "ℕ with val(n) = n is a real-valued lattice without ⊤". On the two-element chain, rank(n) = n + 1 is admissible and has rank(⊥) = 1 ≠ 0. The Check "Integer ranks" of 1.1 and the scope paragraph (line 1327) say the correct thing: the rank makes L a real-valued lattice.

   Smallest change: in line 15 replace "which are continuous rank lattices" by "which are real-valued lattices" (on ℕ this is true: conditions (i)–(iv) hold, as the Check of 1.1 computes).

**Summary.** The package is mathematically sound in every statement I recomputed, the Lean file elaborates with `sorry` as its only warning, and all fifteen sampled sections are supported by the source at their locators. One sentence of the opening overview is false: it calls Tau Ceti's lattices with an integer-valued rank continuous rank lattices, which the roadmap's own Check in 1.1 contradicts; that is the only finding, and its repair is one word. There are five small corrections and two format notes, none blocking.

## C01 — The file cited for the staircase identity of 2.1 contains the two-chain identity of 2.2, not the staircase

Section 2.1 cites AAC26, SS/MeasuredSystems/DirectedPartialSups.lean. That file's only statement about two chains is the meet formula of 2.2 (AAC26 line 351 of that file, for `Finset`s `s`, `t` and antitone `x`, `y` in a modular lattice with ⊥), which the source proves by induction on `s.card + t.card` in SS/MeasuredSystems/CardDistBoundCondition.lean (lines 48–113); neither file states an identity of the shape `⨆ (u_i ⊓ w_i) = ⨅ (u_(i+1) ⊔ w_i)`. The statement is true (I recomputed the induction and both Checks), so nothing is unsupported; but a reader who opens the locator finds nothing. Say, as 4.1 and 9.4 already do for their own contributions, that the staircase identity and the route through it are this roadmap's, and keep the source locator on 2.2.

## C02 — Three roadmaps that so far exist only as planned targets are described as if their texts existed

"Downstream consumers" says of ContinuousRankLatticesAndFiltrationsPartII "It cites these sections" and of RealisationOfMatrixRankFunctionals "It cites 9.2, 9.4(a), …"; both, and LatticeSystemsWithRealScalingAndPlaces, have a target brief on the board and no README, so there is no citation to check and the sentence will be read as a fact. Write "is planned to use". In "Scope and ownership" the list after "belonging to the later roadmaps of the source family" names an owner for its first two items only; base change along algebraic field extensions, and partition paths and Gaussian models, have none. Say that these two are outside this roadmap and that no roadmap owns them yet.

## C03 — Rank–nullity of 10.2 holds in every measured system, so its finite-mass hypothesis is unused in the form stated in Lean

`IsFiniteMassSystem.rel_map_bot_add_rel_inf_ker` is stated in `[0, ∞]` as `rel(tA, 0) + rel(A ∩ ker t, 0) = rel(A, 0)`. Axiom (iv) with D = 0 gives rel(tA, 0) = rel(A, ker t), axiom (ii) gives rel(A, ker t) = rel(A, A ∩ ker t), and axiom (iii) for 0 ⊆ A ∩ ker t ⊆ A gives the sum; completeness, strictness and finite mass are not used (on K[x] with all subspaces, both sides are ∞ or agree as dimensions). The route of 10.2 already says this. Either state it under `IsMeasuredSystem` (the README then says "in every measured system, with values in [0, ∞]"), or keep it and say in one clause that finite mass is only what makes the ranks real.

## C04 — The lattices Sub(ι) of 10.3 cannot yet be given to the filtration strand in Lean, because nothing turns 1.3(d) into a complete-lattice structure

The Conventions say the filtration strand takes a continuous rank lattice "with its complete-lattice structure, which exists and is unique by 1.3(d)", and the Check "Powers" of 10.3 and the consumers speak of L² filtrations of Sub(ι). Writing `IsSquareIntegrableFiltration` for a map `ℝ → distLattice hM.toIsSubmoduleSystem ι` fails with "failed to synthesize `CompleteLattice ↥(distLattice ⋯ ι)`": the file offers `IsContinuousRankLattice.exists_isLUB` only. No statement changes; add a sentence to 1.3(d) saying that the complete-lattice structure meant is the one whose order, ⊔, ⊓, ⊤ and ⊥ are the given ones, built from the least upper bounds of 1.3(d), so that the port knows the bridge it has to supply.

## C05 — "No Lean name of the companion file is one of its identifiers" is not quite true of field names

The Sources bullet of the Conventions makes this claim about AAC26. The declaration names do differ, but the fields `val_bot` (source: RealValuedLattice.lean, AAC26 line 34), `of_le` and `trans` (SS/MeasuredSystems/SystemsOfSubmodules.lean, lines 74–75) and `strict` (SS/MeasuredSystems/MeasuredSubmoduleSystem.lean, line 32) occur in both. They are the names Mathlib's conventions give, so nothing need change in Lean; write "no declaration name".

## N01 — One line of `Suggested.lean` is over 100 characters

Line 373 (the `fun A : distLattice …` argument of `IsFiniteMassSystem.isContinuousRankLattice`) has 102 characters.

## N02 — 11.2 says the source proves the quotient theorem "for every commutative ring"; in the source the ring lives in the lowest universe

AAC26 states it for `R : Type` with the quotient's module in the universe of W (SS/MeasuredSystems/SurjectiveIff.lean, line 20), while `exists_surjective_isSystemHom` takes `R : Type u` and a module in `Type (max u v)`. The construction of 11.2 (a free module on witnesses) gives this; a clause saying that the universe generality is the roadmap's would keep the attribution exact.

## Questions for the author

- Is the staircase identity of 2.1 stated in a file of AAC26 that I did not open? I read the two files cited in Layer 2 only.
- Section 4.1 says its general statement is the roadmap's own. The statement is the classical correspondence between bivariate distribution functions and finite measures after the reflection (a, b) ↦ (−a, −b); would you add a textbook locator for it? I verified the statement and the route by hand, not against a text.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ContinuousRankLatticesAndFiltrations/Suggested.lean` from the content checkout: exit 0, 17 warnings, all "declaration uses `sorry`", no error. No `set_option`, no `lemma`, no sorry'd data (the one instance has a real proof), no bare `import Mathlib`, no Tau Ceti or roadmap import. The file has no `variable` block: every binder is in its declaration's signature, and I compared each of the 34 declarations with its README statement while reading the file; none has lost a hypothesis.

**One-tactic probe, all 17 sorried theorems.** On a copy of the file each `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | (aesop; done) | sorry`: all 17 still report `sorry`. No declaration restates a definition, mirrors a Check or computes a value. See C03 for the one statement that follows from three axioms.

**Headline theorems (README overview) against the Lean file.** Modularity, the rank metric, its completeness, completeness as a lattice and the two distributive laws (6 declarations); the survival-function theorem and the joint rank measure (2); d² as an integral, the metric, completeness with density (3); convolution with its measures, superadditivity of integrated degrees, the mixed-moment inequality (3); the finite-mass lattices, rank–nullity, congruence quotients (3). All 17 are stated; none is declared not statable. Every backticked name the README gives as its own (34) is declared in the Lean file.

**Library names at the pins.** Every Mathlib declaration the supplier contracts name with a file was opened in that file (the generic carriers `ENNReal`, `Finsupp`, `Matrix` and `Module.End` taken as known) (for example `sup_inf_assoc_of_le` in `Order/ModularLattice.lean`, `Module.length_eq_add_of_exact` and `Submodule.height_strictMono` in `RingTheory/Length.lean`, `MeasureTheory.Measure.ext_of_Ici` in `MeasureTheory/Constructions/BorelSpace/Order.lean`, `MeasureTheory.ext_of_generate_finite` in `MeasureTheory/Measure/Typeclasses/Finite.lean`, `MeasureTheory.Measure.rnDeriv_le_one_of_le` in `MeasureTheory/Measure/Decomposition/RadonNikodym.lean`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul` in `MeasureTheory/Integral/Layercake.lean`, `Metric.complete_of_convergent_controlled_sequences` in `Topology/MetricSpace/Cauchy.lean`, `Submodule.pi` in `LinearAlgebra/Pi.lean`, `LinearMap.pi` and `LinearMap.proj` in `Algebra/Module/Pi.lean`, `le_nhds_lim` in `Topology/Basic.lean`): all present. Tau Ceti: `TauCeti.FiniteMeasuredSets` with `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk`, `mk_le_mk_iff` in `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`; `TauCeti.IsSubmodular` (`f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`, so the Conventions' "−f is submodular" is supermodularity of f) in `TauCeti/Order/Lattice/Submodular.lean`; `TauCeti.RankDegree` in `TauCeti/Order/HarderNarasimhan/Basic.lean` (see R01). No pinned declaration states a target of this roadmap: nothing in Mathlib or Tau Ceti has a real-valued modular rank on a lattice, a quadrant-function theorem on ℝ², or submodule systems.

**Sources: the seeded sample.** Read at their locators (AAC26 files fetched from the repository at the manifest's commit; the manifest is unchanged):

- 1.1: definitions in RealValuedLattice.lean (lines 17–35); modularity and the facts on rel in DirectedPartialSups.lean (lines 20–41). Loc10, Definition 3 (lines 129–134): valuations and positive valuations, as cited.
- 1.3: directed joins with `IsLUB (val '' s) (val b)` (lines 98–124, 170), completeness (164), all joins under `BoundedOrder` (208–215), both distributive laws (294–303), intervals (329–347), all in DirectedPartialSups.lean.
- 1.4: no source; library and VonNeumannAlgebras only (table below).
- 2.2: the identity with its exact hypotheses, DirectedPartialSups.lean line 351 and CardDistBoundCondition.lean lines 105–113.
- 3.3: `comp` for monotone φ with `|φ a| ≤ C (1 + |a|)` (CompStep.lean, lines 59–64); identity, dilation, truncation and discretisation as reparametrisations (AddIdentity.lean, lines 74–98); the ceiling/floor pair of 3.3(b) agrees with lines 40 and 96.
- 4.1: existence for the joint rank measure only (JointRankMeasure.lean, line 20), the coupling of a decreasing family of measures (ComapAlgebraMap.lean, lines 64–100), uniqueness from quadrants (MemLpGtMeasure.lean, line 46): exactly what the README's parenthesis attributes to each file.
- 6.2: `completeSpace` and `dense_finiteRange` (StrictMonoGtStep.lean, lines 38–42), with the Fatou and regularisation steps in TendstoGtAtTop.lean (lines 18, 57, 112).
- 7.2: x ∗ const_c = shift_c(x), monotonicity, additivity of the first moment (AddIdentity.lean, lines 27–30, 137).
- 8.2: the grid homomorphism (FramePre.lean, lines 32–87), the weights argument (DisjointUnion.lean, lines 38–46), the statement for a sublattice with `deg ⊥ = 0` and no ⊤/⊥ hypothesis (IsClosedMembership.lean, line 46).
- 9.1, 9.3: the five closure axioms, morphisms as bounded-lattice homomorphisms commuting with images and preimages, the congruence preorder, actions (SystemsOfSubmodules.lean, lines 17–30, 68–95); the matrix action (MatrixActionAndDirectSum.lean, line 17).
- 11.3: a complete measured system has a surjective rel-preserving morphism onto a strict complete one (Congr.lean, lines 20, 64).
- 12.1: rank-preserving morphisms preserve rel (FiniteMassSubmoduleSystemSub.lean, lines 99–108); actions by them (ComapSubmodule2.lean, line 36).
- 12.2: the product of a family (ProductSubmodules.lean, lines 20–48), the finite-mass product for a finite index type (FiniteMassSubmoduleSystemLaxHom.lean, lines 172–176).
- 12.3: the sub-quotient of a strict complete system for `B ≤ A`, `rel A B ≠ ∞`, with the image and preimage formulas (FiniteMassSubmoduleSystemLaxHom.lean, lines 34–63), the interval case (IccSub.lean).

Also read: Loc10, Lemma 4 (line 140) and Li21, Theorem 3.3 (line 290), as cited. No locator was flagged unverified by the author.

**Adversarial table.**

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 modularity | x ≤ z, u = x ⊔ (y ⊓ z), v = (x ⊔ y) ⊓ z | val(u) = val x + val(y ⊓ z) − val(x ⊓ y) = val(v) | true |
| 1.1 Check, subgroups of ℤ | 2ⁿℤ, 3·2ⁿℤ; val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) | limit gives val(ℤ) = val(3ℤ); on 2ⁿℤ values → Σ_(p≠2) 2^(−p) > 0 = val(0) | true |
| 1.1, summary line 15 | ℕ with rank n; {0,1} with rank n + 1 | no ⊤; rank(⊥) = 1 | false: R01 |
| 1.2(c) | [0,1]: (0.1, 0.6, 0.3, 0.9); K²: a = b′ = ℓ₁, a′ = b = ℓ₂ | 0.3 + 0.2 = 0.2 + 0.3; 0 ≤ 4 | true |
| 1.3(d) | D = ∅; three lines of K² | IsLUB ∅ ⊥ on both sides; ℓ₃ against 0 | true; directedness needed |
| 1.3(e) | [1/4, 1/2] in [0,1] | total rank 1/4; ⊤ ↦ a, ⊥ ↦ b | true |
| 1.4(a),(b),(c) | ℤ; Lebesgue on ℝ; M₂(ℂ) | no val; no ⊤ and unbounded val; values 0, 1/2, 1 | true |
| 2.1 | m = 1; chain u = (0.8, 0.3), w = (0.5, 0.9); pentagon u = (c, a), w = (b, 1) | u₁ ⊓ w₁ both sides; 0.5 = 0.5; a ≠ c | true; modularity needed |
| 2.2 | s = t = ∅; K²: s = {(2,1),(1,2)}, t = {(2,2)} | ⊥ = ⊥; K² ⊓ 0 = 0 = join of two zeros | true |
| 3.3 | φ = id, constant, s + c, ts (t = 0 too), clamp (A = 0 too), floor map; the step 1_(s>0); φ = −s | U_a = [a,∞), ℝ or ∅, [a−c,∞), [a/t,∞), …, [θ + δ⌈(a−θ)/δ⌉, ∞); x_(0+) on (0,1]; ⊤ at every level | true; composition law recomputed |
| 4.1 | G = 0; indicator of {a + b ≤ 0, a ≤ 1, b ≤ 1}; 1 − σ(a) − σ(b); indicator of {a < 0, b < 0} | ν = 0; rectangle sum 1 − 1 − 1 + 0 = −1; G(3,3) ≈ −0.905; left limit 1 against value 0 | true; joint left-continuity follows from separate left-continuity and (b), computed |
| 4.2 | 1_(ℓ₁), 1_(ℓ₂); 1_ℓ twice | (δ_(1,0) + δ_(0,1))/2; (δ_(0,0) + δ_(1,1))/2 | true |
| 5.1(b), 5.3 | constants 0, 1, 2 with val(⊤) = 1; two lines | d² = val(⊤)(c − e)²; 4 = 2 + 2; d² = 1 = rd | true |
| 6.2 | const_(−1/n) → const_0; total rank 0 | d = val(⊤)^(1/2)/n; one filtration | true |
| 7.1 | two lines; ℓ twice; X uniform, Y = −X | const_1; 2·1_ℓ; N₀ = ⊥ but (x ∗ y)₀ = ⊤ | true; regularisation needed |
| 7.2 | x ∗ const_c; val(⊤) = 2, y = const_1 | inner join x_(c′−c); shifts by −1 and −2 give m = 0 and −2 = 2(1 − 2) | true |
| 8.2 | deg = val; deg = −val²; deg ≡ 1; the supermodular step on D ∩ D_k, D_(k−1) | equality; −1/2 ≰ −1; divergent; g(D ∩ D_k) − g(D ∩ D_(k−1)) ≤ w(r_k) | true; both hypotheses needed |
| 8.3 | z = 1_(ℓ₁) and 1_(ℓ₃), x = 1_(ℓ₁), y = 1_(ℓ₂) | 1/2 + 0 = 1/2; 0 + 0 < 1/2 | true |
| 9.1 | ι empty; W = 0; Sub(1) = {0, K}, Sub(2) = {0, K², diagonal} | Sub(∅) = {0}; trivial; column (v₁, v₂) leaves the family | true |
| 9.3 | kernel preorder; A ≼ B, A ≼ C | A ≼ A ∩ C ≼ B ∩ C from the two closure laws | consistent with 11.2 |
| 10.1 derived laws | t = id in (iv); K[x] | monotonicity, triangle, four contractions rederived in [0, ∞]; complete, strict, infinite mass | true |
| 10.2 rank–nullity | char 2, A = K·(1,1), t = (1 1); K[x] | 1 = 0 + 1; holds in [0, ∞] without finite mass | true; C03 |
| 10.3 | ι empty; W of finite length | rank 0 = 0·mass; mass = length | true |
| 11.1 | ψ = inclusion; ψ constant F^ι | K = 0; K = F and the zero system | true |
| 11.2 | inclusion; total preorder | φ injective; W′ = 0 with ⊤ = ⊥ | consistent |
| 11.3 | rel ≡ 0; a strict system | zero system; φ injective; (i)–(iv), strictness and completeness of the quotient rederived | true |
| 11.4, 11.5(a) | [0,1], a_(n,i) = ⊤ iff n ≥ i; the diagonal choice in [0, ∞] | coordinatewise join has val 1, diagonal bound val 0; lim_𝒰 rel(B, A_n) ≤ R − r_(n,0) + 1/k → 0 | true |
| 12.1 | field system → zero system | rank 1 ↦ 0; mass preserved since ⊤ ↦ ⊤ | true |
| 12.2 | K × K | mass 2; diagonal not a product | true |
| 12.3 | K[x], A = K[x]_(≤3), B = K[x]_(≤1); axiom (iv) | mass 4 − 2 = 2; rel(tS + D, D) = rel(S, t⁻¹D ∩ A^ι) | true |
| 12.4 | V = K², ℓ | ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ, ranks 1; telescoping sum = rank(S) | true |
| 13.2(c), 13.3(a) | n = 2 idempotents; W ⊠ W in one coordinate | 2·mass − 2(mass − ρ) = 2ρ; mass = mass² | true |

**Duplication audit.** By object, in the pinned libraries and in the roadmaps on main and at the open heads: real-valued modular ranks on lattices, rank distances, bivariate quadrant functions, ℝ-indexed filtrations with a joint measure, sup-convolution, submodule systems, relative sizes, their quotients, ultraproducts and completions, the coordinate algebra. No roadmap and no pinned declaration states any of them. The measure algebra is Tau Ceti's and VonNeumannAlgebras Layer 2's and is used, not restated; modularity of projection lattices in general is left to VonNeumannAlgebras V5.LatticeFinite; CopulasAndDependenceBounds lists "the function-level characterisation of copulas as grounded d-increasing functions" among what it does not treat, so 4.1 has no second owner. No declaration of the Lean file has the fully qualified name of a declaration in another roadmap. No open pull request changes this roadmap, drops an id it cites or adds the same id to a supplier, and main has no copy of it.

Overlap check: no roadmap is close in vocabulary or in named results; read the scope of VonNeumannAlgebras, CopulasAndDependenceBounds, MatroidOptimization and CooperativeGames; nothing shared.

**Supplier order.** The dependency check prints `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`: no UPWARD or CYCLE line. The only roadmap supplier is VonNeumannAlgebras, on main and earlier in the merge order. `additions.json` is empty and the README has no gap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes | yes | complete projection lattice, Vigier's theorem with identification of the supremum, Kaplansky's law `p∨q-p ~ q-p∧q` |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes | yes | normal positive functionals; it owns the tracial predicate |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes | yes | `exists_faithful_tracialState` for a II₁ factor; every trace value in [0,1] |
| 1.4 (boundary) | VonNeumannAlgebras V5.LatticeFinite | yes | yes | `P(M)` modular iff M finite; not used as an input |
| 8.2 (comparison) | MatroidOptimization 4.2–4.3 | yes | yes | Lovász extension and base polytope; comparison only |
| 8.2 (comparison) | CooperativeGames 2.3 | yes | yes | marginal vectors of convex games; comparison only |
| 4.1, scope (boundary) | CopulasAndDependenceBounds | yes | yes | its scope excludes the function-level description |

**Completeness.** Every layer has its Dependencies; every section its *Needs* line, and I found no use of a section a *Needs* line omits (10.3's use of 3.4 is marked as the Check's). Every Check I evaluated (the great majority, in all thirteen layers; the table has the computed ones) is true, and the negative controls do separate the definitions from the wrong variants they name. The organisation is the roadmap's own: Layers 1, 2, 9, 10 and 11 all draw on one folder of the source and Layers 3–8 on another, in an order the dependency lines force (4 needs 3 and 1; 5 needs 4; 6 needs 5; 7 needs 2, 4, 5; 8 needs 7; 10 needs 9; 11 needs 10; 12 and 13 need 10). No LaTeX delimiters, no machine paths, no pull-request numbers or dates in the README or the Lean file.

**Downstream use.**

- Downstream use: the L² filtrations of a continuous rank lattice form a complete metric space in which finite-step filtrations are dense (taken from "Downstream consumers", the list for Part II), 5 clauses: continuous rank lattice → 1.1 `IsContinuousRankLattice`; its complete-lattice structure → 1.3(d) `exists_isLUB` (the Lean statements take it as an instance; see C04); L² filtration → 3.1 `IsSquareIntegrableFiltration`; the distance → 5.1 `filtrationDist`, 5.3; completeness and density → 6.2, 6.4(a) `completeSpace_and_dense_finite_range`.
- Downstream use: M(z, x) + M(z, y) ≤ M(z, x ∗ y) (same list), 4 clauses: finite-step x, y → 3.2 (finite range); z → 3.1; M as ∫ st dν → 4.2 `IsJointRankMeasure`, 4.3; x ∗ y → 7.1 `supConv`. Stated as `integral_mul_add_integral_mul_le`.
- Downstream use: each Sub(ι) of a finite-mass system is a continuous rank lattice of total rank card(ι)·mass (the overview and the consumers' list), 4 clauses: submodule system → 9.1 `IsSubmoduleSystem`, `distLattice`; relative size → 10.1 `IsFiniteMassSystem`; rank → rel(·, 0) in 10.1; conclusion → 10.3 `IsFiniteMassSystem.isContinuousRankLattice`. Feeding these lattices to the first statement needs the bridge of C04.

**Copyright and reuse.** Thirteen passages of the README and four docstrings were set beside the sources at their locators (the definitions of 1.1, 3.1, 9.1, 10.1; the statements of 1.3, 2.2, 3.3, 8.2, 11.2, 11.3, 12.3; the comparisons with Loc10 Definition 3 and Lemma 4 and Li21 Theorem 3.3). AAC26 is Lean code without prose, so there is no sentence to share; against Loc10 and Li21 no sentence is shared. No table, figure or list is taken over.

Source independence: 13 passages compared with 3 sources, none shared; largest share AAC26, 47 of 50 locators; contents compared with AAC26: its file tree could not be listed, and against the folders its locators name the layers are independent (five layers draw on one folder, six on another, in an order the dependency lines force).

Research link: Layer 10's relative sizes are compared with bivariant Sylvester rank functions (Li, 2021) and Layer 1's rank distance with valuation metrics on lattices (Lochmann, 2010); the statements themselves come from the Alpöge–Anonymous–Claude Lean development (2026, unrefereed). This rests on the README's Sources and References and on the three texts as read.

## Not verifiable

- The truth of 11.2 beyond its Checks and its consistency with 9.3 and 11.3: the route is an outline, as the Conventions say, and I read the source's statement (SurjectiveIff.lean, line 20) but not its proof files line by line.
- The locators of the unsampled sections (1.2, 2.1 apart from C01, 3.1–3.2, 3.4, 4.2–4.4, 5.x, 6.1, 6.3–6.4, 7.1, 8.1, 8.3, 9.2, 9.4, 10.1–10.3 apart from the definitions, 11.1–11.2, 11.4–11.6, 12.4–12.5, 13.x): their mathematics was recomputed, their files were not all opened.
- The table of contents of AAC26 (the repository's file tree): the sources service fetches files, not a listing.
- Ownership against the three planned roadmaps named in the scope: they have target briefs only, no text to compare.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 50 source locators point to AAC26, which the manifest describes as a machine-written, unrefereed Lean development; Li21 and Loc10 are cited as comparisons only. No refereed source is cited for the statements of Layers 2–13.
- Licence: AAC26 was read from a raw GitHub address recorded in `sources.toml` under the class `author-page`; the manifest's note says the repository is Apache-2.0. I did not read the licence file.
- Licence: several definitions of `Suggested.lean` (`IsRealValuedLattice`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `degreeIntegral`, `IsSubmoduleSystem`, `IsMeasuredSystem`) have the same fields, in the same order and form, as AAC26's RealValuedLattice.lean, L2Filtration.lean, JointRankMeasure.lean, SystemsOfSubmodules.lean and MeasuredSubmoduleSystem.lean, under different declaration names.
- Not tested: the file tree of AAC26, the source with the largest share of locators, could not be listed; the arrangement was compared only against the folders the locators name.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e3136de2dc994459dd5667dde38d15822f0fbc69", "job": "REV-PKG-ContinuousRankLatticesAndFiltrations", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
