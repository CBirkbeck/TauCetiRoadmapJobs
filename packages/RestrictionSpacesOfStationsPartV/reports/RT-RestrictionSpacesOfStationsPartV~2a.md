<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45859#issuecomment-8084887925 -->
Red team round 2 pass a (claude) of 6373467

Verdict: needs_changes

**Source independence:** 19 passages compared with 3 sources (the seven comparison lines of the Provenance and the Summary's sentence on the volume with OAI26TSF at Definitions 16.5, 16.6, 16.9 and Example 16.7 and with OAI26BSD at Definition 3.33, Theorem 3.34 and the text after Definition 3.81; the statements of 0.22 and 1.6(a)–(e), (h) and the docstrings of the Lean file with the twelve declarations of OAI26lib R/Engine/Volume.lean); none shares a sentence, the longest shared run being the six tokens of a noun phrase with its symbol in item 5 of the Provenance (OAI26BSD line 5187); largest share OAI26lib, 22 of 22 Locators lines (the manuscripts carry the 7 lines of the Provenance); contents compared with the folders of OAI26lib as the Locators name them, its tree not being held: Layers 1 and 2 cut across Engine, Deck, Probe and Basin, Layer 3 gathers Dock, Layer 4 Lens and Compass, Layer 0 has no counterpart, and the order is the one the needs lines force (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 4.19 needs 3.14 and 4.18): independent. Only one of the library's files could be read (see Not verifiable and the last section).

**Research link:** Lands, volumes, berths and depths are the formal library's form of the local length and lattice options of OpenAI (2026), OAI26TSF Definitions 16.5 and 16.9 and OAI26BSD Definition 3.33, used toward zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Tate–Shafarevich groups; README Summary and Provenance, manuscripts read there.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for Layers 1–4, carried by openai/math (lean/OAI, commit 25d68c0, unrefereed; one file read). Field: number theory. No cited author matches the pull request's author. Layer 0 rests on pinned Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 3.14 says that p^(−1)·lat ⊄ lat for a canonical mode, which is false for a cabin of order 0

   A reader who uses the Check as the negative control of 3.14(b) is told that the conclusion p^x·P_X(a) ⊆ P_X(a) fails at x = −1 for every cabin, and it does not. In the Check "Ratio modes pay no tax" (line 603): "For a canonical mode at y = 0 it reads p^x·P ⊆ P for x ≥ m, and fails at x = −1: p^(−1)·lat ⊄ lat." Statement (b) is for a cabin X = (j, m) with m any natural number, and for m = 0 the code is 1 and lat(1) = F (RestrictionSpacesOfStationsPartIV §§2.6(a) and 4.16(b), read at its open head: "m_X = 0: c_X = 1, g_X = F, and every lattice containing g_X is F"), so p^(−1)·lat = F ⊆ lat. The order 0 is not exotic here: it is the order of every room at a chip the slot does not light (3.10). For m ≥ 1 the sentence is true: p acts on lat(X_j^m) with the positive step m·n_K·p^(−j)·log p (RestrictionSpacesOfStationsPartIV §4.16(d)), so p·lat is strictly inside lat and p^(−1)·lat strictly contains it. The other Checks that turn on the order say so (4.17: "with m_s(n) > 0"; 4.18: "of positive orders"; 4.20: "with m_s(n) ≥ 1"). The smallest repair is the proviso in that sentence: "For a canonical mode of a cabin of order m ≥ 1, at y = 0, it reads p^x·P ⊆ P for x ≥ m, and fails at x = −1: p^(−1)·lat ⊄ lat, p acting on lat with a positive step (RestrictionSpacesOfStationsPartIV §4.16(d)); at m = 0, lat = F and the inclusion holds for every x." Tested on the refuting instance: at m = 0 the repaired sentence asserts the inclusion, which holds; at m = 1, gap(p·lat, lat) = n_K·p^(−j)·log p > 0.

**Summary.** Second round. Every finding, small correction and format note of the two first-round passes is repaired at this head, and no repair introduced an error. The full pass was run again: the 22 sections, their routes and 57 Checks, the 5 Lean declarations and every supplier citation at its current head. One new finding (P2): a Check of 3.14 asserts a non-inclusion that is false for a cabin of order 0. Two small corrections and one format note, none blocking.

Source independence: 19 passages compared with 3 sources (the seven comparison lines of the Provenance and the Summary's sentence on the volume with OAI26TSF at Definitions 16.5, 16.6, 16.9 and Example 16.7 and with OAI26BSD at Definition 3.33, Theorem 3.34 and the text after Definition 3.81; the statements of 0.22 and 1.6(a)–(e), (h) and the docstrings of the Lean file with the twelve declarations of OAI26lib R/Engine/Volume.lean); none shares a sentence, the longest shared run being the six tokens of a noun phrase with its symbol in item 5 of the Provenance (OAI26BSD line 5187); largest share OAI26lib, 22 of 22 Locators lines (the manuscripts carry the 7 lines of the Provenance); contents compared with the folders of OAI26lib as the Locators name them, its tree not being held: Layers 1 and 2 cut across Engine, Deck, Probe and Basin, Layer 3 gathers Dock, Layer 4 Lens and Compass, Layer 0 has no counterpart, and the order is the one the needs lines force (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 4.19 needs 3.14 and 4.18): independent. Only one of the library's files could be read (see Not verifiable and the last section).

Research link: Lands, volumes, berths and depths are the formal library's form of the local length and lattice options of OpenAI (2026), OAI26TSF Definitions 16.5 and 16.9 and OAI26BSD Definition 3.33, used toward zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Tate–Shafarevich groups; README Summary and Provenance, manuscripts read there.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for Layers 1–4, carried by openai/math (lean/OAI, commit 25d68c0, unrefereed; one file read). Field: number theory. No cited author matches the pull request's author. Layer 0 rests on pinned Mathlib.

## The first round's remarks at this head

| remark | state | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2), and pass b, C03: the Summary gave the volume the weight b(1/a − 1/b) | repaired | Summary, second paragraph (line 5): "sums their lengths, the length at a chip of the cell [a, b] with the weight 1/a − 1/b, divided by [k:ℚ]·area". Recomputed at p = 2, N = 10: 1 − 2^(−0.1) = 0.066967 at the cell 0 and 2^(−0.9) − 1/2 = 0.035887 at the cell 9, the coefficients of the displayed formula of 1.6; the measure's weight err = 0.071773 now appears only in 1.3. |
| pass b, F01 (P2): the family suppliers were cited without a section sign | partly repaired; the rest is settled by a reason that holds | RestrictionSpacesOfStations, its Parts III and IV are signed on all 22 needs lines and in the four Dependencies paragraphs (no unsigned id of the three remains), and the section check now reads them at their open heads (output below). RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII keep the form `Name id`, one id after each name. The repair's reason is right: none of the three is on main or in an open pull request (they are designs on the board, at lines 623, 528 and 526 of the merge order), and a signed citation of them is reported as a name no roadmap has. I checked that nothing is lost meanwhile: the roadmap-level edges to the three are declared by the needs lines and by the three "From" headings of the supplier contracts, the dependency check reports no problem, and the section check reports no cycle, so the unsigned ids are not read as this roadmap's own (1.1 would otherwise need 1.2 and 1.2 need 1.1). Not raised again; one line for the human reviewers. |
| pass a, C01, and pass b, C01: `weightedLength_comap_eq_map` is one library lemma | repaired | absent from `Suggested.lean`; "Formal statements" (line 49) says that 0.22(e) is `AddSubgroup.relIndex_comap` applied to each summand and is stated in the README only. |
| pass a, C02: 0.23 stated in Lean though not a headline | repaired | `telescoping_geometricMesh` is absent; the Summary's first bullet now states the additivity of debts that `weightedDebt_add` states. |
| pass a, C03: b ≤ 2a attributed to the wrong roadmap | repaired | "Slots and their numbers" (line 43): the band 0 < a < b cites PressureLawsAndTaggedPackets, Conventions, and b ≤ 2a stands with RestrictionSpacesOfStations §1.6, which has it ("A *stamp* is a band (a, b) with a thickness t > 0 and b ≤ 2a", read at its open head). |
| pass a, C04, and pass b, N02: "stated there at an atlas" | repaired | Locators of 0.22 (line 89): "stated there at a station"; OAI26lib line 32 has the station parameters as the variable of the six lemmas. |
| pass b, N01: [Z_c : W_c] in the route of 0.22(c) | repaired | line 82: "[Z_c : X_c ∩ Z_c] ≤ [Z_c : W_c ∩ Z_c]". |
| pass a, N01 and N02; pass b, C02: needs lines omitting sections that the statement or a Check uses | repaired | 2.7 lists RestrictionSpacesOfStationsPartIV §§2.9 and 4.16; 4.18 lists §§1.2 and 1.3; 2.9 lists 1.1 and 1.2; 3.10 lists 1.2; 3.12 and 3.14 list RestrictionSpacesOfStationsPartII 1.1, 1.2 and 1.6; 1.4 and 1.5 list RestrictionSpacesOfStations §1.7. All 20 Dependencies entries equal their needs lines item for item (compared mechanically), and no needs line of a section names a later section of this roadmap. |

No repair introduced a false statement. The one place where the repair is incomplete is C01 below (three usage lists of the supplier contracts).

## C01 — Three usage lists of the supplier contracts do not agree with the needs lines

The parentheses after each entry of "Exact supplier contracts" say which sections use it, and a reader who checks an entry against the sections is sent to the wrong places in three of them. Compared mechanically with the 22 needs lines: the entry of PressureLawsAndTaggedPackets, Conventions (line 855) lists 3.10, whose needs line does not cite it (3.10 takes its bands through RestrictionSpacesOfStations §1.6); the entry of RestrictionSpacesOfStationsPartIV §1.5 (line 888) lists 4.17, whose needs line cites §§2.6, 2.7, 2.8 and 5.18 only; and the entry of HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 1.4(b) (line 907) lists 1.4, 1.5, 3.13 and 3.14, while the needs lines of 1.1, 1.6, 2.9, 3.10, 3.12 and 4.19 cite §1.1 or §1.2 as well. Every other entry agrees. For 4.17 the entry is the better witness: its route uses I(x) and clean elements, which are RestrictionSpacesOfStationsPartIV §1.5, so the needs line of 4.17 (and its Dependencies entry) would gain that section; the other two are corrected in the parentheses. No edge of the merge order changes, each supplier being on those lines already.

## C02 — The letter T has two meanings, and the list of letters with several uses omits it

In (F4) of the Conventions (line 41), "T⁴ ≺_v(sharp) n and 1 ≺_v(sharp) T", T is the hypernatural setting of a station (RestrictionSpacesOfStations §1.7(c): "n, T ∈ ℕˢ with 1 ≺_v(sharp) T and T⁴ ≺_v(sharp) n"), while everywhere else T is the ring R ⊗ O_K of a prism. The paragraph "Words with other meanings" says "Three letters have several uses" and names R, J and h. A reader of (F4) who knows only the ring cannot parse the fact. Say in (F4) that T is the setting of RestrictionSpacesOfStations §1.7(c), and add it to that list.

## N01 The supplier contract of RestrictionSpacesOfStations §1.7 (line 866) and the Standing hypotheses speak of "the menu"; that section calls the set primes, and "menu" is the word of the family's later parts. One clause ("the menu, the set primes of that section") would let a reader find it.

## Verified sound

**Counts.** Declarations read: 5 of 5 (2 definitions, 3 theorems). README targets read: 22 sections of 22 with every clause, route and Check, and the Conventions, Provenance, consumers, scope and supplier contracts (915 lines). Locators verified: 11 into the manuscripts, each against the running head of its page (OAI26TSF §16.1 p. 436; Definitions 16.5 and 16.6, the text after 16.5 and Example 16.7 p. 439; Definition 16.9 and Theorem 16.10 p. 441; OAI26BSD Definition 3.33 p. 52; Theorem 3.34 p. 53; Definition 3.81 p. 104; the inequality after it p. 105, OAI26BSD lines 5188–5189), and 12 declaration names of OAI26lib R/Engine/Volume.lean (lines 36–116; no `sorry`, axiom or `native_decide` in the file). Checks tested: 57 of 57; 56 hold, one is S01. Sibling citations checked: 141 items of needs lines, 41 distinct sections (table below). Pinned declarations opened this round: 14 of Mathlib (`AddSubgroup.Commensurable` and its `equivalence` in Mathlib/GroupTheory/Commensurable.lean; `relIndex`, `relIndex_comap`, `relIndex_map_map_of_injective`, `relIndex_mul_relIndex`, `inf_relIndex_right`, `relIndex_sup_left`, `relIndex_le_of_le_left`, `relIndex_le_of_le_right`, `relIndex_ne_zero_trans` in Mathlib/GroupTheory/Index.lean; `NumberField.Embeddings.card`; `PadicComplex.isAlgClosed`; `IsLocalization.linearMap_compatibleSMul`; the other names of the needs lines were opened in the first round and no repair added one) and `TauCeti.Prism` of Tau Ceti.

**Headline theorems.** The Summary lists four. Weighted lengths (0.22): stated in Lean by `weightedLength`, `weightedDebt`, `weightedLength_add`, `weightedLength_le_of_commensurable`, `weightedDebt_add`; the pull-back law is one library lemma and is rightly left to the README. The floor (1.6(h)), clearing exponents and depths (3.11, 3.13(d)) and the node of a pairing (4.19(e)): named in the module docstring as not statable, with the missing carriers (prisms, the lattices of a prism, station parameters, internal types and scales), none of which is in the pinned Mathlib or Tau Ceti. No stand-in, no sorry'd definition, no `set_option`, `theorem` throughout, no padding: none of the three theorems follows by one tactic or one library lemma (each needs the sum over the family, the tower or monotonicity of indices and the logarithm of a product, and `weightedDebt_add` the passage through X + Y + Z).

**Lean against README.** The elaborated types recorded for the five declarations carry every binder (`Fintype C`, the ring, group and module instances, the commensurability and order hypotheses, `0 ≤ w c` for (c)); there are no section variables. `(X c).toAddSubgroup.relIndex (Y c).toAddSubgroup` is [Y_c : X_c ∩ Y_c], the README's index, and `AddSubgroup.Commensurable` is both relative indices nonzero, the README's linking. I ran no Lean.

**Adversarial pass** (instances of this round; the first round's are not repeated).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `weightedLength_add`, 0.22(a) | C empty; ℤ²: 2ℤ ⊕ 2ℤ ≤ ℤ ⊕ 2ℤ ≤ ℤ², w = 1 and w = −3 | 0 + 0 = 0; log 2 + log 2 = log 4 = 1.386294; −3·log 2 − 3·log 2 = −3·log 4 | true for every sign | none |
| `weightedLength_le_of_commensurable`, 0.22(c) | Y = 0; two components with weights (2, 0), W = (4ℤ, 0), X = (2ℤ, ℤ), Y = Z = (ℤ, ℤ), where W ⇄ Z fails in the second | log 1 = 0 ≤ vol(W, Z); the second pair is excluded by the hypothesis although its weight is 0 | true as stated; [Y : X ∩ Y] cannot be infinite under the hypotheses, as X ∩ Z ⊇ W ∩ Z | none |
| `weightedDebt_add`, 0.22(f) | ℤ: X = 6ℤ, Y = 4ℤ, Z = 10ℤ | (log 3 − log 2) + (log 2 − log 5) = 0.405465 − 0.916291 = −0.510826 = log 3 − log 5 = debt(6ℤ, 10ℤ) | true | none |
| 0.22(b), (d), (e), route of (f) | re-derived: Y/(X ∩ Y) ≅ (X + Y)/X; (Y ∩ E)/(X ∩ E) → Y/X is injective, and onto when Y ≤ X + E; X/(X ∩ r⁻¹Y) ≅ rX/(rX ∩ Y); [V : X]/[V : Y] = [Y : X ∩ Y]/[X : X ∩ Y] for V = X + Y + Z | identities of indices, infinite cases included | true | none |
| 0.23 | δ = (log 3)/4, (α, β) = (1.2, 3.3), f = log and −1/x; α = β not a mesh point | S = {1, 2, 3}; 1.011601 − 0.823959 = 0.187642 ∈ [0, 0.549306]; 0.530303 − 0.426502 = 0.103801 ≤ 0.526790; S empty and e ≥ 0 from the increment at z_α − 1 | true | none |
| 1.1(c), (d) | b < 0 in the beat; x = 0 in step | ⌈x⌉ ≥ x for every real x, so 2bn·b_i ≤ 8·beat·μ also for b < 0; runs(step(p, 0)) = 0 ∈ [0, 1/n] | true | none |
| 1.3(b), (c) | two layers of one cell in a band with β ≤ p·α; Fog(y, r) ∩ Fog(x, y) at p = 2, N = 10 with (x, y, r) = (1.05, 1.9, 2.1) and (0.99, 1.9, 2.2) | p^j·a_i > α and p^(j+1)·b_i < β ≤ p·α give p^j·b_i < α < p^j·a_i, impossible; first triple: Fog(1.9, 2.1) is empty (2·b_0 = 2.1435 > 2.1); second triple, r > x·p = 1.98: the cell 0 lies in both fogs (laps 0 and 1) | true; r ≤ x·p needed | none |
| 1.4(a), (c); 1.5(b)–(e) | re-derived: ∫f − ∫g ≤ mass·(f − g)(i′); ⌈x⌉ ≤ d iff x ≤ d for every real x; a = least height, a′ = (1 + dust)·greatest height; b = min(h, x − 1/n) and b = max(h, 0, x) | a·n·freq_c ≤ d(c)·tick_c ≤ a′·n·lo_c; heights in [b, b + 1/n²] ⊆ (−∞, x] for n ≥ 1 | true | none |
| 1.6 definition, (d), (f), (h) | weight × density at a chip; [Y : X] ≤ [X + O : X] = [O : X ∩ O] ≤ [O : Fl] | (err/[k:ℚ])·len/(b_i·area) = (1/a_i − 1/b_i)·len/([k:ℚ]·area); #I·K_p·8β·[k:ℚ]·μ/(b_i·[k:ℚ]·#L·n²) = multiple·runs(K_p)·height(8β); log p·(bar²/log p)·2·bar | true | none |
| 2.8, 2.9 | raise under a pen; W(j, 6) ⊓ raise(O^L); bow(a, b)·bow(a, b′); prune off the flag | r(U^(2)·K) = U^(2)·r(K); Fl ⊔ (W(j, 6) ⊓ U^(2)·O^L) = Fl ⊔ U^(2)·W(j, 4) with Fl ≤ W(j, 6) for j ≤ K_p; the smaller of two laps serves both fogs; len(K_c, 0) = log 1 = 0 | true | none |
| 3.10, 3.11 | a chip lit by s and not by t ≤ s; modes with shape canon ≤ a ≤ ratio | the room of t has order 0, which divides every cabin (RestrictionSpacesOfStationsPartIV §4.16); p^(shift)·B(canon) ≤ B(a) ≤ p^(shift)·B(ratio) ≤ p^(shift − b_full)·plain | true | none |
| 3.12 | the three Δ formulas from the steps m·n_K·μ, m·n_K·p^(−j)·log p and the gap m²·n_K·p^(−j)·diffLog/2; ∫alt at the band (1.05, 1.9), p = 2, N = 10; e < 0 | height·runs, fare·runs/pitch, (diff/2)·runs²/pitch; 0.397146 against 0.426065, difference 0.028919 ≤ 2·err/1.05 = 0.136711; Δ(p^e·B, B) < 0 for e < 0, as p^e·B is then the larger | true | none |
| 3.13, 3.14 | tax ≤ e_j·x − d and tax ≤ d − e_j·x from (b) at (x, −d) and (−x, d); score(tempo·e) with the clamped shift min(lap, J); the constants of (f); the Check of (b) at m = 0 and m = 1 | e·e_j·μ_c·p^j·b_i/(b_i·n) = e·log p/n whatever the clamp, pitch and tempo using the same shift; 2·bar·s.b + s.t·log p + 2 ≤ bar·(2·s.b + s.t·log p + 2) < bar²; lat = F at m = 0, step n_K·p^(−j)·log p > 0 at m = 1 | statements true; the Check false at m = 0 | S01 |
| 3.15(b), (d) | rim(i) ⊔ U^d·stock; the third clause of (d) at a lit chip | Fl + U^d·Fl + U^(2)·(p^i·O + U^(4)·O + U^d·O) = raise(grid(i, d, O^L)); for x = u + γ with u ∈ U^(2)·grid(O), γ ∈ ghost and x ∈ Fl + U^(2)·O: γ = γ′ + (an element of ghost ∩ U^(2)·O = U^(2)·(ghost ∩ O) ⊆ U^(2)·C(i, d)) with γ′ ∈ Fl, using Fl ≤ U^(8)·plain(s) | true | none |
| 3.16 | Visa(s, a, a′, 0); the product law; the passage to t ≤ s | the pen 0 has the note 0 and sends B_s(a) to 0; p^(a − a″)·A·A′ = (p^(a′ − a″)·A)·(p^(a − a′)·A′), the scalar family commuting; r sends B_s(a) ⊔ ghost(t) into B_s(a′) ⊔ ghost(t) ≤ B_t(a′) | true | none |
| 4.17–4.20 | the five clauses of RestrictionSpacesOfStationsPartIV §5.18(c) with e = e_(j+k), f = p^k, n = j; Fl ≤ U^(8)·joint; polaris(s, t) − polaris(s′, t′) | d + e·m_s ≤ e·m_t; e·p^k = e_j; p^(m_s + j)·lat_t ⊆ slit(t, s) ⊆ p^(max(m_s − j, 0))·lat_t; p^(K_p)·O ≤ p^(K_p)·joint ≤ U^(8)·joint; ≡ 0 modulo code_s′ and modulo code_t′ | true | none |

**Supplier citations of the needs lines.** `additions.json` is empty and the pull request changes only this package's folder; 1.4(a), which belongs with HyperfiniteLengthCategoriesPartII §4.11(b), is stated here with the sentence saying so, that roadmap not being on main. RestrictionSpacesOfStationsPartIV, read as a design in the first round, was read this round at its open head, section by section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at the open head of the roadmap | yes | prisms at (v, J) with shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j; PrismAPI with its clause *fine* for Galois K |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, at the open head of the roadmap | yes | the section on scenes, frames and cells; heading and opening read |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, in the accepted design on the board | yes | heading read this round (internal types) |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, in the accepted design on the board | yes | heading read this round (transfer) |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, in the accepted design on the board | yes | heading read this round (hyper arithmetic) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at the open head of the roadmap | yes | ind, commensurability, len, gap, lanes; (c) additivity and the factor #Λ; (d) gaps add |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.4 | yes, at the open head of the roadmap | yes | F, ι, κ, ι(t)·L ⊆ L; (c) steps and their additivity |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.6 | yes, at the open head of the roadmap | yes | O, lat, cut and their inclusions; lat(1) = F |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at the open head of the roadmap | yes | (a)–(c): crates in O, the index q^(k·d·n_K), the meet with U^d·O |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, in the accepted design on the board | yes | heading read this round (transfer) |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | yes, in the accepted design on the board | yes | (a) finite-support measures with weights ≥ 0; internal measures |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes, at the open head of the roadmap | yes | a band is a pair with 0 < a < b, μ_b = 1/a − 1/b |
| 1.4 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes, in the accepted design on the board | yes | heading read this round (transfer) |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes, in the accepted design on the board | yes | heading read this round (internal maps, finiteness) |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the accepted design on the board | yes | heading read this round (laws of orders of magnitude) |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | yes, in the accepted design on the board | yes | (a) finite-support measures with weights ≥ 0; internal measures |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in the accepted design on the board | yes | (b) the bounds for slim μ and legal f, which 1.4(a) extends |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, in the accepted design on the board | yes | heading read this round (transfer) |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes, in the accepted design on the board | yes | heading read this round (internal maps, finiteness) |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the accepted design on the board | yes | heading read this round (laws of orders of magnitude) |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in the accepted design on the board | yes | (a) val, with val x − val y not tiny for x ≠ y; res |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at the open head of the roadmap | yes | ind, commensurability, len, gap, lanes; (c) additivity and the factor #Λ; (d) gaps add |
| 1.6 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at the open head of the roadmap | yes | (a)–(c): crates in O, the index q^(k·d·n_K), the meet with U^d·O |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes, in the accepted design on the board | yes | heading read this round (internal maps, finiteness) |
| 1.6 | HyperfiniteLengthCategories 4.10 | yes, in the accepted design on the board | yes | heading read this round (legality on internal types) |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 2.7 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at the open head of the roadmap | yes | (a)–(c): crates in O, the index q^(k·d·n_K), the meet with U^d·O |
| 2.7 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at the open head of the roadmap | yes | cabins, division (order 0, or equal shifts and m_X ≤ m_Y), (a)–(d) |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes, in the accepted design on the board | yes | heading read this round (transfer) |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 2.8 | RestrictionSpacesOfStationsPartIV §1.4 | yes, at the open head of the roadmap | yes | F, ι, κ, ι(t)·L ⊆ L; (c) steps and their additivity |
| 2.8 | RestrictionSpacesOfStationsPartIV §4.15 | yes, at the open head of the roadmap | yes | (a) lanes, (b) entries of a matrix map, (c) masts |
| 2.9 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 2.9 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | yes, in the accepted design on the board | yes | d, the slot cap, live slots, widths; (b)–(c) |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at the open head of the roadmap | yes | (a)–(c): crates in O, the index q^(k·d·n_K), the meet with U^d·O |
| 2.9 | RestrictionSpacesOfStationsPartIV §4.15 | yes, at the open head of the roadmap | yes | (a) lanes, (b) entries of a matrix map, (c) masts |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes, in the accepted design on the board | yes | heading read this round (internal maps, finiteness) |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, at the open head of the roadmap | yes | stamps with b ≤ 2a and t > 0, m(n) = ⌈nt⌉, nt ≤ m(n) < nt + 1, μ, ν, the order |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | yes, in the accepted design on the board | yes | d, the slot cap, live slots, widths; (b)–(c) |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.15 | yes, at the open head of the roadmap | yes | (a) lanes, (b) entries of a matrix map, (c) masts |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at the open head of the roadmap | yes | cabins, division (order 0, or equal shifts and m_X ≤ m_Y), (a)–(d) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes, at the open head of the roadmap | yes | stamps with b ≤ 2a and t > 0, m(n) = ⌈nt⌉, nt ≤ m(n) < nt + 1, μ, ν, the order |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 3.11 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | yes, in the accepted design on the board | yes | coherent local families, sepBill, ratioBill |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.13 | yes, at the open head of the roadmap | yes | (c) the conductor bound, (d) the index, (e) the gap, K Galois |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.14 | yes, at the open head of the roadmap | yes | (a) the clearing of p^a·U^b, (b) the ratio lattice |
| 3.12 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, at the open head of the roadmap | yes | stamps with b ≤ 2a and t > 0, m(n) = ⌈nt⌉, nt ≤ m(n) < nt + 1, μ, ν, the order |
| 3.12 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 3.12 | RestrictionSpacesOfStationsPartII 1.1 | yes, in the accepted design on the board | yes | d, the slot cap, live slots, widths; (b)–(c) |
| 3.12 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 3.12 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 3.12 | RestrictionSpacesOfStationsPartIII §1.2 | yes, at the open head of the roadmap | yes | (a) OK gives OkLocal of vertical, products, commutation of vertical(p, scalar); (d) 0 ≤ diff(p) ≤ rd, both moderate at u |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at the open head of the roadmap | yes | ind, commensurability, len, gap, lanes; (c) additivity and the factor #Λ; (d) gaps add |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.4 | yes, at the open head of the roadmap | yes | F, ι, κ, ι(t)·L ⊆ L; (c) steps and their additivity |
| 3.12 | RestrictionSpacesOfStationsPartIV §3.13 | yes, at the open head of the roadmap | yes | (c) the conductor bound, (d) the index, (e) the gap, K Galois |
| 3.12 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at the open head of the roadmap | yes | cabins, division (order 0, or equal shifts and m_X ≤ m_Y), (a)–(d) |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 3.13 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | yes, in the accepted design on the board | yes | d, the slot cap, live slots, widths; (b)–(c) |
| 3.13 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | yes, in the accepted design on the board | yes | coherent local families, sepBill, ratioBill |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.2 | yes, at the open head of the roadmap | yes | (a) OK gives OkLocal of vertical, products, commutation of vertical(p, scalar); (d) 0 ≤ diff(p) ≤ rd, both moderate at u |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.6 | yes, at the open head of the roadmap | yes | (d) the bounds on fare(p, sepBill) and ratioBill/n, for every slot and internal prime |
| 3.13 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at the open head of the roadmap | yes | ind, commensurability, len, gap, lanes; (c) additivity and the factor #Λ; (d) gaps add |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes, in the accepted design on the board | yes | heading read this round (legality on internal types) |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | yes, in the accepted design on the board | yes | (b) mid strictly between, with both gaps |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in the accepted design on the board | yes | (a) val, with val x − val y not tiny for x ≠ y; res |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at the open head of the roadmap | yes | prisms at (v, J) with shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j; PrismAPI with its clause *fine* for Galois K |
| 3.14 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 3.14 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 3.14 | RestrictionSpacesOfStationsPartII 1.1 | yes, in the accepted design on the board | yes | d, the slot cap, live slots, widths; (b)–(c) |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 3.14 | RestrictionSpacesOfStationsPartIII §1.2 | yes, at the open head of the roadmap | yes | (a) OK gives OkLocal of vertical, products, commutation of vertical(p, scalar); (d) 0 ≤ diff(p) ≤ rd, both moderate at u |
| 3.14 | RestrictionSpacesOfStationsPartIV §3.14 | yes, at the open head of the roadmap | yes | (a) the clearing of p^a·U^b, (b) the ratio lattice |
| 3.14 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at the open head of the roadmap | yes | cabins, division (order 0, or equal shifts and m_X ≤ m_Y), (a)–(d) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the accepted design on the board | yes | heading read this round (laws of orders of magnitude) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in the accepted design on the board | yes | heading read this round (scales, moderate and tiny) |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at the open head of the roadmap | yes | prisms at (v, J) with shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j; PrismAPI with its clause *fine* for Galois K |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.2 | yes, at the open head of the roadmap | yes | (b) counts are multiplicative; (c) z ∈ (x, y) gives z^k ∈ (x^n, y^m) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.3 | yes, at the open head of the roadmap | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) the counts, K Galois |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.5 | yes, at the open head of the roadmap | yes | clean elements, I(x); (c)–(d) |
| 3.15 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at the open head of the roadmap | yes | (a)–(c): crates in O, the index q^(k·d·n_K), the meet with U^d·O |
| 3.15 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at the open head of the roadmap | yes | cabins, division (order 0, or equal shifts and m_X ≤ m_Y), (a)–(d) |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at the open head of the roadmap | yes | prisms at (v, J) with shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j; PrismAPI with its clause *fine* for Galois K |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes, in the accepted design on the board | yes | permit as an internal predicate; Pairing(s, t, p, k) |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | yes, in the accepted design on the board | yes | coherent local families, sepBill, ratioBill |
| 3.16 | RestrictionSpacesOfStationsPartIII §1.2 | yes, at the open head of the roadmap | yes | (a) OK gives OkLocal of vertical, products, commutation of vertical(p, scalar); (d) 0 ≤ diff(p) ≤ rd, both moderate at u |
| 3.16 | RestrictionSpacesOfStationsPartIV §4.17 | yes, at the open head of the roadmap | yes | realisations and portraits, (a)–(e); (e) under PrismAPI |
| 3.16 | HyperfiniteLengthCategories 2.5 | yes, in the accepted design on the board | yes | heading read this round (transfer) |
| 4.17 | RestrictionSpacesOfStations §1.6 | yes, at the open head of the roadmap | yes | stamps with b ≤ 2a and t > 0, m(n) = ⌈nt⌉, nt ≤ m(n) < nt + 1, μ, ν, the order |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | yes, in the accepted design on the board | yes | permit as an internal predicate; Pairing(s, t, p, k) |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes, at the open head of the roadmap | yes | O, lat, cut and their inclusions; lat(1) = F |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes, at the open head of the roadmap | yes | forks and the focus; (a) powers, (b) the remainder theorem, (c) distinct shifts |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.8 | yes, at the open head of the roadmap | yes | (a) the three clauses on the focus |
| 4.17 | RestrictionSpacesOfStationsPartIV §5.18 | yes, at the open head of the roadmap | yes | (a), (b) and the five clauses of (c), for j_X < j_Y and K Galois |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.2 | yes, at the open head of the roadmap | yes | (b) counts are multiplicative; (c) z ∈ (x, y) gives z^k ∈ (x^n, y^m) |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.3 | yes, at the open head of the roadmap | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) the counts, K Galois |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.7 | yes, at the open head of the roadmap | yes | forks and the focus; (a) powers, (b) the remainder theorem, (c) distinct shifts |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.8 | yes, at the open head of the roadmap | yes | (a) the three clauses on the focus |
| 4.18 | RestrictionSpacesOfStationsPartIV §5.18 | yes, at the open head of the roadmap | yes | (a), (b) and the five clauses of (c), for j_X < j_Y and K Galois |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at the open head of the roadmap | yes | prisms at (v, J) with shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j; PrismAPI with its clause *fine* for Galois K |
| 4.19 | RestrictionSpacesOfStations §1.5 | yes, at the open head of the roadmap | yes | station fields are Galois; (b) 1/2 ≤ log p ≤ num(p) |
| 4.19 | RestrictionSpacesOfStations §1.7 | yes, at the open head of the roadmap | yes | (c) scales, bar, n > 0, T⁴ ≺ n, lanes, log p moderate at u; (d) area; the set of primes is called primes there |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes, in the accepted design on the board | yes | d, the slot cap, live slots, widths; (b)–(c) |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes, in the accepted design on the board | yes | permit as an internal predicate; Pairing(s, t, p, k) |
| 4.19 | RestrictionSpacesOfStationsPartIV §1.3 | yes, at the open head of the roadmap | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) the counts, K Galois |
| 4.19 | RestrictionSpacesOfStationsPartIV §5.18 | yes, at the open head of the roadmap | yes | (a), (b) and the five clauses of (c), for j_X < j_Y and K Galois |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the accepted design on the board | yes | heading read this round (laws of orders of magnitude) |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in the accepted design on the board | yes | (a) val, with val x − val y not tiny for x ≠ y; res |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at the open head of the roadmap | yes | prisms at (v, J) with shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j; PrismAPI with its clause *fine* for Galois K |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes, in the accepted design on the board | yes | mat, local families, vertical, atPrime, OK, OkLocal, diff, fare, load; (d) step with its bounds |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes, in the accepted design on the board | yes | lattice modes and internal modes, twist, flag, valid; (c) notch of order min(ord, max(i, 1)) |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | yes, in the accepted design on the board | yes | tensor units, universal orders and their transfer, spin |
| 4.20 | RestrictionSpacesOfStationsPartIV §5.21 | yes, at the open head of the roadmap | yes | trim matrix, whirl, springs; (a)–(c) |

