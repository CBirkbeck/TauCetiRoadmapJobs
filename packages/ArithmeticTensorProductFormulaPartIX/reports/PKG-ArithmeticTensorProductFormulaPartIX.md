# PKG-ArithmeticTensorProductFormulaPartIX

The accepted design is written out as `packages/ArithmeticTensorProductFormulaPartIX/README.md`, `Suggested.lean`, `metadata.toml` and `sources.toml`. It comes with one supplier addition, `additions/holder-inequality-for-soft-maxima.md` (ArithmeticTensorPrices §8.6), and `additions.json`. `design/plan.json` is unchanged. The mathematics is the design's: every layer, section, target, Check and worked example stays, under the same ids. The changes are the two non-blocking notes of the accepted review, the forms the worker's checks need, the Lean names, and the supplier unit.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| The diagonal step: at every scale, Feedback and Speed imply Trip | 1.5 | not statable at the pins: Feedback, Speed and Trip (ArithmeticTensorProductFormulaPartIV §§6.4, 7.3, 7.4) rest on taggable workers, plans, prepared networks and fast functions, defined through gate counts of Boolean circuits (BooleanCircuitsAndBitArithmetic §1.5). Neither Mathlib nor the pinned Tau Ceti has these. This is the same reason ArithmeticTensorProductFormulaPartIV's Lean file gives for its 9.4 |
| The induction step (per dimension and in class form) | 2.1 | not statable: the same carriers, and (F_k) needs dual-test prices |
| Flats over ℚ on every ℝ^k | 2.2(c) | not statable: dual-test prices (ArithmeticTensorPricesPartII §8.4) are not in Mathlib or Tau Ceti, and that roadmap's Lean file does not define them |
| Flats on every real inner product space over every field of characteristic 0 | 2.3 | not statable, same reason |
| The arithmetic statement without hypothesis (every number field, dim E ≥ 1, every family dense at infinity) | 3.1 | stated: `exists_isExactPrice_forall_isThermalFamily`. (AP) and (BAP) are its cases at the ℂ-family and the extended family. Neither family is a declaration at the pins, and they are not restated (docstring and Conventions say so) |
| The strip theorem: every law on Site at a nonarchimedean tariff is good, and good laws from backings | 5.4(e)(i), 5.4(d) | stated: `Law.isGood_of_arch_eq_false`, `Law.isGood_of_hasBacking` |
| The strip for one price with a backing | 5.3 | stated: `satisfiesStrip_totalVolume_of_hasBacking` |
| Lower and upper reductions, and reductions along every residue datum | 4.4(i)–(iii) | stated: `exists_isLowerReduction`, `exists_isUpperReduction`, `exists_isReductionAlong` |
| Dilation of a local price on E and its limits at both ends | 4.1(i)–(iii) | stated: `IsLocalPrice.convexOn_dilate`, `IsLocalPrice.exists_nearLimit`, `IsLocalPrice.exists_farLimit` |

The volume rules at every tariff (5.1), the volume inequality under a thermal family (6.2), systems and their existence (7.1–7.2) and the bundle (7.3) are supporting targets. The Summary does not name them as headlines, and they are not restated, as the docstring says. Stating 7.2 would also need the extended family of coefficient fields as a declaration: algebraic closures of the completions with their spectral norms, made into coefficient fields with proofs.

## Notes of the accepted review applied

