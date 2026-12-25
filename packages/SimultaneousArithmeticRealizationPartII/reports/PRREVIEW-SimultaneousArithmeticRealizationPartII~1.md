# Review of SimultaneousArithmeticRealizationPartII (pull request #8905 at dedb123)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. Every layer from 2 on, and all four headline theorems, rest on 110 *Needs:* items that cite SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII. None of these three has any text in the repository, and the citations are written without the section sign, so neither the dependency check nor the section check sees them. This repeats a finding from the board rounds, and whether the roadmap waits for those three is for a human to decide. The mathematics I could check holds: the 15 sampled sections agree with the formal library at commit 25d68c0 and with the manuscript pages they cite, and every Check and scale inequality I recomputed is true. There are two small corrections (the description's sentence on dependencies, and the EntropyAndSourceCoding §1.4 id, which two open pull requests give to different sections) and no format notes.

## R01 (P1) — Layers 2–6 and every headline rest on sections of three roadmaps that have no text in the repository, cited in a form no check reads

Once merged, a reader of 2.3–6.22 cannot look up what a theater, a shard, a site, a hop, a trace and its feet, the entropy H_τ at a foot, a studio, a typed signal, a beam, the activation inequality, Ready or Square is. So no statement of Layers 2–6 can be checked against its suppliers or used. Nothing would hold the pull request until those suppliers exist, either.

How I know. The *Needs:* lines carry 148 items citing other roadmaps. Of these, 110 cite SimultaneousArithmeticRealization (36), ActivationOfProjectedProducts (30) or ActivationOfProjectedProductsPartII (44), on the *Needs:* lines of 2.3, 2.4, 2.5, 3.6–3.9, 4.10–4.13, 5.14–5.17, 6.18–6.20 and 6.22. Section 6.21 depends on them through 6.18–6.20, so only 1.1, 1.2 and 2.24 stand free of them. The Conventions' scales (F1)–(F5) and the Notation rest on them too. None of the three is on main or among the open roadmap pull requests. SimultaneousArithmeticRealization and ActivationOfProjectedProducts are not in the merge order. ActivationOfProjectedProductsPartII is in the merge order, but its only text is a design on the job board; the ids cited here do match that design's headings. The Conventions paragraph on the suppliers' numbering (line 37) prescribes that "these three roadmaps are written as the roadmap's name followed by a section id, with no section sign". The tools do not read ids written that way. I ran both checks on this head: the dependency check reports 0 problems, and the section check reports 0 findings, listing only the other six suppliers among the roadmaps it read. Both results come from the 110 items going unread, not from the items holding.

The smallest change: give these 110 items their sign, as this README already does for every other supplier (`SimultaneousArithmeticRealization §2.8`, `ActivationOfProjectedProducts §§3.7, 3.8 and 4.11`, `ActivationOfProjectedProductsPartII §4.15`), on the *Needs:* lines and in the Dependencies paragraphs of Layers 2–6. In the sentence of line 37 quoted above, replace "with no section sign" with the signed form. The section check will then hold this pull request until the three roadmaps are open pull requests or on main, and their ids can be checked against those texts. The description should say that it waits for them (C01).

Re-raised: F01

The package repair marked this finding not actionable. It gave two reasons: ordering the roadmap after these three is a merge-order decision, and the signed form makes the section check refuse the README. Neither reason holds at this stage. First, the merge is exactly what this pull request now asks for, and its own text is where the dependency has to be declared. Second, the section check's refusal of the signed form is a true report that the cited sections exist nowhere in the repository. Writing the citations so the tools skip them hides the dependency; it does not meet it.

## C01 — The description says that everything the README names, apart from roadmaps on main and the listed pull requests, is a consumer; three of its suppliers are neither

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are prerequisites (R01). None of them is on main, and none is a pull request that could merge first. Likewise, the validation line's report of no dependency problems for this roadmap is true only because the check that every supplier comes before its consumers in the merge order never reads those 110 citations. So that line says nothing about whether these three suppliers can merge first.

Text that would be right: "It also needs SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, which are neither on main nor open pull requests (110 *Needs:* items in Layers 2–6); it cannot merge before they do."

