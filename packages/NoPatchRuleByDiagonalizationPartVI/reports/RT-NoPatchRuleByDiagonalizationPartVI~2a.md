<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42882#issuecomment-7959479854 -->
Red team round 2 pass a (claude) of 0f12b46

Verdict: accepted

**Source independence:** the README, `Suggested.lean` and the two units compared with 16 files of 1 source (all 1,662 words of the files' comments by six-word runs, none shared; 9 statements set beside their declarations by hand, none following the source's wording, which is Lean code with few comments); largest share OAI26lib, 15 of 15 Locator lines (178 declaration names); contents compared with OAI26lib: the 15 sections fall two to a module on 9 modules in their import order, an order the Needs lines force except for the places of 1.1, of 3.1 against 3.2 and of 4.3 against 4.4; the five layers are the filed text's own and do not correspond one to one to modules.

**Research link:** the headline 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library of 2026 (OAI26lib, PatchFinish.lean and Final.lean), whose docstrings name the OpenAI write-up "Exponential approximate stabilizer rank and Pauli tests for product states"; rests on the README and on those files.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the sole source (openai/math, folder Transcendence/Tensor/Diagonal, unrefereed, read at commit 25d68c0). Field: mathematics (combinatorics of planar tensor networks). No cited author matches the pull request's author. Lowest rung: finite sums and Mathlib's dissociated sets.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. The one finding of round 1 (the id of the unit added to SymbolicMethodAndCombinatorialClasses) is repaired, and the repair introduced no error. The full pass, run again on all 15 sections, the 48 Lean declarations and the two added units, found no finding; two format notes, neither blocking.

Source independence: the README, `Suggested.lean` and the two units compared with 16 files of 1 source (all 1,662 words of the files' comments by six-word runs, none shared; 9 statements set beside their declarations by hand, none following the source's wording, which is Lean code with few comments); largest share OAI26lib, 15 of 15 Locator lines (178 declaration names); contents compared with OAI26lib: the 15 sections fall two to a module on 9 modules in their import order, an order the Needs lines force except for the places of 1.1, of 3.1 against 3.2 and of 4.3 against 4.4; the five layers are the filed text's own and do not correspond one to one to modules.

Research link: the headline 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library of 2026 (OAI26lib, PatchFinish.lean and Final.lean), whose docstrings name the OpenAI write-up "Exponential approximate stabilizer rank and Pauli tests for product states"; rests on the README and on those files.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the sole source (openai/math, folder Transcendence/Tensor/Diagonal, unrefereed, read at commit 25d68c0). Field: mathematics (combinatorics of planar tensor networks). No cited author matches the pull request's author. Lowest rung: finite sums and Mathlib's dissociated sets.

