Verdict: part-ii
Name: CoherentArithmeticCategoriesPartIII
Base: CoherentArithmeticCategories
Owner: none

# Coherent arithmetic categories, Part III: codomains of rational maps, the lattice of commensurable forms with the degree as valuation, forms under sums, subquotients and tensor products, maps of coherent categories, and lines

## Scope

**Why `part-ii`.** The filing is Part III of a five-part family. The definition (Part I, board target
#45712) and the degree calculus (Part II, #45713) are claimed targets with no file on the board yet; Parts
IV (#45715) and V (#45716) are available targets. This part continues the same objects in the same
direction: it takes Part I's definitions (Comm, formGap, formDist, meet, join, domain, band, bandCut,
bandForm, FormComplete, TorComplete, Line, Strict, maps, §1(1.1)–(1.13)) and Part II's calculus
(saturation, integral maps, "lies below", domains and pole degrees, bands, roofs and forcing, §§1–5), and
proves what they give for forms, lines and maps. So it is "CoherentArithmeticCategories, Part III", with
the family's base as Base, as the sibling families on the board do (AbelianCategoriesWithLengthPartIII,
TensorAbelianEnvelopesPartIII).

**No merge.** Every open target and design on the board was compared by object (issue bodies and
board files read as data; report).
- The siblings were read whole. Part I defines the notions and proves nothing about forms; Part II
  lists this part's §3(3.6), (3.7) under "owned elsewhere" and uses none of them; Parts IV and V cite no
  section of this part. The five filings divide the objects without overlap.
