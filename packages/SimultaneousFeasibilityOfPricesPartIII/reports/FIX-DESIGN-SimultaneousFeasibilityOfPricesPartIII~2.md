# FIX-DESIGN-SimultaneousFeasibilityOfPricesPartIII~2

Repair of the round-2 review REV-DESIGN-SimultaneousFeasibilityOfPricesPartIII (two findings, five small corrections, one format note, one question). Files changed: `packages/SimultaneousFeasibilityOfPricesPartIII/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

1.1, Check *Fixed roots*: the old text was "a permutation moving a root of s changes the roots, so π·τ ≠ τ". The new text says: πs ≠ s (a root sent outside s) gives π·τ ≠ τ, while a permutation of s within itself (the transposition of two roots of s of one colour) gives π·start(s) = start(πs) = start(s) although it moves those roots. That is how a motion (4.11(a)) fixes a trace (3.10, route). The plan's test "fixed roots" of 1.1 is reworded the same way.

Witness: s = {r, r′} of one colour, π = (r r′). Then πs = s and π·start(s) = start(s) by 1.1(a). Permutations keep colours (ActivationOfProjectedProducts design §5.12(a)), so "of one colour" is needed. I searched the whole README for the same claim. The only other permutation that fixes a trace is in 5.14(b)'s route ("fix prop pointwise"), and it is correct.

## F02 (P2) — applied differently

Every `*Needs:*` line now names its ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices sections, section by section. Each layer's "Every section of the layer also uses …" sentence is now that layer's per-section list of all needs. The plan's prerequisites match these lists. Departure from the review's wording: the citations use the bare form with the full name before every id (`ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11`), not the signed form. Reasons:

- Neither roadmap is on main or in a content pull request. The signed form gives `UNRESOLVED: … no roadmap has that name` (the design report reproduced this). This brief makes an UNRESOLVED line a defect of the README. The bare form gives 0 findings and reads as the same edges (next point). This is the board's practice for a board-only supplier, as in ContinuousRankLatticesAndFiltrationsPartIV, DimensionModulesAndDefinableSubspaces and PressureLawsAndTaggedPacketsPartIII.
- No edge is lost or invented. I built a scratch clone of content and added the two supplier designs as roadmaps. ActivationOfProjectedProducts was taken at the head of its round-2 design fix on the board, SimultaneousFeasibilityOfPrices at its submitted design. PressureLawsAndTaggedPackets, its Part II and its Part IV were taken at their open heads. In that clone, `gen_goals.Closure(…).stated_edges` gives 160 edges for the bare README and 160 identical edges for the signed one: 69 to ActivationOfProjectedProducts, 29 to SimultaneousFeasibilityOfPrices, 7 to PressureLawsAndTaggedPackets, 5 to its Part IV and 50 internal. The 50 internal edges are exactly the own-id needs. No supplier id is read as one of this roadmap's colliding ids (1.1–1.3, 3.8, 4.11). The clone's `check_sections.py` reports 0 CYCLE and 0 UNRESOLVED.
- Ids resolved. The two designs are now readable on the board, so every id and clause letter cited was resolved against them (table below). All exist and state what is used. ActivationOfProjectedProducts §4.15 is "Disjoint sums of traces", and its clause (d) is the simultaneous steps.
- Additions found while checking. 2.5 also needs ActivationOfProjectedProducts 2.3 (its transport of tests keeps stitching) and 3.8 (Pay quantifies over signals live at G). 2.7 also needs SimultaneousFeasibilityOfPrices 1.5: the filed §7 cites Part I §5, and the cold bound uses H of the scale. Both now appear on the Needs lines, in the Dependencies paragraphs and in the plan. 1.1 keeps ActivationOfProjectedProducts 4.9, which the Dependencies paragraph listed and the plan did not, so the plan now has it. The plan also gains the 1.2, 1.3 and 2.4 entries that the Dependencies paragraphs had and the plan lacked.
- The merge order is not actionable in this package: it is a merge-order placement, which the intake makes. The depcheck cannot see a roadmap that is in neither the order nor content, in either form. With a scratch copy of ORDER.txt that lists ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, both the old and the new README are "checked as if placed after SimultaneousFeasibilityOfPrices", with 503 edges and 0 problems. So once the intake inserts the two bases, this roadmap is placed after them.

## C03 (small correction) — applied differently

The Check *The junk value* of 4.11 did contradict 4.12(a), which is what the correction says. But the suggested replacement, "none of the twelve laws reads the table at a context the wallet does not have", is false for the law *invariant*. SimultaneousFeasibilityOfPrices §3.12(d) asks Invariant(q) at every query, and the library's proof (OAI26lib IPC/Core.lean, `State.invariant`) splits on availability and closes the unavailable case with `noquery` (q = 0) on both sides. New text: 4.12(a) records the value. Only *invariant* reads the table at such a context. It compares one context, or two contexts with the same bag of slots (SimultaneousFeasibilityOfPrices §2.9(a)), which the wallet has both or neither (§3.11(d)), so it reads 0 ≤ 0 or 0 = 0. A junk value that varied with the test could break this: t = r + r and t′ = r are each ≤ the other, but give 2 ≠ 1 under "number of reads". The 5.15 route of *Invariance* gains the same sentence (repair of the pattern).

## Small corrections and the format note applied

- C01: after the line "(b) and (d) are the case …" in 4.13, a new sentence says that (c) mentions no object of D, uses the price laws only and holds for every trace of E. The plan's 4.13 hypotheses say the same. The filed clause "let D be ready" stays.
- C02: the 4.12 Check *A wire into the empty shape* now assumes S safe and f off roots τ, so that foot + f is a foot (3.9(e)), and names wire_nil's setting (a state, f = fuel(S)). The plan test matches.
- C04: the Conventions paragraph *Formal statements* now says that the Lean file states no theorem. The four headlines lack their carriers (the traces and prices of ActivationOfProjectedProducts, the palettes and wallets of SimultaneousFeasibilityOfPrices), and the docstring names them. The counting fact stays a step of 3.9(a)'s route.
- C05: `target:4.12` added to the prerequisites of 5.15c in the plan. There is no cycle: 4.12 needs nothing from Layer 5.
- N01: one line added to *Words with other meanings*: the ready plans, the cut and the masks of PressureLawsAndTaggedPacketsPartXII; the stamps and receipts of PressureLawsAndTaggedPacketsPartXI; the ports, the stations on desks and the machine game of PressureLawsAndTaggedPacketsPartV. All were checked at their open heads.

Question for the author (ActivationOfProjectedProducts §4.15): yes. Its design has §4.15 "Disjoint sums of traces", with (d) the simultaneous steps and (f) start traces as cases. The Boundaries sentence already names that subject, so it is unchanged.

## Supplier ids, resolved against the two designs

| cited here | heading in the supplier design | states what is used? |
| --- | --- | --- |
| ActivationOfProjectedProducts §1.1(a)–(c), §1.2(a) | 1.1 Environments, roots, declarations and the symbol space; 1.2 Charts … (rate(d) = e(d)·D/Z, ht(r) = ht/Z) | yes |
| §2.3(d), §2.5 | 2.3 stitched tests and the stitch inequality; 2.5 leads, taxes, extended increment | yes |
| §3.6(b), §3.7(b)–(d), §3.8(a)–(e) | traces, start(s), τ + s, bills; convergence, retiming, homogeneity; bids, discounts, appending, knowledge and liveness, feet and validity | yes |
| §4.9(b)–(d), §4.10(b), (d), §4.11(a)–(d), §4.15 | start values; knowledge from roots(s, d); independent parts and spectators; savings; secant bound and publication; entropy at a foot (constants 0, pairs, functions, invariance); disjoint sums | yes |
| §5.12(a)–(d), §5.13(c) | permutations (e(πr) = e(r)), image chart, codes and seats (e(root) = rate, ht(root) = ht/Z), batches and extending permutations; a fresh seat at depth t adds t·rate | yes |
| SimultaneousFeasibilityOfPrices §1.1(a), (d), §1.2(c), §1.3(c), §1.4(a)–(c), §1.5(b), §1.6(b)–(c), §1.7(c), (d), (h) | grids and shapes; clocks and tables; token catalog and offer; LocalCore; blocks, bundles, prices; consequences of the scale; coupons, products, palettes; Prices (convex hull), Cut, tickets | yes |
| §2.9(a)–(b), §3.11(a)–(d), §3.12(d)–(e) | reindexings and Same; stamps, ports, W, supply, wrate, werr, toll, needs, Has, Move, Mint, quotes, availability (a port without source is not native); the twelve laws (diag bound r + G·(ε + fee)); the wallet bank | yes |

## Checks

Dependency check (final README):

    candidate: SimultaneousFeasibilityOfPricesPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 110 roadmaps, 501 edges, 0 problem(s)

There is no UPWARD and no CYCLE line, and the count is the same as before the repair (501). One intermediate run printed 109 roadmaps and 499 edges; three re-runs on the same files printed 501, so that run was transient. With the scratch order that lists both bases: "checked as if placed after SimultaneousFeasibilityOfPrices", 503 edges, 0 problems.

Section check (final README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Scratch clone with both supplier designs: `check_sections: … 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`, and stated edges 160 = 160 for the bare and the signed form.

The worker's README scans (LaTeX, TeX residue, pull-request numbers, process residue, private paths, layer ids, target ids, long fences) give 0 hits each. `roadmaps resolve` gives the same two leads as before (ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, board-only) and no Lean name. A design has no Lean file, so nothing was elaborated.

## Adversarial pass (changed statements)

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, fixed roots | s = {r, r′} one colour, π = (r r′); s = {r}, π = (r r″), r″ ∉ s; π = id on s | πs = s, π·start(s) = start(s), π(r) = r′ ≠ r; π{r} = {r″} ≠ {r}, so start{r″} ≠ start{r}; start(s) | new text true in all three; old text false in the first | reworded |
| 4.13(c) without D | τ = start{root w}, A = 0, z = w, x = 0, x′ = w (the 4.13 Check); x = x′ = 0 | first: log 2 > 0, with x′ not live at A; second: 0 ≤ log 2; the route uses ActivationOfProjectedProducts §§2.3(d), 3.8(a), 4.11(c) only | no hypothesis on D enters | sentence added |
| 4.12 Check, empty-shape wire | S safe, f off roots: foot + f a foot (3.9(e)), H(const) = 0; S = (start{y}, {x}, 0) with location of x ∉ {y} (not safe) | 0; foot y + x@0 not based on {y}, so not a foot, and p of the test is unspecified (ActivationOfProjectedProducts §3.7) | hypotheses needed | added |
| 4.11 Check, junk value | unavailable c: mono reads 0 ≤ 0; reindex c → d, same bag, both unavailable: 0 = 0; variant "number of reads": r + r ≤ r ≤ r + r | 0 ≤ 0; 0 = 0; 2 vs 1 | invariant holds with constant 0, fails for the variant | reworded |
| 5.15 Invariance route | as the row above | as the row above | consistent with 4.12(a) | sentence added |
| Formal statements | lot of 2 indices at slot s, 1 ticket at s; 2 tickets | no slot-preserving injection; injection exists | a counting fact on free types, not a headline | paragraph reworded |
| Needs lines (F02) | bare vs signed in a clone with both designs | 160 = 160 edges; 69 / 29 / 7 / 5 / 50; 0 CYCLE, 0 UNRESOLVED | no edge lost, none invented | rewritten |
| 5.15c prerequisite | 4.12 → 5.15c? | 4.12 needs 1.1, 2.4, 3.8–3.10, 4.11 only | no cycle | added |

## Beyond the filed text

The Needs lines cite these sections beyond the filed Needs lines (the filed citations are all carried):
- ActivationOfProjectedProducts 2.5 and 4.9 on 1.1;
- PressureLawsAndTaggedPacketsPartIV §1.1 on 1.2, 1.3, 3.9, 4.13 and 5.14 (as in the design);
- ActivationOfProjectedProducts 5.12 on 1.3;
- ActivationOfProjectedProducts 1.1, 2.3, 3.6, 3.8, 4.11 and 5.12 on 2.5;
- ActivationOfProjectedProducts 3.8, 4.11 and 5.12 and SimultaneousFeasibilityOfPrices 1.5 and 1.6 on 2.6;
- ActivationOfProjectedProducts 3.7 and SimultaneousFeasibilityOfPrices 1.4 on 2.7;
- ActivationOfProjectedProducts 3.7, 3.8, 4.11 and 5.12 on 3.8;
- ActivationOfProjectedProducts 4.10 and SimultaneousFeasibilityOfPrices 3.11 on 3.9;
- SimultaneousFeasibilityOfPrices 3.11 on 3.10;
- ActivationOfProjectedProducts 5.12 on 4.11;
- ActivationOfProjectedProducts 3.7 and SimultaneousFeasibilityOfPrices 1.3 on 4.12.

New text: the 4.13(c) sentence; the hypotheses of the 4.12 Check; the rewritten 4.11 Check; the 5.15 invariance sentence; the homonym line. No source was added.

## Doubts about the filed text

None.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §1 | 1.1 | reworded: the Check is corrected (F01); the Needs line now carries the filed ActivationOfProjectedProducts Part I §§6–8, 10–11 and 12(a)–(b) as ActivationOfProjectedProducts 3.6–3.8, 4.10, 4.11 and 5.12, plus 2.5 and 4.9 |
| §2 | 1.2 | reworded: Needs carries the filed §§6–8, 9(c)–(d) and 11(d) as 3.6, 3.7, 3.8, 4.9 and 4.11 |
| §3 | 1.3 | reworded: Needs carries the filed §3(d), §§7–8, 9(d), 11 and 13(c) as 2.3, 3.7, 3.8, 4.9, 4.11 and 5.13 (with 5.12); PressureLawsAndTaggedPackets §2(a) follows to §1.6 |
| §4 | 2.4 | reworded: Needs carries Part I §1 as SimultaneousFeasibilityOfPrices 1.1, and the filed §2(a), §§6–8, 11 and 12(c) as ActivationOfProjectedProducts 1.2, 3.6–3.8, 4.11 and 5.12 |
| §5 | 2.5 | reworded: Needs carries Part I §§1 and 4–6 as SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.5 and 1.6 |
| §6 | 2.6 | reworded: Needs adds the supplier sections listed above |
| §7 | 2.7 | reworded: Needs carries Part I §§1–2, 5 and 7 as SimultaneousFeasibilityOfPrices 1.1, 1.2, 1.5 and 1.7 (1.5 was missing from the design) |
| §8 | 3.8 | reworded: Needs carries Part I §§1, 6 and 11 as SimultaneousFeasibilityOfPrices 1.1, 1.6 and 3.11 |
| §9 | 3.9 | reworded: Needs carries the filed §§7–9, 11(d), 12(c) and 13(c) as 3.7, 3.8, 4.9, 4.11, 5.12 and 5.13 |
| §10 | 3.10 | reworded: Needs carries the filed §12(d) and §13(c) as 5.12 and 5.13 |
| §11 | 4.11 | same statement; the junk-value Check is corrected (C03) |
| §12 | 4.12 | same statement; Needs carries Part I §§1, 4 and 11 and the filed §8(d)–(e), §9(d), §11 and §12(a); the empty-shape Check gains its hypotheses (C02) |
| §13 | 4.13 | same statement; a sentence says that (c) uses nothing of D (C01); Needs carries the filed §3(d), §§8, 11 and 13(c) |
| §14 | 5.14 | reworded: Needs carries the filed §§8–11 and 12(d) and Part I §11 |
| §15 | 5.15 | same statement; Needs carries Part I §§3–6, 9 and 11–12 and the filed §3(d), §§7–8, 9(b) and 11; the invariance route gains the sentence on unavailable contexts |

## For the maintainer

- When ActivationOfProjectedProducts or SimultaneousFeasibilityOfPrices gets a content pull request, put the sign back on its bare citations (`ActivationOfProjectedProducts §3.8`) on the Needs lines and in the Dependencies paragraphs. Prose citations already carry the sign.
- The intake should insert this roadmap after ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices (and after PressureLawsAndTaggedPacketsPartIV). Once both bases are in the order, the depcheck places it there.
- No section id, heading or name that other roadmaps cite has changed. Ownership is unchanged; the repair states no new construction.
