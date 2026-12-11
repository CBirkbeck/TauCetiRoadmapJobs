# Review of PadicHodgeTheory (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** An incremental re-review of the 147 lines changed since `a9fb820`. Most of them arrived by merging `main`, which now has its own §8.4 (the relative crystalline comparison) and general perfect residue fields throughout; this pull request's own change is now the absolute Hodge tensor unit, renumbered §8.5, with its list lines. The earlier small correction is repaired: the compatibility of the Dieudonné-module comparison with the de Rham comparison now has a route at every perfect residue field, through Scholze–Weinstein Propositions 14.8.1 and 14.9.3 and Bhatt–Morrow–Scholze Theorem 14.6(i), which I read at their locators. No finding; three small corrections left by the renumbering and the merge, no format note, none blocking; nothing is left for a human beyond the final approval.

## C01 — The consumer line still sends ReductiveGroupsPartIII to §§8.3–8.4 for the absolute Hodge tensors, which are now §8.5

A reader of the downstream consumers (line 1535) is told that "ReductiveGroupsPartIII §5.11 uses §§8.3–8.4 for the crystalline realizations of absolute Hodge tensors". At this head §8.4 is the relative crystalline comparison over a smooth formal base over `W(κ)`; the absolute Hodge tensors are §8.5, as the same sentence says for ShimuraVarietiesPartII. Write "§§8.3 and 8.5".

The same slip is in the citing roadmap: `TauCetiRoadmap/ReductiveGroupsPartIII/README.md`, the *Needs:* of §5.11 (line 1715, "PadicHodgeTheory §§8.3–8.4 (… and the crystalline realizations of absolute Hodge tensors)") and its Dependencies sentence (line 1747, "§§5.5 and 8.3–8.4"), must become §§8.3 and 8.5 in this pull request, or that supplier citation points at a section that does not state what §5.11 uses.

## C02 — Two clauses of §8.5 still restrict §8.1 to finite `K/ℚ_p`, which §8.1 no longer is

§8.5 (line 1407) says "for finite `K/ℚ_p`, §8.1 identifies it with the supplied constant comparison" and "For finite `K/ℚ_p`, §8.1's crystalline comparison for `𝔄` … identifies `D_cris(V)` also with `H¹_cris(𝔄_k/W(k))[1/p]`", and its source parenthesis speaks of "§8.1's agreement argument, using no finiteness of `K`". At this head §8.1 opens "Let `K` be a p-adic field, meaning complete discretely valued of mixed characteristic `(0,p)` with perfect residue field", and states both the agreement with §7.2 and the crystalline comparison of a proper smooth model at that generality. The clauses are true but describe §8.1 as it was; a reader concludes that the identification with `H¹_cris` is unavailable for, say, `k=F̄_p`, where §8.1 now gives it explicitly. Drop the two restrictions "for finite `K/ℚ_p`" and the words "using no finiteness of `K`".

## C03 — The description still describes §8.4 as the new unit and §8.5 as absent

Two sentences of the description are contradicted by this head. "ReductiveGroupsPartIII gains PadicHodgeTheory as a supplier: §5.11 cites its §§5.5 and 8.3 and the new §8.4": the new unit is §8.5, since `main` gained a different §8.4 (see C01). "§0.6 cites a PadicHodgeTheory §8.5 that is not added, as its route needs Faltings's semistable log comparison": this pull request now adds a §8.5, the absolute Hodge tensor comparison, and ShimuraVarietiesPartII §§0.5–0.6 and its scope paragraph cite it under that number. Right text: "§5.11 cites its §§5.5 and 8.3 and the new §8.5", and for ShimuraVarietiesPartII "§§0.5–0.6 cite the new PadicHodgeTheory §8.5 (absolute Hodge tensors under the de Rham comparison); the family comparison of §0.6's route is left to CohomologyComparisons". The description should also say that the unit was renumbered from §8.4 to §8.5 when `main` took §8.4.

## Deferred findings

- D01 — resolved: this README now has a §8.5, the absolute Hodge tensor comparison, which ShimuraVarietiesPartII §§0.5–0.6 (lines 147, 159, 181) cite.

## Previous findings

