# Repair report: FIX-RT-SimultaneousArithmeticRealizationPartV~2

Reviews settled: RT-SimultaneousArithmeticRealizationPartV~2a (C01, N01) and RT-SimultaneousArithmeticRealizationPartV~2b (C01, C02, N01). Both reviews accept the roadmap and raise no finding (no R or F item). All five small corrections and format notes are right and are applied; two of them in a more exact form than the review suggested, as explained below.

Changed: `packages/SimultaneousArithmeticRealizationPartV/README.md` (10 lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged. No section id, layer id or Lean name changed. No statement, hypothesis or status changed.

## RT-SimultaneousArithmeticRealizationPartV~2a/C01 (small correction) — applied

The correction is right. I checked the statuses at the supplier heads:
- SimultaneousArithmeticRealizationPartIV §4.13 has "(c), (d) T2".
- PressureLawsAndTaggedPacketsPartIV §2.3 has "(a)–(d) T2".
- SimultaneousFeasibilityOfPricesPartIV §5.20 is "T1".
- SimultaneousFeasibilityOfPricesPartII §5.17 has "(a)–(e) T1".

So 1.4, 4.19 and 3.14(b) are plain T1 on T2 routes, and 5.24(d) is "T1 given the cited" on T1 routes. The half-sentence of the Conventions did not describe these statuses.

Old: "T1 given cited" when a cited section on the route has a weaker status.

New: T1 holds "whatever the status of the cited sections", and three of the added clauses, 3.14(g), 5.24(d) and 5.24(e), also name in their status the cited sections their route rests on.

I named the three clauses rather than "the added clauses", which the review suggested, because 4.18(b), 4.19(d) and 4.20(b) are added clauses with plain T1. No status changed. The filed definition of T1 ("complete from earlier sections, the cited sections and Mathlib") is kept.

## RT-SimultaneousArithmeticRealizationPartV~2a/N01 (format note) — applied differently

The note is right: "with these sections of the suppliers" included sections the clauses do not use. The wording the review suggested ("the sections of SimultaneousArithmeticRealizationPartII and PartIV named above") would leave out two sections that 4.19(b) does use:
- SimultaneousFeasibilityOfPricesPartIII §2.5, which defines Pay and spent;
- SimultaneousFeasibilityOfPrices §1.6, which defines coupons.

So I replaced each remark with an exact positive list, every section written with its roadmap's full name:
- **4.18(b)** needs only 1.1, 3.13 and 4.17, with SimultaneousArithmeticRealizationPartII §3.6, SimultaneousArithmeticRealizationPartII §6.21 and SimultaneousArithmeticRealizationPartIV §4.13.
- **4.19(b)** needs only 3.13 and 4.17, with SimultaneousFeasibilityOfPricesPartIII §2.5, SimultaneousArithmeticRealizationPartIV §§2.3, 2.7 and 4.13, SimultaneousArithmeticRealizationPartII §3.6 and SimultaneousFeasibilityOfPrices §1.6.
- **4.19(d)** needs those, plus SimultaneousArithmeticRealizationPartIV §3.10 (the ledger) and PressureLawsAndTaggedPackets §2.1 (WAPI).

Every section named was already in the layer's list, so no supplier edge is added. Pattern: the other two "needs only" clauses, those of 3.14(g) and 5.24(d), already name their sections exactly.

## RT-SimultaneousArithmeticRealizationPartV~2b/C01 (small correction) — applied

The correction is right. In the parent's filed text, §1(e) (cited here as §1.1(e)) gives a stock that fits at most M colours, labels and slots. Neither the supplier contracts nor the scope list named it. Changes:
- **Supplier contracts.** The first bullet of "From TauCetiRoadmap.SimultaneousArithmeticRealization" now opens with §1.1, clause (e), and names its users ((D4), 2.8, 2.11).
- **Scope list.** It now reads "§§1.1, 1.2, 1.6, 2.7–2.11 and 3.12–3.15" and adds "stocks with their bound on slots and labels".
- **Dependencies.** SimultaneousArithmeticRealization §1.1 is added to the entries of 2.8 and 2.11.

Pattern: each route that uses a (D4) or (D5) count now lists the parent section that fact cites.
- **2.9.** The route of 2.9(c) uses #D ≤ 1/s, which is the parent's §2.8 (stage). That route now labels the fact "(D4)", and the 2.9 entry gains SimultaneousArithmeticRealization §2.8.
- **2.8.** The route of 2.8 uses E(r′) = n·#(row labels)·W, which is the parent's §2.9 by (D5). The 2.8 entry gains SimultaneousArithmeticRealization §2.9.
- **Contracts.** The §§2.7–2.11 bullet now names "the lane set D and #D ≤ 1/s" and lists 2.9 among its users.

## RT-SimultaneousArithmeticRealizationPartV~2b/C02 (small correction) — applied

The correction is right. The Check computed at n = 1, but by (D2) n ≥ N ≥ 10^6 at every dial. It also used #(stock slots) = 1/ε, which no dial reaches either: the slots number at most M, and M^10000 ≤ 1/ε.

Old: "With #(stock slots) = 1/ε, n = 1 and W = ε^101 the bound is … 2·ε^9898".

New: "At every dial #(stock slots) ≤ 1/ε (D4), n ≥ 1 and W ≥ ε^101 (D5), so the bound … is at most … 2·ε^9898".

The wrong-variant half is recomputed in the same form. With a fee at ε^100, the chain gives only 2·ε^(−2)/n ≥ 2·ε^(−2)/H ≥ 2, so it no longer closes. The Layer 2 Examples now say "the page count bound".

## RT-SimultaneousArithmeticRealizationPartV~2b/N01 (format note) — applied

"seats, batches and rosters those of its §§5.12–5.13" now reads "those of ActivationOfProjectedProducts §§5.12–5.13". "bills, invoices and pads those of its §2.7" now reads "those of SimultaneousArithmeticRealizationPartIV §2.7". A search of the README for "its §" finds no other shorthand.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Status convention | 1.4, 4.19, 3.14(b): T1 on SimultaneousArithmeticRealizationPartIV §4.13(c), (d) (T2) and on 3.14(g); 5.24(d) on SimultaneousFeasibilityOfPricesPartIV §5.20 (T1) and SimultaneousFeasibilityOfPricesPartII §5.17(e) (T1); 4.18(b), 4.19(d), 4.20(b) | "whatever the status" holds for all three plain-T1 cases; 3.14(g) names one section; 5.24(d), (e) say "the cited"; the other three added clauses carry no "given", and the sentence says "three of" them | true of all 24 status lines | rewritten |
| 4.18(b) Dependencies | the plain-key branch and the table-mark branch of the route | plain keys use 1.1 (hinge, steadiness), SimultaneousArithmeticRealizationPartII §3.6(c), SimultaneousArithmeticRealizationPartIV §4.13(a) (notes) and 4.17 (issues); table marks use SimultaneousArithmeticRealizationPartII §6.21(d) and 3.13(b) (rate vol S); no WAPI, PrismAPI or 3.14 | exact | listed |
| 4.19(b), (d) Dependencies | each step of the routes of (b) and (d) | (b): (a) = SimultaneousArithmeticRealizationPartIV §4.13(c); Pay and spent from SimultaneousFeasibilityOfPricesPartIII §2.5; ask, toll and score from SimultaneousArithmeticRealizationPartIV §2.3; the invoice from its §2.7(c); screens from its §4.13(e); SimultaneousArithmeticRealizationPartII §3.6(c); coupons from SimultaneousFeasibilityOfPrices §1.6; the supplier from 3.13; the trip from 4.17. (d) adds the ledger of SimultaneousArithmeticRealizationPartIV §3.10(d) under WAPI (PressureLawsAndTaggedPackets §2.1) and 3.13(a). No PrismAPI | exact | listed |
| (D4) and its users | M = 10^6 with 1/s = M^(1/1000); the parent dial M^10000 ≤ 1/ε | #slots ≤ M ≤ ε^(−1/10000) ≤ 1/ε; #labels·#slots ≤ M² ≤ 1/ε; 2·#D ≤ 2/s ≤ 2M^(1/1000) ≤ M² ≤ 1/ε | each count needs parent §1.1(e) (slots and labels) or §2.8 (#D) | Dependencies of 2.8, 2.9, 2.11 |
| 2.8 Check, the bound | ε = 10^(−6) (the largest ε any dial allows); ε = H^(−10^10) at H = 10^6 | 2·(1/ε)·ε^10000/ε^101 = 2·ε^9898. 2·ε^9898 ≤ ε^16 iff 2·ε^9882 ≤ 1: 2·10^(−59292) ≤ 1 | holds at every dial | quantified over dials |
| 2.8 Check, wrong fee | fee ε^100·D/Z; n = H, the largest n allowed | 2·(1/ε)·ε^100/(n·ε^101) = 2·ε^(−2)/n ≥ 2·ε^(−2)/H; H ≤ ε^(−10^(−10)) ≤ ε^(−1) by (D3), so ≥ 2/ε ≥ 2 > ε^16 | wrong variant excluded | recomputed |
| 2.9(c) label | #D = 1/s at s = 10^(−6) | 2·10^6 ≤ 1/ε, since ε ≤ s^(10^6) = 10^(−6·10^6) | holds | "(D4)" added |
| Notation shorthands | the two ids | ActivationOfProjectedProducts §§5.12–5.13 (seats, batches, rosters); SimultaneousArithmeticRealizationPartIV §2.7 (bills, invoices, pads), as the supplier contracts list them | right owners | names written |

`Suggested.lean` declares nothing and did not change, so there was no signature to put under `#check`.

## Checks

**Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartV/Suggested.lean`, run from the content checkout, exited 0 with no output.

**Dependency check:**

```
depcheck: 143 roadmaps, 721 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against 6d08d6605978 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## For the maintainer

- No name or id that other roadmaps cite changed.
- **The parent roadmap.** The added citations of the parent SimultaneousArithmeticRealization (§1.1 in the 2.8 and 2.11 entries, §2.9 in 2.8, §2.8 in 2.9) can be checked only against its filed text. It still has no README on main, in an open pull request or on the board. Both reviews put this to the human reviewers and do not raise it as a finding.
- **Ownership against open pull requests.** Unchanged: the repair adds no construction.

## Beyond the filed text

All of these are bookkeeping and Checks. None states a new result:
- the clause "whatever the status of the cited sections", and the naming of 3.14(g), 5.24(d) and 5.24(e), in the status convention;
- the exact supplier lists of 4.18(b), 4.19(b) and 4.19(d) in the Layer 4 Dependencies;
- the parent's §1.1(e) in the supplier contracts and the scope list, and its §§1.1, 2.8 and 2.9 in the Layer 2 Dependencies;
- the rewritten Check of 2.8 (the filed §8 has no Check);
- the label "(D4)" in the route of 2.9(c).

## Filed text

| filed section | where | status |
| --- | --- | --- |
| "What the statuses mean" (before §1) | Conventions, Sources and status | reworded: the filed definition of T1 is kept. The added half-sentence on "T1 given" now describes the three clauses that carry it |
| §9 (route of (c)) | 2.9(c) | same statement; the route's count 2·#D ≤ 2/s ≤ 1/ε now carries its Conventions label (D4) |
