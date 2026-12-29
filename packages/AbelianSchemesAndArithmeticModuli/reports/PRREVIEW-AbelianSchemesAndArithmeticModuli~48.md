# Review of AbelianSchemesAndArithmeticModuli (pull request #9835 at ec8eeec)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `8c4420f`. No blocking defect was found in §A4.15's comparison, polarized twist, equivariance, proof route or supplier citation; the dependency and section checks and Lean elaboration pass. Three small corrections and one format note remain, none blocking; nothing requires a separate human decision beyond final approval.

## C01 — A4.15 should identify its overlap with A5.7

The sentence “A4.4 (2) states (1) over an algebraically closed field without the action” in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, lines 2399–2400, misses the existing equivariant, polarized comparison in A5.7, lines 2691–2694. A4.15 is more general: A5.7 assumes that ℓ does not divide the polarization degree. For an elliptic curve with `λ = [ℓ] ∘ λ_can`, that degree condition fails, but the pairing becomes perfect over ℚℓ and A4.15 applies. Add after that sentence: “A5.7 gives the polarized comparison over an algebraic closure when ℓ is prime to the polarization degree; A4.15 removes that restriction over ℚℓ.” This preserves both sections and explains their relationship.

## C02 — The supplier and consumer lists omit the new section's connections

The Layer A4 Dependencies, lines 2428–2441, and “From EtaleCohomologyFoundations”, line 5282, omit §F.0.4, although A4.15 explicitly uses it at line 2410. The downstream list beginning at line 4765 also omits NeronModelsAndHeightsPartII §2.8, whose README, line 577, consumes A4.15. Readers using those lists miss the new connections. Add a sentence to the two supplier lists naming §F.0.4 for A4.15's cohomology transport, and a downstream entry naming NeronModelsAndHeightsPartII §2.8 as a consumer of its equivariant polarized comparison.

## C03 — Two pull requests assign A4.15 to different additions

PR #9836 adds “A4.15 The vector extension of a biextension” in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 2388, where this pull request adds the cohomology comparison. The second to merge renumbers its addition and its citations. The description already orders #9836 first; on that order this addition takes the next available id, and its six citations in `TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md`, lines 123, 577, 597, 624, 920 and 1131, follow it.

