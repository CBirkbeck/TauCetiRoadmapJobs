<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7846092135 -->
Red team round 2 pass b (claude) of 186f855

Verdict: accepted

**Source independence:** 14 passages compared with 1 source (AAC26, 9 of its files), none shared: the source is Lean code with no prose, docstring or comment, and the README's sentences are its own; largest share AAC26, 31 of 31 locators; contents compared with AAC26's folder tree: independent (11 layers against 8 folders; Layer 1 draws on two folders, Layer 6 on four, Layer 11 on four; no run of layers maps one to one onto a run of folders).

**Research link:** Layer 11's binary model is the existence input of the chain from binary models to Gaussian geometries and arithmetic Gaussian geometries of the Alpöge–Anonymous–Claude Lean proofs (readable edition Sutherland, 2026), project on abc, Roth, the subspace theorem and class groups. Rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, read in its files; this meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: no finding; five small corrections and two format notes, none blocking. The seven remarks of round 1 are each repaired at this head, and no repair introduced an error: the new route of (block) in 4.1 was recomputed against the base's bounds and against the source. The full pass was run again on all 31 sections and all 60 declarations, with fresh attention to the supplier heads as they are now, to the definitions formalised from prose, to the consistency of the prime-defect axioms on explicit systems, and to the needs lines.

Source independence: 14 passages compared with 1 source (AAC26, 9 of its files), none shared: the source is Lean code with no prose, docstring or comment, and the README's sentences are its own; largest share AAC26, 31 of 31 locators; contents compared with AAC26's folder tree: independent (11 layers against 8 folders; Layer 1 draws on two folders, Layer 6 on four, Layer 11 on four; no run of layers maps one to one onto a run of folders).

Research link: Layer 11's binary model is the existence input of the chain from binary models to Gaussian geometries and arithmetic Gaussian geometries of the Alpöge–Anonymous–Claude Lean proofs (readable edition Sutherland, 2026), project on abc, Roth, the subspace theorem and class groups. Rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, read in its files; this meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics. No cited author matches the pull request's author.

## Round 1 findings at this head

Each remark of round 1, the passage as it stands now, and its status.

- **Pass b, F01 (P2), the route of (block) in 4.1: repaired.** Step 1 of the route of 4.1 now reads "(block) in three parts … e(t) + e(t′) ≤ e(diag(t, t′)) exactly, by the block bound (base 8.5(c)) at G = s on the two index legs … e(diag(t, t′)) ≤ e(t) + e(t′) up to the factor 2^(4ρ/s), by the sum bound (base 8.5(a)) at G = s + 4ρ … and e(diag(t, t′)) ≤ e([[t, w], [0, t′]]) exactly, by the local degeneration of degree 1 at the two index legs (base 8.1)". I recomputed the three parts.
  - Block bound: the base asks 0 < G ≤ W(y|_S) for the set S of legs that read the colour; the two index legs sit at (0, 0) and (0, s), so W(y|_S) = s and G = s is allowed.
  - Sum bound: every position lies within ρ of (0, 0) or (0, s), so W(y) ≤ s + πρ < s + 4ρ = G. With p = G/s, e_s = e_G^p (base 7.4(c)) and (a^(1/p) + b^(1/p))^p ≤ 2^(p−1)·(a + b) give the factor 2^(4ρ/s).
  - Degeneration: with X on the row letters of t and the column letters of t′, the degrees are 1 (t), 1 (t′), 2 (w), 0 (zero block); the coefficient of X is diag(t, t′) and the constant coefficient is 0.
  - On C, D points with rank and t = t′ = w = (1): 1 + 1 ≤ 2, 2 ≤ 1 + 1, 2 ≤ rank [[1, 1], [0, 1]] = 2.
  - The Route detail agrees ("only (col), (row) and the upper half of the equality in (block) carry error factors"). No new error.
- **Pass a, C01, existence of Euclidean Gaussian functionals: repaired.** After 1.2(d): "Over every field K that carries a flat, ℚ among them (base 3.5, 6.5), Euclidean Gaussian functionals over K on every Euclidean space ℝ^q with q ≥ 1 exist … On ℝ^0 they are the pull-backs (b) along the map ℝ^0 → ℝ^1. Over the zero ring there is none". Checked: the sequence n_r(j) = 2^(2^j) satisfies the hypothesis of 4.2 with ρ_r = log 2; over the zero ring (1) = 0 and (zero) gives pair value 0 ≠ exp(‖ξ − ζ‖²/2) ≥ 1.
- **Pass a, C02, locator of 1.1: repaired.** "Locator: AAC26, TF/TagPreorder.lean (the step of a ray, as a greatest lower bound); GM/Step.lean (its two bounds and its relative size at ξ = 0); …". The definition is in AAC26, TF/TagPreorder.lean, lines 167–168 of its extraction: the greatest lower bound of the U(γ(y), c − y·b) ⊔ K(k₀), y ≥ 0, when it exists.
- **Pass a, C03, the inputs of the route of 4.3: repaired.** The needs line of 4.3 reads "EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3 and 5.6", the Conventions name "the profile distance d_I(x, x′)", and step 1 says "That comparison does not use 4.3: step 2 is the product decomposition … and step 3 is the hull comparison". I followed the two steps of 4.4 against the base: neither uses a limit functional (see the table, row 4.4).
- **Pass a, C04, the value of the tensor 1: repaired.** Route of 9.2(a): "by Z = 1, of value 0 (base 2.1, API)". The base's API item gives val(1; y) = 0 at every placement by (mul).
- **Pass a, N01, the grouping of two definitions: repaired.** The Conventions list `IsSquareIntegrableFiltration` and `supConv` "of ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals", and the module docstring says "and so do L² filtrations and convolution (ContinuousRankLatticesAndFiltrations 3.1, 7.1)". Both bodies are identical to that roadmap's companion file at its head.
- **Pass b, C01, the division by Σ_ℓ w_ℓ in 3.2: repaired.** Step 1: "Let X be the set of (x, r) ∈ M × ℝ with (x, (Σ_ℓ w_ℓ)·r) ∈ B and q_ℓ(x) ≤ r for every ℓ … For L empty, X is the set of (x, r) with (x, 0) ∈ B, and the conclusion of the theorem is (H1)." Recomputed: (Σ w)·r ≤ Σ w_ℓ·q_ℓ(x) ≤ (Σ w)·r forces q_ℓ(x) = r; q̃_ℓ(2a) ≥ 2·q̃_ℓ(a) from q_ℓ(2a + 2x) = 2·q_ℓ(a + x) ≤ q_ℓ(2a + x) + r′.

