# Triage report: TARGET-InterpolationByReferenceFlagsPartVIII (board issue #46622)

**Verdict:** `part-ii`. The name is InterpolationByReferenceFlagsPartVIII, and the base is
InterpolationByReferenceFlags. The brief is `packages/InterpolationByReferenceFlagsPartVIII/target.md`.

The filing is the eighth and last part of the family. Part VII states the interpolation theorem
(its 1.5(b)) and builds the objects its proof runs on. This part proves the theorem, given Soundness
and Tight. It shows that every family of references of every tableau is an award. No other target,
design, roadmap or library owns that proof or its estimates. So it is neither a merge nor a
duplicate.

## 1. What I read

- **The filing.** I read the whole of `packages/InterpolationByReferenceFlagsPartVIII/filed.md`:
  the Scope and status paragraphs, Owned elsewhere, the Notation, §§1–10 with their Routes, Checks,
  Relations and Source lines, Why, Known sources and Licence.
- **The family's briefs.**
  - Part I: `packages/InterpolationByReferenceFlags/target.md` and `filed.md`.
  - Part III: `packages/InterpolationByReferenceFlagsPartIII/target.md` and `filed.md`.
  - Part IV: `packages/InterpolationByReferenceFlagsPartIV/target.md`.
  - Part V: `packages/InterpolationByReferenceFlagsPartV/target.md` and `filed.md`, on the board's
    main at 4abcbdd.
  - Part VI: its brief and filing at the head a93fef4 of board pull request #47978, which is not yet
    merged.
  - Part VII: its brief and filing at the head f9c52423 of board pull request #47976. That brief
    merged during this job as board commit 9e4fd28, with no difference from the head I read.
- **The suppliers' accepted designs.** I read the READMEs on the board of HyperfiniteLengthCategories
  and its PartII, IV and VI (`packages/HyperfiniteLengthCategories*/design/README.md`). I also read
  the briefs of SpecializationToCommonQuotientsPartII and PartIV.
- **The library.** I read the ten files of lean/OAI/NumberTheory/RankCircuits/SQ/Endgame and
  EllipticRank/Down/Finish.lean and Test.lean, at openai/math commit 25d68c0, through the sources
  service (§5).
- **M1.** I read paper.pdf at the same commit through the sources service (§6).

## 2. Consolidation with the open targets and designs

- **All 260 issues read.** I read the bodies of all 260 open `[Target]` and `[Design]` issues of the
  board (`gh issue list --state open --limit 2000`, read only) and grepped them:
  - "InterpolationByReferenceFlagsPartVIII" occurs only in #46622, this target.
  - "SQ/Endgame" or "Endgame/" occurs only in #46622 and #47981 (Part VII's design).
  - "interpolation theorem/statement" occurs only in the family's issues: #46420, #46622, #47862,
    #47900, #47929, #47969, #47972 and #47981.
  - "InterpolationByReferenceFlags" occurs in the family's issues and in thirteen others.
