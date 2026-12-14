# Review of LocalGaloisDeformationRingsPartII (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `b9c2d6d` (0 lines), so this round read the pull request's title and description, as they stand now, against this head. The one small correction of the previous report is repaired in the description, which now names `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2 as the owner of the general crystalline-lift equivalence. The title's count and every sentence of the description about this roadmap agree with the head. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no finding; its one small correction is accounted for here.

- C01 — repaired: the description's note on this roadmap now ends "Its Scope and ownership also names HilbertModularVarietiesAndShimuraCurvesPartII §0.2, which this pull request does not change, as the owner of the equivalence … §4.4 is its existence direction".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: "divisibility of the minors alone would admit `diag((v+p)³, v+p)` under the bound `(3,0)`" (1.1) | `n=2`, `λ_j=(3,0)`, `A=diag((v+p)³, v+p)` | `1×1` minors need exponent `0`: pass; `det=(v+p)⁴`, required `(v+p)³·unit`: fails | the determinant clause of 1.1 excludes it, as the description says | none |
| Description: 6.3 "compares `2f` variables on each side" | `f=1`, `m=0` and `m=1` | chart side `3f+m+4 = 7, 8` variables; `S⟦W₁,W₂⟧` has `(f+4+m)+2f = 7, 8`; other side `R/ϖ⟦X₁,X₂⟧` | `2f=2` variables cancelled on each side by §1.17 | none |
| Title: 55 declarations closed | the description's bullets | `35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55` | agrees | none |
| Description: "35 new units in 12 supplier roadmaps" | rows of its table | `11+6+3+3+2+1+2+1+1+3+1+1 = 35`, 12 rows | agrees | none |
| headline `crossing_prime` (cited by 5.x and the contracts) | `n=0`, `d=1`; `d=0` as negative control | `d=1`: `x₀x₁+ϖu ∈ 𝔪∖𝔪²` of the regular ring `O⟦x₀,x₁⟧`, quotient regular, so a domain; `d=0`: constant term a unit, element a unit, not prime | true; `0 < d` is needed and present | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.x (line 326) | `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42 | this head | yes (section unchanged since `b9c2d6d`) | |
| 0.5, 4.3 | `PadicLocalLanglandsForGL2Qp` §4.12 | this head | yes (unchanged) | |
| 1.1, 2.x, 4.4, 5.6 | `LocalGaloisDeformationRings` §§6.36, 6.37, 8.20 | this head | yes (unchanged; that README changed since `b9c2d6d` only in citations of other roadmaps' ids) | |
| 0.5 | `ModpRepresentationsOfGL2OverLocalFields` §5.7 | this head | yes (unchanged) | |
| 6.3 | `DeformationAndDerivedPatchingAlgebra` §1.17 | this head | yes (unchanged) | |
| 0.1 | `ClassicalArithmeticCompletion` §1.14 | main | yes (unchanged) | |
| Scope and ownership | `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2 | main | yes | an ownership statement, not a supplier citation |

- Change read: none in the folder. Since `b9c2d6d` the branch merged main; of this roadmap's suppliers, three READMEs changed (`DeformationAndDerivedPatchingAlgebra`, `FiniteFlatGroupsAndIntegralPadicHodgeTheory`, `LocalGaloisDeformationRings`), each only in how it cites other roadmaps' section ids; none of the seven sections cited here changed.
- Sources: no locator re-read; no passage changed, and none of the seeded-sample targets lies in a changed passage.
- Library: `TauCeti.normResidueSymbol_eq_iff_mul_inv_pow_mem_unitFiltration_one` is at the pin in `TauCeti/NumberTheory/LocalField/NormResidueSymbol/Tame.lean`; `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` is in `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`, as the contracts say; the pins did not change.
- Cross-roadmap: 7 rows resolved (table above); the citation search reports none unresolved.
- Dependency check: `depcheck: 29 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the README has no gap token and no "must provide" contract. The three statements planned for suppliers are cited as `ClassicalArithmeticCompletion` §1.14 with the Tau Ceti declaration, `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42, and, for factoriality, kept as this roadmap's own headline with the Tau Ceti contracts.
- Lean: `Suggested.lean` is unchanged; `lake env lean` gives the `sorry` warning at line 49 only. The one elaborated signature keeps every binder of its README statement.
- Pull-request text, read whole (48,136 characters): the title's 55 and the table's 35 units agree with the bullets; 24 README files and six `Suggested.lean` files change, as listed; no file outside the pull request's own folders changes; the sentences on this roadmap (the citation of §1.14 and the Tau Ceti declaration, the rows §R07.4.42, §4.12, §§6.36, 6.37, 8.20, §5.7, §1.17, the notes on 1.1, 4.4, 5.6, 6.3, on the scope paragraph and on the two declarations answered in another supplier) each agree with the head; the merge-order paragraph lists the one other open pull request that changes this folder. The description has no summary block.

Overlap check: read the scope of HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, ModpRepresentationsOfGL2OverLocalFields and LocalGaloisDeformationRings; one shared subject, crystalline lifts in Serre weights: the general equivalence is owned by `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2, a consumer of this roadmap, and its semisimple tame existence case is stated here in 4.4, as the scope paragraph says. The other open pull request that changes this roadmap merges cleanly with this one. `AlgebraicModuliForArithmeticGeometry` §7.10.3 is added by three open pull requests (not a section this roadmap cites): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources; largest share BHHMS23 (unchanged); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–7 give the single- and multiple-type potentially crystalline deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2020/2023), used there with patching to bound the Gelfand–Kirillov dimension of mod `p` cohomology for `GL₂`; the gauge method is Le–Le Hung–Levin–Morra (2018, 2023). Rests on the README summary and BHHMS23.

## Not verifiable

- Kisin06 (cited in 2.1) is settled as uncertified; nothing changed in what it is cited for.
- The seeded-sample targets, all in unchanged text, were not re-read against their sources.
- The description's count "13 consumer roadmaps" concerns the other folders of the pull request and was not recounted here.

## Source issues

- none

## For the human reviewers

- none
