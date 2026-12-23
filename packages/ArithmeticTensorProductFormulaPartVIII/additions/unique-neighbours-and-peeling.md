### 2.1 Unique neighbours and peeling

A *left-regular bipartite multigraph* with left vertices [n], right vertices [m] and left degree r is a map E : [n] × [r] → [m]: the edge (i, ℓ) goes from the left vertex i to the right vertex E(i, ℓ), and parallel edges are allowed. It is the multidigraph of Layer 1 on [n] ⊔ [m] with one edge from i to E(i, ℓ) for each pair (i, ℓ); m may differ from n. For S ⊆ [n], N(S) = E(S × [r]) is the set of distinct out-neighbours of S (`leftNeighbours`). The multigraph has *expansion A up to size K*, for K ∈ ℕ and a real number A (`IsLeftExpander`), if |N(S)| ≥ A·|S| for every S ⊆ [n] with |S| ≤ K. When m = n this is the bipartite vertex expansion of this layer: the multidigraph of E on [n] ⊔ [n], with left part [n], is a bipartite vertex expander with the parameters K and A if and only if E has expansion A up to size K. That definition asks for two parts of equal size, so the expansion is defined here for every m.

For S ⊆ [n], a right vertex is a *unique neighbour* of S if exactly one edge of S × [r] ends at it, and S′ (`nonuniqueCore`) is the set of vertices of S none of whose edges ends at a unique neighbour of S. Put S_0 = S and S_(j+1) = (S_j)′.

- (1) For every S, |N(S)| + |N(S′)| ≤ r·|S|. If the multigraph has expansion A up to size K and |S| ≤ K, then A·|S′| ≤ (r − A)·|S| (`card_nonuniqueCore_le`).
- (2) *Peeling.* If the multigraph has expansion A up to size K with A > 0 and A ≥ 2r/3, and |S| ≤ K, then S_j = ∅ for j = ⌊log₂|S|⌋ + 1 (`iterate_nonuniqueCore_eq_empty`). For any S with S_J = ∅ for some J, choose for every j and every vertex of S_j ∖ S_(j+1) one of its edges ending at a unique neighbour of S_j; then distinct vertices of S have chosen edges with distinct right ends (`injOn_of_peel`). So the chosen edges form a matching that saturates S.

Route. (1) Every right vertex of N(S) receives at least one edge of S × [r], and every right vertex of N(S′) at least two: one from S′, and it is not a unique neighbour of S. As N(S′) ⊆ N(S), the r·|S| edges of S × [r] number at least |N(S)| + |N(S′)|. Under expansion |N(S)| ≥ A·|S| and, as S′ ⊆ S, |N(S′)| ≥ A·|S′|; add the two. (2) For A > 0 and A ≥ 2r/3, (r − A)/A ≤ 1/2, and every S_j lies in S, so |S_j| ≤ 2^(−j)·|S| < 1 at j = ⌊log₂|S|⌋ + 1. The sets S_j decrease, so every vertex of S lies in exactly one difference S_j ∖ S_(j+1). A chosen edge of round j ends at a right vertex that receives exactly one edge of S_j × [r], namely itself; a chosen edge of a round j′ ≥ j starts in S_(j′) ⊆ S_j, so it ends elsewhere unless it is that edge.

*Needs:* Layer 1 (multidigraphs and outgoing neighbourhoods) and the bipartite vertex expansion of this layer.

Checks.

- For r = 2, A = 1 and S = {i} with both edges at one right vertex y: N(S) = {y}, y is no unique neighbour, S′ = S, and |N(S)| + |N(S′)| = 2 = r·|S|, so the bound of (1) is attained.
- Distinct out-neighbours, at m = n: for n = m = 2, r = 1 and E(0, 0) = E(1, 0) = 0, E has expansion 1 up to size 1, and the multidigraph of E with left part [2] is a bipartite vertex expander with K = 1 and A = 1 (every one-element set has one out-neighbour). With K = 2 both fail: the left part sends two edges but has the single out-neighbour 0, fewer than A·2 = 2. A count of out-neighbours with multiplicity, the multiset neighbourhood of Layer 1, would accept it.
- Peeling can stall at A = r/2: with r = 2 and two left vertices whose edges both go to the same two right vertices, the expansion with A = 1 holds up to size 2, every right vertex receives two edges, and S′ = S, so the sets S_j never shrink.
