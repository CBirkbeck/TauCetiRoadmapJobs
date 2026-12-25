# FIX-DESIGN-SimultaneousArithmeticRealizationPartIII~2

Repair of the design after REV-DESIGN-SimultaneousArithmeticRealizationPartIII (two findings, six small corrections, two format notes). Files changed: `packages/SimultaneousArithmeticRealizationPartIII/design/README.md`, `design/plan.json`, `sources.toml`. A design has no `Suggested.lean`, so nothing was elaborated and no `#check` was run.

## F01 (P2) — applied

Every citation of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII now carries a sign. On Needs lines and in Dependencies, runs are merged (`ActivationOfProjectedProducts §§1.2 and 2.4`). Routes, Scope (`§§1.1–5.13`) and the contract bullets (`§1.1 (…)`) are signed too. The Conventions sentence announcing the bare form now says every supplier is cited with a section sign.

## F02 (P2) — applied

New section 2.20 "Tags on subcells" at the end of Layer 2. It holds the statement and route of 2.5(e), says where it belongs, and has its own Needs. 2.5(e) keeps its letter and reads "this is 2.20"; the Needs of 2.5 lose PressureLawsAndTaggedPacketsPartIII. 2.7(e), 2.8(d), Dependencies, Conventions, Scope and the plan (target 2.20, the gap entry) cite 2.20.

## C01 (small correction) — applied

