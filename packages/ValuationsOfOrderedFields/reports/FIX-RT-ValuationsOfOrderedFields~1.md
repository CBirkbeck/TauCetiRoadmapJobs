# FIX-RT-ValuationsOfOrderedFields~1

This round answers two red-team passes of head f59c3b6. Pass a is `RT-ValuationsOfOrderedFields~1a` and pass b is `RT-ValuationsOfOrderedFields~1b`; both gave the verdict "accepted".

Neither pass raises a finding (no R or F ids). Pass a has two small corrections (C01, C02) and one format note (N01). Pass b has two small corrections (C01, C02) and two format notes (N01, N02).

Two items overlap, and the next section settles them once: a/C01 and b/N01 both ask for the added supplier sections on the *Needs:* lines. All the others are applied as asked and listed after it. None is disputed.

## RT-ValuationsOfOrderedFields~1a/C01, RT-ValuationsOfOrderedFields~1b/N01 (small correction, format note) — applied differently

The *Needs:* lines of 2.2 and 3.3 changed as follows:

- Old: "LocalFieldsRamificationPartII Layer 5" and "QuadraticFormInvariantsPartII Layer 6".
- New: "LocalFieldsRamificationPartII Layer 5 (its section on overrings and convex subgroups)" and "QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings)".

Each line now names one section, by the title the unit carries in `additions.json`. That is the form b/N01 proposes. The exact ids §5.7 and §6.6 stay where they already were: the proof routes, the Dependencies paragraphs and the supplier contracts.

The ids are not written on the *Needs:* lines, which is what a/C01 asks, because the worker's section check refuses that form while the units are not yet in their suppliers on main. I tested this on a scratch copy of the README with "LocalFieldsRamificationPartII §§5.1 and 5.7" and "QuadraticFormInvariantsPartII §§6.1 and 6.6" on the two lines:

    UNRESOLVED: TauCetiRoadmap/ValuationsOfOrderedFields/README.md:346: LocalFieldsRamificationPartII §5.7: not in the README
    UNRESOLVED: TauCetiRoadmap/ValuationsOfOrderedFields/README.md:604: QuadraticFormInvariantsPartII §6.6: not in the README
    sections: 2 finding(s) against a20f90748540 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The title form gives `0 finding(s)` on the same scratch run. Once the worker has applied the two units to their suppliers, the ids can replace the parentheticals; the review itself says the same ("Once the two units stand in their suppliers").

## Other small corrections and format notes applied

- **a/C02.** The README (4.1(a)) and the scratch check below confirm that the growth preorder is total, with n = 1. So `hgh : GrowthLE g h` follows from `hhg : ¬ GrowthLE h g`, and I removed it from `exists_growthLT_between`. I repaired the same pattern in the conclusion: it becomes `∃ t, ¬ GrowthLE t g ∧ ¬ GrowthLE h t`, and the two `GrowthLE` conjuncts that followed in the same way are gone. The docstring and README 4.2(c) now say that [g] < [h] is written as the failure of h ⪯ g, which is equivalent because ⪯ is total (4.1(a)). A scratch Lean file proves that the old and new statements are equivalent.
- **b/C01.**
  - The README sentence after 2.2(d) now reads: "The order isomorphism of (b), with the formula of O_Δ in (a), is `exists_orderIso_convexSubgroup_convexSubring` … The units and the maximal ideal of O_Δ, its two ends and the formula A ↦ v(A^×) of the inverse are not part of that statement." It used to say "Statements (a) and (b) together are".
  - The same pattern was in two docstrings of `Suggested.lean`: the declaration's and the list in the module docstring. Both now cite "README 2.2(b), with the formula of `O_Δ` of 2.2(a)" in place of "README 2.2(a)–(b)".
- **b/C02.** I first checked the review's premise. HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII are board targets only: their package folders hold only the filed text, the triage and a report, `roadmaps list` shows no pull request for them, and `gh pr list` on the board shows no open pull request either. ResolutionInPositiveCharacteristicPartIII has only a design under review on the board (pull request #41702).
  - Applied as asked: 2.3 says "The planned roadmap ResolutionInPositiveCharacteristicPartIII", and the two Downstream entries say "a planned roadmap". The same pattern was in the Summary, which now says "the planned roadmaps on hyperfinite length categories and on global and local registers". "Planned roadmap" is the form used on main (AxKochenErshov, PadicallyClosedFields, QuasiregularMaps).
  - Read at its design head, ResolutionInPositiveCharacteristicPartIII §1.4 "Scales" works in Mathlib's `Hyperreal`. It defines O(R) and o(R) as 2.3(b) does, both are {0} at R = 0, and it adds linear splittings. So the comparison in 2.3 holds.
  - That design does not cite this roadmap, and neither does its filed text: it takes the balls from Mathlib (`ArchimedeanClass.closedBall`, `ArchimedeanClass.ball`). Its Downstream entry therefore no longer says that it uses 2.3(b). It now says that its scales are the balls of 2.3(b), as the comparison in 2.3 says.
  - The list now opens "These roadmaps of the same programme build on this one or are compared with it". Every entry stays.
