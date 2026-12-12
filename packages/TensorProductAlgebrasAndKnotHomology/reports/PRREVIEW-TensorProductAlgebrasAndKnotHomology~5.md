# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 88fce6b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the review of `88fce6b`, so this round read the pull request's title and description against the head: they describe the change correctly (a new roadmap, its suppliers, the unwritten roadmaps, the imports and the local copies of KLRAlgebras' definitions). Two small corrections concern the description: its sentence that Tau Ceti lacks the KLR definitions holds only at the revision this branch pins, and its sentence on canonical bases omits hypotheses that Layer 10 shows are needed. Two format notes are carried over, none blocking; the two points for the human reviewers stand.

## C01 — "Tau Ceti does not have yet" is true at this branch's pin and no longer true of the revision main pins

The description says the Cartan datum, the KLR parameters with `Qᵢⱼ` and the cyclotomic quotient "are definitions of KLRAlgebras that Tau Ceti does not have yet". A reader on main will look for them and find them. At the revision this branch pins (`2fd255d`) the sentence holds: no file of the library declares a symmetrizable Cartan datum or KLR parameters. Main now pins `f98bd9c`, which has `TauCeti.SymmetrizableDatum` (`TauCeti/LinearAlgebra/Matrix/Cartan/Symmetrizable.lean`, the same matrix, symmetrizer and row convention, with one further field on zero entries), `TauCeti.KLR.Parameters`, `Parameters.Q` and `Parameters.IsHomogeneous` (`TauCeti/RepresentationTheory/KLR/Parameters/`), `QuiverHeckeAlgebra` (`TauCeti/RepresentationTheory/KLR/Presentation.lean`) and `CyclotomicQuiverHeckeAlgebra` (`TauCeti/RepresentationTheory/KLR/Cyclotomic/Basic.lean`).

The smallest change is to the sentence: "… that Tau Ceti does not have at the revision this branch pins". When the branch takes main's pin, the copies of the Cartan datum and the parameters can give way to the library's, and the module docstring's "not at the pins" clauses are read again then; the library's algebras are indexed by a finite colour set and a number of strands, not by `ν`, so whether the copy of `R^Λ(ν)` goes too is the author's call.

## C02 — The description's sentence on canonical bases drops hypotheses that Layer 10 needs

The description's prose lists "the identification of projectives and simples with canonical and dual canonical bases in symmetric type". Layer 10 (lines 862–875) states this for a symmetric Cartan matrix over a field of characteristic `0` with the parameters of *Canonical bases*, eq. (8.21), and identifies the basis with Lusztig's only for finite-dimensional `𝔤` or `ℓ = 1`; arbitrary parameters are allowed only in finite simply-laced type, and the same item records that for `ŝl₂` (a symmetric matrix) with `Q₀₁ = u² + v²`, and in positive characteristic, the orthodox basis need not be canonical. The summary block that opens the description has the hypotheses right ("finite simply-laced type over fields of characteristic zero"), so the two passages of the description disagree.

A sentence that would be right: "… with canonical and dual canonical bases, for symmetric Cartan matrices in characteristic `0` (Webster's parameters; any parameters in finite simply-laced type)". The last headline of the README's overview (lines 39–41) has the same wording without the parameters and would take the same clause.

## N01 — Two sentences stay close to their sources' wording

Unchanged at this head: the route of Losev–Webster's Prop. 3.2 in 5.1 (lines 570–577) runs through the source's five steps in its order, and the regrading sentence of 9.1 (lines 761–762) is the source's with the pronouns replaced. A formula would say the second: Webster's bidegree (homological `i`, internal `j`) is Bar-Natan's homological degree `i + j` and internal degree `j`.

## N02 — The dependency line of 0.3 omits what the stringy structure uses

Unchanged at this head: the stringy standard basis of 0.3 uses the string parametrizations of the crystals `B(λ_r)` (KacMoodyPartII §3.2), the map `η` (Layer 3) and the basis statement of Layer 10, and the *Needs:* line (lines 238–239) lists none of them; the last two would be marked as forward references.

## Previous findings

- none: the review of `88fce6b` had no finding (R) and no small correction. Its other remarks, at this head:
- N01, N02 — not repaired (the folder did not change): written again above under the same numbers.

## Verified sound

