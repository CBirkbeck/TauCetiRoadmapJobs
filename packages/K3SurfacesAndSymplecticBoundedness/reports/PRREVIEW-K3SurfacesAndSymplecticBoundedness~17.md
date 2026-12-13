# Review of K3SurfacesAndSymplecticBoundedness (pull request #5319 at b85e5fc)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 24 lines changed since `35182ab`. The change is the merge of `main`, which rewrote the supplier citations in twelve *Needs:* lines from layer labels to layer headings (K3Surfaces K0, K1, K2 to Layers 0, 1, 2; NilpotentOrbits N8 to Layer 8; MorseNovikov N6 to Layer 6); each rewritten citation resolves to the same layer, with the content the section uses, and no statement changed. There are no findings and no small corrections; two format notes, neither blocking. Nothing is left for a human to decide.

## N01 — Lines of a text extraction stand beside the printed locators

Not repaired from the previous reports (these passages did not change): the SporadicOrders contract (line 1434) still has "mukai (0.2), lines 59–63" and "mukai line 756", §6.10 (line 919) "mukai lines 70, 76, 102; huybrechts lines 12268–12283", and §6.11 (line 933) "dolgachev-keum lines 785, 862, 1566". They resolve only in one extraction of each text; the printed locators beside them suffice.

## N02 — The same supplier layers are now cited in two styles

The twelve rewritten *Needs:* lines say "K3Surfaces Layer 0", "Layers 1–2", "NilpotentOrbits Layer 8", "MorseNovikov Layer 6", while the routes of the same sections and the supplier contracts keep "K0", "K1–K2", "N8", "N6" (for example the route of §1.4, line 112, and the contracts at lines 1250, 1372 and 1412). Both resolve, since the suppliers use the short labels in their own text; one style throughout would be easier to search.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `35182ab`) had no findings and no small corrections. Its format note N01 is not repaired and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.4 Hodge numbers and integral crystalline modules (its *Needs:* line now cites K3Surfaces Layer 0 and Layer 1) | c₂ from Noether; RR for Ω¹; universal coefficients at i=1,2,3 | 12χ(O)=12·2=24; χ(Ω¹)=−20 so h¹¹=20 with h⁰(Ω¹)=h²(Ω¹)=0; Σh^{p,q}=1+20+1=22=b₂; e=1−0+22−0+1=24=c₂. Layer 0 §0.1 holds the Noether count, Layer 1 the Hodge comparison. | Consistent; citation resolves | none |
| §6.1a Cyclic quotient arithmetic (now cites NilpotentOrbits Layer 8, MorseNovikov Layer 6) | the three excluded lattices | 2A₁₀: rank 20, det 11²=121. A₁₃⊕A₆⊕A₁: rank 20, det 14·7·2=196=14². A₁₄⊕A₄⊕A₂: rank 20, det 15·5·3=225=15². Layer 8 §8.2 has the exceptional lattices; Layer 6 §6.4 the Lefschetz formula. | True as stated; citations resolve | none |
| §6.7d The involution pencil input (now cites K3Surfaces Layers 1–2) | trace of a symplectic involution on H² | 8 fixed points: 8=2+tr, tr=6; anti-invariant dimension (22−6)/2=8; with an invariant ample class ρ≥9. Layer 1 §1.1 has the exponential-sequence Picard classes, Layer 2 §2.1 the integral cup lattice. | True as stated; citation resolves | none |
| The twelve changed lines against `main` | each added line searched in the README of `main` | 12 of 12 added lines are lines of `main`'s README verbatim; the diff of this README against the merge base has the same nine hunks as before (lines 23, 60, 74, 460, 919, 933, 951, 1241, 1427). | The change is `main`'s text only | none |
| Description: "#4628, on `main` and merged into this branch, rewrote twelve lines of its layers, none of them a line this pull request changes" | the twelve lines against this pull request's hunks | Rewritten lines: 114, 226, 240, 308, 397, 664, 684, 699, 803, 845, 891, 908. This pull request's hunks: 23, 60, 74–80, 460, 919–951, 1241, 1427–1434. No line in common. | True | none |

