# PKG-ArithmeticTensorProductFormulaPartV

The package expands the design accepted at REV-DESIGN-ArithmeticTensorProductFormulaPartV~4 (0 findings) into `packages/ArithmeticTensorProductFormulaPartV/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and two supplier units under `additions/`. The mathematics is the design's. The changes are:

- the two notes of the accepting review (C01, N01), with the same Check pattern repaired elsewhere;
- a shorter Summary whose first two sentences give the end goal and the chain;
- `Lean:` pointers and a "Formal statements" convention;
- the two CATZeroSpaces sections written as units.

`design/plan.json` is unchanged: neither `gaps` entry is stated elsewhere.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| A cube forces a flat: for a class, the distance of Q_k is a member iff the Euclidean distance of ℝ^k is | 2.3(e) | stated: `isMember_cubeDist_iff` |
| Uniform separation: if the class excludes the k-cube, some η > 0 keeps every member on Q_k at sup-distance more than η from the squared cube distances | 2.3(f) | stated: `exists_pos_forall_isMember_cube` |
| Gain: k ≥ 1 and exclusion of the k-cube give ρ ∈ (0, 1), τ > 0 with Gain(k, ρ, τ) | 4.3(e) | stated: `exists_hasGain` (with `HasGain`) |
| Meshes: k ≥ 1 and exclusion of the k-cube give, for all r ≥ 1 and s₀, meshes with 2^e ports (e ≥ s₀) and d routes, d^r ≤ 2^e | 6.4(e) | stated: `exists_isMesh` (with `IsMesh`) |
| Valid frames: k ≥ 1 and exclusion of the (k + 1)-cube give an η-valid frame of dimension k for every η > 0 | 7.3(iii) | stated: `exists_frame_isValid` (with `Frame`, `Frame.IsValid`) |
| Soundness of paid certificates | 8.3(a) | not statable: exact prices at a tariff and views (ArithmeticTensorProductFormula §§2.3, 3.1) and paid functions (ArithmeticTensorProductFormulaPartIV §5.1) have no declaration in the pinned Mathlib or Tau Ceti |
| The two-place obstruction | 9.3 | not statable: it also needs the thermal families of ArithmeticTensorProductFormulaPartIII §1.3 and the rail view and return rail of ArithmeticTensorProductFormulaPartIV §7.2. None of these has a declaration at the pins |
| The barrier: no trip at any scale given a flat over ℚ | 10.1 | not statable: a flat is a dual-test price (ArithmeticTensorPricesPartII §8.4, not in that roadmap's Lean file either), and scales and trips (ArithmeticTensorProductFormulaPartIV §§1.1, 7.4) are not at the pins |

The definitions kept in `Suggested.lean` are these:

- **The two laws and the class.** `IsBusemannConvex`, `SatisfiesCrossingInequality` and `IsWireMetricClass` restate ArithmeticTensorPricesPartII §§6.1 and 6.2 in this namespace. A file may not import another roadmap's module, so they are restated, with the same fields.
- **Members, the cube and exclusion.** `IsMember`, `cubeDist` and `ExcludesCube`.
- **Translation energies.** `shift`, `scatter`, `IsConcentrated` and `HasGain`.
- **Meshes.** `IsMesh` restates ArithmeticTensorProductFormulaPartVI §6.1(a). That roadmap's Lean file has no mesh.
- **Lamps.** `lamp`.
- **Frames.** `Frame` and its `Fits`, `IsPair`, `IsChain`, `catalyst`, `credit`, `probe` and `IsValid` restate ArithmeticTensorProductFormulaPartVIII §0.7, whose Lean file declares nothing.

The pinned Tau Ceti greps for these carriers were negative: dual-test prices, wire pseudometrics, thermal families, paid certificates, the return rail, exact prices, tariffs, layouts and the rail view. The only hit, "DualTests", is a measurable-space module.

## Notes of the accepting review

- **C01 (6.4, the route can take n = 0).** Applied. The first step of the route of 6.4 now takes "a threshold n₀ ≥ 1 of 6.2(b) at A = l² (a threshold may always be raised)" and adds "Then n ≥ 1, so 6.3 and smoothness apply."
- **N01 (Checks using sections not on their Needs line).** Applied. The three Checks named:
  - 9.1 gains `8.3 and 8.4 (for the first Check only)`;
  - 9.3 gains `8.4 (for the last Check only)`;
  - 8.3 gains 8.4 on its Needs line, since its statement uses the notation 8.4 fixes and its Checks use 8.4's.
  - Each change is mirrored in its layer's Dependencies paragraph, in a sentence of its own.
- **The same pattern elsewhere**, found by scanning every Check:
  - 2.1 gains `1.4 (for the second Check only); ArithmeticTensorProductFormulaPartII §4.5 (for the third Check only)`.
  - 2.2, 3.2, 4.3, 6.1 and 7.1 gain 1.4, for their Checks only.
  - 2.3 gains `ArithmeticTensorPricesPartII §6.2 (for the third Check only)`.
  - 8.1 gains ArithmeticTensorProductFormula §2.1, whose tariff flag and ℓ² norm its second Check uses.
  - 8.4 gains `8.1 (for the third Check only)`.
  - 10.3 gains `9.1 (for the Check only)`.
- **Two Checks that would have made cycles** were made self-contained, by the rule for Checks whose need would cycle:
  - The Check "A class with a nonzero member contains the line class" of 1.4 named 2.3(g), and 2.3 needs 1.4. It moved to 2.3 as "(g) needs a nonzero member", which states the zero class inline.
  - The third Check of 8.4 named 9.1(iii) and the soundness 8.3. 8.3 needs 8.4, and 9.1 would need 8.3. The Check now takes the price of the wire between ±e_1 from 8.1(c) at c_C = 0, which is 2 bits, and no longer cites 8.3 or 9.1.
  - The first Check of 6.1 no longer names 6.4(e).

## What the README could not support

- Layers 8–10 have no Lean statement (headline table above). The README states them in full.
- Nothing else. Every target, Check and worked example of the design is kept, apart from the one Check moved from 1.4 to 2.3.

## Notions moved down from later roadmaps

None. Every supplier is earlier in `ORDER.txt`: ArithmeticTensorProductFormulaPartVI at 536, ArithmeticTensorProductFormulaPartIV at 559, ArithmeticTensorProductFormulaPartVIII at 560, and this roadmap at 561. CATZeroSpaces is on main.

## Duplication sweep and removals

- **Searched by object:**
  - with `roadmaps grep` on main and every open head: "averaged quadrilateral", "translation energ", "excludes the … cube", "Hamming cube", "metric cotype", "paid certificate", "parallel flats", "flat strip", "Enflo";
  - the CATZeroSpaces and CATZeroSpacesPartII READMEs;
  - the board packages' `additions.json` and plans that add to CATZeroSpaces;
  - the pinned Mathlib and Tau Ceti.
- **Hits** are only consumers of this roadmap and the owners the design already cites:
  - ArithmeticTensorProductFormulaPartVI and ArithmeticTensorProductFormulaPartVII cite cube exclusion in remarks;
  - ArithmeticTensorProductFormulaPartVIII uses paid certificates of ArithmeticTensorProductFormulaPartIV;
  - CATZeroSpacesPartII has the product decomposition for parallel lines, not two flats.
- **Removals at this stage:** none. The design had already cited what exists elsewhere.
- **Lean restatements**, in `Suggested.lean` only, as definitions without which the headlines cannot be stated. The README names the owners in Scope and ownership.
  - AP2's laws and class; its Lean has the same three declarations in its own namespace.
  - Part VI's mesh and Part VIII's frame, which have no Lean declaration in those roadmaps.
- **The two planned `gaps`.** Neither statement exists in CATZeroSpaces, another roadmap, Mathlib or Tau Ceti. Tau Ceti has Reshetnyak's inequality (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) and Busemann convexity (`TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`), but no averaged form and no strip of flats. Both are written as additions.

## Ownership against open work

- **Classes, strips, shifts, meshes, frames.** Classes on sets of any size and cube exclusion, strips, shifts, scatter, concentrated and smooth members, palettes and beacons, traces and the deck are stated in no other roadmap on main or at an open head.
- **One-owner objects cited, not restated:** meshes (ArithmeticTensorProductFormulaPartVI §6.1(a)), frames (ArithmeticTensorProductFormulaPartVIII §0.7), and the objects of ArithmeticTensorProductFormulaPartIV. This roadmap owns the proofs of the three statements those roadmaps take as hypotheses.
- **Two adders of one id.** ArithmeticTensorProductFormulaPartX's design is at the board stage. Its design review (`packages/ArithmeticTensorProductFormulaPartX/reports/REV-DESIGN-ArithmeticTensorProductFormulaPartX.md`) lists a planned CATZeroSpaces §5.3 of different content, on rigidity across two half-spaces, and a planned §6.5. If both reach CATZeroSpaces, the second to merge renumbers its addition and its citations. The two statements do not overlap.

## Supplier additions

| slug | supplier | layer | id | title | Lean |
| --- | --- | --- | --- | --- | --- |
| averaged-quadrilateral-inequality | CATZeroSpaces | Layer 1: three definitions of CAT(0) | 1.4 | The averaged quadrilateral inequality | `TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_inequality` |
| flat-strip-two-flats | CATZeroSpaces | Layer 5: flatness | 5.3 | The flat strip for two flats | `TauCetiRoadmap.CATZeroSpaces.flat_strip_of_flats`, `TauCetiRoadmap.CATZeroSpaces.flat_strip_of_flats_of_inequalities` |

- **Ids.** Layer 1 of CATZeroSpaces on main ends with ### 1.3, and Layer 5 with ### 5.2. The README nowhere marks 1.4 or 5.3 as unused, and never cites them after a bare section sign; its one "1.4" is "Sturm, Def 1.4". So 1.4 and 5.3 are the next free ids. CATZeroSpaces on main is unchanged at the resolver's newer main, and no open pull request changes it.
- **Form.** Each unit is written in CATZeroSpaces's own form: "### n.m Title", "Prove `name`: …", "(Proved here.)", Route, **Checks.**, and a `*Needs:*` line in its style. There is no source line; each statement is derived in its route from the sections the needs line cites, and there is no record line.
- **Generality and departures from the plan's detail:**
  - §1.4 is stated for every finite abelian group, with the exponent-2 form as a sentence. It drops the plan detail's "vanishes on the diagonal", which no step uses: averaging four quadrilateral inequalities needs only symmetry.
  - §5.3 states the CAT(0) form on a pseudometric space, and the form under (H1)–(H3) read at the points of the two flats. 3.1 applies the second form to members of a class, so both are Lean theorems.
- **Lean.** The declarations are fully qualified, with no `open`, `variable` or other command, because the worker appends them after the file's final `end`. CATZeroSpaces's `Suggested.lean` on main, with both units appended, elaborates with exit 0 and 23 `sorry` warnings: the file's 20, plus the 3 new ones at lines 253, 268 and 291 of the scratch copy. There is no other message.
- **Citation form.** Needs lines cite the units in the title form `CATZeroSpaces Layer 5 (its section on the flat strip for two flats, which this roadmap adds)`, and likewise for Layer 1. Routes, Dependencies, Scope and the contracts cite `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4`. The package's section check writes only the README, and `additions.package_problems` requires the § form. At the port the Needs lines may switch to the § form.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `IsWireMetricClass` (restated AP2 §6.2) | the zero class C(I) = {0}; the empty class; the line class | zero class: pseudometric, Busemann 0 ≤ 0, crossing 0 ≤ max(0, 0), closed, insertion with d′ = 0; empty class: every field vacuous | both are classes; they bound every headline from below | none |
| `IsMember`, `ExcludesCube` | S empty; k = 0; zero class at k = 1 | S empty: no map from a nonempty I, so every d is a member (meshes have 2^e ≥ 1 ports, so no use is affected); k = 0: Q_0 is one point, distance 0, a member of every nonempty class; zero class: cubeDist 1 takes the value 1 ≠ 0 | a nonempty class never excludes Q_0; the zero class excludes Q_1 | none |
| `isMember_cubeDist_iff` (2.3(e)) | k = 0, 1, 2; zero class; line class | k = 0: both sides are the zero function on one point; k = 1, line class: both true, corner(∅) = −1/2, corner({1}) = 1/2 at distance 1; k = 2, line class: both false, since Q_2's sums 2, 2 and 2.828 have their largest attained once, and an equilateral triangle of ℝ² is not on a line; zero class: both false | iff holds in every instance | none |
| `exists_pos_forall_isMember_cube` (2.3(f)) | line class, k = 2 (excludes Q_2) | grid search over line maps of the four points of Q_2: best sup error of (φs − φt)² against card(s Δ t) is about 0.91 > 0 | an η > 0 exists, as stated | none |
| `exists_hasGain` (4.3(e)) | k = 1 and a nonzero member; zero class; line class with k = 2; constants at k = 2 | Z/2 with d(0, 1) = 1: shift 1 at w = 1 needs 1 ≤ ρ, so no ρ < 1, and the hypothesis (exclusion of Q_1) fails there; zero class: all shifts 0 ≤ ρ·k·w for every ρ > 0; line class: shifts 1, 1, 2 = k·w without concentration, scatter of (4, 0, 0, 4) = 2 > τ; θ = 1/4, η = 1/2: ρ = 0.9375, τ = 0.0078125 | holds; concentration needed | none |
| `exists_isMesh` (6.4(e)) and C01 | r = 1, s₀ = 0, threshold n₀ = 1, q = 1; r = 3 | r = 1: l = 2, m = 1, n = 2, e = 4, d = card P(2, 2, 1) = 1 + 2·3 = 7 ≤ 16 = 2^e; r = 3: d ≤ 2^(2n), d³ ≤ 2^(6n) = 2^e; n = l·q·(n₀ + s₀) ≥ 2 once n₀ ≥ 1 | holds; n ≥ 1 after C01 | route (C01) |
| `IsMesh` against ArithmeticTensorProductFormulaPartVI §6.1(a) | N = 1, d = 0; the hypercube with flips in the line class | one port: every member is 0, mean 0 ≤ 3; hypercube: min mean distance about 3.1791 at e = 64 > 3 | same definition; the Checks of 6.1 hold | wording of the first Check |
| `Frame`, `Frame.IsValid` against ArithmeticTensorProductFormulaPartVIII §0.7 | field by field; m = 1; zero class | M ≥ L ≥ 1, h ≥ 1, m ≥ 1, finite sites, centre, diode per axis, antipodes, marks 0 and ±M·e_i (`lamp` M), positive rational caps bounding the marks, cap 2M between antipodes, positive splice; m = 1: the chain is one pair with d(r_0 a, s_0 a) ≤ 1; zero class: (edge) 0 ≤ 4k·h·M − k·L + η holds as L ≤ M | same object; k/m has m ≥ 1 | none |
| `exists_frame_isValid` (7.3(iii)) | k = 1, η = 1/2; Euclidean copies (Check of 7.1) | m = 7 > 6, L = 1372, (1/7)·(7·1372 + 3) = 1372.43 ≤ 1372.5; Euclidean copies at L = 10: 11 against √101 + η = 10.0499 + η, fails for η < 1/2, and that class does not exclude Q_2 | holds; exclusion needed | none |
| CATZeroSpaces §1.4 (unit and Lean) | Z/8 with eighth roots of unity, all a, b; (Z/2)² on the unit square; trivial group | E(1) = 0.585786, E(2) = 2 > 1.171573 = 2E(1), E(2) + E(0) = 2 ≤ 2.343146; all 64 pairs (a, b) on Z/8 satisfy the averaged form; square: E(1,0) = E(0,1) = 1, E(1,1) = 2 (equality); trivial group: 2D ≤ 4D, which the quadrilateral inequality at one point gives | holds with symmetry alone | diagonal hypothesis dropped |
| CATZeroSpaces §5.3, both forms | lines at height 0.8; f x = (x, 0), g x = (0, x); ℓ∞ lines at distance 1; dim E = 0 | o = −0.3, D = 0.8, squared cross distance 0.64 + (x − y)² on a 7 × 7 grid; unbounded pair: d(f z, g z) = √2·abs z ≠ 0; ℓ∞: d(f 1, g 0)² = 1 ≠ 2, (H2) at t = 1/2: 1 > 0.75; dim 0: o = 0, D² = D² | holds; bound and (H2) needed; route checked step by step (nonnegativity of d from symmetry and the triangle inequality) | none |
| 2.3 Check "(g) needs a nonzero member" | zero class | the line distance at 0 and 1 is 1 ≠ 0 | correct | moved from 1.4 |
| 8.4 third Check | wire between ±e_1 with 2 letters, c_C = 0 | price (2 + 0)·ln 2 = 2 bits; cost 1 at ±e_1/2, moved by x ↦ 2x to 2, divided instead to 1/2 < 2 | correct, self-contained | rewritten |
| Conventions "Formal statements" | each listed carrier | greps at the pins negative (above) | correct | added |

## Elaboration

- **The package file.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean`, run from the content checkout, exits 0. It gives exactly 5 warnings, each "declaration uses `sorry`", at lines 125, 132, 167, 194 and 310, and no other message.
- **Imports.** A scratch copy with `import Mathlib` and `#min_imports` reported `Mathlib.Analysis.InnerProductSpace.PiL2` as the only import needed. The header is `module`, then `public import Mathlib.Analysis.InnerProductSpace.PiL2`, and the file was re-elaborated with that header.
- **The `#check @name` probe.** One scratch file checked all 25 declarations. Every elaborated type matches its README statement:
  - each theorem carries `hC : IsWireMetricClass C` and its own hypotheses;
  - `IsMember` is universe-polymorphic in `S`;
  - `Frame k : Type 1`.
  - No declaration relies on a section variable, so nothing changed.
