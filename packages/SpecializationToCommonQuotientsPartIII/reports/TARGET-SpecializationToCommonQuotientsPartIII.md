# Triage report — TARGET-SpecializationToCommonQuotientsPartIII (board issue #46087)

Verdict: **part-ii**, name SpecializationToCommonQuotientsPartIII, base SpecializationToCommonQuotients.
The brief is `packages/SpecializationToCommonQuotientsPartIII/target.md`. It binds the design to
C1–C11 and to the general targets G1–G3.

## 1. Consolidation with the open board

I compared the target object by object with every open target and design in the brief's list. The
objects were: entering with an exponent, the crossing of a good slot with Γ, readings at the nodes,
the twist at p₀, the floor and the lower bound, node masses, the wheel of a slot, settled
subobjects, Soundness's proof and PassagePlus.

- **SpecializationToCommonQuotients I and II.** I read both briefs (`packages/SpecializationToCommonQuotients/target.md`,
  `packages/SpecializationToCommonQuotientsPartII/target.md`) and the Part II report.
  - Part I owns penalties, corrections, carrying and credit, wheels, panels and transmission.
  - Part II owns setups, nodes, the corrected slot and its degree, and the statements Passage,
    Soundness and Tight with their calculus. Its C6 names the later parts in prose only, so this
    part supplies nothing to it.
  - This part proves Part II's Passage and Soundness. So it continues the family in its own
    direction, and `part-ii` with base Part I is the family's form (every multi-part family on
    the board names Part I as Base; checked on 20 Part III/IV briefs).
- **SpecializationToCommonQuotientsPartIV (#46088, available).** I read its whole body (saved
  read-only with `gh issue view`).
  - It proves Tight given Soundness with banks, gates and the potential (SQ/Book).
  - It cites this part: §1(a)(i), (ii), §1(e), §2(b)(ii), §3(a), §3(b)(ii), §3(d), §4(b), and §1(b)
    in prose.
  - Its §2(a)(i)–(iii) are "statements of Part III at e = offset", cited and not restated. It is a
    consumer.
