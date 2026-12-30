# Review of HigsonKasparov (pull request #10264 at 9a14dfe)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. Two statements are false as written (compact resolvent of h(B) when h has a kernel, §3.3; the centre of A(V), §5.3), two Checks are false (§4.1 for non-unimodular groups, §8.2 for small α), the exterior tensor product in equivariant KK that §§10.1 and 11.5 use is stated by no supplier, and Layer 11 states for countable discrete groups what its own source states for locally compact groups. There are four small corrections and no format notes. The text of Higson–Kasparov, which carries 75 of the 102 source locators, could not be read legally, so its locators and wording are unchecked; that and the author's own formalization repository named as a source are left to the human reviewers.

## R01 (P2) — In §3.3, h(B) does not have compact resolvent when 0 is an eigenvalue of h, although h has compact resolvent

The second bullet of §3.3 (line 175) says that for diagonalizable h, h(B) has "compact resolvent when h has compact resolvent". An implementer would be asked to prove a false statement, and §8.2 rests on the compactness of these resolvents for the fibres S ⊗̂ K(H_α(H)).

Take H = ℝ and h = 0, which is self-adjoint with compact resolvent on a finite-dimensional space. By the definition at line 172, h(B) = 0·B_ℝ = 0 on L²(ℝ, Λ*ℝ ⊗ ℂ), an infinite-dimensional space, so its resolvent is not compact. The same happens whenever some λ_j = 0: for h = diag(0, 1, 2, …) on ℓ²(ℕ, ℝ), h(B) = Σ_n n·B_(ℝe_n) annihilates every f(x₀) ⊗ ξ with f ∈ L²(ℝ) ⊗ Λ*ℝ and ξ the Gaussian of the other coordinates, an infinite-dimensional kernel. In general the eigenvalues of h(B)² are the sums Σ_j λ_j²·(2α·k_j) with k_j ∈ ℕ, which have finite multiplicity exactly when |λ_j| → ∞ and no λ_j is 0.

The smallest change: "with compact resolvent when h has compact resolvent and 0 is not an eigenvalue of h". Every use in the roadmap (h_α = 1 + αh in §3.4, h_αV in §8.2, the example with entries 1, 2, 3, …) satisfies this. The Check of §3.3 would then read "needs compact resolvent and injectivity of h", with h = 0 on ℝ as the negative control.

## R02 (P2) — In §5.3, S^ev ⊗ C₀(V₀ × V) is not the centre of A(V): the centre also contains odd elements

The first bullet of §5.3 (line 285) says "the centre of A(V) is S^ev ⊗ C₀(V₀ × V) ≅ C₀([0, ∞) × V₀ × V)". The identification is false, so the target cannot be proved and the description of the spectrum that follows is not that of the centre.

