# Package report: ArithmeticTensorProductFormulaPartIII

Deliverables: `packages/ArithmeticTensorProductFormulaPartIII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `additions.json`, `additions/adelic-height-inequality-for-flexible-prices.md` with its `.lean`, `additions/descent-of-max-norm-distances.md`, `additions/tilt-lemma.md` with its `.lean`, and this report. `design/plan.json` and `sources.toml` are unchanged: the manifest's `cited_for` lists already match the sections that cite each source, and no new source is cited.

The README carries every layer, section, Check and worked example of the accepted design: 16 layers and 35 numbered sections, with the same ids, statements and Checks. The accepted review (REV-DESIGN~5) has no findings, small corrections or format notes, so there was nothing to apply from it.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| Thermal families from an anchor: K a number field, E a finite-dimensional real inner product space, H an anchor, k dense at infinity, t > 0 give a thermal family | 14.1 | stated: `exists_isThermalFamily` |
| Recognition of the direct-sum law: a book obeying the rules with a crude bound on s splits at its shared-bit rate and folds at ρ + #s·c_C | 3.2(i) | stated: `split_and_fold_of_crude` |
| Common eigenvector lemma for dominated functions on a commutative monoid | 8.1 | stated: `exists_isDominated_monoidHom` |
| Anchors from a flat over ℚ | 7.2(b) | not statable: needs a flat |
| Thermal families from a flat, in particular for the completions | 15.1(a) | not statable: needs a flat |
| (AP) and (BAP) given flats | 15.2(b), (c) | not statable: needs flats |
| The planar statement with the planar flat of ArithmeticTensorPricesPartII §8.4(d) | 15.3(d) | not statable: needs that flat |

What the four unstatable headlines lack: a flat is a dual-test price of ArithmeticTensorPricesPartII §8.4 whose wire pseudometric is the Euclidean distance. A dual-test price is a function on placed tensors up to relabelling, subject to the transaction law. That law quantifies over asymptotic spans, which are defined by dual tests at a precision and an entropy, with c-short entries that depend on whether the field is a number field. Neither Mathlib nor Tau Ceti has this carrier at the pins, and ArithmeticTensorPricesPartII does not state it in its own Lean file either (its §8.4 says "Not stated in the Lean file"). Writing it here would be a long ad hoc encoding, which the brief excludes. The module docstring and the README's Conventions ("Formal statements") say this.

14.1 is listed as a headline although the design's Summary listed only 15.1–15.3, 3.2 and 8.1. It is the end theorem of stage C, the deep result Layers 8–14 are built to reach, and the strongest form of the main result that is statable at the pins. The Summary now states it with its hypotheses.

## Suggested.lean

Besides the three theorems, the file has only the definitions they need, with real bodies on native carriers.
- **Restated from Part I** (a board package, not importable): `Tariff` with `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm`, `Tariff.opNorm`; `coldTariff`; `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice`, `width`, `IsExactPrice`. They follow Part I's own `Suggested.lean` at board commit acab89b. `IsPrice` here extends `ObeysRules`, which is laws (1)–(4) and (6), so that 3.1's notion of obeying the rules is not a second copy.
- **Moving data.** `mapData` moves data along a map of sites. Translates, dilates and f_*L are moves along a map.
- **Layer 3.** `Crude`, `Fold`, `Split`, `labelData`, `sharedLabel`, `rate`.
- **Layer 8.** `IsDominated`.
- **Places.** `placeAbv`, `weight`, `tensorNorm` on Tau Ceti `TauCeti.GlobalNumberFields.Place`. |·|_v at a finite place is Tau Ceti `NumberField.FinitePlace.relativeAbsValue` over ℚ, and n_v uses `NumberField.FinitePlace.localDegree`.
- **Layers 1 and 4.** `powData`, `HasAdelicHeightInequality`, `IsAnchor`, `CoeffField` (bundles a `Type` with its `NontriviallyNormedField` instance), `CoeffField.tariff`, `CoeffFamily`, `CoeffFamily.DenseAtInfinity`, `PriceSpace`, `CostsAtMost`, `IsCompatible`, `IsThermalFamily`.

There is no `sorry`'d data, no `set_option`, no `lemma` and no `example`. Every declaration has a docstring.

**`PriceSpace`.** A `PriceFn` has values at arguments the laws never constrain: infinite index types and non-layouts. `PriceSpace` therefore records a price by its values at the layouts of finite index types, and requires the value −∞ at every other argument. Two normalised prices with the same real values are then equal: at a layout the value is −∞ exactly at T = 0, by law (1). So the topology induced by the real values is Hausdorff, as the README's space of prices is. Translation preserves layout-ness and finiteness, so the translation τ_e of 1.3(d)(4) maps this space to itself. The clause is stated, as in the library, as "some continuous map with the formula of τ_e preserves μ_v".

**Binder probe.** I put `#check @name` for every declaration in one scratch copy and elaborated it once. Every type was compared with its README statement. The probe found one defect: `width` and `IsExactPrice` had lost `[BorelSpace E]`, because a section variable that the type does not mention is dropped. The Gaussian width depends on the σ-algebra through `ProbabilityTheory.stdGaussian`. Both declarations now carry `[MeasurableSpace E] [BorelSpace E]` in their own signatures. All other binders matched: `IsAnchor`, `IsThermalFamily` and `exists_isThermalFamily` carry `[BorelSpace E]`, and `CostsAtMost` carries `[Fintype X]`.

