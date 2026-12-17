<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37004#issuecomment-7798308685 -->
Review (claude) of 6887fa1

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (AAC26, Loc10; Li21 opened at its locators only), none shared; largest share AAC26, 114 of 117 locators; contents compared with AAC26: it has no table of contents, its full file tree could not be listed, and against the folders its locators name the layers are independent.

**Research link:** Layer 10's relative sizes are compared with bivariant Sylvester rank functions (Li, 2021) and Layer 1's rank distance with valuation metrics on lattices (Lochmann, 2010); the statements come from the Alpöge–Anonymous–Claude Lean development (2026, unrefereed). Rests on the README's Conventions and References and on the three texts as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** All eight remarks of the first review are repaired, the passages the repairs changed hold up under recomputation, and I found no false or unsupported statement in the rest of the README or in the Lean file, which elaborates with `sorry` as its only warning. The fifteen sampled sections are supported by the source at their locators. There are three small corrections and one format note, none blocking.

## Repairs of the first review

- **F01 (repaired).** The overview now reads "lattices with an integer-valued modular rank, which are real-valued lattices". On ℕ with rank n there is no ⊤, and on {0 < 1} with rank n + 1 the rank of ⊥ is 1, so "continuous rank" would be false and "real-valued" is true (bounded monotone sequences of naturals are eventually constant). The Check "Integer ranks" of 1.1 and the scope bullet say the same; no other sentence makes the old claim.
- **C01 (repaired).** 2.1 ends "The staircase identity, and the route of 2.2 through it, are this roadmap's; AAC26 proves the meet formula of 2.2 directly, by induction on the sizes of s and t (2.2)."
- **C02 (repaired, in part differently).** "Downstream consumers" now says "is planned to use / state / realise". The scope list names an owner for all four items; the three new names are open target issues with no text yet (C02 below).
- **C03 (repaired).** The Lean statement is `IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` under `IsMeasuredSystem`, and 10.2 says "It holds in every measured system, with values in [0, ∞] … finite mass is only what makes the three terms real".
- **C04 (repaired).** 1.3(d) now describes the complete-lattice structure ("the one whose order, ⊔, ⊓, ⊤ and ⊥ are the given ones …") and says a formalisation builds it from `IsContinuousRankLattice.exists_isLUB`. My probe confirms the bridge is still the port's to write: `IsSquareIntegrableFiltration` on `distLattice … Unit` fails to find `CompleteLattice`, as the text now leads one to expect.
- **C05 (repaired).** Conventions: "no declaration name of the companion file is one of its declaration names (a few field names that Mathlib's conventions dictate coincide)".
- **N01 (repaired).** No line of `Suggested.lean` exceeds 100 characters.
- **N02 (repaired).** 11.2 says the source works "for every commutative ring in the lowest universe … with the module of N in the universe of W" and that the universe generality is the roadmap's. AAC26, SurjectiveIff.lean (line 20 of its extraction) has `R : Type` and `SubmoduleSystem.{u} R` on both sides.

## C01 — The algebra homomorphism of 13.2(d) exists for every morphism of submodule systems, not only for rank-preserving morphisms of finite-mass systems

A reader of 13.2(d) concludes that functoriality of the coordinate algebra E(M) needs a rank, and a consumer working with a plain submodule system (Layer 9) or a measured system of infinite mass has no statement to cite. The source states it for an arbitrary morphism φ : M → N (AAC26, SS/MeasuredSystems/KillScalar.lean, the last theorem of the file, line 150 of its extraction: an R-algebra homomorphism between the two subalgebras, compatible with graphs, images and preimages). The argument needs no rank: if Γ is the graph of f, then the first projection of φ(Γ) is φ(W) = W, and φ(Γ) ∩ (0 × W) = φ(Γ ∩ (0 × W)) = φ(0) = 0 because 0 × W is the preimage of 0 under the first projection; so φ(Γ) is a graph, and the algebra operations are images and preimages under fixed matrices.

