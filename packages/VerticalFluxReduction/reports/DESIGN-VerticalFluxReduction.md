# DESIGN-VerticalFluxReduction: report

## What the design covers

`packages/VerticalFluxReduction/design/README.md` and `design/plan.json` design Part I of the vertical flux reduction: 6 layers, 15 sections (one plan target each), 49 Checks, 1 gap (planned here). The validator (`lanes.design.validate_plan`) returns no problems; `design_summary` reads "design of VerticalFluxReduction: 6 layers, 15 targets, 49 tests, 1 gap (1 for suppliers)".

- **Layer 0** (new, no filed number): 0.14, the lattice form of what a strictification identifies (triage G2), proved against Mathlib alone; 0.15, length functions on a strict calculus (the filed addition to DimensionModulesAndDefinableSubspaces §4.6, planned here because that roadmap is in a pull request; see "Gaps").
- **Layer 1** (filed §§1–2): 1.1 moderate hyperintegers, scalar(X, a), integer matrices, act; 1.2 the signature sig(D) and its realisation (on, run, ψ_W).
- **Layer 2** (filed §§3–6): 2.3 spellings; 2.4 rank distance, splice, powers, tails; 2.5 sector operations, envelopes, subquotient presentations, stacked sectors; 2.6 weights, residue representatives, restricted graphs.
- **Layer 3** (filed §7): 3.7 plates, strictifications, the strictification theorem (c), what a strictification identifies (d), with the filed Check, Dictionary and Manuscript paragraphs.
- **Layer 4** (filed §§8–12): the alphabet, budget and layout of a plate; lines, scans, tests and solution cuts; heights, prices and scopes; separation and substitution; the motor H(p).
- **Layer 5** (filed §13): tickets, solution cuts and zones; generic(A) and exhibition; the strictification M(H(p)).

