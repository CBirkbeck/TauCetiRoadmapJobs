<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44996#issuecomment-8057582052 -->
Red team round 1 pass a (claude) of 619ecda

Verdict: needs_changes

**Source independence:** 8 passages compared with 2 sources, none shared; largest share OAI26lib, 71 of 120 locators; contents compared with OAI26lib (its files under RankCircuits/Flow, RankCircuits/DeskTheory and EllipticRank/Gate) and with OAI26TSF: independent of the manuscript's contents, and in the order of the library's files where the needs lines force it.

**Research link:** The headlines restate, for a theater and a shard, the translation of depths of Section 8.7, the table passages of Section 9.5 and the entropy estimates in the proof of Theorem 14.4 of OpenAI (2026), Finiteness of Tate–Shafarevich groups (preprint, unrefereed), as its formal library has them; it rests on the README's comparison and on both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection, whose library at commit 25d68c0 carries the four headlines (42 cited files, no `sorry`). Field: mathematics (entropy inequalities for flows). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Item 6 of the comparison says the manuscript bounds gate coefficients by "e^22 bits"; the manuscript's bound is e_22 bits, with e_j = exp((log d)^j), as the filed text has it

   A reader who opens Definition 9.29 to see how far the entries in {−1, 0, 1} of this part are from the manuscript's gates is told a fixed bound of about 3.6·10^9 bits, where the manuscript's bound grows with d. The sentence is also a departure from the filed text, §23 item (6) of board issue 41548, which reads "not e_22-bit coefficients".

   How I know. In the manuscript e with a number is a subscripted quantity, not a power of e: Theorem 9.27 fixes "e_99 ≤ n ≤ e_101, where e_j = exp((log d)^j)" under "Geometric and arithmetic data" (p. 260; OAI26TSF lines 12968–12969), and Example 8.54 takes (L, B, U, G) = (e_14, e_15, e_16, e_18) with the same e_j (p. 220; OAI26TSF lines 10977–10978). The text extraction prints subscripts on the line, so Definition 9.29 (p. 262; OAI26TSF line 13044) shows "exp(e 22) nonzero terms" and "at most e22 bits": these are exp(e_22) and e_22. Theorem 14.4 (2) (p. 391; OAI26TSF line 19540) speaks likewise of coefficients of O(e_21) bits. At d = 10^6, log d ≈ 13.8 and e_22 = exp(13.8^22) ≈ exp(1.2·10^25), against e^22 ≈ 3.6·10^9. The change from e_22 to e^22 was made when the design was repaired, on the strength of the same extracted line; the filed wording was right.

   Smallest repair, in item 6 of "Comparison with the manuscript" (line 769): replace "not coefficients whose signed representatives have at most e^22 bits" by "not coefficients whose signed representatives have at most e_22 bits, where e_j = exp((log d)^j) (M2, Theorem 9.27, p. 260)". Its row under the filed text then reads `same` for §23 (6).

**Summary.** One finding (P2), one format note and one question. The statements of Layers 1 to 6, their constants and their routes agree with the formal library they are taken from, file by file, and every inequality among the scales that a route writes out was recomputed. The finding is a misreading of the manuscript's notation in the comparison. Separately, three suppliers of Layers 2 to 6 have no text in the repository; an earlier round settled that as not actionable here, and it is put to the human reviewers below.

## N01 — The remark closing 4.13 writes a depth as t

"the forward fee (|t| + |b|)·s^8·vol a at |t|, |b| ≤ 1" (line 497) uses t for a depth, while t is the theater in the first line of the same section and 4.11(c) writes this fee with d. Writing (|d| + |b|) there, as 4.11(c) and the Summary do, keeps one letter for one thing.

## Questions for the author

- 6.19(a) takes from ActivationOfProjectedProductsPartII §2.6(c) that a seat of the fresh sector station on J is typed on J, and 4.12(a) takes the openness of a fresh sector station from its §4.16(c). In the draft of that roadmap that I could read on the board (not accepted, not in the repository), §2.6(c) is about the pad station of a kind, and the type, slope and height of a single fresh sector station "for all costs, with no kit, estate or world rules" are a section of their own (numbered 1.18 there), on which §§2.6(c) and 4.16(c) rest. Is the type of the fresh seat meant to come from that section with §2.6(b)? I could not settle it: the supplier has no text to check against. It matters because PressureLawsAndTaggedPacketsPartIV §5.11(a) gives height 0 and e = mass(K)·log #α only for kits with an estate, and no statement of this part assumes an estate.

