# Review of AutomorphicLFunctionsAndLocalFactors (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `61d121e`: accepted, with no finding, no small correction and one format note, which does not block. The change is `main`'s own text, brought in by the merge: eleven citations of AdelicAlgebraicGroups and EtaleCohomologyFoundations are rewritten to ids that those roadmaps' headings carry, and every rewritten citation resolves and states what is used. Left for a human: the paywalled sources, as before.

## N01 — The id AL.3.9.7 is added by two open pull requests with different subjects

This pull request adds `AL.3.9.7 The local converse theorem for GL(n)`; the open pull request that closes the supplier gaps of the automorphic roadmaps adds `AL.3.9.7 The Rankin–Selberg analytic card` to the same layer. The second to merge renumbers its addition and its citations.

## Previous findings

The previous review, of `61d121e`, had no finding and no small correction; there is no R-numbered point to account for. Its one format note (N01, the id AL.3.9.7 added twice) still holds and is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Seeded sample: Check for the theta-Mellin formula (AL.3.5.1, untouched) | point mass, n=2, `|det g|=3`, θ₀=5, `|a|=2`, η=1, s=1 | `3¹·5·2^(2·1)=60`; without n in the exponent `3·5·2¹=30`; CogdellColumbia line 264–268: `|det g|^s`, `|a|^(ns)`, ξ=0 removed, `Re(s)>1`, η unitary; printed p.4 (line 195) | holds |
| AL.2.2.1 (changed citation): `U t_v U` has q+1 right cosets, compared with AdelicAlgebraicGroups §4.5's degree | q=2, `U_v=GL₂(O_v)`; Iwahori level; central g | q+1=3 cosets (lines of 𝔽₂²); §4.5: degree = `[U : U∩gUg⁻¹]`, =1 for central g; Iwahori: q=2, so maximal level needed | agree |
| AL.3.2.1 (changed citation): quotient Haar on `N_m\GL_m` from AdelicAlgebraicGroups Layer 2 | m=1: `N₁` trivial | quotient is `GL₁=F^×` with `d^×x`; Layer 2 §§2.2–2.3 state homogeneous integration and quotient measures for a closed unimodular subgroup | covered |
| AL.3.10.x (changed citations): EtaleCohomologyFoundations list | each of the 27 ids of the list, and F.8 | headings found for F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.8, F.10.1–F.10.5: 28 of 28 | resolve |

