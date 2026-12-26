# Review of SamplingFromExpandingNets (pull request #9158 at 095dbb5)
**Verdict:** accepted

**Summary.** The roadmap is accepted: recomputing every statement, Check, example and proof route of 1.1–4.21 found nothing false, the three headline theorems (supply, synchrony, the tile inequality) agree with the source library's declarations, and every supplier section cited states what is used. There are two small corrections, both to the pull request's description and both carried over unrepaired from the previous review, and one format note. One point is left for a human: the five HyperfiniteLengthCategories roadmaps that every section rests on are in no pull request, and no automatic check sees those needs.

## C01 — The description calls everything outside main and the merge-order list a consumer, but every section rests on five roadmaps that are in neither

A maintainer reading "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" concludes that once the twelve pull requests of the merge-order paragraph land, every supplier is on main. That is not so. Every `*Needs:*` line from 1.1 to 4.21 (the first at line 147) cites HyperfiniteLengthCategories or one of its Parts II, III, IV and VI. None of the five is on main or in an open pull request; they are accepted designs on the board, placed before this roadmap in the merge order. The sentence is also wrong for PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII, which the Conventions name only to tell their words apart from this roadmap's. The previous review made this remark; the description is unchanged.

The text that would be right: "Every section rests on HyperfiniteLengthCategories and its Parts II, III, IV and VI, which are not yet on main or in a pull request and must land first. The other roadmaps the README cites on its needs lines are on main or in the merge order below. SamplingFromExpandingNetsPartII, ObstructionToMixingPartIII, ExtractionOfGaussianFlags with its Parts III and IV, and VerticalFluxReductionPartII are consumers; the roadmaps under 'Words with other meanings' are named only to tell those words apart."

## C02 — The description says the Lean file states definitions and theorems and builds with `sorry` warnings, but the file declares nothing

A reader of "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning" expects formal statements. `Suggested.lean` at this head is a module docstring and an empty namespace; it elaborates with no output at all. Its docstring gives the reason, which is correct at the pins: none of the three headlines can be stated without internal types, length categories and flags. The same paragraph says that no path outside the folder changes, while the pull request adds two sections and four declarations to SamplingAndDiscreteFourierAnalysis; the paragraph before declares them, so the count should say that it excludes them. The previous review made this remark; the description is unchanged.

The text that would be right: "`Suggested.lean` declares nothing: supply, synchrony and the tile inequality cannot be stated at the pins, which have no internal types, length categories or flags, and its module docstring says so. It elaborates with no warning. Apart from the supplier additions to SamplingAndDiscreteFourierAnalysis, nothing outside the folder changes."

## N01 — The needs lines write the ids of the five HyperfiniteLengthCategories roadmaps without the section sign

The Conventions say so ("each of their ids stands directly after the roadmap's full name, one id per item"), so no reader is misled, and the repository's citation reader reads `Name 4.12` and `Name §4.12` as the same citation once the named roadmap is in the tree (tried on a known roadmap, also for an id this roadmap has itself). Until then the bare form is what keeps the section check silent: with the signs written it reports each of these 87 citations as naming no roadmap. When the five roadmaps are on main or at an open head, write the signs and drop that sentence of the Conventions.

## Verified sound

