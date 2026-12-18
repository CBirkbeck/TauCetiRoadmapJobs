# Review of CrystallineCohomology (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 34 lines that changed since `1fc8d0f` found no finding. The changes are two repairs asked for by the previous review (the differentials of a weak formal scheme are now said to be defined by the formula of AdicSpacesPartIV F1.9 applied over A₀; the route of §CR.3.6 now carries main's Stacks citation together with the Hodge-cohomology statement) and main's text, which arrived by merging main (a Tau Ceti declaration cited in place of a PurityOfBranchLocus §0.1, and SchemeAndStackFoundations §§2.18–2.19 in one *Needs:* line); all hold. One small correction, to the description, and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description still says another open pull request rewrites the citation in the route of §CR.3.6; that pull request is on main and its wording is in this head

The description says: "In CrystallineCohomology the route of §CR.3.6 cites the argument of §CR.3.5 (a), valid over every ring. #6636 rewrites that citation; the second to merge keeps one wording." A reader would look for a conflict that no longer exists. At this head the route (lines 3611–3615) cites the Stacks project's Lemma 50.11.4 for the de Rham cohomology of projective space over `Γ(T,O_T)`, which is main's wording after that pull request merged, and this pull request's only change there is the clause after the colon (the Hodge groups H^j(ℙ^r_T,Ω^i)). Text that would be right: "In CrystallineCohomology the route of §CR.3.6 keeps main's citation of Stacks, Lemma 50.11.4, and adds the Hodge-cohomology statement behind it."

## N01 — Two *Needs:* lines still name a layer of SchemeAndStackFoundations where they could name the sections

The *Needs:* line of the trace target now cites SchemeAndStackFoundations §§2.18–2.19. Those of *Proper smooth tests and a crystalline torsion surface* (lines 3289–3290) and of the later target of Layer CR.3:duality (lines 7503–7506) still read "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*: …)", "(*Proper coherent trace*)", "(*Proper coherent Serre duality*)"; these italic titles are not headings of that roadmap, whose statements are in §§2.18–2.20.

## N02 — The Hodge-cohomology clause of the §CR.3.6 route follows a citation of Lemma 50.11.4, and is Lemma 50.11.3

In lines 3613–3615 the clause "H^j(ℙ^r_T,Ω^i) vanishes for i≠j and is free of rank one on the i-th power of the Hodge class" follows the link to Stacks, Lemma 50.11.4 (tag 0FMJ), which states the de Rham groups; the Hodge groups are Lemma 50.11.3 (tag 0FMI), which the proof of 50.11.4 uses and which the README cites with it in §CR.3.5. Adding "Lemma 50.11.3" before the clause would point at the right statement.

## Previous findings

The previous review, of `1fc8d0f`, had no finding. Its other remarks:

