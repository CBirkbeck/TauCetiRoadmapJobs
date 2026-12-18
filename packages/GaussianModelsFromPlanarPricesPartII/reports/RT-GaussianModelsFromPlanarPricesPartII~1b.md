<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7843829769 -->
Red team round 1 pass b (claude) of 9435b88

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (AAC26, 17 of its files), none shared: the source is Lean code without prose, and the README's sentences are its own; largest share AAC26, 31 of 31 locators; contents compared with AAC26's folder tree: independent (the 11 layers draw on 8 folders, one folder feeds six layers, no run of layers maps one to one). Four Lean statements agree closely with the source's: see the human reviewers.

**Research link:** Layer 11's binary model is the existence input of the chain from binary models to Gaussian geometries and arithmetic Gaussian geometries, which the Alpöge–Anonymous–Claude Lean proofs (readable edition Sutherland, 2026), project on abc, Roth, the subspace theorem and class groups, build on. Rests on the README's Downstream consumers and AAC26 GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, read in its files; this meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 4.1 derives the inequality of (block) for block upper-triangular matrices from the sum bound, which is an upper bound and cannot give it

   An implementer who follows step 1 of the route of 4.1 (README line 262) is stuck at (block). The sentence reads: the equality in (block) comes from products and constants (base 8.4(a)) and the block bound at the two index legs (base 8.5(c)), and the inequality for block upper-triangular matrices from the sum bound (base 8.5(a)) at G = s + 4ρ. Three things are wrong with it.

   - The sum bound e_G(T₁ + ⋯ + T_n) ≤ Σ e_G(T_i) bounds a sum from above. The inequality of (block), N(t) + N(t′) ≤ N([[t, w], [0, t′]]), bounds the value at the triangular matrix from below. No upper bound on a sum yields it.
   - The block bound of base 8.5(c) does not apply to the triangular contraction either. It needs one colour that all legs of S read on the support, with G ≤ W(y|_S). For [[t, w], [0, t′]] the row index leg and the column index leg carry different block colours on the support of w, and a single index leg has W(y|_S) = 0 < s.
   - The equality N(diag(t, t′)) = N(t) + N(t′) has two halves, and the sentence gives only the lower one. The block bound at the two index legs (W(y|_S) = s, so it holds at G = s with no error) gives N(t) + N(t′) ≤ N(diag). The upper half N(diag) ≤ N(t) + N(t′) is where the sum bound enters, since diag(t, t′) is the sum of its two blocks, and it is this half that needs G = s + 4ρ and the error factor.

   How I know: AAC26, PT/ScalarColumnImage2.lean, lines 162–178 of its extraction. The lower half is proved exactly at each stage from a block bound and two restrictions; the upper half from the subadditivity lemma, the only one of the three that uses the hypothesis that leg norms tend to 0; and the triangular inequality is the lower half followed by a grading lemma (lines 121–124): with integer degrees ρ on rows and γ on columns such that every nonzero entry m_ki has ρ_k + γ_i ≥ e, the matrix that keeps the entries of degree exactly e has value at most that of m, at every stage and with no error. It is applied with ρ = 1 on the first row block and 0 on the second, γ = 0 on the first column block and 1 on the second, and e = 1: the entries of t and t′ have degree 1 and those of w degree 2. In this roadmap's terms that lemma is a local degeneration at the two index legs (base 8.1): multiply the letters of the first row block and of the second column block by X, and diag(t, t′) is the coefficient of X.

   The smallest repair is to replace the clause on (block) in step 1 by: "(block): N(t) + N(t′) ≤ N(diag(t, t′)) exactly, from the block bound at the two index legs (base 8.5(c)), which carry the block as a common colour and have W = s, and restrictions to each block (base 8.1); N(diag(t, t′)) ≤ N(t) + N(t′) up to an error factor, from the sum bound (base 8.5(a)) at G = s + 4ρ, since the positions of a contraction lie within ρ of the origin or of (0, s); and N(diag(t, t′)) ≤ N([[t, w], [0, t′]]) exactly, by the local degeneration at the two index legs (base 8.1) that multiplies the letters of the first row block and of the second column block by X, of which diag(t, t′) is the coefficient of X." The Route detail of 4.1 then says that only (col), (row) and the upper half of the equality carry error factors. Tested on the instance: for t = t′ = (1) and w = (1) over points, rank gives 1 + 1 ≤ 2 for the triangular matrix; the sum bound gives only rank ≤ 2 for the diagonal one, and the degeneration [[X, X²], [0, X]] has the identity as its coefficient of X. The needs line of 4.1 already lists base §§8.1–8.6, so no citation changes.

**Summary.** One finding (P2): the route of 4.1 assigns the two halves of the block law to the wrong bounds, so the step it describes for block upper-triangular matrices cannot be carried out. One small correction, none blocking. Every stated result I could test holds on its degenerate cases, every one of the 138 supplier citations of the needs lines resolves to a section that states what is used, the restated supplier definitions of `Suggested.lean` have the suppliers' bodies, and the five headline theorems agree, hypothesis by hypothesis, with the source's Lean statements.

## C01 — Step 1 of the route of 3.2 divides by Σ_ℓ w_ℓ, which is 0 when L is empty

