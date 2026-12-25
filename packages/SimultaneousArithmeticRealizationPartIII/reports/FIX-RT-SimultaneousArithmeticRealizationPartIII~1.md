# FIX-RT-SimultaneousArithmeticRealizationPartIII~1: repair of red-team round 1 (passes a and b)

Files changed: `packages/SimultaneousArithmeticRealizationPartIII/README.md`, `packages/SimultaneousArithmeticRealizationPartIII/sources.toml` (the OAI26lib locator names DeskTheory/Pi.lean, and `cited_for` adds "Conventions"). `Suggested.lean`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-SimultaneousArithmeticRealizationPartIII~1a/F01, RT-SimultaneousArithmeticRealizationPartIII~1b/F01 (P2) — applied

Needs lines: 3.13 gains SimultaneousArithmeticRealizationPartII §2.5, 3.15 gains §3.7, and 3.16 gains §§2.3 and 2.5. The Conventions bullet "Needs lines and Dependencies" now confines the Dependencies-only rule to three suppliers (ActivationOfProjectedProducts, its Part II, SimultaneousArithmeticRealization) and lists SimultaneousArithmeticRealizationPartII with the Needs-line suppliers. The Dependencies paragraphs are unchanged.

Evidence: SimultaneousArithmeticRealizationPartII is an open pull request that adds a new roadmap folder, and it comes earlier than this roadmap in the merge order. Its head is now 8ce18f3, two commits after the dedb123 the reviews read; those commits change only lines 103, 636, 805 and 885 of its README. Its §2.3(a) (lifts, common shards), §2.5(a) (piles, rate e(d_x)/E(r), height ht(d_x)/Z(r)) and §3.7(c) (the return trip) are unchanged and state what is used here. Its own needs lines do not cite this roadmap, so the new edges make no cycle (the section check reports none).

## RT-SimultaneousArithmeticRealizationPartIII~1a/F02 (P2) — applied

Old: the slope law was uncited in 1.2(e) and credited to PressureLawsAndTaggedPacketsPartIV §2.2, API, in 3.15(c), 3.16(a) and two status lines. New: the Conventions derive e(x₁ × ⋯ × x_n) = Σ e(x_i) from §§1.1(f), 2.3(a) and 2.2, which those five places cite; §2.2 stays for heights. Needs and Dependencies gain §1.1 (1.2, 3.15, 3.16) and §2.3 (1.2, 3.15).

Evidence for the finding: at the open head 9924448 of PressureLawsAndTaggedPacketsPartIV, the "Heights" bullet of the §2.2 API says only that ht_x ≥ 0 and that the height of a product is at most the sum. No clause of §2.2 states a slope law for products.

The derivation, checked step by step:
- By §2.2, the cost of a context of the setup is the lab's price of the product of the reels of its desks.
- So the context with desks x_1, …, x_n and the one-desk context of their product have equal costs at starts 0. A one-factor product is isomorphic to its reel, and lab prices are invariant along isomorphisms by the law pull.
- On the first context, ent of the identity is Σ e_i by §1.1(f) (ent of an injective map). The flow laws hold for the setup of every kit by §2.3(a).
- On the second, ent of the identity is e of the product, because the desk of a ready reel has entropy e and ent equal to H (§2.2 API "the desk of a ready reel"). The product is ready by "Products of ready reels are ready" (§2.2 API).

The library's route agrees: OAI26lib DT/Family.lean `H_tuple` follows from the additivity of prices of rolls on products (`price_tuple`), and DT/Pi.lean defines the product (`pi`, `pi_shot`: the shot is the sum of the pulled-back shots).

Pattern search: "slopes add", "sum of the slopes", "H_tuple" and every use of rate(crate), e(rig) and products of desks. 1.2(e), 3.15(c) and 3.16(a) are the only uses. 1.4(d) already cites §1.1(f) for ent of an injective map.

## Small corrections and format notes

