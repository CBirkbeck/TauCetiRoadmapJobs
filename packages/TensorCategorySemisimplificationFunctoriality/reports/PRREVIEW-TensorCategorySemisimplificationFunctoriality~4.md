# Review of TensorCategorySemisimplificationFunctoriality (pull request #7028 at 96d8a98)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: 4.4 now cites QuantumGroups §8.5 and `TauCeti.FiniteHopfModuleCat` for the carrier and its pivotal structure, in the library's trace convention, and restriction to a Hopf subalgebra is asked to be pivotal only when the pivot lies in the subalgebra. There are two small corrections (the deduction in 4.5 needs the functor to be `k`-linear; the description still lists the representation category as owned here and omits the new supplier) and one format note, none blocking. One question of arrangement is left to the human reviewers, as before.

## C01 — The deduction in 4.5 holds for a `k`-linear pivotal functor; as worded, linearity is asked of the category only.

"a `k`-linear category with `End(𝟙)=k` admitting a pivotal monoidal functor to a nonzero such category satisfies the nilpotent-trace hypothesis" (4.5, lines 428–430). The argument is `F(Tr h) = Tr(F h) = 0` because `F(h)` is nilpotent, and that needs `F(0) = 0`. Without it the constant functor `X ↦ 𝟙`, `f ↦ id_𝟙` to `Vec` is strong monoidal and compatible with duals and pivots, and every category admits it, including the Karoubian `Rep(S_t)` in characteristic `p` with `t ∉ 𝔽_p`, where the hypothesis fails ([EO], footnote to §2.3). Write "a `k`-linear pivotal monoidal functor"; every use made of the sentence (`C^L ⥤ C`, forgetful functors) is of that kind. With linearity and a nonzero target, injectivity on `End(𝟙) = k` follows, as the repair intended.

## C02 — The description still lists the representation category of a Hopf algebra among what is owned here, and does not name the supplier added for it.

"Owned here, beyond the [EO] results: … the representation category of a finite-dimensional Hopf algebra with its pivotal structure and restriction (4.4)". At this head 4.4 cites QuantumGroups §8.5 and `TauCeti.FiniteHopfModuleCat` for the category with its tensor, dual and pivotal structures, and owns only its finiteness, restriction to a Hopf subalgebra and coinduction. The right text: "finiteness of the representation category of a finite-dimensional Hopf algebra, restriction to a Hopf subalgebra and coinduction (4.4)", and "QuantumGroups §8.5" added to the list of supplier contracts.

## N01 — The `*Needs:*` line of 4.3 still continues the paragraph before it.

In 4.3 (line 388) the line follows "…on underlying module categories." with no blank line, and the Nichols–Zoeller "Source:" sentence stands inside the statement; the other sections now set both apart.

## Previous findings