- **b/N02.** 3.1's *Needs:* line now starts with "1.1": its last sentence applies 3.1 to O_fin, whose value group is Γ by 1.1(c). The filed §6 also lists §1 as a need. The Layer 3 Dependencies paragraph now says "3.1 needs 1.1, …".
- **a/N01.** In Scope and ownership, each section of another roadmap is now written as "<Roadmap> §x". This covers RealRootCountingAndIsolation §1.1, SaturationAndQuantifierElimination §§0.1 and 0.4, LocalFieldsRamificationPartII §§5.1 and 5.7, QuadraticFormInvariantsPartII §§6.1 and 6.6, MetricUltraproductsOfNormedRings (its Conventions, §§5.1, 3.6 and 5.3), AxKochenErshov Layer 4 and Completed/RealAlgebraicGeometry Layer 1. The old forms were a sign in parentheses after the name, or "the same roadmap (§5.7)".
  - The same pattern was in the paragraph on NonstandardExtensionsAndTransfer, where "(§0.13)" now reads "NonstandardExtensionsAndTransfer §0.13".
  - No other "(§x)" follows another roadmap's name anywhere in the README.

## Checks

**Elaboration.** I ran `lake env lean packages/ValuationsOfOrderedFields/Suggested.lean` from the content checkout, on the final file. It exits 0 with seven warnings `declaration uses 'sorry'`, at lines 61, 77, 86, 100, 117, 132 and 145, and nothing else.

**Elaborated types.** A scratch file holds a copy of `Suggested.lean` plus `#check @name` for all nine declarations; I elaborated it once. It also contains a proved lemma, `¬ GrowthLE h g → GrowthLE g h`, and a proved equivalence between the old and the new statement of `exists_growthLT_between`; both elaborate.

The elaborated types agree with the README, and every binder is in the declaration's own signature. Only one type changed:

    exists_growthLT_between : ∀ {K : Type u_1} [inst : Field K] [inst_1 : LinearOrder K] [IsStrictOrderedRing K],
      HasPropertyS K → ∀ {g h : K}, ¬GrowthLE h g → ∃ t, ¬GrowthLE t g ∧ ¬GrowthLE h t

The other eight are unchanged from the recorded signatures (`IsStrictOrderedRing` and `IsRealClosed` are present where the README asks for them).

**Dependency check:**

    depcheck: 119 roadmaps, 537 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The reviews counted 536 edges against main ffc5f9e; the check now reads main a20f907. Listed with the tool's own `depgraph.supplier_edges`, this README's edges are the same five suppliers before and after this round: LocalFieldsRamificationPartII, MetricUltraproductsOfNormedRings, QuadraticFormInvariantsPartII, RealRootCountingAndIsolation and SaturationAndQuantifierElimination.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against a20f90748540 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Library and name checks.** `roadmaps grep --fixed exists_growthLT_between` gives "No match on main or in any open roadmap pull request". No other roadmap cites the declaration whose signature changed.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | main, `### 5.1 Composed valuations and coarsening chains` | yes: composites, residue field of a composite, exact sequence with convex kernel | unchanged |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (its section on overrings and convex subgroups) | main `## Layer 5: composition and finite height`, last unit `**5.6**`; the section is the unit 5.7 of `additions/lfr2-overrings-convex-subgroups.md` | yes, in the unit: overrings ↔ convex subgroups, inverse, maximal ideal | title matches `additions.json` |
