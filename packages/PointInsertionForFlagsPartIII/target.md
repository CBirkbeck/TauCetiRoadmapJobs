Verdict: part-ii
Name: PointInsertionForFlagsPartIII
Base: PointInsertionForFlags
Owner: none

# Point insertion for flags, Part III: normalised pairings and levies on flags; systems of charges, the conclusion and the root statement; the split of a flag by a pencil; the sampling of cuts; the levy of a label over a desk

This is board issue #46194. The filed text (`packages/PointInsertionForFlagsPartIII/filed.md`) is
the specification, and the design reads all of it. This brief gives the verdict and binds the
design to the conventions C1–C10 below, to the general target G1 and to the supplier addition A1.
The report (`reports/TARGET-PointInsertionForFlagsPartIII.md`) records the searches. It also records
the checks of the filed routes against their suppliers, the library files and the manuscript.

I checked every filed route (§§1–6) clause by clause against the cited supplier sections at their
current ids. Each one goes through, and no filed statement is false as written. Every `file:line`
locator in the eight restated library files names the declaration the filing says. None of the 18
library files that the filing restates or locates contains `sorry`, `admit`, `axiom` or `native_decide`.

## Scope

The roadmap PointInsertionForFlags is filed as six parts. Each part is its own board target:

| Part | Roadmap | Board | Relation to this part |
| --- | --- | --- | --- |
| I | PointInsertionForFlags | design #47886 (blocked); brief `packages/PointInsertionForFlags/target.md` | the Base: approximate relations at an element of R_G, systems of labels, twists, pencils |
| II | PointInsertionForFlagsPartII | design #47887 (blocked); brief `packages/PointInsertionForFlagsPartII/target.md` | supplier: desks, labels, Sys(Θ), semistable labels (for 4.6) |
| III | this roadmap | #46194 | — |
| IV | PointInsertionForFlagsPartIV | #46310, available | consumer: filed §§2, 2(b), 3(a)–(c), 4(e), 5, 5(b), 7 |
| V | PointInsertionForFlagsPartV | #46406, available | consumer: filed §§1 (definitions, (b)), 2 (definitions, (a), (b)), 3 (definitions, (a)(i), (ii), (iv), (b), (c)), 4(e), 5(b), 6 (definitions, (a)–(c), (d)(ii), (f)), 7 |
| VI | PointInsertionForFlagsPartVI | #46660, available | cites nothing of this part |
| later | the parts on adelic divisors and the two height inequalities | not filed | consumers by filed §7 |

**Why `part-ii`.** The six targets share one Scope paragraph, and this is its third part.
- It continues Part I in the same direction. It applies Part I's relations at b ∈ R_G (Part I
  1.1), its averages (1.2(b), (e)), its systems of labels (2.3), twists (3.6) and pencils (4.10).
- It applies Part II's labels of a desk (Part II 1.1, 1.2, 2.3).
- It starts where those parts stop. Neither Part I nor Part II has a flag, a levy, a charge or a
  conclusion on flags.
- It imports both by name and section and never restates them.

The family's precedent is "Base = the roadmap's Part I" for every later part
(SpecializationToCommonQuotientsPartIII and PartIV, SimultaneousGaussianFramesPartIII,
EllipticCurveEnvironmentsPartVII). Part I's brief also says each later part should be triaged
`part-ii`.

