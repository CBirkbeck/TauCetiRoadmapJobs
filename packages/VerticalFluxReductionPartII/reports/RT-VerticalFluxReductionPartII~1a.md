<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47426#issuecomment-8111106121 -->
Red team round 1 pass a (claude) of 839798b

Verdict: accepted

**Source independence:** 27 passages compared with 3 sources (the docstrings and declarations of 19 files of OAI26lib; 7 passages of OAI26TSF; 1 of OAI26BSD), none shared beyond formulas and names of objects; largest share OAI26lib, 19 of the 23 locator lines (one per section; OAI26TSF has 4 comparison paragraphs, OAI26BSD shares one of them); contents compared with OAI26lib, which has no table of contents (a folder of 46 files, grouped here by what the two headline theorems need), and with OAI26TSF: 1.3 ↔ Ch. 12 and 18, 2.8 ↔ §10.1.2, 4.17 ↔ §10.1.3, 5.19 ↔ §§12.1–12.2, neither in the manuscript's order nor one layer per chapter: independent.

**Research link:** The flux theorem and the band theorem are steps of the proofs of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (Theorems 10.7, 12.3, 18.5) and *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (Theorem 3.65), in the form the collection's Lean library has them; rests on the README Summary and on OAI26TSF, OAI26BSD and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for all three sources, unrefereed texts of the OpenAI mathematics collection (openai/math; title pages and the library file read). Field: mathematics (number theory through nonstandard lattice methods). No author matches the pull request's. Fit: far above the pins; the whole framework is still roadmap text.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; four small corrections and one format note, none blocking. Every Check and worked example was recomputed, the statements were set beside the formal library's declarations in 19 of its files, all 16 manuscript locators were opened, and every supplier section cited was opened where a text exists. Two suppliers have no text that could be opened (under `## Not verifiable`).

Source independence: 27 passages compared with 3 sources (the docstrings and declarations of 19 files of OAI26lib; 7 passages of OAI26TSF; 1 of OAI26BSD), none shared beyond formulas and names of objects; largest share OAI26lib, 19 of the 23 locator lines (one per section; OAI26TSF has 4 comparison paragraphs, OAI26BSD shares one of them); contents compared with OAI26lib, which has no table of contents (a folder of 46 files, grouped here by what the two headline theorems need), and with OAI26TSF: 1.3 ↔ Ch. 12 and 18, 2.8 ↔ §10.1.2, 4.17 ↔ §10.1.3, 5.19 ↔ §§12.1–12.2, neither in the manuscript's order nor one layer per chapter: independent.

Research link: The flux theorem and the band theorem are steps of the proofs of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (Theorems 10.7, 12.3, 18.5) and *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (Theorem 3.65), in the form the collection's Lean library has them; rests on the README Summary and on OAI26TSF, OAI26BSD and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for all three sources, unrefereed texts of the OpenAI mathematics collection (openai/math; title pages and the library file read). Field: mathematics (number theory through nonstandard lattice methods). No author matches the pull request's. Fit: far above the pins; the whole framework is still roadmap text.

## Small corrections

## C01 — The Check "The two boosts differ" of 2.5 calls the ρ = 1 + δ clause of Sandwich its upper half, and it is the lower bound

A reader who sets the Check beside the definition in 2.5(c) finds the two halves named the wrong way round. In Sandwich(S), "bscore(U, 1 + δ) ≤ res S for every U" bounds res S from below, and "res S ≤ bscore(W, 1) for some W" bounds it from above; the library names the two fields accordingly (`lower` for the clause at 1 + δ, `upper` for the clause at 1, in F/Master.lean, `Sandwich`). The Check (line 197) says "the upper half of Sandwich uses ρ = 1 + δ and the lower half ρ = 1". What the Check then derives (bscore(U, 1 + δ) ≤ bscore(U, 1), and what the one-boost variant would assert) is correct. Exchange the two words: "the lower half uses ρ = 1 + δ and the upper half ρ = 1"; the route of 2.6(b) already uses the clauses the right way (the clause at 1 + δ gives the upper clause of Aware).

## C02 — The status of the flux theorem says where the extraction theorem is proved and is silent on the strictification theorem