## The findings of round 1 at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P2): the added unit carried the id 6.5, which SymbolicMethodAndCombinatorialClasses on main gives to "Two-row tableaux and Dyck words" | repaired | `additions/noncrossing-split.md` opens "### 6.6 A triangle on every pair that crosses no member of a non-crossing set"; `additions.json` has `"id": "6.6"`; the docstring of `additions/noncrossing-split.lean` opens "6.6 Splitting"; the README cites "SymbolicMethodAndCombinatorialClasses §6.6" in 3.2(a), the route and Route detail of 3.2, the Dependencies of Layer 3, Scope and ownership, and the supplier contract, and no "§6.5" is left in the README, the Lean file, the units or the manifest. On main, Layer 6 of that roadmap ends with "### 6.5 Two-row tableaux and Dyck words" and its README has no "6.6", so 6.6 is the next free id; the last unit is a `###` heading, as the new one is. |
| pass a C01 and pass b C03: `twoErrorCrossingRule_imp_patchRule` is the composition of two declarations | repaired | the declaration is gone from `Suggested.lean` (five theorems remain); the README's Formal statements bullet and the "Lean:" sentence of 5.4 say that (d) "is `crossingRule_imp_patchRule` composed with `crossingRule_iff_twoErrorCrossingRule`, is not stated there"; 5.4(d) stays a target. `crossingRule_imp_patchRule` stays as the filed headline, its docstring now saying it is the case of the general form. |
| pass a N01: layer comments of the Lean file with other titles | repaired | the comments read "Layer 2: Networks, decoders and decodable tables", "Layer 3: Signed representatives and interval trees", "Layer 4: Webs, polygons and uncrossing", the README's titles. |
| pass a N02: one convention for what a Comparison cites | repaired | the Needs line of 2.2 reads "2.1; NoPatchRuleByDiagonalization §§2.1 and 3.2; NoPatchRuleByDiagonalizationPartII §§1.2 and 1.3"; §§2.3 and 2.6 stand in the Comparison of 2.2, in Scope and in the contract "for the Comparison of 2.2 only". The route of 2.2 uses none of §§2.3, 2.6 (read step by step, below). |
| pass b C01: the Needs lines of 3.1 and 3.2 cite a layer with a title | settled, not applied | the repair's reason is that a Needs line citing the id of a unit that is not on main yet is refused as unresolved by the section check; I did not repeat that test, and the section check on this head accepts the layer-and-title form (output below). The ids stand, with the titles, in 3.1(a), 3.2(a), the routes, the Dependencies and the contracts, so a reader loses nothing. |
| pass b C02: Needs lines without the sections that only a Comparison or Uses paragraph cites | settled, not applied | the reason holds: ArithmeticTensorPricesPartII §8.1 in 1.1, AlmostPeriodicityAndBohrSets §5.3 in 3.1, `TauCeti.NestedOrDisjoint` in 3.2 and NoPatchRuleByDiagonalization §5.2 and PlanarPricesInPositiveCharacteristic §3.2 in 5.4 are used by no statement and no route step of those sections (each route read against its Needs line, table below); two of them are consumers of 5.4. |
| pass b N01: `CrossingRule` names two rules in two Lean files | repaired | the docstring of `TwoErrorCrossingRule` says that ArithmeticTensorPricesPartII states the same rule on coordinate tensors under the name CrossingRule of its own namespace. Checked at that roadmap's open head: its `Suggested.lean` has `def CrossingRule` on `crossingTensor`, with `C : ℕ`, `m ≤ 2 ^ (w / D)`, `u k + v k ≤ w` and `IsPClose (A * w)`; the sentence is true. |

No repair introduced an error: the Lean file's five theorems and 43 other declarations agree with the README as before (table below), and the dependency and section checks are clean.

## N01 — The new unit of SymbolicMethodAndCombinatorialClasses cites its own roadmap's section as "6.1." where the layer's last unit writes the sign

`additions/noncrossing-split.md` has "*Needs:* 6.1."; the unit it follows in that layer, 6.5, writes "*Needs:* §§6.3–6.4; …". "*Needs:* §6.1." would read as the supplier writes it.

## N02 — The plan kept in the package's `design/plan.json` still names the added unit §6.5 in its list of suppliers

Its `suppliers` entry reads "§6.5 (addition at the end of Layer 6)" and "§6.5, the section this roadmap adds", while its `gaps` entry, `additions.json`, the unit and the README say 6.6. The README is right; the plan's entry is out of date.

## Verified sound

Counts: 48 declarations read (5 theorems, 43 definitions, structures and abbreviations), 15 README sections and the 3 headlines of the Summary read, 2 added units read (one with a Lean signature), 15 Locator lines with 178 declaration names checked in the 16 cached files of OAI26lib at commit 25d68c0 (none missing), 43 of the 44 Checks of the README and 8 of the two units recomputed, 24 cross-roadmap citations on Needs lines checked at main or at the open heads, 9 pinned Mathlib and Tau Ceti names opened.

Dependency check:

    depcheck: 80 roadmaps, 298 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against cc51145445f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

