<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37120#issuecomment-7802013169 -->
Red team round 1 pass a (claude) of c5ce692

Verdict: needs_changes

**Source independence:** 23 passages compared with 5 sources (18 module headers and statements of OAI26lib, ATG Definition 5.1 and Lemma 5.2 with its proof, ACT Theorem A.1, OAI26 Theorem 1.1, FritzVS2 Theorem 2.4); 2 follow the source's wording (R01), 21 share none; largest share OAI26lib, a locator in each of the 29 sections (29 of 37 locator lines); contents compared with the folder tree of OAI26lib: independent. Layers 3–7 each draw on one folder (ABC, Beal, Tensor/Tropical, Tensor/WireGeometry, Tensor/Robust), but the order is the roadmap's own and runs against the library's import order (the library builds Tensor, then Schanuel, then ExtendedRiemannHypothesis/Price, then ABC and Beal; the roadmap puts the conditional implications of Layers 1–4 first and the existence statements last, as the needs lines 9.2 → 2.1, 2.2, 3.1, 3.3, 4.3 and 9.0 → 8.4 → 8.3 → 7.2, 8.2 → 8.1 force).

**Research link:** The headline targets are stated in OpenAI's 2026 manuscripts OAI26, ATG and ACT and proved in the Lean library OAI26lib, all unrefereed; they extend Strassen's asymptotic spectrum of tensors (AsymptoticSpectra 1.2). Fritz (2021), Theorem 2.4, is the one published analogue, for the duality 5.2. This rests on the README's sources, which I read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two proof outlines follow the module commentary of OAI26lib clause by clause, with words exchanged

   The roadmap is published under the project's licence, so a route may take a proof idea from a source but not the source's way of telling it. Two routes track the prose header of the library module they cite, in the same order and with the same vocabulary.

   In step 4 of the route of 6.2 (line 589) the four sentences run parallel to the header comment of WireGeometry/Kirsz.lean (OAI26lib, that module, lines 15–22 of its text): one more point; the feasible positions form a closed set (the four words "form a closed set" are shared); an active constraint is moved towards its site along a geodesic by CAT(0) comparison; at the position nearest to the target one concludes. In steps 1 and 2 of the route of 7.1 (lines 632–633) the sentences run parallel to the header comment of Robust/Grid.lean (lines 23–38 of its text): the quoted phrase "up minus down" at each step (lines 25–26 there), "determine the face variables uniquely" (five consecutive words, line 31), "in any abelian group" (line 32), and the closing clause on a difference of two inputs that is "ideal" (lines 37–38), a word the library defines and the README does not.

   I compared 23 passages in all (list under Source independence); the other 21 are the roadmap's own.

   The smallest repair is to write the two passages again from the mathematics. Drafts, to be checked by the author against the modules:

   - 6.2, step 4: "*(b)* Add the points of J outside f(I) one at a time; let j be the next one, and absorb s into p. Consider the pairs (x, e) of a point x of E and an extension e of d to I ⊔ {∗} satisfying C, with e(∗, a) ≤ ‖x − p(f(a))‖ for every a ∈ I. One exists: x = p(f(a₀)) and e the pull-back of d that puts ∗ on a₀. The pairs with x in a closed ball form a compact set, since C is closed and the values of e are bounded there; take one with ‖x − p(j)‖ least. Call a ∈ I tight when its inequality is an equality. For a tight a, inserting a point on the segment from ∗ to a (C allows insertion) and applying the comparison inequality of step 1 gives a pair whose point lies on the segment from x to p(f(a)). By the choice of x no point of that segment is nearer to p(j) than x, and in an inner product space this means that the distance to p(f(a)) does not decrease when x moves along the segment towards p(j). The inequalities at the other sites are strict and survive a small move. So x can be moved towards p(j) with the same e, unless x = p(j)."
   - 7.1, steps 1–2: "1. *One label.* Take the R² upward triangles of an R-by-R parallelogram of the triangular lattice, scaled by 1/R, and the downward triangles that share a side with one of them. Each triangle carries a variable in a fixed abelian group, and each lattice line through sides of upward triangles carries one value, its signal. The constraint at a side is: the variable of the upward triangle minus that of the downward triangle across the side is the signal of the line through it. 2. *Integration.* The graph whose vertices are these triangles and whose edges are these sides is connected. So for given signals there is at most one solution with a prescribed value at one triangle, in every abelian group, and the grid is arranged so that every choice of signals has one. The constraints are additive, so two solutions with the same signals and the same pinned value are equal."

