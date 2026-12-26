# Repair of red-team round 2 on GlobalAndLocalRegistersPartIII

Pass a (RT-GlobalAndLocalRegistersPartIII~2a, needs changes) raised one finding (F01, P2), two small corrections and two format notes. Pass b (RT-GlobalAndLocalRegistersPartIII~2b, accepted) raised three small corrections and one format note. The two C02 items are the same remark, so they are settled once below. The finding is applied. Every small correction and format note is applied, one of them in a different form. No statement of a section changed: the repairs are in the Summary, the `Suggested.lean` docstring, the Conventions, a route's clause letter, a Check's pointer, four *Needs:* lines and the supplier contracts.

## RT-GlobalAndLocalRegistersPartIII~2a/F01 (P2) — applied

Change: Summary, *Shifts*: "if t ≤ u shifted by a moderate d ≥ 0, then price(t) ≤ …" → "for good tests t and u on x with t ≤ u shifted by a moderate d ≥ 0, price(t) ≤ price(u) + res(d)·rate(x)". `Suggested.lean` docstring, third item: "and `t ≤ u` shifted by …" → "and, for good tests `t` and `u` on `x`, `t ≤ u` shifted by …".

Evidence: 4.15(d) asks that both t and u be good. So does the library's Song.tiny, from whose proof (d) is read: `theorem tiny (h : t.Good) (k : u.Good) …` (OAI26lib FP/Tempo.lean, line 58 of the extraction). The Summary must state what the layers state, with the same hypotheses. I rechecked the reviewer's witness. Take starts 0, t = ex(1, id), u = ex(Γ, id) and d = 0. Then u is additive and exact, so it is clear, but it is bounded by Γ and by no moderate number, so it is not good. t ≤ u holds, since a read at depth Γ ≥ 1 determines id at depth 1. On the window, the scene of play(u) lies above scene(step Γ). By 2.5(a) with err = 1/M, the fare there is at least Γ times the rate reader, minus 1. When rate_ω(x) > 0 this evaluation is not moderate, so gross_ω(u) = res(…) = 0 is the junk value and price_ω(u) = 0. The old bullet would then assert rate_ω(x) ≤ 0.

Pattern: I checked every other place that restates a headline against its layer clause. The other three Summary bullets carry every hypothesis of 2.7(b), 2.8(d)–(e), 4.15(b), 4.16(a) and 4.16(d)–(e). So do docstring items 1, 2, 4 and 5. The Checks of 4.15 already take both tests good.

## RT-GlobalAndLocalRegistersPartIII~2a/C01 (small correction) — applied differently

Change: Summary: "a test on it is *good* if it is additive, qualified and bounded by a moderate number" → "a test on a bed is *good* if the bed is ready and the test is additive, qualified and bounded by a moderate number".

Evidence: 4.14(a) defines good as "x is ready, t is clear and t is bounded by a moderate H". The review's wording, "A test on a ready bed is *good* if …", restricts the definition to ready beds. It leaves a test on a bed that is not ready undefined instead of not good. Making readiness one of the conditions matches 4.14(a) clause by clause. The Shifts bullet ("a good test t on a bed x") now carries readiness through "good".

## RT-GlobalAndLocalRegistersPartIII~2a/C02, RT-GlobalAndLocalRegistersPartIII~2b/C02 (small correction) — applied

Change: third Check of 1.4: "since the block with starts 0 and no test is clamped by 0 (GlobalAndLocalRegisters §1.3, Checks)" → "since the block with starts 0 and no test is clamped by 0, so that its quote is bounded by 0·M^20 (GlobalAndLocalRegisters §1.3(b), at d = 0)".

Evidence: at the open head e7d3cee, GlobalAndLocalRegisters §1.3(b) bounds the absolute value of quote(u)(w) by d·M^20 at every world. Here d is the largest of 0, the absolute values of the starts of u and the depths of the reads of its test. Its route takes this bound from Blanket. The query (single(s), none, starts 0, test 0) has d = 0, so its quote is 0 at every world, for every context. The Check "The empty query" cited before treats the empty context only. GlobalAndLocalRegisters §1.3 is already on the *Needs:* line of 1.4.