PlanarPricesInPositiveCharacteristic has moved to a new head since round 1; its §2.3 was read again at that head (below).

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions: splice, area, closeness, words | s = 2, l = (0); the unit square; 2^m + 2^(−m) and 1.5·2^(−m) at m = 0 and m ≥ 1; the 2-label 2 | (a, d); 1 + 0 − 1 + 1 + 0 + 1 = 2; g = 1 with e = 2^(−m); at m = 0, 1.5 − 1 = 0.5 ≤ 1 is close, for m ≥ 1 the distance to 2^m·ℤ is at least 2^m − 1.5·2^(−m) > 2^(−m); digits (0, 1) | hold; "for m ≥ 1" is needed and is stated | none |
| 1.1 CR and its API | A = 0 with no term; C < 0 at w ≥ 1; height 0 | \|ind − z\| = 0 ≤ 1 with z the indicator; \|e\| ≤ Cw < 0 impossible; \|e\| ≤ 0 and entries ≤ 1 | hold | none |
| 1.1(a), and `crossingRule_iff_twoErrorCrossingRule` as typed | real parts of ind − Σ = 2^P·g + e; C ∈ ℤ against C ∈ ℕ; C < 0 with A ≥ 1 and with A = 0 | \|Re e\| ≤ \|e\|, Re g ∈ ℤ; for C < 0 and w ≥ 1 no term exists, and with r = 0, 1 = 2^(Aw)·g + e has no solution at Aw ≥ 1, so such a C serves only at A = 0, where C = 0 and r = 0 serve on the other side; `(2:ℝ) ^ (C * w)` for C ≥ 0 is the natural power of `Term.HasHeight` | holds in both directions | none |
| 1.1 Checks | all 16 bit quadruples (script); the tables of the two terms; the cuts 12\|34 and 14\|23 | identity true at 16 of 16; Σ_i [x₁ = i]ε(i, x₂) = ε(x₁, x₂), and Σ_(a,b) [x₁ = b][x₂ = a][x₃ = a][x₄ = b] = [x₁ = x₄][x₂ = x₃]; ranks 4^v, 4^u against 4^w twice | hold | none |
| 2.1 substitution | a = ((1,0)), x = (1,1), b = ((0,1)), y = (−1,−1), c = ((0,1),(1,0)); a = b = (), c = ((1,0)), y = (0,1) | 1 + 1 + 1 = 3; −1 + 1 − 1 = −1; 1 + 0 + 1 − 1 + 0 + 1 = 2 = 3 − 1; −1 against 0 with y + Σc = (1,1) | holds; closing condition needed | none |
| 2.2(a)(i), (ii), (b), (c) | the flow of the Check on two one-vertex networks; l, r, t empty; Λ(1) = Λ(2); p ∉ l ++ t ++ r | A: −1 + 1 − 1 = −1, B: 1 − 1 + 1 = 1, total 0; along (A0, B1, B2, A2): 0 − 1 + 1 + 1 − 1 + 0 = 0; along (A0, A2, B1, B2): 2; right side doubled; u(p) = −u(q) since p and q are partners off the list | hold | none |
| 2.3 boxes, leaf, fork, finish | k = 2 leaf with f(a, i) = (diag i, a); fork grafted at port 2 then port 1; finish with l, r empty; d = 0, w = 1 | f injective, 2^(2w+d) ≤ 2^(3d+2w) states; good along (port 0) ++ t_l ++ t_r, value Σ_(i,j) g(i,j,k)·L(x,i)·R(x,j), 1 + #V_l + #V_r + 1 ≤ 2\|l\| + 2\|r\|; good along t, 1 + #V ≤ 2s ≤ 3s; 4 = 4 states | hold | none |
| 2.4(a)–(e) | x = −2^n and n = 0 in (b); empty index set in (d); s = 0; s = 3 with l = (0), r = (2) | digits (0, …, 0, −1) with ⌊x/2^n⌋ = −1, and g₀ = x; τ = 0 on the cut and Msg_w^s is nonempty, so a representative exists; #V + 1 ≤ 0 impossible; (x₀, z₁, x₂) on both sides | hold | none |
| 3.1(a)–(c) | b, d < 40 (script); ℤ/4 with {1, 2} and {1, 3}; π_t = 0; the equality table at x = ((0,0),(0,0)), y = ((1,0),(1,0)) | 2^b(1 + 2^d) < 2^(b+d+2) at all 1,600 pairs; sums 0, 1, 2, 3 and 1 + 3 = 0; both sides 0; splice gives ((0,0),(1,0)), value 0 against 1·1 | hold | none |
| 3.2(a), (b), Comparison | χ = {(0, 3)}, (a, b) = (0, 5); the pair (0, N); a ≥ b; all a < b, i < j below 10 (script) | m = 3 gives (0,3), (3,5), no crossing; m = 1 gives (1,5) with 0 < 1 < 3 < 5; no chord has 0 < i < N < j as j < N; empty interval; crossing ⇔ [a,b), [i,j) neither nested nor disjoint at 2,025 of 2,025 | hold | none |
| 4.1 axiom and (a)–(e) | constant mix on two points; the pairing (y, y′) ↦ (mix(y, y′), mix(y′, y)); a cutting edge with src ∈ S and with tgt ∈ S; an edge cutting [a, b) with d_e ≥ k; loop at 0, strands (0,2), (0,3) at N = 4 | mix(c, c) = c ≠ x; applied twice it returns (y, y′) by the axiom; α(mix) = α(x) = α(y) = β(y) = β(mix), and symmetrically; a ≤ src < b ≤ tgt forces src = a or tgt = b, and src < a ≤ tgt < b forces tgt = a; load 2 and potential 0, potentials 4 and 3 | hold | none |
| 4.2(a), (b), and `Polygon.isThin_eval` as typed | w = 0; k = 0 with N ≥ 4; a ≥ b; the tag count | 2 ≤ 2^0 false, vacuous; Fat₀ holds on every edge, so the hypothesis fails and the statement is vacuous; trivial spanning; 32w + 32w + N²k ≤ 65w and (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w) | hold | none |
| 4.3 initial polygon | one vertex, legs (v, 0), (v, 1); a site with four darts, four partners' darts, four legs and a position; K = 0 | 8w + 4w + 2w = 14w at site 0 and 2w at site 1; 8 ends of matching links and 5 of leg links, at most 16w + 10w ≤ 32w; 0 sites, value 1 | holds | none |
| 4.4(a)–(c) | all 3,003 quads with N ≤ 14 and k ≤ 5 (script); N = 4, 5 at 0 < 1 < 2 < 3; length potential at 0 < 1 < 3 < 5; the colours ((i, b′), (i, a′), (j, a′), (j, b′)) | both closed forms true and positive, the inequality true, 0 failures; 8, 6, 6 and 12, 8, 10; 7 − 3 = 4 and 7 − 7 = 0; the four strands leave exactly the index pattern of the contraction | hold | none |
| 5.1(a)–(d) | x = 1/4, z = 2, m = 2; k < 0; the sum rule at (x, y), (y, z); the constants of (c) and (d) | zx = 1/2 is 1-close and not 2-close to 0 (\|1/2 − 4g\| > 1/4 for all g); z = 0 and the empty set; (x + y) − (y + z) = x − z; c + d₁ + n + 1 ≤ m after (iii) at k = c and (iv) at k = d₁, and prec − 2Cw ≥ n + 1 | hold | none |
| 5.2(a)–(c) | w = 2, 3; D > w; the step with prec = Rk, m = (B + A + 2)w; K = 1 | 6 > 4, 8 ≤ 8; 2 ≤ 0 false; 2⌊w/2D⌋ ≤ ⌊w/D⌋, (2C + A + 1)w ≤ Rk for w ≥ J, Bk + d₁ + Aw + 1 ≤ (B + A + 2)w; h = 278,529 and 139,264 < h | hold | none |
| 5.3(a)–(c) | b = 3, w = 1, l = h = 1, m = 6, x = 5; e = −Lw and e = Hw; the bounds on lo and hi | 5 = 2^(−1)·2 + 2^1·2; exponents in [−Lw, (−L + M)w] and [Hw, (H + M)w]; \|lo\| ≤ 2^(w−l+b−1) + 2^(−l−h), \|hi\| ≤ 2^b + 2^(w+h+b) + 2^(w−l+b+1) ≤ 2^(w+h+b+2) | hold | none |
| 5.4(a)–(d), and the two Lean forms as typed | K = 0; K = 1 (script); s = 0; an entry that does not fit; legs that are not stubs | vacuous; least w with 2Mw + 2 ≤ 2^w from then on is 19 (456,116 ≤ 524,288; 432,110 > 262,144); −1 = Σ 2^(e_j) impossible; both sides 0 after masking; the source's proof discards the stub hypothesis and both bounds on L, H | hold | none |
| Unit 5.6 (size of a dissociated set) | Δ = ∅; ℤ/4; {1, 2, 4} in ℤ/8 | 1 ≤ #F; 4 = 4; sums 0, …, 7 and 2^3 = 8, so no dissociated set of 4 elements | holds | none |
| Unit 6.6 (splitting), and its Lean statement as typed | every pairwise non-crossing set of pairs 0 ≤ i < j ≤ 5 and every (a, b) with a + 2 ≤ b ≤ 5 crossing none (script); the pentagon with (0, 2), (0, 3); (a, a + 1) | 2,880 sets, 14,784 cases, the route's m splits in all; m = 3 and the triangle 0 < 3 < 4; no integer strictly inside | holds | none |