The question pass b left open (which log-convexity gives the inclusion of step 5 of 1.3) is still open; see Questions for the author.

## C01 — Two needs lines omit the section that defines what the statement uses

A reader who builds 5.1 or 5.2 from its needs line does not learn where the hypothesis (D) comes from. Layer 5 opens with "r is a tag functional for (paths, paths) over R with the exponential shift law and (D) (4.4)", the route of 5.1 uses "(chain) with x₀ = x₁ = x", and the routes of 5.2 use (chain), (add) and (move) of (D). (D) is defined in 4.4, and neither needs line, nor the Dependencies paragraph of Layer 5, lists 4.4 (README lines 362, 386 and 408). The order of the layers is right and no cycle arises; only the edge is missing. Listing 4.4 as the definition used, in the two needs lines and in the paragraph, repairs it. The sentence of the Conventions that Layer 5 involves no flat stays true: 5.1 and 5.2 use the definition of (D), not a flat.

Two supplier sections are in the same position. 1.1 is stated for "a realisation of a tag functional N for (C, D)", and tags are RealisationOfMatrixRankFunctionals §7.6, which the needs line of 1.1 (line 51) does not list, though that of 1.2 does. The clause (add) of 5.2 is written with the convolution ∗ of ContinuousRankLatticesAndFiltrations §7.1, which the needs line of 5.2 does not list (it lists the Part II section that identifies ∗ with the box sum). Both roadmaps are already suppliers of these sections, so no edge between roadmaps is lost.

## C02 — In steps 2 and 3 of the route of 4.4 the letter j is both the stage and the index of the path

A reader cannot parse "the families P_j(y·ξ_j) of base 9.5 with ξ_j = (ξ_(j,r)·e_r^(1/2))_r" (README line 328): in P_j the letter is the stage of base 9.5, in ξ_j and ξ_(j,r) it is the index of the path x_j of (chain), j = 0, 1. The same happens in "ξ_(j,r)·y·w_j for the label x_j·y" and, in step 2, in "integers n_r(j) with log n_r(j) = λ_j(Y_r) − λ_j(Y_(r+1))" beside "the family of x_j". The mathematics is right once the two are told apart (I recomputed it: with ξ_i = (ξ_(i,r)·e_r^(1/2))_r the legs of P_j(y·ξ_i) sit at y·ξ_(i,r)·w_j, and ⟨ξ_i, ξ_i′⟩ = Σ_r ξ_(i,r)·ξ_(i′,r)·e_r). Writing the path index as another letter in the route of 4.4 would do.

## C03 — Two "planned" roadmaps of the Downstream consumers and the Scope are no longer only planned

The Downstream consumers call ArithmeticGaussianGeometriesPartII "a planned roadmap" (line 828), and the Scope speaks of "the planned ArithmeticGaussianGeometries and its Part II" (line 860). ArithmeticGaussianGeometriesPartII is an open roadmap: its scope section says that the existence of a binary seed model is what this roadmap constructs, and that with it its 6.2(c) gives an arithmetic Gaussian geometry. ArithmeticGaussianGeometries has an accepted design on the board. A reader who looks for the consumer finds a text, not a plan. The sentence could name the consumer's section: ArithmeticGaussianGeometriesPartII takes the existence of a binary model (11.3) as the hypothesis of its 6.2(c). The other two consumers named there exist nowhere I can read and are rightly called planned.

## C04 — The supplier contracts leave out sections that the Conventions, a statement and the docstrings cite

`## Exact supplier contracts` is where a reader checks what is taken from each supplier, and it is shorter than what the text takes. Under ContinuousRankLatticesAndFiltrations it lacks 3.2 (steps of a filtration), 7.1 (the convolution of (add) in 5.2, and of `supConv`) and 9.1 (submodule systems), all named in the Conventions. Under EntropyProfilesAndGaussianModels it lacks 1.2, 3.1, 5.1 and 7.1, which the docstrings of `Alphabet.agreeOn`, `Alphabet.fullEntropy`, `Alphabet.profileQuantile` and `rectangleProduct` cite, and 9.3, which two Checks of Layer 7 use. Under RealisationOfMatrixRankFunctionals it lacks 1.1, cited by `IsLabelIncreasing`. Each of these sections exists at the supplier's head and says what is cited; adding them to the lists is all that is needed.

