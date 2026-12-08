# Review of ConcreteFusionCategories (pull request #4752 at e60b5bc)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 58 lines changed since c6e91e2. The previous review had no finding; its four small corrections and two format notes are all repaired at this head, and the repairs introduce no new problem: each new supplier pointer lands on the section that states what is consumed, the sentence on cyclic subgroups in 1.2 is now correct, and the description matches the head. There is no small correction and no format note. The two points for a human are unchanged (the Tambara–Yamagami paper could not be read; the scope is standard).

## Previous findings

The previous report, of `c6e91e2`, had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "Use `TauCeti.frobeniusPerronDim`, as consumed in PivotalSpherical §6.3"; "BraidedFusionAndModularData §§0.1–0.2, 1.1–1.2, 2.1–2.2 … and PivotalSpherical Layer 10 for the ribbon structure"; "CohomologyOfGroups §6.1"; "TensorFibreFunctorsAndReconstruction §§4.1–4.2".
- C02 — repaired: "For cyclic subgroups `H²(L,k×)=0`, so the full cocycle criterion reduces to conjugacy of subgroups; this does not assert that the restricted Ω_g is a cocycle" (1.2).
- C03 — repaired: "transported from its right-algebra-module/left-category-action convention through the monoidal-opposite comparison in its Conventions" (1.1); "transported to the right-module convention by the monoidal opposite" (4.2).
- C04 — repaired: the description now reads "Suggested.lean declares no mathematical target: its docstring identifies the missing carrier for each headline."
- N01 — repaired: the authorship paragraph keeps the credit and drops the narration of repairs; the docstring of `Suggested.lean` ends "it contains no admitted mathematical proof."
- N02 — repaired: the eight formulas with braced subscripts (conventions, 1.1, 1.3, 3.1, 3.3) are in code spans; none remains in running text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2, the new sentence on cyclic subgroups | `L=C_n`, `k` algebraically closed; `G=S₃`, `L=H=C₃`, `g` a transposition | `H²(C_n,k×)=k×/(k×)ⁿ=1`, so the cocycle `ξ⁻¹ψ^gΩ_g⁻¹` is trivial whatever `Ω_g` is; criterion = conjugacy of subgroups. Natale says the same after Theorem 1.1 | holds | none |
| Conventions: left modules give the right action `V⋅X=V⊗X` | `G=S₃`, `H=⟨(12)⟩`; `H=1`, `G=C₂` | the algebra acts on the left of `V⊗X`, so `X` acts on the right; support `Hg` goes to `Hgx`; 3 right cosets permuted transitively; `H=1`: `δ_g⋅δ_x=δ_{gx}` | holds; agrees with "indexed by right cosets H\G" | none |
| 0.1 `FPdim(Vec_G^ω)=\|G\|` through the pinned `TauCeti.frobeniusPerronDim` | `G=1`, `G=C₂` | `1`; `1+1=2`; the declaration is real-valued, on a fusion category over an algebraically closed field; PivotalSpherical §6.3 uses `FPdim` of objects and of `C` | holds; pointer lands | none |
| 2.2 *Needs:* (S-matrix from BraidedFusionAndModularData §1.1, ribbon from PivotalSpherical Layer 10) | `A=C₂`, `q(1)=−1`; `A=C₂`, `q(1)=i` | `b_q(1,1)=q(0)/q(1)²`: `1` and `−1`; `S=[[1,1],[1,1]]` degenerate, radical `C₂`; `S=[[1,1],[1,−1]]` nondegenerate; supplier's `S_0i=d_i=1` on both | holds; consistent with the worked example on `C₂` | none |
| Worked example: weak reconstruction of TY via TensorFibreFunctorsAndReconstruction §§4.1–4.2 | `A=C₂` | `FPdim(m)=√2∉ℤ`, so no fibre functor; regular module has 3 simples, base `k³` commutative; §4.2 states the regular weak Hopf model for every fusion category | holds; pointer lands | none |
| 4.2 *Needs:* with the handedness clause | `C=Vec_G`, `M=Vec` | TensorMoritaAndCentres §2.2 states `N ↦ Fun_C(M,N)` for left modules; right `C`-modules are left modules over the monoidal opposite, the comparison its supplier's conventions give | holds | none |

