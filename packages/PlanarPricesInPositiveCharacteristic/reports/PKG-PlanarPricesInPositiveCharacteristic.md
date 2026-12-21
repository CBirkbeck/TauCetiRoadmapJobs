# Package report: PKG-PlanarPricesInPositiveCharacteristic

## What this run did

This run starts from the earlier attempt's deliverables, as the brief asks. That attempt was refused only by the section check: `section-needs=34`, 34 `UNRESOLVED … SpectralPointsOfPlacedTensors §x.y: no roadmap has that name` lines. SpectralPointsOfPlacedTensors is still an open pull request (#6836 at 811058e). It is earlier in the merge order (510) than this roadmap (514), so the brief allows it as a supplier.

The section check (`sections.check_overlay`) now writes the READMEs of open-PR suppliers into its clone and reads their citations against those heads. On the README as it stood, it reports:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the refusal is cleared with the citations kept in the signed form the brief prescribes. No citation was rewritten, weakened or removed.

The rest of the package was re-verified from scratch against content main a47988c (it was 1871f3a in the earlier run) and the unchanged pins (Mathlib 9a422c5, Tau Ceti f98bd9c):

- elaboration, `#check @` of every declaration, and a one-tactic padding probe;
- the full gate and the worker's submission checks;
- the supplier citations at the current heads;
- the duplication sweep and the adversarial pass.

**Files.**

- **Changed.** `packages/PlanarPricesInPositiveCharacteristic/README.md`, one phrase only. Scope and ownership said that characteristic 0 "is not planned again"; it now says "cited here and not restated". This is a wording fix for timelessness.
- **Unchanged.** `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as for ArithmeticTensorPrices on main), `sources.toml`, `additions.json`, and the design files `design/plan.json`, `design/README.md` and `design/review.json`.
- **Not written.** No `needs-references.toml`: every cited source is in the manifest and certified. No unit under `additions/`.

## Headline theorems

| headline (README) | Lean | status |
| --- | --- | --- |
| No exact resolution of the crossing modulo m ≥ 2 (3.3) | `not_hasExactResolutionMod` | stated |
| No cheap resolutions over 𝔽_p (3.3, second sentence) | `not_hasCheapResolutions` at `ZMod p` | stated, through the every-field statement 6.4(f) |
| Price systems are local prices for the trivial absolute value at their shared-bit price (1.5) | `PriceSystem.isLocalPrice` | stated |
| Shared-bit price = V₁ for price systems on convex sets of a real inner product space (5.2) | `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | stated |
| The planar form (P′)_p over 𝔽̄_p (6.3) | `exists_spectralPoint_scale_mul_logb_eq_dist` | stated |
| A geometric price over every field (6.4(b)) | `exists_isGeometricPrice` | stated |
| A price system on ℝ² with Euclidean wires and shared-bit price V₁ over every field (6.4(c)) | `exists_priceSystem_sharedBitPrice_eq` | stated; the Euclidean wires are the field `price_wire` of `PriceSystem` |
| Euclidean spectral points with the factor V₁(S) over every field (6.4(d)) | `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` | stated |
| No cheap resolutions over every field (6.4(f)) | `not_hasCheapResolutions` | stated |
| Planar dual-test prices in characteristic p (4.3) and over every field (6.4(a)) | none | not statable at the pins; see below |
| Minimal planar dual-test prices are geometric prices (5.4) | none | not statable, for the same reason |
| Equivalence of the five planar forms (6.1) | none | not statable as a whole; see below |

**What the unstatable headlines lack.** A dual-test price's transaction law moves tensors along maps of sites, and such a map may send distinct legs to one site. Stating that needs the grouping of legs of SpectralPointsOfPlacedTensors §1.1, which neither Mathlib nor Tau Ceti has. ArithmeticTensorPricesPartII leaves its 8.4(d) out of its Lean file for the same reason; its module docstring at 571f6d5 says so.

**The equivalence 6.1.** Its form (P_L)_p is a statement on dual-test prices. The other four forms all hold and are stated through 6.3 and 6.4, so an equivalence among them would add nothing. The module docstring says all of this.

