Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartX
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part X: modular comparison of placed rational tensors, modular prices of site sets and scenes, and modular prices on finite-support products of tripods

Filed as board issue #40876. This is the tenth and last part of the family that restates the formal library OAI26lib behind the tensor chapter of the machine-written manuscripts (Sources). The filed text is in packages/ArithmeticTensorProductFormulaPartX/filed.md; the design reads it whole.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | #40657; design and package accepted (#41351); merge order after ArithmeticTensorPricesPartII |
| II | ArithmeticTensorProductFormulaPartII | #40700; design accepted; merge order after NoPatchRuleByDiagonalization |
| III | ArithmeticTensorProductFormulaPartIII | #40701; design accepted; merge order after PlanarPricesInPositiveCharacteristic |
| IV–VII | ArithmeticTensorProductFormulaPartIV, …, PartVII | triaged `part-ii`; designs #42081, #42071, #42079, #42080 available |
| VIII | ArithmeticTensorProductFormulaPartVIII | #40870; target blocked |
| IX | ArithmeticTensorProductFormulaPartIX | #40875; triage submitted |
| X | this roadmap | #40876 |

**Why `part-ii`.** The target is a part of the family that Part I opened, and it carries the family's direction to its end. Parts IV–IX build, by induction on the dimension, a flat over ℚ on every Euclidean space (Part IX §2(c)). This part turns those flats into the property its consumers take as a hypothesis: the star scene, the scene whose points are ℝ times finitely supported families of points of tripods, has modular prices. Part I is the Base by the board's convention for the later parts of a family (as for Parts II–VII), although this part cites only Part I 1.1. Its real suppliers are Parts II, III and IX and the roadmaps named under Suppliers.

