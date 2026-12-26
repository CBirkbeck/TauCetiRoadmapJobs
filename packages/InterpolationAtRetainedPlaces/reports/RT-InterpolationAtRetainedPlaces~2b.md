<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46553#issuecomment-8101530577 -->
Red team round 2 pass b (claude) of 1499469

Verdict: accepted

**Source independence:** 41 passages compared with 3 sources (14 places of OAI26TSF, 5 of OAI26BSD, the docstrings and statements of 22 files of OAI26lib), none shared beyond formulas, titles and declaration names; largest share OAI26lib, named on all 22 Locators lines (OAI26TSF has 13 printed locators, OAI26BSD 5); contents compared with the file list of OAI26lib: 13 sections correspond to one file each, 9 gather several, the layers cut across its folders, and the order is the one the *Needs:* lines force: independent.

**Research link:** The sections are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) and of the supply of its Theorem 8.19, which OpenAI's 2026 manuscripts on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups apply; this rests on the README's Summary and Boundaries, on OAI26TSF §§8.2 and 15, and on the library's production and perform theorems.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math at 25d68c0; I opened ceiling, spin, discount, price and dial_rank there). Field: number theory, passes. No refereed source carries a headline; the sources' author matches no name of the pull request.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. Every finding and note of round 1 is repaired at this head except the one the repair settled as not actionable (the base roadmap SimultaneousArithmeticRealization, which three clauses of 6.20 cite, still has no text and no place in the merge order); its reason holds, I do not raise it again, and it is listed for the human reviewers. The full pass was run again: all 22 sections, the four Lean declarations, every numeric Check, 175 supplier citations of which 170 could be opened at their heads, and 22 files of the formal library, among them the ones round 1 could not open.

Source independence: 41 passages compared with 3 sources (14 places of OAI26TSF, 5 of OAI26BSD, the docstrings and statements of 22 files of OAI26lib), none shared beyond formulas, titles and declaration names; largest share OAI26lib, named on all 22 Locators lines (OAI26TSF has 13 printed locators, OAI26BSD 5); contents compared with the file list of OAI26lib: 13 sections correspond to one file each, 9 gather several, the layers cut across its folders, and the order is the one the *Needs:* lines force: independent.

Research link: The sections are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) and of the supply of its Theorem 8.19, which OpenAI's 2026 manuscripts on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups apply; this rests on the README's Summary and Boundaries, on OAI26TSF §§8.2 and 15, and on the library's production and perform theorems.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math at 25d68c0; I opened ceiling, spin, discount, price and dial_rank there). Field: number theory, passes. No refereed source carries a headline; the sources' author matches no name of the pull request.

## Earlier findings, checked at this head

Round 1 had two findings, seven small corrections and five format notes over its two passes. Each is taken in turn.

- **Pass a, F01 (P1), SimultaneousArithmeticRealization has no text this roadmap may consume: not repaired, settled as not actionable.** Nothing has changed: that roadmap is not on main, not among the open roadmap pull requests, and not a line of `merge-order/ORDER.txt` (its Parts II to V stand at lines 624 and 633 to 635, this roadmap at 638); its board package holds a filed text and a triage, no design. The *Needs:* line of 6.20 still reads "and the sections of SimultaneousArithmeticRealization that the Dependencies of this layer list for this section", and the Dependencies cite its §§2.7, 2.8, 3.12, 3.13 and 3.15. The repair's reason is right: no edit of this package gives that roadmap a text or a place in the order, and moving 6.20(b)–(d) out would depart from the filed text (board issue 41808, §20(b)–(d)). I do not raise it again. It stays a decision for a person (last section).
- **Pass b, F01 (P2), 3.14(b) had lost Denom(A, d): repaired.** The second sentence of 3.14(b) now opens "If Denom(A, d), then under PrismAPI and K Galois, dyeMask(n, s, A)(x, f) holds exactly when …", and (b′) reads "if Denom(A, d) and K is Galois, the equivalence holds". I recomputed the instance that refuted the old text (K = ℚ, one lane, A = (1/2), f = (u, 0)): at d = 1 the twist is p₂, the right side is the tag of 0 and the left side is hue(x, u), so the equivalence fails, and Denom(A, 1) fails too; at d = 2 the twist of (u, 0) is −u and both sides are hue(x, u). The library's `twist_tag` has the three hypotheses (Denomu, PrismAPI, K Galois). The same pattern in 2.6(b) is repaired ("If Sink(x, M, u), then …", twice); with u = −1 the old reading gave ent x/#I ≤ −1, and Sink(x, M, −1) fails at J = ∅. The new Check "Denom is needed in the equivalence of (b)" agrees with this computation. No new error.
- **Pass a, C01, three Needs lines: repaired.** 2.8 now lists "PressureLawsAndTaggedPackets §§1.7 and 1.8", 3.12 lists "§§1.10, 2.3 and 2.12" of the same roadmap, 5.19 lists "RestrictionSpacesOfStations §§1.4 and 1.6"; the Dependencies of Layers 2, 3 and 5 follow. Two omissions of the same kind remain, which round 1 did not list (C01 and C02 below).
- **Pass a, C02 and pass b, C03, the Lean file: repaired.** The file has four declarations (`side`, `log_card_le_mul_log_side`, `chunk`, `eq_of_chunk_eq_of_modEq`); its docstring says "None of the roadmap's headline theorems is statable at the pins" and calls the two theorems "auxiliary bounds"; the README's paragraph on formal statements says the same.
- **Pass a, C03 and pass b, C01, the letters of 5.19 and 5.22: repaired.** 5.19: "In this section P is a setup over K, not the prism fixed for the layer; the prisms are those of the atlas". 5.22: "the setup's field F′ and its embedding v′ are independent of K and of the embedding v of the prism P … only the prime p is shared". This is the generality of the library's `price` (a setup over a field F with its own embedding, a prism over K).
- **Pass a, C04, the shard homonym: repaired.** The Conventions name the shards of SimultaneousArithmeticRealizationPartII §2.3, a section that exists at its open head ("Lifts of shards and copies of decks").
- **Pass a, N01, hyperfinite notation: repaired.** The Conventions have the bullet "Hyperfinite notation"; the sections it names exist in the three designs on the board. Its form is the subject of N02 below.
- **Pass a, N02, Lean core: repaired.** `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` is attributed to Lean core in four places; it is declared in `Init/Data/Int/Order.lean` of the pinned toolchain and used in Mathlib's `Mathlib/Data/Int/Basic.lean`.
- **Pass a, N03, a Check for 2.9: repaired.** "All three terms at work": 2 − 2·log 2 = 0.613706, slush(2, 1, 1, 2, 1) = 1 + 100·log 13 = 257.494936, sum 258.108642, and 2 − log 2 = 1.306853 without the factor n. All four recomputed.
- **Pass b, C02, M_I: repaired.** Layer 6 opens with "M_I is the number M of that scale"; SimultaneousFeasibilityOfPrices §1.5 has dust = 1/H and G ≤ G³ ≤ M. The half of the sentence that rests on SimultaneousArithmeticRealization §§2.7 to 3.13 could not be opened (first item).
- **Pass b, N01, the citation for discFactor: repaired.** The Check of 3.12 cites "PressureLawsAndTaggedPackets §2.12", which defines discFactor as 1 at powers of 2 and 4 otherwise.
- **Pass b, N02, remarks on Needs lines: repaired.** The lines of 5.16 and 5.19 cite "PressureLawsAndTaggedPacketsPartIV §3.7" alone.

