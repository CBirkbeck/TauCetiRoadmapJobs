<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44996#issuecomment-8060526465 -->
Red team round 2 pass a (claude) of daf2f13

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (OAI26TSF: Definition 8.56, rule (4) of Section 8.7.2, the opening of the proof of Lemma 8.63, Theorem 9.27, Definition 9.29, the passage on propagating differences in Section 14.3.1, the opening of Section 14.3.4; OAI26lib: the docstrings of festival, absorb, render_cap, pass_high and the file DeskTheory/Fresh.lean against 2.24), none shared beyond a six-word run of standard terms; largest share OAI26lib, cited in 23 of 23 sections against 12 for OAI26TSF; contents compared with the folder tree of OAI26lib and the sections of OAI26TSF: independent (Layer 3 draws on four folders of the library and Layer 6 on two; Sections 8.7, 9.5 and 14.3 of the manuscript are spread over Layers 3 to 6; the order of Layers 3 to 6 is forced by the needs lines: 4.11 needs 3.9, 5.14 needs 3.9 and 4.10, 6.20 needs 4.11 and 5.14 to 5.16).

**Research link:** The four headlines are steps toward the realization theorem (OpenAI 2026, Finiteness of Tate–Shafarevich groups, Theorems 9.27 and 14.4, unrefereed preprint with a formal library), which that collection's assemblies use for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF Sections 8.7, 9.5 and 14.3 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the OpenAI collection, in whose library at commit 25d68c0 I read the four headlines and 2.24 as declarations (machine, works, forward, active, pass_high, festival, square, cross, absorb, render_cap, quiet_square, quiet_slide, fresh_ht). Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, none blocking. The one finding of round 1 (raised by both passes) is repaired, and the repair introduced no error. The full pass was run again: every statement of Layers 1 to 6 whose library file I could open agrees with it in hypotheses and constants, every inequality among the scales that a route writes out was recomputed, the supplier sections that have a text state what is used, and the 23 filed sections are carried. Three suppliers of Layers 2 to 6 still have no text in the repository; an earlier repair settled that as not actionable in this package, the reason still holds, and it is put to the human reviewers below.

Source independence: 12 passages compared with 2 sources (OAI26TSF: Definition 8.56, rule (4) of Section 8.7.2, the opening of the proof of Lemma 8.63, Theorem 9.27, Definition 9.29, the passage on propagating differences in Section 14.3.1, the opening of Section 14.3.4; OAI26lib: the docstrings of festival, absorb, render_cap, pass_high and the file DeskTheory/Fresh.lean against 2.24), none shared beyond a six-word run of standard terms; largest share OAI26lib, cited in 23 of 23 sections against 12 for OAI26TSF; contents compared with the folder tree of OAI26lib and the sections of OAI26TSF: independent (Layer 3 draws on four folders of the library and Layer 6 on two; Sections 8.7, 9.5 and 14.3 of the manuscript are spread over Layers 3 to 6; the order of Layers 3 to 6 is forced by the needs lines: 4.11 needs 3.9, 5.14 needs 3.9 and 4.10, 6.20 needs 4.11 and 5.14 to 5.16).

Research link: The four headlines are steps toward the realization theorem (OpenAI 2026, Finiteness of Tate–Shafarevich groups, Theorems 9.27 and 14.4, unrefereed preprint with a formal library), which that collection's assemblies use for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF Sections 8.7, 9.5 and 14.3 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the OpenAI collection, in whose library at commit 25d68c0 I read the four headlines and 2.24 as declarations (machine, works, forward, active, pass_high, festival, square, cross, absorb, render_cap, quiet_square, quiet_slide, fresh_ht). Field: mathematics. No cited author matches the pull request's author.

## Earlier findings, checked at this head

