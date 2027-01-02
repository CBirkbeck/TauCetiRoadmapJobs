Verdict: part-ii
Name: GrowthBoundsAndRankEstimatesForDepthMatricesPartII
Base: GrowthBoundsAndRankEstimatesForDepthMatrices
Owner: none

## Scope

This is Part II of the four-part roadmap GrowthBoundsAndRankEstimatesForDepthMatrices. It
continues the base in the direction the base's own Summary and Downstream consumers announce:
the base supplies uniform growth classes, finite fibres and gradings, and this part uses them to
bound sums and products of matrices of arrows along chains. Parts III and IV are not filed yet.

The base is not on main, not in an open roadmap pull request and not in the merge order. It is the
design DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices (board job #50401). Its README and
plan are in board pull request #50421 (head d9bbf43), under
`packages/GrowthBoundsAndRankEstimatesForDepthMatrices/design/`. That design numbers its
sections k.n with n the filed §n: 1.1–1.6, 2.7–2.12, 3.13–3.15. This part cites it by those ids
(see Suppliers).

Nothing on main, in an open roadmap pull request, on the board or in the pinned libraries owns
the objects of this part. The search is in the report. The part is general mathematics over an
arbitrary category, preadditive or linear where a clause says so. It owns five layers, as filed;
the order is the one the dependencies force.

- **Layer 0: matrices of arrows (filed §§1–5).**
  - Composites of finite chains of arrows, read as the arrow from first to last object of
    Mathlib's `CategoryTheory.ComposableArrows`, with powers, zero factors and scalars (§1).
  - Matrices F : X → Y between arbitrary families of objects, with entries F(y, x).
  - Composites, summable pairs and triples, and the chosen-sum product F·G under (T), which
    needs only topologized Hom sets of a preadditive category.
  - Bilinearity and the two bracketings under (TP): Hausdorff topological Hom groups, with
    composition continuous in each variable.
  - Paths, path terms, path-summable chains and the path expansion of an iterated product
    (§2(d), a general statement).
  - Coordinate, restriction, mask and finite-sum matrices (§2(e), a general statement).
  - Entrywise change of coefficients along a functor (§3).
  - Conjugation by diagonal isomorphisms and by unit families, with the exponential gauge as an
    instance (§4).
  - Depth shapes, depth sequences and formats of families of shapes, as an application of the
    base's gradings (§5).
- **Layer 1: weight systems (filed §§6–7).**
  - The tagged, weighted predicate S(u, r, w) on families of arrows, and its twelve laws.
  - The linear law, and the reindexing relation between two universes.
  - The consequences of the laws: support, finite sums, scalars, and small arrows.
- **Layer 2: labels (filed §§8–10).**
  - Labels (a, b, K), the support function s_l and the penalty φ_l.
  - The order, join and product of labels. The associativity of semidirect products of
    semigroups is a general statement (§8(c)).
  - Chain bounds and the chain label. The iterated semidirect product is a general statement
    (§9(a)).
  - The penalty along a chain (§9(b)).
  - Regular families of labels and the excursion bound (§10).
- **Layer 3: depth weights (filed §§11–13).**
  - D_S(u, l, r, w), bounds B_S(l, r), propagators and delays.
  - Transfer between weight systems, the rules for depth weights, and finite covers.
- **Layer 4: paths and chains (filed §§14–17).**
  - The radius grading and the slack grading of paths.
  - Path terms and sums over arbitrary sets of paths.
  - The chain estimate, powers and pairs.

Section ids. The base's convention gives ids k.n with n the filed §n: 0.1–0.5, 1.6–1.7, 2.8–2.10,
3.11–3.13, 4.14–4.17, lettered clauses as filed. Consumers' citations such as "Part II §17(b)" then
map to 4.17(b) by their minor number. Filed §18 (comparison with the manuscripts) becomes the
unnumbered section "What the manuscripts state" and states nothing. Filed §19 (vertex and edge
indexing of finite chains, and their composite) is a set of definitions that §§1–2 already use. The
dependencies put it before §2, so it goes into the Conventions or the opening of 0.1, not at the end.

What this part does not own:

- **The base's words.** It cites, and does not restate, ℓ, allowances, the polynomial (Pol) and
  moderate (Mod) classes with their rules, finite fibres and covers, and gradings. These are the
  base 1.1, 1.3 and 3.13.
- **Tame systems.** The base 1.6 marks object and morphism families in a preadditive category, with
  no tag and no weight. The weight systems of §6 are a different object. They carry a tag in an
  additive join-semilattice, a real weight, a chain law and a summation law. Part II does not
  restate 1.6 and needs nothing from it.
- **The category of propagators.** The first assertion of S2 Theorem 55.6 is that
  propagators, under matrix multiplication, make up an additive category. In the collection's Lean this is the file BSD/Depth/DepthCat.lean: the category
  `DCat`, the matrix weight system on it, and delayed morphisms. The filing does not list that
  file and states "no category". Every ingredient is here (§§2(b), 12(g), 16(d), 17(b), (d)). The
  family part that files DepthCat.lean owns the category and cites these sections. The same holds
  for the last sentence of S2 Theorem 55.6, on limits of products.
- **Rank bounds, projector counts and rank categories.** These are Part III. Row reconstruction is
  Part IV.
- **Finite matrices of arrows.** Mathlib's `CategoryTheory.Mat_` (with Tau Ceti's linear structure
  on it) is the finite case of §2. It is cited, not restated.
