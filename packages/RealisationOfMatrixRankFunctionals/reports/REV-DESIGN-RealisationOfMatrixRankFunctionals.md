<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37083#issuecomment-7797965501 -->
Review (claude) of 858ab54

Verdict: needs_changes

**Source independence:** 22 passages compared with 2 sources, none shared (the larger source is Lean code, and no identifier, binder list or statement of it is reproduced); largest share AAC26, 37 of 39 section locators; contents compared with AAC26 (its folders and files): independent, since each layer draws on files of several folders and the layer order is not the folder order.

**Research link:** one-label functionals with N((1)) = 1 are the Sylvester matrix rank functions of Malcolmson, and 6.6 and 8.3 are submodule-system forms of the correspondences in Li (2021), Theorems 2.4 and 3.3; the theory is the realisation step of the Alpöge–Anonymous–Claude development (2026). Rests on the README Summary, Li21 §§2–3 and AAC26.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The universe clauses of 6.6, 8.3 and 9.4 rest on a property of the supplier's quotient, ultraproduct and completion that the supplier does not state

   The Conventions ("Universes", lines 47–52) and the statements of 6.6 (line 648), 8.3 (line 915) and 9.4 (line 1078) say that the realising system has its module in the largest of the universes of R and of the preorders, and that "a formalisation states each realisation with the system in that universe". This is a real clause of the theorems: 8.3 and 9.4 form a product of the systems of 8.2 and 9.3 over an index set, which needs all factors in one universe, and 9.3 applies 6.6 to T with a top adjoined. The clause is derived in the README only as far as the universal module G of 5.2 (pairs (α, S) with α : ℕ → T and S ⊆ R^ℕ, so G is in the larger of the universes of R and T; I agree). From G to the realising system, 6.6 passes through ContinuousRankLatticesAndFiltrations 11.6, and 8.3 and 9.4 through 11.5(a) and 11.3. I opened those sections in the supplier's accepted design: 11.3 gives "a surjective morphism φ onto a strict complete measured system N", 11.6 "a morphism φ into a strict complete measured system N", and neither they, nor 11.2 or 11.5, nor any other line of that README, mention a universe (the word does not occur in it). An implementer who formalises 11.6 as stated may place N anywhere, and then 6.6 as stated here cannot be proved from it, nor can the product of 8.3 be formed.

   I believe the property is true: the outline of 11.2 builds the quotient on the free R-module on witnesses that record finite tuples, natural numbers and distinguished subspaces of M, the product of 11.5(a) has module ∏_i W_i, and 11.6 takes a closure inside an ultrapower over ℕ; the source also keeps every system in the lowest universe (AAC26, SS/MeasuredSystems/LenEq.lean, the final existence theorem). But it is used here as if supplied. The supplier is not on main, so the smallest repair is in this README: state, in a short unit of its own (for instance at the end of Layer 5, or in the Conventions with a route), that the systems of ContinuousRankLatticesAndFiltrations 11.3 and 11.6 have their module in the larger of the universes of R and of the module of M, and that the product of 11.5(a) lies in the largest of those of the index set and the factors, with the two-line reason above and a sentence that the statement belongs in Layer 11 of that roadmap; then cite that unit in the *Needs:* lines of 6.6, 8.3 and 9.4. Dropping the universe clause from the three statements would also make the text true, but 8.3 and 9.4 would still use the fact silently when they form the product, so the first repair is the better one.

**Summary.** The mathematics of the design is sound: I recomputed every statement, route and Check of the nine layers and found nothing false, and every cited section of ContinuousRankLatticesAndFiltrations, every cited library declaration and every sampled source locator resolves. One finding blocks: the realisation theorems promise a system in a named universe, and the supplier sections they rest on say nothing about universes, so that clause of 6.6, 8.3 and 9.4 has no provider. There are four small corrections and three format notes, none blocking.

## C01 — The sentence "Tau Ceti files that mention Sylvester concern the Sylvester equation" is not true of the pinned library