Previous review (same head): no finding; its two small corrections concern the description and stand as C01 and C02 above (not repaired, the description being unchanged).

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 clocks (sampled) | g = 2; q not moderate | S = 2^(2L) = q², so 1 ≺_q S fails; res q = 0 gives s_d = 2 and ≺_d = ≺; N > Mⁿ and N ≤ v(G)^k give 1 ≺_M v(G) | true; fields equal `Clock`, `Fast` of SAM/Clock.lean | none |
| 1.2 balanced maps, decks, bits (sampled) | [3] → [2]; read/write on [3] × Bit; [N], [2^q], [2^(q²)] | 1/3 against 1/2; involution fails at i = 2: left 1/3, right 0; L·g³ ≤ L⁴ ≤ q bits; q bits; q² ≼ q false | Checks true; decks of length ≼ q⁶ over slim: n·m ≼ q^10 | none |
| 1.3 beats, screens, readers | (−1)^a·id; X = 0; A empty | N/2 even so w(N/2) = id, forcing id = −id, X = 0; ⊤ = σ(all) = σ(none) = ⊥ | true; last reader clause equals the symmetric implication of `Reads` | none |
| 1.4 rigs and lasers (sampled) | D empty, X = Z = 0 | freq = ★(0/0) = 0 ≥ p = 0; dim X = 0 ≤ res 1; reads, loss vacuous, so h = −1 allowed; D nonempty gives h ≥ 0 | true; fields equal `Rig`, `Laser` | none |
| 1.5 solving (sampled) | k = 0, m = 0 and m ≥ 1 | dim ker run_0 = 0; m ≥ 1 gives a play, D ≠ ∅, h ≥ 0; m = 0 gives res(m)·h = 0 | true; quantifier order equals `Menu.Solves` | none |
| 1.6 nets, expansion, ports | identity on Bit; invariant W; [M] fixing 0 | edge 0, variance D/2; variance 2w(1 − w)D; edge = Σ₀/(M(M − 1)), variance ≤ Σ₀/M² + 2(M − 1)D/M² | Checks true; equals `Expands`, `Port` of SAM/Port.lean | none |
| 1.7 the two properties (sampled) | one context; num(i) = num(j), f_i = −f_j; phases | equality; every echo 0; phase(1,0,2) = 2, (0,1,2) = 4, (1,1,2) = 6 | true; equals `Sampling`, `echo`, `Synchrony` of SAM/Spec.lean | none |
| 2.8 one round of gossip (sampled) | swap on (const_0, const_1); const_0, const_(1/2), const_1 at a = 1 | first inequality rederived: a·z² ≤ (a·x² + a·z²)/2 + (a²z² + y²)/2; variance D/2, gap D, after 0; D ≤ D/4 + D + D/4, D ≤ D/2 false | (a)–(d) rederived; constants 4a⁻¹, 6, 4 correct | none |
| 2.9 lazy walks, gossip laws | identity seeds; stroll_1; (ii)–(iv) rederived | both sides f(i); one stopping time 0; Σ_(s<n) edge/2 ≤ V₀ − V_n; (iv) from (ii) at k = s | true | none |
| 2.10 telescoping, decay | f(i) = res(min(i, M))/res M; a = 1/2 | steps 1/res M ≺_d 1, f(M) − f(0) = 1; a^(−t) ≥ S^(1/2^j) > qⁿ; a^(−m) ≤ q^(kk′) for m ≤ kL | true; polynomial length needed | none |
| 2.11 embeddings, prices (sampled) | f = id; swap and identity nets on Bit | feed(F, id, 0) = F; prices D/2 − 100D and D/2; (b): u² − v² = (u − v)(u + v), u ≤ √D ≼_ω 1 | true; feed agrees with f(X_t) ⊔ 0_t | none |
| 2.12 marks (sampled) | m = 1; U ≡ ⊤; rounding | X_t = U(⌈tm⌉): cuts ⊤, W, ⊥; const_1; F_(⌈tm⌉/m) ≤ F_(t−1/m); l ranges over max(k − m, 0)…min(k, m) | true | none |
| 2.13 tree games (sampled) | one letter with X(i₁) ⊓ X(i₂) = ⊥; J empty | y_nil = y(j, left) = y(j, right) ∈ X(i₁) ⊓ X(i₂) = ⊥; empty join ⊥; paths ≤ (2|J| + 1)ⁿ | true; cons at the front matches r(s, ·) in (a) | none |
| 2.14 traces, casts, runs (sampled) | a = b = id; n = L with σ = M | constant held flags; 2M′ + 3 ≤ 2^(e+n+3); (L·g² + L + 3)·L ≤ 3L²g² = 3t² | true | none |
| 2.15 consensus | mild rate; score −d(·, Z_i) | var − (var − η)/(2·10⁶) = ρ·var + η/(2·10⁶); (x² + y²)/2 − (x − y)²/4 = ((x + y)/2)² | true | none |
| 3.16 tiles; headline (d) (sampled) | U a point, I = Bit, swap, x = (0, 1; 0, 0) | variance 3D/8, land D/4, swap D/2, turn D/2, edge 3D/8; (a) slice ≤ 6·land + 32·swap; (c) D/2 ≤ 2D; (d) 12·600 + 2 = 7202, 720,200 ≤ 10⁶ | true; `Zig.bound`, `Zig.split` carry the same constants | none |
| 3.17 powering (sampled) | arithmetic of (a) | V₀ ≤ 24R̄ + V₀/2 + 16Ē_s; V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s; 2^25 = 33,554,432 ≥ 32,000,000 | true | none |
| 3.18 towers; headline (e) (sampled) | windows; tickets; least h; gates | (card U)³ at i = 2; 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23; h₀(2^h − 1) < 2n + h₀, h ≤ 5L; step entry (h − i − 1)(k + 1) + s, pick entry (h − i − 1)(k + 1) + k | true; equals `Supply`, `Port.supply` (k = 2^25 there) | none |
| 4.19 transform of a beat | N = 6 with (−1)^a; N = 4 with J; a = N | Σ u(2z) = 6·id; 1 + J − 1 − J = 0 three times; s·a = N/2 + N·(o − 1)/2 for s = 2^(b−1−e) | true; power of 2 needed | none |
| 4.20 short convolutions (sampled) | one tap; T = N, δ = 1; lost lanes | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0 collides; x − y ≤ (M²/N)·x, M²/N ≤ q^(−n) | true; peeling hypothesis met: eval at lane s kills ray_r for r > s | none |
| 4.21 synchrony, headline (sampled) | a = b = 0, n = 1, m = 2, z = 1; general identity | (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)²: 1 = 1; δ_i = (num(i) − num(j))² ≤ M² | true; route equals `synchrony` of SAM/Sync.lean (`Clock.lost`, `rotate`, `along`) | none |

