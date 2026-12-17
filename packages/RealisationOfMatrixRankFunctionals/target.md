Verdict: design
Name: RealisationOfMatrixRankFunctionals
Base: none
Owner: none

## Scope

This roadmap is about functionals on matrices whose columns, and sometimes rows, carry labels in a preorder. The functionals vanish at 0, decrease under products with label-increasing matrices, are additive on block-diagonal matrices and superadditive on block-triangular ones. The roadmap proves that such functionals are ranks, or relative sizes, of subspaces built from the matrices in a submodule system. With one label and the normalisation N((1)) = 1, the one-sided functionals over a ring are exactly Sylvester matrix rank functions (Li21, Definition 2.2). So the first realisation theorem is a submodule-system form of the classical correspondence of Malcolmson (Li21, Theorem 2.4).

This roadmap owns:

- *Length functions.* The passage from a length function on a submodule system to a measured system.
- *One-sided labelled functionals.* Those on a preorder over a commutative ring, the labelled rank functionals with row labels, and their realisation by finite-mass systems when the preorder has a greatest element.
- *Two-sided functionals* on a pair of preorders over a commutative ring, with:
  - reindexing, subadditivity and pull-back;
  - ultralimits and transposition;
  - tags with the exponential shift law;
  - their realisation as relative sizes of column spans over intersections of row conditions, in complete strict measured systems.
- *The read maps of an interval system* (T4). These are a thin layer over the sub-quotient of ContinuousRankLatticesAndFiltrations, which is cited and not restated.
- *Shift-preorder functionals* over a commutative ring, with their elementary laws, their realisation level by level by finite-mass systems, their realisation at all levels by one complete strict measured system, and the consequences in every realisation.
- *Subspace words and lattice words* in a family of one-coordinate distinguished subspaces:
  - their normal forms, with data depending only on the word;
  - the rank formula, convergence of ranks along a filter and Lipschitz bounds;
  - the definition of dense generation.

**Generality decisions** (each checked against the filed routes and against the source files they cite):

- **G1. §§2–4 hold over any commutative ring R, not only over ℚ.** Every step of the filed routes is a row or column operation with ring coefficients, a block identity, a label-increasing witness or an ultraproduct. None divides by a scalar:
  - in §3 step 1, the greatest auxiliary label is reached with f = diag(v) and g = 0;
  - in step 2, the passage from Y to X uses only additions of multiples of columns and differences of rows.

  The source states this theory with rational matrices (AAC26, TaggedFunctionalRealization/TagPreorder.lean, Length.lean, Matrix.lean). Its proofs there use no inverse, no characteristic hypothesis and no field structure. ℚ is the case the later roadmaps of the family use; it becomes an instance. The Check "N = rank" needs a field K, not ℚ. Ultralimits (§2(b)) need nothing of R.
- **G2. §5 holds over any commutative ring R, not only over ℤ.** The route is §1(c) over R together with the ultraproduct of ContinuousRankLatticesAndFiltrations, and both are stated over any commutative ring. ℤ is the case of the consumers: RealisationOfMatrixRankFunctionalsPartII, and EntropyProfilesAndGaussianModelsPartII §11, which builds a shift-preorder functional from column functionals on integer matrices. The design states the general form, with the ℤ instance named, so that the filed citations of §5 stay valid. The T = ℝ Check reads ranks over a field K.
- **G3. §4 is stated for B ⊆ A in Sub_M(κ) for any finite κ.** The filed form is κ = 1. Its whole content beyond the sub-quotient A/B of ContinuousRankLatticesAndFiltrations 12.3 is the read map, S ↦ the class of (S ∩ A^ι) + B^ι. That sub-quotient is already stated for every κ. T4 owns only the read maps and their laws: monotone, onto, preserving rel, sums and intersections on the interval, the end points, images and preimages. The module A/B, its distinguished subspaces, its relative size and its mass are 12.3 and are cited.
- **G4. §6(a)–(b) for subspace words is the uniform form of ContinuousRankLatticesAndFiltrations 9.4(a).** That section states, system by system, that every member of the generated family is p(∏ U_j ∩ ker k). T6 owns:
  - the syntax of words;
  - the fact that the normal-form data (symbols, k, p) depend only on the word, which (c)–(e) need;
  - the lattice-word variant with [k; p] right-invertible.

  The induction is 9.4(a)'s, run on the syntax; the design cites 9.4 and does not re-prove the system-level statement.
