# Review of DivisorClassesOnSurfacesOverFiniteFields (pull request #8015 at 5657388)
**Verdict:** accepted

**Summary.** Accepted: no finding. The mathematics checked out (sampled locators at their printed pages, every supplier citation, the two supplier additions JacobianChallenge §E.8 and SchemeAndStackFoundations §2.26), and the empty `Suggested.lean` is justified by the reasons its docstring gives, which I checked at the pins. Four small corrections (an id collision of the §2.26 addition with three other open pull requests, a Geisser–Suzuki locator that misses the completed L-function, a Check that needs `ℓ ≠ char k`, and a description sentence about `Suggested.lean`) and one format note; none blocks. One licence question is left for the human reviewers.

## C01 — SchemeAndStackFoundations §2.26 is also the id of different sections added by three other open pull requests

#7673 adds a §2.26 (the ℓ-adic Kummer sequence and the Tate module of the Brauer group), #7685 adds §§2.26–2.29 (étale direct images along integral morphisms, and so on), and #7710 adds a §2.26 (the two-lattice sequence), all to the same layer of SchemeAndStackFoundations. This pull request adds its own §2.26 (universe invariance of sheaf cohomology) and cites it from §10.2: on its *Needs:* line (line 1637), in the text of §10.2 (b) (line 1626), in the Dependencies of Layer 10 (line 1951), in Scope and ownership (line 2055) and in the supplier contract (line 2160). Whichever of these pull requests merges second renumbers its addition and its citations. The description's merge order has all three merging before this one. If they do, this addition takes the first id after theirs that is still free, and those five citations change with it.

## C02 — The Geisser–Suzuki locator of §4.3 points to the partial L-function, not the one with all Euler factors

§4.3 defines `L(A, s)` over all places, with local factors on inertia invariants. Its locator line (line 873) cites "GS20, §2", but GS20 §2 defines `P_v` only at places of good reduction and the partial `L(U, A, s)`. The completed `L(A, s)`, with `P_v` on `H¹^{I_v}` at every place, opens GS20 §4 (before Proposition 4.1). OAI26TCD §1.2 itself cites GS20 §§2 and 4 there. Writing "GS20, §§2 and 4" would make the locator cover the definition.

## C03 — The Check of §10.2 holds only when `ℓ ≠ char k`

The Check at line 1644 says that on `ℙ¹_k̄` the inclusion of `μ_(ℓ^(n+1))` into `𝔾_m`, multiplied by `ℓ`, is nonzero for `n + 1 ≥ 2`. When `char k = ℓ` this fails. On the reduced `ℙ¹_k̄`, a unit `u` with `u^(ℓ^(n+1)) = 1` satisfies `(u − 1)^(ℓ^(n+1)) = 0`, so `u = 1`, the kernel sheaf is zero, and both sides vanish. The exclusion the Check draws still holds, because one field in which `ℓ` is invertible is enough. Adding "with `ℓ ≠ char k`", as the unit-pullback Check of §10.1 does, makes the sentence true as written.

## C04 — The description says the Lean states definitions and theorems, but at this head `Suggested.lean` declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the build has "`sorry` as the only warning". At this head the file has an empty namespace and only its docstring, so the build gives no warning at all. A reader should know that no headline is stated in Lean. Text that would be right: "`Suggested.lean` declares nothing. Its module docstring names each headline and what the pins lack for it: the Kummer class in `Sheaf.H` on the small étale site, the dual abelian variety and the function-field `L(A, s)`, twisted bundles on gerbes, and the statement files' package structures."

## N01 — The supplier additions leave their hosts' reference and consumer lists without an entry for this pull request's material

JacobianChallenge §E.8 cites OpenAI, *The Tate conjecture for divisors in positive characteristic* (Proposition 13.2, p. 62), but JacobianChallenge's References list has no entry for it. Neither JacobianChallenge's nor SchemeAndStackFoundations' Downstream consumers names this roadmap, which uses §§D.8, E.3, E.4 and E.8 of the one and twenty-six sections of the other, §2.26 among them. One line in each list would make that visible.

## Verified sound

