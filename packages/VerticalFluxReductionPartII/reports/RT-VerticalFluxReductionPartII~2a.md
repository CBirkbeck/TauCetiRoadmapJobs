<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47426#issuecomment-8112640193 -->
Red team round 2 pass a (claude) of 4463964

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (the three declarations and two docstrings of the one file of OAI26lib that is in the cache; six passages of OAI26TSF; one of OAI26BSD), none shared beyond formulas and names of objects; largest share OAI26lib, 19 of 35 locators (one locator line per section, 16 manuscript locators); contents compared with OAI26TSF (2.8 ↔ §10.1.2, 4.17 ↔ §10.1.3, 5.19 ↔ §§12.1–12.2, 1.3 ↔ Theorems 12.3 and 18.5: four isolated comparisons, not in the manuscript's order, no layer per chapter): independent. OAI26lib is a folder of Lean files with no table of contents, and only `Flux/Target.lean` could be read here, so the wording and grouping of its other 46 files were not compared.

**Research link:** The flux theorem, the prediction of heights and the band theorem are steps of the formal proofs of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (Theorems 10.7, 12.3, 18.5) and *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (Theorem 3.65); rests on the README Summary and on OAI26TSF, OAI26BSD and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for all three sources, unrefereed texts of the OpenAI mathematics collection (openai/math; `Flux/Target.lean` and both manuscripts read). Field: mathematics (hyperfinite length categories, lattice optimisation), which passes on its own. No author matches the pull request's. Fit: far above the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one format note, not blocking. The one finding of round 1 is repaired, and the repair introduced no error: the five sections it now cites were opened at their heads and state the objects a setup uses. Every small correction and format note of round 1 that was applied is in the text as asked; the one that was disputed is disputed for a reason I reproduced. The full pass was run again: the identities, the scale arithmetic and every Check that carries a number were recomputed, the supplier unit was re-derived clause by clause, every cited supplier heading was confirmed to exist, and the filed text was compared section by section.

Source independence: 10 passages compared with 3 sources (the three declarations and two docstrings of the one file of OAI26lib that is in the cache; six passages of OAI26TSF; one of OAI26BSD), none shared beyond formulas and names of objects; largest share OAI26lib, 19 of 35 locators (one locator line per section, 16 manuscript locators); contents compared with OAI26TSF (2.8 ↔ §10.1.2, 4.17 ↔ §10.1.3, 5.19 ↔ §§12.1–12.2, 1.3 ↔ Theorems 12.3 and 18.5: four isolated comparisons, not in the manuscript's order, no layer per chapter): independent. OAI26lib is a folder of Lean files with no table of contents, and only `Flux/Target.lean` could be read here, so the wording and grouping of its other 46 files were not compared.

Research link: The flux theorem, the prediction of heights and the band theorem are steps of the formal proofs of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (Theorems 10.7, 12.3, 18.5) and *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (Theorem 3.65); rests on the README Summary and on OAI26TSF, OAI26BSD and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for all three sources, unrefereed texts of the OpenAI mathematics collection (openai/math; `Flux/Target.lean` and both manuscripts read). Field: mathematics (hyperfinite length categories, lattice optimisation), which passes on its own. No author matches the pull request's. Fit: far above the pins.

## The findings and remarks of round 1, at this head

**Pass b, F01 (P2), the definition of a setup cited a roadmap with no text: repaired.** 1.2(b) now reads "an internal environment e and an internal stock S with e's number d, that is, elements of ★Env and ★Stock(d) (ObstructionToMixingPartII §1.1) for the environments of ObstructionToMixing §0.28(a) and the stocks with dimension d of ObstructionToMixingPartII §0.23(d)", with signed cell tables at "ObstructionToMixingPartII §0.24(a)" and readiness at "ObstructionToMixingPartII §0.24(e)"; the *Needs:* line of 1.2 reads "ObstructionToMixing §0.28; ObstructionToMixingPartII §§0.23, 0.24 and 1.1; ObstructionToMixingPartIII §6.21; …". I opened each at its head:

- ObstructionToMixing §0.28(a): "An environment is a natural number d with real numbers s, zmin, M and ε", with validity; the section says it belongs with the environments that SimultaneousArithmeticRealization plans.
- ObstructionToMixingPartII §0.23(d): a stock with dimension d (finite types of colours, labels and slots, a cell per colour, a brick per label, a colour per slot) and Fits(e, S).
- ObstructionToMixingPartII §0.24(a): tables, signed cell tables and scalars; §0.24(e): activation(G, h) and Ready(tol, G), through ActivationOfProjectedProductsPartII §4.14(a), (c). Ready is stated for a fixed e and S, which is how 1.2(b) writes ★Ready(e, S, 1/L′, g).
- ObstructionToMixingPartII §1.1: internal environments and stocks as elements of ★Env and ★Stock(d), and actions with scalar and gate; it is written over §§0.23 and 0.24 and ObstructionToMixing §0.28(a).
- ObstructionToMixingPartIII §6.21(b): Veto(L, e, S), over scales G with EjS_2 ≤ G and the ports of SamplingFromExpandingNets §1.6, as 1.2(b) says.

The definition agrees, field by field, with the structure `Setup` of the library's `Flux/Target.lean` (OAI26lib lines 26–37: e, S, tolInv, veto, action, good_scalar, good_gate, activate, double). Both suppliers are earlier in the merge order than this roadmap (ObstructionToMixing and ObstructionToMixingPartII stand some fifty places above it), and the dependency check reads the new edge with no UPWARD line. The same replacement is made in the Conventions, the Dependencies of Layer 1, Scope and ownership, the supplier contracts and the module docstring of `Suggested.lean`; no place still cites a section of SimultaneousArithmeticRealization, which is named only as the layer these sections belong with. No new error: the sentence in the Conventions that lists ObstructionToMixingPartII among the roadmaps whose minor ids are the family's short references is followed by the exception for its Layer 0 sections, and ObstructionToMixingPartIII's own Conventions give the same reading (short references 1–21 are ids 1.1–4.21).

**Pass a, C01 (the two halves of Sandwich misnamed): repaired.** The Check of 2.5 reads "The lower half of Sandwich uses ρ = 1 + δ and the upper half ρ = 1". Recomputed: bscore(U, 1 + δ) ≤ res S bounds res S from below, res S ≤ bscore(W, 1) from above, and bscore(U, 1 + δ) − bscore(U, 1) = −δ·ht U ≤ 0.

**Pass a, C02 (where the strictification theorem is proved): repaired.** The status of 1.3(b) and the Conventions read "the strictification theorem (VerticalFluxReduction §3.7(c), proved in VerticalFluxReduction §5.13(c))". The accepted design of VerticalFluxReduction has `### 3.7` and `### 5.13`, and its §3.7 says the theorem is proved in 5.13(c).

**Pass a, C03 and pass b, C02 (five clauses or six): repaired.** The unit reads "The targets of this section are the six clauses above, (v) giving the generality in which (i), (ii), (ii′) and (iv) hold."

**Pass a, C04 (no section divides by dim V): repaired.** The Check of 1.2 reads "What the later sections use is that dim V is positive and not EjS_5-tiny: 5.18(c) needs it to place 0.40875·dim V + 8.75ε … below (3/4)·dim V, and 5.18(d) to place EjS_10-tiny errors below dim V/(40·tier_6)". Both uses are in the routes of 5.18(c) and 5.18(d) as written.

**Pass b, C03 (the proof located at a part with no text): repaired, differently.** The citation is now "VerticalFluxReductionPartIII §4.18" in the Conventions and in both status lines of 1.3. The accepted design of VerticalFluxReductionPartIII has the heading `### 4.18 The vertical flux reduction`, and that roadmap follows this one directly in the merge order.

**Pass b, N01 (a "there" shorthand): repaired.** The Constants bullet reads "Slack_i ≤ Slack_0 = Ej_0 (HyperfiniteLengthCategoriesPartII §5.14(d))"; no "there" shorthand for a roadmap remains in the README.

**Pass b, N02 ("exactly one"): repaired.** Both Checks of 4.15 read "exactly when exactly one of". Recomputed at q = 4, n = 1, a = (0, 0, 1, 0), g = (0, 0, 0, 1): the composite is (1, 1, 1, 1), mute(0, ·, i) holds there iff 1 + i = 1, that is at i = 0; mute(0, g, i) never holds and mute(0, a, i + 1) holds iff i = 0.

**Pass a, N01 and pass b, C01 (the *Needs:* line of 4.12 cites the unit by its layer and title): not changed, and the reason given holds.** The line still reads "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers of a supermodular function and invariant minimisers)". I ran the section check on a scratch copy with that one line changed to "GraphConnectivityAndFlows §4.5": it reports one blocking line, that §4.5 is not in the supplier's README on main, where the text as it stands gives none. The id can go on the line only once the unit stands in the supplier; every other place (the route and Checks of 4.12, the Dependencies of Layer 4, Scope, the supplier contracts) already gives §4.5. Not raised again.

## Format notes

## N01 — The comparison in Scope and ownership names "SlopesOfHermitianVectorBundles §3.1" without the folder it stands in

That roadmap is not a top-level folder: it is `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles` (its `### 3.1 Harder–Narasimhan steps` is there), so a reader who looks for a roadmap of that name beside the others finds none. The filed text gives the full name. Would read better as "RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1"; it is a comparison, not a need.

## Verified sound

Counts: 0 declarations of `Suggested.lean` (the file declares nothing; its module docstring, 68 lines, read whole); 19 sections of the README read in full with their clauses, routes, Checks, the Conventions, Scope, the supplier contracts and the References; 1 supplier unit read in full; 14 manuscript locators opened (13 of OAI26TSF, 1 of OAI26BSD); 1 library file opened; 51 Checks read (47 in the README, 4 in the unit), of which the ones with numbers were recomputed (table below); every cited supplier heading confirmed to exist (23 roadmaps).

**Headline theorems.** The flux theorem 1.3(b), the prediction of heights 2.8, the joint choice of peaks 4.17(c) and the band theorem 5.19(e). None is statable at the pins: inputs, mills, pools, length categories at a scale, R_G, legality and sectors are in neither pinned library (the pinned Tau Ceti has no `tinyHorizon`; Mathlib's `Hyperreal` has no internal types). The module docstring names each with the carriers it lacks. The file declares nothing, so nothing is padding and there is no declaration to elaborate; no `#check` comparison was run for that reason. The clauses statable against Mathlib (2.6(c), 4.13(f), 4.15(b), 5.19(f)) are computations the routes use and stay in the README. The clauses of the supplier unit are statable against Tau Ceti's `IsSubmodular`, but the supplier's `Suggested.lean` carries no signature for a section of its Layer 4, so no declaration is owed.

**Policy.** The pull request changes only the package folder (README.md, Suggested.lean, additions.json, the unit, metadata.toml and two reports). No pull-request number, process word, machine path, `lemma`, `set_option`, gap wording or "must provide" in the README, the Lean file or the unit. Every section has a locator and a *Needs:* line; no list of another roadmap's sections stands after a bare opener, and no shorthand for another roadmap remains.

**The supplier unit (GraphConnectivityAndFlows §4.5).** The supplier is on main; its Layer 4 ends with `### 4.4` (a `###` heading, a *Needs:* line of the form "§4.1, §4.2; Mathlib …; Tau Ceti …", then `**Checks.**`) before `### Examples`, and no line of its README mentions 4.5: the id is the next free one and the unit has the form of the last unit. It carries no source line, no record line and no gap, and derives each clause in its Route. Re-derived: (i) is the supermodularity of w_t after writing w_s = w_t + (t − s)·μ at b and at a ⊔ b; (ii) and (ii′) follow from (i) with the two maximiser inequalities, the middle term being ≥ 0 for s ≤ t and μ monotone, and 0 ≤ (t − s)(μ(a ⊔ b) − μ b) ≤ j₁ + j₂ ∈ J gives membership by convexity; (iii) from (ii) at ε = ε′ = 0; (iv) from the sublattice of minimisers. `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers` are in `TauCeti/Order/Lattice/Submodular.lean`. Nothing at the pins or in a roadmap states the two-tilt comparison: Tau Ceti's Harder–Narasimhan files (`TauCeti/Order/HarderNarasimhan/Basic.lean`, `Shift.lean`) work with a rank into ℕ and shifts by an antitone sequence, and a search of main and of every open roadmap for tilted maximisers, the two-tilt inequality, page bands, signed shift systems and the tiny horizon finds no match. No other package on the board adds a section to GraphConnectivityAndFlows.

**Dependency check.** Output: `depcheck: 169 roadmaps, 968 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)` and `sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**Library names at the pins.** `convexHull_min` (`Mathlib/Analysis/Convex/Hull.lean`), `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`), `LinearMap.graph` (`Mathlib/LinearAlgebra/Prod.lean`), `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`) and the module `Mathlib.Analysis.Real.Hyperreal` exist.

**Sources.** Opened at the printed pages the README gives (the running head of p. 331 reads the page number): OAI26TSF Definitions 10.2, 10.3, 10.4 (lines 13603, 13610, 13619, p. 273), §10.1.2 (line 13636, p. 273), Theorem 10.7 (line 13687, p. 274), §10.1.3 (line 13694, p. 275), §12.1 and §12.1.1 (lines 16323, 16329, p. 328), Theorem 12.3 (line 16396, p. 329), §12.2 (line 16454, p. 330), Definition 12.5 (line 16565, p. 333), Proposition 18.3 (line 23822, p. 477), Theorem 18.5 (line 24156, p. 484); OAI26BSD Theorem 3.65 (line 4317, p. 88). The details the comparisons state are in the text: δ = 1/E_15 (line 13623) and L = E_16 (line 13587); the tolerance 1/E_34 (line 13690); copies, changes of sign and cyclic shifts (lines 13699–13726) and the coupling bound k_i/2^m (line 13777), which round 1 had left unchecked; the mesh of step 1/e_9 in [0, .1] with p = B + (1 − t)m and q = B + D − (1 + t)m (lines 16383–16385); the normalisation a = Δm(X) + Δm(Y) + 1/e_6 (line 16571); the bound 3000 (line 23850). OAI26lib `Flux/Target.lean`: `Setup`, `Answer` and `Theorem` agree with 1.2(b), 1.3(a) and 1.3(b) clause by clause (10·target, 1 ≤ dim, penalty ≤ dim/100; the regime is a hypothesis of the second conjunct only).

**Supplier citations.** One row per roadmap cited by a *Needs:* line, directly or through the Dependencies paragraph it points to. "Head" is the open pull request's head; "design" is the accepted design text of a roadmap that exists only on the board. Where the last column says "heading", the id's heading was confirmed this round and its content was read in round 1, not reopened.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ObstructionToMixing §0.28 | yes (head) | yes | (a): environments (d, s, zmin, M, ε) and validity |
| 1.2 | ObstructionToMixingPartII §§0.23, 0.24 and 1.1 | yes (head) | yes | 0.23(d) stocks and Fits; 0.24(a) tables, signed cell tables, scalars; 0.24(e) Ready(tol, G); 1.1 ★Env, ★Stock(d), actions with scalar and gate |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes (head) | yes | (b): Veto(L, e, S) over scales ≥ EjS_2 and ports |
| 1.2 | ActivationOfProjectedProductsPartII §4.14; SamplingFromExpandingNets §1.6 | yes (head) | heading | named in §0.24(e) and §6.21(b) for the same use |
| 1.1, 1.2, 1.3, 2.5, 2.7, 2.8, 4.14 | InterpolationAtRetainedPlaces §§6.20, 6.21 | yes (head) | yes | 6.21: pools with Ω small at G, paints with batch, out, lock, yield(d, 𝔪) = out(ker(zone batch, lock)), Prediction(𝔪, r) with the same two bounds; (a) orePi |
| 1.1, 2.5, 2.6, 2.7, 4.14, 4.16 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.8, 3.9, 4.11, 5.13 | yes (head) | 5.13 yes; others heading | 5.13: δ = res d, lip = res L (i); depth completeness at N ≼ A (ii); browse (iii); zones of ores (v) |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6, 1.7 | yes (head) | heading | |
| 2.4, 2.8 | RestrictionSpacesOfStations §5.17 | yes (head) | heading | GlobalAndLocalRegisters §5.13 cites its (b) for the gauge |
| 4.16 | SimultaneousNearMinimizers §4.17 | yes (head) | heading | |
| 1.1, 1.3, 3.9, 3.11, 4.13 | ExtractionOfGaussianFlags §§1.1, 2.9 | yes (head) | heading | 2.8 and 2.9 are the extraction theorem and templates |
| 4.12 | GraphConnectivityAndFlows Layer 4 (the unit §4.5 this package adds) | yes (the unit) | yes | (i) and (ii′) with K = R_G, the lattice of sectors, w = pot_0, μ = mass, J the EjS_10-tiny elements |
| 1.1–5.19 | HyperfiniteLengthCategories §§1.1–1.3, 2.4, 2.5, 3.6–3.8, 4.9–4.13 | yes (design) | heading | |
| 1.1–5.19 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14 | yes (design) | 5.14 yes; others heading | 5.14(b), (d), (e): Qbits_i = 2^(idx^(i+1)), Slack_0 = Q_K = Ej_0, Slack_i ≤ Slack_0, Cloud_i = exp(Slack_i), Ejbits_j = Qbits_K^(j+1) |
| 1.1–4.16 | HyperfiniteLengthCategoriesPartIII §§2.6–2.8, 3.9–3.14, 4.15–4.17 | yes (design) | heading | |
| 2.5 | HyperfiniteLengthCategoriesPartV §§1.1, 1.3, 1.4 | yes (design) | heading | |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | heading | |
| 2.4–5.18 | VerticalFluxReduction §§1.1, 2.3, 2.4, 2.5, 2.6 | yes (design) | heading | 3.7 and 5.13, named in the status of 1.3(b), exist too |

Comparisons and status citations, not needs: VerticalFluxReductionPartIII §4.18 (design, heading exists); ExtractionOfGaussianFlags §2.8 and ExtractionOfGaussianFlagsPartVI §5.17 (heads, headings exist); ComparisonSortingAndSelection §4.1 (main); NonstandardExtensionsAndTransfer §4.8 (head); SlopesOfHermitianVectorBundles §3.1 (main, N01). The end goals ZerosOfEllipticLFunctions and RankAndOrderOfVanishing and TateShafarevichFiniteness each have an open roadmap pull request.

**The adversarial pass.** Values computed on each side.

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| 1.1(d) price | Y = ⊥ | charge(pull ⊥) − charge(pull ⊥) − rate·0 = 0 | holds | none |
| 1.3(a) | s = (⊥, ⊥) | gain 0 ≤ 10·target·0; 1 ≤ 0 fails | only the dimension clause excludes it | none |
| 2.4(b) | fst at (graph, ⊥); injective f at (⊤, f U′); surjective f at (f⁻¹V, ⊥) | charge(⊥_X) + charge(⊥_Y) + charge(⊤_X) ≤ charge(⊥_X); charge(U′) ≤ charge(f U′); charge(V) ≤ charge(f⁻¹V) | holds | none |
| 2.4 Checks | w = dim, c = 1 and c = 0 | charge_w(U) = dim U + dim den X; c = 0 fails at (⊤, ⊥) | holds | none |
| 2.6(a) | general | left 2·dim(U ⊔ f ker) + 2·dim g(N); right (2·dim(U ⊔ W) − dim U − dim W) + dim U + dim g(N) + (dim W + dim g(N)), W = f(ker(N, g)) | equal | none |
| 2.6(b) | blank g at ⊥ and W; shear | bscore(blank g, U, ρ) = −lip·dim U − 2·lip·echo g − ρ·ht U; bscore(shear, U, ρ) = −lip·mean travel − lip·(echo g + echo joint) − ρ·ht U | Aware(mist, res ink) follows from Sandwich | none |
| 2.7(c) | N = ⊥ on a bare X | 0 ≤ expense(W) ≤ v ≤ charge(⊥) = 0 | v = 0 | none |
| 2.8 | U = yield d; lower W | res a ≤ (1 + δ)·ht(yield d); ht(yield d) ≤ ht W + lip·travel(W, yield d) ≤ res a | holds | none |
| 3.10 | v = ρ·dim; (b) along s | dim U + dim V = dim(U ⊓ f⁻¹V) + dim(f U ⊔ V); s⁻¹(U ⊓ ker r) = ⊥ | holds | none |
| 3.11(a) | price along a move with lift g; −leak | tc_a(U ⊓ f⁻¹V) = tc_a U ⊓ g⁻¹ tc_b V; tc_b(f U ⊔ V) = g(tc_a U) ⊔ tc_b V, using both tubes surjective; dim widen(⊓) + dim widen(⊔) ≤ dim widen U + dim widen V | both are scores | none |
| 3.11(b) | security ≤ Ej_14^n | charge ≤ Ej_14^n·Ej_19/Ej_21; leak ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20) | EjS_17-tiny by (E1) | none |
| 3.11(d) | ⊤ on a rated berth | testCost(⊤) = 0, pr(⊤) = testCost(⊥)/denom − (rate(d)/denom)·dim ≤ dim/1000 | testCost(⊥)/denom moderate | none |
| 4.12(c) | general | pot_t(y) = pot_s(y) − (t − s)·mass y at y and at f x ⊔ y; tl(u, y) = mass(u ⊔ y) − mass y | the splice at tilt t | none |
| 4.12(e) | ⊤ at t = 0 and t = 1/10 | pot_0(x) ≤ pr(x.hi) ≤ₐ pr(⊤); (1/5)·dim ≤ₐ dim/1000 fails | holds | none |
| §4.5 Checks | chain μ = 0, 1, 2, w = 0, 3/2, 2; J = ℤ in ℚ, t = 1/2 | w_1 = 0, 1/2, 0; w_2 = 0, −1/2, −2; (t − s)(μ 2 − μ 1) = 1 = ε + ε′; w_(1/2) = 0, 1, 1 and 1/2 ∉ ℤ | holds; bound attained; convexity needed | none |
| 4.13(c) | general | travel(U × V, graph f) = dim U + dim V + dim X − 2·dim(U ⊓ f⁻¹V); with dim(U ⊓ g⁻¹U) = 2·dim U − dim(g U ⊔ U) it is 2·spill + dim X | holds | none |
| 4.13(e) | signs on an n-set | 2·⌊(x + n)/2⌋ − n ∈ (x − 2, x]; lip/denom ≤ Ej_16^k·Ej_5^k/Ej_19 | within 2; EjS_14-tiny | none |
| 4.15(a)–(c) | composite of rows; 𝔽₂ model | (row(g)∘row(a) x)_i = ± x_(src_a(src_g i)), sign mute(g, i) xor mute(a, src_g i); value of braid(g, 0, a) at i = g_b + σ(g)·i + a_b + σ(a)·(i + π(g)) | laws agree with 4.14(a) | none |
| 4.17(a) | general pair | pot_τ(sorted) + pr(V) − pr(U ⊔ V) − free_τ(U, V) = sf(U ⊓ V) + sf(U ⊔ V) − sf U − sf V ≥ 0 | holds | none |
| 4.17(b) | expansion; W = bincut V′ | invoice = deficit U + deficit V + testCost V + lip·(ρ·travel + σ·dim U + ω·dim V); charge(cut) + lip·tariff = invoice at W = bincut V′, and ≥ invoice in general by the Lipschitz bound | the displayed identity; Tendered | none |
| 4.17(c) | Ejbits_30 | 2^(31·idx^(K+1)) < 2^(2^idx) = Q_0 ≤ Q_(K−1) ≤ Slack_680000000 | q ≼ A and G-moderate | none |
| 5.18(b) | anchor | tl(y, w) = tl(w, y) + mass y − mass w, mass w ≥ mass x ≥ₐ mass y | EjS_8-tiny | none |
| 5.18(c) | u = 1/10, 1/5, uniform | 0.20775, 0.403375, 0.40875 times dim V, against 0.75 | holds | none |
| 5.18(d) | floor and gain | pot_t(n) − pot_t(s) ≤ₐ (u − t)(mass n − mass s); gain > (mass x − mass s)/8 + (u − t)(2·dim V − dim s.lo) | holds | none |
| 5.19(a), (f) | N = M = 1; the bound | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10; (tier_6 + 1/2)/(10·tier_6) ≤ 1/5 iff tier_6 ≥ 1/2 | holds | none |
| 5.19(c) | sum over i < N | N·(mass x_k − mass x_(k+1)) ≤ mass x_0 − mass x_N ≤ 2·dim V | EjS_8-tiny at N = EjN_9 | none |

Filed text: 19 sections compared (board issue 42192), with the Scope, Statuses, notation, Constants and Sources paragraphs and the addition filed in §12; departures: none. Sections 1–19 are carried as 1.1–5.19 with every clause, constant and status; §2(b) is carried as corrected after pass b's F01 of round 1 (the row `corrected` of the repair's report was checked against that finding: the filed citations of SimultaneousArithmeticRealization §§1–2 follow the same text to ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23–0.24, where each section says it belongs with that roadmap's Layer 1). The addition filed at GraphConnectivityAndFlows §4.1 is the unit §4.5 with the filed clauses (i)–(iv), and gains (ii′), (v) and the third inequality of (ii). The end goal of the filed "Why it matters" is the one the README's Summary names.

## Not verifiable

- **The declaration lists of OAI26lib** in the Locator lines of 1.1, 1.2 and 2.4–5.19: only `Flux/Target.lean` is in the cache, so the names in the other 46 files, and that each statement has a closed term there, were not checked. Round 1's pass a reports having read 19 of them.
- **The package texts of the board-only suppliers** (HyperfiniteLengthCategories and its Parts II, III, V and VI, VerticalFluxReduction): their accepted designs were read; their packages stand on other board pull requests.
- **SimultaneousArithmeticRealization Layer 1**, named in prose as where environments, stocks and readiness belong: that roadmap has no accepted text; nothing in this roadmap needs it now.
- **The T2 routes** (2.5, 4.16(b)): read for consistency with the cited supplier clauses, not re-proved.

## Source issues

- none

## For the human reviewers

- **Licence.** The README restates definitions and statements of 46 files of the formal library of openai/math (commit 25d68c0) and names its declarations as locators; `sources.toml` records the repository as Apache-2.0 and all three texts as machine-written and unrefereed.
- **Not tested.** OAI26lib has the largest share of the locators (19 of 35); only `Flux/Target.lean` could be read here, so wording and grouping were not compared with its other 46 files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4463964f61ce4c5ce0c31f3ed155dd98fa09ffb0", "job": "RT-VerticalFluxReductionPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
