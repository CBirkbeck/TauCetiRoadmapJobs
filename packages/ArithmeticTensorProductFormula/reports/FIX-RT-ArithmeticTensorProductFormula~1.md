# FIX-RT-ArithmeticTensorProductFormula~1

This repair answers the red-team reviews RT-ArithmeticTensorProductFormula~1a and ~1b. Each review raises one finding, F01 (P2). The two F01s make the same claim, so one section settles both. Review a also lists four small corrections (C01–C04) and three format notes (N01–N03). Review b lists six small corrections (C01–C06) and two format notes (N01, N02).

I verified all of them and applied all but b/N01, which asks for a change at the port, not now (see below). b/C06 is applied through the alternative that the correction itself offers: the determination of a measure by its hinge integrals is stated in 11.5 of this roadmap, as 11.5(7). It is no longer a unit added to InfinitelyDivisibleLawsAndTriangularArrays. That change also settles the gate failure of the earlier attempt (see Checks).

Files changed:
- `packages/ArithmeticTensorProductFormula/README.md`;
- `packages/ArithmeticTensorProductFormula/Suggested.lean` (one binder, and the theorem `measure_eq_of_integral_hinge_eq` for 11.5(7));
- `packages/ArithmeticTensorProductFormula/sources.toml` (one locator);
- `packages/ArithmeticTensorProductFormula/additions.json`: the record `hinge-determination-of-measures` now names a section of this roadmap, 11.5;
- removed: `packages/ArithmeticTensorProductFormula/additions/hinge-determination-of-measures.md` and `.lean`.

`metadata.toml`, `design/plan.json` (its `gaps` list stays empty) and the other three units are unchanged.

## RT-ArithmeticTensorProductFormula~1a/F01, RT-ArithmeticTensorProductFormula~1b/F01 (P2) — applied

**Verified.** Section 1.2(c) proves W(S ∪ {J·e}) − J → W(S)/2. So the new value is J + W(S)/2 + o(1), and the increase over W(S) is J − W(S)/2 + o(1).

Test case from the 1.2 Check: S = {(0, 0), (1, 0)}, e = (0, 1), W(S) = 1.
- W(S ∪ {J·e}) = (1 + J + √(1 + J²))/2.
- At J = 10 this is 10.524938, so the increase is 9.524938.
- The Summary's old wording gives an increase of J + 1/2 = 10.5.

**Change.** README Summary, first headline.
- Old: "adding J·e, for a unit e orthogonal to S, raises it by J + W(S)/2 + o(1)".
- New: "for a unit e orthogonal to S, the first intrinsic volume of S ∪ {J·e} is J + W(S)/2 + o(1) as J → ∞".

**Pattern.** I searched the README, `Suggested.lean` and the units for every occurrence of the far-point limit ("W(S)/2", "w(S)/2", "+ o(1)", "raises"). Each of these states the limit of W − J correctly:
- 1.2(c), its route and its Check;
- 1.4(b), its route and its Check;
- the route of 7.5;
- the docstring of `tendsto_firstIntrinsicVolume_insert_smul_sub`.

## Small corrections and format notes

- **a/C01 — applied.** The two-wire instance does take arguments.
  - In OAI26lib HeckeWeil/Prism/Wire/Conclusion.lean, `wireAPI` stands under `variable [KernelAPI] [WidthRules] [SaleAPI] [Price.ScoreRules] [MaskAPI] [Law.VolRules]`. The earlier attempt read this file at commit 25d68c0, and I read it again at the repository's main branch: the line is the same.
  - The other two instances: Mask/Proof.lean takes `[WidthRules] [Price.ScoreRules] [SaleAPI] [KernelAPI]`, and Sale/Proof.lean takes `[WidthRules] [Price.ScoreRules]`.
  - The Conventions now list the two-wire instance with the feature and mask instances: they "take only the classes of earlier layers … and for the two-wire instance also the mask and volume classes".
