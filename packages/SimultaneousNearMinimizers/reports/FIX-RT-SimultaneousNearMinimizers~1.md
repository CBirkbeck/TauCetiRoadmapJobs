# FIX-RT-SimultaneousNearMinimizers~1

Repair of red-team round 1 (passes a and b). Both passes raise the same finding against the second Check of 4.20; it is settled once below. Each small correction and format note has a section of its own.

## RT-SimultaneousNearMinimizers~1a/F01, RT-SimultaneousNearMinimizers~1b/F01 (P2) — applied

Verified: responses are still taken over origin, and {f} (f = ρ + 5 at w₀, 0 elsewhere) is neither answered nor broken (table below). Check 2 of 4.20: "Without the clause origin ⊆ stage(j)" → "With the empty ledger in place of origin, both in that clause and as the ledger of the responses". The witness becomes the negative control.

## RT-SimultaneousNearMinimizers~1a/C01 (small correction) — applied differently

HyperfiniteLengthCategories and its Parts II and V stay bare: they are board designs only, and a signed id makes the section check report the name as unresolved. GlobalAndLocalRegisters now has an open pull request (head 53ac7d2, whose §1.1(a)–(b) is as used). Its two citations from 4.18 now read `GlobalAndLocalRegisters §1.1`, and the section check reads them at that head.

## RT-SimultaneousNearMinimizers~1a/C02, RT-SimultaneousNearMinimizers~1b/C01, RT-SimultaneousNearMinimizers~1b/C02 (small correction) — not actionable in this package: §1.5 of ConvexAnalysisAndDuality exists only at open heads, and the section check refuses it on a Needs line until one of them merges

Probe: with `ConvexAnalysisAndDuality §1.5` on the Needs line of 2.11, the check gives `UNRESOLVED: …README.md:329: ConvexAnalysisAndDuality §1.5: not in the README` (1 blocking finding). With the layer form it gives 0. ConvexAnalysisAndDuality on main ends at §1.4, so the Needs line and the Dependencies paragraph keep the layer form.

## RT-SimultaneousNearMinimizers~1a/C03 (small correction) — applied

Check of 1.4: the title "B < 1 cannot be weakened to B ≤ 1" → "The route of (c) needs B < 1". Its sentence (at B = 1 the chain reads R ≤ bill(y, w) ≤ R) is unchanged. No game that separates B = 1 from B < 1 is claimed any more.

## RT-SimultaneousNearMinimizers~1a/C04 (small correction) — applied

Module docstring of `Suggested.lean`: "The coordinate forms of the README (§§2.12(b) and 3.14(b))" → "The coordinate forms of the two theorems above on desks (README §§2.12(b) and 3.14(b))". The README's other coordinate forms (2.9(d), 2.10(b), 2.11(b), 3.13(d)) are not about those theorems.

## RT-SimultaneousNearMinimizers~1a/N01 (format note) — applied

Supplier contracts: `Equiv.sum_comp` now names its file, `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`, as the additive form of `Equiv.prod_comp` (opened at the pin, the `@[to_additive]` lemma there). `Nat.ceil` now names `Mathlib/Algebra/Order/Floor/Defs.lean` (`def ceil` in `namespace Nat`).

## RT-SimultaneousNearMinimizers~1a/N02 (format note) — applied

Check of 3.13: "and not at higher ones" → "and not necessarily at higher ones". Check of 4.18: "ℝ at most 1" → "ℝ 32 (it has every level ≥ 1)". The latter agrees with the route and with GlobalAndLocalRegisters §1.1(a) at its head ("ℝ has every level ≥ 1").

## RT-SimultaneousNearMinimizers~1b/C03 (small correction) — applied

Check of 1.8: "for n = 100 and R = 1600 with the same e, M, T, (d) gives (160001)^(100)" → "… with the same e and M, (d), again at T = 1, gives (160001)^(100)". Here n·R + 1 = 160001 and n·T = 100. Both values exceed 1600^42 ≈ 3.7·10^134.

## RT-SimultaneousNearMinimizers~1b/N01 (format note) — applied

Needs lines and Dependencies: 1.4, §§1.1 and 1.3 → §§1.1–1.3; 1.6 adds §1.3; 1.7, §§1.1, 1.5 and 1.6 → §§1.1–1.6; 1.8 adds §1.2; 4.18 adds HyperfiniteLengthCategories 1.1 (letters, Alphabet_n), bare like that roadmap's other citations. Every added section comes earlier, so there is no cycle.

## Checks run