Let ε ∈ L(V) be the grading operator of Λ*(V₀) ⊗ ℂ, which is even, and take v(x) = x·e^(−x²) ∈ S (odd) and g ∈ C₀(V₀ × V). With the Koszul rule (a ⊗̂ b)(a' ⊗̂ b') = (−1)^(∂b·∂a') aa' ⊗̂ bb', for homogeneous f ∈ S and m ∈ L(V): (v ⊗̂ gε)(f ⊗̂ m) = vf ⊗̂ gεm, and (f ⊗̂ m)(v ⊗̂ gε) = (−1)^(∂m) fv ⊗̂ gmε = fv ⊗̂ gεm, since εm = (−1)^(∂m) mε. So v ⊗̂ gε is central and odd, and does not lie in S^ev ⊗ C₀(V₀ × V). This agrees with the roadmap's own §5.2, line 274: the grading of L(V) is inner, so A(V) ≅ S ⊗ C₀(V₀ × V) ⊗ L(V) ungraded, whose centre is S ⊗ C₀(V₀ × V) ≅ C₀(ℝ × V₀ × V).

The smallest change: say that S^ev ⊗ C₀(V₀ × V) is a central subalgebra of A(V), the even part of its centre, and define Z(H) as the limit of these subalgebras. Nothing after it needs more: the ι carry these subalgebras into each other because f(X ⊗̂ 1 + 1 ⊗̂ C_W) for even f is a function of x² + ‖w₁‖² + ‖w₂‖², and properness over Z needs only a central nondegenerate copy of C₀(Z).

## R03 (P2) — The exterior tensor product in equivariant KK, used in §§10.1 and 11.5, is stated by no supplier section

§11.5 (line 545) forms "the external products b ⊗ 1_B ∈ KK^Γ_1(B, A(H) ⊗ B) and d ⊗ 1_B" and uses that their product is 1_B "by §9.3"; §10.1 (line 483) descends the cycle of 1 ∈ KK^G(ℂ, ℂ) tensored with B. Both need the map KK^G(A, D) → KK^G(A ⊗ B, D ⊗ B), x ↦ x ⊗ 1_B, for the diagonal action, with 1 ↦ 1_B and compatibility with the Kasparov product. Without it the last step of both headline theorems has no provider.

The `*Needs:*` lines cite OperatorKTheory §7.1 for this. That section defines KK_G, its functoriality, restriction along homomorphisms, the product and the equivariant technical theorem; it states no exterior product. OperatorKTheory §6.2 has "The external KK product exists" for the non-equivariant theory only, and OperatorKTheory §7.3 tensors one free-group cycle with a coefficient algebra without stating the operation.

The smallest change: state the equivariant exterior tensor product (existence, 1 ⊗ 1_B = 1_B, (x ⊗_D y) ⊗ 1_B = (x ⊗ 1_B) ⊗_(D ⊗ B) (y ⊗ 1_B), naturality) as a new section at the end of layer K7 of OperatorKTheory in this pull request, and cite it from §§10.1 and 11.5; or state it in this roadmap as a section of Layer 7 if it is preferred here.

## R04 (P2) — Layer 11 states for countable discrete groups what its cited source states for locally compact groups

A reader who needs the universal proper space, RK^G_*(EG; B) or the assembly map of a locally compact group finds them here only for countable discrete Γ, and a later roadmap would have to state them again.

Kasparov–Skandalis states each of these for a locally compact group: the space M of measures of mass in (1/2, 1] with its proper action and universal property (Lemma 4.1, p. 175, with p. 174); RK^Γ_i(Z; A) and the maps β^A, β^A_red (Definition 5.1, p. 179); the retraction principle of §11.2 (Proposition 5.3, p. 179, with no discreteness); and for a proper coefficient algebra, that β^B and β^B_red are split surjective for every locally compact Γ and isomorphisms when Γ is discrete (Proposition 5.11, p. 184). §§11.1 and 11.2 cite exactly these places and restrict them to "a countable discrete group"; the split surjectivity for locally compact groups is dropped. The scope paragraph (line 574) says the Baum–Connes isomorphism for non-discrete a-T-menable groups is "not treated", while Layers 9 and 10 already hold for all second countable locally compact groups.

The smallest change: state §11.1 (the space M(X), its properness and universality) and §11.2 (RK^G, μ^B, μ^B_r, the retraction principle) for second countable locally compact G, keeping the Rips complexes as the discrete case, and add to §11.4 the split surjectivity of μ^D for proper D and locally compact G. With these, the argument of §11.5 gives at once that μ^B is split surjective for every a-T-menable G; the isomorphism for non-discrete G then needs only the injectivity for proper coefficients, which is a target to add with its source (see the first question below).

## R05 (P2) — The Check of §4.1 on G acting on itself is false for non-unimodular groups

The Check (line 214) says the cutoff functions for G acting on itself by left translation are "the nonnegative continuous compactly supported functions of integral one". With the left Haar measure of Conventions 1, the cutoff condition of §4.1 reads ∫_G c(g⁻¹x) dg = 1; substituting h = g⁻¹x gives ∫_G c(h) Δ(h)⁻¹ dh = 1, the integral for the right Haar measure. For a non-unimodular group, the ax + b group say, a function of left Haar integral one fails it unless Δ = 1 on its support.

The smallest change: "of integral one for the right Haar measure, ∫ c(h) Δ(h)⁻¹ dh = 1"; or restrict the Check to unimodular G.

## R06 (P2) — The Check of §8.2 fails for small α under the normalisation of §2.3

The Check (line 416) says that for f supported in [−αN, αN] and h_V ≥ N the embedding sends f ⊗̂ T to f ⊗̂ P_αV ⊗̂ T. The statement is used exactly where α → 0, and there it is false with the roadmap's own eigenvalues, so an implementer testing the field of §8.2 against it would reject a correct construction.

By §§2.3 and 3.3 the nonzero eigenvalues of h_αV(B)² are sums of λ_j²·2αk with λ_j ≥ 1 + αN, so the smallest is at least μ = 2α(1 + αN)², and it equals that when h_V = N. On an eigenspace of h_αV(B)² with eigenvalue μ the operator (X ⊗̂ 1 + 1 ⊗̂ h_αV(B))² is x² + μ, so f of it vanishes there for every such f only when f vanishes for |x| ≥ √μ. That needs αN ≤ √(2α)·(1 + αN). For α = 0.01, N = 1000 and h_V = N: √μ = √(0.02)·11 ≈ 1.56, while f may be supported up to αN = 10; an even f equal to 1 on [−5, 5] gives a nonzero component on the first excited states. For α = 0.01 the inequality holds only for N ≤ 16.

The smallest change: "if f is supported in the open interval of radius √(2α)·(1 + αN) about 0" (or the support that Higson–Kasparov, p. 47, gives, restated in the normalisation of §2.3, where B² has smallest nonzero eigenvalue 2α; I could not read that page).

## C01 — The route of §10.1 uses reduced descent, which OperatorKTheory §7.3 states and the `*Needs:*` line does not cite

The identity x_r ⊗ [λ_B] = 1 in KK(B ⋊_r G, B ⋊_r G) (line 483) is the reduced descent of the unit, as OperatorKTheory §7.3 says of the same pair of identities for free groups ("the second is its reduced descent, using the comparison law"). The `*Needs:*` line of §10.1 cites OperatorKTheory §§7.1 and 7.2, which construct descent to full crossed products only, and the scope paragraph lists "descent to full crossed products". Add OperatorKTheory §7.3 to the `*Needs:*` line and to the supplier contract, for "Reduced descent satisfies identity, product, homotopy and full-to-reduced comparison laws"; a sentence that §10.1 is the general form of that section's factorization for F_n would help a reader of both.

## C02 — `IsATMenable.of_amenable` is one line from the first headline and a declaration of the pinned Tau Ceti

The pinned library has `TauCeti.hasHaagerupProperty_of_amenable` (`TauCeti/GroupTheory/HaagerupProperty/Amenable.lean`): an amenable discrete group has the Haagerup property, under the same instances as the Lean statement. So `IsATMenable.of_amenable Γ` is `(isATMenable_iff_hasHaagerupProperty Γ).2 TauCeti.hasHaagerupProperty_of_amenable` (decided by reading the two types; the object file of that module is not built here). As an acceptance test it asks nothing beyond §1.2. Would you name that declaration among the consequences in §1.2 and in the contract "From Tau Ceti", and either mark the Lean statement as a corollary kept as a sanity check or say in §1.3 that its purpose is the direct construction of Bekka, Cherix and Valette, which avoids §1.2?

## C03 — The Check of §10.2 calls every free group of countable rank non-amenable

"Free groups of countable rank are K-amenable and not amenable" (line 497) fails for rank 0 and 1: the trivial group and ℤ are amenable, and C*(ℤ) = C*_r(ℤ). Write "of rank at least two", as the Check of §1.3 already does.

## C04 — Two existing notions that §§1.1 and 4.1 specialise to are not named

For a discrete group, metric properness of ρ in §1.1 (fourth form of the third bullet: {g : ρ(g)B ∩ B ≠ ∅} relatively compact for bounded B) is `IsMetricallyProperAction Γ H` of CoarseGeometryOfGroupsDictionary §2.2 on main (that set finite). And for a discrete group the cutoff functions of §4.1 are those of the pinned `TauCeti.MulAction.IsCutoff` (`TauCeti/Topology/Algebra/GroupAction/Cutoff.lean`), with existence from `TauCeti.MulAction.isCutoff_div_finsum`. A reader cannot tell that the new notions extend these to locally compact groups. One clause in each section, and a line in the scope paragraph and in "From Tau Ceti", would say so.

## Questions for the author

- Does Higson–Kasparov, Theorem 1.1 (and Theorem 9.1) state the Baum–Connes isomorphism for all second countable locally compact a-T-menable groups, as the scope paragraph suggests? If so the general theorem should be a target of Layer 11 with the injectivity for proper coefficients and locally compact G that it rests on, and its source. I could not read the article (paywalled; no open copy found).
- What does Higson–Kasparov say at p. 41 about the centre of A(V): that it is S^ev ⊗ C₀(V₀ × V), or that it contains it (R02)? If the former, it belongs in the errata.
- Does Higson–Kasparov, Lemma 3.2, assume that h is invertible or has no kernel (R01)? Same obstacle.
- In §3.3 the second estimate (line 177) assumes h₁², h₂² ≥ 1, but h₁(B) − h₂(B) = (h₁ − h₂)(B) on s(H_h) and the first estimate already bounds it by ‖h₁ − h₂‖‖Bξ‖. Is the hypothesis needed for the domains (h_i unbounded), and should the statement say so?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 metric properness equivalences | B = ball of radius R; compact G; ℤ rotating ℝ² | ‖ρ(g)v − κ(g)‖ = ‖v‖; {‖κ‖ ≤ R} ⊆ {ρ(g)B ∩ B ≠ ∅} ⊆ {‖κ‖ ≤ 2R}; cocompact = ⊥ gives true; κ = 0 gives false | true | none |
| §1.1 ψ = ‖κ‖² conditionally negative definite | Σc_i = 0 | κ(g_i⁻¹g_j) = π(g_i)⁻¹(κ(g_j) − κ(g_i)); sum = −2‖Σ c_i κ(g_i)‖² ≤ 0 | true | none |
| §1.2 a-T-menable ⟺ Haagerup (`isATMenable_iff_hasHaagerupProperty`) | finite Γ; Γ = ℤ, ψ = n² | finite: both sides true (H = 0; φ = 1); ‖δ_n − δ_0‖² = −½(0 − n² − n² + 0) = n²; space is ℝ with κ(n) = n | true; matches pinned definition (finite F, ε, φ(1) = 1, cofinite) | none |
| §1.3 amenable ⟹ a-T-menable (`IsATMenable.of_amenable`) | Γ = ℤ, uniform p_n | ‖λξ − ξ‖² ≤ ‖L p − p‖₁; Σ n² 4^(−n) < ∞; off S₁ ∪ … ∪ S_N, ‖κ‖² ≥ Σ_(n≤N) 2n² ≥ 2N² | true; follows from §1.2 and the pin | C02 |
| §1.4 adapted operator | block estimates | h = j on ran Q_j; Σ j²·4^(−(j−1)) < ∞; Σ_(k ≥ j+2) (k − j)·2^(−(k−2)) = O(2^(−j)); k = j + 1 blocks of norm ≤ 1 | true | none |
| §2.1 Clifford relations | W = ℝ, basis (1, e) | c = [[0,1],[1,0]], c̄ = [[0,−1],[1,0]]; c² = 1, c̄² = −1, c c̄ = diag(1, −1) = −c̄ c; dim L = 4^m, Cliff = 2^m | true | none |
| §2.2 Gaussian isometries (sampled) | m ≥ 1; V' a point | ∫ (πα)^(−m/2) e^(−‖w‖²/α) = 1; other powers of πα give ≠ 1 | true; source not read | none |
| §2.3 B_W² and spectrum | W = ℝ, ℝ² | B² = −α²∂² + x² + α(2N − 1); eigenvalues (2n + 1)α; even kernel e^(−x²/2α), odd solution e^(x²/2α) ∉ L²; ℝ²: 2α has multiplicity 2 + 2 = 4 | true, index +1 | none |
| §3.1 translation of ξ_H | a ∈ H | ∫ (πα)^(−1/2) e^(−x²/2α − (x−a)²/2α) dx = e^(−a²/4α) | true | none |
| §3.2 Bott–Dirac operator B (sampled) | dim H = ∞ | eigenvalue 2α once per basis vector: infinite multiplicity; ker = ℂξ_H | true; source not read | none |
| §3.3 compact resolvent of h(B) | h = 0 on ℝ; h = diag(0,1,2,…) | h(B) = 0 on L²(ℝ, Λ) (dim ∞); kernel ⊇ L²(ℝ, Λ) ⊗ ξ | false as stated | R01 |
| §4.1 cutoff functions, proper algebras (sampled) | G on G; point; ax + b | ∫ c(g⁻¹x) dg = ∫ c(h)Δ(h)⁻¹ dh; point proper iff G compact | definition matches KS p. 175, Def. 5.6; Check false if Δ ≠ 1 | R05, C04 |
| §4.2 full = reduced for proper A | compact G on ℂ; ℤ on a point | ‖Wξ‖² = ⟨φ̃(∫ g·c dg)ξ, ξ⟩ = ‖ξ‖²; U_s φ̃((s⁻¹g·c)^(1/2)) = φ̃((g·c)^(1/2)) U_s; c = 1/μ(G) | true; KS p. 184 states it | none |
| §4.3 equivariant stabilization (sampled) | trivial G | reduces to E ⊕ H_A ≅ H_A; KS Prop. 5.5 p. 180: locally compact Γ, B a Γ-C₀(Y)-algebra, E countably generated | matches source | none |
| §4.4 Kasparov modules from extensions (sampled) | trivial G, X a point | semisplit extension gives KK₁ class | consistent; source not read | none |
| §5.1 Bott homomorphism (sampled) | W = 0; ungraded product | (T₁ ⊗̂ 1 + 1 ⊗̂ T₂)² = T₁² ⊗̂ 1 + 1 ⊗̂ T₂²; C_W² = ‖w₁‖² + ‖w₂‖²; ungraded cross term 2X ⊗ C_W; ι_0 = id | true | none |
| §5.3 centre of A(V) | V = ℝ, v ⊗̂ gε | (v ⊗̂ gε)(f ⊗̂ m) = vf ⊗̂ gεm = (f ⊗̂ m)(v ⊗̂ gε) | false as stated | R02 |
| §6.1 equivariant asymptotic morphisms | ℤ/2 on ℂ², φ_t(a,b) = (a + a/t, b) | defect of products (1 + 1/t) − (1 + 1/t)² → 0; equivariance defect (b/t, −a/t) | true | none |
| §6.3 central invariants (sampled) | split extension; cone extension | f(u_t)s(a) = (f(u_t), 0)(0, a) = 0; cone: bump near 1 killed by s(a) → 0, bump near 0 orientation preserving | true | none |
| §6.4 groups {A, B}_G (sampled) | A = Σ^k A' | inverse by x ↦ 1 − x; sum by direct sum of modules | true; source not read | none |
| §7.1 pictures of KK^G (sampled) | A = B = ℂ, G trivial | KK₁(ℂ, ℂ) = 0; shift: ker S = 0, coker dim 1, index −1 | true for index of the lower-left block | none |
| §8.2 field of an adapted operator (sampled) | α = 0.01, N = 1000, h_V = N; α = 1, N = 1 | smallest nonzero eigenvalue of h_αV(B)²: 2α(1 + αN)² = 2.42, root 1.56 < αN = 10; for α = N = 1: 8 > 1 | Check false for small α; source not read | R06 |
| §9.2 δ · Σβ (sampled) | H = 0 | pull-back = cone extension of S; central invariant = transposition (§6.3) | consistent; KS §8 describes the same decomposition of the proof of HK Thm 6.10 | none |
| §9.3 b ⊗ d = 1 (headline, sampled) | H = 0; compact G | KK(SΣ, ℂ) ≅ ℤ, KK(ℂ, SΣ) ≅ ℤ, b₀ ⊗ d'₀ a generator, so ω exists uniquely; H = 0 is the normalization | consistent | none |
| §10.1–10.2 K-amenability (headline) | compact G; amenable G; F_n | compact: every representation inside a multiple of λ; (ℂ, 0) cycle; needs τ_B and reduced descent | true given R03, C01 | R03, C01, C03 |
| §11.1 universal proper space (sampled) | finite Γ; Γ = ℤ | convex combination keeps mass in (1/2, 1]; M₁(ℤ) = line with integer vertices | matches KS Lemma 4.1, pp. 174–176, stated there for locally compact Γ | R04 |
| §11.2 assembly | finite Γ, Y a point | c = 1/|Γ|, p_Y = (1/|Γ|) Σ u_γ; retract of an isomorphism is an isomorphism | matches KS Def. 5.1, Prop. 5.3 | R04 |
| §11.3 induction from finite subgroups (sampled) | F = Γ finite | EF = point; both maps Green–Julg | consistent; GHT and CE not read | none |
| §11.4 proper coefficients | two slices U, U' | ideal C₀(U)D, quotient = C₀(U')D / C₀(U ∩ U')D, both induced; five lemma | route sound; KS Prop. 5.11 p. 184 (sketch, cites GHT Thm 13.1) | R04 |
| §11.5 Baum–Connes (headline, sampled) | finite Γ; Γ = ℤ, B = ℂ | K^ℤ_*(ℝ) ≅ K_*(𝕋) = (ℤ, ℤ); K_*(C(𝕋)) = (ℤ, ℤ) | true given R03 | R03, R04 |
| `IsMetricallyProper`, `IsATMenable` | compact G on PUnit; wrong model "bounded cocycle" | compact case proved in a probe copy of the file by `simp`; ℤ rotating ℝ² excluded by Tendsto … atTop | definitions determine the object | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FactorRigidity §4.1 | yes | yes | Schoenberg, `HasHaagerupProperty` |
| 1.3 | AmenableGroups §5.2 | yes | yes | Reiter's condition, the same L¹ form |
| 1.4 | UnboundedOperators UO-A01–UO-A03 | yes | yes | |
| 2.1 | OperatorKTheory §5.1 | yes | yes | gradings and Clifford conventions |
| 2.3 | UnboundedOperators UO-A01–UO-A03, UO-E01, UO-F01 | yes | yes | |
| 3.2 | UnboundedOperators UO-A01–UO-A03, UO-E01 | yes | yes | |
| 3.3 | UnboundedOperators UO-A01–UO-A03, UO-E01 | yes | yes | |
| 3.4 | UnboundedOperators UO-A01–UO-A03 | yes | yes | |
| 4.1 | HilbertModules §5.1 | yes | yes | C₀(X)-algebras; equivariance is added here |
| 4.2 | OperatorAlgebraDynamics D1, D2 | yes | yes | |
| 4.3 | HilbertModules §§4.1–4.2 | yes | yes | |
| 4.3 | OperatorKTheory §7.1 | yes | yes | |
| 4.4 | OperatorKTheory §§4.3, 6.1, 7.1 | yes | yes | |
| 4.4 | CStarAlgebras §7.2 | yes | yes | |
| 5.1 | OperatorKTheory §5.1 | yes | yes | |
| 5.1 | HilbertModules §§6.2, 6.4 | yes | yes | C₀(ℝ) calculus of a regular self-adjoint operator |
| 5.2 | CStarAlgebras §§5.4, 6.5 | yes | yes | inductive limits; nuclearity of limits |
| 5.2 | OperatorKTheory §5.1 | yes | yes | |
| 5.3 | HilbertModules §5.1 | yes | yes | |
| 6.1 | OperatorKTheory §9.1 | yes | yes | |
| 6.2 | OperatorKTheory §§9.2, 9.3 | yes | yes | |
| 6.3 | OperatorKTheory §6.1 | yes | yes | |
| 6.3 | CStarAlgebras §1.4 | yes | yes | |
| 6.4 | HilbertModules Layer 2 | yes | yes | |
| 7.1 | OperatorKTheory §§5.2, 5.4, 7.1 | yes | yes | |
| 7.3 | OperatorKTheory §§3.1, 5.4 | yes | yes | |
| 7.4 | OperatorKTheory §7.1 | yes | yes | |
| 8.1 | OperatorAlgebraDynamics D3, D4.LCAWeyl | yes | yes | |
| 8.1 | HilbertModules §5.1 | yes | yes | |
| 8.2 | HilbertModules §5.1 | yes | yes | |
| 8.4 | CStarAlgebras §7.2 | yes | yes | |
| 9.1 | HilbertModules §§6.2, 6.4 | yes | yes | |
| 9.3 | OperatorKTheory §§5.4, 6.2 | yes | yes | |
| 10.1 | OperatorKTheory §§7.1, 7.2 | yes | in part | exterior tensoring (R03); reduced descent is in §7.3 (C01) |
| 10.1 | OperatorAlgebraDynamics D2 | yes | yes | |
| 10.2 | OperatorKTheory §5.1 | yes | yes | |
| 11.2 | OperatorKTheory §§6.2, 7.1, 7.2 | yes | yes | |
| 11.2 | OperatorAlgebraDynamics D1, D2 | yes | yes | |
| 11.3 | OperatorKTheory §7.2 | yes | yes | Green–Julg for compact G |
| 11.3 | OperatorAlgebraDynamics D3 | yes | yes | |
| 11.3 | HilbertModules §3.5 | yes | yes | |
| 11.4 | OperatorKTheory §§2.3, 3.2, 7.2 | yes | yes | |
| 11.4 | OperatorAlgebraDynamics D1 | yes | yes | exactness for invariant ideals |
| 11.5 | OperatorKTheory §7.1 | yes | no | exterior tensoring not stated there (R03) |

- Source locators checked against the text: 12 of Kasparov–Skandalis (Lemma 4.1 and pp. 174–178; Def. 5.1, Prop. 5.3, Prop. 5.5, Def. 5.6, Prop. 5.7, Remark 5.10, Prop. 5.11, p. 184), all correct; KS03 lines 400–470, 590–690, 787–805. None of Higson–Kasparov (75), Guentner–Higson–Trout (13), Chabert–Echterhoff (2).
- Library declarations opened at the pin: `TauCeti.HasHaagerupProperty`, `hasHaagerupProperty_freeGroup`, `not_hasHaagerupProperty_of_relativePropertyT_top`, `hasHaagerupProperty_of_amenable`, `TauCeti.Amenable`, `amenable_iff_exists_sum_tsum_abs_sub_lt`, `TauCeti.CStarAction`, `TauCeti.MulAction.IsCutoff`, `TauCeti.IsCondNegDef`; Mathlib `ProperSMul`, `AffineIsometryEquiv.linearIsometryEquiv`, `EuclideanGeometry.orthogonalProjection` and the seven cited files.
- Cross-roadmap citations resolved on main: 44 rows above; every cited id exists.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else.
- `#check @name` of the four declarations compared with the README: no binder lost. One-tactic probe (`simp`, `rfl`, `infer_instance`) closes neither theorem.
- Downstream use: γ = 1 (§9.3), 6 clauses: metrically proper action → §1.1; A(H) → §5.2; properness → §5.3; b → §9.1; d → §§4.4, 8.4; product in KK^G → OperatorKTheory §7.1 and §7.4. Not statable at the pins (no KK), as the docstring says.
- Downstream use: Baum–Connes with coefficients (§11.5), 7 clauses: a-T-menable Γ → §1.1; RK^Γ(EΓ; B) → §§11.1–11.2; B ⋊ Γ, B ⋊_r Γ → OperatorAlgebraDynamics D1, D2; μ → §11.2; proper coefficients → §11.4; b ⊗ 1_B, d ⊗ 1_B → no provider (R03); λ_B → §10.2. Downstream use: K-amenability (§10.2), 4 clauses: cycle of 1 → §9.3; weak containment → §4.2; full descent → OperatorKTheory §7.2; reduced descent → OperatorKTheory §7.3, not cited (C01).
- Overlap check: read OperatorKTheory, CStarClassification, FactorRigidity, AssemblyMapsAndNovikovConjecture; nothing shared: OperatorKTheory §7.3 owns the K-amenability factorization for free groups only, FactorRigidity §4.1 owns the Haagerup property, AssemblyMapsAndNovikovConjecture excludes the Baum–Connes conjecture; CoarseGeometryOfGroupsDictionary §2.2 owns metric properness of discrete group actions (C04).
- Filed text: none found.

Source independence: 7 passages compared with 1 source (Kasparov–Skandalis), none shared beyond a six-word run inside the definition of M; largest share Higson–Kasparov, 75 of 102 locators; its text and contents could not be read; by the statement numbers the README cites, Layers 2–3, 5, 8, 6, 7, 9 draw on its §§2–3, 4, 5, 6, 7, 8, not in its order, and Layers 1, 4, 10, 11 rest mainly on other sources.
Research link: Kasparov–Skandalis (2003) use A(H), the Dirac extension and Higson–Kasparov's Theorems 6.10 and 7.8 to prove the Novikov conjecture for groups acting on bolic spaces (their §8, read); the README's Summary gives the Baum–Connes conjecture with coefficients for amenable and free groups.
Scope: mainstream mathematics — Higson–Kasparov, Invent. Math. 144 (2001), 23–74 (venue read in the bibliography of Kasparov–Skandalis; Springer DOI); Kasparov–Skandalis, Ann. of Math. 158 (2003), 165–206 (read, header of the article); Guentner–Higson–Trout, Mem. Amer. Math. Soc. 148 (2000) (same bibliography). No statement rests on the author's repository.

## Filed text

Filed text: none found.

## Not verifiable

- Higson–Kasparov, all 75 locators (including those of the sampled §§2.2, 3.2, 4.4, 5.1, 6.3, 6.4, 7.1, 8.2, 9.2, 9.3, 11.5): the article is behind the publisher's paywall and no open copy was found; Kasparov–Skandalis confirms only the numbers of Definitions 6.7 and 7.7 and Theorems 6.10 and 7.8.
- Guentner–Higson–Trout, 13 locators (including those of the sampled §§4.1, 6.3, 11.3): the publisher's page refused the request and no open copy was found.
- Chabert–Echterhoff, 2 locators (§11.3): the journal's host is in no licence class known to the sources service.
- Bekka–Cherix–Valette, Cuntz, Julg–Valette: cited without locators; not opened.
- The repository named in the Provenance section was not opened, so `Suggested.lean` was not compared with it.

## Source issues

- none

## For the human reviewers

- Not tested: Higson–Kasparov carries 75 of 102 locators and could not be read, so the wording and the arrangement of Layers 2, 3, 5–9 were not compared with it.
- Licence: the README's Provenance section names FireflySentinel/bost-conjecture (Apache 2.0, by the pull request's author) as a source; the Lean file was not compared with it. Its headline statements are Higson–Kasparov's.
- Licence: the copyright line of `TauCetiRoadmap/HigsonKasparov/Suggested.lean` (line 2) names a person, not the pull request's account or the project.
