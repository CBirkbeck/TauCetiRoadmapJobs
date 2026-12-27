Verdict: part-ii
Name: InterpolationByReferenceFlagsPartV
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part V: sockets at one prime and the capture inequality, refunds and signals of an output, links and the polarization price, packing, and the sums through a pool and along pairings of slots

Filed as board issue #46375. The filed text (`packages/InterpolationByReferenceFlagsPartV/filed.md`)
is the specification, and the design reads all of it; it agrees word for word with the issue as it
stands. This brief records the verdict. It binds the design to the conventions C1–C12 and to the
general targets G1–G2 below. The report
(`reports/TARGET-InterpolationByReferenceFlagsPartV.md`) records the searches and the checks. Every
filed `file:line` Source position (twelve library files) lands on the declaration it names. Every filed route was
re-derived against the library and holds. No filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | target #46008 triaged `design`; DESIGN #47862, blocked; supplier |
| II | InterpolationByReferenceFlagsPartII | target #46158 triaged `part-ii`; DESIGN #47900, blocked; supplier |
| III | InterpolationByReferenceFlagsPartIII | target #46240 triaged `part-ii`; DESIGN #47929, blocked; supplier |
| IV | InterpolationByReferenceFlagsPartIV | target #46374, claimed; its brief (`part-ii`) is drafted but not yet on the board; supplier |
| V | this roadmap | target #46375 |
| VI | InterpolationByReferenceFlagsPartVI | target #46420, available; consumer (the sweep through pools) |
| VII | InterpolationByReferenceFlagsPartVII | target #46490, available; consumer (states the interpolation theorem) |
| VIII | InterpolationByReferenceFlagsPartVIII | target #46622, available; consumer (proves it) |

**Why `part-ii`.** The filing is the fifth of eight parts of one roadmap. Part I's brief (its C3)
fixes the eight parts, and this filing's description of the family agrees with them. This part
continues the family in its own direction. Part IV builds the randomized threshold sweep and its
outputs. This part reads an output through maps from the cuts of a slot into a common object. It
then bounds what those maps show by expected refunds at one prime. Parts VI–VIII consume these
bounds by their filed ids. It cites Parts I–IV by their ids and restates none of their objects. No
earlier part cites it, so the supply runs one way.

**No merge, not a duplicate** (report §§2–3).
- *Same family.* Parts VI, VII and VIII cite this part by its filed ids and restate nothing of it.
  Parts I–IV list it as a consumer.
