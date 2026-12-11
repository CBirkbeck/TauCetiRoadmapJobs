# Review of FlatCohomologyOfHenselianAndCompleteRings (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 121 changed lines since `1345a6e`. Accepted, with no findings: the change replaces the roadmap's twenty supplier requests by citations, and each of the 37 new citations was read in the cited section at this head and states what the route uses, under hypotheses that cover the use; the 15 sampled targets and the supplier entries were checked against CS24, BC22, Y18 and BG80 at their locators. The earlier review of this same head raised no finding; its one small correction stands as C01. There are two small corrections (a locator that covers only part of two supplier entries; one missing reduction in the unchanged route of §3.2) and one gap found in a source; nothing is left for a human to decide.

## C01 — Two supplier entries close with a CS24 locator that supports only part of what they say

A reader who opens the locator finds less than the entry states, and cannot tell what the source gives from what the supplier derives.

In the entry for PrismaticCohomologyPartIII §6.40 (Exact supplier contracts, line 457), the single locator "(CS24 Example 5.1.10 (2) and (3), pp.51–52)" closes a sentence that also says that the extensions are linear over their source and remain square-zero extensions under derived base change and under derived completion. Example 5.1.10 (2) and (3) give only the square-zero surjection of ordinary rings and the Postnikov stage (CS24 line 2137–2147). PrismaticCohomologyPartIII §6.40 itself names those two steps as the source's and derives the rest; CS24 uses the completion clause, without proof, in the proof of Theorem 5.7.2, p.80 (CS24 line 3356–3357, referring to its §5.1.9).

In the entry for HodgeTateAndCanonicalSubgroups §0.26 (line 477), "and of rank zero" stands before "(CS24 §5.1.11 and Proposition 5.1.12, p.52)". CS24 §5.1.11 gives the perfect amplitude [−1,0] for a group of finite presentation and nothing on the rank (CS24 line 2159–2161); the rank is §0.26's own statement.

The smallest change: put each locator after the clause it supports (for §6.40, after "by M and by π_(m+1)(T)[m+1]", with "proof of Theorem 5.7.2, p.80" for the completion clause), or add "the remaining clauses are derived in §6.40" and "the rank is stated in §0.26".

## C02 — Untouched text: the square-zero step in the route of §3.2 needs one more reduction before the bounded exchange of totalization and colimit applies

In the route of §3.2 (line 331), "Use complete module descent and the cohomology deformation triangle to make the assertion invariant under square-zero extensions" has to descend the third term of the triangle with supports, that is, to show `RΓ_I(M) ≃ Rlim_Δ RΓ_I(M⊗^L_A A^•)` for the ideal M. The route's only tool for exchanging the colimit `colim_n RHom(K(a^n),−)` with the totalization is EnhancedDerivedSheaves E5:animation.3, which the README (line 481) uses only under a uniform lower cohomological bound; the ideal `A/^Lp` of `A/^Lp^n → A/^Lp^(n−1)`, to which the step is applied before the Postnikov reduction, has no such bound when A is unbounded. An implementer following the route as written is stuck there. The pull request's description says the same and leaves it open.

The statement holds, and the inputs already listed suffice. For M with `π_i M = 0` for i>m, the terms `RHom(K(a^n), M⊗^L_A A^j)` are shifts of `M/^L(a^n) ⊗^L_(A/^L(a^n)) A^j/^L(a^n)`, whose second factor is flat (nilpotent detection, PrismaticCohomologyPartIII §6.34), so their homotopy is `π_i(M/^L(a^n)) ⊗ π₀`, zero for i>m+r uniformly in n and j; each descends by the hyperdescent step of §6.41 over `A/^L(a^n)`, and the bounded exchange applies. For general connective M, `RΓ_I` is a finite limit of localizations, so the fibre of `RΓ_I(M⊗A^j) → RΓ_I(τ≤m M⊗A^j)` is (m+1−r)-connective and `RΓ_I(M⊗A^j) ≃ Rlim_m RΓ_I(τ≤m M⊗A^j)` for each j; limits commute with limits. Test: for the empty tuple, `RΓ_I` is the identity and the statement is fpqc hyperdescent for M.