| 3.1 | none (now 1.1, own) | — | — | — |
| 3.3 | RealRootCountingAndIsolation §1.1 | main, `### 1.1 The intermediate value property` | yes | unchanged |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | main, `### 6.1 Coefficient fields` | yes: section of the residue map, coefficient field, algebraically closed | unchanged |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings) | main `## Layer 6`, last unit `### 6.5`; the section is the unit 6.6 of `additions/qfi2-maximal-subfields-coefficient-fields.md` | yes, in the unit: coefficient field ⇔ maximal subfield | title matches `additions.json` |
| Scope | SaturationAndQuantifierElimination §0.4 | main, `### 0.4 Ultraproducts` | compared only | form changed |
| Scope | MetricUltraproductsOfNormedRings Conventions, §§3.6, 5.1, 5.3 | open head bab5dad: "Countably incomplete filters" (Conventions), `### 3.6`, `### 5.1 A diagonal choice`, `### 5.3 Countable saturation for norm conditions` | yes (Conventions, §5.1); compared (§§3.6, 5.3) | form changed |
| Scope | NonstandardExtensionsAndTransfer §0.13 | open head of #8484, `### 0.13 Convex subrings and their ordered residue fields` | the ownership sentence, as before | form changed |
| Scope | Completed/RealAlgebraicGeometry Layer 1 | main, `## Layer 1: univariate real algebra` with `### Polynomial signs over real closed fields` | compared only | form changed |
| Scope | AxKochenErshov Layer 4 | main, `## Layer 4: liftings, cross-sections and angular components` | compared only | form changed |

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| totality of ⪯ (used to drop `hgh`) | g = 3/2, h = 1/2; g = 2, h = t in ℝ(t); n = 0 junk | s = 2 and 2: 2 ≤ 2¹ both ways. s_2 = 2 ≤ t¹, while t ≤ 2ⁿ for no n. n = 0 gives max(2, ·) ≤ 1, which is never true, so only n ≥ 1 counts and n = 1 is enough | true; proved in the scratch Lean file | `hgh` dropped |
| `exists_growthLT_between`, new form | ultrapower of ℝ along a nonprincipal U, g = (n), h = (2ⁿ), t = (n^⌈log₂ n⌉); ℝ(t) with g = 2, h = t; g = h | (i) 2ⁿ ≤ nᵏ fails for large n, so the hypothesis holds; t passes both sides because k·log₂ n < ⌈log₂ n⌉·log₂ n and k·⌈log₂ n⌉·log₂ n < n eventually. (ii) The hypothesis holds but ℝ(t) fails (S), so nothing is asserted. (iii) g ⪯ g with n = 1, so the hypothesis fails, as in the old form | true; equivalent to the old form (scratch proof) | Lean and README sentence |
| 2.2 sentence on the Lean statement | Δ trivial; Δ = Γ; ℝ(t) | x ∈ e(trivial) iff v(x) ≤ 1 multiplicatively, i.e. mk x ≥ 0, so e(trivial) = O_fin; e(Γ) = K (take δ = v(x) for x ≠ 0, and v(0) = 0); two subgroups and two rings in ℝ(t). The membership clause fixes e, but not the inverse formula or the units | the new wording is exact | reworded |
| 3.1, "in particular Γ is divisible" with need 1.1 | real closure of ℚ(t); ℚ(t) | Γ = ℚ·v(t) = value group of O_fin by 1.1(c), divisible; ℚ(t) is not real closed and Γ = ℤ·v(t) | true | 1.1 added to *Needs:* |
| 2.3 comparison, "planned" | ResolutionInPositiveCharacteristicPartIII design §1.4 | there O(R) = {x : abs x ≤ m·abs R}, o(R) = {x : m·abs x < abs R} ∪ {0} in `Hyperreal`, both {0} at R = 0; the same as 2.3(b) | true | wording |
| Downstream entry of ResolutionInPositiveCharacteristicPartIII | its design and filed text | neither cites this roadmap; its §1.4 takes the balls from Mathlib | the old "uses 2.3(b)" was unsupported; the new comparison sentence is true | reworded |

## Beyond the filed text

Nothing new is stated. The only additions are wording: "planned" for three roadmaps that are not yet in the roadmap repository, and the remark that ⪯ is total, so [g] < [h] is the failure of h ⪯ g.

## Notes for the maintainer

- The signature of `exists_growthLT_between` changed: one hypothesis less and an equivalent, shorter conclusion. No roadmap cites it.
- The two parentheticals on the *Needs:* lines of 2.2 and 3.3 are there only while LocalFieldsRamificationPartII §5.7 and QuadraticFormInvariantsPartII §6.6 are not on main. When the units are applied, the lines can read "LocalFieldsRamificationPartII §§5.1 and 5.7" and "QuadraticFormInvariantsPartII §§6.1 and 6.6".
- "Planned" (Summary, 2.3, Downstream consumers) should be dropped when HyperfiniteLengthCategoriesPartII, GlobalAndLocalRegistersPartII and ResolutionInPositiveCharacteristicPartIII reach the roadmap repository.
- No addition unit, `additions.json`, `plan.json`, `sources.toml` or `metadata.toml` changed. No source was fetched, and no new construction needed an ownership search against the open pull requests.
- No suspicious instruction was found in the reviews.

## Filed text

| filed section | where | status |
|---|---|---|
| §4 (convex rings are the coarsenings) | 2.2 | same: statement unchanged; only the sentence naming the Lean statement and the *Needs:* line changed |
| §5 (ring at a scale, balls; comparison with ResolutionInPositiveCharacteristicPartIII §2) | 2.3 | same: the comparison now calls that roadmap planned |
| §6(b) (divisible value groups) | 3.1 | same: its *Needs:* line now has 1.1, as the filed Needs has §1 |
| §8 (fields of representatives) | 3.3 | same: the *Needs:* line names the added QuadraticFormInvariantsPartII section by title |
| §10(c) (density) | 4.2(c) | same: README statement unchanged; the Lean form is equivalent (hypothesis implied by totality dropped) |
| Why it matters (end goal) | Summary | reworded: "planned" before the two intermediate roadmaps |