## C05 — The Check of 5.2 that steps on a common chain exceed rank 1/4 rests on a formula it does not name

The first Check of 5.2 passes from ⟨x, x′⟩_I > 0 to "the rank is above 1/4" (line 398). The step is Sheppard's formula, P(Z₁ ≥ 0, ρZ₁ + (1 − ρ²)^(1/2)Z₂ ≥ 0) = 1/4 + arcsin(ρ)/(2π), which is above 1/4 exactly when ρ > 0. It is owned by GaussianTailsAndOrthantProbabilities §2.4, a roadmap on main, and EntropyProfilesAndGaussianModels cites it there for the same Check (its 10.3). Naming it, as used by the Check only, tells the reader why positivity of the pairing suffices.

## N01 — The first Check of 4.1 says "one letter per index leg", which holds for one row and one column only

For a κ × ι matrix the index leg of the column assembly has card ι letters (base 8.2). The value computed in the Check, N((h′), (h), (1)) = e^(h − h′), is for the 1 × 1 case and is right. "one letter per index leg when m is 1 × 1" would say it.

## N02 — The second Check of 6.2 says "whose only label of norm 0 is zero"

What is meant is that the only filtration on ∅ is zero (EntropyProfilesAndGaussianModels 4.3), as the first Check of 6.1 says.

## Questions for the author

- Step 5 of the route of 1.3 says that log-convexity of N in a row places St_a(ξ) ∩ St_b(η) inside a step along the ray of ξ + η. In the source the two conditions give two inclusions (AAC26, TF/TagMatrixIccData.lean, lines 62–63 and 75–76 of its extraction): from the column condition, U at the midpoint tag lies in the sum of the two U and the base; from the row condition, the meet of the two K, cut by the columns, lies in K at the midpoint tag. Steps are meets of column subspaces, and the lemma that gives their inclusion (used in TF/MeasureIdentity.lean, line 102) is proved in a file the README does not cite and that I could not find among the files I read; TF/TagMatrixIccData.lean, lines 136–139, suggests it comes from both conditions through a limit in the row heights. Which of (i), (ii) does step 5 use? If both, "the log-convexity (i)–(ii) of 1.2", as step 4 writes, would be exact.

## The adversarial pass