A sentence in the route would do, for example: "for the term with supports, truncate the ideal, `RΓ_I(M) ≃ Rlim_m RΓ_I(τ≤m M)`, and apply the bounded exchange to each truncation". This is unchanged text and belongs to a separate change.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 derived complete ⇒ henselian (CS24 Lemma 5.6.2, p.71) | (ℤ_p,(p)); (ℤ,(p)); 𝔽_p[ε],(ε) | complete, henselian; Jac(ℤ)=0 and completion ℤ_p≠ℤ; nilpotent ideal, both hold | holds; route through §6.38 is the source's proof | none |
| 1.2 H² over a henselian pair (Lemma 5.6.3, p.71) | (ℤ_p,p), μ_p, p odd | Pic=Br=0 on both sides, H²=0=0; H¹: ℤ/p→0 not injective | holds; source's use of BC22 2.1.6 equals §1.32's three clauses | none |
| 1.3 continuity with bound (Lemma 5.6.4, pp.72–73) | a=1; ℤ_p, a=p, μ_p | A=0, both 0; μ_p(ℤ/p^n) order p, zero transitions, lim¹=0; lim (ℤ/p^n)^×/p=ℤ/p=H¹(ℤ_p) | holds; §4.24 entry is (5.6.4.3) with its torsor step | none |
| 1.4 descent after principal completion (Lemma 5.6.5, pp.74–75) | a=0 | A/^L0=A⊕A[1]→A is π₀-iso, so hypothesis is a faithfully flat hypercover: fpqc hyperdescent | holds; p-henselization of p.74 is PurityForFlatCohomology §3.8 | none |
| 1.5 complete continuity, headline (Thm 5.6.6, p.75) | r=0; ℤ/p² by p | constant tower; π₁(ℤ/p²/^Lp)=(ℤ/p²)[p]=𝔽_p≠0 | holds; derived quotients needed; not statable at pins, docstring says so | none |
| 1.6 ordinary quotients (Ex. 5.6.7, pp.75–76) | ℤ_p, μ_p, p odd | 0→lim¹=0→ℤ/p→lim=ℤ/p→0 exact; H¹→H¹(𝔽_p)=0 onto | holds | none |
| 1.7 failure for henselian rings (Remark 5.6.8, p.76) | 𝔽_p{t}, 𝔽_p[[t]] | countable units mod p-th powers vs (1+t𝔽_p[[t]])/(1+t^p𝔽_p[[t^p]]) uncountable; Pic=0 | holds | none |
| 2.0 henselian nonunital subrings (BC22 §2.1.1, p.5) | 3ℤ_(3)⊂ℤ_(3) | T²−T−3 has discriminant 13, no rational root; quasi-inverses exist | criterion is (2.1.1.1) with the ring ℤ⊕I | none |
| 2.1 finitary functors (BC22 Lemma 2.1.3, pp.6–7) | statement against source | Noetherian henselian pair, regular geometric fibres, F finitary: F(A)↪F(Â), lifting from A/I | matches | none |
| 2.2 henselian invariance, headline (Cor. 5.6.9, p.76) | (𝔽_p[[t]],t), α_p; (ℤ_p,p), μ_p | H¹=𝔽_p[[t]]/𝔽_p[[t^p]]→0 onto; ℤ/p→0 onto; H² 0=0 | holds; Lean: all n, surjective from 1, bijective from 2 | none |
| 2.3 algebraization, headline (Cor. 5.6.10, p.76) | B=ℤ_(3), B′=3ℤ_(3), μ₂; B=A, B′=I coarse | Br(ℤ_(3))[2]∋(−1,−1), unramified at 3, so H²≠0 vs H²(ℤ_3,μ₂)=0; B̂=A/I recovers 2.2 | henselian hypothesis needed; holds | none |
| 2.4 Laurent puncture (Ex. 5.6.11, p.77) | B=R{t}[1/t], B′=tR{t} | t·t⁻¹=1∉B′, so B′ is not an ideal of B; B̂=R((t)) | instance of 2.3 | none |
| 2.5 punctured animated (Cor. 5.6.12, p.77) | I=(1); I=(0) | henselian along unit ideal forces zero ring, 0=0; U=∅, 0=0 | holds | none |
| 3.1 completely flat perfectoid modules (Lemma 5.7.1, p.78) | I=(1); empty tuple; M=A[1] | only M=0; flat over discrete A is discrete; A[1] not flat, not discrete | holds; hypothesis needed | none |
| 3.2 descent with supports, headline (Thm 5.7.2, pp.78–81) | I=(1); empty tuple | V(1)=∅, 0≃0 for every A^•; RΓ_I=RΓ, fpqc hyperdescent | holds; route step in C02 | C02 |
| 2.6 Noetherian neighbourhoods (Cor. 5.6.13, p.77) | I=0; ℤ_(p)^h→ℤ_p, U generic point | R≃R′; Br[p]: ℤ/p→ℤ/p | holds; H² injectivity is BC22 Cor. 2.3.5(c)(ii) | none |
| §6.34 entry | T=ℤ, M=N=ℤ/p | π₁(N⊗^L M)=ℤ/p, π₁N⊗π₀M=0 | flatness needed; CS24 §5.2.1, Lemma 5.2.2, p.53 | none |
| §6.35 entry | 𝔾_a on 𝔽_p⊕𝔽_p[1] | H^(−1)=π₁=𝔽_p | τ≤0RΓ≃G(A) is (5.2.5.1), p.55 | none |
| §6.36 entry and its two Checks | μ₃/𝔽₃, g=1+ε; f=2 over 𝔽₅ | (1+ε)³=1; ι(g)=(1,1+ε,1+2ε); d(f)=2·2/2=2, inverse 2·4⁻¹=3 | true; BG80 Prop. 2.2.1 has s(x)s(y)s(xy)⁻¹, printed pp.25–27 | none |
| §6.37 entry | 𝔾_m, T⊕M→T | kernel of units 1+M≅M, degree 0 | Thm 5.2.8, p.57 | none |
| §6.38 entry | ℤ, a=p; a=0 | π₁=0, π₀=ℤ_p; π₁-transitions zero, lim¹=0, π₀=T | Lemma 5.3.4, pp.58–59 | none |
| §6.39 entry | R=ℚ | x²−2 étale, discriminant 8 a unit: √2∈R̃ | Lemma 5.3.1, Remark 5.3.2, p.58 | none |
| §6.40 entry | ℤ/p²→𝔽_p, 𝔾_m | orders p, p(p−1), p−1 | holds; locator covers two clauses | C01 |
| §6.41 entry | ℤ_p, A^k=ℤ_p×ℚ_p | completed Tot ℤ_p; uncompleted ℤ_p×ℚ_p | completed tensor needed; p.80 | source issue |
| PurityForFlatCohomology §3.8 entry | I=0; I=π₀A | A^h=A; A^h=0 | used as on CS24 p.74 | none |
| PurityForFlatCohomology §3.9 entry | 𝔽_p⊕𝔽_p[1], A_n=𝔽_p | limit H^(−1)=0 vs 𝔽_p | hypothesis needed; Cor. 5.2.7, p.56 | none |
| HodgeTateAndCanonicalSubgroups §0.26 entry | μ_p/𝔽_p | ℓ=[𝔽_p→𝔽_p] by p=0: H⁰=H^(−1)=𝔽_p, rank 1−1=0 | amplitude [−1,0]; rank not in CS24 | C01 |
| SchemeAndStackFoundations §0.31 entry | ℤ,(p) | ℤ_(p)^h→ℤ_p, generic fibre ℚ_p over a characteristic-zero field | regular; CS24 p.76 cites 0AH3, 0AH2 | none |
| SchemeAndStackFoundations §1.31 entry | (ℤ,5), T²+1 over ℤ[1/2] | T=2: 4+1≡0 mod 5; no ℤ-point | henselian needed; BC22 Prop. 2.1.4, p.7 | none |
| SchemeAndStackFoundations §1.32 entry | μ_p/(ℤ_p,p) | H¹: ℤ/p→0 onto, not injective | BC22 Thm 2.1.6, pp.7–8 | none |
| SchemeAndStackFoundations §4.23 entry | ℤ_(3), x²−x−3 | F(ℤ_(3))=∅; mod 3 it is T(T−1): two roots in ℤ_3 | henselian needed; BC22 Thm 2.1.15(b), pp.11–12 | none |
| SchemeAndStackFoundations §4.24 entry | ℤ_p, μ_p; ℤ_(p) | 0→0→ℤ/p→ℤ/p→0; ℤ_(p)^×/p infinite vs ℤ/p | completeness needed; (5.6.4.3), p.73 | none |
| SchemeAndStackFoundations §4.25 entry | ℤ_(3)→ℤ_3, U=Spec ℚ, μ₃ | invariants 1/3 at 2, −1/3 at 5, sum 0, zero at 3: dies in Br(ℚ_3) | henselian needed | none |
| DerivedModuleAlgebra §1.11 entry | ℤ,(p), ℤ/p^n; constant ℤ/p | ℤ_p torsion-free; Tor₁^(ℤ/p²)(𝔽_p,𝔽_p)=𝔽_p | Y18 Thms 1.8, 4.3, 5.9 at pp.5, 14, 16 | none |
| DerivedModuleAlgebra §1.12 entry | ℤ_p, B^j=ℚ_p; Witt case | Tot 0≠ℤ_p; W(A^j)⊗^L W(A)/J flat over A/(a) | hypotheses met in §3.2; CS24 p.81 | none |
| DerivedModuleAlgebra §1.13 entry | I=(1); §3.1 case | only M=0; A≃Rlim A^• from ArcTopologyAndDescent §12.7 | hypotheses met in §3.1 | none |
| DerivedModuleAlgebra §1.14 entry | T=ℤ, b=p, N=ℤ | colim of ℤ/p^n along p is ℤ[1/p]/ℤ = H¹[ℤ→ℤ[1/p]] | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PrismaticCohomologyPartIII §6.38 | yes | yes | new; π₀ of the derived a-completion is a square-zero extension of the classical completion |
| 1.1 | DerivedModuleAlgebra §1.6 | yes | yes | unchanged since main |
| 1.1 | SchemeAndStackFoundations §0.14 henselian_pair_permanence | yes | yes | unchanged since main |
| 1.2 | PrismaticCohomologyPartIII §6.36 | yes | yes | new; resolution over a ring, and every use is over a ring |
| 1.2 | HeightsRationalPointsAndObstructions §2.6c Brauer.affine_comparison | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations §2.22 SchemeBrauerGroup | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations §2.22 CohomologicalBrauer | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations Layer 1 §§1.13–1.15 | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations §0.14 henselian_pair_permanence | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations §2.10 smoothGroup_fppf_etale_comparison | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations §2.11 finite_pushforward_exact | yes | yes | unchanged since main |
| 1.2 | SchemeAndStackFoundations §1.31 | yes | yes | new; essential surjectivity for smooth stacks with quasi-affine diagonal |
| 1.2 | SchemeAndStackFoundations §1.32 | yes | yes | new; H¹ bijective for smooth affine, surjective and H² injective for quasi-affine flat finitely presented |
| 1.3 | PrismaticCohomologyPartIII §6.37 | yes | yes | new; fibre sequence for G smooth or finite locally free |
| 1.3 | PrismaticCohomologyPartIII §6.40 | yes | yes | new; Postnikov stages, completion and base change are square-zero extensions |
| 1.3 | HodgeTateAndCanonicalSubgroups §0.26 | yes | yes | new supplier, on main and unchanged here; amplitude [−1,0] for finite locally free commutative G |
| 1.3 | PrismaticCohomologyPartIII §6.38 | yes | yes | new |
| 1.3 | PurityForFlatCohomology §3.9 | yes | yes | new; towers agreeing through degree n |
| 1.3 | PurityForFlatCohomology §3.3 | yes | yes | unchanged since main |
| 1.3 | SchemeAndStackFoundations Layer 4 | yes | yes | unchanged since main |
| 1.3 | EnhancedDerivedSheaves E2:towers.1 | yes | yes | unchanged since main |
| 1.3 | SchemeAndStackFoundations §4.24 | yes | yes | new; torsor equivalence and lim¹ sequence for a-adically complete C, finite locally free G |
| 1.4 | PrismaticCohomologyPartIII §6.34 | yes | yes | new; nilpotent detection of faithful flatness |
| 1.4 | PurityForFlatCohomology §3.8 | yes | yes | new; animated henselization with its homotopy and universal property |
| 1.4 | PrismaticCohomologyPartIII §6.38 | yes | yes | new |
| 1.4 | SchemeAndStackFoundations §0.14 henselian_pair_characterisations | yes | yes | unchanged since main |
| 1.4 | SchemeAndStackFoundations §0.14 henselian_pair_permanence | yes | yes | unchanged since main |
| 1.4 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.pContinuity | yes | yes | unchanged since main |
| 1.4 | PurityForFlatCohomology §3.2 | yes | yes | unchanged since main |
| 1.4 | PurityForFlatCohomology §3.4 | yes | yes | unchanged since main |
| 1.4 | PurityForFlatCohomology §3.6 | yes | yes | unchanged since main |
| 1.4 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.excision | yes | yes | unchanged since main |
| 1.4 | SchemeAndStackFoundations §2.15 gabber_affine_proper_base_change | yes | yes | unchanged since main |
| 1.4 | ArcTopologyAndDescent §11.5 | yes | yes | unchanged since main |
| 1.5 | PrismaticCohomologyPartIII §6.37 | yes | yes | new |
| 1.5 | PrismaticCohomologyPartIII §6.40 | yes | yes | new |
| 1.5 | PurityForFlatCohomology §3.2 | yes | yes | unchanged since main |
| 1.5 | PurityForFlatCohomology §3.6 | yes | yes | unchanged since main |
| 1.5 | DerivedModuleAlgebra §1.6 | yes | yes | unchanged since main |
| 1.5 | PrismaticCohomologyPartIII §6.39 | yes | yes | new; ind-étale cover splitting covers of every quotient |
| 1.5 | PrismaticCohomologyPartIII §6.38 | yes | yes | new |
| 1.5 | SchemeAndStackFoundations §0.14 henselian_pair_characterisations | yes | yes | unchanged since main |
| 1.5 | PrismaticCohomologyPartIII §6.36 | yes | yes | new; smooth resolution over a ring |
| 1.6 | PurityForFlatCohomology §3.3 | yes | yes | unchanged since main |
| 1.6 | EnhancedDerivedSheaves E2:towers.1 | yes | yes | unchanged since main |
| 1.6 | PrismaticCohomologyPartIII §6.37 | yes | yes | new |
| 1.6 | PrismaticCohomologyPartIII §6.40 | yes | yes | new; Postnikov stages of the r-truncated quotients |
| 1.6 | HodgeTateAndCanonicalSubgroups §0.26 | yes | yes | new supplier, on main |
| 2.0 | PrismaticCohomologyPartIII §6.35 | yes | yes | new; comparison with §2.9a on discrete algebras |
| 2.0 | SchemeAndStackFoundations §2.9a | yes | yes | unchanged since main |
| 2.0 | SchemeAndStackFoundations §2.5 | yes | yes | unchanged since main |
| 2.2 | SchemeAndStackFoundations Layer 1 §§1.13–1.15 | yes | yes | unchanged since main |
| 2.2 | SchemeAndStackFoundations Layer 2 §§2.1–2.6 | yes | yes | unchanged since main |
| 2.2 | SchemeAndStackFoundations §0.15 popescu_colimit_of_geometricallyRegular | yes | yes | unchanged since main |
| 2.2 | SchemeAndStackFoundations §0.14 henselian_smooth_lifting | yes | yes | unchanged since main |
| 2.2 | SchemeAndStackFoundations §0.31 | yes | yes | new; regular completion map of the henselization of a finite-type ℤ-algebra |
| 2.2 | SchemeAndStackFoundations §1.31 | yes | yes | new |
| 2.2 | SchemeAndStackFoundations §1.32 | yes | yes | new; H¹ surjectivity for finite locally free G |
| 2.2 | PurityForFlatCohomology §0.3 | yes | yes | unchanged since main |
| 2.3 | SchemeAndStackFoundations Layer 4 | yes | yes | unchanged since main |
| 2.3 | SchemeAndStackFoundations Layer 2 §§2.1–2.6 | yes | yes | unchanged since main |
| 2.3 | SchemeAndStackFoundations §0.15 popescu_colimit_of_geometricallyRegular | yes | yes | unchanged since main |
| 2.3 | SchemeAndStackFoundations §0.14 henselian_smooth_lifting | yes | yes | unchanged since main |
| 2.3 | SchemeAndStackFoundations §4.23 | yes | yes | new; same hypotheses on B′ as §2.3, through the unitization |
| 2.3 | PurityForFlatCohomology §0.3 | yes | yes | unchanged since main |
| 2.6 | SchemeAndStackFoundations §2.9a | yes | yes | unchanged since main |
| 2.6 | SchemeAndStackFoundations Layer 4 | yes | yes | unchanged since main |
| 2.6 | SchemeAndStackFoundations §0.15 popescu_colimit_of_geometricallyRegular | yes | yes | unchanged since main |
| 2.6 | SchemeAndStackFoundations §0.14 henselian_smooth_lifting | yes | yes | unchanged since main |
| 2.6 | PurityForFlatCohomology §3.5 | yes | yes | unchanged since main |
| 2.6 | SchemeAndStackFoundations §4.25 | yes | yes | new; H² injectivity on U, no flatness of R→R′ |
| 3.1 | PrismaticCohomologyPartIII §6.34 | yes | yes | new |
| 3.1 | DerivedModuleAlgebra §1.6 | yes | yes | unchanged since main |
| 3.1 | DerivedModuleAlgebra §§1.2–1.4 | yes | yes | unchanged since main |
| 3.1 | ArcTopologyAndDescent §11.2 | yes | yes | unchanged since main |
| 3.1 | ArcTopologyAndDescent §12.7 | yes | yes | unchanged since main |
| 3.1 | PerfectoidQuotients Layer 0 §0.1 | yes | yes | unchanged since main |
| 3.1 | PerfectoidQuotients Layer 0 §0.4 | yes | yes | unchanged since main |
| 3.1 | DerivedModuleAlgebra §§0.K.1, 1.1–1.9 | yes | yes | unchanged since main |
| 3.1 | DerivedModuleAlgebra §1.11 | yes | yes | new; limits of flat adic systems over a weakly proregular ideal |
| 3.1 | DerivedModuleAlgebra §1.13 | yes | yes | new; its hypothesis follows from A≃Rlim A^• of ArcTopologyAndDescent §12.7 |
| 3.1 | DerivedModuleAlgebra §§1.7–1.9 | yes | yes | unchanged since main |
| 3.2 | PurityForFlatCohomology §3.5 | yes | yes | unchanged since main |
| 3.2 | PurityForFlatCohomology §3.6 | yes | yes | unchanged since main |
| 3.2 | PurityForFlatCohomology §3.3 | yes | yes | unchanged since main |
| 3.2 | PerfectoidQuotientsPartII §§Q7.1–Q7.3 | yes | yes | unchanged since main |
| 3.2 | PerfectoidQuotientsPartII §Q9.6 proof route | yes | yes | unchanged since main |
| 3.2 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.pContinuity | yes | yes | unchanged since main |
| 3.2 | PrismaticCohomologyPartIII §6.37 | yes | yes | new |
| 3.2 | PrismaticCohomologyPartIII §6.40 | yes | yes | new; base change and completion of square-zero extensions |
| 3.2 | PurityForFlatCohomology §3.9 | yes | yes | new |
| 3.2 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.perfectDieudonneComparison | yes | yes | unchanged since main |
| 3.2 | PrismaticCohomologyPartIII §6.34 | yes | yes | new |
| 3.2 | PerfectoidQuotients Layer 0 §0.6 perfectoid_sharp_ideal_completion | yes | yes | unchanged since main |
| 3.2 | DerivedModuleAlgebra §§0.K.1, 1.1–1.9 | yes | yes | unchanged since main |
| 3.2 | SchemeAndStackFoundations §2.15 gabber_affine_proper_base_change | yes | yes | unchanged since main |
| 3.2 | ArcTopologyAndDescent §11.5 | yes | yes | unchanged since main |
| 3.2 | EnhancedDerivedSheaves E5:animation.2 | yes | yes | unchanged since main |
| 3.2 | SchemeAndStackFoundations Layer 2 §§2.1–2.6 | yes | yes | unchanged since main |
| 3.2 | DerivedModuleAlgebra §§1.2–1.4 | yes | yes | unchanged since main |
| 3.2 | DerivedModuleAlgebra §0.K.1 | yes | yes | unchanged since main |
| 3.2 | DerivedDeRhamCohomology §1.22 DerivedDeRham.completionExchanges | yes | yes | unchanged since main |
| 3.2 | PurityForFlatCohomology §0.3 | yes | yes | unchanged since main |
| 3.2 | PrismaticCohomologyPartIII §6.41 | yes | yes | new; completed descent for modules bounded below; the term with supports is C02 |
| 3.2 | DerivedModuleAlgebra §1.12 | yes | yes | new; Witt terms are completely flat and faithfully flat modulo J |
| 3.2 | DerivedModuleAlgebra §1.14 | yes | yes | new; Koszul formula with base change and perfect coefficients, no weak proregularity |
| 3.2 | DerivedModuleAlgebra §1.9 | yes | yes | unchanged since main |
| 3.2 | EnhancedDerivedSheaves E5:animation.3 tot_filteredColimit_of_bounded | yes | yes | unchanged since main |

