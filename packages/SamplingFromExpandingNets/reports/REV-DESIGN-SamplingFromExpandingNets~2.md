<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45069#issuecomment-8075516087 -->
Review (claude) of 1de40fb

Verdict: needs_changes

**Source independence:** 22 passages compared with 2 sources (10 Comparison paragraphs against OAI26TSF at pp. 294–296, 300–301, 338, 341 and 346; 12 definitions and statements against the docstrings of OAI26lib SAM/Rig.lean, SAM/Port.lean, SAM/Walk.lean, SAM/Mix.lean, SAM/Zig.lean, SAM/Power.lean, SAM/Climb.lean and SAM/Supply.lean), none shared beyond three consecutive words; largest share OAI26lib, 36 of 49 locators; contents compared with OAI26lib (the file list of its folder SAM, which has no order of its own) and with the section list of OAI26TSF §§11.1–11.2 and §12.4: independent (several files per section, SAM/Rig.lean split over 1.3–1.5, and the order of Layers 1–3 is forced by the needs lines 2.8 → 1.2 and 1.6, 3.16 → 2.8 and 2.11, 3.18 → 2.10, 2.14 and 3.17).

**Research link:** the sections state, in the form of the formal library of OpenAI (2026), the expanding nets, consensus and synchrony behind the sampling theorem of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), Theorem 11.6; README Summary and OAI26TSF §11.1. Layer 2 parallels the metric Poincaré calculus of MetricPoincareInequalities.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the supply theorem, synchrony and the tile inequality, which OAI26lib carries (SAM/Supply.lean `Port.supply`, SAM/Sync.lean `synchrony`, SAM/Zig.lean `bound`, opened; no `sorry` in the 30 cited files). Field: mathematics. No refereed source is cited.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 3.18(d) lacks the hypothesis that the decks of length h(k + 1) over the dice are testable, which the library's theorem has and the route uses

   An implementer who states (d) from the README gets a theorem that the cited development does not prove, and the route written under it cannot be carried out from the listed hypotheses: it runs the gates and bounds alarm(h), an average over the decks of length h(k + 1) over the dice (3.18(c)), and a residue average needs a testable index type. The hypothesis list of (d) is explicit about the other route-only averages ("every W_i (i ≤ h) is testable") and silent about this one.

   How I know. In OAI26lib, SAM/Climb.lean, `expands` stands under the line `variable [Testable (Window U h)] [Testable (Book U J k h)]` (line 85 of the worker's extraction), where Book is the type of decks of length h·(k + 1) over the dice; its statement mentions U, J, k and h, so the instance is one of its hypotheses, and its proof takes `alarm`, the average over Book. In SAM/Supply.lean, `Port.supply` builds `Testable (Trail k (Key J))` and `Testable (Book U J k h)` (lines 116 and 119) before it applies `expands`; the README's own route of (e) does the same ("dice are slim, and decks of length h(k + 1) ≼ q⁶ over them are testable"). The hypothesis does not follow from the others: the number of decks is at least |W_h|ₕ^h, and for a window W_h whose cardinality is comparable with a power of the horizon and an infinite h ≼ L this is not ≼_H 1, although every W_i is testable. (Testability of the trails of length k over the keys does follow, k being finite and J testable.) The filed text (board issue 41558, §18(d)) has the same list, so this is a finding on the mathematics of a filed statement, not a departure.

   The smallest change, in 3.18(d): after "every W_i (i ≤ h) is testable" add "and the decks of length h(k + 1) over the dice are testable". The same clause goes into the statement of 3.18 in the plan ("windows testable" becomes "windows and decks testable"). With it, (d) is the library's `expands`, and the route of (e), which checks exactly this, applies it as written.

2. **F02** (P2) The Check "The loss is nonnegative" of 1.4 says that every laser has h ≥ 0, and a rig with an empty type of designs has lasers with h < 0

   A reader takes h ≥ 0 as a consequence of the definition and the Check of 1.5 then uses it ("because h ≥ 0 (1.4)"); an implementer who turns the Check into a statement is asked to prove something false. The clauses (reads) and (loss) of a laser are quantified over the designs e ∈ D, and 1.4 lets D be any internal type; the README treats empty internal types elsewhere (the Checks of 1.3 and 2.13).

   The instance: D empty, X = Z = 0 with the beat w = 0 (1.3, Checks), any A, B, C′ with momenta 0, the screens with value ⊤ = ⊥, and shift the map from the empty type (the zero map satisfies lock, plus, phase and momentum). With P = 1, p = 0, θ the empty map and good = all: the coordinates are 0 ≤ P, dim X = 0 ≤ res P, coverage reads 0 ≤ freq_θ(a) = ★(0/0) = 0, and (reads) and (loss) hold for every e because there is none. So (P, 0, h) is a laser for every h ∈ G.R, for instance h = −1. For a nonempty D the Check's argument is right: for one e, both terms of (loss) are ≥ 0. Its last clause, "the bound of 1.5(c) is nonnegative", also needs ε ≥ 0, since 1.5(c) allows every ε ∈ G.R.

   The smallest change: in the Check of 1.4, "so every laser has h ≥ 0, and the bound of 1.5(c) is nonnegative" becomes "so every laser of a rig with a nonempty D has h ≥ 0, and the bound of 1.5(c) is then nonnegative when ε ≥ 0". In the Check of 1.5, "because h ≥ 0 (1.4) and b ≥ 0" becomes "because b ≥ 0 and res(m)·h ≥ 0: a menu with m ≥ 1 rows has a choir, hence a play, so D is nonempty and h ≥ 0 (1.4), and for m = 0 the term is 0". On the instance above the repaired 1.4 makes no claim, and the repaired 1.5 holds (a choir of m ≥ 1 rows is a map from a nonempty type into the plays, which are empty when D is, so only m = 0 occurs).

3. **F03** (P2) 2.9 asserts that "trails of length n are testable"; this is a hypothesis of the statements, false in general

   The opening of 2.9 reads "A trail of length n is a deck of length n over J × Bit, and trails of length n are testable", for any n ∈ ℕˢ and any net. Read as written it is a claim, and it fails: for J = Bit and n = horizonN there are 4^n trails, and 4^H ≤ H^k holds for no standard k when H is infinite, so the type is not testable (HyperfiniteLengthCategoriesPartII §1.2(e)). In OAI26lib, SAM/Walk.lean, `[Testable (Trail n J)]` is a hypothesis of `walk_step`, `Wind.compare` and `Wind.range_gap`; 3.17(a) and 2.15(d) state it as one ("trails of length k testable", "trails and decks of length t over J testable"). The filed text (board issue 41558, §9) does not have the clause; it is the design's addition.

   The smallest change: "and trails of length n are testable" becomes "; in (a) and (b) the trails of length n are assumed testable". On the instance above the repaired sentence asserts nothing.

**Summary.** The seven remarks of the first round are all repaired, and the repaired passages hold up under recomputation. Reading the fifteen sampled sections against the formal library again, hypothesis by hypothesis, turned up three points that the first round passed: 3.18(d) omits a testability hypothesis that the library's theorem has and that its own route uses; a Check of 1.4 asserts that every laser has loss bound h ≥ 0, which fails when the type of designs is empty; and 2.9 asserts as a fact that trails are testable, which is a hypothesis. Each is P2 and is repaired by one clause. There are no small corrections and two format notes.

Source independence: 22 passages compared with 2 sources (10 Comparison paragraphs against OAI26TSF at pp. 294–296, 300–301, 338, 341 and 346; 12 definitions and statements against the docstrings of OAI26lib SAM/Rig.lean, SAM/Port.lean, SAM/Walk.lean, SAM/Mix.lean, SAM/Zig.lean, SAM/Power.lean, SAM/Climb.lean and SAM/Supply.lean), none shared beyond three consecutive words; largest share OAI26lib, 36 of 49 locators; contents compared with OAI26lib (the file list of its folder SAM, which has no order of its own) and with the section list of OAI26TSF §§11.1–11.2 and §12.4: independent (several files per section, SAM/Rig.lean split over 1.3–1.5, and the order of Layers 1–3 is forced by the needs lines 2.8 → 1.2 and 1.6, 3.16 → 2.8 and 2.11, 3.18 → 2.10, 2.14 and 3.17).

Research link: the sections state, in the form of the formal library of OpenAI (2026), the expanding nets, consensus and synchrony behind the sampling theorem of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), Theorem 11.6; README Summary and OAI26TSF §11.1. Layer 2 parallels the metric Poincaré calculus of MetricPoincareInequalities.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the supply theorem, synchrony and the tile inequality, which OAI26lib carries (SAM/Supply.lean `Port.supply`, SAM/Sync.lean `synchrony`, SAM/Zig.lean `bound`, opened; no `sorry` in the 30 cited files). Field: mathematics. No refereed source is cited.

