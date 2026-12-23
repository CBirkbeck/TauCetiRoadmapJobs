# FIX-DESIGN-PressureLawsAndTaggedPacketsPartV~2

One review (REV-DESIGN-PressureLawsAndTaggedPacketsPartV): one finding (F01), four small corrections (C01–C04) and four format notes (N01–N04). All are right and all are applied. The repair of F01 also found and fixed a second error in the same Check.

## F01 (P2) — applied

The 4.8 Check "Binary digits digitize ℚ" now handles w < 0 first: the only admissible x with abs(x) ≤ e^w is then 0, and the empty family works. For w ≥ 0 we have k ≥ 1 and 2^k ≤ 2e^w. In the same Check, `log 6.8284` becomes `log(4 + 2√2)`, because rounding the constant down is false, and D at H = 2 becomes 5.5975. The plan.json test is updated to match.

Evidence for the finding:
- **The refuting instance.** At H = 1 and w = −10 the old construction takes k = 0, so the family is the single coefficient −1. Its weighted sum is 3.4142, against a bound of e^(3.149 − 10) ≈ 0.00106. The empty family has both sums equal to 0 and represents 0 by the empty sum.
- **The same pattern.** The step `e^(Hκ₀)·2^k/(1 − 2^(−1/2)) ≤ e^(Hκ₀ + log 6.8284 + w)` needs 2^k(2 + √2) ≤ 6.8284·e^w. At 2^k = 2e^w the left side is (4 + 2√2)·e^w, and 4 + 2√2 = 6.828427 > 6.8284. The weighted sum itself is e^(Hκ₀ + w)·2(√2 − 2^(−k/2))/(√2 − 1) at w = (k − 1)·log 2. This is 6.828390 times e^(Hκ₀ + w) at k = 34 and 6.828401 times at k = 35. So the rounded bound fails for every k ≥ 35. A direct computation at H = 1, w = 40·log 2 (k = 41) gives the ratio 6.828424. With the exact constant, the largest ratio over H ≤ 3 and k ≤ 59 is 6.8284271, which does not exceed 4 + 2√2.

No other Check or route in the README uses this construction: a search for "least with" and for the bound on digits finds only this Check. The other Check on Digits (the empty vocabulary) and the equal-costs sentence still hold; in the latter "≤" became the strict "<" that e^w < 2^k gives.

## Small corrections and format notes (applied, none disputed)

- **C01.** The Summary's fourth headline is now the named statement 4.9(b): the prism statement, layer structures at 2, the supply of digits and the supply of layouts give C ≥ 1 with engines for every setup with the pressure laws over a Galois F, on a scene with a tripods datum on seven axes. Its status is given: proved in the collection's Lean development, with its route in PressureLawsAndTaggedPacketsPartX through Transmission and ConsoleSupply. 4.9(c) is relabelled "The composition" and says that it is bookkeeping by modus ponens, not a headline. The statement of plan.json 4.9c says the same, so the package does not put it in `Suggested.lean`.
- **C02.** Part IV's design (board PR head f5b1cee) defines additive, bounded and shifted tests at the opening of its §1.1, and its Conventions do not. Four pointers now name §1.1: Conventions "parts cited" and "Tests", Scope, and the PressureLawsAndTaggedPacketsPartIV contract. Two places in plan.json name it too: the 1.2c hypothesis and the supplier "what". The filed clause "the counterpart for labels of AlmostPeriodicityAndBohrSets §3.1" is restored into (i) of the planned addition, both in the README contract and in the plan's gap detail. I checked it on main: §3.1 is μ(XZ⁻¹)μ(Y) ≤ μ(XY⁻¹)μ(YZ⁻¹). The Scope's "beside 1.2" now reads "in the section this roadmap adds to EntropyAndSourceCoding Layer 1, stated below".
- **C03.** EntropyProfilesAndGaussianModels' `additions.json` adds `1.4` "The equality case of relabelling" to EntropyAndSourceCoding Layer 1. The plan's unit heading `### 1.4` is now `### 1.N`, with a note: 1.N is the next free id when the package is written, and the second package to merge renumbers. The README names the section only by its layer and a description, so it needed no change.
- **C04.** The route sentence of 3.6(a)(ii) is replaced with a correct argument:
  - K is the localisation of O_K at the nonzero integers (Mathlib `IsIntegralClosure.isLocalization`, using the instance `IsIntegralClosure (𝓞 K) ℤ K`).
  - So M = W(A_w) ⊗_ℤ O_K → Q is the localisation of the module M (`isLocalizedModule_iff_isBaseChange`).
  - Its kernel is the ℤ-torsion of M (`IsLocalizedModule.eq_zero_iff`), which is 0.

  All three names were checked at the pin. They are added to the 3.6 Needs line, the Mathlib contract and the 3.6a prerequisites in plan.json.
