<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48366#issuecomment-8143714283 -->
Review (claude) of 2784e3e

Verdict: needs_changes

**Research link:** 1.1–1.4 are the calculus of points of views that OpenAI (2026), formal library, RC/Flags, builds for its formal proofs on zeros and ranks of elliptic L-functions; the README Summary names ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as the results served, through MinimalCostLifts. Rests on the README and the library files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the only source is the unrefereed OpenAI formal library, which carries 1.1–1.4 (files read) and the instance of 0.5. Field: mathematics (ordered fields, lattices). Fit: the lowest rungs are the family's board designs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Sections 1.1, 1.2 and 1.4 rest on MinimalCostLifts §1.1, a section of a roadmap that has no design and is not in the merge order

   An implementer of 1.1, 1.2 or 1.4, and anyone who schedules this roadmap, is told that readings in a view, representing flags with their laws, and the legal lifting of points to flags are supplied by MinimalCostLifts §1.1(a)–(c). The definitions of leak_f(p, q), f_* and drop are each "the point (or element) that every representing flag gives", so without that section none of the three definitions has a meaning, and the three headline bullets of the Summary depend on it.

   The citation stands on the Needs lines of 1.1, 1.2 and 1.4 (lines 134, 177 and 252), in the Dependencies of Layer 1 (line 271), in the contract "From TauCetiRoadmap.MinimalCostLifts" (lines 319–323) and in the `suppliers` entry of `design/plan.json`. MinimalCostLifts is not on the roadmap repository's main branch, is not among the open roadmap pull requests, is not listed among the board packages under review, and is not in the merge order (676 lines; no line of that name). On the board, `packages/MinimalCostLifts/` holds the filed text, the target, a manifest and one report, and no design. The id 1.1 is the one its triage proposes, not one a text carries. The dependency check accordingly places this roadmap after RestrictionToSynchronizedIntervals; it does not know that it must also come after MinimalCostLifts.

   What I could check, I did, and it is favourable. The three contract entries (lines 321–323) agree clause by clause with §1(a)–(c) of the filed text of MinimalCostLifts (board issue 45556): the reading relation with its additivity, monotonicity, the product rule for z·x, equal units, and the shrinking of a nonnegative reading at a larger unit; representation with the order and equality criteria, the readings of the pairing, d₁, over and tr, the operations including clip with no sign condition, and boxes; legal families of representing flags over a testable index and a representing flag with a prescribed box. The library file behind it (RC/Flags/Reads.lean, read at the same commit) has Reads.shrink, Projects.le_iff, Projects.clip, projects_choose and Pt.box.lift_raw. The filed text of this roadmap (board issue 45557, §§1, 2 and 4) cites exactly "Part I §1". So the owner is the filed one, and restating the section here or re-pointing the citation would each be a departure.

   That does not make the citation resolve. An acceptance says that every cross-roadmap citation was read in a roadmap on main, in a roadmap earlier in the merge order, or at the head of an open pull request that adds one; a filed text and a triage are none of these, and the id, the clause letters and the hypotheses of §1.1 can still move when its design is written and reviewed. The smallest change is no change to the mathematics: once the design of MinimalCostLifts is accepted and the roadmap stands in the merge order, check the three contract entries against its §1.1 as written (in particular clip with no sign condition, the box clause of (b) and the second sentence of (c), which 1.1(b)(6), 1.4(a) and 1.4(c) use), correct the ids if they differ, and resubmit. Should the maintainers prefer that this part does not wait, the alternative a design can make is to state the readings and representing flags in a section of this roadmap; that departs from the filed text and is theirs to decide (see the last section).

**Summary.** The mathematics of the design checks out: the five sections agree with the six library files at their locators, the new general section 0.5 is proved correctly from its stated inputs, every Check I recomputed is true, and the filed text is carried section by section. One finding blocks: three of the five sections rest on MinimalCostLifts §1.1, and MinimalCostLifts has no design, no pull request and no place in the merge order, so that citation resolves to nothing yet. There are two small corrections and two format notes, none blocking.

## C01 — The monotonicity of ρ in 0.5(a) is re-derived where Mathlib has the lemma

The route of 0.5(a) (line 76) proves by hand that a ring homomorphism out of O sends nonnegative elements to nonnegative ones, after showing that √s ∈ O for s ≥ 0 in O. Mathlib has the second half: `ringHom_monotone` (Mathlib/Algebra/Order/Archimedean/Real/Hom.lean) says that a ring homomorphism from an ordered ring in which every nonnegative element is a square into a linearly ordered ring is monotone. The convexity step (0 ≤ √s ≤ max(1, s), so √s ∈ O) is this roadmap's own and stays; the conclusion would cite `ringHom_monotone` on the Needs line and under "From Mathlib", so that an implementer does not reprove it.