### Lean against README

The file has one `variable` line, `{N w s : ℕ}` in `namespace Polygon`, and `open Classical Filter`; no instance variable, so no declaration can lose a hypothesis. The recorded elaborated types of the 48 declarations show the binders listed here.

| declarations | README | compared | result |
|---|---|---|---|
| `Label`, `Term`, `Term.contract`, `Term.HasHeight`, `CrossingRule` | 1.1 | u + v ≤ w as a field; index pattern (i, b), (i, a), (j, a), (j, b); \|e\| ≤ Cw and 2^(Cw); D ≥ 1, C ∈ ℕ, r ≤ 2^(w / D), error 2^(−Aw) | same |
| `IsPClose`, `Word`, `SquareTerm`, `SquareTerm.contract`, `TwoErrorCrossingRule` | ArithmeticTensorPrices §§3.1, 5.1 on main | "for all integers A ≥ 0 and D ≥ 1 there is an integer C", load at most w, at most 2^⌊w/D⌋ terms; that roadmap's own `IsPClose` | same |
| `crossingRule_iff_twoErrorCrossingRule` | 1.1(a) | both directions, above | true as typed |
| `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule`, `LocalRule.Small`, `PortMap.partitionFunction`, `Piece`, `Piece.value` | NoPatchRuleByDiagonalization §§2.1, 3.2 | `Piece`, `partitionFunction` and `Connected` beside that roadmap's `Suggested.lean` at its open head, field by field | same |
| `BoundaryValue`, `BoundaryValue.toSignals`, `IsThin` | Conventions, 2.4(e) | beside the definition of thinness in PlanarPricesInPositiveCharacteristic §2.3 at its head: 2^d boundary values, every g in {−1, 0, 1}, every exponent, width 3d + 2w | same |
| `Noncrossing` | 3.2 | a < i < b < j | same |
| `Mixing`, `Mixing.IsLocal`, `Mixing.IsSeparable`, `Mixing.joint`, `Edge`, `Edge.src`, `Edge.tgt`, `Polygon`, `Polygon.Holds`, `Polygon.eval`, `Polygon.load`, `Polygon.Small`, `Polygon.Fat` | 4.1, 4.2 | the axiom; position i at site i; src ≤ tgt < N; a loop counted twice; 2^(Cw) twice and 32w | same |
| `Polygon.isThin_eval` | 4.2(b) with 2.4(e) | N²k ≤ w, 2Cw + 100w + 2 ≤ 2^(35w), 1 ≤ s ≤ N, depth 100w | same |
| `IsClose`, `Polygon.HasApprox`, `Polygon.straighten` | Conventions, 5.1, 5.2(c) | threshold after N, C, A and before s and P; at most 2^d pieces, width 1000w | same |
| `Piece.MeetsBounds`, `ExpandsByPieces`, `crossingRule_imp_patchRule`, `crossingRule_imp_patchRule_darts` | 5.3, 5.4(b), (c) | threshold after K, L, H and before V; M = 12000K + 3; both counts; every x ∈ (ℕ²)^s; stubs and L, H > 2M in (b) only | same |