One finding (R01, wording of two proof outlines against the source's own commentary), four small corrections, three format notes, three questions. No stated result was found false: every Lean statement and every README target survived the instances tried below, the restated supplier definitions agree with the suppliers' files, and every cited supplier section exists and states what is used.

## C01 — The outlines of 6.2 and 7.1 use terms that the roadmap never defines

An implementer who reads steps 1–3 of the route of 6.2 (lines 586–588) meets "tight configurations", "sector", "acute", "the ℓ¹ sector", "no plane is present" and "tightening a configuration (scaling and gluing two sectors)"; step 2 of 7.1 (line 633) has "a difference of two inputs that is ideal". None is standard and none is defined here; they are the working vocabulary of WireGeometry/Comparison.lean and Robust/Grid.lean. The Route detail lines say that these steps are theorems of the library, so no stated result depends on the words, but the outline cannot be followed as written. Define each term in a clause where it first occurs (a sector as the set of geodesics from one point between two of them, say, if that is what is meant), or replace it by what it stands for.

## C02 — The summary says every route is written here, while six sections give an outline and name the library for the remaining steps

The fourth paragraph of the introduction (line 12) says "Every route is written here except those of the five inputs of the failure of the crossing rule". The Route detail lines of 3.1, 6.2, 7.1, 7.2, 8.3(b) and 9.0 say otherwise, and correctly: "the outline is written here", with the gluing, amplification, comparison, cost-accounting or device steps "theorems of" a named module. The Conventions paragraph "Sources and route detail" (line 38) has the accurate wording. In the introduction, say that every statement has a route here, in full or in outline as its Route detail line says.

## C03 — Step 3 of 2.3 attributes Σ_(w|v) n_w = n_v to GlobalNumberFields Layer 0, which does not state it

GlobalNumberFields Layer 0 states the functoriality of the local absolute values under a finite extension, with local degrees in the exponents; the sum of the local weights over the places above v is not among its items. The identity is in the route of ArithmeticTensorPrices 2.2 (from the local extension formula of SubspaceTheorem 0.2), and 2.2 is already on the needs line of 2.3. In step 3 (line 188) cite ArithmeticTensorPrices 2.2 for the identity; the contract line for GlobalNumberFields can keep what Layer 0 does supply.

## C04 — 5.4(a) is stated for every nonempty finite S, but ⪯₂ and modular functionals exist only on at least two parties

ArithmeticTensorPrices 4.1 defines ⪯₂ on a finite type with at least two parties, and 5.1 here keeps that hypothesis. 5.4 opens "let S be a nonempty finite set of sites", so for a single site clause (a) speaks of a modular functional on a set where ⪯₂ is not defined. The uses of (a) (8.2(b), with at least two points, and step 6 of 5.4, on four sites) are unaffected. Add "with at least two sites" to clause (a) (line 497).

## N01 — Two lines of the supplier contracts do not match the text

`riesz_extension` is listed under Mathlib (line 1003) and used nowhere; SpectralPointsOfPlacedTensors 1.1 and 1.3, which the Conventions cite for the grouping of legs and for placed tensors, are missing from that roadmap's contract line (line 1026).

## N02 — The reason given for leaving 9.2(c) out of the Lean file is the reason for 9.2(b)

The "Lean:" sentence of 9.2 (line 896) refers to the Conventions for both (b) and (c); the Conventions explain only (b) (residue recovery). The first sentence of (c) is statable: it is the conclusion of `exists_isGeometricPrice_forall_productFormulaAt` with its hypothesis supplied by 9.2(a), 2.1 and 2.2. One clause saying that (c) is a corollary of those stated theorems would do.

## N03 — `exists_isGeometricPrice_forall_productFormulaAt` quantifies over number fields in `Type` only

The conclusion reads `∀ (K : Type) [Field K] [NumberField K] (ι : K →+* A)`, while `ProductFormulaAt` and the other theorems take `K : Type*`. Nothing is false; a line in the docstring, or `Type*` with a universe variable, would make the generality the README's.

## Questions for the author

- 7.1, Check "Lines" (line 642). I read the grid as the R² upward triangles (i, j), 0 ≤ i, j < R. Their sides then lie on R + R lines in two directions and on the 2R − 1 lines i + j = const in the third, split by the Check into lengths summing to R(R + 1)/2 and R(R − 1)/2: that is 4R − 1 nonempty lines (three for R = 1), not 4R. Is one empty line counted, or is the grid a different one? The text does not fix the geometry, so I could not decide.
- 8.4, step 4 (line 796): "integer entries of absolute value at most 2^(4n)". The asymptotic span gives words over a finite set of restrictions of products; where does the bound 4n on the entries come from (restrictions by 0/1 matrices, as step 3 says for the change of field)? I could not open TensorPrice/Square.lean to check.
- 9.0, step 2 (line 845): "A tight profile has overhead V₁(s) on every finite s (library: Profile.Tight.overhead)". Flat/Upgrade.lean could not be fetched as a file. If its proof passes through the half-perimeter widths, the triangle bound and the five-law characterisation of SpectralPointsOfPlacedTensors (6.5, 7.4, 8.3), the needs line of 9.0 should list them; it lists only 1.2, 1.4, 6.1 and 8.1.

## Verified sound

Counts: 54 declarations of `Suggested.lean` read (15 theorems, 39 definitions and structures); 29 README sections read line by line (1.1–9.3, with the Conventions, scope and contracts); 9 locators into the three manuscripts and FritzVS2 verified, and some 70 declaration names found in the 39 OAI26lib modules opened; 63 of the README's 66 Checks evaluated (not evaluated: the two computational Checks of 7.1 beyond their counts, and the remark "Why only algebraic A" of 2.4); 47 needs-line citations and 9 inline citations of other roadmaps resolved.

**Restated supplier definitions.** I compared the text of every restated definition with its owner: 15 of ArithmeticTensorPrices (`IsNonzero`, `pad`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality`, `IsSample`, `IsPClose`, `IsDyadic`, `IsDyadicOfHeight`) are identical character for character, and `DyadicLE` differs only in where its binders stand; of SpectralPointsOfPlacedTensors (open head 4b144f0), `pad`, `HasExactSupply`, `HasShortSupply`, `upperPrice`, `PriceSystem`, `HasCheapResolutions` are identical, and `IsNonzero`, `label`, `firstIntrinsicVolume`, `IsPrice`, `PriceSystem.sharedBitPrice` differ only in binders or the name of the index type. No fully qualified name is shared (the namespaces differ).

**Elaborated signatures.** No Lean was run in this pass (it is read-only). I compared the elaborated type of each of the 54 declarations with its README statement. Six declarations lose section binders their types do not mention (`pad`, `moveSites`: `[Field K]`; `archNorm`, `HasArchObstruction`: `[NumberField K]`; `IsZeroOne`, `IsWireMetricClass.dist_mem`: `[Fintype J] [DecidableEq J]`); in each case the binder is not a hypothesis of the README statement, and `dist_mem` carries its own `[Finite J] [Nonempty J]`. Nothing changed.

**Headline theorems.** The four headline groups of the introduction are stated: 2.1, 2.2, 2.3(a), 2.4(a); 6.1, 6.2(a); 5.2, 8.1, 8.2(a); 9.1, 9.2(a) with 3.1, 9.3(b), 9.3(c). The module docstring names what is not statable (1.1, 1.2(b), 3.3 and with it the whole of 9.2(b), 8.4(d)) and why (no grouping of legs at the pins; I confirmed that the pinned Tau Ceti has only `LinearAlgebra/CoordTensor/Basic.lean` and `BorderRank.lean`, with no grouping). No declaration is padding: none follows from a pinned lemma, restates a definition or mirrors a Check.

**Pinned declarations.** Found at the pins with the stated files: `exists_extension_of_le_sublinear`, `riesz_extension`, `InnerProductSpace.ofNorm`, `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue`, `TauCeti.CoordTensor`, `restrictLE`, `tensorRank`, `TauCeti.asymptoticSpectrum`, `TauCeti.softMaximum`, `Matrix.kroneckerPi`, `TauCeti.GlobalNumberFields.Place`, `normAbs`, `TauCeti.intrinsicVolume`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. `normAbs` at a finite place is the [K : ℚ]-th root of the v-adic absolute value, so `localWeight v = −log_p normAbs v p = e f/[K : ℚ] = n_v`. `intrinsicVolume j` is 0 for j above the dimension, so `firstIntrinsicVolume` is 0 on the empty set and on a point, as `IsLocalPrice.width_singleton` and 9.3(b) need.

**Dependency check.** Output of the prescribed command:

```
depcheck: 38 roadmaps, 144 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. ArithmeticTensorPrices, AsymptoticSpectra, CATZeroSpaces, SubspaceTheorem and ContinuumRandomTrees are on main, GlobalNumberFields is completed, and SpectralPointsOfPlacedTensors is an open new roadmap earlier in the merge order. The package adds nothing to a supplier and states no gap.

**Ownership.** The ten items that ArithmeticTensorPrices says are treated here are each treated in the section the scope paragraph names, and the one deviation (modular functionals in place of modular prices) is stated. SpectralPointsOfPlacedTensors lists insertion, convexity along segments, the shifted crossing decomposition and the tensor-free metric theorem as owned by no roadmap; 6.1 and 6.2 take the last three, and the scope section says so. No other open roadmap or roadmap on main states the objects of Layers 1–9 (searched by object: joint convexity of prices, crossing inequality, trajectory functionals, dual-test prices, profiles, block obstruction, residue recovery).

### Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 | yes, main | yes | heading and statement opened |
| 1.1 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes, open head 4b144f0 | yes | heading and statement opened |
| 1.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2(c) | yes, main | yes | heading and statement opened |
| 1.3 | ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2 | yes, main | yes | heading and statement opened |
| 2.1 | ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes, main | yes | 2.3 small scalars, 2.5 covering, 9.2(a) sum bound, 11.1 predicates opened |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.4 | yes, open head 4b144f0 | yes | heading and statement opened |
| 2.2 | ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1 | yes, main | yes | heading and statement opened |
| 2.3 | ArithmeticTensorPrices 2.1, 2.2, 12.1 | yes, main | yes | heading and statement opened |
| 2.3 | SubspaceTheorem 0.1 | yes, main | yes | 0.1 classifies the absolute values above a place |
| 2.3 | GlobalNumberFields Layer 0 | yes, main (Completed) | partly | Layer 0 gives the functoriality of local absolute values with local degrees; the sum Σ_(w|v) n_w = n_v that step 3 quotes is in the route of ArithmeticTensorPrices 2.2 (see C03) |
| 2.4 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1 | yes, main | yes | heading and statement opened |
| 2.4 | AsymptoticSpectra 3.1 | yes, main | yes | 3.1 defines `tensorRank` |
| 3.1 | ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1 | yes, main | yes | heading and statement opened |
| 3.2 | ArithmeticTensorPrices 8.5, 9.2 | yes, main | yes | heading and statement opened |
| 3.2 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes, open head 4b144f0 | yes | heading and statement opened |
| 3.3 | ArithmeticTensorPrices 8.3, 9.1, 9.2, 12.1, 12.3 | yes, main | yes | 12.3 opened: its hypothesis is the product formula at one T for every finite s, which 12.1 at the identity gives |
| 4.2 | ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2 | yes, main | yes | heading and statement opened |
| 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.2, 12.1 | yes, main | yes | heading and statement opened |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | yes, main | yes | heading and statement opened |
| 5.1 | SpectralPointsOfPlacedTensors 1.4 | yes, open head 4b144f0 | yes | heading and statement opened |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | yes, main | yes | heading and statement opened |
| 5.2 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2 | yes, open head 4b144f0 | yes | 2.2 and step 2 of 9.2 opened; 9.1 exact resolution |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 | yes, main | yes | heading and statement opened |
| 5.3 | AsymptoticSpectra 1.2, 3.1 | yes, main | yes | 1.2 duality, 3.1 coordinate tensors and restriction |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1, 5.1 | yes, main | yes | heading and statement opened |
| 5.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 9.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 6.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes, main | yes | 1.1 CN inequality, 2.1 Busemann convexity, 6.2 parallelogram identity; all three opened |
| 7.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5 | yes, open head 4b144f0 | yes | heading and statement opened |
| 7.1 | ArithmeticTensorPrices 3.1 | yes, main | yes | heading and statement opened |
| 7.2 | SpectralPointsOfPlacedTensors 6.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 7.2 | ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes, main | yes | 3.3(a) opened and recomputed in the Check; 7.1 and 7.3 opened |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3 | yes, main | yes | heading and statement opened |
| 8.1 | SpectralPointsOfPlacedTensors 9.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | yes, main | yes | heading and statement opened |
| 8.2 | SpectralPointsOfPlacedTensors 6.1 | yes, open head 4b144f0 | yes | 6.1: the upper price is defined on nonzero tensors and is ≥ 0 |
| 8.3 | SpectralPointsOfPlacedTensors 3.1, 6.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 8.3 | ArithmeticTensorPrices 1.1–1.5 | yes, main | yes | heading and statement opened |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1 | yes, main | yes | heading and statement opened |
| 8.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 9.0 | ArithmeticTensorPrices 2.1–2.5, 8.1, 8.3–8.5 | yes, main | yes | heading and statement opened |
| 9.0 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes, open head 4b144f0 | yes | heading and statement opened |
| 9.1 | ArithmeticTensorPrices 2.1, 8.5 | yes, main | yes | heading and statement opened |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | yes, main | yes | heading and statement opened |
| 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2 | yes, open head 4b144f0 | yes | heading and statement opened |
| 9.3 | ArithmeticTensorPrices 9.3 | yes, main | yes | 9.3(b)–(d) opened: price system, V₁, no cheap resolutions |

### Lean declarations: context and instances

Theorems first; the definitions follow, grouped. "ATP" is ArithmeticTensorPrices, "SPPT" SpectralPointsOfPlacedTensors.

| declaration | section, variables and instances in scope | README | instances tried and values on each side | result |
|---|---|---|---|---|
| `IsLocalPrice.map_addRight` | no section; own binders: field A, real normed E, `[DecidableEq E]`, v, W, `hW`, `hF`, c, S, T | 1.2(a) | wire E_ab(q): both sides W({a+c, b+c})·log₂ q = ‖a − b‖·log₂ q; c = 0: identical; label on three sites: forces W(S + c) = W(S), which the route gives (collapse to one point costs e_v(T) ≤ F(T; x)); cut price across {p₁ < 0}, a = (−1, 0), b = (1, 0), c = (2, 0): g against 0, and its width is g or 0 on pairs, never the norm on all of them, so `hW` excludes it | true as typed; no change |
| `IsLocalPrice.heightInequality_of_hasArchObstruction` | section Predicates: number field K, X, `[DecidableEq X]`; own `[DecidableEq K]`, α, γ > 0 | 2.1 | S = ∅, T = 3 over ℚ, s = {3}: only Z = 0 qualifies for k ≥ 1, needs β₃ ≥ −log₂ 3 = −1.585; conclusion β₃ + 1.585 ≥ 0, equality at the threshold; s = ∅: arch(T) ≥ 0 for integral T; rates: the obstruction at (α, γ) at T^⊗k gives it at (α/k, γ/k) at T, so the hypothesis does not depend on the pair | true; no change |
| `IsGeometricPrice.productFormulaAt` | section ProductFormula: number field K; own `[DecidableEq K]`, `hhgt`, `hup` over ℤ-tensors cast to K and to ℂ | 2.2 | one point, T = 30 over ℚ: samples give log₂|30|_p, sum over {2, 3, 5} is −4.907, arch = +4.907, total 0; `upperPrice` is `sInf` of a set that is nonempty for every nonzero tensor (star of wires from one site), so the junk value 0 never enters `hup`; wire of length 3, q = 4: H = 6 = UP | true; no change |
| `ProductFormulaAt.comp` | same section; own A, F number field, ι, κ | 2.3(a) | ℚ ⊂ ℚ(i): weights above 5, 3, 2 are (1/2, 1/2), 1, 1, each summing to n_v = 1; exponents: t/n_w of `normAbs` on F and t/n_v on K both give |·|^t; keeping the best place above v loses nothing since every term is ≤ 0 | true; no change |
| `exists_isGeometricPrice_forall_productFormulaAt` | section Limits, no variables; hypothesis over `K : Subfield ℂ` with i ∈ K | 2.4(a) | A = ℚ: number fields in A are ℚ alone, H_ℚ is the restriction of the price of ℚ(i); bound used for the ultralimit on Δ_S(q), three points: 0 ≤ H_F ≤ V₁(S)·log₂ q | true; N03 on the universe |
| `IsGeometricPrice.placewise_choice` | section PlacewiseChoice: number field K; own `[DecidableEq K]`, β on `Place K` with finite support | 3.1 | ζ = 1, h = 16: #X ≤ e² = 7.389; one point: either some Y_v ≠ 0 and 0 ≤ p + 300/ζ, or all Y_v = 0 and the product formula gives 0 ≤ −8, so T = 0 and the left side is ⊥; a dimension 0: `Real.log 0 = 0`, T = 0, left side ⊥; library statement opened (`Menu`, `menu (ho : ArchOnly H)`): constants 16, 1/8, 10, 1/2, 300 agree | true; no change |
| `dyadicLE_iff_forall_isModularFunctional` | section Comparison: J finite, `[DecidableEq J]`; own `hJ`, 0/1 and nonzero hypotheses | 5.2 | X = I₂, Y = ⟨1⟩ on two parties: flattening rank gives 1 > 0 on the right, and ⪯₂ fails on the left; X = ⟨1⟩: left holds by restriction to an entry 1, right holds since φ(⟨1⟩) = 0 ≤ φ(Y); abstract form on ℕ and on ℕ² with componentwise max: tropical prices are the two coordinates, and x = (1, 0), y = (0, 1) is separated by the first | consistent both ways; no change |
| `IsPrice.isBusemannConvex_and_crossingInequality` | section WireGeometry: field K, J finite; own `hJ` | 6.1 | d(a, a) = H(all-ones vector) = 0; cut pseudometric: Busemann vacuous for 0 < t < 1 unless d(a, b) = 0, crossing: both bounds fail only if δ < 2tu and δ > 2tu at once; Euclidean plane: random search over 8 points, t, u, δ (60 starts × 6000 steps): least relative slack 0.000; ℓ¹, ℓ^1.5, ℓ³, ℓ⁴, ℓ^∞ planes: violated, slack −0.144, −0.010, −0.013, −0.043, −0.145 | consistent with 9.3(b) and with 6.2(a); no change |
| `IsWireMetricClass.dist_mem` | same section; C on `Type`, own `[Finite J] [Nonempty J]` | 6.2(a) | finite subsets of a strictly convex ℓ^p plane, p ≠ 2: closed, pull-back and scaling stable, insertion by affine points, Busemann convex, not tree-like, but excluded by the crossing law (previous row), as the theorem needs; cut pseudometrics: tree-like, hypothesis fails; library form `MetricResults.plane` opened: same statement | no counterexample; no change |
| `not_crossingRule` | section FourParties, no variables | 8.1 | D = 1: 2^w terms, C = 1, so the failure needs D ≥ 2; fixed w: one term of height A(4^w − 1), so C before w; Gaussian against integer errors: the sum of the terms is real, so real parts give the library's integer form; library `CrossingRule`, `NoCrossing.assemblyStep` opened | statement is the negation of ATP 5.1; truth rests on (a)–(e), see Not verifiable |
| `exists_isModularFunctional_not_treeLike` | same | 8.2(a) | a violation needs four distinct points (with x = y the inequality is the triangle inequality), so one pairing suffices after relabelling; cut functional A = {1, 2}: sums 2, 0, 2, no violation | true given 8.1 and 5.3(a) |
| `exists_isGeometricPrice_hasHeightProperty` | section HeightProperty: number field K; σ : K →+* ℂ | 9.1 | one point, T = x: conditions give Σ log₂|τ(x)| ≤ Σ a_τ and |N(x)| ≥ 2^(−b[K:ℚ]), so Σ(a_τ + b) ≥ 0; T = 2 over ℚ: a = 1, b = −1 is the boundary, sum 0, not < 0; "integral above 2" against "some odd d": the norm of the denominator ideal is odd; library `Height` opened: same quantifiers | true at the instances; no change |
| `exists_isGeometricPrice_hasArchObstruction` | same; own `[DecidableEq K]` | 9.2(a) | a_τ = −α, b = 0, δ = γ: Σ = −α[K:ℚ] < 0; second condition with E = T^⊗n, k = 0; I₂ at distance 1: rank Z ≤ 2^(n(1−γ)) against ‖I − Z‖ ≤ 2^(−αn) fails at n = 1; ((1, 1), (1, 2)): σ₂ = 0.382, rank-one approximation allowed at n = 1 for α ≤ 1.39, fails for large n; W-tensor: forces H(V) ≤ V₁ of the three points | consistent; no change |
| `exists_priceSystem_sharedBitPrice_eq` | section PriceSystems, own A, `[CharZero A]` | 9.3(b) | S = ∅ and a point: 0 = 0; two points: dist = V₁; unit square: V₁ = 2, wire pseudometric of the spectral point is half the distance, √2 > 1 | true given 9.1, 2.4(b) |
| `not_hasCheapResolutions` | same | 9.3(c) | D = 1 has resolutions (2^w terms), so the failure is at some D ≥ 2; follows from the previous row by ATP 9.3(d), not from a pinned lemma | true given 9.3(b) |
| carriers (`IsNonzero`, `label`, `pad`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`) | section Carriers: field K, X, `[DecidableEq X]` | Conventions | identical to the owners' text; soft₁(0, 0) = 1, empty family ⊥, one entry c gives c; m = 0 in `map_sum`: ⊥ = ⊥ | agree with suppliers |
| `moveSites` | same | Conventions | e = identity: same dimensions and coordinates; new here, used by 1.2(a) and `map_dilate` | sound |
| `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality` | section Predicates | ATP 11.1 | identical to the owner's text; k = 0 in the obstruction: E = 1, Z = 0 always decomposes, harmless | agree |
| `firstIntrinsicVolume`, `IsGeometricPrice`, `HasExactSupply`, `HasShortSupply`, `upperPrice` | section GeometricPrices | ATP 8.5, SPPT 6.1, 8.1 | dilation by a: wire value a·‖a − b‖·log₂ q on both sides; ⊥ maps to ⊥ | agree |
| `localWeight`, `IsSample`, `ProductFormulaAt` | section ProductFormula | ATP 12.1 | ℚ(i): localWeight above 5 is −log₅ 5^(−1/2) = 1/2; values at ιT are finite, so `unbotD 0` is not a junk value | agree with ATP 12.1 |
| `IsPClose`, `IsDyadic`, `IsDyadicOfHeight`, `DyadicLE`, `IsZeroOne`, `IsModularFunctional` | section Comparison | ATP 3.1, 4.1; 5.2 | a modular price of ATP 4.2 restricted to 0/1 tensors satisfies both fields | agree |
| `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsTreeLike`, `IsPrice`, `IsWireMetricClass` | section WireGeometry | 6.1, 6.2 | unit square, ℓ¹, t = 1, u = 2, δ = 0: 6 > 5.236 fails; Euclidean: 4.243 ≤ 5.236 | the definitions separate the two |
| `crossingTensor`, `squareTensor`, `CrossingRule` | section FourParties | ATP 5.1 | dimensions 2^w at each party; wires 0–1, 2–3 carry u bits and 1–2, 3–0 carry v bits, as the contraction of four tables; `w / D` is the floor | agree with ATP 5.1 |
| `HasHeightProperty` | section HeightProperty | 9.0, 9.1 | see the theorem row | agrees |
| `PriceSystem`, `PriceSystem.sharedBitPrice`, `HasCheapResolutions` | section PriceSystems | SPPT 5.1, 9.2 | identical to the owner's text | agree |

### README targets: instances and values

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1 joint convexity | wires at x, y of the Check, t = 1/2; t = 0, 1; cut price | 0.707 ≤ 1; hypothesis forces zero width; for a cut price the hypothesis forces x_i, y_i, z_i on one side | holds | none |
| 1.2(b) subadditivity | wire, the Check | 1.414 ≤ 2 | holds | none |
| 1.3 residue prices | diag(1, 3) at v = 3; diag(1, 4); j onto 𝔽₂ | rates 0.415, 0.152, 0.0177 → 0; rate 1; −1.585/a → −∞ with j(3) ≠ 0 | holds; the hypothesis on j is needed | none |
| 2.3(b) | ker ρ maximal since O_K is not a field; sample at t = 1 | u(ι r) = \|r\|_𝔭, < 1 exactly on 𝔭 | 1.3 applies | none |
| 2.4(b) | finitely generated subfields embed in ℂ | bounds of step 2 hold for H∘σ_F | holds | none |
| 3.2 one-sided prices | all pairs; {T = 0 or b ≥ 0}; {T = 0 or b ≥ 1} | first two satisfy every axiom, the third fails at the scalar 1; wire of length 3, q = 4: 4.159 nats | Checks correct; library `UpperPrice`, `HasMid` opened | none |
| 3.3 residue recovery | w = 2, D = 2, p = 101, q = 100; t = 4 against t = 1; ramification | −18.461 + 18.421 = −0.040 < 0; +13.806 at t = 1; t/e(v) ≥ wD since e(v) ≤ [K:ℚ] | route consistent with library `Recovers` | none |
| 4.1 minimax for means | Ω = {1, 2}, 𝒮 = ℕ·(1, −1); with (−1, −1) added | point mass at 1; third hypothesis fails | holds; p finite since sup(f + c) ≥ inf f | none |
| 4.2 Gauss extension | monomial X^d·U; two monomials | P(U) = P(T) + d·w; bound V₁(S)·ln 2 | holds | none |
| 4.3 mean formula | one point; ℚ̄, v₀ = 2 | product formula; 2^(−t) → 1 | holds | none |
| 5.1 | Y = 0; order of choices; small-k blocks | flattening rank of X ≤ 0; c′ after C; z·u·m^k = z + z·2^N·j with 2^(kb)·z integral | route sound at these steps | none |
| 5.2 (i) | ℕ with +, max; ℕ² | x = 3, y = 2: λ = 1; 2mj ≤ 3mj + j | holds | none |
| 5.3 | counts in steps 2 and 3 | K₀^r(2(k+1))^(mr)·2^(km) ≤ 2^⌊w/D⌋ for large r; (k+1)^m·2^(εm) ≤ 2^(km/(2D)); cm ≥ Aw | holds | none |
| 5.4 | insertion at t = 1/4, d = 2; sum constant | 1/2 + 3/2 = 2; 3, 3, 4 | holds; C04 on one site | C04 |
| 6.1 Checks | ℓ¹ and Euclidean square; the sweep | 6 > 5.236; 4.243 ≤ 5.236; least slack 0.2929 recomputed | correct | none |
| 6.2 Checks | cut class; Kirszbraun on a line | closed (0 is a pull-back along a constant map), no midpoint; 1/2 + 1/2 ≥ 1 | correct | none |
| 7.1 Checks | counts for R = 1..6 | equations 3, 12, 27, 48, 75, 108; unknowns 3, 11, 23, 39, 59, 83; full column rank is connectivity of the adjacency graph of the triangles, which holds for every R | counts correct; line count: question | question |
| 7.2 | w = 0; wire with q = 2, u = v = g = ℓ = 1 | 1 is not within 2^(−n) of 2^(vn)ℤ; n = 1: 0.639 against 1; n = 2: 1.910 against 1 | correct; ATP 3.3(a) recomputed; library `RobustPrice`, `BlockDiscount` opened | none |
| 8.1 route | nearness; scales | 1/4 + 1/4 = 1/2, \|1 − 2z\| ≥ 1; f = 10^5000, T large | assembly correct; library `diagonal_impossible` is the same argument | none |
| 8.2 | δ ≤ cost; integer errors | an entry 1 is not P-close to 0 for P ≥ 1; real part of a product of m blocks: 2^(m−1) words | holds | none |
| 8.3(b) | θ = 1.5·10⁻⁶; B = 100, h = g | 0.4899 ≤ 0.5; 2^(10⁸n) | correct; library `Multiplicity.exists_sep` opened: same hypotheses | none |
| 8.4 | rectangle 3 by 4; short elements | sums 10, 8, 6; 8.875n ≤ 9n; 396 < 400; format bound 12n ≤ 28n for D | margins correct | question on 2^(4n) |
| 9.0 | three corners; conic on a wire; units | 1.707 between 1.414 and 2; 3.606 ≤ 5; rescaling keeps the sign | correct; library `Profile`, `Tight`, `Conic` opened | none |
| 9.1 generality | L = K(i) | Σ_ρ(a′_ρ + b) = 2·Σ_σ(a_σ + b) | the descent to K is correct | none |
| 9.2 Check | W-tensor | ‖V‖ = 1.732, ‖U_ε‖ ≤ 2.415 for ε ≤ 1/4, error ≤ kn·ε·4^(kn) | correct | none |
| 9.3 Checks | unit square | 1.414 > 1; 1.707 | correct | none |

## Not verifiable

- The truth of the inputs (a)–(e) of 8.1, and of the steps that the Route detail lines of 3.1, 6.2, 7.1, 7.2, 8.3(b), 8.4 and 9.0 leave to OAI26lib. I opened the modules that state them and the assembly (Diagonal/Final.lean, ExtendedRiemannHypothesis/Price/TensorHeight.lean) and found the statements and the named declarations as the README gives them; I did not build the library, so whether it is free of `sorry` and of added axioms at commit d8a83e9 is not checked here.
- The definitions of 8.1 against their modules, beyond Scale.lean, Host.lean, PatchCrossing.lean, PatchSpec.lean (the statement of the patch rule only), GrammarSpec.lean and Final.lean, which agree with the README (scale constants, `Host.Fast`, `HostDiagonal`, `PhaseA`, `Compression`, `HasCompression`). Soups, derivability, kits and the disk condition (SoupFast.lean, DSL.lean, GrammarKnit.lean, Disk.lean) were not opened.
- Flat/Upgrade.lean (`Profile.Tight.overhead`, used in step 2 of 9.0) could not be fetched as a file.
- Of the cited OAI26lib modules, 39 were opened; the others (among them Tangent.lean, Limit.lean, Envelope/Relay.lean, Beal/Gauss/Extend.lean and MeanFormula.lean, Tropical/Trajectory.lean and Laws.lean, Robust/Final.lean, TensorPrice/Square.lean, the Cube modules) are cited by name only in this pass.
- The rank computations of the Check of 7.1 as computations; I verified the counts and that the rank claim is the connectivity of a graph.

Source independence: 23 passages compared with 5 sources (18 module headers and statements of OAI26lib, ATG Definition 5.1 and Lemma 5.2 with its proof, ACT Theorem A.1, OAI26 Theorem 1.1, FritzVS2 Theorem 2.4); 2 follow the source's wording (R01), 21 share none; largest share OAI26lib, a locator in each of the 29 sections (29 of 37 locator lines); contents compared with the folder tree of OAI26lib: independent. Layers 3–7 each draw on one folder (ABC, Beal, Tensor/Tropical, Tensor/WireGeometry, Tensor/Robust), but the order is the roadmap's own and runs against the library's import order (the library builds Tensor, then Schanuel, then ExtendedRiemannHypothesis/Price, then ABC and Beal; the roadmap puts the conditional implications of Layers 1–4 first and the existence statements last, as the needs lines 9.2 → 2.1, 2.2, 3.1, 3.3, 4.3 and 9.0 → 8.4 → 8.3 → 7.2, 8.2 → 8.1 force).

Research link: The headline targets are stated in OpenAI's 2026 manuscripts OAI26, ATG and ACT and proved in the Lean library OAI26lib, all unrefereed; they extend Strassen's asymptotic spectrum of tensors (AsymptoticSpectra 1.2). Fritz (2021), Theorem 2.4, is the one published analogue, for the duality 5.2. This rests on the README's sources, which I read.

## Source issues

- none

## For the human reviewers

- Scope: every source a statement rests on is unrefereed and by OpenAI: OAI26lib (machine-written Lean, commit d8a83e9) and three 2026 manuscripts. FritzVS2 is a lead only. No refereed source states a headline target.
- Scope: 8.1, on which 8.2–9.3 rest, is proved here only from five inputs (a)–(e) stated with locators into OAI26lib (README lines 697–705); their scale constants (10^5000, 10^1200) are the library's.
- Scope: the cited modules sit in library folders named ExtendedRiemannHypothesis, ABC, Beal and Transcendence/Schanuel; the README states no result about those conjectures.
- Licence: OAI26lib and the manuscripts come from the repository openai/math (Apache-2.0 per `sources.toml`), recorded as an author's page. The sources service does not know the host; the class was asserted, also for the 38 modules I fetched.
- Licence: `SatisfiesCrossingInequality`, `IsWireMetricClass` and `dist_mem` have the shape of `WireLaws.crossing`, `Family` and `MetricResults.plane` of OAI26lib WireGeometry/Defs.lean; `HasHeightProperty` that of ThermalPrice/Height.lean. Names and encodings differ.
- Not tested: whether OAI26lib builds without `sorry` or added axioms; about half of its cited modules, and Flat/Upgrade.lean, were not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5ce69239af36543ea5a372144a002b84b77a1cf", "job": "RT-ArithmeticTensorPricesPartII~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
