<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45183#issuecomment-8064349934 -->
Red team round 1 pass a (claude) of a8148fb

Verdict: accepted

**Source independence:** 28 passages compared with 3 sources, none shared (longest common run 5 words, in a docstring of a dozen words); largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF on 12, Tao10 on 1); contents compared with OAI26lib's folder tree (it has no table of contents; 26 of its files read): Layers 2 and 5 coincide in scope with the folders Inv/API and Inv/Price, Layers 1, 3 and 4 each draw on several folders, and the order of the layers is the one the needs lines force (2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 2 and 3).

**Research link:** The roadmap states the objects of, and the first steps toward, the inventory theorem of the OpenAI mathematics collection, the formal form of Theorem 9.9 of its manuscript on Tate–Shafarevich groups (OpenAI, 2026); its discrepancy is compared with Tao's entropy Ruzsa distance (Tao, 2010). Rests on the README's Summary, OAI26TSF §9.2 and Tao10 §1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26TSF and OAI26lib (openai/math, unrefereed, read at the cited commit), which carry every headline but 1.1(f), an elementary generalisation of 1.1(b). Field: mathematics. No source author matches the pull request's author. Fit: serves TateShafarevichFiniteness on main.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Four small corrections and three format notes, none blocking. Every statement, route, Check and convention of the README was recomputed or read against its source; the two Lean theorems are true as typed and at the README's generality; the supplier addition is correct, new, and placed and numbered as the supplier's Layer 1 requires; every cross-roadmap citation resolves at the cited roadmap's present text; the filed text is carried without departure.

## Findings

None.

## C01 — The `*Needs:*` line of 4.16 cites a layer and a description where the section it uses has an id

A reader of the needs lines (and the tools that build the section graph from them) gets a layer-level edge to ConvexAnalysisAndDuality, while the same section is cited as ConvexAnalysisAndDuality §1.5 in the layer's Dependencies paragraph (line 545), in 4.16's own text (lines 491, 493, 499) and in the supplier contracts (line 688), and `additions.json` fixes the id 1.5. The line is line 495: "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds)". The smallest change: `*Needs:* ConvexAnalysisAndDuality §1.5.`

## C02 — The section ConvexAnalysisAndDuality §1.5 is also added, with the same two statements, by the open pull request that carries SimultaneousFeasibilityOfPricesPartII

The second to merge renumbers its addition and its citations. The fact behind the remark: at that pull request's head, `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` has a `### 1.5 Alternatives for convex sets` (its lines 237–287) stating the separation from the open orthant and the strict form for compact sets, with its own routes and Checks; this package's `additions/convex-set-alternatives.md` states the same two results under the same id and title. This roadmap is the earlier of the two in the merge order, and its README already says that Part II cites §1.5 directly (line 659), so nothing in this package needs to change for it; the remark is recorded so that the description of the pull request does not name the Part II pull request as one that must merge first on account of §1.5.

## C03 — The Check of 2.8 says the bound M² "is attained", which holds only when some shape has volume exactly M

A reader takes from the title (line 279) that Σ vol = M² occurs in every palette. With all masses 0 (allowed: mass(c) ≥ 0) every volume is 0 and the bound is not attained; with a colour of mass 1 the standard shape on M slots of that colour has volume M, the palette has a key for it (1.6(c)), its seed is good, and M such seeds give M². The sentence itself is conditional and true; the title would be made true by "is attained when some shape has volume M (for instance when a colour has mass 1)".

## C04 — Three passages describe the present text of SimultaneousFeasibilityOfPricesPartII rather than this roadmap

The Conventions (line 25), the Downstream consumers (line 648) and Scope and ownership (line 655) say that Part II "states the same sections again in its Layer 0" and list which clauses of 1.1 it repeats. This is true at that roadmap's head today (its Layer 0 has 0.1–0.12, 0.14, 0.15, 0.17–0.21, each saying that it belongs here), but it is a fact about a later roadmap that this README cannot keep true: once this roadmap is the owner on main, those sections of Part II are due to become citations, and the three passages then mislead. They would stay true as "SimultaneousFeasibilityOfPricesPartII cites these sections as §N, N the minor id here", without the account of which clauses it repeats.