- Source locators: OAI26TSF read at all nine (printed pp. 294, 295, 296, 301, 338, 341, 346 from the running heads; OAI26TSF lines 14655, 14678, 14693, 14733, 14988, 16847, 16979, 17222); the round count ⌈1000K²WL⌉ of 2.15's comparison stands on p. 300, which "the text around it" covers. OAI26lib: the 30 SAM files of the 21 Locator lines read at commit 25d68c0; every named declaration found, no `sorry` and no `axiom` in them.
- Library declarations opened at the pin (five files): `tendsto_pow_const_div_const_pow_of_one_lt` (Mathlib/Analysis/SpecificLimits/Normed.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `one_add_mul_le_pow` with hypothesis −2 ≤ a (Mathlib/Algebra/Order/Ring/Pow.lean), `ZMod.dft`, `ZMod.dft_dft` (Mathlib/Analysis/Fourier/ZMod.lean), `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean). Neither pinned library has internal types, a horizon or length categories.
- Cross-roadmap citations: 88 needs items over 33 supplier sections resolved (table below); comparisons resolved at MetricPoincareInequalities §§1.1, 1.3, 2.4–2.7, 3.8, 3.9, 4.11, 4.12 (open head; §§2.6 and 3.9(c)(iii) read in full: K′, k ≥ 8K′, 8·D and 16·E as the README says), ExpanderConstructions §§2.2, 3.1, 3.2, 4.1, ConvolutionLayersAdjointsAndSpectra §2.1 and SamplingAndDiscreteFourierAnalysis §§1.1, 1.2, 2.1 (main), its new §§1.3 and 2.5 (this head), SamplingFromExpandingNetsPartII §4.19(b) (open head). The consumers' filings on the board cite the sections the README lists.
- Automatic checks, rerun: the whole gate passes with every counter 0. Dependency check: `depcheck: 148 roadmaps, 761 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with the note that LogVolumesOfLabelledMatricesAndTheirModels is read at its open head; on a scratch copy with section signs on the five HyperfiniteLengthCategories roadmaps it gives 87 lines `UNRESOLVED … no roadmap has that name` (N01).
- Elaboration: `lake env lean TauCetiRoadmap/SamplingFromExpandingNets/Suggested.lean` gives no output. The file declares nothing, so there is no `#check @name` comparison and no one-tactic probe; `metadata.toml` has `topic = "math.CO"` and `core = true`.
- Filed text: 21 sections compared; departures: none. The closure laws of the filed §2(a) are carried as the citation of LogVolumesOfLabelledMatricesAndTheirModels §1.1(a); the filed remark that §§11, 16 and 17 hold at every element of G.R is carried as the error scale ω; the testability that the filed §§9, 17(b), 18(c)–(d) leave to the standing convention is written out (board issue 41558).
- Fingerprints: the roadmap is new, so no unit changes fingerprint.
- Duplication: gossip, expanding nets, tile moves, synchrony, lasers and solving menus searched in every roadmap on main and at the open heads: stated only here; SamplingFromExpandingNetsPartII and MetricPoincareInequalities cite or compare.

Downstream use: synchrony (4.21; the Summary; consumer ObstructionToMixingPartIII), 12 clauses: scale G → HyperfiniteLengthCategoriesPartII §1.2; length category C → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; clock → 1.1; [N] small, nonempty → HyperfiniteLengthCategoriesPartII §4.12(a) with 1.1(a); objects X, Z → HyperfiniteLengthCategoriesPartIII §3.9; small I → HyperfiniteLengthCategoriesPartII §2.7(d); beats, locking, u-stable U → 1.3(a); injective internal num → HyperfiniteLengthCategories §3.6; num(i) ≼_q 1 → HyperfiniteLengthCategoriesPartII §1.1; legal f → HyperfiniteLengthCategories §§4.9–4.11; dim → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; echo and its average with ≤ₐ_d → 1.7(b), HyperfiniteLengthCategoriesPartIII §4.16, HyperfiniteLengthCategoriesPartII §§4.12(d), 1.1. In Lean: not statable at the pins; the docstring's reason is right.

Downstream use: supply (3.18(e); the Summary; consumer SamplingFromExpandingNetsPartII §4.19(b)), 7 clauses: fast clock → 1.1; Port(c, V) → 1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartII §1.1; slim A, slim vertices, tiny seeds → 1.2(c); expansion at d → 1.6(a)–(b), HyperfiniteLengthCategoriesPartVI §3.10, HyperfiniteLengthCategoriesPartIV §1.2; site → 3.18(e); balanced internal map → 1.2(a), LogVolumesOfLabelledMatricesAndTheirModels §1.1. In Lean: not statable at the pins.

Downstream use: the tile inequality (3.16(d); the Summary; used by 3.17(b)), 7 clauses: testable nonempty U, I → HyperfiniteLengthCategories §3.8; nets p, κ → 1.6(a), HyperfiniteLengthCategoriesPartII §5.14; κ expands at ω → 1.6(b); tile, keys, move → 3.16; F legal, within [0, 1] → HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategoriesPartIV §1.2; variance, edge, price → 1.6(a), 2.11(b); ≤ₐ_ω and averages → HyperfiniteLengthCategoriesPartII §§1.1, 4.12. In Lean: not statable at the pins.

Overlap check: read SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStations, MetricPoincareInequalities and RestrictionSpacesOfStationsPartIII (the five closest open roadmaps; the two other lists are empty); nothing shared. Part II lists every object of this roadmap as "stated by SamplingFromExpandingNets" and cites it by section; MetricPoincareInequalities owns the finite-state calculus, compared here and not restated; the clocks of the registers roadmap are those of SimultaneousFeasibilityOfPrices and the decks of the stations roadmap those of PressureLawsAndTaggedPacketsPartV, other objects under the same words.

Supplier citations on the `*Needs:*` lines (every section is new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HyperfiniteLengthCategories §2.5 | yes, accepted board design | yes | transfer and ★ |
| 1.1 | HyperfiniteLengthCategories §3.7 | yes, accepted board design | yes | hyper arithmetic: ℕˢ, ℤˢ, ℝˢ and casts |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes, accepted board design | yes | horizon, testable types |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted board design | yes | (a) the four relations with s_g; (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted board design | yes | (d) moderate, tiny; (e) testable iff |I|ₕ ≼_H 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | R_G and res |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes, accepted board design | yes | transfer and ★ |
| 1.2 | HyperfiniteLengthCategories §3.6 | yes, accepted board design | yes | internal maps, predicates, finiteness, the index |
| 1.2 | HyperfiniteLengthCategories §3.8 | yes, accepted board design | yes | horizon, testable types |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes, accepted board design | yes | closure rules of legality |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels §1.1 | yes, open head | yes | definition by a bijection onto β × γ; closure (a) |
| 1.3 | HyperfiniteLengthCategories §3.6 | yes, accepted board design | yes | internal maps, predicates, finiteness, the index |
| 1.3 | HyperfiniteLengthCategories §3.7 | yes, accepted board design | yes | hyper arithmetic: ℕˢ, ℤˢ, ℝˢ and casts |
| 1.3 | HyperfiniteLengthCategories §4.9 | yes, accepted board design | yes | plots, legal elements |
| 1.3 | HyperfiniteLengthCategories §4.10 | yes, accepted board design | yes | legality on internal types |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (c) U ≤ V, dim V ≤ dim U gives U = V |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.4 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | R_G and res |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted board design | yes | (d) small types are testable |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | yes | products, eval, pi |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted board design | yes | codiagonal, Σ f, joins |
| 1.6 | HyperfiniteLengthCategories §3.6 | yes, accepted board design | yes | internal maps, predicates, finiteness, the index |
| 1.6 | HyperfiniteLengthCategories §3.8 | yes, accepted board design | yes | horizon, testable types |
| 1.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted board design | yes | (a) the four relations with s_g; (b) their laws |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 1.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted board design | yes | (f) internal permutations form a group |
| 1.6 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, accepted board design | yes | flags, cuts, within |
| 1.6 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, accepted board design | yes | (b) d² = pair + pair − 2pair |
| 1.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 1.7 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted board design | yes | (f) internal permutations form a group |
| 1.7 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted board design | yes | codiagonal, Σ f, joins |
| 2.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 2.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted board design | yes | (f) internal permutations form a group |
| 2.8 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, accepted board design | yes | (a) span and its join criterion; (d) +, shift, scale |
| 2.8 | HyperfiniteLengthCategoriesPartIV §3.8 | yes, accepted board design | yes | (c) codes compare at atoms of positive mass |
| 2.8 | HyperfiniteLengthCategoriesPartIV §3.9 | yes, accepted board design | yes | joint frame of two flags |
| 2.8 | HyperfiniteLengthCategoriesPartVI §4.12 | yes, accepted board design | yes | (d) frame formula; d² ≤ res(b)²·dim V |
| 2.8 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, accepted board design | yes | (a) pseudometric; (b) mid and the CN inequality |
| 2.9 | HyperfiniteLengthCategories §4.11 | yes, accepted board design | yes | closure rules of legality |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted board design | yes | (e) telescoping; exact ascent and descent for moderate n |
| 2.9 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted board design | yes | (f) internal permutations form a group |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted board design | yes | (a) the four relations with s_g; (b) their laws |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | R_G and res |
| 2.10 | HyperfiniteLengthCategoriesPartII §3.8 | yes, accepted board design | yes | (e) maxima attained on nonempty testable types |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted board design | yes | (e) telescoping; exact ascent and descent for moderate n |
| 2.11 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 2.11 | HyperfiniteLengthCategoriesPartIV §2.6 | yes, accepted board design | yes | layer lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV §3.10 | yes, accepted board design | yes | (c) moment and pair as lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes, accepted board design | yes | (d) feed(X, f, Y)_t = f(X_t) ⊔ Y_t |
| 2.11 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, accepted board design | yes | (b) d² = pair + pair − 2pair |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 2.12 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, accepted board design | yes | flags, cuts, within |
| 2.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, accepted board design | yes | (a) span and its join criterion; (d) +, shift, scale |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes, accepted board design | yes | transfer and ★ |
| 2.13 | HyperfiniteLengthCategories §3.6 | yes, accepted board design | yes | internal maps, predicates, finiteness, the index |
| 2.13 | HyperfiniteLengthCategories §4.11 | yes, accepted board design | yes | closure rules of legality |
| 2.13 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted board design | yes | (d) moderate, tiny; (e) testable iff |I|ₕ ≼_H 1 |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 2.13 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 2.13 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | yes | products, eval, pi |
| 2.13 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted board design | yes | codiagonal, Σ f, joins |
| 2.14 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted board design | yes | (e) telescoping; exact ascent and descent for moderate n |
| 2.14 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted board design | yes | (c) U ≤ V, dim V ≤ dim U gives U = V |
| 2.14 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, accepted board design | yes | (a) span and its join criterion; (d) +, shift, scale |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted board design | yes | (e) telescoping; exact ascent and descent for moderate n |
| 3.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 4.19 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 4.19 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted board design | yes | (f) internal permutations form a group |
| 4.19 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 4.19 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | yes | products, eval, pi |
| 4.19 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted board design | yes | codiagonal, Σ f, joins |
| 4.19 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted board design | yes | (c) dim ΠU = Σ dim U_i |
| 4.19 | HyperfiniteLengthCategoriesPartIII §5.18 | yes, accepted board design | yes | (d) reindexing; (e) 2^b copies keep the kernel |
| 4.19 | HyperfiniteLengthCategoriesPartIII §5.19 | yes, accepted board design | yes | (b) peeling; (c) triangular rank |
| 4.20 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | yes | R_G and res |
| 4.20 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |
| 4.20 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | yes | (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | yes | products, eval, pi |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted board design | yes | codiagonal, Σ f, joins |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted board design | yes | (c) dim ΠU = Σ dim U_i |
| 4.20 | HyperfiniteLengthCategoriesPartIII §5.19 | yes, accepted board design | yes | (b) peeling; (c) triangular rank |
| 4.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (d) avg laws, reindexing, products |

Source independence: 15 passages compared with 2 sources (8 of OAI26TSF at its locators, 7 docstrings of OAI26lib in Clock, Rig, Port, Spec, Zig and Supply), none shared beyond forced technical terms; largest share OAI26lib, 21 of 33 locators (OAI26TSF 12); contents compared with OAI26TSF §§11.1.1–11.1.5 and with the file list of OAI26lib's SAM folder: independent.

Research link: supply, synchrony and the tile inequality are tools of the sampling theorem (OAI26TSF Theorem 11.6; OpenAI, 2026), which the collection's formal proofs of the finiteness of Tate–Shafarevich groups and of its rank and zero statements for elliptic curves use; rests on the README's Summary and on OAI26TSF §11.1 and Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: supply, synchrony and the tile inequality are `Port.supply`, `synchrony` and `Zig.bound` of openai/math (commit 25d68c0, no `sorry`). Field: mathematics (combinatorics over hyperfinite types). Sources' author OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- The five HyperfiniteLengthCategories roadmaps were read as accepted designs on the board; no pull request or copy on main exists, so the cited sections may still change before they land.
- OAI26TSF was read at its locators and the pages around them; the proofs of Theorems 11.6 and 12.9 were not read in full (the README compares them and never uses them).
- The supplier additions to SamplingAndDiscreteFourierAnalysis were read only for what this README says of them (§§1.3 and 2.5 state what its comparisons and its docstring attribute to them); their own review checks their mathematics.

## Source issues

- none

## For the human reviewers

- Merge order: every section needs HyperfiniteLengthCategories and its Parts II, III, IV, VI, board designs in no pull request; the description omits them (C01) and the section check cannot see these needs (N01). Hold this pull request for them?