The rows for untouched statements stand as in the previous review, of `35182ab`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 | K3Surfaces Layer 0 | yes, "Layer 0: Algebraic surfaces and the early differential theorem" | yes | §0.1 has the canonical line, contraction, χ(O)=2, c₂=24; formerly "K0" |
| §1.4 | SchemeAndStackFoundations §2.20 | yes, "2.20 Relative dualising complexes and modules, Serre duality, curve comparison" | yes | Serre duality for h²; unchanged item |
| §1.4 | SchemeAndStackFoundations §5.8 | yes, "5.8 Grothendieck–Riemann–Roch and Hirzebruch–Riemann–Roch" | yes | Riemann–Roch input; unchanged item |
| §1.4 | SchemeAndStackFoundations §5.9 | yes, "5.9 Surfaces: the relative intersection pairing …" | yes | the surface pairing L²; unchanged item |
| §1.4 | SchemeAndStackFoundations §5.10 | yes, "5.10 Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equivalence, Hodge index" | yes | 2χ(L)=4+L² is surface RR with χ(O)=2, K=0; unchanged item |
| §1.4 | JacobianChallenge Layer C | yes, "Layer C: relative coherent cohomology and base change" | yes | flat base change of coherent cohomology; unchanged item |
| §2.3 | K3Surfaces K0.A and Layer 1 | yes, "0.2 Algebraic absence of vector fields in characteristic p>2 (K0.A)" and Layer 1 | yes | Hodge/Serre comparison in Layer 1; "Layer 1" formerly "K1" |
| §2.3 | ComplexKahlerGeometry K6.1 | yes, "6.3 Compact Kähler Hodge theory (K6.1)" | yes | Hodge decomposition and symmetry; unchanged item |
| §2.3 | ComplexComparisonPartII C−1.1, C1.9, C5.1 | yes, "C-1.1 Analytic local models and scheme analytification", "C1.9 Projective and proper coherent GAGA", "C5.1 The ordinary comparison" | yes | analytification, coherent GAGA, de Rham comparison; unchanged; the heading writes "C-1.1" with a hyphen |
| §2.3 | SchemeAndStackFoundations §0.9 | yes, "0.9 Limits of schemes, Noetherian approximation and spreading out" | yes | spreading out to a finitely generated field; unchanged item |
| §2.4 | K3Surfaces Layer 0 and Layer 1 | yes | yes | Noether count c₂=24 in §0.1, Hodge comparison in Layer 1; formerly "K0 and K1" |
| §2.4 | SchemeAndStackFoundations §5.8, §5.10 | yes, as for §1.4 | yes | RR for Ω¹ gives χ(Ω¹)=−20; unchanged items |
| §2.4 | CrystallineCohomology CR.2.3, CR.3.2 | yes, "CR.2.3 Smooth lifts and the formal comparison", "CR.3.2 Base change and perfectness" | yes | CR.3.2 holds the named unit "Proper smooth crystalline perfectness and reductions"; unchanged items |
| §3.1 | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | §2.1 has the integral cup lattice; formerly "K1–K2" |
| §3.1 | EtaleCohomologyFoundations F.0.3, F.2.1, F.2.2, F.4.2, F.4.4, F.4.6, F.5, §0.9, F.6 | yes: Tate twists; proper and smooth base change; finite-level limits; integral finiteness; continuous actions; duality; "0.9 Algebraic cycle classes and the projective bundle formula"; "F.6 Smooth purity, Gysin maps and cycle classes" | yes | §0.9 has the Kummer first Chern class, F.6 self-intersection; unchanged items |
| §3.1 | ComplexComparisonPartII C5.4, C6.3, C6.6 | yes, "C5.4 Integration over analytic cycles and the Chern normalisation", "C6.3 Finite-level Artin comparison …", "C6.6 Integral and rational Artin comparison" | yes | unchanged items |
| §3.1 | SchemeAndStackFoundations §0.9 | yes | yes | finite-presentation descent; unchanged item |
| §4.4 | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | (1,1) image of c₁; formerly "K1–K2" |
| §4.4 | EtaleCohomologyFoundations §0.9, F.6 | yes | yes | Kummer classes at finite level; unchanged items |
| §4.4 | SchemeAndStackFoundations §2.11, §0.9 | yes, "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward" and §0.9 | yes | Kummer injection Pic/ℓⁿ→H²(µ_ℓⁿ); spreading out; unchanged items |
| §6.1 | NilpotentOrbits Layer 8 | yes, "Layer 8: ADE surfaces and exceptional intersection lattices" | yes | §8.2 explicit resolutions and the exceptional lattice; formerly "N8" |
| §6.1 | McKaySkewGroup Layer 0 and §§7.1–7.3 | yes, "Layer 0: finite subgroups of SU(2) and SL₂(ℂ)", "7.1 The quotient and its conjugation maps", "7.2 Invariant presentations", "7.3 The minimal resolution" | yes | complex case only; the tame positive-characteristic case is the deferred contract (D01); unchanged items |
| §6.1 | NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.7–4.8, 4.17 | yes, "2.1 genus-one fibration", "4.7 generic Picard restriction with vertical kernel", "4.8 geometric Shioda–Tate generation", "4.17 global regular minimal Jacobian fibration" | yes | unchanged items |
| §6.1 | IntegralLattices Layer 5 | yes, "Layer 5: discriminant forms and Nikulin's theory" | yes | discriminants of primitive sublattices and complements; unchanged item |
| §6.1a | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | formerly "K1–K2" |
| §6.1a | NilpotentOrbits Layer 8 | yes | yes | ranks and determinants of the A_n lattices; formerly "N8" |
| §6.1a | MorseNovikov Layer 6 | yes, "Layer 6: Dynamical torsion, bifurcations and geometric calculations" | yes | §6.4 there constructs the Lefschetz fixed-point formula; formerly "N6" |
| §6.1a | McKaySkewGroup §§7.2–7.3 | yes | yes | as for §6.1; unchanged item |
| §6.1a | IntegralLattices Layer 1 | yes, "Layer 1: finite quadratic forms, the Gauss-sum invariant, and signature mod 8" | yes | finite quadratic forms of the root lattices; unchanged item |
| §6.2 | MorseNovikov Layer 6 | yes | yes | as for §6.1a; formerly "N6" |
| §6.2 | EtaleCohomologyFoundations F.6 | yes | yes | cycle classes for the trace count; unchanged item |
| §6.5 | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | Hodge comparison; formerly "K1–K2" |
| §6.5 | SchemeAndStackFoundations §2.15 | yes, "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre" | yes | Hochschild–Serre for the finite étale quotient; unchanged item |
| §6.5 | EtaleCohomologyFoundations F.4.2–F.4.6 | yes, F.4.2, F.4.3, F.4.4, F.4.5, F.4.6 all present | yes | integral freeness and rational realization; unchanged items |
| §6.7d | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | §1.1 exponential sequence, §2.1 cup lattice; formerly "K1–K2" |
| §6.7d | SchemeAndStackFoundations §§4.1–4.6 and §4.10 | yes, "4.1 Thickenings, formally smooth and étale morphisms, the lifting criterion, torsors of lifts" through "4.6 Deformations of algebras, smooth schemes, line bundles and nodes", and "4.10 Grothendieck's existence theorem and algebraization" | yes | §4.10 lifts a compatible family of morphisms of levels to a unique morphism (X proper, Y separated, locally of finite type), which covers the involutions g_n and, with full faithfulness for coherent modules, the line isomorphisms; the equivariant part is the deferred contract (D01); unchanged item |
| §6.7d | AdicSpacesPartIII F0.6, F0.8, R2.9 smooth-formal-scheme, R2.1 adic-local-flatness-criterion | yes, "F0.6 coherent formal modules; closed formal subschemes", "F0.8 morphisms and algebraization (formal GAGA)", "R2.9 Conrad's `FS_C`, smooth formal schemes, étale sites, Frobenius lifts and residue discs", "R2.1 algebras topologically of finite presentation"; both named units stand in the sections cited | yes | F0.8 algebraizes a proper formal scheme over an adic Noetherian ring with a line ample modulo I and gives an ample line on the result; a complete DVR finite over W(k) with I=(π) is covered; unchanged item |
| §6.7d | CrystallineCohomology CR.7.3 | yes, "CR.7.3 Relative crystalline cohomology and the Gauss–Manin connection" | yes | the relative connection only; its derivative on c₁ is the deferred contract (D01); unchanged item |
| §6.8a | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | same; formerly "K1–K2" |
| §6.8a | CrystallineCohomology CR.2.3, CR.3.2–CR.3.3, CR.3:duality.1, CR.4.7 | yes, also "CR.3.3 Products, Chern classes and the Leray spectral sequence", "CR.3:duality.1 The trace, duality and Gysin maps", "CR.4.7 The crystalline comparison, Frobenius, slopes and the Nygaard filtration" | yes | unchanged items |
| §6.8a | SchemeAndStackFoundations §§2.19–2.21 | yes, "2.19 The right adjoint of pushforward and the upper shriek functor", 2.20, "2.21 Dualising complexes" | yes | coherent duality for the quotient; unchanged items |
| §6.9 | K3Surfaces Layers 1–2 | yes, "Layer 1: Analytic comparison, positivity and surface foundations", "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes | same; formerly "K1–K2" |
| §6.9 | EtaleCohomologyFoundations F.6 | yes | yes | unchanged item |
| §6.9 | CrystallineCohomology CR.2.3, CR.3.2–CR.3.3, CR.3:duality.1, CR.4.7, CR.7.3 | yes, also "CR.7.3 Relative crystalline cohomology and the Gauss–Manin connection" | yes | unchanged items |

