# Review of LocalGaloisDeformationRings (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `a7c9b7b`. The change adds two short paragraphs, one in 0.2 and one in 0.4, that point the period rings, the potentially semistable periods and the field-coefficient Robba realization at the general-base sections of PadicPeriodRings and NoncommutativeAndEquivariantIwasawa, and keep finite `K/ℚ_p` for the labelled deformation and Herr comparisons. I resolved each cited section at this head, recomputed the conventions on both sides, checked that the restriction to finite `K` is where it is needed, ran the dependency check and elaborated the unchanged Lean file. There are no findings: accepted, with one small correction and no format note; nothing is left for a human to decide.

## C01 — The two suppliers that 0.2 and 0.4 now cite are missing from their `*Needs:*` lines, from Layer 0's Dependencies and from the supplier contracts

An implementer who reads the dependency lines rather than the body does not learn that Layer 0 now rests on PadicPeriodRings §§6.1–6.3 and 7.3 and on NoncommutativeAndEquivariantIwasawa §§F.6.1 and F.6.4. The new sentences stand at lines 1143–1146 and 1216–1218 of `TauCetiRoadmap/LocalGaloisDeformationRings/README.md`. The `*Needs:*` line of 0.2 (line 1158) names the finite-flat targets, F.0.1 and ArithmeticGaloisDuality `D7`; that of 0.4 (line 1242) names 0.2 and PhiGammaModulesAndIwasawaCohomology; the Dependencies paragraph of Layer 0 (line 1253) names four suppliers, neither of these two; and under "Exact supplier contracts" the bullet on period carriers (line 4088) still gives FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3 as their only origin, while no bullet names either new supplier.

Adding "PadicPeriodRings §§6.1–6.3, 7.3; NoncommutativeAndEquivariantIwasawa §F.6.4" to the `*Needs:*` line of 0.2, "NoncommutativeAndEquivariantIwasawa §F.6.1" to that of 0.4, both names to the Dependencies paragraph, and one clause to the contracts bullet (the general-base period rings and functors are PadicPeriodRings', `D_pst` with filtered descent and the field Robba realization are NoncommutativeAndEquivariantIwasawa's) would make the four places agree with the body.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.2: period rings, functors and comparisons on the general base of PadicPeriodRings §§6.1–6.3, 7.3 | `K=Frac W(𝔽̄_p)`, `V=ℚ_p(1)`; `V=0` | supplier: `D_cris=K₀·t⁻¹e`, `φ=p⁻¹σ`, jump `−1`; 0.2 Check: reciprocal Frobenius, jump `−1`; `D*` jump `1`; zero gives zero | Pass |
| 0.2: `D_pst` and filtered descent are NoncommutativeAndEquivariantIwasawa §F.6.4 | ramified finite character trivialised by `E`; Tate curve, `e_K=2`, period `π⁵` | `D_st,K=0`, `D_st,E` rank 1 with descent; supplier `N_pφ=pφN_p`, `N_K=5`, `N_p=5/2`; 0.2's `Nφ=pφN` holds for both scalings | Pass |
| 0.2: finite `K/ℚ_p` for the labelled, fixed-type comparison | `K=Frac W(𝔽̄_p)`, `E/ℚ_p` finite | `Hom(K,E)=∅` (residue field of `E` finite), so no labels `τ:K→E`; for finite `K`, `K⊗E=∏_τ E` | Pass: restriction needed and stated |
| 0.2: imports from FiniteFlatGroupsAndIntegralPadicHodgeTheory | §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28 at this head | R07.3.0 is now "Comparison of period rings and realizations" (`periodComparison`, general base); the others keep id and subject | Pass |
| 0.4: field coefficients `A=E` by §F.6.1 | `K=W(𝔽̄_p)[1/p]`; trivial representation; zero | supplier: realization and overconvergence for every p-adic `K`, finite `L`; unit module rank 1, zero rank 0 | Pass |
| 0.4: finite `K/ℚ_p` for perfect Herr comparisons | `K=W(𝔽̄_p)[1/p](ζ_p)`; `K=ℚ_p`, trivial rank one | `H¹(G_K,𝔽_p)⊇U¹/(U¹)^p` infinite for infinite `k`, so no perfect complex; finite `K`: `dim H¹(G_K,E)=[K:ℚ_p]+1`, as 0.4's Check | Pass |
| Headlines (unchanged): `oddRealRing_geometry`, `det_ordinary_iff_ordered_triangularization`, `completedNode_isDomain_flat` | elaboration of the unchanged file | three `sorry` warnings (lines 64, 103, 124), nothing else | Pass |

- **Previous review.** It read another pull request's text of this folder and had no finding; its remarks concern units (F.0.3, 1.25, 2.31–2.34, 4.16) that are not in the README at this head or its merge base, so there is nothing to repair here.
- **The record.** 10 insertions, 1 deletion, all in 0.2 and 0.4; no layer, heading, id or Lean declaration removed, added or retitled. The one deleted line returns whole except that "For finite `K/ℚ_p`, import the period rings" became "Import the period comparison", with the finiteness moved to the sentence before it.
- **Cross-roadmap citations resolved at this head (the cited folders are this pull request's own).** PadicPeriodRings Conventions, §§6.1, 6.2, 6.3, 7.3; NoncommutativeAndEquivariantIwasawa §F.6 preamble, §§F.6.1, F.6.4 (headings this pull request introduces; `main` has §F.6 with unnumbered stages); FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3, R07.4.13, R07.4.27, R07.4.28; PhiGammaModulesAndIwasawaCohomology §§1.1–1.2 (headings present).
- **Source locators.** The changed sentences carry none; the Sources lines of 0.2 and 0.4 are untouched. Of the fifteen sampled targets none lies in changed text; 3.6, which consumes 0.2, is unaffected since the deformation comparison keeps finite `K`.
- **Supplier order.** Both new suppliers are on `main` and earlier in the merge order. Dependency check output: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line. Neither supplier's README names this roadmap.
- **Automatic checks and elaboration.** All checks passed; the elaboration gave only the three `sorry` warnings. No file outside the pull request's own roadmap folders is changed.
- **The pull request's text.** Its last paragraph ("The finite-flat, deformation and Néron comparisons cite the general period constructions for the operations that precede those specializations") describes this folder's change correctly; nothing here is removed or renumbered.
- **Not repeated.** The one-tactic probe, the signature comparison and the downstream-use check, since no statement of this roadmap and no declaration changed.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems; nothing shared. None owns period rings, `D_pst` or a Robba realization; the changed text hands these to PadicPeriodRings and NoncommutativeAndEquivariantIwasawa, which state them, and this roadmap keeps only the finite local `E`-algebra and deformation comparisons. No open pull request drops an id cited here; the other open pull requests that touch this pull request conflict only in other roadmaps' READMEs or merge cleanly.

Source independence: changed passages only; 3 passages compared with 0 sources (the new sentences cite roadmap sections and no published text), none shared; largest share not recounted (the change adds no locator); no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds the local deformation rings whose dimensions and components modularity lifting and patching use: Kisin's potentially semistable deformation rings (2008) and the local rings of Khare–Wintenberger's proof of Serre's conjecture (2009). Rests on the README's summary and its Sources lines.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
