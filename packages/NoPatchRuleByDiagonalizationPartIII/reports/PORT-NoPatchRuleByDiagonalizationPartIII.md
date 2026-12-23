# PORT-NoPatchRuleByDiagonalizationPartIII

- **Branch:** `roadmap/no-patch-rule-by-diagonalization-part-iii`
- **Head commit:** `8427a1f6f2d59d0a7af813b6282c7af017f7f847` ("NoPatchRuleByDiagonalizationPartIII: roadmap (README, Suggested.lean, metadata)"), one commit on `9ca6df2`.
- **Files:** `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md`, `Suggested.lean`, `metadata.toml`. Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII.Suggested`:

```
Build completed successfully (1542 jobs).
```

There are 7 warnings, all `declaration uses `sorry``, at lines 249, 255, 264, 302, 349, 362 and 371. There is no other message.

## Gate

```
gate NoPatchRuleByDiagonalizationPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The first run, before the commit, failed only on `dirty=1` (the folder was not yet committed).

### Dependency check

```
depcheck: 91 roadmaps, 376 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap after all four of its roadmap suppliers.

### Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 9ca6df2325d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

The end goals this roadmap serves are statements made given named inputs:
- for smooth projective schemes of dimension at most 2 over finite fields, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1);
- for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds (DivisorClassesOnSurfacesOverFiniteFields);
- the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

They are reached through the failure of the patch rule, which NoPatchRuleByDiagonalization proves given named classes and inputs: modulo a prime through PlanarPricesInPositiveCharacteristic, and dyadically through ArithmeticTensorProductFormula. This third part writes complete routes for three of those classes: schemes of names and sums (NS), panel certificates (PC) and bounded-scale separators (CS). Each is a certificate of radius one on port maps whose passing labelling is unique.
- Parent labels by depth with least-port ties, subtree totals and preorder numbers give name schemes with at most (M + 2)^5 letters and sum schemes with at most (M + B + 2)^7.
- The disc criterion of NoPatchRuleByDiagonalizationPartII, read at radius one through keys and marks of darts, gives panel certificates with at most (M + b + 2)^126 letters.
- Merging steps on the multigraph of a port map are chosen by a deterministic rule from C quantiles, which has exactly one solution for every C. Each round is certified as a system of 3074 block totals. For 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K, 4096b certified rounds give a separator scheme whose keys form a cut of shrink a and block size K. Taking Q = 2a and b = 8a gives (CS) with K = 1025^(32768a)·(8a + 1).

## Roadmaps this one depends on that are still pull requests

- PlanarPricesInPositiveCharacteristic (§2.2)
- NoPatchRuleByDiagonalization (§§2.1, 2.2, 2.3, 4.1)
- NoPatchRuleByDiagonalizationPartII (§§2.4, 2.5)
- EdgeSeparatorsOfMinorSparseGraphs (§§1.1, 8.1–8.3, 9.1)

All four are earlier in the merge order. No id this README cites is dropped by an open revision (overlaps: none).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the Lean form, so it is ported byte for byte.
- **Headline theorems.** All seven are stated, and the module docstring says every headline is statable at the pins:
  - names and sums: `exists_sumScheme` (2.2) and `exists_nameScheme` (2.3);
  - panels: `exists_panelCertificate` (3.4);
  - iteration of merging steps: `PortMap.isCut_of_mergingSteps` (4.4);
  - the merging rule for every C: `PortMap.existsUnique_followsRule` (5.3(a));
  - the separator: `exists_separatorScheme` (7.3) and the class (CS) with its constants, `exists_separatorScheme_shrink` (7.4).
- **Definitions.** There are 26, each with a real body, and each is needed by a headline:
  - the supplier objects restated because a roadmap file imports no other: port maps, flows, areas, disks, panels, partitions into connected blocks, sparseness, cuts and the four scheme structures;
  - `vol`, `PortMap.wt`, `PortMap.degree`, `PortMap.load` and `PortMap.IsMergingStep`, for 4.4 and 5.3;
  - `below`, `Hit`, `Picked`, `PortMap.Precedes` and `PortMap.FollowsRule`, for 5.3.
- **No padding.** There are no examples and no API lemmas.
- **Not stated.** The panel criterion of 3.2 and 3.3(b) is a step of 3.4 (the accepted review's reading) and stays a README target.
- **Imports.** `#min_imports`, appended for one build with `Mathlib.Tactic.MinImports` imported for that build only, printed exactly the three header imports (`Mathlib.Algebra.BigOperators.Group.Finset.Defs`, `Mathlib.Algebra.Ring.Rat`, `Mathlib.Data.Fintype.Prod`). The temporary lines were removed, and the file is identical to the package's.
- **Binder check.** In that same build I put `#check @name` for all 33 declarations at the end of the file and elaborated it once. I compared each elaborated type with its README statement, and nothing changed:
  - `PortMap.isCut_of_mergingSteps` carries `[Fintype V]`, `[Fintype I]`, the injectivity of `n`, `2 * a ≤ Q`, `4 * Q ≤ 2 ^ b`, `1025 ^ (4096 * b) * (4 * Q + 1) ≤ K` and the step hypothesis for `t < 4096 * b`;
  - `PortMap.existsUnique_followsRule` holds for every `C` and carries `[Fintype V]`;
  - `exists_panelCertificate` carries `1 ≤ b`;
  - no declaration lost a binder.

  The same build elaborated the README's library suppliers from Lean core and Mathlib that the file's imports reach: `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self`, `WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction` and `Finite.wellFounded_of_trans_of_irrefl`. `Finset.min'` lies outside these imports. I found its definition in `Mathlib/Data/Finset/Max.lean` at the pin, and the supplier contract now names that file.

