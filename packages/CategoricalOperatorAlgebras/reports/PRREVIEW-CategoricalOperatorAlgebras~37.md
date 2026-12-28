# Review of CategoricalOperatorAlgebras (pull request #9794 at 62d2d53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `ce70b86`. Checked at the pins: the five Tau Ceti declarations the CA2 Dependencies now name, the OperatorKTheory §2.3 citations in CA7 with their Katsura locators, and each claim of the rewritten module docstring. No statement changes, both units are rightly recorded as editorial, and there is no finding, so the folder is accepted. There are four small corrections, none blocking: two in changed or affected text (the README overview still denies that Tau Ceti has dagger and C*-categories; the CA2a bullet no longer lists the unitary dual functor as missing) and two in untouched text. Nothing is left for a human to decide.

## C01 — The README overview still says Tau Ceti has no dagger or C*-categories, which the new docstring and the CA2 Dependencies contradict

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 60: "Neither Mathlib nor the rest of Tau Ceti has dagger, C*- or W*-categories." The docstring this change writes in `Suggested.lean` (lines 17–20) says, correctly, that Tau Ceti has `TauCeti.DaggerCategory` (`TauCeti/CategoryTheory/Dagger/Basic.lean`), `TauCeti.DaggerMonoidalCategory` and `TauCeti.DaggerTensorFunctor` (`TauCeti/CategoryTheory/Dagger/Monoidal.lean`) and `TauCeti.CStarCategory` (`TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`), and the CA2 Dependencies paragraph the change edits names three of them. A reader of the two files gets opposite answers. Restricting the sentence to what is still missing would fix it, for instance "Neither Mathlib nor Tau Ceti has W*-categories; Tau Ceti has dagger, dagger monoidal and C*-categories."

## C02 — The CA2a bullet of the docstring no longer lists the unitary dual functor among what the pins lack, though neither library has one

`Suggested.lean`, lines 23–26. The bullet on `main` read "no C*-category, so no unitary multitensor category and no unitary dual functor"; the new one keeps only "no unitary multitensor category, and no grading groupoid for a nonsimple unit". A unitary dual functor is still declared in neither pin: the only occurrence of the phrase in either library is the Penneys bibliography line of `TauCeti/CategoryTheory/Dagger/Monoidal.lean`. For a simple unit the grading groupoid is the universal grading group Tau Ceti has, as the bullet says itself, so in that case the bullet no longer names the definition the statement lacks. Would "no unitary multitensor category or unitary dual functor, and no grading groupoid for a nonsimple unit" do?

## C03 — Untouched text: `Suggested.lean`, the CA7 and CA8 bullets say that neither library has operator K-theory

The CA7 bullet (line 42) and the CA8 bullet (lines 47–49) list "operator K-theory" among the missing carriers. Tau Ceti has `TauCeti.UnitizationKZero` (`TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.lean`) and `TauCeti.UnitizationKOne` (`TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.lean`), the K₀ and K₁ groups of a possibly nonunital algebra. Both headlines stay unstatable (no Cuntz–Pimsner or free graph algebra for CA7; no planar algebra or index for CA8); only the two lists are out of date. Dropping "operator K-theory" from both, in a separate pull request, would make them right.

## C04 — Untouched text: CA2 cites Subfactors sections with no section sign, and PivotalSpherical layers as a bare "Layer N"

`README.md`: the CA2 Dependencies paragraph (lines 689–690) writes "the Frobenius–Schur indicators of Layer 8 and the twist of Layer 10; Subfactors 5.1, 6.1–6.4 and 7.1–7.2", and CA2b's needs line and CA1's Dependencies write Subfactors ids the same way. The project's tools read a bare "Layer N" as this roadmap's own layer and drop an unsigned id once this roadmap gains a section of that number, so these supplier edges can be lost without notice. The forms that are read are `PivotalSpherical Layer 8`, `PivotalSpherical Layer 10`, `Subfactors §§5.1, 6.1–6.4 and 7.1–7.2` and `Subfactors §§1.1–1.2`. For a separate pull request.

## Verified sound

