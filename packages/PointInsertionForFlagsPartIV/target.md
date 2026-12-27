Verdict: part-ii
Name: PointInsertionForFlagsPartIV
Base: PointInsertionForFlags
Owner: none

# Point insertion for flags, Part IV: the iterated construction in a system of labels — good data and meets of hyperfinite families; two modified degrees and random constraints; maximisers at a parameter and nested maximisers on a grid; expected scores under restriction to the sheets; the total bound

This is board issue #46310. The filed text (`packages/PointInsertionForFlagsPartIV/filed.md`) is the
specification, and the design reads all of it. This brief gives the verdict and binds the design to
the conventions C1–C10 below and to the general target G1. The report
(`reports/TARGET-PointInsertionForFlagsPartIV.md`) records the searches and the checks.

What triage checked:
- Every filed route of §§1–5, clause by clause, against the cited clauses of Part I (its filed text,
  at the ids of its brief) and of HyperfiniteLengthCategories I, II, III and V (their accepted
  designs). Each route goes through, and no filed statement is false as written.
- Every `file:line` locator of the nine restated library files. Each one names the declaration the
  filing says. The 30 goodness conditions are exactly the fields of the library's class Good.
- The 16 library files that the filing restates or locates contain no `sorry`, `admit`, `axiom` or
  `native_decide`.
- Two kinds of citation need correcting: the homes of three comparisons (C3), and the *Needs* lines
  of 1.1 and 2.2, which omit definitions their statements use (C4).

## Scope

The roadmap PointInsertionForFlags is filed as six parts, and each part is its own board target:

| Part | Roadmap | Board | Relation to this part |
| --- | --- | --- | --- |
| I | PointInsertionForFlags | design #47886 (blocked); brief `packages/PointInsertionForFlags/target.md` | the Base: relations at b ∈ R_G, averages, systems of labels, tickets, twists and penalties, independence |
| II | PointInsertionForFlagsPartII | design #47887 (blocked); brief `packages/PointInsertionForFlagsPartII/target.md` | named in the closing section only (desks, product labels) |
| III | PointInsertionForFlagsPartIII | #46194, triage submitted; brief `packages/PointInsertionForFlagsPartIII/target.md` | named in the closing section only (charges, the conclusion, sampling) |
| IV | this roadmap | #46310 | — |
| V | PointInsertionForFlagsPartV | #46406, available | consumer: the continuation (coordinate recovery, repair under a fixed label, encoded charges, the replacement of 2.3) |
| VI | PointInsertionForFlagsPartVI | #46660, available | cites nothing of this part |
| later | the parts on adelic divisors and the two height inequalities | not filed | consumers through Part V |

**Why `part-ii`.** The six targets share one Scope paragraph, and this one is its fourth part.
- It continues Part I in the same direction. It applies Part I's relations at b (1.1), averages and
  telescoping (1.2), systems of labels (2.3), tickets (2.4, 2.5), twists and penalties (3.6) and the
  independence inequality (3.8). It never restates them.
- It starts where Parts I–III stop. None of them has the data of the iterated construction, a
  modified degree, a random constraint, a nested family of maximisers or the total bound.
- It imports Part I by name and section.
- The family's precedent takes the roadmap's Part I as the Base of every later part. Parts II and III
  were triaged that way, and so were SpecializationToCommonQuotientsPartIII and PartIV.
  Part I's brief asks the same of Parts II–VI.