- **Round 1, pass a F01 and pass b F01 (P2), the bit bound of Definition 9.29: repaired.** Item 6 of the comparison now reads "not coefficients whose signed representatives have at most e_22 bits, where e_j = exp((log d)^j) for the manuscript's integer d of Theorem 9.27 (p. 260)". Witness: Theorem 9.27 fixes positive integers d, n and defines e_j = exp((log d)^j) under "Geometric and arithmetic data" (p. 260; OAI26TSF lines 12968–12969), and Definition 9.29 (p. 262; OAI26TSF lines 13043–13045) bounds the bits by that e with index 22. The string "e^22" no longer occurs in the README. The added clause is true and names d as the manuscript's, so it does not collide with the depth d of this README. No new error.
- **Round 1, pass b C01, the page of rule (4): repaired.** Item 2 reads "the rule (4) of Section 8.7.2 (p. 221)". Witness: the page printed 221 begins at OAI26TSF line 11008 and rule (4) is at line 11017; Section 8.7.2 itself opens on p. 220 (line 10997), which the References entry keeps, correctly.
- **Round 1, pass a N01, the letter t for a depth: repaired.** The remark closing 4.13 reads "the forward fee (|d| + |b|)·s^8·vol a at |d|, |b| ≤ 1", as 4.11(c) writes it; no "(|t|" remains. The remark still agrees with SimultaneousFeasibilityOfPricesPartIII §4.13(f) at its open head: clause (ii) there gives H_τ(G; x) ≤ H_(τ+{f})(G + f; T x) + ψ + 6φ for |b| ≤ 1, which at φ = s^8·vol a and ψ = 2·vol(a)/N is the bound the remark states.
- **Round 1, pass b N01, the compared section of EntropyAndSourceCoding described in words: kept as it was, and still right.** The section has the id 1.4 only at the head of the pull request that adds it; EntropyAndSourceCoding on main has no §1.4. Citing the id now would cite what only an open pull request defines.
- **Round 1, pass a, question on the type and openness of fresh sector stations: unchanged, still a question.** I add one fact: the library proves the openness of a fresh sector station for every studio, with no estate (EllipticRank/Gate/Drum/Space.lean, OpenAir.sector, for the Studio structure of EllipticRank/ANG/Studio.lean, which holds a kit and no estate), so 4.12(a) and 6.19(a) are true as stated; where ActivationOfProjectedProductsPartII states it cannot be checked while that roadmap has no text.

## C01 — Four needs lines do not list a section their statements use

A reader who follows the needs lines to see what a section rests on is not led to the definitions it uses, and the supplier contracts say of 6.19 something its needs line does not. I read each needs line against its statement and route. (i) 6.19(a) takes a seat of the fresh sector station on J (route of (a), line 659), and the contracts list PressureLawsAndTaggedPacketsPartIV §5.11 as used in "4.12(a), 6.19(a)" (line 836), but the needs line of 6.19 (line 663) and the Dependencies of Layer 6 name no section of PressureLawsAndTaggedPacketsPartIV. (ii) 1.1(f)(ii) is about kits with traffic and kits with an estate, which PressureLawsAndTaggedPacketsPartIV defines in its §2.2; the needs line of 1.1 (line 105) lists its §2.3 only. (iii) 3.8(c) assumes a trace good for U, signals live at U and bounds H_τ, and 6.18 defines a frame as a trace with a test for which it is good; the needs line of 3.8 (line 354) lists no section of ActivationOfProjectedProducts, and that of 6.18 (line 638) lists 3.8 and 4.11 of it but not 3.7, where the Conventions place traces and feet. No order changes: each of these roadmaps is already a supplier of this one through other sections, and the cited sections of PressureLawsAndTaggedPacketsPartIV exist at its open head and state what is used. The smallest change: add PressureLawsAndTaggedPacketsPartIV §5.11 to the needs line of 6.19 and to the Dependencies of Layer 6; add §2.2 beside §2.3 on the needs line of 1.1; add ActivationOfProjectedProducts 3.7, 3.8 and 4.11 to the needs line of 3.8 and ActivationOfProjectedProducts 3.7 to that of 6.18, in the form the Conventions fix for that roadmap.

