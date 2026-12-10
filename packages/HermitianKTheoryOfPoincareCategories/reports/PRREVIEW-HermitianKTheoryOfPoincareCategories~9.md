# Review of HermitianKTheoryOfPoincareCategories (pull request #5314 at 1b86216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `8671a3a`. The change replaces the declared GeometricTopology gap for the finite quadratic Arf algebra over `𝔽₂` with citations of thirteen Tau Ceti declarations. All thirteen exist at the pinned Tau Ceti `f98bd9c` and elaborate with the hypotheses the README states. The §7.9 identification `W^q(𝔽₂) ≃ ℤ/2` that rests on them is unchanged and still holds, and its two Paper III locators check out. Accepted, with two small corrections and no format notes, none blocking: the supplier contracts and the module docstring now name two different Tau Ceti commits, and the description does not say that this roadmap drops GeometricTopology as a supplier. Nothing is left for a human to decide about the change.

## C01 — The supplier contracts and the module docstring now name two Tau Ceti commits, so a reader cannot tell which commit a library statement refers to

The new paragraph under *From Mathlib and Tau Ceti* (README line 1314) places the Arf declarations at Tau Ceti `f98bd9c`, the commit `lake-manifest.json` pins. Two older lines still name other commits: the paragraph directly above it (line 1312) opens "At Tau Ceti `a91d3aa`", and the section's first paragraph (line 1310) "At Mathlib `6b7abb3`" (the manifest pins Mathlib `9a422c5`). In `Suggested.lean`, the module docstring says (lines 10–11) that Mathlib `6b7abb3` and Tau Ceti `a91d3aa` lack the Poincaré carriers. Its changed sentence, a few lines further down, says the Arf algebra "is Tau Ceti's" without naming a commit. Nothing stated becomes false, because the declarations of line 1312 and `TauCeti.WittRing` are still present at `f98bd9c` (`TauCeti/RepresentationTheory/Homological/TateCohomology/Periodic.lean`, `TauCeti/LinearAlgebra/QuadraticForm/Witt/Ring.lean`). A reader still sees two library states described side by side. The commit names at lines 1310–1312 and in the docstring predate this change. The smallest repair is to say "at the pinned Mathlib and Tau Ceti" in all four places, or to name `9a422c5` and `f98bd9c` throughout.

## C02 — The description does not say that this roadmap's supplier contract with GeometricTopology is deleted

