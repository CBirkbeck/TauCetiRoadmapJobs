# FIX-RT-NoPatchRuleByDiagonalizationPartIX~2: repair of red-team round 2

Both passes accept the roadmap and raise no finding (no R or F). Pass a raises one small correction (C07) and one format note (N04). Pass b raises two small corrections (C01, C02) and three format notes (N01–N03). Two pairs overlap: a/C07 with b/C02, and a/N04 with b/N02. Each pair is settled once below. All items are applied and none is disputed.

Files edited:
- `packages/NoPatchRuleByDiagonalizationPartIX/README.md`
- the module docstring of `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`

No declaration, Lean name, section id or target changed.

## RT-NoPatchRuleByDiagonalizationPartIX~2a/C07, RT-NoPatchRuleByDiagonalizationPartIX~2b/C02 (small correction) — applied

Opening of Layer 5:
- Old: "A loom (NoPatchRuleByDiagonalization §3.5) sums over multisets of labels that can be woven into some map."
- New: "The value of a loom at an input (NoPatchRuleByDiagonalization §3.5) adds one weighted term for each multiset of labels that passes the loom's checks there and labels some port map on which the loom's test holds at every vertex."

The new sentence uses the term "passes the checks" exactly as 5.1 defines it. Checked against §3.5 at head 665c444:
- valid = weavable + the four check clauses;
- the value is the sum of ω_φ(Σ exponent)·Π weight over the valid multisets.

The old clause also omitted the checks, as pass a notes. Pattern: the Summary already carries the repaired wording (round 1), and no other sentence of the README describes a loom value in the library's words.

## RT-NoPatchRuleByDiagonalizationPartIX~2a/N04, RT-NoPatchRuleByDiagonalizationPartIX~2b/N02 (format note) — applied

Module docstring of `Suggested.lean`: "…, looms and phase A), of PlanarPricesInPositiveCharacteristic §2.2 (…)" → "…, looms and phase A) and of PlanarPricesInPositiveCharacteristic §2.2 (…)". Only the docstring changed.

## RT-NoPatchRuleByDiagonalizationPartIX~2b/C01 (small correction) — applied

Needs lines, the Dependencies paragraphs of Layers 2, 5, 7 and 10, and the base contract:
- (a) 7.1: "NoPatchRuleByDiagonalization Layer 2" added.
- (b) 5.4: "§§2.3, 3.3 and 3.5" → "§§2.3, 3.1, 3.3 and 3.5". 10.1: "§4.1" → "§§3.1 and 4.1".
- (c) 2.1: "1.1" added.
- Contract: "§3.1: wirings, pin counts, and the values of soups and hosts in a reading (5.4, 6.1, 8.2, 10.1)".

Verified at head 665c444 of NoPatchRuleByDiagonalization:
- The opening of its Layer 2 defines the induced map on U ⊆ V: partners in U are kept, and darts whose partner leaves U become stubs. 7.1 uses exactly this for G_p.
- Its §3.1 defines S_φ(x) = Σ_μ ω_φ(e(μ))·Π weight and F_φ for both readings. 5.4(ii) and 10.1 state equalities of these values.
- "Accessible at grade n" is defined in 1.1, which needs suppliers only. So 2.1 → 1.1 adds no cycle, and 2.2 and 3.1 already reach 1.1.
- The filed text agrees: filed §2 needs "§1", and filed §7 needs "Part I §4", the port maps with induced maps.

Pattern repairs that follow from the same change:
- The base contract entry "Layer 2 and §2.3" now names connectedness and induced maps, and the use "Layer 2 also in 7.1".
- Under Conventions, "Maps and certificates" now lists induced maps among the notions of that opening.
- The Scope line now reads "port maps, their induced maps and cuts (Layer 2, §2.3)".

Pattern search: I scanned every section for the notions whose defining sections C01 names (induced maps; values S_φ, F_φ, A_φ, ℒ_φ; recognised, accessible, informed, query, amount; also environment, sparse, limited, cross). In each case I checked whether the defining section is reachable through the section's needs lines.
- No other section is unreachable.
- 8.3 reaches §3.1 through 8.2, and §3.5 through 6.5.
- 2.2 and 3.1 reach 1.1 through 1.2 and 1.3.
- 5.4 reaches PlanarPricesInPositiveCharacteristic §2.2 through 5.2 and 5.3.
- 7.2 reaches it through 5.1, with "limited" stated by NoPatchRuleByDiagonalizationPartII §5.1(c).
- "query" in 6.1, 6.4, 7.1 and 8.2 is the query of an invocation (6.1), a different notion.

## RT-NoPatchRuleByDiagonalizationPartIX~2b/N01 (format note) — applied

Check of 5.1: "For the one-vertex loom whose test accepts every environment" → "For the loom with one label whose test accepts every environment". The count is unchanged. A port map on one vertex is an involution of its four darts, and there are 1 + 6 + 3 = 10 of them. The one labelling is woven on all ten, so it is not neat.

## RT-NoPatchRuleByDiagonalizationPartIX~2b/N03 (format note) — applied

