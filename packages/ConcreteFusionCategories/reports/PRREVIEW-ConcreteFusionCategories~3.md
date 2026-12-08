# Review of ConcreteFusionCategories (pull request #4752 at c6e91e2)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 117 lines changed since a8f4ac8, and the three findings of the previous review are repaired. The braided quotient of 2.2 now assumes `q|_B = 1`, the mutual supply with FusionExtensionsAndBrauerPicard is gone (3.2 proves the classification directly and the dependency check reports no problem), and the folder has a `Suggested.lean` that elaborates and names the three headline theorems as not statable with the carrier each lacks. There are four small corrections and two format notes, none blocking; the two points for a human are unchanged (the Tambara–Yamagami paper could not be read; the scope is standard).

## C01 — Four of the new supplier pointers do not land on the thing consumed

A reader who follows them finds another subject or nothing. In 0.1 (line 64) the *Needs:* gives PivotalSpherical §6.1 for "its FP character", but §6.1 is the squared norm `doubleDualTrace`/`squaredNorm`; the Frobenius–Perron dimension is the pinned `TauCeti.frobeniusPerronDim`, which that roadmap lists in its contract "From Tau Ceti" under Layer 6 and uses in its §6.3. In 2.2 (lines 165–166) BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.1–2.2 are cited "for centralizer, ribbon and modular matrix APIs": the S-matrix is constructed in its §1.1, which is not in the list, and none of the listed sections states a ribbon twist (PivotalSpherical Layer 10 has the ribbon structure). CohomologyOfGroups is still cited without a section in 0.2 and 1.2 (lines 76, 124); its normalized cochains are §6.1. TensorFibreFunctorsAndReconstruction appears only in a contract heading (line 336): no layer cites it and no section is given.

The smallest change: cite `TauCeti.frobeniusPerronDim` (or PivotalSpherical §6.3) in 0.1; add BraidedFusionAndModularData §1.1 and PivotalSpherical Layer 10 in 2.2; write "CohomologyOfGroups §6.1"; give the section of TensorFibreFunctorsAndReconstruction consumed by the weak-reconstruction example, or drop it from the heading.

## C02 — In 1.2, "cyclic subgroups are a check" is attached to the wrong condition

Lines 121–122 say bare conjugation suffices "when the restricted correction Ω_g is a coboundary; cyclic subgroups are a check". For cyclic `L` the restriction `Ω_g|_L` need not even be a cocycle: `dΩ_g = ω/ω^g`, and for `ω = dη` on `S₃` with generic `η`, `L = C₃` and `g` a transposition, `ω|_L ≠ ω^g|_L`. What holds for cyclic `L` is different and simpler: `H²(L,k×) = 0`, so the cocycle `ξ⁻¹ψ^gΩ_g⁻¹` is always trivial and the criterion reduces to conjugacy of the subgroups (Natale, the paragraph after Theorem 1.1). Would read correctly as: "For cyclic subgroups `H²(L,k×)=0`, so the criterion reduces to conjugacy of subgroups."

## C03 — 1.1 cites a supplier section with the opposite handedness and does not say how it is transported

1.1 builds left `A(H,ψ)`-modules as a right module category and now gives "*Needs:* … FiniteTensorAndExactModuleCategories §1.2" (line 95). That section constructs right `A`-modules with the induced left action, and its conventions obtain the other side through the algebra in the monoidal opposite. An implementer has to guess which comparison is meant. One clause suffices, for instance "through the monoidal-opposite comparison of that roadmap's conventions"; the same clause serves 4.2, where TensorMoritaAndCentres §2.2 states the 2-equivalence for left modules.

## C04 — The description says the Lean file has admitted targets; it declares nothing

"Suggested.lean contains specifications or documents missing carriers; admitted targets are not proven results." At this head the file is a module docstring and an empty namespace: no declaration and no `sorry`. The text that would be right: "Suggested.lean declares nothing: its docstring names the three headline theorems as not statable at the pins and the carrier each lacks."

## N01 — Process text in the README and in the Lean docstring

The paragraph "**Authorship and sources.**" (lines 24–28) narrates the drafting and "the author-side source/interface repairs", and the docstring of `Suggested.lean` ends "OD elaboration status is recorded separately in the submission ledger". The credit can stay; the narration of repairs and the ledger sentence would be better in the pull request's description.

## N02 — TeX-style subscripts outside code spans

