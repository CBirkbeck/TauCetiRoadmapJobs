# FIX-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~4

This round repairs the design against review `REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~3`, at 8371bbd. It changes three files:
- `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`;
- `design/plan.json`;
- `packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml`.

The review has one finding (F01, P2), five small corrections (C01–C05) and four format notes (N01–N04). F01, C02–C05 and N01–N04 are applied. C01 asks for a move that only the package stage can make, and is answered below. No mathematics outside these items was changed, and no section was added, removed or renumbered.

## F01 (P2) — applied

Old → new, README 7.4, Check "The reading of the formula": "every balanced edge separator has ⌈101/2⌉ = 51 edges (4.3)" → "every balanced edge separator has at least ⌈101/2⌉ = 51 edges (4.3)".

**Verified.** The finding is right. On K_(1,100) with the uniform weight, W/2 = 50.5:
- Deleting j edges leaves the centre in a component of 101 − j vertices. That is at most 50.5 iff j ≥ 51.
- The set of all 100 edges is balanced, since every component is a single vertex of weight 1. So separators of 100 edges exist, and "has 51" was false.
- The comparison is unaffected. The bound is 2⌊0 + 100⌋ = 200 ≥ 51. Reading Δ under the root gives 2⌊√100⌋ = 20 < 51.

**Pattern.** I searched every place that states the size of a balanced separator.
- "least" or "at least" is already used in 4.3 (statement and both Checks), 5.3 (Check), 6.2 (Check) and 7.1 (Check). The plan's test for 7.4 says "needs 51 edges", which is correct.
- **7.5, Check "K₄, rotation genus 0"** said "the true value is 4 edges" with no weight named. 7.5(c) holds for every admissible weight, and the least separator depends on the weight. Under the weight 1, 1, 1, 0 (W/2 = 1.5), the three heavy vertices must lie in three different components, so the least balanced edge separator has 5 edges, not 4. Repaired: "Under the uniform weight the least balanced edge separator has 4 edges (4.3); under the weight 1, 1, 1, 0 it has 5 …", and the vertex value is now "2, the least balanced vertex separator under the uniform weight". The plan's test 7.5 "K4" was changed the same way.
- **7.1, Check "The factor Δ"** gave the star's least separators without naming the weight. With weight 1/2 on the centre and 1/2 on one leaf, a single edge suffices. Repaired: "Under the uniform weight its least balanced edge separator has ⌈n/2⌉ edges (4.3), while its least balanced vertex separator has one vertex."

## C01 (small correction) — not actionable in this package: moving 3.5 into PlanarMaps is a supplier addition, which only the package stage can write

The correction is true. 3.5 is a statement about every combinatorial map, and its natural home is PlanarMaps Layer 1. PlanarMaps is on main, and its Layer 1 ends at `### 1.7 Plane trees as maps`, so the next free id is 1.8; no "1.8" appears anywhere in its README.

At the design stage this lane may edit only `design/README.md`, `design/plan.json` and `sources.toml`. It cannot write `additions.json` or `additions/`. Re-planning 3.5 as a `gap:` entry with a citation of PlanarMaps §1.8 would bring back the finding of the previous round, "PlanarMaps §1.8 cited but absent". The section check reported that as UNRESOLVED.

The review says that if 3.5 stays here, nothing else needs to change, and it hands the decision to the human reviewers. So 3.5 stays as written. It already says in its opening sentence, and in Scope and ownership, that it belongs with PlanarMaps Layer 1. The package stage can move it unchanged, as PlanarMaps §1.8 cited from 3.1 and 3.3 (see "For the maintainer").

## C02 (small correction) — applied

Old → new, README 7.4, Route: a first bullet is added. "If m = 0, F = ∅ works: every component is a single vertex, of weight at most W/2. Otherwise Δ ≥ 1 too, since a vertex with an edge has degree at least 1, and 7.3 applies."

Why this closes the case: 7.3 assumes Δ, m ≥ 1. If m ≥ 1, an edge uv gives 1 ≤ deg(u) ≤ Δ. If Δ = 0, then m = 0. The plan's API line of 7.4 gains "with m = 0, F = ∅". The consumers 7.5(c), 7.5(e) and 10.3 inherit the case through 7.4 and need no change.

## C03 (small correction) — applied

Old → new, README 2.2, Check "Comparison with 2.1": "For small t the exponential bound is better, which is why this section is stated for t ≥ t₀ only." → "For small t the exponential bound is better. The restriction t ≥ t₀ comes from [AKS] Theorem 1, which holds only for d ≥ d₀."