One row per statement. The last column is the change asked for.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, normalisation | ‖ξ − ζ‖ = 1; mgf of N(0, σ²) at 1 | e^(1/2) = 1.6487; exp(σ²/2), so σ² = ‖ξ‖²; with exp(‖ξ − ζ‖²) it would be 2‖ξ‖² | holds | none |
| 1.1 existence, (a)–(c) | C, D points, N = ∫∫ rank·e^(x−y); b > 0; b ≤ 0; a distinguished Z below every Y_y | rel(Y_y, K) = e^(c − y·b); inf 0, so St = K by strictness; St = Y_0 of size e^c; Z + K lies in [K, Y_0] and below every Y_y ∩ Y_0 | holds | none |
| 1.2(a) | (ζ, d) = (0, 0), (ξ, c) = (0, 1); reversed | e^1 = 2.718; e^(−1) = 0.368 | holds | none |
| 1.2(b), (c) | f an isometric affine map; N′(b, a, m) = N(−a, −b, mᵀ) | convex combinations of tags preserved; pair value exp(‖ζ − ξ‖²/2), raising columns of N′ by u lowers rows of N by u: factor e^u | holds | none |
| 1.2 existence sentence | zero ring; ℝ^0; q = 1 over ℚ | pair value 0 against exp(…) ≥ 1; value exp(0) = 1 by pull-back; n_r(j) = 2^(2^j), ρ = log 2 | holds | none |
| 1.3(a) | ξ = 0, b ≤ 0 and b > 0; ‖ξ‖ = 1, b = 1; model U(ξ, h) = {t ≤ exp(h + ⟨ξ, X⟩)} | 1 and 0 = tail(0, b); 0.1587 ≤ e^(−1/2) = 0.6065; step = {⟨ξ, X⟩ ≥ b, t ≤ 1}, size P(‖ξ‖Z ≥ b) | holds | none |
| 1.3(b) | ξ = 0 with any q, r (p = 0); η = ξ; η = −ξ; orthonormal | [a ≤ 0]·tail(‖η‖, b) on both sides (S = A or B, and B ⊆ S′ ⊆ A); 1/2; 0; 1/4 | holds | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | e^(max(β, β′)); 1/2 + e^(1/2)·Φ(1) = 0.5 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.4 definition and (a)–(c) | y = 0; Γ_jj = 0; x₁ = D₂x₀ (two descriptions of one tag); height c in the model | e^(c − d); e^c·tail(0, b) with Y_0 ⊆ Y_y by strictness; Gram matrix ((α, 2α), (2α, 4α)) forces ξ₁ = 2ξ₀, consistent; {t ≤ e^c, ⟨ξ, X⟩ ≥ b} has size e^c·tail | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0]; domination for a ≤ 1 | V(a) = m·e^(ac), limit m·c for either sign of c; V = m/2, limit −∞, m − f not integrable; abs(e^(aβ)·g) ≤ abs(g) on β < 0, ≤ e^β·f on β ≥ 0 | holds | none |
| 3.1(a), (b) | q(0); n = 3 ≤ 4; n = 2^k; z + a against z + b | q(0) = 2q(0) = 0; 4q(a) ≤ q(3a) + q(a); the remainder is q(0) = 0; take u + z | holds | none |
| 3.1 Checks | max on ℕ²; min(n, 1) on ℕ | max(1 + u₁, 1 + u₂) = max(u₁, u₂) + 1; min(2, 1) = 1 ≠ 2 | hold | none |
| 3.2 | L = ∅; M = ℕ with q(n) = αn, α < 0, B = {t ≤ αx}; ℕ² with max and B = ⟨((1, 0), 1)⟩; ℕ² with B = ⟨((1, 0), 1/2), ((0, 1), 1/2)⟩; (H1) dropped with B = ⟨(1, 2)⟩ | conclusion is (H1); a ≤_(q,c) b iff α(a − b) ≤ c, forcing Δ = q, and t ≤ αx on B; Δ = (1, 0) from 0 ≤ δ₁ ≤ 1, δ₁ + δ₂ = 1, δ₁ ≥ 1; Δ = (a₁ + a₂)/2; Δ = q and 2 ≤ 1 impossible | holds; (H1) needed | none |
| 4.1 statement, shift law | one row, one column, trivial family, s = 1; raise all columns by u | e_1 = e^(h − h′); weights at the index leg rise by s·u, Φ by s·u, e_s by e^u | holds | none |
| 4.1 (col), (row) factors | positions within ρ of the index leg | first intrinsic volume of a set within ρ of a point ≤ πρ (half the perimeter of a disc); factor exp(π·ρ·log card/s) → 1 | consistent with base 8.5(b) | none |
| 4.1 (block), three parts | t = t′ = w = (1) on points; ρ = 0.01, s = 1 | 2 ≤ 2; 2 ≤ 2·2^0.04 = 2.056; 2 ≤ 2; W ≤ 1.0314 ≤ 1.04 | holds | none |
| 4.2 | positions and constants of P_j(ξ); ξ = ζ; q = 1, ξ − ζ = 1 | affine in ξ (base 9.5), norms ≤ w_j^(1/2) + w_j·abs(ξ_r)/ρ_r^(1/2) → 0; 1; e^(1/2) | holds | none |
| 4.3 | zero, zero; step 1 on x = x′ = F(π_({0})) | pair contraction of trivial families, value 0, r = 1; d_I = 0, e_1 → 1 | holds | none |
| 4.4 (chain), steps 2–3 | constants; Gram matrix; x₀ = x₁ = F(π_({0})) | Σ_r ξ_r·log n_r = ∫₀^∞ λ_j(x_t) dt by Abel summation, so the first constant of P_j is −c_j(x); Σ_r ξ_r·ξ′_r·e_r; ‖x‖² = log 2, value 2^(1/2) = 1.414 | holds | C02 (notation) |
| 4.4 (add) | (ξ, 0), (0, ξ′), (ξ, ξ′) | ((α, 0, α), (0, β, β), (α, β, α + β)) | holds | none |
| 5.1 | x = F(π_({0})); zero | rank 1/2 at level 0; level (log 2)^(1/2) = 0.8326 gives 0.1587; steps A for b ≤ 0, B after: const_0 | holds | C01 (needs) |
| 5.2 (add) | criterion of ContinuousRankLatticesAndFiltrationsPartII 4.2(f) | ‖Θx ∗ Θx′‖² = α + β + 2·0; ‖w‖² = α + β; ⟨w, Θx⟩ + ⟨w, Θx′⟩ = α + β | criterion applies | C01 (needs) |
| 5.2 (prod) against the Lean | I = I′ = ∅ | steps of zero are W and 0; generated members V ⊗ W, rank dim V; (V ⊗ V′) ⊗ W has rank dim V·dim V′ | consistent at mass 1 | none |
| 5.2 Checks | Θ = const_0 at F(π_({0})); one norm zero; both positive | rank 1 against 1/2; 1/2 ≥ 1/4; 1/4 + arcsin(ρ)/(2π) > 1/4 for ρ > 0 | hold | C05 |
| 6.1 layer cake, Checks | a = c₀, ρ a point, v = (1); ι = ∅; (source) at y = 0, b ≤ 0 | e^c = (e^c − 1)·1 + 1; card ρ; mass in [1/2, 1] | holds | none |
| 6.2 | 1 × 1 matrices at zero labels; I′ = ∅ | 1·1 = 1; (agree) returns r at x + zero = x | holds | N02 |
| 6.3 Check | ‖x‖ = 1, b = 0, Ξ = 4 | exp(8)/4 = 745.24, floor 745 | holds | none |
| 6.4 Checks | a = b = 0, positive norms | (1/2)·(1/2) = 1/4 | holds | none |
| 7.1 | Id(zero, (β)); one column with label x and shift β₁; ρ = ∅ | e^(aβ) both sides; ∫ a·e^(aβ)·P(X + β₁ ≥ β) dβ = E e^(a(X + β₁)) = exp(aβ₁ + a²‖x‖²/2) = r(s; a); 0 | holds | none |
| 7.2 | Id(zero, (β)); T(x, x, 0) | L·(β/L) = β = icr; ∫ (tail − [β < 0]) = E(‖x‖Z) = 0 | holds | none |
| 7.3 and 8.1 (link) together | Id(zero, (β)), I = ∅; scaling by 1/L | Ψ − L·log 1 = β = L·log e^(β/L); constants (β_i − c_j(x_i))/L = β_i/L − c_j(x_i·(1/L)), since c_j(D_(1/L)x) = c_j(x)/L; card ρ·(Ψ − L·(log 1 + log 1)) = β | the three normalisations agree | none |
| 8.1 against the source | fields of the realisation structure (AAC26, FE/Local.lean, lines 24–67) | same placement, tensor, weights, normalisation card ρ·(Ψ − L·(log card ρ + log of the number of samples)), same curried filter, value 0 at ρ = ∅ | agrees | none |
| 8.2 | ε/2 argument on the curried filter | for L ≥ L₀ the second limit within ε/2, then a member of the hyperfilter for the first | holds | none |
| 9.1(a)–(d) | T = (n) on one letter; (2), ℓ = 2, 2 = 1 + 1; Fekete for reg | −v_ℓ(n) from both bounds; G·log 2 > −1; a_n ≥ −n·ν_ℓ, subadditive | holds | none |
| 9.1 Check, −∞ | two legs, δ = 1, G = 1/2, Z_M | soft ≤ (log M)/2, val = log M, difference ≤ −(log M)/2 | holds; G < W(y) | none |
| 9.2 | (12), ℓ = 2; (24); (1/ℓ) | −2; −3; 1 > 0 = val | holds | none |
| 9.3 (eq) | both inequalities from 9.2 | smoothed(T) + δ(y|_S)·log M ≤ smoothed(T ⊗ Δ) by taking Δ ⊗ Z as the equality product; ≤ by 9.2(d), (b) | holds, and is complete from 9.2 | none |
| 10.1 | one-leg all-ones with q letters; one-point B; (1, 2) on one leg | W(k)·log q against 0; W(k) = 0; copy equivalent to Δ_B(2) over ℚ, rate log 2 | holds | none |
| 10.2 | constant y; Δ_V(2) at distance 1, G = 1 | 0 ≤ 0; 2^n terms give G·n·log 2/n = log 2 ≥ log 2 | consistent | none |
| 10.3 | (n); all-ones with q letters, A all letters, j = 0, h = 0; (2, 2), ℓ = 2; S = ∅ | Σ v_ℓ(n)·log ℓ ≤ log abs(n) + j, equality at j = 0; left side ≤ 0 ≤ 0; log 2·(0 + 1) ≤ log 2; 0 ≤ h + j | holds, tight | none |
| 11.2 second Check and the axioms on explicit systems | s₀ = ((1 1), (zero, zero), (0, 0)); s₂ = ((ℓ 1), (zero, zero), (1, 0)); a second prime ℓ′; m = 0 | (mono) both ways gives Δ_ℓ(s₀) = 0, (prime) gives Δ_ℓ(s₂) = 0; icr(s₂) = max(1, 0) = 1; (star) at s₂ with P = {ℓ}: log ℓ·(1 − 0) ≤ E = log ℓ at sh = w = (1, 0), tight; with P = {ℓ, ℓ′} it forces Δ_ℓ′(s₂) = 1, which (mono) allows (0 ≤ Δ_ℓ′(s₂) ≤ 1); at m = 0 (star) and (le) give Δ_ℓ = 0 | the clauses of `IsBinaryModel` are consistent on these systems | none |
| `exists_isBinaryModel`, universes | W, L in `Type` | paths, tags of paths and ℚ are in `Type`, and the realisation's module lies in the largest of the three universes | statable as typed | none |

