# Review of CyclotomicClassGroupsAndStickelberger (pull request #4740 at 87439e0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `b7348be`. The lattice-realization route of §4.4 (kernel of `[n]` on the good model, flat closure of the generic subgroup inside it, quotient abelian scheme and its generic fibre), its two *Needs* lines, the Layer 4 dependencies, the Downstream consumers sentence and the new supplier contract were checked against AbelianSchemesAndArithmeticModuli A3.2–A3.3 on main, Ribet p. 161 and Raynaud §2.1; the three remarks of the previous round on changed text are repaired. Accepted, with two small corrections, neither blocking: one line of this change conflicts with four open revisions of this README and no order is stated, and, for a separate pull request, the good-reduction statement of §4.4 repeats NeronModelsAndSemistableAbelianVarieties §5.2. Nothing is left for a human to decide.

## C01 — The rewritten Barsotti–Tate *Needs* line conflicts with four open revisions of this README, and the description states no order

Whoever merges second meets a conflict with nothing saying how to resolve it. The *Needs* line for Barsotti–Tate groups in §4.4 (line 794) now ends "AbelianSchemesAndArithmeticModuli A3.2, multiplication kernels for abelian schemes". Pull requests #4355, #4396, #4628 and #4629 each change the first clause of the same line, from "ModularCurves Layers 0B–0C" to "ModularCurves Layers 0.2–0.3", and keep "JacobianChallenge Layer E" in the second. A three-way merge of this head with each of the four heads, on this pull request's merge base, conflicts in that one line and nowhere else in the file.

The two edits are independent, so the resolution is both: "ModularCurves Layers 0.2–0.3, finite locally free group schemes and Cartier duality; AbelianSchemesAndArithmeticModuli A3.2, multiplication kernels for abelian schemes." One sentence in the description would settle it, for example: "This pull request merges first; the four revisions that renumber the ModularCurves citations are rebased on it and keep both edits of the Barsotti–Tate *Needs* line of §4.4."

## C02 — Untouched text: README §4.4, lattice-realization paragraph (line 816): preservation of good reduction by isogeny is NeronModelsAndSemistableAbelianVarieties §5.2

The sentence "Prove preservation of good reduction by isogeny after localization at a place where the original variety has a good abelian model" is on main word for word; this pull request only names the suppliers of its route, so the remark is for a separate pull request.

NeronModelsAndSemistableAbelianVarieties §5.2 (`GoodIsogeny`) states this over every discrete valuation ring, for every isogeny, in both directions; §4.4 plans its characteristic-zero, one-direction case again. Citing §5.2 for the good reduction of the isogenous variety would leave A3.3 needed only for the explicit integral quotient map. Before switching, the author would check that the prerequisites of §5.2 do not lead back into Layer 4 of this roadmap.

## Verified sound

The previous round's remarks, against this head: (1) Downstream consumers paragraph described AbelianSchemesAndArithmeticModuli only as a consumer — repaired, line 1245 now has "Conversely, §4.4 uses its A3.2 and A3.3, which use nothing of §§4.3–4.4"; (2) the A3.2 contract left n unrestricted — repaired, line 1321 now reads "the finite locally free kernel of `[n]`, for n ≠ 0"; (3) "the preceding paragraph" pointed at a Checks list — repaired, line 816 now says "by the schematic-closure statement above"; (4) the remark on untouched text (good reduction by isogeny) — not repaired, correctly left alone, kept as C02.

| Statement | Instances tried | Values, one side | Values, other side | Result / change |
|---|---|---|---|---|
| §4.4 (line 816): finite-index lattice ↔ finite étale C ⊂ A_k killed by n ≥ 1 | E = X₀(11)/ℚ, p = 5, L = T₅E + ⅕ℤ₅x; L = T_pA; L = n⁻¹T_pA | L/T₅E ≅ ℤ/5; 0; A[n] | C ≅ ℤ/5, n = 5; C = 0, n = 1; C = A[n], quotient ≅ A via [n] | Agree; "up to homothety" needed and stated |
| A3.2 contract (line 1321): ker [n] finite locally free for n ≠ 0, base change | good E over ℤ₍₅₎: n = 5, n = −1, n = 0 | rank 25; rank 1 (unit section); E itself, relative dimension 1, not finite | A3.2: rank \|n\|^(2g) = 25; 1; excluded by n ≠ 0 | Agree; n = 0 now excluded |
| Flat closure of C inside A[n] over the DVR (closure statement, line 812; Raynaud §2.1) | C = ℤ/5 and C = μ₅ in E[5] over ℤ₍₅₎; C = 0; C = A_k[n] | closures of rank 5, 5; unit section, rank 1; A[n], rank n^(2g) | generic orders 5, 5, 1, n^(2g) | Finite flat closed subgroup of A with generic fibre C |
| A3.3 contract: quotient is an abelian scheme, kernel of the isogeny is the subgroup, initial, base change | E/H̄ with rk H̄ = 5; E/E[2]; H = 0 | rank of q: 5; 4, q = [2]; 1, q = id | rk H = 5; rk E[2] = 2² = 4; 1 | Agrees with A3.3 as stated on main |
| Generic fibre of A/H̄ = field quotient of §4.3 | C = ℤ/5; C = 0 | (A/H̄)_k ≅ A_k/H̄_k = A_k/C by A3.3 base change | §4.3 quotient B/C: kernel C, universal among maps killing C | Unique isomorphism; C = 0 gives A on both sides |
| Barsotti–Tate *Needs* (line 794): p-power kernels of an abelian scheme from A3.2 | g = 1, p = 5, levels n = 1, 2; g = 0 | rk A[5] = 25, rk A[25] = 625 | p^(nh) with h = 2g = 2: 25, 625; h = 0: rank 1 | Agree; JacobianChallenge Layer E is over a field only, A3.2 is over any base |
| "A3.2 and A3.3 use nothing of §§4.3–4.4" (line 1245) | *Needs* of A3.2 and A3.3 on main; mentions of this roadmap in that README | A1.1, A1.5, A2.4, A3.1, JacobianChallenge E; A2.1, A3.1, ModularCurves 0E, SchemeAndStackFoundations, AlgebraicModuli §3.5 | 0 mentions of this roadmap | True; dependency check finds no cycle |
| `herbrand_ribet` (the headline the route serves; unchanged) | p = 37, k = 32 | 37 divides the numerator of B₃₂ = −7709321041217/510 (37·208360028141) | component ω^(1−32) = ω⁵ of the 37-class group nonzero | Consistent with the README's own Check |
| C01: line 794 at this head against #4355, #4396, #4628, #4629 | three-way merge on base `b7348be` with each head | this head: second clause → A3.2 | each of the four: first clause → "Layers 0.2–0.3" | 1 conflict hunk each, that line only |
| C02: §4.4 good reduction against NeronModels §5.2 | E → E/C over ℤ₍₅₎ | §4.4: characteristic-zero k, A good ⇒ quotient good | §5.2: any DVR, any isogeny, both directions | Special case of §5.2 |

