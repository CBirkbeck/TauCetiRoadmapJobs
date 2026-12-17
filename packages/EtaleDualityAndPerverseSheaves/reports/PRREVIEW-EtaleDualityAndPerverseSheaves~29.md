# Review of EtaleDualityAndPerverseSheaves (pull request #6792 at 9c01d3b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 84 changed lines since `54914d7`. The two added sections, 5.11 and 5.12, were read against Boyarchenko's arXiv:1006.2476v3 (§§5.1–5.4, §6.3), against every supplier section their `*Needs:*` lines cite, and against the untouched passages they affect (§5.1, the scope paragraph, the layer's Dependencies and the supplier lists). Three findings: the equivariant half of 5.11 plans a category that this README's own scope paragraph assigns to GlobalShtukasAndFunctionFieldLanglands §1.4 and that another open roadmap also constructs; its unipotent-group inputs are cited nowhere; and the compatibility notion of 5.12 does not say which invariant of a complex is compared, while its only source for the theorem could not be read. There are two small corrections and three format notes; nothing is left for a human to decide beyond one unread source.

## R01 (P2) — The equivariant derived category that 5.11 constructs already has an owner, and the scope paragraph of this README says so

Section 5.11 opens with "Construct the enhanced equivariant derived category by descent on the quotient presentation" (line 6113) and lifts the six functors, tensor and duality to it. The scope paragraph, untouched at line 7745, says "The scope is separated finite-type **schemes**" and that constructible coefficients, the six operations, perverse sheaves and the Frobenius trace formula on algebraic stacks over a finite field or its algebraic closure "are GlobalShtukasAndFunctionFieldLanglands §1.4". That section, on main, defines `D_c` of an algebraic stack with all six operations, Verdier duality and the perverse t-structure, states that on a quotient `[Y/H]` by a smooth affine group these are the `H`-equivariant categories of `Y`, and proves the trace formula for stacks with the inverse-automorphism weighting (its Check on `BΓ` is the finite-groupoid mass formula 5.11 names). The open roadmap UnipotentCharacterSheavesAndModularPackets (#6721), in its conventions and §0.1, sets up `D_G(X)` for a perfect unipotent `G` a third time, as an action-descent comparison and "not a second general theory of derived sheaves". An implementer therefore has three plans of one category, and this README contradicts itself about whether it plans it.

This roadmap cannot repair the overlap by citation: GlobalShtukasAndFunctionFieldLanglands §1.4 needs this roadmap's §0.5 and Layer 2 and stands later in the merge order, and #6721 is not on main. The smallest change is to keep in 5.11 what is about schemes (the category of pairs `(M, φ : F*M ≅ M)` of complexes on `X`, the lift of the operations to it, `RHom^Weil` and its comparison with the arithmetic `RHom` of §5.1) and to state the equivariant part (the equivariant category of pairs, the equivariant full faithfulness, equivariant integration, the reduction on a point) in UnipotentCharacterSheavesOverFiniteFields, which may cite GlobalShtukasAndFunctionFieldLanglands §1.4 for the category and this roadmap's 5.11 for the scheme statements. If the equivariant statements stay here instead, the scope paragraph has to say in one clause how they differ from GlobalShtukasAndFunctionFieldLanglands §1.4, and that section has to cite them rather than state them.

## R02 (P2) — The reduction "on a point to finite component-group invariants" rests on facts about unipotent groups that no cited section provides

The second paragraph of 5.11 (lines 6130–6133) asks to "Reduce unipotent equivariance on a point to finite component-group invariants, and keep the averaging projector". This is Proposition 4.18 of the source (with its §A.14), which the source line does not cite. It needs a definition of a perfect unipotent group over `𝔽_q`, the perfection of a group scheme with its group law, and the fact that a connected unipotent group has the cohomology of a point, so that `D_G(pt)` is `D_{π₀(G)}(pt)`. The `*Needs:*` line gives GroupSchemesOverABase §§4.6–4.8, which state the identity component and the component group of a group (locally) of finite type over a field and say nothing of unipotence or of perfections; SchemeAndStackFoundations §0.24 gives the perfection of a scheme, not of a group. ReductiveGroups Layer 5 (solvable and unipotent groups), on main, is not cited, and the perfect models are what #6721 §0.1 constructs.

Cite the sections that provide these inputs (ReductiveGroups Layer 5 for unipotent groups, with the acyclicity statement located or stated), or move the sentence with the rest of the equivariant part as in R01, where the consumer can cite #6721 §0.1 for it.

## R03 (P2) — The compatibility of 5.12 does not say which invariant of an intermediate extension is compared, and the theorem's only source was not read

Section 5.12 defines (lines 6166–6168): "Compatibility means equality of the algebraic stalk Frobenius characteristic polynomials under the specified coefficient embeddings at every closed point." For a lisse sheaf this is one polynomial and is the same as equality of the traces over every finite extension. The conclusion, however, is about intermediate extensions, which are complexes, and there the sentence has two readings: the characteristic polynomial on each stalk cohomology sheaf `ℋ^i`, or the alternating product, which is what the trace functions over all finite extensions determine. They are different notions: the complex with the same Frobenius line in degrees 0 and 1 and the zero complex have equal trace functions and unequal polynomials in each degree. The stalks of an intermediate extension are mixed, not pure, in each degree, so the degreewise statement does not follow from the alternating one.

What the proof of the headline statement uses is the alternating one: in the source (Boyarchenko, §6.3, proof of Lemma 6.5; `Boyarchenko-2013` lines 1199–1210) the theorem is applied only to conclude the equality of the two trace functions. State the compatibility as equality, at every point over every finite extension, of the alternating traces of Frobenius on the stalk (equivalently of the alternating product of characteristic polynomials), and say that nothing is claimed degree by degree. The theorem itself is cited as "Fujiwara, Theorem 3" with no title, year or reference entry, as "reproduced" in Boyarchenko; Boyarchenko's text does not reproduce the statement, it refers to the terminology of Fujiwara's §1.2. Give the full reference (K. Fujiwara, Independence of ℓ for intersection cohomology (after Gabber), Adv. Stud. Pure Math. 36, 2002) and state the theorem with the hypotheses of that text, read at its locator.

## C01 — The supplier lists and the consumer list of the README do not know the new sections

Sections 5.11 and 5.12 bring in GroupSchemesOverABase §§4.6–4.8, a roadmap this README names nowhere else, and new sections of roadmaps it already uses (SchemeAndStackFoundations §§0.24, 0.29, 1.18, 1.21; DeligneWeightsAndPurity §§0.15, 8.19). Neither the Dependencies of Layer 5 (line 6107) nor "Exact supplier contracts" names them, "Downstream consumers" does not name UnipotentCharacterSheavesOverFiniteFields, and "References" has no entry for Boyarchenko or for Fujiwara. A reader of the contracts cannot see that Layer 5 now depends on group schemes and quotient stacks. A sentence at the end of each of the four lists would do. The pull request's description likewise does not say that this roadmap gains GroupSchemesOverABase as a supplier.

## C02 — The source lines cite labels of the TeX source, which a reader of the paper cannot find

The source lines of 5.11 and 5.12 (lines 6147–6150, 6187) give `l:perverse-weil`, `l:equivariant-perverse-weil`, `ss:derived-homs`, `ss:proof-orthonormality` and `l:dual-complex-conjugate`. These are not printed in arXiv:1006.2476v3. In that text the statements are Lemma 5.1, Lemma 5.3, §5.3 with Remark 5.2, §6.4, and Lemma 6.5 with Remark 6.6; the last two are in §6, not in the "§5" the first source line announces, and the reduction on a point is Proposition 4.18. Cite those numbers.

## N01 — The two sections stand after the layer's `### Examples` and `### Dependencies`, so they read as outside Layer 5's closing summary; placing them after 5.10 would keep the layer's shape.

## N02 — Three sentences of 5.12 and 5.11 speak about the document, not the mathematics: "This charter uses that formulation as reproduced there; no independent verification of Fujiwara's original proof is claimed", "This compatibility theorem is a construction target, not an appeal to a bare Prop …", and the "Do not assert …" sentence of 5.11, which would read better as the statement that the comparison functor is neither faithful nor essentially surjective on complexes.

## N03 — Line 6156 writes `t_{D P₀}=conj(t_{P₀})` with TeX subscripts outside a code span; put the formula in a code span.

## Questions for the author

- The compatibility theorem of 5.12 is a target with no route, and its `*Needs:*` line lists only §§2.10, 3.1–3.3, 5.3 and weight sections. Does the proof you intend need alterations or a trace formula from Layer 6? I could not read Fujiwara's text to see what its proof uses.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 5.11 Check: geometric and arithmetic self-Hom at a point | `Spec 𝔽_q`, trivial line | geometric `RHom` = line in degree 0; arithmetic = fibre of `1−F=0`: line in degrees 0 and 1 (agrees with §5.1 Check) | true | none |
| 5.11 Check: Weil line with scalar ℓ | scalar ℓ, scalar 1, scalar `q⁻¹` | ℓ is not an ℓ-adic unit: no continuous descent; 1 and `q⁻¹` (ℓ≠p) are units: descend; matches DeligneWeightsAndPurity §5.2 Check | true | none |
| 5.11 perverse full faithfulness, equivariant | source Lemma 5.3 | action and projection maps smooth of relative dimension `dim G`; pullbacks perverse up to shift `dim G`; §5.1(b) applies | supported | R01 on ownership |
| 5.11 equivariant category | GlobalShtukasAndFunctionFieldLanglands §1.4; #6721 §0.1 | both construct it; merge order 120 (this) < 405 (GlobalShtukas) | two other owners | R01 |
| 5.11 reduction on a point | `G` finite constant `Γ`; `G` connected | `Γ`: invariants, mass `Σ_c 1/|Z(c)| = 1`; connected: needs acyclicity, uncited | input unowned | R02 |
| 5.12 `t_{DP}=conj(t_P)` on a point | line with scalar `a`, weight 0 | dual scalar `a⁻¹`; `|a|=1` under every embedding so `conj(a)=a⁻¹` | true | none |
| 5.12 on a smooth curve | `P=L[1](1/2)`, `L` weight 0 | `t_P=−q^{−1/2}t_L`; `DP=L^∨[1](1/2)`, `t_{DP}=−q^{−1/2}t_{L^∨}`; `√q` real | true | none |
| 5.12 other weights | `P` of weight `w` | `t_{DP}=q^{−w}·conj(t_P)`; `w=0` only gives the stated formula | Check true | none |
| 5.12 non-perverse pure complex | `ℚ̄_ℓ(−1)[−2]` on a point (pure of weight 0) | trace `q`; dual `ℚ̄_ℓ(1)[2]`, trace `q⁻¹ ≠ conj(q)` | exclusion is necessary and stated | none |
| 5.12 compatibility notion | line `a` in degrees 0 and 1 vs zero complex | traces: 0 and 0; degreewise polynomials: `1−aT` vs 1 | two readings differ | R03 |
| 5.12 CM remark | weight-0 Weil number; `√q` | `Q(α)` CM or totally real; `√q ∈ Q(√q, i)`, a CM field | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.11 | EnhancedDerivedSheaves §§0.1–0.4, E1.3–E1.4 | yes | yes | enhanced categories, tensor, Hom, pullback, pushforward |
| 5.11 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5–F.6, F.10.1–F.10.3 | yes | yes | adic coefficients, duality, Frobenius, traces |
| 5.11 | SchemeAndStackFoundations §§0.24, 0.29, 1.18, 1.21 | yes | yes | perfection of schemes, Frobenius, stacks, `[X/G]` |
| 5.11 | GroupSchemesOverABase §§4.6–4.8 | yes | in part | components of finite-type groups; no unipotence, no perfect groups (R02) |
| 5.11 | DeligneWeightsAndPurity §5.2 | yes | yes | Weil sheaves, descent criterion on a point |
| 5.12 | EtaleCohomologyFoundations §§F.5–F.6, F.10.1–F.10.3 | yes | yes | duality, traces |
| 5.12 | SchemeAndStackFoundations §0.24 | yes | yes | perfection is an equivalence of small étale sites |
| 5.12 | DeligneWeightsAndPurity §§0.15, 8.1–8.2, 8.19 | yes | yes | half twists, weights, purity under duality, semisimplicity |

- Source locators checked against the text: 5 in Boyarchenko arXiv:1006.2476v3 (Lemma 5.1 at `Boyarchenko-2013` line 1031, §5.3 and Remark 5.2 at 1043–1059, §5.4 and Lemma 5.3 at 1060–1101, Lemma 6.5 and Remark 6.6 at 1195–1210, Proposition 4.18 at 994–1004). None of the seeded sample's sections lies in the changed or affected text.
- Cross-roadmap citations resolved: 8 rows above, all on main; internal §§2.10, 3.1–3.3, 5.1, 5.3 exist and §5.1(b) states the full faithfulness 5.11 extends.
- Record: no layer, item or heading of the README at the merge base is removed or renamed; the change is 84 added lines. `Suggested.lean` is unchanged from the merge base; no Lean declaration is added, so no library declaration was opened.
- Dependency check: `depcheck: 40 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks passed apart from the TeX subscripts of N03; the targeted build of the unchanged Lean file passed.
- The pull request changes nothing outside the three folders named as its own.

Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleCohomologyFoundations, FourierDeligneTransform, and GlobalShtukasAndFunctionFieldLanglands §1.4 and UnipotentCharacterSheavesAndModularPackets §0.1 (#6721); the equivariant constructible derived category is shared: owner GlobalShtukasAndFunctionFieldLanglands §1.4 (R01). The dual-trace statement and the intermediate-extension compatibility of 5.12 have no other owner.

Source independence: 5 passages compared with 1 source (changed passages only), none shared; largest share Boyarchenko arXiv:1006.2476v3, 5 of 7 locators in the changed text; contents not compared, the change adds no layer.

Research link: Sections 5.11–5.12 are the Weil formalism and the dual-trace lemma that Boyarchenko (2013, arXiv:1006.2476) uses for the orthonormality of trace functions of character sheaves on unipotent groups; the roadmap as a whole states the decomposition theorem of Beilinson–Bernstein–Deligne (1982) and the Fujiwara–Varshavsky trace formula. Rests on the README's sources and Boyarchenko §§5–6.

## Not verifiable

- Fujiwara, Independence of ℓ for intersection cohomology (after Gabber), §1.2 and Theorem 3: no legal copy found (the publisher's page offers no open file); the statement and hypotheses of the compatibility theorem of 5.12 were not checked against it.
- The mapping of the five TeX labels to printed numbers was inferred from the label names and the arXiv PDF; the TeX source was not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** The compatibility theorem of 5.12 (line 6187) rests on Fujiwara's Theorem 3, which could not be read from a legal copy; only Boyarchenko's use of it (arXiv:1006.2476v3, §6.3) was checked.
