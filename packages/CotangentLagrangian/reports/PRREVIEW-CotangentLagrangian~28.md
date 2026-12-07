# Review of CotangentLagrangian (pull request #4172 at 5efe96e)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 66 changed lines since `f141f54`. I checked the move of §2.1 items 5–6 (the adjoint model of Sp_R and the matrix models of Sp_R and C_R) into the new §2.4. The statements moved over whole and are true. Their citations of LieGroups §§9.1–9.2 resolve, the order of stated needs between the two roadmaps no longer has a cycle, and every layer and item on `main` keeps its id and its statement. Accepted, with two small corrections and three format notes, none blocking. The family index still sends readers to C2.1 for the material that moved. Item 2 of §2.4, moved unchanged, states the same C_R and Sp_R specialisations that LieGroups §9.2 states, as `main` already did. Nothing is left for a human to decide.

## C01 — The family index still puts the adjoint-model comparison and the matrix-model instantiation in C2.1, which this change moves to §2.4

A reader who follows the family index to §2.1 for the adjoint model or the matrix models will not find them there. `TauCetiRoadmap/SymplecticGeometry/README.md`, line 35, says of C2.1 that "its required semisimple/finite-center/Killing and adjoint-model comparison is separate from those primary direct proofs. Finally instantiate LieGroups Layer9's matrix-model theorem with H=C_R or Sp_R and π=id". At this head §2.1 ends with item 4, and those two comparisons are items 1 and 2 of §2.4 (README lines 655–675). The semisimplicity, centre and Killing-form facts do stay in §2.1 ("Structure of Sp_R").

Suggested wording: "…; its adjoint-model comparison, §2.4, is separate from those primary direct proofs. Finally §2.4 instantiates LieGroups Layer 9's matrix-model theorem with H=C_R or Sp_R and π=id." The closing clause, "not premises of C2.1's direct maximality proofs", stays true as written.

## C02 — Untouched text: §2.4 item 2 and LieGroups §9.2 state the same matrix-model specialisations of C_R and Sp_R, and both roadmaps claim them

As things stand, an implementer would prove closedness, transpose stability and the identification of K_H twice, once for each roadmap. §2.4 item 2 (lines 666–670) asks to "prove closedness and transpose stability of H in GL_(2n)(ℝ), use the connectedness of §2.1, and identify K_H = H ∩ O(2n) with the realified U(n)", for H = C_R and H = Sp_R with π = id. LieGroups §9.2 (its README lines 2004–2007 at this head) asks for the same three facts for the same two groups with π = id. The scope paragraphs of both roadmaps claim it: here line 1222 ("the matrix-model specializations (§2.4)") and line 1273, and LieGroups line 2225 ("all of Layers 7, 8 and 9"). This double statement is also what made each section cite the other, which is the cycle this change breaks. `main` has the same pair (§2.1 item 6 here, §9.2 there), and the move copies item 6 word for word except for the section ids. The change therefore neither creates nor alters the double ownership, and this is not a finding of this review.

In a separate pull request, either repair below would give the object one owner and keep the order acyclic:
- LieGroups §9.2 keeps the specialisations, and §2.4 item 2 cites them, keeping only its comparison with the direct proofs of §2.1.
- LieGroups §9.2 keeps GL_n(ℝ) as its example and leaves C_R and Sp_R to §2.4, dropping its citation of §§2.0–2.1.

## N01 — Untouched text: several targets still carry no locator

These are the Kodaira–Thurston target of §2.2 (Cannas da Silva has the example with b₁ = 3 on p. 102), the symplectic neighbourhood theorem of §4.6, the transverse composition of §3.0 and the polar diffeomorphisms of §2.0. The two items of §2.4 also have none, as they had none in §2.1 on `main`. For §2.4, LieGroups §§9.1–9.2 cite Knapp, Chs. I, IV–VII and Ch. VI §3 for the generic theorems.

## N02 — Untouched text: §4.1 writes r*η in one sentence where the paragraph means r*(i*η)

The target reads dβ = η − r*(i*η) (line 976), but the sentence on the Tau Ceti operator says its differential "is η − r*η" (line 983). Writing η − r*(i*η) there too would give r one meaning throughout the paragraph.