Applied, none disputed:
- **~1a/C02 (product of reels).** The Conventions bullet "Reels and stations" now defines the product x × y. It has port port_x × port_y, and its shot at each clock is the sum of the two shots pulled back along the projections; a finite family is formed the same way (OAI26lib DT/Pi.lean). This sentence replaces the trailing fragment "products of reels x × y and of finite families among them".
- **~1a/C03 = ~1b/C01 (one correction).** The route of 3.15(c) used to read "Ready and #I·k ≤ M". It now reads "Ready(Π, k, a₀, b₀, Θ, claim) and #I·k ≤ Θ, Θ the bound in Ready, here Θ = ε^(−100) and I = Lane by (b)". The bound is named, not counted by argument position, because the two reviews count the positions differently.
- **~1b/C02.** 2.10 needs §2.7, because "fits" is defined in 2.7(a). §2.7 is added to the Needs line of 2.10 and to its Dependencies entry, with clause (g) named there. 2.7 needs only §§1.4, 2.5 and 2.20, so there is no cycle.
- **~1b/C03.** PressureLawsAndTaggedPacketsPartII §1.3 ("The cost class", which defines the flavours; open head b8bf580) is added to the Needs line and the Dependencies entry of 0.18. The later sections reach it through 0.18.
- **~1a/N01.** "The filings of this family … by filed numbers" now reads "The other parts of this family … by family numbers", and the table column "Filed numbers" is now "Family numbers".
- **~1a/N02.** In the Check "Peeling in no step", "peel_path asks n > 0" now reads "(f) asks n > 0".
- **~1b/N01.** The Conventions bullet "Letters" gains a line for G: the frame of the chart a in Layer 2; the dial's scale constant in Layer 3; and, in 3.15(c) and the routes of 3.15(c) and (d), also the test exact(0, χ) + exact(0, φ).
- **~1a/C01 (the three family suppliers without a text) needs no edit.** ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization still have no roadmap text on main or in an open pull request (the citation resolver finds none), so their sections stay in the Dependencies paragraphs.

## Checks

- **`Suggested.lean`** is unchanged and declares nothing. `lake env lean packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean`, run from the content checkout, exits 0 with no output. Because there are no declarations, the `#check` comparison has nothing to compare and was not run.
- **Dependency check:**

      depcheck: 131 roadmaps, 620 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); SimultaneousArithmeticRealizationPartII (#8905 at 8ce18f3)
      sections: 0 finding(s) against 0d1ccd3da5fc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Supplier citations this repair adds to Needs lines.** Each was opened at the head named.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head b8bf580 ("The cost class") | yes | costs over (S, K); the flavours cold, fin(v) and arch(σ) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 ("Consequences of the flow laws") | yes | (f): ent(f) = Σ_i e_i for injective f |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 ("The four classes for the setup of a kit with an estate") | yes | (a): the flow laws hold for the setup of every kit |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes, open head 8ce18f3 ("Piles") | yes | (a): piles, with rate e(d_x)/E(r) and height ht(d_x)/Z(r) |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (f), for rate(crate) = λ·e(P) |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a), the flow laws |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes, open head 8ce18f3 ("The return trip") | yes | (c), under the activation inequality, Ready(A, k, a, b, Θ, claim), #I·k ≤ Θ, an input-typed f and a seat of the multiplier pads with a new root; its val carries D/Z, which is 1 at space(t) |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (f), for the slope of the product of the pallets' desks |
| 3.16 | SimultaneousArithmeticRealizationPartII §2.3 | yes, open head 8ce18f3 ("Lifts of shards and copies of decks") | yes | (a): lifts and common shards |
| 3.16 | SimultaneousArithmeticRealizationPartII §2.5 | yes, open head 8ce18f3 ("Piles") | yes | (a): piles |

**Adversarial pass on the changed text.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: the product x × y | charges 2 and 3 at a clock κ; the one-factor family; clocks taken independently on the factors | product charge 2 + 3 = 5 (a pull-back keeps the charge); the one-factor product is x up to the relabelling Π_{i∈1} Ω ≅ Ω; with independent clocks the shots would be indexed by pairs of clocks, which is not a reel, while 0.18(b) names that construction separately (the duet) | the definition is that of DT/Pi.lean (`pi_shot`, `pi_port`) and agrees with 0.19(e)'s route ("shots of a product are sums of pulled-back shots") | none |
| Conventions: slopes add over products of stations | fresh stations on alphabets of sizes 2 and 3; n = 1; a factor with a one-point alphabet; the crate; the rig of 1.2(e) | log 2 + log 3 = 0.693147 + 1.098612 = 1.791759 = log 6, against max = 1.098612 and product = 0.761500 for the wrong variants. n = 1 gives e(x) = e(x). A point factor has e = ent(const) = 0, so e(x × blank) = e(x), consistent with 1.2(b). For λ = 3 and e(P) = 0.5, the crate has 1.5 = λ·e(P). For D = 2, Z = 4 and spot stations with e = 1 and 3, e(rig)·D/Z = 4·0.5 = 2 = 0.5 + 1.5 = Σ e(p) | true; the derivation uses only §1.1(f), §2.3(a) and the §2.2 setup and desk API | none |
| 3.15(c) route: the recall of SimultaneousArithmeticRealizationPartII §3.7(c) | the dial's bounds s^(−1000) ≤ zmin ≤ M and M^(100000d) ≤ 1/ε (SimultaneousArithmeticRealization §2.7, board text); 3.15(b) | 3.15(b) gives #Lane·k ≤ s^(−4) ≤ ε^(−100) = Θ, which is the supplier's hypothesis. Since s^(−4) ≤ s^(−1000) ≤ M, "#I·k ≤ M" also held, so the old text was a misnamed hypothesis, not a false one | the corrected recall matches §3.7's hypotheses letter for letter, b₀ in the bound included | the recall rewritten |
| 2.10 needs §2.7 | a cycle 2.7 → 2.10? | 2.7 needs §§1.4, 2.5 and 2.20; 2.20 needs only suppliers; 1.4 needs 0.18, 1.1, 1.2 and 1.3 | no cycle (section check: 0 findings) | the Needs line and the Dependencies entry |
| 0.18 needs PressureLawsAndTaggedPacketsPartII §1.3 | "every flavour v" in 0.18(b); costs C | §1.3 at b8bf580 defines the flavours cold, fin(v) and arch(σ) and the cost class | the citation states what is used | the Needs line and the Dependencies entry |
| Conventions, Letters: G | every occurrence of G | Layer 2 introduction "with frame G", 2.5(a) proj_(G,U), 2.7(a) slab_G(j); 3.14(b) route ρ ≤ G ≤ n; 3.15(c) "G = exact(0, χ) + exact(0, φ)", "H_τ(G, out)", "shaded (τ, G, …)", "a foot G"; 3.15(d) route "live at G", "H_τ(G, out)", "0 ≤ A.e ≤ G^4" | every occurrence is covered by one of the three readings | the line added |

