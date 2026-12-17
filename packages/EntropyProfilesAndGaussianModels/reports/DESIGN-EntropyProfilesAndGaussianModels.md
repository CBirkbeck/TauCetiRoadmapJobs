# DESIGN-EntropyProfilesAndGaussianModels

## What the design covers

The design is in `packages/EntropyProfilesAndGaussianModels/design/README.md`, with the same plan as data in `design/plan.json`. It has 10 layers, 47 targets, 68 tests and 2 gaps. The plan validator (`validate_plan`) reports no problem, and `design_summary` gives "design of EntropyProfilesAndGaussianModels: 10 layers, 47 targets, 68 tests, 2 gaps (2 for suppliers)".

- Layer 1, sample space (1.1–1.3): coordinate alphabets, Ω, Ω_I and ext; partitions as Mathlib `Setoid`; the coordinate partitions π_I, π^I and supports; the joins of coordinate partitions (the filed key identity, for any J ⊆ I and for finite disjoint families).
- Layer 2, renamings (2.1–2.4): renamings on I, transport g·Y, the group 𝒢 and its local finiteness, the conjugacy of maps with supported kernels (filed §1(a)), and renamings from size-preserving permutations of coordinates.
- Layer 3, entropy of partitions (3.1–3.3): H_I as `TauCeti.labelEntropy` of the uniform law with the trace label; monotonicity and strictness; change of support, additivity and invariance (filed §1(b)).
- Layer 4, partition filtrations (4.1–4.7): paths and filtrations on I (filed §2), the operations F, zero, N_I, D_ξ, sums, transports and lifts for every real ϱ, supports, preservation, laws, block copies, copies and weighted copy sums (filed §2(a)–(e)).
- Layer 5, entropy profiles (5.1–5.6): h_x, q_x, μ^I_x, the profile pairing and distance, independence of the support, the norm and the Gram formula (filed §3).
- Layer 6, convolution along a chain (6.1–6.2): associativity of convolution under a distributive law, and on one chain with the split ((a + b)·z) ∗ y = (a·z) ∗ ((b·z) ∗ y).
- Layer 7, independent closed classes (7.1–7.4): closed classes over any commutative ring, independence, meets with powers, box sums with the general cross term, and graded systems (filed §5).
- Layer 8, column systems and axiom packages (8.1–8.7): column systems, row allocations and shift subgradients, CA, PD and GF, closure conditions, the diagonal bound and the relabelling bound (filed §4).
- Layer 9, integrated column rank (9.1–9.7): the column filtration, identity and one-row systems, the Lipschitz, homogeneity, raise and convexity laws, the box inequality, icr as a column functional, and convergence of ranks (filed §6).
- Layer 10, Gaussian chain law (10.1–10.4): γ_(p,q,r), Gaussian quadrant ranks, the consequences of the chain law, and identification of limits by orthants on ℝⁿ (filed §7).

The README publishes the table from the filed numbering (§1–§7, their parts and the filed Route of §2) to the design sections, under "Numbering used by the consumers". EntropyProfilesAndGaussianModelsPartII cites the filed numbers.

### Decisions beyond the triage brief

- **G1–G12 applied as follows.**
  - G1: lifts are defined and preserve filtrations for every real ϱ (4.2, 4.4). Nonnegativity is preserved above an explicit threshold: if x^I_t = π_I for t ≤ t₀, then L^I_ϱ x is nonnegative for ϱ ≥ −t₀.
  - G2: the Gram formula (5.6) holds for all filtrations on a common chain, with negative ξ allowed.
  - G3 and G4: closed classes (7.1) and the integrated column rank (9.1) are over any commutative ring. Only unit (9.6) needs a ℚ-algebra, and a witness over ℤ shows this is necessary.
  - G5: copies (4.7) go along any size-preserving injection ι : N → N. 2.4(b) extends ι on a finite set to a size-preserving permutation.
  - G6: the equality case of entropy under relabelling is the general lemma, placed in EntropyAndSourceCoding 1.1 (see Gaps).
  - G7: 10.4 is stated on ℝⁿ for every n, with the case n = 2 named.
  - G8: condition (ii), finitely many values, is kept in the definition and proved from (vi)–(vii) as an API lemma of 4.1.
  - G9: Δ is indexed by ℕ, with the axioms required at primes only (Mathlib `Nat.Prime`, 8.4).
  - G10: 7.3(b) is the general cross term.
  - G11: filed §4(c) is a remark in 8.4, with no target.
  - G12: restricted associativity is in Layer 6.