The rows of the previous reviews for the untouched statements (AL.3.2.4, AL.3.3.2a, AL.3.3.8a, AL.3.7.1a, AL.3.9.7, and the level comparison of AL.2.2.1) stand as in the previous review, of `61d121e`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.1.1.2 | AnalyticNumberTheoryPartII §5.3j | yes | yes | *Multiplicative measures and local zeta integrals*: `d^×x_v` and `z(f_v,ω_v,s)` at completions of number fields, as the line says |
| AL.1.1.2 | AdelicAlgebraicGroups Layer 0 | yes | yes | *restricted products of Haar measures*: local normalization (§0.1), adeles and ideles (§0.4) |
| AL.2.1.2 | SmoothRepresentationsOfLocalGroups SR.3 | yes | yes | Layer SR.3, *admissible complex representations*: admissibility and matrix coefficients for the zeta integral |
| AL.2.1.2 | AdelicAlgebraicGroups Layer 0 | yes | yes | same layer; Haar normalization for the matrix zeta integral |
| AL.2.2.1 | AdelicAlgebraicGroups Layers 0–1, §§1.5, 4.5, 5.2, 5.5 | yes | yes | §1.5 compact open levels; §4.5 coset degree `[U : U∩gUg⁻¹]`; §5.2 principal levels; §5.5 local factors of congruence levels |
| AL.2.2.1 | LocalFieldsRamification layer 0 | yes | yes | completed roadmap, *complements on the native carriers*: valuation ring and residue field |
| AL.3.2.1 | AdelicAlgebraicGroups Layer 2, §2.2 | yes | yes | *characters, quotient measures and Tamagawa measures*; §2.2 homogeneous integration gives the quotient Haar on `N_m\GL_m` |
| AL.3.10.3 | ArithmeticGaloisRepresentations Layer 3, §§3.1–3.3, 3.5 | yes | yes | Swan conductor (3.1), Artin conductor and integrality (3.2), Weil–Deligne conductors (3.3), induction (3.5); 3.1 covers function fields |
| AL.3.10.3 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | *Global function fields: class-field inputs*: ideles, idele classes, degree, reciprocity map compatible with the local maps |
| AL.3.10.3 | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes | yes | Hecke algebras (SR.1), induction and Jacquet functors (SR.2), admissible representations (SR.3), spherical parameters (SR.4.2) |
| AL.3.10.3 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes | yes | all 27 headings found; étale sheaves, derived operations, base change, compact supports, adic coefficients, Frobenius traces |
| AL.3.10.9 | AlgebraicModuliForArithmeticGeometry layers 2–5 | yes | yes | Layer 2 Hom, Isom and automorphisms (§2.2 automorphisms and bounded quotients), 3 descent, 4 gerbes, 5 rigidification |
| AL.3.10.9 | EtaleCohomologyFoundations, the same list | yes | yes | scheme-chart cohomology and traces |
| AL.3.10.11 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.8 | yes | yes | F.5 duality; F.8 perverse t-structures over a field, for the middle extension |
| AL.3.10.11 | DeligneWeightsAndPurity §§8.11–8.12 | yes | yes | 8.11 weight estimates for the six operations; 8.12 proper direct images of pure complexes are pure |
| AL.3.10.11 | AlgebraicModuliForArithmeticGeometry layers 2–5 | yes | yes | as for AL.3.10.9; rigidification (Layer 5) for the central quotients |
| AL.3.10.12 | SchemeAndStackFoundations layer 2 | yes | yes | *sites and scheme cohomology* |
| AL.3.10.12 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.8, F.10.1–F.10.5 | yes | yes | 28 headings found |
| AL.3.10.12 | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7, §§8.11–8.12 | yes | yes | layers DWP.0, DWP.1, DWP.5, DWP.6, DWP.7 found by those ids; 8.11–8.12 as above |
| AL.3.10.12 | AlgebraicModuliForArithmeticGeometry layers 2–5 | yes | yes | as for AL.3.10.9 |
| AL.3.10.13 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes | yes | as for AL.3.10.3 |
| AL.3.10.13 | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7 | yes | yes | eigenvalue weights, the Weil estimate, Weil coefficients, curve purity, direct images |
| AL.3.10.13 | ArithmeticGaloisRepresentations §5.13 | yes | yes | *Function fields over finite fields*: Chebotarev for finite étale Galois covers and profinite Frobenius density |
| AL.3 Dependencies | SmoothRepresentationsOfLocalGroups SR.0.4, SR.2–SR.5, SR.3a.1 | yes | yes | all headings found |
| AL.3 Dependencies | ArithmeticLocallySymmetricSpaces ALS.F.6–F.7, ALS.5b | yes | yes | automorphic forms and constant terms; algebraic weights; automorphic comparisons |
| AL.3 Dependencies | AdelicAlgebraicGroups §§2.2–2.3 | yes | yes | homogeneous integration and rational quotients |
| AL.3 Dependencies | AlgebraicCurves layers 0, 4, 5, 9, 12 | yes | yes | places, Riemann–Roch, local components, residues, the curve dictionary |
| AL.3 Dependencies | JacobianChallenge A, D–F | yes | yes | Layers A, D, E, F found |
| AL.3 Dependencies | SchemeAndStackFoundations layers 0–3, §0.29 | yes | yes | §0.29 *Scheme Frobenius* |
| AL.3 Dependencies | AlgebraicVectorBundles L0B, L2B | yes | yes | labels resolved by that roadmap's own table in *How to read the build* |
| AL.3 Dependencies | AlgebraicModuliForArithmeticGeometry layers 1–5 | yes | yes | Layer 1 projective parameter spaces, 2–5 as above |
| AL.3 Dependencies | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5; §§0.9–0.11; F.5–F.7 | yes | yes | agrees with the sections' own lines; 0.9 cycle classes, 0.10 purity, 0.11 smooth trace and curve duality, F.7 projective bundles |
| AL.3 Dependencies | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7, §§0.17, 1.7, 1.10, 6.4, 7.15, 10.1–10.3 | yes | yes | all headings found |
| Scope and ownership (changed sentence) | AdelicAlgebraicGroups Layers 0–2 | yes | yes | Layer 0 restricted Haar products, Layer 1 adelic points and topology, Layer 2 quotient measures |
| Scope and ownership (same paragraph) | AnalyticNumberTheoryPartII §§5.3g, 5.3h, 5.3j | yes | yes | self-dual measures and Fourier inversion; adelic Schwartz–Bruhat functions and Poisson summation; multiplicative measures |
| Scope and ownership (same paragraph) | ArithmeticGaloisRepresentations §§2.4–2.7 | yes | yes | Weil–Deligne adapter, local factors, local constants; the two linked sub-headings of §2.7 exist |
| Scope and ownership (same paragraph) | AnalyticNumberTheoryPartI §2.3a | yes | yes | *Hecke continuation and functional equation* |
| Scope and ownership (same paragraph) | ReductiveGroupsPartII RG2.5.2 | yes | yes | *the L-group and its functoriality* |
| Scope and ownership (same paragraph) | IntegralHeckeAndGaloisDeterminants §3a.1 | yes | yes | *GLₙ Hecke polynomials and Frobenius conventions* |

