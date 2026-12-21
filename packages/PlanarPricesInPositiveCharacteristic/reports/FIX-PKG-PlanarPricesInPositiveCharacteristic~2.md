# FIX-PKG-PlanarPricesInPositiveCharacteristic~2

Repair round on the review REV-PKG-PlanarPricesInPositiveCharacteristic (board pull request #40911, head e50c9e3). Files changed: `README.md`, `Suggested.lean`, `sources.toml`, `additions.json`, and the new unit `additions/price-systems-are-local-prices.md`. `metadata.toml` and `design/plan.json` are unchanged; the plan's one gap already names this addition. C01 was applied (3.2, step 2), so it has no section here.

## F01 (P1) — applied

Old: §2.2 left the inputs' proofs to library modules; Scope excluded them and the polygon calculus of 3.2. New: §2.2 states the flavour-free certificates (open lifts, sparse minors, names, panels, separators, amounts, mesoscopic separators), §2.3 the polygons (initial, energy, thinness, spots, children, masks); old 2.2/2.3 are 2.4/2.5; 2.4 cites 2.2; 3.2's route is in full from 2.3; exclusions removed.

## F02 (P2) — applied

§1.5 and `PriceSystem.toLocalPrice`/`PriceSystem.isLocalPrice` removed; `price-systems-are-local-prices` is now ArithmeticTensorPrices §9.4, end of Layer 9, keeping the zero-tensor convention and Checks soft_g(0,0) = g, soft_g(g,−∞) = g. README-only: that supplier's Lean file restates no Layer 9 law. Needs lines of 1.4, 5.1 name "Layer 9 (its section on price systems as local prices)": the section check found §9.4 UNRESOLVED.

## F03 (P2) — applied

Old: "additive under ⊗ … from a finite menu". New: "with the value 0 at zero tensors, additive under tensor products of nonzero objects … from a finite menu containing a nonzero object", the definition of ArithmeticTensorPricesPartII §8.4. The zero-wire test now reads only p(0) = 0.

## F04 (P2) — applied

§6.2 Check: "from the corner 1" → "from the corner 2". With 1 = (0,0), 2 = (1,0), 3 = (1,1) the two distances from corner 2 are 1 + 1 = 2, and V₁ = (2 + √2)/2 ≈ 1.707 lies between √2 ≈ 1.414 and 2.

## Checks run

**Elaboration.** From `content/`, `lake env lean` on `packages/PlanarPricesInPositiveCharacteristic/Suggested.lean`: exit 0, no errors, 7 warnings `declaration uses 'sorry'` (the 7 headline theorems). The file has 25 declarations, the 27 of the package run less the two 1.5 names. No `set_option`, no `lemma`, no sorry'd data.

**`#check @name` comparison.** A scratch copy with `#check @name` for all 25 declarations elaborates. The theorems agree with their README sections, unchanged since the package run:

- `not_hasExactResolutionMod : ∀ {m : ℕ}, 2 ≤ m → ¬HasExactResolutionMod m` (3.3);
- `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` (convex C, nonempty S; 5.2);
- `exists_spectralPoint_scale_mul_logb_eq_dist` (p prime, #S ≥ 2, some a > 0; 6.3);
- `exists_isGeometricPrice` (6.4(b));
- `exists_priceSystem_sharedBitPrice_eq` (6.4(c));
- `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` (6.4(d));
- `not_hasCheapResolutions` (6.4(f)).

The definitions are the suppliers' carriers named in the Conventions. Neither the README nor the Lean file mentions `isLocalPrice` or `toLocalPrice`.

**Depcheck gate** (`gate --depcheck … --order merge-order/ORDER.txt --movable`):

```
depcheck: 59 roadmaps, 208 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

**Sections gate** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

A probe with `ArithmeticTensorPrices §§8.4 and 9.4` on the Needs line of 1.4 gave one `UNRESOLVED … ArithmeticTensorPrices §9.4: not in the README`. The check writes only this README into a clone of content main and applies no additions. Hence the Layer-level wording on the Needs lines.

**Other checks.**

- `additions.package_problems`: 0 problems. `apply_package` places the unit as `### 9.4 Price systems as local prices` at the end of ArithmeticTensorPrices Layer 9, after the Checks of 9.3 and before its Examples.
- `depgraph.sign_problems`: 0 problems, both against the package-run README and as new.
- `gates.manifest_text_problems` on `sources.toml`: 0 problems (OAI26lib locator 789 characters, version note 684).
- Scan for absolute paths, home directories and source line locators in the README, Lean file, manifest and unit: none.
- 7-word overlap of the README and the unit with the cached library texts: four hits. Two are the phrase "a map is sparse up to k (when)", a definition's name; two are runs of the symbols u, v.

## Adversarial pass

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| ATP 9.4 (unit): price system → local price at δ | two-site rank-one block pair; a zero summand; δ(S) = g with a nonzero summand of price g | soft_g(0,0) = g·log₂2 = g; soft_g(g,−∞) = g; soft_g(g,0) = g·log₂3 ≈ 1.585g ≠ g | holds; the value −∞ is needed | none |
| Summary: additivity on nonzero objects (F03) | wire T of price 1 and the zero tensor | p(0 ⊗ T) = p(0) = 0, p(0) + p(T) = 1 | unrestricted form false, restricted form consistent | applied |
| 6.2 Check, three corners (F04) | (0,0), (1,0), (1,1) | from corner 1: 1 + √2 ≈ 2.414; from corner 2: 2; V₁ ≈ 1.707 | corner 2 is right | applied |
| 2.2 Check, areas at one vertex | flows x, −x, y, −y and x, y, −x, −y; random integer x, y | totals 0 and 2(x₁y₂ − x₂y₁); random draws −146, 80, 50 equal to 2·wedge | limited by 0, and by 2 not 1 | none |
| 2.2(e) constant K = 1025^(4096b)(4Q+1), Q = 2a, b = 8a | a = 0, a = 1 | 1; 9·1025^32768 | a = 0 gives singletons, consistent | none |
| 2.2(g) mesoscopic conditions | a = B(2·10^900), Q = B(10^902), b = 10^905·T, K = B(10^950) | 2^(2·10^900T+1) ≤ Q; 4Q ≤ 2^b; 11·4096·10^905 + 10^902 + 3 ≤ 10^950 | hold for T ≥ 1 | the Check first said "rounds" for the depth b (rounds are 4096·b): fixed |
| 2.3(e) energy drop | N = 5, sites 0 < 1 < 2 < 3; widths (1,1), k = 3 | diagonals 12, sides 8 and 10; differences 4 = 2(c−b)(N−d+a), 2 = 2(b−a)(d−c); 36 → 18 | drop 18 ≥ k | none |
| 2.3(c) cut budget | N = 4, k = ⌊w/17⌋, w = 17, 100, 1000 | 64w + 16⌊w/17⌋ ≤ 65w; 302w ≤ 1000w | holds | none |
| 2.3(f) masks | a pair (5,1) on a leg | 5 ≥ 2² | masked weight 0 | the Check first took a rule small at width 2 carrying 5 (impossible); now width 3 |
| 3.2 step 2, count (C01) | D = 3, w = 100, k = 40 | ⌊40/6⌋ + ⌊100/6⌋ = 22 ≤ 33 = ⌊100/3⌋ | holds; denominators 2D, 4D, … | applied |
| 3.2 step 3, depth | K = 1: N = 4, J = 17 | depth 64·17·256 + 1 = 278529; energy bound at w = 17: 139264 < 278529 | holds | none |
| 3.2 step 4, exponent window | M = 1, L, H > 2, e = 0 | −Lw ≤ 0 ≤ (H+1)w; (−L+1)w < 0 < Hw for w ≥ 1 | holds | none |
| Scope: owner of 2.2–2.3 | ArithmeticTensorPricesPartII (open pull request, earlier in the order) | a first draft said it "can cite them", an upward citation | refused | wording removed, also from Downstream consumers |

## Citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ArithmeticTensorPrices §8.4 and Layer 9 (§9.4) | content main a47988c, ArithmeticTensorPrices README §8.4; §9.4 is this package's addition unit | yes: local prices and width functions; price systems as local prices | Needs line names Layer 9 (section check) |
| 5.1 | ArithmeticTensorPrices Layer 9 (§9.4); ArithmeticTensorPricesPartII §1.1 | addition unit; ArithmeticTensorPricesPartII at #6991, §1.1 | yes | Needs line names Layer 9 |
| ATP 9.4 (unit) | ArithmeticTensorPrices 8.1–8.4; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | content main a47988c; SpectralPointsOfPlacedTensors #6836 at 811058e | yes: soft maxima, block families, flexible and local prices; grouping, ordinary sums, prices, price systems with padding, condition (i) of 5.1 | — |
| 2.2 | ArithmeticTensorPricesPartII §8.1; OAI26lib | §8.1 at #6991 (maps, area identity, derivability, scales); OAI26lib DiskSpec line 22–57, SeparatorSpec line 46–141, SeparatorGraded line 232–246, MesoSpec line 74–94, Map, Disk line 57–84, DiskBasic line 152 | yes: each of (a)–(g) is a class of these modules, with the library's constants | proofs: DiskRouting line 388 and 838, SeparatorTree line 499, DiskPanel line 305, SeparatorConstruction line 97–104, SeparatorNumeric line 32, SeparatorMeso line 70–85; Scale line 34 (gap = 10^900) |
| 2.3 | ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1; OAI26lib | PatchInitial line 90–100; PatchPolygon line 307, 326–372, 429–436; PatchCut line 130–135; PatchDecoder line 234–290; PatchUncross line 79–106, 116–168, 278–282; PatchSpec line 36–46; PatchFinish line 160–229; Exact line 54–79 | yes | PatchDecoder fetched this round; the dyadic route reuses spot, child and thin: PatchStraighten line 199–289 |
| 2.4 | 2.1, 2.2; ArithmeticTensorPricesPartII §8.1; OAI26lib | GrammarStep line 709–711 (needs HasPanelCert, HasOpenLift, SparseGenus, HasSeparator); PhaseA line 143 (SparseGenus, HasMeso); HostSimulate line 457 and PhaseBOutput line 540 (none); NoPatch line 23–35 | yes | the reductions are outlined, as Conventions say |
| 2.5 | 2.1, 2.4; ArithmeticTensorPricesPartII §8.1 | — | yes | renumbered from 2.3 |
| 3.2 | 2.1, 2.3, 3.1; ArithmeticTensorPricesPartII §8.1; SpectralPointsOfPlacedTensors §9.1 | Exact line 33–39 (Resolution), 105–141 (depth_lemma), 143–160 (straighten), 163–188 (impossible) | yes | route in full from 2.3 |
| 3.3 | 2.5, 3.1, 3.2 | — | yes | renumbered citation |

Line numbers are those of the cached texts of OAI26lib at commit 25d68c0.

## Maintainer notes

- GaussianModelsFromPlanarPrices (design accepted, after this roadmap in the order) plans the same ArithmeticTensorPrices §9.4 addition. At its package stage it should cite §9.4 and add nothing. This replaces the package report's note asking it to cite §1.5. If both packages carry the unit, the second to merge renumbers its addition and its citations.
- At the port, ArithmeticTensorPrices needs two list lines that a package cannot carry:
  - a Layer 9 Dependencies sentence: "9.4 uses 8.1–8.4 and SpectralPointsOfPlacedTensors 1.3, 1.4, 4.1, 4.2 and 5.1";
  - a Downstream consumers entry for this roadmap (1.4, 5.1).
- After the port, the Needs lines of 1.4 and 5.1 can cite `ArithmeticTensorPrices §§8.4 and 9.4` and `ArithmeticTensorPrices §9.4`.
- Removed Lean names: `PriceSystem.toLocalPrice` and `PriceSystem.isLocalPrice`. The unit has no `.lean` part, as ArithmeticTensorPrices states Layer 9 in its README only.
- Renumbering in Layer 2: old 2.2 → 2.4 and old 2.3 → 2.5; the new 2.2 and 2.3 precede their users. No roadmap or package outside this one cites these numbers (search of the board and content main).
- 2.2 and 2.3 are owned here because ArithmeticTensorPricesPartII, whose inputs (a)–(e) rest on them in the library, is an open pull request, not on main. If that roadmap is revised to own them, they move there and this roadmap cites them.
- The routes of 2.2, 2.3 and 2.4 are outlines of the library's steps, which Conventions ("Sources and route detail") now say. 3.2 and 2.5 are in full given them.
- OAI26lib `PatchDecoder.lean` was fetched through the sources service (author's page, the repository at 25d68c0) into a scratch manifest. The package entry for OAI26lib lists every module read, with `cited_for` extended by 2.4 and 2.5.
