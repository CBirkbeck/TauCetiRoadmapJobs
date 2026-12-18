# Review of ConcreteFusionCategories (pull request #6862 at 93fc6e5)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 91 changed lines since `0d4dfa0`. The two new sections, 2.3 and 2.4, were read in full against Davydov–Nikshych §§5.1–5.2 (arXiv v1), their formulas recomputed on small groups, and their supplier citations resolved. Changes are needed for one finding: the last Check of 2.3 says that a nonsymmetric β separates the two α-induction constraints, which is false (they differ exactly when `b_q` is nontrivial on B). There are five small corrections and no format note; nothing is left for a human to decide beyond the note on the source's version.

## R01 (P2) — The last Check of 2.3 is false: whether the two α-induction constraints differ is decided by `b_q` on B, not by the symmetry of β

The Check reads "A nonsymmetric β and its inverse transpose give different α-induction constraints" (2.3, line 220). An implementer who uses it as a test will expect the two module-functor constraints to differ whenever β is nonsymmetric, and to have no reason to differ when β is symmetric; both expectations fail.

By the formulas of the same section, the constraints are `β(a,b)` for α⁺ and `β(b,a)⁻¹` for α⁻, so they coincide for all a, b in B exactly when `β(a,b)β(b,a)=b_q(a,b)=1` on B. Two instances:

- A=B=C₃×C₃, q=1, c=1, ω=1, `β((a,b),(c,d))=ζ^(ad−bc)` with ζ a primitive cube root of unity. Then β(x,x)=1=q(x), β is bimultiplicative and nonsymmetric (β(e₁,e₂)=ζ, β(e₂,e₁)=ζ⁻¹), and `β(y,x)⁻¹=β(x,y)`: β equals its inverse transpose and the two constraints coincide. This is as it must be, since the braiding is symmetric.
- A=B=C₃, `q(x)=ζ^(x²)`, `β(x,y)=ζ^(xy)`. Here β is symmetric, yet `β(1,1)=ζ` and `β(1,1)⁻¹=ζ⁻¹` differ, because `b_q(1,1)=ζ²≠1`.

The smallest repair is to state the true criterion with one witness on each side, for example: "The two α-induction constraints `β(a,b)` and `β(b,a)⁻¹` coincide on B iff `b_q` is trivial on B: they agree for the alternating β on C₃×C₃ with q=1, and differ for `β(x,y)=ζ^(xy)` on C₃."

## C01 — The locators of 2.3 and 2.4 are labels of the TeX source, which a reader of the paper cannot find

Sections 2.3 and 2.4 (lines 211–212 and 241–242) and the reference entry (lines 465–467) cite [DN] by names such as `def beta`, `betax`, `beta bijection`, `am`, `half br`. These occur only in the TeX source of the arXiv submission; the PDF prints numbers. In arXiv v1 the items are: equations (63) (the cochain condition), (64) (the definition of β), (66), (67) (the diagram of abelian and ordinary cohomology), (68); Proposition 5.1, Corollary 5.2, Remark 5.3, Lemma 5.4; and for 2.4 Proposition 5.8 with (69) and (70), Remark 5.9 with (71), Remark 5.10 and the two embeddings displayed after it. The α-induction character formulas, which 2.3 states, are in the proof of Proposition 5.5, which 2.3 does not cite. Replacing the labels by these numbers, with "numbered as in arXiv v1", repairs it. The paper is published (Algebra & Number Theory 7 (2013), no. 6, 1365–1403, by its Crossref record); the reference entry would do well to say so.

## C02 — The supplier contract pins TensorMoritaAndCentres §1.3 to a pull request and a commit that is no longer its head

The contract says "TensorMoritaAndCentres §1.3's general α-induction supplier is specified in PR #6631 at `2727390f38b643a25edf4e0fc4d0bff9c7a2aa13`" (lines 438–439). That pull request's head is now `82b64ea`, so the sentence is already out of date, and it will mean nothing once the section is on main; a README cites a supplier by roadmap and section only. The section is there at the present head and states what 2.3 uses (below), so the repair is the sentence alone: "TensorMoritaAndCentres §1.3 supplies the two α-induction functors for a braided category acting on an exact module; §2.3 uses its functors and natural transformations." The description's "#6631 supplies α-induction at `2727390…`" has the same stale hash; the dependency itself is rightly declared there.

## C03 — Most of the character duality that 2.4 asks to construct is in the pinned Mathlib