- **New complete routes.** The triage brief left these open or outlined. Each step is checked in the adversarial table.
  - *8.7, the relabelling bound, from CA alone.*
    - Rows are κ ⊔ ρ and C = [[1, 1, 0], [0, −v, E]], with column blocks x′ (identity, shifts β), x (identity, shifts β), and the unit columns e_j labelled x′_(c(j)) with shifts β_(c(j)).
    - triangular and diag give Σ β + f(S″) ≤ f(C), and mono gives f(s) ≤ f(S″).
    - The row operation p = [[1, 0], [v, 1]] gives C′ = pC = [[1, 1, 0], [v, 0, E]] and f(C) = f(C′).
    - C′ = X·q with X = s′ ⊕ ⊕_i T_i, where T_i is T(x_i, x′_i, 0) with both shifts raised by β_i. mono, add and raise give f(C′) ≤ f(s′) + Σ_i (f(T_i) + β_i).
    - Hence f(s) − f(s′) ≤ Σ_i f(T_i) ≤ Σ_i J(T_i).
  - *6.1, associativity under a distributive law.* If z_b ⊓ ⨆_a (x_a ⊓ y_(e−a)) = ⨆_a (z_b ⊓ x_a ⊓ y_(e−a)) for all b, e, then (x ∗ y) ∗ z = x ∗ (y ∗ z).
    - First, a levelwise ≤ through the levels N_c.
    - Then equal first moments, by ContinuousRankLatticesAndFiltrations 7.2(b).
    - Then equality, by ContinuousRankLatticesAndFiltrations 8.1(d).
  - *6.2.*
    - (a) The hypothesis of 6.1 holds when the values of x and y are pairwise comparable: the partial joins form a chain, which is directed, so ContinuousRankLatticesAndFiltrations 1.3(d) applies.
    - (b) ((a + b)·z) ∗ y = (a·z) ∗ ((b·z) ∗ y), with ContinuousRankLatticesAndFiltrationsPartII 4.2(d) and ContinuousRankLatticesAndFiltrations 7.2.
  - *7.3(c)*: associativity for steps in independent closed classes, from 6.1, 7.2 and directed joins.
  - *9.5*: the decreasing clause of the box inequality is complete, through 6.2(b).
  - *4.3*: for t ≤ 0 the intersection clause writes x_t as P ⊓ π^J with P supported on J, through the product decomposition and 1.3(a).
- **Generality widened.**
  - 1.3(a) holds for J ⊆ I, where the filed identity has J = I.
  - 2.2(d): a renaming on I fixes π_J and π^J for every J that contains I or is disjoint from it.
  - 3.3(d): invariance of H under renamings induced by permutations of coordinates.
  - 4.7: copies along any size-preserving injection, on any alphabet.
  - 10.4 holds on ℝⁿ.
- **Routes left as outlines.** The Conventions name three, each with the step that carries the difficulty:
  - the measure identity of 7.3(a), in its passage from finite-step filtrations to all filtrations;
  - the graded systems of 7.4;
  - the convergence of ranks of 9.7.

  Every other route is complete from Mathlib, Tau Ceti, the cited supplier sections and earlier sections.
- **Correction found.** A draft Check of 8.3 said that diag gives f(Id(x, β)) ≠ 0 for every β ≠ 0. That is false for β = (1, −1), where diag gives Σ_j β_j = 0. The Check now uses β = (1) and names that counterexample.
- **Notation.** Subscripts and superscripts that are sets are written in parentheses, π_({0}) and π^({0, 1}) (as for H_(I′) and L^({0, 1})_(−1)). The gate's tex check refuses braces.

## Adversarial pass

Each statement was tested on degenerate cases, a convention witness, generality in both directions, vacuity, the imported lemmas, duplication by object, self-consistency and its interfaces. "Binary alphabet" has every s(n) = 2. "Mixed alphabet" has coordinates (0, b) of size 2 and (1, b) of size 3. "Field system" is K² over a field K with every subspace distinguished and normalised rank (mass 1).