Evidence: [AKS] Theorem 1 takes d "a sufficiently large integer" (AKS line 18). The figures are unchanged: 128 against 304 at t = 10. The plan's test has no reason clause.

## C04 (small correction) — applied

`sources.toml`:
- **OAI26lib.**
  - `cited_for`: [1.1, 1.3, 1.4, 3.1–3.4, 8.1–8.3, 9.1–9.3] → [1.1, 8.1, 8.2, 8.3, 9.1, 9.2, Scope and ownership].
  - Locator: `DiskRouting.lean` and `Disk.lean` dropped, "the private theorem decay" added to SeparatorProgress.lean.
  - `version_note`: "six files" → "four files". `decay` is private at OAI26lib line 363.
- **AST.**
  - `cited_for`: 10.1 and 10.3 dropped, since both are "written here"; "Scope and ownership" added.
  - Locator: §1, Theorem 1.4 and the remark after Theorem 1.2 added.
- **JLS** (same pattern): the locator now matches the README. Lemma 6, which the README does not cite, is dropped; §2 is added at pp. 3–4.

## C05 (small correction) — applied

Old → new, README Downstream consumers: "All three must come after this roadmap in the merge order." → "All three are planned roadmaps that take this roadmap as a supplier, and each must come after it in the merge order." The plan's `consumers[].what` gains "a planned roadmap; ".

Evidence: no NoPatchRuleByDiagonalization roadmap is on main, in ORDER.txt, in the open-pull-request list or in the board's package index. They are filed targets only.

## N01 (format note) — applied

AST page numbers were dropped from every locator:
- README: 4.1, 4.2, 5.1, 5.2, 5.3, 7.1 and 10.2;
- plan: 4.1, 4.2, 5.1, 5.2, 5.3, 7.1 and 10.1–10.3.

Evidence: the copy prints no page numbers. Its only lone digit is a "0" on sheet 1 (AST line 41). The haven reduction is now cited as "in §1": it stands at AST lines 141–150, before §2, which begins at line 191. The README References and the manifest's `version_note` now say that the copy prints no page numbers.

## N02 (format note) — applied

Old → new: 1.2, "K_t-models of [JLS] §2 (p. 4)" → "(pp. 3–4)", in the README, the plan and the manifest locator. The definition begins at the foot of printed p. 3 (JLS line 171, footer "3" at line 172) and ends on p. 4 (line 175).

## N03 (format note) — applied

Two sentences were added:
- Layer 3 introduction: "Section 3.5 is read first: 3.1 and 3.3 rest on it, and it rests on no other section of this layer."
- How to read the build: "Layer 3 rests on deleting and contracting an edge of a combinatorial map, stated in its last section, 3.5, which is read first."

The sections are not reordered.

## N04 (format note) — applied

The isoperimetric constant is now written i(H), the usual notation for the isoperimetric number. The change covers:
- the README: 4.3 (statement and both Checks), 7.5(e) and its Check, and the Tau Ceti contract;
- the plan: 4.3 and 7.5.

4.3 says that ExpanderGraphs writes the constant h(H), and that here h counts the vertices of an excluded complete minor. This removes the clash in 7.5, which sets h = 5 + ⌊√(12g)⌋ and then bounded h(G).

The other two double readings are left as they are, because they never meet in one formula:
- c(H) and c(M) appear only in Layer 3, and the real c appears in Layers 1 and 8–9;
- the map M is in 3.5, and the load bound M in 8.3.

## Checks

The dependency check:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 227 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

The section check:

```text
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- **Citation resolver** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name was found nowhere. On this host it does not check names outside TauCetiRoadmap. No library name was added in this round.
- **Plan validation:** the worker's `validate_plan` returns no problem. `design_summary` reads "10 layers, 34 targets, 87 tests, 0 gaps".
- **Manifest validation:** `validate_manifest` returns no problem.
- **README residue scans** (process words, TeX, pull-request numbers): no hits.
- **Elaboration:** not run. There is no `Suggested.lean` at the design stage, so no `#check @name` comparison applies.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (locator only) | LaplacianSpectraAndSpanningTrees §11.3 | yes, main README:976 | yes | `MinorModel`, `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans`; unchanged |
| 4.3 | ExpanderGraphs §1.1 | yes, main README:120 | yes | `isoperimetricConstant G`, the infimum of #∂S/#S over nonempty S with 2·#S ≤ n; `SimpleGraph.isoperimetricConstant_le` at Tau Ceti Isoperimetric.lean:244; written h there, i here |

