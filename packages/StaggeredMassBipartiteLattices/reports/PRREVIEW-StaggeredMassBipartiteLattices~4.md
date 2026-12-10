# Review of StaggeredMassBipartiteLattices (pull request #5260 at b620817)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. Section 2.1 now states the eigenvector lemma for an arbitrary Cartesian product `G □ H`, the cube identity follows from it applied twice (checked by elaboration), and the three changed statements were recomputed and are true. There are two small corrections and one format note, none blocking. The scope questions of the previous review remain for the human reviewers, and the Kogut–Susskind and Susskind articles could still not be read.

## C01 — The pull request's description names a declaration that no longer exists and omits the product lemma

The description lists, under Layer 1, `exists_staggeredPathHamiltonian_mulVec_abs_eq`; at this head the declaration is `exists_staggeredPathHamiltonian_mulVec_eq_smul`, and it states that `m` itself is an eigenvalue for odd `N`. Under Layer 2 it lists only the cube objects, while the head adds `adjMatrix_boxProd_mulVec`, the eigenvector statement for any `G □ H`, which the scope section now says this roadmap owns. A reader of the description does not learn that the roadmap claims a general statement about Cartesian products.

Text that would be right: in Layer 1, "`exists_staggeredPathHamiltonian_mulVec_eq_smul` (for odd `N`, `m` is an eigenvalue)"; in Layer 2, "`adjMatrix_boxProd_mulVec` (product eigenvectors of `G □ H`, owned here), `openCubeGraph`, …"; and in the suppliers sentence, the Tau Ceti instance `SimpleGraph.instDecidableRelBoxProd`.

## C02 — The scope sentence on products says "a later roadmap" where an open roadmap is already named as the owner

The scope section (README line 78) says that `GraphSpectra` 2.6 and `CharacteristicPolynomialsAndStarComplements` Layer 3 "leave products to a later roadmap". The second of these is more specific: its list of what other roadmaps own gives "Kronecker sums of Cartesian products" to `SpectralQuantumWalks`, an open roadmap whose Layer 5 plans the adjacency matrix of a Cartesian product as a Kronecker sum, with consequences for quantum walks. That roadmap states no eigenvector target, so nothing is owned twice at these heads; but the sentence as written hides the neighbour, and the identity `A_{G □ H} = A_G ⊗ I + I ⊗ A_H` that 2.1 starts from is exactly what it plans.

The sentence would say so: the matrix identity is used here only as a route step, entrywise from Mathlib's `SimpleGraph.boxProd_adj`; as a target it is planned in `SpectralQuantumWalks` Layer 5; this roadmap owns the eigenvector statement of 2.1 alone.

## N01 — Section 1.3 calls an equality "the bound"

"the bound `|E| = |m|` of §1.2 is attained by it" (README line 37): the bound of §1.2 is `|m| ≤ |E|`. "the bound `|m| ≤ |E|` of §1.2 is attained by it, with `|E| = |m|`" would be exact.

## Questions for the author

- The source line of 1.3 places the staggered mass term at Kogut–Susskind §II, eq. (2.3b), pp. 396–397, with the sign written `(−1)^r`. The article is behind the publisher's paywall and was not read. Kapusta–Gale eq. (10.35) confirms the attribution of the term to that article, not the equation number or the pages. Were §II, (2.3b) and the pages read from the article itself?
- Susskind (1977) is cited for the staggered mass term with no section or equation. Which equation of it is meant?

## Previous findings