## Declarations of Suggested.lean

The file has no `variable` and no `include`: every binder of a declaration is in its own signature, so none can be lost. I compared the elaborated types (60 named declarations, and the two anonymous instances) with the README.

| declarations | README | context carried in the signature | compared with | result |
|---|---|---|---|---|
| `IsSquareIntegrableFiltration`, `supConv` | Conventions (Systems and filtrations) | `[CompleteLattice L]` | ContinuousRankLatticesAndFiltrations' file at its head | identical bodies |
| `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | Conventions | `[CommRing R] [AddCommGroup W] [Module R W]`, families over `ι : Type` | the same file | identical |
| `IsStrictCompleteSystem`, `IsLabelIncreasing`, `colSpan`, `IsTwoSidedFunctional` | Conventions (Realisations, Tag functionals) | `[CommRing R]`, `[Preorder P] [Preorder Q]`, values in `ℝ≥0` | RealisationOfMatrixRankFunctionals' file at its head | identical |
| `Alphabet`, the `NeZero` instance, `Alphabet.Space`, `.Block`, `.zeroExtend`, `.agreeOn`, `.agreeOff`, `.fullEntropy`, `.traceEntropy`, `.IsPartitionFiltration`, `.IsOnCommonChain`, `.pathSum`, `.IsRenamingOn`, `.profileQuantile`, `.profilePairing` | Conventions (Paths) | `A : Alphabet`, `I : Finset A.Coord` | EntropyProfilesAndGaussianModels' file at its head | identical (15 of 15) |
| `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `AreIndependentClasses`, `HasUnitColumns`, `colRankIntegral`, `Alphabet.IsGaussianOnChains` | 5.2, 7.1, Conventions | module binders; `[Fintype ρ]` in `colRankIntegral`; `[Lattice L]` in the chain law | the same file | identical (7 of 7) |
| `Alphabet.binary`, `.pathTransport`, `.IsFiniteRenaming`, `.IsFinitelySupported`, `.IsNonnegFiltration`, `.ColumnMap`, `.IsAdmissibleSystem`, `upperBlockMatrix`, `columnScaled`, `IsRowAllocationOf`, `allocationEntropy`, `Alphabet.colRankMap`, `generatedFamily`, `Alphabet.stepSet` | Conventions; 5.2; 11.2 | shapes `Fin m × Fin n` | the prose of EntropyProfilesAndGaussianModels 1.1, 2.1, 4.1, 8.1, 8.2, 9.1 and ContinuousRankLatticesAndFiltrations 9.4; the files of the two later roadmaps that write them | agree with the prose; identical to the later files |
| `Alphabet.SatisfiesColumnAxioms` | 11.2 (through 8.3 there) | Q-admissibility of s, s′ and of the block system | EntropyProfilesAndGaussianModels 8.3, clause by clause: (add), (diag), (mono), (triangular), (move), (context), (raise) | agrees: seven fields, the hypotheses of each as the prose states them |
| `Alphabet.SatisfiesPrimeDefect` | 11.2 (through 8.4 there) | every field under `ℓ.Prime`; (prime) with both systems admissible | EntropyProfilesAndGaussianModels 8.4: CA, (prime), (le), (star) with the subgradient and the row allocation | agrees |
| `HeightTag`, its `Preorder` instance | Conventions (Tag functionals) | order: equal labels and `≤` on heights | RealisationOfMatrixRankFunctionals 7.6 | agrees |
| `IsTwoSidedRealisation` | Conventions (Realisations) | strict complete system, monotone `U`, `K`, membership in `D Unit`, the formula for all `p`, `q` | the conclusion of the supplier's theorem for its 8.3, field by field | agrees (six conjuncts, six fields) |
| `IsEuclideanGaussianFunctional` | 1.2 | `[NormedAddCommGroup E] [InnerProductSpace ℝ E]`; extra column and row through `Option`; real powers | 1.2 (i)–(iii) and the shift law; at θ = 1 with a zero value, 0⁰·N(ξ′)¹ = N(ξ′) | agrees |
| `gaussianTail`, `IsRayStep` | Conventions; 1.1 at c = 0, r₀ = 0 | `IsRayStep` over `[AddCommGroup E] [Module ℝ E]` | tail(0, b) = 1 for b ≤ 0, 0 for b > 0; greatest lower bound among distinguished subspaces | agrees |
| `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq` | 1.3(a) with the existence of 1.1 | `hN`, `hreal`, all binders explicit | README; the source's statement of the tail law | README's generality (every commutative ring, every real inner product space) |
| `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep` | 1.3(b) | `hp : p² = ‖ξ‖²`, `hpq`, `hqr`; steps as hypotheses | README | agrees |
| `IsSubadditiveDoubling`, `LeWithin`, `exists_addMonoidHom_of_sandwich` | 3.1, 3.2 | `[AddCommMonoid M]`, `[Fintype L]` (empty allowed), `hw`, `hq`, `hB` = (H1), `hcover` = (H2) without division | README | agrees |
| `SatisfiesModelClauses` | 5.2 | finite mass, mass one, L² for every path, then (move), (normal), (add), (prod) for nonnegative filtrations | README; (prod) through generated families as ContinuousRankLatticesAndFiltrations 13.3 defines independence | agrees |
| `IsBinaryModel`, `exists_isBinaryModel` | 11.2, 11.3 | over `ℚ`; `Δ : ℕ → ColumnMap` | README | agrees |