## The adversarial pass

`Suggested.lean` declares nothing (0 declarations; its namespace is empty), so there is no declaration table: the four headline theorems are named in its module docstring with what each lacks, and I confirmed that the pinned Mathlib and Tau Ceti have no flow, deck, kit, reel, trace or studio (the only "flow" objects are `TauCeti/Combinatorics/Network/Flow.lean` and `Mathlib/Dynamics/Flow.lean`, unrelated). No headline is statable; nothing is padding.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (F3) n ≤ k ≤ H² | k·log 2 ≤ G·n, log 2 ≥ 1/2 | k ≤ 2G·n ≤ G^64·H ≤ H²; k ≥ n/log 2 ≥ n | holds | none |
| (F4) 100·ε·M ≤ s^5 | M^10000 ≤ 1/ε, M ≥ s^(−1000) | 100·ε·M ≤ 100·M^(−9999) ≤ 100·s^(9999000) | holds | none |
| (F5) d^100000 ≤ 1/s | library: d^10000 ≤ N ≤ H, H^10000 ≤ 1/s | d ≤ s^(−10^(−8)), so d^100000 ≤ s^(−1/1000) | holds (weaker than the library's) | none |
| 1.1(e) first inequality | route with q = p̄ packing y | ent(b+φy+φx) ≤ ent(b+φq+φy+φx) ≤ ent(b+φq) + [ent(q+y) − ent q] + [ent(q+x) − ent q] ≤ ent(b+φy) + δ(y) + ent(y+x) − ent y, with δ(y) = ent(y+y) − ent y | holds | none |
| 1.1(e) second and third | b = 0, x = y; A × A with Δ(α) = (α, −α) | δ(φy) ≤ 2δ(y); χ = φ ⊕ ψ sends prod(x, x) to φx + ψx and χ∘Δ = φ − ψ; 2δ(x) + 3δ(x) = 5δ(x) | holds | none |
| 1.1(e) third at φ = ψ | map(x, 0) = point 0 | both sides equal up to 5δ(x) ≥ 0 | Check true | none |
| 1.1(f)(i) (grade) | kernel clause at ticket 0, depths 0 | ht_q + r₀ + rebate ≤ liquid_d(exact(0, f)) ≤ ht_d; ht_y ≤ #I(r₀ + η); sum ≤ ht_d + η | holds against Grading as its owner states it | none |
| 1.1 preorder Check | point(a) against a two-point fresh deck | ent(point a) = 0 < log 2 | not symmetric, not trivial | none |
| 1.2 empty product; block over two points | I = ∅; #I = 2, ent x = log 2 | ent 0 = 0·ent x; ent(block) = 2·log 2 against log 2 for the diagonal | Checks true | none |
| 2.3(a) common lift | two lifts with fibers of sizes 2 and 3; the empty family | common fiber 2·3 = 6 = 3·2; empty product is a point, a shard | holds | none |
| 2.3(b) E(s) = size(u)·E(r) | E(r) = n·#(r × rows)·W | #(s × rows) = #I_u·#(r × rows) | holds | none |
| 2.24 | α a point; α two points | e = log 1 = 0; e = log 2 by the law pair on the step core(0) → core(1) of length 1; height ≤ pot(0) − cap ≤ 0 and ≥ 0 | holds; matches the library's germ and its promotion | none |
| 2.5(b), (c) | null pile; a lift of size m | deck point(0) = 0, e = 0/E(r), ht = 0/Z(r); e(copy) = m·e(d_x)/(m·E(r)); ht(copy) ≤ m·ht(d_x)/(m·Z(r)) | holds | none |
| 3.7(b) Safe(a, b, 0, 0, 2b) | b = 1/2, q = 1/2; b = 0.6, q = 0.6; η = 0 | (1+1)·(1/2) = 1; 2.2·0.4 = 0.88 < 1; 1 ≤ 1 − q forces q ≤ 0 | holds exactly for 0 ≤ a ≤ b ≤ 1/2; both Checks true | none |
| 3.7(c) | η = 2b in err = ℓ + 3η·xCap | (xCap − val) + 6b·xCap | holds | none |
| 3.8(b) | ℓ = 0, μ = s²; ℓ = 1 | val = (1 − s²)·xCap, equality; val = 0 ≥ −s²·xCap | holds | none |
| 3.9(a) mixed point | per coordinate | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 < span/2, using span ≥ ε and 100·ε·M ≤ s^5 | holds | none |
| 3.9 Check, direction of the mix | hop(i) has H-coordinate 2·offset(i) = ±2ε/s^100 | centre of fuelSite(i) at 2/(ε·s^100), half-width s^100/(2ε); (1 − v)·y exceeds 1.9/(ε·s^100) | Check true | none |
| 3.9(b) load and claim | vol a ≤ H² | 2s^(−8)·H²·ε ≤ s^10/ε² as 2H²ε³ ≤ s^18; s³ + 10^4·s^10 ≤ s² | holds | none |
| 3.9(d) table fee | #Bis ≥ s^(−4), leak = H·δ | (2k + 2/δ)·H·leak = 2kH²δ + 2H² ≤ s^(−3)/2 ≤ #Bis·s/2; s²·G² ≤ s/2 | holds | none |
| 3.9(d) ceiling | s = 10^(−1) (arithmetic only); s^(−4) not an integer | #Bis = 10^4 = s^(−4); ⌈x⌉ < x + 1 ≤ 2x for x ≥ 1 | holds | none |
| 4.11(c) | q = v, d = 0, b = 1; d = b = 0; q ≤ 2ε² | 1 ≤ 1 + s^8(1 − v); 0 ≤ 0; d·q ≤ \|d\|·s^8·(1 − q) | holds; with depth b·v the right side is s^8(1 − v) + v² | none |
| 4.12(b) | xCap = vol a, val ≥ (1 − 2s²)·vol a, b = 2v | (2s² + 12ε²)·vol a ≤ 14s²·vol a ≤ vol(a)/N as N ≤ s^(−1/10^4); row 0 is one of 2N rows | holds; vol a = 0 gives 0 ≤ 0 | none |
| 4.13(b)–(d) | vol a ≤ H; the empty shape | s^8·H ≤ 1/H; 2/N ≤ 1/G^64; both fees 0 against dust > 0 | (b), (c) follow from (d) | none |
| 4.13, both wrong translators | T ≡ 0; T = identity | Active fails for c < vol α; Forward fails for c < vol α (the supplier's Checks) | the machine's two fees exclude them | none |
| 5.14(c) | c = d − 2δ\|d − e\|; d = e | c ≤ d − q(d − e) on [0, 2δ]; fee 2δ\|d − e\|·G² ≤ \|d − e\|·H·δ; fee 0 at d = e | holds | none |
| 5.15(b) | V₁ = V₂ with w₁ = w₂ = c = 1; c = 0 | left side 2·β against β; empty sum | interior-disjointness needed; Check true | none |
| 5.17(b) | L ≥ 1, ρ ≥ 0; deficit H·leak in 3.8(c) | conclusion trivial; (2k + 2/δ)·H·leak is the term of 3.9(d) | consistent with 3.8(c) and 3.9(d) | none |
| 5.17 fan | counting | #Bis·#(r × rows)·#(slots × D) = #r·#Bis·#(slots × D × rows) | bijection of equal finite sets | none |
| 6.19(c) | y centred near x; Φ = Ψ | (H(x − y) + d) + s³·vol a + (H(x − y) + e) ≤ 3s³·vol a + d + e; 0 ≤ 3s³·vol a + 2d | holds | none |
| 6.20(a) | slopes at the tag | fuel slope ≥ 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε > 2d | holds; without the division by v the slope 2ε/s^100 ≤ 2 would lie among the cell slopes | none |
| 6.21(c), (d) | losses 2s^5 and 2s^5; s^8·vol S ≤ s^5 | 3s³·G² + 4s^5 ≤ s² as 3s·G² + 4s³ ≤ 1; s^5 + s² ≤ 1/H | holds | none |
| 6.22(a) | p = ua x, q = ub x, m = uc x + ac u, n = v | syndromes 0, last column y + response(x); in general s^5 + s^5 + 2s^5 + 2s^5 = 6s^5 | holds | none |
| 6.22(b) add lyric | 𝒯_a = 𝒯_b with an entry 1 (the sum has an entry 2) | response is 0 by exact additivity in the table, which needs no signed cell table | holds | none |
| Summary against 4.11–4.13, 5.17, 6.21, 6.22 | each clause of the four headlines | the same constants and hypotheses as the sections | agree | none |

## Supplier citations

Every section of the README is new, so every cross-roadmap item of every needs line is listed. "Open head" is the head of the open pull request that adds the cited roadmap: PressureLawsAndTaggedPackets at 4300cfd, PressureLawsAndTaggedPacketsPartII at b8bf580, PressureLawsAndTaggedPacketsPartIV at 9924448, PressureLawsAndTaggedPacketsPartV at aa68aba, SimultaneousFeasibilityOfPricesPartII at 2c424ca, SimultaneousFeasibilityOfPricesPartIII at cd8f9a2. The board drafts are the designs of SimultaneousArithmeticRealization and ActivationOfProjectedProductsPartII on the board's design branches (not accepted); no draft of ActivationOfProjectedProducts could be read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, the order ≤ on tests |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, Q_c, ent_c, e, Dom with spectators, requests and rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws: heights ≥ 0, product law, monotonicity under reveals, ent ≤ rangeLog |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, liquid with ht = liquid(0), Carries, Vanish |
| 1.1 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: fresh desk, ticket, merge, image, kernel clauses and the block; the route of 1.1(f)(i) recomputed against them |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks, mk, push, map, prod, point, sums, retime, support; dropping a factor; prod = map(inl) + map(inr) |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | rank, ent, FullAt, Full, data processing for full decks (last bullet of (c)), entropy of sums (d), defect and excess 3δ (f) |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, the order ≤ on tests |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, Q_c, ent_c, e, Dom with spectators, requests and rebates |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws: heights ≥ 0, product law, monotonicity under reveals, ent ≤ rangeLog |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks, mk, push, map, prod, point, sums, retime, support; dropping a factor; prod = map(inl) + map(inr) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | rank, ent, FullAt, Full, data processing for full decks (last bullet of (c)), entropy of sums (d), defect and excess 3δ (f) |
| 2.3 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.3 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.3 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, at its open head | yes | grids, shapes, 𝕜-linear Hom, labels, coordinate bijection, vol |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | rank, ent, FullAt, Full, data processing for full decks (last bullet of (c)), entropy of sums (d), defect and excess 3δ (f) |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, Q_c, ent_c, e, Dom with spectators, requests and rebates |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws: heights ≥ 0, product law, monotonicity under reveals, ent ≤ rangeLog |
| 2.4 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, liquid with ht = liquid(0), Carries, Vanish |
| 2.4 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: fresh desk, ticket, merge, image, kernel clauses and the block; the route of 1.1(f)(i) recomputed against them |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, rolls, stocks, ready reels, stations, the setup of a kit, residual and flight, Traffic with its three clauses, API on heights and on the desk of a ready reel |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI |
| 2.4 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.4 | ActivationOfProjectedProductsPartII 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, at its open head | yes | the laws free and pair (pair gives d·log #α on a step of length d) |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, rolls, stocks, ready reels, stations, the setup of a kit, residual and flight, Traffic with its three clauses, API on heights and on the desk of a ready reel |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws: heights ≥ 0, product law, monotonicity under reveals, ent ≤ rangeLog |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, rolls, stocks, ready reels, stations, the setup of a kit, residual and flight, Traffic with its three clauses, API on heights and on the desk of a ready reel |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks, mk, push, map, prod, point, sums, retime, support; dropping a factor; prod = map(inl) + map(inr) |
| 2.5 | ActivationOfProjectedProductsPartII 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.5 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.5 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.5 | SimultaneousArithmeticRealization 3.12 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 2.5 | SimultaneousArithmeticRealization 3.13 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.6 | ActivationOfProjectedProducts 1.1 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 1.2 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 4.9 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, at its open head | yes | trampolines (six clauses), the bounce, (b) with err = ℓ + 3ε |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, the order ≤ on tests |
| 3.7 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.7 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.7 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 3.7 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.7 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.7 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, at its open head | yes | trampolines (six clauses), the bounce, (b) with err = ℓ + 3ε |
| 3.8 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.8 | ActivationOfProjectedProductsPartII 4.14 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.8 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.8 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.8 | SimultaneousArithmeticRealization 1.1 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.8 | SimultaneousArithmeticRealization 2.7 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | ActivationOfProjectedProductsPartII 4.14 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 3.9 | SimultaneousArithmeticRealization 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | SimultaneousArithmeticRealization 1.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 3.9 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, at its open head | yes | grids, shapes, 𝕜-linear Hom, labels, coordinate bijection, vol |
| 4.10 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 4.10 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 4.10 | ActivationOfProjectedProductsPartII 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.10 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 4.10 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.10 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.10 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.11 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 4.11 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.11 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.11 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 4.12 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 4.12 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 4.12 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 4.12 | ActivationOfProjectedProductsPartII 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.12 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 4.12 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 4.12 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | defines the fresh sector station (crown reel, promoted); its clause (a) is for kits with an estate, and 4.12 takes rate and height from ActivationOfProjectedProductsPartII instead |
| 4.12 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.12 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, at its open head | yes | dust = 1/H, fee(v) = dust + v/G^64, G^64 ≤ M ≤ H |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, at its open head | yes | machines, Works (1)–(11), Forward at fee (|t| + |b|)·c, Active |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.14 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 5.14 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.14 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.14 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 5.14 | SimultaneousArithmeticRealization 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.14 | SimultaneousArithmeticRealization 1.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.14 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.14 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.15 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 5.15 | ActivationOfProjectedProductsPartII 3.12 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.15 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.15 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 5.16 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.16 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 5.16 | SimultaneousArithmeticRealization 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.16 | SimultaneousArithmeticRealization 1.4 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.16 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.16 | SimultaneousArithmeticRealization 3.14 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 5.17 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 5.17 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 5.17 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 5.17 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 6.18 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 6.18 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 6.18 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 6.19 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 6.19 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order; no draft readable | not checked | written without a section sign; see the human reviewers' section |
| 6.19 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 6.19 | ActivationOfProjectedProductsPartII 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.19 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.19 | ActivationOfProjectedProductsPartII 3.12 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.19 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | statement compared with the board draft: agrees |
| 6.19 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.19 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.20 | ActivationOfProjectedProductsPartII 3.12 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.20 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.20 | SimultaneousArithmeticRealization 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.20 | SimultaneousArithmeticRealization 1.4 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.20 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.20 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.22 | SimultaneousArithmeticRealization 1.2 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |
| 6.22 | SimultaneousArithmeticRealization 3.14 | no: no text on main, at an open head or in the merge order; a board draft has the section | draft only | heading and clause letters present in the board draft; statement not compared |

Citations outside the needs lines, opened at the same heads: PressureLawsAndTaggedPackets §§1.1, 2.1 (WAPI), 2.10 (Good) and 2.12 (Packets); PressureLawsAndTaggedPacketsPartIII §3.7 (PrismAPI is defined there); PressureLawsAndTaggedPacketsPartXI §§1.2(b) and 2.5(a); SimultaneousFeasibilityOfPricesPartII §§0.4, 0.12(e) and 5.17(e) (the inventory theorem); SimultaneousFeasibilityOfPricesPartIII §4.13(f); ActivationOfProjectedProductsPartV §3.14 (clause (d): under WAPI, studios with an arena that is a bank at an embedding into ℂ_2); on main, EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a. Each states what the README says of it. The section on entropy of products of independent labels in groups is not on main; PressureLawsAndTaggedPacketsPartV adds it to EntropyAndSourceCoding Layer 1, and the README names it by description, which is right while it is not there.

## Dependency and section checks

Dependency check:

    depcheck: 125 roadmaps, 588 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check (pull-request numbers left out of the quoted line):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at 4300cfd); PressureLawsAndTaggedPacketsPartIV (at 9924448); PressureLawsAndTaggedPacketsPartV (at aa68aba); SimultaneousFeasibilityOfPricesPartII (at 2c424ca); PressureLawsAndTaggedPacketsPartII (at b8bf580); SimultaneousFeasibilityOfPricesPartIII (at cd8f9a2)
    sections: 0 finding(s) against 9adf0f5d9c51 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both are clean because the 102 citations of the three suppliers without text carry no section sign and are read by neither check; see the human reviewers' section.

## Copyright, licences and scope

Wording: eight passages set beside their sources (4.12(b), 3.7(b), 3.9(d), 4.11, 6.21(d) against the library's comments in Gate/Move/Free.lean, Gate/Drum/Return.lean, Gate/Cert/Use.lean, Gate/Hop/Basic.lean and Gate/Song/Band.lean; comparison items 1, 3 and 9 against OAI26TSF Definition 8.56, Definition 8.58 and the passage on p. 393); the longest run shared is five words around "at most 4δ in depth", which the estimate forces. Arrangement: the manuscript's order (Sections 8.1, 8.7, 9.5, 14.3) is not the README's; against the library, each section corresponds to one to three files (1.1 Flow/Pack and Raw, 1.2 Flow/Pi, 2.3 Ord/Lift and Copy, 2.4 Ord/Family and Solo, 2.5 Ord/Pile, 3.6 Lesson, 3.7 Drum/Return, 3.8 Cert/Common, 3.9 Hop/Cert and Cert/Use, Layer 4 Move, Layer 5 Wave, Layer 6 Song), with Wave/Cross and Wave/Square moved to 6.20 and DeskTheory/Fresh to 2.24. That order is the one the needs lines force (1.1 → 1.2 → 2.3 → 2.4 → 2.5; 3.6 → 3.7; 3.8 → 3.9 → 4.10 → 4.11 → 4.12 → 4.13; 3.9, 4.10 → 5.14 → 5.16 → 5.17; 6.18 → 6.19 → 6.20 → 6.21 → 6.22), so it is no finding; the correspondence with the files is put to the human reviewers. Reuse: `Suggested.lean` declares nothing; no table, figure or list is taken over.

Source independence: 8 passages compared with 2 sources, none shared; largest share OAI26lib, 71 of 120 locators; contents compared with OAI26lib (its files under RankCircuits/Flow, RankCircuits/DeskTheory and EllipticRank/Gate) and with OAI26TSF: independent of the manuscript's contents, and in the order of the library's files where the needs lines force it.

Research link: The headlines restate, for a theater and a shard, the translation of depths of Section 8.7, the table passages of Section 9.5 and the entropy estimates in the proof of Theorem 14.4 of OpenAI (2026), Finiteness of Tate–Shafarevich groups (preprint, unrefereed), as its formal library has them; it rests on the README's comparison and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection, whose library at commit 25d68c0 carries the four headlines (42 cited files, no `sorry`). Field: mathematics (entropy inequalities for flows). No cited author matches the pull request's author.

## Verified sound

- README: read whole (889 lines); 24 sections (1.1, 1.2, 2.3, 2.4, 2.24, 2.5, 3.6–3.9, 4.10–4.13, 5.14–5.17, 6.18–6.22 and the comparison), 48 Checks read, each evaluated against its section; those that carry numbers are recomputed in the table above, and none is false, vacuous or a restatement of a definition.
- `Suggested.lean`: read whole (58 lines); 0 declarations, no `set_option`, no `sorry`; its docstring names the four headlines and what each lacks, and nothing in the pinned libraries makes one statable.
- OAI26lib: the 42 cited files found in the cache at commit 25d68c0, about 30 of them read; each of the 129 declaration names of the Locators lines searched for in its file and found (two in the namespace Shard: Shard.Lift.common and Shard.common); the 63 files of the cited folders contain no `sorry`, `axiom` or `admit`. Statements compared with the library, constants included: Safe, return_trip, liftH (3.7); Warm, value, bound (3.8); inner_mix, hopAct, hop_cert, hop_activates, warmHop, warmGate, bis_card, billGate, xCapHop, xCapGate (3.9); strokes, stroke_eq, pass_fee (4.11); spring_open, loop_high, loop_fee, pass_high (4.12); machine, works, forward, active (4.13); wave_thrust, wave_fee, leak_small (5.14); mirror_trip, routed_trip (5.15); fan, fan_output, festival (5.17); edge, edge_cap, crop, crop_cross (6.19); square, cross, graph_cap, absorb (6.21); render, response, render_cap, quiet_square, quiet_add, quiet_slide and its four instances, response_mask (6.22); Pile, nil, copy, Theater.Rolling (2.5); germ, germ_bill, germ_stock, germ_e, fresh_e, fresh_ht, fresh_desk (2.24); the instance of Good under Grading (1.1(f)). The scale facts (F1)–(F5) agree with the library's Dial, Stage and Hop/Basic.
- OAI26TSF: 24 printed locators verified with their pages (Definitions 8.5, 8.6, 8.55, 8.56, 8.61, 9.29, 9.30; Assumption 8.62; Lemma 8.63; Theorems 8.64, 9.27, 14.4; Sections 8.7, 8.7.2, 8.7.4, 8.7.5, 9.5, 14.3.1, 14.3.2, 14.3.4; the five named passages); printed page numbers equal the page positions. Comparison items 1, 2, 3, 4, 7, 8 and 9 agree with the text at their locators; item 6 is R01.
- Mathlib at the pin: `Equiv.piSplitAt` and `Equiv.prodAssoc` (`Mathlib/Logic/Equiv/Prod.lean`), `Nat.le_ceil` and `Nat.ceil_lt_add_one` with its hypothesis 0 ≤ a (`Mathlib/Algebra/Order/Floor/Semiring.lean`).
- Sibling citations: 34 needs-line citations and 14 further named citations opened at the open heads or on main, all found and stating what is used; 79 more read in board drafts only; 23 not readable (table above).
- Ownership: "fresh desk" for every kit is stated nowhere else (PressureLawsAndTaggedPacketsPartIV §2.3 has it under traffic only, in its route); 2.24 says where it belongs, and that roadmap is still a pull request, so stating it here is right. Budgets, the entropy preorder, good flows, lifts, piles, tuned signals, the translator, the table operator and tracks are stated by no roadmap on main or at an open head; SimultaneousFeasibilityOfPricesPartIII names this part as the owner of the translator machine.
- Policy: no pull-request number, process narrative, `lemma`, `set_option`, machine path or extraction line number in the README, the Lean file or the manifest; the pull request changes only this package's folder.
- Filed text: 23 sections and 5 unnumbered paragraphs compared; departures: R01. Carried as citations of their owners: the traffic clauses of §4(b) (cited: PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a), which state the three clauses and "an estate gives traffic" as filed); SF-I §§1, 5, 12(e) and 13 (cited: SimultaneousFeasibilityOfPricesPartII §§0.1, 0.5, 0.12(e) and 5.17(e), where that text now stands). The fresh desk of §5(b), filed as PL §5(b), is 2.24 because Grading's clause needs traffic and the null pile is asked for every kit; 1.1(f), 4.13(d) and the closing remark of 4.13 are additions, each checked above.

## Not verifiable

- ActivationOfProjectedProducts (23 citations): no text on main, at an open head, in the merge order or in a board draft I could read. What the README takes from it (traces, feet, H_τ and its laws, start traces, seats, batches, rosters) was checked only through the library files that prove the statements of 3.6.
- SimultaneousArithmeticRealization (36 citations) and ActivationOfProjectedProductsPartII (43 citations): read only in drafts on the board that are not accepted. The ids the README uses are the drafts' ids, and §§2.6, 4.15 and 4.16 of the second agree with what 3.7, 3.8, 4.10–4.12 and 5.14 use; a draft can change.
- The sentence of comparison item 5 that the manuscript requires the square law "of the additive category that represents the stacks": Definitions 8.5 and 8.6 (p. 169) define the arrows and the coefficient test; I did not find the sentence about the category at those two definitions and did not search further.
- Whether the library builds: it was read as text, as the README says.

## Source issues

- none

## For the human reviewers

- Three suppliers of Layers 2–6 (SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII; 102 citations on 19 needs lines of `packages/SimultaneousArithmeticRealizationPartII/README.md`) are not on main, not open pull requests and not in the merge order.
- Those citations are written without a section sign, so the dependency and section checks read no edge to them; nothing mechanical holds this roadmap behind the three. The round-2 repair recorded this as not actionable in the package.
- Licence: both sources are the repository openai/math at commit 25d68c0, recorded as Apache-2.0, machine-written and unrefereed (`sources.toml`); the README's sections correspond to files of that library, one to three files each.
- 2.24 (fresh desks of every kit) is stated here because PressureLawsAndTaggedPacketsPartIV, where it belongs, is still a pull request; it could move there once that roadmap is on main.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "619ecda890d648aaff05302a626169ef0a002b26", "job": "RT-SimultaneousArithmeticRealizationPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
