<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47383#issuecomment-8109753348 -->
Review (claude) of b06ad47

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (the comparison paragraphs of 1.1, 2.8, 2.9 and 2.10 against OAI26TSF and OAI26BSD at their locators, and 10 statements with their routes against the library files), none shared beyond formulas and names; largest share OAI26lib, 10 of 15 locator lines; contents compared with OAI26lib's list of files: the ten sections group 25 files by subject, in an order the *Needs:* lines force (1.1 → 1.2 → 1.3 → 1.4; 2.6, 2.7 → 2.8 → 2.9 → 2.10; 2.9 needs 1.4), and this grouping is the one filed: independent.

**Research link:** the README's Summary places the roadmap under three 2026 OpenAI preprints' results (zeros of elliptic L-functions on Re s = 1, rank equals order of vanishing, finiteness of Tate–Shafarevich groups), reached through Parts VI–VIII; OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.80 are the manuscript counterparts of Layer 2 and of 1.1. Rests on the README and both manuscripts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean library (openai/math, files opened), unrefereed, which meets the tests of published and of personal mathematics and of importance and fit; field: mathematics (linear algebra of length categories serving number theory); no cited author matches a pull-request author.

**Summary.** The design is accepted: no finding. Every statement of the ten sections was recomputed or matched against the formal library it restates (all 25 library files opened, every declaration named in a Locators line found, the hypotheses of 40 theorems compared), every cited supplier section was opened where it stands, and the filed text is carried section by section with its statuses. There are three small corrections (supplier citations that the section-level dependency reading does not register, a hypothesis left implicit in the stability clause of 2.8(f), and a plan for the companion Lean file that states special cases in place of the headlines) and three format notes, none blocking.

There are no findings.

## C01 — The sections of five suppliers are cited without the section sign, so the section-level reading of the *Needs:* lines registers none of them, and nothing ties this roadmap after RestrictionToSynchronizedIntervalsPartIII

A scheduler that reads the *Needs:* lines sees 1.1–2.10 as needing only RestrictionSpacesOfStations and its Parts II and III: the 48 citations of HyperfiniteLengthCategories, its Parts II, III and VI and of RestrictionToSynchronizedIntervalsPartIII are invisible to it. I rewrote the 13 lines with the sign in a copy of the README (`HyperfiniteLengthCategoriesPartIII §3.11`): the section check then read all 48 citations (and reported each as a roadmap it does not know, because these five live on the board and not yet in the roadmap repository); in the form of the design it read none. The form is deliberate (Conventions, "Citations of suppliers", line 35) and the open README of RestrictionSpacesOfStations writes HyperfiniteLengthCategories the same way, so for the four roadmaps that are in the merge order nothing is lost in the order itself. RestrictionToSynchronizedIntervalsPartIII is different: it has no README anywhere (the board holds its filed text and triage only) and is not in the merge order, and 2.6(b), 2.10(a) and 2.10(b) rest on its §1.7(b). I checked that section's statement in the filed text of Part III (the section "§7(b) Telescoping on an interval" of its board package): it has exactly the quadratic and chunk forms, with the hypotheses the contract under "From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII" (line 528) records, so the mathematics is supplied; only the order is unrecorded.

The smallest change: write these citations with the sign on the *Needs:* lines and in the two Dependencies paragraphs, as RestrictionSpacesOfStationsPartII §§3.12 and 5.20 are written there, and drop the sentence of the Conventions that announces the unsigned form; and when this roadmap is inserted in the merge order, place it after RestrictionToSynchronizedIntervalsPartIII as well as after RestrictionSpacesOfStationsPartIII.

## C02 — The stability clause of 2.8(f) does not repeat that x is Slim, and its route and the library need it

