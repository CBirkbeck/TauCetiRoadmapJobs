# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `7c3a59e`: seven `*Needs:*` lines (§§2.5, 3.1, 3.2, 3.3, 3.8, 4.10, 5.7) now cite IntegralHeckeAndGaloisDeterminants by the ids its headings carry (`§3a.1`, `Layers 0–1`) in place of the labels `IHG.3` and `IHG.0–IHG.1`. Each new id resolves to the section that states what is used, the lines are those of `main` after its tree-wide change of citation ids, and no statement changes. The previous review's one small correction is settled. Accepted; no small correction, no format note, and nothing left for a human to decide.

## Previous findings

- C01 (previous; that report had no finding) — repaired: the KatoEulerSystems README at this head no longer names this roadmap among its downstream users (it does not name it at all), so no sentence there describes §2.6 as a user of its §2.3.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.5 `*Needs:*`: IntegralHeckeAndGaloisDeterminants §3a.1 (rank-two modular normalization) | weight 2, level 11, trivial nebentype, `ℓ = 5`, `a_5 = 1`; `n = 1` | supplier: `X² − T_1X + ℓT_2`, `T_1 = a_ℓ`, `T_2 = ω(ℓ)ℓ^{k−2} = 1`, so `X² − X + 5`; README worked example: `X² − a_5X + 5`, `a_5 = 1`. `n = 1`: `X − T_1` | agree | none |
| §§3.1, 3.2, 3.3, 3.8, 4.10, 5.7 `*Needs:*`: IntegralHeckeAndGaloisDeterminants Layers 0–1 | old label `IHG.0–IHG.1` against the supplier's layer headings | `Layer 0: polynomial laws, determinants and invariant evaluations`; `Layer 1: Cayley–Hamilton algebras and reconstruction`; §3.2's gloss "laws and reconstruction" matches both titles | same two layers, same subject | none |
| §4.10 (sampled): blocks, envelopes, finite central map from `R_p^{ps}` | Pan Theorems 3.4.5–3.4.6, Corollary 3.4.12 (1)–(3), Corollary 3.5.11 | 3.4.5: centre of `E_B` ≅ pseudo-deformation ring per factor; 3.4.12(2): completed tensor product maps finitely to `E_B`, no isomorphism claimed; 3.5.11 proof: `m/mm` finite-dimensional | README as the source has it (PAN lines 1159–1216, 1385–1387; printed pp. 27–28, 32) | none |
| Folder against `main` | two-dot diff of the folder at this head | 12 lines (10 insertions, 2 deletions): the §2.6 paragraph, its `*Needs:*` line and the §4.7 sentence that the previous review read; the 14 new lines equal `main`'s | no change of this pull request beyond what was reviewed | none |

