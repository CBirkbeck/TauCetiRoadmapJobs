# Review of SimultaneousArithmeticRealizationPartII (pull request #8905 at 8ce18f3)
**Verdict:** accepted

**Summary.** Accepted: this head has no finding that a change inside the folder can settle. The earlier finding on the three suppliers without text (SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII) is deferred and stands, and both earlier small corrections are repaired. The 15 sampled sections and all four headlines agree with the formal library at commit 25d68c0 and with the manuscript at the cited pages, and every scale inequality and Check I recomputed holds. There are two small corrections and no format notes; whether the roadmap waits for its three textless suppliers is left to a human.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: the description now reads "The roadmap also needs SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, which are neither on main nor open pull requests", and "The pull request cannot merge before these three roadmaps do."
- C02 — repaired: the four passages (the remarks closing 1.1 and 6.18, the Scope, and "Compared only") now cite "the section of EntropyAndSourceCoding titled "Entropy of products of independent labels in groups"". That title is the heading of the section that the pull request of PressureLawsAndTaggedPacketsPartV adds, and its first and second statements are the ones the two remarks describe.

## Deferred findings

- D01 — stands

## C01 — The merge-order block still says that the pull request adding EntropyProfilesAndGaussianModels must merge first

The generated merge-order block of the description says the roadmap "cites roadmaps on main by the numbering of open pull requests that revise them, which must merge first: #7099 (EntropyAndSourceCoding, CBirkbeck), #8425 (EntropyAndSourceCoding, CBirkbeck)". At this head the README cites no section of EntropyAndSourceCoding by a number that an open pull request gives it. It cites §1.1, which is on main, and one section by its title. Only the PressureLawsAndTaggedPacketsPartV pull request adds a section with that title; the other adds "The equality case of relabelling", which the README does not use. So the block names a pull request that this roadmap does not depend on.

Text that would be right: "It compares with one section of EntropyAndSourceCoding, cited by its title, that the PressureLawsAndTaggedPacketsPartV pull request (#8425) adds." A regenerated block would say this.

## C02 — The Scope cites ActivationOfProjectedProductsPartII §3.10, a section that no other part of the README names

In "It leaves", the line on ActivationOfProjectedProductsPartII (line 800) ends with "§§1.1, 1.2, 2.6, 2.8, 2.9, 3.10, 3.12, 3.13 and 4.14–4.16". The Conventions' list of that roadmap's sections (line 40), its entry under the supplier contracts (lines 857–860) and every needs line have §§1.1, 1.2, 2.6, 2.8, 2.9, 3.12, 3.13 and 4.14–4.16, and no §3.10. The subjects listed on line 800 are the subjects of those ten sections, so a reader cannot tell what §3.10 is cited for.

Either remove "3.10" from line 800, or, if it is meant as the owner of the cones of sectors that 5.15 uses ("p ∈ cone K, q ∈ cone L"), name its subject there, add it to the Conventions' list and the supplier contract, and cite it from 5.15. I could not check which is meant, because that roadmap has no text in the repository.

## Verified sound

