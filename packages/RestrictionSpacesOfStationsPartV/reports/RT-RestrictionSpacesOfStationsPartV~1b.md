<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45859#issuecomment-8083087565 -->
Red team round 1 pass b (claude) of 9720dc0

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources (8 of the manuscripts at the Provenance locators, 12 statements of `R/Engine/Volume.lean` against 0.22 and 1.6), none shared beyond five consecutive words; largest share OAI26lib, 22 of 29 locator lines (the seven others are the manuscripts' in Provenance); contents compared with OAI26lib by the folders its locators name, its tree not being held: Layers 3 and 4 gather the Dock and the Lens and Compass files, Layers 1 and 2 cut across Engine, Deck, Probe and Basin, and the order is the one the needs lines force (1.1 → 1.2 → 1.6 → 2.7 → 2.8 → 3.10 → 4.17): independent.

**Research link:** the volume, berths and depths are the formal library's form of the local length and lattice options of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Definitions 16.5 and 16.9, used through RestrictionSpacesOfStationsPartVI toward the three end goals of the Summary; README Summary and Provenance, OAI26TSF pp. 439–441.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection) meets the published-mathematics test for OAI26lib, OAI26TSF and OAI26BSD, unrefereed; Layer 0 is the common form of that library's volume and clipping laws. Field: number theory. Personal mathematics: no cited author matches the pull request's author. Fit: Layer 0 rests on Mathlib; the rest awaits prisms and internal types.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines and Dependencies paragraphs cite the six family suppliers without a section sign, so the supplier edges to them are not read

   A reader of the merge order, and the tools that build it from the `*Needs:*` lines, cannot see that this roadmap depends on RestrictionSpacesOfStations, its Parts II, III and IV, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII: 103 of the 111 cross-roadmap citations on the needs lines (every one but the eight of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII) are written `Name 2.9`, with no sign, as the Conventions announce (*Citations of the family*, line 33). How I know that they are not read: the section check of this README names the roadmaps not on main that it resolved at an open head, and it names PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII only (output under *Verified sound*), although RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIII are open new-roadmap pull requests today and are cited on the needs lines of 1.1, 1.6, 2.9, 3.10, 3.12, 3.13, 3.14 and 3.16. Many of the unsigned ids are also ids of this roadmap (`RestrictionSpacesOfStationsPartIV 2.9` on the needs line of 2.9, `RestrictionSpacesOfStationsPartII 3.10` on that of 3.11, `RestrictionSpacesOfStationsPartIV 3.13` and `3.14` on that of 3.11, `RestrictionSpacesOfStations 1.5` and `1.6`), the case in which an id without a sign is taken for the roadmap's own or dropped. The reason the package gave for keeping the form (none of the six is an open pull request) no longer holds for two of them. The smallest repair: write every such citation with the roadmap's full name and the sign, on the needs lines and in the Dependencies paragraphs (`RestrictionSpacesOfStationsPartIV §2.9`; several sections of one roadmap as `RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 2.6, 2.9`), and replace the sentence of the Conventions that announces the unsigned form. Tested on the instance: with the sign, `RestrictionSpacesOfStations §1.5` on the needs line of 1.1 is a citation of the open roadmap and cannot be read as this roadmap's 1.5. The four suppliers that are still designs on the board (Parts II and IV, and the two hyperfinite roadmaps) will then be reported as not yet resolvable until they are opened; that is the true state of the dependency and is noted for the human reviewers below.

**Summary.** One finding (P2), three small corrections and two format notes. The mathematics of all 22 sections and the 7 Lean declarations was recomputed and no stated result was found false; the finding is about how the six family suppliers are cited on the needs lines.

## C01 — `weightedLength_comap_eq_map` is one library lemma applied term by term

Its two sides are the sums of w_c·log of `(comap (r c) (Y c)).relIndex (X c)` and of `(Y c).relIndex (map (r c) (X c))`, and Mathlib's `AddSubgroup.relIndex_comap` (`Mathlib/GroupTheory/Index.lean`: `relIndex (comap f H) K = relIndex H (map f K)`) identifies them summand by summand, the passage from submodules to additive subgroups being `Submodule.map_toAddSubgroup` and a definitional unfolding. As a statement of the acceptance file it asks an implementer for nothing beyond that lemma. Delete it from `Suggested.lean` (and its two mentions in the module docstring and in *Formal statements*); the README keeps 0.22(e) with its route.

## C02 — Several needs lines omit a supplier section that the statement itself names

No order changes, since each omitted section is reached through an earlier section, but a reader who takes a needs line as the list of what the section rests on is misled. Verified instances: 3.12 speaks of live slots (RestrictionSpacesOfStationsPartII §1.1), of fare and load (§1.2) and of the mode sep (§1.6), and lists none of the three; 3.14 uses live slots, fare and "p in the menu" and lists RestrictionSpacesOfStationsPartII §1.6 only; 1.4 and 1.5 use F2 and F4 (RestrictionSpacesOfStations §§1.5 and 1.7), listed by 1.1 alone. Add the sections named in each statement, or say in the Conventions that the scale facts F1–F5 and the vocabulary of slots are taken through 1.1 and 3.10.

## C03 — The Summary gives the volume the wrong weight

"The *volume* of two lands sums their lengths with the weight b(1/a − 1/b) of the cell [a, b]" (line 5) describes the measure of 1.3, not the volume: by 1.6 the density divides the length by freq_c·area, so the lengths enter with (1/a_i − 1/b_i)/([k:ℚ]·area), as the displayed formula of 1.6 says. At the mesh of ten cells of (1, 2) the two weights of the cell 0 are 0.071773 and 0.066967/([k:ℚ]·area). Write "with the weight 1/a − 1/b of the cell [a, b], divided by [k:ℚ]·area".

## N01 — In the route of 0.22(c) the last index is written [Z_c : W_c] although W ≤ Z is not assumed; it is [Z_c : W_c ∩ Z_c], the relative index the cited lemmas give.

## N02 — The Locators of 0.22 say that the laws of `R/Engine/Volume.lean` are "stated there at an atlas"; in the file `Link` is defined at an atlas and the volume laws (vol_add, vol_inf, vol_sup, vol_zero, Link.mono, vol_trim) are stated for the lands of a station, as the next sentence of the same paragraph says.

## Verified sound

Counts: 7 declarations read (2 definitions, 5 theorems); 22 sections read whole (0.22, 0.23, 1.1–1.6, 2.7–2.9, 3.10–3.16, 4.17–4.20), with the Conventions, Provenance, consumers, scope and supplier contracts; 57 Checks read against their sections, every numerical value in them recomputed; 111 supplier citations on needs lines checked against 41 distinct supplier sections, each opened; 15 manuscript locators verified (OAI26TSF §16.1, Definitions 16.5, 16.6, 16.9, Example 16.7, Theorem 16.10 with pages 436, 439, 441; OAI26BSD Definitions 3.33, 3.81, Theorem 3.34, the inequality after 3.81, pages 52, 53, 104, 105); 12 library declarations verified in the one library file held (`R/Engine/Volume.lean`); 23 Mathlib names opened at the pin.

**Headline theorems** (from the Summary): weighted lengths (0.22(a), (c), (e), (f)) and telescoping (0.23), stated in Lean; the floor (1.6(h)), clearing exponents (3.11), depths (3.13(d)), the node of a pairing (4.19(e)) and the existence of atlases (1.1(b)), each named in the module docstring as not statable with the missing carriers (prisms, lattices of a prism, station parameters, internal types and scales), none of which is in the pinned Mathlib or Tau Ceti (`TauCeti.Prism` and `TauCeti.MapFiber.Atlas` opened: other objects). No stand-in, no sorry'd data, no `set_option`, `theorem` throughout. One padding candidate (C01).

**Lean against README.** `weightedLength w X Y` is Σ_c w_c·log of `(X c).relIndex (Y c)` = [Y_c : X_c ∩ Y_c], the README's order of arguments; rings need not be commutative on either side; C is a `Fintype`. All binders are in the signatures (no section variables). `telescoping_geometricMesh`: `MonotoneOn f (Ioi 0)`, the hypothesis on e for the z with α ≤ exp((z+1)δ), a `finsum` over the set S(α, β), which is finite (z is bounded below by α < pt(z) and above by pt(z+1) < β), conclusion in `Icc 0 (2e)`: the README's statement.

**Adversarial pass** (statement; instance; values; result):

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.22(a), `weightedLength_add` | ℤ: 0 ≤ 2ℤ ≤ ℤ (not linked); 4ℤ ≤ 2ℤ ≤ ℤ, w = −1 | 0 + log 2 ≠ 0; −log 2 − log 2 = −log 4 | fails without linking, holds for every sign | none |
| 0.22(b) | X = 4ℤ, Y = 6ℤ | [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ] | holds | none |
| 0.22(c), `weightedLength_le_of_commensurable` | W = 4ℤ, X = 2ℤ, Y = Z = ℤ, w = ±1; W not inside Z: W = 2ℤ, Z = 3ℤ, X = 2ℤ, Y = 3ℤ | log 2 ≤ log 4; −0.693 > −1.386; log 2 ≤ log 2 | holds for w ≥ 0, fails for w < 0 | N01 |
| 0.22(d) | (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ) | log 2 = log 2; log 2 ≠ log 4 | hypothesis needed | none |
| 0.22(e), `weightedLength_comap_eq_map` | r = ×2, X = ℤ, Y = 4ℤ; r = 0, Y = 0 | log 2 = log 2; [X : X] = 1 = [0 : 0] | holds, one lemma | C01 |
| 0.22(f), `weightedDebt_add` | 2ℤ, 3ℤ, 4ℤ | debt(2ℤ, 3ℤ) = log[3ℤ:6ℤ] − log[2ℤ:6ℤ] = log 2 − log 3; debt(3ℤ, 4ℤ) = log 3 − log 4; sum log 2 − log 4 = −log 2 = debt(2ℤ, 4ℤ) = log 1 − log 2 | holds | none |
| 0.23, `telescoping_geometricMesh` | δ = (log 2)/10, (1.05, 1.9); α = β = 2^(3/10); α = β = 1.3; f = −log | 0.038546 ∈ [0, 0.138629]; 0.028919 ≤ 0.136711; 0 with S empty in both; −0.038546 | holds; monotonicity needed | none |
| 1.1(b), (c), (d) | p = 2, n = 1; μ = 1/100, b_i = 3/2, h = 1, 1.001, −1; n = 0 | bound 2.2127, err(3) = 0.259921 ≤ 0.367879 < err(2) = 0.414214; depths 150, 151, 0; 1 ≤ 1/0 = 0 false | as stated | none |
| 1.3(a), (b), (d) | p = 2, N = 10; band (0.9, 9.5) at N = 1; Fog(3, 3.8) | M = 0.717735 ∈ [0.693147, 0.742897]; 1.663505 > 1.386294; cells 6–8, 0.236389 ≤ 0.358867, 0.215320 ≤ 0.253355 | as stated | none |
| 1.3(c), last clause | layers j′ < j of one cell in Fog(x, y) and Fog(y, r) | p^j·a_i ≥ p·p^(j′)·a_i > p·x ≥ r against p^j·a_i < r | empty | none |
| 1.4(a), mass condition | counting measure on n points, f = 1/n, g = 0; H = ⌈v(G)⌉ | ∫f = 1, ∫g = 0; 1/H > v(G)^(−2) | condition needed; second example correctly excluded | none |
| 1.5(b), (e) | h < 0; b = min(h, x − 1/n) | pulse = 0, height 0; heights ≤ x − 1/n + 1/n² ≤ x | as stated | none |
| 1.6 formula, (f), (h) | chip (v, i), I hyperfinite | weight·len/(b_i·area) = (1/a_i − 1/b_i)·len/([k:ℚ]·area); #I·K_p·8β·[k:ℚ]·μ/(b_i·[k:ℚ]·#L·n²) = multiple·runs(K_p)·height(8β); log p·(bar²/log p)·2·bar | as stated | C03 |
| 2.7(b) Check | X = lat(X_j), Y = U²·lat(X_j), r = U | both terms (1/a_i − 1/b_i)·μ_c/area; with O both 0 | as stated | none |
| 2.9(a) | W(j, 8) ⊔ U^(4)·W(j, 2); W(j, 6) ⊓ raise(O^L) | p^j·O + U^(6β)·O; Fl ⊔ U^(2)·W(j, 4) by the modular law (Fl ≤ W(j, 6) for j ≤ K_p) | as stated | none |
| 2.9(b), (c) | bar = 1; bows (1.05, 1.9), (1.9, 3.8) | 2 ≤ 1 false; cells 1–8 in both fogs, 3.8 > 2.1 | as stated | none |
| 3.10 Checks | bands (3, 3.8), (0.55, 0.9) at p = 2, N = 10 | pitches 3.24901, 3.48220, 3.73213; cells 2–7 at lap −1, 0.574349 to 0.870551 | as stated | none |
| 3.11 | ℚ(i) at 2; ℚ(√−3) at 3; unramified | cl = 1, b_full = 3m; ⌈0.5⌉ = 1; 0 | as stated | none |
| 3.12(a) | gap formulas of Part IV §§4.16(d), 3.13(e) divided by b_i·[k:ℚ]·#L·n² | height·runs(m); fare·runs(m)/pitch; (diff/2)·runs(m)²/pitch; sign: smaller land first | as stated | none |
| 3.12(b) Check | band (3, 3.8) | 0.061934 against 0.070175, difference 0.008242 ≤ 0.047849 | as stated | none |
| 3.13(d) | band (1, 2), t = 1, e = n; e = 1 | dep(canon.twist n) = −res((log p)/2) ≤ −1/4; residue 0 at e = 1 | sign as stated | none |
| 3.14(a), (b), (d) | p = 3, j = 1, m = 2, n = 10; y = −d and x ↦ −x in (b) | score = 2·log 3/10 = 0.219722; tax ≤ e_j·x − d and tax ≤ d − e_j·x | as stated | none |
| 3.15(a), (b) | m = 2, k = 1, d = e_j; k > m | X_j² ∈ (p, U^(e_j)); hypothesis impossible; rim(i) ⊔ U^d·stock expands to raise(grid) | as stated | none |
| 3.16(b), (c) | twist e, e < 0; a′ = a.twist 1, A = 1 | p^(−e)·p^e = 1; \|1/p\| = p > 1 | as stated | none |
| 4.17, 4.18 | bands (1.05, 1.9), (2.1, 3.8); s = t | laps 0, 1; no fork with itself; 1 ∉ cut(x, y) iff (x, y) ≠ T | as stated | none |
| 4.19(d), (e) | t.t·n = 5, p^k = 2; p = 3, k = 1, band (1, 2) | j = 3, 5 ≤ 6; ν_t = t.t/6, 0.183102·s.t·t.t; index q^(n_K·e_k·m·m′) both ways through Part IV §2.8(b) | as stated | none |
| 4.20 | q = 0; h = 0 | order min(m, 1) = 1; springs kept | as stated | none |

**Supplier citations.** Every cited section exists and states what is used. "open head" is the head of the open pull request that adds the roadmap; "board design" is the roadmap's accepted design on the board, the only text of it there is.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | open head | yes | frames of a scene |
| 1.1 | RestrictionSpacesOfStations 1.5 | open head | yes | (b): 1/2 ≤ log p ≤ num(p) |
| 1.1 | RestrictionSpacesOfStations 1.7 | open head | yes | (c)–(d): scales, bar, n > 0, T⁴ ≺ n, area; the set is called primes there |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | fare, load, OK, OkLocal, diff, step with its bounds (d) |
| 1.1 | HyperfiniteLengthCategories 2.4 | board design | yes | germs and internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer of propositions and quantifiers |
| 1.1 | HyperfiniteLengthCategories 3.7 | board design | yes | ℝˢ, ℕˢ, ℤˢ with transferred arithmetic |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 1.2 | RestrictionSpacesOfStationsPartIV 1.1 | board design | yes | ind, len, gap, lanes, (c) additivity and #Λ, (d) gaps |
| 1.2 | RestrictionSpacesOfStationsPartIV 1.4 | board design | yes | F, ι, κ, ι(t)·L ⊆ L, steps (c) |
| 1.2 | RestrictionSpacesOfStationsPartIV 2.6 | board design | yes | O, lat, cut and inclusions |
| 1.2 | RestrictionSpacesOfStationsPartIV 2.9 | board design | yes | (a)–(c): index q^(k·d·n_K), the meet with U^d·O |
| 1.2 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer of propositions and quantifiers |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | board design | yes | (a)–(b): weights ≥ 0, internal measures, the fixed junk value of ∫ |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | open head | yes | bands 0 < a < b; b ≤ 2a comes from the stamp |
| 1.4 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer of propositions and quantifiers |
| 1.4 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps, hyperfinite types, internal cardinality |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (b): c ≼ 1 times =ₐ pair; used for tiny × moderate |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | board design | yes | (a)–(b): weights ≥ 0, internal measures, the fixed junk value of ∫ |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | board design | yes | (b) for slim μ and legal f, as 1.4 says |
| 1.5 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer of propositions and quantifiers |
| 1.5 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps, hyperfinite types, internal cardinality |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (b): c ≼ 1 times =ₐ pair; used for tiny × moderate |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (a)–(b): val, res, res = 0 off moderate, x ≈ val res x |
| 1.6 | RestrictionSpacesOfStations 1.7 | open head | yes | (c)–(d): scales, bar, n > 0, T⁴ ≺ n, area; the set is called primes there |
| 1.6 | RestrictionSpacesOfStationsPartIV 1.1 | board design | yes | ind, len, gap, lanes, (c) additivity and #Λ, (d) gaps |
| 1.6 | RestrictionSpacesOfStationsPartIV 2.9 | board design | yes | (a)–(c): index q^(k·d·n_K), the meet with U^d·O |
| 1.6 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps, hyperfinite types, internal cardinality |
| 1.6 | HyperfiniteLengthCategories 4.10 | board design | yes | internal maps are legal; opening clauses read |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 2.7 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer of propositions and quantifiers |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | fare, load, OK, OkLocal, diff, step with its bounds (d) |
| 2.8 | RestrictionSpacesOfStationsPartIV 1.4 | board design | yes | F, ι, κ, ι(t)·L ⊆ L, steps (c) |
| 2.8 | RestrictionSpacesOfStationsPartIV 4.15 | board design | yes | (a) lanes, (b) entries, (c) masts |
| 2.9 | RestrictionSpacesOfStations 1.5 | open head | yes | (b): 1/2 ≤ log p ≤ num(p) |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | d, slotCap, live slots, widths; (c) moderate at d |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | fare, load, OK, OkLocal, diff, step with its bounds (d) |
| 2.9 | RestrictionSpacesOfStationsPartIV 2.9 | board design | yes | (a)–(c): index q^(k·d·n_K), the meet with U^d·O |
| 2.9 | RestrictionSpacesOfStationsPartIV 4.15 | board design | yes | (a) lanes, (b) entries, (c) masts |
| 2.9 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps, hyperfinite types, internal cardinality |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 3.10 | RestrictionSpacesOfStations 1.6 | open head | yes | stamps, b ≤ 2a, m(n) = ⌈nt⌉, μ, ν, the order |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | d, slotCap, live slots, widths; (c) moderate at d |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.10 | RestrictionSpacesOfStationsPartIV 4.15 | board design | yes | (a) lanes, (b) entries, (c) masts |
| 3.10 | RestrictionSpacesOfStationsPartIV 4.16 | board design | yes | cabins, (a)–(d); steps for K Galois |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | fare, load, OK, OkLocal, diff, step with its bounds (d) |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | board design | yes | coherent, sepBill, ratioBill |
| 3.11 | RestrictionSpacesOfStationsPartIV 3.13 | board design | yes | (c) conductor bound, (d) index, (e) gap for K Galois |
| 3.11 | RestrictionSpacesOfStationsPartIV 3.14 | board design | yes | (a) clearing, (b) ratio lattice |
| 3.12 | RestrictionSpacesOfStations 1.6 | open head | yes | stamps, b ≤ 2a, m(n) = ⌈nt⌉, μ, ν, the order |
| 3.12 | RestrictionSpacesOfStationsPartIII 1.2 | open head | yes | (a) and (d), neither under a page |
| 3.12 | RestrictionSpacesOfStationsPartIV 1.1 | board design | yes | ind, len, gap, lanes, (c) additivity and #Λ, (d) gaps |
| 3.12 | RestrictionSpacesOfStationsPartIV 1.4 | board design | yes | F, ι, κ, ι(t)·L ⊆ L, steps (c) |
| 3.12 | RestrictionSpacesOfStationsPartIV 3.13 | board design | yes | (c) conductor bound, (d) index, (e) gap for K Galois |
| 3.12 | RestrictionSpacesOfStationsPartIV 4.16 | board design | yes | cabins, (a)–(d); steps for K Galois |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | d, slotCap, live slots, widths; (c) moderate at d |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | board design | yes | coherent, sepBill, ratioBill |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.2 | open head | yes | (a) and (d), neither under a page |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.6 | open head | yes | (d), for every slot and internal prime |
| 3.13 | RestrictionSpacesOfStationsPartIV 1.1 | board design | yes | ind, len, gap, lanes, (c) additivity and #Λ, (d) gaps |
| 3.13 | HyperfiniteLengthCategories 4.10 | board design | yes | internal maps are legal; opening clauses read |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (c)–(d): order of scales, moderate and tiny with closure laws |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | board design | yes | (b): mid with both gaps |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (a)–(b): val, res, res = 0 off moderate, x ≈ val res x |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.14 | RestrictionSpacesOfStationsPartIII 1.2 | open head | yes | (a) and (d), neither under a page |
| 3.14 | RestrictionSpacesOfStationsPartIV 3.14 | board design | yes | (a) clearing, (b) ratio lattice |
| 3.14 | RestrictionSpacesOfStationsPartIV 4.16 | board design | yes | cabins, (a)–(d); steps for K Galois |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (b): c ≼ 1 times =ₐ pair; used for tiny × moderate |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.2 | board design | yes | (c): z ∈ (x, y) gives z^k ∈ (x^n, y^m) for n + m ≤ k + 1 |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.3 | board design | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n) |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.5 | board design | yes | clean elements, I(x), (c)–(d) |
| 3.15 | RestrictionSpacesOfStationsPartIV 2.9 | board design | yes | (a)–(c): index q^(k·d·n_K), the meet with U^d·O |
| 3.15 | RestrictionSpacesOfStationsPartIV 4.16 | board design | yes | cabins, (a)–(d); steps for K Galois |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | fare, load, OK, OkLocal, diff, step with its bounds (d) |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | permit as an internal predicate; Pairing(s, t, p, k) |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | board design | yes | coherent, sepBill, ratioBill |
| 3.16 | RestrictionSpacesOfStationsPartIII 1.2 | open head | yes | (a) and (d), neither under a page |
| 3.16 | RestrictionSpacesOfStationsPartIV 4.17 | board design | yes | realisations, (a)–(e); (e) under PrismAPI |
| 3.16 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer of propositions and quantifiers |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | permit as an internal predicate; Pairing(s, t, p, k) |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.6 | board design | yes | O, lat, cut and inclusions |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.7 | board design | yes | forks, focus, (b) CRT, (c) distinct shifts |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.8 | board design | yes | (a): the three clauses used in 4.18 |
| 4.17 | RestrictionSpacesOfStationsPartIV 5.18 | board design | yes | (a)–(c), five clauses of (c) for j_X < j_Y |
| 4.18 | RestrictionSpacesOfStationsPartIV 2.7 | board design | yes | forks, focus, (b) CRT, (c) distinct shifts |
| 4.18 | RestrictionSpacesOfStationsPartIV 2.8 | board design | yes | (a): the three clauses used in 4.18 |
| 4.18 | RestrictionSpacesOfStationsPartIV 5.18 | board design | yes | (a)–(c), five clauses of (c) for j_X < j_Y |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | d, slotCap, live slots, widths; (c) moderate at d |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | fare, load, OK, OkLocal, diff, step with its bounds (d) |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | permit as an internal predicate; Pairing(s, t, p, k) |
| 4.19 | RestrictionSpacesOfStationsPartIV 1.3 | board design | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n) |
| 4.19 | RestrictionSpacesOfStationsPartIV 5.18 | board design | yes | (a)–(c), five clauses of (c) for j_X < j_Y |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | (b): c ≼ 1 times =ₐ pair; used for tiny × moderate |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (a)–(b): val, res, res = 0 off moderate, x ≈ val res x |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | board design | yes | tensor units, UniversalOrder, spin |
| 4.20 | RestrictionSpacesOfStationsPartIV 5.21 | board design | yes | trim, whirl, springs, (a)–(c) |

