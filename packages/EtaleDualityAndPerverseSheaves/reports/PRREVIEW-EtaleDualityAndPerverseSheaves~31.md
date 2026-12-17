# Review of EtaleDualityAndPerverseSheaves (pull request #6792 at 4da4f0b)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since the head of the previous review (`9c01d3b`); the one commit since then adds `noncomputable` to a definition in `TauCetiRoadmap/UnipotentCharacterSheavesOverFiniteFields/Suggested.lean`, another folder of this pull request. The three findings of the previous review therefore stand as they were and are written again below: the equivariant half of 5.11 plans a category that this README's scope paragraph assigns to GlobalShtukasAndFunctionFieldLanglands §1.4; its reduction on a point rests on facts about unipotent groups that no cited section provides; and the compatibility notion of 5.12 does not say which invariant of a complex is compared. Two small corrections and three format notes are carried as well; one unread source is left for a human.

## R01 (P2) — The equivariant derived category that 5.11 constructs already has an owner, and the scope paragraph of this README says so

Section 5.11 opens with "Construct the enhanced equivariant derived category by descent on the quotient presentation" (line 6113) and lifts the six functors, tensor and duality to it. The scope paragraph (line 7745) says "The scope is separated finite-type **schemes**" and that constructible coefficients, the six operations, perverse sheaves and the Frobenius trace formula on algebraic stacks over a finite field or its algebraic closure are GlobalShtukasAndFunctionFieldLanglands §1.4. That section, on main ("ℓ-adic sheaves on stacks of finite type"), defines `D_c` of an algebraic stack with all six operations, Verdier duality and the perverse t-structure, identifies them on a quotient `[Y/H]` by a smooth affine group with the `H`-equivariant categories of `Y`, and proves the trace formula for stacks with the inverse-automorphism weighting. The open roadmap UnipotentCharacterSheavesAndModularPackets, which the description names as a prerequisite, sets up `D_G(X)` for a perfect unipotent `G` once more. An implementer has three plans of one category, and this README contradicts itself about whether it plans it.

This roadmap cannot repair the overlap by citation: GlobalShtukasAndFunctionFieldLanglands §1.4 needs this roadmap's §0.5 and Layer 2 and stands later in the merge order (position 407 against 120). The smallest change is to keep in 5.11 what is about schemes (the category of pairs `(M, φ : F*M ≅ M)` of complexes on `X`, the lift of the operations to it, `RHom^Weil` and its comparison with the arithmetic `RHom` of §5.1) and to state the equivariant part (the equivariant category of pairs, the equivariant full faithfulness, equivariant integration, the reduction on a point) in UnipotentCharacterSheavesOverFiniteFields, which may cite GlobalShtukasAndFunctionFieldLanglands §1.4 for the category and this roadmap's 5.11 for the scheme statements. If the equivariant statements stay here instead, the scope paragraph has to say in one clause how they differ from GlobalShtukasAndFunctionFieldLanglands §1.4, and that section has to cite them rather than state them.

## R02 (P2) — The reduction "on a point to finite component-group invariants" rests on facts about unipotent groups that no cited section provides

The second paragraph of 5.11 (lines 6130–6133) asks to "Reduce unipotent equivariance on a point to finite component-group invariants, and keep the averaging projector". This is Proposition 4.18 of the source, which the source line does not cite. It needs a definition of a perfect unipotent group over `𝔽_q`, the perfection of a group scheme with its group law, and the fact that a connected unipotent group has the cohomology of a point, so that `D_G(pt)` is `D_{π₀(G)}(pt)`. The `*Needs:*` line gives GroupSchemesOverABase §§4.6–4.8, which on main are the identity component over a field, the scheme of connected components and the group of connected components: nothing on unipotence or on perfections. SchemeAndStackFoundations §0.24 gives the perfection of a scheme, not of a group. ReductiveGroups Layer 5 (solvable and unipotent groups), on main, is not cited.

Cite the sections that provide these inputs (ReductiveGroups Layer 5 for unipotent groups, with the acyclicity statement located or stated), or move the sentence with the rest of the equivariant part as in R01, where the consumer can cite its own prerequisite for the perfect models.

## R03 (P2) — The compatibility of 5.12 does not say which invariant of an intermediate extension is compared, and the theorem's only source was not read

