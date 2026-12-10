# Review of StaggeredMassBipartiteLattices (pull request #5260 at 2d6e850)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: Layer 2 states the eigenvectors of a Cartesian product only for three copies of the path, while its own route and its source rest on the statement for an arbitrary product `G □ H`, which no roadmap and no pinned library declaration provides. Every stated identity and bound was recomputed and is true, and `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and three format notes, none blocking. Whether the subject is in scope is left to the human reviewers.

## R01 (P2) — The product eigenvector statement of 2.1 is narrowed to the cube, and the general statement its route uses has no owner

Section 2.1 (README line 46) proves the cube identity "from `A_{Γ □ Δ} = A_Γ ⊗ I + I ⊗ A_Δ` and the path eigenvectors", and its source line cites Brouwer–Haemers §1.4.6, which states the fact for any two graphs: if `u` and `w` are eigenvectors of the factors with eigenvalues `θ` and `η`, then `(x, y) ↦ u x * w y` is an eigenvector of the product with eigenvalue `θ + η`. The roadmap states only the instance `P_N □ P_N □ P_N`. An implementer therefore has to prove the general two-factor lemma on the way, with no target, name or hypotheses for it, and the next lattice (a rectangle, a box with unequal sides, a torus) has to prove it again.

Nobody else provides it. `GraphSpectra` 2.6 uses the Kronecker formula only inside its proof route for the Hamming graphs and lists the spectrum of `G □ H` under "Beyond this roadmap"; `CharacteristicPolynomialsAndStarComplements` Layer 3 says the same of the general product. At the pin, `TauCeti/Combinatorics/SimpleGraph/Prod.lean` holds only the decidability instance for `(G □ H).Adj`, and Mathlib's `SimpleGraph/Prod.lean` has no adjacency-matrix statement.

The smallest change: make the two-factor statement the target of 2.1, with the cube identity as its instance applied twice (it becomes the corollary it already is). The following elaborates against the pins, placed in the namespace of `Suggested.lean`:

```lean
theorem adjMatrix_boxProd_mulVec {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V]
    [DecidableEq W] (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj]
    [DecidableRel H.Adj] [DecidableRel (G □ H).Adj] {u : V → ℝ} {w : W → ℝ} {a b : ℝ}
    (hu : G.adjMatrix ℝ *ᵥ u = a • u) (hw : H.adjMatrix ℝ *ᵥ w = b • w) :
    (G □ H).adjMatrix ℝ *ᵥ (fun x => u x.1 * w x.2) =
      (a + b) • (fun x : V × W => u x.1 * w x.2) := by
  sorry
```

Since both roadmaps on main leave product spectra to a later roadmap, stating it here in Layer 2 is consistent with them; the multiset spectrum of a product can stay out of scope, and the scope section would then say so.

## C01 — The Lean statement of 1.3 is weaker than the sentence it formalises

Section 1.3 (README line 35) shows that for odd `N` the vector `pathSinVec N ((N + 1) / 2)` is an eigenvector with eigenvalue exactly `m`, and adds that `−m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`. `exists_staggeredPathHamiltonian_mulVec_abs_eq` (`Suggested.lean` line 82) asserts only that some eigenvalue `E` has `|E| = |m|`, which hides the sign the prose is careful about. The stronger form elaborates at the pins: `∃ v : Fin N → ℝ, v ≠ 0 ∧ staggeredPathHamiltonian t m N *ᵥ v = m • v`. Stating that one would make the Lean say what the README says; the `|E| = |m|` form follows from it in one step.

## C02 — `openCubeAdj` is built with a classical decidability instance although Tau Ceti has the instance

`openCubeAdj` (`Suggested.lean` lines 95–98) takes `Classical.decRel (openCubeGraph N).Adj`. The pinned Tau Ceti declares `SimpleGraph.instDecidableRelBoxProd` in `TauCeti/Combinatorics/SimpleGraph/Prod.lean`, and with that module imported the instance for `P_N □ P_N □ P_N` is found by instance search (checked on `N = 3`). With the classical instance, every lemma about `(G □ H).adjMatrix ℝ` proved with the library instance, including the general lemma of R01, applies to `openCubeAdj` only after an instance conversion. Importing that module and writing `(openCubeGraph N).adjMatrix ℝ` avoids it.

## C03 — The supplier contracts file Tau Ceti declarations under GraphSpectra and give no section for the path spectrum

Under "From GraphSpectra" (README lines 82–83), the second bullet lists `TauCeti.pathSinVec` and `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`. The README of `GraphSpectra` names neither: its path statement is 2.6 (`adjSpectrum_pathGraph`), and the two declarations are Tau Ceti's own, in the file the bullet already gives. A reader who opens `GraphSpectra` to find `pathSinVec` finds nothing. A subsection "From Tau Ceti" holding these two (and `signDiagonal_mul_lapMatrix_mul_signDiagonal`, which is at the pin in `TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.lean`), with "GraphSpectra 2.6" as the section for the path spectrum, would be accurate. The Mathlib declarations the `*Needs:*` lines use have no entry in the contracts either.

