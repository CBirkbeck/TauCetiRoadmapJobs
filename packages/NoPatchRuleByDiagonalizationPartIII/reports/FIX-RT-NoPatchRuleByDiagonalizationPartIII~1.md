# FIX-RT-NoPatchRuleByDiagonalizationPartIII~1

Repair of red-team round 1 (passes a and b) on `packages/NoPatchRuleByDiagonalizationPartIII`. Both passes accepted the roadmap with no finding (no P1 or P2). They raised small corrections and format notes. Each one was verified and applied below, one section per item; overlapping items are settled once. No item is disputed.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/C01, RT-NoPatchRuleByDiagonalizationPartIII~1b/C01 (small correction) — applied

Old → new: Summary, *Panels*: "It reads at radius one a criterion" → "The test works by reading at radius one an intermediate criterion of the build". The merging-rule bullet gains the definition of a merging step with constant C and the iteration of 4.4 (4096b merging steps with constant 1024 from distinct names end in such keys).

Evidence. The Conventions paragraph *Formal statements* and the module docstring both list the headlines as 2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3 and 7.4. The Summary read the criterion of 3.2 as a headline, and it omitted 4.4. Of the two repairs pass a offered, I chose the rewording. The criterion is the route of the certificate (3.3(b) and 3.4 use it), not a result the roadmap is built to reach. Stating it in `Suggested.lean` would also mean restating the run structures of NoPatchRuleByDiagonalizationPartII §2.4 there.

The added definition is clause for clause `PortMap.IsMergingStep`. The iteration sentence has the hypotheses and conclusion of `PortMap.isCut_of_mergingSteps`, which I compared with its elaborated type. The Summary now agrees with the Conventions and with the Lean file. `Suggested.lean` is unchanged by this item.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/C02, RT-NoPatchRuleByDiagonalizationPartIII~1b/C02 (small correction) — applied

Old → new: Conventions, *Reading the library*: the library's constants now include the exponents 10 (2.1(d), 2.2, 2.3) and 1000 (3.4); "the forms for every constant C in 4.2 and Layer 5, and 4.1, are written here" → that list plus 4.2(o) with its comparison with merging rounds, the same comparison in 5.3(a), and the exponents 7, 5 and 126.

Evidence (both items are omissions from the same list, so they are settled together):
- The library's `Step` (OAI26lib SeparatorProgress line 97) is a structure with the constant 1024. That file has no multigraph rounds and no statement for Q = 0 or C = 0, so 4.2(o) and the last sentence of 5.3(a) are this roadmap's own.
- `row_card` concludes `X^10`; the bound `X^7` appears only inside its proof (OAI26lib SeparatorTree lines 375 and 381).
- `NameScheme.card` and `SumScheme.card` have the exponent 10 (OAI26lib SeparatorSpec lines 105 and 124). `PanelChecker.card` has the exponent 1000 (OAI26lib DiskPanel line 189).

Pattern. Every other locator of the README was checked against what its declarations state:
- 4.3 is `Step.progress` (SeparatorProgress line 324), in the same form.
- 4.4 is `iterates` (line 393), with the same three hypotheses.
- The exponent `t + 1 + expn·t` of 7.3 is `Separator.card` (SeparatorConstruction line 87).
- 7.4 is `HasSeparator.assemblyStep` (line 97), with Q = 2a, b = 4Q.
- The picks of 5.2 have `Trial := Fin 1024` (SeparatorDecision lines 29 and 119); that is C06.

None of these needed another entry in the list.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/C03, RT-NoPatchRuleByDiagonalizationPartIII~1b/C03 (small correction) — applied

Old → new: 4.1, "belongs beside NoPatchRuleByDiagonalization §2.2, which compares port maps with combinatorial maps and with minors of simple graphs" → "belongs in NoPatchRuleByDiagonalizationPartII, Layer 4 (sparse minors), beside its §4.3, whose comparison reads k-sparseness as minor-sparseness of the same multigraph …"; Scope and ownership likewise ("belongs in NoPatchRuleByDiagonalizationPartII, Layer 4").

