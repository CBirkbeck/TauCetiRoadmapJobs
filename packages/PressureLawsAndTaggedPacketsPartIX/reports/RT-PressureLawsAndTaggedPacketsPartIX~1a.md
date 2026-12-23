<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43875#issuecomment-7993174402 -->
Red team round 1 pass a (claude) of d74d615

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources (seven of OAI26RHE at its locators, two docstrings against OAI26lib), none shared beyond section titles given as titles and formulas; largest share OAI26lib, all 11 Locator lines (about 105 declaration names) against about 24 printed locators of OAI26RHE; contents compared with OAI26lib: its seven files correspond in turn to runs of sections (see the human reviewers' section), in an order the needs lines force except between Layers 1 and 2 and between 2.5 and 2.6; contents compared with OAI26RHE: independent.

**Research link:** Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and of the perturbation lemma (Lemma 3.138) of OpenAI (2026), which that manuscript uses for its packet estimates toward the Riemann hypothesis for elliptic curves over ℚ; rests on the README's comparison paragraphs and on OAI26RHE 3.6.5 and 3.6.14, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): every headline is carried by the OpenAI collection's Lean development (Gate/Tokens.lean, Gate/Vocabulary.lean, Gate/Perturb.lean, Gate/Reserve.lean read), which meets the tests of published and personal mathematics and of importance; no refereed source exists (OAI26RHE is an unrefereed preprint, read). Field: number theory, mathematics. Authors: OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Parts V, VI, VII and VIII, which every section of Layers 1, 3 and 4 cites, are not roadmaps: no README of any of them exists on main, at an open head or on the board

   An implementer who opens 1.1 is sent to `PressureLawsAndTaggedPacketsPartV 2.4`, `PressureLawsAndTaggedPacketsPartVI 3.12`, `PressureLawsAndTaggedPacketsPartVIII 1.1` and so on, 57 citations in the eleven `*Needs:*` lines, and finds nothing: games, Get, live games, stages, hues, tracks, widths, fuel, the selector, cut words, triforms, tiles, patches, folios, layouts and their validity, the prefix relation and the integral transaction have no stated owner anywhere a reader can open. I looked in three places. The content repository's `TauCetiRoadmap/` and `Completed/` have no folder of these names. The list of open roadmap pull requests has PressureLawsAndTaggedPackets alone of this family. On the board, `packages/PressureLawsAndTaggedPacketsPartV` and `packages/PressureLawsAndTaggedPacketsPartVI` hold a filed text and a triage, and `packages/PressureLawsAndTaggedPacketsPartVII` and `packages/PressureLawsAndTaggedPacketsPartVIII` add a design review; none holds a README. The merge order has PressureLawsAndTaggedPackets at line 62 and this roadmap at line 63, and none of the four. The section ids cited (2.3, 2.4, 4.8; 1.3, 1.6, 2.7, 3.11, 3.12, 3.13; 2.5, 3.8, 4.11; 1.1, 2.3, 2.5, 3.6, 3.7, 3.8) are therefore ids that no heading carries; the Conventions paragraph "The other parts" (README line 21) states them as fact ("Part V's §§3, 4 and 8 are its 2.3, 2.4 and 4.8"), while the triage of Part VI itself keeps a contiguous fallback (1.1–1.6, 2.1–2.2, 3.1–3.5) under which its §11 would be 3.3, not 3.11.

   What the four parts were filed to state does cover every use: I read the filed sections named in the table below and each states what this roadmap takes, with hypotheses that cover the use. So the mathematics has an intended owner; the roadmap text does not.

   The repair is one of sequencing, and it cannot be made inside this folder alone. Either this package waits until the four parts have packaged READMEs and stand before it in the merge order, and its citations are then resolved against those READMEs (ids, clause letters and hypotheses, section by section); or the notions it consumes are stated here as targets, which would re-plan four roadmaps and is not what the filed text asks. The first is the smallest change. Until then the Conventions sentence should say that the ids are those the four parts are expected to take, not that they are theirs.

2. **F02** (P2) The citations of Parts V–VIII are written without a section sign, so the dependency check and the section check read none of the 57 edges and place this roadmap directly after Part I

   The merge order built from the `*Needs:*` lines is wrong, and nothing reports it. The dependency check prints `depcheck: 89 roadmaps, 379 edges, 0 problem(s)` and the section check `0 finding(s)`, with PressureLawsAndTaggedPackets the only roadmap it read citations against. Compare the two forms in one line (4.11, README line 328): `PressureLawsAndTaggedPackets §2.9; PressureLawsAndTaggedPackets §2.10; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; …`. The signed citations are seen and resolved; the unsigned ones are dropped. Several of the dropped ids are also section numbers of this roadmap (2.4, 2.5, 1.1, 1.3, 3.7, 3.8, 4.11), which is the case in which the tools are known to lose an id that carries no sign.

   The smallest repair is to write every one of them as the Part I citations are written, `PressureLawsAndTaggedPacketsPartV §2.4`, in the `*Needs:*` lines and the Dependencies paragraphs. The checks will then report each as unresolved for as long as R01 stands, which is the true state; a form chosen so that a check stays silent is not a repair of what the check would say.

Two findings, both about supply and neither about the mathematics: four of the five supplier roadmaps do not exist as roadmap texts (R01), and the form in which they are cited hides those edges from the dependency and section checks (R02). Every statement, route and Check was recomputed and found correct; five small corrections and two format notes follow, none blocking.

## C01 — The Lean module docstring says "Stated here, all of Layer 2", and the Conventions call six Layer 2 statements "the headline theorems of Layer 2", while the Summary names one

A reader matching the file to the README finds that 2.5(c) is in Layer 2 and is listed three lines further down the same docstring as not statable, that 2.4(c), 2.6(c), (d) and (f) are not stated either, and that of the six theorems stated only the payment theorem 2.6(e) is among the four headlines of the Summary. Say "Stated here, from Layer 2:" in the docstring (`Suggested.lean` line 13), and in the Conventions paragraph "Formal statements" (README line 31) say that the file states the payment theorem and the five results of Layer 2 that the token recursion rests on. None of the five follows in one step from the library (each was recomputed below), so none is padding.

## C02 — The statements and Checks of 1.1, 1.2, 1.3 and 3.8 speak of points, slices and hues, which are Part V's §3, and their needs lines do not list it

1.1(a) ends "at every point o", 1.3(a) quantifies over hues and points, 3.8 over hues through Sound; 3.7 and 3.9 do list the section (as `PressureLawsAndTaggedPacketsPartV 2.3`), the other four reach it only through Part VI 1.6 or Part VIII. Add it to the needs lines of 1.1, 1.2, 1.3 and 3.8 and to the two Dependencies paragraphs.

## C03 — Three citations of the filed text lost their section when they were carried

The filed text (board issue 40990, its Scope paragraph and its §11) names where Part X uses this part: its §11 for the reserve and the response table, its §8(b) for the lane transaction, its §5(f) for the clauses of the upshot, and its §10(f) for the supply of valid layouts. The README's "Downstream consumers" and the comparison of 4.11 name Part X without sections. The filed §11 also places "tint = ϖ on the lanes j ≥ m only" at Part V §9, where the README cites Part V 4.8(c); the definition of tint is in the filed §8(c) of Part V, so the README's pointer is to the definition, and the filed one to its use in the gate step. Since Part X has no text yet these are not resolvable ids; when it has, restore them.

## C04 — In the third Check of 4.10 "every slice of Y − Z vanishes" means the slices at points only

Like on the trivial hue asks that the slice at every point vanish (points have rate r_o > 0); it asks nothing of other slices. The README's own Check of 1.3 depends on this: the constant 1 is like 0 on every hue because its slice at every point is 0, yet 1 ≠ 0. Write "the slice of Y − Z at every point vanishes", and "agree at every point" for "agree slice by slice".

## C05 — 2.4(a), 2.4(d), 2.6(b) and 2.6(e) are stated for an allocation to any triple, where the filed text states them for a share

This is a generalisation and it is true: the routes of 2.4(d), 2.6(b) and 2.6(e) use only the three clauses of an allocation (I recomputed each without the share hypotheses; s_j > 0 follows from n_j > 0 and n_j ≤ 50·s_j·k), and it makes the README agree with the Lean predicate. The filed case is kept by the sentence "the token recursion allocates to shares" of 2.4(a). It would help a reader comparing with the source to say in that sentence that the source's allocations are of shares, so that the filed statements are visibly the case s a share of the ones stated.

## N01 — In 4.10 and 4.11 the letter R is both the stage ("Let R be a stage over K", A_R) and the response table ("sized for (m, A, R), R a response table", "valid for (…, A, B, C, R)"), and A is both the real parameter and the algebra A_R. A second letter for the table would remove the clash.

## N02 — In the Summary's lane headline "a layout valid for both" does not say for both of what (the fuel constant B_f and the table, presumably).

## Supplier citations of the changed sections

Every section is new. Part I was read at the head of its open pull request; for Parts V–VIII the last two columns record what their filed texts hold, which is all there is to read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 2.7 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | knives, the selector and Cuts (filed §7) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.12 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Fuel (C ≥ 1, D ≥ 1, 10^6 + D ≤ C) and the binary selector at width a + b + Cg (filed §12, §12(c)) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.13 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | cut words, Reads, reading a word at width a + C(g + |u| + 1)|u| (filed §13, §13(b)) |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | interior vectors, corner knife, triform, difference formula, value −2·e_p(x) on positive square roots of 1, the triform at a watch (filed §1(a), (b), (d), (f)) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.12 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Fuel (C ≥ 1, D ≥ 1, 10^6 + D ≤ C) and the binary selector at width a + b + Cg (filed §12, §12(c)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.13 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | cut words, Reads, reading a word at width a + C(g + |u| + 1)|u| (filed §13, §13(b)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.3 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | resolutions ρ ≥ 32 (filed §3(a)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.5 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | tiles: integer signals of size 10^25·ρ, cut words of length 6, soundness, reads of a sound tile (filed §5(a), (c)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.6 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | out pairs and output words of length 2 (filed §6(a)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | shares, children, Spare, patches, value, Replaces, Funded (filed §7(a)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | pages (at most e^(10^12·ρ)), folios, soundness, Eval and its three laws, signs, the reference folio at Get(ρ + 1) (filed §8(a)–(c)) |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 1.3 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.6 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Like, tracks, On, Window and their laws (filed §6(a)–(b)) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.12 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Fuel (C ≥ 1, D ≥ 1, 10^6 + D ≤ C) and the binary selector at width a + b + Cg (filed §12, §12(c)) |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | shares, children, Spare, patches, value, Replaces, Funded (filed §7(a)) |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | pages (at most e^(10^12·ρ)), folios, soundness, Eval and its three laws, signs, the reference folio at Get(ρ + 1) (filed §8(a)–(c)) |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | interior vectors, corner knife, triform, difference formula, value −2·e_p(x) on positive square roots of 1, the triform at a watch (filed §1(a), (b), (d), (f)) |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | shares, children, Spare, patches, value, Replaces, Funded (filed §7(a)) |
| 2.5 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 2.6 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.3 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | stages, points with rate and slice, ports, hues, Slope (filed §3(d)–(e)) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 1.6 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Like, tracks, On, Window and their laws (filed §6(a)–(b)) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 3.7 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | shares, children, Spare, patches, value, Replaces, Funded (filed §7(a)) |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 3.8 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.3 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | the slice of 1 vanishes at every point (filed §3(d)) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.6 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Like, tracks, On, Window and their laws (filed §6(a)–(b)) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.12 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Fuel (C ≥ 1, D ≥ 1, 10^6 + D ≤ C) and the binary selector at width a + b + Cg (filed §12, §12(c)) |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: PressureLawsAndTaggedPacketsPartVIII has no README anywhere (R01) | in its filed text only | pages (at most e^(10^12·ρ)), folios, soundness, Eval and its three laws, signs, the reference folio at Get(ρ + 1) (filed §8(a)–(c)) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.3 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | stages, points with rate and slice, ports, hues, Slope (filed §3(d)–(e)) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.12 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Fuel (C ≥ 1, D ≥ 1, 10^6 + D ≤ C) and the binary selector at width a + b + Cg (filed §12, §12(c)) |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | yes, at the head of its open pull request (4300cfd) | yes | designs with M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.3 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | stages, points with rate and slice, ports, hues, Slope (filed §3(d)–(e)) |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 4.10 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.6 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Like, tracks, On, Window and their laws (filed §6(a)–(b)) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 3.11 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Width and its laws: products, sums of two and of #s signals, bounded constants, integer signals (filed §11(a)) |
| 4.10 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: PressureLawsAndTaggedPacketsPartVII has no README anywhere (R01) | in its filed text only | Pure(L, p, y) (filed §5(b)) |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes, at the head of its open pull request (4300cfd) | yes | Scale(m, L, a) and Cube(w) |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes, at the head of its open pull request (4300cfd) | yes | designs with M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.11 | PressureLawsAndTaggedPacketsPartV 2.4 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | watches, games, scopes, Win, Get, integer signals, live games, the rules for pairs, batches, chaining and families (filed §4(a)–(c)) |
| 4.11 | PressureLawsAndTaggedPacketsPartV 4.8 | no: PressureLawsAndTaggedPacketsPartV has no README anywhere (R01) | in its filed text only | modes and admissibility (filed §8(b)); Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity (filed §8(c)) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 1.6 | no: PressureLawsAndTaggedPacketsPartVI has no README anywhere (R01) | in its filed text only | Like, tracks, On, Window and their laws (filed §6(a)–(b)) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: PressureLawsAndTaggedPacketsPartVII has no README anywhere (R01) | in its filed text only | Pure(L, p, y) (filed §5(b)) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 3.8 | no: PressureLawsAndTaggedPacketsPartVII has no README anywhere (R01) | in its filed text only | the prefix relation with its track and specialize clauses (filed §8(a)) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 4.11 | no: PressureLawsAndTaggedPacketsPartVII has no README anywhere (R01) | in its filed text only | prefix fuel, B = 1000·β(C, W), the integral transaction, the multipliers lemma (filed §11(b)–(d), β in §10) |

## Dependency and section checks

Dependency check: `depcheck: 89 roadmaps, 379 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

Section check: it reads the citations of PressureLawsAndTaggedPackets against the head 4300cfd of the open pull request that adds it, and reports `sections: 0 finding(s) against 84107ad6de3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Both are silent because of R02, not because the edges resolve.

## Declarations of Suggested.lean

No `variable`, `include` or instance context anywhere in the file: every binder is in the declaration's own signature, and the elaborated types agree with the source text of the file.

| declaration | README | context and binders | compared | result |
| --- | --- | --- | --- | --- |
| `Allocation` | 2.4(a) | `k : ℕ`, `s : Fin 3 → ℝ`, `n : Fin 3 → ℕ`; Prop | total, n_j ≤ 0.99k, abs(n_j − s_j k) ≤ 4, n_j ≤ 50 s_j k | same as README (any triple) |
| `precision` | 2.4(a) | `t : ℝ`, `k : ℕ` | 100(t + log k); at k = 0 it is 100t | same |
| `radius` | 2.4(a) | `t : ℝ`, `k : ℕ` | e^(−5t)/k; 0 at k = 0 | same |
| `Center` | 2.4(a) | `k : ℕ`, `a : ℝ` | abs(a − log k) ≤ 2 + 10^5/k; at k = 1, abs(a) ≤ 100002 | same |
| `exists_allocation` | 2.4(b) | 2 ≤ k; 0 ≤ s_j ≤ 0.95; sum 1 | shares only, as README | true (below) |
| `Allocation.center` | 2.4(d), fourth | allocation, 0 < n_j, Center k a | no t, as the route uses none | true |
| `Allocation.window` | 2.4(d), fifth | 32 ≤ t, 0 < n_j, r, q > 0, the two bounds | constants 1.001 and e^(−precision) | true |
| `exists_centerNet` | 2.5(a) | 32 ≤ t, 1 ≤ k | card ≤ e^(20(t + log k)), members centres, cover at 0.001·radius | true |
| `shape` | 2.6(a) | `k : ℕ` | k − √k/2 | same |
| `reserve` | 2.6(a) | `C : ℝ` | max(e^(10^6), 10^40·C) | same |
| `speed` | 2.6(a) | `A t : ℝ`, `thin : Bool` | e^(−t) or A·t | same |
| `bonus` | 2.6(a) | `A t`, `thin`, `k` | t + (A/100)·t·max(0, 10t − log k) or 0 | same |
| `cost` | 2.6(a) | `A t`, `thin`, `k` | speed·shape − bonus | same |
| `Allocation.shape_gap` | 2.6(b) | allocation, 0 < k | sum of shapes + √k/1000 ≤ shape(k) | true |
| `Allocation.payment` | 2.6(e) | 1 ≤ C, reserve C ≤ A, A ≤ t, 1 ≤ k, allocation | α_j ≥ 0, β ≥ 0, the two inequalities | true |

Headline theorems of the README: the correction theorem 1.3(b), the payment theorem 2.6(e), the token lemma 3.8, the lane theorem 4.11(d). Statable at the pins: 2.6(e) alone, and it is stated. The other three, with 2.5(c) and 3.9(a), (d), (e), are named in the module docstring with the carriers they lack; neither pinned library has games, stages, widths or designs, and no simple definition makes them statable. Padding: none (no declaration follows by one tactic or one library lemma, restates a definition or mirrors a Check).

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) width | C = 1, g = 32 (least values) | S + 3 = Σa + Cg + 2C + 3 against Σa + 2Cg: needs 2C + 3 ≤ Cg; 5 ≤ 32. Sums: e^S + e^(S+1) = 3.72e^S ≤ e^(S+2) = 7.39e^S | holds | none |
| 1.1(a) budget | three tasks at g + 2 | pair gives g + 1; pair of g + 1 and g + 2 gives g; e^(−34) ≤ 0.01 | holds | none |
| 1.1(b) width | C = 1, g = 32 | Σa − β + 2Cg + 4C + 2 against Σa − β + 4Cg: 2C(g − 2) − 2 = 58 ≥ 0 | holds | none |
| 1.1(c), its Check | g = 32 | 6·C·(32 + 7) = 234C ≤ 320C; 192C < 234C | holds, Check true | none |
| 1.2(c) widths | C = 1, ρ = 32 | B_j − 1 ≥ 10^25ρ as 10^26Cρ − 1 ≥ 10^25ρ; total Σα − β + 3·10^26Cρ + 6·10^14Cρ + 6C ≤ c − 10^29Cρ + … ≤ c − 10^12ρ | holds | none |
| 1.2(c) budgets | reads at 10^14ρ | 3 ≤ e^(9·10^13ρ − 1); chain: inner 10^14ρ − 1 ≥ 10^13ρ + 1 | holds | none |
| 1.2(d), its Check | K = ℚ, wide against focus | −1/2 ∉ ℤ; abs(−1/2) = 1/2 ≤ e^0 | holds, Check true | none |
| 1.2(e) | page count | e^(10^12ρ) ≤ e^(10^13ρ − 2ρ); sum of e^(10^12ρ) signals of width c − 10^12ρ has width c | holds | none |
| 1.2 Checks | constant children; s = (1/2, 1/2, 0), j = 2 | α = 0, β ≥ max(0, 10^29Cρ − c); s_2 = 0 ≤ e^(−ρ) | true | none |
| 1.3(b) budgets | ρ = 32 | pair at 2ρ gives 2ρ − 1; ρ + 1 ≤ 2ρ − 1; chain gives ρ | holds | none |
| 1.3 Check, sign | x positive, x² = 1 | e_o(x) − 3e_o(x) = −2e_o(x); factor 1/2 returns −e_o | true | none |
| 2.4(b) | s = (1/2, 1/2, 0), k = 2; s_0 < 1/50; k = 100, 101 | two coordinates ≥ 0.03; ρ′ ∈ {1, 2, 3}; n = (1, 1, 0); (k − 2)/50 ≥ k/100 from k ≥ 4; −2.9 < n_l − s_l k ≤ 4 | holds | none |
| 2.4(a) boundary | k = 0, k = 1 | k = 0: n = 0 allocates to every triple; k = 1: n_j ≤ 0.99 forces total 0 | Checks true | none |
| 2.4(d) third | n_j ≥ 1, t = 32 | 50k·e^(−100t)k^(−100) ≤ 50e^(−3200) < 1 | holds | none |
| 2.4(d) centre | any triple | δ = 200/n_j; 10^5/k + 200/n_j ≤ 10^5/n_j iff n_j/k ≤ 0.998; have 0.99 | holds for every triple | none |
| 2.4(d) window | t = 32, k = 2 | e^(−95t)k^(−98) ≤ 10^(−5); 1.001 + 0.001 = 1.002; 1.002·0.99 = 0.99198 < 1 | holds | none |
| 2.4 Check, variant | (1, 0, 1) for (1/2, 1/2, 0) | total 2, ≤ 1.98, distances ≤ 1; n_2 = 1 with s_2 = 0 | true | none |
| 2.5(a), its Check | t = 32, k = 1 | h = 100002, δ = 0.001e^(−160); count ≈ 2·10^8·e^160 = e^(179.1) ≤ e^640; 4·10^9 ≤ e^480 | holds, Check true | none |
| 2.5(c) cost | step k to k + 1 | e^(−10t)k^(−10) ≤ e^(−t)/(2k²) ≤ e^(−t)/(k(k + 1)); batch e^(20(t + log k)) ≤ e^(90(t + log k)) | holds | none |
| 2.6(b), its Checks | (34, 33, 33) of 100; shape linear | 1.003·√0.99 = 0.99797 < 1; Σshape = 91.34 ≤ 94.99; k + √k/1000 ≤ k fails | holds, Checks true | none |
| 2.6(c) | A = t = 1000; k = 0; k = 1 | thin, k = 0: −t − At²/10 ≤ −t; k = 1: 0.9At² ≥ t + 1; At/2 = 500000 ≥ 100001 | holds | none |
| 2.6(d) | not thin; thin with 10t ≤ log k; thin with 10t > log k | 10^32Ct√k ≤ 10^37Ct√k; k^(1/4) ≥ e^(2.5t) ≥ 10^35Ce^t; log 0.99 = −0.01005 ≤ −0.01; 1.1·10^32Ct ≤ 10^36Ct | holds | none |
| 2.6(e) | α_j = speed·shape(n_j), β = need | second inequality telescopes to speed·shape(k) − bonus(k) | holds for every triple | none |
| 2.6(f), reserve Check | C = 1 | abs(a) ≤ 100002 ≤ 10^6; log 10^40 = 92.10 < 93 < 100002 | holds, Check true | none |
| 3.7(b) | t = 32 | 1.001e^(−5t) ≤ e^(−4t); radius(t, 0) = 0 | holds | none |
| 3.7(c), (d) | s_j = 0 with n_j = 0 | log 0 = 0; child is v; zero difference has every width | holds | none |
| 3.8(a) step | k = 1; k ≥ 2 | e^a a slot by 2.6(f); precision(t, k) ≥ 32; allocations exist for k ≥ 2 only, k = 1 is the leaf | holds | none |
| 3.8(b), its Checks | bits 0 and 1 | signed forms 1, −1; back gives 0, 1; back′ gives 1, 0; allowance + 1 = 100001 ≤ 500000 | holds, Checks true | none |
| 3.9(a) Checks | empty family; one factor; two pushes | push(push(w, f), f′) = x ↦ w.e(x ∘ f′ ∘ f) | true | none |
| 3.9(d) | the choice of y | the outputs are taken at the full scope of the state reached, so one finite set F₀ serves every smaller scope; index type (finite subsets of K) in the universe of K | holds | none |
| 3.9 Check, pool | Ω = ℕ, x(ω) = 2^(−ω) | values in ℤ[1/2], bounded by 1, infinite range | true | none |
| 4.10 Checks | L = 1; L = 2, g = 32 | z_l + Bg; v_d + 64C; v_d + 2e^(−32) | true | C04 |
| 4.11(a) | bound | (16C_f + W + 1) ≤ 1000(16C_f + W + 1), g + log L ≥ 0 | holds | none |
| 4.11(b) | slots positive | u ≥ 1/A > 0 from A ≥ 1; t_τ ≥ g shrinks e^(−4g) to e^(−4t_τ); window around log r_o of radius radius(t_τ, m) > 0, m > 0 from Scale | holds | none |
| 4.11(d), its Checks | n_K = L = 1; m = 1, L = 2; C_f = 10^6 + 1, W = 0 | e^(−1) + 0.5 = 0.868 ≤ 0.9; ϖ^0·1 = 1, ϖ^0·ϖ = ϖ; B_f = 16000017000 | holds, Checks true | none |

## Verified sound

- Declarations read: 15 of 15, each against its README statement and its elaborated type; six theorems recomputed, all true as typed, at the README's generality.
- Targets read: 11 sections, 43 lettered clauses; every route recomputed with its constants.
- Checks tested: 31 of 31; all true, none vacuous (C04 is a matter of wording).
- Locators verified: 13 of 13 printed locators of OAI26RHE (3.6.5, Definition 3.120 and Lemma 3.121 on p. 250; Lemma 3.122 on p. 251 and its proof on pp. 251–254; the proof of the token lemma on p. 254; 3.6.8 on p. 257; Lemma 3.138 on p. 276; 3.6.14 on pp. 278–280 with Definitions 3.139 and 3.140 on pp. 278 and 279; 3.6.15 on p. 280; 3.6.16 on p. 282), and what the comparison paragraphs say of each. Of the declaration names on the OAI26lib Locator lines, 82 were found in Gate/Shares.lean, Gate/Sharing.lean, Gate/Reserve.lean, Gate/Tokens.lean, Gate/Vocabulary.lean, Gate/Perturb.lean and Layout.lean at commit 25d68c0, with statements that agree with the README clause by clause (hypotheses, constants, the order of quantifiers), and none of those files has `sorry` or an axiom.
- Sibling citations checked: 60 (table above); 3 resolve, at the open head of PressureLawsAndTaggedPackets; 57 do not (R01).
- Library names at the pin: `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `Nat.floor_le` and `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean) exist with the statements the README gives.
- Policy: the pull request changes only this package's folder; no supplier addition (`additions.json` is empty, and none is owed: the plan has no gap); no pull-request number, process word, `lemma`, `set_option`, sorry'd data, machine path or algorithm in the README or the Lean file; every section has a Locator and a needs line.
- Ownership: no declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap; no roadmap on main or at an open head states allocations of tokens, the potential k − √k/2, the token lemma or the lane transaction.
- Filed text: 11 sections compared (and the preamble, statuses and citations); departures: none. Every filed statement is carried with its hypotheses, constants and status (T1 throughout; 4.11(d) "proved in the collection's Lean development"). The filed citations of Part I §8 follow that text to PressureLawsAndTaggedPackets §§2.9 and 2.10, where the board placed it. C03 and C05 record three section pointers left out and one generalisation that contains the filed case.

## Not verifiable

- The ten declaration names of Gate/Correction.lean on the Locator lines of 1.1–1.3 (Game.triform, Game.triform_diff, Game.read6, Allows, Watch.Reads.fix, Game.correct_one, Width.half, Game.correct_folio, Correct, Game.correct): the sources service could not read that file ("an unrecognised file, not a document"). Four of them (Allows, Correct, Game.correct, Width.half) are used by name in Gate/Tokens.lean with the arguments the README gives them; the statements of 1.1 and 1.2(b), (c), (e) were checked by recomputing their routes, not against the file.
- Whether the READMEs of Parts V–VIII, once written, will carry the ids, clause letters and hypotheses cited here (R01).
- The supplier statements themselves (the rules of Get, the width laws, the selector, the reference folio, the integral transaction): read in the filed texts of Parts V–VIII, not reviewed here.
- Nothing was elaborated in this pass (a red-team pass runs no Lean); the types in the table of declarations were read from the file and from its recorded elaboration.

Source independence: 9 passages compared with 2 sources (seven of OAI26RHE at its locators, two docstrings against OAI26lib), none shared beyond section titles given as titles and formulas; largest share OAI26lib, all 11 Locator lines (about 105 declaration names) against about 24 printed locators of OAI26RHE; contents compared with OAI26lib: its seven files correspond in turn to runs of sections (see the human reviewers' section), in an order the needs lines force except between Layers 1 and 2 and between 2.5 and 2.6; contents compared with OAI26RHE: independent.

Research link: Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and of the perturbation lemma (Lemma 3.138) of OpenAI (2026), which that manuscript uses for its packet estimates toward the Riemann hypothesis for elliptic curves over ℚ; rests on the README's comparison paragraphs and on OAI26RHE 3.6.5 and 3.6.14, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): every headline is carried by the OpenAI collection's Lean development (Gate/Tokens.lean, Gate/Vocabulary.lean, Gate/Perturb.lean, Gate/Reserve.lean read), which meets the tests of published and personal mathematics and of importance; no refereed source exists (OAI26RHE is an unrefereed preprint, read). Field: number theory, mathematics. Authors: OpenAI; no match with the pull request's author.

## Source issues

- none

## For the human reviewers

- **Merge order.** This roadmap stands at line 63 of the merge order, after PressureLawsAndTaggedPackets; its suppliers PressureLawsAndTaggedPacketsPartV–PartVIII are absent from the order and have no README on the board (R01, R02).
- **Licence.** Eight definitions of `Suggested.lean` (`precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus`, `cost`) have the names and bodies of declarations of openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate/Shares.lean and Reserve.lean (Apache-2.0, no copyright line in the files).
- **Arrangement.** Sections correspond to files of OAI26lib by runs: 1.1–1.3 ↔ Gate/Correction, 2.4 ↔ Gate/Shares, 2.5 ↔ Gate/Sharing, 2.6 ↔ Gate/Reserve, 3.7–3.8 ↔ Gate/Tokens, 3.9 ↔ Gate/Vocabulary, 4.10–4.11 ↔ Gate/Perturb. The filed text (board issue 40990) asks for a restatement of that development.
- **Not tested.** Gate/Correction.lean of OAI26lib could not be read through the sources service; the wording and locators of 1.1–1.3 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d74d6153e199887070e8b38c68ec64b0904740d6", "job": "RT-PressureLawsAndTaggedPacketsPartIX~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
