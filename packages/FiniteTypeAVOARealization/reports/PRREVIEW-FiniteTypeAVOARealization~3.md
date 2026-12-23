# Review of FiniteTypeAVOARealization (pull request #6778 at 0b69d93)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all P2. The three findings of the previous review are repaired (the even-N modulus, the local-module supplier, the diagonal algebra). The new ones: the regular-extension theorem of §0.6 assumes a nonnegatively graded conformal vector that the VOAs produced by the induction do not supply (the N=3, u=7, p=19 control already produces a weight −1 state), §0.4 states again three results that BraidedFusionWittAndCores states, and the algebra structure of the gluing object of §3.1 rests on a braid-reversed equivalence that no section states. There are two small corrections and two format notes, none blocking; one point is left for the human reviewers.

## R01 (P2) — §0.6 assumes a conformal vector with nonnegative grading on V, and the VOAs to which §§4.2 and 6.2 apply it are earlier extensions that are given none

§0.1 claims closure under finite local extension for "regular, simple, self-contragredient, C₂-cofinite VOAs with lower-bounded integer grading", by §§0.5–0.6. §0.6 (lines 197–202) proves C₂-cofiniteness of the extension only under "Assume that V carries a conformal vector, possibly different from the one grading A, for which its grading is nonnegative", and its conclusion grants no such vector to the extension ("No CFT-type conclusion is asserted when the extension has negative conformal weights"). So an output of §0.6 is not known to be an admissible input of §0.6, yet §4.2 ("Construct the extension by §0.1") and every step of §6.2 extend a tensor product one factor of which is an earlier extension. An implementer reaches the first cancellation step and cannot apply the theorem.

The case is not hypothetical. With the README's formula of §1.4, the summand `W_(u,v)(0,μ)* ⊠ W_(v,w)(μ,0)` of the algebra of §3.1 has lowest weight `m·|μ|²/2 + (m−2)(ρ,μ)` with `m = (u+w)/v`. In the README's control N=3, u=7, p=19 the sequence is n=(12,14,17,9,3,4), with pair sums (26,31,26,12,7); the last gluing step has `(u,v,w)=(12,19,7)` in rank 3, so m=1, and for μ=θ=ω₁+ω₂ (in `P⁺_16∩Q`) the two weights are `(50−98)/456 = −2/19` and `(50−288)/266 = −17/19`, sum −1. The VOA realizing `O_(12,19)(sl_3) ⊠ O_(7,19)(sl_3)` therefore has a nonzero weight −1 space under its own conformal vector, and it is this VOA (tensored with the reversed factor) that §4.2 extends next.

The smallest change keeps the argument and moves the hypothesis to where it holds: in §0.6 assume a C₂-cofinite vertex subalgebra `V₀ ⊆ V`, nonnegatively graded for some conformal vector of its own, over which A is a finitely generated module, and use `C₂(A) ⊇ span{v_(−2)a : v ∈ V₀}` with VertexOperatorAlgebrasAndTensorCategories §4.1 applied to V₀. In §0.1 record V₀ among the data carried through tensor products and extensions (an extension of V keeps the V₀ of V). In the induction V₀ is the tensor product of the principal W-algebras and the lattice VOAs with their unshifted conformal vectors, over which every later extension is a finite sum of ordinary modules.

## R02 (P2) — §0.4 states as its own targets the free-module functor and the two Frobenius–Perron formulas that BraidedFusionWittAndCores §§0.1, 1.1 and 1.2 state

§0.4 (lines 143–149) asks to construct `F_A(X) = X ⊗ A` with its adjunction and to prove `FPdim(C_A) = FPdim(C)/FPdim(A)` ([DMNO] Lemma 3.11) and, for nondegenerate C, `FPdim(C_A^loc) = FPdim(C)/FPdim(A)²` ([DMNO] Corollary 3.32). BraidedFusionWittAndCores, a new roadmap of pull request #6418, states the same three: its §0.1 constructs "the free-module central functor and forgetful adjoints" for a connected étale algebra, §1.1 proves the first formula from the same Lemma 3.11, and §1.2 the second from the same Corollary 3.32, with the nondegeneracy of `C_A^loc`. Two roadmaps would own one set of statements. The pull request's description already names #6418 as the source of "finite tensor/local-algebra" inputs, but the README does not cite that roadmap anywhere.

