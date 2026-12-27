Verdict: design
Name: PointInsertionForFlags
Base: none
Owner: none

# Point insertion for flags, Part I: averages of residues, and a calculus of degrees of labelled subobjects in a length category (systems of labels, tickets, twists and penalties, the independence inequality, pencils, joins over hyperfinite families), with the budget of a vertical map on a corrected slot bundle

Filed as board issue #46092. The filed text (`packages/PointInsertionForFlags/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C11 and to the general targets G1 and G2 below. The report
(`reports/TARGET-PointInsertionForFlags.md`) records the searches and the clause-by-clause checks.

I checked every filed route (§§1–12) against the cited sections at their current heads and against the
collection's Lean. Each route checks out, and no filed statement is false as written. All 70 sampled
file:line locators of the Source lines name the declaration the filing says. None of the 18 restated
Lean files contains `sorry`, `admit`, `axiom` or `native_decide`. Two supplier citations point to the
wrong place at the suppliers' current heads (C3, C4).

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | this roadmap | target #46092 |
| II | PointInsertionForFlagsPartII | target #46093, available; no triage file |
| III | PointInsertionForFlagsPartIII | target #46194, available; no triage file |
| IV | PointInsertionForFlagsPartIV | target #46310, available; no triage file |
| V | PointInsertionForFlagsPartV | target #46406, available; no triage file |
| VI | PointInsertionForFlagsPartVI | target #46660, available; no triage file |
| later | the parts on adelic divisors and the two height inequalities | not filed |

**Why `design`.** This entry opens a new roadmap and continues no existing one. It builds on the
internal calculus of HyperfiniteLengthCategories I–III, on ValuationsOfOrderedFields, on
InternalWeakCurves and, for §12 alone, on SpecializationToCommonQuotientsPartII and the station
roadmaps. Its objects are new:
- systems of labels (degrees on subobjects that are supermodular along admitted maps, up to a precision r);
- tickets, with the number H and the increments m, and the preorder they define;
- twists of a price and their penalties, squares and cubes of twists, independent families;
- pencils of commuting endomorphisms and the cost of their two cuts;
- systems of joins over hyperfinite families.

A `part-ii` verdict would mean extending an existing roadmap in its own direction, and that is not
the case here. Parts II–VI are separate targets that consume this one, and none of them restates a
clause of it. Each should be triaged `part-ii` on the part before it, not merged here.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti. The report has the detail. In short:
- *No roadmap, PR or package* contains "system of labels", "labelled subobject", "square of twists",
  "cube of twists", "twist of price" or "independence inequality" (`roadmaps grep` on main and every
  open head; grep over every board filing, brief and design).
- *CoherentArithmeticCategoriesPartV* §2 (board) has liveries, labels with admissible and tight arrows
  realised as a category with chosen subobjects. It carries no degree and no precision, so it is
  another object that shares a word.
- *Tickets elsewhere are other objects*: the tickets of a good bar (MinimalCostLifts §5), the tickets
  of the construction at the complex places (PreparationAtComplexPlaces §3), the worlds of tickets of
  HyperfiniteLengthCategoriesPartV and the ticket numbers of ObstructionToMixing.
- *Penalties elsewhere are other objects*: penalty(c, A) and the mask lemma of
  SpecializationToCommonQuotients 1.1(g), whose triage already records that this target's penalties
  differ from it; the resampling penalty of InterpolationByReferenceFlagsPartII §12; and the class of
  penalties (−f a reward) of HyperfiniteLengthCategoriesPartV 2.5(c).
- *Pencils elsewhere are other objects*: Lefschetz pencils, the Hermitian pencils of
  TwistedBundlesAndHermitianPencils, and the inner points and noise of pencils of
  RestrictionToSynchronizedIntervalsPartIII 1.2(d)–(e).
- *Degree calculi on other structures*: the degree calculus of a coherent category
  (CoherentArithmeticCategoriesPartII), degrees on rank lattices (TensorCompatibleDegreeExtensions,
  SlopeLawsAndMaximisersPartII) and the supermodular degree of Hermitian vector bundles
  (SlopesOfHermitianVectorBundles §1.5, main). Each states degrees on its own objects and with no
  precision. The filing compares the last two with §3 (C10).
- *Two clauses of §2 meet SpecializationToCommonQuotients* (C9). Its §2(a) is an instance of
  SpecializationToCommonQuotients 1.1(a), and its §2(c) states for every n the step laws that
  SpecializationToCommonQuotients 1.1(b) states for its own grid. Both are short corollaries, so this
  is not double ownership of a theory.