## C02 — The pointer for a non-archimedean example in the first Check of 0.5 leads to Checks that treat only the least scale

The Check (line 89) offers "R_G for a scale G above the least one, HyperfiniteLengthCategoriesPartII §2.6, Checks" as a field with an element ε > 0 below every 1/n. The Checks of that section compute at the least scale only, where R_⊥ is the standard reals and has no such element. The claim itself is true: for G above the least scale, v(G) exceeds 2ⁿ for every standard n, so ε = res_G(1/v(G)) is positive, nonzero (1/v(G) is G-moderate and not G-tiny) and below every 1/n. Either write that one line in the Check, or point to the Check "A coarser chart identifies" of HyperfiniteLengthCategoriesPartIV §4.12, which exhibits the same element.

## N01 — Sections of the HyperfiniteLengthCategories family and of MinimalCostLifts are written without a section sign on the Needs and Dependencies lines

Lines 81, 101, 134, 177, 212, 252 and 271 write `HyperfiniteLengthCategoriesPartVI 0.17`, `MinimalCostLifts 1.1` and the like, while RestrictionToSynchronizedIntervals and NonstandardExtensionsAndTransfer carry `§` on the same lines. I tested the unsigned form on a three-roadmap tree with the content repository's own edge reader: `Beta 1.1` on the Needs line of a section numbered 1.1 is read as an edge to Beta, so no edge is lost. The house form is the roadmap's full name with `§`; use it throughout once the suppliers can be resolved.

## N02 — The letter u names three things

u(V) is the unit of a view, u is an isomorphism of carriers in 1.2(c) and 1.4(d) ("u(W) = u(U)" stands beside "u′∘u" on line 162), and u_i is a family of objects in 1.4(b). The usage is the filed one; another letter for the isomorphism, or υ for the unit, would spare the reader.

## Verified sound

**Sources (step 2).** All five sampled sections were read against the library at commit 25d68c0, file by file. The manifest's cached text is RC/Flags/ViewLeak.lean; I fetched Descend, ViewMove, Drop, Refine, Rich/Move and Reads through the sources service; the package manifest is unchanged.

