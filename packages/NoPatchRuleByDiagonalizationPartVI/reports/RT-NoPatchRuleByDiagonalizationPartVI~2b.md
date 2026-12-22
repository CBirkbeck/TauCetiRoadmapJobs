<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42882#issuecomment-7959687212 -->
Red team round 2 pass b (claude) of 0f12b46

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (the module texts and docstrings of PatchCrossing, PatchSpec, PatchFinish, PatchStraighten, PatchUncross, PatchDecoder, PatchCut, PatchNetwork, PatchPolygon and PatchInitial beside 1.1, 5.3, the five layer openings, 2.3, 4.4 and two docstrings of the Lean file), none shared beyond formulas and the five words "along sides of the square"; largest share OAI26lib, 15 of 15 locators; contents compared with OAI26lib: the 15 sections follow the import order of its nine Patch modules, an order the Needs lines force (2.1 → 2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3; 1.1 and 4.2 → 4.4 → 5.1 → 5.2 → 5.3 → 5.4), and the five layers are those of the filed text.

**Research link:** 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026), whose module texts name the OpenAI write-up "Exponential approximate stabilizer rank and Pauli tests for product states" as the model of the patch rule; rests on the README and on OAI26lib, PatchCrossing, PatchSpec and PatchFinish.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the sole source (github.com/openai/math, a code repository, unrefereed; files opened at commit 25d68c0). Field: mathematics (combinatorics of planar tensor networks). No cited author matches the pull request's author. Lowest rung: finite sums and Mathlib's dissociated sets.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The one finding of round 1 (the id of the unit added to SymbolicMethodAndCombinatorialClasses) is repaired at this head, and no repair introduced an error. The full pass was run again: all 15 sections, the 48 Lean declarations, the two added units, every Locator line and every cross-roadmap citation were re-resolved at main, at the pins and at the current open heads (the head of PlanarPricesInPositiveCharacteristic has moved since the repair and was read again). No new finding; one small correction and one format note, neither blocking.

## The findings of round 1 at this head

**F01 of both round-1 passes (P2): the added unit carried the id 6.5, which SymbolicMethodAndCombinatorialClasses on main uses for another section. Repaired.** The unit now opens `### 6.6 A triangle on every pair that crosses no member of a non-crossing set` (`packages/NoPatchRuleByDiagonalizationPartVI/additions/noncrossing-split.md`, first line); `additions.json` records `"id": "6.6"`; the docstring of `additions/noncrossing-split.lean` begins "6.6 Splitting". The README cites "SymbolicMethodAndCombinatorialClasses §6.6" at the six places that cited §6.5: 3.2(a) ("This is SymbolicMethodAndCombinatorialClasses §6.6 (a triangle on every pair …)", line 262), the route of 3.2 (line 273), its Route detail (line 276), the Dependencies of Layer 3 (line 289), Scope and ownership (line 573) and the supplier contract (line 633). A search of the README, the Lean file and the two units finds no "§6.5" left. On main, Layer 6 of `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` ends with `### 6.5 Two-row tableaux and Dyck words` followed by `### Dependencies`, and that README names no 6.6 anywhere, so 6.6 is the next free id; the last unit is a `###` heading, and the new unit has that form. The other unit is unaffected: Layer 5 of `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md` ends at `### 5.5` (the next heading is Layer 6) and names no 5.6.

**Small corrections and format notes of round 1.**