| Statement | Instances tried | Computed values | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 alphabets, Ω, Ω_I, ext | binary alphabet, I = {0, 1}; mixed alphabet; I = ∅ | #Ω_I = 4; s(0, b) = 2, s(1, b) = 3; #Ω_∅ = 1; ext needs the letter 0 at every coordinate, which s(n) ≥ 2 gives | holds | none |
| 1.2 coordinate partitions, supports | binary alphabet; the tail relation | π_({0}) ⊔ π_({1}) = π_∅ = ⊤, π^({0}) ⊓ π^({1}) = ⊥; the tail relation lies above every π^I and is supported on no finite I | holds; order convention: finer is smaller (Mathlib `Setoid`) | order isomorphism with partitions of Ω_I made explicit |
| 1.3 joins of coordinate partitions | binary alphabet: I = I′ = {0}, P = π_({0}), P′ = ⊤; P = ⊥ with J = I = {0}; J = ∅ | (b) without disjointness: left π^({0}), right π_({0}) ⊓ π^({0}) = ⊥. (a) without support: left π_({0}), right ⊥. J = ∅: P = ⊤ and both sides are π_I | holds; disjointness and support needed | (a) widened to J ⊆ I; (c) for finite families, empty family ⊥ |
| 2.1 renamings, transport | one coordinate of size 3, g = (0 1 2), Y with classes {0, 1}, {2} | g·Y = comap g⁻¹ Y has classes {1, 2}, {0}; comap along g has {0, 2}, {1}, and composes as a right action | holds; g⁻¹ forced for a left action | convention witness added |
| 2.2 the groups | binary alphabet on {0} and {0, 1}; the flip of every coordinate | orders 2 and 4! = 24; 𝒢 infinite; the flip moves every coordinate, so lies outside 𝒢 | holds | (d) widened to J ⊇ I or J disjoint from I |
| 2.3 conjugacy | I = {0, 1}, f = ω_0, f′ = ω_1; f constant against the indicator of one slice point | g = swap of the two coordinates; fibre counts (4) against (1, 3) | holds; counting hypothesis needed | none |
| 2.4 renamings from coordinate permutations | mixed alphabet, swap of (0, 0) and (1, 0); copies ι_c | sizes 2 and 3 differ, no map of Ω; ι_c preserves sizes | holds; size preservation needed | (b) extension of injections added for 4.7 (G5) |
| 3.1 entropy H_I | binary alphabet, I = {0}; size-3 coordinate, trace classes {0, 1}, {2} | H(I) = log 2, H_I(π^({0})) = 0; H_I(Y) = (2 log(3/2) + log 3)/3 = 0.6365 = entropy of (2/3, 1/3) | holds | none |
| 3.2 monotonicity, strictness | binary alphabet, I = {0, 1}: π_({0, 1}) < π_({0}); I = {0}: ⊥ < π_({0}) | 2 log 2 > log 2; H_I(⊥) = H_I(π_({0})) = log 2 with ⊥ not supported on {0} | holds; support needed for strictness | equality case cited from EntropyAndSourceCoding 1.1 (gap) |
| 3.3 support change, additivity, invariance | I = I′ = {0}, Y = Y′ = π_({0}); π^({0}) on {0} and {0, 1} | H(π_({0}) ⊓ π_({0})) = log 2, not 2 log 2; H_({0})(π^({0})) = 0 but H_({0, 1})(π^({0})) = log 2 | holds; disjointness and support needed | (d) added |
| 4.1 paths, filtrations | binary alphabet, I = {0}, path ⊥ (t ≤ −1), π_({1}) (−1 < t ≤ 0), ⊤ (t > 0) | (i)–(vi) hold; x^I_0 = π_({1}) ⊔ π_({0}) = ⊤ and ⊤ ⊓ π^({0}) = π^({0}) ≠ π_({1}) | (vii) independent of the rest; (ii) follows from (vi)–(vii) | G8 as API lemma |
| 4.2 operations | binary alphabet, I = {0}, N_I(⊤); lift at every real ϱ | N_I(⊤) = ⊥, π^({0}), ⊤; restricted levels π_({0}) (t ≤ −1), ⊤ (t > −1); restriction of L^I_ϱ x at t is x^I_(t−ϱ) by 1.3(a) | holds for every real ϱ | none |
| 4.3 supports | F(π_({0, 1})) on {0, 1} and on {0}; I = ∅ | filtration on {0, 1}; not on {0}, as π_({0, 1}) is not supported on {0}; on ∅ only zero | holds | intersection route completed |
| 4.4 preservation | L^I_(−1) zero, L^I_(−1) F(π_I), N_I(⊤) | L^I_(−1) zero = N_I(⊤), not nonnegative; L^I_(−1) F(π_I) = zero | holds for every ϱ; nonnegativity needs ϱ ≥ −t₀ | G1; threshold stated |
| 4.5 laws | x = F(π_({0})), x′ = F(π_({1})), ϱ = −1 | x + x′ = F(π_({0, 1})); L^({0, 1})_(−1) F(π_({0, 1})) = zero = L^({0})_(−1) x + L^({1})_(−1) x′; L^I_(−1), L^I_1 exchange zero and N_I(⊤) | holds | none |
| 4.6 block copies | all q_j = 1; mixed alphabet | pow_c(x) = Σ_j x_j; data with q_j > 1 exist (2.4(b)) | holds | none |
| 4.7 copies, weighted copy sums | ι_0 = ι_1 = id, w = (1/√2, 1/√2); mixed alphabet ι_c | T_W x = D_(1/√2) x, norm ‖x‖/√2; ι_c(0, 0) = (0, ⟨c, 0⟩) pairwise distinct | holds; joint injectivity needed | widened to any size-preserving injection (G5) |
| 5.1 entropy profile | binary alphabet, I = {0}, x = F(π_I) | h_x = log 2 (t ≤ 1), 0 after; q_x = 1 on (0, log 2]; μ^I_x = (log 2)·δ_1 | holds | none |
| 5.2 quantile | N_I(⊤) on I = {0}; Tau Ceti upper quantile | h = log 2 (t ≤ −1), 0 after, q = −1; q_x(h) = upper quantile of μ^I_x/H(I) at 1 − h/H(I) | holds | none |
| 5.3 pairing, distance | F(π_I), N_I(⊤) on I = {0} | ⟨F, F⟩ = log 2; ⟨F, N⟩ = −log 2; d² = log 2 + log 2 + 2 log 2 = 4 log 2 = ∫ (1 − (−1))² over (0, log 2] | holds | none |
| 5.4 independence of support | J = {0}, I = {0, 1}, x = F(π_J), x′ = N_J(⊤) | ⟨x, x′⟩_J = −log 2; over I the levels π_({0}), π_({1}) are incomparable and ⟨x, x′⟩_I = 0; ‖F(π_({0}))‖² = log 2 over both | common chain over both sets needed | witness added |
| 5.5 norm | 4.7 witness; one block with q_0 = 2 | ‖x‖/√2; ‖pow_c(x)‖² = 2·(1/2)·‖x‖² = ‖x‖² | holds | none |
| 5.6 Gram formula | I = {0, 1}, chain π_I < π_({0}) < ⊤, x = F(π_({0})), x′ = N_I(⊤); I = ∅ | e = (log 2, log 2), ξ = (0, 1), ξ′ = (−1, −1); ⟨x, x⟩ = 0 + log 2; ⟨x, x′⟩ = 0 − log 2 = −log 2, as in 5.3; r = 0 iff I = ∅ | holds with negative ξ | G2 |
| 6.1 associativity | three distinct lines ℓ₁, ℓ₂, ℓ₃ in the field system, x, y, z their indicators | x ∗ y = y ∗ z = const_1; shift_1(1_(ℓ₃)) ≠ shift_1(1_(ℓ₁)) at level 3/2; z_b ⊓ N_e(x, y) = ℓ₃, while the terms are ℓ₃ ⊓ ℓ₁ = ℓ₃ ⊓ ℓ₂ = 0 | holds; distributive hypothesis needed | new statement and route |
| 6.2 one chain | the three lines (ℓ₁, ℓ₂ incomparable); z = const_c | both sides of (b) are shift_((a+b)c)(y) | holds; comparability needed in (a) | (b) is G12 |
| 7.1 closed classes | Sub(·); the class generated by ∅; 𝒲 = 𝒲′ generated by ∅ | least class; independence at S = T = W reads mass = mass² | holds | over any commutative ring (G3) |
| 7.2 meets with powers | U = W, U = 0; field system, 𝒲 = 𝒲′ = all subspaces, S = U = ℓ | rank(S)·1 and 0; rank(ℓ ∩ ℓ) = 1/2 ≠ 1/4 = rank(ℓ)·rank(ℓ) | holds; independence needed | none |
| 7.3 box sums | z = z′ = const_c | ν translates by (c, c); d unchanged; cross term 2(m(y) − m(y′))·0 = 0 | holds | (b) general cross term (G10); (c) via 6.1 |
| 7.4 graded systems | n = 1 | gr_C(M) = M, gr = identity | holds; route outlined | none |
| 8.1 column systems | Id(x, β); T(x, x′, ϑ); no rows | Id admissible iff all labels satisfy Q; columns of T equal e_1 = (1); unit-column condition vacuous without rows | holds | none |
| 8.2 row allocations | v = (1 1); v = (2) | w = (λ, 1 − λ), E = negMulLog λ + negMulLog(1 − λ) ≤ log 2, equality at λ = 1/2; v = (2): w = (1), E = 1·log 2 + 0 = log 2 | holds | none |
| 8.3 column axioms | diag with β = (1) and with β = (1, −1); icr with F ≡ const_0 | f(Id(x, (1))) = 1, so f ≠ 0; f(Id(x, (1, −1))) = 0, so β ≠ 0 alone is not enough; icr satisfies CA | holds | Check corrected: it said every β ≠ 0 gives f ≠ 0 |
| 8.4 PD and GF | G(1, 0); pair at d = 0 | G(1, 0) = E max(Z, 0) = 1/√(2π) = 0.3989; J(T(x, x, ϑ)) = max(ϑ, 0), as 9.3 | holds | G9 (ℕ, primes only); G11 remark |
| 8.5 closure conditions | "filtration on {0}" under the swap of 0 and 1 | F(π_({0})) ↦ F(π_({1})) | not 𝒢-stable, so not a closure predicate | none |
| 8.6 no rows, diagonal bound | Id(x, β); (1 1) with shifts β_1, β_2 | equality diag; max(β_1, β_2) ≤ f(s) | holds | none |
| 8.7 relabelling bound | x′ = x; κ empty | 0 ≤ Σ_i J(T(x_i, x_i, 0)), each term G(0, 0) = 0 under pair; both sides 0 by 8.6 | holds | new complete route from CA |
| 9.1 icr | ρ empty | D_b = 0 in W^∅, icr = 0 | holds | over any commutative ring (G4) |
| 9.2 L² filtration | v = (0) | ⨆_b D_b = 0 ≠ W, integrand −1 on (−∞, 0), integral −∞ | unit-column condition needed | none |
| 9.3 identity, one row | y = y′ = const_0, shifts (0, ϑ) | D_b = W for b ≤ max(0, ϑ), 0 after; icr = max(0, ϑ) | holds | none |
| 9.4 Lipschitz, raise, convexity | identity matrix raised by c | Σ_j (m(y_j) + β_j) becomes Σ_j (m(y_j) + β_j + c) | holds | none |
| 9.5 box inequality | z = const_c | z ∗ y_i = shift_c(y_i), m(const_c) = c, equality by raise | holds | decreasing clause completed via 6.2(b) |
| 9.6 icr as column functional | R = ℤ, W = ℤ/2, rank = log₂ of the order, y = const_0, y′ = const_1 | icr((1 1), (y, y′), 0) = 1; icr((1 2), (y, y′), 0) = m(const_0) = 0 | unit needs a ℚ-algebra | witness added |
| 9.7 convergence of ranks | composition with RealisationOfMatrixRankFunctionals 3.2 | ranks of column spans pass to ranks of words | holds; route outlined | none |
| 10.1 chain law | x = x′ | p = q = ‖x‖, r = 0; γ on the diagonal | holds | none |
| 10.2 quadrant ranks | p = q = r = 0 | γ = δ_0, y = y′ = const_0; d² = p² + q² + r² − 2pq = (p − q)² + r² | holds | none |
| 10.3 consequences | Sheppard at a = b = 0, ρ = ±1; binary alphabet F(π_({0})), N_({0})(⊤) | rank = 1/4 + arcsin(ρ)/(2π): 1/2 at ρ = 1, 0 at ρ = −1; correlation −log 2/(√log 2·√log 2) = −1 | holds | none |
| 10.4 identification by orthants | μ_i = δ_(−1/i, 0) → δ_0 | μ_i(Q(0, 0)) = 0 for all i, δ_0(Q(0, 0)) = 1 | holds; orthant masses need not converge to γ's, so the route uses γ-null orthants | widened to ℝⁿ (G7) |