Evidence:
- In `merge-order/ORDER.txt`, NoPatchRuleByDiagonalization is line 529, EdgeSeparatorsOfMinorSparseGraphs line 557, NoPatchRuleByDiagonalizationPartII line 558 and this roadmap line 559.
- The README of NoPatchRuleByDiagonalization at its head never names EdgeSeparatorsOfMinorSparseGraphs. Parts (b)–(d) of 4.1 need EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1, so moving 4.1 there would give it a later supplier.
- NoPatchRuleByDiagonalizationPartII (head 43e69c7) has "Layer 4: Sparse minors". The Comparison of its §4.3 says that Sparse(G, k) is (100, k)-minor-sparsity of the multigraph of G. It cites the labelled form of EdgeSeparatorsOfMinorSparseGraphs §1.1 and NoPatchRuleByDiagonalization §2.2(b). That roadmap comes after both suppliers of 4.1, so the section can stand there.

Pass b proposed splitting the home between two roadmaps. One home is simpler: the whole of 4.1 fits PartII Layer 4, (a) and (c) being the multigraph that its comparisons already use. Ownership stays here, as `additions.json` records (supplier: this roadmap), because PartII is still a pull request. The brief asks for a sentence naming the roadmap and layer where the section belongs, so the sentence is corrected, not dropped.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/C04 (small correction) — applied

Old → new: 4.1(d) route: "They are half the ordered pairs counted by k-sparseness on s = T⁺" → "By (b), these are the edges of the simple graph on the nonempty blocks of s = T⁺ in NoPatchRuleByDiagonalization §2.2(b) …". Added to 4.1's *Needs:*, the Layer 4 Dependencies, supplier contracts and Scope and ownership.