PressureLawsAndTaggedPacketsPartIV §3.7 (prose citation in 1.1): opened at its open head; its route names meshes (step 1, err = p^(1/N) − 1), panes and scanners (step 2) and its scope says they are not stated there, as 1.1 and the Boundaries say.

**Dependency check** (output):

    depcheck: 141 roadmaps, 704 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. This roadmap is at line 625 of the merge order, after its eight suppliers.

**Section check** (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)
    sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Its first line is the witness of R01.

**Ownership and duplication.** Weighted sums of logarithms of relative indices, meshes of the shell, atlases, lands, berths: searched in the pinned Mathlib and Tau Ceti (no `Real.log` of a `relIndex` in either), no owner found; the one-module calculus is cited from RestrictionSpacesOfStationsPartIV §1.1. Ownership against the open pull requests was checked through the closest-roadmap lists and the heads of the family's open roadmaps, not by a search of all open heads. `additions.json` is empty and the pull request changes only this package's folder; 1.4(a), which belongs with HyperfiniteLengthCategoriesPartII §4.11(b), is stated here with a sentence saying so, that roadmap not being on main. No gap, no pull-request number, no machine path in README or Lean file.

**Consumers.** The sections RestrictionSpacesOfStationsPartVI's design cites of this roadmap (1.1–1.6, 2.7–2.9, 3.10, 3.12–3.16, 4.17–4.20) are those the consumer line lists; the five InterpolationAtRetainedPlaces packages exist on the board.