In "Scope and ownership" (line 1175). At the pin, 99 Tau Ceti files mention Sylvester; besides the Sylvester equation (`TauCeti/Topology/Algebra/Module/LinearPMap/Sylvester.lean`) they include Sylvester's law of inertia (`TauCeti/Algebra/Lie/Coadjoint/Height.lean`), Sylvester–Habicht matrices (`TauCeti/RingTheory/Polynomial/Subresultant/SylvesterHabicht.lean`) and Sylvester's sequence. What the paragraph needs is true: no file of Tau Ceti or Mathlib at the pins that mentions Sylvester also mentions a rank function on matrices or modules over a ring (I searched both). Say that instead: "Tau Ceti and Mathlib have no Sylvester rank functions; their uses of the name (the Sylvester equation, the law of inertia, Sylvester matrices) are other objects."

## C02 — Three roadmaps are described as citing this one, and one as owning material, although they exist nowhere yet

The Summary (line 23), the paragraph "Numbering used by the consumers" (line 67), "Downstream consumers" (lines 1134–1147) and the scope list (line 1168) say that RealisationOfMatrixRankFunctionalsPartII "continues", "cites these sections" and owns the closed-system realisation, and that EntropyProfilesAndGaussianModelsPartII "cites" and EntropyProfilesAndGaussianModels "uses". None of the three is on main, in an open roadmap pull request, in the merge order or among the board's packages (LatticeSystemsWithRealScalingAndPlaces, named in the same list, is a board package). A reader who looks for them finds nothing. Say that they are planned ("a planned RealisationOfMatrixRankFunctionalsPartII would realise …; this roadmap does not state it"), and in the scope list that the material is outside this roadmap rather than owned by a named text.

## C03 — The locator of 3.3 omits the file that holds the bound it states for lattice words

3.3 (line 344) cites only SS/LatticeSystemsAndDegrees/GeneralPosition.lean. That file has the rank-distance bound for subspace words in finite-mass systems (AAC26, that file, line 192 of its text). The rel bound for lattice words in every measured system, which is the first display of 3.3, is in TFR/GenDirectSumSubmodules.lean (line 88 of its text). Add that file to the locator. The rel bound for subspace words in a measured system is not in either file; it is this design's own extension, and it is correct (each step of the route is one of the four inequalities listed in ContinuousRankLatticesAndFiltrations 10.1). A clause saying so would help a reader who checks the source.

## C04 — Three *Needs:* lines omit sections their routes use

6.4 (line 606): the route of (a) uses 1.1 (every matrix is label-increasing on a point) and the route of (c) uses the field system as a finite-mass system, ContinuousRankLatticesAndFiltrations 10.1. 6.6 (line 660): the route uses that morphisms preserve order, column spans and W, which is 9.3 there. 9.3 (line 1067): the second property uses rel(X, Y) = rank(X + Y) − rank(Y), which is 10.2 there. None creates a cycle; list them.

## N01 — Process words in the text

"Filed numbering", "the filed statements", "has no filed number" (lines 67–101), "The filed statement is the case κ = 1" (line 401) and "The filed form asks …" (line 1052) refer to the target issue, which a reader of the roadmap does not have. Would "the numbering of the target statement" once, in the table's caption, and "the case κ = 1 / the case o_φ ∈ 𝓛 is the form the later roadmaps use" elsewhere do? The manifest's version note has the same word.

## N02 — The quantifiers of s and c in the generic-solution property of 5.2 are not written

Line 466: "there is θ … such that sz = cy implies sθ = c + lk for some l". The route gives one θ for all matrices s and c at once, which is the stronger reading; 6.5 needs only one pair. Write "such that, for all matrices s and c, …".

## N03 — `Matrix.rank` is defined over any semiring at the pin

Line 1177 says it "is the rank over a commutative ring". `Matrix.rank` in `Mathlib/LinearAlgebra/Matrix/Rank.lean` takes `[Semiring R]`. "Over a commutative ring it is …" would be exact.

## Questions for the author

- 9.1 keeps (s3) and (s4) as in the source, so sh_0(x) is only equivalent to x. Is equality deliberately not asked, so that the consumers' shift data fit? Nothing depends on the answer here.
- The numbering of Li21 was read in arXiv v2 only (the manifest says so). Do Definition 2.2, Theorem 2.4, Definition 3.1 and Theorem 3.3 carry the same numbers in the published article? I could not open the published version.

## Supplier citations

