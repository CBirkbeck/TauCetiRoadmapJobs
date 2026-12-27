<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47453#issuecomment-8111759320 -->
Red team round 1 pass b (claude) of e74714c

Verdict: needs_changes

**Source independence:** 11 passages compared by hand with 3 sources (6 manuscript passages at the locators above, 5 docstrings of OAI26lib), and every run of six words of the README and of Suggested.lean searched in the comments of the 25 cited library files and in the cited manuscript pages: none shared beyond one six-word run with a docstring of Balance.lean; largest share OAI26lib, 30 of 36 locators; contents compared with OAI26lib (a folder of at least 80 files, 23 of them cited, grouped here into ten sections) and with OAI26TSF §16.4 (2.8 and 2.9 against §16.4.3, 2.10 against §16.4.2, in the opposite order): independent

**Research link:** the two layers restate the subquotient calculus and the bindings of the formal library accompanying OpenAI's 2026 preprints on Tate–Shafarevich finiteness and on the Birch and Swinnerton-Dyer conjecture over ℚ, where they serve the slicing theorem (OAI26TSF Theorem 16.13) and the final restriction theorem (OAI26BSD Theorem 3.80); README Summary, and both passages as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the four headlines are carried by OAI26lib (openai/math at 25d68c0, unrefereed), every cited declaration found. Field: mathematics (number theory). The sources' author is OpenAI; it does not match the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) In 2.6(a) the identity share(p, a, a·num p) = 1 is stated for every a, and it is false at a = 0

   An implementer who states 2.6(a) as written is asked for a false equation, in the clause that fixes the normalisation of the share (the full shell has share 1). In 2.6(a) (line 274) the clause reads "share(p, a, a·num p) = 1", after a semicolon that closes the clause "if SliceOK(p, a, c) and b > 0"; it carries no hypothesis of its own, and share is defined just above for all a, b ∈ ℝˢ. At a = 0 the shell is (0, 0), and share(p, 0, 0) = log(0/0)/log p = log 0/log p = 0, by the conventions the roadmaps themselves record (x/0 = 0, stated for R in the Junk values of this README and holding in ℝˢ by transfer of the real convention; log 0 = 0, Junk values of RestrictionSpacesOfStationsPartII). So the left side is 0 and the right side 1. For a < 0 the quotient is num p and the identity holds; a = 0 is the only failure. The library states the hypothesis: OAI26lib RC/VF/Spiral.lean, SliceOK.share_shell, takes 0 < a (its neighbour SliceOK.shell, which the README does state "for a > 0", takes the same). The filed text has the same sentence (§6(a) of board issue 42331), so this is a slip of the filed text carried over, not a departure. The smallest repair: "share(p, a, a·num p) = 1 for a > 0". At a = 0 the repaired clause says nothing, and at a = 1, p = 3 it gives share(3, 1, 3) = 1, the value of the Conventions and of the first Check of 2.6. A Check could record the junk value: share(p, 0, 0) = 0.

**Summary.** One finding (P2): an identity of 2.6(a) is stated without the hypothesis a > 0 and fails at a = 0. Four small corrections and two format notes, none blocking. Everything else that I recomputed, read in the formal library or read in the suppliers holds: the 110 supplier citations, the 257 declaration names of the locators, the hypotheses of every statement against the library's signatures, the 32 Checks, and the filed text section by section.

## C01 — The Summary states the hypothesis of the cold balance for one family, where 1.5(b) and the library ask it of every family

The Summary's sentence (line 10) reads "If the joint evaluation Π_i ev(s_i, x) of a G-small legal family of pairwise apart live slots is onto whenever the residue res x of the width equals the residue sum …, then at every width x its rank is …", which a reader takes as a statement about one family. In 1.5(b) (lines 227–229) the surjectivity is a hypothesis "for every width x and every legal family (s_i) over I", and the conclusion is then drawn for every family; the library's Plates.cold_balance has the hypothesis `balanced` quantified over all s : I → Slot (OAI26lib ER/Rebase/Shrink.lean). The quantifier is used: the third case of the route applies the hypothesis to the thinned family (t_i), which is not the family the conclusion is about. The module docstring of `Suggested.lean` names the same headline with no hypothesis at all (lines 20–21), which reads as clause (2) of the cold page, a hypothesis and not a theorem.

A wording that says what 1.5(b) says: "If, for every G-small legal family of pairwise apart live slots, the joint evaluation is onto at the widths whose residue equals the residue sum of the fine lengths, then for every such family and every width x its rank is unit·min(res x, Σ_i res μ_(s_i))"; and in the docstring "…is unit·min(res x, Σ_i res μ_(s_i)), provided the joint evaluations of all such families are onto at the critical widths".

## C02 — The route of 2.9(e) passes from DigitPage (12) to "ey(w′) lies in E" without the step that gives it