Nine places write `_{…}` in running text (for example `δ_{gh}` and `e_{gh}` in the conventions, `⊕_{h∈H}` in 1.1, `⊗_{A(H,ψ)}` in 1.3, `⊕_{a∈A}` and `(τ χ(x,y)⁻¹)_{x,y∈A}` in 3.1, `⊗_{A₀}` in 3.3). Put each formula in a code span.

## Previous findings

- R01 — repaired: "If B is isotropic and B⊂rad(b_q), construct the braided quotient with group A/B and descended q" (2.2, line 158).
- R02 — repaired: 3.2 proves the classification "directly … not an O₃/O₄ obstruction theorem"; the contract from FusionExtensionsAndBrauerPicard is gone; that roadmap's head cites this one only (1.2, 4.2); dependency check: 0 problems.
- R03 — repaired: `Suggested.lean` exists, elaborates with no message, and its docstring names the classifications of 1.2, 3.2 and 4.1 as not statable with the missing carrier of each.
- C01 — repaired: "[TY] … J. Algebra 209 (1998), 692–707".
- C02 — repaired: "[ENO] Example 9.4 states the extension interpretation" (3.2).
- C03 — repaired: "indexed by right cosets H\G … left cosets G/H" (conventions and 1.1).
- C04 — repaired: 0.1, 0.2, 1.1, 1.2, 1.3, 2.2, 3.2, 4.1 and 4.2 each carry a "Source:" line; the reference list names the statements and drops §8.9.
- C05 — partly repaired: sections are given for PivotalSpherical, FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, BraidedFusionAndModularData and NonsymmetricTannakaReconstruction; four pointers are off or missing (C01 above).
- C06 — repaired: "Consume inverse-degree duals … from PivotalSpherical §8.1 … The identity-f case is already PivotalSpherical §8.1."
- C07 — repaired: "Bare conjugation of ψ is correct for ω=1 and fails in general ([Natale] Example 3.6)"; the sentence added after it is C02 above.
- C08 — repaired: the description lists the suppliers and the files added; one sentence about the Lean file is off (C04 above).
- N01 — repaired: "arXiv:1010.4333v2, using the second text (journal numbering)".
- N02 — repaired: 0.1, 1.1 and 3.2 have *Needs:* lines.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.2 quotient by isotropic `B ⊂ rad(b_q)` | `A=C₄`, `q(a)=i^(a²)`, `B={0,2}`; `A=B=C₂`, `q(1)=−1` | `C₄`: `b_q(1,1)=−1`, `b_q(1,2)=1`, rad `={0,2}`, `q(2)=1`; `q(1)=q(3)=i` descends, quotient radical trivial. `C₂`: `q(1)=−1≠q(0)`, excluded | holds; EGNO Example 8.23.7 has both hypotheses | none |
| Conventions and 1.1: simples indexed by right cosets `H\G` | `G=S₃`, `H=⟨(12)⟩`; `H=1`; `H=G` | left `A(H,ψ)`-module generated in degree `g` is supported on `Hg`; 3 `=[G:H]` supports; `H=1`: 6; `H=G`: 1 | holds; agrees with the authors' corrections to EGNO p. 287 (`L\G`, `dψ=ω⁻¹`) | none |
| 0.1 `FPdim(Vec_G^ω)=\|G\|` and the split of ownership | `G=1`, `G=C₂` | `1`; `1+1=2`; duals and identity-`f` case found in PivotalSpherical conventions and §8.1, `U=G` in §9.1; FP dimension not in §6.1 | holds; pointer off | C01 |
| 1.2 added sentence on bare conjugation | `ω=1`; `L` cyclic; `S₃`, `ω=dη`, `L=C₃`, `g` a transposition | `ω=1`: `Ω_g=1`; cyclic: `H²(L,k×)=0`, product cocycle trivial; `dΩ_g\|_L = d(η/η^g)\|_L ≠ 1` for generic `η` | coboundary case true; cyclic clause misplaced | C02 |
| 3.2 direct classification | `A=1`; `A=C₂` | `A=1`: `TY(1,1,±1)=Vec_{C₂}` with the two classes of `H³(C₂,k×)={±1}`; `C₂`: one nondegenerate `χ`, two `τ=±1/√2`, two classes | holds; no input from the extension roadmap | none |
| 4.2 source, EGNO Theorem 7.12.16 | `C=Vec_G`, `M=Vec`, dual `Rep(G)` | theorem: `N ↦ Fun_C(M,N)` is a 2-equivalence for faithful exact `M`; module classes of `Rep(G)` ↔ pairs `(H,ψ)` | supports the transport | C03 (handedness clause) |

