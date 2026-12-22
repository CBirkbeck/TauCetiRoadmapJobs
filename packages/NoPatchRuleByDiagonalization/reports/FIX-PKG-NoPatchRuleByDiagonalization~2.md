# FIX-PKG-NoPatchRuleByDiagonalization~2

One review, REV-PKG-NoPatchRuleByDiagonalization, with one finding (F01, P2), no small corrections and no format notes. Its `## For the human reviewers` section (the licence of the `wedge` definition) lists no finding, so nothing was changed for it.

## F01 (P2) — applied

Old: the Conventions took "cuts" from PlanarPricesInPositiveCharacteristic §2.2, which defines them only for distinct names and K ≥ 1. New: a section `### 2.3 Cuts` at the end of Layer 2 defines, as filed in §10(a), cuts of shrink a and block size K for any names and keys ν, κ : V → I and all a, K ∈ ℕ. It gives the four clauses and the `Cut` locator, and says that the supplier's cuts are its restriction.

**Verification.** The finding is right.
- The filed §10(a) quantifies over arbitrary names ν and keys κ : V → I and over a, K ∈ ℕ.
- The source has the same generality: OAI26lib, D/SeparatorSpec.lean, `Cut` (worker extraction of that module, lines 74–78), with `name key : V → I` and `a K : ℕ`. Injectivity of the names appears only in `SepScheme.valid` and `SepScheme.cut` (`hn : Injective n`, lines 85–89), and K > 0 only in `HasSeparator` (line 96).
- The supplier's bullet at the head of its open pull request reads "For a map with distinct names of its vertices, integers a ≥ 0 and K ≥ 1" (PlanarPricesInPositiveCharacteristic §2.2, the *Cuts* bullet).

The package therefore narrowed the filed predicate. Both of the reviewer's witnesses were recomputed and are now Checks of 2.3 (the table below).

**Where the definition lives.** PlanarPricesInPositiveCharacteristic is still a pull request, so no supplier addition can be written to it. Following the brief, 2.3 states the definition here in a section of its own, with the sentence "This definition belongs in PlanarPricesInPositiveCharacteristic, Layer 2, beside the cuts of its §2.2." `additions.json` stays `{"additions": []}`, and the `gaps` list of `design/plan.json` stays empty.

**Same pattern, repaired elsewhere.** Every other mention of cuts now agrees with 2.3:
- Conventions, "Inherited objects": cuts are removed from the list taken from PlanarPricesInPositiveCharacteristic §2.2, and one sentence points to 2.3.
- Summary, the guide to the layers: "Layer 2 flows, the area identity and cuts on port maps".
- Layer 2, opening paragraph: the vocabulary exception now includes the cuts of 2.3, and the last sentence says that the layer defines cuts.
- 4.1: one sentence says that the separator schemes of (CS) and (MS) work with distinct names and K ≥ 1, so the cuts they give are those of 2.3. Its `*Needs:*` line and the Layer 4 Dependencies gain 2.3.
- Layer 2 Examples and Dependencies list the new Checks and 2.3.
- Scope and ownership: the general cuts are owned here (2.3), and PlanarPricesInPositiveCharacteristic §2.2 is credited with the cuts for distinct names and K ≥ 1.
- Exact supplier contracts, the PlanarPricesInPositiveCharacteristic entry: its cuts are named as the instances of 2.3.
- `sources.toml`: "2.3" is added to the `cited_for` list of OAI26lib.

No statement of the classes changed. As filed, (CS) and (MS) need injective names and K > 0, and there the two definitions agree.