## N01 — A seat stands for its root in some root sets

3.6(a), (b), 3.7 and 4.12(b) write τ + {w} and start{w} for a seat w, while the Notation defines τ + s and start(s) for a root set s, and 5.17(b) writes τ + {root x}. One form (τ + {root w}) throughout would match the Notation.

## Questions for the author

- none beyond the question of round 1 recorded above.

## The adversarial pass

`Suggested.lean` declares nothing: its namespace is empty and its module docstring names the four headline theorems with the carriers each lacks. I confirmed at the pins that neither Mathlib nor Tau Ceti has a structure named Studio, Theater, Kit, Reel, Deck, Shard or Trace (grep over both source trees: no file), so no headline is statable, nothing is stated through a stand-in, and nothing is padding. There is no declaration to compare with `#check`; the file's one import, `Mathlib.Basic.Real.Basic`, exists at the pin. The three statements its docstring names as statable on Mathlib alone (the common lift, Safe(a, b, 0, 0, 2b), the table fee) are lemmas on the way, as it says, not headlines.

Running table of the bold README targets, with the values computed on each side:

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (F2), (F3) | k·log 2 ≤ G·n, log 2 ≥ 1/2 | k ≤ 2G·n ≤ 2G·H ≤ H²; 2G² ≤ G^10000 ≤ N | holds | none |
| 1.1(a) budgets | point(a); the empty context | budget 0 = h(∅); library Budget.nonneg needs the flow laws only | holds | none |
| 1.1(b) preorder | z = 0, φ = id; point(a) against the fresh deck on two points | ent(x) ≤ ent(y); ent(point a) = 0 < log 2 | holds; Check true | none |
| 1.1(e) first inequality | q = p̄ packing y | ent(b + φq + φy + φx) ≤ ent(b + φq) + [ent(q + y) − ent q] + [ent(q + x) − ent q] ≤ ent(b + φy) + δ(y) + ent(y + x) − ent y, using ent q = ent y and q ≤ y three times | holds | none |
| 1.1(e) second, third | b = 0, x = y; A × A with Δ(α) = (α, −α); φ = ψ | δ(φy) ≤ 2δ(y); 2δ(x) + 3δ(x) = 5δ(x); at φ = ψ, map(x, 0) = 0 and the two sides differ by 5δ(x) ≥ 0 | holds; Check true | none |
| 1.1(f)(i) | Grading's kernel clause at ticket 0, depths 0; block at η | ht_q + r₀ + rebate ≤ liquid_d(exact(0, f)) ≤ ht_d; ht_y/#I ≤ r₀ + η; sum ≤ ht_d + η | holds against PressureLawsAndTaggedPackets §2.3 as read | none |
| 1.2(c), (d) | I = ∅; #I = 2 with ent x = log 2; map(Πx, pr_i) | empty sum 0, ent 0, budget 0; 2·log 2 against log 2 for the diagonal; x_i + Σ_(j≠i) map(x_j, 0) = x_i | holds; Checks true | none |
| 2.3(a) | fibers of sizes 2 and 3; the empty family; shards from a point | common fiber of size 6 both ways; the empty product is a point; s_j ≅ s_j × point | holds | none |
| 2.3(c) Check | S ⊆ Label(a) finite, lift of size m | support of size #S^m, ent m·log #S; diagonal: #S and log #S | Check true | none |
| 2.4(b) | I a point; I empty | ht(⊗x) ≤ ht(d_x); ht ≤ 0 and ≥ 0, so 0 | holds; library together_ht, together_deck, together_rank, together_carry | none |
| 2.24 | α a point; α two points | e = log 1 = 0; e = log 2 from the law pair at Step(core 0, core 1, 1); height ≤ 0 by promote_pot, germ_base and cap ≥ 0, ≥ 0 by ht_nonneg | holds; agrees with DeskTheory/Fresh.lean line by line | none |
| 2.5(a)–(d) | the null pile; a lift of size m | deck point(0) = 0, e = ht = 0; e(copy) = m·e(d_x)/(m·E(r)); ht(copy) ≤ m·ht(d_x)/(m·Z(r)) | holds; library nil_pile, nil_e, nil_ht, copy_e, copy_ht, Rolling | none |
| 3.6(b) | bounce at m = b = 0 | p_τ(A⁰ + f@1) ≤ p_(τ+{w})(A⁰ + f@0 + w@0 + g@1) + err, the bounce of SimultaneousFeasibilityOfPricesPartIII §1.3 at A⁰ | holds | none |
| 3.7(b) Safe | b = 1/2, q = 1/2; b = 0.6, q = 0.6; η = 0 | 2·(1/2) = 1; 2.2·0.4 = 0.88 < 1; first clause q ≤ 0, second q ≥ 0, third q ≤ 0 | holds for 0 ≤ a ≤ b ≤ 1/2; both Checks true | none |
| 3.7(b) trampoline | clauses forward, up, down, activation against Safe | (1, 1 + u, m), (1, 1, 0), (−1, −1 − u, −m); xCap ≤ H + (xCap − val); err = ℓ + 3η·xCap | matches the library's return_trip | none |
| 3.7(c) | η = 2b | (xCap − val) + 6b·xCap | matches liftH | none |
| 3.8(b), (c) | ℓ = 0 and μ = s²; ℓ = 1; a = π/2 | val = (1 − s²)·xCap; −s²·xCap ≤ 0; factor 2k + 2/π | holds; matches Warm.value, Warm.bound | none |
| 3.9(a) | per coordinate | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 < span/2 | holds | none |
| 3.9(b) | load; claim | 2s^(−8)·H²·ε ≤ s^10/ε² as 2H²ε³ ≤ s^18; 1 − s² ≤ (1 − 10^4·s^10)(1 − s³) as s³ + 10^4·s^10 ≤ s² | holds; matches hop_cert, hop_activates | none |
| 3.9(d) | #Bis ≥ s^(−4); leak = H·δ | (2k + 2/δ)·H·leak = 2kH²δ + 2H² ≤ s^(−3)/2 ≤ #Bis·s/2; s²·G² ≤ s/2; so vol ≤ ρ + L·vol + s | holds; matches billGate | none |
| 3.9 Check, direction of the mix | weight 1 − v on y | H-coordinate ≥ (1 − v)(2/(ε·s^100) − s^100/(2ε)) > 1/(ε·s^100) against 2M + 1 | Check true | none |
| 4.11(c) | q = v, d = 0, b = 1; d = b = 0; general | 1 ≤ 1 + s^8(1 − v); 0 ≤ 0; b(1 − q/v) ≤ abs(b)·s^10 and d·q ≤ abs(d)·s^8·(1 − q) | holds; matches stroke_eq, pass_fee | none |
| 4.12(b) | b = 2v, ℓ = s² | (xCap − val) + 12v·xCap ≤ (2s² + 12ε²)·vol a ≤ 14s²·vol a ≤ vol(a)/N; twice vol(a)/N | holds; matches loop_high, loop_fee, pass_high | none |
| 4.13(b)–(d) | vol a ≤ H; vol a = 0 | s^8·H ≤ 1/H; 2/N ≤ 1/G^64; fees 0 against dust > 0 | holds; matches forward, active | none |
| 5.14(c) | d = e; general | fee 0; c = d − 2δ·abs(d − e), (d − c)·vol S ≤ abs(d − e)·H·δ as 2G² ≤ H; leak = H·ε·s^20 ≤ s^5 | holds; matches wave_fee, leak_small | none |
| 5.15(b) Check | V₁ = V₂, w₁ = w₂ = c = 1 | left side 2B, right side B, equal up to ≡ only when B ≡ 0 | Check true | none |
| 5.17(a), (b) | counting; L ≥ 1 | #Bis·#(r × rows)·#(slots × D) on both sides; L·vol ≥ vol | holds; matches fan_output, festival | none |
| 6.19(b), (c) | Φ = Ψ | H(ear) ≤ cap(air) − cap(core) ≤ s³·cap(air); three terms s³·vol a + d, s³·vol a, s³·vol a + e | holds; matches edge, edge_cap, crop_cross | none |
| 6.20(a) Check | d ≤ s^(−10^(−5)), 1/ε ≥ s^(−10^6) | fuel slope ≥ 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε > 2d | holds | none |
| 6.21(c), (d) | losses 2s^5 + 2s^5; go at s^8·G² ≤ s^5 | 3s³·G² + 4s^5 ≤ s²; s^5 + s² ≤ 2s² ≤ s^(1/10^4) ≤ 1/H | holds; matches square, cross, absorb | none |
| 6.22(a) | p = ua x, q = ub x, m = uc x + ac u, n = v | syndromes 0, last column y + response(x); fee s^5 + s^5 + 2s^5 + 2s^5 = 6s^5 | holds; matches render_cap | none |
| 6.22(b) | square at Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b); add; slide; missing | play_c play_a x₁ − play_d play_b x₁ ≤ s²; response 0 at 𝒯_a + 𝒯_b; response ≡ 0 | holds; matches quiet_square, quiet_add, quiet_slide, quiet_lane, quiet_post, quiet_pre, quiet_missing, response_mask | none |

