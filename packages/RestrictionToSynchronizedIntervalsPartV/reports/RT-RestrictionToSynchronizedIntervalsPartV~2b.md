<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47453#issuecomment-8113049737 -->
Red team round 2 pass b (claude) of e494115

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (OAI26BSD proof of Theorem 3.80; OAI26TSF Theorem 18.10(3), §16.4.2, §16.4.3 twice; six groups of docstrings of OAI26lib), none reproduced; the longest shared run is 6 words, in one clause of the Comparison of 2.8 (N01). Largest share OAI26lib, 10 of 15 section locators; it is a set of Lean files with no table of contents; contents compared with OAI26TSF §§16.4.2–16.4.3 and Theorem 18.10: independent (2.10 ↔ §16.4.2, 2.8–2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10, not the README's order).

**Research link:** The two calculi are steps of the formal development accompanying OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* and *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; this rests on the README's Summary and on the 25 files of OAI26lib, which I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the four headlines, each read in openai/math at commit 25d68c0 (Frames.dim_down, Sends.ker; Plates.cold_balance; Sync.heat_eq, Sync.arc; free_knot₂, free_knot, Sync.cold, Sync.hot). Field: mathematics. No refereed source; no author matches the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and two format notes, none blocking. Every round-1 remark that was applied is repaired at this head, and no repair introduced an error. No finding (S-numbered) is raised in this second pass.

Source independence: 11 passages compared with 3 sources (OAI26BSD proof of Theorem 3.80; OAI26TSF Theorem 18.10(3), §16.4.2, §16.4.3 twice; six groups of docstrings of OAI26lib), none reproduced; the longest shared run is 6 words, in one clause of the Comparison of 2.8 (N01). Largest share OAI26lib, 10 of 15 section locators; it is a set of Lean files with no table of contents; contents compared with OAI26TSF §§16.4.2–16.4.3 and Theorem 18.10: independent (2.10 ↔ §16.4.2, 2.8–2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10, not the README's order).

Research link: The two calculi are steps of the formal development accompanying OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* and *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; this rests on the README's Summary and on the 25 files of OAI26lib, which I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the four headlines, each read in openai/math at commit 25d68c0 (Frames.dim_down, Sends.ker; Plates.cold_balance; Sync.heat_eq, Sync.arc; free_knot₂, free_knot, Sync.cold, Sync.hot). Field: mathematics. No refereed source; no author matches the pull request's.

## Round 1 remarks at this head

| Round-1 remark | State | Witness at this head |
| --- | --- | --- |
| pass b, F01 (P2): share(p, a, a·num p) = 1 lacked a > 0 | repaired | 2.6(a), line 274: "share(p, a, a·num p) = 1 for a > 0"; the Check "The full shell needs a > 0" (line 299) and the junk values of ℝˢ in the Conventions (line 56). Recomputed: a = 0 gives log(0/0)/log p = log 0/log p = 0; a < 0 gives log(num p)/log p = 1, as the Check says. The library's share_shell takes 0 < a (OAI26lib RC/VF/Spiral.lean). |
| pass a, C01: the residue form of 2.6(b) lacked subadditivity | repaired | line 276: "f(a, c) ≤ f(a, b) + f(b, c) whenever SliceOK(p, a, c) and a ≤ b ≤ c" now stands in the residue form; spiral_res has the argument `subadd` (OAI26lib ER/Rebase/Spiral.lean, extraction line 23). The fourth Check of 2.6 fails exactly this hypothesis at (1, 2, 3). |
| pass a, C02: the Comparison of 1.2 misattributed the induced map | repaired | line 138: "desc is the induced map of Tau Ceti `TauCeti.SubquotientPresentation.mapInduced` … and the inclusions f(U) ≤ V and f(L) ≤ K of (b) and (d) are its two hypotheses". At the pin, `mapInduced` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean) takes exactly the two image inclusions; `mapInduced_unique` and `mapInduced_comp` exist. |
| pass a N01, pass b N01: "the family's filed texts" | repaired | lines 22, 35, 37, 474 read "the other parts of the family cite"; no process word remains in the README or the Lean file. |
| pass a N02, pass b C03: five suppliers named without ids on the *Needs:* lines | not changed, settled | The repair's reason holds as far as I can check: HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII are neither on main nor in an open pull request (they are accepted designs on the board), and the Dependencies paragraphs carry every id with its sign. Not raised again; it is owed at the port. |
| pass b, C01: the Summary's cold balance quantified one family | repaired | Summary, line 10: "for every G-small legal family (s_i) … then for every such family and every width x"; the Lean docstring says the same. cold_balance quantifies `balanced` over all families. |
| pass b, C02: a step missing in the route of 2.9(e) | repaired | line 402 now passes through DigitPage (7) and the projector fixing v; RestrictionSpacesOfStationsPartII §3.14 (7) at its open head is the commutation used, and RestrictionSpacesOfStations §3.11 is on the *Needs:* line of 2.9. |
| pass b, C04: the consumer line of Part VII | repaired | line 462 lists 1.3 with (a)–(d), 2.6(a), (c) and (d), and 2.9 with its Definition and (a)–(e). |
| pass b, N02: the supplier-id table omitted one cited section | repaired | line 48 ends with HyperfiniteLengthCategories §4.13 (overspill); the design of that roadmap has 4.13(c). |

## C01 — The route of the last claim of 2.7(b) gives one inclusion only, and is not the library's

In the route of 2.7(b), line 317, the last sentence derives cut(p, y, x)(bind(U, p, y)) = bind(U, p, x) for widths x ≲ y from "DigitPage (1) and (2) with the carrying of (a)". An implementer following it is stuck at the inclusion ≤: DigitPage (1), cut(p, y, x)∘vy(p, x, y, 1) = id, with the carrying of (a) gives bind(U, p, x) ≤ cut(p, y, x)(bind(U, p, y)), and DigitPage (2) only composes cuts; nothing in the three bounds the image from above. The status of the clause is T2, "the steps of the collection's Lean proof in order", and the library does something else: Sync.cut (OAI26lib ER/Rebase/Through.lean, extraction lines 72–75) is the first component of Sync.cut_split at the exponent e = step(p, x) and the second summand max(0, y − x), using fare(p, step(p, x)) ≈ x. The statement is true and proved there; only the route sentence is wrong. Smallest change: "The last claim: the first claim at e = step(p, x) and the widths x, max(0, y − x) and y, as fare(p, step(p, x)) ≈ x for a width x (RestrictionSpacesOfStationsPartII §1.2(d))". That section states the equivalence for p in the menu and x ≥ 0, and it is already on the *Needs:* line of 2.7.

## N01 — One clause of the Comparison of 2.8 runs beside a docstring of the library

Line 368 says the library "reads one free reservoir twice, the full bar at width x and the short bar at width one". The docstring of twin_heat (OAI26lib ER/Rebase/Balance.lean, extraction line 75) has the same eleven words apart from two articles (runs of 6 and 5 words), and "one free reservoir" is the opening of the docstring of twin_bound (Heat.lean, extraction line 35). It is a clause of a dozen words, so no finding; a description in the roadmap's own terms would read, for instance, "the library bounds two images of the same binding together, one on the window of width x and one on a short initial segment at width one".

## N02 — The route of 2.8(d) names step and powMat, whose section is not on the *Needs:* line of 2.8

Line 356 writes vy(p, 1, x + 1, powMat(p, step(p, x))); powMat and step are RestrictionSpacesOfStationsPartII §1.2, which 2.8 reaches only through 2.7. Adding §1.2 to the *Needs:* line and the Dependencies of 2.8 would make the line complete.

## Verified sound

**Counts.** Declarations of `Suggested.lean` read: 0 (the file declares nothing; its docstring names the four headlines and the carriers each lacks). README targets read: 10 sections, 40 lettered clauses and 5 named paragraphs, 33 Checks. Locators verified: 259 declaration names of the 10 Locators lines found as declarations in the 25 named files of OAI26lib; 6 manuscript locators. Checks tested: 33. Supplier citations checked: the 64 rows below; comparison citations: 12.

**Running table of `Suggested.lean`.** No declaration, no `variable`, no instance context. Header `module`, `public import Mathlib.Order.ModularLattice`, one docstring, an empty namespace; no `set_option`, no `lemma`, no `sorry`. The pinned Tau Ceti and Mathlib have no length category at a scale, rolling action, free bar, station plate or synchronized cut (searched by object), so none of the four headlines is statable and nothing stands in their place.

**Headline theorems.** Descent (1.1(c), 1.2(b)); cold balance (1.5(b)); exact balance (2.8(f)); slot bindings (2.9(c), 2.10(d)). Each is named in the module docstring with its missing carriers. No padding.

**Adversarial pass (values computed).**

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| 1.1(c) dim r(D) = dim(D ⊓ U) − dim(D ⊓ L) | k³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩; D = ⟨e₁+e₂⟩, ⟨e₂+e₃⟩, ⊤, ⊥, L | 1 = 1 − 0; 0 = 0 − 0; 1 = 2 − 1; 0 = 0; 0 = 1 − 1 | holds |
| 1.1(c) leak form | D = ⟨e₂+e₃⟩ | 1 − 0 = (2 − 0) − (1 − 0) | holds |
| 1.1(c) join clause | k², r = {(a e₁, a)}, D = ⟨e₂⟩, E = ⟨e₁+e₂⟩ | r(D) ⊔ r(E) = 0, r(D ⊔ E) = k; hypothesis fails (U ⊄ 0) | hypothesis needed, stated |
| 1.1(c′) | r = k × k; D = ⊥, ⊤; r = 0 ⊂ k × k | 1 + 0 = 0 + 1; 1 + 1 = 1 + 1; 0 + dim D = dim D + 0 | holds; vert term needed |
| 1.1(c′) join, D ≤ dom r | modular law: dom ⊓ (D ⊔ E) = D ⊔ (dom ⊓ E) | equal | holds |
| 1.2(a) inclusion strict | k², f(e₁) = f(e₂) = e₁, D = ⟨e₂⟩ | f′(r(D)) = 0, s(f(D)) = k | inclusion only, as stated |
| 1.2(a′) equality | y′ ∈ s(f(D)), D ≤ dom r, vert s = ⊥ | y′ = f′(x′) with x′ ∈ r(D) | holds |
| 1.2(b) kernel and rank | r = id of k, s = k × 0, f = id | ker f′ = k ≠ r(ker f) = 0; rank 0 ≠ 1; hypothesis f(U) ⊓ K ≤ f(L) fails (k ⊄ 0) | hypothesis needed, stated |
| 1.2(b) bijective | f injective, dim L = dim K, dim U = dim V | f(U) = V, f(L) = K, so V ⊓ K = f(L) and ker f′ = r(⊥) = ⊥ | holds |
| 1.2(c) projector rank | r : k² → k, (a, b) ↦ b; p(a, b) = (0, b), q(a, b) = (a, 0) | 1 = 1 − 0; 0 = 1 − 1 | holds |
| 1.2(c) projector preimage | f(x) = d + l, f∘f = f | f(x − f(l)) = f(d) ∈ D, f(l) ∈ ker r | holds |
| 1.3(a) restriction | S = ⟨e₁+e₂⟩; S = ⟨e₁⟩ | S/0 of dimension 1 = dim r(S); S/S of dimension 0 | holds |
| 1.3(c) | I a point, r = id, f = id, f′ = 0, K = k | dim K = 1 ≠ 0 = dim L, f′ not injective | hypothesis needed, stated |
| 1.3(d) sector | lo = ⟨e₁⟩ ≤ hi = ⟨e₁, e₂⟩ in k³ | Anchor: zone lo = zone hi ⊓ zone lo, zone hi = zone hi ⊔ zone lo; dims 1; 1 − 0; 0 − 0 | holds |
| 1.3(d) products of zones | (A ⊔ B) × (D ⊔ E) vs (A × D) ⊔ (B × E) | (a + b, d + e) = (a, d) + (b, e) | holds |
| 1.4(b) Free(X′, B, n − m) | X = (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | mass 2 − 1 = 1, X′ ≅ ℤ/p²; second: length 3 with Im_1 of length 1, 3/2 ≠ 1 | holds; freeness of L needed |
| 1.4(b) last bullet (wrap) | the three clauses of a wrap | onto by π(inc⁻¹U) = drip(π, U); Im_B(X′) = r(Im_B X) ≤ S′; ker by 1.2(b) with K = π(inc⁻¹L) | holds |
| 1.4(c) | X = ℤ/p⁴, S = T = pX, B = 2, A = 1 | 2 = leak(pX, p³X) = 3 − 1; dim ρ_2(X) = 2 | holds |
| 1.5(a) | A = ⟨(1, 0)⟩, B = ⟨(1, p)⟩; B = ⟨(0, 1)⟩ | meet of reductions of length 1 ≠ 0; join of length 2D − 1 ≠ 2D; second: 2D = 2D | hypothesis needed, stated |
| 1.5(b) | I empty; one slot at x = μ_s and x = 0; res μ = 0.3, 0.5 with res x = 0.5 and with res x = 1; Σ = 0 < res x | 0 = unit·min(res x, 0); unit·res μ_s; 0; thinned sum 0.5 and rank 0.5; y with res y = 0.8 and rank 0.8·unit; y = 0 and rank 0 | holds |
| 2.6(a) shares | p = 3: (1, 3), (1, √3), (√3, 3), (1, 2), (2, 3); a = 0; a < 0 | 1; 1/2; 1/2; sum 1; 0; 1 | holds with a > 0 |
| 2.6(a) slots | band (1, 2), thickness t | t·log p·(log 2/log p) = t·log 2 = μ_s | holds |
| 2.6(b) | p = 3, slope 1/2, f = 0 on short arcs and 1 otherwise | f(1, 3) = 1 > 0 + 0; 1 > 1/2 | subadditivity needed, stated in both forms |
| 2.7 bindings | U = ⊥; U = U_max | ⊥ with mass 0; V₂(x, p) with mass unit·res x | holds |
| 2.7(b) cut split | dimensions | B·mass·res w = B·mass·res x + B·mass·res y | holds |
| 2.8(a) | f = id, g = −id on k; two coordinate projections of k² | 0 ≤ 2; 2 = 1 + 1 | holds |
| 2.8(b) twin bound | X = T = ℤ/p², B = 2: D = 0, f = 0, g = id, h = 1; D = X, f = g = 0 | 0 + 1 = 1 − 0; 0 + 0 = 1 − 1; chord: max(0, a − B + h) ≤ ha/B on 0 ≤ a ≤ B | holds, attained |
| 2.8(e) side conditions | w = x + 1 + h, bar·s.b ≤ 1/2 | res(x + 1/2) < res w; res(x + 1 + h·s.b) < res w as res h > 0; w ≤ ledge + 2 ≤ ledge² | holds |
| 2.8(f) route | sum of (e) at x on (a, b) and at 0 on (b, c) | heat/B + mass ≤ mass·(res x + 1 + h)·σ + mass·(1 + h)(1 − σ), so heat/B ≤ mass·res x·σ + h·mass | holds |
| 2.8(f) ends and full cut | b = a; b = a·num p; U_max | 0; B·mass·res x; B·unit·res x·res share = dimension of DigitPage (6) | holds |
| 2.8(f) stability | projector P, W = bind | dim (1 − P)(W) = dim W − dim(W ⊓ range P) and W ⊓ range P = W ⊓ P(W), so leak(P(W), W) = heat + heat − dim | holds |
| 2.9(b) | chord at bar 2B, time B | dim ρ_B(J) ≤ dim J/2, so dim J ≥ 2B·mass·res μ_s | holds |
| 2.9 Checks | U_max; ⊥ | Y₂(s, p) of mass unit·res μ_s; ⊥ | holds |
| 2.10 carving | ν = t(1/a − 1/b) | μ/b ≤ ν ≤ μ/a from 1 − 1/x ≤ log x ≤ x − 1; ν − μ/b ≤ μ(b − a)/(ab) ≤ (s.t/s.a³)(b − a)² | holds |
| 2.10(a) | f(x, y) = φ(x) − φ(y), φ = 0 on infinitesimals and ε = res(1/v(G)) elsewhere | additive; −f ≤ res((y − x)²) since 4^(−n) > ε; f(0, 1) = −ε < 0 | legality needed, stated |
| 2.10(c) | three slices on s.a ≤ x ≤ y ≤ s.b | dim u_s ≤ sum of three bounds = κ·res μ_s = dim u_s | each an equality |
| Conventions witnesses | (upper, lower); min for radial views; direction of leak | dom r = U, ker r = L, 1 = 2 − 1; P(a) = 0, P(a·p) = id; leak(line, k²) = 0, leak(k², line) = 1 | consistent with 1.1, 2.6, 2.8 |

**Supplier citations.** The designs of HyperfiniteLengthCategories and its Parts II, III and VI, of RestrictionToSynchronizedIntervals and of its Part III are read on the board (accepted designs); RestrictionSpacesOfStations and its Parts II and III at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | subobjects tested at ⊤, modular lattice, dim (b), (c) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | pair, products (b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | dom, range, ker, vert, images; dim vert R + dim dom R = dim R = dim ker R + dim range R (b) |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes | yes | closure rules of legality |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | U ≤ V with dim V ≤ dim U gives U = V (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes | yes | composite relations (a), graphs (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | maps equal when equal at ⊤ (a) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes | surjective iff rank = dim Y (a) |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes | yes | projectors, U ⊓ range p ≤ p(U) (a) |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | small types |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | objects (wire, num, den) (a), hull (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes | yes | descending wire arrows (a), products (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §§3.11–3.14 | yes | yes | images, preimages, inclusions |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | Πf, ΠU (c), (d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | sectors, obj, up(down U) = (U ⊓ hi) ⊔ lo, dim down (a) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes | yes | rank–nullity (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes | injective inclusions (a) |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes | yes | (a), (b), (d), (e) as cited |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes | yes | U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B−t) (a) |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | Mounts |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes | yes | drip, the criterion for mounts (a); wraps and (S ∩ U) ⊓ ker π = ρ_B(S ∩ U) (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | val, res (a), (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §§2.7 and 4.12 | yes | yes | small types, residue sums |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | (b) equality by dimension, (d) modularity |
| 1.5 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13, 4.15, 4.17 | yes | yes | 3.13(a), 4.15(c), 4.17(d) as cited |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes | yes | μ = tℓ, s ≤ s′ |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes | yes | reduction data; red_p = 0 off the labels (a) |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes | yes | dim red_p(U) = active(p)·dim U, monotone (a) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots, (c) |
| 1.5 | RestrictionSpacesOfStationsPartII §§1.4 and 2.7 | yes | yes | X(s) = V(μ_s); plates |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 5.14 | yes | yes | ≤ₐ; tiny at G gives tiny at g ≤ G (d); res; Ej, EjS |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes | yes | 2 ≤ num p, log p > 0 (b) |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes | yes | b ≤ 2a for a slot |
| 2.6 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.12, 5.19 | yes | yes | ledge, loft; Pass, CheapB; valid; Seat; plus slots (a) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted (4)–(7), spans (d), rebased sheets (e) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes | (b), chunk form with 1/d moderate at g |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | res additive |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13 | yes | yes | 3.9(c), 3.12(c) |
| 2.7 | RestrictionSpacesOfStations §§5.17 and 5.18 | yes | yes | monotone reductions |
| 2.7 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.5, 2.7 | yes | yes | 1.2(c), (d); 1.4(c) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2), (6)–(9) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (1), (2), (10) |
| 2.7 | RestrictionSpacesOfStationsPartII §§3.16, 5.19, 5.20 | yes | yes | Pages; onDouble, onMiddle (b); wraps |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes | yes | ev(s, x)∘vx(μ_s, x, 1) = id (a) |
| 2.7 | RestrictionSpacesOfStationsPartIII §§2.10 and 2.12 | yes | yes | restrict, mass, Sync (1)–(6); Rooted (3) |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 | yes | yes | res 1 = 1; modularity; rank–nullity |
| 2.8 | RestrictionSpacesOfStations §§2.8, 2.9, 3.11 | yes | yes | 2.8(c), (e); the chord 2.9(d); leak formula 3.11(a), 3.11(c) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | 1 ≺ bar (b) |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (3)–(5), (9) |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | AirPage (1) |
| 2.8 | RestrictionSpacesOfStationsPartIII §§2.10 and 2.12 | yes | yes | Sync (5); Rooted (2) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§3.9 and 3.12 | yes | yes | 3.9(c) |
| 2.9 | RestrictionSpacesOfStations §§2.8, 2.9, 2.10, 3.11 | yes | yes | 2.8(e); chord; 2.10(c) (image with free kernel) |
| 2.9 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7, 3.16, 5.20 | yes | yes | |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | HotPage (1), (10), (11) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes | yes | TrayPage (2)–(6), (9)–(11), (13), (14); unwind(p, 0, m) = m |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes | yes | DigitPage (3), (6), (7), (11), (12) |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | Sync |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§3.9, 3.10, 3.12 | yes | yes | |
| 2.10 | RestrictionSpacesOfStations §§1.6 and 3.11 | yes | yes | 1.6(b), (c), (d); 3.11(a), (c) |
| 2.10 | RestrictionSpacesOfStationsPartII §§1.1, 3.9, 3.11 | yes | yes | ColdPage (8), (10)–(12); HotPage (1), (5), (7)–(9) |
| 2.10 | RestrictionSpacesOfStationsPartIII §§1.5 and 2.10 | yes | yes | 1.5(b), (d); Sync (3) |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes | yes | (b), quadratic form with C moderate at g |

Checks only: HyperfiniteLengthCategoriesPartIII §§2.22(c) and 3.23, HyperfiniteLengthCategories §4.13(c) and the Checks of HyperfiniteLengthCategoriesPartII §1.2 (v(G) infinite, 1/v(G) tiny at ⊥ and not at G) exist and say what the Checks use.

**Comparison citations (12).** Mathlib at the pin: `LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`, `LinearMap.rank_add_le`, and `le_of_forall_pos_le_add` (the additive form of `le_of_forall_one_lt_le_mul`, with the hypotheses the README lists). Tau Ceti at the pin: `TauCeti.SubquotientPresentation` and `mapInduced`. Roadmaps: SpectralSequencesAndConvergence §§1.1 and 1.2, YoungIntegrationAndRoughPaths §2.1 (sewing) and SubadditiveAndMultiplicativeErgodicTheorems §1.1 (Fekete) on main; DimensionModulesAndDefinableSubspaces §§3.4, 4.1, 4.6 and InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c) at their open heads. InterpolationAtRetainedPlacesPartIV is later in the merge order and is compared only; the dependency check reports no edge.

**Sources.** Each of the 259 names in the Locators lines is a declaration of the file named. Statements read against the README, hypothesis by hypothesis: Ported, Ported.mount, Ported.drip_down, Match.roll, Frames.roll_down, Frames.free, Frames.drip_ker, Frames.drip_frames, Ported.wrap; twin_bound, heat_zero, heat_compl, Sync.capacity, Sync.second_reading; small_heat, twin_heat, heat_bound, heat_eq, Sync.arc; Plates.cold_balance; tight_interval, tighten; Reed; recenter, spiral_res; Sync.prefix_split; pass_power, vx_power_inj, vy_power_inj, Sync.cut_split, Sync.cut. All agree with the README (the library's Frames r L U is "r presents U/L"). Manuscripts: OAI26TSF Theorem 16.13 on the page printed 443 (line 22096), §16.4 and §16.4.2 on 451 (lines 22502, 22523), §16.4.3 on 452–453 (line 22567), Theorem 18.10 with clause (3) on 490 (lines 24504, 24522); OAI26BSD Theorem 3.80 on 102 (line 5046), its proof in §3.7.5 on 103 with the restriction ((W ∩ U) + D′)/D′ (lines 5068, 5093). Printed numbers read from the running heads.

**Policy and ownership.** The pull request changes only the package folder; `additions.json` is empty and no gap is stated. No pull-request number, process word or machine path in the README or the Lean file; every section has a locator and a *Needs:* line. No sibling on main, at an open head or on the board owns the relation calculus, the bindings, heat, slot bindings or reeds (searched by object on main, at the open heads and in the board's packages: "partial surjection", "presents … as the subquotient", "bind₂", "knot₂", "Reed(": this package and its design only).

Dependency check:

    depcheck: 169 roadmaps, 958 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
    sections: 0 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Filed text.** Compared section by section with the text of board issue 42331: Scope, Statuses, Owned elsewhere, Standing data and §§1–10, with "Why it matters" and "Known sources". Every filed clause is carried with its status. Two clauses are carried as corrected in round 1 and are no departure: §6(a), share(p, a, a·num p) = 1, now for a > 0 (pass b, F01, false at a = 0), and the residue form of §6(b), now with its subadditivity hypothesis (pass a, C01, refuted by the fourth Check of 2.6). The first sentence of §4(c) is carried as a citation of HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥, the same identity. The filed *Needs* of §7 names §§4 and 6; Bind.lean and Through.lean import neither Port, Half nor Spiral, and the README's omission is the correction of a slip that the package's report lists. The sentence of the filed Scope on PressureLawsAndTaggedPacketsPartIII §6(c) describes the inputs of Part VI, not of this part.

Filed text: 14 sections compared; departures: none

## Not verifiable

- The side conditions of the T2 routes (comparisons of scales that the library closes by tactics): nothing is built here, and I ran no Lean.
- The ids cited in HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII are those of accepted designs on the board; their packages may still move an id before they reach the roadmap repository.
- The plans attributed to InternalWeakCurvesPartII (Comparison of 1.1, Downstream consumers, Scope): its text on the board is a filed target that defines portals as spans with send(U) = j(i⁻¹(U)) and does not name this roadmap. The description of its portals agrees with 1.1 and 1.2(a′); that it "is to use" 1.1(c′) and 1.2(a′) is this roadmap's expectation only.
- The clause lists of the consumer lines for Parts VI and VII were not compared again with those Parts in this round.
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing were not opened; the Summary's description of the end goals rests on the filed text.

## Source issues

- none

## For the human reviewers

- Scope: all three sources (OAI26TSF, OAI26BSD, OAI26lib) are machine-written and unrefereed, as `sources.toml` records; the roadmap is in scope only by the maintainers' decision 1.
- Scope: the clauses 1.1(c′), 1.2(a′) and 1.5(a′) and the Checks are written in the roadmap and have no declaration in the formal development; they are elementary generalisations with complete routes, not headlines.
- Licence: `sources.toml` records openai/math as Apache-2.0; the filed text says the licence's copyright placeholder is not filled in and the Lean files carry no copyright line. I did not open the licence file.
- Licence: the names of the library's declarations appear in the Locators lines in plain type, and one clause of the Comparison of 2.8 is close to a docstring of the library (N01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4941150b9b0a0997258f598393edec6af0a6c1f", "job": "RT-RestrictionToSynchronizedIntervalsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
