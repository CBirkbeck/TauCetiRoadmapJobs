<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42233#issuecomment-7951896272 -->
Review (claude) of b1d1dea

Verdict: accepted

**Source independence:** 27 passages compared with 1 source (the fifteen Locator paragraphs against the cited declarations, and twelve docstrings of the library against the README's definitions and routes), none shared (longest common run three words); largest share OAI26lib, 15 of 15 Locator paragraphs; contents compared with the module list of OAI26lib's folder: five layers against fourteen files, the order forced by the Needs lines of 2.2–2.4, 3.1–3.2, 4.1–4.4 and 5.1–5.4: independent.

**Research link:** The crossing rule is the four-terminal wire replacement that OpenAI (2026), OAI26lib, PatchCrossing.lean (module docstring) ties to approximate stabilizer rank and to coefficient lower bounds for arithmetic circuits; Final.lean uses the step proved here in the diagonal obstruction. Rests on the source and on the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math at commit 25d68c0, unrefereed, read file by file), which carries all three headlines and every central notion. Field: finite combinatorics of tensor networks, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: no finding. All fifteen sections were checked against the declarations of OAI26lib they cite, every cross-roadmap citation was resolved at the supplier's present head, and every numerical Check was recomputed; nothing false was found. The one finding of the previous round (the two supplier additions) is not re-raised: the README states no gap, the two units are written in full and were reviewed here as supplier additions, and the files the finding asked for belong to the package stage. There are two small corrections and two format notes, none blocking.

## C01 — Two changes add a section 6.5 to SymbolicMethodAndCombinatorialClasses.

This design plans "§6.5, a triangle on every pair that crosses no member of a non-crossing set" at the end of Layer 6 of SymbolicMethodAndCombinatorialClasses (the contract bullet under that supplier, and 3.2(a), route step 1, the route detail and the Dependencies of Layer 3). Open pull request 6060 adds `### 6.5 Two-row tableaux and Dyck words` to the same layer (its README, line 1323), a different subject. On main the layer ends at `### 6.4 Narayana numbers and peaks`. The second to merge renumbers its addition and its citations. Every citation here already carries the unit's title, so a reader is not misled meanwhile; nothing in 3.2 uses the tableaux section, so pull request 6060 is no dependency of this roadmap.

## C02 — Two roadmaps that are only planned are spoken of as if they stated something.

A reader who looks for them finds no text. The Summary (first paragraph) says "the statements that DivisorClassesOnSurfacesOverFiniteFields makes given named inputs", and the Downstream consumers say the failure of the crossing rule is "assembled by NoPatchRuleByDiagonalizationPartX" and "cites 1.1 … and 5.4(b)", and that the planar input "of DivisorClassesOnSurfacesOverFiniteFields" uses the statements of 5.4. DivisorClassesOnSurfacesOverFiniteFields is a filed target on the board with no design, and NoPatchRuleByDiagonalizationPartX is on main, in an open pull request, in the merge order and among the board's packages nowhere. NoPatchRuleByDiagonalization and NoPatchRuleByDiagonalizationPartII (open heads) write "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make" and "the later parts of this roadmap, planned as roadmaps of their own".

The smallest change: "the statements that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make", and "which the planned NoPatchRuleByDiagonalizationPartX is to assemble from 1.1 and 5.4(b)". The plan's `consumers` entry for NoPatchRuleByDiagonalizationPartX would say "planned" likewise.

## N01 — The Needs lines of 3.1 and 3.2 name a layer with a remark in parentheses.

"AlmostPeriodicityAndBohrSets Layer 5 (the section this roadmap adds at its end: the size of a dissociated set)" and its counterpart in 3.2 cite a whole layer where one section is used, and carry a remark inside a Needs paragraph. This is forced while the units are not in the suppliers; when the package writes the two additions, the lines would read `AlmostPeriodicityAndBohrSets §5.6` and `SymbolicMethodAndCombinatorialClasses §6.5` (or the ids the units then carry).

## N02 — The plan for the Lean file lists two statements that are not headlines.

The Conventions ("Formal statements") plan to state the potential identities 4.4(a) and the signed family 3.1(b) beside the headline theorems. 4.4(a) is an identity of natural numbers at four sites and 3.1(b) speaks of arbitrary finite sets and names no object of the roadmap; the acceptance file is for 5.4(b)–(d), 1.1(a), 5.2(c) and 4.2(b). The package would keep the two as README targets only. The same paragraph plans to restate some fourteen supplier notions as definitions; the package decides how few suffice.

