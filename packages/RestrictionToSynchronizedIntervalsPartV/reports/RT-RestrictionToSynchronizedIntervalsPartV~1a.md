<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47453#issuecomment-8111704493 -->
Red team round 1 pass a (claude) of e74714c

Verdict: accepted

**Source independence:** 6 passages compared with 3 sources (OAI26TSF, OAI26BSD, OAI26lib), none shared beyond five consecutive words; largest share OAI26lib, 10 of 15 section locators (25 files, every section); contents compared with OAI26lib (a set of files, no table of contents) and with OAI26TSF §§16.4.2, 16.4.3 and Theorem 18.10: independent, the manuscript's order is not the README's (2.10 ↔ §16.4.2, 2.8 and 2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10).

**Research link:** The two calculi are steps of the formal proofs accompanying OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* and *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; this rests on the README's Summary and on OAI26lib (the Rebase files), which I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the four headlines, each found in openai/math at commit 25d68c0 (Frames.dim_down, Sends.ker; Plates.cold_balance; Sync.heat_eq, Sync.arc; free_knot₂, free_knot, Sync.cold, Sync.hot). Field: mathematics (linear algebra with lengths over a nonstandard base). No refereed source.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every statement of the README was instantiated or recomputed, every supplier section it cites was opened, the 25 cited files of the formal library were opened and every declaration name the README gives was found in its file, and the filed text was compared section by section with no departure.

Source independence: 6 passages compared with 3 sources (OAI26TSF, OAI26BSD, OAI26lib), none shared beyond five consecutive words; largest share OAI26lib, 10 of 15 section locators (25 files, every section); contents compared with OAI26lib (a set of files, no table of contents) and with OAI26TSF §§16.4.2, 16.4.3 and Theorem 18.10: independent, the manuscript's order is not the README's (2.10 ↔ §16.4.2, 2.8 and 2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10).

Research link: The two calculi are steps of the formal proofs accompanying OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* and *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; this rests on the README's Summary and on OAI26lib (the Rebase files), which I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the four headlines, each found in openai/math at commit 25d68c0 (Frames.dim_down, Sends.ker; Plates.cold_balance; Sync.heat_eq, Sync.arc; free_knot₂, free_knot, Sync.cold, Sync.hot). Field: mathematics (linear algebra with lengths over a nonstandard base). No refereed source.

## C01 — The residue form of 2.6(b) does not repeat the subadditivity hypothesis, and read on its own it is false

In 2.6(b) (line 276) the first form opens with "Suppose" and two hypotheses, subadditivity on arcs and the bound on short arcs, and closes with "Then". The sentence that follows, "*Residue form:* if num p is moderate at G, slope ∈ R and f(a, b) ≤ slope·res share(p, a, b) on the arcs with b ≤ 2a, then … on every arc", names its own hypotheses and subadditivity is not among them. A reader who takes it as it stands has a false statement: the third Check of the same section (line 299) is the counterexample, p = 3, slope = 1/2, f = 0 on arcs with b ≤ 2a and 1 otherwise, where f(1, 3) = 1 > 1/2 = slope·res share(3, 1, 3). The library's statement carries the hypothesis (OAI26lib ER/Rebase/Spiral.lean, spiral_res, argument subadd), and 2.8(e) uses the residue form with it ("subadditive by (c)").

The smallest change: "*Residue form:* if num p is moderate at G, slope ∈ R, f is subadditive on arcs as above and f(a, b) ≤ slope·res share(p, a, b) on the arcs with b ≤ 2a, then …". Tested on the Check's f: it is not subadditive at (1, 2, 3), so the repaired sentence no longer applies to it.

## C02 — The comparison of 1.2 gives SpectralSequencesAndConvergence §1.1 an induced map and a pair of inclusions that section does not state, and names the wrong clause of (b)

