Verdict: part-ii
Name: SmoothedRampStatesPartIII
Base: SmoothedRampStates
Owner: none

# Smoothed ramp states, Part III: recodings of packets by level-preserving row permutations, equivalence up to a tiny distance, fuels with baselines and swings, averages over actors, placement data and ray laws of an archive, towers of budgets, and horns with the laws required of states over tiles

## Scope

This is Part III of SmoothedRampStates. The filed text (`packages/SmoothedRampStatesPartIII/filed.md`,
board issue #47025) is the specification. The report
(`reports/TARGET-SmoothedRampStatesPartIII.md`) records the searches and the clause-by-clause checks.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I (base) | SmoothedRampStates | design #48013, held by the operator; triage brief on the board |
| II | SmoothedRampStatesPartII | design #48015, held by the operator; triage brief on the board |
| III | this roadmap | target #47025 |
| IV | SmoothedRampStatesPartIV | target #47430, available |
| V | SmoothedRampStatesPartV | target #47528, available |
| VI | SmoothedRampStatesPartVI | target #47626, available |

**Why `part-ii`.** The filing continues the family in the same direction. It uses SRS I's budgets,
brief and terse elements, capture, folds on trees and readings, and SRS II's temperature, demand,
profile sums, shapes, insets and schemas. It restates none of them. It starts where SRS II stops:
SRS II builds the ramp's schedule and channels, and this part states the laws asked of the states
that later parts build. Its consumers (SRS IV–VI, PresentationsOfRampStates I and III) cite it by
name and filed section.

**Not a merge, not a duplicate** (report, "Consolidation" and "Ownership"):

- No open target or design plans routes, shift-and-row recodings, ≈_g, fuels, baselines, swings,
  Ear(E), placement data, songbooks, ray laws, towers of budgets, horns or pots. Every other target
  that names one of them cites this part for it. The 26 library files this filing restates or uses
  are restated by no other target. Three other targets name some of these files, but only to cite
  them: PresentationsOfRampStatesPartIII lists Hearth/Fuel.lean among files it does not restate,
  SRS V cites Clay/Horn.lean and Clay/Knob.lean as this part's, and the SRS I triage uses
  Clay/Budget.lean only for its own §4(b).
- SimultaneousVerticalRestrictionPartIII (design #47998) has a nearness of flags through nd, its
  1.1 (library "Hazy"). Its brief (C11) already records that relation as the reading of filed §2 at
  unit points: a comparison, not a shared theory.
- The roadmap greps over main and the open pull requests found no owner of any of these objects
  (report). The pinned libraries have only the ordinary pieces named under Suppliers.

**What this roadmap owns** (filed §§1–15; §16 has no status):

- §1: routes (permutations of rows that keep the level); the maps they induce on letters, packets,
  registries and actors, with the four intertwining laws; shift-and-row permutations of packets,
  closed under products and inverses, with the product formula; their internal form.
- §2: X ≈_g Y for points of an arena object (val d(X, Y) tiny at g), and its stability under the
  arena operations, isomorphisms, d, norm, π, tr, d₁, owe and tail.
- §§3–5: fuels (a single (r, t) or a pair (r, t; s, u)) ordinary and internal, shift, rename, folds
  and totals; the baseline β(r) = −W·log λ_r(0)/2 of a row, nominal sums, debits and base(f);
  swings and their size σ(f, g).
- §§6–7: a legal residue family lies between two of its values in average, and averages over the
  actors split as a fourfold iterated average, with Ear(E) = Reel(E) and the bijection at.
- §§8–10: kernel relations and transport of partitions; placement data on an archive (its volume
  view Z(z), inks, casts, place, and the invariant inks light, dark, beacon, mask, ignition); the
  five states R, R⁻, M, M_h, S; agreement in mean square; the partial code code_h; songbooks and
  the ray laws (R1)–(R11).
- §§11–12: uniform briefness of the scale constants, the job and the rack; terseness of the rack's
  types and of their elements; towers of budgets, and the song, normal and wide budgets.
- §§13–15: temperatures on Button(E) with α, vol, loud, audible and soft; keys, chips, chip fields,
  coats, sheets, stripes and the push; iterated midpoints and moved(p); horns (H1)–(H11), the voice
  and the twist; pots, their states and the target (laws (b)–(e) of §15). The target is a
  statement (a definition with no proof claim); a later part proves it (Consumers).

**What it does not own.** Everything in the filed paragraph "Owned elsewhere", cited at the ids of
C2. The universe, transfer, legality and packing are HLC I's. Scales, R_G, avg, extrema, the Q_i and
internal permutations are HLC II's. Arenas, hinge functionals, views and packets/sew/relay are
HLC VI's. Embeddings, isomorphisms and box stock are RSI I's. The rack, packets, the radio,
advance/observe/pack, actors, moves and archives are RSI II's. Gaussian hinges and temperatures are
EGF I's. Budgets, briefness, capture, folds and readings are SRS I's. The temperature Θ, demand,
profiles, shapes, insets and schemas are SRS II's. Rates and blocks are STF II's, closeness STF I's,
∼ STF V's, orthogonal shapes, dilations and realization FSG I's, and Z(z) is SVR II's. No placement
data, songbook, horn or pot is constructed here.

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, ids.** Five open targets cite this part by filed §N(x):
  - SRS IV cites §2 and §2(c);
  - SRS V cites §§7, 13(b), (c), 14(a), (c), (d), "§14 and its Check" and §16(b);
  - SRS VI cites §2, §2(c) and §13(c);
  - PresentationsOfRampStates cites §2(c), for a comparison;
  - PresentationsOfRampStatesPartIII cites §3 and §3(a)–(d).

  So section N has minor id N, every clause letter is kept, and so are the labels (R1)–(R11),
  (H1)–(H11), the Definitions of §§8 and 15, and each section's Check. The filed order is consistent
  with the dependencies: each section needs only earlier ones.
  - §§4 and 5 need §3.
  - §7 needs §6.
  - §8 needs §§1 and 7.
  - §9 needs §§2 and 6–8.
  - §10 needs §§7–9.
  - §13 needs §7.
  - §14 needs §§7, 12 and 13.
  - §15 needs §§2–5, 7–10 and 12–14.

  A layering by the mathematics that keeps the ids:
  - Layer 1, *recodings by level-preserving row permutations and equivalence up to a tiny distance*:
    1.1–1.2.
  - Layer 2, *fuels, baselines and bounded clock changes*: 2.3–2.5.
  - Layer 3, *averages over actors*: 3.6–3.7.
  - Layer 4, *placement data, the five states and the ray laws of an archive*: 4.8–4.10.
  - Layer 5, *description bounds and towers of budgets*: 5.11–5.12.
  - Layer 6, *horns and the laws required of states over tiles*: 6.13–6.15.

  Filed §16(a) becomes "Downstream consumers" and §16(b) "Relation to the manuscript". SRS V cites
  "§16(b)", so say there that it is filed §16(b). The Conventions carry the table "filed §N(x) ↦
  L.N(x)" once. New clauses take the next free letter of their section: G1 is 1.1(e), G2 is 1.2(d).
- **C2, supplier ids.** The filing cites its suppliers in the family's §N numbering. Translate each
  citation once, to the ids in the Suppliers table. Every translated id was read where it stands
  and holds what the filing cites. SRS I and SRS II have fixed ids only in their briefs (minor id =
  filed number); cite them by those, and write "SmoothedRampStates plans" until their designs are
  written.
- **C3, words that clash.** Rename each once in the Conventions, mention the filed word, and keep
  the words consumers cite.
  - *route* (§1, a level-preserving permutation) collides with the heading "Route" of every
    section. Write "row route", or keep "route" and head the proofs "Proof route".
  - *seed*: S(b) and S of §§9, 15 against the seed s_b of a budget (SRS I 1.1), used in §12 of this
    part.
  - *beacon*: the ink map and the sheet map of §§8, 15 against SRS II 4.10(c), where the beacon is a
    tagged marker channel.
  - *mask*: mask(h) of §§8, 15 against the rack type Mask (RSI II 1.3(a), used in §11(c)) and SRS II's
    mask parameter P(t).
  - *chip*: the data (a key with an ear, §13(b)) against the horn's map chip of (H8).
  - *σ*: σ(f, g) of §5 against σ(v, w) of EGF I 2.6 (used in §13) and SRS II's σ(s).
  - *W*: W = U^1024 against the point W of §2.
  - *H*: entropy H(X) against the horizon H (HLC II 1.2).
  - *cast* against real casts (STF I 2.10). *Light* against light sets (HLC II 4.12(a)).
  - *Sheet* against the sheets of RestrictionSpacesOfStationsPartII and EGF I 3.12.
  - *Swing* against the swing of CalibrationOfShiftedHeightPartII and FrobeniusShearsOnGridsPartV.
  - *Horn* against SimultaneousArithmeticRealizationPartV 5.22 and ExtractionOfGaussianFlagsPartV
    (Horn(·, ·, ·)).
  - *Twist* against twist defects (IndexBoundsOnSubquotients).
  - *Wreath product*: §1 uses `TauCeti.PermSubgroupWreathProduct` (routes acting on rows). RSI II
    2.7(c) uses `TauCeti.WreathProduct` (paints by tiles) for moves. These are two different groups.
- **C4, checks of the filed text.** Every statement checks out as written (report). Points to carry:
  - §4(a), route: "primeLog ≼ 1" is RSI II 1.3(c), not HLC II §14(b). Only W ≺ J is HLC II 5.14(b).
    Both are on the Needs line.
  - §9(b): the seed S is a place, so it already has box visor (4.8(b)). The filed "box 2·visor" is
    weaker and true; keep it, and say that the five states all have box visor.
  - §14, Check: by (H4) at v = w = 0, every horn lives on an object of weight m(V) = 1. Keep this
    Check. The later construction on Z(z) (§16(a)) therefore needs the volume view Z(z) to have
    weight 1 (HLC VI 3.10: volume unit = dim X(hi)). That is the consumer's concern, not a defect
    here.
  - §1(c), route: closure under inverses goes through finiteness of Packet (p⁻¹ = p^(n−1)). The
    semidirect product gives it with no finiteness (G1). Either route is fine; G1 records the
    general one.
- **C5, statuses.** Keep the filed statuses.
  - Every deduction through §15 is T1.
  - §§8, 10, 14 and 15 are definitions (hypotheses with no instance here), and §15(f) is a
    statement, not proved here.
  - Three inputs are T2 at their owners:
    - packing of plots (HLC I 4.12(b), an outline there), used in §§9, 14 and 15;
    - capture (SRS I 1.4(b)), T1 from the Book at T2, used in §12;
    - the arena of views (HLC VI 3.9), T1 from items at T2, holding Z(z) in §§8–10.

  The "written here" items keep that mark:
  - the product formula of §1(c) and the formula for log λ_r(0) in §4(a);
  - the identifications with Mathlib's Euclidean norm (§5(a)), kernel of a function (§8(a)) and
    Hamming distance (§14(b));
  - the comparisons with the library's wreath product (§1) and with SRS I's folds (§14);
  - the Checks.
- **C6, `Suggested.lean`.** The internal headlines are transfers along HLC I's stage-system
  ultrapower, which the pins lack. This covers §§1(d), 2, 3(b)–(d), 4, 6, 7, 9–12 and the horn and
  pot of §§14–15. The ordinary statements beneath them can be stated against the pins with simple
  definitions:
  - G1;
  - the ordinary fuels of §3(a) over any row type, with shift, fold and total and the ordinary
    forms of §3(c), (d);
  - the ordinary swings of §5 for real cap C and T > 0, with σ through `EuclideanSpace.norm_eq`;
  - the coding lemma of the route of §12(b): every finite set of naturals is the decoded list of
    some natural (`Encodable.encodek`, `List.encodable`);
  - the identification of §14(b): the normalised Hamming distance of a permutation to the identity
    is its moved-point norm over the cardinality (`hammingDist`,
    `Equiv.Perm.hammingDist_eq_movedNorm`).

  §1(a)–(c) on the rack itself wait for RSI II's Lean. No sorry'd data and no `set_option`.
- **C7, locators.** The filing's "l." numbers are positions in the filer's own extraction, not
  locators. Cite the manuscript by number and printed page (Sources). Cite the library by path and
  declaration name, not by line.

## Final targets

The ids are those of C1. Each filed headline stays a final target as filed. Definitions are those
of the filed sections. Library locators: RC = lean/OAI/NumberTheory/RankCircuits, Osc =
lean/OAI/NumberTheory/EllipticRank/Oscillator.

1. **Recodings by routes** (filed §1(b), (c); 1.1(b), (c); RC/Marker/Route.lean: Route, rebox, inbox,
   pile, router, modulate_apply, advance_conj, observe_router, router_shift, Binned, pile_mul,
   binned_advance, Binned.mul, Binned.inv). Let r be a rack, E an environment and u a job of E, and
   let g be a route.
   - (b) The four laws hold:
     - modulate(x, b)(g_R z) = g_L(modulate(x, b)(z));
     - advance(g_R z)∘g_P = g_P∘advance(z);
     - the observation of g_A(a) is hear(g_P) of the observation of a;
     - if g_R(x(b)) = y(b) for every tile b, then g_A∘actorShift(x) = actorShift(y)∘g_A.
   - (c) Routes form a subgroup of Perm(Row), with 1_P = 1 and (gh)_P = g_P·h_P. The permutations
     advance(x)·g_P are closed under products and inverses, with
     (advance(x)·g_P)·(advance(y)·h_P) = advance(x + g_R y)·(gh)_P.
2. **Equivalence up to a tiny distance** (filed §2; 1.2(a)–(c); RC/Flags/Near.lean: Near, refl,
   symm, trans, weaken, eq, add, smul, seg, clip, iso, d, norm, norm_mod, norm_sq, d_sq, pair_one,
   pair, tr, d₁, owe, tail). Let V be an object of an arena at G and g any scale.
   - (a) ≈_g is an equivalence relation, decreasing in g, and equality once G ≤ g.
   - (b) ≈_g is a congruence for +, for a• with val a moderate at g, for seg, for clip and for
     isomorphisms onto an arena at G.
   - (c) The filed tiny-difference statements for d, norm, norm², d², π (with their moderateness
     hypotheses), tr, d₁ and owe (when val m(V) is moderate), and tail (with no condition).
3. **Fuels** (filed §3(c), (d); 2.3(c), (d); RC/Hearth/Fuel.lean: OK.cap, has_first, shift_zero,
   shift_shift, uses_shift, has_shift, fold, legal_fold, total, total_mono, total_congr,
   total_shift). These are the clauses of (c) and (d) as filed, including legality of folds when the
   value type carries a law.
4. **Baselines and nominal sums** (filed §4(a)–(c); 2.4; RC/Mac/Base.lean: stageBase_bounds,
   stageBase_congr, stageBase_drop, demand_stageBase, nominal_bounds, nominal_shift, debit_nominal,
   legal_base, base_shift, base_pair).
   - (a) log λ_r(0) = −log master + 6·v(i)·log step + log boost(h) and 0 ≤ β(r) ≤ J^9.
     β(r) − β(s) = 3·W·log step for one level step at the same Boolean.
     |A_r(t)/2 − β(r)| ≤ W^5 for |t| ≤ clockCap.
   - (b) 0 ≤ Nom(f) ≤ J^10, Nom(shift(f, a)) = Nom(f), and |Deb(f)/2 − Nom(f)| ≤ 2·W^5 for
     admissible f.
   - (c) base(f) = res Nom(f) is legal, shift-invariant and additive over the entries of a pair.
5. **Swings** (filed §5(b); 2.5(b); RC/Mac/Swing.lean: sigma_symm, sigma_self, sigma_nonneg,
   Swing.symm, OK.swing, Swing.uses, Swing.sigma_bound). σ is symmetric, nonnegative and 0 on the
   diagonal. Swings are symmetric and reflexive on admissible fuels, keep the rows, and have
   σ(f, g) ≤ 10T. The filing states this over ℝ for any cap C and T > 0, and internally at
   clockCap.
6. **Averages between extreme values** (filed §6; 3.6; Osc/Sandwich.lean: ravg_trap, ravg_tiny,
   ravg_near). Let I be internally finite, nonempty and testable, and f : I → R_g legal. Then
   f(i) ≤ avg f ≤ f(j) for some i, j. For a ≤ g, tininess and =ₐ x at a pass from the values to the
   average.
7. **Observations of actors and iterated averages** (filed §7(b), (c); 3.7; RC/Lantern/Perusal.lean:
   hitEar_mul, hitEar_one, hitEar_inv, seen_satActor, seen_actorShift, seen_moveActor;
   RC/Tunnel/Cast.lean: ravg_actor, ravg_seen, tiny_actor).
   - η is a homomorphism, at is a bijection onto the actors, and the shift and move laws hold for
     ear.
   - avg over actors = avg_b avg_ρ avg_e avg_ω, with its tile–ear form and the tininess transfer.
8. **Kernels, placement data and the five states** (filed §§8(a), (c), 9(b)–(d), 10(c); 4.8–4.10;
   RC/Tunnel/Printer.lean: Sends, Printer, d_enact, box_enact; RC/Lantern/Seed.lean: legal_ray,
   box_ray, box_seed, ray_congr, back_congr, near_enact; RC/Lantern/Rays.lean: partialCodon_iff,
   Songbook, PrinterOK, ray_sq).
   - Equivalent readings have equal kernels. Places have box 2·visor.
   - The five states are legal and boxed, and equivalent readings have equal rays.
   - Agreement in mean square of the inner families gives place x ≈_pS place y.
   - code_h(p) = code_h(q) iff the marks agree and the bits agree off h.
   - Under the ray laws, val norm(R(X))² =ₐ W·H(X) at pS for thin X.
9. **Uniform description bounds** (filed §11; 5.11; Osc/BaseBrief.lean: brief_Qbits … brief_rack,
   terse_info, terse_card, terse_Level … terse_Packet, bit_card_bound). The constants, job(E), the
   radio configuration and the rack are brief for every budget. Every element of a terse
   internally finite type of level 0 with info moderate at QS_30000 is terse. The fifteen listed
   types and their elements are terse.
10. **Towers of budgets** (filed §12(b), (c); 5.12; Osc/Clay/Budget.lean: dice, Tower, tower, song,
    terse_song, normalBudget, song_normal, wideBudget, normal_wide, briefly_info, broad_info).
    - If idx ≤ Q_i/2, Q_i is not moderate at q_b and q_b ≤ QS_j, a tower over b with count Q_i
      and scale QS_j exists.
    - The song, normal and wide budgets satisfy terse ≤ song ≤ normal ≤ wide, with the small-type
      criterion of SRS I 1.3(d) at the normal and wide budgets.
11. **Horns and pots, defined** (filed §§13–15; 6.13–6.15; Osc/Clay/Knob.lean, Osc/Clay/Horn.lean,
    Osc/Clay/Twist.lean, Osc/Clay/Glost.lean: Horn, voice, twist, Pot, Rays, Sings, Chimes, Costed,
    Glossy, Glost). These are definitions: horns (H1)–(H11) and pots with their states. The voice
    and the twist are legal (T1). The target is §15(f): some pot for the horn satisfies the ray laws
    (b), the recoding laws (c), the motion laws (d) and the cost laws (e). It is stated here and
    proved in a later part (Consumers).

**General final targets** (written here, beside the filed ones):

- **G1, shift-and-row recodings as the image of the wreath product** (general form of filed §1(c),
  new clause 1.1(e)).
  - Let ι be a type with a map level : ι → L. The routes are the stabiliser of level under the
    action of Perm ι on maps ι → L by precomposition with the inverse: Mathlib
    `MulAction.stabilizer` for `arrowAction`, a subgroup Q.
  - Let D be a group, H a group, f : (ι → D) →* H and k : Q →* H. Suppose
    k(g)·f(x)·k(g)⁻¹ = f(x∘g⁻¹) for all g and x.
  - Then (x, g) ↦ f(x)·k(g) is a group homomorphism from `TauCeti.PermSubgroupWreathProduct` D Q ι
    to H: Mathlib `SemidirectProduct.lift` for `mulAutArrow`.
  - Its range, `MonoidHom.range`, is exactly the set of the f(x)·k(g). So that set is a subgroup,
    with no finiteness assumed.
  - Filed §1(c) is the case ι = Row, D = Multiplicative(Col → G_d), H = Perm(Packet), f = advance
    and k(g) = g_P, the hypothesis being the second law of (b). The filed route through finiteness
    of Packet stays valid.
- **G2, nearness in a pair-law cone over an ordered field** (general form of filed §2, new clause
  1.2(d)).
  - Let P be a pair-law cone over an ordered field K with square roots (HyperfiniteLengthCategoriesPartVI
    0.17–0.20). Let A be a convex subring of K and 𝔪 its maximal ideal
    (ValuationsOfOrderedFields §2.3). Write X ≈ Y when d(X, Y) ∈ 𝔪.
  - Then (a)–(c) of filed §2 hold with "moderate" read as "in A" and "tiny" as "in 𝔪". "Decreasing
    in g" reads: for convex subrings A ⊆ A′ (so 𝔪′ ⊆ 𝔪), X ≈′ Y gives X ≈ Y. If 𝔪 = 0, ≈ is
    equality.
  - The route is the filed one. It uses only the inequalities of HyperfiniteLengthCategoriesPartVI
    2.6(a), (c)–(e) and 2.7(c), read in Layer 0 there, and the ideal and convexity properties of 𝔪.
  - Filed §2 is the case K = R_G (the field of the arena, HyperfiniteLengthCategoriesPartVI 1.1),
    A = {x : val x moderate at g} and 𝔪 = {x : val x tiny at g}. This A is a convex subring of R_G
    with maximal ideal 𝔪 (HyperfiniteLengthCategoriesPartII 1.2(d), 2.6(a)). For G ≤ g, 𝔪 = 0
    (HyperfiniteLengthCategoriesPartII 2.6(a)), which is the last clause of filed §2(a).

## Suppliers

None of these is on main. Each id was read where it stands (report, "Supplier ids").

| Supplier | Status | Filed citation → id |
| --- | --- | --- |
| SmoothedRampStates (SRS I, base) | design #48013 held; triage brief; not in ORDER | §1(a)–(g) → 1.1; §2(g) → 1.2(g); §3(c)–(f) → 1.3(c)–(f); §4(b), (c) → 1.4(b), (c); §5(a), (d) → 2.5(a), (d); §7(a) → 2.7(a); §8, 8(b) → 3.8, 3.8(b) |
| SmoothedRampStatesPartII (SRS II) | design #48015 held; triage brief; not in ORDER | §1 → 1.1; §3 → 1.3; §7(b), (d) → 2.7(b), (d); §8(c) → 3.8(c); §10(b) → 4.10(b); §13(c) → 5.13(c); §14 → 5.14 |
| HyperfiniteLengthCategories (HLC I) | accepted board design; ORDER 530 | §5 → 2.5; §6(b) → 3.6(b); §8(c) → 3.8(c); §§9–11 → 4.9–4.11; §12(a), (b) → 4.12(a), (b) |
| HyperfiniteLengthCategoriesPartII (HLC II) | accepted board design; ORDER 528 | §1 → 1.1; §2(d) → 1.2(d); §6(a), (b) → 2.6(a), (b); §7(b), (c) → 2.7(b), (c); §8(e) → 3.8(e); §12(d) → 4.12(d); §14(a)–(f) → 5.14(a)–(f) |
| HyperfiniteLengthCategoriesPartVI (HLC VI) | accepted board design; ORDER 534 | §1 → 1.1; §2 → 1.2; §5(a), (d), (e) → 2.5; §6(a), (c)–(e) → 2.6; §7(c) → 2.7(c); §§9, 10 → 3.9, 3.10; §13(e) → 4.13(e); for G2, 0.17–0.20 |
| RestrictionToSynchronizedIntervals (RSI I) | open roadmap PR #9486; ORDER 644 | §2(b), (c) → 1.2(b), (c); §6(a) → 2.6(a) |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package; ORDER 656 | §2 → 1.2; §3(a)–(e) → 1.3(a)–(e); §4(a)–(d) → 1.4(a)–(d); §5(a)–(c) → 1.5(a)–(c); §7(c), (d) → 2.7(c), (d); §11(c) → 3.11(c) |
| EllipticCurveEnvironments (ECE I) | open roadmap PR #9292; ORDER 93 | §13(c) → 4.13(c) |
| ExtractionOfGaussianFlags (EGF I) | board package and open PR; ORDER 627 | notation → Conventions ("Temperatures"); §2(a), (b) → 1.2(a), (b) (htail, rtail); §6 → 2.6 (σ(v, w)) |
| SimultaneousTranslatedFlags (STF I) | design #47923 held; triage brief | §11(c) → 2.11(c) (close at G) |
| SimultaneousTranslatedFlagsPartII (STF II) | design #47953 held; triage brief | §3(a), (c), (e), (f) → 1.3 (τ, boost, depthRate, unitRate, axisRate); §4(a), (b) → 1.4(a), (b) |
| SimultaneousTranslatedFlagsPartV (STF V) | design #47996 held; triage brief | §2, 2(a) → 1.2, 1.2(a) (T and ∼) |
| FrobeniusShearsOnGrids (FSG I) | design #48003 held; triage brief | §1(b), (c) → 1.1(b), (c) (orthogonal, dil); §3(b), (c) → 1.3(b), (c) (Φ(s, b), realizes) |
| SimultaneousVerticalRestrictionPartII (SVR II) | design #47947 held; triage brief | §16, Definition (1) → 3.16, Definition (1) (Z(z)); §16(a) → 3.16(a) |
| ValuationsOfOrderedFields | open roadmap PR; ORDER 527 | for G2 only: §2.3 (convex rings, maximal ideals) |

The filing's Mathlib and Tau Ceti declarations exist at the pins, at the files and lines it gives
(report, table):

- **Mathlib:**
  - `Equiv.prodCongr`, `Equiv.arrowCongr`, `pow_orderOf_eq_one`, `orderOf_pos`,
    `SemidirectProduct.mul_def`;
  - `Real.log_exp`, `Real.log_mul`, `Real.log_div`, `Real.log_pow`, `Real.log_zero`,
    `Real.log_nonneg`, `Real.log_le_self`, `Real.log_le_log`;
  - `EuclideanSpace.norm_eq`, `Setoid.ker`, `Encodable.encodek`, `List.encodable`,
    `Nat.card_le_card_of_injective`, `hammingDist`.
- **Tau Ceti:**
  - `TauCeti.PermutationWreathProduct`, `TauCeti.PermutationWreathProduct.mul_left`,
    `TauCeti.PermSubgroupWreathProduct`;
  - `Equiv.Perm.movedNorm`, `Equiv.Perm.movedNorm_apply`, `Equiv.Perm.hammingDist_eq_movedNorm`.
- **For G1:** Mathlib `SemidirectProduct.lift`, `SemidirectProduct.lift_inl`,
  `SemidirectProduct.lift_inr`, `mulAutArrow`, `arrowAction`, `MulAction.stabilizer`,
  `MulAction.mem_stabilizer_iff`, `MonoidHom.range`.

**Additions.** The filing asks no supplier for an addition. Every object it lists as owned elsewhere
was found where it says, with the content it cites.

## Consumers

- **SmoothedRampStatesPartIV** (#47430): §§2, 2(c), for equivalence up to a tiny distance, applied
  to (X, Y) and (Y, X).
- **SmoothedRampStatesPartV** (#47528): §§7, 13(b), (c), 14(a), (c), (d), the Check of §14, and
  §16(b). It takes Ear(E), chips, coats, sheets, stripes, the push, rounds and D = Qbits_1200000,
  iterated midpoints, horns and the voice.
- **SmoothedRampStatesPartVI** (#47626): §§2, 2(c), 13(c).
- **PresentationsOfRampStatesPartIII** (#47658): §§3, 3(a)–(d), for fuels, admissibility, shift and
  totals.
- **PresentationsOfRampStates** (#47431): §2(c), compared only.
- **SimultaneousVerticalRestrictionPartIII** (#47998): its 1.1 compares its flag nearness with §2
  (its C11).
- **The later construction.** Filed §16(a) names the collection's proof of §15(f) for every horn in
  an arena with box stock, in particular on Z(z) (Osc/Gaze/Final.lean: Horn.fire, glost). Its files
  (Osc/Gaze, Osc/Track, Osc/Trial) are restated by no filed target yet. It is a future consumer of
  §§14–15.
- End goals, through the family: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, stated given
  named inputs.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math, commit 25d68c0,
  file paper.pdf. Apache-2.0, author-page, certified; recorded in `sources.toml`. Printed pages
  equal page positions (running heads read). It is compared only (§16(b)):
  - Definitions 4.39–4.41, p. 170;
  - Definitions 4.42–4.44 and Theorem 4.45, pp. 171–173 (its parts 1, 2 and 3 begin on pp. 171,
    171 and 172);
  - Definition 4.46 and Lemma 4.47, p. 173; Definition 4.48, p. 177;
  - Definitions 4.67 and 4.68, p. 205; Definition 4.69, p. 206; Definition 4.72, p. 207;
  - §4.7.2.5, p. 224; Definition 4.85, pp. 225–226.
- **OAI26lib.** The formal library in the same repository, folder lean/OAI/NumberTheory, commit
  25d68c0. Apache-2.0, author-page, certified; keyed by EllipticRank/Oscillator/Clay/Glost.lean.
  - Restated files:
    - RankCircuits: Marker/Route, Flags/Near, Hearth/Fuel, Mac/Base, Mac/Swing, Lantern/Perusal,
      Tunnel/Cast, Tunnel/Printer, Lantern/Seed, Lantern/Rays;
    - EllipticRank/Oscillator: Sandwich, BaseBrief, Clay/{Budget, Knob, Horn, Twist, Glost}.
  - Used: RankCircuits/Leaf/Pairing, Marker/{Linear, Dilation, Realizes}, Ramp/{Beacon, Sum};
    EllipticRank/XTR/{Cert, Tape}; Oscillator/Gaze/Final.
  - All 26 were read through the sources service. None contains `sorry`, `axiom`, `admit` or
    `native_decide`. All have the same blob at the repository's head 0364b3e (the December 25
    update). Cite them by path and declaration name.
- No other paper or book is needed. Every text is readable, so no reference is requested.

## Risks

- **R1, the operator's hold on the family.** The designs of the base (SRS I #48013), of SRS II
  (#48015) and of STF I, STF II, STF V, FSG I, SVR II and QEP I are held. The family is being
  re-planned to follow the collection's December 25 proof for abelian varieties over number fields.
  This part follows the December 19 manuscript. Its library files are unchanged at the December 25
  head, but its design job will likely be held in the same way. The ids of the held suppliers are
  those of their triage briefs only.
- **R2, board-only suppliers.** HLC I, II and VI and RSI II are accepted board designs or packages,
  and RSI I, ECE I and EGF I are open pull requests. Nothing is on main. Cite the board-only
  suppliers by their design ids, unsigned on Needs lines until they have content pull requests, as
  the family does.
- **R3, T2 inputs.** Packing of plots (HLC I 4.12(b)), capture (SRS I 1.4(b), from the Book) and the
  arena of views (HLC VI 3.9) are T2 at their owners. §§8–10, 12, 14 and 15 are T1 only relative to
  them.
- **R4, `Suggested.lean`.** The internal headlines and the target are not statable at the pins (C6).
  The acceptance test covers G1 and the ordinary forms of §§3, 5, 12 and 14(b) only.
- **R5, vocabulary.** The collection's words (route, seed, beacon, mask, chip, sheet, horn, twist)
  collide inside this part, with SRS I and SRS II, and with other roadmaps (C3). A reader will
  confuse them unless each is renamed or flagged once.
- **R6, sources.** The manuscript and the library are machine-written and unrefereed. Every
  statement is restated and checked here (report). The manuscript's statements have no status and
  are compared only.
- No foundation lies far above the library. The ordinary content needs finite groups, semidirect
  products, logarithms and finite sums. The internal content is transfer along the family's
  framework.