**Imports.** These are the `#min_imports` suggestion restricted to `public import` lines: `Mathlib.MeasureTheory.Measure.Support`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.Probability.Distributions.Gaussian.Multivariate`, `TauCeti.NumberTheory.NumberField.Global.Places.Basic`, `TauCeti.NumberTheory.NumberField.PlacesOver.Ramification` and `TauCeti.NumberTheory.NumberField.PlacesOver.Relative`. The suggestion's private lines were left out: one named `Std.Internal.Order.Automation`, another package, and the file elaborates without them.

## Elaboration

`lake env lean` on `packages/ArithmeticTensorProductFormulaPartIII/Suggested.lean`, run from the content checkout: **3 warnings, all `declaration uses 'sorry'`** (lines 259, 281 and 489: the three theorems). There are no errors and no other messages. No Tau Ceti module needed building.

## Supplier additions

Every `gaps` entry of the plan has a record in `additions.json`.

| slug | where | id | written as |
|---|---|---|---|
| adelic-height-inequality-for-flexible-prices | ArithmeticTensorPrices, Layer 11 | §11.4 | unit + `TauCetiRoadmap.ArithmeticTensorPrices.AdelicHeightInequality` |
| descent-of-max-norm-distances | PadicFunctionalAnalysis, Layer 1 | §1.5 | unit (its Layer 1 has no Lean signatures) |
| tilt-lemma | ConvexAnalysisAndDuality, Layer 3 | §3.9 | unit + `TauCetiRoadmap.ConvexAnalysisAndDuality.le_of_forall_sum_sub_le` |
| crude-prices-fold-at-every-tariff | this roadmap | 3.2 | own section |
| composition-of-asymptotic-spans | this roadmap (belongs with ArithmeticTensorPricesPartII §8.4) | 5.2 | own section |
| cn-inequality-for-wire-classes | this roadmap (belongs with ArithmeticTensorPricesPartII Layer 6, after its §6.2) | 6.1 | own section |
| invariant-probability-by-separation | this roadmap (belongs with ArithmeticTensorPricesPartII §4.1) | 11.1 | own section |

- **Ids.** 11.4, 1.5 and 3.9 are the next free ids after each layer's last unit (11.3, 1.4, 3.8). Neither README names them in a skip sentence or after a bare section sign. `roadmaps grep '^### (11\.4|1\.5|3\.9) '` finds them in no open pull request of these three roadmaps, and no other board package's `additions.json` claims them.
- **Form.** Each unit takes its layer's form. ArithmeticTensorPrices units are `### 11.n` with prose, a `Lean:` sentence, `*Needs:*` and Checks. PadicFunctionalAnalysis units are `### 1.n` with "Target:" prose and an inline `*Needs:*`. ConvexAnalysisAndDuality units are `### 3.n` with bold headline bullets carrying the Lean name, a `*Proof route.*` and `*Needs:*`.
- **Sources and record lines.** No unit has a record line, and none cites a source.
- **Lean.** Each declaration was appended after the last line of a scratch copy of its supplier's `Suggested.lean` and elaborated there. ArithmeticTensorPrices gave no new message beyond its own ten `sorry` warnings. ConvexAnalysisAndDuality's `#check` printed the expected type and no error. The ArithmeticTensorPrices definition is stated in that roadmap's β_v = n_v·a_v convention: `normAbs` at finite places, and `archNorm w ^ n_w` at infinite places.
- **Citations.** This README cites the three ids in the routes of 4.3, 10.1 and 13.2, in the Layer 4, 10 and 13 Dependencies, in Scope and in the contracts. On Needs lines it names them by layer and title ("ArithmeticTensorPrices Layer 11 (…, the section this roadmap adds at the end of that layer)"), as the design did, because the section check writes only this README into its clone and would report an addition's id there as UNRESOLVED.

