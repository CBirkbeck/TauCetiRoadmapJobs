# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at ca864fa)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2972 changed lines since `ff70832`. Changes are needed, for two reasons. About forty of the sixty-six new units are stated as comparisons with structures and theorems of an external Lean repository that neither pinned library nor any roadmap contains, so they have no statement an implementer can write in Tau Ceti; and the new unit 10.2b plans a general theorem on braided rigid categories that the pinned Tau Ceti already proves. No false mathematical statement was found: every formula of the new units that could be recomputed was, and 75 source locators were opened. There are six small corrections and two format notes, and three points for the human reviewers (the relation to the Lean_VOA fork, its licence, and the authorship statement).

## R01 (P2) — About forty new units are stated against structures of an external Lean repository that no pinned library and no roadmap provides, so they cannot be stated in Tau Ceti

An implementer who opens 0.2a reads "Prove the exact comparison with the maintained graded/CFT source structures on the canonical formal VA carrier of 0.1", and then the names `GradedVertexOperatorAlgebra`, `VertexOperatorAlgebra`, `NearVOA`, `PreVertexAlgebra` (line 83 onwards). These are structures of `jcguu95/Lean_VOA` at commit `72b113f`. None of them, nor `OrdVModule` (1.2b), `IndBar` (3.0a), `LogVModule` (5.5a) or `VacuumChannelTransportInput` (10.0c), is declared in the pinned Mathlib or Tau Ceti (searched by name; the only hit is a docstring mention in `TauCeti/Algebra/Vertex/Module/AdjointVacuum.lean`), the manifest lists no such package, and no roadmap defines them. A theorem "the canonical carrier is equivalent to `GradedVertexOperatorAlgebra`" therefore has no second side in the library. The README agrees that it should not: the untouched provenance paragraph says that repository "is proof material, not the specification" (line 3337), and the new subsection says it adds no "third required library". The same holds wherever the target is to "compare" or "transport" a named external declaration: 0.3a–0.3c, 0.3e, 1.2a–1.2c, 1.6a, 1.6b, 1.7b, 2.1a–2.3a, 3.0a with its paragraph on the all-weak-target comparison, 3.2a, 3.3a, 4.3a, 5.1a, the refinement paragraph of 5.1e, 5.1g, 5.1h, 5.3a–5.3c, 5.4a (last paragraph), 5.5a, 6.2a, 6.3a, 8.2a, 8.2b, 8.3a, 9.2a, 9.2b, 9.3a and 10.0c–10.3c. In these, sentences about what an external file does or does not prove ("`exists_freeParabolic_lift` and `indBarHom` then supply a forward all-mode map") stand where the statement of the target should be.

The smallest change keeps all the mathematics. In each such unit, state the theorem on the roadmap's own objects, describing the class concerned by its hypotheses and not by an external name: for 0.2a, "a ℤ-graded conformal vertex algebra with finite-dimensional pieces and a uniform lower bound carries the structure of 0.1, and conversely; the CFT-type case adds `V_n=0` for `n<0` and `V_0=ℂ1`". Then move the sentences about external declarations into the subsection "Maintained-source interfaces on the canonical roadmap", as notes on where proof material can be found. Several new units already have this form and need nothing: 1.3a (first two paragraphs), 1.3b, 1.7a, 4.0a–4.0f, 4.2c, 4.3b, 4.3c, 5.1b–5.1d, 5.1e (up to the refinement paragraph), 5.1f, 5.1i, 5.3d, 5.3e, 7.2a, 7.3a.

## R02 (P2) — The new unit 10.2b plans a general theorem on braided rigid categories that the pinned Tau Ceti already proves