All sections of this README are new, so every citation of another roadmap is listed. The supplier was read in its accepted design on the board (it is not on main and has no open pull request; the merge order lists it).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 9.1, 10.1, 10.2 | yes | yes | matrix action; commutativity Check of 9.1; rel = rank(A) − rank(A ∩ B) in 10.2, the second form by modularity there |
| 1.3 | 9.1–9.3 | yes | yes | column image v·U in 9.2; morphisms are bounded-lattice homomorphisms commuting with images and preimages (9.3), so they commute with column spans and preserve W |
| 2.1 | 9.1–9.3 | yes | yes | ⊕ of 9.2 |
| 2.2 | 9.2, 9.4 | yes | yes | generated family; 9.4(b) and its ℤ/4 Check agree with the Check here |
| 2.3 | 9.4 | yes | yes | 9.4(a) is the system-level normal form with U_j ∈ 𝒰 ∪ {W} |
| 3.1 | 10.2 | yes | yes | rank–nullity |
| 3.3 | 1.2, 10.1, 10.3 | yes | yes | the four contraction inequalities are listed in 10.1; rd = rel + rel from the Conventions and 10.3 |
| 3.4 | 10.1 | yes | yes | |
| 4.1, 4.2 | 9.2, 10.1, 12.3 | yes | yes | 12.3 gives the interval correspondence, rel, mass rel(A, B), images tS + B^ι′ and preimages t⁻¹S′ ∩ A^ι |
| 5.1 | 9.1, 9.2, 10.1 | yes | yes | axioms (i)–(iv) as numbered here |
| 5.3 | 9.1, 9.4 | yes | yes | |
| 6.3 | 10.2 | yes | yes | additivity on ⊕, rank–nullity |
| 6.6 | 10.1, 11.6 | yes | partly | 11.6 gives the rel-preserving morphism into a strict complete system; it does not state the universe (R01) |
| 8.2 | 10.1, 10.2 | yes | yes | axiom (iv) |
| 8.3 | 9.3, 10.1, 11.3, 11.5 | yes | partly | hypothesis of 11.5 holds when every factor is complete, as 11.5 says; universe not stated (R01) |
| 9.4 | 9.3, 10.1, 11.3, 11.5 | yes | partly | as for 8.3 |
| 9.5 | 10.1 | yes | yes | axioms (iii), (iv) |

Dependency check output:

    candidate: RealisationOfMatrixRankFunctionals is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no gap and the README contains none.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 right-invertible | [t 1]·[0; 1]; S_f·S_fᵀ; (2) over ℤ, ℚ; 0 × 1 and 1 × 0 | = 1; entry (k′, k″) is [f(k′) = f(k″)], the identity iff f injective; 2s = 1 unsolvable in ℤ, s = 1/2 in ℚ; empty identity, and 1 × 1 zero ≠ 1 over a nonzero ring | holds | none |
