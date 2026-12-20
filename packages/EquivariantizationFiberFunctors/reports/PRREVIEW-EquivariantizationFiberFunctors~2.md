# Review of EquivariantizationFiberFunctors (pull request #6843 at 5e99562)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduced no new problem. `Suggested.lean` now states six targets of 0.3 on the pinned `TauCeti.IsFactorSet`, `TauCeti.twistedMonoidAlgebra` and `TauCeti.schurMultiplier`; each is true on the instances computed below, none is in the pinned libraries, and none closes in one tactic. The renumbered locators into GGM, GM and MM agree with the arXiv texts. One small correction and no format note; nothing is left for a human to decide beyond the final approval.

## C01 — Section 0.3 does not say that four of its Lean targets hold under weaker hypotheses than the Conventions fix

The Conventions fix `k` algebraically closed of characteristic zero and `H` finite, and 0.3 states every target in that setting. The Lean file states `isSimpleRing_twistedMonoidAlgebra_iff` and `natCard_isSquare_of_isSimpleRing` without characteristic zero, `nonempty_algEquiv_inv_mulOpposite` and `isSimpleRing_twistedMonoidAlgebra_one_iff` for any group over any field, and `subsingleton_schurMultiplier_of_isCyclic` without characteristic zero. All five are true as stated (the rows below), so nothing is wrong; but a reader comparing the prose with the signatures cannot tell whether the wider form is intended. One clause in 0.3 would settle it, for example that only the semisimplicity statement uses characteristic zero and that the inversion and trivial-cocycle comparisons need neither finiteness nor algebraic closedness.

## Previous findings

