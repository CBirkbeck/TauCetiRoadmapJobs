<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44391#issuecomment-8021041032 -->
Review (claude) of 4f9344d

Verdict: needs_changes

**Source independence:** 23 passages compared with 2 sources (12 passages of OAI26TSF at the locators of 4.17, 11 docstrings and definitions of OAI26lib), none shared beyond identifiers and formulas; largest share OAI26lib, about 90 of 125 locators; contents compared with OAI26lib (its files in import order) and with OAI26TSF §§8.3.1–8.3.3: independent. The sections map many files to one, the order 1.1 → 1.2 → 1.3 → 1.5 → 2.6 → 2.7 → 2.9 and 3.10 → 3.11 → 3.12 → 3.13 → 4.15 → 4.16 is forced by the Needs lines, and realms (2.8) come before splices (3.11) where the manuscript has Definition 8.25 before 8.26. Zie95 was not read (below).

**Research link:** the activation inequality is the hypothesis that OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, Assumption 8.62 with Definitions 8.41–8.61, assumes and later derives, and its formal library uses it for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README's Summary and OAI26TSF §8.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are declarations of openai/math (Hue.capacity, Offer.pivot, balance, proj_typed and resolution, Spirit), read there; it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (convex geometry and an entropy calculus over number fields). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The sections of ActivationOfProjectedProducts that every layer cites exist nowhere: that roadmap has only a triage.

   Sections 1.2(c), 2.6–2.9, 3.11–3.13, 4.15 and 4.16 define their objects by citation of ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.11 and 5.12 with clause letters: the environment E.lex is "the environment of ActivationOfProjectedProducts §1.1(a)" (2.6(a), line 217), Typed is defined by "eventually along charts" of its §1.2(c) (line 219), 2.9 concludes an appending "at fee 0" in the sense of its §3.8 (line 294), and the headline 4.15(c) is stated with its traces, feet, liveness and H_τ (line 507). An implementer of any of these sections has no text to open. ActivationOfProjectedProducts is not on main, is not among the open roadmap pull requests, is not in the merge order, and on the board it has a target and a triage only (`packages/ActivationOfProjectedProducts/target.md`, no `design/`). The ids cited are the ones that triage recommends, and the same triage allows another numbering ("If a check refuses ids that are not contiguous, number contiguously instead"), so even the ids are not fixed. I confirmed it mechanically: on a copy of the README with `ActivationOfProjectedProducts §§1.1 and 1.2` added to the `*Needs:*` line of 2.8, the section check answers `UNRESOLVED: … ActivationOfProjectedProducts §1.1: no roadmap has that name` (and the same for §1.2). The triage of this roadmap says so itself in its risk R1: "this design waits until they are accepted and in the order".

   The filed text asks for these citations, and nothing of Part I should be restated here; so the smallest change is one of order, not of content. The design is completed after ActivationOfProjectedProducts has an accepted design: then each cited clause is opened and checked against what this README uses of it (first names and split pads, Enabled, the clause on declarations of enabled signals, leads, the filter far, feet, appending at a fee with the Lipschitz rule, H_τ and its laws, seats and the renaming ρ_c), the ids are taken from that design, and the citations go on the `*Needs:*` lines (R02). I could check only that the filed text of Part I names these notions (first names, split pads, Enabled, leads, feet, the Lipschitz rule, seats all occur in it); that is the specification of a roadmap, not a section one can cite.