10.2b (line 2971) asks to "Work in a braided right-rigid category with chosen exact pairings", take a natural twist θ with balancing and `θ_1=id`, prove that `p_X=θ_X ≫ u_X` satisfies the tensor and unit equations, and prove sphericality when `θ_(X*)=(θ_X)*`; it says itself that "The abstract construction does not require a positive-dimension or VOA hypothesis". At the pin, `TauCeti.pivotalOfBalanced` in `TauCeti/CategoryTheory/Monoidal/Pivotal/OfBalanced.lean` is exactly this pivotal structure (its field is `BalancedCategory.twist ≪≫ drinfeldNatIso`, with the monoidality proved), and `TauCeti.sphericalCategory_pivotalOfBalanced` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Ribbon/Basic.lean` proves sphericality under `TauCeti.RibbonCategory`, whose one field is the dual compatibility of the twist. An implementer following 10.2b would prove these again from the external `ZhuRepRibbonPivotal` file, and the roadmap would own a statement the library has.

Cite the two declarations in 10.2b and in the supplier contracts, and keep in 10.2b only what is about vertex operator algebras: that the twist of 10.2a is a balanced structure on the category of 9.2b–10.1a, that it satisfies the dual compatibility, and that the resulting pivotal isomorphism is the `p_X` of 10.2a. The sentence of the untouched 10.2 "Prove monoidality of the pivotal structure" is then answered by the citation.

## C01 — The description presents four paragraph-sized amendments; the change against `main` adds sixty-six units and seven supplier roadmaps

The description says "Only this README paragraph changes" and describes additions in 0.3e, 3.0a and 10.0c. Against the merge base the README grows by 2968 lines: units 0.2a, 0.3a–0.3e, 1.2a–1.2c, 1.3a–1.3b, 1.6a–1.6b, 1.7a–1.7b, 2.1a–2.3a, 3.0a–3.4a, 4.0a–4.0f, 4.2c, 4.3a–4.3c, 5.1a–5.1i, 5.3a–5.3e, 5.4a, 5.5a, 6.2a, 6.3a, 7.2a, 7.3a, 8.2a, 8.2b, 8.3a, 9.2a, 9.2b, 9.3a, 10.0c, 10.1a, 10.2a, 10.2b, 10.3a–10.3c, the subsection "Maintained-source interfaces on the canonical roadmap", four new references, and edits to 2.4 (the full `Ω_n` action) and to the source line of 7.2. It also cites, for the first time, IntegralLattices, QSeriesPartitionsAndMockModularForms, ThetaSeries, JetSchemesAndArcSpaces, FiniteTensorAndExactModuleCategories, VectorValuedModularFunctions and ModularCovariantDifferentialEquations, and a second Lean_VOA repository. A description that lists these, says that no layer or unit of `main` is removed or renumbered and that `Suggested.lean` is unchanged, would be right.

## C02 — Seven roadmaps and several library declarations that the new units need are absent from the supplier contracts

`## Exact supplier contracts` (lines 3271–3294) still names only AffineLieAlgebras, RepresentationTheory, PivotalSpherical and ModularFormsPartII. The new `*Needs:*` lines use IntegralLattices (labels 0A–0B, 1A, 2A), QSeriesPartitionsAndMockModularForms §§1.4, 1.6, 3.5, 8.1, 8.4a, ThetaSeries §§2.4, 2.7, 3.1, 3.3, JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4, FiniteTensorAndExactModuleCategories 0.1, VectorValuedModularFunctions §§1.1–1.4, 2.1, 4.1–4.2, ModularCovariantDifferentialEquations §§1.1–1.3, 3.6, Tau Ceti's `ModularForm.sturm_bound_finiteIndex_SL2Z` and the `q·j` theorems of `JInputs.lean`, and Mathlib's `ModularForm.eta`. A reader of the contracts cannot see that the roadmap now depends on them. One `### From …` entry each would do; all the sections exist and state what is used (table in the report).

## C03 — Two different Lean_VOA repositories at two commits are cited as provenance, and the new text records the state of files on one day

The untouched paragraph cites `Fedor-Popov/Lean_VOA` at `faedf8eb`; the new subsection cites `jcguu95/Lean_VOA` at `72b113f`, which its page describes as a fork of the former, and it is the fork's `VOA/Maintained` tree that the layers name. A reader cannot tell which repository a declaration named in a layer belongs to. One provenance paragraph that names both and says how they are related would settle it. Sentences such as "LogTensorTargets still labels its named proposition open", "Exact selected bodies were read", "Selected source bodies and assembly were checked" and "Full native qualification remains UNRUN" describe that repository and this pull request at one moment and will be out of date at the next commit of either.

