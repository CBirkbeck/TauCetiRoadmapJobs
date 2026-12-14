# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4afc439` (0 lines), so this round checks the pull request's title and description against this head. Every sentence they make about this folder is true of the head: the counts in the title and the first bullet, the wording of §§RD.2.31–RD.2.33 and of the overview and scope paragraph, the eight re-quoted headings of NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2, the six new units with their consumers, and the new supplier AbelianSchemesAndArithmeticModuliPartII §F1.3. No finding; no small correction and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — Step 3 of the proof sketch of §RD.7.23 is not a step of the proof

Carried over (line 14016). It records what Katz–Messing's Theorem 2 does not give; it would read better as a remark after the sketch, so that the route has two steps.

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (behind a paywall; no cached text quotes it). Does it assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does? Unchanged since the previous reviews; the description itself says the proposition is cited by its locator alone.

## Previous findings

The previous review (of `4afc439`) had no finding and no small correction; its one other remark:

- N01 — not repaired: N01 above (the folder is unchanged).

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.2.31 (local monodromy), which the description says now extends §F.6.2 only to imperfect `k` because the lifts of §RD.0.5 are the supplier's overconvergent lifts | `σ(t) = t^p`; `σ(t) = t^q + π t^{-1}`; `C = ℚ_p(π)`, `π² = p`, `q = p²`, `σ_C(π) = −π`; `k` perfect and imperfect | §RD.0.5: `σ(t) ∈ R^int`, `σ(t) − t^q ∈ π R^int`. §F.6.2 on main: `b = φ(u) ∈ R_C^int`, `b − u^q ∈ ϖ_C R_C^int`, any `q = p^a`, any `k_C` for slopes, perfect `k_C` for monodromy. All three lifts lie in both classes | The two classes coincide, so only imperfect `k` is new; the description's sentence is true; none |
| The description's count "eight citations quote the headings of §§F.6.1–F.6.2" | the folder's diff against the base | §F.6.1 *Field Robba and étale realization*: 3 *Needs:* lines and 1 contract entry; §F.6.2 *Field slopes and local monodromy*: 4 *Needs:* lines; `3 + 1 + 4 = 8`. Headings on main at §F.6.1 and §F.6.2: the same words | Agree; none |
| The title's "55" and the first bullet's "35 new units in 12 supplier roadmaps" | sum of the description's bullets; its table of new units | `35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55`; table: `11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35` units in 12 rows; this folder's 6 headings added, 0 removed | Agree; none |

The rows for untouched statements stand as in the previous review, of `4afc439`.

No section of this folder changed since `4afc439`, so there is no changed section that cites another roadmap; the citations below are those the description's sentences on this folder rest on.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§RD.2.31–RD.2.33 | NoncommutativeAndEquivariantIwasawa §F.6.2 *Field slopes and local monodromy* | yes, on main | yes: horizontality, quasi-unipotence, finite-étale and logarithmic forms for perfect residue fields with overconvergent lifts | heading quoted as on main |
| §RD.0.1, §RD.2.20, §RD.2.25 | NoncommutativeAndEquivariantIwasawa §F.6.1 *Field Robba and étale realization* | yes, on main | yes (as in the previous reviews) | heading quoted as on main |
| §RD.7.23 | AbelianSchemesAndArithmeticModuliPartII §F1.3 *Characteristic polynomial on the p-realization* | yes, on main | yes (as in the previous reviews) | a roadmap on main; the description names it as cited for the first time by this roadmap |
| §RD.7.23 | AbelianSchemesAndArithmeticModuli §A6.10, §A6.11 | yes, on main | yes (as in the previous reviews) | none |

- Source locators checked against a text: none; no passage changed, and the seeded sample names only kinds of statement, none of which falls in a changed passage.
- Library declarations opened at the pin: none new; no changed passage names one.
- Cross-roadmap citations resolved: 5 (table), on main; and the consumers' citations the description's table gives for the six new units, at this head: KloostermanSheavesAndBesselIsocrystals §3.4 (§RD.3.54) and §§6.3–6.4 (§RD.6.99), PotentialAutomorphyDworkMotivesPartII §7.12 (§RD.3.55), PadicDifferentialEquationsAndRigidCohomologyPartII §MS.1.5 (§RD.5.118), ProetaleCohomologyOfPAdicCurvesAndTowers §4.6 (§RD.7.23). The README's own list of consumers agrees with them.
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added; 0 Lean declarations removed, added or restated.
- Title and description against the head: 30 files changed under `TauCetiRoadmap/`, the 24 README files and the 6 `Suggested.lean` files the description names (AutomorphicCongruences' among them, new since `4afc439`); nothing changed outside `TauCetiRoadmap/`. In this folder the diff against the base holds, besides the six units and the wording the first bullet describes, only lines in the roadmap's own lists (the Dependencies of Layer RD.7, four consumer entries, five supplier-contract entries, four references), which the description covers ("entries added to their own lists and reference entries"). The row of NoncommutativeAndEquivariantIwasawa §F.6.3 on main reads as the description quotes it.
- Automatic checks at this head: the worker's all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no `set_option`.
- Dependency check output: "depcheck: 29 roadmaps, 142 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Overlaps: no id this README cites is dropped by an open pull request, and this pull request drops none. Two other open pull requests also add AlgebraicModuliForArithmeticGeometry §7.10.3; the second to merge renumbers its addition and its citations. Another open pull request conflicts with this one in AutomorphicCongruences and VectorBundlesAndIsocrystals, not in this folder.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since no line of the folder changed since `4afc439`; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2005); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and de Jong (1998) to the Bessel-isocrystal, potential-automorphy and pro-étale roadmaps that cite them. Rests on the README and the three sources read.

## Not verifiable

- Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7 (step 1 of §RD.7.23): behind the publisher's paywall; unchanged since the previous review.
- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (§RD.5.118): behind the publisher's paywall, cited by locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
