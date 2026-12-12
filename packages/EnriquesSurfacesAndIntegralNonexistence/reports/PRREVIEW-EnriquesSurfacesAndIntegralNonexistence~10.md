# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at 06d96a8)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 24 lines changed since `70e695e`, and of the title and description against this head. The change repairs four of the previous review's small corrections (the contract entry for AlgebraicModuliForArithmeticGeometryPartII, the wording on numerical triviality, the pins and library line numbers, the description) and takes over from `main` the renumbered citations of AdicSpacesPartIII (F0.6, R2.1) and SchemeAndStackFoundations §1.14a, each of which I resolved at this head. There is no finding and no small correction; two format notes are carried over, neither blocking. One question of scope, on unchanged text, stays with the human reviewers.

## N01 — Carried over, untouched text: §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1764), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial (`χ(L⊗ω_Y) − χ(L) = L·K_Y = 0`). Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by two open pull requests

This pull request and #4856 both add a §7.10.3 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries). The description says so.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding; its five small corrections and two format notes are accounted for.

- C01 — repaired: the entry now reads "§§4.5, 4.7 and 5.2, and §8.6 through §§5.1 and 5.3, use these fibre statements over F₂ in their finite-field form … NeronModelsAndSemistableAbelianVarietiesPartII §2.9, which their *Needs:* lines cite".
- C02 — repaired: "the invariance of numerical triviality under field extension".
- C03 — not repaired: deferred (D01).
- C04 — repaired: the description's note "EnriquesSurfacesAndIntegralNonexistence beyond its citations" names the removed subsection, its three Checks and their counterpart in AlgebraicModuliForArithmeticGeometryPartII §2.7.
- C05 — repaired: the README and the module docstring name Mathlib `9a422c5` and Tau Ceti `f98bd9c`, the manifest's pins; both library files are cited without line numbers.
- N01 — not repaired: line 1764 is unchanged. Written again as N01.
- N02 — stands as a note: both pull requests still add §7.10.3. Written again as N02.

## Verified sound

### Adversarial table

The diff changes no statement; the rows are for the statements the changed text cites.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Contract entry: invariance under field extension | nonsplit smooth quadric over F_q | Num rank 1 over k, 2 over k̄; a class numerically trivial over k̄ is trivial over k: injective, not bijective | New wording true; none |
| Contract entry: §§4.8–4.10 "over any field" against §2.9 over F₂ | k = F₂; conic bundle over ℝ | F₂ perfect: κ(a)=k, graph iso, labels equal; over ℝ without constant Num 2 vertices over 1 | Finite-field form is the special case; none |
| Contract entry: which *Needs:* lines cite §2.9 | §§4.5, 4.7, 5.2, 5.1, 5.3, 8.6 | 4.5, 4.7, 5.2 cite it; 5.1 reaches it through 4.11 (→4.5, 4.7), 5.3 through 5.2; 8.6 cites 5.1, 5.3 | Chain as the entry says; none |
| §8.3a: tower in the domain of AdicSpacesPartIII F0.6 | Y_n over V/π^(n+1), V=W[√2] | first-order ideal πO_{Y₁} ≅ O_{Y₀}, one generator; Y₀ Noetherian: tower lies in the finite-type locally Noetherian subcategory | Hypothesis of the carrier comparison met; none |
| §8.3a: flatness from R2.1 | A=V, I=(π), M a local ring of the algebraization | V Noetherian: Artin–Rees gives (1), Krull gives (2); M/πⁿ flat over V/πⁿ for all n ⇒ M flat | R2.1 states it with no Noetherian hypothesis, so covers V; none |
| §2.3 *Needs:*: descent of the Picard space | SchemeAndStackFoundations §1.2 against §1.14a | §1.2 at this head: quasi-finite morphisms only; fppf descent of algebraic spaces is §1.14a | Added citation needed and right; none |
| Pins | manifest against README and docstring | Mathlib `9a422c5…`, Tau Ceti `f98bd9c…` on all three | Agree; none |