## N01 — Needs lines that leave out a section the statement uses directly (all covered transitively)

3.12 uses Invariant and LocalCore (1.3) and G, H, dust, fee (1.5) and lists neither; 5.19 uses Sound (3.12), wr, we and supply (3.11) and ask (1.6); 4.14 uses T (1.5). Each is reached through a listed section, so the build order is unaffected.

## N02 — The Check of 1.4 uses 2.9(d) and 5.19(b), which come later, without saying that only the Check uses them

Line 180. A parenthesis "(used by this Check only)" would do.

## N03 — `sources.toml` gives Tao10 the year 2009 where the README and the entry's own venue give 2010

The article appeared in Combin. Probab. Comput. 19 (2010); 2009 is the year of the arXiv deposit.

## Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds that roadmap | yes | ports, reads, tests as finite multisets of reads, "T determines f at depth d", Can, S ≤ T, pull-back, retiming, shifting; reveals and ex(d, f) are built from these |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can and ≤ as defined there (Can(X, r) is {r} ≤ X by the definition of ≤); pull-backs preserve ≤ is its first bullet |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at that roadmap's open head | yes | transitivity, 0 ≤ T, the sum rule, shifts preserve ≤, ex(d, f) ≤ T iff T determines f at depth d |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | the order, for Same |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | transitivity and the sum rule, for the equivalence relation and ⊔ |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | determination at lower depths, for (b) |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | the sum rule and ex(d, f) ≤ T iff determination, for (b), (c) and unmixing |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (the section this package adds, §1.5) | Layer 1 on main ends at §1.4; the unit is `additions/convex-set-alternatives.md`, id 1.5 | yes | statement (1) is 4.16 word for word in content; hypotheses identical (ι finite nonempty, s convex, no point with all coordinates negative); see C01 |