- R01 — repaired: "QuantumGroups §8.5 already owns the category of finite-dimensional modules … `TauCeti.FiniteHopfModuleCat k H` … (`leftDim M=Tr_M(g⁻¹)`, `rightDim M=Tr_M(g)`, the library's convention …)"; the false sentence is gone; contracts and docstring follow.
- R02 — repaired: "For a Hopf subalgebra `K≤H` containing `g`, give `Rep(K)` the pivotal structure of the same `g`", with the `ℂ[C₂]` instance as a negative control.
- C01 — partly repaired: "a `k`-linear category with `End(𝟙)=k` admitting a pivotal monoidal functor to a nonzero such category"; the functor is not said to be linear (C01 above).
- C02 — repaired: 1.1 and 2.3 list 4.5; the needs of 4.5 are "Tau Ceti pivotal traces".
- C03 — repaired: "Over any field `k` … Over an algebraically closed `k`, prove that `Rep(H)` is a finite tensor category".
- C04 — repaired: the docstring's list no longer names 4.5.
- C05 — repaired: "Add a new sixteen-section roadmap".
- N01 — repaired except in 4.3 (N01 above).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | QuantumGroups §8.5 | yes, main | yes | carrier, monoidal structure, `rigidCategory` under bijective antipode, pivot of a group-like `g` with `S²=Ad(g)`; its API bullet gives right and left traces `tr(gf)`, `tr(g⁻¹f)`, as 4.4 writes them |
| 4.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.3 | yes, main | yes | over an algebraically closed field, as 4.4 now says for finiteness |
| 1.1 | TannakianCategories §§1.2, 2.2; NonsymmetricTannakaReconstruction §§1.1, 2.1–2.3; QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | citations unchanged; only 4.5 (own) added |
| 2.3 | NonsymmetricTannakaReconstruction §§0.1–0.2, 1.1–1.2, 2.1–2.4 | yes, main | yes | citations unchanged; only 4.5 (own) added |
| 0.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible ideal and its quotient; citation unchanged, the "Source:" sentence moved off the line |
| 1.2 | TannakianCategories §§1.2, 2.2 | yes, main | yes | points from the fibre functor; Deligne's theorem; citation unchanged |
| 1.3 | NilpotentOrbits §2.1 | yes, main | yes | Jacobson–Morozov in the group, over `ℂ`; citation unchanged |
| 1.3 | QuantumGroupsAtRootsOfUnity §10.5 | yes, main | yes | `Rep(SL₂)` in characteristic zero; citation unchanged |
| 2.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible ideal, simples of the quotient; citation unchanged |
| 2.1 | RepresentationTheory/ArtinAlgebras §§0.2, 0.3, 0.6 | yes, main (nested under RepresentationTheory) | yes | Krull–Schmidt, uniqueness, the radical as a morphism ideal; citation unchanged |
| 2.2 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible ideal; citation unchanged |
| 2.2 | RepresentationTheory/ArtinAlgebras §§0.2, 0.3 | yes, main (nested under RepresentationTheory) | yes | Krull–Schmidt, uniqueness; citation unchanged |
| 3.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible ideal and quotient; citation unchanged |
| 3.1 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | the equivariantization category; citation unchanged |
| 3.2 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | nilpotent-trace vanishing is its hypothesis, supplied by 4.5; citation unchanged |
| 3.2 | TensorGroupActionsAndEquivariantization §§1.1, 1.2 | yes, main | §1.1 yes; §1.2 adapted, as 3.2 says | stabilizer cocycles; citation unchanged |
| 3.2 | CohomologyOfGroups Layer 6 | yes, main | yes | group extensions and factor sets; citation unchanged |
| 3.2 | RepresentationTheory/InductionRestriction Layer 7 | yes, main (nested under RepresentationTheory) | yes | projective representations, factor sets; citation unchanged |
| 3.3 | TensorGroupActionsAndEquivariantization §1.1b | yes, main | yes | finite normal extensions; citation unchanged |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.3, 0.5 | yes, main | yes | adjoints; Frobenius–Perron theory, over an algebraically closed field; citation unchanged |
| 4.2 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible morphisms; citation unchanged |
| 4.2 | FiniteTensorAndExactModuleCategories §§0.3, 0.5 | yes, main | yes | as for 4.1; citation unchanged |
| 4.3 | FiniteTensorAndExactModuleCategories §§0.3, 0.5 | yes, main | yes | as for 4.1; citation unchanged, the line drops a self-reference |
| 4.3 | NonsymmetricTannakaReconstruction §1.3 | yes, main | yes | the finite dual, finite case; citation unchanged |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.4 restriction is pivotal for `g ∈ K` | `ℂ[C₂]`, `g=u`, `K=H` and `K=ℂ·1`; Taft `T_n`, `K=ℂ[⟨g⟩]`, character `g↦ζ` | sign module: `Tr(u⁻¹)=−1` both sides; `K=ℂ·1` excluded (`u∉K`, `−1` against `1`); Taft: `ζ⁻¹` both sides, `S²|_K=id=Ad(g)|_K` | sound | none |
| 4.4 trace convention | library `leftDim_eq_smul`, `rightDim_eq_smul`; `U_q(sl₂)`, `K=2`, pivot `K⁻¹` | `leftDim=tr(g⁻¹)=2`, `rightDim=tr(g)=1/2`; README writes `leftDim M=Tr_M(g⁻¹)` | agrees with the library | none |
| 4.4 sphericity for involutive `H` | `g=1` in `sphericalCategory_iff` | both sides `tr(f)`; `leftDim=rightDim=dim_k M` in `k` | sound | none |
| 4.5 deduction | zero target; constant functor to `Vec` on `Rep(S_t)`, char `p`, `t∉𝔽_p`; linear `F`, `End(𝟙)=k`, `D≠0` | excluded; `F(0)=id≠0`, `Tr(1−σ)=t^p−t≠0`; `F(λ)=λ·id_𝟙=0 ⇒ λ=0` | true for linear `F` | C01 |
| `free_of_isHopfSubalgebra` (4.3, cited by the changed docstring) | `K=k`; `K=H` | free of rank `dim H`; rank `1` | unchanged, equals 4.3 | none |