Only the K3Surfaces, NilpotentOrbits and MorseNovikov items changed; every other item of these twelve *Needs:* lines is unchanged character for character and was resolved again on `main`. The contract tokens in these lines (for instance the Oda interface in §2.3) cite no section and are the deferred D01.

- Seeded sample: of the fifteen sampled sections, §§2.3, 6.1 and 6.5 lie in changed lines, and there only a supplier label in the *Needs:* line changed; no source locator was added or changed, so none was due against a source text.
- Library declarations opened at the pin: none due (no Lean statement and no library name changed); `Suggested.lean` is byte-identical to the file read at `35182ab`.
- Cross-roadmap citations resolved: 44 rows above for the 12 changed sections, across 13 supplier roadmaps on `main`; of these, 15 items were rewritten (to K3Surfaces Layers 0, 1, 2, NilpotentOrbits Layer 8, MorseNovikov Layer 6); SporadicOrders §1.3 still present and unchanged since `35182ab`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else (no `set_option`, no sorried data).
- Dependency check output: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; notes only on the bare `import Mathlib` (not raised) and the twenty inherited gap declarations (D01).
- Changes outside the folder: none beyond the nine folders named as the pull request's own (the diff against the merge base, those folders and this one excluded, is empty; the other files in the change since `35182ab` are `main`'s, brought in by the merge).
- Record and description: 8 layers at the merge base, 8 at the head, none removed or retitled; one heading added ("From TauCetiRoadmap.SporadicOrders"); 3 Lean declarations dropped and 2 added, as the description says; no sentence of the description about this roadmap is contradicted by the head.

Overlap check: read K3Surfaces, EllipticSurfacesAndUniruledness, EnriquesSurfaces (main); the change adds no object; the M₂₃ stabilizer is owned by SporadicOrders §1.3, the M₂₄ model, `IsK3`, `differentialForms` and `symplecticAut` by Tau Ceti; nothing shared. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; the twelve changed lines are *Needs:* lines of supplier labels with no prose, so 0 passages were due for comparison with a source and none is shared; largest share huybrechts, as on main; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 state the bounds on finite symplectic groups of K3 surfaces of Mukai (1988) in characteristic zero and Dolgachev–Keum (2004) in positive characteristic, with Keum (2012) on orders of automorphisms; Layers 7–8 follow the polarized moduli of Rizov (2005). Rests on the README Summary and References and on mukai (0.3), dolgachev-keum Theorem 4.7.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