DigitPage (12) of RestrictionSpacesOfStationsPartII §3.14 identifies the preimage of D ⊔ E under ey(s, p, x) with the preimage of Im_(res h)(Vy(b, p)) under arc(p, b, s.a)(s.b)∘cut(p, x, b). For the v of the route this gives arc(p, b, s.a)(s.b)(cut(p, x, b)(v)) ∈ Im_(res h), not yet a statement about cut(p, x, b)(v), and so not about w′ = vy(p, b, x, 1)(cut(p, x, b)(v)). The library's proof (OAI26lib ER/Rebase/PrefixSplit.lean, Sync.prefix_split) inserts two steps: cut commutes with the arcs (DigitPage (7)), and v, lying in the range of the projector arc(p, x, s.a)(s.b), is fixed by it; so cut(p, x, b)(v) itself lies in Im_(res h)(Vy(b, p)), and the maps vy and ey carry Im_(res h) into Im_(res h) (RestrictionSpacesOfStations §2.8(e), already on the *Needs:* line). A T2 route names the library's steps in order; adding "by DigitPage (7), v being fixed by the arc (RestrictionSpacesOfStations §3.11(a)), cut(p, x, b)(v) lies in Im_(res h)(Vy(b, p)), and maps carry Im_(res h) into Im_(res h)" after the sentence on DigitPage (12) (line 401) completes it.

## C03 — The *Needs:* lines name five suppliers without section ids

