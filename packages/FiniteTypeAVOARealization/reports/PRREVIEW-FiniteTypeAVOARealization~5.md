# Review of FiniteTypeAVOARealization (pull request #6778 at 281ec1c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired: the C₂-cofiniteness step of §0.6 now runs over a nonnegatively graded subalgebra V₀ that every extension retains, §0.4 cites BraidedFusionWittAndCores for the free-module functor and the two dimension formulas, and the gluing algebra of §3.1 is the diagonal algebra transported along a stated braid-reversed equivalence, with its twist computed from the actual weights. There are two small corrections and one format note, none blocking. Left for a human: the induction of §6.1 corrects its preprint source in two places, and the English page numbers of Nikulin's paper could not be read.

## C01 — §0.2 takes commutativity of the diagonal algebra from a supplier section that proves it for nondegenerate C only, and §3.1 uses §0.2 for a category that can be degenerate

§0.2 (lines 107–112) is stated "For a ribbon fusion category C" and takes "its commutativity in `C ⊠ C^rev` from FullCentresAndModularInvariants §1.2". That section opens "For a nondegenerate braided fusion C" and proves commutativity through the equivalence `C ⊠ C^rev ≃ Z(C)`, which exists only then. §3.1 applies §0.2 to the root-lattice subcategory R of `W^R_(u,v)` under `gcd(u,v)=gcd(v,w)=1` alone; R is the degree-zero part of `O_(v,u)`, which contains the simple current `(v−N)ω_i` of degree `iv mod N`, so R is degenerate exactly when `gcd(v,N)≠1` (for instance N=2, v=4).

Nothing is unsupported: BraidedFusionWittAndCores §0.2, which §0.2 already cites for the connected étale structure, constructs the algebra of a braided equivalence `C₁^rev ≃ D₁` for arbitrary braided fusion categories, and [CKM2] Main Theorem 1 states commutativity for any semisimple braided category with contragredients. One clause would make the attribution true: commutativity from FullCentresAndModularInvariants §1.2 when C is nondegenerate, and from the étale structure of BraidedFusionWittAndCores §0.2 in general.

## C02 — The degree-zero comparison of CGY Corollary 3.2.2 is used in §§2.2 and 3.1 and stated nowhere with its hypotheses

§2.2 (line 396) says "pass by CGY Corollary 3.2.2 to `O_(v,w)`" and §3.1 (lines 421–422) says "restrict back along the label-preserving degree-zero comparisons". Both use the same statement: for `gcd(u,v)=gcd(u,w)=1` and `v ≡ w (mod u)`, a braided equivalence of the degree-zero subcategories of `O_(u,v)` and `O_(u,w)` that is the identity on labels. The source proves it from its Proposition 3.2.1 (tensoring with level-one pointed factors and then the classification by twists and one dimension), which the References list and no section cites. §1.2 states the parameter change modulo uN or 2uN only, which does not give it.

The order of work is not affected, since §3.1 needs §1.2 and §2.2 needs §2.1, which needs §1.2, and §1.2 needs the recognition theorem of TypeAFusionReconstruction. A sentence in §1.2 stating the comparison with those hypotheses (CGY Proposition 3.2.1 and Corollary 3.2.2), and §1.2 on the `*Needs:*` line of §2.2, would let both uses point at a statement.

## N01 — References and names

Three entries of the References are cited at no target: Davydov–Nikshych–Ostrik §3.2 (the source of the algebra that §§0.2 and 3.1 take from BraidedFusionWittAndCores §0.2), McRae Proposition 2.11, and CGY Proposition 3.2.1 (see C02). The `*Needs:*` lines of §§4.1 and 5.1 name library declarations without namespace or code font; at the pin they are `TauCeti.IntegralLattice.DiscriminantGroup` and `TauCeti.IntegralLattice.discriminantQuadraticModule`.

## Verified sound

Earlier findings (previous review, at 0b69d93):

