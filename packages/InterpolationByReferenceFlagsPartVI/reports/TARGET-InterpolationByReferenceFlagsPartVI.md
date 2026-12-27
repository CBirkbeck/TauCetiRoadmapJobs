# Triage report: TARGET-InterpolationByReferenceFlagsPartVI (board issue #46420)

Verdict: `part-ii`, name InterpolationByReferenceFlagsPartVI, base InterpolationByReferenceFlags.
Brief: `packages/InterpolationByReferenceFlagsPartVI/target.md`. Manifest:
`packages/InterpolationByReferenceFlagsPartVI/sources.toml` (`sources check`: 0 problems). No text is
missing, so no `needs-references.toml` was written.

## 1. Why this verdict

The filing is the sixth of the eight parts of InterpolationByReferenceFlags that Part I's brief (its
C3) fixes, and its own description of the family agrees with that table. It takes Part IV's sweep
and first-order inequality and Part V's signals and pool inequalities, and builds: the round trip of
two cards, the gain at a link, ridges and the cash-out, legal outputs and rounding of targets, deep
links and tethers, and the joint optimum for one high and two low slots (stated in §10, proved in
§11(d)). It cites Parts I–V by id and restates none of their objects; Parts VII–VIII and
SimultaneousVerticalRestrictionPartIII–IV consume it. That is a continuation in the family's own
direction: `part-ii` on Part I, as for Parts II–V.

## 2. Consolidation (step 0)