The theorem allows L empty (the Lean statement asks only for a finite type), and (H2) is written without a division, as (d, (Σ_ℓ w_ℓ)·r) ∈ B. Step 1 of the route (README line 223) defines X by q_ℓ(x) ≤ t/Σ_ℓ w_ℓ and q̃_ℓ with the term t/Σ_ℓ w_ℓ, which is undefined for L empty; a reader checking that case finds no set X. The source (AAC26, UL/AddSubmonoid.lean, lines 70–75) takes X as the set of pairs (x, r) with (x, (Σ_ℓ w_ℓ)·r) ∈ B and q_ℓ(x) ≤ r for every ℓ, and q̃_ℓ(a) = inf over (x, r) ∈ X of q_ℓ(a + x) − r. Writing step 1 in that form, as (H2) is already written, covers every L; for L empty the conclusion is (H1) itself.

## Questions for the author

- Step 5 of the route of 1.3 says that log-convexity of N in a row places St_a(ξ) ∩ St_b(η) inside a step along the ray of ξ + η. The steps are built from the column subspaces U, so I expected the column condition 1.2(i), or the transposed functional of 1.2(c), to give this inclusion. I could not settle it from TF/TagMatrixIccData.lean, whose two lattice structures (one on Sub(1), one on its order dual) I did not follow to the end. Which of (i), (ii) is used, and through which duality?

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 step, existence and (c) | points, N = ∫∫ rank·e^(x−y); b > 0, b ≤ 0 | rel(Y_y, K) = e^(c−yb); inf = 0 for b > 0 so St = K by strictness; St = Y_0 of size e^c for b ≤ 0 | holds | none |
| 1.2(a) | (ζ, d) = (0, 0), (ξ, c) = (0, 1); reversed | e^(1−0+0) = e ≈ 2.718; e^(−1) | holds, agrees with the Check | none |
| 1.2(c) transposition | pair value, shift law | N′((ζ,0),(ξ,0),(1)) = N((ξ,0),(ζ,0),(1)) = exp(‖ζ−ξ‖²/2); raising columns of N′ by u lowers rows of N by u, factor e^u | holds | none |
| 1.2(i) in Lean, rpow at 0 | θ = 0 with N(ξ′) = 0; zero extra column | right side N(ξ)¹·0⁰ = N(ξ); a zero extra column gives N independent of the tag by (block) | no junk-value conflict | none |
| 1.3(a) | ξ = 0, b ≤ 0 and b > 0; ‖ξ‖ = 1, b = 1 | 1 and 0 = tail(0, b); tail(1, 1) = 0.1587 ≤ inf_y exp(−y + y²/2) = e^(−1/2) = 0.6065 | holds | none |
| 1.3(b) | η = ξ; η = −ξ; orthonormal; ξ = 0; η = 0; p = −‖ξ‖ | 1/2; 0; 1/4; [a ≤ 0]·tail(‖η‖, b) on both sides; P(pZ ≥ a)·[b ≤ 0]; same law since γ depends on p², pq, q² + r² | holds | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | e^(max(β, β′)); 1/2 + e^(1/2)·Φ(1) = 0.5 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.3 zero ring | R = 0 | the matrix (1) is 0, so N(·, ·, (1)) = 0 ≠ exp(…): no Euclidean Gaussian functional exists | vacuous, not false | none |
| 1.4(a), (b) | y = 0; Γ_jj = 0; height c | e^(c−d); e^c·tail(0, b) equals the points Check of 1.1; model {t ≤ e^(c + y(X−b))} gives e^c·P(X ≥ b) | holds | none |
| 1.4 Gram matrix of (add) | (ξ, 0), (0, ξ′), (ξ, ξ′) | ((α, 0, α), (0, β, β), (α, β, α + β)) | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0]; domination | V(a) = m·e^(ac), limit m·c both ways; V = m/2, limit −∞ with m − f not integrable; abs(e^(aβ)g) ≤ abs(g) on β < 0 and ≤ e^β·f on β ≥ 0 for a ≤ 1 | holds | none |
| 3.1(a) | q(0); n = 3 ≤ 4 | q(0) = 2q(0) = 0; 4q(a) ≤ q(3a) + q(a) gives q(3a) ≥ 3q(a) | holds | none |
| 3.1 Checks | max on ℕ²; min(n, 1) on ℕ | max(1 + u₁, 1 + u₂) = max(u₁, u₂) + 1; min(2, 1) = 1 ≠ 2 | hold | none |
| 3.2 | L = ∅; M = 0; M = ℕ; ℕ² with max and B = ⟨((1,0),1/2), ((0,1),1/2)⟩; ℕ² with B = ⟨((1,0),1)⟩; M = ℕ ∪ {∞} with q(∞) = 0, B = ⟨(1,1)⟩ | conclusion is (H1); Δ = 0; Δ = q; Δ = (a₁ + a₂)/2; Δ = a₁; (H2) fails at a = ∞ (needs q(n + 1) ≤ 0) and the conclusion fails too (Δ(1) = 0 < 1) | holds; (H2) is what excludes the absorbing element | C01 (route only) |
| 3.2 against the source | `sumBound_47` | same hypotheses: subadditive, q(a + a) = 2q(a), the cover hypothesis, (H1); same conclusion | agrees | none |
| 4.1 shift law | one row, one column, trivial family, s = 1 | constants −h′ and +h give e_1 = e^(h − h′) | holds | none |
| 4.1 (block) route | t = t′ = w = (1), rank on points | lower bound 2 needed for the triangular matrix; sum bound gives ≤ only | route wrong | R01 |
| 4.2 | (i) leg norms; pair value q = 1, ξ − ζ = 1; ξ = ζ | w_j^(1/2) → 0; e^(1/2) = 1.6487; 1 | holds | none |
| 4.3 Check | zero, zero | trivial families, value 0, r = e⁰ = 1 | holds | none |
| 4.4 (chain) | x₀ = x₁ = F(π_({0})) | ‖x‖² = log 2, r((zero,0),(x,0),(1)) = 2^(1/2) = 1.414; ξ_j = (ξ_(j,r)e_r^(1/2)) gives Gram Σ ξξ′e_r | holds | none |
| 5.1 | x = F(π_({0})); zero | rank 1/2 at 0; level (log 2)^(1/2) = 0.8326 gives P(Z ≥ 1) = 0.1587; const_0 | holds | none |
| 5.2 (add) | criterion of ContinuousRankLatticesAndFiltrationsPartII 4.2(f) | ‖Θx ∗ Θx′‖² = α + β + 2·0; ⟨w, Θx⟩ + ⟨w, Θx′⟩ = α + β; ‖w‖² = α + β | criterion applies | none |
| 5.2 (prod) | I = I′ = ∅; I = ∅ | generated families are V ⊗ W; rank((V ⊗ W) ⊠ T) = dim V·rank T | consistent at mass 1 | none |
| 5.2 Checks | Θ = const_0; positive norms on a chain | fails (normal): rank 1 ≠ 1/2; 1/4 + arcsin(ρ)/(2π) > 1/4 for ρ > 0 | hold | none |
| 6.1 layer cake | a = c₀, v = (1); a = u(x, b) of mass τ; ι = ∅ | e^c = (e^c − 1)·1 + 1; e^c·τ + 1 − τ = (e^c − 1)τ + 1; card ρ | holds | none |
| 6.3 Check | ‖x‖ = 1, b = 0, Ξ = 4 | ⌊e⁸/4⌋ = ⌊745.24⌋ = 745 | holds | none |
| 7.1 | Id(zero, (β)); one column, label x; ρ = ∅ | e^(aβ) both sides; ∫ a·e^(aβ)·P(X ≥ β) dβ = E e^(aX) = exp(a²‖x‖²/2) = r(s; a); 0 | holds | none |
| 7.2, 7.3, 8.1 together | Id(zero, (β)), I = ∅ | L·(β/L) = β; Ψ − L·log 1 = β; card ρ·(Ψ − L·(log 1 + log 1)) = β = icr | the three normalisations agree | none |
| 8.1 filter | curry of atTop and the hyperfilter | finer than the product filter (`Filter.curry_le_prod`), so the product limit would be stronger | holds | none |
| 9.1(a), (b) | T = (n), one letter; T = (2), ℓ = 2, 2 = 1 + 1 | −v_ℓ(n) from both bounds; G·log 2 > −1 | holds | none |
| 9.1 Check, −∞ | two legs, δ = 1, G = 1/2, Z_M | soft ≤ (log M)/2, val = log M, difference ≤ −(log M)/2 | holds; G < W(y), so 10.2 does not apply | none |
| 9.1(d) for reg | Fekete | a_n ≥ −n·ν_ℓ(S), subadditive, so a_n/n → inf | holds | none |
| 9.2 | (12), ℓ = 2; (24); (1/ℓ) | −2; −3; 1 > 0 = val | holds | none |
| 10.1 | one-leg all-ones with q letters; one-point B; rate 0 | copy is the equality tensor, value W(k)·log q; W(k) = 0; T is a restriction of its copy by (group) and all-ones covectors | holds | none |
| 10.2 Checks | constant y; Δ_V(2) at distance 1, G ≥ 1 | 0 ≤ 0; splitting into 2^n terms gives G·log 2 ≥ log 2 | consistent | none |
| 10.3 | T = (n); all-ones with q letters; (1, 2); (2, 2); S = ∅ | Σ v_ℓ(n)·log ℓ ≤ log abs(n) + j, equality at j = 0; 0 ≤ 0; 0 ≤ log 2; log 2 ≤ log 2; 0 ≤ h + j | holds, tight | none |
| 10.3 against the source | `logLeAdd_5` | same hypotheses (integral, nonzero, A, ε₀ > 0, j ≥ 0, W(y) ≤ G, G > 0, Spr, slices) and conclusion | agrees | none |
| 11.2 second Check | ((1 1), (zero, zero), (0, 0)) and ((ℓ 1), (zero, zero), (1, 0)) | icr = max(β₁, β₂): 0 and 1; (prime) with (le) and (star) forces Δ_ℓ = 0 at both | holds; the axioms are consistent on this pair | none |
| `exists_isBinaryModel`, junk values | m = 0 rows; non-filtration paths | icr = 0, star gives Δ_ℓ ≥ 0 and (le) gives ≤ 0; Θ free off nonnegative filtrations | no clause is unsatisfiable through a junk value | none |