## C04 — The anticommutation of 1.1 is stated over `ℝ` while its supplier is over any ring

`GraphSpectra` §1.1 gives `S L S = Q` over any commutative ring, and the Tau Ceti declaration takes any `NonAssocRing`. `coloringSign` and `coloringSign_mul_adjMatrix` fix `ℝ`, although the anticommutation uses nothing of the reals; only the bound of 1.2 needs an ordered field. The sign matrix and 1.1 would be stated over a ring `R`, with `ℝ` entering at 1.2.

## C05 — The last sentence of the Summary introduces `y` and `v`, which no layer uses

"For a Yukawa coupling `y` to a scalar field with vacuum expectation value `v`, `m = y v`" (README line 3) names two quantities that appear nowhere else, and no statement depends on how `m` arises: `m` is an arbitrary real throughout. Either drop the sentence or say in it that this is the physical reading of `m` and plays no part in the statements.

## N01 — A Mathlib name carries a namespace it does not have at the pin

The `*Needs:*` line of 1.2 cites `Matrix.dotProduct_self_eq_zero`; at the pin the declaration is `dotProduct_self_eq_zero`, in the root namespace (`Mathlib/LinearAlgebra/Matrix/DotProduct.lean`).

## N02 — The parity colouring behind `pathSublattice` would be named, with a Check

Sections 1.1 and 3.1 call `pathSublattice N` and `cubeSublattice N` "the sign matrix of the parity colouring". With the convention `true ↦ −1`, that is the colouring `x ↦ (x odd)`. Mathlib's `SimpleGraph.pathGraph.bicoloring N` is `true` on even vertices, so its sign matrix is `−pathSublattice N`. A Check on `P₂` (entries `1, −1` on vertices `0, 1`) would pin the sign; the bound is unaffected either way, since `m` ranges over all reals.

## N03 — Kogut–Susskind is cited by the page range of the whole article

The source line of 1.3 and the reference list give pages 395–408 only. A section or equation number for the staggered mass term would let a reader find it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 `coloringSign_mul_adjMatrix` | `P₂` with `c = (false, true)`; entrywise for an edge `i ~ j` | `SA = [[0,1],[−1,0]]`, `−AS = [[0,1],[−1,0]]`; entry `s_i` vs `−s_j` with `s_i = −s_j` | true | C04 (ring) |
| 1.1 `pathSublattice_mul_self`, `pathSublattice_mul_adjMatrix` | `N = 0, 1, 2` | `N=2`: `S² = I`; `SA = [[0,1],[−1,0]] = −AS`; closes by one `simp` (marked a sanity check) | true | N02 |
| 1.2 norm identity | `P₂`, `t = m = 1`, `v = (1,0)` | `Hv = (1,−1)`, left `2`; right `1·1 + 1·1 = 2` | true | none |
| 1.2 bound, general and path | `P₂`, `t = m = 1`; `t = 0`; `m = 0`; empty `V` | eigenvalues `±√2`, `|m| = 1 ≤ √2`; `±m`, equality; `0 ≤ |E|`; no `v ≠ 0` | true | none |
| 1.3 attained for odd `N` | `N = 1`; `N = 3`, `t = m = 1`; `N = 2`, `t = 1`, `m = 0` | `H = (m)`; spectrum `{−√3, 1, √3}`, `v = (1,0,−1)`, `Hv = v`; `±1`, none equals `0` | true; gap `(−√3, 1)` as stated | C01 |
| 1.3 "`−m` is not an eigenvalue" | odd `N`, `t ≠ 0`, `m ≠ 0` | `E = −m` forces `Av = 0`; `ker A` is spanned by the sine vector, on which `H = m`; `m ≠ −m` | true | C01 |
| 2.1 `openCubeAdj_mulVec_cubeSinVec` | `N = 1`; `N = 2`, `i=j=k=1`; `i = 0` | `A = 0`, `6cos(π/2) = 0`; eigenvalue `3·2cos(π/3) = 3` on the all-ones vector of the 3-regular cube; `0 = 0` | true | R01 |
| 2.2 value at `N = 4` | `i = j = k = 1` | `2cos(π/5) = (1+√5)/2 = φ`, sum `3φ`; one `simp` with 2.1 leaves the cosine identity | true | none |
| 3.1 parity anticommutation | `N = 2`, edge `((0,0),0) ~ ((0,0),1)`; exponent type | signs `+1` and `−1`; sum elaborates in `ℕ` (`↑x.1.1 + ↑x.1.2 + ↑x.2`), not in `Fin N` | true | none |
| 3.2 bound for the cube | `N = 1`; `N = 2`, `t = m = 1` | `H = (m)`, equality; `E² = 1 + λ²`, `λ ∈ {±3, ±1}`, so `|E| ≥ √2 ≥ 1` | true | none |
| `openCubeAdj` | instance search with `TauCeti.Combinatorics.SimpleGraph.Prod` | `DecidableRel (P₃ □ P₃ □ P₃).Adj` found | library instance available | C02 |
| general product lemma (R01) | scratch statement at the pins | elaborates with `sorry` only | statable | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GraphSpectra §1.1 | yes, on main (Sign conjugation, `signDiagonal_mul_lapMatrix_mul_signDiagonal`) | yes: `SLS = Q` for `c : G.Coloring Bool`, over any commutative ring; sign `true ↦ −1` as in `coloringSign` | declaration at the pin in `TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.lean` |
| Exact supplier contracts (used in 1.3, 2.1) | GraphSpectra, path spectrum, no section given | yes, at 2.6 (`adjSpectrum_pathGraph`) | yes for the eigenvalues; `pathSinVec` is named only in Tau Ceti | C03 |

