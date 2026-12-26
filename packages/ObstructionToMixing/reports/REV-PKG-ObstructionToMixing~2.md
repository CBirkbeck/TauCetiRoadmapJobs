<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46134#issuecomment-8089396952 -->
Review (claude) of 3d808ba

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources, none shared; largest share OAI26lib, cited in all 30 locator paragraphs, against OAI26TSF in 9; contents compared with OAI26lib (a set of files, no table of contents) and with the contents of OAI26TSF Section 12: independent.

**Research link:** The README and OpenAI (2026), OAI26TSF §12.4 with OAI26lib FW/Stencil.lean, place the finite design and the cube obstruction under that collection's conditional formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; the line rests on both, and certifies none of those arithmetic results.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published and personal mathematics and of importance for the unrefereed openai/math development, which carries the prices, cube, coder and media; the general forms 0.29 and 2.12(d) are derived from it with complete routes. The field is mathematics; no author of the sources matches the package's author; Layers 0, 1 and 3–5 stand on pinned Mathlib carriers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no unsupported supplier citation. The one finding of the earlier round (the three length-category suppliers) is settled, because those roadmaps are accepted designs placed before this one in the merge order and every cited clause is in their texts; the two shortfalls its repair found (the join in 2.10(d), the joint legality of iterated composites, now 2.30) are repaired and hold up. `Suggested.lean` elaborates with `sorry` as its only warning, and the headline statements were recomputed at the least stage n = 2^40. There are two small corrections and three format notes, none blocking.

## C01 — The scope section says the roadmap states nothing of the iterated composites and their recursion, yet 2.30(a) states that recursion

A reader of "Scope and ownership" learns that iterated composites "with their recursion, squares and costs" are left to HyperfiniteLengthCategoriesPartIII and that this roadmap "states none of" the items of that list (the paragraph opening "It leaves to named roadmaps, and states none of", README line 940, and its third bullet, line 944). Section 2.30(a) does state the construction and the recursion: T(n, f) is bijective, advance(n, f, 0) = id and advance(n, f, k + 1) = f_k∘advance(n, f, k) for k < n (line 478). The closing clause of the same bullet ("whose route for the iterated composites 2.30 follows in order to state their legality") says why, but the list still reads as if nothing were restated, so a reader cannot tell which roadmap states the recursion.

The smallest change is in that bullet: take "iterated composites with their recursion" out of the list of what is not stated, and say after the list that 2.30(a) builds the family of §5.20(a) again, with its recursion, because §5.20(a) there is an existence statement and legality in n and f has to be said of one explicit family; the squares and costs (§5.20(b)–(c)) stay cited. No statement changes.

## C02 — The contract for HyperfiniteLengthCategoriesPartIII §3.13 attributes to §3.13(b) a description that is in its route, not its statement

The route of 2.30(b) (line 483) and the contract entry for §3.13 (line 993) say that the inverse of a bijective map is "the map whose graph is the inverse of the graph", citing §3.13(b). The statement of §3.13(b) in that roadmap's text (`packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, section 3.13) says only that "a bijective f has an inverse"; the graphs (graph f)⁻¹∘graph g appear in its Route line. An implementer who looks for the sentence in the statement does not find it.

Nothing is lost mathematically, since the fact follows in one line from what is stated: the inverse g has g y = x exactly when f x = y, so g and the relation (graph f)⁻¹ have the same elements at ⊤, and a map is coded by its graph (§3.12(a) there); legality of R ↦ R⁻¹ is §3.11(a). The smallest change is to write that line in the route of 2.30(b) and to cite §3.13(b) for the existence of the inverse only, with §§3.11(a) and 3.12(a) for its graph.

## N01 — "Words with other meanings" lists the prisms of ActivationOfProjectedProductsPartIV but not its stages (§2.4 there) or its stencils (§1.1 there), which meet "stage" (1.1) and "the stencil inequality" (2.12(d)) here; one clause each would complete the list (README line 49).

## N02 — The Conventions item "Citing the length-category roadmaps" (line 39) explains a way of writing ids rather than mathematics. The unsigned form is read correctly today (see the citation check below); once those three roadmaps are in the content repository the ids can take the section sign like every other supplier's and the item can go.

## N03 — The second Check of 4.19 (line 704) says the two bounds pin the average "within 2·A^(−185) of α"; they give α − A^(−185) ≤ average ≤ α + A^(−185), that is within A^(−185). The sentence is true as written and merely loose.

## Verified sound

### The earlier finding, checked