- **a/C02 — applied.** The 11.7 Check "One tap mask" now computes packet(b_i, X_i) = tap(X_i, r_i) and applies the first statement at x = 1, which gives [0]. It then says that this bank is not below the intercept of r_i, so the second statement does not apply, and that its right side would still be [0].
- **a/C03, b/C05 — applied** (the same correction). The later parts of the family are now written as planned, in these places:
  - the Summary ("are planned to state", and "their construction is planned for later parts");
  - the Conventions, under Implications;
  - 5.4, for the strip theorem;
  - 9.1 ("is planned for ArithmeticTensorProductFormulaPartII");
  - the Downstream entries for Part II and Part IX, and "The planned PressureLawsAndTaggedPacketsPartII, PartIII and PartIV";
  - the Scope ("is planned to own", "are planned to own", "are planned to be stated there", "is to relate … and to cite").
- **a/C04 — applied**, together with b/C03 (below). In the translation route of 4.4 the weight is now θ, and the joint clause is applied "with both scores equal to s".
- **b/C01 — applied.** The Implications paragraph of the Conventions now lists the statements that quantify over prices on Site at w: Layers 5–8 other than 7.4, 10.3(4), the last clause of 10.4, 11.6, 11.7 and 13.1.
  - A new bullet says that Layer 4, 10.3(1)–(3) and the first two clauses of 10.4 hold at every (S, W), and the clauses of 4.4(h) under their norm hypothesis.
  - The same bullet says that 7.4, Layer 9, 11.5 and Layer 12 mention no price.
  - The Scope's "Status of the statements" now refers to that list.
- **b/C02 — applied.** The Summary now names ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, as the filed "Why it matters" does.
  - These are the roadmap folders of the open roadmap pull requests that add those texts. I confirmed them in the list of open roadmap pull requests.
- **b/C03 — applied.** In 4.4(h) the translation clause now reads P((f + e)_*V, s; T) = P(f_*V, s; T), for V on any S′ and f : S′ → E′. The old form is kept as the case of a view V on E′ with f the identity. The route was rewritten for f.
- **b/C04 — applied.** §10.3 is added to the needs line and to the Dependencies line of 13.1, because step 1 uses the atom and product rules of 10.3(1). No cycle arises: 10.3 needs 4.1–4.5 and 10.2.
- **b/C06 — applied differently: the statement moves into this roadmap, the alternative the correction offers.** The correction says the unit §3.8 would be the only statement of InfinitelyDivisibleLawsAndTriangularArrays off the real line. It offers two repairs: a sentence and a needs line in the unit, or the statement in 11.5 of this roadmap with a sentence saying where it belongs. I took the second, for a mathematical reason.
  - **The reason.** On the line, step 1 of the route alone proves the theorem. The hinges at x = ±1 give μ((t, ∞)) and μ((−∞, −t)) for every t > 0, with no integrability in a. Every hypothesis beyond step 1, and the whole argument of steps 2–5 (second moments, ψ, characteristic functions of the measures (1 − cos⟨z, ·⟩)·μ, the countable cover), concerns several dimensions. Written in the generality of that supplier, whose laws and Lévy measures are on ℝ, the unit would therefore not be the statement this roadmap needs.
  - **Owner.** I searched by object (hinge integrals, determination of measures on Hilbert spaces through projections or characteristic functions, Cramér–Wold) in the roadmaps on main, in the open roadmap pull requests at their heads and in the board's packages. None states it; LevyProcesses is on ℝ too.
  - **Earlier history.** The accepted design stated it here, in 11.5. Round 3 of the package repair moved it to the supplier at the request of the package review (REV-PKG~2 F01). That review's reason was that the statement is general. It is, but it is general beyond that supplier's subject, which neither that review nor the move addressed.
  - **Changes in 11.5.** (6) and its route are unchanged, so ArithmeticTensorProductFormulaPartII's citations of "§11.5(6)" and "step 2 of the route of §11.5" stay valid. The general statement follows as (7), the next free number label of Layer 11. It has the statement of the former unit, with H for the space, since the Conventions reserve E. It also has its route of five steps, made explicit where the unit was terse, and a sentence saying why it is stated here.
  - **New Checks.** The exponential Lévy measure on ℝ is moved from the unit, with E₁(1) and the right derivative. A new negative control, ν = k^(−5/2) dk on (1, ∞), satisfies every hypothesis but integrability in a: f(1, 1) = 4/3, while ∫_0^∞ f(1, a) da = ∞.
  - **`Suggested.lean`.** It gains `measure_eq_of_integral_hinge_eq`, with the signature the unit had under this roadmap's namespace and `⟪x, k⟫` for `inner ℝ x k`. Its docstring and the module docstring are updated.
  - **Elsewhere.** The Summary's list of suppliers, the Conventions (clause labels), the Dependencies of Layer 11, the Downstream entry for Part II and the Scope and ownership no longer cite InfinitelyDivisibleLawsAndTriangularArrays. The Scope says "three sections" are added to other roadmaps, and gives the reason for 11.5(7) beside the one for 1.2(c). The subsection "From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays" is removed, and the Mathlib contracts gain `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`, `MeasureTheory.Measure.ext_of_charFun` and `MeasureTheory.Measure.withDensity` (11.5).
  - **Records.** The `additions.json` record `hinge-determination-of-measures` now names this roadmap as supplier, with id 11.5 and the title of 11.5, as the record of 1.2 does. The unit files are removed.
