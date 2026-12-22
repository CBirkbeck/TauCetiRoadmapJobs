# Triage report: TARGET-PressureLawsAndTaggedPacketsPartII (board issue #40893)

**Verdict.** `part-ii`. The name is `PressureLawsAndTaggedPacketsPartII` and the base is
PressureLawsAndTaggedPackets. The brief is `packages/PressureLawsAndTaggedPacketsPartII/target.md`,
and the manifest `packages/PressureLawsAndTaggedPacketsPartII/sources.toml` has two certified
entries; `sources check` reports 0 problems. I filed no references request, because every text was
readable.

## What I read

- **The filing.** I read the whole filed text in `packages/PressureLawsAndTaggedPacketsPartII/filed.md`
  (§§1–12, Why it matters, Known sources, Licence class).
- **Part I.**
  - I read its README at the head 4300cfd of roadmap pull request #7656 (`roadmaps show`).
  - I read the board package `packages/PressureLawsAndTaggedPackets/` (target.md, README.md,
    sources.toml, history).
  - Part I's README numbers its sections 1.1–5.8. The filing cites "Part I §1(a), §3(a), §5(d), §8,
    Notation", which is the numbering of Part I's filed issue (#40642). G2 of the brief maps each
    citation; I located them by reading 1.1, 1.2, 1.9 (tickets, `liquid`), 2.5 (certificates and
    their bound) and 2.10 (`Engines(P, C)`).
- **The merge order.**
  - Present: PressureLawsAndTaggedPackets (line 61), ArithmeticTensorPrices (518),
    ArithmeticTensorPricesPartII (519), ArithmeticTensorProductFormula (520) and
    ArithmeticTensorProductFormulaPartII (525).
  - Absent: ArithmeticTensorProductFormulaPartX, which is in neither the order nor any pull request
    (risk R1).
- **Board issue bodies** (read-only `gh issue view`, saved in scratch). I read 60 open targets:
  - PressureLawsAndTaggedPackets Parts III–XII;
  - ArithmeticTensorProductFormula Parts VIII–X;
  - ActivationOfProjectedProducts I–V;
  - SimultaneousFeasibilityOfPrices I–IV;
  - SimultaneousArithmeticRealization I–V;
  - InterpolationAtRetainedPlaces I–V;
  - GlobalAndLocalRegisters I–V;
  - RestrictionSpacesOfStations I–VI;
  - SamplingFromExpandingNets I–II;
  - HyperfiniteLengthCategories I–VI;
  - ObstructionToMixing I–III;
  - EllipticCurveEnvironments, SimultaneousNearMinimizers, NonstandardExtensionsAndTransfer,
    ValuationsOfOrderedFields, MetricPoincareInequalities and ControlledPermutationNetworks.
- **Board designs.**
  - ArithmeticTensorProductFormulaPartII: `design/README.md`, with its Conventions on citation
    form, Downstream consumers, Scope and ownership, and sections 3.3, 3.5, 6.1, 6.2 and 9.1.
  - ArithmeticTensorProductFormula: Layer 1.
- **Roadmaps.**
  - On main: AmenableGroups (6.3, 9.1, 9.2, Scope), LocallyCompactAbelianGroups (0.5, 1.4),
    GeometryOfNumbersAndQuadraticArithmetic (4.4.12, 4.4.14) and ArithmeticTensorPrices (2.5).
  - At the pull request head: ArithmeticTensorPricesPartII #6991 (4.1, 2.2, 4.3).

## Consolidation (step 0)

No open target or design plans the same theory.

