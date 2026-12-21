# Repair of REV-PKG-ArithmeticTensorProductFormula~2 (round 3)

The review had one finding, F01 (P2), re-raising F03 of the previous review. Its question for the human reviewers (the scope of §§9.2 and 11.5) is not a finding. It is left to the maintainer; this repair narrows both sections to Site anyway, as F01 asks (see Maintainer notes).

Outcome: F01 applied. The four general statements are now supplier additions with their real suppliers. The retained consumer sections cite them. §1.2 stays here, as the review asks.

Files changed:
- `packages/ArithmeticTensorProductFormula/README.md`;
- `packages/ArithmeticTensorProductFormula/Suggested.lean`;
- `packages/ArithmeticTensorProductFormula/additions.json`;
- new: `packages/ArithmeticTensorProductFormula/additions/` with `archimedean-local-prices.md`, `soft-maxima-large-width-countable.md`, `homogeneous-integrals-invariant-measures.md` and `.lean`, `hinge-determination-of-measures.md` and `.lean`.

Unchanged: `metadata.toml`, `sources.toml` and `design/plan.json` (its `gaps` list stays empty). No section id or heading of the README changed.

## F01 (P2) — applied

Old → new: additions.json recorded 2.5, 7.4, 9.2 and 11.5 as sections of this roadmap. Now four units add ArithmeticTensorPrices §§8.6–8.7, MeanWidthAndCauchyFormulas §3.4 and InfinitelyDivisibleLawsAndTriangularArrays §3.8. 2.5 and 7.4(m) read §§8.6 and 8.7, 9.2(i) is the Site case of §3.4, and 11.5(6) is the B_0 case of §3.8. §1.2 stays here.

### The four units

| record (slug) | supplier, layer | id | title | Lean |
|---|---|---|---|---|
| archimedean-local-prices | ArithmeticTensorPrices, Layer 8: Prices over a valued field | 8.6 | Archimedean local prices | none |
| soft-maxima-large-width-countable | ArithmeticTensorPrices, Layer 8 | 8.7 | Soft maxima at large width and countable families | none |
| homogeneous-integrals-invariant-measures | MeanWidthAndCauchyFormulas, Layer 3: mean width | 3.4 | Integrals of positively homogeneous functions against invariant measures | `TauCetiRoadmap.MeanWidthAndCauchyFormulas.integral_eq_integral_norm_mul_integral_uniformSphereMeasure` |
| hinge-determination-of-measures | InfinitelyDivisibleLawsAndTriangularArrays, Layer 3: the Lévy–Khintchine formula | 3.8 | Determination of a measure by its hinge integrals | `TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.measure_eq_of_integral_hinge_eq` |

How the units were placed and written:
- **Ids.** On content main (c1c913c), ArithmeticTensorPrices Layer 8 ends at §8.5, MeanWidthAndCauchyFormulas Layer 3 at §3.3, and InfinitelyDivisibleLawsAndTriangularArrays Layer 3 at §3.7.
  - None of the three READMEs mentions 8.6, 8.7, 3.4 or 3.8 as a section. The only "3.8" in the third one is inside "3.8.9".
  - The three open revisions of ArithmeticTensorPrices also end Layer 8 at §8.5.
  - No open pull request revises MeanWidthAndCauchyFormulas or InfinitelyDivisibleLawsAndTriangularArrays, and no other board package adds to these layers.
  - The worker's own check gives the ids these units carry (below).
- **Supplier style.** Each unit follows its supplier's style:
  - ArithmeticTensorPrices: bits, own ids without § on *Needs:*, and the "No published source is cited; OAI26lib … as context only" sentence;
  - MeanWidthAndCauchyFormulas: "Prove `name`: …", "(Proved here.) *Route.*" and *Needs:* last;
  - InfinitelyDivisibleLawsAndTriangularArrays: a bullet "**Name** (`lean`)", "*Proof route.*" and "*Needs:* nothing from this roadmap".
- **No Lean for the ArithmeticTensorPrices units.** That roadmap's Suggested.lean holds only headline theorems and the definitions they need (its Conventions, "Formal statements"). The two `.lean` units add theorems at the end of their suppliers' files, with fully qualified names and no commands.
- **Moved Lean.** The theorems moved from this package's Suggested.lean into those units under the suppliers' namespaces. The README no longer names them.

### Consumer sections