## Supplier citations

Every citation of another roadmap on a needs line. The sections of the roadmaps that have a text were opened at the heads the section check reads; the three roadmaps without a text are listed after them, one row per citation.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests, exact reads, ≤ |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | flows, contexts, Q_c, ent_c, e, Dom with the range clause, requests, rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | the flow laws, heights ≥ 0, the product law |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, desks, liquid with ht = liquid(0), Carries |
| 1.1 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with its fresh, ticket, merge, image and kernel clauses and the block, as (f)(i) uses them |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI; see C01 for §2.2 |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | decks, mk, push, map, prod, point, sums, mk of a constant |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | (c) data processing for full y; (d) entropy of sums; (f) the defect and the excess 3δ(x) |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | comparison of tests |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | contexts and Q |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | the product law |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | (a) reindexing and dropping a factor; (c) prod as a sum of maps, map(x, 0) = 0 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | (b) rank laws, FullAt of products, ent of prod |
| 2.3 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | grids, shapes, labels |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | (b) ent of a push along an injective map |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | Dom |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | flow laws |
| 2.4 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | Carries |
| 2.4 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | the merge clause |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, reels, rolls, stocks, ready reels, stations, the setup of a kit, the API on heights, residual, flight, Inlet and traffic |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | clause (a) |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | the laws pair and free, as the route uses them |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | reels, stocks, ready reels, flight, heights, the desk of a ready reel; it does not state the fresh desk for every kit, which is why 2.24 exists |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | e ≥ 0, ht ≥ 0 |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | traffic |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | clause (a) |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | (b): mk of a constant is point |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | the bounce of (f, x, y, m, b, err) |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads of pairs |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | trampolines; (b) err = ℓ + 3ε |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | (a): the coordinate bijection and coord(r·x)(s) = r(cell s)·coord(x)(s) |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head | yes, for the definition | the fresh sector station; its clause (a) gives height and entropy for kits with an estate only, and 4.12(a) takes openness from ActivationOfProjectedProductsPartII 4.16 instead (the question of round 1) |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | dust = 1/H, fee(v) = dust + v/G^64 |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, open head | yes | machines, Works (1)–(11), Forward at fee (abs(t) + abs(b))·c, Active |
| 2.3 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.3 | SimultaneousArithmeticRealization 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.4 | ActivationOfProjectedProducts 5.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.4 | ActivationOfProjectedProductsPartII 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.5 | ActivationOfProjectedProductsPartII 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.5 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.5 | SimultaneousArithmeticRealization 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.5 | SimultaneousArithmeticRealization 3.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 2.5 | SimultaneousArithmeticRealization 3.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 1.1 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 3.7 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 3.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 4.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 4.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 5.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.6 | ActivationOfProjectedProducts 5.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.7 | ActivationOfProjectedProducts 3.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.7 | ActivationOfProjectedProducts 4.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.7 | ActivationOfProjectedProducts 5.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.7 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.7 | ActivationOfProjectedProductsPartII 4.15 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.7 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | ActivationOfProjectedProductsPartII 4.14 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | ActivationOfProjectedProductsPartII 4.15 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | SimultaneousArithmeticRealization 1.1 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | SimultaneousArithmeticRealization 2.7 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | ActivationOfProjectedProductsPartII 4.14 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | ActivationOfProjectedProductsPartII 4.15 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | SimultaneousArithmeticRealization 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | SimultaneousArithmeticRealization 1.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | SimultaneousArithmeticRealization 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | SimultaneousArithmeticRealization 2.10 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 3.9 | SimultaneousArithmeticRealization 2.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | ActivationOfProjectedProducts 3.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | ActivationOfProjectedProductsPartII 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | SimultaneousArithmeticRealization 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.10 | SimultaneousArithmeticRealization 2.10 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.11 | ActivationOfProjectedProducts 3.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.11 | ActivationOfProjectedProductsPartII 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.11 | ActivationOfProjectedProductsPartII 3.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.11 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProducts 4.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProducts 5.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProducts 5.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProductsPartII 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProductsPartII 4.15 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | SimultaneousArithmeticRealization 2.10 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.12 | SimultaneousArithmeticRealization 2.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | ActivationOfProjectedProductsPartII 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | ActivationOfProjectedProductsPartII 3.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | SimultaneousArithmeticRealization 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | SimultaneousArithmeticRealization 1.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.14 | SimultaneousArithmeticRealization 2.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.15 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.15 | ActivationOfProjectedProductsPartII 3.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.15 | ActivationOfProjectedProductsPartII 3.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.15 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.16 | ActivationOfProjectedProductsPartII 3.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.16 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.16 | SimultaneousArithmeticRealization 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.16 | SimultaneousArithmeticRealization 1.4 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.16 | SimultaneousArithmeticRealization 2.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.16 | SimultaneousArithmeticRealization 3.14 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.17 | ActivationOfProjectedProducts 4.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.17 | ActivationOfProjectedProducts 5.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.17 | ActivationOfProjectedProductsPartII 4.15 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 5.17 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.18 | ActivationOfProjectedProducts 3.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.18 | ActivationOfProjectedProducts 4.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.18 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProducts 4.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProducts 5.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProductsPartII 2.6 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProductsPartII 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProductsPartII 2.9 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProductsPartII 3.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | ActivationOfProjectedProductsPartII 4.16 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | SimultaneousArithmeticRealization 2.10 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.19 | SimultaneousArithmeticRealization 2.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.20 | ActivationOfProjectedProductsPartII 3.12 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.20 | ActivationOfProjectedProductsPartII 3.13 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.20 | SimultaneousArithmeticRealization 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.20 | SimultaneousArithmeticRealization 1.4 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.20 | SimultaneousArithmeticRealization 2.8 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.20 | SimultaneousArithmeticRealization 2.11 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.22 | SimultaneousArithmeticRealization 1.2 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |
| 6.22 | SimultaneousArithmeticRealization 3.14 | no: the roadmap has no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package; see the human reviewers |