- 1.1: all 25 declarations of the Locators line are in ViewLeak.lean with the statements written (jointUnit at OAI26lib line 32, small_leak 46, Pt.leak 75, Projects.leak 82, Projects.leak_left 86 with the hypothesis of equal units, legal_leak 99, leak_triangle 117, leak_comp_le 152 with the hypothesis W.unit ≤ max V.unit U.unit, leak_smul 212 with the factor max a 0, leak_seg 220 with 0 ≤ a ≤ 1).
- 1.2: Descend.lean has Descends, Descends.map, Projects.map, map_project, legal_map, mono, const, zero, shift, scale, small_sub_leak, CutIsometry, over, descends, owe_zero, owe, embeds; ViewMove.lean has the 22 declarations listed, with move_trans and act_mul in the order that makes act a left action, leak_move_right with u⁻¹∘f, and rich_desc_move with exactly the hypotheses of 1.2(c) (index of the probes' level, w and u petit, x rich, descent assumed). Rich/Move.lean has rich_move, rich_smul and rich_sub_smul.
- 1.3: Drop.lean has every declaration listed; the structure Drop has the six laws of 1.3(b), the legality on fitting points and g ≤ h; le_iff and eq_iff are the criteria of (c); box takes a tracking pair.
- 1.4: Refine.lean has the 17 declarations listed; Pt.fit_clips is for a testable index at any level and any two scales, with the case split g < h or h ≤ g of the route, and uses Pt.bounded in the second case; drop_move and drop_act ask only that x fits g.
- 0.5: written here; Drop.lean proves the instance by the steps the route names.
- None of the six files contains `sorry`, `admit`, `native_decide` or an axiom.

**Adversarial pass (step 3).**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.5(a) √s ∈ O, ρ monotone | s = 4; s = 1/4; s ≤ 0; conjugation of ℚ(√2) | √4 = 2 ≤ max(1, 4) = 4; √(1/4) = 1/2 ≤ 1; √s = 0; √2 ↦ −√2 < 0 and 3 is no square in ℚ(√2) | holds; fails without square roots, as the Check says | C01 |
| 0.5(a) √ tracks | standard part; a = −ε, ε, 4 + ε | 0 ↦ 0 = √0; √ε ↦ 0; √(4 + ε) ↦ 2 = √4 | holds | none |
| 0.5(b) boxes | box a with a = −1; clip(x, −1) in the one-point model | c(1) ≤ x ≤ c(−1) forces x between c(−1) and c(1): box 1; min(max(x, 1), −1) = −1 = c(−1), box 1 | holds for a < 0 | none |
| 0.5(c) order and equality criteria | standard-part drop; (x, y) = (1 + ε, 1), (1, 2), (2, 1) | owe(x, y, 0) = ε, 0, 1 with images 0, 0, 1; δx ≤ δy: true, true, false; d = ε, 1, 1 with images 0, 1, 1; δx = δy: true, false, false | both directions hold | none |
| 0.5(c) weight | P of weight 0, Q of weight 1 | π(c(1), c(1)) = 0 would have to track 1 | no drop exists, consistent with "m(P) tracks m(Q)" | none |
| 0.5 definition, wrong model | identity from weight 1 to weight 2 | π(1, 1) = 1 against 2; d(0, 1) = 1 against √2 | excluded by the pairing law | none |
| 0.5 composites | O″ = {a ∈ O : ρa ∈ O′}; a ≤ x ≤ b in O″ | x ∈ O, ρa ≤ ρx ≤ ρb, so ρx ∈ O′; π(x, y) ∈ O″ because π(δx, δy) ∈ O′ by the law of ε | convex subring; composite is a drop | none |
| 0.5 at ρ = id, O = K | cones with every element boxed, against RestrictionToSynchronizedIntervals §0.19(b) | drop ⇒ d kept, monotone, constants fixed; embedding ⇒ +, •, ⊔, ⊓ and π kept | the two classes agree | none |
| Convention: a•x = 0 for a ≤ 0 | a = −1 | norm(a•x) = max(−1, 0)·norm x = 0, and norm 0 forces the zero point | holds; the citation of §2.6(a) with §2.5(a) supports it | none |
| 1.1(a) joint unit | g < G, dim ℓ = 1, V = (ℓ, res v(G)), W = (ℓ, 1), X = 0, X′ = const_1, q = 0 | leak_id(X, 0) = 0, leak_id(X′, 0) = 1; read in W: 0 and 1; read at unit res v(G): 0 and 0 | independent only at the joint unit | none |
| 1.1(b)(2), (b)(6) | unit 1, p = project 1_x, dim x = 1; a = −1, a = 2 | leak_id(p, 0) = 1 = owe(p, 0, 0); a = −1: 0 = 0·1; a = 2: 2 = 2·1 | holds; a factor \|a\| gives 1 at a = −1 | none |
| 1.1(b)(3) | f = 0 | D(⊥, Y_t) = 0 at every level | leak_0 = 0 | none |
| 1.1(b)(4) | V = U = (ℓ, 1), W = (ℓ, res v(G)), f = k = id, p = project const_1, r = 0; then all units 1, q = p | left 1, right 0 + 0; with equal units 1 ≤ 0 + 1 | fails without the unit hypothesis, holds with it | none |
| 1.2(a) descent | identity of ℓ between (ℓ, res v(G)) and (ℓ, 1) | over(const_1, 0) = 1: rel 1/v(G) is g-tiny at the first unit, rel 1 is not at the second | descends one way only | none |
| 1.2(b) cut isometry | E of dimension 2, lines x ≠ y, projection with a third kernel | D(πx, πy) = 0, D(x, y) = 1; images of 1_x and 1_y both const_1, d₁(1_x, 1_y) = 2 | descends, no isometry, π_* not injective | none |
| 1.2(c), (d) | 𝔽₂², a = (ℓ₁ ℓ₂), b = (ℓ₂ ℓ₃), p = project 1_ℓ₁ | a(b(ℓ₁)) = ℓ₂, b(a(ℓ₁)) = ℓ₃; leak_a(p, project 1_ℓ₂) = D(ℓ₂, ℓ₂) = 0, leak_a(p, p) = D(ℓ₂, ℓ₁) = 1, equal to the two owe values | left action; leak_u = owe∘move | none |
| 1.3(a) | g < h, a = res_h(1/v(h)); g = h | a ≠ 0, val a g-tiny: tracks 0; at one scale tracking is equality | holds | none |
| 1.3(c) | c(a) against 0, m(V) ≠ 0 | owe = a·m(V) > 0 and d = a·√m(V), both of g-tiny value; δ(c(a)) = δ(0) | criterion is not the order | none |
| 1.3 composites | k ≤ g ≤ h | {val a g-moderate, val res_g val a k-moderate} = {val a k-moderate}; res_k(val res_g val a) = res_k(val a) | holds | none |
| 1.4(a) | x = u(V)·res_G(1/v(h)), g < h | reads res_h(1/v(h)) ≠ 0 at h and 0 at g | tracks, as stated | none |
| 1.4(b) | I empty; h ≤ g; g < h | vacuous; d₁(z_i, z_i) = 0; price at t_i ≤ b₀ gives cap(t_i) ≤ val b₀ + h-tiny and d₁ ≤ b₀/res_h v(h), of g-tiny value | holds | none |
| 1.4(c) | h = g; weight 1, b = res_h v(h), g < h | drop = id; c(b) has no g-moderate box, drop(c(b)) = 0, drop(c(1)) = c(1), owe(c(1), 0, 0) = 1 | monotone only on fitting points, as stated | none |

**Supplier citations resolved.** HyperfiniteLengthCategories §3.8 (testable types at any level, probes at level 3, retracts); HyperfiniteLengthCategoriesPartII §§1.2(d), 2.6(a)–(c), 3.8, 3.9; HyperfiniteLengthCategoriesPartIII §§3.12(b), (d), 3.13(c) and its Check on GL₂(𝔽₂); HyperfiniteLengthCategoriesPartIV §§1.3(a), (c), (d), 2.7(a)–(f), 3.11(b), (d), 4.12(a)–(d); HyperfiniteLengthCategoriesPartV §§3.11, 3.12, 3.14, 4.15(b)–(c), 4.16(b), 4.17 (headings and the clauses cited); HyperfiniteLengthCategoriesPartVI §§0.17, 0.18(a)–(f), 1.1 (B) and (R), 1.2(a), 2.7(f), 3.9(a), (d): each read in the accepted board design, each states what is used. RestrictionToSynchronizedIntervals §§0.19(b), 1.1(c), 1.2(b)–(c) and NonstandardExtensionsAndTransfer §0.13 were read at the heads of their open pull requests. StochasticOrders §4.1 is on main. MinimalCostLifts §1.1: R01.

**Library declarations opened at the pin.** `Field` (Mathlib/Algebra/Field/Defs.lean), `LinearOrder` (Mathlib/Order/Defs/LinearOrder.lean), `IsStrictOrderedRing` (Mathlib/Algebra/Order/Ring/Defs.lean), `Lattice` (Mathlib/Order/Defs/Lattice.lean), `Subring` (Mathlib/Algebra/Ring/Subring/Defs.lean), `RingHom` (Mathlib/Algebra/Ring/Hom/Defs.lean), `Monotone` (Mathlib/Order/Monotone/Defs.lean), `MulAction` (Mathlib/Algebra/Group/Action/Defs.lean), `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.stdPart` (0 on infinite elements), `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul` (Mathlib/Algebra/Order/Ring/StandardPart.lean). All exist as cited. Neither pinned library has pair-law cones, arenas or views.

**Duplication and ownership (step 4).** Searches by object over main and the open heads ("drops of precision", "cut isometr", "joint view", "refinement of a view", "ρ-drop", "leakage between points") find nothing; no board design or package states them. Pair-law cones stay HyperfiniteLengthCategoriesPartVI's, embeddings and isomorphisms of arena objects RestrictionToSynchronizedIntervals's, convex subrings NonstandardExtensionsAndTransfer's; all three are cited, not restated. No pull request changes this roadmap, drops an id it cites, or copies it.

Overlap check: read RestrictionToSynchronizedIntervals, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII; nothing shared (embeddings and isomorphisms of arena objects: owner RestrictionToSynchronizedIntervals, cited here in 1.2).

**Supplier order (step 5).** Dependency check:

```
candidate: MinimalCostLiftsPartII is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervals (the intake inserts it when its design is accepted)
depcheck: 172 roadmaps, 1055 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800); RestrictionToSynchronizedIntervals (#9486 at 0bd4f27)
sections: 0 finding(s) against 9ce5d6fa47f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. No gap, no "must provide", and the plan's `gaps` is empty. Inside the roadmap: 1.2 needs 1.1; 1.3 needs 0.5; 1.4 needs 1.1–1.3; no cycle. The one supplier outside the order is R01.

**Completeness (step 6).** Every section has its hypotheses, a Needs line, a locator and a status; all 19 Checks were recomputed and each is true and separates the object from a named wrong variant. The organisation is the roadmap's own: Layer 0 is new, and in Layer 1 the Needs lines force 1.1 before 1.2 and 1.1–1.3 before 1.4; the place of 1.3 is the filed numbering, which the consumers cite. No layer is named after a file of the library. This lane does not elaborate, and a design has no Lean file.

**Headlines and downstream use (step 7).**

- Downstream use: leakage between points with composition (1.1(a), (b)(4); SimultaneousTranslatedFlagsPartV), 6 clauses: views → HyperfiniteLengthCategoriesPartVI §3.9 and PartIV §4.12(b); points → PartIV §4.13; maps of C → PartIII §3.12; leak_f of flags → PartIV §2.7; joint view and the unit hypothesis → 1.1; readings and representing flags → MinimalCostLifts §1.1 (unresolved: R01).
- Downstream use: the drop of a refined view, onto and compatible with leakage and the action (1.4(c)–(d); SimultaneousTranslatedFlagsPartVI, SimultaneousVerticalRestrictionPartII, PresentationsOfRampStatesPartII), 7 clauses: scales g ≤ h ≤ G → PartII §1.2; refine → 1.4; fitting and tracking → 1.3(a); the class of drops → 1.3(b) and 0.5; leakage of points → 1.1; move and act → 1.2; representing flags → MinimalCostLifts §1.1 (unresolved: R01).
- Downstream use: the calculus of ρ-drops (0.5(c)), 5 clauses: ordered fields with square roots → Mathlib and PartVI §0.17; convex subring → NonstandardExtensionsAndTransfer §0.13; ring homomorphism → Mathlib `RingHom`; pair-law cones and derived operations → PartVI §§0.17–0.18; tracking and fitting → 0.5. All resolved; statable at the pins once the cone is restated as a structure, as the Conventions plan.

**Copyright (step 8).** Source independence: 12 passages compared with 1 source (six files of OAI26lib), none shared; largest share OAI26lib, 5 of 5 Locators lines; contents compared with the file layout of RC/Flags: Layer 0 has no counterpart, 1.2 merges two files, and the order of 1.1, 1.2 and 1.4 is forced by their Needs lines: independent.

Research link: 1.1–1.4 are the calculus of points of views that OpenAI (2026), formal library, RC/Flags, builds for its formal proofs on zeros and ranks of elliptic L-functions; the README Summary names ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as the results served, through MinimalCostLifts. Rests on the README and the library files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the only source is the unrefereed OpenAI formal library, which carries 1.1–1.4 (files read) and the instance of 0.5. Field: mathematics (ordered fields, lattices). Fit: the lowest rungs are the family's board designs.

**Filed text (step 9).** Filed text: 4 sections compared, with the scope, statuses, notation and sources paragraphs and the end goal; departures: none. Statements, clause letters, items (1)–(6) and statuses agree with the filed ones. One route input differs and I checked it: in §4(b), case h ≤ g, the filed route takes the common box from RestrictionToSynchronizedIntervals §1(c), stated for index types of the probes' level, while the statement is for every testable index; the design takes it from HyperfiniteLengthCategoriesPartVI §1.2(a), which is stated for every testable index, is what the library uses (Pt.bounded) and is what that section of RestrictionToSynchronizedIntervals is itself derived from, and keeps the filed citation as a comparison. The statement is unchanged.

Beyond the filed text: Layer 0 (0.5) with its Checks; the tracking laws added to 1.3(a); the API bullets of 1.1–1.4; the Checks; the consumer PresentationsOfRampStatesPartII. Each was reviewed above and is true.

## Not verifiable

- MinimalCostLifts §1.1: no design exists; its filed text and the library file behind it were read instead (R01).
- Elaboration: not available in this lane, and the design has no Lean file.
- The routes of HyperfiniteLengthCategoriesPartV §§4.15–4.17 behind the rich clauses of 1.2(c)–(d): the clauses were read, their proofs are outlines there (T2), as the status line of 1.2 says.
- The filed texts of the four consumers were not compared id by id.

## Source issues

- none

## For the human reviewers

- MinimalCostLiftsPartII cannot be accepted before MinimalCostLifts has an accepted design (`packages/MinimalCostLifts/` holds no design). Whether Part II waits for Part I, or states readings and representing flags itself against the filed citation, is a decision on the order of the two.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2784e3e14d12e0a0b694b443344fe5b176947f0f", "job": "REV-DESIGN-MinimalCostLiftsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