2. **F02** (P2) The `*Needs:*` lines omit the sections of PressureLawsAndTaggedPacketsPartIV and of ActivationOfProjectedProducts that the statements and routes use.

   The project schedules work and builds the merge order from the `*Needs:*` lines; here they understate what every section needs, and the dependency and section checks report no problem only for that reason. Examples: 1.4 lists ArithmeticTensorProductFormula §§1.1 and 1.3 and Mathlib (line 164), while the first step of its route is PressureLawsAndTaggedPacketsPartIV §5.10(d) (line 159); 4.14 lists Mathlib only (line 486), while its definitions use sectors, cones, mass and the density of Λ of §5.10; 1.1 uses stations, labs and reels of §2.2 and charts of §5.10(f) and lists neither (line 79); 2.8 lists `§2.6` alone (line 282) although the rule *declaration* is about declarations of E.lex in sound charts. The layers' Dependencies paragraphs do say "also uses …", in a sentence the tools do not read, and the plan disagrees with the README: `design/plan.json` gives 1.1 the prerequisite `PressureLawsAndTaggedPacketsPartIV §2.2`, 1.4 and 4.14 `§5.10`, and 2.6–4.16 the sections of ActivationOfProjectedProducts.

   The reason the author gives (neither roadmap resolved when the design was written) no longer holds for PressureLawsAndTaggedPacketsPartIV: it is now an open pull request that adds the roadmap, and its head has §§1.1(c), 2.2 (with the API items on rolls, stocks, heights and the desk of a ready reel), 2.3(a), 5.10(a)–(f) and 5.11 as this README describes them (I read each). On a copy with `PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10` added to the Needs line of 1.1 and `§5.11` to that of 2.8, the section check read them against that head and raised nothing against them. The change: put on each section's `*Needs:*` line the sections of PressureLawsAndTaggedPacketsPartIV it uses, as the Dependencies paragraphs and the plan already list them (for instance 1.1: `PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10`; 1.4: `§5.10`; 2.7: `§§1.1, 2.2 and 2.3`; 4.14: `§5.10`; 4.16: `§§2.2 and 5.11`), and those of ActivationOfProjectedProducts once R01 is settled.

3. **F03** (P2) A split is defined more narrowly than filed, so 2.6(c), 2.7(c) and 3.11(b) cover fewer splits than the filed statements.

   The Conventions (line 35) define a split of K by f as the pair (K ∩ side(f), K ∩ side(−f)) "the cutting forms of L and R being those of K with f, respectively −f, added". The filed text, §11(a) of board issue 41536, defines it as any pair of sectors L, R with f ≠ 0, L = K ∩ side(f) and R = K ∩ side(−f), and the library does the same (OAI26lib ANG/Slice.lean, Split: two sectors l, r with the two equalities of slope sets, nothing on their forms). A sector carries its set of forms, and the fresh sector station of a kind (m, L, R), hence the pad, depends on the normals; so the statements "for a split (L, R) of K" of 2.6(c) (mass and budget), 2.7(c) (the kind is enabled) and 3.11(b) hold, as filed and as the library proves them (Split.mass_le, Split.budget, Split.enabled, Split.agree take an arbitrary Split), for every choice of forms on L and R, and the README now states them for one. A consumer whose sectors L, R come with other forms (a rectangle cut out by its own forms, say) cannot cite them.

   Smallest change: define a split as filed (any two sectors with those slope sets), and say in 3.11(a) that slice(K, f), in the third case, is the split whose forms are those of K with f, respectively −f, added. The sentence of the Conventions that slice is not a choice then stays true, and the trichotomy is unchanged: I rechecked it on K = [−1, 1] with f = m₁ − 2m_∗ (all), 2m_∗ − m₁ (none), m₁ (split), 0 (all only), c·e_∗ with c > 0 (none only) and c < 0 (all only).

4. **F04** (P2) The statement this roadmap plans for itself, the three facts on fresh sector stations for all costs, has no section of its own.

   The plan declares `gap:fresh-sector-stations-all-costs` with this roadmap as supplier, needed by 2.6 and 4.16. In the README the statement is the first sentence of 2.6(c) (line 221), followed by the pad facts and the split inequality, with a paragraph after it saying that it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5. A statement that a roadmap holds on behalf of another stands in a section of its own that says where it belongs, so that it can be cited as a unit by the roadmaps that need it without 2.6 (4.16(c) and the consumers of 1.2, 1.3) and moved as a unit when its owner takes it. The choice of this roadmap as holder is right: the owner is still an open pull request, and its §5.11 states only the desk form for a kit with an estate (I read it at its head).

   Smallest change: a new section at the end of Layer 2, with an id outside the family's §§1–17 (2.18, say), holding the first sentence of 2.6(c), its route (the third bullet's first three sentences) and the paragraph on where it belongs; 2.6(c) cites it for the pads; its `*Needs:*` are 1.2, 1.3 and PressureLawsAndTaggedPacketsPartIV §§5.10 and 5.11; the plan's entry names it. No cycle arises: it needs nothing of 2.6.

