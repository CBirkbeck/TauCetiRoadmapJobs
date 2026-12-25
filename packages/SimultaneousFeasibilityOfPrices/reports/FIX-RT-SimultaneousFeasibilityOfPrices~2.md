# FIX-RT-SimultaneousFeasibilityOfPrices~2: repair of red-team round 2

Both passes (RT-SimultaneousFeasibilityOfPrices~2a and ~2b) accepted the roadmap and raised no finding (no R or F item). They listed two small corrections and five format notes. All of them are applied except the two notes on the second adder of ConvexAnalysisAndDuality §1.5, which ask for no edit. None is disputed. Each item has a section of its own below, so that the record is complete, and the overlapping pair is settled once. Only `README.md` changed (10 lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the unit under `additions/` are unchanged.

## RT-SimultaneousFeasibilityOfPrices~2a/C01 (small correction) — applied

4.17(b): |E f| ≤ r was credited to `Finset.abs_expect_le` alone, which at the pin states |𝔼 f| ≤ 𝔼 |f|. Now: "`Finset.abs_expect_le`, the triangle inequality for averages, with `Finset.expect_le`, the bound of an average over a nonempty index set by a bound of its terms". `Finset.expect_le` takes `s.Nonempty` and `∀ x ∈ s, f x ≤ a`.

Same pattern, also fixed in that paragraph: "with `Finset.card_mul_expect` for n·E = Σ" added to `Finset.sum_range_sub`, and "with the equal weights 1/#ι" to `Convex.sum_mem`. Both names checked at the pin and added to 4.17's `*Needs:*` line and `### From Mathlib`. The other attributions (2.8(c), 1.1, 1.5, 4.14) state what they are cited for.

## RT-SimultaneousFeasibilityOfPrices~2b/C01 (small correction) — applied

1.2(b): "a fork fits when its children do" now goes on "and its depth is that of its children, 1 + max_j depth(a_j)". `Catalog.Fork.depth` and `Catalog.Fork.depth_child` added to 1.2's Locators. Checked against OAI26lib Gems/Token.lean (OAI26lib lines 166 and 171). The Junk-values convention (empty maximum 0) and the Check of 1.2 (children of a fork without arguments have depth 1) agree.

## RT-SimultaneousFeasibilityOfPrices~2a/N02 (format note) — applied

Check of 1.7: "rates on seeds" → "rates on the offered slots (seeds and auxiliaries)". The third clause of Blanket covers offer(a) for every slot a of C; the offer map sends key(k) to key(seed k) and aux(a) to aux(a).

## RT-SimultaneousFeasibilityOfPrices~2b/N01 (format note) — applied

1.6 added to the `*Needs:*` lines and Dependencies paragraphs of 4.17 (Σ_v wt(v) ≤ l, |S| ≤ M^5 and ask) and 5.20 (wt ≥ 0 and Σ_v wt(v) ≤ l). 1.6 needs only 1.1, 1.4 and 1.5, so no cycle arises.

## RT-SimultaneousFeasibilityOfPrices~2b/N02 (format note) — applied

4.17(c): "its pools have at most 2T trades" → "each of its three slot lists (slow jobs, fast jobs, sales) has at most 2T trades". In OAI26lib Inv/Game/Basket.lean `pools` is the union of the three lists; Inv/Game/Play.lean bounds each list by 2T (OAI26lib lines 34–37).

## RT-SimultaneousFeasibilityOfPrices~2a/N01, RT-SimultaneousFeasibilityOfPrices~2b/N03 (format note) — not actionable in this package: it concerns which of two adders of ConvexAnalysisAndDuality §1.5 merges first, which no file of this package decides

No edit. Confirmed: this package and SimultaneousFeasibilityOfPricesPartII (its open pull request and its board package) both add ConvexAnalysisAndDuality §1.5. Under the rule on two adders of one id, whichever merges second renumbers its addition and its citations. Round 1 settled the same remark the same way; neither note re-raises it.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(b) fork depth | n = 0; arguments of depth J; wrong variant "depth of a fork = max of its arguments' depths" | n = 0: 1 + max ∅ = 1 = depth of each child. Arguments of depth J: fork depth J + 1, children J + 1, both not good. Under the variant the fork has depth J and is good while its children (J + 1) are not | 2.8(d) "child(f, b) good iff f good" holds: Fits_M and depth agree between f and its children. The definition excludes the variant | definition made explicit |
| 2.8(d) recomputed | seed arguments, depth 0 | fork depth 1 = child depth 1 ≤ J; Fits_M of the child is Fits_M of f | holds | none |
| 1.7 Check (empty set of tickets) | zero table; an auxiliary a with rate(a) = 1 | rate_0 = 0 on key(seed k) and aux(a); the third clause of Blanket fails at aux(a) since 1 > 1/M | the old wording ("seeds") left out the auxiliary; the new wording covers it | reworded |
| 4.17(b) bound of an average | f = (r, −r); f ≡ r; nonempty two-element set | 𝔼 f = 0 and |0| ≤ 𝔼|f| = r ≤ r; |𝔼 f| = r ≤ r. The chain |𝔼 f| ≤ 𝔼|f| ≤ r uses `Finset.expect_le` with nonemptiness | holds | attribution completed |
| 4.17(b) telescoping | n = 3, f(i) = i²; n = 0 | Σ_{i<3}(2i + 1) = 1 + 3 + 5 = 9 = f(3) − f(0); n·𝔼 = 3·3 = 9. n = 0: 0·0 = 0 = f(0) − f(0) | holds | attribution completed |
| 4.17(b) average in a convex set | segment [(0,0), (2,0)], two points; ι empty | weights 1/2 and 1/2 give (1, 0), in the segment. Empty ι: weights sum to 0 ≠ 1, excluded by nonemptiness | holds | attribution completed |
| 4.17(c) slot lists | count = T split (T, 0, 0); count = 2T split (T, T/2, T/2) | each list size ≤ count ≤ 2T: T ≤ 2T; T, T/2, T/2 ≤ 2T | holds | reworded |
| Needs 4.17 ← 1.6, 5.20 ← 1.6 | section graph | 1.6 ← 1.1, 1.4, 1.5; none of these needs 4.x or 5.x | acyclic; section check 0 findings | Needs and Dependencies |

## Checks

- **Elaboration** of `packages/SimultaneousFeasibilityOfPrices/Suggested.lean` (`lake env lean`, from the content checkout): exit 0. The only output is two warnings, "declaration uses `sorry`", at lines 85 and 103 (`Shape.card_cell_le_of_injective` and `card_colour_le_of_injective`). The file is unchanged this round.
- **Signatures**: `#check @Shape`, `@Shape.card_cell_le_of_injective`, `@colourProj` and `@card_colour_le_of_injective` were elaborated together in one scratch copy of the file. Each type agrees with its README statement: `1 < m` and `f : α.Sig →ₗ[C → ℤ] β.Sig` in 1.1(b); `[∀ c, Zero (A c)] [∀ c, Finite (A c)] [∀ c, Nontrivial (A c)]`, `Finite S`, `Finite S'`, injectivity and commutation with `colourProj` in 1.1(f). No binder lost, nothing changed.
- **Dependency check**: `depcheck: 131 roadmaps, 623 edges, 0 problem(s)` (no UPWARD, no CYCLE line).
- **Section check**: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)` / `sections: 0 finding(s) against 3c02f963a427 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Citations** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere. The two Mathlib names added this round, `Finset.expect_le` and `Finset.card_mul_expect`, were checked by hand at the pinned Mathlib: `Finset.expect_le` in Mathlib/Algebra/Order/BigOperators/Expect.lean and `Finset.card_mul_expect` in Mathlib/Algebra/BigOperators/Expect.lean.