Cite BraidedFusionWittAndCores §§0.1, 1.1 and 1.2 in §0.4 for the functor, the adjunction and the two formulas (their hypotheses, connected étale A in a nondegenerate braided fusion C, cover the uses in §§3.1 and 3.2), add them to the `*Needs:*` line, and keep as this roadmap's own what that roadmap does not state: the criterion that `F_A(X)` is local exactly when X centralizes A ([DMNO] Lemma 3.15) and the instruction to compare induced objects by the adjunction before counting.

## R03 (P2) — The algebra structure of the gluing object of §3.1 comes "from the braid-reversed factor correspondence", which no section states

§3.1 (lines 382–383) says: "Supply its multiplication, unit, connected étale structure, trivial twist and pairing from the braid-reversed factor correspondence." That correspondence is the input that makes `A=⊕ W_(u,v)(0,μ)* ⊠ W_(v,w)(μ,0)` an algebra at all, and it is where the hypothesis `u ≡ −w (mod v)` is used; the phrase occurs nowhere else in the README. §1.2 asks only for "the reversed-braiding comparison used by level-rank", and §2.2 uses the primary source's Corollary 3.2.2 for nondegeneracy, not a reversed equivalence. The source obtains it in two steps (CGY line 593–598): its Corollary 3.2.4 gives a braid-reversed equivalence of the degree-zero subcategories `O⁰_(v,u)` and `O⁰_(v,w)` when `u ≡ −w (mod v)`, and the algebra is then the canonical one attached to a braid-reversed equivalence. Neither step is a target here, and §0.2, which owns that canonical algebra, is not on §3.1's `*Needs:*` line.

State the first step as a target with its hypotheses, in §2.2 or §3.1: for `gcd(u,v)=gcd(v,w)=1` and `u ≡ −w (mod v)`, a braid-reversed equivalence between the root-lattice subcategories of `W^R_(u,v)` and `W^L_(v,w)` matching `W_(u,v)(0,μ)` with `W_(v,w)(μ,0)` (CGY Corollary 3.2.4 with Proposition 3.2.3 and Theorem 4.1.1). Then say that A is the diagonal algebra of §0.2 for that subcategory, transported along the equivalence, and add §0.2 to the `*Needs:*` of §3.1. The twist is then a one-line Check: the summand has twist `exp(πi·m·(μ,μ+2ρ))` with `m=(u+w)/v`, which is 1 for μ in the root lattice.

## C01 — The description still gives counts and a control from earlier heads

