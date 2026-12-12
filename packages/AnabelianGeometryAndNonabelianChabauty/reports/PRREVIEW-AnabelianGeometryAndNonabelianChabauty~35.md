# Review of AnabelianGeometryAndNonabelianChabauty (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `a918dfc`. All of them reached the branch by the merge of main: seven `*Needs:*` lines of §§1.7, 1.9, 2.0 and 3.11 now cite SchemeAndStackFoundations and EtaleCohomologyFoundations by the ids their headings carry. Every new id resolves to a heading with the cited subject, and the pull request's own change to this folder is still §2.0a, its two references and the repaired sentences (35 insertions, 6 deletions against the merge base), as accepted before. Accepted: no finding, no small correction, one format note carried over in untouched text; the points left to the human reviewers are those of the previous report.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

Line 6724 of `README.md` has the code spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`", and line 9056 has "`subgroup H¹_g`". Moving "subgroup" and "at" outside the backticks fixes them.

## Previous findings

The previous report (of `a918dfc`) had no findings and no small corrections.

- Earlier N01 (code spans) — not repaired: the two lines are unchanged (still lines 6724 and 9056). N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| SchemeAndStackFoundations §0.9, spreading out, as cited by §2.0 (Tate-module comparison for the generalized Jacobian) | `S = Spec ℤ` with an elliptic curve over ℚ of conductor N; `S = Spec k`; the pointed pair `(ℙ¹,{0,∞})` over a finitely generated field | Smooth proper model over `ℤ[1/N]`, none over ℤ for N>1: a dense open is needed and is what §0.9 gives. Field: `U = S`. Pair: model over a dense open of a finite-type ℤ-algebra | §0.9 states the model over a dense open with the property kept; covers the use |
| SchemeAndStackFoundations §2.11 (Artin–Schreier), as cited by §1.9 (characteristic-p curve cohomology) and its Check on `F − 1` | `V = 0`; `V = k`, `F = 0`; `F(a) = a^p` on k algebraically closed; `k = F_p` | 0→0 surjective. `−id`: kernel 0. `a^p − a`: kernel `F_p`, surjective. On `F_p`: `a^p − a = 0` for all a, image 0, not surjective | Check true; algebraic closedness needed, as it says |
| Renumbered citations (lines 3935, 4037, 4105, 4422, 4438, 4468, 6408) | old labels at `a918dfc` against the headings at this head | SF.0, SF.2, SF.3 → Layers 0, 2, 3 (same layers, lines 107, 4452, 6555); "SF.3 (spreading out)" → §0.9 (line 767); F.4–F.6 → F.4.0–F.4.6, F.5, F.6; F.0–F.4 → the fifteen ids of those layers | Every new id is a heading; no subject changed |

The rows for untouched statements stand as in the previous review, of `a918dfc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 (generalized Jacobian of a reduced boundary) | SchemeAndStackFoundations Layers 2–3 | yes, lines 4452, 6555 | yes | fppf sheaves and cohomology (§§2.9, 2.9a), divisor classes, Picard groupoids, torsors and stacks (§§3.4–3.7) |
| §1.9 (characteristic-p curve cohomology) | SchemeAndStackFoundations §§0.23a, 2.11 and Layer 3 | yes, lines 2087, 5230, 6555 | yes | étale topological invariance; Artin–Schreier; coherent cohomology of curves (§§3.1, 3.3) |
| §1.9 (smooth curves of affine or positive-genus type) | SchemeAndStackFoundations Layers 0, 3 and §4.9 | yes, lines 107, 6555, 7563 | yes | normal schemes (§0.30); curves affine or projective (§3.1); formal functions and Stein factorisation (§4.9) |
| §2.0 (linear geometric period comparisons) | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6 | yes, lines 1296–1765, 1921, 2003 | yes | lattices and adic realization, duality, purity and Gysin maps |
| §2.0 (linear geometric period comparisons) | SchemeAndStackFoundations Layer 2 | yes, line 4452 | yes | sites and scheme cohomology |
| §2.0 (Tate-module comparison for the generalized Jacobian) | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6 | yes, lines 129–569, 785, 858–1156, 1000, 1059, 1296–1765 | yes | finite covers and the fundamental groupoid, topological invariance, base change, finiteness, adic limits; §F.2.5a, which this pull request adds, lies inside the cited run and is not used |
| §2.0 (Tate-module comparison for the generalized Jacobian) | SchemeAndStackFoundations §0.9 | yes, line 767 | yes | spreading out of a finitely presented scheme with its properties over a dense open; the earlier "SF.3 (spreading out)", which named the layer of curves, now names the section that states it |
| §2.0 (infinitesimal de Rham period model) | SchemeAndStackFoundations Layer 2 | yes, line 4452 | yes | sites and scheme cohomology; the line's other citations are unchanged |
| §3.11 (smooth pro-varieties and hyperbolic pro-curves) | SchemeAndStackFoundations Layers 0–2 | yes, lines 107, 2681, 4452 | yes | limits of schemes and descent of finitely presented schemes and morphisms (§0.9); finite étale covers through Layers 1–2 |
| §1.7 (generalized Jacobian of a reduced boundary) | AbelianSchemesAndArithmeticModuli §A3.2 | yes, line 1167 | yes | line unchanged but for the SchemeAndStackFoundations ids; §A3.2 states `[n]` finite locally free of rank `n^{2g}` and `A[n]` finite étale where n is invertible |
| §1.7 (generalized Jacobian of a reduced boundary) | AlgebraicModuliForArithmeticGeometry §§7.3–7.6 | yes, lines 8888, 9034, 9089, 9237 | yes | Picard stacks (§7.3), Picard sheafification and section rigidifications (§§7.6, 7.6.1, 7.6.1a); headings resolved, citation unchanged |
| §1.7 (generalized Jacobian of a reduced boundary) | ReductiveGroups Layer 4 | yes, line 2284 | yes | the layer of Jordan decomposition, diagonalizable groups and tori; citation unchanged |
| §1.7 (generalized Jacobian of a reduced boundary) | ReductiveGroupsPartII §RG2.0a | yes, line 630 | yes | restriction of scalars of affine schemes along a finite locally free map, with RG2.0a.2 for group schemes: the affine case is what the torus part of `J_D` uses; citation unchanged |
| §1.9 (characteristic-p curve cohomology) | EtaleCohomologyFoundations §F.0.4 | yes, line 423 | yes | étale topological invariance, used for the radicial transport; citation unchanged |
| §1.9 (smooth curves of affine or positive-genus type) | EtaleCohomologyFoundations §F.0.4 | yes, line 423 | yes | same section, for the passage from k_s to k̄; citation unchanged |
| §1.9 (smooth curves of affine or positive-genus type) | AlgebraicCurves Layers 0 and 12 | yes, lines 141, 2082 | yes | constant fields and places (Layer 0); the dictionary between function fields and curves (Layer 12); citation unchanged |
| §2.0 (linear periods and word coordinates) | PadicPeriodRings §§1.7–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, lines 227–261, 421–460, 511–649, 683–707, 720–825 | yes | all nineteen headings present with the cited subjects (Tate cohomology, `B_dR`, crystalline and semistable rings, invariant modules, the fundamental exact sequence); line untouched |
| §2.0 (linear periods and word coordinates) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1, R07.3.0–R07.3.3 | yes, lines 1149, 4155–4317 | yes | finite-coefficient period functors; filtered `(φ,N)`-modules and weak admissibility; line untouched |
| §2.0 (linear geometric period comparisons) | CrystallineCohomology §§CR.2.3, CR.3.2–CR.3.4, CR.3:duality.1, Layers CR.5–CR.6 | yes, lines 2487, 2765–3121, 7231, 8803, 10370 | yes | formal comparison, base change, products, Frobenius, trace and Gysin, log crystalline and Hyodo–Kato layers; citation unchanged |
| §2.0 (Tate-module comparison for the generalized Jacobian) | ComplexComparisonPartII §§C6.2–C6.3 | yes, lines 4712, 4755 | yes | Riemann existence and the finite-level Artin comparison; citation unchanged |
| §2.0 (Tate-module comparison for the generalized Jacobian) | AbelianSchemesAndArithmeticModuli §A4.4 | yes, line 1702 | yes | part (2): `Hom(A[ℓ^r](k), ℤ/ℓ^r) ≅ H¹_et(A, ℤ/ℓ^r)` over an algebraically closed field, the case `D = ∅` of the comparison; citation unchanged |
| §2.0 (filtered de Rham comparison for the generalized Jacobian) | ComplexComparisonPartII §§C5.1, C5.5, C5.7 | yes, lines 2257, 3881, 4331 | yes | ordinary comparison, logarithmic structures, curves and the proper logarithmic comparison; line untouched |
| §2.0 (infinitesimal de Rham period model) | PadicPeriodRings §§3.1–3.3, 5.1–5.6 | yes, lines 421–460, 511–649 | yes | citation unchanged |
| §2.0 (infinitesimal de Rham period model) | CrystallineCohomology §CR.5.4 | yes, line 9403 | yes | log Poincaré lemma and log crystalline cohomology; citation unchanged |
| §2.0 (infinitesimal de Rham period model) | DerivedModuleAlgebra §§1.2–1.6 | yes, lines 1980–2204 | yes | derived completeness, the completion reflector, Koszul towers, quotient towers; citation unchanged |
| §3.11 (higher-dimensional source reduction) | ComplexComparisonPartII §C6.2 | yes, line 4712 | yes | Riemann existence; line untouched |
| §3.11 (higher-dimensional source reduction) | JacobianChallenge Layers D–F | yes, lines 586, 900, 1081 | yes | relative Picard functor and Jacobian, abelian varieties, Abel–Jacobi; line untouched |

