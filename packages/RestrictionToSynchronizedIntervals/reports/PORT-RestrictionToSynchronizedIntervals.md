# PORT-RestrictionToSynchronizedIntervals

- Branch: `roadmap/restriction-to-synchronized-intervals`, head `25ea784` ("RestrictionToSynchronizedIntervals: roadmap (README, Suggested.lean, metadata)"). Its parent is the worker's supplier-additions commit `aef26f4`, which carries CATZeroSpaces §3.5 and GraphConnectivityAndFlows §4.5 under the ids this roadmap cites.
- Files: `TauCetiRoadmap/RestrictionToSynchronizedIntervals/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed in the port commit.
- Build: `lake build TauCetiRoadmap.RestrictionToSynchronizedIntervals.Suggested` ends with `Build completed successfully (1484 jobs).` There are 8 warnings, all `declaration uses 'sorry'`, one per theorem (lines 226, 233, 239, 245, 252, 259, 266, 272). There are no other messages.
- Gate: `gate RestrictionToSynchronizedIntervals: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three arithmetic results that a machine-written source collection reaches from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The first two apply the family's arrangement theorem and its closing statement, which RestrictionToSynchronizedIntervalsPartII and RestrictionToSynchronizedIntervalsPartVIII plan. The third assembles a variant from the family's lemmas.

This is the first of the family's eight parts. It states the vocabulary the later parts are written in, and one hypothesis of the arrangement theorem, the rendering contract.

The roadmap starts with minimisation geometry over a linearly ordered field K with square roots. A pair-law cone over K is the structure of HyperfiniteLengthCategoriesPartVI; the points of an object of an arena form one. In a pair-law cone:
- a tariff is a relation between points and prices that is invariant under shifts, convex along segments and submodular;
- a best point, for finitely many inputs and weights summing to 1, minimises price plus half the weighted sum of squared distances to the inputs.

Best points are unique, and the trace of a best point is the weighted mean of the traces of the inputs. They contract distances by the weighted mean distance of the inputs, and they are monotone in the inputs. A choice of best points is therefore a stable update.

Read in an arena, this gives:
- the proximal point of a loss under box stock, a stable update that is legal in all its arguments;
- box stock for the views of every length category with full stock below its scale.

The roadmap then defines the rest of the family's vocabulary: clubs, guarded spaces and isomorphisms of arena objects; repairs, mass floors and minted flags on a grain; rolls on hyperfinite products; pocket scales, solvent chassis, anchorages and stations; tunes, portals with their products, sub- and quotient portals; and scopes, kit parts, renders, asks and outcomes. Two further items close it:
- the rendering contract: every ask at a pocket scale has an outcome whose factory, when its plates have the price page, is anchored. It is stated completely, as a hypothesis proved outside the roadmap;
- albums.

It adds one general section to each of two roadmaps on main:
- CATZeroSpaces §3.5, penalised barycentres with values in an ordered field;
- GraphConnectivityAndFlows §4.5, monotone minimisers of a parametrised submodular function.

`Suggested.lean` states the eight ordered-field headlines of Layer 0 against Mathlib, restating the pair-law cone only to make them statable. Its docstring names the proximal point, box stock of views and the rendering contract as not statable at the pins. The carriers of the HyperfiniteLengthCategories family and of the station roadmaps are in neither library.

## Dependencies that are still pull requests or not yet roadmaps

- **Open roadmap pull requests cited as suppliers.** Each cited id resolves at the head the section check reads:
  - **ExtractionOfGaussianFlags** (§§2.6, 2.9 and 3.10);
  - **RestrictionSpacesOfStations** (§§1.7, 2.8 and 2.9);
  - **RestrictionSpacesOfStationsPartII** (§§1.1, 1.4, 2.7, 3.13, 3.16 and 5.19);
  - **RestrictionSpacesOfStationsPartIII** (§§2.7, 2.9, 2.10 and 2.11);
  - **GlobalAndLocalRegisters** (§4.12).
  All five are earlier in the merge order.
