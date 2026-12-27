<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47426#issuecomment-8110483956 -->
Review (claude) of 839798b

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources, none shared beyond quoted theorem titles and formulas; largest share OAI26lib, 19 of 35 locators; contents compared with OAI26lib (a folder of files with an import graph, no table of contents) and with the contents of OAI26TSF (§§10.1.2, 10.1.3, 12.1.1, 12.2, 12.3, 18 are compared in 2.8, 4.17, 5.19, 1.3, not in the manuscript's order): independent.

**Research link:** the sections state, as the OpenAI Math Release formal library (OpenAI, 2026) has them, the flux theorem and band theorem used in the two unrefereed preprints of that release on finiteness of Tate–Shafarevich groups and on Birch–Swinnerton-Dyer over ℚ (OpenAI, 2026); README Summary and OAI26TSF Theorem 12.3 and §12.1.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the four headlines being declarations of github.com/openai/math (Flux/Target, Predict, Quiver, Mesh at commit 25d68c0, read), with no refereed source. The field is mathematics (lattices of subobjects, nonstandard methods).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. The nineteen sections carry the filed text statement by statement, every recomputed identity, Check and constant comparison came out as written, the cited declarations of the collection's Lean library are where the README says, and the unit added to GraphConnectivityAndFlows is correct, general and placed at the next free id. There are three small corrections (a *Needs:* line that cites a whole layer, a mislabelled clause of a supplier, and a supplier whose text cannot be opened) and two format notes, none blocking.

## C01 — The *Needs:* line of 4.12 cites all of Layer 4 of GraphConnectivityAndFlows where one section is used

An implementer who reads the line "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers of a supermodular function and invariant minimisers)" (4.12, line 394) is placed behind residual characterisations, non-crossing lemmas and the poset of minimum cuts (§§4.2–4.4 there), none of which 4.12 uses. The layer's Dependencies paragraph (line 554) and the supplier contract (line 759) already name the section exactly: §4.5, clauses (i) and (ii′), and the unit in `packages/VerticalFluxReductionPartII/additions/tilted-maximisers.md` carries that id, which is free in the supplier on main (its Layer 4 ends at §4.4). The smallest change: write `GraphConnectivityAndFlows §4.5` on the *Needs:* line.

## C02 — The supplier contract calls SimultaneousNearMinimizers §4.17(d) "capture"; that clause is the two-stage transfer

In "From TauCetiRoadmap.SimultaneousNearMinimizers" (line 748) the entry reads "the shelf queue and capacity, with capture (§4.17(d))". At that roadmap's open head, §4.17(d) is headed *Two-stage transfer* (a relation between elements represented at two stages holds exactly when it holds of the representatives at most index points); capture is HyperfiniteLengthCategories §1.1(c), as the route of 4.16(b) (line 503) itself cites it, side by side with §4.17(d). A reader who opens §4.17(d) looking for capture does not find it. The smallest change: "with the two-stage transfer (§4.17(d))".

## C03 — SimultaneousArithmeticRealization §§1.1 and 1.2, cited in 1.2(b), have no text that can be opened

The setup of 1.2(b) takes environments, stocks, scalars, signed cell tables and readiness from SimultaneousArithmeticRealization §§1.1, 1.2(a) and 1.2(e), as the filed text does (its §2(b) cites SAR-I §§1–2). That roadmap is on the board as a filed target without an accepted text, is not on main, is not an open pull request and is not in the merge order, so the two headings cannot be opened and the dependency check does not see the edge. The filed text of that roadmap does put environments and stocks in its §1 and signed cell tables, scalars and activation problems in its §2, and ObstructionToMixingPartIII §6.21 (open head) cites the same ids, so the numbering is the family's; but a reader today finds these objects only in ObstructionToMixingPartII §§0.23 ("Cells, bricks and stocks") and 0.24 ("Tables, scalars, the square law and readiness"), which the cited §1.1 of that roadmap rests on. The citation stays as filed. It would help to add, in the "From TauCetiRoadmap.SimultaneousArithmeticRealization" entry, one sentence saying that the same objects are stated in ObstructionToMixingPartII §§0.23 and 0.24, so that 1.2(b) can be read before that roadmap has a text.

## N01 — The *Needs:* lines name seven suppliers without section ids

For HyperfiniteLengthCategories and its Parts II, III, V and VI, VerticalFluxReduction and SimultaneousArithmeticRealization, each *Needs:* line points to the layer's Dependencies paragraph, which holds the signed ids. The Conventions say so and the ids are complete there (75 citations, all resolved below); when those roadmaps have texts in the content repository the ids belong on the *Needs:* lines themselves.

## N02 — In the manuscript comparison of 5.19, the assumption quoted from OAI26TSF §12.1.1 stands on p. 329

§12.1.1 begins on p. 328 as cited; the mesh of step `1/e_9` in `[0, .1]` and the legal family of maximising pairs are on p. 329 (OAI26TSF line 16383). "§12.1.1 (pp. 328–329)" would send the reader to the page.

## Verified sound

**Mechanical checks.** Dependency check: `depcheck: 160 roadmaps, 940 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all empty), with the citations of roadmaps not on main read at the open heads of ExtractionOfGaussianFlags, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, ActivationOfProjectedProductsPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII, SamplingFromExpandingNets, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices and SimultaneousNearMinimizers. `packages/VerticalFluxReductionPartII/Suggested.lean` elaborates with `lake env lean` and prints nothing: no error, no warning, no `sorry` (the file declares nothing), no `set_option`, one Mathlib import that exists at the pin.

**Principles.** No route-specific shortcut (2.4(d) is stated for every weight, 2.6(c), 4.13(f), 5.19(f) in general form, the addition for every lattice and ordered field); nothing re-planned (the suppliers' objects are cited, the statement Prediction(m, r) is InterpolationAtRetainedPlaces §6.21's and only its proof is here); supply runs one way; no copied passage; no algorithm (the comparator sweep of 4.14 is a statement about an existing fixed subobject, not a procedure); no sorry'd data.

**Headline theorems and `Suggested.lean`.** The README's headlines are the flux theorem 1.3(b), the prediction of heights 2.8, the joint choice of peaks 4.17(c) and the band theorem 5.19(e). None is statable at the pins: each quantifies over inputs, mills, pools and subobjects of objects of a length category at a scale, and the pinned Tau Ceti has no length category, mill or internal universe (searched by object; no file declares one), while Mathlib's `Hyperreal` gives none of them. The module docstring names all four with the carriers each lacks. The file has no sorried theorem, so the one-tactic probe has no subject and nothing is padding; the four clauses statable against Mathlib (2.6(c), 4.13(f), 4.15(b), 5.19(f)) are lemmas of the routes and rightly stay in the README. No backticked name in the README is presented as this roadmap's own: the backticked names are Mathlib's and Tau Ceti's, all opened at the pins (below).

**Library declarations opened at the pins.** Mathlib: `convexHull_min` (`Mathlib/Analysis/Convex/Hull.lean`), `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`), `LinearMap.graph` (`Mathlib/LinearAlgebra/Prod.lean`), `ZMod`, the module `Mathlib.Analysis.Real.Hyperreal`. Tau Ceti: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`; the last two ask `[Add K] [Preorder K]` with the two monotonicity classes, which a linearly ordered field or commutative ring has), `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`, "a modular strictly monotone rank and a supermodular degree on a lattice").