In the Comparison of 1.2 (line 138), "desc is the map of subquotient presentations of SpectralSequencesAndConvergence §1.1 (…`mapInduced`…), and the first clause of (b) is that section's pair of inclusions". Section 1.1 of that roadmap on main defines presentations and the order isomorphism onto the interval; the map induced on presentations is in its §1.2 (the item "Naturality"), and the pair of inclusions is the pair of hypotheses hZ and hB of the Tau Ceti declaration `TauCeti.SubquotientPresentation.mapInduced` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean), which exists at the pin with `mapInduced_unique` and `mapInduced_comp`. On this side, the first clause of (b) is the equality f′(r(D)) = s(f(D)) for D ≤ U; the inclusions f(U) ≤ V and f(L) ≤ K come after "Let also s present V/K", and are the hypotheses of (d).

A reader following the pointer finds neither statement there. The smallest change: "…desc is the induced map of Tau Ceti `TauCeti.SubquotientPresentation.mapInduced` (with its uniqueness and composites; SpectralSequencesAndConvergence §1.2 uses it for the pages), and the inclusions f(U) ≤ V and f(L) ≤ K of (b) and (d) are its two hypotheses." No stated result changes: the paragraph is a comparison.

## N01 — "The family's filed texts" in the Conventions and in Scope is a process word

Lines 35 and 473 speak of "the family's filed texts" and "the short references of the family's filed texts". A reader of the roadmap repository has no filed text; "the short numbers by which the other Parts cite these sections" says the same without the process word.

## N02 — Five suppliers are named on the *Needs:* lines without section ids

The *Needs:* lines of all ten sections name HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII without ids and send the reader to the Dependencies paragraph (the Conventions say so, line 48). The Dependencies paragraphs carry every id with its sign, and I checked each (table below), so nothing is lost today; once those five roadmaps have a README the section check can read, the ids would stand on the *Needs:* lines in the signed form (`HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11`).

## Verified sound

Counts: declarations read 0 (`Suggested.lean` read whole, 40 lines; it declares nothing); targets read 45 clauses in 10 sections, with 4 convention witnesses; locators verified 6 in the manuscripts and 25 library files (every declaration name the README lists, about 250, found in the file it is listed under; no `sorry` and no `axiom` in those files); Checks tested 32 of 32; sibling citations checked 110 section citations of 8 suppliers and 9 comparison citations.

Filed text: 10 sections compared (with the Scope, Statuses, Standing data and Owned-elsewhere paragraphs of board issue 42331); departures: none.

