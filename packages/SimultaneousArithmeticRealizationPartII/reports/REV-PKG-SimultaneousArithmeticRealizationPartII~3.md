<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44996#issuecomment-8056873713 -->
Review (claude) of 619ecda

Verdict: accepted

**Source independence:** 27 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 11 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): independent.

**Research link:** the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for the finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on OAI26TSF, read at those theorems.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26TSF and OAI26lib (openai/math, 2026, unrefereed), which carry all four headlines; the field is mathematics (number theory); the sources' author is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the earlier round (the unsigned citations of SimultaneousFeasibilityOfPricesPartIII) and its format note are repaired, and the signed citations resolve at that roadmap's open head and state what is used. Every one of the fifteen sampled sections agrees with the library declaration named for it, hypotheses and constants included, the manuscript locators are on the printed pages given, the constants recompute, the filed text is carried without departure and `Suggested.lean` elaborates with no message. There are no findings, one small correction and one format note, neither blocking.

## C01 — The Dependencies entries of 2.5, 3.9 and 4.11 leave out sections that the needs lines of those sections list

A reader who plans work from a layer's Dependencies paragraph sees fewer prerequisites than the section's own needs line gives. The last repair completed the entry of 3.7 for exactly this reason and left three entries of the same kind.

Comparing each entry with its needs line, item by item: in the Dependencies of Layer 2, "2.5 needs 1.1, 1.2, 2.3, 2.4, 2.24 and the cited sections of SimultaneousArithmeticRealization, ActivationOfProjectedProductsPartII and PressureLawsAndTaggedPacketsPartIV" omits PressureLawsAndTaggedPackets §1.8 and PressureLawsAndTaggedPacketsPartV §1.1, both on the needs line of 2.5 (line 249); in the Dependencies of Layer 3, the entry of 3.9 omits ActivationOfProjectedProductsPartII 4.14 and ActivationOfProjectedProductsPartII 4.15 (needs line of 3.9, line 385); in the Dependencies of Layer 4, the entry of 4.11 omits ActivationOfProjectedProducts 3.8 (needs line of 4.11, line 448). The other twenty entries agree with their needs lines. No edge changes, since each item is already on a needs line. The smallest change: add the five items to the three entries, in the form the needs lines give them.

## N01 — The section of EntropyAndSourceCoding compared with in 1.1 and 6.18 now has an id