- AbelianCategoriesWithLengthPartII (#46900, design brief) owns one clause of this filing. Its
  brief made the converse of filed §5(b) a final target (its target 8, G1): for abelian C and a total
  PP map F, reflecting zero objects (M(F(X)) = 0 ⇒ M(X) = 0) implies reflecting cuts. That is filed
  (4.2)(a) here. This is a citation (C3), not a merge: everything else in this filing concerns coherent
  categories.
- PlacesAndFreshTilts I and II (#45870, #45871) cite this part by section 39 times. They are its
  consumers (see Consumers), not a second owner. TensorCompatibleDegreeExtensions (#46285),
  OppositeLengthCategories (#47240), RecordingOnMatchedPairs (#46392, #46393) and
  FunctorsOnRankUltraproducts (#46789) share words ("form", "mirror", "bundle", "coherent") but no object.

**Not planned elsewhere.** Nothing on main, in the open roadmap pull requests or on the board states a
lattice of commensurable bundles, a codomain of a rational map in this sense, or the strictness of
tensoring by a line. Searches (`roadmaps grep`, main and every open head): "commensurable" (only
group-theoretic and lattice-in-a-vector-space senses), "formGap|formDist", "pole degree", "generic
fibre", "lies below", "slope categor", "coherent arithmetic categor", "Lemma 5.35". Pinned libraries:
Mathlib's `Subgroup.Commensurable` is the group notion (a homonym); Tau Ceti's `TauCeti.RankDegree`
(Order/HarderNarasimhan) is a rank and degree on one lattice, not a lattice of bundles; neither has
coherent categories, forms or lines.

**What this part owns.** Five layers, the filed sections, each named by its mathematics. The
dependencies, as the filing records them and the routes confirm: Layer 2 uses only Layer 1; Layer 3 uses
Layer 1 only in 3.8; Layer 4 uses Layer 1 in 4.6; Layer 5 uses Layer 3 (3.4, 3.5). Layers 2–4 are
independent of each other, so the order 1–5 is one the dependencies allow, and Layer 1 must come first
and Layer 5 after Layer 3.
- **Layer 1, codomains and the lattice of commensurable forms (filed §1).** Push-forward of a bundle
  along an epi whose kernel is rational; the codomain B¹ of a rational map, the smallest bundle above
  the target on which the map is integral, with d(B¹) = d(B) + pole; commensurability as an
  equivalence relation; gap and distance (a metric on each component, real-valued here); meets and
  joins of commensurable forms as domain and codomain of the identity, the valuation identity
  d(A ∨ B) + d(A ∧ B) = d(A) + d(B), recognition, and commensurability as having a common lower (or
  upper) bound; forms below a common form and their images; change of form for rational maps and degrees.
- **Layer 2, the metric component (filed §2).** Forms under sums and isometries; subobject and quotient
  forms at a rational cut, with supermodularity of the degree in the form; the component Forms(A) as a
  lattice with a strictly increasing valuation, hence a metric lattice with the sorting inequality,
  closed order and continuous operations; completeness under FormComplete; bands of forms; TorComplete
  from FormComplete.
- **Layer 3, tensor products of bundles and rational maps (filed §3).** Short exactness and the exchange
  identity for saturated cuts tensored with an object; saturation and degrees of products of cuts;
  meets; rational cuts of a product; integral maps, isometries and tags under ⊗; the pole bound for
  p ⊗ q and the exact pole and domain for p ⊗ id_C; forms under tensor products.
- **Layer 4, maps of coherent categories (filed §4).** Equality and composition of maps; reflection
  criteria; what a map keeps (rank, degrees, gaps of cuts, torsion, bundles, saturation); rational cuts,
  their saturations, degrees, pre and post forms; integral and rational maps, poles, domains, bands;
  on one component, injectivity and compatibility with codomains, meets and joins.
- **Layer 5, lines (filed §5).** Rank and degree of L ⊗ A; centrality of lines; forcing of tags;
  tensoring by a line is strict on tags, sums, quotients and subobjects; Host, rational cuts,
  saturations, degrees (shifted by d(L)·len X), pre and post forms, poles and commensurability after
  tensoring by a line.

**Boundaries.** Owned elsewhere and imported by name and section, never restated:
- CoherentArithmeticCategories Part I §1(1.1)–(1.13) (all definitions this part uses, including the
  conditions FormComplete and TorComplete) and §2(2.1)–(2.11); Part II §§1–5, with its rules (C1)–(C5)
  and monotonicity (Part I §2(2.4)).
- AbelianCategoriesWithLength Part I §1(a), (c) (categories with cuts, abelian), §4 (charges, the
  distance of a length); Part II §1 with §1(d) (maps, actions on cuts, composites), §4(a) (local lengths,
  completeness on a cut), §4(c) (lengths along maps), §5(a) (reflection) and its G1 (C3).
- TensorAbelianEnvelopes Part I §1(1.2), (1.6), (1.16)–(1.18), §2(2.1), (2.2), §3(3.2), (3.8), (3.11),
  §4(4.7), with §§1–4 as the language (tags and apartness, flat objects, symmetric monoidal maps and
  StrictMul); Part II §1(1.1)–(1.4); Part III §4(4.1)–(4.3), §5(5.7), (5.9), (5.10).
- ContinuousRankLatticesAndFiltrationsPartIII 1.1(b), (c), 1.2, 2.2(a), (e), (f), 3.1, 3.2, 4.1, and
  ContinuousRankLatticesAndFiltrations 1.1, 1.3(c)–(e) (for G1, G2): all lattice-theoretic facts about
  Forms(A) and about cut lattices are instances of these.
- Not planned anywhere, and not planned here: the completion of M3 Lemma 5.35 (an extension of W in
  which every space of forms is complete). FormComplete stays a hypothesis of 2.5, 2.7 (and G1); no
  statement here asserts it of any W. A later target may file the construction.

### Conventions (binding on the design)

- **C1, ids are the filed numbers.** PlacesAndFreshTilts I and II cite this part as "Part III §n(n.m)(x)"
  (Consumers). Filed (n.m) becomes item n.m of Layer n, with its filed letters unchanged: 1.1–1.7,
  2.1–2.7, 3.1–3.8, 4.1–4.6, 5.1–5.4. A new item takes the next free number in its layer (G1 = 2.8,
  G2 = 2.9); a new clause takes the next free letter (G3 = 2.4(d)). No filed item is renumbered.
- **C2, the strict form.** The statements marked [S] assume W strict (Part I §1(1.9)); §§4, 5 are strict
  except where "no [S]" is said. Commensurable forms are bundles with literally equal generic objects, a
  line has generic object equal to 1, and the identities of Layers 1, 3, 5 between objects
  (A ∧ B = C, L ⊗ (A ⊞ B) = (L ⊗ A) ⊞ (L ⊗ B), band(B, C) = A, …) are equalities of objects. Keep this:
  PlacesAndFreshTilts I and II rewrite along these equalities. Say it once in the Conventions.
- **C3, the reflection criterion is AbelianCategoriesWithLengthPartII's.** Filed (4.2)(a) (a total map
  with action on cuts from an abelian category that reflects zero objects reflects cuts; faithful maps
  qualify) is G1 of that part's brief, in its item for filed §5. Item 4.2 cites it there, at the id its
  design gives it (read it from that design or its pull request when writing; until then cite "Part II
  §5, the converse of (b)"), and states only (4.2)(b), which is about coherent categories. Its route is
  the reflection criterion applied to c, with the bundle criterion of Part I §1(1.1).
- **C4, no upward citation within the family.** Part I's filing points forward to this part's 2.7
  (TorComplete from FormComplete) inside its definition (1.8), and Part II's filing names 3.6, 3.7 as
  owned here. Both are prose pointers. This part is later in the order than Parts I and II, and Parts I
  and II must not put this part on a Needs line. If a design of Part I or II has already done so, report it
  as a cycle to be broken by moving the pointer to prose.
- **C5, homonyms; the README says each once.**
  - "codomain(A, B, p)" is a bundle (the smallest above B on which p is integral), not the target of an
    arrow; "domain(A, B, p)" is Part II's bundle, not the domain Dom(F) of a map in
    AbelianCategoriesWithLength Part II §1(a).
  - "form" is a bundle with a given generic object, not a bilinear or quadratic form; "commensurable"
    (Comm) is not Mathlib's `Subgroup.Commensurable`; a "line" is a bundle over the unit and need not be
    invertible.
  - Four gaps: formGap(A, B) of two forms; gap_d(U, V) = d(U) − d(U ∩ V) of two cuts of one object; the
    gap of lengths of TensorAbelianEnvelopes Part I §4(4.3); and the relative rank `rel` of
    ContinuousRankLatticesAndFiltrationsPartIII 2.1, which 2.4(a) identifies with formGap on Forms(A).
- **C6, comparisons stay comparisons.** The Compare notes of 1.5 and 3.4 (SlopesOfHermitianVectorBundles
  §1.2, the comparison formula, and §1.7, the degree of a tensor product) are illustrations, not cases:
  no item derives Hermitian bundles as a coherent category. The curve illustration of Part I is not
  restated here.
- **C7, sources.** M3 (key OAI26RHE) is compared only, by printed number and page. The formal library
  (OAI26lib) is cited by file and declaration name (Source lines become declaration names, e.g.
  `Coh.valuation`, `FormsOps.deg_supermod`, `Forms.torComplete`, `Map.deg`, `LineSat.deg_mul`), never
  by extraction lines. It is machine-written and unrefereed; every route is written out here.
- **C8, the acceptance test.** `Suggested.lean` states the headlines below against the Lean vocabulary
  of Part I (a coherent arithmetic category, Strict, Comm, formGap, meet, join, FormComplete, maps, Line),
  imported from Part I's `Suggested.lean`, once that roadmap's pull request exists earlier in the merge
  order. It defines nothing that Part I owns and has no sorry'd data. If Part I has no roadmap pull
  request when this part is designed, `Suggested.lean` states no headline and the README says why (the
  precedent of other families whose suppliers are only on the board). It must still import what it uses,
  because the gate refuses a module with no import.

## Final targets

The filing's five settling statements and two headlines, each a final target as filed. Every item of
Layers 1–5 is a T1 statement of the roadmap. Notation: W a coherent arithmetic category (Part I
§1(1.2)) with η : C → G, degree d, rank r; A ~ B is Comm A B; gap and dist are formGap and formDist.

1. **The lattice of commensurable forms (1.5; with 1.2, 1.3, 1.4).** Let W be strict and A ~ B.
   - domain(A, B, id) is the greatest and codomain(A, B, id) the least bundle below, respectively
     above, both A and B for "lies below". They are the chosen meet A ∧ B and join A ∨ B.
   - gap(A, B) = d(A) − d(A ∧ B) = d(A ∨ B) − d(B). Hence d(A ∨ B) + d(A ∧ B) = d(A) + d(B) and
     dist(A, B) = d(A ∨ B) − d(A ∧ B) (the valuation identity, 1.5(c)).
   - A generic map is integral into A ∧ B iff it is integral into A and into B, and out of A ∨ B iff out
     of A and out of B.
   - For any A, B: A ~ B iff they have a common lower bound iff they have a common upper bound.
   - The codomain (1.2): for p rational from A to B, B¹ = codomain(A, B, p) satisfies
     d(B¹) = d(B) + pole(A, B, p). For B below C, p is integral A → C iff B¹ lies below C.
   - Gap and distance (1.4): gap ≥ 0, with gap(A, B) = 0 iff A lies below B. dist is a metric on each
     class of ~ (symmetric, triangle inequality, zero only on the diagonal) with |d(A) − d(B)| ≤ dist(A, B).
2. **The metric component (2.4, 2.5).** For strict W and a bundle A, Forms(A) = {B : A ~ B}, ordered by
   "lies below", is a lattice under ∧ and ∨, and d is a strictly increasing valuation on it. So it is a
   metric lattice (ContinuousRankLatticesAndFiltrationsPartIII 3.1), with rank distance dist and relative
   rank gap, the sorting inequality of exponent 1, continuous ∧ and ∨, closed order, and d 1-Lipschitz.
   If W has FormComplete, Forms(A) is complete for dist (2.5).
3. **Supermodularity in the form (2.3(d)).** For strict W, A ~ B and X rational for A:
   deg_A(X) + deg_B(X) ≤ deg_(A∧B)(X) + deg_(A∨B)(X). With it, pre_(A∧B)(X) = pre_A(X) ∧ pre_B(X),
   post_(A∨B)(X) = post_A(X) ∨ post_B(X) (2.3(c)), and gap(pre_A X, pre_B X) + gap(post_A X, post_B X)
   ≤ gap(A, B) (2.3(e)). In the terms of `TauCeti.IsSubmodular`: d and −d are submodular on Forms(A),
   and B ↦ −deg_B(X) is submodular there.
4. **Complete lattices of cuts (2.7).** For strict W with FormComplete: if A lies below B, d is
   complete on the cuts of band(A, B) in the sense of AbelianCategoriesWithLength Part II §4(a); and,
   every torsion object being a band (2.6(a)), W has TorComplete.
5. **The degree along a map (4.4(a); with 4.3, 4.6).** For a map F = (c, g) : W → V of strict coherent
   arithmetic categories (Part I §1(1.13)) and X rational for A: g(X) is rational for c(A),
   c(sat_A(X)) = sat_(c(A))(g(X)) and deg_(c(A))(g(X)) = deg_A(X). F keeps ranks, degrees of cuts,
   torsion, bundles and saturation (4.3), and on each component of forms c is injective and keeps
   "lies below", dist, meets, joins and codomains (4.6).
6. **The degree after tensoring by a line (5.4(b); with 5.1, 5.3).** For strict W, a line L (a bundle
   with η(L) = 1) and X rational for A: X is rational for L ⊗ A and deg_(L⊗A)(X) = deg_A(X) + d(L)·len X.
   Without strictness, d(L ⊗ A) = d(A) + d(L)·r(A) (5.1(a)). For strict W, tensoring by L is strict:
   L ⊗ A(r) = (L ⊗ A)(r), L ⊗ (A ⊞ B) = (L ⊗ A) ⊞ (L ⊗ B), L ⊗ (A/U) = (L ⊗ A)/(M(L)·U),
   L ⊗ sub_A(U) = sub_(L⊗A)(M(L)·U), as equalities (5.3).
7. **Tensor products (3.4, 3.6, 3.7, 3.8).** For strict W: X·Y is rational for A ⊗ B, with
   sat_(A⊗B)(X·Y) = sat_A(X)·sat_B(Y) and deg_(A⊗B)(X·Y) = len X·deg_B(Y) + deg_A(X)·len Y;
   pole(A ⊗ C, B ⊗ D, p ⊗ q) ≤ r(A)·pole(C, D, q) + pole(A, B, p)·r(C); for a bundle C,
   domain(A ⊗ C, B ⊗ C, p ⊗ id) = A₀ ⊗ C and the pole is pole(A, B, p)·r(C); forms: gap and dist of
   A ⊗ C, B ⊗ D are bounded by the same rank-weighted sums, with equality and ∧, ∨ compatibility when
   one factor is fixed.

**General statements beside the filed ones (principle 3).** Each is a final target; the filed ones
stay as filed.

- **G1, FormComplete is completeness of the components (new item 2.8).** For strict W, these are
  equivalent: (i) W has FormComplete (Part I §1(1.12)); (ii) for every bundle A, Forms(A) is complete
  for dist; (iii) for every bundle A, (Forms(A), d) is a real-valued lattice
  (ContinuousRankLatticesAndFiltrations 1.1).
  - *Route.* For an increasing sequence of forms, all terms lie in the component of the first (1.3),
    so (inc) and (dec) of FormComplete, on Forms(A), are conditions (iii) and (iv) of
    ContinuousRankLatticesAndFiltrations 1.1. With 2.4, this gives (i) ⇔ (iii).
    ContinuousRankLatticesAndFiltrationsPartIII 4.1, for the metric lattice Forms(A), gives (iii) ⇔ (ii).
  - The filed 2.5 is (i) ⇒ (ii), by the library's own route (C7), which the design may keep as a second
    proof.
- **G2, cut lattices of torsion objects are continuous rank lattices (new item 2.9).** If W has
  TorComplete (no strictness), then for every torsion object T the cuts of T with val = d form a
  continuous rank lattice (ContinuousRankLatticesAndFiltrations 1.1). In particular they form a complete
  lattice in which meets distribute over directed joins (1.3(d) there). So for strict W with
  FormComplete, by 2.7, this holds for every torsion object, and each interval [A, B] of Forms(A)
  with d − d(A) is a continuous rank lattice (1.3(e) there, with G1).
  - *Route.* d is a charge, so it is modular on cuts (Part II (C1)). It is strictly monotone on the cuts
    of a torsion object (Part I §2(2.4)), d(0) = 0, and its distance is complete by TorComplete. So the
    cut lattice is a metric lattice with complete metric, and ContinuousRankLatticesAndFiltrationsPartIII
    4.1 makes it a real-valued lattice; it is bounded by 0 and M(T).
  - This is the order-theoretic reading of M3 Lemma 5.35 ("the subobject lattice of every torsion
    object is complete"), which the filed 2.7 gives in its metric reading.
- **G3, Forms(A) is modular (new clause 2.4(d)).** For strict W and every bundle A, Forms(A) is a
  modular lattice (ContinuousRankLatticesAndFiltrationsPartIII 3.2, as d is a positive valuation by 2.4).

## Suppliers

None of the suppliers below is asked for an addition: the filing requests none. Every cited id was
checked against the supplier's filed text and, where a brief exists, against its id convention (report).

- **CoherentArithmeticCategories** (Part I; board target #45712, claimed, no design yet): §1(1.1)
  (bundle_iff, flat, d_mul), (1.2), (1.4)–(1.13) (saturation, Reg/Host/Visible, integral maps, Line,
  transport, the conditions of (1.8), Strict with its roofs and the rules roof_id, compare, roof_mul,
  roof_plus, roof_tag, roof_quot, roof_sub, Rational, pole, Comm, formGap, formDist, meet, join,
  domain, bands, FormComplete, maps); §2(2.1)–(2.11). The section check reads a board-only supplier's
  ids as unresolved when they are signed; the design follows the board's current convention for such
  suppliers (Risks, R1).
- **CoherentArithmeticCategoriesPartII** (board target #45713, claimed, no design yet): §1(1.1)(d)–(f),
  (1.2)(b), (1.4)(b), rules (C1)–(C5); §2(2.1)(a), (b), (d), (2.2)(a), (b), (2.3)(a)–(e), (2.4), (2.5)(a),
  (f), (2.6)(b), (d), (2.7)(a), (c), (2.8)(a)–(d); §3(3.2), (3.3)(a), (d)–(g), (3.4)(a), (b), (3.5)(c),
  (3.6)(c), (3.7)(a), (3.8)(a), (b), (3.9)(a), (3.11)(a), (c), (3.12)(a), (c); §4(4.1)(a), (d),
  (4.2)(b); §5(5.1)(c), (d), (5.2)(a), (c). All exist in its filing with the content this filing uses.
- **AbelianCategoriesWithLength** (DESIGN #46901): §1(a), (c); §4 (charges, gaps, the distance of a
  length). Its brief keeps the filed letters as minor ids.
- **AbelianCategoriesWithLengthPartII** (DESIGN #46900): filed §1 with (d), §4(a), §4(c), §5(a), and
  G1 of its brief for 4.2(a) (C3). Its brief maps filed §N(x) to L.N(x) and recommends layers
  1.1 = §1, 2.5 = §5, 4.4 = §4. The design reads the final ids from that design.
- **TensorAbelianEnvelopes** (DESIGN #47178), **Part II** (#47189), **Part III** (#47197): the ids
  under Boundaries. All three briefs freeze the filed numbering (filed (n.m) = item n.m).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open roadmap PR #7443 at head 941929c; merge order
  7): 1.1(b), (c); 1.2; 2.2(a), (e), (f); 3.1; 3.2 (G3); 4.1 (G1, G2, and the comparison in 2.5).
  All verified at the head.
- **ContinuousRankLatticesAndFiltrations** (open roadmap PR #6941 at head 6bd1b31; merge order 6):
  1.1 (i)–(iv) and 1.3(c)–(e), for G1 and G2. Verified at the head.
- **Mathlib** (pinned): `Metric.complete_of_convergent_controlled_sequences`
  (Mathlib/Topology/MetricSpace/Cauchy.lean), in 2.5; `TopologicalLattice`, `OrderClosedTopology`,
  `LipschitzWith`, `CompleteSpace`, `IsModularLattice`, through the cited lattice roadmaps.
- **Tau Ceti** (pinned): `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean), in 2.4.
- **Compared, not supplying:** SlopesOfHermitianVectorBundles §1.2 (comparison formula) and §1.7
  (degree of a tensor product), on main under RiemannHypothesisForDirichletLFunctions.

Merge order: the coherent family, AbelianCategoriesWithLength I–II and TensorAbelianEnvelopes I–III
are not yet in the merge order. All of them, and Parts I–II of this family, must precede this part.

## Consumers

- **PlacesAndFreshTilts I** (#45870): 3.5(a); 5.1(a), (b); 5.2(a)–(c); 5.3(a), (b)–(f) (the shifts
  1[t] ⊗ A by lines, their strictness, centrality and the forcing of tags).
- **PlacesAndFreshTilts II** (#45871): 1.3; 1.4(a), (b); 1.5(a), (c); 1.6(a); 1.7(b); 2.6(b), (c);
  3.1(b); 3.2; 3.4; 4.3; 4.4(a), (d); 4.5; 5.4(a)–(d) (the lattice between shifts of a bundle, the
  invariant J and the loss of degree along a map).
- **The family:** Part I's definition (1.8) points to 2.7 and Part II names 3.6, 3.7 as owned here
  (prose only, C4). Parts IV and V cite no item of this part.
- **Downstream, named by the filing:** the roadmap on limits of categories of bundles along
  ultrafilters (not yet filed; FunctorsOnRankUltraproducts III names it) and the end goal
  RankAndOrderOfVanishing (open roadmap PR #7620), through the realization theorem of Part V.

## Sources

Both texts were read through the sources service; none is missing (no `needs-references.toml`).

- **OAI26lib**: OpenAI, the formal library of the openai/math repository, commit 25d68c0, Apache-2.0,
  author-page, certified (keyed by C03/Coh/Forms.lean; the other files read at the same commit).
  - §1: C03/Coh/Codomain.lean (pushForm, codomain, `d_codomain`, `integral_postcomp_iff`), Forms.lean
    (`glb`, `lub`, `valuation`, `pole_between`, `deg_le_gap`), FormsOps.lean (`meet_eq`, `join_eq`).
  - §2: FormsOps.lean (`plus`, `meet_plus`, `pre_meet`, `deg_supermod`, `gap_pre_post`),
    Component.lean (the structure `Forms`, its lattice, metric and completeness instances, `torComplete`).
  - §3: Tensor.lean (`shortExact_mul`, `exchange`, `deg_mul`), IntMul.lean, RatMul.lean (`pole_mul`,
    `domain_mul_id`), FormsOps.lean (`gap_mul_le`, `meet_mul`, `join_mul`).
  - §4: Comp.lean, Map.lean (`reflects_of_full`, `bundle_of_ob`, `deg`), FormsOps.lean
    (`ob_inj_of_comm`, `ob_codomain`).
  - §5: Line.lean (`central`, `roof_mul`), LineStrict.lean (`force_enter`, `mul_plus`, `mul_quot`,
    `mul_sub`), LineSat.lean (`deg_mul`, `pole_mul`, `formGap_mul`).
  - Located, not restated: Coh/MapDefs.lean (Part I's definitions); HeckeWeil/AR/{LatticeDefs, Gap,
    Rank, SortMetric}.lean (lattices with a valuation, cited through
    ContinuousRankLatticesAndFiltrationsPartIII).
  - All filed file locators were checked against the declarations at this commit (report).
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*,
  December 19, 2026 edition (M3), same repository and commit, author-page, certified. Printed pages
  equal page positions. Compared only:
  - Definition 5.6 "Pole degree" and the text after it to Definition 5.7 (pp. 489–490): tensoring by a
    bundle keeps saturation and multiplies a finite pole degree by the rank (3.1(c), 3.7).
  - Definition 5.7 "Product grid" (p. 490), used for two factors and one cell (3.2, 3.4).
  - Definition 5.34 "Forms of a generic object" and the paragraph after it (p. 503): the distance, its
    metric property, the increase of degree on comparable forms, the closed order (1.4, 2.4(b)).
  - Lemma 5.35 "Completion" (p. 503): the first paragraph of the proof (common lower bound, equal
    rational cuts, degrees differing by at most the distance: 1.5(g), 1.7(b), (c)) and the statement
    (complete lattices of cuts of torsion objects: 2.7, G2). The extension the lemma builds is not
    planned here (Scope).

## Risks

- **R1, suppliers that are only on the board.** Parts I and II of this family, AbelianCategoriesWithLength
  I–II and TensorAbelianEnvelopes I–III have briefs or filings but no roadmap pull request. Their ids are
  frozen to the filed numbering by their briefs, but a design may still move an item. The section check
  treats board-only ids by its own rule: a signed id of such a supplier on a Needs line is unresolved.
  The design follows the convention the board then uses (name-only Needs with exact ids under
  Dependencies, as other packages with board-only suppliers did), and re-checks every id against the
  suppliers' designs when it is written.
- **R2, the acceptance test depends on Part I's vocabulary (C8).** Stating any headline needs Part I's
  structure of a strict coherent arithmetic category. Defining it here would plan Part I again. If Part I
  has no roadmap pull request in time, `Suggested.lean` states no headline, and the design records that
  it will state them once Part I lands.
- **R3, the reflection criterion's id (C3).** G1 of AbelianCategoriesWithLengthPartII has no final id
  until that design is written. Citing the filed §5 Check instead would cite a remark, not a statement.
- **R4, equalities of objects (C2).** The strict reading is essential to the consumers. A design that
  weakens equalities to isomorphisms breaks PlacesAndFreshTilts I §§1–3 and II §§2–3.
- **R5, the formal library is machine-written.** Routes are written out in full in the filing and were
  spot-checked here: (1.2)(a), (1.4)(b), (1.5)(c), (1.7)(c), (2.3)(c)–(e), (2.6)(b), (3.6), (3.8),
  (5.1)(a), (5.4)(b), (d) all follow from the cited items. Nothing rests on the library being correct.
- **R6, a cycle in the family (C4).** If Part I's design puts this part's 2.7 on a Needs line (its
  filing mentions it inside the definition (1.8)), the family has a cycle. The fix is on Part I's side:
  move the sentence to prose.
- No foundation lies far above the libraries: everything is elementary algebra in categories with cuts
  plus the lattice roadmaps, all of which are filed or in pull requests.
