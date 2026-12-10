# Review of PadicHodgeTheory (pull request #4811 at 560cf8e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 89 lines changed since `ff56e8c` finds nothing that blocks. Two of those lines are the repair of the previous review's two corrections to §8.4, and both are repaired; the other 87 arrived by merging `main`, which now states the roadmap over p-adic fields with perfect residue field, and at this head they are identical to `main`. Against `main` the pull request's change is still §4.6, §8.4 and their list lines (45 lines). There are two small corrections and no format note; nothing is left for a human to decide beyond the final approval.

## C01 — The qualifier "for finite `κ`" in §8.4 is narrower than §8.1 now is

§8.4 says of its fibrewise identification "for finite `κ` this is the identification of §8.1 for the good-reduction model `𝔜_x`" (line 1400). The qualifier was right when §8.1 opened with a finite `K/ℚ_p`. With `main` merged, §8.1 opens "Let `K` be a p-adic field, meaning complete discretely valued of mixed characteristic `(0,p)` with perfect residue field `k`" (line 1325) and closes by naming `K=W(k)[1/p]`, "including `k=F̄_p`" (line 1333). So §8.1 covers `𝔜_x` over `W(κ′)` for every perfect `κ′`, and a reader of §8.4 is led to think it does not.

Nothing stated is false: the sentence is true for finite `κ` and says nothing about the rest. Smallest change: drop "for finite `κ`", giving "this is the identification of §8.1 for the good-reduction model `𝔜_x`".

## C02 — Another open pull request adds a different §8.4 to this README

Pull request #4856 adds its own §8.4 (crystalline realizations of absolute Hodge tensors) at the end of Layer 8. The second to merge renumbers its addition and its citations. The description orders this pull request first for this README, so #4856 renumbers; if the order changes, MordellLawrenceVenkateshPartII §§0.1, 0.5 and 0.7 and the lines of this README that name §8.4 follow the new id.

## Previous findings

The previous review, of `ff56e8c`, had no finding; its three small corrections:

- C01 — repaired: "for finite `κ` this is the identification of §8.1 for the good-reduction model `𝔜_x`"; the merge of `main` has since made the qualifier unnecessary (C01 above).
- C02 — repaired: "the local system is the pullback to `X` of the Galois representation `Hⁱ(Y_(0,C),ℚ_p)`".
- C03 — stands, as it must until one of the two pull requests merges; written again as C02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.4 fibre at a point, pointer to §8.1 | `κ=F_p`; `κ=F̄_p` | both: `K=W(κ′)[1/p]` is a p-adic field of §8.1 at this head; §8.1 gives `D_cris=Hⁱ_cris(𝔜_(x̄)/W(κ′))[1/p]`, Berthelot–Ogus trivial as `K=K₀` | true; qualifier stale | C01 |
| §8.4 constant-family Check | `Y₀=ℙ¹`, `i=2`; `Y₀` a point, `i=0` | `ℚ_p(−1)` pulled back from the base field, isocrystal `H²_cris⊗𝒪_X`, `φ=p`, `1⊗d`; `ℚ_p`, unit isocrystal as in the first Check | holds | none |
| §8.4 elliptic Check against §8.1 at this head | elliptic scheme, `i=1` | §8.1: weight `−a` has multiplicity `dim H¹⁻ᵃ(Ωᵃ)`: weights 0, −1; Hodge jumps 0, 1 | holds | none |
| §4.6 base field against the new Conventions | general perfect residue field | Conventions' p-adic field is §4.6's own parenthesis; §4.4 states Sen operator, tensor and dual formulas with no finiteness | consistent | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration; diff | statement unchanged; one docstring line (`§F.6` to `§F.6.4`) as on `main`; one `sorry` warning | unchanged | none |

The rows of the previous review for the untouched statements stand as in that review, of `ff56e8c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.4 | CrystallineCohomology §CR.7.3 | yes, on main | yes: relative crystalline cohomology, base change, Gauss–Manin connection | — |
| §8.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.109 | yes, on main | yes: relative convergent ≅ rational relative crystalline, perfect | — |
| §8.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.110 | yes, on main | yes: convergent F-isocrystal structure of higher direct images | — |

Counts:

- Change since `ff56e8c`: 2 lines by the repair (both in §8.4); 87 lines by the merge of `main` (README 86, `Suggested.lean` 1), identical to `main` at this head. Against `main` the folder differs by the same 45 lines as before plus the two repaired ones in place (40 insertions, 5 deletions).
- Seeded sample: none of its targets lies in a passage this pull request changes; §§0.6, 4.5, 5.3 and 6.2 have lines changed by the merge, which are `main`'s text. §7.3, cited by §8.4, was checked at its locators in the previous review and is unchanged.
- Source locators: none added or changed by the repair; the 12 of the previous review stand.
- Cross-roadmap citations resolved again on `main` or at this head: CrystallineCohomology §CR.7.3; PadicDifferentialEquationsAndRigidCohomology §§RD.5.109, RD.5.110; ReductiveGroups Layer 1; CohomologyComparisons §§2.24, 6.3; MordellLawrenceVenkateshPartII §§0.1, 0.5, 0.7, 7.2.
- Record: 10 layers at the merge base and at the head, none removed or retitled; three headings added (§4.6, §8.4, From CrystallineCohomology).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 145 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`; the three elaborated signatures keep their binders.
- The description's lines on this roadmap (the §4.6 and §8.4 row, the Scope sentence, the order against #4856, the conflict with #4628 and #4629 in the Layer 4 Dependencies) agree with this head.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the relative crystalline comparison is shared with CohomologyComparisons: §8.4 owns the case `W(κ)`, `ℤ_p`; CohomologyComparisons §§2.24, 6.3 own the extension; nothing else shared.

Source independence: changed passages only; 2 passages (the two repaired sentences of §8.4) compared with 2 sources (TT, LS), none shared; largest share BC, 62 of about 200 abbreviated locators; arrangement not compared (no layer added, removed or reordered).

Research link: §4.6 is the Hodge–Tate cocharacter step in Lawrence–Sawin's proof of Lemma 3.14 (arXiv v5); §8.4 is Tan–Tong's relative crystalline comparison (Theorem 5.5), which Lawrence–Sawin's Example 5.10 uses for crystalline realizations of families. Rests on the README's sources and the texts read in the previous review.

## Not verifiable

- Shiho, Theorem 2.36, and Xu, Theorem 1.9, behind §§RD.5.109–RD.5.110: not opened; the review rests on what those sections state.
- The pull request's branch has moved past this head; the description was read as it stands on the pull request, and only its lines on this roadmap were compared with this head.

## Source issues

- **Gap** in TT at Theorem 1.3, p. 4: the source says the relative comparison holds when the direct image is lisse in the one degree considered; it should assume lisseness in every degree, as Theorem 5.5, p. 51, and Proposition 5.2, p. 43, do; affects the proof.

## For the human reviewers

- none