## C01 — Sections 5.17, 5.18 and 5.19 apply act to vectors of O_K^L without saying that it is the act of RestrictionSpacesOfStationsPartII §1.3(a), and 5.17 and 5.18 do not list that section

The README has two maps called act. In 1.4, act(A) is defined on wires, by act(A)(v)(σ) = A(σ)·v(σ), the product in K. In 3.14 the twist uses "act of RestrictionSpacesOfStationsPartII §1.3(a)", which sends O_K^L to O_K^L and reads an entry that is not integral as 0; the Check of 3.14 shows that the two differ (the fork (1/2) is read as 0). In 5.17(d) ("κ(act(d·A(σ))(x)_i) ≡ d·r(κ ∘ x)_i", line 606), in 5.18(b) (line 632) and in the definition of Masked in 5.19 (line 650) act is applied to a vector of O_K^L, so it is the second map; the library has `Track.act` at all three places. None of the three says so, the list "Words with other meanings" does not have the word, and the *Needs:* lines of 5.17 and 5.18 (lines 614 and 638) and their entries in the Dependencies of Layer 5 do not list RestrictionSpacesOfStationsPartII §1.3. In 5.17(d) and 5.18(b) the matrices are integral, where the two readings agree in K^L; in Masked the matrix A is any family over K, and there the reading decides what is tagged.

Say once, at the head of Layer 5 or in the list of words, that act on O_K^L is that of RestrictionSpacesOfStationsPartII §1.3(a) and act on wires that of 1.4, and add RestrictionSpacesOfStationsPartII §1.3 to the *Needs:* lines of 5.17 and 5.18 and to the Dependencies. No new edge between roadmaps arises: 5.19 lists the section already.

## C02 — Section 2.5 defines sprigs by the entropy of decks and does not list PressureLawsAndTaggedPacketsPartV §1.2; two Checks cite sections their Needs lines lack

A sprig is a deck x under y with ent x = ent y (2.5, line 192), and ent of decks is PressureLawsAndTaggedPacketsPartV §1.2, as the Conventions say; the *Needs:* line of 2.5 (line 204) lists §1.1 of that roadmap only, and the Check "A meld keeps entropy" cites its §1.2(b). In the same way the Check of 1.1 on point models cites PressureLawsAndTaggedPacketsPartXI §1.2, which the *Needs:* line of 1.1 (line 80) does not list, and the Check "Zero digits" of 5.22 cites PressureLawsAndTaggedPacketsPartIV §1.1(o) and (a), which the line of 5.22 (line 692) does not list. All three cited passages exist and say what the Checks use (the entropy of a product of decks; every map vanishes over a point model; a test pulled back along a constant is below every test and costs nothing).

Add PressureLawsAndTaggedPacketsPartV §1.2 to the line of 2.5, and either list the other two sections on their lines or mark them as used by the Check only; the Dependencies of Layers 1, 2 and 5 follow. Each roadmap is a supplier of the README already, so no edge between roadmaps changes.

## N01 — Two more homonyms in open roadmaps

ActivationOfProjectedProducts defines Discount(v, X, Y, φ), a comparison of bills at a fee, and ArithmeticTensorProductFormulaPartVII calls a pair (proposition, statistics) a mark. Neither is the Discount of 5.19 or the mark of 1.1; the list of homonyms in the Conventions could name them, as it names the shards.

## N02 — Sections of two suppliers are cited after "its Conventions," with a bare sign

"HyperfiniteLengthCategories (its Conventions, §§2.4 and 2.5 and §§4.9–4.12)" and "HyperfiniteLengthCategoriesPartII (its Conventions, §§1.2, 2.6 and 2.7)" (Conventions, line 39): 1.2, 2.5, 2.6 and 2.7 are also sections of this roadmap, so a reader, or a tool, can take the ids for its own. "HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 2.7 and its Conventions" would not be misread. The same suppliers, and SimultaneousArithmeticRealization, are named on four *Needs:* lines without ids, by the convention the README states; when those roadmaps have a readable head, the lines would take the signed ids that the Dependencies already carry.

## Verified sound

Counts: 4 declarations read (all of `Suggested.lean`); 22 sections read with every clause, with the Conventions, the consumers, the scope and the contracts; 56 Checks read and every numeric value in them recomputed; 19 manuscript locators verified (OAI26TSF 14, OAI26BSD 5) and 22 library files opened; 175 supplier citations opened (table below), 150 at open heads, 20 in board designs, 5 not readable; 10 library names opened at the pins. No Lean was run (the pass is read-only); the elaborated types the worker recorded were compared with the README statements.

### Declarations of `Suggested.lean`

