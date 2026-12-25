# FIX-RT-SimultaneousArithmeticRealizationPartIV~2

Both round-2 red-team passes accepted the roadmap. Between them they raise three small corrections (2a/C01, 2b/C01, 2b/C02) and two format notes (2a/N01, 2b/N01), and no blocking finding (no F or R ids). Four are applied, each repaired across the roadmap wherever the same pattern occurs. One, 2b/C02, is disputed: its witness fails at the heads of the supplier's designs. Only `packages/SimultaneousArithmeticRealizationPartIV/README.md` changed (17 lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are untouched, and `additions.json` stays `{"additions": []}`.

## RT-SimultaneousArithmeticRealizationPartIV~2a/C01 (small correction) — applied

4.13(c) bounds ht(p) + wt(K)·Σ earned(v), and the earnings of a trace are defined in ActivationOfProjectedProducts §3.6. The design is at the head of its board submission, §3.6 "Clocks, traces and bills", clause (b): "earnings earned : finite places → ℝ". Changed: the Needs line of 4.13 and the 4.13 sentence of the Layer 4 Dependencies now include `ActivationOfProjectedProducts 3.6`, placed after `ActivationOfProjectedProducts 1.1`. The contract entry now reads "§3.6: traces with their earnings (Conventions, 4.12(c), 4.13(c))". Pattern: "earned" occurs only in 4.12(c) and 4.13(c), and 4.12 already cited §3.6.

## RT-SimultaneousArithmeticRealizationPartIV~2a/N01 (format note) — applied

Check "The identity part" of 2.6: "the leaf (e) gives …" → "under Rolling(t), the leaf (e) gives …". Leaf (e) needs this hypothesis, and so does the clause of 2.3(d) the Check compares with. Pattern: the Check "The ledger at one coupon" of 3.10 also derived a bound from 2.3(d) without its hypotheses. It now reads "which also follows, under Rolling(t), from 2.3(d) (score ≤ award + dust^5, as vol src(d) ≤ M_I ≤ H² in scope) and honoring". No other Check quotes a clause with a hypothesis missing.

## RT-SimultaneousArithmeticRealizationPartIV~2b/C01 (small correction) — applied

Verified at the open head of PressureLawsAndTaggedPackets: §1.7 is "Flows, contexts, dominance and rebates" and §1.8 is "The flow laws". Changed:
- 2.5 now opens "Let F be a flow satisfying the flow laws (PressureLawsAndTaggedPackets §§1.7 and 1.8)".
- §§1.7 and 1.8 are added to the Needs line of 2.5 and to the Layer 2 Dependencies.

Pattern: "the kit's flow" (2.3, 2.4) and "the flow of its kit" (4.12) name a flow too. `PressureLawsAndTaggedPackets §1.7` is added to their Needs lines and Dependencies; for 4.12 the entry becomes §§1.6 and 1.7. The other additions:
- The Notation gains "Flows and the flow laws are those of PressureLawsAndTaggedPackets §§1.7 and 1.8, and the flow of a kit is that of its setup (PressureLawsAndTaggedPacketsPartIV §2.2)".
- "It leaves" gains "flows and the flow laws to its §§1.7 and 1.8".
- A new contract entry reads "§1.7: flows, with their desks, contexts, costs and ent_c (2.3–2.5, 4.12); §1.8: the flow laws, a hypothesis of 2.5".
- The PressureLawsAndTaggedPacketsPartIV §2.2 contract now names "the setup of a kit, whose flow is the kit's flow".

The supplier order is unchanged, since PressureLawsAndTaggedPackets was already a supplier.

## RT-SimultaneousArithmeticRealizationPartIV~2b/C02 (small correction) — disputed

The review says the newest design of SimultaneousArithmeticRealization "cites no section of this part". At the heads of all three design submissions, each of its Scope and ownership sections names this part's sections in the chain to the realization theorem:
- chris-x65, the newest (0ddc6b2): "a play (Part V: 3.15; Part IV: 3.11)" and "absorbs and pays (Part V: 4.18 and 4.19; Part IV: 3.8(e) and 3.10(d))".
- chris-x63 (0a2018a): "Part IV, section 11" and "Part IV, sections 8(e) and 10(d)".
- chris-x64 (d96a925): "Part IV, §11" and "Part IV, §§8(e) and 10(d)".

The heads were confirmed with `git ls-remote` on the board fork; they match the refs read. The review was apparently reading the bullet under Downstream consumers of chris-x63, which lists only that roadmap's own sections. In the Conventions table of this README, the family numbers 8(e), 10(d) and 11 are 3.8(e), 3.10(d) and 3.11. SimultaneousArithmeticRealizationPartII names "SimultaneousArithmeticRealizationPartIV §3.11" and "§§3.8(e) and 3.10(d)" (its design README, the chain in Scope and ownership). The bullet was true, so its claim stays. The only change is a parenthetical for readers of the two family-numbered submissions: "(sections 8(e), 10(d) and 11 in the family's numbering)".

## RT-SimultaneousArithmeticRealizationPartIV~2b/N01 (format note) — applied

At the head of the SimultaneousArithmeticRealizationPartIII design submission (f7dc051), its sections are:
- Layer 0: 0.18 and 0.19.
- Layer 1: 1.1–1.4.
- Layer 2: 2.5–2.12 and 2.20.
- Layer 3: 3.13–3.17.

