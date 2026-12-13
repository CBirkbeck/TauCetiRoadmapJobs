# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 89 lines changed since `5d9c31d`. The change is the merge of `main`: fifteen lines of `README.md` on which a supplier section is now cited by the id its heading carries (ClassFieldTheory §C.4, AutomorphicSpectralTheory §§6.6–6.16 and Layers 4 and 6, PerfectoidSpaces Layers P1–P7, DiamondsAndVStacks §D6.9, ReductiveGroupsPartII named in full), and the generated progress and status files. Every new id resolves to the section the old one named, and no statement, hypothesis or locator changed. No finding; one format note, not blocking. The licence question of the previous review remains for the human reviewers.

## N01 — The same supplier sections are still cited under their former ids on other lines

Fifteen citations now use the ids of the suppliers' headings, while the lines the merge did not touch keep the older forms for the same sections: `AS.6.9`, `AS.6.10`, `AS.6.18`–`AS.6.19`, `AS.4` and `AS.6` for AutomorphicSpectralTheory (in §§2.1, 2.10, 2.17, 6.17, 6.19 and twice in Scope and ownership, lines 589, 817, 823, 966, 2577, 2614, 5768, 5770), "ClassFieldTheory §2.4" (the route of §1.2, the Layer 1 dependencies and the contracts, lines 97, 565, 5823), and "PerfectoidSpaces Layers 1–2, 5 and 7", "§§5.1–5.12" and "DiamondsAndVStacks §6.9" (the Layer 12 dependencies and the contracts, lines 5253, 5844). A reader who searches AutomorphicSpectralTheory for a heading "AS.6.10" finds none; its heading is "6.10 Weighted orbital integrals". The citations would read uniformly as `§6.9`, `§6.10`, `§§6.18–6.19`, `Layer 4`, `Layer 6`, `§C.4`, `Layers P1–P2, P5 and P7`, `§§P5.1–P5.12` and `§D6.9`. (ClassFieldTheory keeps a table mapping its former §2.4 to Conventions C.4, so that one resolves either way.)

## Previous findings

- The previous report, of `5d9c31d`, had no finding (R).
- C01 — not repaired: deferred (D01).
- Its question (whether the description names the new supplier and the new units of this roadmap) is answered: the description's table lists §§2.18–2.22, 3.20, 4.12, 4.13, 4.15, 4.16, 6.30, 6.31, 11.5, 11.6, 11.15 and 12.23, and its list of roadmaps cited for the first time names LocallyCompactAbelianGroups and AutomorphicFormsOnReductiveGroups for this roadmap.

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 Checks, against ClassFieldTheory §C.4 (Tate–Nakayama) | `X_* = ℤ` with `σ = −1`; `X_* = ℤ[G]`, `G` of order 2 | `Ĥ^{−1}`: `ker(1+σ)/(1−σ)X = ℤ/2ℤ`; induced module: `0`. README: `H¹(F,S) ≅ ℤ/2`; `0` | agree | none |
| §1.12 Check, against ReductiveGroupsPartII §RG2.3.7 (c) | `GL₂ → PGL₂` (kernel `G_m`); `SL₂ → PGL₂` (kernel `μ₂`), `q` odd | cokernel on `F_q`-points: trivial (Hilbert 90); `F_q^×/(F_q^×)²` of order 2 | agree: connected kernel needed, as (c) assumes and the Check says | none |
| §§4.3b, 4.5a, 11.0b, against AutomorphicSpectralTheory §6.10 | `M = G` | `a_M^G = 0`, `v_M = 1`, so `J_G^G(γ,f) = |D(γ)|^{1/2} O_γ(f)`: the invariant integral of §6.9 | the cited section is the weighted integral, as used | none |