- **C01** (the strip theorem missing from the Lean plan). Applied. `Law.isGood_of_arch_eq_false` (5.4(e)(i)) and `Law.isGood_of_hasBacking` (5.4(d)) are stated, with laws, translation invariance and goodness restated from ArithmeticTensorProductFormula §5.4(c). The Conventions bullet "Formal statements" lists them.
- **C02** (the id of the addition and the Needs line of 5.3). Applied as far as the checks allow. On main, Layer 8 of ArithmeticTensorPrices ends at ### 8.5 and its README names no 8.6, 8.7 or 8.8, so the unit takes §8.6, the next free id on main. The worker's library confirms this: `additions.package_problems` gives `[]`, and `additions.write_package` on a shared clone of main applies it under 8.6, with id map `{}`. Every "§8.8" of the design is now §8.6: the route of 5.3, the Dependencies of Layer 5, the Conventions, the Scope and the contract. On the `*Needs:*` line of 5.3 the exact id is not possible yet. With "ArithmeticTensorPrices §8.6" there, the section check gives `UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIX/README.md:468: ArithmeticTensorPrices §8.6: not in the README`, because it reads main and applies no unit. Against a clone of main with the unit applied, the same README gives `sections: 0 finding(s)`. So the Needs line reads "ArithmeticTensorPrices Layer 8", without the parenthetical remark the review objected to, and the exact §8.6 stands in the Dependencies paragraph, the route, the Conventions, the Scope and the contract.
- **Two adders of one id.** The open pull request of ArithmeticTensorProductFormula also adds a §8.6 (Archimedean local prices) and a §8.7 to ArithmeticTensorPrices. The second to merge renumbers its addition and its citations. If that pull request merges first, this unit becomes §8.8 at the port, and the worker moves this roadmap's citations with it.

## Changes from the design, all of form

- 2.2's `*Needs:*` line and the Dependencies of Layer 2: ArithmeticTensorProductFormulaPartV 6.4, 7.3, 10.1, ArithmeticTensorProductFormulaPartVII 11.1 and ArithmeticTensorProductFormulaPartVIII 14.2 are written with no sign. Parts V, VII and VIII exist only on the board: V as a design under review (board pull request #42388, head 749584b), VII and VIII as accepted packages (heads 906c8ef and a44ecbb). The section check therefore reports `UNRESOLVED … no roadmap has that name` for each signed citation (5 lines on the design text). The unsigned form gives 0 findings and is not read as this roadmap's own ids. The route, the Status lines and the contracts keep the § signs. Restore the signs once these parts are content pull requests, as was done for Parts IV and VI.
- The Conventions bullet "Formal statements" is rewritten to list what the Lean file states and restates. "Lean:" lines are added to 3.1, 4.1, 4.2, 4.4, 5.2, 5.3 and 5.4. A sentence on where the Hölder section lives replaces "written out under Exact supplier contracts".
- `## Exact supplier contracts`: the full text of the Hölder unit under "From ArithmeticTensorPrices" is replaced by a one-entry statement of §8.6, since the unit itself is `additions/holder-inequality-for-soft-maxima.md`. Two entries are added: ArithmeticTensorPrices §§8.1–8.4, restated in the Lean file, and the Mathlib and Tau Ceti names the Lean file uses. The Mathlib Hölder and Young lemmas are removed from this roadmap's contracts: the added section uses them, and its own `*Needs:*` line cites them.
- `sources.toml`: `cited_for` now names README sections instead of filed section numbers.

## Supplier additions

| slug | supplier | where | id | record |
| --- | --- | --- | --- | --- |
| holder-inequality-for-soft-maxima | ArithmeticTensorPrices (on main, active) | end of Layer 8: Prices over a valued field, after ### 8.5 | 8.6 | unit `additions/holder-inequality-for-soft-maxima.md`, no `.lean` |
| dilation-limits-of-local-prices | this roadmap | 4.1 | 4.1 | own section; its home ArithmeticTensorPricesPartII is an open pull request |
| lane-derivations-with-slides | this roadmap | 1.3 | 1.3 | own section; its home BooleanCircuitsAndBitArithmetic is an open pull request |
| volume-rules-at-every-tariff | this roadmap | 5.1 | 5.1 | own section; its home ArithmeticTensorProductFormula is an open pull request |

