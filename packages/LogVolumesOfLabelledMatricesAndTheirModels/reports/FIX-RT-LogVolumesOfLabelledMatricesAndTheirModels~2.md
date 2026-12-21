# FIX-RT-LogVolumesOfLabelledMatricesAndTheirModels~2

Two red-team reviews were settled. Both accept the roadmap, and neither raises a finding:

- `RT-LogVolumesOfLabelledMatricesAndTheirModels~2a`: small corrections C01–C03 and format notes N01–N03.
- `RT-LogVolumesOfLabelledMatricesAndTheirModels~2b`: small corrections C01–C02 and format notes N01–N02.

Overlapping items are settled once:

- ~2a/C01 and ~2b/C01 are the same point about 7.2.
- ~2a/C02, ~2a/N02 and ~2b/N02 concern wording taken from the source.
- ~2a/C03 and ~2b/N01 concern uses in Checks that the Dependencies do not name.

Every item was checked against the README, the suppliers, the pins and the source. All are true except one detail of ~2a/N01: Cauchy–Binet is missing from the pinned Mathlib but present in the pinned Tau Ceti, so that note is applied differently. ~2a/N03 asks for a change in another roadmap.

Only `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md` changed. These files are unchanged:

- `Suggested.lean`: no statement it carries moved.
- `metadata.toml` and `sources.toml`.
- `design/plan.json`: gaps stay `[]`.
- `additions.json`: stays `{"additions": []}`.

No supplier addition is needed. The one new library name, `Matrix.det_submatrix_mul_eq_sum`, is a Tau Ceti declaration at the pin. The "For the human reviewers" sections of both reviews (scope, licence) list no finding, and nothing was changed because of them.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~2a/C01, RT-LogVolumesOfLabelledMatricesAndTheirModels~2b/C01 (small correction) — applied

Old → new: 7.2 stated only the display Σ w_𝔭·ord_𝔭(a) ≤ log house(a). Its target is now (a): for convex log volumes J, Δ_𝔭 with (O), R ≥ 0 and the row (a 1) labelled (zero, 0), (zero, −R), J = 0 and Δ_𝔭 ≤ −ord_𝔭(a) when ord_𝔭(a) ≤ R. (b) derives the display from (a) and (B), as consistency with 5.4(b).

Evidence. The point is true. 5.4(b) gives Σ_(𝔭∈P) w_𝔭·ord_𝔭(a) ≤ log abs(N(a))/d ≤ log house(a) for every nonzero a ∈ 𝓞_K, with no family. So the old 7.2 followed from 5.4(b) in one step, and the route through (O) and (B) went untested. The route's middle step uses nothing that 5.4 gives.

Statement (a) is stated in the generality its route needs, and every family is an instance. The route uses:

- (V1) and (C1) for J over the field K;
- (O), 6.3(b) and DimensionModulesAndDefinableSubspacesPartII §13.1(e) for Δ_𝔭.

Neither (B) nor (H), (U), (N) enters. The values are recomputed in the adversarial pass below.

Pattern repaired elsewhere:

- The route is split into (a) and (b).
- The Checks:
  - *Consistency* now refers to (b).
  - The a = 12 Check now computes the losses.
  - A new Check *R must reach the orders, and be at least 0* gives the two negative controls.
- Layer 7 Examples: the row (a 1) is now "of 7.2(a)".
- Layer 7 Dependencies: "The Checks of 7.2 also use 5.4."
- The Formal statements bullet now reads "The last inequality of 7.2(b) is the product inequality 5.4(b)…".
- The source line credits (a), for convex log volumes with (O) alone, to this roadmap.
- The ownership list in Scope adds "the lower bound of the loss at a scalar by its order".

`Suggested.lean` is unchanged. Families are not headlines, as the Formal statements bullet already explains, and 7.2(a) is a lemma, not a headline. 7.2 keeps its id and title. No other roadmap cites 7.2: LogVolumesOfLabelledMatricesAndTheirModelsPartII, at its open head, cites only 7.1 of Layer 7.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~2a/C02, RT-LogVolumesOfLabelledMatricesAndTheirModels~2a/N02, RT-LogVolumesOfLabelledMatricesAndTheirModels~2b/N02 (small correction) — applied

Old → new:

- 1.1(c): "For finite α this says that all fibres have the same number of elements" → "When α is finite, f is balanced exactly when its fibres are equinumerous".
- Summary: "plays" → "stands for".
- 8.1 heading: "The lattices of …" → "The subspaces U(p) of …".