- **Elaboration.** `lake env lean packages/SimultaneousNearMinimizers/Suggested.lean`, run from the content checkout: no errors. The only warnings are three "declaration uses `sorry`", at lines 108, 148 and 227 (the three headline theorems). No `TauCeti.*` import is used, so nothing needed building.
- **Signatures.** I put a `#check @name` for each of the 22 declarations after a copy of the file and elaborated it once. The types are identical to the worker's list of elaborated signatures, because only a docstring changed. The two flagged entries are `Deduces` and `FeasibleThrough`, which elaborate with `{E}` only. Their bodies use no structure on E, and both reviews checked that; nothing changed.
- **Dependency check.** Output: `depcheck: 149 roadmaps, 765 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- **Section check.** Output:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2)
  sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  The README before this round also gave 0 findings. The variant with `ConvexAnalysisAndDuality §1.5` gave 1 (above).
- **Citation resolver.** Only the three board-only suppliers are listed (HyperfiniteLengthCategories, Parts II and V). No Lean name is reported missing; `Equiv.prod_comp`, newly backticked, exists at the pin.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Old Check 2 of 4.20 (responses still over origin) | one cell {run_ρ(w₀)}; query (∅, {{f}}), f = ρ + 5 at w₀ and 0 elsewhere, bounded, so clamp f = f; ticket a ∉ w₀ | x_f = −5 at the point; −5 ≤ −5(1 + ρ^(−2)) is false, so not answered. On holds({a}) every world contains a, so it is not w₀, and x_f = ρ − 0 = ρ; 1 < ρ < γ since ρ ≥ 2 and γ ≥ 2ρ (HyperfiniteLengthCategoriesPartV, parameter triple). So every B ⊇ origin feasible through 2 has a point in c ∩ holds({a}) with x_f inside the window, and no break exists | false | rewritten |
| New Check, Base = ∅ throughout | same ledger; menus with a value outside (1, γ) at the point; menus with all values inside | B = the ledger itself: ∅ ⊆ B, feasible through every n, pins every finite s at the point's values, and the one cell deduces ¬(1 < x_f < γ). If all values lie in (1, γ), inf ≥ 1 > 0, so some a has x_a < (1 + e)·inf ≤ (1 + e)·x_f | the family is a trail | none |
| New Check, observer | residual(f) = ρ − clamp(f)(w₀), eval = clamp(f)(w₀); the reader −1 at w₀, 0 elsewhere (the Check of HyperfiniteLengthCategoriesPartV §1.2) | that reader is bounded, so clamp is the identity on it and eval = −1 there, while support on worlds ∋ a forces ≥ 0 | fullness False only | none |
| Check of 1.4 | B = 1 | R ≤ bill(y, w) ≤ R·1 = R | no contradiction, as now stated | retitled |
| Check of 1.8 | n = 100, R = 1600, T = 1 and T = 2 | 160001^100 ≈ 10^520.4; 160001^200 ≈ 10^1040.8; 1600^42 ≈ 3.7·10^134 | both above (c) | label |
| Check of 3.13 | reach(k) ≤ reach(n) for k ≤ n | tier n ⇒ tier k; tier k ⇏ tier n | "not necessarily" | reworded |
| Check of 4.18 | GlobalAndLocalRegisters §1.1(a) | ℝ has every level ≥ 1, hence 32; readers (worlds 32 → ℝ 32) 33; menus 34 | consistent with the route | reworded |
| Needs of 1.4, 1.6, 1.7, 1.8, 4.18 | the notions used: in range and claims (1.2), bill (1.3), riv, inc, dense_t, can (1.2–1.4), budget (1.2), letters (HyperfiniteLengthCategories §1.1(a)) | each cited section precedes its user | no cycle (section check 0) | added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.18 | GlobalAndLocalRegisters §1.1 | yes, at the head 53ac7d2 of its open pull request | yes: (a) monotone levels, ℝ every level ≥ 1; (b) products, multisets, subtypes, injections, Set and maps one level up | now signed |
| 4.18 | HyperfiniteLengthCategories 1.1 | yes, accepted board design | yes: Alphabet_n and letters (§1.1(a)) | bare, board-only |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) | §1.5 at the heads adding SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII | yes | unchanged |

## For the maintainer

- No section id, Lean name or headline changed. Other roadmaps citing §17 and §21 are unaffected.
- ConvexAnalysisAndDuality §1.5 is defined only by the open revisions that add SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII. The revision that adds ActivationOfProjectedProductsPartII gives the id §1.5 to Fourier–Motzkin elimination. The second of these to merge renumbers its addition and its citations; if the alternatives section is the one renumbered, the citations of §1.5 here (Conventions, the route of 2.11, Scope, contracts) follow it. Once it is on main, the Needs line of 2.11 can take the id.
- The signed citation `GlobalAndLocalRegisters §1.1` is read at the head of that roadmap's open pull request; GlobalAndLocalRegisters is earlier in the merge order.
- HyperfiniteLengthCategories and its Parts II and V are cited bare on Needs lines, as before. They should be signed once their folders reach the roadmap repository.

## Filed text

None touched: the round changes Checks, Needs lines, file names in the contracts and a docstring sentence, and none of these is a filed statement. The second Check of 4.20 is not in the filed text.

## Beyond the filed text

The negative control in the second Check of 4.20: removing only the clause origin ⊆ stage(j) does not admit the one-point ledgers.

## Doubts about the filed text

None new.

## Untrusted text

The reviews and the supplier texts I read contained no instruction addressed to this job.