The flux theorem's second conjunct rests on two theorems of other roadmaps. The status paragraph of 1.3(b) (line 125) and the Conventions bullet on its status (line 58) give the extraction theorem with its proof ("ExtractionOfGaussianFlags §2.8, proved in ExtractionOfGaussianFlagsPartVI §5.17") and the strictification theorem with its statement only ("VerticalFluxReduction §3.7(c)"), so the text reads as if one input were proved and the other open. The base roadmap's §3.7(c) says the theorem is proved in its §5.13(c) (read in the accepted design text of VerticalFluxReduction), and the filed Scope paragraph (board issue 42192) gives both proofs. Add "proved in VerticalFluxReduction §5.13(c)" after the citation of §3.7(c) in the status of 1.3(b).

## C03 — The supplier section says its targets are "the five clauses above" and lists six

The new section GraphConnectivityAndFlows §4.5 labels six clauses, (i), (ii), (ii′), (iii), (iv) and (v), and then says "The targets of this section are the five clauses above" (`additions/tilted-maximisers.md`, the paragraph after the Route). An implementer cannot tell whether (ii′), which 4.12(d) of this roadmap uses, or (v), the generality clause, is meant to be left out. Write "the six clauses above", or name the five that are meant and say that (v) restates their generality.

## C04 — The Check "Validity excludes the zero object" of 1.2 says the later sections divide by dim V, and none does

The Check (line 113) gives as the purpose of the clause "not EjS_5-tiny" that it "lets the later sections divide by dim V". No section of this roadmap divides by dim V: it occurs only in numerators (dim V/(40·tier_6) in 5.18(a), (3/4)·dim V in 5.18(c)). What the later sections use is that dim V is positive and not EjS_5-tiny, in 5.18(c) (to make 0.40875·dim V + 8.75ε < (3/4)·dim V) and in 5.18(d) (to place the EjS_10-tiny errors below dim V/(40·tier_6)). Say that instead.

## Format notes

## N01 — The *Needs:* line of 4.12 cites the new supplier section by its layer and in words

Line 394 reads "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers …)", while the Dependencies of Layer 4, Scope and the supplier contracts cite GraphConnectivityAndFlows §4.5. Once the section stands in the supplier, the line would cite it as GraphConnectivityAndFlows §4.5 like the other three places.

## Verified sound

Counts: 0 declarations of `Suggested.lean` (the file declares nothing) and its whole module docstring read; 19 sections of the README read in full, with every clause, route, Check, the Conventions, Scope, the supplier contracts and the References; 1 supplier unit read in full; 16 manuscript locators opened (15 of OAI26TSF, 1 of OAI26BSD), all at the printed page the README gives; 19 of the library's files opened and set beside the README; 47 Checks of the README and 4 of the supplier unit recomputed; every cross-roadmap citation of a *Needs:* line or a Dependencies paragraph resolved where a text exists (table below).

**Headline theorems.** The flux theorem 1.3(b), the prediction of heights 2.8, the joint choice of peaks 4.17(c) and the band theorem 5.19(e). None is statable at the pins: inputs, mills, pools, length categories at a scale, R_G, legality and sectors are in neither pinned library (searched the pinned Tau Ceti for `tinyHorizon` and for the index's `rootCount`: the only hits for `rootCount` are counts of roots of integral lattices, another object; Mathlib's `Hyperreal` has no internal types). The module docstring names each headline with the carriers it lacks. Nothing in the file is padding, since it declares nothing; the clauses statable against Mathlib (2.6(c), 4.13(f), 4.15(b), 5.19(f)) are computations the routes use and are rightly kept in the README alone. No `#check` pass was run: there is no declaration to check.

**Policy.** The pull request changes only the package folder (`git diff --stat` against the merge base: README.md, Suggested.lean, additions.json, additions/tilted-maximisers.md, metadata.toml and the package report). No pull-request number, process word, machine path, `lemma`, `set_option` or gap wording in the README, the Lean file or the unit. Every section has a locator and a *Needs:* line.