`#check` of every declaration: I ran no Lean (this pass is read-only). I read each of the 60 signatures in the file against its README statement: the file has no `variable` block, so no declaration can lose a section binder, and the four theorems carry the README's hypotheses in their own signatures.

## Supplier citations

Every item of every needs line, opened in the cited roadmap: the four suppliers that are open pull requests at their heads, and GaussianModelsFromPlanarPrices in its accepted design on the board (its only text). No addition is made to a supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (b) codirected meets, (d) complete lattice, (e) intervals |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes (open head) | yes | axioms (i)–(iv), complete, strict, finite mass |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.3 | yes (open head) | yes | Sub(ι) is a continuous rank lattice |
| 1.1 | ContinuousRankLatticesAndFiltrations §12.3 | yes (open head) | yes | sub-quotient A/B of a strict complete system, mass rel(A, B), lattice [B, A] |
| 1.2 | RealisationOfMatrixRankFunctionals §7.1 | yes (open head) | yes | two-sided functionals, axioms (zero), (col), (row), (block) |
| 1.2 | RealisationOfMatrixRankFunctionals §7.2 | yes (open head) | yes | entry bound and pull-back along monotone maps |
| 1.2 | RealisationOfMatrixRankFunctionals §7.6 | yes (open head) | yes | tags, shift law, N′(b, a, m) = N(−a, −b, mᵀ); Check with points |
| 1.2 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 1.3 | RealisationOfMatrixRankFunctionals §8.2 | yes (open head) | yes | first Check: rel(Σ U(a_i), ⋂ K(b_k)) = N(b, a, J) |
| 1.3 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 1.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (b) codirected meets, (d) complete lattice, (e) intervals |
| 1.3 | ContinuousRankLatticesAndFiltrations §4.1 | yes (open head) | yes | survival functions, with the one-variable case named |
| 1.3 | ContinuousRankLatticesAndFiltrations §4.2 | yes (open head) | yes | joint rank measure ν_(x,y), rank measure μ_x |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes (open head) | yes | Sub(ι) is a continuous rank lattice |
| 1.3 | ContinuousRankLatticesAndFiltrations §12.3 | yes (open head) | yes | sub-quotient A/B of a strict complete system, mass rel(A, B), lattice [B, A] |
| 1.3 | EntropyProfilesAndGaussianModels §10.1 | yes (open head) | yes | γ_(p,q,r) and the chain law, same hypotheses on p, q, r |
| 1.4 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 4.1 | GaussianModelsFromPlanarPrices §3.4 | yes (accepted design on the board) | yes | W as an integral over directions |
| 4.1 | GaussianModelsFromPlanarPrices §7.4 | yes (accepted design on the board) | yes | Φ_F, e_G; (a) grouping, (b) constants, (c) e_G = e_(G′)^(G′/G) |
| 4.1 | GaussianModelsFromPlanarPrices §8.1–8.6 | yes (accepted design on the board) | yes | families, contractions, 8.4(a), 8.5(a)–(c), 8.6; see R01 for which bound gives which half of (block) |
| 4.1 | RealisationOfMatrixRankFunctionals §7.1 | yes (open head) | yes | two-sided functionals, axioms (zero), (col), (row), (block) |
| 4.1 | RealisationOfMatrixRankFunctionals §7.2 | yes (open head) | yes | entry bound and pull-back along monotone maps |
| 4.1 | RealisationOfMatrixRankFunctionals §7.4 | yes (open head) | yes | ultralimits under boundedness of the 1 × 1 values |
| 4.1 | RealisationOfMatrixRankFunctionals §7.6 | yes (open head) | yes | tags, shift law, N′(b, a, m) = N(−a, −b, mᵀ); Check with points |
| 4.2 | GaussianModelsFromPlanarPrices §8.2 | yes (accepted design on the board) | yes | trivial families, assemblies, equivalence |
| 4.2 | GaussianModelsFromPlanarPrices §8.3 | yes (accepted design on the board) | yes | contractions; Check: trivial families have value 0 |
| 4.2 | GaussianModelsFromPlanarPrices §8.6(a) | yes (accepted design on the board) | yes | log-convexity in positions, weights, constant |
| 4.2 | GaussianModelsFromPlanarPrices §9.5 | yes (accepted design on the board) | yes | P_j(ξ), legs at (−w_j^(1/2), 0) and (w_j·ξ_r/e_r^(1/2), 0); limit exp(‖ξ − ζ‖²/2) |
| 4.3 | GaussianModelsFromPlanarPrices §7.4(a) | yes (accepted design on the board) | yes | grouping legs at one position |
| 4.3 | GaussianModelsFromPlanarPrices §8.1 | yes (accepted design on the board) | yes | local restriction and local degeneration, monotonicity of e_G |
| 4.3 | GaussianModelsFromPlanarPrices §8.5(b) | yes (accepted design on the board) | yes | copying at cost (W(y|_S ∪ q) − W(y|_S))·log card C |
| 4.3 | GaussianModelsFromPlanarPrices §9.1–9.4 | yes (accepted design on the board) | yes | samples, family of a path, product decomposition, exact pair value |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4 | yes (open head) | yes | ultralimits under boundedness of the 1 × 1 values |
| 4.3 | EntropyProfilesAndGaussianModels §4.3 | yes (open head) | yes | supports; the only filtration on ∅ is zero |
| 4.4 | GaussianModelsFromPlanarPrices §7.4(a) | yes (accepted design on the board) | yes | grouping legs at one position |
| 4.4 | GaussianModelsFromPlanarPrices §8.1 | yes (accepted design on the board) | yes | local restriction and local degeneration, monotonicity of e_G |
| 4.4 | GaussianModelsFromPlanarPrices §8.2 | yes (accepted design on the board) | yes | trivial families, assemblies, equivalence |
| 4.4 | GaussianModelsFromPlanarPrices §8.5(b) | yes (accepted design on the board) | yes | copying at cost (W(y|_S ∪ q) − W(y|_S))·log card C |
| 4.4 | GaussianModelsFromPlanarPrices §9.1–9.5 | yes (accepted design on the board) | yes | as above, and the Gaussian pair limit |
| 4.4 | EntropyProfilesAndGaussianModels §1.3 | yes (open head) | yes | (b) joins on disjoint supports |
| 4.4 | EntropyProfilesAndGaussianModels §2.1 | yes (open head) | yes | renamings, 𝒢, transport g·Y |
| 4.4 | EntropyProfilesAndGaussianModels §4.4 | yes (open head) | yes | 𝒢 preserves finite support and nonnegativity; sums on disjoint sets |
| 4.4 | EntropyProfilesAndGaussianModels §5.3–5.6 | yes (open head) | yes | pairing, norm, ‖x‖ = 0 iff x = zero, Gram formula with ξ_i and e_i > 0 |
| 5.1 | RealisationOfMatrixRankFunctionals §4.1 | yes (open head) | yes | read maps for B ⊆ A with rel(A, B) < ∞ |
| 5.1 | RealisationOfMatrixRankFunctionals §4.2 | yes (open head) | yes | read preserves rel, sums, intersections on the interval; read(tS + B) = t·read(S) |
| 5.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (b) codirected meets, (d) complete lattice, (e) intervals |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | L² filtrations, conditions (1)–(6) |
| 5.1 | ContinuousRankLatticesAndFiltrations §10.3 | yes (open head) | yes | Sub(ι) is a continuous rank lattice |
| 5.1 | ContinuousRankLatticesAndFiltrations §12.3 | yes (open head) | yes | sub-quotient A/B of a strict complete system, mass rel(A, B), lattice [B, A] |
| 5.1 | EntropyProfilesAndGaussianModels §4.3 | yes (open head) | yes | supports; the only filtration on ∅ is zero |
| 5.1 | EntropyProfilesAndGaussianModels §5.4 | yes (open head) | yes | norm well defined, ‖x‖² = ⟨x, x⟩_I |
| 5.1 | EntropyProfilesAndGaussianModels §5.5 | yes (open head) | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals §1.3 | yes (open head) | yes | column spans v[U], images under matrices |
| 5.2 | RealisationOfMatrixRankFunctionals §2.3 | yes (open head) | yes | normal form w(U) = p(1[U∘g] ∩ ker k) of subspace words |
| 5.2 | RealisationOfMatrixRankFunctionals §3.1 | yes (open head) | yes | rank formula; stated for finite-mass systems, used here on the sub-quotient |
| 5.2 | RealisationOfMatrixRankFunctionals §4.2 | yes (open head) | yes | read preserves rel, sums, intersections on the interval; read(tS + B) = t·read(S) |
| 5.2 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 5.2 | ContinuousRankLatticesAndFiltrations §4.2 | yes (open head) | yes | joint rank measure ν_(x,y), rank measure μ_x |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes (open head) | yes | axioms (i)–(iv), complete, strict, finite mass |
| 5.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes (open head) | yes | independent families; (a) mass 0 or 1, (b) rank(S ∩ T) = rank S · rank T |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §4.2(f) | yes (open head) | yes | criterion: ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩ give w = x ⊞ y; recomputed with α, β |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes (open head) | yes | (b) x ⊞ y = x ∗ y, ⟨x, y⟩ = ∫ st dν |
| 5.2 | EntropyProfilesAndGaussianModels §10.1 | yes (open head) | yes | γ_(p,q,r) and the chain law, same hypotheses on p, q, r |
| 5.2 | EntropyProfilesAndGaussianModels §10.2 | yes (open head) | yes | quadrant ranks give ν = γ and the pairings |
| 6.1 | RealisationOfMatrixRankFunctionals §7.1 | yes (open head) | yes | two-sided functionals, axioms (zero), (col), (row), (block) |
| 6.1 | RealisationOfMatrixRankFunctionals §7.6 | yes (open head) | yes | tags, shift law, N′(b, a, m) = N(−a, −b, mᵀ); Check with points |
| 6.1 | EntropyProfilesAndGaussianModels §4.1 | yes (open head) | yes | paths, filtrations on I, nonnegative, common chain |
| 6.1 | EntropyProfilesAndGaussianModels §5.4 | yes (open head) | yes | norm well defined, ‖x‖² = ⟨x, x⟩_I |
| 6.3 | GaussianModelsFromPlanarPrices §3.3 | yes (accepted design on the board) | yes | mirror flat |
| 6.3 | GaussianModelsFromPlanarPrices §8.1–8.6 | yes (accepted design on the board) | yes | families, contractions, 8.4(a), 8.5(a)–(c), 8.6; see R01 for which bound gives which half of (block) |
| 6.3 | GaussianModelsFromPlanarPrices §9.2–9.5 | yes (accepted design on the board) | yes | family of a path, product families, pair limit |
| 6.4 | RealisationOfMatrixRankFunctionals §4.2 | yes (open head) | yes | read preserves rel, sums, intersections on the interval; read(tS + B) = t·read(S) |
| 6.4 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 6.4 | ContinuousRankLatticesAndFiltrations §9.2 | yes (open head) | yes | column images and rectangle products are distinguished |
| 6.4 | ContinuousRankLatticesAndFiltrations §9.4 | yes (open head) | yes | (a) normal form of generated families |
| 6.4 | ContinuousRankLatticesAndFiltrations §13.3 | yes (open head) | yes | independent families; (a) mass 0 or 1, (b) rank(S ∩ T) = rank S · rank T |
| 7.1 | RealisationOfMatrixRankFunctionals §1.3 | yes (open head) | yes | column spans v[U], images under matrices |
| 7.1 | RealisationOfMatrixRankFunctionals §4.2 | yes (open head) | yes | read preserves rel, sums, intersections on the interval; read(tS + B) = t·read(S) |
| 7.1 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes (open head) | yes | rank(W^ι) = card ι · mass, rank–nullity, modularity |
| 7.1 | EntropyProfilesAndGaussianModels §8.1 | yes (open head) | yes | column systems, Q-admissibility, Id, T(x, x′, ϑ), column functionals |
| 7.1 | EntropyProfilesAndGaussianModels §9.1 | yes (open head) | yes | column filtration and icr, junk value 0 |
| 7.1 | EntropyProfilesAndGaussianModels §9.2 | yes (open head) | yes | column filtration is L² of total rank card ρ under unit columns |
| 7.2 | EntropyProfilesAndGaussianModels §9.1 | yes (open head) | yes | column filtration and icr, junk value 0 |
| 7.2 | EntropyProfilesAndGaussianModels §9.2 | yes (open head) | yes | column filtration is L² of total rank card ρ under unit columns |
| 7.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | L² filtrations, conditions (1)–(6) |
| 7.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes (open head) | yes | rank(W^ι) = card ι · mass, rank–nullity, modularity |
| 7.3 | GaussianModelsFromPlanarPrices §7.1 | yes (accepted design on the board) | yes | leg valuations (mono), (sub), (pow), (sum), (deg), (eq) |
| 7.3 | GaussianModelsFromPlanarPrices §7.2 | yes (accepted design on the board) | yes | Ψ_φ; (c) adding c to the weights of one leg adds c |
| 7.3 | GaussianModelsFromPlanarPrices §7.4 | yes (accepted design on the board) | yes | Φ_F, e_G; (a) grouping, (b) constants, (c) e_G = e_(G′)^(G′/G) |
| 7.3 | GaussianModelsFromPlanarPrices §8.1 | yes (accepted design on the board) | yes | local restriction and local degeneration, monotonicity of e_G |
| 7.3 | GaussianModelsFromPlanarPrices §8.3 | yes (accepted design on the board) | yes | contractions; Check: trivial families have value 0 |
| 7.3 | GaussianModelsFromPlanarPrices §8.6(b) | yes (accepted design on the board) | yes | homogeneity: e_(tG) of the scaled tensor is e_G |
| 7.3 | GaussianModelsFromPlanarPrices §9.1 | yes (accepted design on the board) | yes | samples, λ_j, 2 samples at I = {0}, j = 1 |
| 7.3 | GaussianModelsFromPlanarPrices §9.2 | yes (accepted design on the board) | yes | jump sets, costs c_j, family of a path; zero has cost 0 |
| 8.1 | GaussianModelsFromPlanarPrices §7.1 | yes (accepted design on the board) | yes | leg valuations (mono), (sub), (pow), (sum), (deg), (eq) |
| 8.1 | GaussianModelsFromPlanarPrices §7.2 | yes (accepted design on the board) | yes | Ψ_φ; (c) adding c to the weights of one leg adds c |
| 8.1 | GaussianModelsFromPlanarPrices §9.1 | yes (accepted design on the board) | yes | samples, λ_j, 2 samples at I = {0}, j = 1 |
| 8.1 | GaussianModelsFromPlanarPrices §9.2 | yes (accepted design on the board) | yes | jump sets, costs c_j, family of a path; zero has cost 0 |
| 8.1 | EntropyProfilesAndGaussianModels §8.1 | yes (open head) | yes | column systems, Q-admissibility, Id, T(x, x′, ϑ), column functionals |
| 8.1 | EntropyProfilesAndGaussianModels §9.1 | yes (open head) | yes | column filtration and icr, junk value 0 |
| 8.2 | RealisationOfMatrixRankFunctionals §8.3 | yes (open head) | yes | realisation over every commutative ring by a complete strict measured system |
| 9.1 | GaussianModelsFromPlanarPrices §1.1 | yes (accepted design on the board) | yes | equality tensors, integral tensors, integer restrictions |
| 9.1 | GaussianModelsFromPlanarPrices §2.1 | yes (accepted design on the board) | yes | axioms; val ≥ 0, val(c·T) = val(T), (group), (const) |
| 9.2 | GaussianModelsFromPlanarPrices §1.1 | yes (accepted design on the board) | yes | equality tensors, integral tensors, integer restrictions |
| 9.2 | GaussianModelsFromPlanarPrices §2.1 | yes (accepted design on the board) | yes | axioms; val ≥ 0, val(c·T) = val(T), (group), (const) |
| 9.3 | GaussianModelsFromPlanarPrices §2.3 | yes (accepted design on the board) | yes | (a) powers, (b) labels, (c) δ monotone, (g) degenerations |
| 9.3 | GaussianModelsFromPlanarPrices §7.1 | yes (accepted design on the board) | yes | leg valuations (mono), (sub), (pow), (sum), (deg), (eq) |
| 10.1 | GaussianModelsFromPlanarPrices §1.1 | yes (accepted design on the board) | yes | equality tensors, integral tensors, integer restrictions |
| 10.1 | GaussianModelsFromPlanarPrices §2.1 | yes (accepted design on the board) | yes | axioms; val ≥ 0, val(c·T) = val(T), (group), (const) |
| 10.1 | GaussianModelsFromPlanarPrices §3.1 | yes (accepted design on the board) | yes | flats, positive homogeneity, order |
| 10.1 | GaussianModelsFromPlanarPrices §4.2 | yes (accepted design on the board) | yes | translation invariance |
| 10.1 | GaussianModelsFromPlanarPrices §4.3 | yes (accepted design on the board) | yes | shared bit of a flat is W |
| 10.2 | GaussianModelsFromPlanarPrices §2.3(f) | yes (accepted design on the board) | yes | ordinary-sum law at temperature δ(y) |
| 10.2 | GaussianModelsFromPlanarPrices §3.1 | yes (accepted design on the board) | yes | flats, positive homogeneity, order |
| 10.2 | GaussianModelsFromPlanarPrices §3.2 | yes (accepted design on the board) | yes | compactness of the space of flats |
| 10.2 | GaussianModelsFromPlanarPrices §4.3 | yes (accepted design on the board) | yes | shared bit of a flat is W |
| 10.2 | GaussianModelsFromPlanarPrices §6.1–6.3 | yes (accepted design on the board) | yes | S-adic approximations, clauses (i)–(v), near-minimality (a), (b) |
| 10.2 | GaussianModelsFromPlanarPrices §8.4(b) | yes (accepted design on the board) | yes | Φ_F(Δ_V(M); y) = W(y)·log card M |
| 10.3 | GaussianModelsFromPlanarPrices §2.3(f) | yes (accepted design on the board) | yes | ordinary-sum law at temperature δ(y) |
| 10.3 | GaussianModelsFromPlanarPrices §3.1 | yes (accepted design on the board) | yes | flats, positive homogeneity, order |
| 10.3 | GaussianModelsFromPlanarPrices §3.2 | yes (accepted design on the board) | yes | compactness of the space of flats |
| 10.3 | GaussianModelsFromPlanarPrices §4.3 | yes (accepted design on the board) | yes | shared bit of a flat is W |
| 10.3 | GaussianModelsFromPlanarPrices §6.1–6.3 | yes (accepted design on the board) | yes | S-adic approximations, clauses (i)–(v), near-minimality (a), (b) |
| 10.3 | GaussianModelsFromPlanarPrices §8.4(b) | yes (accepted design on the board) | yes | Φ_F(Δ_V(M); y) = W(y)·log card M |
| 11.1 | GaussianModelsFromPlanarPrices §4.3 | yes (accepted design on the board) | yes | shared bit of a flat is W |
| 11.1 | GaussianModelsFromPlanarPrices §6.2 | yes (accepted design on the board) | yes | clauses (ii), (iii) give homogeneity of F |
| 11.1 | GaussianModelsFromPlanarPrices §7.1 | yes (accepted design on the board) | yes | leg valuations (mono), (sub), (pow), (sum), (deg), (eq) |
| 11.1 | GaussianModelsFromPlanarPrices §7.2 | yes (accepted design on the board) | yes | Ψ_φ; (c) adding c to the weights of one leg adds c |
| 11.1 | EntropyProfilesAndGaussianModels §8.2–8.4 | yes (open head) | yes | row allocations, CA, PD with (prime), (le), (star) |
| 11.1 | EntropyProfilesAndGaussianModels §9.6 | yes (open head) | yes | icr_F satisfies add, mono, triangular, raise |
| 11.1 | EntropyProfilesAndGaussianModels §10.3 | yes (open head) | yes | m(F x) = 0, step ranks, pair formula |
| 11.2 | GaussianModelsFromPlanarPrices §6.2 | yes (accepted design on the board) | yes | clauses (ii), (iii) give homogeneity of F |
| 11.2 | EntropyProfilesAndGaussianModels §8.1 | yes (open head) | yes | column systems, Q-admissibility, Id, T(x, x′, ϑ), column functionals |
| 11.2 | EntropyProfilesAndGaussianModels §8.4 | yes (open head) | yes | PD(Q, J, Δ), required at primes only |
| 11.2 | EntropyProfilesAndGaussianModels §9.1 | yes (open head) | yes | column filtration and icr, junk value 0 |
| 11.3 | GaussianModelsFromPlanarPrices §6.5 | yes (accepted design on the board) | yes | a certificate exists |

