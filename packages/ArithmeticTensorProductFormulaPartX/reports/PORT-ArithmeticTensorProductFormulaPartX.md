# PORT-ArithmeticTensorProductFormulaPartX

- **Branch:** `roadmap/arithmetic-tensor-product-formula-part-x`, from `0f1edff` (main `c99ab60` with the worker's three CATZeroSpaces supplier additions).
- **Head commit:** `a9fe7aa` "ArithmeticTensorProductFormulaPartX: roadmap (README, Suggested.lean, metadata)". It touches only `TauCetiRoadmap/ArithmeticTensorProductFormulaPartX/{README.md,Suggested.lean,metadata.toml}`.
- **Build:** `lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartX.Suggested` →
  `⚠ [6517/6518] Built TauCetiRoadmap.ArithmeticTensorProductFormulaPartX.Suggested (3.8s)` and `Build completed successfully (6518 jobs).`
  There are 8 warnings, all "declaration uses `sorry`", one per theorem (lines 222, 238, 269, 338, 346, 359, 367, 379). Nothing else is reported.
- **Gate:**
  `gate ArithmeticTensorProductFormulaPartX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three results that the source collection's formal assemblies reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

Those assemblies assume that one scene, the star scene, has modular prices. PressureLawsAndTaggedPacketsPartII and ActivationOfProjectedProducts are written over that hypothesis. This tenth and last part of the ArithmeticTensorProductFormula family proves it, in four steps:
1. It develops the modular comparison ⪯ of rational tensors placed on a set of sites: transitivity, transport, products, sums into a label, nonvanishing, normalisation and roots. It proves that ⪯ is cut out exactly by the prices for the trivial absolute value of ℚ that respect it. This also gives the duality on 0/1 tensors that ArithmeticTensorPricesPartII §5.2 lists as not claimed.
2. It defines modular prices on arbitrary sets of sites, with their geometry, pull-backs, limits and the closedness of modular tables. It builds Euclidean modular prices in every dimension from dual-test prices and from the flats over ℚ of ArithmeticTensorProductFormulaPartIX.
3. Through stars and groves, richness, capacity (with a Gaussian inequality for cubes with an apex), clones and a rigidity lemma, it proves the step: a rich metric space with Euclidean charts through a point stays rich after an ℓ² product with the tripod T.
4. Consequences: every subspace of ℝ^m × T^A carries, on each finite subset, respecting prices whose pair distance is the metric. For every set of axes, the sites ℝ × (groves) carry respecting prices with the product distance, so the star scene has modular prices.

The pull request also adds three general sections to CATZeroSpaces: rigidity across two half-spaces (§5.3), wedges of rays (§6.4) and finite-support ℓ² products (§6.5).

## Roadmaps this one depends on that are still pull requests

The section check read these at the heads of the open pull requests that add them. All are earlier in the merge order or on main.
- ArithmeticTensorProductFormula
- ArithmeticTensorProductFormulaPartII
- ArithmeticTensorProductFormulaPartIII
- ArithmeticTensorProductFormulaPartIX
- ArithmeticTensorPricesPartII
- SpectralPointsOfPlacedTensors
- PlanarPricesInPositiveCharacteristic
- PressureLawsAndTaggedPackets

On main: ArithmeticTensorPrices, CATZeroSpaces (with the three added sections, on this branch), ContinuumRandomTrees and AsymptoticSpectra.

Only an open revision defines: none. The roadmaps ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open), TateShafarevichFiniteness (main) and ActivationOfProjectedProducts (board) are named in the Summary as what the roadmap serves. They are not suppliers.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the rule:
- it states the headline theorems: the duality 1.6(ii), products of lines and tripods 4.1, and the star scene 4.2(a′);
- it states the deep intermediate results 1.3(ii), 2.8, 3.6 and 3.11;
- it contains only definitions with real bodies, no padding, no sorry'd data and no `set_option`;
- it names 2.6 as not statable, because dual-test prices are defined in no pinned library.

The one Lean change is form (review note N02): the instance `Fact (1 ≤ (2 : ℝ≥0))` was global and is now `scoped` to the roadmap's namespace. It still feeds Mathlib's metric on `WithLp 2 (I →₀ X)` inside the file, but no longer reaches files that import the module. Imports are unchanged: three Mathlib modules, no Tau Ceti module needed. The gate reports `imports=0`.

**Signatures.** I appended `#check @name` for all 38 declarations to the module, built it once with the brief's build command, and restored the file. All 38 elaborated with no error. Every hypothesis is an explicit binder of its own declaration; the file has no section `variable`s. Each type agrees with its README statement:
- `ModularLE.trans` takes a finite nonempty site type and three layouts;
- `modularLE_iff_forall_respectsComparison` quantifies over every `W`, `P` with `IsPrice AbsoluteValue.trivial W P` and `RespectsComparison P`;
- `isRichSpace_of_isometry` and `exists_isPrice_respectsComparison_of_isometry` take `Fintype A` and an `Isometry` into `WithLp 2 (EuclideanSpace ℝ (Fin m) × PiLp 2 (fun _ : A => TripodSpace))`;
- `exists_isPrice_respectsComparison_starSceneSite` takes any `I`.

Scoping the instance changed no elaborated type.

## Supplier replacements and duplication removals

**Review remark C01, applied.** The units now stand in CATZeroSpaces on this branch, so the needs lines cite them by id:

| section | before | after |
| --- | --- | --- |
| 3.1 | CATZeroSpaces Layer 6 (its section on wedges of rays) | CATZeroSpaces §6.4 |
| 3.2, 3.4 | … (its section on finite-support ℓ² products) | CATZeroSpaces §6.5 |
| 3.10 | CATZeroSpaces Layer 5 (its section on rigidity across two half-spaces) | CATZeroSpaces §5.3 |

The Layer 3 Dependencies paragraph follows. I checked that each section states what is used:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | CATZeroSpaces §6.4 | yes (branch) | yes | the wedge on a nonempty ρ is a metric space with the tree distance; the star on ρ ∋ 0 is nonempty |
| 3.2 | CATZeroSpaces §6.5 | yes (branch) | yes | pseudometric, and a metric when the factors are; for copies of one space, Mathlib's `Finsupp.dist_def` metric |
| 3.4 | CATZeroSpaces §6.5 | yes (branch) | yes | Euclidean charts through the base point, applied with a two-point index set |
| 3.10 | CATZeroSpaces §5.3 | yes (branch) | yes | pseudometric with CN at every fraction (2.2(ii) supplies it); E any real inner product space; k continuous; the same three equalities |

**Duplication sweep.** I searched by object with `roadmaps grep` (README text at the 464–465 open heads and on main) for: modular comparison, star scene, tripod, grove, rich space, Euclidean charts, apex/pillar, capacity, clone, wedge of rays, modular tables, modular prices. No second owner turned up:
- Tripods occur elsewhere only as examples: the tripod cone of ContinuousRankLatticesAndFiltrationsPartII, the finite tripod of ContinuumRandomTrees and CATZeroSpacesPartII, and tripod metrics in SpectralPointsOfPlacedTensors.
- ArithmeticTensorProductFormulaPartIX's scope says it leaves exactly these objects to this part.
- The "modular prices" of ArithmeticTensorPrices on main are the other notion, which the Conventions keep apart.

In the pinned libraries (Mathlib and Tau Ceti `f98bd9c`) there is no Gaussian width, tripod, wedge or real tree; the only "tripod" hit is a docstring in `TauCeti/Combinatorics/Graph/Serre/DualGraph/Basic.lean`. The Loogle leads in `library-matches.md` have no hits for any of the 38 names; LeanSearch was down. All the Mathlib declarations the README cites exist at the pin.

Nothing was deleted for duplication. Ownership against the open pull requests was checked through the sibling heads the brief lists.

## Upstream-reader fixes

- **Summary, neighbours.** The paragraph named seven roadmaps, over the two to five the shape allows. It now names five: ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIX, ArithmeticTensorPrices, PressureLawsAndTaggedPacketsPartII and CATZeroSpaces. ArithmeticTensorProductFormulaPartIII and ArithmeticTensorPricesPartII stay in the layers and in the supplier contracts.
- **Summary, length.** The opening ran to 592 words. It is now 553 (math tokens counted as words), with no claim added or removed: the objects paragraph and the layer guide are tightened.
- **Mathematics.** I re-read every section and found nothing false, vacuous or unsourced to fix; the adversarial table below has the computations.

**Review remarks:**
- **C01:** applied (above).
- **C02:** already applied in the package. I verified it by grep: ActivationOfProjectedProducts and its Part IV, InterpolationAtRetainedPlacesPartV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealization all cite this roadmap as §4, §5, §7, §12(a), §12(b). So "the roadmaps that use this one cite it in a numbering of their own" is accurate.
- **N02:** applied (above).
- **N03:** `GroveSpace` and `StarSceneSite` already stand under the Layer 3 section comment.
- **N01:** not actionable in the port. It concerns the needs line of unit 6.4 in `TauCetiRoadmap/CATZeroSpaces/README.md`, which names "the remark on the four-point condition in the Examples of Layer 1". A port edits no other roadmap's folder. The worker can replace that item by "as in the Examples of Layer 1" in the route.

## Unresolved

- **PressureLawsAndTaggedPacketsPartII §§1.1, 1.13.** It is cited in prose and in the Scope as the owner of the recalled definitions, and is earlier in the merge order. It is still only a board design: not on main, not in an open pull request. `roadmaps resolve` lists line 37. When it reaches a roadmap pull request, add "PressureLawsAndTaggedPacketsPartII §1.13" to the needs of 1.1, 1.2, 1.5, 2.1 and 2.5, and "§1.1" to those of 2.4, with the Layer 1 and Layer 2 Dependencies. These are the edges FIX-RT~2 listed; its design does not cycle with them.
- **CATZeroSpaces §§5.3, 6.4, 6.5.** `roadmaps resolve` reports them missing "on main" (it checked main `4117d13`). They exist on this branch (commit `0f1edff`) and resolve when it merges; the section check accepts them here. Main has moved from `c99ab60` to `4117d13`; the resolver shows CATZeroSpaces there still ends at 5.2 and 6.3, so the ids are still free.
- **Questions the package review left for humans:**
  - Licence: some Lean definitions have the shape of OAI26lib's under other names.
  - Licence: the source repository's Apache licence has an unfilled copyright placeholder.
  - Not tested: the statements "proved in the collection's Lean development" rest on a library that was read as text and never built.
- **Untrusted text:** nothing read in this job asked for any action.

## Dependency check (final commit)

```
depcheck: 99 roadmaps, 429 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check (final commit)

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartIX (#8262 at 8144dc5); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| soft maximum, law (5) normalisation | β = Δ_S(2) at width w; w = 0 | soft_w(0, 0) = w·ln 2; soft_0(0, 0) = 0 = max | β costs W(S)·ln 2, as 1.6 step 2 uses | none |
| `softMax` junk values | w > 0 with every entry ⊥; empty index; w ≤ 0 | Σ exp = 0 → ⊥; empty sum 0 → ⊥; `sup ∅` = ⊥ | an all-zero block family gets −∞, as law (1) requires | none |
| `logCharge`, law (3) at the trivial v | c = 0; c = 3 | v(0) = 0 → ⊥, so P(0·T) = ⊥ (law (1)); v(3) = 1 → ln 1 = 0, so P(3T) = P(T) | matches "P(L, ct) = P(L, t) for c ≠ 0" | none |
| law (4) at the trivial v | any rational kernel | v(q) ∈ {0, 1} ≤ 1 | holds for every pure kernel, as the Conventions say | none |
| 1.1 heights | 3/4; 5; 1/3 | 4·¾ = 3 ∈ ℤ, 2·¾ = 3/2 ∉ ℤ; 5 ≤ 8, but 5 > 4; 2^k/3 ∉ ℤ | Check true | none |
| 1.1 API, products and sums | ¾ (k = 2), ½ (k′ = 1) | product 3/8: 8·3/8 = 3, so height 3 = k + k′; sum 5/4: 8·5/4 = 10 and 5/4 ≤ 8, so height 3 = max + 1 | true | none |
| 1.1 closeness | 2^b + 2^(−b); 1.5·2^(−b) at b = 1, 2 | z = 1 error 2^(−b). b = 1: 0.75 against z = 0 (0.75 > 0.5) and z = 1 (1.25). b = 2: 0.375 > 0.25 at z = 0; ≥ 3.6 at z = ±1 | Checks true | none |
| 1.1 closeness of a sum | e = e′ = 4 + ¼ at b = 2 | e + e′ = 8.5; at b − 1 = 1, z = 4 gives 8, error 0.5 = 2^(−1) | (b − 1)-close | none |
| 1.2 Check, entry 1 against 0 | c = 1, n = 1, 2 | \|1 − 2z\| ≤ ½ fails (1 at z = 0, 1 at z = 1); \|1 − 4z\| ≤ ¼ fails (1, 3) | ⪯ fails | none |
| 1.2 Remark, ⪯ against ⪯₂ | c = 3, ε = 0.3; ε = 0.1, c = 2 | 0.3n ≤ ⌊n/3⌋ for n ≥ 30 (9 ≤ 10 at 30); c′ = 10: ⌊n/10⌋ ≤ 0.1n and 10n ≥ 2n | both directions | none |
| 1.3 needs S nonempty (negative control) | S = ∅, t = 2, u = 1 (scalars) | pure kernels are 1, mixtures f ∈ {0, …, 2^⌊n/c⌋}; at c = 2, \|2^n − f − 4^n z\| ≥ 2^n − 2^(n/2) at the best z = 0 | (2) ⋠ (1) on no sites, so 1.3(i)'s "(L, t·d) ⪯ (L, t)" needs the hypothesis S ≠ ∅, which it has | none |
| `ModularLE.trans`, degenerate | X = ∅; one site | X empty: t = 0 and the mixture 0 works vacuously; one site: each side is "t = 0 or u ≠ 0" | consistent | none |
| 1.4(v), why the label | t = e₀⊗e₀, t′ = e₁⊗e₁, u = ⟨1⟩ on {a, b} | t + t′ = I₂ has flattening rank 2 > 1, so I₂ ⋠ ⟨1⟩; u⊗β = Δ_{a,b}(2) = I₂ | Check true | none |
| 1.4(vi) | t = (2), u = 0, one site, c = 1, 2 | c = 1: \|2^n − 2^n·1\| = 0 passes; c = 2: z = 0 gives 2^n, z = 1 gives 4^n − 2^n, both > 4^(−n) | (2) ⋠ (0) | none |
| 1.4(vii) Check | t = (2, 4) | t′ = (1, 2), integral with an entry 1; t = 2t′ | true | none |
| 1.5(i), zero-width price | block family (1, 0), (0, 1) on one leg; t ⊗ 0 | sum (1, 1) ≠ 0 → 0 = max(0, 0); ⊥ + 0 = ⊥ = P(0) | a price | none |
| 1.6(ii), Lean, degenerate | X = ∅; Y = ∅ with t = (1) | X empty: both sides true (P(0) = ⊥). Y empty: left false by 1.4(vi); right false, since the zero-width price gives 0 ≤ ⊥ | iff holds | none |
| 1.6 Check, one site | any price, t ≠ 0 | P(⟨1⟩) = P(⟨1⟩ ⊗ ⟨1⟩) = 2P(⟨1⟩), so P(⟨1⟩) = 0; t and ⟨1⟩ are images of each other | every price is 0 on nonzero tensors | none |
| 1.7 Check | I₂ against ⟨1⟩, A = {a} | log₂ of flattening ranks: 1 against 0 | separates, matching I₂ ⋠₂ ⟨1⟩ | none |
| 2.2(ii), the ℓ∞ Check | a = (0, 0), b = (2, 0), m = (1, 1), z = (1, −1) | d(a, m) = d(m, b) = 1; 4 ≤ ½ + ½ − 1 = 0 is false | excluded | none |
| 2.2(iii), multiples | r = 2 | 2·w·ln(e^(x/w) + e^(y/w)) = (2w)·ln(e^(2x/2w) + e^(2y/2w)) | r·P is a price at r·W | none |
| 2.5 Check | Y = ℝ², c ∈ {1, 2} | q = (0, 1): a(1) = e, r = 1; q = (0, ½): 2·½·e = e, r = ½ | two step values, so no modular prices | none |
| 2.6 Check | d_p(a, b) = g | P(wire_ab(2)) = g·ln 2 = d·ln\|X\| at \|X\| = 2 | agrees with 2.2(ii) | none |
| 2.7 Check | P_i = i·P | P_i(wire(2)) = i·‖a − b‖·ln 2 → ∞ | the bound of 2.3(iv) is needed | none |
| `hasModularPrice_of_finiteDimensional` | E = 0 | one site: W({x, x}) = W({x}) = 0 = dist | true | none |
| `tripodSet` distance | e₀ against 2e₁; e₁ against 2e₁ | ℓ¹: 1 + 2 = 3; \|1 − 2\| = 1 | the tree distance | none |
| 3.1 Checks | line_(1,1)(±1); ρ = {0}; (−1)·(1, 1) | both values (1, 1), 0 against 2; a half-line; the origin | true | none |
| 3.2 Check, a gap | tip_0(1), tip_1(2) | gap 1² + 1² = 2 = (√2)², the chart distance | true | none |
| 3.3 Check, three tips | v_r of norm 1, pairwise distance 2 | ⟨v_r, v_s⟩ = (1 + 1 − 4)/2 = −1, so v₁ = −v₀ = v₂, against ‖v₁ − v₂‖ = 2 | no common apartment | none |
| 3.4 Check, the base point | o = (1, 1); points (1, 2), (1, 0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; v/2 and w/2 both go to the origin, but ‖v/2 − w/2‖ = 1 | no chart through o | none |
| 3.5(v) | A = u, B = s ∪ v | W(u∪v) + W(A∩B) ≤ W(u) + W(s∪v), with W(s) ≤ W(A∩B); then telescoping over f(I) | the displayed form follows | none |
| 3.5 Check, intersecting not submodular | d(x, y) = 1, W(∅) = 0 | 1 + 0 > 0 + 0 | submodularity fails on disjoint sets | none |
| 3.6 | n = 0; n = 1 at c = 0 with D = 1.9, a = (1, 1); I = ∅ | gain(c, a) = a·√(2π)·Eξ⁺ = a; 1.9 ≤ 2 but 3.61 > 2; for I = ∅, gain(c, D) > 0 = Σ, so the hypothesis is false | theorem and Checks agree | none |
| 3.6 homogeneity | a = 2, c = 1 | (2ξ∗ − Σ\|ξ\|)⁺ = 2(ξ∗ − ½Σ\|ξ\|)⁺, so gain(1, 2) = 2·gain(½, 1) | true | none |
| 3.7 Check and step 5 | ι = ∅ with one apex at height a; D′ ≤ ρ(r² + A²)^½ | d(w, z) = 0 forces d(g(0), z) = a ≤ ρA; d(g(0), z)² ≤ D′² − ρ²r² ≤ ρ²A² | true | none |
| 3.8 parameters | d(t, z) = 5, D = 1, A = 2 | ρ ∈ (1, 2) gives ρA < 4 = d(t, z) − D | 3.7(ii) applies | none |
| 3.9 Checks | root against x ∈ right; x ∈ left, y ∈ right | root and x both lie outside left, so together; for the cross pair neither clause holds | true | none |
| 3.10 Check, and CATZeroSpaces §5.3 as used | f(τ) = ray_1(\|τ\|), k(τ) = τ | d(f(1), f(−1)) = 0 against 2; §5.3's hypotheses are 2.2(ii) and the three equalities of 3.10 | the cross pair is needed; §5.3 covers the use | needs line cites §5.3 |
| `isRichSpace_of_isometry`, degenerate | m = 0, A = ∅, Q empty or a point | the target is a point; on s, W({q, q}) = 0 = dist | true | none |
| 4.1 Check, four rays | ℝ (2 directions), T (≤ 3) with four rays at speed v_i > 0 | by pigeonhole two rays leave in one direction and backtrack | not reached | none |
| `exists_isPrice_respectsComparison_starSceneSite` | I = ∅ | the sites are ℝ and D = \|x₁ − y₁\| | true for any I, as 4.2(a′) says | none |
| 4.3 Check | e(i) = e(j) | G(x) = G(y) forces x = y, so tip(1) = G(−x) = G(−y) = tip(2), which is false | the injection is needed | none |
| scoped `Fact` instance (port change) | `#check @` of all 38 declarations | types of `GroveSpace`, `StarSceneSite` and the 4.2(a′) theorem unchanged; 8 `sorry` warnings | no statement changed | instance scoped |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (a), (b), Remark, Check | 1.1, 1.2 (Remark, Checks) | reworded: the product over sites is written over a finite set of sites, with the reason it gives the class of the filed `finprod` form |
| §2 (i)–(viii) | 1.3 (i)–(iv), 1.4 (v)–(viii) | same, (v) with its hypothesis on u |
| §3 (a), (i), (ii), Remark | 1.5(a), (i); 1.6(ii); 1.7 | moved: the Remark is its own section 1.7, status "T1 given 1.6" as filed "T1 given (ii)" |
| §4 (a), (b), (i)–(v) | 2.1–2.3 | moved (split into three sections); statements same |
| §5 | 2.4, 2.5 | cited: the sites, steps and mixes with laws (i), (ii) are recalled from PressureLawsAndTaggedPacketsPartII §1.1, and "has modular prices" from its §1.13(e). The statements are the filed ones and the laws keep the labels (i), (ii); the scene itself is cited to PressureLawsAndTaggedPackets §1.1, the filed "§1(a)" |
| §6 (a), (b) | 2.6, 2.8 | same; statuses as filed |
| §7 (a), (b), (i)–(iii) and the addition to CAT Layer 6 | 3.1–3.3; CATZeroSpaces §§6.4, 6.5 | reworded: "flat maps" are "apartments of the star scene", and groves are on any set I with ℕ the filed case; the addition is the two CATZeroSpaces units, cited by id |
| §8 (i)–(iv) | 3.4, 3.11, 3.12 | reworded: "flats through o" are "Euclidean charts through o"; (iv) for every set of axes, ℕ included |
| §9 (i)–(v) | 3.8, 3.7(ii), 3.7(iii), 3.5(iv), 3.5(v) | moved; statuses as filed; the cube inequality inside the route of (iii) is its own section 3.6 |
| §10 | 3.9 | same |
| §11 (a), (b) and the addition to CAT Layer 5 | 3.10, 3.11; CATZeroSpaces §5.3 | same; (a) "T1 given CATZeroSpaces §5.3", as filed "T1 given the addition" |
| §12 (a), (b) | 4.2(a), 4.3(b) | same; statuses as filed; (a′) and (b′) added beside them, each said to contain the filed statement |
| §13 (a), (b), (c) | 4.4(a), (b); (c) in Scope and ownership, last paragraph | same; all thirteen differences carried |
| Why it matters, the end goal | Summary, first two sentences | reworded |

The port changed no filed statement. Its only edits on filed sections are the needs-line ids of 3.1, 3.2, 3.4 and 3.10, which cite the filed additions by the ids they now carry.

## Beyond the filed text

All of the following is unchanged from the accepted package; the port adds none of it:
- 1.5(i′) and the remark after 1.4(v) that (v) holds for every u;
- 2.2(iii′) and 2.7;
- the Gaussian inequality as section 3.6, with the hypothesis only for c > 0 (stronger than the library's form);
- 4.1, 4.2(a′) and 4.3(b′); groves on any set of axes in 3.2, 3.3 and 3.12;
- the clause-label correspondence in the Conventions;
- the comparisons: ATG in 1.2; AsymptoticSpectra in 1.6; ContinuumRandomTrees and CATZeroSpacesPartII in 3.1; ContinuousRankLatticesAndFiltrationsPartII in the Scope;
- the Checks, the Examples and the Lean file.

The port adds only form: the five-roadmap neighbour paragraph and the shortened opening.

## Doubts about the filed text

- I did not open OAI26lib (the openai/math repository at commit `25d68c0`) in this job. The statuses "proved in the collection's Lean development" stay as filed. The accepted package review read the 56 cited files at that commit and found the named declarations with the stated hypotheses.
- No filed statement seems false to me. The degenerate case the 1.3 row computes (S empty, where (2) ⋠ (1)) is excluded by the filed hypothesis "S finite and nonempty".
- No slip was corrected.


Pull request: #8408 (roadmap/arithmetic-tensor-product-formula-part-x at a9fe7aa)
