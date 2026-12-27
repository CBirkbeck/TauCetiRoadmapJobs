Verdict: part-ii
Name: PresentationsOfRampStatesPartIII
Base: PresentationsOfRampStates
Owner: none

# Presentations of ramp states, Part III: prices of the matrices of notes, reachability with a cap, tags and permits, programs of permitted proximal steps, and the cross-distance and tail laws on the points they reach

Filed as board issue #47658. The filed text (`packages/PresentationsOfRampStatesPartIII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C10 and to the general targets G1–G3 below. The report
(`reports/TARGET-PresentationsOfRampStatesPartIII.md`) records the searches, the locator checks and the
clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is false
as written, and every filed library locator points at the declaration it names.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | PresentationsOfRampStates (the base) | target #47431 triaged `design`; DESIGN #48080 blocked |
| II | PresentationsOfRampStatesPartII | target #47506 triaged `part-ii`; DESIGN #48088 available |
| III | this roadmap | target #47658 |
| later | the smoothing input from a record of cuts, subgrids, the presentation, its equivariance and invariance, visibility (filed scope) | not filed |

**Why `part-ii`.** The filing calls itself Part III of PresentationsOfRampStates and continues that
roadmap in its own direction.
- Part I ends with the cross-distance identity for two moves (its 2.8) and the transvection move.
  Part II gives the losses that instruments assign to note scores. This part runs programs of
  proximal steps on those losses, bounds functions along them, and imposes Part I's identity on the
  points they reach (Layers 4–5).
- It cites Part I by filed id (§§1, 3(a), (b), (f), 5, 6(a)–(c), 7(a), (b), 8(a), (b1), (b2), (c), (d),
  9(a), (c), 10) and Part II by filed id (§§3(a), 6–9, 6(5), 6(b), 7 Definition (9), 7(b), 8 Definitions
  (1)–(3), 8(a), 9(a), (d), 11(6), (7)). Both briefs already list it as their consumer at exactly these
  ids and expected this verdict.
- Neither earlier part cites this one, so there is no cycle. Base is Part I's name, as for the other
  families' later parts (FrobeniusShearsOnGridsPartIII, PresentationsOfRampStatesPartII).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *No other filing or roadmap restates the ten files* (RankCircuits/Harp/{Fare, Gleam, Shield},
  Dynamo/Reach, Hearth/{Tag, Permit, Score, Mean, Play}, Carillon/Unison). In the open board issues
  each file name occurs only in this target. On main and at the open heads, none of the names
  Dynamo/, Hearth/, Carillon/ or a Harp file occurs, nor "note matrix", "noteMat", "proximal step",
  "burn range" or this family's name. RestrictionToSynchronizedIntervals cites Dynamo/Weights only.
