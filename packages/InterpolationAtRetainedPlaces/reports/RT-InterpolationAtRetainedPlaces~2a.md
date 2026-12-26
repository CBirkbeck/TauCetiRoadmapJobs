<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46553#issuecomment-8101167364 -->
Red team round 2 pass a (claude) of 1499469

Verdict: accepted

**Source independence:** 23 passages compared with 3 sources (9 of OAI26TSF, 5 of OAI26BSD, the docstrings and statements of 9 files of OAI26lib), none shared; largest share OAI26lib, named on all 22 Locators lines, against 14 locators into OAI26TSF and 5 into OAI26BSD; contents compared with the file list of OAI26lib: the library's folder RankCircuits/Frost is spread over Layers 1 to 4, Layer 2 also takes two files of RankCircuits/Rectangle, Layer 5 gathers Rectangle/Probe, Rectangle/Mail and Rectangle/Sale, and the order of the sections is the one their *Needs:* lines force: independent.

**Research link:** the sections are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) and of the supply of its Theorem 8.19, which OpenAI's 2026 manuscripts on the zeros and rank of elliptic L-functions and on Tate–Shafarevich groups apply; this rests on the README's Summary and Boundaries and on the manuscripts at those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, commit 25d68c0; this round 48 cited files found and 12 statements opened, every compared statement a declaration there). Field: number theory, passes. No refereed source carries a headline; the sources' author matches no name of the pull request.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and two format notes, none blocking. Of the two findings of round 1, the missing hypothesis of 3.14(b) is repaired and its repair is correct, with the same pattern repaired in 2.6(b). The other, that 6.20(b)–(d) rest on SimultaneousArithmeticRealization, was answered "not actionable in this package"; the reason given holds, so it is settled here and is put to the human reviewers. I recomputed every numerical Check, compared the four headlines and the repaired statements with the formal library at the cited commit, opened all 14 manuscript locators, and resolved every supplier id I could open. No repair introduced an error.

Source independence: 23 passages compared with 3 sources (9 of OAI26TSF, 5 of OAI26BSD, the docstrings and statements of 9 files of OAI26lib), none shared; largest share OAI26lib, named on all 22 Locators lines, against 14 locators into OAI26TSF and 5 into OAI26BSD; contents compared with the file list of OAI26lib: the library's folder RankCircuits/Frost is spread over Layers 1 to 4, Layer 2 also takes two files of RankCircuits/Rectangle, Layer 5 gathers Rectangle/Probe, Rectangle/Mail and Rectangle/Sale, and the order of the sections is the one their *Needs:* lines force: independent.

Research link: the sections are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) and of the supply of its Theorem 8.19, which OpenAI's 2026 manuscripts on the zeros and rank of elliptic L-functions and on Tate–Shafarevich groups apply; this rests on the README's Summary and Boundaries and on the manuscripts at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, commit 25d68c0; this round 48 cited files found and 12 statements opened, every compared statement a declaration there). Field: number theory, passes. No refereed source carries a headline; the sources' author matches no name of the pull request.