The unit for §8.6 has no `.lean`. The Lean file of ArithmeticTensorPrices states its headline theorems only: §8.1 contributes `softMax` there, but none of §8.1's API facts (bounds, homogeneity, associativity, the mean bound) is stated. A Hölder lemma would be an API statement, which that file does not carry. ArithmeticTensorProductFormulaPartIV's addition §3.6 to the same roadmap set this precedent. The unit has no source line. It derives its statement from §8.1 and Mathlib's Hölder and Young inequalities, which its `*Needs:*` line cites. The checks: `package_problems` gives `[]`. Applied to a clone of main, `gate --sections` on the patched ArithmeticTensorPrices README gives `sections: 0 finding(s)`.

## What the README could not support

Nothing in the design was dropped. The design's Hölder unit had a w = 0 branch and a final clause. While writing the unit I recomputed every Check (table below) and replaced one draft Check of my own that tested nothing.

## Notions moved down from later roadmaps

None. On sequencing: ArithmeticTensorProductFormulaPartV is not in the merge order (its design is "needs changes" on the board), yet 2.2(c) uses its §§6.4(e), 7.3(iii) and 10.1 as the routes of the classes (F), (S) and (B). The filed text names Part V for these routes, and the accepted design and review keep them. Moving the barrier down would re-plan Part V. As the design review's note "For the human reviewers" says, the order of admission is for a human to settle. The dependency check does not see the Part V edge, since no roadmap of that name exists yet. Part V must come before this roadmap when it is inserted.

## Duplication sweep

No removals. Searched by object (`roadmaps grep -i --readme-only`) on main and at the heads of the 442 open pull requests:

- Hölder's inequality for soft maxima, "soft_(w+w′)": no match. Tau Ceti's soft-maximum file (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`) has bounds and derivatives, no Hölder inequality or convexity in the width. Mathlib has Hölder for finite sums (`Real.inner_le_Lp_mul_Lq_of_nonneg`) and nothing on soft maxima.
- Backings, lower and upper reductions, residue data: no match. The only "upper reduction" hit, in CohomologyComparisons, is another object.
- The strip theorem: ArithmeticTensorProductFormula §5.4(c) defines good laws and says the strip theorem is planned for a later part. Its consumer list names this roadmap. The other hits (CATZeroSpacesPartII, CubulatedHyperbolicGroupsAreVirtuallySpecial) are the flat strip theorem of CAT(0) geometry.
- Lane derivations with slides: no match. Flats in every dimension: ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorProductFormulaPartVI name this roadmap as their source. Volume inequalities under thermal families: no match.
- Dual-test prices are declared in no Lean file at the pins or at an open head (ArithmeticTensorProductFormulaPartIII's docstring says so, and its Lean file was read).

Ownership against open pull requests was checked with the tools above and by reading Parts I, III, IV and VI (content pull requests), Parts V, VII, VIII and X (board heads), ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and BooleanCircuitsAndBitArithmetic: nothing is owned twice. The overlap report lists no pull request that changes this roadmap and no dropped id.

## Suggested.lean

- Elaboration: `lake env lean` on `packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean` from the content checkout gives exactly **10** warnings `declaration uses `sorry``, one for each of the ten theorems, and no other message. An earlier draft gave one more warning, `Definition … valueSigma of class type is semireducible …`. The σ-algebra became the predicate `IsValueMeasurable` and the warning went away.
- Header: `module`, then public imports of seven Mathlib modules and four Tau Ceti modules (CoordTensor.Basic, Global.Places.Basic, PlacesOver.Ramification, PlacesOver.Relative), the list taken from `#min_imports` (other packages' modules left out). No `set_option`, no sorry'd data, no `lemma`, no `#eval`.
- Binder check: one scratch file with `#check @` for all ten theorems and the main definitions (`IsBacking`, `HasBacking`, `SatisfiesStrip`, `totalVolume`, `Law`, `Law.vol`, `Law.IsGood`, `Law.TranslationInvariant`, `IsLowerReduction`, `IsUpperReduction`, `IsReductionAlong`, `placeAlong`, `red`, `Generator.TiledBy`, `Generator.IsFull`, `unit`, `IsThermalFamily`). Each elaborated type carries its needed binders: the number field and the finite-dimensional, Borel E in 3.1; the ultrametric normed field in 4.4(i); the field and nonarchimedean flag in 4.4(ii)–(iii) and 5.4(e)(i); the local-price hypothesis in 4.1. Each was compared with its README statement, and nothing changed.
- The restated definitions copy ArithmeticTensorProductFormula's and ArithmeticTensorProductFormulaPartIII's Lean files at their heads (`Tariff` … `IsThermalFamily`), and ArithmeticTensorPrices's local prices as ArithmeticTensorProductFormula restates them. The new definitions follow ArithmeticTensorProductFormula §§5.1, 5.4(c) and this README's 4.2 and 5.2(a). I compared them with the library's own structures: `Lower`/`Upper` (OAI26lib HeckeWeil/T/ReductionAPI.lean, lines 46–75 of the worker's extraction) take separating views, scores and norm-bounded entries, and `Law.Good` (OAI26lib HeckeWeil/T/Compare.lean, lines 225–237 of the extraction) takes translation with separating views and scores, and the strip clause in ArithmeticTensorProductFormula's form. My definitions match, with two exceptions on real values. My lower reductions state clause (1) for T̄ ≠ 0, where the library's value at T̄ = 0 is −∞. My strip inequality uses the regrouping |B|·t(g) + |D|·t(g_I) = |B ⊔ D|·t(g_I) + |B|·(t(g) − t(g_I)).
- Full gate on a clone of main with the unit applied and the package folder added: `gate ArithmeticTensorProductFormulaPartIX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 …` ending `OK`, exit 0.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| ArithmeticTensorPrices §8.6, inequality | c = c′ = (0, 0), w = w′ = 1; c = (1, 0), c′ = (0, 1), w = w′ = 1; same at w = 0, w′ = 1; c = (0, −∞), c′ = (−∞, 0); empty index set | 2 = 2; 3 < 3.169925; 2 < 2.584963; −∞ < 0; −∞ ≤ −∞ | holds | none |
| §8.6, equality case | the four cases above | equality only in the first, where (1, 1) ∝ (1, 1); (2, 1), (1, 2) and (1, 0), (0, 1) are not proportional | holds | none |
| §8.6, a plausible wrong variant | soft_(w′)(c′) replaced by max c′, at c = c′ = (0, 0), w = w′ = 1 | 2 > 1 | the variant fails; the Check records it | Check added |
| §8.6, last clause | c = (1, 0), w = w′ = 1 | c′ = (1, 0) − log₂ 3, Σ 2^(c′_i) = (2 + 1)/3 = 1, c + c′ = (2, 0) − log₂ 3, soft₂(c + c′) = 2·log₂(2 + 1) − log₂ 3 = log₂ 3 = soft₁(c) | holds | none |
| 3.1 Lean | dim E = 0; K = ℚ(√2) with the ℂ-family; K = ℚ(i) | dim 0 excluded by `1 ≤ finrank`; the ℂ-family of ℚ(√2) is not dense at infinity, so it is not quantified; ℚ(i): ℂ dense at its one complex place | holds | none |
| 4.1(i) Lean | S = ∅; T = diag(1, 3) at two sites at distance 1, v = abs₃; a dimension 0 | constant f, quotient 0 ≤ bound 0; quotient log₂(1 + 3^(−1/a)) = 0.017702, 0.415037, 0.992103 at a = 1/4, 1, 100, bound 1·log₂ 2 = 1; no entries, excluded by `IsNonzero` | holds | none |
| 4.1(ii) Lean | ℤ → 𝔽₃ at abs₃; ℤ → 𝔽₂ at abs₃; T = 3 | limit 0 = J(diag(1, 0)); j(3) = 1 while abs₃(3) < 1, so the hypothesis is violated and the rate of 3 is −log₂ 3/a → −∞; j(3) = 0 gives the `atBot` clause | holds; hypothesis needed | none |
| 4.1(iii) Lean | scalar c ≠ 0; 3·T | F(c) = log₂ v(c), F⁺ = 0, inequality with equality; F(3T) = F(T) − log₂ 3, F⁺(3T) = F⁺(T) | holds | none |
| `IsLowerReduction` clause (1) | T = 3 at one point over ℚ with abs₃ | T̄ = 0: the README's left side is −∞, the real values would give 0 > −ln 3 ≈ −1.098612 | needs T̄ ≠ 0 on real values | hypothesis `red ∘ T ≠ 0` (−∞ case) |
| `IsUpperReduction` (1′) | scalar c with abs(c) = 3; T = 0 | λ·ln 3 > 0 = P↑(c): fails, so the bound on T is needed; at T = 0 both real values are 0 (no real member) | holds as stated | none |
| 4.4(i) | the tariff abs₂ on (ℚ, abs₃) | abs₂(3) = 1 while 3̄ = 0 | excluded by `C.abv = ‖·‖` | none |
| `IsBacking` | A = c ≠ 0 one point; A = 0; A = identity | charge abs(e(c)) on both sides; left side −∞; Q(id) ≥ 0 | holds | none |
| 5.3 / `SatisfiesStrip` | G = [[1, 0], [1, 1]], H = diag(2, 3); I = O = B = D = ∅; k = 0 | ln 12 = ln(2·3·2); 0 ≤ 0; `Fin 0` forces h with no columns, hence B = D = ∅ | holds | none |
| `Law`, `Law.IsGood` | the Dirac law at P | avg f = f(P) is linear, fixes constants, is monotone on {P} and passes bounded limits; good for δ_P means P translation invariant with the strip for t_P, which 5.3 gives under a backing | inhabited, consistent with 5.4(d) | none |
| `Generator.TiledBy` | the view of a layout, k = 1 | the fibre condition is gluing; the score is constant on the one fibre | agrees with ArithmeticTensorProductFormula §5.4(c), Checks | none |
| `unit` | r = 1, s₀ = {(1, 0)} | w({0, (1, 0)}) = 1, so 1 + 3·c_C, which is 1 at a nonarchimedean tariff | holds | none |
| 6.2 Check, coupon (recomputed) | d = t = 1 | (1/2)·ln(5/4) = 0.111572 ≤ (ln 2)/2 = 0.346574 | holds | none |
| 2.3 Check (recomputed) | V the first axis of ℝ², b = (3, 4) | 3 ≤ 5 | holds | none |
| 1.5 Check (recomputed) | the payment | 8k·E/r^1000 ≤ E/r^990 as 8k ≤ r^10; E/r^500 + E/r^990 ≤ E/r^100 | holds | none |