- R01 — repaired: `IsNormalizedScalarCocycle` and `inverseScalarCocycle_normalized` are gone; the file imports `TauCeti.Algebra.MonoidAlgebra.Twisted.Basic` and states its targets on `[IsFactorSet α]`; 0.3 says "no second cocycle predicate is introduced".
- C01 — repaired: the two `changeScalarCocycle` theorems are removed; 2.1 names the coboundary hypothesis of `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary` and concludes `k_(α')[H_X]≃k_α[H_X]`.
- C02 — repaired: the module docstring names the headlines of §3.1, §3.3, §4.3 and §4.4 as not stated and the three missing carriers.
- C03 — repaired: every TeX label is replaced by the arXiv number; each was checked against the text (counts below).
- C04 — repaired: 0.1 and 4.1 each say that ConcreteFusionCategories §3.3 is the Tambara–Yamagami case and that the section here is the general statement.
- C05 — repaired: 4.2 no longer needs FusionExtensionsAndBrauerPicard §4.1; the contract says the crossed carrier is TensorGroupActionsAndEquivariantization §3.1 and that no `O₃/O₄` classification is used.
- N01 — repaired: all six Lean names appear in 0.3, and the docstring opens "Fiber functors on equivariantizations: target signatures".
- N02 — repaired: "until their suppliers exist" and "not independently qualified here" are gone.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_twistedMonoidAlgebra` (finite `G`, char 0) | `G = 1`; `C₂`, trivial `α`; `C₂×C₂`, `α = (−1)^{bc}` | `k`; `k×k`; `M₂(k)`: all semisimple. Char 2, `C₂`: `k[x]/(x²)` not semisimple, excluded by `CharZero` | true; hypothesis needed and present | none |
| `isSimpleRing_twistedMonoidAlgebra_iff` (finite `G`, `k` alg. closed) | `G = 1`; `C₂` in char ≠ 2 and char 2; `C₂×C₂` twisted; `n = 0` | `k ≃ M₁`: both true; `k×k`, `k[x]/(x²)`: not simple, dim 2 not a square: both false; `M₂`: both true; `M₀ = 0` cannot equal a nonzero algebra | true in both directions | none |
| `nonempty_algEquiv_inv_mulOpposite` | map `e'_g ↦ op(e_g⁻¹)`; `C₂×C₂` twisted | `e'_g e'_h = α(g,h)⁻¹e'_{gh} ↦ α(g,h)⁻¹e_{gh}⁻¹ = (e_g e_h)⁻¹ = e_h⁻¹e_g⁻¹`; `e_g⁻¹ = α(g,g⁻¹)⁻¹e_{g⁻¹}`, a basis; `M₂ ≃ M₂ᵒᵖ` | true, for any group and field | none |
| `natCard_isSquare_of_isSimpleRing` | `C₂×C₂` twisted; `C₂`; `G = 1` | `dim = |G| = n²`: `4 = 2²`; `C₂` never simple (vacuous); `1 = 1²` | true | none |
| `isSimpleRing_twistedMonoidAlgebra_one_iff` | `G = 1`; `C₂` (char 2 too); `G = ℤ` | `k` simple, `G` subsingleton; augmentation ideal proper and nonzero; `k[t,t⁻¹]` not simple | true in both directions, infinite `G` included | C01 |
| `subsingleton_schurMultiplier_of_isCyclic` | `H = 1`; `C_n`, char 0 and char `p ∣ n` | `H²(C_n,kˣ) = kˣ/(kˣ)ⁿ = 1` since `xⁿ = a` has a root in every algebraically closed field | true; the trivial action is the one in the pinned definition | none |
| 2.1 change of choices against `equivOfCoboundary` | `α' = b_g b_h b_{gh}⁻¹ α` | `α'(g,h) b(gh) = α(g,h) b(g) b(h)`: the pinned hypothesis with `β = α'`, `c = b`; conclusion `k_(α')[G] ≃ k_α[G]` | README sentence agrees with the pin | none |
| 0.3 conjugation against `domCongr` | `e : H ≃* aHa⁻¹` | pinned hypothesis `α a b = β (e a) (e b)` is the transported cocycle | agrees | none |
| locators of 0.1–0.5, 1.1–1.4, 2.1–2.3, 3.1–3.2, 4.1–4.4 | each number against the arXiv text | GGM Prop. 3.1, 2.2, Def. 2.3, Thm 2.4, Def. 3.2, (7)–(9), Props 3.3–3.4, Cors 3.5, 3.7, Thm 3.6, Defs 5.1–5.2, Remark 5.3, Thm 5.4, Cor. 5.5, (2)–(6) all carry the cited content | agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `86c18bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3, 1.1, 2.1–2.2 | yes | yes | needs line unchanged |
| 0.1 | TensorMoritaAndCentres §0.2 | yes | yes | |
| 0.1 | ConcreteFusionCategories §3.3 (prose) | yes | yes | `C = TY(A,χ,τ)`, modules from both subgroups of `C₂` |
| 0.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1 | yes | yes | needs line unchanged; induction and both adjunctions in §1.1 |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1, 0.3 | yes | yes | needs line unchanged |
| 0.3 | RepresentationTheory.InductionRestriction §§7.1–7.4 | yes | yes | factor sets, twisted algebra coordinates |
| 0.3 | RepresentationTheory.CharacterTheory §§2.1–2.3 | yes | yes | Wedderburn and the count |
| 0.3 | CohomologyOfGroups §6.1 | yes | yes | normalized cochains |
| 0.4 | TensorMoritaAndCentres §§2.1–2.2 | yes | yes | needs line unchanged; balanced products |
| 0.4 | FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2, 3.2 | yes | yes | needs line unchanged |
| 0.5 | FiniteTensorAndExactModuleCategories §2.1 | yes | yes | needs line unchanged; components |
| 1.1 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.3 | yes | yes | needs line unchanged; action, module transport, crossed product |
| 1.1 | FiniteTensorAndExactModuleCategories §§1.1, 2.2 | yes | yes | needs line unchanged |
| 1.2 | TensorGroupActionsAndEquivariantization §§1.1, 1.3 | yes | yes | needs line unchanged; Morita comparison |
| 1.2 | TensorMoritaAndCentres §§0.2, 2.2 | yes | yes | needs line unchanged |
| 1.2 | FiniteTensorAndExactModuleCategories §2.1 | yes | yes | needs line unchanged |
| 1.3 | TensorGroupActionsAndEquivariantization §1.3 | yes | yes | needs line unchanged |
| 1.3 | TensorMoritaAndCentres §2.2 | yes | yes | needs line unchanged |
| 1.4 | TensorGroupActionsAndEquivariantization §1.3 | yes | yes | needs line unchanged |
| 2.1 | TensorGroupActionsAndEquivariantization §0.1 | yes | yes | |
| 2.1 | CohomologyOfGroups §6.1 | yes | yes | |
| 2.2 | RepresentationTheory.InductionRestriction §§7.1–7.4 | yes | yes | needs line unchanged |
| 2.3 | FiniteTensorAndExactModuleCategories §0.1 | yes | yes | needs line unchanged |
| 3.2 | CohomologyOfGroups §6.1 | yes | yes | needs line unchanged |
| 3.3 | NonsymmetricTannakaReconstruction §§1.1–1.3, 2.1–2.4 | yes | yes | needs line unchanged; coend, bialgebra, antipode, both duals |
| 3.3 | TensorGroupActionsAndEquivariantization §1.1 | yes | yes | needs line unchanged |
| 3.3 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | needs line unchanged; Frobenius–Perron dimension |
| 4.1 | FusionExtensionsAndBrauerPicard §2.1 | yes | yes | components of a faithful grading |
| 4.1 | FiniteTensorAndExactModuleCategories §§2.1–2.2 | yes | yes | |
| 4.1 | ConcreteFusionCategories §3.3 (prose) | yes | yes | induction for the trivial subgroup, extension for `C₂` |
| 4.2 | TensorGroupActionsAndEquivariantization §§0.1, 3.1 | yes | yes | crossed carrier; §4.1 of FusionExtensionsAndBrauerPicard no longer cited |
| 4.3 | TensorGroupActionsAndEquivariantization §3.1 | yes | yes | needs line unchanged |