"The 15-section charter" and, under Validation, "15 unique sections, one Needs paragraph each, 29 manually audited local edges" and "Two native ZMod signatures are admitted": the head has 21 numbered sections and three declarations in `Suggested.lean`, the first of which is the §6.1 existence statement. "(N,u,v,p)=(2,5,7,17) would end at 12 instead of 5" uses a pair that the head rejects (17 ≢ 7 mod 20; the README's controls are v=17, p=17 and v=7, p=47). The paragraph "Section-anchor follow-up" describes the state at commits before the revision ("Its full external check is pending"). The text that would be right: 21 sections, three declarations, the controls of the README's Checks, and the section-anchor paragraph dropped or reduced to its outcome.

## C02 — §2.1 refers to "the BRST supplier", which is now this roadmap's own §§1.3–1.4

§2.1 (lines 339–340) says "use the actual W_(u,v)(sl_N) of the BRST supplier". The reduction and the minimal series are §§1.3–1.4 of this roadmap (and §2.1's `*Needs:*` cites §1.4), so a reader looks for a supplier roadmap that does not exist. "of §§1.3–1.4" would be right.

## N01 — Locators and references

§1.1 cites Arakawa's Duke paper for the classification of ordinary simples without a theorem number; Ostrik–Sun (Comm. Math. Phys. 326 (2014), 49–61) and [DMNO] have no venue in the References; *Gluing vertex algebras* is listed there and cited at no target (its Main Theorem 1 is what the primary source uses for the algebra of §3.1, see R03).

## N02 — Wording

§4.2 uses D for the second category and `D_C` for the algebra in one sentence ("transport D_C⊠1 … equivalence with D"); §0.2 now writes E for the second category. The module docstring of `Suggested.lean` names only the §6.2 theorem as not statable; §§1.4, 3.1, 3.2 and 6.3 are not statable for the same reason and one clause would say so.

## Verified sound

Earlier findings (previous review, at bc6a4c2):

- R01 (even-N modulus): repaired. §1.2 now reads "`p ≡ v` modulo uN when N is odd and modulo 2uN when N is even", §6.1 chooses p accordingly, §6.2 transports "with the modulus 2uN for even N", and the Checks carry the negative control N=2, u=5, v=7/17.
- R02 (local modules attributed to Mathlib): repaired. §§0.2, 0.4, 3.1, 3.2 cite TensorGroupActionsAndEquivariantization §0.3; the induction functor is §0.4 (see R02 above for what §0.4 now duplicates).
- R03 (second construction of the diagonal algebra): repaired. §0.2 takes it "from PivotalSpherical §6.5 … and its commutativity in `C ⊠ C^rev` from FullCentresAndModularInvariants §1.2 … No second construction of the multiplication is made here."
- C01, C02, C03, N01: repaired (Theorems 4.1.1, 4.2.1, 3.3.1; Laber–Mason Proposition 4.1, Theorems 4.10, 4.12; Creutzig–Huang–Yang and Creutzig cited; §6.1 stated in Lean, sanity checks marked, docstring names §6.2). The two questions are answered in §2.2 and in the Checks.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4 induction and dimensions | DMNO Lemmas 3.11, 3.15, Cor. 3.32 read | 3.11 connected étale, braided fusion; 3.15 étale; 3.32 nondegenerate, connected étale | statements match; three also in BraidedFusionWittAndCores | R02 |
| 0.6 regular finite extensions | N=3, u=7, p=19, step 4; N=2 gluing | lowest weight of θ-summand −2/19 − 17/19 = −1; N=2: (s−1)((s+1)m/4 − 1), zero at m=1, s=3 | hypothesis fails on the next base's own grading | R01 |
| 1.1 affine category | (2,5,7) | k=−2+5/7, 4 simples, s=exp(7πi/10), s²=q; CGY Thm 3.1.1 credits [CHY], [C] | matches CGY 3.1.1–3.1.2, CHY Thm 6.6, Creutzig Main Thms 1–3 | none |
| 1.2 parameter transport | N=2, u=5, v=7 vs 17 | h_J=3v/4: θ_J = i vs −i; dim J = sin(8π/5)/sin(7π/5) = 1 both; c_(J,J) = i vs −i | modulus 2uN needed for even N; README correct | none |
| 1.3 principal reduction | N=2; Ar1 §1, 7.1, 10.2, 10.8; AvE 8.2(1)–(2) | c = (N−1) − N(N²−1)(u−v)²/(uv); N=2: 1−6(u−v)²/(uv); bc check: (z−w)^N[ψ,ψ*] = −2(z−w)^N ψ*ψ | locators and hypotheses match | none |
| 1.4 minimal series | N=2; (2,3,4); (6,8,9) | h = ((rv−su)²−(u−v)²)/(4uv); (2,3,4): 3 classes, root-lattice representatives reach 2; gcd(9,6)=3 | Thm 8.5 needs (q,\|J\|)=1 with q=v; Check true | none |
| 2.1 W factors | CGY Thm 4.1.1, (4.5)–(4.8) | sign (−1)^deg on dimensions and twists for even N; ribbon only for odd N | matches | C02 |
| 2.2 root-lattice factor | v=3, 4 at N=2; general d | fixed point of J_v^i forces d \| gcd(v,N); w=u+nv with gcd(w,N)=1 exists; deg of current i is iv mod N | free iff gcd(v,N)=1; nondegenerate | R03 (reversed equivalence) |
| 3.1 two-W gluing | twist of summand; Hom formula | exp(πi m(μ,μ+2ρ)) = 1 for μ∈Q; Hom=ℂ iff label pairs equal | true; algebra input unnamed | R03 |
| 3.2 level-rank | q_v on ℤ/MN; summand i | q_v(a+MN)/q_v(a) = exp(−2πiva) = 1; θ(L(Nω_i)) = exp(πivNi(M−i)/M) = q_v(Ni) | well defined, trivial twist; matches CGY 3.3.1, OS Rem. 5.3 | none |
| 4.1 lattice models | trivial group; rank bound | rank 0; IntegralLattices 5B: t₊−t₋ ≡ sign q (8), rank ≥ l(A_q) | consistent | none |
| 4.2 cancellation | C=Vec; C pointed ℤ/3 | D_C=𝟙; FPdim 9/3² = 1 | consistent; extension step uses 0.6 | R01 |
| 5.1 conformal flow | L=√(2m)ℤ, h=√(2m)/2 | c=1−6m; weight of charge k√(2m) is mk²−mk ≥ −m/4; LM Prop. 4.1 c_h = c − 12⟨h,h⟩ | formulas hold | none |
| 5.2 base | (a,p,n) with a≡−n (p) | hypotheses of 3.1: a,p,n ≥ n, gcds 1; P⁺_0={0} so O_(n,p)(sl_n)=Vec | consistent | none |
| 6.1 signed sequence | (2,5,17); (2,5,47); (3,7,19); (4,9,29) | t=3, n=(12,10,2,3); t=9, (2,3); t=5, n=(12,14,17,9,3,4); t=6, (4,5); 2n₁+n₂≡0; t=p−1 iff u≡N | README's sequence correct | none |
| 6.2 realization (headline) | step i with (a_i,p,a_(i+1)) | a_i ≡ ±u ≢ 0, a_i ≥ n_(i+1), a_i+a_(i+1) ≡ 0; final a_t = u | route sound up to R01, R03 | R01, R03 |
| 6.3 recognition consumer | levels 0, 1 | TypeAFusionReconstruction §2.2 treats level 1 by cyclic forms, level 0 by Vec | consistent with the Checks | none |
| `exists_prime_signedRankSequence` | N=2, u=5, v=17 | witness p=17, t=3, n=(12,10,2,3) checked in Lean; `simp` does not close it | true, not padding | none |
| two sanity checks | p=0, 1, 17 | −(tu)=N; (t+1)u = u−N; pair sums cancel | true for all p; marked as sanity checks | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | VertexOperatorAlgebrasAndTensorCategories §10.4 | yes (this pull request) | yes | moderately rational predicate, regularity separate |
| 0.2 | PivotalSpherical §§6.2, 6.4, 6.5, 10.1, 11.1 | yes (main) | yes | §6.5 read: canonical algebra as internal end |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.5, 2.1–2.2 | yes (main) | yes | headings and openings read |
| 0.2 | FullCentresAndModularInvariants §1.2 | yes (open, new roadmap) | yes | commutativity in `C ⊠ C^rev` |
| 0.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes (main) | yes | factorizability |
| 0.2, 0.4, 0.5, 3.1, 3.2 | TensorGroupActionsAndEquivariantization §0.3 | yes (main) | yes | local modules, relative product, descended braiding, ribbon endpoint |
| 0.3, 0.5 | TensorGroupActionsAndEquivariantization Layer 4 | yes (main) | yes | vertex operator superalgebra definition; HKL 3.2/3.4 under their hypotheses |
| 0.3, 1.3 | AffineLieAlgebras §§A6.1, A6.2 | yes (main) | yes | formal vertex algebras, vacuum algebra |
| 0.3 | VertexOperatorAlgebrasAndTensorCategories §§0.1, 0.2a | yes | yes | conformal VOA data |
| 0.4 | FiniteTensorAndExactModuleCategories §0.5; BraidedFusionAndModularData §§0.1, 1.2 | yes (main) | yes | FP theory, centralizers |
| 0.5 | VertexOperatorAlgebrasAndTensorCategories §§0.2a, 1.1, 1.2, 1.2b, 1.6, 6.3a, 8.1, 9.2a, 9.2b | yes | yes | fusion bifunctor, associator, braiding |
| 0.6 | VertexOperatorAlgebrasAndTensorCategories §§10.4, 1.2, 3.0, 4.1, 4.3 | yes | §4.1 only for a nonnegatively graded C₂-cofinite VOA | R01 |
| 1.1 | AffineLieAlgebras §A6.2 | yes (main) | yes | vacuum algebra `Vκ` with its vertex-algebra structure and noncritical Sugawara vector; the simple quotient is §1.1's own |
| 1.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3a, 1.1, 1.2b, 3.0, 8.1, 9.2a, 9.2b | yes | yes | |
| 1.1, 1.2 | QuantumGroupModularData §§1.1, 1.2, 1.3, 2.2, 3.1, 4.1 | yes (main) | yes | twist `s^(L(λ,λ+2ρ))` |
| 1.2, 3.2, 6.3 | TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2 | yes (open, new roadmap) | yes | §2.2: period Nu (N odd), 2Nu (N even); levels 0, 1 separate |
| 1.3 | VertexOperatorAlgebrasAndTensorCategories §§0.2a, 1.1, 1.2, 1.2b, 4.0 | yes | yes | C₂ Poisson quotient |
| 1.4, 2.1 | VertexOperatorAlgebrasAndTensorCategories §§10.4, 3.0, 4.3, 5.1, 6.3a, 10.1, 10.2, 10.3 | yes | yes | |
| 3.2, 4.1 | ConcreteFusionCategories §§2.1, 2.2 | yes (main) | yes | quadratic forms, canonical ribbon data |
| 4.1 | IntegralLattices §§1G, 1H, 5B | yes (main) | yes | 5B existence criterion |
| 4.1, 5.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3c, 0.2a, 10.4, 1.1, 1.2b, 6.3a, 10.2, 10.3 | yes | yes | §0.3c owns the carrier only; modules and regularity are this roadmap's |

- Source locators checked against the text: 40 (CGY 11; Arakawa 7; Arakawa–van Ekeren 5; DMNO 3; Creutzig–Kanade–McRae 3; HKL 2; Laber–Mason 3; Creutzig–Huang–Yang 1; Creutzig 4; Ostrik–Sun 1), all at the cited statement.
- Library declarations opened at the pin: Tau Ceti `FormalVertexAxioms` (`TauCeti/Algebra/Vertex/Axioms.lean`), `WeakModule` (`TauCeti/Algebra/Vertex/Module/Basic.lean`), `discriminantQuadraticModule` and `DiscriminantGroup` (used in `TauCeti/LinearAlgebra/IntegralLattice/TwoElementary.lean`); Mathlib `Nat.forall_exists_prime_gt_and_modEq` (`Mathlib/NumberTheory/LSeries/PrimesInAP.lean`). No affine or lattice VOA carrier and no local-module file at the pins.
- Cross-roadmap citations resolved: 21 rows above, 12 roadmaps (10 on main or in this pull request, 2 open new roadmaps).
- Dependency check: `depcheck: 103 roadmaps, 445 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the two open suppliers read at their heads.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: three `sorry` warnings and nothing else. The three elaborated types were compared with §6.1; no section variables are in play and nothing changed.
- Downstream use: realization theorem (Summary, §6.2), 6 clauses: moderately rational VOA → VertexOperatorAlgebrasAndTensorCategories §10.4; braided structure on the extension's ordinary modules → §0.5; `O_(u,v)(sl_N)` → §1.1; gluing algebra → §3.1, structure without a stated provider (R03); regular extension at each step → §0.6, hypothesis not available (R01); transport from p to v → §1.2. In Lean: not statable, and the docstring's reason holds at the pin.
- Downstream use: recognition consumer (§6.3), 2 clauses: recognition hypotheses → TypeAFusionReconstruction §§1.1–2.2; realization → §6.2.
- Filed text: none found.

Overlap check: read AffineConformalEmbeddings, AffineLieAlgebraTensorCategories, TypeAFusionReconstruction, BraidedFusionWittAndCores, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, QuantumGroupModularData; free-module functor and the two dimension formulas: BraidedFusionWittAndCores §§0.1, 1.1, 1.2 (R02); admissible levels: this roadmap (AffineLieAlgebraTensorCategories excludes them and names this roadmap); extension equivalence §0.5: this roadmap (AffineConformalEmbeddings cites it); local modules: TensorGroupActionsAndEquivariantization §0.3, cited.

Source independence: 15 passages compared with 9 sources, none shared beyond formulas and statements of a dozen words; largest share CGY, 11 of about 43 locators; contents compared with CGY (its §§2, 3.1–3.3, 4.1–4.3 against Layers 0–6): independent, the README has layers of its own for extensions, the quantum reduction, lattices and conformal flow, and places level-rank after the W-factors.

Research link: the headline is Theorem 4.3.2 of Creutzig–Gannon–Yang (preprint, 2026), reconstruction of type-A modular categories by VOAs; it rests on Arakawa (2015) and Arakawa–van Ekeren (2019) for W-algebras, Creutzig–Huang–Yang (2018) and Creutzig (2019) for admissible levels, Creutzig–Kanade–McRae (2024) for extensions, Ostrik–Sun (2014) for level-rank duality. Rests on the README's references and CGY §1.

Scope: mainstream mathematics — the headline is carried by the preprint arXiv:2611.41450v2 (not yet published), together with refereed literature stating its notions: Arakawa, Ann. Math. 182 (2015); Arakawa–van Ekeren, CMP 370 (2019); Creutzig–Huang–Yang, CMP 362 (2018); Creutzig–Kanade–McRae, Mem. AMS 295 (2024). Venues read from the preprint's bibliography; its authors are not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Nikulin, Theorem 1.10.1 and Corollary 1.10.2: not read; §4.1's existence claim was compared with IntegralLattices 5B only.
- Arakawa's Duke paper (classification of ordinary simples, §1.1) and Creutzig–Kanade–McRae, *Gluing vertex algebras*: cited without a locator at a target; not opened.
- The checks the description reports as run on the author's side cannot be reproduced here.

## Source issues

- **Error** in CGY at §4.3, p. 17: the source says the categories for v and v+ℓNu are braided equivalent for every integer ℓ, citing a "Proposition 2.5.3"; it should be for odd N, and for even N only when ℓ is even (Corollary 2.5.3(ii)); affects the proof.
- **Error** in CGY at §4.3, pp. 17–18: the source says t is u⁻¹N mod p with ranks of sign (−1)^(t+i) for i up to t; it should be t ≡ −u⁻¹N, signs (−1)^(t+i+1), and i up to t+1, since otherwise the last numerator is p−u; affects the proof.
- **Misprint** in CGY at the proof of Theorem 4.2.1, p. 17: the source says the Hom space is one-dimensional when two greatest common divisors of weight labels agree; it should be when the label pairs are equal; affects nothing.
- **Misprint** in CGY at equations (4.6) and (4.8), p. 15: the source says the dimension of the right-factor simple is evaluated at the root of unity with exponent v/u, and the sign uses the degree of λ; it should be exponent u/v, as in (4.4), and the degree of λ′; affects nothing.
- **Misprint** in Laber–Mason arXiv:1308.0557v1 at §4.2, before Theorem 4.12: the source says the shifted conformal vector is ω minus the translate of h; it should be plus, as in Proposition 4.1; affects nothing.
- **Misprint** in Arakawa–van Ekeren arXiv:1612.09100 at reference [5]: the source says Arakawa's Annals paper ends on page 604; it should be 694; affects nothing.

## For the human reviewers

- The README departs from its primary source in two places it records in its References (the even-N modulus and the sign and range of the rank sequence in §6.1); both corrections were recomputed here, but the corrected induction appears in no published text.
- Not tested: Nikulin's paper could not be read; §4.1 was compared with IntegralLattices 5B only.