- **G5. In §3 step 3 the auxiliary coordinate n_j ∈ ℕ is not needed.** Its only role is to make the ultrafilter fail countable intersections. The ultraproduct of ContinuousRankLatticesAndFiltrations 11.5(a), as designed, only asks that some countable family of members of 𝒰 meet in indices with complete factors. Every factor here is a finite-mass system, so this holds for every ultrafilter. The index set can be the pairs (P_j, Q_j) of finite subsets, with any ultrafilter containing the tails. In §5(c) the coordinate n_j is the level and stays. In both cases the masses are unbounded, so 11.5(b) does not apply: the realising system is complete and strict, and not of finite mass, as filed.
- **G6. Without a greatest element, one-sided functionals are still realised, in relative form.** A one-sided labelled functional on T over R is exactly a two-sided functional on (T, point): with one row label every matrix is label-increasing on rows, and (diag) is an equality by (tri) with w = 0. So T3 with p = 1 gives the following for every preorder T: a complete strict measured system, a monotone U : T → Sub(1) and one K ∈ Sub(1) with rel(t[U∘a], K^κ) = N(a, t). The filed Check "the greatest element cannot be dropped" concerns only finite mass with K = 0. The design adds this as a Check of T3. It holds over ℚ as filed, and over R with G1.
- **G7. Commutativity of R is forced, not a choice.** Submodule systems need matrix actions that are linear, which requires central entries (ContinuousRankLatticesAndFiltrations 9.1, Checks). So the noncommutative Sylvester theory of Li21 stays a comparison and is not a target.

**Boundaries.**

- *ContinuousRankLatticesAndFiltrations* (board design #36817) owns, cited by its design numbers:
  - submodule systems, direct sums, column images, powers, morphisms and generated families (9.1–9.4);
  - measured, complete, strict and finite-mass systems, with rel, rank, mass and rank–nullity (10.1–10.3);
  - the rank distance and the joint Lipschitz inequality (1.2);
  - ultraproducts (11.4, 11.5), completion (11.6) and sub-quotients (12.3).

  The filed statement cites it by its filed numbers. They translate as follows: §1 → 1.1–1.4 (rd and joint Lipschitz: 1.2), §3 → 9.1–9.4, §4(a) → 10.1, §4(b) → 10.2, §4(c) → 10.3, §5(b) → 11.6, §5(d) → 11.4–11.5, §6(c) → 12.3. That design's own "Downstream consumers" and "Scope and ownership" sections name "the realisation of labelled matrix rank functionals by submodule systems" as planned for a later roadmap of the family, so there is no second owner.
- *Column spans.* v[U] = Σ_i v_i·U_i is the image of 1[U] = U_1 × ⋯ × U_κ under v (ContinuousRankLatticesAndFiltrations 9.2). It is defined in this roadmap's notation. EntropyProfilesAndGaussianModels (#36875, §6) also defines it locally, as cs_v(U). The two designs should keep one definition: here, with that roadmap citing it, or both citing 9.2. Likewise the subspace words that EntropyProfilesAndGaussianModelsPartII §12(b) builds over ℚ are the words of T6 with generators (x, a).
- *Not in this roadmap*, and planned for later roadmaps of the family:
  - lattice systems with a real shift and their log index, and closed systems with a real scaling (LatticeSystemsWithRealScalingAndPlaces);
  - the closed-system realisation of shift-preorder functionals, rigidity of log indices of lattice words, and actions and scalar laws from dense generation (RealisationOfMatrixRankFunctionalsPartII);
  - Euclidean tag functionals, Gaussian charts, and the reading off of filtrations;
  - every statement about primes or Gaussian laws.

**Numbering.** The consumers cite this roadmap by the filed numbers: §5, §5(c), §5 Checks, §6, §6(a), §6(b), §6(f) and the Notation (column spans, right-invertible matrices). The design must publish a table from the filed §§1–6 to its own sections, as ContinuousRankLatticesAndFiltrations does.

## Final targets

Ids T1–T6 are the filed §§1–6, with the filed sub-letters.

Conventions:

- ι, κ, μ, ν, ρ are finite types, and ι ⊔ ι′ is the disjoint union.
- Matrices have entries in the commutative ring R and act on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions there).
- A labelling of ι by a preorder T is a map a : ι → T. A κ × ι matrix t is *label-increasing* from a to b : κ → T if t_ki ≠ 0 implies a_i ≤ b_k.
- diag(t, t′) is block-diagonal and [[t, w], [0, t′]] is block upper-triangular. [k; p] stacks rows, and [t 1] places the columns of t before those of an identity. a ⊔ a′ is the joined labelling.
- A ρ × κ matrix v is right-invertible if vs = 1 for some s.
- For one-coordinate distinguished subspaces U_i, the column span is v[U] = Σ_i v_i·U_i.
- Relative sizes lie in [0, ∞]. Ranks and functionals are real.

