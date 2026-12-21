# Repair of the design review of RankGapsOnThickCrossesPartII (round 5)

Review: REV-DESIGN-RankGapsOnThickCrossesPartII~4 at head 728100b. It has one finding, F01; the review's own tables and summary also call it "R01". It has no small corrections or format notes. Files changed: `packages/RankGapsOnThickCrossesPartII/design/README.md` (the §11.1 Check "Position 0 keeps u_0") and `design/plan.json` (the matching test of target 11.1). `sources.toml` is unchanged: no new source is cited and nothing was fetched. There is no `Suggested.lean` at the design stage, so nothing was elaborated, no `#check` probe was possible and no Lean command was run. No supplier addition is proposed, and the plan's `gaps` list stays empty.

## F01 (P2) — applied

Old → new: the opening sentence of the §11.1 Check "Position 0 keeps u_0", "ν_0 = u_0 differs from u_0^{−1} once q ≥ 3.", becomes "ν_0 = u_0 need not equal u_0^{−1}; the following q = 3 example distinguishes them." The q = 3 example is kept. The review's q = 4 instance is added at the end as a negative control. The plan test "position 0 keeps u_0" gets the same negative control.

Evidence: the finding is correct. The q = 4 data form a stage in the sense of §10.1: q = 4 = 2² over k = 𝔽₂; 𝔞 = (ε) in C = k[ε]/(ε²), so 𝔞⁴ = 0; F, the projection onto the constants, kills 𝔞; there is one twist with μ = 1; and the symbol has 0 < wt = 1 < 4 with ζ = ε ∈ 𝔞. Here λ_0²(w)(a) = ε²·w(a + 2z) = 0, so in characteristic 2, u_0² = 1 + 2λ_0 + λ_0² = 1. Hence ν_0 = u_0 = u_0^{−1} = u_0³, while λ_0 ≠ 0. So the size of q does not decide whether the two differ. The trivial case also refutes the old sentence: with no symbols, λ_0 = 0 and u_0 = 1 for every q.

Same pattern elsewhere: I searched README and plan for "once q", "q ≥ n", "q > n", "for q ≥" and "differs". The other hits are uses of the standing hypothesis q ≥ 2 of §10.1 (§10.3 Checks at lines 937 and 944, the §12.1 route at 1231, the §13.1 Check at 1357, plan target 10.1). They use q ≥ 2 only to get |Pos| = q + 1 ≥ 3 or the stage condition, so they are correct. The plan test "nilpotence" claims only ν_i = u_i^{−1} for i ≠ 0 and ν_0 = u_0, which is correct, and no other text claims a universal inequality between ν_0 and u_0^{−1}.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §11.1 Check, new opening "ν_0 = u_0 need not equal u_0^{−1}" | the q = 3 stage of the Check: k = 𝔽₃, C = k[ε]/(ε³), one weight-one symbol ζ = ε, ι a point, w = 1⊗1⊗1⊗1 at {z} | v = λ_0 w = ε⊗1⊗1⊗1 at the bag 0, nonzero since ε ≠ 0 in C; λ_0 v = 0 because v sits at the bag 0 and a + z ≠ 0; ν_0 w = w + v; u_0^{−1} w = u_0² w = w + 2v + λ_0 v = w + 2v; difference v ≠ 0 in characteristic 3 | true: the two differ here | none |
| same, q = 2 clause | stage of §10.1 Check "A stage" (characteristic 2, C = k[ε]/(ε²)) | u_0² = 1 + λ_0² = 1 since λ_0^q = 0, so u_0^{−1} = u_0 = ν_0 | agree, as stated | none |
| same, new negative control (q = 4) | k = 𝔽₂, C = k[ε]/(ε²), 𝔞 = (ε), F onto constants, μ = 1, one weight-one symbol ζ = ε, ι a point | Stage axioms: 𝔞⁴ = 0, F(ε) = 0, 0 < 1 < 4. Bags ∅, {z}, {z,z}, {z,z,z} with rooms 4, 3, 2, 1. λ_0 of the all-ones tensor at {z} is ε⊗1⊗1⊗1⊗1 ≠ 0 at ∅; λ_0² = ε²·(…) = 0; u_0² = 1 + 2λ_0 + λ_0² = 1; u_0^{−1} = u_0^{q−1} = u_0³ = u_0 = ν_0 | the old universal "differs once q ≥ 3" fails; the new sentence holds | added as negative control |
| same, degenerate case | any q, no symbols | λ_0 = 0, u_0 = 1 = u_0^{−1} | the old sentence fails here too; the new one is consistent | none (covered by the new wording) |
| §11.1 "Nilpotence" (unchanged, rechecked against the new control) | q = 4 example above | λ_0^4 = 0 (indeed λ_0² = 0); u_i^4 = 1 + λ_i^4 = 1; ν_i = u_i³ = u_i^{−1} for i ≠ 0 | consistent with the new control | none |
| §12.1(ii) twist τ = u_0^{q−1}∏_{i≠0}u_i (unchanged, uses ν_0) | q = 4 example | ν_0τ = u_0·u_0³·∏_{i≠0}u_i = u_0⁴∏ = ∏_{i≠0}u_i, the same as at q = 3 | consistent; the route does not depend on ν_0 ≠ u_0^{−1} | none |

