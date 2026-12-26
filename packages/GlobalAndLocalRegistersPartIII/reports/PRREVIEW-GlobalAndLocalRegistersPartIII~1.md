# Review of GlobalAndLocalRegistersPartIII (pull request #9274 at 34199d2)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, on how the supplier citations are written. The sampled statements, Checks and routes recompute, the manuscript and library locators match the texts, and every supplier section cited at an open head states what it is used for. The finding: the 80 citations of HyperfiniteLengthCategories, its Part II and its Part V on the *Needs:* lines and in the Dependencies paragraphs have no section sign, so the repository's tools read none of them. There are two small corrections, both to the pull request's description, and no format notes. Two questions are left for the human reviewers: a licence notice, and the order of merging behind three suppliers that have no pull request yet.

## R01 (P2) — The citations of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV on the *Needs:* lines and in the Dependencies paragraphs have no section sign, so the tools drop all of them and the three supplier edges are lost

The project schedules work and builds the merge order from these lines. As written, nothing records that Layers 1–4 rest on the three HyperfiniteLengthCategories roadmaps. The section check also passes, although it would otherwise report these suppliers as unresolved: they are neither on main nor in an open pull request. The citations are written as a bare roadmap name and number, for example `HyperfiniteLengthCategoriesPartII 2.6`: 40 on the *Needs:* lines of 1.1, 1.2, 1.3, 1.4, 2.5, 2.6, 2.7, 2.8, 3.11, 3.13, 4.15 and 4.16 (README lines 74, 96, 115, 136, 173, 200, 226, 261, 349, 394, 458 and 491), and 40 more in the Dependencies paragraphs (lines 154, 281, 411 and 513). I ran the repository's own citation reader, `.github/scripts/gen_umbrella.py` (`Tree.refs`, which the section check uses), on the README at this head. On the *Needs:* line of 1.1 it reads GlobalAndLocalRegisters §§2.5 and 2.6 and nothing of the twelve HyperfiniteLengthCategories citations. On the line of 3.11 it reads §§1.2, 1.4 and 3.9 and none of the four HyperfiniteLengthCategories citations. Every unsigned citation on the 16 lines is dropped the same way. Several of these numbers (1.1, 1.2, 1.4, 2.5, 2.6, 2.7) are also this roadmap's own section numbers, which is the case in which the tools discard an id that carries no sign.

The fix is to write each citation with its roadmap's full name and a sign, as the Routes already do. On the line of 1.1, for example: `HyperfiniteLengthCategories §§2.5 and 4.9; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 and 4.10–4.12; HyperfiniteLengthCategoriesPartV §§1.1, 1.2 and 1.4`, and likewise on the other fifteen lines. The section check will then report these citations unresolved until the three roadmaps have pull requests. That is their actual state, and it holds this roadmap behind its suppliers, which the unsigned form hides.

## C01 — The description says that everything named in the README that is not on main is a consumer, but three suppliers are neither on main nor in a pull request

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV are prerequisites on twelve *Needs:* lines. None of them is on main or in an open pull request, and the merge-order paragraph does not list them. A text that would be right: "HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV, which the *Needs:* lines cite, have no pull request yet and must reach main before this roadmap; every other roadmap the README names without a section is a consumer."