- **F01 (P1), "the cube obstruction depends on three supplier roadmaps that are absent".** Settled, not raised again. The repair answered "not actionable in this package" with the reason that HyperfiniteLengthCategories and its Parts II and III are accepted designs on the board, earlier in the merge order. I checked the reason: the three design texts are in `packages/HyperfiniteLengthCategories/design/README.md`, `packages/HyperfiniteLengthCategoriesPartII/design/README.md` and `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, each with an accepted verdict of 2026-12-25; the merge order has them at lines 528, 526 and 529, and this roadmap at line 597. The reason holds. Every id this README cites exists there (HyperfiniteLengthCategories 0.14, 2.4, 2.5, 3.6, 3.7, 4.9–4.11; Part II 1.1, 1.2, 2.6, 2.7, 4.12, 5.14; Part III 0.21, 1.2, 2.4, 2.7, 2.8, 3.9, 3.11–3.14, 4.15–4.17, 5.19, 5.20), and the clauses used are quoted in the citation table below.
- **Shortfall 1 of the repair, repaired.** 2.10(d), route: "the join of the U_i lies in D, as each U_i does and the family U is legal with f (§4.16(d) there)". §4.16(d) of Part III reads "For legal U: ⋁U ≤ W if and only if U_i ≤ W for every i". 2.10's *Needs:* line and the Layer 2 Dependencies now list `HyperfiniteLengthCategoriesPartIII 4.16`.
- **Shortfall 2 of the repair, repaired.** 2.10(b) now reads "the iterated composite of HyperfiniteLengthCategoriesPartIII §5.20(a) in the form of 2.30, is legal in (s, i)", and the new section 2.30(b) states "advance is legal as a function of V, n, f and k together, and of the proofs that n is G-moderate and that f is legal". §5.20(a) of Part III indeed fixes V, n and f ("There is a legal family advance(n, f, k) of endomorphisms of V (k ∈ ℕˢ)"), so the addition is needed; the library has it (OAI26lib HX/Advance.lean line 143, `legal_advance : Legal (@advance G kx C)`, and RankCircuits/HX/Factor.lean line 161, `legal_inv`).
- **The repaired pattern elsewhere.** I looked for other places where a route uses a supplier clause its *Needs:* line omits, or a legality the supplier states for fewer variables. 2.10(e) uses §5.20(b) with a_k = toss(i, k), legal in k by the definition of a pack (a legal family on [★(n^130)] × ℕˢ), and §5.20(c) with U_k = drop(push(s, red, k), blue), legal by 2.10(c) and 2.30(b); 2.11 and 2.12 use rides only through 2.10. No further instance.

### Elaboration, probes and form

`lake env lean packages/ObstructionToMixing/Suggested.lean`, run from the content checkout, exits 0 with exactly seven warnings, all `declaration uses 'sorry'` (lines 50, 185, 209, 237, 429, 436, 495). The file has 499 lines, no `set_option`, no `variable` block (every binder is in its declaration's own signature, so none can be lost), no `sorry` in a definition, three Mathlib module imports and none of a roadmap. It is unchanged since the first round.

One-tactic probe, all seven theorems, four copies of the file with every `sorry` replaced by `simp`, `rfl`, `infer_instance`, `decide`: seven errors in each copy, so none closes. None restates a definition or a Check: `TapeMedium.card_lanes` counts a constrained subset for every board, while the structure's field gives only the number of all tapes.

All 82 declarations of the Lean file are named in the README, and all 82 backticked names the README gives as its own are declared; the other 45 backticked names are library names, opened below.

| README headline | In `Suggested.lean` |
| --- | --- |
| Cube obstruction 2.12(c), stencil inequality 2.12(d) | named in the module docstring as not statable (internal types, residue fields, length categories); neither pinned library has these carriers (no match for length categories or internal types in the pinned Tau Ceti), and no roadmap on main declares them |
| Exact reciprocity 1.3(d) | `CountShape.IsMove.dial_reciprocity` |
| Price ratio 1.5(a) | `CountShape.IsMove.price_ratio_eq` |
| Fog drop 1.6(c) | `CountShape.fog_drop` |
| One-bit step 3.17(c) | `OneBitRise.assign_tail_injective`, `OneBitRise.ncard_tails_le` |
| Lanes 5.26(d)–(e) | `TapeMedium.card_lanes`, the medium a parameter |
| Packing 0.29 | `packing_by_relative_rank`, both forms |

I compared each Lean definition with its README text: `HueCompat` gives exactly the four cases of 2.8 (it fails for i = j and for both fog); `CountShape.eraseAt` is the conditional erase of 1.2; `countRatio` subtracts in ℝ; `sendOf` is min(⌊ticket/divby⌋, T − 1); `regAt` puts j_i = 0 for i ≥ d; README generality equals Lean generality in all seven theorems.

### Adversarial pass: computed values

Numerical rows are at the least stage n = 2^40 (N = 2^40, d = N^200), in 6000-digit decimal arithmetic; "N^(−a)" in a value column is the size found. The working precision for quantities multiplied by d is about N^(−298).

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.29 packing (sampled, headline) | 33,463 random families of n ≤ 5 subspaces of 𝔽₂^5, v = dim, r and e the extreme relative ranks; three lines in 𝔽₂²; n = 0, 1; the chain in ℤ × ℤ | n·r − C(n, 2)·e ≤ dim D in every case, least slack 0, equality reached 26 times with n ≥ 2 and e > 0; three lines: r = e = 1, 3 − 3 = 0 ≤ 2 while 3r = 3 > 2; chain: (1, −1) ≤ (1, 0) | true, sharp; the e-term is needed | none |
| 0.29, route | identity rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c) and the triangle inequality, from (V1), (V2) | both sides v(a ⊔ b ⊔ c) − v(c); triangle reduces to v(a ⊔ c) + v(b) ≤ v(a ⊔ b ⊔ c) + v((a ⊔ b) ⊓ (b ⊔ c)) | holds without v(⊥) = 0 or modularity | none |
| 1.1 stage (sampled) | n = 2^40, L = A^10000; L = N | log(10^5·N^40) = 1120.55 against log(N^90·log 2) = 2494.96; log(N^40) = 1109.04 against log(10^5·log L) = 30.26; for L = N, N^200·log 2 ≤ N fails | budgets and both Checks correct; library's Stage has the same nine fields | none |
| 1.3(d) reciprocity (headline) | 5000 random rational points (P(e), B(e), q(s_i), q(k)); the README's witness; 40 random moves at the stage | 0 failures of the rational identity; witness 1/400 = 1/400, without q(k): 1121/1200; at the stage relative difference below 10^(−1422) | exact | none |
| 1.3(c) | 40 random shapes | largest \|P − 2\| and \|B − 2\| = N^(−60.01) (bound N^(−59)); 2 + 20·path(cat) ≤ P and B ≤ 2 in all; at base, P − 2 − 20·path(cat) = N^(−200.05) | bounds hold; the lower bound on P is sharp as the Check says | none |
| 1.4 leading interaction (sampled) | n_red = n_blue = 0 with mark full; terminal counts; random fog-free shapes | pair = 0 exactly; pair·N^180 = 46.1235 = 96(log 2)²; largest \|defect − pair − N^(−186)\| = N^(−189.9) (bound N^(−187)); largest defect N^(−140.0) (bound N^(−139)), never negative | (a)–(c) hold, both ends of (a) attained as the Checks say | none |
| 1.5(a) price ratio (headline) | 40 random moves, k from 0 to the full room | log(price(t)/price(s)) and d·log(1 − toll) + 8·log(1 − tax) agree to N^(−298), the precision; toll, tax ∈ [0, 1] and ratio ≤ 1 in all; loss for k = 1 at most N^(−169.96) (bound N^(−138)) | holds | none |
| 1.5(b) | the same moves | lower bound holds in all; the upper bound loss ≤ d·toll + 8·tax has slack about (d·toll)²/2 = N^(−340) to N^(−360) for k = 1, below the precision N^(−298), so six cases are undecided numerically; analytically 1 − (1 − a)^n(1 − b)^m ≤ na + mb and (1 − a)^n ≤ e^(−na) ≤ 1 − na + (na)²/2 | holds (by the inequalities, not by the numerics) | none |
| 1.6 unit, signal, count (sampled, headline) | shapes with full fog: terminal counts, n_mark = 0, n_red = n_blue = 0, base; 40 random | (1 − price/unit)/signal = 48.000000000000, 1.000000000000, 0.000000000000, 1.000000000000; error N^(−46.06) in each (bound N^(−43)); 1.6(b) both sides equal to N^(−538); \|log(price/unit)\| at most N^(−39.93), about 8·N^(−40) (bound 10^6·N^(−40)); with truncated subtraction the third count would be 1 | (a)–(c) hold; real subtraction is essential and is what the Lean has | none |
| 1.7 frequencies and grids (sampled) | 50,336 triples (n ≤ 8, l ≤ u in eighths); 20,790 knot windows (n ≤ 7, w ∈ {1/2, 1, 3}); n = 3, l = −5/2, u = 1/2; empty type; empty index | 0 violations of count ≤ u − l + 1 and of count ≥ u − l − 1 under −1 < l, u < n; 0 violations of ρ/w − 1/n ≤ freq ≤ ρ/w + 1/n; the Check: count 1 against u − l − 1 = 2; empty type 0 against 1 − 0 = 1; empty product 1 = 1 | holds; both hypotheses of the lower count are used | none |
| 2.10(d), 2.10(e) (changed) | #I = 1; the exponents | one index: dim clip(H) ≤ dim f(H) ≤ dim D; pop^130·dim clip(H) ≤ signal·pop³ gives signal/pop^127, plus signal/pop^200, at most signal/pop^120; pop^100·signal/pop^120 = signal/pop^20 ≤ δ; ride cost pop^141·signal/pop^200 = signal/pop^59 ≤ δ | exponents leave room | none |
| 2.11 faces and inks (sampled) | the four boards of (e) | counts 1, 1, 1, 0; (signal − 8δ) − 12δ = signal − 20δ; (signal + 3δ) − (signal − 8δ) = 11δ; in (d): (signal·count + 3δ) + δ = +4δ, then +8δ = +12δ; in (b): −2δ − 3δ = −5δ | constants agree with the library (FW/Face.lean lines 41–157, FW/Ink.lean lines 33–100) | none |
| 2.12 code and obstruction (sampled, headline) | cross = 3, 2, 1, 0; V over 𝔽₂; the constants; σ ≤ 0 | coefficients 2, 1, 0, −1; over 𝔽₂ the diagonal 2·id = 0; 4096·(20 + 4096·11) = 184,631,296, plus 147 = 184,631,443; 4096 − 2352 = 1744; quotient 105,866.65 < 10^6; counts from a fixed glyph 3375, 675, 45, 1 (3420 orthogonal) | (b)–(d) correct; (d) is trivially true for σ ≤ 0 and has content for σ > 0 | none |
| 2.30 iterated composites (changed, sampled) | n = 0; n = 2 with F₀ = [[0, 1], [0, 0]], F₁ = [[0, 0], [1, 0]]; the triangularity | T y = single_⟨0⟩ x gives y_0 = x, y_m = f_(m−1) y_(m−1); F₁F₀ = [[0, 0], [0, 1]], F₀F₁ = [[1, 0], [0, 0]]; eval_i∘T∘single_j ≠ 0 off the diagonal only for value(j) = value(i) − 1 < value(i) | (a) and the Check correct; the hypothesis of §5.19(d) is met with the score value | C02 |
| 3.13 rises (sampled) | 12 random rises at the stage | (1 + t)P(src) = P(dst) and h·B(src) = B(dst) to 10^(−5000); log ratio = log(2α/(1 + t)^8) to N^(−298); t·d and u·d at most 0.3466 = (log 2)/2, inside [0.277, 0.934] and [0.137, 0.463]; 3/5 ≤ t/u ≤ 11/10 and (c) (in logarithms) in all | holds | none |
| 3.14, 3.15 (3.15 sampled) | the same rises | rate between 11/20 and 11/10 in all, largest 1.0000; rate + 3/A ≤ t/u; 1/8 ≤ β ≤ α; tail: (1 − A^(−38))(1 − N^(−138)) ≥ 1 − N^(−130) | holds | none |
| 3.16, 3.17 coder (headline) | 837 schedules: A ∈ {3, 4, 5}, K ∈ {5, …, 9}, every T with K/T ∈ [11/20, 11/10], bypass ∈ {1, 3, 5}, d ∈ {1, 2, 3}; control with ⌊rate·m⌋ at K = 7, T = 9, width 4 | 141,529 local inputs, 0 collisions of (send, step), liveness kept; 407,673 inputs (pass, j), 0 collisions of (assign, tail); tails ≤ width(d)·depth(d) and widths in [A, 4A] in all; control: tickets 0 and 3 both give (stamp, digit) = (0, 0), with ⌈·⌉ the digits are 0 and 3 | injective as stated; the rounding up is needed | none |
| 3.18 tiles (sampled) | 2000 random (K, T, field, τ, k); rate 1; the cube bound | ymid(τ) − knot_K(field, k) = ((rate·τ − k) + (rate − 1)/2)·field/K, 0 failures; (h/2 − row/2) + (field/2 − span/2) + side/2 = h/2 + field/2 − span; swing = cut/5 ≤ h·cut | (a)–(d) consistent with Geo/Tiles.lean lines 53–147 | none |
| 4.22 tones and scores (sampled) | weights; the separator rule | volume(i + 1)/volume(i) = s^500; 2d·T·s^500 < margin·span/2 reduces to 4du·s^400 < span², and 400·404²·N^500400·exp(−400·N^40) < 1; b = −1 lies below every left end (≥ −1/2); equality b = zmid(k) + row/2 = zmid(k + 1) − row/2 at adjacent cells | (a)–(d) hold; the routes use of a separator only its three properties | none |
| 5.24 blocks and steps (sampled) | the count | ((N^140 + 1)·4096)^4 ≤ 2^52·N^560; log₂ at most 4·5601 + 48 = 22,452 against log₂ A² = 40,000 | holds | none |
| 5.25 tape space (sampled) | 3000 random glyph pairs on (𝔽₂^16)³ | red(g)∘red(h) = 0 for all 308 pairs of cross 0 and all 1191 of cross 2, for none of the 1042 of cross 1 and none of the 459 of cross 3; red(g) idempotent with 2 fixed points; exponent 4cat + 48w + (marker − w) + spec = 4cat + 47w + marker + spec | holds; non-orthogonal glyphs are not apart | none |
| 5.26(e) lanes (headline) | the cylinder bijection from the axioms alone | inverse (y, k) ↦ write(a, k, y): read back k (k < m ≤ rank), wipe returns y, and write(a, read(a, x), wipe(a, x)) = x; target m = 2I ≤ rank; blank has no pending hue | the statement for every medium follows from the six axioms and the cardinality | none |
| 5.27 diamonds and fibres (sampled) | the fibre count; mix | lanes(s)/I = 2^(bits + 3cat − s_i), an integer since bits ≥ s_i + full_j − w ≥ s_i; read(a, mix(a, x, z)) = read(a, z), read(b, mix(a, x, z)) = read(b, x) | holds; matches Geo/Swap.lean lines 33–93 and Geo/Fibers.lean lines 23–67 | none |

For the sections outside the sample and untouched by the repair (0.28, 1.2, 2.8, 2.9, 3.14, 3.16, 4.19–4.21, 5.23) I relied on the first round's rows, all of which carry values, and re-read each statement, route and Check against them; the arithmetic I redid by hand (the valid environment d²s = 1 and εM^10 = 1; the zero-object Check 48·signal ≤ 2·signal/pop; 8·A^901·N^200 ≤ A^950; 2kε² = 2·A^306 against log 2 + A^47; the masses 2·2 = 4 and 2·2^47 = 2^48) agrees.

### Source sample

All fifteen sampled targets were read against the texts at commit 25d68c0; no locator is flagged as unverified in the package. The library is cited by file and declaration, which is what I checked.

| Target | Read | Result |
| --- | --- | --- |
| 0.29 | OAI26lib FW/Stencil.lean lines 17–22 (finite_peel) | the library has the weaker bound for subobjects; the README says so and proves the general form itself |
| 1.1 | Geo/Envelope.lean lines 14–19; Geo/Stage.lean lines 17–41; Geo/Hierarchy.lean lines 21–73; Housing/Basic.lean line 60 (margin) | same definitions and the same seven bounds |
| 1.4 | Geo/Defect.lean lines 19–116 | same statements and constants, the identity of the route included |
| 1.6 | Geo/Tuning.lean lines 21–127; OAI26TSF pp. 342–343 (OAI26TSF lines 17038–17084) | same statements; the manuscript's drop jh/2 + o(h) with j = 3 is on p. 343 as described |
| 1.7 | Geo/Freq.lean lines 79–137; Housing/Rate.lean lines 18–36; Geo/Occupancy.lean lines 17–93 | same; the library's product formula is for one fibre type, the README's dependent form follows by the cardinal product it cites |
| 2.11 | FW/Face.lean lines 19–157; FW/Ink.lean lines 17–100 | same hypotheses (fresh, non-fog, compatibility) and constants |
| 2.12 | FW/Stencil.lean lines 51–136; OAI26TSF Theorem 12.9 (p. 338), Lemma 12.12 and Definition 12.13 (p. 340) | (b) and (c) as in the library; (d) is said to be written here; the manuscript's lemma is described accurately and only compared |
| 2.30 | HX/Advance.lean lines 25–152; RankCircuits/HX/Factor.lean lines 158–161 | bijectivity, recursion and joint legality are there |
| 3.13 | Geo/Rise.lean lines 15–162; OAI26TSF p. 343 (lines 17085–17095) | same |
| 3.15 | Geo/Fraction.lean lines 21–135; OAI26TSF p. 343 (lines 17097–17105) | same; the library states β ≤ 1, the README the sharper β ≤ α, which is its beta_le |
| 3.18 | Geo/Tiles.lean lines 20–147 | same |
| 4.22 | Geo/Tone.lean lines 19–102; Geo/Score.lean lines 20–107 | same; (d) is said to be written here |
| 5.24 | Geo/Folio.lean lines 18–140 | same |
| 5.25 | Geo/Frames.lean lines 17–146; OAI26TSF Definition 12.14 (p. 342) | same; cat = d^0.45 against the manuscript's d^0.59 as the README says |
| 5.27 | Geo/Swap.lean lines 33–93; Geo/Fibers.lean lines 21–67 | same |

The claim that none of the files named contains `sorry` or an axiom: I searched the 45 library files the sections name (the 43 under Geo, FW, HX and Housing, XTR/Empirical.lean and RankCircuits/HX/Factor.lean) for `sorry`, `axiom` and `native_decide`: no occurrence. Printed pages of OAI26TSF agree with the page positions at pp. 338–343 (running heads read). Both cited works are in `sources.toml`.

### Library declarations opened at the pin

`Real.add_one_le_exp`, `Real.exp_le_exp` (an equivalence) and `Real.abs_exp_sub_one_sub_id_le` (needs |x| ≤ 1) in `Mathlib/Analysis/Complex/Exponential.lean`; `Real.exp_log` (needs 0 < x) in `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`; `one_add_mul_le_pow` (needs −2 ≤ a) in `Mathlib/Algebra/Order/Ring/Pow.lean`; `Finset.dens_le_dens`, `Finset.dens_le_one` (no nonemptiness needed), `Finset.dens_univ` (nonempty type), `Finset.dens_union_le`, `Finset.dens_map_equiv`, `Finset.card_mul_dens`, `Finset.dens_filter_add_dens_filter_not_eq_dens` in `Mathlib/Data/Finset/Density.lean`; `Finset.dens_biUnion`, `Finset.dens_biUnion_le` in `Mathlib/Algebra/BigOperators/Field.lean`; `Fintype.card_piFinset`, `Fintype.card_pi` in `Mathlib/Data/Fintype/BigOperators.lean`; `Finset.sum_range_id_mul_two` in `Mathlib/Algebra/BigOperators/Intervals.lean`; `Nat.ModEq.eq_of_abs_lt` in `Mathlib/Data/Nat/ModEq.lean`; `LinearMap.IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl` in `Mathlib/LinearAlgebra/Projection.lean`; `AddMonoidHom.toIntLinearMap` in `Mathlib/Algebra/Module/LinearMap/Defs.lean`; `Nat.card_congr`, `Nat.card_prod`, `Nat.card_pi` in `Mathlib/SetTheory/Cardinal/Finite.lean`. All exist with the hypotheses the README states. The product formula for frequencies, the packing inequality and the seven headline statements have no counterpart at the pins.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, accepted design on the board | yes: the laws of §§2.1–2.3 of the real-valued roadmap hold in a linearly ordered abelian group | |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open pull request head | yes: (b) rel(a, b) = val(a ⊔ b) − val(b), (d) triangle, (e) monotone in each argument | its §2.3 exists (valuations vanishing at ⊥), where 0.29 says it belongs |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes: Davenport's estimate for n ≥ 1, H ≥ 1 | |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open pull request head | yes: the knot formula for i < n | |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, design | yes: transfer and the quotation ★ | |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes, design | yes: spaces, plots, legal elements | |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes, design | yes: internal maps are legal; plots are internal families | |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes, design | yes: closure rules | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | yes: R_G, res multiplicative and monotone on moderate elements | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes, design | yes: (d) small types | |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design | yes: (a) [n] small for moderate n; (b) Σ_s c = res(card s)·c, also over a small I | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design | yes: (b)–(c) subobjects, dim monotone and modular | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design | yes: (c) dim(U ⊓ ker f) + dim f(U) = dim U | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, design | yes: (d) ⋁U ≤ W iff every U_i ≤ W, U legal | added by the repair |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, design | yes: (b), with the constant score every j ≠ i is covered; the maps f need not be legal | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, design | yes: (b) squares, (c) the three cost bounds; legality in n and f from 2.30 | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | modularity of the dimension for zones (heading read); the route itself cites §3.9(c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, design | yes: (a) D increasing in its first argument | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design | yes: (c) the modular law | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design | yes: (b) f(U ⊓ f⁻¹V) = f(U) ⊓ V; (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design | yes: (b) the laws of 2.8 for subobjects | |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design | yes: sums over the 49 slots | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, design | yes: (a) D(U, V) ≤ dim U | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design | yes: (c) U ≤ V with dim V ≤ dim U gives U = V | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design | yes: (c), and (d) D(f(U), V) = D(U, f⁻¹V) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design | yes: (a) injective iff kernel ⊥, dim f(U) = dim U | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, design | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, design | yes: (b) products, (c) eval_i∘single_i = id, eval_j∘single_i = 0 | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, design | yes: (c) dim ΠU = Σ dim U_i | |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes, design | yes: (c) [n] with its value map | |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes, design | yes: (c) proofs are legal | |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes, design | yes: (b) definitions by cases whose condition and branches are plots | |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design | yes: (a) [n] small for moderate n | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, design | yes: (b) Π, eval, single legal as functions of the arity | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, design | yes: length categories at a scale | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes, design | yes: (a) R⁻¹ and S∘R legal | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design | yes: (a) maps coded by graphs, equal when equal on X_⊤, composition and subtraction legal | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, design | (b) states that a bijective map has an inverse; the graph of the inverse is in its route | C02 |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, design | yes: (b)–(c) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, design | yes: (d) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, design | yes: (a) the recursion, (b)–(c) | |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open pull request head | yes: bound, cover, gap | |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes: strict hypothesis log #J < 2kε², one-sided conclusion | |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open pull request head | yes: uniqueness of the knot within w/(2n) | |

Prose citations resolved as well: SamplingFromExpandingNetsPartII §4.19(b) (the sampling theorem, open pull request head), HyperfiniteLengthCategoriesPartII §5.14 and §1.2 with its Check on the least scale, HyperfiniteLengthCategories §0.14, ActivationOfProjectedProducts §1.1(a) (an environment there is a number field with a scene, costs and a kit, as the README says).

The unsigned form of the length-category ids: this roadmap has sections 1.1, 1.2, 2.8, 3.13 and 3.14 of its own, numbers that also occur among the cited ids. I tested on a copy whether `HyperfiniteLengthCategoriesPartIII 3.13` on the *Needs:* line of 2.9 is read as this roadmap's 3.13: with 2.9 added to the needs of 3.13 in the copy the section check reports no cycle, while a genuine cycle (3.14 added to the needs of 3.13) is reported at once. So each id is read as the named roadmap's and no false internal edge arises.

The dependency check printed:

```text
depcheck: 153 roadmaps, 794 edges, 0 problem(s)
```

The section check printed:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 0 finding(s) against f69b32ec39c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward citation and no cycle. Every section has a *Needs:* line; the forward reference from 1.6 to 1.7(b) is listed and creates no cycle (1.7 needs 0.28 and two suppliers only).

### Duplication and ownership

Searched by object in every roadmap on main and at the open heads: the comparisons Up and Close, the cube obstruction, the 49-slot code, the two-register coder, the stencil inequality, a packing inequality for relative ranks, a product formula for frequencies, and the Lean names of this file: no match anywhere. Main has no folder of this name, so this is no second copy. The two planned statements are written as sections of this roadmap (0.28, 0.29), each with its sentence on where it belongs, and `additions.json` records both with this roadmap as supplier and no unit file, as the rule for an owner that is not on main asks; no `gap:` token and no "must provide" line remains. Section 2.30 follows the same rule for HyperfiniteLengthCategoriesPartIII §5.20(a), whose owner stays that roadmap (C01 is about how the scope section words this).

Overlap check: read SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters, SamplingFromExpandingNets, ActivationOfProjectedProductsPartIV; nothing shared (the stencils, stages, prisms and lexicographic scores of ActivationOfProjectedProductsPartIV §§1.1, 2.4, 3.9 and 3.12 are other objects: §3.12 there is a linear form on a compact set of lex-positive vectors).

### Completeness and principles

No route-specific shortcut (0.29 is for every isotone valuation in every linearly ordered abelian group, 2.12 for every scale and length category, 5.26(e) for every medium), no computational procedure (the coder is a pair of recurrences with injectivity and size statements), no sorry'd data, no `set_option`, no machine path, no pull-request number, no LaTeX delimiter in the four files. Every theorem carries its hypotheses and a locator; every layer ends with its dependencies. Every Check I evaluated is true and separates a wrong variant (truncated subtraction in 1.6, rounding down in 3.16, a dropped q(k) in 1.3, a dropped e-term in 0.29, 2-torsion in 2.12). `metadata.toml` has `topic = "math.CO"` with `core = true`, right for a roadmap of finite combinatorial constructions and their algebra.

The organisation is the roadmap's own. The source cited most is a collection of Lean files with no table of contents; the layers group its files by subject (prices; cubes; the one-bit step; retention and decoding; tapes), and inside each layer the order is forced by the *Needs:* lines (1.1 → 1.2 → 1.3 → 1.4 → 1.5 → 1.6; 2.8 → 2.9 → 2.10 → 2.11 → 2.12; 3.13 → … → 3.18; 4.19 → 4.20 → 4.21). The manuscript's Section 12 ("Flags on a graph with small variation along edges") does not map to the layers.

### Downstream use

The statements were taken from the Summary, from "Downstream consumers" and from the filed motivation.

Downstream use: the cube obstruction 2.12(c), which ObstructionToMixingPartIII applies to the cube of a running recipe, 6 clauses: scale, signature, length category, object → HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9; internal stage and scenes → 1.1, 2.8 with HyperfiniteLengthCategories §§2.4–2.5; the cube and its twelve conditions → 2.9; completions, drops, faces and inks → 2.10 (with 2.30) and 2.11; the stencil inequality → 0.29 and 2.12(a), (b), (d); the contradiction with an infinite pop → 2.10(a), 2.12(c). Not statable at the pins, as the module docstring says; no roadmap on main declares the carriers, so the docstring is right.

Downstream use: the one-bit step for a rise (ObstructionToMixingPartII and PartIII), 6 clauses: stage, shape, move → 1.1–1.3; price ratio and fog signal → 1.5(a), 1.6(c) (Lean); boxes and palette → 3.13–3.15; injectivity and the count of final states → 3.16, 3.17(c) (Lean); tiles, retention, regular suites and clearance → 3.18, 4.19–4.21 with ApproximateNashEquilibria §3.1; selection → 4.22(c). The Lean statements elaborate with the move, the bounds a, b < bypass and the index types in their signatures; no hidden hypothesis appeared.

Downstream use: lanes and fibres of a step, 5 clauses: tape space and lights → 5.23, 5.25; a medium with its six laws and its cardinality → 5.26, `TapeMedium`; boards and blocks → 2.8, 5.24; the lane count → 5.26(d)–(e), `TapeMedium.card_lanes`; the fibres and diamonds → 5.27.

### Copyright and scope

I set the README beside the sources at the fifteen sampled sections, at the six manuscript passages it compares (1.3, 1.5, 1.6, 2.12, 3.13 with 3.15, 5.25), and at the docstrings of `MixingStage` and `TapeMedium` against the library's Stage and Medium files. The library is formal code with few comments; the README's sentences are its own, and the longest run of words shared with a comment is two ("primary size", "phase positions"). The manuscript passages are described in the README's words; what is shared is formulas (J = ⌈I(1 + t)^(p+2)/(1 − u)^d⌉, 1 + t = P′/P) and the term "overflow rows".

Source independence: 23 passages compared with 2 sources, none shared; largest share OAI26lib, cited in all 30 locator paragraphs, against OAI26TSF in 9; contents compared with OAI26lib (a set of files, no table of contents) and with the contents of OAI26TSF Section 12: independent.

Research link: The README and OpenAI (2026), OAI26TSF §12.4 with OAI26lib FW/Stencil.lean, place the finite design and the cube obstruction under that collection's conditional formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; the line rests on both, and certifies none of those arithmetic results.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published and personal mathematics and of importance for the unrefereed openai/math development, which carries the prices, cube, coder and media; the general forms 0.29 and 2.12(d) are derived from it with complete routes. The field is mathematics; no author of the sources matches the package's author; Layers 0, 1 and 3–5 stand on pinned Mathlib carriers.

Filed text: 27 sections compared; departures: none. Board issue 41706, §§1–7, 8–12, 13–18, 19–22 and 23–27, are carried as 1.1–1.7, 2.8–2.12, 3.13–3.18, 4.19–4.22 and 5.23–5.27 with their statements, constants, quantifier orders and statuses (T1, definition, T1 (algebra)) as filed; the status "proved in the collection's Lean development" is kept and nothing is made conditional. Citations follow the filed ones to the names the texts have now (HLC-III §20(a) is HyperfiniteLengthCategoriesPartIII §5.20(a), and so on). Two filed citations are carried as sections of this roadmap by the rule for an owner that cannot supply: the environments and comparisons filed as SimultaneousArithmeticRealization §§1(a) and 3 (that roadmap is not in the merge order) are 0.28, and the addition filed for ContinuousRankLatticesAndFiltrationsPartIII §2.3 (still a pull request) is 0.29, with the filed bound of §12(a) kept as 2.12(a). In §10 the filed clause (b) is kept and "in the form of 2.30" is added; the route's exponents (pop^130 for the filed pop^129, pop^100 for pop^101) differ inside the route only. The end goal of the filed motivation opens the Summary. Beyond the filed text and reviewed above: 0.28 as a section, the binomial form of 0.29, 2.12(d), 2.30, 4.22(d), 5.26(e), 5.27(d), the Checks and the Lean file.

## Not verifiable

- The text of SimultaneousArithmeticRealization: the board holds its filed target (which numbers the two subjects §1 and §3 of its Layer 1) but no design text I could open, so the ids "§§1.1(a) and 1.3" in the sentence saying where 0.28 belongs are an expectation I could not check. No route depends on them.
- The texts of ObstructionToMixingPartII and ObstructionToMixingPartIII: only their filed targets are on the board, so the lists of sections they use (Downstream consumers) were compared with the filed scope paragraph, not with those roadmaps.
- The three length-category suppliers were read as accepted designs on the board, not as roadmaps in the content repository; a design's numbering can still move when it is packaged.
- The library was read as text and not built: that its proofs check, and what axioms they use, is not certified here. The search for `sorry` and `axiom` is a text search.
- The upper bound of 1.5(b) at k = 1 has less slack than my arithmetic resolves (about N^(−350) against N^(−298)); it rests on the two elementary inequalities of the route, not on the numerics.

Automatic checks set aside as false positives: the 64 notices that names such as `CountShape.dialP` occur nowhere in the pinned libraries (they are this roadmap's own, declared in `Suggested.lean`), and the four notices that the length-category roadmaps and SimultaneousArithmeticRealization are found nowhere (they are on the board, as said above).

## Source issues

- none

## For the human reviewers

- Licence: the stage, shape, register and medium definitions of `packages/ObstructionToMixing/Suggested.lean` follow, under other names, OAI26lib Geo/Stage.lean, Shape.lean, Engine.lean and Medium.lean; `sources.toml` records Apache-2.0 for that library. Attribution is yours to judge.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d808ba62fb79eaeb3fd9a25849caeaa1bf6aed3", "job": "REV-PKG-ObstructionToMixing~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