**Summary.** The mathematics of the design is sound wherever it could be tested: every Check and worked value was recomputed, every library declaration named in a Locators line was found in the file named (one route locator aside), and the manuscript locators of 4.17 hold. The design cannot be accepted yet because the roadmap it cites in every layer, ActivationOfProjectedProducts (Part I), has no text anywhere, and because the `*Needs:*` lines leave out both it and PressureLawsAndTaggedPacketsPartIV, so the mechanical checks pass only because they do not see those edges. Two smaller findings concern the definition of a split, which is narrower than filed, and the planned statement on fresh sector stations, which has no section of its own. Four findings (one P1, three P2), four small corrections and two format notes.

## C01 — The route of 2.6(c) sends the reader to DT/Aperture.lean for the three facts on the crown reel; they are in DT/Crown.lean.

The record of the identity at each normal having cold price 0, e = weight·log #A and height 0 are the declarations free, entropy and height of the namespace Aperture, which stand in RankCircuits/DeskTheory/Crown.lean (OAI26lib, that file, lines 207, 213, 245); DeskTheory/Aperture.lean holds the limit of the widths of tips (tips_limit, litWeight) and none of the three. The passage from a ray of the stock to its promotion is Stock.promote_ray in DeskTheory/Ray.lean. The filed text had both right (DT/Crown.lean and DT/Ray.lean). Write "DT/Crown.lean, Aperture.free, Aperture.entropy, Aperture.height; DT/Ray.lean, Stock.promote_ray; DT/Flight.lean, Stock.promote, Stock.promote_e".

## C02 — The Summary says Parts III–V prove the inequality for every studio with a bank arena at ℂ_2, without the world rules.

The route of 4.15 (line 513) and the chain under Downstream consumers both say "under the world rules"; the first paragraph of the Summary (line 3) leaves the hypothesis out, so a reader of the opening alone takes the later parts to prove more than they claim. Add "under the world rules" there.

## C03 — Item 10 of 4.17 drops the section of Part IV that the filed text gives for the prisms.

The filed comparison reads "the prisms of Part IV §9"; line 574 has "the prisms of ActivationOfProjectedProductsPartIV". The other pointers to Parts IV and V keep their sections in the family's numbering (4.15's route, the chain); write this one the same way ("its §9 in that numbering").

## C04 — The Check on facing says the cone of [0, 1] misses the cone of [−3, −2]; the two cones meet at 0.

In 3.13, Checks (line 452), "(its cone misses that cone)" is not what facing asks and is not true of two cones, which share the origin. The definition in (a) is right: the interior of cone([0, 1]) = {0 < m₁ < m_∗} misses cone([−3, −2]) = {−3m_∗ ≤ m₁ ≤ −2m_∗, m_∗ ≥ 0}. Write "the interior of its cone misses that cone".

## N01 — "Words with other meanings" names roadmaps that have no text yet without saying so.

InterpolationAtRetainedPlacesPartIII, ActivationOfProjectedProductsPartIII and PartIV and SamplingFromExpandingNets are board targets with a triage only; a reader who looks for "the booth of a hall" finds nothing. A word such as "planned", as Downstream consumers has, would do.

## N02 — The elimination section planned for ConvexAnalysisAndDuality is stated for linear forms only.

Its Layer 1 speaks of polyhedra (§1.3), and Tau Ceti's one-parameter step is affine. The cone form is what this roadmap uses and is general in A and B; the package might add one sentence giving the affine form (a polyhedron {F_i ≤ b_i} projects to a polyhedron), which follows by the homogenisation §1.3 already uses. An offer, not a request.

## Questions for the author

