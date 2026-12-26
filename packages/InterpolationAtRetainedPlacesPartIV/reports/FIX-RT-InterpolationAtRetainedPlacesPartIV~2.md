# FIX-RT-InterpolationAtRetainedPlacesPartIV~2: repair of red-team round 2

Both passes (RT-InterpolationAtRetainedPlacesPartIV~2a and ~2b) accept the roadmap and raise no finding (no R or F item). They raise five small corrections: a/C01–a/C03 and b/C01–b/C02. a/C03 and b/C01 are the same correction. Pass b also asks one question for the author. I checked each correction against the supplier text it names and against the collection's library files, and all are true. I applied every one, including every other place in the roadmap with the same construction (listed below). I answered the question: the locator was a plain slip, and I corrected it.

Files changed: `packages/InterpolationAtRetainedPlacesPartIV/README.md`, and the OAI26TSF entry of `packages/InterpolationAtRetainedPlacesPartIV/sources.toml` (locator and version note only). Unchanged: `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json`.

## RT-InterpolationAtRetainedPlacesPartIV~2a/C01 (small correction) — applied

Three notions were used without a citation; each Needs line and Dependencies paragraph now cites its source:
- G-small: HyperfiniteLengthCategoriesPartII 2.7, in 3.13.
- legal, the notion and on internal types: HyperfiniteLengthCategories 4.9 and 4.10, in 3.13, 4.18, 5.22 and 5.23; 4.9 alone in 2.8, 2.9, 2.10 and 5.20.
- tickets: InterpolationAtRetainedPlacesPartII 5.29, in 3.13.
- WAPI: PressureLawsAndTaggedPackets §2.1, in 5.19, 5.21 and 5.23. Its contract now reads "(4.15, 4.18, 5.19–5.26)".

Two new contract lines: §4.9 and §4.10. The §2.7 and §5.29 contract lines gain 3.13.

Evidence. HyperfiniteLengthCategories §4.9(b) defines legal elements by their constant families, and §4.10(b)–(c) treats legality on internal types; both are in its accepted design. HyperfiniteLengthCategoriesPartII §2.7(d) defines types small at G. InterpolationAtRetainedPlacesPartII §5.29 defines the tickets as ★U.

Pattern, repaired in the same way. The same gap held for the other two instance arguments, and for Starry and pairzone:
- PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7) is now cited by 2.5, 2.6, 2.7, 2.11, 4.17, 4.18, 5.19–5.25. Each of these states PrismAPI as a hypothesis, in its own text or through the Layer 5 opening "Throughout, z is a run with PrismAPI and OffBook".
- OffBook (InterpolationAtRetainedPlacesPartII 5.28) is now cited by 2.11, 4.17, 5.19–5.26 and 5.28.
- Starry and pairzone (InterpolationAtRetainedPlacesPartIII 5.24) are now cited by 5.24 and 5.25, whose statements assume Starry, and 5.24(c) also names pairzone. The §5.24 contract gains them.

The PrismAPI and OffBook contracts already read "(Layers 2–5)" and stay as they are. No new roadmap is cited.

## RT-InterpolationAtRetainedPlacesPartIV~2a/C02 (small correction) — applied

3.13(e): "Legal g_i with ZeroCue(g_i) for every i give eventually Off(d, g_i) for every i" → "For a G-small I and a legal family of arrows g_i : R_b → R (i ∈ I) with ZeroCue(g_i) for every i: eventually Off(d, g_i) for every i". The route now reads: tuple of the g_i (GlobalAndLocalRegisters §3.8) has ZeroCue (HyperfiniteLengthCategoriesPartIII §2.4); Off passes to its composites with the evaluation arrows.

Evidence. The library states off_all under `variable {I : NSA.Obj.{0}} [z.G.Small I]`, with g : I → z.Via b.R R (one target R) and `Legal g` (OAI26lib Bl/Chorale.lean, extraction lines 23 and 62–64). The proof goes through `Knobs.tuple g` and `Pin.pi_ext`.