I read the full issue bodies of all 260 open `[Target]`/`[Design]` issues (saved to scratch from
`gh issue list`, read-only) and grepped them for the roadmap's name, its abbreviations (RFL VI,
IRF VI, "Part VI §") and its objects (joint optimum, trio, round trip, tether, ridge, deep link,
shortage, cash-out).
- *Consumers, not overlaps:* InterpolationByReferenceFlagsPartVII (#46490), PartVIII (#46622),
  SimultaneousVerticalRestrictionPartIII (#46491, its §§9–10 form τ_p "a trio in the sense of RFL VI
  §10" and take responses) and PartIV (#46554, "given … the joint optimum (RFL VI §10)"). Each cites
  this part and restates nothing of it.
- *Family suppliers:* Parts I–V. Part IV's triage merged on the board as d8a61e7 after this job's
  branch point (read with `git show origin/main:…`); Part V's triage is the open board pull request
  #47963 (head 71a6bfd, read through `gh api … contents`). Both list this part as a consumer, with
  the ids the brief uses.
- *Homonyms:* CalibrationOfShiftedHeightPartII "Trio" (Pas/Cockpit/Trio, matrix actions),
  GaugeChangeByExchangePartIII "trio" (a Lean name in another folder), FrobeniusShearsOnGridsPartII
  "Tether" (Crystal/Lift), SimultaneousVerticalRestriction "tethers" (Crystal/Tether, its 2.13; its
  brief records the clash at its lines 100 and 239). None plans an object of this part.
- Part V 3.6 (the polarization price of two templates, bounded by two signals) is the nearest
  statement in the family: other objects, another statement, cited by neither part.
No merge.

## 3. Ownership searches (step 1)

- `roadmaps grep -i` on main and the open heads (mega-PRs #4629, #7284, #3027, #5447, #2772
  filtered) for: "cone relation", "joint optimum", "round-trip inequality|round trip inequality",
  "deep link", "tether", "\btrio\b", "ridge of", "shortage", "cash-out|cashout". Hits: a tangent-cone
  relation (DeformationAndDerivedPatchingAlgebra), "No equality with the joint optimum"
  (GolombRulersAndPlanarGapCertificates), A. J. Tether (a citation in MinimalRealizationsOfLinearSystems),
  trios of commands (ActivationOfProjectedProductsPartIV 2.4), Gate/Triform Trio
  (PressureLawsAndTaggedPacketsPartVIII), shortage costs (InventoryTheory), the cash-out script
  (SimultaneousArithmeticRealizationPartIII 1.3). All homonyms.
- Board packages (`grep -r` over `packages/`): "round trip" only in review reports of unrelated
  packages; "affordable at" = budgets of ArithmeticTensorPricesPartII; "Relay/" = AX/Relay
  (ActivationOfProjectedProductsPartV) and Shuttle/Relay (RestrictionToSynchronizedIntervalsPartVIII);
  "ConeRel/PlusBound/TotLittle" nowhere. No package restates SQ/Relay, SQ/Trio or SQ/VF.
- Pinned libraries (searched by declaration in `Mathlib/` and `TauCeti/`): `Equiv.prod_comp`
  (`Algebra/BigOperators/Group/Finset/Defs.lean` 743), `Finset.prod_induction` (same file, 619),
  `Fintype.prod_unique` (`…/Finset/Basic.lean` 1062, namespace Fintype), `Finset.prod_mul_distrib`
  (Basic 316), `Finset.prod_comm` (`…/Finset/Sigma.lean` 120), `Finset.sum_mul`/`mul_sum`
  (`Algebra/BigOperators/Ring/Finset.lean` 59, 62), `Fintype.prod_bool` (`Data/Fintype/BigOperators.lean`
  46), `Fintype.prod_sum_type` (same, 268), `oneLePart_def` with its additive form
  (`Algebra/Order/Group/PosPart.lean` 68), `PointedCone` (`Geometry/Convex/Cone/Pointed.lean` 32, needs
  `IsOrderedRing`); Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
  (`TauCeti/Topology/MetricSpace/CATZero.lean` 134). These are the filing's instances and
  comparisons. Neither library has ℝˢ, R_G, flags of this kind, setups, sweeps or pools.

## 4. Supplier ids (step 5)

Each id of the brief's C2 was read at its owner:
- HyperfiniteLengthCategories design README: 3.8 at line 340, (b) testable types, its route "the
  one-point type has internal cardinality 1 = H^0"; 4.9 (382), 4.10 (423).
- HyperfiniteLengthCategoriesPartII design: 1.1 (647; (a) defines x ≺_g y as the failure of y ≼_g x,
  (b) the laws), 1.2 (697), 2.6 (883), 2.7 (955), 3.8 (1031), 4.11 (1240). No 1.3 exists.
- HyperfiniteLengthCategoriesPartIII design: 2.8 (316), 3.9 (391), 3.14 (522; (b) is D on subobjects).
  There is no 3.8, as the Part IV and SCQ IV briefs also record.
- HyperfiniteLengthCategoriesPartIV design: 1.2 (78), 1.3 (108; (a) defines cut maps and their
  action), 1.4 (134), 2.5 (189), 2.7 (258), 4.12 (512).
- HyperfiniteLengthCategoriesPartVI design: 2.5 (296; (c) trace under shift, (d) owe shifting the
  second argument), 2.6 (313; (a) the shifted metric identity, (b) the four-point estimate), 3.10
  (417; (b) owe(X, Y, 0) = over(X, Y), (c) nowe = owe/u). So the filed "§10(a,c) at zero" needs
  3.10(a)–(c), as Part V's brief also notes.
- InternalWeakCurves brief C1 (Layer 1 = 1.1–1.5, Layer 3 = 3.12–3.18) and filed §13 (line 54):
  clause (c) is the rebate bound at fast with degrees moderate at r, as Part VI's 4.8 route uses.
  InternalWeakCurvesPartII brief C1: Layer 2 = 2.7–2.12, 2.12 the graded curve of a station.
- HorizontalLengthAndPrimeStencils brief C2 (§1 → 1.1); its PartII brief C1 (§N(x) = N.m, so §1(a)
  = 1.1); both list Part VI as a consumer (lines 277 and 335).
- SpecializationToCommonQuotients brief C1 (§2 → 2.2); filed §2(a) (correction data: same scales);
  lists Part VI (line 447: §2(a), (c)).
- SpecializationToCommonQuotientsPartII brief table (lines 218–241): 1.1 setups, 1.4 coat, 1.5 tax′,
  1.6 finite types, 2.2 roof(k), 2.6 body, 3.1 Passage with consequences, 4.1–4.4, 5.1, 5.2. Filed
  §5(a)(iii) contains "regular and clean pass from C to every f-moderate C′ ≥ C" and §5(b)(iii)
  "U is stable at (s, f); U ⊓ V and U ⊔ V are paid": the two uses in 3.7 and 5.11.
- RestrictionToSynchronizedIntervals at #9486 (`roadmaps show`): 3.7 "Full stock and repairs on a
  grain", (b) repair(s, u); 4.12 stations.
- InterpolationByReferenceFlagsPartII filed §6(a): side : I → {1, 0} and "grp i = grp j and side i =
  side j imply i = j", so a group holds at most two cards (why a trio has two low slots).
- InterpolationByReferenceFlagsPartIII filed §§3–5: (d) ∫ dim X_t = tr X − res a·dim V; (e) ∫ leak =
  over; 4(b) Huber is nd²/2 when the boxes add up to at most r; 4(c) the window integral of nowe;
  5(b)(2)–(4), (e), (f)(2), (g) (scatter), (j) (four-point in values). Each matches its use.
- Parts I, IV, V: ids from their briefs (Part I's C1 table; Part IV's C1 on the board; Part V's C1 in
  #47963). Their Consumers sections list exactly the Part VI ids of the brief's C2.
- Open pull requests (`roadmaps list`): #7620 RankAndOrderOfVanishing, #9131 RestrictionSpacesOfStations,
  #9230 its PartII, #9330 ExtractionOfGaussianFlags, #9486 RestrictionToSynchronizedIntervals. The
  HLC parts are in ORDER.txt (528–534, same on the board's origin/main); HPS, IWC, SCQ and Parts I–V
  are not.

## 5. Library locators

All fourteen files were fetched through the sources service at commit 25d68c0 (raw.githubusercontent,
author-page); the key file Relay/Height.lean went into the manifest, the others were read without it.
Extraction line = file line + 4. None contains sorry, an axiom or native_decide, and a grep for the
estimate (PNT, Effective, the fixture's field) finds nothing in any of them. Every filed Source line
lands on its declaration:
- Relay/Height: Whole 23, Tall 26, A₀/A₀_ok/wall_le/r_le 30–37, answer_inside…floor_wide 47–56,
  floor_probe 64, now 76, backward 85, bStrip 93, forward_strip 110, pendulum 127, forward 133.
- Relay/Roundtrip: Marginal 27, profile 35, profile_symm 38, prize 44, drift…offsetCost 48–59,
  inequality 61, drift_bound 85, roundtrip 97, prize_bound 117.
- Relay/Margin: err/err_eq/tolerance 23–32, normal 34, width 48, tolerance_ok 59, tol_live 63, reads
  65, logs 68, distortion 72, unit 77, volume 80, margin 87, marginal_low 104, marginal_high 107.
- Relay/Gain: shortage 28, web_whole 33, reply_d₁ 38, whole_difference 44, diff/net/compound 55–88,
  highPrize 92, lowPrize 95, high_gain 100, low_gain 107.
- Relay/Ridge: Ridge…lo_inj 22–35, split 39, north 49, south 53, win 57, loss 60, bridge 62, trace 65,
  stash 74, cover_bridge 79, euler 110.
- Relay/Open: SumPlus.cone 25, instances 37–39, activation…rate_ok 43–47, stipend 49, slack_eq 52,
  cap_eq 58, costTerm 69, fullTerm 72, totalCost 83, objective_eq 86, wins 101, twine 112, twine_eq
  117, twine_bound 122, spend 128, spend_eq 132–139, purse…purse_eq 148–169, cashout 171,
  winter_bound 182, summer_bound 192, high_short 209, low_short 213.
- Relay/Family: pitchRail 23, pitchRail_grid 27, apart_cross 30, family 40, one_run 52.
- Relay/Bound: 27, 31, 35, 46, 53, 58, round 68, paid_face 84.
- Relay/Deep: DeepLink 22, Affordable 32, tiny_tol 43, huge 46, length 51, rebate 60 and cut 76 (both
  private), bill_mod 99, match_zero 103, shift 131, nowe 139, nd 146, square 157.
- Relay/Lip: low_nd 30, Tether 41, match_gap 51, pendulum_bound 63, prize_polar 78, prize_anchor 84.
- Trio: Trio 25–41 (sixteen fields: six data, ten propositions), pH 47, pL 48, grid 51, both 53, C 56,
  error 59–64, through 70, objective 74, Target 82, Team 88, Response 96–112, VFSweep 118–125.
- VF/Pile 25–131, VF/Account 21–95, VF/Close 24–84, at the positions the filing names.
The hypotheses agree with the filing: in particular Tall i j is "j tall over i", high_gain takes
Tall i j and low_gain Whole j with Tall j i (filed 1.3(c)(1), (2)); Marginal, win, purse_eq and
round are stated without Soundness; the Deep (c) lemmas are private.

## 6. M1 locators

The manuscript (OAI26BSD, sha 3f159abc…) is cached; printed page = page position, running heads read
on pp. 123, 310, 313, 315, 431, 435, 445–450. Witnesses (`OAI26BSD line N`):
- Theorem 4.14, p. 123 (line 6062).
- §5.1.2.5 (line 15383, p. 310): the monotone rounding to the return grid by a threshold common to
  all scores (lines 15386–15393, p. 310), matching the Relation of filed §7; "Choosing one sample for
  all remote slots" (line 15559, p. 313, continuing to p. 314), matching the Relation of §11.
- Definition 7.11 (line 21492, p. 431): the average over a uniform offset carries the factor 1/(2r),
  as the Relation of §2 says. Theorem 7.12 (line 21506, p. 432).
- Definition 7.16 and "We need three sweeps" (lines 21681–21696, p. 435).
- Definition 7.23 (line 22150, p. 445); §7.4.6 (line 22158), modularity and the projection onto the
  disjoint source pieces (lines 22233–22240, p. 446).
- §7.4.7 (line 22253, p. 447): m∗ = μ_i·ν_a and agreement of the combined mass to precision M
  (lines 22255, 22294–22297, p. 447); the degree condition −a^(−1/10) (line 22299).
- §7.4.8 (line 22308, p. 448): the three squares (line 22375, p. 449); "The unshifted squares"
  (lines 22401–22402, p. 449); the section ends on p. 450 (line 22434).
The filed text-line numbers are another extraction (offsets of about 620 in chapter 5 and 860–900 in
chapter 7) and are not used.

## 7. Mathematics re-derived

- 1.2(a): adding the integral of 1.1(b) over window i (split into the three filed pieces, the middle
  one a constant) to 1.1(d), the r_j-terms and r_i-terms match exactly the filed e; so
  prof + prize ≤ (sg(R, S) + sg(S, R))/u_X + e is an identity plus the two inequalities. Each δ is
  ≼ Δ·A₀ by marginality on paid flags of box A, drift ≼ r_i·Δ·A₀, ntr ans_i − ntr ans_j tiny at f.
- 1.3(c): the decomposition joint·(pair + P) − α_i·down − α_j·up = α_iα_j(m(pair + P) − s₁ − s₂) +
  α_i(α_j s₁ − down) + α_j(α_i s₂ − up) is a ring identity (joint = α_iα_jμ_iν_j); the first bracket
  is bounded through u₀ − m ≼ m·τ, the last two are ≤ₐ_g 0 by Part V 5.9(b), (c).
- 2.5(a): with HLC II 1.1(a)'s definitions, ≼₊ is a cone relation (|x + x′| ≤ s^max(n,n′)(y + y′) as
  s ≥ 2 and y, y′ ≥ 0); "(x = 0 or x ≺ y) and y ≥ 0" is one too (s^n|x + x′| < y + y′ when either is
  nonzero). Controls: without y ≥ 0, x = x′ = 1, y = 1, y′ = −1 breaks addition for ≼ (x ≼ 0 forces
  x = 0); without "x = 0 or", 0 ∼ 0 fails since 0 ≼ 0. In ℝ the two relations are {y ≥ 0, y = 0 ⇒ x =
  0} and {x = 0, y ≥ 0}, both pointed cones.
- 4.8(c): with leak(A, B) = dim(A ⊔ B) − dim B (modularity), (b) for V and for the paid U ⊔ V gives
  D =ₐ_m leak(F(U ⊔ V), F(U) ⊔ F(V))/u_P ≥ 0, and the rebate bound gives the upper side.
- 4.9: (a) is the four-point estimate for (F(C), F(T), F(X), L(T′)) with nd(F(C), F(T)) ≤ r_i;
  (c) uses the scatter identity nd(C, T)²/2 + r·nd₁(a, C) = (nd(T, a)² − nd(C, a)²)/2 and the
  four-point estimate for (C, T, a, X). Both check.
- 5.11: stop + 2 ≤ 24A and 21A + 2 ≤ 24A for A ≥ 1; whole: 2A ≤ 4A; tall: 6A ≤ 20A;
  act_H·μ_H·act_i·ν_(L_i) = 320A²·rate; 576/320 = 9/5; stip_i ≤ 72·act_i(tax′ + κAμ) since tax′ ≥ 0;
  c = |y|/err_τ works (and c = 0 if err_τ = 0, which cannot happen as act_H²μ_Hν_H > 0).
- Why two low slots: Part II's sides are Boolean, so one group holds at most two cards, and a ridge
  puts all low cards in one group. A joint optimum with more low slots is therefore not a
  generalization the sources support; none was added.

No filed statement is false as written; the corrections are of supplier letters (HLC VI 3.10(a)–(c),
HLC III 3.14(b) for leak of subobjects, RankAndOrderOfVanishing 4.1) and of notation (C6).

## 8. Generality (step 3)

- G1 (bare setups), as in Parts IV–V and SCQ II: the fourteen files never use the estimate; links
  keep it through their pool crossings.
- G2 (rounding to any uniform grain, 3.7(e)): the filed 3.7(c) uses the sweep only through F_i, s_i
  and η, and the Lean's round works with any grid; Parts VII–VIII apply it at their own sweeps'
  faces.
- Considered and not added: a joint optimum over general ridges or more low slots (see §7); the
  split identity of 2.4 (a Mathlib instance, cited).
- Suggested.lean: only 2.5(a) is statable at the pins (cone relations, sums, the two HLC II
  relations as local definitions, optionally the PointedCone comparison).

## 9. Sources and untrusted text

OAI26BSD and OAI26lib were fetched from the authors' repository (author-page, Apache-2.0) through the
sources service; no other text is needed. The filed text and the other issues contain no
instructions addressed to the worker; nothing suspicious was found.