## Supplier replacements and duplication removals

- **No restatement found to delete.** Everything the package takes from suppliers is already cited, not restated, in the README. The Lean restatements of supplier objects are forced, since a roadmap file imports no other, and they live in this roadmap's namespace.
- **NoPatchRuleByDiagonalization §2.2(b).** The route of 4.1(c) now takes from §2.2(b) that the nonempty blocks of a partition into connected blocks are connected branch sets of the simple graph of G. Route (d) and the *Needs:* line of 4.1 already cited it. This completes the accepted review's remark C02, which the package had applied only to (d).
- **Duplication sweep by object.** I searched main and the open roadmap pull requests at their heads for: name scheme, sum scheme, panel certificate, separator scheme, masked environment, subtree total, preorder numbering, parent label, merging step, multigraph of a port map, and quantiles.
  - The hits are the suppliers:
    - NoPatchRuleByDiagonalization names the classes;
    - PlanarPricesInPositiveCharacteristic states them with an outline;
    - NoPatchRuleByDiagonalizationPartII's §4.3 Comparison mentions the multigraph of G in prose;
  - and the consumers: NoPatchRuleByDiagonalizationPartVIII takes (PC) and (CS) as hypotheses and cites §§2.4, 3.4 and 7.4 here for comparison; NoPatchRuleByDiagonalizationPartVII names the certificates in its "Not in this part".
  - "quantiles" matches only unrelated statistics roadmaps.
  - Nothing was removed.
