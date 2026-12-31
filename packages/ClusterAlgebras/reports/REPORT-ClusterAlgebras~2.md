Triage (claude) of REPORT-ClusterAlgebras~2 at 75f7340
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is present on main in
`TauCetiRoadmap/ClusterAlgebras/README.md` §3.2 (Matrix and coefficient transport): "Prove
`latticeToFZ_fzToLattice` (`latticeToFZ∘fzToLattice=id`)". The README of the folder is unchanged
between the commit the reporter read (`2b96d95ec8d2`) and main; only `PROGRESS.md` and
`STATUS.md` differ. In the same section:

- `latticeToFZ(s)` is the extended matrix `B̃_ik=ε_ki`, taken "with the symmetrizer below",
  `s_k=L/d_k`, `L=lcm(d_k:k∈I_uf)`, as "the matrix of binary exchange data (§1.4)".
- `fzToLattice` is constructed "for an extended matrix `B̃` with symmetrizer `(s_k)`", with
  `d_k=L/s_k`, `L=lcm(s_k)`.

By §1.1 an exchange matrix is "`B` with a symmetrizer as data", and
`TauCetiRoadmap/ClusterAlgebras/Suggested.lean` pins `ExchangeMatrix` as a structure with a
`symmetrizer` field. So the domain of `fzToLattice` and the codomain of `latticeToFZ` are both
matrices with a chosen symmetrizer, and the unqualified `=id` is an equality of that data,
symmetrizer included. Nothing in §3.2 restricts it to the matrix component or to primitive
symmetrizers. `Suggested.lean` pins no round-trip statement, so only the README (and the
restatement in `STATUS.md`) is affected.

**Checked by hand: the matrix returns, the symmetrizer is divided by its gcd.** Let `K` be
nonempty, `(s_k)` positive, `L=lcm(s_k)`, `g=gcd(s_k)`.

- Matrix. `fzToLattice` sets `{e_k,e_i}=B̃_ik/d_i`, so `latticeToFZ` returns
  `ε_ki={e_k,e_i}d_i=B̃_ik`: the matrix is recovered with no hypothesis.
- Symmetrizer. For a prime `p` write `v=v_p`, `M=max_k v(s_k)`, `m=min_k v(s_k)`. Then
  `v(L)=M`, `v(d_k)=M−v(s_k)`, so `v(lcm(d_k))=M−m` and the returned symmetrizer
  `s'_k=lcm(d_j)/d_k` has `v(s'_k)=(M−m)−(M−v(s_k))=v(s_k)−m`. Hence `s'_k=s_k/g`.
- So the round trip is the identity on the pair (matrix, symmetrizer) exactly when `K` is
  empty or `g=1`. This agrees with the section's own statement that the mutable weights of
  `fzToLattice` have gcd one: the construction only sees `s` up to a common factor.

**Counterexamples checked by hand.** The reporter's: the `1×1` zero matrix with symmetrizer
`2` gives `L=2`, `d=1`, `lcm(d)=1`, returned symmetrizer `1≠2`. A second one with a nonzero
matrix: `B=((0,2),(−2,0))` with symmetrizer `(2,2)` (valid: `2·2=−(2·(−2))`) gives `L=2`,
`d=(1,1)`, returned symmetrizer `(1,1)`. The roadmap's own check (`B=((0,1),(−2,0))`,
symmetrizer `(2,1)`, weights `(1,2)`) has `g=1` and returns `(2,1)`, so it does not detect the
defect.

**Declarations read (newer than the pin, read as data in the merged commit `8b92b39` of
TauCeti pull request 76479; the pinned Tau Ceti has no `fzToLattice`).** In
`TauCeti/Algebra/Cluster/AdaptedBasis/OfExchangeMatrix.lean`:

- `TauCeti.ExchangeMatrix.latticeToFZ_fzToLattice_matrix`:
  `B.fzToLattice.latticeToFZ.matrix i (B.unfrozenIndexEquiv k) = B.matrix i k`, no hypothesis.
- `TauCeti.ExchangeMatrix.latticeToFZ_fzToLattice_symmetrizer`:
  `B.fzToLattice.latticeToFZ.symmetrizer (B.unfrozenIndexEquiv k) = B.symmetrizer k / Finset.univ.gcd B.symmetrizer`.
- `TauCeti.ExchangeMatrix.latticeToFZ_fzToLattice_eq_reindex_iff`:
  `B.fzToLattice.latticeToFZ = reindex (.refl I) B.unfrozenIndexEquiv _ B ↔ IsEmpty K ∨ Finset.univ.gcd B.symmetrizer = 1`.

In `TauCeti/Examples/Algebra/Cluster/OfExchangeMatrix.lean`,
`TauCeti.Examples.zeroExchangeMatrix_latticeToFZ_symmetrizer` states that the `1×1` zero
matrix with symmetrizer `2` has returned symmetrizer `1`. These statements match the hand
computation above; I did not elaborate them (they are not in the pinned library), and the
verdict rests on the computation, not on the names.

**Scope of the damage.** Later uses of the transport (§3.3–§3.5, §5.1, and the tropical
identity `G_tᵀD_sC_t=D_s` with `d_i=L/s_i`) use the recovered matrix and the weights
`L/s_i`; none of them uses recovery of a non-primitive symmetrizer, and `G_tᵀD_sC_t=D_s` is
homogeneous in `D_s`. No other item needs to change.

## Correction

`TauCetiRoadmap/ClusterAlgebras/README.md`, Layer 3, §3.2: replace the single claim
"Prove `latticeToFZ_fzToLattice` (`latticeToFZ∘fzToLattice=id`)" by three statements about
`latticeToFZ(fzToLattice(B̃,s))`, up to the identification of `K` with the unfrozen indices of
the free model:

1. its extended matrix is `B̃`, for every symmetrizer `s` (`latticeToFZ_fzToLattice_matrix`);
2. for nonempty `K` its symmetrizer is `s_k/gcd(s_j:j∈K)`
   (`latticeToFZ_fzToLattice_symmetrizer`);
3. it equals `(B̃,s)` as an exchange matrix with symmetrizer if and only if `K` is empty or
   `gcd(s_k)=1` (`latticeToFZ_fzToLattice_eq_reindex_iff`); in particular the round trip is
   the identity on matrices with primitive symmetrizer.

A check should be added beside the existing ones in §3.2: the `1×1` zero matrix with
symmetrizer `2` returns symmetrizer `1` (or `((0,2),(−2,0))` with `(2,2)` returns `(1,1)`).

`TauCetiRoadmap/ClusterAlgebras/STATUS.md`, the item "Finishing the matrix comparison
(§3.2)", repeats "prove `latticeToFZ ∘ fzToLattice = id`" and should be restated the same way
when the coverage is next regenerated.

`TauCetiRoadmap/ClusterAlgebras/Suggested.lean` needs no change.
