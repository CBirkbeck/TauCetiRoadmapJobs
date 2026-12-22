### 1.8 Maps with stubs and discs with a boundary

Define, for a finite dart type `D` with decidable equality, a **map with stubs** `MapWithStubs D`:
a rotation `σ` and an involution `α` (`Equiv.Perm D`, with `α_involutive`), as in
`CombinatorialMap` (1.1) except that `α` may fix darts; its fixed points are the *stubs*. A map of
1.1 is a map with stubs without stubs (`CombinatorialMap.toMapWithStubs`). Define the face
permutation `facePerm = σ * α`, the triple `toPermutationTriple e` for a numbering `e : D ≃ Fin n`
(Tau Ceti's `PermutationTriple.ofTwo` of the transported `σ` and `α`, whose third component is
`(α σ)⁻¹`), and `IsConnected`, `eulerChar` and `genus` as those of the triple for the numbering
`Fintype.equivFin D`, as 1.2 does for maps; a map of 1.1 has the same triple, hence the same
connectedness, Euler characteristic and genus, read either way. Define `vertexCount`, `edgeCount`
(the two-element cycles of `α`), `faceCount` (the cycles of `φ = σ α`, fixed points included) and
`stubVertexCount`, the number `z` of cycles of `σ` made of stubs. Prove:

- `eulerChar_eq`: `eulerChar = V − E + F`, with `V`, `E` and `F` the vertex, edge and face counts.
  The involution `α` has `E` cycles of length two and one fixed point for each of the `s` stubs, so
  `D` has `2E + s` darts, and `σinf = (α σ)⁻¹` has as many cycles as `φ`, since `α σ = α φ α⁻¹`
  (`TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr`); the
  triple's Euler characteristic is therefore `V + (E + s) + F − (2E + s)`. The statements that 1.2
  takes from Tau Ceti hold for every permutation triple, so a connected map with stubs has `χ ≤ 2`,
  `χ` even and `χ = 2 − 2 · genus` (`TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`,
  `TauCeti.PermutationTriple.even_eulerChar`,
  `TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus`).
- **the stub deletion** (`IsStubDeletion`, `stubDeletion_spec`): the map `M°` of 1.1 on the darts
  that are not stubs whose edge involution is the restriction of `α` and whose rotation sends a dart
  `d` to the first of `σ d, σ² d, …` that is not a stub. The clauses of `stubDeletion_spec`:
  - `M°` exists and is unique;
  - the face permutation of `M°` sends a dart `d` to the first of `φ d, φ² d, …` that is not a
    stub;
  - `χ(M) = χ(M°) + 2z`;
  - a connected map with stubs either has no edge (`α = 1`) and one vertex, or has `z = 0` and a
    connected stub deletion with `χ(M°) = χ(M)`.
- `eulerChar_eq_two_iff`: a connected map with stubs has `χ = 2` iff it has no edge or its stub
  deletion is planar (1.2).
- **discs with a boundary** (`IsDiscWithBoundary`): for `b ≥ 1` and darts `t₀, …, t_(b−1)`, the
  pair `(M, t)` is a *disc with boundary* `t` when the `tᵢ` are distinct stubs, `M` is connected with
  `χ = 2`, and for every `i` the first `tⱼ` among `φ(tᵢ), φ²(tᵢ), …` is `t_(i+1)`, indices read
  modulo `b`. This notion is for maps with stubs; the disks of 3.5 are planar maps without stubs
  with a distinguished outer face.

Route. At a stub `s`, `φ s = σ (α s) = σ s`. For a dart `d` that is not a stub, `α d` is not a
stub either, and `φ d = σ (α d)`; so the darts `φ d, φ² d, …` up to the first that is not a stub are
`σ (α d), σ² (α d), …`, and that dart is the image of `α d` under the rotation of `M°`: this is the
face clause. Hence the cycles of `φ` through a dart that is not a stub meet the darts of `M°` in its
faces, and every other cycle of `φ` consists of stubs, on which `φ = σ`, so it is one of the `z`
cycles of `σ` made of stubs; the cycles of `σ` with a dart that is not a stub are the vertices of
`M°`, and the edges agree. So `χ(M) = χ(M°) + 2z` by `eulerChar_eq` and 1.2. A cycle of `σ` made of
stubs is closed under `σ` and `α`, so in a connected map it is all of `D`: then `α = 1`, `V = F = 1`
and `χ = 2`. Otherwise `z = 0`, `M°` has a dart, and the darts that are not stubs met along a word in
`σ` and `α` follow one another, two consecutive ones being equal, exchanged by `α` or on one cycle of
`σ`; so `M°` is connected, and `χ(M°) = χ(M)`. `eulerChar_eq_two_iff` follows: with no edge `χ = 2`,
and otherwise `χ = 2` says that the connected map `M°` is planar. (Proved here.)

**Checks.**

- *One vertex with four stubs* (`σ` a 4-cycle, `α = 1`): `V = 1`, `E = 0`, `F = 1`, `z = 1` and
  `χ = 2`. Its stub deletion is the map on no dart, with `χ = 0 = 2 − 2z`. Since `φ = σ`, it is a
  disc with boundary every nonempty list of its darts in the cyclic order of `σ`. The triple counts
  the four fixed points of `α` as cycles and subtracts them again in the degree, `1 + 4 + 1 − 4 = 2`;
  counting them as edges instead would give `1 − 4 + 1 = −2`.
- *A loop with two stubs.* On `Fin 4` with `σ = (0 1 2 3)` and `α = (0 1)`, the darts `2` and `3`
  are stubs, `φ = (0 2 3)` with `1` fixed, and `χ = 1 − 1 + 2 = 2`, `z = 0`. The stub deletion on
  `{0, 1}` has rotation `0 ↦ 1` and `1 ↦ 0` (from `1` the rotation passes the stubs `2`, `3`), so it
  is the loop of the Conventions, with `χ = 1 − 1 + 2 = 2`; its face permutation is the identity,
  as the face clause gives: from `0`, `φ` passes `2` and `3` and returns to `0`.
- *The order of the boundary.* On `{0, 1, 2}` with `σ = (0 1 2)` and `α = 1`, `φ = σ`: `(M, (0, 1, 2))`
  is a disc with boundary, and `(M, (0, 2, 1))` is not, since after `0` the first boundary dart along
  `φ` is `1`, not `2`. For `b = 1` the order condition holds for every stub.
- On 3,000 random maps with stubs on at most nine darts, the face clause and `χ(M) = χ(M°) + 2z` hold
  for all, and the dichotomy, `χ ≤ 2`, the parity and `eulerChar_eq_two_iff` for every connected one
  (computed).

*Needs:* 1.1, 1.2; Tau Ceti (BelyiMaps 0.1) `TauCeti.PermutationTriple.ofTwo`; Tau Ceti (BelyiMaps
0.5) `TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`,
`Equiv.orbitCount_permCongr`; Tau Ceti (BelyiMaps 0.6) `TauCeti.PermutationTriple.eulerChar`,
`TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`, `TauCeti.PermutationTriple.even_eulerChar`,
`TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus`; Mathlib `Equiv.Perm.SameCycle.setoid`,
`Fintype.equivFin`.
