# Package report: PKG-NoPatchRuleByDiagonalizationPartVI

This package writes out the accepted design of NoPatchRuleByDiagonalizationPartVI (REV-DESIGN~3, accepted, no finding) as the roadmap folder. Deliverables:

- `packages/NoPatchRuleByDiagonalizationPartVI/README.md`: the design README, with the review's notes applied and the Lean sentences added;
- `packages/NoPatchRuleByDiagonalizationPartVI/Suggested.lean`: the six headline theorems, written against the pinned Mathlib;
- `packages/NoPatchRuleByDiagonalizationPartVI/metadata.toml`: `topic = "math.CO"`, `core = true`, the same as NoPatchRuleByDiagonalization and its Part II, since this is finite combinatorics;
- `packages/NoPatchRuleByDiagonalizationPartVI/sources.toml`: unchanged, one key (OAI26lib), and `sources check` gives 0 problems;
- `packages/NoPatchRuleByDiagonalizationPartVI/additions.json` and `additions/`: the two planned supplier additions, AlmostPeriodicityAndBohrSets §5.6 and SymbolicMethodAndCombinatorialClasses §6.5 (with a Lean signature);
- `design/plan.json`: unchanged.

The pins are Mathlib 9a422c5 and Tau Ceti f98bd9c. The content checkout was at 0e84780.

## Headline theorems

| Headline | README | Lean name | Status |
|---|---|---|---|
| The crossing rule implies the patch rule in the dyadic reading, with M = 12000K + 3 and at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces | 5.4(b) | `crossingRule_imp_patchRule` | stated |
| General form: legs that are any distinct darts, all L, H ∈ ℕ | 5.4(c) | `crossingRule_imp_patchRule_darts` | stated |
| The two-error crossing rule of ArithmeticTensorPrices §5.1 implies the patch rule, with the same constants | 5.4(d) | `twoErrorCrossingRule_imp_patchRule` | stated |
| CR on labels ⟺ the two-error crossing rule of ArithmeticTensorPrices §5.1 | 1.1(a) | `crossingRule_iff_twoErrorCrossingRule` | stated |
| Straightening: under CR, every small polygon has an approximation (Aw, w) for all large w | 5.2(c) | `Polygon.straighten` | stated |
| Decoders without fat crossings, in the thin form of PlanarPricesInPositiveCharacteristic §2.3 | 4.2(b) with 2.4(e) | `Polygon.isThin_eval` | stated |

All six headlines can be stated at the pins, and all six are stated. The file has the 49 declarations they need:

- the restated objects of NoPatchRuleByDiagonalization §§2.1 and 3.2: port maps, connectedness, flows, areas, disks, local rules, partition functions and pieces;
- `IsPClose` and the two-error rule on words from ArithmeticTensorPrices §§3.1 and 5.1;
- labels, terms and CR;
- boundary values and thinness;
- `Noncrossing`;
- mixings, edges and polygons, with evaluation, load, smallness and `Fat`;
- closeness, approximations, `Piece.MeetsBounds` and `ExpandsByPieces`.

Every definition has a real body, and the one proof obligation, `Mixing.joint`'s `mix_mix`, is proved. Following review note N02, the potential identities 4.4(a) and the signed family 3.1(b) are not stated in the file: they stay README targets.

How 4.2(b) is stated. The Lean states the thin conclusion that the Summary's headline names: representatives ρ_i, M(x, i), and a piece for every signed combination and every exponent, with rules small at width 3·100w + 2w. Decodability itself is not stated, because it needs networks and decoders, and no headline needs those. The README's Lean sentence and the docstring both say "the second clause of (b), in the form of 2.4(e)".

## What the README could not support

Nothing. Every target, Check and worked example of the design stays.

## Notions moved down from later roadmaps

None. Every supplier is on main or earlier in the merge order:

| Supplier | Where | Order |
|---|---|---|
| ArithmeticTensorPricesPartII | — | 521 |
| PlanarPricesInPositiveCharacteristic | — | 525 |
| NoPatchRuleByDiagonalization | — | 527 |
| BooleanCircuitsAndBitArithmetic | — | 548 |
| NoPatchRuleByDiagonalizationPartII | — | 551 |
| NoPatchRuleByDiagonalizationPartVI (this roadmap) | — | 553 |
| ArithmeticTensorPrices | main | — |
| AlmostPeriodicityAndBohrSets | main | — |
| SymbolicMethodAndCombinatorialClasses | main | — |

## Duplication sweep (removals: none)

I searched by object with `roadmaps grep -i --readme-only` (main plus 451 open heads), in the pinned Mathlib and in Tau Ceti.

| Object searched | Found |
|---|---|
| "mixing space" | no match |
| "interval tree" | no match |
| "decoder" | coding-theory and topology roadmaps only (ChannelCoding, GeometricTopology); no decoder of tables |
| "dissociated" | AlmostPeriodicityAndBohrSets §§5.2–5.3 (characters, Rudin, Chang); SidonSetsAndLinearEquations (names Mathlib's notion, not used); FourierAnalyticAdditiveCombinatorics (prose); ExchangeableHypergraphs (a different notion) |
| a counting bound 2^#Δ ≤ #G | not on main, not in Mathlib (`Mathlib/Combinatorics/Additive/Dissociation.lean` has only the span lemma), not in Tau Ceti (its "Dissociated" files are about exchangeable arrays) |
| non-crossing sets of chords | SymbolicMethodAndCombinatorialClasses §6.1 (diagonals, triangulations; no splitting lemma); ZagierConjecturePolylogarithms (faces, unrelated) |
| "crossing rule" | ArithmeticTensorPrices §5.1, ArithmeticTensorPricesPartII §§5.3, 8.1, PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization: all cited here, none states the step |
| "spot at width" | PlanarPricesInPositiveCharacteristic §2.3 only, as statements with an outline; this roadmap writes their complete routes on the more general polygons (4.2 Comparison) |
| "straighten" | ∞-categorical straightening and similar; no polygon straightening |
| "signed famil" | ShortGRH (a family of characters), unrelated |

In Tau Ceti at f98bd9c, the grep for mixing spaces, crossing rule, patch rule, `Decoder`, `Polygon` and `Web` found only unrelated objects: skein "crossing rules" in the Ocneanu trace, `PolygonalComplex` and `PolygonalTable`. `TauCeti.NestedOrDisjoint` exists (`TauCeti/Order/NestedOrDisjoint.lean`) and is used for comparison only.

Nothing is removed. The design's ownership split stands:

| Owner | What |
|---|---|
| NoPatchRuleByDiagonalizationPartII | signed areas, flows, joins, disc criterion |
| PlanarPricesInPositiveCharacteristic §2.3 | polygon statements |
| ArithmeticTensorPrices | square terms, two-error rule, P-closeness |
| ArithmeticTensorPricesPartII §8.1 | bounds, input (b) |
| BooleanCircuitsAndBitArithmetic §4.4 | signed digits |
| Mathlib | dissociation and spans |
| This roadmap | networks, decoders, mixing spaces, webs, approximations, straightening, clipping, the explicit theorem |

Ownership against open pull requests was checked with the tools above, against the heads they index.

## Review notes of REV-DESIGN~3 and what was done

- **C01: two changes add a §6.5 to SymbolicMethodAndCombinatorialClasses.** Kept as 6.5.
  - On main, Layer 6 ends at `### 6.4` and its README names neither 5.6 nor 6.5. I re-checked this at the main that `roadmaps show` reads (7b164e9); both supplier READMEs are identical to the content checkout. So 6.5 is the next free id, and the brief requires it.
  - Open PR #6060 adds a different `### 6.5 Two-row tableaux and Dyck words`. The second to merge renumbers its addition and its citations.
  - Every citation here carries the unit's title. The `overlaps` lead ("SymbolicMethodAndCombinatorialClasses §6.5 … #6060 defines it … must merge first") is a false positive: that §6.5 is another section, and nothing here uses it.
- **C02: planned roadmaps spoken of as stating something.** Applied.
  - Summary: "the two that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make".
  - Downstream consumers: "which the planned NoPatchRuleByDiagonalizationPartX is to assemble from 1.1 … and 5.4(b)" and "the planar input of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields".
- **N01: Needs lines of 3.1 and 3.2 name a layer.** Applied differently.
  - The Needs lines keep the layer form, now without the remark: `AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set)` and `SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair that crosses no member of a non-crossing set)`. The exact ids `§5.6` and `§6.5`, with titles, are in 3.1(a), 3.2(a), the routes, the Dependencies of Layer 3, Scope and the contracts.
  - Evidence: I put `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.5` on the two Needs lines of a scratch copy and ran `gate --sections` on it. It gave `UNRESOLVED: … README.md:241: AlmostPeriodicityAndBohrSets §5.6: not in the README` and the same for line 269 (2 findings). The layer form gives 0.
  - The reason: the section overlay applies no addition. When the units are on main, the Needs lines can take the ids.
- **N02: the Lean file's plan.** Applied. 4.4(a) and 3.1(b) are not stated. The restated supplier notions are only those the six headlines need; networks, decoders and webs as objects of their own are not restated.

## Other changes to the design text

| Where | Before | Now |
|---|---|---|
| Summary, first paragraph | "the one dyadic input no other part routes" | "the dyadic input that the other parts leave to it" (avoids a claim about everything else) |
| Conventions, "Formal statements" | — | rewritten to say what `Suggested.lean` states and restates, with the names |
| 1.1, 2.2, 2.4, 3.2, 4.1, 4.2, 5.1, 5.2, 5.3, 5.4 | — | a "Lean: …" sentence on the Locator line |
| 1.1, 2.2 | "API:" | "Prove the following API." |
| 2.4 | "API:" | "Prove the following API of splices:" |
| 3.1(a), 3.2(a) and the Layer 3 Dependencies | the two addition citations | `<Supplier> §<id> (title)`, with no "this roadmap adds" narration |
| Exact supplier contracts, AlmostPeriodicityAndBohrSets and SymbolicMethodAndCombinatorialClasses | the full unit texts | what 3.1 and 3.2 use from §5.6 and §6.5; the units themselves are in `additions/` |
| Scope, "Stated by other roadmaps" | — | AlmostPeriodicityAndBohrSets §§5.6, 5.3 and SymbolicMethodAndCombinatorialClasses §§6.5, 6.1 |
| Contracts from Mathlib | `finsum`/`finprod` | `Finset.sum`/`Finset.prod`; `GaussianInt` with `GaussianInt.toComplex`, and `Relation.ReflTransGen` added (used by the Lean restatements) |

No statement of a target changed.

## Supplier additions

| slug | supplier, layer | id | title | file |
|---|---|---|---|---|
| dissociated-size | AlmostPeriodicityAndBohrSets, Layer 5: compact abelian groups, Chang's lemma and the quasi-polynomial Bogolyubov–Ruzsa lemma | 5.6 | The size of a dissociated set | `additions/dissociated-size.md` |
| noncrossing-split | SymbolicMethodAndCombinatorialClasses, Layer 6: Catalan families and Narayana numbers | 6.5 | A triangle on every pair that crosses no member of a non-crossing set | `additions/noncrossing-split.md`, `additions/noncrossing-split.lean` |

**Form.** Each unit is the plan's unit in the supplier's own form:
- AlmostPeriodicityAndBohrSets: a `###` heading, prose with backticked mathematics, `*Needs:*` and `**Checks.**`.
- SymbolicMethodAndCombinatorialClasses: `*Needs:* 6.1.` first, bold-labelled bullets with the Lean name in parentheses, a Route and Checks.

**Changes from the plan's text.**
- "extends 5.2" became "complements 5.2": 5.2 treats characters, and 5.6 does not depend on it.
- One Check was added to each unit: the empty set in 5.6, and the need for a + 2 ≤ b in 6.5.
- The Splitting bullet now names `exists_split_of_not_crosses`.

**Lean.**
- SymbolicMethodAndCombinatorialClasses's Suggested.lean carries a signature for the key statement of each Layer 6 section (`card_triangulations`, `card_avoids_231`, …). So 6.5 gets one: `TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses.exists_split_of_not_crosses`. It is fully qualified because the worker appends it after the file's closing `end`, and it needs no import.
- AlmostPeriodicityAndBohrSets's Suggested.lean states headline theorems only; 5.1–5.3 carry none. So 5.6 gets no Lean addition.

**Checks, run with the worker's python.**

| Check | Result |
|---|---|
| `additions.package_problems(pkg, name, plan, content/TauCetiRoadmap)` | `[]` |
| `additions.apply_package` | no problems |
| `supplier_addition(...)` for both suppliers | `[]` |
| `lean_addition_problems` for both suppliers | `[]` |

Where the units land:
- `### 5.6 The size of a dissociated set` lands directly after 5.5's body, before `## Layer 6: regular Bohr sets and local Fourier analysis`.
- `### 6.5 …` lands after 6.4, before Layer 6's `### Dependencies`.

**Elaboration.** I elaborated SymbolicMethodAndCombinatorialClasses's Suggested.lean with the addition appended, from a scratch copy, with `lake env lean`. Result: no error, 32 `declaration uses 'sorry'` warnings, one of them the new theorem (the file's own 31 plus 1); the rest of the output was the file's own `#check` lines.

