# Review of CyclotomicClassGroupsAndStickelberger (pull request #4740 at 42cf863)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `b7348be`. The rewritten lattice-realization route of §4.4 is correct and now fully supplied. The route takes the kernel of `[n]` on the good model (AbelianSchemesAndArithmeticModuli A3.2), the flat schematic closure of C inside it (Raynaud §2.1) and the abelian-scheme quotient with its base change to the generic fibre (A3.3), which is how Ribet argues on p. 161. A3.2 and A3.3 need nothing of this roadmap, so no cycle arises. The verdict is accepted, with three small corrections and one format note, none blocking: the Downstream consumers paragraph now describes AbelianSchemesAndArithmeticModuli in both directions; the A3.2 contract omits `n ≠ 0`; and, for a separate pull request, the good-reduction statement repeats NeronModelsAndSemistableAbelianVarieties §5.2. Nothing is left for a human to decide.

## C01 — The Downstream consumers paragraph still places AbelianSchemesAndArithmeticModuli after §§4.3–4.4, while §4.4 now takes A3.2 and A3.3 from it

A reader of the Downstream consumers paragraph (line 1245) learns that "the shared local prefix in §4.4 are the input to downstream AbelianSchemesAndArithmeticModuli", whose "relative constructions extend these field objects". The new *Needs* line of §4.4 (line 792), the Layer 4 Dependencies (line 878) and the new supplier contract (line 1321) make the same roadmap a supplier of §4.4. The README does not say how the two directions fit together.

At item level the two directions are compatible. A3.2 needs A1.1, A1.5, A2.4, A3.1 and JacobianChallenge Layer E. A3.3 needs A2.1, A3.1, ModularCurves 0E, SchemeAndStackFoundations §§1.5–1.17 and AlgebraicModuliForArithmeticGeometry §3.5. None of these cites this roadmap, and the README of AbelianSchemesAndArithmeticModuli on main does not mention this roadmap at all. One clause in the paragraph would settle it, for example: "conversely, the lattice realization of §4.4 uses its A3.2 and A3.3, which use nothing of §§4.3–4.4."

## C02 — The new contract for A3.2 leaves n unrestricted, but the kernel of `[n]` is finite locally free only for n ≠ 0

The supplier-contract paragraph (line 1321) speaks of "the finite locally free kernel of `[n]` on an abelian scheme" with no condition on n. For n = 0 that kernel is the abelian scheme itself, of relative dimension g, which is not finite when g ≥ 1. A3.2 states the result for n ≠ 0 and §4.4 uses n ≥ 1, so no stated result is affected. Writing "for n ≠ 0" after `[n]` fixes it.

## C03 — Untouched text: README §4.4, lattice-realization paragraph (line 816): preservation of good reduction by isogeny is NeronModelsAndSemistableAbelianVarieties §5.2

The sentence "Prove preservation of good reduction by isogeny after localization at a place where the original variety has a good abelian model", and the closure-and-quotient route for it, are on main word for word. This pull request only names the route's suppliers, so this remark is for a separate pull request.

NeronModelsAndSemistableAbelianVarieties §5.2 (`GoodIsogeny`) already owns this statement, over every discrete valuation ring, for every isogeny, in both directions. §4.4 plans its characteristic-zero, one-direction case again. With §5.2 for the good reduction of the isogenous variety B, A3.2 for the finite flatness of its p-power kernels, and that roadmap's §§1.5 and 1.8 for extending endomorphisms to the abelian-scheme model, §4.4 would need A3.3 only if it wants the explicit integral quotient map. Before switching, the author would check that the prerequisites of §5.2 (its 5.1, and ArithmeticGaloisRepresentations §§6.1–6.2) do not lead back into Layer 4 of this roadmap.

## N01 — "the preceding paragraph" points at the closure's Checks list, not at the closure statement