The rows for the untouched statements stand as in the previous review, of `377428b`.

- Library declarations opened at the pin: `TauCeti.FiniteHopfModuleCat` (`TauCeti/Algebra/Category/FiniteHopfModuleCat/Basic.lean`), `rigidCategory` (`…/Rigid.lean`), `pivotalCategory` (`…/Pivotal.lean`), `leftDim_eq_smul`, `rightDim_eq_smul`, `sphericalCategory_iff` (`…/Trace.lean`), `trivialSphericalCategory` (`…/Cocommutative.lean`); no restriction functor to a Hopf subalgebra, coinduction or finiteness statement for this carrier was found at the pin.
- Cross-roadmap citations resolved: QuantumGroups §8.5 and FiniteTensorAndExactModuleCategories §§0.1, 0.3, 0.5 read on main; the others unchanged since the previous review and found by the citation resolver.
- Dependency check: `depcheck: 148 roadmaps, 759 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The worker's automatic checks, the supplier-gap check included, all passed.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (three declarations); the change to the file is in the module docstring only, so the elaborated types are those compared in the previous review.
- Changes outside the folder: none. Source locators: none added or changed by the diff; the seeded sample falls in changed passages only through 4.4 and 4.5, whose locators ([EO] Remark 2.9) are as verified in the previous review.
- Filed text: none found.

Overlap check: read ModularRepresentationSemisimplification, ExactSequencesOfTensorCategories, EquivariantizationFiberFunctors (open), as in the previous review, and searched every open roadmap and main for Nichols–Zoeller freeness, restriction to a Hopf subalgebra with its right adjoint and finiteness of `Rep(H)`: nothing shared. The module category of a Hopf algebra with its pivotal structure: owner QuantumGroups §8.5, now cited by 4.4.

Source independence: changed passages only — 2 passages (4.4, 4.5) read; they describe library declarations, a hypothesis and an instance of the roadmap's own, and the diff adds or changes no source locator, so no source was opened again; largest share EO, 25 of 36 locators, as in the previous review; arrangement not compared again (no layer added, removed or reordered).

Research link: The targets are §3 of Etingof–Ostrik (2022), which that paper uses for its theorem on semisimplifications of modular representation categories (its §4); Layers 1–2 are the splitting and reductive-envelope theorems of André–Kahn (2002). Rests on the sources read; the open ModularRepresentationSemisimplification roadmap consumes §§3.2–3.3 and 4.3.

Scope: mainstream mathematics — tensor categories. Etingof–Ostrik, in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser 2022, pp. 3–35 (Crossref record of the chapter's DOI); André–Kahn, Rend. Sem. Mat. Univ. Padova 108 (2002); Nichols–Zoeller, Amer. J. Math. 111 (1989), by its DOI. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [NZ]: no legal copy found (the DOI resolves to a paywalled page); the freeness statement of 4.3 was not checked against the text. Unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- Arrangement: every numbered section of Layers 1–3 and 4.1–4.3 is a result of [EO] §3, and Layers 1–2, 3, 4 follow its §§3.1, 3.2, 3.3 in order; not one to one, so not raised as a finding. The description says the roadmap follows that section.
