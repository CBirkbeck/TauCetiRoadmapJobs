# Review of HermitianKTheoryOfPoincareCategories (pull request #5314 at 4b6d70e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `8671a3a`. The folder's text is the one the previous review read; the change replaces the declared GeometricTopology gap for the finite quadratic Arf algebra over `𝔽₂` by citations of thirteen Tau Ceti declarations, and I checked each of them again at the pinned Tau Ceti `f98bd9c` against the sentence that cites it, recomputed the §7.9 values that rest on them, and reread the two Paper III locators of §7.9. Accepted, with two small corrections and no format notes, none blocking: both are the previous review's, still open (two library commits named side by side in untouched text; the description does not say that a supplier subsection is removed). Nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, *From Mathlib and Tau Ceti*, and the module docstring of `Suggested.lean` name library commits that are not the pinned ones

A reader cannot tell which library state a statement refers to. The paragraph the change adds (README line 1314) places the Arf declarations "at the repository's pin `f98bd9c`", which is the commit `lake-manifest.json` pins. The two paragraphs above it still open "At Mathlib `6b7abb3`" (line 1310) and "At Tau Ceti `a91d3aa`" (line 1312), and the docstring of `Suggested.lean` (lines 10–11) says that Mathlib `6b7abb3` and Tau Ceti `a91d3aa` lack the Poincaré carriers; the manifest pins Mathlib `9a422c5`. Nothing stated is false: `Rep.FiniteCyclicGroup.tateCohomologyIsoEven`, `TauCeti.WittRing` and `TauCeti.wittClass` are present at `f98bd9c` (`TauCeti/RepresentationTheory/Homological/TateCohomology/Periodic.lean`, `TauCeti/LinearAlgebra/QuadraticForm/Witt/Ring.lean`). These lines are not the pull request's, and its description already says that the new entries name the pin they were checked at. For a separate change: write "at the pinned Mathlib and Tau Ceti" in the three places, or name `9a422c5` and `f98bd9c`.

## C02 — The description does not say that this roadmap's supplier subsection for GeometricTopology is removed

The description reports that `gap:finite-quadratic-arf` becomes a citation of `QuadraticMap.arf` and its API. It does not say that the subsection `### From GeometricTopology` of *Exact supplier contracts* is deleted, so that GeometricTopology is no longer a supplier of this roadmap and is named only in *Scope and ownership*, as the owner of the surface and Seifert-form refinements. A reader of a revision should learn that a supplier was dropped. One sentence would do: "In HermitianKTheoryOfPoincareCategories the subsection *From GeometricTopology* is deleted: GeometricTopology is no longer a supplier, and the 𝔽₂ Arf algebra is described under *From Mathlib and Tau Ceti*."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Arf is `Σ q(aᵢ)q(bᵢ)` on every symplectic basis; the sum is basis-free (`arf_eq_sum_…`, `sum_mul_eq_…`) | `xy` on `𝔽₂²`: basis `(e₁,e₂)`; basis `a=e₁+e₂, b=e₂` | polar(a,b)=q(e₁)−q(a)−q(b)=0−1−0=1; sums 0·0=0 and 1·0=0 | Holds; both theorems take any finite index type |
| `[a,b]=ax²+xy+by²` has Arf `ab` (`TauCeti.arf_binaryQuadraticForm`) | `[0,0]`, `[1,1]`, `[1,0]` | library form is `weightedSumSquares ![a,b] + proj 0 1`; Arf 0, 1, 0; `[1,1]` takes values 0,1,1,1 | Holds; hyperbolic 0, anisotropic 1 as the README says |
| `Z−O=(−1)^Arf·2^m` (`gaussSum_eq_of_finrank_eq` with the count identity) | m=0; `xy`; `x²+xy+y²`; two anisotropic planes | 1−0=1=2⁰; 3−1=2; 1−3=−2; (1·1+3·3)−(2·1·3)=10−6=4=2², Arf 1+1=0 | Holds in all four; `gaussSum` is `Σ(−1)^{Q v}` |
| `Arf=0` iff `q` vanishes on an `m`-dimensional subspace, m=0 included | anisotropic plane; `xy`; V=0 | no nonzero zero of q, so none, Arf 1; span(e₁), Arf 0; U=0, empty sum 0 | Holds; `IsTotallyIsotropic` is `∀ v ∈ W, Q v = 0`, quadratic not polar vanishing |
| Wrong variant: isotropy for the polar form | a line in the anisotropic plane | polar(v,v)=2q(v)=0, so every line would qualify and Arf 1 would be "metabolic" | Excluded by the library definition |
| Normal forms and classification | m=0 in the Arf-1 form; two anisotropic against two hyperbolic planes | `∃k, 0=k+1` false and Arf(0)=0; both dimension 4, Arf 0, counts 10/6 and 3·3+1·1=10 | Consistent; the Arf-1 theorem needs no nondegeneracy since `arf` is 0 off that regime |
| Nondegeneracy hypothesis of the cited algebra | `q=x²` on `𝔽₂²` | polar ≡ 0; counts 2/2, 0≠±2^m; `arf` defaults to 0 | README states the hypothesis on every cited statement; its Check agrees |
| §7.9: strictly metabolic iff `q` vanishes on a half-dimensional subspace | `U`, dim m, `q|_U=0`, dim V=2m | polar vanishes on U, so U⊆U^⊥; dim U^⊥=2m−m=m; U=U^⊥ | Holds; matches Paper III Remark 1.2.4 |
| §7.9: `W^q(𝔽₂) ≃ ℤ/2` through the cited invariant (provider changed) | generator; its double | anisotropic plane ↦ 1·1=1; double ↦ 0, vanishes on the diagonal, dim 2 of 4 | Holds; Paper III, proof of Corollary 2.3.10, gives the Arf isomorphism for finite fields of characteristic 2 |
| `Suggested.lean` docstring sentence | the file, elaborated | 0 declarations; elaboration exits 0 with no output | Agrees with README line 23 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes, on main | yes: on a projective in degree zero the Poincaré objects of the quadratic structure are the forms `WallQuadraticForm R ε`, with sums, isometries and Lagrangians | item of the changed *Needs* line, itself unchanged |
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §6.4 | yes, on main | yes: `ExactGW0` and the degree-zero Witt groups modulo metabolic spaces | item unchanged; the quadratic quotient used is this roadmap's §3.4 |
| §7.9 | QuadraticFormInvariants Layer 4 | yes, on main | yes: Layer 4, *the Witt ring and the fundamental ideal*, gives `W(K)` as `TauCeti.WittRing K`, the quotient of the Witt–Grothendieck ring by the hyperbolic ideal, for a field of characteristic not two | item of the changed *Needs* line, itself unchanged; used in part (b) only, as the line says |
| Scope and ownership | QuadraticFormInvariants Layer 4 | yes, on main | yes: "the Witt ring and the fundamental ideal" | sentence adjacent to the change, unchanged |
| Scope and ownership | GeometricTopology §4.3.1 | yes, on main and at this head | yes: *Seifert refinements and proper links* stands there | named as owner of the refinements, not as a supplier |

