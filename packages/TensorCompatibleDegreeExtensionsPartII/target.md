Verdict: part-ii
Name: TensorCompatibleDegreeExtensionsPartII
Base: TensorCompatibleDegreeExtensions
Owner: none

# Degree extensions compatible with the tensor product, Part II: trials of an extension, ballots and winners, the reduction of the extension to three statements, closedness by limits of trials along a countably incomplete ultrafilter, and the existence of a winner by lexicographic maximisation

## Scope

This is Part II of the family TensorCompatibleDegreeExtensions. Each part is its own board target:

- Part I, TensorCompatibleDegreeExtensions (#46285; triaged `design`, brief at
  `packages/TensorCompatibleDegreeExtensions/target.md`; design job #47921, not yet written). It defines carpets
  over a symmetric monoidal preadditive base category, their conditions and calculus, embeddings, and states the
  extension of the degree (E) (its 2.15) as a hypothesis.
- Part II, this entry (#46373). The filed text (`packages/TensorCompatibleDegreeExtensionsPartII/filed.md`) is the
  specification, and the design reads all of it.
- Later parts, not filed yet: the proofs of conditioning (Cn) and peeling (Pe), and with them (E); slices,
  simulation and the realization of a ready carpet.

**What this part owns.** A *setup* is a pair (P, N) with P a carpet over S that is an input with the predicate N
(Part I 2.11). For one setup this part studies:

- *trials*: a carpet Q over S, an embedding e : P → Q (Part I 2.14) and a tolerance tol ∈ [0, 1], subject to
  (T1)–(T8) of filed (1.2) (Q symmetric; top degrees kept; variations of P stay variations; slopes of designated
  objects in [−tol, tol]; pure pairs against old cuts; regularity of strips and the strip formula of the grid rule
  as a lower bound, with the exact difference under variations);
- *tilts* (two penalties of one nonnegative weight) and tilted degrees;
- *requests* and *references*, a mutually inductive family indexed by the objects, *tickets* (an object with a
  request on it) with a well-order that refines depth, *ballots* (a trial with a regular vote for every request),
  their *scores*, *sharp ballots* and *winners* (sharp with dense votes);
- the *product condition* (cylinder rule, purity, and the convolution bound for tilted degrees) and the four
  statements (K) closedness, (X) existence of a winner, (Cn) conditioning, (Pe) peeling;
- the *reduction* (filed (3.8)): (X), (Cn), (Pe) imply (E);
- the *limit* of a family of ballots along a countably incomplete ultrafilter, a trial of tolerance zero built
  from the onto rank cones and relaxed degrees of SlopeLawsAndMaximisersPartIII, and from it the proof of (K)
  (filed (4.9));
- *lexicographic maxima* of the closures of lower sets of score vectors over a well-ordered index set (filed (5.1),
  general mathematics), the sharp ballot they give under (K), the restriction of a sharp ballot to the closure of
  its votes, and the proof that (K) implies (X) (filed (5.7));
- the calculus of tilted degrees on tensor products (filed §6), which no headline of this part uses and which the
  later part on peeling consumes (filed §6, "Use").

So, with (4.9) and (5.7), (Cn) and (Pe) alone give (E). Both stay hypotheses, stated in full: no instance of
either is claimed or assumed here.

**Why `part-ii`.** The part continues Part I in Part I's own direction and starts where Part I stops.

- Part I defines the language and stops at the statement (E), which it proves in no case. Its brief lists this entry
  as the next part and as its consumer, citing Part I by the filed item numbers (Part I brief, Scope and Consumers).
- Every section here applies Part I and restates none of it: §1 uses Part I §§1, 2, 4.5, 4.8; §2 uses Part I 1.4,
  2.7, 2.8, 2.13, 4.2, 4.3, 4.8; §3 uses Part I 2.3, 2.11, 2.14, 2.15, 3.1, 3.4, 3.5, 3.9, 4.3, 4.4, 4.6, 4.8, 5.1–5.3; §4 uses Part I 1.2,
  1.4, 2.3, 2.14, 3.2, 3.6, 3.7, 4.2, 4.6; §5 uses Part I 1.4, 2.14, 3.1, 3.2, 3.8, 4.2, 5.1, 5.2; §6 uses Part I 1.2,
  1.4, 3.4, 3.6, 4.1–4.3, 4.6.
- As a roadmap: "TensorCompatibleDegreeExtensions, Part II: trials, ballots and winners, the reduction of the
  extension of the degree to existence, conditioning and peeling, closedness by limits along a countably incomplete
  ultrafilter, and the existence of a winner".

**Not a duplicate.** No roadmap on main, no open roadmap pull request (563 searched by the tool), no board package
and neither pinned library states trials of a carpet, requests, tickets, ballots, sharp ballots or winners, the
product condition for tilted degrees, a limit carpet along an ultrafilter, or a lexicographic maximum over a
well-ordered index set (report, "Searches"). "relaxed degree" has no match outside the board. The nearest objects
are owned elsewhere and are suppliers or comparisons:

- rank cones, valued cones and relaxed degrees: SlopeLawsAndMaximisersPartIII (supplier);
- penalties and penalised degrees: SlopeLawsAndMaximisersPartII 3.5(e) (supplier; a tilt is a penalised degree of
  D + 2w·len, filed (1.3));
- lexicographic extrema on compact or closed subsets of products indexed by ℕ: TensorizationAndEdgeCollisions
  §3(c) (its triage's G3) and Tau Ceti `IsClosed.exists_isLeast_image_toLex` (comparisons; C4).

**No merge.** I compared the target, by mathematical object and by the source files each restates, with every open
target and design on the board (report, "Consolidation"):

- **TensorCompatibleDegreeExtensions** (design #47921) is the base. It plans carpets, their calculus and the
  statement (E); its brief scopes trials, ballots and winners out and names this entry for them. Different theory,
  same family: a Part II, not a merge.
- **SlopeLawsAndMaximisersPartIII** (#46191) and **AbelianCategoriesWithLengthPartIV** (#47006) own the limits of
  lattices that §4 applies; both name this entry as a consumer.
- **FunctorsOnRankUltraproducts I–V** (#47924, #46329, #46789, #47031, #47188) take rank ultraproducts of
  categories and their tensor products. Here the base category S is fixed and only the lattices of cuts vary along
  the ultrafilter; that brief already says this entry needs no section of it.
- *Homonyms, other objects*: tickets of PointInsertionForFlags, MinimalCostLifts and PreparationAtComplexPlaces;
  penalties of SpecializationToCommonQuotients and PointInsertionForFlags; tilts of PlacesAndFreshTilts (later
  parts); the vote of ClippedMotionOfFlags; Ballot.lean of ArithmeticTensorProductFormulaPartIV and the ballots of
  NoPatchRuleByDiagonalizationPartX.

**Boundaries.** Imported by name and section, never restated:

- Part I: base categories and carpets (1.1)–(1.4); derived cuts (2.1); the conditions (2.2)–(2.13); embeddings and
  improving embeddings (2.14); (E) (2.15); the calculus (3.1)–(5.4).
- SlopeLawsAndMaximisers I–III, ContinuousRankLatticesAndFiltrations and its Part III, and
  LengthSpacesAndPointedLimitsDictionary, with the sections listed under Suppliers.
- Mathlib: ultrafilters and the ultrafilter lemma, well-orders, the lexicographic order on Π-types and its complete
  linear order, product compactness, closed sets and ultrafilters.
- Not here: the proofs of (Cn) and (Pe) and of (E) (later parts); tensor products on additive categories with cuts
  (TensorAbelianEnvelopes); rank ultraproducts of categories (FunctorsOnRankUltraproducts).

## Constraints for the design (binding)

- **C1, ids are the filed item numbers; six layers.** Follow Part I's convention (its brief, C1): the filed item
  (n.m) becomes section n.m of Layer n, with its clause letters unchanged; no filed item is renumbered; a new item
  takes the next free number in its layer, a new clause the next free letter at the end of its item; every section
  heading has the form `### n.m`. The filed grouping "Layer 1 (§§1–3), Layer 2 (§§4–5), Layer 3 (§6)" is not kept.
  The six layers, each named by its mathematics:
  - Layer 1, trials, tilts, requests, ballots and winners (1.1–1.6);
  - Layer 2, the product condition and the four statements (2.1–2.5);
  - Layer 3, properties of trials and the reduction of the extension (3.1–3.8);
  - Layer 4, limits of trials along a countably incomplete ultrafilter, and closedness (4.1–4.9);
  - Layer 5, lexicographic maxima and the existence of a winner (5.1–5.7);
  - Layer 6, tilted degrees on tensor products (6.1–6.3).

  The order is forced for Layers 1–5: Layer 2 uses tilts (1.3) and ballots (1.5); Layer 3 uses Layers 1–2; Layer 4
  uses (3.1)(c), (3.3)(a), (3.6)(d); Layer 5 uses (2.5), (3.2), (3.6), (3.7) and, for its unconditional corollary,
  (4.9). No section of Layers 1–5 uses Layer 6 (checked: §§1–5 cite no item of §6). The masses and moments of (6.2)
  repeat the Check of (2.3): state that computation once, in 2.3, and let 6.2 cite it.
- **C2, the setting is Part I's.** Carpets, the base category and the encoding of degrees are whatever Part I's
  design fixes (Part I brief, C2): Mathlib's `MonoidalCategory`, `SymmetricCategory`, `Preadditive`,
  `MonoidalPreadditive`, chosen biproducts, strictness as a hypothesis or the general form of Part I's G1; degrees
  as SlopeLawsAndMaximisersPartII's design fixes them (its brief recommends values in `WithBot ℝ`).
  - If Part I adopts its G1 (no strictness), the routes here that use transports τ — (3.3)(c), (d), (3.4), (6.3)(b) —
    use the unitors, associators and braidings as moves with constant 0 (Part I's axiom (C8)) instead.
  - Slope laws are predicates, never chosen (Part I brief, C7; the gate refuses `.choose` in definitions). The
    product condition (2.3) reads: for all tilts s, t, the slope laws of D_A + s, D_B + t and D_(s,t) exist and the
    third is ≤_call the convolution of the other two. Existence is the Check of (2.3) (full on ⊤ by
    SlopeLawsAndMaximisersPartII 1.2(b), 3.5(b)); uniqueness is SlopeLawsAndMaximisers 1.2(b).
- **C3, supplier ids.** Cite the board-only suppliers by the ids their briefs fix:
  - Part I: filed (n.m) is n.m (Part I brief, C1).
  - SlopeLawsAndMaximisers: filed §k(x) is 1.k(x) for k ≤ 4 (its C1). So the filing's §§1(a), 1(c), 3(a),
    3(d)–(f) are 1.1(a), 1.1(c), 1.3(a), 1.3(d)–(f).
  - SlopeLawsAndMaximisersPartII: filed §1 is 1.1, §2 is 1.2, §5 is 3.5 (its C2 table). So §§1(a), (b), 2(a), (b),
    5(a)–(c), (e) are 1.1(a), (b), 1.2(a), (b), 3.5(a)–(c), (e).
  - SlopeLawsAndMaximisersPartIII: filed §N is 1.N for N ≤ 4, 2.N for N = 5, 6 (its C1 table). So §§1(a), 2(a)–(c),
    (e), (f), 3(a), (b), 4(a)–(d), 5(b), (c), (g), (h), (k), 6(g)–(j) are 1.1(a), 1.2(a)–(c), (e), (f), 1.3(a), (b),
    1.4(a)–(d), 2.5(b), (c), (g), (h), (k), 2.6(g)–(j). "§4(b)(ii)" in filed (4.1) is the second variant of 1.4(b).

  These are board designs with no content pull request (Risks R1). On *Needs:* lines name them without ids, and put
  the signed ids in each section's Dependencies paragraph; never mix a signed id of a board-only roadmap into a
  *Needs:* line. ContinuousRankLatticesAndFiltrations (#6941), its Part III (#7443) and
  LengthSpacesAndPointedLimitsDictionary (#6314) are open content pull requests: cite them signed, by their own
  numbers, on *Needs:* lines.
- **C4, filed citations that are replaced.** Each was checked (report):
  - *ArithmeticSystemsOnShiftedLattices §2(a)* (rank lattices, rel, rd) exists nowhere: not on main, in an open pull
    request, a board package or the merge order. Replace it as Part I's brief does (its C3): rank lattices are the
    continuous rank lattices of ContinuousRankLatticesAndFiltrations §1.1, rel and rd those of
    ContinuousRankLatticesAndFiltrationsPartIII (Conventions, §§2.1, 2.2). It appears in prose only.
  - *GaussianFamiliesOfFlags §1(b)(4), (6)* (closed sublattices, used in (5.6)). Its own brief marks both clauses as
    cited from ContinuousRankLatticesAndFiltrationsPartIII §5.3(a), (b), the owner (read at the head of #7443: a
    nonempty closed sublattice of a continuous rank lattice contains joins and meets of its nonempty subsets, and,
    if it contains ⊥ and ⊤, is a continuous rank lattice with the same valuation). Cite §5.3(a), (b). This removes a
    supply edge from a board design.
  - *"TensorizationAndEdgeCollisions §3, the addition in its Needs for (c)"* (lexicographic extrema on compact sets
    over a well-ordered index set). No such addition exists: that filing's §3(c) and its triage's G3 are for products
    indexed by ℕ, and its §3 *Needs:* line asks no addition. Tau Ceti has the ℕ-indexed forms only
    (`TauCeti.isLeast_image_toLex_iff`, `IsClosed.exists_isLeast_image_toLex`, TauCeti/Topology/MetricSpace/PiNat.lean).
    Prove (5.1) by the source's recursion (Existence.lean, Feasible and target), which needs no lexicographic
    compactness lemma: define m(i) along the well-order as the supremum of the c with [c] in K̄ (the filed route's
    closing paragraph). By induction along the well-order, the set of these c is nonempty (at a successor it
    contains −∞ through the previous [m(j)] and the lower-set property, at a limit through closedness), closed and
    bounded, so [m(i)] ∈ K̄ (Mathlib `IsClosed.csSup_mem`, or the complete-lattice form); and m ∈ K̄ because K̄ is
    closed and the points [m(i)] converge to m coordinatewise. The rest of the filed route is
    unchanged. TensorizationAndEdgeCollisions and the Tau Ceti lemmas stay prose comparisons. No addition is asked
    of any roadmap.
  - *"SlopeLawsAndMaximisers Part III §1(a)"* for the notion of a countably incomplete ultrafilter: 1.1(a) there is
    the diagonal choice. The notion and its witness form (some n : I → ℕ tending to infinity along U), used in
    (4.9), are LengthSpacesAndPointedLimitsDictionary §1.7 (read at the head of #6314); SlopeLawsAndMaximisersPartIII
    1.1(b)(i), (iii) give it too. The diagonal choice itself stays SlopeLawsAndMaximisersPartIII 1.1(a).
  - *AbelianCategoriesWithLength Part IV §2(a)* (its 2.2(a)) is used only in the sentence of (4.1) identifying the
    limit lattice with that ultraproduct, through SlopeLawsAndMaximisersPartIII 1.4(d). No route needs it: the limit
    is the onto rank cone of 1.4(b). Keep the sentence as a comparison, off *Needs:* lines.
  - *TensorAbelianEnvelopes Part II §4(4.1)* names the sides of cylinders; it enters through Part I 2.1, as in Part I's
    brief (its C4). Prose only.
  - *RankAndOrderOfVanishing §§7, 9, 10(b)* (in "Why") do not exist at the head of #7620; the statement meant is §5.4,
    the short-model joint statement (Part I brief, C12). Prose only; never a supplier.
- **C5, statuses as filed.** T1 means the route written in the section is complete from Mathlib, the cited sections
  and earlier items. Definitions have no status. The items marked "deduced here" keep the mark: (1.1), (1.3), (2.5),
  the Check of (2.3), (5.1), (5.2)(b), the masses and moments of (6.2). (3.8) is T1 given its three hypotheses.
  - (K), (X), (Cn), (Pe) are Prop-valued definitions. They are never classes with instances and never sorry'd data
    (the source has them as one-field classes in Milestones.lean; Part I brief, C6, for (E)).
  - Other statements follow closed proofs of the source: none of the seven files of the folder C03/Carpet/Win has a
    `sorry`, `admit` or `axiom` (report). Word the status as "in the files the Locators name".
  - Turn the filed Source lines (file:line) into file and declaration names, unbackticked: Defs.lean (Setup, Band,
    Trial, Tint, Request, Ref, Ticket, Ballot, Ballot.Sharp, Ballot.Winner); Milestones.lean (Cylinders, joint,
    Product, Win.Closedness, Win.Existence, Win.Conditioning, Win.Peeling); Trial.lean (Setup.refl, Setup.uniform,
    better, input, patch, objective_le, optimal, score_bound, trivial, Win.theory); Ultra.lean (Sequence, Cone,
    Sequence.cone, D, relax, full_total, apply, Q, band, recover_pair, e, orth); UltraTrial.lean (split, move, sym,
    glide, twist, trial, attain, closedness); Existence.lean (Feasible, target, sharp, penalty_inf, penalty_sup,
    force, locus, shrink, ballot, winner, existence); Tint.lean (val_le, supermod, abs_val_sub, ref_dist, full,
    row_right, col_left, tint_iso, row_block, row_strip, row_left, col_right). All filed ranges match these
    declarations (report).
- **C6, the acceptance test.** `Suggested.lean` states, with `sorry`:
  - the reduction (3.8) in the form of G1 and as filed, and the corollary that (Cn) and (Pe) give (E);
  - closedness (4.9): (K) at every setup;
  - existence (5.7): (K) at a setup implies a winner there, and every setup has a winner;
  - the general lexicographic maximum (5.1), which needs Mathlib only;
  - optionally the limit trial (4.7) with G3, and (2.5).

  It restates with identical bodies the definitions it needs from Part I (carpets, embeddings, symmetric, pure, grid
  rule, input, upper, improving, (E)), from SlopeLawsAndMaximisers and its Part II (laws, convolution, ≤_call,
  degrees, fullness, the slope-law predicate), once those designs fix them. Requests and references are a mutual
  inductive family indexed by the objects; tickets a sigma type; the order on tickets a parameter (G2), with the filed
  order as one admissible instance. No `.choose`, no sorry'd data, no `set_option`, imports of the needed Mathlib
  modules only.
- **C7, Lean names.** Do not reuse the source's identifiers: Setup, Band, Trial, Tint, Request, Ref, Ticket, Ballot,
  Sharp, Winner, Cylinders, joint, Product, Closedness, Existence, Conditioning, Peeling, Sequence, Cone, Feasible,
  target, locus, shrink, dyed, row, col, nor Part I's list (Part I brief, C10). Choose names from the mathematics
  (e.g. `IsTrial`, `tiltedDegree`, `IsSharpBallot`, `HasProductCondition`, `ClosednessAt`, `ExistsWinnerAt`).
- **C8, homonyms.** "Ticket", "penalty", "tilt", "vote", "ballot", "request", "trial" and "winner" name other objects
  in other roadmaps (No merge). The set K of (5.1) is not the statement (K) of (2.4). "Ultraproduct" never means
  Mathlib's `FirstOrder.Language.Ultraproduct`. len is a real valuation, not `Module.rank`.
- **C9, comparisons with M3 stay comparisons.** The filed "M3." paragraphs (one line per difference) stay, in the
  README's words, as comparisons. No statement rests on M3 (machine-written, unrefereed). Locators by printed number
  (Sources).

## Final targets

All hypotheses are the filed ones, in the setting of C2, with ids per C1. Locators: the filed item, the declaration
in lean/OAI/NumberTheory/BSD/RADCOM/C03/Carpet/Win of OAI26lib, and the M3 comparison (OAI26RHE).

1. **The reduction (filed (3.8); Trial.lean, Win.theory; compare M3, proof of Theorem 5.39, pp. 507–518).**
   - Hypotheses: (X), (Cn) and (Pe) of (2.4).
   - Conclusion: (E) of Part I 2.15. For every setup (P, N), the carpet Q of a winner W is an input with N and upper,
     and its embedding e : P → Q is improving.
   - Route as filed: (X) gives W; (Cn) gives the product condition, hence purity; (Pe) gives the grid rule and
     upper; the tolerance is 0 and the regular cuts are dense (3.7)(c); then (3.5) and (3.4). T1 given the three
     hypotheses.
   - Corollary (with targets 2 and 3): (Cn) and (Pe) alone imply (E).
2. **Closedness (filed (4.9); UltraTrial.lean, closedness; compare M3 Definitions 5.41, 5.42, pp. 507–508, and the
   paragraph after Definition 5.46, p. 512).**
   - For every setup and every v : T → ℝ: if for every ε > 0 and every finite set s of tickets some ballot has
     tolerance ≤ ε and v ≤ score + ε on s, then some ballot has tolerance 0 and v ≤ score at every ticket.
   - Equivalently (2.5, deduced here): ⋂_(ε>0) cl(Σ_ε^↓) = Σ_0^↓ in the product topology of ℝ^T, so Σ_0^↓ is closed.
   - Route as filed: index set Fin(T) × ℕ directed by inclusion and ≤; an ultrafilter finer than its tails filter
     (Mathlib `Ultrafilter.of`, `Ultrafilter.of_le`), countably incomplete as the second coordinate tends to infinity
     (C4); a ballot per index; the limit trial (4.7) and attainment (4.8). T1.
   - Supporting targets: the limit trial (4.7): (Q_∞, e_∞, 0) is a trial (UltraTrial.lean, trial); attainment (4.8)
     (UltraTrial.lean, attain).
3. **Existence of a winner (filed (5.7); Existence.lean, existence; compare M3 after Definition 5.46 and
   "Reconstructing the tensor category", pp. 512–518).**
   - (K) at a setup implies (X) there: the setup has a ballot that is a winner. With target 2: every setup has a
     winner.
   - Route as filed: (5.2) gives a sharp ballot W whose score vector is the lexicographic maximum m of (5.1); (5.3)–(5.5)
     show that the closure C(A) of the votes is closed under ⊓, ⊔, images, preimages and right cylinders and contains
     every cut read from a reference and every e(x); (5.6) restricts W to the C(A), a winner. T1.
   - Supporting targets: (5.2)(a), (b): a sharp ballot exists under (K), and all sharp ballots have the score vector m
     (deduced here).
4. **Lexicographic maxima over a well-ordered index set (filed (5.1); deduced here; general mathematics).**
   - Let (T, <) be well-ordered and Σ_ε ⊆ ℝ^T, increasing in ε > 0, with (N) nonempty, (B) coordinatewise upper
     bounds C_i, (P) a replacement level a_i at each coordinate. Let K = ⋂_(ε>0) cl(Σ_ε^↓).
   - Then K has a greatest element m for Mathlib's lexicographic order (`Pi.Lex`, `Pi.Lex.linearOrder`), with
     m(i) ≥ a_i and the coordinatewise maximum formula of (a); m is characterised by (b); and (c) every u ∈ Σ_δ that
     dominates m below i is at most m(i) + η at i, for δ small.
   - Each of (N), (B), (P) is needed (the filed examples). Route by recursion (C4). T1.

The definitions of Layers 1–2 (trials, tilts, requests, references and tickets, ballots and scores, sharp ballots and
winners, the cylinder rule, joint tilts, the product condition, (K), (X), (Cn), (Pe)) and the calculus of Layers 3–6
are the language and API of these targets and are stated in full. The filed headlines are (3.8), (4.9) and (5.7);
target 4 is recommended.

### General statements beside the filed ones (principle 3)

- **G1, the reduction and the four statements at one setup.** The filed (K), (X), (Cn), (Pe) quantify over every
  base category, carpet and predicate; the proofs work setup by setup.
  - *Statements.* (4.9) at a setup: (K) holds at every setup (P, N) separately. (5.7) at a setup: (K) at (P, N)
    gives a winner of (P, N). (3.8) at a setup: if a winner W of (P, N) has a carpet with the product condition, and
    that carpet's product condition implies its grid rule and upperness, then P has the extension asked by (E).
    Hence (E) at a base category S (Part I's G2) follows from (Cn) and (Pe) for carpets over S.
  - The filed class forms follow at once and stay final targets as filed. The source's classes over all S are an
    encoding.
- **G2, every admissible well-order on tickets.** Sharpness and winners depend on the well-order of tickets. Call a
  well-order of T admissible if the ticket of every request occurring in a reference of r precedes the ticket of r.
  - *Statements.* (3.6)(b), (3.7), (5.2)–(5.7) and (3.8) hold for sharp ballots and winners relative to any admissible
    well-order. The filed order (depth, then a well-ordering from Mathlib's `WellOrderingRel`) is admissible, by the
    last sentence of filed (1.4).
  - *Why.* The route of (3.6)(b) uses only admissibility, and (5.1) only that the order is a well-order. The
    definitions then carry no arbitrary choice of a well-ordering, and the filed order is one instance.
- **G3, limits of trials of any tolerance.** Filed (4.1)–(4.7) take ballots with tolerances tending to 0. No vote
  enters (4.1)–(4.7).
  - *Statement.* For any family of trials of the setup and any countably incomplete ultrafilter U, the limit data
    (Q_∞, e_∞) with tol_∞ = lim_U tol_i ∈ [0, 1] form a trial. The filed (4.7) is the case tol_∞ = 0.
  - *Route.* As filed, with (4.3)(a) at c_i = tol_i → tol_∞ (already stated there for any limit c).
  - Existence of the limit lattices needs no countable incompleteness (SlopeLawsAndMaximisersPartIII 1.4(f), its G1:
    complete factors with bounded totals along every ultrafilter); the relaxed degree needs it (its 2.6(g)–(j)).
- **G4, universes.** State the definitions for objects, arrows and cuts in arbitrary universes, as Part I's G3. The
  constraint to keep: the limit (4.1) of trials indexed by Fin(T) × ℕ lives in the universe of the tickets, so the
  trials' lattices must live in a universe at least that of T (the source pins everything to `Type 1`, which
  satisfies it). For (3.8) to return Q in the universe of P, P's cuts must live in a universe at least that of the
  objects and arrows. The README states this bookkeeping once (Risks R4).
- **G5, the lattice lemmas at their own generality.** (5.4) holds in every lattice with an isotone valuation
  (ContinuousRankLatticesAndFiltrationsPartIII, Conventions): its route uses only modularity and 2.1(a) there; the
  uniqueness of the maximiser needs a positive valuation. (6.1) holds likewise with rd the rank pseudometric. State
  them so; the filed rank-lattice forms are cases.

## Suppliers

Merge order (`merge-order/ORDER.txt`): ContinuousRankLatticesAndFiltrations at 6, ContinuousRankLatticesAndFiltrationsPartIII
at 7, LengthSpacesAndPointedLimitsDictionary at 522. Part I, SlopeLawsAndMaximisers I–III and
AbelianCategoriesWithLengthPartIV are board targets not in the merge order yet. This part goes after all of them. None of
them depends on this part (SlopeLawsAndMaximisersPartIII, AbelianCategoriesWithLengthPartIV and Part I list it as a
consumer), so the direction of supply is single.

- **TensorCompatibleDegreeExtensions** (Part I, base; board design #47921; ids = filed numbers): 1.1–1.4; 2.1–2.15;
  3.1, 3.2, 3.4–3.9; 4.1–4.6, 4.8; 5.1–5.3 (4.1 only in Layer 6). Every item Part II names was matched to Part I's filed text (report).
- **SlopeLawsAndMaximisers** (board design #47119; ids per C3): Conventions (laws, mass, moment, stop-loss);
  1.1(a), (c) (the semiring of laws; ≤_call); 1.2(b) (determination, for uniqueness of slope laws, C2); 1.3(a),
  (d)–(f) (mass and moment of a convolution; ≤_call under sums and convolution; equal masses and moments).
- **SlopeLawsAndMaximisersPartII** (board design #47117; ids per C3): 1.1(a), (b) (degrees, regular elements,
  fullness, normalised closed degrees); 1.2(a), (b) (operations: adding supermodular functions and c·len, restriction,
  pullback); 3.5(a)–(c) (the slope law, its mass and moment, semistability, used in (1.1)); 3.5(e) (penalties, used in
  (1.3)).
- **SlopeLawsAndMaximisersPartIII** (board target #46191, triage submitted; ids per C3): 1.1(a), (b) (diagonal choice;
  countable incompleteness under images); 1.2(a)–(c), (e), (f) (rank cones, valued cones, limits of rel, rd, len,
  order and equality criteria); 1.3(a), (b) (completeness, closed graph); 1.4(a)–(d), (f) (existence, universal
  property, the comparison with the ultraproduct, every ultrafilter for complete factors); 2.5(b), (c), (g), (h), (k)
  (recovering families, the relaxed degree, limits from below, the two-degree inequality, ordered recovering
  families); 2.6(g)–(j) (existence, closed hypograph, normalisation on a valued cone).
- **ContinuousRankLatticesAndFiltrations** (open pull request #6941): §1.1 (continuous rank lattices, C4).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443; read at its head): Conventions (isotone
  valuations, rel, rd); §2.1(a) (supermodularity of x ↦ val(u ⊓ x), in (5.4), (6.1)); §2.2(a), (e), (f) (rd, the
  sorting inequality and continuity of ⊓, ⊔, the Lipschitz bounds); §2.3(a) (0 ≤ len x ≤ val ⊤); §5.3(a), (b) (closed
  sublattices, in (5.6), replacing GaussianFamiliesOfFlags, C4).
- **LengthSpacesAndPointedLimitsDictionary** (open pull request #6314) §1.7: countably incomplete ultrafilters and
  the witness form, in (4.1), (4.9) (C4).
- **Mathlib** (each read at the pin): `Ultrafilter.of`, `Ultrafilter.of_le` (Order/Filter/Ultrafilter/Defs.lean);
  `WellOrderingRel`, `WellOrderingRel.isWellOrder` (SetTheory/Cardinal/Order.lean); `isClosed_iff_ultrafilter`
  (Topology/Ultrafilter.lean); `Pi.Lex`, `Pi.Lex.linearOrder` (Order/PiLex.lean, needs `[LinearOrder ι]
  [WellFoundedLT ι]`); `Pi.Lex.sSup_apply` and the complete linear order on lexicographic Π-types of complete linear
  orders (Order/CompleteLattice/PiLex.lean); `isCompact_univ_pi` (Topology/Compactness/Compact.lean);
  `IsClosed.csSup_mem` (Topology/Order/Monotone.lean); `Filter.Tendsto`.
- **Tau Ceti**: no supplier. `TauCeti.isLeast_image_toLex_iff` and `IsClosed.exists_isLeast_image_toLex`
  (TauCeti/Topology/MetricSpace/PiNat.lean) are comparisons for (5.1) (ℕ-indexed only).
- **Comparisons, not suppliers (prose only):** AbelianCategoriesWithLengthPartIV 2.2(a) (C4);
  TensorizationAndEdgeCollisions §3(c) (C4); TensorAbelianEnvelopesPartII 4.1 (C4); GaussianFamiliesOfFlags 1.2
  (cites CR III §5.3 itself).

No addition to any supplier is asked. The filing names one ("TensorizationAndEdgeCollisions §3, the addition in its
Needs for (c)"); it exists nowhere, and the route of (5.1) by recursion does not need it (C4).

## Consumers

- The later parts of this family, not filed yet: conditioning (Cn) and peeling (Pe), with them (E); slices,
  simulation and the realization of a ready carpet. Filed §6 "Use": the proof of (Pe) uses (6.1), (6.2) and
  (6.3)(e).
- Through (E) and Part I 5.5, the collection's realization of arithmetic lattices (M3 Theorem 5.29) and
  RankAndOrderOfVanishing §5.4 (the short-model joint statement), in prose only (C4). That roadmap states its result
  given named inputs and cites neither part.
- No other board target cites this part: I searched every board filing and brief for the full name and the issue
  number (report, "Consumer census").

## Sources

Recorded in `packages/TensorCompatibleDegreeExtensionsPartII/sources.toml` (0 problems in `sources check`); keys reused
from the family's other packages.

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19,
  2026 edition, openai/math at commit 25d68c0 (Apache-2.0); author-page, certified. Machine-written, unrefereed;
  compared, never used on a route. Printed pages equal page positions (running heads read on pp. 510, 514, 515).
  Locators, checked in the text (report):
  - Theorem 5.39 (extension of the degree) and the start of its proof, p. 507; Definition 5.41 (rank ultraproduct),
    p. 507; Definition 5.42 (relaxed degree), p. 508;
  - (5.13) (cylinder formula), p. 509; Definition 5.43 (trial of tolerance ε), p. 510; (5.14) and Definition 5.44
    (discrepancy of two cylinders), p. 511;
  - Definition 5.46 (requests and generators) with (5.17), p. 512, and the compactness and reoptimisation paragraphs
    after it, pp. 512–514;
  - the passage "Reconstructing the tensor category", pp. 514–518, where the proof of Theorem 5.39 ends.
- **OAI26lib.** The formal library at the same commit (Apache-2.0), machine-written; author-page, certified. Keyed by
  C03/Carpet/Win/Defs.lean. Restated: Defs, Milestones, Trial, Ultra, UltraTrial, Existence, Tint (sections 1–6), all
  read through the sources service; none has a `sorry`, `admit` or `axiom`. Located, not restated: C03/Slope/DegDefs
  (degrees; SlopeLawsAndMaximisersPartII) and C09/Relax/Basic (relaxed degrees; SlopeLawsAndMaximisersPartIII).
- No other work is needed. The filing cites no book or paper beyond the preprint, and its "written here" items have
  routes from Mathlib, the suppliers and earlier items. Nothing goes to `needs-references.toml`.

## Risks

- **R1, board-only base and suppliers.** Part I, SlopeLawsAndMaximisers I–III and AbelianCategoriesWithLengthPartIV
  have no content pull request and are not in the merge order; Part I and SlopeLawsAndMaximisersPartIII have no
  design yet. Their ids (C3) come from their briefs and may change; the section check reports their signed ids
  UNRESOLVED until they are sequenced (C3 gives the citation form). Recheck every id when those designs land.
- **R2, the acceptance test is large.** Every headline except (5.1) is about carpets, so `Suggested.lean` must restate
  Part I's carpet, embedding and condition definitions and SlopeLawsAndMaximisers' laws, degrees and slope-law
  predicate with identical bodies, before Part I's `Suggested.lean` exists. If Part I's design is not written when this
  design runs, follow Part I's brief (C2, C7, C10) and record the dependency; a change there changes the restated
  definitions here.
- **R3, conditional result.** (E) follows only from (Cn) and (Pe), which no part proves yet. (K) and (X) are proved
  here unconditionally, so the conditional part of the family is exactly the later parts' content. (E) is not vacuous
  (Part I brief, R3: the zero degree on subspace lattices of finite-dimensional ℚ-vector spaces).
- **R4, universes.** The closedness proof builds a limit indexed by finite sets of tickets; trial carpets must live in
  a universe containing the ticket type (G4). A careless general-universe statement of (K) is false or unprovable;
  the source's `Type 1` everywhere is consistent.
- **R5, the setting is fixed elsewhere (C2).** Strict or general base categories (Part I's G1), the encoding of
  degrees (SlopeLawsAndMaximisersPartII), and the predicate form of slope laws (Part I's C7) are other designs'
  choices; the definitions of trials, the product condition and (Pe) follow them.
- **R6, replaced citations.** Three filed citations point to nothing usable: ArithmeticSystemsOnShiftedLattices (exists
  nowhere), the TensorizationAndEdgeCollisions addition (exists nowhere), and GaussianFamiliesOfFlags §1(b)(4), (6)
  (a citation of CR III §5.3). C4 replaces each; the design must not restore them.
- **R7, the source is machine-written and unrefereed.** It is compared only. The routes are the filing's; I re-derived
  (1.1), (1.3), the Check of (2.3), (2.5), (3.6)(d), (3.8), (4.9), (5.1)–(5.6) (report). Nothing is far above the
  libraries: lattices with real valuations, ultrafilter limits of bounded real families, well-founded recursion, and
  closed sets in products.