## Dependency check

```text
depcheck: 85 roadmaps, 351 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The roadmap is in the merge order after ArithmeticTensorProductFormulaPartVII, its last supplier in the order.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against e658752f7ca1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations (`roadmaps resolve`)

Three leads, all expected: README lines 206–207, the route of 2.2(c), cite ArithmeticTensorProductFormulaPartV §6.4, ArithmeticTensorProductFormulaPartVII §11.1 and ArithmeticTensorProductFormulaPartVIII §14.2. These parts exist only on the board, and I read them there (below). Lean names found nowhere: none. The tool does not check library names, so every Mathlib and Tau Ceti name in the README was `#check`ed at the pins, and all exist. `limUnder` is written `Filter.limUnder`, its full name.

## Supplier citations verified

Each was read at the head the section check uses, or at the board head named.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–1.5, 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 3.1–3.3, 4.2, 5.1, 6.1–6.4, 7.1–7.4, 8.1, 9.4, 10.4 | open (#8033, 20ddbb3) | yes | n_pg, n_ex, C_pl = E/J^6, e_cmd = r³E, n_net = E·s^400/H; (mix) adds 8kr⌈log₂ I⌉; 2.1(v) with strict inequality; (F) for k ≥ 1, the others for k ≥ 2 |
| 2.2 | ArithmeticTensorProductFormulaPartVI §§3.8(f), 7.4(iv′), 7.1 Remark | open (#8020, 29c6cc1) | yes | the strategy class; its conclusion under (M); the only use of the failure of a flat |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4(e), 7.3(iii), 10.1 | board design, head 749584b | yes | meshes where no flat on ℝ^k; frames where no flat on ℝ^(k+1); no trip at any scale given (F_k) |
| 2.2 | ArithmeticTensorProductFormulaPartVII 11.1(i) | board package, head 906c8ef | yes | the feedback class given the strategy, stamp and deployment classes |
| 2.2 | ArithmeticTensorProductFormulaPartVIII 14.2(c), with 8.2(c), 10.2(b), 6.3(d), 7.5(e) | board package, head a44ecbb | yes | all five clause labels present |
| 2.1–3.1, 5.2, 6.x, 7.x, 8.2, 8.3 | ArithmeticTensorProductFormulaPartIII §§1.1–1.3, 2.1, 5.2, 7.2, 14.1, 15.1–15.3, 16.1–16.2 | open (#7833, 23a8442) | yes | 1.3(d) clause 6 is the product inequality; 15.1(a) for every K and dim E ≥ 1 given (F_E); 15.3(d) Lean name confirmed |
| 4.x–8.2 | ArithmeticTensorProductFormula §§1.3, 2.1–2.4, 3.1–3.3, Layer 4, 5.1–5.4, 6.2, Layer 7, Layer 8 | open (#7719, f8019b2) | yes, at full tariffs as 5.1 says | 4.4(h) has joint convexity and translation at nonarchimedean tariffs; 5.4(c) strip inequality with rows H ⊔ Q |
| 2.2, 2.3, 4.1 | ArithmeticTensorPricesPartII §§1.1–1.3, 8.1, 8.4(a)–(d), 9.0, 9.3 | open (#6991, 571f6d5) | yes | 8.4(c) compactness for every D, change of field; 8.4(d) every field of characteristic 0 |
| 2.2, 2.3 | PlanarPricesInPositiveCharacteristic §§1.2, 2.4, 4.3 | open (#7654, 031ad26) | yes | "Pull-backs and multiples" in 1.2 |
| 1.1, 1.3, 1.4 | BooleanCircuitsAndBitArithmetic §§1.5, 3.1, 3.2, 8.3, 8.4, 10.1 | open (#7729, 9cb6560) | yes | |
| 4.1, 5.3, 6.2 | ArithmeticTensorPrices §§2.2, 8.1, 8.4, 9.1, 9.2 and the added §8.6 | main | yes | §8.6 written as the unit |
| 5.3, 6.2 | OnlineConvexOptimization §3.2, LargeDeviations §6.1, BooleanFunctionAnalysis §1.1 | main | yes | |

## Sources

No new source. `sources.toml` keeps its four entries (ATG, OAI26RHE, ACT, OAI26lib); their `cited_for` now name README sections. No text was requested, and `needs-references.toml` was not written. The References list holds only the collection's own works. The README says which statements are new with the collection: the diagonal device (1.5), flats over ℚ in dimension ≥ 3 (2.2(c)), the far end and the two reductions with scores, laws and volumes (4.1(iii), 4.4), backings, the strip inequality and the strip theorem (5.2–5.4), the volume inequality of 6.2, and systems (7.1–7.2). 2.3 is this roadmap's corollary. The classical facts the routes use are cited to their Mathlib declarations: orthogonal projections, the finite intersection property, the Riesz extension, cosh z ≤ e^(z²/2), and Hölder's and Young's inequalities (in §8.6).

## Filed text

| filed section | in the roadmap | status |
| --- | --- | --- |
| §1 the diagonal step | Layer 1: statement 1.5; route steps as 1.1 (loading), 1.2 (planting), 1.3 (compilation), 1.4 (test network) | reworded; route step 2's compilation corrected: F01 of the first design round. The filed text has "a compilation of such a circuit into a prepared network with the same signed count"; 1.3(ii) states it with the guess set and exterior rows bounded by E/H·s^360, as the library's lemma has them. The filed Needs "Part IV §§1, 2(a), 5–7; G2 §§3, 8, 10" are carried at the sections used. Status T2, same |
| §2 the induction; flats | 2.1 ((a), with the per-dimension form (a′) added), 2.2 ((b), (c), Remarks (i)–(ii)) | same, reworded. Filed citations follow their texts to the ids they now have: Part VII §11(i) → ArithmeticTensorProductFormulaPartVII 11.1(i); Part VIII §14(c) → 14.2(c); Part V §§6(e), 7(iii), 10 → 6.4(e), 7.3(iii), 10.1; Part VI §1 → ArithmeticTensorProductFormulaPartVI §7.1 (Remark); Part IV §§9, 10 → §§9.4, 10.4; Part III §§2(i), 7(b), 14 → §§2.1(i), 7.2(b), 14.1; PP §1(b) → PlanarPricesInPositiveCharacteristic §2.4; PP §3 → its §4.3. Statuses same |
| §3 the arithmetic statements | 3.1 | same |
| §4 reduction | 4.2 (definitions (a)), 4.3 (route steps 1–2 as limit data), 4.4 ((b)(i), (ii), with (iii) added) | same, reworded; status T2 same |
| §4 Needs: the addition to AP2 §1.3 | 4.1 (moved: its home ArithmeticTensorPricesPartII is an open pull request, so it is a section of this roadmap saying where it belongs) | same statement, v^λ kept; status T1 |
| §5 backings and the strip | 5.2 ((a), (b)), 5.3 ((c) with the filed Check), 5.4 ((d), (e)) | same; statuses (b), (c) T2, (d), (e) T1 |
| §5 Needs: the addition to AP §8.1 (Hölder) | ArithmeticTensorPrices §8.6, written as the unit `additions/holder-inequality-for-soft-maxima.md` at the end of that roadmap's Layer 8 (an addition goes at the end of its layer, not beside §8.1) | the inequality is stated for w, w′ ≥ 0, the filed case w, w′ > 0 included; the equality case and the normalised family as filed |
| §6 volumes under a thermal family | 6.1 (the laws L_v of the filed setup), 6.2 (the inequality) | same |
| §7 systems; the bundle | 7.1 (a), 7.2 (b), 7.3 (c) | same |
| §8 the manuscripts | 8.1 (a), 8.2 (b), 8.3 (c), 8.4 (d) | same, reworded. The filed line locators of build/main.tex (AT l.1279, MS l.9633, …) are carried as printed theorem numbers and pages, as the rules on sources require |

The end goal of the filed "Why it matters" opens the Summary: zeros of elliptic L-functions on Re s = 1, rank equal to order of vanishing, and finite Ш, through ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Beyond the filed text

- 2.1(a′), the per-dimension induction step; 2.3, flats on every real inner product space over every field of characteristic 0; 4.4(iii), reductions along every residue datum; 5.1, the volume rules at every tariff (a `gaps` entry of the plan, stated here).
- The division of the filed route of §1 into sections 1.1–1.4, and of §4's route into 4.3; 6.1 as a section.
- The Checks and examples of every layer, and the downstream consumers.
- The Lean file and its restated definitions; the "Lean:" lines.
- In the §8.6 unit: the w = 0 case and the Checks.

## Doubts about the filed text

None. I did not reopen the collection's Lean files to re-verify the filed T2 statuses. The design and its two reviews read them, and the statuses are carried as filed. In this job I read ReductionAPI.lean, Compare.lean (`Law.Good`) and the extraction list of the sources cache, only to check that the Lean structures match the library's.
