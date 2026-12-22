# Design report: DESIGN-NoPatchRuleByDiagonalizationPartIV

Files written: `packages/NoPatchRuleByDiagonalizationPartIV/design/README.md`, `packages/NoPatchRuleByDiagonalizationPartIV/design/plan.json`, `packages/NoPatchRuleByDiagonalizationPartIV/sources.toml` (the version note shortened, DiskBasic added to the locator), and this report.

## What the design covers

A Part II of NoPatchRuleByDiagonalization (parent in `plan.json`). It has eight layers and 37 sections, each section a target. `validate_plan` returns `[]`, and `design_summary` reads "design of NoPatchRuleByDiagonalizationPartIV: 8 layers, 37 targets, 48 tests, 1 gap (1 for suppliers)".

- **Layer 1, rules of derivation (1.1–1.8):**
  - the circuit reading of derivability over B_r, r = max(4, w), against BooleanCircuitsAndBitArithmetic §1.5, which that roadmap leaves "to the roadmap that uses both";
  - weakening; composition and the finite union; one gate and the connectives; quantifiers; pullback and composition with easy maps; promises; case analysis and covers; presented values and lookup.
- **Layer 2, presentations (2.1–2.4):** the constructions with their lengths, their fastness, easy maps into them, and the tests of codes.
- **Layer 3, arithmetic on two's-complement digits (3.1–3.5):** low digits; arithmetic on n digits; bounded results; recognition of numerals and signed integers; orders of codes.
- **Layer 4, emissions (4.1–4.6):** monotonicity, pullback and padding; formation and transport; case analysis, negation, options and sums; bounds; reading; fast soups and loads.
- **Layer 5, equation systems (5.1–5.3):** the definition; systems from derivations; systems from fast presentations, with the code test as an extra output.
- **Layer 6, grids and slabs (6.1–6.5):** grid realisations; their construction; installation on the grid; the slab theorem; grids as panels (moved down, below).
- **Layer 7, pairwise lifting (7.1–7.4):** pairwise agreement; pairwise lifting, routed through BooleanCircuitsAndBitArithmetic §3.5; permissions at short addresses; images and padding.
- **Layer 8, grades (8.1–8.2):** the order of monomials in a general tower and at a scale; grade arithmetic with the remark on the bounding procedure.

The section numbering matches the filed lettering: filed §N(x) is section N.m, x being the m-th letter. Parts V, IX and X cite the filed lettering, and their triages say they follow a table from it; the Conventions state the rule. 6.5 is the only section with no letter.

## Inputs read

