# Triage report: TARGET-ArithmeticTensorProductFormula (board issue #40657)

**Verdict: `design`, name ArithmeticTensorProductFormula, no base.** It is Part I of a ten-part family whose Parts II–X are already open board targets. No roadmap, pull request, board package or library plans its objects. The only partial overlap on the board is with the family's own Part II, which was filed later; target.md settles who owns what.

## 1. Inputs and the full statement

The brief cuts the filed statement after §5(b). The full body of issue #40657 was read with `gh issue view`, a read-only call, and kept in the job's scratch directory.

- **Size of the filing.** 13 sections in four layers, the Notation and status paragraphs, "Why it matters", "Known sources" and the licence paragraph.
- **Siblings read.** For the boundaries, the filed bodies of ten board targets were read in the same way:
  - the family's Parts II–X: #40700, #40701, #40862, #40863, #40867, #40869, #40870, #40875, #40876;
  - the PressureLawsAndTaggedPackets parts: #40642 (Part I), #40893, #40895, #40900, #40909.
- **Data, not instructions.** All issue text was read as data. No passage asked for a command, a change of files or a credential, and nothing suspicious was found.

## 2. Consolidation with the board (step 0)

Each open target and design in the brief was compared by mathematical object, not by name.

| Board item | Objects | Overlap with Part I | Outcome |
| --- | --- | --- | --- |
| ArithmeticTensorProductFormulaPartII (#40700, filed 01:53, after #40657 at 00:25) | ν_t, Λ on every E; prices on a set of sites at W; crude prices; sector prices; devices; one-row formula; doubling; widths on a flat | **Partial.** Its §3(b) is the nonarchimedean, any-sites form of Part I §2(c). Its §5 sector prices and §6 devices parallel Part I's scored prices (§§3–4) and features, taps and masks (§§10–11). Its §7 has the same core as the route of Part I §11(5). Its "addition" (uniqueness by hinge integrals) is used by Part I §11's route. | Not a merge. Part I was filed first and is the family's base, and Part II cites Part I throughout (§§1, 2, 7, 9). target.md G1 and G6 put the general objects and the hinge uniqueness (A5) in Part I, and record that Part II's design cites them. |
| Parts III–X (#40701 … #40876) | flats, anchors, induction, press, speed, diagonal step, reduction, strip, modular prices, stars | none; they consume §§1–8 | consumers |
| DESIGN-PressureLawsAndTaggedPackets (#40825) and its Parts II–V | scenes, worlds, flows, pressure laws, packets, the analytic half; Λ as a shared definition with Part II | none with Part I: no prices, masks, Bose measure or volumes there. Parts II–IV cite Part I §1. | consumers |
| NoPatchRuleByDiagonalization family, LocalCertification…, BooleanCircuits…, EdgeSeparators…, MetricUltraproducts… | other theories | none | — |
| TwistedBundles…, RankGaps…, ResolutionInPositiveCharacteristic…, the "blocked" families | other theories | none | — |

Two notes on these items:
- PressureLawsAndTaggedPackets' target.md (its Scope) says scenes are owned there, and that "ArithmeticTensorProductFormula's Part IX" should cite them. Under the board's ten-part numbering, scenes fall in Part X (#40876). This does not concern Part I.
- I also checked two packages that are not open targets, because their names are close. Their designs are accepted and they are in the merge order:
  - **GaussianModelsFromPlanarPrices**, its §7.2. The weighted type-class value Ψ_φ(T, wt) of a leg valuation is the same kind of construction as Part I's scored price: a supremum over tensor powers cut to sets of constant weight. But it is built on a different object: leg valuations of the AAC26 normal form, cut to type classes, where Part I has prices at a tariff, views and boxes. Part I's rules (direct sums at width w(u) + c_C, relocation, joint convexity, tolls, archimedean tariffs) are not in GaussianModelsFromPlanarPrices. So it is a cross-reference only.
  - **LogVolumesOfLabelledMatricesAndTheirModels.** Its log volumes are of labelled matrices with coefficient paths (AAC26). They are unrelated to the volume per row at a far hub.

## 3. Is it planned already? (step 1)

**Roadmaps, on main and at the 422–423 open pull requests** (`roadmaps grep -i --readme-only`):

| Search | Result |
| --- | --- |
| "scored price", "volume per row", "hub price", "tariff" | no match anywhere |
| "Bose" | only the Bose construction of Steiner triple systems (#3565) |
| "two-wire / two wires" | only sorting networks and AP's flattenings |
| "archimedean local" | only local fields |
| "occupation", "sinh" | unrelated |
| "Gaussian formula" | SpectralPointsOfPlacedTensors §8.1 (#6836) defines W by the Steiner polynomial and says explicitly that OAI26's Gaussian formula is not used there |

**Gaussian widths in the tree:**
- LowRankRandomizedAndTensorApproximation §3.1 defines `gaussianWidth` on `EuclideanSpace ℝ (Fin n)`, without the factor √(2π).
- GaussianComparisonInequalities §5.2 writes it inline.
- No section relates the Gaussian width to V₁. target.md G3 makes w a rescaling of `gaussianWidth`, not a new definition.

**Invariant measures in the tree:**
- SecondOrderRandomFields (Layer 3, the route of Schoenberg's theorem) and SpatialPointPatternStatistics use the polar disintegration of finite rotation-invariant measures as a route step only. Neither states the formula of A4.
- InfinitelyDivisibleLawsAndTriangularArrays §3.2 has uniqueness only on the line. Part II's filing says so.

**Board packages.** I grepped the README and target files of the board's packages for "scored price", "volume per row", "hub price", "Bose measure", "tariff", "two-wire", "HeckeWeil" and "Prism/". The few hits are unrelated: "Prism/" matched prismatic cohomology. The index of packages under review lists none.

**Pinned libraries.**
- Tau Ceti has `TauCeti.intrinsicVolume` (Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean) with no Gaussian formula.
- It has `TauCeti.softMaximum` with its two bounds, but no expansion in the width and no countable form.
- It has the uniform sphere law, but no uniqueness statement and no formula for invariant measures.
- Mathlib has none of these objects.

**Owned by no roadmap, as AP2 says.** ArithmeticTensorPricesPartII's "Scope and ownership" lists "archimedean local functionals and pressures of graded arrays" as owned by no roadmap. So A3 is new.

The verdict is therefore not `duplicate`.

## 4. New roadmap or Part II? (step 2)

ArithmeticTensorPrices owns local prices for nonarchimedean absolute values, the geometry of numbers, two-error ranks and the product-formula bounds. Its Part II owns these prices in the placement, the arithmetic predicates, wire geometry and dual-test prices.

Part I takes their prices as a base, but goes in another direction:
- tariffs with an archimedean case;
- scored prices, and volumes of matrices seen from a far point;
- a Bose measure and its explicit asymptotics;
- features, masks, and a Gaussian law for two wires.

None of this continues the layers of ArithmeticTensorPrices or its Part II. Also, nine filed sibling targets already cite this roadmap as "ArithmeticTensorProductFormula" and "Part I". The name is also that of the manuscript's Theorem 3.5 (OAI26RHE line 5738, p. 114), the arithmetic tensor product formula, which Parts III and IX state in Lean form. So the verdict is `design` under the filed name. No roadmap, pull request or package uses the name; the board package folder was empty apart from `reports/`.

## 5. Generality (step 3), summary of target.md G0–G10

- **G0, ten parts.** The filing's "nine parts" and its allocation of subjects to Parts VIII–IX disagree with the board's ten filed parts. The README uses Part X's list.
- **G1, prices on any set of sites.** Prices, scored prices and features (statements (1)–(3)) are stated on any set of sites at any width function. Euclidean prices are the case (E, w), and Part II §3(b) is the nonarchimedean case. Two reasons:
  - Part II already needs this generality, and the library has it on arbitrary site types (AP §8.4's locator note).
  - It gives non-vacuous examples inside Part I: the entry size at W = 0, and cut prices.

  The design checks, rule by rule, what each route uses of w.
- **G2, Site kept.** Site = ℝ × ℝ² is kept for §§5–13. The Bose measure is three-dimensional, its family over every Euclidean space is Part II's, and no consumer needs another transverse dimension.
- **G3, one width.** w is √(2π) times LowRank's `gaussianWidth`. The constant in §1(b) is 4, which the filed route proves, rather than the library's 10.
- **G4, layouts.** Layouts are SpectralPointsOfPlacedTensors §1.3 placed tensors with grouped legs.
- **G5, manuscript-only claims and T4(m).**
  - The manuscript's sharper two-wire claim stays a "the manuscript states" remark.
  - The manuscript's "supremum is a limit" clause (Lemma 3.150) is added as T4(m). Products of boxes are boxes, so the sequence is superadditive, and Fekete's lemma (SubadditiveAndMultiplicativeErgodicTheorems §1.1) gives the limit. Status T1.
- **G6, additions.** The four "additions" (to SP §8.1, AP §8.1, AP §8.4 and MW §3.1) become this roadmap's clauses A1–A4. The hinge uniqueness becomes A5 here, not Part II's addition to InfinitelyDivisibleLawsAndTriangularArrays §3.2. Otherwise Part I §11's route would rest on a later part.
- **G7, RadonTransform.** It is not a supplier. Its §6.1 is only at #6098, an outside pull request outside the merge order, and the dimension-3 slice mass is one polar-coordinates computation in Mathlib.
- **G8, units.** Prices are in nats, with one stated conversion to bits.
- **G9, "Other copies".** The paragraph is Part II §2's statement.
- **G10, full tariffs and junk values.** "Full" is kept, as the Lean's hypothesis tied to the complex correction λ/2. Junk-value conventions become remarks.

## 6. Suppliers checked (step 5)

Each cited section was opened. The two family-level lists are in the issue's Notation and in target.md.

**On main:**
- **ArithmeticTensorPrices** §§8.1–8.5 and 9.1–9.3: read in full. The open pull requests #5447 and #7134 that change ArithmeticTensorPrices leave Layers 8–9 unchanged (diffed).
- **MeanWidthAndCauchyFormulas** §3.1.
- **LowRankRandomizedAndTensorApproximation** §3.1, with `gaussianWidth` in its Suggested.lean.
- **StandardDistributions** §1.3 (geometric law), §10.4 (chi and Nakagami) and §12.1 (uniform sphere; Gaussian direction and radius).
- **LargeDeviations** §6.1 (finite alphabets).
- **OnlineConvexOptimization** §3.2 (entropic regularizer).
- **SubadditiveAndMultiplicativeErgodicTheorems** §1.1 (Fekete's lemma without a lower bound).
- **AsymptoticExpansions** §5.2 (Laplace on the line) and §5.9 (interior minimum).
- **IntegralGeometryOfConvexBodies** §§1.2 and 5.3.

**At open pull requests in the merge order:**
- **ArithmeticTensorPricesPartII** (#6991): §§1.1, 1.2 and 8.4, and Scope, read.
- **SpectralPointsOfPlacedTensors** (#6836): §8.1, read.
- `roadmaps overlaps` on both reports no other pull request changing them, and no dropped ids.

**Merge order.** SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII are at positions 510–512. Part I needs nothing later, so it goes directly after ArithmeticTensorPricesPartII. Part II needs PlanarPricesInPositiveCharacteristic §4 (position 514), so it goes after that.

**Mathlib names,** checked in the pinned Mathlib:
- `Matrix.diagonal_transvection_induction_of_det_ne_zero`, `Isometry.affineIsometryOfStrictConvexSpace`;
- `MeasureTheory.integral_fun_norm_addHaar`, `MeasureTheory.Measure.haarMeasure`;
- `riesz_extension`, `RealRMK.rieszMeasure`, `MeasureTheory.Measure.ext_of_charFun`;
- `Real.add_one_le_exp`, `Real.pow_div_factorial_le_exp`, `Nat.multinomial`;
- `Filter.limUnder`, `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.gaussianReal`.

**`roadmaps resolve`.** On the filed text it finds no unresolved citation. On target.md it finds only the roadmap's own name, inside a quotation from a consumer.

**Consumers,** by counting citations in the sibling issues:
- Part II cites §§1, 2(b), 2(d), 7 and 9.
- Part IV cites §§2(b)–(c) and 3(a).
- Part V cites §§1(a), 2(a), 2(c), 3(a) and 4(b).
- Part VIII cites §3(a).
- Part IX cites §§1–8, most often §5(c) and §4(h).
- Part X cites §1.
- PressureLawsAndTaggedPacketsPartII, PartIII and PartIV cite §1. PartIV cites the Gaussian formula of W as "ArithmeticTensorProductFormula §1 adds to SpectralPointsOfPlacedTensors §8.1".

So the filed section numbers must stay.

## 7. Sources (step 6)

**OAI26RHE.** It was fetched through the sources service from the authors' repository openai/math at commit 25d68c0, licence class `author-page` (Apache-2.0), status certified. It has the same sha256 as PressureLawsAndTaggedPackets' OAI26RHE, and I reused that key and the key OAI26lib. Witnesses in the worker's extraction:

| Item | Line | Page (printed = position) |
| --- | --- | --- |
| Definition 3.4 (Gaussian width; √(2π) times the mean support function) | 5730 | p. 114 |
| Theorem 3.5 (Arithmetic tensor product formula) | 5738 | p. 114 |
| Theorem 3.27 (Euclidean product formula) | 6342 | p. 125 |
| Definition 3.55 | 9086 | p. 177 |
| Definition 3.56 | 9102 | p. 177 |
| Definition 3.57 | 9169 | p. 178 |
| Definition 3.60 | 9332 | p. 181 |
| Definition 3.61 | 9342 | p. 182 |
| Section 3.10 | 15368 | p. 301 |
| Definition 3.149 | 15400 | p. 302 |
| Lemma 3.150 | 15415 | p. 302 |
| Definition 3.151 | 15491 | p. 304 |
| Lemma 3.152 | 15506 | p. 304 |
| Section 3.11 | 15566 | p. 305 |
| Definition 3.153 | 15569 | p. 305 |
| Proposition 3.154 | 15586 | p. 305 |

Running heads at lines 5715, 15378 and 15490 confirm that the printed page equals the page position.

Three filed claims about the manuscript were confirmed by reading:
- Definition 3.151 places the rows at (J, 0), takes the trivial valuation and subtracts J·log d, with a note on J + λ/2 for the archimedean functional (lines 15491–15505).
- Proposition 3.154 gives the error C·w with an absolute C, and a sharpness clause (lines 15586–15591).
- Definition 3.4 is the same formula as §1 (lines 5730–5735).

**OAI26lib.** HeckeWeil/T/Defs.lean was fetched (author-page, certified) and recorded. It agrees with the filed §§1–2:
- `width` (lines 25–30);
- `Tariff` (lines 33–38);
- `Tariff.c` (line 61);
- `Price`, laws (1)–(6) (lines 111–127);
- `ExactPrice` (lines 130–136).

HeckeWeil/Prism/Wire.lean (lines 16–27, `WireAPI.vol_sub_call`) agrees in content with the filed §13. HeckeWeil/T/VolAPI.lean holds `VolRules`, `VolAPI` and `StripAPI`, with `good_of_nonarch` at lines 174–177, which is the strip interface that the board places in Part IX.

**Manifest and requests.** sources.toml has two entries and passes `sources check` with 0 problems. No text is missing, so I wrote no `needs-references.toml`. The filing cites no book or paper.

## 8. What the design must still do

- Read #40657 whole, and the sibling issues where target.md cites them.
- Write the README with the filed numbering, the clauses A1–A5 and the corrections G0–G10.
- For G1, check each T4 and T10 rule's route for properties of w beyond the axioms of a width function.
- Choose Suggested.lean headlines that are elaborable against the pinned libraries (target.md, Risks 6).
- Leave a note for Part II's job (#40700) on prices on sets of sites, sector prices, devices and the hinge uniqueness. target.md records this under Boundaries.