The rows for the untouched statements stand as in the previous review, of `a8f4ac8`.

- Source locators checked against the text: 12 (EGNO Proposition 2.6.1, Theorem 7.12.16, Examples 8.13.5, 8.23.7, 9.7.2, 9.7.4, Proposition 8.23.8, Definition 9.7.1; Natale §2.1, Theorem 1.1 with its following paragraph, Theorem 1.2, Example 3.6), and the two p. 287 entries of the authors' corrections to EGNO, read on the first author's page.
- Library searches at the pin: `VecTwisted`, `TambaraYamagami` and a fusion-category class in the pinned Tau Ceti and Mathlib: none found, as the docstring of `Suggested.lean` says.
- Cross-roadmap citations resolved: PivotalSpherical conventions, §§6.1, 8.1, 9.1 (main); CohomologyOfGroups §6.1 (main); FiniteTensorAndExactModuleCategories §§1.2, 3.1–3.3; TensorMoritaAndCentres §§0.1, 0.2, 2.2, 3.2; BraidedFusionAndModularData §§0.1–2.2; NonsymmetricTannakaReconstruction §§2.1–2.4; FusionExtensionsAndBrauerPicard 1.2, 4.2 and its contract (open heads).
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error and no warning (the file has no declaration, so there is no `sorry`, no one-tactic probe and no signature to compare).
- Headlines: the three of the summary (1.2, 3.2, 4.1) are named as not statable with their carriers; the abelian-cocycle statement of 2.1, which the docstring says could be stated, is not among the summary's headlines and is left to the author as before.
- Automatic checks: one failure, the TeX-style subscripts (N02), real and of form; the bare `import Mathlib` is noted and not raised.
- Files changed outside the folder: none.

Overlap check: read this round FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, FiniteTensorAndExactModuleCategories, PivotalSpherical, NonsymmetricTannakaReconstruction; TensorGroupActionsAndEquivariantization and TensorFibreFunctorsAndReconstruction as in the previous review. Shared objects: the extension-theoretic derivation of the Tambara–Yamagami classification (owner FusionExtensionsAndBrauerPicard 4.2, no longer stated here); cohomologous cocycles and duals of `Vec^ω_G` (owner PivotalSpherical 8.1, now cited). Nothing else shared.

Source independence: changed passages only; 9 passages compared with 3 sources (EGNO, its authors' corrections, Natale), none shared; largest share EGNO; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 1 is the module-category classification over pointed categories completed by Natale (2017); Layer 3 the classification of Tambara–Yamagami (1998) and the module categories of Meir–Musicantov (2012); Layer 4 the group-theoretical categories of Etingof–Nikshych–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- [TY] Tambara–Yamagami, J. Algebra 209 (1998): paywalled; the classification now cited to it in 3.2 was checked only through Siehler and ENO Example 9.4, as before.
- InductionRestriction Layer 7: not opened again this round (untouched citation, resolved in the previous review).

## Source issues

- **Error** in EGNO at Remark 9.7.3, p. 287: the source says two module categories over a twisted pointed category are equivalent exactly when the subgroups are conjugate and the conjugated cochain is cohomologous; it should be that the conjugated cochain is also multiplied by the restriction of the cochain Ω_g built from ω; affects a stated result; corrected in print at Natale, SIGMA 13 (2017) 042, Theorem 1.1, and in the authors' corrections, entry for p. 287.
- **Misprint** in EGNO at Example 9.7.2, equation (9.13), p. 287: the source says the coboundary of ψ equals the restriction of ω and indexes simples by G/L; it should be the inverse of the restriction, and L\G; affects a stated result; corrected in print at the authors' corrections, entry for p. 287.

## For the human reviewers

- **Not tested.** The Tambara–Yamagami paper (source of 3.1–3.2) is paywalled; its associator and classification were checked only through Siehler §2.2 and ENO Example 9.4.
- **Scope.** The sources are refereed (SIGMA, J. Algebra, JPAA, Quantum Topology, an AMS monograph) and the subject is standard fusion-category theory; the README (lines 24–28) and the description state that drafting and the repairs were machine-assisted.
