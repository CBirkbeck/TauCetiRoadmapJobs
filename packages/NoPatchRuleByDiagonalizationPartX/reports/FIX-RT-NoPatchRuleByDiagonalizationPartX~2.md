# FIX-RT-NoPatchRuleByDiagonalizationPartX~2

This repairs red-team round 2, passes a (`RT-NoPatchRuleByDiagonalizationPartX~2a`) and b (`RT-NoPatchRuleByDiagonalizationPartX~2b`). Both passes reviewed head ebd54a9 and both gave the verdict "accepted".

Neither review raises a finding (no F or R ids). Between them they list:
- two small corrections, a/C01 and b/C01;
- one format note, a/N01.

I checked each item against the sibling roadmaps at their open heads, against the pinned libraries' absence of the objects, and against OAI26lib. All three hold and all three are applied. Each still has a section below, so that the outcome of every item can be checked.

`Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. Only README.md changed.

## RT-NoPatchRuleByDiagonalizationPartX~2a/C01 (small correction) — applied

**Verified.** Three places use the packet presentation at a cost:
- the cost clauses of 2.1 ("packets at B(10^225)");
- step 3 of 3.3;
- step 2 of 3.3, which uses the public-coordinate presentation.

Section 1.3 stated only that this presentation is injective and how long it is. The library states both fastnesses: `Starter.public_fast` gives width B(1000) and cost B(10^210), and `Starter.packet_fast` gives width B(1000) and cost B(10^225). Both are built from `publicCodec := A.data.coord.sum Codec.bool.option` and `packetCodec := publicCodec.prod (Codec.signed _)` (OAI26lib, D/PhaseBProfile.lean, lines 283–287 and 467–471 of its extraction).

I recomputed both bounds from NoPatchRuleByDiagonalizationPartIV at its open head:
- §2.2 gives "{0, 1} by one bit at 1", option at 3k + 1, sum at 3(k + l) + 5 and product at k + l + 1;
- §3.4 gives the signed presentation at 7n + 37;
- every rule there holds at every width.

**Changes.**
- The packet-presentation bullet of 1.3 now ends: "…, and fast with width B(1000) and cost B(10^225), the presentation of the public coordinates being fast with width B(1000) and cost B(10^210) (step 7 of the route)".
- A new route step 7 of 1.3 gives the computation. The public coordinates cost 3·(B(10^200) + 4) + 5 ≤ B(10^210). The product costs B(10^210) + 7·B(10^220) + 38 ≤ B(10^225). Costs are raised by weakening (NoPatchRuleByDiagonalizationPartIV §1.1(b)).
- §1.1 of NoPatchRuleByDiagonalizationPartIV is added to the *Needs:* line of 1.3, to the Layer 1 Dependencies, to the scope list and to the supplier contract for that roadmap.

**Same pattern elsewhere.** Every place that uses these fastnesses now points to 1.3:
- the 2.1 cost clauses: "packets at B(10^225) (1.3)";
- 3.3 step 2: "the public one fast at B(10^210) by 1.3";
- 3.3 step 3: "packet (B(10^225), 1.3)".

The *Needs:* lines of 2.1 and 3.3 already list 1.3.

## RT-NoPatchRuleByDiagonalizationPartX~2a/N01 (note) — applied

**Verified.** Step 5 of 3.3 emits socket charges at cost 8 by NoPatchRuleByDiagonalizationPartIX §4.2. That section is not a rule of NoPatchRuleByDiagonalizationPartIV.

**Change**, in the Conventions bullet "Routes": "each composing the rules of NoPatchRuleByDiagonalizationPartIV and closing …" → "each composing the rules of NoPatchRuleByDiagonalizationPartIV (and, in 3.3, the emission of socket charges of NoPatchRuleByDiagonalizationPartIX §4.2) and closing …".

The citation is prose in the Conventions, so the section check does not read it. It reported 0 findings after the change.

## RT-NoPatchRuleByDiagonalizationPartX~2b/C01 (small correction) — applied

**Verified.** Statement 4.1(b) names PR_φ, which is NoPatchRuleByDiagonalization §3.2 at its open head (665c444). The filed §10 cites it as "Part I §6(c)". Yet the *Needs:* line of 4.1 did not list it.

The three Checks the review names do cite sections missing from their *Needs:* lines. I settled each by whether the statement or the route of its section uses the cited section:

| section | cited section | used by the statement or route? | change |
| --- | --- | --- | --- |
| 4.1 | NoPatchRuleByDiagonalization §3.2 | yes: (b) names PR_φ | added to the *Needs:* line and the Layer 4 Dependencies |
| 4.1 | NoPatchRuleByDiagonalization §1.1, cited with §3.2 in the Check "Modulo 2 and dyadic" | yes: (b) quantifies over every reading φ | added to the *Needs:* line and the Layer 4 Dependencies (same pattern) |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §12.1 (Check "Thresholds") | no: the route uses only that the thresholds T_A and T_B exist | the Check now ends "The statement and the route of 4.1 use only that the thresholds exist, so this Check alone cites that section." |
| 3.2 | NoPatchRuleByDiagonalization §3.4 (Check "The empty multiset") | yes: the output soup's charges and offsets use the cost gate Γ = (g, l, τ) of a compression, defined in §3.4 | *Needs:* line "§3.1" → "§§3.1 and 3.4", and the Layer 3 Dependencies |
| 3.4 | NoPatchRuleByDiagonalization §3.1 (Check "Two readings, one route") | yes: the route compares the values A_φ(x) and O_φ(x) of §3.1 | *Needs:* line "§§1.2, 3.4, 4.2 and 4.3" → "§§1.2, 3.1, 3.4, 4.2 and 4.3", and the Layer 3 Dependencies |

The supplier contract for NoPatchRuleByDiagonalization follows the changes. §3.1 is now listed for "1.3, 3.2, 3.4". §3.4 is now listed for "2.1, 2.2, 3.1, 3.2, 3.3, 3.4".

**Pattern search.** I listed, section by section, every cited section of another roadmap that is not on that section's *Needs:* line (by a script over the README). After the changes, every one left sits in a Comparison paragraph or is a false positive (an id of this part, such as "3.4(a) of this part" or "good by 3.1(c)"). The Comparisons are:
- 3.4: ArithmeticTensorPricesPartII §8.1, NoPatchRuleByDiagonalization §1.1, PlanarPricesInPositiveCharacteristic §2.4;
- 4.1: ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.3;
- 4.2: the inputs that ArithmeticTensorPricesPartII §8.1 takes, each already a need of 4.1;
- the Check "No reading" of 4.2: PlanarPricesInPositiveCharacteristic §3.3. That roadmap is cited for comparison only, as its supplier contract says.

A Comparison states no need, so none of these changed.

No edge between roadmaps is added: every newly listed section belongs to a roadmap already on the same line. The dependency check counts 457 edges before and after.

## Checks

**Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout: no error. There are two warnings, "declaration uses `sorry`", at lines 696 and 709 (`value_eq_sum_profiles` and `phaseB_of_compressionClause`). The file is unchanged in this round. The elaborated signatures given with the brief therefore still stand, and no `#check` comparison was needed.

