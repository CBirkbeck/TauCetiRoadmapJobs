# Review of ShimuraVarietiesPartII (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `0bcebc6`. The earlier small correction is repaired: Scope and ownership now names ReductiveGroupsPartIII §3.9 beside §3.5, in agreement with §4.9's *Needs:* line, the Layer 4 dependencies and the supplier contracts. The other changed line comes with the newer Tau Ceti pin, and at that pin three sentences saying that the library does not register conjugation as a comodule algebra and lacks the conjugacy quotient are no longer true; no stated result depends on them. Accepted with one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The pinned Tau Ceti now registers conjugation as a comodule algebra and defines the conjugation quotient, so three sentences that say it does not are out of date

An implementer who reads the "From Tau Ceti" paragraph of the supplier contracts (line 1325) is told "The pin does not register conjugation as a comodule algebra structure on the coordinate ring, so it neither names the subalgebra of class functions nor states its finite generation", and would rebuild what the library has. The same claim stands in Scope and ownership (line 1315: "but not the conjugacy quotient itself (conjugation is not registered as a comodule algebra)") and in the module docstring of `Suggested.lean` (first headline: "it does not register conjugation as a comodule algebra, so it lacks the conjugacy quotient itself").

At the pin (`f98bd9c`), `TauCeti/Algebra/AlgebraicGroup/Hopf/Conjugation/Coaction.lean` declares `TauCeti.HopfAlgebra.conjugationComoduleAlgebra` (the right conjugation coaction as a `ComoduleAlgebra R H H`), `TauCeti.HopfAlgebra.conjugationInvariants` (its coinvariants, a `Subalgebra R H`) and `TauCeti.HopfAlgebra.conjugationInvariants_eq_classFunctions`; `TauCeti/AlgebraicGeometry/Quotient/Conjugation.lean` declares `TauCeti.HopfAlgebra.conjugationQuotient` (`Spec` of the invariants), `conjugationQuotientMap` and its universal property for affine targets. What is still absent, as far as I could find: finite generation of the invariants stated for a reductive group in characteristic zero (the two pinned theorems the paragraph names are still the route; finiteness results exist only for maps to `GLₙ`), and the classification of the geometric points by semisimple classes, which the header of `Quotient/Conjugation.lean` says is not proved there.

No headline becomes statable: each still lacks integral models and the tower local systems, and ArithmeticGaloisRepresentations §1.11 remains the supplier. Suggested wording for line 1325: "The pin registers conjugation as a comodule algebra (`TauCeti.HopfAlgebra.conjugationComoduleAlgebra`), names its invariants, which are the class functions (`TauCeti.HopfAlgebra.conjugationInvariants`), and defines the affine conjugation quotient (`TauCeti.HopfAlgebra.conjugationQuotient`); it does not state finite generation of the invariants for a reductive group, and it does not classify the geometric points of the quotient by semisimple conjugacy classes", with the matching clause in line 1315 and in the docstring ("it has the conjugation comodule algebra and the affine conjugation quotient, but lacks the classification of the quotient's geometric points by semisimple classes").

## N01 — The supplier contracts give line numbers of library files at a revision that is no longer the pin

The "From Tau Ceti" paragraph now says its line numbers refer to the earlier revision `2fd255d` while its file paths are those of the pin, and "From Mathlib" is dated "At 1b1ccf4b…", which is not the pinned Mathlib either. At the pin several numbers differ (`AbelianVariety` is at line 78, not 95; `Matrix.transpose_mul_J_mul_eq_det_smul` at 201, not 63; `ComoduleAlgebra.coinvariants` at 178, not 136; `WittVector.Isocrystal` at 111, not 112). The declaration name and file alone would not drift.

## Previous findings

- The previous review had no finding.
- C01 of the previous review — repaired: line 1309 now ends "and cyclic torus closures (§3.5) and the centralizers of powers of a semisimple element (§3.9)."

## Verified sound