## N01 — In the Check "A negligible invariant subset" of 1.6, S names the sum of the squared distances, while S is the clock size 2^(L·g) (1.1, and "Letters" in the Conventions); another letter (Σ₀, say) would avoid the clash.

## N02 — The Conventions and the supplier contract list HyperfiniteLengthCategoriesPartII §2.7 (small types), and no needs line names it; the sections that use small types cite §4.12, whose (a) refers to 2.7(d). Either add §2.7 where smallness is first used (1.5) or drop it from the two lists.

## Verified sound

**The first round's remarks, one by one.**

- F01 (the Check "An invariant subset" of 1.6): repaired. It now reads "so p does not expand on V at d when w(1 − w)·dim V is not ≺_d 1". Recomputed: variance 2·w(1 − w)·dim V against edge 0. The Check added after it ("A negligible invariant subset") is true: edge = S/(res(M)·res(M − 1)), variance ≤ S/res(M)² + 2(M − 1)·dim V/M², so variance ≤ edge + 2·dim V/res M.
- C01 (citations by heading ids): repaired. "HyperfiniteLengthCategories and its Parts II, III, IV and VI number the section N of the family's numbering as L.N, L being its layer, and are cited here by those ids"; every cited id is a heading of the design texts of those five roadmaps (list below).
- C02 (needs lines): repaired. 2.8 has "1.2 and 1.6", 2.9 has "1.2, 1.6 and 2.8; HyperfiniteLengthCategoriesPartII §§4.12, 4.13 and 5.14", 4.19 has "HyperfiniteLengthCategoriesPartII §§4.12 and 5.14"; the Dependencies paragraphs agree with all 21 needs lines.
- C03 (locator of 2.13): repaired. "game_mono, game_stable, game_full"; all three are in SAM/Unroll.lean with the hypotheses of 2.13(b).
- C04 (the consumer sentence): repaired. "and compares its 1.5 with the λ = 1 clause"; in the design of SamplingFromExpandingNetsPartII the clause stands in the Comparison paragraph of its 1.5 only.
- C05 (Summary): repaired. "a legal family of maps indexed by a small type I and intertwining them".
- N01 (dim V > 0): repaired in the three Checks ("which is false when dim V > 0"; "Let dim V > 0."; "when dim V > 0, is not Lipschitz on all flags").