- Source locators checked against the text: 37. CS24 (27): Lemmas 5.6.2–5.6.5, Theorem 5.6.6, Example 5.6.7, Remark 5.6.8, Corollaries 5.6.9, 5.6.10, 5.6.12, 5.6.13, Example 5.6.11, Lemma 5.7.1, Theorem 5.7.2 and its square-zero and Witt steps, Example 5.1.10 (2)–(3), §5.1.11, Proposition 5.1.12, §5.2.1, Lemma 5.2.2, §5.2.5 with (5.2.5.1), Corollary 5.2.7, Theorem 5.2.8, Lemma 5.3.1, Remark 5.3.2, Lemma 5.3.4. BC22 (6): §2.1.1, Lemma 2.1.3, Proposition 2.1.4, Theorem 2.1.6, §2.1.12 with Theorem 2.1.15, Corollary 2.3.5(c). Y18 (3): Theorems 1.8, 4.3, 5.9. BG80 (1): Proposition 2.2.1. Every page agrees with the printed page.
- Cross-roadmap citations resolved: 108, in the 12 changed Needs lines. The 37 new ones were read in the cited sections at this head (PrismaticCohomologyPartIII §§6.34–6.41, SchemeAndStackFoundations §§0.31, 1.31, 1.32, 4.23–4.25, DerivedModuleAlgebra §§1.11–1.14, PurityForFlatCohomology §§3.8–3.9, HodgeTateAndCanonicalSubgroups §0.26, the last identical on main); for the 71 unchanged ones the section and the named statement were found at this head.
- Record: 3 layers at the merge base and at this head; no heading, layer, item, Check or Lean declaration removed. What the change removes is the twenty request paragraphs, the reference R70 used only by one of them, and two Tau Ceti table rows used only by them; no `gap:` token and no "must provide" line remains. The two Checks of the Cartier-evaluation request are kept under the §6.36 entry.
- Library declarations opened: none; the change adds no library name and leaves `Suggested.lean` unchanged. Its six elaborated signatures were compared with README §2.0, §2.2 and §2.3; none has lost a binder.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings, at lines 102 and 130.
- Dependency check: "depcheck: 28 roadmaps, 131 edges, 0 problem(s)"; no upward or cyclic supplier. The other changes of the pull request lie in the four supplier folders it adds sections to, and nowhere else.
- Automatic checks: all passed; the one note, the whole-Mathlib import, is about form and is not raised.
- Pull request text: title and description compared with this head. 21 new units in 4 suppliers (7+8+4+2), 20 requests closed (18 by new units, one through §6.36, one by HodgeTateAndCanonicalSubgroups §0.26), 5 README files, the removed reference and table rows are all as the head shows; no sentence is contradicted.

Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent and PrismaticCohomologyPartIII on main and at this head; nothing is owned twice. PurityForFlatCohomology owns fpqc hyperdescent, excision, the animated henselization (§3.8) and convergence along towers (§3.9); ArcTopologyAndDescent owns arc covers and complete-arc hyperdescent; PrismaticCohomologyPartIII owns animated flat cohomology, the deformation fibre sequence and the Bégueri resolution; each is cited here and not stated. A search of the open roadmap pull requests found no other owner of these statements and no pull request that drops an id cited here.