In 2.8(f) (line 344) the first sentence is for "Slim x and SliceOK(p, a, b)", and the second reads "arc(p, x, a)(b)(bind(U, p, x)) ≤ bind(U, p, x) for a > 0 and every b". A reader can take the second sentence for every width x. The route (line 356) proves it from the two heat equalities, which hold for Slim x only, and the library's theorem carries the hypothesis (OAI26lib ER/Rebase/Balance.lean, Sync.arc, with the argument `hx : z.Slim x`). The Summary states it correctly ("a width 0 ≤ x ≤ ledge"). Write "and, for Slim x, a > 0 and every b, arc(p, x, a)(b)(bind(U, p, x)) ≤ bind(U, p, x)". The filed text (§8(f), board issue 42331) has the same ellipsis, so this makes the carried statement precise and departs from nothing.

## C03 — The plan for the companion Lean file states three special cases where the rule for that file asks for the headlines or nothing

The Conventions ("Formal statements", line 58) say rightly that the four headlines are not statable at the pins, and then plan to state "the case of finite-dimensional vector spaces of 1.1(c′) and of 2.8(a), and the real case of 2.10(a)". None of the three is a headline of the Summary; each is a stand-in on other carriers, which the companion file does not hold. Two of them would also ask an implementer for nothing: the vector-space form of 2.8(a) is Mathlib's `LinearMap.rank_add_le` (Mathlib/LinearAlgebra/Dimension/LinearMap.lean, opened at the pin) applied to the restrictions to U, as the comparison of 2.8 itself says (line 362); and the real form of 2.10(a) is a statement about a bare function ℝ × ℝ → ℝ (it holds by one telescoping sum over a partition into n pieces, f(a, b) ≥ −C(b − a)²/n).

The smallest change: let the paragraph say that the companion file names the four headlines in its docstring, with the carriers each lacks, and states nothing in their place. If the form of 1.1(c′) for a submodule of V × V′ is wanted as a statement of the library in its own right, it would be a target of 1.1 in the README (over a division ring, with the hypotheses Mathlib's rank–nullity uses), stated by the package like any other.

## N01 — The Checks of Layer 1 in vector spaces rest on HyperfiniteLengthCategoriesPartIII §3.23, which the Dependencies do not name

The finite-dimensional vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) are an algebraic length category, not a length category at a scale; that §§3.9–3.14 hold there is §3.23(a) of that roadmap. The Dependencies of Layer 1 (line 257) name 2.22 only. Add "and 3.23" there (for the Checks only).

## N02 — Three family citations in the Scope use the family's short numbering while every other citation uses the ids L.k

"RestrictionToSynchronizedIntervalsPartII §14(b)", "RestrictionToSynchronizedIntervalsPartVIII §§19–21" and "RestrictionToSynchronizedIntervals §17" (line 468) are the short references of the filed text; those parts have no README yet, so no id can be checked. A clause saying that these three are the family's short references would keep a reader from looking for a section 14 or 17.

## N03 — In the Locators of 1.2 the definition of "descends along" is placed in Send.lean; the library declares it in Frames.lean

The structure Sends (and the pair of inclusions the library calls DomLower) is declared in ER/Rebase/Frames.lean (OAI26lib lines 26 and 41); Send.lean holds its lemmas. "Sends (declared in Frames.lean) with id, zero, …" would be exact.

## Questions for the author

- 2.10, first Check (line 441). The example lives over ℝ(ε) with the bound (y − x)², while 2.10(a) has values in R = R_G and the bound C·res((y − x)²). Which scale G and residue field is the example meant to model? In the statement's own setting res((y − x)²) vanishes on tiny intervals; the example is true as stated in its own field, and I could not decide whether an external counterexample of the same kind exists with values in R_G. It affects no statement.

## Adversarial pass