Headlines: the three of the Summary (5.4 in its forms (b) and (c), 5.2(c), 4.2(b) with 2.4(e)) and the comparison 1.1(a) are stated; none is forced through a stand-in; the module docstring says every headline is statable. No `sorry` in a definition, no `set_option`, no `lemma`, no `True` placeholder.

### Citations of other roadmaps in the needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness; real parts, its third bullet |
| 1.1 | ArithmeticTensorPrices §5.1 | main | yes | square terms, height, the rule with an integer C, the Check D = 1 with C = 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | open head | yes | (a) concatenation |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | flows exposed on any list of darts, Disk, (a) |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | open head | yes | rules, smallness, Z at distinct stubs, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | open head | yes | (b) for a duplicate-free list of stubs on a finite set |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open head | yes | renaming; joins, (b) with nonempty pieces, (c) |
| 2.3 | NoPatchRuleByDiagonalization §§2.1 and 3.2 | open head | yes | as for 2.2 |
| 2.3 | NoPatchRuleByDiagonalizationPartII §1.1 | open head | yes | (c) zero vectors |
| 2.3 | NoPatchRuleByDiagonalizationPartII §1.2 | open head | yes | (a) stubs off the list |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i), stronger than used |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | thinness at depth d |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set) | main: Layer 5 ends at 5.5 and names no 5.6; the unit is this package's | yes | the unit states 2^#Δ ≤ #F and the additive case used |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …) | main: Layer 6 ends at 6.5 and names no 6.6; the unit is this package's | yes | the unit states the splitting used in 3.2(a) |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (b), (c) with 0 < s ≤ N, N²k ≤ w, (2C + 100)w + 2 ≤ 2^(35w) |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | partition functions |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (a), 4K sites, constant K |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (e), tables bounded by 2^(Bk), constant C + 4B + 4 |
| 5.1 | ArithmeticTensorPrices §3.1 | main | yes | symmetry, monotonicity, the sum rule with P ≥ 1 |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | open head | yes | pieces |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | the bounds in PR_φ |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | open head | yes | the patch rule and its bounds |
| 5.4 | NoPatchRuleByDiagonalization §§1.1 and 3.2 | open head | yes | dyadic expansion in ℝ; PR_φ with some M > 0, L, H > 2M, s > 0, 2^(2w) |
| 5.4 | ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.3 | main; open heads | yes | the rule; input (b) in the words the README quotes, and the first step of its route; (f) masks |