- **a/N01 — applied.** `width` now carries `[BorelSpace E]`. Its only use, `IsPrice C width P` at `Site`, still elaborates.
- **a/N02 — applied.** §5.2 is added to the needs lines and the Dependencies of 7.5 and 8.1.
- **a/N03 — applied.** The Locators line of 11.5 now cites OAI26RHE, the paragraph "One row and one tap" after Definition 3.57 (p. 179), for the measure of that definition.
  - I checked the extraction: OAI26RHE line 9189 is the running head with the printed page 179, line 9193 is the paragraph, lines 9210–9215 state the determination off zero, and Definition 3.57 is at line 9169.
  - In `sources.toml`, the OAI26RHE locator gains that paragraph, and its `cited_for` gains "11.5".
- **b/N02 — applied.** In the 11.2 Check, "This is the tap of 11.2" now reads "This is the tap defined above".
- **b/N01 — no change now.** It asks that the needs lines reading "ArithmeticTensorPrices Layer 8 (its section on …)" and the like cite `§8.6`, `§8.7` and `§3.4` once the units are on main. While they are not, the layer form is the one the section check accepts, and the worker's port renames them. Its fourth id, §3.8, no longer arises.

## Checks

- **Gate failure of the earlier attempt: settled.** The worker reported this warning: `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean:442:57`: `NNDist.nndist` has been deprecated.
  - **Its source.** Line 442 of that file on main (18fd259) uses `nndist`, a name the pinned Mathlib deprecates (`Mathlib/Topology/MetricSpace/Pseudo/Defs.lean` line 282, since 2026-11-07). That file imports nothing this package writes.
  - **How our build reached it.** The targeted build of this fix lane builds each supplier whose `Suggested.lean` the package's units change, and every module that imports one. The unit §3.8 changed `InfinitelyDivisibleLawsAndTriangularArrays/Suggested.lean`. `SkorokhodSpace/Suggested.lean` imports that file and also `MathematicalStatisticsAsymptotic.Suggested`, and that build counts warnings in every file.
  - **Why it is gone now.** With 11.5(7) stated here (b/C06 above), no unit changes InfinitelyDivisibleLawsAndTriangularArrays. I ran the worker's own package check (`additions.package_problems` and `apply_package`) on this package against main: no problems. The only supplier file our units change is now `MeanWidthAndCauchyFormulas/Suggested.lean`. Nothing on main imports it, and it imports only Mathlib and one Tau Ceti module. I elaborated it with the unit §3.4 applied: exit 0, with only `sorry` warnings. No `Suggested.lean` on main other than MathematicalStatisticsAsymptotic's uses `nndist`.
