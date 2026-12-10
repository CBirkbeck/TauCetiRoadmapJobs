# Review of FlatCohomologyOfHenselianAndCompleteRings (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 121 changed lines since `1345a6e`. Accepted, with no findings. The change turns the roadmap's twenty supplier requests into citations and rewrites the supplier entries to match. All 37 new citations resolve to sections that state what the routes use, under hypotheses that cover the use. The dependency check, the record of layers and items, and the elaboration of the unchanged `Suggested.lean` are clean. There is one small correction (two supplier entries credit CS24 with clauses that CS24 does not state), one question for the author about the square-zero step of §3.2 in unchanged route text, and one gap found in a source. Nothing is left for a human to decide.

## C01 — Two supplier entries attach a CS24 locator to clauses that CS24 does not state

A reader who opens the locator finds only part of the entry. As a result, the source cannot be told apart from what the supplier derives itself.

- **PrismaticCohomologyPartIII §6.40 entry** (Exact supplier contracts, line 457). The single locator "(CS24 Example 5.1.10 (2) and (3), pp.51–52)" closes a sentence that also covers three more claims:
  - the extensions are linear over their source;
  - they survive derived base change;
  - they survive derived completion, by the completed ideal.

  Example 5.1.10 (CS24 line 2134–2147) gives only the discrete square-zero surjection and the Postnikov stage. PrismaticCohomologyPartIII §6.40 itself says that only those two steps come from the source and derives the rest. CS24 uses the completion clause in the proof of Theorem 5.7.2, p.80 (line 3356).
- **HodgeTateAndCanonicalSubgroups §0.26 entry** (line 477). "rank zero" stands under "(CS24 §5.1.11 and Proposition 5.1.12, p.52)". CS24 §5.1.11 gives only the amplitude [−1,0] for finitely presented G (line 2159–2161).

Either repair would do:

- move each locator to the clause it supports, adding "proof of Theorem 5.7.2, p.80" for the completion clause; or
- say that the remaining clauses are derived in PrismaticCohomologyPartIII §6.40 and stated in HodgeTateAndCanonicalSubgroups §0.26.

## Questions for the author

- **The square-zero step in the route of §3.2** (line 331, unchanged route text). The step reads "Use complete module descent and the cohomology deformation triangle to make the assertion invariant under square-zero extensions". It needs the supported and punctured forms of the deformation triangle and their descent along A^•.
  - PrismaticCohomologyPartIII §6.37 and §6.40 give the triangle for RΓ(A,G) only.
  - §6.41 descends the ideal M itself.
  - For the supported term one needs local cohomology of the ideal, colim_n RHom(K(a^n),−), to commute with the totalization. EnhancedDerivedSheaves E5:animation.3 grants this only under a uniform lower cohomological bound (line 481). An ideal such as that of A/^Lp^n → A/^Lp^(n−1), for unbounded A, has no such bound.

  Is the intended order Postnikov convergence (PurityForFlatCohomology §3.9) first, so that every square-zero ideal is bounded? Or is there a cited statement that covers unbounded connective ideals? I could not settle whether the exchange holds for unbounded connective ideals. Since this is unchanged text, the answer does not affect the verdict.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 derived complete ⇒ henselian (CS24 Lemma 5.6.2, p.71) | (ℤ_p,(p)); (ℤ,(p)) | p ∈ Jac(ℤ_p), pair henselian; ℤ not p-complete, Jac(ℤ)=0 | holds; statement and route (via §6.38) match source and its proof | none |