Adversarial pass. Values are at the dial G = 10^6, N = n = H = 10^60000, s = 10^(−6·10^8), ε = s^(10^6), d ≤ s^(−10^(−5)), which meets (F1)–(F5) with equality in H^10000 = 1/s. Logarithms are base 10 unless marked ln.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) preorder and its Check | x = point(a); fresh deck on two points | ent(point(φa) + z) = ent(z) ≤ ent(map(x, φ) + z); ent(fresh) = ln 2 ≈ 0.693 > 0 = ent(point a) | preorder, not symmetric | none |
| 1.1(d), (e) against Flow/Raw.lean, Flow/Pack.lean | Good.fresh, pack, grade; Budget.pack, ent_dpi, ent_fusion | library: e = c.ent f and ht ≤ c.height; + y.defect; + 5·x.defect; README the same | agree | none |
| 1.1(e) first inequality, route | q packing y, q ≤ y | ent(q + y) − ent(q) ≤ ent(y + y) − ent(y) = δ(y); ent(q + x) − ent(q) ≤ ent(y + x) − ent(y) | route closes | none |
| 1.1(e) second and third | b = 0, x = y; A × A with Δ | ent(φx + φx) ≤ ent(φx) + 2δ(x); excess 3δ(x) + δ(prod(x, x)) = 2δ(x), sum 5δ(x) | hold | none |
| 1.1(f)(i) grade clause | zero ticket, zero depths | liquid_k(0) + r + rebate ≤ liquid_x(exact(0, f)) ≤ ht_x, by the ticket clause of Grading as the supplier states it | holds | none |
| 2.3 Check, 2.3(b) | #f = 2, #f′ = 3 | fiber f′ × f of size 6; E = 6·E(r) directly and as 3·(2·E(r)) | agree | none |
| 2.4 Checks | I a point; I empty | ht(⊗x) ≤ ht(d_x); ht ≤ empty sum 0 and ht ≥ 0, so 0 | hold | none |
| 2.24 | α a point; #α = 2 | e = ln 1 = 0, ht 0; e = ln 2, ht 0; library fresh_desk has no traffic hypothesis | every kit | none |
| 2.5(b), (c) | null pile; size(u) = 3 | deck 0, e = 0/E(r) = 0; ht(copy) ≤ 3·ht(d_x)/(3·Z(r)) = ht(x) | agree with Pile.lean | none |
| 3.7(b) Safe | (a, b, η) = (0.1, 0.5, 1), q = 0.5; (0.1, 0.6, 1.2), q = 0.6; η = 0 | 2·0.5 = 1 ≥ 1; 2.2·0.4 = 0.88 < 1; η = 0 gives q ≤ 0 and q ≥ 0 | b ≤ 1/2 needed; slack needed | none |
| 3.7(c) | η = 2b | 3·(2b)·xCap = 6b·xCap, as liftH in Drum/Return.lean | agree | none |
| 3.8(b), (c) | ℓ = 0, μ = s²; ℓ = 1; a = π/2 | log(3εH²) ≈ −6·10^14 ≤ −1.2·10^9 = log s²; val = (1 − s²)·xCap; −s²·xCap ≤ 0; factor 2k + 2/π | agree with Cert/Common.lean | none |
| 3.9(a) | coordinate bound | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 = span/2 − 0.3·s^5·span < span/2 | interior | none |
| 3.9(b) load and claim | the dial | log(2H²ε³) ≈ −1.8·10^15 ≤ −1.08·10^10 = log s^18; s³ + 10^4·s^10 ≤ s² | certificate valid | none |
| 3.9(d) | the dial | log(2s^(−4)H²) ≈ 2.4·10^9 ≤ 4.8·10^9 = log hits; log(s²G²) ≈ −1.2·10^9 ≤ −6·10^8; log(2H²) ≈ 1.2·10^5 ≤ 1.8·10^9 | V ≤ ρ + L·V + s | none |
| 4.10(a) Checks | e = id; a cross-colour move | cf_id(z, x) = [z = x]; nonzero cross-colour coefficient against cf_zero in Move/Slot.lean | Hom keeps colours | none |
| 4.11(c) | q = v, d = 0, b = 1; motor read at b·v | 1 ≤ 1 + s^8(1 − v); variant: s^8(1 − v) + v² ≪ 1 | delay 1/v pinned | none |
| 4.11(c) arithmetic | q ≤ 2ε², s² ≤ 1/2 | \|d\|q ≤ \|d\|s^8(1 − q); \|b\|·s^10 ≤ \|b\|s^8(1 − q) | as stroke_eq | none |
| 4.12(b) | b = 2v, ℓ = s² | (2s² + 12ε²)·vol a ≤ 14s²·vol a; log 14s² ≈ −1.2·10^9 ≤ −6·10^4 = log(1/N) | vol(a)/N twice, as loop_high, loop_fee, pass_high | none |
| 4.13(a)–(d) | vol a ≤ H; empty shape | log(s^8H²) ≈ −4.8·10^9 < 0; log(2G^64) = 384.3 ≤ 6·10^4; fees 0 against dust > 0 | agree with Move/Machine.lean | none |
| 4.13 closing remark | φ = s^8·vol a, ψ = 2·vol(a)/N | the supplier's (f)(ii): ψ + 3·2φ = 2·vol(a)/N + 6s^8·vol a | as stated | none |
| 5.14(c) | d = e; the fee | c = d holds; 2δ·G² ≤ H·δ; log leak ≈ −6·10^14 ≤ −3·10^9 = log s^5 | agree with wave_fee, leak_small | none |
| 5.15(b) | V₁ = V₂, w₁ = w₂ = c = 1; c = 0 | left 2β, right β; both 0; routed_trip asks value, apart, cover | interior-disjointness needed | none |
| 5.17(a), (b) | #r = 2, #Bis = 3, 2N = 4, 5 slots, #D = 2; L ≥ 1 | 3·8·10 = 240 = 2·3·40; ρ + L·V + s ≥ V | agree with Wave/Festival.lean | none |
| 6.18 | 0 against s; x ≡ y | 0 ⊲_0 s; s ⊲_d 0 gives H(s) ≤ d; H(x − y) = 0 | pseudometric; listening not symmetric | none |
| 6.20(a) Check | fuel against cell slopes | 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε; log(1/ε) = 6·10^14 against log 2d ≤ 6000.3 | disjoint | none |
| 6.21(c), (d) | losses 2s^5 each | log(3sG²) ≈ −6·10^8 < 0; log(s^5 + s²) ≈ −1.2·10^9 ≤ −6·10^4 = log(1/H) | agree with set_budget, square, cross, absorb | none |
| 6.22(a) | the four listenings | s^5 + s^5 + 2s^5 + 2s^5 = 6s^5; library 4·vol + H(y + response) + 6·s^5 | agree with render_cap | none |
| Headline: the translation machine | 4.11(c), 4.12(b), 4.13 | pass_fee: (\|d\| + \|b\|)·(s^8·vol); pass_high: 2·(vol/N) under vol ≤ H²; works, forward, active | true in the library; suppliers D01 | none |
| Headline: the festival | 5.17(b) | library: rate(pump) ≤ H + H·leak, cap by Hw at {root x}, vol ≤ rank + (L·vol + s) | same | none |
| Headline: crossings and absorption | 6.21(c), (d) | library: ≤ s², ≤ s², ≤ vol + dust, each for Gate tables | same | none |
| Headline: quiet responses | 6.22(a), (b) | library: render_cap; Quiet is H(response) ≤ s²; Square(c, a, d, b); add at (a, b, a + b, d); slide under Agree | same | none |
| Scope line on ActivationOfProjectedProductsPartII | ids on line 800 against lines 40 and 857–860 | 11 ids against 10; the extra one is 3.10 | stray id | C02 |
| Remarks of 1.1 and 6.18 (the titled section) | its two statements | H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X); H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹) | as the remarks say | none |