**The supplier unit (GraphConnectivityAndFlows §4.5).** The supplier is on main; its Layer 4 ends with `### 4.4` before `### Examples`, and no line of its README mentions 4.5, so the id is the next free one and the form (a `###` heading, a *Needs:* line, `**Checks.**`) is that of the last unit. Its `Suggested.lean` carries no signature for a section of Layer 4, so no declaration is owed. `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers` exist in `TauCeti/Order/Lattice/Submodular.lean` with the statements the unit uses (minimisers over a sublattice, uncrossing with the meet and join in the two sets). The unit cites no source and derives every clause in its Route; I re-derived each (table below). No roadmap on main or open, and nothing at the pins, states the two-tilt inequality, approximate maximisers at two tilts or invariant minimisers (searched by object: "tilted maximi", "ε-maximi", "two-tilt": no match; `TauCeti/Order/HarderNarasimhan/Shift.lean` shifts a degree by a rank-dependent amount and has no comparison of maximisers across tilts). The statement is in the supplier's generality (a lattice, an ordered field or ring), not this roadmap's case.

**Ownership.** No open roadmap and no roadmap on main states page bands, signed shift systems, comparator sweeps on subobjects or the tiny horizon (searched by object: no match). The objects with a namesake elsewhere are told apart in the table of the Conventions; I opened the sections it names (RestrictionSpacesOfStations §§1.3, 4.15, ExtractionOfGaussianFlags §§2.3, 2.6, 3.12, InterpolationAtRetainedPlaces §§1.2, 5.17, ObstructionToMixingPartIII §§1.3, 4.13, SamplingFromExpandingNets §1.5, HyperfiniteLengthCategoriesPartV §2.5, VerticalFluxReduction §§4.8, 4.12): each heading carries the namesake the table says.

**Dependency check.** Output: `depcheck: 164 roadmaps, 944 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)` and `sections: 0 finding(s) against b5fa11bdffc5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**Library names at the pins.** `convexHull_min` (`Mathlib/Analysis/Convex/Hull.lean`), `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (both in `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`, as the contracts say), `LinearMap.graph` (`Mathlib/LinearAlgebra/Prod.lean`), `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`: a rank into ℕ and a supermodular degree, as described), and the module `Mathlib.Analysis.Real.Hyperreal` all exist.

**The library's statements beside the README.** Opened and compared, declaration by declaration: F/Request.lean (the six scales, Big, Regime with its five fields, Bare, Clean, Pigment, Plain, charge, tubePow, probe, fee, Request, spill, price, Sync, Good, total, Valid with its 24 fields in the README's order), F/Target.lean (Setup with its nine fields, Answer, Theorem), F/Seat.lean (Job, Seat, Seat.pow, Moves, Moves.good), F/Security.lean, F/Menu.lean, F/Rated.lean, F/Potential.lean, F/Peak.lean, F/Free.lean, F/Invoice.lean, F/Layout.lean (Trial, tray, tariff), F/Board.lean, F/Approve.lean, F/Stamp.lean (echo, mist, Aware, score_blank), F/Master.lean (score, Sandwich), F/Quiver.lean (lanes, width, speed, short, board, quiver), F/Band.lean (every declaration), F/Mesh.lean (every declaration). Every constant agrees: EjS 5, 8, 10, 14, 17, 18 and SlackS 550000000; tier 6, 9, 19, 20, 21; the factors 1/1000, 10, 1/100, 1/8, 1/(40·tier_6), 1/(20·tier_6), 1/10, 1/5, 3/4; EjN 6, 9, 12, 21, 30; `2 + Ejbits 21 + Ejbits 21 ≤ Ejbits 30`. The presence of all 46 files the README names was confirmed.