## N01 — Introduce the Frobenius roots in A4.15's first Check

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 2414, introduce `α, ᾱ` as the roots of `X² − aX + q`, with `a = q + 1 − #E(𝔽_q)`, before using `αᾱ = q`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A4.15 definition of rational H¹ | `g=1`, ℓ=2, characteristic 3 | Finite groups `(ℤ/2^r)²`; limit `ℤ₂²`; rationalization `ℚ₂²`; dual Tate module also `ℚ₂²`. | agrees | none |
| A4.15 (1), finite comparison | `g=0,1`; `r=1,2`; ℓ=2,3 invertible | `g=0`: both zero; `g=1`: both have orders 4,16 for ℓ=2 and 9,81 for ℓ=3. | agrees | none |
| A4.15 (1), transitions | Coordinates on `(ℤ/ℓ^{r+1})²` | `χ=(a,b)` descends to `(a mod ℓ^r,b mod ℓ^r)`; compatible characters give `Hom(ℤ_ℓ²,ℤ_ℓ)=ℤ_ℓ²`. | agrees with A4.4 (2) | none |
| A4.15 (2), nonprincipal polarization | `λ=[ℓ]∘λ_can`, `g=1` | Pairing matrix `ℓ[[0,1],[-1,0]]`, determinant `ℓ²`; integral cokernel `(ℤ/ℓ)²`; rational inverse exists. | no degree restriction needed | C01 |
| A4.15 (3), action order | Modulo 5: `S=[[1,1],[0,1]]`, `T=[[1,0],[1,1]]`, `χ=(1,0)` | `ρ(S)ρ(T)χ=ρ(ST)χ=(1,4)`; direct precomposition instead gives `χST=(2,1)`, `χTS=(1,1)`. | inverse is essential | none |
| A4.15 (3), torsor pushout | Translation `t_h`; `φσ=id×Spec σ` | `φσ∘t_h=t_(σ⁻¹h)∘φσ`; pullback labels change by `σ⁻¹`, giving `χ∘σ⁻¹`, as stated. | agrees | none |
| A4.15 (3), polarized equivariance | `V=ℚ_ℓ²`, pairing `J`, similitude `M` with multiplier `c` | `MᵀJM=cJ`; on `V(−1)`, action `c⁻¹M`; `Jc⁻¹M=M⁻ᵀJ`, the dual action. | agrees | none |
| Route through algebraic closure | `Ω=𝔽₃(t)^sep`, adjoining `t^(1/3)` | Field embeddings have unique extensions across this purely inseparable step; both spectra have one point; geometric fibres have one point. | universal homeomorphism | none |
| Route on torsion points | Same Ω, `g=1`, ℓ=2, `r=2` | Finite étale torsion splits over Ω: 16 points over Ω and 16 over its algebraic closure. | base extension changes no points | none |
| Check 1, geometric Frobenius | `E: y²=x³−x` over `𝔽₃` | `#E=4`, `a=0`; Tate roots `±i/√3`; twist multiplies by 3; dual/cohomological roots `±i√3`. | agrees | N01 |
| Check 2, separably closed nonperfect field | `Ω=𝔽_p(t)^sep` | `t^(1/p)∉Ω`; `#A[ℓ^r](Ω)=ℓ^(2gr)=#A[ℓ^r](Ω̄)` for invertible ℓ. | agrees | none |
| Check 3, dimension zero | `A=Spec Ω` | `A[ℓ^r]` has 1 point; `T_ℓA=0`; `H¹_et=0`; `Hom(0,ℚ_ℓ)=0`. | agrees | none |
| A5.7 versus A4.15 | `λ=[2]∘λ_can`, ℓ=2 | Isogeny degree 4, polarization degree 2; A5.7 excludes ℓ=2, A4.15 includes it; rational pairing determinant 4 is nonzero. | strict extension | C01 |
| Incidental source erratum, Milne Lemma 18.8 | `e=diag(1,0)`, `u=[[1,1],[0,1]]` | `eu=[[1,1],[0,0]]≠ue=e`; stabilizer is diagonal, not the upper-triangular parabolic. | proof error in source | source issue below |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | EtaleCohomologyFoundations §F.0.4 | yes, on main, lines 423–462 | yes | Universal-homeomorphism invariance includes constants and cohomology, with no finiteness restriction; applies to Ω̄/Ω and its base change. |

- Sources: 7 supporting locators read in Milne2022: Theorem 15.1, Lemma 15.2, Remarks 15.4–15.5, Lemmas 16.1–16.2 and Theorem 19.1 (pp. 27–30, 40–41); additionally Lemma 18.8, p. 40. None of the seeded targets falls in changed or affected text.
- Libraries: 6 declarations opened in 4 files at the pins: `IsUniversalHomeomorphism.SpecMap_iff` and base-change instance (`TauCeti/AlgebraicGeometry/Morphisms/UniversalHomeomorphism.lean`, lines 191, 90); `full_smallEtaleBaseChange` (`TauCeti/AlgebraicGeometry/Sites/Etale/TopologicalInvariance.lean`, line 55); `smallEtaleGaloisAction` (`TauCeti/AlgebraicGeometry/Sites/Etale/Galois/Cohomology.lean`, line 74); `ellAdicSheaf`, `EllAdicCohomology` (`Mathlib/AlgebraicGeometry/Sites/ElladicCohomology.lean`, lines 62, 74).
- Citations: A4.15's 3 internal prerequisites and 1 external prerequisite resolved; A5.7, NeronModelsAndHeightsPartII §2.8, ArithmeticGaloisRepresentations §6.3 and WeightsInEtaleCohomology §2.1 compared. No supplier gap or duplicate owner found.
- Record and scope of edits: removing the added 33-line section recovers the merge-base README byte for byte; all 8 layers remain; no other file in this folder changes, no unlisted external edit, no changed fingerprint, and `core = true` is present.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; no failure set aside. Independent dependency output: `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: original file and scratch copy with `#check @name` for all 28 declarations elaborate with 21 `sorry` warnings and no other diagnostics. The unchanged `IsRosatiPositive` omits `[StarModule ℝ E]`; its substantive square-root and decomposition theorems retain it. No added Lean declaration requires a padding probe.
- Filed text: none found.

