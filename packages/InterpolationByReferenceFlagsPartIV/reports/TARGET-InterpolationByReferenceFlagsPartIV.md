# Triage report: TARGET-InterpolationByReferenceFlagsPartIV (board issue #46374)

## 1. Verdict

**`part-ii`, base InterpolationByReferenceFlags, name InterpolationByReferenceFlagsPartIV.**

The filing is Part IV of the eight-part family. The briefs of Parts I–III fix that family:
- Part I: `packages/InterpolationByReferenceFlags/target.md`, C3;
- Part II: `packages/InterpolationByReferenceFlagsPartII/target.md`;
- Part III: `packages/InterpolationByReferenceFlagsPartIII/target.md`.

This part owns the randomized threshold sweep and everything built on one sweep: outputs, their
optimality among teams, the balance and the first-order inequality. It uses Parts I–III as
suppliers, and Parts V–VIII consume it by its filed ids. No other open target or design overlaps it,
and no roadmap, pull request, package or library owns any of it.

The brief binds the design to:
- the ids L.k = filed §k, in four layers plus a Layer 0;
- a supplier id table (C2);
- the family's correction of "RankAndOrderOfVanishing §5" to 4.1, P(1/2) (C3);
- a list of word and letter collisions (C6);
- five general targets G1–G5.

No source is missing, so `needs-references.toml` is not written.

## 2. Consolidation (step 0)

I compared the target with every open target and design in the board listing, by object.