- C01 — repaired: "For (1.3.3) at an arbitrary perfect `k`, compare over `O_C` … §R07.4.19's comparison for `𝔄[p^∞]`, made from the maps `ℚ_p/ℤ_p→𝔄[p^∞]`, corresponds to the crystalline comparison for `H¹` of `𝔄`"; the specialization is scoped by "For (1.3.4.2)".
- C02 — repaired: the other §8.4 is on `main`, and this unit is "### 8.5 Absolute Hodge tensors under the de Rham comparison"; two citations did not follow the renumbering (C01, C03 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5, route for (1.3.3) at general perfect `k`: carriers | `G=𝔄[p^∞]` over `O_C`, `T=T_pG` | SW 14.8.1: `M_crys⊗B_cris≅T⊗B_cris`, built from `f:ℚ_p/ℤ_p→G`, `1↦φ`-invariant element; §R07.4.19's sketch uses the same maps over `O_K̄` | same construction | none |
| §8.5, same route: abelian case | formal abelian variety over `O_C` | SW 14.9.3: under `H¹_et↔T_pG`, `H¹_crys↔M_crys` dualities the 14.8.1 map is the `A_inf` comparison (`H¹_Ainf⊗A_crys`, `H¹_Ainf[1/μ]`) | corresponds, as stated | none |
| §8.5, same route: `B_dR`-extension | `K` complete discretely valued, perfect `k`, not finite over `ℚ_p` | BMS 14.6 hypothesis: any such `K`; proof: canonical section `k→O/p→O_C/p`, Prop. 13.21, compatibility with the Theorem 5.1 de Rham map | covers every `k` | none |
| §8.5, direction of the new target | `G=μ_{p^∞}` | §R07.4.19: `B_cris⊗D→B_cris⊗V_p(G)^∨`, Frobenius `pσ`, jump 1; de Rham map `B_dR⊗V→B_dR⊗H¹_dR`; so "inverse" stands | consistent | none |
| §8.5 against §8.1 at this head | `k=F̄_p`, `K=W(k)[1/p]` | §8.1 gives `D_cris(V¹)=H¹_cris(𝔄_k/W(k))[1/p]` for every p-adic field; §8.5 says "for finite `K/ℚ_p`" | true, narrower than §8.1 | C02 |
| Consumer line, §§8.3–8.4 | headings at this head | §8.4 = relative crystalline comparison over `W(κ)`; §8.5 = absolute Hodge tensors | pointer wrong | C01 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | one docstring word changed (§F.6 → §F.6.4); one `sorry` warning at line 70 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `a9fb820`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | AInfCohomology §AI.5.1 | yes, on main | yes: proper `A_inf` complex over `O_C`, proper `A_crys` specialization, Witt special-fibre specialization, `μ`-inverted étale comparison | new in the *Needs:* line |
| §8.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes, on main | yes: every perfect `k`; comparison built from maps of the constant group over `O_K̄`; Hodge filtration after `B_dR` | — |
| §8.5 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes, on main | yes, as in the previous review | — |
| §8.5 | ShimuraVarieties §§7.0i, 7.0j | yes, on main | yes, as in the previous review | — |
| §8.5 | own §§7.2, 7.3, 8.1–8.3 | yes | yes; §8.1 now at general perfect residue field | C02 |
| Layer 8 Dependencies (line 1426) | §§7.0i, 7.0j; §R07.4.19; §A4.CR.7.2 | yes | yes | renumbered to §8.5 |
| From FiniteFlatGroupsAndIntegralPadicHodgeTheory (line 1580) | §R07.4.19 | yes | yes | renumbered to §8.5 |
| From ArithmeticGaloisRepresentations (line 1634) | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | renumbered to §8.5 |
| From ShimuraVarieties (line 1646) | §§7.0i, 7.0j | yes | yes | renumbered to §8.5 |
| §4.6 | ReductiveGroups Layer 1 | yes, on main | yes: its Tannakian reconstruction item identifies the points of an affine group scheme over a field with the tensor automorphisms of the forgetful functor (`TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`, present at the pin), over coefficient algebras, which covers the `C`-point `t^Θ` | `main`'s text, brought in by the merge |
| §8.4 | CrystallineCohomology §CR.7.3 | yes, on main and at this head | yes: relative crystalline cohomology of a proper smooth morphism, its base change and its Gauss–Manin connection | `main`'s text, brought in by the merge |
| §8.4 | PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110 | yes, on main | yes: RD.5.109 gives relative convergent = rational relative crystalline cohomology (trivial log structure included); RD.5.110 gives convergent F-isocrystal direct images for smooth proper `g` over perfect `k`, Frobenius by base change | `main`'s text, brought in by the merge |

Counts:

- Source locators checked against the text, 3: Scholze–Weinstein Proposition 14.8.1, printed pp. 126–127 (SW lines 4956–4971); Proposition 14.9.3, printed p. 129 (SW lines 5042–5071); Bhatt–Morrow–Scholze Theorem 14.6(i) and proof, pp. 121–122 of arXiv v3 (BMS1 lines 5919–5950). Printed pages read from the running heads.
- Seeded sample: none of the sampled targets lies in this pull request's own change (§8.5 and its list lines). The changed text in sampled §§0.6, 3.3, 4.4, 4.5 and 4.6 is `main`'s, brought in by the merge; it is identical to `main` and was read only for what §8.5 uses (§8.1's generality).
- Record: against the merge base the folder changes by 22 inserted and 3 extended lines; headings added §8.5 and "From ShimuraVarieties"; no layer, id or heading of `main` removed or retitled.
- Cross-roadmap citations resolved on `main`, 5: §AI.5.1, §R07.4.19, §A4.CR.7.2, ShimuraVarieties §§7.0i and 7.0j. Citations of this roadmap's §8.4/§8.5 in the pull request's other folders, 2 roadmaps: ShimuraVarietiesPartII (§8.5, lines 147, 159, 181, 353, 1308: correct subject) and ReductiveGroupsPartIII (§§8.3–8.4, lines 1715, 1747: stale, C01).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 146 edges, 0 problem(s)`. No file outside `TauCetiRoadmap/` is changed by the pull request.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70); §8.5 carries no signature.
- The pull request's text: two sentences on this folder are contradicted by this head (C03); the visible description says nothing else about it.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the `p`-divisible-group crystalline comparison is owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and cited; the relative comparison with crystalline coefficients is CohomologyComparisons §§2.24 and 6.3, as the scope paragraph says; the tensor compatibility of §8.5 is stated by no other roadmap and is owned here.

Source independence: changed passages only; 3 passages compared with 2 sources (Scholze–Weinstein, Bhatt–Morrow–Scholze): the two sentences of the general-residue route and the reference entry; none shared. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160. Arrangement not compared: this pull request adds, removes or reorders no layer.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the previous review.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.

## Source issues

- none

## For the human reviewers

- none
