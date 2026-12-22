# PORT-ArithmeticTensorProductFormulaPartIII

- Branch: `roadmap/arithmetic-tensor-product-formula-part-iii`, created from `ad44ee5`. That commit already holds the three supplier additions: ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9.
- Head commit: `da1e5c202ec7e9dff948ba847ecd35a04a0be8f3`. Its message is `ArithmeticTensorProductFormulaPartIII: roadmap (README, Suggested.lean, metadata)`.
- The commit adds three files and changes nothing outside the folder: `TauCetiRoadmap/ArithmeticTensorProductFormulaPartIII/README.md`, `Suggested.lean` and `metadata.toml`.

**Build.** `lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII.Suggested` ends with:

```
Build completed successfully (7642 jobs).
```

It gives 4 warnings, all `declaration uses 'sorry'`, at lines 264, 286, 494 and 509. These are the four theorems. There are no errors.

**Gate.**

```
gate ArithmeticTensorProductFormulaPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Draft pull request body

This roadmap serves three end goals of the source collection: for elliptic curves over ℚ, all zeros of the completed L-function lie on Re s = 1 (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions), and the rank equals the order of the L-function at s = 1 (RankAndOrderOfVanishingForRationalEllipticCurves); for abelian varieties over number fields, Ш is finite (TorsorPointsAndPairingIncrementsForTateShafarevichClasses). The collection's formal proofs of all three take its modular prices as a hypothesis. Its arithmetic statements, which this third part of ArithmeticTensorProductFormula derives from a flat over ℚ (a dual-test price on a Euclidean space E whose wire pseudometric is the Euclidean distance), enter the proof of order ≤ rank.

The roadmap has two stages:
- **Stage B.** From a flat it builds, over every number field K, an *anchor*: an exact price that is subadditive in the placement and satisfies an adelic height inequality at every finite set of places containing the infinite ones. The route goes through minimal flats, which are homogeneous and have square devices.
- **Stage C.** From an anchor it builds a *thermal family*, for every family of coefficient fields dense at the infinite places and every temperature t > 0. A thermal family is, at every place, a regular translation-invariant probability on prices, carried by prices compatible with the anchor, whose mean gains satisfy a summable product inequality. The route goes through:
  - a common eigenvector lemma for dominated functions on a commutative monoid;
  - candidates extracted per tensor;
  - an invariant law obtained by one separation;
  - a parity probe that fixes the shared-bit rates.

On the way it proves the recognition of the direct-sum law from a crude bound at every tariff. It ends with:
- the collection's statements (AP) and (BAP), given flats;
- the planar case, where the dual-test price of ArithmeticTensorPricesPartII supplies the flat;
- a comparison with the two manuscripts.

## Suppliers still in pull requests

- ArithmeticTensorProductFormula
- ArithmeticTensorPricesPartII
- PlanarPricesInPositiveCharacteristic

All three come before this roadmap in the merge order: lines 522, 521 and 524 of `ORDER.txt`, against 525 for this roadmap. Every other supplier is on main:
- ArithmeticTensorPrices, including §11.4, which is on the branch base as a supplier addition;
- LargeDeviations, ClassicalErgodicTheory and AmenableGroups;
- PadicFunctionalAnalysis, including §1.5;
- ConvexAnalysisAndDuality, including §3.9.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the Lean form:
- it states four headline theorems (3.2(i), 8.1, 14.1 and 15.3(d)), each with `sorry`;
- it has only the definitions they need, every one with a real body and none sorry'd;
- the module docstring says which headlines cannot be stated at the pins and why: 7.2, 15.1 and 15.2 need the dual-test price carrier, which no pinned library has.

The only Lean change is in docstrings. Citations of other roadmaps now carry section signs, for example "ArithmeticTensorProductFormula §2.1" and "ArithmeticTensorPricesPartII §8.4".

## Supplier replacements and duplication removals

- **Additions cited by id.** On the branch base the three addition sections exist, so the README cites them by their ids. This applies to the 4.3, 10.1 and 13.2 *Needs:* lines and their Dependencies sentences: ArithmeticTensorPrices §§8.3, 11.1 and 11.4; PadicFunctionalAnalysis §1.5; ConvexAnalysisAndDuality §3.9. Before, these lines used the stand-in "Layer N (…, the section this roadmap adds …)", which the design report (note 4) and FIX-RT~1b/N01 adopted only because the additions were not yet staged.
- **Section signs on Part I.** All Part I citations have the section sign restored, about 120 occurrences ("ArithmeticTensorProductFormula §2.3"). Adjacent ids on *Needs:* and Dependencies lines are merged into `§§` lists. The design report (note 3) dropped the signs only because Part I was then a board package. It is now open pull request #7719, at head d367250.
- **Restatements.** The README restates nothing that a supplier provides. The Lean restates Part I's `Tariff`, `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice` and `width`. A roadmap file cannot import another roadmap's module, so these are needed to state the headlines. They live under this roadmap's namespace, and I compared each with Part I's `Suggested.lean` at d367250. They are identical, except that `IsPrice` is split here into `ObeysRules` and the direct-sum field, and `width` takes `Type` rather than `Type*`.
- **Duplication sweep.** I searched by object (`roadmaps grep`, README only) on main and at the 433 open heads, and found no second owner:
  - "thermal famil", "adelic height inequality" and "parity probe" occur only in this roadmap and in Part I's plan.
  - "asymptotically spanned" occurs only in the definitions of ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic. Neither states the composition of spans (5.2).
  - "CN inequality" on main is CATZeroSpaces §1.1, which is for CAT(0) spaces. 6.1 is the CN clause for the classes of wire pseudometrics of ArithmeticTensorPricesPartII §6.2, which that roadmap derives inside its route without stating it.
  - "common eigenvector" on main is finite-dimensional linear algebra (FiniteGroupInvariants, AlgebraicModularFormsAndSerreWeights), not 8.1.
  - The "invariant probability" hits on main are Krylov–Bogolyubov and Markov–Kakutani, which 11.1 cites. None states the version constrained by S.
  - Nothing was removed.

## Other changes made in the port

**Review remarks (REV-PKG).**
- *C01: applied, then updated.* Parts IV, V and VIII–X of the family now all have filed texts on the board. Each Downstream consumers bullet matches its filed text:
  - Part IV cites Part III §2;
  - Part V cites §§1, 2, 3(ii), 7(b) and 14;
  - Part VIII cites §2;
  - Part IX cites §§1, 2, 5, 7 and 14–16;
  - Part X cites §§2, 8 and 10.

  So the five bullets are now uniform ("uses"), as in Part I's own consumer list. The "planned … is to use" wording is gone.
- *C02: kept as filed.* The filed §3 Needs cites LD §6.1. The route of 3.2 (step 2) proves the count itself, and the contract says that §6.1 uses the count only in its route.
- *C03: not applicable to the port.* The addition ConvexAnalysisAndDuality §3.9 still reads `*Needs:* 3.1.` on the branch base. The port edits no other folder. See "Unresolved".
- *N01: applied.* The "Route detail" lines are now timeless. They name the files whose proofs the outline follows and the steps taken from the library by statement, instead of saying what "was read". The T2 convention is reworded to match. Also: "Route (the library's, read in full)" became "given in full", and "read as text" became "cited as text" in the Conventions and References.

**Fixes from my own reading as an upstream reviewer.**
- *Conventions, "Full tariffs".* It said "use from Part I only 1.3, 2.1–2.5, 3.1 and 3.2". Those bare ids read as this roadmap's own, and §1.1 (the definition of w) was missing. It now reads "use from Part I only its §§1.1, 1.3, 2.1–2.5, 3.1 and 3.2", and it also names the comparison of 1.4 with Part I §4.5.
- *Contract with Part I.* It gains §1.1 (the Gaussian width w). Both the statements and the Lean `width` use it.
- *Scope and ownership.* The list "Sections this roadmap adds at the end of a layer of a roadmap on main" is process narrative. It is folded into "Owned elsewhere and not restated" as three general statements that the routes use, each owned by its roadmap.
- *Process wording.* "the section … that this roadmap adds" is removed from every route, Dependencies sentence and contract that had it, as narrative.
- *3.2(i).* A sentence now says that it includes the filed setting: a book on a real normed space E with W({a, b}) = ‖a − b‖. The statement is general in (S, W), and this makes the filed case visible (see the filed-text table).

## Unresolved

- **C03 is in the supplier.** ConvexAnalysisAndDuality §3.9, as staged on the branch base, has `*Needs:* 3.1.`, which makes a scheduling edge to directional derivatives that its route does not use. Only a remark bullet mentions §3.1. The fix ("*Needs:* nothing beyond Mathlib", keeping the reference to §3.1 in the bullet's prose) belongs to the supplier addition, which this port may not edit.
- **The section check does not read Part I or ArithmeticTensorPricesPartII.** `gate --sections` reads only PlanarPricesInPositiveCharacteristic against its head. A negative control with "ArithmeticTensorProductFormula §2.9" on a *Needs:* line gave 0 findings. So I checked every cited id of these two by hand, against their heads:
  - ArithmeticTensorProductFormula at d367250: §§1.1, 1.3, 2.1, 2.2, 2.3, 2.4, 2.5, 3.1, 3.2, 4.3 and 4.5 all exist as `###` headings.
  - ArithmeticTensorPricesPartII at 571f6d5: §§1.2, 4.1, 5.2, 6.1, 6.2, 8.1, 8.4 and 9.0 all exist.
  - PlanarPricesInPositiveCharacteristic at 36ed10d: §§1.2, 1.4, 5.1, 5.2 and 5.3 all exist.