| 1.2 H² invariance (Lemma 5.6.3, p.71) | ℤ_p, μ_p, p odd | H²=Br(ℤ_p)[p]=0=H²(𝔽_p,μ_p); H¹: ℤ/p vs 0 | holds; source's BC22 2.1.6 inputs are exactly SchemeAndStackFoundations §1.32's clauses | none |
| 1.3 continuity with bound (Lemma 5.6.4, pp.72–73) | a=1; ℤ_p, a=p, μ_p | a=1: A=0, both 0; μ_p(ℤ/p^n) order p, zero transitions, lim¹=0, H¹=ℤ/p both sides | holds; §4.24 entry = (5.6.4.3) and the torsor-system step | none |
| 1.4 descent after principal completion (Lemma 5.6.5, pp.74–75) | split A→A×A | Čech contractible, totalization RΓ(A,G) | holds; p-henselization is that of p.74, now PurityForFlatCohomology §3.8 | none |
| 1.5 complete continuity, headline (Thm 5.6.6, p.75) | r=0; ℤ/p² by p | tower constant; derived quotient π₀=π₁=𝔽_p, ordinary π₁=0 | holds; not statable at pins, docstring says so | none |
| 1.6 ordinary quotients (Ex. 5.6.7, pp.75–76) | ℤ_p, μ_p, p odd | H¹=ℤ/p → H¹(𝔽_p,μ_p)=0 surjective, not injective; lim¹ μ_p(ℤ/p^n)=0 | holds; j-truncation step = Postnikov stages of §6.40 | none |
| 1.7 failure over henselian rings (Remark 5.6.8, p.76) | 𝔽_p{t}, 𝔽_p[[t]] | countable vs uncountable R^×/(R^×)^p, Pic=0 | holds | none |
| 2.0 henselian nonunital subrings (BC22 §2.1.1, p.5) | 3ℤ_(3)⊂ℤ_(3); 0⊂B | disc(T²−T−3)=13 non-square: quasi-inverses yet no root; zero subring: y=0, T=1 | criterion = BC22 (2.1.1.1) with Dorroh ring ℤ⊕I | none |
| 2.2 henselian invariance, headline (Cor. 5.6.9, p.76) | (ℤ_(p)^h,p), μ_p; (𝔽_p[[t]],t), α_p | H¹ ℤ/p→0; H¹=𝔽_p[[t]]/𝔽_p[[t^p]]→0; H²: 0=0 | holds; Lean signature matches README (HenselianRing R I, all n) | none |
| 2.3 algebraization, headline (Cor. 5.6.10, p.76) | B=ℚ indiscrete | B̂=0; H²(ℚ,μ₂)=Br(ℚ)[2]≠0; −1 has no quasi-inverse | hypothesis needed; holds; §4.23 = BC22 Thm 2.1.15(b) | none |
| 2.4 Laurent puncture (Ex. 5.6.11, p.77) | R=𝔽_p, μ_p | Br[p]=ℤ/p on both sides | instance of 5.6.10 with B′=tR{t} | none |
| 2.5 punctured animated (Cor. 5.6.12, p.77) | I=(1); I=(0) | henselian ⇒ zero ring, both 0; residue condition ⇒ A≃A′ | holds; finite generation of I matches | none |
| 2.6 Noetherian neighbourhoods (Cor. 5.6.13, p.77) | ℤ_(p)^h→ℤ_p, U=D(p) | H²(μ_p): ℤ/p→ℤ/p | holds; degree-2 injectivity is BC22 Cor. 2.3.5(c) = §4.25 entry | none |
| 3.1 completely flat perfectoid modules (Lemma 5.7.1, p.78) | A=𝔽_p, I=0, M=A[1]; M=0 | A[1] not flat over discrete A; 0 discrete | holds; I-complete flatness of M follows from §6.34 tensor formula, so DMA §1.13 applies | none |
| 3.2 descent with supports, headline (Thm 5.7.2, pp.78–81) | I=(1); I=0 | 0≃0; fpqc hyperdescent | holds; square-zero step of route raised as a question | question |
| §6.34 entry | T=ℤ, M=N=ℤ/p; ℤ/p²→𝔽_p | π₁(N⊗^L M)=ℤ/p ≠ π₁N⊗π₀M=0; 𝔽_p⊗^L_(ℤ/p²)𝔽_p has all π_i=𝔽_p | flatness needed; matches CS24 §5.2.1, Lemma 5.2.2, p.53 | none |
| §6.35 entry | T=𝔽_p⊕𝔽_p[1], 𝔾_a; α_p over 𝔽_p[t] | H^(−1)=𝔽_p; H¹=𝔽_p[t]/𝔽_p[t^p] fppf, étale 0 | matches §5.2.3 p.54, §5.2.5 p.55 | none |
| §6.36 entry and its Checks | μ₃/𝔽₃, ε²=0; f=2/𝔽₅; trivial G | ι(1+ε)=(1,1+ε,1+2ε), d=1; d(2)=2, opposite convention 3; Q=𝔾_m, d=id | true; BG80 Prop. 2.2.1 p.25 coboundary s(x)s(y)s(xy)⁻¹ agrees | none |
| §6.37 entry | 𝔾_m, T⊕M→T; μ_p/𝔽_p, M=𝔽_p | fibre M (1+M≅M); RHom(𝔽_p⊕𝔽_p[1],𝔽_p[1]) gives H⁰=H¹=𝔽_p = μ_p(𝔽_p[ε]), H¹(𝔽_p[ε],μ_p) | holds; Thm 5.2.8, p.57 | none |
| §6.38 entry | ℤ, a=p; a unit; a=0 | lim¹=0, π₀=ℤ_p; both sides 0; transitions zero, π₀=A | holds; Lemma 5.3.4, pp.58–59 | none |
| §6.39 entry | B=ℚ | x²−2 étale with unit discriminant 8 forces √2∈B̃, so B̃≠ℚ | consistent with Lemma 5.3.1, Remark 5.3.2, p.58 | none |
| §6.40 entry | ℤ/p²→𝔽_p, 𝔾_m; 𝔽_p⊕𝔽_p[1]→𝔽_p, 𝔾_a | orders p, p(p−1), p−1; H^(−1)=𝔽_p | holds; locator covers only the first two clauses | C01 |
| §6.41 entry | ℤ_p, a=p, A^k=ℤ_p×ℚ_p; A^k=ℚ_p | completed Tot ℤ_p, uncompleted ℤ_p×ℚ_p; reduction 0 not faithfully flat, Tot 0 | holds with completed tensor products | source issue |
| PurityForFlatCohomology §3.8 entry | I=0; I=π₀A | A^h=A; A^h=0, only (0,0) henselian | matches use in CS24 proof of Lemma 5.6.5, p.74 | none |
| PurityForFlatCohomology §3.9 entry | A=𝔽_p⊕𝔽_p[1], A_n=𝔽_p | limit H^(−1)=0 vs H^(−1)(A,𝔾_a)=𝔽_p | hypothesis needed; matches Cor. 5.2.7, p.56 | none |
| HodgeTateAndCanonicalSubgroups §0.26 entry | μ_(p^n)/R; α_p/𝔽_p | ℓ=[R→R] by p^n; [𝔽_p→𝔽_p] by 0; amplitude [−1,0], rank 0 | stated for finite flat commutative G at main = head | C01 |
| SchemeAndStackFoundations §0.31 entry | ℤ,(p); ℤ[t],(t) | ℤ_(p)^h→ℤ_p, generic fibre ℚ_p; R^h/I^h=ℤ, not local | matches SP 0AH2/0AH3 as CS24 p.76 uses them | none |
| SchemeAndStackFoundations §1.31 entry | B𝔾_m/(ℤ_p,p); (ℤ,5), T²+1 | essentially surjective, ℤ_p^×→𝔽_p^× not injective; T=2 mod 5, no ℤ-point | matches BC22 Prop. 2.1.4, p.7 | none |
| SchemeAndStackFoundations §1.32 entry | μ_p/(ℤ_p,p); μ₂/(ℤ_(5),5) | ℤ/p→0; 11 square mod 5 not in ℚ: nonzero ↦ 0 | matches BC22 Thm 2.1.6(a),(b), pp.7–8 | none |
| SchemeAndStackFoundations §4.23 entry | (ℤ_(3),3ℤ_(3)), x²−x−3 | F(ℤ_(3))=∅; 13≡1 mod 3, F(ℤ_3) has 2 roots | henselian hypothesis needed; BC22 Thm 2.1.15(b), pp.11–12 | none |
| SchemeAndStackFoundations §4.24 entry | ℤ_p, μ_p; ℤ_(p) | lim¹=0, H¹=ℤ/p=lim; ℤ_(p): H¹ infinite vs lim ℤ/p | completeness needed; matches (5.6.4.3), p.73 | none |
| SchemeAndStackFoundations §4.25 entry | ℤ_(3)→ℤ_3, U=Spec ℚ, μ₃ | class with invariants 1/3 at 2, −1/3 at 5 dies in Br(ℚ_3) | henselian hypothesis needed; BC22 Cor. 2.3.5(c), pp.30–31 | none |
| DerivedModuleAlgebra §1.11 entry | ℤ,(p), ℤ/p^n; constant ℤ/p | ℤ_p, Tor_i=0; Tor₁(ℤ/p,ℤ/p)=ℤ/p | Y18 Thms 1.8, 4.3, 5.9 at pp.5, 14, 16 | none |
| DerivedModuleAlgebra §1.12 entry | ℤ_p, B^j=ℚ_p; B^j=ℤ/p | Tot 0≠ℤ_p; Tot ℤ/p≠ℤ_p | both hypotheses needed; CS24 p.81 use matches | none |
| DerivedModuleAlgebra §1.13 entry | I=(1); I=0 | only 0 is complete; flat-module descent | holds; ArcTopologyAndDescent §12.7 supplies A≃Rlim B• | none |
| DerivedModuleAlgebra §1.14 entry | T=ℤ, b=p, N=ℤ | colim of H¹=ℤ/p^n along p = ℤ[1/p]/ℤ = H¹(C_p) | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PrismaticCohomologyPartIII §6.38 | yes | yes | π₀ of the derived a-completion is a square-zero extension of the classical completion (new) |
| 1.1 | DerivedModuleAlgebra §1.6 | yes | yes | unchanged since main; section present |
| 1.1 | SchemeAndStackFoundations §0.14 henselian_pair_permanence | yes | yes | unchanged since main; section present |
| 1.2 | PrismaticCohomologyPartIII §6.36 | yes | yes | Bégueri resolution over a ring; every use is over a ring (new) |
| 1.2 | HeightsRationalPointsAndObstructions §2.6c Brauer.affine_comparison | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations §2.22 SchemeBrauerGroup | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations §2.22 CohomologicalBrauer | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations Layer 1 §§1.13–1.15 | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations §0.14 henselian_pair_permanence | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations §2.10 smoothGroup_fppf_etale_comparison | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations §2.11 finite_pushforward_exact | yes | yes | unchanged since main; section present |
| 1.2 | SchemeAndStackFoundations §1.31 | yes | yes | henselian lifting for smooth stacks with quasi-affine diagonal (new) |
| 1.2 | SchemeAndStackFoundations §1.32 | yes | yes | H¹ bijective (smooth affine), surjective, H² injective (new) |
| 1.3 | PrismaticCohomologyPartIII §6.37 | yes | yes | fibre sequence for G smooth or finite locally free (new) |
| 1.3 | PrismaticCohomologyPartIII §6.40 | yes | yes | discrete square-zero surjections, Postnikov stages, base change, completion (new) |
| 1.3 | HodgeTateAndCanonicalSubgroups §0.26 | yes | yes | amplitude [−1,0] for finite flat commutative G, on main (new supplier) |
| 1.3 | PrismaticCohomologyPartIII §6.38 | yes | yes | π₀ of the derived a-completion is a square-zero extension of the classical completion (new) |
| 1.3 | PurityForFlatCohomology §3.9 | yes | yes | convergence along towers agreeing through degree n (new) |
| 1.3 | PurityForFlatCohomology §3.3 | yes | yes | unchanged since main; section present |
| 1.3 | SchemeAndStackFoundations Layer 4 | yes | yes | unchanged since main; section present |
| 1.3 | EnhancedDerivedSheaves E2:towers.1 | yes | yes | unchanged since main; section present |
| 1.3 | SchemeAndStackFoundations §4.24 | yes | yes | torsor effectivity and lim¹ sequence, a-adically complete C (new) |
| 1.4 | PrismaticCohomologyPartIII §6.34 | yes | yes | flatness, tensor formula, nilpotent detection (new) |
| 1.4 | PurityForFlatCohomology §3.8 | yes | yes | animated henselization with universal property (new) |
| 1.4 | PrismaticCohomologyPartIII §6.38 | yes | yes | π₀ of the derived a-completion is a square-zero extension of the classical completion (new) |
| 1.4 | SchemeAndStackFoundations §0.14 henselian_pair_characterisations | yes | yes | unchanged since main; section present |
| 1.4 | SchemeAndStackFoundations §0.14 henselian_pair_permanence | yes | yes | unchanged since main; section present |
| 1.4 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.pContinuity | yes | yes | unchanged since main; section present |
| 1.4 | PurityForFlatCohomology §3.2 | yes | yes | unchanged since main; section present |
| 1.4 | PurityForFlatCohomology §3.4 | yes | yes | unchanged since main; section present |
| 1.4 | PurityForFlatCohomology §3.6 | yes | yes | unchanged since main; section present |
| 1.4 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.excision | yes | yes | unchanged since main; section present |
| 1.4 | SchemeAndStackFoundations §2.15 gabber_affine_proper_base_change | yes | yes | unchanged since main; section present |
| 1.4 | ArcTopologyAndDescent §11.5 | yes | yes | unchanged since main; section present |
| 1.5 | PrismaticCohomologyPartIII §6.37 | yes | yes | fibre sequence for G smooth or finite locally free (new) |
| 1.5 | PrismaticCohomologyPartIII §6.40 | yes | yes | discrete square-zero surjections, Postnikov stages, base change, completion (new) |
| 1.5 | PurityForFlatCohomology §3.2 | yes | yes | unchanged since main; section present |
| 1.5 | PurityForFlatCohomology §3.6 | yes | yes | unchanged since main; section present |
| 1.5 | DerivedModuleAlgebra §1.6 | yes | yes | unchanged since main; section present |
| 1.5 | PrismaticCohomologyPartIII §6.39 | yes | yes | ind-étale cover splitting étale covers of every quotient (new) |
| 1.5 | PrismaticCohomologyPartIII §6.38 | yes | yes | π₀ of the derived a-completion is a square-zero extension of the classical completion (new) |
| 1.5 | SchemeAndStackFoundations §0.14 henselian_pair_characterisations | yes | yes | unchanged since main; section present |
| 1.5 | PrismaticCohomologyPartIII §6.36 | yes | yes | Bégueri resolution over a ring; every use is over a ring (new) |
| 1.6 | PurityForFlatCohomology §3.3 | yes | yes | unchanged since main; section present |
| 1.6 | EnhancedDerivedSheaves E2:towers.1 | yes | yes | unchanged since main; section present |
| 1.6 | PrismaticCohomologyPartIII §6.37 | yes | yes | fibre sequence for G smooth or finite locally free (new) |
| 1.6 | PrismaticCohomologyPartIII §6.40 | yes | yes | discrete square-zero surjections, Postnikov stages, base change, completion (new) |
| 1.6 | HodgeTateAndCanonicalSubgroups §0.26 | yes | yes | amplitude [−1,0] for finite flat commutative G, on main (new supplier) |
| 2.0 | PrismaticCohomologyPartIII §6.35 | yes | yes | comparison with §2.9a on discrete algebras (new) |
| 2.0 | SchemeAndStackFoundations §2.9a | yes | yes | unchanged since main; section present |
| 2.0 | SchemeAndStackFoundations §2.5 | yes | yes | unchanged since main; section present |
| 2.2 | SchemeAndStackFoundations Layer 1 §§1.13–1.15 | yes | yes | unchanged since main; section present |
| 2.2 | SchemeAndStackFoundations Layer 2 §§2.1–2.6 | yes | yes | unchanged since main; section present |
| 2.2 | SchemeAndStackFoundations §0.15 popescu_colimit_of_geometricallyRegular | yes | yes | unchanged since main; section present |
| 2.2 | SchemeAndStackFoundations §0.14 henselian_smooth_lifting | yes | yes | unchanged since main; section present |
| 2.2 | SchemeAndStackFoundations §0.31 | yes | yes | regular completion map of the henselization (new) |
| 2.2 | SchemeAndStackFoundations §1.31 | yes | yes | henselian lifting for smooth stacks with quasi-affine diagonal (new) |
| 2.2 | SchemeAndStackFoundations §1.32 | yes | yes | H¹ bijective (smooth affine), surjective, H² injective (new) |
| 2.2 | PurityForFlatCohomology §0.3 | yes | yes | unchanged since main; section present |
| 2.3 | SchemeAndStackFoundations Layer 4 | yes | yes | unchanged since main; section present |
| 2.3 | SchemeAndStackFoundations Layer 2 §§2.1–2.6 | yes | yes | unchanged since main; section present |
| 2.3 | SchemeAndStackFoundations §0.15 popescu_colimit_of_geometricallyRegular | yes | yes | unchanged since main; section present |
| 2.3 | SchemeAndStackFoundations §0.14 henselian_smooth_lifting | yes | yes | unchanged since main; section present |
| 2.3 | SchemeAndStackFoundations §4.23 | yes | yes | algebraization of henselian-invariant finitary functors (new) |
| 2.3 | PurityForFlatCohomology §0.3 | yes | yes | unchanged since main; section present |
| 2.6 | SchemeAndStackFoundations §2.9a | yes | yes | unchanged since main; section present |
| 2.6 | SchemeAndStackFoundations Layer 4 | yes | yes | unchanged since main; section present |
| 2.6 | SchemeAndStackFoundations §0.15 popescu_colimit_of_geometricallyRegular | yes | yes | unchanged since main; section present |
| 2.6 | SchemeAndStackFoundations §0.14 henselian_smooth_lifting | yes | yes | unchanged since main; section present |
| 2.6 | PurityForFlatCohomology §3.5 | yes | yes | unchanged since main; section present |
| 2.6 | SchemeAndStackFoundations §4.25 | yes | yes | H² injectivity on U for finite locally free G (new) |
| 3.1 | PrismaticCohomologyPartIII §6.34 | yes | yes | flatness, tensor formula, nilpotent detection (new) |
| 3.1 | DerivedModuleAlgebra §1.6 | yes | yes | unchanged since main; section present |
| 3.1 | DerivedModuleAlgebra §§1.2–1.4 | yes | yes | unchanged since main; section present |
| 3.1 | ArcTopologyAndDescent §11.2 | yes | yes | unchanged since main; section present |
| 3.1 | ArcTopologyAndDescent §12.7 | yes | yes | unchanged since main; section present |
| 3.1 | PerfectoidQuotients Layer 0 §0.1 | yes | yes | unchanged since main; section present |
| 3.1 | PerfectoidQuotients Layer 0 §0.4 | yes | yes | unchanged since main; section present |
| 3.1 | DerivedModuleAlgebra §§0.K.1, 1.1–1.9 | yes | yes | unchanged since main; section present |
| 3.1 | DerivedModuleAlgebra §1.11 | yes | yes | limits of flat adic systems, weakly proregular (new) |
| 3.1 | DerivedModuleAlgebra §1.13 | yes | yes | descent of completely flat complete modules; hypotheses met via ArcTopologyAndDescent §12.7 (new) |
| 3.1 | DerivedModuleAlgebra §§1.7–1.9 | yes | yes | unchanged since main; section present |
| 3.2 | PurityForFlatCohomology §3.5 | yes | yes | unchanged since main; section present |
| 3.2 | PurityForFlatCohomology §3.6 | yes | yes | unchanged since main; section present |
| 3.2 | PurityForFlatCohomology §3.3 | yes | yes | unchanged since main; section present |
| 3.2 | PerfectoidQuotientsPartII §§Q7.1–Q7.3 | yes | yes | unchanged since main; section present |
| 3.2 | PerfectoidQuotientsPartII §Q9.6 proof route | yes | yes | unchanged since main; section present |
| 3.2 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.pContinuity | yes | yes | unchanged since main; section present |
| 3.2 | PrismaticCohomologyPartIII §6.37 | yes | yes | fibre sequence for G smooth or finite locally free (new) |
| 3.2 | PrismaticCohomologyPartIII §6.40 | yes | yes | discrete square-zero surjections, Postnikov stages, base change, completion (new) |
| 3.2 | PurityForFlatCohomology §3.9 | yes | yes | convergence along towers agreeing through degree n (new) |
| 3.2 | PrismaticCohomologyPartIII §6.0 Prismatic.FlatCohomology.perfectDieudonneComparison | yes | yes | unchanged since main; section present |
| 3.2 | PrismaticCohomologyPartIII §6.34 | yes | yes | flatness, tensor formula, nilpotent detection (new) |
| 3.2 | PerfectoidQuotients Layer 0 §0.6 perfectoid_sharp_ideal_completion | yes | yes | unchanged since main; section present |
| 3.2 | DerivedModuleAlgebra §§0.K.1, 1.1–1.9 | yes | yes | unchanged since main; section present |
| 3.2 | SchemeAndStackFoundations §2.15 gabber_affine_proper_base_change | yes | yes | unchanged since main; section present |
| 3.2 | ArcTopologyAndDescent §11.5 | yes | yes | unchanged since main; section present |
| 3.2 | EnhancedDerivedSheaves E5:animation.2 | yes | yes | unchanged since main; section present |
| 3.2 | SchemeAndStackFoundations Layer 2 §§2.1–2.6 | yes | yes | unchanged since main; section present |
| 3.2 | DerivedModuleAlgebra §§1.2–1.4 | yes | yes | unchanged since main; section present |
| 3.2 | DerivedModuleAlgebra §0.K.1 | yes | yes | unchanged since main; section present |
| 3.2 | DerivedDeRhamCohomology §1.22 DerivedDeRham.completionExchanges | yes | yes | unchanged since main; section present |
| 3.2 | PurityForFlatCohomology §0.3 | yes | yes | unchanged since main; section present |
| 3.2 | PrismaticCohomologyPartIII §6.41 | yes | yes | completed descent for bounded-below complete modules (new); supports exchange: question Q1 |
| 3.2 | DerivedModuleAlgebra §1.12 | yes | yes | Witt-term totalization, terms completely flat (new) |
| 3.2 | DerivedModuleAlgebra §1.14 | yes | yes | Koszul formula, base change, perfect coefficients (new) |
| 3.2 | DerivedModuleAlgebra §1.9 | yes | yes | unchanged since main; section present |
| 3.2 | EnhancedDerivedSheaves E5:animation.3 tot_filteredColimit_of_bounded | yes | yes | unchanged since main; section present |

