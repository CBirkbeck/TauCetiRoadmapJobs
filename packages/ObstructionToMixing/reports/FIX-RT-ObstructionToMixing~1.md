# FIX-RT-ObstructionToMixing~1: repair of red-team round 1 (passes a and b)

Both reviews raise one finding, the same one: the filed bounds on the capacities are not carried. It is applied once below, with the routes that use the bounds. The small corrections and format notes follow, one section each. All are applied except review b's C07, which is disputed, and review b's N01, which is applied differently.

## RT-ObstructionToMixing~1a/F01, RT-ObstructionToMixing~1b/F01 (P2) — applied

Change: 1.2 now opens with "The capacities satisfy w ≤ full_i ≤ spec for every hue i, and full_i ≤ marker for every non-fog hue i". Its route gains "w ≤ 47w ≤ n^20·w = marker ≤ spec, since 47 ≤ n^20 for n ≥ 2^40", and its Locators gain full_lo, full_hi and full_mark.

Evidence. The finding holds. Filed §2 (`packages/ObstructionToMixing/filed.md`, the §2 paragraph) says "so w ≤ full ≤ spec and full ≤ marker off fog". Before this change no sentence of the README stated either bound: a grep for `full_i ≤`, `≤ marker` and `≤ spec` found only the uses. OAI26lib Geo/Shape.lean at 25d68c0, fetched from raw.githubusercontent, has `full_lo (i) : p.w ≤ p.full i`, `full_hi (i) : p.full i ≤ p.spec` and `full_mark {i} (hi : i ≠ fog) : p.full i ≤ p.marker` (the three declarations right after the definition of `full`). Computed: red w = n^100; blue 47·n^100 ≤ n^120 because n^20 ≥ 2^800 ≥ 47; mark marker = n^120 ≤ n^140; fog spec. The bound by marker fails at fog, since spec = n^140 > n^120 = marker, so it is stated for non-fog hues only, as filed.

Pattern. These routes used the bounds without a citation, and each now names 1.2 at the step:
- 1.3(c): Σ n_i ≤ 4·spec in "8·log 2·N^(−60)";
- 1.5(c): "k ≤ full_i ≤ marker by 1.2", for a non-fog move;
- 2.10(a): "★full_i ≤ ★N^140 by transfer of full_i ≤ spec (1.2)";
- 3.13(c): "bit ≤ full_i ≤ spec";
- 5.24: boards embed in counts ≤ spec.