**Sources: the sample.** All fifteen sampled sections (1.1, 1.2, 1.3, 2.4, 2.6, 2.7, 3.9, 3.10, 4.12, 4.13, 4.14, 4.15, 4.17, 5.18, 5.19) were checked against the text of the library files they name, at commit 25d68c0; I also read the files of 2.5, 2.8, 3.11 and 4.16. Every declaration name in the README's Locator lines (485 names in 48 files) is declared in the file named. Statements compared term by term with the library text: `Regime` (five fields, equal to 1.1(a)), `Bare`, `Clean`, `Plain`, `charge`, `tubePow`, `probe`, `fee`, `Request`, `Sync`, `Good`, `Valid` (24 fields, equal to 1.2(a)), `Request.Setup` (equal to 1.2(b), with `activateScale` = EjS_8), `Request.Answer` and `Theorem` (equal to 1.3); `charge_change`, `charge_spell`, `Clean.splice`; `dim_throw`, `ink`, `mist`, `aware`; `score`, `cost`, `approved`, `predict`, `prediction`; `Job`, `Seat`, `Moves`, `Score`; `deficit`, `security`, `Safe`, `B`, `D`, `Rated`; `left`, `right`, `Peak`, `cross`, `drop`, `mass_tilt`; `tariff`, `layout`; `Sweep`, `orbit`; `Rotor` (all laws), the bit `braid`, `row`, `unfold_swing`; `Quoted.peak`, `quiver`; `Guarded`, `Band` (with `0 ≤ tilt ≤ 1`), `Peak.anchor`, `credit`, `credit_late`, `select`, `chain`; `tick`, `tick_bounds`, `late`, `inner`, `outer`, `quiet`, `band`; `tiny_of_cloud`, `strong_sat`, `choose`. No hypothesis is dropped and no constant differs. Manuscript locators, read in the cached texts with printed pages confirmed on the running heads of pp. 274 and 329: OAI26TSF Definitions 10.2, 10.3, 10.4 (p. 273), §10.1.2 (p. 273), "Estimating height by optimization" (p. 274), Theorem 10.7 (p. 274), §10.1.3 (p. 275), §12.1.1 (p. 328), Theorem 12.3 (p. 329), §12.2 (p. 330), its two named paragraphs (p. 331), Definition 12.5 (p. 333), Proposition 18.3 (p. 477), Theorem 18.5 (p. 484); OAI26BSD Theorem 3.65 (p. 88), whose proof cites Theorem 18.5. The stated differences hold where I read them: δ = 1/E_15 in Definition 10.4, L = E_16 (p. 272), the functor of Theorem 12.3, the bound 3000 of Proposition 18.3, the mesh of step 1/e_9 in [0, .1] with p = B + (1 − t)m and q = B + D − (1 + t)m (p. 329), and a = Δm(X) + Δm(Y) + 1/e_6 in Definition 12.5. The author flagged no locator as unverified.

