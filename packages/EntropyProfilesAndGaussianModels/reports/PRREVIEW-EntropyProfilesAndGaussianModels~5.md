# Review of EntropyProfilesAndGaussianModels (pull request #7099 at a69fee5)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no false, unsupported or unowned statement. The folder has not changed since 2b25862; the one change of the pull request since then is in the route of EntropyAndSourceCoding §1.4, whose statement, which 3.2 uses, is the same and was recomputed. The title and description were read against this head: one small correction (a validation sentence that contradicts the supplier addition the description itself announces) and two format notes carried from the previous review, none blocking. The two questions left for a human are unchanged.

## C01 — The description's validation line says that nothing outside the folder changes, while the pull request adds a section and a declaration to EntropyAndSourceCoding

The description's validation paragraph ends by saying that the diff has no path outside this roadmap's folder ("… diff has 0 path(s)"). Against the base, the pull request changes two files outside `TauCetiRoadmap/EntropyProfilesAndGaussianModels/`: `TauCetiRoadmap/EntropyAndSourceCoding/README.md` (34 lines added, the new unit 1.4) and `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean` (13 lines added, `labelEntropy_comp_le_and_eq_iff`). The paragraph "Supplier addition: …" two paragraphs earlier says so correctly, so a reader meets two sentences that disagree. Text that would be right: "outside this folder the diff has 2 paths, both the supplier addition to EntropyAndSourceCoding named above; nothing else changes".

## N01 — The route of 4.3 for the empty set still invokes (iv) and monotonicity, which it does not use

In the route of 4.3 (line 373), "(vii) gives x_t = π_∅ ⊓ π^∅ = ⊥ for t ≤ 0, by (iv) and monotonicity": (vii) alone gives it, since x_t ⊔ π_∅ = ⊤ = π_∅ and π^∅ = ⊥. The clause could be dropped.

## N02 — In the route of 9.7 the letter m is card(ρ), while m(·) is the first moment everywhere else in Layer 9

The route of 9.7 (line 1114) sets "m = card(ρ)" two paragraphs after 9.6 uses m(F(x)) for the first moment. Another letter (say k), or a line under "Overloaded letters" in the Conventions, would remove the clash.

## Previous findings

The previous report (of 2b25862) had no finding; its two format notes are accounted for.

- N01 — not repaired: "(vii) gives x_t = π_∅ ⊓ π^∅ = ⊥ for t ≤ 0, by (iv) and monotonicity" (4.3, line 373); written again as N01 above.
- N02 — not repaired: "m = card(ρ)" (route of 9.7, line 1114); written again as N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.2 strictness, through EntropyAndSourceCoding §1.4 at this head | binary alphabet, I = {0}: Y = π_I, Y′ = ⊤; Y′ = Y | g constant on two values of mass 1/2: H_I(⊤) = 0 < log 2 = H_I(Y), g not injective; Y′ = Y: g = id, both log 2 | holds | none |
| EntropyAndSourceCoding §1.4, statement and Lean form | X uniform on {0, 1} in A = {0, 1, 2}, g merges 1, 2; X uniform on 3 values, g merges two | positive-mass set {0, 1}, g(0) ≠ g(1), both sides log 2; log 3 − (2/3) log 2 = 1.0986 − 0.4621 = 0.6365 < 1.0986, g not injective | holds | none |
| §1.4 route as changed (inequality from the pinned library) | declarations opened at the pin | `TauCeti.labelEntropy_le_labelEntropy_pair` and `TauCeti.labelEntropy_comp_of_injective` exist; both entropies are Σ_a negMulLog(μ.real(X⁻¹{a})) | agree | none |

The rows of the previous review for the statements of this folder, all untouched, stand as in that review, of 2b25862.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | EntropyAndSourceCoding §1.4 | yes, in this pull request, at the end of its Layer 1 | yes | inequality and equality iff g injective on values of positive probability; statement unchanged since 2b25862, only its route reworded |

- Change since 2b25862: 0 lines in this folder; outside it, 5 lines of `TauCetiRoadmap/EntropyAndSourceCoding/README.md` (the route of 1.4), read in full.
- Library declarations opened at the pin: 3, in `TauCeti/InformationTheory/LabelEntropy.lean` (`TauCeti.labelEntropy`, `TauCeti.labelEntropy_comp_of_injective`, `TauCeti.labelEntropy_le_labelEntropy_pair`), against `labelEntropy` of `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean`: same body.
- Cross-roadmap citations resolved: the one row above; the supplier contract "From TauCetiRoadmap.EntropyAndSourceCoding" and the Needs line of 3.2 still agree with §1.4 as it stands.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else; `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean` elaborates with `sorry` warnings only. The file has no `set_option` and imports four Mathlib modules and `TauCeti.InformationTheory.LabelEntropy`, no roadmap.
- Dependency check: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass on this head. Against the base the pull request changes this folder (3 files, 1913 lines) and EntropyAndSourceCoding (2 files, 47 lines), nothing else.
- Pull request text: title, summary block and prose read sentence by sentence against the README (Summary, Generality, Downstream consumers, Check of 5.3, 9.6, supplier contracts) and the diff. The summary block, the folder's file list, the supplier-addition paragraph ("nothing else in that folder changes": one new unit and one declaration, no other line), "the Lean imports none of them" and the three open suppliers (the other three suppliers are on main) agree with the head; the one sentence that does not is C01.

Overlap check: read ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrationsPartII, EntropyAndSourceCoding; nothing shared (associativity on flat sets, Part II 4.4(a), and independence of generated families, base 13.3, are different statements, as the scope section says; the closed systems of LatticeSystemsWithRealScalingAndPlaces are another object than the closed classes of 7.1).

Source independence: changed passages only: the folder has no changed passage, so no passage was compared again; largest share AAC26, all locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the targets are the Gaussian-model layer of the Alpöge–Anonymous–Claude Lean development (2026, project 11-abc-roth-subspace-class-groups, edition by Sutherland); the classical contacts are the quantile isometry of the 2-Wasserstein space and Sheppard's quadrant formula. Rests on the README's References and Checks and on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance-and-fit tests for AAC26, the only source (GitHub AndrewVSutherland/alpoge-anon-claude, unrefereed, read at commit 91ea0fd); field: mathematics (probability, lattices); personal mathematics: no cited author or owner is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: several statements generalise AAC26 and are marked "this roadmap's" in the README: the Gram formula on every alphabet with negative times (5.6), 6.2(a), Layers 7, 9, 10 over a commutative ring, 7.3(b), 8.7, 10.4 on ℝⁿ. Decision 1 was applied to them as generalisations.
- Licence: several definition bodies of `Suggested.lean` (filtration fields, path sum, quantile, pairing, chain law, unit-column condition) agree with AAC26's PP/PartitionPathsAndColumnAxioms.lean under other names; AAC26 is Apache-2.0, and the README's Conventions (Sources) say so.
