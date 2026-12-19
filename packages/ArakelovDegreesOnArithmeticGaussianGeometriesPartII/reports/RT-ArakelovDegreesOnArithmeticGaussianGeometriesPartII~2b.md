<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39189#issuecomment-7861513316 -->
Red team round 2 pass b (claude) of 57b9d5b

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (read in its files), which maintainers' decision 1 covers for what it carries: the grid lemma, degree defects, filtration heights, three estimates with constants (3 + 4·√3)·π, 96, 5 and 1761, and the asymptotic place, on the mixed alphabet. The headline forms stated here (κ, 24·log 24, factor 3, rich alphabets, every coordinate alphabet) are the roadmap's own; no refereed source found. No cited author is the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 1 source, none shared (the statements and routes of 1.1, 1.2(d), 1.6, 5.2, 6.1, 6.3, 7.4, 8.1 and 8.2, three docstrings of `Suggested.lean` and three Conventions, beside 7 files of AAC26, which is Lean code without prose; none of its identifiers occurs in the README or the Lean file); largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders (MDD, FH, BSF, PP, CG, LDP; it has no table of contents): independent, every layer draws on two to four folders and no layer follows a folder.

**Research link:** Layers 2–8 restate, sharpen and extend the degree-defect calculus, the filtration heights, three height estimates and the asymptotic place of the Alpöge–Anonymous–Claude Lean proofs (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups; rests on seven AAC26 files read and the README's Downstream consumers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: three headline theorems are stated with constants and alphabets that are the roadmap's own; the unrefereed AAC26 carries weaker forms. No finding. Every finding and correction of round 1 is repaired at this head, and the repairs hold: the new section 1.6 was recomputed line by line and is sound, and the sign in the route of 3.1(e) is now right. The statements, routes and Checks of Layers 1–7 were recomputed again and hold; the four theorems of `Suggested.lean` say what the README says. Two small corrections and one format note, none blocking: the list of Mathlib declarations in the supplier contracts was not extended for 1.6, and one bullet of the outlined route of 8.2 asserts two facts without saying what gives them.

Source independence: 15 passages compared with 1 source, none shared (the statements and routes of 1.1, 1.2(d), 1.6, 5.2, 6.1, 6.3, 7.4, 8.1 and 8.2, three docstrings of `Suggested.lean` and three Conventions, beside 7 files of AAC26, which is Lean code without prose; none of its identifiers occurs in the README or the Lean file); largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders (MDD, FH, BSF, PP, CG, LDP; it has no table of contents): independent, every layer draws on two to four folders and no layer follows a folder.

Research link: Layers 2–8 restate, sharpen and extend the degree-defect calculus, the filtration heights, three height estimates and the asymptotic place of the Alpöge–Anonymous–Claude Lean proofs (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups; rests on seven AAC26 files read and the README's Downstream consumers.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (read in its files), which maintainers' decision 1 covers for what it carries: the grid lemma, degree defects, filtration heights, three estimates with constants (3 + 4·√3)·π, 96, 5 and 1761, and the asymptotic place, on the mixed alphabet. The headline forms stated here (κ, 24·log 24, factor 3, rich alphabets, every coordinate alphabet) are the roadmap's own; no refereed source found. No cited author is the pull request's author.

## The findings of round 1 at this head

Each was read in the text at this head.

| round-1 item | status | the repaired passage | checked how |
|---|---|---|---|
| 1a/F01 and 1b/F02 (P2), the route of 3.1(e) gives the reverse inequality | repaired | 3.1, route of (e): "1.2(d) with χ = −deg, which vanishes at ⊤ and ⊥, gives ∫ −deg(disc_(δ,θ)(y)_a) da ≤ ∫ −deg(y_a) da for some θ, which is the claim" | with χ = −deg and D = −∫ deg this reads D(disc) ≤ D(y); the new Check "The offset in (e)" recomputed: for y = 1_U, δ = 2, θ = 0 gives the values y_0 = ⊤ on (−2, 0] and y_2 = ⊥ on (0, 2], so const_0 and D = 0; θ = 1 gives U on (−1, 1], D = −2·deg U |
| 1b/F01 (P2), 8.2 reads an ultralimit of cones as a filtration of the ultraproduct lattice with no section stating it | repaired | new 1.6, "(cls y)_a = ⨅_(b<a) [((y_J)_(lam_J·b))_J]"; 8.2, route: "cls y is its limit of 1.6 … So (i), (ii) and (iii) are 1.6(b), (c) and (d)"; 1.6 is on the *Needs:* line of 8.2 | 1.6 recomputed in full (table below); its eleven supplier sections and five Mathlib declarations opened; the source's level formula has the same shape (AAC26, LDP/WordMatrices/SignIdentityWittVectorCondition.lean, lines 44–48 of that file) |
| 1a/C01, `Alphabet.mixed` used by no statement | repaired | the declaration is gone from `Suggested.lean`; the word occurs once, in a docstring | file read in full |
| 1a/C02, this roadmap's ids under two supplier headings | repaired | "Two statements of Layer 1 above belong with it and are stated in this roadmap, in sections of their own: the grid lemma, with its Layer 8, and grid filtrations, with its Layers 3 and 7"; likewise "Four statements …" | no bare id of this roadmap is left under either heading |
| 1a/C03, "involution" in 7.1(b) | repaired | "a size-preserving permutation σ of the coordinates that carries I ∖ J onto coordinates outside I ∪ J ∪ S ∪ T and fixes every coordinate outside (I ∖ J) ∪ σ(I ∖ J)" | EntropyProfilesAndGaussianModels §2.4(b) gives exactly this; the conjugation step recomputed without σ² = 1 |
| 1a/C04, the Check of 2.4 claimed the constant is met | repaired | "δ(W², [1 \| 1]) = −deg((−1, 1)·W) ≥ 0 by (D2), so the right side is at least log abs(q) + 4·log 2 … with 2·log 2 to spare" | left side ≤ log abs(q) + 2·log 2, right side ≥ log abs(q) + 0 + λ(2) = log abs(q) + 4·log 2 |
| 1a/N01, the consumers' plans read as facts | repaired | "They are planned to assemble the three estimates …" | read |
| 1b/C01, W for the module of N_P in the Check of 4.2 | repaired | "t̄⁻¹ red_P(0) is the whole one-coordinate space of N_P, of rank 1" | read; left side 1 − 0, right side v_P(q) ≥ 1 |
| 1b/C02, quantifier order in the order on words | repaired | "there is one family (g_J) … such that S′_J ⊆ ker(t′_J − t_J·g_J) and g_J·S′_J ⊆ S_J for 𝒰-almost all J and, for every η > 0, the entries of g_J are at most exp(η·s_J) for 𝒰-almost all J" | agrees with the source's order (AAC26, LDP/WordMatrices/WordDiag.lean, lines 36–39 of that file) |
| 1b/C03, 8.2 used 2.1–2.4 without listing them | repaired | *Needs:* of 8.2 now lists 2.1, 2.3 and 2.4; the route shows the computation | recomputed: δ_ℚ(S_J ⊕ W, [1 \| 1/E]) = δ(W ⊕ S_J, [1 \| E]) − log E; the column join with S = W, t = (1) gives δ(W ⊕ S_J, [1 \| E]) = −δ(K, [0 \| 1]) with K = (−E, 1)ᵀ·S_J; the cocycle identity for [0 \| 1] and (−E, 1)ᵀ gives δ(K, [0 \| 1]) = −δ(S_J, (−E, 1)ᵀ); 2.3 with the left inverse (−1, 0), c = E, M = 1 puts this within 2λ(3) of rank(S_J)·log E; so r_1 = 1 + lim (rank S_J − 1) |
| 1b/N01, lines over 100 characters | repaired | no line of `Suggested.lean` exceeds 100 characters | counted |

One repair left a list behind: C01 below. No repair introduced a false statement.

## C01 — The supplier contracts do not list the five Mathlib declarations that 1.6 uses

The section `### From Mathlib` of the supplier contracts lists the declarations used in 1.1, 1.2(d), 1.4, 5.1, 5.2, the Conventions and Layers 2, 6, 7 and 8, and nothing for 1.6, which was added after it. A reader who takes that list as what the roadmap asks of Mathlib misses the compactness and portmanteau statements on which the limit measure of 1.6 rests. All five exist at the pin under the names the route gives: `isCompact_setOfPred_finiteMeasure_le_of_compactSpace` and `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen` in `Mathlib/MeasureTheory/Measure/Prokhorov.lean`, `IsCompact.ultrafilter_le_nhds` in `Mathlib/Topology/Compactness/Compact.lean`, `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto` in `Mathlib/MeasureTheory/Measure/Portmanteau.lean` and `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto` in `Mathlib/MeasureTheory/Measure/FiniteMeasure.lean`. The portmanteau statement for closed sets holds for every filter, so it applies along an ultrafilter that is not countably generated; the one for open sets asks for a normal space and an inner regular limit, which the square [−c, c]² gives. Add one bullet with these five names and files, "used in 1.6".

## C02 — The bullet "The place" of the route of 8.2 asserts that B is convex and restricts Λ "to B" without saying what gives either

The Conventions say that the outlined route of Layer 8 names the steps that carry the difficulty. In the bullet "The place" (README line 973), B is "the closure of the points U(l) above some shifted base word sh_(−φ)(o), which is closed, convex and nonempty", and "Λ is the map of LatticeSystemsWithRealScalingAndPlaces §11.4 restricted to B". The closure is closed and it contains U(o); its convexity is a theorem, and no cited section states it (LatticeSystemsWithRealScalingAndPlaces has convexity only for level sets of val and of ind, §2.3(b) and §12.2(c)). The second clause cannot be read as written: Λ is defined on the L² filtrations of 𝔏, not on X, so it cannot be restricted to B; what the place axioms of §12.2 need is that Λ takes its values in B, which is again a theorem. The source proves both: the realised words above a shifted base word are closed under sums, intersections and shifts, and a criterion for such families gives a closed, convex, nonempty closure (AAC26, LDP/WordMatrices/Points.lean, lines 30–51 of that file), and every Λ(y) lies in that closure (line 101 of that file). Would the author write "Λ is the map of LatticeSystemsWithRealScalingAndPlaces §11.4, which takes its values in B", and name the two facts, with the closure of the realised words under +, ∩ and sh that the source uses, among the steps that carry the difficulty?

## N01 — Two route sentences of 3.2 cite sections of another roadmap as "there"

In the route of 3.2, "(a) … with relabellings by 13.3(c) there" and "(d) … the bracket of §13.1 there" mean LatticeSystemsWithRealScalingAndPlaces §§13.3(c) and 13.1. The *Needs:* line of 3.2 lists both sections in full, so no edge is lost; writing the roadmap's name in the two sentences would keep a reader, and a tool that reads section signs, from taking them for sections of this roadmap.

## Questions for the author

- 1.6, the source note: it says the source "defines the limit through a lemma on ultraproducts of complete rank lattices". The file named applies that lemma (line 26 of that file) and does not state it. Which file states it? I did not find it among the files I opened, so I could not compare its hypotheses with those of 1.6 (every index set, real scales, total ranks bounded by V).
- 8.2 (v) and (vi): as in round 1, the outline does not say with which weights and which error the grid form 6.2(a) applies to χ(U) = δ_ℚ(S₀ ∩ t⁻¹U, t) + deg U. The Conventions declare the route outlined, and I neither confirm nor dispute the step.

## The adversarial pass

One row per statement; both sides were computed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grid lemma | r = 0; chain [0, 1], r = q = 1; K² with χ = −val²; q = 0; induction step | −2^q(q+1)e ≤ 0; left 0.5 + 0.4 + 0.2 + 0 = 1.1, convolution 0.5, 0.4, 0.2, 0, sum 1.1; left −1/2, convolution K², 0, 0, 0, sum −1, fails without error and −5/2 ≤ −1 with error 2; c_1 = S_1 ⊔ S′_1, c_2 = S_1 ⊓ S′_1; leftover terms c^odd_1 = c_1, c^even_(2^q) = c_(2^(q+1)), errors 2·2^(q−1)·q·e + (2^q − 1)·e ≤ 2^q(q+1)e | holds | none |
| 1.1, reindexing and staircase | terms with j′ > i; u_k = S_(k−1), w_k = S′_(n+1−k) | S_(j′) ⊓ S′_0 = S_(j′) ≤ S_i ⊓ S′_0, a term of c_i; supplier identity with m = n + 1 gives S_0 ⊓ S′_0 ⊓ ⨅_(1≤k≤n) (S_k ⊔ S′_(n+1−k)) | holds | none |
| 1.2(a)–(e) | grid (δ, rδ); two lines; χ ≡ 1 off ⊥; 1_ℓ in K² | y_((r+1)δ) = ⊥ since (r+1)δ > R; value K² at 1, ℓ₁ ⊓ ℓ₂ = 0 at 2; integral diverges, sum finite; variance 1/4, 1/2 ≤ 1 | holds | none |
| 1.2(d) | average over θ ∈ [0, δ) | (1/δ)·∫_0^δ δ·Σ_k χ(y_(θ+kδ)) dθ = ∫ χ(y_a) da | holds | none |
| 1.3(a)–(c) | w = const_1 from two lines; w = 1_S; even and odd k | halves const_0, const_1; const_0, 1_S; k = 2i ∈ {−2r+2, …, 2r}, k = 2i − 1 ∈ {−2r+1, …, 2r−1}; d(y°, z°)² = 1/2 + 1/2 − 0 = 1; 0 ≤ 1/4 − 1/4 + 3 | holds | none |
| 1.4(a)–(c) | Ψ = −Λy²/2; sum of the two inequalities | (Ψ(y) + Ψ(z))/2 + Λ(y − z)²/8 = −Λ(y + z)²/8; Λt²/2 ≤ 8ε + a·t, t ≤ a/Λ + ((a/Λ)² + 16ε/Λ)^(1/2) ≤ 2a/Λ + 4(ε/Λ)^(1/2) | holds | none |
| 1.5(a), (b) | coordinate subspaces of ℝ³, m = 2, 3; two lines at angle θ | 2 = 1 + 1; 3 = 1 + 1 + 1; 2·sin²(θ/2) < 1 for θ < π/2 | holds | none |
| 1.6(a) | a ≤ −c; a > c; y_J = const_(−1/(J+1)), lam_J = 1; y_J = const_J | every class ⊤; some class ⊥; classes ⊤ for a < 0 and ⊥ for a ≥ 0, with the meet const_0; ⊤ at every level, condition (4) fails | holds; both negative controls genuine | none |
| 1.6, identification | quadrants (a′, ∞) × (b′, ∞) and [a′, ∞) × [b′, ∞), a′ ↑ a, b′ ↑ b | ν(open) ≤ lim_𝒰 ν_J(closed) ≤ ν(closed), and both ends decrease to ν([a, ∞) × [b, ∞)); mass at a, b ≤ −c is lim_𝒰 val_J(⊤) | holds | none |
| 1.6(b) | y_J = const_(lam_J); y_J = 1_(S_J), lam_J → ∞ | m/lam_J = val_J(⊤) → val(⊤) = m(const_1); ⟨y, y⟩/lam_J² = val(S_J)/lam_J² → 0 = ⟨const_0, const_0⟩ | holds | none |
| 1.6(c) | radius; the inequality; equal ranks | c″ ≤ −2c·lam_J: term b = c′/2 is ⊤ ⊓ ⊤; c″ > 2c·lam_J: b > c·lam_J or c′ − b > c·lam_J; (y_J)_β ⊓ (z_J)_γ ≤ (y_J ∗ z_J)_(β+γ) because the term b = β of each c′ < β + γ has c′ − β < γ; ν{s + t > c′} ≤ lim_𝒰 ν_J{s + t ≥ c′} ≤ ν{s + t ≥ c′}, both → ν{s + t ≥ c} | holds | none |
| 1.6(d) | ξ = 0; ξ = 2, y = const_(lam_J), z = const_0 | const_0 on both sides; 2·val_J(⊤)^(1/2) → 2·val(⊤)^(1/2) = d(const_2, const_0) | holds | none |
| 2.1 definitions and laws | (q); (1/2); column (q, 1)ᵀ; cocycle degrees; determinant law over a common denominator | log abs(q); −log 2; −deg L_q; both sides deg S − deg(S ∩ ker t) − deg(stS) − deg(tS ∩ ker s); log abs(det p₀) − κ·log a = log abs(det p) | holds | none |
| 2.2(a)–(c) | g = (q); X = W ⊕ W; t = (1/2), N = 1/2; ι empty | log abs(q) ≤ log abs(q) + log 2; 0 ≤ 2·log 2; −log 2 ≤ −log 2 + log 2; S = 0 and both sides 0 | holds | none |
| 2.3(a), (b) | constants at (κ, ι) = (1, 0), (0, 1) and ι + κ ≥ 2; t = (1/q), s = (q) | log 2 ≤ 2·log 2; 2·log 2 = 2·log 2; κ·log(1 + ι) ≤ 2m·log m; −rank S·log q − 2λ(2) ≤ −rank S·log q, the wrong variant fails for q > 16 | holds | none |
| 2.4(a)–(c) | S′ = 0; G on K₀; E on K_1; lines | K = (S ∩ ker t) ⊕ 0; G(x, x′) = (x − g·x′, x′) lands in K and is onto; δ_ℚ(K_1, [0 \| 1]) − δ_ℚ(K_x, [0 \| 1]) = rank([0 \| 1]K_1)·log abs(x) + δ_ℚ(K_1, E); cost(G) ≤ ι·log(2 + ι′) + ι′·log 2 ≤ λ(ι + ι′) | holds | none |
| 2.5 | S = S′; W ⊕ 0 and (1, ℓ)·W | log 6 + 2·log 2 = log 24 = 3.178 < 4; 2·log 2 − 2·log 24 < 0 | holds | none |
| 2.6 | e = 0; e = 1, p = (0, 1), (q, 1); division matrix | 0; 0 = 0; within 2·log 2 ≤ 2λ(3); p₂^e·f_(e−2) = p₂^(e−1)·h_(e−1) + p₁·p₂^(e−2)·h_e | holds | none |
| 2.7(a)–(c) | roles in 2.4(b); z = 1_U; constants | g = [1 \| g], S′ = X, t′ = [t \| tg], images tS; (1 + rank U) − 1 = rank U; λ(ι+ι′) + 2λ(2ι+ι′) ≤ 3λ(2ι+ι′); 6R·λ(4R+1) ≤ 6R·5R·4·log(2R) for R ≥ 1 (8R + 2 ≤ 16R⁴) | holds | none |
| 3.1(a)–(f) | const_c; 1_U; trunc_(1/2)(1_U); disc_(2,0)(1_U), disc_(2,1)(1_U) | 0; −deg U; −deg(U)/2; 0 and −2·deg U | holds | none |
| 3.2–3.4 | t = 1, 0; S ⊆ S′; n = shift_c(o); trivial ν; shifts | 0 ≤ 0 twice; equality; deg_ν(W) = c·log ℓ ≠ 0 while D_ν(const_0) = 0; (a) is Σ_s log ℓ·ldef_ℓ ≤ gdef; both sides of 3.4(d) vanish | holds | none |
| 4.1, 4.2 | Λ = W^κ; t = 0; t = (q), P dividing q | −card κ·log N − 3λ ≤ 0 twice; 2λ(ι+2κ) + (ι+κ)·log 2 ≤ 3λ(ι+2κ); 1 − 0 ≤ v_P(q) | holds | none |
| 5.1 | tent of width η, δ = 1; indicator of [−1/2, 1/2], θ = 1/2; the two points | 1 ≤ η/2 + 1 and 1 ≤ η/4 + 1; 2 = 1 + 1; δ·(f(a) + f(a+δ)) ≤ (m−a)·f(a) + (a+δ−m)·f(a+δ) + δ·f(m) | holds | none |
| 5.2(a)–(c) | x = zero; A = 0; κ numerically | T = const_(max(c, −A)) with c = θ − δ⌈θ/δ⌉; const_0; ∫_0^∞ h(P(Z ≥ u)) du = 0.90320, κ = 1.80639; 2·h(P(Z ≥ 1)) = 0.87487 ≥ log 2; 2·log 2 + 4·3^(1/2) = 8.3145; (3 + 4·3^(1/2))·π = 31.190; sup of s·(1 − 2·log s) is 2·e^(−1/2) = 1.213 ≤ 2 | holds | none |
| 6.1(a)–(d) | a = c − (i−j)δ attains the term j; i ≤ −2r; vector spaces in (b); ξ = 0 | ⌈a/δ⌉ = j and ⌈(c−a)/δ⌉ = i − j; rel(o, o) = 0; dim(S+S′) + dim(S∩S′) − dim(K+K′) − dim(K∩K′) on both sides; integrand 0 | holds | none |
| 6.2 | χ̃ on valued pairs; q least with 2r ≤ 2^q; χ ≡ 1 off 0 | the χ̃ inequality minus the hypothesis is the identity 6.1(b); 4(3 + log₂ρ) ≤ 24·log(2ρ) for ρ ≥ 1 (12 ≤ 16.6 at ρ = 1); 1 ≤ 1 + χ(S ∩ S′) | holds | none |
| 6.3, 6.4 | constants; signs with weight −1; const_0 | 24·log 24 = 76.273 < 96; χ̃ = h + rel, conclusion b_y + b_z − sci ≤ b_(y⊞z); b_z − sci ≤ b_z | holds | none |
| 7.1(a)–(c) | σ(T) ∩ (I ∖ J); the limit step; I ∩ J = ∅ | elements of T ∖ (I ∖ J) are fixed by σ, those of T ∩ (I ∖ J) leave I; d(g·q, q) ≤ 2·d(s·q, q) ≤ 4·d(q_S, q); X_I ∩ X_J = X_∅ | holds | none |
| 7.2, 7.3 | y = z = const_0; B = 1; upper bound of Ψ_s; d(y°, const_γ)² | −ε₀ ≤ 0; I_∅ = ∅; B·a·x − Λx²/2 ≤ (B·a)²/(2Λ); ‖y°‖² + γ² | holds | none |
| 7.4 | B = 0; a ≤ 1 or R = 0; main case; B^(3/4) against B | vacuous; B·R ≤ C·B^(3/2)·R·log 2 for C ≥ 2; B·a·t ≤ β·a·ϱ + 8β^(3/2)·(a·ϱ·ε/2)^(1/2) ≤ 2β·a·ϱ + 8β²·ε; 3β·a²·R/N ≤ (3/2)·R; 2RN ≤ 6·R·B·a² ≤ (2 + R·B·a)⁴; 3β + (27/2)β²R ≤ 33β²R·log 3; 18·24·log 24 + 33 = 1405.92 < 1761; 3·B^(3/4) < B iff B > 81 | holds | none |
| 8.1 | base word, φ ≤ 0 and φ > 0; κ empty; (r3) and (r2) from the definition; (r8); s_J | 0 and φ, so max(0, φ), the model value at the tag 0; 0; shifting by ϑ adds card ρ·ϑ·s_J + o(s_J), and the extra block of (r2) has entries e_J(−φ′)/e_J(−φ) ≤ about 1 exactly when φ ≤ φ′; log e − (m_J + 1)·log 2 ≤ δ_ℚ ≤ log e + 2λ(m_J + 2); c₀ > 0 is forced and log u_J ≥ lam_J²/c₀ → ∞ | the definitions agree with the axioms' signs | none |
| 8.2 | admissible gives bounded; y = const_0 in (v); z = const_k in (v) | ⊤ at a ≤ −c·lam_J, ⊥ at a > c·lam_J; a = 0 and b_(const_0) = 0; a ≈ Σ_i rank(y_i)·(R − k)·log abs(x) = 0 at R = k, and ev(const_k) = o | statement consistent; route outlined | C02 |
| `sum_sub_le_sum_gridConvolution` | r = q = 0 | −e ≤ 0, with e ≥ 0 from `hsup` at ⊥ | equals 1.1 | none |
| `filtrationHeight_trunc_disc_le` | τ = 0; left-continuity of `filtrationTrunc` and `filtrationDisc`; ⊤ and ⊥ as values | ⊤ for a ≤ 0, ⊥ after; cells (θ + (k−1)δ, θ + kδ]; W^1 is the preimage of 0 under the zero matrix, so it lies in every generated family | equals 5.2(a), (b) | none |
| `filtrationHeight_supConv_add_le` | y = z = const_0, δ = R | 0 + 0 ≤ 0 + 0 + C′·R·log 2 | equals 6.3 with its finiteness | none |
| `neg_changedFiltrationHeight_le` | B = 0; supp = ∅ | no map into `Fin 0`; −D(y) ≤ 0 ≤ right side, since `hsize` gives 0 ≤ a | equals 7.4 | none |
| `centredNorm`, `placePairing`, `filtrationLattice` | y° against const_0; the ray; closed against distinguished bounds | 2·∫_0^∞ a·val(y°_a) da + 2·∫_(−∞)^0 abs(a)·(1 − val(y°_a)) da, the second moment; (t·y°)_a = y_(a/t + m(y)), and (d(o, F)² − d(n, F)²)/(2t) is the supplier's layer formula; n(s) is a lattice, hence closed, so the infimum over closed upper bounds is n(s) | agree with the suppliers | none |

## Declarations of `Suggested.lean`

The file has no `variable`, `include`, `open … in` or section binder: every declaration carries its binders in its own signature, so none can be lost. I ran no Lean in this pass; the elaborated types recorded for the 86 named declarations were read beside the README for the 19 below.

| declaration | README | context | compared |
|---|---|---|---|
| 67 restated supplier definitions and one instance (`relRank` … `latticeDist`) | Conventions, *Formal statements* | own binders | each body equals, after whitespace normalisation, the body in a supplier's companion file at its current head (script; `HasGaussianQuadrants` and `constFiltration` differ from one supplier only in the name of a type variable) |
| `filtrationLattice`, `firstMoment`, `centredNorm`, `placePairing` | Conventions | own binders | written from LatticeSystemsWithRealScalingAndPlaces §§11.2, 12.2, 12.3 and ContinuousRankLatticesAndFiltrations §§4.3, 7.2; formulas recomputed (table above) |
| `IsFinitelyStepGenerated` | Conventions, fsg | `A`, `relM`, `e`, `F` | L², finite range, every `(y a)^1` in the family generated by the steps |
| `IsOnGrid` | Conventions, grids | `δ R : ℝ` | the three clauses of the README; `IsOnGrid 1 R` for integer steps within R |
| `filtrationTrunc`, `filtrationDisc` | Conventions | none | ⊤, y_a, ⊥ at −τ, τ; y_(θ + δ⌈(a − θ)/δ⌉) |
| `gaussianStepConstant` | Conventions, κ | none | ∫ h(P(Z ≥ u)) du with `Ici u` |
| `sum_sub_le_sum_gridConvolution` | 1.1 | modular lattice with ⊥, `Sublattice` | ranges `Ioc (−r) r`, `Ioc (−2r) (2r)`, `Icc (−r) r` as in 1.1 |
| `filtrationHeight` | 3.1 | `deg`, `e` | −∫ deg((y_a)^1) da |
| `changedFiltrationHeight` | 3.3 | `supp : Finset Nat.Primes`, points `n ℓ` | D(y) − Σ_(ℓ ∈ supp) log ℓ·`placePairing` at `r ℓ Unit` |
| `…filtrationHeight_trunc_disc_le` | 5.2(a), (b) | geometry `h`, degree `hdeg`, `hx` on `I`, `0 < δ`, `0 ≤ τ` | fsg and D(T) ≤ κ·⟨x, x⟩_I^(1/2) + δ·log 2 |
| `boxDefect` | 6.1 | one realisation | lower integral of the infimum over `Finset ℝ` |
| `…filtrationHeight_supConv_add_le` | 6.3 | `0 < δ ≤ R`, both on the grid, `24·log 24 ≤ C′` | the sum over primes is finite, then the inequality |
| `Alphabet.IsRich`, `Alphabet.HasConstantInvariantFiltrations`, `Alphabet.fixingRenamings` | Layer 7, 7.1 | `A` | each size at infinitely many coordinates; invariant L² filtrations are const_(m(y)); finite renamings agreeing with ω on I |
| `…neg_changedFiltrationHeight_le` | 7.4 | `hA`, `hinv`, `hI`, `hg`, `hn`, `hfix`, `hsize`, `18·(24·log 24) + 33 ≤ C′` | (i), (ii) and the bound with `(B : ℝ) ^ (3/4)`, `(B : ℝ) ^ (3/2)` |

Headline theorems of the README: the grid lemma 1.1, the Gaussian step estimate 5.2, the box-sum inequality 6.3, the invariance estimate 7.4 and the asymptotic place 8.2. The first four are stated; 8.2 is named in the module docstring as not statable, for want of a carrier for places (the set B with the map Λ and their axioms), which I confirm: the suppliers' companion files state the pairing theorems for B = X only. No stand-in is stated and no declaration is padding.

## Supplier citations

Suppliers were read at the heads of their open pull requests where they have one, CATZeroSpaces on main, and ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII as packages on the board; the second of these is a text its own package marks as unsubmitted, so its two citations rest on a text that may still change. All are earlier in the merge order. Every row was resolved again in this round, and the statement of each cited section was read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | open head | yes | ⨆ (u_i ⊓ w_i) = ⨅ (u_(i+1) ⊔ w_i) in a modular lattice; reindexing of 1.1 recomputed |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.2 | open head | yes | const_c, 1_S, shift_c(x)_a = x_(a−c), finite-step filtrations |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | (t·x)_a = x_(a/t), 0·x = const_0; truncation; discretisation with value x_(θ + δ⌈(a − θ)/δ⌉) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x |
| 1.2 | ContinuousRankLatticesAndFiltrations §4.3 | open head | yes | (a) mass val(⊤), marginals; m and M defined here |
| 1.2 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | (c) second moment, d² = M(x, x) + M(y, y) − 2M(x, y) |
| 1.2 | ContinuousRankLatticesAndFiltrations §7.1 | open head | yes | the formula of ∗; μ_(x∗y) the image of ν under s + t; val((x ∗ y)_c) = ν{s + t ≥ c} |
| 1.2 | ContinuousRankLatticesAndFiltrations §7.2 | open head | yes | (a) shifts, (b) first moments add, m(shift_c x) = m(x) + c·val(⊤), (d) centring at total rank 1 |
| 1.3 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | (t·x)_a = x_(a/t), 0·x = const_0; truncation; discretisation with value x_(θ + δ⌈(a − θ)/δ⌉) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x |
| 1.3 | ContinuousRankLatticesAndFiltrations §4.4 | open head | yes | ν of reparametrised filtrations is the image measure; scaling |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | (c) second moment, d² = M(x, x) + M(y, y) − 2M(x, y) |
| 1.3 | ContinuousRankLatticesAndFiltrations §7.2 | open head | yes | (a) shifts, (b) first moments add, m(shift_c x) = m(x) + c·val(⊤), (d) centring at total rank 1 |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | open head | yes | (c) the midpoint (1/2)·(x ∗ y) of finite-step x, y is a CN point |
| 1.5 | CATZeroSpaces §1.1 | main | yes | CN characterisation of CAT(0) on complete spaces; Hadamard space in its Conventions |
| 1.5 | CATZeroSpaces §3.3 | main | yes | unique nearest point in a complete convex set; Pythagoras inequality |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | open head | yes | d(y, C)² ≤ d(y, A)² + d(y, B)² for C ⊇ proj_A(B), A closed convex nonempty |
| 1.6 | ContinuousRankLatticesAndFiltrations §1.1 | open head | yes | (ii) a < b implies val(a) < val(b); continuous rank lattices |
| 1.6 | ContinuousRankLatticesAndFiltrations §1.3 | open head | yes | (b) val of directed joins and codirected meets; (d) completeness |
| 1.6 | ContinuousRankLatticesAndFiltrations §3.1 | open head | yes | conditions (1)–(6) |
| 1.6 | ContinuousRankLatticesAndFiltrations §3.2 | open head | yes | const_c, 1_S, shift_c(x)_a = x_(a−c), finite-step filtrations |
| 1.6 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | (t·x)_a = x_(a/t), 0·x = const_0; truncation; discretisation with value x_(θ + δ⌈(a − θ)/δ⌉) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x |
| 1.6 | ContinuousRankLatticesAndFiltrations §4.2 | open head | yes | exactly one finite measure with ν(Q(a, b)) = val(x_a ⊓ y_b) |
| 1.6 | ContinuousRankLatticesAndFiltrations §4.3 | open head | yes | (a) mass val(⊤), marginals; m and M defined here |
| 1.6 | ContinuousRankLatticesAndFiltrations §4.4 | open head | yes | ν of reparametrised filtrations is the image measure; scaling |
| 1.6 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | (c) second moment, d² = M(x, x) + M(y, y) − 2M(x, y) |
| 1.6 | ContinuousRankLatticesAndFiltrations §7.1 | open head | yes | the formula of ∗; μ_(x∗y) the image of ν under s + t; val((x ∗ y)_c) = ν{s + t ≥ c} |
| 1.6 | ContinuousRankLatticesAndFiltrations §11.4 | open head | yes | every ultrafilter, total ranks bounded on a member, coordinatewise operations, val = lim_𝒰 val_i |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | open head | yes | gdef, jdef; (a) restriction, cocycle, integral left inverses; (b) direct sums, 𝒢, gdef = 0 with an integral left inverse; Checks give log ℓ and log abs(q) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | open head | yes | (a) gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q); ldef_ℓ(p·t, S) = ldef_ℓ(t, S) + v_ℓ(det p) when tS = W^κ; (b) residue laws |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | the action of 𝒢 on L² filtrations by isometries fixing const_c, commuting with ∗, dilations, shifts; step family mapped onto itself |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | open head | yes | direct sums, products, powers, column images |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.4 | open head | yes | generated families |
| 2.1 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | rank–nullity rank(A) = rank(tA) + rank(A ∩ ker t); rel(A, B) = rank(A) − rank(A ∩ B) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | open head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; for (q, 1): within 2·log 2 of −log abs(q) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | open head | yes | step subspaces, the step family, its closure under ∩, +, images, preimages, and *Stability under 𝒢* on every coordinate alphabet |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | open head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; for (q, 1): within 2·log 2 of −log abs(q) |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | rank–nullity rank(A) = rank(tA) + rank(A ∩ ker t); rel(A, B) = rank(A) − rank(A ∩ B) |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.1 | open head | yes | (a) restriction, (b) cocycle identity for ldef_r, in [0, ∞] |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.2 | open head | yes | (a) split maps with left inverses over A; (b) jdef_r = ldef_r([1 | 1], S ⊕ S′), symmetric, 0 for nested pairs |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | open head | yes | gdef, jdef; (a) restriction, cocycle, integral left inverses; (b) direct sums, 𝒢, gdef = 0 with an integral left inverse; Checks give log ℓ and log abs(q) |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | open head | yes | (a) left inverses, (c) direct sums, (d) invariance, (e) scalars, (f) determinants |
| 2.4 | ArithmeticGaussianGeometries §2.1 | board package | yes | (R1)–(R4); (a) r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law; (d) r(W^ι) = o^ι at mass 1 |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | rank–nullity rank(A) = rank(tA) + rank(A ∩ ker t); rel(A, B) = rank(A) − rank(A ∩ B) |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | open head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; for (q, 1): within 2·log 2 of −log abs(q) |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | open head | yes | gdef, jdef; (a) restriction, cocycle, integral left inverses; (b) direct sums, 𝒢, gdef = 0 with an integral left inverse; Checks give log ℓ and log abs(q) |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | open head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; for (q, 1): within 2·log 2 of −log abs(q) |
| 2.6 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | open head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; for (q, 1): within 2·log 2 of −log abs(q) |
| 2.7 | ContinuousRankLatticesAndFiltrations §3.2 | open head | yes | const_c, 1_S, shift_c(x)_a = x_(a−c), finite-step filtrations |
| 2.7 | ContinuousRankLatticesAndFiltrations §8.1 | open head | yes | (b) M(1_⊤, x) = m(x), layer-cake form; ID_deg |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 3.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | the action of 𝒢 on L² filtrations by isometries fixing const_c, commuting with ∗, dilations, shifts; step family mapped onto itself |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | open head | yes | (d) rank-preserving automorphisms act on 𝔉(Sub(ι)) by isometries fixing const_0, commuting with dilations and ∗ |
| 3.1 | ContinuousRankLatticesAndFiltrations §3.2 | open head | yes | const_c, 1_S, shift_c(x)_a = x_(a−c), finite-step filtrations |
| 3.1 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | (t·x)_a = x_(a/t), 0·x = const_0; truncation; discretisation with value x_(θ + δ⌈(a − θ)/δ⌉) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x |
| 3.1 | ContinuousRankLatticesAndFiltrations §8.1 | open head | yes | (b) M(1_⊤, x) = m(x), layer-cake form; ID_deg |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | open head | yes | step subspaces, the step family, its closure under ∩, +, images, preimages, and *Stability under 𝒢* on every coordinate alphabet |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | open head | yes | (a): a system over R′ read over R has the same subspaces, rel, rank and mass |
| 3.2 | ArithmeticGaussianGeometries §2.1 | board package | yes | (R1)–(R4); (a) r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law; (d) r(W^ι) = o^ι at mass 1 |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | open head | yes | actions preserve rel, ind, purity, local rank and every scale_t |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.1 | open head | yes | the bracket and h(S, n), a real number |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.2 | open head | yes | (a) h(S, o) = 0, h(0, n) = 0, h(o^ι, n) = card ι·ind n; (c) direct sums |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.3 | open head | yes | (a) sums, (b) maps, (c) split images, under the finiteness the routes of 3.2 supply; routes of (a), (b) outlined there |
| 3.3 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3)–(A21) incl. (A5), (A7), (A12), (A13); finitely step-generated filtrations |
| 3.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §8.2 | open head | yes | Γ acts on X by isometries fixing o |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §13.2 | open head | yes | (a) h(S, o) = 0, h(0, n) = 0, h(o^ι, n) = card ι·ind n; (c) direct sums |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §13.5 | open head | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0; abs(h) bounded; route outlined there |
| 3.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3)–(A21) incl. (A5), (A7), (A12), (A13); finitely step-generated filtrations |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.2 | open head | yes | (a) ev_ℓ(g·y) = g·ev_ℓ(y), b^ℓ_(g·z)(g·n) = b^ℓ_z(n); (b) invariant filtrations constant on the mixed alphabet |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | open head | yes | (a) b_y(o) = 0, shift invariance; (b) ‖y°‖-Lipschitz; (c) the mixed bound |
| 4.2 | ArithmeticGaussianGeometriesPartII §4.1 | open head | yes | (N1)–(N5); (a) red(W^ι) = W^ι, red(0) = 0 |
| 4.2 | ArithmeticGaussianGeometriesPartII §5.3 | open head | yes | (a) gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q); ldef_ℓ(p·t, S) = ldef_ℓ(t, S) + v_ℓ(det p) when tS = W^κ; (b) residue laws |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | open head | yes | rank–nullity rank(A) = rank(tA) + rank(A ∩ ker t); rel(A, B) = rank(A) − rank(A ∩ B) |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 5.2 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3)–(A21) incl. (A5), (A7), (A12), (A13); finitely step-generated filtrations |
| 5.2 | EntropyProfilesAndGaussianModels §4.1 | open head | yes | filtrations on I |
| 5.2 | EntropyProfilesAndGaussianModels §4.3 | open head | yes | supports |
| 5.2 | EntropyProfilesAndGaussianModels §5.4 | open head | yes | ‖x‖ = ⟨x, x⟩_I^(1/2), independent of I |
| 5.2 | EntropyProfilesAndGaussianModels §8.5 | open head | yes | closure conditions; finitely supported filtrations satisfy them |
| 5.2 | EntropyProfilesAndGaussianModels §10.3 | open head | yes | F(zero) = const_0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | open head | yes | (a) m(F x) = 0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | open head | yes | (t·x)_a = x_(a/t), 0·x = const_0; truncation; discretisation with value x_(θ + δ⌈(a − θ)/δ⌉) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.2 | open head | yes | (a) split maps with left inverses over A; (b) jdef_r = ldef_r([1 | 1], S ⊕ S′), symmetric, 0 for nested pairs |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | open head | yes | gdef, jdef; (a) restriction, cocycle, integral left inverses; (b) direct sums, 𝒢, gdef = 0 with an integral left inverse; Checks give log ℓ and log abs(q) |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | open head | yes | (D1)–(D8); (D6) deg U ≥ −h(rank U), (D7), (D8) with the signs used |
| 6.1 | ArithmeticGaussianGeometries §2.1 | board package | yes | (R1)–(R4); (a) r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law; (d) r(W^ι) = o^ι at mass 1 |
| 6.1 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3)–(A21) incl. (A5), (A7), (A12), (A13); finitely step-generated filtrations |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §3.3 | open head | yes | (a) rel(Y, D) = rel(pY, pD) + rel(Y ∩ ker p, D ∩ ker p) |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §4.1 | open head | yes | (C1) C(ι) a sublattice closed under images, S ∩ t⁻¹B and ⊕ |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | open head | yes | (a) shifts, (b) first moments add, m(shift_c x) = m(x) + c·val(⊤), (d) centring at total rank 1 |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.1 | open head | yes | submodule systems; Sub(ι) a bounded sublattice of the submodules |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.1 | open head | yes | axioms (i)–(iv); rel increasing in A, decreasing in B |
| 6.2 | ArithmeticGaussianGeometries §2.1 | board package | yes | (R1)–(R4); (a) r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law; (d) r(W^ι) = o^ι at mass 1 |
| 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | open head | yes | (a) deg 0 = deg W^ι = 0; (b) products; (c) −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| 6.4 | ArithmeticGaussianGeometriesPartII §5.1 | open head | yes | (A3)–(A21) incl. (A5), (A7), (A12), (A13); finitely step-generated filtrations |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §12.2 | open head | yes | places; (a) a closed system with a realisation is a place with B = X |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §13.5 | open head | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0; abs(h) bounded; route outlined there |
| 7.1 | EntropyProfilesAndGaussianModels §1.1 | open head | yes | coordinate alphabets; on the mixed alphabet every size occurs at infinitely many coordinates |
| 7.1 | EntropyProfilesAndGaussianModels §2.1 | open head | yes | renamings on I; 𝒢 the renamings on some finite I |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | open head | yes | (a) subgroups; (d) a renaming on I fixes what is supported off I |
| 7.1 | EntropyProfilesAndGaussianModels §2.4 | open head | yes | (a) r_σ a renaming on S, a homomorphism; (b) extension to a size-preserving permutation fixing everything outside I ∪ ι(I) |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §2.1 | open head | yes | (a) isometries carry projections to projections; (b) decreasing families, also directed |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §2.3 | open head | yes | (a) fixed sets closed and convex; (b) a fixed point q with d(q, x) ≤ r |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | the action of 𝒢 on L² filtrations by isometries fixing const_c, commuting with ∗, dilations, shifts; step family mapped onto itself |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | open head | yes | (d) rank-preserving automorphisms act on 𝔉(Sub(ι)) by isometries fixing const_0, commuting with dilations and ∗ |
| 7.2 | ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | open head | yes | step subspaces, the step family, its closure under ∩, +, images, preimages, and *Stability under 𝒢* on every coordinate alphabet |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §2.2 | open head | yes | the L² points form a complete CAT(0) space |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | open head | yes | (b) the L² filtrations are the L² points, with the distance of ContinuousRankLatticesAndFiltrations §5.1 |
| 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2 | open head | yes | the action of 𝒢 on L² filtrations by isometries fixing const_c, commuting with ∗, dilations, shifts; step family mapped onto itself |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | open head | yes | (d) rank-preserving automorphisms act on 𝔉(Sub(ι)) by isometries fixing const_0, commuting with dilations and ∗ |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | (c) second moment, d² = M(x, x) + M(y, y) − 2M(x, y) |
| 7.4 | LatticeSystemsWithRealScalingAndPlaces §8.2 | open head | yes | Γ acts on X by isometries fixing o |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | open head | yes | the twelve axioms (s1)–(s4), (r1)–(r8); model value max(0, φ + x₀) |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | open head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; for (q, 1): within 2·log 2 of −log abs(q) |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | open head | yes | (1)–(5); rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l), U(o_φ) = scale_φ(o) |
| 8.2 | ContinuousRankLatticesAndFiltrations §11.4 | open head | yes | every ultrafilter, total ranks bounded on a member, coordinatewise operations, val = lim_𝒰 val_i |
| 8.2 | ContinuousRankLatticesAndFiltrations §11.5 | open head | yes | (b) each Sub_N(ι) is the ultraproduct of the Sub_(M_i)(ι); rank the 𝒰-limit |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | open head | yes | Γ acts on X by isometries fixing o |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §11.4 | open head | yes | (c) the map Λ, 1-Lipschitz, Λ(y) = n(y) |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §12.2 | open head | yes | places; (a) a closed system with a realisation is a place with B = X |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §12.4 | open head | yes | ev(σ(y)) = g(ev y) and b_(σ(y))(g(n)) = b_y(n) |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §13.5 | open head | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0; abs(h) bounded; route outlined there |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §4.2 | board package (unsubmitted text) | yes | a homomorphism to Aut(C) from maps of a densely generating family; action on X fixing o |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §5.3 | board package (unsubmitted text) | yes | symmetries ψ_g preserving r_φ give Φ_g with Φ_g(U(x)) = U(ψ_g(x)) |