Supplier citations of the changed sections (the roadmap is new, so every section):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, tests, exact reads and ≤ |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, ent_c, Dom, requests, rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, heights ≥ 0 |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, liquid, Carries |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | the world rules (WAPI) |
| 1.1 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: fresh, ticket, merge, image, kernel, block |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, traffic, the desk of a ready reel |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | clause (a): flow laws, Grading from traffic |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks and their operations |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | rank, ent, data processing, defect, excess 3δ |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, tests, exact reads and ≤ |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, ent_c, Dom, requests, rebates |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, heights ≥ 0 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks and their operations |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | rank, ent, data processing, defect, excess 3δ |
| 2.3 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 2.3 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository (D01) |
| 2.3 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, at its open head | yes | grids, shapes, Hom, vol, labels |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | rank, ent, data processing, defect, excess 3δ |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | flows, contexts, ent_c, Dom, requests, rebates |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, heights ≥ 0 |
| 2.4 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, liquid, Carries |
| 2.4 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading: fresh, ticket, merge, image, kernel, block |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, traffic, the desk of a ready reel |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | clause (a): flow laws, Grading from traffic |
| 2.4 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | no | not verifiable | no text in the repository (D01) |
| 2.4 | ActivationOfProjectedProductsPartII 1.2 | no | not verifiable | no text in the repository (D01) |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, at its open head | yes | the cost class with the laws free and pair |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, traffic, the desk of a ready reel |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | the flow laws, heights ≥ 0 |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | kits, reels, traffic, the desk of a ready reel |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | clause (a): flow laws, Grading from traffic |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | decks and their operations |
| 2.5 | ActivationOfProjectedProductsPartII 1.2 | no | not verifiable | no text in the repository (D01) |
| 2.5 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 2.5 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository (D01) |
| 2.5 | SimultaneousArithmeticRealization 3.12 | no | not verifiable | no text in the repository (D01) |
| 2.5 | SimultaneousArithmeticRealization 3.13 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 1.1 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 1.2 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 3.7 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 4.9 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 3.6 | ActivationOfProjectedProducts 5.13 | no | not verifiable | no text in the repository (D01) |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, at its open head | yes | trampolines and the bounce |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, tests, exact reads and ≤ |
| 3.7 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository (D01) |
| 3.7 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 3.7 | ActivationOfProjectedProducts 5.13 | no | not verifiable | no text in the repository (D01) |
| 3.7 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 3.7 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository (D01) |
| 3.7 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, at its open head | yes | trampolines and the bounce |
| 3.8 | ActivationOfProjectedProducts 3.7 | no | not verifiable | no text in the repository (D01) |
| 3.8 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository (D01) |
| 3.8 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 3.8 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 3.8 | ActivationOfProjectedProductsPartII 4.14 | no | not verifiable | no text in the repository (D01) |
| 3.8 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository (D01) |
| 3.8 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 3.8 | SimultaneousArithmeticRealization 1.1 | no | not verifiable | no text in the repository (D01) |
| 3.8 | SimultaneousArithmeticRealization 2.7 | no | not verifiable | no text in the repository (D01) |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 3.9 | ActivationOfProjectedProductsPartII 4.14 | no | not verifiable | no text in the repository (D01) |
| 3.9 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository (D01) |
| 3.9 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository (D01) |
| 3.9 | SimultaneousArithmeticRealization 1.6 | no | not verifiable | no text in the repository (D01) |
| 3.9 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 3.9 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository (D01) |
| 3.9 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository (D01) |
| 3.9 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository (D01) |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, at its open head | yes | grids, shapes, Hom, vol, labels |
| 4.10 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository (D01) |
| 4.10 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 4.10 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 4.10 | ActivationOfProjectedProductsPartII 2.8 | no | not verifiable | no text in the repository (D01) |
| 4.10 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 4.10 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 4.10 | SimultaneousArithmeticRealization 2.9 | no | not verifiable | no text in the repository (D01) |
| 4.10 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository (D01) |
| 4.11 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository (D01) |
| 4.11 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 4.11 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository (D01) |
| 4.11 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository (D01) |
| 4.11 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProducts 5.13 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProductsPartII 1.2 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository (D01) |
| 4.12 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | the fresh sector station |
| 4.12 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository (D01) |
| 4.12 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository (D01) |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, at its open head | yes | dust = 1/H, fee(v) = dust + v/G^64 |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, at its open head | yes | machines, Works (1)–(11), Forward, Active |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository (D01) |
| 5.14 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 5.14 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 5.14 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository (D01) |
| 5.14 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository (D01) |
| 5.14 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 5.14 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository (D01) |
| 5.14 | SimultaneousArithmeticRealization 1.6 | no | not verifiable | no text in the repository (D01) |
| 5.14 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 5.14 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository (D01) |
| 5.15 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 5.15 | ActivationOfProjectedProductsPartII 2.8 | no | not verifiable | no text in the repository (D01) |
| 5.15 | ActivationOfProjectedProductsPartII 3.12 | no | not verifiable | no text in the repository (D01) |
| 5.15 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository (D01) |
| 5.15 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 5.16 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository (D01) |
| 5.16 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 5.16 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository (D01) |
| 5.16 | SimultaneousArithmeticRealization 1.4 | no | not verifiable | no text in the repository (D01) |
| 5.16 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository (D01) |
| 5.16 | SimultaneousArithmeticRealization 3.14 | no | not verifiable | no text in the repository (D01) |
| 5.17 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 5.17 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 5.17 | ActivationOfProjectedProductsPartII 4.15 | no | not verifiable | no text in the repository (D01) |
| 5.17 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 6.18 | ActivationOfProjectedProducts 3.7 | no | not verifiable | no text in the repository (D01) |
| 6.18 | ActivationOfProjectedProducts 3.8 | no | not verifiable | no text in the repository (D01) |
| 6.18 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 6.18 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProducts 4.11 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProducts 5.12 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProductsPartII 2.6 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProductsPartII 2.8 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProductsPartII 2.9 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProductsPartII 3.12 | no | not verifiable | no text in the repository (D01) |
| 6.19 | ActivationOfProjectedProductsPartII 4.16 | no | not verifiable | no text in the repository (D01) |
| 6.19 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | the fresh sector station |
| 6.19 | SimultaneousArithmeticRealization 2.10 | no | not verifiable | no text in the repository (D01) |
| 6.19 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository (D01) |
| 6.20 | ActivationOfProjectedProductsPartII 3.12 | no | not verifiable | no text in the repository (D01) |
| 6.20 | ActivationOfProjectedProductsPartII 3.13 | no | not verifiable | no text in the repository (D01) |
| 6.20 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository (D01) |
| 6.20 | SimultaneousArithmeticRealization 1.4 | no | not verifiable | no text in the repository (D01) |
| 6.20 | SimultaneousArithmeticRealization 2.8 | no | not verifiable | no text in the repository (D01) |
| 6.20 | SimultaneousArithmeticRealization 2.11 | no | not verifiable | no text in the repository (D01) |
| 6.21 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, at its open head | yes | dust = 1/H, fee(v) = dust + v/G^64 |
| 6.22 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | no text in the repository (D01) |
| 6.22 | SimultaneousArithmeticRealization 3.14 | no | not verifiable | no text in the repository (D01) |

