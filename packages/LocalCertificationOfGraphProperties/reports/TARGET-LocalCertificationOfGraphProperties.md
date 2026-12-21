# TARGET-LocalCertificationOfGraphProperties: triage report

**Verdict: design**, under the filed name LocalCertificationOfGraphProperties, with no base and no owner. The binding decisions D1–D6 and the corrections C1–C4 are in `packages/LocalCertificationOfGraphProperties/target.md`.

## Starting point

- Board issue #40836 was claimed by another worker on 2026-12-21. That run was parked for the text of Göös–Suomela, and it was answered the same day (the publisher's open-access PDF, recorded `certified`).
- The earlier run's package output was not kept. Only the answered `GoosSuomela2016` entry was in `sources.toml`, so this triage was redone from the filed text.
- The filed text (`packages/LocalCertificationOfGraphProperties/filed.md`) was read whole: 13 sections in four layers, Known sources, Why it matters.

## What I searched

### Open targets and designs on the board

Compared by object (port maps, environments, tests, parent labels, subtree totals, names and sums, block systems):

- **NoPatchRuleByDiagonalizationPartIII** (#40844, full text from the issue). Its scope paragraph and its §§1–3 and 8 cite this target as "LC" for:
  - §§1(c), (e) (port maps with k ports, environments);
  - §6(a)–(b), §10(a), §11(a)–(e), §12 with its Comparison, and §13 (preamble).

  It adds the four-port form, panels and separators. It is a consumer, not an overlap.
- **NoPatchRuleByDiagonalization** (design #41591, its package on board pull request #41683 at 920e277; triage on this branch).
  - Its triage D5 lists this target's §§1(c), (e), (f) and 12 as general supplier or comparison.
  - The design's Layer 2 takes environments and tests from PlanarPricesInPositiveCharacteristic §2.2 and does not cite this target.
- **NoPatchRuleByDiagonalizationPartII** (#41909, issue text and its triage). It has disc certificates on runs of a permutation, and its triage records that it shares only a style of statement with this target.
- **The other open targets** (dictionaries, ControlledPermutationNetworks, MetricPoincareInequalities, NonstandardExtensionsAndTransfer, the arithmetic multi-part families) plan nothing on labelling schemes.

### Roadmaps on main and at the 423 open pull-request heads

`roadmaps grep -i` with these patterns:

- `locally checkable`, `proof.label`, `labell?ing scheme`: no match.
- `local certific`: PlanarPricesInPositiveCharacteristic #7654 (README lines 14, 24, 113, 140, 613, 631; Suggested.lean 62). On main, ArithmeticDynamics 10512 and CFSGBasicProperties 1177 use the phrase for other notions.
- `port number`: only PP line 169, its route step 3.
- `subtree total`: only PP line 169.
- `interval number`, `preorder number`, `leader election`, `zarankiewicz`: no match.
- `rooted forest`: counting only (RandomMappingsAndFunctionalGraphs, RationalTwoTorsionTwoConverse).
- `verifier`: NEXPNotSubsetPPoly (witness verifiers of NEXP) and EffectiveDiophantineMethods; neither is a local verifier.
- `port map`: hits drowned in "transport map"/"support map". The real ones are PP §2.2, ArithmeticTensorPricesPartII §8.1 (line 695: four darts per vertex, an involution, stubs) and the NoPatchRuleByDiagonalization design.

### PlanarPricesInPositiveCharacteristic §2.2 (#7654, merge order 522), read in full

- It defines environments and tests on the four-port maps of ArithmeticTensorPricesPartII §8.1 (#6991, merge order 519).
- It states the seven classes (a)–(g), with an outline route.
- Its ownership paragraph claims "local certificates on port maps" for the diagonal argument.
- Only (c), names and sums, meets this target. It is §12(a)–(b) at k = 4, A = ℕ: §12's Comparison gives letter counts (M + B + 2)^7 and (M + 2)^5 against PP's (M + B + 2)^10 and (M + 2)^10.
- PP owns the rest of §2.2: open lifts, sparse minors, panels, separators, amounts, mesoscopic separators.

This contradicts the filed sentence "No roadmap of the tree, completed or active, treats labelling schemes with a local verifier". It is correction C3, settled by D2.

### Suppliers, checked at their sections

- SpanningTreesAndShortestPaths §3.4 (`IsBellman`, `isBellman_of_isDist`, `IsBellman.isDist`, finite and positive closed walks) and §3.6 (`exists_shortestPathTree`), on main.
- GraphSearchStructure §1.2 (`IsDFSForest`, (D1)–(D6)) and §2.1 (`IsDFSForest.isAncestor_iff`), on main.
- ExpanderGraphs §5.1 (coverings, `IsCovering`), on main. Tau Ceti carries it as `SimpleGraph.Hom.IsCovering` (`TauCeti/Combinatorics/SimpleGraph/Covering.lean`: surjective and bijective on neighbour sets; `comp`, `isCovering_iff`).
- GraphSymmetryAndCayleyGraphs §9.2 (`tendsto_card_nontrivialAut_div_card_isoClasses`), on main.
- BooleanCircuitsAndBitArithmetic: board package, pull request #41747 at ad53ade, merge order 543.
  - The filed "§3(a)" is 3.1 "The unique solution".
  - The package's Downstream consumers already list "LocalCertificationOfGraphProperties: the unique solution 3.1".
  - §10(a) generalises 3.1 and does not need it, so 3.1 is a comparison (D3).

### Libraries at the pins

Mathlib:

- `SimpleGraph.isTree_iff_existsUnique_path` (Acyclic.lean:237), `SimpleGraph.IsTree` (:56);
- `SimpleGraph.dist` (Metric.lean:210), `SimpleGraph.Connected` (Connected.lean:359), `SimpleGraph.induce` (Maps.lean:313);
- `SimpleGraph.LocallyFinite` (Finite.lean:383), `Function.Involutive` (Logic/Function/Basic.lean:1032);
- `Prefunctor.IsCovering` (Combinatorics/Quiver/Covering.lean).

Lean core (toolchain v4.37.0-rc1): `WellFounded.fix`, `WellFounded.fix_eq` (Init/WF.lean).

Mathlib and Tau Ceti have nothing on port numberings, labelling schemes or locally checkable proofs. Tau Ceti `BipartiteMooreBound` is a girth bound, not the four-cycle edge count of §9(b).

## What I found

### Sources

- **GoosSuomela2016.** Certified, answered entry, CC-BY as the copy states (line 34). Printed pages equal the page markers (for example "… pp. 1–33 26" at line 1046).
  - Definition 2.2 is at line 186 (p. 6).
  - Theorem 5.1 is at line 421 (p. 12); §5.3 starts at line 448 (p. 13).
  - Theorem 6.1 is at line 693 (p. 17).
  - Theorem 7.1 is at line 1023 (p. 26); Theorem 7.2 at line 1043 (pp. 26–27).
  - §3.1 is at line 257 (p. 8) and Table 2 at line 153 (p. 5).
- **Feuilloley2021.** Fetched as `arXiv:1910.12747` (v5, line 39). It is set under the DMTCS header (line 5) with printed page numbers equal to the markers, and is CC BY 4.0 (line 38).
  - Definitions 2–4 are at lines 243–254 (p. 6), Definitions 5–6 at lines 257, 266 (p. 7).
  - §4.1 is at line 288 (pp. 7–8).
  - §4.2 is at line 301: the spanning-tree scheme at lines 323–345 (pp. 8–9); the special node by parent identifiers and counting at lines 351–359 (p. 9).
  - Parent pointers with distances are at lines 164–166 (p. 4).
  - §4.3 with Figure 4 is at lines 424–442 (p. 11).
- **OAI26lib.** Map.lean was fetched into the package manifest (author-page, at commit 25d68c0, the commit PP and NoPatchRuleByDiagonalization record). SeparatorTree, SeparatorSpec, SeparatorBlock and SeparatorProgress were fetched into scratch manifests (one key in the package manifest). Every filed line locator agrees at that commit:
  - **Map.lean:** `Port` :24, `Map` :31, `Env` :37, `env` :63, `Adj` :73, `Preconn` :77, `induce` :118, `Part` :138.
  - **SeparatorTree.lean:**
    - `triangular` :23;
    - `Label`/`Test`/`Valid` :44–54, `root_iff` :63, `path` :70, `preconn` :88, `depth_le` :95, `Valid.le` :103, `Valid.unique` :115, `exists_valid` :118, `child_lt` :187, `topDown` :192;
    - `Totals` :208, `totals` :213, `root_val` :230, `bound` :262;
    - `start` :270, `Prefix` :273, `prefix_exists` :277, `Prefix.unique` :296, `window` :317, `numbering` :339;
    - `row_card` :369, `read` :382, `Check`/`CountCheck`/`NameCheck` :385–393, `count` :410;
    - `sumScheme` :422, `nameScheme` :450, `HasNames.assemblyStep` :495.
  - **SeparatorSpec.lean:** `NameScheme` :98, `SumScheme` :117, `HasNames` :135.
  - **SeparatorBlock.lean:** `mask` :33, `masked` :37, `fiberRoot` :50, `Checks` :61, `checks_iff` :69, `chk` :76, `total` :98, `System` :110, `Valid.agree` :141, `Valid.solution` :157, `compile` :184.
  - **SeparatorProgress.lean:** `Led` :38.
- The Lean's `Parent.Test` and `CountCheck`/`NameCheck` are, clause for clause, (P1)–(P3) of filed §11 and the checks of §12 at k = 4.

No text is missing, and no `needs-references.toml` is written.

### Mathematics checked by hand

- **§4(b).** On a cycle of T, the vertex with the largest d has both cycle neighbours at d − 1, against (3); at d = 0, against (2). No finiteness is used.
- **§5(b).** The vertex with the largest d on a cycle of pointer edges would own both of its cycle edges.
- **§6(c).**
  - pre/post = 2ν − h, pre + 2c − 1 give pre(u₁) = pre(v) + 1, pre(u_(j+1)) = post(u_j) + 1 and post(u_m) + 1 = post(v), checked by the formula.
  - On the root with one child, the times are 0, 1, 2, 3; on the path of three, 0, 1, 2, 3, 4, 5.
- **§9(a).** After crossing, v_(i+1) sees at port 0 the label λ(v_j) = λ(v_i) with far port 1, and v_j sees at port 1 the label λ(v_(i+1)) = λ(v_(j+1)) with far port 0. The indices i ≡ 2 (mod 3) in [2, n − 1] number ⌊n/3⌋.
- **§9(b).**
  - The four-cycle-free count gives e ≤ (n/2)(1 + √(4n − 3)) ≤ (3/2)n^(3/2).
  - Fewer than (q·2^(s+1))^(4r+2) colours.
  - The glued 2n-cycle is a no-instance in all four cases: it has 2n − 2 selected edges in (iv).
  - The Zarankiewicz values 1, 3, 6, 9 for n ≤ 4 lie within the bound.
- **§11.** The comparison reduction to SpanningTreesAndShortestPaths §3.4 checks: (P1) is the Bellman inequality along the symmetric arrows, (P2) is the arrow from s at the roots, (P3) is equality at π.
- **§12's Comparison.**
  - Mk(MB + 1)² ≤ k(M + B + 2)^5 and kM²(M + 1) ≤ k(M + 2)^5.
  - At k = 4: ≤ (M + B + 2)^7 and ≤ (M + 2)^5.
- **Two defects in the filed statements** (corrections for the design):
  - **C1.** §2(b) promises a proof-labelling verifier that reconstructs the star, but the star includes the far-end port of each edge when there are port numbers, which the labels Λ × ℕ × X do not carry.
  - **C2.** §8(b) writes "D ∈ P" for a graph D without ports while P is a set of port-numbered graphs.

## Why this verdict

- **Not a duplicate.** Only PP §2.2(c) states anything this target owns, and only the case of four ports with values in ℕ, with an outlined route. Everything else here is unowned: the models, the published schemes and lower bounds, rooted forests in any commutative monoid, triangular systems, parent labels for k ports, and block systems.
- **Not a Part II.** It continues no roadmap.
- **Not a merge.** The one board target that shares its objects, NoPatchRuleByDiagonalizationPartIII, was filed after it and cites it as its general supplier. The NoPatchRuleByDiagonalization design treats it as a general supplier or comparison.
- **Generality.** The filed statements are already general: k ports, any commutative monoid, infinite vertex sets wherever the routes allow. Nothing narrower is filed, so no extra general target is added.
- **Placement (D2).** All suppliers are on main, so the maintainer can place this roadmap before ArithmeticTensorPricesPartII (merge order 519). PP §2.2(c) and the NoPatchRuleByDiagonalization parts could then cite it.

## For the maintainer

- **D2.** This roadmap could be placed before ArithmeticTensorPricesPartII (519) and PlanarPricesInPositiveCharacteristic (522). Otherwise the k = 4 case of §12 is stated both in PP §2.2(c) and here.
- **BooleanCircuitsAndBitArithmetic's Downstream consumers** (package #41747) list this roadmap as a consumer of 3.1. It is a comparison: §10(a) generalises 3.1.
- **Stale merge-order numbers.** The NoPatchRuleByDiagonalization triage cites merge-order positions 517/520 for ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic; ORDER.txt now has 519/522.
- **No suspicious instructions** were found in the issue, the pull-request texts or the fetched files.