Evidence. All three are true:

- LSABC26 line 16 of the Lib/Probability/Balanced.lean extraction: "For finite sets this says that all fibres have the same size."
- LSABC26 lines 20–21 of the New/Model/Gaussian/LogVolume/Basic.lean extraction: "which plays a centred Gaussian variable".
- LSABC26 line 10 of the New/Model/Gaussian/LogVolume/Realization.lean extraction: the file title, word for word.

Pattern. I compared the whole README with the 128 cached files of LSABC26, by runs of 6, 7 and 8 shared words. Apart from file paths, declaration names and formulas, three more full sentences or phrases were the source's own:

- 2.3(d) was the docstring at line 295 of the Independent.lean extraction, word for word. It now reads "A uniform pair (E, E′) that is independent of Y makes E independent of the pair (Y, E′)".
- The first sentence of 6.2 was the docstring at line 44 of the Lib/Convex/Bounded.lean extraction. It now reads "By Tau Ceti `ConvexOn.eq_of_bddAbove`, a convex function with an upper bound on a whole real vector space takes a single value".
- The Words bullet of the Conventions repeated the title of Realization.lean. It now reads "The *lattices* U(p) of 8.1 are subspaces of a completed calculus".

The remaining shared runs are standard phrases ("a number field K of degree d") or formulas. The 8.1 heading keeps its id and subject. No roadmap on main or at an open head links to its anchor or names its title (`roadmaps grep`: no match), and this roadmap is not on main, so no old-anchor line is needed.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~2a/C03, RT-LogVolumesOfLabelledMatricesAndTheirModels~2b/N01 (small correction) — applied

Old → new: the Dependencies of Layers 2, 3, 4 and 7 each gain one closing clause naming what Checks or Examples also use:

- 2.6: EntropyProfilesAndGaussianModels 3.1;
- 3.4: 3.5;
- Layer 3 Examples: 2.1;
- 4.2: 1.2 and 2.1;
- 7.2: 5.4.

"How to read the build" says the same of Layers 3–4.

Evidence. Each use is real:

- The Check *Labels without a common frame* of 4.2 cites 2.1(c) and 1.2(c).
- The Layer 3 Examples cite 2.1(c).
- The first Check of 3.4 cites 3.5(d).
- The Checks of 7.2 use 5.4(b).
- The last Check of 2.6 cites EntropyProfilesAndGaussianModels §3.1. That section, "The entropy of a partition on a finite set of coordinates", exists at that roadmap's open head.

None of these makes a cycle: 3.5 needs 1.3, 3.1 and 3.3, and 1.2 and 2.1 need nothing of Layers 3–7. The section check reports 0.

Pattern. A script compared every section id named in a Checks or Examples block with the section's needs line and its layer's Dependencies. After the edits, its only hits are false positives:

- the numbers 0.7 and 1.2 in a numerical Check of 4.3;
- the Check *The sign of ord* of 5.3, which mentions the sum of 5.4 as a consequence and uses nothing from it.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~2b/C02 (small correction) — applied

Old → new: in 5.4, "ArithmeticTensorPrices (§2.1 there) weighs … It states the product formula … Its places are" → "ArithmeticTensorPrices (Conventions there) weighs … Its §2.1 states the product formula … Its places (Conventions there) are". The contract bullet now reads "in the normalisation that its Conventions fix: log₂, the weights n_v …".

Evidence. This is true on main. In the ArithmeticTensorPrices README, the Conventions bullet "Number fields" defines n_v = [K_v : ℚ_p]/[K : ℚ] and |·|_v, and gives the one adapter n_v·log₂|x|_v = log₂ `TauCeti.GlobalNumberFields.normAbs` v x. Its §2.1 states the product formula and the inequality in these terms. The needs line of 5.4 stays `ArithmeticTensorPrices §2.1`, as the reviewer says: what 5.4(b) uses is the formula and the inequality of §2.1.

Pattern. The scope bullet "Stated elsewhere and used here" now reads "(§2.1), with log₂ and the weights of the places of its Conventions". The docstring of `sum_primeWeight_mul_primeOrder_le` ("stated there with `log₂` and the weights of the places") does not say where the weights are defined, so it is true as it stands and is unchanged.

## RT-LogVolumesOfLabelledMatricesAndTheirModels~2a/N01 (format note) — applied differently