- 4.15(c) reads "G is a foot of τ" where the library's field is `τ.Good G` (AX/Spirit.lean, Spirit.lower). Is Part I's foot exactly that predicate? I could not check it: Part I has no text (R01).
- 3.12(c) lets trim call L(x) for x that need not be typed on K when origin(x) is the arbitrary sector. The statements all assume x colorful, so nothing fails; is the split pad of Part I §1.1(d) defined for every x, as the library's `Split.pad` is?

## Adversarial table

Values recomputed by me; "lib" is OAI26lib at the file named.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, angular measure d = 1 | [−1, 1], [0, 1], ℝ | ∫(1/2)(1+s²)^(−3/2) = [s/(2√(1+s²))]: 1/√2 ≈ 0.707107; 0.353553; 1. PressureLawsAndTaggedPacketsPartIV §5.10 Checks at its head: 1/√2, c₁ = 1/2 | agree | none |
| Conventions, sides | e_∗; m₁ − m_∗ | e_∗(dir s) = 1 > 0: side empty; s − 1 ≤ 0 ⇔ s ≤ 1 | holds | none |
| 1.1 offers, sign | z = 0, u good | q(u) ≤ q(u+w) ≤ q(u) + c ⇒ c ≥ 0; with ≥, every c ≤ 0 would be a price | Check true and separating | none |
| 1.1(a)–(c) against lib | ANG/Raw/Price.lean, Solo.lean, Offer.lean | Booth = (x, v, lab, t); q = limUnder horizon; mono, free (Holds or p = 0), convex with Mix, cold_bound, plain (tape = 0), pay_vertical; solo_smul for 0 ≤ s; Booth.recede for good u | as stated | none |
| 1.2 type | lib Hue: ∀ p, (∀ s ∈ k, p(dir s) ≤ 0) → solo = 0; fresh station of [−1, 1], 2 labels | solo(id, e_∗) = (1/√2)·log 2 = 0.490129 > 0 while e_∗ ≥ 0 on K | sign convention pinned | none |
| 1.3(b), (d) capacity (headline) | p = e_∗, −e_∗, m₁ on [−1, 1] | rise = 0.707107; 0; (1/2)(1 − 1/√2) = 0.146447; lib solo_le_rise, Hue.capacity: H ≤ mass·rangeLog | holds | none |
| 1.3(a) | U = V; U = {0}, V = {0, p} | h_V − h_U = 0; = max(p, 0), giving (b) | consistent | none |
| 1.4(a) | K all slopes, f = e_∗ | rise = 1 = ‖ê_∗‖ ≤ 2 | holds | none |
| 1.4(b) pointwise | (A, B) = (−1, 3), (−1, −3), (−2, 1), (0, 5) | max(A+B, 0) vs |A+B|+|A−B|+2A: 2 ≤ 4; 0 ≤ 4; 0 ≤ 0; 5 ≤ 10 | holds | none |
| 1.4(b) | f = m₁ − m_∗, g = e_∗; f = c·e_∗, g = 0 | √2·0.146447 = 0.207107 ≤ 2; c²·mass(K) > 0 = 2‖ĝ‖² | holds; fails without f ≤ 0 on K | none |
| 1.4(b) algebra | n, x, y | (x−n)² + (y−n)² = 4n² + 2‖ĝ‖² − 2n(x+y) ≥ 0 ⇒ n(x+y−2n) ≤ ‖ĝ‖² | holds | none |
| 1.5(b) | offered prices [c₀, ∞) with c₀ > c | e = c₀ has no offered price below: hypothesis fails | statement holds | none |
| 1.5(c) pivot (headline) | Step 1 displacement; Step 2 with w = −max(B, 0)e_∗; r = 0, f = g = id in ℤ/2 | (p + r) − (1−s)p = r + sp, cost ≤ 2s²‖p̂‖²·rangeLog/‖r̂‖; w and w + r ≤ 0 on K and L; p − P_s = s(p − w); at r = 0: f + g = 0 known, solo(id, e_∗) = 0.490129 > 0 | holds; r ≠ 0 needed; lib Offer.pivot has the same hypotheses | none |
| 2.6(c) | split of [−1, 1] by m₁, m = 2; ι empty | e(pad) = 2·0.353553·log 2 = 0.490129 = mass(K)·log 2; one sector of mass 1 (√(2π)∫₀^∞ p dγ = 1) | holds | none |
| 2.8 realm | lib ANG/Realm.lean: ground, move, down, read, pivot, key | six rules as stated; Black, Agree, Held, Has as stated; constants by read over the empty family | as stated | none |
| 2.9 | lib ANG/May.lean, may | (∀ R, R.Has Y → R.Has X) → τ.May X Y | as stated (May is Part I's, R01) | none |
| 3.10(c), ι empty | faces a, b, c multiples of e_∗ | hypothesis on p + q = 1, p, q ≥ 0 ⇔ c ≤ min(a, b); f = min(a, b) | holds; none for c > min | none |
| 3.10(e) sandwich (headline) | proof; V = ℝ, X = Z = ℝ, Y = 0, ℓ = id, a = id, b = c = 0 | (p, a(p)), (q, b(q)), (−r, −c(r)) ∈ bad via q = 0, p = 0, p = q = 0; (0, −1) ∉ bad; f = g(·, 0)/g(0, −1). Control: hypothesis 0 ≤ 1 holds, f ≤ id and 0 ≤ f on ℝ impossible | holds; positivity of ℓ needed | none |
| 3.10(d) | X, Y disjoint | p, q ∈ cone X at level 1 ⇒ slope in X, not in Y: hypothesis vacuous | holds; lib across | none |
| 3.10(b) hull | [−2, −1], [1, 2] | slope (r₁s₁ + r₂s₂)/(r₁ + r₂) fills [−2, 2] | holds | none |
| 3.11(a) | six faces on [−1, 1] (R03) | exactly one case each | holds | R03 |
| 3.11(c) | d(t) = max_K P(t)(dir s) | P(t) ≤ d(t)e_∗ on K, move applies | holds | none |
| 3.12(d) projection (headline) | K = [−1, −1/2], J = [1/2, 1]; K = [−1, 1], J = [0, 1] | faces m_∗/2 − m₁ (≥ 1 on K: none), m₁ − m_∗, −e_∗ (all): 0 in every order; −m₁ splits into [0, 1] and [−1, 0], the rest all: L(x) in every order. lib proj_typed, proj_holds, proj_add, proj_of_typed, proj_support, proj_orthogonal | holds | none |
| 3.12(e), 3.13(e) | proof read | two paths along t from x and Path.agree; refinement with {J}: a cell inside J gives constant paths, a cell whose cone's interior misses cone J gives trim = 0 on both lists (lib trim_support: 0 or typed inside K and every side) | holds | none |
| 3.13(a), (c) | [0, 1] against [−1, 1], [−3, −2]; [−1, 1] against [0, 2]; R = {[−1, 0], [0, 1]} | inside; interior of cone disjoint; neither; apart and covering | holds (wording C04); lib Facing, Typed.refine, resolution | C04 |
| 4.14(b)–(d) against lib | AX/ACT/Hop.lean, Cert.lean, AX/Shape.lean | δ ≤ q ≤ 1/10⁶; load M·Σ mass ≤ q·mass/δ; 12 axes, P ≥ 1/q, δ ≤ qh; P²⁰⁰·#J·M ≤ #I; exponents dim+1 and dim with dim = d + 1; claim (1 − 10⁴q)·log 2·Σ; Wet with 4q, q², l(α+β) ≤ mβ; payoff 1 − 20q | as stated | none |
| 4.14(e) knots | w = 2, n = 2, z = 0.3 | knots ∓1/2; |±1/2| + 1/2 = 1; tangents 0.05 and −0.55 | holds; lib knot_separate without w > 0 | none |
| 4.15(c) (headline of the family) | lib AX/Spirit.lean; no edges; a = b = 1/4, k = 2 | val = (1 − (b−a)2k)·#R·#I·k·c·D/Z; right side as stated; left ≤ 0 for c ≤ 0, right ≥ 0; factor 1, coefficient 8 | as stated | none |
| 4.16(c) | ι empty, k = 3 | xCap = 3·log 2·D/Z = log 8·D/Z | holds | none |
| Planned ConvexAnalysisAndDuality §1.5 | A = B = ℝ, F₁ = y − x, F₂ = −y; image and sum corollaries | F₁ + F₂ = −x vanishes on 0 × ℝ, projection {x ≥ 0}; image along the source factor (finite-dimensional) | holds | N02 |
| Planned ConvexAnalysisAndDuality §1.6 | P = [−1, 1]: g = x, x − 5; P = [0, 1], g = x; g = 0 | [−1, 0], [0, 1]; P and ∅; {0} with empty interior = {x ∈ (0, 1) : x < 0}; both pieces P | holds; nonconstant needed | none |

## Verified sound

- Mathematics: 30 rows above; all 30 Checks of the README recomputed, one of them loosely worded (C04), none false in substance.
- Sources, the sampled targets 1.1–1.5, 2.6, 2.8, 2.9, 3.10–3.12, 4.14–4.17 (and 2.7, 3.13): every file named in a Locators line was opened, and each of the declaration names listed (some 390, matched by the last component of the name) was found declared in its file; the definitions Booth, q, tap, solo, Offer, Knows, Hue, rise, Studio, Kind, Typed, Realm, Black, Agree, PolyCone, hullSet, Split, Slice, slice, trim, origin, proj, Half, Piece, Path, Colorful, Facing, Apart, Problem, Range, Grouping, Spec, Block, Cert, Hop.Cert, Chunk, Fleet, knot, slot, output, xCap, yCap, Ready and Spirit were read and agree with the README's statements (R03 and C01 aside).
- 4.17 and References against OAI26TSF: §8.3 (p. 184, line 9139), §§8.3.1–8.3.5 (pp. 185, 187, 189, 191, 192), Definitions 8.24 (p. 186), 8.25 (p. 187), 8.26–8.28 (p. 189), the triple crossing lemma (ends p. 191, line 9466), Definitions 8.41, 8.42 and Proposition 8.43 (p. 203), Definition 8.61 and Assumption 8.62 (p. 222), §14.2 and Theorem 14.1 (p. 387); printed page equals page position (running heads at lines 9204 and 19288). The twelve comparisons agree with what those passages say (four rules in 8.26; b < 1 and any prime in 8.41; the factor of 8.43; hA(1 − A/M) in 8.61).
- Library names at the pins. Mathlib: `Filter.limUnder` (Topology/Defs/Filter.lean), `le_of_tendsto_of_tendsto` (Topology/Order/OrderClosed.lean), `ProbabilityTheory.stdGaussian` (Probability/Distributions/Gaussian/Multivariate.lean), `MeasureTheory.integral_mono_of_nonneg` (MeasureTheory/Integral/Bochner/Basic.lean), `parallelogram_law_with_norm` (Analysis/InnerProductSpace/Basic.lean), `Module.finBasis` (LinearAlgebra/Dimension/Free.lean), `PointedCone.DualFG` (Geometry/Convex/Cone/DualFinite.lean: C is the dual of a finite set for a pairing; nothing on topology), `Submodule.FG.map` (RingTheory/Finiteness/Basic.lean), `Convex.closure_interior_eq_closure_of_nonempty_interior` (Analysis/Convex/Topology.lean), `InnerProductSpace.toDual` (Analysis/InnerProductSpace/Dual.lean), `abs_sub_abs_le_abs_sub` (the additive form of `mabs_div_mabs_le_mabs_div`, Algebra/Order/Group/Abs.lean). Tau Ceti: `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (Analysis/Convex/Polyhedron/Projection.lean: one parameter t ≥ 0, affine rows, no projection along a factor and no image under a linear map), `PointedCone.fg_iff_dualFG` (Geometry/Convex/Cone/MinkowskiWeyl.lean), `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` (Geometry/Convex/Cone/Farkas.lean), `TauCeti.Convex.signCell`, `isOpen_signCell`, `closure_signCell`, `iUnion_signCell`, `signCell_disjoint` (Analysis/Convex/Polyhedron/SignCell/Basic.lean), `TauCeti.IsConvexPolyhedron` (Analysis/Convex/Polyhedron/Basic.lean).
- Supplier citations resolved now. PressureLawsAndTaggedPackets §§1.1, 1.6–1.9, 2.1, 2.3 and its `rangeLog`; PressureLawsAndTaggedPacketsPartII §§1.1–1.3 (copy is a law at the nonarchimedean flavours, cold among them, as 1.3(a) uses it); ArithmeticTensorProductFormula §§1.1 and 1.3(a) (w({x, y}) = ‖x − y‖); ArithmeticTensorProductFormulaPartX §§2.4 and 2.5; PressureLawsAndTaggedPacketsPartIV §§1.1(c), 2.2, 2.3(a), 5.10(a)–(f), 5.11: each at the head of the open pull request that adds it. On main: ConvexAnalysisAndDuality §§1.3, 1.4, 2.4 (Layer 1 ends at 1.4; the ids 1.5 and 1.6 are free and the README mentions neither), ScatteringDiagrams §1.1, TensorProductCombinatorics §1.3, TuttePolynomialAndArrangements §3.1, LowRankRandomizedAndTensorApproximation Layer 3. Not resolved: ActivationOfProjectedProducts (R01).
- Planned additions. The two for ConvexAnalysisAndDuality are general, belong to its Layer 1 ("convex sets and cones", the heading the plan names), are stated by no roadmap, Mathlib or Tau Ceti (the pinned one-parameter step and the sign cells on the whole space are cited as such), and are listed under that supplier as sections the package adds. No other package on the board adds a unit to that layer. The third entry: R04.
- Duplication audit. No second owner of booths, sector types, realms, the angular projection or the certificates in the roadmaps on main or the open heads (searched by object: "angular projection", "typed signal", "Fourier–Motzkin", "projection of a polyhed"). TensorProductCombinatorics §1.3 owns elimination for rational polyhedra as adapters; the real statement is the planned section, compared with it.
- Overlap check: read PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPackets (PartV, PartXII and PartIII by their scope only); stations, labs, kits, sectors, mass and fresh sector stations are owned by PressureLawsAndTaggedPacketsPartIV and cited here; the facts on fresh stations for all costs are held here for it (R04); nothing else shared. No list of roadmaps on main or by results was given.
- Dependency check, on the README as it stands:

      candidate: ActivationOfProjectedProductsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
      depcheck: 109 roadmaps, 501 edges, 0 problem(s)

  Section check, on the README as it stands:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ArithmeticTensorProductFormula (#7719 at f8019b2)
      sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  Both are clean only because the two suppliers of R01 and R02 are not on the Needs lines; with them added the section check gives the UNRESOLVED lines quoted in R01.
- Headline theorems: capacity (1.3(b), (d)), the pivot (1.5(c)), the sandwich (3.10(c), (e)), the angular projection (3.12(d), 3.13(c)), and the family's headline, the activation inequality as a predicate (4.15(c)). A design has no `Suggested.lean`; the Conventions say which statements the file will carry (3.10(a), 3.10(e), 3.11(a), 4.14(e)), and those four are statable on Mathlib carriers. This lane does not elaborate, and nothing was elaborated.
- Downstream use: the activation inequality 4.15(c), 9 clauses: studio E → 2.6(a), whose environment is ActivationOfProjectedProducts §1.1(a) (no text, R01); problem A and Ready → 4.14, 4.15(b); #I·k ≤ M → 4.15(c); trace τ, foot G, liveness → ActivationOfProjectedProducts §§3.6–3.8 (R01); Typed → 2.6(b); output and proj → 3.12, 4.15(a); H_τ → ActivationOfProjectedProducts §4.11 (R01); mass → PressureLawsAndTaggedPacketsPartIV §5.10(b); xCap, yCap, D, Z → 4.15(a), 2.6(a).
- Downstream use: soundness of free deductions 2.9, 4 clauses: realm → 2.8; "has" → 2.8; exact tests on Ω_E → PressureLawsAndTaggedPackets §1.6 and 2.6(a); appending at fee 0 in a trace → ActivationOfProjectedProducts §3.8 (R01).
- Downstream use: x ≡ Σ proj_(R_i)(x) (3.13(c)), 5 clauses: Typed → 2.6(b); apart → 3.13(c); cones and interiors → PressureLawsAndTaggedPacketsPartIV §5.10(a); proj → 3.12(c) with split pads of ActivationOfProjectedProducts §1.1(d) (R01); ≡ → 2.8.
- Source independence: 23 passages compared with 2 sources (12 passages of OAI26TSF at the locators of 4.17, 11 docstrings and definitions of OAI26lib), none shared beyond identifiers and formulas; largest share OAI26lib, about 90 of 125 locators; contents compared with OAI26lib (its files in import order) and with OAI26TSF §§8.3.1–8.3.3: independent. The sections map many files to one, the order 1.1 → 1.2 → 1.3 → 1.5 → 2.6 → 2.7 → 2.9 and 3.10 → 3.11 → 3.12 → 3.13 → 4.15 → 4.16 is forced by the Needs lines, and realms (2.8) come before splices (3.11) where the manuscript has Definition 8.25 before 8.26. Zie95 was not read (below).
- Research link: the activation inequality is the hypothesis that OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, Assumption 8.62 with Definitions 8.41–8.61, assumes and later derives, and its formal library uses it for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README's Summary and OAI26TSF §8.3.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are declarations of openai/math (Hue.capacity, Offer.pivot, balance, proj_typed and resolution, Spirit), read there; it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (convex geometry and an entropy calculus over number fields). No cited author matches the pull request's author.
- Filed text: 23 sections compared (Scope, statuses, owned elsewhere, notation, §§1–17, why it matters, sources); departures: R03. Two lesser differences are small corrections (C01, a source locator; C03, a section number). The two additions filed "to ConvexAnalysisAndDuality §1.3" are planned as new sections at the end of its Layer 1, as additions are placed, with the filed statements; the added clauses 3.10(e), 3.12(e), 3.13(e) and 4.16(f) stand beside the filed ones, which stay.

## Not verifiable

- ActivationOfProjectedProducts: no README or design exists; none of its roughly sixty cited clauses could be opened (R01).
- Zie95, Lecture 1: paywalled and recorded as uncertified in the manifest; cited at chapter level for Fourier–Motzkin elimination only, not opened.
- The T2 routes: I checked that the DeskTheory declarations they name exist in the files named (Lab.meter_plain, Lab.meter_add, Lab.meter_majorant, Light.compact, Lab.pay_eq, Roll.nonneg, Roll.collapse, Push.stationary, Iso.price, Roll.price_prod, Reel.price_pi, Kit.rig_ready, Kit.ent_eq, Ready.anchor, Roll.record_free, Stock.promote, Stock.promote_e, Roll.e_prod, Ready.pi), not that the library builds.
- Elaboration: not available in this lane, and a design has no Lean file.
- Automatic checks set aside as false positives: the two "found nowhere" leads for ConvexAnalysisAndDuality §§1.5 and 1.6 are the planned additions.

## Source issues

- none

## For the human reviewers

- Sequencing: ActivationOfProjectedProducts (Part I) has a triage only (`packages/ActivationOfProjectedProducts/target.md`); this design cites about sixty of its clauses. Whether Part II waits for Part I's design is a decision on order (R01).
- Licence: the sources are openai/math at commit 25d68c0 (Apache-2.0 per the filed text, copyright placeholder unfilled; the Lean files carry no copyright line). The package's Lean statements for 3.10, 3.11(a) and 4.14(e) will follow ANG/Polyhedron.lean, ANG/Balance.lean, ANG/Slice.lean and Apex/ACT/Knot.lean.
- Not tested: Zie95 (`sources.toml`, uncertified) was not read; it carries no headline and one chapter-level citation.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4f9344ddfcc724d2d65e5fe6f8b5e30c0ca673e2", "job": "REV-DESIGN-ActivationOfProjectedProductsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