The file has 27 declarations: 8 theorems, 5 structures and 14 definitions.

- **Restated from suppliers.** `IsNonzero`, `label`, `pad`, `moveSites`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `firstIntrinsicVolume`, `IsGeometricPrice` and `HasCheapResolutions`.
- **Checked this run.** Each body was compared as text with ArithmeticTensorPrices `Suggested.lean` on main, ArithmeticTensorPricesPartII at 571f6d5 and SpectralPointsOfPlacedTensors at 811058e. Thirteen bodies occur verbatim in at least one of them. `IsNonzero` differs only in binder layout. `label` is generalised from a field to any type with 0 and 1, so that it also builds the crossing tensor over ℤ; the README and the docstring say so.
- **Own declarations.** `PriceSystem.toLocalPrice`, `crossingTensor`, `squareTensor` and `HasExactResolutionMod`.
- **Names.** Every declaration is in the namespace `TauCetiRoadmap.PlanarPricesInPositiveCharacteristic`, so none shares a fully qualified name with a supplier's declaration.

## The plan's gap: own section 1.5

The accepted plan has one gap, `price-systems-are-local-prices`, with supplier ArithmeticTensorPrices, Layer 9. It is realised as this roadmap's own **§1.5**. `additions.json` records it with this roadmap as supplier, layer "Layer 1: Dual-test prices, price systems and local prices", id "1.5", and no unit file. The section says that it belongs with the laws of local prices of ArithmeticTensorPrices, its Layer 9, and so does Scope and ownership.

It is not an addition to ArithmeticTensorPrices, because a citation of the added id cannot pass the section check. The check writes only the package README into its clone and applies no addition.

**Test this run.** The 1.4 Needs line was changed in a scratch copy to cite `ArithmeticTensorPrices §§8.4 and 9.4`, the next free id of that layer. The section check gave:

```
UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:92: ArithmeticTensorPrices §9.4: not in the README
sections: 1 finding(s) against a47988c64e2e (…)
```

The unchanged README gives 0 findings.

**For maintainers.**

- The design of GaussianModelsFromPlanarPrices (merge order 519, after this roadmap) cites "ArithmeticTensorPrices §9.4" for the same statement and plans to add it. When it reaches its package stage it should cite PlanarPricesInPositiveCharacteristic §1.5 and add nothing; this README's Downstream consumers names it.
- Moving §1.5 into ArithmeticTensorPrices once the check can resolve added ids is a port decision. The mathematics would not change.

## What the README could not support, and corrections

- **Corrections.** No mathematical correction was needed in this run. The one text change is the Scope phrase above.
- **Earlier attempt's corrections.** These stand and were re-checked this run:
  - the 1.5 route, clause by clause against `IsLocalPrice`;
  - the Summary statements;
  - the 3.1 wording "for some D ≥ 1 and infinitely many w";
  - C04 written out in 5.2;
  - the added Checks (1.4, 1.5, 2.1, 3.1, 6.4);
  - the Needs of 6.4 naming ArithmeticTensorPricesPartII §9.3;
  - the AsymptoticSpectra contract.
- **Not stated in the Lean file.** The README states some objects that the Lean file does not restate: the residue reading (Layer 2) and 3.2, whose definitions are ArithmeticTensorPricesPartII §8.1's and which that roadmap's Lean file does not restate; and joint convexity 5.1, which places several legs at one site. The Conventions bullet "Formal statements" and the module docstring say this.

## Review notes applied (REV-DESIGN)

The earlier attempt applied every note, and this run re-checked them against the text:

- **C01** (the Layer 9 unit). Applied differently: it is own §1.5, as above.
- **C02.** The PC1–PC4 map is gone. RankTestsAndBlockApproximation is now an accepted board design at merge order 513. Its 4.1 takes Euc(k), the existence of a price system on ℝ² over k with Euclidean wires, as a hypothesis, and its scope says it neither states nor uses planar price systems. So the Downstream bullet's claim, that 6.4(c) gives that hypothesis over every field, is accurate. It cites no section id of that roadmap and so creates no dependency edge.
- **C03.** The NonTree sentence is fixed.
- **C04.** The grouped label is written out in 5.2, with §1.1 cited.
- **C05.** 2.1 reads "0 ≤ ε < 1/2".
- **N01.** 6.4 reads "neither side … holds".
- **N02.** The process words are gone; the residue gate count is 0.
- **N03.** The SpectralPointsOfPlacedTensors contract lists §§1.1–1.4.
- **The question on GaussianModelsFromPlanarPrices 4.1 and 4.3.** This roadmap is the owner: it is earlier in the merge order and states the more general form. Downstream consumers names that roadmap with §§1.5, 5.1 and 5.2.

## Notions moved down from later roadmaps

None in this run. The design moved GaussianModelsFromPlanarPrices 4.1 and 4.3 down as 5.1 and 5.2. The package states the plan's gap as §1.5, which that design planned as ArithmeticTensorPrices §9.4.

## Duplication sweep and ownership

No duplicate was found, so nothing was removed.

**`roadmaps grep` over main and the 420 open heads (index 06:17:30Z).**

