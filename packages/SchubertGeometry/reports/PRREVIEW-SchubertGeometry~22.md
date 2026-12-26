# Review of SchubertGeometry (pull request #8424 at 0f7e617)
**Verdict:** accepted

**Summary.** The previous missing-declaration finding is repaired, and the revised ideal-sheaf and quotient-rank descriptions agree with the pinned library. No findings, small corrections or format notes remain. The checks pass; Weyman §4.3 remains unverified, with no additional question for human approval.

## Previous findings

- R01 — repaired: §1.6, line 266, now uses only the two isotropic-locus declarations present at the pin; the unavailable Lagrangian-chart declaration is gone.
- C01 — repaired: the Tau Ceti contract, lines 1722–1727, names `TauCeti/AlgebraicGeometry/Grassmannian/Isotropic.lean` and distinguishes the ideal sheaf from its closed subscheme.
- C02 — repaired: References, lines 2164–2168, gives Weyman's author, title, series, publisher, year and §4.3. The bibliographic omission is fixed; the locator remains unverified.
- N01 — repaired: Layer 1 Dependencies, line 274, explicitly covers S1.6; its Needs line now names ReductiveGroups §§9B.5 and 9B.6.

## Verified sound

| statement | instances tried | one side | other side | result; change |
|---|---|---|---|---|
| §1.6 affine comparison uses quotient rank 2m−r | Standard symplectic 𝔽₂⁴; r=1,2 | Isotropic subspaces: 15 lines, 15 planes | Native q=3,2 loci: 15,15 points; incorrectly using q=1 gives 0 | agrees; rank convention repaired |
| Tau Ceti contract: ideal sheaf cuts out isotropy scheme-theoretically | A=𝔽₂[ε]/(ε²); N=⟨e₁,e₂+εf₁⟩ in standard A⁴ | Restricted Gram matrix [[0,ε],[ε,0]]; value ideal (ε)≠0 | Classifying map fails to factor over A; factors over A/(ε), where the matrix is 0 | agrees; detects nilpotents |
| Tau Ceti contract: points have finite projective quotient of rank q | Standard symplectic 𝔽₂⁴; N=0, ⟨e₁⟩, ⟨e₁,f₁⟩ | Quotient ranks 4,3,2; restricted-form ideals 0,0,(1) | Native isotropic-point subtype accepts first two, rejects third | both directions agree |
| Layer 1 Dependencies: ordinary quadratic normal form | Q=xy+z² over 𝔽₂ | Polar kernel ⟨e_z⟩; Q(e_z)=1 | Supplier §2.1: m=1, λ=1; Q=xy+λz² ordinary | agrees; supplier added to Dependencies |

Rows for untouched statements stand as in the previous review, of `ff027a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | ReductiveGroups §9B.5 | yes, main, line 5621 | yes | Symplectic group scheme, smoothness and split model. |
| 1.6 | ReductiveGroups §9B.6 | yes, main, line 5675 | yes | Ordinary quadratic modules; smooth SO and odd-rank O=μ₂×SO. |
| 1.6 | LefschetzPencilsAndVanishingCycles §2.1 | yes, main, line 1499 | yes | Ordinarity, base change, fibre criterion and étale-local normal form, including characteristic 2. |
| 1.6 | SchemeAndStackFoundations Layer 1 | yes, main, line 2681 | yes | Quasi-coherent descent and gluing; closed locus supplied by the cited native ideal-sheaf construction. |
| Layer 1 Dependencies, S1.6 clause | LefschetzPencilsAndVanishingCycles §2.1 | yes, main, line 1499 | yes | The added clause explicitly applies to S1.6. |

- Source locators: 0 newly certified external locators; Weyman §4.3 unavailable. All 15 seeded targets are unchanged and unaffected by this repair.
- Six pinned declarations opened: `Grassmannian` (`Mathlib/RingTheory/Grassmannian.lean:67`); `schemeIsotropicLocus`, `schemeIsotropicLocusHomEquiv` (`TauCeti/AlgebraicGeometry/Grassmannian/Isotropic.lean:101`, `:135`); `isotropicLocus`, `isotropicLocus_eq_bot_iff` (`TauCeti/RingTheory/Grassmannian/Isotropic.lean:98`, `:128`); `schemeIdealLocus` (`TauCeti/AlgebraicGeometry/Grassmannian/IdealLocus.lean:132`).
- Four supplier sections/layers resolved on main as above; HomogeneousBorelWeilBott §6.2 consumes the same isotropic flags and quotient conventions.
- All automatic checks passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 158 roadmaps, 820 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration of `TauCetiRoadmap/SchubertGeometry/Suggested.lean`: exit 0, five `sorry` warnings only; all five declarations and their signatures are unchanged.
- Seven fingerprint transitions are correctly editorial: the added Layer 1 Dependencies sentence scopes its inputs to new §1.6; no old statement or prerequisite is removed. The record is read by the check, which reports 0 problems.
- No changes outside the three authorized roadmap folders and two records; no layer or item removed or renumbered. The pull-request description accurately names §1.6 and the Layer 1 dependency update. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read KacMoody (main and #6810), TensorProductCombinatorics, RootSystems and ReductiveGroups scopes; the changed affine isotropic locus belongs to pinned Tau Ceti, ordinary quadratic forms to LefschetzPencilsAndVanishingCycles §2.1, and classical group schemes to ReductiveGroups §§9B.5–9B.6. This repair adds no competing construction; other overlap conclusions stand from `ff027a9`.

Source independence: changed passages only; 3 passages compared with 2 pinned library files (the Grassmannian carrier and scheme isotropic locus), with no copied exposition identified. Weyman §4.3 could not be read. No layer was added, removed or reordered; the earlier arrangement comparison stands.

Research link: the README's summary and sources: Littelmann's path model (Littelmann 1995), Frobenius splitting and vanishing for Schubert varieties (Mehta–Ramanathan 1985; Ramanathan 1987), standard monomial theory (Lakshmibai–Littelmann–Magyar 2002; Chirivì–Fang–Littelmann 2022) and the K-theory of flag varieties (Pittie 1972; Steinberg 1975). Section 1.6 serves the relative Borel–Weil–Bott roadmap of the same pull request.

Scope: mainstream mathematics — the change adds one section, on isotropic flag schemes of symplectic and odd orthogonal bundles, standard in the literature on reductive group schemes (Conrad, Reductive group schemes, 2014, read in the cached text; venue as the README's References give it, not checked again at the publisher). The roadmap's headline sources are unchanged.

## Not verifiable

- Weyman, *Cohomology of Vector Bundles and Syzygies*, §4.3: absent from the supplied cache; the sources service reached Cambridge's DOI landing page but supplied no legal text. The added reference's attribution remains unverified.

## Source issues

- none

## For the human reviewers

- none
