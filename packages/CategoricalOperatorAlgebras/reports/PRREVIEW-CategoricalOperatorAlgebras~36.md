# Review of CategoricalOperatorAlgebras (pull request #9794 at 62d2d53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `ce70b86`. It checked the five Tau Ceti declarations the CA2 Dependencies now name, the OperatorKTheory §2.3 citation in CA7 with its Katsura locators, and each claim of the rewritten module docstring, all at the pins; no statement changes, both units are rightly recorded as editorial, and there is no finding, so the folder is accepted. Of four small corrections, two concern changed or affected text (the README overview still says Tau Ceti has no dagger or C*-categories, and the CA2a bullet no longer lists unitary dual functors as missing) and two are in untouched text. Nothing is left for a human to decide.

## C01 — The README overview still says Tau Ceti has no dagger or C*-categories, which the new docstring and the CA2 Dependencies contradict

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 60: "Neither Mathlib nor the rest of Tau Ceti has dagger, C*- or W*-categories." The docstring this change writes in `Suggested.lean` (lines 17–20) says, correctly, that Tau Ceti has `TauCeti.DaggerCategory`, `TauCeti.DaggerMonoidalCategory`, `TauCeti.DaggerTensorFunctor` and `TauCeti.CStarCategory` (in `TauCeti/CategoryTheory/Dagger/Basic.lean`, `TauCeti/CategoryTheory/Dagger/Monoidal.lean` and `TauCeti/Analysis/CStarAlgebra/Category/Basic.lean` at the pin). The CA2 Dependencies paragraph the change edits names three of them, so the README and the Lean file now contradict each other. Restricting the sentence to W*-categories would fix it, for instance "Neither Mathlib nor Tau Ceti has W*-categories; Tau Ceti has dagger, dagger monoidal and C*-categories."

## C02 — The CA2a bullet of the docstring no longer lists unitary dual functors among what the pins lack, though neither library has one

`Suggested.lean`, lines 23–26. The old bullet read "no C*-category, so no unitary multitensor category and no unitary dual functor". The new one keeps only "no unitary multitensor category, and no grading groupoid for a nonsimple unit". The unitary dual functor is still missing. No declaration of either pin mentions one, and Tau Ceti's `TauCeti/CategoryTheory/Monoidal/Rigid/DualFunctor.lean` is the dual functor of a rigid category, with no dagger. For a simple unit the grading groupoid is Tau Ceti's universal grading group, as the bullet itself says. So for that case the bullet no longer names the definition the statement actually lacks. Would "no unitary dual functor or unitary multitensor category, and no grading groupoid for a nonsimple unit" do?

## C03 — Untouched text: `Suggested.lean`, the CA7 and CA8 bullets say that neither library has operator K-theory

The CA7 bullet (line 42) and the CA8 bullet (lines 47–49) list "operator K-theory" among the missing carriers. Tau Ceti has `TauCeti.UnitizationKZero` (`TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.lean`) and `TauCeti.UnitizationKOne` (`TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.lean`). These are the K₀ and K₁ groups of a possibly nonunital C*-algebra, and their homotopy invariance is in `TauCeti/Analysis/CStarAlgebra/Homotopy/KTheory.lean`. Both headlines remain unstatable, since there is no Cuntz–Pimsner or free-graph algebra for CA7 and no planar algebra or index for CA8. Only the two lists are wrong: drop "operator K-theory" from both. This belongs in a separate pull request.

## C04 — Untouched text: CA2 cites Subfactors sections with no section sign, and PivotalSpherical layers as bare "Layer N"

`README.md`: the CA2 Dependencies paragraph (line 690) and CA2b's needs line (line 616) write "Subfactors 5.1, 6.1–6.4 and 7.1–7.2". CA1's Dependencies (line 297) writes "Subfactors 1.1–1.2". The CA2 Dependencies (lines 689–690) and CA2a's needs line (line 501) write "the Frobenius–Schur indicators of Layer 8" and "the twist of Layer 10" after a PivotalSpherical list. The project's tools drop an id with no sign of its own after a bare opener once the citing roadmap gains a section of that number, and they read a bare "Layer N" as the citing roadmap's own, so these supplier edges are fragile. The forms the tools read are `Subfactors §§5.1, 6.1–6.4 and 7.1–7.2`, `Subfactors §§1.1–1.2`, `PivotalSpherical Layer 8` and `PivotalSpherical Layer 10`. This belongs in a separate pull request.