The rows for the untouched statements stand as in the previous review, of `c6e91e2`.

- Source locators checked against the text: 1 in the changed passages (Natale, the paragraph after Theorem 1.1, Natale lines 73–75, for the cyclic case); the diff changes no other sourced statement.
- Library declarations opened at the pin: `TauCeti.frobeniusPerronDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`).
- Cross-roadmap citations resolved: PivotalSpherical §6.3 and Layer 10 (§10.1), CohomologyOfGroups §6.1 (main); FiniteTensorAndExactModuleCategories Conventions and §1.2, TensorMoritaAndCentres Conventions and §2.2, BraidedFusionAndModularData Conventions and §1.1, TensorFibreFunctorsAndReconstruction §§4.1–4.2 (open heads). None of these four open roadmaps cites this one.
- Dependency check: `depcheck: 50 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error and no warning (the file declares nothing, so there is no `sorry`, no one-tactic probe and no signature to compare). The three headlines (1.2, 3.2, 4.1) are named in the docstring as not statable, each with its missing carrier, as before.
- Automatic checks: all passed; the bare `import Mathlib` is noted and not raised.
- The pull request's text against this head: the supplier list (including TensorFibreFunctorsAndReconstruction §§4.1–4.2 for the worked example), the sentence on `Suggested.lean` and the head hash agree with the folder; nothing to correct.
- Files changed outside the folder: none.

Overlap check: read this round FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction, PivotalSpherical; FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization, PresentationsOfMonoidalCategories and OcneanuRigidity stand as in the previous reviews (the diff changes no ownership statement). Shared objects, unchanged: the extension-theoretic derivation of the Tambara–Yamagami classification (owner FusionExtensionsAndBrauerPicard 4.2, not stated here); cohomologous cocycles and duals of `Vec^ω_G` (owner PivotalSpherical 8.1, cited). Nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (Natale), none shared; largest share EGNO, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 1 is the module-category classification over pointed categories completed by Natale (2017); Layer 3 the classification of Tambara–Yamagami (1998) and the module categories of Meir–Musicantov (2012); Layer 4 the group-theoretical categories of Etingof–Nikshych–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- [TY] Tambara–Yamagami, J. Algebra 209 (1998): paywalled; the classification cited to it in 3.2 was checked only through Siehler and ENO Example 9.4, as before (untouched by this change).
- InductionRestriction Layer 7: not opened this round (untouched citation, resolved in the first review).

## Source issues

- **Error** in EGNO at Remark 9.7.3, p. 287: the source says two module categories over a twisted pointed category are equivalent exactly when the subgroups are conjugate and the conjugated cochain is cohomologous; it should be that the conjugated cochain is also multiplied by the restriction of the cochain Ω_g built from ω; affects a stated result; corrected in print at Natale, SIGMA 13 (2017) 042, Theorem 1.1, and in the authors' corrections, entry for p. 287.
- **Misprint** in EGNO at Example 9.7.2, equation (9.13), p. 287: the source says the coboundary of ψ equals the restriction of ω and indexes simples by G/L; it should be the inverse of the restriction, and L\G; affects a stated result; corrected in print at the authors' corrections, entry for p. 287.

## For the human reviewers

- **Not tested.** The Tambara–Yamagami paper (source of 3.1–3.2) is paywalled; its associator and classification were checked only through Siehler §2.2 and ENO Example 9.4.
- **Scope.** The sources are refereed (SIGMA, J. Algebra, JPAA, Quantum Topology, an AMS monograph) and the subject is standard fusion-category theory; the README (lines 24–27) and the description state that the original draft was machine-assisted.
