# Review of BraidedFusionAndModularData (pull request #4744 at 9cafc59)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: `Suggested.lean` now states the modular Verlinde formula with the dual output class and the Gauss-sum product, and the pre-modular character identity no longer carries a modularity hypothesis; all three were recomputed on examples and hold. The four small corrections and two format notes are repaired as well; one format note is new, none blocking. Three points remain for the human reviewers (the source base, the dependency on an open revision of PivotalSpherical, and the authorship statement).

## N01 — Section 2.2 states its matrix convention twice.

The new sentence on the array printed before [EGNO] Corollary 8.14.5 ends by repeating "row `Z`, column `W` equal to `N_YZ^W`", which already stands three lines above (lines 120 and 125–126). The second statement could be dropped; the remark about the source's fixed-output array is accurate and worth keeping.

## Previous findings

- R01 — repaired: `gaussPlus`, `gauss_mul` and `verlinde` are declared with `(sMatrix C).det ≠ 0`; `verlinde_diagonalization` has no hypothesis `h` and its docstring reads "EGNO (8.49) … holds … without modularity".
- C01 — repaired: the module docstring names the modular-centre theorem of 2.3 (needs finite semisimplicity and finite simple classes of `Center C`, PivotalSpherical 11.3) and the projective representation of 3.2 (needs the presentation built there).
- C02 — repaired: "For a fusion category over an algebraically closed field of characteristic zero, prove its Drinfeld centre is factorizable … For a spherical fusion category over `ℂ`, prove the Drinfeld centre … is modular".
- C03 — repaired: "### From FuchsianOrbifolds — Layer 2 supplies the presentation of `PSL₂(ℤ)` obtained from the modular triangle"; the description's supplier sentence names "main FuchsianOrbifolds Layer2".
- C04 — repaired: "The fourth-power relation for the unnormalized matrix."
- N01 — repaired: the sentence on elaboration evidence and the word "repairs" are gone; the contracts name five `TauCeti.*` declarations in place of the two files.
- N02 — repaired: "prove that reversing the braiding exchanges `τ+` and `τ-`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Lean `verlinde` (2.2, EGNO Cor. 8.14.4) | pointed `C₃`, `S_ab = ω^(2ab)`; semion; Fibonacci `S = [[1,φ],[φ,−1]]`, `dim = 2+φ` | `C₃`: `N_11^2`: `(1/3)Σω^(6x) = 1`; `N_11^1`: `(1/3)Σω^(8x) = 0`. Semion `N_σσ^σ`: `(1−1)/2 = 0`. Fibonacci `N_ττ^τ`: `(φ³ − 1/φ)/(2+φ) = 1` | true; `(S·E)_xw = S_x,w*` | none |
| Lean `gauss_mul` (3.1, EGNO Prop. 8.15.4) | `C₃`; semion; `Rep(C₂)` control | `(1+2ω)(1+2ω²) = 3`; `(1+i)(1−i) = 2`; `Rep(C₂)`: `2·2 = 4 ≠ 2`, excluded by `det S = 0` | true with hypothesis | none |
| Lean `verlinde_diagonalization` (1.1, EGNO (8.49)) without `h` | `Rep(C₂)`; Fibonacci `i=j=l=τ`; `C₃` | `1 = 1`; `φ − 1 = 1/φ`; `ω^(2(i+j)l) = ω^(2il)ω^(2jl)` | true pre-modular | none |
| 2.2, sentence on the array before EGNO Cor. 8.14.5 | printed page 228 rendered; `C₃`, `Z=0, X=W=1` | source prints `N^Z = (N^Z_XY)`; literal `(N^Z S)_XW = ω^(2(Z−X)W) = ω`, `(S D^Z)_XW = ω^(2(X+Z)W) = ω²`; README's `N_YZ^W` convention: `Σ_W N_YZ^W S_XW = S_XY S_XZ/d_X` | README sentence accurate | N01 |
| 2.3 factorizable centre (EGNO Prop. 8.6.3) | source statement; `Vec(C₂)` | source: no pivotal hypothesis; centre has 4 simples, `S² = 4I`, `det ≠ 0`, `dim 4 = 2²` | agrees with source | none |
| 3.1 braiding reversal exchanges `τ±` | `C₃`; semion; `Rep(C₂)` | `1+2ω ↔ 1+2ω²`; `1+i ↔ 1−i`; `2 ↔ 2` | true (`θ ↦ θ⁻¹`) | none |
| Contracts: five `TauCeti.*` names, FuchsianOrbifolds Layer 2 | opened at the pin and on main | all five exist (`Pivotal/FrobeniusPerron`, `Pivotal/Nondegenerate`); Layer 2 Examples give `⟨S, T | S², (ST)³⟩` for `PSL(2,ℤ)` | agrees | none |