- C01 — repaired: the other pull request is on main and main is merged in; the route reads "by the projective-space de Rham calculation over the affine base ring `Γ(T,O_T)` ([Stacks, Lemma 50.11.4] …): H^j(ℙ^r_T,Ω^i) vanishes for i≠j". The description lags: C01 above.
- C02 — repaired: "`Ω¹_(B/A₀) = ⊕_i B dY_i/(dJ)`, defined by the presentation formula of AdicSpacesPartIV F1.9 (*dagger-differentials*) applied over A₀".
- N01 — partly repaired: "SchemeAndStackFoundations §§2.18–2.19 (derived quasi-coherent categories, the proper coherent trace, and the smooth, finite and composition formulas for the upper shriek functor …)" in one line; two lines unchanged, written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.5:log-algebra.4, componentwise branch purity (*Needs:*, line 8306); supplier list (line 474); build guide (line 635) | Tau Ceti `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap` | yes: `TauCeti/AlgebraicGeometry/Morphisms/StalkMap.lean`, a theorem with `[LocallyOfFiniteType f]` | yes: an open neighbourhood on which f is formally unramified exists iff the stalk map is formally unramified | PurityOfBranchLocus has no §0.1 heading; its own table gives this declaration for it |
| CR.5:log-algebra.4 (same line) | PurityOfBranchLocus §§2.1–2.2 | yes: `### 2.1 Purity of the branch locus`, `### 2.2 The global corollary` | yes: pointwise Zariski–Nagata purity; `Scheme.Hom.etale_of_etaleAt_codimOne` in §2.2 | on main |
| CR.5:log-algebra.4 (same line) | SchemeAndStackFoundations §0.30 | yes: `### 0.30 Normal schemes, codimension-one points under finite morphisms, ramification at a point` | yes | unchanged item of a changed line |
| CR.3:duality.1, trace target (*Needs:*, lines 7443–7445) | SchemeAndStackFoundations §§2.18–2.19 | yes: `### 2.18 Derived categories of quasi-coherent complexes`, `### 2.19 The right adjoint of pushforward and the upper shriek functor` | yes: `trace` (the counit `Rf_* a_f K → K`), `upperShriek_smooth`, `pushforwardRightAdjoint_affine_finite`, `(g ∘ f)^! ≅ f^! g^!` | §2.19 is for separated finite-type morphisms of Noetherian schemes, on `D⁺_QCoh`; the use is there |
| CR.3:duality.1 (same line) | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*) | yes: `### E1.3` | yes | unchanged item of a changed line |
| CR.6.4 *Rigid cohomology of smooth strata* (line 11509) | AdicSpacesPartIV F1.9 | yes: `### F1.9 differentials and the overconvergent de Rham complex` | yes, as now worded: the README takes the presentation formula and applies it over A₀ | repair of the previous C02 |
| CR.3.6 (statement, line 3562; *Needs:*, line 3634) | SchemeAndStackFoundations §5.4 (`projectiveBundle`) | yes: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E := relativeProj (gradedSymmetricAlgebra E^∨)` for E locally free, with `O(1)` and the dual-convention comparison | untouched line of the unit whose route changed |
| CR.3.6 (*Needs:*, line 3633) | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: `## Layer E1`, `### E1.4 Tensor, internal Hom, pullback, pushforward and change of coefficients` | yes | untouched line; cited by layer, the content is E1.4 |
| CR.3:duality.1 (untouched *Needs:* lines 7502–7507, 7549, 7643, 7706; prose, lines 7391, 7429, 7493) | SchemeAndStackFoundations Layer 2, by the titles *Coherent Grothendieck duality*, *Proper coherent trace*, *Proper coherent Serre duality*, *D_QCoh of a qcqs scheme is generated by one perfect complex* | layer yes: `## Layer 2: sites and scheme cohomology`; none of the four titles is a heading there | yes, by content: §2.18 (single perfect generator), §2.19 (`trace`, `upperShriek_smooth`, finite and composition formulas), §2.20 (`cm_serre_duality`) | untouched text; the trace target's line, changed at this head, now cites §§2.18–2.19 by number, the other targets of the unit still cite titles |
| CR.3:duality.1 (*Needs:*, line 7641) | SchemeAndStackFoundations §2.7 (`supportedSubsheaf`, `localCohomologySheaf`, `rHZ_adjunction`, `supports_localization_triangle`) | yes: `### 2.7 Cohomology with supports and local cohomology`, all four names | yes | untouched line |
| CR.3:duality.1 (*Needs:*, lines 7639, 7707) | EnhancedDerivedSheaves Layer E1 (*Derived sheaf tensor*) | layer yes; the title is no heading, the content is `### E1.4` | yes | untouched lines |
| CR.3:duality.1 (*Needs:*, line 7501) | DerivedModuleAlgebra §1.3 *The derived completion reflector* | yes: `### 1.3 The derived completion reflector` | yes | untouched line; on main |
| CR.3:duality.1 (*Needs:*, line 7501) | DerivedDeRhamCohomology §1.22 *Valid exchanges of completion and derived operations* | yes: `### 1.22 Valid exchanges of completion and derived operations` | yes | untouched line; on main |
| CR.5:log-algebra.4, tame covers along a normal crossings divisor (route, line 8349; *Needs:*, line 8366) | AbhyankarLemma §§0.1–0.3, 1.1 and 3.3–3.4 | yes: `### 0.1`, `### 0.2`, `### 0.3 Abhyankar's lemma for discrete valuation rings`, `### 1.1 Unramified and tamely ramified covers in codimension one`, `### 3.3 Abhyankar's lemma`, `### 3.4 The normalization` | yes: the DVR statement, the tame-cover predicate, the local structure and the normalization, as the line describes them | untouched line; on main |
| CR.5:log-algebra.4 (route, line 8351; *Needs:*, line 8364) | LocalPurity §§2.1–2.2 | yes: `### 2.1 Purity for regular local rings`, `### 2.2 Spreading out and extension across points where purity holds` | yes | untouched line; on main; the supplier list's entry (line 471) agrees |
| CR.5:log-algebra.4 (statement, line 8284; *Needs:*, line 8365) | PurityOfBranchLocus §2.2 | yes: `### 2.2 The global corollary` | yes: `Scheme.Hom.etale_of_etaleAt_codimOne` | untouched lines; no citation of §0.1 remains in the unit |
| CR.6.4 (lines 11112, 11140, 11152, 11548) | AdicSpacesPartIII Layer R2 (*Generic fibres*; *Specialisation, tubes and rig-points*) | yes: `## Layer R2`, `### R2.3 generic fibres`, `### R2.4 specialisation, tubes and rig-points` | yes | untouched lines |
| CR.6.4 (lines 11119, 11140, 11153, 11197, 11205) | AdicSpacesPartIV Layer R4 (*The étale site on the analytic carriers*) | yes: `## Layer R4: étale and pro-étale sites`, `### R4.1 the étale site on the analytic carriers` | yes | untouched lines |
| CR.6.4 *Rigid cohomology of smooth strata* (lines 11500–11546) | AdicSpacesPartIV F1.5, F1.7, F1.8–F1.10, F1.11, F1.17–F1.18 | yes: `### F1.5 weak completions and algebras of Monsky–Washnitzer type`, `### F1.7`, `### F1.8 the dagger–rigid comparison`, `### F1.9`, `### F1.10 supports, compact support and duality`, `### F1.11 finiteness`, `### F1.17 weak formal schemes`, `### F1.18 dagger generic fibres of weak formal schemes` | yes | untouched but for the F1.9 sentence (the row above) |
| CR.6.4 (*Needs:*, line 11277) | DerivedDeRhamCohomology §PD.6 | yes: `### PD.6 Divided power envelopes` | yes | untouched line |
| CR.6.4 (*Needs:*, lines 11398, 11550) | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*; *Derived sheaf tensor*) and Layer E2 (descent) | yes: `### E1.3 The enhanced derived category`, `### E1.4`, `## Layer E2`, `### E2.6 Hypercovers and descent` | yes | untouched lines |
| CR.6.4 (*Needs:*, lines 11398, 11550) | SchemeAndStackFoundations Layer 2 and Layer 4 (alterations) | yes: `## Layer 2`, `## Layer 4: deformations, formal schemes, models and alterations`, `### 4.16 Alterations`, `### 4.19`, `### 4.20` | yes for Layer 4; the bare `Layer 2` of line 11398 names no section | untouched lines |
| CR.6.4 (ownership sentence, line 11220) | PadicDifferentialEquationsAndRigidCohomology RD.4.42 and RD.4.45 | yes: `### RD.4.42 Proper support on a tube`, `### RD.4.45 Log de Rham complexes with proper support` | not a supplier citation: the sentence names a consumer, and RD.4.45's own *Needs:* cites CrystallineCohomology §CR.6.4 | untouched; no cycle, the edge runs one way |

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.3.6 route, Hodge and de Rham cohomology of `ℙ^r_T` | r=0; r=1; T=Spec A, any ring | r=0: `H^0(O)=A`. r=1: `H^0(O)=A`, `H^1(Ω¹)=A`, `H^1(O)=H^0(Ω¹)=0`, so de Rham is A in degrees 0, 2 and 0 in degree 1 / Stacks 50.11.3 and 50.11.4: same, any ring A | holds |
| Stalk form of unramifiedness, as the supplier list states it | identity of X; `Spec k[ε]/(ε²) → Spec k` | identity: stalk map an isomorphism, formally unramified, and unramified. Dual numbers: `Ω = k[ε]dε/(2ε dε) ≠ 0`, neither side holds / declaration: iff under `LocallyOfFiniteType` | holds; README has the finite-type hypothesis |
| `Ω¹_(B/A₀) = ⊕ B dY_i/(dJ)` | J=0, one variable; J=(Y) | J=0: free of rank one on dY. J=(Y): B=A₀, quotient by dY gives 0 / F1.9's formula over A₀: same | holds |
| Upper shriek formulas cited for the trace | `ℙ¹_k → Spec k` | smooth formula: `f^! k = Ω¹[1] = O(−2)[1]` / §2.19's own Check: `O(−2)[1]` | holds |