- **Filed text, section by section.** §§1–10 of the filed text of board issue 42331 are 1.1–2.10; every clause, hypothesis and status (T1, T2, "proved in the collection's Lean development") is carried. What the README states more precisely than the filed text, each checked true: "e ∈ ℕˢ" in 2.7(b); "every mode m" for the wrap pour in the Preliminaries of 2.9 (OAI26lib ER/Rebase/Knot.lean, wrap_pour, takes any m; TrayPage clauses (3)–(6) hold for every mode, RestrictionSpacesOfStationsPartII §3.12); Slim x on the stability clause of 2.8(f) (OAI26lib ER/Rebase/Balance.lean, Sync.arc, has it). The *Needs* of filed §7 named §§4 and 6 and that of filed §4 named RestrictionSpacesOfStations §10; no step of the routes of 2.7 or 1.4 uses them and the README leaves them out: a needs line, not a statement. The clauses 1.1(c′), 1.2(a′), 1.5(a′) stand beside the filed clauses, which are kept.
- **Headline theorems and `Suggested.lean`.** The four headlines (descent 1.1(c), 1.2(b); cold balance 1.5(b); exact balance 2.8(f); slot bindings 2.9(c), 2.10(d)) need length categories at a scale, rolling actions, plates and synchronized cuts. I searched the pinned Tau Ceti for length categories, hyperfinite objects, rolling actions and free bars: none (the one file matching "hyperfinite" is about trace functionals). None is statable; the module docstring names each with the carriers it lacks, and the file states nothing in their place. No padding, no `set_option`, no `lemma`, no sorry'd data.
- **Library names in the README.** `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean), `Submodule.toLinearPMap` (Mathlib/LinearAlgebra/LinearPMap.lean), `LinearMap.rank_add_le` (Mathlib/LinearAlgebra/Dimension/LinearMap.lean), `le_of_forall_pos_le_add` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean, the additive form of `le_of_forall_one_lt_le_mul`, with the hypotheses the contract lists: linear order, dense, monoid, ExistsAddOfLE, addition reflecting <), `TauCeti.SubquotientPresentation` and `.mapInduced`: all exist at the pins.
- **Statements against the library's signatures.** Opened and compared with the README: twin_bound (2.8(b): 0 < h ≤ B, D ≤ T, Free(D, B, m), ρ_B(T) = ⊥, D ≤ ker f, g(D) ≤ Ker_(B−h), same conclusion); Sync.capacity and Sync.second_reading (2.8(d)); Sync.twin_heat, heat_bound, heat_eq, arc (2.8(e), (f), with Slim x and Rooted z); Plates.cold_balance (1.5(b): the four hypotheses and the conclusion with min); tight_interval and tighten (2.10(a), (b)); Reed with its six fields and Reed.split (2.10(c)); red_join, red_hem (1.5(a)); Frames.free, drip_frames (1.4(b)); dim_crop (1.4(c)); recenter (2.6(c)); spiral_res (2.6(b), see C01).
- **Manuscript locators.** OAI26TSF Theorem 16.13 on p. 443 (line 22096); §16.4 and §16.4.2 on p. 451 (lines 22502, 22523); §16.4.3 from p. 452 to p. 453 (line 22567); Theorem 18.10 on p. 490 with clause (3) (lines 24504, 24522). OAI26BSD Theorem 3.80 on p. 102 (line 5046); §3.7.5 and the restriction of a predicate to U/D′ on p. 103 (lines 5068, 5093). Each supports the comparison the README makes of it.
- **Ownership.** No roadmap on main, open head or board package states the calculus of relations presenting a subquotient in a length category, the bindings, heat, slot bindings or reeds. InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c) exist and state what the comparisons say (the bijection Y/(Y ⊓ T) → (Y ⊔ T)/T; the rank unit·min(res x, Σ res μ)); they are compared, not consumed. InternalWeakCurvesPartII's filed text defines its portals as spans i : src → X, j : src → X′ with "sees" and "send", which are matching and descent for the relation (i × j)(⊤), as the README says.
- **Merge order.** Every supplier (the eight named) is earlier in the order than this roadmap; the later roadmaps named (Parts II, VI–VIII, InterpolationAtRetainedPlacesPartIV, InternalWeakCurvesPartII) appear only as consumers or comparisons. Output of the dependency check: `depcheck: 169 roadmaps, 958 edges, 0 problem(s)`. Output of the section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII` and `sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Supplier additions.** `additions.json` is `{"additions": []}`; the plan declares no gap; no `gap:` token and no "must provide" line in the README.
- **Policy.** The pull request changes only the package folder (README, Suggested.lean, additions.json, metadata.toml, sources.toml and the package report). No machine path, no pull-request number, no line number of a source in the README or the Lean file.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Convention: (upper, lower) | X = K³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, r = {(ae₁ + be₂, b)} | vert r = 0, range r = K, ker r = L, dom r = U; dim X′ = 1 = 2 − 1 | holds; ker r ≤ dom r excludes the exchanged reading | none |
| 1.1(c) dimension and leak forms | D = ⟨e₁ + e₂⟩; D = ⟨e₂ + e₃⟩; D = ⊤; D = ⊥ | 1 − 0 = 1 and r(D) = K; 0 − 0 = 0; 2 − 1 = 1; 0; leak form 1 − 0 = (2 − 0) − (1 − 0) | holds; the wrong formula dim D − dim(D ⊓ L) gives 1 at the second D | none |
| 1.1(c) join clause | X = k², r = {(ae₁, a)}, D = ⟨e₂⟩, E = ⟨e₁ + e₂⟩ | r(D) = r(E) = 0, r(D ⊔ E) = k; U ⊓ (D ⊔ E) = U, (U ⊓ D) ⊔ (U ⊓ E) = 0 | hypothesis needed, as the Check says | none |
| 1.1(c′) | r = k × k: D = ⊥ and D = ⊤; r single-valued (reduces to (c)); join with D ≤ dom r by the modular law | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; t = r ⊓ (D × ⊤) has vert t = vert r, dom t = D ⊓ dom r, ker t = D ⊓ ker r | holds | none |
| 1.2(a), (a′) | the image inclusion at X = Y = k², r = s = {(ae₁, a)}, f(e₁) = f(e₂) = e₁, D = ⟨e₂⟩; equality of (a′) reproved from vert s = ⊥ and D ≤ dom r | f′ = id; f′(r(D)) = 0, s(f(D)) = k | inclusion strict off U; equality proof complete | none |
| 1.2(b) kernel and rank | r = id of k (k/0), s = k × 0 (0 as k/k), f = id | f(U) ⊓ K = k ⊄ f(L) = 0; ker f′ = k, r(ker f) = 0; rank f′ = 0 against 1 − 0 | hypothesis needed, as the Check says; with it the rank is dim(f(U) ⊓ V) − dim(f(U) ⊓ K) = dim f(U) − dim f(L) | none |
| 1.2(c) projectors | r: k² → k, (a, b) ↦ b; p(a, b) = (0, b), q(a, b) = (a, 0) | p descends to id, rank 1 = 1 − 0; q descends to 0, rank 0 = 1 − 1; f(U) ⊓ L ≤ range f ⊓ L ≤ f(L) | holds | none |
| 1.2(d) desc | P false with f respecting | 0 | junk value as stated | none |
| 1.3(a) restriction, push-forward | S = ⟨e₁ + e₂⟩ and S = ⟨e₁⟩ under (a, b) ↦ b; push-forward kernel traced through r(ker f) = ker f′ | S/0 of dimension 1 = dim r(S); S/S of dimension 0; y ~ 0 gives y ∈ f(L) | holds | none |
| 1.3(c) | I a point, r = id of k, f = id, f′ = 0, K = k | both sides of the "iff" always true, f injective, dim K = 1 ≠ 0 = dim L, f′ not injective | hypothesis dim ΠK = dim L needed | none |
| 1.3(d) sector | k³, lo = ⟨e₁⟩, hi = ⟨e₁, e₂⟩; anchor conditions for stitch(hi) | zone lo = zone hi ⊓ zone lo, zone hi = zone hi ⊔ zone lo; dim obj = 1; dim down(T) = 1 and 0 | agrees with HyperfiniteLengthCategoriesPartVI §4.14(a) and with 1.1 | none |
| 1.4(b) freeness | X = (ℤ/p²)², U = X, L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | X′ = ℤ/p², dim ρ_d = 2 − d, mass 2 − 1; second: X/L of length 3 with Im_1 of length 1, 3/2 ≠ 1 | holds; freeness of L needed | none |
| 1.4(c) leak and crop forms | X = ℤ/p⁴, S = T = pX, π = ψ : S → S/p²S, f = g = id, U = X, A = 1, B = 2 | wrap: Im_2(X) = p²X ≤ S, ker π = p³X = Im_2(S); dim g(drip) = 2; leak(pX, p³X) = 3 − 1 = 2; dim ρ_2(X) = 2; Ker_(B−A) = Im_(2B−(B−A)) = Im_(A+B) | holds | none |
| 1.5(a), (a′) | A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩ and B = ⟨(0, 1)⟩ in ℚ² modulo p^D; p not a label | red(A) ⊓ red(B) of length 1 against red(A ⊓ B) = 0; join lengths 2D − 1 against 2D; second B: both (ℤ/p^D)²; off the labels both sides ⊥, and in the second statement e = ⊥ and u ⊓ t = ⊥ | hypothesis needed; (a′) holds | none |
| 1.5(b) | I empty; I a point at x = μ_s and x = 0; the three cases res x = 0, Σ ≤ res x, res x < Σ recomputed (y = val(Σ/res x)·x with res y = Σ; thinned slots with Σ res μ = res x, live since thickness only decreases) | 0 = unit·min(res x, 0); unit·res μ_s = dim X(s); 0 = dim V(0) | holds; max in place of min fails at I empty, x = 1, unit > 0 | none |
| 2.6(a) shares | p = 3: (1, 3), (1, √3), (√3, 3), (1, 2), (2, 3); slot with band (1, 2) | 1, 1/2, 1/2 = 1 − 1/2, (log 2 + log(3/2))/log 3 = 1; t·log 2 for every p | holds | none |
| 2.6(b) | p = 3, slope 1/2, f = 0 on short arcs and 1 otherwise; route: for y − x ≤ 1 and x ≥ 1, ay ≤ 2ax | f(1, 3) = 1 > 0 = f(1, 2) + f(2, 3); bound 1/2 < 1 | subadditivity needed; first form holds; residue form: C01 | C01 |
| 2.7(a), (b) | U = ⊥; U = U_max; x + y ≈ w | ⊥ with mass 0; restrict = ⊤, mass = unit, bind₂ = V₂(x, p) free of bar 2B and mass unit·res x; B·mass·res w = B·mass·res x + B·mass·res y | agrees with RestrictionSpacesOfStationsPartII §1.4(c) and rank–nullity | none |
| 2.8(a) | f = id, g = −id on k; the two coordinate projectors of k² | 0 ≤ 2 strict; 2 = 1 + 1 | holds; no reverse inequality | none |
| 2.8(b) twin bound | X = T = ℤ/p², B = 2, h = 1: (D = 0, f = 0, g = id); (D = X, f = g = 0); proof recomputed (chord, h·m, rank–nullity) | 0 + 1 = 1 − 0; 0 + 0 = 1 − 1 | attained; holds | none |
| 2.8(f) exact balance | b = a; b = a·num p; U_max; the limit h → 0 recomputed: heat/B + mass ≤ mass(res x + 1 + h)σ + mass(1 + h)(1 − σ) | 0; B·mass·res x; B·unit·res x·res share, the mass of DigitPage (6); heat/B ≤ mass·res x·σ + h·mass; reverse from the complementary arc | holds; B ≥ 1 > h from 1 < bar | none |
| 2.9(a)–(c) | U_max; ⊥; x = s.t·log p is Slim (s.t ≤ slotCap, log p moderate at u, 1 ≺_v(basic) ledge) | knot₂ = Y₂(s, p), mass unit·res μ_s as TrayPage (1); ⊥; B·mass·res μ_s ≤ B·unit·res μ_s = dim Y | holds; 2.8(f) applies at that width | none |
| 2.10(a) | G > ⊥, ε = res(1/v(G)), φ = 0 on infinitesimals and ε elsewhere, f(x, y) = φ(x) − φ(y), C = 1 | additive; −f ≤ res((y − x)²) since 4^(−n) > ε; f(0, 1) = −ε < 0; the predicate on ℕˢ fails overspill | legality needed, as the Check says | none |
| 2.10(b) | f(c) = δ·res ν_c; bound ν_c − μ_c/c.b ≤ μ_c(c.b − c.a)/(c.a·c.b) ≤ (s.t/s.a³)(c.b − c.a)² recomputed with ν = t(1/a − 1/b) | equality | holds | none |
| 2.10(c), (d) | kernels at a split: slice(P_s, s.a, l.b) = P_s(l.b), slice(P_s, t.a, s.b) = id − P_s(t.a); t ≤ s with t.t < s.t | common kernel 0; μ_s(t.a, t.b) > μ_t, rank condition fails | holds; carving is needed | none |
| Mathlib step of 2.8(f) | a ≤ b′ + h·m for 0 < h < 1, m ≥ 0, h = min(1/2, ε/(m + 1)) | h·m ≤ ε | `le_of_forall_pos_le_add` applies | none |

### Supplier citations

RestrictionSpacesOfStations and its Parts II and III were read at their open heads; HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII in their accepted designs on the board (`packages/<Name>/design/README.md`), the only text they have. The rows follow the Dependencies paragraphs, which carry the ids the *Needs:* lines of these five leave out (N02).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted board design | yes | (a) descending arrows, (b) products |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, accepted board design | yes | (a) memberships, (b) the two dimension identities, (d) graphs |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes, accepted board design | yes | closure rules, definition by cases |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, accepted board design | yes | (a) memberships, (b) the two dimension identities, (d) graphs |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted board design | yes | (a) |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes, open head of the roadmap | yes | (a) leak formula, (b), (c) |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted board design | yes | small types |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted board design | yes | (a) descending arrows, (b) products |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, accepted board design | yes | (a) memberships, (b) the two dimension identities, (d) graphs |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted board design | yes | (a) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, accepted board design | yes | (a) inclusions, quotients; (b) leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | yes | (c), (d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes, accepted board design | yes | (a): up(down U), dim obj, dim down |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, accepted board design | yes | (a) inclusions, quotients; (b) leakage |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open head of the roadmap | yes | (a)–(e) |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open head of the roadmap | yes | (a), (d) chord |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head of the roadmap | yes | Seat, unwind, Mounts; clauses (1)–(6), (9)–(11), (13), (14) |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head of the roadmap | yes | (a), (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | (a) val, order; (b) res on moderate elements |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted board design | yes | small types |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (b) residue sums |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, accepted board design | yes | (b) equality by dimension, (d) modular law |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted board design | yes | (a) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | yes | (c), (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted board design | yes | (d) |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes, open head of the roadmap | yes | (a)–(d) |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes, open head of the roadmap | yes | (a): red_p = 0 off the labels |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes, open head of the roadmap | yes | (a) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | (b), (c) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head of the roadmap | yes | (b), (c) |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head of the roadmap | yes | the maps of a printing |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes, accepted board design | yes | transfer of standard statements |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted board design | yes | ≤ₐ, =ₐ |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted board design | yes | (d): tiny at G gives tiny at G′ ≤ G |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | (a) val, order; (b) res on moderate elements |
| 2.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted board design | yes | (e): 1 ≺_(Ej_i) Ej_j for i < j, which gives 1/Ej_30 tiny at EjS_17 |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes, open head of the roadmap | yes | (b) |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes, open head of the roadmap | yes | (a)–(d) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | (b), (c) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head of the roadmap | yes | Pass, powMat, fare, step |
| 2.6 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head of the roadmap | yes | modes, validity, load |
| 2.6 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head of the roadmap | yes | Seat, unwind, Mounts; clauses (1)–(6), (9)–(11), (13), (14) |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head of the roadmap | yes | (a) plus slots, (b), (c) AirPage (1) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head of the roadmap | yes | (b)(2)–(7), (d), (e) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, accepted board design | yes | (b), quadratic and chunk forms, hypotheses as the README restates them |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | (a) val, order; (b) res on moderate elements |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted board design | yes | (a) |
| 2.7 | RestrictionSpacesOfStations §5.17 | yes, open head of the roadmap | yes | (a): red_p = 0 off the labels |
| 2.7 | RestrictionSpacesOfStations §5.18 | yes, open head of the roadmap | yes | (a) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | (b), (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head of the roadmap | yes | Pass, powMat, fare, step |
| 2.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head of the roadmap | yes | (b), (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.5 | yes, open head of the roadmap | yes | (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head of the roadmap | yes | the maps of a printing |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head of the roadmap | yes | clauses (2), (6)–(9) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head of the roadmap | yes | clauses (1)–(6), (9)–(12) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head of the roadmap | yes | Pages |
| 2.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head of the roadmap | yes | (a) plus slots, (b), (c) AirPage (1) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head of the roadmap | yes | (a), (b) |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head of the roadmap | yes | (a), (b), (d) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head of the roadmap | yes | Sync (1)–(6) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head of the roadmap | yes | (b)(2)–(7), (d), (e) |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | (a) val, order; (b) res on moderate elements |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes, open head of the roadmap | yes | (a)–(e) |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes, open head of the roadmap | yes | (a), (d) chord |
| 2.8 | RestrictionSpacesOfStations §3.11 | yes, open head of the roadmap | yes | (a) leak formula, (b), (c) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | (b), (c) |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head of the roadmap | yes | clauses (1)–(6), (9)–(12) |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head of the roadmap | yes | (a) plus slots, (b), (c) AirPage (1) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head of the roadmap | yes | Sync (1)–(6) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head of the roadmap | yes | (b)(2)–(7), (d), (e) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes, open head of the roadmap | yes | (a)–(e) |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes, open head of the roadmap | yes | (a), (d) chord |
| 2.9 | RestrictionSpacesOfStations §2.10 | yes, open head of the roadmap | yes | (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | (b), (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head of the roadmap | yes | Pass, powMat, fare, step |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head of the roadmap | yes | modes, validity, load |
| 2.9 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head of the roadmap | yes | the maps of a printing |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head of the roadmap | yes | clauses (1), (5), (7)–(11) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head of the roadmap | yes | Seat, unwind, Mounts; clauses (1)–(6), (9)–(11), (13), (14) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head of the roadmap | yes | clauses (1)–(6), (9)–(12) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head of the roadmap | yes | Pages |
| 2.9 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head of the roadmap | yes | (a), (b) |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head of the roadmap | yes | Sync (1)–(6) |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | (a) val, order; (b) res on moderate elements |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (a)–(d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted board design | yes | (a) descending arrows, (b) products |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (a)–(d) |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head of the roadmap | yes | (a)–(d) |
| 2.10 | RestrictionSpacesOfStations §3.11 | yes, open head of the roadmap | yes | (a) leak formula, (b), (c) |
| 2.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | (b), (c) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head of the roadmap | yes | clauses (8), (10)–(12) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head of the roadmap | yes | clauses (1), (5), (7)–(11) |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head of the roadmap | yes | (a), (b), (d) |
| 2.10 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head of the roadmap | yes | Sync (1)–(6) |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, accepted board design | yes | (b), quadratic and chunk forms, hypotheses as the README restates them |

Checks only: HyperfiniteLengthCategories §4.13(c) (overspill for a legal predicate on ℕˢ), HyperfiniteLengthCategoriesPartII §1.2 Checks (v(G) infinite for G > ⊥, 1/v(G) tiny at ⊥ and not at G), HyperfiniteLengthCategoriesPartIII §§2.22(c) and 3.23 (finite-dimensional vector spaces), RestrictionSpacesOfStations §2.9 (classical free bars): found, each states what the Check uses.

Comparisons: SpectralSequencesAndConvergence §1.1 (on main; see C02), DimensionModulesAndDefinableSubspaces §§3.4, 4.1, 4.6, YoungIntegrationAndRoughPaths §2.1 (Sewing), SubadditiveAndMultiplicativeErgodicTheorems §1.1 (Fekete's lemma), InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c), RestrictionToSynchronizedIntervals §6.17: each heading exists where cited.

## Not verifiable

- The five suppliers that exist only as accepted board designs (HyperfiniteLengthCategories, its Parts II, III and VI, RestrictionToSynchronizedIntervalsPartIII) have no package yet: their section ids and clause letters were checked against the designs and may move when their packages are written.
- The T2 routes of 2.6(c)–(d), 2.7, 2.8(d)–(e), 2.9 and 2.10(d) leave the comparisons of scales to the library's tactics, as the Statuses convention says. I compared the statements with the library's signatures and the page clauses each route names with RestrictionSpacesOfStationsPartII §§3.8–3.14 and 5.19; I did not re-derive the side conditions, and nothing was built.
- That B = res(bar) ≥ 1 in 2.8(f) needs bar moderate at G, which I did not trace beyond RestrictionSpacesOfStationsPartII §1.4(c) (B > 0).
- What Parts VI–VIII and InternalWeakCurvesPartII "are to use" was compared with their filed texts only (they have no README); the sections named agree with the citations I found there.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1 alone: all three sources (OAI26TSF, OAI26BSD, OAI26lib; `sources.toml`) are OpenAI's machine-written, unrefereed texts in the repository openai/math; no refereed source carries a headline.
- The clauses 1.1(c′), 1.2(a′), 1.5(a′) and the 32 Checks are the roadmap's own, not in the formal library (README, Conventions, "Statuses"); each has a complete route here, which I recomputed.
- Licence: the manifest records the repository as Apache-2.0 with licence class author-page; the filed text says the Lean files carry no copyright line. The README restates and quotes nothing; the library's declaration names are cited in plain type.
- The sources' author is OpenAI; no author or owner name of a cited text matches a person named in this review's inputs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e74714c51d677e1b3b232b0cbe17eb18547b11ff", "job": "RT-RestrictionToSynchronizedIntervalsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