| 1.3 column spans | v = [[1, 1], [1, 2]], U = (K, 0) and (K, K); v right-invertible, U ≡ V; q label-increasing | K·(1, 1), K²; vV^κ ⊆ V^ρ = vsV^ρ ⊆ vV^κ; q_ii′ ≠ 0 gives U(a′_i′) ⊆ U(a_i) | holds | none |
| 2.3 normal forms | g ∩ g′; t⁻¹0_1 with t = [1 1]; e ∩ t⁻¹e′ | ([1 −1]; [1 0]) gives U ∩ U′; (∗, ∗; [1 1]; 1₂) gives {(x, −x)}; stacked matrix onto: solve ky = α, py = δ, then k′y′ = β, p′y′ = tδ − γ | holds | none |
| 3.1 rank formula | g ∩ g′; t⁻¹0_1 in the field system | rank(U × U′) − rank(U + U′); 2 − 1 = 1 = dim of the antidiagonal | holds | none |
| 3.2 convergence | Λ = {g}, U_g = V_g = 0, rel doubled | spans labelled by Λ are 0 in both; the word 0⁻¹0_1 has rank 1 and 2 | holds; ∗ labels needed | none |
| 3.3 Lipschitz bounds | g ⊕ g with U_g = K, V_g = 0; 0_ι; each constructor | 2 = 2·1, so repetitions count; 0 ≤ 0; each step is one of rel(X ∩ C, Y ∩ C), rel(X + C, Y + C), rel(tX, tY), rel(t⁻¹X, t⁻¹Y) ≤ rel(X, Y) | holds | C03 |
| 3.4 dense generation | Λ = ∅; field system with (K, 0) and with K alone | no lattice words, so dense iff every 𝓛(ι) empty; ker t = U_g^ι ∩ t⁻¹U_h^κ, distance 0; values are powers, line in K² at 1 + 0 = 1 | holds | none |
| 4.2 read maps | κ = 2, A = K², B = K·(1, 0), lines K·(0, 1), K·(1, 1) | both read to W_N, intersection 0 reads to 0 | holds; interval needed | none |
| 5.1 length functions | t = 0; [t 1] on A ⊕ B; ℓ = −dim | ℓ(0) = 0; kernel {(x, −tx)} ≅ A ∩ t⁻¹B gives axiom (iv); rel(K, 0) = −1 | holds | none |
| 5.2 generic solutions | k without rows; k = (1); general | S = vectors vanishing on e(ν), y a basis; S everything, y = 0, l = sθ − c; restriction of Σ s_mj′u_j′ − Σ c_mj e_e(j) is row m of sθ − c, in the row space of k | holds | N02 |
| 5.3 universal system | closure formulas; T a point | image, kernel, sum, intersection, preimage (with ⊤ on the new coordinates since V_⊤ = G) each recomputed; X = p(ker k) | holds | none |
| 6.1 axioms | T = {0 < 1}, rank of columns labelled 1; s = t = (1) | (col) from (0) to (1): 0 ≤ 1; reversed would read 1 ≤ 0 and (1) is not label-increasing from (1) to (0) | holds | none |
| 6.2 elementary laws | s = 0 in (row); w = 0 in (tri); t + t′ = [1 1]·diag(t, t′)·[1; 1]; x·E_ki = (x·e_k)(1)(e_iᵀ); J over a field | N ≥ 0; equality in (diag); subadditivity; entry bound; 1 ≤ 4 | holds | none |
| 6.4 one label | field, rank r; ℤ, (p); zero ring | N(t) = N(1_r) = r·N((1)) via `Matrix.rank_le_iff_exists_mul_mul_eq` both ways; rank_ℚ = 1, rank_(𝔽_p) = 0; N ≡ 0 | holds | C04 |
| 6.5 length of a functional | monotonicity chain; length identity; G | N(a, [k; p]) + N(a′, k′) ≤ N(Δ) ≤ N(D) ≤ N(a, k) + N(a′, [k′; p′]) with D = [[k, 0], [lk, k′], [p + l′k, p′]]; N([k; tp; p]) = N([k; p]); ℓ(G) = N((⊤), (1)) | holds | none |
| 6.6 realisation (headline) | c·rank, c > 0 and c = 0; ℕ ordered by equality, Σ n·rank(t_n) | mass c; zero system; five axioms hold, rank(U(n)) = n unbounded, so no finite mass | holds | R01 (universe) |
| 6.7 row labels | rows labelled ⊤ | every matrix label-increasing into ⊤, so each axiom of 6.1 is an instance | holds | none |
| 7.4 ultralimits | N_n = n·rank, nonprincipal; principal at σ₀ | N_n((1)) = n unbounded, no limit; limit N_(σ₀); bound by Σ_k Σ_i of the 1 × 1 values | holds | none |
| 7.5, 7.6 transposition, tags | P = {0 < 1}, Q a point; integral tag functional | N^T((1), a, (1)) = 1, N^T((0), a, (1)) = 0, so (row) on (Q, P) would read 1 ≤ 0; N((d), (c), (1)) = e^c·e^(−d); N′((d), (c), (1)) = e^(c−d) | holds | none |
| 8.1 auxiliary preorder | ⊤ = (1, 0); (col); exchange inequality | f = diag(v), g = 0; E(σ, s)·F = E(τ, st), Π(σ)·F = G·Π(τ); diag(p, [p′; m])·[[1, 0], [f, 1]] = [[p, 0], [gp, p′], [mf, m]] | holds | none |
| 8.2 finite labels | monotonicity witnesses; key identity both directions, row by row; mass; P empty | f = E_c′c, g = 0 and f = 1, g = E_s′s; N(X) = N(Y); N([0; J]) = N(id_Q, id_P, J); 0 | holds | none |
| 8.3 realisation (headline) and converse | points with N = rank; κ empty; μ empty; K[x]; (block) of the converse | rel(qK^ι, ker p) = rank(pq); 0 = 0; 0 = 0; rel(W, 0) = ∞; diagonal equality and triangular inequality from (ii)–(iv) | holds | R01 (universe) |
| 9.1 definition, example on ℝ | r_φ((1), (x₀)); (r2) with φ = 1, φ′ = 2; wrong sign | max(0, φ + x₀); 1 = 1; label sh_φ(o) would give 3 ≠ 1 | holds | none |
| 9.2 elementary laws | κ′ empty in (r5); ρ × 0 times 0 × κ; o_φ′ ≤ sh_(φ′−φ)(o_φ′) ∼ o_φ; two equivalent levels | r ≥ 0; r_φ(0, l) ≤ 0; antitone; φ′ − φ = φ′ − φ″ forces φ = φ″ | holds | none |
| 9.3 level realisation | (col) three cases of β; 𝓛 empty; 𝓛 = {0}, n = 1 | β(a_i, m) ≤ β(b_k, m′) in each; N ≡ 0 and both properties vacuous; rank(U(0)) = 1, rank(U(−1)) = 0; second property r_φ + card(ρ)(n − φ) − card(ρ)(n − φ) | holds | C04 |
| 9.4 all levels (headline) | example of 9.1 | rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0; identity holds where n_j ≥ φ and 𝓛_j contains o_φ and the l_i | holds | R01 (universe) |
| 9.5 consequences | φ = φ′; ρ a point | 0 and the formula of 9.4; rel(O_0, O_1) = 1; chain O_φ′^ρ ⊆ O_φ^ρ ⊆ v[U∘l] + O_φ^ρ | holds | none |