Conventions: "whose Layers 1, 2 and 3 hold the numbers 1–4, 5–12 and 13–16" → "whose Layer 0 holds the numbers 18 and 19 and whose Layers 1, 2 and 3 hold the numbers 1–4, 5–12 with 20, and 13–17". The review's "13–17" alone would still miss Layer 0 and 2.20. Pattern: the same sentence gives SimultaneousArithmeticRealizationPartV's layers as 1–7, 8–12, 13–16, 17–20 and 21–24. Its design head (b28c7ab) confirms them.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5 with the flow laws cited | its two Checks: g = 0; a = b = 0, f = g = id, κ = 0 | prod(a, b) + map(x, (f, 0)) = prod(a + map(x, f), b), with slack δ(x) ≥ 0; ent(0) + ent(x) ≤ ent(x) + δ(x). The 0 ≤ x step uses the flow laws (Q ≥ 0 under the laws of PressureLawsAndTaggedPackets §1.8, bullet) | holds; the cited hypothesis is the one the Checks use | citation only |
| Notation: flow of a kit = flow of its setup | PressureLawsAndTaggedPacketsPartIV §2.2 "The setup of a kit" (desks on α = stations on α, cost at v = price by the lab of k); PressureLawsAndTaggedPackets §1.9 (a setup's flow has the finite places of F with weight wt_F) | desks, costs at none and at v, places as ports: the data of a flow in §1.7 | consistent | added |
| 2.6 Check "The identity part" under Rolling(t) | v = vol src = 0; H = 10^6, G ≤ H | (e): score ≤ award + dust/G − dust^64; 2.3(d): score ≤ award + dust^5; dust/G ≥ dust² = 10^(−12) ≥ dust^5 + dust^64 ≈ 10^(−30), so 2.3(d) implies the bound of (e) | consistent | hypothesis added |
| 3.10 Check "The ledger at one coupon" | Λ a point; honored d with vol src(d) ≤ M_I | vol src ≤ M_I ≤ H ≤ H² (S1); score ≤ award + dust^5 ≤ S(d) + dust^5; dust^5 ≤ 10^(−30) ≤ dust ≤ fee(v) for v ≥ 0 | holds under Rolling(t) | hypothesis and volume made explicit |
| 4.13(c) with AOPP 3.6 | S = ∅; earned ≡ 0 at start(s) (AOPP §3.6(b): start(s) = (s, no row, 0)) | S = ∅: ht(p) ≤ Σ ht(ρ), the height clause; start traces add 0 | consistent with 4.12(c) | Needs only |
| SAR III numbering | its §2.7, §2.12, §3.13, §3.16, §1.4 cited here | 7 ∈ 5–12, 12 ∈ 5–12, 13 and 16 ∈ 13–17, 4 ∈ 1–4; 0.18, 0.19, 2.20 accounted for | every cited id resolves by the stated rule | corrected |
| Downstream bullet | the three SAR design heads; the SAR II design | the quotes above | true | parenthetical |

## Supplier citations added by this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes: flows, desks, contexts, costs | the kit's flow |
| 2.4 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | the kit's flow |
| 2.5 | PressureLawsAndTaggedPackets §§1.7 and 1.8 | yes (open head) | yes: flows; the flow laws | hypothesis of the statement |
| 4.12 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | the flow of the environment's kit |
| 4.13 | ActivationOfProjectedProducts 3.6 | yes (board design head 103f10e) | yes: §3.6(b), earnings of a trace | clause (c) |

## Checks

- `lake env lean packages/SimultaneousArithmeticRealizationPartIV/Suggested.lean`, run from the content checkout: exit 0, no message. The file is unchanged and declares nothing, so there was no `#check @name` comparison to run and no binder changed.
- Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 28c5dbc24d9e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Dependency check:

```
depcheck: 125 roadmaps, 570 edges, 0 problem(s)
```

The edge count is unchanged because every added citation names an existing supplier. Gate failures listed in the brief: none.

## For the maintainer

- No name that other roadmaps cite changed: no section id, clause letter or Lean name. ActivationOfProjectedProducts 3.6 on 4.13 keeps the bare form of that board-only supplier, as the Conventions explain.
- The two matters the reviews put to humans stand as they were. Five suppliers are design submissions that are in no merge order. Each SimultaneousFeasibilityOfPrices 1.x has a copy as a SimultaneousFeasibilityOfPricesPartII 0.x section.
- Ownership against open pull requests: this round adds no construction, only citations of existing owners.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| Opening (notation, owned elsewhere) | Conventions (Notation; the family's numbering), Scope and ownership, contracts | reworded: flows and the flow laws cited to PressureLawsAndTaggedPackets §§1.7 and 1.8; SimultaneousArithmeticRealizationPartIII layer numbers updated to its design |
| §3 | 2.3 | same; Needs line only |
| §4 | 2.4 | same; Needs line only |
| §5 | 2.5 | reworded: "a flow with the flow laws" now carries its citation (PressureLawsAndTaggedPackets §§1.7 and 1.8) |
| §6 | 2.6 | same; a Check names the hypothesis Rolling(t) |
| §10 | 3.10 | same; a Check names the hypothesis Rolling(t) |
| §12 | 4.12 | same; Needs line only |
| §13 | 4.13 | same; Needs line only (ActivationOfProjectedProducts 3.6) |

Beyond the filed text: the citations listed in the table of supplier citations, and the parenthetical on the family's numbering under Downstream consumers.