- **Library.** The pinned Mathlib and Tau Ceti have no port maps, labelling schemes or merging rounds. A grep for `PortMap` and "port map" in Tau Ceti finds only unrelated "transport map" text, and the library near-match file has no hit.
- **Ownership.**
  - LocalCertificationOfGraphProperties would own the general theory, which the filed text cites. It is only a design-stage board package: not on main, not an open pull request and not in the merge order. This roadmap therefore states the four-port forms itself (Layers 1, 2 and 6, with routes in full), and Scope and ownership names that roadmap as the planned home of the general theory.
  - 4.1, the multigraph of a port map, belongs in NoPatchRuleByDiagonalizationPartII Layer 4. That roadmap is still a pull request, so the section is stated here, with a sentence saying where it belongs (the package's one addition record, with this roadmap as supplier).
- **Open pull requests.** Ownership against open pull requests was checked for the 88 heads listed with paths, through the `roadmaps grep` index over all open heads.

## README changes made in the port

The package README was already in the new order: Summary, How to read the build, Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved. Every published id (25 sections in 7 layers) is unchanged. The edits:

1. **Summary.**
   - The merging-rule bullet is condensed and renamed "*Merging steps*". It now defines a merging step before stating that the rule's unique solution is one. The clauses "(the identity when C = 0)" and "for C, Q ≥ 1 a merging round" are dropped from the Summary; they stay in 4.2(o) and 5.3(a).
   - The panels bullet calls 3.2 "a criterion proved on the way".
   - No claim was added. The overview is now 676 words (711 before); see Unresolved.
2. **How to read the build** now opens "Below, …", as the guide to the layers should.
3. **Bare section signs that pointed into other roadmaps** now carry the roadmap's name:
   - In Conventions, "the three clauses of §2.2(c)", "panel certificate …: §2.2(d)" and "(§2.2(e))" become PlanarPricesInPositiveCharacteristic §2.2(c), (d) and (e). This roadmap has its own 2.2 (the sum scheme), so the bare form read as a self-citation.
   - In the route of 4.4, "§9.1 gives" becomes EdgeSeparatorsOfMinorSparseGraphs §9.1.
   - In the Comparison of 5.3, "§8.1(a) proves" becomes EdgeSeparatorsOfMinorSparseGraphs §8.1(a).
4. **Route of 4.1(c)** cites NoPatchRuleByDiagonalization §2.2(b) (above).
5. **Exact supplier contracts:** `Finset.min'` with its file.

`metadata.toml` is unchanged: `topic = "math.CO"`, `core = true`. This is combinatorics of maps, a core area, and matches the sibling parts on main and in their pull requests.

The accepted review's three small corrections (C01 library-proved list, C02 Part I §2.2(b), C03 Part VIII consumer) and both red-team rounds' corrections were already in the package text; C02 is completed as said above.

## Supplier citations, read at the heads named in the section check

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.2, 2.2–2.4, 3.4, 4.1–4.3, 6.1, 7.3, 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests and environments, connected partitions, sparse up to k with 200(#s + k) arcs, crossing number; (c) exponents 10; (d) b ≥ 1, exponent 1000; (e) K = 1025^(32768a)·(8a + 1) |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals (b ∈ ℕ there; b ≥ 1 here) |
| 4.1 | NoPatchRuleByDiagonalization §2.2 | yes | yes | (b): arcs symmetric, blocks as connected branch sets, at most 100·(#s + k) edges of H |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | the four clauses of a cut; names need not be injective |
| 2.4, 3.4, 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), (PC), (CS) named and assigned to Part III |
| 3.1–3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures with κ(marked) ≤ κ(unmarked); (a) roots, (b) unique checks, (c) each mark once |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.5 | yes | yes | criterion by labels for a boundary net (defined in the opening of its Layer 2) |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes | yes | labelled partitions, T⁺, the labelled form and its converse |
| 4.1, 4.2, 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds for C, Q ≥ 1 with (H) and (L); greedy existence (a) |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.2 | yes | yes | (b) connectivity; (c) loads ≤ (C + 1)·ℓ(i) with no connectivity hypothesis |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + Mk) |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | from the labelling by vertices; K = (C + 1)^R·(QΔ + 1); bound on e(P_R) |

Library declarations checked at the pin:
- Mathlib: `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`) and `Finset.min'` (`Mathlib/Data/Finset/Max.lean`).
- Tau Ceti: `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`).

## Adversarial mathematics pass