**Dependency check:**

```
depcheck: 103 roadmaps, 457 edges, 0 problem(s)
```

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3, the public-coordinate presentation is fast at width B(1000) and cost B(10^210) | the smallest scale (T > f ≥ 10^5000, NoPatchRuleByDiagonalization §1.3); the rules of NoPatchRuleByDiagonalizationPartIV §2.2 | bit 1; option 3·1 + 1 = 4; sum 3·(B(10^200) + 4) + 5 = 3·B(10^200) + 17; B(10^210)/B(10^200) = 2^((10^210 − 10^200)·T) > 4, so the sum is below B(10^210); length 2 + B(10^200) + 2 ≤ B(10^210) | holds; matches `Starter.public_fast` | stated in 1.3 |
| 1.3, the packet presentation is fast at width B(1000) and cost B(10^225) | the same scale; NoPatchRuleByDiagonalizationPartIV §§2.2, 3.4 at n = a₀ = B(10^220) | signed 7·B(10^220) + 37; product B(10^210) + 7·B(10^220) + 38 ≤ 9·B(10^220) < B(10^225); length (B(10^200) + 4) + (B(10^220) + 2) ≤ B(10^225) | holds; matches `Starter.packet_fast`; agrees with the Check "the word fits" of 2.1, B(10^200) + B(10^225) ≤ B(10^230) = t₀ | stated in 1.3 |
| the wrong variant: if fastness were read from the length alone | packet length B(10^220) + B(10^200) + 6 | a fast presentation needs its test to cost k too; the signed test alone costs 7·B(10^220) + 37, more than the length | the length does not give fastness, so the sentence is needed | none |
| 3.3 step 2, the public presentation reused | widening B(1000) → B(30000) | B(10^210) ≤ B(10^600) | holds; matches `A.public_fast.widen` in `Stage.coord_fast` (OAI26lib, D/PhaseBOutput.lean, line 351 of its extraction) | pointer to 1.3 |
| 4.1(b) needs §3.2 | NoPatchRuleByDiagonalization §3.2 at 665c444 | §3.2 defines PR_φ in every reading; filed §10 cites "Part I §6(c)" | the need is genuine | added |
| 3.2 needs NoPatchRuleByDiagonalization §3.4 | the definition of O | the charges at δ ∈ Δ use g(δ), the offsets use l(δ), the exponent uses τ: Γ = (g, l, τ) is a cost gate of §3.4 | the need is genuine | added |
| 3.4 needs NoPatchRuleByDiagonalization §3.1 | the route | "A_φ(x) is 1/4-near O_φ(x)" compares values of §3.1; PB_φ (§4.2) is stated in them | the need is genuine | added |
| 4.1, the Check "Thresholds" | the route of 4.1(b) | uses T_A and T_B only through max(T_A, T_B); §12.1 is about how explicit they are | not a need | noted in the Check |