- Changed passages: seven `*Needs:*` lines, each changed only in how it writes a supplier's ids. All seven are main's text at the merge base `2c00ae5`; the folder's diff against `origin/main` is 35 insertions and 6 deletions, the same change as at `a918dfc`. `Suggested.lean` has no diff.
- Seeded sample: none of the fifteen targets lies in the changed passages (they are in §§1.7, 1.9, 2.0 and 3.11); the fifteen stand as previously reviewed. No source locator is added or changed.
- Cross-roadmap citations resolved: 27 rows above, each at the supplier's README in this head. The first 9 are the citations the diff rewrites; the other 18 are the unchanged citations of the same four sections (§§1.7, 1.9, 2.0, 3.11), resolved to their headings, with §A3.2, §A4.4 and Layer RG2.0a read. Five of the suppliers are also changed by this pull request (EtaleCohomologyFoundations, AlgebraicModuliForArithmeticGeometry, ReductiveGroups, ReductiveGroupsPartII, ComplexComparisonPartII); every cited heading is present in them at this head.
- Merge base against head: all 8 layers present with their titles; nothing removed or renumbered; 3 headings added (§2.0a and its two references), as before.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8). The three elaborated types are those of the previous review: no binder lost, nothing changed.
- Open pull requests: the heads of #4628 and #4629 conflict with this README, and each conflicts with it on `origin/main` as well (they rewrite the same seven lines differently): the conflict is with main's text, not with this pull request's change, so no remark. No id this README cites is dropped by an open pull request.
- Pull request text: its one statement about this roadmap (BaseChangeAndGaloisRepresentationsForUnitaryGroups gains it as a supplier through §2.0a) is true of the head; the seven renumbered lines are main's and need no mention. Its counts over the whole pull request were not recounted.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology, EffectiveDiophantineMethods (main, closest by vocabulary; the open list names only the first, at five heads); the list by results is empty. The change moves no object between roadmaps; nothing shared.