## N03 — Untouched text: the anchor line before the Layer 4 heading (line 955) is linked from nowhere

The old-id anchor `c4-relative-symplectic-germs` is linked from no roadmap on `main` and no open head. The anchors of §§2.0–2.2 are different: the family index links to them, so they are needed. The Former numbering paragraph already maps C4 to Layer 4, so this line could go.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.4 item 1: Ad⁻¹(Ad(U(n))) = U(n), central kernel {±I} ⊂ U(n), n ≥ 1 | n = 1, G = SL₂(ℝ); wrong variant K = realified SU(1) | ker Ad = {±I}; realify(−1) = −I₂ = rotation by π ∈ SO(2), so SO(2)·{±I} = SO(2). With K = {I}: Ad⁻¹(Ad K) = {±I} ≠ K | true; the kernel clause is needed | none |
| §2.4 item 1: Cartan metric −B(X, dθY) is positive | n = 1, X = E = [[0,1],[0,0]] | dθE = −Eᵀ = −F; −B(E, −F) = 4 tr(EF) = 4; (2n+2) tr(EEᵀ) = 4 | agree, > 0; Tau Ceti `killingForm_cartanInvolution_self_neg` gives κ(X, θX) < 0 | none |
| §2.4 item 1: A = PU with Ad(A) orthogonal forces P = 1 | P = diag(2, 1/2) in SL₂(ℝ) | Ad(P) has eigenvalues 4, 1/4, 1 on E, F, H, which are orthogonal for 4 tr(XYᵀ) (⟨E,F⟩ = 0): positive self-adjoint, not orthogonal. P = −I is not positive | true | none |
| §2.4 item 2: H = C_R, Sp_R closed and transpose-stable, K_H = realified U(n) | n = 1 | realify(x+iy)ᵀ = realify(x−iy) (Tau Ceti `realify_conjTranspose`); [[1,1],[0,1]]ᵀ = [[1,0],[1,1]] ∈ SL₂ (Mathlib `transpose_mem_iff`); C_R ∩ O(2) = Sp(2) ∩ O(2) = SO(2) | true; GL(n, ℂ) has an infinite centre, so "no finite-centre hypothesis" is right | none |
| §2.4 Check: −I = realify(−1) lies in U(1) | n = 1 | fromBlocks(−1, 0, 0, −1) = −I₂ = rotation by π ∈ SO(2) = realified U(1); fails for realified SU(1) = {I} | true and separating | none |
| §2.1, line 393: none of its results depends on LieGroups Layer 9 | §2.1 *Needs:* line, items 1–4 | only §2.0, Tau Ceti and Mathlib declarations; item 4 uses LieGroups Layer 2 through `TauCeti.Lie.isEmbeddedLieSubgroup_of_isClosed` | true | none |
| Order: §2.4 → §2.1, LieGroups §§9.1–9.2; LieGroups §9.2 → §§2.0–2.1 | the paths back from LieGroups | §9.1 → LieGroups §§2.2–2.3, 5.1–5.2, 7.1; LieGroups §7.5 → C2.0 only; §2.0 → Tau Ceti only; §2.1 → §2.0 | acyclic; dependency check reports no problem | none |
| Record: §2.1 items 5–6 against §2.4 items 1–2 | the merge-base text against the head, word by word | identical, except "Layer 9" → "§9.1"/"§9.2", "above" → "of §2.1", "{±I}" → "{±I} of §2.1"; the C_R Check's clause moved to §2.4 | nothing dropped; 4 layers, ids and titles kept | none |
| Citations of the moved items elsewhere | `main` and the open heads | LieGroups, DGFloer and ArithmeticKTheoryPartII cite C2.0–C2.1 for polar and maximal-compact material, which stays in §2.1 | no citation breaks | none |
| C01: family index line 35 against the head | the README at the head | index: adjoint-model comparison and Layer 9 instantiation in C2.1; head: §2.1 ends at item 4, both in §2.4 | out of date | C01 |
| C02: one owner for the C_R and Sp_R matrix models | LieGroups §9.2 against §2.4 item 2, at the head and at the merge base | both ask for closedness, transpose stability and K_H = realified U(n) with π = id; both scope paragraphs claim it; identical on `main` | double ownership predates the change | C02 |
| Description: "§2.4 … (stood on LieGroups §§9.1–9.2, while §9.2 uses §2.1)" | `main` | `main` CL §2.1 *Needs:* "for items 5 and 6, LieGroups Layer 9"; `main` LieGroups §9.2 *Needs:* "CotangentLagrangian C2.0–C2.1" | true | none |