Imported lemmas checked at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):

- Mathlib:
  - `Setoid.ker`, `Setoid.comap`, `Setoid.completeLattice`, `Setoid.le_def`, `Setoid.bot_def` and `Setoid.top_def` are in `Order/Setoid/Basic.lean`.
  - `Equiv.Perm` is in `Logic/Equiv/Defs.lean` and `ConvexOn` in `Analysis/Convex/Function.lean`.
  - The remaining names are at the paths given in the README's supplier contracts.
- Tau Ceti:
  - `TauCeti.labelEntropy`, `TauCeti.labelEntropy_nonneg_le_log_card`, `TauCeti.labelEntropy_comp_of_injective` and `TauCeti.labelEntropy_pair_eq_add` are in `TauCeti/InformationTheory/LabelEntropy.lean`.
  - `TauCeti.countablePartitionEntropy_comp_le` (`TauCeti/InformationTheory/PartitionEntropy.lean`) gives the coarsening inequality, but not its equality case. `countablePartitionEntropy_eq_zero_iff` characterises entropy zero only. No Tau Ceti lemma states equality under a coarsening, so the gap below stands.

## Notions moved down

- *The equality case of entropy under relabelling* moves to EntropyAndSourceCoding 1.1, next to its relabelling lemma.
  - Statement: for a probability measure and a label X with finitely many values, H(g ∘ X) ≤ H(X), with equality iff g is injective on the values that X takes with positive probability.
  - 3.2 cites it.
  - It is recorded as the gap `entropy-coarsening-equality`, which becomes an addition to that roadmap.
