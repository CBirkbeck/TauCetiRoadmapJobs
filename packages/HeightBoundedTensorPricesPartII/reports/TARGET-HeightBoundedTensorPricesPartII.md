# TARGET-HeightBoundedTensorPricesPartII: triage report

**Verdict: part-ii.**
- Name: HeightBoundedTensorPricesPartII.
- Base: HeightBoundedTensorPrices.
- Owner: none.

## What I read

- The whole filed text: `packages/HeightBoundedTensorPricesPartII/filed.md`, board issue #46286.
- The base's triage brief and report (`packages/HeightBoundedTensorPrices/target.md`, `reports/TARGET-HeightBoundedTensorPrices.md`) and the base's filed text, at the sections this part cites:
  - Notation;
  - §§4(b), 4(c)–(c5), 4(d)–(e);
  - §§5(a), 5(d), 5(e1).
- The full bodies of the sibling targets #46368 (Part III) and #46404 (Part IV), read-only from the board's job issues and saved in scratch.
- The supplier READMEs at their heads:
  - ArithmeticTensorProductFormula #7719;
  - Parts II #7877, III #7833, V #8409 and X #8408;
  - ArithmeticTensorPricesPartII #6991;
  - SpectralPointsOfPlacedTensors #6836;
  - PlanarPricesInPositiveCharacteristic #7654, and ArithmeticTensorPrices as revised by #7654;
  - on main: ArithmeticTensorPrices, CATZeroSpaces and LowRankRandomizedAndTensorApproximation.
- The manuscript M3 (OAI26RHE) and ten files of OAI26lib, through the sources service (Sources below).

## Consolidation (step 0)

The board's other open targets with the same scope paragraph are the siblings Part III (#46368) and Part IV (#46404). The base (DESIGN-HeightBoundedTensorPrices, #47898) is a design. The four parts are disjoint by object:
- Part I: means, boards, the height condition and the seed, bounds and limits of cold prices, pages and almanacs;
- Part II: scaled spectral prices to the capacity of a tile;
- Part III: growth by a tripod;
- Part IV: (S3)–(S5).

The base brief's Scope already excludes this part and names it as a consumer. Part III cites this part at §2(d), §5, §5(ME), §6(f) and the Notation; Part IV cites it at §1(d). I found these by grepping the issue bodies. So the filed numbering must be kept, and no merge is due.

No other open target or design plans these objects. I compared by object:
- cube tensors and ceilings;
- spots and the multiplicative extension;
- duality on an enlarged set of sites;
- minimal widths, projections onto flats and the cost inequality;
- adjoining an apex;
- the sign inequality;
- scaled spectral prices.

TensorizationAndEdgeCollisions (design) uses "bill" for block systems of lattices, a different object; it is a word clash only. The other designs (flags, ramp states, Gaussian frames, abelian varieties) share no object.

## Planned already? (step 1)

`roadmaps grep -i --readme-only` over the 560 open heads and main gave the following. The phrase hits all lie in unrelated omnibus pull requests, with different meanings.