**The supplier addition** (`additions/tilted-maximisers.md`, GraphConnectivityAndFlows §4.5). It belongs to that roadmap and layer: Layer 4 on main is "the structure of minimum cuts", §4.1 defines submodular functions on a lattice and proves the sublattice of minimisers, and the comparison of maximisers of `w − θ·μ` across θ is the lattice statement behind nested parametric cuts. It is general (any lattice, any linearly ordered field, clause (v) for ordered commutative rings) and not shaped by its consumer: 4.12 uses (i) and (ii′) only. No roadmap on main or open, and neither pinned library, states it (searched for supermodular functions minus a modular one, by object). The id 4.5 is the next free one (the layer's units are `### 4.1`–`### 4.4`, and the supplier's README names no §4.5), the form is that of §4.4 (heading, prose, `*Needs:*`, `**Checks.**`), there is no record line, no source line (the derivation is in its Route) and no gap wording. The supplier's Lean file states headline theorems of its Layers 2, 6 and 7 and nothing of Layer 4, so no declaration is owed. I proved each clause again and recomputed the four Checks (rows below).

**Duplication audit.** By object: charge, clean maps, requests, berths, moves, scores, tilted potentials, peaks, trays, sweeps, signed shift systems, browsable types, page bands occur in no roadmap on main or open and in neither pinned library. What the suppliers own is cited and not restated (travel, splice, sorting, mass and tl: VerticalFluxReduction §§2.4, 2.5; weights: HyperfiniteLengthCategoriesPartIII §4.17; pools, paints, Prediction: InterpolationAtRetainedPlaces §6.21; gauges: RestrictionSpacesOfStations §5.17). Compared and not used, each opened: GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §3.1 (the largest maximiser of `g_θ`), ComparisonSortingAndSelection §4.1 (`comparator`), NonstandardExtensionsAndTransfer §4.8(a), `TauCeti.RankDegree`. No open pull request changes this roadmap, drops an id it cites, or adds §4.5 to GraphConnectivityAndFlows.

Overlap check: read GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartVI (the open list; the two other lists are empty); Prediction(m, r): the statement is InterpolationAtRetainedPlaces §6.21's and its proof this roadmap's 2.8, as both texts say; the flux theorem: stated here in 1.3(b), named by ExtractionOfGaussianFlags only as a consumer's use of its §2.8; nothing else shared.