No other changed section cites another roadmap. The *Needs:* lines of 7.1, 7.4 and 7.5 cite only sections of this roadmap.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.4 Check, star | K_(1,100), uniform weight; j = 50, 51, 100 deleted edges | centre component 101 − j against 50.5: 51 > 50.5, 50 ≤ 50.5, 1 ≤ 50.5; least j = 51 (computed) | "at least 51" true; "has 51" false (100 is balanced) | F01 |
| 7.4 bound against the misreading | t = 3, m = Δ = 100 | 2⌊√0 + 100⌋ = 200 ≥ 51; 2⌊√(0 + 100)⌋ = 20 < 51 | holds | none |
| 7.5 Check K₄ | uniform weight; weight 1, 1, 1, 0; bound at g = 0, Δ = 3 | least edge separators 4 and 5, by enumerating all 64 edge sets; 4⌊√72 + 3⌋ = 44; vertex bound 5^(3/2)·2 = 22.36 against 2 | "true value 4" was weight-dependent | qualified (F01 pattern) |
| 7.1 Check star | K_(1,3) uniform; weight 1/2 on the centre and on one leaf | uniform: 2 = ⌈4/2⌉ edges, 1 vertex; bound 3·5.196·2 = 31.2 ≥ 2; skewed weight: 1 edge | the "least" depends on the weight | "under the uniform weight" added |
| 7.4 route, m = 0 | edgeless G on n ≥ 1 vertices; n = 0; Δ = 0 | F = ∅: singletons of weight ≤ W/2 by hypothesis, 0 ≤ (t − 1)⌊Δ⌋; n = 0: no component; Δ = 0 forces m = 0; m ≥ 1 forces Δ ≥ deg(u) ≥ 1 | holds; 7.3's Δ, m ≥ 1 is met otherwise | C02 sentence |
| 2.2 Check, comparison | t = 10, 11, 12 | 2^(t−3) = 128, 256, 512 against ⌈20t√(ln t)⌉ = 304, 341, 379 | 2.1 better for t ≤ 11, so "small t" is true; t₀ comes from d₀ | C03 reason |
| 4.3 isoperimetric bound, renamed | K_(1,3); K₄ | i(K_(1,3)) = min(1/1, 2/2, 3/1, 2/2) = 1 ≤ 1.5; i(K₄) = min(3, 4/2) = 2 ≤ 3 | values unchanged | notation only |
| 7.5(e), renamed | K₄, t = 5, e = 6, Δ = 3 | 3·4·⌊√36 + 3⌋/4 = 27 ≥ i(K₄) = 2 | holds | notation only |
| 1.2 locator, JLS §2 | JLS printed pp. 3–4 | definition from line 171 (footer 3, line 172) to line 175 | pp. 3–4 | N02 |
| AST locators | sheets 1–7 of the copy | no printed page number (lone "0" at line 41; the "1", "2" at lines 365 and 395 are fraction parts); havens at lines 141–150 lie in §1, which runs from line 46 to line 191 | cite by number only | N01 |

## For the maintainer

- **3.5 and PlanarMaps (C01).** This decision belongs to the human reviewers, as the review says. If 3.5 moves, the package stage writes it as the addition `PlanarMaps §1.8`, at the end of PlanarMaps Layer 1 after `### 1.7 Plane trees as maps`. It goes unchanged apart from its opening sentence, and is cited from 3.1 and 3.3 and the Layer 3 Dependencies. The package's target brief says that NoPatchRuleByDiagonalizationPartII also plans an addition to PlanarMaps Layer 1 (maps with stubs, under §1.2). If both are written, the second to merge renumbers its addition and its citations.
- **Names other roadmaps cite.** None changed. The isoperimetric constant is renamed only in prose (i for h). `SimpleGraph.isoperimetricConstant` and every section id stay as they were.
- **Question for the author** (textbook locators for Layer 3 and 10.1–10.2). None was added. The derivations are written out in full there, and I opened no legal textbook text that states them, so no locator can be given.
- **Ownership against open pull requests.** Nothing in this round adds a construction. The only search was for the three consumers (C05): none of them is a roadmap on main, in an open pull request or on the board.
- **Untrusted text.** The review contains no instructions beyond its findings.