**Not a merge.** I compared the target with every open target and design on the board, by object
and by the library files each restates. None plans the same theory.
- *Part V* (#46406) consumes this part. It restates the six other files of the fifteen that Part III
  leaves aside: Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair, Joint/Proxy and Joint/Refined. This part
  restates Mill/{Basic, Meets, Bid, Run, Stairs, Core, Length, Record, Bill} and only locates those six.
  Part V constructs the replacement that 2.3(e) takes as a hypothesis, from cubes of twists. That is
  a later part discharging an earlier hypothesis, not an overlap.
- *Part VI* (#46660) treats minima of maxima on stocked families, ratios on torsion grids and
  divisors. It shares the supplier HyperfiniteLengthCategoriesPartV and no object.
- *Part III* (#46194) restates Kite/* and Desk/Levy. It only locates Mill/Stairs and Mill/Bill, for
  this part.
- *SpecializationToCommonQuotients* (#47856, blocked) has a schedule of nested best subobjects (its
  2.2(h)(vi)). It is stated for wheels on a port, with best subobjects for an antitone family and a
  gap condition d_j + 1 ≤ d_i. That is another object with the same proof shape. Its addition to
  GraphConnectivityAndFlows (near-minimisers with slack) is a comparison of 2.3(c) here (C3).
- *InterpolationByReferenceFlagsPartII* (#47900, blocked) has nested wins (its 4.10(b)): joins of
  maximisers of the perturbed value of a game, clipped at −1, along a transitive relation. That is
  another object, the dual construction, and a comparison of G1.
- *SlopeLawsAndMaximisersPartII* (#47117, blocked) treats exact maximisers of a degree minus a slope
  times a real rank, on lattices with a real rank. It is a comparison, as filed.
- *SimultaneousVerticalRestrictionPartIII* (#46491) has its own "modified degree", for a sample and
  a seed, after M1 Definitions 5.8–5.9. That is another object (a homonym, C6).
- *SmoothedRampStatesPartVI* (#47626) has energy minimisers on binary forests, and
  *RecordingOnMatchedPairs* (#46392) has records on matched pairs. Both are homonyms only.

**Not a duplicate.** No roadmap on main or in an open roadmap PR, no board package and neither
pinned library states any of the following:
- the data of the iterated construction and its thirty conditions;
- the degrees d′ and d″, the random constraints N[P, α], or the quantities L, K_i, corr, R, Q, F;
- maximisers of d′ + t·len, nested maximisers on a grid, or replacements;
- expected scores, centred penalties, the expected drops Δ_i, the length deficit, or the potential;
- the total bound;
- a hyperfinite form of the monotone selection of maximisers (G1).

`roadmaps grep` on main and every open head found no match for "Mill/", "nested maximiser",
"corrected expected degree", "opponent cut", "reference cut", "record cut", "hyperfinite grid",
"nested minimi", "Topkis" or "reward-like". The other phrases matched only unrelated uses
(report, "Searches").

**What this part owns.** Five filed mathematical sections, the closing account and G1. The
dependencies force a linear order: §2 uses §1, §3 uses §§1–2, §4 uses §§1–3, and §5 uses §§1–4.
The recommended layers, each named by its mathematics:
- **Layer 1, the data of the iterated construction, and meets of hyperfinite families.**
  - 1.1 (filed §1): the data (records I, sheets J, samples Ω = (I →ᵢ J), source V with label s,
    base label a, T, b, the families a_i, f_j, g_ij, A_i, B_i, O_i, r_i, q_ik, e_ij, τ_j); n, w, p
    and M; the focus Z; q⁻; the condition Ψ(i, α); the thirty conditions of goodness.
  - Its clauses: sizes (a), telescoping over meets (b), meets of bounded cuts (c), the source (d).
- **Layer 2, modified degrees, random constraints, and maximisers at a parameter.**
  - 2.2 (filed §2): φ_ij, d′, κ, d″; N[P, α], L, K_i, corr, R, Q and F. Its clauses: (a)–(f), with
    supermodularity (c) and agreement (d).
  - 2.3 (filed §3): the score v_t, maximisers, grids, admissible steps, nested maximisers and
    replacements. Its clauses: (a)–(d), **headline (e), nested maximisers**, and G1 as 2.3(f).
- **Layer 3, expected scores, the records at the top cut, and the total bound.**
  - 3.4 (filed §4): E_t, ρ, Δ_i, out_i, ε and η. Its clauses: centred penalties (a), one sheet (b),
    all sheets (c), sums over the records (d), (e), the top cut (f), and (g).
  - 3.5 (filed §5): C_ik, χ and the potential. Its clauses: (a), (b), one record (c), the potential
    (d), and **headline (e), the total bound**.
- **Closing section (filed §6):** the manuscript's account and what applies this part. It sits
  outside the layers and has no status (C1, C9).

**Boundaries.**
- *Imported by name and section, never restated:* the supplier sections of C2.
- *Not in this part, as filed:*
  - anything on flags or heights;
  - coordinate recovery, repair of a flag under a fixed label, the encoding of charges, and the
    passage from the total bound to the conclusion of Part III 2.2 (all in Part V, "the
    continuation");
  - the construction of a replacement (Part V);
  - the bounds on costs and energy, adelic divisors and the height inequalities (later parts).
- *Located, not restated:* Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair, Joint/Proxy,
  Joint/Refined and Rotor/Runs, in the closing section only.

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - The minor id is the filed number, and every filed clause letter and every numbered condition is
    kept:

    | filed | id | layer |
    | --- | --- | --- |
    | §1, conditions (1)–(30), (a)–(d) | 1.1 | Layer 1, the data of the iterated construction, and meets of hyperfinite families |
    | §2, (a)–(f) | 2.2 | Layer 2, modified degrees, random constraints, and maximisers at a parameter |
    | §3, (a)–(e) | 2.3 | Layer 2 |
    | §4, (a)–(g) | 3.4 | Layer 3, expected scores, the records at the top cut, and the total bound |
    | §5, (a)–(e) | 3.5 | Layer 3 |
    | §6 | closing section | none |

  - The Conventions say once that filed §N(x) is clause (x) of section k.N, and that a numbered
    condition (k) is condition (k) of 1.1.
  - Part V cites this part by filed numbers, including condition (21) and the clauses 1.1(a), (b),
    2.2(a), 2.3(b), (d), (e), 3.4(f), 3.5(d), (e) and the definitions of §§1–5 (Consumers). These
    ids keep every one of those citations valid.
  - New clauses take the next free letter: G1 is 2.3(f). No sibling cites a §3(f) here.
  - Filed §6 has no statement and no status. Its comparisons become the closing section. Its last
    paragraph ("Uses in the roadmap") becomes the downstream-consumers paragraph, in prose only.
- **C2, the suppliers' ids.** The filing cites its suppliers by the family's short numbers. Write
  these ids, each read at the supplier's current design or brief (report, "Checks"):

  | Filed | Id at the supplier |
  | --- | --- |
  | Part I §1 ((a), (b)) | PointInsertionForFlags 1.1 ((a), (b)) |
  | Part I §2 ((a)–(d)) | PointInsertionForFlags 1.2 ((a)–(d)) |
  | Part I §3 ((a), (f), (g); conditions (7), (10)) | PointInsertionForFlags 2.3 |
  | Part I §4 ((e)–(g), (j)) | PointInsertionForFlags 2.4 |
  | Part I §5 ((b), (c), (d)) | PointInsertionForFlags 2.5 |
  | Part I §6 ((a), (f)–(j); twist clauses (2), (5)) | PointInsertionForFlags 3.6 |
  | Part I §8 (the definition; (b), (c)) | PointInsertionForFlags 3.8 |
  | Part I §10(d), (e); §11(b), (f) | PointInsertionForFlags 4.10, 4.11: Scope and closing section only |
  | Part II §§1(e), 5(c), 6(e), (f) | PointInsertionForFlagsPartII 1.1(e), 3.5(c), 4.6(e), (f): Scope and closing section only |
  | Part III §§2, 2(b), 3(a)–(c), 4(e), 5, 5(b), 7 | PointInsertionForFlagsPartIII 2.2, 2.2(b), 2.3(a)–(c), 3.4(e), 3.5, 3.5(b), its closing section: Scope and closing section only |
  | HLC I §§6(a)–(c), 8(b), (c), 9–11 | HyperfiniteLengthCategories 3.6(a)–(c), 3.8(b), (c), 4.9–4.11 |
  | HLC II §1 (with (b)), §2(d), §§6, 7, 12 (with (d)) | HyperfiniteLengthCategoriesPartII 1.1, 1.2(d), 2.6, 2.7, 4.12 (with (d)) |
  | HLC III §§4, 9, 12, 14(b), 15(e) | HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 3.12, 3.14(b), 4.15(e) |
  | HLC V §13 ((b), (c)), §14(c) | HyperfiniteLengthCategoriesPartV 3.13(b), (c), 3.14(c) |
  | SLM II §§1(a), 3(a), (c) | SlopeLawsAndMaximisersPartII 1.1(a), 2.3(a), (c): comparison only |
  | IRF II §10(a), (b) | InterpolationByReferenceFlagsPartII 4.10(a), (b): comparison only |

  - Part I's ids are those of its brief (C1 there: item L.k = filed §k). If its design renumbers,
    follow the design.
  - GraphConnectivityAndFlows §4.1 is on main at that number.
  - Each HLC id above was read at its design, with the content the filing says. Examples: 4.15(e)
    is the meet ⋀U = diag⁻¹(ΠU) with its lower-bound property; 3.14(b) is D on subobjects;
    3.13(b), (c) are reward-like payoffs and legal maximisers over stocked families; 3.14(c) is full
    stock.
  - A supplier with no content pull request at packaging is cited in the form the package stage asks
    for (Risks, R1).
- **C3, the comparisons of 2.2, 2.3 and 3.4: their homes.** Three filed citations name the wrong
  place.
  - *"RestrictionToSynchronizedIntervals §5"* is not a section of that roadmap. "Monotone minimizers"
    is a section that RestrictionToSynchronizedIntervals adds at the end of GraphConnectivityAndFlows
    Layer 4 (open PR #9486). The filed comparison applies that section's first claim.
  - *"SpecializationToCommonQuotients §2 (Needs)"* is that board-only roadmap's GraphConnectivityAndFlows
    section on near-minimisers under an exchange inequality with slack (its brief, A1).
  - *"VerticalFluxReductionPartII §12 (Needs)"* is that roadmap's GraphConnectivityAndFlows section
    on tilted maximisers of a supermodular function (open PR #9487), clauses (i)–(iii). Its 4.12 is
    tilted potentials.
  - Both open PRs number their GraphConnectivityAndFlows section 4.5. So cite each of the three by
    roadmap, layer and title, never by number, for example "GraphConnectivityAndFlows Layer 4, its
    section on monotone minimizers that RestrictionToSynchronizedIntervals adds". SpecializationToCommonQuotients'
    brief asks the same of this part.
  - I checked each comparison against the section's text: the exchange hypothesis, the instance
    σ ≤ ε + ε′ for g = −[v_s] and g′ = −[v_t], and clauses (i)–(iii) with distinct classes of
    prices. All three stay comparisons and never appear on a *Needs* line.
- **C4, *Needs* lines, and the direction of supply.**
  - A *Needs* line cites only earlier sections of this part; Part I; HyperfiniteLengthCategories I,
    II, III and V; and Mathlib.
  - *Never on a Needs line:* Part V, Part VI, the later parts, ZerosOfEllipticLFunctions and
    RankAndOrderOfVanishing.
  - Parts II and III are earlier in the family, but no route of §§1–5 uses them. They are named in
    prose in the Scope and the closing section. The filed §6 *Needs* line becomes prose, because a
    comparison has no *Needs*.
  - *Correction to 1.1's Needs.* The filed line lists only Part I §§1, 2(b), (d), 3, 6(f). But the
    data and the thirty conditions use further definitions: tickets and ⟨a, U; f⟩ (Part I 2.4, 2.5;
    in Ψ and condition (29)), twists (3.6; conditions (14), (26) and Ψ), independence (3.8;
    conditions (27), (28) and Ψ), and past (1.2(d)). They also use internal types, testable types
    and legality (HyperfiniteLengthCategories 3.6, 3.8(b), 4.9–4.11), the length category
    (HyperfiniteLengthCategoriesPartIII 2.4) and D (its 3.14(b)). 1.1's *Needs* lists all of these.
  - *Correction to 2.2's Needs.* The route of 2.2(c) applies the definition of independence. So
    PointInsertionForFlags 3.8 is cited whole, not only 3.8(c).
  - *Comparisons only, never Needs:*
    - GraphConnectivityAndFlows §4.1 and the three sections of C3;
    - SlopeLawsAndMaximisersPartII 1.1(a), 2.3(a), (c);
    - InterpolationByReferenceFlagsPartII 4.10(a), (b) and SpecializationToCommonQuotients 2.2(h)(vi)
      (for G1);
    - `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and
      `TauCeti.IsSubmodular.isSublattice_minimizers`;
    - `TauCeti.map_update_prod_pi` and `TauCeti.measurePreserving_update_prod_pi` (resampling one
      coordinate of a finite product, against Part I 1.2(a) in 3.4(a)(ii));
    - the manuscript.
  - No supplier names this part, so there is no cycle. Part I's brief lists this part only as a
    consumer.
- **C5, the standing hypotheses.**
  - Throughout, as filed:
    - G is a scale and C a hyperfinite length category at G of any signature
      (HyperfiniteLengthCategoriesPartIII 2.4);
    - B is a system of labels on C with unit length ℓ₀, precision r and slope σ
      (PointInsertionForFlags 2.3);
    - X is an object of C, and the data are over (B, X).
  - Results assume good data unless the filing says "for any data". Keep that marking clause by
    clause.
  - 2.3(e) alone also assumes that C has full stock (HyperfiniteLengthCategoriesPartV 3.14(c)) and
    that d′ has a replacement (the definition in 2.3). Both are hypotheses.
    - This part never constructs a replacement. Part V does.
    - 3.5(e) assumes neither, as filed.
  - In the library, the data are a structure and goodness is a class. In the README they are the
    data and the hypotheses of the statements.
- **C6, names.** Keep the filing's words, each defined at first use: records, sheets, samples,
  source, base label, record/reference/opponent cuts, charges, interaction charges, good, budget,
  modified degrees, expected length, correction, corrected expected degree, residuals, score,
  maximiser, admissible step, nested maximisers, replacement, centred penalty, expected drop,
  output, length deficit, potential, total bound.
  - The Conventions give the library's names once (written in plain type, not as pinned names):
    Mill = the data, Good = goodness, Fence = Ψ, focus = Z, kol = c, pastCharge = q⁻, strip = the
    meet with predicate, fee = φ, bid = d′, det = d″, budget = κ, run = N[P, α], value = v_t,
    Best = maximises, Step = admissible, Stairs = nested maximisers, Refined = has a replacement,
    score = E_t, rebate = ρ, delta = Δ, pass = out, energy = ε, sale = η, pairPart = C_ik,
    chi = χ, pot = the potential, total and bill = 3.5(d), (e).
  - The Conventions record these homonyms once:
    - *penalty* φ_ij: the penalty of a twist (PointInsertionForFlags 3.6), not the class of penalties
      of HyperfiniteLengthCategoriesPartV 2.5(c), which Part III calls a penalty;
    - *potential*: pot_δ of 3.5, not the potential P of Part III 2.3;
    - *good*: good data, not a good system of charges (Part III 2.2);
    - *budget*: κ, not the budgets of InternalWeakCurves 4.21, nor the bank β of Part III;
    - *modified degree*: not that of SimultaneousVerticalRestrictionPartIII;
    - *record*: not the records of RecordingOnMatchedPairs;
    - *replacement*: the function π of 2.3, not Part I's resampling α[i ↦ j];
    - *ε*: the length deficit ε(U), the labels ε_k of Ψ, and the errors of VerticalFluxReductionPartII's
      ε-maximisers. Write ε(U) always with its argument.
  - The letters as the filed Notation separates them: B and B_i; r and r_i; X, M, H, t and w here
    against Part III's flag X, mass M, levy H, interaction charges t_ij and weights w_i; grid n, N
    against cuts N of V.
  - Declarations of `Suggested.lean` take names that collide with no supplier's name.
- **C7, statuses and routes.** Keep the filed statuses:
  - 1.1, 2.2, 2.3, 3.4 and 3.5: definitions; every lettered clause T1;
  - G1: T1, written here (route below);
  - the closing section: comparison, no status.

  Keep every displayed inequality of the routes; triage re-derived the main ones (report). Keep the
  filed Checks. The Comparison paragraphs of 2.2 and 2.3 stay comparisons, with the homes of C3.
  "Written here" means the routes, the Checks, the comparisons of 2.2, 2.3 and the closing section,
  and G1.
- **C8, the general target G1** (principle 3): 2.3(f), stated under Final targets.
- **C9, the closing section.**
  - Write the filed comparisons in the author's words, at the pages of C10's table. Never write the
    filed "l." numbers. They are lines of the filer's own text of the PDF, offset by about 906–945
    from the worker's extraction, and they are not pages.
  - M1's reference [34] (another manuscript of the collection) is named only as M1's pointer in
    Definition 7.34. It is not a source of this part.
  - The paragraph "Uses in the roadmap" names Part V's uses, in prose: 1.1(b) for repair; 1.1,
    d″, χ, ε, η, 2.2(a), 2.3(b), (d), (e), 3.4(f) and 3.5(d), (e) for the encoding; φ and d′ for
    the replacement.
- **C10, citations of the sources, and the acceptance test.**
  - *The manuscript* (OAI26BSD, M1, December 19 edition) is cited by printed number and printed page.
    In this edition printed pages equal page positions:

    | Item | Printed page |
    | --- | --- |
    | Theorem 7.29 with (7.7) | 452 |
    | the structure of its proof (deletion and collision, properties (1) and (2)) | 453 |
    | Definition 7.34 (the clipped degree) | 454 |
    | §7.5.9 with Definition 7.42 | 465 |
    | Definition 7.43 | 466 |
    | §7.5.10, with Definition 7.44 on p. 468 | 467–470 |
    | §7.5.11 with Definition 7.45 | 471 |
    | (7.9) | 472 |
    | §7.5.12 | 473–475 |

  - *The formal library* (OAI26lib, commit 25d68c0, lean/OAI/NumberTheory/RankCircuits/MW) is cited
    by file and declaration name, never by line. The filed Source lines become these names, all
    checked:
    - 1.1: Mill/Basic (kol, Mill, Ω, n, w, p, M, focus, pastCharge, Fence, Good, n_pos, w_pos, T_pos,
      p_pos, M_pos, p_mul_T, M_mul_T, n_mod, w_mod, I_mod, J_mod, n_w, base, cheap_A, cheap_ref,
      label_A, len_bounds, leak_bounds, kol_bounds, len_A, mass); Mill/Meets (strip with
      strip_empty, strip_full, strip_le, le_strip, strip_plus; meet_telescope; Solid.preimage;
      Solid.meet; source_upper; source); Mill/Run (cheap_strip, focus_top, focus_mono, cheap_focus).
    - 2.2: Mill/Bid (fee, bid, budget, det, budget_size, bid_le_d, bid_bot, bid_top, bid_slope, the
      private step gap, bid_super, det_le_d, det_bot, the private steps ref_fee and replace_fee,
      bid_det); Mill/Run (run, L, skip, K, corr, R, Q, F, run_empty to run_replace, cheap_run, L_bot,
      R_bot, Q_bot, F_bot, len_hit, K_le, corr_le).
    - 2.3: Mill/Stairs (value, Best, best_bot, the private step low_aux = (L), best_top, low, cheap,
      det, close, Step, Step.mod, Step.small_cells, Step.small_points, Stairs, Refined, the private
      step seed = step 1, staircase).
    - 3.4: Mill/Core (score, send, rebate, cheap_send, send_len, rebate_lip, rebate_zero,
      rebate_cost, sheet_step, score_stop, sweep); Mill/Length (delta, record_sum, energy, pass,
      Q_energy, pass_avg, delta_up, delta_lower, energy_top, Q_top, Q_top_size, pass_full, sale,
      Q_sale).
    - 3.5: Mill/Record (pairPart, chi, chi_size, parts, avg_avg, chi_past, past_size, cheap_pass,
      record_fee, mass_T, record_cost, record_step, record_delta, F_top); Mill/Bill (pot, pot_step,
      cheap, pot_total, total, bill).
    - Closing section: Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair, Joint/Proxy, Joint/Refined,
      Rotor/Runs, by file.
    - Do not copy the library's `set_option` lines (three to five per file).
  - The pinned declarations named by the filing exist at the pins:
    - `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and
      `TauCeti.IsSubmodular.isSublattice_minimizers`, in TauCeti/Order/Lattice/Submodular.lean;
    - `TauCeti.map_update_prod_pi` and `TauCeti.measurePreserving_update_prod_pi`, in
      TauCeti/MeasureTheory/Constructions/Pi.lean.

    Cite them by name, not by line.
  - The manuscript and the library are machine-written and unrefereed. They are locators and
    comparisons, never route inputs.
  - *The acceptance test.*
    - *Not statable at the pins:* 2.3(e), 3.5(e) and G1(i). Each needs length categories at a scale,
      R_G, legality, internal types (HyperfiniteLengthCategories I–III, V) and Part I's systems of
      labels. None of these is in Mathlib or Tau Ceti, and none of those roadmaps is on main or in a
      content PR.
    - *Rule.* If those roadmaps' `Suggested` modules are on main when the design writes, state the
      headlines against them, with `sorry`. If not, list them in the module docstring as not yet
      statable.
    - *Statable:* G1(ii) is statable against Mathlib's lattices, preorders, `Finset.inf'` and ordered
      cancellative commutative monoids. `Suggested.lean` states it with `sorry` as the roadmap's
      acceptance test, importing only the Mathlib modules it needs.
    - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. Locators:
`filed §k(x)` is a section and clause of the filed text, and library locators are files of OAI26lib
under RankCircuits/MW (C10). The two headlines and G1 are stated in full.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1, (1)–(30), (a)–(d) | the data; n, w, p, M; Z; q⁻; Ψ(i, α); good data (1)–(30); sizes; telescoping over meets; meets of bounded cuts; the source | definitions; (a)–(d) T1 | Mill/Basic, Mill/Meets, Mill/Run |
| 2.2 | §2, (a)–(f) | φ_ij, d′, κ, d″; N[P, α], L, K_i, corr, R, Q, F; the budget, top value and slope bound of d′; supermodularity of d′ on bounded cuts up to m_r (c); d′ =ₐ_b d″ when d_a(U) ≺_b p (d); lattice identities and length identities of the random constraints | definitions; (a)–(f) T1 | Mill/Bid, Mill/Run |
| 2.3 | §3, (a)–(e) | v_t, maximisers, grids, admissible steps, nested maximisers, replacements; ⊥ and ⊤ maximise (a); boundedness and the d″ form (b); two parameters (c); sizes on the grid (d); **H1 (e)**; **G1 (f)** | definitions; (a)–(f) T1 | Mill/Stairs |
| 3.4 | §4, (a)–(g) | E_t, ρ, Δ_i, out_i, ε, η; centred penalties; one sheet and all sheets; sums over the records; the lower bound by (30); the top cut; (1 + M/p)(Q(U) − Q(⊤)) ≤ₐ_b η(U) | definitions; (a)–(g) T1 | Mill/Core, Mill/Length |
| 3.5 | §5, (a)–(e) | C_ik, χ, pot_δ; χ ≺_b p and the symmetrisation; the record–record bound; one record and χ ≤ₐ_b F(⊤); the potential along nested maximisers; **H2 (e)** | definitions; (a)–(e) T1 | Mill/Record, Mill/Bill |
| — | §6 | the manuscript's account (M1 Theorem 7.29 and §§7.5.9–7.5.12, pp. 452–454, 465–475) and what applies this part | comparison | located files only |

**H1 — nested maximisers (filed §3(e), item 2.3(e)).**
- *Hypotheses.*
  - C has full stock (HyperfiniteLengthCategoriesPartV 3.14(c)).
  - The data over (B, X) are good: conditions (1)–(30) of 1.1.
  - d′ has a replacement: a function π on the cuts of X such that
    - (i) for every grid and every δ ∈ R_G, the payoff (i, U) ↦ π(U) + δ·tick(i)·len U is reward-like
      (HyperfiniteLengthCategoriesPartV 3.13(b));
    - (ii) π(U) ≤ₐ_r d_a(U) for every cut U;
    - (iii) π(U) =ₐ_r d′(U) for every U bounded for a.
  - A grid is fixed: n ∈ ℕˢ, with 0 < n moderate at G and last tick N = res n
    (PointInsertionForFlags 1.2(c)).
  - δ ∈ R_G is admissible for it: 0 ≤ δ, κ ≤ δ·N, δ·N ≼_b 1, δ·p ≺_b 1 and N ≼_r 1.
- *Conclusion.* There is a legal family (Y_i) of cuts of X over the points of the grid with:
  - v_(δ·tick(i))(W) ≤ₐ_r v_(δ·tick(i))(Y_i) for every cut W, where v_t = d′ + t·len;
  - Y_i ≤ Y_j for i ≤ j;
  - Y_0 = ⊥ and Y_n = ⊤.
- *Status.* T1.
- *Locator.* Mill/Stairs (Step, Stairs, Refined, staircase).

**H2 — the total bound (filed §5(e), item 3.5(e)).**
- *Hypotheses.* The data are good, δ is admissible for a grid, and (Y_i) are nested maximisers on it
  with step δ. Neither full stock nor a replacement is assumed.
- *Conclusion.* χ ≤ₐ_b δ·N·avg_(i, i+1) η(Y_(i+1)), the average over the cells of the grid. Here:
  - χ = M·avg_i d_a(A_i) + (M²/2)·avg_i avg_k q_ik·c(B_i, B_k);
  - η(U) = −ε(U) + M·avg_i c(U, B_i);
  - ε(U) = p·len U − len(Z(U))/T;
  - c(U, W) = 1 − len(U ⊔ W);
  - Z(U) = ⋀_j f_j⁻¹(U).
- Under the hypotheses of H1 such a family exists. By 2.3(b), each Y_i then also maximises
  d″ + δ·tick(i)·len up to ≤ₐ_b.
- *Status.* T1.
- *Locator.* Mill/Bill (total, bill), with Mill/Record (chi, F_top) and Mill/Length (energy, sale,
  Q_sale).

**The other filed sections** are owned as statements of the roadmap at the ids of C1, with their
filed hypotheses, statuses and library locators.

### The general statement beside the filed ones (principle 3): G1, item 2.3(f)

**Why it is needed.**
- Step 2 of the route of 2.3(e), and the comparison at two parameters 2.3(c), use only three things
  about the scores v_t = d′ + t·len:
  - for s ≤ t they satisfy an exchange inequality up to m_r on a family of cuts closed under ⊓, ⊔
    and small meets (the filed (∗), from 2.2(c) and the modularity of len);
  - the maximisers lie in that family;
  - the index set of the parameters is small at r.
- So the filed H1 is the instance, for d′ and a grid, of a monotone selection of maximisers along any
  hyperfinite preordered family.
- GraphConnectivityAndFlows' section on monotone minimizers (RestrictionToSynchronizedIntervals'
  addition) states two exact parameters. VerticalFluxReductionPartII's section on tilted maximisers
  states two tilts, with errors in a convex subgroup.
- No roadmap and neither library states a family form, finite or hyperfinite. Mathlib has no
  supermodular or Topkis-type statement at all.
- The same shape recurs, for other objects, in SpecializationToCommonQuotients 2.2(h)(vi) and
  InterpolationByReferenceFlagsPartII 4.10(b) (by joins). Those stay comparisons.

**G1(i) — the hyperfinite form.**
- *Setting.*
  - Y is an object of C.
  - 𝓑 is a set of cuts of Y containing ⊤ and closed under ⊓, ⊔ and the meet of every legal family
    indexed by an internal type small at r. Two cases are meant: all cuts of Y, and the cuts bounded
    for a bounded label a′ of Y (1.1(c) with PointInsertionForFlags 2.3(f)).
  - I is a nonempty internal type of level 0, small at r, with an internal relation ≼ that is
    reflexive and transitive.
  - (f_i)_(i ∈ I) is a legal family of functions Sub Y → R_G with the exchange inequality: for
    i ≼ j and U, W ∈ 𝓑, f_i(W) + f_j(U) ≤ₐ_r f_i(W ⊓ U) + f_j(W ⊔ U).
  - (x_i) is a legal family in 𝓑 with f_i(W) ≤ₐ_r f_i(x_i) for every W ∈ 𝓑 and every i.
- *Statement.* Put Y_i = ⋀_(j : i ≼ j) x_j, the meet with predicate of 1.1(b). Then:
  - (Y_i) is legal and every Y_i lies in 𝓑;
  - Y_i ≤ x_i, and Y_i ≤ Y_k whenever i ≼ k;
  - f_i(x_i) ≤ₐ_r f_i(Y_i), so f_i(W) ≤ₐ_r f_i(Y_i) for every W ∈ 𝓑.
- *Route* (T1).
  - Legality: HyperfiniteLengthCategoriesPartIII 4.15(e) with the padding of 1.1(b). Membership in
    𝓑: the closure hypothesis.
  - Y_i ≤ x_i by reflexivity. Nesting: transitivity makes the predicate for k a subset of that for i.
  - Fix i, and put p_ij = x_j if i ≼ j and ⊤ otherwise. Apply 1.1(b) with d = f_i, the family
    (p_ij)_j and the cut x_i: f_i(x_i) − f_i(Y_i) = Σ_j [f_i(W_j) − f_i(W_j ⊓ p_ij)], where
    W_j = x_i ⊓ ⋀_(k ∈ past(j)) p_ik ∈ 𝓑.
  - If i ≼ j, the term is ≤ₐ_r f_j(W_j ⊔ x_j) − f_j(x_j), by the exchange inequality at (W_j, x_j).
    That is ≤ₐ_r 0, because x_j maximises f_j on 𝓑 and W_j ⊔ x_j ∈ 𝓑. Otherwise the term is 0.
  - Sum over I, small at r (PointInsertionForFlags 1.1(b)).
- *Instances.*
  - Take good data, s ≤ t, and 𝓑 the cuts bounded for a. Then (v_s, v_t) satisfy the exchange
    inequality by 2.2(c) and the modularity of len, with the extra term (t − s)·x ≥ 0 of the filed
    (∗). So:
    - 2.3(c) is the first step of the route above;
    - step 2 of 2.3(e) is G1(i) for the points of the grid with their order, f_i = v_(δ·tick(i)) and
      the x_i of step 1. Those x_i are bounded by 2.3(b), and the last clause of G1(i) passes their
      maximality over all cuts to the Y_i.
  - The design may route step 2 of 2.3(e) through 2.3(f), since G1 uses nothing of 2.3(e), or keep the
    filed route and state the instance as a remark.
- *Optional.* The dual by joins, Y′_i = ⋁_(j : j ≼ i) x_j, with HyperfiniteLengthCategoriesPartIII
  4.16. It needs the dual of 1.1(c) for joins of bounded cuts, which the design would write.

**G1(ii) — the finite form.**
- *Setting.*
  - L is a lattice, Θ a preordered set and K an ordered cancellative commutative monoid.
  - f : L × Θ → K satisfies f(a ⊓ b, θ) + f(a ⊔ b, θ′) ≤ f(a, θ) + f(b, θ′) for all a, b ∈ L and
    θ ≤ θ′. This is the hypothesis of GraphConnectivityAndFlows' section on monotone minimizers.
  - ι is a finite type with a preorder, θ : ι → Θ is monotone, and x : ι → L has every x_i
    minimising f(·, θ_i).
- *Statement.* Put y_i = the infimum of the x_j over the j with i ≤ j (a nonempty finite set). Then:
  - y_i ≤ x_i;
  - y_i ≤ y_k for i ≤ k;
  - y_i minimises f(·, θ_i).
- *Route* (T1). Induction over the finite set of indices. Each step is the first claim of that
  section: a ⊓ b minimises f(·, θ) when a minimises f(·, θ), b minimises f(·, θ′) and θ ≤ θ′.
- *The maximisation instance.* For w supermodular and μ modular and monotone into a linearly ordered
  field, take f(a, t) = −(w(a) + t·μ(a)) with Θ = K ordered upwards. Then the meets of the maximisers
  of w + t_i·μ over the suffixes are nested maximisers.
- *Place.* GraphConnectivityAndFlows does not state a chain form of that section today. So G1(ii) is
  stated here. If, when the design writes, GraphConnectivityAndFlows or an addition to it states the
  chain form, cite that and drop G1(ii): it is never stated twice.

**Nothing else is a special case** of a statement the sources support.
- 1.1(b), (c) already hold for every object, every legal d and every bounded label.
- §§1–5 hold for every hyperfinite length category of every signature, and for all good data.
- Full stock and the replacement are hypotheses, not restrictions to a model.
- A transfer to algebraic length categories over an ordered field with finite I and J (as in
  PointInsertionForFlags 4.14) gives no exact case. The sizes (2) and (3) ask 1 ≺_b T and 1 ≺_b p,
  which no element of an archimedean field satisfies. So it is not a target; the design may mention
  it in a remark.

## Suppliers

**The Base.**
- **PointInsertionForFlags** (Part I; design #47886, blocked; brief on the board). Cited sections:
  - 1.1 (≼_b, ≺_b, ≤ₐ_b, =ₐ_b, P_b, m_b; (a) the scale ρ(r); (b) sums over types small at r);
  - 1.2(a) resampling, (b) bounds of averages, (c) internal intervals and ticks, (d) past and
    telescoping;
  - 2.3 (systems of labels, len, leak; conditions (7) and (10); (a) supermodularity; (f) bounded cuts
    and labels; (g) the comparison);
  - 2.4(e)–(g), (j) (tickets and increments) and 2.5(b)–(d) (cuts as tickets);
  - 3.6 (twists, with clauses (2) and (5); (a), (f)–(j));
  - 3.8 (independence; (b) the step inequality; (c) discounts).

  I read each in Part I's filed text, at the ids of its brief.

**On the board, earlier in the supply direction** (accepted designs, merge order 528–534; no content
PR yet):
- **HyperfiniteLengthCategories**: 3.6(a)–(c), 3.8(b), (c), 4.9–4.11.
- **HyperfiniteLengthCategoriesPartII**: 1.1 (with (b)), 1.2(d), 2.6, 2.7, 4.12 (with (d)).
- **HyperfiniteLengthCategoriesPartIII**: 2.4, 3.9, 3.12, 3.14(b), 4.15(e).
- **HyperfiniteLengthCategoriesPartV**: 3.13(b), (c), 3.14(c) (for 2.3(e) only).
- *Transitively, through Part I:* ValuationsOfOrderedFields 2.3 (open PR #8690).

**Named in prose only:** PointInsertionForFlagsPartII 1.1(e), 3.5(c), 4.6(e), (f) and
PointInsertionForFlagsPartIII 2.2, 2.3(a)–(c), 3.4(e), 3.5, in the Scope and the closing section (C4).

**Pinned libraries.**
- G1(ii) uses Mathlib's `Lattice`, `Preorder`, `Finset.inf'` and `OrderedCancelAddCommMonoid`.
- Comparisons (C4): `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`,
  `TauCeti.IsSubmodular.isSublattice_minimizers`, `TauCeti.map_update_prod_pi` and
  `TauCeti.measurePreserving_update_prod_pi`.

**Comparisons only:**
- GraphConnectivityAndFlows §4.1 (main);
- the three GraphConnectivityAndFlows sections of C3 (#9486, #9487, and SpecializationToCommonQuotients'
  board-only one);
- SlopeLawsAndMaximisersPartII 1.1(a), 2.3(a), (c) (design #47117);
- InterpolationByReferenceFlagsPartII 4.10(a), (b) (design #47900);
- SpecializationToCommonQuotients 2.2(h)(vi) (design #47856);
- the manuscript.

**No additions** are asked of any supplier. The filing writes none, and none is needed: every cited
clause stands at its supplier as cited, up to the renumbering of C2.

## Consumers

- **PointInsertionForFlagsPartV** (#46406, the continuation). From its *Needs* lines:
  - 1.1 (definitions, condition (21), (a), (b));
  - 2.2 (definitions, (a));
  - 2.3 (definitions, (b), (d), (e));
  - 3.4 (definitions, (f));
  - 3.5 (definitions, (d), (e));
  - the closing section.

  It uses 1.1(b) for repair by meets on cells, and 3.5(e) with 2.3(e) for the encoding of charges. It
  constructs the replacement of 2.3, the hypothesis of H1, from cubes of twists.
- **The later parts** (not filed): through Part V, which carries the total bound to the conclusion of
  Part III 2.2.
- **PointInsertionForFlagsPartVI** (#46660) cites nothing of this part.
- *Compared only, by their briefs:* InterpolationByReferenceFlagsPartII's brief lists this part as
  comparing with its 4.10(a), (b). SpecializationToCommonQuotients' brief lists this part as citing
  its GraphConnectivityAndFlows section; here that citation is a comparison, never a *Needs* (C3).
- *End goals, named only:* ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, through the height
  inequalities of the last part.

## Sources

| Key | Work | Locators | Where read; licence class |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (M1); not peer reviewed | C10: Theorem 7.29 with (7.7) (p. 452); the structure of its proof (p. 453); Definition 7.34 (p. 454); §§7.5.9–7.5.12 with Definitions 7.42–7.45 and (7.9) (pp. 465–475) | openai/math at commit 25d68c0, preprints/…-December-19-2026/paper.pdf; author-page (Apache-2.0); certified |
| OAI26lib | The formal library in the same repository, lean/OAI | C10: MW/Mill/{Basic, Meets, Bid, Run, Stairs, Core, Length, Record, Bill} (restated); MW/Mill/Decode, MW/Desk/Repair, MW/Kite/{Code, Stair}, MW/Joint/{Proxy, Refined}, MW/Rotor/Runs (located); by file and declaration | same commit; 16 files read through the sources service; author-page (Apache-2.0); certified |

- Both keys are the family's existing keys (Parts I–III).
- The package manifest `packages/PointInsertionForFlagsPartIV/sources.toml` records both, with this
  part's locators. `sources check` reports 0 problems.
- No book or paper is cited, as filed. M1's [34] is not a source (C9).
- No text is missing, so the job writes no `needs-references.toml`.

## Risks

- **R1, suppliers not on main (sequencing).**
  - HyperfiniteLengthCategories I, II, III and V are accepted designs (merge order 528–534) with no
    content PR.
  - Part I is a blocked design job, not in the merge order.
  - Until each is a content PR, section checks report its ids as UNRESOLVED. That is sequencing, not a
    defect.
  - At packaging, use one bare form per README for the board-only suppliers: either the name before
    every id on *Needs* lines and in the Dependencies, or name-only *Needs* lines with the ids in the
    Dependencies. Never mix signed and bare ids of one supplier.
  - Hold the package until the suppliers are PRs. Re-read their ids then.
- **R2, the replacement.**
  - H1 is conditional on a replacement, which Part V constructs. The definition in 2.3 ((i) reward-like
    payoffs on every grid, (ii) and (iii)) is the contract between the two parts.
  - If Part V's design changes what it supplies, 2.3's definition must match. Part V cites "the
    replacement of the kind defined in §3".
- **R3, the homes of the comparisons.** Two GraphConnectivityAndFlows sections in open PRs share the
  id 4.5, and SpecializationToCommonQuotients' section is board-only. Cite all three by title (C3).
  A wrong number would create a false edge in the dependency check.
- **R4, G1(ii) and GraphConnectivityAndFlows.** The chain form is lattice theory. If
  GraphConnectivityAndFlows comes to own it, G1(ii) moves there by citation (its Place clause).
- **R5, the edition.** The filing is against the December 19 edition of M1 and the library at commit
  25d68c0. The manifest pins both, so the locators stay valid for them. A re-plan onto a later
  edition would move the Mill files.
- **R6, size.**
  - Thirty conditions and long routes: 2.2(c), (d), 2.3(e), 3.4(b), 3.5(c) and (d) each run to a
    dozen displayed steps.
  - The design keeps every displayed inequality and every Check. It keeps the precision of each
    relation, m_r or m_b. The routes switch between them, and the step "≤ₐ_r implies ≤ₐ_b" rests on
    1.1(a).
- **R7, unrefereed sources.** M1 and the library are machine-written and unrefereed. Triage checked
  the routes independently against the suppliers (report). The library is never a route input.