**T1. Labelled rank functionals and their realisation (filed §1).** Let R be a commutative ring and T a preorder.

- (a) *Length functions.* Let M be a submodule system over R. Let ℓ be a family of monotone functions Sub(ι) → ℝ with ℓ(A) = ℓ(A ∩ ker t) + ℓ(tA) for every A ∈ Sub(ι) and every κ × ι matrix t. Then:
  - ℓ(0) = 0 and ℓ(A ⊕ B) = ℓ(A) + ℓ(B);
  - ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B);
  - rel(A, B) = ℓ(A) − ℓ(A ∩ B) satisfies the four axioms of ContinuousRankLatticesAndFiltrations 10.1, with rel(A, 0) = ℓ(A).
- (b) *One-sided labelled functionals.* N assigns a real number to each labelling a : ι → T and each κ × ι matrix t, subject to five axioms:
  - (zero) N(a, 0) = 0;
  - (row) N(a, st) ≤ N(a, t);
  - (col) N(a, st) ≤ N(b, s) when t is label-increasing from a to b;
  - (diag) N(a ⊔ a′, diag(t, t′)) ≤ N(a, t) + N(a′, t′);
  - (tri) N(a, t) + N(a′, t′) ≤ N(a ⊔ a′, [[t, w], [0, t′]]) for every w.

  Then N ≥ 0, and (diag) is an equality. If T has a greatest element ⊤, there are a finite-mass system M over R and a monotone U : T → Sub_M(1) with U(⊤) = W and rank(t[U∘a]) = N(a, t) for all a and t. The mass of M is N((⊤), (1)).
- (c) *Row labels.* rk(b, a, t) ≥ 0 is defined for row labellings b and column labellings a. It satisfies (zero), both halves of the product law along label-increasing s and t, and additivity on block-diagonal and superadditivity on block-triangular matrices whose blocks are label-increasing. If T has ⊤, then rk(⊤, a, t) is realised as in (b), with ⊤ labelling every row. Nothing is asserted for other row labels.
- *Checks.*
  - *One label.* The axioms are those of a Sylvester matrix rank function without the normalisation (Li21, Definition 2.2). Over a field K, N(t) = N((1))·rank(t). The route: invertible factors do not change N, and Mathlib `Matrix.exists_rank_normal_form` brings a square matrix to diag(1_r, 0); pad rectangular matrices with zero rows or columns. The realisation is all subspaces of the K^ι with rank N((1))·dim, or the zero system when N((1)) = 0.
  - *Converse.* For every finite-mass M and monotone U with U(⊤) = W, rank(t[U∘a]) satisfies the five axioms; (tri) follows from rank–nullity for the projection onto the last block. So (b) characterises these functionals.
  - *Empty index sets.*
  - *⊤ is needed for finite mass.* On ℕ ordered by equality, take N(a, t) = Σ_n n·rank(t_n), where t_n is the set of columns of t labelled n.
  - *The relative realisation without ⊤.* This is G6, proved in T3.
- Locators: AAC26 SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, GeneralPosition.lean, FromColsFromRows.lean, DirectSumSubmodules.lean, LenEq.lean; SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean (SS = P/Framework/SubmoduleSystems).
- Status: T1. Step 5 (completion) uses ContinuousRankLatticesAndFiltrations 11.6, which rests on the outlined 11.2 (through 11.3) and 11.5(a).

**T2. Two-sided functionals and tags (filed §2).** Let P and Q be preorders, of column labels and of row labels. A two-sided functional on (P, Q) over R assigns N(b, a, m) ∈ [0, ∞) to labellings b : κ → Q and a : ι → P and κ × ι matrices m, subject to four axioms:

- (zero) N(b, a, 0) = 0;
- (col) N(b, a′, tq) ≤ N(b, a, t) for q label-increasing from a′ to a;
- (row) N(b′, a, pt) ≤ N(b, a, t) for p label-increasing from b to b′;
- (block) N(b ⊔ b′, a ⊔ a′, diag(t, t′)) = N(b, a, t) + N(b′, a′, t′) ≤ N(b ⊔ b′, a ⊔ a′, [[t, w], [0, t′]]) for every w, with no condition on labels.

The target has four parts:

- (a) *Elementary laws.*
  - Reindexing along maps e, f with a′_i′ ≤ a_e(i′) and b_f(k′) ≤ b′_k′ does not increase N. It preserves N for bijections with a′ = a∘e and b′ = b∘f.
  - Subadditivity: N(b, a, m + m′) ≤ N(b, a, m) + N(b, a, m′).
  - The entry bound: N(b, a, m) ≤ Σ_k Σ_i N(b_k, a_i, (1)).
  - Pull-back along monotone maps P′ → P and Q′ → Q gives a two-sided functional.
- (b) *Ultralimits.* Let 𝒰 be an ultrafilter on the index set such that each N_σ(d, c, (1)) is bounded on a member of 𝒰. Then the 𝒰-limit of a family of two-sided functionals is one.
- (c) *Transposition.* N^T(b, a, m) = N(a, b, mᵀ) is a two-sided functional on (Q^op, P^op).
- (d) *Tags.* Tag(C) = C × ℝ, with (c, h) ≤ (c′, h′) when c = c′ and h ≤ h′. A tag functional for (C, D) is a two-sided functional on (Tag(C), Tag(D)).
  - It has the exponential shift law if raising all column labels by u multiplies N by e^u, and raising all row labels by u multiplies it by e^(−u).
  - N′(b, a, m) = N(−a, −b, mᵀ) is a tag functional for (D, C), with the shift law if N has it.
- *Check.* Over a field K with P and Q points, N = rank is a two-sided functional.
- Locators: AAC26 TFR/TagPreorder.lean, TFR/Reindex2.lean, TFR/Reindex.lean (TFR = P/Framework/GaussianModelRealization/TaggedFunctionalRealization).
- Status: T1. Mathlib: matrices, ultrafilters, and `isCompact_Icc` with `IsCompact.ultrafilter_le_nhds` for the limits.

**T3. Realisation of two-sided functionals (filed §3).** Let N be a two-sided functional on (P, Q) over R. There are a complete strict measured system M over R and monotone maps U : P → Sub_M(1) and K : Q → Sub_M(1) such that, for all labellings a, b, all κ × μ matrices p and all μ × ι matrices q,

rel(q[U∘a], {x ∈ W^μ : p_k·x ∈ K(b_k) for every k}) = N(b, a, pq).

The left side equals rel(pq[U∘a] + 1[K∘b], 1[K∘b]), by axiom (iv) of ContinuousRankLatticesAndFiltrations 10.1. If P and Q are finite, M can be taken of finite mass.

- *The route has three steps.*
  - First, the auxiliary preorder of pairs (v, π), with greatest element (1, 0), and the labelled rank functional L(τ, t) = N([Π(τ); E(τ, t)]) − N(Π(τ)) on it (T1(c)).
  - Second, the key identity L(e_a ⊔ σ_b, [t 1]) = N(b, a, t) + L(σ_b, 1), by label-increasing row and column operations.
  - Third, for arbitrary labels, the ultraproduct over finite subsets (ContinuousRankLatticesAndFiltrations 11.5(a); G5).
- *Checks.*
  - N = rank over a field, realised by W = K, U = W and K = 0.
  - Empty index sets.
  - One coordinate: rel(Σ_i U(a_i), ⋂_k K(b_k)) = N(b, a, J), with J the matrix of ones; in particular rel(U(c), K(d)) = N(d, c, (1)).
  - G6: the relative realisation of one-sided functionals on any preorder.
  - Comparison: bivariant Sylvester module rank functions (Li21, Definition 3.1, Theorem 3.3).
- Locators: AAC26 TFR/TagPreorder.lean, TFR/Length.lean, TFR/ElimBound.lean, TFR/Matrix.lean, TFR/MvPolynomialIdentity.lean, TFR/HcolsMatrix.lean; SS/FiniteMassSystems/AppUltrafilter.lean.
- Status: T1. It rests on T1 (hence 11.6) and on 11.5(a) and 11.3 of ContinuousRankLatticesAndFiltrations.