Section 5.12 defines (lines 6166–6168): "Compatibility means equality of the algebraic stalk Frobenius characteristic polynomials under the specified coefficient embeddings at every closed point." For a lisse sheaf this is one polynomial. The conclusion is about intermediate extensions, which are complexes, and there the sentence has two readings: the characteristic polynomial on each stalk cohomology sheaf `ℋ^i`, or the alternating product, which is what the trace functions over all finite extensions determine. They differ: the complex with the same Frobenius line `a` in degrees 0 and 1 and the zero complex both have trace function 0, while their polynomials in degree 0 are `1 − aT` and 1. The stalks of an intermediate extension are mixed, not pure, in each degree, so the degreewise statement does not follow from the alternating one.

What the proof of the headline statement uses is the alternating one: in the source (Boyarchenko, §6.3, proof of Lemma 6.5) the theorem is applied only to conclude the equality of the two trace functions. State the compatibility as equality, at every point over every finite extension, of the alternating traces of Frobenius on the stalk (equivalently of the alternating product of characteristic polynomials), and say that nothing is claimed degree by degree. The theorem itself is cited as "Fujiwara, Theorem 3" with no title, year or reference entry, as "reproduced" in Boyarchenko; Boyarchenko's text does not reproduce the statement, it refers to the terminology of Fujiwara's §1.2. Give the full reference (K. Fujiwara, Independence of ℓ for intersection cohomology (after Gabber), Adv. Stud. Pure Math. 36, 2002) and state the theorem with the hypotheses of that text, read at its locator.

## C01 — The supplier lists and the consumer list of the README do not know the new sections

Sections 5.11 and 5.12 bring in GroupSchemesOverABase §§4.6–4.8, a roadmap this README names only at line 6138, and new sections of roadmaps it already uses (SchemeAndStackFoundations §§0.24, 0.29, 1.18, 1.21; DeligneWeightsAndPurity §§0.15, 8.19). Neither the Dependencies of Layer 5 (line 6107) nor "Exact supplier contracts" names them, "Downstream consumers" does not name UnipotentCharacterSheavesOverFiniteFields, and "References" has no entry for Boyarchenko or for Fujiwara. A sentence at the end of each of the four lists would do. The pull request's description likewise does not say that this roadmap gains GroupSchemesOverABase as a supplier; one clause in its bullet on §§5.11–5.12 would do.

## C02 — The source lines cite labels of the TeX source, which a reader of the paper cannot find

The source lines of 5.11 and 5.12 (lines 6147–6150, 6187) give `l:perverse-weil`, `l:equivariant-perverse-weil`, `ss:derived-homs`, `ss:proof-orthonormality` and `l:dual-complex-conjugate`. These are not printed in arXiv:1006.2476v3. In that text the statements are Lemma 5.1, Lemma 5.3, §5.3 with Remark 5.2, §6.4, and Lemma 6.5 with Remark 6.6; the last two are in §6, not in the "§5" the first source line announces, and the reduction on a point is Proposition 4.18. Cite those numbers, and the published version (Amer. J. Math. 135 (2013), 663–719) beside the arXiv one.

## N01 — The two sections stand after the layer's `### Examples` and `### Dependencies`; placing them after 5.10 would keep them inside the layer's closing summary.

## N02 — Three sentences of 5.11 and 5.12 speak about the document, not the mathematics: "This charter uses that formulation as reproduced there; no independent verification of Fujiwara's original proof is claimed", "This compatibility theorem is a construction target, not an appeal to a bare Prop …", and the "Do not assert …" sentence of 5.11, which would read better as the statement that the comparison functor is not claimed to be fully faithful or essentially surjective on complexes.

## N03 — Line 6156 writes `t_{D P₀}=conj(t_{P₀})` with TeX subscripts outside a code span; put the formula in a code span.

## Questions for the author

- The compatibility theorem of 5.12 is a target with no route, and its `*Needs:*` line lists only §§2.10, 3.1–3.3, 5.3 and weight sections. Does the proof you intend need alterations or a trace formula from Layer 6? I could not read Fujiwara's text to see what its proof uses.

## Previous findings

- R01 — not repaired: line 6113 still reads "Construct the enhanced equivariant derived category by descent on the quotient presentation"; the scope paragraph at line 7745 is unchanged. Written again as R01.
- R02 — not repaired: lines 6130–6133 and the `*Needs:*` item "GroupSchemesOverABase §§4.6–4.8" are unchanged. Written again as R02.
- R03 — not repaired: lines 6166–6168 still define compatibility by "the algebraic stalk Frobenius characteristic polynomials"; "Fujiwara, Theorem 3" still has no reference entry. Written again as R03.