No supplier names this roadmap on a Needs line: NoPatchRuleByDiagonalization and NoPatchRuleByDiagonalizationPartII mention it under their downstream consumers only, and the three other open suppliers (ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, BooleanCircuitsAndBitArithmetic) not at all, so there is no cycle.

The two added units: 5.6 belongs to the layer of AlmostPeriodicityAndBohrSets whose 5.2 treats dissociated sets of characters; it is stated for any commutative group, cites only Mathlib names, carries a `*Needs:*` line in the layer's form and no record line; that roadmap's `Suggested.lean` has no declaration on dissociated sets, so none is owed. The pinned `Mathlib/Combinatorics/Additive/Dissociation.lean` has no bound on the size of a dissociated set, and no roadmap on main or open states one. 6.6 uses the crossing of `Polygon.Crosses` as that roadmap's `Suggested.lean` defines it (the two interleaving patterns) and the maximality in its definition of a triangulation (6.1, "a maximal set of pairwise noncrossing diagonals"), which the route's last step needs; its Lean statement is the unit's second bullet.

Pinned names opened: `MulDissociated`, `Finset.mulSpan` (exponents in {−1, 0, 1}), `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` under `[DecidableEq α] [Fintype α]`, each with a `to_additive` form; `ZMod`; `Filter.atTop`; `GaussianInt.toComplex`; `Relation.ReflTransGen`; `TauCeti.NestedOrDisjoint`.