**T4. Interval systems (filed §4, G3).** Let M be a complete strict measured system over R, and B ⊆ A in Sub_M(κ) with rel(A, B) < ∞. Let N = A/B be the sub-quotient of ContinuousRankLatticesAndFiltrations 12.3, a finite-mass system of mass rel(A, B). Define read_ι : Sub_M(ι × κ) → Sub_N(ι), S ↦ the class of (S ∩ A^ι) + B^ι. Then:

- read_ι is monotone and onto;
- on the interval [B^ι, A^ι] it preserves rel, sums and intersections;
- read(A^ι) = W_N^ι and read(B^ι) = 0;
- for a ι′ × ι matrix t acting on the first factor and S, S′ in the intervals, read(tS + B^ι′) = t·read(S) and read(A^ι ∩ t⁻¹S′) = t⁻¹read(S′).

The filed statement is κ = 1.

- *Check.* For A = B, N is the zero system.
- Locator: AAC26 TFR/Reindex.lean.
- Status: T1. ContinuousRankLatticesAndFiltrations 12.3 has a complete route in that design, so T4 does not rest on an outlined part. The filed note "status T2 there" is out of date.

**T5. Shift-preorder functionals (filed §5, G2).** Let T be a preorder. A shift-preorder functional on T over R consists of:

- a base tag o;
- maps sh_ϑ : T → T for real ϑ;
- real numbers r_φ(v, l), for real φ, ρ × κ matrices v and labellings l : κ → T.

Write o_φ = sh_(−φ)(o). The data satisfy (s1)–(s4) and (r1)–(r8) of the filed statement:

- (s1)–(s4): the sh_ϑ are monotone, sh_σ∘sh_ϑ ≈ sh_(ϑ+σ), sh_0 ≤ id, and id ≤ sh_ϑ for ϑ ≥ 0;
- (r1)–(r8):
  - empty column sets give 0;
  - the identity-column law r_φ′([v 1], l ⊔ c_φ) = r_φ(v, l) + card(ρ)·(φ′ − φ) for φ ≤ φ′;
  - shifting labels shifts the level;
  - additivity on block-diagonal matrices;
  - monotonicity under label-increasing right factors and under left factors;
  - superadditivity on block-triangular matrices;
  - r_φ((1), (x)) → 0 as φ → −∞.

The target has four parts:

- (a) r ≥ 0 and r_φ(0, l) = 0. Column reindexing and equivalent tags behave as filed, and o_φ′ ≤ o_φ for φ ≤ φ′.
- (b) *Level realisation.* For every finite set 𝓛 of tags and real n, there are a finite-mass system over R and a monotone U : T → Sub(1) with two properties:
  - rank(v[U∘l]) = r_n(v, l) when 𝓛 ≠ ∅ and every l_i lies below 𝓛;
  - rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l) when φ ≤ n, o_φ ∈ 𝓛 and every l_i ∈ 𝓛.
- (c) *All levels.* There are a complete strict measured system over R and a monotone U with rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l) for all φ, v and l.
- (d) In every realisation as in (c), with O_φ = U(o_φ):
  - O_φ decreases in φ;
  - rel(O_φ^ρ, O_φ′^ρ) = card(ρ)·(φ′ − φ) and rel(v[U∘l] + O_φ^ρ, O_φ′^ρ) = r_φ(v, l) + card(ρ)·(φ′ − φ) for φ ≤ φ′;
  - rel(U(x), O_φ) → 0 as φ → −∞;
  - equivalent tags have equal images.

The consumers use R = ℤ.

- *Checks.*
  - On T = ℝ, with o = 0 and sh_ϑ = translation, r_φ(v, l) = ∫ from −∞ to φ of rank_K(v_x) dx is a shift-preorder functional. Here v_x keeps the columns with l_i + x ≥ 0, and r_φ((1), (x₀)) = max(0, φ + x₀).
  - No shift-preorder functional exists when o_φ ≈ o_φ″ for some φ < φ″.
- Locators: AAC26 TFR/ShiftPreorder.lean, TFR/Below.lean, TFR/RelEqENNReal.lean, TFR/MonoLevel.lean, TFR/IsomRelIdentity.lean; SS/FiniteMassSystems/AppUltrafilter.lean.
- Status: T1. (b) rests on T1 (hence 11.6); (c) and (d) also rest on 11.5(a).