The values below were computed by my own script (exact integers and fractions; exhaustive where stated) or by hand.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Involution counts behind the Checks | darts of 1 and 2 vertices | I(4) = 10, I(8) = 764; 1 + 10 + 764 = 775 maps; 140152·8 = 1,121,216; 119232·3 = 357,696 | as the Checks state | none |
| 1.1 | I = ℕ, r(j, i) iff j = i + 1, Φ(f)(i) = f(i + 1), A = {0, 1}; A empty | two constant solutions; no function | both hypotheses needed | none |
| 1.2 (i)–(iv) | every port map on 0, 1, 2 vertices, M = #V, every root set, all labellings | 3,077 cases; never two valid; 1,338 connected one-root cases with exactly one; none when disconnected | holds | none |
| 1.2 least port | r, v with (r,0)–(v,0), (r,1)–(v,1) | only ((0,0),(1,0)) valid | the last clause decides | none |
| 1.2 M bounds the depth | path r – u – w, M = 2 | δ(w) must be ≥ 2 by (i) | no valid labelling | none |
| 1.3 | path r – u – w, weights 1; all four peers summed | totals 3, 2, 1; 2·s(r) + s(u) + 1 = 0 has no solution in ℕ | holds | none |
| 1.4 | star, leaves at ports 1 and 3 | start(r,1) = 1, start(r,3) = 1 + 1 = 2; numbers 0, 1, 2; 10 + 1328 + 357696 = 359,034 | holds | none |
| 2.1(d) | X ≥ 2 | 4M(t + 1)u ≤ X·X²·X²·X² = X^7 | holds | none |
| 2.2 count | M, B ≤ 5 | 4M(MB + 1)² ≤ (M + B + 2)^7 in all 36 cases; M = B = 1: 16 ≤ 4^7 | holds | none |
| 2.2 case count | M = B = 1 on ≤ 1 vertex, M = 2, B = 1 on two vertices | 1 + 60 + 764·4·9 = 27,565; (a) applies in 20 + 664·2·4 = 5,332 | as stated | none |
| 2.3 count | M ≤ 5 | 4M²(M + 1) ≤ (M + 2)^5; M = 1: 8 ≤ 243; 764·2 = 1,528 | holds | none |
| 3.1 keys | M = b = 1, one vertex with terminal 0; no shift | keys 0, 5, 6, 7; max key 8M − 1; without the shift a marked key 4 exceeds an unmarked key 0 | holds | none |
| 3.2 stub clause | the two-vertex map of the Check | φ-cycle (0,0),(0,2),(1,1),(1,0),(0,3),(1,3),(1,2), fixed (0,1); keys 0, 9, 10, 11, 4, 13, 14, 15; roots (0,0),(0,1),(1,0): left 5; counted (0,0),(0,3),(1,0),(1,1): right 5; marks after (0,0), (1,0): 1, 0 | Check true | none |
| 3.2 connectedness | v four stubs, terminal 0; w with 0–2, 1–3 | roots 2, #V 2: 4; counted 3: 3 + 1 = 4; ordered (mark 0 after 0 mod 1); area at w = 2·wedge(x, y) | Check true | none |
| 3.3(c), 3.4 count | M ≤ 5, 1 ≤ b ≤ 5 with the schemes of 2.2, 2.3 | N·tags·S² ≤ (M + b + 2)^126 in all 30 cases; M = b = 1: (8·8·2)^4 = 2^28 | holds | none |
| 4.1 | loop at ports 0–1; double edge | no non-loop incidence; e = 2, cross = 4 | holds | none |
| 4.2(o), (b) | path a – b – c, Q = 1 | loads 2, 3, 2; f ≡ 1 a step at C = 4, not at C = 2; merged load 3 ≤ 15 | holds | none |
| 4.2 idempotence | 0 ↦ 1 ↦ 2 ↦ 2 on the path, n = p | block 1 of f∘p is {a}, n(a) = 0 | no leader | none |
| 4.2(b), 5.3(a) | 150 random maps (≤ 5 vertices, M ≤ 4, Q ≤ 2), C ∈ {0, 1, 2, 5, 1024}, all M^M maps | 750 cases: exactly one map follows the rule, it is a merging step, identity when C ≤ 1 or Q = 0, merged load ≤ (C + 1)·load | holds | none |
| 4.3 | constants | (2^20 − 824)/256 = 130969/32 = 4092.78125; 100/128 = 25/32; x + 4095x = 4096x | holds | none |
| 4.4 | λ = 1 − 824/2^20; (a, Q, b) = (1, 2, 3), (1, 4, 4), (2, 4, 4), (3, 6, 5); b = 0 | λ^4096 = 0.0399544, 16λ^4096 = 0.63927; coefficient of #V 0.12234, 0.12142, 0.12148, 0.12137; 25/206 = 0.12136; b = 0 forces Q = a = 0, K ≥ 1 | holds | none |
| 5.1 | every w on 1–4 names with entries ≤ 3, C ∈ {1, 2, 3, 4, 1024}, every fallback and trial | 1,294,568 cases, exactly one quantile each, every heavy name among them; w = (1, 3), C = 4: 0, 1, 1, 1; closed intervals at k = 1 hit 0 and 1 | holds | none |
| 5.3 path | C = 1, 2, 4, Q = 1 | targets of b: 0 / 0, 2 / 0, 0, 2, 2; solutions (0, 1, 2), (0, 1, 2), (1, 1, 1), each a step | as the Check states | none |
| 6.1 masking | two joined singleton roots, weights 1 and 2, unmasked | τ = σ = 1 and 2 at roots, equal across the edge | no labelling | none |
| 7.1 absent block | d = 0 | header (i, 0, 0, (i, …, i)); predicate load < 1024·Q·0 false, κ = i | holds | none |
| 7.2(b) | M ≤ 5 | 2 + 3·1024 = 3074; M(M + 1)(4M + 1)M^1024 ≤ (M + 2)^1028; 4M(4M + 1)² ≤ (M + 2)^30; 1028 + 30·3074 = 93,248 | holds | none |
| 7.3 hypotheses at shrink 12a | Q = 24a, b = 96a | 4096·96a = 393216a, 4Q + 1 = 96a + 1, 96a ≤ 2^(96a) | holds | none |
| 7.4 | a = 0, 1; a ≤ 49 | 93249·32768 = 3,055,583,232; K(0) = 1; log₂ K(1) = 327729.31; 8a ≤ 2^(8a) | holds | none |