A common target loses nothing. For a legal family of targets R_i, the composites single_i∘g_i share the target many(R_·), have ZeroCue exactly when g_i does, and give back g_i under eval_i.

Pattern: route (d) now names its sources: the gathered lots (InterpolationAtRetainedPlacesPartIII §5.21(d)) and the evaluation arrows (GlobalAndLocalRegisters §3.8). GlobalAndLocalRegisters §3.8 and HyperfiniteLengthCategoriesPartIII 2.4 were added to the 3.13 Needs line and Dependencies, with a §3.8 contract line. The §2.4 contract now names the subgroup of elements of a zone and the determination of product pins by their evaluations.

## RT-InterpolationAtRetainedPlacesPartIV~2a/C03, RT-InterpolationAtRetainedPlacesPartIV~2b/C01 (small correction) — applied

Downstream consumers, second bullet: "and the hall that records them (its §5.26(c))" → "and the record of the contracts, Ledger (its §5.26(c)), which InterpolationAtRetainedPlacesPartV calls a hall".

Evidence. InterpolationAtRetainedPlacesPartIII §5.26(c), in its accepted design, defines *Ledger* as Regatta together with Span, Guard and Launch for every run with OffBook. Its hall is the object of its Summary and §2.6. The Conventions of InterpolationAtRetainedPlacesPartV say that its hall is the record of the contracts of Part III §5.26(c), which Part III writes Ledger.

Pattern: the README's two other uses of "hall" (the Summary, and the first Downstream bullet) speak of the hall of InterpolationAtRetainedPlacesPartV and are right.

## RT-InterpolationAtRetainedPlacesPartIV~2b/C02 (small correction) — applied

Route of 3.13(c) gains a sentence saying why benches exist: under PrismAPI and OffBook, cubeKey 0 is a ticket (InterpolationAtRetainedPlacesPartII §§5.29 and 5.34), Feed(lot(cubeKey 0)) holds (InterpolationAtRetainedPlacesPartIII §5.21(d)), and 0 lies in its zone (HyperfiniteLengthCategoriesPartIII §2.4). So (Sock, lot(cubeKey 0), 0) is a bench. Needs and Dependencies gain InterpolationAtRetainedPlacesPartII 5.29 and 5.34; the §5.34 contract gains 3.13.

Evidence. The library builds exactly this witness: `instance [PrismAPI] [z.toPlayhouse.OffBook] : Nonempty z.Bench := ⟨⟨_,_,z.feed_lot (z.cubeKey 0),0,Zone.zero_mem _⟩⟩` (OAI26lib Bl/Chair.lean, extraction lines 50–51).

The supplier texts say the same:
- In InterpolationAtRetainedPlacesPartII, §5.34 makes cubeKey(x) = look(x, 0) = index(x, 0) under PrismAPI and OffBook. index takes values in U (its §3.18), and §5.33 gives U nonempty.
- InterpolationAtRetainedPlacesPartIII §5.21(d) states Feed(lot k) for every ticket.
- HyperfiniteLengthCategoriesPartIII §2.4(ii) makes the elements of a zone a subgroup.

Pass b also proposed citing InterpolationAtRetainedPlacesPartII 5.29 for the tickets named in (c) and (d); that citation is the one a/C01 asks for.

## Question of RT-InterpolationAtRetainedPlacesPartIV~2b (the locator §8.2.3) — answered; locator corrected

The answer is the end of §8.2.2, not §8.2.3.
- The calculation is Example 8.21 ("A whole bar and the graph of a scalar"), in §8.2.2 on printed p. 176 (OAI26TSF lines 8733–8739).
- The sentence that carries it to Section 15.1 closes §8.2.2 on p. 177 (OAI26TSF line 8757). It says the same calculation will give the bar length vuμ.
- §8.2.3, which begins two lines later (line 8759), treats the sector when inputs are combined.
- The running heads of pp. 176 and 177 were read.