**T6. Words, normal forms and rigidity (filed §6, G4).** Let R be a commutative ring, Λ a set of generators and ∗ an extra symbol, with U_∗ = W. There are two kinds of words, each with a finite set of coordinates:

- *Subspace words* are built from the generators (one coordinate) and 0_ι by ∩, +, t·(−) and t⁻¹(−).
- *Lattice words* are built from the generators by ⊕, by t·(−) for right-invertible t, and by (e, e′) ↦ e ∩ t⁻¹e′ for any t.

The target has six parts:

- (a) *Values.*
  - The values of subspace words at U are the generated family of ContinuousRankLatticesAndFiltrations 9.4.
  - Every family containing the U_g and closed under ⊕, right-invertible images and S ∩ t⁻¹S′ contains all values of lattice words.
  - e + e′, te + e″, e ∩ e′ and U_g^ι′ are values of lattice words, by the same words in every system.
- (b) *Normal forms.* Every subspace word w has data g_1, …, g_n ∈ Λ ∪ {∗}, a matrix k and a matrix p, depending only on w, with w(U) = p(U_(g_1) × ⋯ × U_(g_n) ∩ ker k) in every system and for every U. For lattice words, all g_j ∈ Λ and [k; p] is right-invertible.
- (c) *Rank formula.* In every finite-mass system, rank(w(U)) = rank([k; p][U∘g]) − rank(k[U∘g]).
- (d) *Convergence.* If ranks of column spans converge along a filter for all matrices and all labellings by Λ ∪ {∗}, then ranks of values of every subspace word converge.
- (e) *Lipschitz bounds.*
  - For subspace words: rd(w(U), w(V)) ≤ Σ_j rd(U_(g_j), V_(g_j)) in finite-mass systems.
  - For lattice words: rel(e(U), e(V)) ≤ Σ_j rel(U_(g_j), V_(g_j)) in measured systems.
  - The list (g_j) depends only on the word.
- (f) *Dense generation* (a definition). U generates a family 𝓛 densely if every U_g ∈ 𝓛(1), and every S ∈ 𝓛(ι) is within ε of the value of a lattice word for the distance rel(S, ·) + rel(·, S).
- *Checks.*
  - The modular law, from (c) for g ∩ g′.
  - Over ℚ, v[U] = (dv)[U] for nonzero integers d, so (d) needs only integer matrices.
  - Λ = ∅.
- Locators: AAC26 SS/LatticeSystemsAndDegrees/GeneralPosition.lean, SS/LatticeSystemsAndDegrees/DirectSumSubmodules.lean, TFR/GenDirectSumSubmodules.lean.
- Status: T1; (f) is a definition. Mathlib: filters and `Filter.Tendsto`.

## Suppliers

