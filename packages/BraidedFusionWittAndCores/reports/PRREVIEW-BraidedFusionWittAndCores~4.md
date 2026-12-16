# Review of BraidedFusionWittAndCores (pull request #6418 at 0e3dde0)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the 25 changed lines introduce no new problem. The supplier contract no longer calls the action of G on the neutral component faithful; it now gives the grading as faithful for nondegenerate input and the image Γ of the action, and 4.1 has a Check on Rep(G) that pins this down. There are no small corrections and no format notes; one ownership question, carried from the previous review, is left to the human reviewers.

## Previous findings

- R01 — repaired: the contract now reads "de-equivariantization, its G-grading (faithful when the original braided category is nondegenerate) and the action of G on the neutral component, whose image is the Γ retained in §4.1"; 4.1 adds the Rep(G) Check.
- C01 — repaired: the needs line of 4.2 is "§4.1; §§0.1–0.2; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2"; it no longer cites §1.1, which stays under nondegeneracy.
- C02 — repaired: Scope says the Gauss-sign homomorphism to ℤ/8 and the Lagrangian criterion "remain in that successor's charter" and "are not prerequisites or implementation targets of this roadmap".
- C03 — repaired: the description has no revision-head line and now states the core-action correction, the Rep(G) control and the successor's remaining charter.
- N01 — repaired: the Source line of 4.2 ends at "§5.5.2."
- N02 — repaired: `CategoryTheory.IsCommMonObj` and the four `TauCeti.FiniteQuadraticModule…` names are written in full and in code font in 0.1, 3.2 and the contracts.
- N03 — repaired: the docstring is titled "target signatures" and says "The roadmap is `README.md`; this file is not the roadmap."

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 4.1 Check: C=E=Rep(G), G≠1 | G=ℤ/2; G=S₃ | E maximal Tannakian; E′=C; core=(E′)_G=Vec; Aut^br(Vec)=1 so Γ=1; grading of C_G=Vec supported at e only | true; action and grading both non-faithful |
| Contract: grading faithful when D nondegenerate; Γ = image of G | D=Z(Vec_G), E=Rep(G); D=Rep(G) | D_G=Vec_G, support all of G; D_G=Vec, support {e} | agrees with supplier §3.2 (faithful iff Rep(G)∩D′=Vec: Vec vs Rep(G)) |
| 4.2 dimension formula (needs line changed) | C=Rep(G), E=C; C=sVec, E=Vec; C=Z(Vec_G), E=Rep(G) | \|G\|/\|G\|=\|G\|·\|G\|/\|G\|²=1; 2/1=2·1/1=2; \|G\|/\|G\|=\|G\|²·1/\|G\|²=1 | both equalities hold; uses supplier §2.1, not §1.1 |
| 4.2 core nondegenerate iff C′ Tannakian | Rep(G); sVec | core Vec, C′=Rep(G) Tannakian; core sVec degenerate, C′=sVec not Tannakian | DGNO Prop. 5.14, Cor. 5.15 |
| 4.2 independence with Γ | DGNO Thm 5.9 read | equivalence of fibre categories carrying Γ_(E₁) onto Γ_(E₂) | as stated ("conjugate identified images") |
| Scope: successor's charter | IntegralLattices Scope table | successor row lists orthogonal sum, metabolic reduction, Gauss-sign map to ℤ/8, Lagrangian criterion | the two items named here are in that row |

The rows of the previous review for statements this change does not touch stand as in that review, of `0ea6730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres §0.1 | yes | yes | needs line changed in font only |
| 0.1 | TensorGroupActionsAndEquivariantization §0.3 | yes | yes | |
| 3.2 | IntegralLattices 1G–1H | yes | yes | names the four declarations |
| 3.2 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 3.2 | BraidedFusionAndModularData §§3.1, 4.1 | yes | yes | at this head |
| 3.2 | PivotalSpherical §6.3 | yes | yes | over ℂ |
| 4.1 | BraidedFusionAndModularData §§0.1, 4.2 | yes | yes | |
| 4.1 | TannakianCategories §4.4 | yes | partly | finiteness of G is 4.1's own step, as before |
| 4.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | §3.1 grading "not required faithful"; §3.2 faithful for nondegenerate D |
| 4.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes | yes | §2.1 gives FPdim(E′)/\|G\| |

- Source locators checked against the text this round: 7, all DGNO (Definition 5.8, Theorem 5.9, Remark 5.10, Proposition 4.56(i), Proposition 5.14, Corollary 5.15, §5.5.2; DGNO lines 2601, 2820–2844, 2924–2950), the locators of the two sections the diff touches in Layer 4.
- Library declarations opened at the pin: `CategoryTheory.MonObj` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`), `CategoryTheory.IsCommMonObj`; `TauCeti.FiniteQuadraticModule.IsMetabolic` (`…/FiniteBilinearModule/Metabolic.lean`), `primaryDecomposition` (`…/Primary/Decomposition.lean`), `nonempty_isometry_iff_bilinear_isometry_and_gaussSign_eq` (`…/Comparison.lean`).
- Cross-roadmap citations resolved: 10 rows above, on main or at this head.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own eight roadmap folders is changed.
- Title and description read against this head: no sentence contradicted.

Overlap check: read FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionAndModularData (and TensorGroupActionsAndEquivariantization, IntegralLattices); metric groups: ConcreteFusionCategories §2.1; finite quadratic modules and their classification: Tau Ceti and IntegralLattices 1G–1H, cited; their Witt quotient with its categorical comparison: here (§3.2), with the Gauss-sign homomorphism and Lagrangian criterion left to the successor IntegralLattices names; neutral component = (E′)_G: TensorGroupActionsAndEquivariantization §3.2, cited.

Source independence: changed passages only; 3 passages (the Check of 4.1, the Scope sentences, the contract sentence) compared with 1 source (DGNO §§4.4.10, 5.4–5.5), none shared; largest share DMNO, 28 of 43 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010). Rests on the README's References and on those texts, read at the locators above.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- IntegralLattices (on main, Scope table) assigns the Witt group of finite quadratic modules, including orthogonal sum and metabolic reduction, to a successor it names `FiniteQuadraticModuleWittTheory`; this README's Scope claims the quotient and leaves that successor two items. No roadmap of that name exists on main or in an open pull request.