Values computed by hand; k is any field, e₁, e₂, e₃ a basis.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) dim r(D) = dim(D ⊓ U) − dim(D ⊓ L) | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, r = {(ae₁ + be₂, b)}; D = ⟨e₁ + e₂⟩, ⟨e₂ + e₃⟩, ⟨e₁⟩, 0, k³ | r(D) = k, 0, 0, 0, k; formula 1 − 0, 0 − 0, 1 − 1, 0 − 0, 2 − 1 | holds | none |
| 1.1(c) leak form | same, D = ⟨e₂ + e₃⟩ | left 1 − 0 = 1; right (2 − 0) − (1 − 0) = 1 | holds | none |
| 1.1(c) join clause, and its Check | k², r = {(ae₁, a)}, D = ⟨e₂⟩, E = ⟨e₁ + e₂⟩ | r(D) = r(E) = 0, r(D ⊔ E) = k; U ⊓ (D ⊔ E) = U, (U ⊓ D) ⊔ (U ⊓ E) = 0 | hypothesis needed, Check true | none |
| 1.1(c′) every relation | r = k × k at D = ⊥, ⊤; r = diagonal at D = ⊤; r = 0 × k | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; 1 + 0 = 1 + 0; (range k, ker 0, dom 0, vert k) 1 + 0 = 0 + 1 | holds; the term dim vert r is needed | none |
| 1.1(c′) join for D ≤ dom r | modular law dom r ⊓ (D ⊔ E) = D ⊔ (dom r ⊓ E) | route recomputed: x = d + e, d ~ d′, e ~ x′ − d′ | holds without single-valuedness | none |
| Conventions, "(upper, lower)" | any relation | x ~ 0 gives x ∈ dom r, so ker r ≤ dom r; ⟨e₁, e₂⟩ ⊄ ⟨e₁⟩ | witness true | none |
| 1.2(a) f′(r(D)) ≤ s(f(D)) | k², r = s = {(ae₁, a)}, f(e₁) = f(e₂) = e₁, D = ⟨e₂⟩ | f′ = id; left 0, right k | strict; Check true | none |
| 1.2(a′) equality for D ≤ dom r, vert s = ⊥ | r = s = diagonal of k, f = f′ = id; same instance as above with D = ⟨e₁⟩ | D = D; k = k | holds | none |
| 1.2(b) kernel and rank (headline *Descent*) | r = id of k (k/0), s = k × 0 (k/k), f = id, f′ = 0; and r = s = k² → k, (a, b) ↦ b with f = (a, b) ↦ (0, b) | first: f(U) ⊓ K = k ≰ 0, ker f′ = k ≠ 0, rank 0 ≠ 1; second: f(U) ⊓ K = 0 ≤ f(L) = 0, ker f′ = 0 = r(ker f), rank 1 = 1 − 0 | hypothesis needed and sufficient | none |
| 1.2(b) bijectivity | f injective, dim L = dim K, dim U = dim V | f(L) = K, f(U) = V; ker f′ = r(⊥) = vert r = ⊥ | holds | none |
| 1.2(c) projectors | r : k² → k, (a, b) ↦ b; p(a, b) = (0, b), q(a, b) = (a, 0) | rank 1 = 1 − 0; rank 0 = 1 − 1 | holds | none |
| 1.2(c) projector preimage | route: f(x) = d + l | f(x − f(l)) = f(d) ∈ D and f(l) ∈ ker r | holds | none |
| 1.3(a) restriction | same r; S = ⟨e₁ + e₂⟩; S = ⟨e₁⟩ | S/0, dim 1 = dim r(S); S/S, dim 0 = dim r(S) | holds | none |
| 1.3(c) many targets | one index, r = id of k, f = id, f′ = 0, K = k | dim K = 1 ≠ 0 = dim L; f′ not injective | hypothesis needed | none |
| 1.3(d) sector projection | k³, lo = ⟨e₁⟩, hi = ⟨e₁, e₂⟩; T = ⟨e₁ + e₂⟩, ⟨e₂ + e₃⟩ | zone hi ⊓ zone lo = zone lo, zone hi ⊔ zone lo = zone hi (Anchor); dim down T = 1 − 0, 0 − 0 | agrees with HyperfiniteLengthCategoriesPartVI §4.14(a) | none |
| 1.4(b) free quotient | (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | first: X′ ≅ ℤ/p², lengths 2, 1, 0 = (2 − d)(2 − 1); second: X/L ≅ ℤ/p ⊕ ℤ/p², length 3, pX′ of length 1, so 2m = 3 and m = 1 | holds; freeness of L needed | none |
| 1.4(c) leak and crop forms | X = ℤ/p⁴, S = T = pX, π = ψ : S → S/p²S, A = 1, B = 2 | Im_2(X) = p²X ≤ S, ker π = p³X = Im_2(S); dim drip = 2; leak(pX, p³X) = 3 − 1; dim ρ_2(X) = 2 | holds | none |
| 1.5(a) join of reductions | lattices in ℚ² mod p^D, A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩ and B = ⟨(0, 1)⟩ | first: red A ⊓ red B of length 1 ≠ 0, join of length 2D − 1 < 2D; second: both sides of length 2D | hypothesis needed | none |
| 1.5(a′) | p not a label | red_p = 0 (RestrictionSpacesOfStations §5.17(a)); both sides ⊥ | holds | none |
| 1.5(b) cold balance (headline) | I empty; I a point at x = μ_s and x = 0; the three cases of the route | 0 = unit·min(res x, 0); unit·res μ_s = dim X(s); 0 = dim V(0); case Σ ≤ res x: y = val(Σ/res x)·x has res y = Σ, rank = unit·Σ; case res x < Σ: thinner slots t_i with Σ res μ_(t_i) = res x, rank = dim V(x) | holds | none |
| 2.6(a) shares | p = 3: (1, 3), (1, √3), (√3, 3), (1, 2) + (2, 3); band (1, 2) | 1, 1/2, 1/2, (log 2 + log(3/2))/log 3 = 1; t·log p·log 2/log p = t·log 2 | holds | none |
| 2.6(b) subadditivity on arcs | p = 3, slope 1/2, f = 0 for b ≤ 2a, 1 otherwise | f(1, 3) = 1 > 0 + 0; 1 > 1/2 | subadditivity needed; route: ay ≤ a(x + 1) ≤ 2ax for x ≥ 1 | none |
| 2.8(a) | f = id, g = −id on k; the two axis projections of k² | 0 ≤ 2; 2 = 1 + 1 | holds | none |
| 2.8(b) twin bound | X = T = ℤ/p², B = 2: (D = 0, f = 0, g = id, h = 1), (D = X, m = 1, f = g = 0) | 0 + 1 = 1 − 0; 0 + 0 = 1 − 1 | holds, attained | none |
| 2.8(c) | radial view on [a, a·num p] | arc(a)(a) = 0, arc(a)(a·num p) = id; heat = 0 and dim U′ | holds | none |
| 2.8(e) second claim | slope mass(U)(res x + 1 + h) ∈ R; left side subadditive as B > 0, h > 0 | first claim at val h: res(x + 1 + val h) = res x + 1 + h | follows from 2.6(b), residue form | none |
| 2.8(f) exact balance (headline) | sum of (e) at x on (a, b) and at 0 on (b, a·num p), σ = res share | mass(res x + 1 + h)σ + mass(1 + h)(1 − σ) = mass·res x·σ + mass(1 + h); minus mass gives heat/B ≤ mass·res x·σ + h·mass; lower bound B·mass·res x − B·mass·res x(1 − σ); ends: b = a gives 0, b = a·num p gives B·mass·res x | holds for Slim x | C02 |
| 2.9(b), (c) slot bindings (headline) | chord in a bar of length 2B; full cut; zero cut | dim ρ_B(J) ≥ B·mass·res μ_s gives dim J ≥ 2B·mass·res μ_s; kernel of dimension 2B·mass(res x − res μ_s); full cut: mass unit·res μ_s = TrayPage (1); zero cut: ⊥ | holds | none |
| 2.10(a) tight intervals | real case; C < 0; x = a in the telescoping | f(a, b) ≥ −C(b − a)²/n for every n; u(a, a) = 0 | holds | none |
| 2.10(b) tightening | f(c) = δ·res ν_c; s = (1, 2, t = 1), c = (1.2, 1.5) | ν − μ/c.b = 0.1667 − 0.1488 = 0.0179 ≤ (t/a³)(c.b − c.a)² = 0.09 | holds, attained | none |
| 2.10(c) reeds | split cell (s, l, t) | ker r_l = ker P_s(l.b), ker r_t = ker(id − P_s(l.b)), meet 0; dim(u_l × u_t) = κ·res(μ_l + μ_t) = dim u_s | holds | none |
| 2.10(d) | t ≤ s with t.t < s.t | μ_s(t.a, t.b) = s.t·log(t.b/t.a) > μ_t | carving needed | none |
| Junk values | desc with P false; s|(l, r) off a cell; res of a non-moderate x | 0; s; 0 | as stated in Conventions | none |

## Verified sound

- **Principles.** Two layers, each named by its mathematics; no route-specific shortcut; nothing re-planned (the relation calculus, the bindings and the reeds have no other owner on main or at the open heads: no match for "partial surjection", "presents … as the subquotient", "slot binding", bind₂ or knot₂); no algorithm; no copied passage; no Lean file at this stage.
- **Sources, sampled sections 1.1–2.10.** OAI26lib: all 25 files named in the Locators lines opened at commit 25d68c0 (Frames.lean in the worker's cache, the 24 others fetched again); none contains `sorry` or an axiom; all 254 declaration names of the ten Locators lines are declared there. Hypotheses and conclusions compared with the README for 40 of them, among them Frames.of_match, down_iff, dim_down, dim (OAI26lib lines 103–165); Sends.image_down, range, surj, dim_range, range_down, preimage, pre_projector, projector_dim, bij, auto; Frames.pi_inj; Ported.drip_down; Frames.roll_down, free, drip_ker, drip_frames; Ported.wrap; dim_image_leak, Mounts.dim_drip, dim_crop; red_join, red_hem; Plates.cold_balance; slide, spiral_res, recenter; twin_bound, heat_compl, Sync.capacity, small_heat, twin_heat, heat_bound, heat_eq, arc; free_knot₂, free_knot, kernel_eye, ey_arc, ey_eq, res₂, resY, drip_pour; prefix_split; tight_interval, tighten, Reed with split, Sync.cold, hot, res_canon; cut_split, cut, ev_eq. One hypothesis left implicit (C02), one locator nuance (N03), no other difference.
- **Manuscripts.** OAI26TSF Theorem 16.13 on printed p. 443 (line 22096); §16.4 and §16.4.2 on p. 451 (lines 22502, 22523); §16.4.3 on pp. 452–453 (lines 22567–22600); Theorem 18.10(3) on p. 490 (lines 24504, 24522). OAI26BSD Theorem 3.80 on p. 102 (line 5046); §3.7.5 and the restriction of a predicate to an interval on p. 103 (lines 5068, 5093). Each supports the comparison made of it; none is an input of a route.
- **Library names at the pins.** Mathlib `le_of_forall_pos_le_add` (the additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean, with the hypotheses the contract lists), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean), `Submodule.toLinearPMap` (Mathlib/LinearAlgebra/LinearPMap.lean), `LinearMap.rank_add_le` (Mathlib/LinearAlgebra/Dimension/LinearMap.lean); Tau Ceti `TauCeti.SubquotientPresentation` and `TauCeti.SubquotientPresentation.mapInduced` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean). All exist.
- **Supplier sections resolved.** HyperfiniteLengthCategories §§2.5, 4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14; HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 2.22, 3.9–3.14, 4.15, 4.17; HyperfiniteLengthCategoriesPartVI §4.14 (accepted designs on the board, in the merge order). RestrictionSpacesOfStations §§1.5, 1.6, 2.8, 2.9, 2.10, 3.11, 5.17, 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.5, 1.6, 2.7, 3.8, 3.9, 3.11, 3.12, 3.14, 3.16, 5.19, 5.20; RestrictionSpacesOfStationsPartIII §§1.5, 2.10, 2.12 (open pull requests, at their heads). Each exists under the id cited and states what is used; the numbered page clauses the routes cite were read one by one: SectionPage (2), (6)–(9); ColdPage (2), (7), (8), (10)–(12); HotPage (1), (5), (7)–(11); TrayPage (1)–(6), (9)–(11), (13), (14); DigitPage (1)–(6), (9)–(12); AirPage (1); Sync (1)–(6); Rooted (2)–(7). Compared roadmaps: SpectralSequencesAndConvergence §1.1, YoungIntegrationAndRoughPaths §2.1, SubadditiveAndMultiplicativeErgodicTheorems §1.1 (main); InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c), DimensionModulesAndDefinableSubspaces §§3.4, 4.1, 4.6 (open heads). RestrictionToSynchronizedIntervalsPartIII §1.7(b): see C01 and "Not verifiable".
- **Supplier order.** No upward citation and no cycle; no gap is declared and none is needed (`plan.json` has an empty `gaps` list; 49 targets, every prerequisite a target or a roadmap section). Output of the dependency check:

  ```
  candidate: RestrictionToSynchronizedIntervalsPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
  depcheck: 169 roadmaps, 957 edges, 0 problem(s)
  ```

  Output of the section check:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
  sections: 0 finding(s) against 07afe15c7576 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  The second output is clean partly because of the form C01 describes.