Citations outside needs lines, also resolved: PressureLawsAndTaggedPackets §§1.7, 1.8 (compared in 1.1 and 1.4: contexts of a flow, ent, reveals, the rebate of a request, the flow laws; all as described); EntropyAndSourceCoding §1.1 on main (label entropy, conditional entropy, conditioning reduces entropy, submodularity); DiscreteTimeFinance §1.4 on main (the first fundamental theorem); SimultaneousFeasibilityOfPricesPartII 5.17 with clauses (d), (e), 2.7(e), Layer 0 with no 0.13 and no 0.16; SimultaneousFeasibilityOfPricesPartIII 2.6 (readiness) and 4.13 (the triangle); SimultaneousFeasibilityOfPricesPartIV 5.20 (the wallet bank of a ready expedition); the section "1.4 Entropy of products of independent labels in groups" that the pull request of PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Lean `Shape.card_cell_le_of_injective` (1.1(b)) | m = 1; two slots → one; infinite C; empty shapes | m = 1: ZMod 1 trivial, zero map injective, 2 > 0, excluded by `1 < m`; two → one: m² > m, no injective map; route: m^a ≤ m^b, a ≤ b | true as typed; equals README generality | none |
| Lean `card_colour_le_of_injective` (1.1(f)) | A_c trivial; A_c = A_c′ = ℤ/2 with colours c ≠ c′; S′ empty | trivial A: 1 ≤ 1 yet 2 > 1, excluded by `Nontrivial`; no commutation: F∘e_c = id, e_c∘F = 0; S′ empty, S nonempty: 2^a > 1, no injective F | true; both hypotheses needed, as the Checks say | none |
| scale exists (Conventions, 1.5) | J = l = 2^30 | L = 2^960, G = 2^30720, M = 2^1966080, 1966080 ≤ 1073741824 | holds | none |
| no scale with J = 10^6 | any l | M ≥ l^65536 ≥ 10^(6·65536); 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6 | holds | none |
| H = R^J (1.5) | M = J = 2 | T = 4, F = 16, R = 256, R² = 65536 = 2^16 = M^(J^4) | holds | none |
| fair bit (1.6) | Ω = {0, 1}; Ω = {0, 1, 2} with β⁻¹(1) = {0} | 2·E = f(0) + f(1); 2/3 ≠ 1 | holds | none |
| stitching, Check of 1.21 | X = ex(a, id), Y = ex(b, id) on {0, 1} | non-constant generators have depth ≤ a + b; the property "exact reads at depths ≥ a + b + 1 are constant" passes to sums and to U ≤ T | ex(a + b + 1, id) not stitched | none |
| 1.3 Check, cold scaling at k = 0 | any cold t | reads of t retimed by 0 sit at depth 0; reveals(0) determines every map at depth 0 | holds | none |
| 2.10(c) unmixing and its Check | a > 0, f(u) = u₁, h = id | maps separating points with equal u₁: depth ≤ 0 on the left, ≤ −a on the right, so ≤ −a < 0 after adding | target not stitched without the second condition; with it, the four reads of the route lie above the target | none |
| 2.8(d) | good lot | ≤ M tokens of volume ≤ M: Σ vol ≤ M² | holds | C03 on the Check's title |
| 4.14(c) | d = 0, d = 1, n = 0 | 1 = (M²)^0; n + 2 ≤ M + 2 ≤ M²; M·X + 2 ≤ M²·X since M(M − 1)X ≥ 2; T·(M²)^J = T³ | holds | none |
| 4.14(d) | s = ∅; s of M tickets | ≤ M^5 tokens per ticket (2M ≤ M^5), union ≤ M^6 ≤ M^J = T; trades ≤ M + 1 ≤ M² | holds | none |
| 4.15(b) | — | #atoms ≤ M² + M·M = 2M² ≤ M³; reset atom ≤ 2M slots, clamp 1; split atom depth B ≤ l ≤ M | holds | none |
| 4.16 and its Checks | s = {(−1, 0)}; s = {(−2, 1), (1, −2)}; s = ∅ | p = (0, 1) gives 0, and Σ p_i x_i = −p₁ ≤ 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0, midpoint (−1/2, −1/2) | holds | none |
| 4.17(a) | — | rebate ≤ l·2M^21 ≤ M^23 ≤ M^24; reset ≤ M·4M^21; cash ≤ M^22 + 2M^21 + M^5; Σ_l h ≤ M·G³·M ≤ M³ ≤ M^4; excess ≥ −M^24 − M³ − 1/M − M²/G ≥ −M^30 | holds | none |
| 4.17(c) | — | T/M = M^(J−1) ≥ 1; bulk ≤ 2T·M² + 2T ≤ T² since T ≥ 4M² | holds | none |
| 4.17(d)(ii) | weights (1/3, 2/3) and (1/2, 1/2), T = 3 | (1, 2) total 3; (2, 2) total 4 ≤ 5; T ≤ Σ⌈T·w_t⌉ ≤ T + M² ≤ 2T; loss ≤ M²·M^30 | holds | none |
| 4.17(d)(iii) | count = T; count = M^32 | (count/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M^32; with count M^32 it is < M^31 | holds | none |
| 5.18(c) | one slot, a = 0, a = −1 | bounds 0, 0; upper bound −r + ε | holds | none |
| 5.19(b) | f constant, a = 1 | 0 ≤ 0 + diff − wr(y) + we(y) | holds | none |
| 5.20(b) | x = y = one(s, α) | delta ≥ 9·(we x + we y) = 18ε; rebate step: B·(2diff − wr x − wr y + we x + we y) ≤ B·delta, times Σ wt ≤ l, B ≤ l | holds | none |
| 5.20(d) | G = 11, 12, 5, 4 | right minus left ≥ (G² − 2G)we a + (G² − 2G + 10)we b + (G² − 2G − 10)(we k + we i) + (G² − 12G)fee; G² − 12G = −11, 0; G² − 2G − 10 = 5, −2 | holds for G ≥ 12 | none |
| Shannon comparison (5.20) | φ = id, φ = 0, X = Y a fair bit | H(X − Y) ≥ H(φX) + H(Y) − H(φY) by the route; gives H(X − Y) ≥ H(X), ≥ H(Y); dependent case 0 < log 2 | holds | none |
| addition §1.5, statement (1), route | s = ∅; g_i < 0; all g_i = 0 | any p; f(a·e_i) = u + 1 > u with a = (u + 1)/g_i < 0; 0 < u ≤ 0 | holds | none |
| addition §1.5, statement (2), route | K = ∅; ray in Q | h > −u > −v > 0 on K; h ≤ 0 on Q, so h(e_i) ≥ 0 | holds | none |
| addition §1.5, Checks | segment (2, −1)–(−1, 2); {x₁ > 0} ∪ {(0, x₂), x₂ ≥ 1}; ι = ∅ | values 3a − 1 and 2 − 3a, positive iff 1/3 < a < 2/3; a < 1 and a = 1 incompatible, set convex; empty sum 0 ≠ 1 | hold | none |
| addition §1.5, matrix bullet | range of x ↦ A x | p·(Ax) ≥ 0 at x and −x, so Aᵀp = 0 | holds | none |
| wallet Checks (3.11, 3.12) | shelf(k) = 1 and l = l′ = single k; additive cold | needs = 2 > 1; loss = max(0, (n − 2)c + 2c − nc) = 0 | hold | none |
| 1.7 Checks | s = ∅; reset(nil, nil) | zero table blanket iff \|rate(a)\| ≤ 1/M; honesty reads −2L·diff ≤ 1/M | hold | none |

## Verified sound

- `Suggested.lean`: 4 declarations read (1 structure, 1 definition with a real body, 2 theorems), compared with their elaborated types; both theorems true as typed, at the README's generality; no `set_option`, no sorry'd data, `theorem` throughout, docstrings present, imports of four existing Mathlib modules. Neither theorem follows from one library lemma (each needs the counting of a fibre of maps). The three other headline theorems (4.14(d), 4.17(d), 5.20(d)) need tests, tables, palettes and wallets; the pinned Mathlib and Tau Ceti have no tests in this sense (searched for the objects), and the module docstring names what each lacks.
- The addition: 2 declarations and one unit read. The supplier's Layer 1 on main ends at `### 1.4 Linear alternatives`; 1.5 is free there and is cited nowhere in that README; the unit follows the supplier's form (heading, bullets with bold names and Lean names, proof route, needs line, Checks); it carries no record line and no source line, and its statements follow from the two Mathlib theorems its needs line names, by the route written. Not stated already: the pinned Tau Ceti has Gordan's theorem for a finite family of vectors (`TauCeti.exists_forall_dual_pos_iff`), not the form for convex sets; among the open roadmaps the separation occurs only inside a proof route of a roadmap on efficiency and scalarization, not as a statement.
- README: 21 numbered sections and the unit added to the supplier read in full; all 38 Checks of the README and the 5 of the added unit recomputed (table above for those with values); every route followed.
- Locators: OAI26TSF, 16 of 16 (Definition 8.3 p. 168; Section 9.2 and Definition 9.8 p. 237; Theorem 9.9 and Definition 9.11 p. 238; Q1–Q7 and H1–H5 pp. 238–239; the hypotheses on successive tests p. 240; the score bound p. 241; Definitions 9.17, 9.18 pp. 242–243; Definitions 9.20, 9.21 and (9.1) p. 246; (9.2) and Definition 9.22 p. 247; Definition 9.23 and the proof of (9.2) p. 248). Tao10, 4 of 4 ((12) p. 4; Theorem 1.10 with (16) p. 5; Lemma 2.1 p. 8, with its conditional form; the proof of (16) pp. 8–9). OAI26lib: 26 files read through the sources service at the commit the manifest records; the definitions of Shape, Stitch, Invariant, LocalCore, Local, Scale, Roll, Coupon, Palette, the contract, Cabinet, Book, Production, Execution, Sound, Bank, excess, Play, Threat, risk and delta, and the statements `card_le`, `frequencies`, `dual`, `round_dual`, `threat`, `Execution.delta`, `rebate_exchange`, the bounds M^20, M^21, M^24, M^4, M^30 and `inventory`, agree with the README; 255 declaration names of the Locators lines found in those files (by last component).
- Library names: the 15 Mathlib theorems the README and the added unit name exist at the pin, in the files it gives where it gives one.
- Sibling citations: 8 needs-line citations and 11 further ones resolved (tables above). Ownership: this roadmap is the earlier owner of the objects that Part II repeats in its Layer 0 (C04); stitching of tests is stated here because the roadmap the filed text cites for it is not in the merge order, and no roadmap earlier in the order states it.
- Policy: no pull-request number, process word, machine path, gap or "must provide" in the README, the Lean file or the addition; the change is the package folder alone.
- Dependency check: `depcheck: 131 roadmaps, 623 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (citations of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV read against the heads of the open pull requests that add them).
- Filed text: 20 sections compared, with the scope paragraphs and the end goal; departures: none. The citation of stitching is carried as section 1.21 of this roadmap, the citations of the two pressure-law roadmaps follow those texts to §1.6 and §1.1(o), the addition of the filed text, §16, board issue 41540, is the unit 1.5 with both statements, both routes and the Check, and the Shannon comparison of §20 is carried with its own route and a pointer to the section the later roadmap adds.

## Not verifiable

- The consumers named in the Summary and in Downstream consumers that are packages on the board without a readable README here (SimultaneousArithmeticRealizationPartV, GlobalAndLocalRegisters and its parts, InterpolationAtRetainedPlaces and its parts, VerticalFluxReductionPartII, SimultaneousNearMinimizers): they exist by name; what they use was not checked.
- "Proved in the collection's Lean development": the declarations were read as text; nothing was built.
- The remaining files of OAI26lib behind the Locators lines (about two thirds of them, mostly under Inv/API and Inv/Quote) were not opened; their sections' statements were checked as mathematics instead.
- The words that the Conventions say other roadmaps use differently (tickets, tapes, menus, tolls, stamps) were found in the three named roadmaps; the exact sense of each there was not compared.

## Source issues

- none

Source independence: 28 passages compared with 3 sources, none shared (longest common run 5 words, in a docstring of a dozen words); largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF on 12, Tao10 on 1); contents compared with OAI26lib's folder tree (it has no table of contents; 26 of its files read): Layers 2 and 5 coincide in scope with the folders Inv/API and Inv/Price, Layers 1, 3 and 4 each draw on several folders, and the order of the layers is the one the needs lines force (2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 2 and 3).

Research link: The roadmap states the objects of, and the first steps toward, the inventory theorem of the OpenAI mathematics collection, the formal form of Theorem 9.9 of its manuscript on Tate–Shafarevich groups (OpenAI, 2026); its discrepancy is compared with Tao's entropy Ruzsa distance (Tao, 2010). Rests on the README's Summary, OAI26TSF §9.2 and Tao10 §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26TSF and OAI26lib (openai/math, unrefereed, read at the cited commit), which carry every headline but 1.1(f), an elementary generalisation of 1.1(b). Field: mathematics. No source author matches the pull request's author. Fit: serves TateShafarevichFiniteness on main.

## For the human reviewers

- Licence: the `Shape` structure and the conclusion of `Shape.card_cell_le_of_injective` in `Suggested.lean` follow `Shape` and `Shape.card_le` of openai/math, lean/OAI/NumberTheory/EllipticRank/Gems/Shape.lean (same field names `cell`, `Sig`, `coord`, `coord_smul`). The repository's licence file was not opened.
- Arrangement: each of the 20 family sections restates a small group of files of that library in its import order (Layer 2 is Inv/API, Layer 5 is Inv/Price); the filed text asks for exactly this form.
- Sources: 1.1(f) and the two statements added to ConvexAnalysisAndDuality cite no source; both are derived in the text (a counting of fibres; Mathlib's two separation theorems).
- Both main sources say of themselves that they are machine-written and not refereed; the Summary's three end goals are stated as reached "from named inputs" by that collection.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8148fb615925215359d14bb8752ee55a4a22a31", "job": "RT-SimultaneousFeasibilityOfPrices~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