## Verified sound

### Previous findings

| Previous remark | What stands now | Status |
|---|---|---|
| F01 (P2), the two supplier inputs have no installed section or packaged addition | No file changed. The README has no `gap:` token and no "must provide" line; the contracts carry each unit in full ("**Addition to Layer 5 (…), §5.6, a section this roadmap adds at the end of that layer, after §5.5: the size of a dissociated set (3.1).**" and "**Addition to Layer 6 (…), §6.5, …: a triangle on every pair that crosses no member of a non-crossing set (3.2).**"), and `design/plan.json` carries the same units in the suppliers' own form under `gaps`. | Not re-raised. The addition records and unit files are written by the package from the plan's two entries; a design holds its README, plan and manifest only. I reviewed the two units as supplier additions (below) and found them sound. The repair report's reasons 1–3 hold; its ids were rechecked on main (Layer 5 ends at §5.5, Layer 6 at §6.4, neither README mentions 5.6 or 6.5). |
| C01, two additions use §6.5 | "SymbolicMethodAndCombinatorialClasses §6.5 (a triangle on every pair that crosses no member of a non-crossing set), read as stated" (3.2, route step 1); likewise the route details of 3.1 and 3.2 and the Dependencies of Layer 3 | Repaired; the collision itself remains until one merges (C01 above). |

Pattern sweep of the repaired passages: every citation of either planned id in the README (3.1(a), 3.1 route detail, 3.2(a), 3.2 route step 1 and detail, Layer 3 Dependencies, the two contract bullets) carries its title. No other passage changed.

### The two supplier additions, reviewed as part of the work

- **AlmostPeriodicityAndBohrSets §5.6, the size of a dissociated set.** Statement: Δ finite and `MulDissociated`, F finite containing every subset product, then 2^#Δ ≤ #F. It follows from the definition I opened (`Mathlib/Combinatorics/Additive/Dissociation.lean`, `MulDissociated`: the product is injective on the finite subsets of s) and the count of subsets; the derivation is in the unit. Not in Mathlib (the file has no cardinality bound for a dissociated set; the only `card` statement is `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`), not in the pinned Tau Ceti (its "dissociated" files are about exchangeable arrays), not in the supplier (§5.2 has randomisation, the subgaussian bound and Rudin's inequality for characters). Stated in the supplier's generality (any commutative group), no record line, source cited by a locator this README gives (D/PatchCut.lean, dissociated_size). Checks recomputed: ℤ/4 largest dissociated size 2 ({1,2}, {2,3}); ℤ/8 largest size 3, six sets, {1,2,4} among them; no dissociated subset of ℤ/4 or ℤ/8 exceeds the bound.
- **SymbolicMethodAndCombinatorialClasses §6.5, a triangle on every pair that crosses no member of a non-crossing set.** §6.1 on main defines diagonals (i < j, j ≥ i + 2, not (0, N − 1)), crossing by interleaving endpoints and triangulations as maximal non-crossing sets; the unit's crossing agrees with it and the corollary uses exactly maximality. Route read step by step: correct, including the case i = a. Recomputed: 25,216 pairwise non-crossing sets of pairs in {0,…,6}, 164,992 admissible (a, b), 0 failures of the route's m; D = {(0,3)}, (0,5): m = 3 gives 0 crossings, m = 1 gives (1,5) crossing (0,3). Not stated in the supplier, Mathlib or Tau Ceti (`TauCeti/Combinatorics/ChordDiagram.lean` treats non-crossing matchings, not sets of pairs with shared endpoints).

### Source locators (all fifteen sampled sections; no locator is flagged unverified)

