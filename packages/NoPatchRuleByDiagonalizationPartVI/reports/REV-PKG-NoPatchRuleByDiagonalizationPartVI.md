<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42882#issuecomment-7954879664 -->
Review (claude) of 359741a

Verdict: accepted

**Source independence:** 21 passages compared with 1 source (the fifteen locators and six docstrings of the library: the module texts of PatchCrossing, PatchSpec and PatchLocal, and those of Term, Spanned and Thin.expand), none shared beyond formulas and names of at most four words; largest share OAI26lib, 15 of 15 section locators; contents compared with the file list of its folder Diagonal: independent (no one-to-one map of sections or layers to files, order forced by the needs lines).

**Research link:** 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026) accompanying its Math Release preprints; through it the roadmap serves the statements on divisor classes of surfaces over finite fields and on rank and Ш named in the Summary. Rests on the README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and notion is carried by the OpenAI collection (openai/math, folder lean/OAI, Tensor/Diagonal; unrefereed, verified by reading the files), which meets the tests of published mathematics, personal mathematics and importance. Field: combinatorics of planar networks and tensor contractions, mathematics. No cited manuscript or repository is the pull request author's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. All fifteen sections were checked against the formal library at their locators, every cross-roadmap citation was resolved at the supplier's present text, `Suggested.lean` elaborates with `sorry` as its only warning, and both supplier additions are sound (the Lean addition elaborates appended to its supplier's file). There are three small corrections and three format notes, none blocking.

There are no findings.

## C01 — Two of the three Lean forms of the step from the crossing rule to the patch rule follow from the other statements of the file by one term, so they ask an implementer for nothing

In `packages/NoPatchRuleByDiagonalizationPartVI/Suggested.lean`, `crossingRule_imp_patchRule` (README 5.4(b)) is the case of `crossingRule_imp_patchRule_darts` (README 5.4(c)) in which the hypotheses "the legs are stubs" and `L, H > 2M` are dropped, and `twoErrorCrossingRule_imp_patchRule` (5.4(d)) is 5.4(b) composed with `crossingRule_iff_twoErrorCrossingRule` (1.1(a)). On a copy of the file, with the general form moved above it, the first closes by

    exact (crossingRule_imp_patchRule_darts hCR K L H).mono
      fun w h V _ hV G ρ hρ s hs leg hleg _ => h V hV G ρ hρ s hs leg hleg

and the second by `exact crossingRule_imp_patchRule (crossingRule_iff_twoErrorCrossingRule.mpr hCR) K L H hL hH`; the file then elaborates with four `sorry` warnings (the linter adds that `hL` and `hH` are unused, which is the README's own remark that the proof does not use them). The generic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `tauto`, `decide`, `omega`, `aesop`) closes none of the six theorems.

The smallest change: delete `crossingRule_imp_patchRule` and `twoErrorCrossingRule_imp_patchRule` from `Suggested.lean`; the README keeps 5.4(b) and 5.4(d) as targets, said to follow from (c) and from (a) with (b), as it already says. If the author prefers to keep the filed headline 5.4(b) in the acceptance test beside its general form, its docstring would say that it is the special case of 5.4(c).

## C02 — The `*Needs:*` line of 2.2 lists two sections of NoPatchRuleByDiagonalizationPartII that only its Comparison uses

The line (README line 129) lists NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6, and the Dependencies paragraph of Layer 2 (line 223) says itself that they are "for its Comparison". Neither the statements (a)–(c) nor the four steps of the route use the disc criterion: the route is the area calculus of 2.1 and the joins of §1.3, as the Comparison's last sentence says. Since needs lines are read as prerequisites, 2.2 and everything above it (all of Layers 2–5) is scheduled behind the disc criterion in counts and for maps with stubs, which nothing here needs.

The smallest change: remove "2.3 and 2.6" from the `*Needs:*` line of 2.2 and from the first clause of the Dependencies paragraph; the Comparison keeps its citations in prose, as the comparisons of 3.1 (AlmostPeriodicityAndBohrSets §5.3), 3.2 (`TauCeti.NestedOrDisjoint`) and 5.4 (PlanarPricesInPositiveCharacteristic §3.2) already do without a needs entry.

## C03 — Another open pull request is reported to add a section 6.5 to SymbolicMethodAndCombinatorialClasses as well

On main, Layer 6 of SymbolicMethodAndCombinatorialClasses ends with 6.4, so 6.5 is the next free id and the unit of `additions/noncrossing-split.md` carries the right one today. An open revision of that roadmap (roadmap pull request 6060) is reported to define a §6.5 at its head too. The second to merge renumbers its addition and its citations: if that pull request merges first, the unit here becomes 6.6 and the citations in 3.2(a), the route and Route detail of 3.2, the Dependencies of Layer 3, the scope list and the supplier contract follow it. I could not open that head with the tools at hand (see Not verifiable), so I do not know its statement; a search of every open roadmap and main for the splitting statement ("crosses no member") finds it nowhere, so the unit is not a duplicate of text I could read.

## N01 — The `*Needs:*` lines of 3.1 and 3.2 name the two additions by layer and title, while every other place names §5.6 and §6.5

Lines 241 and 269 read "AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set)" and "SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …)". This is the form the lines must take while the units are not yet in the suppliers; once the port has applied them, the lines would read `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.5`, as the Dependencies paragraph of Layer 3 already does.

## N02 — `IsPClose` is restated with an integer exponent where ArithmeticTensorPrices writes a real one

`Suggested.lean` bounds the error by `(2 : ℝ) ^ (-(P : ℤ))`; the declaration of ArithmeticTensorPrices (`TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean`, `IsPClose`) has `(2 : ℝ) ^ (-(P : ℝ))`. The two bounds are the same number, so nothing changes; "restated as those sections define them" would be literally true with the same exponent.

## N03 — In 5.1 the sentence introducing the calculus of closeness does not say which of k, m, n are integers

"for reals x, y, z, integers k and m, n ∈ ℕ" (line 419) can be read as m ∈ ℤ, while m-closeness is defined for m ∈ ℕ (Conventions). "an integer k and m, n ∈ ℕ" removes the doubt; the remark after (iv) on k < 0 shows that k ∈ ℤ is meant.

## Verified sound

**Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartVI/Suggested.lean`, from the content repository: exit 0, six warnings, all `declaration uses 'sorry'` (lines 155, 380, 404, 435, 449, 459). No `set_option`, no sorry'd data, no `lemma`; imports are three Mathlib modules that exist at the pin. The 49 elaborated signatures were compared with the README statements: none lost a binder (`Polygon.isThin_eval` carries `hs`, `hsN`, `hk`, `hC`, `hnc`; the three patch-rule theorems carry `Fintype V`, the bound on `card V`, smallness, `0 < s`, injectivity).

**Headline theorems** (README Summary): crossing implies patch (5.4(c), `crossingRule_imp_patchRule_darts`; also (b), (d)); straightening (5.2(c), `Polygon.straighten`); decoders without fat crossings (4.2(b) with 2.4(e), `Polygon.isThin_eval`); and the comparison 1.1(a). All are statable at the pins and stated; the module docstring names none as not statable, correctly. Padding: see C01; no other declaration closes in one tactic.

**Backticked names.** All 49 names the README attributes to this roadmap are declared in `Suggested.lean`. Library names opened at the pin: `AddDissociated`/`MulDissociated`, `Finset.addSpan`/`Finset.mulSpan` and `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` with its `to_additive` form (`Mathlib/Combinatorics/Additive/Dissociation.lean`; the lemma asks `CommGroup`, `Fintype` and `DecidableEq`, as the contract says); `ZMod` (`Mathlib/Data/ZMod/Defs.lean`); `Filter.atTop` (`Mathlib/Order/Filter/AtTopBot/Defs.lean`); `GaussianInt.toComplex` (`Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean`); `Relation.ReflTransGen`; `TauCeti.NestedOrDisjoint` (`TauCeti/Order/NestedOrDisjoint.lean`: `a ≤ b ∨ b ≤ a ∨ Disjoint a b`). Mathlib has no bound on the size of a dissociated set and Tau Ceti's "dissociated" is that of exchangeable arrays, so the addition 5.6 restates nothing.

**Sources: all fifteen sampled sections read at their locators** (OAI26lib, commit 25d68c0; every file of the locator read from its cached extraction, declarations opened by name).

| section | file and declarations opened | agrees with the README? |
|---|---|---|
| 1.1 | PatchCrossing: Label, Table, Term, Term.contract, Term.Small, CrossingRule, NoCrossing (OAI26lib lines 38–85) | yes: `u + v ≤ w`, contraction `t₁ x₁ i b · t₂ x₂ i a · t₃ x₃ j a · t₄ x₄ j b`, `0 < D`, `C : ℕ`, error `(2^(A w))⁻¹` |
| 2.1 | PatchNetwork: area_subst (private; hypotheses `x = −y`, `(y :: c).sum = 0`); DiskBasic: area_cons, area_append, area_cons_closed | yes |
| 2.2 | PatchNetwork: Network, Legal, eval, Good, Joint, graft, good, small, legal_iff, eval_graft, rename, good_rename, eval_rename, eval_ofFn, to_piece; PatchLocal: card_states, abs_partition_le | yes: `eval_graft` asks `label` injective, `B.msg s q ∈ range label`, the two length hypotheses; `to_piece` asks `Nat.card V ≤ 3 s` |
| 2.3 | PatchDecoder: Msg, Bdy, diag, Fits, Node.box/good/small/eval, Decoder, leaf, fork, finish | yes: `Decoder` has width `3 d + 2 w`, root signals in `range diag`, `Nat.card V + 1 ≤ 2 · l.length` |
| 2.4 | PatchDecoder: splice, splice_append, splice_comm, Spanned, Thin, Thin.leaf, Thin.fork (disjoint lists), exists_digits, Thin.expand, spanned_of_small_family, thin_wide (`0 < s`, depth `2 w s`) | yes; (e) is the roadmap's own and follows from `Decoder.finish` |
| 3.1 | PatchCut: dissociated_size (private), signed_family (`(b+d+2) · card T ≤ 2^d`, modulus `2^(b+d+2)`), spanned_of_decomp | yes |
| 3.2 | PatchCut: Noncrossing, Allowed, Allowed.split (`Nat.findGreatest` of "m = a+1 or chord a m" up to b − 1), interval, thin_noncrossing (`0 < s`, `s ≤ N`, chords end below N) | yes |
| 4.1 | PatchPolygon: Space, prod, atom, family, Preserves, Local, SeparableAt, Separable, Edge, Strand, Web, add, split, Tag, card_tag, rect, Fat, inc, band, potential, thin_cut_bound, energy_le, SeparableAt.trace, SeparableAt.mask | yes: bounds `cost(inc a) + cost(inc b) + N·N·k` and `N·N·(d·(N·N))` |
| 4.2 | PatchPolygon: terminal, Joint, Polygon, eval, Small (load ≤ 32 w), energy, sum_bound, eval_bound, interval_span, Small.thin | yes: `(2C)w + 100w + 2 ≤ 2^(35w)`, `N·N·k ≤ w` |
| 4.3 | PatchInitial: hit, Web.link (width `w + w`), few_hits (≤ 4), Web.links (`+ 16 w`), leg_bound, initial (only `Function.Injective leg`) | yes |
| 4.4 | PatchUncross: Quad, cross/horiz/vert, horiz_inc, vert_inc, horiz_potential, vert_potential, drop, Spot, spot, floor, kernel, test, eval_test, resolved, linked, weight, contract, aux_card (`2^(4k)`), weight_bound, sep, new_web, child (`C + 4B + 4`, `Q.energy + k ≤ P.energy`) | yes; the closed forms of the differences are the roadmap's own (computed below) |
| 5.1 | PatchStraighten: Below, Above, strip, Almost (refl, mono, trans, scale, sum), Approx (width `1000 w`), of_thin (`2Cw + 1 ≤ 2^d`), combine (`cap + (d₁ + (n+1)) ≤ m`), Spot.approx (`Cw + (Cw + (n+1)) ≤ prec`, `Bk + (d₁ + (n+1)) ≤ m`) | yes |
| 5.2 | PatchStraighten: tendsto_div_const, eventually_exp, div_lower, depth_lemma (private; `N·N ≤ J`, energy `< depth · (w/J)`, approximation `(A w, w/D)`), straighten | yes |
| 5.3 | PatchFinish: clip (`b + w + 2 ≤ m`), edge_expansion (`M w + 1` pieces), exact_expansion (`12000 K w + w + 2 ≤ M w`, count `2^w + 2(Mw+1)`); PatchSpec: Piece.Bounds | yes |
| 5.4 | PatchFinish: Keeps, mask, mask_small, mask_id, Legal, to_bdy, partition_mask, Piece.masked, Bounds.masked, CrossingImpliesPatch.assemblyStep (`M := 12000·K + 3`; the binders for `2M < L`, `2M < H` and for the stub hypothesis are discarded, as the README says); PatchSpec: CanExpand, PatchRule, CrossingImpliesPatch; Flavor: Flavor, Working, Expands; Final: NoCrossing.assemblyStep; TensorHeight: noCrossing; Exact: Expanded, digits, of_thin, of_spot, depth_lemma, straighten | yes |

No locator was flagged by the author as unverified, and none failed.

**Adversarial pass** (computed values).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check, one bit | all 16 quadruples of bits | `[x₁=x₃ ∧ x₂=x₄] − ε(x₁,x₂)ε(x₃,x₄) − [x₁=x₄][x₂=x₃] = 0` at each (script); e.g. (0,1,1,0): 0 = (−1) + 1 | true | none |
| 1.1 Check, flattening ranks | cuts 12∣34 and 14∣23 | term: ≤ 4^v and ≤ 4^u (the labels a, b resp. i, j cross the cut); indicator: 4^w on both | true; one term needs u, v ≥ w against u + v ≤ w | none |
| 1.1 Check, A = 0 | z = indicator | error 0 ≤ 1 with no term | true | none |
| 1.1(a) | C < 0 on the ℤ side; r = 0; real parts | for w ≥ 1 no term has `|e| ≤ Cw < 0`, so the family is empty and has height max(C, 0) = 0; `Re(2^P g + e) = 2^P Re g + Re e`, `|Re e| ≤ |e|` | iff holds in both directions | none |
| 2.1 substitution | a = ((1,0)), x = (1,1), b = ((0,1)), y = (−1,−1), c = ((0,1),(1,0)) | 3 + (−1) = 2 | true | none |
| 2.1 negative control | a = b = (), c = ((1,0)), y = (0,1) | left −1, right 0; y + Σc = (1,1) | fails without the closing condition, as stated | none |
| 2.2(a)(i), order of the legs | the flow of the Check | total area (−1) + 1 = 0; along (A0,B1,B2,A2): 0; along (A0,A2,B1,B2): 2 | graft is a disk along l ++ t ++ r, not along l ++ r ++ t | none |
| 2.2 Check, one boundary stub | one vertex, four stubs, list (port 0) | flow is 0; by the count of PartII §2.3(c): 1 − 0 + 0 = 1 | good | none |
| 2.3 counts | leaf at d = 0, w = 1; fork of two leaves | 2^(2w+d) = 4 = 2^(3d+2w); 3 + 1 = 2·2; fork bound 1 + (2∣l∣−1) + (2∣r∣−1) + 1 = 2∣l ++ r∣ | attained | none |
| 2.3 injectivity | Q = {a, b}, f constant, g = 1 | evaluation 2 ≠ g(a) = 1 | hypothesis needed | none |
| 2.4(a) fork | l, r disjoint | `τ(splice_l(a_i, splice_r(x, z))) = τ(splice_r(x, splice_l(a_i, z)))` uses disjointness; ends at `τ(splice_(l++r)(splice_l(a_i, b_j), z))` | route closes | none |
| 2.4(b) | x = −2^n; x = −1, n = 1 | digits (0,…,0,−1); (1, −1): 1 − 2 = −1 | agrees with BooleanCircuitsAndBitArithmetic §4.4(i) | none |
| 2.4(d), s = 0 | decoder needs #V + 1 ≤ 0 | impossible | s ≥ 1 needed | none |
| 3.1(b) margin | all b, d | 2^b + 2^d·2^b = 2^b(1 + 2^d) < 4·2^(b+d); 2^#u ≤ 2^((b+d+2)#T) ≤ 2^(2^d) | true | none |
| 3.1 Check | ℤ/4 | {1,2}: sums 0,1,2,3; {1,3}: 1 + 3 = 0 = empty sum | true | none |
| 3.1(c) | rectangle identity at (splice_l(y,z), p_t) | `π(splice_l(y,z))·π(p_t) = φ(y,t)·π(splice_l(p_t,z))` | route closes; π_t = 0 trivial | none |
| 3.2(a) and addition 6.5 | every pairwise non-crossing set of pairs in {0,…,6}, every admissible (a, b) | 25,216 sets, 164,992 cases, 0 failures of the route's m (my script) | true; the counts of the unit's Check are right | none |
| 3.2 Check | χ = {(0,3)}, (a,b) = (0,5) | m = 3: (0,3), (3,5) compatible; m = 1: 0 < 1 < 3 < 5 | true | none |
| 3.2 Comparison | (0,2), (2,4) | no crossing pattern; [0,2] ∩ [2,4] = {2}, not nested | half-open intervals are right | none |
| 3.2(b) | (0, N) | pattern 1 needs j > N, pattern 2 needs i < 0 | compatible; positions 0..s−1 since s ≤ N | none |
| 4.1(d) | cutting edge with d_e ≥ k, compatible (a,b) | src ∈ [a,b), tgt ≥ b forces src = a or tgt = b; tgt ∈ [a,b), src < a forces tgt = a | bound holds; a ≥ b gives an empty cut | none |
| 4.1 Checks | N = 4 | loop at 0: load 2, potential 0; (0,2): 2·2 = 4; (0,3): 3·1 = 3 | true | none |
| 4.2(b) budget | b = 2Cw, d = 100w | tags ≤ 2^(32w+32w+N²k) ≤ 2^(65w); (2Cw+100w+2)·2^(65w) ≤ 2^(35w)·2^(65w) = 2^(100w); w = 0: hypothesis 2 ≤ 1 fails, so nothing is claimed | true | none |
| 4.3 loads | one vertex, legs (v,0), (v,1) | site 0: 8w + 4w + 2w = 14w; site 1: 2w; general: ≤ 8 ends per family, 16w each | ≤ 32w | none |
| 4.4(a) | N = 4 and N = 5 at 0<1<2<3; length potential at 0<1<3<5 | 8, 6, 6 (differences 2, 2); 12, 8, 10 (4 = 2·1·2, 2 = 2·1·1); 7, 3, 7 (difference 0) | closed forms right; the second factor is needed; 3,003 = C(15,5) quads for N ≤ 14 | none |
| 4.4(c) | constants | states 2^(Cw)·2^(4k) ≤ 2^((C+4)w); kernel 2^(Cw)·2^(4Bk) ≤ 2^((C+4B)w); loads: core + (u+v)·cross(inc_i) ≤ load in P | small with C + 4B + 4 | none |
| 5.1(a)(iii) | x = 1/4, z = 2, m = 2, k = 1 | zx = 1/2: 1-close to 0, not 2-close (1/2 − 4g ∉ [−1/4, 1/4]) | k + n ≤ m needed | none |
| 5.1(a)(ii) | composition from the sum rule of ArithmeticTensorPrices §3.1 | (x + y) − (y + z) = x − z, at precision (m+1) − 1 | follows | none |
| 5.1(c), (d) | inequalities | 2^(e_i) above −c, below c: closeness m − c ≥ d₁ + n + 1; sum over ≤ 2^(d₁): n + 1; (d): prec − 2Cw ≥ n + 1 | match the library's hypotheses | none |
| 5.2(a) | w = 2, 3; D = 3 > w = 2 | 2w + 2: 6 > 4, 8 ≤ 8; 2D⌊w/D⌋ = 0 < 2 | true, and D ≤ w needed | none |
| 5.2(b) step | constants | d₁ + d₂ ≤ 2⌊w/(2D)⌋ ≤ ⌊w/D⌋; (2C+A+1)w ≤ (2C+A+1)·2J·k = Rk for w ≥ J; Bk + d₁ + Aw + 1 ≤ (B+A+2)w | match 5.1(d) | none |
| 5.2 Check | N = 4 | J = 17, h = 32·256·34 + 1 = 278,529; 32·256·17 = 139,264 | true | none |
| 5.3(a) | b = 3, w = 1, l = h = 1, m = 6, x = 5, f = (4, 3/4) | error 1/4 ≤ 2^(−2); hi = 4 = 2·2, lo = 1 = 2^(−1)·2; general: ∣lo∣ ≤ 2^(w+b−l+1), ∣hi∣ ≤ 2^(w+h+b+2) | true | none |
| 5.3(b) | e = −Lw, e = Hw | exponents in [−Lw, (−L+M)w] and [Hw, (H+M)w]; width 6ws + 2w ≤ 24Kw + 2w ≤ 1000(K+1)w | narrow window missed | none |
| 5.3(c) | constant | ∣Z_j∣ ≤ 2^(1000w·12K); 12000Kw + w + 2 ≤ (12000K+3)w iff w ≥ 1 | true | none |
| 5.4 Checks | K = 1; K = 0; s = 0 | M = 12003: w = 19: 456,116 ≤ 524,288; w = 18: 432,110 > 262,144; K = 0: no injective leg into ∅; s = 0: −1 = Σ 2^(e_j) impossible | true | none |
| 5.4(b) against the patch rule | NoPatchRuleByDiagonalization §3.2 and its `PatchRule` | same quantifiers, bounds and `2^(2w)`; this statement fixes M and adds the count `2^w + 2(Mw+1)` | 5.4(b) is the dyadic instance with M explicit | none |
| Addition 5.6 | ℤ/4, ℤ/8, ∅ | {1,2}: 4 = #ℤ/4; {1,2,4}: sums 0..7, 8 = #ℤ/8; 2^0 = 1 ≤ #F | true | none |
| Addition 6.5, triangulation corollary | pentagon with (0,2), (0,3); side (0,4) | m = 3, triangle 0 < 3 < 4; (a,m), (m,b) ≠ (0, N−1) as a < m < b | true | none |

**Definitions determine their object.** The plausible wrong variants are excluded by the README's own Checks, which I recomputed: tables shared along the diagonals (1.1), a graft listed as l ++ r ++ t (2.2), a non-injective box (2.3), closed intervals (3.2), a strand across its cut without a tag (4.1: 0 against 1 at x = (0,0), y = (1,1)), the length potential (4.4), closeness without k + n ≤ m (5.1).

**Supplier citations** (each resolved at the supplier's present text: main for ArithmeticTensorPrices, AlmostPeriodicityAndBohrSets and SymbolicMethodAndCombinatorialClasses, the open head for the others).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | yes, main | yes: P-closeness, symmetry, monotonicity, sum rule, real parts (third bullet) | |
| 1.1 | ArithmeticTensorPrices §5.1 | yes, main | yes: square terms, load, height C with C an integer, the rule, the Check D = 1 | |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | yes, open head | yes: (a) concatenation, (c) zero vectors | |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | yes, open head | yes: port maps, flows exposed on any list of darts, disks, (a) boundary sums | |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | yes, open head | yes: local rules, smallness, partition functions at distinct stubs, pieces | |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes: (a), (b) for groups without 2-torsion | |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes: renaming; joins with (b) connectedness and (c) areas; the graft is the join over two indices | |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.3 | yes | yes: (c) | Comparison only: C02 |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.6 | yes | yes: (c) | Comparison only: C02 |
| 2.3 | NoPatchRuleByDiagonalization §§2.1, 3.2; NoPatchRuleByDiagonalizationPartII §§1.1, 1.2 | yes | yes | |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes, open head | yes: (i), digits in {0,1} below m and top digit ⌊z/2^m⌋ | |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | yes, open head | yes: thinness at depth d, with pieces of width 3d + 2w | |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 (§5.6) | the unit of `additions/dissociated-size.md`; Layer 5 on main ends with 5.5 | yes: 2^#Δ ≤ #F | this package's addition; N01 |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (§6.5) | the unit of `additions/noncrossing-split.md`; Layer 6 on main ends with 6.4 | yes: the splitting over ℤ | this package's addition; C03, N01 |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes: (b), (c) and the definitions compared | |
| 4.3 | NoPatchRuleByDiagonalization §3.2; PlanarPricesInPositiveCharacteristic §2.3 | yes | yes: (a), with "need not be connected or a disk" | |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes: (e), and the Check at N = 5 (12, 8, 10) | |
| 5.1 | ArithmeticTensorPrices §3.1; NoPatchRuleByDiagonalization §3.2 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.2; ArithmeticTensorPricesPartII §8.1 | yes | yes: the bounds −Lw ≤ e ≤ (H+M)w, widths 1000(K+1)w and 1000w | |
| 5.4 | NoPatchRuleByDiagonalization §§1.1 and 3.2 | yes | yes: dyadic expansion in ℝ; PR_φ | |
| 5.4 | ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1 | yes | yes: input (b) "with integer errors in place of Gaussian-integer ones", route step 1 | |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes: (f) masks | |

Cited outside needs lines and resolved too: NoPatchRuleByDiagonalization §§5.1, 5.2 (5.2 names Part VI as the route of the input); PlanarPricesInPositiveCharacteristic §§3.1, 3.2; AlmostPeriodicityAndBohrSets §5.3 (route step 2 cites the multiplicative Mathlib lemma); SymbolicMethodAndCombinatorialClasses §6.1.

**The two supplier additions.** Both suppliers are on main; each unit stands at the end of its layer with the next free id (5.6 after 5.5, before Layer 6; 6.5 after 6.4, before the layer's Dependencies), in the form of the layer's last unit, with a needs line, no record line, no gap and no source line (each derives its statement in its own proof paragraph). Neither is special to this roadmap: 5.6 is stated for any commutative group with a finite set F of subset products, 6.5 over ℤ with the triangulation corollary of 6.1. `additions/noncrossing-split.lean` is one whole declaration; appended to the supplier's `Suggested.lean` on a copy it elaborates (exit 0, `sorry` warnings only), and its hypotheses are those of the unit (`Polygon.Crosses` of the supplier is the same interleaving pattern). AlmostPeriodicityAndBohrSets states only headline theorems in Lean, so 5.6 rightly has none.

**Dependency check.** `depcheck: 80 roadmaps, 297 edges, 0 problem(s)`: no UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order.

**Section check.** `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED block); the citations of the five roadmaps not on main were read against the heads of the pull requests that add them.

**Duplication audit.** By object, against the pinned libraries, main and the open roadmaps: networks, grafting, decoders, mixing spaces, webs, spots, straightening and clipping are stated nowhere else. PlanarPricesInPositiveCharacteristic §2.3 owns polygons, thinness and the statements (a)–(f) with a route outline; this roadmap cites it and writes the routes, and its own polygons are the more general ones over mixing spaces (4.2, Comparison). ArithmeticTensorPricesPartII §8.1 states input (b) with a locator only and NoPatchRuleByDiagonalization §5.2 names this part as its route; 5.4(b) is that statement with M explicit, cited to its owner. Signed digits, the area calculus, joins, the patch rule and closeness are cited, not restated. No id cited here is dropped by an open pull request, and no other pull request changes this roadmap.

Overlap check: read PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, ArithmeticTensorPricesPartII, ArithmeticTensorPrices; shared objects: polygons, thinness and §2.3(a)–(f) — owner PlanarPricesInPositiveCharacteristic (routes written here); the patch rule, pieces, port maps, flows — owner NoPatchRuleByDiagonalization; the statement "crossing rule implies patch rule" — owner ArithmeticTensorPricesPartII §8.1(b) (route and explicit form here); the two-error crossing rule and closeness — owner ArithmeticTensorPrices.

**Completeness.** Every section has its hypotheses, a locator (or "written here"), a needs line, a route and Checks that can fail; every layer ends with Examples and Dependencies; no process words, pull-request numbers, dates, LaTeX delimiters, gaps or machine paths in the README, the Lean file, the manifest or the additions. `metadata.toml`: `math.CO`, `core = true`, right for a combinatorial roadmap. The manifest records the one cited work under the key its sibling roadmaps use.

**Organisation.** The nine library files and the fifteen sections do not correspond one to one (five files carry two sections each; 2.1 draws on two files; 1.1(a), 2.4(e), 5.4(c), (d) are the roadmap's own), and the five layers group them by subject. The order is forced by the needs lines: 2.2 ← 2.1, 2.3 ← 2.2, 2.4 ← 2.3, 3.1 and 3.2 ← 2.4, 4.1 ← 3.2, 4.2 ← 3.1, 3.2, 4.1, 4.3 ← 4.2, 4.4 ← 1.1, 4.2, 5.1 ← 4.4, 5.2 and 5.3 ← 5.1, 5.4 ← 5.2, 5.3.

Downstream use: the step of ArithmeticTensorPricesPartII §8.1(b) (5.4(b)), 9 clauses: the crossing rule with integer errors → 1.1, `CrossingRule`; M = 12000K + 3 and L, H > 2M → 5.4(b); all large w → Mathlib `Filter.atTop`; port map on a finite set with at most K vertices → NoPatchRuleByDiagonalization §2.1, `PortMap`; rules small at width w → NoPatchRuleByDiagonalization §3.2, `LocalRule.Small`; s ≥ 1 distinct stubs as legs → §3.2; pieces for s legs → §3.2, `Piece`; the bounds on exponents and widths → 5.3, `Piece.MeetsBounds`, ArithmeticTensorPricesPartII §8.1; the expansion in ℝ at every x ∈ (ℕ²)^s → NoPatchRuleByDiagonalization §1.1, `ExpandsByPieces`. Written in Lean and elaborated; its conclusion is the body of the supplier's `PatchRule` in the dyadic reading with M fixed.

Downstream use: thinness of a small polygon without fat crossings (PlanarPricesInPositiveCharacteristic §2.3(c); 4.2(b) with 2.4(e)), 6 clauses: polygon with N sites, width w, s terminals → 4.2, `Polygon`; small with constant C → 4.2, `Polygon.Small`; 0 < s ≤ N, N²k ≤ w, (2C+100)w + 2 ≤ 2^(35w) → 4.2(b); no two fat strands cross → 3.2 `Noncrossing`, 4.1 `Polygon.Fat`; thin at depth 100w → PlanarPricesInPositiveCharacteristic §2.3, `IsThin`; pieces → NoPatchRuleByDiagonalization §3.2. Written in Lean and elaborated.

Downstream use: the comparison of the two forms of the crossing rule (1.1(a)), 3 clauses: the rule on labels → 1.1; the rule on words with Gaussian-integer errors → ArithmeticTensorPrices §§3.1, 5.1, `TwoErrorCrossingRule`, `IsPClose`; the equivalence → 1.1(a). Written in Lean and elaborated.

The Summary names its end goals and the chain to them in its first paragraph, as the filed text gives them.

Source independence: 21 passages compared with 1 source (the fifteen locators and six docstrings of the library: the module texts of PatchCrossing, PatchSpec and PatchLocal, and those of Term, Spanned and Thin.expand), none shared beyond formulas and names of at most four words; largest share OAI26lib, 15 of 15 section locators; contents compared with the file list of its folder Diagonal: independent (no one-to-one map of sections or layers to files, order forced by the needs lines).

Research link: 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026) accompanying its Math Release preprints; through it the roadmap serves the statements on divisor classes of surfaces over finite fields and on rank and Ш named in the Summary. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and notion is carried by the OpenAI collection (openai/math, folder lean/OAI, Tensor/Diagonal; unrefereed, verified by reading the files), which meets the tests of published mathematics, personal mathematics and importance. Field: combinatorics of planar networks and tensor contractions, mathematics. No cited manuscript or repository is the pull request author's.

Filed text: 14 sections compared, with the scope paragraph, the conventions and "Why it matters" (board issue 40782); departures: none. Section by section: §1 → 1.1 (reworded: "term at width w" for the filed "square term", the name ArithmeticTensorPrices gives the term without exponent; the filed comparison is stated as the equivalence (a)); §2 → 2.1 and 2.2; §3 → 2.3; §4 → 2.4 (reworded: "decodable" for the filed "thin along l", "thin" being kept for the notion of PlanarPricesInPositiveCharacteristic); §5 → 3.1; §6 → 3.2; §7 → 4.1; §8 → 4.2; §9 → 4.3; §10 → 4.4; §11 → 5.1 (reworded: "close" for "almost"); §12 → 5.2; §13 → 5.3; §14 → 5.4, with the filed remark on all L, H and legs that are darts stated as (c). Statuses are carried ("proved there by the declarations named … route written here in full"). Filed citations follow their texts to the present names: Part I §§1, 4, 6, 12 → NoPatchRuleByDiagonalization §§1.1, 2.1, 3.2, 5.1–5.2; Part II §§1, 2 → §§1.1–1.3, 2.3, 2.6; PlanarPricesInPositiveCharacteristic §2(a) → §§2.3 and 3.2; BooleanCircuitsAndBitArithmetic §4(d)(i) → §4.4(i); the two filed additions are the units 5.6 and 6.5, placed at the end of their layers. Beyond the filed text and checked as the rest: 1.1(a) as an equivalence, 2.1 as a section, 2.4(e), 5.4(d), the comparisons with `TauCeti.NestedOrDisjoint` and with the polygons of PlanarPricesInPositiveCharacteristic, and further Checks.

## Not verifiable

- The head of the open pull request on SymbolicMethodAndCombinatorialClasses reported to add a §6.5 (C03): the index of open roadmaps available to me does not list it, so I read neither its text nor its numbering.
- The Checks reported as run on random data (4.1: 37,427 compatible pairs and 2,000 webs) cannot be reproduced without the seed; the statements they test, 4.1(d) and (e), were checked by hand above and against `thin_cut_bound` and `energy_le`.
- The library was read as text; nothing of it was built.
- Ownership against the open pull requests was checked with the search over all open roadmaps and by reading the five closest; the other open roadmaps were not read in full.
- Automatic checks set aside as false positives: the listing of `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated` as found nowhere (it is the `to_additive` form of the Mathlib lemma opened above), and of seven names of this roadmap's own (declared in `Suggested.lean`); the listing of AlmostPeriodicityAndBohrSets §5.6 as missing on main (it is this package's addition).

## Source issues

- none

## For the human reviewers

- Licence: `Label`, `Term`, `Term.contract`, `CrossingRule` and `Noncrossing` in `Suggested.lean` agree in name, binders and statement with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (PatchCrossing.lean, PatchCut.lean); Apache-2.0.
- Licence: the repository's LICENSE has the copyright placeholder unfilled, and `sources.toml` records the publisher's repository under the class `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "359741a0df7425a2b9c8e412932c9d44aac96479", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