| statement | instances tried | values computed (this README / source or check) | result | change |
| --- | --- | --- | --- | --- |
| 1.2 (C_ℚ) ⇔ (C_ℤ) | Enriques surface, p ≠ 2, ℓ = 2 | torsion of HZ is ℤ/2 = ⟨cl ω_X⟩ / NS_tors ⊗ ℤ₂ = ℤ/2, T₂Br torsion-free; ω_X defined over k | holds | none |
| 1.2 (c) first half | y = x/ℓ^m Frob-fixed | Frob x − x torsion, killed by ℓ^N; ℓ^N x fixed, in ℤ_ℓ-span | holds | none |
| 1.3 (b) | ℙ¹ over 𝔽_(q²) viewed over 𝔽_q | HQ = ℚ_ℓ², Frob swaps, fixed line ℚ_ℓ(1,1) = cl(O(1)); integrally ℤ_ℓ(1,1) | holds | none |
| 1.4 dim ≤ 1 | curve with points of degrees 2, 3 | degree-one divisor 3 − 2; cl = deg onto ℤ_ℓ; FunctionFieldArithmetic §0.2 states it | holds | none |
| 2.1 (b) pole = ρ | ℙ² over 𝔽_(q²) seen over 𝔽_q | P₂ = 1 − q²T², q multiplicity 1 = ρ(Y); ρ(Y_k̄) = 2 would be wrong | holds | none |
| 2.1 Check, E × E ordinary | α² ≠ q | multiplicity of q in P₂ = 4; ρ = 2 + rank End = 4 | holds | none |
| 2.1 (b) converse step | (F − 1)²u = 0 | ⟨(F−1)u, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0, so (F − 1)u = 0 | holds | none |
| 2.3 Artin–Tate | E × E′, traces a ≠ b | Res = (a−b)²q; LHS q⁻⁴·q²·Res = (a−b)²/q; RHS #Br/q ⇒ #Br = (a−b)² | holds | none |
| 2.3 Artin–Tate | ℙ² | LHS 1; RHS Br = 0, D₁² = 1, N_tors = 0, α = 1 − 1 + 0 = 0 ⇒ 1 | holds | none |
| 2.4 (b) | Spec 𝔽_q, i = 1 | k^×/(k^×)^(pⁿ) = 0 (order prime to p); Ω¹_k = 0 | holds | none |
| 3.3 (b) Check 𝔾_m | X = 𝔾_m over 𝔽_q | H¹(Γ, ℤ_ℓ) = ℤ_ℓ, E = ℤ_ℓ, P = 0; T_ℓBr(𝔾_m) = T_ℓ(ℚ/ℤ) = ℤ_ℓ | holds | none |
| 3.3 (c) | Weil restriction of ℙ¹ from 𝔽_(q³), ℓ = 2 | F(h₁+ω²h₂+ωh₃) = ω(h₁+ω²h₂+ωh₃); T²+T+1 has no root mod 2 | holds | none |
| 3.3 (c) | non-split quadric | F = [[0,1],[1,0]], (1,−1) = O(1,−1) over 𝔽_(q²), not in ℚ_ℓ(1,1) | holds | none |
| 3.4 pure dimension | ℙ² ⊔ ℙ¹ | one-cycles give ℚ_ℓ ⊕ 0 in degree 2; ℙ¹ lands in H⁰ | hypothesis needed, stated | none |
| 3.5 Checks | conics x²+y²−2z², x²+2y²−3z² over 𝔽₅ | difference y² = z², then x² = z²: four points (±1,±1,1); dets −2, −6 ≢ 0 | holds | none |
| 3.5 Check, theta | non-hyperelliptic genus 3 | h⁰(O(Θ)) = 1, no pencil; nΘ very ample n ≥ 3, n = 4 if p = 3 | holds | none |
| 4.2 Ш | Mathlib `tateShafarevich` at pin | ⨅_v kernels of restriction along G_(K_v) → G_K on A(K^s): same as README | agrees | none |
| 4.3 L(A, s) | E₀ ⊗ 𝔽₂(t), trace 1 | L(A,1) = q/N₀² = 2/4 = 1/2; N₀ = (1−α)(1−ᾱ) = 2 | holds; locator | C02 |
| 4.3 split multiplicative | elliptic, split torus | P_v = 1 − T; GS20 Prop 4.1: P_v(1/q_v) = (q_v − 1)/q_v = #A⁰/q_v | holds | none |
| 4.5 BSD normalisation | E₀ ⊗ 𝔽_q(t) | χ(ℙ¹, O) = 1, r = 0: q/N₀² = #Ш·q/N₀² ⇒ #Ш = 1; q^(−χ) gives q² | holds; GS20 Cor 4.5 has q^χ | none |
| 5.3 (b) adelic measure | ℙ¹, E = O and O(−2∞) | 1·q⁻¹ and q·q⁻² = q⁻¹; with q^χ: q and q⁻³ | holds | none |
| 5.3 non-example | U = 𝔸¹, tω₀, q = 2, a = 1 | vol = qN₀ = 4 against N₀ = 2; over 𝔾_m both give N₀²/q | holds | none |
| 5.4 BSD | constant E₀ over 𝔽_q(t) | #Ш = 1 = #Br(E₀ × ℙ¹) = #Br(E₀) | consistent | none |
| 6.1 (P′)_p | #S = 2; three non-collinear points | rank: a = ‖x−y‖; flattening rank 2,2,1 gives a,a,0 | holds; Def 2.18, Thm 2.20 p. 15 | none |
| 6.2 | unit square | V₁ = 2; Φ(side) = √2; Φ(diagonal) = 2^(√2/2) ≈ 1.633 ≤ 2 | holds; ATP §9.3(b) gives V₁·log₂Φ_S | none |
| 7.1 Check | diag(π₃, π₇) against I₂ ⊗ π_j | (abs(j−3)+abs(7−j))/16 = 1/4 for 3 ≤ j ≤ 7, 6/16 at 2, 8; fraction gap 0 at j = 5 | holds | none |
| 7.2 inputs | n = 27, H_t = 9ℤ/27ℤ | #H = 3, 24 charged values, ξ = 9 neither | holds; Defs 2.5–2.6 p. 9 | none |
| 8.1 charges | trivial gerbe Y × Bμ_n | charge-a bundle = V ⊗ χ^a; tensor adds charges | holds; Defs 3.2–3.4 p. 19 | none |
| 8.2 letters | d = 2, 1 + xE₂₁ + xyE₁₂ | u₁₀ = E₂₁, u₁₁ = E₁₂, u₀₁ = 0; xy-term zero mod x and mod y | holds; Defs 3.5–3.6 pp. 19–20 | none |
| 8.3 source bundles | Defs 3.7–3.10 | root orders prime to p; pieces ρ_*(V ⊗ L); class (1/m)c₁(N) | matches pp. 20–21 | none |
| 9.1 parameters | q = 4, A = C = 1 | qAR < q²At¹³ ≤ t¹⁴ iff t ≥ 16; Cs/R < 2t⁻¹¹ ≤ t⁻¹⁰ iff t ≥ 2; s = 16 at t = 3 | holds; §12.4 p. 61 | none |
| 10.2 Check | ℙ¹_k̄ with char k = ℓ | μ_(ℓ^(n+1)) = 0 on reduced ℙ¹_k̄, ℓ·incl = 0 | true only for ℓ ≠ char k | C03 |
| 10.3 divisor headline | against `Comparator.tate_divisors_surface` | ∃P ∀ℓ ∃T ∀k X f, Projective, dim ≤ 2, ∀Ω, ℓ ≠ 0 in k: range cycleQ = Frob-fixed | same quantifiers | none |
| 10.4 degree direction | O(1) on ℙ¹, a = 1 | g_(∞η) = x₀/x₁, order 1 ⇒ deg = log q; reversed reading −log q | holds; matches `orderAt` | none |
| 10.4 continuation | A = Spec K, (num, den) = (0, 1) | Euler product 1, L = 0 violates L(s) ≠ 0 | holds | none |
| 10.5 / 10.8 headline | against `Comparator.birch_swinnerton_dyer` | ∃P T ∀B ∃Good ∃Completions d (Setup ∧ ∀A ∃R V clauses (1)–(9)) | same order | none |
| 10.6 (R) ⇒ (R₀) | X smooth, a = O_X; curves | I = O_X, Y = X, E = ∅; normalisation finite, iso over U | holds | none |
| JacobianChallenge §E.8 | A = E₁ × E₂ | abelian surface not in ℙ³: h⁰ ≥ 5, Γ² ≥ 10, genus ≥ 6 > 2 | holds | none |
| JacobianChallenge §E.8 route | Koszul degrees | H^(a+j−1)(M(−jH)) = 0 for a ≤ 1, j ≤ g−1 since a+j−1 ≤ g−1 < g | holds; OAI26TCD Prop 13.2 proof p. 62 | none |
| SchemeAndStackFoundations §2.26 | point; separably closed field | degree 0: lift of sections; positive degrees vanish on both sides | holds; not at the pins | C01 (id only) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer first Chern class, n invertible |
| §1.1 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| §1.1 | EtaleCohomologyFoundations §F.4.2 | yes | yes | classical adic realization, Rlim of finite levels |
| §1.1 | EtaleCohomologyFoundations §F.4.4 | yes | yes | finite generation over ℤ_ℓ |
| §1.1 | EtaleCohomologyFoundations §F.4.5 | yes | yes | rational realization, finite dimension |
| §1.1 | EtaleCohomologyFoundations §F.4.6 | yes | yes | continuous G_k action |
| §1.1 | SchemeAndStackFoundations §3.4 | yes | yes | Picard groups, divisor classes |
| §1.2 | MotivesAndAlgebraicCycles §2.4 | yes | yes | cycleClassFromChern, leading term |
| §1.2 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realization, Kummer Tate line, trace |
| §1.2 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codim p; restriction/norm; rational ⇒ integral divisor Tate over 𝔽_q |
| §1.2 | SchemeAndStackFoundations §3.4 | yes | yes | Picard groups, divisor classes |
| §1.2 | SchemeAndStackFoundations §5.1 | yes | yes | Chow groups, Pic = CH¹ |
| §1.2 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings factorial |
| §1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| §1.2 | EtaleCohomologyFoundations §F.4.2 | yes | yes | classical adic realization, Rlim of finite levels |
| §1.2 | EtaleCohomologyFoundations §F.4.4 | yes | yes | finite generation over ℤ_ℓ |
| §1.2 | EtaleCohomologyFoundations §F.4.6 | yes | yes | continuous G_k action |
| §1.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codim p; restriction/norm; rational ⇒ integral divisor Tate over 𝔽_q |
| §1.4 | EtaleCohomologyFoundations §0.11 | yes | yes | smooth trace, P¹ trace of c₁(O(1)) = 1 |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realization, Kummer Tate line, trace |
| §1.4 | FunctionFieldArithmetic §0.2 | yes | yes | divisor of degree one (F. K. Schmidt) |
| §2.1 | MotivesAndAlgebraicCycles §2.2 | yes | yes | Weil cohomology, Poincaré pairing |
| §2.1 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realization, Kummer Tate line, trace |
| §2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Num(X) free of finite rank, X proper over any field |
| §2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes | yes | (b) numerically trivial bundles torsion over algebraic ext. of 𝔽_q |
| §2.1 | WeilConjectures §1.4 | yes | yes | Z(X,T) = ∏ det(1−TF_i)^{(−1)^{i+1}} |
| §2.1 | WeilConjectures §3.2 | yes | yes | integral ℓ-independent P_i, roots of modulus q^{i/2} |
| §2.2 | SchemeAndStackFoundations §2.11 | yes | yes | hilbert90, Kummer sequences (fppf, étale for n invertible) |
| §2.2 | SchemeAndStackFoundations §2.15 | yes | yes | Hochschild–Serre incl. profinite; Galois comparison |
| §2.2 | SchemeAndStackFoundations §2.22 | yes | yes | cohomological Brauer group |
| §2.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| §2.2 | EtaleCohomologyFoundations §F.4.2 | yes | yes | classical adic realization, Rlim of finite levels |
| §2.2 | EtaleCohomologyFoundations §F.4.4 | yes | yes | finite generation over ℤ_ℓ |
| §2.2 | WeilConjectures §3.2 | yes | yes | integral ℓ-independent P_i, roots of modulus q^{i/2} |
| §2.3 | MotivesAndAlgebraicCycles §0.4 | yes | yes | algebraic equivalence |
| §2.3 | SchemeAndStackFoundations §2.11 | yes | yes | hilbert90, Kummer sequences (fppf, étale for n invertible) |
| §2.3 | SchemeAndStackFoundations §5.10 | yes | yes | Hodge index on surfaces |
| §2.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | Lang's theorem, smooth connected H |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes | yes | (b) numerically trivial bundles torsion over algebraic ext. of 𝔽_q |
| §2.3 | WeilConjectures §3.2 | yes | yes | integral ℓ-independent P_i, roots of modulus q^{i/2} |
| §2.4 | CrystallineCohomology §CR.4.7 | yes | yes | de Rham–Witt comparison, slopes |
| §2.4 | CrystallineCohomology §CR.4.8 | yes | yes | W_rΩ^q_log on X_ét |
| §2.4 | SchemeAndStackFoundations §2.10 | yes | yes | fppf = étale for smooth groups |
| §2.4 | SchemeAndStackFoundations §2.11 | yes | yes | hilbert90, Kummer sequences (fppf, étale for n invertible) |
| §2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | yes | Katz–Messing |
| §2.4 | MotivesAndAlgebraicCycles §2.9 | yes | yes | crystalline realization (a)–(c), (b′) |
| §3.1 | LefschetzPencilsAndVanishingCycles §3.4 | yes | yes | existence of Lefschetz pencils |
| §3.1 | LefschetzPencilsAndVanishingCycles §3.5 | yes | yes | char 2, finite fields |
| §3.1 | LefschetzPencilsAndVanishingCycles §5.11 | yes | yes | gcd lemma for fibre Frobenius polynomials |
| §3.1 | DeligneWeightsAndPurity §9.12 | yes | yes | invariant ⊥ vanishing cohomology (input of LPV §5.11) |
| §3.1 | EtaleCohomologyFoundations §F.7 | yes | yes | weak Lefschetz (degree 0 used in §3.5) |
| §3.1 | CrystallineCohomology §CR.3.5 | yes | yes | crystalline weak Lefschetz, iso for j < d−1 with L ample |
| §3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | yes | Katz–Messing |
| §3.1 | MotivesAndAlgebraicCycles §2.9 | yes | yes | crystalline realization (a)–(c), (b′) |
| §3.2 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codim p; restriction/norm; rational ⇒ integral divisor Tate over 𝔽_q |
| §3.2 | SchemeAndStackFoundations §0.9 | yes | yes | limits, spreading out |
| §3.2 | SchemeAndStackFoundations §3.5 | yes | yes | lineBundleNorm, sectionNorm |
| §3.2 | SchemeAndStackFoundations §4.12 | yes | yes | generic flatness |
| §3.2 | SchemeAndStackFoundations §4.13 | yes | yes | regular = smooth over perfect k; bertini_smoothness (infinite k, immersions) |
| §3.2 | SchemeAndStackFoundations §4.16 | yes | yes | alterations, finite over dense open |
| §3.2 | SchemeAndStackFoundations §4.19 | yes | yes | de Jong alteration, regular projective |
| §3.2 | EtaleCohomologyFoundations §0.8 | yes | yes | finite trace; trace∘pullback = rank |
| §3.2 | EtaleCohomologyFoundations §F.0.4 | yes | yes | universal-homeomorphism invariance |
| §3.2 | EtaleCohomologyFoundations §F.6 | yes | yes | smooth purity, Gysin maps |
| §3.2 | EtaleCohomologyFoundations §G.2 | yes | yes | Nagata compactification |
| §3.2 | DeligneWeightsAndPurity §7.12 | yes | yes | weight bounds for H^i, H^i_c |
| §3.2 | DeligneWeightsAndPurity §8.3 | yes | yes | generic mixedness of R^i f_* |
| §3.2 | DeligneWeightsAndPurity §9.6 | yes | yes | hard Lefschetz, k algebraically closed |
| §3.3 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer first Chern class, n invertible |
| §3.3 | EtaleCohomologyFoundations §F.4.2 | yes | yes | classical adic realization, Rlim of finite levels |
| §3.3 | EtaleCohomologyFoundations §F.4.4 | yes | yes | finite generation over ℤ_ℓ |
| §3.3 | EtaleCohomologyFoundations §F.4.6 | yes | yes | continuous G_k action |
| §3.3 | SchemeAndStackFoundations §2.11 | yes | yes | hilbert90, Kummer sequences (fppf, étale for n invertible) |
| §3.3 | SchemeAndStackFoundations §2.15 | yes | yes | Hochschild–Serre incl. profinite; Galois comparison |
| §3.3 | DeligneWeightsAndPurity §7.15 | yes | yes | purity for proper smooth X₀ |
| §3.4 | DeligneWeightsAndPurity §9.6 | yes | yes | hard Lefschetz, k algebraically closed |
| §3.4 | EtaleCohomologyFoundations §F.0.4 | yes | yes | universal-homeomorphism invariance |
| §3.4 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realization, Kummer Tate line, trace |
| §3.5 | MotivesAndAlgebraicCycles §2.9 | yes | yes | crystalline realization (a)–(c), (b′) |
| §3.5 | CrystallineCohomology §CR.3.2 | yes | yes | crystalline base change |
| §3.5 | CrystallineCohomology §CR.3.3 | yes | yes | crystalline c₁, cup products |
| §3.5 | CrystallineCohomology §CR.3.4 | yes | yes | crystalline Frobenius |
| §3.5 | EtaleCohomologyFoundations §F.7 | yes | yes | weak Lefschetz (degree 0 used in §3.5) |
| §3.5 | SchemeAndStackFoundations §0.12 | yes | yes | étale neighbourhoods, strict local rings |
| §3.5 | SchemeAndStackFoundations §0.14 | yes | yes | henselian smooth lifting |
| §3.5 | SchemeAndStackFoundations §0.15 | yes | yes | Néron–Popescu |
| §3.5 | SchemeAndStackFoundations §3.5 | yes | yes | lineBundleNorm, sectionNorm |
| §3.5 | SchemeAndStackFoundations §4.13 | yes | yes | regular = smooth over perfect k; bertini_smoothness (infinite k, immersions) |
| §3.5 | SchemeAndStackFoundations §4.19 | yes | yes | de Jong alteration, regular projective |
| §3.5 | SchemeAndStackFoundations §5.1 | yes | yes | Chow groups, Pic = CH¹ |
| §3.5 | SchemeAndStackFoundations §5.7 | yes | yes | Chow blow-up formula |
| §4.1 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points of abelian varieties |
| §4.1 | JacobianChallenge §E.3 | yes | yes | dual abelian variety, Poincaré bundle |
| §4.1 | JacobianChallenge §E.4 | yes | yes | duality API, biduality |
| §4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes | yes | Néron mapping property |
| §4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes | existence over Dedekind S |
| §4.2 | SchemeAndStackFoundations §0.13 | yes | yes | henselization recognition |
| §4.2 | SchemeAndStackFoundations §0.14 | yes | yes | henselian smooth lifting |
| §4.2 | SchemeAndStackFoundations §0.15 | yes | yes | Néron–Popescu |
| §4.2 | SchemeAndStackFoundations §0.31 | yes | yes | R^h → completion regular, R f.t. over ℤ |
| §4.2 | SchemeAndStackFoundations §2.10 | yes | yes | fppf = étale for smooth groups |
| §4.2 | SchemeAndStackFoundations §2.15 | yes | yes | Hochschild–Serre incl. profinite; Galois comparison |
| §4.3 | ArithmeticGaloisRepresentations §6.3 | yes | yes | local Euler factor on H¹^{I_v}, geometric Φ_v, deg ≤ 2g, equality iff unramified |
| §4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes | yes | P_v integral, ℓ-independent, nonarchimedean local field |
| §4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | §IG.0.T3 rational constructible trace formula |
| §4.3 | DeligneWeightsAndPurity §0.10 | yes | yes | det(1−tF) and traces of powers |
| §4.3 | EtaleCohomologyFoundations §F.4.5 | yes | yes | rational realization, finite dimension |
| §4.4 | HeightsRationalPointsAndObstructions §0.10 | yes | yes | polarized function field, weights deg v |
| §4.4 | HeightsRationalPointsAndObstructions §0.19 | yes | yes | Néron–Tate heights |
| §4.4 | HeightsRationalPointsAndObstructions §0.21 | yes | yes | bilinear form b, Poincaré comparison |
| §4.4 | HeightsRationalPointsAndObstructions §1.10 | yes | yes | Lang–Néron, A(K)/Tr f.g. |
| §4.4 | HeightsRationalPointsAndObstructions §1.11 | yes | yes | height kernel = trace + torsion |
| §4.4 | JacobianChallenge §E.3 | yes | yes | dual abelian variety, Poincaré bundle |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes | existence over Dedekind S |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes | ω_M locally free rank g |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes | yes | component group π₀ |
| §4.5 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | yes | yes | resolution of quasi-excellent surfaces (Tag 0BGP) |
| §5.1 | JacobianChallenge §D.8 | yes | yes | Jacobian over any field |
| §5.1 | SchemeAndStackFoundations §2.1 | yes | yes | Sheaf.H.pullback |
| §5.1 | SchemeAndStackFoundations §2.2 | yes | yes | Leray, Čech spectral sequences |
| §5.1 | SchemeAndStackFoundations §2.22 | yes | yes | cohomological Brauer group |
| §5.1 | SchemeAndStackFoundations §4.9 | yes | yes | Stein factorization |
| §5.1 | SchemeAndStackFoundations §4.13 | yes | yes | regular = smooth over perfect k; bertini_smoothness (infinite k, immersions) |
| §5.2 | JacobianChallenge §E.3 | yes | yes | dual abelian variety, Poincaré bundle |
| §5.2 | JacobianChallenge §E.8 | yes | yes | this PR's addition: A ↪ Jac(Γ) closed immersion, Γ ⊂ A^∨ through 0 |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | abelian images of homomorphisms |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré complement B′, isogeny B × B′ → A |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes | ω_M locally free rank g |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes | yes | component group π₀ |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes | yes | Chevalley decomposition of M_k⁰ |
| §5.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | Lang's theorem, smooth connected H |
| §5.3 | SchemeAndStackFoundations §0.14 | yes | yes | henselian smooth lifting |
| §5.3 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §5.3 | SchemeAndStackFoundations §2.7 | yes | yes | supports, localization, excision |
| §6.1 | AsymptoticSpectra §1.2 | yes | yes | asymptoticSpectrum |
| §6.1 | AsymptoticSpectra §3.1 | yes | yes | CoordTensor, restrictLE, Strassen preorder |
| §6.1 | SpectralPointsOfPlacedTensors §1.2 | yes | yes | Δ_S(q), wires E_ab(q) |
| §6.2 | ArithmeticTensorPrices §8.5 | yes | yes | geometric price over K |
| §6.2 | ArithmeticTensorPrices §9.2 | yes | yes | (b) F(E_ab(q)) = W({a,b})·log₂ q |
| §6.2 | ArithmeticTensorPrices §9.3 | yes | yes | (b) F = W(S)·log₂ Φ_S, (c) Euclidean wires, V₁ |
| §6.3 | SpectralPointsOfPlacedTensors §1.1 | yes | yes | grouping along maps (open head, earlier in order) |
| §6.3 | SpectralPointsOfPlacedTensors §1.2 | yes | yes | Δ_S(q), wires E_ab(q) |
| §6.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, products, restriction |
| §6.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual-test prices, asymptotic order (open head, earlier in order) |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | yes | yes | IsGerbe on a site |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.2 | yes | yes | bandings |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | yes | yes | H² classification of banded gerbes |
| §8.1 | HeightsRationalPointsAndObstructions §2.6a | yes | yes | twisted modules of weight i; tensor adds; weight 0 descends |
| §8.1 | SchemeAndStackFoundations §2.10 | yes | yes | fppf = étale for smooth groups |
| §8.3 | SchemeAndStackFoundations §1.21 | yes | yes | root stacks |
| §9.1 | ArithmeticTensorPrices §8.5 | yes | yes | geometric price over K |
| §10.2 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer first Chern class, n invertible |
| §10.2 | EtaleCohomologyFoundations §F.1 | yes | yes | finite-coefficient cohomology = underlying abelian sheaf |
| §10.2 | SchemeAndStackFoundations §2.1 | yes | yes | Sheaf.H.pullback |
| §10.2 | SchemeAndStackFoundations §2.26 | yes | yes | this PR's addition: universe invariance of Sheaf.H |
| §10.3 | ArithmeticTensorPrices §8.5 | yes | yes | geometric price over K |
| §10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes | yes | Néron mapping property |
| §10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes | yes | component group π₀ |
| §10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes | existence over Dedekind S |
| §10.6 | SchemeAndStackFoundations §4.13 | yes | yes | regular = smooth over perfect k; bertini_smoothness (infinite k, immersions) |
| §10.6 | StableReduction §4.1 | yes | yes | blow-up of finite-type ideal is projective |
| §10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes | yes | existence over Dedekind S |