## RT-GlobalAndLocalRegistersPartIII~2a/N01 (format note) — applied

Change: route of 1.1(d): "eval and res preserve plots (…, HyperfiniteLengthCategoriesPartII §2.7(b))" → "(…, HyperfiniteLengthCategoriesPartII §2.7(a))". Supplier contracts: "§2.7 legal residue families, (b) lifts, and (d) small types" → "§2.7 legal residue families, (a) the law of R_G over probes, (b) lifts, and (d) small types".

Evidence: in the accepted design of HyperfiniteLengthCategoriesPartII, §2.7(a) says when a family over a probe is a plot of R_G: some internal family (x_i) has moderate x_i and y_i = res x_i. In 1.1(d) the family is f(i) = res(eval r_i) over a probe, where eval r_i is a plot of ℝˢ by HyperfiniteLengthCategoriesPartV §1.4(a) and moderate by 1.1(c). So clause (a) gives the step directly. The filed route of §1 cites "HLC II §7(a)", so the citation is back to the filed clause. Clause (b) stays in the contracts. HyperfiniteLengthCategoriesPartII 2.7 is already on the *Needs:* line of 1.1, so the line is unchanged.

## RT-GlobalAndLocalRegistersPartIII~2a/N02 (format note) — applied

Change: "SimultaneousFeasibilityOfPrices §1.5" is added to the *Needs:* lines of 1.3, 2.5 and 2.6, and to their sentences in the Dependencies paragraphs of Layers 1 and 2 (for example, "SimultaneousFeasibilityOfPrices §§1.3 and 1.7" → "§§1.3, 1.5 and 1.7" for 1.3). In the contracts: "§1.5(a) the scale" → "§1.5(a) the scale, for (S1)".

Evidence: the note offers two options. I took the second, because the filed (S1) cites "SFP I §5(a)" for Γ ≤ Γ^64 ≤ M. That is a filed citation, and the README keeps it in (S1), so it cannot leave the contracts. At the open head a3ca37f, SimultaneousFeasibilityOfPrices §1.5(a) defines a scale with G^64 ≤ M. I added §1.5 to all three sections that use (S1), not only 1.3: the routes of 2.5(b), 2.6(a) and 2.6(c) cite (S1) themselves, and a *Needs:* line lists what its own route uses. 2.5(a), whose Dependencies sentence says "SimultaneousFeasibilityOfPrices §§1.3 and 2.10 only", does not use (S1) and is unchanged. The other conventions, (S2), (S3), (R1) and (R2), cite only sections that are already on the *Needs:* lines of the sections using them.

## RT-GlobalAndLocalRegistersPartIII~2b/C01 (small correction) — applied

Change: the standing data: "≈ is =ₐ at v(G), ≤ₐ is taken at v(G), and "moderate" and "tiny" are at G" → "≈ is =ₐ at v(G), ≤ₐ is taken at v(G), ≼ and ≺ without a subscript are taken at g = 2, and "moderate" and "tiny" are at G".

Evidence: GlobalAndLocalRegisters, Conventions ("The universe and scales"), at e7d3cee: "≼ and ≺ without subscript are at g = 2". Its inputs (§2.5) write 1 ≤ A ≺ J in that sense. HyperfiniteLengthCategoriesPartII §1.1(a) defines ≼_g with base s_g = max(2, abs(g)), which is 2 at g = 2. (S3) and the second Check of 1.2 already compute with 2^n·A. The library's Tok.Active writes `t.depth ≼ z.A` (OAI26lib FP/Context.lean, line 51). Read at v(G), depth(t) ≼ A would admit depth v(G)·A when v(G) is not ≼_2 1, and (S3) would not follow.

## RT-GlobalAndLocalRegistersPartIII~2b/C03 (small correction) — applied

Change: 2.7 *Needs:*: "§§1.1, 1.3, 1.4, 2.5 and 2.6" → "§§1.1–1.4, 2.5 and 2.6". Layer 2 Dependencies: "2.7 needs 1.1, 1.3, 1.4, 2.5, 2.6, …" → "2.7 needs 1.1–1.4, 2.5, 2.6, …".