The pull request's text reports that `gap:finite-quadratic-arf` becomes a citation of `QuadraticMap.arf` and its API. It does not say that the subsection `### From GeometricTopology` of *Exact supplier contracts* is removed, nor that GeometricTopology is no longer a supplier of this roadmap: it is now named only in *Scope and ownership*, as the owner of the surface and Seifert-form refinements. A reader of a revision needs to know that a supplier was dropped. One sentence would cover it: "In HermitianKTheoryOfPoincareCategories the subsection *From GeometricTopology* is deleted: GeometricTopology is no longer a supplier, and the 𝔽₂ Arf algebra is described under *From Mathlib and Tau Ceti*."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Symplectic-basis formula and basis independence (`arf_eq_sum_…`, `sum_mul_eq_…`) | `xy` on `𝔽₂²`, bases `(e₁,e₂)` and `a=(1,1), b=(0,1)` | polar(a,b)=0−1−0=1; Σq(aᵢ)q(bᵢ)=0·0=0 and 1·0=0; wrong variant Σq(aᵢ) gives 0 vs 1 | Holds; the product-sum is basis-free |
| Binary form `[a,b]` has Arf `ab` (`TauCeti.arf_binaryQuadraticForm`) | `[1,1]`, `[1,0]`, `[0,0]` | `[1,1]`: values 0,1,1,1, Arf 1=1·1; `[1,0]`: Z−O=3−1=2, Arf 0=1·0; Lean `simp` closes `[1,1]↦1`, `[0,0]↦0` | Holds |
| Integer identity `Z−O=(−1)^Arf·2^m` | m=0; `xy`; anisotropic plane; sum of two anisotropic planes | 1−0=1=2⁰; 3−1=2; 1−3=−2; 10−6=4=2² with Arf 1+1=0 | Holds in all four |
| Lagrangian criterion (`arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq`) | anisotropic plane; `xy`; V=0 | no nonzero zero, so no isotropic line, Arf 1; span(e₁) isotropic, Arf 0; U=0, Arf 0 | Holds; `IsTotallyIsotropic` is `∀ v ∈ U, Q v = 0` |
| Plausible wrong reading: isotropy for the polar form | any line in the anisotropic plane | polar(v,v)=0 in characteristic 2, so every line is polar-isotropic and the anisotropic plane would wrongly count as metabolic | Excluded by the Lean definition (quadratic vanishing) |
| Normal forms and classification (`arf_eq_zero_iff_equivalent_…`, `arf_eq_one_iff_exists_…`, `equivalent_iff_finrank_eq_and_arf_eq`) | m=0; two anisotropic vs two hyperbolic planes | m=0: `∃k, 0=k+1` false, Arf(0)=0; both dim 4, Arf 0, zero counts 1·1+3·3=10=3·3+1·1 | Consistent; isometric as claimed |
| Nondegeneracy hypothesis | `q=x²` on `𝔽₂²` | polar ≡ 0; counts 2/2, Z−O=0≠±2^m; library `arf` returns junk 0 there | README hypotheses exclude it; junk value never used |
| §7.9 `W^q(𝔽₂) ≃ ℤ/2` via Arf (statement whose provider changed) | generator and its double | anisotropic plane ↦ 1; its double ↦ 0 and vanishes on the diagonal, dim 2 of 4 | Holds; Paper III Cor. 2.3.10 proof, p. 45, gives the Arf isomorphism |
| §7.9 Witt quotient (Paper III Rem. 1.2.4, pp. 15–16) | half-dimensional `U` with `q|_U=0`, polar nondegenerate, dim 2m | `q|_U=0` gives `U⊆U^⊥`, dim U^⊥ = 2m−m = m, so U=U^⊥ | Strictly metabolic iff half-dimensional quadratic Lagrangian, as stated |
| Scope: Seifert refinements are GeometricTopology's | GeometricTopology §4.3.1, *Seifert refinements and proper links* | trefoil Seifert form gives `x²+xy+y²`, Arf 1 there | Supported; not cited as a supplier |
| `Suggested.lean` docstring sentence | file, elaboration | 0 declarations, 0 `sorry`; `lake env lean` exit 0, no output | Matches README line 23 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes, on main | yes: degree-zero Poincaré objects of the quadratic structure are Wall quadratic forms | untouched item of the changed *Needs* line |
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §6.4 | yes, on main | yes: `ExactW0`, Witt quotient by metabolic spaces | the quadratic quotient used is this roadmap's §3.4 |
| §7.9 | QuadraticFormInvariants Layer 4 | yes, on main | yes: `TauCeti.WittRing K` for a field with `Invertible (2 : K)` (its Conventions), used only for `char K ≠ 2` | untouched item of the field-calculations *Needs* line; the changed overview sentence names the same supplier |
| Scope and ownership | GeometricTopology §4.3.1 | yes, on main and at this head | yes: Seifert-form quadratic refinements and proper-link Arf invariant | named as owner, not as supplier |
| From the other roadmaps (untouched) | StablePeriodicCurved Layer 4, `HasFiniteGlobalDimension` | yes, on main | yes: the predicate is now named there | settles the previous review's remark |