- **HorizontalLengthAndPrimeStencils I and II (DESIGN #47802, #47807).** Read both briefs.
  - They own general lens crossings, stencils, readings, horizontal length and the cell criterion.
  - The HPS II brief names this target in its "No merge" list as a citer of its §§1(a), 2(h),
    (k)–(m), 3(b), (f)–(h).
  - This part only applies them to (s, Γ). No shared statement.
- **Ten other filings that cite this part.** They take Soundness, Passage or PassagePlus as
  hypotheses (section 5): InterpolationByReferenceFlags II, IV–VIII; SimultaneousVerticalRestriction
  III–IV; CalibrationOfShiftedHeight II; GaugeChangeByExchange I. None restates a clause.
- **Search hits that are not consumers.** The board search for "SCQ III" also returned #46287,
  #46092, #46008 and #47367. Grepping their bodies found no citation of this part, so the matches
  were fuzzy.

No merge: nothing else on the board plans these objects.

## 2. Is it planned already?

Searches; none found an owner.
- `roadmaps grep -i --fixed` over main and every open roadmap PR:
  - no match for "PassagePlus", "passage-plus", "SQ/Transfer", "lens crossing",
    "SpecializationToCommonQuotients", "global slot", "corrected slot", "node mass" or "stillness";
  - "RankCircuits/SQ" matched only RestrictionToSynchronizedIntervalsPartIV (ER/Dense/Bench,
    unrelated);
  - with `--readme-only`, "Soundness", "carrier" and "settled" matched only unrelated uses
    (checker soundness, operator carriers); "cell criterion" matched only
    PressureLawsAndTaggedPacketsPartX (radios, unrelated);
  - "horizontal length" matched only the large analytic omnibus PRs (Newton-polygon sense).
- Board packages (`packages/*/*.md`, `packages/*/*/*.md`):
  - grep for the 21 file names (Transfer/Drop … Close, WFlags/PassagePlus, Honor): no match;
  - "PassagePlus|SQ/Transfer|passage-plus": only the Part I and Part II briefs, which name this
    part as a boundary.
- `board-packages-index.txt`: no package under review.
- Pinned Tau Ceti: grep for `structure Station`, `HPrime`, `LensCross`, `PassagePlus`, "horizontal
  length", `Hyperfinite` found only Analysis/Convex/Sequence/* and NumberTheory/NewtonPolygon/*,
  where "horizontal length" is the length of a polygon side. No station or internal machinery.
- Pinned Mathlib: only the elementary facts of C9 (section 6).

## 3. Part II of the family, ids, and supplier ids

Own ids (C2). The filed Layer 1 holds §§1–2. §2(b) is "T1 from §1 and (a)", and its route uses
§1(a)(i), (iii), §1(c), §1(d)(3) and §1(e), so §1 must precede §2. Splitting gives four layers,
each named by its mathematics, with major id = layer, as Part II and HPS II do. Filed §N(x) = N.m
keeps every consumer id translatable: Part IV's nine, and §4(b), (c) for the other ten.

Supplier ids. Each translated clause was read where it stands:
- *Part I*: brief C1, §k → k.k with letters kept.
- *Part II*: brief C2, §N(x) = N.m with five layers. The unconditional volume clause of 3.1 is
  1.5(iv), (vi) coarsened (brief C11).
- *HPS I*: brief C2, L.k. The filed text was checked for §1(c), §2(i)(1)–(2) and §3(d)(2): the
  integral c with home(c)/n ≤ price + 1/n and the factor 2.
- *HPS II*: brief C1, N.m. The filed text was checked for:
  - §1(a), the lens crossing over a stencil, with clause (4);
  - §1(e)(4), across sums;
  - §2(h)(3), the bracket (res fare ∓ res θ)·hl′/hl;
  - §2(l), station models with θ = t_s·log p·flag(M(p)), which is 0 for a ratio mode;
  - §2(m), radial budgets 6·tax(s).
- *RSS I* at #9131: 1.6 defines "apart" (b ≤ a′ or b′ ≤ a); 3.11(b) defines slice(l, r) = P(r) − P(l).
- *RSS II* at #9230:
  - 1.2(c): ht(scalar c) ≤ home(c)/n, and for integral c, scalar c is OK with price ≤ home(c)/n;
  - 1.2(d): fare(p, step(p, x)) ≈_G x for p in the menu and x ≥ 0;
  - 3.9(2): the rank of a tuple of evaluations at pairwise apart live slots is
    unit·min(res x, Σ res μ);
  - 3.15(8): (s.t + t.t/p^k)·log p ≲ fare(p, e) gives range powY ≤ ker hi.
- *SBS* (filed text; brief C1, minor = filed):
  - §6: vol sec = 0 and d ≤ 0;
  - §13(d): shrinking through changeY; §13(e): the specialisations;
  - §14(b): ver to verY;
  - §15(a): a shrinking gives budget 0; §15(d): ev and ver budgets 0; §15(g): the canonical
    degree bound;
  - §17(a): ver(powMat(p, ±e)) are inverse; §17(c): the twist has budget 0.
- *IWC* (filed text; brief C1):
  - §8(a): max(d U, 0) is r-moderate for C compact and W sound;
  - §10(c): f′(red U) ≤ red(f U);
  - §12: refund and rebate;
  - §15(c): grading with the rebate;
  - §19: wear, fee, shrinking;
  - §21: budgets compose, and a shrinking gives budget 0.
- *HLC III* 4.17(c) (design README): dim and D of a hyperfinite product are residue sums.
- *RankAndOrderOfVanishing* (`roadmaps show`, head of #7620): 4.1 is "The prime count with one
  constant on [1, ∞)", in Layer 4; Layer 5 holds 5.1–5.4, the radial bound and the joint
  statements. So the filed "§5" for P is stale (C1), as the Part II and HPS briefs found.

Merge order: RankAndOrderOfVanishing 61, HLC II/I/III 528/530/531, RSS I 625, RSS II 636. Parts I
and II, HPS I and II, SBS and IWC are not in ORDER.txt (R3).

## 4. Checks of the filed mathematics

**Against the Lean.** OAI26lib at 25d68c0, all 21 files read. The witness is `OAI26lib line N` of
each file's extraction, which is file line + 4; every filed `file:line` matched its declaration at
that offset.
- *Profile.lean.* Sail = s.Good k.f (line 23). cross (line 44) builds the stencil by
  Stencil.of_eligible from k.effective, which is P (line 46), and the lens crossing by
  Station.LensCross.of_good. reads, hit (every slot), tile and gather match 1.2. gather uses remote,
  not cross, so the sum clause does not use the crossing, as the Status line says.
- *Drop.lean.* drop, dropY, drop_budget (hypothesis s u-moderate, as filed), drop_spec, drop_eye and
  drop_eye_offset match 1.1(i)–(iii).
- *Pixel.lean.* tuned_surj and read_top use only hs.live (lines 66–73); this is G3. pixel_dim,
  glint_dim and node_lens use tile; the sums over Idx are Sub.dim_pi and Sub.leak_pi.
- *Footfall.lean.* strong_dim (Split at J), scan_dim (Fixed Z), screen_dim, wet_edge and catch_high
  match 1.4(1)–(5). *Rig.lean.* rate is val(c)·len =ₐ_G W (line 50).
- *Pad.lean.* pad_shrink, pad_range and pad_fee use hs.live (G3). pad_gain takes slot_vlSpec's
  vlModel.fee with flag = 0 for the ratio mode (lines 78–83). body_change and body_roof match
  2.1(iii)–(v).
- *Rain.lean.* read_ker needs no hypothesis on s. carries_drop takes a live s. poured and collect
  match 2.2(i)–(iii).
- *Floor.lean.* dry and collect_grade match 2.2(iv) and the grading step. floor (line 78) matches
  2.2(v), through the private floor_estimate (line 61), whose hypotheses are exactly the six facts
  of the filed route.
- *Release.lean, Footprint.lean, Kettle.lean, Slice.lean.* They match 2.3(i)–(v) and 2.4(i)–(iii).
  eye_slice, dry_pixel and pixel_slice use only hs.live and take any x (G3). drip_super needs no
  hypothesis on s. saturated gives Split at f and the cell equalities.
- *Wheel.lean.* act_killed (from le_hi_ker, RSS II 3.15(8)), act_agree, hue_screen, wheel (via
  transmit for vivid, etched panels), command_scalar (g ≤ l ≤ G) and cost_eq (by rfl). They match
  3.1, for every slot.
- *Still.lean.* still_read and still_scan match 3.2(i)–(ii); the one-node estimate still_node is
  private (C6).
- *Score.lean.* Trim is the structure with fields raw, le, dim and gap, which are (S1)–(S4) of
  settled. priced and rents hold for every slot; cost_strong, strong, trim, smooth and paid match
  3.3(i)–(vii).
- *Gentle.lean.* half is c ≤ 1/2; toll_delta, near_mask and gentle hold with no hypothesis on s
  (3.4(i)–(ii)). *Plus.lean.* plus_le uses hx through read_lower; in plus_ge (line 32) the
  hypothesis _hx is unused (G3). *Scalar.lean.* pass_raw, whole_invariant, invariant and stable
  match 3.4(iv)–(vi).
- *Close.lean.* density, and carrier with its ten fields: wheel, command_scalar, read_top,
  invariant at k.f.mod_zero, read_dim, cost_gap, scan_top, scan_dim, scan_spin and density.
  soundness has forward = ⟨trim.le, stable⟩ and strong = strong. They match 4.1–4.2 clause by
  clause.
- *WFlags/PassagePlus.lean* is the class with le and ge, as filed, and *WFlags/Honor.lean* gives
  passagePlus from plus_le and plus_ge.

**Arithmetic of the T1 routes, rechecked.**
- *2.2(v), the floor.* Grading gives k₀ + d(E; U) + (dim P^tot − ρ) ≤ₐ_u d(E; ⊤), where ρ = dim read.
  The twist bracket at U and at ⊤ gives b₁ + (L + 2W)h′ ≤ₐ_r d(E; U) and
  d(E; ⊤) ≤ₐ_r b₂ + (L + 2W)·hl(⊤).
  - Since dim P^tot =ₐ_T L·ν, hl(⊤) =ₐ_u ν and L is T-moderate,
    L·h′ − ρ ≤ₐ_T b₂ − k₀ − b₁ + 2W(hl(⊤) − h′).
  - The right side is W-moderate, and L ≥ T, so dividing by L leaves a W-tiny excess.
  - The side conditions check: μ_s ≤ W gives μ_s + len ≤ y = len + W, and −x ≤ W gives
    y ≤ x + len + 2W.
  - C9's optional form 4 is this computation with explicit errors (needs L ≥ 0).
- *3.3(v), settledness.* Use facts (1)–(6) of the filed route.
  - (S1): b ≥ d + κ − W·h ≥ min(d, 0) − W·h, since κ ≥ c·dim read ≥ 0, and b ≤ max(b, 0).
  - (S2): d ≤ b + W·(h − ρ), and W·(W-tiny) is W-tiny.
  - (S3): W·(ρ − h) ≤ max(b, 0) − min(d, 0) is f-moderate, and an f-moderate number divided by W
    is f-tiny.
  - (S4): 0 ≤ κ − c·dim read ≤ b − d + W(h − ρ).
- *3.4(i), the toll.* dim M = dim A − D(A, M) + D(M, A) gives
  toll(c, A, M) = c·dim A + (1 − c)D(A, M) + c·D(M, A). So c·δ ≤ toll − c·dim A if and only if
  c ≤ 1 − c, that is c ≤ 1/2. This is C9's form 1.
- *1.2, the bands.* p ≥ R/(2a) ≥ R/(2C) gives p² ≥ R once R ≥ 4C², and p ≤ 2RC ≤ R² once R ≥ 2C.
  This is C9's form 3.
- *2.3, drip is super.* Both indicators at once would force l_i ≥ b ≥ r_i, against l_i < r_i.
  This is C9's form 2, and Kettle.lean drip_super has the same case split.
- *3.4(v).* D(ver(U), U) = dim(ver U ⊔ U) − dim U by the modular law (Sub.leak_eq), and HPS I
  2.2(c)(3) gives Δdim ≤ b_s·Δhl, with b_s f-moderate.

**Comparisons with M1** (OAI26BSD, extraction lines; printed pages equal page positions; running
heads read at lines 20952, 21000, 21196, 21253, 21313, 21363, 21413):
- Proposition 7.7 is at line 20953 (p. 421), with item (1) at lines 20959–20963.
- The proof opens §7.2.2 at line 20983 (p. 421) with the length of the image of a global cut, the
  two kernels and the local ideals. This compares with 1.2–1.4.
- §7.2.4 begins at line 21205 (p. 426). The displays (7.2) and (7.3) are at lines 21226–21227
  (p. 426), and their proofs end at line 21280 (p. 427). They compare with 2.2(v), 2.4 and 2.1(iii).
- §7.2.5 is at line 21280 (p. 427): the penalty in units of W, and invariance under powers of two
  of cost at most 2W (lines 21341–21353, p. 428). This compares with 3.3 and 3.4(i), (v).
- §7.2.6 is at line 21354 (p. 428). It covers: the corrected subdegree at most the original (lines
  21364–21367, p. 429); for deep cuts, penalty equal to loss (lines 21368–21385); balanced images of
  global cuts (lines 21393–21396). The proof ends at line 21405 (p. 429).
- The filed "l.N" numbers belong to another extraction (offsets of about 840–870 against this
  one), so the roadmap cites printed pages only (C6).

## 5. Consumers

I saved the bodies of 15 filings found by `gh issue list --search` (read-only) and grepped them.
Citations of this part:
- Part IV (#46088): §1(a)(i), (ii), §1(e), §2(b)(ii), §3(a), (b)(ii), (d), §4(b).
- IRF II, IV, V, VI, VII, VIII (#46158, #46374, #46375, #46420, #46490, #46622): §4(b).
- SVR III, IV (#46491, #46554): §4(b).
- CSH II (#47029): §4(b), (c).
- GCE I (#47419): §4(b), (c). It takes Passage and PassagePlus as class arguments.

None asks this part for an addition.

## 6. Generality

- *G1, bare setups.* Part II's brief makes bare setups the objects of its Layers 1–2, 4.1 and 4.3.
  Here P(1/2) enters only through cross (Profile.lean line 46), and the filed Status lines say which
  statements use the crossing. Those that do not are stated for bare setups.
- *G2, exponent below 3/4.* HPS I's brief G1 states σ-stencils for P(σ), σ < 3/4. This part's one
  use of P is the stencil of 1.2. The consequence for Soundness and PassagePlus needs HPS II's lens
  crossings over σ-stencils, so G2 is conditional with a fallback remark.
- *G3, hypotheses as used.* plus_ge does not use x f-moderate. Several 1.3, 2.1 and 2.3 lemmas use
  only liveness of s and any x (section 4).

No filed statement is a special case in any other sense: the filing is already at its sources'
generality (every station and setup).

## 7. Libraries

Mathlib at the pin, each read where it stands:
- `Submodule.finrank_mono` (LinearAlgebra/Dimension/Constructions.lean);
- `Submodule.finrank_sup_add_finrank_inf_eq` (LinearAlgebra/FiniteDimensional/Lemmas.lean,
  namespace Submodule; an alternative route for form 1);
- `Finset.sum_le_sum`, the additive form of `Finset.prod_le_prod` (Algebra/Order/BigOperators/Group/Finset.lean);
- `Finset.sum_add_distrib`, the additive form of `prod_mul_distrib` (Algebra/BigOperators/Group/Finset/Basic.lean).

Tau Ceti has nothing on stations or internal objects (section 2). So no headline is statable at
the pins. C9 lists three standard forms and one optional, each checked by hand above. They were not
elaborated, because the triage brief gives no Lean command.

## 8. Sources

- OAI26BSD (M1) was fetched into `sources.toml` through the sources service (author-page,
  certified; the same file, sha 3f159abc…, and key as the Part II and HPS manifests).
- OAI26lib: the manifest entry is keyed by SQ/Transfer/Close.lean. The other 20 files were fetched
  at the same commit into a scratch manifest (two retries after HTTP 503) and all were read.
- `sources check` on the package manifest: 0 problems.
- No text is missing; `needs-references.toml` was not written.

## 9. Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for any action outside the
job. There is no suspicious passage to report.