The diff changes no statement; the rows of the untouched statements stand as in the previous review, of `5d9c31d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | ClassFieldTheory §C.4 | yes: "C.4 Tate's theorem and its Tate–Nakayama generalization" | yes | former §2.4, mapped there by that roadmap's table |
| §1.12 | ReductiveGroupsPartII §RG2.1.5 | yes: "arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism" | yes | |
| §1.12 | ReductiveGroupsPartII §RG2.3.7 | yes: "Lang's theorem and lifting" | yes | part (c), surjectivity on `F_q`-points for a connected kernel |
| §1.12 | ReductiveGroupsPartII §RG2.4.2 | yes | yes | holds the item *kottwitz-quotient* |
| §1.12 | ReductiveGroupsPartII §RG2.4.5 | yes: "positive-level intersections, Frobenius-fixed lifting and rational surjectivity" | yes | holds *kottwitz-rational-surjectivity* |
| §§4.3b, 4.5a | AutomorphicSpectralTheory §6.10 | yes: "Weighted orbital integrals" | yes | |
| §4.10a | AutomorphicSpectralTheory Layer 6 | yes: "Paley–Wiener theory and trace distributions" | yes | §6.16 invariant trace formula, §6.17 compact quotients |
| §11.0b | AutomorphicSpectralTheory §§6.10, 6.15 | yes: "Weighted orbital integrals", "Invariantization by Levi recursion" | yes | |
| §11.0c | AutomorphicSpectralTheory §6.6, §§6.12–6.16 | yes: "Coarse trace formula" … "Invariant trace formula" | yes | |
| §§11.0e, 11.0f, 11.0h | AutomorphicSpectralTheory Layer 4 | yes: "Automorphic spectral completeness" | yes | |
| §11.0f | AutomorphicSpectralTheory §§1.2–1.15a | yes: "Eisenstein series in the convergence chamber" … "Fredholm continuation of Eisenstein series" | yes | |
| §11.0h | AutomorphicSpectralTheory Layer 6 | yes | yes | as for §4.10a |
| §12.1 | PerfectoidSpaces Layers P1–P2, P5, P7 | yes: "perfectoid Tate rings, tilts and untilts"; "rational localisation, the sheaf theorem and perfectoid spaces"; "cofiltered limits and finite-stage étale descent"; "tilde-limits and Frobenius-controlled towers" | yes | |
| §§12.1, 12.9 | DiamondsAndVStacks §D6.9 | yes: "Seminormal rigid full faithfulness" | yes | |
| §§12.8, 12.13, 12.21 | PerfectoidSpaces §§P5.1–P5.12, Layer P7 | yes: P5.1 "the completed direct limit of a cofiltered system of perfectoid Tate pairs" … P5.12 "finite-stage descent along cofiltered limits" | yes | |
| §1.2 | ClassFieldTheory Layer 0, item 4 | yes: "Layer 0: the generic Tate-cohomology suppliers" | yes | that roadmap's table of former labels maps item 4 to the bullet *The Tate–Nakayama theorem* |
| §1.2 | ClassFieldTheory Layer 3 | yes: "Tate's theorem for a class formation" | yes | |
| §1.2 | ClassFieldTheory Layer 6 | yes: "the local class formation and finite local reciprocity" | yes | |
| §1.2 | ClassFieldTheory Layer 10 | yes: "global carriers, the Brauer sequence, and the sum of local invariants" | yes | |
| §1.2 | ClassFieldTheory Layer 11 | yes: "the global class formation and global Artin reciprocity" | yes | |
| §1.2 | ProfiniteCohomology Layer 9 | yes: "the Galois interface: Hilbert 90 and Kummer theory" | yes | |
| §1.2 | ProfiniteCohomology Layer 12 | yes: "the graded cup product in all degrees" | yes | |
| §1.2 | ReductiveGroups Layer 4 | yes: "Jordan decomposition, diagonalizable groups, tori" | yes | |
| §1.2 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes: "the dual group and its Galois action", "the L-group and its functoriality" | yes | |
| §1.2 | ArithmeticGaloisDuality §R02.4.3 | yes: "Poitou–Tate duality" | yes | |
| §4.5a | ReductiveGroupsPartII §RG2.3.6 | yes: "Moy–Prasad filtrations" | yes | |
| §4.10a | SmoothRepresentationsOfLocalGroups §SR.4.1 | yes: "The Satake transform and isomorphism" | yes | |
| §11.0f | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes: "Rankin–Selberg theory and function-field factors" | yes | |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §§AL.3.9.5–AL.3.9.6 | yes: "The `GL(n)` converse theorem with twists through rank `n−1`", "… through rank `n−2`" | yes | |
| §11.0f | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes: "Jacquet functors and parabolic induction" | yes | the normalised functors are defined there |
| §11.0h | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes: "The Gelbart–Jacquet adjoint lift" | yes | |
| §11.0h | AutomorphicLFunctionsAndLocalFactors Layer AL.3, §§AL.3.9.5–AL.3.9.6 | yes | yes | as for §11.0f |
| §12.1 | PadicHodgeTheory §7.5 | yes: "Relative analytic periods and chartwise curves" | yes | stated over the unramified `Q_(p^d)` |
| §12.1 | AdicSpaces Layer 6 | yes: "the adic Fargues–Fontaine curve" | yes | a completed roadmap |
| §§12.1, 12.9 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.2 | yes: "Dieudonné theory" | yes | |
| §12.13 | ClassicalAdicEtaleCohomology Layer 4 | yes: "Formal specialization and semistable nearby cycles" | yes | |

- Seeded sample: of its fifteen targets only §1.12 has a changed line (its *Needs:* line); its four supplier citations are in the table. No source locator is added or changed, so none was re-read.
- Cross-roadmap citations resolved: 15 changed lines, 24 changed citations and the 23 unchanged supplier citations of the same *Needs:* lines, in the table above, each against the supplier's README at this head.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares nothing.
- Dependency check: `depcheck: 35 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no error and no warning.
- Folder since `5d9c31d`: 57 insertions, 32 deletions; in `README.md` 15 lines, each a change of citation ids; no heading added, removed or retitled. The rest is the generated progress and status files. The files changed outside the folder since then come from `main`, which the head merges; against `main` the pull request changes only roadmap folders it owns (58 files).
- Overlap facts: no cited id is dropped by an open pull request and this pull request drops none; the three ids that two pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README. The description states the conflict with the other open pull request that changes this README (in §7.10a, §8.2 and one contract: the second to merge keeps one wording).
- The pull request's text: its sentences on this folder (new units, new suppliers, the corrected owner of character extension in §6.3 and Scope, the citations of §7.10a and §8.2 by section) agree with the head; `main` being merged in is stated.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, ModularityAndLanglandsExtensions; nothing shared.

Source independence: 0 passages compared (changed passages only: the change is fifteen citation ids and generated files, no prose of the roadmap); contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the units this pull request adds are the Jacquet–Rallis transfer and unitary classification inputs of Beuzart-Plessis–Chaudouard–Zydor (2020). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets other than §1.12 (§§1.2a, 3.3, 3.16a, 4.2, 4.16, 6.3, 6.23, 7.8, 8.21, 10.15, 12.2, 12.22, 13.4, 15.1) are unchanged since the head the previous review read and were not re-verified in a review of the change.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read in an earlier round from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