Dependency check, run on the package as it stands: `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

## Verified sound

- **Declarations read:** 60 of 60 in `Suggested.lean` (4 theorems, 56 definitions, structures and instances). No `set_option`, no `lemma`, no sorry'd data, no placeholder; the only `sorry`s are the four theorem bodies. No padding: every definition is used by one of the four theorems.
- **Restated supplier definitions:** 47 bodies compared mechanically with the companion files of RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModels and EntropyProfilesAndGaussianModelsPartII at their open heads: all identical. `SatisfiesModelClauses` with `IsBinaryModel` has, field by field, the body of `Alphabet.IsSeedModel` of EntropyProfilesAndGaussianModelsPartII at the binary alphabet. The definitions formalised from prose (column axioms, prime-defect axioms, row allocations) agree with EntropyProfilesAndGaussianModels 8.1–8.4 as written there. No declaration has the fully qualified name of a declaration of a roadmap I could read (the namespace differs).
- **Targets read:** all 31 sections of the 11 layers, with Conventions, consumers, scope and contracts.
- **Headline theorems:** five. Stated: 1.3(a), (b), 3.2, 11.3. Named as not statable with the missing carrier: 8.2 (with 11.1, 11.2) and 10.3. A flat needs the grouping of legs of the (group) axiom, which the pinned Tau Ceti lacks (its `CoordTensor` files have restriction and Kronecker products only), so I accept both reasons.
- **Locators verified:** 22 sections against 17 files of AAC26 (1.2, 1.3, 2.1, 3.1, 3.2, 4.1, 4.2, 4.4, 5.1, 6.1, 6.2, 6.3, 6.4, 7.1, 7.2, 8.1, 8.2, 9.1, 10.1, 10.2, 10.3, 11.1–11.3). Each file contains what the locator says. The source's statements of the five headlines (`relEqENNReal_18`, `relEqENNReal_21`, `moveHcolsMatrix`, `logLeAdd_5`, `sumBound_47`, `nonempty_binaryGaussianModel`) have the README's hypotheses; the README's clauses (move), (chain), (add) of 4.4 and (link) of 8.1 are the fields of the source's structures.
- **Checks tested:** all 65 Checks read against the statements of their sections; those with a number or an explicit instance were recomputed, and the table above carries the values. None is false, none vacuous. The Check of 5.2 on Θ = const_0 and the "(H1) is needed" Check of 3.2 are real negative controls.
- **Sibling citations checked:** 138 items of 31 needs lines (table above), and the prose citations of the Conventions and Checks (RealisationOfMatrixRankFunctionals 7.6 Checks and 8.2 first Check; ContinuousRankLatticesAndFiltrations 7.2(a), 13.3(a), (b); EntropyProfilesAndGaussianModels 4.2, 5.6, 9.3, 10.3; base 8.3, 9.2 and 9.5 Checks).
- **Pinned declarations:** 23 Mathlib names and 4 Tau Ceti names of the contracts opened at the pins, each in the file the contract names. `Algebra.GrothendieckAddGroup` is the additive form generated from `Algebra.GrothendieckGroup` in `GroupTheory/MonoidLocalization/GrothendieckGroup.lean`. `TauCeti.softMaximum β x` is log Σ exp(β·x_i)/β, which at β = 1/G is the quantity of 9.1.
- **Ownership:** Euclidean Gaussian functionals, Gaussian charts, steps of rays, the sandwich theorem, smoothed values and spreading occur in no other roadmap on main or at an open head; RealisationOfMatrixRankFunctionals and EntropyProfilesAndGaussianModelsPartII each say they leave them to this roadmap. The second statement of the model clauses in EntropyProfilesAndGaussianModelsPartII 3.1 was settled in an earlier round as not actionable in this package; I do not raise it again, since this roadmap is the earlier of the two in the merge order.
- **Policy:** the change is the package folder and its reports; `additions.json` is empty; no pull-request number, process word, machine path or gap in the README or the Lean file; every target has a locator.

## Not verifiable

- **GaussianModelsFromPlanarPrices has no package README yet.** Its citations are checked against its accepted design, the only text of it on the board. If its package changes a section number, the citations here follow.
- **The outlined steps taken from the source.** I read the source's statements, not its proofs, for 1.3 (steps 3, 5, 6), 1.4, 4.1 ((col), (row) and their factors exp(π·ρ·log card(ι × ι′)/s)), 4.3, 4.4, 6.3, 6.4, 7.1, 7.3, 9.3, 10.2, 10.3 and 11.1. The one such step I did follow to the end, (block) in 4.1, is R01.
- **The statements over every commutative ring** (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4) are this roadmap's extensions of statements the source proves over ℚ. I found no step that divides by a scalar in the routes I could follow, and the zero ring is vacuous, but I did not check the source's proofs for it.
- **Lean elaboration.** Not run in this pass.
- **Library near-matches.** I searched the pinned Tau Ceti and Mathlib by object for the four theorems and their carriers (two-sided functionals, submodule systems, the sandwich statement, Grothendieck-group separation) and found none; I did not search for each of the 56 definitions separately.

## Source issues

- none

Source independence: 12 passages compared with 1 source (AAC26, 17 of its files), none shared: the source is Lean code without prose, and the README's sentences are its own; largest share AAC26, 31 of 31 locators; contents compared with AAC26's folder tree: independent (the 11 layers draw on 8 folders, one folder feeds six layers, no run of layers maps one to one). Four Lean statements agree closely with the source's: see the human reviewers.

Research link: Layer 11's binary model is the existence input of the chain from binary models to Gaussian geometries and arithmetic Gaussian geometries, which the Alpöge–Anonymous–Claude Lean proofs (readable edition Sutherland, 2026), project on abc, Roth, the subspace theorem and class groups, build on. Rests on the README's Downstream consumers and AAC26 GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, read in its files; this meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics. No cited author matches the pull request's author.

## For the human reviewers

- Licence: four statements of `Suggested.lean` agree almost token for token with AAC26 (Apache-2.0): `exists_addMonoidHom_of_sandwich` with `sumBound_47` (UL/AddSubmonoid.lean); `logConvex_col`, `logConvex_row` with `tagMatrix`, `tagMatrix_2` (TF/TagMatrixIccData.lean); `gaussianTail`; the two-step law. `sources.toml` says no line is reused.
- Ownership: the model clauses and binary models are stated here (5.2, 11.2) and in EntropyProfilesAndGaussianModelsPartII 3.1, an open pull request later in the merge order. An earlier round recorded it as not repairable from this package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9435b88f85ca86c002b015d93884e3c1812aa123", "job": "RT-GaussianModelsFromPlanarPricesPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