- **Source locators checked against the text: 41.**
  - CS24 (32): Lemmas 5.6.2–5.6.5; Theorem 5.6.6; Example 5.6.7; Remark 5.6.8; Corollaries 5.6.9–5.6.13; Example 5.6.11; Lemma 5.7.1; Theorem 5.7.2 with its square-zero step; §1.4 (1.4.2); Example 5.1.10 (2)–(3); §5.1.11; Proposition 5.1.12; §5.2.1; Lemma 5.2.2; §5.2.3; §5.2.5; Corollary 5.2.7; Theorem 5.2.8; Lemma 5.3.1; Remark 5.3.2; Lemma 5.3.4; Claim 5.3.5.3.
  - BC22 (5): §2.1.1; Proposition 2.1.4; Theorem 2.1.6; §§2.1.12–2.1.15; Corollary 2.3.5(c).
  - Y18 (3): Theorems 1.8, 4.3 and 5.9.
  - BG80 (1): Proposition 2.2.1.
  - All pages agree with the printed pages.
- **Cross-roadmap citations resolved: 108**, in the 12 changed Needs lines.
  - 37 are new, and each was read in the cited section at this head: PrismaticCohomologyPartIII §§6.34–6.41, SchemeAndStackFoundations §§0.31, 1.31, 1.32, 4.23–4.25, DerivedModuleAlgebra §§1.11–1.14, and PurityForFlatCohomology §§3.8–3.9.
  - HodgeTateAndCanonicalSubgroups §0.26 is identical on main and at this head.
