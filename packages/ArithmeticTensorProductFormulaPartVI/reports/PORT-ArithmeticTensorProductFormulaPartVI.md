# Port report: ArithmeticTensorProductFormulaPartVI

- **Branch:** `roadmap/arithmetic-tensor-product-formula-part-vi`, from `1d79939`. That commit is main plus the supplier addition RegretMinimizationAndEquilibria §2.3, which the worker applied before the port.
- **Head commit:** `29c6cc16b7e2d8a4f1cdada28f419dec4386526d`, "ArithmeticTensorProductFormulaPartVI: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVI/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed in the port commit.

## Build

`lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartVI.Suggested`:

```text
Build completed successfully (5078 jobs).
```

There are **3 warnings**, all `declaration uses 'sorry'`, at `Suggested.lean` lines 172 (`exists_laneMixer_deck`), 192 (`isMixed_repack_of_bank_le`) and 252 (`dist_le_of_far_pair`). There is no other message.

## Gate

```text
gate ArithmeticTensorProductFormulaPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
```

**Dependency check** (`gate --depcheck … --movable`). It shows no UPWARD, CYCLE or `moved:` line:

```text
depcheck: 83 roadmaps, 328 edges, 0 problem(s)
```

**Section check** (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation resolver.** It reports one cross-roadmap lead and no Lean name missing:

```text
265: RegretMinimizationAndEquilibria §2.3: RegretMinimizationAndEquilibria has no 2.3 (checked main)
```

The resolver reads main at `d6212b7`. §2.3 is the supplier section that this branch adds in `1d79939` (`### 2.3 Multiplicative weights against best responses`, the last unit of its Layer 2), so the lead is the addition itself, not a missing section.

## Draft pull request body

The ten-part arithmetic tensor product formula family serves three end goals, each stated given named inputs. For elliptic curves over ℚ: every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions), and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing). For abelian varieties over number fields: Ш is finite (TateShafarevichFiniteness). This part reaches them through ArithmeticTensorProductFormulaPartVII. Its layer-by-layer compression of networks, the *press*, is to prove one input of the induction on the dimension in ArithmeticTensorProductFormulaPartIX. That induction gives flats over ℚ in every dimension, and from them ArithmeticTensorProductFormulaPartIII derives the arithmetic statements. This roadmap is the geometric half of the press, with no circuit and no arithmetic. It works for every class of pseudometrics, the family's case being the wire pseudometrics of dual-test prices over ℚ, and no statement assumes that a flat exists or fails. It builds fabrics: port graphs on a finite abelian group of lanes, with a potential a·W + b·V. It also builds moves that regroup a fabric, priced by quotes against every member of the class within given caps. On these it proves five things:
- bills on a move's pattern certify that the move is sound;
- the waist: for a member d ≤ 1 with d(a, b) ≥ 0.999 and d(a, c), d(b, c) ≤ 1/2, every point y has d(c, y) ≤ 0.99. This gives the shrinking move;
- refreshing from a mesh;
- strategies from meshes: m shrinking phases and one refreshing phase, sound with factors 1 and 1/4;
- a deterministic deck of (n + l + 1)·2^k linear mixers of 𝔽₂^n × 𝔽₂^l, from multiplicative weights against best responses, whose least-bank member makes every fabric mixed.

`Suggested.lean` states the short deck, the mixed repacking and the waist. Its docstring says why certificates and strategies, which quantify over moves, are not statable at the pins.

## Dependencies still in pull requests

Cited on *Needs:* lines (the section check reads each at the head of its pull request):
- ArithmeticTensorPricesPartII;
- PlanarPricesInPositiveCharacteristic;
- ArithmeticTensorProductFormulaPartII.

Cited only in Scope and ownership and in the supplier contract under ArithmeticTensorProductFormulaPartII, as the owner of the CN inequality that Part II's §4.5(f) cites:
- ArithmeticTensorProductFormulaPartIII.

All four are earlier than this roadmap in the merge order. RegretMinimizationAndEquilibria §2.3 is not a pull request of another author: it is this branch's supplier addition.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the Lean form, so it is carried byte for byte (checked with `diff` against the package's file):
- the three statable headlines: 2.5(iii) `exists_laneMixer_deck`, 2.7(v) `isMixed_repack_of_bank_le` and 5.2(e) `dist_le_of_far_pair`;
- the 21 definitions they need;
- no padding, sorry'd data or `set_option`.