| Statement | Instances tried | README / Lean / description side | Computed or library side | Result |
| --- | --- | --- | --- | --- |
| Description: `R^Λ(ν)` as a quotient of `T̃^∅(ν)`; `nonempty_cyclotomicEquiv` (1.4) | `ν = αᵢ`, `Λ(i) = 0, 1, 2`; `ν = 0` | `T^{(Λ)}(αᵢ) = k[y]/(y^{Λ(i)})` via `σ₁²e(1,i) = y^{Λ(i)}e(1,i)` through the violating word | `CycRel`: `y₀^{Λ(i)}e(i) = 0`, so `0`, `k`, `k[y]/(y²)`; `ν = 0`: no relation on either side, `k ≅ k` | agree |
| Description: "Tau Ceti does not have yet" (C01) | branch pin `2fd255d`; main's pin `f98bd9c` | no Cartan datum or KLR parameters | `2fd255d`: only `Matrix.ShellCartanDatum`; `f98bd9c`: `SymmetrizableDatum`, `KLR.Parameters`, `Q`, `IsHomogeneous`, `QuiverHeckeAlgebra`, `CyclotomicQuiverHeckeAlgebra` | true at the pin; stale against main |
| Description: canonical bases "in symmetric type" (C02); Layer 10 Check | `sl₂`, `(ω, ω)`, weight 0; `ŝl₂`, `Q₀₁ = u² + v²` | description: symmetric type, no field or parameters | `ψ(v⊗Fv + qFv⊗v) = v⊗Fv + (q − q⁻¹ + q⁻¹)Fv⊗v`, invariant; Layer 10 excludes the `ŝl₂` parameters and characteristic `p` | description omits hypotheses |
| Description: category `O` supplier | LocallyAnalyticRepresentationsOfLocalGroups on main | §§4.2–4.3: `O`, `O^𝔭`, generalized Verma modules, simples | headings "4.2 The categories O, O^p and O^p_alg", "4.3 Generalised Verma modules and simple objects" present | holds |
| Description: imports | header of `Suggested.lean` | "only Mathlib and individual Tau Ceti modules" | `Mathlib`, `TauCeti.GroupTheory.Perm.Coxeter`, `TauCeti.Algebra.Category.GradedModuleCat.CartanMap.Basic` | holds |

The rows for the untouched statements stand as in the previous review, of `88fce6b`.

- The pull request's text: title, the three paragraphs of the summary block and the four prose paragraphs read sentence by sentence against the head (new roadmap, 57 headings and 40 declarations added, none removed; seven main suppliers, each with a contract section; the three unwritten roadmaps; imports; local copies): two sentences raised (C01, C02), none contradicted by the head.
- Library declarations opened: at main's pin `f98bd9c`, `SymmetrizableDatum` (`TauCeti/LinearAlgebra/Matrix/Cartan/Symmetrizable.lean`), `KLR.Parameters` and `Parameters.Q` (`TauCeti/RepresentationTheory/KLR/Parameters/Basic.lean`), `IsHomogeneous` (`Parameters/Homogeneous.lean`), `QuiverHeckeAlgebra` (`Presentation.lean`), `CyclotomicQuiverHeckeAlgebra` (`Cyclotomic/Basic.lean`); at the branch's pin `2fd255d` none of them exists.
- Cross-roadmap citations resolved for the description: KLRAlgebras, StratifiedAlgebras, QuantumGroupsAtRootsOfUnity and LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3 on main; TwoKacMoodyAlgebras, KhovanovArcAlgebras, EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality open, new roadmaps. No id cited is dropped by an open pull request.
- Source locators: none checked this round (no passage changed); the sample stands as in the earlier reviews.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no upward or cyclic supplier. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorry'd data.
- Automatic checks: all passed at this head.

Overlap check: read TwoKacMoodyAlgebras, KLRAlgebras (main and its open revisions), EquivariantGlNLinkHomology, KhovanovArcAlgebras (open), KacMoodyPartII, GenericQuantumGroupTensorCategories (main) as in the previous reviews; owners unchanged: the KLR parameters, `Q`, `R(ν)`, `R^Λ(ν)`: KLRAlgebras (this file's copies are marked as copies); `O`, `O^𝔭`: LocallyAnalyticRepresentationsOfLocalGroups; nothing owned twice.

Source independence: changed passages only: no passage of the folder changed, so 0 passages compared; largest share Webster-KI, about 130 of 194 locators; no layer added, removed or reordered, so the contents were not compared again: independent, as in the previous review.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

## Not verifiable

- *Canonical bases*, Example 7.9 (the `ŝl₂` parameters of C02) was not opened this round: C02 rests on Layer 10 of the README, which states it.
- Whether `Suggested.lean` elaborates against main's pin `f98bd9c` was not tested: the review builds at the branch's pins.
- The items of the earlier reviews stand (Lusztig's book, 27.3.1–27.3.2; the locators outside the sample; the comparison with the public formalization named under Provenance).

## Source issues

- none

## For the human reviewers

- Scope of supply: 9.4 and the symmetric-type item of Layer 10 rest on three roadmaps the README itself lists as not yet written (category `O` functors and Koszul grading, the Brundan–Kleshchev isomorphism, geometric KLR algebras); README, "From roadmaps not yet written".
- Licence: the Provenance section of the README names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.