- **Elaboration.** I ran `lake env lean packages/ArithmeticTensorProductFormula/Suggested.lean` from the content checkout. It exits 0, with ten warnings "declaration uses `sorry`", one per theorem, at lines 92, 102, 393, 406, 534, 543, 556, 568, 587 and 626. No `TauCeti.*` object file needed building.
- **Signatures.** I elaborated a scratch copy of `Suggested.lean` with `#check @name` appended for all 60 declarations: exit 0, no error.
  - `measure_eq_of_integral_hinge_eq` carries `[CompleteSpace H] [SecondCountableTopology H] [MeasurableSpace H] [BorelSpace H]`, `[SFinite μ] [SFinite μ']`, both no-mass hypotheses, the two integrability hypotheses, the common integral, and integrability on `Set.Ioi 0` for `volume`. This is README 11.5(7) clause by clause.
  - `width` now takes `[MeasurableSpace E] [BorelSpace E]`.
  - `eq_boseMeasure_zero_of_integral_hinge_eq` is unchanged.
  - The definitions `pad`, `groupAlong` and `toBits` do not take `[Field K]`, and none needs it, as before.
- **Dependency check:**

```text
depcheck: 70 roadmaps, 256 edges, 0 problem(s)
```

- **Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Citation leads** (`roadmaps resolve`). It lists ArithmeticTensorPrices §§8.6 and 8.7 and MeanWidthAndCauchyFormulas §3.4. These are this package's own units, and their ids are still free on main. It finds no unknown Lean name.
- **Sources.** No new source. The repository file Wire/Conclusion.lean of OAI26lib was read again online, at its main branch, to confirm a/C01. Nothing is missing, and no `needs-references.toml` was written.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: W(S ∪ {J·e}) = J + W(S)/2 + o(1) | S = {(0,0),(1,0)}, e = (0,1), J = 10 and 100; S = {0} | (1 + 10 + 10.049876)/2 = 10.524938 against 10.5; (101 + 100.004999)/2 = 100.502500 against 100.5; error (√(1 + J²) − J)/2 ≈ 1/(4J), so 0.025 and 0.0025; S = {0}: W = J exactly | true; the old "raises it by" gave 11.5 at J = 10 | Summary sentence |
| 4.4(h): P((f + e)_*V, s; T) = P(f_*V, s; T) | S′ one point, f(c) = p; f not injective; e = 0; T = 0; a cut price as negative control | one point: both sides are the atom value charge‖T‖_(C,s), e.g. 3 = 3 for T = (1, 1), s = (0, 3) at the cold tariff; (· + e)_*(f_*V) = (f + e)_*V since push-forwards compose; the cut price has W({(−1,0),(1,0)}) = 1 ≠ 2 = the distance, so it is excluded by the norm hypothesis | true; the old form was ill-typed for V on S′ ≠ E′ | statement generalised, old form kept as a case |
| 4.4 route (θ) | θ = 1; θ → 0 | θ = 1: the constant placement e, whose atom value is at most P(f_*V, s; T) by single entries; moving (1 − θ)f + e to f + e costs Σ_a θ‖f(a)‖·ln\|X/~_a\| → 0 by (g) | sound | weight renamed θ |
| 11.5(7): hinge integrals determine μ | H = 0; H = ℝ with ν = e^(−k)k⁻¹dk on (0, ∞); ν = k^(−5/2)dk on (1, ∞); μ against μ + δ_0; Site with μ′ = B_0 | H = 0: both measures are 0. Exponential: f(−1, a) = 0, f(1, 1) = e^(−1) − E₁(1) = 0.3678794 − 0.2193839 = 0.1484955, also ∫_1^∞ E₁ = [tE₁]_1^∞ + e^(−1); −∂f(1, ·)/∂a at 1 = E₁(1); ∫_0^∞ f(1, a) da = ½∫k·e^(−k)dk = ½. k^(−5/2): f(1, 1) = 2 − 2/3 = 4/3, hinges integrable (≤ \|x\|k·k^(−5/2)), ∫ k²/2 dν = ∞. δ_0: hinges vanish at 0 for a > 0. B_0: ∫_0^∞ ln Z_0 = π²/6 = 1.644934 | true; the last hypothesis is not implied by the others; no mass at 0 is needed | stated here as (7) |
| route of (7), steps 1–5 | each identity | step 1: μ{⟨x, ·⟩ > t} = ∞ for some t > 0 would force f(x, a) = ∞ for a < t, so it is finite, nonincreasing and right-continuous, hence the right derivative of −f(x, ·); step 2: ∫_0^∞ (t − a)⁺ da = (t⁺)²/2, by Tonelli (s-finite); step 3: \|e^(iθ) − 1 − iθ\| ≤ θ²/2; step 4: −i⟨y,k⟩ + (i⟨y+z,k⟩ + i⟨y−z,k⟩)/2 = 0, −1 + ½ + ½ = 0, and e^(i⟨y,k⟩)(1 − cos⟨z,k⟩) remains; 1 − cos θ ≤ θ²/2 makes μ_z finite; `ext_of_charFun` at the pin asks for finite measures on a complete second-countable Borel real inner product space; step 5: d ∈ D₀ near k gives ⟨d, k⟩ > 0, then q ∈ ℚ, q > 0 puts q⟨d, k⟩ in (0, 2π) | sound | route written out |
| Lean `measure_eq_of_integral_hinge_eq` | elaborated type; the junk value of the Bochner integral | every hypothesis of 11.5(7) is a binder; integrability of each hinge is assumed for both measures, so `heq` compares true integrals; `hint` uses `volume` on `Set.Ioi 0` | agrees with README 11.5(7) | new declaration |
| 11.7 Check "One tap mask" | k = 0 and k ≥ 1 banks | packet(tap mask of r_i, y) has words d(∗), score d(∗)·b_i and value y^(d(∗)), with N = 0, so it is tap(y, r_i); "below" asks b_i < b_i, which fails; the first statement gives [0]; the right side [Σ ex(r_i, r_i)] = [0] | true, and now says why the hypothesis fails | Check rewritten |
| Implications list | the standing hypothesis of each section | 5.3, 5.4, 6.1, 6.2, 7.1–7.3, 7.5, 8.1, 8.2, 10.3(4), the last clause of 10.4, 11.6, 11.7, 13.1: P or L on Site; Layer 4, 10.3(1)–(3), the first two clauses of 10.4: general (S, W); 7.4, Layer 9, 11.5, 12.1: no P | exact | Conventions and Scope |
| Conventions: instance arguments | Wire/Conclusion, Mask/Proof, Sale/Proof | 6, 4 and 2 instance arguments, all classes of Layers 1, 4, 7, 9, 10 and 11, earlier than 13 (two-wire) and 11 (mask) | true | bullet moved |
| Needs: 7.5 and 8.1 ← 5.2; 13.1 ← 10.3; 11.5 without the supplier | cycle check | 5.2 needs 5.1; 10.3 needs 4.1–4.5 and 10.2; 11.5 needs 9.1, 9.3 and 9.5; the section check reports 0 findings | no cycle | needs and Dependencies |
| `width` with `[BorelSpace E]` | S = {0, e} in `Site`; elaboration | value √(2π)·(1/√(2π)) = 1, unchanged; `IsPrice C width P` elaborates at `Site` | agrees with README 1.1 | binder added |
| 11.5 locator | OAI26RHE p. 179 | the running head reads 179; the paragraph follows Definition 3.57 (p. 178) and states the determination off zero for the measure of that definition | correct | locator added |
| Summary end-goal names | the open roadmap pull requests that add the three folders, against the filed names | the folders are ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness | match the filed text | names |