- **Suppliers with no folder on main and no open pull request.** These are **HyperfiniteLengthCategories**, **HyperfiniteLengthCategoriesPartII**, **HyperfiniteLengthCategoriesPartIII**, **HyperfiniteLengthCategoriesPartIV**, **HyperfiniteLengthCategoriesPartV** and **HyperfiniteLengthCategoriesPartVI**. Each is an accepted design on the board, earlier in the merge order than this roadmap (lines 528–534 against 640). I checked every cited id against the design READMEs on the board, and every one exists. As in the package, these ids stand in the layers' `### Dependencies` paragraphs, and each *Needs:* line names the roadmap and points there.
- **Named only, never as suppliers.**
  - Open pull requests: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the end goal); InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV and RestrictionSpacesOfStationsPartVI (homonyms in the Conventions).
  - Board designs or filed texts: VerticalFluxReductionPartII §4.12 (a comparison in 2.5, as filed), the later parts of this family, and InternalWeakCurves and InternalWeakCurvesPartII (Downstream consumers).
  - On main: TateShafarevichFiniteness.
- **No open revision needed.** No id this README cites is defined only by an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the Lean form, and it is unchanged byte for byte:
- one module docstring, naming the three headlines that are not statable and the missing carriers;
- the restated structures `JointLaw` and `PairLawCone`, with six derived operations;
- `IsWeights`, `PairLawCone.fid`, `PairLawCone.IsTariff`, `PairLawCone.IsBest` and `PairLawCone.IsStableUpdate`, all with real bodies;
- eight `sorry` theorems;
- no `set_option`, no sorry'd data, no example.

The one-step corollary `norm_le` had already been moved to the README in red-team round 1.

`#min_imports`, appended temporarily and built with the permitted `lake build` command, printed "Imports are minimal" for the three `Mathlib.*` imports. I then removed it.

`#check @` for all 21 declarations, run the same way: every binder of each theorem is in its own signature, and no section variable is lost. Each elaborated type matches its README statement in 0.21(c) and 0.22(a), with the same hypotheses: `IsTariff`, `IsWeights`, and best points or a stable update. No change followed.

## Supplier replacements and duplication removals

None in the port. Nothing in the package restates a pinned declaration or another roadmap's target:
- **Library matches.** The worker's library near-matches (Loogle/LeanSearch) give only unrelated hits. The one same-name lead, `shift`, is Mathlib's `CategoryTheory.HasShift.shift`.
- **Proximal maps elsewhere.** The real Hilbert-space proximal maps of ConvexAnalysisAndDuality, DescentSplittingAndPathFollowingMethods, VariationalAnalysisAndMetricRegularity and FirstOrderOptimization §3.2 are on main. None works over an ordered field or a pair-law cone. The README already compares with FirstOrderOptimization §3.2, CATZeroSpaces §§3.2 and 3.4, and the Tau Ceti Moreau–Yosida resolvent.
- **Searched with no owner found.** The roadmaps search over main and the 545 open pull requests found nothing for: pair-law cone, `PairLawCone`, box stock, mass floor, guarded space, stable update, pocket scale, anchorage, kit parts, rendering contract.
- **Homonyms only.** "render" in RestrictionSpacesOfStationsPartVI §2.11(b) and GlobalAndLocalRegisters §1.2 is another object. The Conventions now say so (below). "portal" and "best point" hits on main are unrelated objects.
- **Restated structure.** The pair-law cone belongs to HyperfiniteLengthCategoriesPartVI (§0.17). The package restates it in `Suggested.lean` only because no roadmap module may be imported. It keeps that owner, as the Scope says. HyperfiniteLengthCategoriesPartVI has no `Suggested.lean` declaring it, so there is no name clash.
- **Ownership.** This roadmap owns Layers 0–6, as its Scope says.

## Changes made in the port

