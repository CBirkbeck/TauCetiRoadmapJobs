# Report: TARGET-PointInsertionForFlagsPartIII (board issue #46194)

**Verdict: `part-ii`**, name PointInsertionForFlagsPartIII, Base PointInsertionForFlags. The brief is
`packages/PointInsertionForFlagsPartIII/target.md`.

## Why this verdict

- The target is the third of six filed parts that share one Scope paragraph.
- It applies Part I's relations at b ∈ R_G, its averages, systems of labels, twists and pencils. It
  applies Part II's labels of a desk and semistable labels. Neither part has flags, levies or charges.
- So it continues the roadmap in its own direction and starts where Parts I and II stop.
- The family's precedent is that every later part takes the roadmap's Part I as Base
  (SpecializationToCommonQuotientsPartIII and PartIV, SimultaneousGaussianFramesPartIII,
  EllipticCurveEnvironmentsPartVII, on the board's main). Part I's brief says the same of Parts II–VI.
- **No merge.** No open target or design plans the same objects (below).
- **No duplicate.** No roadmap, open PR, board package or pinned library states them (below).

## Searches

**Board.**
- Read the sibling briefs: `packages/PointInsertionForFlags/target.md` and
  `packages/PointInsertionForFlagsPartII/target.md`, and their filed texts.
- Saved the current issue bodies of #46092, #46093, #46310, #46406 and #46660 into the job's scratch
  (read-only `gh issue view`), and later #46240, #47419, #47030, #47506, #47658 and #46405.
- Board issue search (`gh issue list --search … in:body`) for each of: Kite; levy; "interaction
  charges"; "penalised barycentre"; "barycentre inequality"; sqDist; "clamp" with "squared
  distance"; "layer cost"; "Moreau" with "flags"; polarisation with flags.
  - "Kite" and "levy" hit only Parts III, IV and V.
  - "interaction charges" hits only Parts III and IV.
  - The other hits are other objects. I read each one's Source lines:
    - InterpolationByReferenceFlagsPartIII clamps one flag about another (SQ/Meter);
    - GaugeChangeByExchange has clamp_r(Y, X) (Assembly, Pas, WFlags files);
    - ClippedMotionOfFlags restates Pas, Torque and Assembly files;
    - PresentationsOfRampStatesPartII works on points of an arena (Spectral/Fee/Sum);
    - the hits on #47658 and #46405 were search noise: neither text contains "layer cost".
- Parts IV and V (#46310, #46406) restate disjoint library files:
  - Part IV: Mill/{Basic, Meets, Bid, Run, Stairs, Core, Length, Record, Bill};
  - Part V: Mill/Decode, Desk/Repair, Kite/Code, Kite/Stair, Joint/{Proxy, Refined}.

  These fifteen are the "fifteen further files" that the filing leaves out. This part restates
  Kite/{Basic, Charges, Quad, Root, Split, Pencil, Sample} and Desk/Levy.
- The ids that Parts IV and V cite of this part (filed numbers) were extracted from their texts. They
  are listed in the brief's Scope table. Part VI's "PartIII" citations are
  SimultaneousTranslatedFlagsPartIII.

**Roadmaps on main and open roadmap PRs.** `roadmaps grep -i --fixed`, one phrase per call, in a
background loop: Kite/; Desk/Levy; levy; system of charges; quadratic charge; root statement;
interaction charge; concave function of; monotone modular; penalised barycentre; sampling theorem;
loss levy; weighted squared-distance; bridge.
- No match for "Kite/", "Desk/Levy", "system of charges", "quadratic charge" or "loss levy".
- "levy": only Lévy measures and processes (EntropyMethodAndProductConcentration's `levy`,
  GrowthFragmentations, OneParameterSemigroups, ArithmeticDynamics), recorded as a homonym.
- "root statement", "bridge": unrelated uses.
- "interaction charge": one docstring of CoulombAndRieszGases (main), unrelated.
- "penalised barycentre": CATZeroSpaces §3.5 at the head of PR #9486 (RSI's addition) and
  RestrictionToSynchronizedIntervals 0.23. Both are comparisons only.
- "sampling theorem": SamplingFromExpandingNetsPartII 4.19 (PR #9109; linear maps from labelled
  records and expanding nets), SpectralSparsification 2.2, and analytic sampling theorems. All are
  different statements; I read SFEN II's summary.
- "concave function of": only the example min(|S|, 4 − |S|) in GraphConnectivityAndFlows' Checks,
  and unrelated uses.
- "monotone modular": only descriptions of `TauCeti.RankDegree`.

**Supplier designs on the board** (read in `packages/<Name>/design/README.md` or the package README):
HyperfiniteLengthCategories I–VI, ExtractionOfGaussianFlags, RestrictionToSynchronizedIntervals. On
main I read GraphConnectivityAndFlows §4.1, CATZeroSpaces §3.3 and MatroidOptimization §4.1.

**Pinned libraries.**
- Mathlib: grep for "submodular" over all of Mathlib found the matroid ranks
  (`Matroid.eRk_inter_add_eRk_union_le`, `Matroid.cRk_inter_add_cRk_union_le`) and one private
  lemma of additive combinatorics. Nothing on lattices. Also read: `ConcaveOn`, `ConcaveOn.inf`,
  `ConcaveOn.comp`, the slope lemmas of Analysis/Convex/Slope.lean, `Nat.le_ceil` and
  `Nat.ceil_lt_add_one` (Algebra/Order/Floor/Semiring.lean). Each filed Mathlib locator names the
  declaration the filing says.
- Tau Ceti: every file mentioning `IsSubmodular`. Order/Lattice/Submodular.lean has the definition
  and closure lemmas. Order/HarderNarasimhan/Shift.lean has
  `TauCeti.RankDegree.isSubmodular_sum_range_rank`, the only concave-of-modular statement: an
  ℕ-valued rank and partial sums of an antitone sequence. The rest are matroid rank, greedy,
  convex-game and cut-capacity files. Grep for "concave" with submod/card/modular found only the
  docstring of Shift.lean.

## The addition A1 (filed §6, "Addition to GraphConnectivityAndFlows §4.1")

- **The statement.** f∘ρ is submodular for ρ monotone and modular from a lattice into an ordered
  abelian group, when f has nonincreasing increments; in particular for every concave f.
- **Where it stands.** It is stated nowhere in this generality:
  - Mathlib has no lattice submodularity;
  - Tau Ceti has only the ℕ-rank partial-sum case;
  - MatroidOptimization §4.1 has the cardinality iff, over Finset with real values;
  - no roadmap states the lattice form.
- **Recorded** as an addition, whole, with the two library statements named as its instances
  (comparisons).
- **I checked the filed proof.** z ≤ x, y ≤ w and z + w = x + y, by monotonicity and modularity.
  The increment inequality at z ≤ y with h = x − z = w − y gives the claim. The concave case is the
  convex-combination argument.
- **Its id.** GraphConnectivityAndFlows Layer 4 already has two pending additions, both numbered 4.5:
  - RestrictionToSynchronizedIntervals' monotone minimisers (board `additions.json`, PR #9486);
  - VerticalFluxReductionPartII's tilted maximisers (its `additions.json`, open PR).

  So A1's id is left to packaging.

## Checks of the filed routes

Each route was re-derived against the cited supplier clauses, read at their current ids (the C2 table
of the brief).

**§1.**
- The laws cited for mom, ⟨·,·⟩ and costs are HyperfiniteLengthCategoriesPartIV 3.10(a), (c),
  3.11(c), 2.7(e), and HyperfiniteLengthCategoriesPartVI 3.10(b), 4.12(d), 4.13(a), as filed.
  - Example: lift(shift(X, a), h) = lift(X, h) + res(a)·(h(⊤) − h(⊥)) gives shift invariance of
    costs, since h(⊥) = h(⊤) = 0.
- (b): 2.6(a) of HLC IV with upper end 0, and ∫_(a,0] h(⊤) = −res(a)·h(⊤).
- (c): box −a and 3.11(c).
- (d): the clamp's cut is ⊥, ⊤ or X_t (HLC IV 1.4(d)), and ∫ is monotone (2.5(c)).
- (e): D ≥ 0, D(⊥, ⊥) = 0 and D(·, ⊤) = 0; the density of leak_f(X, X) is D(f(X_t), X_t).
- (a): the frame route (HLC IV 3.8(c), (d), 3.9(a); HLC VI 4.12(d)) is correct.
- I also found a shorter route through HLC VI 2.6(e) (sorting: d(X ⊔ Z, Y ⊔ Z) ≤ d(X, Y), and the
  same for ⊓) on fine points (HLC VI 3.10(a)). The brief records it as C7.
- The remark "dim V = 0 gives ⊤ = ⊥" holds because dim is strictly increasing (HLC IV Conventions).

**§2.**
- (a): HLC II 4.12(d) with Part I 1.2(b).
- (b): termwise by 1.1(a), (d), using w_i·r_i ≥ 0, M ≥ 0, S ≥ 0 and w_i·mix_i ≥ 0.
- (c): HLC IV 3.11(a), shift(shift(X, a), b) = shift(X, a + b).
- The Check: one index gives 0 =ₐ 2S, against 1 ≼_b S. The two-index example has M = 1, S = x and
  Σ_j w_j t_ij = 2x = mix_i.

**§3.**
- (a)(i): the indicator bounds; ∫ of 1_(s,0] and of 1_(s−ε,0] is −res s.
- (a)(ii): dim(U ⊓ W) − dim W = dim U − dim(U ⊔ W), and the constant term has lift 0.
- (a)(iii): antitone cuts.
- (a)(iv): exchange of the two integrals (HLC IV 2.5(d)). Checked on const_c, a ≤ c ≤ 0:
  ∫_(c,0] (−t)dt = c²/2 = ⟨const_c, const_c⟩/2.
- (b): Int(π) + Br = (Int(q_i) + Int(q_j))/2 by the identity for π; symmetry; clause (8) multiplied
  by w_i·q_i/2 and summed over a type small at b.
- (c):
  - Φ = P + a constant;
  - P(scale(X, val s)) = s·P(X) + S·(s² − s)·⟨X, X⟩/2;
  - d·Δ ≤ₐ_b d²·N with N ≼_b 1;
  - the choice d = min(1/2, Δ/(1 + 2|N|)) gives Δ ≤ₐ_b 0;
  - Σ_i w_i·mix_i = 2MS, and the expansion of Rad;
  - (b) at q_i = ⟨F_i, F_i⟩ and π_ij = ⟨F_i, F_j⟩; then (ii).

  Every step holds. The library's `root` has exactly these hypotheses, with its private
  slope_rule and potential_scale as the two scalar steps.

**§4.**
- (a): w = L/(1 + 2κ) has 1 ≼_s w; f ≤ₐ w·H at every cut; the levelwise comparison of HLC IV 2.5(f)
  with t ≼ 1 at val s on (−e, e]; L − w·κ ≥ w gives the contradiction.
- (b): cutwise.
- (c): Part I 4.10(b), (c) with u∘q = v; d₁ = tr Y − tr X for X ≤ Y (HLC IV 2.7(a)).
- (d): Part I 4.10(d), integrated.
- (e):
  - Tw clauses (3), (4) give 0 ≤ p ≼_r 1;
  - f = H∘lo + H∘hi − 2(H + p·ℓ_q);
  - the two forms of Part I 4.10(e) give the two conditions of (a);
  - leak(v(U), u(U)) = D(q(U), U)/ℓ₀ = ℓ_q(U) at dim V = ℓ₀.
- **G1.** Re-deriving (e) showed that nothing uses v invertible or dim V = ℓ₀.
  - For v an endomorphism commuting with u, hi and lo are cut maps (HLC IV 1.3(a)), since u is
    bijective.
  - len ⊤ ≼_r 1 holds automatically: A is bounded by clause (2) of Tw(A, l; p), and Part I 2.3(f)
    applies.
  - With λ′ = D(q(·), ·)/ℓ₀, the route gives the bound with leak_q(X, X)/ℓ₀. This is the brief's G1.
  - Part I 4.10 states its (b)–(e) for f bijective and g arbitrary, so this is the supplier's own
    generality.

**§5.** All six steps hold:
- (1) d = √(T/p) ∈ m_b and T ≺_b p·d.
- (2) Lifts ω_i with res ω_i = w_i (HLC II 2.7(b)), and 0 ≤ max(ω_i, 0) ≤ |val M| + 1.
- (3) The grain line(−nε, ε, n) (EGF 3.10(d)) has hi s = 0, lo s ≤ a′ − 1 and cells of mass 1/T. It
  is nonempty, and every X_i is within [lo s, 0].
- (4) Picks minimising c_i on cells (EGF 3.10(c)) give lift(Y_i, c_i) ≤ lift(X_i, c_i). The moment
  error is at most 1/T, from shift(X_i, −ε) ≤ Y_i ≤ shift(X_i, ε), the monotone slopes of moment
  (HLC IV 3.10(c)) and the shift law (3.10(a)).
- (5) Σ_j f(row)/T = lift(Y_i, f) (EGF 3.10(b), hi s = 0, f(⊤) = 0). lift(Y, D(U, ·)/dim V) =
  −mom(Y, U), because D(U, W) = dim U − dim(U ⊓ W).
- (6) res|J|ₕ/T = res|I|ₕ·(−res lo s); sums over the small I (Part I 1.1(b)).

The library's Sound and Recipe have exactly the filed clauses.

**§6.**
- (c): |deg_A ⊤| ≤ σ from Part II 1.1(d) at (⊤, ⊥); the Lipschitz bounds 2σ and 4σ; ϱ_A ≥ 0 from the
  three upper bounds of exc_A; ϱ_A(⊤) = 0 and ϱ_A(⊥) = 0.
- (d)(iii): len is modular, so deg_A(⊤)·len cancels; −deg_A by (ii); tent_A∘len by A1.
- (e): IWC 3.17(b) at (φ_A(U), ⊥) and ϱ_A(i(U)) − ϱ_A(U) = deg_A U − deg_A(i(U)).
- (f): Part II 2.3(b) at c = 0; 0 ≤ tent_A ≤ slack_A on [0, 1].
- (a): HLC V 4.15(b), (c) assume wealth outside two clauses. Full stock includes wealth
  (HLC V 3.14(c)), so the hypothesis "C has full stock" covers it. That is why the brief makes
  HLC V 3.14(c) the cited class and moves RSI 3.7(a) to prose (C5).
- The filed note that 4.15(c) and IWC 2.6(c) have outlines as routes at their owners is accurate:
  HLC V 4.15's route says "an outline of the collection's steps".

**§7.** Spot-checked against M1:
- The two cuts uU + vU and v⁻¹U ∩ u⁻¹U, and a(U) with the lengths ℓ(U) ± a(U), are on p. 465
  (OAI26BSD lines 23154–23161).
- Theorem 7.29 and (7.7) are on p. 452 (OAI26BSD lines 22513–22529).
- Example 7.30 is on p. 452 (OAI26BSD line 22530).
- The other comparisons are the filer's reading. The design keeps them as comparisons, at the pages
  of the brief's C3.

**Cited supplier clauses.** Each was read at its id:
- HLC IV 1.3(a), 1.4(d), (e), 2.5(c)–(f), 2.6(a), (b), 2.7(a), (e), 3.8(c), (d), 3.9(a), 3.10(a),
  (c), 3.11(a), (c);
- HLC VI 3.10(a)–(c), 4.12(d), 4.13(a), 2.6(e);
- HLC V 3.14(c), 4.15(b), (c);
- HLC II 2.7(b), 4.12(a); HLC I 3.8(b);
- EGF 3.10(a)–(d); RSI 3.7(a), 2.5, 2.6;
- Part I filed §§1, 2, 3 (with (f)), 6 (clauses (1)–(5)), 10 (with (e));
- Part II filed Notation, §§1 (with (a), (d), (e)), 2(a)–(b), 3 (with (b));
- GraphConnectivityAndFlows §4.1, CATZeroSpaces §3.3, MatroidOptimization §4.1.

## Library locators

Fetched through the sources service (cache only, key OAI26lib, commit 25d68c0). The eight restated
files are MW/Kite/{Basic, Charges, Quad, Root, Split, Pencil, Sample} and MW/Desk/Levy. The ten
located files are Kite/{Stair, Code}, Desk/Repair, Mill/{Stairs, Bill}, Stage/Height and
Rotor/{Stock, Roll, Flight, Exact}.

A small declaration lister read each file. File line = extraction label − 4, checked on Kite/Charges,
where `structure Kite` is at OAI26lib line 21 of the extraction, file line 17 as filed.
- Every filed `file:line` of the eight restated files names the declaration the filing says.
- The private steps are as filed: Root has slope_rule and potential_scale (and the unfiled mix_sum);
  Sample has mom_round, weights, cell_grid and cook; Levy has tent_quad.
- None of the 18 files contains sorry, admit, axiom or native_decide. Each has two to four
  `set_option` lines, not to be copied.
- I read in full: Kite/Charges (Kite, Good, target, bridge, radius, Wins), Kite/Root (potential, hit,
  interaction, slope_rule, potential_scale, root), Kite/Split (test_le, loss, loss_cost),
  Kite/Pencil (split_loss, price_size, split_cost), Kite/Sample (Roll, bank, Sound, Recipe, sample)
  and Desk/Levy (Home, excess, slack, tent, rate, levy, rate_submod, rate_move, Home.*). They match
  the filed definitions and statements.

## Manuscript locators

M1 is OAI26BSD, December 19 edition, sha256 3f159abc…, cached. The page markers and running heads
show printed page = page position (OAI26BSD line 22512: running head "452" under the marker of
page 452; line 23153: "465").

| Item | Extraction witness | Printed page |
| --- | --- | --- |
| Lemma 3.19 | OAI26BSD line 1843 | 38 |
| Theorem 7.29, (7.7), Example 7.30 | OAI26BSD lines 22513, 22526, 22530 | 452 |
| §7.5.8 | OAI26BSD line 23133 | 464 |
| (7.8) | OAI26BSD line 23169 | 465 |
| §7.5.9, Definition 7.42 | OAI26BSD lines 23173, 23192 | 465 |
| Definition 7.43 | OAI26BSD line 23233 | 466 |
| §7.5.10 | OAI26BSD line 23249 | 467 |
| Definition 7.44 | OAI26BSD line 23338 | 468 |
| §7.5.11, Definition 7.45 | OAI26BSD lines 23469, 23486 | 471 |
| (7.9) | OAI26BSD line 23540 | 472 |
| §7.5.12 | OAI26BSD line 23567 | 473 |
| the interaction inequality | OAI26BSD lines 23650–23660 | 474 |
| end of the proof | OAI26BSD line 23697 | 475 |

The filed "l." numbers are lines of the filer's own text. They are offset from the worker's
extraction by 906 at Theorem 7.29, about 930 in §7.5.8–§7.5.9, and about 945 from Definition 7.45 on.
They are not locators, and the brief forbids them (C3).

## Sources and the manifest

- `packages/PointInsertionForFlagsPartIII/sources.toml` has two entries, OAI26BSD and OAI26lib.
  Both were added by `sources fetch --manifest` (author-page, certified). Authors, title, year, venue,
  version notes, locators and cited_for were completed by hand. `sources check`: 0 problems.
- Both keys are the family's existing keys. No text was missing, and `needs-references.toml` is not
  written.

## Suspicious text

None. The filed text, the sibling issues and the library files contain no instruction addressed to
the reader.

## What the design must watch (summary of the brief's Risks)

- Suppliers are not on main: HLC I–VI and EGF are designs or open PRs; Parts I and II are blocked
  designs; InternalWeakCurves is held. So the section check will report UNRESOLVED until they are
  PRs: use the bare form at packaging.
- A1's id collides with two pending GraphConnectivityAndFlows 4.5 additions.
- 4.6(a) is T1 relative to two outlines at their owners.
- Nothing is statable at the pins (C10).