## C04 — The Tau Ceti `q·j` theorems are cited at a commit that is not the pin, by line numbers

0.3e cites `JInputs.lean` "321–346 at the selected native pin e0c9948c" with a link to line 321 (lines 304–306). The repository pins Tau Ceti at `f98bd9c`, where the same two theorems stand: `TauCeti.ModularForm.hasSum_qExpansion_qParam_mul_j` and `TauCeti.ModularForm.qExpansion_qParam_mul_j_mul_qExpansion_discriminant` in `TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean`. Their statements are what 0.3e says (the complete `HasSum` to `q·j`, and `C·qExpansion(Δ)=X·qExpansion(E₄)³`). Naming them and the file, without commit or lines, is exact and does not drift. The same holds for "BuhlSpanningMain.lean:134" and "BuhlSpanningC2.lean:108": at the cited commit of the external repository the two theorems begin on lines 133 and 107.

## C05 — Two locators give the wrong kind of statement

In 3.4a (line 887), "Propositions3.7/3.17/3.21" of Huang's paper: 3.17 is Corollary 3.17 (finite length of `M_n(E)`). In 1.6b (line 530), "Remarks3.11–3.14" of HLZ II: the remarks are 3.11–3.13, and 3.14 is the Definition of a grading-compatible logarithmic intertwining operator, which is the notion the next sentence leaves to 9.1.

## C06 — 5.3e and the third paragraph of 5.3d restate VectorValuedModularFunctions §§4.1–4.2 and §1.2 almost step for step

5.3e (lines 1853–1905) sets out the congruence kernel, the pole clearing by `Δ^m`, `K=k+12m`, `I=[SL₂(ℤ):Γ(N)]`, `B=(K I).toNat/12`, the interval `-m w∞ ≤ ℓ ≤ (B:ℤ)-(m:ℤ)w∞` and the width conversion `ℓ=t(n+r_j)`; all of this is VectorValuedModularFunctions §§4.1–4.2 on `main`, which 5.3e lists under its needs. The paragraph of 5.3d on the value span `U_v` and `ρ(−I)|_(U_v)=(-1)^k id` is its §1.2. The part that belongs here is the application to the trace vectors of 5.3a–5.3c: that they satisfy the hypotheses (holomorphy, covariance, growth, the kernel from 10.3c) and the conversion `ℓ=N(α_j+n)` for the module labels. Would the author keep those sentences and cite the rest?

## N01 — TeX subscripts outside code spans, and missing spaces, in 4.0e, 4.0f, 4.3c and 7.3a

Lines 1007 and 1020 write `⊕_{p≥0}`, `E_{p+1}`, `E_{p−1−i}` and `⊗_{R_V}` in running text; the rest of the README writes `⊕_(p≥0)` or uses a code span. In the same units, and in many new source lines, words run together ("algebraV", "using4.0c", "Definition2.7", "Theorem3.24's").

## N02 — Process words and emphatic capitals in the new text

"UNRUN", "native qualification", "remain unverified", "unfinished", "This supplement adds", "separate verification gates", and words in capitals for emphasis (SAME, EVERY, BOTH, TWO, FIXED) are not mathematical statements; a README reads the same a year later without them.

## Verified sound

