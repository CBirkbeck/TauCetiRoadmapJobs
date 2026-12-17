<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36883#issuecomment-7793509893 -->
Review (claude) of bff9b83

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (the definitions of 1.1, 3.1, 9.1, 9.3, 10.1, the statements of 1.2, 4.2, 5.1, 8.1, 11.5, 12.5 against AAC26; 10.1 against Li21; 1.1 and 1.2 against Loc10), none shared beyond what the mathematics forces; AAC26 is Lean code without prose, and the README's statements are sentences, not its declarations; largest share AAC26, 109 of 112 locators; contents compared with AAC26's folders: independent.

**Research link:** Layer 10's measured systems are set beside bivariant Sylvester module rank functions (Li 2019, Definition 3.1) and Layer 1's rank distance beside the valuation metric (Lochmann 2010, Lemma 4); the statements themselves come from AAC26 (Alpöge, Anonymous, Claude; Sutherland's edition, 2026), an unrefereed machine-written development. Rests on the README's source lines and the three texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The four hypotheses of 4.1 admit a function with negative values, so the claimed measure does not exist

   An implementer who states 4.1 as written states a false theorem, and the first line of its route ("Consequences of (b) and (d). G ≥ 0, G is decreasing in each variable", in the route of 4.1) cannot be proved. Hypothesis (d) only bounds G from above (`sup_b G(a, b) → 0`), and (b) is insensitive to adding a function of a alone or of b alone, so nothing bounds G from below.

   Take σ(t) = 1/(1 + e^(−t)) and `G(a, b) = 1 − σ(a) − σ(b)`. (a) G takes values in (−1, 1). (b) Every rectangle sum is 0, because G is a sum of a function of a and a function of b. (c) G is continuous. (d) `sup_b G(a, b) = 1 − σ(a) → 0` as a → +∞ (the supremum is the limit b → −∞), and symmetrically in b. So (a)–(d) hold. But `G(3, 3) = 1 − 2σ(3) ≈ −0.905 < 0`, and no measure has a negative value on the quadrant Q(3, 3). The statement "there is exactly one finite Borel measure ν with ν(Q(a, b)) = G(a, b)" therefore fails for this G.

   The smallest change: add "G ≥ 0" to the hypotheses (as part of (a), say: "0 ≤ G and G is bounded"), and in the route replace "Consequences of (b) and (d). G ≥ 0, …" by "Consequences of G ≥ 0, (b) and (d). 0 ≤ G(a′, b) ≤ sup_b G(a′, b) → 0, so letting a′ → +∞ in (b) gives G(a, b) ≥ G(a, b′); likewise in a". With G ≥ 0 the rest of the route goes through, and the example above is excluded (it is negative at (3, 3)); it would make a good negative-control Check, "nonnegativity is needed". The converse sentence stays true, since a quadrant function is nonnegative. The application in 4.2 is unaffected: there `G(a, b) = val(x_a ⊓ y_b) ≥ 0` by 1.1; its hypothesis list ("checking each hypothesis") gains the line "G ≥ 0 by 1.1".

**Summary.** The design needs one change before it is accepted: the theorem on bivariate survival functions (4.1) is false as stated, because its four hypotheses do not make G nonnegative, and its route asserts that they do. Adding the hypothesis G ≥ 0 repairs it and leaves the one use (4.2) untouched. Everything else I recomputed held: the other 46 targets, their Checks, the supplier citations and the library names. There are seven small corrections and three format notes, none blocking.

## C01 — The Check on the subgroups of ℤ in 1.1 concludes more than it shows

The Check proves that no val satisfies (i)–(iv) on the subgroups of ℤ, then says "So (iv) is not implied by (i) and (ii)". That needs a val satisfying (i), (ii) (and (iii)) there, which the Check does not give, so a reader cannot tell whether the lattice fails for (iv) or already for (i)–(ii). The conclusion is true: put `val(0) = 0` and `val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n))` for n ≥ 1 (sum over primes). It is modular because gcd and lcm take the minimum and maximum of each `v_p`; strictly monotone because nℤ ⊊ mℤ raises some `v_p` and lowers none, and every value on a nonzero subgroup is positive; (iii) holds because increasing chains of subgroups of ℤ are stationary; and (iv) fails on 2ⁿℤ, whose only lower bound is 0 while `val(2ⁿℤ) → Σ_(p≠2) 2^(−p) > 0`. Adding this one sentence makes the "So" follow.

## C02 — The route of 7.2(a) writes the shifted index with the wrong sign

In the route of 7.2(a) the inner join is correctly found to be `x_(c′−c)`, and the next sentence says "Left-continuity then gives x_(c−c′) in the limit". The letter c is also used for both the constant and the level. With the level called a: `(x ∗ const_c)_a = ⨅_(c′<a) x_(c′−c) = x_(a−c) = shift_c(x)_a`. Write the limit as `x_(a−c)`.

## C03 — `LinearMap.proj` is not in the file the supplier contract names

The contract "`LinearAlgebra/Pi.lean`: `LinearMap.pi`, `LinearMap.proj`, `Submodule.pi`" sends a reader to a file that does not declare the projection: at the pin `LinearMap.proj` is declared in `Mathlib/Algebra/Module/Pi.lean` (in `namespace LinearMap`), while `LinearMap.pi` and `Submodule.pi` are in `Mathlib/LinearAlgebra/Pi.lean`. Name the two files.

## C04 — The Conventions say the roadmap reuses none of the source's identifiers, but val, rel and several terms are the source's

The sentence "The statements here are self-contained and reuse none of its identifiers" (Conventions, Sources) is contradicted by the notation of Layer 1: the source's class of real-valued lattices has the field `val` and the definitions `rel` and `rankDistance`, its filtrations are `L2Filtration`, its systems `SubmoduleSystem`, `MeasuredSubmoduleSystem`, `FiniteMassSubmoduleSystem` (AAC26, SS/MeasuredSystems/RealValuedLattice.lean, SS/L2Filtrations/L2Filtration.lean, SS/MeasuredSystems/MeasuredSubmoduleSystem.lean). Say instead that the terminology and the letters val and rel are the source's and that none of its machine-made theorem names is used.

## C05 — Four locators point at files that do not hold the statement beside them

A reader who opens the cited file does not find the statement: (i) the theorem of 1.1 that a real-valued lattice is modular, and the facts on rel, are in SS/MeasuredSystems/DirectedPartialSups.lean (the modularity instance there), while 1.1 cites only RealValuedLattice.lean, which holds the definitions alone; (ii) the file cited for 12.2, SS/MeasuredSystems/ProductSubmodules.lean, defines the product submodule system of a family but no relative size on it, so the finite-mass product with rel the sum is not there; (iii) the files cited for 4.1 state the existence of the joint rank measure of two filtrations and the quadrant formula, not a theorem about a general G, and state no uniqueness; (iv) the files cited for 9.4 hold the inductive generated family, not the normal form (a) or the description (b) of the least system. For (i) add the file; for (ii)–(iv) say in one clause that the general statement is this roadmap's and the locator gives the special case or the definition. The routes of all four are complete in the README, so no statement depends on this.

## C06 — The route of 11.6 uses metric completeness of a strict complete measured system, which no section states

"Extend it by continuity into the complete P" needs every Cauchy sequence of Sub_P(ι), for the distance rel(A, B) + rel(B, A), to converge; "complete" in 10.1 is about monotone sequences, and 1.3(c) is stated for real-valued lattices, which Sub_P(ι) is not when the mass is infinite. The statement holds: for a subsequence with summable steps the partial sums `J_k = u_N + ⋯ + u_(N+k)` satisfy `rel(J_(k+1), J_k) ≤ rel(u_(N+k+1), u_(N+k))`, so by (iii) of 10.1 `sup_k rel(J_k, J_0) < ∞` and completeness gives their join; then the argument of 1.3(c) runs word for word with rel in place of differences of val. Add it as an item of 10.1 (or of 11.6) and list it in the route.

## C07 — The Check "Equality in (c)" of 1.2 holds in every lattice

With a = a′ and b = b′ both sides of the joint Lipschitz inequality are 2·rd(a, b) in any lattice with any val, chain or not, so the Check cannot tell the inequality from a wrong variant. One that could fail: in K² with the dimension, a = b′ = ℓ₁ and a′ = b = ℓ₂ give left side rd(K², K²) + rd(0, 0) = 0 and right side 2 + 2 = 4, so the inequality can be strict.

## N01 — Process words

"The filed statement", "filed §12(f)", "Comparison with the filed case" (Conventions, 4.4, Downstream consumers), "No source is cited for 1.4. Its statements and routes are written here…" and "The source development argues by induction…" (2.2, 11.2) describe how the text was produced. A table headed by the numbering Part II uses, without "filed", says the same.

## N02 — "over any ring" in the Check of 10.3

Submodule systems are over a commutative ring (9.1); the Check "For W of finite length over any ring" should say "any commutative ring".

## N03 — Three classical comparisons carry no reference

"Completion of a regular ring in its rank metric" (11.6), "the associated graded object" (12.4) and "rank functions on von Neumann regular rings and the coordinatisation of complemented modular lattices" (13.2) name no text. Would a reference with a locator be added, or the comparison left as a plain remark that it is not a citation?

## Questions for the author

- 11.2 (congruence quotients) and the completeness claim of 11.5(a) are given as outlines, as the Conventions announce. I could not check the elimination lemma of 11.2 beyond its three degenerate Checks (kernel preorder, inclusion, total preorder), which I confirmed. Is the elimination step at the generality of an arbitrary commutative ring R and an arbitrary congruence preorder exactly what the cited files prove, or do they assume more (for instance a countable index of witnesses)?

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 modularity | pentagon 0<a<c<1, b | (i) gives val(a) = val(1)+val(0)−val(b) = val(c), against (ii) | no val, as claimed | none |
| 1.1 Check, subgroups of ℤ | 3ℤ, 2ⁿℤ; val(nℤ)=Σ_p 2^(−p)2^(−v_p(n)) | (i): val(ℤ)+val(3·2ⁿℤ)=val(3ℤ)+val(2ⁿℤ) → val(ℤ)=val(3ℤ); my val satisfies (i)–(iii), fails (iv) | conclusion true, inference incomplete | C01 |
| 1.1 Integer ranks | `TauCeti.RankDegree` fields at the pin | `rank : L → ℕ`, `rank_strictMono`, `rank_sup_add_rank_inf` | (i), (ii) are fields; (iii), (iv) by stationarity | none |
| 1.2(a) | algebra | val(a⊓b)+val(b⊓c) = val(join)+val(a⊓b⊓c) ≤ val(b)+val(a⊓c) | true | none |
| 1.2(c) | expansion; K² lines | (i) on (a⊔b,c), (a⊓b,c): difference = val(a⊔b)−val(a⊓b); ℓ₁,ℓ₂: rd = 2−0 = 2 | true | C07 on the Check |
| 1.3(d) | three lines of K² | ℓ₃⊓(ℓ₁⊔ℓ₂)=ℓ₃, join of meets = 0 | directedness needed, true | none |
| 1.3(e) | [1/4,1/2] ⊂ [0,1] | total rank 1/2−1/4 = 1/4; map sends 1 ↦ 1/2, 0 ↦ 1/4 | true | none |
| 1.4(a) | ℤ over ℤ; ℂ² | no val (1.1); lines have normalised dim 1/2 | true | none |
| 1.4(b) | Lebesgue on ℝ, [0,n] | val = n unbounded, no ⊤; (iii) vacuous there | true | none |
| 1.4(c) | M₂(ℂ); ℓ∞({1,2}) | τ(line)=1/2; τ(subset)=card/2 | true | none |
| 2.1 | chain u=(0.8,0.3), w=(0.5,0.9); pentagon u=(c,a), w=(b,1); m=1, 2 | 0.5 = min(0.8,0.5,0.9); a ≠ c; m=2 by two modular laws | true, modularity needed | none |
| 2.2 | K², s={(2,1),(1,2)}, t={(2,2)} | E(s)=K², E(t)=0; right side: both maxima (2,2) ↦ 0 | true | none |
| 3.1 | X Cauchy; X=0 with strict levels; val(⊤)=0 | a·μ(X≥a) → 1/π; ⨅_(b<0)=⊤≠⊥; one filtration | true | none |
| 3.2 | 1_⊤, 1_⊥, shift_c(const_e) | const_1, const_0, const_(c+e) | true | none |
| 3.3 | shift, constant, dilation t=0 and t>0, clamp, floor; φ=−s; φ=s³ | U_a=[a−c,∞); ℝ or ∅; [a/t,∞); [θ+δ⌈(a−θ)/δ⌉,∞); ⊤ at all levels; E X⁶=∞ with density ∝ s⁻⁴ | true | none |
| 3.4 | doubling K²→K⁴; f≡⊤; f=√ on [0,1], x_a=a⁻³ | C=2; (4) fails; ∫a·a^(−3/2)=∞ | true | none |
| 4.1 | G=1−σ(a)−σ(b); product; diagonal; README's two counter-Checks | (a)–(d) hold, rectangle sums 0, G(3,3)≈−0.905; README's rectangle sum 1−1−1+0=−1 | **false as stated** | R01 |
| 4.2 | two lines, normalised dim; x=y=1_ℓ | ν(Q(1,1))=0, ν(Q(1,0))=ν(Q(0,1))=1/2, ν(Q(0,0))=1 ⇒ (δ_(1,0)+δ_(0,1))/2; (δ_(0,0)+δ_(1,1))/2; G≥0 here | true (uses 4.1 with G ≥ 0) | add "G ≥ 0" to the hypothesis check |
| 4.3(c),(e) | two lines | ν([1,∞)×(−∞,1)) = 1/2 = rel(ℓ₁,ℓ₂); val(S⊓x_a)−val(T⊓x_a) decreasing by (i) on (T⊓x_a, S⊓x_(a′)) | true | none |
| 4.4 | dilation, shift | m(t·x)=t·m(x); m(shift_c x)=m(x)+c·val(⊤) | true | none |
| 5.1 | constants; two lines | d²=val(⊤)(c−e)²; d²=1/2+1/2=1 | true | none |
| 5.2 | const_0, const_c; two lines | both sides abs(c)·val(⊤); 1 = 1 | true | none |
| 5.3 | const_0,1,2, val(⊤)=1; d=0 | 4 = 1/(1/2)+1/(1/2); with s=d_xy/(d_xy+d_yz) bound is (d_xy+d_yz)²; ν on diagonal ⇒ rel(x_a,y_a)=0 | metric, true | none |
| 6.1 | const_(−1/n) → const_0 | d=val(⊤)^(1/2)/n; at a=0 values ⊥ vs ⊤ | true | none |
| 6.4 | uniform X, δ=1/n; (b) bound | E[(X−⌊nX⌋/n)²]=1/(3n²); d² ≤ 2A∫rd since abs(s−t) ≤ 2A | true | none |
| 7.1 | two lines; 1_ℓ∗1_ℓ; X, −X | const_1; 2·1_ℓ; N_0=⊥ but (x∗y)_0=⊤ | true | none |
| 7.2 | const; centring at val(⊤)=2 | (x∗const_c)_a = x_(a−c); m(const_(−1)) = −2 = 2(1−2) | true | C02 (route notation) |
| 8.1 | z=1_(ℓ₁), 1_(ℓ₃); S=ℓ₁, T=ℓ₂ | 1/2+0 ≥ 1/2+0; 1/2+0 > 0+0; d(1_(ℓ₁),1_(ℓ₂))²=1=rd | true | none |
| 8.2 | deg=val; deg=−val²; deg≡1; ties in β+γ | equality m(x)+m(y)=m(x∗y); −1/2 > −1; ID diverges; ties harmless since comparable distinct points have distinct sums | true | none |
| 8.3 | z=1_(ℓ₁); z=1_(ℓ₃) | 1/2+0 ≤ 1/2; 0+0 < 1/2 | true | none |
| 9.1 | Sub(1)={0,K}, Sub(2)={0,K²,Δ} | image of K under column (1,0) is not in Sub(2) | not a system, as claimed | none |
| 9.2 | S=T=K(1,1); S=K², T=K(1,1) | dim 1 = 1·1; dim 2 = 2·1 | true | none |
| 9.4 | ℤ/4; ℤ/2×ℤ/4 with (a,b)↦(a,b+2a) | 2W=W[2]={0,2}; (1,0)↦(1,2) ∉ ℤ/2×0 | true | none |
| 10.1 | derived laws from (i)–(iv); K[x]; rel≡0 | rel(A,B)=rel(A+B,B); triangle via A+B+C; rel(tA,tB)=rel(A,t⁻¹tB); mass ∞; not strict | true; axioms agree with the source's four fields | none |
| 10.2 | A=K(1,1), t=(1 1), char 2 and not 2; rank(W^∅) | 1=1+0; 1=0+1; 0 | true | none |
| 10.3 | powers U ↦ U^ι | increments × card(ι), ⊤↦⊤, ⊥↦⊥ | true | N02 |
| 11.1 | ψ = inclusion; ψ ≡ F^ι; ι = ∅ | K=0; K=F; ψ(0)=K^∅=0 | true | none |
| 11.3 | rel≡0; strict | zero system; isomorphism | true | none |
| 11.4 | [0,1], a_(n,i)=⊥ (n<i), ⊤ (n≥i) | val(a_n)=0 in the ultraproduct; coordinatewise join has val 1; diagonal b=⊥ | true | none |
| 11.5 | field systems; unbounded masses | rank of a class of lines 1, total 2; rel(W,0)=∞ | true (completeness in (a) is an outline) | none |
| 11.6 | c=0; rel≡0 | P zero system; N zero system | true | C06 |
| 12.1 | field system → zero system | rank 1 ↦ 0 | non-example true | none |
| 12.2 | K × K; empty product | mass 2, diagonal not a product; zero system of mass 0 | true | C05 (locator) |
| 12.3 | K[x]_(≤3)/K[x]_(≤1) | mass 2; (iv): rel(tS+D,D)=rel(S,t⁻¹D∩A^ι) by (ii) | true | none |
| 12.4 | V=K² ⊇ ℓ ⊇ 0 | S ↦ ((S+ℓ)/ℓ)×(S∩ℓ); ℓ′ ↦ V/ℓ×0, ℓ ↦ 0×ℓ, rank 1 each; meet not preserved | true | none |
| 12.5 | 𝒰={ℓ} in K² | one-coordinate members 0, ℓ, K² (invariant under the stabiliser of ℓ, also over 𝔽₂) | true | none |
| 13.1–13.2 | M₂(K): e₁₁, e₂₂ | ρ = 1/2, 1/2, ρ(e₁₁+e₂₂)=1, ρ(e₁₁e₂₂)=0; rd(graphs)=(mass+ρ)−(mass−ρ)=2ρ | true | none |
| 13.3 | W⊠W; V⊗V′ | mass=mass²; rank(A′⊗B′)=(dim A′/dim V)(dim B′/dim V′) | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4(c) | VonNeumannAlgebras Layer 2 (projection lattice, Vigier, Kaplansky's parallelogram law) | yes, on main | yes: complete lattice of projections, Vigier with supremum = strong limit, `p∨q−p ~ q−p∧q` | none |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes | yes: normal positive functionals; it owns the tracial predicate | none |
| 1.4(c) | VonNeumannAlgebras Layer 5 (`exists_faithful_tracialState`, trace values) | yes | yes: existence of a faithful normal tracial state on a II₁ factor and the trace-range theorem | none |
| 1.4(c), Scope | VonNeumannAlgebras V5.LatticeFinite | yes | yes: `P(M)` modular iff M finite, owned there; not used here | none |
| Scope | VonNeumannAlgebras Layer 2 (measure algebra of a finite measure) | yes | yes; this roadmap uses the Tau Ceti carrier | none |
| 4.1, Scope | CopulasAndDependenceBounds | yes, on main | it defines a copula as a measure and takes distribution functions of measures; it has no measure-from-function theorem | no overlap |
| 8.2 | MatroidOptimization 4.2–4.3 | yes, on main | comparison only: Lovász extension and base polytope | not a supplier |
| 8.2 | CooperativeGames 2.3 | yes, on main | comparison only: marginal vectors of convex games | not a supplier |
| 3.3, Scope, consumers | ContinuousRankLatticesAndFiltrationsPartII | a package at the target stage on the board; not on main, not an open pull request | named as consumer and as owner of what is left out; nothing is taken from it | none |
| Scope | PadicFamilies ("open-submodule system") | yes, on main | a different notion, as said | none |

Dependency check output: `candidate: ContinuousRankLatticesAndFiltrations is not in the merge order yet; checked as if placed after ArithmeticTensorPrices` and `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`. No UPWARD or CYCLE line. The only roadmap supplier, VonNeumannAlgebras, is on main and fifth in the merge order.

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward supply, no algorithm; the design has no Lean file. No gap token and no "must provide" line; the plan declares no supplier addition and none is needed.
- **Statements.** All 47 targets recomputed by hand; 46 hold as stated (table above), 4.1 does not (R01). The internal identities were re-derived: the triangle and joint Lipschitz inequalities of 1.2, the staircase identity for m = 1, 2, the layer-cake formulas of 5.1 and 8.1(b), the two-weight triangle inequality of 5.3, the marginal-weight argument of 8.2 (including ties in β + γ), the derived laws of 10.1 from the four axioms, rank–nullity and modularity in 10.2, the telescoping rank of the lax map in 12.4, and rd(graph f, graph g) = 2ρ(f − g).
- **Library names at the pins.** The 40 Mathlib declarations that the supplier contracts list with a file were opened in those files; 39 are where the contract says, `LinearMap.proj` is in `Mathlib/Algebra/Module/Pi.lean` (C03). `MeasureTheory.Measure.ext_of_Ici` needs a finite measure, as used. Tau Ceti: `TauCeti.FiniteMeasuredSets` with `instGeneralizedBooleanAlgebraSeparationQuotient`, `mk_eq_mk_iff_ae_eq`, `dist_mk_mk`, `mk_le_mk_iff` in `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`; `TauCeti.IsSubmodular` (`∀ a b, f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`) in `TauCeti/Order/Lattice/Submodular.lean`; `TauCeti.RankDegree` (ℕ-valued rank, strictly monotone, modular, with a supermodular degree) in `TauCeti/Order/HarderNarasimhan/Basic.lean`. What the pinned Tau Ceti does not include: a real-valued rank on a lattice, any filtration indexed by ℝ, any submodule system; nothing of this roadmap is already there.
- **Sources, the seeded sample.** For 1.1, 1.2, 3.1, 4.1, 4.2, 5.3, 8.1, 9.1, 9.4, 10.1, 11.5, 12.1, 12.2, 12.5 I opened the cited AAC26 files at the commit of the manifest (27 files) and read the declarations at issue, and Li21 (Definition 3.1, Theorem 3.3) and Loc10 (Definition 3, Lemma 4) at their locators; 1.4 cites no source and its inputs were checked in the library and in VonNeumannAlgebras. The definitions agree with the source's structures (real-valued lattice: four fields; L² filtration: six fields; submodule system: five closure fields; measured system: four axioms; completeness, strictness, finite mass). The metric (5.3), the pairings (8.1(b)–(d)), the ultraproduct structures (11.5), lax and rank-preserving maps (12.1) and the generated closure (12.5) are at their locators. Four locators are loose (C05). The author flagged no locator as unverified. Loc10 Lemma 4 is stated for distributive lattices and credits the general statement to Birkhoff, as the manifest says; the README uses it as a comparison only.
- **Duplication.** Searched the open roadmaps and main for continuous rank lattices, submodule systems, Sylvester rank functions, 2-increasing and survival functions, rank metrics, joint rank measures, sup-convolution, measure algebras and valuation metrics: no roadmap owns any object of this one. "Submodule system" occurs only in PadicFamilies, for open-submodule systems; bivariate survival functions occur nowhere as a measure-from-function theorem.
- Overlap check: the three closest-roadmap lists are empty; read VonNeumannAlgebras, CopulasAndDependenceBounds, MatroidOptimization, CooperativeGames; shared object: the measure algebra of a finite measure, owner Tau Ceti (`TauCeti.FiniteMeasuredSets`) and VonNeumannAlgebras Layer 2, cited here; nothing else shared.
- **Organisation.** The layers put the filtration strand (3–8) before the submodule-system strand (9–13); the source's files import in the opposite direction (its filtration files import its measured-system files), and each layer cites files from several source folders. The order within each strand is forced by the dependency lines (4 needs 3, 5 needs 4, 6 needs 5, 7 needs 2, 4, 5, 8 needs 7; 10 needs 9, 11 needs 10, 12 needs 10, 13 needs 12).
- Source independence: 14 passages compared with 3 sources (the definitions of 1.1, 3.1, 9.1, 9.3, 10.1, the statements of 1.2, 4.2, 5.1, 8.1, 11.5, 12.5 against AAC26; 10.1 against Li21; 1.1 and 1.2 against Loc10), none shared beyond what the mathematics forces; AAC26 is Lean code without prose, and the README's statements are sentences, not its declarations; largest share AAC26, 109 of 112 locators; contents compared with AAC26's folders: independent.
- Research link: Layer 10's measured systems are set beside bivariant Sylvester module rank functions (Li 2019, Definition 3.1) and Layer 1's rank distance beside the valuation metric (Lochmann 2010, Lemma 4); the statements themselves come from AAC26 (Alpöge, Anonymous, Claude; Sutherland's edition, 2026), an unrefereed machine-written development. Rests on the README's source lines and the three texts read.
- Downstream use: completeness of the L² filtrations with d² = ∫(s − t)² dν (what Part II's cone is built on), 6 clauses: continuous rank lattice → 1.1; L² filtration → 3.1; ν_(x,y) → 4.2 (through 4.1, with R01's hypothesis); d and its formula → 5.1; metric → 5.3; complete → 6.2.
- Downstream use: M(z, x) + M(z, y) ≤ M(z, x ∗ y), 5 clauses: finite-step x, y → 3.2; any L² filtration z → 3.1; mixed moment → 4.3 with convergence in 5.1(c); convolution → 7.1; the inequality → 8.3 from 8.1(a) and 8.2.
- Downstream use: each Sub(ι) of a finite-mass system is a continuous rank lattice of total rank card(ι)·mass, 4 clauses: submodule system over a commutative ring → 9.1; relative size with four axioms, complete, strict, finite mass → 10.1; rank and its total → 10.2; continuous rank lattice → 1.1, proved in 10.3.
- Elaboration: not available in this lane, and a design has no Lean file.

## Not verifiable

- 11.2 and the completeness step of 11.5(a): given as outlines; the source files for the elimination (DepthConj, ElimInr) were not read, and the statement was tested only on its degenerate cases.
- The AAC26 files outside the sample (32 of the 59 named) were not opened.
- The published version of Li21: the arXiv numbering was read, as the manifest says.
- Ownership against open pull requests was checked through the search of their heads, not by reading each of the 40 listed.

## Source issues

- none

## For the human reviewers

- **Scope.** 109 of 112 locators point to AAC26, a machine-written, unrefereed Lean development (sources manifest, entry AAC26). The two refereed or preprint sources (Li21, Loc10) are comparisons only; no refereed source states the headline theorems.
- **Licence.** AAC26 is a GitHub repository under Apache-2.0, recorded with licence class "author-page"; the README adopts its terminology and the letters val and rel (C04), no declaration.
- **Not tested.** Part II, named as the consumer and as owner of the CAT(0) geometry, exists only as a target on the board; its text was not reviewed here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bff9b83534909fdce7b9c5495ffe79647d960fb1", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrations", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