Each is a small correction or a non-blocking review remark; only `README.md` changed.

1. **Review remark REV-PKG C02, applied.** 2.6(a): "for petit v and a over any internal type of the probes' level, a minted family" now reads "for petit v and petit a with a_i ≥ 0 …".
   - Without the sign, the clause is false: in an object of weight m > 0 no point has box −1, since c(1) ≤ X ≤ c(−1) is impossible. A token mint of a family with an empty member does not exist, because its token type is nonempty with maps onto each member.
   - The library's `minted_box_petit` carries `∀ i, 0 ≤ a i`.
2. **Review remark REV-PKG N02, applied.** The Summary's "keeps traces" now reads "gives the weighted mean of the input traces as its trace" (2.5(c)).
3. **Homonym.** The Conventions, "Words with two meanings", now say that a render (5.15) is neither the map render(Φ, X, Y, K, L, P, Q, r) of RestrictionSpacesOfStationsPartVI §2.11(b) nor the query render(code) of GlobalAndLocalRegisters §1.2. I read both at their open heads.
4. **Filed scope carried.** In Downstream consumers, the RestrictionToSynchronizedIntervalsPartVIII entry now also says that it plans the soundness of the rolling, the third of the three statements that head the family. The filed Scope paragraph names it ("soundness of the rolling (Part VIII §19)"), and so does the filed text of RestrictionToSynchronizedIntervalsPartVIII. Part VIII has no design on the board yet, so it is named by roadmap and not by section.

**The other remarks of the package review:**
- **C01:** applied at the package stage. The route of CATZeroSpaces §3.5 derives Reshetnyak's inequality itself (FIX-RT~1, F01).
- **C03:** `hw` kept as documentation, with a sentence in route 0.22(a) on which laws use Σ w_i = 1 (FIX-RT~2).
- **C04:** no change. This roadmap is earlier than VerticalFluxReductionPartII, so it keeps GraphConnectivityAndFlows §4.5.
- **N01:** not applied. The HyperfiniteLengthCategories family still has no folder on main or in a pull request, so its ids stay in the Dependencies paragraphs.

**Unchanged.** The README was already in the required order: Summary, How to read the build, Conventions, Layers 0–6, Downstream consumers, Scope and ownership, Exact supplier contracts, References. It needed no reordering. `metadata.toml` (`topic = "math.NT"`, `core = true`) agrees with the siblings RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and GlobalAndLocalRegisters. What the roadmap builds is in core areas (order theory, metric geometry, nonstandard analysis) toward number theory.

## Unresolved

- **The HyperfiniteLengthCategories family is not yet a roadmap.** Its sections resolve only against the accepted designs on the board. If its packages renumber, the Dependencies paragraphs here follow them.
- **The rendering contract (6.17) is not proved here,** by the filed text's own terms. Its filed status is "proved outside this roadmap", and I opened its locator (Doubts, below).
- **Two adders of GraphConnectivityAndFlows §4.5.** The overlap report lists this package and the package VerticalFluxReductionPartII as both adding §4.5. The second to merge renumbers its addition and its citations. This roadmap is the earlier one in the merge order.

## Dependency check

    depcheck: 164 roadmaps, 935 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line for this roadmap.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)
    sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The gate's own `depcheck=0` and `section-check=0` on the final head agree. The only README change after these runs was the Downstream-consumers sentence, which is no *Needs:* line.

## Citations and library names checked in this port

- **Open-PR suppliers.** I listed the section headings of all five at the heads the section check reads, which are also the heads the last repair read. Every cited id exists:
  - RestrictionSpacesOfStations: §1.7 "Roofs and the parameters of a station", §2.8 "Rolls", §2.9 "Depth and free bars".
  - RestrictionSpacesOfStationsPartII: §§1.1, 1.4, 2.7, 3.13, 3.16, and §5.19, where (b) defines onDouble(p, U) as the hull of red₂(p, zone of U) in V₂(x, p).
  - RestrictionSpacesOfStationsPartIII: §§2.7, 2.9, 2.10, 2.11.
  - ExtractionOfGaussianFlags: §§2.6, 2.9, 3.10.
  - GlobalAndLocalRegisters: §4.12 "Compilers".