- Source locators checked against the text: 1, the locator N01 offers. CannasDaSilvaLSG lines 4150–4167 put the Kodaira–Thurston example on printed p. 102 with b₁ = 3. The changed passages (§§2.1 and 2.4, the Layer 2 Dependencies, the scope sentences, Former numbering, the LieGroups contract) cite no source. The other sampled targets lie in untouched text the change does not affect.
- Library declarations opened at the pins: 11. Tau Ceti: `GLSymplecticFin.mem_center_iff` (`LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Center.lean`); `realify_conjTranspose` (`LinearAlgebra/Matrix/Realify.lean`); `unitarySubgroup_inf_range_realify` and `GLSymplectic.inf_unitarySubgroup` (`…/Symplectic/Unitary.lean`); `killingForm_cartanInvolution_self_neg` and `hasTrivialRadical_sp` (`Algebra/Lie/Symplectic/Killing.lean`); `mfderiv_conj_symJ_one_apply` (`Geometry/Lie/Symplectic/Cartan.lean`); `cartanHomeomorph` (`Analysis/Matrix/Cartan.lean`); `isPathConnected_symplecticGroup`; `instPathConnectedSpaceMatrixGeneralLinearGroup`. Mathlib: `SymplecticGroup.transpose_mem_iff`.
- Cross-roadmap citations resolved: LieGroups §9.1 (global matrix-cover model with the adjoint-model construction) and §9.2 (matrix polar and maximality theorem, with its C_R and Sp_R applications), at this head; LieGroups Layer 2. All are on `main`.
- Automatic checks: run on this head. The targeted build passes; one form scanner hit is the anchor of N03. Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Outside the folder, this pull request changes only the folders it names as its own; it leaves the family index of SymplecticGeometry untouched.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `declaration uses sorry` warnings (lines 103, 135, 164, 181, 199, 221, 258, 278) and nothing else. The Lean file is unchanged, so the binder comparison and the one-tactic probe of the earlier reviews stand.
- Headlines: unchanged. The change touches no headline theorem, no `Suggested.lean` declaration and no supplier; LieGroups stays a supplier, for §2.1 item 4 and §2.4.
- Previous review: it had no findings. Its two format notes are in untouched text and not repaired; they are carried over as N01 and N02.

Overlap check: read ContactGeometry, IntegrableSystems and HamiltonianReduction on `main`, the open HamiltonianSystems, and the family index SymplecticGeometry. None of them states the adjoint or matrix models of Sp_R and C_R. A search of `main` and all open heads for those objects finds only this roadmap and LieGroups §9.2 (C02, owned by both since before this change). The overlap facts list no dropped id, no second copy and no id only an open revision defines. The other pull requests that change this README merge cleanly with this one.

Source independence: changed passages only: 0 passages compared with 0 sources, since the changed passages cite no source and paraphrase none. The largest share is CannasDaSilvaLSG, 15 of 16 locator sites. Contents were not compared again: the change adds a section, not a layer (previous result: independent).

Research link: Layer 4 is Weinstein's Lagrangian neighbourhood theorem (Weinstein, 1971) and Gotay's coisotropic embedding theorem (Gotay, 1982), as CannasDaSilvaLSG pp. 48–49 cites them and Gotay1982 proves. §2.2's example is Thurston's (1976). FukayaTheory, HeegaardFloer and TaubesGromov consume Layer 4. This rests on CannasDaSilvaLSG, Gotay1982 and the README's Downstream consumers.

Downstream use: not run again; this is a review of the change, and the change touches no headline statement.

## Not verifiable

- §2.4 has no source locator, so its items could not be set against a text. Knapp, which LieGroups cites for the generic theorems, is not in this roadmap's sources.

## Source issues

- none

## For the human reviewers

- none
