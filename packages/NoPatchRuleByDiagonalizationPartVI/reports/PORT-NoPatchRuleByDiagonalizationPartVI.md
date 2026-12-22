# PORT-NoPatchRuleByDiagonalizationPartVI

- Branch: `roadmap/no-patch-rule-by-diagonalization-part-vi`
- Head commit: `a7eb065` ("NoPatchRuleByDiagonalizationPartVI: roadmap (README, Suggested.lean, metadata)"), on top of `8ab4faa`. That commit holds the two supplier additions (AlmostPeriodicityAndBohrSets §5.6 and SymbolicMethodAndCombinatorialClasses §6.6), applied before the port.
- Folder: `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed in this commit.

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVI.Suggested`:

    Build completed successfully (4188 jobs).

There are 5 warnings, all `declaration uses 'sorry'`, at lines 160, 385, 409, 442 and 456. They are the five theorems `crossingRule_iff_twoErrorCrossingRule`, `Polygon.isThin_eval`, `Polygon.straighten`, `crossingRule_imp_patchRule` and `crossingRule_imp_patchRule_darts`. There are no other warnings and no errors.

**Signature check.** I appended `#check @name` for all 48 declarations to a copy of the file and elaborated it once, through the build command above. Afterwards I restored the file and confirmed with `diff` that it was unchanged. All 48 types printed and I compared each with its README statement. Every elaborated type is the one in the job's `signatures.md`, so no declaration lost a binder:
- `Polygon.isThin_eval` keeps `P.Small C`, `N ^ 2 * k ≤ w`, `2 * C * w + 100 * w + 2 ≤ 2 ^ (35 * w)`, `1 ≤ s`, `s ≤ N` and `Noncrossing (P.Fat k)`.
- `Polygon.straighten` keeps `1 ≤ s`, `s ≤ N` and `P.Small C` under `∀ᶠ w`.
- `crossingRule_imp_patchRule` keeps `hL`, `hH`, `Fintype V`, `card V ≤ K`, smallness, `0 < s`, injectivity and the stub hypothesis.
- `crossingRule_imp_patchRule_darts` has the same binders without `hL`, `hH` and the stub hypothesis, as README 5.4(b) and (c) say.

The only change to a declaration is the body of `IsPClose` (below); its type, `ℕ → ℂ → ℂ → Prop`, is unchanged.

## Gate

    gate NoPatchRuleByDiagonalizationPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The run before the commit failed only on `dirty` (the folder was not yet committed). The run after it passes.

## Dependency check

    depcheck: 80 roadmaps, 298 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The `*Needs:*` lines of 3.1 and 3.2 now cite `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.6`, and the check finds no UNRESOLVED line.

## Draft pull request body

The end goals this roadmap serves are statements made given named inputs:
- the two that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make. For smooth projective schemes of dimension at most 2 over a finite field, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1). For abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds.
- the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

All of them rest on the failure of the patch rule (NoPatchRuleByDiagonalization). That failure is reached modulo a prime through the polygon calculus of PlanarPricesInPositiveCharacteristic. It is reached dyadically through the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1) and ArithmeticTensorProductFormula.

NoPatchRuleByDiagonalizationPartVI writes that polygon calculus in full. It also proves the one dyadic input the other parts leave to it, input (b) of ArithmeticTensorPricesPartII §8.1: the two-error crossing rule with integer errors implies the patch rule in the dyadic reading. The constant is explicit, M = 12000K + 3, and there are at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces. The step holds for legs that are any distinct darts and for all window bounds L, H.

The route has four stages:
1. A patch on at most K vertices becomes a polygon on 4K sites, with strands of labels between sites and a separable kernel.
2. While two fat strands cross, the square terms of the crossing rule are installed along the sides of the square they span, which lowers an energy.
3. A polygon without fat crossings has, across every interval compatible with its fat strands, a short signed basis of slices, from a maximal dissociated set of rows. An interval tree then assembles a decoder whose leaves and forks are grafted one-vertex boxes, a sum of disc-shaped pieces.
4. Straightening by induction on the energy, clipping of exponents and masking of leg values that do not fit finish the step.