Adversarial table (statements the change adds or alters; values computed in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a field dictionary `mode n = coeff(−n−1)` | `n=−1` on vacuum | `Y(u)_(−1)1=u` is coefficient of `z^0` | consistent | R01 (form of target) |
| 0.3a Sugawara data, rescaling `(κ,k,h)↦(sκ,k/s,h/s)` | `s≠0`; `k=−h` | `kκ` fixed; `c=(k/s)d/((k+h)/s)=kd/(k+h)`; at `k=−h` divided vector is 0, `L(0)=0` on degree 1 | true | none |
| 0.3b translation `T X(i,a)=(i+1)X(i+1,a)` | `i=0`; `H=0`; `k=0` | `T b(−1)1=b(−2)1`; Fock of `H=0` is `ℂ`; `ω=0` fails `L(0)` on degree 1 | true | none |
| 0.3c cochain law `ε_old(α,β)t(α+β)=t(α)t(β)ε_new(φα,φβ)` | `α=0` | `t(0)=1` forces both sides `t(β)` with normalized cocycles | true | none |
| 0.3d `Σ dim F_n X^n=Π^r`, affine `Π^d`, lattice shells | `r=0`; `sl₂`, `n≤2`; `X=1` Pochhammer | `1`; `1,3,9` (matches AffineLieAlgebras A6.2 Check); `(1;q)_∞` has factor `1−q^0=0` | true | none |
| 0.3e Moonshine series | `n=0,1,2`; exponent | `q(j−744)=1+0q+196884q²`; `α=0−24/24=−1`; `E₄³/(Δ/q)=q·j` | true | C04 |
| 1.2b quotient weights `(M/P)_α=q(M_α)` | `P=M`, `P=0` | `0`; `M_α` | true | none |
| 1.3a/1.3b transpose, reversed exact sequence | `f=id`; split sequence | `f′=id`; `0→C′→B′→A′→0` | true | none |
| 1.6a output weight `α+β−n−1`; `I(V,A;B)≃Hom_V(A,B)` | `Y_(−1)(1,−)` | weight `0+β−(−1)−1=β`, a module map | true | none |
| 1.7a `c`-component `exp(ℓ(c−a−b))Σℓ^k Y_(a+b−c−1,k)`; branch shift | `ℓ=0`; `s=2πi` | zeroth log coefficient; `z` unchanged, `e^{sL(0)}Y(e^{−sL(0)}x,z)e^{−sL(0)}` | true | none |
| 1.7b `Y_(n,k)=D_n^k(F_n)/k!` and `L(−1)` law | bracket `[L(0),Y]=Y(L(0)x)+z d/dz Y` | coefficient of `z^(−n−1)(log z)^k`: `(k+1)Y_(n,k+1)=D_n(Y_(n,k))`; `Y_(n,0)(L(−1)x)=−nY_(n−1,0)+Y_(n−1,1)` | true | none |
| 2.1a `(L(−1)u+L(0)u)*v=u∘v` | residues, `wt u=w` | `Res (1+z)^w[−1/z+(1+z)/z²]Y=Res (1+z)^w z^(−2) Y` | true; agrees with Check of 2.1 (`u∘1=L(−1)u+wu`) | none |
| 2.3a `M_h⊆Ω_0(M)`, not equality | reducible sum of two modules of weights `h`, `h+1` | bottom of second summand lies in `Ω_0`, not in `M_h` | true | none |
| 2.4 (changed) full `A_n` action on `Ω_n` | Huang Theorem 3.3 | states the `A_n(V)`-module structure on `Ω_n(W)` | supported | none |
| 3.1a `φ̄([v]⊗u)=v_(d−n−1)φ(u)` | `v=1`, `n=0` | `1_(−1)φ(u)=φ(u)`; degree `d−(d−n−1)−1=n` | true | none |
| 3.0a all-weak-target paragraph (sampled) | external file at its commit | `exists_universal_omegaN_vector` concludes `∃φ, φ v=w`; no `v∈Ω_n(G)`, no uniqueness; `mul_mem_freeIdeal: s*x∈freeIdeal` | as the README says | R01 |
| 4.0c Li filtration, mode bounds, `E₁=C₂` | Li Def. 2.7, Prop. 2.11, Cor. 3.6 | `u_n E_s⊆E_(r+s−n−1)`, `E_(r+s−n)` for `n≥0`; `T(u_(−1−k)1)=(k+1)u_(−2−k)1∈E_(k+1)` | true | none |
| 4.0d arc-to-Li map, surjective | Li Lemma 4.2, Cor. 4.3 | `u_(−2−i)v≡∂^(i+1)[u]/(i+1)!·[v]` | true | none |
| 4.0e exact sequence with induced filtration; strictness example | `R=ℂ[x]`, `D=x d/dx`, `K=xR` | `E₁(M)=D(R)R=xR`; `E₁(K)=x²R`; `K∩E₁(M)=xR`; map `xR/x²R→R/xR` is 0 | true; consistent with Check of 4.0 (`D=0` gives `C₂=0`) | none |
| 4.0f `E_(b_n)(M)⊆C_n(M)`, `b_n=1+(n−2)2^(n−2)` | `n=2`; `n=3` | `b_2=1`: some `k_i≥1`, in `C₂`; `n=3`: `b_3=3`, `k_i≤1` forces `r≥3≥2` | true | source issue recorded |
| 4.2c finitely many simple ordinary modules | AK Thm 4.1; ES Thm 1.4 | both read; ES 1.4 gives finitely many finite-dimensional irreducibles | supported | none |
| 4.3a–4.3c finiteness, covers, finite abelian category | Huang Prop. 4.4, Thms 3.22–3.24, Prop. 4.1 | hypotheses as restated: `C₁`, bound `N`, `dim A_N<∞`; Condition 3 only in §4 | supported | C05 |
| 5.1a Serre iterates and weights of `p_i` | weight count | `θ^(s)` raises `Δ` to `Δ+2s`; `p_iθ^(i)` has weight `Δ+2i+2(s−i)` | true | R01 (source sentence) |
| 5.1c `T_(M′)(v,α)=(−1)^k Σ T_M(L(1)^j v,α)/j!` | power of `z` | `j−2k+(k−j)=−k`, the zero mode of weight `k` | true | none |
| 5.1e bound `a_n≤b·p_g(n)`, `p_g(n)t^n≤exp(g t/(1−t)²)` | `g=0`; `b=0`; `t=1/R` | `p=1`; `a_n=0`; `−log(1−t^d)≤t^d/(1−t)`, sum `t/(1−t)²=R/(R−1)²` | true | none |
| 5.1e refinement paragraph (sampled) | external files at their commit | `exists_finite_lwGenerated_of_irreducibleLW`: `C₂`, irreducible ⇒ `B.Finite ∧ LWGenerated`, not homogeneous; `subexponentialCoeffs_of_C2Cofinite` takes `bot`, `botWt:ℕ`, `hbot`, `hLW` | as the README says | R01, C04 |
| 5.1f recurrence majorant | `j=0` term | `Σ_k|Σ_l a_kl(0)z_l(n)|≤B_0 Z_n` | true | none |
| 5.1g, 5.1h `F(τ+1)=e^{2πiα}F`; `dF/dz=2πi·Eval_α(qDeriv S)` | term `c q^n e^{2πiατ}` | derivative `2πi(α+n)` times the term | true | R01 (source sentences) |
| 5.1i eta identities | Fock; affine; lattice | `q^(−r/24)Π^r=η^(−r)`; `q^(−c/24)Π^d=q^((d−c)/24)η^(−d)`; `Θ_L/η^r` | true | none |
| 5.3a covariance, `ρ(T)` diagonal | `γ=T` | `(cτ+d)^k=1`, entry `exp(2πi(h_i−c/24))` | true | R01 |
| 5.3b `[L[0],a[j]]`, weight of `a[j]v`, `ω` not square-homogeneous | `ω=ω̃/(2πi)²+(c/24)1` | weights 2 and 0 unless `c=0`; `K+n−j−1` | true | R01 |
| 5.3d `ρ(−I)|_U=(−1)^k`; gauge `λ_i=α_i−m_i` | `γ=−I` | `F=( −1)^kρ(−I)F`; `e^{2πiα τ}=e^{2πiλτ}q^m` | true | C06 |
| 5.3e Sturm bound and interval | Tau Ceti statement | hypothesis `((k*Γ.index).toNat/12)<order`; Mathlib `strictWidthInfty_Gamma` exists | matches | C06 |
| 5.4a `C_(j,m)((ω−(r+c/24+m))^(N−j+1)*_m v)=0` | Miyamoto Prop. 4.5, Lemma 5.7 | eigenvalue `r+c/24+m`, exponent `N−j+1`; Lemma 5.7 is `O_(n+1)` vanishing | matches | none |
| 6.3a separate linearity | scale both maps by `c` | `c²(f⊠g)` | true | R01 |
| 7.2 (changed source line), 7.2a | Huang Thm 4.5, Cor. 4.6, Prop. 4.1, Cor. 3.9 | compatible object in `C`; closure; positive energy `C₂` gives Conditions 1–3 | supported | none |
| 7.3a right exactness | `f=0`; `f=id` | `C=B`; `C=0`, tensor `0` | true | none |
| 8.2a evaluation exponents | iterate; product | `u^(w−α−β)`, mode `w+γ−δ−1`; `(1+u)^(δ−α−w)`, mode `α+w−δ−1` | true | R01 |
| 8.3a loop lift | counterclockwise winding `n` | start value `ell₂−2πin` | true | R01 |
| 9.2a five-bracketing table | positions `1+s+r,1+s,1,0` | differences `r`, `s`, `s+r`, `1+s`, `1+s+r` give the five factors | true | R01 |
| 9.2b phases; equilateral gap | `p(n)²`; `r=−1/2±i√3/2` | `exp(−2πi(n+1))`; `|r|=|1+r|=1` | true | R01 |
| 10.1a snake identities and rescaling | `zig_X=s·id` | `η↦s⁻¹η` gives `zig_X=id`, then `zig_Y=id` since `ε≠0` | true | R01 |
| 10.2a balancing; 10.2b tensor equation | weights | `e^{2πi(α+β−n−1)}=e^{2πiα}e^{2πiβ}e^{−2πi(n+1)}`; types of `δ`, `γ` compose | true | R02 |
| 10.3b `μ s d_b=t_b`; analytic balancing | `TSTST=S`, Verlinde | `Σ_c N_ab^c T_c^{-1}S_0c=T_0T_a^{-1}T_b^{-1}S_ab`; `Σ_y S_0y N_by^z=d_b S_0z` | true | R01 |
| 10.3c `S_(σ(a),b)=conj(S_ab)`; `ρ(T)_aa=T_0θ_a` | from 10.3b | `S_ab=S_00 conj(S̃_ab)=S_00 S̃_(σ(a),b)` | consistent; DLN Thms 3.9–3.10 read (sign, `c` mod 4) | R01 |

Supplier citations of the changed sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a | AffineLieAlgebras (formal VA, translation) | A6.1 on main | yes | cited without section number |
| 0.3a | AffineLieAlgebras A6.1–A6.2 | yes | yes | `K` acts by 1; `c=k·dim g/(k+h∨)`; critical state undivided |
| 0.3b | AffineLieAlgebras A6.1, A7.1 | yes | yes | any symmetric `B`, degenerate allowed |
| 0.3c | IntegralLattices 0A–0B, 1A, 2A | yes | yes | labels of rows in its Layers 0–2, not headings |
| 0.3c | AffineLieAlgebras A6.1, A7.1 | yes | yes | |
| 0.3d | AffineLieAlgebras A6.2, A7.1 | yes | yes | PBW identification; oscillator monomials |
| 0.3d | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes | yes | `Π_K`, `Π·P̂₊(1;X)=1` |
| 0.3d | ThetaSeries §§2.4, 2.7 | yes | yes | rational model; shells, empty unless `t∈2ℕ` |
| 4.0d | JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4 | yes | yes | `arcAlgebra`; `Δⱼ=Δ₁ʲ/j!` over ℚ-algebras |
| 4.3c | FiniteTensorAndExactModuleCategories 0.1 | yes | yes | projective generator, `End(P)`, opposite algebra |
| 5.1e | CertifiedModularFunctionComputation §4.2 | open pull request | named as a consumer only | no supplier edge |
| 5.1i | QSeriesPartitionsAndMockModularForms §§1.6, 3.5 | yes | yes | |
| 5.1i | ThetaSeries §§2.4, 3.1, 3.3 | yes | yes | convergence; `Θ_L=Σ r_L(2m)q^m` |
| 5.3d | VectorValuedModularFunctions §§1.1–1.4, 2.1, 4.1 | yes | yes | §1.2 restated (C06) |
| 5.3d | ModularCovariantDifferentialEquations §§1.1–1.3, 3.6 | yes | yes | §3.6 assumes unit-modulus eigenvalues |
| 5.3d | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes | yes | |
| 5.3d | ModularFormsPartII §7.3 | yes | yes | imposes `ρ(−I)=1`, semisimple `ρ(T)` |
| 5.3d | PrincipalPartsOfVectorValuedModularForms | open pull request | named as a consumer only | no supplier edge |
| 5.3e | VectorValuedModularFunctions §§4.1–4.2 | yes | yes | restated (C06) |

- Source locators opened: 75 in 13 arXiv texts (Li 16, Huang 0712.4109 14, Arakawa–Kawasetsu 9, Etingof–Schedler 1, Dong–Jiang 4, HLZ I 4, II 2, III 5, VII 3, VIII 4, Miyamoto 7, Huang math/0303049 4, Dong–Lin–Ng 2); two label slips (C05).
- Library declarations opened at the pins: 9 (`sturm_bound_finiteIndex_SL2Z`, `strictWidthInfty_Gamma`, `eta_q_eq_pow`, `eta_ne_zero`, the two `q·j` theorems, `pivotalOfBalanced`, `sphericalCategory_pivotalOfBalanced`, `RibbonCategory`).
- External repository: 4 declarations opened at the cited commit, all as the README describes them.
- Cross-roadmap citations resolved: 19 (table).
- The record: 11 layers at the merge base, 11 at the head with the same ids and titles; no unit removed; `Suggested.lean` unchanged, elaborates with no message, declares nothing.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`.
- Automatic checks: all pass except the TeX note (N01) and the note on `import Mathlib`.
- The three Checks of the sample (2.1, 4.0, 5.3) are untouched; those of 2.1 and 4.0 were recomputed against the new 2.1a and 4.0e and agree.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations (main), CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms, TensorGroupActionsAndEquivariantization (open); the finite coefficient test and the value-span parity are owned by VectorValuedModularFunctions (C06); the open three consume this roadmap and share no object; BraidedFusionAndModularData and PivotalSpherical own the abstract categorical theorems, and Tau Ceti the one of R02.

Source independence: changed passages only; 12 passages compared with 6 sources (Li, Huang 0712.4109, Arakawa–Kawasetsu, Dong–Jiang, Miyamoto, HLZ III), none shared; no layer added, removed or reordered, so the arrangement was not compared; the external repository's file names are followed closely in the lists of the new subsection, which is reported to the human reviewers.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011) and Huang (2007); the new units add Li (2004) on abelianization, Arakawa–Kawasetsu (2016) on quasi-lisse algebras and Dong–Lin–Ng (2015) on congruence; README sources, read at their locators.

## Not verifiable

- The claims about what the external repository proves, other than the four declarations opened (for instance the theorems named in 4.3a, 8.2b, 9.3a, 10.0c–10.3c): not at a pin of this repository, and too many to open.
- Dong–Lin–Ng, p. 2142 of the journal, and the remark on the early arXiv text: the arXiv version 7 was read, where Theorems 3.9–3.10 have the cited content; the journal page was not seen.
- HLZ VIII "pp. 13–16" of version 1: version 2 was read (§12.2, Remark 12.11, Theorem 12.15 present).
- Etingof–Schedler in the journal: the arXiv version 4 was read.
- Zhu, Frenkel–Huang–Lepowsky, Anderson–Moore: not cited by the changed passages for a new claim; not read.

## Source issues

- **Error** in Li, *Abelianizing vertex algebras* (math/0409140v1) at Theorem 3.5, equation (3.12), p. 14: the source says that `E_m(W)` lies in `C_n(W)` whenever `m ≥ (n−2)2^(n−2)`, which at `n=2` allows `m=0`; it should be for `m ≥ 1` as well, since `E_0(W)=W` and the proof uses a spanning word with every `k_i ≥ 1`; affects nothing (Corollary 3.6 uses `m=1`).

## For the human reviewers

- Licence: the new units name many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, a fork of `Fedor-Popov/Lean_VOA`; two file headers opened read "Copyright (c) 2026 Fedor K. Popov") as proof material to adapt (README lines 3360–3578).
- Scope: whether a roadmap should carry file-by-file porting notes for an external formalization at all, or only the mathematics (R01 asks only that targets be statable).
- Authorship: the description says "Scope selected by Jin-Cheng Guu … with Codex drafting/source review"; the README's own text does not record this.