- R01 (§0.6 assumed a nonnegative grading that the induction's VOAs lack): repaired. §0.6 now reads "Assume a vertex subalgebra V₀⊆V with its own nonnegatively graded C₂-cofinite conformal structure and assume that A is finitely generated over V₀", §0.1 carries V₀ through tensor products and extensions, and §§3.1, 4.2, 5.1, 5.2 and 6.2 name the V₀ of each step. The argument was checked against McRae Lemma 2.8 (Mcr21 line 709): ordered words with first index ≤ −2 lie in `span{v_(−2)a}`, the rest have indices in a bounded interval and states in a finite-dimensional T.
- R02 (§0.4 restated three results of BraidedFusionWittAndCores): repaired. §0.4 now reads "Use the free-module tensor functor … from BraidedFusionWittAndCores §0.1" and "use the supplied … from its §§1.1–1.2", keeping the locality criterion as its own.
- R03 (the algebra of §3.1 had no stated input): repaired. §3.1 now reads "Construct the braided equivalence F:R^rev≃L matching W_(u,v)(0,μ) with W_(v,w)(μ,0)" and "Transport the diagonal algebra of §0.2 from R⊠R^rev along id⊠F", with §§0.2 and 1.4 on its `*Needs:*` line and the twist computed.
- C01 (description out of date): repaired; the description gives 21 sections and three declarations and describes this head. C02 ("the BRST supplier"): repaired, "of §§1.3–1.4". N01, N02: repaired (venues and locators added, E for the second category, the docstring names §§1.4, 3.1, 3.2, 6.2, 6.3).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 bases and closure | tensor product; shifted lattice; W⊗W | `C₂(V⊗W) ⊇ C₂(V)⊗W + V⊗C₂(W)`; V₀ of a product is the product; CKM2 Thm 5.5 needs one factor semisimple | closure holds on the stated data | none |
| 0.2 diagonal algebra | C=Vec; pointed ℤ/3; R with N=2, v=4 | `D=𝟙`; FPdim 9/3²=1; twist `θ_(X*)⁻¹θ_X=1`; R degenerate at `gcd(v,N)=2` | true; attribution of commutativity partial | C01 |
| 0.3 BRST operations | rank-one bc | `[ψ,ψ*] = δ − 2ψ*ψ`, so `(z−w)^N[ψ,ψ*] = −2(z−w)^N ψ*ψ ≠ 0`; signed locality at N=1 | Check true | none |
| 0.4 induction | DMNO 3.11, 3.15, 3.32 | 3.11 any braided fusion; 3.15 étale, iff; 3.32 nondegenerate | matches; supplier states 3.11 for nondegenerate C, which covers §§3.1–3.2 | none |
| 0.6 regular extensions | N=3, u=7, p=19, step (12,19,7), μ=θ | weights −2/19 and −17/19, sum −1; V₀=W⊗W graded ≥0; indices of remaining words in [−1,B) | hypothesis holds at every step; A/C₂(A) finite | none |
| 1.1 affine category | (2,5,7) | k=−2+5/7; 4 simples; s=exp(7πi/10), s²=q | matches CGY 3.1.1–3.1.2, CHY Thm 6.6, Arakawa Main Theorem | none |
| 1.2 parameter transport | N=2, u=5, v=7 vs 17 | `h_J=3v/4`: θ_J = i vs −i; dim J = sin(8π/5)/sin(7π/5) = 1 both | modulus 2uN needed for even N; Check true | C02 (degree-zero comparison) |
| 1.3 principal reduction | N=2 | `c = 1 − 6(k+1)²/(k+2)`, Virasoro; Ar1 7.1(ii), 10.2, 10.8, AvE 8.2(1)–(2) at their locators | hypotheses match | none |
| 1.4 minimal series | N=2; W(0,μ), W(μ,0) | `h=((rv−su)²−(u−v)²)/(4uv)`; `h(0,μ)=u\|μ\|²/(2v)+(u−v)(ρ,μ)/v` | formula consistent with §3.1; AvE 8.5 needs `(q,\|J\|)=1` | none |
| 2.1 W factors | CGY (4.2), Thm 4.1.1 | phase trivial when N divides `deg λ · deg μ′`; ribbon only for odd N | sufficient condition as stated | none |
| 2.2 root-lattice factor | v=3, 4 at N=2 | current i has degree `iv mod N`; free and nondegenerate iff `gcd(v,N)=1`; w=u+nv coprime to N exists | true | C02 |
| 3.1 two-W gluing | general μ∈Q; (12,19,7), θ; Hom | sum `m\|μ\|²/2+(m−2)(ρ,μ)`, integer; −1 at θ; Hom=ℂ iff λ=λ′, ν=ν′ since `J_v^i 0 ∈ Q` forces i=0 | twist 1; `\|P⁺_(u−N)\|·\|P⁺_(w−N)\|` simples | none |
| 3.2 level-rank | a ↦ a+MN; summand i | ratio `exp(−2πiva)=1`; `θ(L(Nω_i)) = exp(πivNi(M−i)/M) = q_v(Ni)` | well defined, trivial twist in the reversed product | none |
| 4.1 lattice models | trivial group; −q; convention | l=0, σ=0, r=8; class −σ; `exp(πi q_N)=exp(2πi q)`; pin: half-norm `form x x / 2` mod ℤ | Nikulin Cor. 1.10.2 hypotheses met with (r,0) | none |
| 4.2 cancellation | C=Vec; even rank | `D_C=𝟙`; mismatch character `(−1)^deg` exists only for even rank and `ψ(a)=(−1)^a` on ℤ/MN is trivial on `{Ni}` | pointed correction of §5.1 suffices | none |
| 5.1 conformal flow | L=√(2m)ℤ, h=√(2m)/2 | `⟨h,h⟩=m/2`, c=1−6m; weight `mk²−mk ≥ −m/4`; LM Prop. 4.1 `c_h=c+12(β−α)` | formulas hold | none |
| 5.2 base | (a,p,n) | `2n₁+n₂ ≡ 0`; `P⁺_0={0}` so `O_(n,p)(sl_n)=Vec`; a,p ≥ n | hypotheses of §3.1 met | none |
| 6.1 signed sequence | (2,5,17); (2,5,47); (3,7,19); (4,9,29); unsigned t | t=3, n=(12,10,2,3); t=9, (2,3); t=5, n=(12,14,17,9,3,4); t=6, (4,5); unsigned ends at 12 | Checks true; t=p−1 iff u≡N | none |
| 6.2 realization (headline) | step i | gluing (a_i,p,a_(i+1)) in rank n_(i+1): sums ≡ 0, all ≥ n_(i+1), coprime to p; final a_t=u | route sound | none |
| 6.3 recognition consumer | levels 0, 1 | TypeAFusionReconstruction §2.2: period Nu or 2Nu, levels 0 and 1 separate | consistent | none |
| `exists_prime_signedRankSequence` | N=2, u=5, v=17 | witness p=17, t=3, n=(12,10,2,3) checked in Lean; `simp` and `aesop` do not close it | true, not padding | none |
| two sanity checks | p arbitrary | first not closed by `simp`; second is a ring identity | marked as sanity checks in the file | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | VertexOperatorAlgebrasAndTensorCategories §§6.3a, 10.4 | yes (this pull request) | yes | fusion bifunctor; predicate with regularity separate |
| 0.2 | PivotalSpherical §§6.2, 6.4, 6.5, 10.1, 11.1 | yes (main) | yes | §6.5: canonical algebra for fusion C |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.5, 2.1–2.2 | yes (main) | yes | ids resolved, openings read |
| 0.2 | FullCentresAndModularInvariants §1.2 | yes (open, new roadmap) | for nondegenerate C | C01 |
| 0.2 | BraidedFusionWittAndCores §0.2 | yes (open, new roadmap) | yes | algebra of `C₁^rev ≃ D₁`, no nondegeneracy |
| 0.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes (main) | yes | factorizability |
| 0.2, 0.4, 0.5, 3.1, 3.2 | TensorGroupActionsAndEquivariantization §0.3 | yes (main) | yes | semisimple braided C, commutative A, no rigidity assumed |
| 0.3, 0.5 | TensorGroupActionsAndEquivariantization Layer 4 | yes (main) | yes | HKL 3.2, 3.4 under their hypotheses |
| 0.3, 1.1, 1.3 | AffineLieAlgebras §§A6.1, A6.2 | yes (main) | yes | vacuum algebra with `FormalVertexAxioms` |
| 0.3 | VertexOperatorAlgebrasAndTensorCategories §§0.1, 0.2a | yes | yes | |
| 0.4 | BraidedFusionWittAndCores §§0.1, 1.1, 1.2 | yes (open) | yes | free-module functor and adjoints; both formulas for nondegenerate C |
| 0.5 | VertexOperatorAlgebrasAndTensorCategories §§0.2a, 1.1, 1.2, 1.2b, 1.6, 6.3a, 8.1, 9.2a, 9.2b | yes | yes | |
| 0.6 | VertexOperatorAlgebrasAndTensorCategories §§10.4, 1.2, 3.0, 4.1, 4.3 | yes | yes | §4.1: module cofiniteness for a nonnegatively graded C₂-cofinite VOA, applied to V₀ |
| 1.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3a, 1.1, 1.2b, 3.0, 8.1, 9.2a, 9.2b | yes | yes | |
| 1.1, 1.2 | QuantumGroupModularData §§1.1, 1.2, 1.3, 2.2, 3.1, 4.1 | yes (main) | yes | twist `s^(L(λ,λ+2ρ))` |
| 1.2, 3.2, 6.3 | TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2 | yes (open, new roadmap) | yes | §2.2 read at its head |
| 1.3 | VertexOperatorAlgebrasAndTensorCategories §§0.2a, 1.1, 1.2, 1.2b, 4.0 | yes | yes | |
| 1.4, 2.1 | VertexOperatorAlgebrasAndTensorCategories §§10.4, 3.0, 4.3, 5.1, 6.3a, 10.1, 10.2, 10.3 | yes | yes | |
| 3.2, 4.1 | ConcreteFusionCategories §§2.1, 2.2 | yes (main) | yes | quadratic forms, nondegeneracy |
| 4.1 | IntegralLattices §§1G, 1H, 5B | yes (main) | yes | 5B states Theorem 1.10.1 and Corollary 1.10.2 in the half-norm convention |
| 4.1, 5.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3c, 0.2a, 10.4, 1.1, 1.2b, 6.3a, 10.2, 10.3 | yes | yes | §0.3c owns the carrier; modules and regularity are this roadmap's |

- Source locators checked against the text: 52 (CGY 15; Arakawa 6; Arakawa–van Ekeren 3; DMNO 3; Creutzig–Kanade–McRae 5; HKL 3; Laber–Mason 3; Creutzig 5; Creutzig–Huang–Yang 1; Ostrik–Sun 1; McRae 2; Davydov–Nikshych–Ostrik 1; Nikulin 4, in the Russian original), all at the cited statement.
- Library declarations opened at the pin: `TauCeti.IntegralLattice.discriminantQuadraticMap` and `discriminantQuadraticModule` (`TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Quadratic.lean`), `DiscriminantGroup` (`…/Discriminant/Group.lean`), the files of `TauCeti/Algebra/Vertex` (no conformal VOA, ordinary-module category or lattice VOA carrier), Mathlib `Nat.forall_exists_prime_gt_and_modEq` (`Mathlib/NumberTheory/LSeries/PrimesInAP.lean`).
- Cross-roadmap citations resolved: 21 rows above, 12 roadmaps (9 on main or in this pull request, 3 open new roadmaps read at their heads).
- Dependency check: `depcheck: 153 roadmaps, 788 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. All automatic checks passed at this head; no change outside the two roadmap folders and the fingerprint record.
- Elaboration of `Suggested.lean`: three `sorry` warnings and nothing else. The three elaborated types were compared with §6.1 (modulus `if Even N then 2uN else uN`, range `i ≤ t+1`, endpoints N and u−N); no section variables are in play.
- Downstream use: realization theorem (Summary, §6.2), 6 clauses: moderately rational VOA → VertexOperatorAlgebrasAndTensorCategories §10.4; braided structure on the extension's modules → §0.5; `O_(u,v)(sl_N)` → §1.1; gluing algebra → §3.1 with §0.2 and BraidedFusionWittAndCores §0.2; regular extension at each step → §0.6 with the V₀ of §0.1; transport from p to v → §1.2. In Lean: not statable, and the docstring's reason holds at the pin.
- Downstream use: recognition consumer (§6.3), 2 clauses: recognition hypotheses → TypeAFusionReconstruction §§1.1–2.2; realization → §6.2.
- Filed text: none found.

Overlap check: read AffineConformalEmbeddings, AffineLieAlgebraTensorCategories, TypeAFusionReconstruction, BraidedFusionWittAndCores, TensorGroupActionsAndEquivariantization (main and its two open revisions, which keep §0.3 and Layer 4), VertexOperatorAlgebrasAndTensorCategories, BraidedFusionAndModularData; free-module functor and dimension formulas: BraidedFusionWittAndCores, cited; local modules: TensorGroupActionsAndEquivariantization §0.3, cited; admissible levels and the extension equivalence of §0.5: this roadmap (AffineLieAlgebraTensorCategories excludes admissible levels and states the case v=1 for every g; AffineConformalEmbeddings cites §§0.1 and 0.5 and says how its tensor-product section differs); quantum principal reduction, minimal series and level-rank duality: no other owner found.

Source independence: 16 passages compared with 10 sources, none shared beyond formulas and statements of a dozen words; largest share CGY, 13 of about 45 locators in the layers; contents compared with CGY (§§3.1–3.3, 4.1–4.3 against Layers 0–6): independent, the layers for extensions, the quantum reduction, lattices and conformal flow have no counterpart there and level-rank duality stands after the W-factors.

Research link: the headline is Theorem 4.3.2 of Creutzig–Gannon–Yang (preprint, 2026), reconstruction of type-A modular categories by VOAs; it uses Arakawa (2015) and Arakawa–van Ekeren (2019) for W-algebras, Creutzig–Huang–Yang (2018) and Creutzig (2019) for admissible levels, Creutzig–Kanade–McRae (2022, 2024) for extensions and gluing, Ostrik–Sun (2014). Rests on the README's references and CGY §1.

Scope: mainstream mathematics — headline carried by the preprint arXiv:2611.41450v2 (unpublished) together with refereed literature stating its notions: Arakawa, Ann. Math. 182 (2015); Arakawa–van Ekeren, CMP 370 (2019); Creutzig–Huang–Yang, CMP 362 (2018); Creutzig–Kanade–McRae, Adv. Math. 396 (2022). Venues read from the preprint's bibliography; its authors are not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Nikulin, the printed pages 108–110 and 117 of the English translation: the translation could not be read; the statements (the form with values in ℚ/2ℤ, Theorem 1.3.3, Theorem 1.10.1 and Corollary 1.10.2) were read in the Russian original, whose pagination differs.
- The checks the description reports as run on the author's side were not reproduced; the dependency check, the section check and the elaboration were run here.

## Source issues

- **Error** in CGY at §4.3, p. 17: the source says the categories for v and v+ℓNu are braided equivalent for every integer ℓ, citing a "Proposition 2.5.3"; it should be for odd N, and for even N only for even ℓ (Corollary 2.5.3(ii)); affects the proof.
- **Error** in CGY at §4.3, pp. 17–18: the source says t is u⁻¹N mod p with ranks of sign (−1)^(t+i) for i up to t; it should be t ≡ −u⁻¹N, signs (−1)^(t+i+1) and i up to t+1, since otherwise the last numerator is p−u; affects the proof.
- **Misprint** in CGY at the proof of Theorem 4.2.1, p. 17: the source says the Hom space is one-dimensional when two greatest common divisors of weight labels agree; it should be when the label pairs are equal; affects nothing.
- **Misprint** in CGY at equations (4.6) and (4.8), p. 15: the source says the dimension of the right-factor simple is evaluated with exponent v/u and the sign uses the degree of λ; it should be exponent u/v, as in (4.4), and the degree of λ′; affects nothing.

## For the human reviewers

- The headline's source is a preprint of December 2026. The README departs from it in two places recorded in its References (the even-N modulus, the sign and range of the rank sequence); both were recomputed here, and the corrected induction is in no published text.
- Not tested: the English translation of Nikulin's paper could not be read, so its page numbers in §4.1 and the References are unchecked; the statements agree with the Russian original.