- Locators checked against the texts: about 50. OAI26TCD (19: Main Theorem and Theorem 1.1 p. 1; Theorem 1.2, (1.1), §§1.1–1.2 p. 2; Definitions 2.1–2.3 p. 8; 2.5–2.6 and Theorem 2.7 p. 9; 2.18 and 2.20 p. 15; Lemma 3.1 p. 18; Definitions 3.2–3.10 pp. 19–21; Theorem 3.11 p. 21; §3.5.1 p. 22; Theorem 5.1 p. 25; §12.4 p. 61; Lemma 13.1 and Proposition 13.2 pp. 62–63). MIL86 (Theorem 0.2 p. 299, Proposition 0.3 p. 300, Remarks 8.5 and 8.7 pp. 347–348, Lemma 9.1 p. 349, Proposition 9.2 p. 350). MIL88 (Proposition 6.4, Remarks 6.5 and 6.7, pp. 94–95; §8, p. 100). MIL75 (Theorem 4.1 p. 525, Theorem 6.1 p. 528). TAT66 (Theorem 3.1 p. 424, Conjecture (C) p. 426, Theorem 5.2 p. 436). MOR19 (Theorem 1.4, Corollary 1.5 with proof pp. 8–9, Proposition 4.1). GS20 (§§1, 2, 4; Conjectures 2.1–2.2; Propositions 3.2, 4.1–4.4; Corollary 4.5). CTS09 (§2, Remarques 2.2, 3, p. 5). MILJV (Theorem 10.1, pp. 198–200). OAI26CC (both statement files, every definition used in §§10.1, 10.4).
- Library declarations opened at the pins. Mathlib: `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean:72), `ValuationSubring.decompositionSubgroup` and `inertiaSubgroup` (RingTheory/Valuation/RamificationGroup.lean:32, 52), `AlgebraicGeometry.Scheme.AffineEtale` (AlgebraicGeometry/Sites/AffineEtale.lean:46), `CategoryTheory.sheafCompose` (CategoryTheory/Sites/Whiskering.lean:53), `IsGrothendieckAbelian`. Tau Ceti: `CoordTensor` and `restrictLE` (LinearAlgebra/CoordTensor/Basic.lean:99, 251), `asymptoticSpectrum` (Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32), `GmEtale` and `muEtale` (AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean:57, 62), `kummerSequence` (Sites/Big/Kummer.lean:228; big site only), `Pseudofunctor.IsGerbe` (CategoryTheory/Sites/Descent/IsGerbe.lean), `Sheaf.H.pullback` (CategoryTheory/Sites/SheafCohomology/Pullback.lean:111), the ulift sheafification instance (AlgebraicGeometry/Sites/Etale/ULift.lean:45), `Divisor.degree_principal` (ProductFormula.lean:251), `subsingleton_brauerGroup_of_finite` (BrauerGroup/Trivial.lean:242), `Place`, `Place.degree`, `Place.Completion` and `IsFunctionField`. There is no small-étale Kummer epimorphism, no `Pic ≅ H¹(𝔾_m)` in `Sheaf.H`, and no dual abelian variety at the pin, so the docstring's reasons hold.
- Cross-roadmap citations: 163 section–citation pairs over 103 cited sections, all found (main at the merge base; SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII at their open heads, earlier in the merge order). The text of each was read for the clause used (table above).
- Automatic checks at this head: the full gate (supplier-gap check included) OK with every key 0. The dependency check printed `depcheck: 82 roadmaps, 324 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). The section check printed `sections: 0 finding(s) against d6212b789d01`. `lake env lean` on `Suggested.lean`: exit 0, no message. There are no declarations, so no `#check @name` comparison and no one-tactic probe applies.
- Supplier additions: JacobianChallenge §E.8 and SchemeAndStackFoundations §2.26 are each appended after the last unit of their layer (§E.7, §2.25) and change no old line. Their sources are OAI26TCD Proposition 13.2 p. 62 and MILJV Theorem 10.1, both locators given in this README. Neither carries a record line. Grep of the pins found no universe-invariance theorem for `Sheaf.H` and no embedding of an abelian variety in a Jacobian. NeronModelsAndSemistableAbelianVarieties §3.10 has only the isogeny form.
- Copying: shared runs of eight or more words, computed between this README (and the two additions) and every cached source text, including the cached OpenAI Lean files, are titles, formulas and fixed hypothesis lists only. The longest that is not a title is 18 words: the hypotheses of MOR19 Theorem 1.4. No hidden or bidirectional characters; no machine paths or process words.
- Filed text: 14 sections compared (board issue 40539); departures: none. Filed §11 (b)'s hypothesis "the target of MotivesAndAlgebraicCycles §7.2" is carried as that section's citation on the *Needs:* chain of §§1.2 (c) and 10.3. Filed §14 (c)'s semisimplicity is carried as corrected: RT-DivisorClassesOnSurfacesOverFiniteFields~1a/F01, which I checked in §3.3 (c) against the two Checks there.
- Fidelity spot checks: §10.3 against `Comparator.tate_divisors_surface(_integral)`; §§10.4–10.5 against `Comparator.birch_swinnerton_dyer` and the 30 definitions before it, field by field. Same quantifiers, same order.