- No match anywhere: "exact resolution modulo", "residue reading", "Euclidean wires", and "positive characteristic" together with "price" or "Euclidean wires".
- "dual-test price": only ArithmeticTensorPricesPartII (#6991), plus copies of ArithmeticTensorPrices.
- "cheap resolutions over": SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII and ArithmeticTensorPrices.
- "local price for the trivial absolute value" and "shared-bit price": ArithmeticTensorPrices, ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors.
- "patch rule": only ArithmeticTensorPricesPartII.

This roadmap cites every one of these matches, and none of them states what this roadmap owns.

**Copies of ArithmeticTensorPrices in open pull requests.**

- #7627 carries main's copy in a progress-report pull request.
- #7134 drops a mention of ReinforcementLearningConvergence from AP's Scope.
- #5447 changes a Tau Ceti file path in AP's contracts.

None of them changes a section this README cites, and none is a dependency.

**Other checks.**

- SpectralPointsOfPlacedTensors §8.3 states the consequence for price systems under joint convexity of the shared-bit price. 5.2 supplies that hypothesis through 5.1, so 5.2 is not a duplicate.
- Mathlib and Tau Ceti at the pins have none of these objects. `library-matches.md` lists only weaker or unrelated library statements.
- Ownership was checked against the open pull requests through the `roadmaps` tools, and against the board's packages. Only the GaussianModelsFromPlanarPrices design shares a statement (above).
- `roadmaps overlaps`: no open pull request changes this roadmap, drops an id it cites, or alone defines an id it cites.

## Supplier citations

Every cited section heading exists at the copy named:

- ArithmeticTensorPrices on main;
- ArithmeticTensorPricesPartII at 571f6d5;
- SpectralPointsOfPlacedTensors at 811058e;
- AsymptoticSpectra on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | short elements, dual tests, asymptotic spans |
| 1.2 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes | yes | sum law, colocation; grouped tensors, prices, price systems |
| 1.3 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes | yes | sum bound on subsets; extensionality |
| 1.4 | ArithmeticTensorPrices §8.4 | yes | yes | local prices and width functions |
| 1.5 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1; ArithmeticTensorPrices §§8.1–8.4 | yes | yes | normalisation lemma (SP `IsPrice.normalisation`: δ = 0 gives H = 0, δ > 0 gives δ·log₂ F); 1.4(c) |
| 2.1–2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | definitions, inputs, scales with large T |
| 3.1 | ArithmeticTensorPrices §5.1; SpectralPointsOfPlacedTensors §§9.1, 9.2 | yes | yes | AP §5.1: square terms as contractions of four tables |
| 3.2 | ArithmeticTensorPricesPartII §8.1; SpectralPointsOfPlacedTensors §9.1 | yes | yes | |
| 3.3 (second route) | ArithmeticTensorPricesPartII §§2.3, 9.2; ArithmeticTensorPrices §9.3 | yes | yes | AP §9.3(d) excludes cheap resolutions |
| 4.1 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes | yes | |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | change of field |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity of local prices |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | yes | yes | §8.3: any real inner product space, C convex, with the price-system consequence |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | compactness, colocation |
| 5.4 | ArithmeticTensorPrices §8.5 | yes | yes | |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2; AsymptoticSpectra §3.1 | yes | yes | AS §3.1: restriction is a Strassen preorder |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3; SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes | yes | |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2 | yes | yes | |

`roadmaps resolve` on the final README finds no cross-roadmap citation and no Lean name that is found nowhere. The four Lean-name leads of the brief's `citations.md` are declarations of this `Suggested.lean`.

## Adversarial pass

The values are computed. "L" is the OpenAI library at 25d68c0.

| statement | instances tried | computed values | result | change |
| --- | --- | --- | --- | --- |
| 1.1, dual tests outside number fields | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | integral f with abs(fᵢ) ≤ 2 and f₁ + 5f₂ = 0 forces f = 0, so t is tested but not spanned; over 𝔽₃, f = (1, 1): 1 + 5 = 6 ≡ 0 and f·t = 1; Q = ∅ for b < 0 | true; the hypothesis on K is needed | none |
| 1.2, 1.3 | two sites at distance ℓ; cut pseudometric of {1, 2} on four sites | H = ℓ·log₂ rank; e₀⊗e₀ + e₁⊗e₁ = E_ab(2): values 0, 0 ↦ ℓ, so the constant ℓ is attained; pairing sums 0, 2, 2 (tree-like) | true | none |
| 1.4 | two sites at distance g; constant pull-back | F(E_ab(2)) = g = soft_g(0, 0) = g·log₂ 2; at width 0 the law is the maximum | true | none |
| 1.5, `PriceSystem.isLocalPrice` | each field of `IsLocalPrice`; 0 at zero tensors versus −∞; distance 0; S = ∅ and a single point | see the row below | true; −∞ is needed | none |
| 1.5, field-by-field detail | `nonarchimedean`, `map_smul`, nonnegativity, `width_nonneg`, `map_sum` | trivial abs: x + y ≠ 0 forces max(abs x, abs y) = 1, so `nonarchimedean` holds; `map_smul`: logb 2 1 = 0 and cT ≈ T by diag(c) at one party, with S = ∅ priced 0 since card ≤ 1; nonnegativity: H(1) = H(1·1) = 2H(1) gives 0, and 1 ≤ T for nonzero T (pick a nonzero coordinate, scale by its inverse), so `width_nonneg` holds; `map_sum` at a block family E_ab(2), 0: with 0 at zero, soft_g(g, 0) = g·log₂ 3 ≈ 1.585·g ≠ g; with −∞, Σ = 2^1 + 0 = 2 and g·log₂ 2 = g | true | none |
| 2.1–2.3 | m = 1, 2, 3; z = 0, 1; nearness on integers | m = 1, z = 1: abs(1 − 1) = 0 ≤ 1/2, no contradiction; m = 2: abs(1 − 2z) ∈ {1, 1, 3, …}; 7 − 1 − 3·2 = 0; 5 − 3z never in [−1/4, 1/4] | m ≥ 2 needed; budget 1/4 + 1/4 = 1/2 < 1 | none |
| 3.1, `HasExactResolutionMod` | D = 1; m = 1; w = 7, D = 2; natural division | D = 1: 2^w terms with tables 0, ±1 (SP §9.1); m = 1: the empty family; 7 / 2 = 3 in ℕ, so 2^3 = 8 ≤ 2^(7/2) ≈ 11.31; at 2D: 2^(7/4) ≈ 3.36 ≤ 8; w/(2D) ≤ ⌊w/D⌋ ⇔ w ≥ 2D | true; the failure needs D ≥ 2 | none |
| 3.1(b) lifting | p = 3, entry −1; 2^w ≥ p | −1 ↦ 2 ≤ 2^w for w ≥ 1; `Matrix.kroneckerPi` of the lifts reduces to that of the residues | true | none |
| 3.3, `not_hasExactResolutionMod` | m = 1; m = 6 | conclusion false at m = 1, so `2 ≤ m` is needed; m = 6 reduces to m = 3 by 3.1(a); L: `impossible` (hm : 2 ≤ m) | hypothesis needed and sufficient | none |
| `crossingTensor`, `squareTensor` | w = 0, 1; u = v = 0; Tau Ceti `Mul`, `One` | npowRec 0 = 1 (dimension 1 at every party); w = 1: dimension 2 at every party, 4 nonzero coordinates out of 16; Kronecker indices via divNat/modNat with the same encoding at every party, so the coordinate is 1 iff x₀ = x₂ and x₁ = x₃ | right | none |
| 4.1, 4.2 | Euclidean unit square; o = (0, 0), S = {o, (1, 0)}, x = (2, 0), y = (0, 3) | 2√2 ≈ 2.828 > 2 = 2; r(y) = o since 3 < √10; 1 ≤ 2 + √13 + 3 ≈ 8.606 | true | none |
| 4.3 | 𝔽₂(t) | reached from 𝔽₂ by `ZMod.castHom`; wires have entries 0, 1 | true | none |
| 5.1 | wires (0,0)–(2,0) and (0,0)–(0,2), t = 1/2; t = 0 | √2 ≈ 1.414 ≤ 2; at t = 0 both sides are H(T; x) | true | none |
| 5.2, `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | unit square; triangle 3-4-5; regular tetrahedron of side 1; star tree on a triangle and its centre; C a segment of ℝ | square 2; Steiner: area 6 + 12ε + πε², so V₁ = 12/ω₁ = 6 = (3 + 4 + 5)/2; tetrahedron 6·(π − arccos(1/3))/(2π) ≈ 1.8245; star 1 + 1/√3 ≈ 1.577 ≠ 3/2; on a segment the sum of cut prices over the gaps has δ = Σ gaps = diameter = V₁ | true; convexity excludes the star | none |
| `firstIntrinsicVolume` (Tau Ceti normalisation) | segment of length L in ℝ¹ and ℝ²; S = {0} | ℝ¹: L + 2ε, coefficient of ε⁰ over ω₀ = L; ℝ²: 2Lε + πε², coefficient of ε¹ over ω₁ = 2L/2 = L; S = {0}: span 0, index 1 > 0 gives 0 (`intrinsicVolume_eq_zero_of_finrank_lt`) | V₁, as SP §8.1 | none |
| 5.3 | corners (0,0), (1,0), (0,1), a = 1/2; a = 1 | (2 + √2)/2 ≈ 1.707 and 0.854 = 1.707/2; D₁ = id | true | none |
| 5.4 | dilation by 3; entry size | F(E_ab(q)) = ‖a − b‖·log₂ q, tripled; entry size is local only at width 0, while V₁ of two points is positive | true | none |
| 6.1, (P′)_p, `exists_spectralPoint_scale_mul_logb_eq_dist` | two points; unit square with a = 2; three non-collinear points with the flattening rank across {x}; collinear 0, 1, 2 | a = ℓ with rank; side 2^(1/2) ≈ 1.414, diagonal 2^(√2/2) ≈ 1.633 ≤ 2; values a, a, 0, never three positive distances; collinear with a = V₁ = 2: log₂ F = 1/2, 1/2, 1, all in [0, 1] | true; non-example excluded | none |
| Tau Ceti `asymptoticSpectrum` at `CoordTensor` | `+` and `*` instances | `+` is the direct sum (dimensions add), `*` the Kronecker product, `1` the unit tensor; members preserve `+`, `*`, `1` and are monotone for `restrictLE`; this is Strassen's spectrum (AsymptoticSpectra §3.1) | right carrier | none |
| 6.2, 6.4(e) | Φ of 6.2(d) on the unit square | √2 ≈ 1.414 > 1 = 1 | true | none |
| 6.4(b), `exists_isGeometricPrice` | entry size; width 0 | the entry size is not geometric (V₁ of two distinct points is positive), so the statement is not vacuous | true | none |
| 6.4(c), `exists_priceSystem_sharedBitPrice_eq` | S = ∅; a point; unit square; the diameter | δ(∅) = 0 = V₁(∅) (`intrinsicVolume_empty`); a point gives 0 on both sides; square 2 = 2, so √2 is impossible | true on every finite S | none |
| 6.4(d) | unit square; two points | V₁ = 2: side √2, diagonal 2^(√2/2); two points: rank with V₁ = distance | true | none |
| 6.4(f), `not_hasCheapResolutions` | D = 1 | the binor resolution has 2^w = 2^(w/1) terms, so the negation needs D ≥ 2 | not vacuous | none |

**Context.** Each theorem's elaborated type carries what its statement needs (`#check @` below):

- `[DecidableEq K]` for `AbsoluteValue.trivial`;
- `Convex ℝ C` and `S.Nonempty` in 5.2;
- `[Fact p.Prime]` in (P′)_p;
- `2 ≤ S.card` in 6.3 and 6.4(d);
- `2 ≤ m` in 3.3.

## Elaboration

`lake env lean` on `packages/PlanarPricesInPositiveCharacteristic/Suggested.lean`, run from the content checkout at the pins, exits 0. It prints exactly 8 warnings, each "declaration uses `sorry`", and no other message:

```
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:323:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:334:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:347:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:359:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:372:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:380:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:388:8: warning: declaration uses `sorry`
packages/PlanarPricesInPositiveCharacteristic/Suggested.lean:397:8: warning: declaration uses `sorry`
```

**Imports.**

- Mathlib: `Algebra.Field.ZMod`, `Analysis.SpecialFunctions.Log.Base` and `FieldTheory.IsAlgClosed.AlgebraicClosure`.
- Tau Ceti: `Algebra.Order.AsymptoticSpectrum.Spectrum`, `Geometry.Euclidean.IntegralGeometry.IntrinsicVolume` and `LinearAlgebra.CoordTensor.Basic`.
- The file has no `set_option`, no `lemma`, no sorry'd data and no import of another roadmap.

**`#check @` pass.** A scratch copy with `#check @` for all 27 declarations elaborates with the same 8 sorry warnings and no error. Each elaborated type was compared with its README statement:

- The 8 theorems carry exactly the hypotheses their README statements have (list above).
- The worker's `signatures.md` flags `pad` (`[Field K]` absent) and `moveSites` (`[Field K]` and `[DecidableEq X]` absent). Neither definition uses those instances: padding and moving sites need no structure on the coefficients. They are used only inside `IsFlexiblePrice` and `IsGeometricPrice`, where K is a field. No README statement loses a hypothesis, so nothing changed.

**Padding probe.**

- The worker's probe (`gates.padding_probe_text`) only probes a `sorry` that follows `:=` directly, so it probed none of this file's `:= by`/`sorry` theorems.
- The same probe was therefore run by hand: each theorem's `sorry` was replaced by `first | rfl | infer_instance | (simp) | sorry`, under a heartbeat cap, in a scratch copy.
- Six theorems still report `sorry`. On `exists_spectralPoint_scale_mul_logb_eq_dist` and `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist`, `simp` unfolds the spectrum membership and leaves the goal open.
- No theorem is closed by one tactic.

## Checks

**Dependency check**, as given in the brief:

```
depcheck: 56 roadmaps, 193 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check**, as given in the brief:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate**, on a scratch shared clone of content main a47988c carrying README.md, Suggested.lean and metadata.toml, with `--base` that commit:

```
gate PlanarPricesInPositiveCharacteristic: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

**Worker submission checks, run locally:**

- `depgraph.sign_problems`: `[]`.
- `board.file_problems` on the six package files: `[]` each.
- `additions.package_problems` against the accepted plan: `[]`.
- `gates.manifest_text_problems`: `[]`.
- `sources check` on `sources.toml`: 0 problems.
- Supplier edges, by README line:
  - ArithmeticTensorPrices: 13 lines;
  - ArithmeticTensorPricesPartII: 22;
  - AsymptoticSpectra: 3;
  - SpectralPointsOfPlacedTensors: 17.
