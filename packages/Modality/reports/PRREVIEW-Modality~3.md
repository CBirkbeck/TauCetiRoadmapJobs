# Review of Modality (pull request #5800 at e18ab74)

**Verdict:** accepted

**Summary.** Accepted: the 54 lines changed since the previous review state the torus theorem for every irreducible variety, write out the proof of Sumihiro's theorem through Brion's linearisation of line bundles, and tighten §§3.6, 5.5 and 8.3; each was checked against the sources and the suppliers on main and nothing false or unsupported was found. There are two small corrections and one format note, none blocking. For the human reviewers: [K82], [CB] and [dP91] remain unread, as in the previous review.

## C01 — The affine-space invariance of the Picard group that §3.0 uses is not a statement of the section the supplier list sends the reader to.

In the "Picard groups" step of §3.0 (line 171) the text says "Apply affine-space invariance of Pic", and the supplier list (line 665) gives "§6.3 for the affine-space argument over a normal base" of GroupSchemesOverABase. That section states the Picard group of `G/B⁻` over a base; the fact that `Pic(S × 𝔸ⁿ) = Pic(S)` for normal S appears there only as a step of its own route ("an affine space over `S`, whose Picard group is `Pic(S)` for `S` normal"), and no section of GroupSchemesOverABase, SchemeAndStackFoundations §3.4 or EquivariantIntersectionTheory states it. An implementer of §3.0 who opens §6.3 finds nothing to import.

The step needed here is only `Pic(Q × 𝔸ⁿ) = Pic(Q)` for the smooth variety Q = H/R_u(H). Would you say in §3.0 that this is proved here (for instance from the class-group comparison and excision of SchemeAndStackFoundations §3.4), and reword the supplier sentence so that §6.3 is named as the place where the same argument is used, not as its source?

## C02 — The description does not say that the roadmap now has three more suppliers.

Since the previous head §3.0 takes statements from AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3, GroupSchemesOverABase §§6.2–6.3 and EquivariantIntersectionTheory §§1.1, 1.3 (and further sections of ReductiveGroups and SchemeAndStackFoundations), and two references, [Br15] and [Br18], are new. The description mentions "Sumihiro’s invariant charts" but none of this. One sentence would do, for example: "Sumihiro's theorem is proved in §3.0 through Brion's linearisation of a power of a line bundle, using AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3, GroupSchemesOverABase §§6.2–6.3 and EquivariantIntersectionTheory §§1.1, 1.3."

## N01 — The "Linearisation" step of §3.0 (line 173) first applies the exact sequence of EquivariantIntersectionTheory §1.3 and then, from "In the cocycle check", proves that sequence's exactness at `Pic(Y)` again ([Br18, Lemma 4.2.1] is that exactness). Say which of the two is meant: either the sequence is cited and the cocycle check goes, or the check is this roadmap's proof and §1.3 is cited only for the definition of the obstruction.

## Previous findings

