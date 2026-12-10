# Review of PadicHodgeTheory (pull request #4811 at ff56e8c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `5255483`. I checked the two new sections (§4.6, the Hodge–Tate cocharacter; §8.4, the relative crystalline comparison), the added list lines and the new reference against their sources at the cited locators, against every supplier section they cite, and against the consumer MordellLawrenceVenkateshPartII. Both findings of the previous review are repaired: §8.4 now takes convergence and Frobenius from PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110, and the Scope names §8.4 as the owner of its case and CohomologyComparisons as the owner of the extension. No finding remains; there are three small corrections and no format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — §8.4 says its fibrewise identification is the one "§8.1 does", but §8.1 is stated only for finite `K/ℚ_p`

§8.4 allows any perfect `κ` and takes points with values in `W(κ′)[1/p]`, `κ′/κ` finite; it then identifies `D_cris` with crystalline cohomology of the fibre "as §8.1 does for the good-reduction model `𝔜_x`" (line 1382). §8.1 opens "Let `K/ℚ_p` be finite" (line 1315), and the Conventions make that the default (line 19). For infinite `κ` a reader who follows the pointer finds no statement.

Nothing stated becomes false: the fibrewise identification is the fibre of §8.4's own sheaf isomorphism, and at an unramified point the crystalline–de Rham step is the comparison of the special fibre with its smooth lift `𝔜_x`. For finite `κ` the two identifications agree, since both extend to the same `B_dR` comparison and `B_cris⊂B_dR`. Smallest change: "which for finite `κ` is the identification of §8.1 for the good-reduction model `𝔜_x`".

## C02 — In the second Check of §8.4, the local system of a constant family is called constant, which holds only after base change to `C`

The Check (line 1387) says that for `Y₀×𝔛→𝔛` "the local system is constant with fibre `Hⁱ(Y_(0,C),ℚ_p)`". On `X`, which lives over `W(κ)[1/p]`, the sheaf `Rⁱf_η,*ℚ_p` is the pullback of the Galois representation `Hⁱ(Y_(0,C),ℚ_p)` from the base field. For `Y₀=ℙ¹` and `i=2` it is `ℚ_p(−1)`, which is not a constant sheaf on `X_proét`. The rest of the Check (the isocrystal `Hⁱ_cris(Y_(0,κ)/W(κ))[1/p]⊗𝒪_X` with `1⊗d`, and equal fibrewise identifications on a disk) is right as written. Smallest change: "the local system is the pullback to `X` of the Galois representation `Hⁱ(Y_(0,C),ℚ_p)`".

## C03 — Another open pull request adds a different §8.4 to this README