Not recomputed: the counts in the Checks that come from random samples (4.2: 770 steps; 4.3: 369 steps; 7.1: 5,728 evaluations; 7.3: 200 and 100 maps). I recomputed their statements on my own samples, not their counts. I also did not repeat the runs that need exact linear algebra on flows (3.2: 4 and 406 panels, 138 non-panels, 47,808 cases) or the three-vertex exhaustive run of 1.4.

## Unresolved

- **Summary length.** The opening overview is 676 words, above the guideline of about 500 for a long roadmap. The end-goal paragraph is required, and the four headline bullets carry exact hypotheses. Shortening further would drop a headline's hypotheses, so I left it.
- Nothing else. No suspicious instruction was found in any text read.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (opening paragraph) | Summary; How to read the build; Scope and ownership | reworded. The ten-part plan is carried as the consumers and "Not in this part". The LocalCertificationOfGraphProperties citations are recorded as a supplier gap is: that roadmap is not on main, in an open pull request or in the merge order, so the four-port statements stand here with routes in full, and Scope and ownership names it as the planned home of the general theory |
| What the statuses mean (T1) | Conventions, "Reading the library" and "Routes"; "Route detail: in full" in each section | same, reworded |
| Notions of Parts I and II | Conventions | reworded. Filed ids follow their texts to present ids: Part I §4(a), (c), (d) → PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalization §2.1; §9(c)–(d), §10(a) → NoPatchRuleByDiagonalization §§2.3 and 4.1 and PlanarPricesInPositiveCharacteristic §2.2(c)–(e); Part II §2(c)–(d) → NoPatchRuleByDiagonalizationPartII §§2.4–2.5, its Conventions for φ |
| Conventions | Conventions, "Notation" and "Reading the library" | same, reworded |
| §1 Triangular recursions; parent labels | 1.1 ((a)), 1.2 ((b), (c)(i)–(iv)) | reworded. Statements as filed; the LC routes are written in full here (gap row above) |
| §2 Subtree totals and interval numbers | 1.3 (receiving ports, (a)), 1.4 ((b)) | reworded, as above |
| §3 Schemes of names and sums; (NS) | 2.1 (rows, checks), 2.2 ((a), with (M + B + 2)^10 kept and 7 added), 2.3 ((b), with (M + 2)^10 kept and 5 added), 2.4 ((c)) | reworded; Comparison carried in 2.4 |
| §4 The panel criterion in data of radius one | 3.1 ((a)), 3.2 ((b)), 3.3 ((c), (d)) | reworded |
| §5 The panel certificate; (PC) | 3.4 | reworded; exponent 1000 kept and 126 added |
| §6 Merging steps in the Lean's form | 4.1 (the multigraph dictionary of the route), 4.2 (definitions, (a), (b)), 4.3 ((c)), 4.4 ((d)) | reworded. ES §§1, 7, 8 follow to EdgeSeparatorsOfMinorSparseGraphs §§1.1, 8.1–8.3, 9.1; the forms for every constant C are added targets, with the filed constant 1024 as "a merging step" |
| §7 A deterministic rule from 1024 quantiles | 5.1, 5.2, 5.3 | reworded. The filed form at 1024 trials is 5.3(b); 5.3(a) for every C ∈ ℕ is an added target from which it follows. Picks name i as the fallback |
| §8 Equations in block totals | 6.1 ((a), with LC §13 preamble written in full), 6.2 ((b), (c), statement) | reworded |
| §9 One certified merging round | 7.1 ((a), (b)), 7.2 ((c)) | reworded; Remark and Check carried |
| §10 The certified separator; (CS) | 7.3, 7.4 | reworded; Check (a = 0, a = 1, the "polynomial" header) carried in 7.4 |
| Not in this part | Scope and ownership, last paragraph; Downstream consumers | same, reworded |
| Why it matters (end goal) | Summary, first two sentences | carried in the README's own words |