- **Completeness.** Every section has its statement, route, *Needs:* line, Locators and status; every layer its Examples and Dependencies; the Checks were all recomputed (table above) and each can fail for a named wrong variant. No machine path, no pull-request number, no process narrative in the README.
- **Headlines and downstream use.** Headlines of the Summary: descent (1.1(c), 1.2(b)), cold balance (1.5(b)), exact balance (2.8(f)), slot bindings (2.9(c), 2.10(d)); each is stated in its section with the same hypotheses. No Lean file exists at this stage (this lane does not elaborate); see C03 for its plan.
  - Downstream use: exact balance 2.8(f), as RestrictionToSynchronizedIntervalsPartVI and PartVII are to use it, 9 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); Sync(z, U) and mass(U) → RestrictionSpacesOfStationsPartIII §2.10; p ∈ M → RestrictionSpacesOfStationsPartII §1.4; Slim x → 2.6(c); SliceOK and share → 2.6; arc(p, x, a)(b) → RestrictionSpacesOfStationsPartII §§2.7 and 3.14; bind(U, p, x) → 2.7 Definition; B = res(bar) → RestrictionSpacesOfStationsPartII §1.4; res → HyperfiniteLengthCategoriesPartII §2.6.
  - Downstream use: descent dimension 1.1(c), as PartVII is to use it for sector projections, 5 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; relation with dom, ker, vert, range and images → its §3.11; "presents U/L" → 1.1; dim → its §3.9(c); the sector projection → 1.3(d) with HyperfiniteLengthCategoriesPartVI §4.14.
  - Downstream use: tight intervals 2.10(a), as PartVI is to use it for F(x, y) = f(y) − f(x) − d·res(c(y) − c(x)), 5 clauses: a < b moderate at G → HyperfiniteLengthCategoriesPartII §1.2; f(a, ·) legal → HyperfiniteLengthCategories §4.11; superadditivity from a and the quadratic lower bound → hypotheses of 2.10(a); C ∈ R and res → HyperfiniteLengthCategoriesPartII §2.6; the telescoping rule → RestrictionToSynchronizedIntervalsPartIII §1.7(b).