In line 816 "by the preceding paragraph" and "the comparison of the preceding paragraph" refer to the schematic-closure statement, but the paragraph that directly precedes line 816 is that statement's **Checks** list. "By the schematic-closure statement above" would be exact.

## Verified sound

| Statement | Instances tried | Values, one side | Values, other side | Result / change |
|---|---|---|---|---|
| §4.4: finite-index lattice ↔ finite subgroup C killed by n | E = X₀(11) over ℚ, p = 5, L = T₅E + ⅕·ℤ₅x, x lifting a rational point of order 5 | L/T₅E ≅ ℤ/5, index 5 | C ≅ ℤ/5, \|C\| = 5, n = 5 | Agree |
| Same, degenerate lattices | L = T_pA; L = n⁻¹T_pA | C = 0, n = 1; C = A[n] | A[1] is the unit section, A/0 = A; A/A[n] ≅ A via [n], L homothetic to T_pA | Agree; "up to homothety" is needed and stated |
| A3.2 contract: A[n] finite locally free, base change | Good E over ℤ₍₅₎, n = 5; n = 0 | rank E[5] = 25, generic fibre E_ℚ[5] | 5^(2g) = 25 for g = 1; E[0] = E, relative dimension 1 | n ≥ 1 holds; contract lacks n ≠ 0 (C02) |
| Flat closure of C in A[n] (Raynaud §2.1) | C = ℤ/5 and C = μ₅ inside E[5] over ℤ₍₅₎ | Closures: constant ℤ/5 and μ₅, ranks 5 and 5 | Generic orders 5 and 5 | Finite flat closed subgroups with generic fibre C |
| A3.3 quotient: kernel and rank | E/H̄ with H̄ the rank-5 closure; E/E[2] | rk of quotient map: 5; rk[2] = 4 | rk H̄ = 5; rk E[2] = 4 | Agree |
| Generic fibre of A/H̄ equals the field quotient of §4.3 | C = 0; C = ℤ/5 | (A/H̄)_K ≅ A_K/C by A3.3 base change | §4.3 quotient is initial among maps killing C | Unique isomorphism; for C = 0 both sides are A |
| p-power kernels of B finite flat | B = E/C over ℤ₍₅₎ | B[5] finite flat of rank 25 by A3.2 | 5^(2g), g = 1 | Agree |
| `herbrand_ribet` (the headline the route serves) | p = 37, k = 32 | num B₃₂ = −7709321041217 = −37·208360028141 | Exponent 1−32 = −31 ≡ 5 mod 36; component nonzero | Agrees with the README's Check in §5.1 |
| Downstream consumers paragraph vs the new supplier (C01) | AbelianSchemes README on main; *Needs* of A3.2 and A3.3 | 0 mentions of this roadmap | A1.1, A1.5, A2.1, A2.4, A3.1, foundations | No item-level cycle; the prose describes both directions |
| §4.4 good-reduction preservation vs NeronModels §5.2 (C03) | E → E/C over ℤ₍₅₎ | §4.4: characteristic-zero K, A good ⇒ B good | §5.2: any DVR, any isogeny, both directions | Special case of §5.2 |