OAI26lib was read at commit 25d68c0, file by file (the manifest's fetched file and twelve further files of the same folder, read through the sources service; the manifest is unchanged). The files are Lean modules: no printed page exists and none is cited.

| Section | Declarations opened | Result |
|---|---|---|
| 1.1 | PatchCrossing: Label, Table, Term (u + v ≤ w), Term.contract, Term.Small, CrossingRule, NoCrossing | Index pattern t₁(x₁,i,b)·t₂(x₂,i,a)·t₃(x₃,j,a)·t₄(x₄,j,b), 0 < D, C ∈ ℕ after A, D and before "eventually w", r ≤ 2^(w/D), integer z: as written. |
| 2.1 | PatchNetwork: area_subst (hx : x = −y, hc : sum (y::c) = 0); DiskBasic: area_cons, area_append, area_cons_closed | As written. |
| 2.2 | PatchNetwork: Network, Legal, eval, Good (nodup, stub, disk, preconn), Joint, legs = l ++ t ++ r, good, small, eval_graft (label injective, range hypothesis, the two length hypotheses), good_rename, eval_rename, eval_ofFn, to_piece (length s, card ≤ 3s, any z); PatchLocal: card_states, abs_partition_le | As written. |
| 2.3 | PatchDecoder: Msg, Bdy, diag, Fits, Node.box, good (k ≤ 4), small, eval (constant length k, f injective), Decoder (width 3d + 2w, root in range diag, card V + 1 ≤ 2·length), leaf, fork, finish | As written. |
| 2.4 | splice, splice_append, splice_comm, Spanned, Thin, Thin.leaf, Thin.fork (Disjoint), exists_digits, Thin.expand (exponents e + k), spanned_of_small_family, thin_wide (0 < s, depth 2ws) | As written; "decodable" is the library's Thin, as the Locator says. |
| 3.1 | PatchCut: dissociated_size, signed_family ((b+d+2)·card T ≤ 2^d, m = 2^(b+d+2)), spanned_of_decomp | As written. |
| 3.2 | Noncrossing, Allowed (both patterns), Allowed.split (a + 1 < b; findGreatest of "m = a+1 or chord a m" below b), interval, mem_interval, interval_append, thin_noncrossing (0 < s ≤ N, chords end below N) | As written. |
| 4.1 | PatchPolygon: Space (mix_mix), prod, atom, family, Preserves, Local, SeparableAt, Separable, Edge (src ≤ tgt < N), Strand, Web, add, split, Tag, card_tag, rect, Fat, inc, band, potential, thin_cut_bound, energy_le, SeparableAt.trace, SeparableAt.mask | As written; (N·N)·(d·(N·N)) is the N²·λ·N² of (e). |
| 4.2 | terminal, Joint, Polygon, eval, Small (32w), energy, eval_bound (2^((2C)w)), interval_span, Small.thin | As written. |
| 4.3 | PatchInitial: hit, Web.link, few_hits, Web.links (16w), leg_bound, initial (Injective leg, no stub hypothesis, Polygon (4K) w s, Small K) | As written. |
| 4.4 | PatchUncross: Quad, cross, horiz, vert, horiz_inc, vert_inc, horiz_potential, vert_potential (strict inequalities only), drop, Spot, spot, floor, kernel, eval_test, resolved, contract, aux_card, weight_bound, new_web, child (k ≤ w, C + 4B + 4, energy + k) | As written; the closed forms are the README's own, as its Locator says. |
| 5.1 | PatchStraighten: Below, Above, strip, Almost, refl, mono, trans, scale, sum, Approx (1000w), of_thin, combine, Spot.approx (Cw + (Cw + (n+1)) ≤ prec; Bk + (d₁ + (n+1)) ≤ m) | As written. The library's k in scale and sum is a natural number; the README's integer k adds only the empty cases it explains. |
| 5.2 | eventually_exp, div_lower (0 < D ≤ w), depth_lemma (0 < J, N·N ≤ J; ∀ C A D before "eventually"), straighten | As written. |
| 5.3 | PatchFinish: clip (b + w + 2 ≤ m, inclusive −l ≤ e ≤ h), edge_expansion (0 < s ≤ 4K, M·w + 1 pieces), exact_expansion (12000·K·w + w + 2 ≤ M·w, 2^w + 2(Mw+1)); PatchSpec: Piece.Bounds | As written. |
| 5.4 | Keeps, mask, mask_small, mask_id, Legal, to_bdy, partition_mask, Piece.masked, Bounds.masked, CrossingImpliesPatch.assemblyStep (M := 12000·K + 3; the hypotheses 2M < L, 2M < H and the stub hypothesis are bound to `_` and unused); PatchSpec: CanExpand (count 2^(2w)), PatchRule, CrossingImpliesPatch; Flavor: Expands in the dyadic case; Final: NoCrossing.assemblyStep | As written, including the README's remark on what the proof does not use, which is what makes (c) follow by the same route. |

### Adversarial pass (values computed in this round)

| Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Check, one bit | all 16 bit quadruples | indicator − (ε·ε + [x₁=x₄][x₂=x₃]) = 0 at 16 of 16; the two contractions of widths (1,0) and (0,1) evaluate to the two summands | holds | none |
| 1.1 Check, sides | w = 1 | flattening rank of the crossing indicator: 4 across 12\|34 and 4 across 14\|23; a term of widths (u, v) has ranks ≤ 4^v and ≤ 4^u, so 4 ≤ 4^v and 4 ≤ 4^u force u, v ≥ 1 > w − 1 | holds | none |
| 1.1(a) and API | A = 0; C < 0 | empty family, z = indicator: residual 0 ≤ 1; height C < 0 at w ≥ 1 would need \|e\| ≤ Cw < 0 | holds | none |
| 2.1 substitution | a = ((1,0)), b = ((0,1)), c = ((0,1),(1,0)), x = (1,1); and a = b = (), c = ((1,0)), y = (0,1) | 3 + (−1) = 2 and right side 2; without closing: −1 against 0, y + Σc = (1,1) | holds; hypothesis needed | none |
| 2.2 Check, order of legs | the flow of the Check | vertex areas −1 and +1, total 0; area along (A0,B1,B2,A2) = 0; along (A0,A2,B1,B2) = 2 | holds | none |
| 2.3 counts | leaf; fork of two leaves; fork in general | 1 + 1 ≤ 2; 3 + 1 = 4 = 2·2; (2\|l\| − 1) + (2\|r\| − 1) + 1 + 1 = 2(\|l\| + \|r\|) | holds, attained | none |
| 2.3 Check, f not injective | Q = {a, b}, both ((0,0)), weights 1 | evaluation 2 against g(a) = 1 | Check true | none |
| 2.4(b) | n = 0; x = −2^n | g₀ = x; top digit ⌊−1⌋ = −1, others 0 | agrees with BooleanCircuitsAndBitArithmetic §4.4(i) | none |
| 3.1 margin and counting | b, d < 40; ℤ/4, ℤ/8 | 2^b(1 + 2^d) < 2^(b+d+2) at all 1600 pairs; largest dissociated sizes 2 and 3, 2² = 4, 2³ = 8 | holds | none |
| 3.1(c) route | rectangle identity at (splice(y,z), p_t) | left: φ(y,t)·π(splice(p_t,z)); right: π(splice(y,z))·π(p_t) | identity as used | none |
| 3.2 Comparison | all 45 × 45 pairs below 10 | "cross" and "half-open intervals nested or disjoint" never both true and never both false: 0 of 2025; [0,2), [2,4) disjoint, closed versions meet in {2} | holds | none |
| 3.2(a) through the §6.5 unit | all sets in {0,…,6} | 25,216 sets, 164,992 cases, 0 failures | holds | none |
| 4.1 Check, tags | bits at sites 0, 1; all four S | [x₀=x₁] at S = {0}, x = (0,0), y = (1,1): 0 against 1; with either tag fixed the identity holds at all 16 pairs for every S | holds | none |
| 4.1(d) route | a cutting edge with d_e ≥ k | src ∈ [a,b), tgt ≥ b: src = a or tgt = b, else a < src < b < tgt; tgt ∈ [a,b), src < a: tgt = a, else src < a < tgt < b | a or b is an end | none |
| 4.2 budget | C < 6, 1 ≤ w < 12 | (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w) in every case where the hypothesis holds; 302w ≤ 1000w | holds | none |
| 4.3 Check | one vertex, legs at ports 0, 1 | loops 4w + 4w, leg loop 4w, leg strand 2w + 2w: loads 14w and 2w ≤ 32w | holds | none |
| 4.4(a) | all quads with N ≤ 14 | 3,003 quads (= C(15,5)); both closed forms, both positivities, the three incidence sums and the inequality for k ≤ 5: 0 failures; N = 5: 12 − 8 = 4, 12 − 10 = 2 | holds | none |
| 4.4 Check, length potential | 0 < 1 < 3 < 5 | cross 7, horiz 3, vert 7: differences 4 and 0 | Check true | none |
| 5.1(a) | x = 1/4, z = 2; k < 0 | 1/2 is 1-close and not 2-close to 0; for k < 0, z ∈ 2^(−k)ℤ with \|z\| < 1 is 0 and a set of < 1 elements is empty | holds | none |
| 5.2(a), (b), Check | q(q+1) < 4^q; the three inequalities of step 2; K = 1 | 0 < 1, 2 < 4, 6 < 16, …; 2⌊w/2D⌋ ≤ ⌊w/D⌋, (2C+A+1)w ≤ Rk for w ≥ J, Bk + d₁ + Aw + 1 ≤ (B+A+2)w; h = 278,529 > 139,264; 2w + 2 ≤ 2^w from w = 3 | holds | none |
| 5.3(a) and Check | x = 5, f = (4, 3/4), l = h = 1, m = 6 | hi = 4 = 2·2, lo = 1 = 2^(−1)·2, 5 = 1 + 4; b + w + 2 = 6 ≤ 6 | holds | none |
| 5.3(b), (c) | widths and windows | 6ws + 2w ≤ 24Kw + 2w ≤ 1000(K+1)w; [−Lw, (−L+M)w] and [Hw, (H+M)w] miss the open window; 1000w·12K = 12000Kw | holds | none |
| 5.4 thresholds | K = 1; w ≥ 1 | 432,110 > 262,144 at w = 18; 456,116 ≤ 524,288 at w = 19 and the inequality holds for 19 ≤ w < 200; 12000Kw + w + 2 ≤ (12000K+3)w iff w + 2 ≤ 3w | holds | none |
| 5.4(c) at s = 0, K = 0 | the closed patch of weight −1; the empty set | −1 against a sum of 2^(e_j)·1; no leg exists at K = 0 | s ≥ 1 needed; K = 0 vacuous | none |

### Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c)

`Mathlib/Combinatorics/Additive/Dissociation.lean`: `MulDissociated` (with `AddDissociated` by `to_additive`), `Finset.mulSpan` (`Finset.addSpan`), `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` (whose additive form is the name cited in 3.1; it asks `DecidableEq` and `Fintype` of the group, as the contract says). `TauCeti/Order/NestedOrDisjoint.lean`: `TauCeti.NestedOrDisjoint a b` is a ≤ b ∨ b ≤ a ∨ Disjoint a b. No network, decoder, mixing space, web or crossing rule exists in either library.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 5.1, 5.4 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, symmetry, monotonicity, sum rule for P ≥ 1, real parts |
| 1.1, 4.4, 5.4 | ArithmeticTensorPrices §5.1 | main | yes | same contraction pattern, heights, C an integer chosen before w, Check D = 1 |
| 2.1, 2.3 | NoPatchRuleByDiagonalizationPartII §1.1 | open pull request 7944 | yes | (a) concatenation, (c) zeros |
| 2.2, 2.3 | NoPatchRuleByDiagonalizationPartII §1.2 | open pull request 7944 | yes | (a) stubs off the list, (b) boundary sums, finite V, duplicate-free stubs |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open pull request 7944 | yes | renaming; joins, (b) connectedness with nonempty pieces, (c) areas |
| 2.2 | NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6 | open pull request 7944 | yes | (c) of each, b ≥ 1; comparison only |
| 2.2, 2.3 | NoPatchRuleByDiagonalization §2.1 | open pull request 7807 | yes | flows exposed on any list of darts, disks, (a) |
| 2.2, 2.3, 4.3, 5.1, 5.3, 5.4 | NoPatchRuleByDiagonalization §3.2 | open pull request 7807 | yes | rules, smallness, partition functions at distinct stubs, pieces, PR_φ with L, H > 2M, s > 0, count 2^(2w) |
| 5.4 | NoPatchRuleByDiagonalization §1.1 | open pull request 7807 | yes | dyadic expansion as an identity in ℝ |
| 5.4 (Uses) | NoPatchRuleByDiagonalization §5.2 | open pull request 7807 | yes | names Part VI as the planned route of the input |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | open pull request 7729 | yes | (i), with d_m = ⌊z/2^m⌋ |
| 2.4, 4.2, 4.3, 4.4, 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | open pull request 7654 | yes | polygons, thinness at depth d with width 3d + 2w, (a), (b), (c), (e), (f) |
| 5.4 (Uses) | PlanarPricesInPositiveCharacteristic §§3.1 and 3.2 | open pull request 7654 | yes | comparison only |
| 5.3, 5.4 | ArithmeticTensorPricesPartII §8.1 | open pull request 6991 | yes | bounds of the pieces, input (b), route step 1 |
| 3.1 | AlmostPeriodicityAndBohrSets §5.6 (planned addition at the end of Layer 5) | Layer 5 on main ends at §5.5; the unit is in the contracts and the plan | yes, in the unit | reviewed above; written into the supplier by the package |
| 3.1 (Comparison) | AlmostPeriodicityAndBohrSets §5.3 | main | yes | comparison only |
| 3.2 | SymbolicMethodAndCombinatorialClasses §6.5 (planned addition at the end of Layer 6) | Layer 6 on main ends at §6.4; the unit is in the contracts and the plan | yes, in the unit | reviewed above; C01 |

No citation is upward: NoPatchRuleByDiagonalizationPartII lists this part among its planned consumers and needs nothing from it; the Needs lines of PlanarPricesInPositiveCharacteristic §2.3 and of ArithmeticTensorPricesPartII §8.1 name nothing of this roadmap.

Dependency check:

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
note: supplier NoPatchRuleByDiagonalizationPartII of NoPatchRuleByDiagonalizationPartVI is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartVI
depcheck: 80 roadmaps, 297 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 747c5775a850 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The seven unresolved lines of the earlier rounds are gone: NoPatchRuleByDiagonalizationPartII is now an open pull request.

### Duplication and ownership

Searched by object in the pinned libraries, on main and at the open heads: evaluation of networks along a list, grafting, boxes and decoders, mixing spaces, webs, tags, quads, approximation by pieces, clipping. None has another owner. The calculus of signed areas belongs to NoPatchRuleByDiagonalizationPartII §1.1 and 2.1 derives its one identity from it; the masks and the statements (a), (b), (c), (e), (f) on concrete polygons are stated by PlanarPricesInPositiveCharacteristic §2.3 with outlines, and this design writes their complete routes on the more general polygons over mixing spaces, saying so in 4.2 (Comparison), 4.3, 4.4 and 5.4 (Uses). No second copy of this roadmap exists on main.

Overlap check: read PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartII (its scope section: measures, prices, books, devices and thermal values; no object of this roadmap), ArithmeticTensorPrices and AlmostPeriodicityAndBohrSets; port maps, rules, pieces and the patch rule: NoPatchRuleByDiagonalization; signed areas, flows, joins, the disc criterion: NoPatchRuleByDiagonalizationPartII; concrete polygons, thinness and masks as statements: PlanarPricesInPositiveCharacteristic; the bounds of the pieces and input (b) as a statement: ArithmeticTensorPricesPartII; square terms, the two-error rule, P-closeness: ArithmeticTensorPrices; dissociated sets of characters: AlmostPeriodicityAndBohrSets; networks, decoders, mixing spaces, webs, straightening and the step itself: this roadmap. Nothing has two owners.

### Completeness, headlines and downstream use

Every section has its statement with hypotheses, a Locator, a Needs line, a route and Dependencies; every Check was evaluated and is true and discriminating (table above). The 4.1 Check on random webs (37,427 pairs, 2,000 webs) cannot be reproduced without its seed; (d) and (e) were instead checked through their routes. The order of the sections is forced by the Needs lines except that 1.1 stands first (only 4.4, 5.1, 5.2 and 5.4 need it) and that 4.3/4.4 and 5.2/5.3 are mutually independent; no layer is named after a source file and each layer groups two or three files' material by what the end theorem needs.

Lean: not available (this lane does not elaborate; say so in the report). A design has no `Suggested.lean`, so there was nothing to elaborate and no one-tactic probe to run; N02 is the only remark on the planned file. Headline theorems of the Summary: crossing implies patch (5.4(c), with (b) and (d)), straightening (5.2(c)), decoders without fat crossings (4.2(b) with 2.4(e)); each is a statement of a layer with the same hypotheses.

Downstream use: crossing implies patch (the filed target; ArithmeticTensorPricesPartII §8.1(b)), 7 clauses: CR → 1.1; M = 12000K + 3 → 5.4(b); patch with ≤ K vertices and rules small at width w → NoPatchRuleByDiagonalization §3.2; legs distinct stubs (darts) and Z at them → NoPatchRuleByDiagonalization §3.2 (2.2); "for all large w" → 5.2(a), 5.2(c), Mathlib `Filter.atTop`; pieces with the bounds → 5.3 and ArithmeticTensorPricesPartII §8.1; identity in ℝ at every x ∈ (ℕ²)^s → 5.3(c), 5.4(a) and NoPatchRuleByDiagonalization §1.1.

Downstream use: the statements of PlanarPricesInPositiveCharacteristic §2.3 used modulo m, 5 clauses: initial polygon and s ≤ 4K → 4.3; energy bound → 4.1(e); thinness without fat crossings → 4.2(b), 2.4(e) (through 3.1, 3.2 and the two additions); spots and children → 4.4(b), (c); masks → 5.4(a).

Downstream use: straightening, 4 clauses: polygon small with constant C, 1 ≤ s ≤ N → 4.2; CR at width ⌊w/J⌋ → 1.1; approximation (Aw, w) by pieces of width 1000w → 5.1; uniform threshold in w → 5.2(b), (c).

### Filed text

Compared with the filed text of board issue 40782, section by section.

| Filed section | In the design | Comparison |
|---|---|---|
| §1 | 1.1 | reworded ("term" for the filed "square term" with exponent); the converse comparison (a) is added |
| §2 | 2.1, 2.2 | reworded; the area calculus cited from NoPatchRuleByDiagonalizationPartII §§1.1–1.3, the comparison from its §§2.3, 2.6 |
| §3 | 2.3 | reworded |
| §4 | 2.4 | reworded; signed digits cited: BooleanCircuitsAndBitArithmetic §4.4(i), where the filed §4(d)(i) now is |
| §5 | 3.1, contract under AlmostPeriodicityAndBohrSets | reworded; the filed addition carried as the planned §5.6 |
| §6 | 3.2, contract under SymbolicMethodAndCombinatorialClasses | reworded; the filed addition carried as the planned §6.5 |
| §7 | 4.1 | reworded |
| §8 | 4.2 | reworded |
| §9 | 4.3 | reworded |
| §10 | 4.4 | reworded |
| §11 | Conventions, 5.1 | reworded ("close" for "almost") |
| §12 | 5.2 | reworded |
| §13 | 5.3 | reworded |
| §14 | 5.4 | reworded; filed (b) kept, its stated generality numbered (c), (d) added; the filed PP §2(a) follows that text to PlanarPricesInPositiveCharacteristic §§2.3 and 3.2 |

Every section keeps its status (route complete, proved in the named development at the locator, which I opened for each). The end goal of the filed "Why it matters" is the Summary's first paragraph (C02 on its tense).

Filed text: 14 sections compared; departures: none.

## Beyond the filed text

The equivalence 1.1(a) and the form 5.4(d); 2.1 as a separate target; renaming 2.2(b); 2.4(e), decodable implies thin; the half-open interval comparison of 3.2; the Comparison of 4.2 with the concrete polygons; 5.4(c) as a numbered statement; further Checks. Each was checked above and is true.

## Not verifiable

- Elaboration and the one-tactic probe: the design has no Lean file.
- OAI26lib was read as text; nothing was built, and its import closure was not replayed.
- The random-web counts of the Check of 4.1 (no seed is given).

Automatic checks set aside as false positives: the lead that AlmostPeriodicityAndBohrSets has no §5.6 (it is this design's planned addition, reviewed above); the lead that `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated` occurs nowhere (it is generated by `to_additive` from the declaration opened above); the lead that pull request 6060 must merge first because it defines SymbolicMethodAndCombinatorialClasses §6.5 (its §6.5 is another section; see C01).

Source independence: 27 passages compared with 1 source (the fifteen Locator paragraphs against the cited declarations, and twelve docstrings of the library against the README's definitions and routes), none shared (longest common run three words); largest share OAI26lib, 15 of 15 Locator paragraphs; contents compared with the module list of OAI26lib's folder: five layers against fourteen files, the order forced by the Needs lines of 2.2–2.4, 3.1–3.2, 4.1–4.4 and 5.1–5.4: independent.

Research link: The crossing rule is the four-terminal wire replacement that OpenAI (2026), OAI26lib, PatchCrossing.lean (module docstring) ties to approximate stabilizer rank and to coefficient lower bounds for arithmetic circuits; Final.lean uses the step proved here in the diagonal obstruction. Rests on the source and on the README's Downstream consumers.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math at commit 25d68c0, unrefereed, read file by file), which carries all three headlines and every central notion. Field: finite combinatorics of tensor networks, mathematics. No cited author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- OAI26lib is machine-written and unrefereed (its repository says so; Apache-2.0). Its statements were compared as text with the design; its proofs were not built here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b1d1dea6f1707cee3c393110c0be859eb13a0117", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVI~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