- Source locators checked against the text: 2 (the seeded target 4.4 is the only sampled section in changed or affected text). Ribet §4, p. 161, proof of Proposition (4.3): changes A by a ℚ-isogeny and takes the closure of the module in the kernel of p of the Néron model (ribet lines 452–461; printed page 161 follows the running head "160" at line 400). Raynaud §2.1, pp. 259–260: flat closure over a DVR, subgroup property, finiteness inside a finite scheme (raynaud lines 675–691).
- Cross-roadmap citations resolved on main: AbelianSchemesAndArithmeticModuli A3.2 and A3.3 (statements and *Needs*); JacobianChallenge Layer E ("abelian varieties", E.7 multiplication); NeronModelsAndSemistableAbelianVarieties §5.2; this roadmap's own §4.3 field quotient and §4.4 closure statement.
- Library at the pins: no file of the pinned Tau Ceti mentions `AbelianScheme`; the change adds no library claim.
- Dependency check: `depcheck: 46 roadmaps, 202 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CyclotomicClassGroupsAndStickelberger/Suggested.lean` gives 21 `sorry` warnings and nothing else. The change adds, removes and restates no declaration, so no `#check` comparison and no one-tactic probe was due.
- Record: 9 layers at the merge base, 9 at the head, no heading removed, retitled or added; no file changed outside the folder.
- Pull-request text against the head: title and every sentence of the description hold (§4.3 quotients over a field; A3.2 in both *Needs* lines, the Layer 4 dependencies and the contracts; the Downstream consumers sentence); it adds no roadmap and removes nothing. It states no order with the four conflicting revisions (C01).

Downstream use: lattice realization with a good model (§4.4, line 816), 7 clauses: abelian variety over k → Tau Ceti `AbelianVariety`; G_k-stable lattice in T_p → §4.3 Tate realization; finite étale C and the field quotient → §4.3; good model over the DVR → AbelianSchemesAndArithmeticModuli; finite locally free A[n] → A3.2; flat closure of C in A[n] → §4.4 closure statement; quotient abelian scheme and its base change → A3.3.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture (the open and main vocabulary lists; the list by results and headings is empty); nothing shared in the changed text. Objects of this change and their owners: torsion kernels and quotients of abelian schemes, AbelianSchemesAndArithmeticModuli A3.2–A3.3 (cited); isogeny invariance of good reduction, NeronModelsAndSemistableAbelianVarieties §5.2 (C02). No open pull request drops an id cited here.

Source independence: changed passages only; 6 passages (the rewritten route, the two *Needs* lines, the Layer 4 dependency sentence, the Downstream consumers sentence, the contract paragraph) compared with 2 sources (ribet p. 161, raynaud §2.1) and with AbelianSchemesAndArithmeticModuli A3.2–A3.3, none shared beyond the forced term "finite locally free closed subgroup scheme"; largest share sharifi, as on main; contents not compared, since no layer is added, removed or reordered: independent.

Research link: Layer 4 is Ribet's modular construction of unramified extensions (Ribet, Invent. Math. 34, 1976), the converse of Herbrand's theorem; the changed §4.4 route supplies its good local model. Layers 6–8 feed IntegralIwasawaTheory and EulerSystemsCyclotomicMainConjecture. Rests on the README's References and ribet p. 161.

## Not verifiable

- Faltings–Chai I.1.7–1.9, the source A3.3 gives for the quotient, was not opened: it is that roadmap's citation, not this one's.
- A full section-level closure of every prerequisite of A3.2–A3.3 across all roadmaps on main was not computed; the roadmap-level dependency check and the two *Needs* lines were read.
- The conflicts the four open revisions have with this pull request in files outside this folder were not examined: this pull request changes no such file.

## Source issues

- none

## For the human reviewers

- none
