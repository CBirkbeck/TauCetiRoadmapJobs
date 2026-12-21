# Repair of RT-LatticeSystemsAtAPlaceAndIntegralStructures~2 (red team, round 2)

Both passes accept the roadmap and raise no finding (no P1 or P2). Pass a lists two small corrections (C01, C02) and two format notes (N01, N02). Pass b lists two format notes (N01, N02). None of them overlap. All are applied. b/N01 is applied to the one phrase it offers a rewording for; it keeps the two phrases it calls names. Only `README.md` changes. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. The scope warnings and the "For the human reviewers" sections list no finding, so nothing was changed for them.

No remark is disputed. Each one has a section below so that the repair can be traced.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~2a/C01 (small correction) — applied

This is right. The docstring of `layer` (LSABC26, Basic.lean lines 210–212 of the extraction) works the lattice o(π, π) + π³o² at s = 1, n = 2, with the result o(1, 1) + π²o². The Check "A window saturates" of 2.1 uses the same parameters. The docstring of `depthShift` (Ray.lean lines 39–46) works images and solutions of π^a on a line. The Check "Images and solutions of ϖ^a" of 3.1 uses the same example.

Old → new: the locator line of 2.1 gains "The Check "A window saturates" works the example of the docstring of layer, with its parameters." The locator line of 3.1 gains "The Check "Images and solutions of ϖ^a" works the example of the docstring of depthShift, with its parameters."

Pattern: I searched every Check for an example that a source docstring also works.
- 3.3, both Checks. They take limit rays on the same two examples. The docstring of `limitRay` (Ray.lean lines 93–96) refers back to `depthShift`. The locator gains "The two Checks take their limits on the examples of the docstrings of depthShift and of layer."
- 4.1, Check "A line". It uses the line K·(1, 1), which the module docstring of GenericFibre.lean works (line 16). The locator gains "The Check "A line" computes on the line K·(1, 1) of its module docstring."
- 5.2, Check "A uniformiser and a unit". Its value min(a, n) and index a are those of the docstrings of `truncatedIndex` and `index` (IntegralStructure.lean lines 82–92). The locator gains "The Check "A uniformiser and a unit" works, for ϖ^a, the example of the docstrings of truncatedIndex and index."
- 6.1, Check "A line". It is the example of the docstring of `IsRay` (Ray.lean lines 63–65). The locator gains "and the docstring of IsRay in Ray.lean the ray of the line K·(1, 1) of the Check "A line"".

The locator lines of 5.3 and 6.5 already said so. The Check "Rays of lines" of 3.1 is stated for every primitive v, not with the docstring's parameters, so it takes no clause.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~2a/C02 (small correction) — applied

This is right. `truncatedIndex_nonneg` is in the source (IntegralStructure.lean line 118). The source's declarations on the truncated index are `truncatedIndex_nonneg`, `conditions_lattice`, `conditions_map_sub_mem_Icc`, `truncatedIndex_eq_val_infComap_sub`, `lattice_infKer_le_sup_ball`, `truncatedIndex_add_sub`, `truncatedIndex_mono`, `conditions_infKer_sub_mem_Icc`, `truncatedIndex_map_le` and `truncatedIndex_infKer_le`. None of them states i_0 = 0, i_n(1, S) = 0 or i_n(0, S) = 0.

Old → new, in the closing remark of 5.2: "the index in [0, ∞], (a) and the limit are this roadmap's" → "the index in [0, ∞], the values at n = 0, t = 1 and t = 0 in (a), and the limit are this roadmap's".

Pattern: the other "this roadmap's" remarks (1.1(b), 2.2(a), 3.2, 3.3(c), 5.4) were compared with the source's declaration lists. Each claims only what the source does not state.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~2a/N01 (format note) — applied

This is right. The Dependencies paragraphs marked the Check uses of 1.2 for 2.2 and Layer 5 only. Each Check named below computes in P(K, O) or P(V, o) of 1.2 (or, in 3.4 and 4.3, in a lattice system at a place in general).