- Source locators checked against the text: 22 in GGM, 5 in GM (Definition 3.1, (3.2)–(3.3), Lemma 3.3, Proposition 3.4, (3.5)), 10 in MM (Propositions 4.2–4.3, Lemmas 4.4–4.5, 5.1–5.2, 5.11, Definition 5.10, Proposition 5.12, Theorem 5.13); all agree.
- Library declarations opened at the pin: `TauCeti.IsFactorSet`, `IsFactorSet.inv`, `twistedMonoidAlgebra`, `TwistedMonoidAlgebra.domCongr`, `equivOfCoboundary` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`); `TauCeti.schurMultiplier` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/SchurMultiplier.lean`) and its `Torsion.lean`; Mathlib `IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed` (`Mathlib/RingTheory/SimpleModule/IsAlgClosed.lean`).
- Duplication: the pinned Tau Ceti has no semisimplicity, simplicity, opposite-algebra or cyclic-vanishing statement for twisted algebras or the Schur multiplier (searched the `Twisted` and `ProjectiveRepresentation` folders); Mathlib's Wedderburn theorem gives only the forward direction of the matrix criterion and needs a finite-dimensionality instance the pin does not supply.
- One-tactic probe on a copy: `infer_instance`, `simp` and `exact?` close none of the six theorems.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; the six elaborated types were compared with 0.3, and `[IsFactorSet α]` is present in the four that use `α`.
- Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- The worker's automatic checks all passed. No file outside the folder is changed.
- The pull request's title and description agree with this head (new roadmap, 19 targets, validation stated at `5e99562`).

Overlap check: read ConcreteFusionCategories and FusionExtensionsAndBrauerPicard again where the change cites them (TensorGroupActionsAndEquivariantization as in the previous review); ConcreteFusionCategories §3.3 owns the Tambara–Yamagami instances of 0.1 and 4.1, this roadmap the general statements, now said in both sections; nothing else shared.

Source independence: changed passages only; 6 passages compared with 3 sources (GGM, GM, MM), none shared beyond formulas; largest share GGM, 27 of 48 locators; the diff adds, removes or reorders no layer, so the contents were not compared again (independent in the previous review).

Research link: The headline is Theorem 3.6 of Galindo–Gallego–Morales (2026), built on Galindo–Mombelli (2012) and Mejía Castaño–Mombelli (2020) and applied there to Nikshych's Hopf algebras and the gaugings of Green–Nikshych (2025); rests on GGM §§1, 5, read.

Scope: mainstream mathematics — tensor categories and Hopf algebras. Headlines are in Galindo–Gallego–Morales, arXiv:2607.10525v1, an unpublished preprint, counted with refereed literature stating its notions: Galindo–Mombelli, Selecta Math. 18 (2012); Mejía Castaño–Mombelli, Comm. Algebra 48 (2020); Tambara, J. Math. Soc. Japan 53 (2001); EGNO, AMS 2015. Venues read in GGM's bibliography. No author matches the pull request's.

## Not verifiable

- Tambara 2001, Theorem 4.1 and Proposition 5.2: the text was not read; the citation is unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
