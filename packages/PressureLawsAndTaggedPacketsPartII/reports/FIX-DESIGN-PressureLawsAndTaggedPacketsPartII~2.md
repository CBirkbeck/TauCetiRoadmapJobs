# FIX-DESIGN-PressureLawsAndTaggedPacketsPartII~2

Repair of the review REV-DESIGN-PressureLawsAndTaggedPacketsPartII (of 63e3c22). Files changed: `packages/PressureLawsAndTaggedPacketsPartII/design/README.md` and `packages/PressureLawsAndTaggedPacketsPartII/design/plan.json`. `sources.toml` is unchanged: no source was added or dropped.

## F01 (P2) — applied

The finding is right. For K = ℚ(i), n_K = 2 and s = ∅, the budget of 2.8(b) is Σ_σ β(σ) ≥ 2n_K·log n_K = 4·log 2 ≈ 2.772589. With equal budgets at the two embeddings this gives β ≥ 2·log 2 ≈ 1.386294, so R_w = e^β/2 ≥ 2. The Check in 2.8 now reads "(b) asks 2β ≥ 4·log 2, that is β ≥ 2·log 2 ≈ 1.386294, and then R_w = e^β/2 ≥ 2 exceeds √2/4 ≈ 0.353553". Old: "β ≥ log 2, … R_w = e^β/2 ≥ 1".

Pattern: `plan.json` had the same slip in the test "Gaussian field" of 2.8(b) ("β ≥ log 2 gives R_w = 1"). It is corrected the same way. No other Check or example computes this budget.

## F02 (P2) — applied

The finding is right. ArithmeticTensorProductFormulaPartII is now an open pull request that adds the roadmap, and the section check reads it at that head (06f62f9). Every cited id exists there: 1.1, 3.1–3.5, 4.1–4.6, 5.1–5.4, 6.1–6.5, 7.4 and 9.1.

I confirmed that the signed form is read with a probe. On a scratch copy I wrote a non-existent `ArithmeticTensorProductFormulaPartII §6.99` on the `*Needs:*` line of 1.5. The check refused it: `UNRESOLVED: …:263: ArithmeticTensorProductFormulaPartII §6.99: not in the README`. The unsigned form is read by nothing.

What changed:
- Every `*Needs:*` line and every Dependencies paragraph now writes this supplier with a sign: 1.5, 1.13, 2.6, 2.7, 2.9, 3.10, 3.11 and the Dependencies of Layers 1, 2 and 3.
- Lists and ranges are collapsed under `§§`. For example, 2.9 now reads "ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4", where it had fifteen bare entries.

Pattern: the unsigned form had been used everywhere for one reason, that the supplier was a board package only. That reason no longer holds, so I signed it everywhere:
- the prose citations, among them Conventions (§4.4(d), §6.2), 1.5, 1.13 API, 2.6, 2.7, 2.9, 3.10, 3.11 and 3.12 items 5 and 8 (§7.4, §1.1);
- the Scope ("its §7.4", "its §9.1");
- the bullets under `### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII` (§3.1, …, §9.1(a)).

`plan.json` already wrote these prerequisites with `§`.

## Small corrections and format notes (all applied)