**Supplier citations.** One row per roadmap and section cited by a *Needs:* line (directly, or through the Dependencies paragraph the line points to). "design" means the accepted design text of a roadmap that exists only on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §§2.5, 3.7, 5.13 | yes | yes | input with G, A, l ≤ L, d = 1/l, Ω; mill with δ = res d, lip = res L (i) |
| 1.1 | InterpolationAtRetainedPlaces §6.21 | yes | yes | pools, paints, yield(d, 𝔪), Prediction(𝔪, r) |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes | yes | powers (a), the exchange (X^I)^J ≅ (X^J)^I (d) |
| 1.1 | HyperfiniteLengthCategories §§2.5, 4.9, 4.10, 4.11 | yes (design) | yes | transfer, laws and legality, closure rules |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 4.12, 5.14 | yes (design) | yes | small types 2.7(d), 4.12(a); Ej, Slack 5.14(d)–(e) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12, 3.14, 4.15 | yes (design) | yes | objects, graphs, maps, leakage, products |
| 1.2 | InterpolationAtRetainedPlaces §6.21 | yes | yes | paints of a pool |
| 1.2 | ObstructionToMixingPartII §1.1 | yes | yes | actions of a stock, scalar and gate |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes | yes | Veto(L, e, S), clause (b) |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | activation problems and certificates |
| 1.2 | SamplingFromExpandingNets §1.6 | yes | yes | nets and ports |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7; PartIII §4.17 | yes (design) | yes | weights additive over products 4.17(a)–(b) |
| 1.2 | SimultaneousArithmeticRealization §§1.1, 1.2 | not readable | not checked | see Not verifiable |
| 1.3 | InterpolationAtRetainedPlaces §6.21; ExtractionOfGaussianFlags §2.9 | yes | yes | Prediction; templates with N, emit, penalty (a) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | sectors, obj, up |
| 2.4 | RestrictionSpacesOfStations §5.17 | yes | yes | gauge: ht a weight, the Lipschitz bound (b); the trivial gauge in its Checks |
| 2.4 | HyperfiniteLengthCategoriesPartII §4.12; PartIII §§2.6, 3.9, 3.10, 3.11, 3.12, 4.15, 4.17 | yes (design) | yes | weight axioms; w(f(U)) ≤ w(U), w(U × V) = w(U) + w(V) (4.17(a)); w(ΠU) = Σ (4.17(b)) |
| 2.4 | VerticalFluxReduction §§2.3, 2.4, 2.6 | yes (design) | yes | spellings; travel; the weight inequalities with where, for every weight (2.6(a)) |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6, 1.7 | yes | yes | scale of a palette with L, M, G, dust; coupons and accept; the blanket (b), convex hull (c) |
| 2.5 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9, 5.13 | yes | yes | readers bounded by M^20, the empty menu, frames; cap, cost, entropy reader; clauses (v), (vi) |
| 2.5 | InterpolationAtRetainedPlaces §§6.20, 6.21 | yes | yes | RichAt(E, d) with S, key, isomorphism and the winner inequality; Rich |
| 2.5 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12; PartIII §4.17; PartV §§1.1, 1.3, 1.4 | yes (design) | yes | forms, the master oracle, realisation |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes | means over Ω |
| 2.6 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12; PartIII §§2.6, 2.7, 2.8; VerticalFluxReduction §§2.4, 2.6 | yes (design) | yes | rank–nullity of zones; travel(U, W) = 2·dim(U ⊔ W) − dim U − dim W (2.4(a)) |
| 2.7 | GlobalAndLocalRegisters §§3.7, 3.8, 3.9, 5.13; InterpolationAtRetainedPlaces §6.21 | yes | yes | zone(prod) = zone × zone (v); orePi (6.21(a)) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§2.6, 3.9, 4.15, 4.16, 4.17; VerticalFluxReduction §§2.3, 2.4, 2.6 | yes (design) | yes | hull; sorting |
| 2.8 | InterpolationAtRetainedPlaces §6.21; RestrictionSpacesOfStations §5.17 | yes | yes | Ω small for a pool, batch fine and in the book; the Lipschitz bound |
| 3.9 | ExtractionOfGaussianFlags §1.1 | yes | yes | f^I∘single_i = single_i∘f, the exchange |
| 3.9 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12, 5.14; VerticalFluxReduction §§1.1, 2.3 | yes (design) | yes | Mat_D(I, J), act(A) : X^J → X^I, natural (1.1(c)–(d)) |
| 3.10 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13; PartIII §§3.9, 3.12, 3.13, 4.15, 4.17; VerticalFluxReduction §§1.1, 2.4, 2.5 | yes (design) | yes | splice 2.4(b); tails and fragments 2.4(c) with its Check; pick |
| 3.11 | ExtractionOfGaussianFlags §1.1 | yes | yes | powers of maps |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 3.8, 4.12, 5.14; PartIII §§3.12, 3.14; VerticalFluxReduction §2.4 | yes (design) | yes | extrema on testable types 3.8(e) |
| 4.12 | GraphConnectivityAndFlows §4.5 (the unit this package adds) | yes (the unit) | yes | (i) and (ii′) with K = R_G, w = pot_0, μ = mass |
| 4.12 | HyperfiniteLengthCategoriesPartII §§2.6, 4.13; VerticalFluxReduction §2.5 | yes (design) | yes | tl(a, b) = mass(a ⊔ b) − mass(b) (2.5(a)) |
| 4.13 | ExtractionOfGaussianFlags §1.1 | yes | yes | X^(I⊔J), X^(I×J), reindexing along a bijection (c)–(d) |
| 4.13 | HyperfiniteLengthCategories §§2.5, 3.7, 3.8; PartII §§2.7, 3.8, 4.12, 5.14; PartIII §§3.12, 3.13, 4.15, 4.17; VerticalFluxReduction §§2.3, 2.4 | yes (design) | yes | the transferred natural floor 3.7(c) |
| 4.14 | GlobalAndLocalRegisters §§4.11, 5.13; InterpolationAtRetainedPlaces §6.21 | yes | yes | depth completeness at N ≼ A (ii) |
| 4.14 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13; VerticalFluxReduction §§2.3, 2.4 | yes (design) | yes | sorting; telescoping 4.13(e) |
| 4.15 | HyperfiniteLengthCategories §2.5; PartII §4.13; PartIII §§3.12, 3.13, 4.15; VerticalFluxReduction §§2.3, 2.4 | yes (design) | yes | 4.13(c) |
| 4.16 | GlobalAndLocalRegisters §5.13; SimultaneousNearMinimizers §4.17 | yes | yes | the enumeration (iii); shelf queue, capacity, capture (d) |
| 4.16 | HyperfiniteLengthCategories §§1.1–1.3, 2.4, 2.5, 3.6, 3.8, 4.9–4.13; PartII §§2.6, 2.7, 3.8, 5.14; PartIII §3.9 | yes (design) | yes | rootCount with its three facts 1.3(c) and the values rootCount(0) = 3, rootCount(1) = 1 in its Checks; retract onto a probe 3.8(d); legal minimisers 3.8(f) |
| 4.17 | HyperfiniteLengthCategoriesPartII §§2.6, 5.14 | yes (design) | yes | 5.14(b), (d), (f) |
| 5.18 | HyperfiniteLengthCategoriesPartII §§2.6, 4.13, 5.14; VerticalFluxReduction §2.5 | yes (design) | yes | triangle inequality and flip of tl (2.5(a)) |
| 5.19 | HyperfiniteLengthCategories §3.8; PartII §§3.8, 4.12, 4.13, 5.14 | yes (design) | yes | Cloud above every power of Q_j (5.14(d)), Q_(K+1) above every power of Ej_j (5.14(e)) |

