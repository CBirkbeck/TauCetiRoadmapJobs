# Review of SimultaneousArithmeticRealizationPartV (pull request #9168 at 09c1f2f)
**Verdict:** accepted

**Summary.** Accepted: this head has no finding. The folder is unchanged since the last review; the description is new, and it settles the earlier finding by the second of the two changes that review offered: it now says that the roadmap rests on SimultaneousArithmeticRealization, which has no text in the repository, and that the pull request waits for it. I reread the whole roadmap: the fifteen sampled sections agree with the formal library at commit 25d68c0, the manuscript locators are on the pages cited, and every scale inequality and Check I recomputed holds. There are no small corrections and no format notes. One point is left to a human: the pull request must not merge before a roadmap SimultaneousArithmeticRealization exists.

## Earlier findings

- R01 — repaired, by the alternative the earlier review gave ("mark the pull request as waiting for the parent in its description and keep it in draft"). The description now reads: "The roadmap also needs SimultaneousArithmeticRealization, the first part of its family, which is not on main, has no open pull request and is not in the merge order", and "This pull request therefore waits for SimultaneousArithmeticRealization and cannot merge before that roadmap does; once a pull request adds it, these citations belong on the Needs lines of the sections that use them." The pull request is a draft. The 27 citations themselves stay where no check reads them, and what they cite cannot be opened (see Not verifiable and the note to the human reviewers).
- C01 — repaired: the sentence "everything else named in the README is a consumer" is gone; the description names the parent as a prerequisite and says that neither check reads its 27 citations.
- C02 — repaired: "`Suggested.lean` declares nothing: none of the four headline theorems … is statable at the pins", and "the targeted Lake build succeeds with no warning".
- C03 — repaired: the sentence on the programme now ends with the three results (zeros on Re s = 1, rank equals order of vanishing, finiteness of Tate–Shafarevich groups), each with its roadmap.

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 hinges, steadiness | e(p) = vol(a); null pile | H(z_h) ≤ vol(a) = e, gain 0; null: 0 ≤ gain ≤ s^8·vol(a) | holds | none |
| 1.2 bending | x = 0; ψ = 0; (b) from (a) | H(z∘ψ) ≤ H(z∘ψ) + s^8·vol c; 0 ≤ s^8·vol c; (z, w − Tu) + T(x, u) = (z + Tx, w); library bend, bend_pair same | holds | none |
| 1.3 centre | depths (0, 1, arm), (−1, −1, −1); row 1 | 2q/v ≥ 2 − 2s^10 ≥ 1; −1 ≤ −1; rise(i−1)·q + arm·q ≤ 1 + 4 = 5; (g): −2e − fuel + fuel − credit | holds | none |
| 1.4 loot | full pile | 2·vol(a) ≤ e(q) ≤ vol(a × a) = 2·vol(a); library Loot has the same four clauses, collect | holds | none |
| 1.5(d) | sign in the second term | 1.2(b) gives (y_h, fog_W′ − σT fog_W); (c) at −σ: ≤ ask + #I·δ; library test_low same | holds | none |
| 1.6(b) squeeze | merit = score − dust^8·ramp | merit(stretch x) ≥ merit(p) − 2L·dust^48 + dust^8·g/2 and ≤ merit(p) + dust^64; so dust^8·g ≤ 2dust^64 + 4L·dust^48 ≤ dust^16 | holds; library squeeze same | none |
| 1.6(c) | #I = vol dst = H² | H^(−62) + H^(−79998) ≤ H^(−48); library winner_steady has the same four hypotheses | holds | none |
| 1.7(c) flatness | (X, Y, Z) = (T x_u, −T x_w, −x_z) | H(X − Y) ≤ (e + dust^8) + (e + dust^8) − e; 2dust^8 ≤ dust^4; 2/N ≤ G^(−100) | holds | none |
| 2.8 publishing | #slots = 1/ε, n = 1, W = ε^101, λ = 2 | 2·ε^(−1)·ε^10000·ε^(−101) = 2ε^9898 ≤ ε^16; library publish, page_fee same | holds | none |
| 2.9 ink | ℤ/4; w = N^10, width = n·G | representatives 0, 1, 2, −1; N^10 + n·G ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε; library Ink.draft fee 0, Ink.dye side e^(w + N/2) | holds | none |
| 2.10 seals, posters | b = 1, i = 2N − 1; b = N^10 | room ≤ (1/4 + 2/N + N^(−10))·N^10 < (3/4)·N^10; (5/4)·N^10 > face; 2log(1/ε) + N/2 ≤ N^10/4; 4N·s ≤ 1 | holds | none |
| 2.12 steady entries | b′ = b; b′ = b + ε^16 | 1 + e^(−(N^8 − N^6)) > 1; ≤ e^(ε^16) since N^8 − N^6 ≥ 16·log(1/ε); 4ε^6 + 2ε^14 ≤ 5ε^6; trim step s^6 ≥ 2ε | holds | none |
| 3.13 cast | twin against all; no demands | rates vol S = vol Pair/2 against vol Pair; cost ≤ G^4 + 1/N ≤ M_I^4; \|award\| ≤ M_I³; library supplier, quality, meets | holds | none |
| 3.14(a), (g) | vol = M_I | s^8·M_I ≤ H^(−79999) ≤ dust; estate ⇒ traffic (PressureLawsAndTaggedPacketsPartIV §2.3(a)) ⇔ Rolling (SimultaneousArithmeticRealizationPartIV §4.13(g)) | holds | none |
| 3.16 winner bounds | M_I = 2 | 1 + M_I = 3 ≤ 32; score ≤ merit + dust^64 ≤ −ht + L·e − 2L·toll + dust; library role_small, fog_small, direct | holds | none |
| 4.19 paying | empty list; (d) | Pay(·, ·, Π∅, 0) iff spent ≥ 0; ledger hypotheses WAPI, Rolling, Social, #Λ ≤ H = those of (d); library pay, pay_lot | holds | none |
| 4.20 readiness | clause (13) at \|d\| = 1; clause (14) | leak ≤ H^(1 − 10^10 − 200000) ≤ H^(−1); issue_fee at (0, −1) gives fee leak; library ready fills sixteen fields | holds | none |
| 5.21 plain prices | one-slot context | read adds u·rate(k), the physical price has u·rate(k); library start_price, price_readout | holds | none |
| 5.22 chorus | start{y}, G = 0 | p(y@(−1)) = −e(y); e(y) ≤ H(horn) + H·leak with equality up to the margin; library chorus | holds | none |
| 5.23 voices | error budget | s² + 6s^5 ≤ s·(10^(−6) + 6·10^(−24)); ε^16 ≤ s²; library echo (6·s^5), quiet (err = s), voice | holds | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | identity; convexHull ∅ = ∅, no contract; library relax uses convexHull_mono | holds | none |
| 5.24(b), (c), (e) | no house; chain | vacuous; library audience: play → meets → ready.bank → relax(inventory b); fullAudience = audience inventory, arguments WAPI, PrismAPI only | holds; parent's notions not openable | none |
| 5.24(d) | quantifiers | SimultaneousFeasibilityOfPricesPartIV §5.20: ∀ E, P, D ready ∃ bank, no instance; SimultaneousFeasibilityOfPricesPartII §5.17(e): ∀ P, E, bank ⇒ contract | composition closes | none |
| (D1)–(D4) | L = 10^6; M = 10^6 | L ≤ G ≤ M_I ≤ H; 2G^100 ≤ G^10000 ≤ N; 2M·M^0.001 ≤ M²; s^5 ≤ H^(−50000) ≤ dust | hold | none |