- Source locators checked against the text: the library locators of the 15 sampled sections and of 6.22, 83 declaration names in 27 files of openai/math at 25d68c0 (Flow/Raw, Pack; DT/Core, Grading, Fresh, Flight; Gate/Ord/Lift, Copy, Family, Solo, Pile; Drum/Return; Cert/Common; Move/Slot, Tune, Pass, Thrust, Virgin, Free, Machine; Wave/Basic, Algebra, Festival; Song/Track, Gear, Band, Echo, Response), all found, none with `sorry` or `axiom`. Manuscript: 26 locators (Definitions 8.5, 8.6, 8.55, 8.56, 8.61, 9.29, 9.30; Assumption 8.62; Lemma 8.63; Theorems 8.64, 9.27, 14.4; §§8.7, 8.7.2, 8.7.4, 8.7.5, 9.5, 14.3.1, 14.3.2, 14.3.4; rule (4); the five named passages), each on the page cited; printed numbers read on pp. 220, 221, 223, 262 and 395.
- Library declarations opened at the pins: the module `Mathlib.Basic.Real.Basic` exists (Mathlib/Basic/Real/Basic.lean). The library near-match list is empty, as the file declares nothing.
- Cross-roadmap citations resolved: 38 needs items to six suppliers found at their open heads, each stating what is used; 110 items to the three textless roadmaps found nowhere in the repository (D01). Prose citations found: EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a on main; the titled section of EntropyAndSourceCoding, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartXI §§1.2 and 2.5, SimultaneousFeasibilityOfPricesPartII §§0.4, 0.12 and 5.17, SimultaneousFeasibilityOfPricesPartIII §4.13(f) and ActivationOfProjectedProductsPartV §3.14 at open heads.
- Automatic checks, rerun on this head. Dependency check: "depcheck: 126 roadmaps, 608 edges, 0 problem(s)", no UPWARD, CYCLE or moved line. Section check: "sections: 0 finding(s)", having read six suppliers at their open heads. No change outside the folder; no gap wording.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message. The file declares nothing, so there is no `#check @name` to compare and no one-tactic probe to run; its docstring names the four headlines as not statable and the carriers each lacks, and no roadmap on main declares a trace, a studio, a theater or a machine.
- Filed text: 29 sections compared (the six opening fields, §§1–23 and the end goal); departures: none. 5.15(c) and the traffic clauses of the filed §4(b) are carried as citations of their owners; the filed "Deep terms" is carried as corrected in an earlier round; 1.1(f), 2.24, 2.5(d)'s last sentence and 4.13(d) are additions.
- Overlap check: read SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and PressureLawsAndTaggedPacketsPartIV (the other two lists are empty); nothing shared. SimultaneousArithmeticRealizationPartIV cites this roadmap's sections as their owner; SimultaneousFeasibilityOfPricesPartIII owns machines and leaves the translator's machine to this roadmap; PressureLawsAndTaggedPacketsPartIV names the fresh reel only inside a route. A search of every roadmap for the entropy preorder, joint packets, the return trip, warm problems, the looped translator, quiet lyrics and the null pile found no second owner.
- Metadata: topic math.NT, `core = true`, as for the other parts of the family.