0.18 now puts y on (Ω, β) in plays, open scripts, scripted reels and (b)–(c), and on (Ω′, β) in extensions and (a). This is the filed form and the library's: DT/Extension.lean has `y : Reel C Ω β` for scripts and `Reel C Ω' β` for extensions. The hypotheses of plan target 0.18 follow.

## C02 (small correction) — applied

3.17 item 1: the manuscript's clause is now the formula `Σ_(steps s, places v) n_v·saving(s, v) ≤ Σ_(inputs i) ht(i)`. The words shared with OAI26TSF Theorem 8.40 (2) are gone.

## C03 (small correction) — applied

Conventions, "Formal statements": the Lean file is to state only the credit floor 1.2(f). Its docstring will say that the realization, the dye theorem and the initial stock are not statable (other roadmaps own their carriers). The clock identities, the cone lemma of 2.6(a) and the inequalities of 2.6(d), 2.8(e), 2.10(a) and 3.13(b) are stated in the README only.

## C04 (small correction) — applied

2.12 Check: the type now passes "for a station x and its promotion". A station is a ready reel, hence a stock (PressureLawsAndTaggedPacketsPartIV §2.2). 2.12(a) gains one clause: the image of a station along f is its flight along f, onto the range, at the configuration 0 (ANG/Inherit.lean, imageSt). The plan's 2.12 statement follows.

## C05 (small correction) — applied

"Words with other meanings" gains one sentence: the upgrade of a reel at a configuration (0.19) is not the relation Upgrade(x, y, prev, c) between desks of PressureLawsAndTaggedPackets §2.9.

## C06 (small correction) — applied

Scope, Layer 0 bullet, one new sentence: SimultaneousArithmeticRealizationPartII §2.4(c) states the flight case of the cold bound (for ready x and onto f, the cold price of U on the flight is at most that of U ∘ f on x). Here it follows from 0.19(b) with 0.18(c).

## N01 (format note) — applied

Removed the state-of-the-repository clauses: "stated here because that roadmap is not on the content repository's main branch" (Layer 0 opening, the 2.5 paragraph, Scope twice) and the "later revision of PressureLawsAndTaggedPacketsPartIV" clause. The sentences saying where each statement belongs stay. The plan's two gap details lost "that roadmap is not on main" too.

## N02 (format note) — applied

1.4 route (b) now names the charts: the chart of (b) is the larger chart d of the mounting (τ, c, d, X, f) of 1.3, and c is its smaller chart. Cold descent is from d, using f ∘ emb_c ∘ read_c = f, since f uses c (ActivationOfProjectedProducts §2.4(h)).

## Evidence for F01 and the order of acceptance

- **Supplier state at this round.** The four suppliers are still board-only designs, absent from the board-main merge order and from `roadmaps list`: ActivationOfProjectedProducts (board pull request head 103f10e), ActivationOfProjectedProductsPartII (e5e36a7), SimultaneousArithmeticRealization (85e0b3d), SimultaneousArithmeticRealizationPartII (36317db). Every id the README cites exists as a heading at those heads, and none of the four cites this roadmap on a Needs line, so there is no cycle.
- **Family form.** SimultaneousArithmeticRealizationPartII's design now signs its board-only suppliers too (`ActivationOfProjectedProducts §5.12`, `ActivationOfProjectedProductsPartII §§1.1 and 1.2` in its 2.4).
- **Edges.** The README's Needs lines and the plan's prerequisites agree target by target (scripted comparison; 2.11(d) and 3.16(c) are the plan's split targets). A DFS over the in-roadmap Needs finds no cycle.
- **Admission simulation.** I made a scratch clone of the content repository at its HEAD with the four design READMEs committed as roadmap folders, and a scratch merge order with them appended.
  - The dependency check placed this roadmap "after SimultaneousArithmeticRealizationPartII" with 0 problems.
  - The section check gave 0 findings.
  - A probe copy with one fake id (`ActivationOfProjectedProducts §§1.2, 2.4 and 9.9` on the Needs line of 1.2) gave exactly one finding, `ActivationOfProjectedProducts §9.9: not in the README`. So the signed ids are really read against the admitted designs.
  - The clone was deleted afterwards.
- **Not settled by any edit.** The order of acceptance is the intake's call, and the review puts it to the human reviewers. Until the four designs are admitted, the signed form gives the 99 UNRESOLVED lines below.

## Checks

Dependency check, unedited design (for comparison):

    candidate: SimultaneousArithmeticRealizationPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 117 roadmaps, 523 edges, 0 problem(s)

Dependency check, after the edits:

    candidate: SimultaneousArithmeticRealizationPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 117 roadmaps, 523 edges, 0 problem(s)

There are no UPWARD, CYCLE or `moved:` lines. The four board-only suppliers add no edge until they are in the merge order (the simulation above). A later pair of runs, after the open-pull-request index changed, gave `depcheck: 113 roadmaps, 508 edges, 0 problem(s)` for both the unedited and the final README. The totals move with the index; the two forms of the README do not differ.

Section check, unedited design: 0 findings, with citations read at #8410, #8422, #7656 and #8415. After the edits:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 99 finding(s) against 3f3dea466f97 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 99 lines have the form `UNRESOLVED: …README.md:<line>: <Supplier> §<id>: no roadmap has that name`. By supplier: ActivationOfProjectedProducts 35, ActivationOfProjectedProductsPartII 32, SimultaneousArithmeticRealization 28, SimultaneousArithmeticRealizationPartII 4. These are the counts the review predicted.

No other line appears: every PressureLawsAndTaggedPackets citation is resolved, including the Needs line of the new 2.20. These lines are the residue of the order of acceptance. They are not a defect of a citation: the same README gives 0 findings once the four designs are present (simulation above). At the design stage the repair lane runs no section check.

`roadmaps resolve` now lists the four names as found nowhere, which they are: board-only designs. It lists them once each, by their first citation (Conventions line 36).

`design.validate_plan` on the new plan returns `[]`. Summary: 4 layers, 20 targets, 33 tests, 2 gaps (2 for suppliers).

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.18, y on (Ω, β) for plays and scripts (C01) | zero script (0, 0, 0) with x = y; y on Ω′ ≠ Ω | the play κ → κ gives shift_0(cfg) = cfg + pull(0), charge = charge + 0. For Ω′ ≠ Ω the play equation sets a configuration on Ω′ equal to one on Ω, which does not typecheck | the restriction is needed; extensions keep Ω′ | standing sentence of 0.18; plan hypotheses |
| 2.20 tags on subcells (moved from 2.5(e)) | n = 0; V = U; V ⊆ U by the route | n = 0: branch(v)^0 is the whole ring, and Tag of order 0 always holds (PressureLawsAndTaggedPackets §1.5). V = U: identity. Route: (e_V ⊗ id)(signal f) = (e_V e_U ⊗ id)(signal f) = (e_V ⊗ id)(b·z) = b·(e_V ⊗ id)(z), using e_V e_U = e_(V∩U) = e_V for V ⊆ U | true; PrismAPI gives the prism, and F Galois is needed for PressureLawsAndTaggedPacketsPartIII §4.9(a) ("Let K be Galois"); library: W/Tag.lean `Tag.subcell` (cells U, V with V ⊆ U, `PrismAPI.fine v 0 1`) | statement unchanged, own section |
| 2.5 without (e): needs | 2.5(a)–(d) routes | (a)–(d) use PressureLawsAndTaggedPackets §§1.1, 1.3–1.5, 1.9, 2.1, 2.4 and PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10, 5.11; neither prism nor branch kernel occurs | PressureLawsAndTaggedPacketsPartIII leaves the Needs of 2.5 | Needs, Dependencies, plan |
| 2.7(e), 2.8(d) through 2.20 | route of 2.7(e): TrueOn tag on slab_G(j), then a cell U ⊆ slab_G(j); route of 2.8(d): product in branch(v)^n under e_U | 2.7(e) is 2.20 with U = slab_G(j) and V any cell inside it; 2.8(d) is 2.20 applied to b·(e_(slab i)-part times ỹ), which stays in branch(v)^n under e_U. 2.20 needs no section of Layer 2, so 2.5 → 2.7 → 2.8 with 2.20 beside them has no cycle (DFS) | consistent | Needs 2.7 and 2.8 add 2.20 |
| 2.12(a) image of a station (C04) | f onto its range; configuration 0 | range factorization is onto and 0 is good, so 0.19(b) applies: the flight is ready, scripted, cold prices ≤ those of x pulled back; (a) then passes Type_x(K, g∘f) to Type_image(K, g) (library Hue.image via Hue.flight) | true | one clause |
| 2.12 Check on promotion (C04) | a station x; a stock that is not ready | x ready ⇒ stock (PressureLawsAndTaggedPacketsPartIV §2.2: "ready if it is a stock, behind and mobile"); 0.19(c): price_c(promotion, T) ≤ price_c(x, T), so (a) with f = id gives Type_promotion(K, g) from Type_x(K, g). A non-ready stock has no Type_x | Check true only for stations | Check reworded |
| 1.4(b) charts (N02) | the mounting (τ, c, d, X, f) with c ⊆ d | price_c(d₀, T) ≤ price_c(mirror(c, d), T∘f∘emb_c) = price_c(rig d, T∘f∘emb_c∘read_c∘emb_d) = price_c(rig d, T∘f∘emb_d), since f∘emb_c∘read_c = f for f using c (ActivationOfProjectedProducts §2.4(h)) | descent is from the larger chart d, as the library's Mount.colors | route clause |
| Scope, flight case (C06) | SimultaneousArithmeticRealizationPartII §2.4(c) at head 36317db | there: ready x, y, onto f, good T, U; the cold price of U for the flight of x along f with T is at most that of U ∘ f for x. Here: 0.19(b) (flight scripted over x along onto f, for a stock x; ready reels are stocks) and 0.18(c) with z a one-point stock | same statement, special case of 0.18(c) | one sentence |
| C05 upgrade | PressureLawsAndTaggedPackets §2.9 at #7656 head | Upgrade(x, y, prev, c) for desks: Dom, Carries, liquid, e_x − e_y ≤ c, Vanish clause, a relation between desks; 0.19's upgrade is a reel, the promotion of attach(x, T) | different notions | one sentence |
| 3.17 item 1 (C02) | OAI26TSF Theorem 8.40 (2) | the clause bounds Σ over steps and places, weight n_v, of the savings by Σ of the input heights (OAI26TSF lines 9756–9757) | formula agrees | reworded |
| Credit floor, the one planned Lean statement (C03) | R = ℕ, B = 0, μ = −1, r = 0; the trivial monoid | hypothesis 0 ≤ 0 holds and the conclusion 0 ≤ −1 fails, but μ is not tight (0 < n(−1 + ε) − 1 fails for ε < 1). Trivial monoid: tightness and μ ≤ B give μ(0) ≥ 0 ≥ r. Induction n·r + μ(z) ≤ B(n·x + z) | true, statable from Mathlib alone | Conventions |

## Maintainer notes

- **Citation form of the family.** This README now signs the four board-only family suppliers, as SimultaneousArithmeticRealizationPartII's design does. Until those four designs are admitted, a section check gives 99 "no roadmap has that name" lines. They vanish when the designs are admitted (simulation in the evidence section).
- **2.20 is a new id.** 2.20 is not a family number (the family cites this roadmap as §1–§17), so the Numbering table gains a row. Clause 2.5(e) keeps its letter and points to 2.20, so a family citation of §5(e) still finds the statement. No sibling filing cites §5(e) (searched the board's filed texts).
- **Planned addition `tags-on-subcells`.** The plan entry now names section 2.20 (`"section": "2.20 Tags on subcells"`), its neededBy is 2.20, 2.7 and 2.8, and its prerequisite `gap:tags-on-subcells` sits on target 2.20, no longer on 2.5. When PressureLawsAndTaggedPacketsPartIII reaches main, the statement can move there whole.
- **Unchanged.** No Lean name other roadmaps cite was renamed. The plan gains target 2.20 (proposed name `tag_of_subcell`); no plan name was removed.
- **Ownership against open pull requests.** I searched the board packages and the four sibling designs. No new object was introduced: 2.20 moves an existing statement, and the C06 sentence names an existing owner of the flight case.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Reel vocabulary (plays and scripts for x on (Ω, α), y on (Ω, β); extensions for y on (Ω′, β)) | 0.18 | reworded; the spaces of y are now those filed (C01) |
| §4 | 1.4 | same statement; the route of (b) names the charts (N02) |
| §5 | 2.5 (a)–(d), with (e) in 2.20 | moved: clause (e) unchanged in its own section 2.20, 2.5(e) points to it (F02) |
| §12 | 2.12 | reworded: (a) says what the image of a station is (C04) |
| §17 | 3.17 | reworded: item 1 as a formula (C02) |

No filed statement changed in substance.

## Beyond the filed text

- 2.20 as a section of its own: the filed §5(e) in the place the plan's own-section rule asks for.
- One clause on the image of a station (2.12(a)).
- One sentence each in Scope (SimultaneousArithmeticRealizationPartII §2.4(c)) and in "Words with other meanings" (PressureLawsAndTaggedPackets §2.9).