- The Lean form of 5.4(d) is deleted (pass a C01, pass b C03): `Suggested.lean` has five theorems, the module docstring says "Its form for the two-error crossing rule … is the composition of README 1.1(a) and 5.4(b), and is not stated again", and the README keeps 5.4(d) as a target with the sentence "(d), which is `crossingRule_imp_patchRule` composed with `crossingRule_iff_twoErrorCrossingRule`, is not stated there" (line 519). 5.4(b), the filed headline, stays beside the general form, and its docstring says so ("It is the case of `crossingRule_imp_patchRule_darts` for legs that are stubs and `L, H > 2 M`"). Repaired, and consistent in the three places.
- The layer comments of `Suggested.lean` carry the README's five layer titles (pass a N01). Repaired.
- One rule for Needs lines (pass a N02): the Needs line of 2.2 now reads "2.1; NoPatchRuleByDiagonalization §§2.1 and 3.2; NoPatchRuleByDiagonalizationPartII §§1.2 and 1.3", and the Dependencies sentence of Layer 2 agrees with it. I reread the route of 2.2: it uses NoPatchRuleByDiagonalizationPartII §1.2(b), §1.3, §1.3(b), §1.3(c) and NoPatchRuleByDiagonalization §2.1(a) only; §§2.3 and 2.6 of Part II stay in the Comparison of 2.2, in Scope and in the supplier contract "for the Comparison of 2.2 only". Repaired, and no route step lost its citation.
- The docstring of `TwoErrorCrossingRule` names the declaration `CrossingRule` of ArithmeticTensorPricesPartII (pass b N01). I opened that roadmap's `Suggested.lean` at its open head: `CrossingRule` there is the rule of ArithmeticTensorPrices 5.1 on `crossingTensor`, with `C : ℕ`; with `C : ℤ` here the two say the same, since a negative `C` admits no term at a width `w ≥ 1`. The sentence is true.
- Pass b C01 (Needs lines of 3.1 and 3.2 cite the layer with the unit's title) and C02 (comparison-only citations on Needs lines) were declined with reasons. Both reasons hold: the units are not on main, so a Needs line cannot yet resolve their ids, while the ids stand with their titles in 3.1(a), 3.2(a), the routes, the Dependencies paragraph and the contracts; and what a Comparison or a Uses paragraph cites is a remark or a consumer note, which a Needs line does not hold. Settled; not raised again.

## C01 — The Uses paragraph of 5.4 says that the residue proof both uses and replaces 5.3

In the Uses paragraph of 5.4 (line 517) the library's proof of the residue counterpart "uses, of this part, … the bounds of pieces (5.3)" and, at the end of the same sentence, "replaces 5.1, 5.2(b)–(c) and 5.3 by exact expansions modulo m". A reader cannot tell which part of 5.3 survives modulo m. What is used is the definition at the head of 5.3 (a piece meeting the bounds); what is replaced is 5.3(a)–(c), as the filed text has it ("§13, first paragraph" against "13(a)–(c)", filed §14(c), board issue 40782). It would be enough to write "the bounds of pieces (5.3, the definition)" and "replaces 5.1, 5.2(b)–(c) and 5.3(a)–(c)".

## N01 — The Check "Equality is no rectangle" of 3.1 uses a message that exists only for w ≥ 1

The instance y = ((1, 0), (1, 0)) (line 254) needs w ≥ 1; at w = 0 the table [x_0 = x_1] is the constant 1 and is a rectangle. Adding "for w ≥ 1" would say so.

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness for an integer P ≥ 0, entrywise for tensors; third item of "Proved here": for real numbers g may be taken in ℤ |
| 1.1 | ArithmeticTensorPrices §5.1 | main | yes | integral tables bounded by 2^(Cw), \|e\| ≤ Cw, an integer C, at most 2^⌊w/D⌋ terms of load at most w; Check D = 1 with C = 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | open head | yes | (a) concatenation, (c) zero vectors |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | flows exposed on any list of darts, Disk, (a) boundary sums along distinct stubs |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | open head | yes | rules with integer weights, smallness, Z at distinct stubs, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | open head | yes | (a) stubs off the list, (b) boundary sums on a finite set |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open head | yes | renaming carries connectedness and Disk; joins (b) connected, (c) areas add |
| 2.3 | NoPatchRuleByDiagonalization §§2.1 and 3.2 | open head | yes | as for 2.2; §2.1(b) agrees with 2.3(a) at k = 4 |
| 2.3 | NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2 | open head | yes | 1.1(c), 1.2(a) |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i): d_j ∈ {0, 1} for j < m, d_m = ⌊z/2^m⌋ |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head (moved since round 1) | yes | thinness at depth d: 2^d representatives, every g and every e, width 3d + 2w |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set) | the package's unit 5.6; id free on main | yes | 2^#Δ ≤ #F, and its additive case |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …) | the package's unit 6.6; id free on main | yes | the splitting, as 3.2(a) uses it |
| unit 6.6 | SymbolicMethodAndCombinatorialClasses 6.1 | main | yes | `Polygon.Crosses` is the same two patterns; a triangulation is a maximal set of pairwise noncrossing diagonals, which the corollary uses |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (b) energy ≤ 32·N⁴·w; (c) with 0 < s ≤ N, N²k ≤ w, (2C + 100)w + 2 ≤ 2^(35w) |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (a): 4K sites, constant K; its Check of the empty patch |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (e): constant C + 4B + 4, energy plus k; Check N = 5 with 12, 8, 10 |
| 5.1 | ArithmeticTensorPrices §3.1 | main | yes | symmetry, monotonicity, sums of two pairs lose one unit (P ≥ 1) |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | open head | yes | pieces |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | −Lw ≤ e ≤ (H + M)w, widths 1000(K + 1)w and 1000w in the window |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | open head | yes | the same bounds in its patch rule |
| 5.4 | NoPatchRuleByDiagonalization §§1.1 and 3.2 | open head | yes | dyadic expansion in ℝ; PR_φ with M > 0, L, H > 2M, s > 0, 2^(2w) pieces |
| 5.4 | ArithmeticTensorPrices §5.1 | main | yes | |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | open head | yes | input (b) in the words the README quotes; route step 1 by real parts |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (f) masks and its Check with (5, 1) |

