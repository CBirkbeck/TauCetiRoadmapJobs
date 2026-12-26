# PORT-InterpolationAtRetainedPlacesPartIII

- **Branch:** `roadmap/interpolation-at-retained-places-part-iii`, created from main at `f248789`.
- **Head commit:** `7305053f5` "InterpolationAtRetainedPlacesPartIII: roadmap (README, Suggested.lean, metadata)". It adds the three files of `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/` and nothing outside that folder (1057 insertions).
- **Build:** `lake build TauCetiRoadmap.InterpolationAtRetainedPlacesPartIII.Suggested` ends `✔ [4319/4320] Built TauCetiRoadmap.InterpolationAtRetainedPlacesPartIII.Suggested (2.9s)` / `Build completed successfully (4320 jobs).` There are **0 warnings**. There is not even a `sorry` warning, because the file declares nothing.
- **Gate** (on the committed tree, `--base origin/main --supplier-gaps add`):

      gate InterpolationAtRetainedPlacesPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Draft pull request body

This roadmap serves three results that the OpenAI collection derives formally from named inputs:
- for an elliptic curve over ℚ, every zero of the completed L-function lies on the central line (ZerosOfEllipticLFunctions);
- for an elliptic curve over ℚ, the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

Those proofs apply the construction of interpolation data at all retained places. That construction is the *performance*, which InterpolationAtRetainedPlacesPartV proves with the tools of InterpolationAtRetainedPlacesPartIV, and it ends in the target *Delivered*. This third of five parts states Delivered and reduces it to six named hypotheses (the premiere theorem). On the way it builds:
- the integer table of a matrix in kit coordinates, and the racks, gauge and chassis of a view;
- rank criteria in a length category at a scale: rank queries, the graph criterion, and links, repetition and pull-backs of actions;
- the action of signed cell tables and scalars on the hall of a performance, with its laws and a kernel bound;
- showpieces, souvenirs and Premiere;
- the strict entropy bound η²/(1 + η²)·H_x(f)/[K : ℚ] ≤ #J·100·e^(−w), for signals tagged by a separated family of entries with room w. It is proved through offers on tubes and moves, and it passes to quiet songs, released albums and sharp masks;
- panels and cables, and the three contracts of a run (Span, Guard and Launch), which Parts IV and V discharge.

`Suggested.lean` states nothing. None of the three headline theorems can be stated against the pinned Mathlib and Tau Ceti, and the module docstring names the carriers each one lacks.

## Dependencies that are still pull requests

**Open content pull requests** cited on the *Needs:* lines, all with the section sign:
- RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartVI;
- GlobalAndLocalRegisters;
- SimultaneousFeasibilityOfPrices;
- PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV;
- ActivationOfProjectedProductsPartII;
- ObstructionToMixingPartII and ObstructionToMixingPartIII.

**Board-only suppliers** cited on the *Needs:* lines, with neither a content pull request nor a folder on main. They are cited in the bare form `Name id` (see Unresolved):
- HyperfiniteLengthCategories and its Parts II, III and V;
- InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartII;
- SimultaneousArithmeticRealization. It has no accepted design and no line in the merge order.

**Named in prose only**, never on a *Needs:* line:
- SimultaneousArithmeticRealizationPartV and SimultaneousNearMinimizers. They are open pull requests and the places where two of the premiere's hypotheses are proved.
- GlobalAndLocalRegistersPartV, InterpolationAtRetainedPlacesPartIV and InterpolationAtRetainedPlacesPartV. They are board texts; the last two are consumers.
- The end-goal roadmaps. ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open pull requests; TateShafarevichFiniteness is on main.
- RestrictionToSynchronizedIntervals and its parts. They are board filed texts, named as consumers and in the homonym list.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfied the Lean form:
- one module docstring, "Interpolation at retained places, part III: target signatures";
- the three headline theorems are named as not statable, each with the carriers it lacks;
- no declarations, no `set_option`, and one Mathlib import (`Mathlib.NumberTheory.NumberField.Basic`, which exists at the pin);
- an empty namespace `TauCetiRoadmap.InterpolationAtRetainedPlacesPartIII`.

