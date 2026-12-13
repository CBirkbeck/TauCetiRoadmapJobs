# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 0ea7be7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 85 lines changed in Layer 4, the scope paragraph and the references since `6dc9ef3`. The previous finding is repaired: Layer 4 now states the vertex operator superalgebra, the finite-order strongly-graded generalized g-twisted module and the supercategory constructions itself, and each agrees with McRae (arXiv:1910.13226v2) at the locator given; the earlier small correction and both format notes are repaired too. No finding and no small correction; two format notes, none blocking. The licence question for a human stands as before.

## N01 — The [McRae] reference entry does not list the locators the new paragraphs use

The entry under References (line 981) still reads "Assumption 3.1, Theorems 3.3, 4.14–4.15 and 4.17, Remark 4.16", while the body now also rests on §2.1, Definitions 2.1, 2.3, 2.6, §2.3, Definitions 4.1, 4.3, 4.6 and Propositions 4.11 and 4.13. Adding them keeps the entry a complete index of what is cited.

## N02 — The owned-carrier paragraph could say where the two vertex-algebraic definitions belong

The paragraph at line 644 says Layer 4 owns the vertex operator superalgebra and the g-twisted module and compares them with the Layer 1 carriers of VertexOperatorAlgebrasAndTensorCategories. One sentence saying that these two definitions belong with that roadmap's Layer 0 and Layer 1 definitions would tell a later reader of either roadmap where to look for them.

## Previous findings

- R01 — repaired: "Layer 4 owns the following definitions…" (line 644) states the superalgebra and the g-twisted module after Definitions 4.1, 4.3, 4.6; both `*Needs:*` lines cite VertexOperatorAlgebrasAndTensorCategories Layer 1 and Layers 7–9.
- C01 — repaired: "TannakianCategories may be consumed only for a specifically stated super fibre-functor interface, not as an owner of these monoidal or crossed supercategories" (line 674); the scope paragraph (line 852) gives it only super fibre functors, which its §4.4 has.
- N01 — repaired: the two sentences on how the sources were read are replaced by statements of the remaining inputs.
- N02 — repaired: [Hu3] has a reference entry; "Theorem 4.20/Corollary 4.23"; a blank line precedes the regular-algebra paragraph; "three-variable absolute convergence".

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 4, owned carriers, `*Needs:*` (line 660) | VertexOperatorAlgebrasAndTensorCategories Layer 1 | main and its open revision: generalized modules, strongly-graded setting, completions (1.1–1.7) | yes | none |
| Layer 4, owned carriers, `*Needs:*` (line 660) | VertexOperatorAlgebrasAndTensorCategories Layers 7–9 | main and its open revision: P(z)-tensor products, analytic suppliers, HLZ coherence | yes | none |
| Layer 4, McRae route, `*Needs:*` (line 704) | VertexOperatorAlgebrasAndTensorCategories Layer 1, Layers 7–9 | as above | yes | none |
| Layer 4, Huang route (line 598) | VertexOperatorAlgebrasAndTensorCategories Layer 8 | "analytic suppliers and transport" | yes | none |
| Layer 4 (line 674), scope (line 852) | TannakianCategories: super fibre functors | open new roadmap, §4.4 | yes | named as scope boundary, not consumed |

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 4: vertex operator superalgebra | [McRae] Def. 4.1, Remarks 4.2, 4.4, 4.5 (Mcr19 lines 1498–1545) | ½ℤ-grading, even Y with integer modes, 1∈A_(0), ω∈A_(2), sign (−1)^(|a||b|), no `A_i=⊕_(i/2+ℤ)` requirement; truncation as `A((x))` | as source, with its truncation slip corrected | none |
| Layer 4: logarithm η of finite-order g | g=id; g=P_A on odd a; g of order N | η=0; α=½; α∈(1/N)ℤ∩[0,1), nilpotent part 0 since g is semisimple; source lines 1546–1553 | holds | none |
| Layer 4: g-twisted module, equivariance and Jacobi identity | a with `ga=e^(2πiα)a`; g=id | equivariance forces `e^(2πiα)e^(−2πi(n+1))=1`, modes n∈α+ℤ; right side carries `x₁^(−α)`, matching; g=id gives `x₁⁻¹δ((x₂+x₀)/x₁)=x₂⁻¹δ((x₁−x₀)/x₂)`, the untwisted identity; Def. 4.6 lines 1561–1609 | holds | none |
| Layer 4: truncation and grading restriction of W | [McRae] Def. 4.6 items 2, 3 | `W_[h+r]=0` for real r≪0 per h; `a_(n+m;j)w=0` for integer m≫0 independent of j | as source | none |
| Layer 4: no chosen g-action on W; g=id recovers generalized modules | [McRae] Remarks 4.7, 4.9 | lines 1610–1624 | as source | none |
| Layer 4: S(C), tensor of morphisms, interchange law | f₂, g₁ odd | `(f₁P^|f₂|⊠f₂)(g₁P^|g₂|⊠g₂)`: `Pg₁=(−1)^|g₁|g₁P` gives sign `(−1)^(|f₂||g₁|)`=−1; (2.2), lines 203, 249 | holds | none |
| Layer 4: unit (1,0), braiding sign (−1)^(ij), superalgebra, Rep_C A, cokernel tensor product | i=j=1 | sign −1, so commutativity for the signed braiding is supercommutativity; Def. 2.1 and lines 251–324; only even-morphism category abelian (line 303) | as source | none |
| Layer 4: g-sector, crossed supercategory | [McRae] Def. 2.3, 2.6 | `μ_W(g⊠id)M=μ_W` (line 438); T_h sends the g-sector to hgh⁻¹; braiding `X_g⊠Y→T_g(Y)⊠X_g`; two hexagon/heptagon diagrams | as source | none |
| Layer 4: Assumption 3.1 and parity-compatible equivariantization | Γ trivial with A purely even | P_A=id∈Γ, |Γ|=1, `ι_Aε_A=id`, `μ_Acoev_A=ι_A`; `φ_W(P_A)=P_W` forces even morphisms, an ordinary braided category (Thm 2.12, lines 952–959) | holds; README rightly does not assert |Γ| even | none |
| Layer 4: Def. 4.6 ⇔ Def. 2.3 | [McRae] Prop. 4.11, 4.13, Thm 4.14 | setting: Γ∋P_A, C strongly-graded generalized `A^Γ`-modules containing A with vertex tensor structure (lines 1671–1700) | as stated, a target | none |