The imports are `Mathlib.Algebra.Field.ZMod`, `Mathlib.GroupTheory.Nilpotent` and `TauCeti.Analysis.Fourier.BooleanCube.Walsh`, all present at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). The build above uses them.

**Signatures.** I appended `#check @…` for all 24 declarations to the file in place, elaborated it once with the build command above (exit 0, 24 elaborated types, no error), and restored the file; `diff` against the package's file shows no difference.
- The elaborated types agree with the README statements. Every binder stands in the declaration's own signature: no section `variable` is used.
- `dist_le_of_far_pair` keeps `[Finite I] [Nonempty I]`.
- `isMixed_repack_of_bank_le` keeps `[Fintype D] [Fintype B]` and has no hypothesis n = h + k, as README 2.7(v) says.
- Nothing changed after the comparison.

## Changes from the package

1. **The end goals, under their current names** (a fix an upstream reviewer would flag). The package's Summary cited TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses. Those three texts now carry other names:
   - the Tate–Shafarevich text merged to main as `TauCetiRoadmap/TateShafarevichFiniteness`, in commit `194b7d9`, "TorsorPointsAndPairingIncrementsForTateShafarevichClasses: roadmap … Rename the roadmap to TateShafarevichFiniteness";
   - the open pull request of the rank text renamed it RankAndOrderOfVanishing, in commit `55e1006`, "Rename the roadmap to RankAndOrderOfVanishing", after `06b5cfb8` "RankAndOrderOfVanishingForRationalEllipticCurves: roadmap";
   - the open pull request of the zeros text renamed it ZerosOfEllipticLFunctions, in commit `8cae905`, after `f18bb59` "TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions: roadmap".

   The Summary now names ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, which are also the names the filed text uses.
2. **Summary length.** The package's overview ran to about 650 words. I tightened its two opening paragraphs and moved the guide to the layers under `## How to read the build`, directly after the overview, as the shape allows. The overview is now about 550 words, most of the excess being the formulas of the four headlines. No claim was added or removed.
3. **Review C01, applied.** The *Needs:* line of 2.5 now reads `RegretMinimizationAndEquilibria §2.3` in place of the layer form, since the unit is on this branch. The section check passes with it (above).
4. **Review N01, applied and extended.** Bare clause labels of other sections in the routes now name their section:
   - Layer 6: 6.2(ii) and 6.3(iii) in 6.3 and 6.4; 6.2(ii), 6.4(iv), 6.4(v) and 6.4(vi) in 6.5.
   - Layer 5, the same pattern: 5.2(e) in 5.3; 5.3(f) and 5.3(g) in 5.4; 5.4(i) and 5.4(h) in 5.5.
5. **Review C02**, the missing ids on the *Needs:* lines of 2.7, 6.4 and 7.4: already applied in the package, so no change was needed. **Review C03**, two adders of one id: see Unresolved.

`metadata.toml` is unchanged: `topic = "math.CO"`, `core = true`. The roadmap builds port graphs, 𝔽₂-linear mixers and metric certificates, which is combinatorics, a core area. Parts II and III have `core = true` too.

## Supplier replacements and duplication removals

None new. No target was removed and no restatement was found to delete.

| object | searched | result |
|---|---|---|
| fabrics, packets, packet errors, mixers, decks, banks | `roadmaps grep -i 'mixer\|lane fabric\|fabric on lane\|packet error\|short deck'` at 434 open heads and main; Mathlib and Tau Ceti at the pins | only unrelated "mixer"s (QuantumOptimization, ExchangeablePartitions): owned here |
| the waist, meshes with a centre property | `roadmaps grep -i '99/100\|waist\|midpoint discount\|centre property'` | no other statement: owned here |
| multiplicative weights against best responses | `roadmaps grep -i 'against best responses\|multiplicative bound of Hedge'` | only RegretMinimizationAndEquilibria §2.3 (this branch): cited |
| classes of pseudometrics, Busemann convexity, crossing inequality | ArithmeticTensorPricesPartII §§6.1, 6.2 at head `571f6d5` (`IsWireMetricClass`, `IsBusemannConvex`, `SatisfiesCrossingInequality` there) | cited in the README. Restated in `Suggested.lean` as `IsPseudometricClass` and the two laws, field for field identical, because a roadmap file cannot import another; the names are in this roadmap's namespace, so no fully qualified name repeats one of that roadmap |
| the CN inequality for classes | ArithmeticTensorProductFormulaPartIII §6.1(a) (head `23a8442`), cited as ArithmeticTensorProductFormulaPartII §4.5(f) | cited |
| Walsh calculus, code orthogonality | Tau Ceti `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh` (Walsh.lean), `TauCeti.expect_mul_eq_sum_walshCoeff` (Plancherel.lean), `Submodule.sum_addChar_dotProduct` (CharacterSum.lean), all at `f98bd9c` | cited; `laneCharacter` is defined through `TauCeti.walsh` |