Pull request #4856 adds its own §8.4 (crystalline realizations of absolute Hodge tensors) at the end of Layer 8. The second to merge renumbers its addition and its citations. The description orders this pull request before #4856 for this README, so #4856 renumbers; if the order changes, MordellLawrenceVenkateshPartII §§0.1, 0.5 and 0.7 and the lines of this README that name §8.4 follow the new id.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.6 sign and weights | `V=ℚ_p(1)`; inverse convention | `Θ=1`, `μ(t)=t`, `G=𝔾_m`; `t^(−Θ)` gives −1 against Conventions' weight 1 | holds | none |
| §4.6 `μ` lies in `G_C` | `V=ℚ_p⊕ℚ_p(1)` | image `{diag(1,χ(g))}`, closure `{diag(1,s)}`; `diag(1,t)∈G`, `diag(t,1)∉G` | holds; discriminates | none |
| §4.6 degenerate cases | `V=0`; finite image; unramified character, Frobenius ↦ `1+p` | `μ` trivial; `G` finite, `Θ=0`, `G°={1}`; `Θ=0`, `G=𝔾_m` | holds | none |
| §4.6 hypothesis needed | `logχ` self-extension | `Θ=[[0,1],[0,0]]`, not semisimple; `t^Θ` undefined as cocharacter | holds | none |
| §4.6 tensor step | `Θ_(V⊗W)=Θ⊗1+1⊗Θ`, dual `−Θᵀ` | `t^Θ` on `V⊗W` is `t^Θ⊗t^Θ`; on dual the inverse transpose: tensor automorphism | holds | none |
| §4.6 base field | general perfect residue field | BC Thm. 15.1.2 is for their p-adic fields (perfect residue field); discretely valued `K` has `χ` of infinite image | holds | none |
| §8.4 unit Check | `f=id`, `i=0` | `ℚ_p`; unit isocrystal, `φ=σ`, trivial filtration | holds | none |
| §8.4 constant family | `Y₀=ℙ¹`, `i=2` | étale side `ℚ_p(−1)` pulled back from base field, not constant; isocrystal `H²_cris⊗𝒪_X`, `1⊗d`, `φ=p` | wording | C02 |
| §8.4 elliptic Check | elliptic scheme, `i=1` | §8.1: weights 0, −1; Hodge jumps 0, 1; jump = −weight | holds | none |
| §8.4 fibre at a point | `κ` finite; `κ` infinite perfect | finite: agrees with §8.1 via common `B_dR` map; infinite: §8.1 silent, lift comparison replaces Berthelot–Ogus | true; pointer too wide | C01 |
| §8.4 lisseness | TT Prop. 5.2, Thm. 5.5 | both assume `Rⁱf_k,*L` lisse for all `i`; §8.4 now assumes every `j` | matches | none |
| §8.4 isocrystal structure | `𝔛_κ↪𝔛` defined by `p`; lift `𝔜` | RD.5.109: conv ≅ crys⊗ℚ, perfect; tube of `𝔜_κ` in `𝔜` is all of `Y`: de Rham complex of `f_η` | supplied | none |
| §8.4 Frobenius | RD.5.110, `k` perfect, `g` smooth proper | `Rⁱg_conv,*` convergent F-isocrystal, Frobenius by base change; no lift assumed | supplied | none |
| §8.4 filtration | §7.3 under lisseness | S13 Thm. 8.8(ii): Hodge pieces locally free, spectral sequence degenerates | supplied | none |
| Scope sentence | CohomologyComparisons §§2.24, 6.3 | any `O_K`, crystalline `T`, GR Thm. 9.15 over perfectoid prisms; `𝒪𝔹_dR` form; `K=W(κ)[1/p]`, `T=ℤ_p` is §8.4's case | consistent | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration; diff | file unchanged; one `sorry` warning; binders `IsNonarchimedeanLocalField`, `CharZero` as README | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.6 | ReductiveGroups Layer 1 | yes, on main | yes: group points ≅ tensor automorphisms of the forgetful functor (pinned `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`) | — |
| §8.4 | CrystallineCohomology §CR.7.3 | yes, on main | yes: relative direct images as a derived crystal, base change, Gauss–Manin connection | used only for these now |
| §8.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.109 | yes, on main | yes: convergent ≅ rational crystalline, perfect; de Rham computation on tube and PD envelope in its route (Shiho Thm. 2.36) | — |
| §8.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.110 | yes, on main | yes: convergent F-isocrystal, Frobenius by base change, perfect `k` | — |
| Layer 4 Dependencies (added sentence) | ReductiveGroups Layer 1 | yes | yes | — |
| Layer 8 Dependencies (added sentence) | §CR.7.3; §§RD.5.109–RD.5.110 | yes | yes | — |
| From PadicDifferentialEquationsAndRigidCohomology (grown) | §§RD.5.109–RD.5.110 | yes | yes | — |
| From ReductiveGroups (grown) | Layer 1 | yes | yes | — |
| From CrystallineCohomology (new) | §CR.7.3 | yes | yes | — |
| Scope (changed line) | CohomologyComparisons §§2.24, 6.3 | yes, on main | yes; named as downstream, not as supplier | — |
| Downstream consumers (new line) | MordellLawrenceVenkateshPartII §§0.1, 0.5, 0.7, 7.2 | yes, at this head | yes: §7.2 needs §§4.4, 4.6; §0.7 needs §§7.3, 8.1, 8.4 | — |

Earlier findings (previous review, at `858b07d`):