**Suggested.lean.** Unchanged (`git diff` is empty). No headline uses cuts: the conditional failure 5.1(b), the only statement that would need them through (CS) and (MS), is already listed as not stated, with its reason. The new section therefore introduces no backticked name.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 definition, generality of names | two vertices u, v with ports (u,0)–(v,0) paired, other darts stubs; ν = κ = 0; a = 1, K = 2 | one nonempty block {u,v}, connected through the edge; leader u (ν(u) = 0 = κ); size 2 ≤ 2; c(κ) = 0; 1·0 = 0 ≤ 2 + 2k for every k | cut, with names not distinct | Check "Repeated names" |
| 2.3, K = 0 | empty map, any a; one vertex with four stubs | empty map: no clause can fail, 0 ≤ 0 + 0·k. One vertex: its block has 1 > 0 vertices | a cut exists exactly on the empty map | Check "Block size 0" |
| 2.3, leader clause | u, v, w with (u,0)–(v,0) paired, other darts stubs; ν = (0,1,2); K = 2; keys (2,2,0) and (0,0,2) | (2,2,0): block {u,v} has the names {0,1}, which do not include 2, so it fails, although 2 = ν(w) and 0 = ν(u) are names. (0,0,2): leaders u and w, sizes 2 and 1, c = 0, 0 ≤ 3 + 2k | rules out the wrong variant "every key is some vertex's name" | Check "The leader lies in its own block" |
| 2.3, shrink 0 | a = 0, any κ | 0·c(κ) = 0 ≤ #V + K·k | the last clause is automatic at a = 0, in line with the Check "separator constant" of PlanarPricesInPositiveCharacteristic §2.2 (a = 0, K = 1, singleton parts) | none |
| 2.3, cut size and stubs | one vertex with four stubs, any κ | a stub is its own partner, at the same vertex and in the same block, so c(κ) = 0 | stubs never count | none |
| 2.3, vacuity of the last clause | any finite G | an arc on s needs a dart in one block whose partner lies in the other, and distinct ordered pairs need distinct darts, so there are at most 4·#V arcs. 200(#s + k) ≥ 4·#V once k ≥ #V/50, so G is k-sparse for k = ⌈#V/50⌉ | the bound is always tested at some k | none |
| 2.3, comparison with PlanarPricesInPositiveCharacteristic §2.2 | ν injective, K ≥ 1; κ = ν on a connected two-vertex map with K = 1 | clauses one by one: connected partition by keys; key = name of a vertex of its own part; ≤ K per part; a·(crossing number) ≤ #V + K·k for every k up to which the map is sparse. On κ = ν: singleton blocks, each its own leader, size 1 ≤ 1, c = 2 (both darts of the edge cross), condition a·2 ≤ 2 + k in both | identical | none |
| 4.1, new sentence | (CS) as filed: K > 0 and `SepScheme.cut` with `hn : Injective n`; (MS): K = B(10^950) = 2^(10^950·T) ≥ 2, names in {0, …, 2^B(10^20) − 1} | both use injective names and K ≥ 1, the range where the two definitions agree | true | Needs + 2.3 |

## Checks run

- `lake env lean packages/NoPatchRuleByDiagonalization/Suggested.lean` (from the content checkout): exit 0, with exactly five warnings "declaration uses `sorry`", at lines 388, 493, 499, 532 and 538, as before. The file is byte-identical to the reviewed head, so the 64 elaborated types in the worker's signature listing (which the review also rechecked with `#check @name`) still hold. No binder changed, and there was nothing new to compare.
- Dependency direction:

```text
depcheck: 71 roadmaps, 260 edges, 0 problem(s)
```

- Section needs:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a6bd41e99393 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes (head of its pull request, `### 8.1 Failure of the two-error crossing rule`) | yes | maps with four darts at the ports 0–3, an involution, and stubs (its *Patch rule* bullet) |
| 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes (head of its pull request, `### 2.2 Local certificates on port maps`) | yes | connected partitions, sparseness up to k, the crossing number, and the cuts for distinct names and K ≥ 1 that 2.3 extends |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | classes (a)–(g); (e) and (g) give cuts on maps with distinct names and K ≥ 1 |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | the maps and the scales |

### Ownership

`roadmaps grep` for the cut predicate found it only in PlanarPricesInPositiveCharacteristic §2.2 (at the head of its pull request), in the distinct-name form, and nowhere on main or in another open roadmap pull request. That roadmap is still a pull request, so the general form is stated here in 2.3, with the sentence saying where it belongs. No declaration of `Suggested.lean` is involved.

## Notes for the maintainer

- New section id: **2.3** (Layer 2, "Cuts"). No id of this roadmap changed, and no name that another roadmap cites changed.
- When PlanarPricesInPositiveCharacteristic reaches main, a later revision could move the general definition into its Layer 2 as a supplier addition and cite it from here. 2.3 says that it belongs there.

## Filed text

| filed section | package location | disposition |
|---|---|---|
| 10 | 2.3 (cuts, §10(a)); 4.1 (separator schemes, (CS), (GA), (MS)) | 2.3: reworded, at the filed generality (arbitrary names and keys V → I, a, K ∈ ℕ, the four clauses). 4.1: cited: PlanarPricesInPositiveCharacteristic §2.2(e)–(g), which states the classes with injective names and K ≥ 1, as filed. The narrowing the review found is removed |

No other filed section was touched.

## Beyond the filed text

- 2.3: the identification of the cuts of PlanarPricesInPositiveCharacteristic §2.2 as the restriction to distinct names and K ≥ 1, and the sentence saying where the definition belongs.
- Three Checks of 2.3: repeated names; block size 0 (empty map versus nonempty map); the leader in its own block, against the variant "every key is a name".

## Doubts about the filed text

None.