Ownership against open pull requests was checked with `roadmaps grep` and `roadmaps show` at their heads. `roadmaps overlaps` lists no pull request that changes this roadmap, drops an id it cites, or adds an id it adds.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 (*Needs:*, route) | RegretMinimizationAndEquilibria §2.3 | yes, on this branch (`1d79939`), last unit of its Layer 2 | yes | rows against best responses: entries in [0, R], R > 0, nonempty finite columns, 0 < ε ≤ 1, v > 0, every q in the simplex has a row of mean ≤ v; then R·log #columns ≤ ε²·v·N gives N rows with column sums ≤ (1 + 2ε)·v·N. Used at ε = 1 with R = (k + 1)·2^k (2.3(i)), v = k + 1 (2.4), N = (n + l + 1)·2^k ≥ 2^k·(n + l) ≥ (R/v)·ln #columns |
| 2.5 (comparison) | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | the additive bound Δ·(T·log n/2)^(1/2), used only in the comparison |
| 5.2 (unchanged, rechecked) | ArithmeticTensorPricesPartII §§6.2, 8.4 | yes (head `571f6d5`) | yes | the four class properties; §8.4(a): d_p satisfies the two laws; §8.4(c): compactness and insertion along a map with two left inverses; step 5 of its route: the class for ℚ |
| 5.2 (unchanged, rechecked) | ArithmeticTensorProductFormulaPartII §4.5 | yes (head `06f62f9`) | yes | clause (f): d(o, z)² ≤ (1 − t)d(x, z)² + t·d(y, z)² − t(1 − t)d(x, y)², cited from ArithmeticTensorProductFormulaPartIII §6.1(a) |
| 5.2 (unchanged, rechecked) | CATZeroSpaces §1.1 | yes (main) | yes | condition (ii) of `isCATZeroSpace_tfae`, the CN form at t = 1/2 |
| 5.2, 3.5, 6.1 (unchanged, rechecked) | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes (head `031ad26`) | yes | §1.2(a): d_p is a pseudometric; its API: pull-backs and positive multiples; step 1 of the route of §4.2: 𝒞_K is a class |
| Scope, contract (unchanged) | ArithmeticTensorProductFormulaPartIII §6.1(a) | yes (head `23a8442`, newer than the package's) | yes | the CN inequality for every class with the four properties of ArithmeticTensorPricesPartII §6.2 |
| 2.1, 2.2 (unchanged) | BooleanFunctionAnalysis §§1.1–1.4; FourierDeligneTransform §0.2 | yes (main) | yes | §1.4: coefficient of the normalised convolution is the product; §0.2 API: the transform of the indicator of U is #U times the indicator of U^⊥ |

The Layer 5 and 6 edits change only references inside this roadmap.

## Adversarial pass

These rows cover the changed text and the headlines, with the numeric Checks recomputed. I computed the values with a Python model of the definitions (`python3 -I`, scratch scripts). The other rows of the package's and the reviews' passes are unaffected, since no statement changed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, end goals | the three names against main and the open heads | TateShafarevichFiniteness on main is the merged TorsorPoints text (Summary on reduction to the period bound, OAI26TSF); RankAndOrderOfVanishing (head `12317da`) and ZerosOfEllipticLFunctions (head `a88d793`) are the renamed texts | the old names no longer exist as roadmaps | names updated |
| 2.5 via RME §2.3 at ε = 1 | n = k = 10, h = l = 0; n + l = 0 | R = 11264, v = 11, R/v = 1024; need N ≥ 1024·ln 1023 ≈ 7096.8; N = 11264; additive Hedge needs ≈ 9.08·10⁵; n + l = 0: no column | holds | Needs line cites §2.3 |
| 1.1 packets | k = 2, u = 1; all k ≤ 4 | H_1 = {(0, 0), (0, 1)}, P_1((0, 1)) = {(0, 1), (1, 1)}, P_1(0) = {0, e_0}; #P_u(r) = 2^u and #H_u·2^u = 2^k for all u ≤ k ≤ 4 | holds | none |
| 1.3 loop on ℤ/2 | widths 1 | W = 2, Σ load = 4, level = 3, energy = 8, V = 4, potential at (1, 1) = 6 | holds | none |
| 1.4 unmixed fabric | k = 6, 7 | loss 6048 = (3/2)·64·63 ≤ 7168 (energy 128); 24384 > 16384 (energy 256) | holds | none |
| 2.7 repair | k = 7, coordinate 6 moved to 0 | loss 192, energy 256 | holds | none |
| 2.1(i) | f = (3, 1) | f̂ = (4, 2); Plancherel 20 = 20; correlation at a = 1: 12 = 12 | holds | none |
| 2.2(c) | Γ = 𝔽₂², H = {00, 10}, f = 1_H | H^⊥ = {00, 01}; 16 = 16; over H instead: 8 | holds | none |
| 2.3 | identity on 𝔽₂ | L(id, 1) = 1, L(id, 0) = 3 = 2² − 1 | holds | none |
| 2.4 | the six mixers of 𝔽₂² | Σ over nonzero w of L = 5 for each; point mass: min L = 1 at each w | holds | none |
| 2.6(i), (ii) | n = k = 1, f = (3, 1) | dispersion 26, 2·26 = 52 = 3·16 + 1·4; centred 2; 26 − 2 = 24 = 3·16/2 | holds | none |
| 4.1, 4.2 rates | k = 0, 10, 20; #S = 4, #C = 1, A = 2 | δ = 8.485, 0.8795, 0.0380; α = 20; c_W/a = 0.999992 (r = 0), 1601.999992 (r = 1) | holds | none |
| 5.1(d) | #s = 16, μ = (3, 1) | labels 2 and 1, total 3 ≤ 4 | holds | none |
| 5.2(e), `dist_le_of_far_pair` | the CN route at t = 1/2; Euclidean lens | 4d(m, c)² ≤ 1 − 0.998001, so d(m, c)² ≤ 0.00049975 ≤ 0.0025; d(m, y)² ≤ 0.75049975 ≤ 0.81; d(c, y) ≤ 0.0224 + 0.8663 = 0.889 ≤ 0.99; lens 0.8663 | holds | none |
| 5.3 constants | q₀ = 0.99999 | 8(1 − q₀) = 8·10⁻⁵; stationary bound 0.99992 | holds | none |
| 5.5 sizes | #D = 1, b = 4; #D = 6, b = 6 | G = 16, 16 directions, α coefficient 8; G = 384, 2401 directions, α coefficient 343 | holds | none |
| 6.1 path, translation meshes | 25 points; M = 4, 8, 16 | least mean distance 156/25 = 6.24 > 3; (M − 1)² > M | holds | none |
| 6.2 cut | k = 3 | cut(0, 1, 3, 9) = 3, 3, 1, 0 | holds | none |
| 6.5 room | #D = 6 | 16·13² = 2704; 2^11 = 2048 < 2704 ≤ 4096 = 2^12 | holds | none |
| 7.2 | d = 2 | #D_0 = 8, size_0 = 144 ≤ 1024; #D_1 = 6561, size_1 = 104992 ≤ 144⁴ = 429981696 ≤ 2^40 | holds | none |
| 7.3, 7.4 | rise 1.000001 and 1.00001 | 0.999992999992 < 1; 1.00000199992 > 1; bound 1/0.999992 = 1.000008; 1633.999992 ≤ 2500; last > 9.21·10⁶ | holds | none |
| `exists_laneMixer_deck`, `isMixed_repack_of_bank_le` (elaborated types) | the `#check` above | hypotheses n = h + k for the deck; a deck, a mixer of least total bank, any fabric on 𝔽₂^n × 𝔽₂^l, `Fintype D`, `Fintype B` for the repacking | as README 2.5(iii), 2.7(v) | none |

## Unresolved

- **Downstream consumers of the supplier.** RegretMinimizationAndEquilibria's list of downstream consumers has no entry for this roadmap (2.5 uses its §2.3). The port edits no other roadmap's folder, so the worker may add one line to that list when it reviews the addition.
- **Two adders of one id (review C03).** The design of ArithmeticTensorProductFormulaPartIV on the board plans its own RegretMinimizationAndEquilibria §2.3 (with balanced splits as a part (b)). This branch adds §2.3, so Part IV renumbers its addition and its citations if this merges first; it could instead cite this §2.3 for its part (a).
- **Old end-goal names in sibling parts.** ArithmeticTensorProductFormulaPartII's README at its open head still names TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses in its Summary. That is outside this roadmap.
- **Resolver lead.** `RegretMinimizationAndEquilibria §2.3` is found nowhere on main at `d6212b7`. It is this branch's addition, and it resolves once `1d79939` reaches main.

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Scope paragraph | Summary; Conventions; Scope and ownership | reworded, as in the design; the family's parts are named as filed |
| What the statuses mean | Conventions, "Sources and status" | reworded; T1 and T2 as filed (T2 in the sense a cited roadmap of the family uses it) |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded. The addition to RME after §2.2 is RegretMinimizationAndEquilibria §2.3, on this branch. Parts IV and V, later in the merge order, are named in prose; the mesh is defined here (6.1) |
| Notation and conventions | Conventions; 1.1 | same |
| §1, statement and (M) | 7.1 ((M)); the Remark of 7.1 (the Lean's steps); ArithmeticTensorProductFormulaPartVII named in prose | moved, as in the design; status as filed (statement; route in Part VII; only step (1) proved here, by 7.4(iv′)) |
| §2(a)–(c), (i)–(iii) | 1.2–1.4; 1.3(i), 1.3(ii), 1.1(iii) | reworded / same |
| §3(a)–(d) | 3.1–3.4 | reworded |
| §4(a)–(f) | 3.5–3.8 | reworded, for a pseudometric family, with the filed form as the case 𝒞_ℚ |
| §5 | 4.1–4.3 | same |
| §6(a)–(j) | 5.1–5.5 | same; the routes of 5.3–5.5 now name the sections of their clause labels (5.2(e), 5.3(f), (g), 5.4(h), (i)), with no change of content |
| §7(a)–(vii), Check | 6.1–6.5 | same; the routes of 6.3–6.5 name 6.2(ii), 6.3(iii), 6.4(iv)–(vi) (review N01) |
| §8, and "On the hypothesis (M)" | 7.2–7.4 and the Remark of 7.4 | same |
| §9 and its Needs (a)–(c) | 2.1, 2.2 | same |
| §10(i), (ii) | 2.3, 2.4 | same |
| §10(iii) | 2.5(iii) | same. The filed "addition to RME after §2.2, part (a) at ε = 1" is RegretMinimizationAndEquilibria §2.3, now cited by that id on the *Needs:* line (review C01) |
| §11 | 2.6, 1.5, 2.7 | same; the filed "variance" is the centred dispersion of 2.6 (Tau Ceti has another `TauCeti.variance`) |
| §12(a), (b) | 8.1, 8.2 | reworded |
| Why it matters (end goal) | Summary, first two sentences; pull request body, first paragraph | reworded. The citations follow the three texts to the names they have now, ZerosOfEllipticLFunctions (open), RankAndOrderOfVanishing (open) and TateShafarevichFiniteness (main). These are the filed names; the package had carried earlier board names of the same texts |
| Known sources | References | same keys (OAI26lib, ATG, OAI26) |

## Beyond the filed text

- `Suggested.lean`: three headline theorems and the 21 definitions they need.
- The supplier section RegretMinimizationAndEquilibria §2.3, stated in that roadmap's generality, from the package and on this branch, with its Checks.
- The `## How to read the build` heading, which holds the layer guide; it adds no claim.
- The Checks, the T2 convention, the "Lean" convention bullet and the 1.3 clause on rates as means of volumes, all from the package.

## Doubts about the filed text

None new. The design's doubts stand:
- the status of §1 points to a later part of the family;
- the OAI26lib statuses rest on reading the library as text, not on building it;
- the waist inherits the status (T2 there) of the CN clause it cites from ArithmeticTensorProductFormulaPartIII §6.1(a).

## Untrusted text

I read the open heads, the supplier READMEs, the board packages of the end-goal roadmaps and the package's reports. None asked for any action outside this job.


Pull request: #8020 (roadmap/arithmetic-tensor-product-formula-part-vi at 29c6cc1)