**Supplier order.** Every supplier is on main (GraphConnectivityAndFlows) or earlier in the merge order, except SimultaneousArithmeticRealization (C03). VerticalFluxReductionPartIII, RestrictionToSynchronizedIntervalsPartII and the three end goals appear as consumers only, in prose outside every *Needs:* line. The 75 citations of the Dependencies paragraphs were resolved one by one: the open-pull-request suppliers at their heads, HyperfiniteLengthCategories and its Parts II, III, V and VI and VerticalFluxReduction in their accepted board designs, GraphConnectivityAndFlows on main with the unit. For each I opened the section and read the clause used; the note gives its heading.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §§2.5, 4.9, 4.10 and 4.11 | yes (board design) | yes | Transfer and the quotation; Spaces, laws, plots, legal elements; Le… |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 4.12 and 5.14 | yes (board design) | yes | The horizon and the scales; The residue field and the residue map… |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12, 3.14 and 4.15 | yes (board design) | yes | Objects, elements and subobjects; Additive relations and graphs; Ma… |
| 1.1 | GlobalAndLocalRegisters §§2.5, 3.7 and 5.13 | yes (open head) | yes | Inputs; Registers and arrows; The mill |
| 1.1 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | Pools, paints and product ores |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes (open head) | yes | Powers, disjoint unions and repetition |
| 1.1 | RestrictionSpacesOfStations §5.17 | yes (open head) | yes | Reduction data and gauges |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (board design) | yes | Detection, length, rank–nullity and mo |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.2 and 2.7 | yes (board design) | yes | The horizon and the scales; Legal residue families; small types |
| 1.2 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (board design) | yes | Weights and the dimension of a hyperfi |
| 1.2 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | Pools, paints and product ores |
| 1.2 | SimultaneousArithmeticRealization §§1.1 and 1.2 | no text to open | not verifiable | see C03 |
| 1.2 | ObstructionToMixingPartII §1.1 | yes (open head) | yes | Actions of a stock on an object |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes | The veto |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | yes (open head) | yes | Activation problems and certificates |
| 1.2 | SamplingFromExpandingNets §1.6 | yes (open head) | yes | Nets, expansion and ports |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (board design) | yes | Sectors and induced flags |
| 1.3 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | Pools, paints and product ores |
| 1.3 | ExtractionOfGaussianFlags §2.9 | yes (open head) | yes | Templates, concerts and the statement |
| 2.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes | Residue sums and averages at a scale |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§2.6, 3.9, 3.10, 3.11, 3.12, 4.15 and 4.17 | yes (board design) | yes | Zones and their lattice; Objects, elements and subobjects; Wire map… |
| 2.4 | RestrictionSpacesOfStations §5.17 | yes (open head) | yes | Reduction data and gauges |
| 2.4 | VerticalFluxReduction §§2.3, 2.4 and 2.6 | yes (board design) | yes | Spellings: maps written as descending ; Rank distance, the splice f… |
| 2.5 | HyperfiniteLengthCategoriesPartII §§2.6 and 4.12 | yes (board design) | yes | The residue field and the residue map; Residue sums and averages at… |
| 2.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (board design) | yes | Weights and the dimension of a hyperfi |
| 2.5 | HyperfiniteLengthCategoriesPartV §§1.1, 1.3 and 1.4 | yes (board design) | yes | Tickets, worlds, readers, forms; the p; The fallback and the master… |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7 | yes (open head) | yes | Grids, shapes, contexts, clocks, table; Blocks, bundles and their p… |
| 2.5 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9 and 5.13 | yes (open head) | yes | Price readers and frames; Inputs; Registers and arrows; Bundles, ca… |
| 2.5 | InterpolationAtRetainedPlaces §§6.20 and 6.21 | yes (open head) | yes | Rich palettes and broad scripts; Pools, paints and product ores |
| 2.6 | HyperfiniteLengthCategoriesPartII §§2.6 and 4.12 | yes (board design) | yes | The residue field and the residue map; Residue sums and averages at… |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.6, 2.7 and 2.8 | yes (board design) | yes | Zones and their lattice; Detection, length, rank–nullity and mo; Le… |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | The mill |
| 2.6 | VerticalFluxReduction §§2.4 and 2.6 | yes (board design) | yes | Rank distance, the splice formula, pow; Weights, residue representa… |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§2.6, 3.9, 4.15, 4.16 and 4.17 | yes (board design) | yes | Zones and their lattice; Objects, elements and subobjects; Hyperfin… |
| 2.7 | GlobalAndLocalRegisters §§3.7, 3.8, 3.9 and 5.13 | yes (open head) | yes | Registers and arrows; The register signature; Bundles, capacity, co… |
| 2.7 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | Pools, paints and product ores |
| 2.7 | VerticalFluxReduction §§2.3, 2.4 and 2.6 | yes (board design) | yes | Spellings: maps written as descending ; Rank distance, the splice f… |
| 2.8 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | Pools, paints and product ores |
| 2.8 | RestrictionSpacesOfStations §5.17 | yes (open head) | yes | Reduction data and gauges |
| 3.9 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 and 5.14 | yes (board design) | yes | Legal residue families; small types; Residue sums and averages at a… |
| 3.9 | ExtractionOfGaussianFlags §1.1 | yes (open head) | yes | Powers, disjoint unions and repetition |
| 3.9 | VerticalFluxReduction §§1.1 and 2.3 | yes (board design) | yes | Moderate hyperintegers, their action o; Spellings: maps written as… |
| 3.10 | HyperfiniteLengthCategoriesPartII §§4.12 and 4.13 | yes (board design) | yes | Residue sums and averages at a scale; Telescoping over internal sub… |
| 3.10 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13, 4.15 and 4.17 | yes (board design) | yes | Objects, elements and subobjects; Maps, images and kernels; Injecti… |
| 3.10 | VerticalFluxReduction §§1.1, 2.4 and 2.5 | yes (board design) | yes | Moderate hyperintegers, their action o; Rank distance, the splice f… |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 3.8, 4.12 and 5.14 | yes (board design) | yes | The horizon and the scales; The residue field and the residue map… |
| 3.11 | HyperfiniteLengthCategoriesPartIII §§3.12 and 3.14 | yes (board design) | yes | Maps, images and kernels; Subobjects as objects, quotients, leak |
| 3.11 | ExtractionOfGaussianFlags §1.1 | yes (open head) | yes | Powers, disjoint unions and repetition |
| 3.11 | VerticalFluxReduction §2.4 | yes (board design) | yes | Rank distance, the splice formula, pow |
| 4.12 | HyperfiniteLengthCategoriesPartII §§2.6 and 4.13 | yes (board design) | yes | The residue field and the residue map; Telescoping over internal su… |
| 4.12 | VerticalFluxReduction §2.5 | yes (board design) | yes | Operations on sectors; envelopes; subq |
| 4.12 | GraphConnectivityAndFlows §4.5 | yes (the unit this package adds; main has §§4.1–4.4) | yes | clauses (i), (ii′) proved in the unit |
| 4.13 | HyperfiniteLengthCategories §§2.5, 3.7 and 3.8 | yes (board design) | yes | Transfer and the quotation; Hyper arithmetic and internal arrays; T… |
| 4.13 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12 and 5.14 | yes (board design) | yes | Legal residue families; small types; Extrema of legal families; Res… |
| 4.13 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15 and 4.17 | yes (board design) | yes | Maps, images and kernels; Injective and surjective maps; isomorp; H… |
| 4.13 | ExtractionOfGaussianFlags §1.1 | yes (open head) | yes | Powers, disjoint unions and repetition |
| 4.13 | VerticalFluxReduction §§2.3 and 2.4 | yes (board design) | yes | Spellings: maps written as descending ; Rank distance, the splice f… |
| 4.14 | HyperfiniteLengthCategoriesPartII §§4.12 and 4.13 | yes (board design) | yes | Residue sums and averages at a scale; Telescoping over internal sub… |
| 4.14 | GlobalAndLocalRegisters §§4.11 and 5.13 | yes (open head) | yes | Lattice programs and depth completenes; The mill |
| 4.14 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | Pools, paints and product ores |
| 4.14 | VerticalFluxReduction §§2.3 and 2.4 | yes (board design) | yes | Spellings: maps written as descending ; Rank distance, the splice f… |
| 4.15 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes | Transfer and the quotation |
| 4.15 | HyperfiniteLengthCategoriesPartII §4.13 | yes (board design) | yes | Telescoping over internal subsets |
| 4.15 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 and 4.15 | yes (board design) | yes | Maps, images and kernels; Injective and surjective maps; isomorp; H… |
| 4.15 | VerticalFluxReduction §§2.3 and 2.4 | yes (board design) | yes | Spellings: maps written as descending ; Rank distance, the splice f… |
| 4.16 | HyperfiniteLengthCategories §§1.1, 1.2, 1.3, 2.4, 2.5, 3.6, 3.8, 4.9, 4.10, 4.11, 4.12 and 4.13 | yes (board design) | yes | Samples and the plane ultrafilter; Fresh coordinates; Worlds, stage… |
| 4.16 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8 and 5.14 | yes (board design) | yes | The residue field and the residue map; Legal residue families; smal… |
| 4.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (board design) | yes | Objects, elements and subobjects |
| 4.16 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | The mill |
| 4.16 | SimultaneousNearMinimizers §4.17 | yes (open head) | yes | The shelf queue |
| 4.17 | HyperfiniteLengthCategoriesPartII §§2.6 and 5.14 | yes (board design) | yes | The residue field and the residue map; The collection's sequences o… |
| 5.18 | HyperfiniteLengthCategoriesPartII §§2.6, 4.13 and 5.14 | yes (board design) | yes | The residue field and the residue map; Telescoping over internal su… |
| 5.18 | VerticalFluxReduction §2.5 | yes (board design) | yes | Operations on sectors; envelopes; subq |
| 5.19 | HyperfiniteLengthCategories §3.8 | yes (board design) | yes | The horizon and testable index types |
| 5.19 | HyperfiniteLengthCategoriesPartII §§3.8, 4.12, 4.13 and 5.14 | yes (board design) | yes | Extrema of legal families; Residue sums and averages at a scale; Te… |