Downstream use: the translation machine (4.13 with 4.12(b); from the Summary and Downstream consumers), 9 clauses: theater t, shard r → SimultaneousArithmeticRealization §§2.8–2.9 (no text, D01); grid, shape, vol → SimultaneousFeasibilityOfPricesPartII §0.1; machine, Works, Forward, Active → SimultaneousFeasibilityOfPricesPartIII §2.4; tuned signals → 4.10 on ActivationOfProjectedProductsPartII §2.6 (D01); spring(a) → 4.12(a) on PressureLawsAndTaggedPacketsPartIV §5.11; refinery, motor, translator → 4.11 on ActivationOfProjectedProductsPartII §4.16 (D01); delay 1/v → (F1); dust, fee → SimultaneousFeasibilityOfPricesPartII §0.5; trace, foot, H_τ, activation inequality → ActivationOfProjectedProducts §§3.7, 4.11 and ActivationOfProjectedProductsPartII §4.15 (D01).
Downstream use: the festival (5.17(b); from the Summary), 7 clauses: space(r), activation inequality → SimultaneousArithmeticRealization §2.9, ActivationOfProjectedProductsPartII §4.15(c) (D01); 𝒯 Ready at L → SimultaneousArithmeticRealization §1.2(e) (D01); τ good for A → ActivationOfProjectedProducts §3.7 (D01); mic, pump, rate(pump) → 5.14(a); seats of spring(S r) → 4.12(a); O_(w,𝒯) → 5.14(b); vol S(r), s, leak → (F1), (F3).
Downstream use: crossings and absorption (6.21(c)–(d); from the Summary), 6 clauses: frame, tracks → 6.18; gear, go → 6.21(a), 4.11; band, play → 6.21(b), 5.14; signed cell tables, Square → SimultaneousArithmeticRealization §1.2(a), (c) (D01); graph → 6.21(d); dust → SimultaneousFeasibilityOfPricesPartII §0.5.