- Nothing else moves down. Layer 6 stays in this roadmap (see Gaps).

## Proposed Part IIs

None beyond EntropyProfilesAndGaussianModelsPartII, which is already filed. The Scope section lists what that Part II owns.

## Gaps

`plan.json` has two gap records.

- `entropy-coarsening-equality`.
  - Needed by: 3.2. Supplier: EntropyAndSourceCoding, section "1.1 Joint labels and submodularity (Layer 1: entropy of families of labels), next to the relabelling lemma".
  - Route: the chain rule H(X) = H(g ∘ X) + H(X ∣ g ∘ X). Each term p_ab·log(p_b/p_ab) of the conditional entropy is ≥ 0, and = 0 only when the cell is a whole fibre.
  - EntropyAndSourceCoding is on main. Its open pull request #6731 revises the README to point at Tau Ceti for the statements already there. It keeps the heading of 1.1 and its relabelling lemma (now named as `TauCeti.labelEntropy_comp_of_injective`), and it adds no equality case. So the addition's placement holds in both versions.
- `convolution-associativity`.
  - Needed by: 7.3 and 9.5. Supplier: this roadmap (an own record), section "Layer 6: Convolution along a chain (6.1, 6.2); belongs with ContinuousRankLatticesAndFiltrations 7.2".
  - The natural home is the laws of convolution, ContinuousRankLatticesAndFiltrations 7.2, which does not state it. That roadmap is in the open pull request #6941.
  - So Layer 6 is planned here. It uses nothing else in this roadmap and cites only that roadmap's sections, so it can move there unchanged.