| declaration | context | instances tried, values | result |
| --- | --- | --- | --- |
| `side` | no variables; ℝ → ℕ, body ⌈exp x⌉₊ | side(0) = 1, side(1) = 3, side(2) = 8, side(2.5) = 13, side(−10) = 1 | real body, ≥ 1; equals 2.7 |
| `log_card_le_mul_log_side` | `[Fintype I] [Fintype α] [Nonempty α]`, every binder in the signature | I empty: #α = 1, 0 ≤ 0; α = X(1)², x = 1: log 9 = 2·log 3 = 2.197225, equality | true; equals the first bound of 2.7(b) |
| `chunk` | value in `ZMod (side (b − log m))`; modulus ≥ 1; m = 0 gives ⌊n/0⌋ = 0 | m = 3, b = 2: modulus ⌈e²/3⌉ = 3; chunks of 7, 1, 10 are 2, 0, 0 | real body; equals 2.11(a) |
| `eq_of_chunk_eq_of_modEq` | `0 < m` explicit | (7, 1): distance 6 < e² = 7.389, chunks 2 ≠ 0; (10, 1): equal chunks, congruent, distance 9 > e²; modulus 1: |q| < 1 forces q = 0 | true; the distance hypothesis is needed |

Neither theorem follows from one library lemma (each needs the residue argument of its route). No definition has `sorry`, there is no `set_option`, both statements are `theorem`, and the one import is a Mathlib module. Neither the pinned Mathlib nor the pinned Tau Ceti has setups, desks, prisms, kits, stamps, radial views or palettes (searched by object), so the docstring's list of what is not statable stands. No `Suggested.lean` of the listed open roadmaps, of main or of the board declares `side`, `chunk` or either theorem.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 marks, (a)–(b) | the predicate that holds nowhere; "f = 0"; A = 0 | the first fails vanish and zero; a nonzero constant vanishes on every desk (PressureLawsAndTaggedPacketsPartXI §1.1(b)), so "f = 0" fails vanish; for A = 0 every mark is trivial | true; the laws exclude both wrong models | none |
| 1.2 clearing and shade | (1/2, 1/3) over ℚ; d = 0 | 6 gives (3, 2), 12 gives (6, 4) = 2·(3, 2); d = 0 would clear everything to 0 | true; d ≠ 0 needed | none |
| 1.3(a) saturation | c = 0; c = −1 | at c = 0 the left side always holds; at c a unit both sides agree; the library cancels by `beta_cancel` with eval(1 ⊗ c) = v(c) ≠ 0 | true; c ≠ 0 needed | none |
| 1.3(b) hue, monotone | thicknesses 0.3 ≥ 0.2 at n = 5 and n = 3 | orders 2 ≥ 1, and 1, 1; floor would give 1 < 1.5 | true; ceiling convention pinned | none |
| 1.4(a)–(c) | A = 1; A with the single entry A₁₂ = 1; u vanishing | maskMap(1)(u, v) = spray(v − u); row 1 of act(A)F is F(σ)(2) | true | C01 (naming) |
| 2.5 packet operations | slice(p, 0), slice(p, id) | e_k = e(d_p) and e_k = 0 | true | C02 (Needs) |
| 2.6(a) columns | I empty; the diagonal deck | 0 ≤ 0; ent y ≤ 2·ent y and ent x/2 ≤ ent y | true; "some i" needs I nonempty | none |
| 2.6(b) sinks and quotes | u = −1; I a point, M = 0, u = 0 | Sink(x, M, −1) fails at J = ∅; at u = 0 all three conclusions read 0 ≤ 0; the gap is 2#I·u − 2 ent x after block(q, I) | true with the hypothesis as now written | none |
| 2.6(c)–(d) loads | #I = 1; J empty | quote Quote_n(shard deck, ht_x, 2(u − H_x(f))); Envelope at J = ∅ forces u ≥ 0 | true | none |
| 2.7(a)–(b) | x = 0, 1, 2, 2.5, −10; α = X(1)² | sides 1, 3, 8, 13, 1; log 13 = 2.564949 in [2.5, 3.5]; log 1 = 0 > −9; 2·log 3 on both sides | true; x ≥ 0 needed for log side(x) ≤ x + 1 | none |
| 2.8(a)–(b) | w = z = 3; A = ℤ, w = 1; I = ℕ | 2e³ = 40.171 ≤ e⁴ = 54.598; support {0, 1, 2}, entropy log 3 = 1.098612 | true | none |
| 2.9(a) profiles | ℚ(i), stamps ((1, 1.5), 1/2), ((1.5, 2), 1), n = 4 | m = (2, 4); ℓ = 2·log 1.5 + 4·log(4/3) = 1.961659 = n·Σ t_iℓ_i; breadth 6 ≤ 10 | true | none |
| 2.9(b) ceiling | no stamps, w = 0, o = 1; one stamp, n = 3; one stamp ((1, 2), 1), n = 2, w = 2 | 161.943791; 257.494936; maximum 0.613706, total 258.108642 | true; equals Harvest's second clause times D | none |
| 2.10(a)–(c) | n = 2, stamp ((1, 2), 1), b = u = v = o = 1; J empty | v − n·tℓ = −0.386294, mcap = 252.490665; bound positive | true | none |
| 2.11(a)–(c) | m = 3, b = 2; w = g = 1/2; w = 3, g = 1 | side(2 − log 3) = 3; 0.693147 ≤ 1.106531; 3.044522 ≤ 3.367879 | true | none |
| 3.12(a) radius | ℚ(i), basis (1, i) | B = 0, bound 20; basis tiling of radius 3, so r ≤ 4; 2 + 2x ≤ 10x for x ≥ 1/4 | true | none |
| 3.12(b)–(d) | the two clauses of Packets at κ = σ and for all colours | e ≥ D·log side(w) − mℓ − D·m·e^(−g) ≥ D·w − bill(D); e ≥ D(w − bill(1)); floor = #L·e_b ≥ C(w − bill(1)) | true; constants equal those of PressureLawsAndTaggedPackets §2.12 | none |
| 3.13(a)–(b) spin | w = 2.5, w = −1; ℚ(i), #L = 1, m = 1, g = 1, w = 10 | side 13, C·log 13 ≥ 2.5·C; X(−1) = {0}; readiness asks 37.1422; entropy sums to C(u + v + D·w − bill(D)) | true | none |
| 3.14(a)–(c) twists | ℚ, A = (1/2), d = 1 and 2, kit of cost 0 | Denom(A, 1) fails, Denom(A, 2) holds; flare = log 2 + 12 = 12.693147; twists in [−3, 3] inside e^(flare − 4) = 5961.9 | true with Denom | none |
| 4.15(a)–(c) dial | s = ((1, 2), 1), x = 1.5; the reversed convention; a slot that is not live | log 1.5 + log(4/3) = log 2; reversed: id∘0 = 0 ≠ id; not live: 0 below s.b, id from s.b on | true; the convention is pinned | none |
| 5.16(a)–(e) | k_D = 0; μ = 0.1, e = 2, c = (1, 1.5) | 𝔡 = R, Value holds iff ρ ≤ 0; windows t ≤ 0.133333 and t ≥ 0.2; a·dual(X) ⊆ dual(Y) by r·(ay) = (ar)·y | true; equals the library's `heard_iff`, `hears_iff`, `Pane.turn`, `heard_u`, `played_lo`, `played_hi`, `salvage` | none |
| 5.17(a)–(d) | m = 0; K = ℚ; d = t = 1 | β_X = 1 and g_X = F; c_X = β_X(id); duo reduces to dispatch with z(a) = ι(t)(κy − r(κx)) ∈ lat^L | true | C01 (naming) |
| 5.18(a)–(b) | m = 0 | Θ = F^L, weave = T^I, both lengths 0; the transfer of indices applies with braid onto sep^L modulo g_X^L | true | C01 (naming) |
| 5.19 discount | D = 2, #L = 1, m = b = n = 1, p = 2, err = μ = e^(−1); saving = −lint | 9.056652 = 5.545177 + 3.511475; fee = 0 gives the naive cost plus lint | true; equals the library's `discount` (hypotheses 0 ≤ b, s.b ≤ b, integrality, Note, the four containments, Laws) | none |
| 5.22 price | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3; k_D = 0 | 0.720167 ≤ 0.752897; depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151, a depth 21 adds 0.024573; r ≤ 0 | true; equals the library's `price` (flow laws, Probing, 0 ≤ h) | none |
| 6.20(a) codes | masses 1/2, 1/3, x = 1; a mass 0; no colours | 1 + 2 + 4 + 1 = 8 codes, n ≤ 6; infinitely many; one code | true; positive masses needed | none |
| 6.20(b)–(d) | G ≤ G³ ≤ M of the scale | a datum of Rich (volumes and n at most G) is a line (at most M_I) | consistent; the supplier's side not readable | none |
| 6.21(a) orePi | I empty; two factors | count 0, cap 0, dimension 0; zone(x(1)) × zone(x(2)), the product law of a mill | true | none |
| Summary, four headlines | each against its section | ceiling = 2.9(b) with slush written out; spin = 3.13(b′); discount = 5.19 with ρ = fee − lint; dial = 4.15(b)–(c) | equal | none |
| Boundaries, six hypotheses | the library's `perform` and `production` | six explicit hypotheses under two instance arguments; production supplies eight terms | equal | none |

