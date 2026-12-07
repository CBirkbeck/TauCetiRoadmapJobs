# Review of SchurWeyl (pull request #3794 at 87574cf)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 63 lines changed since `4bfc10a`, together with a reading of the pull request's title and description against this head. The restated §10.11 item 2 (conjugation by `A ∈ GL_n(R)` on `𝔰𝔩_n(R)` has trace `tr A · tr A⁻¹ − 1`, for `n ≥ 1`) is true, agrees with its Lean statement and is no longer an instance of a library lemma; the module docstring now names the three Layer 10 results it does not state; the title and description describe this head. No finding. Two small corrections and three format notes are carried over from the previous review, none blocking; one point remains for the human reviewers (Procesi 1976 could not be read).

## C01 — §§10.4, 10.6 and the generators of §10.10 still cite their primary sources by year alone

"(Procesi 1976)" closes §10.4 (line 1526) and the generation statement of §10.6 (line 1599), and the route of §10.10 has "Procesi 1984" and "Domokos–Kuzmin–Zubkov 2002" (lines 1836–1837), each without a theorem or section number, so a reader cannot find the statement in the source. The other sections of the layer carry numbered locators. Give the theorem or section numbers for these three as well. (Untouched since the previous review, where this was C03.)

## C02 — Untouched text: *From Tau Ceti*, Layer 0 (line 2266), names a declaration that exists in neither pinned library

`TauCeti.partitionEquivYoungDiagram` is declared nowhere at the pins; the equivalence is Mathlib's `YoungDiagram.equivPartition` (`Mathlib/Combinatorics/Enumerative/Partition/YoungDiagram.lean`). The text is the one on `main`; it can be corrected in a separate pull request.

## N01 — The description's generated `depends-on` block lists CommutingMatricesAndSchursBound as a supplier that merges first. At this head that roadmap is named only in the scope paragraph, as the owner of the field theory that §10.11 does not consume; the prose of the description says so correctly.

## N02 — The contract paragraph for IntegralHeckeAndGaloisDeterminants §0.2 (line 2427) cites the titled statement *The trace of a determinant is a pseudocharacter*; under that title it stands in §0.5 there. Cite §§0.2 and 0.5.

## N03 — *From Mathlib* (line 2249) and *From Tau Ceti* (line 2383) list `Matrix.trace_fin_two` and `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two` for Layer 10; no section of the layer uses either.

## Previous findings

The previous review, of `4bfc10a`, had no finding (no R item). Its small corrections and format notes:

- C01 (`trace_conjLinear` an instance of a pinned lemma) — repaired: "`exists_trace_conj_sl`: for `A ∈ GL_n(R)` … maps `𝔰𝔩_n(R) = ker tr` … into itself, and its restriction there has trace `tr A · tr A⁻¹ − 1`"; the route, the *Needs:* line, the scope paragraph and *From Tau Ceti* cite `Matrix.trace_mulLeft_comp_mulRight`.
- C02 (docstring silent on three unstated results) — repaired: the docstring names the relations for `O_n` of §10.13 item 2, the determinantal semi-invariants of a general quiver of §10.12 item 4 and the vanishing of `Hⁱ(GL_n, R[M_n^m])` of §10.8 item 4, each with the carrier it lacks.
- C03 (primary sources by year alone) — not repaired: C01 here.
- C04 (`TauCeti.partitionEquivYoungDiagram`) — not repaired, untouched text: C02 here.
- N01, N02, N03 — not repaired: N01, N02, N03 here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.11 item 2 `exists_trace_conj_sl` | `n = 0`; `n = 1`; `A = diag(a, b)`; `A = [[1, 1], [0, 1]]`; `A = −1`; `R = 0` | `n = 0`: trace `0` against `−1`, excluded by `1 ≤ n`; `n = 1`: `0 = a·a⁻¹ − 1`; `diag`: `a/b + b/a + 1 = (a + b)(a⁻¹ + b⁻¹) − 1`; unipotent: `3 = 2·2 − 1`; `−1`: `3 = 4 − 1` | holds; `n ≥ 1` needed and present |
| The Lean statement of the same | `#check @exists_trace_conj_sl`; uniqueness of `f` | binders `CommRing R`, `1 ≤ n`, `A : GL (Fin n) R`; the first clause fixes `f` on the subtype, so the existential is not vacuous; `ker tr` free of rank `n² − 1`, so `LinearMap.trace` is not a junk value | agrees with the README |
| Route of §10.11 item 2 | basis `E_ij` (`i ≠ j`), `E_ii − E_nn` (`i < n`); complement `R·E₁₁` | `n(n − 1) + (n − 1) = n² − 1`; `tr E₁₁ = 1`; `tr(A X A⁻¹) = tr X` gives the identity on the quotient; trace on `M_n` = trace on `𝔰𝔩_n` + 1 | sound |
| Scope sentence and *From Tau Ceti* entry for `Matrix.trace_mulLeft_comp_mulRight` | the declaration at the pin | `[Fintype n] [CommSemiring R]`, `(A B : Matrix n n R)`, trace of `mulLeft R A ∘ₗ mulRight R B` is `A.trace * B.trace` | as described |
| Consumer of the changed item | SurfaceGroupCharacterVarieties §0.6 at its open head | cites "§10.11 item 2 at `n = 2`" for the trace `tr(A)² − 1` on `𝔰𝔩_2` at `A ∈ SL_2` : `tr A · tr A⁻¹ − 1 = tr(A)² − 1` | consistent with the restated item |