Changes:
- Comparison 1: "whose length is vw by its §8.2.3 (p. 177)" → "of length vw; the manuscript computes the increment of a whole bar in its §8.2.2 (Example 8.21, p. 176) and says at the close of that subsection (p. 177) that the same calculation gives the bar lengths of its Section 15.1".
- References, OAI26TSF: "§8.2.3 (p. 177)" → "§8.2.2 with Example 8.21 (pp. 176–177)".
- `sources.toml`: the same change in `locator`, and "176" added to the running heads listed in `version_note`.

The filed text has the same slip (below).

## Supplier citations of the changed sections

The new citations, one row each. Every other citation of a changed section is unchanged from the head both passes checked.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, a hypothesis of the section |
| 2.6 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 2.7 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, in (c) and (d) |
| 2.8 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | legal elements: tail is legal |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | legal elements: baste is legal in all its arguments |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | legal elements: vx, vy₂ and vy are legal |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | tickets ★U |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey under PrismAPI and OffBook |
| 3.13 | GlobalAndLocalRegisters §3.8 | yes (open head) | yes | eval_i and tuple(f) over index types small at G, with proj_i∘pi(f) = f_i |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | legal elements and families |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | legal families on internal types (tickets, arrows) |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | (d) small types |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | (ii) the elements of a zone form a subgroup; (T) pins of a product with equal evaluations are equal |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 4.18 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | legal family of slots |
| 4.18 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | legal families on the internal type I |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 5.19 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, the standing hypothesis of Layer 5 |
| 5.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, in (c) |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, standing |
| 5.20 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, standing |
| 5.20 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | ribbon and castLine are legal |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, standing |
| 5.21 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, standing |
| 5.21 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI ("Let WAPI hold") |
| 5.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, standing |
| 5.22 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, standing |
| 5.22 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | legal family of lamps |
| 5.22 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | legal families on the internal type I |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, standing |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, standing |
| 5.23 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | resX is legal |
| 5.23 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | legality as a function on the internal type of slots |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI ("Let WAPI hold") |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, standing |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, in (c) |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | Starry and pairzone, in (c) |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI, in (c) |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | Starry, in (a) and (c) |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.28 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, the hypothesis of (a)–(c) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.13(e) with a G-small I and a common target R | I empty; I one point; I hyperfinite, internally infinite, with \|I\|ₕ moderate at G; an index set that is not internal | I = ∅: the conclusion "eventually ∀ i ∈ ∅" is eventually True, which every filter has. I = {∗}: a legal one-point family is one legal arrow g (HyperfiniteLengthCategories §4.9(b)), and (e) is the second clause of (a) for g. Hyperfinite I: no finite number of basic sets covers I; the tuple of the g_i gives one basic set, and eval_i∘tuple = g_i (GlobalAndLocalRegisters §3.8). A non-internal index set: no tuple exists, and a filter is closed only under finite intersections | true; the G-small hypothesis is the one the route uses | (e) restated (a/C02) |
| 3.13(e), the ZeroCue of the tuple | g_i(a_b) = 0 for every i | eval_i(tuple(g)(a_b)) = g_i(a_b) = 0 for every i, so tuple(g)(a_b) = 0 by (T) of HyperfiniteLengthCategoriesPartIII §2.4, the constant family R being legal | true | route of (e) |
| 3.13(c), benches exist | with PrismAPI and OffBook; without them | with them: cubeKey 0 = index(0, 0) ∈ ★U, Feed(lot(cubeKey 0)), 0 ∈ zone(lot(cubeKey 0)), so (Sock, lot(cubeKey 0), 0) is a bench. Without them cubeKey is not defined (index needs U nonempty, which InterpolationAtRetainedPlacesPartII §5.33 gives under OffBook and PrismAPI), so the hypothesis is used | true; this is the library's Nonempty instance | route sentence (b/C02) |
| 3.13(c), the filter of benches | the instance `Filter.atTop_neBot` at the pin | it needs `[Nonempty α] [IsDirectedOrder α]` (Mathlib/Order/Filter/AtTopBot/Basic.lean, line 67); directedness is (a), and nonemptiness is the bench above | consistent | none |
| Downstream bullet: Ledger | InterpolationAtRetainedPlacesPartIII §5.26(c) against Part V's Conventions | Ledger = Regatta ∧ (for every run with OffBook: Span ∧ Guard ∧ Launch); Part V: hall = the record of the contracts of Part III §5.26(c) | consistent; 2.11 and 5.26 prove two of the four (Span and Guard) | wording (a/C03 = b/C01) |
| Comparison 1: §8.2.2 | OAI26TSF lines 8733–8759 | Example 8.21 on p. 176 gives the increment (b′ − a)ωm log p of a whole bar; line 8757 (p. 177) carries it to the bar length vuμ of Section 15.1; §8.2.3 starts at line 8759 and is about sectors | §8.2.2 is the locator | locator corrected (question of b) |
| WAPI in 5.19(c), 5.21 and 5.23 | the routes | 5.19(c) is 4.18(c), stated with WAPI; 5.21 concludes by 5.19(c); 5.23(a) uses 5.21(a) and 5.22(d), both stated with WAPI | WAPI is used, so citing §2.1 is right | Needs (a/C01) |
| PrismAPI and OffBook in 2.5–2.7, 2.11, 4.17, 4.18 and 5.19–5.28 | the opening sentence of each section, and the opening of Layer 5 | each section names PrismAPI and/or OffBook as a hypothesis in its own text, or stands under "Throughout, z is a run with PrismAPI and OffBook"; 2.5(c) is "PrismAPI not being used", and 2.5 cites §3.7 for (a)–(b) | citations true; no hypothesis added or removed | Needs (pattern of a/C01) |
| Legality in 2.8–2.10, 4.18, 5.20, 5.22, 5.23 | the clauses that say "legal" | each is a legality claim about a function, or a hypothesis on a family over an internal type; HyperfiniteLengthCategories §4.9 defines the notion and §4.10 relates it to internal families | citations true | Needs (a/C01) |