**Mathematics of the units** (adversarial table below):
- 25,216 pairwise non-crossing sets of pairs in {0, …, 6} and 164,992 admissible (a, b) give 0 failures of the route's m.
- ℤ/4 and ℤ/8: the largest dissociated sizes are 2 and 3, and no dissociated set has 2^#S > n.

## Elaboration of Suggested.lean

The command was `lake env lean <abs path>/Suggested.lean`, run from the content checkout. Result: **6 warnings `declaration uses 'sorry'`**, at the six headline theorems (lines 155, 380, 404, 435, 449, 459), and no other message.

**Imports.** `#min_imports` proposed `Mathlib.Analysis.Complex.Norm` and `Mathlib.NumberTheory.Zsqrtd.GaussianInt`, plus `Std.Internal.Order.Automation`, which is another package and was dropped. The header is these two Mathlib modules and `Mathlib.Order.Filter.AtTopBot.Defs`, and the file elaborates with it (the count above). The file has no `set_option` and no Tau Ceti import.

**`#check @name` comparison.** I put all 49 declarations in one scratch file and elaborated it once.
- Each elaborated type matches its README statement.
- The theorems carry every binder in their own signature.
- `Polygon.isThin_eval` takes `P.Small C`, `N ^ 2 * k ≤ w`, `2 * C * w + 100 * w + 2 ≤ 2 ^ (35 * w)`, `1 ≤ s`, `s ≤ N` and `Noncrossing (P.Fat k)`.
- `Polygon.straighten` has `∀ᶠ w` before `∀ s`.
- 5.4(b) and (d) quantify L, H before `2 * (12000 * K + 3) < L` and before `∀ᶠ w`.
- 5.4(c) has neither the bounds on L, H nor the stub hypothesis.
- The defs in `namespace Polygon` take `{N w s}` from the section `variable`, through their polygon argument only, which is what their types mention.