The rows of the previous review, of `70e695e`, for statements this change does not touch stand as written there.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 | SchemeAndStackFoundations §§1.2–1.9, 1.14a, 4.1, 0.9 | yes; §1.14a at this head and on `main` | yes: Artin's bootstrap and fppf descent of algebraic spaces | content moved out of §1.2 on `main` |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes | yes: flatness of Pic when dim Pic = h¹(O) − h²(O) on every geometric fibre, and the étale quotient by an open Pic^τ with base change; its own Check is the supersingular Enriques surface in characteristic two | locally Noetherian base there; §2.3 passes to any affine base by Noetherian approximation, as its own target; citation untouched by the change |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3, 2.5 | yes | yes: numerical triviality under field extension; Num(X/S) = Pic/Pic^τ; finite rank over a Noetherian base; Pic^τ over a field open, closed, of finite type, its points the numerically trivial classes | citation untouched |
| §2.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes (Layer R07.1) | yes: finite flat (locally free) group schemes over general bases, the carrier of the rank-two Pic^τ | a layer, not a unit; citation untouched |
| §2.3 | WeilConjectures §7.12 | yes | yes: the numerical Picard local system of a smooth proper surface, its finite rank, torsion-freeness and base-extension compatibility, with the rational cycle comparison into H² | citation untouched |
| §8.3a | AdicSpacesPartIII F0.6 | yes | yes: the comparison of towers with finite-type first-order ideal with formal schemes, and coherent modules as inverse systems | was F0.3; the comparison stands in F0.6 on `main` |
| §8.3a | AdicSpacesPartIII F0.7, F0.8 | yes | yes: the closed-fibre neighbourhood statement; Grothendieck's algebraization with an ample line | unchanged |
| §8.3a | AdicSpacesPartIII R2.1 | yes | yes: flatness from flatness modulo powers of an ideal | was R2.10, which now points to R2.1 for it |
| §8.3a | AdicSpacesPartIII R2.9 | yes | yes: smooth formal schemes | unchanged |
| §8.3a | EnriquesSurfaces E1a–E1f | yes: its guide defines E1a–E1f as §§1.1–1.6 | yes: §1.1 proves H²(T_S) = 0 for p > 2 and constructs a smooth projective lift over W(k) with a relatively ample sheaf; §§1.2–1.6 the Picard and numerical comparisons | characteristic different from two only, which is how §8.3a uses it; citation untouched |
| §8.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes (Layer R07.1) | yes: finite flat group schemes over general bases, for Pic^τ and the canonical double cover | a layer, not a unit; citation untouched |
| §8.3a | K3SurfacesAndSymplecticBoundedness §§1.1–1.3 | yes | yes: the unpolarized K3 predicate over any field in every characteristic, its invariance under field extension, projectivity over the base field | the cover itself is built in this roadmap (§8.1); the supplier gives the predicate it is tested against; citation untouched |
| §8.3a | SchemeAndStackFoundations §§4.1–4.6 | yes | yes: thickenings and lifting, Artinian coefficient rings, deformation functors, hulls, obstruction theories, deformations of smooth schemes and line bundles | citation untouched |
| Layer 8 Dependencies | AdicSpacesPartIII F0.6, F0.7, F0.8, R2.9, R2.1 | yes | yes, as above | |
| Scope and ownership; supplier contracts | AdicSpacesPartIII F0.6, F0.8, R2.1, R2.9, F0.7 | yes | yes, as above | |
| supplier contracts | AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3, 2.5, 3.7, 4.8–4.10 | yes | yes: §3.7 over a field with constant Num; §§4.8–4.10 over any field | SCH23 Theorems 1.3 and 2.1 opened |
| supplier contracts | NeronModelsAndSemistableAbelianVarietiesPartII §2.9 | yes | yes: descent of components under constant numerical Picard, finite field | |

### Counts

- Source locators checked in the changed text: 2, both right (SCH23 Theorem 1.3, line 262; Theorem 2.1, line 349). No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: the 17 rows above (8 of them citations of §§2.3 and 8.3a that the change leaves as they were); the cited-nowhere list for this README is empty.
- Library at the pin (Tau Ceti `f98bd9c`): `TauCeti.card_squareClasses_padic_two` in `TauCeti/NumberTheory/LocalField/SquareClass.lean` and the structure `IntegralLattice` in `TauCeti/LinearAlgebra/IntegralLattice/Basic.lean` both exist.
- Record: against the merge base, 9 layers kept, none retitled; one heading added (§8.2a), one removed (the unnumbered contracts subsection, which the description now names). `Suggested.lean`: two docstring lines changed, no declaration.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No `gap:` token and no "must provide" in the README.
- Title and description against this head (the live text): 24 READMEs and three `Suggested.lean` files changed, as it says; 32 + 2 = 34 closures as in the title; the Enriques sentences (citations, §8.2a, §8.4, the removed subsection, the pins, §§4.5, 4.7, 5.2 citing §2.9, the two stale supplier paragraphs) agree with the head. The renumbered citations of AdicSpacesPartIII and §1.14a are `main`'s text, not a change of this pull request.
- Overlap check: read EnriquesSurfaces, K3Surfaces, NeronModelsAndSemistableAbelianVarietiesPartII; nothing shared with the changed passages. Finite-field fibre-graph descent: NeronModelsAndSemistableAbelianVarietiesPartII §2.9; its form over any field: AlgebraicModuliForArithmeticGeometryPartII §§4.8–4.10. No open pull request drops an id this README cites; #4628 and #5417 change this folder and the description's merge-order block names both.

Source independence: changed passages only; 1 passage (the contract entry's description of SCH23 Theorems 1.3 and 2.1) compared with 1 source, none shared; largest share SCH23, as in the earlier reviews; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read in the previous review.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- The seeded sample was not read: none of its fifteen targets lies in a changed passage.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target", with no source cited that proves them.