Every statement follows OpenAI's formal Lean development in the repository openai/math (unrefereed, machine-written), cited by file and declaration, with its route written here in full. The headline theorems are stated in `Suggested.lean`:
- the step itself (5.4(b), (c));
- the comparison of the crossing rule on labels with that of ArithmeticTensorPrices (1.1(a));
- straightening (5.2(c));
- the thinness of small polygons without fat crossings (4.2(b)).

The two general statements the route needs from other roadmaps are added to them as new sections at the end of their layers:
- the counting bound 2^#Δ ≤ #F for a dissociated set (AlmostPeriodicityAndBohrSets §5.6);
- the splitting of a pair that crosses no member of a non-crossing set of chords (SymbolicMethodAndCombinatorialClasses §6.6).

## Roadmaps this one depends on that are still pull requests

- NoPatchRuleByDiagonalization
- NoPatchRuleByDiagonalizationPartII
- BooleanCircuitsAndBitArithmetic
- PlanarPricesInPositiveCharacteristic
- ArithmeticTensorPricesPartII

The suppliers on main are ArithmeticTensorPrices, AlmostPeriodicityAndBohrSets (with its new §5.6) and SymbolicMethodAndCombinatorialClasses (with its new §6.6). The README cites no id that only an open revision defines, and no open pull request drops an id it cites (overlap report: none).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form. It states the headline theorems 1.1(a), 4.2(b) (with 2.4(e)), 5.2(c), 5.4(b) and 5.4(c), and only the simple definitions they need: the restated objects of NoPatchRuleByDiagonalization §§2.1, 3.2 and ArithmeticTensorPrices §§3.1, 5.1, plus mixings, polygons, closeness, approximations, bounds and expansions. The package's repair rounds had already removed `twoErrorCrossingRule_imp_patchRule` (5.4(d), the composition of 1.1(a) and 5.4(b)), which stays a README target. The port made one change to the Lean, a format note of the accepted review (below). No headline that is statable at the pins is missing.

## Review remarks applied

The accepted review (of `359741a`) raised C01–C03 and N01–N03, all non-blocking:
- **C01, C02 and C03** were already applied by the package's later repair rounds.
  - C01: `twoErrorCrossingRule_imp_patchRule` was deleted, and the docstring of `crossingRule_imp_patchRule` says it is the case of 5.4(c).
  - C02: NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6 were taken off the Needs line of 2.2; they stay in its Comparison.
  - C03: the addition to SymbolicMethodAndCombinatorialClasses was renumbered 6.6, since 6.5 is taken on main.
- **N01, applied here.** The Needs line of 3.1 changes from "AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set)" to "AlmostPeriodicityAndBohrSets §5.6". The Needs line of 3.2 changes from "SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …)" to "SymbolicMethodAndCombinatorialClasses §6.6". The units are now in the suppliers on this branch, at those ids (`### 5.6 The size of a dissociated set`, `### 6.6 A triangle on every pair that crosses no member of a non-crossing set`). The section check accepts both.
- **N02, applied here.** `IsPClose` now bounds the error by `(2 : ℝ) ^ (-(P : ℝ))`, as the declaration of ArithmeticTensorPrices does, in place of `(2 : ℝ) ^ (-(P : ℤ))`. The two are the same number. The README's "restated as those sections define them" is now literally true. The header gains `public import Mathlib.Analysis.SpecialFunctions.Pow.Real` for the real power.
- **N03, applied here.** In 5.1, "for reals x, y, z, integers k and m, n ∈ ℕ" becomes "for reals x, y, z, an integer k and m, n ∈ ℕ".

There are two further edits of my own:
- The Summary's list of neighbours dropped "; Mathlib supplies dissociated sets", which leaves five neighbours, as the README form asks. Mathlib's dissociated sets stay in 3.1 and in the supplier contracts.
- The opening runs to about 575 words, a little over the guide's "about 500". It is otherwise the package's text, carrying the filed end goal and three headline theorems with their hypotheses; I did not shorten it further.