Old → new: in the Check *A convex log volume over ℤ* of 6.1, "(Cauchy–Binet)" → "(the Cauchy–Binet formula, Tau Ceti `Matrix.det_submatrix_mul_eq_sum`)". The Tau Ceti contracts gain a bullet for that declaration, used in a Check of 6.1, and the scope bullet on Tau Ceti adds "the Cauchy–Binet formula (in a Check of 6.1)".

Evidence. The note is right that the pinned Mathlib lacks the formula: a search of the pinned Mathlib for "Cauchy–Binet" or "Binet–Cauchy" finds only the remark in `LinearAlgebra/CrossProduct.lean`.

The pinned Tau Ceti has it:

- `Matrix.det_submatrix_mul_eq_sum` in `TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`. The minor of A·B on rows `row` and columns `col` is the sum, over the r-element sets T of the middle index type (finite, linearly ordered), of the minor of A on (`row`, T) times the minor of B on (T, `col`).
- Its compound form, `Matrix.compound_mul` in `TauCeti/LinearAlgebra/Matrix/Compound.lean`.

Naming the library declaration says more than the note's suggested remark. The formula of the Check was recomputed on a 2 × 3 by 3 × 2 example (adversarial pass below).

## RT-LogVolumesOfLabelledMatricesAndTheirModels~2a/N03 (format note) — not actionable in this package: the citation to correct is in LogVolumesOfLabelledMatricesAndTheirModelsPartII

Here 6.2(a) is the line lemma and 6.2(b) is raising, and neither letter moved this round. LogVolumesOfLabelledMatricesAndTheirModelsPartII, at its open head, still cites `LogVolumesOfLabelledMatricesAndTheirModels §6.2(b)` for the line lemma, in the route of its §9.2 (its README line 80) and in its contracts. That text is another roadmap's, which this job may not edit. The note asks nothing of this package, and it is repeated below for the maintainer.

## Adversarial pass on new and changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.2(a), J(v, p) = 0 | K = ℚ, J₀: a = 12, R = 2; a = 1, R = 0; a = 12, R = −1 (outside the hypothesis) | bases {col 1}, {col 2} of (12 1): max(0, −2) = 0; max(0, 0) = 0; max(0, 1) = 1 ≠ 0 | true for R ≥ 0; R ≥ 0 is needed | new target, negative control as a Check |
| 7.2(a), bound on Δ_𝔭 | Δ_2, Δ_3 at (12 1), R = 2; Δ_2 at (8 1), R = 1; image of a zero in A_𝔭 | max(0 − 2, −2 − 0) = −2 ≤ −2; max(0 − 1, −2) = −1 ≤ −1; max(0 − 3, −1 − 0) = −1, not ≤ −3; 0 has order ≥ R (6.3(b)), so Δ_𝔭 = −R ≤ −ord_𝔭(a) | true; ord_𝔭(a) ≤ R is needed | new target, negative control as a Check |
| 7.2(a), route steps | (V1) with θ = (a⁻¹, 0)ᵀ, vθ = (1); (V1) from (1) with θ = (a 1); §13.1(e) | θ entry a⁻¹ joins (zero, 0) ≤ (zero, 0); θ entries a, 1 join (zero, 0) ≤ (zero, 0) and (zero, −R) ≤ (zero, 0); (zero, −R) ≤ (zero, −e) iff e ≤ R; v = (a 1) surjective over A_𝔭 by its entry 1 | each step holds at the stated hypotheses | none |
| 7.2(a), generality | inputs of the route | (V1), (C1), (O), 6.3(b), §13.1(e) only; (B), (H), (U), (N) unused | stated for convex log volumes with (O); families are instances | new |
| 7.2(b) | a = 12, P = {(2), (3)}; P = ∅; a = 1 | 2·log 2 + log 3 = log 12 ≤ log 13 and ≤ log 12; 0 ≤ log(h + 1) and 0 ≤ log h, as h = house(a) ≥ 1; 0 ≤ log 2 and 0 ≤ 0 | true | restated as consequence |
| 7.2(b), powers | aⁿ with h = house(a) ≥ 1 | log(hⁿ + 1)/n ≤ log(2hⁿ)/n = log h + (log 2)/n, tending to log h | true | none |
| 1.1(c), reworded | {0, 1, 2, 3} → {0, 1} with fibres 3, 1; ℤ/6 → ℤ/3; α = ∅, β = {0}; α finite nonempty, β infinite | unequal fibres, not balanced; 2, 2, 2, balanced; one empty fibre, balanced with γ = ∅; empty and nonempty fibres, not equinumerous, and not onto, so not balanced (1.1(b)) | the equivalence holds both ways | reworded |
| 2.3(d), reworded | binary alphabet, E = ω(0), E′ = ω(1), Y = ω(2) | (E, E′) uniform and independent of ω(2) (2.2(b)); E and (ω(2), ω(1)) read disjoint coordinates, so independent | true | reworded |
| 6.2, first sentence | F = b² and F = max(b, 0) on ℝ; F constant | unbounded above; unbounded above; constant | agrees with `ConvexOn.eq_of_bddAbove` at the pin (whole space, bounded above, equal values at any two points) | reworded |
| 6.1 Check, Cauchy–Binet | v = [[1, 0, 1], [0, 1, 1]], θ = [[1, 0], [0, 1], [1, 1]] over ℤ | vθ = [[2, 1], [1, 2]], det 3; S = {1, 2}: 1·1; S = {1, 3}: 1·1; S = {2, 3}: (−1)·(−1); sum 3 | true | Tau Ceti name added |
| 5.4, attribution | ArithmeticTensorPrices on main: Conventions "Number fields", §2.1 and its Checks | n_v, the absolute values and the adapter are in the Conventions; the formula and the inequality are in §2.1; ℚ(i), 1 + i: −1/2 + 1/2 = 0 in its §2.1 Checks | true | reworded |
| Dependencies clauses | Check of 4.2; Layer 3 Examples; Check of 3.4; Checks of 7.2; Check of 2.6 | 1.2(c) and 2.1(c); 2.1(c); 3.5(d); 5.4(b); EntropyProfilesAndGaussianModels §3.1 | each use is present; no cycle (section check 0) | clauses added |
| 8.1 heading, Words bullet | 8.1(a)–(c) | U(p) is a subspace of arity one of Ĉ_f, called a lattice as a name only | true | reworded |