| pattern | result |
| --- | --- |
| "capacity of a tile", "cube tensor", "minimal widths" | no match |
| "scaled spectral", "sign inequality" | only unrelated hits in omnibus #6810 ("unrescaled spectral norms", random signs) |
| "multiplicative extension" | only algebraic-geometry omnibus pull requests (extensions of group schemes) |
| "TPM/Capacity", "TPM/Resource", "TPM/Tangent", "TPM/Prism", "TPM/Polar", "TPM/Fabric", "TPM/Gaussian" | no match |
| "Star/Capacity/Spot", "Capacity/Cone" | only ArithmeticTensorProductFormulaPartX (#8408), whose 3.5 locates Cone.lean `extend` for its own (iv) |
| "adjoin(ing) an apex", "apex of a pillar" | ArithmeticTensorProductFormulaPartX 3.7 (pillars; different hypothesis) and unrelated topology |
| "Reshetnyak" | CATZeroSpaces 1.3 (CAT(0), with geodesics); ArithmeticTensorProductFormulaPartV (only its contract with that section and the Tau Ceti lemma); lattice roadmaps (ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces) for their own spaces; no statement for price distances or for classes |
| "spot", "ceiling", "cube tensor", "sign vector", "minimal width", "projection onto", in the fetched supplier READMEs | only the polygon "spots" of PlanarPricesInPositiveCharacteristic 2.3 (another notion) |

Item by item, against the closest statements, read where they stand:
- **1.1(c) (widths of a cold price on a convex image).** It is a corollary, not a duplicate. PlanarPricesInPositiveCharacteristic 5.2 states V₁ as the shared-bit price of every price system on a convex C. ArithmeticTensorPrices 9.3(b) turns P∘f on C into such a price system. The filing itself names 5.2 "for comparison". The brief asks the design to route 1.1(c) through these and not re-derive 5.1/5.2's joint convexity through Part I 2.4(c1).
- **1.1(d).** This is exactly ArithmeticTensorProductFormulaPartII 9.2(b) at the trivial absolute value, through its 3.5(v). Keep it as a labelled application, because Part IV cites it.
- **2.3(c) (Reshetnyak for price distances).**
  - CATZeroSpaces 1.3 and Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` need geodesic segments, which price sites lack.
  - ArithmeticTensorProductFormulaPartV 1.2(iii) has only the weaker quadrilateral inequality for classes.
  - So the statement is new.
- **(ME), 3.5(e), 3.6(c) (duality).**
  - ArithmeticTensorProductFormulaPartX 3.5(iv) extends a price at the failure of Hit, through ArithmeticTensorProductFormulaPartIII 8.1. Its route step 1 has the same mechanism, but it states no general extension lemma, and its tensors (a label over f with a payload leg at t) are not cube tensors.
  - ArithmeticTensorPricesPartII 5.2(ii) is an extension principle for tropical prices with joins and a power unit.
  - Neither states (ME) or the duality for cube tensors.
- **2.4 (minimal widths, projection, cost inequality).** No statement found. ArithmeticTensorProductFormulaPartX 3.7 reaches a related lower bound by stationarity and pillars, under different hypotheses.
- **1.2(a), (c).** No statement found. 1.2(b) is an application of SpectralPointsOfPlacedTensors 8.1.

Not a duplicate.

## New roadmap or Part II? (step 2)

The family's base brief names this part as Part II and leaves its contents to it. This part takes Part I's cold prices, Pl_K(S), the radius bound, joint convexity of widths and limits (Part I 2.4, 3.5), and continues in the same direction toward (S2). So the verdict is part-ii on HeightBoundedTensorPrices, even though the base is still a board design. The ProjectionValuedMeasuresOnRankedRingsPartII triage did the same on a board-only base.

## Generality (step 3)

The filed statements stay final targets as filed. Three general statements are added beside them; each route is the filed one.

- **G1, every field.**
  - The filed Checks of §3 and §4 say that their routes use ℚ nowhere.
  - I read §5's route:
    - (ME) uses that Pl_K(T) has no zero divisors (Part I 3.5(e1)), that arrays are sums of scalar multiples of basis vectors, linearity of pure kernels, and ArithmeticTensorProductFormulaPartIII 8.1, which is stated for any commutative monoid;
    - 3.5(b) is filed over any field;
    - 3.5(d) uses ArithmeticTensorProductFormulaPartII 3.4(iii), 3.5(v) and 4.1(a), which are stated over every field (its Conventions: "S is a set of sites and K a field").
  - So the capacity of a tile should hold over every field.
  - The library states `Capacity` with `[CharZero K]` (TPM/Fabric.lean, OAI26lib extraction line 38 of that file) and restricts along `Rat.castHom K` (TPM/Capacity.lean, extraction line 95). That is a choice of the Lean, which works over ℚ in Tangent, Resource and Cone.
  - M3 (3.16) takes a functional over any trivially valued field (OAI26RHE line 8323, p. 162).
  - The design must re-read §5 over K before asserting G1.
- **G2, Reshetnyak and rigidity for every member of a class** (ArithmeticTensorPricesPartII 6.2). The filed route of 2.3(c) uses only:
  - insertion at a fraction, one point at a time, which every class allows;
  - the CN inequality at fractions, ArithmeticTensorProductFormulaPartV 1.2(ii).

  Its natural home, ArithmeticTensorProductFormulaPartV 1.2 (tools of a class), stops at the quadrilateral inequality, so the general statement is an own-section gap record here.
- **G3, every dimension n and all sizes (a, b).**
  - The route of 1.2(c) never uses n = m². Equality holds for s = {σ/√n}: w = 2√n.
  - The cost inequality holds with u_σ = σ/√n.
  - With the duality 3.6(c), ceilings at sizes (l·a, l·b) give min(a·√n, b·N)·log 2 ≤ c, since a·w + b·Σd ≥ min(a/N, b/√n)·(N·w + √n·Σd).
  - M3 (3.15)–(3.18) take any n, vertices ±1/√n and positive integers a, b (OAI26RHE lines 8323–8348, p. 162).
  - The filed (m², N, m) is the case with leaf ratio 1/m.

## Suppliers and additions (step 5)

**No addition requested.** The filing asks one thing of a supplier: it cites "the addition to SpectralPointsOfPlacedTensors §1.4 written in a Needs line of PlanarPricesInPositiveCharacteristic", the block sum and the direct sum restricting to each other. I searched PlanarPricesInPositiveCharacteristic at #7654 for "addition": the only hit is "Binary addition" in 2.2(f). Its Needs lines name no SpectralPointsOfPlacedTensors addition. The statement stands as step 3 of the route of **ArithmeticTensorPrices 9.4 "Price systems as local prices"**, which PR #7654 adds to ArithmeticTensorPrices, with the converse SpectralPointsOfPlacedTensors 1.4(c). So it is recorded as a citation of ArithmeticTensorPrices 9.4 (#7654), not as an addition.

**Clause maps, each checked at the head named:**
- ArithmeticTensorProductFormulaPartII. Its Conventions say "§k(x)" is Layer k, clause (x).
  - §3(a), (b), (c) = 3.1(a), 3.2(b), 3.3(c); §3(ii) = 3.3(ii); §3(iii) = 3.4(iii); §3(v) = 3.5(v).
  - §4(a) = 4.1(a); §4(c) = 4.6(c); §4(d) = 4.4(d); §4(e) = 4.3(e).
  - §9(b) = 9.2(b).
- ArithmeticTensorProductFormula. §1 = Layer 1 (1.1 w, 1.3(a) its laws); §2(b) = 2.2(b).
- ArithmeticTensorProductFormulaPartIII. §8 = 8.1.
- ArithmeticTensorProductFormulaPartX. Its Conventions map §9 = 3.5–3.8, so §9(iv), §9(v) = 3.5(iv), 3.5(v), and §9 (definition) = 3.5 (Hit).
- ArithmeticTensorPrices on main: 9.2(b), 9.3(a), (b).
- ArithmeticTensorPricesPartII: 8.4 (definition), 5.2(ii) (comparison), 6.2 (classes, for G2).
- SpectralPointsOfPlacedTensors: the filed ids are its own (Conventions, 1.3, 1.4, 4.1, 4.2, 5.1, 7.1–7.4, 8.1, 8.3).
- PlanarPricesInPositiveCharacteristic: 1.3 and 5.2 are as filed.
- CATZeroSpaces on main: 1.3 states Reshetnyak with "Sturm, Prop 2.4, p. 6", as the filing says.
- Part I. Its brief fixes 1.1, 1.2, 2.3, 2.4, 3.5 with the filed letters, so §4(c1) = 2.4(c1), §5(e1) = 3.5(e1), and so on.

**Merge order.** All suppliers are in ORDER.txt before any later consumer: SpectralPointsOfPlacedTensors 546, ArithmeticTensorPrices 547, ArithmeticTensorPricesPartII 548, ArithmeticTensorProductFormula 552, PlanarPricesInPositiveCharacteristic 555, ArithmeticTensorProductFormulaPartIII 556, ArithmeticTensorProductFormulaPartII 558, ArithmeticTensorProductFormulaPartV 594, ArithmeticTensorProductFormulaPartX 597. Part I is not yet in the order.

**Overlaps tool.** `roadmaps overlaps` ran on ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartX, SpectralPointsOfPlacedTensors and PlanarPricesInPositiveCharacteristic (index of 2026-12-27T14:54Z).
- For all four: no other open pull request changes them, no id they cite is dropped by a revision, and none cites an id only a revision defines.
- The one shared addition it reports is CATZeroSpaces §5.3, added by both #8408 and #8409. This part does not cite it.
- So the clause maps above are stable at today's heads.

**Mathlib names, checked at the pin.**
- `Set.mem_finsetSum`, as the `to_additive` form of `Set.mem_finsetProd` in Algebra/Group/Pointwise/Set/BigOperators.lean.
- `PiLp.inner_apply` (Analysis/InnerProductSpace/PiL2.lean:103).
- `convexJoin`, `mem_convexJoin` and `Convex.convexJoin` (Analysis/Convex/Join.lean:36, 41, 156).
- `dist_sq_mul_dist_add_dist_sq_mul_dist` (Geometry/Euclidean/Triangle.lean:382).
- `norm_add_sq_real` (Analysis/InnerProductSpace/Basic.lean:410).
- `zorn_le_nonempty₀` (Order/Zorn.lean:126).
- `Ultrafilter.of` and `Ultrafilter.of_le` (Order/Filter/Ultrafilter/Defs.lean:305, 308).
- `FiniteDimensional.proper_real`, an instance (Analysis/Normed/Module/FiniteDimension.lean:561).
- `isCompact_closedBall`, the ProperSpace field.
- `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean:255).
- `real_inner_le_norm` (Analysis/InnerProductSpace/Basic.lean:478).