- Source locators checked against the text: 2. Ribet p.161, the proof of Proposition (4.3), changes A by a ℚ-isogeny and closes the module in the kernel of p of the Néron model (ribet lines 452–461). Raynaud §2.1, pp.259–260, gives flatness of the closure over a DVR, compatibility with fibre products, the subgroup property, and finiteness inside a finite scheme (raynaud lines 669–691). None of the 15 seeded-sample targets lies in the changed or affected text.
- Cross-roadmap citations resolved on main: AbelianSchemesAndArithmeticModuli A3.1–A3.4; NeronModelsAndSemistableAbelianVarieties §§1.9 and 5.2; ModularCurves §0.3 (the former 0C, kept in its id table); the citations of this roadmap in FiniteFlatGroupsAndIntegralPadicHodgeTheory (§§0.2–0.3, 2.1–2.5, 3.1–3.2, 8.1–8.3); the *Needs* of ReductiveGroups §3A.5c–e.
- Library opened at the pins: Mathlib `AlgebraicGeometry.Scheme.Hom.image` (Mathlib/AlgebraicGeometry/IdealSheaf/Subscheme.lean). Neither pinned Mathlib nor pinned Tau Ceti has an abelian-scheme carrier: a search for `AbelianScheme` finds nothing.
- Dependency check: `depcheck: 45 roadmaps, 196 edges, 0 problem(s)`. Section-level trace: the only roadmap-level path from A3.2–A3.3 back to this roadmap runs A0.3 → ComplexComparisonPartII C3.2d–f → ReductiveGroups §3A.5c–e, and it stops there, because those sections need nothing of LefschetzPencilsAndVanishingCycles.
- Automatic checks: all passed; none was set aside.
- Elaboration: `lake env lean` on Suggested.lean exits with code 0, with 21 `sorry` warnings and nothing else. This pull request adds, removes and restates no declaration.
- Open pull requests that change this README: 10. The README merges automatically with each. A merge-tree with #4172 conflicts only in AdelicAlgebraicGroups, a file main changed after that branch's base. None of them drops A3.2, A3.3 or another id cited here.
- Pull-request title and description checked against the head. Every claim holds: §4.3 quotients over a field; ModularCurves §0.3 quotients are affine or finite; the closure statement is for finite flat groups; A3.2 and A3.3 need nothing here; no file outside the folder changes.

Downstream use: lattice realization with a good model (§4.4, line 816), 7 clauses. Abelian variety over k → Tau Ceti `AbelianVariety`. G_k-stable lattice in T_p → the §4.3 Tate realization on `TauCeti.TateModule`. Finite étale C ⊂ A_k and the field quotient → §4.3. Good model over the DVR → AbelianSchemesAndArithmeticModuli A0.1. Finite locally free A[n] → A3.2. Flat closure of C in A[n] → the §4.4 closure statement (Raynaud §2.1). Quotient abelian scheme and its base change → A3.3.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory and EulerSystemsCyclotomicMainConjecture (the open and main vocabulary lists; the list by results and headings is empty). None of them states abelian-scheme torsion kernels or quotients. The objects of this change and their owners: torsion kernels and abelian-scheme quotients, AbelianSchemesAndArithmeticModuli A3.2–A3.3 (cited); isogeny invariance of good reduction, NeronModelsAndSemistableAbelianVarieties §5.2 (C03).

Source independence: changed passages only. 5 passages (the rewritten route, the new *Needs* line, the Layer 4 dependency sentence and the two contract sentences) were compared with 2 sources (ribet p.161, raynaud §2.1) and with AbelianSchemesAndArithmeticModuli A3.2–A3.3. The longest shared run is 5 words, the forced term "finite locally free closed subgroup scheme". The largest share of locators is sharifi's, about 46 of the README's locators. The arrangement was not compared, because no layer is added, removed or reordered. Result: independent.

Research link: Layer 4 is Ribet's modular construction (Invent. Math. 34, 1976) of unramified extensions, which proves the converse of Herbrand's theorem; this change's §4.4 route supplies its local good model. Layers 6–8 feed IntegralIwasawaTheory and EulerSystemsCyclotomicMainConjecture. This rests on the README's References and on ribet p.161.

## Not verifiable

- The heads of the four open revisions of AbelianSchemesAndArithmeticModuli were not opened in full; the index of open pull requests shows that none of them drops A3.2 or A3.3.
- Faltings–Chai I.1.7–1.9, the source A3.3 gives for the quotient, was not opened: it is that roadmap's citation, not this one's.
- A full section-level closure of every prerequisite of A3.2–A3.3 across all roadmaps on main was not computed; the roadmap-level path found was followed to where it breaks.

## Source issues

- none

## For the human reviewers

- none