- The 22 changed lines are `main`'s text, brought in by the merge (the tree-wide change that cites sections by the ids their headings carry). Against `main` the folder still changes by 121 insertions and 6 deletions in the README only; 0 headings removed, 5 added; `Suggested.lean` unchanged by the pull request.
- Four further sentences of the README (in AL.3.10, AL.4 and the scope section) still write the range `§§F.0–F.6`; they are identical on `main`, untouched by this pull request, and resolve to the same sections; no remark.
- Source locators checked against the text: 1 (Cogdell, Columbia lectures, §1.1.3, printed p.4).
- Cross-roadmap citations resolved at this head: every citation of another roadmap in the changed sections, 39 rows above (the 11 rewritten citations among them), each opened in the cited roadmap; every supplier is on `main`.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else.
- Automatic checks: all passed. No file outside `TauCetiRoadmap/` differs from the merge base.
- The pull request's text against this head: no sentence about this folder is contradicted; the five added sections fall under "49 existing roadmaps receive 196 sections", and the 22 lines are no change of the pull request against `main`.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, LocalFactorsOfTwistsAndTypes, AdelicAlgebraicGroups; nothing new shared by the changed lines; the number-field levels `K₁(N)` (owner AdelicAlgebraicGroups §§5.2, 5.5), the exponent bound and the local converse theorem (owners AL.3.3.8a and AL.3.9.7) as in the previous review.

Source independence: changed passages only. 1 passage (the sampled Check) compared with 1 source (Cogdell, Columbia lectures), none shared; the changed lines are section ids and add no prose and no source locator; largest share of the added sections' locators Jacquet–Piatetski-Shapiro–Shalika 1983, 10 of 34, not readable (paywalled); no layer added, removed or reordered, so the arrangement was not compared.

Research link: the added AL.3 sections are the local Rankin–Selberg theorems of Jacquet–Piatetski-Shapiro–Shalika (1983), the generic unitary dual of Bernstein (1984) and Tadić (1986), and the local converse theorems of Henniart (1993) and Jacquet–Liu (2018), which Henniart (2002) uses to characterise the local Langlands correspondence for GL(n). Rests on the README's sources and Henniart 2002 §1.9, Jacquet–Liu p.3, read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika, *Rankin–Selberg convolutions* (Amer. J. Math. 1983): paywalled; its locators in AL.3.2.4, AL.3.3.2a and AL.3.3.8a were not read.
- Henniart, *Caractérisation … par les facteurs ε de paires* (Invent. Math. 1993): paywalled; §3 was not read.
- Bernstein, *P-invariant distributions on GL(N)* (LNM 1041, 1984): paywalled; §8.9 was not read.
- Jacquet–Shalika, *On Euler products … I* (Amer. J. Math. 1981): paywalled; Proposition (1.5) and Corollary (2.5) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the added sections' locators, Jacquet–Piatetski-Shapiro–Shalika 1983 (10 of 34), is paywalled. Wording and arrangement were not compared against it, nor against Henniart 1993, Bernstein 1984 or Jacquet–Shalika 1981.
- The two recorded decisions of the human reviewers concern roadmaps under RiemannHypothesisForDirichletLFunctions; neither bears on this folder, which removes nothing.