Clauses read beyond the headings, each as the README uses it: GlobalAndLocalRegisters §2.5 (scale G, 1 ≤ A ≺ J, l ≤ L, d = 1/l), §5.13(i) δ = res d and lip = res L, (ii) depth completeness for N ≼ A, (iii) the enumeration, (v) zones of ores, (vi) the cash clause with `(1 + δ)·ht U`, and its Check on the lower bound at ⊥; InterpolationAtRetainedPlaces §6.21 (Ω small at G for a pool; yield = out(ker(zone batch, lock)); Prediction word for word as 1.3(b)(P)); RestrictionSpacesOfStations §5.17(b) (δ ≥ 0, lip ≥ 0, ht a weight, the Lipschitz bound in the two leakages) and its Check on the trivial gauge (ht = dim, δ = 0, lip = 1); VerticalFluxReduction §1.1(c)–(d) (`eval_i(act(A)x) = Σ_j A(i, j)·eval_j x`, so act runs from columns to rows), §2.4(a)–(c) with its Check that fragments add up to the dimension, §2.5(a) (`tl(a, b) = mass(a ⊔ b) − mass(b) = tl(b, a) + mass(a) − mass(b)`, the triangle inequality), §2.6(a); HyperfiniteLengthCategoriesPartIII §3.9(b)–(d) (⊥ = den, ⊤ = num, `dim U = dim(zone U) − dim den`, hull), §4.17(a)–(b); HyperfiniteLengthCategoriesPartII §5.14(b), (d), (e), (f) (all the scale comparisons of the Conventions, of 4.16(a), 4.17(c) and 5.19(b), recomputed below), §3.8(e)–(f), §4.13(a)–(e); HyperfiniteLengthCategories §1.3 (its Check: rootCount(0) = 3, rootCount(1) = 1), §3.7(c), §3.8(d), §4.13(e); ObstructionToMixingPartIII §6.21(b) (scales G ≥ EjS_2, ports of SamplingFromExpandingNets §1.6); ExtractionOfGaussianFlags §§1.1(a), (c), (d), 2.8, 2.9(a); HyperfiniteLengthCategoriesPartVI §4.14 (`up ⊥ = lo`). Of the twenty-three "not to be confused with" entries of the Conventions table, the twenty that cite a supplier's section each name a section that defines the other object of that name.