The rows for the untouched statements stand as in the previous review, of `4bfc10a`.

- Library declarations opened at the pins (3): `Matrix.trace_mulLeft_comp_mulRight` (`TauCeti/LinearAlgebra/Matrix/Trace/LinearMap.lean`), `Matrix.traceLinearMap` (`Mathlib/LinearAlgebra/Matrix/Trace.lean`), `LieAlgebra.SpecialLinear.sl` (`Mathlib/Algebra/Lie/Classical.lean`, whose carrier is `LinearMap.ker (Matrix.traceLinearMap n R R)`, as §10.11 says). A search of the pinned Tau Ceti for rational cohomology finds no carrier for the cohomology of `GL_n`.
- Source locators checked: none fall in the changed passages (§10.11 cites no source).
- Cross-roadmap citations resolved for the description and the changed text: IntegralHeckeAndGaloisDeterminants, ReductiveGroups, LanglandsParameterStacks, QuiverRepresentations and NonabelianLevelStructures are on `main`; SurfaceGroupCharacterVarieties Layer 0, §§0.3, 0.5 and GeometricTopologyPartII §2.1 at their open heads; the other open revision of this roadmap carries the same four Layer 4 names.
- Pull request text against the head: title and each sentence of the prose and of the summary block compared; "with the trace of the adjoint action on `𝔰𝔩_n`", the five results named as not statable, the four suppliers "all four are on main", the four renames: all as the head has them.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Automatic checks: every check passed. Elaboration of `Suggested.lean`: 51 `declaration uses sorry` warnings, no error, no other warning. One-tactic probe of `exists_trace_conj_sl` on a copy: `simp` and `aesop` leave goals.

Overlap check: read SymmetricFunctions, ClassicalGroups, NonintersectingPathsAndLGV (on `main`) and ModularSchurWeyl (open); nothing shared. The trace of `X ↦ A X B` on `M_n(R)` is the pinned Tau Ceti's and is now cited, not restated. AmitsurLevitzki and CommutingMatricesAndSchursBound, to which the scope paragraph leaves two subjects, are open pull requests whose files were not given: ownership against them was not checked.

Source independence: changed passages only; 3 passages compared (item 2 and its route in §10.11, the added docstring sentences, the scope sentence) with 0 sources, since none cites or restates a source and the route is the roadmap's own; largest share Procesi 1976, 10 of 62 Layer 10 citations, not read; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 10 states the Procesi (1976)–Razmyslov (1974) fundamental theorems for matrix invariants, Donkin's (1992) and Zubkov's (1996) characteristic-free forms, and the quiver theorems of Le Bruyn–Procesi (1990) and Derksen–Weyman (2000); Chen (2024) uses the integral rank-two case. Rests on the README's references and consumer list, and on Lopatin 2012 §1.

## Not verifiable

- Procesi 1976, Procesi 1984 and Domokos–Kuzmin–Zubkov 2002: paywalled; the citations of §§10.4, 10.6 and 10.10 that rest on them alone were not checked (seeded targets 10.4 and 10.10).
- The seeded targets 6.1, 7.2, 7.5, 7.7, 7.9, 8.3, 9.3, 9.5, 9.6, 9.7, 9.9 and 10.2 lie in text the change neither touches nor affects; their locators were not re-read. Seeded target 10.11 is the changed section and carries no source locator.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi 1976 (Adv. Math. 19), the source Layer 10 cites most (10 of 62 citations, none with a theorem number), could not be read legally; Layer 10's wording and arrangement were not compared with it.