## Supplier replacements and duplication removals

None in this port. The package already cites rather than restates the following:
- the area calculus and joins (NoPatchRuleByDiagonalizationPartII §§1.1–1.3);
- signed digits (BooleanCircuitsAndBitArithmetic §4.4(i));
- the Mathlib span of a maximal dissociated subset (`Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`, the `to_additive` form of `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, `Mathlib/Combinatorics/Additive/Dissociation.lean`, which asks `CommGroup`, `Fintype` and `DecidableEq`);
- P-closeness and the two-error crossing rule (ArithmeticTensorPrices §§3.1, 5.1);
- the patch rule and its bounds (NoPatchRuleByDiagonalization §3.2, ArithmeticTensorPricesPartII §8.1);
- the polygons, thinness and statements (a)–(f) of PlanarPricesInPositiveCharacteristic §2.3.

Each removal is recorded in `## Scope and ownership`.

**Duplication sweep.** I ran `roadmaps grep -i --readme-only` over every open roadmap pull request and main for these objects: mixing space, decoder, interval tree, graft, straighten, clipping, crossing rule, signed family, spot at width, partition function, rectangle identity, maximal dissociated.
- **Hits in this subject.** The only hits are the cited owners: PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, ArithmeticTensorPricesPartII and ArithmeticTensorPrices, plus AlmostPeriodicityAndBohrSets §5.3 for the maximal dissociated subset.
- **Hits in other senses.** Channel-coding decoders; bit-code decoders in NoPatchRuleByDiagonalizationPartIV; straightening of ∞-categories; grafting of trees; partition functions in physics roadmaps.
- **Mixing spaces and interval trees** match nowhere.
- **Closest roadmaps, read.** I read the five closest: PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIV and ArithmeticTensorPricesPartII. I also read PlaneTreesAndDissections §4.2 on main, which has regions of dissections but not the splitting of a pair crossing no member of a non-crossing set.
- **Laminar families.** Tau Ceti has `TauCeti.NestedOrDisjoint` (`TauCeti/Order/NestedOrDisjoint.lean`, `a ≤ b ∨ b ≤ a ∨ Disjoint a b`, namespace `TauCeti`), cited in the Comparison of 3.2 only.

No new duplicate was found.

**Ownership.** This roadmap owns networks and grafting, boxes and decoders, decodable tables, signed families, interval trees, mixing spaces, webs, polygons over mixing spaces, quads, spots and children, the calculus of approximations, straightening, clipping and masks. No roadmap on main, board package I checked or open pull request states them. PlanarPricesInPositiveCharacteristic §2.3 owns its narrower polygons and the statements (a)–(f); this roadmap cites them and writes their routes. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap: all are in `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVI`.

## Supplier citations checked at the present text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes: P-closeness and its calculus, real parts | |
| 1.1 | ArithmeticTensorPrices §5.1 | main, `### 5.1 Terms of height C and the rule` | yes: square terms, load, height, the rule, the Check D = 1 | |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | head 43e69c7, `### 1.1 Signed areas of lists` | yes: (a) concatenation, (c) zero vectors | |
| 2.2 | NoPatchRuleByDiagonalization §§2.1, 3.2 | head 665c444 | yes: flows exposed on any list, disks, boundary sums (a); local rules, smallness, partition functions, pieces | |
| 2.2 | NoPatchRuleByDiagonalizationPartII §§1.2, 1.3 | head 43e69c7 | yes: (a), (b) for groups without 2-torsion; renaming; joins (b), (c) | |
| 2.3 | NoPatchRuleByDiagonalization §§2.1, 3.2; NoPatchRuleByDiagonalizationPartII §§1.1, 1.2 | heads as above | yes | |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | head 9cb6560, `### 4.4 Signed digits` | yes: (i), digits in {0, 1} below m, top digit ⌊z/2^m⌋ | |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | head 031ad26, `### 2.3 Polygons and their straightening` | yes: thinness at depth d, pieces of width 3d + 2w | |
| 3.1 | AlmostPeriodicityAndBohrSets §5.6 | this branch, `### 5.6 The size of a dissociated set` | yes: 2^#Δ ≤ #F, additive reading | supplier addition |
| 3.2 | SymbolicMethodAndCombinatorialClasses §6.6 | this branch, `### 6.6 A triangle on every pair that crosses no member of a non-crossing set` | yes: the splitting over ℤ | supplier addition |
| 4.2, 4.3, 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | head 031ad26 | yes: (a), (b), (c), (e) and the definitions compared; its Check at N = 5 (12, 8, 10) | |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | head 665c444 | yes | |
| 5.1 | ArithmeticTensorPrices §3.1; NoPatchRuleByDiagonalization §3.2 | main; head 665c444 | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.2; ArithmeticTensorPricesPartII §8.1 | heads 665c444, 571f6d5 | yes: −Lw ≤ e ≤ (H + M)w, widths 1000(K + 1)w and 1000w | |
| 5.4 | NoPatchRuleByDiagonalization §§1.1, 3.2 | head 665c444 | yes: dyadic expansion in ℝ, PR_φ | |
| 5.4 | ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1 | main; head 571f6d5 | yes: input (b) "with integer errors in place of Gaussian-integer ones"; route step 1 | |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | head 031ad26 | yes: (f) masks | |

Cited outside the Needs lines and also resolved:
- NoPatchRuleByDiagonalization §5.2, which says its input (b) route "is planned for Part VI of this roadmap";
- NoPatchRuleByDiagonalizationPartII §§2.3(c) and 2.6(c);
- PlanarPricesInPositiveCharacteristic §§3.1–3.3;
- AlmostPeriodicityAndBohrSets §5.3, whose route step 2 cites the multiplicative Mathlib lemma;
- SymbolicMethodAndCombinatorialClasses §6.1;
- ArithmeticTensorPricesPartII §§8.2–9.3.

The downstream consumer NoPatchRuleByDiagonalizationPartX is a board package. Its filed §11 takes the failure of the crossing rule from Part VI §§1 and 14(b), as the README's consumer note says.

## Adversarial pass (recomputed in this port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, area witness | unit square | 1 + 0 − 1 + 1 + 0 + 1 = 2 | true | none |
| Conventions, closeness witness | 1.5·2^(−m), m ≥ 1 | g = 0: 1.5·2^(−m) > 2^(−m); g ≠ 0: ≥ 2^m − 1.5·2^(−m) ≥ 1.25 > 0.5 | not m-close, as stated | none |
| 1.1 Check, one bit | (0,0,0,0), (0,1,0,1), (0,1,1,0), (1,0,1,0), (0,0,1,1), (0,1,0,0) | 1 = 0 + 1; 1 = 1 + 0; 0 = −1 + 1; 1 = 1 + 0; 0 = 0 + 0; 0 = 0 + 0 | identity holds | none |
| 1.1 Check, flattening ranks | cuts 12∣34, 14∣23 | term ≤ 4^v resp. 4^u (indices a, b resp. i, j cross); indicator 4^w on both (permutation matrices) | one term needs u, v ≥ w | none |
| 1.1(a) | C < 0; real parts | for w ≥ 1, \|e\| ≤ Cw < 0 forces r = 0, height max(C, 0) = 0; Re(2^P g + e) = 2^P Re g + Re e, \|Re e\| ≤ \|e\| | iff holds; N02 change keeps the bound's value | `IsPClose` exponent made real |
| 2.1 | a = ((1,0)), b = ((0,1)), c = ((0,1),(1,0)), x = (1,1), y = (−1,−1) | 3, −1, 2 | 3 + (−1) = 2 | none |
| 2.1 control | c = ((1,0)), y = (0,1) | left −1, right 0 | closing condition needed | none |
| 2.2 Check, leg order | the flow of the Check | vertex areas −1 and 1; along (A0, B1, B2, A2): 0; along (A0, A2, B1, B2): 2 | disk along l ++ t ++ r only | none |
| 2.3 counts | leaf, fork | 2^(2w+d) ≤ 2^(3d+2w); 1 + (2\|l\| − 1) + (2\|r\| − 1) + 1 = 2\|l ++ r\| | bound holds, attained for two leaves | none |
| 3.1(b) margin | all b, d | 2^b + 2^d·2^b = 2^b(1 + 2^d) < 2^(b+d+2) | true | none |
| 3.1(c) route | rectangle identity at (splice_l(y, z), p_t) | splice_l(splice_l(y,z), p_t) = splice_l(y, p_t); splice_l(p_t, splice_l(y,z)) = splice_l(p_t, z) | route closes | none |
| 3.2 Comparison | a = i; b = j; i = b; a < i < b < j | nested; nested; disjoint; overlapping, not nested | crossing ⇔ neither nested nor disjoint | none |
| 4.3 Check | one vertex, legs (v,0), (v,1) | site 0: 8w + 4w + 2w = 14w; site 1: 2w | ≤ 32w | none |
| 4.4(a) | general; N = 4, 5 at 0<1<2<3; length potential at 0<1<3<5 | cross − horiz = 2(c−b)N − 2(c−b)(d−a); cross − vert = 2(b−a)(d−c); 8, 6, 6; 12, 8, 10; 7, 3, 7; Σ_(N≤14) C(N,4) = C(15,5) = 3003 | closed forms and counts right | none |
| 5.1(a)(iii) | x = 1/4, z = 2, k = 1, m = 2 | zx = 1/2: \|1/2\| ≤ 2^(−1); 1/2 − 4g ∉ [−1/4, 1/4] | k + n ≤ m needed; "an integer k" matches k < 0 remark | wording (N03) |
| 5.2 Check | N = 4, J = 17 | 32·256·34 + 1 = 278,529; 32·256·17 = 139,264 | true | none |
| 5.3(a) | general bound; b = 3, w = 1, l = h = 1, m = 6, x = 5 | \|lo\| ≤ 2^(−l) + 2^(w+b−l−1) ≤ 2^(w+b−l+1); \|hi\| ≤ 2^b + 2^(w+h+b) + 2^(w+b−l+1) ≤ 2^(w+h+b+2); 5 = 2^(−1)·2 + 2^1·2 | y, z bounded by 2^m | none |
| 5.3(b) | e = −Lw, e = Hw | [−Lw, (−L+M)w], [Hw, (H+M)w]; 6ws + 2w ≤ 24Kw + 2w ≤ 1000(K+1)w | window missed | none |
| 5.4 Check | K = 1 | 2·12003·19 + 2 = 456,116 ≤ 524,288; at 18: 432,110 > 262,144 | threshold w = 19 | none |
| 5.4(a)(iii) | a vertex carrying two legs | both messages are x_i, x_j, which fit when x fits | no weight changes | none |

## Anything unresolved

- `design/plan.json` of the package still names the SymbolicMethodAndCombinatorialClasses addition "§6.5" in its `suppliers` list (noted by the round-2 red team). That file is not part of the roadmap folder, so the port does not touch it. The applied unit, the README and `additions.json` carry 6.6.
- The accepted review's two questions for the human reviewers stand. One is the name and binder agreement of `Label`, `Term`, `Term.contract`, `CrossingRule` and `Noncrossing` with the Apache-2.0 library. The other is the library's unfilled copyright placeholder and the source's class `author-page`.
- The Summary is about 575 words, a little above the guide's "about 500" (see above).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Square terms and the crossing rule | 1.1 | reworded: "term at width w" for the filed "square term", the name ArithmeticTensorPrices keeps for the term without exponent; the filed Comparison is carried, and its two directions are stated as the equivalence 1.1(a) |
| §2 Networks, grafting and pieces | 2.1, 2.2 | reworded: the area substitution of the route is stated as 2.1; the filed "Part II §2 (comparison)" follows its text to NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6, cited in the Comparison of 2.2 |
| §3 Boxes and decoders | 2.3 | same |
| §4 Spanned and thin tables | 2.4 | reworded: "decodable along l" for the filed "thin along l", keeping "thin" for the notion of PlanarPricesInPositiveCharacteristic §2.3; (c), signed digits: cited: BooleanCircuitsAndBitArithmetic §4.4(i) (the filed §4(d)(i), placed there under that number) |
| §5 Signed representatives on a cut | 3.1, and AlmostPeriodicityAndBohrSets §5.6 | moved: the filed "addition to AlmostPeriodicityAndBohrSets §5.2" is the new section §5.6 at the end of that roadmap's Layer 5. The Mathlib statement is cited: Mathlib `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`. The Needs line now cites §5.6 |
| §6 Non-crossing chords and interval trees | 3.2, and SymbolicMethodAndCombinatorialClasses §6.6 | moved: the filed "addition to SymbolicMethodAndCombinatorialClasses §6.1" is the new section §6.6 at the end of its Layer 6 (6.5 is taken on main); the Needs line now cites §6.6 |
| §7 Mixing spaces, strands and webs | 4.1 | same |
| §8 Polygons and thin polygons | 4.2 | reworded: "decodable" along the full list, then thin in the sense of PlanarPricesInPositiveCharacteristic §2.3 by 2.4(e) |
| §9 The initial polygon | 4.3 | same |
| §10 Uncrossing by two potentials | 4.4 | same |
| §11 Precision and approximation by pieces | 5.1 | reworded: "close" for "almost"; this port: "an integer k" (N03), the filed "integers k" with m, n ∈ ℕ |
| §12 Straightening | 5.2 | same |
| §13 Clipping and the exact expansion | 5.3 | same |
| §14 Masks and the step from the crossing rule to the patch rule | 5.4 | same: (a), (b) as filed, with M = 12000K + 3; the filed remark on all L, H and legs that are darts is stated as (c); the filed (c) Uses is the Uses paragraph |

The filed statuses ("T1", proved in the collection's Lean development at the named locator) are carried as "proved there by the declarations named", with the route written in full (Conventions, "Reading the library").

The filed citations follow their texts to their present ids:
- Part I §§1, 4, 6, 12 → NoPatchRuleByDiagonalization §§1.1, 2.1, 3.2, 5.1–5.2;
- Part II §1 → NoPatchRuleByDiagonalizationPartII §§1.1–1.3;
- AP2 §8.1 → ArithmeticTensorPricesPartII §8.1;
- PP §2(a) → PlanarPricesInPositiveCharacteristic §§2.3 and 3.2.

The filed end goal ("Why it matters") is the first paragraph of the Summary.

## Beyond the filed text

Nothing beyond the filed text was added in this port. The edits are N01 (two Needs lines name the added sections by id), N02 (the exponent of the restated `IsPClose`), N03 (one wording) and the removal of one clause from the Summary's list of neighbours.

The package's additions beyond the filed text are unchanged:
- 1.1(a) as an equivalence, and the API of heights;
- 2.1 as a section of its own, and 2.2(b) renaming as a statement;
- 2.4(e), the passage to thinness;
- the Comparisons of 3.2 (`TauCeti.NestedOrDisjoint`) and 4.2 (the polygons of PlanarPricesInPositiveCharacteristic);
- 5.4(c) as a statement, and 5.4(d);
- the Lean statements of `Suggested.lean`;
- the Checks beyond the filed ones.

## Doubts about the filed text

- None about the statements.
- I did not reopen the named development (openai/math, folder lean/OAI, commit 25d68c0) in this port. The status stays as filed. The accepted package review read all fifteen locators there and found each to bear the filed status.


Pull request: #8013 (roadmap/no-patch-rule-by-diagonalization-part-vi at a7eb065)
