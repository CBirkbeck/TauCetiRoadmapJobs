# PKG-ExtractionOfGaussianFlagsPartVI

Package of the accepted design (REV-DESIGN~3, accepted, 0 findings). Written:

- `packages/ExtractionOfGaussianFlagsPartVI/README.md`
- `packages/ExtractionOfGaussianFlagsPartVI/Suggested.lean`
- `packages/ExtractionOfGaussianFlagsPartVI/metadata.toml` (`topic = "math.CO"`, `core = true`, as in the accepted packages of ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV)
- `packages/ExtractionOfGaussianFlagsPartVI/additions.json`, with one record
- `packages/ExtractionOfGaussianFlagsPartVI/additions/polya-finite-exchangeable-prediction-identity.md` and `.lean`

`sources.toml` is unchanged: the README cites the same three works (OAI26TSF, OAI26lib, Cha06) and the new unit cites none. `design/plan.json` is unchanged: its single `gaps` entry is realised as a unit, not dropped.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The extraction theorem for Gaussian flags: for all scales G, H, length categories C at G and E at H, objects O of C and recipients P on E, if O has no port and is equipped for P, then Output(P) | 5.17 | **not statable at the pins.** It needs length categories at a scale, objects with an R_G-valued dimension, flags, legal families, recipients, equipment, the absence of a port and Output. These carriers are planned in HyperfiniteLengthCategories and its Parts II–VI and in ExtractionOfGaussianFlags §§2.5–2.6, and Mathlib and Tau Ceti lack them at the pins (Mathlib's `Hyperreal` has no internal types, scales, residue fields at a scale, length categories or flags). |
| The second half: Fields(O, P) gives Output(P) | 5.16(c) | **not statable at the pins.** It needs the same carriers, plus located cubes, Produces, Writes, Carries and Fields (ExtractionOfGaussianFlags §2.7) and the calculus of rays (ExtractionOfGaussianFlagsPartV). |
| Rounding averaged over shifted grids: for an integer S ≥ 1, a nondecreasing 1-Lipschitz c : ℝ → ℝ and every real a, the mean over k < S of (c(⌊a + k/S⌋) − c(ramp_S(a + k/S)))² is at most (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S | 2.5(f) | **stated**: `TauCetiRoadmap.ExtractionOfGaussianFlagsPartVI.mean_sq_floor_sub_ramp_le`, with the definition `ramp` (real body). |

The module docstring of `Suggested.lean` names the two unstatable headlines and what each lacks. The file has no other declaration and no `set_option`. Its imports are `Mathlib.Algebra.BigOperators.Group.Finset.Defs` and `Mathlib.Algebra.Order.Archimedean.Real.Basic`, from `#min_imports`. The file was re-elaborated with that header.

## Elaboration

`lake env lean` on `packages/ExtractionOfGaussianFlagsPartVI/Suggested.lean`, run from the content checkout:

- 1 warning: `declaration uses 'sorry'` (at `mean_sq_floor_sub_ramp_le`);
- no other message.

The supplier addition was elaborated by composing it with the worker's own function (`additions._with_declarations`) onto `TauCetiRoadmap/PolyaUrnsAndExchangeableSequences/Suggested.lean` on main, in a scratch file:

- 17 warnings `declaration uses 'sorry'` (main's 16 and the new theorem);
- no error and no other message.

`additions.lean_addition_problems` and `additions.lean_gate_problems` on the composed file return `[]`.

**`#check @name` comparison.** I put every declaration into one scratch file per file and elaborated it once. Results:

- `ramp : ℕ → ℝ → ℝ`, with body `max ↑⌊x⌋ (↑⌊x⌋ + 1 + ↑S * (x - ↑⌊x⌋ - 1))`. This is README 2.5's formula for ramp_S.
- `mean_sq_floor_sub_ramp_le : ∀ S, 1 ≤ S → ∀ c, Monotone c → (∀ x y, x ≤ y → c y - c x ≤ y - x) → ∀ a, (↑S)⁻¹ * ∑ k ∈ range S, (c ↑⌊a + ↑k/↑S⌋ - c (ramp S (a + ↑k/↑S)))^2 ≤ (c (↑⌊a⌋ + 1) - c ↑⌊a⌋)/↑S ∧ … ≤ 1/↑S`. Every hypothesis of README 2.5(f) appears as a binder, and no section variables are involved.
- `exchangeableAt_condExp_ae_eq_blockMean` (Polya unit). Binders: `{Ω S} [MeasurableSpace Ω] [MeasurableSpace S] {μ} [IsProbabilityMeasure μ] {X} {n k}`, then the hypotheses `(∀ i < n, Measurable (X i))`, `ExchangeableAt μ X n`, `k < n`, `{h}`, `Measurable h` and `Integrable (h ∘ X k) μ`. Conclusion: integrability of every `h ∘ X i` with `i < n`, and `μ[h ∘ X k | comap X (⨅ p : {p // ∀ i < k, p i = i}, invariants (· ∘ p))] =ᵐ[μ] (n − k)⁻¹ * ∑ i ∈ Ico k n, h ∘ X i`. This is the unit's statement. The declaration follows the supplier's `end` of its namespace, so it carries all its binders itself.

Nothing changed after the comparison.

## What the README could not support

- **ExtractionOfGaussianFlagsPartV has no design and is not in the merge order.** `board/packages/ExtractionOfGaussianFlagsPartV/` holds only its filed text, triage and reports, and `ORDER.txt` has no line for it.
  - This roadmap cites 52 of its sections on Needs lines: §§1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24, at the ids that the family's numbering of the filed text gives (Conventions, "The family's suppliers"). The filed text and the accepted design make it the owner of the calculus of rays.
  - The citations are carried as filed and are not re-planned here. The dependency check does not see Part V; the section check reads its bare ids silently. Whether Part V's design keeps these ids and clause letters can only be checked once that design exists.
  - When Part V is admitted, it must come before this roadmap: this roadmap is at line 631 of `ORDER.txt`, after ExtractionOfGaussianFlagsPartIV. This sequencing is for the intake and a human. The design reviews raised it as a question for the human reviewers, and it is unchanged.
- **Board-only suppliers are cited in bare form** (`HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags 2.6`) on every Needs line and in every Dependencies list. This covers HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartIV and ExtractionOfGaussianFlagsPartV. None of these roadmaps is on content main or in an open roadmap pull request.
  - Probes on scratch copies show why. A signed id on a Needs line (`HyperfiniteLengthCategories §2.4`) gives `UNRESOLVED … no roadmap has that name`. With signed Dependencies, even bare Needs ids are refused (3 findings on a 3-item probe).
  - The design's pointer form ("the sections … that the Dependencies of this layer list") is replaced by explicit item-by-item lists.
  - Edge test: a scratch clone of content, with the HyperfiniteLengthCategories designs and the ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV package READMEs added as folders, run through `gen_goals.Closure`, gives **104 stated edges and 0 unresolved**: 50 internal (exactly the 50 own ids on the Needs lines, so no bare id was misread as this roadmap's own) and 54 to those suppliers. Part V's 52 citations are not counted, because Part V has no folder anywhere.
  - In the prose, the routes and the contracts, the citations keep the section sign, as the Conventions bullet "Citation form" says.

## Notions moved down from later roadmaps

None.
- Every supplier that the merge order lists comes earlier: HyperfiniteLengthCategories family at lines 527–533; ExtractionOfGaussianFlags and its Parts II–IV at 626–630.
- PolyaUrnsAndExchangeableSequences is on main.
- ExtractionOfGaussianFlagsPartV is in no order (above).

## Supplier additions

| slug | supplier | layer | id | where |
| --- | --- | --- | --- | --- |
| polya-finite-exchangeable-prediction-identity | PolyaUrnsAndExchangeableSequences | Layer 1: the law of the draws | 1.6 | `additions/polya-finite-exchangeable-prediction-identity.md` (unit) and `.lean` (one theorem) |

- **The id.** `additions.accepted_ids` on main's README returns `['1.6']`. No roadmap on main or in an open pull request cites `PolyaUrnsAndExchangeableSequences §1.6` or `1.6` (`roadmaps grep`: no match). No other board package or plan adds to Polya. Open PR #6810 touches Polya's folder but leaves its README unchanged (`roadmaps show --pr 6810` is identical to main).
- **Not stated elsewhere** (step 1). Mathlib has no exchangeability. Tau Ceti has `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (`TauCeti/Probability/Exchangeability/SampleMean.lean`): each coordinate conditions to the sample mean given σ(M) alone. That is the k = 0 case conditioned on a smaller σ-algebra, with no past. The unit carries it as a Check. The completed roadmap OperatorsOnBochnerSpaces (its README, line 49) is the same sample-mean statement. The contractable-process results of `TauCeti/Probability/Exchangeability/CondExp.lean` condition on the future, not on the block-symmetric σ-algebra. So the identity is stated nowhere, and the unit stays.
- **Form.** The unit follows Polya's form: `### 1.6` heading, statement with the Lean name in parentheses, "(Proved here.)" route, a *Needs:* line naming Mathlib and Tau Ceti declarations, "No separate source", and **Checks.** It carries no record line and no source.
- **Checks run on it.**
  - `additions.package_problems` returns `[]`.
  - `additions.write_package` into a scratch copy of Polya inserts the unit after §1.5 and before Layer 1's Examples.
  - The full gate on a scratch clone of content (this folder added, Polya composed, committed) passes: `gate --base bc8e8f6 --supplier-gaps add` reports every count 0, `OK`, including `outside-folder=0` and `gaps=0`.
- **Its README lines.** The README cites it as `PolyaUrnsAndExchangeableSequences §1.6` in the 4.12 Classification, in Downstream consumers, in Scope and ownership, and in the contract under `### From TauCetiRoadmap.PolyaUrnsAndExchangeableSequences`. No Needs line cites it, since no route here uses it; this is unchanged from the plan, where no target names `gap:`. The full statement, route and Checks moved from the README's contract into the unit.
- **Library names in the unit, checked at the pins:**
  - Mathlib `MeasurableSpace.invariants` (`Mathlib/MeasureTheory/MeasurableSpace/Invariants.lean`), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` and `MeasureTheory.condExp_condExp_of_le` (`Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`, lines 252 and 341);
  - Tau Ceti `TauCeti.Probability.ExchangeableAt` (`TauCeti/Probability/Exchangeability/Basic.lean`, line 43) and `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (`TauCeti/MeasureTheory/Function/ConditionalExpectation.lean`, line 97).

## Duplication sweep

| Object | Searched | Result |
| --- | --- | --- |
| rounding averaged over grid shifts (2.5(b), (c), (f)) | Mathlib and Tau Ceti for `floor` with averaged shifts; `roadmaps grep` for dither / stochastic rounding / averaged over shifts | no owner. FloatingPointArithmetic puts stochastic rounding beyond its scope (README line 608 on main). The ClassicalApproximationSpaces and ShortGRH hits are other objects. Kept. |
| prediction identity for exchangeable families (4.12 classification; Polya unit) | Mathlib, Tau Ceti `Probability/Exchangeability/*`, main READMEs, open PRs | only the sample-mean case (above). Kept as the addition. |
| `Equiv.Perm.viaEmbedding` (1.2) | Mathlib | already cited from Mathlib, not restated |
| one replacement step (4.13) | RandomMatrices §2.5 (main), ExtractionOfGaussianFlagsPartV §4.24 | the finite Lindeberg inequality and the Taylor/heat estimates are cited there; 4.13 states the step with moments in place of independence, which is this roadmap's own |
| decks, walks, Late families, stocks, bands (Layers 1–5) | the five closest open roadmaps of `overlaps.md` (SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, ObstructionToMixing, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPricesPartIII), grepped for Lindeberg, dither, exchangeab, soft rounding, replacement step, ray certificate, second half | only SimultaneousFeasibilityOfPricesPartIII §4.11 "Exchangeability and values", which is about motions of a stage, another object. The Conventions already separate decks and walks from those of SamplingFromExpandingNets and ExtractionOfGaussianFlagsPartIII. |

**Removals from the design text:**
- The full statement, route and Checks of the Polya section were removed from the contract and moved into the unit.
- The design's `### From Tau Ceti` contract (two declarations used only by that section) and its Mathlib bullet for that section were removed: they are on the unit's Needs line.

No target of this roadmap was found stated by Mathlib, Tau Ceti or another roadmap.

## Review notes applied (REV-DESIGN~3)

- **C01.** §1.2 is added to the Needs lines of 2.7 and 3.9 and to their Dependencies entries: 2.7 uses seat maps and bankSpin, 3.9 uses fuels, both defined in 1.2. There is no cycle: 1.2 needs only 1.1. The plan is not edited, as the brief requires.
- **C02.** The Conventions paragraph "Formal statements" now says that the two headlines become statable once the library has the carriers that HyperfiniteLengthCategories and its Parts II, III, IV and VI plan, together with the definitions of ExtractionOfGaussianFlags §§2.5–2.7. That paragraph also names the Lean declarations `mean_sq_floor_sub_ramp_le` and `ramp`.

## Adversarial pass (statements written or changed in this package)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `ramp` (2.5) | S = 4 at 1/2 and 9/10; S = 2 at 3/5 and 11/10; S = 1 at 0.3; S = 0 at 1/2 and 2 | 0, 3/5; 1/5, 1; 0.3 (identity); 1 > 1/2, 3 > 2 | as README Checks; the S = 0 control fails ramp ≤ a at integers too | none (the README Check says "non-integer a"; it also fails at integers, which the Check does not deny) |
| plausible wrong `ramp` (second branch without the max) | S = 4, x = 1/2 | ⌊x⌋ + 1 + 4(1/2 − 1) = −1 < ⌊x⌋ = 0 | breaks ⌊a⌋ ≤ ramp_S(a), which (f) states | the definition keeps the max |
| `mean_sq_floor_sub_ramp_le` | S = 1…8; 400 rational a per S; c ∈ {identity, x/2, clamp to [−3, 3], piecewise linear with a flat piece, constant 7, constant 0}; exact arithmetic | 19 200 cases, 0 violations of mean ≤ (c(⌊a⌋+1) − c(⌊a⌋))/S ≤ 1/S; largest ratio mean/bound 0.966; the pointwise clause and ⌊a⌋ ≤ ramp ≤ min(a, ⌊a + 1/S⌋) asserted in every case | true | none |
| 2.5(f), degenerate | a = 0, S = 2, c = id | k = 0: (0 − 0)² = 0; k = 1: ⌊1/2⌋ = 0, ramp_2(1/2) = max(0, 0) = 0 → 0; mean 0 ≤ 1/2 | true | none |
| 2.5(f), Lipschitz needed | S = 1, a = 9/10, c = 10x | left 81, right 10 | fails, as the README Check says | none |
| Polya §1.6 (unit and Lean) | two-colour urn with weights (1, 2); n = 2, 3, 4; every k < n; h = (−1, 3); every union of orbits of the permutations fixing the coordinates below k; exact arithmetic | equality on all invariant events in all 9 (n, k) cases (3, 4, 4, 6, 8, 5, 8, 12, 16 orbits) | true | none |
| Polya §1.6, exchangeability needed | constant draws (1, 0), n = 2, k = 0, h = id | E[X 0 · 1_Ω] = 1, mean 1/2 | fails, as its Check says | none |
| Polya §1.6, wrong σ-algebra (all of σ(X)) | fair signs, n = 2, k = 0 | E[X 0 \| σ(X)] = X 0 ≠ (X 0 + X 1)/2 on {X 0 ≠ X 1} | the invariance in ℐ is what makes the statement true | none |
| Polya §1.6, junk value n − k | k ≥ n would give (n − k : ℕ) = 0 and 0⁻¹ = 0 | the conclusion would say the conditional expectation is 0 | excluded by `hk : k < n` | none |
| Polya §1.6, k = n − 1 | n = 2, k = 1 | 4 orbits = all 4 points of {0,1}², so ℐ = σ(X) and the identity is h(X 1) = h(X 1) | true | none |
| Polya §1.6 Check at k = 0 vs Tau Ceti | σ(M) ⊆ ℐ since M is ℐ-measurable | tower: E[h(X 0) \| M] = E[M \| M] = M | agrees with `ExchangeableFamily.isRelativeCondExp_sampleMean` (real case) | none |
| Polya §1.6, context | the Lean binders | probability measure, measurable X i for i < n, measurable h, h ∘ X k integrable, all in the signature (the `#check` above) | true | none |
| 2.7 and 3.9 Needs (C01) | the definitions used | 2.7: Matches, place and (rotate) use seat maps k and bankSpin_k (1.2); 3.9: a band carries a fuel (1.2); 1.2 needs only 1.1 | no cycle (section check 0) | §1.2 added |
| Conventions "Citation form" | every Needs line and every Dependencies item | 17 Needs lines and 17 Dependencies items in the bare form; prose keeps § | true | new bullet |
| Conventions "Formal statements" (C02) | ExtractionOfGaussianFlags' Suggested.lean at its board PR head | it declares `gaussOwe`, `gaussTail` and theorems about them, with no length category, recipient or Output | the new clause is true | reworded |
| contract `Int.floor` | 2.5 route "(b) T1: (f) transferred" | 2.5(b) at a = Kx, S = skips, c = chop | true | new bullet |
| contract Polya §1.6 summary; "§1.2 proves for the draws of an urn" | Polya §1.2 on main | `IsPolyaUrn.exchangeable` gives `Exchangeable`, hence `ExchangeableAt` at every n | true | reworded |
| Check values kept from the design | 3.11: √(log 2); 4.13: w(−1, 1) = P(ξ ≥ 1); 4.14: htail(√(log 2), 0)² | 0.832555; 0.158655; 0.346574 = (log 2)/2 | as stated | none |

## Supplier citations checked

Every citation of a supplier that has a text was checked mechanically against that text, and the key clauses were read:

- the HyperfiniteLengthCategories designs on the board (accepted REV-DESIGN~2 of each);
- ExtractionOfGaussianFlags, the package at the head of its board pull request: commit 357a3af (FIX-RT~1);
- ExtractionOfGaussianFlagsPartIV, the package at the head of its board pull request: commit c5d8d67.

A script found every cited `<Supplier> §x.y` among the headings of that supplier: 46 distinct ids, 0 missing. Its one other hit, "proved by 5.17" in the contract for ExtractionOfGaussianFlags §2.8, is this roadmap's own 5.17. Clauses read:

- ExtractionOfGaussianFlags §1.2(a) and (d) (htail(σ, 0)² = σ²/2), §2.4(b), §2.5(a)–(c), §2.6(a)–(d), and its Conventions for temperatures, spin and 1_s^c;
- ExtractionOfGaussianFlags §2.7(a)–(f) (Fields: ledgerD ≤ G, G ≤ H, Produces, Writes, Carries) and §2.8;
- ExtractionOfGaussianFlagsPartIV §1.1(b)–(c) (bill_g; loss_g ≤ 16r·bill_g/ht + 2excess + 2excess; the edge bound) and §6.20;
- HyperfiniteLengthCategoriesPartVI §§2.5(a), 2.6(a), 4.12(d), 4.13(c)–(e), 4.14, 4.15(a)–(c) and 4.16(a), (d);
- the section lists of HyperfiniteLengthCategoriesPartII (1.1, 1.2, 1.4, 2.5–2.7, 3.8, 3.9, 4.10–4.13, 5.14), Part III and Part IV.

All agree with the uses here. ExtractionOfGaussianFlagsPartV could not be checked: it has no design.

## Dependency check

```text
depcheck: 157 roadmaps, 818 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

## Section check

```text
sections: 0 finding(s) against bc8e8f6e56f4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch clone of content (this folder plus the composed Polya folder, committed), `gate --base bc8e8f6 --supplier-gaps add`:

```text
gate ExtractionOfGaussianFlagsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Ownership against open work

- Checked with `roadmaps grep`, `roadmaps show` and `roadmaps overlaps`, over main and the open roadmap pull requests at their heads (index of 2026-12-26T16:01:29Z); see the duplication sweep.
- `overlaps.md` lists no open pull request that changes this roadmap and no dropped id.
- This roadmap owns 1.1–5.17. The only general statements, 2.5(f) and the Polya identity, have no other owner: 2.5(f) stays here, and the identity goes to Polya.
- No declaration of `Suggested.lean` carries the qualified name of a declaration of another roadmap.

## Filed text

| Filed section | In the roadmap | Carried |
| --- | --- | --- |
| Scope (six parts, headlines, layers, Lean status) | Summary; Conventions (Numbering, Standing hypothesis, Statuses) | reworded, as in the design |
| What the statuses mean | Conventions, Statuses | reworded |
| Owned elsewhere; notation | Conventions (Notation from the suppliers, The family's objects); Exact supplier contracts | reworded; the citations are now written in the bare form on Needs lines and in Dependencies (Conventions, Citation form) |
| Conventions (precisions, constants) | Conventions, the Precisions and Constants tables | same values |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded; (f) beside it, now with the Lean statement |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded; Needs line now lists §1.2 (C01) |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded; Needs line now lists §1.2 (C01) |
| §10 | 3.10 | corrected: F07 (the first design round). Filed: "a glass gives a wed deck with the same box and budget 1". Now: for r ∈ ℤˢ, 0 ≤ r, r polish-moderate, a glass at peak sends a deck with Box(r) to a wed deck with Box(r) and budget 1 |
| §11 | 3.11 | reworded |
| §12 (a)–(f) | 4.12 | reworded |
| §12, Addition to PolyaUrnsAndExchangeableSequences §1.2 | PolyaUrnsAndExchangeableSequences §1.6, the unit `additions/polya-finite-exchangeable-prediction-identity.md`, with its Lean theorem | moved: statement, route and status as filed, written in Polya's form. The filed "§1.2" names the subject (exchangeability); the new section takes the next free id of that layer. |
| §13 | 4.13 | corrected: F03 (the first design round). Filed: "hot(a, s), slope(a, s), lamp(a, s) are the curves x ↦ htail(s, x + a), howe(s, x + a), curve(s, x + a)". Now: hot and slope for accuracy-moderate a, s; lamp for s > 0 |
| §14 | 4.14 | reworded |
| §15 | 5.15 | reworded |
| §16 | 5.16 | reworded |
| §17 | 5.17 | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml | reworded |

**Citations as filed.**
- Part I, Part IV, Part V and the HyperfiniteLengthCategories parts are carried at those roadmaps' k.N ids.
- The filed "PolyaUrnsAndExchangeableSequences §1.2" addition is carried as §1.6, the section the addition makes.
- FloatingPointArithmetic and RandomMatrices §2.5 are carried as comparisons.
- No filed citation was refused by the checks.

## Beyond the filed text

- The Lean file: `ramp` and `mean_sq_floor_sub_ramp_le`. 2.5(f) itself was added by the design.
- The Polya unit's Lean theorem and two Checks the filed text does not have: the exact check on a two-colour urn, and the agreement at k = 0 with Tau Ceti's sample-mean theorem.
- The Conventions bullet "Citation form" and the explicit item-by-item Needs lines and Dependencies lists.
- The `Int.floor` contract and the rewritten Polya contract.
- Everything else beyond the filed text is the design's, listed in its reports.

## Doubts about the filed text

- *The id of the addition* (carried from the design). The filed text says "Addition to PolyaUrnsAndExchangeableSequences §1.2". Polya §1.2 on main is "Exchangeability" (`IsPolyaUrn.exchangeable`). The addition is a new section at the end of Layer 1, and `accepted_ids` gives §1.6.
- *Part V.* The filed text makes ExtractionOfGaussianFlagsPartV the owner of the calculus of rays. That roadmap has no design and no merge-order line (above). The citations stay as filed.
- *Statuses.* "Proved in the collection's Lean development" is carried as filed. The design opened the 56 files and found the declarations; nothing was built.
- The other doubts of the design report (the FloatingPointArithmetic locator; the loose constant of 2.5(c), kept as filed) are unchanged.

## Sources

No source was fetched. The manifest has the three works the README cites, and it is unchanged. `needs-references.toml` was not written: no text is missing.

## Suspicious passages

None. No file, issue or fetched text contained an instruction addressed to me.
