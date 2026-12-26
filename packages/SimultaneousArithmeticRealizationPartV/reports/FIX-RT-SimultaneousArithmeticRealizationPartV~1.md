# Repair report: FIX-RT-SimultaneousArithmeticRealizationPartV~1

Reviews settled: RT-SimultaneousArithmeticRealizationPartV~1a (F01, C01, N01) and RT-SimultaneousArithmeticRealizationPartV~1b (F01, C01–C04, N01). Changed: `packages/SimultaneousArithmeticRealizationPartV/README.md` (12 lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged. No section id, layer id or Lean name changed; no statement was weakened.

## RT-SimultaneousArithmeticRealizationPartV~1a/F01 (P2) — applied

The finding is right. The Check "The error budget" of 5.23 bounded s² + 6s^5 by the constant 10^(−12) + 6·10^(−30) and then claimed that constant is ≤ s. At the dial's s ≤ H^(−10000) ≤ 10^(−60000) that last step is false. Old: "s² + 6s^5 ≤ 10^(−12) + 6·10^(−30) ≤ s". New: "s² + 6s^5 = s·(s + 6s^4) ≤ s·(10^(−6) + 6·10^(−24)) ≤ s". The Check now also derives ε^16 + 6s^5 ≤ s from ε^16 ≤ s², and says why the bound must be a multiple of s.

Pattern: I searched every Check and route for a bound by an absolute constant compared against s, ε or dust. The other such bounds compare powers of the same small quantity, so they hold at every dial: 1.7 ("2·dust^8 ≤ dust^4 since dust ≤ 10^(−6)"), 2.8 ("2·ε^9898 ≤ ε^16"), 2.12, 3.14 and 4.20. None needed a change. The related checks that are evaluated at values no dial takes are under 1b/C01 below.

## RT-SimultaneousArithmeticRealizationPartV~1b/F01 (P2) — applied

The finding is right. The opening of Layer 2 says WAPI is an argument of the statements that take an estate and PrismAPI of those that name it, "and 2.9(b), 2.10(a), 2.10(c), 2.11(a) and 2.11(b) take neither". But 2.9(b) and 2.11(b) are stated "Under PrismAPI". The filed text (Layer 2 preamble) says these five take "neither (W) nor an estate", and the README had dropped those words. Old: "take neither." New: "take neither WAPI nor an estate (2.9(b) and 2.11(b) take PrismAPI alone)."

I checked every Layer 2 statement against the repaired sentence:
- 2.8, 2.9(a) and 2.10(b) take an estate.
- 2.9(c), 2.10(d), 2.11(c) and 2.12(a) take an estate and PrismAPI; 2.12(b) also takes Rolling(t).
- 2.9(b) and 2.11(b) take PrismAPI only.
- 2.10(a) and 2.10(c) take nothing.

Pattern: no other layer opening says which statements take which instance. The Conventions sentence "The definitions of this part … take neither WAPI nor PrismAPI" is about definitions only, and it is true.

## Small corrections and format notes applied

- **1a/C01 and 1b/C03 (one fix for both).** In 3.14(f), "the supplier of k (3.13)" named no play. It now reads "for every shard r, every play q of t at r and every key k other than a table mark, the supplier of q at k (3.13)". This puts back the filed "q's supplier of k". 3.13 is added to the Needs line of 3.14 and to its entry in the Layer 3 Dependencies. There is no cycle, since 3.13 needs nothing from 3.14.
- **1a/N01 and 1b/C02 (one fix for both).** The second option of 1b/C02 is applied. The Conventions bullet "Needs lines and Dependencies" now says that a section of another roadmap cited only in a Check, as an illustration, is not listed on Needs lines or in Dependencies. It names the four such citations. A scratch scan of every Check against its section's Needs line found exactly these four: SimultaneousArithmeticRealizationPartII §6.21 (1.1), ActivationOfProjectedProductsPartII §3.12 and ActivationOfProjectedProducts §1.1 (1.3), and SimultaneousArithmeticRealizationPartII §6.18 (1.7). All four headings exist at their heads. I chose this over adding them to the Needs lines because none is a step of the statement or of its route.
- **1b/C01.** Four places evaluated at parameter values no dial takes. Each is now stated for every dial:
  - The rise Check of 1.3 is written with 10N, and uses 20N·ε² ≤ 1 from (D2) and (D3).
  - The room Check of 2.10 now reads room(1, 2N − 1) ≤ (1/4 + 2/N)·N^10 < face for every N ≥ 10^6.
  - The grazing Check of 2.11 now reads "for every s ≤ 10^(−6)", with (1 + s^8)·ε·s^20 written out.
  - The Layer 1 Examples now say "the squeeze arithmetic for every H ≥ 10^6".
- **1b/C04.** The Conventions bullet "Choices and junk values" said every use of the award is under Rolling(t). Checked at the head of SimultaneousArithmeticRealizationPartIV:
  - §2.3 defines a near-winner by award(q) ≤ merit(x) + dust^64.
  - §2.7(d) gives award(pad) ≤ 0 with no hypothesis.
  - So 3.13(a) and 3.16 hold whatever value the award takes.

  The bullet now names those two exceptions and says why they hold.

## RT-SimultaneousArithmeticRealizationPartV~1b/N01 (format note) — applied differently

N01 asks to move three remarks out of the Dependencies paragraphs of Layers 3–5 and into the routes. I applied it only to the negation. In 4.19, "its clauses (b) and (d) do not need 3.14" becomes "its clauses (b) and (d) need only 3.13 and 4.17 with these sections of the suppliers". Neither route uses 3.14: (b) uses (a), matching, the invoice and 3.13's supplier; (d) uses the ledger, 3.13(a) and (b).

I kept the two "needs only" clauses, of 3.14(g) and of 5.24(d), where they are. A Dependencies paragraph is where a layer says which of its parts need what, and these clauses do exactly that. The routes already show the same inputs, so moving them would only delete them.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.23 Check, s² + 6s^5 ≤ s | s = 10^(−6); s = 10^(−60000) | 10^(−12) + 6·10^(−30) ≤ 10^(−6); s·(10^(−60000) + 6·10^(−240000)) ≤ s. The old chain at 10^(−60000): 10^(−12) ≤ 10^(−60000) is false | new chain holds | rewritten |
| 5.23 Check, ε^16 + 6s^5 ≤ s | ε = s^(10^6), s ≤ 10^(−6) | ε^16 = s^(1.6·10^7) ≤ s², then the line above | holds | written out |
| Layer 2 opening | each of the 12 lettered statements of 2.8–2.12 | estate: 2.8, 2.9(a), 2.10(b); estate and PrismAPI: 2.9(c), 2.10(d), 2.11(c), 2.12(a), (b); PrismAPI alone: 2.9(b), 2.11(b); nothing: 2.10(a), (c) | sentence true | restored |
| 3.14(f) | nil key at vol ≤ M_I; demand; mask(u); mask(none); script with no demands and no items | s^8·M_I ≤ H^(−80000)·H ≤ dust; dust^8 ≤ dust (bill in scope M_I ≤ H²); dust^64 ≤ dust; e = vol gives 0 ≤ dust by 1.1(c); only mask(none) and nil keys remain, both covered | holds at every shard and play | play quantified |
| 3.14 Needs | cycle test | 3.13's Needs line has no 3.14; section check reports 0 findings | no cycle | 3.13 added |
| Junk value of the award | pad with junk 0; demand coupon; 3.16 | pad: merits = score − dust^8·ramp ≤ −ht ≤ 0, so award ≤ 0 whether the set is bounded or not; demand: award ≤ award; 3.16: award ≤ merit + dust^64 is the definition | hold for either value | exceptions named |
| Rise Check | N = G^10000 at L = 10^6; N = H | 20N·ε² ≤ 20·H^(1 − 2·10^10) ≤ 1; arm·q ≤ 2(1 + s^10) ≤ 4; 10N − 1 − 4 = rise(1). Wrong variant rise(i) = 5i still fails | holds | general N |
| Room Check | N = 10^6; N = 10^1920000 | (2N − 1)·N^8 + 1 ≤ 2N^9; 1/4 + 2·10^(−6) < 3/4. b = N^10 still gives (5/4)·N^10 > face | holds | general N |
| Grazing Check | s = 10^(−6); s = H^(−10000) | (1 + 10^(−48))·10^(−120) < 10^(−119); at smaller s the share is smaller | holds | general s |
| 4.19 Dependencies remark | the routes of (b) and (d) | (b): (a), SimultaneousArithmeticRealizationPartIV §§2.3, 2.7(c), 4.13(c), (e), 3.13, 4.17; (d): SimultaneousArithmeticRealizationPartIV §3.10(d), 3.13(a), (b); no 3.14 | true | positive form |
| Conventions, Check-only citations | scan of all 24 sections' Checks against their Needs lines | exactly 4 missing pairs (listed above), each illustrative | complete | sentence added |

`Suggested.lean` declares nothing and did not change, so there was no signature to `#check`.

## Checks

Elaboration, run from the content checkout: `lake env lean packages/SimultaneousArithmeticRealizationPartV/Suggested.lean` gave exit 0, with no output.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against 0fc6099d00cf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Dependency check:

```
depcheck: 140 roadmaps, 703 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. `roadmaps resolve` lists the same single lead as before, the parent SimultaneousArithmeticRealization §2.7 (Conventions, Scales). The last repair answered that as not actionable in this package, and neither review raises it again.

## For the maintainer

- No name or id that other roadmaps cite changed.
- **Question to the author (1b), not a finding, unchanged.** 1b asks whether 1.3(f) ("for every real k") is meant for k ≥ 0. The secant bound of ActivationOfProjectedProducts §4.10(d), at its head, puts no sign condition on its scale, and the routes use only k = 1 and k = arm. Nothing was changed for it.
- Ownership against open pull requests: unchanged. The repair adds no construction.

## Beyond the filed text

These additions go beyond the filed text:
- the parenthesis "(2.9(b) and 2.11(b) take PrismAPI alone)" in the Layer 2 opening;
- "for every shard r" in 3.14(f);
- the Conventions sentence on citations made only in Checks;
- the exceptions 3.13(a) and 3.16 in "Choices and junk values";
- the rewritten Checks of 1.3, 2.10, 2.11 and 5.23 (none of them is in the filed text).

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Layer 2 preamble ("tags (§§8–12)") | opening of Layer 2 | same: "take neither (W) nor an estate" restored as "take neither WAPI nor an estate", with a parenthesis added |
| §14(f) | 3.14(f) | reworded: "q's supplier of k" restored as "the supplier of q at k", with q quantified over the plays of t at a shard (the filed Layer 3 preamble fixes q as an arbitrary play) |
