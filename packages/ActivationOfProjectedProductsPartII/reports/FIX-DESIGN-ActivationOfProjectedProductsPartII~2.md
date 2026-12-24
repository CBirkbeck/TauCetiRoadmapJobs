# Repair report: FIX-DESIGN-ActivationOfProjectedProductsPartII~2

Files changed:
- `packages/ActivationOfProjectedProductsPartII/design/README.md`
- `packages/ActivationOfProjectedProductsPartII/design/plan.json`
- `packages/ActivationOfProjectedProductsPartII/sources.toml` (OAI26lib `cited_for` gains 1.18)

The review has four findings (F01–F04), four small corrections (C01–C04) and two format notes (N01, N02). All corrections and notes are applied; none is disputed.

## F01 (P1) — not actionable in this package: Part I's design is an open board pull request with a "needs changes" review, and it is in no merge order; its acceptance and placement belong to its own review and the intake, and no edit here can admit it

What changed since the review read the board: Part I now has a design, on the board pull request "[Design] ActivationOfProjectedProducts: submission" (head 6339092, review "needs changes"). I opened every clause this README cites at that head and checked it against what this README uses. Every one exists and states the use (table below).

Part I's numbering is fixed by its Conventions ("Other roadmaps cite the sections of this one as §1–§14. Here the minor id is that number"), so the ids here are those ids. Part I cites nothing of this roadmap: its `*Needs:*` lines name only PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIV, and its Boundaries say it "takes nothing from" Parts II–V. So no cycle arises.

In-package repair, following the finding's own repair:
- The citations now stand on the `*Needs:*` lines, with signs (F02).
- Checking the clauses showed one false sentence. Conventions, "Choices", called the first name in a split pad a choice, but Part I 1.1(i) makes a first name unique. Old: "Three definitions use a choice … the first name of a signal in its split pad". New: "Two definitions use a choice …; the split pad uses no choice: a first name is unique when it exists (ActivationOfProjectedProducts §1.1(i))".

What remains is Part I's admission:
- The section check now prints 27 `UNRESOLVED … ActivationOfProjectedProducts §…: no roadmap has that name` lines (output below).
- A simulation committed Part I's design README into a scratch clone of the content repository at main 5006ff2. With it, the same README gives `sections: 0 finding(s)`.
- With Part I inserted after PressureLawsAndTaggedPacketsPartIV in a scratch merge order, depcheck gives `109 roadmaps, 502 edges, 0 problem(s)`: one edge more, and no problem.
- A design-stage repair runs no section check, so these lines block nothing in this round. They are the mechanical form of this finding, and they disappear when Part I lands.

| cited here | used for | at Part I's head 6339092 |
| --- | --- | --- |
| ActivationOfProjectedProducts §1.1(a) | environments, E.lex (2.6(a), 4.16) | (a) environment: field, scene, costs, kit, D, Z, kinds with Arg/Pad/Out, pad station, res_k |
| §1.1(c) | symbol space, pad, argument, residual res_a (2.8 rule declaration) | (c) names, declarations, Ω, sym_p, pad_a, arg_a, res_a |
| §1.1(d), (i) | first names and split pads (2.7(c), 3.11(b), 3.12(c)) | (d) first names, split_k(f), defined for every f; (i) uniqueness |
| §1.2(a) | charts, ctx(c), emb_c, identity of slopes (1.3(d), 2.6(a)) | (a) as used |
| §1.2(b) | four clauses of legality (2.7(c)) | (b) nonconstant argument, ht(pad) = 0, capacity, recovery |
| §1.2(c), (iii) | sound charts, "eventually along charts", support, Enabled; declarations of enabled signals in large charts (2.6(b), 2.7(c), 3.11(b)) | (c) and (iii) as used |
| §2.4(h) | renamings of contexts (1.2(c), 2.6(b)) | (h) renaming κ, induced ρ, the renaming j for disjoint charts |
| §2.5 | leads lead_c(w, z) (2.9) | leads, taxes, extended increment |
| §3.6(b), (i) | traces, bills, far(τ), w = κ(m), z = κ(m + 1); bill as q_c of the prolog (2.9) | (b), (i) as used |
| §3.7 | feet (4.15(c)) | foot: τ supported, X based on roots(τ), Limit(v, X@0, 0) at every mode; locator Trace.Good |
| §3.8 | discounts, appending at a fee, known from, live at (2.9, 4.15, 4.16); (c) rules of appending; (f) Lipschitz rule | Definitions, (c), (f) as used |
| §4.9 | start traces (Scope) | (a)–(d) |
| §4.11(c) | H_τ(X, f) = p_τ(X@0 + exact(1, f)), its laws (4.15, 4.16(a)) | definition and (c): bound by appending, constants 0, subadditivity |
| §5.12(a), (b), (c) | permutations of roots, ρ_c, seats (2.6(b), 3.13(d), 4.16(c)) | (a)–(c) as used |