- none: the previous report (of `96e522a`) had no finding. Its other remarks:
- C01 of that report (torus theorem only for affine varieties): repaired. §3.1 now reads "For a torus T acting on any irreducible variety X with action kernel K, prove … `dim_T X = gen_T X = dim X − dim T + dim K`"; §3.6 cites it; the module docstring follows.
- N01 of that report ("the prototype"): repaired. §5.5 now reads "the coordinate formula `moment` in `Suggested.lean`".
- Its question on the route of §3.0(1): answered in the text by the four steps (Picard groups, products, linearisation, invariant charts) with their inputs cited.
- Its source issue on [S, Theorem 3.2.2]: §8.3 now states `dim_P R ≥ gen_P R ≥ dim R − dim P = p(α)` and draws the consequence, so the text no longer depends on the step.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1 `dim_T X = gen_T X = dim X − dim T + dim K` | 𝔾ₘ on 𝔸², weights (1,1); 𝔾ₘ on ℙ¹; 𝔾ₘ² on 𝔸¹ through one factor; nodal cubic; trivial T | strata 2−1, 0−0, formula 1; three orbits, 0; K of dim 1, 1−2+1 = 0; two orbits, 0; dim X | holds; [P21, Cor. 1, Lemma 4] read | none |
| 3.1 stabiliser equals K on classical points; fixed-locus bound | 𝔾ₘ on 𝔸¹ by `tᵖ` in characteristic p; 𝔾ₘ on 𝔸², weights (1,−1) | K = μ_p has one classical point, general stabiliser trivial; `Xᵀ` = origin, 0 ≤ 2−1 | holds | none |
| 3.1 step `dim X^S ≤ gen_S X` | S = 𝔾ₘ on 𝔸³, weights (1,−1,0) | fixed line of dim 1; invariants `xy, z`, 3−1 = 2 | holds: fixed points inject into the quotient | none |
| 3.0 `Pic(H × Y) ≅ Pic(H) ⊕ Pic(Y)`, linearisation of `L^⊗n` | H = PGL₂, Y = ℙ¹; H = 𝔾ₘ, Y nodal curve | Pic(H) = ℤ/2, O(1) not linearisable, O(2) is; non-normal Y fails ([Br15, Example 2.15]) | holds for normal Y, as stated | C01, N01 |
| 3.0 invariant charts | Y = U affine; y ∈ D | D = 0, trivial bundle; some `g⁻¹y ∈ U`, so `gD` misses y and `D = gD + div f` is principal at y | holds; [Br18, 4.1.1(ii), 5.3.1–5.3.3, 3.2.6] read | none |
| 3.6 sufficiency | G a torus; T × 𝔾ₐ | §3.1 applies directly; steps (37)–(61) of [P21, §7] match the plan | matches source | none |
| 8.3 `dim_P R ≥ gen_P R ≥ dim R − dim P = p(α)` | Kronecker, α = (1,1) | dim R = 2, dim P = 1, invariant `xy`, gen = 1 = p(α); partition (e₁,e₂) has sum 0 | holds | none |
| 5.5 identification sentence | `moment` in the Lean file | declared, coordinate formula with head-minus-tail signs | consistent | none |