- **The thirteen others.** Each cites another part of the family, never this one or Part VII:
  - SimultaneousVerticalRestrictionPartIII and PartIV (#46491, #46554) cite Part VI §10, the joint
    optimum.
  - ClippedMotionOfFlags I–III (#47030, #47379, #47492) cite Part I §§1–2.
  - StabilityCriterionForTranslations I–II (#47513, #47628) cite Part I §§4, 8 and Part V §7(a).
  - GaugeChangeByExchange I and III (#47419, #47618) name the family.
  - CalibrationOfShiftedHeightPartII (#47029) cites Part III.
  - PresentationsOfRampStatesPartII (#47506) cites Part II §1.
  - PointInsertionForFlagsPartIV (#47946) cites Part II §10(a).
  - SimultaneousVerticalRestriction and its PartII (#47932, #47947) name the family.

  These share suppliers and an area. They do not share objects, so they are not merges.
- **Part VII.** Part VII (DESIGN #47981, blocked) states the theorem, and this part proves it. Part
  VII's brief already assigns the proof here (its C4, C9, R4), and lists this part as its only
  consumer. The items differ and the supply runs one way, so this is no merge. Part VII's eight
  Endgame files are Money, Tableau, Game, Targets, Reference, Canals, Study and Close. This part's
  ten are Anchor, Echo, Winter, Cashout, Settlement, Tighten, Tests, Solo, Ship and Close. Close.lean
  is named by both: Part VII names it only as "proved in Part VIII", and the theorem and the instance
  are restated here.

## 3. Duplication searches

- **Roadmaps and open pull requests.** I ran `roadmaps grep --fixed --readme-only` over main and the
  open pull requests:
  - "InterpolationByReferenceFlags": no match.
  - "SQ/Endgame": no match.
  - "reference flags": no match.
  - "Endgame" without `--fixed` hits only two bulk pull requests (#3027, #6810). They touch hundreds
    of unrelated READMEs, where the word means the end of an unrelated proof.
- **The name.** InterpolationByReferenceFlagsPartVIII is used by no roadmap on main, no open pull
  request (the job's list of open roadmap pull requests) and no other board package.
- **The objects.** I searched by object:
  - Tableaux, studies, references on a grid, awards, invoices, the cash-out of a study, funded
    sets, the route reward with reserve and rent, and the tightening lemma: no owner outside the
    family.
  - The standard notions the filing names have owners on main, and are compared only:
    - Reshetnyak's quadruple inequality: CATZeroSpaces 1.3 (README heading "1.3 Reshetnyak's
      quadruple inequality and the quadrilateral characterization").
    - The Huber score: MathematicalStatisticsFoundations 9.2 ("9.2 Distances and scores", with
      `max (-k) (min k x)`).
    - The Moreau–Yosida functional: OptimalTransport 10.4 ("10.4 Moreau--Yosida resolvents and
      implicit Euler steps", naming `TauCeti.moreauYosida`).
- **The pinned libraries.**
  - Tau Ceti has `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (CATZero.lean line 134),
    `TauCeti.huberScore` (HuberScore.lean line 39) and `TauCeti.moreauYosida`
    (MoreauYosida/Basic.lean line 88).
  - Mathlib has the finite-sum steps:
    - `Fintype.sum_sum_type` and `Fintype.sum_bool`, the additive forms in
      Data/Fintype/BigOperators.lean;
    - `Finset.sum_sub_distrib`, the additive form of `Finset.prod_div_distrib` (Defs.lean line 678);
    - `Finset.sum_congr` and `Fintype.sum_unique` (Basic.lean lines 110 and 1062);
    - `Finset.sum_nonneg` and `Finset.single_le_sum`, the additive forms of `one_le_prod` and
      `single_le_prod` (Order/BigOperators/Group/Finset.lean lines 161 and 276). Their primed
      multiplicative names are deprecated aliases since 2026-09-01.
    - `Finset.sum_mul`, `Finset.mul_sum` and `Finset.sum_div`.
  - Mathlib also has `oneLePart_def` (PosPart.lean line 68) and `Set.projIcc` (ProjIcc.lean line 47).
  - Neither library has ℝˢ, R_G, setups, flags of this kind, sweeps or studies.

## 4. Supplier ids (filed § → id at the owner)

Each id below was read at its owner. C2 of the brief records the full table.

- **HyperfiniteLengthCategories 3.7(a)** is "Hyper arithmetic and internal arrays". It proves that
  ℝˢ is a linearly ordered field (the filed "HLC I §7(a)").
- **HyperfiniteLengthCategoriesPartII.**
  - 1.1(a), (b) define the relations and give their laws; 1.1(a) defines ≺ as the failure of the
    reverse ≼.
  - 1.2(d) defines moderate and tiny elements.
  - 2.6(a), (b) give the residue field and the residue map.
- **HyperfiniteLengthCategoriesPartIV.**
  - 1.2 has flags; 1.3(a) has ⊓, ⊔ and cut maps; 1.4(d) has shift.
  - 2.7(a) has "over ≤ d₁", and over increases in its first argument.
  - 3.11(b) says that shifting both flags leaves over and d₁ unchanged.
- **HyperfiniteLengthCategoriesPartVI.**
  - 2.6(b) is the four-point estimate; 2.6(c) makes d a metric.
  - 2.7(c) gives \|tr X − tr Y\| ≤ d₁(X, Y) and the bounds on tails.
  - 3.10(c) gives nd₁ = d₁/u.
- **SpecializationToCommonQuotientsPartII.** Its letter scheme is §N(x) = N.m: 1.1, 2.2, 4.1, 4.2,
  4.3, 4.4. SpecializationToCommonQuotientsPartIV's G2 defines a sound bare setup, at which Tight's
  clauses hold.
- **Part I** (its C1: §k = L.k in four layers):
  - 2.6(1)–(3), (5) and 2.8(c), (d)(2);
  - 3.9(a), (b);
  - 3.11(b)(1), (4): a clean flag is fixed, and height ≥ 0;
  - 3.11(c): 0 ≤ₐ_W deficit, given Tight;
  - 3.12: u_(X(s)) = res μ_s;
  - 3.12(c)(7): low heights. Part I's C1 itself names "§12(c)(7) is 3.12(c)(7)".
- **Part III** (its C1):
  - 1.1(a)(2), 1.1(c)(1), (2);
  - 3.4, with huber = (nd² − ntail(X, Y, −r)² − ntail(Y, X, −r)²)/2;
  - 3.5(b)(2), (4), (5), (h), (i), (j), read at the filing;
  - 4.6(e), the recoil inequality, with the hypotheses that the route of 3.6(b) checks.
- **Part IV** (its C1): 2.6(c), 3.9, 3.10, 4.11, 4.11(a), 4.13.
- **Part V** (its C1):
  - 1.2(a): 0 ≤ dp, moderate at g;
  - 2.3(a): 0 ≤ fund_i(p);
  - 3.6: templates;
  - 4.7: loss(d; a) = over(base, rep) + over(fl, foot);
  - 4.8: rent_c = α_i·α_j·2(r_i + r_j)·dp_c·(loss(d; a) + loss(d; b));
  - 5.10(a), (b), read at the filing.
- **Part VI.** Its brief's C1 at #47978 has these layers: 1.1–1.3, 2.4–2.5, 3.6–3.7, 4.8–4.9 and
  5.10–5.11. Its C4 gives the statuses, and its Consumers list already records this part's ids
  (1.1, 1.1(a), 1.2(b), 1.3, 1.3(d), 2.4, 2.5(c)–(f), 3.7(a)–(c), 4.8, 4.9(b), (c)).
- **Part VII.** Its brief's C1 has 1.1–1.5, 2.6–2.8 and 3.9–3.12. I read each clause this part cites
  in Part VII's filing at the head f9c52423:
  - 1.1(b): the four clauses of W, among them ε ≺ 1, λ ≼ 1, 1 ≺ b and b·ε ≺ 1, which G2's instance
    uses;
  - 1.5;
  - 2.6(a)–(d);
  - 2.7(1)–(5);
  - 2.8, 2.8(a)–(c);
  - 3.9;
  - 3.10, 3.10(a)–(d);
  - 3.11(a)–(c);
  - 3.12, 3.12(a)–(d).
- **RankAndOrderOfVanishing.** The filed "§5" for P is 4.1, P(1/2), at #7620, as in the family's
  briefs.

## 5. The library: Source lines and class variables

- **Fetching.** The service's extraction of a .lean file has four header lines, so file line N is
  extraction line N + 4. Every filed file:line pair lands on the declaration it names. Some
  witnesses, in extraction lines:
  - Anchor (OAI26lib, Anchor.lean): comparison at line 40 (filed :36), global_sq at 109–116 (filed
    :104–112), stabilizer at 147 (:143), tighten at 157 (:153), coarse/rho/Pa_near/P_near at
    166–179 (:162–175).
  - Echo: huber_lower at 29–51 (:25–47), hd_le at 54 (:50), Sharp.echo_le at 65 (:61), Sharp.tight
    at 81 (:77).
  - Winter: stripe at 34 (:30), winter_bound at 56 (:52), tiny_swing at 62–74 (:58–70), winter_eq
    at 92 (:88).
  - Cashout: spend_lower at 88 (:84), Funded at 110 (:106), cashout at 124 (:120), the moderation
    lemmas at 132–151 (:128–147).
  - Settlement: tether at 29 (:25), settlement at 65 (:61), Sharp.invoice at 81 (:77).
  - Tighten: C_feasible at 47–66 (:43–62), References.near at 103–114 (:99–110).
  - Tests: round at 27 (:23), probe at 74 (:70), joint at 106–116 (:102–112).
  - Solo: solo at 33–62 (:29–58), Reference.single at 73–83 (:69–79).
  - Ship: ship at 108 (:104), Sharp.ship at 120 (:116).
  - Close: Tableau.award at 31–46 (:27–42), engine at 50–55 (:46–51).
  - Down/Finish.lean: finish at 23–31 (:19–27). Down/Test.lean: arithmetic at 27–31 (:23–27).
- **The statuses agree with the class variables.**
  - Each Endgame file opens with `[Soundness] [Tight]`, except Tests (only Soundness, with Tight
    added before probe) and Solo (no class until Reference.single).
  - These omit both classes, which agrees with "no class": global_sq omits Tight; huber_lower,
    hd_le, tiny_swing, empty_funded, release_nn, over_le, Tests.box and Tests.fits omit both.
- **Clean files.** None of the twelve files contains sorry, an axiom or native_decide. None of the ten
  Endgame files names PNT.Effective (P(1/2)). Down/Finish and Down/Test take it as an argument of the
  assembly.
- **Lean names that collide with the family's words** (brief, C5 and C6):
  - Lean thrust is the filed Θ; the filing itself warns that it is not Part IV's thrust(d).
  - Lean polar is the filed sq_i, not Part VII's polar.
  - Lean chip is hp_(i,j).

## 6. M1: pages and Relations

- **Pages.** Printed pages equal page positions. Running heads read at OAI26BSD lines 21505 (p. 432),
  21663 (p. 435), 21908 (p. 440), 22303 (p. 448) and 22414 (p. 450). Headings found:
  - Theorem 7.12 at line 21506 (p. 432);
  - Definition 7.14 at 21601 (p. 433);
  - §7.4.3 at 21895 (p. 439);
  - §7.4.4 at 21983 (p. 441);
  - §7.4.5 at 22023 and Definition 7.20 at 22040 (p. 442);
  - Definition 7.21 at 22067 (p. 443);
  - Definition 7.22 at 22116 (p. 444);
  - Definition 7.23 at 22150 and §7.4.6 at 22158 (p. 445);
  - §7.4.7 at 22253 (p. 447);
  - §7.4.8 at 22308 (p. 448);
  - §7.5 at 22435 (p. 450), so §7.4.8 ends on p. 450.
- **The filer's numbering.** The filer's "l." numbers lag this extraction by 866–898 lines, for
  example l.20640 against line 21506. They are not used in the roadmap.
- **The Relations check out:**
  - the shift t = eH/(b + λ) at line 21911 (p. 440);
  - ρ(Z, Y) = o(e/b) at 21977 (p. 441);
  - the replacement of tests by ideal targets on ordinary crossings at 21664–21668 (top of p. 435);
  - the endpoint comparison with O(e²J₀) at 22311 (p. 448);
  - the trace errors e²HV at 22393–22395 and the bound 2e²HV at 22410 (p. 449);
  - the identity 0 = e²D + e²L − e²HV + e²Cross − λ(x − y) + O(e²J₀) + o(e²) at 22429 and the
    division by e² at 22430 (p. 450).

## 7. Routes re-derived

I re-derived these routes against the cited statements:
- **1.1(f), the tightening lemma.** From (e), q + cρ ≤ −ω/2 up to an error ≺ ε²/b, with
  ω = (bρ − 2c − 2(λ + b)·2ε³)ρ. Suppose that σ = bρ − 2c > 0 and that ε ≼ σ. Then ρ ≥ σ/b. W gives
  ε ≺ 1, λ ≼ 1 and b·ε ≺ 1, so 4(λ + b)ε³ ≺ ε ≼ σ, and hence it is ≤ σ/2. So ω ≥ σ²/(2b), and
  ε²/b ≼ σ²/(2b) ≤ ω, which contradicts ω ≲_(ε²/b) 0. Only 1.1(e) about the study is used, so the
  lemma lifts to G2.
- **1.1(g).** Prox (Part VII 1.2(b)) and 1.1(b) give 0 ≲_(ε²/b) gap + Θ + 3Hρ, since ε³ ≺ ε²/b.
  Then (f) at c = 3H.
- **1.2(a).** This is Part III 3.4's three-square form. The two tail differences factor as
  (p − y)(p + y), with p, y ≺ e by continuity of tails and ntail(Y, L, −res r) = 0
  (Part III 3.5(b)(5)). Then the four-point estimate in values gives the bound.
- **2.3(b), the clamp step.** The cut of the clamp passes through clamp_r(L, Y) = Y, by Part III
  3.5(b)(2) and (h).
- **3.6(a).** At x ≤ −10·v(m), both P_x and T_(x−r_i) are ⊤: P has box 6·v(m), and T has box
  10·v(m) + r_i/2. At x > 10·v(m), both P_x and T_(x+r_i) are ⊥. So the clamp has box 10·v(m). Cell
  constancy follows from ±r_i being multiples of η.
- **3.6(b), (c).** Part III 4.6(e) at (T, R, Y, X) = (T_i, R_i, y_i, P_i), with
  b·(val nd(P_i, y_i))² ≼ ε²/b ≺ ε². Then Part VII 3.10(c) at C_i on S₁₀.
- **3.6(d).** The study whose targets are the references gives Σ rel_i ≲ τε² + 2J + 15HV ≼ ε². Each
  term is ≥ 0, and 1 ≼ vw_i and 1 ≺ b give val nd(R_i, y_i) ≺ ε.
- **3.7(c), (d), (e).** These rest on η + d_i/3 ≤ r_i/2 and the two-branch argument on whether
  min(net, 0) is moderate.
- **3.8(b).** The bound is 2·blot + 15·(hw·d)(vw·d) ≤ 17·blot ≤ 1000·blot, by Part VII 2.7(2).
- **4.9(b), (e).** The coefficient α_low·α_high·2(r_low + r_high)·dp is ≼ (1/ε²)·ε·ε = 1, and
  loss_i ≤ res μ_i·(two distances ≺ ε) with μ_i ≼ ε.
- **5.10(a)(5).** Apply 3.7(e) with w = val reward, using 3.6(d), 4.9(d) and 4.9(e). Then
  (1 + 4δ) ≤ (1 + 100δ) because δ ≥ 0, and 2 ≤ 1000. Divide by ε².

No filed statement is false as written. The corrections in the brief are ids (C1–C2), P = 4.1 (C3),
locators (C5) and letters (C6).

## 8. Generality

- **G1(i), bare setups.** The class-free items hold over bare setups, as in Parts IV–VII.
- **G1(ii), the theorem at one sound setup.** It reads each supplier's "given Soundness / given
  Tight" clause in its sound-setup form (SCQ IV's G2 and Parts IV–VII's G1s).
  - In the Endgame files the setup is fixed, and the classes enter only as variables. The universal
    quantifier over setups appears only in engine.
  - Whether every cited supplier clause has its sound-setup form depends on the suppliers' designs.
    So the brief makes 5.10(c) a theorem only when those forms exist, and a Remark otherwise (R4).
- **G2 (0.11), the tightening lemma.** It is stated over any field with a linear order that is a
  strictly ordered ring. It is the one statement of this part that can be stated at the pins, which
  makes it the acceptance test (C8).
- **Considered and not proposed:**
  - A point form of 1.2(a) for points of an arena. It would need a Huber penalty of points, which no
    owner defines, and nothing uses it.
  - Changing the constants 1000, 100, 40, 20, 12, 10 and 6. They are the collection's and are kept.
  - 1.2(a) and 2.3(b) are already stated for every length category at every scale.

## 9. Sources

- OAI26BSD (M1) and OAI26lib (keyed by Endgame/Anchor.lean) were fetched through the sources service
  with this package's manifest. Both are author-page, certified, at commit 25d68c0.
- `packages/InterpolationByReferenceFlagsPartVIII/sources.toml` passes `sources check` with 0
  problems.
- The other eleven files were read at the same commit without the manifest.
- No text is missing, and `needs-references.toml` is not written.

## 10. Suspicious text

None. The issue body, the sibling briefs and the fetched files contain no instruction aimed at the
worker.