## F02 (P2) — applied

Every section's `*Needs:*` line now names the sections of PressureLawsAndTaggedPacketsPartIV and of ActivationOfProjectedProducts that its statement and route use, with signs. For example, 1.1: "…; ArithmeticTensorProductFormulaPartX §2.4" now also has "PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10". The same was done for 1.2–1.4, 2.6–2.9, 3.10–3.13 and 4.14–4.16. The four Dependencies paragraphs were rewritten to match, and the plan was aligned (1.3, 2.7, 3.12, 4.15, 4.16).

Evidence:
- A script compared each README `*Needs:*` line with the plan's `roadmap:`/`target:` prerequisites: 15 sections disagreed before the repair, 0 after.
- PressureLawsAndTaggedPacketsPartIV is the open roadmap pull request #8422 (head 80c867c). Its §§1.1(c), 2.2 (with the API items Roll.cold_zero, Stock.price_push, Stock.scale, ht_nonneg, ht_prod and the desk of a ready reel), 2.3(a), 5.10(a)–(f) and 5.11 are there as used.
- The section check now reads that roadmap "against the head of the open pull request" (#8422 at 80c867c) and raises nothing against it.

Three Needs items go beyond the filed Needs lines; each is used by its statement or route:
- 1.3 needs ActivationOfProjectedProducts §1.2 (1.3(d) cites its identity of slopes).
- 3.12 needs ActivationOfProjectedProducts §1.1 (the split pad in trim).
- 4.15 needs PressureLawsAndTaggedPacketsPartIV §5.10 (mass in xCap and yCap).

## F03 (P2) — applied

Conventions, "Splits":
- Old: "…pair of sectors (L, R) with f ≠ 0, L = K ∩ side(f) and R = K ∩ side(−f), the cutting forms of L and R being those of K with f, respectively −f, added".
- New: "…pair of sectors (L, R), with any cutting forms, such that f ≠ 0, L = K ∩ side(f) and R = K ∩ side(−f) as sets of slopes; … slice(K, f) takes the split whose cutting forms are those of K with f, respectively −f, added".

3.11(a) and its route say the same of slice; the plan's 3.11 statement follows. The sentence "slice(K, f) is not a choice" stays true.

Pattern sweep. 2.6(c), 2.7(c), 3.11(b) and 3.13 now hold for every split, because types and masses are properties of slope sets and 1.18 holds for any cutting forms. The 2.6(c) route says so. The trichotomy and its Check are unchanged.

## F04 (P2) — applied differently

New section 1.18, "Fresh sector stations for all costs", at the end of Layer 1. It holds:
- the first sentence of 2.6(c) as filed;
- its route, with C01's locators;
- the sentence saying where it belongs (PressureLawsAndTaggedPacketsPartIV Layer 5, beside its §5.11).

2.6(c) and 4.16(c) cite it. Plan target 1.18 was added, and the gap entry's `section` became "Layer 1: booths and sector types on stations".

Why Layer 1, and not 2.18 in Layer 2 as suggested:
- 1.18 needs only 1.2, 1.3 and PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11, so it can first be done in Layer 1, whose subject is sector types on stations.
- Layer 1's Checks (1.2, 1.5) already use its value e = (1/√2)·log 2.
- 2.6 then cites an earlier section.
- Minor id 18 lies outside the family's §§1–17, as asked.

## Small corrections and format notes

- C01 applied in the route of 1.18. Old: "DT/Aperture.lean for the crown reel". New: "DT/Crown.lean, Aperture.free, Aperture.entropy, Aperture.height; DT/Ray.lean, Stock.promote_ray; DT/Flight.lean, Stock.promote, Stock.promote_e". I verified each in the OAI26lib extraction: Crown.lean lines 207, 213, 245; Ray.lean line 116; Flight.lean lines 154, 157.
- C02 applied: the Summary now says the later parts prove the inequality "under the world rules".
- C03 applied: item 10 of 4.17 now reads "the prisms of ActivationOfProjectedProductsPartIV (its §9 in the family's numbering)".
- C04 applied: the Check on facing now reads "the interior of its cone misses that cone".
- N01 applied: "the planned" is now written before InterpolationAtRetainedPlacesPartIII, ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartIII and SamplingFromExpandingNets. None is on main or in a roadmap pull request; the board holds their targets, or a design submission for Part IV.
- N02 applied: one sentence in the planned ConvexAnalysisAndDuality §1.5 (README contract and plan gap detail) gives the affine form by homogenisation.

## Questions for the author

- 4.15(c), "G is a foot of τ": Part I's design defines a foot in 3.7 and gives Trace.Good (LX/Price.lean) as its locator. That is the field `τ.Good G` of Spirit.
- 3.12(c), L(x) for x not typed on K: Part I 1.1(d) defines split_k(f) for every f (a constant map when f has no first name). 3.12(c) now says so, and its `*Needs:*` line cites ActivationOfProjectedProducts §1.1.

## Checks

Dependency check (after the edits):

    candidate: ActivationOfProjectedProductsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
    depcheck: 109 roadmaps, 501 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (after the edits). It reads PressureLawsAndTaggedPacketsPartIV at #8422 and raises nothing against it. The 27 findings are all Part I's (F01):

    UNRESOLVED: TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md:107: ActivationOfProjectedProducts §2.4: no roadmap has that name
    UNRESOLVED: …:138: ActivationOfProjectedProducts §1.2
    UNRESOLVED: …:249: ActivationOfProjectedProducts §1.1, §1.2, §2.4, §5.12
    UNRESOLVED: …:274: ActivationOfProjectedProducts §1.1, §1.2
    UNRESOLVED: …:301: ActivationOfProjectedProducts §1.1, §1.2
    UNRESOLVED: …:317: ActivationOfProjectedProducts §1.2, §2.4, §2.5, §3.6, §3.8
    UNRESOLVED: …:392: ActivationOfProjectedProducts §1.1, §1.2
    UNRESOLVED: …:428: ActivationOfProjectedProducts §1.1
    UNRESOLVED: …:462: ActivationOfProjectedProducts §5.12
    UNRESOLVED: …:534: ActivationOfProjectedProducts §3.7, §3.8, §4.11
    UNRESOLVED: …:570: ActivationOfProjectedProducts §1.1, §3.7, §3.8, §4.11, §5.12
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); ArithmeticTensorProductFormula (#7719 at f8019b2)
    sections: 27 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Each UNRESOLVED line reads in full "…: no roadmap has that name"; the listing above groups them by line.

Admission simulation: a scratch content clone at 5006ff2, with Part I's design README committed, and a scratch merge order with Part I after PressureLawsAndTaggedPacketsPartIV:

    sections: 0 finding(s) against 7bfffbf1cfd5 (…)
    depcheck: 109 roadmaps, 502 edges, 0 problem(s)

Other checks:
- `validate_plan`: `[]`. `design_summary`: "4 layers, 18 targets, 32 tests, 3 gaps (3 for suppliers)"; it was 17 targets and 30 tests.
- A cycle search over the plan's `target:` prerequisites found none.
- `manifest_text_problems` on `sources.toml`: `[]`.
- `roadmaps resolve` gives the same three leads as the brief's list: ActivationOfProjectedProducts §1.1 (board-only, F01), and ConvexAnalysisAndDuality §§1.5 and 1.6 (the planned additions).
- A design has no `Suggested.lean`, so nothing was elaborated.

## Adversarial pass

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.18 e = mass(K)·log #A | ι empty; K = [−1, 1], #A = 2; #A = 1 | 1·log #A; 0.707107·0.693147 = 0.490129; log 1 = 0 (identity constant, every type) | holds; agrees with PressureLawsAndTaggedPacketsPartIV §5.11 Checks (0.490129) | Checks added |
| 1.18 for any cutting forms | K = [−1, 1] with and without the redundant form 2m₁ − 3m_∗ | that form is ≤ 0 on cone K and < 0 on its interior; chamber unchanged, weight = mass = 0.707107 | holds | Check added |
| 1.18 type K | faces m₁ − m_∗, −m₁ − m_∗, −e_∗ of [−1, 1]; non-face e_∗ | solo = 0 at the sites of the normals (Aperture.free, then promote_ray); solo(id, e_∗) = 0.490129 > 0 with e_∗ ≥ 0 on K | consistent with the type's sign | none |
| 2.6(c) split with other forms | L = [−1, 0] cut out by {m₁, −m₁ − m_∗} or by {m₁ − m_∗, −m₁ − m_∗, m₁} | mass 0.353553 either way; pad e = 0.490129 = mass(K)·log 2 | holds, equality | route sentence |
| 3.11(a) slice's split | K = [−1, 1], forms {m₁ − m_∗, −m₁ − m_∗}, f = m₁ | cutOut(forms ∪ {m₁}) = [−1, 0]; cutOut(forms ∪ {−m₁}) = [0, 1] | the forms cut out L and R | wording |
| 2.7(c), 3.11(b) any split | pivot with r = f = m₁ on L = [−1, 0], R = [0, 1] | f(dir s) = s ≤ 0 on L and ≥ 0 on R; pad types L, R are slope-set properties | holds | none |
| 3.12(c) split pad total | x constant; x with no first name | split_k(x) is a constant map (Part I 1.1(d)) | trim defined for every x | clause added |
| Choices: first name unique | two first names b, b′ of f | equal levels by minimality, then equal by Part I 1.1(i) | no choice | sentence corrected |
| C04 facing | interior of cone [0, 1] = {0 < m₁ < m_∗}; cone [−3, −2] = {−3m_∗ ≤ m₁ ≤ −2m_∗} | a common point needs m₁ > 0 and m₁ ≤ −2m_∗ < 0; both cones contain 0 | new wording true, old false | Check reworded |
| N02 affine form | A = 0, B = ℝ, y ≤ −1, −y ≤ −1; A = B = ℝ, y − x ≤ 0, −y ≤ −1 | homogenised sum 2t ≤ 0 gives 0 ≤ −2 at t = 1 (empty); sum −x + t ≤ 0 gives x ≥ 1 = {x : ∃ y, 1 ≤ y ≤ x} | holds | sentence added |
| C02 Summary | 4.15 route, Downstream chain | both say "under the world rules" | Summary now agrees | wording |

## Ownership against open work

The facts of 1.18 belong to PressureLawsAndTaggedPacketsPartIV, which is still a roadmap pull request (#8422). A search of the open heads and main for "fresh sector station/desk/reel" finds only that roadmap, whose 5.11(a) states the desk form for a kit with an estate. So this roadmap holds the all-costs facts in a section of its own that says where they belong. The 111 open roadmap pull requests of the brief were searched through `roadmaps grep`.

## For the maintainer

- The 27 UNRESOLVED lines are Part I's admission and nothing else; the simulation shows 0 once Part I's README is in the content repository. The depcheck placement (after ArithmeticTensorProductFormulaPartX) does not change, since Part I would be inserted after PressureLawsAndTaggedPacketsPartIV.
- Consumers: the filed text of ActivationOfProjectedProductsPartV reads the fresh sector station facts (type K, e = mass(K)·log #α) from this roadmap's §6. They now stand in 1.18 ("§18" in the family's numbering), and 2.6(c) keeps the pad facts. Downstream consumers lists 1.18 for Part V.
- The plan's gap `fresh-sector-stations-all-costs` keeps this roadmap as its supplier. Its section is now Layer 1 (1.18), and the package records it as a section of this roadmap.

## Beyond the filed text

- Section 1.18 as a section of its own (the filed first sentence of §6(c), moved), with two new Checks: the interval value against log 2, and redundant cutting forms.
- `*Needs:*` items beyond the filed Needs lines: Part I §1.2 in 1.3, Part I §1.1 in 3.12, PressureLawsAndTaggedPacketsPartIV §5.10 in 4.15, and 1.18's own line.
- The 3.12(c) clause on the split pad being defined for every x.
- The affine sentence in the planned ConvexAnalysisAndDuality §1.5.

## Filed text

| filed section | in the roadmap | status |
| --- | --- | --- |
| §§1–4, 6–16, Needs lines | `*Needs:*` lines of 1.1–1.4, 2.6–2.9, 3.10–3.13, 4.14–4.16 | same: the filed citations of PL-IV and Part I now stand on the Needs lines, at the ids their designs give (PL-IV §2 = 2.2, §10 = 5.10, §11 = 5.11, §1 = 1.1, §3(a) = 2.3(a); Part I §n = the id with minor number n) |
| §6(c), first sentence (fresh sector station: type K, e = mass(K)·log #A, height 0) | 1.18 | moved |
| §6(c), pads and split | 2.6(c) | same (it cites 1.18) |
| §11(a), definition of a split | Conventions, "Splits"; 3.11(a) | same: restored to the filed definition (any two sectors with those slope sets); slice's split is specified in 3.11(a) |
| §17, item 10 ("the prisms of Part IV §9") | 4.17 item 10 | same (section restored, C03) |