- Source locators checked against the text: 4 of 5 (Brouwer–Haemers §1.3.6, §1.4.4, §1.4.6, Proposition 3.4.1), in the authors' copy (`BH` lines 627–645, 746–749, 788–795, 2055–2058).
- Library declarations opened at the pin: 9 (`signDiagonal_mul_lapMatrix_mul_signDiagonal`, `TauCeti.pathSinVec`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`, `SimpleGraph.instDecidableRelBoxProd`, `SimpleGraph.boxProd_adj`, `SimpleGraph.pathGraph_adj`, `SimpleGraph.transpose_adjMatrix`, `dotProduct_self_eq_zero`, `Real.cos_pi_div_five`), and `SimpleGraph.pathGraph.bicoloring`.
- Cross-roadmap citations resolved: 2 (table above). `TightBindingAlphaModel` (open) cites §1.2 of this roadmap, which exists.
- Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 12 `sorry` warnings, nothing else. `#check` types compared with the README: all agree; `coloringSign` drops `[Fintype V]` and `[DecidableRel G.Adj]`, which its type does not need.
- One-tactic probe: `pathSublattice_mul_self` and `cubeSublattice_mul_self` close by one `simp`, both marked sanity checks in the README and the docstrings; `coloringSign_mul_adjMatrix`, the path instance of 1.2 and 2.2 do not.
- Duplication: no declaration of `Suggested.lean` exists in the pinned Mathlib or Tau Ceti. `S A S = −A` appears on main only as a route step of `PeriodicNonnegativeMatrices` 3.3, not as a target. The pull request changes nothing outside the folder.
- Downstream use: bound for the staggered path (README overview; `TightBindingAlphaModel` Layer 5), 4 clauses: `pathSublattice` → Conventions and Lean; `staggeredPathHamiltonian t m N` → Conventions and Lean; eigenpair `v ≠ 0`, `H v = E v` → Mathlib `Matrix.mulVec`; `|m| ≤ |E|` → 1.2.
- Downstream use: bound for a properly two-coloured graph, 4 clauses: `G.Coloring Bool` → Mathlib; `coloringSign` → Conventions; anticommutation → 1.1 from GraphSpectra §1.1; bound → 1.2.
- Downstream use: cube eigenvectors and bound, 4 clauses: `openCubeGraph` → Mathlib `SimpleGraph.boxProd`; product eigenvector of two factors → no provider (R01); path eigenvectors → Tau Ceti; parity colouring → 3.1.

Overlap check: read OpenTightBindingChain, TightBindingCoherenceConstant, WeisfeilerLemanAndFractionalIsomorphism, TightBindingAlphaModel, PeriodicNonnegativeMatrices, GraphSpectra, SpectralGraphBounds; nothing shared. `pathSublattice` and `staggeredPathHamiltonian` are repeated in the `Suggested.lean` of TightBindingAlphaModel under its own namespace, with this roadmap named as owner; the path adjacency is Mathlib's.

Source independence: 7 passages compared with 1 source (Brouwer–Haemers), none shared beyond a nine-word statement the mathematics forces (§1.3.6); largest share Brouwer–Haemers, 4 of 5 locators; contents compared with Brouwer–Haemers: independent (Layers 1–3 correspond to no run of its sections). Kogut–Susskind could not be read.

Research link: the Hamiltonian `m S − t A_G` is the staggered mass term of the lattice fermions of Kogut–Susskind (1975) on a finite bipartite graph, and the symmetry used is that of Brouwer–Haemers (2012) §1.3.6 and Proposition 3.4.1. Rests on the README for the first and on the text read for the second.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975): paywalled at the publisher (the DOI's landing page refuses), no legal copy found; the attribution of the staggered mass term was not checked.
- The printed pages "p. 9" and "p. 10" of Brouwer–Haemers §1.4.4 and §1.4.6: the copy read is the authors' manuscript, which prints 18 and 19; the Springer pagination was not available. The section numbers agree.

## Source issues

- none

## For the human reviewers

- Scope: the gap bound for `m S − t A_G`, its attainment on odd paths and the value `3φ` are cited to no refereed source; README 1.3 calls the odd-path statement "the computation above", and Kogut–Susskind is cited for the mass term only.
- Scope: the only named consumer, `TightBindingAlphaModel`, is an open pull request by the same author; no roadmap on main uses these statements.
- Not tested: Kogut–Susskind (1975) could not be read, so the wording and the attribution were not compared with it.