Downstream use: §10.3 (a) divisor headline in statement-file form, 7 clauses: Picard package → §10.1, standard one §10.2 (b); Kummer package → §10.1, §10.2 (b) with SchemeAndStackFoundations §2.26 and EtaleCohomologyFoundations §§0.9, F.1; finite k, smooth projective X of dim ≤ 2 → §10.1 projectivity; Ω → Mathlib `IsAlgClosure`; cycleQ → §10.1 with §1.1; Frob action → §10.1 `pullQ`; equality of range and fixed space → §§1.2–1.4 and SurfaceTate(p) (hypothesis), or §9.1 with §6.2 under (c).
Downstream use: §10.5 function-field headline, 11 clauses: base and goodness → §10.4 comparison; completions, degrees → §10.4 (`Scheme.ord`, `TauCeti.Place.Completion`); Setup(v) → §10.4; Ш finite → §§5.2, 4.2; A(K) f.g., torsion finite → §4.4 (a); dual → §4.1 with JacobianChallenge §§E.3–E.4; NT, Regulator unique → §4.4; Néron model → NeronModelsAndSemistableAbelianVarieties §1.9; local polynomials unique → §4.3 (a); continuation → §4.3 (c); order and leading coefficient → §§5.3–5.4 with §4.5.
Downstream use: §9.1 (a) SurfaceTate(p), 5 clauses: (P′)_p → §6.1 (hypothesis); J6 → §7.3; J7 → §8.4; J8 → §8.5; parameter choice → §9.1 route (computed above); conclusion (C_ℚ) → §1.2.
Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, TwistedBundlesAndHermitianPencilsPartII, ArithmeticTensorPricesPartII (open), LefschetzPencilsAndVanishingCycles, ArithmeticTensorPrices, MordellLawrenceVenkateshPartII (main), with RankGapsOnThickCrosses and MotivesAndAlgebraicCycles. Shared objects and owners:
- (P′)_p and "geometric price ⇒ (P′)_p": this roadmap, §§6.1–6.2, which is earlier in the merge order. PlanarPricesInPositiveCharacteristic §§6.1 and 6.2 (c) restate them at its head, and it is the one to cite.
- The Tate predicate: MotivesAndAlgebraicCycles §7.2, which this roadmap cites. TwistedBundlesAndHermitianPencils §5.3 reaches it by another route.
- The fibred-surface Brauer/Ш/BSD equivalence: MotivesAndAlgebraicCycles §7.2. This roadmap's §§2.2, 5.1 (b) and 5.3 are wider forms, and Scope and ownership says so.
- The Jacobian embedding: JacobianChallenge §E.8 (this pull request). NeronModelsAndSemistableAbelianVarieties §3.10 is a distinct isogeny statement.
- RankGapsOnThickCrosses and RankTestsAndBlockApproximation: nothing shared, as their own scope sections say.
Source independence: 24 passages compared with 13 sources (every sampled locator plus §§1.2, 2.2, 3.5, 4.2, 5.1, 5.3 and both additions); only titles, formulas and fixed hypothesis lists shared; largest share OAI26TCD, 26 of 117 locators; contents compared with OAI26TCD: independent. The layer order (Kummer classes, Brauer and zeta, reductions, abelian varieties, BSD, planar input, rank tests, cross, surface statement, statement files) is not that of OAI26TCD §§2, 3, 5, 12–14. It is the order the *Needs:* lines force (§9.1 needs §§6–8; §§10.3–10.8 need §§1–9).
Research link: Layers 1–5 restate, given SurfaceTate(p), the reductions and consequences proved by Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020). Layers 6–10 state OpenAI's 2026 deduction of the surface case and its statement files. This rests on the README's references and on the texts opened at their locators.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). It meets the published, personal and fit tests for §§6.1–10.8, which are carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math). Field: arithmetic geometry. The other headlines are refereed: Amer. J. Math. 108 (1986), Ann. of Math. 102 (1975), Compositio Math. 68 (1988) and Sém. Bourbaki exp. 306, all verified on the texts. No author matches CBirkbeck.