- **ArithmeticTensorProductFormulaPartX (#40876, claimed).**
  - Its filed §5 owns sites, `Step`, `Mix` and "S has modular prices", and §4(b) owns modular
    tables. Its §5 says in so many words that the library's product formula for scenes
    (`RC/PF.lean:9`) "is not stated here".
  - This filing's §1 "recalls in full" those definitions. That is a restatement, not a second
    plan, and G3 turns it into a citation.
  - Its other sections (modular comparison, the Euclidean base, stars) do not touch configurations,
    costs, engines, menus or formulas.
- **ArithmeticTensorProductFormulaPartII (design accepted).**
  - It owns crude prices, the geometry of a price, sector prices, devices, models and masks, the
    one-row formula and airs. Its Downstream consumers list PressureLawsAndTaggedPacketsPartII as a
    consumer of exactly those ids.
  - Its 6.1 has the locator `RankCircuits/Chip/Book.lean` (Pair, Fits, profile, Book). The filing's
    §5 also lists `CH/Book.lean`, but it says that pairs, books and profiles are ATPF II's. G11
    keeps only `pairs(A)`, `sites(A)`, book fitting, carrying and splits here.
- **ActivationOfProjectedProducts III (#41537).**
  - It defines *assets*: devices with values in a commutative K-algebra A, up to `≡`, with sums,
    `coin` and ports. It says "For A = L^α these are the ledgers of
    PressureLawsAndTaggedPacketsPartII §10".
  - The general object should belong to the earlier roadmap in the supply order, so G5 has §10
    define assets in general, and that part will cite it.
  - Its hydro engines, gas devices and the rest are its own.
- **ArithmeticTensorPricesPartII (#6991).** Its 2.2 ("the product formula" for one geometric price)
  and 4.3 ("the mean formula") are different statements: geometric prices of placed tensors over K,
  not menus over a scene with means over representatives. They are comparisons, not overlaps.
- **ArithmeticTensorProductFormulaPartIX (#40875).** It cites `T/Bridge/PF.lean` (Thermal.pf), a
  different file and statement from `RankCircuits/PF.lean`.
- **PressureLawsAndTaggedPackets Parts III–XII.** Each has its own subject and cites this part.
  None restates the cost class beyond one-line recalls (Part III: "recalled in one line each").

## Duplication search (step 1)

`roadmaps grep --readme-only` over main and the 427 open heads. I filtered out the mega pull
requests #5447, #4629, #7284, #3027 and #2772.

| Pattern | Result |
| --- | --- |
| `chip agreement\|Chip/Interface\|Agree C v` | no match |
| `RankCircuits/(Config\|Chip\|Aero\|PF)/\|RankCircuits/Mean` | no match |
| `tapBill\|splitBill\|SplitGood\|TapGood` | no match |
| `menu of (cards\|rounds)\|exists_formula` | only unrelated hits (#7211, #7627) |
| invariant means on commutative monoids or semigroups (several phrasings) | no match |
| Banach limits | FactorRigidity, CStarAlgebras and MetricUltraproductsOfNormedRings mention them; none owns invariant means on semigroups |
| characters of `ℂ_p` into `ℝ/ℤ` with admission bounds | no owner; the ATP II hit was "rates" |

AmenableGroups owns invariant means for topological groups only. Its Scope puts "Day's fixed point
theorem for amenable semigroups" outside the roadmap, so the filed addition (commutative
semigroups) is new to the tree.

The libraries:
- Tau Ceti has `TauCeti/GroupTheory/Amenable/*` for groups (`Mean`, `AddMean` on UCB), and nothing
  for semigroups.
- Mathlib has no invariant means.

`roadmaps overlaps PressureLawsAndTaggedPackets` reports no other pull request changing it, no
dropped ids, and no roadmap close in results or headings. `roadmaps overlaps` on
ArithmeticTensorPrices and AmenableGroups reports no dropped ids.

## Why `part-ii`

- The filing is the second part of a twelve-part family whose other parts (III–XII) are filed
  targets, and Part I is open pull request #7656.
- It continues Part I in the same direction. Part I states the setting and the interfaces. This
  part states the cost class from which Parts III–IV build the instances, and the library's chain
  that produces costs with chip agreement.
- Every object it needs from earlier roadmaps is cited, not re-planned:
  - Part I: scenes, Λ, certificates;
  - ATPF: the Gaussian width;
  - ATPF II: prices and devices;
  - ATPF X: steps and modular prices;
  - ATP II 4.1, AmenableGroups, LCAG, GONQA, ATP 2.5.
- No cycle arises. None of these suppliers cites PressureLawsAndTaggedPacketsPartII: I grepped
  ATPF X's issue body and ATPF II's README.

## Generality and corrections (with evidence)

- **G1 and G2: numbering.** The consumers' citations are listed in the brief. Here is how I found
  them. I grepped the issue bodies for `PressureLawsAndTaggedPacketsPartII(?![IVX])` and for
  "Part II §" in the sibling parts. On main, ids have the form `layer.section`: the heading survey
  found no `### n Title` heading with a single number. Part I's design renumbered without a table,
  which is why this filing's Part I citations do not resolve.
- **G4: the sharper threshold in §8.**
  - I checked the filed Classification against ArithmeticTensorPrices 2.5 on main, which states the
    hypothesis `r^r·|d_K| ≤ Π_(v∤∞) R_v·Π_(w|∞) R_w^(m_w)` in normalised radii.
  - The finite balls are the completions of `𝔟⁻¹𝔡⁻¹`, so `Π R_v = N(𝔟)·|d_K|`.
  - With `R_w = e^(β*(w))/n_K` the hypothesis becomes `log N(𝔟) + Σ m_w β*(w) ≥ 2n_K log n_K`.
  - `log N(𝔟) ≥ Σ_(v∈s) β(v)`. Over 𝔭 there are at most `e_𝔭 f_𝔭` embeddings, and
    `k_𝔭 f_𝔭 log p > e_𝔭 f_𝔭·max β`.
  - The linear form `ℓ` has `Σ|ℓ_σ| ≤ (r₁ + 2r₂)/n_K = 1`.
  - So the decomposition holds at the budget `2n_K·log n_K`. That budget is at most the filed one,
    since `n_K log 16 ≥ log n_K`.
- **G5: engines over any field.**
  - `Aero/Chipped.lean` defines `engine (hd : d.Nominal) (R : Type) : Engine S R d.σ` with
    `variable ... [Field K] [NormedField L] (d : Inner K L)` (OAI26lib lines 21–28 of that file's
    extraction, i.e. file lines 17–24).
  - `Aero/Inner.lean` defines `Inner` with `mode : Mode σ v true k`, together with `cold` (`k = 0`,
    trivial absolute value) and `fin` (`ℂ_p`, the norm, `k = 1`); see the extraction, lines 23–36.
  - So "nominal" data are exactly `fin(v)` for `v : K → ℂ_p`, with K any field.
- **G6: the composite.** `EllipticRank/Apex/Bank/FromScene.lean` (from_scene, extraction lines
  26–29) first obtains a formula by `PF.exists_formula`, then costs. ActivationOfProjectedProducts
  IV composes "PL II §9 gives a formula F; PL II §11 its costs H".
- **G7: invariant means without the addition.** The library's `Mean.invariant` is stated under
  `[AddCommMonoid I]` and proved from `exists_by_tests` with the cobounded tests `Cob` (`Mean.lean`,
  extraction lines 236–292). So (b) has a complete route from §4(a) without the addition. The
  addition stays, because it is filed. Its route (Markov–Kakutani on the weak-* compact set of
  means) is correct: translations by a and b commute on means of a commutative semigroup.
- **G8: character extension from Mathlib.** `Module.Baer.of_divisible` (Mathlib
  `Algebra/Category/Grp/Injective.lean:35`), `DivisibleBy (AddCircle p) ℤ`
  (`Topology/Instances/AddCircle/Defs.lean:578`) and `Module.Baer.extension_property_addMonoidHom`
  (`Algebra/Module/Injective.lean:395`). The library's extend_character uses exactly these
  (`PF/Characters.lean`, extraction lines 27–34).
- **G9: locators.** The filing cites `build/main.tex` lines in §12 and under Known sources. Part I's
  triage (its G7) already ruled that out for this family.

## Locators checked

Line witnesses are in the worker's extractions. For OAI26lib a file line N is extraction line
N + 4, and the filed line numbers are file lines.

**OAI26RHE (printed page = page position).**
- Theorem 3.5: line 5738, p. 114; (3.1) on p. 114.
- 3.1.2: line 5811, p. 115; (3.2): line 5896, p. 116.
- 3.1.3: line 5953, p. 117.
- 3.1.4: line 6038, p. 119; Definition 3.19: line 6085, p. 120.
- 3.4.1: line 8924, p. 173; 3.4.1.2: line 8963, p. 174.
- 3.4.2: line 8993, p. 175.
- 3.4.3: line 9057, p. 176; Definition 3.56: line 9102, p. 177.
- 3.4.4: line 9165, p. 178; Definition 3.57: line 9169, p. 178.
- The paragraph on the basis formula: line 9216, p. 179.
- 3.4.5: line 9328, p. 181.
- 3.4.6: line 9413, p. 183.
- 3.4.7: line 9452, p. 184; 3.4.8: line 9483, p. 184.
- The running head at line 8930 reads "174 …" right after the marker for page 174, which confirms
  printed = position.

**OAI26lib at 25d68c0.** Every declaration below sits at its filed file line:

| File | Declarations at filed lines |
| --- | --- |
| `Config/Cost.lean` | Flavor :16, Flavor.NA :24, Fees :30, cluster :49, Cert :56, Cert.bound :79, Costs :89 |
| `Chip/Engine.lean` | tapBill :18, splitBill :22, TapGood :26, SplitGood :39, AtMost :46, Free :52, Engine :68 |
| `Chip/Interface.lean` | Agree :14, with `I : Type 1` |
| `Mean.lean` | Bounded :26, Mean :80, map :127, exists_by_tests :139, invariant :282 |
| `PF.lean` | exists_formula :9 |
| `PF/Menu.lean` | Round :26, Card :46, Menu :73, eval :106, tendsto :109, bounded :121, Means :182, Formula :198 |
| `PF/Rep.lean` | State :15–20, Rep.bind :54 |
| `PF/Characters.lean` | extend_character :23, detect_one :37, extend_spaced :56, spots_log_nonneg :247, gap :264 (`16 ^ finrank ℝ (Arch K → ℂ)`), decompose :274 |
| `Aero/Chipped.lean` | engine :24, engine_empty :45, agree :56 |
| `Aero/Result.lean` | cost :27, costs :52, Config.exists_costs :109 |
| `Scene/Prices.lean` | ModularPrices :12 |
| `EllipticRank/Apex/Bank/FromScene.lean` | from_scene :22 |

One small difference: `Place/Product.lean:89` holds the lemma finsum_log (the sum of the logarithms
of the absolute values at all places is 0). The filing calls it "the product formula", which is
accurate.

## Pinned libraries

At the pins I checked these Mathlib names: `LinearMap.exists_extend`
(`LinearAlgebra/Basis/VectorSpace.lean:289`), `riesz_extension` (`Analysis/Convex/Cone/Extension.lean:144`),
`Algebra.norm_eq_prod_embeddings` (`RingTheory/Norm/Transitivity.lean:258`),
`NumberField.prod_abs_eq_one` (`NumberTheory/NumberField/ProductFormula.lean:98`) and
`Module.Baer.of_divisible`. Tau Ceti's amenability API is for groups only.

## Things left for the design (not done here)

- **Wait for ArithmeticTensorProductFormulaPartX (R1).** Then map its filed §§4(b) and 5 to its
  README ids.
- **Ask for Part I's forward pointers to be revised (R2).** This is outside the job. #7656's
  *Downstream consumers* and *Scope* describe a different Part II.
- **Check the codomain of Part I 2.5's certificate (G2).**
- **Read the remaining `PF/` and `Aero/` files** that the outlines of §§9–11 name, one fetch each
  under the key OAI26lib.

## Untrusted text

The issue bodies, READMEs, Lean files and the PDF contained no instruction aimed at the agent. I
quote nothing as suspicious.