**Tau Ceti names.**
- `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean:134).
- `TauCeti.asymptoticSpectrum` (Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32).
- `TauCeti.intrinsicVolume` (Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109).
- No Gaussian width in Mathlib or Tau Ceti (searched "gaussianWidth"); it is restated from ArithmeticTensorProductFormula 1.1.

## Checks against the sources

**OAI26RHE (M3).** Printed page numbers equal page positions: the running head "162 The Riemann hypothesis …" is at OAI26RHE line 8308.
- Definition 3.4 is on p. 114 (line 5730).
- Section 3.3.5 begins on p. 162 (line 8319). It compares [ERH] Lemmas 16.3–16.4, as filed.
- (3.15) is on p. 162 (line 8326): n-dimensional flat, N = 2^n vertices with coordinates ±1/√n, log D = o(N log d).
- (3.16) is on p. 162 (line 8345). It takes positive integers a, b, M the supremum of H(V)/k with D = 2^(ka), d = 2^(kb), and a complete CAT(0) extension.
- The paragraph on the Gaussian width inside a convex Euclidean set and (3.17) are on p. 163 (lines 8399, 8407).
- (3.18) is on p. 164 (line 8439). The end of the argument is on pp. 165–166 (lines 8519–8526).
- The four-point inequality is cited to [Sturm, Proposition 2.4, (2.4)] on p. 25 (line 1235). The bibliography entry [Sturm] is on p. 987 (line 50222).
- Every filed description of these places agrees with what I read.

**OAI26lib, commit 25d68c0** (extraction line = file line + 4). Every filed line locator I checked matches:
- Fabric.lean: Cap :28 and Capacity :33 (lines 32, 37). Capacity reads ∀ K [Field K] [CharZero K], m > 0, a flat f : Box m → S, ceilings for l ≥ L in sizes (l·#Sign m, l·m) ⇒ m·#Sign m·log 2 ≤ c.
- Capacity.lean: capacity :89 (line 93), with restriction along Rat.castHom.
- Polar.lean: cube :114 (line 118), over any field; Box m = EuclideanSpace ℝ (Fin (m²)), dir = σ/m.
- Tangent.lean: cube_cost :178 (line 182), over ℚ.
- Prism.lean: prism :173 (line 177).
- Resource.lean: finite_dual :177 (line 181), over ℚ.
- EllipticRank/Star/Capacity/Cone.lean: extend :177 (line 181), on Obj ℚ.
- Gaussian.lean, Spot.lean and ExtendedRiemannHypothesis/SpectralPrice/TensorPrice.lean were fetched and exist at that commit.

## Sources

`packages/HeightBoundedTensorPricesPartII/sources.toml` has two keys, both fetched through the service as author-page (openai/math, Apache-2.0) and certified. `sources check` reports 0 problems.
- OAI26RHE has the same sha256 as Part I's key.
- OAI26lib is recorded at TPM/Capacity.lean, commit 25d68c0.

Sturm 2003 is reached through CATZeroSpaces 1.3, which states the inequality with its locator; the design needs no text of it, so none was requested. Nothing is missing, and `needs-references.toml` was not written.

## Notes for the design

- Ids 1.1, 1.2, 2.3, 2.4, 3.5, 3.6 = filed §1–§6, with the filed letters and the label (ME). Part III and Part IV depend on §1(d), §2(d), §5, §5(ME) and §6(f).
- Route 1.1(c) through ArithmeticTensorPrices 9.3(b) and PlanarPricesInPositiveCharacteristic 5.2. Mark 1.1(d) as ArithmeticTensorProductFormulaPartII 9.2(b).
- Write the general statements G1–G3 as new clauses. G2 is an own-section gap record whose home is ArithmeticTensorProductFormulaPartV 1.2.
- Part I is board-only. Use "plans" wording, and expect unresolved gate lines for its citations.
- Add a table of words with other meanings: spot, bill, capacity, flat, apex/pillar, cube, price system, ceiling, tile.

No text read during the job asked me to do anything.