## Verified sound

Previous review (of #6764's revision at f894fa4; findings none). Its C02, about the README's line on dagger and C*-categories, is not repaired at this head. This change's docstring now contradicts that line, so it is raised above as C01. Its N04, the untouched "OperatorKTheory K2.3" citations, is repaired: CA7 reads "OperatorKTheory §2.3's Morita invariance and full-corner comparison" and "OperatorKTheory §2.3's continuity". Its C01 and N01–N03 concern #6764's own text and CA10c, which this head does not contain.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA7 route: full corner B ⊂ `K_B(X⊕B)` is a K-isomorphism (OperatorKTheory §2.3, Katsura Prop. B.3) | B = X = ℂ; non-full corner ℂ ⊂ ℂ⊕ℂ | `K_B(X⊕B)=M₂(ℂ)`, [1]↦[e₂₂]: ℤ→ℤ iso; ℂ→ℂ⊕ℂ gives ℤ→ℤ², not onto | fullness needed and stated; §2.3 covers σ-unital ⊇ separable | none |
| CA7 route: general (B,X) by separable sub-pairs and §2.3 continuity | B = C₀(V), V uncountable | K₀ = ⊕_V ℤ = colim of ⊕_(V′) ℤ over countable V′; K₁ = 0 both sides | holds; directed system as Katsura Lemma B.2 | none |
| CA7: K-theory of S(Λ,μ) by continuity over finite edge-subgraphs | infinite star; stage = finite graph algebra ⊕ C₀(rest) | each stage K₀ = ℤ^(V_fin) ⊕ ℤ^(V∖V_fin) = ℤ^(V), K₁ = 0; colimit ℤ^(V) | holds, no cardinality bound | none |
| CA2e route: split mono i gives i†i invertible (`End.isStrictlyPositive_self_comp_dagger_iff`) | Hilb, i: ℂ→ℂ², 1↦(1,1); i = 0 | i†i = 2, polar part (1,1)/√2 isometry; zero map gives 0, not invertible, not split | categorical `f ≫ dagger f` = operator f†f, as README | none |
| CA2e route: `CStarCategory.exists_split_iff` | e = [[1,1],[0,0]] on ℂ², i = e₁, r(x,y) = x+y | r∘i = 1, i∘r = e; range projection p = [[1,0],[0,0]]: ep = p, pe = e; v = e₁, vv† = p | holds for non-self-adjoint e | none |
| Docstring: Tau Ceti has dagger, dagger monoidal, dagger tensor functors, C*-categories | the four classes opened at the pin | `class DaggerCategory`, `class DaggerMonoidalCategory`, `structure DaggerTensorFunctor`, `class CStarCategory` all in `TauCeti` namespace | true | none |
| Docstring: neither library has a W*-category | search of both pins | W*-categories occur only in bibliography lines (Ghez–Lima–Roberts) | true | none |
| Docstring CA2a bullet: missing carriers | search: grading groupoid, unitary multitensor, unitary dual functor | 0 declarations each; grading group exists for simple unit | bullet true but drops unitary dual functor | C02 |
| Docstring CA7/CA8 bullets: "no operator K-theory" | `UnitizationKZero`, `UnitizationKOne` opened | K₀, K₁ of nonunital C*-algebras exist; Cuntz–Pimsner and planar algebras: 0 hits | list wrong, conclusion (not statable) holds | C03 |
| README line 60 against the pin | same four classes | README: none; pin: dagger and C*-categories present | false at pin | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA7 | OperatorKTheory §2.3 (Morita invariance, full-corner comparison) | on main, "2.3 Continuity, Morita invariance and cone sequences" | yes: Morita invariance for σ-unital algebras, agreement with full-corner maps | same text at merge base; within CA7's needs "OperatorKTheory K1–K6" |
| CA7 | OperatorKTheory §2.3 (continuity, twice) | same | yes: continuity of K₀, K₁ for C*-inductive systems, noninjective maps included | second use bare "§2.3's" after the roadmap name in the same sentence |
| CA2 (Dependencies) | PivotalSpherical Layers 0–6 and 9 | on main; Layers 0, 1, 4 as supplier-contract groups, 2, 3, 5, 6, 9 as headings | yes | untouched clause |
| CA2 (Dependencies) | PivotalSpherical Layer 8 (indicators), Layer 10 (twist) | §8.4 "Indicators"; Layer 10 "balanced, ribbon and the centre" | yes | written as bare "Layer N" (C04) |
| CA2 (Dependencies) | Subfactors 5.1, 6.1–6.4, 7.1–7.2 | all seven headings on main | yes | unsigned list (C04) |

- Source locators checked against the text: 7, all in Katsura arXiv v3, the version the README names: Lemma B.2 and Proposition B.3 on printed p. 23 (`Katsura2004` lines 998–1025), Proposition B.5 on p. 24 (line 1032), Propositions 8.1–8.2 and Definition 8.3 on p. 17 (lines 715–728), Theorem 8.6 on p. 18 (line 764). The seeded sample drew no target found by heading.
- Library declarations opened at the Tau Ceti pin: `CategoryTheory.ObjectProperty.instCStarCategoryFullSubcategory` (`Analysis/CStarAlgebra/Category/Subcategory.lean`), `CategoryTheory.End.isStrictlyPositive_self_comp_dagger_iff` and `TauCeti.CStarCategory.exists_split_iff` (`Analysis/CStarAlgebra/Category/Idempotent.lean`), `TauCeti.DaggerMonoidalCategory` and `TauCeti.DaggerTensorFunctor` (`CategoryTheory/Dagger/Monoidal.lean`), `TauCeti.DaggerCategory`, `TauCeti.CStarCategory`, `TauCeti.UnitizationKZero` and `TauCeti.UnitizationKOne`. All names and namespaces are as written. The five names in the CA2 Dependencies are exactly those on CA2e's needs line.
- Cross-roadmap citations resolved: 2 in changed lines (OperatorKTheory §2.3) and 3 groups in the changed paragraph. None of this roadmap's text cites `TauCeti.leftDim_ne_zero_of_simple`, the PivotalSpherical contract name the pull request corrects.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 158 roadmaps, 1036 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`. A hand rerun of the full gate lists PivotalSpherical as outside the folder, but it is the pull request's own second folder, reviewed on its own.
- Elaboration of `Suggested.lean`: no output, no warning; it declares nothing, so there are no signatures to compare. The one-tactic probe does not apply.
- Record: no layer, section or item of the README at the merge base is removed, renamed or renumbered (0 headings changed), and no Lean declaration changed. Fingerprints: CA2 `editorial` is right, because only the Dependencies paragraph gains the inputs CA2e already names. CA7 `editorial` is right, because it relabels the same supplier section with the same content. No file outside the pull request's two folders and its record changed.
- Downstream use: CA2e's first bullet (⟨X⟩ closed under ranges of projections), 3 clauses: C*-structure on ⟨X⟩ → `instCStarCategoryFullSubcategory`; i†i invertible for split mono → `End.isStrictlyPositive_self_comp_dagger_iff`; unitary splitting → `CStarCategory.exists_split_iff`.
- Filed text: none found.

Overlap check: read the scope sections of Subfactors, PivotalSpherical and QuantumGroups. The change adds no object. QuantumGroups §0.1's ownership of C*-categories and the unitary dual functor, consumed by CA1a–CA2a, is on main and unchanged. Nothing is shared anew. The open revisions #6764 and #6785 conflict with this head in `Suggested.lean` (and #6785 in `README.md`). The description fixes their order: whichever merges second is rebased onto the first.

Source independence: 3 changed passages compared (changed passages only: the two CA7 route sentences against Katsura Appendix B, pp. 23–24, and the CA2 Dependencies sentence) with 1 source, none shared; the docstring passages describe the libraries and have no source counterpart. Locators by source were not recounted, since the change adds or moves none. Arrangement not compared: no layer added, removed or reordered.

Research link: the changed text serves CA7 (Katsura's six-term sequence for C*-correspondences, J. Funct. Anal. 2004) and CA2e, within the roadmap's programme on Penneys's unitary dual functors (Higher Structures 2020), Q-system completion (Chen–Hernández Palomares–Jones–Penneys) and planar-algebra towers (Hartglass–Penneys). This rests on the README and Katsura arXiv v3 as read.

Scope: mainstream mathematics — the change adds no section, target or source. The roadmap's sources include Katsura, J. Funct. Anal. 217 (2004), 366–401, and Penneys, Higher Structures 4 (2020), 22–56; both venues were verified from their Crossref records. Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