- **C01.** The Summary now names the end goals by their filed names, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.
  - Each of these is an open roadmap pull request (#7622, #7620, #7619 in the index), and each Summary states the result in question.
  - PressureLawsAndTaggedPackets cites RankAndOrderOfVanishing too.
  - The design report's sentence that these names "do not exist" was wrong.
- **C02.** Consumers that exist nowhere I can read are now described as planned:
  - PressureLawsAndTaggedPacketsPartIII–V, ActivationOfProjectedProducts and ArithmeticTensorProductFormulaPartX (a board target with no design);
  - Downstream consumers opens with "The consumers below are planned, …", and its entries use "is to use";
  - 1.1 and 1.13 say ArithmeticTensorProductFormulaPartX is "planned … to state their calculus" / "is to cite this section";
  - the Boundaries say arenas, kits and desks are outside this roadmap and planned for Parts III and IV.

  Pattern: I applied the same change to the remarks after 2.9 and 3.11, to the from_scene consumer bullet, and to the Scope bullet of 1.1/1.13.
- **C03.** Three changes:
  - Downstream consumers names one owner per form: AmenableGroups §9.7 for the invariant functional on bounded functions, and 1.4(c) for invariant means in the sense of 1.4.
  - The `*Needs:*` line of 1.4 drops AmenableGroups §6.3, which stays as the prose comparison already beside it, and drops the remark "which this roadmap adds".
  - A new prose sentence and the Layer 1 Dependencies now say which route needs what. The first route of (b) needs AmenableGroups §§9.2 and 9.7. (a), and (b) and (c) by the second route, need only ArithmeticTensorPricesPartII §4.1 and `LinearMap.exists_extend`.

  On the `*Needs:*` line the addition keeps the layer form "AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)". §9.7 is a planned addition, absent from main, so a signed `§9.7` there would be refused as UNRESOLVED. The Status line of 1.4 reads "(b) T1 by the second route, and by the first given AmenableGroups §9.7". In `plan.json`, 1.4(b) drops the prerequisite §6.3.
- **C04.** Two Checks are now literally true:
  - In 2.6, "no proper filter of states is good". The filter ⊥ tends to every limit and is eventually in every set, so it satisfies all four conditions. The `plan.json` test reads the same way.
  - In 1.2, "0 is valid only when α has at most one element", since Sep(0) holds vacuously on α = ∅.

  The sentence in 1.3 stays as it is, because α is nonempty there.
- **N01.** The narration is gone:
  - "which comes later in the order", "This roadmap is the first to need them …" and "they move to this roadmap" in 1.1, 1.13 and the Scope;
  - "which this roadmap adds" in the route, the `*Needs:*` line and the Dependencies of 1.4.

  The ownership sentences in the Summary and in the supplier contracts, which describe the addition to AmenableGroups, are unchanged.
- **N02.** GeometryOfNumbersAndQuadraticArithmetic §4.4.14 is dropped from the `*Needs:*` line of 2.8, from the Layer 2 Dependencies and from the `plan.json` prerequisites of 2.8(a).
  - Route (a) uses §4.4.12 only, at step 3.
  - Route (b) uses ArithmeticTensorPrices §2.5.
  - §4.4.14 stays in the closing comparison, in the Scope and in the supplier contracts, now marked "named in 2.8 in the comparison of the two routes".

## Questions for the author (answered)

- **ActivationOfProjectedProducts Part III and 3.10(a).** The phrase "at every finite inner datum" claimed more than 3.10(a) states. 3.10(a) covers the data fin(v) of charge 1 only. The triage (target.md, G5) records that the consumer uses the library's engine at exactly the nominal data, which are the fin(v).
  - The bullet now reads "at every ring map v from a field into ℂ_p (the data fin(v) of charge 1)".
  - The Layer 3 introduction had the same overclaim, "gives every finite inner datum an engine". It now reads "gives an engine to every representative of each inner datum fin(v) of charge 1".
- **The factor of ν_t in 3.12(8).** The filed text read 2/t in the LaTeX source (its line for Definition 3.57). In the PDF extraction the fraction is flattened ("2t", OAI26RHE line 9173). The mathematics rules out 2t. The same definition sets Λ = 2∫₀^∞ Law(U/s) ds, and with s = n/t the sum (1/t)·Σ_n Law((t/n)U) is a Riemann sum for ∫₀^∞ Law(U/s) ds. So (2/t)·Σ_n Law((t/n)U) → Λ, whereas the factor 2t would diverge. No change.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.8 Check, ℚ(i) | n_K = 2, s = ∅, β(σ) = β(σ̄) = β | budget 4·log 2 = 2.772589; β ≥ 1.386294; R_w = e^1.386294/2 = 2; at β = log 2 the sum is 1.386294 < 2.772589 | old text false, new true | F01 |
| 2.8 Check, codifferent | 𝔡 = (2) for ℤ[i] (x² + 1, f′(i) = 2i), N(𝔡) = 4 = abs(d_K) | 𝔡⁻¹ = (1/2)ℤ[i], square of side 1/2, covering radius (1/2)·(√2/2) = 0.353553 < 2 | holds | none |
| 2.8(b) route at ℚ(i) | c with abs(c_σ) ≤ R_w = e^β/2 | abs(ℓ_σ) = 2e^(−β)·abs(c_σ) ≤ 1 = (r₁ + 2r₂)/n_K = 2/2 | consistent with the bound ‖u(y)‖ ≤ ‖y‖ | none |
| 2.6 Check, proper filters | ⊥; a proper filter with d(x, y) → r and → r′ | ⊥: every Tendsto and every eventually holds, so ⊥ is good; proper: limits in ℝ are unique, so r = r′ | "no filter" false at ⊥, "no proper filter" true | C04 |
| 1.2 Check, validity of 0 | #α = 0, 1, 2 | Sep(0) holds, holds, fails | "at most one element" | C04 |
| 1.4 route attribution | (a); (b) route 1; (b), (c) route 2 | (a): ATP II §4.1 + `LinearMap.exists_extend`; route 1: §9.7 (from §9.2) + extension; route 2: (a) + telescoping, with average ≥ −Σ 2C_k/N | each route uses only what the sentence names | C03 |
| Downstream owners of invariant means | M = ℕ, f = 1_{0} | 1.4(c) mean on all real functions, E(1_{0}) = 0; §9.7 functional on bounded functions, value 0 at 1_{0} | different carriers, one owner each | C03 |
| 2.8 needs | routes (a), (b) | (a) step 3 cites §4.4.12 only; (b) cites ATP §2.5 only | §4.4.14 not a prerequisite | N02 |
| 3.10(a) consumer scope | inner data of charge k = 1/2 and k = 1 at ℂ_3 | 3.10(a) is stated at fin(v), k = 1, only; finite mode allows any k > 0 | "every finite inner datum" overclaimed | question 1 |
| Signed citations | ATPF II head 06f62f9: ids 1.1, 3.1–3.5, 4.1–4.6, 5.1–5.4, 6.1–6.5, 7.4, 9.1; bogus §6.99 | all present as `###` headings; §6.99 refused as UNRESOLVED | signs read | F02 |

There is no `Suggested.lean` at the design stage, so there was nothing to elaborate and no `#check` comparison to make.

## Checks

Dependency check, after the edits:

```
candidate: PressureLawsAndTaggedPacketsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 294 edges, 0 problem(s)
```

Before the edits it read 80 roadmaps and 297 edges. The difference comes from the two citations dropped from `*Needs:*` and Dependencies lines: AmenableGroups §6.3 (C03) and GeometryOfNumbersAndQuadraticArithmetic §4.4.14 (N02). No UPWARD and no CYCLE line.

Section check, after the edits:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against 0511a2316acb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

ArithmeticTensorProductFormulaPartII is now listed. Before the edits it was absent, which was F02.

Citation resolver: the only lead is `AmenableGroups §9.7: AmenableGroups has no 9.7 (checked main)`. That is the planned addition, gap `amenable-commutative-semigroup-means` in `plan.json`. AmenableGroups on main (b218f32) still ends Layer 9 at §9.6, so §9.7 is the next free id. A search of main and the open heads for "commutative semigroup" finds no other owner.

The worker's scans for process residue and private paths, run read-only on the README, report nothing.

## For the maintainer

- The Summary now cites the end-goal roadmaps by their filed names. Those names are the open roadmap pull requests ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. The board also holds designs of these texts under TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses, which are in the merge order. The Summary is prose only, so this creates no supplier edge. If the board settles on the long names, the three names in the Summary follow them.
- No section id changed. Other roadmaps cite no name of this roadmap that changed.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Why it matters (end goal) | Summary, first sentence | the filed roadmap names restored (C01) |
| §1 | 1.1 | same; only the sentence on ArithmeticTensorProductFormulaPartX was reworded (N01, C02); filed citation ArithmeticTensorProductFormulaPartX §5 still moved down as in the design |
| §2 | 1.2 | same; Check reworded (C04) |
| §4 | 1.4 | same; `*Needs:*` line and route wording only (C03, N01) |
| §5 | 1.5 | same; citation of ArithmeticTensorProductFormulaPartII signed, as filed ("ArithmeticTensorProductFormulaPartII §§1, 3–7, 9") |
| §6 | 2.6 | same; Check reworded (C04); citation signed |
| §7 | 2.7 | same; citation signed |
| §8 | 2.8 | same; Check corrected (F01: a Check, not the filed statement); `*Needs:*` drops §4.4.14 (N02), which stays in the comparison as filed |
| §9 | 2.9 | same; citations signed |
| §10 | 3.10 | same; citations signed; the downstream remark narrowed to fin(v) (question 1) |
| §11 | 3.11 | same; citations signed; remark on Parts III/IV in the planned form (C02) |
| §12 | 3.12 | same; citations of §§7.4 and 1.1 signed |

## Beyond the filed text

One prose sentence in 1.4 says which route needs which supplier section. Nothing else was added.

## Doubts about the filed text

None.
