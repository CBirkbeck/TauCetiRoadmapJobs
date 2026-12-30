# Review of DimensionModulesAndDefinableSubspaces (pull request #7645 at 90ecb53)
**Verdict:** accepted

**Summary.** Accepted: the change follows the base roadmap's new numbering (rank-preserving morphisms are now ContinuousRankLatticesAndFiltrations §11.1 and lax morphisms §11.2), drops the two comparisons that rested on sections the suppliers no longer offer, and rewords the overview's definition of strictness as the previous review suggested. Every renumbered citation resolves and states what is used, and no finding remains. There are no small corrections and no format notes; nothing new is left for a human to decide.

## Previous findings

- C01 — repaired: line 3 now reads “A calculus is *strict* when 1 ∈ hom(A, A′) and val A′ ≤ val A force A = A′”, a formula in the roadmap's own notation that shares no run of words with the source's docstring.

## Verified sound

| statement | instances tried | left side or constructed value | right side or required value | result; change |
|---|---|---|---|---|
| Overview strictness (line 3, reworded) | field calculus of K, A = 0, A′ = K | 1 ∈ hom(0, K); val K = 1 ≤ 0 = val 0 is false | no equality forced | strict, as §2.1 says; none |
| Overview strictness (line 3, reworded) | two-object calculus, a ≤ b, val a = val b = 0 | 1 ∈ hom(a, b), val b = 0 ≤ 0 = val a, a ≠ b | A = A′ would be required | not strict, as the Check of §2.1 says; none |
| Overview strictness against Lean | `CalculusData.IsStrict` | `1 ∈ homSet A A'`, `value A' ≤ value A` | `A = A'` | same direction and hypotheses; none |
| §6.2(c), citation now §§9.3 and 11.1 | field system of K, mass 1, A = K in arity one | rank(points K) = val₀(K) = 1 − 0 = 1 | rank K = 1; §11.1 asks rank(φA) = rank(A) of a §9.3 morphism | rank-preserving; none |
| §6.2, first Check, citation now §11.1 | V = K², ι one element and two elements | rank(V^ι) = dim/dim V = 1 and 2; mass 1 | (R4): dim ⊤ = #ι = 1 and 2 | agrees with the General-linear-groups Check of §11.1 (mass 1); none |
| §7.4(c), citation now §11.2 | identity of the normalised field calculus of K | keeps dim, fixes ⊤, t(A) ⊆ tA, t⁻¹B ⊆ t⁻¹B, A ⊕ B ↦ A ⊕ B | the five clauses of §11.2: monotone, rank, W^ι, the two inclusions, direct sums | all hold with equality; none |
| §7.4(c), negative control | field system of K → zero system | rank(φK) = 0 | rank K = 1 | not rank-preserving (the non-example of §11.1); the zero calculus fails (R4), so it is no dimension module and 7.4(c) does not speak of it; none |
| §5.1, second Check (shortened) | lattice calculus of a DVR, arity one | shifts π^n·o have val = −n, unbounded below and above | a least or greatest subspace would bound val | no ⊥, so no 0 among the points; none |
| §6.1, fourth Check (shortened) | ℤ/4 calculus, t = (2); normalised field calculus of K², arity two, t = diag(1, 0) | dim(2·⊤) = dim{0, 2} = 1/2; dim(t⊤) = dim(K² × 0) = 2/2 = 1 | rk((2)) = 1/2 as stated; matrix rank of diag(1, 0) is 1 | the sentences kept are true; only the supplier comparison was removed; none |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `36ba0f3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2 | yes | yes | §9.1 defines submodule systems (0, ∩, +, images and preimages under matrices); §9.2 gives direct sums, products of blocks of one arity, powers; section unchanged, which 6.2 uses |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | complete lattice; unchanged citation |
| 6.2 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms of submodule systems: bounded-lattice homomorphisms commuting with images and preimages |
| 6.2 | ContinuousRankLatticesAndFiltrations §§10.1, 10.2, 10.3 | yes | yes | finite-mass systems, rank formulas, continuous rank lattices; unchanged citations |
| 6.2 | ContinuousRankLatticesAndFiltrations §11.1 | yes | yes | rank-preserving morphisms; its Checks hold the system with rank dim/dim V of mass 1 that the first Check of 6.2 uses |
| 7.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | as above |
| 7.4 | ContinuousRankLatticesAndFiltrations §11.1 | yes | yes | rank-preserving morphisms |
| 7.4 | ContinuousRankLatticesAndFiltrations §11.2 | yes | yes | lax morphisms of finite-mass systems, the same five clauses as the former §12.4(a) |

- Change read: 48 lines of the README (20 added, 28 removed): the overview's strictness sentence; the removal of LatticeSystemsWithRealScalingAndPlaces as a supplier (the third Check of 2.1 and every mention of it); the removal of the comparison with RealisationOfMatrixRankFunctionals §§6.3 and 6.4 in a Check of 6.1; ContinuousRankLatticesAndFiltrations §12.1 → §11.1 and §12.4(a) → §11.2 in 6.2, 7.4, their Dependencies, the scope section and the supplier contracts. No target, section, source or Lean declaration added or removed; no file outside the folder.
- Cross-roadmap citations resolved at the supplier's open head: 8 rows above; §11.1 and §11.2 there carry the text of the former §12.1 and §12.4(a) word for word. The remaining citations of that roadmap (§§1.1, 1.3, 9.1–9.4, 10.1–10.3), of ContinuousRankLatticesAndFiltrationsPartIII (Conventions, §§2.1, 2.2, 3.1, 4.1) and of RealisationOfMatrixRankFunctionals (§§2.1, 2.3) have their headings at those heads. No mention of LatticeSystemsWithRealScalingAndPlaces, of a “third Check of 2.1” or of RealisationOfMatrixRankFunctionals §§6.3–6.4 is left in the README.
- Restated definitions: `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem` compared line by line with the base roadmap's companion Lean file at its head: identical, as the README says.
- Automatic checks: all passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check; no fingerprint change to classify; `core = true` is present.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else (lines 173, 212, 309, 323, 390); the file is unchanged since `e84eda9`.
- Pull request's text: the title and description read against this head. They say the pull request adds the roadmap, and their dependency list names the three suppliers the README now has; the description never named the dropped supplier, and no sentence contradicts the head.
- Filed text: none found.
- Consumers: DimensionModulesAndDefinableSubspacesPartII cites sections of this roadmap by id only (1.1–8.5); the change removes or renumbers none of them.

Dependency check output:

```text
depcheck: 168 roadmaps, 1163 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 3a74aa8); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 10dd52d)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DimensionModulesAndDefinableSubspacesPartII, LatticeSystemsAtAPlaceAndIntegralStructures, LogVolumesOfLabelledMatricesAndTheirModelsPartII, ContinuousRankLatticesAndFiltrationsPartIII and LogVolumesOfLabelledMatricesAndTheirModels as in the earlier reviews; the lists name no roadmap on main, and the change adds no owned object and removes one supplier: calculi, points and labelled formulas are owned here, rank-preserving and lax morphisms by ContinuousRankLatticesAndFiltrations (its scope section says so), relative-rank metric theory by Part III; nothing shared.

Source independence: changed passages only — 1 passage compared with 1 source (LSABC26, the docstring of the strictness field in `src/New/Foundations/RankModule/Defs.lean`); none shared, the sentence is now a formula. The other changed passages are removals and section numbers. Largest share LSABC26, 28 of 29 source-citation groups, as in the earlier reviews; the arrangement was not compared again, since no layer was added, removed or reordered.

Research link: LSABC26's Premodule and Hom introductions place these constructions in the Gaussian and log-volume models used in its arithmetic proofs. Hanfeng Li (2021), introduction and Definition 2.2, connects the Sylvester-rank comparison to operator algebras and L²-invariants. The four headline constructions themselves are carried by LSABC26, not asserted to occur in Li21.

Scope: in scope by a maintainers' decision — the explicit decision admitting this roadmap settles its use of unrefereed LSABC26. Its targets are algebra, starting from native matrices and submodules. Source authors/owners Sernau, Alpöge and Li do not match contributor CBirkbeck. Li's comparator is published in J. Lond. Math. Soc. (2) 103 (2021), 222–249, verified from its [arXiv publication record](https://arxiv.org/abs/1901.07158); it does not carry the headlines.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