## C02 — The description says the Lean file states definitions and theorems, but it states none

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". `Suggested.lean` declares nothing: its namespace is empty (lines 49–51), and its docstring explains that no headline is statable at the pins. A text that would be right: "`Suggested.lean` states no declaration: none of the four headlines is statable at the pins, and its docstring names what each lacks."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 reads | On(false); constant reader M; two-point I with readers 1, 2 | On(false) fails by GlobalAndLocalRegisters §2.6(b); eval M = M not moderate, res M = 0 (junk); sum 3 = res 1 + res 2, average 3/2 | holds | none |
| 1.2 stages | token of depth 2A; of depth J; empty stage | 2A ≤ 2¹·A so ≼ A, and J > 2A; J ≼ A contradicts A ≺ J; empty index of cardinality 0 is small | holds | none |
| 1.3 windows | empty stage; context with a slot aux(a) | Window iff some menu has Prices; the empty menu does at good worlds; aux(a) is no key(t), so no window | holds | none |
| 1.4 rates | active token of volume 0; empty stage; Blanket at d = 0 | 0 ≤ rate ≤ res 0 = 0; rate 0; abs(p(c, v, 0, 0)) ≤ 0·M^20 = 0 | holds | none |
| 2.5(a) | a = 0; err = 0; table −1 on one-slot contexts, c of two slots, err = 2, a = −1 | abs(fare(step 0)) ≤ 0; centre (−1)(−1−1) = 2, fare 0, abs(0 − 2) = 2 ≤ 1·2; Local: 0 ≤ 2 − s₁ − s₂ | holds; centre's sign not forced | none |
| 2.7(b) | injective f at a = −1, 1; constant f; gap at a = 0, b = 1 | fare(tap −1) = res 0·rate = 0; fare(tap 1) = rate = h; h(const) = 0; 0 ≤ h − fare(tap 1) | holds | none |
| 2.8(d)/(e) | empty family; y = z = x; pair stitch | ent ≤ 0 + 0; ent ≤ 2·ent gives ent ≥ 0; generators (0, sym_i), (1, y), (1, z) give a sum above ex(1, (y, z)) ≥ ex(1, x) | holds | none |
| 3.9 | ℤ/4, code b₁ + 2b₂, s₁ ≥ s₂ and s₁ < s₂ | s₁ < s₂: pairs (1,1), (0,1) agree on high digits 0, 0; y − y′ = 0, 3 with high digits 0, 1: not additive | holds | none |
| 3.10(a) | one slot, start −H < 0 | reveals(s) reads only at depth −H; ex(−H, id) ≤ reveals(s) holds, ex(H, id) ≤ reveals(s) fails | holds | none |
| 3.11 | late(x, Γ) with one slot; empty stage | s and s + Γ moderate would make Γ moderate; empty bed ready for every d | holds; moderate d sufficient, not necessary | none |
| 3.12 | zero link; f into y ⊔ w | mix(0) = code_y∘snd, h = rate(y): equality; h(mix f) ≤ rate y + rate w = rate(y ⊔ w) | holds | none |
| 3.13 | empty product | empty stage, rate 0, every read constant of entropy 0 ≤ 0: flat | holds | none |
| 4.14 | t ⊠ 0; 0 on late(x, d) | price(t∘fst) = price t + 0; gross(0) moves by res(d)·rate, price(0) = 0 | holds | none |
| 4.15(b)/(d) | starts 0, u = ex(0, id), t = ex(1, id), d = 1; d = Γ | gross u = 0, gross t = rate, gross 0 = 0: rate ≤ 0 + rate, equality; at Γ, res Γ = 0 gives rate ≤ 0, false | holds; moderate d needed | none |
| 4.16(a)/(b) | t = 0; t = s ⊠ 0 | price u ≤ price(0 ⊠ u) = price u; price s ≤ price s + 0 | holds, equalities | none |
| 4.16(c)/(d) | f = 0 | twist(0) = snd, both sides price t; t∘0 and 0 each ≤ the other, 0 ≤ price t | holds | none |
| 4.16(e) | s = pair(pair(k, g), pair(0, f)); g = k; g = 0 | twist(id) twice: (−k, f − g), then f − g + k; g = k gives (d); g = 0 gives f + k | holds | none |
| Headline Entropy | sound c, injective f; single(s) | scene(step 1) ≤ ex(1, f) gives h(f) = rate(c); h(id) = rate(s) on single(s) | holds | none |
| Headline Shifts | late(t, d), then −d | gross(late t) ≤ gross t + res d·rate, and ≥ by res(−d) = −res d; late(0, d) = 0 | holds | none |
| Headline Deleting | d = max(B + H, 0) | B ≤ d − H; gross(t∘ι₁) + gross u + res d·rate ≤ gross(t + u∘snd) + res d·rate | holds | none |
| Headline Substitution | (R1) with φ = 0, ψ = −f | t∘f ≤ t∘(−f) = (t∘twist f)∘ι₁; then (b) and (c) | holds | none |
| Twist convention | ℤ/3, f = id, (a, b) = (1, 2) | b − f(a) = 1; other sign −1 = 2 | pinned | none |
| 4.16 comparison | EntropyAndSourceCoding §1.4 first statement, X′ = −Y, Z′ = f(X), W′ = 0 | H(Y) + H(ψ f(X)) ≤ H(f(X) − Y) + H(ψ Y), as stated | holds | none |
| R01 citations | the *Needs:* lines of 1.1 and 3.11 | repository parser: 0 of 12 and 0 of 4 HyperfiniteLengthCategories citations read | edges lost | R01 |