- **Library names.** All 25 Mathlib and Tau Ceti names that the README and the units backtick elaborate at the pins (`#check @`, exit 0). Among them are `IsCompact.exists_isMinOn`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `TauCeti.isGeodesicSegment_lineMap` and `TauCeti.IsGeodesicSegment.comp_isometry`.

## Dependency check

```text
depcheck: 95 roadmaps, 419 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. An earlier run against the previous open-pull-request index gave "96 roadmaps, 422 edges, 0 problem(s)".

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484)
sections: 0 finding(s) against a42acd3ce1c4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Full gate on a scratch copy** of the three roadmap files: every count is 0 except `git=1`. That one comes from the scratch copy not being a git repository; the gate also notes that its section check is unavailable there. Its line: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`.
- **The worker's own checks**, run with the worker's Python:
  - `depgraph.sign_problems`: 0;
  - `additions.package_problems`: 0;
  - `board.file_problems` on every deliverable: 0;
  - `gates.manifest_text_problems`: none.
- **`roadmaps resolve`** lists one lead: "CATZeroSpaces §5.3: CATZeroSpaces has no 5.3". It is the section this package adds.
- **The Summary** has no Lean identifiers and no section locators. It runs to about 500 words of prose for ten layers.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes (#7877 at 06f62f9) | yes: its Check "ℓ∞ is excluded" | third Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes (#6991 at 571f6d5) | yes: (a), any violation of the four-point condition | third Check only |
| 3.1 | CATZeroSpaces Layer 5, the flat strip for two flats (§5.3) | added by this package | yes: the form under (H1)–(H3) | title form on the Needs line |
| 4.1 | CATZeroSpaces Layer 1, the averaged quadrilateral inequality (§1.4) | added by this package | yes: E(a + b) + E(b − a) ≤ 2E(a) + 2E(b) for symmetric D | title form on the Needs line |
| 8.1 | ArithmeticTensorProductFormula §2.1 | yes (#7719 at f8019b2) | yes: the flag, c_C = λ/2 and the ℓ² norm | added for the second Check |

## Sources

- **The manifest.** `sources.toml` is unchanged: OAI26, ATG and OAI26lib, all `certified`. No new work is cited and no `needs-references.toml` was written.
- **The additions' sources.** The two units cite no source. They derive from CATZeroSpaces §§1.3 and 2.1 and the Tau Ceti declarations on their needs lines.
- **Classical facts** are cited through the roadmaps that own them:
  - CATZeroSpaces §§1.1, 1.3, 2.1 and 5.2 (Sturm, Sato, Poulsen) for the CN, quadrilateral and Busemann inequalities and the flat strip of lines;
  - RandomMatrices §2.1 and BooleanFunctionAnalysis §2.3 for Efron–Stein and the Poincaré inequality on the cube, as comparisons;
  - ContinuousRankLatticesAndFiltrationsPartII §5.1 for the cube inequality, as a comparison.
- **References hold only the collection's own texts.** These statements are new with that collection, and this roadmap restates them for classes:
  - the classes on sets of any size and cube exclusion (1.1, 1.3(vi), (vii));
  - a cube forces a flat, and uniform separation (2.3);
  - parallel flats under exclusion (3.2);
  - the gain (4.3);
  - concentration of smooth members (5.3);
  - meshes (6.4) and valid frames (7.3);
  - soundness of paid certificates (8.3), the two-place obstruction (9.3) and the barrier (10.1).

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (parts, layers) | Summary; How to read the build; Conventions; Layers 1–10 | reworded; one layer per filed section, so "§k(x)" reads as Layer k, clause (x) (moved) |
| How the hypotheses are stated | Conventions ("Sources and status", "Statements under exclusion") | reworded |
| What the statuses mean | Conventions ("Sources and status") | reworded |
| Owned elsewhere (Parts I–III, AP2, CAT) | Scope and ownership; Exact supplier contracts | reworded; ids at the suppliers' numbering |
| Owned elsewhere (Part IV §§1, 2(a), 5, 7(b), (d), 8) | Scope and ownership; contracts; 8.4, 9.4, 10.2, 10.3 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (Part IV §§1.1, 1.2, 2.1, 5.1, 5.2, 7.2, 7.4, 8.1) |
| Notation and conventions | Conventions | reworded; the Lean encoding of axes added |
| §1(a), (b), (i)–(vi), Check | 1.1(a); 1.3(b); 1.2(i)–(v); 1.3(vi); 1.4(viii)–(x) and Checks | reworded; (vii) added; the Check's last sentence is the Check "(g) needs a nonzero member" of 2.3 and 2.3(g) (moved) |
| §2 definitions, (a)–(f), Check | 2.1(a)–(c); 2.2(d); 2.3(e), (f) | same, reworded; Lean `isMember_cubeDist_iff`, `exists_pos_forall_isMember_cube` |
| §2 Needs, addition to AP2 §6.2 | 2.3(e), second form; Scope ("belongs beside") | moved: stated here, AP2 being a pull request |
| §3 strip, (a)–(c) | 3.1(a), (b); 3.2(c) | reworded |
| §3 Needs, addition to CAT §5.2 | CATZeroSpaces §5.3 (unit `additions/flat-strip-two-flats.md`) | reworded: a new section after 5.2, in a CAT(0) form and a form read along the charts; filed route kept |
| §4 definitions, (a)–(e) | 4.1(a), (b); 4.2(c), (d); 4.3(e) | reworded; Lean `exists_hasGain` |
| §4 Needs, addition to CAT §1.3 | CATZeroSpaces §1.4 (unit `additions/averaged-quadrilateral-inequality.md`) | reworded: every finite abelian group, with the filed exponent-2 form as its stated case; the unused "vanishes on the diagonal" dropped |
| §5 (a)–(e), comparisons | 5.1(a); 5.2(b), (c); 5.3(d), (e) | reworded |
| §6 definition of a mesh | 6.1 | cited: ArithmeticTensorProductFormulaPartVI §6.1(a), the same definition for every pseudometric family; restated in Lean as `IsMesh` |
| §6 (a)–(e), comparison | 6.2(a), (b); 6.3(c), (d); 6.4(e) | reworded; route of (e) with n₀ ≥ 1 (C01); Lean `exists_isMesh` |
| §7 (a), (ii) | 7.1 | reworded |
| §7 (b) frames, rows, pairs, chains | 7.2(b) | cited: ArithmeticTensorProductFormulaPartVIII §0.7, read for a class; η-validity for 𝒞 as filed; restated in Lean as `Frame` |
| §7 (i), (iii) | 7.2(i); 7.3(iii) | same; Lean `exists_frame_isValid` |
| Layer 4 preamble (eight rules of Part IV §5) | Layer 8 introduction; 8.4 | corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 (cited from ArithmeticTensorProductFormulaPartIV §5.1) |
| §8 (a)–(c) | 8.3(a); 8.2(b); 8.1(c) | same; the last sentence of (b) stands in 8.3(a) (Conventions, "Clause labels") |
| §9 notation, statement, lemmas (i)–(v), comparison | 9.4; 9.3; 9.1(i)–(iii); 9.2(iv), (v) | reworded; notation corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 |
| §10 | 10.1; notation in 10.2, 10.3 | same; Part IV citations corrected: REV-DESIGN-ArithmeticTensorProductFormulaPartV~3/F01 |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded |
| Known sources; Licence class | References; `sources.toml` | reworded |

Every filed status is carried as filed. No filed statement is marked NOT CARRIED.

## Beyond the filed text

- `Suggested.lean` with five headline statements and the definitions they need. Their docstrings and the "Formal statements" convention record what Layers 8–10 lack.
- In the units, the general form of the averaged quadrilateral inequality, and two forms of the flat strip for two flats with Lean declarations. Their Checks:
  - Z/8 and the unit square for §1.4;
  - the unbounded pair and the ℓ∞ lines for §5.3.
- The check-only needs and the two rewritten Checks.
- The design's additions are carried as the design has them: 1.3(c), (vii), 1.4(viii)–(x), 2.3(g) and 9.2(vi), with their Checks and worked examples.

## Doubts about the filed text

None. The end-goal roadmaps the filed text names exist:

- TateShafarevichFiniteness is on main;
- RankAndOrderOfVanishing and ZerosOfEllipticLFunctions are in the merge order.