Evidence: 2.7(a) and (b) are stated for sound stages, and the Check "One slot" uses single(s) for an awake slot. Soundness, awake slots and single(s) are defined in 1.2. 1.2 needs nothing from Layer 2, so there is no cycle, and the section check reports none. I checked the other fifteen *Needs:* lines against the definitions their statements use, and none lacks 1.2. 2.5, 2.8 and 3.11 list it (2.5 and 2.8 through a range), and 2.6 through §§1.1–1.3.

## RT-GlobalAndLocalRegistersPartIII~2b/N01 (format note) — applied

Change: "Words with other meanings" gains "A *menu* (1.3) is a finite set of at most M good tokens (SimultaneousFeasibilityOfPrices §1.7(a)), not the internal predicate on readers of HyperfiniteLengthCategoriesPartV §1.1(b)."

Evidence: SimultaneousFeasibilityOfPrices §1.7(a) at a3ca37f: "A *menu* is a finite set of at most M good tokens". The accepted design of HyperfiniteLengthCategoriesPartV, §1.1(b): "a *menu* is an internal predicate on Read". 1.1 cites the latter section, and 1.3 uses the former notion.

## Checks

Elaboration (run from the content checkout): `lake env lean packages/GlobalAndLocalRegistersPartIII/Suggested.lean` printed nothing and exited 0. The file declares nothing, so there is no `#check @name` comparison to make: the namespace stays empty, and only the docstring's third item changed. The import stays `Mathlib.Algebra.Group.Hom.Defs`, with no `set_option` and no `sorry`.

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. Every supplier named is the one named before; the new *Needs:* items are sections of SimultaneousFeasibilityOfPrices and this roadmap's own 1.2.