Sources: beside the README I read `Piece`, `Piece.Bounds`, `CanExpand`, `PatchRule` and `CrossingImpliesPatch` (PatchSpec.lean), the proof of `CrossingImpliesPatch.assemblyStep` (PatchFinish.lean: M = 12000K + 3, the thresholds, `initial` taking no stub hypothesis), `Space`, `Local`, `SeparableAt`, `Polygon`, `Small`, `Small.interval_span` and `Small.thin` (PatchPolygon.lean), `Below`, `Above`, `strip`, `scale`, `sum`, `eventually_exp`, `div_lower`, `depth_lemma` and `straighten` (PatchStraighten.lean), and `dissociated_size`, `Noncrossing`, `Allowed`, `Allowed.split` and `thin_noncrossing` (PatchCut.lean). Each statement of the README with one of these locators is the declaration's statement; 5.1(a)(iii) and (iv) allow k < 0, where the source has k ∈ ℕ, and say why that case is trivial.

Filed text: 14 sections compared, with the scope, conventions and "owned elsewhere" paragraphs (board issue 40782); departures: none. The filed "thin" tables are the README's "decodable" tables, the name thin being kept for the notion of PlanarPricesInPositiveCharacteristic §2.3, and the filed "almost" is "close"; the two filed additions are the units 5.6 and 6.6, at the ends of the layers of the sections the filed text names; 1.1(a), 2.4(e), 5.4(c) and 5.4(d) stand beside the filed statements, which are all kept.

## Not verifiable

- That `Suggested.lean` and `additions/noncrossing-split.lean` elaborate: no Lean was run in this pass; the recorded elaborated types of the 48 declarations were read.
- The count "37,427 compatible pairs and 2,000 webs" of the last Check of 4.1 and the count "25,216 sets, 164,992 cases" of the unit 6.6: not rerun at those sizes. 4.1(d) and (e) were checked by proof, and the splitting by proof and on all 2,880 sets with endpoints at most 5.
- Whether Exact.lean uses exactly the statements listed under Uses in 5.4: its seven named declarations exist; its import closure was not traced.

## Source issues

- none

## For the human reviewers

- Licence: `Term`, `CrossingRule`, `Piece`, `Piece.MeetsBounds`, `Mixing` (field `mix_mix`) and `Polygon.straighten` agree in fields and statement with openai/math, files PatchCrossing.lean, PatchSpec.lean, PatchPolygon.lean and PatchStraighten.lean (Apache-2.0 by the manifest).
- Arrangement: the 15 sections fall two to a module on the 9 Patch modules of OAI26lib in import order; the Needs lines force most of that order, and the filed text fixed the sections and layers.
- Scope: the sole source is an unrefereed, machine-written formal library; the roadmap is in scope by the maintainers' decision 1 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0f12b46b3b6543f7dd6a60e724baf5663e937c63", "job": "RT-NoPatchRuleByDiagonalizationPartVI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