Smallest change: state in 13.1 that every morphism M → N of submodule systems induces an R-algebra homomorphism E(M) → E(N), and keep in 13.2(d) what rank preservation adds (injectivity and preservation of ρ). On the zero morphism of a field system (12.1, Checks) the general statement gives the map K → 0, which is an algebra homomorphism and is neither injective nor ρ-preserving, as it should be.

## C02 — Three roadmaps named as owners in "Scope and ownership" exist only as open targets

The sentence "belonging to the later roadmaps of the source family (… ArithmeticGaussianGeometriesPartII for the third, EntropyProfilesAndGaussianModels and EntropyProfilesAndGaussianModelsPartII for the fourth)" reads as if those roadmaps had texts. None of the three is on main, in an open roadmap pull request or a package on the board; each is an open target (I read the three target titles: base change of finite-mass systems is in the first, partition filtrations and Gaussian models in the other two, so the attribution itself is right). Write "planned for", as "Downstream consumers" now does for the other planned roadmaps.

## C03 — In the Check "2-increasing is needed" of 4.1, not every slice is the indicator of a closed half-line

The parenthesis says "each slice is the indicator of a closed half-line (−∞, c]". For b > 1 the slice a ↦ G(a, b) is identically 0 (and likewise in the other variable), which is not such an indicator. The conclusion drawn from it is unaffected: the zero function is left-continuous, so (c) holds, and the rectangle sum 1 − 1 − 1 + 0 = −1 at (−1, 0), (0, 1) is as stated. Write "each slice is identically 0 or the indicator of a closed half-line (−∞, c]".

## N01 — The manifest gives Li21 the year 2019 and the README's reference list 2021

`sources.toml` records `year = 2019` (the arXiv year) with the 2021 journal venue; the References cite the 2021 volume. One of the two, or a word in `version_note`, would remove the mismatch.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ContinuousRankLatticesAndFiltrations/Suggested.lean` from the content checkout: exit 0, 17 warnings, all "declaration uses `sorry`". No `set_option`, no `lemma`, no sorry'd data (the one instance, `BoundedOrder` on `distLattice`, has a real proof), no bare `import Mathlib`, no Tau Ceti or roadmap import, no `variable` block. `#check @name` for the 33 named declarations on a copy of the file: each elaborated type agrees with its README statement; in particular the rank–nullity statement has `IsMeasuredSystem D rel → ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A}, A ∈ D ι → rel κ (map (matrixAct t) A) ⊥ + rel ι (A ⊓ ker (matrixAct t)) ⊥ = rel ι A ⊥`.