### Supplier citations

"Open head" is the head of the open pull request that adds the roadmap. The four suppliers that the *Needs:* lines name without ids are listed from the Dependencies of their layers.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, Hit_w(l, h, d, g), Tag, Carries over every map out of the values; the tag of order 0 always holds |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks with finite nonempty alphabets, H_x, e_x, ht_x, PowerTag (lower orders, inner bands), Vanish over every map |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | yes, at its open head | yes | (a) budgets; (b) the preorder, x ≤ y gives ent x ≤ ent y and w + x ≤ w + y; (c) packets with ent p̄ = e(d_p); (d) good flows with fresh packets |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks with finite nonempty alphabets, H_x, e_x, ht_x, PowerTag (lower orders, inner bands), Vanish over every map |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | ghost sequences, Deep, signals and branch(v, j); its Checks have Deep_k(h, 0) for all k, h |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, Hit_w(l, h, d, g), Tag, Carries over every map out of the values; the tag of order 0 always holds |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks with finite nonempty alphabets, H_x, e_x, ht_x, PowerTag (lower orders, inner bands), Vanish over every map |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | the world rules, the tag rule for K Galois, and WAPI as their conjunction |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes, at its open head | yes | entries, separated families, Tagged, ℓ(e) and breadth(e) with the weight wt, and Harvest with the second clause as the README quotes it |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, at its open head | yes | PrismAPI holds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) branch kernels and products of powers of distinct branch elements, K Galois; (b) the tag rule and (c) WAPI under PrismAPI; (d) WAPI |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, at its open head | yes | (a) tags closed under sums, differences and, for α finite, constant multiples; (b) PowerTag of vanishing maps and constants, transport along Carries under WAPI for K Galois |
| 1.3 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, at its open head | yes | (a) reveals with Dom, Carries, e_k = e_x − H_x(f), Vanish_k(f); (b) merges and finite products of desks; (d)(i) functions of vanishing maps vanish |
| 1.4 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: the flow laws, the fresh desk (e = log #α, ht = 0), the merge, image, kernel and block clauses |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks, mk, push/map, prod, point, +, supports |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, at its open head | yes | (a) reveals with Dom, Carries, e_k = e_x − H_x(f), Vanish_k(f); (b) merges and finite products of desks; (d)(i) functions of vanishing maps vanish |
| 2.5 | RestrictionSpacesOfStations §4.14 | yes, at its open head | yes | (a) kernels of (x, f) and gap_m |
| 2.5 | RestrictionSpacesOfStations §4.16 | yes, at its open head | yes | (a) "under"; (b) its equivalence with Dom under the flow laws, and under gives ≤ |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | yes, at its open head | yes | (a) budgets; (b) the preorder, x ≤ y gives ent x ≤ ent y and w + x ≤ w + y; (c) packets with ent p̄ = e(d_p); (d) good flows with fresh packets |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | yes, at its open head | yes | (a) sums of independent copies as decks of product contexts; (c) Π of decks; (d) blocks with ent block(x, I) = #I·ent x |
| 2.6 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, Q, ent, Dom and rebates |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, among them Q(v, 0, exact(d, f)) ≤ d·ent f for d ≥ 0 and ent ≤ rangeLog |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: the flow laws, the fresh desk (e = log #α, ht = 0), the merge, image, kernel and block clauses |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (o) the order on tests, (a) monotonicity of Q, (f) ent of constants, pairs, functions and injective maps |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks, mk, push/map, prod, point, +, supports |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | ent of decks: ent ≤ log #support, ent(prod) the sum, ent of a pair at most the sum of the two pushes |
| 2.6 | RestrictionSpacesOfStations §4.15 | yes, at its open head | yes | (a) the two rules generating Quote_m |
| 2.6 | RestrictionSpacesOfStations §4.16 | yes, at its open head | yes | (a) "under"; (b) its equivalence with Dom under the flow laws, and under gives ≤ |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | yes, at its open head | yes | (a) budgets; (b) the preorder, x ≤ y gives ent x ≤ ent y and w + x ≤ w + y; (c) packets with ent p̄ = e(d_p); (d) good flows with fresh packets |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | yes, at its open head | yes | (a) sums of independent copies as decks of product contexts; (c) Π of decks; (d) blocks with ent block(x, I) = #I·ent x |
| 2.8 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, Q, ent, Dom and rebates |
| 2.8 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, among them Q(v, 0, exact(d, f)) ≤ d·ent f for d ≥ 0 and ent ≤ rangeLog |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks, mk, push/map, prod, point, +, supports |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | ent of decks: ent ≤ log #support, ent(prod) the sum, ent of a pair at most the sum of the two pushes |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | yes, at its open head | yes | (a) budgets; (b) the preorder, x ≤ y gives ent x ≤ ent y and w + x ≤ w + y; (c) packets with ent p̄ = e(d_p); (d) good flows with fresh packets |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | yes, at its open head | yes | entries, separated families, Tagged, ℓ(e) and breadth(e) with the weight wt, and Harvest with the second clause as the README quotes it |
| 2.9 | RestrictionSpacesOfStations §1.4 | yes, at its open head | yes | kits: a ℤ-basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 2.9 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | yes, at its open head | yes | coeff and act (non-integral entries read as 0), coord_L, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: the flow laws, the fresh desk (e = log #α, ht = 0), the merge, image, kernel and block clauses |
| 2.10 | PressureLawsAndTaggedPackets §2.6 | yes, at its open head | yes | entries, separated families, Tagged, ℓ(e) and breadth(e) with the weight wt, and Harvest with the second clause as the README quotes it |
| 2.10 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (o) the order on tests, (a) monotonicity of Q, (f) ent of constants, pairs, functions and injective maps |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | ent of decks: ent ≤ log #support, ent(prod) the sum, ent of a pair at most the sum of the two pushes |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, at its open head | yes | (a) reveals with Dom, Carries, e_k = e_x − H_x(f), Vanish_k(f); (b) merges and finite products of desks; (d)(i) functions of vanishing maps vanish |
| 2.10 | RestrictionSpacesOfStations §1.4 | yes, at its open head | yes | kits: a ℤ-basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 2.10 | RestrictionSpacesOfStationsPartII §1.3 | yes, at its open head | yes | coeff and act (non-integral entries read as 0), coord_L, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, tests, determination of a map by a test, the order on tests |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, among them Q(v, 0, exact(d, f)) ≤ d·ent f for d ≥ 0 and ent ≤ rangeLog |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: the flow laws, the fresh desk (e = log #α, ht = 0), the merge, image, kernel and block clauses |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (o) the order on tests, (a) monotonicity of Q, (f) ent of constants, pairs, functions and injective maps |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | yes, at its open head | yes | batches with lanes, an injective signal, h and e per lane |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: the flow laws, the fresh desk (e = log #α, ht = 0), the merge, image, kernel and block clauses |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes, at its open head | yes | discFactor, r_F within 1 of the least radius, Packets with the branch clause and the clause for all colours, constants as used in 3.12(b) |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) branch kernels and products of powers of distinct branch elements, K Galois; (b) the tag rule and (c) WAPI under PrismAPI; (d) WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes, at its open head | yes | (b) a tiling of radius 1 + Σ_j sup_i |e_i(b_j)|; (c) the Hartley tilings and r_K |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, at its open head | yes | (a) tags closed under sums, differences and, for α finite, constant multiples; (b) PowerTag of vanishing maps and constants, transport along Carries under WAPI for K Galois |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, at its open head | yes | (a) Out, Copy, tags of copies under WAPI for K Galois; (b) spreads are copies |
| 3.12 | RestrictionSpacesOfStations §1.4 | yes, at its open head | yes | kits: a ℤ-basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | yes, at its open head | yes | coeff and act (non-integral entries read as 0), coord_L, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: the flow laws, the fresh desk (e = log #α, ht = 0), the merge, image, kernel and block clauses |
| 3.13 | PressureLawsAndTaggedPackets §2.12 | yes, at its open head | yes | discFactor, r_F within 1 of the least radius, Packets with the branch clause and the clause for all colours, constants as used in 3.12(b) |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, at its open head | yes | (a) reveals with Dom, Carries, e_k = e_x − H_x(f), Vanish_k(f); (b) merges and finite products of desks; (d)(i) functions of vanishing maps vanish |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, at its open head | yes | (a) Out, Copy, tags of copies under WAPI for K Galois; (b) spreads are copies |
| 3.13 | RestrictionSpacesOfStations §1.4 | yes, at its open head | yes | kits: a ℤ-basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 3.13 | RestrictionSpacesOfStationsPartII §1.3 | yes, at its open head | yes | coeff and act (non-integral entries read as 0), coord_L, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 3.14 | RestrictionSpacesOfStations §1.1 | yes, at its open head | yes | rowHt = log⁺ of the row-sum size, integral matrices |
| 3.14 | RestrictionSpacesOfStations §1.4 | yes, at its open head | yes | kits: a ℤ-basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | yes, at its open head | yes | coeff and act (non-integral entries read as 0), coord_L, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 4.15 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, at its open head | yes | roofs, settings with u < r < h < G, station parameters |
| 4.15 | RestrictionSpacesOfStations §3.11 | yes, at its open head | yes | radial views, "on [a, b]" with P(x)∘P(y) = P(min), rank of a slice as a difference, resolutions of the identity |
| 4.15 | RestrictionSpacesOfStations §3.12 | yes, at its open head | yes | sized views: rank slice(l, r) = k·res μ_s(l, r) on cells, k ≥ 0, val k ≼ 1 |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, at its open head | yes | live slots, liveness of smaller slots, moderation at d of a, 1/a, t; d below of(bar) |
| 4.15 | HyperfiniteLengthCategories §4.9 | yes, in the design on the board (cited through the layer's Dependencies) | yes | spaces, laws, plots, legal elements |
| 4.15 | HyperfiniteLengthCategories §4.10 | yes, in the design on the board (cited through the layer's Dependencies) | yes | legality on internal types |
| 4.15 | HyperfiniteLengthCategories §4.11 | yes, in the design on the board (cited through the layer's Dependencies) | yes | closure rules of legality |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (b)–(d) scales, of(x), their order, moderate and tiny elements; of(x) ≤ G iff x is moderate at G |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (b) mid(G, G′) strictly between |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | yes, in the design on the board (cited through the layer's Dependencies) | yes | R_G, val, res, additive on moderate arguments |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, in the design on the board (cited through the layer's Dependencies) | yes | length categories at G with a signature |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, in the design on the board (cited through the layer's Dependencies) | yes | binary products |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (a) maps equal when they agree on elements; (c) rank–nullity |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, in the design on the board (cited through the layer's Dependencies) | yes | injective, surjective and bijective maps, inverses |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | ghost sequences, Deep, signals and branch(v, j); its Checks have Deep_k(h, 0) for all k, h |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, Hit_w(l, h, d, g), Tag, Carries over every map out of the values; the tag of order 0 always holds |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, at its open head | yes | Rebates(G) under the flow laws and Probing; steps 1 to 3 of its route hold meshes, panes, values, coupons and the coupon bound, inside the route |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, at its open head | yes | (a) tags closed under sums, differences and, for α finite, constant multiples; (b) PowerTag of vanishing maps and constants, transport along Carries under WAPI for K Galois |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at its open head | yes | ind(X, Y) = [Y : X ∩ Y], len = μ·log ind/log q, the transfer of indices, lanes |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | yes, at its open head | yes | F = T[1/(πU)], ι, κ with κ(a) = ι(1 ⊗ a), lattices |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | yes, at its open head | yes | congruence modulo x as a ring congruence, I(x), clean elements |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at its open head | yes | crates C(k, d), ι(x) ∈ C(k, d) iff x ∈ (π^k, U^d), their index q^(k·d·n_K) |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | yes, at its open head | yes | meshes of the shell (1, p) with err = e^δ − 1, atlases (K Galois, err and μ at most e^(−n)), chips, ceiling depths with b_i·h ≤ depth·μ ≤ b_i·h + μ, panes, scanners and their fit |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) branch kernels and products of powers of distinct branch elements, K Galois; (b) the tag rule and (c) WAPI under PrismAPI; (d) WAPI |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | yes, at its open head | yes | F = T[1/(πU)], ι, κ with κ(a) = ι(1 ⊗ a), lattices |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes, at its open head | yes | congruence modulo x as a ring congruence, I(x), clean elements |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes, at its open head | yes | lat(x) = O + I(x) |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes, at its open head | yes | forks and the Chinese remainder theorem in F |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at its open head | yes | crates C(k, d), ι(x) ∈ C(k, d) iff x ∈ (π^k, U^d), their index q^(k·d·n_K) |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | yes, at its open head | yes | branch powers, stitching, st(a) ≡ a_σ mod B_σ, congruence modulo every B_σ gives it modulo X_j^m |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | yes, at its open head | yes | sep(j, m), a ∈ sep iff a ≡ st(ι∘r) mod X_j^m, representatives |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | yes, at its open head | yes | lanes and matrix maps |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at its open head | yes | cabins, codes c_X = X_j^m, g_X = I(c_X), lattice options; m = 0 gives g_X = F |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | yes, at its open head | yes | realisations of branch messages, entrywise congruences |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at its open head | yes | ind(X, Y) = [Y : X ∩ Y], len = μ·log ind/log q, the transfer of indices, lanes |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | yes, at its open head | yes | F = T[1/(πU)], ι, κ with κ(a) = ι(1 ⊗ a), lattices |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | yes, at its open head | yes | congruence modulo x as a ring congruence, I(x), clean elements |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | yes, at its open head | yes | branch powers, stitching, st(a) ≡ a_σ mod B_σ, congruence modulo every B_σ gives it modulo X_j^m |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | yes, at its open head | yes | sep(j, m), a ∈ sep iff a ≡ st(ι∘r) mod X_j^m, representatives |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | yes, at its open head | yes | lanes and matrix maps |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | yes, at its open head | yes | cabins, codes c_X = X_j^m, g_X = I(c_X), lattice options; m = 0 gives g_X = F |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | yes, at its open head | yes | realisations of branch messages, entrywise congruences |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks with finite nonempty alphabets, H_x, e_x, ht_x, PowerTag (lower orders, inner bands), Vanish over every map |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | yes, at its open head | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) branch kernels and products of powers of distinct branch elements, K Galois; (b) the tag rule and (c) WAPI under PrismAPI; (d) WAPI |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, at its open head | yes | Rebates(G) under the flow laws and Probing; steps 1 to 3 of its route hold meshes, panes, values, coupons and the coupon bound, inside the route |
| 5.19 | RestrictionSpacesOfStations §1.4 | yes, at its open head | yes | kits: a ℤ-basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, at its open head | yes | stamps with b ≤ 2a and m(n) = ⌈nt⌉, the order s ≤ s′, slots, 0 < ℓ < 1, cells, μ_s(l, r) additive, restrictions |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | yes, at its open head | yes | coeff and act (non-integral entries read as 0), coord_L, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | yes, at its open head | yes | meshes of the shell (1, p) with err = e^δ − 1, atlases (K Galois, err and μ at most e^(−n)), chips, ceiling depths with b_i·h ≤ depth·μ ≤ b_i·h + μ, panes, scanners and their fit |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | yes, at its open head | yes | lands |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | yes, at its open head | yes | len at a chip and req(X, Y)(v) = Σ_i (1/a_i − 1/b_i)·len_(v,i)(X, Y) |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | yes, at its open head | yes | rods, pens (rods from L to L), r^* |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | yes, at its open head | yes | winds, gusts U^d, ballasts p^e, pen(ω)^*(K) = ω⁻¹·K |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | yes, at its open head | yes | rooms (order m_s(n) at lit chips, 0 otherwise), ghosts, berths B_s(a) |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | yes, at its open head | yes | Note(s, r, M): r_c realises M(v) at the room of s at every chip |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | ghost sequences, Deep, signals and branch(v, j); its Checks have Deep_k(h, 0) for all k, h |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, Hit_w(l, h, d, g), Tag, Carries over every map out of the values; the tag of order 0 always holds |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, tests, determination of a map by a test, the order on tests |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, Q, ent, Dom and rebates |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, among them Q(v, 0, exact(d, f)) ≤ d·ent f for d ≥ 0 and ent ≤ rangeLog |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | yes, at its open head | yes | Probing |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), R, u, μ, map, q; PrismAPI (fine for K Galois; local fractions); β(i) prime, integers prime to p units |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | yes, at its open head | yes | ind(X, Y) = [Y : X ∩ Y], len = μ·log ind/log q, the transfer of indices, lanes |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | yes, at its open head | yes | crates C(k, d), ι(x) ∈ C(k, d) iff x ∈ (π^k, U^d), their index q^(k·d·n_K) |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | yes, at its open head | yes | meshes of the shell (1, p) with err = e^δ − 1, atlases (K Galois, err and μ at most e^(−n)), chips, ceiling depths with b_i·h ≤ depth·μ ≤ b_i·h + μ, panes, scanners and their fit |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | yes, at its open head | yes | grids with finitely many colours and masses ≥ 0, shapes, codes, volumes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | yes, at its open head | yes | (b) bundles and product bundles |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | yes, at its open head | yes | scales (J, l, G, M, B, L), dust = 1/H, G ≤ G³ ≤ M |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | yes, at its open head | yes | rolls with a fair bit, coupons, ask, palettes with accept |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | yes, at its open head | yes | menus, extras, tables, rkey |
| 6.20 | SimultaneousArithmeticRealization §2.7 | not readable here | not checked | the roadmap has no text in this checkout; settled as pass a F01 of round 1, see the earlier findings |
| 6.20 | SimultaneousArithmeticRealization §2.8 | not readable here | not checked | the roadmap has no text in this checkout; settled as pass a F01 of round 1, see the earlier findings |
| 6.20 | SimultaneousArithmeticRealization §3.12 | not readable here | not checked | the roadmap has no text in this checkout; settled as pass a F01 of round 1, see the earlier findings |
| 6.20 | SimultaneousArithmeticRealization §3.13 | not readable here | not checked | the roadmap has no text in this checkout; settled as pass a F01 of round 1, see the earlier findings |
| 6.20 | SimultaneousArithmeticRealization §3.15 | not readable here | not checked | the roadmap has no text in this checkout; settled as pass a F01 of round 1, see the earlier findings |
| 6.21 | GlobalAndLocalRegisters §2.5 | yes, at its open head | yes | inputs with an internal frame, a scale G, the roll space |
| 6.21 | GlobalAndLocalRegisters §3.7 | yes, at its open head | yes | registers, many(w), legality of families over an index small at G |
| 6.21 | GlobalAndLocalRegisters §3.8 | yes, at its open head | yes | the register signature with eval_i |
| 6.21 | GlobalAndLocalRegisters §3.9 | yes, at its open head | yes | (a) projection of bundles along an arrow; (b)–(c) cap, Ore, count, fine |
| 6.21 | GlobalAndLocalRegisters §5.13 | yes, at its open head | yes | mills; clause (v): zones of fine ores, images under projections, the product law, cap against dim |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | yes, at its open head | yes | (b) bundles and product bundles |
| 6.21 | HyperfiniteLengthCategories §4.9 | yes, in the design on the board (cited through the layer's Dependencies) | yes | spaces, laws, plots, legal elements |
| 6.21 | HyperfiniteLengthCategories §4.10 | yes, in the design on the board (cited through the layer's Dependencies) | yes | legality on internal types |
| 6.21 | HyperfiniteLengthCategories §4.11 | yes, in the design on the board (cited through the layer's Dependencies) | yes | closure rules of legality |
| 6.21 | HyperfiniteLengthCategories §4.12 | yes, in the design on the board (cited through the layer's Dependencies) | yes | packing and internal families |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | yes, in the design on the board (cited through the layer's Dependencies) | yes | small types |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (b) residue sums over small types |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (b) U ≤ V and dim V ≤ dim U give U = V |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (a) maps equal when they agree on elements; (c) rank–nullity |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, in the design on the board (cited through the layer's Dependencies) | yes | hyperfinite products of zones and objects |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, in the design on the board (cited through the layer's Dependencies) | yes | (c) dim ΠU = Σ_i dim U_i |

The Boundaries and the comparisons cite, in prose, sections that are no *Needs:* edge; I opened these too: ObstructionToMixingPartIII §6.21 ((b) the veto, (d) the goal, and its theorem); SimultaneousArithmeticRealizationPartV §5.24(c) (Audience under WAPI and PrismAPI); ArithmeticTensorProductFormulaPartX §4.2(a) (the star scene has modular prices); SimultaneousNearMinimizers §4.21 (readiness of the selection oracle); HyperfiniteLengthCategoriesPartV §1.2(d) (ready, in the design on the board); GlobalAndLocalRegisters §5.15(d) (a delivery); RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 5.19 and RestrictionSpacesOfStationsPartVI §§1.2 and 5.31 (the three pages are members of the fairness class; the headline); PressureLawsAndTaggedPackets §§2.3 and 2.5 (Grading contains the flow laws, Laws contains Grading and Probing); EntropyAndSourceCoding §1.1 (submodularity of label entropy) and UnboundedOperators §1.5 (spectral families), both compared only. Each states what the README says of it.

### Sources

- OAI26TSF: Definition 8.12 (p. 172, the box [0, e^u)^d with e^u a positive integer); the one-record estimate before Definition 8.14 (p. 173, with the terms the README names); Definition 8.14 (p. 173, a tag on every lane of the output minus a matrix combination of the inputs); Example 8.15 and Definition 8.16 (p. 174), with the gap of a place as a length integrated against dr/r² over the shell; Theorem 8.19 and the paragraph on wide outputs after it (p. 175); Definition 8.20 (p. 176) and §8.2.5; Theorem 15.1 and Definition 15.2 (p. 399); Definition 15.16 (p. 405); §15.2 (p. 406). All at the printed pages given.
- OAI26BSD: Definitions 3.28 (p. 50), 3.32 (p. 52), 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68). All correct.
- OAI26lib at 25d68c0, compared with the sections that name them: Probe/{Value, Mesh, Blend, Reel, HueLink, Salvage, ScalarHit}, Mail/{Price, Bundle, Salvo}, Rectangle/Sale, Frost/{Ceiling, Coat, Spin, Dial, Swatch, Twist}, Analytic/Box, W/{Tag, Slope}, EllipticRank/Production and EllipticRank/Ambient/Perform. Every clause compared is a declaration there with the README's hypotheses. `price`, `rad_bound`, `tag_mul_cancel`, `World.Hit.add`, `hit_zero`, `hit_smul`, `heard_u`, `played_lo`, `played_hi`, `salvage`, `production` and `perform` are in files round 1 had not opened.
- Wording: the README's sentences at these places are its own; the longest run shared with a source is a title of five words.

### Other checks

- Library names at the pins: `IsLocalization.exist_integer_multiples_of_finite`, `exists_integral_multiples`, `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Algebra.TensorProduct.basis` in Mathlib, and `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` in Lean core, each with the statement the contracts give.
- Ownership: searched the roadmaps on main and the 162 listed open roadmaps, by object, for hearing, mesh coupons, the dye mask, envelopes, orePi, RichAt, wise restriction systems, chunks, the integer box, swatches, posted tags, weaves, sprigs and clasps: no second owner (two homonyms, N01). The coupon bound stands inside the route of PressureLawsAndTaggedPacketsPartIV §3.7 and is no statement there; 5.22 states it and says where it belongs, which is right while that roadmap is a pull request. The package's one supplier record (mesh coupons and their price, a section of this roadmap) agrees with 5.22.
- Policy: no pull-request number, process narrative, machine path, gap token or "must provide" line in the README or the Lean file; every section has a locator, a status and a *Needs:* line; none of the roadmaps that may not be cited is cited. The pull request changes only this package's folder.
- The dependency check printed `depcheck: 160 roadmaps, 849 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The section check printed `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, after reading the citations against the open heads of the twelve roadmaps the *Needs:* lines cite with ids.
- Against the filed text (board issue 41808): §§1 to 21 and the scope, status and notation paragraphs are carried with their hypotheses, constants, statuses and citations. The six hypotheses of the family's headline and their suppliers are as filed, with ids in the suppliers' present numbering. The filed names palette, flare, Fits, read, cap and rod are written wire or coef, spot, Reach, yield, mcap and pen, as the Conventions say. The two filed citations of LinearFormsInLogarithms §3.3 are carried as Mathlib citations, as the package's report records. The route of the filed §5 has "=" where the filed route has "≤"; the equality follows from the reveal and gives the filed inequality. Beyond the filed text: the primed clauses, 5.22, the Checks, and the repairs of round 1; all were checked as the rest.

Filed text: 21 sections and the scope, status and notation paragraphs compared; departures: none

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15 (6.20(b)–(d) and the opening of Layer 6), and its §§3.15(e), 4.16 and 4.17 in the Boundaries: the roadmap has no text in this checkout. The repair report says it read them at three design heads on the board.
- GlobalAndLocalRegistersPartV §6.16(d), named in the Boundaries and in the comparison of 6.21: the board holds its filed text only, whose §16(d), in a layer numbered 6, constructs a delivery; no text carries the id 6.16 yet.
- The sections of the three HyperfiniteLengthCategories roadmaps were read in designs on the board, which are not final texts.
- The library files Probe/{Ray, Wave, Extend, Scan, Tune, Pays, Depth}, Local/{Annex, Dual}, Frost/{Mark, Shade, Crayon, Packet, Shard, Granule}, Tin, Capacity, Mail/{Dispatch, Braid}, the five files under EllipticRank/Flux and Ambient/{Delivered, Premiere} were not opened in this pass (round 1, pass a, opened most of them). The steps of 5.22's route in Scan, Tune and Pays were checked through `price`, which calls them, not in those files.
- The claims of the Downstream consumers about what Parts II to V "are to use": those parts have no accepted text.

## Source issues

- none

## For the human reviewers

- 6.20(b)–(d) cite SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15; that roadmap has no accepted text and no line in `merge-order/ORDER.txt`. Either it is placed before this roadmap, or the clauses move, which departs from the filed §20.
- `Suggested.lean` shares names and statements with openai/math at 25d68c0: `side` and the counting bound (Rectangle/Tin.lean), `chunk` and its separation (Frost/Granule.lean). The manifest records Apache-2.0 and the host class author-page for raw files of that repository.
- All three sources are machine-written and unrefereed, read from the publisher's public repository; the filed text says the licence file leaves the copyright line unfilled.
- Thirteen of the 22 sections correspond to one library file each; the sectioning §1 to §21 is the filed text's (board issue 41808).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "14994698dc8ddb3386670ef4113fede995698b6b", "job": "RT-InterpolationAtRetainedPlaces~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
