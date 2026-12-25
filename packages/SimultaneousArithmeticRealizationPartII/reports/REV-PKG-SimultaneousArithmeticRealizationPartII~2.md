<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44996#issuecomment-8054760914 -->
Review (claude) of b1ea449

Verdict: needs_changes

**Source independence:** 23 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 11 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): independent.

**Research link:** the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for the finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on OAI26TSF, read at those theorems.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26TSF and OAI26lib (openai/math, 2026, unrefereed), which carry all four headlines; the field is mathematics (number theory); the sources' author is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of SimultaneousFeasibilityOfPricesPartIII on the needs lines of 3.6, 3.7 and 4.13 and in the Dependencies of Layers 3 and 4 have no section sign, although the signed form now resolves

   The tools that schedule work from the needs lines read an id with no sign as possibly this roadmap's own. This roadmap has a section 2.4, so "SimultaneousFeasibilityOfPricesPartIII 2.4" on the needs line of 4.13 (line 499) and in the Dependencies of Layer 4 (line 515) can be read as an edge from 4.13 to joint packets, and the edge to the supplier's machines is lost; "SimultaneousFeasibilityOfPricesPartIII 1.3" (lines 301, 330 and 402) is dropped in the same way the day a section 1.3 appears here.

   How I know. The earlier round's repair kept the bare form because the signed form gave three unresolved lines while that roadmap had no pull request in the roadmap repository, and said the sign should return once it has one. It has one now. On a copy of the README in which the sign is put before these five ids and nothing else is changed, the section check reads SimultaneousFeasibilityOfPricesPartIII at the head of its open pull request and reports 0 findings; the dependency check gives the same result on both copies (125 roadmaps, 569 edges, 0 problems). At that head §1.3 (trampolines; the bounce with error ℓ + 3ε), §2.4 (machines, Works (1)–(11), Forward, Active) and §4.13(f) (the reverse estimate for every working machine, error ψ + 6φ) state what 3.6(b), 3.7(b), 4.13 and the remark closing 4.13 use.

   The smallest change: write `SimultaneousFeasibilityOfPricesPartIII §1.3` on the needs lines of 3.6 and 3.7 and in the Dependencies of Layer 3, and `SimultaneousFeasibilityOfPricesPartIII §2.4` on the needs line of 4.13 and in the Dependencies of Layer 4; and take that roadmap out of the sentence of the Conventions ("these three roadmaps and SimultaneousFeasibilityOfPricesPartIII are written as the roadmap's name followed by a section id, with no section sign", line 37), which then describes the three family suppliers only. Tested on the copy described above.

**Summary.** Changes are needed for one small reason: the five citations of SimultaneousFeasibilityOfPricesPartIII on needs lines and in Dependencies paragraphs are still written without the section sign, and the reason the repair gave for keeping them so (that roadmap had no pull request) no longer holds. The mathematics holds up: the two applied corrections of the earlier round are repaired, every sampled section agrees with the library declaration named for it, hypotheses and constants included, the constants recompute, the filed text is carried without departure and `Suggested.lean` elaborates with no message. The earlier finding on the three suppliers that have no accepted text is settled as not actionable in this package and is left to the maintainers. There are one finding (P2), no small correction and one format note.

## N01 — In the opening of 3.9, "the sites cen, span, hop, trimSite, fuelSite and burner" lists three vectors among the sites

cen and span are the centre and the widths of a site and hop(i) is a vector; only trimSite, fuelSite and burner are sectors. Would read better as "cen, span, hop and the sites trimSite, fuelSite and burner".

## Verified sound

**The earlier round, finding by finding.**