The prose citation of PressureLawsAndTaggedPacketsPartIV §3.7 in 1.1 was opened at its open head: its route names the meshes (err written p^(1/N) − 1) and one pane per cell of a scanner, and its scope says that scanners and panes are not stated there, as 1.1 and the Boundaries say.

**Other checks.**

- The dependency check: `depcheck: 147 roadmaps, 750 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. This roadmap is at line 625 of the merge order, after its eight suppliers (PressureLawsAndTaggedPackets 62, HyperfiniteLengthCategoriesPartII 526, HyperfiniteLengthCategories 528, PressureLawsAndTaggedPacketsPartIII 558, RestrictionSpacesOfStationsPartIV 559, RestrictionSpacesOfStations 621, RestrictionSpacesOfStationsPartII 623, RestrictionSpacesOfStationsPartIII 624); PressureLawsAndTaggedPacketsPartIV (561), named in prose only, is earlier too; RestrictionSpacesOfStationsPartVI (626) appears as a consumer only.
- The section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); RestrictionSpacesOfStations (pull request 9131 at 6d21986); RestrictionSpacesOfStationsPartIV (pull request 9137 at e5203eb); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea)` and `sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Ownership and duplication. The one-module calculus of indices, lengths and gaps is RestrictionSpacesOfStationsPartIV §1.1, cited; 0.22 is its weighted sum over a family, which that section does not state, and the Boundaries say so. Lattice modes are stated twice outside this roadmap (RestrictionSpacesOfStationsPartII 1.6, and RestrictionSpacesOfStationsPartIV §0.23, which says that it belongs in the former); this roadmap cites the former and states neither. The pinned Mathlib and Tau Ceti have no logarithm of a relative index. No declaration of `Suggested.lean` has a name another roadmap's file declares. The three end-goal roadmaps of the Summary exist (TateShafarevichFiniteness on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmaps). The sections the consumer lines name for InterpolationAtRetainedPlaces agree with the citations in the filed targets of its Parts I, II, IV and V on the board.
- Policy: no pull-request number, process word, machine path, `lemma` or `set_option` in the README or the Lean file; every section has a Locators line and a status.

Filed text: 27 sections compared (the Scope, the statuses, "Owned elsewhere", the Conventions, §§1–21, "Why it matters", the known sources) of board issue 41564; departures: none. Every clause of §§1–20 is carried under the minor id of its number with its status; §21 is the Provenance, item for item; the end goal of "Why it matters" is the Summary's first paragraph. The filed citation of PressureLawsAndTaggedPacketsPartIV §7(1)–(2) for meshes, panes and scanners is carried as their statement in 1.1, that roadmap stating none of them, as the package's report records under its doubts; nothing is re-pointed to another roadmap. 0.22, 0.23, the Checks and the needs items beyond the filed ones are additions, true by the tables above except the Check of S01.

## Not verifiable

- The declaration names of the other library files that the Locators lines cite (Engine other than Volume, Deck, Dock, Lens, Compass, Probe, Local, Basin), and with them the status "proved in the collection's Lean development" of the sections other than 0.22 and 1.6: only R/Engine/Volume.lean of OAI26lib is held. The status is carried as filed.
- RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII as they will stand in their packages: only their accepted designs exist, and the 65 citations of them on the needs lines were checked against those; of the two hyperfinite designs, the clauses of HyperfiniteLengthCategoriesPartII 1.4, 2.6, 4.10 and 4.11 were read this round, and for the other sections their headings.
- PressureLawsAndTaggedPackets §1.1: its heading and opening were read; the definition of a frame further down the section was not reopened this round.
- No Lean was run; the Lean statements were compared through the elaborated types recorded for this head.

## Source issues

- none

## For the human reviewers

- **Dependencies not yet opened.** RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII exist only as designs on the board; 65 needs-line citations of them are unsigned and no tool reads their sections until those roadmaps are opened.
- **Not tested.** OAI26lib carries 22 of 22 Locators lines; only R/Engine/Volume.lean was readable, so wording and declaration names of its other files were not compared.
- **Licence.** The three sources are machine-written, unrefereed texts of openai/math at commit 25d68c0, recorded as Apache-2.0 in the manifest; the README restates the library's definitions under its own names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "637346767c643ef6823229f7dcffaaa37987abbd", "job": "RT-RestrictionSpacesOfStationsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