## C02 — EntropyAndSourceCoding §1.4 is added with different subjects by two open pull requests, and by the merge order it will not be the section this README means

The README cites "EntropyAndSourceCoding §1.4" four times, at lines 103, 636, 805 and 885. Each time it means the section on entropy of products of independent labels in groups that the PressureLawsAndTaggedPacketsPartV pull request adds. The pull request that adds EntropyProfilesAndGaussianModels also adds a §1.4 to EntropyAndSourceCoding, titled "The equality case of relabelling". The merge order puts EntropyProfilesAndGaussianModels (position 558) before PressureLawsAndTaggedPacketsPartV (585), so PressureLawsAndTaggedPacketsPartV will have to renumber its addition, and the bare id will then point to the wrong section. The words beside each citation identify the section, so a reader is not lost, and all four passages are comparisons only. When PressureLawsAndTaggedPacketsPartV renumbers, change the four citations to its new id.

## Verified sound

Adversarial pass. The dial used for the values: G = 10^6, N = n = H = 10^60000, s = 10^(−6·10^8), ε = s^(10^6), d ≤ s^(−10^(−5)). It satisfies (F1)–(F5) with equality in H^10000 = 1/s. Logarithms are base 10 unless marked.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) preorder | x = point(a); fresh deck on two points | ent(point(φa) + z) = ent(z) ≤ ent(map(x, φ) + z); ent(fresh) = ln 2 ≈ 0.693 > 0 = ent(0) | not symmetric, as the Check says | none |
| 1.1(d), (e) against Flow/Raw.lean, Flow/Pack.lean | Good's three clauses; ent_dpi, defect_map, ent_fusion | (pack): e = ent_c(f), ht ≤ h(c), as in the library; fusion 2δ + 3δ = 5δ | agree | none |
| 1.1(e), third, at φ = ψ | map(x, 0) = 0 | left ent(b + 2·map x); right the same + 5δ(x), δ ≥ 0 by PressureLawsAndTaggedPacketsPartV §1.2(f) | holds | none |
| 1.2(c), (d) | I = ∅; #I = 2 with ent x = ln 2 | empty: ent 0 = 0 = 0·ln 2; block 2 ln 2 ≈ 1.386 against the diagonal's ln 2 ≈ 0.693 | as stated; block ≠ diagonal | none |
| 2.24 | α a point; #α = 2 | e = ln 1 = 0 and ht 0; e = ln 2 ≈ 0.693 and ht 0; fresh_desk has no traffic hypothesis | holds for every kit | none |
| 3.6(a), (b) | s = ∅; seat of rate 0 | Hw(τ, A, ∅; f) = H_τ(A; f); H_fresh gives H_τ(A; f) + 0 | agrees with Pair.lean and Bounce.lean | none |
| 3.7(b) Safe | (a, b, η) = (0.1, 0.5, 1.0), (0.1, 0.6, 1.2); η = 0 | up: 2·0.5 = 1 ≥ 1; 2.2·0.4 = 0.88 < 1; η = 0 forces q ≤ 0 ≤ q | Safe(a, b, 0, 0, 2b) exactly for b ≤ 1/2 | none |
| 3.7(c) | η = 2b | (xCap − val) + 3·2b·xCap = (xCap − val) + 6b·xCap, as liftH | agrees | none |
| 3.8(b), (c) | ℓ = 0 with μ = s²; ℓ = 1; a = π/2 | log(3εH²) ≈ −6·10^14 ≤ −1.2·10^9 = log s²; val = (1 − s²)·xCap; factor 2k + 2/π | agrees with Cert/Common.lean | none |
| 3.9(a), (b) | the coordinate bound; the load | (1 − s^5)span/2 + s^5 span/5 < span/2; log(2H²ε³) ≈ −1.8·10^15 ≤ −1.08·10^10 = log s^18 | interior; certificate valid | none |
| 3.9(d) | the dial above | log(#Bis·k) ≤ 2.4·10^9 + 1.2·10^5 ≤ 4.8·10^9 = log hits; s²G² ≤ s/2: −1.2·10^9 ≤ −6·10^8 | V ≤ ρ + L·V + s | none |
| 4.10(a) | e = id; a cross-colour swap | cf_id(z, x) = [z = x]; the swap has a nonzero cross-colour coefficient, against cf_zero | Hom keeps colours | none |
| 4.11(c) | q = v, d = 0, b = 1; the motor read at b·v | 1 ≤ 1 + s^8(1 − v); wrong variant: s^8(1 − v) + v² ≪ 1 | delay 1/v pinned | none |
| 4.12(b) | b = 2v, ℓ = s² | (2s² + 12ε²)·vol a ≤ 14s²·vol a; log 14s² ≈ −1.2·10^9 ≤ −6·10^4 = log(1/N) | vol(a)/N per step, 2·vol(a)/N in all, as loop_high, pass_high | none |
| 4.13(a)–(d) | vol a ≤ H; vol a = 0 | log s^8H² ≈ −4.8·10^9 ≤ 0; log 2G^64 = 384.3 ≤ 6·10^4 = log N; fees 0 against dust > 0 | agrees with Machine.lean | none |
| 4.13 closing remark | φ = s^8·vol a, ψ = 2·vol(a)/N | SimultaneousFeasibilityOfPricesPartIII §4.13(f)(ii): ψ + 6φ = 2·vol(a)/N + 6s^8·vol a | as stated | none |
| 5.15(b) | V₁ = V₂ covering, w₁ = w₂ = c = 1; c = 0 | left 2β, right β; at c = 0 both sides 0; routed_trip asks value, apart, cover | interior-disjointness needed | none |
| 5.17(a), (b) | #r = 2, #Bis = 3, 2N = 4, 5 slots, #D = 2; L ≥ 1 | fan: 3·8·10 = 240 = 2·3·40; L ≥ 1: V ≤ ρ + V + s trivially | agrees with Festival.lean | none |
| 6.18 | 0 against s; x − y ≡ 0 | 0 ⊲_0 s; s ⊲_d 0 gives H(s) ≤ d; H(x − y) = H(0) = 0 | pseudometric; listening not symmetric | none |
| 6.20(a), (d) | fuel against cell slopes; Square(0, 0, 0, 0) | 2/(εs^100) − s^100/(2ε) ≥ 1/ε; log(1/ε) = 6·10^14 ≫ log 2d ≤ 6000.3; c = 0 | disjoint; agrees with gas_disjoint, diamond | none |
| 6.21(c), (d) | losses 2s^5 each; the loss of go | log(3sG²) ≈ −6·10^8 < 0; log(s^5 + s²) ≈ −1.2·10^9 ≤ −6·10^4 = log(1/H) | agrees with square, cross, absorb | none |
| 6.22(a), (b) | the exact lines p = ua x, q = ub x, m = uc x + ac u, n = v | syndromes 0, last column y + response(x); s^5 + s^5 + 2s^5 + 2s^5 = 6s^5 | agrees with render_cap, quiet_* | none |
| Headline: the translation machine | 4.12(b), 4.13 | theater, trace, studio, beam: SimultaneousArithmeticRealization §2.9, ActivationOfProjectedProducts §3.7, ActivationOfProjectedProductsPartII §§2.6, 4.16, no text | true in the library; unsupported here | R01 |
| Headline: the festival | 5.17(b) | Ready, mic, activation inequality: SimultaneousArithmeticRealization §1.2(e), ActivationOfProjectedProductsPartII §§4.15–4.16, no text | same | R01 |
| Headlines: crossings and absorption; quiet responses | 6.21, 6.22 | signed cell tables, Square, lyrics: SimultaneousArithmeticRealization §§1.2, 3.14, no text | same | R01 |
| Remarks of 1.1 and 6.18 (EntropyAndSourceCoding §1.4) | the two open additions of §1.4 | entropy of products of independent labels (PartV) against the equality case of relabelling (EntropyProfiles…), order 558 < 585 | the id will change | C02 |

Supplier citations of the changed sections (the whole roadmap is new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests, recoverability |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | flows, contexts, Dom, rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | flow laws, heights ≥ 0 |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, desks, tickets, liquid |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes, open head | yes | world rules (WAPI) |
| 1.1 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: fresh, merge, image, kernel, block |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, reels, flights, traffic, height API |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | (a): flow laws, Grading from traffic |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | decks and operations |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | rank, ent, dpi, defect, fusion 3δ |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests, recoverability |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | flows, contexts, Dom, rebates |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | flow laws, heights ≥ 0 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | decks and operations |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | rank, ent, dpi, defect, fusion 3δ |
| 2.3 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 2.3 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository, not in the merge order |
| 2.3 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | grids, shapes, Hom, vol, labels |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | rank, ent, dpi, defect, fusion 3δ |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | flows, contexts, Dom, rebates |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | flow laws, heights ≥ 0 |
| 2.4 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, desks, tickets, liquid |
| 2.4 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: fresh, merge, image, kernel, block |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, reels, flights, traffic, height API |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | (a): flow laws, Grading from traffic |
| 2.4 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | no | not verifiable | no text in the repository; accepted board design has a §1.1 |
| 2.4 | ActivationOfProjectedProductsPartII 1.2 | no | not verifiable | no text in the repository; accepted board design has a §1.2 |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | laws pair and free |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, reels, flights, traffic, height API |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | flow laws, heights ≥ 0 |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, reels, flights, traffic, height API |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | (a): flow laws, Grading from traffic |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | decks and operations |
| 2.5 | ActivationOfProjectedProductsPartII 1.2 | no | not verifiable | no text in the repository; accepted board design has a §1.2 |
| 2.5 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 2.5 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository, not in the merge order |
| 2.5 | SimultaneousArithmeticRealization 3.12 | no | not verifiable | no text in the repository, not in the merge order |
| 2.5 | SimultaneousArithmeticRealization 3.13 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 1.1 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 1.2 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 3.7 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 4.9 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | ActivationOfProjectedProducts 5.13 | no | not verifiable | no text in the repository, not in the merge order |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | trampoline, bounce err = ℓ + 3ε |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests, recoverability |
| 3.7 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository, not in the merge order |
| 3.7 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 3.7 | ActivationOfProjectedProducts 5.13 | no | not verifiable | no text in the repository, not in the merge order |
| 3.7 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 3.7 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository; accepted board design has a §4.15 |
| 3.7 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | trampoline, bounce err = ℓ + 3ε |
| 3.8 | ActivationOfProjectedProducts 3.7 | no | not verifiable | no text in the repository, not in the merge order |
| 3.8 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository, not in the merge order |
| 3.8 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 3.8 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 3.8 | ActivationOfProjectedProductsPartII 4.14 | no | not verifiable | no text in the repository; accepted board design has a §4.14 |
| 3.8 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository; accepted board design has a §4.15 |
| 3.8 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 3.8 | SimultaneousArithmeticRealization 1.1 | no | not verifiable | no text in the repository, not in the merge order |
| 3.8 | SimultaneousArithmeticRealization 2.7 | no | not verifiable | no text in the repository, not in the merge order |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 3.9 | ActivationOfProjectedProductsPartII 4.14 | no | not verifiable | no text in the repository; accepted board design has a §4.14 |
| 3.9 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository; accepted board design has a §4.15 |
| 3.9 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository, not in the merge order |
| 3.9 | SimultaneousArithmeticRealization 1.6 | no | not verifiable | no text in the repository, not in the merge order |
| 3.9 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 3.9 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository, not in the merge order |
| 3.9 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository, not in the merge order |
| 3.9 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository, not in the merge order |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | grids, shapes, Hom, vol, labels |
| 4.10 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository, not in the merge order |
| 4.10 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 4.10 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 4.10 | ActivationOfProjectedProductsPartII 2.8 | no | not verifiable | no text in the repository; accepted board design has a §2.8 |
| 4.10 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 4.10 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 4.10 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository, not in the merge order |
| 4.10 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository, not in the merge order |
| 4.11 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository, not in the merge order |
| 4.11 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 4.11 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository; accepted board design has a §2.9 |
| 4.11 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository; accepted board design has a §3.13 |
| 4.11 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 4.12 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 4.12 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 4.12 | ActivationOfProjectedProducts 5.13 | no | not verifiable | no text in the repository, not in the merge order |
| 4.12 | ActivationOfProjectedProductsPartII 1.2 | no | not verifiable | no text in the repository; accepted board design has a §1.2 |
| 4.12 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 4.12 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository; accepted board design has a §4.15 |
| 4.12 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head | yes | fresh sector station |
| 4.12 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository, not in the merge order |
| 4.12 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository, not in the merge order |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | dust = 1/H, fee(u) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, open head | yes | machines, Works, Forward, Active |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository; accepted board design has a §2.9 |
| 5.14 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 5.14 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 5.14 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository; accepted board design has a §2.9 |
| 5.14 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository; accepted board design has a §3.13 |
| 5.14 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 5.14 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository, not in the merge order |
| 5.14 | SimultaneousArithmeticRealization 1.6 | no | not verifiable | no text in the repository, not in the merge order |
| 5.14 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 5.14 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository, not in the merge order |
| 5.15 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 5.15 | ActivationOfProjectedProductsPartII 2.8 | no | not verifiable | no text in the repository; accepted board design has a §2.8 |
| 5.15 | ActivationOfProjectedProductsPartII 3.12 | no | not verifiable | no text in the repository; accepted board design has a §3.12 |
| 5.15 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository; accepted board design has a §3.13 |
| 5.15 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 5.16 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository; accepted board design has a §3.13 |
| 5.16 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 5.16 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository, not in the merge order |
| 5.16 | SimultaneousArithmeticRealization 1.4 | no | not verifiable | no text in the repository, not in the merge order |
| 5.16 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository, not in the merge order |
| 5.16 | SimultaneousArithmeticRealization 3.14 | no | not verifiable | no text in the repository, not in the merge order |
| 5.17 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 5.17 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 5.17 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository; accepted board design has a §4.15 |
| 5.17 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 6.18 | ActivationOfProjectedProducts 3.7 | no | not verifiable | no text in the repository, not in the merge order |
| 6.18 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository, not in the merge order |
| 6.18 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 6.18 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 6.19 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository, not in the merge order |
| 6.19 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository, not in the merge order |
| 6.19 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository; accepted board design has a §2.6 |
| 6.19 | ActivationOfProjectedProductsPartII 2.8 | no | not verifiable | no text in the repository; accepted board design has a §2.8 |
| 6.19 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository; accepted board design has a §2.9 |
| 6.19 | ActivationOfProjectedProductsPartII 3.12 | no | not verifiable | no text in the repository; accepted board design has a §3.12 |
| 6.19 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository; accepted board design has a §4.16 |
| 6.19 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head | yes | fresh sector station |
| 6.19 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository, not in the merge order |
| 6.19 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository, not in the merge order |
| 6.20 | ActivationOfProjectedProductsPartII 3.12 | no | not verifiable | no text in the repository; accepted board design has a §3.12 |
| 6.20 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository; accepted board design has a §3.13 |
| 6.20 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository, not in the merge order |
| 6.20 | SimultaneousArithmeticRealization 1.4 | no | not verifiable | no text in the repository, not in the merge order |
| 6.20 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository, not in the merge order |
| 6.20 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository, not in the merge order |
| 6.21 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | dust = 1/H, fee(u) |
| 6.22 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository, not in the merge order |
| 6.22 | SimultaneousArithmeticRealization 3.14 | no | not verifiable | no text in the repository, not in the merge order |

- Source locators checked against the text: the library locators of the 15 sampled sections, in 22 files of openai/math at 25d68c0 (Flow/Raw, Pack, Pi; DT/Core, Grading, Fresh; Gate/Lesson/Pair, Bounce; Drum/Return; Cert/Common; Move/Slot, Tune, Thrust, Free, Machine; Wave/Algebra, Festival, Cross, Square; Song/Track, Gear, Band, Echo, Response). Also 24 manuscript locators: Definitions 8.5–8.6 (p. 169); §8.7 (p. 219); Definitions 8.55–8.56 (p. 220); rule (4) of §8.7.2 (p. 221); Definition 8.61, Assumption 8.62 and Lemma 8.63 (p. 222); Theorem 8.64 and §8.7.4 (p. 223); §8.7.5 (p. 224); Theorem 9.27 (p. 260); Definitions 9.29–9.30 and §9.5 (p. 262); the passages on pp. 265, 266, 393 and 394; Theorem 14.4 (p. 391); §14.3.1 (p. 392); §14.3.2 (p. 394); §14.3.4 (p. 395). Printed page numbers match page positions; I checked the running heads on pp. 220–223, 262 and 395.
- Library declarations opened at the pins: Mathlib `Equiv.piSplitAt` and `Equiv.prodAssoc` (Mathlib/Logic/Equiv/Prod.lean), `Nat.le_ceil` and `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean, the latter with 0 ≤ a), and the module `Mathlib.Basic.Real.Basic` (it exists). In the pinned Tau Ceti, no flow of costs, deck, kit, reel, trace, studio or theater; its Combinatorics/Network flows are network flows.
- Cross-roadmap citations resolved: 38 *Needs:* items to six suppliers, read at their open heads, are found and state what is used. The 110 items to the three textless roadmaps are found nowhere in the repository (R01); for ActivationOfProjectedProductsPartII, the accepted board design has every cited id with the subject used here. Prose citations, all found: ActivationOfProjectedProductsPartV §3.14(d); PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartXI §§1.2(b), 2.5(a); SimultaneousFeasibilityOfPricesPartII §§0.4, 0.12, 5.17; SimultaneousFeasibilityOfPricesPartIII §4.13(f); EntropyAndSourceCoding §1.1 (main) and §1.4 (the PressureLawsAndTaggedPacketsPartV head); ProbabilisticAndMetricNumberTheory §5.1a (main); and SimultaneousArithmeticRealizationPartIV's and SimultaneousFeasibilityOfPricesPartIII's citations of this roadmap.
- Automatic checks, rerun on this head. Dependency check: "130 roadmaps, 621 edges, 0 problem(s)", with no UPWARD, CYCLE or moved line. Section check: "0 finding(s)", having read six suppliers and none of the three textless ones. No supplier gap, no gap wording, and no change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message; the file declares nothing, so there is no `sorry`, no `#check @name` to compare and no one-tactic probe to run. Its docstring rightly says that none of the four headlines is statable at the pins, since no trace, studio, theater or machine exists there or in a roadmap on main.
- Filed text: 29 sections compared (the six opening fields, §§1–23 and the end goal); departures: none. 5.15(c) is carried as citations of its owner. 1.1(f), 2.24 and 4.13(d) are additions (2.24 is the planned fresh desk of every kit), and the null pile's desk follows 2.24 for kits without traffic.
- Overlap check: read SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and PressureLawsAndTaggedPacketsPartIV (the lists on main and by results are empty); nothing shared. SimultaneousFeasibilityOfPricesPartIII owns machines and the reverse estimate of its §4.13(f), which 4.13 cites without restating; SimultaneousArithmeticRealizationPartIV cites this roadmap's sections as their owner. Searching every roadmap for the table operator, return trip, warm problems, the entropy preorder, joint packets and the looped translator found no second owner.
- Metadata: topic math.NT, core = true. It is a number-theory programme, so the key is right.

Downstream use: the translation machine (4.13 with 4.12(b); used by SimultaneousArithmeticRealizationPartV, named by SimultaneousFeasibilityOfPricesPartIII), 9 clauses: theater t, shard r → SimultaneousArithmeticRealization §§2.8–2.9 (no text, R01); grid g(r), shape a, vol → SimultaneousFeasibilityOfPricesPartII §0.1; machine, Works, Forward, Active → SimultaneousFeasibilityOfPricesPartIII §2.4; tuned signals → 4.10 on ActivationOfProjectedProductsPartII §2.6 (no text); spring(a) → 4.12(a) on PressureLawsAndTaggedPacketsPartIV §5.11; refinery, motor, translator → 4.11 on ActivationOfProjectedProductsPartII §4.16 (no text); delay 1/v → (F1) from SimultaneousArithmeticRealization §2.7 (no text); dust, fee → SimultaneousFeasibilityOfPricesPartII §0.5; trace, foot, H_τ, activation inequality → ActivationOfProjectedProducts §§3.7, 4.11 and ActivationOfProjectedProductsPartII §4.15 (no text).
Downstream use: the festival (5.17(b); used by SimultaneousArithmeticRealizationPartV), 7 clauses: space(r) and the activation inequality → SimultaneousArithmeticRealization §2.9, ActivationOfProjectedProductsPartII §4.15(c) (no text); 𝒯 Ready at L → SimultaneousArithmeticRealization §1.2(e) (no text); τ good for A → ActivationOfProjectedProducts §3.7 (no text); mic, pump, rate(pump) → 5.14(a) on ActivationOfProjectedProductsPartII §4.16(c) (no text); seats of spring(S r) → 4.12(a), ActivationOfProjectedProducts §5.12 (no text); O_(w,𝒯) → 5.14(b); vol S(r), s, leak → (F1), (F3).
Downstream use: crossings and absorption (6.21(c)–(d); used by SimultaneousArithmeticRealizationPartV), 6 clauses: frame and tracks → 6.18 on ActivationOfProjectedProducts §3.7 (no text); gear and go → 6.21(a), 4.11; band and play → 6.21(b), 5.14; signed cell tables and Square → SimultaneousArithmeticRealization §1.2(a), (c) (no text); graph → 6.21(d); dust → SimultaneousFeasibilityOfPricesPartII §0.5.

Source independence: 20 passages compared with 2 sources: the 15 sampled sections against their OAI26lib files and docstrings, and comparison items 1, 2, 5, 6 and 9 against OAI26TSF pp. 169, 220–221, 262 and 393–394. None is shared beyond identifiers, formulas and runs of at most four words. The largest share is OAI26lib, with 71 of 125 locators (file paths), against 54 printed-page locators of OAI26TSF. Contents were compared with OAI26TSF §§8.7, 9.5 and 14.3 and with the library's folders: independent. Layers 3–6 interleave the three manuscript sections. Layers 4–6 each gather one library folder (Gate/Move, Wave, Song), but those folders are not a sequence in the library, the layering is the filed text's, and the order is forced by the needs lines (4.11 needs 3.9, 5.14 needs 4.10, 6.20 needs 4.11 and 5.14–5.16).
Research link: the headlines are the library's forms of Theorem 8.64 (pp. 223–224), used in the proof of Theorem 9.27 (§9.5), and of the entropy estimates proving Theorem 14.4 (pp. 391–395) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, steps of the collection's proofs for Ш, ranks and zeros of elliptic L-functions. Rests on the README Summary and OAI26TSF, read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: each headline and central notion is a declaration of openai/math at 25d68c0 (Gate/Move/Machine, Gate/Wave/Festival, Gate/Song/Band, Echo, Response, read). Field: mathematics, an entropy calculus serving finiteness of Ш. No source author matches the pull request's author.

## Not verifiable

- The 36 sections of SimultaneousArithmeticRealization and the 30 of ActivationOfProjectedProducts cited on the *Needs:* lines: neither roadmap has text in the repository, and their board designs are not accepted.
- ActivationOfProjectedProductsPartII: I read it only as the accepted board design (its headings and §§1.2, 2.6, 2.9). The 44 uses were not checked clause by clause.
- The consumer claims for SimultaneousArithmeticRealizationPartIII and PartV in Downstream consumers: those roadmaps have no text in the repository.
- The filed status "proved in the collection's Lean development" for the sections outside the sample of 15.

## Source issues

- none

## For the human reviewers

- Sequencing: 110 *Needs:* items (Layers 2–6) cite SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII. None of them is on main or an open pull request, and the first two are not in the merge order. Should this roadmap wait for them (R01, re-raised from the package rounds)?
- Licence: the package manifest records openai/math as Apache-2.0; I did not open its licence file. The README restates its declarations in prose, and Suggested.lean declares nothing, so no code is reused.