## What the README could not support

- 7.2 and 15.1–15.3 in Lean (see the headline table).
- No statement had to be weakened.

## Notions moved down from later roadmaps

None was moved by this package. Two clauses that the filed text cites from ArithmeticTensorProductFormulaPartII, a roadmap later in the merge order (line 525, against 523 for this roadmap), are stated here as the design settled:
- the recognition at a nonarchimedean tariff (3.2);
- the CN inequality for classes (6.1).

## Duplication sweep

The sweep compared objects, not names, against Mathlib and Tau Ceti at the pins, the roadmaps on main and the open heads (`roadmaps grep`). It found nothing to remove.
- **Thermal families, the adelic height inequality, the tilt lemma, the composition of asymptotic spans, the shared-bit rate, dominated functions.** No match on main or at any open head.
- **"Common eigenvector."** The matches are commuting matrices over algebraically closed fields (CommutingMatricesAndSchursBound, GeometricTopologyPartII, and others), not cones of functions on a monoid.
- **Markov–Kakutani.** The pins have only Riesz–Markov–Kakutani. There is no common-fixed-point theorem for commuting affine maps and no existence theorem for invariant probabilities, so 11.1 stays and its route keeps AmenableGroups §9.2.
- **Library names.** All 51 backticked Mathlib and Tau Ceti names of the README exist at the pins. 49 were checked by elaborating `#check @name` in two scratch files: one importing Mathlib, one importing the three Tau Ceti modules, since importing Mathlib and those Tau Ceti modules together clashes. `TauCeti.softMaximum` and `TauCeti.softMaximum_eq_zero_of_isEmpty` were checked at `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean` lines 51 and 82, whose olean is not built.

**A duplicate in a later package.** ArithmeticTensorProductFormulaPartII (board package, later in the merge order) states the CN inequality for classes as its own 4.5(f) and the folding and direct sums of crude prices as its 3.4. This roadmap's 6.1 is the same CN clause, and the nonarchimedean case of 3.2(i) is its 3.4 through the dictionary of Part I 2.4. Under the brief's rule the earlier roadmap keeps them, and Part II should cite 6.1, and compare its 3.4 with 3.2. That change is in Part II's folder, so it is listed for the maintainers and not edited here. This README's Scope names the relation for 3.2 without a supplier word.

## Ownership against open pull requests