- The finding on SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII (bare citations of three suppliers with no accepted text): answered "not actionable in this package". I checked the reason and it holds today: none of the three is on main, in an open roadmap pull request or in the merge order; each is an open design submission on the board (three competing ones for SimultaneousArithmeticRealization) and none is accepted; and for a roadmap with no text in the repository the signed form cannot resolve. Not raised again. The sentence added to the Conventions ("On the needs lines and in the Dependencies of the layers, these three roadmaps … are written as the roadmap's name followed by a section id, with no section sign and with the name repeated before each id; each such citation is the section of that roadmap with that id, as listed below") tells a reader what the form means, and I resolved every id it lists by hand in the drafts (below). The decision is the maintainers' (last section).
- First small correction (the sign on SimultaneousFeasibilityOfPricesPartIII): disputed then, on a ground that has since lapsed: R01.
- Second small correction (the closing remark of 4.13): repaired. The remark now reads "SimultaneousFeasibilityOfPricesPartIII §4.13(f) states the reverse estimate for every working machine: for a shape α with Forward(α, φ), φ ≥ 0, and Active(α, ψ), the trampoline … with ℓ = ψ and ε = 2φ has a bounce with the error ℓ + 3ε = ψ + 6φ", and the comparison item 3, the Scope paragraph and the contracts name §4.13(f). Checked against that section at the open head: (f)(i) is the trampoline with data (…, vol α, ψ, 2φ), (f)(ii) the bound with ψ + 6φ under Works, φ ≥ 0, x typed and live, the root of the fuel seat new.
- Third small correction (names not used by the supplier): repaired. The Notation now defines "W(a) = RowLabel(r) × slots(a)", "air(ξ) = site(row ξ, cell ξ)", "see_a : Label(a) ≅ (W(a) → R)", "cap(r, K) = mass(K)·log #R/E(r)" and "core(ξ) = trimSite(row ξ, cell ξ) …, not the core of a cell from which that section builds trimSite", and 3.9 takes them from there. These are the filed glosses (the paragraph "Owned elsewhere" of the filed text, board issue 41548), and they agree with §§2.10(c), (d) and 2.11 of the three open drafts of SimultaneousArithmeticRealization (one of which now writes these very names).