## For the maintainer

- No name that other roadmaps cite has changed, and no section id has changed. No Lean declaration changed.
- The two adders of ConvexAnalysisAndDuality §1.5 (this package and SimultaneousFeasibilityOfPricesPartII) stand as before. Whichever merges second renumbers its addition and its citations.
- Ownership against open pull requests: this round adds no object.

## Beyond the filed text

- The depth of a fork stated explicitly in 1.2(b). The filed §7(a) already uses it ("a fork likewise"), and it follows OAI26lib `Catalog.Fork.depth`.
- The Mathlib names `Finset.expect_le` and `Finset.card_mul_expect` in 4.17(b) and its `*Needs:*` line.

## Doubts about the filed text

- Filed §17(c) says "its pools have ≤ 2T trades". In the source, `pools` is the union of the three lists, and the bound meant is the one on each list. The text now states it for each slot list; the meaning is unchanged.

## Filed text

| filed section | where in the roadmap | outcome |
| --- | --- | --- |
| §2 | 1.2 | reworded: (b) now states the depth of a fork, which the filed text leaves implicit; Locators extended |
| §7 | 1.7 | same statements; one Check reworded ("offered slots") |
| §17 | 4.17 | reworded: (c) "pools" → "each of its three slot lists"; (b) Mathlib attributions completed; the Needs line also lists 1.6 (§6) |
| §20 | 5.20 | same statements; the Needs line also lists 1.6 (§6) |