Citations outside the *Needs:* lines were resolved as well: ArakelovGeometryAndAbelianHeights §1.3 on main; SlopesOfHermitianVectorBundles §§1.4, 1.5 and 2.4 at its open head, named as a comparison only; LatticeSystemsWithRealScalingAndPlaces §11.2 for the formal statements; ContinuousRankLatticesAndFiltrations §10.3 and ContinuousRankLatticesAndFiltrationsPartII §7.2 in the Conventions.

## Dependency check

    depcheck: 48 roadmaps, 170 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The roadmap stands in the merge order right after ArakelovDegreesOnArithmeticGaussianGeometries, its last supplier.

## Verified sound

- Declarations read: 87 of 87 (86 named and one instance); the 67 restated supplier definitions and the instance compared mechanically with the companion files at the current heads, 19 own declarations read against the README.
- Targets read: all 31 sections (1.1–1.6, 2.1–2.7, 3.1–3.4, 4.1, 4.2, 5.1, 5.2, 6.1–6.4, 7.1–7.4, 8.1, 8.2), the Conventions, the scope and the supplier contracts. The routes of Layers 1–7 and of 1.6 were recomputed step by step, with every constant.
- Checks tested: 86 Check bullets read; those of Layers 1–7, 1.6 and 8.1 recomputed, none false and none vacuous. The four Checks of 1.6 separate the definition from its two plausible wrong variants (no meet over b < a; no radius). The three Checks of 8.2 are consistency statements.
- Locators verified: 7 files of AAC26 opened in this round, none with `sorry` or an axiom. MDD/ScalarColumnImage.lean: λ, den, the grid predicate, ht (AAC26 lines 17–24), the box defect (29–31), changes of integral structure (37–40), D, δ, δ_ℚ, S₀, t_R, the quantity a, deg_ν, D_ν, pl (61–76), the three estimates with a constant C, the factor 5 and the mixed alphabet (80–92), admissibility and the data and six properties of the asymptotic place (163–193). MDD/InfLeOfRightLeInfLeOfLeftLe.lean: the grid lemma with the error 2^q·(q + 1)·e (lines 242–247 of that file). FH/StepBound.lean: 1.2(d) with χ ≥ 0 on the values of y (lines 75–77). LDP/WordMatrices/SignIdentityWittVectorCondition.lean: the limit, its level formula and (b)–(d) of 1.6 (lines 25–26, 44–48, 67–106). LDP/WordMatrices/WordDiag.lean: words, the order with one family g, the functional (lines 24–39, 106–115). LDP/WordMatrices/Points.lean: B and its convexity (lines 43–51). LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean: the hypotheses of Layer 8 and s_J → ∞ (lines 20–36). Each agrees with what the README attributes to the source, including which forms are "this roadmap's".
- Sibling citations checked: 132 rows for the 31 *Needs:* lines, all found and all stating what is used.
- Library declarations opened at the pins: the five of 1.6 (C01), `MeasureTheory.exists_le_setAverage`, `Real.le_sqrt_of_sq_le`, `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`, `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `tsum_eq_iSup_sum`, `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (value 3·v²). No pinned declaration states a target of this roadmap; Tau Ceti has a fourth-moment bound for a Gaussian tail integral, which is not the tail probability bound of 5.2(c).
- Ownership: searched the roadmaps on main and at the open heads for limits of filtrations in ultraproducts, the grid lemma for approximately supermodular functions, box defects, filtration heights and coordinate subgroups. No other roadmap states them. ContinuousRankLatticesAndFiltrationsPartII lists the comparison of the ultralimit of cones with the cone of the ultraproduct lattice as not in it, and ContinuousRankLatticesAndFiltrations leaves ultralimits of filtrations to its Part II, so 1.6 is stated here with the sentence saying where it belongs. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap: all are in this roadmap's namespace.
- Additions: the six planned supplier statements are sections 1.1–1.6 of this roadmap, each with the sentence naming the roadmap and layer it belongs with; both homes are roadmaps that are still pull requests, so no unit is added elsewhere. No gap is left in the text. The pull request changes nothing outside the package folder.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no `#check` or `#eval`, no pull-request numbers, no process words, no machine paths, no extraction line numbers in the README or the Lean file; every section has a locator.