## Supplier citations of the changed *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §1.1 | yes (#7992 head) | yes: (b) weakening, w ≤ w′ and k ≤ k′ | new |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes: bit at 1, option 3k + 1, sum 3(k + l) + 5, product k + l + 1, at every width | already listed |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes: {z : \|z\| ≤ 2^n} fast at 7n + 37 | already listed |
| 3.2 | NoPatchRuleByDiagonalization §3.4 | yes (#7807 head) | yes: cost gates Γ = (g, l, τ), and the Check that a gate accepts (0, 0) | new |
| 3.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes: the value S_φ(x), and the Check "Modulo 2 is not dyadic" | new |
| 4.1 | NoPatchRuleByDiagonalization §1.1 | yes | yes: readings, dyadic and modulo m ≥ 2 | new |
| 4.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes: PR_φ in a reading | new |
| Conventions (prose) | NoPatchRuleByDiagonalizationPartIX §4.2 | in its package on the board | yes, per both reviews: emission of socket charges at cost 8k, k ≥ 1 | prose, not a *Needs:* line |

## Maintainer notes

- No name changed, and no Lean name was added or removed. No other roadmap's citations are affected.
- Ownership: this round adds no object. The fastness of the packet presentation belongs to the presentation 1.3 already owns.
- No source was fetched or added. Verification used OAI26lib files at commit 25d68c0 already in the worker's cache, including D/PhaseBProfile.lean.
- The five unsigned citations of NoPatchRuleByDiagonalizationPartIX on the *Needs:* and Dependencies lines stay as settled in round 1. Both passes of this round confirm that the reason still holds.

## Beyond the filed text

- In 1.3: the fastness of the packet presentation (width B(1000), cost B(10^225)) and of the public-coordinate presentation (cost B(10^210)), with route step 7.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §3 | 1.3 | same: the statements (a)–(e) are unchanged; a definition bullet gains its fastness, the route gains step 7, and the *Needs:* line gains NoPatchRuleByDiagonalizationPartIV §1.1 |
| §4 | 2.1 | same: the cost clause points to 1.3 for the packet cost |
| §7 | 3.2 | same: the *Needs:* line gains NoPatchRuleByDiagonalization §3.4 |
| §8 | 3.3 | same: route steps 2 and 3 point to 1.3 |
| §9 | 3.4 | same: the *Needs:* line gains NoPatchRuleByDiagonalization §3.1 |
| §10 | 4.1 | cited: NoPatchRuleByDiagonalization §5.2 (as before); the *Needs:* line gains §§1.1 and 3.2, the latter being the filed need "Part I §6(c)"; the Check "Thresholds" gains one sentence |
