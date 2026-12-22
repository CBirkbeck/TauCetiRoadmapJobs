<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42882#issuecomment-7956268551 -->
Red team round 1 pass a (claude) of 359741a

Verdict: needs_changes

**Source independence:** 16 files of 1 source compared with the README, `Suggested.lean` and the two units (all 1,679 words of the files' comments by seven-word runs, and 9 statements by hand), one run shared, "around the square 1, 2, 3, 4", which the mathematics forces; largest share OAI26lib, 23 of 23 locator groups; contents compared with OAI26lib: the 15 sections follow the import order of its 9 Patch modules (1.1 ↔ PatchCrossing, 2.1–2.2 ↔ PatchNetwork, 2.3–2.4 ↔ PatchDecoder, 3.1–3.2 ↔ PatchCut, 4.1–4.2 ↔ PatchPolygon, 4.3 ↔ PatchInitial, 4.4 ↔ PatchUncross, 5.1–5.2 ↔ PatchStraighten, 5.3–5.4 ↔ PatchFinish), an order the Needs lines force (2.1 → 2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3; 1.1, 4.2 → 4.4 → 5.1 → 5.2 → 5.3 → 5.4); the five layers are the filed text's own.

**Research link:** the headline 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library of 2026 (OAI26lib, PatchFinish.lean and Final.lean), whose docstrings name the OpenAI write-up "Exponential approximate stabilizer rank and Pauli tests for product states"; rests on the README and on those files.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the sole source (openai/math, folder Transcendence/Tensor/Diagonal, unrefereed, read at commit 25d68c0). Field: mathematics (combinatorics of planar tensor networks). No cited author matches the pull request's author. Lowest rung: finite sums and Mathlib's dissociated sets.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The unit added to SymbolicMethodAndCombinatorialClasses carries the id 6.5, which that roadmap on main now gives to another section, so every citation "SymbolicMethodAndCombinatorialClasses §6.5" of this package points at a statement on two-row tableaux

   A reader who follows the citation of 3.2(a) finds no splitting statement, and nothing flags it, since a section of that number exists. On main, `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` has, after `### 6.4 Narayana numbers and peaks`, the heading `### 6.5 Two-row tableaux and Dyck words` (line 1322; the word of rows of a standard Young tableau of shape 2 × n, `twoRowSteps`, `exists_equiv_twoRowSteps`), and `TauCetiRoadmap/TableauEnumeration/README.md` (line 248, on main) cites "SymbolicMethodAndCombinatorialClasses §6.5" for that statement, so the id cannot move. The package was written when Layer 6 ended at 6.4, and its own report expected that the second of the two to merge would renumber; the other one has merged. The supplier's README names no id 6.6 anywhere, so the next free id of Layer 6 is 6.6, and the last unit is still a `###` heading, so the form of the unit stands.

   The smallest repair: give the unit the id 6.6 in `additions.json` and in the heading of `additions/noncrossing-split.md`; write "6.6 Splitting" in the docstring of `additions/noncrossing-split.lean`; and change §6.5 to §6.6 in the six places of the README that cite the unit (3.2(a), line 262; the route of 3.2, line 273; its "Route detail", line 276; the Dependencies of Layer 3, line 289; Scope and ownership, line 573; the supplier contract, line 633). The Needs line of 3.2 (line 269) cites the layer with the unit's title and needs no change. Nothing in the statement, its route or its Checks changes: I recomputed the route (the largest m with a < m < b and m = a + 1 or (a, m) ∈ D) on D = {(0, 3)}, (a, b) = (0, 5), where m = 3 gives (0, 3) and (3, 5), neither crossing (0, 3), and m = 1 gives (1, 5), which crosses it since 0 < 1 < 3 < 5.

**Summary.** One finding (P2), about the id of one supplier addition; one small correction and two format notes, none blocking. The mathematics of all 15 sections, the 49 Lean declarations, the two added units and all 23 Locator lines held under recomputation.

## C01 — `twoErrorCrossingRule_imp_patchRule` is the composition of two declarations of the same file

5.4(d) has the one-line route "By 1.1(a) and (b)", and in `Suggested.lean` the declaration is `crossingRule_imp_patchRule` applied to the reverse direction of `crossingRule_iff_twoErrorCrossingRule`: its hypotheses and conclusion are those of 5.4(b) with `TwoErrorCrossingRule` in place of `CrossingRule`. As an acceptance test it asks for nothing the two other declarations do not ask for. It would be enough to delete it from `Suggested.lean`; the README keeps 5.4(d) as a target. `crossingRule_imp_patchRule` itself is the filed headline and stays, although it is the case of `crossingRule_imp_patchRule_darts` with stubs and L, H > 2M.

## N01 — The layer comments of `Suggested.lean` carry other titles than the README's layers

"Layer 2: Port maps, local rules, pieces and thin tables", "Layer 3: Non-crossing relations" and "Layer 4: Polygons" stand for the README's "Networks, decoders and decodable tables", "Signed representatives and interval trees" and "Webs, polygons and uncrossing". Either the README's titles, or a sentence in the module docstring saying that the comments name what the file states of each layer.

## N02 — The Needs line of 3.1 omits the section its Comparison cites, where 2.2 and 4.2 list theirs

3.1 compares with AlmostPeriodicityAndBohrSets §5.3 (Chang's lemma), which the supplier contracts list "for the comparison in 3.1 only", but neither the Needs line of 3.1 nor the Dependencies paragraph of Layer 3 names §5.3; 2.2 lists NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6 for its Comparison. One convention for both would do.

## Verified sound

Counts: 49 declarations read (6 theorems, 43 definitions, structures and abbreviations), 15 README sections with 3 Summary headlines read, 2 added units read (one with a Lean signature), 23 Locator groups with 178 declaration names checked in the 16 cached files of OAI26lib at commit 25d68c0 (none missing), 44 Checks of the README and 8 of the two units recomputed, 21 cross-roadmap citations on Needs lines checked at main or at the open heads, 12 pinned Mathlib and Tau Ceti names opened.

The dependency check printed `depcheck: 79 roadmaps, 294 edges, 0 problem(s)`: no UPWARD or CYCLE line. The section check printed `sections: 0 finding(s)`, reading NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII at the heads of their open pull requests; its silence on §6.5 is the subject of R01.

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions (splice, area, closeness, words) | s = 2, l = (0); unit square; 2^m + 2^(−m); the 2-label 2 | (a, d); 1 + 0 − 1 + 1 + 0 + 1 = 2; g = 1, e = 2^(−m); word (0, 1) | hold | none |
| 1.1 CR, API | A = 0; C < 0 at w ≥ 1; height 0 | z = indicator, error 0 ≤ 1; no term has \|e\| ≤ Cw < 0; \|e\| ≤ 0, entries ≤ 1 | hold | none |
| 1.1(a) CR ⇔ rule of ArithmeticTensorPrices §5.1 | real parts of x − y = 2^P g + e; integer C against C ∈ ℕ; A = 0 with no term | \|Re e\| ≤ \|e\|; C < 0 forces r = 0 at w ≥ 1, then max(C, 0) = 0 serves; both sides hold with z = g = indicator | holds in both directions | none |
| 1.1 Checks | all 16 bit quadruples; ranks across 12\|34 and 14\|23 | identity ε·ε + [x₁ = x₄][x₂ = x₃] true at 16 of 16; 4^v and 4^u against 4^w | hold | none |
| 2.1 substitution | a = ((1,0)), b = ((0,1)), c = ((0,1),(1,0)), x = (1,1); a = b = (), c = ((1,0)), y = (0,1) | 3 + (−1) = 2; −1 against 0 with y + Σc = (1,1) ≠ 0 | holds; closing condition needed | none |
| 2.2(a)(i), (ii), (b), (c) | two one-vertex networks, l, r, t empty; legs (A0, A1, A2), (B0, B1, B2) with the flow of the Check; Λ(1) = Λ(2) | flows vanish, 0 = 0; total area −1 + 1 = 0, area 0 along (A0, B1, B2, A2) and 2 along (A0, A2, B1, B2); right side doubled | hold | none |
| 2.3 boxes, leaf, fork, finish | k = 0; f not injective; d = 0, w = 1; fork of two leaves; s = 0 | evaluation g(a); 2 against 1; 4 = 2^2 states; 3 vertices, 3 + 1 = 2·2; no decoder (#V + 1 ≤ 0) | hold | none |
| 2.4(a)–(e) | fork with splice_l(a_i, b_j); x = −2^n, x = 2^n, n = 0; empty index set; s = 0 | splice_r(b_j, splice_l(a_i, z)) = splice_(l++r)(splice_l(a_i, b_j), z); digits (0, …, 0, ∓1); Msg_w^s nonempty, any representative; none decodable | hold | none |
| 3.1(a)–(c) | T = ∅; d = 0; ℤ/4 with {1, 2} and {1, 3}; π_t = 0; the equality table | vacuous; forces T = ∅; sums 0, 1, 2, 3 and 1 + 3 = 0; both sides 0; 0 against 1 | hold; 2^b(1 + 2^d) < 2^(b+d+2) | none |
| 3.2(a), (b), Comparison | χ = ∅; χ = {(0, 3)}, (0, 5); a ≥ b; all pairs below 10 | comb; m = 3 good, m = 1 crosses; empty interval, spanning trivial; crossing ⇔ [a, b), [i, j) neither nested nor disjoint, 10⁴ cases | hold | none |
| 4.1 axiom and (a)–(e) | constant mix; atom at a site; [x₀ = x₁] at S = {0} with and without a tag; a loop; k = 0; an edge cutting [a, b) | fails at x ≠ c; axiom holds in both cases; 0 against 1, tagged kernel separable; load 2, potential 0; every edge fat, bound load(a) + load(b); a or b is an end | hold | none |
| 4.2(a), (b) | w = 0; a ≥ b; tags at N = 4, k = ⌊w/17⌋ | 2 ≤ 1 false, vacuous; trivial spanning; 64w + 16⌊w/17⌋ ≤ 65w and (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w) | hold | none |
| 4.3 initial polygon | one vertex, legs (v, 0), (v, 1); K = 0; a leg that is not a stub | loads 14w and 2w; 0 sites, value 1; at most 8 + 5 link ends at a site, load ≤ 26w ≤ 32w | holds | none |
| 4.4(a)–(c) | all 3,003 quads with N ≤ 14; N = 4 and 5 at 0 < 1 < 2 < 3; length potential at 0 < 1 < 3 < 5 | both closed forms true and positive; 8, 6, 6 and 12, 8, 10; 7 − 3 = 4 and 7 − 7 = 0 | hold | none |
| 5.1(a)–(d) | k < 0 in (iii), (iv); x = 1/4, z = 2; 12 above 2 and below 4; the sum rule of ArithmeticTensorPrices §3.1 at (x, y), (y, z) | z = 0 and the empty set; 1/2 is 1-close and not 2-close to 0; 4·3; (x + y) − (y + z) = x − z | hold | none |
| 5.2(a)–(c) | w = 3 and 2; D > w; K = 1 | 8 ≤ 8, 6 > 4; 2 ≤ 0 false; h = 32·256·34 + 1 = 278,529 and 139,264 < h | hold; inequalities of the step recomputed | none |
| 5.3(a)–(c) | b = 3, w = 1, l = h = 1, m = 6, x = 5; e = −Lw and e = Hw; K = 0 | 5 = 2^(−1)·2 + 2^1·2; exponents in [−Lw, (−L + M)w] and [Hw, (H + M)w]; vacuous | hold | none |
| 5.4(a)–(d) | K = 0; K = 1; L = H = 0 in (c); s = 0; an entry that does not fit | vacuous, M = 3; 2Mw + 2 ≤ 2^w exactly from w = 19 (456,116 ≤ 524,288; 432,110 > 262,144); window empty, approximation (0, w); −1 = Σ 2^(e_j) impossible; both sides 0 after masking | hold | none |
| Unit 5.6 (dissociated sets) | Δ = ∅; ℤ/4; {1, 2, 4} in ℤ/8 | 1 ≤ #F; 4 = 4; sums 0, …, 7 and 2^3 = 8 | holds | none |
| Unit on splitting (R01) | m = a + 1; i = a; the side (0, N − 1), N = 3 | no integer strictly inside; (a, j) ∈ D against the choice of m; m = 1 | holds | id only (R01) |

### Lean against README

| declaration | README | compared | result |
|---|---|---|---|
| `Label`, `Term`, `Term.contract`, `Term.HasHeight`, `CrossingRule` | 1.1 | binders, D ≥ 1, C ∈ ℕ, r ≤ 2^(w/D), the error 2^(−Aw) | same |
| `IsPClose`, `Word`, `SquareTerm`, `SquareTerm.contract`, `TwoErrorCrossingRule` | ArithmeticTensorPrices §§3.1, 5.1 | against that roadmap's own `IsPClose` (an integer power where it has a real one); C ∈ ℤ as in §5.1 | same |
| `crossingRule_iff_twoErrorCrossingRule` | 1.1(a) | both directions computed above | true as typed |
| `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LocalRule`, `Small`, `partitionFunction`, `Piece`, `Piece.value` | NoPatchRuleByDiagonalization §§2.1, 3.2 | body by body against that roadmap's `Suggested.lean` at its open head | same up to explicit binders |
| `BoundaryValue`, `toSignals`, `IsThin` | Conventions, 2.4(e), PlanarPricesInPositiveCharacteristic §2.3 | width 3d + 2w, every g with \|g\| ≤ 1, every exponent | same |
| `Noncrossing` | 3.2 | a < i < b < j | same |
| `Mixing`, `IsLocal`, `IsSeparable`, `joint`, `Edge`, `Polygon` with `Holds`, `eval`, `load`, `Small`, `Fat` | 4.1, 4.2 | the axiom, the loop counted twice, 32w, 2^(Cw) twice | same |
| `Polygon.isThin_eval` | 4.2(b) with 2.4(e) | N²k ≤ w, 2Cw + 100w + 2 ≤ 2^(35w), 1 ≤ s ≤ N, depth 100w | same |
| `IsClose`, `Polygon.HasApprox`, `Polygon.straighten` | Conventions, 5.1, 5.2(c) | the threshold depends on N, C, A only; 2^d pieces; width 1000w | same |
| `Piece.MeetsBounds`, `ExpandsByPieces`, the three forms of the step | 5.3, 5.4(b)–(d) | the threshold depends on K, L, H only; M = 12000K + 3; both counts; every x ∈ (ℕ²)^s | same; C01 on the third |

No declaration has `sorry` in a definition; no `set_option`; every theorem is a `theorem`; the elaborated types of the 49 declarations, read against the README, show no lost binder. The six headlines the README names are stated, and none is forced through a stand-in.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, real parts (third bullet) |
| 1.1 | ArithmeticTensorPrices §5.1 | main | yes | square terms, height, the rule, the Check D = 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | open head | yes | (a) concatenation, (c) zeros |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | flows on any list of darts, Disk, (a) |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | open head | yes | rules, smallness, Z, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | open head | yes | (a), (b) |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open head | yes | renaming; joins (b), (c) |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.3 | open head | yes | (c), Comparison only |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.6 | open head | yes | (c), Comparison only |
| 2.3 | NoPatchRuleByDiagonalization §§2.1 and 3.2 | open head | yes | as for 2.2 |
| 2.3 | NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2 | open head | yes | 1.1(c), 1.2(a) |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i), stronger than used |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | thinness at depth d |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set) | main, Layer 5 ends at 5.5; the unit is this package's | yes | id 5.6 is free on main |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …) | main, Layer 6 ends at 6.5; the unit is this package's | yes | its id: R01 |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (b), (c) with the same hypotheses |
| 4.3 | NoPatchRuleByDiagonalization §3.2; PlanarPricesInPositiveCharacteristic §2.3 | open heads | yes | (a), legs distinct stubs there |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (e), constant C + 4B + 4 |
| 5.1 | ArithmeticTensorPrices §3.1; NoPatchRuleByDiagonalization §3.2 | main; open head | yes | sum rule with P ≥ 1; pieces |
| 5.3 | NoPatchRuleByDiagonalization §3.2; ArithmeticTensorPricesPartII §8.1 | open heads | yes | the bounds of the pieces |
| 5.4 | NoPatchRuleByDiagonalization §§1.1 and 3.2; ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.3 | open heads; main | yes | PR_φ with "some M > 0"; input (b); (f) masks |

Pinned names opened: `MulDissociated`, `Finset.mulSpan`, `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` with their additive forms (`Mathlib/Combinatorics/Additive/Dissociation.lean`; a finite commutative group with decidable equality, as the README says; the file has no counting bound, so the unit 5.6 duplicates nothing), `ZMod`, `Filter.atTop`, `GaussianInt.toComplex`, `Relation.ReflTransGen`, and `TauCeti.NestedOrDisjoint` (`a ≤ b ∨ b ≤ a ∨ Disjoint a b`). No roadmap on main or open states the size of a dissociated set or the splitting of a non-crossing pair; no other roadmap owns networks, decoders, mixing spaces or the step itself, and PlanarPricesInPositiveCharacteristic §2.3, which states the polygon calculus, is cited for it.

Sources: every statement with a locator was set beside the declaration it names in OAI26lib: the crossing rule (PatchCrossing.lean, `CrossingRule`), the pieces, bounds and the rule (PatchSpec.lean), spanned and decodable tables with the expansion and the wide tables (PatchDecoder.lean), the cut bound, smallness with 32w and the decoder with 100w and 35w (PatchPolygon.lean), clipping, edge and exact expansion, masks and the assembly with M = 12000K + 3 (PatchFinish.lean, where the proof takes neither L, H > 2M nor the stubs into account, as 5.4(b) says), and the seven names of the residue file Exact.lean.

Filed text: 14 sections compared, with the scope, conventions and "owned elsewhere" paragraphs; departures: none (the addition filed for SymbolicMethodAndCombinatorialClasses §6.1 is carried as a unit at the end of its Layer 6, whose id is R01; 1.1(a), 2.4(e), 5.4(c) and 5.4(d) are additions beside the filed statements).

Source independence: 16 files of 1 source compared with the README, `Suggested.lean` and the two units (all 1,679 words of the files' comments by seven-word runs, and 9 statements by hand), one run shared, "around the square 1, 2, 3, 4", which the mathematics forces; largest share OAI26lib, 23 of 23 locator groups; contents compared with OAI26lib: the 15 sections follow the import order of its 9 Patch modules (1.1 ↔ PatchCrossing, 2.1–2.2 ↔ PatchNetwork, 2.3–2.4 ↔ PatchDecoder, 3.1–3.2 ↔ PatchCut, 4.1–4.2 ↔ PatchPolygon, 4.3 ↔ PatchInitial, 4.4 ↔ PatchUncross, 5.1–5.2 ↔ PatchStraighten, 5.3–5.4 ↔ PatchFinish), an order the Needs lines force (2.1 → 2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3; 1.1, 4.2 → 4.4 → 5.1 → 5.2 → 5.3 → 5.4); the five layers are the filed text's own.

Research link: the headline 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library of 2026 (OAI26lib, PatchFinish.lean and Final.lean), whose docstrings name the OpenAI write-up "Exponential approximate stabilizer rank and Pauli tests for product states"; rests on the README and on those files.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the sole source (openai/math, folder Transcendence/Tensor/Diagonal, unrefereed, read at commit 25d68c0). Field: mathematics (combinatorics of planar tensor networks). No cited author matches the pull request's author. Lowest rung: finite sums and Mathlib's dissociated sets.

## Not verifiable

- That `Suggested.lean` and `additions/noncrossing-split.lean` elaborate: no Lean was run in this pass; the elaborated types of the 49 declarations were read as recorded at this head, and the additive name `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated` is the one `to_additive` gives the lemma opened at the pin, not a name I saw printed.
- The "computed" counts of the Checks that I did not rerun in full: 37,427 compatible pairs and 2,000 webs in 4.1, and 25,216 sets with 164,992 cases in the unit on splitting. Their statements were checked by proof and on the instances above.
- Whether the residue file Exact.lean uses exactly the statements listed under Uses in 5.4: its seven declarations exist; its import closure was not traced.

## Source issues

- none

## For the human reviewers

- Licence: `Label`, `Term` (fields `u`, `v`, `t₁`–`t₄`), `Term.contract`, `CrossingRule`, `Piece`, `Piece.MeetsBounds` and the field `mix_mix` agree in name and statement with openai/math, files PatchCrossing.lean, PatchSpec.lean and PatchPolygon.lean (Apache-2.0 by the manifest).
- Arrangement: the 15 sections follow the import order of the 9 Patch modules of OAI26lib, two sections to most modules; the Needs lines force that order, and the filed text fixed the layers.
- Scope: the sole source is an unrefereed, machine-written formal library; the roadmap is in scope by the maintainers' decision 1 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "359741a0df7425a2b9c8e412932c9d44aac96479", "job": "RT-NoPatchRuleByDiagonalizationPartVI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