- **2.5.**
  - The bullet list of laws is replaced by "*Archimedean local prices* at (|·|, λ, W) are those of ArithmeticTensorPrices §8.6", followed by a one-sentence gloss of the laws that (e) and its route use.
  - The ownership paragraph says that §8.3 is nonarchimedean, that §8.6 is the general definition, and that the dictionary (e) is this roadmap's own.
  - `IsArchLocalPrice` and `l2OpNorm` stay in Suggested.lean as restatements ("ArithmeticTensorPrices 8.6 (restated, README 2.5)"), because a roadmap file imports no other roadmap's file.
- **7.4(m).** Now "in nats". The route reads ArithmeticTensorPrices §8.7 (a) and (b) through the conversion of the Conventions: apply them to c_i/ln 2 and multiply by ln 2. The general Mathlib route moved into §8.7. The labels 7.4(m), which 7.5, 8.2 and 10.4 use, are unchanged.
- **9.2(i).** Restated on Site; the route is "the case V = Site of MeanWidthAndCauchyFormulas §3.4". It adds why the measures used in 9.5(h) are invariant:
  - γ_Site, by Mathlib `ProbabilityTheory.stdGaussian_map`;
  - radial densities, by Mathlib `LinearIsometryEquiv.measurePreserving`.

  The dimension-one Check moved to the unit, which applies in every dimension.
- **11.5(6).** Now the B_0 case. If μ is s-finite on Site, has no mass at 0, and has μ-integrable hinges with the same integrals as B_0, then μ = B_0. The route checks that B_0 satisfies the hypotheses of InfinitelyDivisibleLawsAndTriangularArrays §3.8:
  - B_0 is s-finite with no mass at 0, and its hinges are integrable (9.3(d));
  - its hinge integrals are ‖x‖·ln Z_0(a/‖x‖) (9.5(f));
  - these are integrable in a, with integral ‖x‖²·π²/6 (9.5(g)).

  The route then applies §3.8 with μ′ = B_0. This is exactly what the library proves (OAI26lib HeckeWeil/Prism/Root/Unique.lean, `unique`). The new Lean headline is `eq_boseMeasure_zero_of_integral_hinge_eq`. 11.7 now cites "the determination of B_0 by its hinge integrals, 11.5".
- **Elsewhere.** Summary, Conventions (clause labels), Dependencies of Layers 2, 7, 9 and 11, Downstream consumers, Scope and ownership, *Lean statements* and Exact supplier contracts are updated to match:
  - two new contract subsections, for MeanWidthAndCauchyFormulas and InfinitelyDivisibleLawsAndTriangularArrays;
  - two new ArithmeticTensorPrices contract entries, §8.6 and §8.7;
  - Mathlib and Tau Ceti entries used only by the moved routes are removed.
- **Suggested.lean.** The unused import `TauCeti.Probability.Distributions.Uniform.Sphere.Basic` is dropped, since the uniform sphere measure appears only in the moved theorem.

### The checker limitation

As the review instructs, I report this limitation instead of changing the owner. The package section check reads each supplier as it is on main, without this package's additions. So a *Needs:* or Dependencies citation of an addition by id is a blocking UNRESOLVED.

Probe: I copied the README to scratch, put `ArithmeticTensorPrices §8.6` on the 2.5 *Needs:* line, and ran the same gate:

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormula/README.md:374: ArithmeticTensorPrices §8.6: not in the README
sections: 1 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So *Needs:* and Dependencies lines name the supplier layer and the section's subject. An example is "ArithmeticTensorPrices Layer 8 (its section on archimedean local prices)". The board package PlanarPricesInPositiveCharacteristic uses the same form for its addition, and its section check passes.

Every addition is still cited by id, as `<Supplier> §<id>`, in:
- the consumer sections' statements or routes;
- Conventions;
- Scope and ownership;
- Exact supplier contracts.

The worker's additions check requires those literal citations, and it finds them (below). The cited ids are the ones the worker assigns at the port.

## Check outcomes

**Elaboration of Suggested.lean.** `lake env lean` from the content checkout exits 0 with nine warnings, all "declaration uses `sorry`", at lines 91, 101, 392, 405, 533, 542, 555, 569 and 608. These are the nine headline theorems:
- 1.2(c) (two theorems);
- 2.4(d) and 2.5(e);
- 9.5(f) and (h);
- 11.5(6), 12.1 and 13.1.

There were ten before: the 9.2 theorem moved out and 11.5 was replaced.

**`#check @`.** A scratch copy with `#check @` for all 59 declarations (definitions, structures and theorems) exits with 0 errors.

