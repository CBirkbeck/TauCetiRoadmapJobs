# Review of GeometricBraidedFunctorsAndSemisimplicity (pull request #6773 at b400e17)
**Verdict:** needs changes

**Summary.** Needs changes: two findings, both P2. Section 1.2 identifies the native pure braid group with the fundamental group of disk configurations and calls the inputs native, but that identification (Artin's theorem) is not in the pinned libraries and is owned, uncited, by ReductiveGroups Layer 11A on main; and the new section 2.3 applies the Etingof–Penneys theorem to the braided monoidal structure that 2.2 extracts while 2.2 in turn needs 2.3, a cycle the *Needs:* lines hide. All three findings of the previous review are repaired. There are two small corrections and two format notes, none blocking. One point is left for the human reviewers: the headline theorem's source is an arXiv preprint.

## R01 (P2) — The identification of the native pure braid group with the fundamental group of ordered disk configurations is Artin's theorem, owned by ReductiveGroups Layer 11A, and 1.2 neither cites it nor has it at the pins

Section 1.3 turns the colored action of `TauCeti.BraidGroup.pureSubgroup n` (given on the Artin presentation by BraidImageFiniteness §0.1) into flat bundles on `Mₙᵇ(r)`, whose fundamental group 1.2 computes from "n-point disk configurations". The bridge between the two is the isomorphism of the presented group with the fundamental group of the ordered configuration space. Section 1.2 (line 140) asks to "identify Pₙ as the pure mapping-class group of the punctured disk" and its *Needs:* line calls the inputs "native fundamental groupoids and braid/pure-braid APIs" (line 161). An implementer finds no such comparison: no file of the pinned Mathlib or Tau Ceti that mentions a fundamental group mentions `BraidGroup`, and MappingClassGroupsAndCanonicalRepresentations §§0.2–0.3, the only cited section on mapping class groups, never mentions braid groups.

The comparison has an owner on main. ReductiveGroups Layer 11A ("Plane configurations, geometric braids and their basepoints") owns the ordered and unordered configuration spaces of the plane and of the open unit disc, the based equivalence `π₁(Conf_n(ℂ),[b]) ≃ TauCeti.BraidGroup n` sending the half-twist loop to `sigma i`, and the identification of the ordered cover with `TauCeti.BraidGroup.pureSubgroup n`.

Smallest change: cite `ReductiveGroups Layer 11A` on the *Needs:* line of 1.2 and add it to the supplier contracts; in the text of 1.2, take the identification of the pure braid group with the fundamental group of ordered disk configurations from there, and keep as this section's own work only the passage to the framed configurations, the boundary full twist and the root quotient.

## R02 (P2) — Sections 2.2 and 2.3 each need the other, and the *Needs:* line of 2.3 hides it

Section 2.3 works on "the extracted model category": it uses the tensor product `[λ]⊗[μ]=⊕ν N(ν;λ,μ)[ν]`, and the Etingof–Penneys theorem it applies is about a braided monoidal category, so it needs the associator, the pentagon and the hexagons. All of these are constructed in 2.2 (lines 211–237). Its *Needs:* line (line 279) lists only §2.1. Section 2.2 lists §2.3 (line 250), because it ends the extraction with "Apply §2.3 to obtain actual left and right duals" and then builds the equivalence with braided fusion categories. With the true need written, 2.2 and 2.3 form a cycle, and neither can be scheduled first; as written, 2.3 is scheduled before the structure it is about exists.

Smallest change: add §2.2 to the *Needs:* line of 2.3, and move the part of 2.2 that stands on rigidity (the sentence applying §2.3, and the last paragraph: realization, the equivalence of groupoids and fullness) into a new section 2.4 at the end of Layer 2, with *Needs:* §§2.2, 2.3, 1.2–1.3 and BraidImageFiniteness §0.1. Section 2.2 then needs §§2.1, 1.2–1.3 only, and 3.2, 3.3 cite §2.4 where they use full faithfulness. No section number changes.

## C01 — The moderate-growth sentence of 2.3 has its quantifiers in an order that reads as a false statement

Lines 266–267: "for each indecomposable x there exists m with dim End(xⁿ)≤a bⁿ for all n and a,b>0, hence dim End(xᵐ)<m!". Read literally the bound is asked for all `a, b > 0`, which fails at `n = 0` for `a < 1` (`dim End(𝟙) = 1`). What is meant, and what holds: there are constants `a, b > 0`, depending on `x`, with `dim End(xⁿ) ≤ a bⁿ` for all `n` (the multiplicity vector of `xⁿ` is `N_xⁿ e₀`, so `b = ‖N_x‖²` works), and hence there is `m` with `dim End(xᵐ) < m!`, which is the hypothesis of Etingof–Penneys Theorem 1.1. Write it in that order.

## C02 — The fullness argument of 2.2 is in §5.4 of the source, which the locator leaves out

Section 2.2 cites "[God24] §§5.1–5.3, Theorems 5.6,5.9, pp. 33–35" (line 248). Theorem 5.6 is stated on p. 34 with the proof of faithfulness only; the argument 2.2 restates for fullness (comparisons on standard disks, two identifications differing by a braid, every gluing conjugate to a standard one) is §5.4, "Fullness for braided and ribbon functors", pp. 36–37. Add §5.4, pp. 36–37, to the locator and to the reference entry, which stops at p. 35.

## N01 — Two *Needs:* paragraphs name the section's own constructions

"the orbifold van Kampen, root-chart and framed-groupoid constructions above" (1.2) and "the finite-type complex-point topology and connected-family comparison, constructed in this section" (3.2) are not prerequisites; every sentence of a *Needs:* paragraph is read as one. Move them into the prose.

## N02 — A few sentences describe an earlier state of the files rather than the mathematics

"there is no separate determinant signature here" (supplier contract for BraidedFusionAndModularData), "these references do not assert a completed Lean formalization" (after the references), and in the Lean file "The headline theorem is admitted" and "No coefficient field, finite-dimensional module or scalar tower is needed". A reader a year from now cannot tell what they answer; they can go.

## Verified sound

Previous findings at this head: R01 (rigidity via Etingof–Penneys) repaired by new 2.3, "Apply [EP] Theorem 1.1 and Corollary 1.3, pp. 1–2", cited from 2.2 and 3.2 (its scheduling is R02 above); R02 (braid action unowned) repaired, BraidImageFiniteness §0.1 on the *Needs:* lines of 0.2, 1.3, 2.2, 3.3, 4.1; R03 (headline absent) repaired, `braidImageAlgebra_semisimple` stated. C01–C08, N01, N02 applied (C02: "OcneanuRigidity §8.2 gives finitely many braidings over each fixed associator"; C03: the two Tau Ceti declarations cited; C04: locators at every section, checked below).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 transfer Bₙ ↔ Pₙ | index n! over ℂ; C_p in char p; GL₂(𝔽₂) ⊃ order-2 unipotent | n! ≠ 0; C_p: index p = 0, restriction semisimple, rep not; S₃: index 3 ≠ 0 in 𝔽₂, H not normal, restriction not semisimple | true; three Checks true | none |
| 0.1 faithful semisimple module ⇒ J(A)=0 | zero ring; upper triangular in M₂(ℂ) | J·V=0, faithful ⇒ J=0; triangular: J = ℂ·E₁₂ ≠ 0, ℂ² not semisimple | true; proved in the Lean file | none |
| 0.2 one level r, all arities | semion θ = i; Fibonacci | channel value θ_ν/(θ_iθ_j): −1, r = 4; Fibonacci θ⁸=θ³, r = 5 | matches God24 §2.3 p. 14 and supplier §4.1 at its open head | none |
| 1.1 stacks, low arity | n = 1, 2 | point; Bμᵣ (God25 Notation 2.6, p. 11 line on M₂) | agrees | none |
| 1.2 π₁ = Pₙ/⟨T_δʳ⟩ | n = 1, 2 | trivial = π₁(point); P₂ = ℤ (full twist) mod r = μᵣ = π₁(Bμᵣ) | agrees with Remark 2.7; Artin comparison uncited | R01 |
| 1.3 flat bundles from level | boundary monodromy | order divides r; image of Pₙ not claimed finite | consistent | R01 |
| 2.1 axioms, singleton identity | rank matrix R=R², R_λλ=1; all-ones 2×2 | (R²)_μλ ≥ 2R_μλ ⇒ R_μλ=0; all-ones gives 2R ≠ R | true; matches Definition 2.12 incl. n₁=0 | none |
| 2.2 braiding generator | exp(iπ/r) ∈ μ₂ᵣ | square exp(2πi/r) generates μᵣ | agrees with God25 p. 11 | C02, R02 |
| 2.3 weak dual | Hom(1,[λ]⊗[μ]) = N(0;λ,μ) | representing object V[λ†] needs V∨ = N(0;λ,λ†), so V = N(0;λ,λ†)∨ | agrees with God24 p. 33 | R02 |
| 2.3 moderate growth | n = 0, a = 1/2; fusion matrix bound | literal reading: 1 ≤ 1/2 false; intended: dim End(xⁿ) ≤ c‖N_x‖²ⁿ < n! eventually | intended statement true | C01 |
| 2.3 non-negligible | simple x, y = weak dual | 𝟙 summand of y⊗x (EP footnote 4) | true | none |
| 3.1 constancy on point, Bμᵣ | flat bundle on Bμᵣ = μᵣ-module | semisimple, η = 0, ∇_h = ∇ | true; Prop. 3.18 pp. 18–19 | none |
| 3.2 endpoint equivalence | ℤ/2: (F,R) = (1,±1), (−1,±i) | four isolated pairs; fixed R, continuous F ∈ {±1} constant | true; Check true | none |
| 3.3 colored Pₙ semisimplicity | sums over simple decompositions | direct sum of semisimple is semisimple | follows God25 §5 p. 21 | none |
| 4.1 / `braidImageAlgebra_semisimple` | n = 0, 1; X = 0 | adjoin ∅ = ⊥ (proved in scratch): ℂ, semisimple; X = 0: zero ring, semisimple; V = ⊕_S Hom(S,Xⁿ) faithful | true; not closed by `infer_instance`, `simp`, `rfl`, `exact?` | none |
| Lean `tpow`, `braidGens` | n = 2 | one generator pair α≫(𝟙◁β^{±1})≫α⁻¹ on (𝟙⊗X)⊗X; agrees with 4.1's left-associated word | matches README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SemisimpleAlgebras §§0.1, 2.1 | main, as the nested roadmap RepresentationTheory/SemisimpleAlgebras | yes (radical criterion, chosen split presentations) | cited in the README as RepresentationTheory/SemisimpleAlgebras |
| 0.2 | PivotalSpherical §6.8 | main; braided paragraph at the open head of #6418 | yes there (braided lift, faithful braided forgetful functor) | description names #6418 |
| 0.2 | BraidedFusionAndModularData §4.1 | open head of #6418 only | yes (common exponent, mixed colors, boundary full twists, non-pivotal case) | description names #6418 |
| 0.2, 1.3, 2.2, 3.3, 4.1 | BraidImageFiniteness §0.1 | open head of #6687 | yes (ρ on tensor powers, colored action, restriction to Pₙ) | |
| 1.1 | SchemeAndStackFoundations §§1.18, 1.19, 1.21, 4.15 | main | yes | |
| 1.1 | StableReduction §§3.3, 3.6–3.10 | main | yes (clutching, single-marking contraction) | |
| 1.2 | MappingClassGroupsAndCanonicalRepresentations §§0.2–0.3 | main | pure mapping class groups and twists, yes; braid groups, no | R01 |
| 1.2, 1.3 | CanonicalTensorDeformationsOfLocalSystems §§0.1, 3.1–3.2 | open head of #6771 | yes (flat bundle dictionary, analytic realization, descent) | |
| 3.1 | CanonicalTensorDeformationsOfLocalSystems §§2.1–2.2, 3.1–3.2, 4.1 | open head of #6771 | yes (η_h, polynomiality, stack descent, continuous holonomy) | |
| 3.2 | OcneanuRigidity §§7.1–7.3, 8.1–8.3, 9.1 | main | yes (fusion locus a principal open, finite orbits, finitely many braidings) | |
| 3.2 | PresentationsOfMonoidalCategories §§3.1, 4.3 | main | yes (gauge group, gauge classification) | |

- Downstream use: semisimplicity of `Aₙ ⊂ End(Xⁿ)` (Summary; AccessibleTensorTowersAndCompactReconstruction cites §§0.1, 3.3, 4.1), 7 clauses: braided fusion category → Mathlib and Tau Ceti classes (elaborated); tensor word and generators → `tpow`, `braidGens`; `ρₙ` → BraidImageFiniteness §0.1; index n! → `TauCeti.BraidGroup.index_pureSubgroup`; Pₙ-semisimplicity → 3.3; ascent → `Representation.isSemisimpleRepresentation_comp_subtype_iff`; faithful module ⇒ semisimple → 0.1.
- Downstream use: colored pure-braid semisimplicity (3.3), 6 clauses: Pₙ action on multiplicity spaces → BraidImageFiniteness §0.1; its realization as monodromy → 1.2–1.3, with the clause "presented Pₙ = π₁ of ordered configurations" unprovided (R01); geometric functor and extraction → 2.1–2.2; rigidity → 2.3 (R02); deformation → 3.1; endpoint equivalence and lift → 3.2, 2.2.
- Source locators checked against the text: 17 (God25: Theorem 1.1 p. 3; Remarks 2.3, 2.5, 2.7 and Notation 2.6, pp. 5–7; Definition 2.12, pp. 8–9; §2.4 and Theorem 2.17, pp. 10–11; Figure 2.1; Proposition 3.18, pp. 18–19; Theorem 4.1, Corollary 4.2, pp. 20–21; §5, p. 21. God24: §2.3 p. 14; §5.1 p. 33; Theorems 5.6, 5.9; §5.4. EP: Theorem 1.1, Corollary 1.3, footnote 3, p. 2. EGNO §8.18, p. 233).
- Library declarations opened at the pins: `Representation.isSemisimpleRepresentation_comp_subtype_iff` (normal, index nonzero, finite-dimensional), `TauCeti.BraidGroup.index_pureSubgroup`, `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`; no file with both a fundamental group and `BraidGroup`; no braid action on tensor powers.
- Dependency check: `depcheck: 103 roadmaps, 447 edges, 0 problem(s)`; no UPWARD or CYCLE line. Citation-form check: 0 problems.
- Section check: one line, `UNRESOLVED: … README.md:113: BraidedFusionAndModularData §4.1: not in the README`; see the line under Not verifiable.
- Elaboration of `Suggested.lean`: `sorry` at `braidImageAlgebra_semisimple` the only warning. `#check` of the headline in a scratch copy: all section binders present, type agrees with 4.1. Nothing changed outside the folder.
- Filed text: none found.

Overlap check: read CanonicalTensorDeformationsOfLocalSystems, BraidImageFiniteness, BraidedFusionAndModularData (main and its open revision), AccessibleTensorTowersAndCompactReconstruction, OcneanuRigidity, PivotalSpherical, ReductiveGroups Layer 11A, MappingClassGroupsAndCanonicalRepresentations §2.3; shared: the configuration-space model of the braid group (owner ReductiveGroups Layer 11A, R01); the analytic realization of stacks (owner CanonicalTensorDeformationsOfLocalSystems §3.1, cited); the tensor-power braid representation (owner BraidImageFiniteness §0.1, cited). AccessibleTensorTowersAndCompactReconstruction consumes this roadmap and names it the owner of braid semisimplicity.

Source independence: 11 passages compared with 3 sources, none shared (the gluing formula of 2.1 is forced); largest share God25, 9 of 14 locators; contents compared with God25 (§2 functors, §3 semisimplification, §4 rigidity, §5 proof): independent, Layers 0 and 4 and section 2.3 have no counterpart, its §3 is another roadmap, and the order of Layers 1–3 is forced by the *Needs:* lines of 2.1 and 3.1.

Research link: The headline is Theorem 1.1 of Godfard, Semisimplicity of conformal blocks (2025 preprint), answering a question of Etingof–Varchenko; it rests on Simpson's non-abelian Hodge theory (1992, 2011), Ocneanu rigidity (Etingof–Nikshych–Ostrik 2005) and Etingof–Penneys (2024 preprint). Rests on the source's introduction, which I read.

Scope: mainstream mathematics — headline carried by the preprint arXiv:2507.06318v2 (its text names no journal), counted together with refereed literature stating its notions: Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015); Bakalov–Kirillov, AMS University Lecture Series 21 (2000); Etingof–Nikshych–Ostrik, Annals 162 (2005), venues read from the preprint's bibliography. The sources' author is not the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the section check — its one line is the citation of BraidedFusionAndModularData §4.1 in 0.2; the section exists, with the statement 0.2 uses, at the head of the open revision #6418 of that roadmap ("### 4.1 Vafa finite-order theorem"), which the description's dependency block names, and the check reads only main's README for a roadmap that is on main.

## Source issues

- none

## For the human reviewers

- Licence: the headline theorem (3.3, 4.1) and the notion of geometric braided functor are carried only by two arXiv preprints of P. Godfard (2507.06318v2, 2406.07459v2); the rigidity input of 2.3 (Etingof–Penneys, arXiv:2412.17681v1) is a preprint as well.
- Section 0.2 depends on a section (BraidedFusionAndModularData §4.1) that exists only in the open revision #6418 of a roadmap on main; this pull request cannot merge before it.