Nothing changed after this comparison.

**Identifier check** (a short script comparing the declarations with the backticked names): all 49 declarations are backticked in the README, and no backticked name with one of the file's roots is undeclared.

## Adversarial pass

The values below were computed this round with a short exact-arithmetic script or read off the Lean elaboration.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Check, one bit | all 16 bit quadruples | indicator − (ε·ε + [x₁=x₄][x₂=x₃]) = 0 at 16/16; contraction of the (1,0) term = ε(x₁,x₂)ε(x₃,x₄), of the (0,1) term = [x₁=x₄][x₂=x₃] at 16/16 | holds | none |
| 1.1 `CrossingRule` vs the library's form | A = 0; C = 0 | at A = 0, r = 0 and z = indicator: \|ind − 0 − 1·z\| = 0 ≤ 2^0; a term of height 0 has \|e\| ≤ 0 and entries in {−1, 0, 1} | as README | none |
| 1.1(a), `TwoErrorCrossingRule` with C ∈ ℤ | C < 0, w ≥ 1; A ≥ 1 with r = 0 | \|e\| ≤ Cw < 0 is impossible, so r = 0; then 1 = 2^(Aw)g + e with \|e\| ≤ 2^(−Aw) has no solution for Aw ≥ 1, so the rule needs C ≥ 0, and height is monotone (C ↦ max(C, 0)); real parts: Re g ∈ ℤ, \|Re e\| ≤ ‖e‖ | equivalence holds as stated | none |
| Conventions, words and labels | the 2-label 2 | word (0, 1) | holds | none |
| Conventions, closeness | 2^m + 2^(−m), 1.5·2^(−m), m = 1..5 | m-close to 0: yes ×5; not m-close: ×5 | holds | none |
| 2.1 Checks | a = ((1,0)), b = ((0,1)), c = ((0,1),(1,0)), x = (1,1), y = (−1,−1); a = b = (), c = ((1,0)), y = (0,1) | (3, −1, 2); left −1 against right 0 | holds; the hypothesis is needed | none |
| 2.2 Check, order of legs | the Check's flow | vertex sums (0,0), (0,0); total area 0; along (A0,B1,B2,A2) 0; along (A0,A2,B1,B2) 2 | holds | none |
| 3.1 margin and counting bound | b, d < 40; every subset of ℤ/4, ℤ/8 | 0 failures; largest dissociated size 2 ({1,2}, {2,3}) and 3 ({1,2,4}, {1,4,6}, …); 0 violations | holds, attained | none |
| AlmostPeriodicityAndBohrSets §5.6 unit | Δ = ∅; {1,3} ⊆ ℤ/4 | 2^0 = 1 ≤ #F (the empty product lies in F); 1 + 3 ≡ 0 = empty sum | Checks true | Check added (∅) |
| 3.2(a) through SymbolicMethodAndCombinatorialClasses §6.5, and the Lean signature | all non-crossing D in {0,…,6}; D = {(0,3)}, (0,5); a + 1 = b | 25,216 sets, 164,992 cases, 0 failures; m = 3 gives 0 crossings, m = 1 gives 1; no integer strictly between a and a + 1 | holds; a + 2 ≤ b is needed | Check added (a + 2 ≤ b) |
| 3.2 Comparison, half-open intervals | all pairs below 10 | 0 disagreements between "cross" and "neither nested nor disjoint" | holds | none |
| 4.1 Check, tags | bits at sites 0, 1, all four S, both tags | strand indicator 0 against 1; tagged kernel 0 failures | holds | none |
| `Mixing.joint` | positions at site i | mix_S(mix_S(z, z′), mix_S(z′, z)) = z, proved in Lean by cases on i ∈ S; a variant placing all positions at one site would make the splice along [a, b) differ from mix_S | as README 4.2 | none |
| `Polygon.load` | a loop at i | [i = src] + [i = tgt] = 2 | loops count twice, as 4.1 | none |
| 4.4(a) | all quads with N ≤ 14 (3,003 = C(15, 5)), u + v ≤ k ≤ 5, every site | 0 failures of the closed forms, positivity, inequality and incidence sums; N = 4: (8, 6, 6); N = 5: (12, 8, 10) | holds | none |
| 4.4 Check, length potential | 0 < 1 < 3 < 5 | cross 7, horiz 3, vert 7: differences 4 and 0 | Check true | none |
| 5.1(a)(iii) Check | x = 1/4, z = 2 | 1/4 2-close to 0: yes; 1/2 1-close: yes; 1/2 2-close: no | holds | none |
| 5.2 | depth at K = 1; growth; floors | J = 17, h = 278,529, energy bound 139,264 ≤ 278,529; 2w + 2 ≤ 2^w from w = 3 (to 200); w ≤ 2D⌊w/D⌋: 0 failures for 1 ≤ D ≤ w < 400, and 0 at w = 2, D = 3; d₁ + d₂ ≤ ⌊w/D⌋: 0 failures (D < 20, w < 300, k ≤ w) | holds | none |
| 5.3 | clipping example; the constant | x − (f₁ + f₂) = 1/4, hi = 4, lo = 1, y = z = 2; 12000Kw + w + 2 ≤ (12000K + 3)w iff w ≥ 1: 0 exceptions, K < 20, w < 30 | holds | none |
| 5.4 thresholds and count | K = 1, M = 12003 | 432,110 > 262,144 at w = 18; 456,116 ≤ 524,288 at w = 19; first w from which 2Mw + 2 ≤ 2^w holds (to 200) is 19; 2^w + 2(Mw + 1) ≤ 2^(2w) for 19 ≤ w < 200 | holds; `ExpandsByPieces`'s two counts hold for large w | none |
| 5.4(b) at K = 0 | `Fintype.card V ≤ 0` | V is empty, and no `leg : Fin s → V × Fin 4` exists for s > 0 | vacuous, as the Check says | none |
| 5.4(c) vs the library | `CrossingImpliesPatch.assemblyStep` (PatchFinish.lean) | `fun L H _ _`, and the stub hypothesis bound to `_`; `initial` takes injectivity only | (c) by the same route | none |
| `Polygon.HasApprox` vs the library's `Approx` | definitions | `Almost m x y` = ∃ z ∈ 2^m ℤ, \|x − y − z\| ≤ 2^(−m), which is `IsClose`; count ≤ 2^d; rules small at 1000w | same | none |

