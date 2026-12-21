# FIX-DESIGN-NoPatchRuleByDiagonalization~3

Repair of the design of NoPatchRuleByDiagonalization after the review REV-DESIGN-NoPatchRuleByDiagonalization~2. That review has one finding (F01, P2), four small corrections (C01–C04) and one format note (N01). Files changed: `packages/NoPatchRuleByDiagonalization/design/README.md` and `packages/NoPatchRuleByDiagonalization/design/plan.json`. `sources.toml` is unchanged: no source was added and no locator changed.

The suppliers were read at their open heads: PlanarPricesInPositiveCharacteristic at #7654 and ArithmeticTensorPricesPartII at #6991, both through `roadmaps show`.

## F01 (P2) — applied

Verified. At the head of PlanarPricesInPositiveCharacteristic, the second route to its planar forms does not avoid the diagonal argument:

- Its Conventions ("Two routes") say that 3.3 and Layers 4–6 hold "through either set of library inputs: those of 2.4, or those of ArithmeticTensorPricesPartII §8.1".
- Its 6.3 ("Second route") goes through ArithmeticTensorPricesPartII §9.2(b) and §2.3(b), and says that this route "rests on the inputs of ArithmeticTensorPricesPartII §8.1".
- The needs lines of ArithmeticTensorPricesPartII at #6991 give the chain 9.2 → 9.1 → 8.4 → 8.3(a) → 8.2(c) → 8.1.
- §8.1 states the failure of the two-error crossing rule. Its route assembles that failure from the inputs (a)–(e): the host diagonal, phases A and B and the compression steps, read dyadically. That is the diagonal argument.

So the second route avoids the reading modulo m, not the diagonal argument.

Change (Downstream consumers, third bullet): "a second route to these forms that avoids the diagonal argument" → "a second route to these forms, which does not use the reading modulo m and rests instead on ArithmeticTensorPricesPartII §8.1, the diagonal argument in the dyadic reading with its inputs".

Pattern search: no other sentence in the README or plan.json says that a route avoids, bypasses or does not need the diagonal argument. The Summary's "reaches these two modulo a prime, through the planar input" stays true: that is the written route.

## Small corrections and the format note

- **C01 — applied.** PlanarPricesInPositiveCharacteristic §2.1 at #7654 has two API statements. The first says that host and soup values are integers in the residue reading; the second says that nearness modulo m composes.
  - 1.2 now says that the API of §2.1 states (b)(i) in the reading modulo m.
  - 3.1(b) now says "they are integers, as the API of that section states".
  - The same clause was added to the §2.1 bullet of Scope and ownership, to the §2.1 supplier contract, and to plan.json 1.2 and 3.1.
- **C02 — applied.** The Check "Why s > 0" of 3.2 now confines its conclusion to the dyadic reading and adds the residue case. The empty map with exponent 0 is a piece for 0 legs (2.1(c)). A closed partition function Z is congruent modulo m to the sum of r such pieces, where r < m is the least nonnegative residue of Z, and r ≤ 2^(2w) for all large w. The plan.json test `no_legs_false` was changed with it.
- **C03 — applied.** Verified: no roadmap named NoPatchRuleByDiagonalizationPartII…PartX is on main, in the index of open pull requests, or among the board's packages. Conventions, "Routes and named statements", now ends with one sentence. It says that Parts II–X are planned as roadmaps of their own, and that "Part N" names the part that is to write a route. It says that nothing here presupposes those parts: each class is one of the cited supplier statements, and each input follows from them in each reading (4.1, 4.3(a)). The sentences that name a part for each statement stay.
  - The sentence says "class" and "input", not "named statement". PA_φ and PB_φ are defined in Layer 4 too, and they do not follow from the suppliers: 5.1(a) shows that HD_φ, PA_φ and PB_φ cannot all hold.