- **Parts V–VIII** (#46375, #46420, #46490, #46622). I read each issue's full text with
  `gh issue view`; the copies are kept in the job's scratch.
  - Each "Owned elsewhere" paragraph lists this part's objects as owned here.
  - #46420 lists sweeps, sheets, outputs, answers, teams, obj_T, web_i, hor_i, fl_i, rep_i, vert_i,
    exp_i, sl_q, joint, pair_d, al(d), credit_i and "selected".
  - #46490 and #46622 have similar lists.
  - The cited ids are collected under Consumers in the brief.

  None restates a clause of this part, so they are consumers.
- **Parts I–III** are suppliers. Their briefs list this part only as a consumer (Part I: Consumers;
  Part II: Consumers; Part III: Consumers, "1.1(a)(2), …, 3.5(d)").
- **Neighbouring families.** I read the full issue texts of these targets:
  - ClippedMotionOfFlags I–IV (#47030, #47379, #47492, #47705);
  - GaugeChangeByExchange I–III (#47419, #47576, #47618);
  - CalibrationOfShiftedHeight I–II (#46787, #47029);
  - StabilityCriterionForTranslations I–II (#47513, #47628);
  - SimultaneousVerticalRestriction II–IV (#46287, #46491, #46554).

  Counts of the strings "Sweep" and "InterpolationByReferenceFlagsPartIV"/"RFL IV"/"IBRF IV":
  0 in every one. None restates the sweep or cites this part.
- **SCQ I–IV designs and HorizontalLengthAndPrimeStencils.** These are suppliers, and their briefs
  list this part as a consumer:
  - `packages/SpecializationToCommonQuotients/target.md` line 446;
  - `packages/SpecializationToCommonQuotientsPartIV/target.md` line 451.

  The schedule for one family (SCQ I 2.2(h)(vi)) is narrower than the parametrised schedule here.
  That is a generality question (G3), not an overlap.

No merge.

## 3. Duplicate search (step 1)

`roadmaps grep -i` over main and every open roadmap pull request at its head:
- "threshold sweep": no match.
- "randomi[sz]ed threshold": no match.
- "SQ/Sweep": no match.
- "Huber objective": no match.
- "allowance of pairs": no match.
- "first-order inequality": matches only the convexity inequality f(x) + ⟨∇f(x), y − x⟩ ≤ f(y) in
  FirstOrderOptimization, HypergradientsAndBilevelOptimization, LangevinAndHamiltonianMonteCarlo,
  NonlinearProgrammingOptimality, OnlineConvexOptimization and VariationalInequalities. Another
  object.
- "uniform offset": CountableModelCounting (a uniform offset ω in a counting hypothesis), and an M1
  comparison sentence of ExtractionOfGaussianFlagsPartIV (#9337). Neither is this object.
- "Sw/": matches only unrelated URLs and the SymplecticGeometry README.

Board packages: `grep -rl` for "SQ/Sweep", "Sw/Config", "threshold sweep" and "randomi[sz]ed
threshold" over `packages/*/*.md`. The only hits are the family descriptions in the filings and
briefs of Parts I–III.

The name InterpolationByReferenceFlagsPartIV is used by no roadmap on main or in `Completed/`, by no
open pull request (`roadmaps list`) and by no other package.

## 4. Suppliers and their ids (step 5)

Every id in C2 was read at its owner.

**HyperfiniteLengthCategoriesPartII** (`packages/HyperfiniteLengthCategoriesPartII/design/README.md`):
- 1.1(a), (b): the relations over an ordered field, and their laws, used for G2;
- 1.2(d);
- 2.6(a): R_G ⊆ ℝˢ, with the relations in R_G agreeing with those of the values (for G2's instance);
- 2.6(b): res;
- 2.7(c), (d);
- 3.8(d), (e), (f): legal tiny bounds, attained extrema, legal choice of extremisers;
- 4.12(b), (d): residue sums, normalisation and averages.

**HyperfiniteLengthCategoriesPartIII** (design): 2.8 "Leakage of zones", 3.9, 3.14 "Subobjects as
objects, quotients, leakage of subobjects", 4.16, 4.17. It has no 3.8. The filed "HLC III §8" is its
2.8, as the SCQ IV brief (C5) records.

**HyperfiniteLengthCategoriesPartIV** (design): 1.2 flags, 1.4 shift, 2.5 the mesh measure and
pieces, 4.12 charts ("fits", as Part I's brief cites 4.12(a)).

**HyperfiniteLengthCategoriesPartVI** (design):
- 0.17 pair-law cones;
- 0.18(d): owe(X, X, a) = max(a, 0)·m;
- 0.20(a): monotonicity and owe(X, Z, a + b) ≤ owe(X, Y, a) + owe(Y, Z, b);
- 2.5–2.7;
- 3.10: volume unit, unit view of weight ≤ 1, nowe = owe/u.

0.20(c) bounds |owe(X, Y, a) − owe(Z, W, a)| in the points, not in the threshold. So the threshold
bound G4 is not stated there; it follows in two lines.

**ExtractionOfGaussianFlags** (`roadmaps show`, head of #9330): 3.10(b) step flags over cells;
3.10(c) picks, snaps, and legal minimising picks over a testable family.

**RestrictionSpacesOfStations** (#9131): 1.6 "Stamps, slots and cells", 1.7 "Roofs and the
parameters of a station". **RestrictionSpacesOfStationsPartII** (#9230): 1.1 "Widths and live
slots", 3.16 "Pages, trials and factories".

**HorizontalLengthAndPrimeStencils** (brief, C1/C2): §3 → 3.3, stability of subobjects.

**SpecializationToCommonQuotients** (brief C1 and filed §2(h)): 2.2(g) wheels and best; 2.2(h)(i)–(vi)
nested minimisers, pinned masks, closing a schedule, and the schedule for one family over J small at
G and h.

**SpecializationToCommonQuotientsPartII** (brief C2: filed §N(x) = N.m, x the m-th letter):
- 1.1, 1.2, 1.5, 1.6;
- 2.3: P^tot(s) is the total of the port (filed §2(c));
- 2.6: read, cost, body (filed §2(f));
- 3.1(ii);
- 4.1–4.4;
- 5.1(i)–(iii), 5.2(iii) (T2 given Soundness, per that brief's table), 5.3.

**SpecializationToCommonQuotientsPartIV** (brief C1, same scheme): 1.2(iv), 1.3, 1.4(iii), 2.2(ii),
5.1(i), 6.2.

**Parts I–III**: the ids in their briefs' C1. The Part I ids were checked against its Final targets
table (1.2 dg, 2.6, 2.8, 3.9–3.14). The Part III ids were checked against its table (1.1, 1.2, 2.3,
3.4, 3.5).

**Main.**
- FirstOrderOptimization §1.1 "Smooth functions" contains the "gradient bound at a lower bound",
  ‖∇f x‖² ≤ 2K(f x − m).
- ConvexAnalysisAndDuality §2.3 is "Infimal convolution".

**Merge order** (`merge-order/ORDER.txt`):
- HyperfiniteLengthCategoriesPartII 528, PartIII 531, PartIV 532, PartVI 534;
- RestrictionSpacesOfStations 625, ExtractionOfGaussianFlags 627, RestrictionSpacesOfStationsPartII
  636;
- RankAndOrderOfVanishing 61.

Not in the order: Parts I–III, SCQ I/II/IV, HorizontalLengthAndPrimeStencils. The packages index is
empty (no package under review).

**Pinned libraries.** I grepped the pinned Tau Ceti for each name the filing gives:
- `IsLocalMinOn.hasFDerivWithinAt_apply_eq_zero_of_mem_direction` (line 54),
  `ConvexOn.isMinOn_iff_forall_apply_sub_nonneg` (82) and
  `IsLocalMinOn.nonneg_of_hasDerivWithinAt_add_smul_sub` (91), in
  `TauCeti/Analysis/Variational/FirstVariation.lean`, root namespace;
- `integral_max_sub_zero_eq_integral_measureReal_Ioi` at line 1064 of
  `TauCeti/MeasureTheory/Integral/LayerCake.lean`, in namespace `MeasureTheory.Integrable`.

All exist, and the filed file:line ranges are right. Neither library has ℝˢ, R_G, setups, flags in
this sense, games or sweeps. The roadmaps searches of §3 cover the general objects of G2–G5:
- the first-order condition at a precision (G2);
- the parametrised schedule (G3), absent from SCQ I's brief;
- the threshold-Lipschitz bound of owe (G4), absent from HLC VI;
- the uniform law as a robust law (G5): Part II's filing has no occurrence of "uniform" in a
  statement.

**Additions.** The filing asks for none. I record none. G3 and G5 are stated here with their natural
homes named.

## 5. The collection's Lean (Source lines)

I fetched the fourteen files of `lean/OAI/NumberTheory/RankCircuits/SQ/Sweep` at commit 25d68c0
through the sources service:
- Config into the package manifest, as key OAI26lib;
- the other thirteen into a scratch manifest.

In these plain-text extractions a line of the file is extraction line + 4.

Every filed `file:line` lands on the declaration named. For example:
- Config: 26 `Sweep` (32 fields, counted), 64 `Trial.uniform`, 76 `Trial.uniform_avg`, 184 `H`,
  227 `tilt_step`, 235 `cap`, 240 `regular`.
- Offset: 24 `o`, 27 `toss`, 38 `mean`, 49 `mean_shift`, 70/74 `left`/`right`, 113 `covers`,
  134/145 `forced_top`/`forced_bot`.
- Tape: 24 `face`, 39 `stores`, 105 `Sheet` (5 fields), 133 `sheets`, 172–190 `play` … `slide`,
  202 `start`, 205 `top`, 208 `bot`.
- Pass: 29 `bill`, 30 `balance` (net), 35 `Best`, 38 `Walk` (4 fields), 50 `walks`, 91
  `Walk.total`.
- Run: 25 `Run` (7 fields), 64–80, 88 `picks`, 123 `runs`.
- Echo: 29 `fits`, 31 `regular`, 45 `bill_mod`, 63 `clean`, 75–77 `old`/`new`/`cut`, 101 `answer`,
  113 `portrait`.
- Slack: 23, 29, 34 `Win.crossing`.
- Price: 25–43, 50 `tax`, 54 `price`, 61, 68 `value`, 92, 102 `gap`, 125 `cost`, 127 `cost_le`.
- Ribbon: 23 `web`, 30 `fee`, 52 `toll`, 62 `ribbon`, 86 `owe_lip` (stated for any arena), 91,
  102, 107, 136, 143, 162 `penalty`, 175 `component`, 177 `component_diff`.
- Objective: 20 `Team` (4 fields), 26 `base`, 29 `objective`, 32 `core`, 48, 61, 71, 87 `optimal`,
  94 `team`.
- Balance: 24 `roster`, 28 `horizontal`, 34 `thrust`, 38, 49, 78, 96 `critical` (a, b ∈ R_G, b
  g-moderate; no Soundness, no Tight), 110 `balance`.
- Statement: 23–50, 66–84, 87, 97, 102, 108 `slip_bound`, 122 `statement_bound`.
- Trace: 21 `j`, 24 `slack`, 30 `Fixture.self_le_tax` (any fixture and slot), 38, 45 `joint`, 58
  `pair`, 62 `trace` (= al(d)), 64, 76, 87 `restore`.
- Euler: 26–35, 39, 46 `accrued`, 64 `Select`, 67 `select_family`, 76, 85, 104 `euler`.

None of the fourteen files contains `sorry`, an `axiom` declaration or `native_decide`. The
`Soundness` class is a file variable from Tape on (Offset and Config use it only in their
"given Soundness" items). No file names `PNT.Effective`.

Evidence for G1: the counts of `effective|PNT` are 0 in all fourteen. Soundness enters through:
- `k.cog` (SCQ IV's wheel) and `sound_top`/`sound_bot` in Tape;
- Part II's wins and previews;
- `k.body_vol_upper` in Euler, which is SCQ II 3.1(ii), through Passage.

Evidence for G3: `stores` (Tape, file line 39) uses only:
- `q.face i`, `q.good i`, `q.good_f i`, `q.wall_ok i` and `q.fine`;
- `w.choose_pinned`, `pin.best`, `pin.ordered`;
- the join `Sub.join` with `Sub.join_leak`;
- `k.read_mono`, and `Flag.steps`.

Its docstring calls it a variant of `Correction.Wheel.schedule` with external parameters.

## 6. M1 comparisons (OAI26BSD)

The filed "l." numbers are the filer's own text lines. In the worker's extraction they are shifted
by about 860–900 lines (page markers). Each passage the Relations cite was found and its printed page
read from the page markers; printed page = page position, as Parts I–III record:
- §7.3.2, independent activation with 0 < p_i ≤ 1 and α_i = p_i/(2r_i): OAI26BSD lines 21462–21470,
  p. 431.
- Definition 7.16 and the three sweeps: lines 21681–21696, p. 435.
- §7.4.2, Definition 7.18 (line 21818), the cancellation with c (21836), the mesh ξ and alignment
  with ±10M (21841–21845), Definition 7.19 the pilot option with probability 1/f (21846), the steps
  of size s₀ ≍ W⁻³ at left endpoints (21851–21852): p. 438. The fine threshold between −100M and
  100M continues on p. 439 (page 439 starts at line 21858).
- §7.4.3: line 21895, p. 439; the display (7.6) at line 21922, p. 440.
- §7.4.5, "Tightening one slot" (22110) and Definition 7.22 (22116): p. 444.
- §7.4.6: line 22158, p. 445 (page 446 from line 22197).
- §7.4.8:
  - its start, line 22308, p. 448;
  - Σ p_i μ_i ν_i ≤ e²J₀ and the cost (p_i/2)|d_i(whole)|, lines 22322–22327, p. 448;
  - "Cancellation of the linear terms", line 22369, p. 449;
  - the error O(e²J₀) + o(e²), line 22429, p. 450.

Each filed Relation's description of M1 matches what these passages say. The ones checked in detail:
1.1 (independent vs grouped activation, p_i ≤ 1, mesh, left endpoints, pilot), 1.2 (Tightening one
slot), 3.9 (Definition 7.18), 4.11 (Definition 7.22) and 4.13 (§7.4.8 error terms).

## 7. Mathematics checked

Each route below was re-derived; each holds as filed.
- **1.1.**
  - (b): residues of units at g.
  - (c): 2p_i ≤ 2/3.
  - (d)(3): the clock is exact on |t| ≤ 2A.
  - Check: bias = 0 needs wall ≤ stop; bias = −radius for all i is impossible.
- **1.2.**
  - (a): from res(|D_i|ₕ)·ε = 2r_i.
  - (b): the telescope. With o_k = −r + kδ (k = 1, …, 2r/δ), the sum of f(t + δ − o_k) − f(t − o_k)
    is f(t + r) − f(t − r).
  - (c)(1): by counting the cells with o ≤ bias, resp. o > −bias.
  - (c)(2): cov = H + res(Σ alpha·ν·bias) ≥ H.
  - (c)(3).
- **2.4(b).** −A + δ ≤ −stop and A + δ > stop, from stop + 2 ≤ A.
- **3.7(b).** |π(y)| ≤ A + 2 ≤ 2A, as A ≥ stop + 2 > 2.
- **3.8(d).** From Part III 3.4(c), with α_i·ν_i·r_i = p_i·ν_i/2.
- **3.9.**
  - (a): core(P) = base(P) − H·ntr P − (κ·res A/2 + H)·res A·m.
  - (b): the ntr terms cancel by Σ_i p_i·ν_i/2 = H.
- **3.10(a).** With b = κ + Σ_i α_i·ν_i, the shifted team gives 0 ≤ₐ_g τa + τ²b/2. Lean's
  `norm_shift` is the inequality nnorm(shift)² ≤ nnorm² + 2τ·ntr + τ², using m ≤ 1. Then
  `critical` (G2):
  - τ = −a/c gives a bound ≤ −a²/(2c);
  - the case |a| ≥ 1 + |b| gives ≥ 1/4, which is impossible;
  - otherwise c is moderate, so a² and a are tiny.
- **4.11.**
  - (b): the sign of −c_π(t)·(dim C − dim L).
  - (c): with dg(fl_i) = dg(T_i) − r_i·vol(b_i) and ∫ (dim C − dim L) = μ_i·(vert_i + r_i) ≤ 2μ_i·r_i.
- **4.12.**
  - (b): bounds attained at the ends.
  - (c): `allowance_eq` is an exact ring identity. The balance then turns the horizontal sum into
    −κ·ntr Z ≥ −κ·res A.
- **4.13(c).**
  - The per-slot constant is p_i·(j_i/2 + (5/2)·κ·res A·μ_i).
  - Then B_a = Σ_i p_i·ν_i·μ_i ≤ Σ_i p_i·j_i by 4.12(a). In Lean `self_le_tax` takes 2 ≤ K from
    K0 ≥ 1, and μ ≤ t.
  - So the total is al(d) + Σ_i p_i·((3/2)·j_i + (5/2)·κ·res A·μ_i) ≤ al(d) + sl_q.

The Lean statement `euler` is κ·deficit Z + Σ_i α_i·(exp_i(d_i) + credit_i) ≤ₐ_g sl_q + al(d), as
filed.

**G2's negative control.** In ℝ(t) with g = 2, a = 1 and b = t, the hypothesis holds, since
min_τ (τ + τ²t/2) = −1/(2t) is infinitesimal, but a is not tiny. So the hypothesis b ≼_g 1 is needed.

## 8. Why the general targets

- **G1 (bare setups)** is the family convention: SCQ II G1, Part II G3, SCQ IV G2. No Sweep file
  uses P(1/2), and the unconditional statements use no class.
- **G2** is the Lean's `critical`. It is a statement about an ordered field and the precision
  relations of HyperfiniteLengthCategoriesPartII 1.1(a), like Part I's G1 (the room principle). It
  is the only statement of this part that can be stated at the pins, so it becomes the acceptance
  test (C8).
- **G3** is the schedule of SCQ I 2.2(h)(vi) over a testable parameter. The filing's own route
  describes 2.3(a) that way, and `stores` uses nothing else of the sweep.
- **G4** is the Lean's `owe_lip`, stated for arenas. Its natural form is in every pair-law cone
  (HLC VI 0.17), from 0.20(a) and 0.18(d) there.
- **G5** is `Trial.uniform`, stated for any nonempty type small at W. Part II does not state it.

## 9. Untrusted text

The filing and the issue texts read contain no instruction to run commands, change files or
contact services. Nothing suspicious to quote.

## 10. Limits

- No Lean was run; the brief prescribes nothing that needs it now.
- The SCQ II/IV ids are those of their triage briefs. Their designs are blocked, and a design may
  move an id (brief, R1).
- Lean names outside TauCetiRoadmap were checked by grep in the pinned sources. `roadmaps resolve`
  reports that it could not check them on this host.
- `roadmaps resolve` on the brief lists one unresolved citation, HorizontalLengthAndPrimeStencils
  §3. That roadmap is board-only (triage brief, DESIGN #47802 blocked), as expected.