Old → new:
- Layer 1: added "The Checks of 1.1, 1.3 and 1.4 use 1.2."
- Layer 2: "; its Checks use 1.2." → ". The Checks use 1.2.", since the Checks of 2.1 use it too.
- Layers 3 and 4: added "The Checks use 1.2."
- Layer 5: "The Checks use 1.2." → "The Checks use 1.2, and the Check of 5.1 also uses 5.2."
- Layer 6: added "The Check "ℤ_(p) and ℤ_p" of 6.5 also uses the Check of 6.3."

The sentences in Layers 1 and 5 point at a later section of the same layer. I ran the sections gate after the edit: 0 findings, no CYCLE line. No *Needs:* line changed.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~2a/N02 (format note) — applied

This is right, and checkable now. Place/Reduction.lean of LSABC26 imports `New.Foundations.RankModule.Subquotient` and `Lib.ValuedLattice.RealFiltration.Rescale` (Reduction.lean lines 5–7). It builds the lattices between the balls as a subquotient of length n (`ballInterval`, line 54) and uses `Rescaled` and `rescale` (lines 196–218). Rescale.lean divides the dimension of a complete metric lattice by n : ℕ+ and carries filtrations along (lines 7–28).

- Subquotients are stated in DimensionModulesAndDefinableSubspacesPartII §12.1, at the head of its open pull request. That roadmap is later than this one in the merge order. The lattices X with B_n ≤ X ≤ B_0 satisfy its definition:
  - ⊥₁ = B_n(1) and ⊤₁ = B_0(1), so the length is 0 − (−n) = n;
  - tA + B ≤ B_0 by 1.3(b), and B_n ≤ A ∩ t⁻¹B by 1.3(d).
- The rescaling has no owner. I searched with `roadmaps grep` over main and the open heads ("RealFiltration", "Rescale", "rescaled filtration") and searched the board's packages. The only mentions are planning notes of MetricLatticesAndFiltrationsWithFiniteSecondMoment (target) and ContinuousRankLatticesAndFiltrationsPartIV (design report). Both say it has no owner or is not in that roadmap.

Old → new, under "Outside this roadmap", after "a second part of this roadmap is planned for them.": added "That part rests on two notions that Place/Reduction.lean imports and this roadmap does not use: the subquotients of a strict calculus (DimensionModulesAndDefinableSubspacesPartII Layer 12), of which the lattices between B_n and B_0 form one, of length n; and the division of the dimension of a complete metric lattice by a positive integer, with its action on real filtrations, which no roadmap states."

This is scope prose, not a need. I ran the depcheck on the README before and after the edit. Both runs give the same graph (60 roadmaps, 216 edges, 0 problems), so the sentence adds no edge toward the later roadmap.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~2b/N01 (format note) — applied

The note is right that the three phrases are short and that none is copying. It offers a rewording for the first only.

Old → new, in the Summary: "lattices come first, and subspaces are recovered from them" → "lattices are the primitive objects, and subspaces are recovered from them".

Kept:
- The heading of 4.2, "Dimension as a growth rate". It names the statement. Renaming a section heading is a restructure that the repair rules allow only for false content.
- "the number of conditions that u·x ∈ D imposes on X" in 2.2. It is the standard name of the quantity, which the note itself calls a name.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~2b/N02 (format note) — applied

This is right. Old → new: under "From TauCetiRoadmap.DimensionModulesAndDefinableSubspaces", the line for §1.3 moves whole from between §3.1 and §3.2 to directly after §1.2. Its text is unchanged.

## Checks run

Elaboration of `Suggested.lean` (file unchanged), run from the content checkout with `lake env lean` on the package's `Suggested.lean`: exit code 0, no errors, 10 warnings "declaration uses `sorry`". The two `TauCeti.*` imports (`TauCeti.Algebra.Module.Lattice.LengthIndex`, `TauCeti.RingTheory.Valuation.ValuativeRel.Extension`) were already built.

`#check` pass: `Suggested.lean` did not change, and it has no `variable` or `include` line. The supplied elaborated signatures report 0 of 36 declarations with a dropped section binder. No README statement that a Lean declaration mirrors changed, so I wrote no new scratch `#check` file.