The rows for the other statements stand as in the previous review, of `1fc8d0f`.

- Change since `1fc8d0f`: `README.md` only, 17 insertions and 17 deletions in six hunks. Against main the folder differs by 102 insertions and 4 deletions: §CR.7.4 with its list lines (unchanged since the earlier reviews), the Hodge clause of the §CR.3.6 route, and the F1.9 wording. The other four hunks are main's text. No layer added, removed or retitled; no Lean declaration changed.
- Library declarations opened (1): `AlgebraicGeometry.Scheme.Hom.unramifiedAt_iff_stalkMap`, `TauCeti/AlgebraicGeometry/Morphisms/StalkMap.lean`, at the pin.
- Supplier sections opened (4): PurityOfBranchLocus §§2.1–2.2 and its ownership table; SchemeAndStackFoundations §2.19 read, headings of §§0.30, 2.18, 2.20 confirmed; headings of EnhancedDerivedSheaves E1.3 and AdicSpacesPartIV F1.9 confirmed. For the untouched citations of the four units the change touches (CR.3.6, CR.3:duality.1, CR.5:log-algebra.4, CR.6.4), the cited headings and named declarations were confirmed on main in ten roadmaps: SchemeAndStackFoundations, EnhancedDerivedSheaves, DerivedModuleAlgebra, DerivedDeRhamCohomology, AbhyankarLemma, LocalPurity, PurityOfBranchLocus, AdicSpacesPartIII, AdicSpacesPartIV, PadicDifferentialEquationsAndRigidCohomology.
- Source locators checked (2): Stacks, Lemma 50.11.4 (tag 0FMJ) and Lemma 50.11.3 (tag 0FMI), read on the Stacks project's pages. Of the 15 seeded sample targets none lies in the changed passages.
- Pull request text against this head: the list of new units has "CrystallineCohomology: §CR.7.4"; "*Rigid cohomology of smooth strata* applies AdicSpacesPartIV F1.9 over A₀" holds; the shared-folders line names the one other open pull request that changes this folder, and the two heads merge cleanly; "Every cited roadmap is on main" holds for this folder; the sentence on §CR.3.6 is C01.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id dropped or defined only by an open revision; no conflicting head.
- Supplier order: `depcheck: 41 roadmaps, 139 edges, 0 problem(s)`; no upward or cyclic edge; no supplier gap declared.
- Automatic checks: all passed (the bare `import Mathlib` is a note). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged since `1fc8d0f`, signatures as before. Files outside the folder (diff against the merge base): each a `README.md` or `Suggested.lean` of a roadmap folder the pull request names as its own.

Source independence: changed passages only; 1 passage (the Hodge clause of the §CR.3.6 route) compared with 1 source (Stacks, Lemmas 50.11.3–50.11.4), none shared beyond the formula; largest share and contents as in the earlier reviews; no layer added, removed or reordered.

Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Illusie, Ann. Sci. ÉNS (4) 12 (1979), Hyodo–Kato, Astérisque 223 (1994), Gros, Mém. SMF 21 (1985) (Numdam identifiers), Ekedahl, Ark. Mat. 22 (1984) (text read). No cited author matches the pull request's author; this change adds no target; Tau Ceti already has Dieudonné complexes.

## Not verifiable

- Whether (a) of *Proper smooth tests and a crystalline torsion surface* is proved from the Stacks lemmas alone, as "also used in (a)" suggests: the target cites Lemmas 50.11.3 and 50.11.4; its route was not re-read in this re-review.
- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).

Automatic checks set aside as false positives: none failed at this head.

## Source issues

- none

## For the human reviewers

- none