- **Duplication.** Mathlib's module forms and Tau Ceti's `TauCeti.SubquotientPresentation` are cited as comparisons and not restated: the length categories of HyperfiniteLengthCategoriesPartIII are neither module nor abelian categories (its Conventions, "Terminology"), so the statements here are not instances of them. InterpolationAtRetainedPlacesPartIV §0.27 states a different object (the bijection Y/(Y ⊓ T) → (Y ⊔ T)/T for two zones) and its §5.22(c) the rank for its own runs under its own hypothesis.

Overlap check: read RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI and InterpolationAtRetainedPlacesPartIV (the lists of roadmaps on main and of roadmaps close in results and headings are empty); nothing shared: synchronised cuts, rooted plates, pages, drips, mounts and wraps are owned by the RestrictionSpacesOfStations parts and cited here, and the bindings, the heat and the relation calculus occur in none of them.

Source independence: 15 passages compared with 3 sources (the comparison paragraphs of 1.1, 2.8, 2.9 and 2.10 against OAI26TSF and OAI26BSD at their locators, and 10 statements with their routes against the library files), none shared beyond formulas and names; largest share OAI26lib, 10 of 15 locator lines; contents compared with OAI26lib's list of files: the ten sections group 25 files by subject, in an order the *Needs:* lines force (1.1 → 1.2 → 1.3 → 1.4; 2.6, 2.7 → 2.8 → 2.9 → 2.10; 2.9 needs 1.4), and this grouping is the one filed: independent.