Previous review (same head, accepted, no findings): its four small corrections C01–C04 are not repaired, the head being the same; each was checked again at the pins and stands as written above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA7 route: B a full corner of `K_B(X⊕B)` gives a K-isomorphism (OperatorKTheory §2.3; Katsura Prop. B.3) | B = X = ℂ; non-full corner ℂ ⊂ ℂ⊕ℂ | `K_B(X⊕B)=M₂(ℂ)`, [1]↦[e₂₂], ℤ→ℤ iso; ℂ→ℂ⊕ℂ gives ℤ→ℤ², not onto | fullness needed and present; §2.3 σ-unital covers separable | none |
| CA7 route: general (B,X) by separable sub-pairs with §2.3 continuity | B = X = C₀(V), V uncountable discrete | K₀ = ⊕_V ℤ = colim over countable V′ of ⊕_(V′) ℤ; K₁ = 0 on both sides | holds; directed system is Katsura Lemma B.2 | none |
| CA7: K-theory of S(Λ,μ) by continuity over finite edge-subgraphs | infinite star, centre c | stage with n edges: ℤ^(n+1) ⊕ ℤ^(V minus n+1 vertices) = ℤ^(V), K₁ = 0; colimit ℤ^(V) | holds, no cardinality hypothesis | none |
| CA2e: split mono i has i†i invertible (`End.isStrictlyPositive_self_comp_dagger_iff`) | Hilb, i:ℂ→ℂ², 1↦(1,1); i = 0 | i†i = 2, invertible, i split by r = (1,0); i = 0: i†i = 0, not split | pin statement `f ≫ dagger f` strictly positive ↔ `IsSplitMono f` matches | none |
| CA2e: `CStarCategory.exists_split_iff` | e = [[1,1],[0,0]] on ℂ², i = e₁, r(x,y) = x+y | r∘i = 1, i∘r = e; range projection p = diag(1,0); v = e₁ isometry with vv† = p | holds for a non-self-adjoint idempotent | none |
| Docstring: Tau Ceti has dagger, dagger monoidal categories, dagger tensor functors, C*-categories | the four declarations opened | `class DaggerCategory`, `class DaggerMonoidalCategory`, `structure DaggerTensorFunctor`, `class CStarCategory`, all in namespace `TauCeti` | true | none |
| Docstring: neither library has a W*-category | search of both pins | 5 hits, all the Ghez–Lima–Roberts bibliography line; 0 declarations | true | none |
| Docstring CA2a bullet | search for unitary dual functor, grading groupoid, unitary multitensor | 0 declarations each (1 bibliography hit) | true, but omits the unitary dual functor | C02 |
| Docstring CA7 and CA8 bullets: "no operator K-theory" | `UnitizationKZero`, `UnitizationKOne` opened; Cuntz–Pimsner, planar algebra searched | K₀ and K₁ defined at the pin; 0 hits for the others | list out of date, headline still not statable | C03 |
| README line 60 | the same four declarations | README: none; pin: all four present | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA7 | OperatorKTheory §2.3 (Morita invariance and full-corner comparison) | on main, heading "2.3 Continuity, Morita invariance and cone sequences" | yes: Morita invariance for σ-unital algebras, agreement with full-corner maps | within CA7's stated needs, OperatorKTheory K1–K6 |
| CA7 | OperatorKTheory §2.3 (continuity, twice) | same | yes: continuity of K₀ and K₁ for C*-inductive systems, noninjective maps included | the second use is "§2.3's" after the name in the same sentence |
| CA2 (Dependencies) | PivotalSpherical Layers 0–6 and 9; Layer 8; Layer 10 | on main and at this head | yes | untouched clause; form in C04 |
| CA2 (Dependencies) | Subfactors 5.1, 6.1–6.4, 7.1–7.2 | on main | yes | untouched clause; form in C04 |

- Source locators checked against the text: 7, in Katsura (arXiv version, printed pages read from the running heads): Proposition 8.1, Proposition 8.2 and Definition 8.3 on p. 17 (`Katsura2004` lines 690–728), Theorem 8.6 on p. 18 (line 764), Lemma B.2 and Proposition B.3 on p. 23 (lines 998, 1010; the separable-then-general argument at lines 1014–1025), Proposition B.5 on p. 24 (line 1032). The seeded sample drew no target found by heading.
- Library declarations opened at the Tau Ceti pin: 9. `CategoryTheory.ObjectProperty.instCStarCategoryFullSubcategory` (`Analysis/CStarAlgebra/Category/Subcategory.lean`), `CategoryTheory.End.isStrictlyPositive_self_comp_dagger_iff` and `TauCeti.CStarCategory.exists_split_iff` (`Analysis/CStarAlgebra/Category/Idempotent.lean`), `TauCeti.DaggerMonoidalCategory`, `TauCeti.DaggerTensorFunctor`, `TauCeti.DaggerCategory`, `TauCeti.CStarCategory`, `TauCeti.UnitizationKZero`, `TauCeti.UnitizationKOne`. The five names added to the CA2 Dependencies are exactly those of CA2e's needs line, which the merge base already has.
- Cross-roadmap citations resolved: 2 in changed lines, 2 groups in the changed paragraph.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1111 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: no output and no warning; the file declares nothing, so there are no signatures to compare and the one-tactic probe does not apply.
- Record and fingerprints: no heading, layer, item or Lean declaration removed or renamed. CA2 `editorial` is right (the Dependencies gain inputs CA2e already names); CA7 `editorial` is right (the same supplier section under its heading's label). The description's "all eight changed sections" agrees with 2 here and 6 in PivotalSpherical. Outside the folder the pull request changes only PivotalSpherical and its record file. `metadata.toml` has `core = true`.
- Downstream use: CA2e's closure of ⟨X⟩ under ranges of projections, 3 clauses: C*-structure on ⟨X⟩ → `instCStarCategoryFullSubcategory`; i†i invertible for a split mono → `End.isStrictlyPositive_self_comp_dagger_iff`; unitary splitting → `CStarCategory.exists_split_iff`.
- Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical and QuantumGroups; nothing shared anew: the change adds no object, and QuantumGroups §0.1's C*-categories and unitary dual functor are unchanged on main. The two open revisions that conflict with this head have their order stated in the description (the second to merge is rebased onto the first).

Source independence: 3 passages compared with 1 source (changed passages only: the two CA7 route sentences against Katsura Appendix B, pp. 23–24, and the CA2 Dependencies sentence), none shared; the docstring passages describe the libraries and have no source counterpart; locators not recounted, the change adds none; arrangement not compared, no layer added, removed or reordered.

Research link: the changed text serves CA7 (Katsura's six-term sequence for C*-correspondences, J. Funct. Anal. 2004) and CA2e, within the roadmap's programme on Penneys's unitary dual functors (2020), Q-system completion (Chen–Hernández Palomares–Jones–Penneys 2021) and planar-algebra C*-towers (Hartglass–Penneys 2014); rests on the README and Katsura's text as read.

Scope: mainstream mathematics — the change adds no section, target or source. The roadmap's sources include Katsura, J. Funct. Anal. 217 (2004), 366–401, and Penneys, Higher Structures 4 (2020), 22–56; both venues were verified from their Crossref records. Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