- **ContinuousRankLatticesAndFiltrations** (board design #36817, submitted; not yet on main and not in the merge order). This is the only roadmap supplier. Its design numbers are used:
  - 1.2: rank distance, joint Lipschitz inequality 1.2(c);
  - 1.3;
  - 9.1–9.4: systems, direct sums, products, powers, column images, morphisms, generated families with the normal form 9.4(a);
  - 10.1–10.3: measured and finite-mass systems, the four rel axioms and their consequences, rank–nullity, rank of direct sums and powers, and the lattices Sub(ι) as continuous rank lattices;
  - 11.3, 11.5(a), 11.6: separation, ultraproducts of measured systems, completion;
  - 12.3: sub-quotients.

  Its outlined parts are 11.2 (congruence quotients, used through 11.3) and the diagonal choice in 11.5(a). T1(b), T3 and T5(b)–(d) depend on them, and the design names this in their Status lines.
- **Mathlib.**
  - Matrices: `Matrix`, `Matrix.fromBlocks`, `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.submatrix`, `Matrix.reindex`, `Matrix.transpose`.
  - Modules: `Submodule`, quotient modules and products of modules, `LinearMap.pi`.
  - `Matrix.rank` and `Matrix.exists_rank_normal_form`, for the field Checks.
  - Limits: `Ultrafilter`, `Filter.Tendsto`, `isCompact_Icc`, `IsCompact.ultrafilter_le_nhds`, `ENNReal`.
- **Tau Ceti.** Nothing at the pin: no submodule-system, rank-functional or Sylvester carrier exists there. Its files that mention rank functions concern matroids (Combinatorics/Matroid) and the locally constant rank of projective modules (Algebra/Module/Projective, Algebra/Category/ModuleCat/FiniteProjective). Both are other objects.

## Consumers

- **RealisationOfMatrixRankFunctionalsPartII** (target #36931). It cites:
  - §5, §5(c) and the §5 Checks, with R = ℤ (closed-system realisation, lattice system of a shift-preorder functional);
  - §6, §6(a), §6(b) and §6(f) (log indices of lattice words, dense generation);
  - the Notation: column spans and right-invertible matrices.
- **EntropyProfilesAndGaussianModelsPartII** (target #36876). It cites §5 (its §11 builds a shift-preorder functional from column functionals), §5(c) and §6(f). Its §12(b) rigidity route re-derives, from ContinuousRankLatticesAndFiltrations 9.4, three things: the normal form of subspace words with data depending only on the word, the rank formula, and convergence of ranks. These are T6(b), T6(c) and T6(d). That design should cite them here rather than plan them again.
- **The later unfiled roadmaps** named by the filed statement: Gaussian models from planar prices (T2–T4), and arithmetic Gaussian geometries (T6(d)).
- **Not consumers.** LatticeSystemsWithRealScalingAndPlaces (#36869) names this roadmap only in its out-of-scope list, and neither supplies nor uses it. EntropyProfilesAndGaussianModels (#36875) does not cite it; they share only the column-span notation (see Scope).

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs. GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, folder projects/11-abc-roth-subspace-class-groups/src/. Licence Apache-2.0; the NOTICE names Levent Alpöge for the original and Andrew V. Sutherland for the edition. Licence class author-page.
  - Fetched through the sources service: TFR/ShiftPreorder.lean, recorded in sources.toml.
  - The 22 other files that the filed statement names were read through the service at the same commit; all exist, and none contains `sorry` or an axiom. They are listed per target above.
  - It is cited for definitions and routes. Its identifiers are machine-made and none is reused.
- **Li21.** Hanfeng Li, *Bivariant and extended Sylvester rank functions*, J. Lond. Math. Soc. (2) 103 (2021), 222–249; arXiv 1901.07158v2, open repository; read in v2.
  - Definition 2.2 (printed p. 4): Sylvester matrix rank functions, the one-label case of T1 with N((1)) = 1.
  - Theorem 2.4 (pp. 4–5): Malcolmson's correspondence with Sylvester module rank functions.
  - Definition 3.1 and Theorem 3.3 (pp. 5–6): bivariant Sylvester module rank functions, a comparison for T3.
  - Classical comparison only; no route rests on it.
- No other text is needed. The filed statement cites no book or paper, and no statement or written route uses a published result beyond Mathlib and ContinuousRankLatticesAndFiltrations. No text was requested.

## Risks

- **The supplier is not yet a roadmap.** ContinuousRankLatticesAndFiltrations is a submitted design. This design must cite it by its design numbers, and must follow it if a FIX job renumbers it. The system-level headlines of Suggested.lean (T1(b), T3, T4, T5(c), T6(c)) need that roadmap's Lean carriers: submodule systems, measured and finite-mass systems, rel and rank. If they are not importable when the package is written, those headlines are not statable. The functional-level statements need only Mathlib, and remain statable:
  - the one-label field theorem N = N((1))·rank;
  - the laws of T2(a)–(d);
  - T5(a).
- **Outlined supplier parts.** The completion and ultraproduct steps rest on the outlined congruence quotients (11.2) and the diagonal choice (11.5(a)) of the supplier. T1–T6 are T1 relative to those statements, and the design's Status lines must say so.
- **Universes.** The universal module of T1(b) is a product over all pairs of a map ℕ → T and a submodule of R^ℕ. So the realising module lives in the larger of the universes of R and T. The supplier's systems must be universe-polymorphic, or the theorem must be stated with the realising system in that universe.
- **G1 and G2 must be confirmed step by step.** No step that needs division was found in the filed routes or in the cited source files. If the design finds one, it keeps ℚ (respectively ℤ) for that part and says why.
- **Consumers cite filed numbers.** Without the numbering table, RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII cannot resolve their citations.
- **The only source is a machine-written, unrefereed formal development.** The routes in the filed statement are self-contained, and the design must keep them so. There is no published text for T2–T6 to check a statement against.
