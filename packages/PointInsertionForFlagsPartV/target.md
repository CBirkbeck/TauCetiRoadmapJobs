Verdict: part-ii
Name: PointInsertionForFlagsPartV
Base: PointInsertionForFlags
Owner: none

# Point insertion for flags, Part V: coordinate recovery in hyperfinite products; repair of a flag under a fixed label; the encoding of a system of charges and the flag of nested maximisers; the replacement from cubes of twists

This is board issue #46406. The filed text (`packages/PointInsertionForFlagsPartV/filed.md`) is the
specification, and the design reads all of it. This brief gives the verdict and binds the design to
the conventions C1–C10 below and to the general target G1. The report
(`reports/TARGET-PointInsertionForFlagsPartV.md`) records the searches and the checks.

What triage checked:
- Every filed route of §§1–5, clause by clause, against the cited clauses of Parts I–IV (their filed
  texts, at the ids of their briefs), of HyperfiniteLengthCategories I–V (their accepted designs), of
  InternalWeakCurves (its filed text and brief), of ExtractionOfGaussianFlags 3.10 and of
  RestrictionToSynchronizedIntervals 3.7(a). Each route goes through, and no filed statement is false
  as written.
- Every `file:line` locator of the six restated library files and of the nine located ones. Each names
  the declaration the filing says. The encoding has the seven fields the filing lists; the cost
  hypotheses are the three fields of the library's PaysFor; the level conditions are the six fields of
  StairFlag.
- None of the 15 library files contains `sorry`, `admit`, `axiom` or `native_decide`.
- The pinned declarations the filing names exist at the pins.
- Four kinds of citation need correcting (C3): one law that the route of §1(f) attributes to Part I
  but that is HyperfiniteLengthCategoriesPartII's; the homes of the comparisons of §2; the role of
  InternalWeakCurves §7; and a homonym on a *Needs* line.

## Scope

The roadmap PointInsertionForFlags is filed as six parts, and each part is its own board target:

| Part | Roadmap | Board | Relation to this part |
| --- | --- | --- | --- |
| I | PointInsertionForFlags | design #47886 (blocked); brief `packages/PointInsertionForFlags/target.md` | the Base: relations at b ∈ R_G, averages, systems of labels, tickets, twists and penalties, joins and cubes of twists |
| II | PointInsertionForFlagsPartII | design #47887 (blocked); brief `packages/PointInsertionForFlagsPartII/target.md` | supplier: desks, labels, raw and modified degrees, Sys(Θ), semistable labels, product labels |
| III | PointInsertionForFlagsPartIII | design #47930 (blocked); brief `packages/PointInsertionForFlagsPartIII/target.md` | supplier: moments, pairings, levies and costs, systems of charges, Win, the root statement, the levy of a label |
| IV | PointInsertionForFlagsPartIV | design #47946 (blocked); brief `packages/PointInsertionForFlagsPartIV/target.md` | supplier: the data and goodness, d′, d″, κ, grids, admissible steps, nested maximisers, replacements, ε, η, χ, the total bound |
| V | this roadmap | #46406 | — |
| VI | PointInsertionForFlagsPartVI | #46660, available | cites nothing of this part |
| later | the parts on adelic divisors and the two height inequalities | not filed | consumers (filed §6, "Uses") |

**Why `part-ii`.** The six targets share one Scope paragraph, and this one is its fifth part.
- It continues Part I in the same direction. It applies Part I's relations at b (1.1), averages and
  internal intervals (1.2), systems of labels (2.3), tickets and increments (2.4, 2.5), penalties (3.6)
  and the joins and cubes of twists of 4.11. It never restates them.
- It starts where Parts I–IV stop. None of them has measurements and decoding in a hyperfinite
  product, the penalised raw degree and the raw cost of a flag, an encoding of a system of charges by
  the data, the cost hypotheses, the level conditions, the flag of nested maximisers, or a
  construction of a replacement.
- It imports Parts I–IV by name and section.
- The family's precedent takes the roadmap's Part I as the Base of every later part. Parts II, III and
  IV were triaged that way, and Part I's brief asks the same of Parts II–VI.