Evidence. NoPatchRuleByDiagonalization §2.2(b) at its head (665c444) applies to a partition into connected blocks π and a finite set s of blocks. It states that the simple graph H on the nonempty blocks of s, with an edge for each arc, has at most 100·(#s + k) edges when G is k-sparse, and its route is the same halving. By 4.1(b), an edge of the multigraph between P_i and P_j (i ≠ j) is the same as a dart from block i to block j, that is, an arc. So the pairs that 4.1(d) counts are the edges of H for s = T⁺. This also restores the filed route of §6, which cited Part I §4(d) for this step; Part I §4(d) is now NoPatchRuleByDiagonalization §2.2(b).

## RT-NoPatchRuleByDiagonalizationPartIII~1a/C05 (small correction) — applied

Old → new: Exact supplier contracts, From PlanarPricesInPositiveCharacteristic: "and the statements (c), (d) and (e), assumed as stated there (2.4, 3.4, 7.4)." → "and the statements (c), (d) and (e), taken as worded there, whose routes are 2.4, 3.4 and 7.4."

Evidence. 2.4, 3.4(b) and 7.4 prove these statements with routes "in full"; they take only the wording from §2.2. Pattern: the word "assumed" occurs nowhere else in the README.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/C06 (small correction) — applied

Old → new: 5.2 has a new paragraph after its statement: "At C = 1024 these are the picks of the library." It mirrors the sentence of 5.1.

Evidence. The filed §7(b) states picks for q : [1024] → [M]. The library's `Pick` takes `q : Trial → Fin M` with `Trial := Fin 1024` (OAI26lib SeparatorDecision lines 29 and 119). The filed form is the case C = 1024 of 5.2, and no statement changes. Pattern: 5.1 ("At C = 1024 this is the condition Hit…") and 5.3 ("Following the rule means following the 1024-rule", and (b)) already name their case C = 1024.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/N01 (format note) — applied

Old → new: Downstream consumers. "*NoPatchRuleByDiagonalization.* The classes…" → "*NoPatchRuleByDiagonalization*, a supplier whose named statements receive their routes here. The classes…". "*PlanarPricesInPositiveCharacteristic §2.2(c), (d) and (e)* state…" → "…, statements of a supplier whose routes are written here, state…". No edge changes: neither roadmap is cited from a *Needs:* line as a consumer.

## RT-NoPatchRuleByDiagonalizationPartIII~1a/N02 (format note) — applied

Old → new:
- 7.3 Check: "at most #s(#s − 1) ≤ 200·#s ordered pairs exist for #s ≤ 6" → "the joined ordered pairs lie among the m ≤ 6 nonempty blocks of s, at most m(m − 1) ≤ 200·m ≤ 200·#s".
- 4.3 Check: the same reason is added in parentheses, with m ≤ 5.

Computed: m(m − 1) ≤ 200·m for every m ≤ 201, and m ≤ #s. At #s = 0 both sides are 0. At #s = 9 with m = 6: 30 ≤ 1800.

## RT-NoPatchRuleByDiagonalizationPartIII~1b/N01 (format note) — applied

Old → new: the docstring of `PortMap.SparseUpTo` in `Suggested.lean` gains a sentence. The labels range over every type `I`, where the README takes `I` finite; for a finite `V` the two agree, since passing to the finite set of the values of `p` and the members of `s` keeps the blocks, `s` and the arcs.

Evidence:
- Every finite I in any universe is equivalent to some `Fin n : Type`, so the Lean definition implies the README's.
- Conversely, take p : V → I with I arbitrary and s finite. Then p corestricts to I′ = range p ∪ s, which is finite because V is.
- Under that corestriction the fibres, the property of being a partition into connected blocks, #s and the arc count are all unchanged.
- `SparseUpTo` is used only inside `PortMap.IsCut`, which carries `[Fintype V]`.

The signature is unchanged (`#check` below).

## Checks

- **Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartIII/Suggested.lean`, run from the content checkout, gives seven warnings "declaration uses `sorry`" (lines 249, 255, 264, 302, 348, 361 and 370) and no error.
- **Binders.** I put `#check @name` for all 33 declarations in one scratch copy and elaborated it once. Every type is as before; only a docstring changed, and no declaration lost a binder. The types still match the README statements, including the hypotheses of `PortMap.isCut_of_mergingSteps` (`Function.Injective n`, `2 * a ≤ Q`, `4 * Q ≤ 2 ^ b`, `1025 ^ (4096 * b) * (4 * Q + 1) ≤ K`) that the new Summary sentence restates.
- **Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 91 roadmaps, 376 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against f2b2dc963f66 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Full gate on a scratch copy** of README, `Suggested.lean` and `metadata.toml`: every check is 0 (latex, tex, residue, readme-ids-missing, statement-hygiene, imports, layer-ids, depcheck, metadata, …). The only failure is `git=1` ("not a git repository"), which comes from the scratch copy having no repository.
- **Additions.** The worker's `additions.package_problems` on the package returns `[]`. `additions.json` is unchanged: 4.1 is still a section of this roadmap, and `design/plan.json` has no `gaps` entry.
- No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | NoPatchRuleByDiagonalization §2.2 | yes (head 665c444) | yes | (b): at most 100·(#s + k) edges of the simple graph on the nonempty blocks of s for a k-sparse map |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1 | yes (head 35a6ed3) | yes | unchanged: labelled partitions, (c, k)-sparseness with T⁺, labelled form and converse; e(P) |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes (head 031ad26) | yes | unchanged: sparse up to k, crossing number |
| 4.1 (where it belongs; prose, no need) | NoPatchRuleByDiagonalizationPartII Layer 4, §4.3 | yes (head 43e69c7) | yes | Layer 4 "Sparse minors"; the Comparison of §4.3 reads k-sparseness as minor-sparseness of the multigraph |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary: merging step with constant C | path a – b – c in singleton blocks, Q = 1, C = 4, f = (1, 1, 1); C = 2, f = id; Q = 0 | loads 2, 3, 2; 2 < 4·1·1 for a and c; centre b with wt(b, b) = 0 ≤ 3; at C = 2, 2 < 2 fails so f = id, and 2·1·1 = 2 ≤ 2 for the centres a, b; Q = 0: load(i) < 0 impossible, so f = id | agrees with 4.2 and `PortMap.IsMergingStep` | none |
| Summary: iteration (4.4) | b = 0; a = 1, Q = 2, b = 3 | b = 0 gives 4Q ≤ 1, so Q = a = 0, no step, K ≥ 1 and singleton blocks with leaders; at (1, 2, 3): 2 ≤ 2, 8 ≤ 8, K ≥ 1025^12288·9 | agrees with 4.4 and the elaborated type | none |
| Summary: panel criterion as route | — (wording only) | the criterion is used by 3.3(b) and 3.4 and is not among the headlines of Conventions | consistent | none |
| Reading the library: exponents | library declarations | `row_card` X^10 (SeparatorTree 375), X^7 at 381; NameScheme/SumScheme ^10 (SeparatorSpec 105, 124); `PanelChecker.card` ^1000 (DiskPanel 189); README: 4M(MB + 1)² ≤ X^7, 4M²(M + 1) ≤ (M + 2)^5, u^126 | list now correct | none |
| Reading the library: 4.2(o) | `Step` (SeparatorProgress 97) | constant 1024 fixed in the structure; no Q = 0, C = 0 or round statement in the file | written here, as now said | none |
| 4.1(d) route via NoPatchRuleByDiagonalization §2.2(b) | two parallel edges u – w in singleton blocks, T = {u, w}; T with an empty block | 1 joined unordered pair, 1 edge of H, bound 100·(2 + k); empty labels drop out of T⁺ and join nothing | holds | none |
| 4.3 Check, 0-sparse | m = 0, 1, 5; #s up to 9 | 0 ≤ 0; 0 ≤ 200; 20 ≤ 1000 ≤ 200·#s | holds | none |
| 7.3 Check, 0-sparse | m = 6, #s = 6 and 9; #s = 0 | 30 ≤ 1200; 30 ≤ 1800; 0 ≤ 0 | holds | none |
| 5.2 at C = 1024 | library `Pick` | `q : Trial → Fin M`, `Trial := Fin 1024` (SeparatorDecision 29, 119) | holds | none |
| `SparseUpTo` docstring | I infinite with s finite; I finite in a higher universe | corestriction to range p ∪ s keeps fibres, #s, arcs; Fin n in Type is equivalent | holds for finite V | none |

## Pattern

Other occurrences, searched for in the whole README:
- "belongs": 4.1 and Scope and ownership are both corrected. The sentence on LocalCertificationOfGraphProperties is a different statement and is unchanged.
- "assumed": only C05.
- "0-sparse": only 4.3 and 7.3.
- "written here" and "headline": the Conventions and Summary lines above.
- The 1024 forms in Layer 5: C06.

## For the maintainer

- The package report (`reports/PKG-NoPatchRuleByDiagonalizationPartIII.md`) still says that 4.1 belongs beside NoPatchRuleByDiagonalization §2.2. That report is a record of the package stage; the README now names NoPatchRuleByDiagonalizationPartII, Layer 4.
- No Lean name changed and no section id changed. Other roadmaps cite §§2.4, 3.4 and 7.4 (NoPatchRuleByDiagonalizationPartVIII, and the planned Parts IX and X), and those cited statements are unchanged.
- No source was fetched or added; `sources.toml` is unchanged. The `## For the human reviewers` sections of both passes (licence questions) required no change.
- Ownership against open pull requests: the search for the objects of 4.1 was repeated in the heads of NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII and EdgeSeparatorsOfMinorSparseGraphs. Only the comparison sentence of PartII §4.3 touches 4.1(d), and 4.1 now names it as the place where the section belongs.

## Beyond the filed text

- The Summary gives the definition of a merging step and the iteration statement of 4.4. Both are restatements of sections already in the README; no new target was added.
- 4.1 cites NoPatchRuleByDiagonalization §2.2(b) for its edge bound.

## Doubts about the filed text

None.

## Filed text

| Filed | README | Status |
| --- | --- | --- |
| §6 Route (k-sparse read as minor-sparse, citing Part I §4(d)) | 4.1(d) route and *Needs:* | moved, as in the package. The filed citation of Part I §4(d) now follows that text to NoPatchRuleByDiagonalization §2.2(b), where its comparison is stated |
| §6(d) iteration | 4.4 (unchanged); Summary sentence added | same |
| §7(b) picks | 5.2 | same, every C, with the filed form at C = 1024 named beside it |