## Beyond the filed text

- Forms for every constant C:
  - merging steps with constant C, with (o), the comparison with EdgeSeparatorsOfMinorSparseGraphs §8.1 rounds, and the load bound (C + 1)·load(i) (4.2);
  - quantiles, picks and the C-rule for every C ∈ ℕ (5.1–5.3(a)).
- The sharper counts (M + B + 2)^7, (M + 2)^5 and (M + b + 2)^126, beside the filed bounds.
- 4.1, the multigraph of a port map as a Mathlib `Graph`, with its dictionary of counts, connectivity and sparseness.
- 3.3(c) (left ≤ 5, right ≤ 4); 4.2(c) (singletons).
- The Checks of every section, the Lean statements of `Suggested.lean`, and the supplier contracts.

## Doubts about the filed text

- **Status.** None. I opened the named development at commit 25d68c0. D/SeparatorTree.lean, D/DiskPanel.lean and D/SeparatorConstruction.lean declare `HasNames.assemblyStep`, `HasPanelCert.assemblyStep` (taking `[HasNames]`) and `HasSeparator.assemblyStep` (Q = 2a, b = 4Q, K = 1025^(4096b)·(4Q + 1)). They also declare `exists_valid`, `Totals`, `Prefix.numbering`, `sumScheme`, `nameScheme`, `row_card` (exponent 10), `criterion`, `gen_unique`, `fill_sound`, `cert` and `card` (exponent 1000). None of the three files contains `sorry`, `admit` or `axiom`. So the filed status "proved in the collection's Lean development" is borne out for §§3, 5 and 10.
- **Plain slips.** None corrected. The filed ids of Part I, Part II and ES are those of earlier versions of those texts; the citations follow the texts to their present ids, as the table says.


Pull request: #8230 (roadmap/no-patch-rule-by-diagonalization-part-iii at 8427a1f)