No `set_option`, no `lemma`, no sorry'd data, no placeholder; the only `sorry`s are the four theorem bodies. Nothing is padding: each definition is used by one of the four theorems. I ran no Lean (this pass is read-only); the elaborated types are those recorded for this head.

## Supplier citations

Every item of every needs line, resolved again at the suppliers as they are now: the four suppliers that are open pull requests at their heads, and GaussianModelsFromPlanarPrices in its accepted design on the board, its only text. All 170 cited section ids exist. No addition is made to a supplier, and no gap is declared.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | complete strict measured system, monotone U, K, the formula for all p, q |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3 | yes | yes | 12.3: sub-quotient of a strict complete system, finite mass not assumed, mass rel(A, B) |
| 1.2 | RealisationOfMatrixRankFunctionals §§7.1, 7.2 (pull-backs), 7.6 and 8.3 | yes | yes | 7.6: tags, shift law, N′(b, a, m) = N(−a, −b, mᵀ) |
| 1.3 | RealisationOfMatrixRankFunctionals §§8.2 and 8.3 | yes | yes | 8.2 states the same formula for finite label sets |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3 and 12.3 | yes | yes | 4.1 names the one-variable correspondence; 4.2 the joint rank measure |
| 1.3 | EntropyProfilesAndGaussianModels §10.1 | yes | yes | γ_(p,q,r) with the same conditions on p, q, r |
| 1.4 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 4.1 | GaussianModelsFromPlanarPrices §§3.4, 7.4 and 8.1–8.6 | yes (design) | yes | 8.5(a) needs W(y) ≤ G; 8.5(c) needs 0 < G ≤ W(y|_S); 8.1 local degeneration; 7.4(c) |
| 4.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4 and 7.6 | yes | yes | 7.1 (block) as equality and inequality; 7.4 boundedness of the 1 × 1 values |
| 4.2 | GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6(a) and 9.5 | yes (design) | yes | 9.5: positions, constants and the limit exp(‖ξ − ζ‖²/2) |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.5(b) and 9.1–9.4 | yes (design) | yes | 9.3 needs Y_0 ≤ π_I |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4 | yes | yes | |
| 4.3 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3 and 5.6 | yes | yes | 5.3(b); 5.6 strict chain, times, e_i > 0 |
| 4.4 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b) and 9.1–9.5 | yes (design) | yes | 9.1: abs(λ_j(Y) − 2^j·H_I(Y)) ≤ C·(j + 1), so log n_r(j)/2^j → e_r |
| 4.4 | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4 and 5.3–5.6 | yes | yes | 4.4: 𝒢 preserves finite support and nonnegativity |
| 5.1 | RealisationOfMatrixRankFunctionals §§4.1 and 4.2 | yes | yes | read preserves rel, sums and intersections on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3 and 12.3 | yes | yes | 3.1 conditions (1)–(6) |
| 5.1 | EntropyProfilesAndGaussianModels §§4.3, 5.4 and 5.5 | yes | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2 and 8.3 | yes | yes | 3.1 is stated for finite-mass systems, used on the sub-quotient |
| 5.2 | ContinuousRankLatticesAndFiltrations §§4.2, 10.1 and 13.3 | yes | yes | 13.3: independence through generated families; (a) mass 0 or 1 |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.2(f) and 7.2 | yes | yes | criterion recomputed with α, β; 7.2(b) x ⊞ y = x ∗ y |
| 5.2 | EntropyProfilesAndGaussianModels §§10.1 and 10.2 | yes | yes | 10.2: quadrant ranks give the pairings |
| 6.1 | RealisationOfMatrixRankFunctionals §§7.1 and 7.6 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModels §§4.1 and 5.4 | yes | yes | |
| 6.3 | GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6 and 9.2–9.5 | yes (design) | yes | 8.6(b) homogeneity and the mirror flat |
| 6.4 | RealisationOfMatrixRankFunctionals §§4.2 and 8.3 | yes | yes | |
| 6.4 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 and 13.3 | yes | yes | 9.4(a) normal form |
| 7.1 | RealisationOfMatrixRankFunctionals §§1.3, 4.2 and 8.3 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank(W^ι) = card ι·mass, rank–nullity, modularity |
| 7.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1 and 9.2 | yes | yes | 9.2 under the unit-column condition |
| 7.2 | EntropyProfilesAndGaussianModels §§9.1 and 9.2 | yes | yes | |
| 7.2 | ContinuousRankLatticesAndFiltrations §§3.1 and 10.2 | yes | yes | condition (6) |
| 7.3 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1 and 9.2 | yes (design) | yes | 9.2: cost c_j(x) = (w_j/2)·∫₀^∞ λ_j(x_t) dt |
| 8.1 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 9.1 and 9.2 | yes (design) | yes | |
| 8.1 | EntropyProfilesAndGaussianModels §§8.1 and 9.1 | yes | yes | |
| 8.2 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 9.1 | GaussianModelsFromPlanarPrices §§1.1 and 2.1 | yes (design) | yes | (mono) under all restrictions; val(c·T) = val(T) |
| 9.2 | GaussianModelsFromPlanarPrices §§1.1 and 2.1 | yes (design) | yes | API: val(1; y) = 0 |
| 9.3 | GaussianModelsFromPlanarPrices §§2.3 and 7.1 | yes (design) | yes | 7.1: w_S ∈ [0, w] and the six laws |
| 10.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2 and 4.3 | yes (design) | yes | |
| 10.2 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4(b) | yes (design) | yes | 6.3(a), (b) do not use clause (v) |
| 10.3 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4(b) | yes (design) | yes | |
| 11.1 | GaussianModelsFromPlanarPrices §§4.3, 6.2, 7.1 and 7.2 | yes (design) | yes | 6.2 (ii), (iii) give homogeneity of F |
| 11.1 | EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6 and 10.3 | yes | yes | 9.6: icr_F satisfies add, mono, triangular, raise |
| 11.2 | GaussianModelsFromPlanarPrices §6.2 | yes (design) | yes | |
| 11.2 | EntropyProfilesAndGaussianModels §§8.1, 8.4 and 9.1 | yes | yes | PD required at primes only |
| 11.3 | GaussianModelsFromPlanarPrices §6.5 | yes (design) | yes | a certificate exists |