- **Neighbours, not suppliers.**
  - RelayPathsAndTimeProjections (open target #50380) §§9–10: finite matrices of signed path
    multisets over a category enriched in commutative monoids.
  - OperatorCostsGaugesAndLogVolume (design #50409) §§5–8: the concrete weight of S2
    Definition 55.2 for metric modulars, which is a candidate model of a weight system.

  Neither states a summable matrix, a weight system, a label or a depth weight.

## Final targets

Notation as filed. C is a category. (T) means C is preadditive with a topology on every Hom set.
(TP) means moreover every Hom group is a Hausdorff topological group and composition is continuous
in each variable. S is a weight system on (C, R), with R an additive commutative monoid and a
join-semilattice. Pol(u) and Mod(u) are the base's polynomially bounded and moderate families
(base 1.1(a)). For a label l = (a, b, K) with a ≤ b and K > 0:
- s_l(y) = max(e^(−a)y, e^(−b)y);
- φ_l(x, y) = −max(x − s_l(y), 0)/K.

Each headline has a closed declaration (no sorry, no axiom) in OAI26lib at commit 0364b3e, under
lean/OAI/NumberTheory/BirchSwinnertonDyer. I read the files named there, and every filed Source line
I checked lands on the declaration it names.

Headlines as filed:

1. **Penalty along a chain (§9(b)).**
   - Data: labels l_1, …, l_n (n ≥ 0) and a label m that is a chain bound of them. That is:
     - a_m ≤ a_1 + ⋯ + a_n;
     - b_1 + ⋯ + b_n ≤ b_m;
     - e^(−(a_1+⋯+a_(k−1)))·K_k ≤ K_m for every k.
   - Conclusion: for all reals x_0, …, x_n, Σ_k φ_(l_k)(x_(k−1), x_k) ≤ φ_m(x_0, x_n). For n = 0
     this says 0 ≤ φ_m(x_0, x_0).
   - Lean: BSD/Depth/Regular.lean, `Label.ChainBound.phi`; chain bounds in BSD/Depth/Label.lean
     (`ChainBound`, `chain`, `chainBound_chain`).
2. **Excursion bound (§10(c)).**
   - Data:
     - n : I → ℕ in Pol(u);
     - labels l_(i,k) (1 ≤ k ≤ n_i) regular over (i, k) ↦ u(i), that is, a, b and log K are
       polynomially bounded there;
     - reals x_(i,v) (0 ≤ v ≤ n_i), with x_(i,0) and x_(i,n_i) in Mod(u);
     - p in Mod(u) with −φ_(l_(i,k))(x_(i,k−1), x_(i,k)) ≤ p_i for all i and k.
   - Conclusion: (i, v) ↦ x_(i,v) is in Mod((i, v) ↦ u(i)).
   - Lean: BSD/Depth/Regular.lean, `Label.excursion`.
3. **Grading by slack (§15(c)).**
   - Data, for each i ∈ I:
     - a chain of depth sequences X_(i,0), …, X_(i,n_i) (only the shapes matter);
     - endpoints x_i ∈ X_(i,0) and y_i ∈ X_(i,n_i);
     - labels l_(i,k) and one more label m_i.
   - Definitions, for p in the set P_i of paths from x_i to y_i:
     - the penalty π(p) = Σ_k φ_(l_(i,k))(d(p_(k−1)), d(p_k));
     - Φ_i = φ_(m_i)(d(x_i), d(y_i));
     - the slack σ(p), the natural floor of (Φ_i − π(p))/2, which is 0 for a negative argument.
   - Hypotheses:
     - (N): n ∈ Pol(u);
     - (E): the endpoint depths are in Mod(u);
     - (M): m is regular over u;
     - the l_(i,k) are regular over (i, k) ↦ u(i);
     - the shapes of all X_(i,v) have format over (i, v) ↦ u(i).
   - Conclusion: σ is a grading of the P_i over u (base 3.13(a)). No chain bound is assumed.
   - Lean: BSD/Depth/Chain.lean, `MPath.slackGrading`, built on the radius grading of
     BSD/Depth/MPath/MPathCount.lean (`radius`, `grading`).
4. **Sums over sets of paths with fixed endpoints (§16(b)).**
   - Data: matrices F_(i,k) : X_(i,k−1) → X_(i,k), with tags r_(i,k) and weights w_(i,k).
   - Hypotheses:
     - (N), (E), (M);
     - (B): each m_i is a chain bound of (l_(i,k))_k;
     - (X): the shapes of the X_(i,0) have format over u;
     - (H): S is lawful, and the family over the pairs (i, k) is in
       D_S((i, k) ↦ u(i), l_(i,k), r_(i,k), w_(i,k)).
   - Conclusion: for arbitrary subsets s_i ⊆ P_i, the path terms τ_(F_i)(p), p ∈ s_i, are
     summable, and (Σ′_(p∈s_i) τ_(F_i)(p))_i ∈ S(u, Σ_k r_(i,k), Σ_k w_(i,k) + Φ_i).
   - Lean: BSD/Depth/Chain.lean, `DWt.subpath_series`.
5. **Matrices of path sums (§16(c)).**
   - Hypotheses: (N), (H), (M), (B) and (X), with no endpoint condition.
   - Conclusion: for arbitrary sets s_i(y, x) of paths from x to y, the matrices G_i with
     G_i(y, x) = Σ′_(p∈s_i(y,x)) τ_(F_i)(p) satisfy G ∈ D_S(u, m, Σr, Σw). In particular this
     holds for m_i the chain label of (l_(i,k))_k.
   - Lean: BSD/Depth/Chain.lean, `DWt.subpaths_bound`, `DWt.subpaths`.
6. **Chain estimate (§17(b)).**
   - Hypotheses: (TP), (N), (X), (H), (M), (B).
   - Conclusion: the iterated products satisfy (ΠF_i)_i ∈ D_S(u, m, Σr, Σw). Under (N), (X) and
     (H) alone the same holds with m_i the chain label.
   - Lean: BSD/Depth/Chain.lean, `DWt.chain_bound`, `DWt.chain`. The (TP) class is
     `IsTopCat` in TopCat.lean.

The filed general statements stay as filed. They are proved here, with no Lean declaration:
- §§1(ii), (iii);
- §2(d) and §2(e) for arbitrary families;
- §3(a), and the general statement of §3(b);
- §4 beyond its exponential instance;
- §§8(c), 9(a) (semidirect products of semigroups and their iterates).

General forms, final targets beside the filed ones:

- **G1 (universes).** The Lean puts three things in the lowest universe: the tags (`R : Type`),
  the sets J_i of law (12) (`J : I → Type`), and the index types of depth shapes (`Shape.ι : Type`).
  Index sets of families sit in a universe w fixed with the weight system (`WSys.{w}`). The design
  should state one universe convention in its Conventions, as the base did for tame systems (base,
  Conventions). It should prove the following transfer.
  - For a lawful S with index sets in universe w, the conclusion of law (12) holds for sets J_i
    in universe w graded over u, not only for J_i in the lowest universe.
  - The same holds for the finite-sum rules §§7(d), 12(f).

  Route: a grading has injective codes into ℕ (base 3.13(b)). So each J_i is equivalent to a set of
  natural numbers, graded by the transported degree (base 3.13(c)(iv)). Law (1) moves goodness
  along the equivalence of index sets, and the chosen sums correspond under the equivalence
  (`Equiv.tsum_eq`). The whole statement is new: the Lean has only the lowest-universe form.
- **G2 (acyclic graphs).** S2 Lemma 55.3(1) and the second sentence of S2 Theorem 55.6 state the
  estimate over a directed acyclic graph, not only over a chain.
  - Setting, for each i: a finite directed acyclic graph Γ_i with source s_i and target t_i, depth
    sequences X_(i,v) at its vertices, and matrices F_(i,e) on its edges with labels l_(i,e), tags
    r_(i,e) and weights w_(i,e).
  - Hypotheses:
    - the directed paths γ from s_i to t_i are of moderate number and of polynomially bounded
      length in u;
    - the shapes of X_(i,s_i) and X_(i,t_i) have format over u;
    - the edge family over the pairs (i, e) is in D_S((i, e) ↦ u(i), l, r, w), with S lawful;
    - (TP) holds;
    - m_i is a chain bound of the labels along every γ, and m is regular over u;
    - r*_i and w*_i bound, respectively, the sum of the tags and the sum of the weights along
      every γ.
  - Conclusion: the matrices Σ_γ Π_γF_i (the finite sum over γ of the iterated products along γ)
    are in D_S(u, m, r*, w*).
  - Canonical choices:
    - m_i is the join over γ of the chain labels (the hull of the delay intervals, the largest
      budget), and β when there is no path;
    - r*_i is the join of the tag sums;
    - w*_i is the largest weight sum.
  - Route: the chain estimate over the index set of the pairs (i, γ) (headline 6, with data
    reindexed by §12(a) and §10(a)). Raise labels, tags and weights by §12(a). Then the finite-sum
    rule §12(f).
  - The canonical m is regular: the chain labels are regular over the pairs (i, γ) at size u(i), so
    their endpoints and log budgets are bounded by one polynomial in |u(i)|, uniformly in γ.

  The filed §17 is the case of a path graph.

## Suppliers

All suppliers are earlier in supply order. The base is a board design, not yet on main.

**GrowthBoundsAndRankEstimatesForDepthMatrices (the base; board design #50401, board pull request
#50421).** The filing's inputs (P1)–(P5) map to the base design's ids as follows. I checked each
against its README at head d9bbf43.

- (P1) ℓ and its rules: base Conventions (Notation) and 1.1(a). The last bullet of 1.1(a) lists:
  ℓ even and nondecreasing in |x|; ℓ(x + y), ℓ(xy) ≤ ℓ(x) + ℓ(y); ℓ(exp x) ≤ 1 + |x|. The filing
  cites these as "Part I §1, Route".
- (P2) Pol and Mod: base 1.1(a), including the top-filter form through `Asymptotics.isBigO_top`.
- (P3) base 1.1(b)(i)–(vi). The base adds a clause (vii), which the filing does not use. Also base
  1.3(a) (finite fibres) and 1.3(d) (finite covers, the gluing by cases).
- (P4) base 3.13(a): grading, deg and the parameter |u_i| + ℓ(deg_i(j)). Also base 3.13(c)(i)–(v):
  regrading, reindexing, change of parameter, injections and subsets, ℕ and finite sets. G1 also
  uses base 3.13(b) (codes).
- (P5) base 1.3(c): the counts of dependent products, by `Nat.card_pi`.

The base states its growth classes and gradings for index types in every universe (base,
Conventions), which is what G1 needs.

**Mathlib (pinned).** Every declaration the filed Needs lines and Known sources name is in the pinned
Mathlib. Many are generated by `to_additive` from the multiplicative form, so grep misses them:
`HasSum.prod_fiberwise`, `HasSum.sigma`, `Pi.hasSum`, `Pi.summable`, `Pi.tsum_apply`,
`hasSum_sum_of_ne_finset_zero`, `tsum_eq_sum`, `hasSum_single`, `tsum_eq_single`, `tsum_neg`,
`Summable.tsum_add`, `HasSum.map`, `Equiv.hasSum_iff`, `Summable.map_tsum`, the additive form of
`Function.LeftInverse.map_tprod`, `tsum_fintype`, `Summable.tendsto_atTop_zero`, the additive form
of `IsTopologicalGroup.regularSpace`, and `Fin.sum_univ_succ`, `Fin.sum_univ_castSucc`. Three more
are class or structure fields: `CategoryTheory.Linear.smul_comp`, `CategoryTheory.Linear.comp_smul`
and `CategoryTheory.Functor.map_id`. `CategoryTheory.Limits.zero_comp` is in
Mathlib/CategoryTheory/Limits/Shapes/ZeroMorphisms.lean.

Mathlib's sums now carry a summation filter, written `∑'[L]`; the filed clauses use the
unconditional one, as the filing says.

Owners the filing misses:
- §4(a), (b), entrywise: `CategoryTheory.Iso.homCongr` (Mathlib/CategoryTheory/HomCongr.lean).
  It is f ↦ α.inv ≫ f ≫ β.hom, with `Iso.homCongr_comp`, `Iso.homCongr_refl`,
  `Iso.homCongr_trans` and `Iso.homCongr_symm`: exactly the entry rules of §4(a), (b).
- §4, linear form: `CategoryTheory.Linear.homCongr` (Mathlib/CategoryTheory/Linear/Basic.lean),
  the k-linear equivalence of Hom modules.
- §4(c): `CategoryTheory.Linear.units_smul_comp`.

The design should build §4 on these, not on new entrywise lemmas.

Semidirect products: Mathlib's `SemidirectProduct` is for groups acting by automorphisms only.
Neither library has semidirect products of monoids or semigroups, so the general statement of §8(c)
stays in place, as filed.

**Tau Ceti (pinned).**
- `CategoryTheory.Mat_.smul_apply` (TauCeti/CategoryTheory/Linear/Mat.lean), with the `Linear`
  instance on `Mat_ C`.
- `TauCeti.supportFunction_convexHull` (TauCeti/Analysis/Convex/SupportFunction.lean). It is
  EReal-valued and works for any bilinear pairing.

Owner the filing misses, for §8(a): `Set.realSupportFunction_segment` and
`Set.realSupportFunction_pair` (same file). The real support function of the segment between two
points is the larger of their pairings with the direction. On ℝ, with the segment between e^(−a)
and e^(−b), this is exactly s_l(y) = max(e^(−a)y, e^(−b)y). The design should cite it for the
support-function reading, beside or in place of the EReal lemma.

**Additions.** The filing asks no supplier for an addition ("No section writes an addition"). I
found none needed: every input is in the base, Mathlib or Tau Ceti.

## Consumers

No open target, design, roadmap pull request or roadmap on main cites this part yet. I searched the
board issues and packages, `open-pull-requests.md`, the merge order and main. The filing names its
consumers; none of them exists yet anywhere:
- Parts III and IV of this roadmap: Part III "uses the slack grading for its corresponding rank
  estimates";
- RankTestsAndFrameConditionsPartIII, which uses the chain estimate for products of two
  propagators;
- MomentBoundsTimeOperatorsAndPrecisionPartII–IV;
- GluingCellsAndDecayOfTheTruncatedCharacteristicPartII;
- CostsOfOperatorsAndHalfSpaceProjectorsPartIII;
- WeightedTowersAndComparisonOfGrowthLevelsPartIV;
- ClocksAndRealizationsOfPropagatorsPartII;
- the end goal, LeadingTermsOfLFunctionsOfAbelianVarieties.

The filing claims 75 family parts in all; this cannot be checked. The base's README already lists
this part under Downstream consumers, with the base ids it uses.

## Sources

All sources are in `sources.toml`, all `author-page` and certified. Nothing is missing, so there is
no `needs-references.toml`.

- **OAI26lib**: the formal library of github.com/openai/math, folder lean/OAI, at commit 0364b3e.
  This is the key and the commit the base uses. The files this part restates are identical at the
  December 31 head a2bbc6f (same blob hashes for the seven I compared). The key file is
  BSD/Depth/Chain.lean. I read 16 more files at the same commit, all without sorry or axiom:
  - BSD/Chain.lean, TopCat.lean;
  - BSD/Depth/Mat.lean, MatChain.lean, Mat/Map.lean, Mat/Rescale.lean, Biproduct.lean;
  - BSD/Depth/Shape.lean, System.lean, Defs.lean, DepthBasic.lean, Label.lean, Regular.lean;
  - BSD/Depth/MPath/MPathCount.lean, DepthCat.lean, MatSystem.lean.

  Apache-2.0, machine-written. The filed "file:line" Source lines are file lines, and those I
  checked land on the named declarations (e.g. `IsTopCat` at TopCat.lean:21, `WSys` at
  System.lean:17, `ChainBound` at Label.lean:87, `Label.ChainBound.phi` at Regular.lean:148,
  `Label.excursion` at Regular.lean:263, `MPath.slackGrading` at Chain.lean:110,
  `DWt.chain_bound` at Chain.lean:464).
- **OAI26SAC2**: OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*,
  December 25, 2026 edition, at the same commit. For the comparison section:
  - Definition 55.2 and Lemma 55.3 (p. 389);
  - the entry convention of §55.2 and Definition 55.5 (p. 390);
  - Theorem 55.6 with its proof (p. 391);
  - Corollary 55.13 (p. 394).

  Page markers equal printed pages.
- **OAI26SAC3**: OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*,
  same edition and commit: Definition 39.1 (p. 273), Lemma 39.2 and Theorem 39.3 (p. 274).

The filed "l." line numbers of the manuscripts are lines of some other extraction. They do not
match the service's text (Definition 55.2 is not near l.18305 there), and lines are not citable in a
README anyway. The design cites these items by number and printed page, as above. No book or paper
beyond the collection is needed: the standard facts enter through Mathlib and Tau Ceti.

## Risks

- **The base is a board design.** Its ids (1.1, 1.3, 3.13) come from board pull request #50421, and
  a FIX round may still change them. Every Needs citation of the base will give "no roadmap has
  that name" in `gate --sections` until the base has a README on main or in a roadmap pull request.
  That is sequencing, not a defect. Re-point the citations if the base's accepted ids differ.
- **Layer 0 is general, the Lean is special.** The Lean states §§2–4 for depth sequences only.
  §2(e) is partly in Biproduct.lean, and §4 has only the exponential gauge. The filing states
  arbitrary families and marks these as general statements proved here. The design must write
  complete T1 routes for them. They are entrywise or finite-support arguments, and I found no gap.
  The one topological point: the path expansion §2(d) regroups sums over (z, tail). That needs
  regularity (`HasSum.sigma`) and continuity of composition, which is why it assumes (TP) and not
  (T).
- **Naming trap.** The collection's class for (TP) is called `IsTopCat`. Mathlib's `TopCat` is the
  category of topological spaces. The design must give (TP) a name that does not suggest `TopCat`.
- **Universes (G1).** Weight systems quantify over index sets, so they need a universe parameter.
  The lowest-universe tags, J_i and shapes are the Lean's choice, not the mathematics. Fix the
  convention once, in the Conventions, as the base did.
- **The category of propagators is not filed here.** If no later family part files BSD/Depth/
  DepthCat.lean, the library lacks the category that S2 Theorem 55.6 names. That part must cite
  §§2, 12(g), 16(d), 17(b), (d) and not restate them. This part must keep those ids stable.
- **Foundations.** No missing foundation. The Suggested headlines need only these definitions:
  matrices of arrows with the chosen-sum product; weight systems and their laws; labels, s_l and
  φ_l; chain bounds; depth shapes and sequences; D_S; paths, radius and slack. Pol, Mod and gradings
  are the base's. Suggested.lean states its headlines against the pinned Mathlib and Tau Ceti only,
  so it must carry the simple forms of these base definitions that the headlines use (allowance,
  Pol, Mod, grading), in the same form as the base's README, and cite the base for them.
- **Source quality.** The manuscripts and the library are machine-written and not refereed. The
  consumer census in the filing cannot be verified.