- Previous review: no open finding. Its one remark on untouched text (the predicate name of StablePeriodicCurved) is settled, because StablePeriodicCurved Layer 4 now names `HasFiniteGlobalDimension`.
- Record kept: no layer, item or statement removed or retitled; the only heading removed is the supplier subsection *From GeometricTopology*; every base-README mention of the gap is replaced.
- 2 source locators read in paper-iii: Remark 1.2.4 (lines 701–719, printed pp. 15–16) and the proof of Corollary 2.3.10 (lines 2072–2096, p. 45). None of the 15 seeded targets lies in changed or affected text.
- 16 library declarations opened at Tau Ceti `f98bd9c`: `CharTwo.lean:445`; `Arf/Basic.lean:241,266,314,323,360,371,414,494`; `Arf/Classification.lean:257,268,316,343`; `Binary.lean:394`; `Periodic.lean:181`; `Witt/Ring.lean:207`.
- Scratch `#check @` file for the 13 cited names (after building `TauCeti.LinearAlgebra.QuadraticForm.Arf.Classification`), elaborated: every type matches the README's statement and hypotheses (finite dimension, nondegenerate polar form, `dim V = 2m`). `#print QuadraticMap.IsTotallyIsotropic` confirms quadratic vanishing.
- 6 cross-roadmap citations resolved on main: GeometryOfNumbersAndQuadraticArithmetic §§6.4, 6.8a; QuadraticFormInvariants Layer 4; GeometricTopology §4.3.1; StablePeriodicCurved Layer 4; EnhancedDerivedSheaves §0.1 (`ClassicalDerived.enhancedCategory` is a proposed name there). Downstream citations of §7.9 by GeometryOfNumbersAndQuadraticArithmeticPartII and QuadraticFormInvariantsPartII still resolve.
- Automatic checks: every check passed on this head. Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line. The targeted build and `lake env lean` on `Suggested.lean` exit 0 with no warnings.
- No change outside the pull request's own folders. Overlaps: #4172 changes this roadmap and merges cleanly; no cited id dropped; no id added twice.

Downstream use: `W^q(𝔽₂) ≃ ℤ/2` through the Arf invariant (§7.9, cited by GeometryOfNumbersAndQuadraticArithmeticPartII and QuadraticFormInvariantsPartII), 8 clauses: degree-zero Poincaré objects → GeometryOfNumbersAndQuadraticArithmetic §6.8a; Witt quotient → §3.4 and Paper III Rem. 1.2.4; quotient is `L^q_0(𝔽₂)` → §4.5 (iii); invariant → `QuadraticMap.arf`; additivity → `QuadraticMap.arf_prod`; isometry invariance → `QuadraticMap.IsometryEquiv.arf_eq`; vanishing on metabolic forms and injectivity → `QuadraticMap.arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq`; surjectivity → `TauCeti.arf_binaryQuadraticForm` (`1·1=1`).

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (main, and its open revisions as listed), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields, plus GeometricTopology §4.3.1. Shared object: the finite 𝔽₂ Arf algebra. Its owner is Tau Ceti at the pin, which this roadmap now cites. GeometricTopology §4.3.1 still plans the same algebra and GeometryOfNumbersAndQuadraticArithmetic still declares a gap for it against GeometricTopology, both outside this folder. `W^q(𝔽₂) ≃ ℤ/2` is owned here (§7.9) and consumed by GeometryOfNumbersAndQuadraticArithmeticPartII.

Source independence: changed passages only; 7 changed passages compared with 3 texts (paper-iii at Remark 1.2.4 and Corollary 2.3.10, the Tau Ceti docstrings of `Arf/Basic.lean` and `Arf/Classification.lean`, and GeometricTopology §4.3.1). The longest shared run is 7 words ("the Arf invariant of a quadratic form"); nothing copied, nothing reused. The largest share is paper-iii, 95 of about 160 named source references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle, *Hermitian K-theory for stable ∞-categories III* (Annals 2026): the Ranicki comparison, the classical GW fibre sequence and the genuine-versus-symmetric ranges. §7.9's Arf isomorphism enters their dyadic L-group computation (Corollary 2.3.10). This rests on the README summary and paper-iii.

## Not verifiable

- Paper IV (multiplicative L-to-Tate comparison, §§7.10–7.11) has no accessible manuscript. This is untouched by the change and stands as in the earlier review.

Automatic checks set aside as false positives: a rerun of the check for edits outside the roadmap folder, run for this folder alone, counted this pull request's edits to eight of its other roadmap folders (AlgebraicTopology, ChromaticHomotopyTheory, EllipticCohomology, GeneralAlgebraicKTheoryPartII, GeneralizedCohomology, GeometricTopology, IndexTheory, InverseGaloisAndArithmeticFundamentalGroupsPartII) as changes outside this folder. Those folders belong to this pull request and each is reviewed on its own.

## Source issues

- **Misprint** in paper-iii at Remark 1.2.4, printed p. 16: the source defines the Witt group as "the quotient the monoid", without the word "of"; it should read "the quotient of the monoid"; affects nothing.
- **Misprint** in paper-iii at Remark 1.2.4, printed p. 16: the source repeats the word "if" in its "if and only if" criterion for strictly metabolic objects; it should appear once; affects nothing.

## For the human reviewers

- none