Dependency check:

```text
depcheck: 60 roadmaps, 216 edges, 0 problem(s)
```

The same command on the README as it stood before this round gives the same line. There is no UPWARD, CYCLE or `moved:` line.

Sections check:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citations (`roadmaps resolve` on the edited README): "Cross-roadmap citations found nowhere: None." and "Lean names found nowhere: None." The new citation DimensionModulesAndDefinableSubspacesPartII Layer 12 resolves.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 locator: the Check works the `layer` example | X = O(ϖ, ϖ) + ϖ³O², s = 1, n = 2 | π⁻¹X = O(1, 1) + ϖ²O² ≤ B_0; join with B_2 unchanged; in the basis (1, 1), (0, 1) it is O ⊕ ϖ²O, val −2 = −4 − (−2); source: o(1, 1) + π²o² | same lattice, same parameters | clause added |
| 3.1 locator: the Check works the `depthShift` example | t = (ϖ^a), images ϖ^(min(a, n))O, solutions ϖ^(max(n − a, 0))O | images go to the constant ray O for k ≥ a; solutions go to B_n for l ≥ a; source: the same two cases at k ≥ a and l ≥ a | same example | clause added |
| 3.3 locator: the limits are taken on the same examples | lim of images, of solutions, of (O(ϖ, ϖ) + ϖ^n O²)_n | constant ray O; (ϖ^n O)_n; (O(1, 1) + ϖ^n O²)_n | same examples as the `depthShift` and `layer` docstrings | clause added |
| 4.1 and 6.1 locators: the line K·(1, 1) | Ψ(K(1, 1))_n = O(1, 1) + ϖ^n O² | val −n at depth n, rank −1 + 2 = 1; source docstrings: o(1, 1) + π^n o² | same ray | clauses added |
| 5.2 locator: the values in (a) are this roadmap's; the Check works the docstring example | the source's declaration list; t = (ϖ^a) on ⊤, n = 0, 1, a, a + 1 | no source declaration for i_0, i_n(1, ·), i_n(0, ·); i_n = 0, 1, a, a, index a; source: min(n, ord a), index ord a | holds | remark corrected |
| scope: lattices between B_n and B_0 form a subquotient of length n | n = 0, 1, 2; tA + B and A ∩ t⁻¹B for members | length val B_0 − val B_n = n (0 at n = 0, the length-zero case of §12.1(c)); B_n ≤ tA + B ≤ tB_0 + B_0 = B_0; B_n ≤ A ∩ t⁻¹B by 1.3(d) | holds | clause added |
| scope: Reduction.lean imports both notions; the rescaling has no owner | import lines; `ballInterval`; `Rescaled`, `rescale`; search of main, open heads and packages | Subquotient and RealFiltration.Rescale imported; `ballInterval : P.Subquotient n`; no roadmap section states the rescaling | holds | clause added |
| Dependencies sentences | each Check of each layer against the sections it uses | 1.1, 1.3, 1.4, 2.1, 2.2, 3.1–3.4, 4.1, 4.2 compute in P(K, O) or P(V, o); the 5.1 Check names the truncated index of 5.2; the 6.5 Check cites the Check of 6.3 | true; sections gate 0 findings | sentences added |
| Summary wording | against 1.1 and Layer 3 | lattices are the objects of P, and subspaces appear as rays (4.1, 6.4) | same meaning | reworded |

## For the maintainer

- No Lean name, section id or heading changed. No other roadmap's citation of this one is affected.
- The scope section now names DimensionModulesAndDefinableSubspacesPartII Layer 12, an open pull request later in the merge order, as what the planned second part rests on. That roadmap is cited on no *Needs:* line, and the depcheck graph is unchanged by the sentence.
- The rescaling of the dimension of a metric lattice, with its action on real filtrations, has no owner among the roadmaps on main, the open pull requests or the board's packages. The planned second part of this roadmap will need an owner for it.
- Ownership against open pull requests: the new scope clause states no construction. I checked the two objects it names (subquotients, rescaling) against main, the open heads and the board's packages, as above.