On every *Needs:* line the sections of HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII are replaced by "the sections of … that the Dependencies of this layer list for this section" (lines 98, 134, 172, 204, 243, 288, 318, 363, 403, 437). A reader of one section has to go to the end of the layer to learn what it rests on, and the section check has nothing to compare these lines with. The Dependencies paragraphs do carry the ids, signed, and I compared them section by section with the routes (the table below): nothing a route uses is missing there. The reason for the form is real today: these five roadmaps are accepted designs on the board with no README the check can read, and on a copy of the README whose *Needs:* line of 1.1 read "HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11" the section check printed three lines `UNRESOLVED: … no roadmap has that name`. The unsigned form the station roadmaps use (the roadmap's full name before each id) is not available here either, because ids 1.1, 1.2, 2.6 and 2.7 of HyperfiniteLengthCategoriesPartII are also section ids of this roadmap. So this is for the port: once the five suppliers are on main or in open pull requests, each *Needs:* line takes the signed ids its Dependencies sentence has (for 1.1: "HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11"), and the sentence of the Conventions that explains the present form (line 48) goes.

## C04 — The consumer line for Part VII lists fewer clauses than that Part's filed text names

Under Downstream consumers (line 461) RestrictionToSynchronizedIntervalsPartVII "is to use … 1.3(a), (c) and (d) … 2.6(d)". The scope paragraph of that Part's filed text on the board names "Part V §§1(a)–(c), 2(a)–(d), 3(a)–(d), 4(a)–(b), 6(c)–(d)", that is, also 1.3(b) and 2.6(c). The line is a forecast and no statement depends on it; it would read "1.3 with (a)–(d)" and "2.6(c) and (d)".

## N01 — "The family's filed texts" is a pointer a reader of the roadmap repository cannot follow

The Conventions (lines 35 and 37, the table header "Short numbers in the family's texts") and the Scope (line 473, "the short references of the family's filed texts") refer to texts that exist only on the board. "The numbering by which the other parts of the family cite this roadmap", which the Numbering bullet already uses, says the same without them.

## N02 — The table of supplier ids omits one section the README cites

The row of HyperfiniteLengthCategories (line 39) lists 2.5 and 4.11; the first Check of 2.10 also cites §4.13, which the supplier contracts list. The sentence after the table (line 48) names the Check-only sections of HyperfiniteLengthCategoriesPartIII and could name §4.13 beside them.

## Verified sound

**Counts.** Declarations of `Suggested.lean` read: 0 (the file declares nothing; all 41 lines read). Bold README targets read: 10 sections with 40 lettered clauses, the three Preliminaries or Carving paragraphs and the three Definitions, all 542 lines. Locators verified: 30 file locators of OAI26lib (257 declaration names, each matched by script to a declaration of its cached file at commit 25d68c0; two names are not declarations and are not presented as such: "Sends" in Send.lean is the namespace of the lemmas listed, and QBar is the library's name of reduction data), and all 6 manuscript locators (OAI26TSF Theorem 16.13, p. 443, OAI26TSF line 22096; §16.4.2, p. 451, line 22523; §16.4.3, pp. 452–453, lines 22567–22612; Theorem 18.10(3), p. 490, line 24522; OAI26BSD Theorem 3.80, p. 102, OAI26BSD line 5046; §3.7.5, p. 103, line 5068, with the restriction ((W ∩ U) + D′)/D′ at line 5093; printed page numbers read from the running heads). Checks tested: 32 of 32, and the four witnesses of the Conventions. Sibling citations checked: 110 supplier citations (table below), 8 comparison citations, 9 library names at the pins.

**Table of declarations and targets.** `Suggested.lean` has no declaration, no `variable`, no instance context: there is nothing to tabulate on the Lean side. Targets, with the library declaration whose signature I set beside the statement:

| Target | Library signature compared | Agreement |
| --- | --- | --- |
| 1.1(a)–(c) | Match.zero … diff; Partial.lift, eq, frame, pull_iff; Frames.of_match, lower, upper, post, lower_iff, down, down_iff, dim_down, dim, down_cap, cost, down_sup | same hypotheses; of_match at ⊤ as (b) says |
| 1.1(c′), 1.2(a′), 1.5(a′) | none (written here) | recomputed, rows below |
| 1.2(a)–(d) | Sends.id … dim_range, range_down, central, down_pre, preimage, pre_projector, projector_dim, bij, auto, self; Preserves.between, Preserves.graph, etch, etch_spec | same; ker and dim_range carry f(U) ⊓ K ≤ f(L) |
| 1.3(a)–(d) | Trace.on, off, on_frames (r(S) = S′), off_frames (r(ker f) = ker f′, f′ onto); couple, Frames.prod, Sends.pair, copair; Frames.pi_inj; Anchor and its lemmas; stone_frames; join_pair, Anchor.prod | same |
| 1.4(a)–(c) | Ported, Ported.mount, drip_down (L ≤ D ≤ U), Match.roll, Frames.roll_down, free, drip_ker, drip_frames, Ported.wrap; Mounts.dim_drip, dim_crop (0 ≤ A ≤ B, bars of length 2B) | same |
| 1.5(a), (b) | red_join, red_hem (at a label); Plates.cold_balance | same; the hypothesis of (b) over all families (C01) |
| 2.6(a)–(d) | SliceOK lemmas, share_shell (0 < a), slide, spiral, spiral_res, slot_exists, slot_share, recenter, the guards of Hatch.lean | same except the hypothesis of share_shell (R01) |
| 2.7 | Bind.lean, Through.lean (free_bind₂ without pages; ev_eq, vx, vy₂, vy, cut_split, cut under Rooted) | same |
| 2.8(a)–(f) | dim_image_add_le, twin_bound, heat_add, heat_zero (0 < a), heat_compl, capacity (w ≤ loft², 0 ≤ h ≤ bar), second_reading, small_heat, twin_heat, heat_eq, arc (Slim x, 0 < a) | same |
| 2.9 | Knot.lean (wrap_pour for every mode; resY and drip_pour for valid m, which is standing), PrefixSplit.lean | same |
| 2.10 | Slot.Carve, SplitCell, tight_interval, tighten, Reed and its ten consequences, Sync.res, cold, hot, res_canon | same |

The 25 library files hold no `sorry`, `admit` or `axiom` (searched).

**Adversarial pass.**

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.6(a), share(p, a, a·num p) = 1 | a = 1, p = 3; a = −1; a = 0 | log 3/log 3 = 1; log(num p)/log p = 1; log(0/0)/log p = 0 against 1 | fails at a = 0 | R01 |
| 2.6(a), complementary share and additivity | p = 3, (1, √3), (√3, 3); (1, 2), (2, 3) | 1/2 + 1/2 = 1; (log 2 + log 1.5)/log 3 = 1 | hold | none |
| 2.6(a), slots | band (1, 2), thickness t | t·log p·(log 2/log p) = t·log 2 = μ_s | holds for every p | none |
| 2.6(b), route | arc (a, b), 1 ≤ x ≤ y ≤ b/a, y − x ≤ 1 | a·y ≤ a(x + 1) ≤ 2a·x; shares of (a, ax), (ax, ay) in [0, 1] and additive, so the clipping in F changes nothing | chunk form of RestrictionToSynchronizedIntervalsPartIII §1.7(b) applies with d = 1 | none |
| 2.6(b), Check 3 | p = 3, slope 1/2, f = [b > 2a] | f(1, 3) = 1 > 0 + 0; slope·share(3, 1, 3) = 1/2 < 1 | subadditivity needed | none |
| 1.1(c) dimension and leak form | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩; D = ⟨e₁ + e₂⟩, ⟨e₂ + e₃⟩ | 1 = 1 − 0; 0 = 0 − 0; 1 − 0 = (2 − 0) − (1 − 0) | hold | none |
| 1.1(c) join | k², r = {(a e₁, a)}, D = ⟨e₂⟩, E = ⟨e₁ + e₂⟩ | r(D) ⊔ r(E) = 0, r(D ⊔ E) = k; U ⊓ (D ⊔ E) = U ≰ 0 | hypothesis needed | none |
| 1.1(c′) | full relation k × k at D = ⊥, ⊤; r = {(a, 0)} at D = k; D ≤ dom r | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; 0 + 1 = 1 + 0; modular law gives dom r ⊓ (D ⊔ E) = D ⊔ (dom r ⊓ E) | holds | none |
| "presents U/L", the wrong model (L, U exchanged) | any relation | ker r ≤ dom r always | excluded | none |
| 1.2(a′) equality | D ≤ dom r, vert s = ⊥ | y′ ∈ s(f(D)) has f(x) ~ y′ and f(x) ~ f′(x′), so y′ = f′(x′) | holds | none |
| 1.2(b) kernel and rank | r = id of k, s = k × 0, f = id; r = s : (a, b) ↦ b on k², f = (a, b) ↦ (0, b) | ker f′ = k ≠ 0 = r(ker f), rank 0 ≠ 1; ker f′ = 0 = r(ker f), rank 1 = 1 − 0 | hypothesis needed and sufficient | none |
| 1.2(b) preimage clause | route with f(L) = K | f(x) ∈ E ⊔ K = E ⊔ f(L), x − l ∈ f⁻¹E matches x′ | holds | none |
| 1.2(c) projectors | p(a, b) = (0, b), q(a, b) = (a, 0) on k²/⟨e₁⟩ | rank 1 = 1 − 0; rank 0 = 1 − 1; f(x − f(l)) = f(d) ∈ D | hold | none |
| 1.3(a) push-forward | route | x − z ∈ ker f matches x′ − z′ ∈ ker f′; ker = f(L) | holds | none |
| 1.3(c) | I a point, f = id, f′ = 0, K = k, L = 0 | dim K = 1 ≠ 0; f′ not injective | hypothesis needed | none |
| 1.3(d) sector projection | k³, lo = ⟨e₁⟩, hi = ⟨e₁, e₂⟩ | zone lo = zone hi ⊓ zone lo, zone hi = zone hi ⊔ zone lo; dims 1, 1, 0 as in 1.1 | Anchor holds, values agree with HyperfiniteLengthCategoriesPartVI §4.14(a) | none |
| 1.4(b) freeness | (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0; B = 0 | mass 2 − 1 = 1; 2m = 1 and m = 0 impossible, X/L needs 2m = 3 and m = 1; all dimensions 0 | holds; freeness of L needed | none |
| 1.4(b) last wrap claim | route | π′ onto as π(inc⁻¹U) = drip(π, U); Im_B(X′) = r(Im_B X) ≤ S′; K = π(inc⁻¹L) = f(L) | holds | none |
| 1.4(c) | ℤ/p⁴, S = T = pX, B = 2, A = 1 | dim drip = 2 = 3 − 1 = dim p²X | holds | none |
| 1.5(a) | ℚ² mod p^D, A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩; B = ⟨(0, 1)⟩ | meet of reductions of length 1 ≠ 0, join of length 2D − 1 < 2D; both sides (ℤ/p^D)² | hypothesis needed | none |
| 1.5(b) | unit = 1, res μ = 0.3, 0.5; res x = 0.5, 1.2, 0; I empty | c = 0.625, thinned sum 0.5, rank 0.5; c = 2/3, res y = 0.8, rank 0.8; 0; 0 = min(res x, 0) | holds, using the hypothesis at a second family | C01 |
| 2.7(b) cut identity | x + y ≈ w | B·mass·res w = B·mass·res x + B·mass·res y | rank–nullity closes both inclusions | none |
| 2.7 Checks | U = ⊥; U = U_max | mass 0, bindings ⊥; restrict = ⊤, mass = dim V(1) = unit | agree with RestrictionSpacesOfStationsPartII §§1.4(c), 3.8(2) | none |
| 2.8(b) | ℤ/p², B = 2: D = 0, f = 0, g = id, h = 1; D = X, f = g = 0 | 0 + 1 = 1 − 0; 0 + 0 = 1 − 1 | attained | none |
| 2.8(e) from (b) and (d) | w = x + 1 + h, bar·s.b ≤ 1/2 | res(x + bar·s.b) ≤ res(x + 1/2) < res w; res(x + 1 + h·s.b) ≤ res(x + 1) + res h/2 < res w as res h > 0; w ≤ ledge + 2 ≤ ledge² as ledge ≥ 2 | side conditions of (d) and of recentring hold | none |
| 2.8(f) arithmetic | mass 2, res x = 3, σ = 1/4, h = 1/10 | 2·4.1·0.25 + 2·1.1·0.75 − 2 = 1.7 = 2·3·0.25 + 0.1·2 | identity holds | none |
| 2.8(f) ends and stability | b = a; b = a·num p; a < b < a·num p | 0; B·mass·res x; leak = B·mass·res x·(σ + 1 − σ) − B·mass·res x = 0 | holds for Slim x | none |
| 2.9(b) | J = ey₂(bind₂) at a wide x | B·mass·res μ_s ≤ dim ρ_B(J) ≤ dim J/2 (chord); dim J ≤ 2B·mass·res μ_s (rank–nullity) | equality, free of bar 2B | none |
| 2.9(d) last clause | Seat j, valid m | TrayPage (14) at (0, j) gives knot ≤ drip(pour(j), knot₂); both free of bar B, mass mass(U)·res μ_s | equal | none |
| 2.10(a) | u = −f at x = a, x = y; the Check with ε = res(1/v(G)) | u(a, y) ≤ 0 + u(a, y); −f ≤ ε < 4^(−n) ≤ res((y − x)²), f(0, 1) = −ε | route sound; legality needed | none |
| 2.10(b) | s = (1, 2, t = 1), c = (1.2, 1.5); f = δ·res ν | 0.1667 − 0.1488 = 0.0179 ≤ 0.09; equality | holds, attained | none |
| 2.10(c) | SplitCell(s, l, t) | ker r_l ⊓ ker r_t = ker P(l.b) ⊓ ker(id − P(l.b)) = 0; κ·res(μ_l + μ_t) = κ·res μ_s | holds | none |
| 2.10(d) rank condition | t carving s; t ≤ s with t.t < s.t | unit·res μ_s(t.a, t.b) = unit·res μ_t; s.t·log(t.b/t.a) > μ_t | carving needed | none |

**Headline theorems.** Four, as the README's Formal statements bullet lists them: descent (1.1(c), 1.2(b)), the cold balance (1.5(b)), the exact balance (2.8(f)), the slot bindings (2.9(c), 2.10(d)). None is statable at the pins: length categories at a scale, rolling actions, plates and synchronized cuts are in neither pinned library (searched Tau Ceti for length categories, hyperfinite constructions and plates: no file; Mathlib has none), and their owners are not on main. The module docstring names each headline and what it lacks. Nothing is stated in their place, so there is no padding and no stand-in.

**Library and roadmap names.** `le_of_forall_pos_le_add` is the additive form of `le_of_forall_one_lt_le_mul` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean), with the hypotheses the contract lists; `LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `LinearMap.rank_add_le` and `TauCeti.SubquotientPresentation` with `mapInduced` exist at the pins. Comparisons read: SpectralSequencesAndConvergence §1.1 (the order isomorphism onto [B, Z] by preimage), YoungIntegrationAndRoughPaths §2.1 (uniqueness within K(t − s)^γ′), SubadditiveAndMultiplicativeErgodicTheorems §1.1, InterpolationAtRetainedPlacesPartIV §0.27 and the opening of §5.22, DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6 (headings). RestrictionToSynchronizedIntervals §6.17 is the rendering contract in that roadmap's accepted design.

**Ownership.** No other roadmap on main, open pull request in the list given to me, or board package states the relation calculus, bindings, heat, slot bindings or reeds; HyperfiniteLengthCategoriesPartIII §3.14(a) has only the map X/U → Y/V of an f with f(U) ≤ V, and HyperfiniteLengthCategoriesPartVI §4.14 is cited for sectors. The triage of InternalWeakCurvesPartII on the board adopts this roadmap as owner of the calculus, as the Scope says. The package makes no supplier addition and leaves no gap.

**Dependency check.**

```
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

**Section check** (the pull-request numbers of its first line written out in words):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (pull request 9131 at cbeab32); RestrictionSpacesOfStationsPartII (pull request 9230 at c369113); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea)
sections: 0 finding(s) against b74fa8e1a0b9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier citations.** One row for each citation of the two Dependencies paragraphs, which carry the ids of every *Needs:* line (C03). The three station roadmaps were read at the heads above; HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII in their accepted designs on the board (`packages/<Name>/design/README.md`). The last column says what I read there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | (a) descending wire arrows; (b) X × Y with fst, snd, pair, U × V and dim(U × V) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | (a) relations, dom, range, vert, ker, R(U), preimage, composite, with memberships at every precision; (b) dim vert + dim dom = dim R = dim ker + dim range; (d) graphs |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes | yes | closure rules of legality, among them definitions by cases on a decidable condition |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | (a) relations, dom, range, vert, ker, R(U), preimage, composite, with memberships at every precision; (b) dim vert + dim dom = dim R = dim ker + dim range; (d) graphs |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | (a) injective iff ker = ⊥, surjective iff rank = dim Y, dimension criteria for bijectivity |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b)–(c) radial views on [a, b] with min, slices, P = 0 below a and id above b |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (d) small types at G; legal residue families |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | (a) descending wire arrows; (b) X × Y with fst, snd, pair, U × V and dim(U × V) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | (a) relations, dom, range, vert, ker, R(U), preimage, composite, with memberships at every precision; (b) dim vert + dim dom = dim R = dim ker + dim range; (d) graphs |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | (a) injective iff ker = ⊥, surjective iff rank = dim Y, dimension criteria for bijectivity |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | (a) a subobject as an object with injective inclusion, quotients; (b) leakage laws |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | (c) Πf with components, maps into a product equal if components equal, block maps; (d) x ∈ ΠU iff every eval_i x ∈ U_i |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | sectors, obj(s) = hi/lo, up, down; (a) up(down U) = (U ⊓ hi) ⊔ lo, dim obj(s) = dim hi − dim lo, dim down(U) = dim(U ⊓ hi) − dim(U ⊓ lo) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | (a) a subobject as an object with injective inclusion, quotients; (b) leakage laws |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes | yes | rolling actions; (b)–(e): rolls on elements and subobjects, Galois connection, dim ρ_t(U) = dim U − dim(U ⊓ Ker_t), maps commute with rolls |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes | yes | Free(U, B, m); (a) dimensions, U ⊓ Im_t = ρ_t(U) for free U in free X, Ker_t = Im_(B−t); (d) the chord and the criteria |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, unwind, Mounts; TrayPage (1)–(14) |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | (a) drip, the criterion for mounts, mounts carry drips; (b) wraps of length B, (S ∩ U) ⊓ ker π = ρ_B(S ∩ U), drips free of length B |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val the order-preserving inclusion, x ≤ y iff val x ≤ₐ val y; (b) res additive and multiplicative on moderate elements, res 1 = 1, res x = 0 otherwise |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (d) small types at G; legal residue families |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b) residue sums over light sets and small types |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | (b) U ≤ V with dim V ≤ dim U gives U = V; (d) modular law for zones; D(U, V) defined |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | (a) injective iff ker = ⊥, surjective iff rank = dim Y, dimension criteria for bijectivity |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | (c) Πf with components, maps into a product equal if components equal, block maps; (d) x ∈ ΠU iff every eval_i x ∈ U_i |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | yes | (d) dim Π_i A_i = Σ_i dim A_i for G-small I |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, μ = tℓ, ν, cells, μ_s(l, r), restriction s|(l, r); (b) μ/b ≤ ν ≤ μ/a; (c) additivity, μ_s(l, r) ≤ (t/a)(r − l); (d) restriction |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes | yes | (a) reduction data: red_p a free bar of length D and mass dim U at labels, 0 off the labels; (b) gauges |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes | yes | (a) dim red_p(U) = active(p)·dim U, red_p monotone, f(red_p U) ≤ red_p(fU) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, slotCap, loft, ledge, d; (b) 1 ≺ bar at v(basic), 1 ≺_v(basic) ledge, 1 ≺_ledge loft; (c) μ_s a width below floorWide for live s, s′ ≤ s live |
| 1.5 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, sheets, V, V₂, film, Vy, proj; (c) B > 0, red₂ and V₂ free of length 2B, Vy the crop, free of length B |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates, plain or not, with the 27 operations |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer of standard statements at a stage, clauses (a)–(c) |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | (a) the relations ≼, ≺, ≤ₐ, =ₐ at a value |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | scales, v(G), moderate and tiny; tiny at G gives tiny at G′ ≤ G |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val the order-preserving inclusion, x ≤ y iff val x ≤ₐ val y; (b) res additive and multiplicative on moderate elements, res 1 = 1, res x = 0 otherwise |
| 2.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | (e) Ej_j, EjS_j and the gaps 1 ≺_(Ej_i) Ej_j for i < j |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes | yes | internal primes, num p, log p; (b) 2 ≤ num p and log p > 0 |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, μ = tℓ, ν, cells, μ_s(l, r), restriction s|(l, r); (b) μ/b ≤ ν ≤ μ/a; (c) additivity, μ_s(l, r) ≤ (t/a)(r − l); (d) restriction |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, slotCap, loft, ledge, d; (b) 1 ≺ bar at v(basic), 1 ≺_v(basic) ledge, 1 ≺_ledge loft; (c) μ_s a width below floorWide for live s, s′ ≤ s live |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | mat, OK, ht, Pass, powMat, natMat, fare, load, logSize, step; (c) logSize(p^e) = fare(p, e) ≥ ht(powMat(p, e)); (d) fare(p, step(p, x)) ≈ x |
| 2.6 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, twist, canon, valid; load(0) = 0 |
| 2.6 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, unwind, Mounts; TrayPage (1)–(14) |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots; (b) onDouble, onMiddle; (c) airs and AirPage (1) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | (b) Rooted with clauses (1)–(10); (d) spans; (e) rebased sheets |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes | (b) telescoping on an interval, with the quadratic and the chunk form |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val the order-preserving inclusion, x ≤ y iff val x ≤ₐ val y; (b) res additive and multiplicative on moderate elements, res 1 = 1, res x = 0 otherwise |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | (a) injective iff ker = ⊥, surjective iff rank = dim Y, dimension criteria for bijectivity |
| 2.7 | RestrictionSpacesOfStations §5.17 | yes | yes | (a) reduction data: red_p a free bar of length D and mass dim U at labels, 0 off the labels; (b) gauges |
| 2.7 | RestrictionSpacesOfStations §5.18 | yes | yes | (a) dim red_p(U) = active(p)·dim U, red_p monotone, f(red_p U) ≤ red_p(fU) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, slotCap, loft, ledge, d; (b) 1 ≺ bar at v(basic), 1 ≺_v(basic) ledge, 1 ≺_ledge loft; (c) μ_s a width below floorWide for live s, s′ ≤ s live |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | mat, OK, ht, Pass, powMat, natMat, fare, load, logSize, step; (c) logSize(p^e) = fare(p, e) ≥ ht(powMat(p, e)); (d) fare(p, step(p, x)) ≈ x |
| 2.7 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, sheets, V, V₂, film, Vy, proj; (c) B > 0, red₂ and V₂ free of length 2B, Vy the crop, free of length B |
| 2.7 | RestrictionSpacesOfStationsPartII §1.5 | yes | yes | crops; (c) an injective map of free bars of one length stays injective on crops |
| 2.7 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates, plain or not, with the 27 operations |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (1)–(9): (2) dim V(x) = unit·res x; (6)–(8) descents of vx, vy₂ and the mount of proj; (9) the bijection at a natural number |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1)–(13) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | Pages as the conjunction of the nine classes |
| 2.7 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots; (b) onDouble, onMiddle; (c) airs and AirPage (1) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | (a) drip, the criterion for mounts, mounts carry drips; (b) wraps of length B, (S ∩ U) ⊓ ker π = ρ_B(S ∩ U), drips free of length B |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes | yes | (a) ev(s, x)∘vx(μ_s, x, 1) = id for μ_s ≲ x; (b) resX surjective; (c), (e) ranks from ColdPage (2); (d) dim X(s) = unit·res μ_s |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut among its Checks |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | (b) Rooted with clauses (1)–(10); (d) spans; (e) rebased sheets |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val the order-preserving inclusion, x ≤ y iff val x ≤ₐ val y; (b) res additive and multiplicative on moderate elements, res 1 = 1, res x = 0 otherwise |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes | yes | rolling actions; (b)–(e): rolls on elements and subobjects, Galois connection, dim ρ_t(U) = dim U − dim(U ⊓ Ker_t), maps commute with rolls |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes | yes | Free(U, B, m); (a) dimensions, U ⊓ Im_t = ρ_t(U) for free U in free X, Ker_t = Im_(B−t); (d) the chord and the criteria |
| 2.8 | RestrictionSpacesOfStations §3.11 | yes | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b)–(c) radial views on [a, b] with min, slices, P = 0 below a and id above b |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, slotCap, loft, ledge, d; (b) 1 ≺ bar at v(basic), 1 ≺_v(basic) ledge, 1 ≺_ledge loft; (c) μ_s a width below floorWide for live s, s′ ≤ s live |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1)–(13) |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots; (b) onDouble, onMiddle; (c) airs and AirPage (1) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut among its Checks |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | (b) Rooted with clauses (1)–(10); (d) spans; (e) rebased sheets |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes | yes | rolling actions; (b)–(e): rolls on elements and subobjects, Galois connection, dim ρ_t(U) = dim U − dim(U ⊓ Ker_t), maps commute with rolls |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes | yes | Free(U, B, m); (a) dimensions, U ⊓ Im_t = ρ_t(U) for free U in free X, Ker_t = Im_(B−t); (d) the chord and the criteria |
| 2.9 | RestrictionSpacesOfStations §2.10 | yes | yes | (c) Free(U, B, m) and Free(U ⊓ ker f, B, k) give Free(fU, B, m − k) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, slotCap, loft, ledge, d; (b) 1 ≺ bar at v(basic), 1 ≺_v(basic) ledge, 1 ≺_ledge loft; (c) μ_s a width below floorWide for live s, s′ ≤ s live |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | mat, OK, ht, Pass, powMat, natMat, fare, load, logSize, step; (c) logSize(p^e) = fare(p, e) ≥ ht(powMat(p, e)); (d) fare(p, step(p, x)) ≈ x |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | modes, twist, canon, valid; load(0) = 0 |
| 2.9 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates, plain or not, with the 27 operations |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1)–(22): (1) Y free of length B, mass unit·res μ_s; (5)–(11) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Seat, unwind, Mounts; TrayPage (1)–(14) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1)–(13) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | Pages as the conjunction of the nine classes |
| 2.9 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | (a) drip, the criterion for mounts, mounts carry drips; (b) wraps of length B, (S ∩ U) ⊓ ker π = ρ_B(S ∩ U), drips free of length B |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut among its Checks |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val the order-preserving inclusion, x ≤ y iff val x ≤ₐ val y; (b) res additive and multiplicative on moderate elements, res 1 = 1, res x = 0 otherwise |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects (wire, num, den); (b) subobjects ordered at ⊤, modular lattice; (c) dim, D = 0 iff ≤, equal dimension gives equality; (d) hull |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | (a) descending wire arrows; (b) X × Y with fst, snd, pair, U × V and dim(U × V) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | (a) maps, equal if equal at ⊤; (b) images, preimages, Galois connection; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, μ = tℓ, ν, cells, μ_s(l, r), restriction s|(l, r); (b) μ/b ≤ ν ≤ μ/a; (c) additivity, μ_s(l, r) ≤ (t/a)(r − l); (d) restriction |
| 2.10 | RestrictionSpacesOfStations §3.11 | yes | yes | (a) projectors, U ⊓ range p ≤ p(U), the leak formula; (b)–(c) radial views on [a, b] with min, slices, P = 0 below a and id above b |
| 2.10 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live, wide, floorWide, slotCap, loft, ledge, d; (b) 1 ≺ bar at v(basic), 1 ≺_v(basic) ledge, 1 ≺_ledge loft; (c) μ_s a width below floorWide for live s, s′ ≤ s live |
| 2.10 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage (1)–(13): (2) the rank of joint evaluation; (7), (8); (10)–(12) rad |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1)–(22): (1) Y free of length B, mass unit·res μ_s; (5)–(11) |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.5 | yes | yes | (a) ev(s, x)∘vx(μ_s, x, 1) = id for μ_s ≲ x; (b) resX surjective; (c), (e) ranks from ColdPage (2); (d) dim X(s) = unit·res μ_s |
| 2.10 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict, mass, Sync (1)–(6); the zero cut among its Checks |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes | (b) telescoping on an interval, with the quadratic and the chunk form |