- Downstream use: the realization theorem 5.24(c), (e) (the filed headline and the hypothesis Audience of the consumers), 8 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7 (both hold: its §§3.8 and 4.9(d)); script, theater → SimultaneousArithmeticRealization §§2.8, 3.12(d), no text; house → SimultaneousArithmeticRealization §3.15(d), no text; booking, Quality, Meets → SimultaneousArithmeticRealization §§3.13, 3.15(c), no text; Direct, Voice → SimultaneousArithmeticRealization §§3.13(e), 3.15(b), no text; contract → SimultaneousFeasibilityOfPrices §1.7(h); proof → 3.13–3.15, 4.20, 5.21–5.23, SimultaneousFeasibilityOfPricesPartIV §5.20, SimultaneousFeasibilityOfPricesPartII §5.17(e). The four clauses with no text are the declared wait of the description.
- Downstream use: 5.24(d), 6 clauses: environment → ActivationOfProjectedProducts §1.1; palette → SimultaneousFeasibilityOfPrices §1.6; expedition → SimultaneousFeasibilityOfPricesPartIII §2.5; ready → its §2.6; extra laws → its §2.7; contract → SimultaneousFeasibilityOfPrices §1.7(h).
- Source locators: 17 library files of openai/math at 25d68c0 read (Hinge/Turn, Loot, Toll, Winner; Tag/Print, Ink, Seal, Pass; Cash/Company, Direct; Trip/Cash, Ready, Direct, Steady; Encore/Soloist, End; Curtain, Audience); every sampled statement has the hypotheses and constants of the declaration named. Manuscript: OAI26TSF Definition 5.24 (p. 80), Theorem 9.6 (p. 228), Lemma 9.7 with loss 2LC + δ_9 (p. 231), Theorem 9.9 (p. 238), Theorem 9.27 (p. 260), Definitions 9.29, 9.30, the linear-image passage with v·n^(−0.8) and Section 9.5 (p. 262), the repetition-count passage with |S| ≤ M^5 (pp. 270–271); OAI26BSD Proposition 3.43 (p. 63), whose proof cites Theorem 9.27.
- Library declarations at the pin: `Mathlib/Data/Real/Basic.lean` and the import of the Lean file resolve; `convexHull_mono`, `ZMod.valMinAbs`, `Finset.expect` are Mathlib names as cited. The Lean file declares nothing, so there is no signature comparison and no padding probe; its docstring names all four headlines with their missing carriers.
- Cross-roadmap citations: 160 Needs citations of 58 sections of 13 suppliers, each found at the open head of its roadmap (table below); clauses read for 16 of the 58 sections, which carry 55 of the citations. The 27 citations of SimultaneousArithmeticRealization in the Dependencies paragraphs cannot be opened.
- Automatic checks rerun: dependency check "depcheck: 151 roadmaps, 783 edges, 0 problem(s)", no UPWARD, CYCLE or moved line; section check "0 finding(s)", reading the thirteen suppliers at their open heads; `lake env lean` on `Suggested.lean` exits 0 with no message; nothing changes outside the folder; `metadata.toml` has `core = true` (number theory).
- Overlap check: read SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartIV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV; nothing shared. Each names this part as the owner of absorption, tags, plays and the realization theorem; no second copy on main; no open pull request changes this roadmap or drops an id it cites.
- Filed text: 31 sections compared (six preamble paragraphs and §§1–25 of board issue 41551); departures: none. §§6, 7, 14, 15, 18, 19, 20, 24 and 25 read side by side: statements, statuses and constants as filed. In 3.14 the estate's traffic is cited where it is stated (PressureLawsAndTaggedPacketsPartIV §2.3(a)); the filed route named the part II section on joint packets, which assumes traffic and does not prove it. 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) stand beside the filed statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | read: (b) null pile e = ht = 0; (d) rolls = traffic and e ≤ vol |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | heading read at the open head; its subject is the one used |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | heading read at the open head; its subject is the one used |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequality at a clean start” | yes | read: (d) data processing, (e) triangle, for covering signals at a clean start |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | heading read at the open head; its subject is the one used |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | read: (a) go(x) listens at s^8·vol a; (d) H(graph) ≤ H + s^5, absorption ≤ vol S + dust |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes: “Grids, shapes, contexts, clocks, tables and catalogs” | yes | heading read at the open head; its subject is the one used |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes: “Limits, test values, valid tests and feet” | yes | heading read at the open head; its subject is the one used |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes: “The order calculus” | yes | heading read at the open head; its subject is the one used |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes: “Start traces, enlarging and independent parts” | yes | heading read at the open head; its subject is the one used |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes: “Savings and steps” | yes | heading read at the open head; its subject is the one used |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | heading read at the open head; its subject is the one used |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | read: (b) dbl(r), repeat, stretch; (c) vol Pair = 2·vol S ≤ G³ |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | heading read at the open head; its subject is the one used |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | yes: “Thawing” | yes | heading read at the open head; its subject is the one used |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | heading read at the open head; its subject is the one used |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | heading read at the open head; its subject is the one used |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequality at a clean start” | yes | read: (d) data processing, (e) triangle, for covering signals at a clean start |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | heading read at the open head; its subject is the one used |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | heading read at the open head; its subject is the one used |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | heading read at the open head; its subject is the one used |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | heading read at the open head; its subject is the one used |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | read: (a) go(x) listens at s^8·vol a; (d) H(graph) ≤ H + s^5, absorption ≤ vol S + dust |
| 1.5 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | read: (b) dbl(r), repeat, stretch; (c) vol Pair = 2·vol S ≤ G³ |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | heading read at the open head; its subject is the one used |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | heading read at the open head; its subject is the one used |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | yes: “Lifts of shards and copies of decks” | yes | heading read at the open head; its subject is the one used |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | read: (b) null pile e = ht = 0; (d) rolls = traffic and e ≤ vol |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | heading read at the open head; its subject is the one used |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes: “Rank, entropy, data processing and the Ruzsa inequality” | yes | heading read at the open head; its subject is the one used |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | heading read at the open head; its subject is the one used |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | yes: “Full-rate sources; the translator keeps entropy” | yes | read: (b) translator keeps entropy under the activation inequality, vol a ≤ H² |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequality at a clean start” | yes | read: (d) data processing, (e) triangle, for covering signals at a clean start |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | yes: “Parts of receipts, compatible pairs, halving and splitting” | yes | heading read at the open head; its subject is the one used |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | heading read at the open head; its subject is the one used |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | heading read at the open head; its subject is the one used |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | heading read at the open head; its subject is the one used |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | heading read at the open head; its subject is the one used |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | heading read at the open head; its subject is the one used |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | read: (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the side inequality |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | read: (b) null pile e = ht = 0; (d) rolls = traffic and e ≤ vol |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | heading read at the open head; its subject is the one used |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | heading read at the open head; its subject is the one used |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | heading read at the open head; its subject is the one used |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: “Tags through a projected product” | yes | heading read at the open head; its subject is the one used |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | heading read at the open head; its subject is the one used |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | yes: “The dye theorem” | yes | heading read at the open head; its subject is the one used |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | heading read at the open head; its subject is the one used |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | yes: “From typed inputs to fresh pads and projected outputs” | yes | heading read at the open head; its subject is the one used |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | heading read at the open head; its subject is the one used |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | heading read at the open head; its subject is the one used |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | heading read at the open head; its subject is the one used |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | read: (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the side inequality |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | read: (c) top gives loss ≤ 1/N, b + ε^16 ≤ 1; (e) protection, e(x_q) ≤ e(x_p) + ε^8 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | read: (c) depth shift at fee |d − e|·leak for a signed cell table; leak ≤ s^5 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | yes: “Sums, lanes, slots and missing paths” | yes | heading read at the open head; its subject is the one used |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | read: (a) go(x) listens at s^8·vol a; (d) H(graph) ≤ H + s^5, absorption ≤ vol S + dust |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | yes: “Reports and quiet responses” | yes | heading read at the open head; its subject is the one used |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: “Tags through a projected product” | yes | heading read at the open head; its subject is the one used |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | heading read at the open head; its subject is the one used |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | heading read at the open head; its subject is the one used |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | read: (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the side inequality |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | read: (b) dbl(r), repeat, stretch; (c) vol Pair = 2·vol S ≤ G³ |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | read: (c) top gives loss ≤ 1/N, b + ε^16 ≤ 1; (e) protection, e(x_q) ≤ e(x_p) + ε^8 |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | read: (b) null pile e = ht = 0; (d) rolls = traffic and e ≤ vol |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | heading read at the open head; its subject is the one used |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | read: (b) dbl(r), repeat, stretch; (c) vol Pair = 2·vol S ≤ G³ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | heading read at the open head; its subject is the one used |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | read: (c) top gives loss ≤ 1/N, b + ε^16 ≤ 1; (e) protection, e(x_q) ≤ e(x_p) + ε^8 |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | read: (d) ledger under WAPI, Rolling, Social, #Λ ≤ H; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | read: (a) scope M_I; (c), (d) mask supply and play under WAPI and Rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | read: (b) null pile e = ht = 0; (d) rolls = traffic and e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | read: (d) ledger under WAPI, Rolling, Social, #Λ ≤ H; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | read: (a) scope M_I; (c), (d) mask supply and play under WAPI and Rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | read: (b) null pile e = ht = 0; (d) rolls = traffic and e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | heading read at the open head; its subject is the one used |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | read: (a) go(x) listens at s^8·vol a; (d) H(graph) ≤ H + s^5, absorption ≤ vol S + dust |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | heading read at the open head; its subject is the one used |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes: “The four classes for the setup of a kit with an estate” | yes | read: (a) under WAPI every kit with an estate has traffic |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | read: (a) scope M_I; (c), (d) mask supply and play under WAPI and Rolling |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | yes: “Pools and the initial stock” | yes | heading read at the open head; its subject is the one used |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | heading read at the open head; its subject is the one used |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | yes: “Rolls, coupons and palettes” | yes | heading read at the open head; its subject is the one used |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | heading read at the open head; its subject is the one used |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: “Expeditions” | yes | heading read at the open head; its subject is the one used |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | yes: “Wire coefficients and tuned signals” | yes | heading read at the open head; its subject is the one used |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | yes: “The translation machine” | yes | heading read at the open head; its subject is the one used |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | read: (c) depth shift at fee |d − e|·leak for a signed cell table; leak ≤ s^5 |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 4.17 | ActivationOfProjectedProducts §3.8 | yes: “The order calculus” | yes | heading read at the open head; its subject is the one used |
| 4.17 | ActivationOfProjectedProducts §5.12 | yes: “Permutations of roots; codes, seats and batches” | yes | heading read at the open head; its subject is the one used |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | read: (a) go(x) listens at s^8·vol a; (d) H(graph) ≤ H + s^5, absorption ≤ vol S + dust |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: “Expeditions” | yes | heading read at the open head; its subject is the one used |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | heading read at the open head; its subject is the one used |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | heading read at the open head; its subject is the one used |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | read: (d) ledger under WAPI, Rolling, Social, #Λ ≤ H; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | yes: “Rolls, coupons and palettes” | yes | heading read at the open head; its subject is the one used |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: “Readiness: the sixteen hypotheses” | yes | heading read at the open head; its subject is the one used |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | yes: “The translation machine” | yes | heading read at the open head; its subject is the one used |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | read: (c) depth shift at fee |d − e|·leak for a signed cell table; leak ≤ s^5 |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | read: (a) notes, (b) fountain and twin, (c) matching with its fee, (e) screens and ask_θ, (g) Rolling iff traffic |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | heading read at the open head; its subject is the one used |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | heading read at the open head; its subject is the one used |
| 5.21 | ActivationOfProjectedProducts §4.9 | yes: “Start traces, enlarging and independent parts” | yes | heading read at the open head; its subject is the one used |
| 5.21 | ActivationOfProjectedProducts §5.13 | yes: “Rosters and their prices” | yes | heading read at the open head; its subject is the one used |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | heading read at the open head; its subject is the one used |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | heading read at the open head; its subject is the one used |
| 5.22 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | heading read at the open head; its subject is the one used |
| 5.22 | ActivationOfProjectedProducts §5.13 | yes: “Rosters and their prices” | yes | heading read at the open head; its subject is the one used |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | yes: “The festival” | yes | heading read at the open head; its subject is the one used |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | read: (a) go(x) listens at s^8·vol a; (d) H(graph) ≤ H + s^5, absorption ≤ vol S + dust |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | yes: “Reports and quiet responses” | yes | heading read at the open head; its subject is the one used |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | heading read at the open head; its subject is the one used |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | heading read at the open head; its subject is the one used |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | yes: “Production, execution, the wallet laws and wallet banks” | yes | heading read at the open head; its subject is the one used |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | yes: “The inventory theorem and simultaneous feasibility” | yes | heading read at the open head; its subject is the one used |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | yes: “Redemption, the contradiction and the inventory theorem” | yes | read: (e) every wallet bank for (P, E) gives the contract of (P, E) |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: “Readiness: the sixteen hypotheses” | yes | heading read at the open head; its subject is the one used |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | heading read at the open head; its subject is the one used |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | yes: “The wallet bank of a ready expedition” | yes | read: a wallet bank for the extra laws of every ready expedition; closed term, no instance |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | heading read at the open head; its subject is the one used |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | heading read at the open head; its subject is the one used |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes: “The prism statement holds” | yes | read: PrismAPI holds |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes: “Branch kernels, the tag rule and WAPI” | yes | read: (d) WAPI holds |

Source independence: 12 passages compared with 3 sources (the two manuscripts and the library's docstrings in the 17 files read): the statement of 5.24(c) and comparison items 2, 4, 8 and 9 beside OAI26TSF lines 12961–12979, 11498–11510, 13066–13071 and 13491–13513; the docstring of `Suggested.lean`; 1.4, 1.6(b), 2.10, 4.20 beside the library; longest shared run six words ("satisfy the hypotheses of Theorem 9.9"); largest share OAI26lib, by my count 33 file locators in the layers against 16 page locators of the manuscripts; contents compared with OAI26lib and OAI26TSF: the layer order is forced by the Needs lines (3.14 needs 1.6, 1.7, 2.12; 4.18–4.20 need 3.13, 3.14; 5.24 needs 4.20 and 5.21–5.23), and the tiers of OAI26TSF Section 9.5 are not followed: independent.

Research link: 5.24(c) is the formal-library form of Theorem 9.27 of OAI26TSF (OpenAI, 2026), a step of its proof that Tate–Shafarevich groups are finite; OAI26BSD (OpenAI, 2026) cites it in the proof of Proposition 3.43. Both are unrefereed. Rests on the README's Summary and Comparison and on the sources, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: the headlines and notions are carried by openai/math at 25d68c0 (Gate/Curtain.lean audience, Gate/Audience.lean fullAudience, Hinge, Tag, Trip). Field: mathematics (number theory). Author match with CBirkbeck: none.

## Not verifiable

- The 27 citations of SimultaneousArithmeticRealization (§§1.1, 1.2, 1.6, 2.8–2.11, 3.12–3.15 in the Dependencies paragraphs of Layers 2–5) and every sentence on what those sections state (the dial inequalities (D2)–(D5), scripts, houses, casts, Quality, Meets, Direct, Voice, Audience): the roadmap has no text on main, at an open head or in the merge order. I compared these notions only with their use in the library files read.

## Source issues

- none

## For the human reviewers

- The description declares that the pull request waits for SimultaneousArithmeticRealization, which has no text anywhere in the repository; no check enforces the wait, since the 27 citations sit in Dependencies paragraphs. Do not merge before that roadmap exists and the citations are on the Needs lines.