The small corrections C01 and C02 and the format notes N01–N03 of the previous review are likewise unchanged at this head and are carried above under the same numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 5.11 equivariant category (R01) | GlobalShtukasAndFunctionFieldLanglands §1.4 on main; merge order | §1.4 heading "ℓ-adic sheaves on stacks of finite type" present; positions 120 (this) and 407 (supplier of the category) | second owner, later in order | R01 |
| 5.11 reduction on a point (R02) | `G` finite constant `Γ`; `G` connected unipotent | `Γ`: invariants, mass `Σ_c 1/|Z(c)| = 1` for the regular class sum; connected: needs acyclicity of `G`, cited nowhere | input unowned | R02 |
| 5.11 `*Needs:*` GroupSchemesOverABase §§4.6–4.8 | headings on main | 4.6 identity component over a field; 4.7 scheme of components; 4.8 component group; no unipotence, no perfection | states part of what is used | R02 |
| 5.12 compatibility notion (R03) | line `a` in degrees 0 and 1 against the zero complex | alternating traces: `a − a = 0` and 0; degree-0 polynomials: `1 − aT` and 1 | two readings differ | R03 |
| 5.12 `t_{DP}=conj(t_P)` on a point | line with scalar `a`, weight 0 | dual scalar `a⁻¹`; `|a| = 1` under every embedding, so `conj(a) = a⁻¹` | true | none |
| 5.12 Check, other weights | line with scalar `q` (weight 2) | dual scalar `q⁻¹`, `conj(q) = q ≠ q⁻¹`; Tate factor `q^{−w}` needed | Check true | none |

The rows of the previous review for the untouched statements stand as in that review, of `9c01d3b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.11 | GroupSchemesOverABase §§4.6–4.8 | yes | in part | components of finite-type groups only (R02) |
| 5.11 | GlobalShtukasAndFunctionFieldLanglands §1.4 (named by the scope paragraph as owner) | yes | yes | owns the stack and equivariant formalism (R01) |

- The folder is byte-identical to the head the previous review read; the only commit since changes one line of `TauCetiRoadmap/UnipotentCharacterSheavesOverFiniteFields/Suggested.lean` (a `noncomputable` modifier), a folder of this pull request with its own review. Nothing outside the pull request's own folders is changed.
- Cross-roadmap citations resolved again on main: 2 (rows above); the other six rows of the previous review's citation table were not reopened.
- Source locators: none new; the five locators in Boyarchenko's text checked by the previous review stand. The venue of that paper was verified from the publisher's metadata (Amer. J. Math. 135 (2013), 663–719). None of the seeded sample's sections lies in changed text.
- Record: no layer, item or heading of the README at the merge base is removed or renamed; the change against main is 84 added lines, no Lean declaration added or removed.
- Dependency check: `depcheck: 40 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean`: exit 0, seven `sorry` warnings and nothing else. The automatic checks passed apart from the TeX subscripts of N03.

Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleCohomologyFoundations, FourierDeligneTransform and GlobalShtukasAndFunctionFieldLanglands §1.4; the equivariant constructible derived category is shared: owner GlobalShtukasAndFunctionFieldLanglands §1.4 (R01). The dual-trace statement and the intermediate-extension compatibility of 5.12 have no other owner.

Source independence: 5 passages compared with 1 source (changed passages only, as in the previous review; no passage changed since), none shared; largest share Boyarchenko arXiv:1006.2476v3, 5 of 7 locators in the changed text; contents not compared, the change adds no layer.

Research link: Sections 5.11–5.12 are the Weil formalism and the dual-trace lemma that Boyarchenko (2013, arXiv:1006.2476) uses for the orthonormality of trace functions of character sheaves on unipotent groups; the roadmap as a whole states the decomposition theorem of Beilinson–Bernstein–Deligne (1982) and the Fujiwara–Varshavsky trace formula. Rests on the README's sources and Boyarchenko §§5–6.

Scope: mainstream mathematics — the two added sections state results of M. Boyarchenko, Character sheaves and characters of unipotent groups over finite fields, Amer. J. Math. 135 (2013), 663–719 (venue verified from the publisher's metadata), resting on Beilinson–Bernstein–Deligne, Astérisque 100 (1982, not reopened); the author of the pull request matches no cited author.

## Not verifiable

- Fujiwara, Independence of ℓ for intersection cohomology (after Gabber), §1.2 and Theorem 3: no legal copy found by the previous review (the publisher's page offers no open file) and none looked for again; the statement and hypotheses of the compatibility theorem of 5.12 were not checked against it.
- The mapping of the five TeX labels to printed numbers was inferred from the label names and the arXiv PDF; the TeX source was not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** The compatibility theorem of 5.12 (line 6187) rests on Fujiwara's Theorem 3, which could not be read from a legal copy; only Boyarchenko's use of it (arXiv:1006.2476v3, §6.3) was checked.
