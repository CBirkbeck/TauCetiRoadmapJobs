# Review of SchubertGeometry (pull request #8424 at ff027a9)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `5006ff2`. The new section 1.6 (isotropic flags of a symplectic or odd orthogonal bundle), its supplier entry for LefschetzPencilsAndVanishingCycles and the added sentence of the Tau Ceti contract were checked in full; the mathematics of 1.6 is sound on every instance computed (dimensions, the splitting formulas, the 𝔽₂ conic, characteristic 2). One finding: the `*Needs:*` line of 1.6 names a Tau Ceti declaration that the pinned Tau Ceti does not have. Two small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The `*Needs:*` line of 1.6 names `Module.Grassmannian.lagrangianChartIso`, which the pinned Tau Ceti does not declare

An implementer who works at the pins is sent to a declaration that is not there, and the README's Tau Ceti contract, which describes every other native name of the line, says nothing of it, so the reader cannot tell what is assumed. In the `*Needs:*` line of 1.6 (`TauCetiRoadmap/SchubertGeometry/README.md`, line 266): "Tau Ceti `Module.Grassmannian.schemeIsotropicLocus`, `Module.Grassmannian.schemeIsotropicLocusHomEquiv` and `Module.Grassmannian.lagrangianChartIso`, for one alternating step over an affine base". At the pin of `lake-manifest.json` (Tau Ceti `f98bd9c`) the first two are in `TauCeti/AlgebraicGeometry/Grassmannian/Isotropic.lean`; the string `lagrangianChart` occurs in no file of the pinned library. The name exists only on a later Tau Ceti (`TauCeti/AlgebraicGeometry/Grassmannian/Isotropic/Chart.lean` on its main branch).

Neither the statement of 1.6 nor its route uses a Lagrangian chart: the splitting is made by the explicit basis change of the route. The smallest change is to remove the name from the line. If the chart is wanted as an input of the smoothness proof, it can be named once the pin has it, with a sentence in the Tau Ceti contract saying what it states.

## C01 — The Tau Ceti contract points to a file that is not at the pin

The sentence added to the contract (line 1722) says "`TauCeti/AlgebraicGeometry/Grassmannian/Isotropic/Basic.lean` does". At the pinned Tau Ceti there is no directory `Grassmannian/Isotropic/`; both declarations it names, `Module.Grassmannian.schemeIsotropicLocus` and `Module.Grassmannian.schemeIsotropicLocusHomEquiv`, are in `TauCeti/AlgebraicGeometry/Grassmannian/Isotropic.lean`. Write that path.

## C02 — Weyman's book is cited in 1.6 but has no entry in the References

The route of 1.6 ends "The relative setting in characteristic zero is Weyman, *Cohomology of Vector Bundles and Syzygies*, §4.3" (line 255). The References list no work of Weyman, so a reader has no publisher, year or edition against which to read "§4.3". Add the entry. The locator itself could not be checked (below).

## N01 — The Dependencies of Layer 1 do not yet cover 1.6

The Dependencies paragraph of Layer 1 (line 274) lists the native contract "for S1.1, S1.3 and S1.5" and names no LefschetzPencilsAndVanishingCycles §2.1; a clause for S1.6 would keep it complete. In the `*Needs:*` line of 1.6, "ReductiveGroups Layer 9" could name the sections used, ReductiveGroups §§9B.5 and 9B.6 (the symplectic group, and the orthogonal groups of a quadratic module over ℤ).

## Verified sound