The rows for untouched statements stand as in the previous review, of `96e522a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0 | ReductiveGroups Layer 1, §§4.2–4.3 | yes | yes | rational modules, torus weights |
| 3.0 | ReductiveGroups §3.3, Layer 5 | yes | yes | quotient by a normal closed subgroup; unipotent radical |
| 3.0 | ReductiveGroups §6A.1 | yes | yes | vector-group torsors over affine schemes trivial, regular sections (characteristic zero) |
| 3.0 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes | yes | split group is an affine space with trivial torsors over affine schemes; split over a perfect field |
| 3.0 | GroupSchemesOverABase §6.2 | yes | yes | `Pic(G) ≅ P/X*(T_der)` finite for split reductive G |
| 3.0 | GroupSchemesOverABase §6.3 | yes | no | affine-space invariance is a step of its route only: C01 |
| 3.0 | EquivariantIntersectionTheory §§1.1, 1.3 | yes | yes | linearisations and `Pic^G`; sequence ending in `Pic(G × X)/pr₂^*Pic(X)` for connected G, reduced X |
| 3.0 | SchemeAndStackFoundations §§0.6, 3.4 | yes | yes | extension across codimension two on normal schemes; `picardToClassGroup` injective, excision sequence |
| 3.1 | ReductiveGroups §§3.1, 3.5, 4.2–4.3, Layer 1 | yes | yes | closed subgroups, identity component, weights |
| 3.6 | ReductiveGroups §§3.1, 3.3, 3.5, 4.1–4.3, 6.1, 7.1–7.2, Layer 5 | yes | yes | as in the previous review |
| 3.6 | SchemeAndStackFoundations §§1.13, 1.15–1.16 | yes | yes | torsors, contracted products |
| 5.5 | QuiverRepresentations §§2.1, 4.1; McKaySkewGroup §5.1 | yes | yes | unchanged |
| 8.3 | ReductiveGroups §3.3; VirtualFundamentalClass §§0.2–0.3 | yes | yes | unchanged |

- Source locators checked against the text: 17. [Br15] Lemma 2.3 (line 144), Proposition 2.10 (253), Lemmas 2.12–2.13 (288, 301), Theorem 2.14 (311); [Br18] Proposition 3.2.6 (763), Lemmas 4.1.1 (1144), 4.1.6 (1247), 4.2.1 (1281), Propositions 5.1.2–5.1.3 (1485, 1508), Theorems 5.2.1 (1581), 5.3.3 (1690), Corollary 5.3.6 (1747); [P21] Corollary 1 and Lemma 4 (635–671), §7 (700–808). All agree. Of the seeded sample, §§3.0, 3.6 and 5.5 fall in the changed text and were checked.
- Cross-roadmap citations of the changed sections resolved on main: 8 roadmaps, 36 sections or layers, all present. HeightsRationalPointsAndObstructions §3.8e (scope paragraph) read: it states the units and Picard splitting for smooth X in characteristic zero.
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Automatic checks: all pass at this head. Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else; the change to it is two lines of the module docstring, so no signature changed.
- Pull request text read against the head: the sentence on the torus theorem and the note on the docstring follow-up are right; the new suppliers are unstated (C02).

Overlap check: read QuiverRepresentations, BiserialAlgebras, SpeciesAndHereditaryArtinianRings, SchemeAndStackFoundations, ZigzagPreprojective, and for the new text EquivariantIntersectionTheory, GroupSchemesOverABase and HeightsRationalPointsAndObstructions; the linearisation sequence is EquivariantIntersectionTheory's (§1.3, cited), the Picard group of a split reductive group GroupSchemesOverABase's (§6.2, cited), the units and Picard splitting of `G × X` for smooth X in characteristic zero HeightsRationalPointsAndObstructions' (§3.8e, named in the scope paragraph); the splitting for normal Y in every characteristic and Sumihiro's theorem have no other owner on main or at any open head searched.

Source independence: changed passages only; 8 passages compared with 3 sources ([Br15], [Br18], [P21]), none shared beyond formulas; largest share [P21], 12 of 109 locators, read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the layers state Vinberg (1986), Akhiezer (1988), Knop (1995) and Popov (2018, 2021) on modality and complexity, Kac (1980, 1982) and Crawley-Boevey (2001) on quiver parameter counts, Geiß (1995) and Crawley-Boevey–Schröer (2002) on module varieties, Soibelman (2016) on very good quotient stacks; rests on the sources read.

## Not verifiable

- [Br15], [Br18]: read in the arXiv version and the author's copy the README links; their numbering was not compared with the journal and the Handbook.
- [Su, Theorem 1, Lemma 8, Corollary 2]: not readable, as before; confirmed through [P21] line 646 and [Br18, Theorem 5.3.3, Corollary 5.3.6].
- [K82], [CB], [dP91], [dPS], [G], [G96], [Ros], [PV], [LW], [K83], [CB13] and the sources outside the sample: as in the previous review; the change does not touch their locators.
- Ownership against open pull requests was checked by searching all open heads for the objects, not by reading each roadmap.

Automatic checks set aside as false positives: the lead that the cited declaration of SieveMethodsAndPrimePatterns occurs nowhere in the pinned libraries (it is that roadmap's own proposed name); the leads that 43 declarations lost a section binder (the binders are present as instance arguments), both as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** [K82] (8 locators) and [CB] (9) could not be read, so wording and arrangement were not compared with either. [P21], which has the largest share (12 of 109), was read.
- **Licence.** The section "Reading alongside Crawley-Boevey" of the README links three sets of unpublished lecture notes on the author's own university page, as reading only, not as locators for targets.
- **Licence.** [Br18] is linked and was read as the copy on its author's university page (`lin_rev.pdf`); the published chapter (Handbook of Group Actions IV) was not seen.