Context (pass item 2): every theorem carries its hypotheses in its own signature (the `#check` comparison above). Generality (item 3): the Lean equals the README, except that 4.2(b) is stated in its thin form, as said above.

## Dependency check

```text
depcheck: 80 roadmaps, 297 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. NoPatchRuleByDiagonalizationPartVI is at merge order 553, after all its suppliers.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 0e84780d73a2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

A mechanical scan of the Needs lines finds no own id that a section's statement or route uses and its Needs line omits. In 5.4, the ids 2.3, 4.1, 4.2, 4.4 and 5.1 occur in the Uses paragraph, which describes what the library's residue proof uses: a comparison, not a need. The Layer Dependencies paragraphs agree with the Needs lines.

## Citation resolution

`roadmaps resolve` (main 7b164e9, 451 heads) gives one lead: "AlmostPeriodicityAndBohrSets §5.6: AlmostPeriodicityAndBohrSets has no 5.6". That is this package's addition. Lean names found nowhere: none.

## Full gate on a scratch clone

Recipe:
1. Shared clone of content at 0e84780.
2. Copy in the folder.
3. Apply the supplier READMEs and SymbolicMethodAndCombinatorialClasses's Suggested.lean as `additions.apply_package` produced them.
4. Commit, then run `gate <clone> NoPatchRuleByDiagonalizationPartVI --base 0e84780`.

The result is in the section "Full gate result" at the end.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness with Gaussian g; real parts for reals; symmetry, monotonicity, sum rule |
| 1.1 | ArithmeticTensorPrices §5.1 | main | yes | square terms of widths (u, v) with the same index pattern; terms of height C; the rule with integer C, A ≥ 0, D ≥ 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | PR #7944 | yes | (a) concatenation, (c) zeros |
| 2.2 | NoPatchRuleByDiagonalization §§2.1, 3.2 | PR #7807 | yes | flows exposed on any list of darts, disks, (a) boundary sums; local rules, smallness, partition functions, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §§1.2, 1.3 | PR #7944 | yes | 1.2(a), (b); renaming; joins with (b) connectedness and (c) areas |
| 2.2 | NoPatchRuleByDiagonalizationPartII §§2.3, 2.6 | PR #7944 | yes | 2.3(c) counts and order; 2.6(c) disc with boundary (Comparison of 2.2) |
| 2.3 | NoPatchRuleByDiagonalization §§2.1, 3.2; NoPatchRuleByDiagonalizationPartII §§1.1, 1.2 | PRs #7807, #7944 | yes | as for 2.2; 1.1(c) zeros; 1.2(a) stubs off the list |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | PR #7729 | yes | (i): digits in {0, 1} below m, ⌊z/2^m⌋ at m |
| 2.4, 4.2, 4.3, 4.4, 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | PR #7654 | yes | thin at depth d with width 3d + 2w, polygons, (a), (b), (c), (e), (f) |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5, §5.6 | main (Layer 5 ends at §5.5); §5.6 is this package's addition | yes, in the unit | 2^#Δ ≤ #F; additive reading 2^#Δ ≤ #G |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6, §6.5 | main (Layer 6 ends at §6.4); §6.5 is this package's addition | yes, in the unit | splitting of a pair crossing no member of a pairwise non-crossing D |
| 4.3, 5.1, 5.3, 5.4 | NoPatchRuleByDiagonalization §3.2 (and §1.1 in 5.4) | PR #7807 | yes | patch rule PR_φ, the bounds, s > 0, count 2^(2w); dyadic expansion as an identity in ℝ |
| 5.3, 5.4 | ArithmeticTensorPricesPartII §8.1 | PR #6991 | yes | bounds of the pieces; input (b); route step 1 |
| 5.4 | ArithmeticTensorPrices §5.1 | main | yes | the two-error rule, for (d) |

## Sources

OAI26lib is the only reference, as in the filed text and the design.

**Re-reading.** To check the Lean definitions, I re-read these files at commit 25d68c0, fetched into a scratch manifest only:
- PatchCrossing (cached): Label, Term, contract, Small, CrossingRule;
- PatchPolygon: Space, Local, SeparableAt, Separable, Edge, Strand, Web, Fat, inc, potential, Polygon, eval, Small, thin_cut_bound, energy_le, Small.thin;
- PatchDecoder: Msg, Bdy, Decoder, finish, Spanned, Thin;
- PatchStraighten: Almost, Approx, depth_lemma, straighten;
- PatchSpec: Piece, Bounds, CanExpand, PatchRule, CrossingImpliesPatch;
- PatchFinish: assemblyStep.

The package's `sources.toml` is unchanged.

**What the roadmap takes as new with OAI26lib.** The constructions and statements of Layers 1–5 are taken to be new with that collection: terms on labels and CR, networks and grafting, boxes and decoders, decodable tables, signed families, interval trees, mixing spaces, webs and polygons, uncrossing by the two potentials, approximations, straightening, clipping and the explicit constant M = 12000K + 3.

**Standard facts, cited to suppliers instead of the collection:**

| Fact | Cited to |
|---|---|
| dissociated sets and the span lemma | Mathlib |
| the counting bound | AlmostPeriodicityAndBohrSets §5.6, derived in the unit |
| signed binary digits | BooleanCircuitsAndBitArithmetic §4.4 |
| laminar families | Tau Ceti `TauCeti.NestedOrDisjoint` |
| triangulations | SymbolicMethodAndCombinatorialClasses §6.1 (Stanley) |

No new source was needed, and no `needs-references.toml` request is made.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph | Summary; 5.4 Uses; Downstream consumers; Scope and ownership | reworded. The end goal is the Summary's first two sentences, with "planned" for DivisorClassesOnSurfacesOverFiniteFields. "AP2" = ArithmeticTensorPricesPartII; "Part I" = NoPatchRuleByDiagonalization; "PP §2(a)" follows the board's text to PlanarPricesInPositiveCharacteristic §§2.3 and 3.2 |
| What the statuses mean (T1) | Conventions, "Reading the library"; each Locator "where it is proved"; "Route detail: in full" | reworded; statuses as filed |
| Notions of earlier parts | Conventions, "Inherited objects" | reworded. Part I §§1, 4, 6 → NoPatchRuleByDiagonalization §§1.1, 2.1, 3.2; Part II §1 → NoPatchRuleByDiagonalizationPartII §§1.1–1.3 |
| Conventions | Conventions | reworded ("m-almost" → m-close) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. BooleanCircuitsAndBitArithmetic "§4(d)(i)" → §4.4(i); the two additions placed as AlmostPeriodicityAndBohrSets §5.6 and SymbolicMethodAndCombinatorialClasses §6.5 (next free ids at the end of the layers whose §5.2 and §6.1 they extend) |
| §1 | 1.1 | reworded ("term at width w" for "square term"); (a) comparison added as a target; Check same |
| §2 | 2.1 (substitution), 2.2 | reworded; Part II §1 cited as §§1.1–1.3, Part II §2 as §§2.3 and 2.6 (Comparison) |
| §3 | 2.3 | reworded |
| §4 | 2.4 | reworded ("thin along l" → decodable along l); (c) cited: BooleanCircuitsAndBitArithmetic §4.4(i), which gives digits in {0, 1} below n and ⌊x/2^n⌋ at n (stronger than filed) |
| §5 | 3.1; AlmostPeriodicityAndBohrSets §5.6 (`additions/dissociated-size.md`) | reworded; filed addition carried as §5.6; AlmostPeriodicityAndBohrSets §5.3 kept as a Comparison |
| §6 | 3.2; SymbolicMethodAndCombinatorialClasses §6.5 (`additions/noncrossing-split.md`, with `.lean`) | reworded; filed addition carried as §6.5 |
| §7 | 4.1 | same |
| §8 | 4.2 | reworded (decodable, hence thin in PlanarPricesInPositiveCharacteristic §2.3's sense) |
| §9 | 4.3 | same |
| §10 | 4.4 | same |
| §11 | 5.1 | reworded ("almost" → close) |
| §12 | 5.2 | same |
| §13 | 5.3 | same |
| §14 | 5.4 | (a), (b) same; (c) Uses reworded, citations followed as above; 5.4(c) general form and 5.4(d) added beside (b) |
| Not in this part | Scope and ownership, "Not in this roadmap" | same |

## Beyond the filed text

- The equivalence 1.1(a) and the form 5.4(d).
- 2.1 as a target of its own.
- Renaming, 2.2(b).
- 2.4(e): decodable implies thin.
- The comparison of 3.2 with laminar families.
- The comparison of 4.2 with the polygons of PlanarPricesInPositiveCharacteristic.
- 5.4(c) as a numbered target.
- The Checks of the design.
- The Lean file and its definitions.
- In the additions: the Lean signature `exists_split_of_not_crosses`, and two Checks (the empty dissociated set; the need for a + 2 ≤ b).

All are listed in the adversarial table and were checked.

## Doubts about the filed text

- OAI26lib was read as text and was not built. The filed status, "proved in the collection's Lean development", stays.
- I opened the declarations behind the six headlines: CrossingRule, Polygon.Small.thin, straighten, CanExpand/PatchRule and CrossingImpliesPatch.assemblyStep. Their statements and proof terms bear out the README forms, including the unused hypotheses behind 5.4(c).
- No filed statement is believed false.

## Full gate result

```text
gate NoPatchRuleByDiagonalizationPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
```

The full gate passes with both supplier additions applied (`outside-folder=0`, `gaps=0`, `readme-ids-missing=0`, `dropped=0`). The gate was run without `--build`.