Common route of Layer 0: "B(1) = 2^T ≥ 2T" → "B(1) = 2^T ≥ T² ≥ 2T". (M7) and (M8) use T² ≤ 2^T, which holds for T ≥ 4. T² ≥ 2T holds for T ≥ 2, so the old fact still follows. Pattern: I reread every route of 0.1–0.5. The other scale facts they use follow from the listed ones and the definitions of §1.3:
- 10^902 + 10 ≤ T and 4096·10^905 + 1 ≤ T, from T > 10^5000;
- B(1) ≤ 2L, from L = B(10^6);
- N·B(z) ≥ 2 and B(1) ≥ 2;
- D = 2^(2L).

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Layer 5 opening, value of a loom | §3.5 of the base (665c444); the loom with no marks; the empty multiset; the loom with one label accepting everything | value = Σ over valid μ of ω_φ(Σ exponent)·Π weight; valid = passes the checks (5.1) + weavable; no marks: no multiset passes the marks clause (N ≥ 1), value 0 = empty sum; empty multiset: weavable (empty map), fails the marks clause at every x; one label, test true: every multiset of that label is weavable (on stubs-only maps of #μ vertices) | sentence agrees with the definition in each case; "checks" as defined in 5.1 | C07/C02 |
| 5.1 Check | port maps on one vertex = involutions of 4 darts | 1 (identity) + C(4,2) = 6 (one pair) + 3 (two pairs) = 10; f woven on all 10, so "G the only map" fails | Check true; "one label" is what is meant | N01 |
| Layer 0 scale facts | T = 4, 5, and T > 10^5000; (M7) and (M8) | T = 4: T² = 16 = 2^4; T = 5: 25 ≤ 32; T ≥ 2: T² ≥ 2T (4 ≥ 4); (M7): 10 + 10^902·T ≤ (10^902 + 10)·T ≤ T² ≤ 2^T ≤ 2^(10^24·T); (M8): 4096·10^905·T + 1 ≤ (4096·10^905 + 1)·T ≤ T² | the listed facts now cover every route of Layer 0 | N03 |
| 2.1 needs 1.1 | the needs graph | 1.1 needs NoPatchRuleByDiagonalization §§1.4 and 4.1 and PlanarPricesInPositiveCharacteristic §2.2 only; no section of Layer 1 needs Layer 2 | no cycle; sections check: 0 findings | C01(c) |
| 5.4(ii), 10.1 need base §3.1 | base §3.1 at 665c444; the dyadic reading and the reading modulo 2 | S_φ(x) = Σ_μ ω_φ(e(μ))·Π weight; dyadic ω(−1) = 1/2, modulo 2 ω(−1) = 0; ArithmeticTensorPricesPartII §8.1 has the dyadic value only | §3.1 is the definer of the values in both readings that these two statements equate | C01(b) |
| 7.1 needs base Layer 2 | opening of base Layer 2 at 665c444; one vertex p with a bridge dart | induced map on V_p keeps partners in V_p and makes the bridge dart a stub; its socket is its own reverse (7.1(i)) | the definition 7.1 uses is that opening | C01(a) |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.4 | NoPatchRuleByDiagonalization §3.1 | yes (head 665c444) | yes | S_φ(x) in every reading, over the multisets valid at x |
| 7.1 | NoPatchRuleByDiagonalization Layer 2 | yes (head 665c444, opening text) | yes | the induced map on U ⊆ V; connectedness by chains of partners |
| 10.1 | NoPatchRuleByDiagonalization §3.1 | yes (head 665c444) | yes | S_φ(x), here A_φ(x), in every reading |

The other items of these needs lines are unchanged. Both passes checked them at the same heads, and so did I for the four sections touched. 2.1 → 1.1 is an id of this roadmap.

## Checks run

- **Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`, run from the content checkout, exits with 0 in 5.9 s.
  - It prints six warnings "declaration uses `sorry`", at lines 748, 753, 773, 900, 908 and 921: the six theorems.
  - It prints no error.
- **Signatures.** I put `#check @name` for all 105 declarations in one scratch file after the file's body, elaborated it once (exit 0, no error), and compared each elaborated type with the worker's record in `signatures.md`. All 105 are identical, since only the module docstring changed. No binder is lost.
- **Dependency check.**

      depcheck: 104 roadmaps, 467 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line for this roadmap.
- **Sections check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
      sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations.** The worker's `roadmaps resolve` found no cross-roadmap citation that resolves nowhere. Its 23 Lean-name leads are all declarations of this roadmap's `Suggested.lean`, and each is among the 105 checked above.

## For the maintainer

- No Lean name changed, no section id changed, and no target was added or removed. NoPatchRuleByDiagonalizationPartX cites §§1.3, 3.3, 4.1 and 11.1 of this roadmap, and these are unaffected.
- The supplier edges this round adds are to NoPatchRuleByDiagonalization only (Layer 2 from 7.1, and §3.1 from 5.4 and 10.1). That roadmap was already a supplier of each of those sections, so no new supplier roadmap appears.
- `additions.json` stays `{"additions": []}`, and `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged. No source was cited anew.
- Ownership against open pull requests: unchanged by this round, which adds no construction. The passes' searches of main, the open heads and the board's packages for the objects of this roadmap stand.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2 (the separator tests in the bit language) | 2.1 | same; the needs of 2.1 now list 1.1, as the filed needs ("§1") do (C01(c)) |
| §5 (regular looms and the soup of a cut) | Layer 5 opening, 5.1, 5.4 | same statements; the opening sentence on loom values is reworded (C07/C02); the Check of 5.1 says "the loom with one label" (N01); 5.4 now needs NoPatchRuleByDiagonalization §3.1 (C01(b)) |
| §7 (weaving) | 7.1 | same; 7.1 now needs NoPatchRuleByDiagonalization Layer 2, the filed "Part I §4" for induced maps (C01(a)) |
| §10 (fast soups from fast regular looms) | 10.1 | same; 10.1 now needs NoPatchRuleByDiagonalization §3.1 (C01(b)) |
| the budget inequalities of §§3, 5 and 8–10 (the scope paragraph) | Layer 0, common route | same inequalities; the list of scale facts names T² ≤ 2^T (N03) |

## Beyond the filed text

Nothing new. The added needs items and contract words are bookkeeping and state nothing new.

## Doubts about the filed text

None new.