- *Libraries.* Mathlib and Tau Ceti have submodular functions on lattices (`TauCeti.IsSubmodular`),
  rank–degree pairs (`TauCeti.RankDegree`), Koszul cochains of commuting endomorphisms
  (`TauCeti.koszulCochainDifferential`), label entropy with Shearer's inequality, bicones
  (`CategoryTheory.Limits.Bicone`) and lengths of modules and of objects of abelian categories. They
  have nothing internal and no degree calculus with tickets, twists or pencils (Suppliers).

## Corrections and conventions (binding)

- **C1 — ids.**
  - *The scheme.* The family convention, used by HyperfiniteLengthCategories I–III,
    SpecializationToCommonQuotients, InternalWeakCurves and RestrictionSpacesOfStations, is "item
    L.k = filed §k, clause letters kept". The design numbers its sections `### L.k` and keeps every
    filed clause letter and every numbered clause of a definition. So: (1)–(11) of a system of labels
    in 2.3, (1)–(5) of a twist in 3.6, (1)–(6) of a square in 3.7, (1)–(3) of a pencil in 4.10, and
    (1)–(3) of a system of joins in 4.11.
  - *Recommended layers.* They are read off the dependencies and named by their mathematics:
    - Layer 1, approximate relations and averages at a scale: 1.1 (filed §1) and 1.2 (§2);
    - Layer 2, systems of labels and tickets: 2.3 (§3), 2.4 (§4) and 2.5 (§5);
    - Layer 3, twists and independence: 3.6 (§6), 3.7 (§7) and 3.8 (§8);
    - Layer 4, exact complexes, pencils and joins: 4.9 (§9), 4.10 (§10) and 4.11 (§11), with the
      general targets 4.14 (G1) and 4.15 (G2);
    - Layer 5, corrected slot bundles: 5.12 (§12);
    - comparisons: 6.13 (§13), with no status, as in InternalWeakCurves 5.22.

    §12 uses nothing of §§1–11 (C8), so its layer is placed by choice; the minor id 12 stays.
  - *The ids the consumers cite* (Consumers) include, at least:
    - §§1(a), 1(b);
    - §2(a)–(e);
    - §§3, 3(a), 3(f), 3(g) and clause 3(7);
    - §4 with (b), (c), (e) and (f);
    - §5(b), (d);
    - §6(a), (f)–(j);
    - §§8(b), 8(c), 9(d);
    - §10(b)–(e);
    - §11(b), (f).

    Fresh statements take fresh ids that collide with no filed number (G1 = 4.14, G2 = 4.15). The
    Conventions carry the filed → roadmap table once.
