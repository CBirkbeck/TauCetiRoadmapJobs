# Review of ArakelovDegreesOnArithmeticGaussianGeometriesPartII (pull request #7271 at 81f0cae)
**Verdict:** accepted

**Summary.** Accepted, with no findings: this is an incremental re-review of the one sentence changed since `c6640fa`, and of the pull request's title and description. The locator of 3.4 now names the file that states the pairing bound, which I confirmed in the source, and the description now names the two suppliers that are neither on main nor in open pull requests; both small corrections of the previous review are repaired, and nothing in the description contradicts the head. Two format notes of the previous review are not applied and are repeated; they do not block. The three points for the human reviewers stand as before.

## N01 — "The grid lemma" already names an unrelated result elsewhere in the repository

Raised in the two previous reviews; the heading of 1.1 is unchanged. On main, SubspaceTheorem and NilpotentLieHeightsAndFiltrations use "grid lemma" for the block grid lemma of DiophantineApproximationAndTranscendence §2.6, on vanishing of polynomials, so a search of the repository for 1.1 lands on those first. A distinguishing name would help, for instance "the dyadic grid inequality".

## N02 — The locator of 6.2 omits the file that states the grid form with its constant

Raised in the previous review; the paragraph closing 6.2 (line 735) is unchanged. It cites MDD/WordSupInfLeAssocOfLe.lean for the grid form and MDD/MulLeLog.lean for the constant 24; the statement as 6.2(a) writes it, with 24·R·log(2R/δ)·e, is in MDD/DivRightStep.lean. Adding that file would let a reader find it in one step.

## Previous findings

The review of `c6640fa` had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: line 553 now reads "(AAC26, FH/MvPolynomialLog.lean for (a), FH/PsiLeSupp.lean for (b)–(d).)"; the file states (b), (c) and (d) (table below), and the repair introduced no new problem.
- C02 — repaired: the description now says "Two suppliers are neither on main nor in an open pull request … ArithmeticGaussianGeometries (§2.1 … used in 2.4, 3.2, 6.1 and 6.2) and RealisationOfMatrixRankFunctionalsPartII (§§4.2 and 5.3, in the route of 8.2)".
- N01 — not repaired: the heading is still "1.1 The grid lemma"; repeated above.
- N02 — not repaired: the locator of 6.2 is unchanged; repeated above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 3.4(c) pairing bound, with its changed locator | trivial change; y = const_c; one class (B = 1, a = Σ_ℓ log ℓ·d(n_ℓ, o_ℓ)) in the source's form | −D(y) ≤ 0, true by 3.1(a); 0 ≤ 0 since b^ℓ = 0 and ‖y°‖ = 0; source bound B·a·‖y°‖ = README bound | holds; stated at AAC26 FH/PsiLeSupp.lean line 62, its first step (line 67) is the README's form | none |
| 3.4(b) equivariance of D_ν, locator | g = 1; trivial change | both sides D_ν(y); D(g·y) = D(y), which is 3.1(b) | holds; AAC26 FH/PsiLeSupp.lean line 36 | none |
| 3.4(d) difference bound, locator | z = shift_c(y); n_ℓ = o_ℓ | 0 ≤ 0 (z° = y°); 0 ≤ 0 (b(o) = 0, d(o, o) = 0) | holds; one-prime form b_y(n) − b_z(n) ≤ d(y°, z°)·d(n, o) at AAC26 FH/PsiLeSupp.lean line 56, class-summed at line 88 | none |

The rows for every other statement stand as in the previous review, of `c6640fa`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes, open head | yes | (D1), (D5) |
| 3.4 | ArithmeticGaussianGeometriesPartII §§5.1 and 5.2 | yes, open head | yes | (A12), (A13); 5.2(a) b^ℓ_(g·z)(g·n) = b^ℓ_z(n) |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes, open head | yes | (a) b_y(o) = 0; (b) ‖y°‖-Lipschitz; (c) with n′ = o |

- Source locators checked against the text: 1 changed locator, 3 statements, in AAC26 FH/PsiLeSupp.lean at commit 91ea0fd (read in full, 135 lines). AAC26 FH/BoundedDegree.lean, read again in full, has no statement on b, D_ν or a centred norm, so dropping it from 3.4 loses nothing; it is still cited, rightly, in 3.2.
- Cross-roadmap citations resolved: the 4 sections on the Needs line of 3.4, at the heads of the suppliers' open pull requests.
- Pull request text against the head: title; summary block; the sentences on suppliers (ArithmeticGaussianGeometries §2.1 is cited in 2.4, 3.2, 6.1 and 6.2; RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3 in 8.2, as said); the comparison-only roadmaps; "the Lean imports none of them" (23 Mathlib modules and one Tau Ceti module); the constants κ ≈ 1.81, log 24, 24·log 24 against 96; "seven of their own" (Downstream consumers). Nothing contradicts the head, and the change since `c6640fa` needs no mention there.
- Lean: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else. The file did not change since `c6640fa`.
- Automatic checks: the dependency check prints `depcheck: 48 roadmaps, 170 edges, 0 problem(s)`; every text scanner and the targeted build pass; nothing changed outside the folder; `metadata.toml` has `core = true`. The section check prints 134 lines, all of one kind (below).
- Overlap check: read ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces; nothing shared. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 1 passage (the locator sentence of 3.4) compared with 1 source, AAC26; none shared (a list of file names). Largest share AAC26, 72 of 72 file locators; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 5–7 are the three filtration-height estimates that AAC26 (Alpöge, Anonymous and Claude, 2026, project 11-abc-roth-subspace-class-groups) proves and combines toward height bounds for filtered binary forms, and Layer 8 is its asymptotic place. This rests on the README (Downstream consumers) and on AAC26 MDD/ScalarColumnImage.lean and LDP/PrimeWeightedDegrees/ArithmeticBox2.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit for AAC26 (unrefereed Lean, commit 91ea0fd), which carries every headline: grid lemma, Gaussian step, box-sum and invariance estimates, asymptotic place. Field: mathematics. No AAC26 author matches CBirkbeck. The lowest rung is Mathlib's modular lattices; the arithmetic layers rest on five open roadmaps.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that every cited section resolves reports 134 citations as naming no roadmap. All 134 name one of ten suppliers that are not on main yet: eight are open pull requests earlier in the merge order (128 citations), where the sections exist, and two are accepted designs on the board (6 citations), which the description now names. The check looked on main only.

## Source issues

- none

## For the human reviewers

- Scope fact. The Lean acceptance tests use the roadmap's own constants: κ in 5.2, C ≥ 24·log 24 in 6.3, factor 3 with C ≥ 18·24·log 24 + 33 in 7.4. AAC26 has (3 + 4√3)·π, 96, and factor 5 with 18·96 + 33.
- Scope fact. AAC26 works on the mixed alphabet. The README states 5.2, 6.3 and 8.2 on every coordinate alphabet and 7.4 on every rich alphabet with constant invariant filtrations; the route of 8.2 is an outline (Conventions, "Routes").
- Licence. The manifest records AAC26 as Apache-2.0. The conclusion of `sum_sub_le_sum_gridConvolution` agrees with that of AAC26 MDD/InfLeOfRightLeInfLeOfLeftLe.lean line 246; the body of `IsOnGrid` equals the definition at MDD/ScalarColumnImage.lean line 22.