- **N01.** These process words are gone: "as the filed text of this roadmap uses them"; the numbering note, now "The other parts of the family cite the sections of this roadmap as §1–§9" with the column "Cited as"; "added after the filed ones"; "The filed (e)"; "as filed" in the statuses of 3.6 and 3.7. In the same pattern, "keeps its filed numbers" (the Part III pointer) now reads "takes the numbers by which the family cites it". The statuses themselves (T2) are kept as filed.
- **N02.** `IsTotallyComplex` is now `NumberField.IsTotallyComplex` in three places: 4.8(b), its Needs line and the Mathlib contract. plan.json 4.8b is updated too. At the pin it is declared at `Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean:219`, inside `namespace NumberField`.
- **N03.** 2.3 is added to the 3.7 Needs line and to its Dependencies sentence. The prerequisite `target:2.3c` is added to plan.json 3.7a.
- **N04.** The EntropyAndSourceCoding item leaves the Needs line of 1.2 and becomes a sentence after it: the comparisons of (c) and (e) are with the planned section, and no clause of 1.2 rests on it. The Dependencies item for it is removed as well. The planned addition stays under Exact supplier contracts. plan.json keeps its `gaps` entry and the `gap:` prerequisites of 1.2c and 1.2e, which record which targets the planned section serves; `validate_plan` accepts this. The filed Needs line said that no statement depends on the addition, so the meaning is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Binary digits Check (4.8), old | H = 1, w = −10 | k = 0, family {−1}: 3.4142 against 0.00106 | false | w < 0 case added |
| Binary digits Check, new, w < 0 | H = 1, w = −10 | empty family: Σe^(−κ) = 0 ≤ 1, weighted sum 0 ≤ e^(D−10), represents 0 | true | — |
| Binary digits Check, new, w ≥ 0 | H = 1, w = 0 | k = 1, family 1, −2: Σe^(−κ) = 0.5 ≤ 1; weighted 11.657 ≤ e^(κ₀)(4 + 2√2) = 23.314; represents −1, 0, 1 | true | — |
| constant of the Check | H = 1, w = 40 log 2 (k = 41); k = 34, 35 | rounded: ratio 6.828424 > 6.8284; closed form 6.828390 (k = 34), 6.828401 (k = 35); exact: maximum ratio 6.8284271 ≤ 4 + 2√2 over H ≤ 3, k ≤ 59 | rounded false | log(4 + 2√2) |
| D values | H = 1, 2 | κ₀ = 1.22795, D = 3.14904; κ₀ = 1.83820, D = 5.59749 | 5.598 was wrong in the 3rd decimal | 3.1490, 5.5975 |
| equal costs (4.8 Check) | w ≥ 0 | Σ ≥ 2^k(k + 1)^H > 2^k e^D > e^(D+w) once (k + 1)^H > e^D | true | ≤ → < |
| Summary headline 4 against 4.9(a), (b) | Galois F; F = ℚ | hypotheses Galois F, seven axes, Laws, as in GateStep; F = ℚ: Engines vacuous (4.9 Check) | true | rewritten |
| 4.9(c) | unfold the two named statements | ConsoleSupply (Angular, Grading) applies to P with Laws ⊇ Angular ∧ Grading; then Transmission by modus ponens | true, bookkeeping | labelled |
| 3.6(a)(ii) route | K = ℚ; ℤ/2 in place of W(A_w); the reviewer's ℤ² → ℤ → ℚ | K = ℚ: W → ℚ ⊗ W injective, W being a ℚ-algebra; ℤ/2: M = (ℤ/2)^(n_K) is torsion, localisation 0, as the Check says; ℤ²: surjective up to denominators with kernel ℤ, so the old inference fails | new route true | replaced |
| Part IV §1.1 pointer | Part IV design at f5b1cee | §1.1 opens with bounded by d, shifted, additive; its Conventions have none of them | true | 4 + 2 places |
| AP §3.1 as counterpart | §3.1 on main; trivial group | μ(XZ⁻¹)μ(Y) ≤ μ(XY⁻¹)μ(YZ⁻¹) against H(Y) + H(XZ⁻¹) ≤ H(XY⁻¹) + H(YZ⁻¹); trivial group 0 ≤ 0 on both | true | clause restored |
| 3.7 Needs | Barrier, 3.7(a) | uses a_l and tilt_l(t) of 2.3(c) directly | true | 2.3 added |
| 1.2 Needs | routes (a)–(g) | none uses the planned EntropyAndSourceCoding section | true | item moved |