The prose also names sections that no needs line carries; each was opened and states what the prose says: SimultaneousFeasibilityOfPricesPartIII §4.13(f) (the reverse estimate, clauses (i) and (ii)); SimultaneousFeasibilityOfPricesPartII §§0.4, 0.12(e) and 5.17(e) (blocks, wallet banks, the inventory theorem); PressureLawsAndTaggedPackets §§1.1, 2.1, 2.10 and 2.12; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartXI §§1.2 and 2.5; ActivationOfProjectedProductsPartV §3.14; EntropyAndSourceCoding §1.1 (monotonicity in its API, subadditivity as the disjoint case of its inequality) and ProbabilisticAndMetricNumberTheory §5.1a (the entropy of an independent pair), both on main. SimultaneousArithmeticRealizationPartIV, at its open head, cites this roadmap at ids that exist here (1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.9, 4.10, 4.12, 4.13, 5.14, 6.18), in agreement with the Downstream consumers.

## Dependency and section checks

Dependency check, run at this head:

    depcheck: 124 roadmaps, 588 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check, run at this head (pull-request numbers left out of the quotation):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at 4300cfd); PressureLawsAndTaggedPacketsPartIV (at 9924448); PressureLawsAndTaggedPacketsPartV (at aa68aba); SimultaneousFeasibilityOfPricesPartII (at 2c424ca); PressureLawsAndTaggedPacketsPartII (at b8bf580); SimultaneousFeasibilityOfPricesPartIII (at cd8f9a2)
    sections: 0 finding(s) against 290ff3119916 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The citations of SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are written without a section sign, as the Conventions say, and neither check reads them. That was the finding of the review of the package which the second package repair marked not actionable in this package, because the signed form gives unresolved lines while those roadmaps have no text. I checked the reason again: none of the three is on main, in an open roadmap pull request or in the merge order, and on the board each has a filed target and no accepted text. The reason holds, so the finding stays settled and is not raised again; it is put to the human reviewers.