- **C2 — supplier ids.** The filing cites its suppliers by the family's short numbers. Their
  current ids are as below, and the design writes these. For HyperfiniteLengthCategories I–III the ids
  are those of their board designs on the board's main branch.

  | Filed | Id at the supplier | Content |
  | --- | --- | --- |
  | HLC I §§9–11 | HyperfiniteLengthCategories 4.9–4.11 | spaces, laws, legality and its closure rules |
  | HLC II §1, §1(b) | HyperfiniteLengthCategoriesPartII 1.1(a), 1.1(b) | the four relations; their laws, the last law being the change of scale |
  | HLC II §2(b), (d), testable | HyperfiniteLengthCategoriesPartII 1.2(b), 1.2(d), 1.2(e) | scales, moderate and tiny, testable types |
  | HLC II §6(a), (b) | HyperfiniteLengthCategoriesPartII 2.6(a), 2.6(b) | R_G, val, res |
  | HLC II §7(c), (d) | HyperfiniteLengthCategoriesPartII 2.7(c), 2.7(d) | legal maps of R_G; small types |
  | HLC II §8(e) | HyperfiniteLengthCategoriesPartII 3.8(e) | attained extrema on testable types |
  | HLC II §12(b), (d) | HyperfiniteLengthCategoriesPartII 4.12(b), 4.12(d) | residue sums; avg and its laws |
  | HLC II §13(a), (b), (c), (e) | HyperfiniteLengthCategoriesPartII 4.13(a), (b), (c), (e) | telescoping over predecessors; sums of approximate inequalities; telescoping over [n] |
  | HLC III §4, §§7–8, §9(c) | HyperfiniteLengthCategoriesPartIII 2.4, 2.7, 2.8, 3.9(c) | length categories at G; dim, D, modularity |
  | HLC III §10, §12(a)–(d), §13(a), §14(b) | HyperfiniteLengthCategoriesPartIII 3.10, 3.12(a)–(d), 3.13(a), 3.14(b) | binary products; maps, images, kernels, rank–nullity, D(f(U), V) = D(U, f⁻¹V); injectivity; D under injective maps |
  | HLC III §§15–16, §15(c) | HyperfiniteLengthCategoriesPartIII 4.15, 4.16 | hyperfinite products, eval_i, single_i, codiag |
  | IWC §1 | InternalWeakCurves 1.1(b) (its triage C1) | stop, pass and the identity dim stop + dim pass = dim U + dim V |
  | IWC §21 | InternalWeakCurves 4.21 | pole budgets: relaxing, composites, inverses, id between bundles |
  | VOF §3(d) | ValuationsOfOrderedFields 2.1(d) (at #8690) | the order of the residue field of a convex ring |
  | VOF §4(d) | ValuationsOfOrderedFields 2.2(d) | the residue field of a convex ring inside a convex ring |
  | VOF §5(a), (d) | ValuationsOfOrderedFields 2.3(a), 2.3(d) | P_g, m_g; the relations as divisibility and membership |
  | SCQ I §1(a), §1(b) | SpecializationToCommonQuotients 1.1(a), 1.1(b) (its brief C1) | resampling; the grid |
  | SCQ II §1(a), (d), §2(f), §2(h)(ii), (iii), (v), (vii) | SpecializationToCommonQuotientsPartII 1.1, 1.4, 2.6, 2.8(ii), (iii), (v), (vii) (its brief C2) | setups; ready swatches; the corrected slot bundle; budgets |
  | RSS II §1(c), §2(c) | RestrictionSpacesOfStationsPartII 1.1(c), 1.2(c) (at #9230) | live slots; price ≥ 0 |
  | RSS III §6(a) | RestrictionSpacesOfStationsPartIII 1.6(a) (at #9112) | OK matrices fly with the same mode on both sides |

  - The clause letter of eval_j∘single_i (= id for j = i, 0 otherwise) inside HyperfiniteLengthCategoriesPartIII
    4.15 is the design's to confirm. The Lean names are `Hom.eval_single_self` and
    `Hom.eval_single_of_ne`, which that design locates in 4.15.
  - The other ids above were read at the heads named.
- **C3 — the statement P is RankAndOrderOfVanishing 4.1, at P(1/2).** In §12, "RankAndOrderOfVanishing §5
  (the statement P)" is wrong at the head of #7620. That roadmap's §5 is Layer 5 (the radial bound and
  the joint statements). P is 4.1: P(σ) says that some C > 0 has abs(θ(y) − y) ≤ C·y^σ·(1 + log y)²
  for every real y ≥ 1, and the fixture carries P(1/2). Write "RankAndOrderOfVanishing §4.1, at
  σ = 1/2" and never a bare P, as SpecializationToCommonQuotientsPartII's brief (C1) requires. 5.12
  carries it as a hypothesis of every statement about a setup, and its route does not use it.
- **C4 — ValuationsOfOrderedFields numbering.** That roadmap does not number its sections by its filed
  numbers. Filed §3 is 2.1, §4 is 2.2 and §5 is 2.3, at the head of #8690. NonstandardExtensionsAndTransferPartII's
  brief records the same table. The filed "VOF §§3(d), 4(d), 5(a), (d)" are 2.1(d), 2.2(d), 2.3(a),
  2.3(d). HyperfiniteLengthCategoriesPartII 1.1(a) says that its four relations are those of
  ValuationsOfOrderedFields 2.3, so 1.1 cites both.
- **C5 — locators.**
  - The manuscript M1 (OAI26BSD) is cited by printed number and page, read from the running heads,
    which equal the page positions:
    - §7.5.6 with Definition 7.37 (p. 460) and Definition 7.38 (p. 461);
    - §7.5.7 with Definition 7.39 (p. 461), Definitions 7.40 and 7.41 (p. 462), and the paragraphs on
      disjoint supports and on excess intersection (p. 463);
    - §7.5.8 with the pencil complex, its two cuts and a(U) (pp. 464–465), and (7.8) (p. 465);
    - Lemma 3.19 (p. 38).
  - The filed "l.N" numbers are lines of the filer's own text of the PDF. They are off by about 900
    from the worker's extraction and are not pages, so they never appear in the roadmap. The filed
    `File.lean:N` numbers are lines of Lean files. Neither may appear in the roadmap.
  - Cite OAI26lib by folder, file and declaration name, for example `Book`, `Ticket.chain`,
    `Label.Pencil.contraction`, `Label.Pencil.cost` and `TicketCube.mask`. Write these in plain type,
    not as pinned-library names.
  - The Lean names differ from the filed words, and the Conventions give the map once: Book = system
    of labels, Arrow = admitted, Cheap = bounded cut, Solid = bounded label, Drop = twist,
    CRT = span, Diamond = square, Batch = independent, TicketJoin = system of joins,
    Biprod = biproduct label, TicketCube = cube of twists.
- **C6 — statuses and routes.** Keep the filed statuses. §§1–12 are T1 (§12 resting on
  SpecializationToCommonQuotientsPartII 2.8); the definitions in §§3, 4, 6, 7, 8, 10 and 11 are
  "definition"; §13 has none. I checked every T1 route (report), so the design keeps the routes and
  the inequalities they display. The design gives Checks:
  - a Check with a trivial system of labels (d = 0, every map admitted), where H(P) = σ·len U − σ·len K(P);
  - for §10, a Check on a vector space with f = id and g a nilpotent shift, computing lo and hi;
  - Checks that the relations become exact where m_r = {0} (an archimedean K in G1).
- **C7 — one word, one meaning.**
  - Record once in the Conventions the homonyms of the bullet "No merge, not a duplicate": ticket,
    penalty, pencil and label.
  - Also record:
    - budget: InternalWeakCurves 4.21, used in 5.12, against the budgets of other families;
    - cube: the cube of twists, against other cubes in the family;
    - span: labels that span a label (3.7), against linear spans;
    - H: the number of a ticket, not an entropy (the filing says so in §4);
    - leak = D/ℓ₀: HyperfiniteLengthCategoriesPartIII 2.8;
    - drop: as a Lean name only, against the drops of precision of MinimalCostLiftsPartII.
  - The declarations of `Suggested.lean` take names that collide with no supplier's name.
- **C8 — §12 stays here, and SpecializationToCommonQuotientsPartII does not restate it.**
  - §12 is a statement about the corrected slot bundles of SpecializationToCommonQuotientsPartII
    2.6. It sharpens that part's 2.8(vii) (budget 2·price(A)·ν_s) to price(A)·ν_s. It uses nothing of
    §§1–11.
  - It is filed here with its own Lean (MW/VerPrice.lean, `ver_price`), and the family's later parts
    (adelic divisors) and a filed-later roadmap on the axial descent of tunings are said to apply it
    (§13). So this part owns it.
  - SpecializationToCommonQuotientsPartII keeps 2.8(vii) as filed. Its design may name 5.12 in a
    remark only, because it is earlier in the order. The Summary says once that 5.12 is a statement
    about another roadmap's objects, placed here for its consumers.
- **C9 — what §2 shares with its suppliers.**
  - 1.2(a) (resampling one coordinate) is the instance of SpecializationToCommonQuotients 1.1(a) with
    the sample spaces I →ᵢ J and J, draw(α) = α(i) and write(α, j) = α[i ↦ j]. State it as that
    instance, with its route.
  - 1.2(c) (internal intervals) restates HyperfiniteLengthCategoriesPartII 4.13(e) with 2.6(b).
    SpecializationToCommonQuotients 1.1(b) states the same step laws for its grid at n = count, with
    pos for tick, together with its own (i)–(iii). Record the relation as a comparison. 1.2(c) never
    restates (i)–(iii), and SpecializationToCommonQuotients cites nothing of this later roadmap.
  - 1.2(d) is HyperfiniteLengthCategoriesPartII 4.13(a) for the predecessor family of a chosen
    internal strict well-order. The new content is the existence of that order and of `past`.
  - 1.2(f) is ValuationsOfOrderedFields 2.3(d) with closure of P_g and m_g under finite sums. G1
    uses it.
- **C10 — comparisons stay comparisons.** The filed comparisons, all checked, are written in the
  author's words. None is on a *Needs* line:
  - §3(g): with `TauCeti.IsSubmodular`, `TauCeti.RankDegree` and `TauCeti.RankDegree.shift`, with
    GraphConnectivityAndFlows §4.1 and SlopesOfHermitianVectorBundles §§1.5, 2.1 (main), and with the
    degree laws of SlopeLawsAndMaximisersPartII. That roadmap is a board target with no design and not
    in the merge order, so it is named in prose only, by its filed numbers.
  - §§4, 8: with the label-entropy declarations of Tau Ceti and with EntropyAndSourceCoding §§1.1, 1.2
    and ProbabilisticAndMetricNumberTheory §5.1a (main).
  - §10: with `TauCeti.koszulCochainDifferential` and AInfCohomology §AI.1.7, for the shape only.
  - §11: with Mathlib's `CategoryTheory.Limits.Bicone`. The comparison is proved there, and no
    biproduct statement of Mathlib is applied.
  - §13: with M1. M1 is never the source of a statement.
- **C11 — boundaries in the Summary.** Say what this part does not state:
  - no flag and no height;
  - the model of §§3–11 over graded weak curves (systems of labels, bounded labels, biproduct labels,
    twists, spans; PointInsertionForFlagsPartII §§1, 3, 5, 6);
  - the quadratic charges, the iterated construction, adelic divisors and the two height inequalities
    (Parts III–VI and the later parts).

  The siblings are named in prose only. Each is later in the order, so none is on a *Needs* line. In
  this part their contributions are hypotheses.

## Scope

**What this part owns.** Thirteen filed sections in five layers, with two general targets. The
dependencies force this order:
- Layer 2 uses Layer 1 (1.1(a) for P_r and boundedness);
- Layer 3 uses Layer 2;
- 4.10 and 4.11 use Layers 2–3 (4.10 through 3.6 and 4.9; 4.11 through 3.7 and 1.2(d));
- 5.12 stands alone.

1. *Approximate relations and averages at a scale* (Layer 1).
   - 1.1: the relations ≼_r, ≺_r, ≤ₐ_r, =ₐ_r on R_G at an element r ∈ R_G, through the scale
     ρ(r) = of(max(2, abs(val r))); P_r, m_r and κ_r; smallness at r and summing approximate
     relations over a type small at r.
   - 1.2: averages (resampling one coordinate, bounds), internal intervals with tick, telescoping
     over predecessors, residues at a smaller scale, and congruence modulo m_g.
2. *Systems of labels and tickets* (Layer 2).
   - 2.3: the definition (1)–(11), len, leak and γ; supermodularity, images, rectangles, graphs,
     bounded cuts and labels, and the comparison (g).
   - 2.4: tickets, K, H, m, factoring, the preorder and its laws (a)–(j).
   - 2.5: cuts as tickets, and the defect of supermodularity as an increment.
3. *Twists and independence* (Layer 3).
   - 3.6: twists Tw(a, b; p) and penalties, (a)–(l).
   - 3.7: squares Sq(a, b, c, e; p), (a)–(f), with the tests (f).
   - 3.8: independent families over a type small at r, derived from squares (a), with (b) and the
     discounts (c).
4. *Exact complexes, pencils and joins* (Layer 4).
   - 4.9: spans and exact complexes, (a)–(e).
   - 4.10: pencils, (a)–(e) (headlines (d), (e)).
   - 4.11: systems of joins, biproduct labels, cubes of twists, (a)–(f) (headline (f)), with the
     bicone comparison.
   - 4.14: the calculus in every algebraic length category over an ordered field (G1).
   - 4.15: pencils of commuting endomorphisms of a module of finite length (G2).
5. *Corrected slot bundles* (Layer 5). 5.12: the budget price(A)·ν_s of a vertical map (C8).
6. *Comparisons.* 6.13: the manuscript's account (§§7.5.6–7.5.8 of M1) and what applies this part.

**Boundaries.**
- *Imported by name and section, never restated*: the sections of C2 (Suppliers).
- *Not in this part*: C11.
- *Hypotheses here, supplied by Part II*: the existence of systems of labels, bounded labels,
  biproduct labels, twists and spans for graded weak curves, and the squares and cubes of twists.
  §§3–11 use nothing of Part II.

## Final targets

Notation as filed: G is a scale and C a length category at G (HyperfiniteLengthCategoriesPartIII 2.4).
A system of labels B on C is as in 2.3, with precision r ∈ R_G and slope σ; len = dim/ℓ₀,
leak = D/ℓ₀, γ_a = d_a + σ·len. For f, g endomorphisms of X put lo(U) = g⁻¹U ⊓ f⁻¹U and
hi(U) = g(U) ⊔ f(U).

**H1 — contraction of the cuts of a pencil (filed §10(a)–(d), item 4.10).**
- *Hypotheses.* X is an object of C, f and g are endomorphisms of X with f bijective and f∘g = g∘f.
- *Conclusions.*
  - (a) X → X × X → X, x ↦ (−g x, f x), (x, y) ↦ f x + g y, is short exact.
  - (b) dim lo(U) + dim hi(U) = 2·dim U for every U ≤ X.
  - (c) dim hi(U) − dim U = D(g(U), f(U)), which is D(q(U), U) when f∘q = g; and
    len hi(U) − len lo(U) = 2·leak(g(U), f(U)).
  - (d) For every endomorphism t of X commuting with f and with g, and all U, V ≤ X:
    D(t(lo U), lo V) + D(t(hi U), hi V) ≤ 2·D(t(U), V), an exact inequality.
- *Status.* T1. *Locator.* OAI26lib MW/Ticket/Pencil.lean (`Label.Pencil.dim`, `hi_fee`,
  `leak_ratio`, `leak`, `contraction`). The Lean states these for a pencil; the routes use only
  bijectivity and commutation.

**H2 — cost of a pencil (filed §10(e), item 4.10(e)).**
- *Hypotheses.* B is a system of labels on C, a a label of X and p ∈ R_G. (f, g) is a pencil on a
  of price p: f is bijective, f∘g = g∘f, and some labels l, h of X have Tw(a, l; p), Tw(h, a; p), ι
  admitted from l to a × a, π admitted from a × a to h, and ⟨h, ⊤⟩ ≤ ⟨a × a, ⊤; π⟩.
- *Conclusions.*
  - For every U ≤ X: 2·d_a(U) ≤ₐ_r d_a(lo U) + d_a(hi U) + p·len ⊤.
  - If U is bounded for a, then lo U and hi U are bounded for a, and
    2·d_a(U) ≤ₐ_r d_a(lo U) + d_a(hi U) + 2p·leak(g(U), f(U)).
- *Status.* T1. *Locator.* `Label.Pencil.cost`.

**H3 — one increment pays all penalties (filed §11(f), item 4.11(f)).**
- *Hypotheses.*
  - I is a nonempty internal type, small at r (small at G, and the residue of its internal
    cardinality ≼_r 1).
  - (a, b, c) is a cube of twists with b and c legal: c_empty = a, and for every internal predicate
    s and every i ∉ s some p has Sq(a, b_i, c_s, c_(s+i); p).
  - U is bounded for a, and V is a legal family of cuts bounded for a.
  - K is a system of joins of the family ⟨c_(I∖i), V_i⟩, and L one of the family ⟨c_(I∖i), U⟩.
- *Conclusion.* m(⟨a, U⟩, ⟨c_full, ⊤⟩ ⊔ K_full) =ₐ_r Σ_i pen_(a,b_i)(V_i; U).
- *Status.* T1. *Locator.* OAI26lib MW/Joint/Cube.lean (`TicketCube.mask`), with
  MW/Joint/TicketJoin.lean (`TicketJoin.chain`) and MW/Joint/Stack.lean (`Biprod.bundle`, the
  existence of systems of joins, 4.11(b)).

**The other filed sections** are owned as statements of the roadmap at the ids of C1, with their filed
hypotheses, statuses and Source lines.

**G1 — the label calculus in every algebraic length category (new, item 4.14).**
- *Setting.* Let K be an ordered field, and C an algebraic length category (HyperfiniteLengthCategoriesPartIII
  2.22(a)) whose lengths lie in the additive group of K. Read ≼_r, ≺_r, ≤ₐ_r, =ₐ_r as the relations of
  HyperfiniteLengthCategoriesPartII 1.1(a) for K at r ∈ K. A system of labels on C with values in K
  is the data (1), (3)–(5) of 2.3 with ℓ₀ > 0, r, σ ∈ K, subject to (7)–(11). The laws and legality
  of (2) and (6) are dropped.
- *Statement.*
  - The statements of 2.3(a)–(f), 2.4, 2.5, 3.6, 3.7, 4.9 and 4.10 hold in C as written.
  - The statements of 3.8 and 4.11 hold for every finite index type I, with no smallness hypothesis.
    Sums are ordinary finite sums; internal predicates become finite subsets; `past` is taken for a
    linear order of I; Π_I X is the finite product built from the binary products.
  - The internal statements are the case K = R_G, through HyperfiniteLengthCategoriesPartIII 2.22(b),
    with legality restored.
- *Route.*
  - The routes of 2.3–4.11 use the axioms (7)–(11), the identities of len (modularity, rank–nullity,
    products, dim stop + dim pass = dim U + dim V) and the calculus of objects, maps, images and
    kernels. HyperfiniteLengthCategoriesPartIII 3.23(a) gives that calculus in every algebraic length
    category, and the identity of stop and pass follows from its 3.12(c).
  - Sums of approximate relations over a finite I hold because P_r and m_r are closed under finite
    sums (1.2(f); ValuationsOfOrderedFields 2.3). This replaces 1.1(b), and telescoping over a finite
    linear order replaces 1.2(d).
- *Example of the exact case.* For archimedean K (say ℝ) m_r = {0}, so the relations are ≤ and =,
  and the calculus is exact. Finite-dimensional vector spaces with their dimension
  (HyperfiniteLengthCategoriesPartIII 2.22(c)) are an instance.
- *Purpose.* This is the generality the routes support. It gives the library an exact degree calculus
  beside `TauCeti.RankDegree`, and it is the form of the headlines statable at the pins (Risks).

**G2 — pencils on a module of finite length (new, item 4.15).**
- *Hypotheses.* R is a ring, M an R-module of finite length, f, g ∈ End_R(M) with f bijective and
  f∘g = g∘f, and lo, hi as above on submodules. Write ℓ for Mathlib's `Module.length`.
- *Conclusions.* The analogues of H1:
  - (a) the sequence of H1(a) is exact;
  - (b) ℓ(lo U) + ℓ(hi U) = 2·ℓ(U);
  - (c) ℓ(hi U) − ℓ(U) = ℓ((g U + f U)/f U), so ℓ(hi U) − ℓ(lo U) = 2·ℓ((g U + f U)/f U);
  - (d) for every t ∈ End_R(M) commuting with f and g and all submodules U, V:
    ℓ((t(lo U) + lo V)/lo V) + ℓ((t(hi U) + hi V)/hi V) ≤ 2·ℓ((t(U) + V)/V).
- *Route.* The routes of H1(a)–(d) with ℓ for dim. Additivity of ℓ on short exact sequences
  (`Module.length_eq_add_of_exact`) gives rank–nullity and modularity.
- *Allowed strengthening.* The design may state G2 for an object of finite length of an abelian
  category, with Tau Ceti's `CategoryTheory.length` and
  `CategoryTheory.length_eq_add_of_shortExact` (TauCeti/CategoryTheory/Abelian/Length.lean). The module
  form is the minimum.
- *Status.* `Suggested.lean` states G2(d) as the roadmap's pencil headline, since it is statable at
  the pins.

## Suppliers

All are earlier in the merge order or on main, except the board-only suppliers marked (Risks).

- **HyperfiniteLengthCategories** (board design, ORDER 530): 4.9–4.11.
- **HyperfiniteLengthCategoriesPartII** (board design, ORDER 528): 1.1, 1.2(b), (d), (e), 2.6(a),
  (b), 2.7(c), (d), 3.8(e), 4.12(b), (d), 4.13(a), (b), (c), (e).
- **HyperfiniteLengthCategoriesPartIII** (board design, ORDER 531): 2.4, 2.7, 2.8, 3.9(c), 3.10,
  3.12(a)–(d), 3.13(a), 3.14(b), 4.15, 4.16; and, for G1, 2.22 and 3.23.
- **ValuationsOfOrderedFields** (open PR #8690, ORDER 527): 2.1(d), 2.2(d), 2.3(a), (d) (C4).
- **InternalWeakCurves** (board; triaged `design`, design job #43396 blocked, no design README yet,
  not in ORDER): 1.1(b) (stop, pass and their dimension identity) and 4.21 (pole budgets, for 5.12).
- **SpecializationToCommonQuotients** (board; design job #47856, not in ORDER): 1.1(a) for 1.2(a).
  Its 1.1(b) is a comparison (C9).
- **SpecializationToCommonQuotientsPartII** (board; design job #47855, not in ORDER): 1.1, 1.4, 2.6,
  2.8(ii), (iii), (v) and (vii), for 5.12 only.
- **RestrictionSpacesOfStationsPartII** (open PR #9230, ORDER 636): 1.1(c) and 1.2(c), for 5.12.
- **RestrictionSpacesOfStationsPartIII** (open PR #9112, ORDER 637): 1.6(a), for 5.12.
- **RankAndOrderOfVanishing** (open PR #7620, ORDER 61): §4.1 at σ = 1/2, a hypothesis carried by
  setups in 5.12 (C3).
- **Comparisons, on main:** GraphConnectivityAndFlows §4.1; AInfCohomology §AI.1.7;
  SlopesOfHermitianVectorBundles §§1.5, 2.1 (under RiemannHypothesisForDirichletLFunctions);
  EntropyAndSourceCoding §§1.1, 1.2; ProbabilisticAndMetricNumberTheory §5.1a.
- **Comparison, board-only:** SlopeLawsAndMaximisersPartII (prose only, C10).
- **Pinned libraries.**
  - Comparisons:
    - `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.nsmul_le_sum_of_le_card_filter_mem`
      (TauCeti/Order/Lattice/Submodular.lean);
    - `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean) and `TauCeti.RankDegree.shift`
      (…/Shift.lean);
    - `TauCeti.koszulCochainDifferential`, `TauCeti.koszulCochainDifferential_koszulCochainDifferential`
      and `TauCeti.comp_mem_koszulCoboundaries_of_mem_koszulCocycles`
      (TauCeti/RingTheory/KoszulComplex/Commuting.lean);
    - `TauCeti.labelEntropy_restrict_mono`, `TauCeti.labelEntropy_restrict_union_add_inter_le`,
      `TauCeti.labelEntropy_pair_eq_add` (TauCeti/InformationTheory/LabelEntropy.lean) and
      `TauCeti.mul_labelEntropy_le_sum_labelEntropy_restrict` (…/LabelEntropy/Shearer.lean);
    - Mathlib `CategoryTheory.Limits.Bicone` (Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean).
  - Inputs of G2: Mathlib `Module.length` and `Module.length_eq_add_of_exact` (Mathlib/RingTheory/Length.lean);
    optionally Tau Ceti `CategoryTheory.length` and `CategoryTheory.length_eq_add_of_shortExact`.
- **No additions** are asked of any supplier. The filing writes none, and none is needed: every cited
  clause stands at its supplier as cited, up to the renumberings of C2–C4.

## Consumers

- **PointInsertionForFlagsPartII** (#46093): §§1(a), 1(b), 3, 3(f), 3(g), 6, 7, 9(d), 11, 11(b), 13.
  It names the clauses of this part that its model supplies: a system of labels (its §1(e)), bounded
  labels (its §3(c)), biproduct labels (its §5(c)), twists (its §6(b), (f)) and spans (its §6(e)).
- **PointInsertionForFlagsPartIII** (#46194, quadratic charges): §§1, 1(b), 2(b), 2(e), 3, 3(g), 6,
  10, 10(b)–(e).
- **PointInsertionForFlagsPartIV** (#46310, the iterated construction): §§1, 1(a), 1(b), 2(a)–(e),
  3, 3(a), 3(f), 3(g), clause 3(7), 4, 4(f), 5, 5(b), 5(d), 6, 6(a), 6(f)–(j), 8, 8(b), 8(c),
  11(b), 11(f).
- **PointInsertionForFlagsPartV** (#46406, coordinate recovery and repair): §§1(a), 1(b), 2(b),
  2(c), 3, 4 (definitions, (b), (c), (e)), 5, 5(b), 6, 11 (definitions, (b), (f)).
- **PointInsertionForFlagsPartVI** (#46660) cites no section of this part.
- **Later parts** (adelic divisors; the two height inequalities, not filed): by §13, §§2(b), 2(d),
  2(e), 2(f), 7(f), 8(a), 11 and 12. A roadmap on the axial descent of tunings (not filed) is said
  to apply §12.
- **Through the family**, its end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing) consume
  the two height inequalities of the last part. Those goals are named only.

## Sources

| Key | Work | Locators | Where read; licence class |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | C5: §§7.5.6–7.5.8 with Definitions 7.37–7.41 (pp. 460–462), disjoint supports and excess intersection (p. 463), the pencil complex and (7.8) (pp. 464–465), Lemma 3.19 (p. 38) | openai/math at commit 25d68c0, paper.pdf; author-page (Apache-2.0); certified |
| OAI26lib | The formal library in the same repository, lean/OAI | MW/{Average, Dial, Past, Shade, Duplex, VerPrice}, MW/Ticket/{Book, Ticket, Cut, Penalty, Diamond, Batch, Span, Pencil}, MW/Joint/{TicketJoin, Stack, Cube}, SQ/Bill; by file and declaration | same commit, 18 files read through the sources service; author-page (Apache-2.0); certified |

- Both keys are those already used by the family's other packages (SpecializationToCommonQuotients,
  HyperfiniteLengthCategories II–III, …). The package manifest records them, with this part's
  locators and version notes.
- No book or paper is cited. No text is missing, and `needs-references.toml` is not written.
- The standard facts of G2 (additivity of length) are Mathlib's and Tau Ceti's.

## Risks

- **Board-only suppliers (sequencing).** HyperfiniteLengthCategories I–III, InternalWeakCurves and
  SpecializationToCommonQuotients I–II have no roadmap PR. The HLC parts are board designs in ORDER.
  InternalWeakCurves and SpecializationToCommonQuotients I–II are not in ORDER at all, and all three
  are blocked design jobs (#43396, #47856, #47855). Until each is a roadmap PR, the section check reports their ids as
  UNRESOLVED. That is sequencing, not a defect of this design: hold this part's package until they
  are PRs. The ids of C2 are their current ones. If a supplier's design renumbers, follow it.
- **Statability at the pins.** Length categories at a scale, R_G, legality and internal types are
  roadmap objects (HyperfiniteLengthCategories I–III), absent from Mathlib and Tau Ceti. H1–H3 as
  filed, and every internal statement, are therefore not statable in `Suggested.lean`. List them in
  its docstring under "Not statable at the pins", as RestrictionSpacesOfStationsPartIII does. G2 is
  statable with `Module.length` (or `CategoryTheory.length`). The algebraic forms of H2 and H3 under
  G1 are statable once the design writes a system of labels on modules of finite length (or on an
  abelian category with a K-valued length) as a structure of axioms with no sorry'd data. The design
  decides how much of G1 to state in Lean. G2(d) is the minimum acceptance test.
- **§12 rests on a board-only part.** 5.12 is T1 only relative to SpecializationToCommonQuotientsPartII
  2.8(ii), (iii), (v), which has no design yet. If that design changes those clauses, 5.12's route
  must follow.
- **Homonyms.** Ticket, penalty, pencil, cube, budget and label each mean something else elsewhere
  in the family (C7). An unqualified use in a *Needs* line or in Lean names would mislead the section
  check and readers.
- **Size.** Thirteen sections with long routes. The design keeps every displayed inequality of the T1
  routes (C6), and should not shorten them to outlines.
- **Machine-written sources.** M1 and OAI26lib are unrefereed. The routes were checked by hand here
  (report), and the design must not cite M1 as the source of a statement (C10).