Comparisons (not inputs), also opened: GraphConnectivityAndFlows §4.1 (submodularity, the sublattice of minimisers); SlopesOfHermitianVectorBundles §3.1, on main under RiemannHypothesisForDirichletLFunctions (the largest maximiser of deĝ − θ·dim, non-increasing in θ); ComparisonSortingAndSelection §4.1 (comparators with min and max); NonstandardExtensionsAndTransfer §4.8(a) (κ⁺-saturation along a countably incomplete κ⁺-good ultrafilter); ExtractionOfGaussianFlags §2.8 and ExtractionOfGaussianFlagsPartVI §5.17; VerticalFluxReduction §3.7(c).

**The adversarial pass.** Values computed on each side.

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| 1.1 price at ⊥ | Y = ⊥ | charge(pull ⊥) − charge(pull ⊥) − rate·0 = 0 | holds | none |
| 1.2 Check, ends of a bare V | ⊥, ⊤ of V^Big | ht((den V)^Big) = tier_12·0 = 0; spill(f, ⊥) = D(⊥, ⊥) = 0; spill(f, ⊤) = 0 | holds | none |
| 1.2 Check, zero object | V = 0 | dim V = 0 is tiny, so not valid; no later division by dim V | commentary off | C04 |
| 1.3 Check, sector (⊥, ⊥) | obj(s) = 0 | gain 0 ≤ 10·target·0; 1 ≤ 0 fails; a template's stack clause over the empty index gives penalty ≤ 0 on the zero object | holds | none |
| 2.4(b) clean maps | U = ⊤, V = f(U′), f injective; (f⁻¹V, ⊥), f surjective; (graph, ⊥) for fst | charge(U′) + charge(f⊤) ≤ 0 + charge(fU′); charge(ker f) + charge(V) ≤ charge(f⁻¹V); charge(⊥_Y) ≤ −charge(⊤_X) ≤ 0 | holds | none |
| 2.4(d), Checks | w = 0; w = dim, c = 1; c = 0 | all clauses trivial; dim U − dim V ≤ D(U, V) ≤ travel; c = 0 fails at (⊤, ⊥): dim X ≤ 0 | holds | none |
| 2.5 Sandwich | U = ⊥; the two boosts | res S ≥ −2·lip·mean dim test(⊥ × zone y); bscore(U, 1 + δ) ≤ bscore(U, 1) | holds; halves misnamed | C01 |
| 2.6(a) | general; (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | both sides 2·dim(U ⊔ fK) + 2·dim g(N); 2 = 1 + 0 + 0 + 1; 2 = 0 + 0 + 1 + 1; 2 = 0 + 1 + 0 + 1 | holds | none |
| 2.6(b) | blank g at ⊥ and W; f_i = 0 | res tender(blank g) = −2·lip·echo(g); res ink = −lip(echo g + echo joint) − res tender(shear); v ≤ 0 ≤ v | holds | none |
| 2.7(c) | N = ⊥ on bare X; hull | v ≤ charge(⊥) = 0 ≤ expense(W) ≤ v; ht(W ⊓ num) ≤ ht W, then ⊔ den | holds | none |
| 2.8 | U = yield d; ht(yield d) = 0 | res a ≤ (1 + δ)·ht + lip·0; ht(yield) ≤ ht W + lip·travel ≤ res a; 0 ≤ res a ≤ 0 | holds | none |
| 3.9 act | F = [[0, 1], [0, 0]] | act(F)(x₀, x₁) = (x₁, 0); transpose gives (0, x₀) | holds | none |
| 3.10 | v = ρ·dim; v = −dim²; (b) along s | equality by splice; −1 − 1 ≤ 0 − 4 fails; s⁻¹(U ⊓ ker r) = ⊥ | holds | none |
| 3.11 | constant page; swap on K²; security ≤ Ej_14^n | denom = tier_19·target_j, pr = price_j/target_j; leak = 1; charge ≤ Ej_14^n·Ej_19/Ej_21, leak ≤ Ej_14^(n−1)·Ej_19/(2·Ej_20), both EjS_17-tiny | holds | none |
| 4.12(a), (e) | x = ⊤; t = 1/10 | pot_0(⊤) = pr(⊤); pot_t(⊤) = pr(⊤) − 2t·dim; (1/5)·dim ≤ₐ dim/1000 fails | holds | none |
| 4.12(c)–(d) with §4.5 | chain μ = 0, 1, 2, w = 0, 3/2, 2 | w_0 = 0, 3/2, 2; w_1 = 0, 1/2, 0; w_2 = 0, −1/2, −2; maximisers 2, 1, 0 | holds | none |
| §4.5 (i) | general | both sides reduce to supermodularity of w_t plus (t − s)·μ(a ⊔ b) | holds | none |
| §4.5 (ii), (ii′) | a = 2, b = 1, s = 0, t = 1, ε = ε′ = 1/2; J = ℤ in ℚ, t = 1/2 | (t − s)(μ2 − μ1) = 1 = ε + ε′; 1/2 ∉ ℤ | holds; bound attained | none |
| §4.5 (iii), (iv) | μ constant, w = 0; swap on subsets of {1, 2}, f = 0 | 2 is not below 1; {1} not fixed, {1, 2} fixed | holds | none |
| 4.13(c) | (K, K, id); (0, K, id); swap on K², first axis; g = 0 on K; f = 0, U = V = 0 | 1 = 1; 2 = 2; 4 = 2·1 + 2; 1 = 0 + 1; 1 ≠ 2 without surjectivity | holds | none |
| 4.14 | one comparator; N = ℓ₃ | (ℓ₁, ℓ₂) ↦ (0, ℓ₁ ⊔ ℓ₂); 1 + 1 < 2 + 2 | holds | none |
| 4.15(b) | general; q = 2, n = 0; q = 4, a = (0, 0, 1, 0), g = (0, 0, 0, 1) | value of braid(g, 0, a) at i = g at i plus a at i + π(g); a + g; (1, 1, 1, 1), mute(0, ·, i) exactly at i = 0; without the correction at i = 1 | holds | none |
| 4.15(c) | 2x = 0 on V, I a point | every swing the identity; the diagonal is fixed and no product | holds | none |
| 4.16(a) | n = 0, 1 | horizonCount = 3, 3; rootCount = 3, 1 | holds | none |
| 4.17(a)–(b) | U ≤ V; general pair; exact numbers | free = left + right; pot(sorted) + pr(V) − pr(U ⊔ V) − free = sf(U ⊓ V) + sf(U ⊔ V) − sf U − sf V ≥ 0; the three coefficients vanish | holds | none |
| 4.17(c), 5.19(b) scale facts | Ejbits_30, the grid | Qbits_K^31 < Q_0 ≤ Q_(K−1) ≤ Slack_i; (EjN_6 + 1)(EjN_9 + 1) ≤ Ej_9³ ≤ Cloud_2 | holds | none |
| 5.18(c) | u = 1/10, 1/5, uniform | 0.20775, 0.403375, 0.40875 times dim V, all below 0.75 | holds | none |
| 5.18(d) | general | left_t(x.lo) − left_t(s.lo) > (mass x − mass s)/8 + (u − t)(2·dim V − dim s.lo); floor by pot_t = pot_u + (u − t)·mass | holds | none |
| 5.19(a), (f) | N = M = 1; j = 3 unclipped | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10; 3/10 > 1/5 | holds | none |
| 5.19(c) | equal drops Δ | N·Δ ≤ 2·dim V | holds | none |

Filed text: 19 sections compared, with the Scope, Statuses, notation, Constants and Sources paragraphs and the addition of §12; departures: none. The addition filed "at GraphConnectivityAndFlows §4.1" is written as that roadmap's §4.5 at the end of the same layer and gains clauses (ii′) and (v); the filed clauses (i)–(iv) are carried, and 4.12(d) uses (ii′) where the filed route says "(ii) with errors through EjS_10", which is the precise form of that sentence.

## Not verifiable

- **SimultaneousArithmeticRealization §§1.1 and 1.2(a), (e)** (1.2(b), its *Needs:* line and the supplier contracts). That roadmap is not on main, has no open pull request, has no accepted design on the board and is not in the merge order; no text of it could be opened, so neither the ids nor what the sections state was checked. The dependency check does not see the edge while the name is unknown to it. The filed text (§2(b), board issue 42192) cites it under this name, and ObstructionToMixingPartIII and InterpolationAtRetainedPlaces cite the same roadmap.
- **VerticalFluxReductionPartIII, "its §18"** (the status of 1.3(b), the Conventions, Downstream consumers). It is a board target with no design; the citation is prose and by the family's numbering, as the filed text has it.
- **The package texts of the board-only suppliers.** HyperfiniteLengthCategories and its Parts II, III, V and VI and VerticalFluxReduction were read in their accepted design texts; their package texts are on other board pull requests and were not opened. Every id cited exists in the designs with the content used.
- **The 27 library files not opened** (Charge, Clean, Quote, Normalize, Paint, Noise, Shade, Predict, Moves, Score, Split, Packing, Embed, Slots, Price, Bounds, Cap, Fold, Offer, Offers, Fill, Sweep, Rotor, Wheel, Fixed, Tiny, Atlas, Tilt and RankCircuits/NSA/StrongSat): their declaration names in the Locator lines were not checked one by one. The statements of those sections were checked as mathematics.
- **The detail "a coupling bound k_i/2^m"** in the comparison of 4.17 with OAI26TSF §10.1.3: the copies, changes of sign and cyclic shifts were found there; this bound was not looked for.
- **T2 routes.** 2.5 and 4.16(b) name the steps of the collection's proofs; the steps were read for consistency with the cited supplier clauses, not re-proved.

## Questions for the author

- Does the text of SimultaneousArithmeticRealization that is under design number "environments and stocks" as §1.1 and "tables, signed cell tables, scalars and readiness" as §1.2 with clauses (a) and (e)? I could not open any text of it.

## Source issues

- none

## For the human reviewers

- **Licence.** The README restates the definitions and statements of 46 files of the formal library of openai/math (commit 25d68c0) and names its declarations as locators; the manifest records the repository as Apache-2.0 and all three texts as machine-written and unrefereed.
- **Merge order.** `packages/VerticalFluxReductionPartII/README.md` section 1.2 cites SimultaneousArithmeticRealization, which is in no merge order and has no accepted design; it has to be placed before this roadmap when it is accepted.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "839798b6d7f166ef9ac59936e838e7000acfefee", "job": "RT-VerticalFluxReductionPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