- R01 — repaired: 2.1 now reads "For finite graphs `G` and `H`, prove that if `G.adjMatrix ℝ *ᵥ u = a • u` and `H.adjMatrix ℝ *ᵥ w = b • w`, then …", declared as `adjMatrix_boxProd_mulVec`, with the cube as its instance and ownership stated in the scope section.
- C01 — repaired: `exists_staggeredPathHamiltonian_mulVec_eq_smul` states `∃ v ≠ 0, H *ᵥ v = m • v`.
- C02 — repaired: `openCubeAdj N = (openCubeGraph N).adjMatrix ℝ` with the Tau Ceti instance; the general lemma applies to it without conversion (elaborated).
- C03 — repaired: the contracts have "From GraphSpectra" (§1.1, §2.6), "From Tau Ceti" and "From Mathlib".
- C04 — repaired: `coloringSign R c` and 1.1 are over any `NonAssocRing R`; `ℝ` enters at 1.2.
- C05 — repaired: "this reading plays no part in the statements, where `m` is an arbitrary real".
- N01 — repaired: `dotProduct_self_eq_zero`, without namespace.
- N02 — repaired: the Check of 1.1 names the colouring `x ↦ (x odd)` and the value on `P₂`.
- N03 — partly repaired: §II, eq. (2.3b), pp. 396–397 are now given, but could not be checked (question above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 `coloringSign_mul_adjMatrix` over `R` | `P₂`, `c = (false, true)`, `R = ℤ`; `R = ZMod 2`; zero ring | `SA = [[0,1],[−1,0]]`, `−AS = [[0,1],[−1,0]]`; `S = 1`, `A = −A`; `0 = 0`. Entry: `s_i·1` vs `−(1·s_j)`, `s_i = −s_j` | true in any `NonAssocRing` | none |
| 1.1 Check (parity colouring) | `P₂`; Mathlib's bicolouring | entries `(−1)^0 = 1`, `(−1)^1 = −1`; bicolouring `true` on even gives `−1, 1` | true | none |
| 1.3 `exists_staggeredPathHamiltonian_mulVec_eq_smul` | `N = 1`; `N = 3`, `t = m = 1`; `N = 2`, `t = 1`, `m = 0` | `H = (m)`, `v = (1)`; `v = (1,0,−1)`: `Sv = v`, `Av = 0`, `Hv = v`; eigenvalues `±1 ≠ 0`, so oddness is needed | true | N01 |
| 2.1 `adjMatrix_boxProd_mulVec` | `K₂ □ K₂ = C₄`, `u = w = (1,1)`; `u = (1,−1)`, `w = (1,1)`; `u = 0`; empty `V` | `A·1 = 2·1`, `a + b = 2`; at `(0,0)`: `−1 + 1 = 0`, `(a+b)·1 = 0`; `0 = 0`; no entries | true | none |
| 2.1 `openCubeAdj_mulVec_cubeSinVec` from the lemma | the lemma twice with `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` | the result has the type `openCubeAdj N *ᵥ cubeSinVec N i j k = _` by definitional unfolding (elaborated) | follows; instances agree | none |
| `openCubeAdj` | definition at this head | uses `SimpleGraph.instDecidableRelBoxProd` through instance search, no classical instance | as the README says | none |
| 1.3 source, Kapusta–Gale | chapter 10, publisher's open-access file | §10.3 *Fermions*, eq. (10.35) on printed p. 204: mass term `m (−1)^s`, `s = (x₁+x₂+x₃)/a`, attributed there to Kogut–Susskind (1975) | locator correct | none |

The rows of the previous review for the untouched statements (1.2, 2.2, 3.1, 3.2) stand as in the previous review, of `2d6e850`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GraphSpectra §1.1 | yes, on main (*Sign conjugation*, in 1.1) | yes: `S L S = Q` for `c : G.Coloring Bool`; Tau Ceti's declaration takes any `NonAssocRing` | `TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.lean` |
| Exact supplier contracts (1.3, 2.1) | GraphSpectra §2.6 | yes, on main (*Paths*, `adjSpectrum_pathGraph`) | yes: spectrum `2cos(πj/(n+1))`; the eigenvectors are Tau Ceti's `pathSinVec` | none |
| Scope and ownership | GraphSpectra 2.6; CharacteristicPolynomialsAndStarComplements Layer 3 | yes, both on main | yes: both use the Kronecker formula as a route step and place the spectrum of `G □ H` beyond themselves | C02 |

- Source locators checked against the text: 1 new (Kapusta–Gale §10.3, eq. (10.35), p. 204, in the publisher's open-access chapter); Brouwer–Haemers §1.4.6 stands from the previous review; 2 not readable (below).
- Library declarations opened at the pin: `SimpleGraph.signDiagonal_mul_lapMatrix_mul_signDiagonal` (takes `[NonAssocRing R]`), `SimpleGraph.instDecidableRelBoxProd`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`, `dotProduct_self_eq_zero` (root namespace), `Real.cos_pi_div_five`.
- Cross-roadmap citations resolved: 3 (table). `TightBindingAlphaModel` (open) cites §1.2 and the path definitions of this roadmap, which the change does not touch.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 13 `sorry` warnings, nothing else. Elaborated types compared with the README: all agree; `coloringSign` keeps only `[DecidableEq V]` of the section binders, which is all its type needs.
- One-tactic probe on the changed statements: `coloringSign_mul_adjMatrix`, `exists_staggeredPathHamiltonian_mulVec_eq_smul` and `adjMatrix_boxProd_mulVec` do not close by one `simp`.
- Duplication: no adjacency-matrix statement for `□` in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, states the product eigenvector lemma. The pull request changes nothing outside the folder.

Overlap check: read OpenTightBindingChain, TightBindingCoherenceConstant, WeisfeilerLemanAndFractionalIsomorphism, TightBindingAlphaModel, ExpanderWalksAndCodes (by search), GraphSpectra, PeriodicNonnegativeMatrices, SpectralGraphBounds, and SpectralQuantumWalks; nothing shared. The Kronecker-sum identity for `A_{G □ H}` is planned by SpectralQuantumWalks Layer 5 and is only a route step here; the eigenvector statement of 2.1 is owned here (C02).

Source independence: changed passages only; 3 passages compared with 1 source (Kapusta–Gale §10.3), none shared; largest share Brouwer–Haemers, 4 of 8 locators; contents not compared again (the change adds, removes and reorders no layer). Kogut–Susskind (1975) and Susskind (1977) could not be read.

Research link: the Hamiltonian `m S − t A_G` is the staggered mass term of the lattice fermions of Kogut–Susskind (1975) on a finite bipartite graph, and the symmetry used is that of Brouwer–Haemers (2012) §1.3.6 and Proposition 3.4.1. Rests on the README for the first (confirmed by Kapusta–Gale eq. (10.35)) and on the text read for the second.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975), §II, eq. (2.3b), pp. 396–397: paywalled at the publisher, no legal copy found; the equation number, the pages and the notation `(−1)^r` were not checked.
- Susskind, Phys. Rev. D 16 (1977), 3031–3039: paywalled at the publisher, no legal copy found; not checked.
- The printed pages "p. 9" and "p. 10" of Brouwer–Haemers §1.4.4 and §1.4.6, as in the previous review: the copy read is the authors' manuscript.

## Source issues

- none

## For the human reviewers

- Scope: the gap bound for `m S − t A_G`, its attainment on odd paths and the value `3φ` are cited to no refereed source; README 1.3 calls the odd-path statement "the computation above", and the three physics sources are cited for the mass term only.
- Scope: the only named consumer, `TightBindingAlphaModel`, is an open pull request by the same author; no roadmap on main uses these statements.
- Not tested: Kogut–Susskind (1975) and Susskind (1977) could not be read, so the wording and the locators of README 1.3 were not compared with them.
- Scope: `SpectralQuantumWalks` (open, draft) plans the Kronecker-sum form of `A_{G □ H}` in its Layer 5; this roadmap now owns the eigenvector lemma for `G □ H` (README 2.1 and line 78). Which roadmap should hold product statements is yours to decide.