**One-tactic probe, all 17 sorried theorems.** Each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | (aesop; done) | (intros; constructor <;> simp_all; done) | sorry`: all 17 still report `sorry`. Nothing restates a definition or mirrors a Check. Rank–nullity follows from three axioms and a rewriting (C03 of the first review); it is one of the README's headline clauses and is not closed by one tactic.

**Headline theorems (overview) against the Lean file.** Modularity, the rank metric and its completeness, completeness as a lattice, the two distributive laws (6); the survival-function theorem and the joint rank measure (2); d² as an integral, the metric, completeness with density (3); convolution with its measures, superadditivity of integrated degrees, the mixed-moment inequality (3); finite-mass lattices, rank–nullity, congruence quotients (3). All 17 are stated; none is declared not statable. All 34 backticked names the README gives as its own are declared.

**Library names at the pins.** Opened in the files the supplier contracts name: every Mathlib declaration listed there with a file (all found; `IsGLB` is generated from `IsLUB` by `to_dual` in `Order/Bounds/Defs.lean`; `MeasureTheory.Measure.ext_of_Ici` needs `IsFiniteMeasure μ` only, as 4.1 uses it; `Submodule.height_strictMono` is stated for `Order.height` under Artinian and Noetherian hypotheses, which is the finite-length case of 1.4(a)). Tau Ceti: `TauCeti.FiniteMeasuredSets` with `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk`, `mk_le_mk_iff` in `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`; `TauCeti.IsSubmodular` in `TauCeti/Order/Lattice/Submodular.lean`; `TauCeti.RankDegree` in `TauCeti/Order/HarderNarasimhan/Basic.lean` (`[Lattice L]`, `rank : L → ℕ`, `rank_strictMono`, `rank_sup_add_rank_inf`, a supermodular degree; no `BoundedOrder`, no condition on `rank ⊥`). Neither library has a real-valued modular rank on a lattice, a two-variable Stieltjes or quadrant-function theorem, or submodule systems (searched by object: modular rank, 2-increasing, quadrant, submodule system).

**Sources: the seeded sample.** Every file the README cites (114 file locators) is present at the manifest's commit. Read at the locators:

- 1.1: the class with `val`, modularity, strict monotonicity and the two sequential conditions, `rel`, `rankDistance`, and the complete rank lattice with `val ⊥ = 0` (AAC26, RealValuedLattice.lean, lines 17–35 of its extraction). Loc10, Definition 3 (line 129): valuations and positive valuations, as cited.
- 1.3: modularity, completeness for rd, directed joins under a bound on val, all joins in the bounded case, intervals (DirectedPartialSups.lean, lines 20, 164, 170, 208, 329–348).
- 2.2: the meet formula for two antitone maps on linear orders into a modular lattice with ⊥, for finite sets s, t (DirectedPartialSups.lean, line 351; the induction in CardDistBoundCondition.lean, lines 55–105).
- 7.2: x ∗ const_c = shift_c(x), compatibility with shifts, additivity of the first moment, and "x ≤ y with m(y) ≤ m(x) gives x = y" (AddIdentity.lean, lines 30, 43, 124, 137).
- 9.1, 9.3: the five closure axioms (SystemsOfSubmodules.lean, lines 22–26), morphisms (68–71), the congruence preorder with its six laws (72–80) and actions (92–95); they agree with `IsSubmoduleSystem`, `IsSystemHom`, `IsCongruencePreorder`.
- 12.1: rank-preserving morphisms and their preservation of rel (FiniteMassSubmoduleSystemSub.lean, lines 99–108); actions whose automorphisms preserve rank (FiniteMassSystems/ComapSubmodule2.lean, lines 36–40).
- 1.4: no source; library and VonNeumannAlgebras (table below).
- 4.4: ν of two reparametrised filtrations as an image measure, ν_(x,x) as the diagonal image of μ_x, and the dilation case with two independent factors (MixedMoment.lean, lines 36–41). The README's dilation bullets are special cases.
- 8.3: for every L² filtration z and x, y of finite range, M(z, x) + M(z, y) ≤ M(z, x ∗ y) (MixedMoment.lean, line 44); M(z, x) as the integrated degree of S ↦ M(1_S, x) (DegIdentityTopIdentityGt.lean, line 146).
- 9.4: the inductively generated family with its six constructors (SystemsOfSubmodules.lean, lines 84–90); the normal form `(pi U ⊓ comap k ⊥).map p` with each U_j in 𝒰 or ⊤ (SizeBound.lean, line 21).
- 10.2: rank(⊤) = card·mass, finiteness, modularity, strict monotonicity, and rank–nullity in the form "rel(A′, 0) = rel(A, K) gives rank A = rank A′ + rank(A ∩ K)" (LatticeSystemsAndDegrees/Length.lean, lines 22–47 and 82); the four contractions, rel of products as a sum, rel of powers as card times rel (OverValuationCondition.lean, lines 22–28, 56–59).
- 12.4: the structure of a lax morphism with rank, top, image, preimage and direct-sum fields, and the lax morphism into the graded system (FiniteMassSubmoduleSystemLaxHom.lean, lines 135–157); the morphism from the product of the sub-quotients to the graded system, compatible with the lax map (MU/QuotientAndGradedSystems/SubBot.lean, lines 63–67, 98–99).
- 13.1: the subalgebra of endomorphisms with distinguished graph, the idempotent of a complementary pair and its uniqueness (KillScalar.lean, lines 21–39, 91, 105).
- 13.2: ρ, its subadditivity, both product bounds and ρ(f) = 0 ⇔ f = 0 (FinrankLeMinpoly.lean, lines 28–37); the graph criterion and rd(graph f, graph g) = 2ρ(f − g), completeness (ExistsLimSig.lean, lines 111, 134, 156). See C01 for (d).

Also read: MeasuredSubmoduleSystem.lean (the four axioms, completeness with the bound `≠ ∞`, strictness, finite mass: they agree with `IsMeasuredSystem` and `IsFiniteMassSystem`), SurjectiveIff.lean (11.2), Loc10 Lemma 4 and Li21 Definition 3.1 and Theorem 3.3 at their places. No locator was flagged unverified by the author.

**Adversarial table.**

| statement | instances tried | values computed | result |
|---|---|---|---|
| overview, RankDegree sentence | ℕ, rank n; {0 < 1}, rank n + 1 | no ⊤; rank ⊥ = 1, 2 + 1 = 1 + 2 | real-valued, not continuous rank: sentence true as repaired |
| 1.1 modularity | x ≤ z, u = x ⊔ (y ⊓ z), v = (x ⊔ y) ⊓ z | val u = val x + val(y ⊓ z) − val(x ⊓ y) = val v | true |
| 1.1 Check, subgroups of ℤ | val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) on 2ⁿℤ | limit Σ_(p≠2) 2^(−p) > 0 = val(0) | (iv) fails, (i)–(iii) hold |
| 1.2(c) | [0,1]: (0.1, 0.6, 0.3, 0.9); K²: a = b′ = ℓ₁, a′ = b = ℓ₂ | 0.3 + 0.2 = 0.2 + 0.3; 0 ≤ 4 | true, sharp |
| 1.3(d) and its Lean forms | D = ∅; three lines of K² | s = ⊥, image ∅, IsLUB ∅ ⊥; ℓ₃ against 0 | true; directedness needed |
| 1.3(d), new sentences | S = ∅ in [0, 1] | join ⊥; meet = LUB of all of L = ⊤ | consistent |
| 1.3(e) | [1/4, 1/2] in [0, 1] | total rank 1/4; ⊤ ↦ 1/2, ⊥ ↦ 1/4 | true |
| 1.4(a),(b),(c) | ℤ; Lebesgue on ℝ; M₂(ℂ); ℓ∞ on two points | no val; no ⊤, val unbounded; 0, 1/2, 1; half the cardinality | true |
| 2.1 | m = 1; u = (0.8, 0.3), w = (0.5, 0.9); pentagon u = (c, a), w = (b, 1) | u₁ ⊓ w₁ both sides; 0.5 = 0.5; a ≠ c | true; induction step recomputed with the modular law twice |
| 2.2 | K²: s = {(2,1),(1,2)}, t = {(2,2)}; s = ∅ | K² ⊓ 0 = 0 = join of two zeros; ⊥ = ⊥ | true |
| 3.3 | constant, s + c, ts (t = 0), clamp, floor map, the step 1_(s>0), φ = −s | U_a = ℝ or ∅; [a − c, ∞); [a/t, ∞); [θ + δ⌈(a − θ)/δ⌉, ∞); x_(0+) on (0, 1]; ⊤ everywhere | true; monotonicity needed |
| 4.1 | indicator of {a + b ≤ 0, a ≤ 1, b ≤ 1}; 1 − σ(a) − σ(b); indicator of {a < 0, b < 0} | rectangle sum −1; G(3, 3) ≈ −0.905; left limit 1 against 0 | true; joint left-continuity follows from (b) and (c): increments in a decrease in b |
| 4.2, 4.3(c) | 1_(ℓ₁), 1_(ℓ₂); 1_ℓ twice | (δ_(1,0) + δ_(0,1))/2; (δ_(0,0) + δ_(1,1))/2; ν([1, ∞) × (−∞, 1)) = 1/2 = rel(ℓ₁, ℓ₂) | true |
| 4.4 | x = 1_ℓ, φ = 2s, ψ = id; shift by c | (δ_(0,0) + δ_(2,1))/2; m + c·val(⊤) | true |
| 5.1(b), 5.2, 5.3 | constants; two lines; const_0, const_1, const_2 | val(⊤)(c − e)²; d² = 1, ∫ rd = 1; 4 = 2 + 2 | true |
| 6.4 | X uniform, δ = 1/n; filtrations supported in [−A, A] | E[(X − ⌊nX⌋/n)²] = 1/(3n²); d² ≤ 2A·∫ rd | true |
| 7.1 | two lines; ℓ twice; X uniform, Y = −X | const_1; 2·1_ℓ; N₀ = ⊥ but (x ∗ y)₀ = ⊤ | true; regularisation needed |
| 7.2 | x ∗ const_c; val(⊤) = 2, y = const_1 | inner join x_(c′−c); shifts by −1, −2 give m = 0, −2 = 2(1 − 2) | true |
| 8.1(c) | S = ℓ₁, T = ℓ₂, x = 1_(ℓ₃) | σ_S = σ_T = δ₀/2, Λ = σ_(S⊔T) − σ_(S⊓T) = (δ₀ + δ₁)/2; bound uses only σ_S, σ_T between σ_(S⊓T) and σ_(S⊔T) | true (σ_S + σ_T ≤ σ_(S⊔T) + σ_(S⊓T) fails as measures here and is not used) |
| 8.2 | deg = val; deg = −val²; deg ≡ 1; supermodular step on D ∩ D_k, D_(k−1) | equality; −1/2 ≰ −1; divergent; g(D ∩ D_k) − g(D ∩ D_(k−1)) ≤ w(r_k) | true; both hypotheses needed |
| 8.3 | z = 1_(ℓ₁) and 1_(ℓ₃), x = 1_(ℓ₁), y = 1_(ℓ₂) | 1/2 + 0 = 1/2; 0 + 0 < 1/2 | true |
| 9.1 | Sub(1) = {0, K}, Sub(2) = {0, K², diagonal}; zero matrix | column (v₁, v₂) leaves the family; W^ι = preimage of 0 | true |
| 9.3 | kernel preorder of a morphism | six laws from φ being a lattice morphism commuting with t, t⁻¹ | consistent with 11.2 |
| 9.4 | ℤ/4; ℤ/2 × ℤ/4 with (a, b) ↦ (a, b + 2a) | {0, {0,2}, W}; (1, 0) ↦ (1, 2) | true |
| 10.1 derived laws | t = id in (iv); K[x] | monotonicity, triangle, four contractions rederived without subtraction; infinite mass | true |
| 10.2 rank–nullity (repaired) | char 2 and char 0 with A = K·(1,1), t = (1 1); K[x], t = 0 and t = 1; rel ≡ 0; κ empty | 0 + 1 = 1; 1 + 0 = 1; 0 + ∞ = ∞; ∞ + 0 = ∞; 0 + 0 = 0; 0 + rel(A, 0) | true under `IsMeasuredSystem` |
| 10.3 | ι empty; W of finite length | total rank 0; mass = length | true |
| 11.1 | ψ inclusion; ψ constant F^ι | K = 0; K = F, zero system | true; ψ(tA) = tψ(A) + K^κ rederived |
| 11.4, 11.5(a) | [0,1], a_(n,i) = ⊤ iff n ≥ i; diagonal choice; countably complete case | coordinatewise join val 1, diagonal bound val 0; lim_𝒰 rel(B, A_n) ≤ R − r_(n,0) + 1/k; rel_i(B_i, A_(n,i)) = R − r_n | true |
| 11.6 | rel ≡ 0; c = 0 | N zero; P zero by strictness, 0·∞ = 0 | true |
| 12.1 | field system → zero system; GL(V) | rank 1 ↦ 0; g^ι commutes with matrices | true |
| 12.4 | V = K², C : V ⊇ ℓ ⊇ 0 | mass 3 − 1 = 2; ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ; meet of images V/ℓ × 0 ≠ image of 0 | true; lax, not a morphism |
| 13.1 | ℤ/2 × ℤ/4; identity, r·f, projection along B | image of e not distinguished; graphs as images under (1,1), diag(1, r), (a, b) ↦ (a + b, a) | true |
| 13.2(a)–(c) | n = 2 idempotents; Γ with rank mass and full first projection | 1/2, 1/2, 1, 0; Γ ∩ (0 × W) has rank 0; 2·mass − 2(mass − ρ) = 2ρ | true |
| 13.2(d) | zero morphism of a field system | K → 0 is an algebra map, not injective | true as stated; more general statement available: C01 |
| 13.3 | W ⊠ W in one coordinate; V ⊗ V′ | mass = mass²; A′ ⊗ B′ of rank (dim A′/dim V)(dim B′/dim V′) | true |

**Duplication audit.** By object, at the pins and in the roadmaps on main and at the open heads: real-valued modular ranks and rank distances on lattices, bivariate quadrant or survival functions as measures, ℝ-indexed filtrations with joint measures, sup-convolution, submodule systems, relative sizes, their quotients, ultraproducts and completions, the coordinate algebra. No roadmap and no pinned declaration states any of them. The measure algebra is Tau Ceti's carrier (VonNeumannAlgebras Layer 2 develops it for L² separability) and is used, not restated. CopulasAndDependenceBounds lists "the function-level characterisation of copulas as grounded d-increasing functions" under what it does not treat; StandardDistributions and GaussianTailsAndOrthantProbabilities use distribution functions of given laws and state no correspondence. PadicFamilies' "open-submodule system" is a different object. No declaration of the Lean file has the fully qualified name of a declaration in another roadmap. No open pull request changes this roadmap, drops an id it cites or adds an id to a supplier; main has no copy of it; `additions.json` is empty and the README has no gap.

Overlap check: no roadmap is listed as close in vocabulary or named results; read the scope of VonNeumannAlgebras and CopulasAndDependenceBounds and the cited sections of MatroidOptimization and CooperativeGames; nothing shared.

**Supplier order.** The dependency check prints `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The only roadmap supplier is VonNeumannAlgebras, on main and directly before this roadmap in the merge order. Three open pull requests touch VonNeumannAlgebras among other roadmaps; none drops or renumbers a section cited here (Layer 2, V4.Normality, Layer 5, V5.LatticeFinite were read on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes | yes | Vigier's theorem "with identification of the supremum and SOT limit", the complete projection lattice, Kaplansky's law `p∨q-p ~ q-p∧q` |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes | yes | normal positive functionals; "own the tracial predicate" |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes | yes | `exists_faithful_tracialState` for a II₁ factor; "every trace value in [0,1]" |
| 1.4 (boundary) | VonNeumannAlgebras V5.LatticeFinite | yes | yes | finiteness and projection modularity; not an input |
| 8.2 (comparison) | MatroidOptimization 4.2–4.3 | yes | yes | Lovász extension, base polytope; comparison only |
| 8.2 (comparison) | CooperativeGames 2.3 | yes | yes | marginal vectors of convex games; comparison only |
| 4.1, scope (boundary) | CopulasAndDependenceBounds | yes | yes | its scope excludes the function-level description |

**Completeness.** Every layer has Dependencies and every section a *Needs* line; I found no use of a section that a *Needs* line omits. Every Check was read and every one with a value was recomputed; all are true up to the wording of C03, and the negative controls separate the definitions from the variants they name. The organisation is the roadmap's own (below). No LaTeX delimiters, machine paths, pull-request numbers or dates in the README, the Lean file or the manifest.

**Downstream use.**

- Downstream use: the L² filtrations of a continuous rank lattice form a complete metric space with dense finite-step filtrations (from "Downstream consumers", Part II), 5 clauses: continuous rank lattice → 1.1 `IsContinuousRankLattice`; its complete-lattice structure → 1.3(d), `exists_isLUB` and the construction described there; L² filtration → 3.1 `IsSquareIntegrableFiltration`; the distance → 5.1 `filtrationDist`, 5.3; completeness and density → 6.2, 6.4(a) `completeSpace_and_dense_finite_range`. A test statement extracting `CompleteSpace` from the last declaration elaborates with exactly these binders.
- Downstream use: M(z, x) + M(z, y) ≤ M(z, x ∗ y) (same list), 4 clauses: finite-step x, y → 3.2; z → 3.1; M → 4.2 `IsJointRankMeasure`, 4.3; x ∗ y → 7.1 `supConv`. Stated as `integral_mul_add_integral_mul_le`.
- Downstream use: each Sub(ι) of a finite-mass system is a continuous rank lattice of total rank card(ι)·mass (overview; planned use by RealisationOfMatrixRankFunctionals), 4 clauses: submodule system → 9.1 `IsSubmoduleSystem`, `distLattice`; relative size → 10.1 `IsFiniteMassSystem`; rank → rel(·, 0); conclusion → 10.3 `IsFiniteMassSystem.isContinuousRankLattice`. Filtrations of these lattices need the complete-lattice instance that 1.3(d) describes; the test statement fails without it, as recorded above.

**Copyright and reuse.** AAC26 is Lean code with no prose (no docstring or comment in the seven files I counted), so no sentence can be shared with it; I set the definitions of 1.1, 9.1, 9.3, 10.1, 12.4(a), 13.1 and the statements of 8.3 and 9.4(a), with four docstrings of the Lean file, beside its declarations, and Loc10 Definition 3 beside 1.1: the README's wording is its own. No table, figure or list is taken over. Arrangement: AAC26 has no table of contents; of the folders its locators name, MeasuredSystems feeds Layers 1, 2, 9, 10, 11 and parts of 12–13, L2Filtrations feeds Layers 3–8, FiniteMassSystems parts of 6, 8, 12, 13: no one-to-one mapping, and the order inside each strand is forced (4 needs 3; 5 needs 4; 6 needs 5; 7 needs 2, 4, 5; 8 needs 7; 10 needs 9; 11 needs 10; 12, 13 need 10).

Source independence: 12 passages compared with 2 sources (AAC26, Loc10; Li21 opened at its locators only), none shared; largest share AAC26, 114 of 117 locators; contents compared with AAC26: it has no table of contents, its full file tree could not be listed, and against the folders its locators name the layers are independent.

Research link: Layer 10's relative sizes are compared with bivariant Sylvester rank functions (Li, 2021) and Layer 1's rank distance with valuation metrics on lattices (Lochmann, 2010); the statements come from the Alpöge–Anonymous–Claude Lean development (2026, unrefereed). Rests on the README's Conventions and References and on the three texts as read.

## Not verifiable

- The truth of 11.2 beyond its Checks, its consistency with 9.3, 11.1 and 11.3, and the source's statement: the route is an outline, as the Conventions say, and I did not read the source's proof files line by line.
- The locators of the unsampled sections: each cited file exists at the commit, and the mathematics of every section was recomputed, but I did not open every file at its statement.
- The complete file tree of AAC26: only the files the roadmap family cites were available.
- The texts of the planned roadmaps named in the scope: three have target titles only (C02).

## Source issues

- none

## For the human reviewers

- Scope: 114 of the README's 117 source locators point to AAC26, which the manifest describes as a machine-written, unrefereed Lean development; Li21 and Loc10 are comparisons only. No refereed source is cited for the statements of Layers 2–13.
- Licence: AAC26 is read from a raw GitHub address recorded in `sources.toml` under the class `author-page`; the manifest's note says Apache-2.0. I did not read the licence file.
- Licence: `IsRealValuedLattice`, `IsSubmoduleSystem`, `IsCongruencePreorder`, `IsMeasuredSystem` and `IsFiniteMassSystem` in `Suggested.lean` have the same fields in the same order as the corresponding structures of AAC26 (RealValuedLattice.lean, SystemsOfSubmodules.lean, MeasuredSubmoduleSystem.lean), under different names.
- Not tested: the full file tree of AAC26, the source with the largest share of locators, could not be listed; the arrangement was compared against the folders the locators name.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6887fa1faab9d84880d8b41ad28fffa6ab27608a", "job": "REV-PKG-ContinuousRankLatticesAndFiltrations~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