- **`roadmaps resolve`** lists PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 as found nowhere. It checks main at f2cc5b6, which does not have the branch's supplier additions. Both sections exist on the branch, at `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` line 451 and `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` line 640. It finds no Lean name missing.
- **End-goal names differ from Part I's pull request.** The Summary keeps the end-goal roadmaps under their filed names. All three exist as board packages and in the merge order, at lines 290, 228 and 170. Part I's pull-request body names the same end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness:
  - RankAndOrderOfVanishing is open pull request #7620.
  - The other two exist only as board folders with reports.

  The worker may want the family to use one set of names. I did not change the filed names.
- **`origin/main` moved.** I ran `git fetch origin main`, and `origin/main` moved from 8ad636a6 to 3f881611. The new commits are progress reports only; none touches this folder or the three supplier folders. The gate passes against both.

## Checks

**Dependency check** (`gate --depcheck … --movable`). No UPWARD, CYCLE or moved line:

```
depcheck: 75 roadmaps, 267 edges, 0 problem(s)
```

**Section check** (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I ran a negative control on a scratch copy outside the worktree, with a false *Needs:* item PadicFunctionalAnalysis §1.6. It gave that UNRESOLVED line, plus the three additions as unresolved, because outside the worktree the suppliers are read without the additions. So the check does read supplier sections. In the worktree the additions resolve.

**Fingerprint changes.** `python3 .github/scripts/check_fingerprint_changes.py --base origin/main` reports "0 sections of 0 roadmaps change fingerprint". The supplier additions are new sections, so no record file is needed.

**`#check` pass.** I appended `#check @TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII.<name>` for all 43 declarations, then `#min_imports`, built once, and restored the file (the restore is verified by the final build and the gate). Every elaborated type matches its README statement:
- `split_and_fold_of_crude` has `ObeysRules C W p`, `s.Nonempty` and `Crude p s w`, and concludes `Split p s (rate p s) ∧ Fold p s (rate p s + s.card * C.corr)`. This is 3.2(i) at every (S, W).
- `exists_isDominated_monoidHom` has p ≥ 0, p 1 = 1 and the growth bound. It concludes that some `q : M →* ℝ` is dominated with `∀ b, q x₀ < b → ∀ᶠ n, p (x₀^n) < b^n`. This is 8.1.
- `exists_isThermalFamily` carries `[NumberField K]` from the section `variable`, and `FiniteDimensional ℝ E`, `MeasurableSpace E` and `BorelSpace E` explicitly. It also takes `IsAnchor H`, `k.DenseAtInfinity` and `0 < t`. This is 14.1.
- `exists_isExactPrice_isThermalFamily_of_finrank_le_two` takes `1 ≤ finrank ℝ E ≤ 2` and concludes `∃ H, IsExactPrice H ∧ ∀ k dense, ∀ t > 0, ∃ μ, IsThermalFamily H k t ht μ`. This is 15.3(d).

No binder is lost, and nothing changed.

**Imports.** `#min_imports` reports "Imports are minimal, but can be normalized". It suggests dropping `TauCeti.NumberTheory.NumberField.PlacesOver.Ramification`, which `…PlacesOver.Relative` re-exports. I kept it because the file uses `localDegree` from it directly. All six modules exist at the pins: Mathlib 9a422c5 and Tau Ceti f98bd9c.

**Library names.** I checked every Mathlib and Tau Ceti name the README cites in the pinned sources, by file and line. Some examples:
- `MeasureTheory.Measure.support_mem_ae_of_regular`: MeasureTheory/Measure/Support.lean:177.
- `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`: Regular.lean:994.
- `NumberField.FinitePlace.norm_embedding`: Completion/FinitePlace.lean:192.
- `spectralNorm.nontriviallyNormedField`: SpectralNorm.lean:768.
- `AbsoluteValue.Completion.denseRange_coe`: Analysis/Normed/Field/WithAbs.lean:286.
- `TauCeti.softMaximum_eq_zero_of_isEmpty`: SoftMaximum.lean:82.
- `NumberField.FinitePlace.relativeAbsValue`: PlacesOver/Relative.lean:36.
- `NumberField.FinitePlace.localDegree`: PlacesOver/Ramification.lean:78.

This also settles the review's open point on 14.1, step 2. Mathlib's instance at MeasureTheory/Measure/Regular.lean:902 makes a finite measure that is inner regular for compact sets on an R1 Borel space `Regular`.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1–1.4, 3.1–3.3, 7.1, 9.1–9.2, 12.1–14.1 | ArithmeticTensorProductFormula §§1.1, 1.3, 2.1–2.5, 3.1, 3.2 | yes, head d367250 | yes | laws (1)–(6) of §2.3; the `Lean` definitions there agree with the restatements here |
| 4.3 | ArithmeticTensorPrices §§8.3, 11.1, 11.4 | yes (main; §11.4 on the branch base) | yes | §11.4 states the predicate for flexible prices and both implications that 4.3(i) uses |
| 5.3, 11.3, 12.1 | ArithmeticTensorPrices §2.1 | yes (main) | yes | product formula; Σ over s ∪ infinite places of n_v·log₂|x|_v ≥ 0 for a nonzero algebraic integer |
| 7.1 | ArithmeticTensorPrices §9.2 | yes (main) | yes | law (6) from the others, clause (c) |
| 10.1 | PadicFunctionalAnalysis §1.5 | yes (branch base) | yes | descent for any field F with a nonarchimedean absolute value; the coefficient fields at finite v are such |
| 13.2 | ConvexAnalysisAndDuality §3.9 | yes (branch base) | yes | the tilt lemma on an abelian group; applied to placements in a power of E |
| 11.1 | ClassicalErgodicTheory §0.6 | yes (main) | yes | Radon probabilities by Riesz–Markov–Kakutani, weak-* compactness, push-forward |
| 11.1 | AmenableGroups §9.2 | yes (main) | yes | Markov–Kakutani for commuting continuous affine self-maps, any index type, not necessarily invertible |
| 3.2 | LargeDeviations §6.1 | yes (main) | in its route only | the count of types is proved in 3.2's own step 2 (C02) |
| 2.1, 5.x, 6.x, 7.1, 11.1, 15.3 | ArithmeticTensorPricesPartII §§1.2, 4.1, 6.1, 6.2, 8.4, 9.0 | yes, head 571f6d5 | yes | as in the review's table; unchanged by the port |
| 2.1, 6.2, 7.1 | PlanarPricesInPositiveCharacteristic §§1.2, 1.4, 5.1, 5.2, 5.3 | yes, head 36ed10d | yes | as in the review's table |

### Ownership against open pull requests

I read the 55 sibling checkouts named in `scratch/open-pull-requests.md` through `roadmaps grep`, by object.
- The open heads that share objects with this roadmap are ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic. These are its suppliers, cited by section.
- No open head states anchors, thermal families, coefficient fields at places, the composition of spans, the CN clause for wire classes, the eigenvector lemma, the invariant law by separation or the parity probe.
- Part I's scope hands flats over ℚ, anchors and thermal families to "Parts III–X", so this roadmap is their owner.

## Adversarial mathematics pass

One row per statement. Each row lists the instances tried and the values computed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: n_v, ‖·‖_v | ℚ(i): complex place; place above 2 | n_∞ = [ℂ:ℝ]/2 = 1; n_(1+i) = [ℚ₂(i):ℚ₂]/2 = 1; ‖(1, i)‖_∞ = √2 ≈ 1.414214 | holds | none |
| 1.1 normalisation at a finite place | ℚ(i), v = (1 + i), d_v = 2 | Mathlib norm of 1 + i = N(v)^(−1) = 1/2; root 2^(−1/2) ≈ 0.707107; |2|_v = (2^(−1/2))² = 1/2 = |2|₂ | holds | none |
| 1.1 extended family | √2 over ℚ₂(i), X² − 2 | normalised spectral value 2^(−1/2); Mathlib's (1/4)^(1/2) = 1/2, the d_v-th power | holds | none |
| 1.1 density | ℚ: ℂ-family; ℚ(√−3): ℂ-family | closure of ℚ in ℂ is ℝ (not dense); the complex place's completion maps onto ℂ | holds | none |
| 1.1 ultrametric forced | finite v, integers n | ‖ι(n)‖ = |n|_v ≤ 1 for all n ∈ ℤ ⇒ ultrametric | holds | none |
| 1.2 local matrices | A ≠ 0 local over K, cold tariff, Z = ∅ and Z ≠ ∅ | ‖A ⊗ 1‖_op = 1 (Z ≠ ∅), 0 (Z = ∅); charge 1·ln 1 = 0, resp. −∞ | cost ≤ 0 | none |
| 1.2 composition | (BA) ⊗ 1 = (B ⊗ 1)(A ⊗ 1) | a + b | holds | none |
| 1.3 one element | ℚ(i), x = 1 + i | t·ln √2 ≈ 0.346574·t at ∞, −0.346574·t above 2; sum 0 | holds | none |
| 1.3 stationarity | w(u + e) = w(u), w({a + e, b + e}) = ‖a − b‖ | laws (5), (6) kept; τ_e τ_e′ = τ_(e+e′) | holds | none |
| 1.4 bounds, flag off | ℚ, |·|₂, λ = 1, T = (3, 4) and (3, 1/4) | ln max(1, 1/4) = 0; ln max(1, 4) = ln 4 ≈ 1.386294 | holds | none |
| 1.4 bounds, flag on | T = (3, 4), λ = 1 | bounds ln 4 ≈ 1.386294, ln 5 ≈ 1.609438; soft_(1/2)(ln 3, ln 4) = ½·ln 25 = ln 5 | holds | none |
| 1.4 unit | pt, identity both ways | P(pt, 1) = 2·P(pt, 1) ⇒ 0 | holds | none |
| 2.1(i) pull-backs | dilation u ↦ 2u; c = 1/2; line t ↦ (t, 0) | wires 2‖a − b‖ (not a flat), restored by c = 1/2; wire 0–3 costs 3·log₂ q | holds | none |
| 3.1 Fold ⇒ Crude | x = (0, 0), w = 1, m = 2 | soft_1 = ln 2 = 0.693147 ≤ 0 + ln 2 | holds (equality) | none |
| 3.1 rate of ℓ² | one site, flag on | λ·ln √2 ⇒ ρ = λ/2 | holds | none |
| 3.2(i) headline | ℓ² size, λ = 1, T₁ = T₂ = (1); nonarchimedean entry size at one site | Fold(1): ln 2 ≤ ln(1 + 1); Fold(½) fails: 0.693147 > 0.346574; entry size: ρ = 0 (label (1, 1) has max 1), Fold(·, 0) is the ultrametric inequality; Crude with w < 0 impossible (T₂ = 0) | holds, not vacuous | sentence naming the filed setting |
| 3.3(ii) | erasing m tags at |s| sites | ℓ² operator norm of the row (1, …, 1) is √m, so m^(|s|/2), charge |s|·c·ln m; flag off norm 1 | holds | none |
| 3.3 two points, cold | s = {a, b} | ρ = w({a, b}) = ‖a − b‖ | holds | none |
| 4.1 Z = 0 | integral T, a_v = ln‖T‖_v | ‖T^⊗n‖_v = ‖T‖_v^n; Σ n_v·ln|T_x|_v ≥ 0 (ArithmeticTensorPrices §2.1) | holds | none |
| 4.1 non-example Q ≡ −∞ | K = ℚ, s = {∞, 2} | Z = T^⊗n, error 0 ≤ e^(−n), a_v = −1: Σ = −2 < 0 | predicate fails, as stated | none |
| 4.1 base 2 vs e | a′ = −1 bit | 2^(−n) = e^(−0.693147·n) | same sign | none |
| 4.2 anchors | wires; g = 0; f = g | triangle inequality; H° at the origin = 0 (bounds of 1.4 both 0); 2·H°(f) by homogeneity | holds | none |
| 4.3(i), (ii) | ℚ, T = (1, 1); L one-element, T = 1, Z = 0 | arch(T) = log₂ √2 = 0.5; b_v = 0, 0 ≥ 0 | holds | none |
| 5.1 positive dimension | E = {0} | no two points at distance 1 | no outline | none |
| 5.2 one letter | 𝒜 = {(1, x)}, x ∈ V, J = 1 | x^⊗n tests itself at entropy 0 | holds | none |
| 5.3 one site | all legs at one point | H(Z) = 0 for Z ≠ 0 > −nδ ⇒ Z = 0 ⇒ a_v ≥ ln‖T‖_v | holds | none |
| 6.1 CN | Euclidean, x = 0, y = 1, z = 0, t = ½ in ℝ; ℓ¹ with x = (0,0), y = (1,1), o = (1,0), z = (0,1); t = 0 | 0.25 = 0 + 0.5 − 0.25 (equality); ℓ¹: 4 ≤ 0.5 + 0.5 − 1 = 0 fails; t = 0: triangle inequality | holds; ℓ¹ excluded | none |
| 6.2 homogeneity | V₁ of (0,0), (1,0), (0,1), and ×3 | (2 + √2)/2 ≈ 1.707107; 5.121320 = 3 × 1.707107 | holds | none |
| 6.3 positive dimension | E = {0} | 𝒫_K = {0}, no square devices | dim ≥ 1 needed for (iii) only | none |
| 7.1 exact price | wire E_ab(q); E = {0} | ln 2·‖a − b‖·log₂ q = ‖a − b‖·ln q; zero price, −∞ at 0 | holds | none |
| 7.2 | rates; E = {0} | −1 bit = −0.693147 nats; anchor exists trivially on a point | holds | none |
| 8.1 headline | doubling p(g^n) = (2^n + 1)/2; p(g^n) = 0 (n ≥ 1); p(g^n) = 2^(n²); p ≡ 0; M = {1} | (2^n − 1)(2^m − 1) ≥ 0 ⇒ q(g) = 2; q(g) = 0; ratio 2^(2m+1) unbounded; q ≡ 0, no homomorphism; M = {1}: q = 1, p(1) = 1 < b^n for b > 1 | holds; each hypothesis needed; q ≥ 0 forced (a = −1, b = 0) | none |
| 9.1 burst | T = (U, U), ℓ² | ‖T‖ = √2·‖U‖ ⇒ bonus (t/2)·ln 2 = c·ln 2 | equality | none |
| 9.2(i) | s = {a}; label at s | ρ ≤ c_C: t/2 at ∞, 0 at finite v; (w(s) + c)·ln 2 | holds | none |
| 10.1 | T = 0; x ∈ K^× one-element, A < 0 | Z = 0 works; t·ln|x|_v < A + B < B | holds | none |
| 11.1 | X = point; S ∋ −1; PSL₂(ℤ) on ℙ¹(ℝ) | point mass; fails hypothesis; fixed points (1 ± √5)/2 vs (3 ± √5)/2, disjoint | holds; commutativity needed | none |
| 11.2 surplus | integral T, finite v | t·ln‖T‖_v ≤ 0 ⇒ surplus ≤ 0 | holds | none |
| 11.3 | x ∈ 𝒪_K nonzero, one element | Σ_(v∈s) n_v·t·ln|x|_v ≥ 0 | holds for every q | none |
| 12.1 | ℚ(i), x = (1 + i)/3; ℚ, T = (1/2) | −0.752039t − 0.346574t + 1.098612t = 0 (rounding 10^(−6)); ∓t·ln 2 | holds | none |
| 13.1 counts | |I| = 1, n = 1; |I| = 2, n = 1 | one check g(0) at x₁; 2^4 = 2^1·2^3 words = syndromes × free bits | holds | none |
| 13.2(i) the shift | general n, |I| | Σ_(o free in i)(x_i + loc(o)) has coefficient (n+1)^|I| − n^|I| − n^|I|(n−1)/2 + n^|I|(n+1)/2 = (n+1)^|I| on x_i; rest U − n^|I|(n+1)/2·Σ_j x_j, independent of i; |I| = 1, n = 1: 2x₁, u = 0 | holds | none |
| 13.2(ii)–(iii) | n = 0; |I| = 1, n = 1, ℓ² candidate | 0^|I| = 0, equality; t·ln √2 = 2t·ln √2 − (t/2)·ln 2 = 0.346574t | equality | none |
| 14.1 headline | E = {0}; T = (3, 4), T′ = (3, 0), ℓ², w = t; K = ℚ | `IsAnchor` satisfiable (zero price); 2 ≤ 4; completions dense at ∞ | holds, not vacuous | none |
| 14.1 step 2 | regularity of the image | Mathlib Regular.lean:902 (finite, InnerRegularCompactLTTop, R1, Borel ⇒ Regular) | holds | none |
| 15.1–15.3 | ℚ(√2); ℚ(i); ℚ(√−3), E = ℝ² | completions dense at both real places, ℂ-family not; ℚ(i) totally complex; §8.4(d) gives (F_2), 2.1(i) gives dim ≤ 2 | holds | none |
| 16.1–16.2 | scalars; bits vs nats | λ·log|c|_v = t·ln|c|_v at t = λ; λ·log₂|c|·ln 2 = λ·ln|c| | holds | none |
| Lean 4.1 n·δ in `WithBot` | Q(L, T) real, n ≥ 1; n = 0 | n•⊥ = ⊥; ∃ᶠ excludes reliance on n = 0 | same predicate | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Coefficient fields, compatible prices, thermal families | 1.1 (a), 1.2 (b)–(c), 1.3 (d)–(e); compactness in 1.4 | reworded; the extended family's spectral norm is over the normalised K_v (FIX-RT~2a/C01: a small correction, the filed meaning) |
| §2 Flats | 2.1 | reworded; the filed route's "PP §4(b)(i)" is followed to PlanarPricesInPositiveCharacteristic §1.2, its present numbering; the filed Remark is carried with "Apart from the planar corollary 15.3" (see Doubts) |
| §3 Books and the recognition of the direct-sum law | 3.1 (definitions), 3.2 (i), 3.3 (ii) | reworded; stated for every set of sites and width function, the filed setting (a real normed space with W = distance on pairs) named in 3.1 and, after the port, in 3.2(i); the filed "ATPF2 §3" is cited in Scope only, ATPF2 being later in the merge order |
| §4 The adelic height inequality; anchors | 4.1 (a), 4.2 (b), 4.3 Remarks (i)–(ii) | reworded; the filed addition "to AP §11.1" is ArithmeticTensorPrices §11.4, at the end of its Layer 11, cited by that id |
| §5 Square devices and the fence on a Euclidean space | 5.1, 5.3; the filed addition to AP2 §8.4 is 5.2 | reworded; 5.2 is stated here because ArithmeticTensorPricesPartII is an open pull request; it says where it belongs |
| §6 Minimal flats over a number field | 6.2 (i)–(ii), 6.3 (iii); the CN clause is 6.1 | reworded; filed "PP §4(b)(iii)" followed to PlanarPricesInPositiveCharacteristic §5.3; the filed addition to AP2 §6.2 (through ATPF2 §4's Needs) is stated here as 6.1, for the same reason |
| §7 Exact prices from homogeneous flats; anchors | 7.1 (a), 7.2 (b) | reworded; filed "PP §4(a)(iii), (b)(i)–(ii)" followed to PlanarPricesInPositiveCharacteristic §§1.4, 5.1, 5.2 |
| §8 A common eigenvector lemma | 8.1 | same; status "general statement, to move to a roadmap of its own; route T1" as filed |
| §9 Fair books and candidates | 9.1 (a), 9.2 (i)–(iii) | same |
| §10 A candidate for every tensor | 10.1 | same; the filed addition "to PFA §1.3" is PadicFunctionalAnalysis §1.5, at the end of its Layer 1, cited by that id |
| §11 Stationary laws by separation | 11.2 (definitions), 11.3 (i)–(ii); the filed addition to AP2 §4.1 is 11.1 | reworded; 11.1 is stated here, ArithmeticTensorPricesPartII being an open pull request |
| §12 From integral tensors to all tensors | 12.1 | same |
| §13 The parity probe and the exact rates | 13.1 (definitions), 13.2 (i)–(iv) | same; the filed addition "to CAD §3.1" is ConvexAnalysisAndDuality §3.9, at the end of its Layer 3, cited by that id |
| §14 Thermal families from an anchor | 14.1 | same |
| §15 The arithmetic statements given flats | 15.1 (a), 15.2 (b) | same; 15.2(c) and 15.3 are added beside them |
| §16 What the manuscripts state | 16.1, 16.2 | reworded (lists split into bullets) |

The end goal of "Why it matters for the library" is carried in the first two sentences of the Summary, with the filed roadmap names.

## Beyond the filed text

- 1.4 as a section: the compactness of the space of prices at every tariff, with explicit two-sided bounds.
- 3.2 and 3.3 at every set of sites S and width function W (the filed setting is a special case named in the text).
- 15.2(c), the dimension-by-dimension form of (AP) and (BAP).
- 15.3(d), the planar corollary from ArithmeticTensorPricesPartII §8.4(d), and its Lean statement (from the red-team finding FIX-RT~1a/F01).
- The Checks of every section, the Worked examples and the Downstream consumers (matched to the filed texts of Parts IV, V, VIII, IX and X).
- In 8.1, the comparisons with FritzVS2 Theorem 2.4 and ArithmeticTensorPricesPartII §5.2(i).
- The Conventions bullet "The word 'flat'" (GaussianModelsFromPlanarPrices, a later roadmap of the merge order, named for terminology only, no need).
- The Lean statements and the definitions they need.

## Doubts about the filed text

- *"The third of nine parts"* (filed §0, Scope). The family has ten parts: Part I's open pull request and the board's filed texts of Parts II–X. The README says "ten". This is a plain slip in a scope remark, not a statement.
- *Filed §2 Remark: "nothing in this part uses it" (AP2 §8.4(d)).* The accepted package adds 15.3, which uses it; the remark now reads "Apart from the planar corollary 15.3, no statement here uses it". Every filed statement still takes the flat as a hypothesis.
- *Statuses "proved in the collection's Lean development"* (filed §§5, 7(b), 8, 14, 15: `TP/Composition.lean:294`, `anchor_exists`, `Eigenvector.lean`, `Anchor.thermal`, `T/Prices.lean:58–68`). I did not open the named development (openai/math, lean/OAI) in this port. The statuses are carried as filed; the package review read a sample of the same locators at commit 25d68c0 and found them as stated.
- *End-goal roadmap names.* The filed names are kept. Part I's pull request names the same end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness (see Unresolved).


Pull request: #7833 (roadmap/arithmetic-tensor-product-formula-part-iii at da1e5c2)