The rows of the previous review for untouched statements stand as in that review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | IntegralHeckeAndGaloisDeterminants §3a.1 | yes, on main (heading `3a.1 GLₙ Hecke polynomials and Frobenius conventions`) | yes: target "Rank-two classical modular-form normalization", `k ≥ 2`, `ℓ ∤ Np` | was `IHG.3`; §3a.1 is the part of the former layer 3 that holds this target |
| §2.5 | ModularCurvesPartII §14.5 | yes, on main (`14.5 The weight-two Shimura isomorphism is Hecke-equivariant`) | yes: `S₂ ⊕ S̄₂ ≅ H¹(X₁(N)^an, ℤ) ⊗ ℂ` for `N ≥ 5`, matching `T_p`, diamonds and `w_N` | unchanged citation |
| §2.5 | ModularCurvesPartII §§10.3–10.4 | yes, on main (`10.3 Compactified map comparison`, `10.4 Hecke normalization and descent`) | yes: algebraic degeneracy maps agree with the analytic ones; pull–trace correspondences agree with the classical Hecke action | unchanged citation; §10.4 is the normalisation the worked example of §2.5 names |
| §2.5 | AutomorphicGaloisRepresentations §1.5 | yes, on main (`1.5 Rank-two newform realisation`) | yes: the rank-two λ-adic realisation of a normalized newform, with its good-prime polynomial and character correction | unchanged citation |
| §2.5 | AutomorphicGaloisRepresentations §4.3 | yes, on main (`4.3 Hecke versus Langlands normalization`) | yes: Carayol's parameter against the Langlands parameter after the half-power norm twist, and local–global compatibility at `v ∤ ℓ` | unchanged citation |
| §3.1 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes: determinant laws, kernels, characteristic coefficients; Cayley–Hamilton algebras and reconstruction | id change only |
| §3.1 | CompletedCohomologyPartII §8.10 | yes, on main (`8.10 Completed derived Hecke algebra`) | yes: the inverse limit of finite images as `RingCat.sectionsSubring`, compact Hausdorff, dense image of the abstract algebra | unchanged citation |
| §3.1 | CompletedCohomologyPartII §8.11 | yes, on main (`8.11 Semilocal product decomposition`) | yes: `T̂ ≅ ∏_m T̂_m`, finitely many compact complete local factors | unchanged citation |
| §3.1 | CompletedCohomologyPartII §8.12 | yes, on main (`8.12 Compatible residual Hecke projectors`) | yes: the unique compatible idempotent of a residual maximal ideal | unchanged citation |
| §3.1 | CompletedCohomologyPartII §8.15 | yes, on main (`8.15 Derived and homology images have the same residual labels`) | yes: surjection of the derived onto the homology algebra with nilpotent kernel, same residual maximal ideals | unchanged citation |
| §3.1 | ModularCurvesPartII §14.15 | yes, on main (`14.15 Integral Hecke realization comparison`) | yes: one integral Hecke image on the Jacobian, Betti `H¹` and `T_ℓ J` | unchanged citation |
| §3.1 | ModularCurvesPartII §14.7 | yes, on main (`14.7 Hecke operators are self-adjoint for the w_ζ-twisted pairing`) | yes: self-adjointness of `T₁(N)` on `H¹(X₁(N)^an, ℤ)` for the twisted pairing | unchanged citation |
| §3.1 | ModularCurvesPartII §14.6 | yes, on main (`14.6 Cup product and the Petersson product`) | yes: the cup product is perfect and equals the stated multiple of the Petersson product | unchanged citation |
| §3.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes: laws and reconstruction, as glossed | id change only; its §4.2 citation (compatible quotient determinants and interpolation) is unchanged and resolves |
| §3.2 | AutomorphicGaloisRepresentations §6.8 | yes, on main (`6.8 The geometric Hecke determinant`) | yes: a continuous degree-two determinant law over an `O`-flat completed local Hecke algebra, nilpotents allowed | unchanged citation |
| §3.2 | AutomorphicGaloisRepresentations §6.9 | yes, on main (`6.9 From a determinant law to a Hecke representation`) | yes: residually absolutely irreducible determinant over a complete local ring gives a continuous `GL₂(T)`-valued representation, unique up to conjugacy | unchanged citation; covers the residually irreducible case §3.2 uses, and the non-example of §3.2 is its excluded case |
| §3.2 | AutomorphicGaloisRepresentations §6.10 | yes, on main (`6.10 Quaternionic Hecke-algebra representations`) | yes: the Hecke-algebra representation in the definite quaternionic setting | unchanged citation |
| §3.2 | IntegralHeckeAndGaloisDeterminants §4.2 | yes, on main (`4.2 Finite-quotient witnesses and interpolation`) | yes: compatible quotient determinants and their inverse-limit interpolation | unchanged citation |
| §3.2 | ArithmeticGaloisRepresentations §5.10 | yes, on main (`5.10 Carayol's lemma`; its record line names `GaloisRep.carayol_conj_of_trace_eq`) | yes: equal traces on a dense subset with absolutely irreducible reduction give strict conjugacy over a complete Noetherian local ring | unchanged citation |
| §3.3 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes | id change only |
| §3.3 | LocalGaloisDeformationRings §F.2.5 | yes, on main (`F.2.5 The universal deformation ring`) | yes: representing ring of the unframed functor under `Φ_p` and the Schur hypothesis | unchanged citation |
| §3.3 | LocalGaloisDeformationRings §§F.2.4–F.2.5 | yes, on main (`F.2.4 The universal continuous lift over the inverse-limit ring`, F.2.5) | yes: the universal lift is continuous over the inverse-limit ring | unchanged citation |
| §3.3 | LocalGaloisDeformationRings §§F.1.9–F.1.10, F.2.8, F.2.11 | yes, on main (all four headings) | yes: determinant deformations, the map `δ`, its bijectivity for absolutely irreducible `ρ̄`, continuous pseudodeformation rings | unchanged citation |
| §3.3 | AutomorphicGaloisRepresentations §4.4 | yes, on main (`4.4 All-Hilbert compatibility away from λ`) | yes: the Frobenius-semisimple Weil–Deligne representation of `ρ_{π,λ}` at every finite `v ∤ ℓ` is `Rec_v` of the twisted local component, monodromy included | unchanged citation |
| §3.8 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes: pseudo-representations and their kernels | id change only |
| §4.10 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes | id change only |
| §4.10 | PadicLocalLanglandsForGL2Qp §§2.2–2.3 and 5.1 | yes, on main (`2.2`, `2.3`, `5.1 Blocks of locally finite mod p representations`) | yes: locally admissible categories, the dual category with projective envelopes, blocks with `P_B`, `E_B` and `m_B` | unchanged citation |
| §4.10 | PadicLocalLanglandsForGL2Qp §§5.6, 5.12 | yes, on main (`5.6 The local R = T theorem for every block`, `5.12 Kisin rings from the classical correspondence`) | yes: the map from the pseudodeformation ring to the block centre for every `p` and block; the full Weil–Deligne type ring | unchanged citation |
| §5.7 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes | id change only |
| §5.7 | GL2ModularityLifting §10.1 | yes, on main (`10.1 Pan’s nice Hecke prime`) | yes: the definition of a nice prime with all data of Pan §4.1, `p` odd, `p` completely split | unchanged citation; §§10.2–10.6, named in a bullet as the consumer, also exist |
| §5.7 | LocalGaloisDeformationRings §8.5 | yes, on main (`8.5 Ordinary potentially crystalline local lifts of reducible residual representations`) | yes: an ordinary potentially crystalline lift at the places above `p` with the given determinant, `p ≥ 3` | unchanged citation |
| §5.7 | DeformationAndDerivedPatchingAlgebra §§6.1, 6.4 | yes, on main (`6.1 Near faithfulness on native support`, `6.4 Descent from a patched module`) | yes: near faithfulness against full support; descent of near faithfulness from a patched module | unchanged citation |