Filed text: 27 sections compared (Scope, statuses, owned elsewhere, Conventions, §§1–21, why it matters, known sources); departures: none. The filed needs line of §1 cites PressureLawsAndTaggedPacketsPartIV for meshes, panes and len; that roadmap states none of them as a target, so they are defined in 1.1 and len is cited from RestrictionSpacesOfStationsPartIV §1.1, where the filed text of board issue 41564 also places it (its "Part IV §1"): stated here, not re-pointed. Statuses are carried as filed; 0.22 and 0.23, added beyond the filed text, carry T1 alone.

## Not verifiable

- The locators into OAI26lib other than `R/Engine/Volume.lean`: the worker holds the text of that one file only, so the declaration names listed for the other 40 or so files (Atlas, Pulse, Measure, Mass, Land, Rod, the Deck, Dock, Lens, Compass and Probe files, Basin) were not opened.
- The filed status "proved in the collection's Lean development": no `sorry`, axiom or `native_decide` in `R/Engine/Volume.lean`; nothing was built and the other files were not read.
- The statements of the four suppliers that are board designs can change before they are opened; they were checked as they stand.
- No Lean was run in this pass; the elaborated signatures supplied with the job were compared with the README.

## Source issues

- none

Source independence: 20 passages compared with 3 sources (8 of the manuscripts at the Provenance locators, 12 statements of `R/Engine/Volume.lean` against 0.22 and 1.6), none shared beyond five consecutive words; largest share OAI26lib, 22 of 29 locator lines (the seven others are the manuscripts' in Provenance); contents compared with OAI26lib by the folders its locators name, its tree not being held: Layers 3 and 4 gather the Dock and the Lens and Compass files, Layers 1 and 2 cut across Engine, Deck, Probe and Basin, and the order is the one the needs lines force (1.1 → 1.2 → 1.6 → 2.7 → 2.8 → 3.10 → 4.17): independent.
Research link: the volume, berths and depths are the formal library's form of the local length and lattice options of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Definitions 16.5 and 16.9, used through RestrictionSpacesOfStationsPartVI toward the three end goals of the Summary; README Summary and Provenance, OAI26TSF pp. 439–441.
Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection) meets the published-mathematics test for OAI26lib, OAI26TSF and OAI26BSD, unrefereed; Layer 0 is the common form of that library's volume and clipping laws. Field: number theory. Personal mathematics: no cited author matches the pull request's author. Fit: Layer 0 rests on Mathlib; the rest awaits prisms and internal types.

## For the human reviewers

- Four suppliers (RestrictionSpacesOfStationsPartII and PartIV, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII) exist only as designs on the board; this package cites their sections 92 times on its needs lines, which their packages may still renumber.
- Licence: the three sources are machine-written, unrefereed texts of the repository openai/math (Apache-2.0 by the filed text of board issue 41564); only one library file was held, so the library's wording was compared for that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9720dc088f129441fe7bc66693f24bbd32a63f07", "job": "RT-RestrictionSpacesOfStationsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