No Check or worked example uses an object whose statement changed. The statement of 3.13(e) only gains the hypotheses its route already used. The Check of 3.13 (the zero arrow) concerns (a) and is unaffected.

## Checks run

- Elaborate `Suggested.lean` (`lake env lean`, run from the content checkout): exit 0, no output. The file declares nothing and is unchanged, so no `#check @name` comparison applies.
- Dependency check:

      depcheck: 164 roadmaps, 900 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); GlobalAndLocalRegisters (#9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
      sections: 0 finding(s) against 2f94f3387b0f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round.

## Notes for the maintainer

- The head of RestrictionSpacesOfStations has moved since the reviews (6d21986 → cbeab32). The sections this roadmap cites there (§§1.1, 1.3, 1.6, 1.7, 5.18 and 5.19) keep their headings and subjects at the new head.
- No name that another roadmap cites changed. No section id, layer id, heading or section tag changed. The only statement text that changed is 3.13(e). Two route sentences were added to 3.13(c) and 3.13(e), and route (d) gained citations. Every other change is a citation, a contract line, the Ledger wording, or the manuscript locator.
- All new citations go to roadmaps this roadmap already cited, so they add no roadmap edge. The depcheck count of edges is a repository-wide figure and changed with the other roadmaps.
- Sources: three files of the collection's library (Blues/Chair.lean, Chorale.lean and Backrow.lean, at commit 25d68c0) were read through the sources service, under the existing key OAI26lib from the authors' own repository, without changing the manifest. In `sources.toml` only the OAI26TSF locator and version note changed. No new source was added.
- Ownership against open pull requests was not re-examined: this round adds no construction, only citations of existing supplier sections.

## Beyond the filed text

- The Needs entries, Dependencies entries and contract lines listed under a/C01, a/C02 and b/C02.
- The route sentences of 3.13(c) (why benches exist) and 3.13(e) (the tuple and its ZeroCue), and the citations in route (d).
- The Ledger wording of the Downstream consumers.
- The scope line for GlobalAndLocalRegisters now names the register signature.

## Doubts about the filed text

- Plain slip, corrected: the filed "Manuscript" paragraph, difference (1), locates the length vw of M2's section B_w at "its §8.2.3". The calculation is Example 8.21 in §8.2.2 (p. 176), and the sentence that applies it to Section 15.1 closes §8.2.2 on p. 177. §8.2.3 (from p. 177 on) is about keeping the sector fixed. The README and `sources.toml` now cite §8.2.2.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Manuscript paragraph, difference (1) | Scope and ownership, Comparisons, item 1; References | reworded; locator §8.2.3 corrected to §8.2.2 with Example 8.21 (plain slip, listed above) |
| §5 | 2.5 | reworded; statement unchanged; Needs gains PressureLawsAndTaggedPacketsPartIII §3.7 |
| §6 | 2.6 | reworded; statement unchanged; Needs gains PressureLawsAndTaggedPacketsPartIII §3.7 |
| §7 | 2.7 | reworded; statement unchanged; Needs gains PressureLawsAndTaggedPacketsPartIII §3.7 |
| §8 | 2.8 | reworded; statement unchanged; Needs gains HyperfiniteLengthCategories 4.9 |
| §9 | 2.9 | reworded; statement unchanged; Needs gains HyperfiniteLengthCategories 4.9 |
| §10 | 2.10 | reworded; statement unchanged; Needs gains HyperfiniteLengthCategories 4.9 |
| §11 | 2.11 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §13 | 3.13 | reworded (a/C02). The filed (e), "Legal g_i with ZeroCue(g_i) for all i give eventually Off(d, g_i) for all i", follows the filed (d) "For G-small I …" and leaves its index and the arrows' target implicit. Here: "For a G-small I and a legal family of arrows g_i : R_b → R (i ∈ I) with ZeroCue(g_i) for every i: eventually Off(d, g_i) for every i", as in the filed source (Bl/Chorale.lean, off_all). (a)–(d) unchanged; routes of (c)–(e) completed; Needs gains the sections listed above |
| §17 | 4.17 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §18 | 4.18 | reworded; statement unchanged; Needs gains HyperfiniteLengthCategories 4.9 and 4.10, and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §19 | 5.19 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28, PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §20 | 5.20 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28, HyperfiniteLengthCategories 4.9 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §21 | 5.21 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28, PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §22 | 5.22 | corrected: F01 (from an earlier repair; carried as corrected). Filed: "(b) I hyperfinite: x ≤ Σ_i μ(u_i) and ev(u_i, x)p = 0 for all i give p = 0; and Strip y, x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)". Here, unchanged in this round: the hypothesis x ≤ Σ_i μ(u_i) governs both clauses of (b). Needs gains InterpolationAtRetainedPlacesPartII 5.28, HyperfiniteLengthCategories 4.9 and 4.10, and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §23 | 5.23 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28, HyperfiniteLengthCategories 4.9 and 4.10, PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §24 | 5.24 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28, InterpolationAtRetainedPlacesPartIII 5.24 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §25 | 5.25 | reworded; statement unchanged; Needs gains InterpolationAtRetainedPlacesPartII 5.28, InterpolationAtRetainedPlacesPartIII 5.24 and PressureLawsAndTaggedPacketsPartIII §3.7 |
| §26 | 5.26 | same statement, reworded; Needs gains InterpolationAtRetainedPlacesPartII 5.28 |