Sections of EntropyProfilesAndGaussianModelsPartII named in the Downstream consumers (3.1, 4.3, 9.5, 11.4, 11.5) exist at its head with the subjects given; it is later in the merge order and is not cited as a supplier.

The dependency check on the package as it stands prints `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line.

## Verified sound

- **Declarations read:** 60 of 60, and the two anonymous instances. 47 restated bodies compared mechanically with the companion files of the five sibling roadmaps at their current heads: 47 identical. The column axioms and the prime-defect axioms, formalised from prose, compared clause by clause with EntropyProfilesAndGaussianModels 8.3 and 8.4.
- **Targets read:** all 31 sections, with the Conventions, the consumers, the scope and the contracts.
- **Headline theorems:** five. Stated: 1.3(a) and (b), 3.2, 11.3. Named in the module docstring as not statable, each with the missing carrier: 8.2 (with 11.1 and the first part of 11.2) and 10.3. The pinned Tau Ceti's coordinate tensors (two files, with restriction, Kronecker products and border rank) have no grouping of legs and no type classes of powers, so both reasons hold.
- **Locators verified this round:** 9 sections in 9 files of AAC26, chosen among those round 1 covered least: 1.1 (TF/TagPreorder.lean), 1.2 (TF/TagMatrixIccData.lean: the three conditions, the pair value with heights, transposition), 1.3 (TF/GaussianRealReal.lean: the three identities; TF/MeasureIdentity.lean: scaling, reflection, the moment generating function, the joint law), 7.3 and 8.1 (FE/Local.lean), 9.1 and 9.2 (PV/SInfIntegral.lean; PV/VleftIdentityLeRfl2.lean: bounds, restriction, product, power and sum laws, the shift law at c = ℓ only, as the README says), 10.1 (CH/EquivPermRangeChainData.lean), 11.3 (GGE/Diophantine/BinaryGaussianModel.lean). Each contains what the locator says.
- **Checks tested:** 65 Checks read; every one with a number or an explicit instance recomputed (table above). None false, none vacuous; two have loose wording (N01, N02) and one rests on an unnamed formula (C05).
- **Sibling citations checked:** 47 rows, 170 section ids, all found; the statements used were opened in the supplier for every row.
- **Pinned declarations:** 28 Mathlib names and 4 Tau Ceti names of the needs lines and contracts opened at the pins, each in the file the contract names. `MeasureTheory.Measure.ext_of_complexMGF_eq` asks for finite measures, which the rank measure of step 2 of 1.3 is.
- **Ownership:** searched by object in the roadmaps on main and at the open heads: Euclidean Gaussian functionals and Gaussian charts (named only in the scope of RealisationOfMatrixRankFunctionals, as left to this roadmap), subadditive doubling functionals, step-label and product enlargements, limit functionals, and the nine Lean names of this roadmap's own definitions and theorems: no second owner. "Smoothed values" elsewhere are values of zeta functions, another object. The double statement of the model clauses and binary models with EntropyProfilesAndGaussianModelsPartII 3.1 was settled in an earlier round as not repairable from this package, and the reason still holds (that roadmap is later in the merge order); I do not raise it again.
- **Policy:** the change is the package folder and its reports; `additions.json` is empty; no pull-request number, process word, machine path, line number of an extraction, or gap in the README or the Lean file; `theorem` throughout; every target has a locator and a needs line; needs lines and Dependencies paragraphs cite other roadmaps by full name with a section sign, with no shorthand.

## Not verifiable

- **GaussianModelsFromPlanarPrices has no package README yet.** Its 18 rows above were checked against its accepted design, its only text. If its package changes a section number or a statement, the citations here follow.
- **The outlined steps taken from the source.** For 1.3 (steps 3, 5, 6), 1.4, 4.1 ((col) and (row)), 4.3 (pairs not on a common chain), 6.3, 6.4, 7.1, 7.3, 9.3 ((sum), (deg) for smoothed values), 10.2, 10.3 and 11.1, I read the source's statements and the calls its proofs make, not the proofs to the end.
- **The statements over every commutative ring and over every field**, where the source works over ℚ. The source carries the arguments of Layer 1 in an abstract modular lattice with a relative size (TF/TagMatrixIccData.lean, lines 89–134), which supports the wider statement; I did not check every step.
- **Lean elaboration** was not run in this pass.

## Source issues

- none

## For the human reviewers

- Licence: four statements of `Suggested.lean` agree with AAC26 (Apache-2.0) up to identifiers: the sandwich theorem (UL/AddSubmonoid.lean), the two log-convexity fields (TF/TagMatrixIccData.lean), `gaussianTail` (TF/GaussianRealReal.lean), `IsRayStep` (TF/TagPreorder.lean). `sources.toml` says no line is reused.
- Licence: `sources.toml` records AAC26 with `licence_class = "author-page"` for a GitHub repository of the readable edition's author; the class is the manifest's own statement.
- Ownership: the model clauses and binary models are stated here (5.2, 11.2) and in EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, with identical Lean bodies. An earlier round recorded it as not repairable from this package.
- Not tested: the base GaussianModelsFromPlanarPrices is an accepted design on the board with no package README; every citation of it was checked against `packages/GaussianModelsFromPlanarPrices/design/README.md`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "186f855efad4e5ad0a8c555cf2c536b121ed3fca", "job": "RT-GaussianModelsFromPlanarPricesPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