## Checks run

**Elaboration.** `lake env lean packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean`, run from the content checkout, exits 0. It prints nine `declaration uses 'sorry'` warnings, at lines 327, 337, 355, 363, 373, 425, 497, 536 and 551, and nothing else. The file is byte-identical to the file reviewed.

**Signatures.** I copied `Suggested.lean` to a scratch file, appended `#check @…` for all 48 declarations, and elaborated it once: exit 0, 48 types printed, no error. The file did not change, so every type is the one the reviews compared with the README. No binder is lost: `A`, `O` and `τ` appear in every type that uses them. Nothing changed.

**Dependency check.** Output:

```text
depcheck: 62 roadmaps, 224 edges, 0 problem(s)
```

The README before this round gives the same line. There is no UPWARD and no CYCLE line, and no supplier was added.

**Needs of the sections.** Output:

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Further local checks.**

- Full gate on a scratch copy of `README.md`, `Suggested.lean` and `metadata.toml`: every check is 0 except `git=1`. That failure comes from the scratch copy, which is not a git repository. The gate's own section check is skipped there.
- The worker's citation-sign check (`depgraph.sign_problems`), run on the whole README and on the changed lines: 0 problems.
- `needs-references.toml`: not written. No new source is cited, and every locator added is to a file of LSABC26 that the README already cites.
- Ownership against open pull requests. I searched main and the open heads for convex log volumes (`roadmaps grep`). Only DimensionModulesAndDefinableSubspacesPartII, LatticeSystemsAtAPlaceAndIntegralStructures and LogVolumesOfLabelledMatricesAndTheirModelsPartII name them, and all three defer them to this roadmap. 7.2(a) concerns this roadmap's own law (O), so this roadmap owns it.

## For the maintainer

- **Consumer citation to correct (~2a/N03).** LogVolumesOfLabelledMatricesAndTheirModelsPartII cites `§6.2(b)` of this roadmap for the line lemma, which is 6.2(a) here. The letters of 6.2 here are unchanged.
- **Changes that consumers may cite.**
  - 7.2 now has clauses (a), the loss at a scalar, and (b), the old inequality. No roadmap cites 7.2.
  - The heading of 8.1 now reads "The subspaces U(p) of a convex log volume", with the same id and subject. No roadmap links its anchor.
  - No Lean name changed, and `Suggested.lean` is unchanged.
- **New library name.** The contracts now list Tau Ceti `Matrix.det_submatrix_mul_eq_sum`, in `TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean` at the pin, for a Check of 6.1. The roadmap gains no supplier, and the merge order is not affected.