Comparison-only citations, opened as well: ArithmeticTensorPricesPartII §§8.2–9.3 exist; NoPatchRuleByDiagonalization §5.2 says that the route of input (b) "is planned for Part VI of this roadmap"; PlanarPricesInPositiveCharacteristic §3.2 (an exact resolution gives the patch rule, from its 2.3(a)–(f)) and §3.3; AlmostPeriodicityAndBohrSets §5.3 (step 2 of its proof cites `exists_subset_mulSpan_card_le_of_forall_mulDissociated`); NoPatchRuleByDiagonalizationPartII §§2.3(c) and 2.6(c). The roadmaps the Summary and the consumers name exist: TateShafarevichFiniteness on main, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and ArithmeticTensorProductFormula as open pull requests, DivisorClassesOnSurfacesOverFiniteFields and NoPatchRuleByDiagonalizationPartX as packages on the board, which the README calls planned.

Output of the dependency check: `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Output of the section check: citations of roadmaps not on main were read against the heads of the open pull requests that add them (NoPatchRuleByDiagonalizationPartII at 43e69c7, NoPatchRuleByDiagonalization at 665c444, BooleanCircuitsAndBitArithmetic at 9cb6560, PlanarPricesInPositiveCharacteristic at 031ad26, ArithmeticTensorPricesPartII at 571f6d5); `sections: 0 finding(s) against cc51145445f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## The adversarial pass