**Not a merge.** I compared the target with every open target and design on the board, by object
and by the library files each restates. None plans the same theory.
- *Parts IV and V* (#46310, #46406) consume this part, and they restate disjoint files.
  - Part IV restates Mill/{Basic, Meets, Bid, Run, Stairs, Core, Length, Record, Bill}.
  - Part V restates Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair and Joint/{Proxy, Refined}.
  - Those are the fifteen files that the filing leaves to "their own parts". This part restates
    Kite/{Basic, Charges, Quad, Root, Split, Pencil, Sample} and Desk/Levy. It only locates Kite/Stair,
    Kite/Code, Desk/Repair, Mill/Stairs and Mill/Bill, in its closing section.
- *Part VI* (#46660) has no flag. Its "PartIII" citations are to SimultaneousTranslatedFlagsPartIII.
- *Parts I and II* are suppliers (above). Part I's brief lists this part as a consumer of filed
  §§1, 1(b), 2(b), 2(e), 3, 3(g), 6, 10, 10(b)–(e). Part II's brief lists it as a consumer of 1.1,
  1.1(a), (b), (d), (e), 1.2(a), 2.3, 2.3(b), 4.6(e), (f).
- *InterpolationByReferenceFlagsPartIII* (#46240): its clamp is the clamp of one flag about another
  (SQ/Meter files), and its penalty is the Huber penalty. These are other objects; that filing
  says so itself.
- *GaugeChangeByExchange* (#47419) and *ClippedMotionOfFlags* (#47030): their clamps clamp_r(Y, X)
  are about a flag, and they restate Assembly, Pas, WFlags and Torque files.
- *PresentationsOfRampStatesPartII* (#47506) compares a proximal point of an arena with RSI's
  penalised barycentres, on points of an arena, not on flags with charges.
- *SamplingFromExpandingNetsPartII* (open roadmap PR #9109) has a sampling theorem for linear maps
  from labelled records with expanding nets. This part's §5(b) samples cuts from charged families of
  flags. They are different statements.
- *RestrictionToSynchronizedIntervals* (open PR; board package) states losses: convex, shift-invariant,
  submodular functions on the points of an arena object (its 2.4). Its 0.23 compares best points
  with penalised barycentres. A levy here is a function on cuts with cost = layer lift, and the
  objective of §2 asks no convexity. The filing compares with RSI only for the name and the shape.

**Not a duplicate.** No roadmap on main or in an open roadmap PR, no board package and neither
pinned library states:
- levies, loss levies or costs of levies;
- systems of charges, the conclusion Win, the potential or the root statement;
- the interaction sum and its polarisation;
- the split of a flag by a pair of commuting automorphisms with its cost bound;
- rolls, recipes and the sampling of cuts from charged families of flags;
- the excess, slack, tent and levy of a label over a desk.

`roadmaps grep` on main and every open head found no match for "Kite/", "Desk/Levy", "system of
charges", "quadratic charge" or "loss levy" (report, "Searches"). Two filed statements are short
corollaries of supplier sections; that is not double ownership (C7):
- filed §1(a) follows from HyperfiniteLengthCategoriesPartVI 2.6(e) through the fine points of 3.10(a);
- HyperfiniteLengthCategoriesPartIV 3.10(a) has the three laws of lifts that filed §1 cites for costs.

**What this part owns.** The six filed mathematical sections, the closing account, G1 and the
addition A1 (written into GraphConnectivityAndFlows). The dependencies force this order:
- §2 uses §1; §3 uses §§1–2; §5 uses §§1–2;
- §4 uses §1 with Part I; §6 uses §1 with Part II.

The recommended layers, each named by its mathematics:
- **Layer 1, normalised pairings and levies on flags.** 1.1 (filed §1): mom, ⟨·,·⟩ and dist²;
  levies, costs and the loss levy ℓ_f; clamping and distance (a); lifts on a window (b); the
  pairing bound (c); clamping and cost (d); the cost of the loss levy (e).
- **Layer 2, charges, the conclusion and the root statement.**
  - 2.2 (filed §2): systems of charges and goodness (1)–(8); Φ, Rad, Br; the conclusion Win;
    sizes (a), clamping (b), shifting (c).
  - 2.3 (filed §3): tri, ω_a, cod, the potential P, hit and Int; the integral formulas (a)(i)–(iv);
    polarisation (b); **headline (c), the root statement**.
- **Layer 3, the split by a pencil and the sampling of cuts.**
  - 3.4 (filed §4): up, down and q; the test (a); cuts and boxes (b); (c), (d) for commuting
    automorphisms; **headline (e), the cost of a split**; G1 as 3.4(f).
  - 3.5 (filed §5): rolls, the weighted cost bank, soundness (1)–(5) and recipes; (a);
    **headline (b), the sampling theorem**.
- **Layer 4, the levy of a label over a desk.** 4.6 (filed §6): excess, slack, tent, ϱ_A and labels
  at home; rewards and the penalty (a); the maximum (b); the levy (c); submodularity at h_t (d);
  moves (e); labels at home (f).
- **Closing section (filed §7):** the manuscript's account and what applies this part, outside the
  layers, with no status (C1).

**Boundaries.**
- *Imported by name and section, never restated:* the supplier sections of C2.
- *Not in this part, as filed:* the iterated construction and the passage from it to the conclusion
  (Parts IV, V); the bounds on its costs and energy; adelic divisors; the two height inequalities.
  The closing section names what they take from this part, in prose only (C4).
- *Located, not restated:* Kite/Stair, Kite/Code, Desk/Repair (Part V), Mill/Stairs, Mill/Bill
  (Part IV), Stage/Height and Rotor/{Stock, Roll, Flight, Exact} (later parts).

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - The minor id is the filed number, and every filed clause letter is kept:

    | filed | id | layer |
    | --- | --- | --- |
    | §1 | 1.1 | Layer 1, normalised pairings and levies on flags |
    | §2 | 2.2 | Layer 2, charges, the conclusion and the root statement |
    | §3 | 2.3 | Layer 2 |
    | §4 | 3.4 | Layer 3, the split by a pencil and the sampling of cuts |
    | §5 | 3.5 | Layer 3 |
    | §6 | 4.6 | Layer 4, the levy of a label over a desk |
    | §7 | closing section | none |

  - The Conventions say once that filed §N(x) is clause (x) of section k.N. Parts IV and V cite
    this part by filed numbers (Scope table), including the sub-clauses §3(a)(i), (ii), (iv) and
    §6(d)(ii). These ids keep every one valid.
  - New clauses take the next free letter: G1 is 3.4(f). No sibling cites a §4(f) here.
  - Filed §7 has no statement and no status. Its first part becomes the closing section on the
    manuscript. Its last paragraph ("Uses in the roadmap") becomes the downstream-consumers
    paragraph, in prose only (C4).
- **C2, the suppliers' ids.** The filing cites its suppliers by the family's short numbers. At the
  suppliers' current designs and briefs, section N of each is item k.N (minor id = filed number),
  and every clause letter is kept:

  | Filed | Id at the supplier |
  | --- | --- |
  | Part I §1, §2(b), §2(e), §3 (with (f), (g)), §6 (clauses (3), (4)), §10 ((b)–(e)) | PointInsertionForFlags 1.1, 1.2(b), 1.2(e), 2.3, 3.6, 4.10 (its brief, C1) |
  | Part II Notation, §1 ((a), (b), (d), (e)), §2(a)–(b), §3 ((b), (e)) | PointInsertionForFlagsPartII Notation, 1.1, 1.2(a)–(b), 2.3 (its brief, C1) |
  | HLC I §5, §8(b), §§9–11 | HyperfiniteLengthCategories 2.5, 3.8(b), 4.9–4.11 |
  | HLC II §1, §2(d), §6 ((a)–(c)), §7(b)–(d), §12 ((a)–(d)) | HyperfiniteLengthCategoriesPartII 1.1, 1.2(d), 2.6, 2.7(b)–(d), 4.12 |
  | HLC III §4, §9(c), §12 ((a), (b)), §13, §14(b) | HyperfiniteLengthCategoriesPartIII 2.4, 3.9(c), 3.12, 3.13, 3.14(b) |
  | HLC IV §§1–4, §§5–7, §§8–11 | HyperfiniteLengthCategoriesPartIV 1.1–1.4, 2.5–2.7, 3.8–3.11 |
  | HLC V §5(c), §8(b), §11(a), §§12–13, §14(b), (c), §15 ((b), (c)) | HyperfiniteLengthCategoriesPartV 2.5(c), 2.8(b), 3.11(a), 3.12–3.13, 3.14(b), (c), 4.15 |
  | HLC VI §10(b), (c), §12(d), §13(a) | HyperfiniteLengthCategoriesPartVI 3.10(b), (c), 4.12(d), 4.13(a) |
  | EGF I §10 ((a)–(d)) | ExtractionOfGaussianFlags 3.10 |
  | IWC I §6 ((b), (c)), §13(d), §16(a), §17(b) | InternalWeakCurves 2.6, 3.13(d), 3.16(a), 3.17(b) (its brief, C1) |
  | RSI I §5, §7(a) | RestrictionToSynchronizedIntervals 2.5 (with 0.23), 3.7(a): prose only (C5) |
  | SLM II §1(a) | SlopeLawsAndMaximisersPartII 1.1(a): comparison only |

  I read each cited clause at those ids (report, "Checks"). GraphConnectivityAndFlows §4.1,
  CATZeroSpaces §3.3 and MatroidOptimization §4.1 are on main at those numbers. A supplier that has
  no content pull request when the design is packaged is cited in the form the package stage asks
  for: the bare form, with the name repeated before every id on *Needs:* lines. That is how the
  family's other packages do it.
- **C3, citations of the sources.**
  - *The manuscript* (OAI26BSD, M1, December 19 edition) is cited by printed number and printed page.
    Printed pages equal page positions in this edition. Never cite the filed "l." numbers: they are
    lines of the filer's own text of the PDF, offset by about 900–950 from the worker's extraction.
    The pages are:
    - Lemma 3.19: p. 38;
    - Theorem 7.29 with (7.7) and Example 7.30: p. 452;
    - §7.5.8 with the two cuts, a(U) and (7.8): pp. 464–465;
    - §7.5.9 with Definition 7.42 (p. 465) and Definition 7.43 (p. 466): pp. 465–467;
    - §7.5.10 with Definition 7.44 (p. 468): pp. 467–470;
    - §7.5.11 with Definition 7.45 (p. 471) and (7.9) (p. 472): pp. 471–472;
    - §7.5.12 with the interaction inequality and the polarisation (p. 474): pp. 473–475.
  - *The formal library* (OAI26lib, commit 25d68c0, lean/OAI/NumberTheory/RankCircuits/MW) is
    cited by file and declaration name, never by line. The filed Source lines become these names, all
    checked (report):
    - 1.1: Kite/Basic (mom, dot, sqDist, the three legality lemmas, mom_bot, dot_lift, dot_comm,
      sqDist_comm, dot_scale, mom_scale, sqDist_frame, sqDist_shift, sqDist_clamp, dot_bound,
      dot_small, lift_neg_window, Levy, cost, legal_cost, Levy.nonneg, Levy.clamp, Levy.shift,
      Levy.scale); Kite/Split (loss, loss_cost).
    - 2.2: Kite/Charges (Kite, mass, bid, mix, Good, target, bridge, radius, Wins, Good.sum_mod,
      Good.sum, Good.mass, Good.wr, Good.bid, Good.pos, Good.mix, Wins.clamp, Wins.shift).
    - 2.3: Kite/Quad (tri, weight, weight_eq, defect, tail_lift, tail, split, norm); Kite/Root
      (potential, hit, interaction, target_eq, interact_swap, interact_left, polarization,
      radius_form, the private steps slope_rule and potential_scale, root).
    - 3.4: Kite/Split (test_le, up, down, ratio, up_box, down_box, ratio_id); Kite/Pencil (cut_up,
      cut_down, up_cost, down_cost, up_close, down_close, split_loss, price_size, split_cost).
    - 3.5: Kite/Sample (waste, Roll, bank, bank_shift, put, Sound, Recipe, d, d_size, cost, Pan,
      the private steps mom_round, weights, cell_grid and cook, row, cell_sum, cell_price,
      cheap_cell, cell_H, cheap_both, cell_waste, roll, roll_sum, count, sound, sample).
    - 4.6: Desk/Levy (Home, excess, reward_raw, reward_deg, reward_excess, slack, slack_eq,
      legal_slack, high, slack_bound, tent, rate, penalty_rate, slack_nn, rate_bot, excess_lip,
      rate_top, rate_lip, rate_nn, levy, scale_strong, raw_super, deg_super, the private step
      tent_quad, rate_submod, rate_move, Home.excess_eq, Home.slack_tiny, Home.tent_tiny,
      Home.rate_eq, Home.raw_le).
  - Library names are written in plain type, so that no gate reads them as pinned names. The
    library's `set_option` lines (synthInstance.maxSize, backward.isDefEq.respectTransparency and
    the like) are not copied.
  - The pinned declarations named by the filing exist at the pins as filed: Mathlib `Nat.le_ceil`
    and `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean); `ConcaveOn` and
    `ConcaveOn.inf` (Mathlib/Analysis/Convex/Function.lean); Tau Ceti `TauCeti.IsSubmodular`
    (TauCeti/Order/Lattice/Submodular.lean); and `TauCeti.RankDegree.isSubmodular_sum_range_rank`
    (TauCeti/Order/HarderNarasimhan/Shift.lean). Cite them by name, not by line.
  - The manuscript and the library are machine-written and unrefereed. They are locators and
    comparisons, never route inputs.
- **C4, direction of supply.**
  - *Needs lines cite only:* earlier sections; Part I; Part II; HyperfiniteLengthCategories I–VI;
    ExtractionOfGaussianFlags; InternalWeakCurves; GraphConnectivityAndFlows (with A1); Mathlib.
  - *Never on a Needs line:* Parts IV–VI, the later parts, ZerosOfEllipticLFunctions,
    RankAndOrderOfVanishing. The filed paragraph on the uses stays prose.
  - *Comparisons only:* CATZeroSpaces §3.3; CATZeroSpaces §3.5 (RSI's addition, open PR #9486);
    RestrictionToSynchronizedIntervals 2.5 and 0.23; SlopeLawsAndMaximisersPartII 1.1(a);
    MatroidOptimization §4.1; `TauCeti.RankDegree.isSubmodular_sum_range_rank`; the manuscript.
  - No supplier names this part, so there is no cycle. Part I's and Part II's briefs list it only as
    a consumer.
- **C5, the standing hypotheses.**
  - Layers 1–3: a scale G, a hyperfinite length category C at G (HyperfiniteLengthCategoriesPartIII
    2.4) and an object V. These sections hold for every such C, as filed.
  - Layer 4, as filed: C and a second length category C′ at G; a roof t; and a graded weak curve
    W over (C, C′, t) with a desk Θ (Part II, Notation and 1.1). Write C′ for Part II's H, because H
    is a levy here.
  - *Compact.* For "C is compact" write "C has full stock", HyperfiniteLengthCategoriesPartV 3.14(c).
    That supplier is used anyway in the route of 4.6(a), and full stock includes wealth, which 4.15
    there asks. RestrictionToSynchronizedIntervals 3.7(a) only names the class: cite it in prose,
    not on a *Needs:* line (Part II's brief, C5, does the same).
  - In the library, desks and labels are section variables. In the README they are hypotheses of the
    theorems.
- **C6, names.** Keep the collection's words, each defined at first use as filed: levy, cost, loss
  levy, system of charges, good, the conclusion Win, potential, interaction sum, roll, put, sound,
  recipe, bank, excess, slack, tent, home. The Conventions record these homonyms once:
  - *levy*: not a Lévy measure or process (`levy` in EntropyMethodAndProductConcentration and
    GrowthFragmentations, on main);
  - *loss levy*: not a loss of RestrictionToSynchronizedIntervals 2.4 (a function on the points of an
    arena); not leak of Part I 2.3 (D/ℓ₀); not leak_f of HyperfiniteLengthCategoriesPartIV 2.7 (an
    integral over a flag);
  - *penalty*: a family of the class of HyperfiniteLengthCategoriesPartV 2.5(c), not the penalty of
    a twist (Part I 3.6), as filed;
  - *mix*: mix_i of a system of charges, not mix_μ of pieces (HyperfiniteLengthCategoriesPartIV 2.5(d));
  - *excess*: excess_A of a label, not excess(X, Y, r) of HyperfiniteLengthCategoriesPartVI 4.13(d);
  - *slack*: not the named sequences Slack_i of HyperfiniteLengthCategoriesPartII 5.14;
  - *roll*: an indexed sample of cuts, not the rolls of RestrictionToSynchronizedIntervals 4.11;
  - *bank*: the budget β of 2.2 against the weighted cost bank(F, g, H) of 3.5, as filed;
  - *sampling theorem*: not SamplingFromExpandingNetsPartII 4.19;
  - *charges and interaction charges*: not the charges of AbelianCategoriesWithLength or of
    CoulombAndRieszGases;
  - *clamp*: clamp(X, a, b) between two constants (HyperfiniteLengthCategoriesPartIV 1.4(d)), not the
    clamp of a flag about another (InterpolationByReferenceFlagsPartIII §5, GaugeChangeByExchange);
  - the letters r, t and q, which the filed Notation disambiguates.

  Declarations of `Suggested.lean` take names that collide with no supplier name.
- **C7, two corollaries of suppliers.**
  - *1.1(a), clamping and distance.* It is a two-line corollary of
    HyperfiniteLengthCategoriesPartVI 2.6(e), d(X ⊔ Z, Y ⊔ Z) ≤ d(X, Y) and d(X ⊓ Z, Y ⊓ Z) ≤ d(X, Y),
    read on fine points (3.10(a): fine points commute with ⊓ and ⊔ and send const_a to c(res a)).
    With 3.10(b) and HyperfiniteLengthCategoriesPartIV 1.4(d) (clamp(Y, a, b) = Y for Y within
    [a, b]) this gives d(clamp(X, a, b), Y) ≤ d(X, Y). The design may keep the filed frame route
    (it matches the library), or cite this one. It never restates the sorting inequality.
  - *The cited laws of costs* (cost ≥ 0, scaling, shifting) are HyperfiniteLengthCategoriesPartIV
    3.10(a) at h(⊥) = h(⊤) = 0, and the law for moves is 2.7(e). The design cites them; it does not
    restate them.
- **C8, the general target G1** (principle 3; Final targets): 3.4(f).
- **C9, statuses.**
  - Keep the filed statuses:
    - 1.1: definitions; (b), (c) cited applications; (a), (d), (e) T1.
    - 2.2, 2.3, 3.4, 4.6: definitions; T1.
    - 3.5: definitions; (a) T1; (b) T1.
    - The closing section: comparison, no status.
  - Keep every displayed inequality of the routes. Triage re-derived each one (report).
  - 4.6's note stays: two cited statements, HyperfiniteLengthCategoriesPartV 4.15(c) (richness of
    images) and InternalWeakCurves 2.6(c) (rewards of degrees), have outlines as their routes at
    their owners. So 4.6(a), and through it the maximum in 4.6(b) and the legality of slack, tent and
    ϱ_A, are T1 relative to them.
  - "Written here": the routes; A1; the remarks on dim V = 0; the comparisons of 1.1, 2.2, 4.6 and
    the closing section; and G1.
- **C10, the acceptance test.**
  - *Not statable at the pins.* Every headline (2.3(c), 3.4(e), 3.5(b), G1) needs length categories,
    R_G, legality, flags and their lifts (HyperfiniteLengthCategories I–IV), and Part I's systems of
    labels and pencils. None of these is in Mathlib or Tau Ceti, and none of those roadmaps is on main.
  - *Rule.* If those roadmaps' `Suggested` modules are on main when the design writes, state the
    headlines against them, with `sorry`. If not, list them in the module docstring as not yet
    statable, with one Tau Ceti import and a `#check` of a comparison declaration (for example
    `#check @TauCeti.IsSubmodular`). The family's nothing-statable files do this.
  - The Lean unit of A1 belongs to GraphConnectivityAndFlows' file, through the additions
    mechanism. It is statable at the pins: Mathlib with `TauCeti.IsSubmodular`.
  - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The filed
statements are not repeated here. Locators: `filed §k(x)` is a section and clause of the filed text;
library locators are files of OAI26lib under RankCircuits/MW (C3).

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1, (a)–(e) | mom, ⟨·,·⟩, dist² normalised by dim V (compared with npair and nd² of HyperfiniteLengthCategoriesPartVI 3.10(c)); levies, costs, the loss levy; clamping and distance; lifts on [a, 0]; the pairing bound; clamping and cost; cost of the loss levy = leak_f(X, X)/dim V | definitions; (b), (c) applications; (a), (d), (e) T1 | Kite/Basic, Kite/Split |
| 2.2 | §2, (a)–(c) | systems of charges, good at b (1)–(8), Φ, Rad, Br; the conclusion Win(K, b; F, H, E; a, c; β; X); sizes; clamping to a smaller window; shifting | definitions; T1 | Kite/Charges |
| 2.3 | §3, (a)–(c) | tri, ω_a, cod, P, hit, Int; the integral formulas (i)–(iv); polarisation; **headline (c), the root statement**: minimality of P on [a, 0] up to ≤ₐ_b and Int(⟨F_i, F_j⟩) − β ≤ₐ_b S·(hit(X) − cost_E(X)) give Win(K, b; F, H, E; a, 0; β; X) | definitions; T1 | Kite/Quad, Kite/Root |
| 3.4 | §4, (a)–(e) | up, down, q; the test lemma; cuts and boxes; (c) and the contraction (d) for commuting automorphisms; **headline (e), the cost of a split**: cost_H(down X) + cost_H(up X) ≤ₐ_r 2·(cost_H(X) + p·leak_q(X, X)/dim V) | definitions; T1 | Kite/Split, Kite/Pencil |
| 3.5 | §5, (a)–(b) | rolls, put, bank, soundness (1)–(5), recipes; shift invariance of bank; **headline (b), the sampling theorem**: every recipe has a sound roll | definitions; T1 | Kite/Sample |
| 4.6 | §6, (a)–(f) | excess, slack, tent, ϱ_A, home; rewards and the penalty; the maximum; ϱ_A a levy when len ⊤ = 1; submodularity at h_t; moves; labels at home give H = ϱ_A for 3.4(e) | definitions; T1 (C9) | Desk/Levy |
| — | §7 | the manuscript's account (M1 Theorem 7.29, Example 7.30, §§7.5.8–7.5.12, pp. 452 and 464–475) and the uses | comparison | located files only |

### The general statement beside the filed ones (principle 3)

- **G1 (3.4(f)), the split by a pencil in the generality of Part I 4.10, at any length.**
  - *Why it is needed.* The filed 3.4 takes both members of the pencil to be automorphisms. It also
    normalises the loss by dim V, under the hypothesis dim V = ℓ₀. Part I 4.10 defines pencils
    (f, g) with f bijective and g any endomorphism commuting with f, and states 4.10(b)–(e) at that
    generality and at any length. So the filed (c)–(e) are special cases of what their supplier
    supports. The filing already lifts (c)–(d) from pencils to commuting automorphisms.
  - *Setting.* u is an automorphism of V, v an endomorphism of V with u∘v = v∘u, and q = u⁻¹∘v. lo
    and hi are the maps of Part I 4.10 for (f, g) = (u, v): lo(U) = v⁻¹U ⊓ u⁻¹U and
    hi(U) = v(U) ⊔ u(U). Both are cut maps (HyperfiniteLengthCategoriesPartIV 1.3(a)):
    - they are monotone and legal;
    - hi(⊥) = ⊥ and hi(⊤) = ⊤, since u is onto;
    - lo(⊥) = ker v ⊓ ker u = ⊥, since u is injective, and lo(⊤) = ⊤.

    Put up(X) = hi·X and down(X) = lo·X, the actions of these cut maps on flags.
  - *Statement.*
    - (i) The filed (b), (c), (d) hold as stated, with move_u and move_(u⁻¹) for the translates.
    - (ii) Let B be a system of labels with unit length ℓ₀ and precision r, and A a label of V.
      Let (u, v) be a pencil on A of price p (Part I 4.10). Let H be a levy on V with
      d_A(U) =ₐ_r −H(U) for every cut U. Let e ≥ 0 be a hyperreal with e ≼ 1 at val r, and X a flag
      of box e with cost_H(X) ≼_r 1. Then
      cost_H(down X) + cost_H(up X) ≤ₐ_r 2·(cost_H(X) + p·leak_q(X, X)/ℓ₀).
    - When v is an automorphism, up and down are the flags of the filed definition: the cut of
      move_v X ⊔ move_u X at t is hi(X_t), and the image under v⁻¹ is the preimage under v
      (HyperfiniteLengthCategoriesPartIII 3.13). At dim V = ℓ₀, (ii) is the filed (e).
  - *Route* (T1).
    - (i) Cut maps keep "within [a, b]", so boxes pass to up and down (HyperfiniteLengthCategoriesPartIV
      1.3(a)).
    - move_u X ≤ up(X) and down(X) ≤ move_(u⁻¹) X hold cutwise, and u preserves dim. So the filed
      route of (c) gives both d₁ identities: through HyperfiniteLengthCategoriesPartIV 2.7(a) with
      Part I 4.10(b), (c), which need only u bijective and u∘v = v∘u. (d) is Part I 4.10(d),
      integrated.
    - (ii) λ′(U) = D(q(U), U)/ℓ₀ is a levy: it is legal and ≥ 0, q(⊥) = ⊥, and D(·, ⊤) = 0. Its cost
      is leak_q(X, X)/ℓ₀.
    - Put f = H∘lo + H∘hi − 2·(H + p·λ′). Then lift(X, f) is the difference of the two sides,
      because lo and hi fix ⊥ and ⊤.
    - Apply the filed test (a) at s = r. Its first condition is Part I 4.10(e) in the form for every
      cut: f(U) ≤ₐ_r p·len ⊤. Here len ⊤ ≼_r 1, because A is bounded: clause (2) of the twist
      Tw(A, l; p) in the pencil, with Part I 2.3(f). So max(f(U), 0) ≼_r 1.
    - Its second condition is Part I 4.10(e) for bounded cuts. There
      leak(v(U), u(U)) = D(q(U), U)/ℓ₀ = λ′(U), because D(u(A′), u(B′)) = D(A′, B′) for injective u
      (HyperfiniteLengthCategoriesPartIII 3.14(b)).
  - *Status.* A final target beside (c)–(e), which stay as filed. It is written here; the library's
    Split and Pencil take V.Aut for both members.
- **Nothing else is a special case** of a statement the sources support.
  - Layers 1–3 hold for every hyperfinite length category, every system of charges and every recipe.
  - 4.6 holds for every desk on every graded weak curve over a C with full stock. The tent and the
    levy are formed for len ⊤ = 1 because they are a construction for labels at home, not a
    restriction of a more general statement.
  - The root statement is stated on windows [a, 0]. Other windows come from 2.2(c), since the
    potential is not shift-invariant. This is a normalisation, not a special case.

## Suppliers

**The Base and its sibling.**
- **PointInsertionForFlags** (Part I; design #47886 blocked; brief on the board): 1.1 (≼_b, ≺_b,
  ≤ₐ_b, =ₐ_b, P_b, m_b; (b) types small at b and sums over them), 1.2(b) (bounds of averages),
  1.2(e) (residues at a smaller scale), 2.3 (systems of labels, len, leak; (f) bounded cuts and
  labels), 3.6 (twists, clauses (2)–(4)), 4.10 (pencils; (b)–(e)). I read each in Part I's filed text.
- **PointInsertionForFlagsPartII** (design #47887 blocked; brief on the board): Notation (roofs, the
  relations at a scale), 1.1 (desks, labels, raw_A, deg_A, dressed maps, flows; (a), (b), (d), (e)
  Sys(Θ)), 1.2(a)–(b) (len and δ̄; raw degrees), 2.3 (semistable labels; (b) their bounds; (e) the
  comparison).

**On the board, earlier in the supply direction.**
- **HyperfiniteLengthCategories** I–VI (accepted designs, merge order 528–534), at the ids of C2.
- **ExtractionOfGaussianFlags** (open roadmap PR, board package, merge order 627): 3.10(a)–(d)
  (cells, mass, sums over cells, picks, rounding with the shift bounds, line grains). I checked it
  against the package README.
- **InternalWeakCurves** (design #43396, held by the operator, not in the merge order): 2.6 (speeds,
  d, pole; (b), (c) rewards), 3.13(d) (supermodularity), 3.16(a) (pole of the identity), 3.17(b)
  (change of speed), at its brief's ids.
- *Transitively, through Part I:* ValuationsOfOrderedFields 2.3 (P_b, m_b).

**On main.**
- **GraphConnectivityAndFlows** §4.1 (the definition of submodularity, `TauCeti.IsSubmodular`),
  with the addition A1.

**The addition A1 to GraphConnectivityAndFlows (filed in §6 as an addition to §4.1).**
- *Statement.* Let ρ be a monotone modular map from a lattice into an ordered abelian group. Let f be
  defined on a set S containing the image of ρ, with values in an ordered commutative monoid, and
  with nonincreasing increments on S: f(x + h) + f(y) ≥ f(x) + f(y + h) whenever x ≤ y, h ≥ 0 and
  x, y, x + h, y + h ∈ S. Then f∘ρ is submodular (`TauCeti.IsSubmodular`).
- *Corollary.* This holds for every concave f from an interval of a linearly ordered field,
  containing the image, to an ordered vector space over it, with no monotonicity asked of f.
- *Route.* Write z, w, x, y for ρ at the meet, the join and the two elements. Then z ≤ x, y ≤ w and
  z + w = x + y. The increment inequality at z ≤ y with h = x − z = w − y ≥ 0 gives
  f(z) + f(w) ≤ f(x) + f(y). In the concave case, if z = w all four values coincide. Otherwise
  λ = (x − z)/(w − z) lies in [0, 1], x = (1 − λ)z + λw and y = λz + (1 − λ)w, and concavity
  gives the inequality.
- *Searched* (report):
  - Mathlib has no submodular functions on lattices. Its submodularity statements are the matroid
    ranks (`Matroid.eRk_inter_add_eRk_union_le`, `Matroid.cRk_inter_add_cRk_union_le`) and one
    private lemma of additive combinatorics. It has `ConcaveOn.inf` and the slope lemmas.
  - Tau Ceti has only the special case `TauCeti.RankDegree.isSubmodular_sum_range_rank`: an ℕ-valued
    strictly monotone modular rank and partial sums of an antitone sequence.
  - MatroidOptimization §4.1 (main) states, for subsets of a finite set with real values,
    S ↦ g(|S|) submodular iff g has nonincreasing increments.
  - GraphConnectivityAndFlows §4.1 has constants, sums and lattice homomorphisms.
  - No roadmap on main or at an open head states the lattice form.
  - So the whole statement is the addition. MatroidOptimization §4.1 (sufficiency half) and the Tau
    Ceti lemma are its instances, named there as comparisons.
- *Place.* GraphConnectivityAndFlows Layer 4 receives it as one new section at the end of the layer,
  as RestrictionToSynchronizedIntervals and VerticalFluxReductionPartII add theirs. Its id is the
  next free one when the package is written. Both pending additions claim 4.5 (RSI's monotone
  minimisers in PR #9486, VFR II's tilted maximisers). The section is statable at the pins and gets
  a self-contained Lean unit.
- *Use here.* 4.6(d)(iii): tent_A∘len is submodular, since len is monotone and modular (Part I 2.3)
  and tent_A is a minimum of three affine functions, concave by `ConcaveOn.inf`.

**Pinned libraries.** Mathlib `Nat.le_ceil`, `Nat.ceil_lt_add_one` (3.5(b), step (3)); `ConcaveOn`,
`ConcaveOn.inf` (4.6(d)); Tau Ceti `TauCeti.IsSubmodular` (4.6(d), A1).

**Comparisons only:** CATZeroSpaces §3.3 (main) and §3.5 (open PR #9486);
RestrictionToSynchronizedIntervals 2.5, 0.23; SlopeLawsAndMaximisersPartII 1.1(a) (design #47117);
MatroidOptimization §4.1 (main); `TauCeti.RankDegree.isSubmodular_sum_range_rank`;
HyperfiniteLengthCategoriesPartVI 2.6(e) for 1.1(a) (C7); the manuscript.

## Consumers

- **PointInsertionForFlagsPartIV** (#46310, the iterated construction):
  - the conclusion 2.2, with 2.2(b) for clamping;
  - 2.3(a)–(c), with the root statement as the step from nested maximisers;
  - 3.4(e);
  - 3.5 and 3.5(b), whose weighted cost serves as the bank;
  - the closing section.
- **PointInsertionForFlagsPartV** (#46406, coordinate recovery, repair, encoded charges):
  - 1.1 (definitions, (b)); 2.2 (definitions, (a), (b)); 2.3 (definitions, (a)(i), (ii), (iv),
    (b), (c)); 3.4(e); 3.5(b);
  - 4.6 (definitions, (a)–(c), (d)(ii), (f)): the repair of a flag under a fixed label uses labels
    at home and the levy;
  - the closing section.
- **The later parts** (filed §7; not filed on the board):
  - the action of functions on flags takes levies with their costs, the loss levy, the test
    3.4(a), and from 4.6 labels at home, the levy, the penalty of (a), and (e), (f);
  - the height inequalities take the eight conditions of 2.2, the hypotheses and conclusions of
    3.5(b), 3.5(a), the loss levy 1.1(e), the shift laws of 1.1 and 2.2(c), the three clauses of the
    conclusion, and 3.4(b)–(e) at a pencil of two commuting automorphisms, with the levy of 4.6 as H.
- **PointInsertionForFlagsPartVI** (#46660) cites nothing of this part.
- *End goals named only:* ZerosOfEllipticLFunctions and RankAndOrderOfVanishing. CalibrationOfShiftedHeight
  (#46787, #47029) cites no PointInsertionForFlags part, as Part II's brief found.

## Sources

| Key | Work | Locators | Where read; licence class |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (M1); not peer reviewed | C3: Lemma 3.19 (p. 38); Theorem 7.29, (7.7), Example 7.30 (p. 452); §7.5.8 and (7.8) (pp. 464–465); §7.5.9 with Definitions 7.42–7.43 (pp. 465–467); §§7.5.10–7.5.12 with Definitions 7.44–7.45 and (7.9) (pp. 467–475) | openai/math at commit 25d68c0, preprints/…-December-19-2026/paper.pdf; author-page (Apache-2.0); certified |
| OAI26lib | The formal library in the same repository, lean/OAI | C3: MW/Kite/{Basic, Charges, Quad, Root, Split, Pencil, Sample}, MW/Desk/Levy (restated); MW/Kite/{Stair, Code}, MW/Desk/Repair, MW/Mill/{Stairs, Bill}, MW/Stage/Height, MW/Rotor/{Stock, Roll, Flight, Exact} (located); by file and declaration | same commit; 18 files read through the sources service; author-page (Apache-2.0); certified |

- Both keys are the family's existing keys (Parts I and II, HyperfiniteLengthCategories). The
  package manifest `packages/PointInsertionForFlagsPartIII/sources.toml` records them with this
  part's locators; `sources check` reports 0 problems.
- No book or paper is cited, as filed. No text is missing, so the job writes no `needs-references.toml`.
- The roadmaps cited are under Suppliers and Comparisons.

## Risks

- **R1, suppliers not on main (sequencing).**
  - HyperfiniteLengthCategories I–VI are accepted designs (merge order 528–534) with no content on
    main. ExtractionOfGaussianFlags is an open roadmap PR.
  - Parts I and II are blocked design jobs, not in the merge order. InternalWeakCurves is held by
    the operator for a re-plan, so its ids (C2) could change: the design must re-read them at the time
    it writes.
  - Until each supplier is a content PR, section checks report its ids as UNRESOLVED. That is
    sequencing, not a defect. Use the bare form at the package stage (C2), and hold the package
    until the suppliers are PRs.
  - No headline is statable at the pins (C10).
- **R2, the addition's id.** Two pending additions claim GraphConnectivityAndFlows 4.5. A1 takes
  the next free id at packaging; the design names it as "GraphConnectivityAndFlows Layer 4 (its
  section on concave functions of monotone modular maps)" until then.
- **R3, relative T1 in 4.6.** 4.6(a) and what depends on it rest on two cited statements whose routes
  are outlines at their owners: HyperfiniteLengthCategoriesPartV 4.15(c) and InternalWeakCurves 2.6(c).
  If either owner changes its statement, 4.6(a) must follow (C9).
- **R4, the edition.** Filed against the December 19 edition of M1 and the library at commit 25d68c0.
  InternalWeakCurves' hold mentions a re-plan onto a later edition. If this family is re-planned,
  the MW/Kite and MW/Desk files may move. The manifest pins the commit, so the locators stay valid for it.
- **R5, length and exactness.** The routes of 2.3(c) (the scaling argument for Δ ≤ₐ_b 0) and 3.5(b)
  (six steps) are long. The design keeps every displayed inequality. The closing section's
  comparisons with M1 are detailed, and the design keeps them exact at the pages of C3.
- **R6, unrefereed sources.** M1 and the library are machine-written and unrefereed. Triage checked
  every route independently against the suppliers (report). The library is never a route input.
