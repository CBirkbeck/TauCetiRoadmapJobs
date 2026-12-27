Triage (claude) of REPORT-SpinRepresentations~1 at b46c5ee
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RepresentationTheory/SpinRepresentations/README.md`,
Layer 8, paragraph "Numbering and orientation" (README lines 972–981; unchanged between the
reporter's `cf02d2453518` and main). It fixes `CartanMatrix.D 4` as the Cartan matrix, lists the
Bourbaki simple roots `α₁=e₁−e₂`, `α₂=e₂−e₃`, `α₃=e₃−e₄`, `α₄=e₃+e₄` as its numbering, and says
that the native `TauCeti.trialityPermD4 : Equiv.Perm (Fin 4)` is zero-based `0→2→3→0`, fixing 1,
"so one-based `1→3→4→1`". The zero-based cycle is the one-based cycle minus one, so the paragraph
takes index i of `CartanMatrix.D 4` to carry Bourbaki's `α_{i+1}`.

**What I checked myself, in the pinned libraries.**

1. Mathlib, `Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`, `CartanMatrix.D`: the off-diagonal
   entry is −1 exactly when one index is 2 and the other is below 2, or the indices are consecutive
   and both at least 2. For n = 4 the node 2 is joined to 0, 1 and 3 and there is no other edge:
   the branch node is index 2 and the three outer nodes are 0, 1, 3. The docstring says that rows
   and columns have the opposite ordering to Bourbaki. In Bourbaki's D₄ the branch node is `α₂`
   (one-based 2, which would be zero-based 1), so the roadmap's implicit "index i is `α_{i+1}`"
   is false for this matrix.
2. Tau Ceti at the pin (`f98bd9c`), `TauCeti/LinearAlgebra/RootSystem/DiagramPermutations/Basic.lean`:
   `trialityPermD4 := Equiv.swap 3 0 * Equiv.swap 3 1`. By hand: 0 ↦ 3 (the right factor fixes 0,
   the left sends it to 3), 3 ↦ 1, 1 ↦ 0, and 2 is fixed. So the permutation is `0→3→1→0`, fixing 2,
   not `0→2→3→0` fixing 1. Its docstring says the same and gives the Bourbaki reading
   `α₁ ↦ α₃ ↦ α₄ ↦ α₁`.
3. The roadmap's cycle is not even a symmetry of the matrix it names: `0→2→3→0` sends the branch
   node 2 (three neighbours) to node 3 (one neighbour), so
   `(CartanMatrix.D 4).submatrix σ σ = CartanMatrix.D 4` fails for it. The hypothesis `hσ` that
   §8.1 feeds to `TauCeti.serreDiagramAut ℂ (CartanMatrix.D 4) hσ` exists only for the true cycle
   (`TauCeti.submatrix_cartanMatrix_D4_trialityPermD4`, pinned, in
   `TauCeti/LinearAlgebra/RootSystem/DiagramPermutations/SimplyLaced.lean`; the same file's private
   lemma states that every diagram symmetry of Dₙ, n ≥ 4, fixes node 2).
4. The simple roots in the numbering of `CartanMatrix.D`, pinned in
   `TauCeti/LinearAlgebra/RootSystem/ClassicalTypeD/Basic.lean`: `typeDSimpleRoot_zero` gives, at
   index 0, the sum of the last two coordinate vectors, and `typeDSimpleRoot_of_pos` gives, at
   index i > 0, `e_{n−1−i} − e_{n−i}` (zero-based coordinates). For n = 4, in one-based coordinates:
   index 0 is `e₃+e₄ = α₄`, index 1 is `e₃−e₄ = α₃`, index 2 is `e₂−e₃ = α₂`, index 3 is
   `e₁−e₂ = α₁`. So index i carries `α_{4−i}`. The Clifford representatives agree:
   `TauCeti.SpinPolarizationData.typeDSimpleRootBivector b hn i` is defined as the Bourbaki-numbered
   representative at `i.rev` (`TauCeti/RepresentationTheory/Spin/Polarization/TypeD/RootBivectors.lean`).
5. With index i ↔ `α_{4−i}`, the true cycle `0→3→1→0` reads `α₄→α₁→α₃→α₄`, that is one-based
   `1→3→4→1`. So the roadmap's one-based cycle is right; only the zero-based reading and the fixed
   node are wrong, and the word "so" joining them rests on the false identification.
6. The weight sentence survives in Bourbaki labels: an automorphism sending the generators of node
   i to those of node σ(i) pulls `L(ω_j)` back to `L(ω_{σ⁻¹(j)})`; with σ = `1→3→4→1` this is
   `ω₁→ω₄→ω₃→ω₁`, as the README says. It is a statement about Bourbaki labels, not about indices
   of `Fin 4`.

**A complication, recorded so the corrector is not misled.** The pinned docstring of
`TauCeti.SpinPolarizationData.typeDTrialityAut`
(`TauCeti/RepresentationTheory/Spin/Polarization/TypeD/Serre/Equiv.lean`) still describes the
permutation as cycling `0 → 2 → 3 → 0` and fixing the central node 1. That docstring contradicts the
definition it cites and the Cartan matrix; the roadmap's wording matches it. The definition and the
proved lemma `submatrix_cartanMatrix_D4_trialityPermD4` decide, not the docstring.

**Taken from the reporter.** Nothing beyond the pointer: every fact above was read in the pinned
sources, which already have the definitions the report names (no declaration newer than the pin
was needed). The reporter's statement that the library keeps Mathlib's order "by decision of the
project" is not something I can verify and the verdict does not use it: the roadmap itself names
`CartanMatrix.D 4` and the native `trialityPermD4`, so their actual numbering binds it. The
reporter's other two claims (on `CFSGStatement` and `RepresentationTheory/RootSystems`) belong to
other jobs and are not judged here.

**Not a convention choice.** The roadmap may print Bourbaki labels, but it may not assert a
zero-based cycle of a named native permutation that the permutation does not have, nor attach
Bourbaki's order to the rows of a matrix whose rows are in the reverse order.

## Correction

Layer 8, paragraph "Numbering and orientation" of
`TauCetiRoadmap/RepresentationTheory/SpinRepresentations/README.md` should say:

- The Cartan matrix is `CartanMatrix.D 4`, whose numbering is the reverse of Bourbaki's: index i of
  `Fin 4` carries Bourbaki's `α_{4−i}`. Explicitly, indices 0, 1, 2, 3 carry `α₄=e₃+e₄`,
  `α₃=e₃−e₄`, `α₂=e₂−e₃`, `α₁=e₁−e₂`; the branch node is index 2 and the outer nodes are 0, 1, 3.
- The native `σ=TauCeti.trialityPermD4` is zero-based `0→3→1→0`, fixing 2; on Bourbaki labels
  this is `1→3→4→1`, fixing 2 (the Bourbaki cycle is unchanged).
- The fundamental weights `ω₁,…,ω₄` and the half-spin assignments (S⁺ with `ω₄`, S⁻ with `ω₃`) are
  in Bourbaki labels, with `ω_k` dual to the coroot at index 4−k; the pulled-back action
  `ω₁→ω₄→ω₃→ω₁` stands as written. The reference to RootSystems §4.3 for the bases should say
  that in type D the index of label k is n−k, not k−1 (the RootSystems statement itself is the
  subject of a separate report).

Items of the same layer that depend on this numbering and should be reworded with it, without
changing their mathematics:

- §8.1, the Clifford formulas (chain elements `C_i A_(i+1)`, `C_(i+1) A_i` for i=1,2,3, fork
  elements `C₃ C₄`, `A₄ A₃`, coroots `H_i−H_(i+1)`, `H₃+H₄`): these are indexed by Bourbaki labels.
  The sentence calling them "the native numbered bivector representatives" and the API bullet
  "send each numbered `H_i`, `E_i`, `F_i` to ... the Clifford elements displayed above" should say
  that the Serre generator of index i of `CartanMatrix.D 4` goes to the displayed element of
  Bourbaki label 4−i (index 0 to the fork element `C₃ C₄`, index 1 to `C₃ A₄`, index 2 to
  `C₂ A₃`, index 3 to `C₁ A₂`), as `typeDSimpleRootBivector` does.
- §8.1, group stage: "the root conjugation equations have simple roots equal to the rows of
  `CartanMatrix.D 4`" is right once the rows are read in the matrix's own order; the generators
  `x_i`, `n_i`, `h_i` should be stated as indexed by `Fin 4` in that order.

No target is removed and no statement's mathematical content changes; only the index dictionary
between `Fin 4` and Bourbaki's labels, and the zero-based description of σ, are corrected.