The same patterns elsewhere: no other sentence describes what SimultaneousFeasibilityOfPricesPartIII proves; the other names this part gives to supplier objects (hall, dais, chime, ear) are defined where they first occur.

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartII/Suggested.lean`, from the content checkout: exit status 0, no message. The file is unchanged since the earlier round: one import (`Mathlib.Basic.Real.Basic`, present at the pin), no declaration, no `set_option`, no `sorry`; so there is no signature to compare and nothing for the one-tactic probe.

**Headline theorems** (Summary): the translation machine (4.11(c), 4.12(b), 4.13), the festival (5.17(b)), crossings and absorption (6.21(c), (d)), quiet responses (6.22). None is statable at the pins (no flow, deck, trace, studio or theater in either pinned library); the module docstring names each with the carriers it lacks, and no stand-in is stated. Nothing is padding. No backticked name of the README is presented as this roadmap's own; the Mathlib names resolve at the pin: `Equiv.piSplitAt` (with `DecidableEq`) and `Equiv.prodAssoc` in `Mathlib/Logic/Equiv/Prod.lean`, `Nat.le_ceil` and `Nat.ceil_lt_add_one` (with 0 ≤ a) in `Mathlib/Algebra/Order/Floor/Semiring.lean`.

**Adversarial table** (values computed in this round: the passages the repair changed, the sampled sections, the headlines and what R01 touches).

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Notation: Σ_ξ cap(r, air ξ) | all wires; one row | (Σ mass(air ξ))·k·log 2/E(r) = E(r)·vol a/E(r) = vol a; one row: #r·2μ(a)·k·log 2/(n·#r·2N·W) = vol(a)·k·log 2/(width·n·N) = vol(a)/N | as 4.10(b), 4.12(b) use |
| Notation: core(ξ) ⊆ air(ξ) | widths | (1 − s^5)·span ≤ span; the core of a cell is a cell, not a sector, so no signal is typed on it | the added distinction is needed and right |
| 4.13, closing remark | φ = s^8·vol a, ψ = 2·vol(a)/N; vol a = 0 | ℓ + 3ε = ψ + 3·2φ = 2·vol(a)/N + 6·s^8·vol a; at 0 both 0 | agrees with the supplier's (f)(ii); larger than 4.12(b)'s 2·vol(a)/N |
| 1.2(c), (d) | I = ∅; #I = 2, ent(x) = log 2 | empty sum, ent 0; block 2·log 2 ≈ 1.386 against the diagonal push log 2 ≈ 0.693 | holds; library `ent_pi`, `rank_block_exact` |
| 2.4(b) | I a point; I = ∅ | ht(⊗x) ≤ ht(d_x); ht ≤ 0 and ≥ 0, so 0 | holds; library `together_ht`, `together_deck`, `together_rank`, `together_carry` (traffic) |
| 2.24 | #α = 1; #α = 2 | e = log 1 = 0, ht 0; e = log 2 ≈ 0.693, ht 0 | library `fresh_desk` has no traffic hypothesis |
| 2.5(c) | copy along a lift of size m | ht(⊗x)/Z(s) ≤ m·ht(d_x)/(m·Z(r)) = ht(x); e: m·ent/(m·E(r)) = e(x) | holds |
| 3.7(b) | b = q = 1/2; b = q = 0.6; η = 0, q = 0.1 | (1 + 1)·(1/2) = 1; 2.2·0.4 = 0.88 < 1; 1 ≤ 0.9 false | Safe(a, b, 0, 0, 2b) exactly up to b = 1/2; slack needed |
| 3.7(c) | η = 2b | (xCap − val) + 3·(2b·xCap) = (xCap − val) + 6b·xCap | the library's `liftH` |
| 3.8(b), (c) | a = π/2, b = 2π; ℓ = 0, μ = s² | (b − a)·2k = 3πk; val = (1 − s²)·xCap, equality; factor 2k + 1/(π/2) = 2k + 2/π | holds |
| 3.9(a) | coordinatewise | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 = span/2 − 0.3·s^5·span < span/2 | interior |
| 3.9(b), load | vol a ≤ H², width ≥ 1 | hits·2μ(a) ≤ 2s^(−8)·H²·ε·mass(fuelSite) ≤ s^10·mass(fuelSite)/ε² iff 2H²ε³ ≤ s^18; with ε ≤ s^(10^6), H² ≤ s^(−2/10^4) the left side is ≤ 2·s^(3·10^6 − 0.0002) | valid; certificate q = s^10 ≤ 10^(−60), δ = v ≤ q |
| 3.9(c) | D × rows as repeats | #D·2N·hits ≤ s^(−1)·s^(−1)·s^(−8) = s^(−10), the bound Ready for tables asks | holds |
| 3.9(d) | divide by #Bis | (2k + 2/δ)·H·H·δ = 2kH²δ + 2H² ≤ s^(−3)/2 ≤ #Bis·s/2; s²·G² ≤ s^(2 − 2/10^4) ≤ s/2 | V ≤ ρ + L·V + s²V + s/2 ≤ ρ + L·V + s |
| 4.10(a) | e = id; a swap of two slots of different colours | cf_id(z, x) = [z = x]; the swap has a nonzero coefficient across colours | the swap is not in Hom |
| 4.11(c) | q = v, d = 0, b = 1 | 1 ≤ s^8(1 − v) + (1/v)·v = 1 + s^8(1 − v) | delay 1/v; fee (\|d\| + \|b\|)·s^8·vol a |
| 4.13(b)–(d) | vol a ≤ H; vol a = 0 | s^8·H ≤ 1/H since s^8·H² ≤ s^(8 − 2/10^4) ≤ 1; 2/N ≤ 1/G^64 since N ≥ G^10000; fees 0 against dust > 0 | (b), (c) follow from (d) |
| 5.14(c) | q = 2δ, d > e; d < e | d − 2δ(d − e) = c, equality; d + q\|d − e\| ≥ c | fee 2δ·\|d − e\|·vol S ≤ \|d − e\|·H·δ as 2G² ≤ H |
| 5.16 | 𝒯′ = −𝒯; σ = identity; no path | O_0 f = 0 exactly; post(id, 𝒯) = 𝒯; O_𝒯 f ≡ 0 | consistent with `wave_sum`, `wave_post`, `wave_missing` |
| 5.17(b) | L = 1, ρ = 0 | V ≤ V + s | content only for L < 1, as its Check says |
| 6.20(a) | slopes at the tag H | fuel: ≥ 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε ≥ s^(−10^6); cell: ≤ 2d ≤ 2s^(−1/10^5) | disjoint |
| 6.20(d) | Square(0, 0, 0, 0) | c = 0, both sides 0 | holds; no signed-cell hypothesis in the library's `diamond`, none stated here |
| 6.21(c) | losses 2s^5 + 2s^5 | 3s³·G² + 4s^5 ≤ 3s^(3 − 2/10^4) + 4s^5 ≤ s² | the library's `set_budget` |
| 6.21(d) | 𝒯 = 0; general | (x − go y, 0): H ≤ vol S; vol S + s^5 + s² ≤ vol S + 1/H since 1/H ≥ s^(1/10^4) | holds |
| 6.22(a) | the four listenings; p = ua x, q = ub x, m = uc x + ac u, n = v | s^5 + s^5 + 2s^5 + 2s^5 = 6s^5; all four syndromes 0 and the last column y + response(x) | as stated |
| 6.22(b) | square, add, slide, mask | Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b) gives H ≤ s² by 6.21(c) at (c, a, d, b); add: response 0; mask: (play_a x₁, play_b x₂) | the library's `quiet_square`, `quiet_add`, `quiet_slide`, `response_mask` |

**Sources: the seeded sample.** For the fifteen sampled sections I read the library files at commit 25d68c0 and compared statement with declaration, hypotheses and constants: Flow/Pi.lean (1.2); Gate/Ord/Family.lean and Solo.lean (2.4); DT/Fresh.lean and `fresh_desk` in DT/Grading.lean (2.24: the germ is the constant shot send(0, id) with charge 0 and port id, its bill vanishes by pair at a step of length 0 with free, its rate is log #α by pair at the step from core 0 to core 1, the fresh reel is its promotion, height 0); Gate/Ord/Pile.lean (2.5); Gate/Drum/Return.lean (3.7: the three conditions of Safe, `return_trip`, `safe_zero`, `liftH`); Gate/Cert/Common.lean (3.8); Gate/Hop/Cert.lean and Gate/Cert/Use.lean (3.9: `inner_mix`, the certificate with q = s^10, δ = v, K the trimmed site of the previous wire, `warmHop`, `warmGate`, `bis_card`, `bis_few`, `billGate`, `xCapHop`, `xCapGate`); Gate/Move/Slot.lean and Tune.lean (4.10); Gate/Wave/Basic.lean (5.14); Gate/Wave/Effects.lean and Actions.lean (5.16); Gate/Wave/Cross.lean and Square.lean (6.20); Gate/Song/Gear.lean and Band.lean (6.21); Gate/Song/Echo.lean and Response.lean (6.22). They agree throughout; which statements ask a signed cell table (5.14(c), 6.20(b), 6.21(b)–(d), 6.22(a), the square lyric) and which do not (5.14(b), 5.16, 6.20(c)–(d), the add and slide lyrics) is as in the library. 4.11 and 4.13 were compared with Gate/Move/Thrust.lean and Machine.lean in the earlier round, and the supplier's Forward and Active were reread now. OAI26TSF: page positions equal printed pages (pp. 220, 262, 395); Assumption 8.62 and Lemma 8.63 on p. 222, with the lower bound (1 − e^(−10L))·Σ k·ω·log 2 on the page turn; Definitions 9.29 (e^22 bits) and 9.30 (shared bits) on p. 262; the three passages of Section 9.5 on pp. 265–266; "Bounding the rank of a circuit by entropy" on p. 393 and "Comparing the two compositions around a square" on p. 394. No locator of the README is flagged unverified.

**Duplication.** PressureLawsAndTaggedPacketsPartIV names the fresh desk only inside the route of its §2.3(a) (Grading from traffic) and states it nowhere for every kit, so 2.24 restates nothing; it stands in a section of its own, says it belongs in that roadmap's Layer 2 (still a pull request), and `additions.json` records it so. No other open roadmap states the entropy preorder, joint packets, the translator or the table operator of this part. TateShafarevichFiniteness, named in the Summary, is on main.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII (§§1.3, 2.4, 4.13 and its scope), PressureLawsAndTaggedPacketsPartIV (§§2.2, 2.3, 5.11), PressureLawsAndTaggedPacketsPartV (§§1.1, 1.2) and the scope of PressureLawsAndTaggedPacketsPartXII; nothing shared (machines, trampolines and the reverse estimate are SimultaneousFeasibilityOfPricesPartIII's, which names machine(t, r) as this part's business; decks are PressureLawsAndTaggedPacketsPartV's; no roadmap on main is close). No open pull request drops an id cited here or changes this roadmap.

**Supplier order.** Dependency check on the README:

    depcheck: 125 roadmaps, 569 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check on the README: citations of roadmaps not on main were read at the open heads of PressureLawsAndTaggedPackets and its Parts II, IV and V and of SimultaneousFeasibilityOfPricesPartII; 0 findings, no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. On the copy with the five signs of R01 restored it also reads SimultaneousFeasibilityOfPricesPartIII at its open head, again with 0 findings.

Citations of the sections the repair changed, resolved now ("draft" is an open, unaccepted board design; for SimultaneousArithmeticRealization all three open drafts carry these ids with the same subjects):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.9 | ActivationOfProjectedProductsPartII 4.14 | draft only | yes | (a) problems and ranges; (b) scalar certificates, valid at M: 0 < δ ≤ q ≤ 10^(−6), range, edges, diagonal, subsets, mixing, load |
| 3.9 | ActivationOfProjectedProductsPartII 4.15 | draft only | yes | (a) xCap; (b) Ready for problems |
| 3.9 | SimultaneousArithmeticRealization 1.2 | draft only | yes | (a) tables; (e) the problem of a table and Ready with #D·N ≤ s^(−10) |
| 3.9 | SimultaneousArithmeticRealization 1.6 | draft only | yes | (g) shares in [(1 − s^8)δ, (1 + s^8)δ] |
| 3.9 | SimultaneousArithmeticRealization 2.8 | draft only | yes | shards, stages, #D ≤ 1/s, rows, offsets |
| 3.9 | SimultaneousArithmeticRealization 2.9 | draft only | yes | theaters, E(r), Z(r), space(r) |
| 3.9 | SimultaneousArithmeticRealization 2.10 | draft only | yes | (c) wires, sites of wires, labels as maps on wires, Σ mass·k·log 2 = E(r)·vol a; (d) cap and the row bound |
| 3.9 | SimultaneousArithmeticRealization 2.11 | draft only | yes | cen, span, hop, trimSite, fuelSite, burner, the trimmed site of a wire; (a), (d), (f) |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | dust = 1/H, fee(v) = dust + v/G^64 |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII 2.4 | yes, open head | yes | Works (1)–(11); Forward at fee (\|t\| + \|b\|)·c with the fuel at delay·b; Active; R01 |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | draft only | yes | what every realm having Y has is appended to Y at fee 0 |
| 4.13 (remark) | SimultaneousFeasibilityOfPricesPartIII §4.13(f) | yes, open head | yes | (i), (ii): error ψ + 6φ under Works, φ ≥ 0 |
| 4.13 (remark) | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | (b): the bounce with ℓ + 3ε |

The other needs lines are unchanged since the earlier round, whose table resolved each of them; I rechecked that every cited id still heads a section of the same subject in the present drafts of the three family suppliers; the section check resolves the others at their open heads.

**Completeness.** 23 sections, each with a needs line, a locator line and a status; every layer ends with Examples and Dependencies. The Checks of the sampled sections were recomputed (table) and are true, and each excludes a named variant or treats a degenerate case. No process words, pull-request numbers, TeX delimiters, extraction line numbers or machine paths in the README, the Lean file or the manifest. `metadata.toml` has `core = true` under `math.NT`. The manifest records both cited works.

**Downstream use.** The statements are those SimultaneousArithmeticRealizationPartV takes from this part (Downstream consumers and the filed "Why it matters").
- Downstream use: the translation machine (4.13), 7 clauses: machine, Works, Forward, Active → SimultaneousFeasibilityOfPricesPartIII §2.4 (open head); tuned → 4.10(b); spring → 4.12(a); refinery, motor, T_w → 4.11; delay 1/v and the fee → 4.11(c); theater, shard, g(r), lab(r) → SimultaneousArithmeticRealization 2.8, 2.9 (draft); the activation inequality of space(r) → ActivationOfProjectedProductsPartII 4.15(c) (draft).
- Downstream use: the festival (5.17(b)), 6 clauses: a table Ready at L → SimultaneousArithmeticRealization 1.2(e) (draft); mic, pump, O_(w,𝒯) → 5.14; trace, foot, H_τ → ActivationOfProjectedProducts 3.7, 4.11 (draft); seats of spring(S r) → 4.12(a); leak → Conventions (F1), 5.14(c); the conclusion → 3.8(c), 3.9(c)–(e).
- Downstream use: absorption of graphs (6.21(d)), 5 clauses: frame, track, H → 6.18; gear, go → 6.21(a); band, play, graph → 6.21(b), (d); signed cell table → SimultaneousArithmeticRealization 1.2(a) (draft); dust → SimultaneousFeasibilityOfPricesPartII §0.5.

Every clause has a provider. In Lean none of the three can be written (no carrier at the pins), so no trial statement was written; the docstring's reasons are right as the suppliers stand.

**Copyright.** The README's statements were set beside the docstrings and declarations of the twenty library files read for the sample (some twenty docstrings, each a line or two) and beside the manuscript at three locators (Assumption 8.62 with Lemma 8.63, Definitions 9.29–9.30, "Adding a translated graph to another graph"): no run of shared wording; the README states in prose what the library states in Lean, and its comparison items describe the manuscript in the roadmap's own terms. The library's folders do not map one to one onto the layers (Layer 3 draws on Lesson, Drum, Cert and Hop; Layer 6 on Song and Wave), and the needs lines force the order of Layers 4 to 6 (4.11 needs 3.9; 5.14 needs 3.9 and 4.10; 6.20 needs 4.11 and 5.14–5.16).

Source independence: 23 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 11 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): independent.

Research link: the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for the finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on OAI26TSF, read at those theorems.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26TSF and OAI26lib (openai/math, 2026, unrefereed), which carry all four headlines; the field is mathematics (number theory); the sources' author is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

Filed text: 23 sections compared (all with the six opening paragraphs in the earlier round; the three places the repair touched, the gloss line of "Owned elsewhere", the opening of §9 and the remark after §13 of the filed text, board issue 41548, again now); departures: none. The gloss line is carried into the Notation as filed; the statements (a)–(e) of 3.9 and (a)–(d) of 4.13 are unchanged.

## Not verifiable

- The library was read as text and not built; the statements with status T2 (2.4, 2.24, the renaming of 4.12(a)) rest on its proofs.
- The sections of SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII were checked against open design drafts that are not accepted (for the first, three competing drafts); their ids and wording can still change.

## Source issues

- none

## For the human reviewers

- Sequencing: SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII supply every layer from 2 on, are in no merge order and have only unaccepted designs on the board. Whether this package waits for them is yours to decide; no edit of this package can settle it.
- Licence: both sources are machine-written texts of the openai/math repository; the manifest records Apache-2.0 at commit 25d68c0. The README restates the library's declarations in its own prose; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b1ea44945c759d7d3b42b6cbbd837562ccd1b7df", "job": "REV-PKG-SimultaneousArithmeticRealizationPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