README targets and the two units.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions (splice, area, closeness) | s = 2, l = (0); unit square; 2^m + 2^(−m); 1.5·2^(−m) at m = 0 and m ≥ 1 | (a, d); 1 + 0 − 1 + 1 + 0 + 1 = 2; g = 1; at m = 0 it is 0-close (g = 1 or 2), at m ≥ 1 the distance to 2^m·ℤ is 1.5·2^(−m) > 2^(−m) | hold, and the witness rightly says m ≥ 1 | none |
| 1.1 CR, API | A = 0; C < 0 at w ≥ 1; C = 0 | z = indicator, error 0 ≤ 1; \|e\| ≤ Cw < 0 has no solution, so r = 0, and then the condition \|[·] − 2^(Aw)z\| ≤ 2^(−Aw) is the same for C < 0 and C = 0; e = 0 and entries in {−1, 0, 1} | hold | none |
| 1.1(a) CR ⇔ rule of ArithmeticTensorPrices §5.1 | real parts; C ∈ ℤ against C ∈ ℕ; the supplier's text read again | x − y = 2^P·Re g + Re e with \|Re e\| ≤ \|e\|; an integer is a Gaussian integer; the supplier has integral tables, an integer C, entrywise closeness and ⌊w/D⌋, as the README says | holds both ways | none |
| 1.1 Checks | all 16 bit quadruples (script); the two terms; cuts 12\|34 and 14\|23 | identity true at 16 of 16; Σ_i [x₁ = i]ε(i, x₂) = ε(x₁, x₂) and Σ_(a,b) [x₂ = a][x₃ = a][x₁ = b][x₄ = b]; ranks ≤ 4^v and ≤ 4^u against 4^w | hold | none |
| 2.1 substitution | the two Checks by hand; 5,000 random triples of lists with entries in [−5, 5] (script) | 3 + (−1) = 2; −1 against 0 when y + Σc = (1, 1); 0 failures of 5,000 | holds | none |
| 2.2(a)(i), Check "order of the legs" | the flow of the Check | vertex areas −1 at A and +1 at B, total 0; area 0 along (A0, B1, B2, A2) and 2 along (A0, A2, B1, B2) | holds | none |
| 2.2(a)(ii), (b), (c) | Λ(1) = Λ(2) with B a one-state box; l, t, r empty | each summand equals the left side, so the right side is twice it; both sides of the disk identity 0 | hold | none |
| 2.3 leaf, fork, finish | d = 0, w = 1; fork of two leaves; the two grafts of the fork written out | 4 = 4 states; 3 vertices and 3 + 1 = 2·2; C good along (port 0, port 1, port 2), then (port 0, port 1) ++ t_R, then (port 0) ++ t_L ++ t_R; evaluation Σ_i (Σ_j g(i, j, k)R(x, j))L(x, i); 1 + (2\|l\| − 1) + (2\|r\| − 1) vertices | hold | none |
| 2.4(a)–(e) | the fork chain written out; \|x\| ≤ 2^n for n < 8 (script); s = 0; s = 3 | splice_r(b_j, splice_l(a_i, z)) = splice_(l++r)(splice_l(a_i, b_j), z); digits ⌊x/2^n⌋ and the bits of x − 2^n⌊x/2^n⌋ reproduce x at all 518 values; no decoder as #V + 1 ≤ 0 fails; (x₀, z₁, x₂) | hold | none |
| 3.1(a)–(c) | ℤ/4, ℤ/8 (script); margin for b, d < 40 (script); T = ∅; the rectangle identity at (splice_l(y, z), p_t); 79 random small families with b ≤ 1, d ≤ 2 (script) | {1, 2} dissociated, {1, 3} not; largest dissociated subsets of ℤ/8 have 3 elements; margin true at 1,600 pairs; trivial group, S′ = ∅; π(splice(y, p))π(splice(p, z)) = π(splice(y, z))π(p); a spanning family of at most 2^d rows found in 79 of 79 | hold | none |
| 3.2(a), (b), Comparison | χ = {(0, 3)}, (0, 5); (0, N) with chords ending below N; all pairs below 10 (script); m ≥ s | m = 3 splits, m = 1 leaves (1, 5) crossing (0, 3); neither pattern can occur; crossing ⇔ [a, b), [i, j) neither nested nor disjoint, 0 exceptions; [m, b) holds no position | hold | none |
| 4.1(a)–(e) | the axiom on an atom, both cases i ∈ S and i ∉ S; [P]·g with P at exactly one of the two mixes; 1,500 random webs with N ≤ 8 and k ≤ 4 (script); k = 0; b ≥ N | mix(mix(x, y), mix(y, x)) = x in both; both sides 0; (d) at 56,064 compatible pairs and (e) on 1,500 webs, 0 failures; no edge has d_e < 0; then src = a | hold | none |
| 4.2(a), (b) | N = 4, k = ⌊w/17⌋; a ≥ b; w = 1 | 64w + 16⌊w/17⌋ ≤ 65w; (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w); no cutting edge; 2C + 102 ≤ 2^35 | hold | none |
| 4.3 | one vertex, legs (v, 0), (v, 1); the count of link ends at a site; K = 0 | 8w + 4w + 2w = 14w and 2w; at most 8 ends of matching links and 5 of leg links, 16w + 10w ≤ 32w; one state of weight 1 | holds | none |
| 4.4(a)–(c) | all 3,003 quads with N ≤ 14 and every u + v ≤ k ≤ 5 (script); N = 4, N = 5; the length potential at 0 < 1 < 3 < 5; the four strands of a child | both closed forms and the inequality, 0 failures; 8, 6, 6 and 12, 8, 10; 7 − 3 = 4 and 7 − 7 = 0; sources at a, a, b, c and targets at b, d, c, d, colours ((i, b′), (i, a′), (j, a′), (j, b′)) giving the contraction of 1.1 | hold | none |
| 5.1(a)–(d) | x = 1/4, z = 2; 12; k < 0; the composition through the sum rule; (d) with κ above −Cw and below Cw | 1/2 is 1-close and not 2-close to 0; 12 = 2²·3; z = 0 and the empty set; (x + y) − (y + z) = x − z; loss Cw + Cw, then n + 1 ≤ prec − 2Cw | hold | none |
| 5.2(a)–(c) | w = 2, 3; D > w; the three inequalities of the step; K = 1 | 6 > 4 and 8 ≤ 8; right side 0; 2⌊w/(2D)⌋ ≤ ⌊w/D⌋, (2C + A + 1)w ≤ Rk for w ≥ J, Bk + d₁ + Aw + 1 ≤ (B + A + 2)w; h = 278,529 and 139,264 below it | hold | none |
| 5.3(a)–(c) | the Check; 15,994 random instances with b ≤ 4, w ≤ 2, l, h ≤ 3, m = b + w + 2 (script); both edges | 5 = 2^(−1)·2 + 2^1·2; y and z integers with \|y\|, \|z\| ≤ 2^m in 15,994 of 15,994; exponents in [−Lw, (−L + M)w] and [Hw, (H + M)w]; 6ws + 2w ≤ 24Kw + 2w | hold | none |
| 5.4(a)–(d) | K = 0; K = 1 (script); s = 0; an entry that does not fit; both legs of an edge as legs | vacuous; 2Mw + 2 ≤ 2^w from w = 19 on (456,116 ≤ 524,288; 432,110 > 262,144); −1 = Σ 2^(e_j) impossible; both sides 0 after masking; no matching is asked between two legs, and both values are prescribed | hold | none |
| unit 5.6 | Δ = ∅; ℤ/4; ℤ/8 | 1 ≤ #F; 4 = 4; three elements at most, {1, 2, 4} with the sums 0, …, 7 | holds | none |
| unit 6.6 | D = {(0, 3)}, (0, 5); the pentagon and the hexagon with (0, 2), (2, 4), (0, 4); (a, a + 1) | m = 3; the side (0, 4) in 0 < 3 < 4; (0, 4) splits at 2, the side (0, 5) at 4, (0, 2) at 1; no integer inside | holds | id only, as repaired |