2.4 opens "Construct finite character duality Â=Hom(A,k×), the perfect evaluation pairing, canonical biduality, extension of a subgroup character" and the contract adds that these "are constructed in §2.4" (lines 224–226, 441–442). `Mathlib/GroupTheory/FiniteAbelian/Duality.lean` at the pin has, for a finite commutative group G and a commutative monoid M with enough roots of unity: `CommGroup.forall_apply_eq_apply_iff` (characters separate points), `CommGroup.monoidHomMonoidHomEquiv` with `CommGroup.apply_monoidHomMonoidHomEquiv` (biduality by evaluation), `MonoidHom.domRestrict_surjective` (extension of a subgroup's character), `CommGroup.card_domRestrictHom_ker` and `CommGroup.subgroupOrderIsoSubgroupMonoidHom` (annihilators); `Mathlib/RingTheory/RootsOfUnity/AlgebraicallyClosed.lean` gives the instance of `HasEnoughRootsOfUnity` over a separably closed field. An implementer following the text would rebuild them. Name these under "From Mathlib and Tau Ceti" and keep in 2.4 what is not there: the dual exact sequence of B≤A as a sequence, and the transpose maps with their composition order.

## C04 — "Their centralizer and intersection formulas" in 2.4 are promised but not stated

2.4 says "Prove their centralizer and intersection formulas" (line 237) of the two images `a↦(a,1)` and `a↦(a,σ̃(a)⁻¹)` without saying what the formulas are. From `B_Q((a,1),(a′,φ′))=φ′(a)b_q(a,a′)`: the centralizer of the first image is the set of `(a′,σ̃(a′)⁻¹)`, the second image, and symmetrically; the two images meet in `{(a,1) : a∈rad(b_q)}`. Writing these two statements in the sentence makes the target definite.

## C05 — The module docstring of `Suggested.lean` does not mention the two statements the overview now announces

The overview gains a paragraph on the module coordinates `(B,β)` and on `Z(C(A,q))≃C(A⊕Â,Q)`, but the docstring of `Suggested.lean` still accounts only for 1.2, 3.2, 4.1 and 2.1. Neither new statement is statable at the pins (the braided category C(A,q) of 2.1, its module categories and the braided equivalence need carriers that are absent); one sentence in the docstring saying so, with the missing carriers, keeps the file's account complete.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 cochain convention: `d_DNγ=ω` is the inverse of the Conventions' d | general γ | `d_DNγ=γ(x+y,z)γ(x,y)/(γ(x,y+z)γ(y,z))`; Conventions `dγ=γ(y,z)γ(x,y+z)/(γ(x+y,z)γ(x,y))`; product 1, so `dγ=ω⁻¹`; DN (63) | holds | none |
| 2.3 `β=c·γ/γᵗ`: `β(x,x)=q(x)`, `ββᵗ=b_q`, bimultiplicative | sVec (A=C₂, q(1)=−1, γ=1); semion (q(1)=i) | `β(x,x)=c(x,x)=q(x)`; `β(x,y)β(y,x)=c(x,y)c(y,x)`; sVec: β(1,1)=−1, square 1 ✓; semion: i²=−1≠β(0,1)=1, no β | holds; DN Prop. 5.1, (68) | none |
| 2.3 bijection of module classes with pairs (B,β) | A=1; Vec_{C₂}; sVec; A=C₂×C₂, q=1; semion | 1; 2 (=2 subgroups, H²(C₂)=0); 2; 5 subgroups, B=A needs zero diagonal over 𝔽₂ so b₁₂=b₂₁: 2 forms, total 6 = 5+\|H²(C₂²,k×)\|; semion: only B=0 | holds; DN Cor. 5.2 | none |
| 2.3 exact sequence `1→B̂→Aut_C(M(B,β))→A/B→1` | B=0; B=A, q=1, β=1 | B=0: M=C, Aut=A; B=A: M=Vec, `Fun_C(Vec,Vec)=Rep(A)`, invertibles Â | holds; DN Lemma 5.4 | none |
| 2.3 α-induction characters `b↦β(b,−)`, `b↦β(−,b)⁻¹` | read at the proof of DN Prop. 5.5 | α⁺ constraint β(a,b), α⁻ constraint β(b,a)⁻¹ | holds | none |
| 2.3 Checks 1–3 | B=0; semion B=A | rank \|A/B\|=\|A\|; i is not the diagonal of a bicharacter on C₂ | hold | none |
| 2.3 last Check (R01) | C₃×C₃ alternating, q=1; C₃, β=ζ^(xy) | nonsymmetric, constraints equal; symmetric, constraints ζ against ζ⁻¹ | false as written | R01 |
| 2.4 `Q(a,φ)=φ(a)q(a)`, polar form, nondegeneracy | general; q=1; semion | `B_Q=φ′(a)φ(a′)b_q(a,a′)`; radical: a′=0 gives a=0, then φ=1; q=1: φ(a); semion: 1, 1, i, −i (twists of semion ⊠ its reverse) | holds; DN Prop. 5.8, Rem. 5.9 | none |
| 2.4 the two images preserve q and q⁻¹ | general a | `Q(a,1)=q(a)`; `Q(a,σ̃(a)⁻¹)=b_q(a,a)⁻¹q(a)=q(a)⁻²q(a)=q(a)⁻¹` | holds | none |
| 2.4 centralizer and intersection (C04) | general | centralizer of `{(a,1)}`: `φ′=σ̃(a′)⁻¹`; intersection: a∈rad(b_q) | true once stated | C04 |
| 2.4 half-braiding orientation | Mathlib `CategoryTheory.HalfBraiding` | library `β U : X ⊗ U ≅ U ⊗ X` (central object first); DN (70) has it second; the text asks for the conversion | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | CohomologyOfGroups §6.1 | yes, on main | yes: normalized cochains | as in 0.2 and 1.2 |
| 2.3 | TensorMoritaAndCentres §0.2 | yes, on main | yes: module functors as bimodules, composition | |
| 2.3 | TensorMoritaAndCentres §1.3 | not on main; at the head `82b64ea` of the pull request the description declares as a dependency | yes: α⁺, α⁻ for a braided finite tensor category and an exact module, with the constraints `c_(X,Y)` and `c_(Y,X)⁻¹`, no invertibility assumed | C02 |
| 2.4 | TensorMoritaAndCentres §3.1 | yes, on main | yes: comparison with the half-braiding centre, `FPdim Z(C)=FPdim(C)²` | |

- Source locators checked against the text: 14 (DN (63), (64), (66)–(71), Prop. 5.1, Cor. 5.2, Rem. 5.3, Lemma 5.4, proof of Prop. 5.5, Prop. 5.8, Rem. 5.9–5.10, the embeddings; DN lines 1063–1280).
- Library declarations opened at the pin: `CategoryTheory.HalfBraiding` (`Mathlib/CategoryTheory/Monoidal/Center.lean`); the six declarations of C03 (`Mathlib/GroupTheory/FiniteAbelian/Duality.lean`, `Mathlib/RingTheory/RootsOfUnity/AlgebraicallyClosed.lean`).
- Cross-roadmap citations resolved: 4 (table above); FusionExtensionsAndBrauerPicard §§1.7–1.10 exist in this pull request and cite §§2.3–2.4; this roadmap takes nothing from them.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error, no warning; the file is unchanged and declares nothing, so there is no probe and no signature to compare.
- Record against the merge base: 91 insertions, no deletion; no layer or item removed, renumbered or retitled.
- Previous review: it read another pull request's head and had no finding; nothing to follow up.
- Files changed outside the folder: only `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/`, the pull request's own second folder, reviewed separately.

Overlap check: read FusionExtensionsAndBrauerPicard (this pull request, main, and the two open revisions), TensorMoritaAndCentres (main and its open revision), BraidedFusionWittAndCores, FusionArithmeticAndLifting, TensorGroupActionsAndEquivariantization; the modules M(B,β) and the centre `Z(C(A,q))` are owned here (2.3–2.4) and nowhere else; their invertibility criterion, the Picard group law and the boundary are owned by FusionExtensionsAndBrauerPicard §§1.7–1.10, which cites these sections; α-induction is owned by TensorMoritaAndCentres §1.3. Nothing else shared.

Source independence: changed passages only; 7 passages compared with 1 source (DN §§5.1–5.2), none shared; largest share DN, 2 of 2 source lines in the changed passages; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: 2.3–2.4 are the module classification and centre of a pointed braided fusion category from Davydov–Nikshych (2013), §§5.1–5.2, the input to their computation of the Picard crossed module, which FusionExtensionsAndBrauerPicard §§1.7–1.10 plans. Rests on the README and the text read.

Scope: mainstream mathematics — the added statements are Proposition 5.1, Corollary 5.2, Lemma 5.4 and Proposition 5.8 of Davydov–Nikshych, Algebra & Number Theory 7 (2013), no. 6, 1365–1403 (venue verified from its Crossref record; text read in arXiv v1); the author of the pull request is not an author of the source.

## Not verifiable

- The numbering of the published version of [DN] (Algebra & Number Theory): only arXiv v1 was read, which is the version the README cites.

## Source issues

- **Misprint** in DN at Remark 5.9, equation (71), p. 25 (arXiv v1): the source says the form σ(a,b) is defined for x, y in A; it should be for a, b in A; affects nothing.

## For the human reviewers

- **Licence.** [DN] is cited and was read in its arXiv v1 form only (`TauCetiRoadmap/ConcreteFusionCategories/README.md`, lines 465–467); whether the published version's numbering agrees was not checked.