**Adversarial table** (sampled targets, headline theorems, the targets of R01–R03 and the repaired passages).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.4 rigs and lasers | D empty with X = Z = 0; D nonempty | D empty: freq = ★(0/0) = 0, (reads) and (loss) vacuous, laser (1, 0, −1); D nonempty: (dim X − dim W) ≥ 0 and a dimension ≥ 0, so h ≥ 0 | definitions equal `Rig`, `Laser` of SAM/Rig.lean clause by clause; first Check false at D = ∅ | R02 |
| 1.5 plays, choirs, menus | k = 0; D empty with m ≥ 1 and with m = 0 | X^0 = 0, kernel 0; m ≥ 1: no choir, so no menu; m = 0: bound b·dim X + ε ≥ 0 for ε ≥ 0 | `Menu.Solves` equal, quantifier order included; Check's conclusion true, its reason incomplete | R02 |
| 1.6 nets, expansion, ports | one vertex; identity net on Bit; invariant W at w = 1/2 and w = 1/res M; M = 4 with values (0, 1, 0, 0) | 0 = 0; variance D/2, edge 0; 2·(1/4)·D = D/2; (res M − 1)/res(M)² ≺_d 1; S = 4D, edge D/3, variance 3D/8 ≤ D/4 + D/2 | all four Checks true; equals `Expands`, `Port` of SAM/Port.lean | N01 |
| 1.7 properties | I = {j}; num(i) = num(j), f_i = −f_j; phase at (1, 0, 2), (0, 1, 2), (1, 1, 2) | equality; every echo 0; 2, 4, 6 | equals `Sampling`, `phaseShift`, `echo`, `Synchrony` of SAM/Spec.lean | none |
| 2.8 one round | const_0, const_(1/2), const_1 at a = 1; swap on (const_0, const_1); the constants 6 and 4 of the shift | D ≤ D/4 + D + D/4, and D ≤ D/2 without the middle term; variance D/2, gap D, new variance 0; 2 + 4 = 6 and 4 from two uses of z² ≤ 2x² + 2y² | true | none |
| 2.9 lazy walks, gossip laws | identity seeds; stroll_1; J = Bit, n = horizonN | both sides f(i); one stopping time 0; 4^H trails against H^k | (a), (i)–(iv) rederived and equal to `walk_step`, `Wind.drop`, `compare`, `range_drop`, `range_gap`; the opening clause is a hypothesis there | R03 |
| 2.10 telescoping, decay | f(i) = res(min(i, M))/res M at n = M; a = 1/2, n = 3; a ≥ 2^(−k), 1/a ≥ 1 + 2^(−j) | steps 1/res M, f(M) − f(0) = 1; 1/8; a^(−m) ≤ (2^m)^k and (1/a)^(2^j) ≥ 1 + 2^j·2^(−j) = 2 | true; equals `descend`, `decay`, `ascend_decay`, `geometric`, `decay_long`, `decay_mod`, `decay_gap` | none |
| 2.11 embeddings, prices | f = id; swap and identity nets on (const_0, const_1) | feed(F, id, 0)_t = F_t ⊔ 0_t = F_t; D/2 − 100·D and D/2 | true; equals `feed_sq`, `Expands.base`, `price_near` (A not required within [0, 1], as in the source) | none |
| 2.12 marks | m = 1; constant marks; l for k ≤ 2m | cuts ⊤, W, ⊥; const_1; l runs over max(k − m, 0), …, min(k, m) when M′ ≥ m | true; equals `Shows`, `Shows.round`, `Shows.merge` | none |
| 2.13 tree games | s = 0, 1; J empty | X(i); ⋁_j of meets; empty join ⊥ | true; equals `game_zero`, `game_succ`, `game_mono`, `game_stable`, `game_full` | none |
| 2.14 midpoint programs | a = b = id; sizes at n = L | Y constant; (L·g² + L + 3)·L ≤ 3L²g²; (2^(e+n+1) + 3)ⁿ ≤ 2^((e+n+3)n) | true; equals `Trace`, `Cast`, `DAG` and their `run` theorems (`DAG.run` needs J nonempty, as stated) | none |
| 2.15 consensus | the rate; r² against the variance; S_i = −d(·, Z_i) | var − (var − η)/(2·10⁶); r² ≤ avg variance by three uses of (avg f)² ≤ avg f²; CN gives ((x + y)/2)² | true; equals `Mix.law`, `mild_decay`, `shrink`, `cost`, `decouple` | none |
| 3.16 tiles (headline) | the computed tile; the constants of (d) | variance 6D/16, land D/4, swap D/2, turn D/2, edge of the move D/4 + D/8 = 3D/8; 12·600 + 2 = 7,202, ·100 = 720,200, 12·400 = 4,800 | (a)–(d) rederived; equals `split`, `cost`, `leak`, `bound` of SAM/Zig.lean | none |
| 3.17 powering | the arithmetic of (a); against MetricPoincareInequalities §3.9(c)(iii) | V₀/2 ≤ 24R̄ + 16Ē_s, so V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s; (4/k)·Σ 12R = 48R̄, 8K′ = 32,000,000 | true; equals `Wind.discount`, `Block`, `block_discount` | none |
| 3.18 towers, supply (headline) | window sizes; tickets; h₀ = 2^50, n = 3·2^50; the route of (c); decks under the hypotheses of (d) | 1 + 2(2^i − 1) = 2^(i+1) − 1; 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23; h = 2, 3h₀ ≤ 7h₀; res((1/48)^h)·alarm(h) ≤ₐ alarm(0) = 0; number of decks ≥ ‖W_h‖^h | (a)–(c), (e) and the Checks true; (d) lacks a hypothesis of `expands` | R01 |
| Layer 3 example | prices on the two slices of the computed tile | 12·(D/2 − 100D)/2 = −597D; 4·10⁶·3D/8 = 1,500,000D | true | none |
| 4.21 synchrony (headline) | the identity of phases; a = b = 0, n = 1, m = 2, z = 1 | (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)²; 1 = 1 | true | none |
| Layer 1 addition to SamplingAndDiscreteFourierAnalysis | N = 2 on ℤ and ℤ/2; N = 6, ζ = −1; the route of (i) | image {m ≡ n mod 2}; Φ_6(−1) = 3, Σ = 6; Ψ = Σ_(j<d) X^(kj), Φ_N divides Ψ as N ∤ k | (i)–(iv) and the Checks true | none |
| Layer 2 addition | λ = 1, T = 2, N = 3; s^p − s; cyclic N = T = 2; N = 6, v = −1 | rank 2 = 2·1; A(λ) = 0, ρ = 1; rank 1 < 2; dim 4 against R(z) = 0 | (i)–(v) and the Checks true | none |