Earlier review: there were no findings to repair. C01–C03 and N01 remain unrepaired at this identical head: the A4.4-only comparison sentence, omitted list entries, competing A4.15 headings and unexplained `α, ᾱ` remain as quoted above.

Headline coverage: the change adds only A4.15's étale/Tate comparison, its polarized form and equivariance. It alters none of the accepted structural, isogeny, deformation, uniformization or arithmetic headline statements. The pin's `EllAdicCohomology` is an additive pro-étale carrier, without the classical inverse-limit comparison or a ℤℓ-module instance in that file; it does not supply the stated rational comparison. The generic finite-coefficient Galois action exists, but the represented dual, polarization and the required adic comparison interfaces remain prerequisites. No surrogate Lean statement was added.

Downstream use: NeronModelsAndHeightsPartII §2.8, 5 clauses: `A/K_v` and its algebraic closure → A4.15 (3); invertible ℓ → A4.15's standing hypothesis; a polarization over K → A2.8 (1), A2.5; equivariance for inertia and geometric Frobenius → A4.15 (3); inverse cyclotomic twist → A4.1 and A4.15 (2)–(3). On the elliptic example, `det(1−tΦ on V)=1+t²/3`, while `P_v(t/3)=1+3(t/3)²=1+t²/3`.

Overlap check: read NeronModelsAndSemistableAbelianVarieties on main and at #8589, #6810, #8864, #9780 and #9869; JacobianChallengePartII; FiniteFlatGroupsAndIntegralPadicHodgeTheory. Their objects are respectively Néron reduction and its Tate consequences, relative Jacobians, and finite-flat/p-divisible theory; none owns A4.15's general étale comparison. ArithmeticGaloisRepresentations §6.3 defines the dual Tate representation, and WeightsInEtaleCohomology §2.1 consumes the comparison. The comparison's owner remains AbelianSchemesAndArithmeticModuli; its internal overlap with A5.7 is C01. The conflicting addition at #9836 is C03; the description states the order.

Source independence: changed passages only; 6 passages (three statement clauses, two route portions and the Checks) compared with 1 source, Milne2022, without copied expression or reused material. A4.15 adds 0 direct source locators; the largest share among its verified supporting locators is Milne2022, 7 of 7. No layer was added, removed or reordered, so arrangement comparison is outside this change.

Research link: The README's degree-one realizations supply arithmetic Galois representations and abelian L-functions; Milne (1986/2022), §§15–16 and 19, gives the cohomology, pairing and zeta-function connection. A4.15 supplies NeronModelsAndHeightsPartII §2.8's local-factor comparison. This rests on the README's Summary, the consumer's statement and the source text.

Scope: mainstream mathematics — the added A4.15 is J. S. Milne, Abelian Varieties, Theorem 15.1 and Remark 15.5, in Cornell–Silverman (eds.), Arithmetic Geometry, Springer, 1986, pp. 103–150 (venue read in the author's 2022 revision, numbering unchanged); field algebraic geometry; no cited author matches the pull request's author; serves L-functions of abelian varieties.

## Not verifiable

- none within the changed and affected passages.

## Source issues

- **Misprint** in Milne2022 at Remark 15.5, p. 29: the source says the coefficient subscript is t and omits A from the Tate module; it should be `∧* Hom(T_l A, ℤ_l)` in the displayed equivariant isomorphism; affects nothing.
- **Error** in Milne2022 at Lemma 18.8, proof, p. 40: the source says an idempotent's stabilizer is parabolic, making its orbit projective; it should be block-diagonal Levi, with orbit closed by idempotency and fixed trace in characteristic zero; affects the proof.

## Filed text

Filed text: none found.

## For the human reviewers

- none.