Downstream use: substitution 4.16(d), 11 clauses: input z → GlobalAndLocalRegisters §2.5; eye ω → GlobalAndLocalRegisters Conventions, HyperfiniteLengthCategoriesPartV §1.2; beds and readiness → 3.11; link f, mix(f) → 3.12(a); timely → 3.9(a); h → 2.7(a); rate(y) → 1.4(b), 3.11; admissible → 3.12(b); test on y and pull-back → 4.14(a), PressureLawsAndTaggedPackets §1.6; good (additive, qualified, bounded, moderate) → PressureLawsAndTaggedPacketsPartIV §1.1, GlobalAndLocalRegisters §1.2(a), HyperfiniteLengthCategoriesPartII §1.2(d); price and ≤ in R_G → 4.14(a), 2.5(b), 1.1(a), HyperfiniteLengthCategoriesPartII §2.6.
Downstream use: deletion 4.16(a), 7 clauses: beds x, y and x ⊔ y → 3.11; ready → 3.11; ι₁ = pair(id, 0), snd → 3.12(a); t + u∘snd → PressureLawsAndTaggedPackets §1.6; good → 4.14(a); price → 4.14(a); sum and ≤ in R_G → HyperfiniteLengthCategoriesPartII §2.6.
Downstream use: subadditivity 2.8(d), 6 clauses: sound stage → 1.2(c); exact reads → 2.7(a); internal determination → HyperfiniteLengthCategories §2.5; small internally finite I → HyperfiniteLengthCategoriesPartII §§2.7(d) and 4.12(a); residue sum → HyperfiniteLengthCategoriesPartII §4.12(b); h → 2.7(a). In Lean: none statable at the pins; the docstring names each missing carrier, and no supplier on main declares one.

- Source locators: 9 OAI26TSF locators read at their printed pages 277–284 (Definitions 10.12, 10.13, 10.15, 10.16, the four laws, Theorem 10.14, Section 10.2.3); 17 OAI26lib locator lists, about 250 named declarations, all found in the cached files; the statements of Scan, Marginal, Tempo, Shear, Sink, Mirror, Slab and Song read against 2.7–4.16; none of the 18 files contains sorry, axiom or native_decide.
- Library at the pins: Mathlib `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean) and `Function.LeftInverse` (Lean core, Init/Data/Function.lean) exist. The pinned Tau Ceti has no stitching, no LocalCore, no price reader and no residue field at a scale.
- Cross-roadmap citations: 110 citations on *Needs:* lines, of 30 distinct sections. 16 were resolved at the open heads (GlobalAndLocalRegisters e7d3cee, SimultaneousFeasibilityOfPrices a3ca37f, ActivationOfProjectedProducts ecc04ee, PressureLawsAndTaggedPackets 4300cfd, PressureLawsAndTaggedPacketsPartIV 9924448) and 14 in the HyperfiniteLengthCategories board designs. The comparisons with EntropyAndSourceCoding §1.4 (added at the PressureLawsAndTaggedPacketsPartV head) and with PressureLawsAndTaggedPacketsPartIV §1.1(e)–(f) were recomputed.
- Automatic checks: every check passed at this head. My own runs: the dependency check printed `depcheck: 156 roadmaps, 811 edges, 0 problem(s)`, and the section check printed `sections: 0 finding(s) against 1137a882c13a` (it reads no HyperfiniteLengthCategories citation; see R01).
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalAndLocalRegistersPartIII/Suggested.lean` exits 0 with no output. The file has no declarations, so the `#check @name` comparison had nothing to compare, and no padding probe applies.
- Filed text: 19 sections compared (scope with statuses and suppliers, notation with (S1)–(S3), §§1–17); departures: none. Added beside the filed statements are 2.8(e) and 4.15(d), read from the library's proofs (`local_many`, `Song.tiny`); 4.16(e) writes k for the filed h.
- Overlap check: read GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProducts (the lists of roadmaps on main and of results are empty); nothing is shared. SimultaneousFeasibilityOfPrices §§5.18–5.19 are statements at a sound wallet, and ActivationOfProjectedProducts §4.11(c) is entropy at a foot. This roadmap owns the residue prices of beds.
- Ownership against open pull requests: checked through the open heads and `roadmaps grep`; no other roadmap declares or plans stages, beds, admissible links or prices of tests on beds.