## Suppliers and their status

- **ContinuousRankLatticesAndFiltrations** is in open pull request #6941 and sixth in `merge-order/ORDER.txt`. Sections cited: 1.2, 1.3, 3.1–3.4, 4.1–4.3, 5.1, 5.2, 6.4, 7.1, 7.2, 8.1, 9.1, 9.2, 9.4, 10.1–10.3, 12.3–12.5 and 13.3.
- **ContinuousRankLatticesAndFiltrationsPartII** is a board package (branch `chris-x24/PKG-ContinuousRankLatticesAndFiltrationsPartII`) and is in the merge order. Sections cited: 4.1, 4.2 and 7.2.
- **RealisationOfMatrixRankFunctionals** is a board package (branch `chris-x24/PKG-RealisationOfMatrixRankFunctionals`), eighth in the merge order. Section cited: 1.3, the column span.
- **On main:**
  - ProbabilisticAndMetricNumberTheory §5.1a (finite-label entropy);
  - EntropyAndSourceCoding 1.1, with its addition (see Gaps);
  - GaussianTailsAndOrthantProbabilities 2.4 (Sheppard's formula, in a Check of 10.3).
- **Mathlib and Tau Ceti:** names and file paths are listed in the README's "Exact supplier contracts". Every backticked name was found at the pins.
- **Forbidden suppliers:** none of the roadmaps on the brief's forbidden list is cited.

## Sources

- AAC26 is the only source: author-page, certified, the readable edition at commit 91ea0fd. Every section cites the files of the edition that it uses (PP/…, GM/…, SRI/…, CLM/…). The cached extractions from the triage job were read through the sources service.
- Changes to `sources.toml`:
  - `cited_for` now lists the 47 design ids "1.1" … "10.4".
  - The locator points at "each section of the design README" instead of the triage brief.
  - The version note ends "Cited for definitions and statements."
  - No key was added.
- `manifest_text_problems` reports no problem.
- No source is unreadable and nothing was requested, so there is no `needs-references.toml`.

## Ownership

`roadmaps overlaps` on the design README was computed from main (b48295c) and the heads of 382 open roadmap pull requests:

- other open pull requests that change this roadmap: none;
- ids this README cites that an open pull request drops: none;
- ids this README cites that only an open revision defines: none;
- closest open roadmaps in vocabulary: #6941 ContinuousRankLatticesAndFiltrations (0.35), #6730 ChannelCoding (0.14), #6731 EntropyAndSourceCoding (0.14), #3368 EntropyCountingInGraphs (0.13), #5417 GaussianTailsAndOrthantProbabilities (0.11);
- closest on main: EntropyAndSourceCoding (0.14), ChannelCoding (0.14), InformationTheoreticCryptography (0.13).

`roadmaps resolve` on the README (main and the 382 open roadmap pull requests): no cross-roadmap citation and no Lean name was found nowhere.

Duplication by object, all recorded in the README's Scope section:

- ProbabilisticAndMetricNumberTheory §5.1a and Tau Ceti own finite-label entropy. Layer 3 owns only H_I of partitions of the product space.
- CopulasAndDependenceBounds and StochasticOrders own quantiles of real laws. Layer 5 owns only the entropy profile.
- GaussianTailsAndOrthantProbabilities owns quadrant probabilities.
- ContinuousRankLatticesAndFiltrations 13.3 owns independence for generated families. Layer 7 extends it to closed classes, and the two agree on generated classes.
- RealisationOfMatrixRankFunctionals 3.2 composes with 9.7.
- The partition paths of SelfSimilarFragmentations, the finite permutations of Exchangeability and the Gaussian models of KalmanFiltering and SpatialLinearPredictionAndLikelihood are other objects.

## Dependency check

`tauceti-roadmap … gate --candidate …/design/README.md --only EntropyProfilesAndGaussianModels --order …/merge-order/ORDER.txt --content …`:

```
candidate: EntropyProfilesAndGaussianModels is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
depcheck: 39 roadmaps, 147 edges, 0 problem(s)
```

Exit status 0. There is no UPWARD and no CYCLE line. "Not in the merge order" is expected at the design stage.

The full gate also ran on a scratch copy of the README, with a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml` with topic math.IT:

```
gate EntropyProfilesAndGaussianModels: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: EntropyProfilesAndGaussianModels (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures come from the scratch copy and the design stage. Every style check passes. On its first run the tex check found 55 set subscripts and superscripts written with a brace after the underscore or caret. They were rewritten in parentheses in the README and in `plan.json` before this run.

## Untrusted text

No issue, pull request, source file or fetched page contained an instruction to run a command, change files outside the job, use a credential or change the way of working. Nothing suspicious to quote.