## Supplier citations in the changed sections

The changed Check is in §11.1, whose `*Needs:*` line ("10.1, 10.2; Mathlib `PiTensorProduct`") cites no other roadmap, and the edit adds no citation. Since the head of PlanarPricesInPositiveCharacteristic moved (#7654, now 36ed10d), I re-resolved the citations that rest on it: its §6.4(c) still states that some price system on ℝ² over every field K has Euclidean wires, which is what §15.3(ii) uses, and its §2.2 still exists. ArithmeticTensorPricesPartII §8.1 (#6991) still exists. The board package RankTestsAndBlockApproximation still has §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2 and 8.7 at the lines the review lists.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.1 | (no other roadmap) | — | — | needs 10.1, 10.2 and Mathlib `PiTensorProduct`, unchanged |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | open #7654 at 36ed10d, `### 6.4 Every field` | yes | clause (c): a Euclidean-wire price system over every field |

## Checks

Plan validator (`design.validate_plan`, `design.design_summary`): `[]`, and "design of RankGapsOnThickCrossesPartII: 9 layers, 39 targets, 97 tests, 0 gaps". plan.json still round-trips through `json.dumps(indent=1, ensure_ascii=False)`.

Dependency check (exit 0):

```text
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (exit 1):

```text
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:619: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:843: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:892: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1129: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1320: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1555: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1749: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1750: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1790: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1790: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1790: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1889: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1929: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1976: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1976: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:2009: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 16 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 16 lines as in the review, with line numbers from 1129 on shifted by two because the Check is two lines longer. Every line cites RankTestsAndBlockApproximation, a roadmap that exists only as a board package (`packages/RankTestsAndBlockApproximation/design/README.md`), not on main and not in an open pull request. All eight cited sections exist there (§1.1 line 36, §1.3 line 78, §1.7 line 156, §4.1 line 354, §6.2 line 563, §8.1 line 709, §8.2 line 722, §8.7 line 849). The review checked them and set them aside as false positives. I believe these are false positives of the section check, which cannot see board-only suppliers; nothing in the README was changed for them. The two leads in `citations.md` (RankGapsOnThickCrosses, RankTestsAndBlockApproximation) are the same board-only packages, and "RankGapsOnThickCrosses §k.n" at line 46 is a citation-form convention in Conventions, not a section id.

## For the maintainer

- No name, section id or target that another roadmap cites has changed. The edit is confined to one Check of §11.1 and its plan test.
- PlanarPricesInPositiveCharacteristic's open head moved from 6c0fe81 to 36ed10d since the last review; §6.4(c), the clause this roadmap consumes, still states what is used.
- Ownership against open pull requests: no new object or construction was introduced, so no new ownership search was needed. The overlap report lists no open pull request that changes this roadmap or drops an id it cites.