**No merge.** I compared the target by object with every open target and design on the board. The objects are: modular comparison ⪯ of rational tensors on layouts, its calculus, prices that respect or preserve it, modular tables, scenes with modular prices, stars, groves, the star scene, richness, flats through a point, capacity (Hit), pillars, the cube inequality, cuts, readiness, clones, rigidity across two half-spaces, and the tripods datum.
- *ArithmeticTensorProductFormula Parts IV–IX.* Their filings list nothing of this part as their own. Part IX §2 supplies (F_k) for every k and names this part only as a consumer ("the flats of §2 are used by its star construction (Part X §§6, 12)"). Part VIII's "Rich" (Rx/Expand.lean, rich fans) and its capacity are other objects. Part V's cube exclusion concerns classes of pseudometrics; Part V's triage records that Part X cites nothing there. Part IX §8 compares its flats with ATG Theorem 5.8 (Euclidean flats for modular comparison), which is the manuscript form of §6(b) here; that is a comparison, not a plan.
- *PressureLawsAndTaggedPacketsPartII (#40893).* It is a consumer: its §1 says this part owns sites, steps, mixes and modular prices of a scene, and it recalls them; its §9 takes "a scene with modular prices (ArithmeticTensorProductFormulaPartX §5, with the modular tables of its §4(b))" as hypothesis. Recalling is that design's matter (it should cite, not restate). Its product formula from modular prices (RC/PF.lean, the library's product formula for scenes) is the statement §5 here leaves out. No overlap.
- *PressureLawsAndTaggedPacketsPartV (#40909)* takes the tripods datum from §12(b) ("which defines it"). *ActivationOfProjectedProducts I–V (#41530, #41536–#41539)* take "S has modular prices" from §5, and its Part IV §8(b) leaves the hypothesis undischarged, naming §12(a) here as the proof for the star scene. *SimultaneousArithmeticRealization (#41546)* cites §§5, 7, 12, and *InterpolationAtRetainedPlacesPartV (#41812)* cites §12(a). All of them are consumers.
- *ObstructionToMixing (#41706–#41708), SimultaneousFeasibilityOfPrices, GlobalAndLocalRegisters, HyperfiniteLengthCategories, InterpolationAtRetainedPlaces I–IV* use the words cube, capacity, apex or rich for other objects: boards of glyphs, wallet banks, selection oracles, hyperreal scales. None plans a price, a comparison of tensors or a star.
- No other open target or design names modular comparison of placed tensors, modular tables, the star scene, groves, finite-support ℓ² products, or rigidity across half-spaces.

**Not planned elsewhere.** Searching main and every open head (`roadmaps grep`) finds no "has modular prices", "modular table", "respects modular" or "preserves modular". The objects nearest to this part already have owners, which the design cites and does not plan again:
- ⪯₂ and the modular prices of ArithmeticTensorPrices §§4.1–4.2 (dyadic tensors with one leg per party; the §1 Remark shows that ⪯ restricts to ⪯₂);
- transitivity and the duality against modular functionals on 0/1 tensors, ArithmeticTensorPricesPartII §§5.1–5.2, whose "Not claimed" paragraph is the form §3's Remark derives;
- scenes, apartments, frames and sites: PressureLawsAndTaggedPackets 1.1;
- real trees: ContinuumRandomTrees 1.1, 1.3;
- CAT(0) spaces, binary L² products and flat strips: CATZeroSpaces 1.1, 6.1, Layer 5;
- finite L² products: ContinuousRankLatticesAndFiltrationsPartII 6.1(a) (open PR #7002).

"Modular comparison" elsewhere in the tree means the modularity of elliptic curves (ArithmeticStatisticsPartVI and others), another object. The pinned Tau Ceti has no real trees, no comparison of tensors and no product of CAT(0) spaces beyond inner product spaces. The search is in the report.

## Numbering used in this brief

- **This target.** §1–§13 and their clauses are the filed numbering. Consumers cite §§4(b), 5, 5(ii), 7, 12, 12(a), 12(b). The design keeps these ids or, if it renumbers into Layer.section ids, adds a table from the filed ids to its own.
- **Suppliers in the family.** The filed citations are mapped to the accepted designs as follows:

| Filed | Cite as |
| --- | --- |
| Part I §1 (Gaussian width) | ArithmeticTensorProductFormula 1.1 |
| Part II §3(a) layouts, labels, wires, pure kernels | ArithmeticTensorProductFormulaPartII 3.1(a) |
| Part II §3(b) prices at a width, laws (1)–(5), pair distance | ArithmeticTensorProductFormulaPartII 3.2(b) |
| Part II §3(c) crude prices; (iii) folding | ArithmeticTensorProductFormulaPartII 3.3(c); 3.4(iii) |
| Part II §3(v), (vi) | ArithmeticTensorProductFormulaPartII 3.5(v), 3.5(vi) |
| Part II §4(a), (b), (c), (d), (e) | ArithmeticTensorProductFormulaPartII 4.1(a), 4.2(b), 4.6(c), 4.4(d), 4.3(e) |
| Part II §6(g) increment of models | ArithmeticTensorProductFormulaPartII 6.5(g) |
| Part II §8 doubling; §9(a), (b) widths on a flat | ArithmeticTensorProductFormulaPartII Layer 8 (8.2); 9.1(a), 9.2(b) |
| Part III §2, §2(i) flats over ℚ, (F_E), pull-backs | ArithmeticTensorProductFormulaPartIII 2.1, 2.1(i) |
| Part III §8 common eigenvector lemma | ArithmeticTensorProductFormulaPartIII 8.1 |
| Part III §10 (route: the monoid of objects) | ArithmeticTensorProductFormulaPartIII 10.1, route step 2 |
| Part IX §2(b), (c) | by its filed numbers (not designed yet; Risk 2) |
| PressureLawsAndTaggedPackets §1(a) | PressureLawsAndTaggedPackets 1.1 (the filed "§1(a)" is stale) |

Part II's and Part III's designs already list this part as a consumer of these clauses. Part II's list omits 3.4(iii) (folding), which the filing also names; the design cites it all the same. The filed "§k(x)" form resolves by Part II's clause convention, but section checks need the numbered form.

## Generality decisions (binding on the design)

**G1. Axes indexed by any set.** The filing indexes axes by ℕ, the manuscript by a finite or countable set. The route of §12(a) uses only the finite set A of axes that carry the points of s, so it proves the statement for every index set.
- The design defines groves on a set I (finitely supported maps I → T, ‖·‖ by gap) and the star scene over I.
- It states §12(a) for every I. The filed case I = ℕ stays a final target as filed (F1).
- §7(ii)'s "reindexing of axes by an injection ℕ → ℕ" becomes "by an injection I → I′".

**G2. Richness of products of lines and tripods.** §8(ii) and §8(iv) already give more than §12 states:
- for every finite A and m ≥ 0, the ℓ² product ℝ^m × T^A is rich: take P from §8(iv) and multiply by ℝ^(m−1) (§8(ii)); for m = 0, embed in ℝ × T^A;
- every metric space Q with a distance-preserving map into such a product is rich (§8(ii)).

So every finite subset of such a Q carries a price for the trivial absolute value of ℚ that respects modular comparison, with the metric as pair distance (E = 0 and §4(i)). The design states this as a final target (F2(b)). It is the form in which the theorem applies to spaces that are not star scenes.

**G3. The tripods datum on any set of axes.** The filing defines the datum for the seven axes {0, …, 6}, the number its consumers use (PressureLawsAndTaggedPacketsPartV §3(a)). The library already builds it along any embedding of the axis type into ℕ (St/Spec.lean, tripodsOn).
- The design defines a tripods datum on a set J of axes.
- It states that the star scene over I has one on J for every injection J → I.
- The filed datum is the case J = {0, …, 6}, I = ℕ, and the consumers' citations stay valid.

**G4. Stars with more than three rays are not a target here.** The manuscript states its theorem (OAI26RHE Theorem 3.43) for finitely supported points of products of at most countably many finite stars, each with any finite number ≥ 2 of rays. The library proves only tripods (and lines), and the route does not reach more rays. Check (written here; the design records it in §13): a star with four rays of infinite length has no distance-preserving map into any ℓ² product of lines and tripods, finite or with finite support.
- Each line through the vertex of two rays maps to a geodesic. In an ℓ² product of uniquely geodesic spaces, a geodesic projects to constant-speed geodesics of the factors. Geodesic segments of a finite-support product stay in the finite subproduct of their ends, since metric midpoints are coordinatewise.
- So each factor i sees all rays at one speed v_i with Σ_i v_i² = 1.
- Where v_i > 0, the four image rays leave one point of a line or a tripod, and any two of them concatenate to a geodesic. A line has two directions at a point and a tripod at most three, so two of the rays leave in one direction, and their concatenation backtracks.

Hence neither §8(ii) nor §12 gives the four-ray case. The design states the manuscript's claim under "the manuscript states" (§13, difference (5)), claims nothing more, and records the Check.

**G5. The rest is stated as filed.**
- §§1–4 are for any set of sites, any finite index sets and all rational tensors.
- §6(a) holds for any set S and any dual-test price over ℚ.
- §11(a) is for any real inner product space and any continuous k.
- Modular comparison stays over ℚ: its heights and closeness are dyadic, and every consumer works over ℚ. A form over number fields or ℚ̄ (the manuscript's, difference (6) of §13) would need integral structures that the library does not use. The design names it in §13 and does not plan it.

## Corrections the design must make

**C1. Supplier ids.** Cite the family's suppliers by the numbered sections of the table above, and PressureLawsAndTaggedPackets by 1.1.
- PressureLawsAndTaggedPackets 1.1 calls a frame an apartment a : E → Y, with momentum space ℝ ⊕ E and site_F(q) = (q₁, a(q₂)). The "frame G" of §12(b) and the "site_F" of §5 are these.
- In §6(a), "pull-backs of dual-test prices are dual-test prices (Part III §2(i), route)" is cited as ArithmeticTensorProductFormulaPartIII 2.1(i), whose route is PlanarPricesInPositiveCharacteristic §1.2 (API "Pull-backs and multiples").

**C2. Three meanings of "flat".**
- ArithmeticTensorProductFormulaPartIII 2.1: a flat over ℚ, a dual-test price with Euclidean wire pseudometric.
- §7(b): a flat map into groves, an apartment of the star scene.
- §8: "flats through o", distance-preserving maps of inner product spaces through o.

The design gives the last two names of their own, for example "apartment of the star scene" and "Euclidean charts through o", in prose and in Lean.

**C3. Two meanings of "modular price".** §4(a)'s modular price is a width with a price that preserves ⪯. ArithmeticTensorPrices §4.2's modular price is a price over ℚ monotone for ⪯₂ on 0/1 tensors.
- The design keeps the consumers' phrase "S has modular prices" (§5).
- It adds a Conventions line that tells the two apart and states the bridge as a Check: for finite S with |S| ≥ 2, a price on S that respects ⪯, divided by ln 2, read as 0 at the zero tensor and restricted to tensors with one leg per site, is a modular price of ArithmeticTensorPrices §4.2. This is the first half of §3's Remark.

**C4. The duality's comparisons (§3, Known or new).**
- ArithmeticTensorPricesPartII 5.2 is the 0/1 case against modular functionals, and its "Not claimed" form follows here (F6).
- The design also checks AsymptoticSpectra 1.2 (Strassen's duality, against additive and multiplicative monotone homomorphisms of a Strassen preorder) and says why it does not apply. The dual objects here are prices with the soft-maximum law, not additive homomorphisms. The library's route goes through ArithmeticTensorProductFormulaPartIII 8.1.
- ATG Definition 5.1 and Lemma 5.2 (p. 12) are the manuscript's modular comparison of dyadic tensors: restrictions of 2^(εn) copies, with a high error in 2^(cn)ℤ and a low error. The design compares §1(b) with them in one sentence.

**C5. Layers named by their mathematics.** The filing's Layers 1–3 are named by their mathematics. Layer 4 is not, since it is "the theorem and the manuscript".
- Rename it by its content, for example "modular prices on products of lines and tripods" (§12 with G1–G3).
- Keep the comparison §13 as the last section.
- The order of Layers 1–3 is the one the dependencies force: comparison, then prices that respect it, then stars and richness.

**C6. Library bookkeeping is not mathematics.** The filing's count of 732 files in the import closure, "no term of it was found" (§13(c)) and "used by no declaration" are facts about the library at commit 25d68c0.
- The design keeps at most one dated sentence of provenance and states none of them as a statement.
- The MNP proposition, ballast and entropy structures (§13(c)) stay out of scope, named once.

**C7. CATZeroSpacesPartII 3.4.** It is cited in §7's Needs ("real trees are CAT(κ)"), but no route uses it, and it is an open roadmap PR (#7160) outside the board's merge order. The design cites it for comparison only, so this part does not wait on it.

**C8. Lean names.** As in the family's earlier packages, Suggested.lean uses no OAI26lib declaration name. Examples to avoid: Small, Pure, Mixture, Error, Approx, Comparison, Respects, Distances, MPrice, Extends, Converges, ModularPrices, Site, Apt, Step, Mix, Hub, Grove, Tripod, IsFlat, Rich, Flats, Duo, Hit, Pillar, Cut, Together, Ready, Good, Goal, tip, Tripods, tripods, prices, star_done.

## Additions to roadmaps on main (planned here, delivered by the package)

The filing puts three general statements in its Needs as additions to CATZeroSpaces. I checked each route (report). They belong there, not here.
- **A1. Rigidity across two half-spaces: CATZeroSpaces Layer 5 (flatness).**
  - Setting: a pseudometric space with the CN inequality at every fraction; E a real inner product space; k : E → ℝ continuous; f : E → S. Suppose f preserves distances on {k ≥ 0}, on {k ≤ 0}, and at one pair a, b with k(a) > 0 > k(b).
  - Conclusion: f preserves the distance of every pair x, y with k(x) ≥ 0 ≥ k(y).
  - Route as filed: ≤ through a zero of k on [x, y] (intermediate value theorem); ≥ by the CN inequality at the point a, at fraction 1/s between x and x + s(a − x), and then once more with the half-spaces exchanged.
  - Add a remark: in a CAT(0) space a point at fraction t between a and b is the point of the geodesic segment at time t, so CAT(0) spaces satisfy the hypothesis.
  - §11(a) here is this addition applied to d_p (CN at every fraction by ArithmeticTensorProductFormulaPartII 4.6(c)).
- **A2. The wedge of rays: CATZeroSpaces Layer 6 (examples).** For a nonempty set ρ, copies of [0, ∞) glued at 0, with |r − r′| on one ray and r + r′ across, form a complete real tree, and so a CAT(0) space.
  - The real-tree half is by ContinuumRandomTrees 1.1 and 1.3 (four-point condition).
  - CAT(0) follows by the remark in CATZeroSpaces Layer 1, Examples.
  - If |ρ| ≥ 2, any two points lie on the image of an isometric line through the vertex.
  - §7(i) here is the case of three rays.
  - ContinuumRandomTrees leaves curvature of real trees out of its scope, which is why the example goes in CATZeroSpaces.
- **A3. Finite-support ℓ² products: CATZeroSpaces 6.1.** Families of points of pointed pseudometric spaces equal to the base point off a finite set, with d² = Σ_i d_i², form a pseudometric space.
  - It is CAT(0) when every factor is.
  - If every factor has Euclidean charts through its base point, so does the product.
  - The finite case is by induction from the binary product of 6.1, as filed. It must not cite ContinuousRankLatticesAndFiltrationsPartII 6.1(a), which consumes CATZeroSpaces: that would be a cycle. The two finite statements agree, and the package's report says so.

On Needs and Dependencies lines, the design cites the additions in the layer form: "CATZeroSpaces Layer 5 (its section on rigidity across two half-spaces)" and "CATZeroSpaces Layer 6 (its sections on wedges of rays and on finite-support ℓ² products)". It uses § ids only in prose.

## Scope

This roadmap owns:
- **Modular comparison (§§1–3).** Heights, pure kernels of height k, mixtures of height k and rank r, closeness to 2^b·ℤ, (b, k, r)-approximation, ⪯ with the remark relating it to ⪯₂ and its Checks. The calculus (i)–(viii). Prices on a finite set that respect ⪯, the zero-width price, and the duality (ii) with its corollary for ArithmeticTensorPrices §4.2 (C3, F6).
- **Modular prices (§§4–6).** Preserving ⪯; modular prices on any set and their pair distance; modular tables; their geometry (CN, Busemann, crossing), pull-backs, multiples, extensions, ultrafilter limits, and the closedness of the tables. Sites of a scene, core, shift, scaling, Step, Mix, their laws, and "S has modular prices". The Euclidean base: dual-test prices over ℚ give modular prices, and every Euclidean space has one with Euclidean pair distance.
- **Stars and richness (§§7–11).** The star on ρ, rays and lines, the tripod. Groves on a set I, apartments of the star scene, charts, the star scene, D and the identification of Step with D. Richness, Euclidean charts through a point, and the closure of richness. Capacity (Hit), pillars, Loft(ι), the cube inequality, the extension at a failure of capacity, intersecting submodularity of W. Cuts, together pairs, readiness and clones. The step P ↦ P × T.
- **Modular prices on products of lines and tripods (§12).** The theorem for the star scene over every I, richness of ℝ^m × T^A and its subspaces (G2), and the tripods datum on any J (G3).
- **The manuscript (§13).** What OAI26RHE Definition 3.41 and Theorem 3.43 state, the thirteen differences, Definitions 3.44, 3.45 and 3.48 named, and G4's Check.

Not owned here:
- Layouts, labels, wires, pure kernels, prices at a width, crude prices, folding, dual-test prices as prices; distances, pull-backs, extensions, wire laws, CN for prices, insertion, limits; the increment of models; doubling; widths on a flat. These are ArithmeticTensorProductFormulaPartII Layers 3, 4, 6.5(g), 8, 9.
- The Gaussian width: ArithmeticTensorProductFormula 1.1.
- Flats over ℚ and their pull-backs: ArithmeticTensorProductFormulaPartIII 2.1. The common eigenvector lemma: 8.1. The monoid of objects: 10.1. Flats in every dimension: ArithmeticTensorProductFormulaPartIX §2(c).
- ⪯₂, the closeness of 3.1, the modular prices of §4.2, the laws of local prices (9.2(c), 9.3(b)): ArithmeticTensorPrices. Joint convexity in the placement, transitivity of ⪯₂, modular functionals, dual-test prices with (a)–(d): ArithmeticTensorPricesPartII §§1.1, 5.1, 5.2, 8.4. Intersecting submodularity: SpectralPointsOfPlacedTensors §§7.1–7.3.
- Scenes, apartments, frames: PressureLawsAndTaggedPackets 1.1. The product formula for scenes with modular prices: PressureLawsAndTaggedPacketsPartII (its §9).
- Real trees: ContinuumRandomTrees. CAT(0) spaces, products, flat strips, and the additions A1–A3: CATZeroSpaces.
- The host construction that takes §12 (EllipticRank/Apex/Hospitality.lean) and the costs from a scene: their own targets (SimultaneousArithmeticRealization, ActivationOfProjectedProducts IV).

## Final targets

Notation as filed: T is the tripod, the star on {0, 1, 2}; D is the distance on sites ℝ × groves; "a price on S" is a price at some width for the trivial absolute value of ℚ (ArithmeticTensorProductFormulaPartII 3.2(b)); "respects" and "preserves" are §3(a) and §4(a). Library locators are paths under lean/OAI/NumberTheory of OAI26lib at commit 25d68c0 (RC = RankCircuits, St = EllipticRank/Star), with declaration names. Statuses are the filing's.

**F1 (§12(a), as filed) The star scene has modular prices.** Let s be a finite set of sites of ℝ × groves, a grove being a finitely supported map ℕ → T. There are a width W on the subsets of s and a price P on s at W that respects modular comparison, with W({x, y}) = D(x, y) = (|x₁ − y₁|² + Σ_i d_T(x₂,ᵢ, y₂,ᵢ)²)^(1/2) for all x, y ∈ s. By §7(iii) this is W({x, y}) = r whenever Step(x, y, r).
- Locator: St/Main.lean (prices, star_done; growAxes); St/Spec.lean (Goal); RC/Scene/Prices.lean (ModularPrices).
- Status: T1 from §§4, 6–8, with §§6(a), 8(iii) T2 on the route and (F_d) for every d from ArithmeticTensorProductFormulaPartIX §2(c) (T2 there).
- Check (OAI26RHE Example 3.42): the three sites (0, tip_0(r)), r = 0, 1, 2, are pairwise at D-distance 2. A table equal to 2 on all three pairs is asked for, although no apartment contains the three points.

**F2 (G1, G2) The general forms.**
- (a) F1 for groves on any set I of axes (the star scene over I).
- (b) For every finite A and m ≥ 0, ℝ^m × T^A (ℓ² product) is rich. So is every metric space with a distance-preserving map into it. Every finite subset of such a space carries a price that respects ⪯ and has the metric as pair distance.
- Locator: St/Main.lean (growAxes); St/Growth/Fire.lean (Rich, sub, ahead).
- Status: T1 given F1's route.

**F3 (§12(b), G3) The tripods datum.** For a scene and a set J of axes, a tripods datum gives points ray(i, r) of the scene for i ∈ J and r ∈ {0, 1, 2}, with:
- for r ≠ s, a line apartment a of ℝ with a(1) = ray(i, r) and a(−1) = ray(i, s);
- for i ≠ j, r ≠ s and r′ ≠ s′, a frame G (PressureLawsAndTaggedPackets 1.1) and nonzero x, y with G(x) = ray(i, r), G(−x) = ray(i, s), G(y) = ray(j, r′) and G(−y) = ray(j, s′).

The star scene over I has the datum ray(i, r) = tip_e(i)(r) for every injection e : J → I. The filed case is J = {0, …, 6}, I = ℕ.
- Locator: St/Spec.lean (tripodsOn, tripods); RC/Sharp/Tripods.lean; RC/Spectrum/Action.lean (Frame).
- Status: definition; T1 by §7(ii).

**F4 (§8(iii)) The step.** If a metric space P is rich and has Euclidean charts through o ∈ P, then P × T is rich.
- Locator: St/Growth/Step.lean (Rich.step).
- Status: T2 (route §§9–11 and A1).

**F5 (§6) The Euclidean base.**
- (a) For every set S and every dual-test price p on S over ℚ (ArithmeticTensorPricesPartII §8.4), (ln 2)·p (−∞ at 0) at the width w_p preserves modular comparison. So (w_p, (ln 2)·p) is a modular price on S with pair distance d_p.
- (b) Every finite-dimensional real inner product space E carries a modular price whose pair distance is the Euclidean distance.
- Locator: St/Base/Bursa.lean (bursa_mono, mprice, dist); St/Base/Buy.lean (buy_comparison); St/Base/Euclidean.lean (euclidean).
- Status: (a) T2; (b) T1 given (a) and (F_E) for every E (ArithmeticTensorProductFormulaPartIX §2(c)).
- The design also states (b) in the form "(F_E) implies (b) for E" (T1), so that the dependence on Part IX sits in one line (Risk 2).

**F6 (§3(ii) and its Remark) Duality against prices.**
- (ii) Let S be finite and nonempty. For all tensors on S, (L, t) ⪯ (M, u) if and only if P(L, t) ≤ P(M, u) for every width W and every price P on S at W that respects ⪯.
- Corollary, for |S| ≥ 2 and nonzero tensors X, Y with entries 0 and 1 and one leg per site: X ⪯₂ Y if and only if H(X) ≤ H(Y) for every modular price H of ArithmeticTensorPrices §4.2. This is the duality ArithmeticTensorPricesPartII 5.2 lists as not claimed. It is stated here, as a consequence, and not as an addition to that roadmap, which precedes this one.
- Locator: RC/Modular/Criterion.lean (comparison_iff); RC/Modular/Separate.lean (comparison_of_prices); RC/Modular/Cost.lean.
- Status: (ii) T2; the corollary T1 given (ii) and §1's Remark.

**F7 (§2) The calculus of modular comparison.** For S finite and nonempty: transitivity (ii); products, with a spectator and in both factors (iv); sums into the product with the binary label β = Δ_S(2), when u is integral with an entry 1 (v); roots, where comparison of blocks or of one power implies comparison (viii).
- Locator: RC/Modular/Calculus.lean (trans, spectator, tmul); Additivity.lean (comparison_add); Padding.lean (of_blocks, root_base).
- Status: T2.

**F8 (§10) Clones.** If (d; a, b, v) is ready for a cut C, some modular price on S has pair distance d at every pair of together points and distance 2 between a and b.
- Locator: St/Clone/Compact.lean (Ready.clone); St/Clone/Pay.lean.
- Status: T2.

**F9 (§9(ii)–(iii)) Capacity from pillars and the cube inequality.**
- Setting: ρ > 1, |I| ≤ ρ^(|ι|+1), g : Loft(ι) → S preserving distances, and each f(i) the apex of a pillar over g of height in (0, A].
- (iii) If W(f(I) ∪ {z}) ≤ W(f(I)), then d(g(0), z) ≤ ρA.
- (ii) If D + ρA < d(t, g(0)), then Hit(P, f, t, D, N) for every N.
- The design states the Gaussian inequality inside (iii), D′^(|ι|+1) ≤ Σ_i b_i^(|ι|+1), as a lemma of its own: no section of the tree states it (filed "Known or new").
- Locator: St/Screen/Test.lean (Pillar, test); St/Screen/Cube.lean; St/Capacity/Dual.lean (screen).
- Status: T2.

Supporting statements the final targets need, with the filed statuses:
- §1's definitions, Remark (T1) and Checks;
- §2(i), (iii), (vi), (vii);
- §3(i) (T1);
- §4(i)–(v) (T1);
- §5(i)–(ii) (T1) and its Check;
- §7(i)–(iii) (T1, with A2 and A3);
- §8(i), (ii), (iv);
- §9(i), (iv) (T2) and (v) (T1);
- §11(a) (T1 given A1) and (b) (T2);
- §13 (the manuscript states; the comparisons are written here, with G4's Check).

## Suppliers

All are on main or earlier in the merge order, or must be placed earlier.

Recommended merge-order position: after ArithmeticTensorProductFormulaPartIX, and so after Parts IV–VIII, which Part IX consumes. It goes before its consumers below.

- **ArithmeticTensorProductFormula** (package accepted): 1.1 (Gaussian width, in §9's route).
- **ArithmeticTensorProductFormulaPartII** (design accepted): 3.1(a), 3.2(b), 3.3(c), 3.4(iii), 3.5(v), 3.5(vi); 4.1(a), 4.2(b), 4.3(e), 4.4(d), 4.6(c); 6.5(g); Layer 8; 9.1(a), 9.2(b).
- **ArithmeticTensorProductFormulaPartIII** (design accepted): 2.1 with (i); 8.1; 10.1 (route step 2).
- **ArithmeticTensorProductFormulaPartIX** (#40875, triage submitted): §2(c), with §2(b) named in §6(b)'s route. Part IX names this part only as a consumer and must not cite it as a supplier.
- **ArithmeticTensorPrices** (main): §§3.1, 4.1, 4.2, 9.2(c), 9.3(b). `roadmaps overlaps` reports no open PR that drops them.
- **ArithmeticTensorPricesPartII** (#6991, before Part I in the merge order): §§1.1, 5.1, 5.2 (with its "Not claimed" paragraph), 8.4(a)–(d). No open PR drops them.
- **SpectralPointsOfPlacedTensors** (#6836, merge order before ArithmeticTensorPrices): §§7.1–7.3.
- **PlanarPricesInPositiveCharacteristic** (#7654, merge order before Part III): §1.2, through ArithmeticTensorProductFormulaPartIII 2.1(i).
- **PressureLawsAndTaggedPackets** (#7656, early in the merge order): 1.1.
- **CATZeroSpaces** (main): 1.1; Layer 1, Examples (the four-point remark); Layer 5 with A1; 6.1 and Layer 6 with A2, A3.
- **ContinuumRandomTrees** (main): 1.1, 1.3 (for A2).
- **Comparison only:** CATZeroSpacesPartII 3.4 (#7160); ContinuousRankLatticesAndFiltrationsPartII 6.1(a) (#7002); AsymptoticSpectra 1.2 (main).
- **Mathlib:** `WithLp`, `PiLp` (ℓ² products), `EuclideanSpace`, `stdOrthonormalBasis`, `Finsupp`, `finprod`, `LinearIsometry`, `Isometry`, `Ultrafilter`, `intermediate_value_Icc`, `Metric.gromovProduct`, `ProbabilityTheory.stdGaussian`.

## Consumers

From the filed texts of the other targets (board issues, read as data):
- **PressureLawsAndTaggedPacketsPartII** (#40893): §4(b) (modular tables), §5 (sites, steps, mixes, their laws (ii), "S has modular prices"), for its §§1–9 and, through it, its Parts III and IV.
- **PressureLawsAndTaggedPacketsPartV** (#40909): §12(b) (the tripods datum, seven axes; G3 keeps the case).
- **ActivationOfProjectedProducts**, Parts I–V (#41530, #41536–#41539): §5 (the hypothesis "S has modular prices"); Part IV also §12.
- **SimultaneousArithmeticRealization** (#41546): §§5, 7, 12 (its host step, from §12(a) and the datum (b)).
- **InterpolationAtRetainedPlacesPartV** (#41812): §12(a).
- **ArithmeticTensorProductFormulaPartIX** (#40875) names §§6, 12 as the place where its flats are used. That is orientation, not supply.
- **Possible later consumers:** metric geometry of CN spaces (A1); roadmaps on tensor comparison over ℚ with two errors (F6, F7); embeddings into products of trees (F2(b), G4's Check).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library in the authors' repository openai/math, commit 25d68c0.
  - Licence class `author-page`, certified, Apache-2.0; machine-written and unrefereed.
  - Consulted as text, not built; cited by path and declaration name only. Key OAI26lib, the family's key.
  - Fetched: St/Main.lean. Read at the same commit: St/Spec.lean, St/Growth/Step.lean, St/Screen/Test.lean, RC/Modular/Comparison.lean, RC/Scene/Prices.lean, RC/MNP.lean.
  - The filed file:line locators of those files agree with this commit (report).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026 edition, same repository and commit.
  - `author-page`, certified; the same file (sha256) as Part I's key OAI26RHE.
  - Printed pages equal page positions. Locators: Section 3.3, Definition 3.41, Example 3.42 and Theorem 3.43 (p. 156); Definition 3.44 (p. 157); Definition 3.45 (p. 158); Definitions 3.46–3.48 (p. 166); the proof of Theorem 3.43 (from p. 172).
  - Compared only (§13). The filing's build/main.tex line numbers stay out of the README: the design cites printed numbers.
- **ATG.** OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition, same repository and commit; `author-page`, certified; same file and key as in ArithmeticTensorPrices, ArithmeticTensorPricesPartII and Part VI.
  - Locators: Definition 5.1 and Lemma 5.2 (p. 12), Lemma 5.3 (p. 13), Theorem 5.8 (p. 16).
  - Compared only (C4, F5).
- All three are recorded in packages/ArithmeticTensorProductFormulaPartX/sources.toml (`sources check`: 0 problems).
- No book or paper is needed for the routes. The filing writes them, and A1–A3 were checked by hand (report).
- Every text is legally readable, so no needs-references.toml request is made.

## Risks

1. **Size and depth.**
   - Thirteen sections and about sixty statements.
   - The T2 outlines of §§2, 3, 6(a), 9, 10 compress large parts of the library: fifteen files of RC/Modular, and St/Power, Twist, Clone, Capacity and Screen.
   - The design keeps the routes at the filed level, names what each step takes, and adds no new outline.
2. **Supplier Part IX and the merge order.**
   - §6(b), §8(i), §8(iv) and the headline F1 need (F_d) for every d, which is Part IX §2(c). Part IX is not designed yet, and its status there is T2 resting on the planar inputs of ArithmeticTensorPricesPartII §8.1, to which Part IX's filing gives status T3 through PlanarPricesInPositiveCharacteristic (its filed "PP §1(b)").
   - So F1 inherits that chain.
   - Placing this part after Part IX also places after Part IX the consumers that use only the definitions of §§4–5 (PressureLawsAndTaggedPacketsPartII, ActivationOfProjectedProducts).
   - The (F_E)-conditional form of F5(b) keeps the dependence in one line. It does not move the roadmap in the merge order.
3. **Unrefereed, machine-written sources; nothing built.**
   - T1 statuses are complete as written. T2 statuses rest on the library's proofs, read as far as the filing says.
   - Whether the declarations named are free of `sorry` and of extra axioms was not checked.
4. **Additions to main.** A1–A3 change CATZeroSpaces. The package must deliver them as units under the board's rules for additions.
   - A3's finite case repeats, as a route step, the statement ContinuousRankLatticesAndFiltrationsPartII 6.1(a) makes for finite families. It cannot cite it.
   - If a review asks to move A2's real-tree half to ContinuumRandomTrees, the curvature half still stays in CATZeroSpaces.
5. **Names.**
   - "Modular price" means two things in the tree (C3), and "flat" three in this part (C2). Unless the README separates them, consumers will mix them up.
   - Consumers already cite "S has modular prices" by the filed ids §§4(b), 5, 12(a), 12(b). Renumbering needs the table of the Numbering section.
6. **Suggested.lean.**
   - The acceptance test needs layouts on a set of sites, rational tensors, mixtures and ⪯, and prices at a width for the trivial absolute value of ℚ. The prices, with laws (1)–(5), must be restated in the file, because a roadmap file cannot import another roadmap's. It also needs the tripod, groves, the star scene's distance D and modular tables.
   - The lightest acceptance set: F7(ii) and F6(ii) (Layer 1 alone), F2(b) and F1 (which need the price laws), and F4.
   - No sorry'd data, no `set_option`, no OAI26lib name (C8).
   - Elaboration time of the price laws and of finitely supported ℓ² distances is the main risk.
7. **What the manuscript claims beyond the library.** Theorem 3.43 covers stars with any number of rays, a functional on the whole product with laws, Gaussian width and convexity conclusions, and number fields. None of it is a target here (G4, G5). The design must state those claims only as "the manuscript states" and must not let them into a final target.