- The filed text and the triage (`target.md` and the triage report).
- Part I:
  - the accepted design README (`packages/NoPatchRuleByDiagonalization/design/README.md`) in full;
  - the package README and `Suggested.lean` at the head of its board pull request (#42076 at 4ca850b), read-only. The package adds a section 2.3 (cuts) and Lean names; the sections cited here (1.3, 1.4, 2.1, 3.1, 3.2, 3.4) are unchanged from the design, apart from Lean-name sentences.
- BooleanCircuitsAndBitArithmetic: the board package README (`packages/BooleanCircuitsAndBitArithmetic/README.md`), and the README at the head of its content pull request (#7729 at 65baa15). The cited sections 1.1, 1.3–1.5, 3.1, 3.4, 3.5, 4.2, 5.1, 5.3–5.5, 6.1 and 7.1–7.3 are identical in the two copies; only the Summary differs.
- ArithmeticTensorPricesPartII §8.1 at the head of #6991 (571f6d5).
- Part II's filed text (§7, grids are panels) and triage; the triages of Parts V–VIII, for their citations of this part.
- Roadmaps on main in this shape, for the form: LefschetzPencilsAndVanishingCyclesPartII, ModularCurvesPartII and DeligneWeightsAndPurityPartII (titles and openings), and the Part I and BooleanCircuitsAndBitArithmetic READMEs in full.
- The Lean source, OAI26lib at commit 25d68c0, from the worker's extractions:
  - DSL, DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLGrid, DSLLift, BoundCore, Scale and DiskBasic, read whole or at every cited declaration;
  - Bound, at its header and its `diag_bound` syntax;
  - DSLRealize, from its GitHub page at the same commit (the raw file is not cached).

Witnesses (`OAI26lib line N` = line of the worker's extraction, file line + 4):

- DSL.lean: Makes 52, weaken 236, trans 270, union 278, Codec 67, Easy 91, Fast 95, option 141, sum 153, fin 164, signed 191.
- DSLLogic.lean: iUnion 31, gateFin 52, gate 60, ball 122, all 146, pull 182, Bit.comp 214, rewire 246, extend 255, by_cases 319, cover 358, Easy.eq 399, Easy.gate 409, fast_short 426, test_exists 434, check 445, Fast.prod 549, Fast.pi 587, Fast.option 630, Fast.sum 705, lookup 725.
- DSLArithmetic.lean: Low 38, of_bit 74, cons 78, mask 97, add_carry 120, lnot 141, sub 148, mul 158, of_low 210, lt 240, toNat 423, natAbs 429, NDigits.eq 411, NDigits.sub 435, ofBits_iff 475, fast_fin 497, fast_signed 548, order_lt 622, range_embedFin 632.
- SoupFast.lean: Emissions 61, Emits 71, pad 241, single 267, dense 295, embed 313, tag 373, support_bound 395, bound 404, load_add_le 454, load_prod 491, load_charges 515, charges_bound 524, exponent_bound 533.
- SoupCalculus.lean: pull 37, comp 49, by_cases 67, neg 103, evalCost 124, eval 127, zeroCost 138, test_zero 142, optionElim 171, sumElim 207.
- DSLGrid.lean: turn 27, grid 57, connected 69, row_sweep 98, disk 130, panel 191, rule 222, slab 227, value 309, small 319, Codec.Fast.slab 351.
- DSLLift.lean: test_image_exists 52, digits_extend 79, patch 98, patch_injective 109, JointPairs 139, lift 205, count_eq 238, width 241, request 257, easy_request 262, realize 274.
- BoundCore.lean: G 17, dom 25, v_eq 46, lt_of_dom 74, v_mul 104, v_pow 111, v_add 117, L_N 176, L_B 180.
- Scale.lean: horizon 37, Scale 39, B_far_lt_N 106.
- DiskBasic.lean: area_append 40, area_reverse 62, area_map_neg 75.
- DSLRealize.lean (GitHub page, page lines, not file lines): WirePlan 1036, Makes.realize_from 1174, Makes.realize 1236, Codec.Fast.realize 1250, RealizationLoom 1334, Codec.Fast.loom 1520.

Every filed cost was compared with the declaration's statement, and all agree. Some of the comparisons:

- the option at 3k + 1 and the sum at 3(k + l) + 5;
- the signed presentation fast at 7n + 37: the two comparisons cost 3(n + 5) + 1 and 4(n + 5), joined by one ∨;
- E(len c, k, l), and the zero test;
- the slab bounds (b + k + 6)⁴ and w + 10;
- the address length ⌈log₂((len c + k)²)⌉ + 2q;
- the five cases of `dom`.

## Decisions that differ from the triage

- **C4 is outdated; the filed identification stands.** BooleanCircuitsAndBitArithmetic §7.3 now has the formal library's codes:
  - the option code with flag 1 on Y and ⊥ ↦ 0;
  - the disjoint-union code as the pair of option codes with exactly one flag set, on w + w′ + 2 bits;
  - both for payloads w, w′ ≥ 1.

  So the filed sentence "the numerals, products, options and sums are the fixed-width encodings of BCBA §7(b)(i), (iii), (iv) (its options and sums have payloads of at least one bit; here len c = 0 is allowed)" is true as filed. It is carried in 2.1 as a comparison.
- **The bridge (1.1(a)) is owned here.** BooleanCircuitsAndBitArithmetic, under Scope, leaves "the bridge" between derivability with width w and its §1.5 to "the roadmap that uses both". This is that roadmap.
- **C1, C2, C3 and G1 are applied:**
  - 7.2 is routed through BooleanCircuitsAndBitArithmetic §3.5, with the formal library's direct induction kept as a second route;
  - the monotonicity and cost-0 facts of Part I §1.4 are cited;
  - the laws of BooleanCircuitsAndBitArithmetic §1.5 are cited through 1.1;
  - the general tower form is 8.1(a), beside the filed scale form 8.1(b).

## Adversarial pass

Computations were made with scripts in the job's scratch directory (exact integers and rationals, exhaustive where stated).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) circuit reading | step with 0 arguments; step with n ≤ r | 0-argument step adds a constant, deleting it lowers the count; 1 ≤ n ≤ r steps are ω∘u with ω ∈ B_r (BCBA 1.5 needs arity ≥ 1) | holds | 0-argument case written into the route |
| 1.1(a) finite form | filed "for finite A" vs BCBA "finite T" | finite A and derivable E force E finite; finite E is the general form | holds | stated for finite E (implies the filed one) |
| 1.1(b) weakening | w = 0 → w′ = 4: r = 4 both; E′ ∋ bit of A′ | r ≤ max(4, w′); bits of A′ at hand | holds | none |
| 1.1 cost 0 / width | {0,1}² coords; {0,1}⁵ at w = 0 | x∧y cost 1; parity of 5 cost exactly 2 (step reads ≤ 4) | holds | Checks added |
| 1.2 finite union | I = ∅ | empty union at cost 0 | holds | none |
| 1.3 gate on a family | #I = 5 > r = 4 | parity of five cost-0 bits costs 2 ≠ 1 | hypothesis #I ≤ r needed | Check added |
| 1.4 ∀/∃ | I = ∅ | true/false at cost 0 = 0·(k+1) | holds | filed Check carried |
| 1.5(a) b∘g | parity of 8 coordinates at w = 0 via two half parities | len c·l + k = 3; 2 steps touch ≤ 7 coordinates, so cost > 2 | holds; plausible wrong rule "k + l" refuted | Check added |
| 1.6 promises | Y = {0,1,2} by 2 digits, bit ≡ 1 | lift = constant 1 accepts 11 | holds (lift ≠ test) | Check added |
| 1.7(b) cover | I = ∅ | cover forces Σ = ∅, cost 0 | holds | Check added |
| 1.8(a), (b) | len c = 0; {0,1}⁵ by itself at w = 0 | g = g′ constant, cost 0; parity cost 2 > 5·0+1 | (b) needs len c ≤ r | Checks added |
| 1.8(c) lookup | cost #I·(len c(k+2)+l+2) vs `Bit.lookup` | matches | holds | none |
| 2.1 option/sum | one-point sets (len 0) | codes (0),(1); (1,0),(0,1); lengths 1 and 2 | holds | filed Check carried |
| 2.1 signed | n = 0 | codes 00, 10, 11 for 0, 1, −1 | holds | Check |
| 2.2 option fastness | len c ≤ k, k = 0 | test = flag ? code : payload zero, cost 0 + k + 2·len c + 1 ≤ 3k + 1 | holds | none |
| 2.2 sum fastness | k = l = 0 | (3·0+1)+(3·0+1)+1, then restrict +2 → 5 | holds (= 3(k+l)+5) | filed Check carried |
| 2.2 option test, plausible wrong variant | {0,1} by one bit | accepts 00, 10, 11, rejects 01 | holds; ignoring payload at flag 0 accepts 01 | Check added |
| 2.4(a) | {0,1,2}, R true | rejects 11 | holds | Check added |
| 3.1 n + 2 digits | n = 0, z = ±1 | z_0 = 1 for both, z_1 = 0 vs 1 | n + 1 digits insufficient | Check added |
| 3.2 low digits | \|x\|,\|y\| < 20, c ∈ {0,1}, n ≤ 4 | exhaustive: dependence on low digits only (sum and product) | holds | filed Check carried |
| 3.2 complement convention | x = 5, −6 | digits 1,0,1,0,0,… and 0,1,0,1,1,1,… | complementary (two's complement) | witness in Conventions |
| 3.2 3n² | n = 0..4 | Σ3j = 0,3,9,18,30 ≤ 0,3,12,27,48 | holds | Check |
| 3.3 order on n + 3 digits | n = 0, x = 1, y = −1 | x−y = 2; 2 digits read −2; 3 digits 010, sign 0 | n + 3 needed | Check added |
| 3.3 max, \|x\| | cost of selector on sign | k + 0 + k + 1 = 2k+1; natAbs 2k+1+(n+2)(k+3) | matches `toNat`, `natAbs` | none |
| 3.3 x = y | route | ∀ over n+2 digits of k+l+1 → (n+2)(k+l+2) | matches `Digits.eq` | route corrected (no 1.8) |
| 3.4 signed test | n = 0..5 | passing words 3, 5, 9, 17, 33, 65 = 2^(n+1)+1, equal to codes; n = 0: 00, 10, 11; 01 fails | holds | filed Check carried |
| 3.4 cost 7n + 37 | n = 0..3 | 37, 44, 51, 58 from (3(n+5)+1)+4(n+5)+1 | holds | none |
| 3.4 m ≤ 1 | `Nat.clog` 2 m = 0 | len 0; test is "0 < m" | holds | Conventions witness ⌈log₂ 1⌉ = 0 |
| 3.5 order | {0,1}² by itself, two numberings | ν(10) = 1 < ν(01) = 2; reversed numbering reverses | numbering-dependent; costs hold for every numbering | Check added |
| 4.1 exact k slots | C = ∅ | ℤ^∅ one element, no destination | hypothesis C ≠ ∅ needed | Check added |
| 4.2 single entry | k = 0 | only q = 0 at k = 0 | k ≥ 1 needed | filed Check carried |
| 4.3 negation | k = 0 | rule gives 6, true cost 0 | upper bound | Check |
| 4.4 bounds | k = 0..7; attainment at k = 2 | k2^k = 0,2,8,24,64,… ≤ 1,4,16,64,256; two slots of 4 give entry 8 | holds, attained | Check added |
| 4.5 E | (len c,k,l) = (·,0,·), (1,1,0), (1,1,1) | 0, 28, 32; zero test 137 | holds | Check added |
| 4.6 loads | v = e₁, v′ = −e₁ | load(v+v′) = 0 < 2 | subadditivity strict | Check added |
| 5.1 uniqueness | t₀ = ¬t₀, t₀ = t₀ | 0 and 2 solutions | not systems | filed Check carried |
| 5.2 zero-argument steps | step with n = 0 | unknown with constant op; equivalent to one-argument gate on constant 0 | holds | route sentence added |
| 5.3 output ∗ | example of 6.2 without ∗ | 4 consistent assignments (word 11 added); value at x = 0 becomes 1 | ∗ needed | Check added |
| 6.1 definition | α nonempty | \|γ(a)\| = \|s(κ_a(0))\| ≤ 1; ρ injective → α finite | forced | Check added |
| 6.2 example | α = {0,1,2}, γ = (1,−1,1), λ = [a=2], b = 1, k = 2, m = 7 (k+3k = 8 ≤ 8), 12 rows | 4096 row assignments, exactly 3 consistent (codes 00, 10, 01), unique columns; values 0, 1 | holds | filed Check carried |
| 6.3 weights | weight s at every vertex, γ = −1, even grid | (−1)^even = 1 ≠ −1 | weight at one vertex needed | Check added |
| 6.3 degenerate | b = 0; α = ∅ | Σ_a γ(a); 0 | holds | filed Check carried |
| 6.3 width | #W ≤ 2^w′ | states ≤ 2#W ≤ 2^(w′+1); messages < #W, < 2 | holds | none |
| 6.4 inequalities | all b, k ≤ 60, len c ≤ k, m = (3+b)(k+1) | 0 failures of b ≤ m+1, k+(2+b)k ≤ m+1, 3+len c+m ≤ (b+4)(k+2) ≤ (b+k+6)², m+1 ≤ (b+k+6)², product ≤ (b+k+6)⁴; r+6 ≤ w+10 for w < 100 | holds | filed Check carried |
| 6.4 \|γ\| ≤ 1 | γ = 2 on a point | enumerate α × {0,1}, fast at 1, weights 1, b = 0: value 2 | bound forced by smallness; larger weights by enumeration | Check added (triage G3) |
| 6.5 grids | n, m ≤ 2, b ≤ m+1; reversed lists | area identity on a basis of flows and pairwise sums (polarisation): all hold; reversed b = 3 fails for n = 0,1,2 (m = 2); reversed b = 2 holds (area(p,−p) = 0) | holds | Checks added |
| 6.5 b ≤ m+1 | b = m+2 | no vertex for terminal m+1 | needed | Check added |
| 7.1 without helpers | parity on {0,1}³ | 000 agrees pairwise (via 001, 010, 100), R(000) false | helpers needed | Check added |
| 7.2 lifting | (x₀⊕x₁)∧x₂ and maj(x₀,x₁,1)⊕x₂ on {0,1}³; s₀=x₀⊕x₁, s₁=¬x₀, s₂=s₀∧s₁ on {0,1}², q = 4 | 2048, 2048, 16384 pairs (x, y): 0 mismatches | holds | filed Check carried (third derivation chosen here) |
| 7.2 K ≠ ∅ | one-point Ξ, no bit, k = 0, R false | empty rows agree vacuously | needed | filed Check carried |
| 7.2 rows over codes | Ξ = {0,1}³∖{000}, R true, k = 0 | 000 agrees in every pair | statement must quantify over codes x | Check added |
| 7.2 route via BCBA 3.5 | zero-argument and absent steps | one-argument gates on constant 0, argument word 0^q = formal library's helper word; n + s = #I + k ≥ 1 ⇔ K ≠ ∅ | reduction valid | route written |
| 7.3 length | len c = 3, k = 2, q = 4 | 25 pairs, ⌈log₂ 25⌉ = 5, n ≥ 13 | holds | Check added |
| 7.4 image test | α = {0,1}, β = {0..3}, f(a) = 2a | p = q′ = 0, k = 1: bound 7; true cost 1 | holds (upper bound) | Check added |
| 8.1(b) toy scale | h = 2, f = 2, T = 5, N = 2^(B(2)); n ≤ 2, b,t ≤ 3, e ≤ 4 | 240 grades, 57,600 pairs, 12,768 satisfy hypothesis, 0 failures | holds | filed Check carried |
| 8.1(a) tower | (h,T) = (0,1),(1,2),(2,3),(3,4), B = T^h, N = B^h | no counterexample among small grades | holds | general form added |
| 8.1(a) T^h ≤ B | h = 2, T = 3, B = 2, N = 4 | (0,0,0,2), (0,1,0,1): both value 2 | hypothesis needed | Check added |
| 8.1 e ≤ h | h = 2, T = 3, B = 9, N = 81 | (0,0,1,3), (0,1,0,1): both value 9 | hypothesis needed | Check added |
| 8.1(b) from (a) | scale facts | h ≤ f < T; T^h ≤ T^f < B(1); B(1)^h = B(h) ≤ B(f) < N (`B_far_lt_N`) | holds | none |
| 8.2 grade products | (0,0,0,3)² | value 9; additive coefficients would give 6 | holds | Check added |
| 8.2 scale values | B(i) = 2^(iT) = 2^v(0,0,1,i); N = 2^L, L = v(0,10⁶,0,1) at B = B(1) | identities | holds | none |

Context and generality:

- Every statement is for an arbitrary set Σ and width w, as in the formal library, where Σ is an arbitrary type.
- Presentations force their sets to be finite. No statement is narrowed below the formal library's.
- 8.1(a) is wider than the library. 6.5 is the library's grid for every n, m and b ≤ m + 1.

Duplication by object, checked with `roadmaps grep` (main and open heads) and against the pinned Tau Ceti and Mathlib:

- The searches were for "slab theorem", "grid realisation", "pairwise agree", "helper column", "emission", "order of monomials", "equation system", "grids are panels", "weighted enumeration" and "short address".
- Only unrelated hits: DifferentialGeometry's smooth slab theorem, CombinatorialHeegaardFloer's grid realisation of a skein triple, FreeGroupsAndLimitGroups' equation systems, and EffectiveBoundsPartII §5.3.
- Tau Ceti at f98bd9c has algebraic circuits, Boolean-function analysis and comparator networks, but no Boolean derivations, presentations, emissions, port maps or slabs.
- Mathlib and Batteries at 9a422c5 have:
  - `Int.testBit`, at `Batteries/Data/Int.lean` line 19: `negSucc m` gives `!(Nat.testBit m n)`, which is two's complement;
  - `Nat.ofBits`, at `Batteries/Data/Nat/Basic.lean` line 95, least significant first;
  - `Nat.clog`, at `Mathlib/Data/Nat/Log.lean` line 336, 0 unless 1 < b and 1 < n.

## Notions moved down

**Grids are panels (6.5), with the identities of the area form it uses.**

- Part II plans them: its filed §7 and §1.
- Part II has a triage but no design and is not in the merge order, so a citation of it is refused. With the signed form the section check reports a name no roadmap has; with no edge the dependency check cannot place it.
- The statement is therefore made here, with a sentence saying it belongs with Part II's disc theory and that Part II cites it.
- `plan.json` records this as the gap `grids-are-panels`, with supplier NoPatchRuleByDiagonalizationPartIV (this roadmap) and section "Layer 6: … (6.5)".
- Part V's triage assumes that Part II precedes Part IV ("It does anyway, through Part IV"). After this move it need not, and Part V's design should not rely on that sentence.

## Proposed Part IIs

None.

## Gaps

- `gap:grids-are-panels`: supplier NoPatchRuleByDiagonalizationPartIV, section "Layer 6: Grid realisations, grids as panels and the slab theorem (6.5)". It needs the grid G(n, m), with terminals (0, j) for j < b ≤ m + 1, to be connected, a disk along the up stubs of its first b top vertices, and a panel with b terminals, together with the identities of the area form its proof uses.
- At the package stage this is an own section: an `additions.json` record naming this roadmap as supplier, and no unit file.

## Sources you could not read

- None missing; no `needs-references.toml` is written.
- DSLRealize.lean was read from its GitHub page at commit 25d68c0, not from the raw file. Its declarations (WirePlan, trace_iff, realize_from, realize, Codec.Fast.realize, RealizationLoom, Codec.Fast.loom) were read in full there. The README cites files by declaration only, so no file line of it is relied on.

## Ownership against open pull requests

- Checked with `roadmaps grep` over main and all open roadmap pull requests (index of 2026-12-22T00:47Z), filtering the mega pull requests; no owner of the objects of this roadmap was found.
- `roadmaps overlaps NoPatchRuleByDiagonalizationPartIV` reports "no roadmap … on main or in an open roadmap pull request", as expected for a new roadmap, so it gives no overlap list.
- No declaration name of a readable roadmap is reused: the plan's proposed Lean names are in this roadmap's namespace, and the README has no backticked own names.

## Dependency check

Final README:

```
candidate: NoPatchRuleByDiagonalizationPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 264 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The suppliers are:

- NoPatchRuleByDiagonalization, merge order 526;
- ArithmeticTensorPricesPartII, 521;
- BooleanCircuitsAndBitArithmetic, 547, the last of them.

## Section check

Final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 65baa15); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 200acc069435 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Departure from the sign rule.** NoPatchRuleByDiagonalization (Part I) is a board package, with its design accepted and its package in review. It is in the merge order, but it is not on main and has no content pull request.

- With the signed form `NoPatchRuleByDiagonalization §1.4` on the *Needs:* lines and in the Dependencies paragraphs, the section check gave 18 `UNRESOLVED: … NoPatchRuleByDiagonalization §1.4: no roadmap has that name` lines in the first run.
- On those lines only, the citations are therefore in the bare form, with the name repeated before each id (`NoPatchRuleByDiagonalization 1.4; NoPatchRuleByDiagonalization 3.1`). Own ids come first in each clause.
- The section check then gave 0 findings. The dependency check went from 254 to 264 edges, which counts the Part I edges.
- Prose (Conventions, routes, contracts, Scope) keeps the `§` sign.
- The signs on the Needs lines can be restored once Part I reaches main or opens its content pull request.
- BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII keep the signed form; they resolve at their pull-request heads.

`roadmaps resolve` lists one lead, the prose citation `NoPatchRuleByDiagonalization §1.4` (Conventions), for the same reason: Part I is read from its board package. Its sections were checked at the package head.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph (parts, ownership, BCBA classical content) | Summary (ten parts), Scope and ownership | reworded; Part I citations follow the renumbered sections (§2 → 1.3, §3 → 1.4, §4(c) → 2.1, §5 → 3.1, §6(a) → 3.2, §7(e) → 3.4, §8 → 3.5, §10(b) → 4.1) |
| Statuses (T1; proved in the Lean development; Checks and comparisons written here) | Conventions "Reading the library"; each section's "Proved in OAI26lib at …" and "Route detail: in full" | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded: Part I ids renumbered as above; Part II §7 → 6.5 (moved down, see gap); BCBA lettering → its numbers (1(c) → 1.5, 2(a)–(b) → 1.3–1.4, 3(a) → 3.1, 3(c) → 3.3, 3(d) → 3.4, 4(b) → 4.2, 5(a) → 5.1, 5(c)–(e) → 5.3–5.5, 6(a) → 6.1, 7(a) → 7.1, 7(b) → 7.2–7.3) |
| Notation and conventions | Conventions; 1.1(a) (the circuit reading) | reworded; the circuit reading stated for finite E, which implies the filed "finite A" form |
| §1(a) | 1.1(b) | same; the case A ⊆ A′, E′ ⊆ E and "constants and bits of A cost 0" cited: NoPatchRuleByDiagonalization §1.4 |
| §1(b) | 1.2 | first two rules cited: BooleanCircuitsAndBitArithmetic §1.5 through 1.1; finite union and code bits same |
| §1(c) | 1.3 | same |
| §1(d) | 1.4 | same |
| §1(e) | 1.5 | pullback cited: BooleanCircuitsAndBitArithmetic §1.5 through 1.1; the rest same |
| §1(f) | 1.6 | same |
| §1(g) | 1.7 | same |
| §1(h) | 1.8 | same; the BCBA §7(a) comparison kept in prose (BooleanCircuitsAndBitArithmetic §7.1) |
| §1 Route, Check, Needs | 1.1–1.8 routes and Checks | reworded; BCBA §7(a) "(comparison)" in prose, not on Needs |
| §2(a) | 2.1 | same; the comparison with BCBA §§7.2–7.3 kept (true as filed, see "C4 is outdated") |
| §2(b) | 2.2 | same; "word set at #I" cited: NoPatchRuleByDiagonalization §1.4 |
| §2(c) | 2.3 | same |
| §2(d) | 2.4 | same |
| §2 Check | 2.1, 2.2 Checks | same |
| §3(a) | 3.1 | same |
| §3(b) | 3.2 | same; BCBA §§5(e), 6(a) are route comparisons in prose, BCBA §5(a) on Needs |
| §3(c) | 3.3 | same |
| §3(d) | 3.4 | same |
| §3(e) | 3.5 | same; BCBA §§5(c)–(e), 7(b) comparisons in prose |
| §3 Check | 3.2, 3.4 Checks | same |
| §4 preamble (load) | Layer 4 opening | same |
| §4(a) | 4.1 | monotonicity in k, w, A cited: NoPatchRuleByDiagonalization §1.4; the rest same |
| §4(b) | 4.2 | "0 at cost 0" cited: NoPatchRuleByDiagonalization §1.4; the rest same |
| §4(c) | 4.3 | same |
| §4(d) | 4.4 | same |
| §4(e) | 4.5 | same |
| §4(f) | 4.6 | same |
| §4 Check | 4.1, 4.2 Checks | same |
| §5(a) | 5.1 | same |
| §5(b) | 5.2 | same |
| §5(c) | 5.3 | same |
| §5 Check | 5.1 Check | same |
| §6(a) | 6.1 | same |
| §6(b) | 6.2 | same |
| §6(c) | 6.3 | same; "a panel by Part II §7" → 6.5 (Part II is not a possible supplier; moved down, recorded as the gap `grids-are-panels`) |
| §6(d) | 6.4 | same |
| §6 Check and the paragraph on looms and BCBA §3(d) | 6.2, 6.3, 6.4 Checks; 6.1 Comparison | same; BCBA §3(d) → BooleanCircuitsAndBitArithmetic §3.4 in prose |
| §7(a) | 7.1 | same |
| §7(b) | 7.2 | same; route through BooleanCircuitsAndBitArithmetic §3.5 as the filed Comparison describes, the filed direct route kept |
| §7(c) | 7.3 | same |
| §7(d) | 7.4 | same |
| §7 Check, Comparison | 7.2 Checks and Comparison, 7.3 | same; the unspecified three-step derivation fixed as s₀ = x₀⊕x₁, s₁ = ¬x₀, R = s₀∧s₁ |
| §7 Needs: "Addition to BCBA §3 (pairwise form)" | cited: BooleanCircuitsAndBitArithmetic §3.5 | cited: BooleanCircuitsAndBitArithmetic §3.5 — the addition is that section, taken by BooleanCircuitsAndBitArithmetic from this filing, with the statement, hypothesis n + s ≥ 1 and route as filed |
| §8(a) | 8.1(b) | same; the general tower form added beside it as 8.1(a) |
| §8(b) | 8.2, Remark | same (a remark, not a statement); grade arithmetic added beside it |
| §8 Check | 8.1 Checks | same |
| "Not in this entry" | Scope and ownership | same: graded arithmetic is NoPatchRuleByDiagonalization §4.1 (GA), budgets stated where used |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml | same work and key OAI26lib |

## Beyond the filed text

- The section numbering rule (Conventions).
- The circuit reading of 1.1(a), stated as a theorem; the filed text has it in its Notation.
- 6.5(a): the area identities used by the moved-down grid theorem.
- 8.1(a): the general tower form.
- 8.2: grade arithmetic.
- 5.3: the variant for maps easy into a presented set (`Codec.Fast.realize_easy`, in the filed Source line).
- Checks added beyond the filed ones (all computed): see the adversarial table rows marked "Check added".
- Consumers named from the triages of Parts V, IX and X; Part II as the consumer of 6.5.

## Doubts about the filed text

- The filed §7 Check's three-step example for Ξ = {0, 1}² does not name the derivation. One was chosen and computed (7.2, Checks); this is a plain gap in the filed wording, not a doubt about its truth.
- None of the filed statements was found false. Every filed cost agrees with the declaration at the cited locator.

## Suspicious text

None. No input contains an instruction addressed to the reader.