Source independence: changed passages only: seven `*Needs:*` lines of supplier ids; none carries a source locator or prose of a source, so 0 passages stood beside a source. Largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review). No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999); §2.0a is Radford's 1979 theorem as stated by Hoffman (2000). Rests on the README and the sources read.

## Not verifiable

- Radford 1979 (Journal of Algebra 58): paywalled; the theorem was read in Hoffman's statement of it (Theorem 2.2) only, in an earlier review.

## Source issues

- none

## For the human reviewers

- §2.0a (Lyndon words, Radford's theorem) is used by no other section of this roadmap; it is the general statement that BaseChangeAndGaloisRepresentationsForUnitaryGroups 13.0a cites. The open roadmap CombinatoricsOfWords (Layer 2.1) also defines Lyndon words.
- Radford's 1979 paper, the primary source of §2.0a, is paywalled and was not read; the statement was checked against Hoffman, arXiv:math/9907173v1, Theorem 2.2.
- The decision that the family's published theorems live in the general roadmaps was applied: BaseChangeAndGaloisRepresentationsForUnitaryGroups 13.0a names §2.0a, and §2.0a states the theorem in full.
- The 14 lines changed since the previous review are main's text, brought in by the merge; §2.14 (`README.md` lines 5369–5393), also main's, proves its comparison (b) from §1.3 and cites no published statement for it.