- *Neighbours, not overlaps.* Each owns a supplier object or a comparison; none states a clause of
  this part.
  - SimultaneousTranslatedFlagsPartII 2.10(f) (triage brief) proves that every note matrix is Full;
    nothing in that family bounds its price. 1.1–1.3 here bound the price and prove integrality at
    test primes. SimultaneousTranslatedFlagsPartIII 1.3(d) clears a general spectrum; 1.1(a) here is
    its instance at the spectrum of the play matrices.
  - SimultaneousVerticalRestriction 1.3(c)(iv), (d) (triage brief) keeps integrality and prices under
    clones. Integrality at one test prime, 1.2(e) here, is a different test, and G3 shows that clause
    (C5) alone keeps it.
  - RestrictionSpacesOfStationsPartII §1.2(b) (open PR) defines IntegralAt(p, A) for the matrices at a
    station. Filed §2, Definition (3) here is the same test over any internal Galois number field.
    Write it so that §1.2(b) there is literally its case at a station's field: one notion, not two.
  - ElectricalNetworksAndRandomWalks §1.2 (main) states the maximum principle and the Dirichlet
    problem on a network. Tau Ceti `ProbabilityTheory.Kernel.nonpos_of_forall_le_sum_measureReal_mul`
    states the maximum principle off a set reachable with positive probability in a finite Markov
    chain. FiniteDifferenceStabilityAndMethodOfLines §1.4 (main) has a discrete maximum principle for
    the five-point Laplacian. All three are comparisons for 2.4, as filed. None of them has caps,
    additive defects or certificates.
  - RestrictionToSynchronizedIntervals Layer 0 and 2.3–2.6 (open PR #9486) own best points, stable
    updates, box stock and the proximal point. PresentationsOfRampStatesPartII 1.2(f) owns the
    mutuality inequality for one proximal step. 4.9(c) here is invariance of all points reached by a
    program, a different statement.
  - SmoothedRampStatesPartIII 2.3 (triage brief) owns fuels. SmoothedRampStatesPartVI (#47626) has
    "permitted next updates" of histories in a binary forest, an unrelated notion.
- *Libraries.* Neither pinned library has an abstract maximum principle along weighted steps with a
  cap and an additive defect. Tau Ceti's maximum principles are the Markov-kernel one above, a
  weighted one for multiplicities of stable reduction and analytic ones on manifolds. Neither library
  has internal objects, arenas, environments, tags or permits.

## Corrections and conventions (binding)

- **C1 — ids.** No open target cites this part yet (a search of the open board issues for its name
  finds only this target). Use the family scheme anyway, as Parts I–II do: item L.k = filed §k, with
  every clause letter, sub-clause and numbered definition kept, so that the later parts can cite by
  filed number.
  - Layer 1, *prices of the matrices of notes* (clearing by postage, units over a test prime, stamps
    on the lines of notes) = 1.1–1.3 (filed §§1–3).
  - Layer 2, *reachability with a cap and the bound for subharmonic functions* = 2.4 (filed §4).
  - Layer 3, *tags, permits, the note scores of tags and their losses under an instrument* = 3.5–3.7
    (filed §§5–7).
  - Layer 4, *programs of permitted proximal steps and their reachable points* = 4.8–4.9 (filed §§8–9).
  - Layer 5, *starting points with a profile; the cross-distance and tail laws on reachable points* =
    5.10–5.11 (filed §§10–11). Keep §10's conditions (i)–(vi), and keep §11's Definition as (a), with
    (i)–(iv), and its Statement as (b).
  - Layer 0, *general forms over an ordered field* = 0.13 (G1) and 0.14 (G2). The numbers follow the
    last filed section, as Part II numbers its Layer 0 0.12–0.14. Place Layer 0 first.
  - Filed §12 becomes the closing section "Relation to the manuscript", with its items (1)–(7) kept.
    Say there that it is filed §12.
  - Keep the Definitions (1)–(3) of §1, (1)–(3) of §2, (1)–(4) of §4, (1)–(7) of §5, (1)–(4) of §6 and
    (1)–(3) of §8. Keep the Checks (§4's (i)–(iv)) and the two Classification paragraphs (§4, §11).
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once and say that "§n(x)" in the family's
    numbering is clause (x) of the section with minor id n. New clauses take the next free letter and
    are never inserted between filed clauses: G3 is 1.2(f).
  - Dependencies inside the part:
    - 1.2 and 1.3 need 1.1;
    - 2.4 needs only suppliers, or 0.13 if the design derives it from there (G1);
    - 3.6 needs 3.5, and 3.7 needs 3.5–3.6;
    - 4.8 needs 2.4, 3.5 and 3.7, and 4.9 needs 4.8 (and 0.14 if derived from it);
    - 5.10 needs only suppliers, and 5.11 needs 4.8 and 5.10;
    - 0.14 needs 0.13.

    Layer 1 is used by no later layer of this part. Layer 5's 5.10 is independent of Layers 1–4. The
    filed order respects the dependencies; keep it.
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, by the table under Suppliers. I checked that every cited id exists there with
  the content the filed routes use (report). Five completions:
  - *αˢ.* The Notation takes ℝˢ, ℕˢ and [n] from HyperfiniteLengthCategories §§5–7. The standard
    internal type αˢ is that roadmap's 2.4: add it to the Notation's needs, as Parts I–II do.
  - *The class of place data.* The routes of filed §3(d)–(f) use STF I §7(e), stated given the class
    of place data, and say that "a closed term supplies the class" (Place/Complete, placeAPI). That
    term is `LocalDifferentsThroughEmbeddings §3.8(g)` (the class holds). Add it to the needs of 1.3,
    beside the filed §3.8(b) items 4 and 6.
  - *Part I §10 and Part II §11(6), (7)* are the items of their closing sections "Relation to the
    manuscript" (filed §10 of Part I, filed §11 of Part II). Cite them so.
  - *Filed "SVR I §3, (C5)"* is clause (C5) of the definition of a clone in SimultaneousVerticalRestriction
    1.3.
  - *Filed "STF I §10(c)"* for |x|ₕ is SimultaneousTranslatedFlags 2.10(c), and *filed "RSI II §3(b)"*
    for the row r₀ is RestrictionToSynchronizedIntervalsPartII 1.3(a), (b) (C5).
- **C3 — citation form.**
  - Sign the suppliers that are on main or have a content pull request (open-pull-requests list of
    2026-12-27): RestrictionToSynchronizedIntervals, RestrictionSpacesOfStations,
    RestrictionSpacesOfStationsPartII, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments and
    ElectricalNetworksAndRandomWalks, for example `RestrictionToSynchronizedIntervals §2.6(c)`.
  - Every other supplier is on the board only: HyperfiniteLengthCategories I, II, VI (designs);
    RestrictionToSynchronizedIntervalsPartII (package); SimultaneousTranslatedFlags I–III and V,
    FrobeniusShearsOnGrids, SmoothedRampStatesPartII, SmoothedRampStatesPartIII,
    SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII, EllipticCurveEnvironmentsPartVI,
    PresentationsOfRampStates and PresentationsOfRampStatesPartII (triage briefs, designs not
    merged). Use for these the board's bare form (`FrobeniusShearsOnGrids 1.2(a)`, the name repeated
    before every id) on the *Needs:* lines and in the Dependencies together.
  - Rerun `roadmaps list` before writing the Needs lines and sign a name once its pull request opens.
- **C4 — one symbol, one meaning.** The filing reuses letters inside the part and against its
  suppliers and its base. The Conventions rename each clash once and mention the filed letter. That
  each symbol has one meaning is binding; the new letters below are suggestions, used in this brief,
  and the design picks the rest. Keep the letters that the base and Part II fix and that this part
  takes from them, except where the two clash: s for moves, x for log vectors, χ, σ for the Hamming weight, A(k), F(x), e_ij(r)
  (Part I); D, D[G, b], D°, j(r, t), pen, ign, flash, proxy, t for the time of a charge, b for a
  bandwidth (Part II); fuels f with pairs (r, t; s, u) are SmoothedRampStatesPartIII 2.3's notation,
  whose s and u must then be renamed (rows r, r′ and times t, t′, say).

  | Letter | Meanings in the filing | Keep | Rename (suggestion) |
  | --- | --- | --- | --- |
  | p, q | permits (§§5, 8–11); the internal and the test prime (§2); points of Tone(E) and G_master (§§1, 3); indices of Pin (§4) | permits | primes ϖ (say once that SimultaneousVerticalRestriction 1.4 and RestrictionSpacesOfStationsPartII §1.2(b) write p); Pin indices ν, as the filed §9 route does; fresh letters for the two kinds of points |
  | σ, v | the Hamming weight (Part I); embeddings K → ℂ_p (§2); a second line v (§1(c), §2(b)); the output of a step (§4) | Hamming weight | embeddings v, as LocalDifferentsThroughEmbeddings §3.5 does; the second line u′; outputs Y, as filed §8 does |
  | ι | the finite index type of weights (RestrictionToSynchronizedIntervals Layer 0; G1, G2); the embedding K → ℂ of SimultaneousTranslatedFlags 1.5 (filed §3 routes) | index type | the embedding ι_ℂ |
  | t | the price of a stamp (§§1–3; SimultaneousTranslatedFlagsPartIII 1.2); a time (§§5–7; Part II's j(r, t)); the scalar of §9(d); the second move (§§10–11; Part I's pairs (s, t)) | times | price ϑ; the scalar a; the second move s′, with one sentence that Part I writes the pair (s, t) |
  | ρ | a rule (§4); the cross residual (Part I 2.7) | residual | rules ℛ, ℛ_p |
  | c | a cap (§§4, 8); the coefficient of burn(f, c) (§§5–7); constants c(a) | coefficient, constants | caps κ |
  | f | a test function (§§4, 8); a fuel (§§5–7); f_n(t) (§1) | fuels | test functions ψ; the bound Λ_n(t) |
  | g, h | g: a map Tone(E) →ᵢ G_master (§3), a renaming Row →ᵢ Row (§5), a map to note scores (§§6–7); h: the Boolean of probe(g, h), a map of §4 | g of §3, h of probes | three fresh letters |
  | i, j | i: an exponent, a check, a marker, an automorphism, a Pin index; j: a job, a marker, the charge j(r, t) | checks i (tilt(g, i)), the charge j | automorphisms ξ; markers one letter (Part II's brief writes y); jobs and exponents fresh letters |
  | k, r | k: a retirement, an internal Galois number field, k_E; r: a finite rack, a row | retirements, rows | fields 𝕜; racks 𝔯 |
  | a, b | a: a note, a real in (i, a), an actor, a segment parameter; b: the clearing element b_n, a box, a bandwidth, a tail shift | reals a, bandwidths b | notes 𝔫; actors 𝔞; b_n, boxes and tail shifts fresh letters (β is taken by pencilWidth·Q_10000000^(−3/2)) |
  | A, F, P | A: a matrix, a subset, an arena, A(k); F: a clone, a test function, F(x); P: the action, a property of notes | arenas A, A(k), F(x), the action P | matrices M, subsets 𝒜, clones Φ, properties of notes 𝒩 |

  Part I's brief lists ρ among the letters this part uses "in the sense used there". That is wrong:
  this part uses ρ only for rules and never cites the cross residual.
  - *Words.*
    - *price* has three meanings: the price t of a stamp (SimultaneousTranslatedFlagsPartIII 1.2), the
      price of a matrix (RestrictionSpacesOfStations §1.5(a), rowPrice not divided by a degree, as
      IndexBoundsOnSubquotientsPartII 4.13 says), and the price of RestrictionSpacesOfStationsPartII
      §1.2(b), divided by n. This part uses the first two. Say so once, and never write bare "price"
      for the third.
    - *program* in M1 Definition 4.70 is a Markov chain with simultaneous equations; here it is a
      set of points reached by steps (filed §12(2)). Keep "the programs of permitted proximal steps"
      and say once that the manuscript's programs are not defined here.
    - *laws*: "the laws hold for (D, S, P, φ)" (§11) clashes with the laws of a type
      (HyperfiniteLengthCategories 4.9). Write "the cross-distance and tail laws hold" in full.
    - *subharmonic* always with its rule and defect ("subharmonic for ℛ on 𝒜 with defect ε"): open
      roadmaps use the word for functions on complex manifolds.
    - *unit line over ϖ* always with "over ϖ": "unit line" in the Arakelov roadmaps is a trivial
      line bundle.
    - *play*: play(u) is the matrix of a line (SimultaneousTranslatedFlagsPartII 2.8). The library's
      rule Play of a permit is ℛ_p here; never call the rule "play".
    - Library words to keep out of prose (locators only): Billed (covered), Shielded (bears stamps),
      Gleams (unit line), pitchRange (log R_E), tax (b_n), fare (f_n), pebble, boulder, Blue (stamps
      of the lines), Certificate, Trail (Tr_p), Charged (permitted step), Fired (output), Profiled
      (starting point with a profile), Unison (the laws), adjust (c̄), pulseTime (τ₀), ScoreOK, outer,
      scoreBudget, pool, RetireOK, Passage, UI, lap, strike, duolog, wick.
- **C5 — no chosen data.**
  - The projections of a tag (filed §5, Definition (3)) take a default row r₀ at idle and at a burn.
    The library takes its row baseRow by Classical.choice of a nonempty type. Name it instead:
    r₀ = row(0, false, 0) (RestrictionToSynchronizedIntervalsPartII 1.3(a), with 0 ∈ Level and
    0 ∈ Copy since the counts are positive, 1.3(b)). j₀ = λ(0) is already explicit. No statement
    depends on r₀.
  - fold (§5, Definition (4)) is a case split on the propositions "d = idle" and "d burns", not a
    choice. Say so in a sentence.
  - §1(a) and §2(a) choose an enumeration and decidable equality of the finite actor type inside
    their proofs only; the statements do not depend on them. Say so.
- **C6 — locators.**
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type: Harp/Fare (Rack.play_clear,
    pitchRange_cost, Billed.mono, Billed.mul, Billed.clears, Billed.awake, Shielded.ringing,
    Shielded.billed, Shielded.mono, Shielded.mul), Harp/Gleam (Rack.play_test, Gleams.inv, Gleams.mul,
    Gleams.div, Shielded.gleams, Gleams.integral, Square.NF.Clones.preservesIntegralAt), Harp/Shield,
    Dynamo/Reach (Subharmonic.pull, Subharmonic.restrict, Reach.nonneg, Reach.bound,
    Reach.principle, Reach.self, Reach.mono, Reach.map, Reach.weaken, Reach.trans, Reach.gate),
    Hearth/Tag, Hearth/Permit, Hearth/Score, Hearth/Mean, Hearth/Play (Trail.self, Trail.trans,
    Trail.mono, Charged.output, Trail.prox, Trail.bound, Trail.principle, Trail.box, Trail.d_to,
    Trail.d_aut, Trail.aut, Trail.pair, Trail.seg_res, Trail.seg), Carillon/Unison (Profiled.steady,
    Profiled.ref, Profiled.onset, Profiled.shift, Profiled.ui_pos, unison_of_echo), Place/Complete
    (placeAPI).
  - Carillon/Unison's base (a lemma) is `private`; say so where it is cited.
  - The manuscript (key OAI26BSD) is cited by printed number and page. Printed pages equal page
    positions: Definitions 3.58 (p. 74) and 3.59 (pp. 74–75); Definitions 4.23 and 4.24 (p. 131);
    Theorem 4.45 (pp. 171–172); Definitions 4.69–4.71 (p. 206); Definitions 4.72, 4.73 and Theorem
    4.74 (p. 207); Theorem 4.75 with "Distances and laws" (1)–(3) (p. 209); Section 4.7.2.2 (pp.
    216–218).
  - Comparisons: ElectricalNetworksAndRandomWalks §1.2 and Tau Ceti
    `ProbabilityTheory.Kernel.nonpos_of_forall_le_sum_measureReal_mul`
    (TauCeti/Probability/Kernel/Matrix/Transition.lean), as filed.
- **C7 — statuses.** Keep the filed status words: §§1–8 "definitions; T1", §9 "T1", §§10, 11
  "definition; T1". Explain T1 as Parts I–II do. Checks are deductions. The Classification
  paragraphs and the Relation to the manuscript carry no status. G1–G3 are T1, with the routes argued
  under Final targets.
- **C8 — Suggested.lean.**
  - Every filed headline lives in the internal universe, an arena at a scale or an environment with
    its rack and notes. These are roadmap definitions far above the pins, so the filed headlines stay
    in the README. Say so in "How to read the build".
  - G1 is statable at the pins with Mathlib alone and is the acceptance test of this part. State:
    the definitions (a rule on a type α with weights on a finite type ι over a linearly ordered field
    K, given as `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`; subharmonic with defect for an
    admissibility predicate on pairs (set, function); certified sets; Reach; the sets of points reached
    in at most n rounds); and, with `sorry`, the bound G1(c), one more step G1(g), composition G1(f)
    and the bound in n rounds G1(h). These need no sorry'd data. The design picks the minimal Mathlib
    imports (finite sums and their order laws over an ordered field).
  - G2 needs the pair-law cones of HyperfiniteLengthCategoriesPartVI 0.17 and the best points of
    RestrictionToSynchronizedIntervals Layer 0, which neither pinned library has. Keep G2 in the
    README unless the design restates that structure in its own namespace. G3 is a one-line deduction;
    keep it in the README.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, legality, scales, residue fields and Q_i
    (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII);
  - arenas and their geometry (HyperfiniteLengthCategoriesPartVI);
  - weights, losses, stable updates, box stock and the proximal point (RestrictionToSynchronizedIntervals);
  - the named sizes, the rack, the registry, the job and info (RestrictionToSynchronizedIntervalsPartII);
  - environments (EllipticCurveEnvironments, EllipticCurveEnvironmentsPartVI), divisors, covers and the
    class of place data (LocalDifferentsThroughEmbeddings);
  - clearing and prices of matrices (RestrictionSpacesOfStations, IndexBoundsOnSubquotientsPartII),
    integrality at a station (RestrictionSpacesOfStationsPartII), clones, awaken_E and Test(E, p)
    (SimultaneousVerticalRestriction);
  - tests, lines, play, notes, noteMat, postage, stamps and the clearing of spectra (SimultaneousTranslatedFlags
    I–III), the tail relations T and ∼ (SimultaneousTranslatedFlagsPartV);
  - active markers, realization and block shears (FrobeniusShearsOnGrids);
  - profiles and profile sums (SmoothedRampStatesPartII), fuels (SmoothedRampStatesPartIII);
  - the base's log vectors, reference, echo and onset points and the identity for two moves (Part I);
    note scores, charges and instruments (Part II);
  - the matters of the later parts: the smoothing input, subgrids, the presentation, its
    equivariance and invariance, and visibility.
- **C10 — Parts I and II.** Unlike Part II, this part names both earlier parts on its *Needs:* lines.
  The merge order puts Part I, then Part II, then this part. The Summary lists the family's parts as
  in the table above.

## Scope

**What this part owns.** Five layers, a Layer 0 of general forms and a closing section (C1).
- *Layer 0, general forms over an ordered field* (0.13–0.14): reachability with a cap for any rule of
  weighted steps over a linearly ordered field (G1), and the points reached by programs of best points
  in a pair-law cone (G2).
- *Layer 1, prices of the matrices of notes* (1.1–1.3): lines covered at a level and price, lines
  bearing stamps, the clearing element R_E·D_n and the bound 2·log R_E + a_n + t (1.1); unit lines over
  an internal prime and integrality at it (1.2, headline (d); G3 is (f)); B₀, B and the stamps on the
  lines of probes and tilts (1.3), with the price of a note matrix as headline (f).
- *Layer 2, reachability with a cap* (2.4): rules, subharmonic functions with defect, certified sets
  and Reach_ℛ(S, κ), with (a)–(g); the bound (c) is the headline.
- *Layer 3, tags, permits, note scores and losses* (3.5–3.7): the internal type of tags, within the
  caps, permits and their preorder, allowing and freshness (3.5); τ₀, c̄, ign(f), proxy(f) and the note
  score of a tag (3.6, headline (d)); the losses ign_D, j_D, pen_D and C_D of fuels and tags (3.7).
- *Layer 4, programs of permitted proximal steps* (4.8–4.9): the rule of a permit, Tr_p(S), permitted
  steps and outputs (4.8, headline (c)); boxes, distances to common zeros, invariance, pairing and
  segments for reachable points (4.9).
- *Layer 5, the laws on reachable points* (5.10–5.11): starting points with a profile (5.10, headline
  (c)); the cross-distance and tail laws (5.11, headline (b)).
- *Relation to the manuscript* (filed §12): items (1)–(7), in the author's words, with the locators of
  C6 and no status.

**What it does not own.** Everything that the filed "Owned elsewhere" paragraph lists, at the ids of
the Suppliers table (C9).

**Additions to suppliers.** None. The filing asks none, and none is needed. I checked every object the
routes take from a supplier, and each is stated where the filing cites it, with the clause letters
used (report). Two of them are transfers that this part states itself, as filed: the power law of
stamps in ℕˢ (1.3(b); SimultaneousTranslatedFlagsPartIII 1.2(f) gives only the first two laws
internally) and integrality at an internal prime over any internal Galois number field (1.2,
Definition (3); RestrictionSpacesOfStationsPartII §1.2(b) has it at a station).

## Final targets

Notation is the filed text's after C4. G is a scale; R_G, res_G, moderate and tiny are those of
HyperfiniteLengthCategoriesPartII 1.2, 2.6. E is an environment with field K_E, registry of size R_E,
job(E), k_E = J^8 and the prime ℓ ∈ 𝔅. An arena at topS with box stock, an object V, an instrument
D for E on V, permits p and S ∈ Pt(V) are as in filed Layers 3–4. Every other numbered statement of
filed §§1–11 is a target of its section as filed.

1. **Integrality at a test prime** (filed §2(d), item 1.2(d); headline). A line u : Tone(E) →ᵢ K_E is
   a *unit line over* an internal prime ϖ if it is nowhere zero and, by transfer at K_E,
   ‖v(u(o))‖ = 1 for every embedding v : K_E → ℂ_ϖ and every point o of Tone(E). A matrix over an internal
   Galois number field is *integral at* ϖ if every entry has norm ≤ 1 under every such embedding
   (RestrictionSpacesOfStationsPartII §1.2(b) is the case of a station's field). Statement: if u is a
   unit line over ϖ and Test(E, ϖ) holds (SimultaneousVerticalRestriction 1.4), then play(u) is
   integral at ϖ. With (b) (inverses, products, quotients), (c) (a line bearing stamps is a unit line
   over every test prime) and (e) (clones keep integrality) as filed. Status: T1. Locator: OAI26lib
   Harp/Gleam (Gleams, Gleams.integral, Rack.play_test).
2. **The price of a note matrix** (filed §3(f), item 1.3(f); headline). With β = pencilWidth·
   Q_10000000^(−3/2) and the dyadic exponent e of SimultaneousTranslatedFlagsPartII 2.9(a): for every
   note 𝔫, 0 ≤ price(noteMat(𝔫)) and price(noteMat(𝔫)) ≺ β·Q_1300, where price is the internal
   rowPrice (RestrictionSpacesOfStations §1.5(a)) and noteMat(𝔫) = awaken_E(play(line(𝔫))). The
   route: line(𝔫) bears stamps of level B = 2^e·k_E^100 and price 0 (1.3(e)), the clearing element
   R_E·D_B clears noteMat(𝔫) at 2·log R_E + a_B (1.1(d)), and 2·log R_E + a_B ≺ β·Q_1300 (1.1(b),
   1.3(a)). No hypothesis on the class of place data remains: it holds
   (`LocalDifferentsThroughEmbeddings §3.8(g)`, C2). Status: T1. Locator: Harp/Shield (price_note,
   clears_note, shield_note), Harp/Fare, Place/Complete (placeAPI).
3. **The bound for subharmonic functions** (filed §4(c), item 2.4(c); headline). Let α carry a law in a
   space (HyperfiniteLengthCategories 4.9(b)), ℛ a rule on α (a relation ℛ(w, X, Y) between weights w
   on Pin, triples X : Pin → α and outputs Y ∈ α), S ∈ α and κ ∈ ℝˢ. ψ : α → R_G is *subharmonic for
   ℛ on 𝒜 ⊆ α with defect ε* if ψ is legal on 𝒜, ε ≥ 0, and ψ(Y) ≤ E_w(ν ↦ ψ(X_ν)) + ε for every step
   ℛ(w, X, Y) with Y and all X_ν in 𝒜. 𝒜 is *certified from S with cap κ* if ψ(Y) ≤ ψ(S) +
   res_G(κ)·ε for every scale G at which κ is moderate, every ψ subharmonic on 𝒜 with a defect ε and
   every Y ∈ 𝒜. Reach_ℛ(S, κ) is the set of Y lying in a certified set, for κ ≥ 0. Statement: if
   Y ∈ Reach_ℛ(S, κ), κ is moderate at G and ψ is subharmonic for ℛ on Reach_ℛ(S, κ) with defect ε,
   then ψ(Y) ≤ ψ(S) + res_G(κ)·ε; with ε = 0, ψ(Y) ≤ ψ(S). With (a) pullback, (b), (d) monotonicity,
   (e) images, (f) composition and (g) one more step as filed. Status: T1. Locator: Dynamo/Reach
   (Reach.bound, Reach.principle).
4. **The note score of a tag uses only notes of its rows** (filed §6(d), item 3.6(d); headline). For
   every tag d, sc(d) = fold(d; 0, (f, c) ↦ c̄·ign(f), (r, t, y) ↦ τ₀·flash(r, t, y)) uses only notes of
   the rows that d uses (PresentationsOfRampStatesPartII 2.9). Nothing is assumed of d. Status: T1.
   Locator: Hearth/Score (Tag.score, score_uses).
5. **The bound along programs** (filed §8(c), item 4.8(c); headline). The rule ℛ_p of a permit p on
   Pt(V) holds at (w, X, Y) when Y = prox_L(w, X) for L = C_D(d) and some tag d that p allows.
   Tr_p(S) is the set of Y ∈ Reach_(ℛ_p)(S, κ) for some κ ≺ Q_460. Statement: let Q_460 be moderate
   at G, ψ : Pt(V) → R_G legal on Tr_p(S) and ε ≥ 0 with ψ(Z) ≤ E_w(ν ↦ ψ(X_ν)) + ε for every
   permitted step (d, w, X, Z) from S under p. Then ψ(Y) ≤ ψ(S) + res_G(Q_460)·ε for every
   Y ∈ Tr_p(S). Status: T1. Locator: Hearth/Play (Play, Trail, Charged, Trail.bound,
   Trail.principle).
6. **A starting point with a profile is an onset point** (filed §10(c), item 5.10(c); headline). S is
   a *starting point with profile φ* under conditions (i)–(vi) of filed §10 (legal action; len(S, 0)
   moderate at gS; len(S, sS) tiny at gS for moves realizing wide(O) with O orthogonal, and for moves
   realizing a block shear sh(Δ); χ(S, S; x) =ₐ_(Q_720) sum_φ(x) and S ∼ F(x)S for x log-admissible at
   (0, Q_490), the latter when ‖x‖₁ ≼ 1). Statement: S is an onset point (Part I 2.9(c)); with (a)
   (steady at every k, reference point at every k within the budget), (b) and (d) (tails for an
   echo point and a presenting pair) as filed. Status: T1. Locator: Carillon/Unison (Profiled,
   Profiled.onset; Profiled.ref, Profiled.ui_pos for (a), (d)).
7. **The cross-distance and tail laws on reachable points** (filed §11(b), item 5.11(b); headline).
   Let S be a starting point with profile φ, and suppose that for every permit p with retire(p)
   within the budget every X ∈ Tr_p(S) is an echo point of S at retire(p). Then, for every such p
   with k = retire(p): every X ∈ Tr_p(S) is steady at k; len(sX, s′Y)² =ₐ_(Q_475) len(X, Y)² +
   sum_φ(x) for X, Y ∈ Tr_p(S) and every pair of moves (s, s′) presenting x at k; and sX ∼ s′X for
   such pairs with ‖x‖₁ ≼ 1. The two hypotheses stay hypotheses (filed Classification). Status: T1.
   Locator: Carillon/Unison (Unison, unison_of_echo).
8. **G1 — reachability with a cap over a linearly ordered field** (new section 0.13; general form of
   2.4).
   - *Setting.* K is a linearly ordered field, ι a finite type, α a set. Weights on ι are w : ι → K
     with w ≥ 0 and Σ_ν w_ν = 1; E_w(g) = Σ_ν w_ν·g_ν. A rule ℛ is a relation ℛ(w, X, Y) between
     weights w, inputs X : ι → α and outputs Y ∈ α. An admissibility predicate Adm(𝒜, ψ), between
     subsets 𝒜 ⊆ α and maps ψ : α → K, is closed under restriction: Adm(𝒜, ψ) and ℬ ⊆ 𝒜 give
     Adm(ℬ, ψ). (Adm may be "always"; in an arena it is "ψ is legal on 𝒜".)
   - *Definitions.* Subharmonic for ℛ on 𝒜 with defect ε, certified from S with cap κ ∈ K, and
     Reach_ℛ(S, κ) as in target 3, with one field K, caps κ ∈ K read as themselves, and Adm in place
     of legality. The rounds: R_0(S) = {S}, and R_(n+1)(S) = R_n(S) ∪ {Y : ℛ(w, X, Y) for some w and
     some X with all X_ν ∈ R_n(S)}.
   - *Statement.* (a)–(g) of filed §4 read in this setting: (a) restriction, and pullback along a map
     Θ : α′ → α under which admissibility pulls back; (b) Reach_ℛ(S, κ) ≠ ∅ gives κ ≥ 0; (c) the
     bound ψ(Y) ≤ ψ(S) + κ·ε; (d) S ∈ Reach_ℛ(S, 0) and monotonicity in κ; (e) images; (f)
     composition with caps adding; (g) one more step, at cap κ + 1. (h) *Rounds.* R_n(S) ⊆
     Reach_ℛ(S, n) for every n ∈ ℕ; hence ψ(Y) ≤ ψ(S) + n·ε for Y ∈ R_n(S) and ψ subharmonic on
     R_n(S) with defect ε. (i) If Adm(𝒜, ψ) holds for the function 0 on 𝒜 and −1 off 𝒜, a nonempty
     set certified from S contains S (filed Check (i)).
   - *Route (T1).* The filed routes in one field: (c) by restriction to a certified set containing Y;
     (d) from {S} and restriction; (f) and (g) by certifying Reach_ℛ(S, κ) ∪ Reach_ℛ(Y, κ′),
     respectively Reach_ℛ(S, κ) ∪ {Y}, using ε ≥ 0, κ, κ′ ≥ 0 and, in (g), that E_w is monotone,
     additive and exact on constants, which needs Σ_ν w_ν = 1 and w ≥ 0. (h) by induction: raise all
     caps to n by (d) and apply (g) (filed Check (iv)).
   - *Relation to 2.4.* Filed 2.4 is this theory with ι = Pin, K = R_G and Adm = legality, the
     certificate being required at every scale G at which the cap is moderate, with cap res_G(κ). Its
     (a)–(g) are the routes of 0.13 run at each such G, together with: 0 ≤ κ ≤ κ′ and κ′ moderate
     give κ moderate; res_G is additive and monotone on moderate elements ≥ 0 and res_G(1) = 1
     (HyperfiniteLengthCategoriesPartII 1.2(d), 2.6(b)). The design may derive 2.4 so or keep the
     filed routes.
   - *Checks.* (1) *Rules take weights.* Let ι be one point, α = K, and let a relation allow the
     "weight" 2 with ℛ(2, X, Y) iff Y = 2X. ψ = id satisfies ψ(Y) ≤ 2·ψ(X) + 0 at every step, yet
     from S = 1 one step reaches 2 with ψ(2) = 2 > ψ(1) + 1·0: (g) fails for unnormalised weights,
     which is why rules relate weights only. (2) *Caps count steps sharply.* α = ℕ, ι one point,
     ℛ(1, X, Y) iff Y = X + 1, Adm always: ψ(n) = n is subharmonic with defect 1 on every set,
     n ∈ R_n(0), and ψ(n) = 0 + n·1, so (h) is attained; and n ∉ Reach_ℛ(0, κ) for 0 ≤ κ < n, as
     ψ(n) = n > κ.
   - Status: T1. In `Suggested.lean` (C8).
9. **G2 — points reached by programs of best points in a pair-law cone** (new section 0.14; general
   form of 4.9 and of the proximal inequality of 4.8(b)).
   - *Setting.* K is a linearly ordered field with square roots and P a pair-law cone over K
     (HyperfiniteLengthCategoriesPartVI 0.17), with d, π, norm, owe, boxes, seg and t•X as there. ι is a
     finite type, 𝒯 a set of tariffs on P (`RestrictionToSynchronizedIntervals §0.21(b)`) such that
     for every rate ∈ 𝒯, weights w and X : ι → P some point with a price is best for (rate, w, X)
     (§0.21(c) there); U_rate(w, X) is that point, unique by (unique) there. The rule ℛ_𝒯(w, X, Y) holds when
     Y = U_rate(w, X) for some rate ∈ 𝒯. Reach is that of G1 for an admissibility predicate that
     admits, on every set, the four functions X ↦ d(X, Z), X ↦ d(X, ξX), X ↦ owe(c(−ϱ), X, 0) and
     X ↦ owe(X, c(ϱ), 0) (for instance Adm always). Let Y ∈ Reach_(ℛ_𝒯)(S, κ).
   - (a) If S has box ϱ, so does Y.
   - (b) If rate(Z, 0) holds for every rate ∈ 𝒯, then d(Y, Z) ≤ d(S, Z).
   - (c) If ξ is a bijective embedding of P (§0.19(b) there) with rate(ξX, ·) = rate(X, ·) for every
     rate ∈ 𝒯 and X, then d(Y, ξY) ≤ d(S, ξS); if ξS = S, then ξY = Y.
   - (d) If rate(a•Z, 0) holds for every rate ∈ 𝒯 and every a ∈ K, then π(S, Z) ≤ π(Y, Z).
   - (e) If the zero tariff is in 𝒯 and ι has two distinct elements, then for Y ∈ Reach(S, κ),
     Z ∈ Reach(S, κ′) and 0 ≤ τ ≤ 1: seg(Y, Z, τ) ∈ Reach(S, max(κ, κ′) + 1).
   - *Route (T1).* U_rate(w, ·) is a stable update (§0.22(a) there). It fixes the constant family at
     Z when rate(Z, 0): (Z, 0) is best, since fid(w, (ν ↦ Z), Z) = 0 and prices and fid are ≥ 0. It commutes with ξ in
     (c) by (unique), as ξ keeps d, fid and the tariff. So the four functions are subharmonic for
     ℛ_𝒯 with defect 0, by (contraction) and the owe law of §0.22(a) with U(ν ↦ c(ϱ)) = c(ϱ), and
     G1(c) at ε = 0 gives (a)–(c). (d): the filed route, with (b) at a•Z and
     HyperfiniteLengthCategoriesPartVI 0.18(a), (c). (e): §0.22(b) with weights 1 − τ, τ at two
     indices, the inputs Y, Z there and Y at every other index, then G1(d), (g).
   - *Relation to 4.8–4.9.* Filed 4.9 is the instance K = R_topS, P = Pt(V)
     (HyperfiniteLengthCategoriesPartVI 1.1–1.2), ι = Pin, 𝒯 = the tariffs of the losses C_D(d) for the
     tags d that p allows, best points = the proximal points of box stock
     (`RestrictionToSynchronizedIntervals §2.6(c)`), Adm = legality and caps ≺ Q_460 read through res.
     The proximal inequality of 4.8(b) is (gap) of §0.21(c) there.
   - *Checks.* (b) at Z = 0, which every tariff prices at 0 (§0.21(b) there), gives norm(Y) ≤ norm(S),
     as filed 4.9's Check says. In the weighted model on {1, 2} with weights (1/2, 1/2), 𝒯 = {the zero
     tariff, the tariff of L(x) = |x₁ − x₂|/4} and S = (1, −1), the soft-thresholded point (1/2, −1/2)
     of `RestrictionToSynchronizedIntervals §0.21`, Checks, is reached in one step, and norm² falls from
     1 to 1/4.
   - Status: T1. README only (C8).
10. **G3 — integrality at ϖ under maps that copy entries** (new clause 1.2(f); general form of 1.2(e)).
   Let 𝕜 be an internal Galois number field, I, I′ internal types, ϖ an internal prime, and
   Φ : mat(I, I) → mat(I′, I′) any map such that every entry of Φ(M) is 0 or an entry of M (clause
   (C5) of SimultaneousVerticalRestriction 1.3). If M is integral at ϖ, so is Φ(M); if every entry of M
   is an algebraic integer, so is every entry of Φ(M). Filed 1.2(e) is the case of a clone between
   matrix rings on internally finite types; (C1)–(C4), (C6) and finiteness are not used. Route: the
   filed route (0 has norm 0; a copied entry keeps its bound). Check: M ↦ Mᵀ satisfies (C5) and is not
   a clone, as it reverses products. Status: T1. README only.

## Suppliers

All are earlier in the merge order, or must be placed earlier when added. Ids per C2.

| Supplier (filed short form) | State (2026-12-27) | Filed citation → id |
| --- | --- | --- |
| HyperfiniteLengthCategories (HLC I) | board design; ORDER 530 | §§5–7 → 2.5, 3.6, 3.7; §9(b)–(d) → 4.9(b)–(d); §10(b) → 4.10(b); §11(b), (c) → 4.11(b), (c); add 2.4 (C2) |
| HyperfiniteLengthCategoriesPartII (HLC II) | board design; ORDER 528 | §1(a), (b) → 1.1(a), (b); §2, 2(d) → 1.2, 1.2(d); §6(a), (b) → 2.6(a), (b); §7(a) → 2.7(a); §14(b), (c) → 5.14(b), (c) |
| HyperfiniteLengthCategoriesPartVI (HLC VI) | board design; ORDER 534 | §§1, 2 → 1.1, 1.2; §5(a)–(d) → 2.5(a)–(d); 0.17–0.18 for G2 |
| RestrictionToSynchronizedIntervals (RSI I) | content PR #9486; ORDER 644 | §2(c) → §1.2(c); §3(a), (b) → §2.3(a), (b); §4, 4(c) → §2.4, §2.4(c); §5, 5(c) → §2.5, §2.5(c); §6(a), (c) → §2.6(a), (c); §0.19(b), §0.21, §0.22 for G2 |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package; ORDER 656 | §1(b) → 1.1(b); §2 → 1.2; §3(a)–(c) → 1.3(a)–(c); §4(d) → 1.4(d) (Registry); §5, 5(b) → 1.5, 1.5(b) (info(Registry) ≺ Q_502); §7(c) → 2.7(c) |
| RestrictionSpacesOfStations (RSS I) | content PR; ORDER 625 | §2(a) → §1.2(a) (clearing); §5(a) → §1.5(a) (internal station fields, price) |
| RestrictionSpacesOfStationsPartII (RSS II) | content PR; ORDER 636 | §2(b) → §1.2(b) (IntegralAt at a station) |
| LocalDifferentsThroughEmbeddings (LDE I) | content PR; ORDER 638 | §7(c) → §3.7(c) (covers); §8(b) items 4, 6 → §3.8(b) items 4, 6; add §3.8(g) (C2) |
| EllipticCurveEnvironments (ECE I) | content PR #9292; ORDER 93 | §1(b) → §1.1(b); §§12, 13 → §§4.12, 4.13; §13(c), (d) → §4.13(c), (d) (test primes; p ∉ 𝔅 gives p ≠ ℓ) |
| EllipticCurveEnvironmentsPartVI (ECE VI) | triage brief; DESIGN #47825 blocked | §1(a) → 1.1(a) (inverses of two-way clear elements) |
| IndexBoundsOnSubquotientsPartII (IBS II) | triage brief; design blocked | §13, 13(a) → 4.13, 4.13(a) (the internal clearing relation; price ≤ r) |
| SimultaneousVerticalRestriction (SVR I) | triage brief; DESIGN #47932 blocked | §3, (C5) → 1.3, clause (C5); §3(d) → 1.3(d); §4 → 1.4 (Test(E, p)); §5(a) → 1.5(a) (awaken_E a clone) |
| SimultaneousTranslatedFlags (STF I) | triage brief; DESIGN #47923 blocked | §5(b) → 1.5(b); §6(d), (e) → 1.6(d), (e); §7(e) → 1.7(e); §10(c) → 2.10(c); §12(a) → 2.12(a) |
| SimultaneousTranslatedFlagsPartII (STF II) | triage brief; DESIGN #47953 blocked | §4(b) → 1.4(b) (wide); §8 → 2.8 (play, the spectrum, den = #Registry); §9, 9(a), (b) → 2.9 (e, notes); §10, 10(a), (d), (e) → 2.10 (lines, dew, noteMat) |
| SimultaneousTranslatedFlagsPartIII (STF III) | triage brief; DESIGN #47982 blocked | §2, Definitions (1)–(3), 2(b), (d)–(f) → 1.2 (D_n, a_n, postage, stamps); §3(b), (d) → 1.3(b), (d) |
| SimultaneousTranslatedFlagsPartV (STF V) | triage brief; DESIGN #47996 blocked | §2 → 1.2 (T and ∼) |
| FrobeniusShearsOnGrids (FSG I) | triage brief; DESIGN #48003 blocked | §§1–4 → 1.1–1.4; §2(a), (b) → 1.2(a), (b) (A(k), λ(k)) |
| SmoothedRampStatesPartII (SRS II) | triage brief; DESIGN #48015 blocked | §8, 8(c), (d) → 3.8, 3.8(c), (d) (profiles, sum_φ) |
| SmoothedRampStatesPartIII (SRS III) | triage brief; DESIGN #48055 blocked | §3, 3(a)–(d) → 2.3, 2.3(a)–(d) (fuels) |
| PresentationsOfRampStates (Part I, base) | triage brief; DESIGN #48080 blocked | §§1, 3, 3(a), (b), (f) → 1.1, 1.3; §5 → 1.5; §6(a)–(c) → 2.6; §7(a), (b) → 2.7; §8(a), (b1), (b2), (c), (d) → 2.8; §9(a), (c) → 2.9; §10 → its Relation to the manuscript |
| PresentationsOfRampStatesPartII (Part II) | triage brief; DESIGN #48088 available | §3(a) → 1.3(a); §6, Definition (5), 6(b) → 2.6; §7, Definition (9), 7(b) → 2.7; §8, Definitions (1)–(3), 8(a) → 2.8; §9(a), (d) → 2.9(a), (d); §11(6), (7) → its Relation (6), (7) |
| ElectricalNetworksAndRandomWalks | main | §1.2, compared only |
| Mathlib | pinned | `Nat.coprime_pow_right_iff` (Data/Nat/GCD/Basic.lean), `map_mul` (Algebra/Group/Hom/Defs.lean), `map_inv₀`, `map_div₀` (Algebra/GroupWithZero/Units/Lemmas.lean), `norm_mul` (Analysis/Normed/Ring/Basic.lean), `norm_inv`, `norm_div` (Analysis/Normed/Field/Basic.lean), `Prod.le_def` (Order/Basic.lean), `Real.one_le_exp` (Analysis/Complex/Exponential.lean), `Set.projIcc` (Order/Interval/Set/ProjIcc.lean) |
| Tau Ceti | pinned | `ProbabilityTheory.Kernel.nonpos_of_forall_le_sum_measureReal_mul` (Probability/Kernel/Matrix/Transition.lean), compared only |

**Merge order.** ORDER.txt has HyperfiniteLengthCategoriesPartII (entry 528), HyperfiniteLengthCategories
(530), HyperfiniteLengthCategoriesPartVI (534), RestrictionSpacesOfStations (625),
RestrictionSpacesOfStationsPartII (636), LocalDifferentsThroughEmbeddings (638),
RestrictionToSynchronizedIntervals (644), RestrictionToSynchronizedIntervalsPartII (656) and
EllipticCurveEnvironments (93). The other suppliers, Parts I and II included, have no ORDER entry yet.
Place this part after all of them, Part II last. No supplier cites this part except as a consumer (the
SVR I, STF I–III, STF V, FSG I, SRS II, SRS III, ECE VI and Parts I–II briefs list it so), so there is
no cycle.

## Consumers

- No open target or design cites this part yet. Its natural consumers are the later matters of the
  family's filed scope, not filed: the construction of the input of the smoothing from a record of
  cuts, subgrids, the presentation and its equivariance and invariance, and visibility. They will use
  the price bound 1.3(f), the bound along programs 4.8(c), the invariance 4.9(c) and the laws 5.11(b).
- Further up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which the
  filing names only.
- G1 is general mathematics: any later roadmap that bounds a function along averaging steps with an
  additive defect can cite 0.13.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition, at commit 25d68c0 of the authors'
  repository openai/math. Apache-2.0, licence class `author-page`, certified in `sources.toml`.
  Comparison only, at the pages of C6. The items of filed §12 agree with the manuscript (report).
- **OAI26lib**: the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, same
  commit, `author-page`, certified, keyed by Dynamo/Reach. The ten restated files and Place/Complete
  were read through the sources service. None contains sorry, admit, native_decide or an axiom.
  Consulted as text; nothing was built.
- **Mathlib and Tau Ceti** at the pins of `lake-manifest.json`: the declarations of the Suppliers
  table, each found at the pin.
- No other book or paper is cited, and no text is missing: `needs-references.toml` is not written.

## Risks

- *Most suppliers are not designed.* Twelve suppliers, Parts I and II among them, exist only as
  triage briefs or blocked designs, and their ids above come from those briefs' C1. Recheck each id
  against the supplier's design or pull request before writing Needs lines (C2, C3). The letters that
  the STF I–III and Part II designs fix (the price t of a stamp, Check, the second note score) decide
  some renamings of C4.
- *Board-only suppliers and the section check.* Signed citations of a supplier with no content pull
  request fail the section check; use the bare form per C3.
- *Conditional headline.* 5.11(b) assumes a starting point with a profile and the echo property of
  all reachable points. Nothing in Parts I–III constructs a starting point or proves the echo
  property; the later parts must. Part I's brief says this part "constructs a reference point (its
  §10(a))": 5.10(a) shows only that a starting point is one. Keep the filed Classification, which
  calls both hypotheses.
- *A degenerate case of the filed certificate.* At a cap moderate at no scale, every set is
  certified and Reach is everything (filed Check (i)). The programs of 4.8 use caps ≺ Q_460, which
  are moderate at gS and topS, so nothing downstream reads the degenerate case. Keep the Check, and
  state G1 at one field, where it does not arise.
- *Distance from the pinned libraries.* Only G1 can go into `Suggested.lean` (C8); every filed headline
  and G2 stay in the README.
- *Notation.* The filing's letters collide often (C4): p, q, t, σ, ρ, c, f, g and price each have two
  or three meanings across this part, its base and its suppliers. A design that keeps them unrenamed
  will be ambiguous.
- *Machine-written sources.* M1 and OAI26lib are unrefereed. M1 is a comparison only. Every route
  here is checked against the cited supplier sections, not against M1.