## Beyond the filed text

- In the Conventions: the definition of the product of reels and of finite families of reels, and the slope law e(x₁ × ⋯ × x_n) = Σ e(x_i) for stations of a kit, with its derivation. The filed routes of §§2(e), 15 and 16 cite only the library for it ("e adds over products, DT/Family.lean:58").
- In the Conventions: the Letters line for G.
- New Needs-line citations: SimultaneousArithmeticRealizationPartII §§2.3, 2.5 and 3.7; PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.3; PressureLawsAndTaggedPacketsPartII §1.3; §2.7 for 2.10.

## For the maintainer

- SimultaneousArithmeticRealizationPartII (open, head 8ce18f3) is now a Needs-line supplier of 3.13, 3.15 and 3.16. It was already listed as a supplier of this roadmap; the dependency check counts it, and it is earlier in the merge order. If a later revision of that pull request renumbers §§2.3, 2.5 or 3.7, these citations must follow.
- No name of this roadmap changed. Nothing is added to another roadmap: `additions.json` is unchanged, and the two plan entries remain sections of this roadmap (0.18–0.19, 2.20).
- Ownership against the open pull requests was checked for the objects this repair touches (the product of reels and the slope law). PressureLawsAndTaggedPacketsPartIV §2.2 uses the product, and its §1.1(f) states the ent law from which the slope law follows. The README cites both and restates neither.
- Neither review contains suspicious text.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Opening paragraphs "Notation" and "Reel vocabulary" | Conventions, "Reels and stations", "Letters" and "The suppliers' numbering" | reworded: the product of reels defined and the slope law of products stated with its suppliers (~1a/C02, ~1a/F02); "family numbers" for "filed numbers" (~1a/N01); the Letters line for G (~1b/N01) |
| §2 (screens, blanks, echoes and mirrors), route of (e) | 1.2, route (e) | same statement; the route's "slopes add over products" now cites the Conventions and PressureLawsAndTaggedPacketsPartIV §§1.1(f) and 2.3(a) (~1a/F02) |
| §10 (short integer representatives) | 2.10, Needs and Dependencies; the Check "Peeling in no step" | same statement; §2.7 added (~1b/C02); "(f)" for "peel_path" in the Check (~1a/N02) |
| §13 (starters and slacks) | 3.13, Needs | same; SimultaneousArithmeticRealizationPartII §2.5 added (~1a/F01, ~1b/F01) |
| §15 (flights), route of (c) | 3.15, route (c), Needs, Status | corrected: RT-SimultaneousArithmeticRealizationPartIII~1a/C03 (= ~1b/C01). Filed: "Ready and #I·k ≤ M". New: "Ready(Π, k, a₀, b₀, Θ, claim) and #I·k ≤ Θ, Θ the bound in Ready, here Θ = ε^(−100) and I = Lane by (b)". The filed "e adds over products, DT/Family.lean:58" now cites the Conventions and PressureLawsAndTaggedPacketsPartIV §§1.1(f) and 2.3(a). Statements (b)–(d) unchanged |
| §16 (pools and the initial stock), route of (a) | 3.16, route (a), Needs, Status | same statements; the slope law cites the Conventions and PressureLawsAndTaggedPacketsPartIV §§1.1(f) and 2.3(a), and the height bound keeps PressureLawsAndTaggedPacketsPartIV §2.2 (~1a/F02); SimultaneousArithmeticRealizationPartII §§2.3 and 2.5 added to Needs (~1a/F01, ~1b/F01) |

No other filed section is touched. 0.18 is the planned addition "a calculus of reels" (the reel vocabulary made precise); its Needs line gains PressureLawsAndTaggedPacketsPartII §1.3 (~1b/C03), and its statement is unchanged.