## Not verifiable

- 8.1 and 8.2 beyond their statements and Checks. The routes are outlines by the README's own account. I checked the boundedness step, (r1), (r2), (r3) and (r8) from Layer 2, the rank computation of the bullet "The lattice", that (i)–(iii) are 1.6, and the statement of 8.2 field by field against the source's structure. The laws (r4)–(r7), the properties (iv)–(vi), and that the statement holds on every coordinate alphabet and not only on the mixed one, as the source proves it, rest on the outline.
- LatticeSystemsWithRealScalingAndPlaces §§13.3(a), 13.3(b) and 13.5, on which 3.2–3.4 and 6.4 rest: their routes are outlined in their own roadmap, as the README says; their statements were read.
- RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3: read in a package text marked as unsubmitted.
- Elaboration: no Lean was run in this pass.
- The other 27 files of AAC26 that the README names were not opened in this round.

## Source issues

- none

## For the human reviewers

- Scope: 5.2 with κ, 6.3 with 24·log 24, 7.4 with the factor 3 on rich alphabets and 8.2 on every coordinate alphabet are forms the README calls "this roadmap's"; AAC26 carries weaker forms. Does decision 1 cover them?
- Licence: the conclusion of `sum_sub_le_sum_gridConvolution`, the body of `IsOnGrid` and the integrand of `boxDefect` have the expressions of AAC26 (MDD/InfLeOfRightLeInfLeOfLeftLe.lean lines 246–247; MDD/ScalarColumnImage.lean, AAC26 lines 22–23, 29–31) under other names; the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "57b9d5bc98d932d21c599c575d61ea039c70f373", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