- R01, two owners of the relative comparison: repaired. Scope now reads "Section 8.4 owns the relative crystalline comparison for the constant coefficient `ℤ_p` over a smooth formal base over `W(κ)`", and names CohomologyComparisons §§2.24 and 6.3 for the extension.
- R02, Frobenius and convergence credited to §CR.7.3: repaired. §8.4 reads "a convergent F-isocrystal on `𝔛_κ/W(κ)`, with the Frobenius induced by base change (PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110)", and names the de Rham realization and Gauss–Manin connection.
- C01, lisseness in one degree: repaired ("assume that `Rʲf_η,*ℤ_p` is lisse for every `j`").
- C02 and C03, description: repaired. The description's table has the row for §4.6 and §8.4 and it orders this README's merges.
- N01, notation in the second Check: repaired (`Hⁱ_cris(Y_(0,κ)/W(κ))[1/p]⊗𝒪_X`).

Counts:

- Source locators checked against the text, 12: LS, statement of Lemma 3.14, p. 25, proof p. 26 (LS line 1191) and Example 5.10, p. 43 (LS line 1957); TT Prop. 5.1(1) and Prop. 5.2, p. 43 (TT lines 2010, 2027), Thm. 5.5, p. 51; S13 Thm. 8.8 and Remark 8.9, pp. 51–52, Thm. 5.1 p. 28, Cor. 5.11 p. 34, Prop. 3.15 and Cor. 3.17, pp. 19–20; BC Thm. 15.1.2, p. 257.
- Seeded sample: of its targets, §§2.7, 4.4, 7.3 and 8.4 are changed or cited by the change and were checked at the locators above; the others lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: ReductiveGroups Layer 1; CrystallineCohomology §CR.7.3; PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110; CohomologyComparisons §§2.24, 6.3; MordellLawrenceVenkateshPartII §§0.7, 7.2.
- Record: 10 layers at the merge base and at the head, none removed or retitled; three headings added; the five changed old lines only grow, except the Scope line, whose one sentence is reworded to name the owner.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 162 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`. The change touches no Lean file and the new sections carry no signature. The README merges cleanly with `main`.
- Downstream use: MordellLawrenceVenkateshPartII §7.2's cocharacter, 4 clauses: Hodge–Tate `V` → §§3.3, 4.4; Zariski closure and its representations → ReductiveGroups Layer 1; `t^Θ` in `G_C` → §4.6; weights → §4.6. Its §0.7's Frobenius data on a residue disk, 3 clauses: association with `Rⁱf_crys,*` → §8.4; convergent F-isocrystal → §§RD.5.109–RD.5.110; fibrewise `D_cris` → §8.4 with §8.1 (finite `κ` there).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the relative crystalline comparison is shared with CohomologyComparisons: §8.4 owns the case `W(κ)`, `ℤ_p`; CohomologyComparisons §§2.24, 6.3 own the extension; nothing else shared.

Source independence: changed passages only; 6 passages compared with 3 sources (LS, TT, S13), none shared beyond standard names (longest run 4 words, "filtered convergent F-isocrystal", TT line 2367); largest share BC, 62 of about 200 abbreviated locators; arrangement not compared (no layer added, removed or reordered).

Research link: §4.6 is the Hodge–Tate cocharacter step in Lawrence–Sawin's proof of Lemma 3.14 (arXiv v5); §8.4 is Tan–Tong's relative crystalline comparison (Theorem 5.5), which Lawrence–Sawin's Example 5.10 uses for crystalline realizations of families. Rests on the README's sources and the texts read here.

## Not verifiable

- Shiho, Theorem 2.36, and Xu, Theorem 1.9, behind §§RD.5.109–RD.5.110: not opened; the review rests on what those sections state.
- The quoted copy of the description is cut off; its lines on this roadmap were read in the description as it stands on the pull request, whose branch has moved past this head.

## Source issues

- **Gap** in TT at Theorem 1.3, p. 4: the source says the relative comparison holds when the direct image is lisse in the one degree considered; it should assume lisseness in every degree, as Theorem 5.5, p. 51, and Proposition 5.2, p. 43, do; affects the proof.

## For the human reviewers

- none