- **Homonym citations.**
  - InterpolationAtRetainedPlacesPartIV §5.23(b) defines club(p).
  - InterpolationAtRetainedPlacesPartIII §4.17(a) defines album(b)(a) for a label b.
  - ExtractionOfGaussianFlagsPartII §5.19 defines tariff(x) = fineRate·(5x − x²).
- **Roadmaps on main.**
  - CATZeroSpaces: §3.2, §3.4, and §3.5, the addition on the base commit.
  - GraphConnectivityAndFlows: §4.1, and §4.5, the addition.
  - FirstOrderOptimization §3.2 "The proximal map".
  - TateShafarevichFiniteness: its Summary, finiteness of Ш through a period-bound predicate.
- **End-goal roadmaps at their heads.** ZerosOfEllipticLFunctions (critical line Re s = 1 for Λ(E, s)) and RankAndOrderOfVanishing (rank equals order of vanishing at s = 1).
- **Pinned Mathlib (`9a422c5`).**
  - `Convexity.StdSimplex` (Mathlib/Geometry/Convex/ConvexSpace/Defs.lean:60).
  - `le_of_forall_pos_le_add`, the `to_additive` form of `le_of_forall_one_lt_le_mul` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean:77).
  - `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Mathlib/Analysis/Normed/Affine/MazurUlam.lean:107).
- **Pinned Tau Ceti (`f98bd9c`).**
  - `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean:56), `.isMinOn_sup_inf` (:117) and `.isSublattice_minimizers` (:133).
  - `TauCeti.moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean:133).
  - `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Convex.lean:187) and `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (:242).
- **The worker's citation leads,** all checked:
  - The six "no roadmap HyperfiniteLengthCategories…" leads are the accepted designs above.
  - "GraphConnectivityAndFlows has no 4.5" is the addition on the base commit.
  - "VerticalFluxReductionPartII §4.12" is that design's "4.12 Tilted potentials on sectors and their peaks". That design names this roadmap in its consumers.
  - The eight "Lean names found nowhere" are this roadmap's own declarations in `Suggested.lean`.

## Ownership against open work

Checked by object against main and the open pull requests, with the roadmaps search tool and by reading the sibling checkouts listed in `scratch/open-pull-requests.md`. The objects:
- RestrictionSpacesOfStations, Parts II–VI;
- ExtractionOfGaussianFlags and its Parts II, III, IV and VI;
- GlobalAndLocalRegisters and its Part III;
- InterpolationAtRetainedPlaces, Parts III and IV.

No second owner of any object of Layers 0–6 was found (above).

## Adversarial pass

These are the statements the port touched or relies on most. Each row computes values; earlier rounds' tables cover the rest of the README.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6(a), petit clause, box a_i | object of weight m = 1, a_i = −1; a_i = 0 | box −1 needs c(1) ≤ X ≤ c(−1), impossible as tr c(1) = 1 > −1 = tr c(−1); box 0 holds only for 0, a nonempty family | false without the sign, true with it | sign added (REV-PKG C02) |
| Summary, proximal point: trace of the output | one-point model, zero loss, two(1/2), inputs (0, 2, x₃) | prox = seg(0, 2, 1/2) = 1; weighted mean of the traces (1/2)·0 + (1/2)·2 + 0·x₃ = 1 | "weighted mean of the input traces" holds; "keeps traces" was vague | reworded (REV-PKG N02) |
| 0.21(c) (gap), (trace) | model on {1, 2}, weights (1/2, 1/2), L = abs(x₁ − x₂)/4, w = δ₁, X₁ = (1, −1) | best Y = (1/2, −1/2), price 1/4, L + fid = 3/8; gap at Z = 0: 1/4 + 1/8 + 1/8 = 1/2 = 0 + 1/2; tr Y = 0 = tr X₁ | equality, true | none |
| 0.21(c) (order), (contraction) | same model, X′₁ = (1, 0) | best Y′ = (1/2, 1/2) at s = 1/2, u = 0; Y ≤ Y′; d(Y, Y′)² = 1/2 ≤ 1/2 = d(X₁, X′₁)² | true, with equality | none |
| 0.21(c) trace needs Σ w = 1 | one-point model, weights (1, 1), inputs (0, 2) | minimiser 1; Σ w_i tr X_i = 2 ≠ 1 | `IsWeights` needed in `IsBest.tr_eq` | none |
| 0.22(a) shift law | one-point model, w = (1/2, 1/2), averaging update, a = (0, 2) | U(X + a) = mean + 1 = shift(U X, E_w a); the variant max_i a_i gives + 2 | determined | none |
| 0.22(b) two points | one-point model, τ = 1/2, X = (0, 2) | seg = 1, fid = (1/2)(1/2)·4/2 = 1/2 = ((1/2)·1 + (1/2)·1)/2 | true | none |
| 0.19(b) monotonicity needed | model on {1, 2, 3}, unit weights, reflection in n = (1, 1, −2) | R(0, 0, 1) = (0, 0, 1) + (2/3)(1, 1, −2) = (2/3, 2/3, −1/3), not ≥ R(0) = 0 | isometry fixing constants, not an embedding | none |
| 0.23(c) exchange inequality | sorting at (Y, Z, X_i, X′_i) with X_i ≤ X′_i | X_i ⊓ X′_i = X_i, X_i ⊔ X′_i = X′_i, so fid(X, Y ⊓ Z) + fid(X′, Y ⊔ Z) ≤ fid(X, Y) + fid(X′, Z); with submodular L this is GraphConnectivityAndFlows §4.5's hypothesis for θ = X ≤ θ′ = X′ | true | none |
| 4.12 pocket-scale Check | v(G) = √(log H); log H = exp v(G) | v(G)³ = (log H)^(3/2) > log H, so not pocket; exp v(G) exceeds every standard power | true | none |
| 4.11 Check, unequal lengths | ℤ/p ⊕ ℤ/p², ρ_t = p^t | dims of p^t-images 3, 1, 0 at t = 0, 1, 2; increments 2, 1; for natural B with Bm = 3, (B − 1)m ∈ {2, 0} ≠ 1 | not a free bar of natural length | none |
| `Suggested.lean` binders | `#check @` of all 21 declarations | each theorem shows `C.IsTariff rate`/`C.IsStableUpdate w U`, `IsWeights w` and its best-point hypotheses explicitly; no instance or hypothesis missing | agrees with README | none |

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope (eight parts, three headlines, the contract as a hypothesis) | Summary; Downstream consumers; 6.17 | reworded. The three family headlines are named: the arrangement and the closing statement in the Summary and Downstream consumers; the soundness of the rolling (Part VIII §19) in Downstream consumers, added in the port. The filed pointers to Part II §14(b) and Part VIII §§19–21 are carried by the names of those roadmaps, which have no sections yet |
| Statuses (T1, T2, definitions, proved in the collection's Lean) | Conventions, "Statuses and the collection's proofs"; each section's *Status* | same |
| Owned elsewhere; notation | Conventions; Scope and ownership; Exact supplier contracts | reworded: HLC-I…VI, EGF, RSS-I…III and GLR-I are cited by roadmap name and section id, under the id map in the Conventions |
| §1 Clubs and guarded spaces | 1.1 | same |
| §2 Embeddings and isomorphisms of arena objects | 1.2; general form 0.19 | same; 0.19 is the ordered-field form it follows from |
| §3 Three-point weights | 2.3 | reworded: Pin = {1, 2, 3} for {a, b, c}, as the Conventions declare |
| §4 Losses | 2.4; general form 0.20 | same |
| §5 Tariffs, best points, stable updates | 2.5; general forms 0.21, 0.22, 0.23 | same; statuses as filed |
| §5, addition A1 | CATZeroSpaces §3.5 (on the base commit); cited in 0.23(b) and the supplier contracts | statements (i) and (ii) same, called its first and second statements; the route of (ii) carried as corrected: RT-RestrictionToSynchronizedIntervals~1a/F01. The filed route cited a CATZeroSpaces Layer 1 section no text has; it is replaced by the derivation from the unit's hypotheses. Placed as §3.5 at the end of CATZeroSpaces Layer 3, where the filed text says "§3.4" |
| §5, addition A2 | GraphConnectivityAndFlows §4.5 (on the base commit); cited in 0.23(c) | same |
| §6 Box stock and proximal points | 2.6 | (a) corrected: REV-PKG-RestrictionToSynchronizedIntervals/C02. Filed: "for petit v, a over any internal type of the probes' level, a minted family"; now: "for petit v and petit a with a_i ≥ 0 over any internal type of the probes' level, a minted family". The rest is the same |
| §7 Compact length categories; repairs | 3.7 | reworded: "compact" is read as "has full stock", the library's word, as declared |
| §8 Extracting cut bounds | 3.8 | reworded: the mass floor is δ (filed d) |
| §9 Minting tuples and flags | 3.9 | same; (b) T2 as filed |
| §10 Box stock of views | 3.10 | reworded: ε for the filed d |
| §11 Rolls and free bars on products | 4.11 | same |
| §12 Pocket scales, solvent chassis, anchorages, stations | 4.12 | same |
| §13 Tunes and portals | 5.13 | reworded: σ, α, β for the filed t, a, b |
| §14 Products, subobjects, quotients of portals | 5.14 | reworded (same letters) |
| §15 Scopes, kit parts, renders | 5.15 | reworded: resX for res(s, s′); proj(x, p) for slice(x, p), the library's name, stated |
| §16 Asks and outcomes | 5.16 | reworded: lw(z) for the lane wire w; den is named den(z), the den of the sheets of z |
| §17 The rendering contract | 6.17 | same; status as filed: a hypothesis proved outside the roadmap, its term luxury |
| §18 Albums | 6.18 | same |
| Why it matters (end goal) | Summary, first two sentences; this report's pull-request paragraph | reworded, in the README's own words |

## Beyond the filed text

- **Layer 0 (0.19–0.23).** The general forms over a linearly ordered field, which the filed arena statements follow from. This was added at the design and package stages and is kept.
- **Port additions.**
  - The render homonyms of RestrictionSpacesOfStationsPartVI §2.11(b) and GlobalAndLocalRegisters §1.2, in the Conventions.
  - The Part VIII sentence in Downstream consumers. This one is carried from the filed Scope paragraph, so it is not strictly beyond the filed text.

## Doubts about the filed text

- **§17, the term of the rendering contract.** I opened lean/OAI/NumberTheory/EllipticRank/Desk/Premium.lean at commit 25d68c0. It declares `theorem luxury : Luxury` with a three-line tactic proof that obtains its outcome from `Low.solve` (imported from EllipticRank/Low/Final) and contains no `sorry`, `axiom` or `admit`. I did not open `Low.solve` or its dependencies, and nothing was built, so whether the term is closed all the way down rests on the earlier rounds' reading. The status stays as filed.
- **§6(a), the petit clause.** It lacks the sign condition a_i ≥ 0 that its testable clause has. Without it the clause is false (Adversarial pass). It is carried as corrected after the package review's remark C02.
- **Otherwise none.** The renamings are declared in the Conventions and change no statement.

## Suspicious passages

None. No text read in this job asked for any action outside the brief.


Pull request: #9486 (roadmap/restriction-to-synchronized-intervals at 25ea784)