The Summary opens with the end goal as filed (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through VerticalFluxReductionPartIII's reduction from this part's strictification theorem and the extraction theorem of ExtractionOfGaussianFlags.

## Decisions a later round needs

- **Ids.** Section k.n = filed §n (triage C1): 1.1–1.2, 2.3–2.6, 3.7, 4.8–4.12, 5.13; clause letters kept. New sections 0.14 and 0.15 sit outside the filed numbering.
- **Family suppliers** are cited at their heading ids L.N: HyperfiniteLengthCategories, its Parts II, III and VI (board designs on board main, ORDER lines 527–533), and ExtractionOfGaussianFlags (board design submission, board PR 46346 at 9e7825a). GlobalAndLocalRegistersPartII has no design yet (a filed target with a triage brief); it is cited at L.N by the layers its brief fixes (Layer 1 §§1–3, Layer 2 §§4–7, Layer 3 §§8–9, Layer 4 §§10–13, Layer 5 §§14–16), and the Conventions say so in the form HyperfiniteLengthCategoriesPartIII's design uses for the first two parts. Every family citation is signed and sits on the *Needs:* line (no closing clause pointing at the Dependencies).
- **"The addition written in HyperfiniteLengthCategoriesPartIII §8"** is that design's §0.21 (its Conventions map the family's phrase to 0.21); the design cites 0.21.
- **Choices are parameters (triage G3/C5).** 2.4(c) is stated for every internal strict total order, with the filed `WellOrderingRel` order kept as "in particular"; 5.13(b) for every internal injective choice of stores, the filed enumeration kept as "in particular"; 5.13(c) states pass by existence (no `.choose` in any definition); text at nonstandard n keeps the filed "one fixed standard index", with every statement holding for every choice.
- **Homonyms (triage C6).** flag(E) is written sc(E), "the solution cut of a ticket", with the library name noted; tight is "tight for p"; mass is "sector mass"; tail is "tail cut"; tl is "total leakage" (the library's totalLeak); the Conventions list the others.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.14(a)–(c) | pentagon N5 into the subspaces of K² (a, c ↦ ℓ₁, b ↦ ℓ₂) | φ(a ⊓ b) = φ(0) = 0 = ℓ₁ ⊓ ℓ₂; w(φ(a) ⊔ φ(b)) = 1 + 1 − 0 = 2 = ℓ(1) | holds | Check |
| 0.14, meets needed | Boolean 2² → subspaces of K², a, b ↦ ℓ₁ (monotone, w∘φ = ℓ) | φ(a ⊓ b) = 0 vs ℓ₁; φ(a ⊔ b) = K² vs ℓ₁ | conclusion fails for monotone φ | Check added |
| 0.14, strictness of w needed | M = 0 < x, y < u < 1, w = 0,1,1,2,2; φ: 0,a,b,1 ↦ 0,x,y,1 | w modular: w(u) + w(0) = 2 = 1 + 1; φ(a ⊔ b) = 1 ≠ u | conclusion fails | Check added |
| 0.14, monotonicity of ℓ | derived: ℓ = w∘φ with φ monotone and w strictly increasing | — | (V2) is implied | G2 stated with modular ℓ only (triage asked V1 and V2) |
| 0.14(d) | N5 pairs (a, c) and (a, b) | 2·1 − 1 − 1 = 0, φ(a) = φ(c); 2·2 − 1 − 1 = 2, φ(a) ≠ φ(b) | holds | Check |
| 0.14(e) | chain 0 < a < b in Γ = ℤ × ℤ lex, ℓ = (0,0), (0,1), (1,0), φ = id into the same chain | rd(a, b) = (1, −1) ≠ 0, φ(a) ≠ φ(b); quotient = L | holds (non-archimedean Γ) | none |
| 0.15, ℓ(⊥) = 0 | field calculus of K, val = dim + 5·#ι, t = 1, A = K | (P6) holds (DM §4.6 Checks); split: 5 + 6 ≠ 6 | split forces ℓ(⊥) = 0, (P6) does not | Check added |
| 0.15, split as hypothesis | ℓ = dim², A = K², t = (1 0) | ℓ(A ∩ ker t) + ℓ(tA) = 1 + 1, ℓ(A) = 4 | not a length function | Check |
| 0.15, (P6) | ℓ = dim, A = K·(1, 1), t = (1 −1), B = 0 | tA + B = 0, A ∩ t⁻¹B = A: 0 + 1 = 1 + 0 | holds | none |
| 0.15, contraction | ℓ = dim, A = K², t = (1 0), B = 0 ≤ B′ = K | ℓ(A ∩ t⁻¹K) − ℓ(A ∩ t⁻¹0) = 2 − 1 = 1 ≤ 1 − 0 | equality | none |
| 0.15, codim | Γ = ℤ × ℤ lex, ℓ = c·dim, two lines of arity 2 | codim(ℓ₁ ⊓ ℓ₂) = 2c = c + c | equality | Check |
| 0.15, empty arity | one subspace ⊥ = ⊤ (DM §3.1(b)) | ℓ = 0, codim = 0 | holds | none |
| 1.1(a) pos | a = −3, a = 5, a = 0 | pos(−3) = 0, pos(3) = 3, −3 = 0 − 3; 5 = 5 − 0; 0 = 0 − 0 | holds | none |
| 1.1(a) junk Σ | illegal f | Σf = 0; additivity asked for legal f only | consistent | Conventions (junk values) |
| 1.1(b) sign convention | a = −1; variant copies(X, abs a) | scalar(−1) = copies(0) − copies(1) = −id; variant gives id | variant differs when id + id ≠ 0 | Check added |
| 1.1(b) constancy | X = 0 (every map 0); u = scalar(X, ·) on X ≠ 0 | on X = 0, scalar ≡ 0 is constant; on X ≠ 0, scalar(a + 1) − scalar(a) = id ≠ 0 so u is not 1-periodic | consistent | none |
| 1.1(b) Σ compatibility | H ≤ G, I = [2], u = (1, 2) | scalar(3) = 3·id = scalar(1) + scalar(2) | holds | none |
| 1.1(d) product order | A = [[0,1],[0,0]], B = [[0,0],[1,0]] | act(A)act(B)(x₀, x₁) = (x₀, 0) = act(AB); act(BA)(x₀, x₁) = (0, x₁) | holds | Conventions witness, Check |
| 1.1(d) empty index | J = ∅ | Mat(I, ∅) one element; act = 0 from X^∅ = 0 | holds | Check |
| 1.1(d) pick | swap of {0, 1} | eval_0∘act(pick p) = eval_1 | holds | Check |
| 1.2(a) arrow direction | A = B = pt | fst = (1 0) ∈ Mat(A, A ⊔ B), run(fst)(x_l, x_r) = x_l; transpose = inl, run(inl)x = (x, 0) | holds | Check |
| 1.2(b) subtotal | I = [2], constant family pt | subtotal_{0} = (1 0); eval_1 + subtotal_{0} = (0 1) + (1 0) = (1 1) = codiag | holds; the rule subtotal_(p+i) = subtotal_p gives codiag = 0 | Check |
| 1.2(c) ψ_W | I = pt; I = ∅ | slot a bijection W(∗) → ΠW; X^(ΠW) = X^∅ = 0 = empty product | holds | none |
| 1.2 junk wire | I not D-small | ΠW = pt, eval_i = 0, ψ_W not asserted | consistent | Check |
| 2.3 | zero map; X = (K, K, 0), Z = (K, K, K) | zero arrow and every u with u(num_X) ≤ den_Y spell 0; id descends X → Z, not Z → X | holds | Checks |
| 2.4(a) formulas | 𝔽₂², lines ℓ₁, ℓ₂ | rd = 2·2 − 1 − 1 = 2 = 1 + 1 − 2·0; rd(ℓ₁, 0) = 1 | holds | Check |
| 2.4(a) rd = 0 iff equal | ℓ₁, ℓ₂ of equal dim | rd = 2 ≠ 0 | holds | none |
| 2.4(a) images, equality case | f(x, y) = (x, 0), U = ⟨(0,1)⟩, V = 0; f = id | rd(fU, fV) = 0 < 1; for f = id equality | holds | Check |
| 2.4(a) preimages, equality case | f : K → K², x ↦ (x, 0) (not surjective), U = ⟨(0,1)⟩, V = 0 | f⁻¹U = f⁻¹V = 0: 0 < 1 | holds | none |
| 2.4(a) sorting | (U, V, W, Z) = (ℓ₁, ℓ₂, ℓ₁, 0) | rd(0, 0) + rd(𝔽₂², ℓ₁) = 0 + 1 ≤ 0 + 1 | equality | Check |
| 2.4(b) splice | f = id; f = 0; f = projection K² → K with U = K², V = 0 | modular law; dim U + dim V both sides; dim ker f + dim K = 1 + 1 = 2 + 0 | holds | Check |
| 2.4(b) powers | I = ∅ | ⊥^∅ = ⊤^∅ = ⊥ | holds | none |
| 2.4(c) telescoping, fragments | diagonal T of X², orders 0 ≺ 1 and 1 ≺ 0 | fragments (X, 0), resp. (0, X); sums dim X = dim T | holds; order matters for fragments only | Check |
| 2.4(c) degenerate | I = ∅ | tail(T, I) = ⊥ = T (X^∅ = 0); Σ over ∅ = 0 = f(∅) − f(I) | holds | none |
| 2.5(a) mass, tl | K², a = (0, ℓ₁), b = (ℓ₂, K²) | mass 1, 3; tl(a, b) = 0 = 1 − 1 = 3 − 3; tl(b, a) = 2 = 0 + 3 − 1 | holds | Check |
| 2.5(a) through bound | same a, b | through(a, b) = (ℓ₁, K²), dim obj = 1 ≤ tl(b, a) = 2 | holds | none |
| 2.5(b) envelope | x = (ℓ₁, K²); U = diagonal of K × K | open(env x) = (ℓ₁, ℓ₁ ⊔ K²) = x; open(U) = (K, K), env = K × K > U | Galois insertion, not iso | Check |
| 2.5(c) meets need i injective | i(x, y) = x + y, q = id, U, V the axes | up(U ⊓ V) = 0, up U ⊓ up V = K | fails without injectivity | Check added |
| 2.5(c) up(down W) | i : P ↪ K³ (plane), q : P → P/ℓ, W a line m ⊄ P | down W = q(0) = 0, up(down W) = ℓ = up(⊥) ⊔ (P ⊓ m) = ℓ ⊔ 0 | holds | none |
| 2.5(c) square rule needs q surjective | M = 0, i, q zero maps into X = Y = K; M′ = K, i′ = q′ = id; f = g = id, h = 0 | up′(g(K)) = K; f(up K) ⊔ up′(⊥) = 0 ⊔ 0 = 0 | fails without surjectivity | none (hypothesis as filed) |
| 2.6(a) weights | w = dim; w = dim² (HLC III §3.23 Checks) | submodularity = modular law, 0 + 2 = 1 + 1; dim² not a weight | holds | Check |
| 2.6(b) quotients | x = y tiny nonzero | x/x = 1 represents 1; a/b = 0/0 = 0 | b ≠ 0 needed | Check |
| 2.6(c) | U = V = ⊤; U = ⊥ | bb(g) = image of graph g; bb(g) = ⊥ | holds | Check |
| 3.7(a) axioms | full plate (all tight, D = G, ℓ = dim); ℓ ≡ 0 | split = rank–nullity; 0 + 0 = 0 | both satisfy the length axioms (the enumeration is not claimed) | Checks |
| 3.7(d) | full plate; ℓ ≡ 0 | pass injective (ℓ(U ⊓ V) = ℓ(U) = ℓ(V) forces U = V); every zone pass(⊥) = ⊥ (dim 0) | holds | Checks |
| 3.7 empty wire | X^∅ | ⊥ = ⊤, ℓ(⊤) = ℓ(⊥) = 0, K has one zone there | consistent | Check |
| 3.7(b) generality | a strictification asks meets, images, dim, onto; joins not asked | joins derived by 0.14 | holds | Check |
| 3.7 Dictionary (P6) | U tight, t an arrow, V tight | ℓ(U ⊓ t⁻¹V) = ℓ(U ⊓ ker t) + ℓ(tU ⊓ V); sum with modularity gives (P6) | holds (comparison) | none |
| 4.8(b) | eye; nonstandard serial | body = text(A, 0, 0) = ⊥; library text uses invFun std, a fixed value off ℕ (OAI26lib Cast.lean, extraction lines 58–61) | holds; such sensors are invalid | Checks |
| 4.8(d) | swap q | route(pick q)(v₀, v₁) = (v₁, v₀) | holds | Check |
| 4.9(a)–(b) | A = R = pt, x of value v at the key | scan = scalar(X, v); v = 0: test = 0⁻¹(body) = ⊤ | holds; matches law (3) | Check |
| 4.9(c) | support key outside t | column of insert(t, m) zero, column of form(m, x) = x(k) ≠ 0 | hypothesis needed | Check |
| 4.10(a) | U = ⊤; U = ⊥; U = ℓ₁, V = 0, W = K² (ℓ = dim) | equality; 0 ≤ ℓ(W) − ℓ(V); 1 − 0 ≤ 2 − 0 | holds | Check |
| 4.10(c) subadditivity | g = h | price(g) ≤ 2·price(g), strict iff price(g) > 0 | holds | Check |
| 4.10(d) | g = ⊥, x generic | price({eye claim}) = ℓ(range scan) = ℓ(X^A) | holds | Check |
| 4.11(a) | R = {0, 1}, one key in U, one off | pad = [[1, 0], [0, 0]] | holds | Check |
| 4.11(b) | h = g on U | price(g ⊔ g) = price(g) ≠ 2·price(g) | disjoint regions needed | Check |
| 4.11(c) shift | any moderate d | tests ignore offsets, sol unchanged | holds | Check |
| 4.12 law (6) | every moderate d | library: lemma close takes D.Mod d (OAI26lib Currency.lean, extraction line 53) | holds beyond the tiny d of GLR-II | Check |
| 4.12 law (10) | apart or not | library: shear from spread_peel for all f, i (Currency.lean, extraction lines 112–116) | holds | none |
| 5.13(a) toll | sc E ≤ sc F; sc E = X^A, sc F = ⊥ | toll 0; toll ℓ(X^A), zone(E) ≤ zone(F) iff ℓ(X^A) = 0 | consistent with the zone order | Check |
| 5.13(b) | assign(eye A); valid r with body ⊤ | sc = ⊥, zone ⊥; sc = X^A, dim zone = ℓ(X^A) | holds | Checks |
| 5.13(c) well defined | two tickets with sc E = sc E′ | zone(E) = zone(E′) by (a) | pass exists without a chosen definition | statement by existence |

## Notions moved down from later roadmaps

None. One statement is planned here for another reason: the length-functions addition, whose intended owner DimensionModulesAndDefinableSubspaces is still in a pull request (#7645), is 0.15 (see "Gaps").

## Proposed Part IIs

None. The family's later parts (VerticalFluxReductionPartII, PartIII) are filed targets; nothing here extends another roadmap in its own direction.

## Gaps

One gap, written in plan.json:
- `gap:length-functions-on-strict-calculi`: supplier `VerticalFluxReduction`, Layer 0: §0.15 (belongs in DimensionModulesAndDefinableSubspaces Layer 4, §4.6 as clause (f)). The brief requires a statement whose owner is a roadmap in a pull request to be planned here, in a section that says where it belongs; 0.15 says so in its first sentence and in Scope and ownership. It is on no route of this roadmap (4.10 compares with it). RestrictionToSynchronizedIntervalsPartIII files a clause (g) "after the clause (f) on length functions that VFR-I §10 adds" to the same DimensionModulesAndDefinableSubspaces section; with (f) planned here, that clause needs its own anchor, which its design decides.

## Sources

- Read: OAI26TSF (Definition 7.15 at OAI26TSF line 6777, Lemma 7.16 line 6780, both on page marker 137, running head "136 …" at line 6703 on the page before; Definition 12.7 line 16615, page marker 334; the paragraph "The quotient by objects of flux zero" line 16675, page marker 335). OAI26BSD (Definition 3.66 line 4475, page marker 91). OAI26lib: HX/Plate.lean (Plate, Strict, Theorem), PlateBuild/Cast.lean (font, text, body, Valid), PlateBuild/Currency.lean (close, motor), PlateBuild/Head.lean, HX/Scalar.lean and HX/Tail.lean (declaration lists), all at commit 25d68c0; the filed declaration locators match (file line L = extraction line L + 4, e.g. integer_constant at Scalar.lean extraction line 29 = file line 25, as filed). The triage report records the check of all 97 filed locators.
- `sources.toml`: the three existing entries, with locators narrowed to what the README cites and `cited_for` set to the design ids (OAI26TSF 3.7, 5.13; OAI26BSD 3.7; OAI26lib 0.14–5.13). No key added, no per-module key.
- Sources I could not read: none. `needs-references.toml` is not written.
- Classical citations: the classical facts the README uses (rank–nullity, modular lattices, the rank pseudometric of a valuation, the correspondence theorem for subquotients, matrices over a ring acting on biproducts) are cited to the pinned Mathlib declarations (checked at the pin, below) or to the roadmaps that state them (ContinuousRankLatticesAndFiltrationsPartIII §2.2, HyperfiniteLengthCategoriesPartIII, DimensionModulesAndDefinableSubspaces, which carry their own classical references). No further work was fetched. The References list only the source collection's three texts; the statements new with that collection are: moderate-integer actions and integer matrices in this form (1.1–1.2), spellings (2.3), the sector, envelope and pavilion statements (2.5), plates, strictifications and the strictification theorem (3.7), and the market and motor of a plate with its model (Layers 4–5). Written here and new with this design: 0.14, 0.15 (as a statement on strict calculi with Γ values), the general order in 2.4(c), the general store choice in 5.13(b), and every Check.

Mathlib declarations, checked at 9a422c5b: `CategoryTheory.Preadditive.zsmul_comp` (CategoryTheory/Preadditive/Basic.lean:166) and `CategoryTheory.Preadditive.comp_zsmul` (its `to_dual`, same line, used at :360); `CategoryTheory.Mat_.lift` (Preadditive/Mat.lean:407, Mat_.Hom with rows indexing the source, :75) and `CategoryTheory.Mat.equivalenceSingleObj` (:604); `WellOrderingRel` (SetTheory/Cardinal/Order.lean:521); `Submodule.finrank_sup_add_finrank_inf_eq` (LinearAlgebra/FiniteDimensional/Lemmas.lean:53); `LinearMap.finrank_range_add_finrank_ker` (:173); `Submodule.comap_map_eq` (LinearAlgebra/Span/Basic.lean:548); `Submodule.map_inf` (Algebra/Module/Submodule/Map.lean:124, injective), `Submodule.map_sup` (:225), `Submodule.comap_inf` (:244), `Submodule.map_comap_eq_of_surjective` (:314), `Submodule.comap_map_eq_of_injective` (:374); `Submodule.comapMkQRelIso` (LinearAlgebra/Quotient/Basic.lean:285); `max_zero_sub_max_neg_zero_eq_self` (used in Probability/StrongLaw.lean:628, aliased in Algebra/Order/Group/MinMax.lean:31); `Finite.exists_max` (Data/Fintype/Lattice.lean:54); `Setoid.ker` (Order/Setoid/Basic.lean:80); `IsOrderedAddMonoid` (Algebra/Order/Monoid/Defs.lean:29); `IsModularLattice` (Order/ModularLattice.lean:90). Tau Ceti (f98bd9c3) has no lattice valuation, length function or strictification (grep for valuation and length-function names: only matroid rank functions and submodular set functions, other objects).

## Ownership and duplication

- Roadmaps on main and the 528 open pull requests, by `roadmaps grep`: "strictification" hits only monoidal or higher-categorical strictification (DiagrammaticCoherence, GeneralizedCohomology, AutomorphicBundles and others), other objects; "plate" hits condenser plates, elasticity plates and Bourbaki's plates; "length function" hits Lyndon length functions (FreeGroupsAndLimitGroups Layer 9) and RealisationOfMatrixRankFunctionals §5.1.
- **RealisationOfMatrixRankFunctionals §5.1** (pull request #7014, ORDER line 10) states, for submodule systems and real values, ℓ(0) = 0, additivity on direct sums and ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B). 0.15 states the filed addition for strict calculi of DimensionModulesAndDefinableSubspaces with values in any linearly ordered abelian group, with modularity, the contraction and codimension bounds added; it cites that section as the real-valued counterpart and does not restate it as its own. A reviewer may judge that the shared claims should be routed through it; they cannot be applied as stated (another framework, real values).
- Board designs: GlobalAndLocalRegistersPartII's brief records "the strictification motor is VerticalFluxReduction Part I's"; HyperfiniteLengthCategoriesPartIII's design compares Lemma 7.16 of OAI26TSF and states no strictification; HyperfiniteLengthCategoriesPartVI §4.14(a) owns up and down for the presentation of a sector, cited in 2.5(c); RestrictionSpacesOfStations' station plates are another object (Conventions).
- `roadmaps overlaps`: VerticalFluxReduction is in no pull request; DimensionModulesAndDefinableSubspaces and ContinuousRankLatticesAndFiltrationsPartIII: no other pull request changes them and no cited id is dropped.
- No declaration name is proposed in the README (prose names only); plan.json names live in the namespace VerticalFluxReduction.

## Dependency check

```
candidate: VerticalFluxReduction is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. GlobalAndLocalRegistersPartII and ExtractionOfGaussianFlags are not in the merge order (board target and board design submission); the check ignores unknown names, so it places this roadmap after HyperfiniteLengthCategoriesPartVI. When their designs are accepted and inserted, this roadmap goes after them, as the triage brief (C3) requires.

## Section check

`gate --sections` against content main 3c5c0564d (DimensionModulesAndDefinableSubspaces read at #7645 0d7b62c, ContinuousRankLatticesAndFiltrationsPartIII at #7443 941929c): 116 findings, all `UNRESOLVED: … no roadmap has that name`, by supplier: HyperfiniteLengthCategories 22, HyperfiniteLengthCategoriesPartII 20, HyperfiniteLengthCategoriesPartIII 51, HyperfiniteLengthCategoriesPartVI 1, ExtractionOfGaussianFlags 5, GlobalAndLocalRegistersPartII 17. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line; the citations of the two roadmaps in pull requests resolve.

These are sequencing: the suppliers exist only on the board. Proof:
- a shared clone of content with the design READMEs of HyperfiniteLengthCategories, its Parts II, III and VI (board main) and ExtractionOfGaussianFlags (board PR 46346 at 9e7825a) in their folders: 17 findings, all GlobalAndLocalRegistersPartII, which has no README to add;
- negative control on that clone: `§3.97` added to HyperfiniteLengthCategoriesPartIII on the Needs line of 2.3 gives 18 findings, the new one `HyperfiniteLengthCategoriesPartIII §3.97: not in the README`, so the signed citations are read against the supplier texts.

Both runs were repeated on the final README, after the last prose edits: 116 findings against main and 17 in the clone, with the same counts per supplier.

## Other checks

- `validate_plan`: [] (no problems).
- Full gate on a scratch copy of the folder (design README, a placeholder `Suggested.lean`, a `metadata.toml`): every check 0 except `depcheck=1` (NOT IN ORDER, expected at the design stage) and `git=1` (the scratch copy is not a repository); an earlier `tex=1` hit (braces in `X^{0,1}` in a Check of 1.1) was fixed.
- `roadmaps resolve`: only the board-only family suppliers are found nowhere; no Lean name is reported.

## Departures from the triage brief

- **G2 is section 0.14, not a clause of §7.** A clause of 3.7 would carry 3.7's Needs line (length categories, legality, probes), while G2 needs Mathlib alone; a section of its own can be scheduled first. 3.7(d)'s route now reads "0.14 with L the tight cuts, M the zones", with the filed direct route kept beside it. G2 is stated with ℓ modular only, since monotonicity of ℓ follows (adversarial table).
- **G1 is section 0.15 of this roadmap, not DimensionModulesAndDefinableSubspaces §4.6(f).** The brief: a statement whose owner is a roadmap in a pull request is planned here, in a section that says where it belongs. The clause letter (f) is kept in that sentence.
- **C3, the Classification of 3.7(d).** The brief asked to cite ContinuousRankLatticesAndFiltrationsPartIII §3.4. That section does not exist at #7443 (941929c; Layer 3 ends at §3.3), and ExtractionOfGaussianFlagsPartIV has only a triage. The design carries the filed citation in prose, "the addition after that section that ExtractionOfGaussianFlagsPartIV writes (its §12)", off every Needs line.
- **Needs of 1.1–5.13** are completed beyond the filed Needs where the routes use more (for example HyperfiniteLengthCategoriesPartII §4.10 for hyperfinite sums in 1.1, HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 in 2.3, §3.10 in 2.4–2.6, Mathlib `Finite.exists_max` in 4.8).

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Notation | Summary, How to read the build, Conventions, Scope and ownership | reworded; the end goal as filed opens the Summary |
| §1 (a)–(d), Route, Classification | 1.1 | reworded; statuses as filed (T1, classification written here) |
| §2 (a)–(c) | 1.2 | reworded |
| §3 | 2.3 | reworded |
| §4 (a)–(c) | 2.4 | reworded; (c) stated for every internal strict total order, the filed `WellOrderingRel` order kept as "in particular" (triage G3); "CRLF-III §2.2 with the addition written in HLC-III §8" follows that addition to its id, HyperfiniteLengthCategoriesPartIII §0.21 |
| §5 (a)–(d) | 2.5 | reworded; (c) at the presentation of a sector cited to HyperfiniteLengthCategoriesPartVI §4.14(a), as filed |
| §6 (a)–(c) | 2.6 | reworded |
| §7 (a)–(c) | 3.7(a)–(c) | reworded; (c) T1 by 5.13(c), as filed |
| §7 (d), Check, Dictionary, Manuscript | 3.7(d) and its paragraphs | reworded; (d)'s route through 0.14, the filed direct route kept; the comparisons (DimensionModulesAndDefinableSubspaces, its Part II, ContinuousRankLatticesAndFiltrationsPartIII §3.3, ExtractionOfGaussianFlagsPartIV) moved off the Needs line into the comparison paragraphs, as the brief requires of Needs paragraphs; manuscript lines (TEX) replaced by printed numbers and pages |
| §8 (a)–(d) | 4.8 | reworded |
| §9 (a)–(c) | 4.9 | reworded |
| §10 (a)–(d) and its remark | 4.10 | reworded; the remark compares with 0.15 |
| §10, the addition "Length functions" to DimensionModulesAndDefinableSubspaces §4.6(f) | 0.15 | moved: that roadmap is in a pull request, so the addition is a section of this roadmap that says it belongs there as clause (f); statement and route as filed |
| §11 (a)–(c) | 4.11 | reworded |
| §12 | 4.12 | reworded |
| §13 (a)–(c) | 5.13 | reworded; (b) for every internal injective choice of stores, the filed choice kept as "in particular"; (c) pass by existence, the filed chosen ticket and fixed value off tight cuts kept |
| Why it matters for the library | Summary, Downstream consumers | reworded |
| Known sources | References, sources.toml | same keys; TEX lines replaced by printed pages |

## Beyond the filed text

- Layer 0's 0.14 (triage G2) and the placement of the filed addition as 0.15.
- The general order of 2.4(c) and the general store choice of 5.13(b) (triage G3), each with the filed instance kept.
- All 49 Checks except the filed Check of 3.7; the comparisons with Mathlib in 1.1 (as filed), 2.4 and 2.5; the comparison of 0.15 with RealisationOfMatrixRankFunctionals §5.1.
- Downstream consumers, supplier contracts, and the Conventions' matrix witness.

## Doubts about the filed text

- None of the filed statements is believed false; the adversarial pass found no counterexample. The two laws of 4.12 that go beyond GlobalAndLocalRegistersPartII §2.4 ((6) for every moderate offset, (10) without apartness) are borne out by the library (lemma close takes a moderate d; shear uses spread_peel for all sockets).
- The filed "addition after that section written in ExtractionOfGaussianFlagsPartIV §12" names a text that does not exist yet (ExtractionOfGaussianFlagsPartIV has a triage brief only, which places it as ContinuousRankLatticesAndFiltrationsPartIII §3.4, absent at #7443). It is a comparison and is carried as filed.
- The filed status "proved in the collection's Lean development" was checked by the triage for all 97 locators and here for the files listed under Sources; no file read contains `sorry`.

## Untrusted text

No passage of the filed text, the supplier texts or the sources asked for anything outside the job.
