# Review of CategoricalOperatorAlgebras (pull request #6764 at a09507f)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 35 changed lines since `8cfa2e6`. The one added section, CA2d (every braiding of a unitary fusion category is unitary), was read against Galindo's Theorem 3.2 in arXiv:1209.2022v3, recomputed on four instances, and its route checked input by input; the statement and its Check are true. Changes are needed on two points: the route's main input, the equivalence of the unitary centre with the centre, is named only by a phrase although CA6 and CA10 of this roadmap own it, and the theorem is statable at the pins but absent from `Suggested.lean`. There are three small corrections (one in untouched text) and four format notes (one in untouched text), none blocking; one point on the source's corrected proof is left to the human reviewers.

## R01 (P2) — CA2d's route rests on the equivalence of the unitary centre with the centre, which its needs line names only as "used in Galindo" and which CA6 and CA10 of this roadmap own

An implementer scheduled from the needs line of CA2d (`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, lines 641–642) is given CA1a, CA2a and two Mathlib names, and then "the unitary-centre equivalence and unitary replacement used in Galindo, Theorem 3.2". That equivalence is the whole depth of the theorem, and Galindo does not prove it: the proof of Theorem 3.2 takes it from two other papers (Galindo–Hong–Rowell, Proposition 5.24, and Müger, Theorem 6.4; `Galindo2014` lines 138–139). Neither CA1a nor CA2a states it, and neither defines the unitary centre. This roadmap does both, later: CA6 defines `Z†(C)` as the full subcategory of `Center C` with unitary half-braiding components (lines 1078–1081), and CA10 has the target "prove every object of `Center C` isomorphic to one with unitary half-braiding, so that the unitary centre Z†(C) is equivalent to `Center C`" (lines 2258–2261), by the tube algebra. So CA2d, as placed and as cited, can be started before the one statement it needs exists.

The smallest change: put CA6 and CA10 on the needs line in place of the phrase, and say that the "unitary replacement" is the unitary `f(f†f)^(−1/2)` of an isomorphism f, from the C*-algebra structure on `End(X)` of CA1a and Mathlib's continuous functional calculus. This makes no cycle among sections (the needs lines of CA6 and CA10 list CA1a, CA2a and CA2a, CA6, CA9, not CA2d). Two things then need a sentence. CA10 is written for a unitary fusion C fixed inside `Bim(R)`, while CA2d and its consumer need every unitary fusion category; the passage on the centre uses only the tube algebra on `Hom_C`, and CA2d should say that this is the part it uses and at what generality. And the layer CA2 would then depend on CA6 and CA10, which depend on CA2a; if that is unwanted, the section would sit at the end of CA10, where it can first be done, under an id of that layer.

## R02 (P2) — The theorem of CA2d can be stated at the pins and `Suggested.lean` does not state it

CA2d is the one theorem this change adds, and it is added so that another roadmap can consume it; the acceptance test of the folder still declares nothing, so the finished roadmap would pass it without proving the theorem. The module docstring's reason (`TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean`, lines 17–18: neither library "has a dagger category, C*-category or W*-category") does not hold for this theorem: the pinned Tau Ceti has `TauCeti.DaggerCategory` and `TauCeti.IsUnitary` (`TauCeti/CategoryTheory/Dagger/Basic.lean`), `TauCeti.DaggerMonoidalCategory` (`TauCeti/CategoryTheory/Dagger/Monoidal.lean`) and `TauCeti.CStarCategory` (`TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`). The following elaborated at the pins in a scratch file, with `sorry` the only warning, and its elaborated type keeps all eighteen instance binders:

```lean
import TauCeti.Analysis.CStarAlgebra.Category.Basic
import TauCeti.CategoryTheory.Dagger.Monoidal
import TauCeti.CategoryTheory.Monoidal.Pivotal.PseudoUnitary.Basic
open CategoryTheory CategoryTheory.Limits MonoidalCategory TauCeti
universe u v
theorem braiding_unitary (C : Type u) [Category.{v} C] [Abelian C]
    [MonoidalCategory C] [MonoidalPreadditive C] [RigidCategory C]
    [Linear ℂ C] [MonoidalLinear ℂ C] [IsFiniteSemisimpleCategory C]
    [∀ X Y : C, FiniteDimensional ℂ (X ⟶ Y)] [Simple (𝟙_ C)]
    [Finite (SimpleClasses C)] [DaggerCategory C] [DaggerPreadditive C]
    [DaggerLinear ℂ C] [∀ X Y : C, Norm (X ⟶ Y)] [CStarCategory C]
    [DaggerMonoidalCategory C] [BraidedCategory C] (X Y : C) :
    TauCeti.IsUnitary (β_ X Y).hom := by sorry
```

Add the theorem in the roadmap's namespace with a docstring stating the mathematics, and change the docstring's sentence so that it says what is still missing (W*-categories and the carriers each listed headline lacks). The other open change that adds a CA2d to this roadmap already states the theorem in this form; the two should agree.

## C01 — The description does not say that this change also conflicts with the open change adding CA2e to this roadmap

The description names #6785 as the other change to `CategoricalOperatorAlgebras`. Pull request #8038 inserts a section CA2e after CA2b, at the place where this one inserts CA2d, and edits the same Examples paragraph of CA2; the two heads conflict in `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`. A reader does not learn that whichever of the two merges second is rebased. A sentence that would be right: "#8038 adds CA2e to CategoricalOperatorAlgebras at the same place; the second of the two to merge is rebased on the first and keeps both sections."

## C02 — CA2d is added to this roadmap by two open pull requests

Pull request #6785 also adds a section CA2d to this roadmap, holding the same theorem among others, and the two heads conflict: the second to merge renumbers its addition and its citations. The description here says "whichever PR merges second will cite the first CA2d target", and the other description fixes itself as first; nothing more is asked than keeping the two descriptions in agreement.

## C03 — Untouched text: the README's introduction says Tau Ceti has no dagger or C*-categories

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 59: "Neither Mathlib nor the rest of Tau Ceti has dagger, C*- or W*-categories". The pinned Tau Ceti has the first two (the declarations named in R02). For a separate pull request: restrict the sentence to W*-categories.

## N01 — The Dependencies paragraph of CA2 does not name what CA2d adds

The paragraph (lines 656–667) lists neither Mathlib `HalfBraiding` and `Center` nor, after R01, the sections that supply the centre equivalence. A clause for CA2d would complete it.

## N02 — A Check that the finiteness hypothesis is needed would earn its place

In `Hilb(ℤ)` with trivial associator, `c(δ_a,δ_b)=2^(ab)` is a bicharacter, hence a braiding, and `|2^(ab)|≠1` for `ab≠0`: the theorem fails for a unitary tensor category with infinitely many simples. On a finite group every bicharacter takes values in roots of unity. The present Check (sVec) cannot tell the theorem from its false extension.

## N03 — The reference entry gives the preprint only

The article is published (Canad. Math. Bull. 57 (2014), 506–510); the entry and CA2d cite the preprint page. Naming the journal, and saying that the corrected proof is in the third arXiv version, which is later than the printed one, would let a reader find both.

## N04 — Untouched text: two citations of OperatorKTheory use a label its headings do not carry

Lines 1224 and 1300 cite "OperatorKTheory K2.3"; that roadmap has the layer `K2` and the section `### 2.3`, so `OperatorKTheory §2.3` is the form its headings carry. For a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2d: every component of any braiding of a unitary fusion category is unitary | `Hilb_fd` with the flip; sVec; `Hilb(ℤ/3)`, `c(a,b)=ω^(ab)`; `Hilb(ℤ)`, `c(a,b)=2^(ab)` | flip·flip†=1; (−1)·conj(−1)=1; ω^(ab)·conj(ω^(ab))=1; 2^(ab)·2^(ab)=4^(ab)≠1 but infinitely many simples, excluded by "fusion" | true; finiteness needed | N02 |
| CA2d, "equivalently `c† = c⁻¹`" | definition of unitary in the Conventions (f†f=1 and ff†=1) for an isomorphism | both equations say f† is a two-sided inverse, so f†=f⁻¹; converse immediate | equivalent | none |
| CA2d route, step "naturality identifies τ with c" | centre morphism f:(X,c)→(Y,τ), f invertible | `(f⊗1)c_(W,X)=τ_(W,Y)(1⊗f)` and naturality `(f⊗1)c_(W,X)=c_(W,Y)(1⊗f)`; cancel `1⊗f`: τ=c at Y | holds | none |
| CA2d route, step "conjugate by the unitary part" | f=ua, u unitary; naturality of c along u | `c_(S,X)=(u⊗1)†c_(S,Y)(1⊗u)`: product of three unitaries, since `(u⊗1)†=u†⊗1` in a dagger tensor category | holds | none |
| CA2d route, input "unitary centre ≃ centre" | where stated: CA1a, CA2a, CA6, CA10; Galindo's proof | not in CA1a, CA2a; defined CA6 lines 1078–1081; proved CA10 lines 2258–2261; Galindo cites two other papers | unowned on the needs line | R01 |
| CA2d Check (the seeded sample): sVec, `c_(f,f)=−flip` | f⊗f≅1, one-dimensional | component is the scalar −1; unit components are unitors, unitary in a unitary tensor category | true; tests that the given braiding, not a replacement, is meant | none |
| CA2d in Lean | signature of R02, `#check` of the elaborated type | 18 instance binders kept; conclusion `IsUnitary (β_ X Y).hom`; zero category excluded by `Simple (𝟙_ C)` | statable, absent | R02 |
| Galindo, Theorem 3.2, locator | arXiv:1209.2022v3 | statement at `Galindo2014` line 134, printed page 4; error credited to Proposition 3.1 of the earlier version at line 54; Remark 3.1 replaces it | locator and version note exact | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2d | no other roadmap (own CA1a, CA2a; Mathlib `HalfBraiding`, `Center`) | Mathlib names in `Mathlib/CategoryTheory/Monoidal/Center.lean` | — | the uncited input is R01 |

- Source locators checked against the text: 1 (Theorem 3.2, p. 4, with the version note), plus the proof's two outside citations.
- Library declarations opened at the pin: `TauCeti.IsUnitary`, `TauCeti.DaggerCategory`, `TauCeti.DaggerMonoidalCategory`, `TauCeti.CStarCategory`, Mathlib `HalfBraiding`, `Center`; no declaration at either pin states unitarity of a braiding.
- Cross-roadmap citations in changed text: none; the consumer's citation `CategoricalOperatorAlgebras §CA2d` resolves at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 156 roadmaps, 870 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD block).
- Elaboration of `Suggested.lean`: exit 0, no output; it declares nothing, so there is no signature pass and no one-tactic probe.
- Record of the roadmap: no layer, section or item of the README at the merge base is removed or renumbered; 2 deleted lines, both in the Examples paragraph of CA2, reworded to add CA2d. Fingerprint of CA2 recorded `strengthened`: correct, the layer gains a target.
- Downstream use: "R is unitary" in TensorEndomorphismLocalizations §4.1, 3 clauses: unitary fusion category → CA2a and the Conventions; a given braiding → Mathlib `BraidedCategory`; unitarity of each component → CA2d, whose route input is R01.
- Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups (on main and at their open heads, searched by object for unitarity of a braiding); nothing shared. The same theorem stands in the CA2d that #6785 adds to this roadmap (C02).

Source independence: 4 passages compared with 1 source (changed passages only: the statement, the route, the Check, the reference entry), none shared beyond the standard phrase "braiding of a unitary fusion category"; the route follows the proof's steps in its own words; arrangement not compared, no layer added, removed or reordered.

Research link: CA2d is Galindo's theorem (2014) that braidings of unitary fusion categories are automatically unitary, used for unitary braid-group representations from braided fusion categories; the README's sources (Jones–Penneys, Henriques–Penneys–Tener, Penneys) carry the remaining layers. Rests on the README and on arXiv:1209.2022v3 as read.

Scope: mainstream mathematics — the added target is Theorem 3.2 of C. Galindo, Canad. Math. Bull. 57 (2014), 506–510 (Canadian Mathematical Society; venue verified from the DOI registry record), statement read in arXiv:1209.2022v3; the author is not the pull request's author; it adds a target the roadmap's subject needs.

## Filed text

Filed text: none found.

## Not verifiable

- The printed version of Galindo's article (behind the publisher's wall): its numbering of Theorem 3.2 and its Proposition 3.1 were not compared with the preprint; the roadmap cites the preprint's page.
- Galindo–Hong–Rowell, Proposition 5.24, and Müger, Theorem 6.4, which the source's proof cites for the centre equivalence, were not opened; no remark rests on their content.

## Source issues

- **Error** in Galindo, *On braided and ribbon unitary fusion categories*, at Proposition 3.1 of the versions before the third arXiv version (as its Remark 3.1 and acknowledgements report; the earlier text was not opened): the source says the unitary centre equals the centre as a subcategory; it should be that the inclusion is an equivalence, not replete; affects the proof; corrected in print at arXiv:1209.2022v3, Remark 3.1 and the proof of Theorem 3.2.

## For the human reviewers

- Galindo's Theorem 3.2 is published in a refereed journal (2014), but the proof the roadmap prescribes is the corrected one of the third arXiv version (December 2024), which is not refereed. The statement and the corrected argument were checked here step by step.