It is kept byte for byte. Is any headline statable at the pins? A grep of the pinned Tau Ceti (`f98bd9c3c20`) and Mathlib (`9a422c5b43`) for the carriers (length categories at a scale, playhouses, showpieces, tagged packets, pressure laws) finds only two files:
- `TauCeti/CategoryTheory/Abelian/HaradaSai.lean` line 23: Krull–Schmidt length categories, another notion;
- `TauCeti/RingTheory/TraceFunctional/CommutingSquare.lean` line 26: "hyperfinite" factors, another subject.

So nothing is statable. There is no declaration, so the `#check @name` binder comparison has nothing to elaborate, and nothing changed for it.

## Supplier replacements and duplication removals

**None.**

**Duplication sweep**, after the edits, with `roadmaps grep -i --readme-only` over main and 539 open heads:
- No match for "showpiece", "strict entropy", "rank quer", "premiere", "cartzone|pairzone", "released album", "the hall and the booth", "dim R ≤ dim X", "Virtuosity" or "souvenir".
- "offer of rate" occurs only in PressureLawsAndTaggedPacketsPartIV, inside the route of its §3.6. The head is unchanged (9924448). 4.28 already says it belongs there; it is not stated there as a clause.
- "graph criterion" occurs only in GeometricTopology (group colourings) and TrainTracks (irreducible outer automorphisms). Both are other subjects.
- "integer table" occurs only in large unrelated pull requests. One example is "Vandiver and the conditional integer table" in the K-theory pull request.

**Pinned libraries:** none of the objects is in Mathlib or Tau Ceti (above). The 13 Mathlib names the README cites all exist at the pin:
- `LinearMap.toMatrix'`, ToLin.lean:377;
- `Algebra.leftMulMatrix`, ToLin.lean:1033;
- `Algebra.leftMulMatrix_mulVec_repr`, ToLin.lean:1056;
- `AlgHom.mapMatrix`, Data/Matrix/Basic.lean:698;
- `Matrix.compAlgEquiv`, Data/Matrix/Composition.lean:182;
- `convexHull_min`, Analysis/Convex/Hull.lean:66;
- `ge_of_tendsto`, the `to_dual` of `le_of_tendsto` in Topology/Order/OrderClosed.lean:132;
- `Real.tendsto_exp_atTop`, SpecialFunctions/Exp.lean:212;
- `Chebyshev.isEquivalent_theta_id`, NumberTheory/LSeries/WeakPNT.lean:104;
- `Asymptotics.IsEquivalent.comp_tendsto`, AsymptoticEquivalent.lean:473;
- `NumberField.Embeddings.card`, NumberField/InfinitePlace/Embeddings.lean:61, which needs `IsAlgClosed`, as the contract says;
- `ZMod.valMinAbs` and `ZMod.coe_valMinAbs`, Data/ZMod/ValMinAbs.lean:27 and 39.

**Ownership against open work.** The open pull requests were searched through the brief's tools, and the board-only suppliers through their texts on the board. No other text owns the objects of 1.1–5.26. Two general statements are owned here only because their owners are not on main, and each section says in a sentence where it belongs:
- 2.29, the graph criterion, belongs with HyperfiniteLengthCategoriesPartIII §3.11. That roadmap is a board design.
- 4.28, offers on tubes and moves, belongs with PressureLawsAndTaggedPacketsPartIV §3.6. That roadmap is an open pull request.

`additions.json` records both as sections of this roadmap, with no unit file, and the gate reports `gaps=0`.

## Changes made in the port