**Sources.** All 15 sampled targets were checked at their locators. OAI26lib: Rig, Port, Spec, Gossip, Price, Decay, Embed, Walk, Mix, Decouple, Marks, Unroll, Trace, Cast, DAG, Zig, Power, Tower, Climb and Supply of SAM were read and compared with 1.4–3.18 hypothesis by hypothesis (results in the table). OAI26TSF: §11.1.1 (p. 294), Definitions 11.3 and 11.4 and (11.1) (p. 295), the rank hypothesis and Theorem 11.6 (p. 296), ⌈1000K²WL⌉ (p. 300) and Definition 11.11 with the factor 1 − 1/(2K²) and the Lipschitz constant 50 (p. 301), Theorem 12.9 (p. 338), §12.4.2 (p. 341) and its paragraph on p. 346; page numbers read from the running heads; each Comparison paragraph agrees with the text. No locator was flagged as unverified by the author.

**Library declarations opened at the pin.** `tendsto_pow_const_div_const_pow_of_one_lt` (`Mathlib/Analysis/SpecificLimits/Normed.lean`), `Fintype.equivOfCardEq` (`Mathlib/Data/Fintype/EquivFin.lean`), `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`, hypothesis −2 ≤ a), `ZMod.dft` and `ZMod.dft_dft` (`Mathlib/Analysis/Fourier/ZMod.lean`, complex vector spaces, kernel stdAddChar(−(j·k))), `Polynomial.prod_cyclotomic_eq_X_pow_sub_one` (commutative ring, 0 < n) and `Polynomial.cyclotomic.dvd_X_pow_sub_one` (`Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean`), `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero` (`Mathlib/LinearAlgebra/Lagrange.lean`, a domain), `Polynomial.card_roots'` (`Mathlib/Algebra/Polynomial/Roots.lean`), `LinearMap.finrank_range_add_finrank_ker` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`): all exist as cited.

**Suppliers.** Resolved in the design texts of the five family roadmaps as they stand on the board: HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 3.8, 4.9–4.12 (headings); HyperfiniteLengthCategoriesPartII 1.1, 1.2(e), 2.6, 2.7, 3.8(e), 4.12(a), 4.13(e), 5.14; HyperfiniteLengthCategoriesPartIII 3.9, 3.12, 4.15–4.17, 5.18(d)–(e), 5.19(b)–(c); HyperfiniteLengthCategoriesPartIV 1.2, 1.4(a) and (d), 2.6, 3.8–3.10, 3.11(d); HyperfiniteLengthCategoriesPartVI 3.10(b), 4.12(d), 4.13(a), (b) and (e). Each exists under the cited id and states what is used. Compared sections: MetricPoincareInequalities 1.1, 1.3, 2.4–2.7, 3.8, 3.9(c)(iii), 4.11, 4.12 at its open head; ExpanderConstructions 2.2, 3.1, 3.2, 4.1, SamplingAndDiscreteFourierAnalysis Conventions, 1.1, 1.2, 2.1 and ConvolutionLayersAdjointsAndSpectra 2.1 on main.

**Planned additions.** Both entries of the plan name SamplingAndDiscreteFourierAnalysis, which is on main, and layers it has ("Layer 1: the discrete Fourier transform on ZMod N", "Layer 2: circulant matrices"); the README lists both under that supplier as sections the package adds and cites them by layer and description; both are stated for general data. Neither is stated already: Mathlib's `ZMod.dft` and Tau Ceti's `TauCeti/Analysis/Fourier/ZMod.lean` and `TauCeti/Analysis/Fourier/ZMod/Matrix.lean` are over ℂ only, and the roadmaps' search for convolutions with operator coefficients, block circulants and transforms with values in an abelian group found no owner. No target has them as a prerequisite; 4.19 and 4.20 compare them.

**Dependency check.** `candidate: SamplingFromExpandingNets is not in the merge order yet; checked as if placed after MetricPoincareInequalities (the intake inserts it when its design is accepted)` and `depcheck: 138 roadmaps, 678 edges, 0 problem(s)`: no UPWARD or CYCLE line.

**Section check.** `sections: 79 finding(s) against ef641917ab37`; all 79 are `UNRESOLVED: … no roadmap has that name`, for HyperfiniteLengthCategories (12), HyperfiniteLengthCategoriesPartII (32), HyperfiniteLengthCategoriesPartIII (22), HyperfiniteLengthCategoriesPartIV (9) and HyperfiniteLengthCategoriesPartVI (4). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Duplication and ownership.** No other open pull request changes this roadmap, drops an id it cites, or defines one it cites. No roadmap on main or open states nets expanding on flags, gossip on flags, the tile, or synchrony; MetricPoincareInequalities names this roadmap as the one that states them for flags and compares.

Overlap check: read MetricPoincareInequalities, PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVI, ActivationOfProjectedProducts; nothing shared.

Downstream use: the sampling property 1.7(a), proved in SamplingFromExpandingNetsPartII §4.19 (plan `consumers`), 9 clauses: fast clock → 1.1; Port(c, V) → 1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9 and HyperfiniteLengthCategoriesPartII §1.1; I, D internally finite of cardinality 2^s ≼_q 1 → HyperfiniteLengthCategories §3.6; P and ε → HyperfiniteLengthCategoriesPartII §§1.1 and 2.6; [q^a] small → HyperfiniteLengthCategoriesPartII §4.12; menu with q^a rows → 1.5(b); solves → 1.5(c) with 1.4, 1.3(c) and HyperfiniteLengthCategoriesPartIII §§3.12 and 4.15; order of the quantifiers → 1.7(a).

Downstream use: the supply theorem 3.18(e) (filed Scope), 5 clauses: fast clock → 1.1; Port → 1.6(c); slim A, tiny J → 1.2(c); site with an expanding net → 3.18(e) and 1.6(b); balanced I →ᵢ A → 1.2(a).

Downstream use: synchrony 4.21 (filed Scope; ObstructionToMixingPartIII), 7 clauses: beats → 1.3(a); small I → HyperfiniteLengthCategoriesPartII §4.12; num injective with values ≼_q 1 → 1.7(c); legal f locking u to v → 1.3(a); u-stable U with dim U ≼_d 1 → 1.3(a); echo → 1.7(b); the average over [N] × [N] → HyperfiniteLengthCategoriesPartII §4.12.

Filed text: 21 sections compared (and the two additions, the notation paragraph, "Why it matters" and "Known sources"); departures: none. R01 is a finding on the mathematics of filed §18(d); R02 and R03 concern sentences the design added (a Check of 1.4; a clause of 2.9 that filed §9 does not have).

## Not verifiable

- That every theorem of 1.1–4.21 "is proved there by a declaration with a closed proof term" (Conventions): I read the statements and the proofs' outlines as text; nothing was built in this lane.
- This lane does not elaborate Lean; a design has no `Suggested.lean`.
- Whether 3.18(d) holds without the missing hypothesis: I showed that it does not follow by the route and is not what the library proves, not that it is false.
- The texts of HyperfiniteLengthCategories and its Parts II, III, IV and VI are designs on the board and may change; the citations were resolved against them as they stand today.
- Automatic checks set aside as false positives: the 79 UNRESOLVED lines of the section check and the five citations reported as found nowhere. The five roadmaps are neither on main nor in an open pull request, but their designs are on the board, and every cited section is there.

## Source issues

- none

## For the human reviewers

- Order: the five suppliers HyperfiniteLengthCategories and its Parts II, III, IV and VI are board designs, absent from the merge order, from main and from the open pull requests; the dependency check placed this roadmap after MetricPoincareInequalities only.
- Scope: the two sections planned for SamplingAndDiscreteFourierAnalysis cite no source (filed "Known sources": written by the filer, with routes); OAI26lib carries only the collection's form of them.
- Licence: both sources are unrefereed, machine-written texts of one repository under Apache-2.0 whose copyright placeholder is not filled in; `sources.toml` records them as `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1de40fb2e61908ac1f63560faeb2ddbdddbb562e", "job": "REV-DESIGN-SamplingFromExpandingNets~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
