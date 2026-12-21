# FIX-DESIGN-NoPatchRuleByDiagonalization~2

Repair of the design of NoPatchRuleByDiagonalization after the review REV-DESIGN-NoPatchRuleByDiagonalization (four P2 findings, one small correction, no format notes). Files changed: `packages/NoPatchRuleByDiagonalization/design/README.md` and `packages/NoPatchRuleByDiagonalization/design/plan.json`. `sources.toml` is unchanged, since every locator added is in OAI26lib, the key the manifest already has. All four findings were verified against the cached OAI26lib modules at commit 25d68c0, against the filed text and against the suppliers at their open heads (ArithmeticTensorPricesPartII at #6991, PlanarPricesInPositiveCharacteristic at #7654). All four hold and all were applied.

## F01 (P2) — applied

Verified: at a = b = c = 0, d = 1 the sockets are (0,0), (0,0), (0,0), (1,1). Dart 3 must be fixed, and any involution of {0, 1, 2} realises the rest: the identity, (0 1), (0 2) and (1 2), four realisations. The source states uniqueness only for injective sockets (OAI26lib D/GrammarSocket.lean, Map.Match.unique; extraction lines 245–257).

3.3 Check "One realisation": "(a,b),(b,a),(c,c),(d,d), c ≠ d" → "…, a ≠ b and c ≠ d". The four sockets are then distinct, so the only realisation is (0 1). A new Check, "Coincident keys", records the four-realisation instance as a negative control. In plan.json 3.3, the test `one_realisation` is corrected and `coincident_keys` added. Pattern search: the "Two realisations" and "Unbalanced" Checks were re-evaluated and are true as written.

## F02 (P2) — applied

Verified: OAI26lib D/PatchLocal.lean has `LocalRule.wt : state → ℤ` and puts `|wt| ≤ 1` in `LocalRule.Small` (extraction lines 29–43). Filed §6(a) is the same. ArithmeticTensorPricesPartII §8.1 puts weights in {−1, 0, 1} into the rule itself.

3.2 used to say that its rules, partition functions and patches "are those of AP2 §8.1". It now defines local rules with integer weights, smallness including the weight bound, partition functions, patches and pieces. It says that AP2's rules are the instances with weights in {−1, 0, 1}, and that PP §2.3's pieces are the pieces whose rules are such. The Comparison paragraph is sharpened, and a new Check covers the weight-2 rule (closed partition function 2, small at no width). The same change was made to slabs in 3.4, to decks in 3.3 (which cite the rules of 3.2), to Conventions, to the Layer 3 introduction, to Scope and to the supplier contracts, and to plan.json 3.2 (statement, prerequisites, the test `rule_not_small`). PR_φ and CP_φ do not change: they quantify only over small rules.

## F03 (P2) — applied

Verified: OAI26lib D/GrammarKnit.lean declares `Knit (b : ℕ) (D : Type)`, `Kit` and `CostGate (D : Type)` over any type D (extraction lines 34–52 and 154–177). Finiteness of configurations comes from `Knit.Valid.nodup` and its Fintype instance (lines 119–128). Filed §7(b)–(d) use "a set Δ", and only §7(f) (compression) makes it finite.

- 3.3 now defines a kit on b ≥ 1 terminals over a set Δ, finite or not, and says that AP2's kits are the kits over a finite Δ. Decks: "over a finite set Δ" → "over a set Δ".
- 3.4 takes configurations, costs and cost gates "read with Δ any set". It adds the statement that the bundle sum is finite (no repeated record in a configuration, hence at most 2^k configurations), with its route, and the Check "An infinite Δ" (the kit over ℕ without records). The Comparison keeps finite Δ in compressions.
- plan.json: 3.3 hypothesis, 3.4 hypotheses and statement, the API `Knit.Valid.nodup`, the test `infinite_delta`, prerequisites.

## F04 (P2) — applied

Verified: OAI26lib D/Disk.lean `Panel` is defined for every b (extraction lines 79–84), and so is filed §4(c). PP §2.2 opens with "For b ≥ 1". The design's 4.1 Check "b ≥ 1 in (PC)" relied on a nonempty panel with no terminal, which PP's definition does not supply.

2.1 now defines panels with b terminals for every b ∈ ℕ, and says that for b ≥ 1 these are PP §2.2's. It adds the Check "A panel without terminals" (one vertex, four stubs, b = 0). The 4.1 Check now points to that panel. Kits (3.3) and slabs (3.4) cite panels from 2.1. Conventions, Layer 2 Examples, Scope ("panels with b ≥ 1 terminals" for PP) and the supplier contracts were updated, and so were plan.json 2.1 (statement, hypothesis, the test `panel_no_terminal`), the 4.1 test and the suppliers' "what".

## Small corrections

- C01 applied, in slightly different words. In Conventions, "Every definition of D takes the flavour as a parameter" → "The definitions of D that carry values or nearness take the flavour as a parameter; the scales, port maps, local rules and kits beneath them do not." Verified: D/Scale.lean `Scale` (lines 39–46), D/Map.lean `Map` (lines 35–37), D/PatchLocal.lean and D/GrammarKnit.lean `Knit`/`Kit` have no flavour parameter. `Soup.val`, `Host.val` (D/Soup.lean, `cash` at lines 118 and 203), `PatchRule` (D/PatchSpec.lean line 80) and `bundleValue` have one.

## Adversarial pass on the changed and added statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 panel, every b | one vertex, four stubs, b = 0; same vertex, b = 1 with terminal 0; empty map, b = 0 and b = 1 | b = 0: u(d) = −u(d) at the four stubs gives u = 0, total area 0 = area([]) = 0, connected, so a panel. b = 1: stubs 1–3 force u = 0 there and the vertex sum forces u(v,0) = 0, so both sides are 0, a panel. Empty map: b = 0 connected and a disk along [], a panel; b = 1 has no vertex for terminal 0, not a panel | definition determines the object; PP's b ≥ 1 is the wrong variant, separated by the b = 0 instance | Check added |
| 4.1 Check b ≥ 1 in (PC) | b = 0, M = 1, the one-vertex panel | first clause: exactly 1 passing labelling; last clause: 0 on a nonempty map with no terminal 0; 1 ≠ 0 | true, now with the panel it needs | pointer to 2.1 |
| 3.2 local rule, Z | one state, weight 2, messages (0,0); weight −1 (existing); empty state set | Z_closed = 2 and the rule is small at no width since 2 ∉ {−1,0,1}; Z = −1, small at width 0 (1 ≤ 2^0, 0 < 1); empty states give Z = 0 (empty sum) | AP2's weight-bounded rule is the wrong variant, separated | Check added |
| 3.2 PR_φ unchanged | patches with rules small at w | small ⇒ weights in {−1,0,1} ⇒ the same patches and pieces as AP2 | the statement is invariant | none |
| 3.3 kit over a set Δ | Δ = ℕ, b = 1, no record; Δ = ∅ | assembly condition vacuous (no placement on a nonempty set), 0 configurations, bundle value 0 for τ = 0, g = l = 0; Δ = ∅ admits no gate (τ ∈ Δ), so no bundle value | consistent; only compression asks Δ finite | Check added |
| 3.4 finiteness of bundle sum | kit with records r₀ (terminal 0) and r₁ (no terminal); multiset {r₀, r₁, r₁} | balanced ⇒ realised (3.3(a)(i)); one root ⇒ assembly ⇒ injective sockets; the two copies of r₁ put equal sockets at their darts (·,0), contradiction; so configurations ⊆ subsets, ≤ 2^2 = 4 | true | statement and route added |
| 3.3 F01 one realisation | a=0,b=1,c=2,d=3; a=b=c=0,d=1 | distinct sockets give 1 involution, (0 1); coincident keys give 4: id, (01), (02), (12), each fixing 3 | corrected Check true; negative control computed | Check corrected and added |
| 3.3 "Two realisations" | a=1,b=2,c=3; a=b=c | (0 1) with 2, 3 stubs and (0 1)(2 3) both realise it; with a=b=c more exist, and "realised by both" still holds | true | none |
| 3.4 slab within width w is AP2's slab | one-vertex slab, weights 1, −1, bits 0, 1, terminal 0 | small at width 1 (2 ≤ 2^1 states, 0 < 2, weights in {−1,1}); S(0) = 1, S(1) = −1 | true | (2.1) cited in the Check |
| 3.4 CP_φ unchanged | compression Δ with #Δ ≤ B(1); slabs within width B(t) | Δ finite and rules small, so the objects are AP2's | invariant | Comparison sharpened |
| C01 sentence | Scale, Map, LocalRule, Knit vs Soup.val, PatchRule, bundleValue | no flavour vs flavour present (lines cited above) | true | applied |

The changed sections cite these supplier sections. ArithmeticTensorPricesPartII §8.1 (at #6991) states the restricted rules, kits over a finite Δ, cost gates, slabs and compression that the new text calls the instances. PlanarPricesInPositiveCharacteristic §2.2 (at #7654) states panels for b ≥ 1, and its §2.3 states pieces with the rules of AP2. Each citation was read at its head.

## Ownership

The widened carriers (local rules with integer weights, kits and cost gates over any set Δ, panels with no terminal) were searched by object in the roadmaps on main, at the open heads (`roadmaps grep` for "panel with b terminals", "local rule", "cost gate", "kit on b") and in the board packages. The only owners of these objects are ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2, which state the restricted versions. Both are still pull requests. The widened versions are what filed §§4(c), 6(a) and 7(b)–(e) ask this roadmap to state, so they are stated here, in their sections, and identified with the suppliers' versions on the restricted carriers. No supplier addition is needed and none is declared (`gaps` stays empty). The search covered main and every open roadmap head in the index (414 pull requests, which include the 69 listed for this job). No other roadmap states these objects.

## Checks

Dependency check:

```text
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 241 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (lead check): no cross-roadmap citation and no Lean name found nowhere.

Lean: this design lane has no `Suggested.lean`, so no `#check` comparison was run. Nothing was elaborated.

## For the maintainer

- New intra-roadmap needs: 3.3 now needs 2.1 and 3.2, and 3.4 needs 2.1, 3.2 and 3.3. The section check finds no cycle.
- No section id changed and no name other roadmaps cite was renamed. The Downstream consumers and the later Parts see the same section numbers.
- The plan's API gains `Knit.Valid.nodup` (3.4) and four tests. This is a design: no Lean names are declared yet.
- The review's "For the human reviewers" note (the Apache-2.0 licence of OAI26lib) is for the humans and led to no change.

## Beyond the filed text

- 3.4: the statement that the sum defining a bundle value is finite (a configuration has no repeated record; at most 2^k configurations), with its route.
- 3.4: the statement that a slab within some size and width is a slab of ArithmeticTensorPricesPartII §8.1.
- Checks: "A panel without terminals" (2.1), "A rule that is not small" (3.2), "Coincident keys" (3.3), "An infinite Δ" (3.4).

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4(c) panels | 2.1 (definition for every b ∈ ℕ); PlanarPricesInPositiveCharacteristic §2.2 for b ≥ 1 | reworded (before: cited from PP §2.2, which covers only b ≥ 1; now carried as filed) |
| §6(a)–(b) local rules, partition functions, patches, pieces | 3.2 | reworded (before: cited from AP2 §8.1, PP §2.3 with weights in {−1,0,1}; now integer weights as filed, the restricted ones cited as instances) |
| §7(b)–(d) kits, cost gates, decks | 3.3, 3.4 | reworded (before: over a finite Δ; now over any set Δ as filed, finite in compression §7(f)) |
| §7(e) slabs | 3.4 | reworded (panel of 2.1 with rules of 3.2, as filed) |
| §7(a) sockets | 3.3 | same (only an added Check changed) |
