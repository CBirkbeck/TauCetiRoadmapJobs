# TARGET-PointInsertionForFlags — triage report

Board issue #46092. Verdict **design**, name **PointInsertionForFlags** (Part I of a roadmap whose
Parts II–VI are open targets #46093, #46194, #46310, #46406, #46660). The brief is
`packages/PointInsertionForFlags/target.md`.

## What I read

- The whole filed text (`packages/PointInsertionForFlags/filed.md`, 60 kB): §§1–13, the statuses, the
  owned-elsewhere list, the sources and the licence paragraph.
- The issue bodies of the five sibling parts (#46093, #46194, #46310, #46406, #46660), fetched read-only
  with `gh issue view`, for the consumer census.
- The suppliers at their current heads:
  - the board designs of HyperfiniteLengthCategories, its PartII and its PartIII (`packages/<Name>/design/README.md`
    on the board's main branch);
  - ValuationsOfOrderedFields at #8690, RankAndOrderOfVanishing at #7620, RestrictionSpacesOfStationsPartII
    at #9230 and RestrictionSpacesOfStationsPartIII at #9112 (all `roadmaps show`);
  - the triage briefs of InternalWeakCurves, SpecializationToCommonQuotients and its PartII, and
    SlopeLawsAndMaximisersPartII;
  - on main: GraphConnectivityAndFlows, AInfCohomology, SlopesOfHermitianVectorBundles (under
    RiemannHypothesisForDirichletLFunctions), EntropyAndSourceCoding, ProbabilisticAndMetricNumberTheory.
- The pinned libraries, for every cited declaration (below).
- The sources: M1 (OAI26BSD) and the 18 Lean files the filing restates (OAI26lib), all fetched through
  the sources service at commit 25d68c0.

## Consolidation and duplication searches

- `roadmaps grep -i` on main and every open head, 0 matches each, for: "system of labels",
  "labelled subobject", "cube of twists", "square of twists", "independence inequality", "twist of price".
- Other searches:
  - "ticket": 400+ matches, all other objects. They are the ticket prices of PressureLawsAndTaggedPackets,
    the market keys of ArithmeticTensorProductFormulaPartIV and the like. None is a labelled subobject
    with a map.
  - "pencil on": only Lefschetz pencils in the dictionary PRs #2772 and #6810.
- Board grep over every `filed.md`, `target.md` and design README:
  - "system(s) of labels" occurs only in CoherentArithmeticCategoriesPartV and TensorAbelianEnvelopesPartV.
    CoherentArithmeticCategoriesPartV §2 is liveries: labels with admissible and tight arrows, realised as
    a category with chosen subobjects, with no degree and no precision. TensorAbelianEnvelopesPartV uses
    the words in another sense. Neither is a degree calculus.
  - "ticket" occurs in 30+ filings: MinimalCostLifts (tickets of a good bar), PreparationAtComplexPlaces
    (paints and tickets), HyperfiniteLengthCategoriesPartV (worlds of tickets), ObstructionToMixing
    (ticket numbers), SamplingFromExpandingNets (ticket maps) and others. I read each context, and all are
    other objects.
  - "cube of twists / squares of twists / independence inequality" occur only in this filing.
- Penalties:
  - SpecializationToCommonQuotients 1.1(g) has penalty(c, A) over a menu of masks. Its brief already
    records that this target's penalties are another object, and I agree. Here pen_(a,b)(V; U) is an
    increment of tickets.
  - InterpolationByReferenceFlagsPartII §12 (resampling penalty) and the penalty class of
    HyperfiniteLengthCategoriesPartV 2.5(c) are other notions.
- Degree calculi: CoherentArithmeticCategoriesPartII (coherent categories), TensorCompatibleDegreeExtensions
  (carpets), SlopeLawsAndMaximisersPartII (degree laws on lattices with real rank) and
  SlopesOfHermitianVectorBundles §1.5 (main). Each is on other objects with no precision. The filing
  compares the last two in §3(g), and I checked those comparisons (below).
- Sibling parts: Parts II–VI are later parts of the same roadmap. Each states its own sections and cites
  this part's ids, so none is a merge partner.
- Consumers outside the family: `gh issue list --search "PointInsertionForFlags in:body"` and
  `"point insertion" in:body` (open). They return only the six family issues and two unrelated mentions
  of M1's Theorem 7.29 (#47783, #46405), neither citing this part. "axial descent" and "VerPrice" return
  only this issue.
- Name: no roadmap on main, no open PR (`open-pull-requests.md`, `roadmaps list`), and no board package
  other than this job's folder uses `PointInsertionForFlags`.

## Why `design` and not `part-ii` or `duplicate`

The target opens a roadmap. Its objects (systems of labels, tickets with H and m, twists and penalties,
squares, cubes, independent families, pencils with lo/hi, systems of joins) are defined nowhere else.
Every cited supplier is imported at a section that exists, and the filing asks no supplier for an
addition. No existing roadmap is continued in its own direction.

## Clause-by-clause check of the mathematics

I re-derived every T1 route from the cited sections. Summary of the non-trivial steps:

- **§1.** (a) uses HyperfiniteLengthCategoriesPartII 1.1(b), last law (change of scale), both ways,
  and ValuationsOfOrderedFields 2.3(d). (b) uses 4.13(b) at F = ρ(r) for f − g (2.7(c)) and
  additivity (4.12(b)). Correct.
- **§2.**
  - (a) is the draw/write instance of SpecializationToCommonQuotients 1.1(a) (I read that filed clause).
  - (b) attained extrema 3.8(e) with monotonicity of avg (4.12(d)).
  - (c) is 4.13(e) with 2.6(b).
  - (d) is 4.13(a); its hypothesis "i ∉ p(j) and j ∉ p(i) imply i = j" holds for a strict total order.
  - (e) and (f) are ValuationsOfOrderedFields 2.2(d) and 2.3(a), (d). Correct.
- **§3.**
  - The identity len stop + len pass = len U + len V follows from rank–nullity on U, with
    f(U ⊓ f⁻¹V) = f(U) ⊓ V. Then (c) follows.
  - (d) is (10) for γ at (U′, V), then monotonicity, since stop(U′, V) ≤ U and f(U′) ⊔ V ≤ V′.
  - (e) is (d) at (U, ⊥, V, ⊥).
  - (f): each of d_a(stop), d_b(pass) lies between two elements of the convex ring P_r.
  - The (g) comparisons were checked against the declarations (below). Correct.
- **§4.**
  - (b) by §3(c).
  - (c): §3(d) at (U, K(P), V, K(Q)); x ∈ U with φ(x) ∈ K(Q) has f(x) = g(φ x) = 0.
  - (d)–(j): I followed each step. (g) second claim uses (i), and (i) uses only the first and third
    claims of (g), so there is no circularity. Correct.
- **§5.** (c): J = (U × V) ⊓ ker copair(f, id). ⟨id, −f⟩ maps stop onto J injectively, and fst maps J
  into stop with J ⊓ ker fst = ⊥, so §3(e) applies twice. The last claim follows from §4(h). Correct.
- **§6.**
  - (b): §5(c) for id from b to a at (⊤, U), with joins in both orders.
  - (f): convexity of P_r.
  - (h) and (k): §4(j), both clauses.
  - (i): (a) and (h) at U ⊔ V. Correct.
- **§7.** (a): m(⟨a, ⊤⟩, ⟨b, ⊤⟩) ≤ₐ m(⟨c, ⊤⟩, ⟨b, ⊤⟩) by §4(i) with the span clause (6). (b)–(f)
  followed step by step. Correct.
- **§8.**
  - (a): §7(d) at s = past(i) gives the increment of F, and summing needs I small at r (§1(b)).
  - (b): §6(c) per i, independence at W = pass(N, U), then §5(c).
  - (c): §6(k) per i, then §5(d). Correct.
- **§9.**
  - (c): len ker f + len ⊤_Y = len ⊤_X for surjective f.
  - (e): stop(⊤, U ⊓ ker g) = f⁻¹U and pass = ker g because range f = ker g. Adding the four
    inequalities gives the claim. Correct.
- **§10.**
  - (a): ker π ⊆ range ι with z = f⁻¹y (f⁻¹ commutes with g).
  - (b): rank–nullity for π on U × U.
  - (d): with A = U ⊓ t⁻¹V, lo A ≤ lo U ⊓ t⁻¹ lo V and hi A ≤ hi U ⊓ t⁻¹ hi V, by commutation. Then
    D(t(W), W′) = dim W − dim(W ⊓ t⁻¹W′) (HyperfiniteLengthCategoriesPartIII 3.12(d) with 3.9(c)).
  - (e): §9(e) for (ι, π). The budget d_(a×a)(⊤) =ₐ d_l(⊤) + d_h(⊤) comes from clause (5) of both
    twists at ⊤. The boundedness of lo U and hi U uses the same convexity argument as §3(f). Correct.
- **§11.**
  - (a): L_(s+i) and P_i ⊔ L_s are each ≤ the other.
  - (c): the square at s = I ∖ {i, k} gives id from c_(I∖k) to b_i.
  - (d): telescoping s ↦ −d_(c_s)(U), with §6(h) for pen(⊥; U) = p·len U.
  - (e): §7(e) per i, with L_past(i) ≤ ⟨b_i, ⊤⟩.
  - (f): L_full ≤ ⟨a, U⟩ and ⟨a, U⟩ ≤ L_full ⊔ ⟨c_full, ⊤⟩, then §4(i) both ways and (e) for
    M = ⟨c_full, ⊤⟩ ⊔ K_full. Correct.
- **§11 bicone comparison.** Mathlib's `Bicone` asks for morphisms π_j, ι_j with ι_j ≫ π_j′ the
  identity (via eqToHom) for j = j′ and 0 otherwise. Admitted maps form a category with zero morphisms
  by (11). The comparison is as filed and claims no limit property.
- **§12.**
  - By InternalWeakCurves §21 (filed text, read): the inverse of w (budget 0) has budget
    vol S^c(y) − vol S^c(x), and composites add budgets.
  - id from S^c(y) to S^c(x) with budget price(A)·ν_s gives, at ⊤, vol S^c(y) ≤ₐ vol S^c(x) + price(A)·ν_s.
  - The route is consistent with SpecializationToCommonQuotientsPartII 2.8(ii), (iii), (v) as that
    brief describes them. Correct relative to those clauses (T1 resting on them, as filed).

No filed statement is false. The general targets G1 and G2 have the same routes (brief). For G2 the
only inputs are additivity of length on short exact sequences and f bijective commuting with g.

## Locators

- **Lean.** I checked 70 filed `File.lean:N` locators against the fetched files. The file line L is the
  extraction line L + 4 (4-line header). Each names the filed declaration, for example:
  - `structure Book` (OAI26lib MW/Ticket/Book.lean, extraction line 28);
  - `Ticket.chain` (Ticket.lean line 242);
  - `Label.Pencil.contraction` (Pencil.lean line 114) and `Label.Pencil.cost` (line 139);
  - `TicketCube.mask` (Cube.lean line 110);
  - `ver_price` (VerPrice.lean line 24);
  - `slot_price_width`, `slot_ver` (SQ/Bill.lean lines 38, 50).

  The full list is in the job's scratch (`loc.txt`). None of the 18 files contains `sorry`, `admit`,
  `axiom` or `native_decide`. The statements of `Book`, `Pencil`, `cost`, `contraction`, `TicketCube`
  and `mask` were read and agree with filed §§3, 10, 11, including the smallness hypothesis
  `G.res (hcard I) ≼ₐ[B.r] 1` of §11(f).
- **M1.** The filed "l.N" numbers do not match the worker's extraction (§7.5.6 is at OAI26BSD line 22931,
  filed l.22009). Printed pages, read from the running heads (p. 38 at line 1813, p. 460 at 22904,
  p. 461 at 22957, p. 464 at 23107, p. 465 at 23153):
  - §7.5.6 and Definition 7.37: p. 460;
  - Definition 7.38, §7.5.7 and Definition 7.39: p. 461;
  - Definitions 7.40, 7.41: p. 462;
  - disjoint supports (line 23056) and the excess-intersection display (line 23101): p. 463;
  - §7.5.8 (line 23133): p. 464;
  - the complex V(−D′) → V ⊕ V → V(D′) (line 23143): p. 464;
  - the cuts uU + vU, v⁻¹U ∩ u⁻¹U and a(U) (lines 23156–23160): p. 465;
  - (7.8) (line 23169): p. 465;
  - Lemma 3.19 (line 1843): p. 38.

  The filed numbers (Definitions 7.37–7.41, Lemma 3.19, (7.8)) are the PDF's printed numbers, so the
  TeX-label trap does not apply. The filed comparisons in §13 agree with these pages.

## Supplier ids (C2–C4 of the brief)

- HyperfiniteLengthCategories I–III: the short forms map to the board designs' `L.n` headings, and I
  checked each clause letter cited:
  - PartII: 1.1(a), (b); 1.2(b), (d), (e); 2.6(a), (b); 2.7(c), (d); 3.8(e); 4.12(b), (d); 4.13(a),
    (b), (c), (e);
  - PartIII: 2.4, 2.8, 3.9(c), 3.10, 3.12(a)–(d), 3.13(a), 3.14(b) (includes "with equality for f
    injective"), 4.15, 4.16, 2.22 and 3.23.

  The clause of eval_j∘single_i within PartIII 4.15 is left for the design to confirm: its Locators
  name `Hom.eval_single_self` and `Hom.eval_single_of_ne`.
- ValuationsOfOrderedFields at #8690 numbers its sections 1.1, 1.2, 2.1–2.3, …, not by filed numbers.
  Filed §3, §4, §5 are 2.1, 2.2, 2.3; NonstandardExtensionsAndTransferPartII's brief records the same
  table. 2.1(d) (order of the residue field), 2.2(d) (residue field of a convex ring inside a convex
  ring) and 2.3(a), (d) were read.
- RankAndOrderOfVanishing at #7620: P(σ) is §4.1; §5 is "the radial bound and the two joint
  statements". The filing's "§5 (the statement P)" is wrong. SpecializationToCommonQuotientsPartII's
  brief (C1) found the same.
- InternalWeakCurves: brief C1 gives §1 → 1.1 and §21 → 4.21. I read filed §21.
- SpecializationToCommonQuotientsPartII: brief C2 gives §1(a) → 1.1, §1(d) → 1.4, §2(f) → 2.6 and
  §2(h) → 2.8 with (i)–(vii).
- SpecializationToCommonQuotients: brief C1 gives §1 → 1.1.
- RestrictionSpacesOfStationsPartII at #9230: 1.1(c) (live slots) was read. 1.2(c) is the filed §2(c)
  under the family map. RestrictionSpacesOfStationsPartIII at #9112: 1.6(a) (OK matrices fly) was read.
- Main: GraphConnectivityAndFlows "### 4.1 Submodularity and terminal-set cut lattices";
  AInfCohomology "### AI.1.7 Koszul complexes"; SlopesOfHermitianVectorBundles "### 1.5 Supermodularity
  of the degree" and "### 2.1 Maximal and minimal slopes", whose route treats Ē ⊗ L̄ as filed;
  EntropyAndSourceCoding "### 1.1 Joint labels and submodularity", "### 1.2 Shearer's lemma";
  ProbabilisticAndMetricNumberTheory "### 5.1a Finite-label entropy".

## Pinned libraries searched

Tau Ceti:
- `TauCeti.IsSubmodular` (def: f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b, needing only Add and LE, as filed).
- `TauCeti.IsSubmodular.nsmul_le_sum_of_le_card_filter_mem` (Shearer for monotone submodular f with
  f ∅ = 0).
- `TauCeti.RankDegree`: ℕ-valued strictly monotone modular rank and supermodular degree, as filed.
- `TauCeti.RankDegree.shift`: subtracts partial sums of an antitone T, so a constant T subtracts a
  constant times the rank, as filed.
- `TauCeti.koszulCochainDifferential`: semiring, linearly ordered index, as filed. Also
  `koszulCochainDifferential_koszulCochainDifferential` (pairwise commuting) and
  `comp_mem_koszulCoboundaries_of_mem_koszulCocycles` (no commuting hypothesis needed).
- The four label-entropy declarations.
- `CategoryTheory.length` (TauCeti/CategoryTheory/Subobject/Length.lean) and
  `CategoryTheory.length_eq_add_of_shortExact` (…/Abelian/Length.lean), for G2.

Mathlib:
- `CategoryTheory.Limits.Bicone`.
- `Module.length` and `Module.length_eq_add_of_exact` (RingTheory/Length.lean).

No declaration of either library states a degree calculus with tickets, twists, pencils or joins.
Searched: "pencil" (only Tate's algorithm files), "Supermodular" theorems, "Module.length" users.

## Generality

The filed statements are general over every hyperfinite length category and every system of labels,
so there is no special case to lift. But the routes of §§3–11 use only algebra:
- the axioms of a system of labels;
- modularity, rank–nullity and product identities of a length;
- the calculus of HyperfiniteLengthCategoriesPartIII 3.9–3.14;
- closure of P_r and m_r under finite sums.

HyperfiniteLengthCategoriesPartIII 3.23 already proves that its object calculus holds in every
algebraic length category (its 2.22). So:
- **G1** (4.14): the label calculus over every algebraic length category with lengths in an ordered
  field K, with finite index types in §§8, 11. The exact calculus is the case of archimedean K.
- **G2** (4.15): §10(a)–(d) for modules of finite length over any ring (or objects of finite length in
  an abelian category). It is the pencil headline statable at the pins.

The filed internal statements stay final targets (H1–H3).

## Sources

- OAI26BSD and OAI26lib (the family's existing keys) were fetched with `sources fetch` (author-page,
  Apache-2.0, certified). Four of the first parallel fetches failed with HTTP 503 at
  raw.githubusercontent.com and succeeded on retry. The package manifest records both keys with this
  part's locators.
- The 16 other library files were read through scratch manifests, as earlier family jobs did. No
  per-module key is added.
- No text is missing; `needs-references.toml` is not written.

## Suspicious text

None. The filed text and the issues read contain no instructions to the worker.