1.2(a) (k ≤ spec) and the bits sentence of 1.2 rest on the new sentence directly. 2.10 did not list 1.2, so its *Needs:* line and its Dependencies sentence gain it. 3.13 gains it too (also review b's C05).

## RT-ObstructionToMixing~1a/C01, RT-ObstructionToMixing~1b/C03 (small correction) — applied

Change: `RegisterTurn.extraSize` and `OneBitRise.extraDepth` are deleted from `Suggested.lean`, and their names are removed from the "Lean:" line of 3.16. The README keeps extra, depth and capacity in prose (3.16).

Evidence: in the elaborated file, no other declaration mentions either name. `#check` on the remaining 80 declarations gives types identical to the 80 matching entries of the earlier signatures (compared mechanically). A search of main and the open heads finds neither name in any other roadmap.

## RT-ObstructionToMixing~1a/C02, RT-ObstructionToMixing~1b/C06 (small correction) — applied

Change (Scope, last paragraph): "Theorem 12.9 and Lemma 12.12 are statements … about exact lengths …, and 2.12 is the collection's statement" → the lemma concerns exact lengths and 2.12 takes its place; the theorem, proved through it, concerns boxes, a mass unit and primitive stacks, and its counterpart is the third part's goal.

Evidence. In OAI26TSF, Theorem 12.9 (OAI26TSF lines 16847–16879, pp. 338–339) is a standard rule giving boxes, a mass unit and a list of primitive stacks, with the conclusion that some graph and primitive violate the graph inequality. §12.4 (line 16886) proves it through the diagram of Lemma 12.12 (line 16908, p. 340), which is the statement about a rational-linear abelian category with a faithful length. The filed Known sources say the collection's counterpart of Theorem 12.9 is the goal of the third part, and filed §12 says the cube replaces Lemma 12.12. The new sentence names the third part by pointing to Downstream consumers, not by its roadmap name, so no supplier edge is read from Scope.

## RT-ObstructionToMixing~1a/C03, RT-ObstructionToMixing~1b/C01 (small correction) — applied

Change (0.28 and Scope and ownership): "of SimultaneousArithmeticRealization §§1.1(a) and 1.3, which state them for that family" → "that SimultaneousArithmeticRealization plans", in both places. The homonym line of the Conventions gives no section numbers and stays.

Evidence: both reviews report that roadmap with no accepted design, no package and no open pull request, and the open-pull-request list and main do not contain it. So no text carries those ids, and the present tense "state" was not borne out.

## RT-ObstructionToMixing~1a/N01 (format note) — applied

Change: the docstring of `GlyphTriple.IsOrthogonal`, "agree at an even number of coordinates other than three", now reads "agree at no coordinate or at exactly two". The body (`agreement = 0 ∨ agreement = 2`) is unchanged.

## RT-ObstructionToMixing~1b/C02 (small correction) — applied

Change (Conventions): "s, e or d never used for anything else" → in every estimate d is n^200 and a power of s a power of exp(−n^40); s also names a shape, board or scene, and e names erase_i s, the packing tolerance (0.29, 2.12(a)) and the extra register (3.16).

Evidence: the review's instances are right. Its list also missed s, which names a shape, board or scene throughout 1.2–2.11 and 5.24–5.27 ("a move s → t"). The reviewer's second option, restricting the sentence, changes one sentence. Renaming e in 0.29 and 2.12(a) would have departed from filed §12 ("r, e ∈ R_G"), so it was not done. The widths and tolerances of 1.7 are still ρ and η.

## RT-ObstructionToMixing~1b/C04 (small correction) — applied

Change (1.7(a)): "freq(∃b, P_b) ≤ Σ_b freq(P_b)" → "for b in a finite set B, freq(∃b ∈ B, P_b) ≤ Σ_(b∈B) freq(P_b)".

Evidence: Mathlib `Finset.dens_biUnion_le` and `Finset.dens_biUnion`, which the clause cites, take a `Finset` of indices. For B empty, both sides are 0.

## RT-ObstructionToMixing~1b/C05 (small correction) — applied

Change: *Needs:* lines and Dependencies sentences gain 1.2 (in 1.6 and 3.13) and 3.14 (in 3.17 and 4.21), as asked. The same omission was repaired at 1.4 (+1.2), 3.14 (+1.5), 4.19 (+3.17), 4.20 (+1.2, 1.5, 3.13, 3.14, 3.17, 3.18), 4.21 (+3.13), 5.25 and 5.26 (+1.2), and 5.27 (+1.5, 3.17).

Evidence. Each listed use was confirmed in the section's statement or route:
- 1.6: finish and erase;
- 3.13: "a move … by 1 (1.2)";
- 3.17: bypass, K and T;
- 4.21: tests, K and side.

The pattern search scanned every section's statement and route for the notions of earlier sections (scratch tool, by notion word) and found:
- 1.4(c): erase_fog;
- 3.14: lanes(src);
- 4.19: Pass, and keepX through state;
- 4.20: bits, lanes, α, bypass, Pass, Designs;
- 4.21: "for a rise";
- 5.25: bits(blank);
- 5.26: bits(s);
- 5.27: lanes, Pass.

The scan's other hits are not uses. "count" in 1.7 is the grid count. signal in 2.10 and 2.12 is the skeleton's field. pair in 3.16 is the register pair. width(i) in 3.18 is 3.16's. "pair (i, a)" in 5.24 and "row of i" in 5.25 are plain words. write in 5.27 is the medium's (5.26). Every added id is earlier, so no cycle arises, and the Needs lines and Dependencies paragraphs agree id for id (checked mechanically).

## RT-ObstructionToMixing~1b/C07 (small correction) — disputed

The first Check of 2.30 stays, and no Check on (b) is added.

Evidence. 2.30 defines its own map T(n, f) and puts advance = eval∘T⁻¹∘single. 2.30(a) states the bijectivity of that T and the recursion for that advance, while HyperfiniteLengthCategoriesPartIII §5.20(a) states only that some legal family exists (its statement; the construction is in its route). The Check computes the first block column (I, F₀, F₁F₀) of 2.30's T⁻¹ and pins the order of composition f_1∘f_0. A T with the subdiagonal blocks placed above the diagonal, or advance read off a block row, would give F₀F₁ = [[1, 0], [0, 0]]. So it is the convention witness the adversarial pass asks for, on 2.30's own object, and it is true. A sanity check is deleted only when false. Legality in (n, f) has no computed value to test. The instance that needs (b), rides whose length and steps vary with (s, i), is already named in 2.30's sentence on where it belongs and in the route of 2.10(b). A Check that only restates them would test nothing.

## RT-ObstructionToMixing~1b/N01 (format note) — applied differently

Change: in References, "§11.3.1 (p. 317)" → "§11.3.1 (pp. 316–317)". The Locators of 3.16 keep "(§11.3.1, p. 317)".

Evidence: the heading of §11.3.1 stands on p. 316 (OAI26TSF line 15770; the running head of p. 317 follows at line 15775), and the sentence on reversing one axis at a time is on p. 317 (line 15776). The References entry locates the section, so it takes both pages. The Locators line of 3.16 locates that sentence, so p. 317 is exact there.

## RT-ObstructionToMixing~1b/N02 (format note) — applied

Change: the field docstring of `MixingStage.half`, "The number of phase positions", now reads "A natural number between `1` and `L`." This matches README 1.1, which gives half no other role.

## RT-ObstructionToMixing~1b/N03 (format note) — applied

Change (route of 1.7(c)): after "the integers of [l, u] are ⌈l⌉, …, ⌊u⌋", added "and Mathlib `Int.card_Icc` counts them as ⌊u⌋ + 1 − ⌈l⌉ truncated at 0". `Int.card_Icc` is added to the *Needs:* line and to the Mathlib contracts. Davenport's estimate (SieveMethodsAndPrimePatterns §0.11a) stays as filed.

Evidence: `Int.card_Icc : #(Icc a b) = (b + 1 - a).toNat`, Mathlib/Data/Int/Interval.lean line 99 at the pin. At l = −5/2 and u = 1/2 it gives 0 + 1 + 2 = 3 integers. At l = 0.3 and u = 0.4 it gives 0 + 1 − 1 = 0.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2, w ≤ full_i ≤ spec | each hue at n = 2^40 | red: n^100 ≤ n^100 ≤ n^140; blue: n^100 ≤ 47·n^100 ≤ n^140, since 47 ≤ n^40; mark: n^100 ≤ n^120 ≤ n^140; fog: n^100 ≤ n^140 = spec | true | stated |
| 1.2, full_i ≤ marker off fog | each non-fog hue; fog | red n^100 ≤ n^120; blue 47·n^100 ≤ n^120, since 47 ≤ 2^800 ≤ n^20; mark equality; fog: n^140 > n^120, false | true off fog only; the restriction is needed | stated off fog |
| 1.3(c) route, Σ n_i ≤ 4·spec | all counts full | Σ n_i ≤ 4·N^140; 2·path(4·N^140) = 8·log 2·N^140/N^200 = 8·log 2·N^(−60) | agrees | pointer to 1.2 |
| 1.5(c) route, k ≤ marker for a non-fog move | k = full_i − s_i, the largest move | k ≤ full_i ≤ marker = N^120; 2000·2·log 2/2.25 = 1232.3 ≤ 1233, as written | agrees | pointer to 1.2 |
| 2.10(a) route, ★full_i ≤ ★N^140 | fog, the largest capacity | full_fog = spec = N^140, so equality at fog; transfer of a standard inequality | agrees | pointer to 1.2; 1.2 on Needs |
| 3.13(c) route, cat + bit ≤ d | bit at its largest, full_i − 1 | cat + bit ≤ N^90 + N^140 ≤ N^200 | agrees | pointer to 1.2 |
| 5.24 route | four counts and four glyphs | (N^140 + 1)·4096 per hue; log₂ of the fourth power ≤ 4·(5600 + 1) + 48 = 22452 ≤ 40000 = log₂ A² at N = 2^40 | agrees | pointer to 1.2 |
| 1.7(a), ∃ over a finite set | B empty; B one point; disjoint P_b | ∅: 0 ≤ 0; one point: equality; disjoint: equality (`Finset.dens_biUnion`) | true; infinite B leaves the sum undefined, hence the hypothesis | stated for finite B |
| 1.7(c) route, `Int.card_Icc` | l = −5/2, u = 1/2; l = 0.3, u = 0.4; l = u = 2 | ⌈l⌉ = −2, ⌊u⌋ = 0, count 3, and u − l = 3 ∈ (2, 4]; ⌈l⌉ = 1, ⌊u⌋ = 0, count 0, and u − l = 0.1 ∈ (−0.9, 1.1]; count 1, length 0 | agrees with "differs by at most 1" | name added |
| Conventions, letters | every use of s, d, e from 1.1 on | d: only n^200 after 1.1 (1.1's envelope is a definition, not an estimate); s with an exponent: s^(−100000), s^300, s^500, s^90000, all exp(−n^40); e: erase_i s (routes of 1.3(d), 1.4(c), 1.6(c)), tolerance (0.29, 2.12(a)), extra register (3.16); e(p) and e^x | the restricted sentence holds | rewritten |
| Scope, Theorem 12.9 and Lemma 12.12 | OAI26TSF pp. 338–340 | 12.9: rule giving boxes, mass unit, primitive stacks, conclusion a graph-inequality violation; 12.12: ℚ-linear abelian category with faithful length; §12.4 proves 12.9 through 12.12 | as now described | rewritten |
| `Suggested.lean` after the deletions | elaboration; `#check` of 80 declarations | 7 `sorry` warnings (the 7 theorems), no error; 80 types identical to before | unchanged statements | two definitions deleted |

## Supplier citations of the changed sections

The *Needs:* lines of 1.4, 1.6, 1.7, 2.10, 3.13, 3.14, 3.17, 4.19–4.21 and 5.25–5.27 changed (own ids added, and `Int.card_Icc` in 1.7). Their citations of other roadmaps are unchanged; each was opened again:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main (heading "0.11a lattice-point counts by successive minima and by volume") | yes | Davenport's count in dimension 1 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | knots, bound, cover, gap, uniqueness |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer and ★ |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes, accepted board design | yes | legal elements |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes, accepted board design | yes | legality on internal types |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes, accepted board design | yes | closure rules |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | R_G and res |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted board design | yes | small types |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | residue sums |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | subobjects and dim |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | rank–nullity |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted board design | yes | joins |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted board design | yes | peeling |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted board design | yes | iterated composites, squares, costs |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main ("3.1 The sampling theorem") | yes | as both reviews found |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | unchanged Needs line |

## Checks

- Elaboration: `lake env lean packages/ObstructionToMixing/Suggested.lean`, run from the content checkout, exits 0. Its only messages are seven "declaration uses `sorry`" warnings, at lines 50, 185, 209, 237, 416, 423 and 482, one for each of the seven theorems. The file has 486 lines and 80 declarations.
- `#check @name` for all 80 declarations in one scratch file, elaborated once. Every type is identical to its entry in the earlier signatures (compared mechanically, whitespace normalised); the only differences are the two deleted definitions. No binder was lost, since the file has no `variable` and no `include`.
- Dependency check:

      depcheck: 154 roadmaps, 800 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
      sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README finds no missing Lean name. It lists the three length-category roadmaps as found nowhere: they exist as accepted board designs, as both reviews and the earlier repair recorded.

## For the maintainer

- Lean names deleted: `RegisterTurn.extraSize` and `OneBitRise.extraDepth`. No roadmap on main or at an open head mentions them. No other name changed.
- No section id changed, and no section was added or removed. `additions.json`, `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged. `Int.card_Icc` is a Mathlib declaration and needs no source entry.
- The *Needs:* lines of 4.20 and 5.27 are longer now. Every added id is an earlier section of this roadmap, so the schedule is unchanged and the dependency check keeps its edges.

## Beyond the filed text

- The route line proving the capacity bounds, and the pointers to 1.2 in five routes.
- Mathlib `Int.card_Icc` beside the filed Davenport citation in 1.7(c).
- The own ids added to the *Needs:* lines of review b's C05 and of its pattern search.
- The restricted letters sentence of the Conventions.
- The reworded Scope sentence on OAI26TSF Theorem 12.9 and Lemma 12.12.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §2 Hues and shapes | 1.2 | reworded; the filed bounds "w ≤ full ≤ spec and full ≤ marker off fog" are carried again, as "w ≤ full_i ≤ spec for every hue i, and full_i ≤ marker for every non-fog hue i", with a route line |
| §3 | 1.3 | same statement; the route of (c) cites 1.2 for n_i ≤ spec |
| §4 | 1.4 | same statement; *Needs:* gains 1.2 |
| §5 | 1.5 | same statement; the route of (c) cites 1.2 for k ≤ marker |
| §6 | 1.6 | same statement; *Needs:* gains 1.2 |
| §7 | 1.7 | reworded; in (a) the ∃ ranges over a finite set B, which the filed "freq(∃b P_b) ≤ Σ_b freq P_b" leaves implicit; in (c) `Int.card_Icc` is named beside SieveMethodsAndPrimePatterns §0.11a, which stays as filed |
| §10 | 2.10 | same statement; the route of (a) cites 1.2; *Needs:* gains 1.2 |
| §13 | 3.13 | same statement; the route of (c) cites 1.2; *Needs:* gains 1.2 |
| §14 | 3.14 | same statement; *Needs:* gains 1.5 |
| §16 | 3.16 | same statement; the "Lean:" line drops two deleted definitions |
| §17 | 3.17 | same statement; *Needs:* gains 3.14 |
| §19, §20, §21 | 4.19, 4.20, 4.21 | same statements; *Needs:* lines gain earlier own sections |
| §24 | 5.24 | same statement; the route cites 1.2 |
| §25, §26, §27 | 5.25, 5.26, 5.27 | same statements; *Needs:* lines gain earlier own sections |
| Owned elsewhere: SAR-I §1(a), §3 | 0.28; Scope | moved, as before; the sentence saying where 0.28 belongs no longer gives section numbers that no text of SimultaneousArithmeticRealization carries |
| Known sources (Theorem 12.9 compared in the third part) | Scope and ownership | reworded: Lemma 12.12 is what 2.12 replaces, and Theorem 12.9's counterpart is the third part's goal, as filed |

## Doubts about the filed text

None new.