Source independence: changed passages only; 16 passages compared with 4 sources (CS24, BC22, Y18, BG80), none shared beyond statements the mathematics forces (the longest, the one-sentence statement of BC22 Proposition 2.1.4 in the §1.31 entry); largest share CS24, 51 of 76 source mentions; contents not compared, since the change adds, removes and reorders no layer.

Research link: the targets are the continuity formula, henselian invariance, algebraization and adic descent with supports of Česnavičius–Scholze, Purity for flat cohomology (arXiv 2019, v3 2023), §§5.6–5.7, with henselian-pair and algebraization inputs from Bouthier–Česnavičius (BC22 §2.1); rests on the README summary and CS24 §5.6.

## Not verifiable

- Stacks Project tags 0AH2 and 0AH3 (§0.31 entry), 04D1 (§6.39 entry), 0A6R (§1.14 entry) and 09XI were not opened; their use was checked against the CS24 and BC22 passages that cite them.
- Lurie's SAG, Proposition 25.3.6.1 and Corollary D.6.3.4, which PrismaticCohomologyPartIII §§6.40 and 6.41 name as the source cites them, were not opened.
- The 71 unchanged supplier citations were confirmed present at this head with their named statements; their hypotheses were not re-derived against each use.

## Source issues

- **Gap** in CS24 at the proof of Theorem 5.7.2, square-zero step, p.80: the source says fpqc hyperdescent for modules gives M as the totalization of its derived tensor products with the terms, though the hypercover is faithfully flat only modulo I; it should be the completed tensor products, by descent modulo each power of the tuple and a limit, as on p.78; affects the proof.

## For the human reviewers

- none