The rows for untouched statements stand as in the previous review, of `52642cd`.

- Source locators checked against the text: 5 (EGNO Prop. 8.6.3, (8.49), Cor. 8.14.4, the definition before Cor. 8.14.5 on the rendered printed page 228, Prop. 8.15.4).
- Library declarations opened at the pin: `TauCeti.norm_leftDim_le_frobeniusPerronDim`, `TauCeti.norm_rightDim_le_frobeniusPerronDim`, `TauCeti.norm_globalDim_le_frobeniusPerronGlobalDim`, `TauCeti.exists_leftTrace_comp_ne_zero`, `TauCeti.forall_leftTrace_comp_eq_zero_iff`, `TauCeti.endAlgEquivOfSimple_globalDim`, `TauCeti.globalDim_ne_zero`, `TauCeti.balancedOfBraidedPivotal`.
- Cross-roadmap citations resolved: 2 touched by the change (FuchsianOrbifolds Layer 2 on main; PivotalSpherical 11.3 "Semisimplicity and finiteness" on main).
- Dependency check: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (seven declarations). Elaborated types of `gaussPlus`, `gauss_mul`, `verlinde`, `verlinde_diagonalization` compared with the README: the theorems keep the full spherical braided fusion context; `gaussPlus` keeps the binders its body uses.
- One-tactic probe (`rfl`, `simp` with the definitions unfolded, `exact?`) closes none of `gauss_mul`, `verlinde`, `verlinde_diagonalization`.
- Pull request text read against the head: title and description agree with it (three files, seven `sorry` statements, the suppliers named, the two absent headlines explained in the docstring).

Overlap check: as in the previous review, no layer or ownership changed: read TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical (main and its open revision), OcneanuRigidity, PresentationsOfMonoidalCategories; FPdim of the centre is owned by PivotalSpherical §11.6 and TensorMoritaAndCentres §3.1, the Deligne product by FiniteTensorAndExactModuleCategories §§0.4–0.5; centralizers, the transparent centre, `S`/`T` identities and Gauss sums are owned only here.

Source independence: changed passages only: 5 passages compared with 1 source (EGNO), none shared; largest share EGNO, 18 of 19 locators; contents not compared again (no layer added, removed or reordered; independent in the previous review).

Research link: The targets are the non-degeneracy criterion of Drinfeld–Gelaki–Nikshych–Ostrik 2010 (Proposition 3.7) and the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README places them beside Huang's Verlinde proof for vertex operator algebras. Rests on the README and on the two texts read.

## Not verifiable

- Open pull requests other than those named in the overlap line were not read again in this incremental re-review.

## Source issues

- **Misprint** in EGNO at the definition preceding Corollary 8.14.5, printed page 228: the source says the fusion matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X`; affects a stated result.

## For the human reviewers

- **Scope / sources.** 18 of the README's 19 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Merge order.** README 1.2 (line 96) consumes PivotalSpherical §11.6, which exists only in the same author's open revision of PivotalSpherical; FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres are also still open. The description lists all three as dependencies.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted; the sentence disclaiming independent expert review was removed at this head.