- Previous review (at `1b86216`, same folder text): no finding to repair. Its C01 and C02 are not repaired and are C01 and C02 above; its settled remark on `HasFiniteGlobalDimension` stays settled (StablePeriodicCurved names the predicate on main).
- Record kept: 9 layers at the merge base, none removed, retitled or added; the one heading removed is the supplier subsection *From GeometricTopology*; no `gap:` token and no "must provide" remains in the README.
- 2 source locators read in paper-iii: Remark 1.2.4 (paper-iii lines 701–719, printed pp. 15–16) and Corollary 2.3.10 with its proof (lines 2072–2096, printed p. 45). None of the 15 seeded targets lies in changed or affected text; §7.3 uses §7.9's field calculation, whose statement the change does not alter.
- 18 library declarations opened at Tau Ceti `f98bd9c`: the 13 cited (`CharTwo.lean`, `Arf/Basic.lean`, `Arf/Classification.lean`), plus `QuadraticMap.gaussSum`, `QuadraticMap.IsTotallyIsotropic`, `TauCeti.binaryQuadraticForm`, `Rep.FiniteCyclicGroup.tateCohomologyIsoEven`, `TauCeti.WittRing`. Each signature read against its README sentence: finite dimension, nondegenerate polar form and `finrank = 2 * m` appear where the README states them.
- 5 cross-roadmap citations resolved on main (`c2f56ba`); the citations of §7.9 by GeometryOfNumbersAndQuadraticArithmeticPartII and QuadraticFormInvariantsPartII still resolve. `main` has not changed this folder since the merge base.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no warning. The file has no declaration, so no `#check @` comparison and no one-tactic probe applies.
- No change outside the pull request's own ten folders. Overlaps: #4172 also changes this folder and merges cleanly; no cited id dropped, none defined only by an open revision, none added twice.

Downstream use: `W^q(𝔽₂) ≃ ℤ/2` through the Arf invariant (§7.9), 8 clauses: degree-zero Poincaré objects → GeometryOfNumbersAndQuadraticArithmetic §6.8a; Witt quotient → §3.4 and Paper III Remark 1.2.4; quotient is `L^q_0(𝔽₂)` → §4.5 (iii); invariant → `QuadraticMap.arf`; additivity → `QuadraticMap.arf_prod`; isometry invariance → `QuadraticMap.IsometryEquiv.arf_eq`; vanishing on metabolic forms and injectivity → `QuadraticMap.arf_eq_zero_iff_exists_isTotallyIsotropic_finrank_eq`; surjectivity → `TauCeti.arf_binaryQuadraticForm`.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.4, 6.8, 6.8a and its supplier lines on main), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields (their citations of this roadmap), and GeometricTopology §4.3.1. Shared object: the finite `𝔽₂` Arf algebra; its owner is Tau Ceti at the pin, which this roadmap now cites. GeometricTopology §4.3.1 still plans it and GeometryOfNumbersAndQuadraticArithmetic still declares a gap for it, both outside this folder and both named in the description. `W^q(𝔽₂) ≃ ℤ/2` is owned here (§7.9).

Source independence: changed passages only; 7 changed passages compared with 2 texts (paper-iii at Remark 1.2.4 and Corollary 2.3.10, and the Tau Ceti docstrings of the cited declarations), none shared beyond standard names; largest share paper-iii, 95 of the README's named source references; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §7.9's Arf isomorphism enters their Corollary 2.3.10. Rests on the README summary and paper-iii.

## Not verifiable

- Paper IV (the multiplicative L-to-Tate comparison of §§7.10–7.11) is not in the sources cache; the change does not touch those sections.

## Source issues

- **Misprint** in paper-iii at Remark 1.2.4, printed p. 16: the source says the Witt group is "the quotient the monoid" by the strictly metabolic submonoid; it should be "the quotient of the monoid"; affects nothing.
- **Misprint** in paper-iii at Remark 1.2.4, printed p. 16: the source says "if and only if if" in the criterion for strictly metabolic objects; it should be "if and only if"; affects nothing.

## For the human reviewers

- none