**Adversarial pass.** Values computed on each side; "L" and "R" are the two sides of the statement.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(d) price; Check "prices at the bottom" | Y = ⊥; the variant without the first term | price(⊥) = c − c − rate·0 = 0, with c = charge(pull ⊥); variant gives −c | true; the Check separates the variant when c > 0 | none |
| 1.1 Check "order of the exchange" | K = I = {0, 1} | tube^I(x₀, x₁) = (tube x₀, tube x₁) ∈ (V^K)^I; after the exchange the k-th component is (tube(x₀)_k, tube(x₁)_k) ∈ V^I | agrees with `tubePow` of the library | none |
| 1.1 Check "bare objects for the height dim" | ht = dim | ht(num) = ht(den) = 0 ⇒ num = den = ⊥ ⇒ X = 0; a mill has δ = res(1/l) > 0 and lip = res L ≠ 1, so the trivial gauge is not a mill's | true | none |
| 1.2(a); Checks | V bare, ends of total; V = 0 | charge(⊥_total) = tier_12·ht(den V) = 0, charge(⊤) = 0, spill(f, ⊥) = D(⊥, ⊥) = 0, spill(f, ⊤) = D(f⊤, ⊤) = 0; dim 0 = 0 is tiny | ends synchronized; V = 0 excluded | none |
| 1.3(a) Answer; Check | s = (⊥, ⊥) | dim obj(s) = 0; gains 0 ≤ 10·target·0; up_s(⊥) = lo = ⊥ synchronized; the clause 1 ≤ 0 fails | only the dimension clause excludes it | none |
| 1.3(b) (P) and 2.8 | U = yield d in the upper clause; Lipschitz bound in the lower; ht(yield d) = 0 | upper: res a ≤ (1 + δ)·ht + lip·0; lower: ht(yield) ≤ ht W + lip·travel(W, yield) ≤ res a; at ht = 0: 0 ≤ res a ≤ 0 | true | none |
| 2.4(b) clean maps | graph ⊓ fst⁻¹⊥ = ⊥ × ⊥; injective case U = ⊤, V = f(U′); zero map between bare objects | charge(⊤_X) ≤ charge(graph) = 0; charge(U′) + charge(f⊤) ≤ 0 + charge(fU′); charge(0(U)) = 0 | true; equality needs injectivity, as the Check says | none |
| 2.4(d) every weight; Checks | w = 0; w = dim, c = 1; c = 0 | w = 0: all clauses 0 ≤ 0; w = dim: charge_w(U) = dim U + dim den, bare ⇔ X = 0; c = 0 fails at (⊤, ⊥): dim X ≤ 0 | true; c is a hypothesis | none |
| 2.6(a), (c) sheared image | A = B = D = K: (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | L = 2·1 in each; R = 1+0+0+1, 0+0+1+1, 0+1+0+1 = 2; general: both sides 2·dim(U ⊔ W) + 2·dim g(N), W = f(ker(N, g)) | true; without the factor 2, 1 ≠ 2 | none |
| 2.6(b) ink | blank g at U = ⊥ and at W; f_i = 0 | bscore(blank g, U, ρ) = −2·lip·echo − lip·dim U − ρ·ht U, so res tender = −2·lip·echo (lip ≥ 0, ht ≥ 0); f = 0: v ≤ 0 at U = ⊥ and v ≥ 0 | Aware(mist, res ink) follows; res ink = 0 when f = 0 | none |
| 2.7(c) approval; Checks | constant coatings of ⊥ on a bare X | lower: v ≥ expense(W) ≥ 0; upper at U = ⊥: v ≤ 0 + lip·0 + δ·0 | v = 0 | none |
| 3.9(c) orientation of act | I = J = {0, 1}, F = [[0, 1], [0, 0]] | (act F x)_0 = x₁, (act F x)_1 = 0; transposed reading (0, x₀) | agrees with VerticalFluxReduction §1.1(d) | none |
| 3.9 Check, K = ∅ | X^∅ = 0 | f^K∘tube = 0 = tube∘0, and 0 is clean between bare sources (2.4(b)) | true | none |
| 3.10 scores | v = ρ·dim; v = −(dim)² on two lines of a plane; V = ⊥ | splice: dim(U ⊓ f⁻¹V) + dim(fU ⊔ V) = dim U + dim V, equality for every sign of ρ; −1 − 1 ≤ 0 − 4 fails; v(U) ≤ v(U ⊓ ker f) + v(fU) | true; the non-score is one | none |
| 3.11(a)–(b) | keep = 0 on K; swap on K², U an axis; security ≤ Ej_14^n | leak = D(⊥, U) = 0; leak = 1; charge ≤ Ej_14^n·Ej_19/Ej_21, leak ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20) | both EjS_17-tiny by (E1); −leak is a score by dim widen | none |
| 3.11(c) constant page | d_i = j | denom = tier_19·target_j, pr = price_j/target_j | true | none |
| 4.12(a), (c) | f = id, x ≤ y; t and s | pot_t = pot_s − (t − s)·mass; tl(u, y) = mass(u ⊔ y) − mass(y); for x ≤ y: tl = 0, both sides pot_t(x) + pot_s(y) | (c) is the splice at tilt t rewritten | none |
| 4.12(d), (e); Checks | chain x₀ < x₁ < x₂, μ = 0, 1, 2, w = 0, 3/2, 2; ⊤ at t = 1/10 | w − tμ: (0, 3/2, 2), (0, 1/2, 0), (0, −1/2, −2): maximisers x₂, x₁, x₀; (1/10)·2·dim = dim/5 > dim/1000 | peaks decrease in the tilt; ⊤ is no peak at 1/10 | none |
| 4.13(c), (f) graph travel | f = id on K: (U, V) = (K, K), (0, K); swap on K², U an axis; g = 0 on K; f = 0, U = V = 0 | 1 = 1; 2 = 2; 4 = 2·1 + 2; 1 = 2·0 + 1; third identity 1 ≠ 2 without surjectivity | true; surjectivity needed | none |
| 4.13(e) tariff against 4.17(b) | |I|ₕ = EjN_21; ⊥ on k slots of n | charge of the cut = tier_21·(charge U + charge V′) + charge W, the heat of 4.17(b); Σ ±1 = 2k − n ∈ (x − 2, x] for k = ⌊(x + n)/2⌋ | consistent | none |
| 4.14(b) and Checks | two lines, a third line N = ℓ₃; N = 0 | travel: 1 + 1 < 2 + 2; for N = 0 travel = dim, modular | submodular, not modular | none |
| 4.15(b) the system on 𝔽₂^q | all laws for general a, g; q = 2, n = 0; q = 4, n = 1, a = (0,0,1,0), g = (0,0,0,1) | value of braid(g, 0, a) at i = [g_b + σ(g)·i] + [a_b + σ(a)·(i + π(g))]; shift π(a) + π(g); bit k unchanged by braid(g, k+1, ·); (1,1,1,1), mute(0) at i = 0; without the correction i = 1 | every law holds; the correction term is needed | none |
| 4.15(c) doubling | 2x = 0 on V ≠ 0, I a point | every swing is id; the diagonal {(x, (x, 0))} is fixed and no product | id + id injective is needed | none |
| 4.17(a) | U ≤ V; general pair | free = left_τ(U) + right_τ(V); pot_τ(sorted) + pr(V) − pr(U ⊔ V) − free = sf(U ⊓ V) + sf(U ⊔ V) − sf(U) − sf(V) ≥ 0 | true | none |
| 4.17(b) invoice identity | expand with sf = −deficit/denom and the formula for pr | R = [deficit(U) + deficit(V) + testCost(V) + lip·(ρ·travel + σ·dim U + ω·dim V)]/denom = L | identity exact; with exact Numbers the three coefficients vanish | none |
| 4.17(c) and constants | Ejbits_30, Addr, Ω | Ejbits_30 = Qbits_K^31 < 2^(2^idx) = Q_0 ≤ Slack_i (as 1 ≺_(Q_(K−1)) Slack_i) ≼ A; |Addr|ₕ = 2^(Ejbits_21) = EjN_21; |Ω|ₕ = 2^(Ejbits_30) | 4.15(b) applies with q = Ejbits_30, n = Ejbits_21 | none |
| 5.18(c) credit | ⊤ at 0; u = 1/10, 1/5; uniform bound | 3/4; 0.775/100 + 0.2 = 0.20775; 0.675/200 + 0.4 = 0.403375; 0.875/100 + 0.4 = 0.40875, all times dim V | below 0.75·dim V | none |
| 5.18(b), (d) | anchor; gain; floor | tl(y, w) = tl(w, y) + mass y − mass w; gain ≥ (mass x − mass s)/8 + (u − t)(2·dim V − dim s.lo); floor ≤ₐ (u − t)(mass n − mass s) | true; n = s ⊔ x is a peak at the smaller tilt t by 4.12(d) | none |
| 5.19(a), (f) tick | N = M = 1; general N, M ≥ 1; no clip | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10; maximum 1/10 + 1/(20N) ≤ 3/20; j-step numerator in [1/2, 3/2]; unclipped tick(3, 0) = 3/10 | all bounds hold | none |
| 5.19(b), (c) | cardinality; equal drops | (EjN_6 + 1)(EjN_9 + 1) ≤ Ej_9³ ≤ Cloud_2 (1 ≺_(Ej_9) Q_(K+1), 1 ≺_(Q_(K+1)) Cloud_2); N·Δ ≤ 2·dim V | at most tinyHorizon by 4.16(a); Δ is EjS_8-tiny for N = EjN_9 | none |
| 4.16(a) | n ≤ Cloud_2; n = 1 | n^(idx+1) ≤ exp((idx + 1)·Slack_2) ≤ exp(Slack_1) = Cloud_1 ≤ horizonN, as (idx + 1)·Slack_2 ≤ Slack_2² ≤ Slack_1; 1^(idx+1) = 1 | true | none |
| §4.5 (i), (ii) of the addition | chain 0 < 1 < 2, μ = 0, 1, 2, w = 0, 3/2, 2, s = 0, t = 1, a = 2, b = 1 | w_1 = (0, 1/2, 0), w_0 = (0, 3/2, 2); ε = ε′ = 1/2; (t − s)(μ(a ⊔ b) − μ b) = 1 = ε + ε′ | bound attained; proof of (i) from supermodularity of w_t rechecked | none |
| §4.5 (ii′), (iii), (iv) | K = ℚ, J = ℤ, s = 0, t = 1/2; μ constant, w = 0; subsets of {1, 2} with the swap, f = 0 | w_(1/2) = (0, 1, 1), j ∈ {0, 1}, quantity 1/2 ∉ ℤ; every element maximises, 2 ≰ 1; {1} not fixed, {1, 2} fixed | convexity, strict monotonicity and the join are each needed | none |