- **Record:** 3 layers at the merge base and at this head; no heading, layer, item or Lean declaration removed.
  - The text the change removes is the twenty request paragraphs, the R70 reference used only by one of them, and two Tau Ceti rows used only by them.
  - The two Checks of the Cartier-evaluation request are kept under the §6.36 entry.
- **Library declarations opened:** none. The change adds no library name, and `Suggested.lean` is unchanged. Its six elaborated signatures were compared with README §2.0, §2.2 and §2.3; none has lost a binder.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings, at lines 102 and 130.
- **Dependency check:** "depcheck: 28 roadmaps, 131 edges, 0 problem(s)". There is no upward or cyclic supplier, and the new supplier HodgeTateAndCanonicalSubgroups is on main.
- **Automatic checks:** all passed. The one note, the whole-Mathlib import, is about form and is not raised.
- **Pull request text:** the title and description were compared with this head.
  - Counts agree: 21 new units in 4 suppliers, 20 requests closed (18 by new units, 1 through §6.36, 1 by HodgeTateAndCanonicalSubgroups §0.26), and 5 README files changed.
  - The removed reference and rows are stated.
  - No sentence is contradicted.

Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent and PrismaticCohomologyPartIII on main, and the open revisions of ArcTopologyAndDescent. Each object they share with this roadmap is cited here, not stated:

- PurityForFlatCohomology owns fpqc hyperdescent, excision, the animated henselization (§3.8) and convergence along towers (§3.9).
- ArcTopologyAndDescent owns arc covers and complete-arc hyperdescent.
- PrismaticCohomologyPartIII owns animated flat cohomology, the deformation triangle and the Bégueri resolution.

No open pull request drops an id this roadmap cites, and nothing is owned twice.

Source independence: changed passages only; 15 passages compared with 4 sources (CS24, BC22, Y18, BG80). The only shared wording is statements the mathematics forces, the longest the dozen-word statement of BC22 Proposition 2.1.4 in the §1.31 entry. The largest share is CS24, 51 of 78 source mentions. Contents were not compared, since no layer is added, removed or reordered.

Research link: the targets restate the continuity, henselian invariance, algebraization and supported-descent results of Česnavičius–Scholze (CS24 §§5.6–5.7, arXiv 2019, v3 2023). These are inputs of their purity theorem for flat cohomology. The henselian-pair and Cauchy-net algebraization inputs come from Bouthier–Česnavičius (BC22 §2.1) on torsors over loop groups. This line rests on the README summary and CS24 §5.6.

## Not verifiable

- Stacks Project tags 0AH2/0AH3 (§0.31 entry), 04D1 (§6.39 entry) and 0A6R (§1.14 entry) were not opened in this review. They are open online; their use was checked against the CS24 and BC22 passages that cite them.
- CS24's reference to Lurie's SAG, Proposition 25.3.6.1, named in the §6.40 entry through PrismaticCohomologyPartIII, was not opened.

## Source issues

- **Gap** in CS24 at the proof of Theorem 5.7.2, square-zero step, p.80: the source says fpqc hyperdescent for modules gives M as the totalization of M⊗^L_A A^•, though A→A^• is faithfully flat only modulo I; it should be the completed tensor products, obtained by descent modulo each power of the tuple and a limit, as on p.78; affects the proof.

## For the human reviewers

- none