## Beyond the filed text

- The translation clause of 4.4(h) is stated for any placement f : S′ → E′, with the filed form P((· + e)_*V, s; T) = P(V, s; T) as its case.
- The Conventions say which statements are implications about prices on Site at w.
- The manuscript locator of 11.5 is added.
- 11.5(7), the determination of an s-finite measure with no mass at 0 on a separable real Hilbert space by its hinge integrals, with its route, its Checks and the Lean theorem `measure_eq_of_integral_hinge_eq`. The filed §11 names this determination in its route (Root/Unique.lean with Mathlib `Measure.ext_of_charFun`). Earlier rounds of this package had it as a unit of InfinitelyDivisibleLawsAndTriangularArrays, and before that as a clause of 11.5.
- `width` takes `[BorelSpace E]`.

## Notes for the maintainer

- **The hinge determination changed owner.** InfinitelyDivisibleLawsAndTriangularArrays no longer receives a unit §3.8 from this package, and no roadmap cites that id (checked on main, at the open heads and in the board's packages). The statement is now ArithmeticTensorProductFormula 11.5(7), with the Lean name `TauCetiRoadmap.ArithmeticTensorProductFormula.measure_eq_of_integral_hinge_eq`. That theorem was formerly `TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.measure_eq_of_integral_hinge_eq`, in the unit.
- **A review could raise the owner again.** The package review REV-PKG~2 F01 had asked for this statement to be a supplier addition. Review a lists its place in the supplier as a question for the human reviewers, and review b's C06 offers stating it here. The reason given above (on the line step 1 alone proves it, so its substance lies beyond that supplier's subject) is the mathematical answer. If the human reviewers prefer the supplier, the unit text is in the board history (package round 7).
- **The lint warning on main.** It is still on main. Replacing `nndist` by `nnDist` at line 442 of MathematicalStatisticsAsymptotic/Suggested.lean removes it. Every package whose addition changes InfinitelyDivisibleLawsAndTriangularArrays, LevyProcesses or another module imported by SkorokhodSpace will meet it in this lane's build. That build passes no folder to its warning filter, while the gate's own build does.
- **ArithmeticTensorProductFormulaPartII** (accepted design on the board) cites §11.5(6) and "step 2 of the route of §11.5". Both are unchanged.
- **End-goal names.** The end-goal roadmaps are now named as the filed text names them, by the folder names of the open roadmap pull requests. The merge order still lists the board package names (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves, TorsorPointsAndPairingIncrementsForTateShafarevichClasses). No `*Needs:*` line or contract cites them, so no edge changes.
- **Other names.** No other name or id that other roadmaps cite changed. The ids of the three remaining units (ArithmeticTensorPrices §§8.6 and 8.7, MeanWidthAndCauchyFormulas §3.4) are unchanged and still free on main.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| Why it matters (end goal) | Summary | same names as filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness. They replace the board package names the README carried (b/C02) |
| §1 (the far point) | Summary headline; 1.2(c) unchanged | the Summary now states the limit as 1.2(c) does (F01); the filed statement is unchanged |
| §4(h) (translation) | §4.4(h) | corrected: RT-ArithmeticTensorProductFormula~1b/C03. Filed: "for a separating view V on any set S … P((· + e)_*V, s; T) = P(V, s; T) for e ∈ E". New: "P((f + e)_*V, s; T) = P(f_*V, s; T) for every e ∈ E′", which reads as filed for a view V on E′ and f the identity |
| §7, §8, §13 | §§7.5, 8.1, 13.1 | same statements; needs lines only (5.2; 10.3) |
| §11 | §§11.2, 11.5, 11.7 | same statements. The determination by hinge integrals named in the filed route is stated in this roadmap as 11.5(7), as the filed route has it, instead of a unit of InfinitelyDivisibleLawsAndTriangularArrays, which the filed text does not name. A Check of 11.2 and one of 11.7 are reworded, and the 11.5 locator is added |
| Scope (later parts) | Conventions, 5.4, 9.1, Downstream consumers, Scope and ownership | reworded as planned parts; the division among the parts is as before |

No other filed section was touched.
