Verdict: design
Name: TensorizationAndEdgeCollisions
Base: none
Owner: none

# Tensorization and edge collisions, Part I: fees, blends, block systems, the selection of an optimal site, tests and grids, and the tensorization theorem

Filed as board issue #45475, Part I of a two-part roadmap. Part II is the open target
TensorizationAndEdgeCollisionsPartII (#45476). The design reads the whole filed text in
`packages/TensorizationAndEdgeCollisions/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C11, the general statements G1–G7, the additions A1–A2 and the notes
N1–N2 below. The report (`reports/TARGET-TensorizationAndEdgeCollisions.md`) records the searches
and the checks.

The most important items:
- **C3 (three suppliers exist nowhere).** The filing takes its lattice and flag notions from
  ArithmeticSystemsOnShiftedLattices ("AS"). It takes the flag theory, Gaussian families and chambers
  (its "T-a") from "the roadmap of flags and Gaussian families", and sites and spaces of sites (its
  "T-b") from "the roadmap of board systems". The last two are described only in words.
  - None of the three is on main, in an open roadmap pull request, in a board package or in a board
    issue (searched, report).
  - So the design cites them in prose and in contract paragraphs only, never on *Needs:* lines.
    Each is a named input, as filed.
- **C4 (the metric half of the Conventions has an owner).** ContinuousRankLatticesAndFiltrationsPartII
  (open roadmap pull request #7002, merge order 570) owns most of the cone facts the filed Conventions
  attribute to AS:
  - chord(x, y, t) is its geodesic point p_t(x, y) (1.1);
  - the norm, the pairing and its homogeneity are its 4.1;
  - the cone sum x ∔ y is its box sum x ⊞ y, with the laws of 4.2;
  - cone-flats are its flat sets (4.4).

  The design cites these and does not restate them. Two cone facts the filing uses are stated
  nowhere: the general form of the criterion for x ∔ y, and the calculus of additive triples. They
  are the additions A1 and A2.
- **C5 (gates).** The gates of ExistenceOfInitialSquares §1 are, by that brief's C4, the
  permutations of finite width of ControlledPermutationNetworks 1.1–1.2 at W = ℕ (open pull request
  #8661, merge order 589). Renaming along an embedding is its 1.3. The design cites these.
- **G1–G7 (general statements, principle 3).** Several filed statements are special cases that the
  same routes prove in general:
  - the exposure with any countable family of fee tests;
  - lexicographic extrema in any countable product of linear orders;
  - centres and the filter of blends for any mean on bounded functions, at any pair of thresholds b < a;
  - the tensorization class at any thresholds (C, θ) with θ < 1 − 2/C;
  - the algebra of two blocks for any pair of len-orthogonal sets.

  Each becomes a final target beside the filed one.
- **R1–R2.** The headline is not statable at the pins: it needs a flag theory and sites. The
  acceptance test states the sections that are ordinary mathematics (C9).

## Scope

**Why `design`.**
- The target restates one block of the collection's Lean development:
  - `ShaFiniteness/Scale.lean` and `Ops/Term.lean`;
  - the folder `ShaFiniteness/Tensor`, 24 files.

  All 26 files were read at commit 25d68c0 (report), together with six of the files the filing
  locates but does not restate: `Ops/{Site, Space}.lean` and `Flags/{Basic, Canonical, LayeredEq,
  Lives}.lean`. The other `Flags/*` and `HeckeWeil/AR/*` files were not read.
- No roadmap on main, no open roadmap pull request and no board filing restates these files.
- It continues no existing roadmap in one direction, so it is not a Part II. It is Part I of a new
  roadmap whose Part II is the open target #45476, as filed.
- The name is used nowhere. `roadmaps grep` finds no "TensorizationAndEdgeCollisions" on main or at
  any open head. It is absent from `merge-order/ORDER.txt`. On the board only the consumers below
  name it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report, "Searches").
- *TensorizationAndEdgeCollisionsPartII* (#45476, filed after this one) is Part II of the same
  roadmap. It takes Part I's §2(a)–(e) and §5 and plans other objects: rare differences, exponential
  moments, packets, stars and the edge collision. It is a consumer, so there is no merge.
- *SwitchActivationAndDetection I, III, IV, V, VI* (#45539, #45541–#45544) and
  *TateShafarevichFinitenessPartII* (#45545) cite this roadmap's §§1(a)–(d), 2(a)–(e) and 5 as
  inputs. Their "fee functionals" are this §1(b). They are consumers.
- *ContinuousRankLatticesAndFiltrations I–IV* (#6941, #7002, and Parts III–IV) restate another
  collection's library (AAC26/LSABC26). They own continuous rank lattices, L² filtrations, joint rank
  measures, the cone of L² filtrations and, in Part II, the metric cone facts of C4.
  - Part I 13.3 has independent families of one-coordinate subspaces in a finite-mass system,
    rank(S ∩ T) = rank(S)·rank(T). That is a comparison for block systems, not the same object:
    block systems are monotone families of complete sublattices indexed by the subsets of ℕ.
  - Part II 5.2 (inductive means approaching a minimiser) is the finite-sample form of the one-step
    inequality of §4(h). That is a comparison too.
- *QuadraticDistanceLattices* (#45720) restates `RankCircuits` files: lattices with a squared distance
  and shifts. It is a different object and a different block of the library.
- *TateShafarevichFiniteness* (main) names "the tensor models of its Theorem 21.3 and Definition 21.4"
  in its Downstream consumers prose. It owns no statement here.
- *Libraries.* Neither Mathlib nor Tau Ceti has rank lattices, flags, sites, fees, blends, block
  systems or a lexicographic extremum on compact subsets of a product. Tau Ceti has the
  coordinatewise criterion for a lexicographically least point, `TauCeti.isLeast_image_toLex_iff`. It
  also has its existence on closed sets of products of well-ordered spaces,
  `IsClosed.exists_isLeast_image_toLex`. Both are comparisons for §3(c) (G3).

**What this roadmap owns.** The three filed layers, in the filed order, which the dependencies
force: §5 composes §§3–4, §4 needs §3's optimal sites, and §3 needs the fees of §1 and the
pre-models of §2.
1. *Fees, blends, block systems and tensor models* (§§1–2):
   - scales; fees on ℝ^B and their closure;
   - blends (finite binary trees of geodesic interpolations) with their values and leaf weights;
   - terms of a site;
   - block systems on a rank lattice and the algebra and independence of two disjoint blocks;
   - tensor models of a site and approximation for a family of bills;
   - the tensorization class.
2. *Selecting a site; tests, grids and the mean* (§§3–4):
   - pre-models and the selection property;
   - the exposure of a series of fees; lexicographic maxima; optimal sites;
   - tests and scores; centring by copies; matching under a comparison;
   - the consequences of optimality;
   - the selection theorem; grids of scales;
   - centres of bounded families along an ultrafilter;
   - a filter of blends; the mean.
3. *The tensorization theorem* (§5), which is the class of §2(e).

**Headlines.**
- Tensorization (§2(e), proved in §5), and its form at any thresholds (G6).
- The selection theorem (§4(e)): every family of sites with the space property has the selection
  property.
- The general statements that the library lacks: the exposure (§3(b), G2), lexicographic extrema
  (§3(c), G3), and centres and blends for a mean (§4(g)–(h), G4–G5).

**Imported by name and section, never restated.**
- CATZeroSpaces 3.2 (main): minimisers of midpoint strongly convex functions and the variance
  inequality, for §4(g).
- ContinuousRankLatticesAndFiltrationsPartII 1.1, 4.1, 4.2, 4.4 (C4).
- ControlledPermutationNetworks 1.1–1.3 (C5).
- In words (C3): AS (filed §§1–3, 5, 9, 11, 12, 15); T-a; T-b; ExistenceOfInitialSquares §1 (C5).

**Not in this roadmap.**
- The entropy bound of M2 Theorem 21.3(iv) and Lemma 21.12, which the Lean omits. Part II §1
  compares Lemma 21.12.
- The space property for the sites of the arena. The filing asserts none.
- The flag theory's instance (`Flags/Canonical.lean`). It is a closed term of the collection and
  belongs to T-a's roadmap. A Classification line names it.
- The arena step that consumes the class (Consumers).

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id: Layer 1 =
    1.1 (§1), 1.2 (§2); Layer 2 = 2.3 (§3), 2.4 (§4); Layer 3 = 3.5 (§5). If a check refuses ids
    that are not contiguous, number contiguously.
  - Clause letters stay. G1 is a convention and a clause of 1.1(c), with no new letter. The other
    G-statements take the next free letters: 1.2(f) (G6, the class at thresholds), 1.2(g) (G7),
    2.3(e) (G2), 2.3(f) (G3), 2.4(j) (G4), 2.4(k) (G5), 2.4(l) (G6's approximation step), 3.5(b)
    (G6's proof).
  - A Conventions table maps every filed §k(x) to its README id. Consumers cite the filed ids:
    - Part II cites §2(a), (b)(iii), (c)(iii), (d), (e) and §5;
    - SAD I–VI cite §1(a), (b), (c), (d) and §2(a), (b), (d);
    - TSF-II cites §1(b), §2(d)–(e) and §5.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages,
    read on pp. 516–525:
    - §21 (pp. 516–527); Definitions 21.1, 21.2 (p. 516);
    - Theorem 21.3 and Definition 21.4 (p. 517); Lemma 21.5 (p. 518);
    - Definition 21.6 (p. 519); Lemma 21.7 (p. 520); Definition 21.8 (p. 521); Lemma 21.9 (p. 522);
    - Lemma 21.10 (p. 523); Definition 21.11 (p. 524); Lemma 21.12 (p. 525).
  - The filed `l.` numbers are `build/main.tex` lines, never README locators.
  - Every filed comparison with M2 was checked against the PDF (report). The grids are
    exp(−m − j/m), 0 ≤ j < m²; a scale is good when u_s ≤ 21; the weight on good leaves is 9/10;
    Definition 21.6 forms terms by nonnegative dilations and cone additions; Lemma 21.5 maximises
    Σ_j 2^(−j)·e^(−b_j); Definition 21.11 takes the minimiser along a free ultrafilter, with 2/21 < 1/10.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. Every filed
    `file:line` range lies within its file (report), but these ranges are not README locators.
- **C3. Named inputs from roadmaps that exist nowhere.**
  - AS, T-a and T-b are named inputs, written as the filing writes them: contract paragraphs
    headed "Taken, not restated", with the library files as locators. They are never cited on
    *Needs:* lines. The section check reads a supplier that is on neither main nor a content pull
    request as UNRESOLVED in every form.
  - The sections whose filed *Needs:* lists T-a, T-b or AS say "uses the named inputs T-a, T-b of
    the Conventions" in prose.
  - What each provides, so that the design states it once:
    - *AS*: rank lattices with len and total; shifts and anchors; shifted Hadamard cones; the
      sorting inequality; displacement laws; flags presentations with cut and ind; maximal flats
      containing a flat; joint score laws and the sets seen(U).
    - *T-a*: the flag theory and F(L); gates on a set; chambers with bits and renaming; Gaussian
      families with their action, readings and tensor law; samples; living on a complete
      sublattice; the product rule and its layer form.
    - *T-b*: price laws, sites, atoms, terms, transfers, comparisons, surpluses, main and auxiliary
      twists, and the space property.
  - The T-a paragraph also records that F(L) is a complete CAT(0) metric space with a cone
    structure in the sense of ContinuousRankLatticesAndFiltrationsPartII 4.1, its dilations by
    t ≤ 0 being 0. That is the bridge through which C4 applies.
  - The flag theory is an argument of the class's field. It is not a hypothesis of the roadmap's
    sections beyond what the filing lists, and no section takes a deep term. The collection's
    closed instance (`Flags/Canonical.lean`, the instance of `FlagTheory`) is named in a
    Classification line.
  - When any of the three roadmaps is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Cone facts cited from ContinuousRankLatticesAndFiltrationsPartII.**

  | Filed (Conventions, §§2, 4) | README citation |
  | --- | --- |
  | chord(x, y, t) and the chord inequality (filed "AS §1") | CRLF II 1.1 (p_t(x, y)) |
  | ‖x‖, ⟨x, y⟩, ⟨a·x, b·y⟩ = ab⟨x, y⟩, abs(⟨x, y⟩) ≤ ‖x‖‖y‖ | CRLF II 4.1(b), (c) |
  | ‖x ∔ y‖², superadditivity, t·(x ∔ y) = t·x ∔ t·y, chord(x, y, t) = (1 − t)·x ∔ t·y | CRLF II 4.2(a)–(d) |
  | z = x ∔ y from ‖z‖ ≤ ‖x ∔ y‖ and ‖x ∔ y‖² ≤ ⟨z, x⟩ + ⟨z, y⟩ | CRLF II 4.2(f) |
  | z = x ∔ y from ‖z‖² + ‖x ∔ y‖² ≤ 2(⟨x, z⟩ + ⟨y, z⟩) (the filed form) | addition A1 |
  | the calculus of additive triples (filed "AS §9", `AR/Flat.lean`) | addition A2 |
  | cone-flats | CRLF II 4.4 (flat sets) |
  | maximal flats containing a flat (filed "AS §9(c)") | AS, in words (C3) |

  - The route of §4(d)(i) needs only CRLF II 4.2(f): there ⟨x, y⟩ = 0, so ‖x ∔ y‖² = ‖x‖² + ‖y‖².
  - The routes of §2(b)(ii)–(iii) and the filed Conventions' triple calculus need A1–A2.
  - The len identities of shifted cones (⟨x, 0 + s⟩ = s·len x, len additive on ∔ and affine on
    chords) rest on AS's shifts and len and stay in words (C3).
- **C5. Gates and renaming.**
  - A gate on I ⊆ ℕ is a permutation of finite width of Bits(ℕ) acting within I
    (ControlledPermutationNetworks 1.1–1.2, W = ℕ). Copies along injections are its 1.3.
  - ExistenceOfInitialSquares 1.1 (board design #45324) defines the group of gates by notation only
    (its C4). It is cited in prose.
  - Chambers, bits, readings and the renaming of chambers are T-a's (C3).
- **C6. Choice.** The library defines the centre by `.choose` (`GridCenter.lean`, `Family.center`)
  and F(L) by `.some` (T-a's). The design does neither.
  - §4(g) states existence and uniqueness of the minimiser. cen_u(f) is "the unique minimiser of
    en_u".
  - §4(i)(2) states its claims for the map sending x to the unique minimiser for q ↦ λ_q(x), which
    is well defined by §4(g). Lean statements use a predicate "x minimises en_u".
  - The hyperfilter and `Ultrafilter.of` are Mathlib's.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named
  in a Scope sentence as a supplier. So TateShafarevichFiniteness, TSF-II, SAD and Part II are named
  only there, and the filed "TateShafarevichFiniteness (§4(b))" goes there (C11).
- **C8. One name per object.** One Notation table fixes each of the following.
  - *site*: T-b's, against Mathlib's Grothendieck topologies and sites (`CategoryTheory.Sites`). Say
    once that no Grothendieck topology is meant.
  - *fee*: §1(b), against the fee of a cut map in MinimalCostLifts (#45556, another object) and "the
    fees" of SimultaneousArithmeticRealization §17(c), as used by ExistenceOfInitialSquares.
  - *block system*: §2(a), against blocks of a group action (Mathlib `MulAction.IsBlock`; BelyiMaps
    1.4, PolynomialGaloisGroupsPartIII).
  - *tensor model*: §2(d), against K-flat tensor models (EnhancedDerivedSheaves) and the hyperfinite
    tensor model (VonNeumannAlgebras).
  - *atom*: of a chamber tuple, against atoms of measures. *score* and *test*: §4(a), against AS's
    scores of a flag.
  - *leaf*: λ_q(x), against a leaf of a blend. Keep both, and say which is meant at §2(d).
- **C9. The acceptance test.**
  - The headline is not statable at the pins (R2).
  - `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd
    data:
    - (1) §1(b): fees (a structure of four fields) and their closure, with the nonnegativity at
      x ≥ 0;
    - (2) §3(c)(i) and G3: the lexicographic extremum on a nonempty compact subset of ∀ n, E n, for
      linear orders E n with the order-closed topology, in the form of
      `TauCeti.isLeast_image_toLex_iff` for the dual order;
    - (3) §3(b) and G2: the exposure, stated as an existence of fees K_n and reals with the filed
      clauses;
    - (4) §4(f): the grids and the shift estimate;
    - (5) §4(g) and G4: existence and uniqueness of the minimiser of x ↦ M(q ↦ d(f(q), x)²) in a
      complete CAT(0) metric space (Tau Ceti `TauCeti.IsCATZeroSpace`), for a positive, linear,
      normalised M;
    - (6) §4(h) and G5: blends with values defined by the predicate of
      ContinuousRankLatticesAndFiltrationsPartII 1.1, restated with the same body as that roadmap's
      Lean file restates its base, and the filter of blends.
  - It reuses no declaration name of the collection (`IsFee`, `Blend`, `BlockSystem`, `TensorModel`,
    `Tensorization`, `Exposure`, `exists_lex_max`, …).
- **C10. Statuses as filed.**
  - Definitions have no status. §1(b), (d) are T1; §2(b), (c) are T1; §2(e) is proved in 3.5;
    §3(b)–(d) are T1; §4 is T1; §5 is T1.
  - G1–G7 are T1, by the filed routes with the parameters changed.
  - Triage re-derived the routes of §2(b)(iv), §3(b), §3(d), §4(b), §4(f)(ii), §4(h) and §4(i)(3)
    and found no error (report). The filed routes rely on AS and T-a facts in words; the design
    keeps them as filed.
- **C11. Stale filed citations.**
  - *"TateShafarevichFiniteness §4(b)"*. TSF on main is numbered 1.1–3.5. The filed §4(b) is a
    number of its filing (board issue #40250), now Downstream-consumers prose. The arena step with
    seven class arguments is TorsionGridTransferMatricesPartV §4(c) (#45538). Its term with no
    class argument, which takes this class, is TSF-II §§3–4 (#45545). So name it under Downstream
    consumers only (C7).
  - *"ExistenceOfInitialSquares §1"*: see C5.
  - *AS section numbers*: they cannot be checked, since AS exists nowhere. Keep them in prose as
    "(AS's filed numbering)".

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C10). The exceptions are what C3 takes in words and C4–C5 cite. The filed text states them; they
are not repeated here. Library locators are files and declarations under
`lean/OAI/NumberTheory/ShaFiniteness` at commit 25d68c0. None of the 32 files read contains `sorry`
or an axiom (report).

**The headline, precisely** (filed §2(e), proved in §5; README 1.2(e) and 3.5).
- *Given:*
  - a flag theory of universe 1 (T-a);
  - types V, B of the lowest universe, with V finite, and w ∈ ℝ^V;
  - a type M of any universe and a family s : M → Site(w, B) with the space property (T-b);
  - fees bill_q on ℝ^B for q ∈ ℚ (1.1(b));
  - some m₀ ∈ M with bill_q(budget of s(m₀)) ≤ 1 for every q.
- *Conclusion:* there are m ∈ M and a tensor model T of s(m) (1.2(d)) such that, for every
  x ∈ X(s(m))^V and ε > 0, some blend t over ℚ satisfies two bounds:
  - d(eval_f(t), φ_T(x)) ≤ ε, where f(q) = scale(q)⁻¹·price(scale(q)·x);
  - avg_g(t) ≥ 9/10, where g(q) = 1 if bill_q(budget of s(m)) ≤ 21 and g(q) = 0 otherwise.
- *Library:* the class `Tensorization` (`Tensor/Interface.lean`) and its instance `tensorization`
  (`Tensor/Theorem.lean`).
- G6 states the same at every (C, θ) with C > 2 and θ < 1 − 2/C.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | scale(q) = e^q; fees on ℝ^B, their sign and closure (coordinates, constants k ≥ 0, sums, k·f, f/k, finite sums); blends over α with eval and avg (G1: any CAT(0) metric space, values by CRLF II 1.1); sites: continuity of a price law, len(atom) = 0, gates on atoms, addr(c), terms fixed by gates off A, monotone in A, carried by a finite set | (b), (d) T1 | `Scale.lean` (`scale`, `scale_pos`, `scale_add`); `Tensor/Fee.lean` (`IsFee` and its lemmas); `Tensor/Tree.lean` (`Blend`, `Blend.eval`, `Blend.avg`); `Ops/Term.lean` (`PriceLaw.cont`, `addresses`, `len_atom`, `act_atom`, `Term.fixed`, `Term.mono`, `Term.finite`) |
| T2 | §2(a)–(e) | block systems; points on A; two disjoint blocks (i)–(vi); independence (i)–(iii); leaves, tensor models, approximation for bill; the class | (b), (c) T1; (e) in 3.5 | `Tensor/Block.lean` (`BlockSystem`, `On`); `Tensor/BlockAlgebra.lean`; `Tensor/BlockIndep.lean`; `Tensor/Interface.lean` (`TensorModel`, `Ops.Site.leaf`, `TensorModel.Approx`, `Tensorization`) |
| T3 | §3(a)–(d) | pre-models and the selection property; exposure; lexicographic maxima (i)–(ii); optimal sites and their existence | (b)–(d) T1 | `Tensor/Selection.lean` (`Pre`, `Selection`); `Tensor/Exposure.lean` (`Exposure`, `exists_exposure`); `Tensor/Lex.lean` (`exists_lex_max`, `optimize`); `Tensor/Optimal.lean` (`Before`, `Optimal`, `exists_optimal`) |
| T4 | §4(a)–(i) | tests, codes, scores and (i)–(iv); centring by copies; matching under a comparison; an optimal site (i)–(iv); selection; grids; centres; a filter of blends; the mean and T_u | T1 | `Tensor/{Test, ApproxTest, Match, Center, Compare, Atom, Slice, Select, Grids, GridCenter, GridBlend, Compatible, Homogenize}.lean` (`blend_filter`, `Family.center`, `Grids.tendsto_translate`, `select`) |
| T5 | §5 | tensorization: the class of §2(e) holds | T1 | `Tensor/Homogenize.lean` (`Selection.tensorize`); `Tensor/Theorem.lean` (instance `tensorization`) |

### General statements beside the filed ones (principle 3)

- **G1. Blends on every CAT(0) metric space** (a convention of 1.1(c)). eval_f(fork(l, r, t)) is the
  geodesic point p_t of ContinuousRankLatticesAndFiltrationsPartII 1.1. Neither completeness nor a
  base point is used. The filed "pointed Hadamard space" is a case. The leaf-weight description of
  avg_f (sum over leaves of f times the product of fork weights on the path) is a clause of 1.1(c),
  proved by induction on the blend.
- **G2. The exposure for any countable family of fee tests** (2.3(e)). Let b, (g_n), o be as in
  §3(b), and let (p_n) be any sequence of fees on ℝ^B. Then there are fees K_n and reals lower_n,
  goal with the clauses of §3(b), where control reads: for every n there are k and C with
  p_n(b(m)) ≤ C whenever K_k(b(m)) ≤ goal + 1.
  - Route: as filed, with p_n in place of the coordinate at a_n. Every place where the filed route
    uses p_n uses only that p_n is a fee.
  - The filed statement is the case where p_n runs through the coordinates of need (and p_n = 0
    when need is empty).
  - This is the library's own intermediate statement (`Exposure.lean`, the structure `Problem` with
    its field of tests).
- **G3. Lexicographic extrema in countable products of linear orders** (2.3(f)).
  - (i) Let E n, n ∈ ℕ, be linear orders, each with a topology for which it is an order-closed
    topology. Then every nonempty compact A ⊆ ∀ n, E n has a point x with y ⪯ x for all y ∈ A, and
    likewise a lexicographically least point. In the form of `TauCeti.isLeast_image_toLex_iff`,
    applied to the dual orders, x is the greatest element of toLex '' A.
  - (ii) Let u be any filter on ℕ with u ≠ ⊥ and u ≤ atTop. The filed (ii) holds with u in place of
    the hyperfilter, for score : M → ∀ n, E n, if each E n is moreover metrizable.
  - Routes: as filed. Order-closedness gives the closed sets {x : y_n ≤ x_n} and Hausdorffness. In
    (ii), a limit along u is a cluster point of the sequence, and in a metrizable space that gives
    a convergent subsequence.
  - The filed (i), (ii) are E n = ℝ with u the hyperfilter.
  - Tau Ceti's `IsClosed.exists_isLeast_image_toLex` asks closed sets and well-ordered coordinates.
    G3 asks compactness instead and applies to ℝ.
- **G4. Centres for any mean** (2.4(j)).
  - Let X be a complete CAT(0) metric space and α a set. Let f : α → X be bounded, and let M be a
    positive, linear, normalised functional on the bounded real functions on α. Then
    en(x) = M(a ↦ d(f(a), x)²) is nonnegative and CN-convex along geodesic points, with
    en(z) ≤ en(x) + 2·d(x, z)·B for a bound B of d(f(·), z). It has exactly one minimiser.
  - Route: the filed one. M2 Definition 21.11 uses only that its mean is positive, linear and
    normalised, as its text says. Then CATZeroSpaces 3.2.
  - The filed §4(g) is α = ℚ with M(h) = lim_u avg_n(h). The shift invariance stays grid-specific
    (§4(g), last clause).
- **G5. The filter of blends for any mean and any thresholds** (2.4(k)).
  - Let X, α, M be as in G4, and g : α → ℝ with g ≤ 1 and M(g) ≥ a. Then for every b < a there is
    a proper filter on the blends over α along which avg_g ≥ b eventually and eval_f → cen_M(f), for
    every bounded family f.
  - Route: the filed one. Averaging becomes M, inf_q loss(t_q) ≤ M(q ↦ loss(t_q)) by positivity and
    normalisation, and 2k/21 becomes k(1 − a). Then take r with k(1 − a) < r < k(1 − b).
  - The filed §4(h) is α = ℚ, M = lim_u avg_n, a = 19/21, b = 9/10.
- **G6. Tensorization at any thresholds** (1.2(f) statement, 2.4(l), 3.5(b)).
  - For real C > 2 and θ < 1 − 2/C, call T *approximated for bill at (C, θ)* if the clause of §2(d)
    holds with weight ≥ θ on the q with bill_q(budget) ≤ C.
  - Statement: under the hypotheses of §2(e), some s(m) has a tensor model approximated for bill at
    (C, θ), for all such (C, θ) at once (one m and one T).
  - Route: as §§4(i)(3) and 5. C ≤ C·g(q) + bill_q(budget) gives avg_n(g) ≥ 1 − 2/C u-eventually,
    and G5 with a = 1 − 2/C, b = θ applies. T_u does not depend on (C, θ).
  - The filed class is (C, θ) = (21, 9/10). The consumers use that form, and it stays as filed.
- **G7. Two len-orthogonal sets** (1.2(g)). Let P, Q be subsets of a shifted Hadamard cone, each
  containing 0 and closed under nonnegative dilations and ∔, with ⟨a, b⟩ = len a·len b for a ∈ P and
  b ∈ Q.
  - Then §2(b)(ii)–(v) hold for x, x′ ∈ P and y, y′ ∈ Q.
  - (vi) holds for the points of the flats X, Y lying in P and Q respectively.
  - Route: the filed one, which uses of the block system only that the points on A and on B form
    such sets (§2(a)) and the factorisation (i).
  - The filed §2(b) is P = points on A, Q = points on B.

No other filed statement is a special case of a more general one that the sources support:
- the grid exponents −n − i/n! and the constants 5/4, 8/9, 7/4 of §3(b) are the route's
  parameters, not restrictions of a theorem;
- "≤ 2 for infinitely many n" in the selection property comes from those constants. A form with
  1 + δ would need a new route, which the sources do not give;
- the universe and type constraints of sites (V, B : Type, L : Type 1) are T-b's.

## Suppliers

**On main.**
- CATZeroSpaces 3.2 (`exists_isMinOn_of_midpoint`, `IsMinOn.add_mul_dist_sq_le`), for §4(g) and G4,
  with F = X, G = en and c = 1.

**Open roadmap pull requests** (in the merge order, before this roadmap).
- ContinuousRankLatticesAndFiltrationsPartII (#7002, merge order 570): 1.1, 4.1, 4.2, 4.4 (C4); the
  additions A1–A2.
- ControlledPermutationNetworks (#8661, merge order 589): 1.1–1.3 (C5).

**On the board** (prose only).
- ExistenceOfInitialSquares (design #45324): 1.1, gates by notation (C5). It does not cite this
  roadmap, so there is no cycle.

**Named inputs described in words** (C3, not in the merge order, exist nowhere): AS; the roadmap of
flags and Gaussian families (T-a); the roadmap of board systems (T-b).

**Libraries** (all present at the pins, report).
- Mathlib:
  - `ProbabilityTheory.IndepSets.indep'` (needs `IsZeroOrProbabilityMeasure`);
  - `ProbabilityTheory.IndepFun.map_add_eq_map_conv_map`, the additive form of
    `IndepFun.map_mul_eq_map_mconv_map`, for a finite measure and measurable maps;
  - `IsCompact.exists_isMaxOn`, `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`,
    `IsSeqCompact.isCompact`, `ConcaveOn.le_map_sum`;
  - `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop`, `Ultrafilter.of`, `Ultrafilter.of_le`.
- Tau Ceti:
  - `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`,
    `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`;
  - comparisons: `TauCeti.isLeast_image_toLex_iff`, `IsClosed.exists_isLeast_image_toLex`.

**Additions** (to ContinuousRankLatticesAndFiltrationsPartII, Layer 4; not asked by the filing).
They are recorded here because the filing attributes them to AS, which exists nowhere, while CRLF II
owns box sums and flat sets.
- **A1 (the criterion in its general form; beside 4.2(f)).** On a CAT(0) metric space with a cone
  structure, if ‖w‖² + ‖x ⊞ y‖² ≤ 2(⟨w, x⟩ + ⟨w, y⟩), then w = x ⊞ y.
  - Route: by 4.2(b), d(w, x ⊞ y)² = ‖w‖² + ‖x ⊞ y‖² − 2⟨w, x ⊞ y⟩ ≤ 0.
  - 4.2(f) is the case where ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩, since then the left
    side is at most 2‖x ⊞ y‖².
  - Searched: CRLF I–IV, CATZeroSpaces, Tau Ceti `Topology/MetricSpace/CATZero*`. Only 4.2(f) is
    stated.
- **A2 (additive triples; beside 4.4).** Call (a, b, c) additive if ⟨a ⊞ b, c⟩ = ⟨a, c⟩ + ⟨b, c⟩.
  Then (a ⊞ b) ⊞ c = a ⊞ (b ⊞ c), the triple (b, c, a) is additive, and (a ⊞ c) ⊞ b = (a ⊞ b) ⊞ c.
  - Route: the filed one (Conventions): A1 at w = (a ⊞ b) ⊞ c with 4.2(a)–(b), then the two
    expansions of ‖w‖², then rotation.
  - 4.4(a) is the consequence for a set all of whose triples are additive.
  - Searched: as A1. CRLF II 4.4–4.6 need whole flat sets or opposite pairs.
- *Fallback.* If CRLF II's package does not take A1–A2, the design states them in 1.2 as own
  sections, with the filed routes and an own-section gap record, and keeps the sentence "belongs in
  ContinuousRankLatticesAndFiltrationsPartII Layer 4". On *Needs:* lines cite them in the layer
  form "ContinuousRankLatticesAndFiltrationsPartII Layer 4 (its section on box sums)" until the port.

**Notes for other designs.**
- **N1 (for the eventual triage of AS, the flags roadmap and the board-systems roadmap).** The
  collection's canonical F(L) (`Flags/Canonical.lean`) is built from the filtrations of L. CRLF II
  7.2 states that the L² filtrations of a continuous rank lattice form a Hadamard space with a cone
  structure, whose box sum is the sup-convolution and whose pairing is the mixed moment. CRLF I
  owns continuous rank lattices (1.1), L² filtrations (3.1) and joint rank measures (4.2).
  - A future AS filing overlaps these and must be compared with them object by object.
  - When it is filed, this roadmap's C3 paragraphs become *Needs:* citations.
- **N2 (for TensorizationAndEdgeCollisionsPartII's design).** Part II cites §2(b)(iii) and §2(c)(iii).
  Under C1 they are 1.2(b)(iii) and 1.2(c)(iii). If it uses only the factorisation of mixed
  pairings, it may cite G7 instead.

## Consumers

Name these only under Downstream consumers (C7).
- **TensorizationAndEdgeCollisionsPartII** (#45476): block systems, their algebra and independence,
  tensor models and the class (§2(a)–(e)), and §5.
- **SwitchActivationAndDetection**:
  - Part I (#45539): blends, §1(c);
  - Part III (#45541): scale §1(a) and fees §1(b), its "fee functionals";
  - Part IV (#45542): §1(a), §1(d), §2(a) and the block law;
  - Part V (#45543): tensor models;
  - Part VI (#45544): §2(a), (b), (d) and Approx.
- **TateShafarevichFinitenessPartII** (#45545): fees §1(b), tensor models and approximation §2(d),
  and the class §2(e) with its term §5. Its §§3–4 use the class in the arena step of
  TorsionGridTransferMatricesPartV §4(c) (#45538).
- Through TSF-II: TateShafarevichFiniteness (main), the family's end goal. It is not a direct
  consumer, and its README names Theorem 21.3 only in prose.
- The collection's packing and rank files import the block files (filed). No board filing restates
  them yet.

Merge order: after CRLF II and ControlledPermutationNetworks, and after ExistenceOfInitialSquares
once it is ordered. It goes before Part II, SAD I, III–VI and TSF-II.

## Sources

Both sources are in `packages/TensorizationAndEdgeCollisions/sources.toml`, under the keys of the
family's other briefs. The service fetched each from the authors' repository at commit 25d68c0
(licence class author-page, Apache-2.0; machine-written, not refereed) and certified it. No text is
missing, and `needs-references.toml` is not written.

| Key | Work | Locators (printed pages = page positions) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | §21 pp. 516–527; Definitions 21.1–21.2 p. 516; Theorem 21.3, Definition 21.4 p. 517; Lemma 21.5 p. 518; Definition 21.6 p. 519; Lemma 21.7 p. 520; Definition 21.8 p. 521; Lemma 21.9 p. 522; Lemma 21.10 p. 523; Definition 21.11 p. 524; Lemma 21.12 p. 525 | the comparisons opening §§1–5 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI/NumberTheory` at commit 25d68c0 | the files and declarations of the Final targets; located: `Ops/{Site, Space}.lean`, `Flags/{Basic, Canonical, LayeredEq, Lives}.lean` | the routes, read as text |

- No book or paper is cited, and none is needed.
- G1–G7 and A1–A2 are written in full from the cited sections, Mathlib and Tau Ceti.
- The lexicographic maximum (§3(c)) and the specialisation of CATZeroSpaces 3.2 (§4(g)) are written
  here, as filed.

## Risks

- **R1. Three suppliers exist nowhere (C3).**
  - AS, the roadmap of flags and Gaussian families and the roadmap of board systems are not filed.
    Every section beyond §1(a)–(c), §3(b)–(c) and §4(f)–(h) rests on their notions.
  - The design can be written now, with those notions taken in words, as the filing does.
  - But a reviewer may ask for owners. Until they are filed, the merge order cannot place them, and
    the section check accepts them only in prose.
  - A later filing of AS may rename or renumber what C3 takes (N1).
- **R2. The headline is not statable at the pins.** Flag theories, F(L), Gaussian families and sites
  are not in Mathlib or Tau Ceti. `Suggested.lean` holds the forms of C9.
- **R3. Overlap of AS with CRLF I–II (N1).** The cone of flags of the collection and the cone of L²
  filtrations of CRLF II 7.2 are likely the same object in the canonical instance. This roadmap
  cites CRLF II only for metric cone facts that hold in every CAT(0) cone, so it is safe either way.
  The overlap is for AS's triage to settle.
- **R4. Additions (A1–A2).** If CRLF II's package refuses them, use the fallback, own sections in
  1.2, which costs one record each.
- **R5. Choice in the library (C6).** `Family.center` and F(L) are choice definitions. The design
  states the centre by its characterising property. Nothing in the routes changes.
- **R6. Words (C8).** site, fee, block system, tensor model, atom, score and leaf collide with other
  objects. The Notation table fixes them.
- **R7. Unrefereed sources.** The library and manuscript are machine-written and unrefereed. The
  manuscript is a comparison only. The 32 library files read contain no `sorry` and no axiom. The
  `HeckeWeil/AR/*` and the other `Flags/*` files the filing cites for AS and T-a facts were not
  read (they are not restated here).