The rows for the untouched statements stand as in the previous review, of `6dc9ef3`.

- Source locators checked against the text: 20 in [McRae] (§2.1, Def. 2.1, 2.3, 2.6, §2.3, Thm 2.12, Assumption 3.1, Thm 3.3, Def. 4.1, 4.3, 4.6, Remarks 4.2, 4.4, 4.5, 4.7, 4.9, Prop. 4.11, 4.13, Thm 4.14, 4.15); all as the README uses them. The seeded sample targets (0.1–3.2) lie outside the change.
- Cross-roadmap citations resolved: 5 (table above), all found and stating what is used. Pins: neither Mathlib nor Tau Ceti has a vertex operator superalgebra or twisted module (`TauCeti/Algebra/Vertex` has `FormalVertexAxioms`, `WeakModule` only), and no other roadmap, on main or open, defines them or the supercategories.
- Record: no layer or heading removed, retitled or added by this change; nothing changed outside the folder; `Suggested.lean` unchanged, declares nothing (no probe, no signature comparison).
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the description states the new owned definitions and supercategory constructions, the Tannakian boundary, the Layer 1 and Layers 7–9 suppliers, the repairs of the format notes, that only `README.md` changes, and the dependency on the open revision of VertexOperatorAlgebrasAndTensorCategories; no sentence contradicted by the head.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, VertexOperatorAlgebrasAndTensorCategories; nothing shared (the superalgebra, twisted-module and supercategory definitions this change adds are stated in none of them). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 9 passages compared with 1 source ([McRae]), none shared beyond the formulas the mathematics forces; largest share [EGNO] as in the previous review; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky, with McRae's twisted-module equivariantization theorem (arXiv:1910.13226). Rests on the README's references and the sources as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements that a hosted build of this head passed and that an independent review of the text passed: not checkable from the head.
- Agreement of the arXiv numbering of [McRae] with its journal version: only arXiv:1910.13226v2 was read, the version the README cites.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in McRae at Definition 4.1, axiom 3 (arXiv:1910.13226v2, p. 24): the source says the modes `u_n v` vanish for n sufficiently negative; it should be for n sufficiently large, as its own condition `Y(u,x)v ∈ V((x))` requires; affects nothing.
- **Error** in McRae at Assumption 3.1, first condition (arXiv:1910.13226v2, p. 16): the source says containing the parity involution makes the order of G even; it should be even only when the odd part of V is nonzero, since otherwise the parity involution is the identity; affects nothing.

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