Section check (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the changed sections

The changed sections are 1.1 (a clause letter in its route), 1.3, 2.5, 2.6 and 2.7 (their *Needs:* lines) and 1.4 (a Check's pointer). I opened each row's section where the supplier now stands. That is the open head named in the section check, or the accepted design on the board for the HyperfiniteLengthCategories family, whose citations stay unsigned (round 1, ~1a/N01).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §2.5 | yes, open head e7d3cee, "2.5 Inputs" | yes | 1 ≤ A ≺ J, 1 ≺_v(G) Γ; (b) 0 ≤ Γ ≤ M |
| 1.1 | GlobalAndLocalRegisters §2.6 | yes, open head, "2.6 Good worlds and evaluation" | yes | needed tickets, Done, the empty-menu ticket; (b) a world with Done; (c) the evaluation rule |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, accepted design, "2.5 Transfer and the quotation" | yes | transfer |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, accepted design, "4.9 Spaces, laws, plots, legal elements" | yes | plots over probes |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design, "1.1 Laws of orders of magnitude" | yes | ≼_g, ≺_g, ≤ₐ, =ₐ and their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design, "1.2 The horizon and the scales" | yes | moderate, tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design, "2.6 The residue field and the residue map" | yes | val, res, comparison |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design, "2.7 Legal residue families; small types" | yes | (a) plots of R_G over a probe, now the clause cited in the route; (d) small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design, "4.10 Internal finitely supported measures" | yes | slim measures, count |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design, "4.11 Residue integrals at a scale" | yes | moderate mass, the residue integral, (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design, "4.12 Residue sums and averages at a scale" | yes | small types, residue sums |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.1 | yes, accepted design, "1.1 Tickets, worlds, readers, forms; the parameters" | yes | (b) worlds and Read |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.2 | yes, accepted design, "1.2 Observers, nearness, the specification, ready" | yes | observers, ready |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.4 | yes, accepted design, "1.4 Realisation and the evaluation calculus" | yes | (a) eval legal, (b) linear, (c) bounded readers, (e) blends |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes, open head, "1.3 Price readers and frames" | yes | requested tickets, (c) good worlds |
| 1.3 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | (b) 0 ≤ Γ ≤ M, for (S1) |
| 1.3 | GlobalAndLocalRegisters §2.6 | yes, open head | yes | needed tickets, Done |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f, "1.3 Laws on tables" | yes | Local(p, c, err) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head, "1.5 The tower of scales" | yes | (a) G^64 ≤ M of a scale, for (S1); added |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head, "1.7 The inventory contract" | yes | menus, Prices, the ticket menu(m), Holds |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | yes, open head, "1.2 Tokens and forks" | yes | (c) keys and auxiliaries, second Check |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, accepted design | yes | transfer |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design | yes | (a) for (S1) |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design | yes | (d) moderate, for (S1) |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | (b) the cap d·M^20, now the clause the third Check cites |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head, "1.1 Grids, shapes, contexts, clocks, tables and catalogs" | yes | rate_p, keys |
| 1.4 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | Invariant, LocalCore |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | Blanket, Prices with rkey ≤ vol |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448, "1.1 Consequences of the flow laws" | yes | 0 ≤ T |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design | yes | res |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design | yes | residue sums |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.4 | yes, accepted design | yes | (c) bounded readers |
| 2.5 | GlobalAndLocalRegisters §1.2 | yes, open head, "1.2 Admitted reads, qualified tests, narrow codes" | yes | (a) qualified tests |
| 2.5 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | (b) bounded readers of fares |
| 2.5 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | (b), for (S1) |
| 2.5 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head | yes | Local, LocalCore |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head | yes | (a) G^64 ≤ M, for (S1); added |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (a) Clamp, (b) Blanket |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head, "2.10 Tapes, scenes, clamps and data processing" | yes | steps, (b) clamps, (c) stitching facts, (d) fare laws |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design | yes | for (S1) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design | yes | for (S1) |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design | yes | res |
| 2.6 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) closure of qualified tests |
| 2.6 | GlobalAndLocalRegisters §1.3 | yes, open head | yes | requested ticket add(j) |
| 2.6 | GlobalAndLocalRegisters §2.5 | yes, open head | yes | (b), for (S1) |
| 2.6 | GlobalAndLocalRegisters §2.6 | yes, open head | yes | needed tickets |
| 2.6 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head, "1.4 Blocks, bundles and their prices" | yes | (a) blocks, cost |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head | yes | (a) G^64 ≤ M, for (S1); added |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | (g) joints, Adds |
| 2.6 | SimultaneousFeasibilityOfPrices §2.9 | yes, open head, "2.9 Same blocks, piles and reindexings" | yes | (b) Same, (c) piles |
| 2.6 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | scenes, fare laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design | yes | for (S1) |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design | yes | for (S1) |
| 2.7 | GlobalAndLocalRegisters §1.2 | yes, open head | yes | (a) exact tests qualified |
| 2.7 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head, "1.21 Stitching of tests" | yes | generators, passage to larger tests |
| 2.7 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head | yes | (c) stitching facts, (d) cold scaling, (f) clamps of taps |
| 2.7 | ActivationOfProjectedProducts §2.3 | yes, open head ecc04ee, "2.3 Mixing convexity of a kit; the stitch inequality" | yes | (d) stitching and its passage to larger tests |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | determination and ex(d, f) ≤ T |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design | yes | (b) res(b − a) = res b − res a |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary, Shifts (moderate form), now with u good | starts 0; u = ex(0, id), t = ex(1, id), d = 1; t = u, d = 0; u = ex(Γ, id), d = 0 | d = 1: gross(t) = rate, gross(u) = 0, gross(0) = 0, so rate ≤ 0 + res(1)·rate, an equality; t = u: price(t) ≤ price(t) + 0; u = ex(Γ, id) is bounded by Γ only, not good, so it is excluded (before the repair this instance gave price(t) = rate ≤ 0) | holds and agrees with 4.15(d) | Summary, docstring |
| Summary, definition of good | late(x, Γ) on a nonempty stage; a ready x with t = ex(1, id); t additive but unbounded | late(x, Γ) is not ready (3.11, Checks), so no test on it is good; ex(1, id) is additive, exact (so qualified) and bounded by 1, so it is good on ready x; an unbounded test is not good | agrees with 4.14(a) clause by clause | Summary |
| Standing data: bare ≼, ≺ at g = 2 | depth = 2A; depth = v(G)·A; A ≺ J | 2A ≤ 2¹·A, so 2A ≼ A; v(G)·A ≼_2 A would need v(G) ≤ 2ⁿ for some standard n, which fails when v(G) is not ≼_2 1, while v(G)·A ≼_v(G) A holds; A ≺_2 J gives J > 2ⁿ·A for all standard n, as (S3) uses | (S3) and the second Check of 1.2 hold at g = 2 | Conventions |
| 1.4, third Check, with GlobalAndLocalRegisters §1.3(b) | the query (single(s), none, starts 0, test 0); the empty context | d = max(0, 0, no reads) = 0, so abs(quote) ≤ 0·M^20 = 0 at every world, for every context; Invariant with 0 ≤ ex(1, id) gives rate_(p_w)(s) ≥ p(single s, none, 0, 0) = 0 | holds for every context, not only the empty one | pointer |
| 1.1(d), plots, with HyperfiniteLengthCategoriesPartII §2.7(a) | a probe I with a plot (r_i) of readers each reading f(i) | eval r_i is a plot of ℝˢ (HyperfiniteLengthCategoriesPartV §1.4(a)), moderate by 1.1(c); f(i) = res(eval r_i); §2.7(a): a family over a probe is a plot of R_G iff it is res of an internal family of moderate elements | holds | clause letter |
| (S1), cited from 1.3, 2.5, 2.6 | x = v(G)ⁿ; k = 0 | Γ > v(G)^(n+k) from 1 ≺_v(G) Γ; Γ ≤ Γ^64 ≤ M by SimultaneousFeasibilityOfPrices §1.5(a), transferred; abs(x)·v(G)^k < M | holds; the *Needs:* lines now list §1.5 | *Needs:* lines |
| 2.7 with 1.2 on its *Needs:* line | single(s) for awake s; the empty stage | single(s) sound (1.2(c)), h(id) = rate_ω(s); empty stage sound, every read constant, h = 0 | holds; 1.2 needs nothing from Layer 2 | *Needs:* line |
| Menu homonym | SimultaneousFeasibilityOfPrices §1.7(a); HyperfiniteLengthCategoriesPartV §1.1(b) | a finite set of at most M good tokens; an internal predicate on Read | distinct objects | clause |

## Beyond the filed text

- The scale-2 convention for bare ≼ and ≺ in the standing data. This is the convention GlobalAndLocalRegisters writes, and the filed (S3) already uses it.
- The homonym clause on menus.
- SimultaneousFeasibilityOfPrices §1.5 on the *Needs:* lines of 1.3, 2.5 and 2.6 (the filed (S1) cites SFP I §5(a)), and §1.2 on that of 2.7.
- "(a) the law of R_G over probes" in the contracts of HyperfiniteLengthCategoriesPartII.

## Maintainer notes

- No section id, statement or declaration name changed, so no other roadmap's citation of this part is affected. GlobalAndLocalRegistersPartIV and PartV cite sections that are unchanged.
- `additions.json` stays `{"additions": []}`, and `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged. No source was fetched, and no `needs-references.toml` was written.
- Ownership against open pull requests: nothing was constructed. The new citations are SimultaneousFeasibilityOfPrices §§1.5 and 1.7(a) and HyperfiniteLengthCategoriesPartV §1.1(b), each read at its head or accepted design.
- The HyperfiniteLengthCategories family still has no text in the roadmap repository. Its citations stay unsigned, as settled in round 1.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Notation and conventions | Conventions, the standing data | same: a clause fixes bare ≼, ≺ at g = 2, the scale the filed (S3) computes with; (S1) is unchanged, still citing SimultaneousFeasibilityOfPrices §1.5(a) as filed |
| §1 | 1.1 | same: the route's citation of HyperfiniteLengthCategoriesPartII §2.7 now uses clause (a), as the filed "HLC II §7(a)" has it |
| §3 | 1.3 | same: only the *Needs:* line gains SimultaneousFeasibilityOfPrices §1.5, for (S1) |
| §4 | 1.4 | same: only the pointer of a Check the README adds changes |
| §5 | 2.5 | same: only the *Needs:* line gains SimultaneousFeasibilityOfPrices §1.5, for (S1) |
| §6 | 2.6 | same: only the *Needs:* line gains SimultaneousFeasibilityOfPrices §1.5, for (S1) |
| §7 | 2.7 | same: only the *Needs:* line gains 1.2 |