## Supplier addition

The one record of `additions.json` (fresh desks of every kit, id 2.24, supplier this roadmap, Layer 2) is a section of this roadmap, with no unit file, as the rule asks when the statement's owner is still a pull request: 2.24 opens by saying that it belongs in PressureLawsAndTaggedPacketsPartIV, Layer 2, as a law of the kits of its §2.2. It is stated for every kit and every finite nonempty set, not for this roadmap's use alone. Nobody states it already: PressureLawsAndTaggedPacketsPartIV §2.2 and §2.3 at the open head give a fresh desk only inside Grading, for kits with traffic, and a search of the open roadmaps and main for the fresh reel, the germ and a fresh desk of every kit finds no other statement. Its route follows DeskTheory/Fresh.lean step by step (germ, germ_bill, germ_stock, germ_base, germ_e, fresh, fresh_ready, fresh_e, fresh_ht), read at the commit. No `gap:` token and no "must provide" wording occurs in the README or the Lean file; the plan's two `gap:fresh-desk-every-kit` prerequisites are met by 2.24.

## Verified sound

- Declarations read: 0 (the file declares nothing); the whole of `Suggested.lean` and of the README read, line by line. Targets read: 23 sections, the Conventions and the nine items of the comparison.
- Library files opened at commit 25d68c0 and compared with the README: 21 (Gate/Move/Machine, Free, Thrust; Gate/Wave/Basic, Festival; Gate/Song/Band, Echo, Response, Center; Gate/Ord/Pile, Family, Solo; Gate/Drum/Return, Space; Gate/Cert/Common, Use; Gate/Hop/Cert; ANG/Studio; Flow/Raw, Pack; DeskTheory/Fresh). Every statement of 1.1, 2.4, 2.24, 2.5, 3.7, 3.8, 3.9, 4.11(c), 4.12(b), 4.13, 5.14, 5.17, 6.19, 6.21 and 6.22 found there has the README's hypotheses and constants.
- Manuscript locators verified against the printed pages: 26 (Definitions 8.5 and 8.6, p. 169; Section 8.7, p. 219; Definitions 8.55 and 8.56 and Section 8.7.2, p. 220; rule (4), p. 221; Definition 8.61, Assumption 8.62, Lemma 8.63, p. 222; Theorem 8.64 and Section 8.7.4, p. 223; Section 8.7.5, p. 224; Theorem 9.27, p. 260; Definitions 9.29 and 9.30 and Section 9.5, p. 262; the two passages of p. 265 and the one of p. 266; Theorem 14.4, p. 391; Section 14.3.1, p. 392; "Bounding the rank", p. 393; Section 14.3.2 and "Comparing the two compositions", p. 394; Section 14.3.4, p. 395).
- Checks: 48 read; 44 recomputed and true (the table above shows the values); 4 rest on definitions of suppliers without a text (below).
- Sibling citations: 34 rows opened at their heads, all found and stating what is used; 102 rows of the three roadmaps without a text, not verifiable.
- Mathlib names at the pin: `Equiv.piSplitAt` and `Equiv.prodAssoc` (`Mathlib/Logic/Equiv/Prod.lean`), `Nat.ceil`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` with its nonnegativity hypothesis (`Mathlib/Algebra/Order/Floor/Semiring.lean`), as the contracts say.
- Policy: no `lemma`, no `set_option`, no pull-request number, no process narrative, no machine path, no line number of a source in the README or the Lean file; every section has a needs line and a locator. The pull request changes only this package's folder.
- Ownership: no roadmap on main or at an open head states budgets of decks, the entropy preorder, lifts of shards, piles, the translator, the table operator or tracks; the closest open roadmaps (SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPacketsPartIV and PartV) cite or supply them and state none of them again.
- Filed text: 23 sections compared; departures: none. (Board issue 41548: §§1–22 are 1.1 to 6.22 with every hypothesis and constant as filed; §23 is the comparison, its item (6) carried as filed with e_j defined, its item (2) with the page corrected; the traffic clauses of filed §4(b) are carried as the citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states the same three clauses; the facts of filed §15(c) as citations of their owner; the filed fresh desk of §5(b) as 2.24. Beyond the filed text: 1.1(f), 2.24, 2.5(d)'s consequence, 4.13(d) with the remark on the reverse estimate, and the Checks; each was checked above.)

## Not verifiable

- Every clause that rests on SimultaneousArithmeticRealization, ActivationOfProjectedProducts or ActivationOfProjectedProductsPartII: these roadmaps have no text in the repository, so the 102 citations of them, the scale facts (F1)–(F5) as consequences of the dial, and four Checks (the identity scalar in 5.16, the exchanged labels and the zero tables in 6.20, constants of every type in 4.10) were checked for internal consistency and against the filed text only.
- The library files I did not open this round (Flow/Pi; Gate/Ord/Lift and Copy; Gate/Lesson; Gate/Move/Slot, Tune, Pass and Virgin; Gate/Wave/Algebra, Effects, Actions, Cross and Square; Gate/Song/Track and Gear; LEX/Deploy and Roster; the DeskTheory files other than Fresh): the statements of 1.2, 2.3, 3.6, 4.10, 4.11(a)–(b), 4.12(a), 5.15, 5.16, 6.18 and 6.20 were checked by computation, against the filed text and against the suppliers, not against those files.
- Whether the library builds: it was read as text, as the README says of itself.

## Source issues

- none

## For the human reviewers

- Suppliers without a text: SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are cited on 19 of the 23 needs lines and are neither on main, nor open pull requests, nor in the merge order; the checks do not read these citations (README, Conventions, "The family and the numbering of its suppliers").
- Licence: both sources are files of the repository openai/math at commit 25d68c0, recorded in `sources.toml` as Apache-2.0 with the class author-page; the filed text says the licence's copyright line is not filled in. `Suggested.lean` declares nothing, so no declaration is adapted from that library.
- Sources: both are machine-written and unrefereed, as the README says; the scope rests on the maintainers' decision named in the `Scope:` line, not on a refereed venue.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "daf2f13b6658deb7dac5ac23ed3d0a89abd57115", "job": "RT-SimultaneousArithmeticRealizationPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