`Suggested.lean`: there is none at the design stage, so there is nothing to `#check`.

## Checks

`validate_plan` on plan.json: `[]`.

Dependency check:

    candidate: PressureLawsAndTaggedPacketsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 91 roadmaps, 380 edges, 0 problem(s)

The edge count fell from 384 because the 1.2 Needs line and the Dependencies no longer name EntropyAndSourceCoding (N04). EntropyAndSourceCoding stays a roadmap-level supplier through the comparison and contract lines. My first wording of the Scope sentence (C02) and of the N04 sentence contained "Exact supplier contracts". The check reads any line with "suppl" as a supply line, so that wording created false edges to SaturationAndQuantifierElimination, MetricUltraproductsOfNormedRings and AlmostPeriodicityAndBohrSets ("placed after MetricUltraproductsOfNormedRings"). Both sentences now say "stated below" or "stated at the end of this README", and the false edges are gone.

Section check:

    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:117: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:176: ArithmeticTensorProductFormulaPartX §4.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:351: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:384: PressureLawsAndTaggedPacketsPartIII §3.7: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:384: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 5 finding(s) against 555782772eee (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These are the same five citations the review reported, at shifted line numbers. The three suppliers exist only as board designs, and the review resolved each citation by hand. No edit of this package can clear them; they clear when those designs become pull requests. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

## For the maintainer

- No name that other roadmaps cite changed. The clause labels of 4.9 are unchanged, and only the bold title of (c) changed.
- The planned EntropyAndSourceCoding unit carries the id `1.N` in the plan. The package takes the next free id of Layer 1 as the supplier then stands. EntropyProfilesAndGaussianModels plans its own `1.4` there, so the second package to merge renumbers.
- Answers to the review's questions for the author. No edit was made for them, since they are not findings.
  - (1) In Conventions "What does not occur", "this roadmap" is Part V. The sentence says only that the route of Part I §5.8 lies outside Part V, which is true.
  - (2) The Comparison does not repeat the filed clause that the import closure of Sharp/Gates.lean contains, through Sharp/Flowering.lean and RC/MNP.lean, one definitions file of the ExtendedRiemannHypothesis folder. I did not open MNP.lean either, and no finding asks for the clause.
  - (3) The "Part III would prove engines" sentence is in PressureLawsAndTaggedPackets' own Downstream consumers, not in this design.
- Ownership against open pull requests was not re-checked beyond the review's search: no new object was added.
- No text read in this round asked for any action outside the brief.

## Beyond the filed text

- In the 3.6(a)(ii) route: the Mathlib declarations `IsIntegralClosure.isLocalization`, `isLocalizedModule_iff_isBaseChange` and `IsLocalizedModule.eq_zero_iff`.
- In the 4.8 Check on binary digits, which is the design's own and not filed: the case w < 0, the exact constant 4 + 2√2, and the failure of the rounded constant for k ≥ 35.
- The sentence in 4.9(c) saying that the composition is bookkeeping.

## Doubts about the filed text

None new.

## Filed text

| filed section | here | change in this round |
| --- | --- | --- |
| Scope paragraph (the gate step, §§8–9) | Summary, fourth headline | reworded (C01): stated as the filed §9(b), with its filed status |
| §2 | 1.2 | reworded: the filed Needs item on the EntropyAndSourceCoding addition, which the filed line itself says no statement depends on, moved to a sentence after the Needs line (N04). The addition is carried under Exact supplier contracts, with its filed clause "the counterpart for labels of AlmostPeriodicityAndBohrSets §3.1" restored (C02). "The filed (e)" became "(e)" (N01) |
| §6 | 3.6 | same statements; the route of (a)(ii) is reworded (C04); status T2 kept as filed |
| §7 | 3.7 | same statements; 2.3 added to Needs (N03); status kept as filed |
| §8 | 4.8 | same; the Mathlib name qualified (N02); the corrected Check (F01) is not part of the filed text |
| §9 | 4.9 | same: (a), (b) and their status unchanged; (c), which the design added beside the filed text, is labelled as bookkeeping (C01) |