**Completeness and the roadmap's own organisation.** Every section has its statement with hypotheses, a status, a Locator line and a *Needs:* line; every layer has Examples and Dependencies. The 47 Checks were each evaluated; all are true, and each separates a named wrong variant or pins a convention (none holds for every candidate). The layer order is forced by the needs: 2.4 needs 1.1, 2.6 needs 2.5, 2.7 needs 2.4 and 2.6, 3.9 needs 2.4, 3.10 needs 3.9, 3.11 needs 3.10, 4.12 needs 3.10 and 3.11, 4.13 needs 2.7 and 3.11, 4.14 needs 4.13, 4.15 needs 4.14, 4.17 needs 4.12–4.16, 5.18 needs 4.12, 5.19 needs 4.16–5.18; the README does not say it follows a source and no layer is named after one. No process words, dates, pull-request numbers, machine paths or LaTeX delimiters occur in the README, the Lean file, the manifest or the unit. `metadata.toml` has `core = true`, right for a roadmap in algebra and logic.

Downstream use: the flux theorem 1.3(b) (the filed headline; VerticalFluxReductionPartIII's goal), 11 clauses: input → GlobalAndLocalRegisters §2.5; mill, cold category, ht, δ → GlobalAndLocalRegisters §5.13; pool, paint, yield, Prediction → InterpolationAtRetainedPlaces §6.21; register → GlobalAndLocalRegisters §3.7; regime → 1.1(a); request, price, synchronized, total → 1.1(c)–(d); valid for r → 1.2(a); setup → 1.2(b), with ObstructionToMixingPartII §1.1, ObstructionToMixingPartIII §6.21(b) and SimultaneousArithmeticRealization §§1.1, 1.2 (no text; C03); template → ExtractionOfGaussianFlags §2.9(a); sector, obj, up → HyperfiniteLengthCategoriesPartVI §4.14; Answer → 1.3(a). In Lean: not statable, as the docstring says; no carrier of clauses 1–4 exists at the pins, so no trial statement could be written.

Downstream use: the band theorem 5.19(e) (used by VerticalFluxReductionPartIII through 5.18(a)), 8 clauses: job → 3.9(a); test page → 3.11(c); sector of V, mass, tl → HyperfiniteLengthCategoriesPartVI §4.14 and VerticalFluxReduction §2.5(a); pot_t, left_t → 4.12(a); peak at t on base → 4.12(b) with 3.9(b); tier_6, EjS_8, EjS_10 → HyperfiniteLengthCategoriesPartII §5.14(e) and the Conventions; move base → base → 3.9(c); guarded, page band → 5.18(a). In Lean: not statable, for the same reason.

**Copyright.** The wording of 1.1–1.3 was set beside the library's definitions and docstrings (14 declarations), that of 2.6, 4.15, 5.18 and 5.19 beside five more, and the four manuscript comparisons beside OAI26TSF Definition 10.4, "Estimating height by optimization", Theorem 12.3 and §12.1.1, and OAI26BSD Theorem 3.65. The README states definitions as mathematics where the library has Lean terms and one-line docstrings; the only shared runs are theorem titles, cited as titles, and formulas. Nothing is taken over as it stands.

Source independence: 24 passages compared with 3 sources, none shared beyond quoted theorem titles and formulas; largest share OAI26lib, 19 of 35 locators; contents compared with OAI26lib (a folder of files with an import graph, no table of contents) and with the contents of OAI26TSF (§§10.1.2, 10.1.3, 12.1.1, 12.2, 12.3, 18 are compared in 2.8, 4.17, 5.19, 1.3, not in the manuscript's order): independent.

Research link: the sections state, as the OpenAI Math Release formal library (OpenAI, 2026) has them, the flux theorem and band theorem used in the two unrefereed preprints of that release on finiteness of Tate–Shafarevich groups and on Birch–Swinnerton-Dyer over ℚ (OpenAI, 2026); README Summary and OAI26TSF Theorem 12.3 and §12.1.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the four headlines being declarations of github.com/openai/math (Flux/Target, Predict, Quiver, Mesh at commit 25d68c0, read), with no refereed source. The field is mathematics (lattices of subobjects, nonstandard methods).

Filed text: 19 sections compared; departures: none. Each of §§1–19 of the filed text (board issue 42192) is carried in the section of the same minor number with its clauses, constants, quantifier order and status (T1, T2 for §5 and §16(b), "stated here" for §3(b), "proved in the collection's Lean development" for §8 and §19(e)); the vocabulary is renamed with the library's word given once (guards → keepers, seats → berths, menus → test pages, and so on), which is rewording. The filed addition "at GraphConnectivityAndFlows §4.1" is the unit §4.5 at the end of that layer, clauses (i)–(iv) as filed; the citations are the filed ones in the suppliers' current numbering. Beyond the filed text, all true as checked above: 2.4(d), 2.6(c), 4.13(f), 5.19(f), clauses (ii′) and (v) and the bound `(t − s)(μ(a ⊔ b) − μ b) ≤ ε + ε′` of the unit, and the Checks.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1 and 1.2: no accepted text exists to open (C03). I read that roadmap's filed text (board issue 41546), whose §§1 and 2 have these subjects, and ObstructionToMixingPartII §§0.23–0.24, which state the objects.
- HyperfiniteLengthCategories and its Parts II, III, V and VI, and VerticalFluxReduction, were read in their accepted board designs, the only texts of theirs available here; their packages may still move a clause letter.
- The collection's Lean library was read as text and not built; "proved in the collection's Lean development" rests on the declarations named standing in the files with proof terms.
- The T2 routes of 2.5 and 4.16(b) name the steps of the library's proofs; I checked the statements and the cited supplier clauses, not the proofs.
- Automatic checks set aside as false positives: the nine citations reported as found nowhere (the seven suppliers that are board texts, VerticalFluxReductionPartIII §18, which is a consumer named in prose, and GraphConnectivityAndFlows §4.5, which is the unit this package adds); the first of them that is a real gap in what can be read is C03.

## Source issues

- none

## For the human reviewers

- Supplier without a text: 1.2(b) cites SimultaneousArithmeticRealization §§1.1 and 1.2, as filed; that roadmap has no accepted design, is not in the merge order, and the dependency check does not see the edge (README line 106).
- Licence: the README restates the definitions of the Apache-2.0 library openai/math clause by clause, with attribution (for example the 24 fields of `Valid` in 1.2(a), in the library's order); sources.toml records the class as author-page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "839798b6d7f166ef9ac59936e838e7000acfefee", "job": "REV-PKG-VerticalFluxReductionPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