The remark closing the route of 1.1, the remark in 6.18, the Scope paragraph and the closing list of the contracts describe "the section on entropy of products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". At the open head of PressureLawsAndTaggedPacketsPartV that section is EntropyAndSourceCoding §1.4, and that roadmap cites it so. Would read better with the id beside the description; the description itself is right (its first statement has Ruzsa's triangle inequality as a special case, with H(Y) on the left and Y independent of (X, Z), as 6.18 says).

## Verified sound

**The earlier round, finding by finding.**

- The finding on the citations of SimultaneousFeasibilityOfPricesPartIII: repaired. The needs lines of 3.6 and 3.7 now read "SimultaneousFeasibilityOfPricesPartIII §1.3", that of 4.13 "SimultaneousFeasibilityOfPricesPartII §0.5; SimultaneousFeasibilityOfPricesPartIII §2.4; ActivationOfProjectedProductsPartII 2.9", and the Dependencies of Layers 3 and 4 carry the same signed forms; the Conventions sentence now reads "On the needs lines and in the Dependencies of the layers, these three roadmaps are written as the roadmap's name followed by a section id, with no section sign". No unsigned id of that roadmap remains in the README (searched).
- The format note on the opening of 3.9: repaired. It reads "the centres cen, the widths span, the vectors hop and the sites trimSite, fuelSite and burner are those of SimultaneousArithmeticRealization §2.11", which fits their use in 3.9(a) (a bound on a point, a width, the centre hop(i)/v).
- The finding of the first round on SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, answered "not actionable in this package": the reason still holds. None of the three is on main, among the open roadmap pull requests or in the merge order; on the board each has a filed target and design reviews, no accepted text. Not raised again; it is with the maintainers (last section).

The repaired pattern elsewhere: the incomplete Dependencies entry is C01. Every other citation of a roadmap that has a text in the repository carries its sign.

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartII/Suggested.lean` from the content checkout: exit status 0, no message. One import, `Mathlib.Basic.Real.Basic`, present at the pin; no declaration, no `sorry`, no `set_option`. There is therefore no signature to compare with the README and nothing for the one-tactic probe.

**Headline theorems** (from the Summary): the translation machine (4.11(c), 4.12(b), 4.13); the festival (5.17(b)); crossings and absorption (6.21(c), (d)); quiet responses (6.22). None is statable at the pins: a search of the pinned Mathlib and Tau Ceti for structures named Theater, Studio, Shard, Deck, Kit, Trampoline or Machine finds none (the only hits for Flow are Mathlib's dynamical flows and Tau Ceti's network flows, different objects). The module docstring names each headline with the carriers it lacks, and nothing stands in for them. Nothing is padding. The README presents no backticked name as its own; the Mathlib names resolve at the pin: `Equiv.piSplitAt` (with `DecidableEq`) and `Equiv.prodAssoc` in `Mathlib/Logic/Equiv/Prod.lean`; `Nat.le_ceil` and `Nat.ceil_lt_add_one` (the latter with 0 ≤ a) in `Mathlib/Algebra/Order/Floor/Semiring.lean`.

**Adversarial table** (values computed in this round: the sampled sections, the headlines, and the sections the earlier round's table had no row for).

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| 1.1(b) preorder | x = point(a); y = point(a) | ent(point(φa) + z) = ent(z) ≤ ent(map(x, φ) + z); x ≤ point(a) gives ent(x) ≤ 0 | not symmetric; as the Check says |
| 1.1(e), first inequality | q = packet deck packing y | ent(b+q̃+ỹ+x̃) ≤ ent(b+q̃) + [ent(q+y) − ent q] + [ent(q+x) − ent q] ≤ ent(b+ỹ) + δ(y) + ent(y+x) − ent y | holds; library `ent_dpi` |
| 1.1(e), second and third | b = 0, x = y; φ = ψ | δ(map y) ≤ 2δ(y); excess 3δ + δ(prod) 2δ = 5δ; at φ = ψ the added term is map(x, 0) = 0 | holds; `defect_map`, `ent_fusion` |
| 2.3(a) common lift | two lifts, fibers of sizes 2 and 3 | fiber of the common lift 2·3 = 6; completing lift of the first has fiber of size 3, 3·2 = 6 | holds; `Lift.common` uses `Equiv.piSplitAt` |
| 2.3(b), (c) | #f = 2, #f′ = 3; ent(x) = log 2 | E = 6·E(r) = 3·(2·E(r)); ent(copy) = size·log 2 against log 2 for the diagonal | holds; `copy_ent` |
| 2.4(b) | I a point; I = ∅ | ht(⊗x) ≤ ht(d_x); ht ≤ 0 and ≥ 0, so 0 | holds; `together_ht`; carrying needs traffic (`together_carry`) |
| 2.24 | #α = 1; #α = 2 | e = log 1 = 0, ht 0; e = log 2 ≈ 0.693, ht 0 | `fresh_desk` has no traffic hypothesis |
| 3.6(b), (d) | m = b = 0; f constant | p_τ(A⁰ + f@1) ≤ p_(τ+{w})(A⁰ + f@0 + w@0 + g@1) + err, f@0 dropped; rebate 0 ≤ 0 + 0 | consistent with the supplier's bounce |
| 3.6(c) | s = ∅; f constant in the pair | Hw(τ, A, ∅; f) = H_τ(A; f); H_τ(A; f′) + 0 from both the second and the third bullet | the bullets agree |
| 3.7(b) | b = q = 1/2; b = q = 0.6; η = 0, q = 0.1 | (1 + 1)·(1/2) = 1; 2.2·0.4 = 0.88 < 1; 1 ≤ 0.9 false | Safe(a, b, 0, 0, 2b) exactly up to b = 1/2; `safe_zero` |
| 3.7(c) | η = 2b | (xCap − val) + 3·2b·xCap = (xCap − val) + 6b·xCap | the library's `liftH` |
| 3.8(b), (c) | a = π/2, b = 2π; ℓ = 0, μ = s²; ℓ = 1 | (b − a)·2k = 3πk ≤ 3·s^(10^6)·s^(−2/10^4) ≤ s²; val = (1 − s²)·xCap; −s²·xCap ≤ 0; factor 2k + 1/(π/2) = 2k + 2/π | holds; `Warm.value`, `Warm.bound` |
| 3.9(a) | coordinatewise | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 = span/2 − 0.3·s^5·span < span/2 | interior; `inner_mix` |
| 3.9(b) load and claim | vol a ≤ H², width ≥ 1 | 2s^(−8)·H²·ε ≤ s^10/ε² iff 2H²ε³ ≤ s^18; s³ + 10^4·s^10 ≤ s² iff s + 10^4·s^8 ≤ 1 | valid; `hop_cert`, `hop_activates` |
| 3.9(c), (d) | sizes | #D·2N·hits ≤ s^(−1)·s^(−1)·s^(−8) = s^(−10); #Bis·k ≤ 2s^(−4)·H² ≤ s^(−8); (2k + 2/δ)·H·H·δ = 2kH²δ + 2H² ≤ s^(−3)/2 ≤ #Bis·s/2; s²·G² ≤ s/2 | V ≤ ρ + L·V + s; `billGate` |
| 4.10(a) | e = id; a swap of two slots of different colours | cf_id(z, x) = [z = x]; nonzero coefficient across colours | the swap is not in Hom; `cf_zero` |
| 4.11(c) | q = v, d = 0, b = 1; general | 1 ≤ 1 + s^8(1 − v); dq ≤ \|d\|·s^8(1 − q) as q ≤ 2ε² ≤ s^8/2; b(1 − q/v) ≤ \|b\|·s^10 | delay 1/v, fee (\|d\| + \|b\|)·s^8·vol a |
| 4.12(b) | b = 2v, ℓ = s² | (xCap − val) + 12v·xCap ≤ (2s² + 12ε²)·vol a ≤ 14s²·vol a ≤ vol(a)/N, since s^(2 − 10^(−4)) ≤ 10^(−11.9) < 1/14 and 1/N ≥ s^(1/10^4) | `loop_high`, `loop_fee`, `pass_high` with 2·(vol a/N) |
| 4.13(b)–(d) | vol a ≤ H; vol a = 0 | s^8·H ≤ 1/H as s^8·H² ≤ 1; 2/N ≤ 1/G^64 as N ≥ G^10000; fees 0 against dust > 0 | (b), (c) follow from (d); `forward`, `active` |
| 4.13, closing remark | φ = s^8·vol a, ψ = 2·vol(a)/N | ψ + 3·2φ = 2·vol(a)/N + 6·s^8·vol a | agrees with the supplier's §4.13(f)(ii) |
| 5.14(c) | c = d − 2δ\|d − e\|; d = e | c ≤ d − q(d − e) on [0, 2δ]; fee 2δ·\|d − e\|·vol S ≤ \|d − e\|·H·δ as 2G² ≤ H; fee 0 at d = e; leak ≤ s^(10^6 + 20 − 10^(−4)) ≤ s^5 | `wave_thrust`, `wave_fee`, `leak_small` |
| 5.15 | one sector, w = c = 1; V₁ = V₂; c = 0 | (b) gives (a); 2·beam against 1·beam; empty sum ≡ 0 | interior-disjointness needed |
| 5.17(a) | sizes | #Bis·#r·#rows·#slots·#D on both sides | a bijection of equal finite sets |
| 5.17(b) | L = 1, ρ = 0; I = Bis | V ≤ V + s; #Bis·k ≤ hits is what 3.8(c) asks | content only for L < 1; `festival` |
| 6.18 | 0 against s | 0 ⊲_0 s; s ⊲_d 0 forces H(s) ≤ d | listening not symmetric; `Listen.entropy` |
| 6.19(b), (c) | J = core, K = air; Φ = Ψ | H(ear) ≤ cap(air) − cap(core) ≤ s³·cap(air); (s³V + d) + s³V + (s³V + e) = 3s³V + d + e | `edge`, `crop_cross` |
| 6.20(a) | slopes | fuel ≥ 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε ≥ s^(−10^6); cell ≤ 2d ≤ 2s^(−1/10^5) | disjoint; `gas_disjoint` |
| 6.20(d) | Square(0, 0, 0, 0) | c = 0, both sides 0 | holds; `diamond` asks Square and a centred line, no signed cell table, as stated |
| 6.21(c) | losses | 3s³·G² + 2s^5 + 2s^5 ≤ s² iff 3s·G² + 4s³ ≤ 1; 3·s^(1 − 2/10^4) + 4s³ < 1 | holds |
| 6.21(d) | decomposition | (x − go y, ω) has H ≤ vol S + s^5; + H(ϵ) ≤ s²; s^5 + s² ≤ 2s² ≤ s^(1/10^4) ≤ 1/H | H ≤ vol S + dust |
| 6.22(a) | the four listenings; the exact graphs | s^5 + s^5 + 2s^5 + 2s^5 = 6s^5; syndromes 0 and last column y + response(x) | as stated |

**Sources: the seeded sample.** For the fifteen sampled sections I read the library files at commit 25d68c0 and compared statement with declaration, hypotheses and constants: Flow/Pack.lean and Flow/Raw.lean (1.1: Budget, the preorder, `mk_le`, Packet, Good with fresh, pack and grade, `Budget.pack`, `ent_dpi`, `defect_map`, `ent_fusion`); Gate/Ord/Lift.lean and Copy.lean (2.3); Gate/Ord/Family.lean and Solo.lean (2.4: `joint_pair`, `together`, `together_carry` under traffic, `together_solo`, `flight_cold`, `output_cold`); DT/Fresh.lean, `promote` in DT/Flight.lean and `fresh_desk` in DT/Grading.lean (2.24: the germ with shot send(0, id) and charge 0, its bill by pair at a step of length 0 with free, its rate by pair at the step from core 0 to core 1, promotion as the flight along the identity with the zero configuration); Gate/Drum/Return.lean (3.7); Gate/Cert/Common.lean (3.8); Gate/Hop/Cert.lean and Gate/Cert/Use.lean (3.9); Gate/Move/Slot.lean and Tune.lean (4.10); Gate/Move/Virgin.lean and Free.lean (4.12); Gate/Move/Machine.lean (4.13: the five fields of the machine, `works`, `forward` at dust and `active` at fee(vol a), both under vol a ≤ H, and the step `pass_high` under vol a ≤ H² that 4.13(d) states); Gate/Wave/Basic.lean (5.14); Gate/Wave/Festival.lean (5.17); Gate/Song/Track.lean (6.18); Gate/Song/Center.lean (6.19); Gate/Wave/Cross.lean and Square.lean (6.20). They agree throughout. OAI26TSF, at the manuscript counterparts of the sampled sections: Theorem 9.27 on p. 260; Definitions 8.55 and 8.56 and Section 8.7.2 on p. 220; Definition 8.61, Assumption 8.62 and Lemma 8.63 on p. 222, with the bound hA(1 − A/M) on that page; Theorem 8.64 and Section 8.7.4 on p. 223; Section 8.7.5 on p. 224; Definitions 9.29 and 9.30 on p. 262; Definitions 8.5 and 8.6 on p. 169; Theorem 14.4 on p. 391; Section 14.3.4 on p. 395; the named passages on pp. 265, 266, 393 and 394. Printed page numbers equal page positions (running heads read on pp. 222 and 262). No locator of the README is flagged unverified.

**Duplication.** PressureLawsAndTaggedPacketsPartIV at its open head states the fresh sector station (§5.11) and names the fresh reel only inside a route; it states no fresh desk for every kit, so 2.24 restates nothing, stands in a section of its own, says where it belongs, and the additions record lists it under this roadmap. Traffic, residuals, flights and the API on heights and on the desk of a ready reel are stated in that roadmap's §2.2 and are cited, not restated. Trampolines, machines and the reverse estimate are SimultaneousFeasibilityOfPricesPartIII's, which names the translator machine as this part's business in its consumers and scope. Decks are PressureLawsAndTaggedPacketsPartV's. Neither pinned library has any object of this part. TateShafarevichFiniteness, EntropyAndSourceCoding and ProbabilisticAndMetricNumberTheory are on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are in the merge order before this roadmap.

Overlap check: read ActivationOfProjectedProductsPartV (scope), SimultaneousFeasibilityOfPricesPartIII (§§1.3, 2.4, 4.13, consumers and scope), PressureLawsAndTaggedPacketsPartIV (§§2.2, 2.3, 5.11), PressureLawsAndTaggedPacketsPartV (§§1.1, 1.2) and PressureLawsAndTaggedPacketsPartXII (headings); nothing shared. No open pull request changes this roadmap or drops an id it cites; no roadmap on main is close.

**Supplier order.** Dependency check on the README:

    depcheck: 125 roadmaps, 568 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check on the README: citations of roadmaps not on main were read at the open heads of PressureLawsAndTaggedPackets and its Parts II, IV and V and of SimultaneousFeasibilityOfPricesPartII and PartIII; 0 findings, no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Citations of the sections the repair changed, resolved now. For the three suppliers with no text in the repository, "target only" means: the filed target on the board has the section with that minor id and subject, and two open roadmaps (SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProductsPartV) cite the same roadmap at the same ids; no design text could be opened.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | the bounce of (f, x, y, m, b, err); 3.6(b) uses it at m = b = 0 |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests and recoverability |
| 3.6 | ActivationOfProjectedProducts 1.1, 1.2 | target only | subject agrees | environments; support on roots |
| 3.6 | ActivationOfProjectedProducts 3.7, 3.8 | target only | subject agrees | test values and feet; the order calculus |
| 3.6 | ActivationOfProjectedProducts 4.9, 4.11 | target only | subject agrees | start traces and independent parts; entropy at a foot |
| 3.6 | ActivationOfProjectedProducts 5.12, 5.13 | target only | subject agrees | codes, seats, batches; rosters |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | the six clauses of a trampoline; (b) err = ℓ + 3ε |
| 3.7 | ActivationOfProjectedProducts 3.8, 4.11, 5.13 | target only | subject agrees | as for 3.6 |
| 3.7 | ActivationOfProjectedProductsPartII 2.6, 4.15, 4.16 | target only | subject agrees | studios and typed signals; the activation inequality; pads and outputs |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | the tower of scales, dust and fee |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, open head | yes | the data of a machine; Works (1)–(11); Forward at fee (\|t\| + \|b\|)·c with the fuel at delay·b; Active |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | target only | subject agrees | soundness of free deductions |
| 4.13 (remark) | SimultaneousFeasibilityOfPricesPartIII §4.13(f) | yes, open head | yes | Works, φ ≥ 0, Forward(α, φ), Active(α, ψ); error ψ + 6φ |
| 3.9 (opening) | SimultaneousArithmeticRealization §2.11 | target only | subject agrees | hops; only the description of the objects changed |

Other supplier sections opened at their open heads and found to state what is used: PressureLawsAndTaggedPackets §2.3 (Grading with its fresh, ticket, merge, image and kernel clauses and the block); PressureLawsAndTaggedPacketsPartII §1.3 (the laws free and pair); PressureLawsAndTaggedPacketsPartIV §2.2 (traffic with its three clauses, residual and flight, heights of products, the desk of a ready reel), §2.3(a) and §5.11. The prose citations resolve to headings of the same subjects: PressureLawsAndTaggedPackets §§1.1, 1.7–1.9, 2.1, 2.10, 2.12; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartXI §§1.2, 2.5; ActivationOfProjectedProductsPartV §3.14; SimultaneousFeasibilityOfPricesPartII §§0.1, 0.4, 0.5, 0.12, 5.17; EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a on main.

**Completeness.** 23 sections, each with a needs line, a locator line and a status; every layer ends with Examples and Dependencies. The Checks of the sampled sections were recomputed (table) and are true, and each excludes a named variant or treats a degenerate case. No process words, pull-request numbers, TeX delimiters, extraction line numbers or machine paths in the README, the Lean file, the manifest or the additions record. `metadata.toml` has `core = true` under `math.NT`. The manifest records both cited works.

**Downstream use.** The statements are those SimultaneousArithmeticRealizationPartV takes from this part (Downstream consumers; the filed "Why it matters").

- Downstream use: the translation machine (4.13), 7 clauses: machine, Works, Forward, Active → SimultaneousFeasibilityOfPricesPartIII §2.4; tuned → 4.10(b); spring → 4.12(a); refinery, motor, T_w → 4.11(a), (b); delay 1/v and the fee → 4.11(c); theater, shard, g(r), lab(r) → SimultaneousArithmeticRealization 2.8, 2.9; the activation inequality of space(r) → ActivationOfProjectedProductsPartII 4.15.
- Downstream use: the festival (5.17(b)), 6 clauses: a table Ready at L → SimultaneousArithmeticRealization 1.2; mic, pump, O_(w,𝒯) → 5.14; trace, foot, H_τ → ActivationOfProjectedProducts 3.7, 4.11; seats of spring(S r) → 4.12(a); leak → Conventions (F1), 5.14(c); the conclusion → 3.8(c), 3.9(c)–(e).
- Downstream use: absorption of graphs (6.21(d)), 5 clauses: frame, track, H → 6.18; gear, go → 6.21(a); band, play, graph → 6.21(b), (d); signed cell table → SimultaneousArithmeticRealization 1.2; dust → SimultaneousFeasibilityOfPricesPartII §0.5.

Every clause has a provider. None of the three can be written in Lean at the pins (no carrier), so no trial statement was written; the docstring's reasons are right as the suppliers stand.

**Copyright.** The README's statements were set beside the declarations and docstrings of the 24 library files read for the sample and beside the manuscript at three places (Definition 8.61 with Assumption 8.62, the head of Lemma 8.63, Definitions 9.29–9.30): no run of shared wording beyond what the mathematics forces (the longest is the phrase on signed representatives of at most e^22 bits, in a sentence that says the opposite of the source). The library's folders do not map one to one onto the layers (Layer 2 draws on Ord and DeskTheory; Layer 3 on Lesson, Drum, Cert and Hop; the Wave folder is split between Layers 5 and 6), and the needs lines force the order of Layers 4 to 6 (4.11 needs 3.9; 5.14 needs 3.9 and 4.10; 6.20 needs 4.11 and 5.14–5.16). Nothing is taken over as it stands, and `Suggested.lean` declares nothing.

Source independence: 27 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 11 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): independent.

Research link: the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for the finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on OAI26TSF, read at those theorems.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26TSF and OAI26lib (openai/math, 2026, unrefereed), which carry all four headlines; the field is mathematics (number theory); the sources' author is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

Filed text: 23 sections compared, with the six opening paragraphs (board issue 41548); departures: none. Two filed passages are carried as citations of their owner: the definition of traffic in §4(b) of the filed text is cited at PressureLawsAndTaggedPacketsPartIV §2.2, which states its three clauses as filed; the four facts of §15(c) are cited at the sections of ActivationOfProjectedProductsPartII that the filed route names. The fresh desk of §5(b) of the filed text is stated as 2.24, and 1.1(f) and 4.13(d) are additions that the Numbering paragraph declares.

## Not verifiable

- The library was read as text and not built; the statements with status T2 (2.4, 2.24, the renaming of 4.12(a)) rest on its proofs.
- No text of SimultaneousArithmeticRealization, ActivationOfProjectedProducts or ActivationOfProjectedProductsPartII could be opened: on the board each has a filed target and design reviews only. Their sections were checked by minor id and subject against the filed targets and against the ids two open roadmaps use for them; the clauses cited inside them (for instance §2.11(a), §4.16(e)) were not.

## Source issues

- none

## For the human reviewers

- Sequencing: SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII supply every layer from 2 on, are in no merge order and have no accepted text on the board. Whether this package waits for them is yours to decide.
- Licence: both sources are machine-written texts of the openai/math repository; the manifest records Apache-2.0 at commit 25d68c0. The README restates the library's declarations in its own prose; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "619ecda890d648aaff05302a626169ef0a002b26", "job": "REV-PKG-SimultaneousArithmeticRealizationPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