**Not a merge.** I compared the target with every open target and design on the board, by object and
by the library files each restates. None plans the same theory.
- *Part IV* (#47946) restates Mill/{Basic, Meets, Bid, Run, Stairs, Core, Length, Record, Bill} and
  only locates the six files restated here: Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair,
  Joint/Proxy and Joint/Refined. Its 2.3(e) takes a replacement of d′ as a hypothesis; 4.5(d) here
  constructs one, from cubes of twists. Its 3.5(e) bounds χ by the lift of η along nested maximisers;
  3.4 here turns that bound into the conclusion of Part III. These are a later part discharging and
  using an earlier part's statements, not an overlap. Part IV's brief lists this part as its consumer.
- *Part III* (#47930) restates Kite/{Basic, Charges, Quad, Root, Split, Pencil, Sample} and Desk/Levy,
  and only locates Kite/Stair, Kite/Code and Desk/Repair, for this part.
- *Part VI* (#46660): convex costs over stocked families, ratios of functions on torsion grids, the
  row price of a spectrum, divisors of internal Galois number fields. It shares the supplier
  HyperfiniteLengthCategoriesPartV and no object. Its issue text cites no section of this part.
- *RestrictionToSynchronizedIntervals* 3.7(b) (open PR #9486) has repair(s, u), the span of an array
  on a grain. That is another object with the same word (C6). Its 3.7(a) gives only the name
  "compact" for full stock.
- *SpecializationToCommonQuotients* (#47856) has corrected curves with nested minimisers of their cost
  and an addition to GraphConnectivityAndFlows on near-minimisers with slack. The second is a
  comparison of 2.2(a) here (C3), as filed.
- *The other flag targets* (ClippedMotionOfFlags I–IV, GaugeChangeByExchange I–III,
  InterpolationByReferenceFlags I–VIII, CalibrationOfShiftedHeight I–II,
  StabilityCriterionForTranslations I–II) treat other operations on flags: motion within interleaving
  bounds, exchange along a product, Huber penalties and threshold sweeps, heights of flags and graph
  transport, radial restriction. This part states no height (filed), and none of them has decoding,
  the raw cost under a label or encoded charges.
- No other target or design on the board names measurements that decode, coordinates recovered up to
  an automorphism, the penalised raw degree, the raw cost of a flag, encodings of charges, the level
  conditions, or degrees after a ticket increment.

**Not a duplicate.** No roadmap on main or in an open roadmap PR, no board package and neither pinned
library states:
- measurements of a hyperfinite product, extraction of a coordinate up to an automorphism, fitting and
  decoding, or the bounds (a)–(i) of filed §1;
- the penalised raw degree rec_A, the raw cost C_A of a flag, the meet with a maximiser, the
  comparison cost_H ≤ₐ_r C_A or the repair theorem;
- an encoding of a system of charges by data of the iterated construction, the cost hypotheses
  (C1)–(C3), the level conditions (S1)–(S6), spaced grids, or the theorem for encoded charges;
- degrees after a ticket increment, the criterion by tickets for a replacement, or the replacement from
  cubes of twists.

`roadmaps grep` on main and every open head found no match for "Mill/Decode", "Desk/Repair",
"Kite/Code", "Kite/Stair", "Joint/Proxy", "Joint/Refined", "readCut", "projected cut", "extract the
coordinate", "penalised raw degree", "nested maximisers", "ticket increment", "after the increment" or
"spaced grid". The other phrases matched only unrelated uses (report, "Searches"). Mathlib has
`Module.finrank_pi` but no bound of the rank of a submodule of a finite product by the ranks of its
projections (G1).

**What this part owns.** Five filed mathematical sections, the closing account and G1. The
dependencies force one order only: §4 uses §3. §§1, 2 and 5 use no other section of this part, and
§4(g) takes the replacement of §5 as a hypothesis, not as a citation. The recommended layers, each
named by its mathematics, keep the filed numbers:
- **Layer 1, coordinate recovery in hyperfinite products.**
  - 1.1 (filed §1): measurements, coefficients, extraction of a coordinate up to an automorphism,
    fitting, decoding; (a) the length of a cut against its projections; **(b) row maps**; (c) the
    relative-rank bound; **(d) decoding from coefficients**; **(e) separation**; **(f) enlarging the
    rows**; (g) two families; **(h) the one-sided test**; **(i) the mean relative rank of a family of
    automorphisms**; G1 as 1.1(j), (k).
- **Layer 2, repair of a flag under a fixed label.**
  - 2.2 (filed §2): rec_A and C_A; (a) meeting with a maximiser; (b) cells; (c) labels at home at the
    precision r; **(d) comparison of costs**; (e) on a grain; **(f) the repair theorem**.
- **Layer 3, encoded charges and the flag of nested maximisers.**
  - 3.3 (filed §3): encodings, the cost hypotheses (C1)–(C3), the level conditions Lv(v, l; X);
    clauses (a)–(i), ending with Win under the level conditions (i).
  - 3.4 (filed §4): spaced grids, the flag of nested maximisers; (a)–(f); **(g) the theorem for
    encoded charges**.
- **Layer 4, the replacement from cubes of twists.**
  - 4.5 (filed §5): the degree after a ticket increment; (a), (b), the criterion by tickets (c);
    **(d) the replacement from cubes of twists**.
- **Closing section (filed §6):** the manuscript's account and what applies this part, outside the
  layers, with no status (C1, C9).

**Boundaries.**
- *Imported by name and section, never restated:* the supplier sections of C2.
- *Not in this part, as filed:* anything on heights; the construction of good data, of a code or of a
  calibration; the bounds on costs and energy; adelic divisors; the two height inequalities. The
  closing section names what the later parts take from this part, in prose only (C4).
- *Located, not restated:* Mill/Meets, Joint/Cube, Joint/DeskPi, Joint/Stack and RankCircuits/Flags/Mesh
  (for routes); Stage/Height, Rotor/Score, Rotor/Runs and Rotor/Roll (closing section only).

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - The minor id is the filed number, and every filed clause letter and every numbered clause is kept:

    | filed | id | layer |
    | --- | --- | --- |
    | §1, (a)–(i) | 1.1 | Layer 1, coordinate recovery in hyperfinite products |
    | §2, (a)–(f) | 2.2 | Layer 2, repair of a flag under a fixed label |
    | §3, (1)–(6), (C1)–(C3), (S1)–(S6), (a)–(i) | 3.3 | Layer 3, encoded charges and the flag of nested maximisers |
    | §4, (a)–(g) | 3.4 | Layer 3 |
    | §5, (a)–(d) | 4.5 | Layer 4, the replacement from cubes of twists |
    | §6 | closing section | none |

  - The Conventions say once that filed §N(x) is clause (x) of section k.N, that (1)–(6) are the
    clauses of an encoding, (C1)–(C3) the cost hypotheses and (S1)–(S6) the level conditions of 3.3.
    A bare numbered condition (k) with k ≤ 30 written beside "Part IV" is condition (k) of
    PointInsertionForFlagsPartIV 1.1, as filed; write "PointInsertionForFlagsPartIV 1.1, condition
    (k)" to keep the two numberings apart.
  - New clauses take the next free letter: G1 is 1.1(j) and 1.1(k).
  - Filed §6 has no statement and no status. Its comparisons become the closing section. Its last
    paragraph ("Uses in the roadmap") becomes the downstream-consumers paragraph, in prose only.
- **C2, the suppliers' ids.** The filing cites its suppliers by the family's short numbers. Write
  these ids, each read at the supplier's current design or brief (report, "Checks"):

  | Filed | Id at the supplier |
  | --- | --- |
  | Part I §1(a), (b) | PointInsertionForFlags 1.1(a), (b) |
  | Part I §2(b), (c) | PointInsertionForFlags 1.2(b), (c) |
  | Part I §3 | PointInsertionForFlags 2.3 |
  | Part I §4 (definitions, (b), (c), (e)) | PointInsertionForFlags 2.4 |
  | Part I §5 ((b)) | PointInsertionForFlags 2.5 |
  | Part I §6 | PointInsertionForFlags 3.6 |
  | Part I §11 (definitions, (b), (f)) | PointInsertionForFlags 4.11 |
  | Part I §10(d), (e) | PointInsertionForFlags 4.10(d), (e): Scope only |
  | Part II §1 (definitions, (a), (e)) | PointInsertionForFlagsPartII 1.1 |
  | Part II §2(b), (c) | PointInsertionForFlagsPartII 1.2(b), (c) |
  | Part II §3 (definition with clause (4), (b)) | PointInsertionForFlagsPartII 2.3 |
  | Part II §5(c) | PointInsertionForFlagsPartII 3.5(c) |
  | Part II §6(e), (f) | PointInsertionForFlagsPartII 4.6(e), (f): Scope only |
  | Part III §1 (definitions, (b)) | PointInsertionForFlagsPartIII 1.1 |
  | Part III §2 (definitions, (a), (b)) | PointInsertionForFlagsPartIII 2.2 |
  | Part III §3 (definitions, (a)(i), (ii), (iv), (c)) | PointInsertionForFlagsPartIII 2.3 |
  | Part III §6 (definitions, (a)–(c), (d)(ii), (f)) | PointInsertionForFlagsPartIII 4.6 |
  | Part III §§3(b), 4(e), 5(b), 7 | PointInsertionForFlagsPartIII 2.3(b), 3.4(e), 3.5(b), its closing section: Scope and closing section only |
  | Part IV §1 (definitions, conditions (3)–(6), (8), (21), (a), (b)) | PointInsertionForFlagsPartIV 1.1 |
  | Part IV §2 (definitions, (a)) | PointInsertionForFlagsPartIV 2.2 |
  | Part IV §3 (definitions, (b), (d), (e)) | PointInsertionForFlagsPartIV 2.3 |
  | Part IV §4 (definitions, (f)) | PointInsertionForFlagsPartIV 3.4 |
  | Part IV §5 (definitions, (d), (e)) | PointInsertionForFlagsPartIV 3.5 |
  | Part IV §6 | PointInsertionForFlagsPartIV, its closing section: closing section only |
  | HLC I §§5(a)–(e), 6(f), 7(b), (c) | HyperfiniteLengthCategories 2.5(a)–(e), 3.6(f), 3.7(b), (c) |
  | HLC II §§6(a), (b), 7(b)–(d), 12(d), 13(b); and §1(b) (C3) | HyperfiniteLengthCategoriesPartII 2.6(a), (b), 2.7(b)–(d), 4.12(d), 4.13(b); 1.1(b) |
  | HLC III §§1(a), 8(a), (b), 9(b), (c), 10(b), 12(a), (b), (d), 13(c), 14(b) | HyperfiniteLengthCategoriesPartIII 1.1(a), 2.8(a), (b), 3.9(b), (c), 3.10(b), 3.12(a), (b), (d), 3.13(c), 3.14(b) |
  | HLC III §§15(b)–(e), 16(b)–(d), 17(c), (e) | HyperfiniteLengthCategoriesPartIII 4.15(b)–(e), 4.16(b)–(d), 4.17(c), (e) |
  | HLC IV §§1, 2(a), 4(a), 5(c)–(f), 6, 7(a), 11(c) | HyperfiniteLengthCategoriesPartIV 1.1, 1.2(a), 1.4(a), 2.5(c)–(f), 2.6, 2.7(a), 3.11(c) |
  | HLC V §§5(c), 8(b), 9(b), 11(a), 12, 13(b), (c), 14(c), 15(b), (c) | HyperfiniteLengthCategoriesPartV 2.5(c), 2.8(b), 2.9(b), 3.11(a), 3.12, 3.13(b), (c), 3.14(c), 4.15(b), (c) |
  | IWC §§1(a)–(c), 6(a), (c) | InternalWeakCurves 1.1(a)–(c), 2.6(a), (c) (its brief, C1) |
  | EGF §10(a)–(d) | ExtractionOfGaussianFlags 3.10(a)–(d) |
  | RSI §7(a) | RestrictionToSynchronizedIntervals 3.7(a): prose only (C5) |

  - The ids of Parts I–IV are those of their briefs (minor id = filed number). If a design renumbers,
    follow the design.
  - Each HLC id above was read at its accepted design, with the content the filing says. Examples:
    3.9(c) has dim U = 0 only for U = ⊥ and the modular law; 4.15(d) has membership in a product
    of subobjects; 4.16(c) has copi and the equality of maps out of a product that agree after every
    single_i; 4.17(e) has D(⋁U, W) ≤ Σ D(U_i, W) and D(W, ⋀U) ≤ Σ D(W, U_i); 3.11(c) of part IV has
    the d₁ bound under shift(X, −a) ≤ Y ≤ shift(X, a); 3.13(c) of part V has legal maximisers of a
    reward-like payoff over a stocked family.
  - *The rank distance δ.* Cite it as InternalWeakCurves 1.1 names it, and its laws there. That
    brief's C4 routes the clauses of 1.1(a) to VerticalFluxReduction §4(a). Where the design of
    InternalWeakCurves cites VerticalFluxReduction for a clause that a route here uses, cite
    VerticalFluxReduction §4(a) there too, as PointInsertionForFlagsPartII's brief (C4) does. The
    contraction 1.1(c) used in 2.2(a) stays InternalWeakCurves'.
  - A supplier with no content pull request at packaging is cited in the form the package stage asks
    for (Risks, R1).
- **C3, corrections to filed citations.**
  - *The change of precision in 1.1(f).* The route says that t ≼_s 1 gives m_s ⊆ m_t "(Part I §1(a))".
    Part I 1.1(a) defines P_r and m_r but states no inclusion between precisions. The inclusion is the
    last law of HyperfiniteLengthCategoriesPartII 1.1(b) in the ordered field R_G: s_t ≼_s 1 gives
    P_t ⊆ P_s, hence m_s ⊆ m_t. Cite that law, with Part I 1.1(a) for the meaning of m_s, and add
    HyperfiniteLengthCategoriesPartII 1.1(b) to 1.1's *Needs*.
  - *The homes of the comparisons of 2.2.* Two filed citations name the wrong place, as in Part IV's
    brief (C3).
    - *"Monotone minimisers, RestrictionToSynchronizedIntervals §5"* is not a section of that
      roadmap (its 2.5 is tariffs and best points on arena objects). "Monotone minimizers" is the
      section that RestrictionToSynchronizedIntervals adds at the end of GraphConnectivityAndFlows
      Layer 4 (open PR #9486, numbered 4.5 there).
    - *"SpecializationToCommonQuotients §2 (Needs) writes to GraphConnectivityAndFlows §4.1"* is that
      board-only roadmap's addition to GraphConnectivityAndFlows Layer 4 on near-minimisers under an
      exchange inequality with slack (its brief, A1).
    - Cite both by roadmap, layer and title, never by number: two open PRs number their
      GraphConnectivityAndFlows sections 4.5, and SpecializationToCommonQuotients' brief asks for
      citation by title. Both stay comparisons and never appear on a *Needs* line.
    - I checked the filed instance: with g = −rec_A(U, ·), g′ = −rec_A(U′, ·), slack 0, a = Q,
      b = P, ε′ = 0 and ε = g(Q) − g(Q ⊓ P), in the classes of R_G modulo the elements =ₐ 0 at h_t (a
      linearly ordered abelian group), the conclusion σ ≤ ε + ε′ is 2.2(a).
  - *InternalWeakCurves §7.* The filed remark "deg_A + bump_A is the least σ-Lipschitz majorant of
    raw_A for δ̄ (InternalWeakCurves §7, Needs, sign-reversed formula)" is used by no route of 2.2.
    "Needs" there means the statement that InternalWeakCurves §7's *Needs* line asks for: that
    roadmap's addition A2 after ConvexAnalysisAndDuality §2.3 (the Lipschitz envelope of a set of
    offers on a pseudometric set), with InternalWeakCurves' general target G1 (the clip is the least
    Lipschitz majorant of the mark). Keep the remark as a comparison, citing InternalWeakCurves 2.7
    with its G1, and ConvexAnalysisAndDuality's section on the Lipschitz envelope that
    InternalWeakCurves adds, by title. Drop InternalWeakCurves §7 from 2.2's *Needs*. The remark is
    correct: with σ ≥ 0 and the supremum attained (PointInsertionForFlagsPartII 1.2(c)),
    sup_Q (raw_A(Q) − σ·δ̄(U, Q)) is the least σ-Lipschitz function above raw_A.
  - *A homonym on a Needs line.* Filed §3 lists HyperfiniteLengthCategoriesPartIV §8(c) in its *Needs*
    only to say that an encoding is not a code of a flag on a frame. Move that sentence to the
    Conventions' homonyms (C6) and drop 3.8(c) of part IV from 3.3's *Needs*.
  - *Compactness.* For "C is compact (RestrictionToSynchronizedIntervals §7(a))" write "C has full
    stock (HyperfiniteLengthCategoriesPartV 3.14(c))", and name RestrictionToSynchronizedIntervals
    3.7(a) in prose as the source of the word, as Parts II and III do (C5).
- **C4, *Needs* lines, and the direction of supply.**
  - *A Needs line cites only:* earlier sections of this part; Parts I–IV; HyperfiniteLengthCategories
    I–V; InternalWeakCurves; ExtractionOfGaussianFlags; Mathlib.
  - *Never on a Needs line:* Part VI, the later parts, ZerosOfEllipticLFunctions,
    RankAndOrderOfVanishing; RestrictionToSynchronizedIntervals (prose only); the comparisons below.
    Part III 2.3(b), 3.5(b) and its closing section, and Part IV's closing section, are named in the
    closing section only. The filed §6 *Needs* line becomes prose, because a comparison has no *Needs*.
  - *Comparisons only:* GraphConnectivityAndFlows §4.1 (main); its two Layer 4 sections of C3;
    ConvexAnalysisAndDuality's Lipschitz-envelope section and InternalWeakCurves 2.7 with its G1;
    PointInsertionForFlagsPartIV 2.3(f) (C7); `TauCeti.IsSubmodular` and
    `TauCeti.IsSubmodular.isMinOn_sup_inf`; the manuscript.
  - No supplier names this part except as a consumer, so there is no cycle: the briefs of Parts I–IV
    list it only among their consumers, and HyperfiniteLengthCategories I–V, InternalWeakCurves,
    ExtractionOfGaussianFlags and RestrictionToSynchronizedIntervals do not name it.
- **C5, the standing hypotheses.**
  - *1.1 needs no system of labels.* Its statements and routes read B only through a unit length
    ℓ₀ > 0 (in ℓ and λ) and the precision r (in (d)); the library's Mill/Decode uses only len, leak and
    r of its Book. State 1.1 for a scale G, a hyperfinite length category C at G of any signature
    (HyperfiniteLengthCategoriesPartIII 2.4), an element ℓ₀ > 0 of R_G and elements r, s, t of R_G.
    The filed setting (B a system of labels with unit length ℓ₀ and precision r) is the case read off a
    system of labels; say so in one sentence.
  - *2.2*, as filed: the setting of PointInsertionForFlagsPartIII 4.6 — a second length category C′
    at G (Part II's H), C with full stock, a roof t with scales r_t < h_t, a graded weak curve W over
    (C, C′, t), a desk Θ = (r, ℓ₀, μ, k) on W with slope σ, an object X and a label A. Clauses (a) and
    (b) hold for every label; (c)–(f) for a label at home (len ⊤ = 1, semistable of slope 0).
    "At h_t" is as in Part III 4.6.
  - *3.3 and 3.4*, as filed: B a system of labels on C, data z of the iterated construction over
    (B, V), good where the filing says so; 3.4(g) alone assumes full stock and a replacement of d′,
    both as hypotheses.
  - *4.5*, as filed: (a) for every system of labels; (b)–(d) in the setting of 2.2 with B = Sys(Θ)
    (PointInsertionForFlagsPartII 1.1(e)); (d) assumes small products in W
    (PointInsertionForFlagsPartII 3.5) and I small at r_t, as hypotheses.
  - The library's side conditions (decidable equality on I in 1.1(b); the instance of internal
    finiteness in (g)–(i)) are recorded in the Conventions as properties of internal types, not as
    extra hypotheses of the mathematics.
- **C6, names.** Keep the filing's words, each defined at first use: measurements, coefficients,
  extract (a coordinate up to an automorphism), fit, decode, row maps, separation; penalised raw
  degree, raw cost, at home, repair; encoding (the address), cost hypotheses, level conditions, spaced
  grid (the gap), the flag of nested maximisers; degree after an increment, criterion by tickets,
  replacement.
  - The Conventions give the library's names once (in plain type, not as pinned names): readCut = D_i,
    Extracts, Decodes, decodes_of_coeff, separates_of_coeff, Decodes.enlarge, joint, probe and energy =
    1.1(d)–(i); receipt = rec_A, pull = 2.2(a), repair_cells, Label.cost = C_A, Home.cost,
    Home.repair_grid, Home.repair; Code = encoding, PaysFor = (C1)–(C3), StairFlag = Lv, sale = η,
    earn = 3.3(g), prox = 3.3(h), root = 3.3(i); Pitch = spaced grid, level, flag, works = 3.4(e),
    pitch = 3.4(f), Code.wins = 3.4(g); residual = d_(a;Q), refined_of_mask = 4.5(c), Mill.refined =
    4.5(d), TicketCube = cube of twists, bp = the product label.
  - The Conventions record these homonyms once:
    - *repair*: the repair of a flag here, not repair(s, u) of RestrictionToSynchronizedIntervals
      3.7(b) (the span of an array on a grain);
    - *encoding*: an address with the six clauses of 3.3, not a code of a flag on a frame
      (HyperfiniteLengthCategoriesPartIV 3.8(c));
    - *cost*: cost_h of a levy (Part III 1.1) against the raw cost C_A; *penalty*: the penalty of a
      twist pen_(a,b) (Part I 3.6) in 4.5, against the class of penalties of
      HyperfiniteLengthCategoriesPartV 2.5(c) in 2.2(b);
    - *replacement*: the function π of Part IV 2.3, not Part I's resampling α[i ↦ j];
    - *score*: rec_A here is not the score of InternalWeakCurves 2.6(b), though rec_A(U, ·)·(1/μ) at
      fast is that score up to the speed;
    - *grid*: a grid of Part IV 2.3 (an internal interval) against a grain of
      HyperfiniteLengthCategoriesPartIV 1.1 and the mesh of ExtractionOfGaussianFlags 3.10(d).
  - *Letters*, as the filed Notation separates them, plus three it leaves open: c is the coefficients
    in 1.1, c(U, W) = 1 − ℓ(U ⊔ W) throughout, and the labels c_(j,s) in 4.5(d); g is the second family
    of measurements in 1.1, the gap of a spaced grid in 3.4, and the map of a ticket (Y, a′, W, g) in
    4.5; W is the graded weak curve and the cut of a ticket in 4.5; a is the base label and the window
    end in 3.4(f), (g). The design renames inside one section where two meanings meet (for example the
    ticket as (Y, a′, Wₜ, gₜ)), and keeps the filed letters elsewhere.
  - Declarations of `Suggested.lean` take names that collide with no supplier's name.
- **C7, statuses and routes.**
  - Keep the filed statuses: 1.1, 2.2, 3.3, 3.4 and 4.5: definitions, every lettered clause T1; G1: T1,
    written here; the closing section: comparison, no status.
  - Keep every displayed inequality of the routes; triage re-derived the main ones (report). Keep the
    filed Checks.
  - *T1 relative to two outlines.* The route of 2.2(b) uses PointInsertionForFlagsPartIII 4.6(a)
    (rewards of degrees), and the route of 4.5(b) uses the richness of images and products of rich
    cuts. At their owners these rest on HyperfiniteLengthCategoriesPartV 4.15(c) and
    InternalWeakCurves 2.6(c), whose routes are outlines (T2 at InternalWeakCurves). The filing says so.
    Write once that 2.2(b) and 4.5(b) are T1 relative to those two statements, as Part III's brief
    (C9) does for 4.6(a).
  - *A comparison to add.* The second half of the route of 2.2(b) — the meets
    Y_i = ⋀{v_j : x_j ≤ x_i} of maximisers over the cells up to the current one, and the telescoping
    over meets — is the monotone selection of maximisers that PointInsertionForFlagsPartIV 2.3(f) (its
    G1(i)) states at the precision r, here with the relations at h_t, the family f_i = rec_A(U_i, ·),
    the preorder x_j ≤ x_i and the exchange inequality of 2.2(a)'s Comparison. Keep the filed route
    (it uses only Part IV 1.1(b) and 2.2(a)). If Part IV's design states 2.3(f) at a general precision,
    the design may route through it; otherwise note the instance in a remark.
- **C8, the general target G1** (principle 3): 1.1(j), (k), stated under Final targets.
- **C9, the closing section.**
  - Write the filed comparisons in the author's words, at printed pages. Never write the filed "l."
    numbers: they are lines of the filer's own text of the PDF, offset by about 906–945 from the
    worker's extraction, and they are not pages. The pages (printed page = page position in this
    edition):

    | Item | Printed page |
    | --- | --- |
    | Theorem 7.29 with (7.7) | 452 |
    | the structure of its proof: evaluation at any half of the core determines a section (property (1)) | 453 |
    | Definition 7.34 with its discussion (clipping, nested maximisers through successive joins, the O(1/f) change of d₁) | 454 |
    | §7.5.9: the identity for the charges of the atoms; Definition 7.42 | 465 |
    | sampling the sheets without replacement; Definition 7.43 | 466 |
    | §7.5.10: the evaluation code on a half of the core; deletion, the flag at a fresh sheet, the deleted average | 467–470 (Definition 7.44 on p. 468) |
    | §7.5.11 with Definition 7.45 | 471 |
    | (7.9) | 472 |
    | §7.5.12: Jensen's inequality on a sign orbit through geodesic averages | 473 |
    | the upper bound after rounding | 473–474 |
    | the combination of the two bounds, polarisation with exact centring, and the clamp | 474–475 |

  - M1's reference [34] is named only as M1's pointer in Definition 7.34. It is not a source of this
    part.
  - The paragraph "Uses in the roadmap" names, in prose, what four later library files take from this
    part (2.2(d), (f) for heights; 1.1(b), (d), (e), (f), (h), (i) for families built from evaluations;
    1.1(e), (h) for conditions (12) and (30) of Part IV 1.1; 4.5(d) for the replacement; 3.3 and 3.4(g)
    for the conclusion). Those consumers are not filed: no id of theirs is written.
- **C10, citations of the sources, and the acceptance test.**
  - *The manuscript* (OAI26BSD, M1, December 19 edition) is cited by printed number and printed page
    (C9).
  - *The formal library* (OAI26lib, commit 25d68c0, lean/OAI/NumberTheory/RankCircuits) is cited by
    folder, file and declaration name, never by line. The filed Source lines become these names, all
    checked:
    - 1.1: MW/Mill/Decode (readCut, readCut_len_le, Extracts, extracts_copi, extract_bound, Decodes,
      decodes_of_coeff, separates_of_coeff, Decodes.enlarge, Decodes.joint, Decodes.probe,
      Decodes.energy).
    - 2.2: MW/Desk/Repair (Label.receipt, Label.pull, Label.repair_cells, Label.cost, Home.dim,
      Home.cost, Home.repair_grid, the private step grid, Home.repair); located: Flags/Mesh (mesh,
      mesh_spec, mesh_card), MW/Mill/Meets (strip, meet_telescope).
    - 3.3: MW/Kite/Code (Mill.Code, Mill.PaysFor, defect_eq, Code.det, Code.kol, Code.pair_flag,
      Code.interaction, Code.chi_lower, Mill.StairFlag, sale_top, Code.sale, earn, prox, root).
    - 3.4: MW/Kite/Stair (Dial.final_cell, Dial.no_gap, Dial.cover, Mill.Pitch, level and its laws,
      flag, cut_le, fits, cut_cell, sale, cover, works, pitch, Mill.Code.wins).
    - 4.5: MW/Joint/Proxy (Book.Label.residual, residual_eq, twoway_book_len, reward_book_g,
      reward_residual, Mill.refined_of_mask); MW/Joint/Refined (Mill.refined); located: MW/Joint/Cube
      (TicketCube, mask), MW/Joint/DeskPi (bp, biprod), MW/Joint/Stack (stack, Biprod.bundle).
    - Closing section: MW/Stage/Height, MW/Rotor/Score, MW/Rotor/Runs, MW/Rotor/Roll, by file.
    - Do not copy the library's `set_option` lines (one to five per file).
  - *Pinned declarations*, all present at the pins, cited by name, not by line:
    - comparisons: `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isMinOn_sup_inf`
      (TauCeti/Order/Lattice/Submodular.lean);
    - inputs of routes: `Nat.card_le_card_of_injective` (Mathlib/SetTheory/Cardinal/Finite.lean, in
      2.2(f)); `Nat.floor_lt`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`,
      `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean) and `Nat.ceil_pos`
      (Mathlib/Algebra/Order/Floor/Defs.lean), each read in ℝˢ through transfer
      (HyperfiniteLengthCategories 2.5, 3.7(c)), in 3.4(a), (f).
  - The manuscript and the library are machine-written and unrefereed. They are locators and
    comparisons, never route inputs.
  - *The acceptance test.*
    - *Not statable at the pins:* every filed headline (1.1(b), (d)–(f), (h), (i); 2.2(d), (f); 3.4(g);
      4.5(d)) and G1's 1.1(j). Each needs length categories at a scale, R_G, legality, internal types
      (HyperfiniteLengthCategories I–V) and Parts I–IV, none of which is in Mathlib or Tau Ceti or on
      main.
    - *Rule.* If those roadmaps' `Suggested` modules are on main when the design writes, state the
      headlines against them, with `sorry`. If not, list them in the module docstring as not yet
      statable.
    - *Statable:* G1's 1.1(k), against Mathlib's `Submodule`, `LinearMap.proj`, `Submodule.map`,
      `LinearMap.ker`, `LinearEquiv` and `Module.finrank` (with `FiniteDimensional`). `Suggested.lean`
      states it with `sorry` as the roadmap's acceptance test, importing only the Mathlib modules it
      needs.
    - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality (with C5's reading of 1.1), with its
filed status. Locators: `filed §k(x)` is a section and clause of the filed text, and library locators
are files of OAI26lib under RankCircuits (C10). The headlines and G1 are stated in full.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1, (a)–(i) | measurements, coefficients, extraction up to an automorphism, fitting, decoding; ℓD ≤ Σ_i ℓ(D_i); **row maps (b)**; the relative-rank bound (c); **decoding from coefficients (d)**; **separation (e)**; **enlarging (f)**; two families (g); **the one-sided test (h)**; **the mean relative rank (i)**; G1 (j), (k) | definitions; (a)–(k) T1 | MW/Mill/Decode |
| 2.2 | §2, (a)–(f) | rec_A, C_A; meeting with a maximiser; cells; labels at home at r; **comparison of costs (d)**; on a grain; **repair (f)** | definitions; (a)–(f) T1 | MW/Desk/Repair |
| 3.3 | §3, (a)–(i) | encodings (1)–(6), (C1)–(C3), Lv (S1)–(S6); cod and c; d″ through the charges; the moment identities; the interaction identity and Int − β ≤ₐ_b χ; η under (C3); χ ≤ₐ_b S·(hit − cost_E); minimality of P; Win | definitions; (a)–(i) T1 | MW/Kite/Code |
| 3.4 | §4, (a)–(g) | spaced grids, the flag of nested maximisers; grid facts; the flag and its cuts; lift(X, η); levels and ticks; Lv for the flag; the choice of the grid; **encoded charges (g)** | definitions; (a)–(g) T1 | MW/Kite/Stair |
| 4.5 | §5, (a)–(d) | d_(a;Q); d_(a;Q) =ₐ_r d_a − m(⟨a, U⟩, Q); rewards; the criterion by tickets; **the replacement from cubes of twists (d)** | definitions; (a)–(d) T1 | MW/Joint/Proxy, MW/Joint/Refined |
| — | §6 | the manuscript's account (M1 Theorem 7.29, Definition 7.34, §§7.5.9–7.5.12; pp. 452–454, 465–475) and what applies this part | comparison | located files only |

**H1 — coordinate recovery (filed §1, item 1.1).**
- *Setting* (C5). C a hyperfinite length category at G of any signature, ℓ₀ > 0 in R_G, V an object,
  I an internal type of level 0, small at G, and V^I = Π_I V with π_i = eval_i and ι_i = single_i
  (HyperfiniteLengthCategoriesPartIII 4.15). ℓU = dim U/ℓ₀ and λ(U, W) = ℓU − ℓ(U ⊓ W). For D ≤ V^I,
  D_i = π_i(D).
- *Definitions.* Measurements f = (f_j)_(j ∈ I), maps V^I → V; coefficients c = (c_j), endomorphisms
  of V. (f, c) extract i up to an automorphism L if L∘π_i = Σ_j c_j∘f_j (the sum of
  HyperfiniteLengthCategoriesPartIII 4.16(c)). D fits (f, A) if f_j(D) ≤ A for all j. (f, A) decodes
  to a family U at s if f and U are legal and λ(D_i, U_i) ≤ₐ_s 0 for every D fitting (f, A) and every i.
- *Headline clauses.*
  - (b) If m = (m_jk) over I × I, L and c are legal and Σ_j c_j∘m_jk is L for k = i and 0 otherwise,
    the row maps f_j = Σ_k m_jk∘π_k and c extract i up to L.
  - (d) If f is legal, (L_i) a legal family of automorphisms, res|I|ₕ ≼_r 1, and for each i some legal c
    has (f, c) extracting i up to L_i and λ(c_j(A), A) ≤ₐ_r 0 for all j, then (f, A) decodes to
    (L_i⁻¹A)_i at r.
  - (e) If f is legal and every i is extracted up to some automorphism by some legal coefficients,
    every D fitting (f, ⊥) is ⊥. Exact.
  - (f) If (f, A) decodes to U at s, t ≼_s 1 and λ(U_i, Q_i) ≤ₐ_t 0 for a legal Q, then (f, A) decodes
    to Q at t.
  - (h) For I nonempty, n = res|I|ₕ, (f, A) decoding to the constant u and (g, Z) to the constant v at s,
    and D fitting (f, A): λ(u, v) − ℓu + ℓD/n ≤ₐ_s avg_i λ(D, g_i⁻¹Z).
  - (i) For I nonempty, a legal family (L_i) of automorphisms, (f, A) decoding to the constant A and
    (g, A) to (L_i⁻¹A)_i at s, and D fitting both: avg_i λ(L_i(A), A) ≤ₐ_s ℓA − ℓD/n.
- *Status.* T1. *Locator.* MW/Mill/Decode.

**H2 — repair of a flag under a fixed label (filed §2(d), (f), item 2.2).**
- *Setting* (C5). rec_A(U, Q) = raw_A(Q) − σ·δ̄(U, Q); C_A(F) = −lift(F, raw_A). A is at home, H = ϱ_A
  is its levy (PointInsertionForFlagsPartIII 4.6(c)), and R is a hyperreal with R ≼ 1 at val r.
- *(d) Comparison of costs.* For every flag F on X of box R: cost_H(F) ≤ₐ_r C_A(F). No sign is asked of
  R.
- *(f) Repair.* For 0 ≤ R and a flag F on X of box R there is a flag Y on X of box R with
  C_A(Y) + σ·d₁(F, Y)/dim X ≤ₐ_r cost_H(F). No standard bound on a cost of F is assumed.
- *Status.* T1. *Locator.* MW/Desk/Repair (Home.cost, Home.repair).

**H3 — the theorem for encoded charges (filed §4(g), item 3.4(g)).**
- *Hypotheses.* C has full stock (HyperfiniteLengthCategoriesPartV 3.14(c)); z is good data over (B, V)
  (PointInsertionForFlagsPartIV 1.1) and d′ has a replacement (PointInsertionForFlagsPartIV 2.3);
  K = (Λ, w, ρ, θ) is a system of charges (PointInsertionForFlagsPartIII 2.2), F a family of flags on V
  over Λ, H and E levies on V, β ∈ R_G; u is an encoding of (K, F) by z (3.3: u legal, F legal, K good
  at b, r_i = ρ_(u(i)), q_ij = θ_(u(i),u(j)), and the moment identity (6)); (C1)–(C3) hold for
  (z; H, E; β); a ≤ 0 is a hyperreal with a ≼ 1 at val b, and every F_k is within [a, 0].
- *Conclusion.* Some flag X on V has Win(K, b; F, H, E; a, 0; β; X): X is within [a, 0]; X minimises to
  precision b, among the flags within [a, 0], cost_H plus Σ_k w_k·ρ_k·dist²(·, F_k)/2; and
  mass(K)·cost_H(X) + S·cost_E(X) + Rad(X) − Br ≤ₐ_b β. Nothing is said on uniqueness, and mass(K) is
  not assumed to be 1.
- *Status.* T1. *Locator.* MW/Kite/Stair (Mill.Code.wins).

**H4 — the replacement from cubes of twists (filed §5(d), item 4.5(d)).**
- *Hypotheses.* The setting of 2.2 with B = Sys(Θ); W has small products
  (PointInsertionForFlagsPartII 3.5); z is good data over (Sys(Θ), X) with base label a, records I and
  sheets J; I is small at r_t; c = (c_(j,s)) is a legal family of labels of X over the sheets j and the
  internal predicates s on I such that, for every j, (a, (e_ij)_i, (c_(j,s))_s) is a cube of twists
  (PointInsertionForFlags 4.11). No paying tickets are assumed.
- *Conclusion.* d′ has a replacement: π(U) = avg_j d_(a;Q_j)(U) with
  Q_j = ⟨c_(j,full), ⊤⟩ ⊔ ⟨Π_i c_(j,I∖i), Π_i O_i; codiag⟩.
- *Status.* T1. *Locator.* MW/Joint/Refined (Mill.refined), with MW/Joint/Proxy (Mill.refined_of_mask).

**The other filed sections and clauses** are owned as statements of the roadmap at the ids of C1, with
their filed hypotheses, statuses and library locators.

### The general statement beside the filed ones (principle 3): G1, items 1.1(j) and 1.1(k)

**Why it is needed.**
- The routes of 1.1(a)–(i) use only: the modular, strictly monotone dim with rank–nullity, images,
  preimages and automorphisms (HyperfiniteLengthCategoriesPartIII 2.7, 2.8, 3.9, 3.12–3.14); products,
  sums of maps and joins over I with dim additive on products; and sums of approximate relations over
  I. HyperfiniteLengthCategoriesPartIII 3.23(a) gives the first in every algebraic length category
  (its 2.22). For a finite index type the second comes from the binary products, and the third from
  the closure of P_g and m_g under finite sums (PointInsertionForFlags 1.2(f)).
- So the filed form is the internal instance of a statement for every algebraic length category with
  lengths in an ordered field and a finite index type. That statement is the form of coordinate
  recovery that needs no hyperfinite machinery, and its vector-space instance is the only form of this
  part statable at the pins.
- Part I set the precedent (its G1, PointInsertionForFlags 4.14, for 2.3–4.11), with the same setting.
- Searched: no roadmap states 1.1 in any form; Mathlib has `Module.finrank_pi` and the product of
  submodules (`Submodule.pi`), but not the bound of 1.1(a) for a submodule of a finite product, nor
  1.1(c) or (e).

**1.1(j) — the algebraic form.**
- *Setting.* K an ordered field; C an algebraic length category over (K, P, N)
  (HyperfiniteLengthCategoriesPartIII 2.22(a)) with lengths in the additive group of K; ℓ₀ > 0 in K;
  the relations at r, s, t ∈ K those of HyperfiniteLengthCategoriesPartII 1.1(a) for K; I a finite
  type (nonempty in (g)–(i)); V^I the finite product built from the binary products, with its
  projections and inclusions; sums of maps the finite sums in the groups of arrows; avg the uniform
  average over I and n = |I|.
- *Statement.* The definitions and the clauses 1.1(a)–(i) hold in C as written, with every legality
  clause and hypothesis dropped. The hypothesis res|I|ₕ ≼_r 1 of (d) holds automatically, since
  n ≤ 2ⁿ ≤ max(2, |r|)ⁿ.
- *Route* (T1). The filed routes, read in C: HyperfiniteLengthCategoriesPartIII 3.23(a) for the calculus
  of Layers 2–3 there; for the finite product, D ≤ Π_i π_i(D) by membership, dim additivity from
  2.7(c) and 3.10(b) there by induction on |I|, maps out of V^I equal when equal after every ι_k from
  the binary identities, and the bounds for finite joins and meets by iterating
  D(U ⊔ V, W) ≤ D(U, W) + D(V, W) and D(W, U ⊓ V) ≤ D(W, U) + D(W, V) (2.8(b) there); finite sums of
  ≤ₐ relations by PointInsertionForFlags 1.2(f).
- *The exact case.* For archimedean K (ℝ, or ℤ-valued dimensions) m_r = {0}: decoding says D_i ≤ U_i,
  and (d) says that c_j(A) ≤ A for all j gives D_i ≤ L_i⁻¹A.

**1.1(k) — the vector-space form (statable at the pins).**
- *Setting.* K a field, V a finite-dimensional K-vector space, I a finite type; for a subspace D of
  I → V put D_i = D.map (proj i). For subspaces U, W put λ(U, W) = finrank U − finrank(U ⊓ W).
- *Statement.*
  - (a) finrank D ≤ Σ_i finrank D_i.
  - (c) If L : V ≃ V and c_j, f_j are linear with L∘proj i = Σ_j c_j∘f_j, and f_j(D) ≤ A for all j,
    then λ(D_i, L⁻¹A) ≤ Σ_j λ(c_j(A), A).
  - (e) If every i has such an L and c, then ⨅_j ker f_j = ⊥.
- *Route* (T1). The instance of 1.1(j) for HyperfiniteLengthCategoriesPartIII 2.22(c) (K = ℤ for the
  lengths, one precision); or directly: D ≤ Submodule.pi of the D_i, `Module.finrank_pi`-type
  additivity for the product of the D_i, and the modular law of finrank (Mathlib
  `Submodule.finrank_sup_add_finrank_inf_eq`).
- *Role.* `Suggested.lean` states (a), (c) and (e) with `sorry` (C10). The design may state the module
  form with `Module.length` instead, or add the exact forms of (g)–(i).

**Nothing else is a special case** of a statement the sources support.
- 2.2(a), (b) hold for every label; (c)–(f) need a label at home, which is what makes ϱ_A the levy and
  dim X = ℓ₀ (PointInsertionForFlagsPartIII 4.6(f)). The meet with a maximiser is the instance of
  GraphConnectivityAndFlows' near-minimisers section (C3), and the selection of 2.2(b) the instance of
  PointInsertionForFlagsPartIV 2.3(f) (C7): both stay where they are owned.
- 3.3 and 3.4 hold for all good data and every system of charges good at b; full stock and the
  replacement are hypotheses. An algebraic transfer gives no exact case, for the reason Part IV's brief
  gives (the sizes ask 1 ≺_b T and 1 ≺_b p).
- 4.5(a), (c) hold for every system of labels and any data; (d) needs the cubes as filed.

## Suppliers

**The Base.**
- **PointInsertionForFlags** (Part I; design #47886, blocked; brief on the board): 1.1(a), (b); 1.2(b),
  (c), and (f) for G1; 2.3; 2.4 (definitions, (b), (c), (e)); 2.5(b); 3.6; 4.11 (definitions, (b), (f)).
  I read each in Part I's filed text, at the ids of its brief. 4.10(d), (e) are named in the Scope only.

**Earlier parts of the family** (board designs, blocked; not in the merge order):
- **PointInsertionForFlagsPartII** (#47887): 1.1 (definitions, (a), (e)), 1.2(b), (c), 2.3 (definition
  with clause (4), (b)), 3.5(c).
- **PointInsertionForFlagsPartIII** (#47930): 1.1 (definitions, (b)), 2.2 (definitions, (a), (b)),
  2.3 (definitions, (a)(i), (ii), (iv), (c)), 4.6 (definitions, (a)–(c), (d)(ii), (f)).
- **PointInsertionForFlagsPartIV** (#47946): 1.1 (definitions, conditions (3)–(6), (8), (21), (a), (b)),
  2.2 (definitions, (a)), 2.3 (definitions, (b), (d), (e)), 3.4 (definitions, (f)), 3.5 (definitions,
  (d), (e)).

**On the board, earlier in the supply direction** (accepted designs, merge order 528–533; no content
PR yet):
- **HyperfiniteLengthCategories**: 2.5(a)–(e), 3.6(f), 3.7(b), (c).
- **HyperfiniteLengthCategoriesPartII**: 1.1(b), 2.6(a), (b), 2.7(b)–(d), 4.12(d), 4.13(b).
- **HyperfiniteLengthCategoriesPartIII**: 1.1(a), 2.8(a), (b), 3.9(b), (c), 3.10(b), 3.12(a), (b), (d),
  3.13(c), 3.14(b), 4.15(b)–(e), 4.16(b)–(d), 4.17(c), (e); for G1 also 2.7, 2.22 and 3.23(a).
- **HyperfiniteLengthCategoriesPartIV**: 1.1, 1.2(a), 1.4(a), 2.5(c)–(f), 2.6, 2.7(a), 3.11(c).
- **HyperfiniteLengthCategoriesPartV**: 2.5(c), 2.8(b), 2.9(b), 3.11(a), 3.12, 3.13(b), (c), 3.14(c),
  4.15(b), (c).

**Other suppliers.**
- **InternalWeakCurves** (board; design #43396, blocked; brief on the board): 1.1(a)–(c), 2.6(a), (c).
  1.1(a) through VerticalFluxReduction §4(a) where that design cites it (C2).
- **ExtractionOfGaussianFlags** (open PR #9330; board package, merge order 627): 3.10(a)–(d).
- **Prose only:** RestrictionToSynchronizedIntervals 3.7(a) (open PR #9486), the name "compact" (C5).

**Pinned libraries.**
- Inputs: Mathlib `Nat.card_le_card_of_injective`, `Nat.floor_lt`, `Nat.floor_le`,
  `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.ceil_pos` (read through
  transfer); for G1(k): `Submodule.map`, `Submodule.pi`, `LinearMap.proj`, `LinearMap.ker`,
  `Module.finrank`, `Module.finrank_pi`, `Submodule.finrank_sup_add_finrank_inf_eq`.
- Comparisons: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`.

**Comparisons only:**
- GraphConnectivityAndFlows §4.1 (main); its Layer 4 sections on monotone minimizers
  (RestrictionToSynchronizedIntervals' addition, #9486) and on near-minimisers with slack
  (SpecializationToCommonQuotients' addition, board-only), by title (C3);
- InternalWeakCurves 2.7 with its G1, and ConvexAnalysisAndDuality's Lipschitz-envelope section
  (InternalWeakCurves' A2), by title;
- PointInsertionForFlagsPartIV 2.3(f);
- the manuscript.

**No additions** are asked of any supplier. The filing writes none, and none is needed: every cited
clause stands at its supplier as cited, up to the renumbering of C2 and the corrections of C3. The one
law the route of 1.1(f) needs beyond its filed citation is already stated, as
HyperfiniteLengthCategoriesPartII 1.1(b).

## Consumers

- **The later parts** of the roadmap (adelic divisors; the two height inequalities; not filed). By the
  filed §6 and the located library files:
  - a height defined as the cost of the levy of a label at home: 2.2(d), (f) (MW/Stage/Height);
  - families of maps built from evaluations: 1.1(b), (d), (e), (f) for extraction, decoding, separation
    and enlargement, 1.1(h) on each of two halves of the measurements, and 1.1(i) for a levy
    U ↦ p·avg_i λ(L_i(U), U) that serves as E (MW/Rotor/Score);
  - the construction of good data: PointInsertionForFlagsPartIV 1.1, conditions (12) and (30), from
    1.1(e), (h), and the replacement from 4.5(d), one cube per sheet (MW/Rotor/Runs);
  - the cost hypotheses of 3.3, an encoding from a sample of PointInsertionForFlagsPartIII 3.5(b) with
    the moment identity through a calibration, and 3.4(g) (MW/Rotor/Roll).
- **PointInsertionForFlagsPartVI** (#46660) cites nothing of this part.
- *End goals, named only:* ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, through the height
  inequalities of the last part.

## Sources

| Key | Work | Locators | Where read; licence class |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (M1); not peer reviewed | C9: Theorem 7.29 with (7.7) (p. 452); the structure of its proof (p. 453); Definition 7.34 (p. 454); §§7.5.9–7.5.12 with Definitions 7.42–7.45 and (7.9) (pp. 465–475) | openai/math at commit 25d68c0, preprints/…-December-19-2026/paper.pdf; author-page (Apache-2.0); certified |
| OAI26lib | The formal library in the same repository, lean/OAI | C10: MW/Mill/Decode, MW/Desk/Repair, MW/Kite/{Code, Stair}, MW/Joint/{Proxy, Refined} (restated); MW/Mill/Meets, MW/Joint/{Cube, DeskPi, Stack}, Flags/Mesh (located for routes); MW/Stage/Height, MW/Rotor/{Score, Runs, Roll} (closing section); by file and declaration | same commit; 15 files read through the sources service; author-page (Apache-2.0); certified |

- Both keys are the family's existing keys (Parts I–IV).
- The package manifest `packages/PointInsertionForFlagsPartV/sources.toml` records both, with this
  part's locators. `sources check` reports 0 problems.
- No book or paper is cited, as filed. M1's [34] is not a source (C9). The standard facts of G1(k) are
  Mathlib's.
- No text is missing, so the job writes no `needs-references.toml`.

## Risks

- **R1, suppliers not on main (sequencing).**
  - Parts I–IV are blocked design jobs, not in the merge order. HyperfiniteLengthCategories I–V are
    accepted designs (merge order 528–533) with no content PR. InternalWeakCurves is a blocked design
    job (#43396) with no design README, not in the merge order. ExtractionOfGaussianFlags and
    RestrictionToSynchronizedIntervals are open PRs.
  - Until each is a content PR, section checks report its ids as UNRESOLVED. That is sequencing, not a
    defect.
  - At packaging, use one bare form per README for the board-only suppliers: either the name before
    every id on *Needs* lines and in the Dependencies, or name-only *Needs* lines with the ids in the
    Dependencies. Never mix signed and bare ids of one supplier.
  - Hold the package until the suppliers are PRs. Re-read their ids then.
- **R2, the contract with Part IV.**
  - 4.5(d) supplies exactly the replacement that PointInsertionForFlagsPartIV 2.3 defines ((i) a
    reward-like payoff on every grid, (ii) and (iii)); 3.4 uses that part's 1.1(a), 2.2(a), 2.3(b),
    (d), (e), 3.4(f), 3.5(d), (e) as filed. If Part IV's design changes a definition or an id, 3.4 and
    4.5 must follow.
- **R3, the contract with Parts II and III.** 2.2 rests on PointInsertionForFlagsPartII 1.1(a), 1.2(c)
  and PointInsertionForFlagsPartIII 4.6(a), (d)(ii), (f), and 3.3 on Part III 2.2, 2.3(a), (c). If their
  designs change them, the routes must follow.
- **R4, the homes of the comparisons.** Two GraphConnectivityAndFlows sections in open PRs share the id
  4.5, SpecializationToCommonQuotients' section is board-only, and ConvexAnalysisAndDuality's
  Lipschitz-envelope section is an addition requested by a board-only roadmap. Cite all by title (C3).
  A wrong number would create a false edge in the dependency check.
- **R5, the edition.** The filing is against the December 19 edition of M1 and the library at commit
  25d68c0. The manifest pins both. A re-plan onto a later edition would move the files.
- **R6, size and precision.** Long routes (2.2(b), (f); 3.3(d), (e), (h); 3.4(f); 4.5(b), (d)) switch
  between precisions: r, b, the scale h_t and the element s of decoding. The design keeps every
  displayed inequality and every Check, and the precision of each relation.
- **R7, unrefereed sources.** M1 and the library are machine-written and unrefereed. Triage checked the
  routes independently against the suppliers (report). The library is never a route input.
- **R8, G1 at the pins.** 1.1(k) is linear algebra over a field and is statable now. 1.1(j) needs
  HyperfiniteLengthCategoriesPartIII 2.22 and 3.23 and is statable only when that roadmap's `Suggested`
  module is on main.