**Supplier Lean.** The worker module's `apply_package` composed the suppliers' Suggested.lean files with the units appended at the end. Both composed files elaborate from the content checkout with no errors, only the suppliers' own `sorry` warnings and their own `#check` output. `#check @` of the two added theorems prints the intended signatures.
- In the InfinitelyDivisibleLawsAndTriangularArrays file, `IntegrableOn … (Ioi 0)` prints its measure as `ℙ`. That is `volume` under the file's open `ProbabilityTheory` scope.
- That file opens no `RealInnerProductSpace` scope, so the unit writes `inner ℝ x k`.
- ArithmeticTensorPrices' Suggested.lean is unchanged.

**Worker additions check.** `additions.package_problems` (worker module, run read-only on this package and content main) reports 0 problems. `apply_package` reports no problems and carries:
- ArithmeticTensorPrices: archimedean-local-prices as 8.6, soft-maxima-large-width-countable as 8.7;
- MeanWidthAndCauchyFormulas: homogeneous-integrals-invariant-measures as 3.4;
- InfinitelyDivisibleLawsAndTriangularArrays: hinge-determination-of-measures as 3.8.

In the composed READMEs the units come after §8.5, §3.3 and §3.7, before each layer's Examples.

**Depcheck:**
```
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

**Section check:**
```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Hygiene.** No section heading of the README changed; a diff of the `###` headings is empty. No `set_option`, `lemma`, `#eval`, `#print` or `#synth` appears in the Lean files. The README has no absolute paths and no line locators.

## Adversarial pass

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| ArithmeticTensorPrices §8.6: width W(S) + λ/2 in the direct-sum law | ℓ² size at width 0, T = (3, 4) as the block family (3, 0), (0, 4); over ℝ, e₁ + e₂ against √2·e₁ | soft_(λ/2): (λ/2)·log₂ 25 = λ·log₂ 5 ≈ 2.321928λ; at width 0, λ·log₂ 4 = 2λ; F(e₁ + e₂) = p + λ/2 is forced, but width 0 gives p | the λ/2 is forced; a law at width W(S) has no solutions | none (Checks of the unit) |
| ArithmeticTensorPrices §8.6: moving a leg as a law, not derived from wires | E_ab(q) at an archimedean price; the covector equating two indices | E_ab(q) = (W + λ/2)·log₂ q; covector ℓ² norm √q, cost (λ/2)·log₂ q; total (W + λ)·log₂ q | the 9.2(c) route gives only (W + λ)·log₂ q, so the law is stated | remark in the unit |
| ArithmeticTensorPrices §8.6: the entry size is not an archimedean local price | e₁, e₂ at one site | entry size 0 for both and for the sum; soft_(λ/2)(0, 0) = λ/2 | fails the direct-sum law | none (Check) |
| ArithmeticTensorPrices §8.7(a): large width, bits | q = (½, ½), c = (0, 2) | ≈ 1.003466 at w = 100, ≈ 1.000347 at w = 1000, limit 1; without q, ≥ w → ∞ | holds; weights are needed | none |
| ArithmeticTensorPrices §8.7(b): countable, bits | c_i = −i, w = 1; I = ∅ | v = 2, value 1; {0, …, 9}: ≈ 0.998590; I = ∅: −∞, while Mathlib's log₂ 0 = 0 would give 0 | holds; nonemptiness is needed | none |
| README 7.4(m): nats reading of §8.7 | same instances in nats; conversion at c/ln 2 | 1.005000 and 1.000500; v = 1/(1 − e^(−1)) ≈ 1.581977, ln v ≈ 0.458675, {0, …, 9}: ≈ 0.458630; bits value at c = (0, 2/ln 2), w = 100: ≈ 1.449908, times ln 2 ≈ 1.005000 | the conversion reproduces the nats values | route rewritten |
| MeanWidthAndCauchyFormulas §3.4 | standard Gaussian in dimension 3, f = ⟨e, x⟩⁺ and |⟨v, x⟩|; point mass at e; δ₁ + δ₋₁ and δ₂ + δ₋₂ | 1/√(2π) ≈ 0.398942 = 1.595769/4; √(2/π)‖v‖ ≈ 0.797885‖v‖; point mass: 1 vs 1/4; δ₂ + δ₋₂: 2 = 4·½, while the total-mass variant gives 1 | holds; invariance is needed; ∫ ‖x‖ dμ is the right factor, not μ(E) | none |
| README 9.2(i) on Site | γ_Site; B_q (radial density) | as above; Lebesgue measure is invariant (`LinearIsometryEquiv.measurePreserving`) | the hypotheses hold for the measures of 9.5(h) | route rewritten |
| InfinitelyDivisibleLawsAndTriangularArrays §3.8 | μ against μ + δ₀; Lévy measure e^(−k)k⁻¹dk of the exponential law (its §3.7 Checks); k^(−5/2)dk on (1, ∞) | same hinges for a > 0; E₁(1) ≈ 0.219384, f(1, 1) = e^(−1) − E₁(1) ≈ 0.148496 (direct quadrature agrees), ∫_0^∞ f(1, a) da = ½; for k^(−5/2): f(1, 1) = 4/3, but ∫_0^∞ f(1, a) da = ∫ k²/2·k^(−5/2) dk = ∞ | no mass at 0 is needed; integrability in a is not implied by integrable hinges, so it stays a hypothesis | none |
| README 11.5(6): B_0 case | B_0 with x = e, ‖e‖ = 1 | f(e, 1) = ln Z_0(1) ≈ 0.458675; ∫_0^∞ ln Z_0 = π²/6 ≈ 1.644934; ∫ (⟨e, k⟩⁺)² dB_0 = π²/3 ≈ 3.289868, matching the projected density | B_0 meets every hypothesis of §3.8 | statement and route rewritten |
| Lean `eq_boseMeasure_zero_of_integral_hinge_eq` | junk value: Bochner integral 0 for a non-integrable function | B_0's hinges with a > 0 are integrable (9.3(d)), so the right side is the true integral | no vacuous reading | new headline |

## Citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ArithmeticTensorPrices §8.6 | additions/archimedean-local-prices.md; carried as 8.6 by the worker's check | yes: the six laws that (e) translates | *Needs:* and Dependencies use the layer form (checker limitation) |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | content main | yes: bit soft maxima; width functions | unchanged |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1 and 1.3 | head of its open pull request (the section check reads it) | yes: grouping of legs; placed tensors | unchanged |
| 7.4 | ArithmeticTensorPrices §8.7 | additions/soft-maxima-large-width-countable.md; carried as 8.7 | yes: (a) and (b) in bits, read in nats | layer form on *Needs:* |
| 7.4 | OnlineConvexOptimization §3.2 | content main | yes: the Gibbs formula at θ = 0 | unchanged |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 | additions/homogeneous-integrals-invariant-measures.md; carried as 3.4 | yes: the general statement, case V = Site | layer form on *Needs:* |
| 9.2 | Mathlib `ProbabilityTheory.stdGaussian_map`, `LinearIsometryEquiv.measurePreserving` | Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:125; Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean:154 | yes: invariance of γ_Site and of Lebesgue measure | added |
| 11.5 | InfinitelyDivisibleLawsAndTriangularArrays §3.8 | additions/hinge-determination-of-measures.md; carried as 3.8 | yes: the general statement with μ′ = B_0 | layer form on *Needs:* |
| 11.5 | 9.1, 9.3(d), 9.5(f), 9.5(g) | this README | yes: B_0 s-finite, hinges integrable, hinge integrals, Z_0 | added to *Needs:* |
| 11.7 | 11.5 | this README | yes: the B_0 case is what Root/Sandwich.lean uses | wording |
| MeanWidthAndCauchyFormulas §3.4 (unit) | Tau Ceti `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`, `uniformSphereMeasure` | TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82 | yes: an s-finite measure on the sphere, invariant under the unitary group, is its mass times σ | moved from 9.2 |
| InfinitelyDivisibleLawsAndTriangularArrays §3.8 (unit) | Mathlib `MeasureTheory.Measure.ext_of_charFun`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` | Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259; Mathlib/MeasureTheory/Integral/Layercake.lean:494 | yes: finite measures with complete, second-countable, Borel E; the layer-cake formula | moved from 11.5 |
| InfinitelyDivisibleLawsAndTriangularArrays §3.8 (unit) | its §3.2, §3.4, §3.7 Checks | content main | yes: second-difference uniqueness (as an analogy); moments; the exponential law's Lévy measure | Check only |
| ArithmeticTensorPrices §8.7 (unit) | Mathlib `convexOn_exp`, `ConvexOn.map_sum_le`, `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le`, `isLUB_hasSum` | Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:62; Mathlib/Analysis/Convex/Jensen.lean:66; Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309; Mathlib/Analysis/Complex/Exponential.lean:564; Mathlib/Topology/Algebra/InfiniteSum/Order.lean:102 (`isLUB_hasProd`, whose additive form is `isLUB_hasSum`, for nonnegative terms) | yes | moved from 7.4 |
| ArithmeticTensorPrices §8.6 (unit) | its 8.1, 8.2, 8.4, 9.2(c); SpectralPointsOfPlacedTensors §§1.1 and 1.3 | content main; open pull request head | yes: soft maxima, block families, width functions, the wire route of moving legs | — |

## Beyond the filed text

- The filed text (§11 route) names only the determination of B_0 on Site, with no general clause. Earlier rounds generalised it, and that general form is now InfinitelyDivisibleLawsAndTriangularArrays §3.8. 11.5(6) is back to the filed B_0 statement, with the hypotheses checked from 9.3 and 9.5.
- The units add Checks the filed text does not have:
  - the forcing of the width W(S) + λ/2;
  - the failure of the wire route for moving legs at archimedean prices;
  - the empty family in §8.7;
  - the total-mass variant in §3.4;
  - the k^(−5/2) instance showing that the integrability-in-a hypothesis is independent.

## Doubts about the filed text

- The filed §2 *Needs:* asks for "the addition to ArithmeticTensorPrices §8.4"; the addition is the new §8.6. That is the next free id at the end of Layer 8, since an id inside Layer 8 cannot be inserted.
- The filed §7 *Needs:* asks for "the addition to ArithmeticTensorPrices §8.1"; the addition is the new §8.7, for the same reason.
- The filed §9 *Needs:* asks for "the addition to MeanWidthAndCauchyFormulas §3.1"; the addition is the new §3.4, at the end of Layer 3.
- The subjects are those the filed text names.

## Maintainer notes

- **Scope question of the review (not a finding).** §§9.2 and 11.5 are now stated on Site only, as in OAI26lib Pupil/Spin.lean `radial_average` and Root/Unique.lean `unique`. The general statements beyond Site now live in the supplier additions MeanWidthAndCauchyFormulas §3.4 and InfinitelyDivisibleLawsAndTriangularArrays §3.8. Whether those general additions are in scope (decision 1) is still the human reviewers' call. Nothing was changed for that question alone.
- **Lean names.**
  - `integral_eq_integral_norm_mul_integral_uniformSphereMeasure` moved to `TauCetiRoadmap.MeanWidthAndCauchyFormulas`; its variable is renamed `E`, after that file.
  - `measure_eq_of_integral_hinge_eq` moved to `TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays`, with `inner ℝ x k` in place of `⟪x, k⟫`.
  - The new headline here is `eq_boseMeasure_zero_of_integral_hinge_eq`.
  - `l2OpNorm` and `IsArchLocalPrice` stay here as restatements of ArithmeticTensorPrices 8.6.
- **Precedent.** The layer form on *Needs:*/Dependencies lines can be rewritten to `§8.6`, `§8.7`, `§3.4` and `§3.8` once the units are on main. The worker's port renumbers nothing here: the ids it assigns are the ids the units carry.
- **Long line.** The `.lean` unit for MeanWidthAndCauchyFormulas has one 109-character line: the fully qualified theorem name, which cannot be broken.

## Filed text

| filed section | outcome | where |
|---|---|---|
| §2 *Needs:* addition of archimedean local prices to ArithmeticTensorPrices (filed "§8.4") | same (now delivered) | ArithmeticTensorPrices §8.6 (unit); README 2.5 cites it |
| §7 *Needs:* addition of large-width and countable soft maxima, in bits, to ArithmeticTensorPrices (filed "§8.1") | same (now delivered) | ArithmeticTensorPrices §8.7 (unit); README 7.4(m) reads it in nats |
| §9 *Needs:* addition of integrals against invariant measures, d ≥ 1, to MeanWidthAndCauchyFormulas (filed "§3.1") | same (now delivered) | MeanWidthAndCauchyFormulas §3.4 (unit); README 9.2(i) is its Site case |
| §11 route: the determination of B_0 by its hinge integrals on Site | reworded | README 11.5(6) states the B_0 case; its general form is InfinitelyDivisibleLawsAndTriangularArrays §3.8 (beyond the filed text) |
| §1 *Needs:* addition to SpectralPointsOfPlacedTensors §8.1 (the Gaussian formula) | same | README 1.2(c), kept here (open new supplier), unchanged this round |