1. **REV-PKG C01 / RT~1a N01: section signs restored where the supplier now has a content pull request.**
   - ObstructionToMixingPartII was board-only at the package stage. It is now an open roadmap pull request (#9331, head b948f22), and its §1.1 "Actions of a stock on an object" states the action laws used in 2.4(b) and 2.10(a).
   - `ObstructionToMixingPartII 1.1` became `ObstructionToMixingPartII §1.1` in four places: the *Needs:* lines of 2.4 and 2.10 and both Dependencies sentences of Layer 2.
   - In Conventions ("The family's suppliers") the name left the list of bare-cited roadmaps. The sentence now reads "ObstructionToMixingPartII and ObstructionToMixingPartIII are cited with the section sign everywhere."
   - The section check now lists ObstructionToMixingPartII among the heads it read, with 0 findings.
   - The other seven bare-cited suppliers are still board-only, so they stay bare (Unresolved).
2. **REV-PKG C03.** "never as inputs of a route" became "never as inputs of a T1 route". In the same Conventions bullet, I made explicit that "the library" in this README always means OAI26lib, never Mathlib or Tau Ceti. Two sentences used "library" for the pinned libraries, and they now name them:
   - "Already in the library:" in Scope and ownership became "Already in Mathlib:";
   - "Neither pinned library has these carriers" became "Neither Mathlib nor Tau Ceti at the pins has these carriers".
3. **REV-PKG N01, the letter clashes.**
   - **2.4(c).** The injection is now i : W → X, for an action α on X whose range is stable, and the pull-back is an action on W. The definition of a stable subobject now names the action it is stable for: "for an action α of a stock on X, a subobject U ≤ X is stable if every α(k) maps U into U".
   - **4.28.** The band is β = (a, b), and the bands of entries are β_i = (a_i, b_i), in the definitions, the statements, both routes and the floor Check: rewards and offers "on β", ℓ_β, Tag_y(β, ·), ℓ(β_i). In (c), elements of α are written u ("for all τ ∈ Arch K, u ∈ α and j ∈ J"), so that a is only the left end of β.
4. **Editorial clarity of three primed clauses.** In 3.12(a′)–(c′), 4.17(c′) and 5.24′, the absolute construction "without assuming PrismAPI, X being taken at …" read as if X were also not assumed. Each now reads "without assuming …, with X taken at …". In 3.12 the clause now says "Virtuosity is defined, and the statement of (a) and the theorem of (c) hold, without assuming WAPI, with …". No statement changed.
5. **Already applied before the port**, checked here:
   - C02, the page range pp. 180–182 in all four places;
   - C04, the Checks-only needs on 1.2, 2.3, 2.7, 2.10, 2.29, 3.11, 4.17 and 5.21.

The README was already in the required order: Summary, How to read the build, Conventions, Layers 1–5, the comparison "What the manuscripts state", Downstream consumers, Scope and ownership, Exact supplier contracts and References. No reordering was needed. `metadata.toml` is `topic = "math.NT"` and `core = true`, as on main's TateShafarevichFiniteness. The roadmap is number theory over number fields, a core area.

## Unresolved

- **Seven suppliers are cited in the bare form** `Name id` on the *Needs:* lines and in the Dependencies paragraphs: HyperfiniteLengthCategories and its Parts II, III and V, InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartII, and SimultaneousArithmeticRealization.
  - REV-PKG C01 asked that these take the section sign at the port. None of the seven has a content pull request or a folder on main.
  - I tested signing one citation, `HyperfiniteLengthCategoriesPartIII §2.4` on the *Needs:* line of 2.3, on a scratch copy. The section check printed `sections: 24 finding(s)`, every one `UNRESOLVED: … HyperfiniteLengthCategoriesPartIII §…: no roadmap has that name`. Signing them would fail the gate.
  - Every bare id was checked against the supplier's text on the board (design README; the package README for InterpolationAtRetainedPlacesPartII), and every cited id is a heading there:

    | Supplier | Ids cited |
    | --- | --- |
    | HyperfiniteLengthCategories | 2.4, 2.5, 3.6, 4.9–4.12 |
    | HyperfiniteLengthCategoriesPartII | 1.1, 1.2, 2.6, 2.7, 4.12, 5.14 |
    | HyperfiniteLengthCategoriesPartIII | 2.4, 2.5, 2.7, 2.22, 3.9–3.13, 3.23, 4.15, 4.17 |
    | HyperfiniteLengthCategoriesPartV | 1.2 |
    | InterpolationAtRetainedPlaces | 1.1, 1.3, 1.4, 2.6, 2.7, 2.9, 3.13, 4.15, 6.21 |
    | InterpolationAtRetainedPlacesPartII | 1.1–1.9, 2.13–2.15, 3.16, 3.17, 3.19, 5.28–5.30, 5.32–5.34 |

  - When one of these opens a content pull request, sign its citations and take its name out of the Conventions sentence.
- **SimultaneousArithmeticRealization** has no accepted design (the board holds its filed text only) and no line in `ORDER.txt`, although this roadmap cites it 24 times and takes three of the premiere's six hypotheses from it. So the dependency check makes no edge to it. I checked the definitions used against its filed text:
  - Vote and Square in its §2(c), which is §1.2(c) here;
  - shards are finite and nonempty, its §8;
  - ω(c) and W, its §8;
  - the site-mass sums and E(r) = n·#r·2N·W, its §10(c).
- **The filed status** "every theorem has a declaration with a closed term … proved in the collection's Lean development" is carried as filed. I did not open OAI26lib myself; the earlier lanes read it at commit 25d68c0, and no one built it.

## Dependency check

    depcheck: 161 roadmaps, 864 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. This roadmap is on line 645 of `ORDER.txt`, after all its suppliers in the merge order. SimultaneousArithmeticRealization is absent from the order (above).

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at e7d3cee); ObstructionToMixingPartII (#9331 at b948f22); SimultaneousFeasibilityOfPrices (#8975 at 2c1a1af); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
    sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` (main 2f94f33, 539 heads) lists as found nowhere only the seven board-only suppliers, at prose lines 32, 37, 39, 41 and 48 (handled above). It finds no Lean name nowhere. `roadmaps overlaps` (the worker's list) shows no open pull request that changes this roadmap, drops an id it cites, or adds the ids it adds.

## Supplier citations re-checked at the current heads

Every signed citation was checked mechanically against the headings at the head of each open pull request; no id is missing. The heads that moved since the package, and the newly signed supplier, were read in full:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 | ObstructionToMixingPartII §1.1 | open PR #9331 at b948f22 | yes: actions of a stock (scalar, gate, the laws of identity, mul, additivity, post, pre, missing, square) | newly signed |
| 2.10 | ObstructionToMixingPartII §1.1 | open PR #9331 at b948f22 | yes: the concert is such an action, with scalar = button and gate = play | newly signed |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | open PR #8975 at 2c1a1af (head moved from a3ca37f) | yes: (b) Blanket, with abs(rate_p(offer a) − rate(a)) ≤ 1/M; (c) Prices, with p ∈ convexHull(E(m)) | |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2 and 1.3 | open PR #8982 at 493e61a (head moved from 63c359e) | yes: 1.2(b)–(c) closure of types; 1.3(d) H(f) = ent_c on a rig and H_x(f) ≤ mass(K)·rangeLog f | |
| 3.11, 3.12 | ObstructionToMixingPartIII §6.21 | open PR #9311 at d047899 | yes: (b) Veto(L, e, S), (d) the goal | head unchanged |
| 3.12 (prose) | SimultaneousArithmeticRealizationPartV §5.24; SimultaneousNearMinimizers §4.21 | #9168 at 09c1f2f; #9204 at bb345ef | yes: "The realization theorem"; "Readiness of the selection oracle" | where Audience and Ready are proved |
| 4.14, 4.28 | PressureLawsAndTaggedPackets §§1.5–1.9, 2.1, 2.3, 2.5, 2.6 | #7656 at 4300cfd | yes: §2.6 has ℓ(e) = wt Σ m_i ℓ(b_i), breadth(e) = wt Σ m_i, and the second Harvest clause wt·H_x(f) ≤ #J(max(0, B − ℓ(e)) + 100 log(4 + B + breadth(e) + ℓ(e))), as the 4.14 Check uses | head unchanged |

The other open heads (#9131, #9230, #9112, #9166, #9167, #8415 and #8422) are unchanged since the package and REV-PKG verified them, and every id cited is a heading there.

## Adversarial pass (recomputed in this port)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 table, Check "table of i" | ℚ(i), kit (1, i), L a point | table(i) = [[0, −1], [1, 0]]; its square is [[−1, 0], [0, −1]] = table(−1) | multiplicative, as stated | none |
| 1.1 integrality Check | ℚ, A = B = (1/2) | act(1/2) = 0, so table(1/2) = 0; table(1) = 1 ≠ 0 + 0; table(2)·table(1/2) = 0 ≠ 1 | identities fail without integrality | none |
| 2.3(b) add query Check | V = K, a = b = id, c = 0; char 0 and 𝔽₂ | report (i − x, j − x, k − x, l − j, y, y + i + j): image rank 6 over ℚ, 5 over 𝔽₂; bound 4·1 + 1 = 5; answer at (1, 1) is (0, 2) | fails over ℚ (c ≠ a + b); holds over 𝔽₂ (c = 0 = a + b) | none |
| 2.3(c), (e) | twice(s) with u = 0; a = 0 | F(X × X) ⊇ X, so equal by dimension; a = 0: snd(graph 0) = ⊥, dim ker 0 = dim V ≤ e | as stated | none |
| 2.29 | X = Y = K: K × K, 0 × K, diagonal; X = 0; Y = 0 | (dim R, dim X, dim dom R) = (2, 1, 1), (1, 1, 0), (1, 1, 1); X = 0 gives R = ⊥ = graph of 0 → Y; Y = 0 gives R = X × 0 = graph of 0 | each hypothesis excludes a non-graph; degenerate cases are graphs | none |
| 2.4(c) (renamed) | α on X, i : W → X injective, range stable | i∘pullback(k) = α(k)∘i; dim ker pullback(k) = dim(ker α(k) ∩ range i) ≤ dim ker α(k) | as stated; no letter clash | letters only |
| 2.4(b) Check, empty index | I = ∅ | dim Π_∅ X = 0; res(0)·dim ker a = 0 | 0 = 0 | none |
| 2.7(b) Check | tol = 0; tol = 1 | dim ker play(a) ≤ 0, so injective; ≤ dim hall, which every map meets | as stated | none |
| 2.9 Check, square at zero | Square(0, 0, 0, 0) with c = 0 (SimultaneousArithmeticRealization filed §2(c): Vote's agree, apart and cover clauses are vacuous for zero tables and c = 0) | play(0)∘play(0) = 0; play(0) = id would contradict Missing(0) | the Check's predicate Vote exists in the supplier | none |
| 4.13(a)–(e) | N = 10^6, n ≥ N^10000 | (d): N + 7 + N² = 1000001000007 ≤ N³ = 10^18; 2N^13 = 2·10^78 ≤ n; 4 ≤ N^88. (e): 200·(1/4)^97 = 7.97·10^(−57) ≤ 1. Check: at ε = e^(−N³), log ε^103 = −1.03·10^20 < log(100·e^(−N²)) = −999999999995.39 | all hold; (e) fails without the log bound, as the Check says | none |
| 4.14 Check (strict against the harvest) | ℚ, one entry of order 26 on (1, 2), η = 1/32, B = 0, w = 10 | ℓ = 18.021827, ℓη = 0.563182, breadth·η = 0.8125, 17 ≤ 18.02; η²/(1 + η²) = 1/1025; 102500·e^(−10) = 4.653493; Harvest 100·log 48.021827 = 387.1656; floor 100·log 4 = 138.6294 | hypotheses met; values as stated | none |
| 4.14 route, steps 2–5 | a = e^(−t), d = wt_K·μ_tube | a·μ_tube = η²/(1 + η²) ≤ 1, so d ≤ 1/a ≤ (ℓ − 6 − B − w)/a as ℓ − 6 − B − w ≥ 1; d·e_x ≤ ht_y + d(e_x − e_y) ≤ ht_x + C/a; multiplying by a gives wt_K·η²/(1 + η²)·e_x ≤ C + a·ht_x | as stated | none |
| Conventions tube witness | η = 1/4, 1/8 | e^(−t)·μ_tube(−t) = 1/17 = 0.058824 and 1/65 = 0.015385 for every t | as stated | none |
| 4.15(a) Check | band (1, 2), trim 0.1; band (1, 1.2) | core (1.105171, 1.809675), ℓ = 0.493147 = log 2 − 0.2; log 1.2 = 0.182322 < 0.2, not ringed | as stated | none |
| 4.15(b) total and (c) route | Reach(s, x) | Σ_ringed t_iℓ(core s_i) ≥ x − N·N·2·trim; B + 7 + N² ≤ N + 7 + N² + nx − nN^(−10), and N + 7 + N² + 2nN²·N^(−100) ≤ nN^(−10) is exactly 4.13(d); then 4.13(e) cancels ε²/(1 + ε²) | H_d(f) ≤ D·#L·ε^101 = rods·ε^101 | none |
| 4.16(a) | ℚ(i), #L = 3; one slot at the shard one | rods = 2·3 = 6; W = (1/pad)·(pad·rods)·Σ ω = rods·Σ ω; attendance = 2N·ω(c), E(one) = n·2N·rods·ω(c) = attendance·par; shards are nonempty (SimultaneousArithmeticRealization filed §8), so attendance > 0 | as stated | none |
| 4.17 Checks | ℤ/4; Within at 0; count bound | valMinAbs = 0, 1, 2, −1; abs(s + t) ≤ 2 ≤ e; max over x ∈ [0, 10] of log(2e^x + 1) − (x + 2) = −0.901 | as stated; the count fits rods·(x + 2) | none |
| 4.18 Checks | span(a) = 0; pad = 1, x_0 = 0 | Within(−n·fold) forces 0; rate ≤ 0 + 2/n + 1/n = 3/n | as stated | none |
| 4.19 Check | cube(0) | b = (2·Ej_14 + 1)/n | tiny, as stated | none |
| 4.28(b) floor and strict inequality | η = 1/4, ℓ = breadth = 4; grid η ∈ [0.01, 0.25], ℓη ≤ 1, breadth·η ≤ 1 | bill = 1.1875; bill·(4 − 6) = −2.375 < 0 = ℓ − 4η·breadth; the maximum over the grid of bill(ℓ − 6) − (ℓ − 4η·breadth) is −1.5206 | strict everywhere | letters β, β_i |
| 4.28(b) windows | log a_i + 2η < log p − t ≤ log b_i − 2η, k = 1 + η | the left end p·e^(−t)/k has log > log a_i + η; the right end has log ≤ log b_i − 2η + η² + η < log b_i | inside β_i | letters only |
| 4.28 Check, places | ℚ(i), p ≡ 3 mod 4 | one prime ideal of residue degree 2; #Hom(K, ℂ_p) = 2; both Frobenius = c; σ = c·τ; mean (2·coin + 0)/2 = coin against coin/2 | as stated | none |
| 5.21, 5.22, 5.24 Checks | solo rack; heardEnt; y = μ_s | Sock volume 2·volume = rate(full); n·ent/(n·E(r)) = ent/E(r); unit·(res x + res μ_s − res μ_s) = unit·res x | as stated | none |
| Summary headlines | 3.12(c); 4.14′; 2.7, 2.9, 2.10(a) | hypothesis lists and the quantifier order ∃K0 ∀s ∃z ∃b are the layers' own; the strict bound in the Summary is 4.14′ (K Galois, Laws) | same hypotheses as the layers | none |

## Filed text

The filed text is one target (board issue #41810), with 27 numbered sections and four framing paragraphs (scope, statuses, "owned elsewhere" and notation). No filed citation is refused by the dependency check or the section check.

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation | Summary, How to read the build, Conventions, Scope and ownership | reworded, as in the package. Family ids are translated to the suppliers' k.n ids. "PL §15(b)" is cited as Mathlib (see Doubts). In this port, ObstructionToMixingPartII takes the sign, and "the library" is defined as OAI26lib. |
| §1 | 1.1 | reworded |
| §2 | 1.2 | same |
| §3 | 2.3 | reworded: shift(s, t), RankEcho; general form added as 2.29 |
| §4 | 2.4 | reworded: in (c) the injection is i : W → X and stability names its action (letters only) |
| §5 | 2.5 | reworded: p_w |
| §6 | 2.6 | reworded: part_j |
| §7 | 2.7 | same |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded: stall, top |
| §11 | 3.11 | reworded: peg, pegs |
| §12 | 3.12 | reworded; the statement is unchanged (only the added primed clause was reworded in the port) |
| §13 | 4.13 | same |
| §14 | 4.14 | same statement and status (T2); the route cites 4.28 and Harvest |
| §15 | 4.15 | same |
| §16 | 4.16 | reworded: attendance |
| §17 | 4.17 | reworded: lead, Within, drive |
| §18 | 4.18 | same |
| §19 | 4.19 | same |
| §20 | 5.20 | reworded: the single panel |
| §21 | 5.21 | same |
| §22 | 5.22 | reworded: Bare |
| §23 | 5.23 | same |
| §24 | 5.24 | same |
| §25 | 5.25 | reworded: carousel |
| §26 | 5.26 | reworded: Ledger |
| §27 | What the manuscripts state (after Layer 5) | moved: a comparison section, its nine items reworded |

- No row is `corrected:` (no earlier repair corrected a filed statement), and no row is `NOT CARRIED`.
- The statuses are as filed.
- The filed citations are carried by name and section. The seven board-only suppliers stand on the dependency lines in the bare form `Name id`, which names the same roadmap and section.
- The filed end goal opens the Summary (zeros, rank, finite Ш), reached through InterpolationAtRetainedPlacesPartV and Part IV.

## Beyond the filed text

From the design and package, carried:
- 2.29, the graph criterion in every length category;
- 4.28, offers on tubes and moves as statements;
- the primed clauses 3.12(a′)–(c′), 4.14′, 4.15(c′), 4.16(d′), 4.17(c′), 4.18(c′)–(d′), 4.19′, 5.24′, 5.25′ and 5.26(b′)–(c′);
- the Mathlib form of the table (1.1(a), third bullet);
- the Checks, the Examples paragraphs and the convention witnesses;
- the names under "Words with two meanings";
- the consumers named under Downstream consumers. Each claim there was checked against that roadmap's filed text: RestrictionToSynchronizedIntervalsPartII, III, VII and VIII cite this part's Delivered, table(natMat d) = d·1, the colouring and the Layer 2–3 objects respectively.

Added in this port, prose only:
- the sentence fixing "the library" as OAI26lib;
- "Already in Mathlib";
- the clearer wording of three primed clauses;
- the letters W, β, β_i and u.

## Doubts about the filed text

- **The filed status** "every theorem here has a declaration with a closed term at its Source line … and is proved in the collection's Lean development" stays as filed. I did not open OAI26lib in this port. REV-PKG opened all 60 files named on the Locators lines at commit 25d68c0 and found every listed name declared, but no one has built the library.
- **Plain slips** corrected at the design stage stay corrected:
  - "PL §15(b), proved there": PressureLawsAndTaggedPackets at its head (#7656) has no such section, and its Scope says the prime number theorem is in Mathlib (`Chebyshev.tendsto_theta_div_atTop`). The README cites Mathlib's `Chebyshev.isEquivalent_theta_id`, an equivalent form from the same file.
  - "HLC III §§9–17 (… zones …)": zones are HyperfiniteLengthCategoriesPartIII §2.6.
  - "GLR I §10": the bounded reader is GlobalAndLocalRegisters §3.10.
- **The filed letter clash** in §4(c) ("U ≤ X is stable … an injective i : U → V") is a slip of notation; the port renamed the injection (above).

## Suspicious text

None. No instruction was found in the filed text, the package, the reviews, or the supplier texts read.


Pull request: #9349 (roadmap/interpolation-at-retained-places-part-iii at 7305053)