- *StabilityCriterionForTranslations* (#47513, open target) §1 has a related statement: weights on
  intervals with disjoint interiors, for a function monotone up to errors tiny at a scale g, and
  hyperfinite families light at G. Its Relation says that this part's filed §7(a) is its exact case
  g = G. That is one shared lemma, not a shared theory, so there is no merge. C9 settles the order
  and the ownership.
- *HorizontalLengthAndPrimeStencils* 1.1(e) (the integration lemma) bounds weighted increments by
  coverage. At a shared endpoint both weights count, so it does not give packing for touching
  intervals. It is a neighbour, compared only.
- *ObstructionToMixing* (#9253) 0.29 is a packing inequality for relative ranks in a lattice, a
  different object. *MatroidOptimization* on main uses "packing inequality" for independent sets.
- *No roadmap, pull request, board package or library* has sockets, the capture inequality, arcs
  with synchronised feeds, refunds split by prime, frames, probes and signals, links with the two
  credit sums, the polarization price of two templates, families of sockets or of pairings, or
  systems of pairings. No other package restates a file of the library folder SQ/Route. The one
  general fact here that the libraries lack is G1 below; the report says what was searched.

## Conventions and corrections (binding)

- **C1. Section ids.** The family convention (Part I's brief C1; Parts II and III, C1) is "item L.k
  = filed §k, clause letters and numbers kept". The layers are named by their mathematics. The order
  is forced: 1.2 uses 1.1; 2.3 uses 1.1; 2.4 uses 1.1 and 2.3; 3.5 uses 1.2 and 2.3; 3.6 uses 2.4;
  4.7 uses 1.1, 2.3, 2.4 and 3.6; 4.8 uses 1.2 and 4.7; 5.9 uses 1.2, 2.4 and 3.5; 5.10 uses 2.3,
  3.5, 4.7, 4.8 and 0.11.
  - Layer 1, sockets at one prime: 1.1 (filed §1), 1.2 (§2).
  - Layer 2, refunds and signals of an output: 2.3 (§3), 2.4 (§4).
  - Layer 3, links and the polarization price: 3.5 (§5), 3.6 (§6).
  - Layer 4, packing and families at one prime: 4.7 (§7), 4.8 (§8).
  - Layer 5, the sums through a pool and along pairings: 5.9 (§9), 5.10 (§10).
  - So filed §1(b)(6) is 1.1(b)(6), §4(f) is 2.4(f), §5(d) is 3.5(d), §7(a) is 4.7(a) and §10(b) is
    5.10(b). Four consumers cite these ids (Consumers), so renumbering would break them.
  - The new id 0.11 (G1) collides with none and sits in a Layer 0. If a check refuses a Layer 0,
    G1 becomes the new clause 4.7(d). The Summary carries the table "filed → id" once.
- **C2. The estimate P is RankAndOrderOfVanishing 4.1, P(1/2), not "§5".** At the head of open pull
  request #7620, RankAndOrderOfVanishing 4.1 defines P(σ) (a bound on abs(θ(y) − y) by
  C·y^σ·(1 + log y)² for y ≥ 1). The fixture's field is P(1/2), as in Part I's brief (C2), Part II's
  brief (C3) and the SpecializationToCommonQuotients briefs. Its §5 is another statement (Layer 5,
  the rank bound and the joint statements). The Conventions say once that a setup carries P(1/2)
  (SpecializationToCommonQuotientsPartII 1.1). No statement of this part names it, and G2 removes it
  where it is not used.
- **C3. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Every id
  below was read at its owner (report §4).
  - HyperfiniteLengthCategoriesPartII (design accepted, order 528): §1 → 1.1; §2(d) → 1.2(d);
    §6 → 2.6; §7 → 2.7; §8(f) → 3.8(f); §11(d), (e) → 4.11(d), (e); §12(a)–(c) → 4.12(a)–(c);
    §13(a), (b) → 4.13(a), (b).
  - HyperfiniteLengthCategoriesPartIII (order 531): §8(a), (b) → 2.8(a), (b) (leakage of zones);
    §9(c) → 3.9(c); §12(b), (d) → 3.12(b), (d); §14(b) → 3.14(b); §15 → 4.15.
  - HyperfiniteLengthCategoriesPartIV (order 532): §2 → 1.2; §3(a) → 1.3(a); §4(d) → 1.4(d);
    §5(b) → 2.5(b); §7(a)–(c) → 2.7(a)–(c) (2.7(c) is the sorting inequality); §11(a)–(c) →
    3.11(a)–(c).
  - HyperfiniteLengthCategoriesPartVI (order 534): §2 → 1.2; §5(d) → 2.5(d); §10(a), (b) →
    3.10(a)–(c) (volume unit, nd, nd₁); §11(a) → 4.11(a) (products of flags).
  - RestrictionToSynchronizedIntervals (package, order 644): §12(a), (c) → 4.12(a), (c) (pocket
    scales; stations). Its PartIII (order 658): §7(d) → 1.7(d) (function types are testable at a
    pocket scale).
  - RestrictionSpacesOfStations (order 625): §5(b) → 1.5(b); §6(a), (b) → 1.6(a), (b); §8 → 2.8
    (Im_t); §11(b), (c) → 3.11(b), (c); §12(a) → 3.12(a). Its PartII (order 636): §1(c) → 1.1(c);
    §4 → 1.4; §7 → 2.7; §16(b) → 3.16(b). Its PartIII (order 637): §2(a), (b) → 1.2(a), (b).
  - SlotBundlesOfStations (brief C1: Layer 2 = 2.4–2.9, Layer 3 = 3.10–3.14, Layer 5 = 5.23):
    §6 → 2.6; §14(c) → 3.14(c); §23(d) → 5.23(d).
  - HorizontalLengthAndPrimeStencils (brief: L.k = filed §k, letters kept): §1(c) → 1.1(c);
    §3(a), (b) → 3.3(a), (b). Its PartII (brief C1: filed §N(x) = N.m, x the m-th letter):
    §1(a) → 1.1; §1(f) → 1.6; §2(a)(3), (4) → 2.1(3), (4); §2(b)(3) → 2.2(3); §2(l) → 2.12;
    §3(a) → 3.1; §3(e) → 3.5.
  - InternalWeakCurves (brief C1): §1(b) → 1.1(b); §3 → 1.3; §10(c) → 2.10(c); §12(b) → 3.12(b).
  - SpecializationToCommonQuotientsPartII (brief C2, §N(x) = N.m): §1(a) → 1.1; §1(c) → 1.3;
    §1(d) → 1.4; §1(f) → 1.6; §2(b) → 2.2; §2(f) → 2.6; §4(a) → 4.1; §4(b) → 4.2 (Soundness);
    §4(c) → 4.3; §4(d) → 4.4 (Tight; Tight (6) stays (6)); §5(b)(iii), (iv) → 5.2(iii), (iv).
  - SpecializationToCommonQuotientsPartIV (brief C1, the same scheme): §2 (rb) → 2.1;
    §2(a)(ii) → 2.1(ii); §5(b) → 5.2. Its §6(b) → 6.2 (where Tight is proved) and
    SpecializationToCommonQuotientsPartIII §4(b) → 4.2 (where Soundness is proved) are named only
    (SpecializationToCommonQuotientsPartII's brief, C6).
  - InterpolationByReferenceFlags (Part I): §1(b)(3) → 1.1(b)(3); §11(a), (b)(1), (b)(2) →
    3.11(a), (b)(1), (b)(2); §15(a)–(c) → 4.15(a)–(c); §16(a)(1), (2) → 4.16(a)(1), (2).
  - InterpolationByReferenceFlagsPartII: §6(a)(2), (c)(1), (c)(2) → 3.6(a)(2), (c)(1), (c)(2);
    §7(a) → 3.7(a); §16(c)(2), (7) → 6.16(c)(2), (7); §17(a) → 6.17(a); "Part II, Notation" → its
    Conventions.
  - InterpolationByReferenceFlagsPartIII: §2, §2(b) → 1.2, 1.2(b); §3(a), (e) → 2.3(a), (e);
    §5 → 3.5.
  - Citation forms. RankAndOrderOfVanishing has an open pull request (#7620), so it is cited
    signed. The others are board-only and take the bare form the section check accepts for board-only
    suppliers, on Needs lines and Dependencies paragraphs together. The design re-checks these forms
    against the open pull requests when it writes.
- **C4. Part IV's ids.** Part IV's brief is not yet on the board. Its triage was finishing while this
  one was written, and its draft keeps the family convention with four layers: 1.1–1.2 (§§1–2),
  2.3–2.6 (§§3–6), 3.7–3.10 (§§7–10) and 4.11–4.13 (§§11–13). Its draft lists this part as a consumer
  of exactly the ids below. Cite Part IV by these ids. If the brief that reaches the board numbers
  differently, follow it. The sections cited were read in Part IV's filing and have the content used:
  - 1.1 = §1 (sweeps; residues κ, α_i, r_i, p_i, μ_i, ν_i; radius_i a unit at g);
  - 1.2, 1.2(a) = §2, §2(a) (offsets, cell_i, the mean);
  - 2.3(b), (c)(2) = §3(b), (c)(2) (paid sheets; play_t, Hi_t, Lo_t);
  - 2.5, 2.5(a) = §5, §5(a) (outputs; t − η ≤ π(t));
  - 2.6(b)(2), (c), (d) = §6(b)(2), (c), (d) (clean Z; answers; portraits);
  - 4.11, 4.11(a) = §11, §11(a) (fl_i, ce_i, rep_i(d), ρ_t(i, d), tip_i(d) and their laws);
  - 4.13 = §13 (credit_i).
  Part IV's draft also defines sweeps over bare setups (its G1), which is what G2 here assumes.
- **C5. Statuses.** As filed:
  - 1.1, 1.2, 3.5, 3.6, 4.7, 4.8, 5.9, 5.10: definitions and T1;
  - 2.3: definitions and T1, given Soundness;
  - 2.4: definitions and T1, given Soundness except the clauses the filing marks "no class"; (d)–(f)
    and the last clause of (b) given Tight;
  - 3.5(c), (d), 3.6(a), 4.7(b) and 5.9(a): given Soundness;
  - 4.7(c), 4.8(b), 5.9(b), (c) and 5.10(b): given Soundness and Tight.
  "Given Soundness", "given Tight" make SpecializationToCommonQuotientsPartII 4.2, resp. 4.4, a
  hypothesis. A cited statement keeps its owner's status. G1 and G2 are T1 by the routes they name.
- **C6. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page. Printed pages equal page
    positions; the running heads were read on pp. 432–435 and 444–446. The pages:
    - Theorem 7.12, p. 432 (Relations of 2.4 and 5.10);
    - Definition 7.15, p. 434, and the bound of the reduced leakage by the depth of the initial bar
      at the top of p. 435 (Relation of 1.1);
    - Definition 7.22, p. 444, and Definition 7.23, p. 445 (Relations of 1.1 and 4.7);
    - the erasure as a sum over routed edges, with one projection per prime onto the direct sum
      over the disjoint source pieces, in §7.4.6, p. 446 (Relations of 1.1 and 4.7).
    The filed "l." numbers are the filer's own text lines and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder RC/SQ/Route, file
    and declaration name, never by line (unbackticked, so the gate does not read them as pinned
    names). Its names, file by file:
    - Socket: JointObj, ignite (ent), Lit, paint, flame (im), hearth (J), Lit.model, Lit.red,
      Lit.flame_le, Lit.refund, Socket, piece (pc), Lit.nested, Lit.piece_mono, Lit.piece_bounds,
      Socket.lip, mod_dim, send, left, right, take, feed, capture;
    - Arc: arcDepth, Arc, arcDepth_bounds, Arc.thick, low, high, sync (RC/Lens/HitCost: hitDepth,
      which is HorizontalLengthAndPrimeStencilsPartII 1.6's depth);
    - Reserve: carrier, coin, reserve, fund, tab, meter, capture, pot, chip_eq, credit_eq, passed,
      gain, gain_tab, gain_pot, gain_rule;
    - Witness: PaidFlag.inf, sup, shift, lag, frame, probe, clip_bound, frame_box, probe_box,
      the *_paid lemmas, copy, cover;
    - Signal: pulse (pl), ping (pg), signal (sg), frame_le, ping_le, signal_gain, signal_tab,
      signal_pot;
    - Link: Link, links, pays_link, single_link, Link.big, Link.lit, Link.arc, down, up, claim,
      capped, up_sum, down_sum_plus;
    - Polar: priceTag (price), across, strip, directional, Template, starError (err), tag_one,
      tag_le;
    - Carriage: pack, stash, Socket.stash, Carriage (a family of sockets), Carriage.dim,
      Carriage.cost, take, loss, cargo, ship;
    - Canal: Canal (a family of pairings), ratio, depth, entry, before, left, right, sync, value,
      rent, ship;
    - Pool: pool, poolH, poolL, product, signal_down, signal_up;
    - Routes: Lines (a system of pairings), towns (P_w), stop, change, partners, packing, portion,
      receipt, value, rent, ship.
    The README uses the filed words and gives the Lean names only in locators.
  - Mathlib and Tau Ceti by declaration name (C10).
- **C7. One symbol, one meaning.** The filing reuses letters across sections and with its
  suppliers. Fix each once in Conventions:
  - *a, b*: a socket, a template, the game a_q, an index of J, Λ or M; and the band ends a_s, b_s.
    *c, e*: families of sockets in 4.7, a family of pairings in 4.8 and c_e in 5.10; while *e* is
    also a draw (2.3–2.4) and an edge of E (5.10).
  - *J*: an internal type, and J_(s,p)(B, F). *M*: the sheet's second component, an argument of pc,
    and the type of 5.10. *A*: the box bound of Part IV §1, the flags of 3.6 and the templates A_a of
    5.10. *R*: a cut map, the right ends in 4.7(a), and Part IV's scale R. *T*: the targets T_i and
    Part IV's scale T. *L*: a slot and the left ends in 4.7(a).
  - *r*: the residue r_i of Part IV §1, the right end r_a of a socket, the bound r of 4.7(a), and the
    radius argument of price. *l*: a left end and the bound l of 4.7(a). *u*: an output and the
    volume unit u_X. *x*: a radial position and the sheet x. *d*: a family of draws, while the
    distance d is HyperfiniteLengthCategoriesPartVI's. *G*: the top scale, and a pocket scale in
    4.7(a). *Q* replaces the Lean's W in 1.1(c), since W is a setup scale.
  - *pot_i* (2.3) is not SpecializationToCommonQuotientsPartIV 5.2's potential pot. *price* (3.6)
    is not RestrictionSpacesOfStations 1.2's price of matrices. *loss* (4.7) is not
    SpecializationToCommonQuotientsPartII 4.3's loss(b, Z). *take*, *cargo*, *value* and *rent* are
    this part's words. *socket*, *frame*, *probe*, *signal*, *link* and *template* are the filing's
    words, each defined at first use. *pool* is Part I 4.16(a)(1)'s object.
- **C8. Recalls and instances are cited, not restated.**
  - 1.1(a)(1) is HorizontalLengthAndPrimeStencilsPartII 2.12 (station models) and
    SlotBundlesOfStations 3.14(c) read at a lit prime, with coat(p) = canon. 1.1(a)(2), (3) are
    SpecializationToCommonQuotientsPartIV 2.1(ii) with InternalWeakCurves 2.10(c) and 3.12(b) at a lit
    prime. State each as a recall, with that citation as its route.
  - In 2.4(b), the shift of a paid flag is the paid component of Part I 3.11(b)(2) (portraits
    shifted by an f-moderate number). Cite it there; the clause stays for the consumers.
  - In 2.4(b), meets and joins of paid flags at a slot good at f are the cutwise form of
    SpecializationToCommonQuotientsPartII 5.2(iii). Part I 3.11 does not state them, so they stay
    here.
  - 2.3(a)'s identities ρ_t(i, e) = Σ_p rf_t(i, e, p) and credit_i = Σ_p fund_i(p) split Part IV
    §§11, 13 by prime, through SpecializationToCommonQuotientsPartIV 2.1 (rb is the sum of the
    refunds). They are this part's statements, not recalls.
- **C9. Packing: one exact form here, the approximate form elsewhere.**
  - 4.7(a) stays as filed, with its filed route. That route is the pocket hypothesis
    (RestrictionToSynchronizedIntervalsPartIII 1.7(d)), a legal choice of maxima
    (HyperfiniteLengthCategoriesPartII 3.8(f)) and telescoping over internal subsets
    (HyperfiniteLengthCategoriesPartII 4.13(a)). It is the library's own declaration (Carriage, pack).
  - The finite form over any linear order and any ordered additive commutative group is G1 (0.11).
    5.10(b)'s fibre bound is its instance at ℝˢ and R_G, a standard finite family.
  - StabilityCriterionForTranslations §1 (#47513) states the approximate internal form (errors tiny
    at g, weights bounded by increments). It cites 4.7(a) as its exact case, and nothing in this
    family cites it. So it comes later in the merge order: a consumer by comparison (Consumers).
    This roadmap does not cite it and does not state the approximate form. Its triage should cite
    4.7(a) (and G1 for finite families) rather than define the exact case again.
  - HorizontalLengthAndPrimeStencils 1.1(e) (coverage weights) is a neighbour, compared only.
- **C10. Comparisons stay comparisons.** The filed Classification and Relation paragraphs compare
  with M1 in the author's words, with the locators of C6. They check out against the manuscript
  (report §6). These are comparisons, and no identification is asserted:
  - Tau Ceti `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo` (real intervals in [u, v] with pairwise
    disjoint interiors, proved by Lebesgue measure);
  - Mathlib `MonotoneOn.eVariationOn_eq` with `eVariationOn.sum_le` (the same bound for real-valued
    monotone maps through the variation);
  - HorizontalLengthAndPrimeStencils 1.1(e) (C9).
  5.10's route uses two Mathlib facts: `Finset.sum_fiberwise_of_maps_to` (the additive form of
  `Finset.prod_fiberwise_of_maps_to`), and `Finset.intervalGapsWithin` with
  `Finset.sum_intervalGapsWithin_add_sum_eq_sub`. The gap terms are nonnegative by the lexicographic
  argument of the filed route. Mathlib's `Finset.intervalGapsWithin_fst_le_snd` assumes pairwise
  disjoint closed intervals and does not apply to intervals that share an endpoint; the route does
  not use it. The library itself proves the fibre bound by induction (a private lemma of Routes,
  removing an interval of largest right end), so either route is T1.
- **C11. Checks to add** (the filed Checks stay).
  - G1, attained: α = β = ℝ, g = id, the intervals (0, 1) and (1, 2) in [0, 2] give
    1 + 1 = 2 − 0.
  - G1, a negative control for apartness: (0, 2) and (1, 3) in [0, 3] give 2 + 2 = 4 > 3.
  - G1, why apartness and not disjoint open intervals: in ℤ the open intervals of (0, 1) and (−1, 1)
    are disjoint (the first is empty), but 1 + 2 = 3 > 1 − (−1) = 2. In a dense order (ℝ, ℝˢ) the
    two conditions agree for nondegenerate intervals.
  - 3.6: price(r; A, B, U, V) ≥ 0, and for A = U and B = V it is max(0, −nd(U, V)²/2 − 2r·nd₁(U, V)),
    which is 0 for r ≥ 0.
  - 2.4(a): for F = A, pl(A, A; Q) = 0 for every Q.
- **C12. Suggested.lean.** The carriers of 1.1–5.10 are board definitions, not in the pinned Mathlib
  or Tau Ceti: ℝˢ, R_G and scales, length categories, flags, stations, slots, setups, sweeps,
  outputs, sockets and pools. So those statements cannot be stated at the pins, and the module
  docstring says so.
  - What can be stated is G1 (0.11), over a linear order and an ordered additive commutative group
    (`LinearOrder`, `AddCommGroup`, `PartialOrder`, `IsOrderedAddMonoid`), in both forms (a) and (b).
    It needs only the Mathlib modules for finite sums and ordered groups.
  - No Tau Ceti import is needed, there is no sorry'd data and no `set_option`.

## Scope

**What this part owns.** Five layers as filed (C1), and G1 in a Layer 0.
0. *Layer 0.* 0.11: the finite packing inequality (G1).
1. *Sockets at one prime* (1.1–1.2).
   - 1.1: the canonical entry ent_(s,p); lit primes; im_(s,p)(B) and J_(s,p)(B, F); the prefix leakage
     pc(M, U, x); (a) at a lit prime: radial model and reduction of skin(s) (recall, C8), the hot
     image below the painted entry, the refund as a leakage, monotonicity and bounds of pc. Then
     sockets (twelve fields), feeds and synchronised sockets; (b) the laws (1)–(6) of a socket; (c)
     the capture inequality.
   - 1.2: the common depth dp(p; L, H); arcs (six fields); (a) the depth bounds; (b) the low and high
     sockets of an arc into Lens(s, t, p); (c) the two sockets of an arc are synchronised.
2. *Refunds and signals of an output* (2.3–2.4).
   - 2.3: car, rf, Rf, fund, tab, m, Cap, pot and gain; (a) nonnegativity and the split of ρ_t and
     credit_i over the paying primes; (b) enter(s_i)(car) ⊔ fl = rep; (c) monotonicity and bounds at a
     lit prime; (d) the gain rule.
   - 2.4: lag; frames, probes, pl, pg and the signal sg; (a) the laws of pl; (b) boxes and payment;
     (c) bounds of pg and sg; (d) replies compared across draws; (e) the carrier in the probe one lag
     earlier; (f) the signal bound by gains, tab and increments of pot.
3. *Links and the polarization price* (3.5–3.6).
   - 3.5: links (i, j) and links(i, j) = hits(s_j, s_i), light at g; (a) paying primes and one group
     per low card and prime; (b) num(p) not ≼ 1, lit primes and arcs; down and up; (c) the up sums
     over distinct highs; (d) the down sums over distinct linked lows of one group, with the extra
     primes of num(p) ≼ 1.
   - 3.6: the polarization price; templates (seven fields) and err; (a) the exact price bound by two
     signals.
4. *Packing and families at one prime* (4.7–4.8).
   - 4.7: (a) packing for an internal family small at a pocket scale; families of sockets (fourteen
     fields); (b) the leakage and over bounds summed over a family; take, loss and cargo; (c) the
     cargo bound.
   - 4.8: families of pairings (thirteen fields), ratio and depth; (a) the two families of sockets
     of a family of pairings; value and rent; (b) the value bound.
5. *The sums through a pool and along pairings* (5.9–5.10).
   - 5.9: pool(i, j), poolH, poolL; (a) the signal of product maps; (b), (c) the two inequalities
     through a pool, by down(i, j) and up(i, j).
   - 5.10: systems of pairings (six fields), P_w, total value and total rent; (a) P_w consists of
     paying primes with num(p) ≼ 1; (b) the sum over finitely many families of pairings.

**What this part does not own.**
- Scales, R_G, legality, residue integrals and sums, light sets and telescoping:
  HyperfiniteLengthCategoriesPartII.
- Length categories, dim, the leakage D and products: HyperfiniteLengthCategoriesPartIII.
- Flags, boxes, shift, cut maps, tr, over, d₁ and the sorting inequality:
  HyperfiniteLengthCategoriesPartIV.
- owe, tail, d, the volume unit, nd, nd₁ and products of flags: HyperfiniteLengthCategoriesPartVI.
- Pocket scales and stations: RestrictionToSynchronizedIntervals and its PartIII.
- Internal primes, slots, Im_t, radial views, split subobjects, live slots, X(s), Y(s, p, m), ey,
  verY, rad, radY, lenses, lo, loOn, hiOn, beam and pairings: RestrictionSpacesOfStations, its PartII
  and PartIII, and SlotBundlesOfStations.
- Hits, radial sub-slots, lens crossings, the depth of a pairing, bar, radial and station models:
  HorizontalLengthAndPrimeStencils and its PartII.
- Reductions, specialisation and refunds: InternalWeakCurves.
- Setups, the menu, p₀, offset, coat, roof and paying primes, skin, enter, enterY, loose, depicts,
  paid, clean, Soundness and Tight: SpecializationToCommonQuotientsPartII.
- rb, gates and run: SpecializationToCommonQuotientsPartIV.
- Paid flags, portraits, hits, pool crossings and pools: Part I.
- Games, draws, activity, forcing, the activation formula, scenes and rebates: Part II.
- Windows, clip, the integrals of leakage and the clamp: Part III.
- Sweeps, offsets, sheets, outputs, answers, replies, floors, ceilings, tips and credits: Part IV.
- The approximate packing inequality: StabilityCriterionForTranslations §1, later (C9).
- The sweep through pools, the joint optimum and the interpolation theorem: Parts VI–VIII.

## Final targets

**Filed targets.** These use the C1 ids and the C5 statuses. Each restates the declarations its filed
Source line names (C6). The filed text states them in full, so they are not repeated here.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | ent_(s,p), lit primes, im, J, pc; (a)(1)–(4) at a lit prime; sockets, feeds, synchronised sockets; (b)(1)–(6) laws of a socket; (c) the capture inequality: leak(view_a C, view_b Q) − leak(view_a F, view_b Q) ≤ₐ_g pc(J, U, r_a) − pc(J, U, l_a) for synchronised a, b, with U split, C ⊆ₐ[g] U and enter(t)(B) ⊆ₐ[g] Q | definitions; (a)(1)–(3) recalls (C8); T1; no class |
| 1.2 | dp(p; L, H) = 4·res((t_H + t_L)·log p/a_H); arcs; (a) 0 ≤ dp, moderate at g, and 4·res depth(s, t, p) ≤ dp; (b) the low and high sockets of an arc; (c) they are synchronised | definitions; T1; no class |
| 2.3 | car, rf, Rf, fund, tab, m, Cap, pot, gain; (a) 0 ≤ Rf, fund, 0 ≤ tab ≤ fund, ρ_t = Σ_p rf_t, credit_i = Σ_p fund_i; (b) enter(s_i)(car_t) ⊔ (fl_i)_t = rep_i(e)_t; (c) for lit p: monotone Cap and pot, 0 ≤ Cap ≤ Rf, 0 ≤ pot ≤ fund, gain ≤ tab, gain ≤ pot(y) − pot(x); (d) the gain rule α_j·∫_j φ ≤ₐ_g gain | definitions; T1; given Soundness |
| 2.4 | lag, fr_i(h), pb_i(e, h), pl, pg, sg; (a) pl ≥ 0 for F ≤ A, antitone, pl(A, F; V) ≤ pl(A, F; U) + over(U, V); (b) boxes; meets, joins and shifts of paid flags; payment of T, fl, ce, fr and (given Tight) of ans, rep, pb; (c) 0 ≤ pg, sg; (d) rep_i(e)_t ⊆ₐ[g] rep_i(e′)_t; (e) enter(s_j)(car_t(i, e)) ⊆ₐ[g] pb_j(e′, h)_(t−lag); (f) α_j·sg(d; view_a, view_b) ≤ₐ_g gain_(i,j)(p; l_a, r_a), hence ≤ₐ_g tab_(i,j)(p) and pot_i(p, r_a) − pot_i(p, l_a) | definitions; T1; given Soundness except "no class"; (d)–(f) and the last clause of (b) given Tight |
| 3.5 | links and links(i, j); (a) paying primes, one group per low card and prime; (b) num(p) not ≼ 1, lit, arc; down, up; (c) Σ_a up(ι(a), j) ≤ credit_j; (d) Σ_a down(i, ι(a)) + Σ_(p∈P) fund_i(p) ≤ credit_i | definitions; T1; (c), (d) given Soundness |
| 3.6 | price(r; A, B, U, V); templates; err; (a) dim X·price(r; R(base_a), R′(base_b), R(foot_a), R′(foot_b)) ≤ sg(d; R, R′) + sg(d; R′, R) + 2(r_i + r_j)·(err(d; a, R) + err(d; b, R′)), exact, i = j allowed | definitions; T1; (a) given Soundness |
| 4.7 | (a) packing: Σ_a (φ(R_a) − φ(L_a)) ≤ r − l for an internal family small at a pocket scale; families of sockets; (b) Σ_a leak ≤ₐ_g dp_c·leak(U, V) and Σ_a over ≤ₐ_g dp_c·over(U, V); take, loss, cargo; (c) α_i·α_j·cargo ≤ₐ_g α_i·take(c) + α_j·take(e) + α_i·α_j·2(r_i + r_j)·(dp_c·loss(d; a) + dp_e·loss(d; b)) | definitions; T1; (b) given Soundness; (c) given Soundness and Tight |
| 4.8 | families of pairings, ϱ_c, dp_c; (a) the families c^lo, c^hi with their ends, synchronised; value, rent; (b) value_c(a, b; r) ≤ₐ_g α_i·take(c^lo) + α_j·take(c^hi) + rent_c(d; a, b) | definitions; T1; (b) given Soundness and Tight |
| 5.9 | pool(i, j), poolH, poolL; (a) sg(d; R, R′) = Σ_b sg(d; R_b, R′_b) for product maps; (b) α_j·sg(d; poolH, poolL) ≤ₐ_g down(i, j); (c) α_i·sg(d; poolL, poolH) ≤ₐ_g up(i, j) | definitions; T1; (a) given Soundness; (b), (c) given Soundness and Tight |
| 5.10 | systems of pairings, P_w, total value and rent; (a) every p ∈ P_w is a paying prime with num(p) ≼ 1; (b) Σ_e value ≤ₐ_g Σ_(a∈M) α_(ι(a))·Σ_(p∈P_w) fund_(ι(a))(p) + Σ_e rent | definitions; T1; (b) given Soundness and Tight |

**New general targets.**

- **G1 (0.11): packing of increments over finitely many apart intervals.** Let α be a linearly
  ordered set and β an ordered additive commutative group (a commutative group with a partial order
  compatible with addition). Let g : α → β be monotone. Let s be a finite set, with x, y : s → α,
  x_i < y_i for every i, and y_i ≤ x_j or y_j ≤ x_i for i ≠ j.
  - (a) If a ≤ x_i and y_i ≤ b for every i, and a ≤ b, then Σ_i (g(y_i) − g(x_i)) ≤ g(b) − g(a).
  - (b) If l ≤ r in β, l ≤ g(x_i) and g(y_i) ≤ r for every i, then Σ_i (g(y_i) − g(x_i)) ≤ r − l.
  - Route (T1). The x_i are pairwise distinct, since x_i = x_j with i ≠ j would give y_i ≤ x_i or
    y_j ≤ x_j. Enumerate s by increasing x as i_1, …, i_m. Then y_(i_k) ≤ x_(i_(k+1)), because the
    other alternative gives y_(i_(k+1)) ≤ x_(i_k) < x_(i_(k+1)) < y_(i_(k+1)). Telescoping (the identity
    of `Finset.sum_intervalGapsWithin_add_sum_eq_sub`, or `Finset.sum_range_sub` along the
    enumeration) writes g(y_(i_m)) − g(x_(i_1)) as the sum of the increments plus the gaps
    g(x_(i_(k+1))) − g(y_(i_k)). The gaps are ≥ 0 by monotonicity. Then g(y_(i_m)) − g(x_(i_1)) is at
    most g(b) − g(a) in (a), and at most r − l in (b); the empty sum is 0 ≤ r − l. Alternatively, as
    the library does for 5.10, use strong induction, removing an interval of largest right end.
  - Why. It is the general form of the fibre bound in 5.10(b) (α = ℝˢ, β = R_G, g = pot_(ι(a))(p, ·),
    l = 0, r = fund_(ι(a))(p)), which is now its instance. Its real case with g = id is
    `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo` (C10). The libraries have the gaps identity but no
    inequality for monotone maps into an ordered group. 4.7(a) is its internal counterpart for
    hyperfinite families. It is not an instance: R_G is not internal, so the transfer of G1 does not
    reach it, and 4.7(a) keeps its filed route (C9). Stated at the pins in `Suggested.lean` (C12).
- **G2 (bare setups; Conventions, beside every filed statement).** This follows the
  SpecializationToCommonQuotients briefs (their G1) and Part II's brief (its G3). Every statement of
  this part that uses neither Soundness nor Tight holds for every bare setup, with the filed route. A
  bare setup is a setup without the field P(1/2) (SpecializationToCommonQuotientsPartII G1). The filed
  form follows by forgetting P(1/2).
  - These statements are: 1.1 and 1.2 entire; in 2.4, lag with its bounds, (a), the clip bound and
    the shift of paid flags; 3.5's definitions with (a) and (b); 3.6's price and templates; 4.7(a)
    (no setup at all), the definition of families of sockets, and cargo; 4.8's definition with (a)
    and value; 5.9's pool maps; 5.10's definition with (a).
  - Where Part IV's brief defines sweeps for bare setups, the definitions of 3.5, 4.7, 4.8 and 5.10
    read "sweep of a bare setup". The "given Soundness" and "given Tight" statements keep the filed
    hypotheses.
  - Why. The library must not carry a hypothesis of the strength of the Riemann hypothesis on
    statements that do not use it. No declaration of this part uses P(1/2).

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C3).
- *HyperfiniteLengthCategoriesPartII* (accepted design; order 528): 1.1, 1.2(d), 2.6, 2.7, 3.8(f),
  4.11(d), (e), 4.12(a)–(c), 4.13(a), (b).
- *HyperfiniteLengthCategoriesPartIII* (order 531): 2.8(a), (b), 3.9(c), 3.12(b), (d), 3.14(b), 4.15.
- *HyperfiniteLengthCategoriesPartIV* (order 532): 1.2, 1.3(a), 1.4(d), 2.5(b), 2.7(a)–(c),
  3.11(a)–(c).
- *HyperfiniteLengthCategoriesPartVI* (order 534): 1.2, 2.5(d), 3.10(a)–(c), 4.11(a).
- *RestrictionSpacesOfStations* (package; order 625): 1.5(b), 1.6(a), (b), 2.8, 3.11(b), (c), 3.12(a).
  *Its PartII* (order 636): 1.1(c), 1.4, 2.7, 3.16(b). *Its PartIII* (order 637): 1.2(a), (b).
- *RestrictionToSynchronizedIntervals* (package; order 644): 4.12(a), (c). *Its PartIII* (order 658):
  1.7(d).
- *SlotBundlesOfStations* (triage on the board; DESIGN #45331 blocked; not yet in ORDER.txt): 2.6,
  3.14(c), 5.23(d).
- *HorizontalLengthAndPrimeStencils* (triage; DESIGN #47802 blocked; not in ORDER.txt): 1.1(c),
  3.3(a), (b). *Its PartII* (triage; DESIGN #47807 blocked): 1.1, 1.6, 2.1(3), (4), 2.2(3), 2.12, 3.1,
  3.5.
- *InternalWeakCurves* (triage; DESIGN #43396 blocked; not in ORDER.txt): 1.1(b), 1.3, 2.10(c),
  3.12(b).
- *SpecializationToCommonQuotientsPartII* (triage; DESIGN #47855 blocked; not in ORDER.txt): 1.1,
  1.3, 1.4, 1.6, 2.2, 2.6, 4.1–4.4, 5.2(iii), (iv); G1 (bare setups) for G2.
- *SpecializationToCommonQuotientsPartIV* (triage; DESIGN #47885 blocked; not in ORDER.txt): 2.1,
  2.1(ii), 5.2. Named only: its 6.2 and SpecializationToCommonQuotientsPartIII 4.2.
- *InterpolationByReferenceFlags* (Part I; DESIGN #47862 blocked; not in ORDER.txt): 1.1(b)(3),
  3.11(a), (b)(1), (b)(2), 4.15(a)–(c), 4.16(a)(1), (2).
- *InterpolationByReferenceFlagsPartII* (DESIGN #47900 blocked): 3.6(a)(2), (c)(1), (c)(2), 3.7(a),
  6.16(c)(2), (7), 6.17(a), Conventions.
- *InterpolationByReferenceFlagsPartIII* (DESIGN #47929 blocked): 1.2, 1.2(b), 2.3(a), (e), 3.5.
- *InterpolationByReferenceFlagsPartIV* (target #46374, brief drafted, not yet on the board): 1.1,
  1.2, 1.2(a), 2.3(b), (c)(2), 2.5, 2.5(a), 2.6(b)(2), (c), (d), 4.11, 4.11(a), 4.13 (C4).
- *RankAndOrderOfVanishing* (open pull request #7620; order 61): 4.1, P(1/2), carried by every setup;
  named in Conventions only (C2).

**On main.** No roadmap on main is cited for a statement. MatroidOptimization's "packing inequality"
is another object.

**Pinned libraries** (searched; C10).
- Cited in routes: Mathlib `Finset.sum_fiberwise_of_maps_to` (additive form of
  `Finset.prod_fiberwise_of_maps_to`, `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`),
  `Finset.intervalGapsWithin` (`Mathlib/Order/Interval/Finset/Gaps.lean`),
  `Finset.sum_intervalGapsWithin_add_sum_eq_sub` (additive form of
  `Finset.prod_intervalGapsWithin_mul_prod_eq_div`, `Mathlib/Algebra/BigOperators/Group/Finset/Gaps.lean`),
  `Finset.sum_range_sub`.
- Compared only: Tau Ceti `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo`
  (`TauCeti/MeasureTheory/Measure/Lebesgue/Basic.lean`); Mathlib `MonotoneOn.eVariationOn_eq`,
  `eVariationOn.sum_le` (`Mathlib/Topology/EMetricSpace/BoundedVariation.lean`) and
  `Finset.intervalGapsWithin_fst_le_snd`.
- All exist at the pins. Neither library has ℝˢ, R_G, flags, stations, sockets or a monotone packing
  inequality into an ordered group.

**Additions.** The filing asks no supplier for an addition, and none is planned. The flag forms in
2.4(b) are stated here (C8).

**Merge order.** This roadmap comes after all the suppliers above. Several are not yet in ORDER.txt
and must enter it first: Parts I–IV, SpecializationToCommonQuotientsPartII and PartIV,
HorizontalLengthAndPrimeStencils and its PartII, InternalWeakCurves and SlotBundlesOfStations. No
supplier cites this roadmap: their filings, briefs and designs list it as a consumer only (report
§4). So there is no cycle. StabilityCriterionForTranslations comes after this roadmap (C9).

## Consumers

By the ids each consumer's filing cites (C1):
- *InterpolationByReferenceFlagsPartVI* (#46420): 2.3, 2.4, 2.4(b), (c), 3.5, 3.5(c), (d), 5.9(b),
  (c).
- *InterpolationByReferenceFlagsPartVII* (#46490): 1.1 (lit primes), 1.2 (dp), 2.4, 2.4(b), 3.5,
  3.6 (prices, templates), 4.7 (cargo), 4.8, 5.10.
- *InterpolationByReferenceFlagsPartVIII* (#46622): 1.2, 1.2(a), 2.3, 2.3(a), 3.6, 4.7, 4.8, 5.10,
  5.10(a), (b).
- *StabilityCriterionForTranslations* (#47513): 4.7(a), as the exact case of its §1 (C9).
- Through Parts VI–VIII, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the
  filing's "why"; named only).
- Not consumers: Part IV, whose filing names this part only in its description of the family. Also
  GlobalAndLocalRegistersPartIV, whose "sockets" are another object.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed). Authors'
  repository openai/math at commit 25d68c0, `paper.pdf`; licence class author-page (Apache-2.0);
  fetched and certified (`sources.toml`). Locators C6; used for comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page. It is keyed by RC/SQ/Route/Socket.lean; the other ten Route files and RC/Lens/HitCost
  were read at the same commit through the sources service. It is cited by folder, file and
  declaration name. The twelve files contain no sorry, axiom or native_decide.
- Pinned Mathlib and Tau Ceti, by declaration (Suppliers).
- No other text is needed, so `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet ordered or merged.** Parts I–IV, SpecializationToCommonQuotientsPartII and
  PartIV, HorizontalLengthAndPrimeStencils (I, II), InternalWeakCurves and SlotBundlesOfStations have
  blocked designs or no brief, and none is in ORDER.txt. The HyperfiniteLengthCategories parts and the
  RestrictionSpaces/RestrictionToSynchronizedIntervals packages are in the order but not on main. The
  design cites their ids (C3, C4) in the forms the section check accepts. Until they merge it will
  see UNRESOLVED for board-only suppliers, which is sequencing, not a defect. It cannot be gated
  before they enter the order.
- **R2. Part IV's ids are not yet on the board.** C4 uses the ids of Part IV's drafted brief. If the
  brief that reaches the board numbers differently, every Part IV citation here follows it.
- **R3. Packing has two homes in the family's neighbourhood.** 4.7(a) here and the approximate form
  in StabilityCriterionForTranslations §1. C9 fixes this roadmap as the earlier one. If that triage
  places its part earlier and keeps its §1, the design here may cite it as an alternative route for
  4.7(a). It must not state the approximate form.
- **R4. Hypotheses and statuses.** Soundness and Tight are hypotheses (proved in
  SpecializationToCommonQuotientsPartIII and PartIV). P(1/2) is carried by setups and removed by G2
  where unused. Every filed item is T1 as filed. The Lean is machine-written and unrefereed, and the
  routes were re-derived (report §7).
- **R5. Notation load.** The filing reuses letters heavily (C7). A design that keeps them unfixed
  will be refused by reviewers.
- **R6. A thin acceptance test.** Only G1 can be stated at the pins (C12). Every filed statement
  lives on board carriers.
- **R7. Sources.** All cited texts were read legally (the authors' repository, the board, the
  roadmaps, the pinned libraries). None is missing.