| statement | instances tried | one side | other side | result; change |
|---|---|---|---|---|
| 1.6 dimension of the isotropic Grassmannian, both types | general r; (m,r)=(1,1),(2,1),(2,2) | C_m: r(2m−r)−r(r−1)/2 = 2mr−3r²/2+r/2; values 1,3,3 | B_m: r(2m+1−r)−r(r+1)/2 = 2mr−3r²/2+r/2; values 1,3,3 | equal; none |
| 1.6 complete isotropic flags have dimension m² | m=1,2,3 | Σ_(k≤m)(2k−1) (lines of rank-2k space, or quadric in ℙ^(2k)) = 1,4,9 | positive roots of B_m, C_m: 1,4,9 | equal; none |
| 1.6 route, quadratic case: g_j=f′_j−Σ_(i≤j)c_ij f_i | b(f_i,f′_j)=δ_ij, q(f_i)=0 | q(g_j)=q(f′_j)−c_jj=0 | b(g_j,g_k)=b(f′_j,f′_k)−c_jk=0 for j<k; b(f_i,g_j)=δ_ij | isotropic dual complement; none |
| 1.6 route, alternating case | same, c_jj=0 | ω(g_j,g_k)=ω(f′_j,f′_k)+c_jk | zero for c_jk=−ω(f′_j,f′_k) | "determined by" holds; none |
| 1.6 E→F* surjective in odd rank, characteristic 2 | q=x₀²+x₁x₂ over 𝔽₂ | ker b = ⟨e₀⟩, q(e₀)=1 | isotropic F meets ker b in 0, so F→E* injective on fibres | holds; none |
| 1.6 Check over 𝔽₂ | q=x₀²+x₁x₂ | zeros of q: (0,1,0),(0,0,1),(1,1,1): 3 lines | b(x,x)=2x₁x₂=0 on all 7 lines | as stated; none |
| 1.6 complements isometric étale-locally | u·x₀²+hyperbolic, residue characteristic 2 | Isom is a (μ₂×SO)-torsor; SO part étale-trivial | μ₂ part is the ratio of half-discriminants, trivial when equal | holds; agrees with Conrad Lemma C.2.1 |
| 1.6 forgetting the last step | ranks (1,2), m=2 | fibre: isotropic lines of F₁^⊥/F₁, rank 2 or 3: dimension 1 | 4 (complete flags) − 3 (isotropic lines) = 1 | consistent; none |
| 1.6 even-rank remark | rank 2m, F of rank m−1 | F^⊥/F hyperbolic plane after étale base change | xy=0 has exactly two isotropic lines | holds; none |
| 1.6 stabilizer P_G(λ)=G∩P_GL(λ) | Conrad Proposition 4.1.10(1) | H∩P_G(λ)=P_H(λ) for a 𝔾_m-stable closed subgroup | README: intersection with the GL parabolic | supported; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | ReductiveGroups Layer 9 | yes, on main | yes: §9B.5 `Sp₂ₘ`, §9B.6 `O(q_l)`, `SO(q_l)` smooth over ℤ | whole layer cited; N01 |
| 1.6 | LefschetzPencilsAndVanishingCycles §2.1 | yes, on main | yes: ordinary forms, base change, fibre criterion, odd rank in characteristic 2 | stated over `Spec A`; ordinarity is local |
| 1.6 | SchemeAndStackFoundations Layer 1 | yes, on main | yes: descent and closed subschemes, as in the Layer 1 Dependencies | none |

- Previous review: no finding was open (its two findings were recorded as repaired, on another pull request's text).
- Source locators checked against the text: 3 (ConradReductive Theorem 4.1.7, pp. 112–113, lines 4632–4650; Proposition 4.1.10, pp. 114–115, lines 4719–4732; Lemma C.2.1, line 12685, for the route's étale claim). The 15 seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pin: `Module.Grassmannian.schemeIsotropicLocus` and `schemeIsotropicLocusHomEquiv` (`TauCeti/AlgebraicGeometry/Grassmannian/Isotropic.lean`), present; `lagrangianChartIso`, absent (R01).
- Dependency check: `depcheck: 152 roadmaps, 784 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`. Citation-sign check: 0 problems.
- Elaboration of `TauCetiRoadmap/SchubertGeometry/Suggested.lean`: exit 0, five `sorry` warnings only; the file is unchanged, 0 declarations added or removed, so no signature was compared again.
- Record: 9 layers at the merge base, 9 at the head; no layer or item removed, renumbered or retitled; 1.6 is appended after 1.5, before the Examples of Layer 1. No unit of the folder changes fingerprint.
- The pull request's text: "SchubertGeometry gains §1.6 … with the supplier entry it needs" agrees with the head; no contradiction found. HomogeneousBorelWeilBott cites SchubertGeometry §§1.1 and 1.6 with LefschetzPencilsAndVanishingCycles §2.1, as 1.6 states them.
- Filed text: none found.

Overlap check: read KacMoody, TensorProductCombinatorics, RootSystems; nothing shared. Relative isotropic flag schemes have no other owner on main: GeometricSatakeAndFusionPartII, ShimuraData and LocalGaloisDeformationRings use Lagrangian or isotropic Grassmannians of their own settings and cite the Tau Ceti locus; ordinary quadratic forms stay with LefschetzPencilsAndVanishingCycles §2.1 and the groups with ReductiveGroups §§9B.5–9B.6. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 6 passages of 1.6 compared with 1 source (ConradReductive, at Theorem 4.1.7, Proposition 4.1.10 and Lemma C.2.1), none shared; Weyman's text could not be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the README's summary and sources: Littelmann's path model (Littelmann 1995), Frobenius splitting and vanishing for Schubert varieties (Mehta–Ramanathan 1985; Ramanathan 1987), standard monomial theory (Lakshmibai–Littelmann–Magyar 2002; Chirivì–Fang–Littelmann 2022) and the K-theory of flag varieties (Pittie 1972; Steinberg 1975). Section 1.6 serves the relative Borel–Weil–Bott roadmap of the same pull request.

Scope: mainstream mathematics — the change adds one section, on isotropic flag schemes of symplectic and odd orthogonal bundles, standard in the literature on reductive group schemes (Conrad, Reductive group schemes, 2014, read in the cached text; venue as the README's References give it, not checked again at the publisher). The roadmap's headline sources are unchanged.

## Not verifiable

- Weyman, *Cohomology of Vector Bundles and Syzygies*, §4.3 (cited in the route of 1.6): no legal copy in the sources cache and none recorded for the roadmap; the locator was not checked.

## Source issues

- none

## For the human reviewers

- none