| Statement | Instances tried | Roadmap side | Source / computed side | Result |
|---|---|---|---|---|
| Scope and ownership, sentence on ReductiveGroupsPartIII (changed, line 1309) | GL₂, γ=diag(2,−2); n=1,2 | §3.9: for e∣n>0, Z_G(γⁿ)=Z_G(S°), connected reductive | eigenvalue group ⟨2,−2⟩≅ℤ×ℤ/2, e=2; Z(γ) torus, dim 2; γ²=4·1, Z(γ²)=GL₂=Z(scalars), dim 4 | agrees with ReductiveGroupsPartIII §3.9 at this head |
| Same, title of §3.9 | heading at this head | "centralizers of powers of a semisimple element" | `### 3.9 Centralizers of powers of a semisimple element` | agrees |
| "From Tau Ceti", orientation Check (changed paragraph, line 1325) | g=diag(2,1), x=[[1,1],[0,1]] | g x g⁻¹=[[1,2],[0,1]]; g⁻¹xg=[[1,1/2],[0,1]] | gx=[[2,2],[0,1]], ·g⁻¹=[[1,2],[0,1]]; g⁻¹x=[[1/2,1/2],[0,1]], ·g=[[1,1/2],[0,1]] | agrees |
| Same, rank-two multiplier identity | A=diag(2,3), J=[[0,−1],[1,0]] | AᵀJA=det(A)·J | AᵀJA=[[0,−6],[6,0]]=6J; det A=6 | agrees |
| Same, file paths changed by the diff | pin `f98bd9c` | `Hopf/Conjugation/Basic.lean`, `ComoduleAlgebra/Basic.lean` | `conjugationAlgHom` at Conjugation/Basic.lean (66, with 107, 176, 196, 248); `coinvariants` at ComoduleAlgebra/Basic.lean (178) | paths agree; N01 on numbers |
| Same, "pin does not register conjugation as a comodule algebra" | pin `f98bd9c` | not registered; class functions unnamed; no quotient | `conjugationComoduleAlgebra`, `conjugationInvariants`, `conjugationQuotient` declared | C01 |

The rows for statements the change does not touch stand as in the previous review, of `0bcebc6`.

- Source locators checked against the text: none new; the diff adds no locator, and the seeded sample falls in untouched text (its Layer 4 targets were read in the previous review).
- Library declarations opened at the pin: 12 named in "From Tau Ceti" (all present in the files named), plus `conjugationComoduleAlgebra`, `conjugationInvariants`, `conjugationInvariants_eq_classFunctions`, `conjugationQuotient`, `conjugationQuotientMap`; Mathlib `WittVector.Isocrystal`.
- Cross-roadmap citations resolved: ReductiveGroupsPartIII §§3.5 and 3.9 at this head.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: exit 0, no output (the file declares nothing, so there is no `#check` or one-tactic probe to run).
- Dependency check: `depcheck: 34 roadmaps, 181 edges, 0 problem(s)`.
- Change against `main`: 8 lines of this README (the §3.9 citations and the ownership sentence); no heading, layer or Lean declaration removed. The pull request changes 37 README files at this head, all in its own folders.
- Description against the head: gap closed here among the 53, ReductiveGroupsPartIII §3.9 in the new-units table: agrees. Its "one Lean file" is the HodgeClassesForJacquetLanglands change, which is at the pull request's later head and not at `1d53fcf`; this folder is identical at both.
- Declared gaps: the README carries 21 slugs, unchanged since the previous review.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; the only object the change touches, centralizers of powers of a semisimple element, is owned by ReductiveGroupsPartIII §3.9 and cited here. No other open pull request changes this roadmap.

Source independence: changed passages only; 2 passages (the ownership clause on §3.9 and the opening of the "From Tau Ceti" paragraph) compared with 1 source (HT §§2.1.5–2.1.7), none shared; largest share KZ, 69 of 224 locators; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers §3.9 now supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- none: every changed or affected passage was read against the library at the pin and the supplier at this head.

## Source issues

- none

## For the human reviewers

- none