- **C04 — applied.** Conventions, "Formal statements": the commitment to restate the supplier definitions in the Lean file was removed. The bullet now says that the companion file states each headline that is statable at the pins with a few simple definitions, and names each other headline with the carrier it lacks there.
- **N01 — applied.** The first sentence of the Summary (two semicolons) is now two sentences. The first names the two statements of DivisorClassesOnSurfacesOverFiniteFields. The second names both routes, modulo a prime and dyadic, and the three other end-goal roadmaps. The content is unchanged, and every end goal and route still comes in the first two sentences, as the Summary of a supplier roadmap requires.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| F01 sentence: the second route rests on ArithmeticTensorPricesPartII §8.1 | 6.3 and 3.3 second routes of PlanarPricesInPositiveCharacteristic at #7654 | 6.3 uses ATP2 §§9.2(b), 2.3(b) and ArithmeticTensorPrices §9.3. 9.2 needs 9.1; 9.1 needs 8.4; 8.4 needs 8.3(a); 8.3 needs 8.2(c); 8.2 needs 8.1. No statement of its 2.4 is used | true; the old wording is false | applied |
| 1.2 clause: the API of PP §2.1 is (b)(i) modulo m | modulo 3, u = 7, u′ = 1, u″ = 1.2, ε = 0, δ = 1/4 | abs(7 − 1 − 3·2) = 0; abs(1 − 1.2) = 0.2 ≤ 1/4; abs(7 − 1.2 − 3·2) = 0.2 ≤ 0 + 1/4 | true | applied |
| 3.1(b) clause: values modulo m are integers | modulo m: host F integer-valued; soup weights in {−1, 0, 1}. Dyadic: pin counts C₀ = 0, C₁ = 1 | modulo m: F_φ = C₀ is a sum of products of integers, and S_φ = c₀ is a signed count, so both are integers. Dyadic: F_φ = 1/2, not an integer, so the clause is right to be limited to m | true | applied |
| 3.2 Check, dyadic case | one vertex, four stubs, weight −1, Z = −1 | Σ_j 2^(e_j)·1 is 0 for an empty J and > 0 otherwise; never −1 | true | wording only |
| 3.2 Check, residue case | Z = −1 with m = 2, 3, 5; Z = 0 | m = 2: r = 1, 1 ≡ −1, 1 ≤ 2^0. m = 3: r = 2 ≤ 2^2 at w = 1. m = 5: r = 4 ≤ 2^2 at w = 1. Z = 0: r = 0, the empty family. Exponent bound −Lw ≤ 0 ≤ (H + M)w; width bounds vacuous with no vertex | true; s > 0 is not forced modulo m | added |
| C03 sentence: the classes are, and the inputs follow from, the supplier statements | (CS) against PP §2.2(e); (I3_φ) modulo m against PP §2.4 (d_m); HD_φ dyadic against ATP2 §8.1(a); PA_φ | (CS) is the same statement. (d_m) with no class hypothesis implies (I3_φ), which has (SR) and (MS) as hypotheses. HD_φ = ATP2 §8.1(a) (4.2(a)). PA_φ follows from nothing: with HD_φ and PB_φ it is refuted by 5.1(a) | true for classes and inputs; false for "every named statement" | sentence restricted to classes and inputs |
| N01 Summary | filed "Why it matters for the library" | end goals: H²(1) spanned by line-bundle classes, finite Ш with the formula (DivisorClassesOnSurfacesOverFiniteFields), and the zeros, rank and Ш statements of the three named roadmaps. Routes: modulo a prime through the planar input, dyadic through ArithmeticTensorProductFormula | same as filed | reworded |

Lean: this design lane has no `Suggested.lean`. No `#check` comparison was run, and nothing was elaborated.

## Checks

Dependency check:

```text
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 248 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (a lead check): no cross-roadmap citation and no Lean name is found nowhere.

No gate failures were listed for this round.

## For the maintainer

- No section id, layer or name changed, and no `*Needs:*` line changed. The changes are confined to:
  - the Summary's first two sentences;
  - two Conventions bullets;
  - one clause each in 1.2 and 3.1(b);
  - one Check in 3.2;
  - one Downstream sentence;
  - the §2.1 entries of Scope and of the supplier contracts.
- No supplier addition is needed or declared (`gaps` stays empty).
- Ownership: nothing new is owned. The added clauses cite PlanarPricesInPositiveCharacteristic §2.1 for statements it already proves.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Why it matters for the library (end goal) | Summary, first two sentences | reworded (N01); same end goals and routes |
| §1 nearness | 1.2 | same; a clause added: the API of PlanarPricesInPositiveCharacteristic §2.1 states (b)(i) modulo m |
| §5 soups and hosts | 3.1(b) | same; a clause added: values modulo m are integers, as that API states |
| §6 local rules, patch rule | 3.2, Check "Why s > 0" | same statement; the Check's conclusion is limited to the dyadic reading, and the residue case is added |
| §§9–11 statuses ("Named statement; route: Part N") | Conventions, 4.1, 4.3 | same; one sentence added on the Parts |

## Beyond the filed text

- The residue case of the Check "Why s > 0" (3.2).
- The Conventions sentence saying that Parts II–X are planned roadmaps of their own and that nothing here presupposes them.
- The clauses citing the API of PlanarPricesInPositiveCharacteristic §2.1 (1.2, 3.1(b), Scope, supplier contracts).
- The corrected sentence on the second route of PlanarPricesInPositiveCharacteristic (Downstream consumers).

## Doubts about the filed text

None.
