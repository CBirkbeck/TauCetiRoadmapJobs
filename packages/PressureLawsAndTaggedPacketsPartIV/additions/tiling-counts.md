### 0.12 counting by a tiling

Throughout this subsection E is a normed additive commutative group with its Borel σ-algebra and a translation-invariant measure vol, G an index set, x:G→E a family of points, and T⊆E a measurable set, contained in the closed ball of radius ρ about 0, such that every y∈E lies in x_g+T for exactly one g∈G. Counts are natural cardinals, and vol(B) is the outer measure of an arbitrary B⊆E.

**Packing and covering by a tile.** Prove `SieveLattice.card_mul_measure_le_of_tiling` and `SieveLattice.measure_le_card_mul_of_tiling`: for every finite s⊆G and every B⊆E,

- #s·vol(T)≤vol(B) when the closed ball of radius ρ about x_g lies in B for every g∈s;
- vol(B)≤#s·vol(T) when every g∈G with x_g within distance ρ of some point of B lies in s.

*Proof sketch.* The translates x_g+T, g∈s, are measurable of measure vol(T). They are pairwise disjoint, since a common point y would give two indices g with y−x_g∈T, and x_g+T lies in the closed ball of radius ρ about x_g, hence in B; additivity gives the first bound. A point y∈B lies in x_g+T for some g, so ‖y−x_g‖≤ρ and g∈s; hence B lies in the union of the x_g+T over s, and subadditivity gives the second.

**Lattice tiles.** Let E be a real normed space of finite dimension with an additive Haar measure vol, and L⊆E a discrete full ℤ-lattice. If T is a measurable set, contained in the closed ball of radius ρ about 0, whose translates γ+T, γ∈L, partition E, then vol(T) is the covolume of L, and the packing and covering bounds hold with x_γ=γ. For a ℤ-basis (b_j) of L the half-open parallelepiped T=Σ_j[0,1)·b_j qualifies, with ρ=Σ_j‖b_j‖.

*Proof sketch.* T is a fundamental domain of L, so its measure is the covolume (Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain`). The parallelepiped is Mathlib's `ZSpan.fundamentalDomain`, a fundamental domain by `ZSpan.isAddFundamentalDomain`, and a point Σ_j t_jb_j with every t_j∈[0,1) has norm at most Σ_j‖b_j‖.

**Checks.**

- L=ℤ in ℝ, T=[0,1), ρ=1 and B=[0,N] for an integer N≥2. The integers whose closed ball of radius 1 lies in B are 1,…,N−1, and N−1≤N; the integers within 1 of B are −1,…,N+1, and N≤N+3. Counting all N+1 integers of B in the first bound would give N+1≤N: the ball condition is needed, because the tile N+[0,1) leaves B.
- The basis (1,0),(1,1) of ℤ² gives a parallelepiped of area |det|=1, the covolume, as the unit square does; its radius is 1+√2 for the Euclidean norm.
- T=[0,2) along ℤ is no tiling, every point lying in two translates. With ρ=2 and B=[0,7], the integers whose closed ball of radius 2 lies in B are 2,…,5, and the first bound would read 4·2≤7: the uniqueness of g is needed.

*Needs:* Mathlib `MeasureTheory.Measure.IsAddLeftInvariant`, `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_biUnion_finset_le`, `ZLattice.covolume_eq_measure_fundamentalDomain`, `ZSpan.fundamentalDomain` and `ZSpan.isAddFundamentalDomain`.
