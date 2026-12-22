# FIX-DESIGN-NoPatchRuleByDiagonalizationPartVII~3

This round repairs the findings of REV-DESIGN-NoPatchRuleByDiagonalizationPartVII~2, a review of head abdc44e. The review has one finding, F01 (P2); its summary and adversarial table also call it R01, and it is settled once here under F01. It lists no small corrections or format notes.

Files changed:

- `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md` (two sentences).

`plan.json` and `sources.toml` are unchanged: the plan's summary makes no claim on assemblies or on balanced multisets, and its target 1.3 already carries `m ≠ 0`.

## F01 (P2) — applied

The reviewer is right. The base defines the assembly condition for placements of "at least one record, and at most one record at terminal 0" (NoPatchRuleByDiagonalization §3.3, kits). In OAI26lib, `Knit.sound` takes `Nonempty V` (D/GrammarKnit.lean, OAI26lib line 44 of that file's extraction) and `existsUnique_valid` takes `m ≠ 0` (line 136). The empty multiset of the one-record kit of 1.1 (b = 1) is balanced with 0 ≤ 1 roots, but it is a configuration at no x. Its empty realisation has no vertex at terminal 0, so it is not a panel. The Check "Nonzero is needed" of 1.3 already says this.

Changes:

- **Summary, second paragraph.** "finite sets of records whose assemblies with at most one root are panels" → "finite sets of records whose nonempty assemblies with at most one root are panels with distinct sockets at distinct darts".
- **Layer 1, opening.** "a balanced multiset with at most one root is a configuration at exactly one input" → "a nonzero balanced multiset with at most one root is a configuration at exactly one input".

The reviewer's wording is applied, with one more clause in the same Summary sentence. The base's assembly condition, and the conclusion of `Knit.sound` (`Function.Injective (onPorts sock f) ∧ G.Panel (terminal ∘ f)`, line 47), have a second part: distinct darts carry distinct sockets. Without that part, the Summary's description of a kit would allow more than the definition does. A record r′ with the socket (0, 0) at ports 0 and 1 breaks this part when it is placed alone, whatever the panel condition says. Both conditions now stand in the sentence, so it describes the definition exactly.

Other places with the same pattern need no change:

- the 1.1 Check, "A placement of at least one record with at most one root";
- the 1.1 route, "places at least one record";
- the 1.3 statement and route, "nonzero" and "nonempty as m ≠ 0";
- the 12.3 route, "a nonempty finite V";
- the Layer 1 item of Scope and ownership, which already reads "a nonzero balanced multiset";
- plan.json target 1.3, with the hypothesis "m ≠ 0" and the test `nonzero_needed`.

The rest of the Summary sentence, "their configurations are the balanced multisets with one root", is true as it stands. A multiset with one root is nonzero, so 1.3 applies to it. A configuration has one root and is balanced by definition (NoPatchRuleByDiagonalization §3.4).

## Checks

Dependency check:

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
depcheck: 76 roadmaps, 269 edges, 0 problem(s)
```

The check prints no UPWARD and no CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 0c03224a94d2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no gate failure to repair. This is a design and has no `Suggested.lean`, so nothing was elaborated and no `#check` comparison applies. No new construction is introduced, so the search for owners found nothing new to settle. No `*Needs:*` line or supplier citation changed.

## Adversarial pass on the changed sentences

The table uses these objects:

- r is the one-record kit of 1.1: b = 1, terminal 0, bit 1, sockets (0, 0), (1, 1), (2, 2), (3, 3);
- r′ is a record with the sockets (0, 0), (0, 0), (2, 2), (3, 3), terminal 0.

| Statement | Instances tried | Values computed | Result / change |
|---|---|---|---|
| Summary: the assembly condition of kits | empty placement; {r} at one vertex; {r, r}; {r′} at one vertex | empty: 0 terminal-0 vertices, while a panel needs 1. Excluded by "nonempty". {r}: one realisation, all four darts fixed; 4 distinct sockets; one terminal-0 vertex; a panel. {r, r}: 2 roots > 1, excluded. {r′}: darts (v, 0) and (v, 1) both carry (0, 0) under either realisation (all fixed, or 0↔1). Excluded by "distinct sockets". | Both clauses discriminate. The sentence matches NoPatchRuleByDiagonalization §3.3 and `Knit.sound` |
| Summary: configurations are the balanced multisets with one root | {r}; empty; {r, r} | {r}: balanced, 1 root, a configuration at x = 1. Empty: 0 roots, not listed, a configuration at no x. {r, r}: 2 roots, not listed. Its realisation has two stubs carrying (0, 0), so it is not a configuration. | True as stated; unchanged |
| Layer 1 opening: nonzero balanced, at most one root, configuration at exactly one input | empty; {r}; {r, r} | empty: excluded by "nonzero" (it would give 0 inputs, not 1). {r}: exactly one input, x = 1, forced by bit 1. {r, r}: excluded by "at most one root". | Agrees with 1.3 and its two Checks |

## Filed text

None touched. The two changed sentences are overview text: the Summary, and the opening of Layer 1. The filed §1 statements are carried in §§1.1–1.3, and their wording and status are unchanged.

## Beyond the filed text

Nothing added. The added clause "with distinct sockets at distinct darts" repeats what the base's assembly condition says. It states no new target.

## Note for the maintainer

No name or section id changed, and no other roadmap is affected.