All 110 cited sections exist under the ids cited and state what the routes take from them; no route uses a supplier section that its Dependencies sentence lacks.

**Policy.** The pull request changes only the package's folder (README.md, Suggested.lean, metadata.toml, additions.json, sources.toml and the package report); `additions.json` is empty and no `gap:` or "must provide" occurs. No `set_option`, no `lemma`, no `sorry`, no pull-request number and no machine path in the README or the Lean file; every section has a *Needs:* line, a Locators line and a status.

**Fidelity to the filed text.** Compared clause by clause: the four opening paragraphs (Scope, Statuses, Owned elsewhere, Standing data) and §§1–10 of board issue 42331 with the Conventions, 1.1–1.5 and 2.6–2.10. Every filed clause is carried with its hypotheses and its status (T1 or T2 as filed). The first sentence of the filed §4(c) is carried as the citation of HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥, which is the same identity. Beyond the filed text: 1.1(c′), 1.2(a′), 1.5(a′), "for every mode m" in the Preliminaries of 2.9 and "for Slim x" in the stability clause of 2.8(f) (both are the library's signatures), the Checks, and the comparisons with Tau Ceti and InterpolationAtRetainedPlacesPartIV; all true as checked above. The filed *Needs* of §4 (RestrictionSpacesOfStations §10) and of §7 (§§4 and 6) name sections no step uses; the README lists what the routes use. R01 concerns a sentence the filed text has in the same words: it is a finding on the mathematics, not a departure.

Filed text: 14 sections compared; departures: none

Source independence: 11 passages compared by hand with 3 sources (6 manuscript passages at the locators above, 5 docstrings of OAI26lib), and every run of six words of the README and of Suggested.lean searched in the comments of the 25 cited library files and in the cited manuscript pages: none shared beyond one six-word run with a docstring of Balance.lean; largest share OAI26lib, 30 of 36 locators; contents compared with OAI26lib (a folder of at least 80 files, 23 of them cited, grouped here into ten sections) and with OAI26TSF §16.4 (2.8 and 2.9 against §16.4.3, 2.10 against §16.4.2, in the opposite order): independent

Research link: the two layers restate the subquotient calculus and the bindings of the formal library accompanying OpenAI's 2026 preprints on Tate–Shafarevich finiteness and on the Birch and Swinnerton-Dyer conjecture over ℚ, where they serve the slicing theorem (OAI26TSF Theorem 16.13) and the final restriction theorem (OAI26BSD Theorem 3.80); README Summary, and both passages as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the four headlines are carried by OAI26lib (openai/math at 25d68c0, unrefereed), every cited declaration found. Field: mathematics (number theory). The sources' author is OpenAI; it does not match the pull request's author.

## Not verifiable

- The scale comparisons of the T2 routes (2.6(c)–(d), 2.7, 2.8(d)–(e), 2.9, 2.10(d)), which the library closes by tactics: I read the signatures of all 25 files and the proofs of Sync.capacity, Sync.second_reading, Sync.small_heat and Sync.prefix_split, and ran no Lean.
- "1/Ej_30 is tiny at EjS_17" (route of 2.6(d), contract of HyperfiniteLengthCategoriesPartII §5.14): read only as the general gap between the Ej_i of §5.14(e).
- What Parts VI, VII and VIII and InternalWeakCurvesPartII will use: they have filed targets on the board and no design; C04 rests on one sentence of Part VII's filed text.
- InterpolationAtRetainedPlacesPartIV §5.22(c) and DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6, cited as comparisons only: I read the headings and the opening of §5.22, not the clauses.
- Whether the one-family reading of the Summary's cold balance (C01) is false: I built no plates on which it fails; the remark rests on the quantifier of 1.5(b), of the library and of the route.
- The five suppliers read in their board designs can still change before they reach main; the table is their state today.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are files of the repository openai/math at commit 25d68c0; the manifest records Apache-2.0, which I did not open. The README restates statements of 25 Lean files in its own words; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e74714c51d677e1b3b232b0cbe17eb18547b11ff", "job": "RT-RestrictionToSynchronizedIntervalsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
