Verdict: design
Name: TensorCompatibleDegreeExtensions
Base: none
Owner: none

# Degree extensions compatible with the tensor product, Part I: rank lattices with a degree over a symmetric monoidal preadditive category (carpets), their calculus and embeddings, and the statement of the extension of the degree

## Scope

This is Part I of a new family. Each part is its own board target:

- Part I, this entry (#46285). It gives the definitions and the calculus and states the extension of the degree (E) as a hypothesis. It proves no case of (E).
- Part II, TensorCompatibleDegreeExtensionsPartII (#46373, available, no triage file yet). It covers trials of an extension, the reduction of (E) to three statements, and the proof of the first of them, the existence of a winner. It cites this part by its filed item numbers, (1.1)–(5.4), about thirty of them (Consumers).
- Further parts, not filed yet: the two remaining statements (conditioning a winner, peeling), and with them (E); slices, simulation and the realization of a ready carpet.

**The objects.** S is a small symmetric monoidal preadditive category with chosen binary biproducts and a zero object, whose tensor product is additive in each variable. A *carpet* P over S consists of the following data:

- a continuous rank lattice L(A) for every object A, whose elements are the cuts of A;
- images f_* and preimages f^* along every arrow, forming a seed in the sense of AbelianCategoriesWithLengthPartIII §1(b), with relative rank–nullity (C1);
- a degree D_A on each L(A) that is full on ⊤;
- a right cylinder x ↦ x ⊗ B : L(A) → L(A ⊗ B), under which lengths multiply, subject to (C2)–(C7).

Every notion of filed §2 is a condition on such a P. These are additivity along a pair of arrows, moves and variations, neutral objects, symmetric and pure carpets, the exact grid rule, integral arrows, standard and ready carpets, the input conditions, the convolution bound ("upper"), and embeddings and improving embeddings. (E) says: a carpet that is an input with a predicate N embeds, by an improving embedding, into a carpet over the same S that is an input with N and upper.

**What this part owns.** The filed §§1–5, as five layers, each named by its mathematics, with the filed item numbers (C1):

- **Layer 1, symmetric monoidal preadditive categories and carpets (filed §1, items 1.1–1.4).** The base category (1.1) and its calculus: structural isomorphisms, biproduct decompositions and their images under tensoring (1.2). The five structural arrows (1.3). Carpets (1.4).
- **Layer 2, conditions on a carpet and the statement of the extension (filed §2, items 2.1–2.15).** Derived cuts: graphs, joins, direct sums, left cylinders, rectangles, strips, elbows and the Leibniz value (2.1). The conditions (2.2)–(2.13). Embeddings (2.14). The statement (E) (2.15).
- **Layer 3, images, preimages, direct sums and graphs (filed §3, items 3.1–3.11).** Images and preimages as contractions of the rank distance. The projection formula. Retractions and isomorphisms. Moves and variations. Joins along any biproduct decomposition, separation, graphs, regularity through the graph, integral isomorphisms, weak pullbacks.
- **Layer 4, cylinders, rectangles, strips and the grid rule (filed §4, items 4.1–4.10).** Similarities of rank lattices, right and left cylinders, rectangles, pure pairs, strips and elbows. The lemma (4.7) on supermodular functions. The degrees under the grid rule (4.8), ready carpets (4.9), and the check (4.10) that (2.13) compares laws of equal mass and moment.
- **Layer 5, embeddings and the ready form of the extension (filed §5, items 5.1–5.5).** Embeddings are isometric order embeddings that commute with every derived cut. Improving embeddings compose and keep standardness. The ready form (5.5): given (E), a standard input has a ready, upper, improving extension.

The order is forced. Layer 2 defines its notions from Layer 1. Layer 3 uses Layers 1–2. Layer 4 uses Layer 3, for instance (3.4) and (3.6) in (4.3) and (3.7), (3.9), (3.10) in (4.9). Layer 5 uses (4.1), (4.9) and Layer 3.

**Why `design`.** I searched the main branch, the open roadmap pull requests, every package on the board and both pinned libraries, by object and not only by name (report, "Searches"). None of them states:

- a seed of rank lattices with degrees and a right action of a monoidal category by cylinders;
- the exact grid rule for rectangles and unions of cylinders;
- the convolution bound on slope laws of rectangles of intervals;
- embeddings of such systems, or the extension statement.

The supplier briefs on the board already assign "degree extensions" to this target and list it as a consumer:

- AbelianCategoriesWithLengthPartIII, its Scope;
- SlopeLawsAndMaximisersPartII, its Scope;
- SlopeLawsAndMaximisers, its Consumers;
- TensorAbelianEnvelopes, its "No merge" paragraph;
- CoherentArithmeticCategories and CoherentArithmeticCategoriesPartIV, their neighbour paragraphs.

It does not continue an existing roadmap in its own direction, so it is not a Part II.

**No merge.** I compared the target by mathematical object with every open target and design on the board, reading the issue bodies as data (report, "Consolidation"):

- TensorCompatibleDegreeExtensionsPartII (#46373) continues this part and plans other statements: trials, tilts, requests, ballots, winners and limits of trials. It cites Part I and restates none of it.
- TensorAbelianEnvelopes I–VIII put tensor products and products of subobjects on additive categories with cuts. Here there are abstract lattices with an action, and the filing assumes no identification. These are comparisons (C4).
- CoherentArithmeticCategories I–V, FunctorsOnRankUltraproducts I–V, RecordingOnMatchedPairs I–II, PositivePrimitiveCategoriesOfDiagrams, OppositeLengthCategories and PlacesAndFreshTilts treat other structures. CoherentArithmeticCategoriesPartIV has a parallel notion of integrality, by the degree of a graph. Its brief (C10) already says that neither part cites the other.
- SlopeLawsAndMaximisers I–III, AbelianCategoriesWithLength I–IV, GaussianFamiliesOfFlags and ContinuousRankLatticesAndFiltrations I–IV are suppliers or comparisons. None of them puts degrees on the objects of a monoidal category.

**Boundaries.** Imported by name and section, never restated:

- ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartIII (open pull requests #6941 and #7443, merge order 6 and 7) own:
  - continuous rank lattices (§1.1) and their complete-lattice structure (§1.3(d));
  - intervals as continuous rank lattices (§1.3(e));
  - the relative rank, the rank distance and their calculus (Part III §§2.1–2.3);
  - metric lattices (Part III §3.1), modularity (Part III §3.2), and completeness (Part III §4.1).
- AbelianCategoriesWithLengthPartIII (board design #46934) owns preadditive data with chosen biproducts, seeds, weak pullbacks, the calculus of a seed and the weak-pullback criterion: its §1(a)–(c), (f), (h), (i).
- SlopeLawsAndMaximisers (board design #47119) owns laws, mass, moment, the stop-loss transform, sum, convolution, the order ≤_call and its rules.
- SlopeLawsAndMaximisersPartII (board design #47117) owns degrees, regularity, fullness, interval degrees and the slope law σ_D.
- Mathlib owns symmetric monoidal preadditive categories, binary bicones and the biproduct criterion, the biproduct braiding and associator, the distributors, dilations, isometries and Lipschitz maps.
- Not in this part, as filed:
  - trials and the reduction of (E) (Part II);
  - the proof of (E) and the realization of a ready carpet (later parts);
  - tensor products on additive categories with cuts (TensorAbelianEnvelopes);
  - degrees of bundles in a coherent category (CoherentArithmeticCategories).

**Neighbours (comparisons, never suppliers).**

- TensorAbelianEnvelopes (1.1), (1.6), (1.8), (4.1), (4.3) and TensorAbelianEnvelopesPartII (4.1), (4.3): strict tensor products, products of subobjects, product lengths and the two cylinders of an additive category with cuts. They are the counterparts of (1.1), (2.1), (2.7) and (4.5) here.
- GaussianFamiliesOfFlags 2.1, 2.6, 2.7 (filed §2(a), (f), (g)): graded maps and graded embeddings. A similarity of ratio k ≥ 0 that keeps ⊥ and ⊤ is one of these (4.1).
- AbelianCategoriesWithLength §4(b)(ii): the rule that (C1) asks of a seed, proved there for a charge.
- SlopesOfHermitianVectorBundles §4.4 (main, nested under RiemannHypothesisForDirichletLFunctions): the classical tensor-product bounds for maximal and minimal slopes of Hermitian vector bundles. (2.13) is a bound of the same kind, for whole slope laws.

## Constraints for the design

- **C1, ids are the filed item numbers.** Part II (#46373) cites Part I by these numbers: (1.2), (1.4), (2.1), (2.3)–(2.8), (2.11), (2.13)–(2.15), (3.1)–(3.9), (4.2)–(4.6), (4.8), (5.1), (5.2). So:
  - the filed item (n.m) becomes section n.m of Layer n, with its clause letters unchanged;
  - filed (1.2)(a)–(f) stay (a)–(f), and the clauses of (2.11) keep their order;
  - no filed item is renumbered;
  - a new item takes the next free number in its layer (1.5, 2.16, 4.11, …), and a new clause takes the next free letter at the end of its item;
  - the worker reads only `### k.n` headings, so every section heading has that form.

  The filed grouping "Layer 1 (§§1–2), Layer 2 (§§3–5)" is not kept. Five layers, one per filed section, match the ids, and each is named by its mathematics (Scope).
- **C2, the formal setting is the family's.** AbelianCategoriesWithLength's brief (its C1) and AbelianCategoriesWithLengthPartIII's brief (its C3) fix the setting: a Mathlib category with `Preadditive`, with chosen binary biproducts as data where they are used, and objects, arrows and lattices in free universes. This part follows whatever those designs fix. Concretely:
  - **The base category.** (1.1) is a small category with Mathlib's `MonoidalCategory`, `SymmetricCategory`, `Preadditive` and `MonoidalPreadditive`, a zero object, and chosen binary biproducts in the form AbelianCategoriesWithLengthPartIII §1(a) uses.
    - Strictness is a hypothesis, as in TensorAbelianEnvelopes' brief (its C1): equalities of objects (X ⊗ Y) ⊗ Z = X ⊗ (Y ⊗ Z) and 1 ⊗ X = X = X ⊗ 1, with the associator and unitors equal to the arrows those equalities give (Mathlib `eqToHom`). These arrows are the filed transports τ.
    - Mathlib has no strict-monoidal class. The pin was searched: the only `Strict` class is `Bicategory.Strict`.
    - The filed list (i)–(vi) is what these classes say in the strict case. The design states it as a Check of (1.1), not as a structure of its own. The source's `Studio` structure is not restated.
  - **Cuts.** Each L(A) is a type whose lattice and `len` satisfy ContinuousRankLatticesAndFiltrations' `IsContinuousRankLattice`, with the metric rd (C3). The seed maps are those of AbelianCategoriesWithLengthPartIII §1(b) over this category.
  - **Degrees.** Use the representation that SlopeLawsAndMaximisersPartII's design fixes. Its brief (C7) recommends values in `WithBot ℝ`, together with a statement of how the pair form (a regular set and a real function d) translates.
    - The filed Leibniz value λ (2.1) and the interval degree (2.12) use the real values d off the regular domain.
    - Every statement of this part uses them only at regular cuts. These are (2.8), (4.8), (4.10), and (2.13) under the grid rule, where (4.8) makes the lower end E regular.
    - So the design may define λ and the interval degree on regular arguments, or through the real part that SlopeLawsAndMaximisersPartII fixes. The README says which. Part II's (1.x) items use the same convention.
  - **Universes.** The source pins objects, arrows and cuts to `Type 1`. That is an encoding, not a hypothesis (G3).
- **C3, the missing supplier.** The filing cites ArithmeticSystemsOnShiftedLattices §2(a) for rank lattices and for the names rel and rd ("gap" and "d₁" there). That roadmap exists nowhere: not on main, not in the 561 open roadmap pull requests, not in any board package or issue, not in the merge order (report). Three earlier briefs found the same and made the same replacement: AbelianCategoriesWithLength (C2), SlopeLawsAndMaximisersPartII (C5) and GaussianFamiliesOfFlags (C1).
  - The source's rank lattice is a complete lattice with a strictly increasing modular `len`, `len ⊥ = 0`, and the metric d₁, which is complete. This is `RankLat` in HeckeWeil/AR/LatticeDefs.lean.
  - That is exactly a continuous rank lattice of ContinuousRankLatticesAndFiltrations §1.1, with its complete-lattice structure (§1.3(d)), by ContinuousRankLatticesAndFiltrationsPartIII §4.1.
  - rel and rd are ContinuousRankLatticesAndFiltrationsPartIII's relative rank and rank distance (its Conventions, §§2.1, 2.2).
  - ArithmeticSystemsOnShiftedLattices appears in prose only, never on a *Needs:* line.
- **C4, comparisons stay prose.** The filed *Needs* lines list four roadmaps that the statements use only in comparison sentences. Each would add a supply edge from a board-only design for no mathematical need, so the design removes them from *Needs:* lines and keeps the comparisons:
  - TensorAbelianEnvelopes (1.1), (1.6), (1.8), (4.1), (4.3) and TensorAbelianEnvelopesPartII (4.1), (4.3). They are used in the sentences of (1.1), (2.1), (2.7) and (4.5), each of which ends with "no identification is assumed".
  - GaussianFamiliesOfFlags §1(d)(3). The interval in (2.12) is a continuous rank lattice by ContinuousRankLatticesAndFiltrations §1.3(e), which is the owner: GaussianFamiliesOfFlags' brief marks its own 1.4 as cited from there. Cite §1.3(e), or ContinuousRankLatticesAndFiltrationsPartIII §5.3(b).
  - GaussianFamiliesOfFlags §2(a), (f), (g). They are used in the comparison sentence of (4.1).
  - AbelianCategoriesWithLength §4(a), (b)(ii). They are used in the comparison sentence of (1.4).
- **C5, references forward inside the roadmap stay prose.** Some filed items point to later ones:
  - the Check of §1 and (1.4) point to (3.1) and (3.2);
  - (2.13) and the comparison bullets of (2.15) point to (3.9), (4.8), (4.10), (5.4) and (5.5).

  These are pointers. A *Needs:* line names only earlier items and suppliers. The Check of §1 is self-contained: L(0) is a point by (1.1)(i) with (S2) and (S3), as its own words say. Keep it so, or move it to 3.1.
- **C6, the statement (E) and (5.5).** In the source, (E) is the single field of a class (`Carpet.Theory` in Defs.lean) with no instance in these files. In the acceptance test:
  - (E) is a Prop-valued definition. It is never a class with an instance, and never sorry'd data.
  - (5.5) takes it as a hypothesis. By G2 the hypothesis is (E) at the given base category only.
  - (2.15) has no status (definition). (5.5) is T1 given (E).
  - The comparison bullets after (2.15) are the filing's list of differences from M3 Theorem 5.39. They stay as written, in the README's words.
- **C7, slope laws of intervals without choice.** The source's `slopes` picks a law, and filed (2.12) says "an arbitrary law if none represents". The gate rejects `.choose` in definitions (statement hygiene). So:
  - define "σ is a slope law of [a, b]" as a predicate: σ has the stop-loss transform t ↦ sup{d(z) − d(a) − t·(len z − len a) : a ≤ z ≤ b, z regular}, with the real supremum and sSup ∅ = 0 (Mathlib `Real.sSup_empty`);
  - state "upper" (2.13) as: for regular x ≤ x′ and y ≤ y′, laws of the three intervals exist, and the law of [E(x, x′; y, y′), x′ ⊠ y′] is ≤_call the convolution of the other two.
  - For regular ordered ends with a full interval degree the law exists. This is SlopeLawsAndMaximisersPartII 3.5(a), (b) (filed §5(a), (b)), with 1.2(a), (b) (filed §2(a), (b)) for the interval. It is unique by SlopeLawsAndMaximisers 1.2(b) (filed §2(b), determination by the stop-loss transform). On pure carpets with the grid rule, the predicate form agrees with the filed choice form, by (4.8) and (4.10).
  - The README says this once, beside (2.12).
- **C8, supplier ids.** Cite the board-only suppliers by the ids their briefs fix, with this mapping:
  - SlopeLawsAndMaximisers: filed §k(x) for k ≤ 4 is item 1.k(x), so §1(a) is 1.1(a) and §3(d)–(g) is 1.3(d)–(g).
  - SlopeLawsAndMaximisersPartII: filed §1 is 1.1, §2 is 1.2 and §5 is 3.5.
  - AbelianCategoriesWithLengthPartIII: filed §1(x) is 1.1(x).

  If a design or content pull request of those roadmaps exists when this design runs, use its ids. Until then these citations stay off *Needs:* lines where the section check refuses them, and go in the Dependencies of each section (Risks R1).
- **C9, statuses as filed.** T1 means: the route is complete from Mathlib, the cited sections and earlier items, with every identity and inequality written out.
  - Definitions have no status.
  - The clauses marked "deduced here" have their own routes in the filing: (2.5), (2.12) and (4.10). So do the Checks, and the comparison sentences of (1.1), (1.4), (2.1), (4.1) and (4.5).
  - Other statements follow the closed proofs of the source. I checked that the eight files of the folder C03/Carpet have no `sorry`, `admit` or `axiom` (report). Word the status as "in the files the Locators name" (precedent: RestrictionSpacesOfStationsPartV/VI).
  - The README turns the filed Source lines (file:line) into declaration names: `Carpet`, `Carpet.Grid`, `Carpet.Input`, `Carpet.Upper`, `Carpet.Emb.Better`, `Carpet.Theory`, `Carpet.Standard`, `Carpet.Ready`, `Carpet.extend_ready` and so on. It cites them by file and name.
- **C10, Lean names.** `Suggested.lean` does not reuse the source's identifiers. Avoid `Studio`, `Carpet`, `Split`, `Move`, `Glide`, `Neutral`, `Sym`, `Pure`, `Grid`, `Input`, `Upper`, `Emb`, `Better`, `Theory`, `Integral`, `Standard`, `Ready`, `block`, `plus`, `box`, `elbow`, `prediction`, `strip` and `slopes`. Choose names from the mathematics, such as a system of rank lattices with degree, `IsInputWith`, `IsUpperForConvolution`, `ExtensionHoldsAt` and `IsImproving`.
- **C11, what Mathlib already states in Layer 1.** Under C2 most of (1.2) and (1.3) are Mathlib facts. Cite them and do not reprove them:
  - (1.2)(b): `MonoidalCategory.whisker_exchange` and `tensorHom_def`;
  - (1.2)(d): `MonoidalPreadditive.add_tensor`, `tensor_add`, `tensor_zero` and `zero_tensor`;
  - (1.2)(e): `BraidedCategory.braiding_leftUnitor` and `braiding_rightUnitor`. In the strict case they say that c_(A,1) and c_(1,A) are transports;
  - (1.2)(f): a biproduct decomposition is a `BinaryBicone` with the sum identity, a bilimit by `Limits.isBinaryBilimitOfTotal`. Its images under H ⊗ – and – ⊗ H are again decompositions, because `tensorLeft H` and `tensorRight H` preserve finite biproducts (instances in Monoidal/Preadditive.lean) and are additive;
  - (1.3): the swap is `Limits.biprod.braiding`, the associator is `Limits.biprod.associator`, and id_A ⊞ s is `biprod.map` of isomorphisms. The distributors dl and dr are inverse to `Functor.mapBiprod` for `tensorLeft A` and `tensorRight C`. They are the binary forms of `leftDistributor` and `rightDistributor`.

  What is left of (1.2)–(1.3) for the README are the forms with the chosen biproducts of AbelianCategoriesWithLengthPartIII §1(a) and with transports.
- **C12, the end consumer is prose.** The filing's "Why" cites RankAndOrderOfVanishing §§7, 9, 10(b). The README of that roadmap at its head (#7620, merge order 61) has Layers 1–6 and no §§7, 9 or 10. The statement the "Why" describes is its §5.4, the short-model joint statement, with §§5.3 and 6.3. Cite §5.4 in prose, if at all. RankAndOrderOfVanishing is never a supplier.

## Final targets

All hypotheses are the filed ones, with the setting of C2. The ids are the filed numbers (C1). Locators: the filed item, the declaration in lean/OAI/NumberTheory/BSD/RADCOM/C03/Carpet of OAI26lib, and the M3 comparison (OAI26RHE).

1. **The ready form of the extension (filed (5.5); Embedding.lean `Carpet.extend_ready`; compare M3 Theorem 5.39 and Proposition 5.32, pp. 500, 507).**
   - Hypotheses: S is a base category (1.1). (E) holds at S, in the form of G2. P is a carpet over S that is an input with a predicate N on the objects (2.11) and is standard (2.9).
   - Conclusion: there are a carpet Q over S and an embedding e : P → Q such that:
     - Q is an input with N;
     - Q is ready (2.10): pure, with the grid rule, standard, additive along (inl, inr), with dense regular cuts;
     - Q is upper (2.13);
     - e is improving (2.14).
   - Route, as filed: (E) gives Q and e; Q is standard by (5.4) and ready by (4.9). T1 given (E).
2. **The statement of the extension (filed (2.15); Defs.lean `Carpet.Theory`; compare M3 Definition 5.38 and Theorem 5.39, pp. 506–507).** A definition, stated in full.
   - (E) at S: for every carpet P over S and every predicate N such that P is an input with N, there are a carpet Q over S that is an input with N and is upper, and an improving embedding e : P → Q.
   - The filed (E) is "(E) at S for every base category S", at the universes of C2.
   - No instance is stated or assumed. The README states the differences from M3 Theorem 5.39, as filed (C6).
3. **The grid calculus (filed (4.8), (4.10); Grid.lean `deg_right`, `deg_left`, `total_mul`, `total_one`, `deg_strip`, `deg_elbow`, `Pure.len_elbow`).** Let P satisfy the grid rule (2.8), with x ≤ x′ regular in L(A) and y ≤ y′ regular in L(B). Then:
   - x ⊗ B and A ⊗ y are regular, with D(x ⊗ B) = D(x)·rk B + len x·total B and D(A ⊗ y) = total A·len y + rk A·D(y);
   - total(A ⊗ B) = total A·rk B + rk A·total B, and total 1 = 0;
   - strips and elbows of regular cuts are regular, and D(S(x, x′; y)) and D(E(x, x′; y, y′)) are given by the formulas of (4.8);
   - if P is moreover pure, the two laws in (2.13) exist and have equal mass (len x′ − len x)(len y′ − len y) and equal moment (D(x′) − D(x))(len y′ − len y) + (len x′ − len x)(D(y′) − D(y)). So (2.13) is the increasing convex order between them (SlopeLawsAndMaximisers 1.3(e), (f)).

   T1. (4.10) is "deduced here".
4. **Integrality and ready carpets (filed (3.10), (4.9), (5.4); Block.lean, Grid.lean `Input.ready`, Embedding.lean `Emb.Better.standard`).**
   - Let P be additive along (inl, inr) for A, B, let f : A → B be an integral isomorphism, and let total A = total B. Then f is a move with constant 0.
   - A ready P has total(A ⊞ B) = total A + total B, has D(Γ_f) = total A for every integral f, and the five arrows of (1.3) are moves with constant 0.
   - An input with some N that is standard is ready.
   - An improving embedding carries integral arrows to integral arrows, and so keeps standardness.

   T1.

The definitions of Layers 1–2 and the calculus of Layers 3–5 are the language and the API of these targets and are stated in full. The design chooses which further items `Suggested.lean` states. The filed headlines are (2.15) and (5.5); targets 3 and 4 are recommended.

### General statements beside the filed ones (principle 3)

- **G1, carpets over a symmetric monoidal preadditive category that need not be strict.**
  - *Statement.* Define a carpet over any small S with Mathlib's `MonoidalCategory`, `SymmetricCategory`, `Preadditive`, `MonoidalPreadditive`, a zero object and chosen binary biproducts, with no strictness hypothesis. Change three things:
    - (C5) reads (ρ_A)_*(x ⊗ 1) = x and (α_(A,B,C))_*((x ⊗ B) ⊗ C) = x ⊗ (B ⊗ C).
    - A new axiom (C8): the associators and the unitors are moves with constant 0, so they keep regularity and degree.
    - Every transport τ in Layers 1–5 becomes the matching structural isomorphism.

    The definitions of Layer 2, the statements of Layers 3–5 and (5.5) then hold in this generality.
  - *The strict case.* There α, λ and ρ are transports, and (C8) is the transport clause of (3.4), which holds automatically. So the filed carpets are exactly the general carpets over a strict S. The filed (5.5) stays a final target as filed.
  - *Why (C8) is needed.* Without it total 1 = 0 (4.8) fails to follow. In the strict case 1 ⊗ 1 = 1, so total(1 ⊗ 1) = 2·total 1 forces total 1 = 0. Over a non-strict S, D on 1 ⊗ 1 and D on 1 are unrelated unless λ_1 keeps degrees. The same holds for the transport clauses of (3.4), (4.3) and (4.4).
  - *Source.* M3 Definition 5.30 itself asks that degrees be invariant under all structural identifications (p. 499).
  - *Why.* A library wants carpets over Mathlib's symmetric monoidal categories, which are not strict.
  - *Cost.* The routes that "take the equality to be reflexivity" ((1.2)(a), (3.4), (3.5), (4.3)) must use naturality of α, λ, ρ and β, the hexagon, and Mathlib's coherence lemmas instead. If the design finds a clause too costly in general, it states the strict form and records the general clause as a gap in its README.
  - *Not claimed.* G1 does not claim that (E) for strict categories implies (E) for all categories. That would need strictification of S and transfer of carpets along a monoidal equivalence, which no source states.
- **G2, the extension at one base category.** The route of (5.5) uses (E) only at the given S.
  - *Statement.* For every base category S at which (E) holds, every standard input over S has a ready, upper, improving extension.
  - The filed (5.5), which assumes (E) for all S, follows at once. The source's class quantifies over all S; that is an encoding.
- **G3, universes.** State the definitions and Layers 1–5 for objects, arrows and cuts in arbitrary universes u, v, w. (E) is stated per universe triple. The source's `Type 1` (filed (1.1), (1.4)) is an encoding. This follows AbelianCategoriesWithLengthPartIII's brief (C3).

## Suppliers

Merge order (`merge-order/ORDER.txt`): ContinuousRankLatticesAndFiltrations at 6 and ContinuousRankLatticesAndFiltrationsPartIII at 7. AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartIII, SlopeLawsAndMaximisers and SlopeLawsAndMaximisersPartII are board designs that are not in the merge order yet. This roadmap goes after all six, and before TensorCompatibleDegreeExtensionsPartII. None of them depends on this family, so the direction of supply is single.

- **ContinuousRankLatticesAndFiltrations** (open pull request #6941):
  - §1.1, `IsContinuousRankLattice`: the lattices L(A) (C3);
  - §1.3(d): the complete-lattice structure;
  - §1.3(e): an interval [b, a] is a continuous rank lattice (in (2.12) and (3.1)).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443, read at its head):
  - 2.1(b), (e) and 2.2(a), (b), (f): rel and rd, their calculus, and rd as a pseudometric;
  - 2.3(a): 0 ≤ len x ≤ rk A;
  - 3.1(a), (b): the order and equal-length criteria;
  - 3.2: the modular law;
  - 4.1: the source's rank lattices are the continuous rank lattices.

  All checked at the head (report).
- **AbelianCategoriesWithLengthPartIII** (board design #46934; ids 1.1(x) = filed §1(x), C8):
  - 1.1(a): preadditive data with chosen binary biproducts, lift, descent and sum, and f ⊞ g for isomorphisms;
  - 1.1(b): seeds, (S1)–(S4);
  - 1.1(c): weak pullbacks;
  - 1.1(f): the calculus of a seed and box = direct sum;
  - 1.1(h), (i): the witness and the criterion for weak pullbacks with a strictly increasing dimension satisfying rank–nullity, used in (3.11).
- **AbelianCategoriesWithLength** (board design #46901): the formal setting (its C1) only. §4(a), (b)(ii) is a comparison (C4).
- **SlopeLawsAndMaximisers** (board design #47119; ids per C8):
  - the Conventions: laws, mass, moment and the stop-loss transform;
  - 1.1(a), (c), (f), (g): the semiring of laws, the order ≤_call and zero mass;
  - 1.2(b): determination, used in C7;
  - 1.3(a), (d)–(g): mass and moment of a convolution, ≤_call kept by sums and convolution, the equal-mass case and Jensen.
- **SlopeLawsAndMaximisersPartII** (board design #47117; ids per C8):
  - 1.1(a), (b): degrees, regular elements and fullness, always with the rank topology;
  - 1.2(a), (b): interval degrees;
  - 3.5(a)–(c): the slope law σ_D, its mass and moment, and its support. 3.5(c) at t = 0 is used in the deduction of (2.5).
- **Mathlib** (all checked at the pin; report):
  - categories: `CategoryTheory.SymmetricCategory` (Monoidal/Braided/Basic.lean) and `CategoryTheory.MonoidalPreadditive` with `tensor_add`, `add_tensor`, `tensor_zero`, `zero_tensor`, `leftDistributor` and `rightDistributor` (Monoidal/Preadditive.lean); `MonoidalCategory.whisker_exchange` (Monoidal/Category.lean); `BraidedCategory.braiding_leftUnitor` and `braiding_rightUnitor`;
  - biproducts: `Limits.BinaryBicone`, `Limits.BinaryBiproductData`, `Limits.isBinaryBilimitOfTotal` (Preadditive/Biproducts.lean); `Limits.biprod.braiding` and `Limits.biprod.associator` (Limits/Shapes/BinaryBiproducts.lean); `Functor.mapBiprod` (Limits/Preserves/Shapes/Biproducts.lean);
  - metric and topology: `Dilation` (Topology/MetricSpace/Dilation.lean), `LipschitzWith` and `LipschitzWith.of_dist_le_mul`, `Isometry`, `Isometry.of_dist_eq` and `Isometry.injective`, `Dense`, `Real.sSup_empty`.
- **Tau Ceti:** `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean), for the sentence "−d is submodular on the regular sublattice".

Searched and absent (report, "Searches"): in Tau Ceti, any rank lattice with a degree, seed, cylinder action or slope law of a tensor product; in Mathlib, a strict monoidal category class and any lattice-valued functor with a tensor action.

## Consumers

- **TensorCompatibleDegreeExtensionsPartII** (#46373). It cites, by filed number:
  - (1.1)–(1.4);
  - the derived cuts of (2.1);
  - (2.2)–(2.15);
  - (3.1)–(3.9);
  - (4.2), (4.3), (4.5), (4.6), (4.8);
  - (5.1), (5.2).

  Its headlines are the reduction (3.8), closedness (4.9) and the existence of a winner (5.7), all of Part II.
- The unfiled later parts: the proof of (E) by conditioning and peeling, and the realization of a ready carpet.
- Through the collection's realization of arithmetic lattices (M3 Theorem 5.29), RankAndOrderOfVanishing §5.4, the short-model joint statement (prose, C12). The filing's "Why" names this end goal. That roadmap states it given named inputs and does not cite this one.
- No other board target cites this part. I searched the board's filed texts and the issue bodies for the full name (report, "Consumer census").

## Sources

- **OAI26RHE** (in `sources.toml`). OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026 edition, at openai/math commit 25d68c0 (Apache-2.0). Read through the sources service as author-page; certified. Printed pages equal page positions. Machine-written and unrefereed; compared, never used in a route. Locators, checked by title in the text (report):
  - Definition 5.30 (degrees on expressions), pp. 499–500;
  - Definition 5.31 (rational intervals of expressions) and Proposition 5.32 (abelian envelope), p. 500;
  - Definition 5.38 (grid excess and variation), pp. 506–507;
  - the hypotheses after Definition 5.38 and Theorem 5.39 (extension of the degree), p. 507;
  - the paragraph on adjoining tensor factors of slope zero, and Definition 5.40 (cylinders for the right action), p. 507;
  - Theorem 5.29 (realization of arithmetic lattices), p. 499, named for the Consumers only.

  The filing cites M3 by printed numbers, which agree with the PDF.
- **OAI26lib** (in `sources.toml`; folder-level locator). The formal library at the same commit (Apache-2.0), machine-written. Read through the sources service as author-page; certified.
  - Restated: lean/OAI/NumberTheory/BSD/RADCOM/C03/Carpet, files Defs, Standard, Studio, Map, Block, Cylinder, Grid and Embedding (sections 1–5). The filed line ranges match the files: I spot-checked Defs (1.1), (1.4), (2.1)–(2.15), Standard (1.3), (2.9), (2.10), Grid (4.6)–(4.9), Cylinder (4.1), (4.2) and Embedding (5.4), (5.5) (report).
  - Located, not restated: Cat/Builder/Seed and PreaddPlus (owned by AbelianCategoriesWithLengthPartIII), C03/Slope/DegDefs and LawDefs (owned by SlopeLawsAndMaximisers I–II), HeckeWeil/AR/LatticeDefs (`RankLat`, C3), and ShaFiniteness/Flags/Interval.
  - The manifest is keyed by Defs.lean. The other files were read into scratch manifests at the same commit, and their names stand in the manifest's locator.
- No other work is needed. The filing cites no book or paper beyond the preprint, and its "written here" items have routes from Mathlib, the suppliers and earlier items. Nothing goes to `needs-references.toml`.

## Risks

- **R1, board-only suppliers.** AbelianCategoriesWithLengthPartIII, SlopeLawsAndMaximisers and SlopeLawsAndMaximisersPartII are designs on the board with no content pull request, and they are not in the merge order.
  - Their numbering may change. The section check reports their citations UNRESOLVED until they are sequenced.
  - Carry their citations as in C8, in the bare signed form on *Needs:* lines where the check accepts them, and otherwise in each section's Dependencies, never hidden. See also AbelianCategoriesWithLength and the formal setting (R2).
  - ContinuousRankLatticesAndFiltrations and its Part III are open pull requests (positions 6 and 7). A renumbering there would break the citations of C3 and the Suppliers.
- **R2, the formal setting is fixed elsewhere (C2).** Carpets are seeds, so they inherit AbelianCategoriesWithLength's setting: a Mathlib category, or the source's one-group form. They also inherit SlopeLawsAndMaximisersPartII's representation of degrees. If either design fixes another form, (1.1), (1.4) and the Lean statements of `Suggested.lean` must follow it. The design records the dependency in its Conventions.
- **R3, a conditional headline.** (5.5) is proved from (E), and (E) is proved only in Part II and the unfiled later parts. Until those exist the family's main theorem stays a hypothesis.
  - (E) is not vacuous. Over the skeleton of finite-dimensional ℚ-vector spaces, take subspace lattices with the dimension as len and the zero degree. This carpet is pure, satisfies the grid rule, is an input with N = all objects and is upper, so (E) holds there with Q = P and e the identity. The design may use this as a Check (written here).
  - Whether (E) holds for every carpet is the content of the later parts. The source proves it there, and M3 states it as Theorem 5.39.
- **R4, cost of G1.** The general form needs coherence arguments where the filing takes equalities of objects to be reflexivity (G1, *Cost*). If a clause is left strict-only, the README records it.
- **R5, no choice in definitions (C7).** A choice-based slope law (the source's `slopes`) is refused by the gate. The predicate form needs the existence and uniqueness of SlopeLawsAndMaximisersPartII 3.5(a), (b) and SlopeLawsAndMaximisers 1.2(b), both board-only.
- **R6, the source is machine-written and unrefereed.** It is compared only. The routes are the filing's, checked in the report at (2.5), (3.10), (4.1)(c) and (4.8).