## Verified sound

- Mathematics: all 37 targets of Layers 1–9, their routes and all Checks recomputed; the table above shows the sampled targets, the headline theorems and those a remark touches. No false statement, no vacuous Check, no worked example that contradicts a theorem.
- Sampled locators (15 targets): 1.2, 1.3, 3.3, 3.4, 5.3, 6.1, 6.2, 6.6, 6.7, 7.4, 8.3, 9.2, 9.3, 9.4, 9.5. Read at the pinned commit of AAC26: SS/LatticeSystemsAndDegrees/GeneralPosition.lean, SS/MeasuredSystems/{GeneralPosition, FromColsFromRows, PreorderMatrixRowFromRowsData, LenEq}.lean, SS/FiniteMassSystems/{PreorderMatrixRankBoundElimLamData, AppUltrafilter}.lean and TFR/{GenDirectSumSubmodules, IsomRelIdentity, RelEqENNReal, Reindex, Reindex2, HcolsMatrix, MvPolynomialIdentity, MonoLevel, Below, ShiftPreorder}.lean. Each file contains what its section cites it for: the five axioms of 6.1 and the elimination bound of 6.5; the realisation of 6.6 with U(⊤) = W; the three axioms of 6.7; reindexing, subadditivity, the entry bound and the ultralimit with its boundedness hypothesis (7.4); the closure formulas of 5.3; the twelve axioms of 9.1; the level realisation with membership in 𝓛 (the special case 9.3 names); the realisation at all levels over finite sets of tags and natural levels (9.4); the consequences of 9.5. The source is over ℚ, ℤ and the lowest universe where the README says so.
- Li21 (arXiv v2): Definition 2.2 on printed p. 4 (Li21 line 142) lists exactly the four conditions of 6.4(a) with rk(1) = 1; Theorem 2.4 on pp. 4–5 (line 178); Theorem 3.3 on p. 6 (line 290); Definition 3.1 ends on p. 6.
- Library declarations opened at the pins, all present in the files the supplier contracts name: `Matrix.mulVec_surjective_iff_exists_right_inverse` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`); `Matrix.rank`, `Matrix.rank_mul_le`, `Matrix.rank_transpose`, `Matrix.exists_rank_normal_form` (square matrices, as the Check of 6.4 says) (`Mathlib/LinearAlgebra/Matrix/Rank.lean`); `Matrix.fromBlocks`, `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.submatrix`, `Matrix.reindex`, `Matrix.transpose`, `Matrix.map`, `Matrix.single`; `LinearMap.pi`, `LinearMap.proj` (`Mathlib/Algebra/Module/Pi.lean`), `Submodule.pi`, `Submodule.mkQ`; `Function.extend`, `Fintype.equivFin`; `WithTop`; `Ultrafilter`, `Ultrafilter.of`, `Filter.atTop`, `Filter.atBot`; `IsCompact.ultrafilter_le_nhds`, `isCompact_Icc`; `Filter.Tendsto.sub`; `MeasureTheory.integral`; Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (`TauCeti/LinearAlgebra/Matrix/Rank.lean`), both over a field as the README says.
- Duplication by object: no label-increasing matrices, right-invertibility predicate, submodule systems, Sylvester rank functions or labelled rank functionals in Mathlib or Tau Ceti at the pins, on main, or at the heads of the open roadmap pull requests (searched by object). The mention of an "open-submodule system" in PadicFamilies is a different notion, as the README says. Nothing of ContinuousRankLatticesAndFiltrations is restated: 2.3 is the word-level form of its 9.4(a), 4.1–4.2 add only the read maps to its 12.3.
- Overlap check: read MinimalRealizationsOfLinearSystems (the only roadmap on the three closest-roadmap lists; realisation of linear systems by block Hankel matrices over a field); nothing shared.
- Organisation: the layers are the roadmap's own (words and normal forms first, then interval systems, lengths, one-sided, two-sided, shift-preorder), each forced by the dependency lines; no layer is named after a source's file or folder.
- Downstream use: 6.6, one-sided realisation, 9 clauses: commutative ring → Mathlib; preorder with greatest element → Mathlib; labelling, label-increasing → 1.1; five axioms → 6.1; finite-mass system, rank, mass → ContinuousRankLatticesAndFiltrations 10.1; monotone U into Sub(1) with U(⊤) = W → 9.1 there; column span → 1.3; mass N((⊤), (1)) → 6.5; universe of the module → no provider (R01).
- Downstream use: 8.3, two-sided realisation, 8 clauses: two preorders → Mathlib; four axioms → 7.1; complete strict measured system, rel → 10.1 there; monotone U, K → 9.1 there; q[U∘a] → 1.3; row conditions p⁻¹(1[K∘b]) → 9.1–9.2 there; values in [0, ∞) against rel in [0, ∞] → Conventions here; universe → no provider (R01).
- Downstream use: 9.4, realisation at all levels (the statement the planned consumers need), 6 clauses: shift data and twelve axioms → 9.1; complete strict measured system → 10.1 there; monotone U → 9.1 there; v[U∘l] → 1.3; power U(o_φ)^ρ → 9.2 there; universe → no provider (R01).
- Source independence: 22 passages compared with 2 sources, none shared (the larger source is Lean code, and no identifier, binder list or statement of it is reproduced); largest share AAC26, 37 of 39 section locators; contents compared with AAC26 (its folders and files): independent, since each layer draws on files of several folders and the layer order is not the folder order.
- Research link: one-label functionals with N((1)) = 1 are the Sylvester matrix rank functions of Malcolmson, and 6.6 and 8.3 are submodule-system forms of the correspondences in Li (2021), Theorems 2.4 and 3.3; the theory is the realisation step of the Alpöge–Anonymous–Claude development (2026). Rests on the README Summary, Li21 §§2–3 and AAC26.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline-theorem and padding checks of the Lean file do not apply at this stage.
- The published version of Li21 was not opened (paywalled); numbering checked in arXiv v2 only, as the manifest records.
- AAC26 files cited by targets outside the sample (among them TFR/TagPreorder.lean, TFR/Length.lean, TFR/ElimBound.lean, TFR/Matrix.lean and the DirectSumSubmodules files) were not opened; the statements they are cited for were checked mathematically, not against the files.
- The manifest was left as the author recorded it: the further AAC26 files were read through the sources service under the existing key, which added no entry.

## Source issues

- none

## For the human reviewers

- Scope: 37 of 39 locators go to AAC26, a machine-written, unrefereed Lean development (2026); its terms (two-sided functionals, tags, shift-preorder functionals) appear in no refereed source I found. Li21 is a comparison only.
- Licence: AAC26 is read from a GitHub repository under one author's account, recorded as an author page; the manifest states Apache-2.0 from its NOTICE, which I did not open.
- Scope: the consumers the README names (RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModels and its Part II) exist only as plans (C02).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "858ab54cd9f615f2971fb9d9f709d114a974e555", "job": "REV-DESIGN-RealisationOfMatrixRankFunctionals", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