## Not verifiable

- KT03, the main theorem of Chapter I, p. 541: the text is paywalled and the manifest records it as uncertified. I read the statement through GS20, Conjecture 2.2 and the end of §1, and through OAI26TCD, §1.1, p. 2.
- GAB83: the citation is waived in the manifest. I did not open the note; its use is in §2.2 only.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9: the source takes a line in `|O(Y)|` as a pencil of hyperplane sections through `Y` and writes the blow-up's Picard group with one exceptional divisor; it should pass to a very ample multiple or a cyclic cover, `h⁰(O_X(Y))` being possibly 1, and allow one exceptional divisor per component of the base locus; affects the proof.
- **Error** in MIL86 at Theorem 0.2, p. 299: the source defines the exponent `α_r(X)` with the term `−s_(2r)(r)`; it should be `−2s_(2r)(r)`; affects a stated result; corrected in print at MIL88, §6, before Proposition 6.4, p. 94.
- **Gap** in MIL86 at Proposition 1.15, proof, p. 310: the source deduces the comparison from degeneration of the slope spectral sequence alone; it should also show that the terms other than `H^(i−r)(X, WΩ^r) ⊗ ℚ_p` add nothing to the kernel or cokernel of the Frobenius map; affects the proof; corrected in print at MIL88, §8, p. 100.

## For the human reviewers

- Licence: README §§10.1 and 10.4 restate in prose, field by field and in the files' order, the definitions of OpenAI's statement files `TateDivisorsSurface.lean` and `FunctionFieldBSD.lean`. Those files are Apache 2.0, carry an OpenAI copyright line, and are credited here as OAI26CC. No Lean text is copied.