Research link: the README's Summary places the roadmap under three 2026 OpenAI preprints' results (zeros of elliptic L-functions on Re s = 1, rank equals order of vanishing, finiteness of Tate–Shafarevich groups), reached through Parts VI–VIII; OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.80 are the manuscript counterparts of Layer 2 and of 1.1. Rests on the README and both manuscripts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean library (openai/math, files opened), unrefereed, which meets the tests of published and of personal mathematics and of importance and fit; field: mathematics (linear algebra of length categories serving number theory); no cited author matches a pull-request author.

Filed text: 14 sections compared (Scope, Statuses, Owned elsewhere, Standing data, §§1–10 of board issue 42331); departures: none. The statements are carried with every hypothesis and with the filed statuses (§§1–5 T1; §6 (a), (b) T1, (c), (d) T2; §7 T2; §8 (a)–(c), (f) T1, (d), (e) T2; §9 T2; §10 carving, (a)–(c) T1, (d) T2); 1.1(c′), 1.2(a′) and 1.5(a′) stand beside the filed clauses and replace none. The *Needs:* lines differ from the filed ones in items that no step uses (§7 on §§4 and 6; §4 on RestrictionSpacesOfStations §10), which changes no statement. The sentence of the filed Scope on the inputs of Part VI (Part III §2 and PressureLawsAndTaggedPacketsPartIII §6(c)) describes another part; no statement of this part uses either, and the README rightly cites neither.

## Not verifiable

- RestrictionToSynchronizedIntervalsPartIII §1.7(b) as a roadmap section: that roadmap has no README on main, at an open head or on the board. Its statement was read in the filed text of Part III on the board, where it agrees with the contract recorded here (C01).
- InternalWeakCurvesPartII, RestrictionToSynchronizedIntervalsPartVI, PartVII and PartVIII exist on the board as filed texts with triages only; what the README says they are to use was compared with their filed texts (Part VI cites §§1, 4(c), 6(a), 6(c), 10(a)–(d); Part VII cites §§1–4, 6(c)–(d) and 2(a)–(b) among others), not with a README.
- The T2 routes of 2.6(c)–(d), 2.7, 2.8(d)–(e), 2.9 and 2.10(d) name the library's steps; the comparisons of scales that the library closes by tactics were not redone. The statements were compared with the library's signatures.
- Nothing was elaborated: this lane does not elaborate, and the design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b06ad478731dd6406e2d713e1e025bc03ffe7fef", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