## Earlier findings at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| 1b/F01 (P2), 3.14(b) lacked Denom(A, d) | repaired | 3.14(b) reads "If Denom(A, d), then under PrismAPI and K Galois, dyeMask(n, s, A)(x, f) holds exactly when …", and (b′) "if Denom(A, d) and K is Galois, the equivalence holds". The library's `twist_tag` (Frost/Twist.lean) takes `hd : Denomu a d` with PrismAPI and K Galois, so the statement now has its hypotheses. I recomputed the new negative-control Check: for A = (1/2), d = 1 and f = (u, 0) the twist is 0 (act reads 1/2 as 0), the right side is the tag of the zero map, and the left side is shade(hue)(x, −u/2), which is hue(x, u) through the clearing 2; at d = 2 both sides are hue(x, u). The Check is true. |
| the same pattern in 2.6(b) (repair's own) | repaired, no new error | "If Sink(x, M, u), then q ≤ map(x, column_i) … and m ≤ M + 1 give ent(m·q) ≤ u. If Sink(x, M, u), then under the flow laws …". This is the library's `Sink.repeat_bound (h : Sink x M u)`. At m = 0 the claim reads 0 ≤ u, which Sink gives at J empty. |
| 1a/F01 (P1), 6.20(b)–(d) rest on SimultaneousArithmeticRealization | not repaired; answered "not actionable in this package"; settled, not raised again | The reason given is that the supplier is a design under review on the board, that no line of the merge order places it, and that moving 6.20(b)–(d) would depart from the filed §20. I checked what I can: `packages/SimultaneousArithmeticRealization/` holds a filed text, a triage and two design reviews, and no design; the merge order has Parts II to V of that roadmap and not the base; the filed text (board issue 41808, §20) does state (b)–(d) with these citations. The reason is right, so the finding is settled; it stays open for a person (last section). The repair added one more citation of that roadmap (§2.7, in the opening of Layer 6), in the same state. |
| 1a/C01, Needs lines of 2.8, 3.12, 5.19 | repaired | 2.8 now lists PressureLawsAndTaggedPackets §§1.7 and 1.8, 3.12 lists §2.3, 5.19 lists RestrictionSpacesOfStations §§1.4 and 1.6; the Dependencies paragraphs agree with the lines (I compared the cited ids of all 22 pairs; they agree, the four suppliers that the Conventions keep off the lines aside). |
| 1a/C02, 1b/C03, the Lean file's two extra statements and its "headline" wording | repaired | The file declares `side`, `log_card_le_mul_log_side`, `chunk`, `eq_of_chunk_eq_of_modEq` only; its docstring says "None of the roadmap's headline theorems is statable at the pins" and names the four headlines and seven further theorems with the carriers they lack. |
| 1a/C03, 1b/C01, letters in 5.19 and 5.22 | repaired | 5.19 opens "In this section P is a setup over K, not the prism fixed for the layer"; 5.22 has "G … a setup over a number field F′ …, v′ : F′ → ℂ_p" and says only the prime is shared. This is the generality of the library's `Mesh.price` (prism over K, setup over an unrelated field F). |
| 1a/C04, shards | repaired | the homonyms list names "the shards of SimultaneousArithmeticRealizationPartII (… its §2.3; the shard of a load in 2.6(d) is a packet)"; that roadmap's §2.3 is "Lifts of shards and copies of decks". |
| 1a/N01, hyperfinite notation | repaired; see C03 below for what the new bullet shows | Conventions, "Hyperfinite notation". |
| 1a/N02, Lean core | repaired | four places say "Lean core"; the pinned Mathlib only uses the name (`Mathlib/Data/Int/Basic.lean`). |
| 1a/N03, Check of 2.9 | repaired, values right | max(0, 2 − 2·log 2) = 0.613706, slush(2, 1, 1, 2, 1) = 1 + 100·log 13 = 257.494936, sum 258.108642, and 2 − log 2 = 1.306853. |
| 1b/C02, M_I | repaired | Layer 6 opens with the sentence on M_I and the borrowed notation. |
| 1b/N01, 1b/N02 | repaired | the Check of 3.12 cites "PressureLawsAndTaggedPackets §2.12", which defines discFactor (1 at powers of 2, 4 otherwise); the two *Needs:* lines carry no remark. |

## C01 — The Locators of 5.22 name `Mesh.limit`, a statement the section does not make

A reader who opens the library at that name finds a different theorem from the price of 5.22: under PrismAPI and K Galois, coupons at every mesh and every prism at (ν, J), with r − err·c in place of r, give the bound #(L × B)·k_D·h·log p − r with no (1 + err) and no μ (Rectangle/Probe/Value.lean, `limit`; it is step 4 of the route of PressureLawsAndTaggedPacketsPartIV §3.7). Section 5.22 states only `price` and the route of 5.19 uses only `price`. Either drop `Mesh.limit` from the Locators line of 5.22 (line 694), or say there that it is the passage to the limit, which this roadmap does not state.

## C02 — "Fork" means two things and the list of words does not say so

In 3.14 a fork is a family A : Gal → K^(L×L) (line 469). RestrictionSpacesOfStationsPartIV §2.7, which the *Needs:* line of 5.17, the contracts and the scope list cite as "forks" (lines 614, 797 and 866), calls two clean elements of T with coprime images in F a fork. The Conventions list every other word of this kind ("flare", "Fits", "rod", "pane", "notch") and miss this one. Add a line under "Words with other meanings".

## C03 — The Dependencies of 4.15 and 6.21 omit sections that the new Conventions bullet says they use

The bullet "Hyperfinite notation" says that in 4.15 and 6.21 the type ℝˢ and the quotation ★ are those of HyperfiniteLengthCategories §§2.4 and 2.5, and that moderate elements and res are those of HyperfiniteLengthCategoriesPartII §§1.2 and 2.6. The statement of 4.15 takes a notch x ∈ ℝˢ, and its Dependencies entry (line 552) lists HyperfiniteLengthCategories §§4.9, 4.10 and 4.11 only. The statement of 6.21 uses ★Rich, "moderate at G" and res a, and its entry (line 773) lists neither HyperfiniteLengthCategories §2.5 nor HyperfiniteLengthCategoriesPartII §§1.2 and 2.6. I checked in the board's designs that these sections are where the notation is defined (the design of HyperfiniteLengthCategories, Conventions: "αˢ is the standard internal type of α (2.4)"; §2.5 "Transfer and the quotation"; Part II §1.2 "The horizon and the scales", §2.6 "The residue field and the residue map"). No edge of the merge order is lost, since both roadmaps are named on the lines. Add the sections to the two Dependencies entries and to the contracts.

## C04 — Section 5.17 lists RestrictionSpacesOfStationsPartIV §2.7 and no sentence of it uses that section

The statement and the route of 5.17 cite §§1.5(a), 2.6(a), 3.10, 3.12, 4.16 and 4.17 of that roadmap; nothing in them uses a fork or a focus (§2.7). The line is as filed (board issue 41808, §17, "RSS-IV §§5–7"), so it may stay; an implementer would be helped by a clause in the route saying where §2.7 enters (if it is the decomposition of the ghost lattice, say so), or by its removal if it does not.

## N01 — Value is defined on the lanes L and used on Gal × L

In 5.16 Value(D, w, E, c, z, ρ) is written for z : α → O_K^L and a submodule of T^L; 5.18(b) and the route of 5.19 use it for z : α → O_K^I with I = Gal × L. One clause in 5.16 ("for every finite set of lanes, written L here") would do.

## N02 — The Summary speaks of Parts II to V as if written

"after InterpolationAtRetainedPlacesPartII to InterpolationAtRetainedPlacesPartIV have built …" (line 3) and "InterpolationAtRetainedPlacesPartIV proves them" (line 807) describe board packages that are not yet roadmaps; "is to" (as the Downstream consumers write) would match.

## The pass: declarations and targets

Suggested.lean, four declarations; no section variables are in scope, and each elaborated type is its README statement.

| declaration | context | README | instances tried, values on each side | result |
| --- | --- | --- | --- | --- |
| `side` | none | 2.7 | ⌈e^0⌉ = 1, ⌈e⌉ = 3, ⌈e²⌉ = 8, ⌈e^2.5⌉ = 13, ⌈e^(−10)⌉ = 1 | agrees; equals the library's `Tin.side` |
| `log_card_le_mul_log_side` | `[Fintype I] [Fintype α] [Nonempty α]`, f injective | 2.7(b), first bound | I empty: α one point, 0 ≤ 0; α = X(1)², x = 1: log 9 = 2.197225 = 2·log 3; differences < e^x ≤ side(x) make residues injective | true, same generality; not one tactic |
| `chunk` | none | 2.11(a) | m = 3, b = 2: modulus ⌈e²/3⌉ = 3; m = 0: n / 0 = 0 in ℤ/side(b), log 0 = 0 | agrees |
| `eq_of_chunk_eq_of_modEq` | `0 < m` | 2.11(a) | (7, 1): chunks 2 ≠ 0; (10, 1): chunks 3 ≡ 0, distance 9 > e² = 7.389; modulus 1 (b − log m ≤ 0): the quotients differ by less than 1, so are equal | true; the distance hypothesis is needed; not one tactic |

README targets, 22 sections. "lib" means that I opened the named declaration of the formal library this round.

| statement | instances tried and the values computed | result | change |
| --- | --- | --- | --- |
| Conventions, witness | band (1, 2), t = 1/2: ℓ = 0.693147, μ_b = 0.5, t·ℓ = 0.346574, ⌈1.5⌉ = 2; side(x) = 1 for x ≤ 0 since e^x ∈ (0, 1] | holds | none |
| 1.1 | the nowhere-true predicate fails zero; f = (f − g) + g for the last clause of (a); A = 0 | holds (lib: Mark has the four laws) | none |
| 1.2 | 6·(1/2, 1/3) = (3, 2), 12·(1/2, 1/3) = (6, 4) = 2·(3, 2); e·h = d·k in (b); c = 0 in the constant law | holds | none |
| 1.3 | ⌈5·0.3⌉ = 2 ≥ ⌈5·0.2⌉ = 1; ⌈0.9⌉ = ⌈0.6⌉ = 1; s′ ≤ s at the supplier is a_s ≤ a_s′, b_s′ ≤ b_s, t_s′ ≤ t_s, which gives the monotonicity as routed | holds | none |
| 1.4 | A = 1: maskMap(u, v) = spray(v − u); (c): f − g and g − f both functions of the vanishing u | holds | none |
| 2.5 | route's equality ent p̄ = ent k̄ + ent map(p̄, f): e(d_p) = (e(d_p) − H(f∘σ_p)) + H(f∘σ_p) | holds (the filed route has ≤; = is true) | none |
| 2.6 | (b) at m = 0: 0 ≤ u from Sink at J empty; diagonal deck ent y ≤ 2·ent y; (d) at J empty: Envelope gives 0 ≤ u | holds (lib: Sink, repeat_bound) | none |
| 2.7 | n < ⌈y⌉ iff n < y for integer n; e^x·(e − 1) ≥ 1 for x ≥ 0; side(−10) = 1, log 1 = 0 > −9; 2e^x < e^(x+1) | holds | none |
| 2.8 | 2e³ = 40.171 ≤ e⁴ = 54.598; cube at w = 1: {0, 1, 2}, log 3 = 1.098612 ≥ 1, 2 < e; w < 0: X = {0}, entropy 0 ≥ #I·w | holds | none |
| 2.9 | ℓ = 2·log 1.5 + 4·log(4/3) = 1.961659, breadth 6 ≤ 10; 1 + 100·log 5 = 161.943791; 1 + 100·log 13 = 257.494936; route: 4 + B + breadth + ℓ ≤ 4 + o + w + 2#I(nb + 1), max(0, o + w − ℓ) ≤ max(0, w − nΣtℓ) + o; Harvest's second clause as the supplier states it | holds (lib: ceiling, same bound) | none |
| 2.10 | mcap = 1 + 2 + 0 + (1 + 100·log 12) = 252.490665; J empty | holds | none |
| 2.11 | e^w + 1 ≤ e^w(1 + e^(−g)) for g ≤ w; log 2 = 0.693147 ≤ 1.106531; log 21 = 3.044522 ≤ 3.367879; (b): g ≤ w − log m ≤ w + e^(−g) − log m | holds (lib: chunk, chunk_sep) | none |
| 3.12 | 2 + 2De^B ≤ 10De^B; e^(1+w) ≥ e^11; both clauses of Packets at the supplier give duty(…, surcharge + w, discFactor·R_K/2) and D·duty(…, w, 0), entropy D·log side(w) − mℓ − Dme^(−g) and D(log side(w) − mℓ − me^(−g)); ℚ(i): radius 3, r ≤ 4 ≤ 20 | holds | none |
| 3.13 | 2·(20 − log 2 − 2e^(−1)) = 37.142188; C·u + C·v + D·#L·(Dw − bill) per block; log 13 = 2.564949 ≥ 2.5 | holds (lib: spin, 0 < s.m n, 10 ≤ w, 1 ≤ g, all u, v) | none |
| 3.14 | twist 2p₂ − p₁ ∈ [−3, 3]; flare = log 2 + 12 = 12.693147, e^(flare − 4) = 5961.9; 2e^q ≤ e^(q+6); d = 1 against d = 2 on (u, 0) | holds (lib: twist_tag with Denomu) | none |
| 4.15 | log 1.5 + log(4/3) = 0.405465 + 0.287682 = 0.693147; x ≥ s.b and x ≤ s.a cases of the clause on t ≤ s; reversed convention id∘0 = 0 ≠ id | holds (lib: dial by the same three cases; dial_rank) | none |
| 5.16 | k_D = 0: 𝔡 = R, values are the ρ ≤ 0; t ≤ 0.2/1.5 = 0.133333 and t ≥ 0.2 | holds; (a), (c), (d) rest on library steps not opened | none |
| 5.17 | m = 0: β_X = 1, g_X = F; K = ℚ | holds | C04 |
| 5.18 | m = 0: Θ = F^L, both lengths 0 | holds | N01 |
| 5.19 | 4·(2·log 2·(1 + e^(−1)) + e^(−1)) = 9.056652 = 5.545177 + 3.511475; pane (m, dusk) of the coupon is the pane of hypothesis 3; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors at the supplier, so 5.22 applies | holds (lib: discount, lint) | none |
| 5.22 | p = 2, N = 10: 0.720167 ≤ 0.752897, 0.717735 ≤ 0.742897; p = 3, N = 5: depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151, 0.024573; len(floor) = μ·log(q^(Nkd))/log q with the supplier's len | holds (lib: price, 0 ≤ h, flow laws, Probing, unrelated field) | C01 |
| 6.20 | masses 1/2, 1/3: 1 + 2 + 4 + 1 = 8 codes, n ≤ 6; #dyadic(0) = 2 | (a) holds; (b)–(d) not checkable against their supplier | none |
| 6.21 | I empty: count 0, cap 0, dimension 0 | holds | C03 |

## Supplier citations

Every id below was looked up at the place named in the third column (the open head of the roadmap, the board's package of PressureLawsAndTaggedPacketsPartIII, or the board's design of the three HyperfiniteLengthCategories roadmaps), and the note is the cited section's title there. "yes" in the fourth column means that I read the statement this round and it covers the use; "subject matches" means that the section exists with that subject and I did not reread its statement this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | Worlds: hits, quietness, tags and carrying |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, open head | subject matches | Setups, desks and tags |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | subject matches | Budgets, the entropy preorder and packing |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes, open head | subject matches | Setups, desks and tags |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | Two-sided ghost sequences |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | Worlds: hits, quietness, tags and carrying |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes, open head | subject matches | Setups, desks and tags |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes, open head | subject matches | The world rules |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | Harvest; statement read this round |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, board package | subject matches | The prism statement holds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, board package | yes | Branch kernels, the tag rule and WAPI; statement read this round |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | subject matches | The calculus of tags |
| 1.3 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | subject matches | Reveals, merges, holding and vanishing |
| 1.4 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading; statement read this round |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | Decks |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | subject matches | Reveals, merges, holding and vanishing |
| 2.5 | RestrictionSpacesOfStations §4.14 | yes, open head | subject matches | Charges, kernels and gaps |
| 2.5 | RestrictionSpacesOfStations §4.16 | yes, open head | subject matches | Domination as a marginal |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | subject matches | Budgets, the entropy preorder and packing |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | yes, open head | subject matches | Independent products and powers of decks |
| 2.6 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | Flows, contexts, dominance and rebates |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | The flow laws |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading; statement read this round |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | subject matches | Consequences of the flow laws |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | Decks |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | subject matches | Rank, entropy, data processing and the Ruzsa inequality |
| 2.6 | RestrictionSpacesOfStations §4.15 | yes, open head | subject matches | Quotes and the height b |
| 2.6 | RestrictionSpacesOfStations §4.16 | yes, open head | subject matches | Domination as a marginal |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | subject matches | Budgets, the entropy preorder and packing |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | yes, open head | subject matches | Independent products and powers of decks |
| 2.8 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | Flows, contexts, dominance and rebates |
| 2.8 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | The flow laws |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | Decks |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | subject matches | Rank, entropy, data processing and the Ruzsa inequality |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | subject matches | Budgets, the entropy preorder and packing |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | Harvest; statement read this round |
| 2.9 | RestrictionSpacesOfStations §1.4 | yes, open head | subject matches | Kits |
| 2.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | Coordinates at a station; statement read this round |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading; statement read this round |
| 2.10 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | Harvest; statement read this round |
| 2.10 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | subject matches | Consequences of the flow laws |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | subject matches | Rank, entropy, data processing and the Ruzsa inequality |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | subject matches | Reveals, merges, holding and vanishing |
| 2.10 | RestrictionSpacesOfStations §1.4 | yes, open head | subject matches | Kits |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 2.10 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | Coordinates at a station; statement read this round |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, open head | subject matches | Reads, tests and recoverability |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | The flow laws |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading; statement read this round |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | subject matches | Consequences of the flow laws |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | yes, open head | subject matches | Batches and excess |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading; statement read this round |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes, open head | yes | Packet estimates; statement read this round |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, board package | yes | Branch kernels, the tag rule and WAPI; statement read this round |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes, open head | subject matches | Tilings, lattice points and volumes |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | subject matches | The calculus of tags |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, open head | subject matches | Batches from images and reveals; sealed batches |
| 3.12 | RestrictionSpacesOfStations §1.4 | yes, open head | subject matches | Kits |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | Coordinates at a station; statement read this round |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading; statement read this round |
| 3.13 | PressureLawsAndTaggedPackets §2.12 | yes, open head | yes | Packet estimates; statement read this round |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | subject matches | Reveals, merges, holding and vanishing |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, open head | subject matches | Batches from images and reveals; sealed batches |
| 3.13 | RestrictionSpacesOfStations §1.4 | yes, open head | subject matches | Kits |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 3.13 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | Coordinates at a station; statement read this round |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 3.14 | RestrictionSpacesOfStations §1.1 | yes, open head | subject matches | Sizes of numbers and matrices |
| 3.14 | RestrictionSpacesOfStations §1.4 | yes, open head | subject matches | Kits |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | Coordinates at a station; statement read this round |
| 4.15 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, open head | subject matches | Roofs and the parameters of a station |
| 4.15 | RestrictionSpacesOfStations §3.11 | yes, open head | subject matches | Projectors and radial views |
| 4.15 | RestrictionSpacesOfStations §3.12 | yes, open head | subject matches | Approximate inclusion, split subobjects, sized views |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | subject matches | Widths and live slots |
| 4.15 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches | Spaces, laws, plots, legal elements |
| 4.15 | HyperfiniteLengthCategories §4.10 | yes, board design | subject matches | Legality on internal types |
| 4.15 | HyperfiniteLengthCategories §4.11 | yes, board design | subject matches | Closure rules of legality |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | subject matches | The horizon and the scales |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | yes, board design | subject matches | Density of scales |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches | The residue field and the residue map |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, board design | subject matches | Length categories at a scale |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | subject matches | Wire maps that descend; binary products |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | subject matches | Maps, images and kernels |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | subject matches | Injective and surjective maps; isomorphisms |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | Two-sided ghost sequences |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | Worlds: hits, quietness, tags and carrying |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, open head | yes | The rebates; statement read this round |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | subject matches | The calculus of tags |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | Relative indices, lengths and gaps |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | The localised ring and its lattices |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | Reduction modulo an element; clean elements |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | Crates |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | Atlases, chips and cells; statement read this round |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, board package | yes | Branch kernels, the tag rule and WAPI; statement read this round |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | The localised ring and its lattices |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | Reduction modulo an element; clean elements |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes, open head | subject matches | Canonical lattices and cuts |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes, open head | subject matches | Forks: the Chinese remainder theorem in F |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | Crates |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | yes, open head | subject matches | Branch powers and stitching |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | yes, open head | subject matches | The separated lattice and representatives |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | subject matches | Lanes, matrix maps and masts |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | subject matches | Cabins, lattice options and power lattices |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | subject matches | Letters |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | Relative indices, lengths and gaps |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | The localised ring and its lattices |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | Reduction modulo an element; clean elements |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | yes, open head | subject matches | Branch powers and stitching |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | yes, open head | subject matches | The separated lattice and representatives |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | subject matches | Lanes, matrix maps and masts |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | subject matches | Cabins, lattice options and power lattices |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | subject matches | Letters |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | yes, open head | subject matches | Setups, desks and tags |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | yes, open head | yes | Sensors and the pressure laws; statement read this round |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, board package | yes | Branch kernels, the tag rule and WAPI; statement read this round |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, open head | yes | The rebates; statement read this round |
| 5.19 | RestrictionSpacesOfStations §1.4 | yes, open head | subject matches | Kits |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | Stamps, slots and cells; statement read this round |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | Coordinates at a station; statement read this round |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | Atlases, chips and cells; statement read this round |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | yes, open head | subject matches | Lands |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | yes, open head | subject matches | Density and volume |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | yes, open head | subject matches | Rods and pens |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | yes, open head | subject matches | Winds: gusts, ballasts, strokes, jibs and nibs |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | yes, open head | subject matches | Rooms, ghosts and berths |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | yes, open head | subject matches | Notes, taxes and visas |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | Two-sided ghost sequences |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | Worlds: hits, quietness, tags and carrying |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | yes, open head | subject matches | Reads, tests and recoverability |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | Flows, contexts, dominance and rebates |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | The flow laws |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | yes, open head | subject matches | Probing |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, board package | subject matches | Witt prisms |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | Relative indices, lengths and gaps |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | Crates |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | Atlases, chips and cells; statement read this round |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | subject matches | Grids, shapes, contexts, clocks, tables and catalogs |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | subject matches | Blocks, bundles and their prices |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head | subject matches | The tower of scales |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | yes, open head | subject matches | Rolls, coupons and palettes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | subject matches | The inventory contract |
| 6.20 | SimultaneousArithmeticRealization §2.7 | not openable | not checked | no text of this roadmap is readable here; see Not verifiable |
| 6.20 | SimultaneousArithmeticRealization §2.8 | not openable | not checked | no text of this roadmap is readable here; see Not verifiable |
| 6.20 | SimultaneousArithmeticRealization §3.12 | not openable | not checked | no text of this roadmap is readable here; see Not verifiable |
| 6.20 | SimultaneousArithmeticRealization §3.13 | not openable | not checked | no text of this roadmap is readable here; see Not verifiable |
| 6.20 | SimultaneousArithmeticRealization §3.15 | not openable | not checked | no text of this roadmap is readable here; see Not verifiable |
| 6.21 | GlobalAndLocalRegisters §2.5 | yes, open head | subject matches | Inputs |
| 6.21 | GlobalAndLocalRegisters §3.7 | yes, open head | subject matches | Registers and arrows |
| 6.21 | GlobalAndLocalRegisters §3.8 | yes, open head | subject matches | The register signature |
| 6.21 | GlobalAndLocalRegisters §3.9 | yes, open head | subject matches | Bundles, capacity, cost and entropy readers |
| 6.21 | GlobalAndLocalRegisters §5.13 | yes, open head | subject matches | The mill |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | subject matches | Blocks, bundles and their prices |
| 6.21 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches | Spaces, laws, plots, legal elements |
| 6.21 | HyperfiniteLengthCategories §4.10 | yes, board design | subject matches | Legality on internal types |
| 6.21 | HyperfiniteLengthCategories §4.11 | yes, board design | subject matches | Closure rules of legality |
| 6.21 | HyperfiniteLengthCategories §4.12 | yes, board design | subject matches | Packing, quantifiers over testable types, sections, selection |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | subject matches | Legal residue families; small types |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | subject matches | Residue sums and averages at a scale |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | subject matches | Detection, length, rank–nullity and modularity for zones |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | subject matches | Maps, images and kernels |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board design | subject matches | Hyperfinite products and meets |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, board design | subject matches | Weights and the dimension of a hyperfinite product |

## Verified sound

- Declarations read: 4 of 4, each against its README statement and its elaborated type; no section binder can be lost, there being no `variable`.
- Targets read: 22 sections and the Conventions, every line; 56 Checks read, every numerical value in them recomputed, all true; none holds for the wrong object as well.
- Locators verified: 14 of OAI26TSF and OAI26BSD, all at the printed numbers and pages given (OAI26TSF lines 8523, 8551–8560, 8563, 8593, 8601, 8643, 8660–8680, 8698, 8782, 19906, 19918, 20230, 20276; OAI26BSD lines 2439, 2518, 3067, 3077, 3341); 48 library files named on the Locators lines and in the References found at the cited commit, and the about 190 declarations named on the Locators lines found in them by search; 12 statements opened and compared (Mark, Sink, side, chunk, chunk_sep, ceiling, spin, twist_tag, dial, dial_rank, Mesh.price, discount).
- Mathlib names at the pin: `IsLocalization.exist_integer_multiples_of_finite`, `exists_integral_multiples` (root namespace), `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Algebra.TensorProduct.basis`: all present with the stated content. Neither pinned library has setups, desks, radial views or power tags, so no headline is statable, as the docstring says.
- Sibling citations checked: 175 on the *Needs:* lines, 170 resolved (table above), 5 not openable.
- Ownership: no open roadmap and no roadmap on main states hearing, the dye mask, orePi, RichAt, wise restriction systems or mesh coupons; the record of the one addition names this roadmap as the place of 5.22, which is right while PressureLawsAndTaggedPacketsPartIV is an open pull request, and 5.22 says where it belongs.
- Policy: the change touches only the package folder; no `set_option`, no `lemma` declaration, no sorried definition, no gap, no line number of a source or a library file, no machine path in the README, the Lean file or the manifest.
- Dependency check: `depcheck: 160 roadmaps, 849 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Fidelity to the filed text (board issue 41808): the scope, status and notation paragraphs and §§1–21 were compared with the README. The filed citation of §2 and §14 to a roadmap on common denominators is carried as the Mathlib declarations, as the package's report records; 3.14(b) and 2.6(b) are back at the filed scope of their hypotheses; 5.22 states as a section what the filed §19 cites inside the route of PressureLawsAndTaggedPacketsPartIV §3.7.

Filed text: 21 sections compared; departures: none

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13, 3.15 (6.20(b)–(d)) and §§3.15(e), 4.16, 4.17 (Boundaries): the roadmap has no text on main, in an open roadmap pull request or in this checkout of the board; only its filed text, its triage and two reviews of its design are here. The reviews do speak of sections 3.12, 3.15(e) and 4.17, which agrees with the ids cited.
- HyperfiniteLengthCategoriesPartV §1.2(d), GlobalAndLocalRegistersPartV §6.16(d), SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousNearMinimizers §4.21 and ObstructionToMixingPartIII §6.21 (Boundaries, prose): not opened; no statement of this roadmap uses them.
- The library steps behind 5.16(a), (c), (d) and 5.17(a) (Ray, Dual, Extend, ScalarHit, Dispatch): the files and names exist; I did not read the proofs.
- 144 of the 170 resolved citations: the section exists with the subject used; I did not reread its statement this round.

## Questions for the author

- In 5.17, where does RestrictionSpacesOfStationsPartIV §2.7 enter (C04)? I could not find the step.

## Source issues

- none

## For the human reviewers

- Scope: whether 6.20(b)–(d) may rest on SimultaneousArithmeticRealization before that roadmap has an accepted text and a place in the merge order, or should move to a later part (a departure from board issue 41808, §20).
- Licence: `side` and `chunk` in `packages/InterpolationAtRetainedPlaces/Suggested.lean` have the names and bodies of openai/math, lean/OAI/NumberTheory/RankCircuits/Rectangle/Tin.lean and Frost/Granule.lean (Apache 2.0 per the filed text); the two theorems are restated under other names.
- Licence: all three sources are machine-written, unrefereed preprints or code of one publisher; the scope rests on maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "14994698dc8ddb3386670ef4113fede995698b6b", "job": "RT-InterpolationAtRetainedPlaces~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