The open roadmaps closest to this one are ArithmeticTensorPricesPartII (#6991), PlanarPricesInPositiveCharacteristic (#7654) and ArithmeticTensorPrices (main, and the revisions #5447, #7134 and #7654). Their Scope and ownership sections were read at their heads. This roadmap owns the conditional arbitrary-dimensional anchor, the thermal-family constructions, and the general statements 1.4, 3.2, 5.2, 6.1, 8.1 and 11.1, as the design settled. The two roadmaps of the family that these heads leave open were checked through the overlaps report, which found no second owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap I could read: the restated Part I names live in this roadmap's namespace.

## Changes from the design

- **Summary.** Rewritten to the package form: no section locators or Lean names, the end goal first, the headline theorems with their hypotheses (14.1 added), and 580 words, down from a 752-word first draft.
- **Conventions.** A new bullet, "Formal statements". The "Clause labels" bullet loses a sentence about the filing.
- **Lean sentences.** Added at 1.1, 1.2, 1.3, 3.1, 3.2, 4.1, 4.2, 8.1 and 14.1.
- **Process wording removed.** In 1.3 ("kept as filed"), 3.2 (the paragraph on the nonarchimedean case), 5.2 (a Check), 6.1 (the sentence on the filing) and Scope.
- **Downstream consumers.** They now name the parts by their roadmap names.
- **Supplier contracts.** The three additions are summarised and the units are under `additions/`. The Mathlib and Tau Ceti names used by `Suggested.lean` were added.
- **No statement, hypothesis, Check, id or status changed.**

## Adversarial pass

Every statement I wrote or changed. Values are computed, with logarithms natural unless "log₂" is written.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `coldTariff` nonarchimedean | x = 1, y = −1; x = 1, y = 0 | 0 ≤ max(1, 1) = 1; 1 ≤ max(1, 0) = 1 | holds (proof elaborates) | none |
| `rate` (3.1) on the one-site ℓ² size, λ = 1 | label (1, 1) | ln √2 = 0.346574; divided by ln 2 gives 0.5 = c_C | matches 3.3 with W({a}) = 0 | none |
| `rate` on a cold Euclidean price, two points 3 apart | label = wire E_ab(2) | 3·ln 2 = 2.079442; rate 3 = w({a, b}) | matches 3.3 | none |
| `split_and_fold_of_crude`, Split part | ℓ² size, one site, T₁ = (1, 0), T₂ = (0, 1) | sum value ln √2 = 0.346574; soft_(1/2)(0, 0) = 0.346574 | equality, as Split(1/2) asks | none |
| `split_and_fold_of_crude`, Fold part | ℓ² size, T₁ = T₂ = (1) | sum value ln 2 = 0.693147; soft_1(0, 0) = 0.693147; soft_(1/2)(0, 0) = 0.346574 | Fold(ρ + c_C) holds, Fold(ρ) fails, so the #s·c_C term is needed | none |
| same, nonarchimedean | entry size over ℚ with the 2-adic value, λ = 1, one site, T₁ = (3), T₂ = (4) | rate 0 and c_C = 0; sum (7) has value ln abs(7)₂ = ln 1 = 0; soft_0(ln 1, ln 1/4) = max(0, −1.386294) = 0 | Fold(0) is the ultrametric inequality | none |
| `Crude` with c = −∞ | all T_i = 0 | sum 0, value −∞ ≤ −∞ + w·ln m = −∞ | consistent with law (1) | none |
| `Fold` on the empty family | I empty | value of 0 is −∞; soft of the empty family is −∞ | holds | none |
| `exists_isDominated_monoidHom` | p(gⁿ) = (2ⁿ + 1)/2 | p(g) = 1.5, p(g²) = 2.5, q(g) = 2; at b = 2.1: 1.5 < 2.1, 2.5 < 4.41 | conclusion holds for n ≥ 1 | none |
| same, trivial monoid | M = {1}, p(1) = 1 | q(1) = 1; b = 1.5: 1 < 1.5ⁿ for n ≥ 1 | holds | none |
| `IsDominated` forces q ≥ 0 | a = −1, no b_i | −p(xz) ≤ 0 for all z gives −q(x) ≤ 0 | so b > q(x₀) ≥ 0 means b > 0 | none |
| `HasAdelicHeightInequality`, non-example | Q ≡ −∞, K = ℚ, s = {∞, 2}, a ≡ −1, Z = Tⁿ | error 0 ≤ e⁻ⁿ; sum of n_v·a_v = −1 − 1 = −2 < 0 | Q ≡ −∞ fails it, as 4.1 says | none |
| same, Z = 0 | K = ℚ, T = (1, 1), s = {∞}, a_∞ = ln √2 | error ‖Tⁿ‖ = 2^(n/2) = e^(n·0.346574); sum 0.346574 ≥ 0 | consistent | none |
| `weight` over ℚ(i) | complex place; above 2 (e = 2, f = 1); 3 inert (f = 2); above 5 (two places) | 2/2 = 1; 2/2 = 1; 2/2 = 1; 1/2 + 1/2 = 1 | the weights above each p sum to 1 | none |
| `placeAbv` at the place above 2 of ℚ(i) | x = 1 + i; x = 2 | adicAbv = 1/2, root 0.707107; adicAbv(2) = 1/4, root 1/2 = abs(2)₂ | extends the 2-adic value | none |
| `tensorNorm` | ℚ(i), T = (1, i) | complex place √2 = 1.414214; above 2: max(1, 1) = 1 | as in the 1.1 Check | none |
| `CoeffField.tariff` | ℂ at a complex place, t = 2; a finite place | corr = 1 = t/2; corr = 0 | c_C as in 1.1 | none |
| `IsCompatible` upper bound | one element x = 1 + i, complex place, t = 1 | P(x) = ln √2 = 0.346574; H(x) + t·ln‖x‖ = 0 + 0.346574 | equality, as the 1.3 Check says | none |
| `IsThermalFamily` product clause | one element x = (1 + i)/3 over ℚ(i), t = 1 | gains −0.752039, −0.346574, +1.098612; sum −0.000001 (rounding) = 0 | the product formula | none |
| `PriceSpace` is Hausdorff | two normalised prices with equal real values | at layouts −∞ exactly at T = 0 (law (1)); −∞ elsewhere by the normal form | the map to real values is injective | none |
| `mapData` along a translation | L on E, e | site b sees L(b − e), from the one point over b | the translate of 2.3 | none |
| `IsAnchor` subadditivity | wire on q letters, f = g placing it at 0 and 1 on a line | f + g gives distance 2: 2·ln q ≤ ln q + ln q | equality | none |
| `width` binder | `#check @width` | before: no `[BorelSpace E]`; after: present | σ-algebra fixed | fixed |
| Summary headline, eigenvector | 8.1 | "q(x₀) ≥ lim sup p(x₀ⁿ)^(1/n)" follows from "p(x₀ⁿ) < bⁿ eventually for b > q(x₀)" | agrees | none |
| ArithmeticTensorPrices §11.4 ⇒ height inequality | ℚ, T = (1, 1) | added rate a_∞ = log₂ √2 = 0.5 = arch(T) | the conclusion is that of §11.1 | none |
| §11.4 ⇒ archimedean obstruction | ℚ(√2), two real places | n = 1/2 + 1/2 = 1, so −α·1 ≥ 0 contradicts α > 0 | implication holds | none |
| §11.4 in β form (Lean) | finite v: abs ≤ 2^(n·a) and normAbs ≤ 2^(n·n_v·a); infinite: archNorm ≤ 2^(n·a) and archNorm^(n_w) ≤ 2^(n·β) | equivalent, since n_v > 0 | same predicate | none |
| PadicFunctionalAnalysis §1.5 | ℚ → ℚ₃, T = (1, 0), U = (3, 1) | a = 1/3: residual (0, −1/3), norm 3; b = 0: norm 1 ≤ 3; best over ℚ₃: min over a of max(abs(1 − 3a), abs(a)) = 1 at a = 0 ∈ ℚ | holds | none |
| §1.5, K a field | ℤ → ℚ_p, T = (1), U = (p) | a = 1/p: residual 0; integral b: abs(1 − bp) = 1 | the field hypothesis is needed | none |
| ConvexAnalysisAndDuality §3.9 | ℤ, f = abs, x = (1, 1) | largest sum of differences 2 ≤ 2 = f(2) | equality | none |
| §3.9 sharpness | ℝ² Euclidean, e₁, e₂ | f(e₁ + e₂) = 1.414214 = b; f(u) − f(u − e₁) = 0.414214 < 0.707107 = g(e₁) | the premise must pass to the tilt | none |
| §3.9, m = 0 | empty family | premise 0 ≤ b; f(0) = f(0 • 0) = 0 ≤ b | holds | none |
| §3.9 route: the tilt is finite and decreasing | φ subadditive and ℕ-homogeneous | φ(z + (n+1)y) − (n+1)φ(y) ≤ φ(z + ny) − nφ(y); bound below −φ(−z) from φ(ny) ≤ φ(z + ny) + φ(−z) | both hold | none |

The 1.4 nonarchimedean Check value from the design is unchanged: abs(3)₂, abs(4)₂ ≤ 1 and 1 = abs(4 − 3), so the maximum is 1 and ln 1 = 0. The remaining Checks of the design are unchanged and were recomputed in the accepted review.

## Dependency check

```text
depcheck: 71 roadmaps, 262 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. This roadmap is in the merge order (after PlanarPricesInPositiveCharacteristic).

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against ac8473df00a2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Disclosure: ArithmeticTensorPricesPartII (#6991) is not in the list of heads read. The content script exempts every citation of a roadmap it does not know once the name stands before a locator word anywhere, and the README writes "ArithmeticTensorPricesPartII §9.0(a), route step 2". The text is kept, since rewording to defeat the exemption would change nothing about the citations. To check them anyway, I made a scratch shared clone of content main ac8473d, committed into it:
- the head READMEs of ArithmeticTensorPricesPartII (#6991 at 571f6d5) and PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d);
- Part I's README at board commit acab89b;

then committed this README on top and ran `check_sections.py --base <the supplier commit> --roadmap ArithmeticTensorProductFormulaPartIII`. Results:
- 0 CYCLE, 0 UNRESOLVED, 0 HELD: "0 errors".
- Negative control: changing one `ArithmeticTensorPricesPartII §§8.4, 9.0` to `§§8.4, 9.97` gave "UNRESOLVED … ArithmeticTensorPricesPartII §9.97: not in the README", so the check reads the heads.
- The reader's `Tree.refs` resolved 121 citations to Part I's sections. None of Part I's bare ids (1.3, 2.1–2.5, 3.1, 3.2) was read as one of this roadmap's own.
- The only unresolved references are the three addition ids, in prose and Dependencies.

The clone was deleted.

## Other checks

- **Full gate on a scratch copy** of README.md, Suggested.lean and metadata.toml: every count 0 (readme-ids-missing, statement-hygiene, imports, sorry-data, residue, metadata, layer-ids, target-ids, depcheck…), except `git=1`, which is the scratch copy's lack of a repository.
- **Worker's citation-sign reader** (`depgraph.sign_problems`): `[]`.
- **Additions check** (`additions.package_problems` against content main): `[]`.
- **File and manifest checks** (`board.file_problems` on every deliverable, `gates.manifest_text_problems`): no problem.
- **`roadmaps resolve`.** The only citations found nowhere are PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9, the planned additions. No Lean name was found nowhere.
- **Main moved during the job** (ac8473d to 8b25995 and later). The new commits are progress reports. `git diff` shows no change to ArithmeticTensorPrices, PadicFunctionalAnalysis, ConvexAnalysisAndDuality, LargeDeviations, ClassicalErgodicTheory, AmenableGroups or `lake-manifest.json`.

## Filed text

| filed section | where in the roadmap | carried |
|---|---|---|
| §1 coefficient fields, compatible prices, thermal families, (AP), (BAP) | 1.1–1.3 (with 1.4 added) | reworded; all six thermal clauses, the quantifier order of (AP) and (BAP) and the Check kept |
| §2 flats, pull-backs | 2.1 | reworded; the status and remark kept |
| §3 books and recognition | 3.1–3.3 | reworded; the nonarchimedean reading through ArithmeticTensorProductFormulaPartII §3 is stated here, since Part II is later in the merge order (design ownership) |
| §4 adelic height inequality, anchors, remarks | 4.1–4.3; addition ArithmeticTensorPrices §11.4 | reworded; the filed addition to AP §11.1 is the new section §11.4 at the end of that layer |
| §5 square devices give the height inequality | 5.1–5.3 | reworded; the filed addition to AP2 §8.4 is own section 5.2, since that supplier is a pull request |
| §6 minimal flats | 6.1–6.3 | reworded; the CN clause filed from ATPF2 §4 is own section 6.1 |
| §7 exact prices from homogeneous flats; anchors | 7.1–7.2 | same |
| §8 common eigenvector lemma | 8.1 | same; status "general statement, to move to a roadmap of its own" kept |
| §9 fair books and candidates | 9.1–9.2 | reworded |
| §10 a candidate for every tensor | 10.1; addition PadicFunctionalAnalysis §1.5 | reworded; the filed addition to PFA §1.3 is the new section §1.5 at the end of Layer 1 (its §1.3 exists, so the id is the next free one) |
| §11 stationary laws by separation | 11.1–11.3 | reworded; the filed addition to AP2 §4.1 is own section 11.1 |
| §12 integral to all tensors | 12.1 | same |
| §13 parity probe | 13.1–13.2; addition ConvexAnalysisAndDuality §3.9 | reworded; the filed addition to CAD §3.1 is the new section §3.9 at the end of Layer 3 |
| §14 thermal families from an anchor | 14.1 | same; stated in Lean |
| §15 arithmetic statements given flats | 15.1–15.3 | same, with the dimension-by-dimension form and the planar corollary made explicit |
| §16 manuscripts | 16.1–16.2 | reworded; printed numbers and pages replace build/main.tex line numbers |

**End goal.** The Summary names the filed end goals (TentSums…, RankAndOrderOfVanishing…, TorsorPoints…) in its first sentence and how they are reached in its second.

**Statuses.** All are kept as filed: definitions, T1, T2, "general statement" and "the manuscripts state". No row is NOT CARRIED, and no earlier repair corrected a filed statement.

**Citations of other roadmaps.**
- ATPF §§1–3 are cited as Part I's 1.1–3.2, the numbering the board placed them under. Part I is the board package ArithmeticTensorProductFormula; there is no rename.
- The filed ATPF2 §§3, 4 are not cited: Part II is later in the merge order, and its clauses are stated here (above).

## Beyond the filed text

- 1.4: compactness of the space of prices at every tariff, from the design.
- The Lean statements and their definitions, including `PriceSpace`'s normal form.
- The Checks of the three addition units: the Z_v = 0 consistency and the added infinite rate for §11.4; the two descent instances for §1.5; ℤ with abs, the sharp Euclidean instance and m = 0 for §3.9.
- The added contract names for the Lean file.
- The Summary's anchor-to-thermal-family headline (14.1, filed as a section, now also a headline).

## Doubts about the filed text

- **§§4, 10, 13: filed addition ids.** The filed additions name existing ids for new statements: "the addition to PFA §1.3" and "the addition to CAD §3.1". New sections get the next free ids, PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9. The filed AP §11.1 addition is likewise ArithmeticTensorPrices §11.4. This corrects plain slips of placement, not statements.
- **§2 remark: the planar case.** The filed remark says statements in dimension ≤ 2 take the flat as a hypothesis. The design's 15.3 adds the planar consequence with ArithmeticTensorPricesPartII §8.4(d)'s status, as an added target beside 15.1 and 15.2. 15.1 and 15.2 stay as filed.
- No filed statement is believed false.

## For the maintainers

- **Part I citations.** This README cites Part I (ArithmeticTensorProductFormula, a board package with neither a content pull request nor a place on main) without the section sign: "ArithmeticTensorProductFormula 2.3". It repeats the name before each id, as the accepted design and the Part II package do, because the section check reports the signed form as "no roadmap has that name". Restore the signs mechanically once Part I reaches main or a pull request.
- **Duplicate clauses in Part II.** ArithmeticTensorProductFormulaPartII (later in the merge order) states this roadmap's 6.1 as its 4.5(f), and the nonarchimedean case of 3.2(i) as its 3.4. Under the merge order this roadmap keeps both, and Part II should cite 6.1, and compare its 3.4 with 3.2.
- **A write to the content checkout.** While checking whether main had moved, I ran one `git fetch` in the content checkout. It updated remote-tracking refs only; no working-tree file changed.