Source independence: 21 passages compared with 2 sources (the 15 sampled sections and 6.22 against their OAI26lib files and docstrings; comparison items 1, 2, 6, 8 and 9 against OAI26TSF pp. 220–221, 223, 260, 262 and 395–396), none shared beyond identifiers, formulas and runs of at most four words; largest share OAI26lib, 72 file locators against 35 printed-page locators of OAI26TSF before the References; contents compared with OAI26TSF §§8.7, 9.5 and 14.3 and with the library's folders: independent. Layers 3–6 interleave the three manuscript sections; the order of Layers 4–6 is forced by the needs lines (4.11 needs 3.9, 5.14 needs 4.10, 6.20 needs 4.11 and 5.14–5.16).
Research link: the headlines are the library's forms of Theorem 8.64 (p. 223), used in the proof of Theorem 9.27 (§9.5), and of the entropy estimates proving Theorem 14.4 (pp. 391–395) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, steps of the collection's proofs for Ш, ranks and zeros of elliptic L-functions. Rests on the README Summary and OAI26TSF, read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: each headline and central notion is a declaration of openai/math at 25d68c0 (Gate/Move/Machine, Gate/Wave/Festival, Gate/Song/Band, Echo, Response, read). Field: mathematics, an entropy calculus serving finiteness of Ш. No source author matches the pull request's author.

## Not verifiable

- The 36 cited sections of SimultaneousArithmeticRealization and the 30 of ActivationOfProjectedProducts: neither roadmap has text on main or in an open pull request (D01).
- The 44 cited sections of ActivationOfProjectedProductsPartII: no text on main or in an open pull request (D01); I read only the headings of its design on the board, which carry every cited id and also a §3.10.
- The consumer claims for SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartV under Downstream consumers: those roadmaps have no text in the repository.
- The filed status "proved in the collection's Lean development" for the sections outside the sample (1.2, 3.6, 3.9, 4.13 beyond Machine.lean, 5.16, 6.19, 6.20): their library files were not opened this round.
- The third Check of 3.9 (direction of the mix) and the Check of 6.20 on a site centred at hop(i): they rest on the definitions of hop and fuelSite in SimultaneousArithmeticRealization §2.11, which has no text.

## Source issues

- none

## For the human reviewers

- Sequencing: 110 needs items (Layers 2–6) cite SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, none on main or an open pull request, written without a section sign so that no check reads them (README line 37). Should this roadmap wait for them?
- Licence: the package manifest records openai/math as Apache-2.0; I did not open its licence file. The README restates declarations in prose and Suggested.lean declares nothing, so no code is reused.