Lean declarations (48), each read with its context: `open Classical Filter`; one `variable {N w s : ℕ}` inside `namespace Polygon`, under which every declaration takes `P : Polygon N w s`; `[Fintype V]` written in every signature that sums over `V`. The elaborated types recorded for this head were set beside the README one by one; none has lost a binder.

| declarations | README | compared, with the values | result |
|---|---|---|---|
| `Label`, `Term` (fields `u`, `v`, `load_le`, `t₁`–`t₄`, `exponent`), `Term.contract`, `Term.HasHeight` | 1.1 | indices (x₁, i, b), (x₂, i, a), (x₃, j, a), (x₄, j, b); \|e\| ≤ Cw and entries ≤ 2^(Cw) | agree |
| `CrossingRule` | 1.1 | ∀ A D, 1 ≤ D, ∃ C : ℕ, eventually, r ≤ 2^(w / D), z chosen after the labels, error 2^(−Aw); A = 0: true with r = 0 | agrees |
| `IsPClose`, `Word`, `SquareTerm`, `SquareTerm.contract`, `TwoErrorCrossingRule` | ArithmeticTensorPrices §§3.1, 5.1 | C : ℤ as the supplier's text; for C < 0 and w ≥ 1 the clause \|e i\| ≤ C·w forces r = 0 | agree with the supplier |
| `crossingRule_iff_twoErrorCrossingRule` | 1.1(a) | →: z as a Gaussian integer, C cast; ←: real parts, and C < 0 replaced by 0 with r = 0 | true as typed |
| `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule` (with its instance), `LocalRule.Small`, `PortMap.partitionFunction`, `Piece` (10 fields), `Piece.value` | NoPatchRuleByDiagonalization §§2.1, 3.2 | flows: vertex sums and u(partner d) = −u(d) off the list; Z: matching at every dart outside the range of the legs; a piece with `card = 0` is connected and has value 1 | agree |
| `BoundaryValue`, `BoundaryValue.toSignals`, `IsThin` | Conventions, 2.4(e) | 2^d representatives, every g with \|g i\| ≤ 1, every exponent, width 3d + 2w: the thinness of PlanarPricesInPositiveCharacteristic §2.3 at its current head | agree |
| `Noncrossing` | 3.2 | one pattern a < i < b < j | agrees |
| `Mixing`, `Mixing.IsLocal`, `Mixing.IsSeparable`, `Mixing.joint`, `Edge`, `Edge.src`, `Edge.tgt` | 4.1, 4.2 | `joint` places position i at site i; its `mix_mix` is proved, by cases on i ∈ S | agree |
| `Polygon` (10 fields, with its instance), `Polygon.Holds`, `Polygon.eval`, `Polygon.load`, `Polygon.Small`, `Polygon.Fat` | 4.1, 4.2 | a loop counts twice in `load`; 2^(Cw), 2^(Cw), 32w | agree |
| `Polygon.isThin_eval` | 4.2(b) with 2.4(e) | w = 0: `hC` reads 2 ≤ 1, vacuous; hypotheses N²k ≤ w, 0 < s ≤ N, (2C + 100)w + 2 ≤ 2^(35w) as in the library's statement | true as typed |
| `IsClose`, `Polygon.HasApprox`, `Polygon.straighten` | Conventions, 5.1, 5.2(c) | threshold in w depends on N, C, A only; 2^d pieces of width 1000w | agree |
| `Piece.MeetsBounds`, `ExpandsByPieces` | 5.3, 5.4 | window (−L + M)w < e < Hw; both counts asked | agree |
| `crossingRule_imp_patchRule`, `crossingRule_imp_patchRule_darts` | 5.4(b), (c) | K = 0: no `leg : Fin s → V × Fin 4` with 0 < s, vacuous; threshold depends on K, L, H only | true as typed |