Source independence: 14 passages compared with 2 sources (the 9 manuscript locators and 5 library docstrings and structures). No wording is shared beyond the forced dozen-word definition of entropy (at most 6 consecutive words, Definition 10.12). Largest share: OAI26lib, 18 of 27 source mentions. Contents compared with OAI26lib FQ/Press: its 17 files map one to one onto 1.1–4.16, in an order of its import graph. The *Needs:* chain 1.1→1.3→1.4→2.5→2.6→2.7→2.8→3.12→3.13→4.14→4.15→4.16 forces that order except for the placement of 1.2, 3.9 and 3.10, and the layers group the sections as filed.

Research link: 4.16 states the deletion and substitution inequalities that OAI26TSF Section 10.2.3 (OpenAI, 2026, unrefereed) proves toward its Theorem 10.14, a step of its argument for the finiteness of Ш of abelian varieties over number fields. This rests on the README's Summary and on OAI26TSF pp. 277–284, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests: OAI26lib (openai/math at 25d68c0, unrefereed, read in the cache) carries every headline (Scan.le_rate, Scan.inj, many_le, local_many, Song.price_late, Song.triangle, Song.dpi, Song.tern); 4.15(d) is Song.tiny's own argument at moderate d. Field: mathematics. No source author matches CBirkbeck.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §2.5 | yes, open head e7d3cee | yes | inputs; 1 ≤ A ≺ J, 1 ≺ Γ, (b) 0 ≤ Γ ≤ M |
| 1.1 | GlobalAndLocalRegisters §2.6 | yes, open head e7d3cee | yes | needed tickets, Done, empty-menu ticket, (b), (c) evaluation rule |
| 1.1 | HyperfiniteLengthCategories 2.5 (no §) | board design only; no pull request, not on main | yes | transfer and ★ |
| 1.1 | HyperfiniteLengthCategories 4.9 (no §) | board design only; no pull request, not on main | yes | plots, legal elements |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 (no §) | board design only; no pull request, not on main | yes | ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 (no §) | board design only; no pull request, not on main | yes | R_G, val, res; res(−x) = −res x; res = 0 off moderate |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 (no §) | board design only; no pull request, not on main | yes | (a) plots of R_G, (d) small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 (no §) | board design only; no pull request, not on main | yes | internal finite-support measures, slim |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11 (no §) | board design only; no pull request, not on main | yes | moderate mass, residue integral, (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 (no §) | board design only; no pull request, not on main | yes | (a) small types, (b) residue sums |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.1 (no §) | board design only; no pull request, not on main | yes | (b) worlds and Read |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.2 (no §) | board design only; no pull request, not on main | yes | (a) observers, (d) ready |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.4 (no §) | board design only; no pull request, not on main | yes | (a) eval legal, (b) linear, (c) bounded readers, (e) blends |
| 1.2 | GlobalAndLocalRegisters §2.5 | yes, open head e7d3cee | yes | inputs; 1 ≤ A ≺ J, 1 ≺ Γ, (b) 0 ≤ Γ ≤ M |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head a3ca37f | yes | contexts, reveals, clocks, tables, ent_p, rate_p, catalogs |
| 1.2 | SimultaneousFeasibilityOfPrices §1.2 | yes, open head a3ca37f | yes | tokens, depth, Fits_m, token catalog |
| 1.2 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head a3ca37f | yes | good tokens, menus, Clamp, Blanket, Prices, joints, Adds, tickets |
| 1.2 | HyperfiniteLengthCategories 2.5 (no §) | board design only; no pull request, not on main | yes | transfer and ★ |
| 1.2 | HyperfiniteLengthCategories 3.6 (no §) | board design only; no pull request, not on main | yes | internal maps, internal finiteness |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 (no §) | board design only; no pull request, not on main | yes | ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 (no §) | board design only; no pull request, not on main | yes | (a) plots of R_G, (d) small types |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 (no §) | board design only; no pull request, not on main | yes | (a) small types, (b) residue sums |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes, open head e7d3cee | yes | price readers, Blanket at every world, (b) capped quotes, (c) good worlds |
| 1.3 | GlobalAndLocalRegisters §2.5 | yes, open head e7d3cee | yes | inputs; 1 ≤ A ≺ J, 1 ≺ Γ, (b) 0 ≤ Γ ≤ M |
| 1.3 | GlobalAndLocalRegisters §2.6 | yes, open head e7d3cee | yes | needed tickets, Done, empty-menu ticket, (b), (c) evaluation rule |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f | yes | reindexing, Invariant, LocalCore (zero, stitch, cold scaling), Local |
| 1.3 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head a3ca37f | yes | scale with G^64 ≤ M, for (S1) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head a3ca37f | yes | good tokens, menus, Clamp, Blanket, Prices, joints, Adds, tickets |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | yes, open head a3ca37f | yes | tokens, depth, Fits_m, token catalog |
| 1.3 | HyperfiniteLengthCategories 2.5 (no §) | board design only; no pull request, not on main | yes | transfer and ★ |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 (no §) | board design only; no pull request, not on main | yes | ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes, open head e7d3cee | yes | price readers, Blanket at every world, (b) capped quotes, (c) good worlds |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head a3ca37f | yes | contexts, reveals, clocks, tables, ent_p, rate_p, catalogs |
| 1.4 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f | yes | reindexing, Invariant, LocalCore (zero, stitch, cold scaling), Local |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head a3ca37f | yes | good tokens, menus, Clamp, Blanket, Prices, joints, Adds, tickets |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 (no §) | board design only; no pull request, not on main | yes | R_G, val, res; res(−x) = −res x; res = 0 off moderate |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 (no §) | board design only; no pull request, not on main | yes | (a) small types, (b) residue sums |
| 1.4 | HyperfiniteLengthCategoriesPartV 1.4 (no §) | board design only; no pull request, not on main | yes | (a) eval legal, (b) linear, (c) bounded readers, (e) blends |
| 2.5 | GlobalAndLocalRegisters §1.2 | yes, open head e7d3cee | yes | (a) qualified tests and their closure; (d) admits(book, v) |
| 2.5 | GlobalAndLocalRegisters §1.3 | yes, open head e7d3cee | yes | price readers, Blanket at every world, (b) capped quotes, (c) good worlds |
| 2.5 | GlobalAndLocalRegisters §2.5 | yes, open head e7d3cee | yes | inputs; 1 ≤ A ≺ J, 1 ≺ Γ, (b) 0 ≤ Γ ≤ M |
| 2.5 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f | yes | reindexing, Invariant, LocalCore (zero, stitch, cold scaling), Local |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head a3ca37f | yes | scale with G^64 ≤ M, for (S1) |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head a3ca37f | yes | good tokens, menus, Clamp, Blanket, Prices, joints, Adds, tickets |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 (no §) | board design only; no pull request, not on main | yes | ≼, ≺, ≤ₐ, =ₐ and their laws |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 (no §) | board design only; no pull request, not on main | yes | R_G, val, res; res(−x) = −res x; res = 0 off moderate |
| 2.6 | GlobalAndLocalRegisters §1.2 | yes, open head e7d3cee | yes | (a) qualified tests and their closure; (d) admits(book, v) |
| 2.6 | GlobalAndLocalRegisters §1.3 | yes, open head e7d3cee | yes | price readers, Blanket at every world, (b) capped quotes, (c) good worlds |
| 2.6 | GlobalAndLocalRegisters §2.5 | yes, open head e7d3cee | yes | inputs; 1 ≤ A ≺ J, 1 ≺ Γ, (b) 0 ≤ Γ ≤ M |
| 2.6 | GlobalAndLocalRegisters §2.6 | yes, open head e7d3cee | yes | needed tickets, Done, empty-menu ticket, (b), (c) evaluation rule |
| 2.6 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head a3ca37f | yes | blocks and cost |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head a3ca37f | yes | scale with G^64 ≤ M, for (S1) |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head a3ca37f | yes | good tokens, menus, Clamp, Blanket, Prices, joints, Adds, tickets |
| 2.6 | SimultaneousFeasibilityOfPrices §2.9 | yes, open head a3ca37f | yes | (b) Same, (d) taps along reindexings and factors |
| 2.6 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 (no §) | board design only; no pull request, not on main | yes | ≼, ≺, ≤ₐ, =ₐ and their laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 2.7 | GlobalAndLocalRegisters §1.2 | yes, open head e7d3cee | yes | (a) qualified tests and their closure; (d) admits(book, v) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head a3ca37f | yes | stitching; (f) the left rule |
| 2.7 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 2.7 | ActivationOfProjectedProducts §2.3 | yes, open head ecc04ee | yes | (d) stitching and its passage to larger tests, pull-backs, shifts, sums |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 (no §) | board design only; no pull request, not on main | yes | R_G, val, res; res(−x) = −res x; res = 0 off moderate |
| 2.8 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head a3ca37f | yes | contexts, reveals, clocks, tables, ent_p, rate_p, catalogs |
| 2.8 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f | yes | reindexing, Invariant, LocalCore (zero, stitch, cold scaling), Local |
| 2.8 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head a3ca37f | yes | stitching; (f) the left rule |
| 2.8 | SimultaneousFeasibilityOfPrices §2.9 | yes, open head a3ca37f | yes | (b) Same, (d) taps along reindexings and factors |
| 2.8 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 2.8 | ActivationOfProjectedProducts §2.3 | yes, open head ecc04ee | yes | (d) stitching and its passage to larger tests, pull-backs, shifts, sums |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 2.8 | HyperfiniteLengthCategories 4.9 (no §) | board design only; no pull request, not on main | yes | plots, legal elements |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 (no §) | board design only; no pull request, not on main | yes | (a) small types, (b) residue sums |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head a3ca37f | yes | contexts, reveals, clocks, tables, ent_p, rate_p, catalogs |
| 3.9 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 3.9 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determination, Can, ≤ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 3.10 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head a3ca37f | yes | stitching; (f) the left rule |
| 3.10 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 3.10 | ActivationOfProjectedProducts §2.3 | yes, open head ecc04ee | yes | (d) stitching and its passage to larger tests, pull-backs, shifts, sums |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determination, Can, ≤ |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 3.11 | HyperfiniteLengthCategories 2.5 (no §) | board design only; no pull request, not on main | yes | transfer and ★ |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 3.11 | HyperfiniteLengthCategoriesPartII 3.8 (no §) | board design only; no pull request, not on main | yes | (c) moderate bound of a legal moderate family |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 (no §) | board design only; no pull request, not on main | yes | (a) small types, (b) residue sums |
| 3.12 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determination, Can, ≤ |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 (no §) | board design only; no pull request, not on main | yes | (a) small types, (b) residue sums |
| 4.14 | GlobalAndLocalRegisters §1.2 | yes, open head e7d3cee | yes | (a) qualified tests and their closure; (d) admits(book, v) |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 4.15 | GlobalAndLocalRegisters §1.2 | yes, open head e7d3cee | yes | (a) qualified tests and their closure; (d) admits(book, v) |
| 4.15 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f | yes | reindexing, Invariant, LocalCore (zero, stitch, cold scaling), Local |
| 4.15 | SimultaneousFeasibilityOfPrices §1.21 | yes, open head a3ca37f | yes | stitching; (f) the left rule |
| 4.15 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 4.15 | ActivationOfProjectedProducts §2.3 | yes, open head ecc04ee | yes | (d) stitching and its passage to larger tests, pull-backs, shifts, sums |
| 4.15 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determination, Can, ≤ |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 (no §) | board design only; no pull request, not on main | yes | R_G, val, res; res(−x) = −res x; res = 0 off moderate |
| 4.16 | SimultaneousFeasibilityOfPrices §1.3 | yes, open head a3ca37f | yes | reindexing, Invariant, LocalCore (zero, stitch, cold scaling), Local |
| 4.16 | SimultaneousFeasibilityOfPrices §2.10 | yes, open head a3ca37f | yes | tapes, scenes; (b) order, clamps; (c) stitching; (d) fare laws; (f) |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (o) calculus of ≤; bounded, shifted, additive tests |
| 4.16 | HyperfiniteLengthCategoriesPartII 1.2 (no §) | board design only; no pull request, not on main | yes | scales, v(G) ≥ 2, (d) moderate and tiny |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.6 (no §) | board design only; no pull request, not on main | yes | R_G, val, res; res(−x) = −res x; res = 0 off moderate |

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: the manifest and the filed text record openai/math as Apache-2.0. README 1.1–4.16 restate the 17 files of lean/OAI/NumberTheory/EllipticRank/FQ/Press one to one, in an order of its import graph. Whether an attribution notice is owed is for a human to decide.
- Merge order: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV, cited on twelve *Needs:* lines (README lines 74–491), exist only as designs on the job board, with no pull request; this roadmap cannot reach main before them.