The rows marked unchanged are the other cross-roadmap items of these seven `*Needs:*` lines; each cited section was opened at this head. The folders of all nine cited roadmaps at this head equal `main`'s.

- Source locators checked against the text: 5 (Pan Theorems 3.4.5, 3.4.6, Lemma 3.4.10–Corollary 3.4.12, Corollary 3.5.11), arXiv v2, for the sampled §4.10, the one sampled target in a changed passage; the README flags no locator as unverified.
- Library declarations opened: none; the change names none, and `Suggested.lean` is unchanged (no theorem stated, its docstring says why).
- Cross-roadmap citations resolved: the 32 rows above, and KatoEulerSystems §2.3 (still cites CompletedCohomologyPartII §§3.3, 4.2, 6.3 and describes the moment by traces, as §2.6 says).
- Record against the merge base: 7 layers at the base and at the head; no heading, item or declaration removed.
- Dependency check: `depcheck: 35 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; `lake env lean` on `Suggested.lean` ends with no error and no warning.
- Pull request text: title and description describe this folder's change as the head has it ("The integral comparison in `CompletedCohomologyAndLocalGlobalCompatibility` uses the same relative Borel–Moore descent map"); the id changes come from `main` and are not a change of this pull request. The overlapping pull request the description names conflicts in other folders only.
- No file outside the pull request's nine roadmap folders differs from the merge base.

Overlap check: read GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII; nothing shared with the changed passages, which only rename citations of IntegralHeckeAndGaloisDeterminants, the owner of the determinant laws and the Hecke polynomial normalisation.

Source independence: changed passages only; the changed lines are citation lists with no prose, 1 passage (§4.10's statement) compared with 1 source (Pan, arXiv:1901.07166v2, §3.4), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 4 states Emerton's local–global compatibility (Emerton 2011) and its dual form for completed homology, which Nakamura (2023) uses for zeta morphisms over universal deformation rings; Layers 5–6 feed Pan's and Kisin's Fontaine–Mazur results. Rests on the README's sources and Nakamura §§2–3 as read.

## Not verifiable

- Nothing in the changed passages; the fourteen sampled targets other than §4.10 were not opened, since none lies in changed or affected text.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone reports the pull request's other roadmap folders (KatoEulerSystems, LocalExplicitReciprocity and the rest) as changes outside the folder that are not supplier additions; they are this pull request's own roadmaps, each with its own review.

## Source issues

- none

## For the human reviewers

- none