## Verified sound

- Read: 48 of 48 declarations; 15 sections with every lettered statement, API bullet, Comparison and route; the Summary's 3 headlines; the 2 added units and the one added declaration. No `lemma`, no `set_option`, no sorry'd data, no placeholder, no pull-request number or process narrative in the README or the docstrings; every section has a locator and a Needs line.
- Headlines: the three of the Summary (5.4(b) with its general form (c), 5.2(c), 4.2(b) in the form of 2.4(e)) and the comparison 1.1(a) are stated in `Suggested.lean`; none is forced through a stand-in, and every definition kept is used by one of them.
- Checks: all 44 of the README hold, 10 of them recomputed by a script (the one-bit identity, the substitution, the digits, the margin, ℤ/4, the interval comparison, the cut and energy bounds on fresh random webs, the quads, the clipping, the threshold 19) and the others by hand; 7 of the 8 Checks of the two units were recomputed.
- Locators: all 15 Locator lines; 178 of 178 declaration names are in the named files of OAI26lib at commit 25d68c0. Statements set beside the library's: the crossing rule (PatchCrossing, `CrossingRule`); pieces, bounds and the rule (PatchSpec, `Piece`, `Piece.Bounds`, `CanExpand`, `PatchRule`); `Small.interval_span` and `Small.thin` (PatchPolygon); `dissociated_size`, `signed_family`, `spanned_of_decomp`, `Allowed.split`, `thin_noncrossing` (PatchCut); `Thin.expand`, `thin_wide`, `exists_digits`, `finish` (PatchDecoder); `child` (PatchUncross); `Approx`, `Approx.combine`, `Spot.approx`, `depth_lemma`, `straighten` (PatchStraighten); `initial`, `leg_bound` (PatchInitial); and the assembly (PatchFinish, `CrossingImpliesPatch.assemblyStep`), which sets M = 12000K + 3, discards the hypotheses 2M < L, 2M < H and the stub hypothesis, and bounds the count by 2^w + 2^w, as 5.4(b) says.
- Pinned declarations opened: `MulDissociated`, `Finset.mulSpan` and `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, all tagged for their additive forms, in `Mathlib/Combinatorics/Additive/Dissociation.lean` (a finite commutative group with decidable equality; the file has no bound on the size of a dissociated set, and Tau Ceti has none either, so unit 5.6 duplicates nothing); `TauCeti.NestedOrDisjoint` in `TauCeti/Order/NestedOrDisjoint.lean`, defined as a ≤ b ∨ b ≤ a ∨ Disjoint a b. Tau Ceti has no crossing rule, port map, patch rule or local rule at the pin.
- The two units: each stands at the end of its layer under the next free id, in the form of the layer's last unit, with a Needs line in the supplier's style, no record line, no gap and no hidden text. AlmostPeriodicityAndBohrSets states only its headline theorems in Lean, so unit 5.6 needs no declaration; the declaration of unit 6.6 carries its fully qualified name and goes after the supplier's last `end`. Nothing else outside the folder is changed by the pull request.
- Ownership: no roadmap on main, on the board or among the open pull requests read states networks, decoders, mixing spaces or the crossing rule on labels; PlanarPricesInPositiveCharacteristic §2.3 states polygons, thinness and (a)–(f) with an outline and is cited for them, this roadmap writing their routes in a wider form. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.
- Filed text: 14 sections compared; departures: none

## Not verifiable

- That `Suggested.lean` and `additions/noncrossing-split.lean` elaborate: no Lean is run in this pass. The elaborated types recorded for this head were read; the additive name `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated` is the one the additive tag gives the lemma opened at the pin, not a name I saw printed.
- The counts 37,427 and 2,000 of the Check of 4.1 and 25,216 and 164,992 of the unit 6.6: the first sample is not given, and I did not rerun the second. Both statements were checked by proof, and the first on a fresh sample.
- The files DiskBasic, PatchLocal, Flavor, Final and TensorHeight were opened for the names of their declarations only.

## Source issues

- none

Source independence: 11 passages compared with 1 source (the module texts and docstrings of PatchCrossing, PatchSpec, PatchFinish, PatchStraighten, PatchUncross, PatchDecoder, PatchCut, PatchNetwork, PatchPolygon and PatchInitial beside 1.1, 5.3, the five layer openings, 2.3, 4.4 and two docstrings of the Lean file), none shared beyond formulas and the five words "along sides of the square"; largest share OAI26lib, 15 of 15 locators; contents compared with OAI26lib: the 15 sections follow the import order of its nine Patch modules, an order the Needs lines force (2.1 → 2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3; 1.1 and 4.2 → 4.4 → 5.1 → 5.2 → 5.3 → 5.4), and the five layers are those of the filed text.

Research link: 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026), whose module texts name the OpenAI write-up "Exponential approximate stabilizer rank and Pauli tests for product states" as the model of the patch rule; rests on the README and on OAI26lib, PatchCrossing, PatchSpec and PatchFinish.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the sole source (github.com/openai/math, a code repository, unrefereed; files opened at commit 25d68c0). Field: mathematics (combinatorics of planar tensor networks). No cited author matches the pull request's author. Lowest rung: finite sums and Mathlib's dissociated sets.

## For the human reviewers

- Licence: `Label`, `Term` (fields `u`, `v`, `t₁`–`t₄`), `Term.contract`, `CrossingRule`, `Piece`, `Piece.MeetsBounds` and `Polygon.straighten` of `Suggested.lean` agree in name and statement with openai/math, files PatchCrossing, PatchSpec and PatchStraighten (Apache-2.0, copyright line not filled in).
- Licence: `sources.toml` records the library's file on raw.githubusercontent.com under the licence class "author-page"; the host is the publisher's own repository.
- Arrangement: the 15 sections follow the import order of the nine Patch modules of OAI26lib; the Needs lines force that order, and the filed text fixed the five layers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0f12b46b3b6543f7dd6a60e724baf5663e937c63", "job": "RT-NoPatchRuleByDiagonalizationPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
