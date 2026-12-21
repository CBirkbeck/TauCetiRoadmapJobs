<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40760#issuecomment-7903060122 -->
Red team round 2 pass b (claude) of 524a24a

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: algebra (lattices of submodules, rank functions). The four headlines and the notions of submodule calculus, strict calculus and dimension module are carried only by LSABC26, the GitHub repository lsernau/abc-lean (2026, unrefereed, read at its commit). Its README says it rewrites the Alpöge et al. release; decision 1 names that release's repository, not this one, so it is not applied. Li21 (J. Lond. Math. Soc. (2) 103, 2021, per the manifest; arXiv v2 read) is a comparison only.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 8 passages compared with 2 sources (LSABC26: Premodule.lean, Points.lean, Defs.lean, Continuity.lean, Hom.lean, Definable.lean; Li21), none shared; largest share LSABC26, cited at 30 of the 32 sections against one for Li21 (5.2 and 5.3 cite no source); contents compared with LSABC26's own reading order (Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension): independent.

**Research link:** Dimension modules are the "rank modules" in which the Lean development LSABC26 (Sernau with Claude, after Alpöge et al., 2026) carries out its steps towards abc and Vojta-type statements (LSABC26, Premodule.lean, module docstring, and its README, both read); each gives a Sylvester matrix rank function in the sense of Li 2021, Definition 2.2 (README 6.1; source read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target and central notion is carried only by LSABC26, an unrefereed Lean repository that maintainers' decision 1 does not name. No finding (P1 or P2); two small corrections, none blocking. All nine round-1 remarks are repaired at this head and no repair introduced an error. The whole README and the whole `Suggested.lean` were read again; every statement, route and Check was recomputed on the test calculi; every supplier citation was read again at the supplier's current open head; every LSABC26 declaration name and the Li21 locator were found in the texts; every Mathlib and Tau Ceti name was opened at the pins. I ran no Lean.

Source independence: 8 passages compared with 2 sources (LSABC26: Premodule.lean, Points.lean, Defs.lean, Continuity.lean, Hom.lean, Definable.lean; Li21), none shared; largest share LSABC26, cited at 30 of the 32 sections against one for Li21 (5.2 and 5.3 cite no source); contents compared with LSABC26's own reading order (Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension): independent.

Research link: Dimension modules are the "rank modules" in which the Lean development LSABC26 (Sernau with Claude, after Alpöge et al., 2026) carries out its steps towards abc and Vojta-type statements (LSABC26, Premodule.lean, module docstring, and its README, both read); each gives a Sylvester matrix rank function in the sense of Li 2021, Definition 2.2 (README 6.1; source read).

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: algebra (lattices of submodules, rank functions). The four headlines and the notions of submodule calculus, strict calculus and dimension module are carried only by LSABC26, the GitHub repository lsernau/abc-lean (2026, unrefereed, read at its commit). Its README says it rewrites the Alpöge et al. release; decision 1 names that release's repository, not this one, so it is not applied. Li21 (J. Lond. Math. Soc. (2) 103, 2021, per the manifest; arXiv v2 read) is a comparison only.

## Round 1: the earlier remarks at this head

Round 1 raised no finding. Its small corrections and format notes, each checked in the text at this head:

| round-1 remark | state | the passage now |
|---|---|---|
| pass a C01 and pass b C01, the universe of the module of points | repaired | Conventions, "Rings and arities": "Chains (2.2) range over all arities, objects and matrices over R, so the module of points lies in the largest of the universe of R, that universe and the universe above the arities." Agrees with `W : Type (max u w 1)` in both existence theorems. |
| pass a C02 and pass b C03, products of 3.2 against the supplier's §9.2 | repaired | 5.1, third bullet: "the direct sums and powers of 3.2, and its products whose blocks all have one arity, are those of ContinuousRankLatticesAndFiltrations §9.2; a product of 3.2 with blocks of different arities is the intersection of the preimages of its factors under the block projections p_j". The supplier contract for §9.2 says "products of factors of one arity". Recomputed on 𝔽₂³ split as 1 + 2 with A₁ = 0, A₂ the diagonal: {(0, a, a)} on both sides. |
| pass a C03, positive mass in the second Check of 8.2 | repaired | "In the dimension module of a finite-mass system of positive mass (6.2(b))". Mass 0 gives W = 0 and no dimension module (1 = dim ⊤ ≤ dim ⊥ = 0). |
| pass a N01, "there" after a section sign | repaired | Third Check of 2.1: "by axiom (L3) of LatticeSystemsWithRealScalingAndPlaces §3.1" and "in LatticeSystemsWithRealScalingAndPlaces §3.2(b)". Both are at the supplier's head. |
| pass a N02, forward pointers and §1.1 in the needs | repaired, one part rightly not applied | §1.1 is on the `*Needs:*` lines of 2.2, 2.3, 2.4, 3.2 and 6.2 and in the Dependencies sentences; the Checks of 1.3 and 4.4 and the remark of 4.2 say they look ahead. The Check of 5.1 points back to 2.1, an earlier section that 5.1 reaches through 2.4, so no clause is needed there. |
| pass b C02, the rank of `TauCeti.RankDegree` | repaired | "From Tau Ceti": "… and the strictly monotone modular rank with values in ℕ on a lattice of `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`), which carries no matrices and no relative images or preimages." At the pin the structure has `rank : L → ℕ`, `rank_strictMono` and `rank_sup_add_rank_inf`. |
| pass b N01, field names shared with LSABC26 | repaired | Conventions, "Sources": "two field names of `LabelledFormula`, those of its type of variables and of the finiteness of that type, are also field names of the formula structure of LSABC26." The source's structure has `Var`, `fintypeVar`, `Eqn`, `fintypeEqn`, `label`, `eqn`, `out`, `onto` (LSABC26, Definable.lean, lines 60–62 and 72–75); only the first two coincide. |

No repair changed a statement, a Lean declaration or a section id. The two automatic checks give the same result as before the repairs (below).

## C01 — In the route of 2.3(c) the step by (P2) is called the converse, and it is the direct implication

Part (c) of 2.3 states that t ∈ hom(A, B) if and only if tx lies in B for every x that lies in A. Its route (line 221) opens "The converse direction is (P2) at each σ" and then proves, from "Suppose t ∉ hom(A, B)", that some x lying in A has tx outside B. The argument by (P2) (from t ∈ hom(A, B) and x(σ) ∈ hom(Y_σ, A) to t·x(σ) ∈ hom(Y_σ, B)) is the implication from left to right, and the argument by compatible choice is the converse. A reader who takes the labels as written looks for a proof of the direct implication and finds two of the converse. Write "The direct implication is (P2) at each σ. For the converse, suppose t ∉ hom(A, B) …".

## C02 — The Summary's sentence on the converse of the bridge leaves open which calculus "it defines"

The third headline of the Summary (line 9) says that a finite-mass system of positive mass m, with the value rank/m, is a dimension module, "and it is isomorphic, by a rank-preserving isomorphism, to the system of points of the strict calculus it defines". The nearest calculus in the sentence is the dimension module with value rank/m, and for that one the isomorphism is not rank-preserving unless m = 1: for all subspaces of the powers of K² (m = 2), rank(W) = 2, while the system of points of the dimension module has rank val₀(⊤) = 1. Section 6.2(c) is exact: there M is the calculus of 5.3 with val = rank, whose system of points has rank val₀ = rank. Write "to the system of points of its strict calculus of 5.3 (with val = rank)".

## Supplier citations

All four suppliers are open pull requests earlier in the merge order; none is on main. Each cited section was read again at the supplier's current head (ContinuousRankLatticesAndFiltrations at 6bd1b315, ContinuousRankLatticesAndFiltrationsPartIII at 941929c3, LatticeSystemsWithRealScalingAndPlaces at 48696c9f, RealisationOfMatrixRankFunctionals at dda98bc5).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | (L3): A ∩ t⁻¹B and tA + B of lattices are lattices; (L2): o^ι is a lattice, so (P0) holds |
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | (a) rel(A, B) = ind(A) − ind(A ∩ B); (b) ind strictly increasing, ind(shift_s A) = ind A + s·card ι, so no ⊥ or ⊤ in arity one |
| 2.1 (third Check) | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axiom (iv), with (ii) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 2.1 | yes | yes | (b), (d), (e) for an isotone valuation |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 2.2 | yes | yes | (a) rd = rel + rel; (h) with the hypothesis that 4.1(d) restates |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 3.1 | yes | yes | rd a metric exactly when val is strictly increasing; (b) rel(a, b) ≤ 0 exactly when a ≤ b |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 4.1 | yes | yes | a metric lattice is real-valued exactly when its metric is complete; no bound on val assumed |
| 4.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | conditions (i)–(iv); neither ⊥ nor ⊤ required |
| 4.1 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) nonempty directed sets with val bounded above |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII 2.1 | yes | yes | (b) rel(a, b) = val(a ⊔ b) − val(b) |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartIII 2.1 | yes | yes | (d) the triangle inequality; (b) rel = 0 for a ≤ b |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | 0, ∩, +, images, preimages; W^ι as the preimage of 0 under the zero matrix |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | A ⊕ B, ∏_j A_j with A_j of one arity, U^ι: as 5.1 now says |
| 5.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), complete, strict, finite mass; δ complete in a strict complete measured system |
| 5.3 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | monotonicity and the triangle inequality of rel |
| 5.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity "in every measured system, with values in [0, ∞]" |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (d) a continuous rank lattice is a complete lattice |
| 6.2 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms are families of bounded-lattice maps commuting with images and preimages; no map of modules |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems; rel(tA, tB) ≤ rel(A, B) and the dual |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | through 5.3(a) |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | total rank card(ι)·mass; images and joins, preimages and meets |
| 6.2 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving morphisms; the Check on GL(V) with rank dim/dim V |
| 7.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes | (a): monotone, rank kept, W^ι to W^ι, the two inclusions, direct sums; 7.4(c) derives each |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.1 | yes | yes | lattice words |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.3 | yes | yes | for a lattice word, data (g; k; p) with every g_j ∈ Λ and [k; p] right-invertible |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | the generated family is a submodule system; normal form (a) with U_j ∈ 𝒰 ∪ {W}; the ℤ/4 Check |

Named in the Scope section only, with no supplier edge, and each present with the subject the README gives it: ContinuousRankLatticesAndFiltrations §§11.6 and 12.3, ContinuousRankLatticesAndFiltrationsPartIII §6.1 (monotone, val kept, ⊤ to ⊤: a reduction along the identity between dimension modules has all three by 7.4(a)), LatticeSystemsWithRealScalingAndPlaces Layer 12, VonNeumannAlgebras Layer 7, Equipments §§3.4 and 4.1, LogicAndDefinabilityInNumberTheory, the completed AlgebraicCodingTheory. DimensionModulesAndDefinableSubspacesPartII, named as the continuation, is a package on the board and is later in the merge order; nothing here consumes it.

Direction of supply, as the tool prints it:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Needs of the sections, as the tool prints it:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Every citation of another roadmap on a `*Needs:*` line or in a Dependencies paragraph repeats the roadmap's full name before each id, or carries a section sign; none is a list after a bare opener, and none is a shorthand.

## The adversarial pass

Test objects: T the trivial calculus; 2 the two-object calculus; F_n the field calculus of K^n with val = dim, F̄_n normalised; Z the ℤ/4 calculus; L the lattice calculus of a discrete valuation ring; Dy the dyadic calculus.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, witness | F_1, A = K·(1, 1), B = 0 | t = (1 −1): 0 + 1 = 1 + 0; t = (1 0): 1 + 0 = 1 + 0 | holds in every characteristic | none |
| 1.1, axioms and Checks | T over the zero ring; 2; L with A = π⁻¹O, t = (π), B = πO; dim² at A = K², t = (1 0); B in place of tA + B | T, 2: both sides of (P3), (P4) true, (P6) 0 = 0; L: tA + B = O = A ∩ t⁻¹B, 0 + 0 = 1 − 1; 1 + 1 against 4 + 0; 1 ∈ hom(0, 0) but (1) ∉ hom(K, 0) | hold; Checks discriminate | none |
| 1.1(d) | unit c; Z with c = 2 | ct ∈ hom iff t ∈ hom for a unit; 1A + 0 = ℤ/4, 2A + 0 = 2ℤ/4 | holds; unit needed | none |
| 1.2(a), (b) | triangle from (P6) at (A + B, 1, B + D); F_1 arity one, A = K, others 0; two lines crossed in K²; L | val(A + D) ≤ val(A + B) + val(B + D) − val B; 1 + 0 = 1 + 0; 0 + 0 ≤ 2 + 2; d(π^a O, π^b O) = −2·min(a, b) + a + b = abs(a − b) | hold | none |
| 1.3 | J = ∅; 2 | any object serves; a and b both serve; cutting keeps i_k since p_j·i_k is 0 or 1 | holds; not unique without strictness | none |
| 2.1(b) | the three uses of (P6) | val(jA + Y) = val A + val Y − val(A ∩ j⁻¹Y) ≥ val Y + val(tA + B) − val B ≥ val Y + val(eS + B) − val B = val S | holds | none |
| 2.1 Checks | F_n: cover iff pY = X (u = 1, D = X and D = pY); lattice systems | pY ⊆ X ⊆ pY; ind(tA + B) − ind B = rel(tA + B, B) = rel(A, A ∩ t⁻¹B) = ind A − ind(A ∩ t⁻¹B) | hold | none |
| 2.2 | a directed preorder; two incomparable points | both inclusions with atTop; atTop contains ∅, the roadmap's filter is {whole set} | holds | none |
| 2.3(b), (c), (d) | the recursion at a chain where a(σ) does or does not solve Q; t ∉ hom(A, B) on the cover of 2.1(a); null z_i through U ∩ e_i⁻¹A | P passes to one-cover extensions and holds at the solvable one in both cases; t·a ∈ hom(S, B) would give t = t·a·j ∈ hom(A, B); e_i ∈ hom(U ∩ e_i⁻¹A, A) | hold | C01 (a label of the route) |
| 2.4 | T, 2 (W = 0); zero ring; F_1 on W = K | 2: all points 0, (b), (d), (e) hold, (c) fails; one object per arity over the zero ring | holds; strictness needed for (c) | none |
| 3.1, 3.2 | 𝔽₂², arity ∅; L with pairs congruent mod π | 5 subspaces, 4 boxes; (1, 1) in, (1, 0) out; W^∅ has one submodule | hold | none |
| 3.3, 3.4 | Z with t = (1), (2); ⊤₁ through w(σ)Y_σ + ⊤₁ ≤ ⊤₁; ⊥₁ null; L | ℤ/4 against 2ℤ/4; points W and 0; kernel of (π) on O is 0, not a lattice | hold | none |
| 3.5 | Z, X = Y = ℤ/4, p = (2), t = q = (1) | (a) ℤ/4 on both sides; (b) 2ℤ/4 on both sides; sign free since qY = (−q)Y | holds | none |
| 4.1 | F_1 lines; L; Dy at levels 2n | rel(ℓ₁, ℓ₂) = 1, rel(ℓ₁, K²) = 0; rel(O, πO) = 1; 4·(4^n − 1)/3 ≤ (4^(n+1) − 1)/3, values (4^n − 1)/(3·4^n) → 1/3, not dyadic | holds; completeness needed in (e) | none |
| 4.2 | F_1: X = K², t = (1 0), C = K; X = K, C = 0; S = U = K, T = V = 0 | 1 = 1; 1 > 0 without the hypothesis; 1 + 0 against 0 + 0 without it | hold; hypotheses needed | none |
| 4.3 | s = ∅; F_2 with X = {x₁ − x₂ ∈ ℓ}, 2 ≺ 1 and the empty relation; the 2-cycle | 0 ≤ 0; 3 ≤ 2 + 1 and bound 4; rel(K, 0) = 1 > 0 on the cycle with (i), (ii) true | holds; well-foundedness needed; route uses 2.4(b), (d) only | none |
| 4.4, 4.5 | F_1: K × K against 0 × 0; J = ∅ | 2 = 1 + 1; meet ⊤, both sides 0 | hold | none |
| 4.6 | additivity of val ⊤ − val ⊥ from two instances of (P6); F_1 with A = K·(1, 1), t = (1 1); k = (1 −1), p = (1 0); t = (0); Z with t = (2); val = dim + 5·#ι | subtraction gives additivity on ι ⊔ κ; 1 = 1 + 0 or 0 + 1 by characteristic; 1 = 2 − 1; 1 against 0; 1/2 against 0; both sides of (P6) gain 5·#ι + 5·#κ | holds; right inverse needed in (e) | none |
| 5.1, 5.2 | T; L; axioms (i)–(iv) | D(ι) = {0}; no 0 among the lattices; (iii) telescopes, (iv) is (P6) with A ⊓ t⁻¹D = A ∩ t⁻¹D, rel(W^ι, 0) = #ι·m | hold | none |
| 5.3 | rank(W^(ι+1)) by projection and inclusion; rel ≡ 0; K[x] | rank(W^ι) + rank(W); not strict for W ≠ 0; mass ∞ | holds | none |
| 6.1 | each axiom dropped; c_ι = 0 or 1; zero ring; Li21 (1)–(4) | F_n fails (R4) for n ≥ 2, T fails (R4), Dy fails (R2) only, L fails (R1); val ⊥ = 1 and val ⊤ = 3 in arity two; 1 ≤ 0; rk(0) = 0, rk(1) = 1, rk(st) ≤ min, block-diagonal additive, block-triangular ≥, rk((2)) = 1/2 on Z, rk = matrix rank on F̄_n | holds | none |
| 6.2 and the Summary | mass 0; E = ℤ/4; V = K² with value rank/2 and with value rank | no dimension module on W = 0; values 0, 1/2, 1; rank of the points of ⊤: 1 for value rank/2, 2 for value rank, against rank(W) = 2 | 6.2 holds; the Summary's sentence is ambiguous | C02 |
| 7.1, 7.2 | reduction mod π; orthogonal complement; A = K, t = (π), B = 0 | t(A ∩ O^ι) ⊆ B ∩ O^κ; 1 ∈ hom(0, K) but not hom(K, 0) after the map; both distances 1 (0 against k; k against 0) | hold | none |
| 7.3, 7.4 | doubling; A ↦ πA; A ↦ A × K^ι (mass 1 to 2); reduction mod π | values kept, lowered by #ι, raised by #ι; φ(0·A) = 0 × K against 0, φ(A ∩ ker 1) = 0 × K against 0; 0 against k | hold; equal masses needed | none |
| 8.1, 8.2 | stacked matrix of w ∩ t⁻¹w′; k = (1 1), p = (1 0); k = 0; zero ring; F̄ of 𝔽₂² with U_a = ⟨(1, 0)⟩, U_b = ⟨(1, 1)⟩ | solve x, then x′ with z − tpx; determinant −1; a zero row is not onto over R ≠ 0; value {x₁ ∈ U_a : −x₁ ∈ U_b} = 0 | hold | none |
| 8.3, 8.4 | F_1; 𝔽₂²; Z; φ = A ↦ A × 𝔽₂^ι with U_a = U_b = 0 | every subspace is t⊤; exactly the A × A; 0, 2ℤ/4, ℤ/4; both sides 0 × 𝔽₂, and u = σ(s)(−σ(k)x, z) ∈ Z^V ⊆ φX | hold | none |
| 8.5 | ℚ·(1, 1/2) over ℤ; ℚ(√2); R = O; 0 in the submonoid | p = [[2, 1, 0], [1, 0, 1]] onto over ℤ, value ℚ·(2, 1); (1, √2) is not spanned by rational vectors; trivial cases | holds; localisation needed | none |

Declarations of `Suggested.lean`. The file has no `variable` or `include` line: every declaration carries its binders in its own signature, and the elaborated types the worker recorded show the same binders as the source for all 24.

| declaration | README | context | compared, with the instance tried | result |
|---|---|---|---|---|
| `matrixAct` | Conventions | `[Fintype ι]`, any module | body identical to the supplier's | agrees |
| `CalculusData` | 1.1 | `Object : Type → Type w`; operations take `[Fintype]` (a subsingleton, so the choice of instance does not matter) | data only | agrees |
| `CalculusData.IsSubmoduleCalculus` | 1.1 | finite arities; three fields make hom a submodule | (P0)–(P6) field by field; T over the zero ring satisfies all | agrees |
| `CalculusData.objDist` | 1.2 | `[DecidableEq ι]` for the matrix 1 | 2·val(1A + A′) − val A − val A′; two lines of K²: 2 | agrees |
| `CalculusData.IsComplete` | 1.2 | sequences, all finite arities | L complete (integer distances), Dy not | agrees |
| `CalculusData.IsStrict` | 2.1 | extends the axioms | 2 fails, F, Z, L hold | agrees |
| `CalculusData.IsRepresentation` | 2.4 | `W : Type v` | (c), (b), (d), (e); 2 on W = 0 fails `injective` only | agrees |
| `CalculusData.IsStrict.exists_isRepresentation` | 2.4 | `W : Type (max u w 1)` | existence form; T has W = 0 | agrees |
| `CalculusData.relValue` | Conventions | `[DecidableEq ι]` | val A − val(A ∩ 1⁻¹B); rel(O, πO) = 1 | agrees |
| `CalculusData.IsStrict.relValue_le_sum_of_wellFounded` | 4.3 | any representation; `WellFounded r` on the index type, `s : Finset J` | s = ∅ gives 0 ≤ 0; the 2-cycle is excluded | agrees |
| `CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject` | 3.4 | finite arity | 1 ∈ hom to or from every object; none in L, arity one | agrees |
| `CalculusData.IsDimensionModule` | 6.1 | all finite arities | (R1)–(R4); no instance over the zero ring (1 ≤ 0) | agrees |
| `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | 5.1–5.3, 6.2 | `[Finite ι]` on the axioms | identical, field by field, to the supplier's at its head | agrees |
| `systemCalculus` | 5.3 | keeps `hD`; real body | field system of K gives F_1; ⊤ is the preimage of 0 under the zero matrix | agrees |
| `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` | 6.2(a) | existence form | mass `rel Unit ⊤ ⊥ = 1`; rel and rank on the points given by relValue ≥ 0 and value ≥ 0 | agrees |
| `IsFiniteMassSystem.isDimensionModule_systemCalculus` | 6.2(b) | `rel Unit ⊤ ⊥ ≠ 0`; finiteness from the structure, so `toReal` has no junk value | value rank/m; ⊤ has value #ι by 5.3(a); W = 0 excluded | agrees |
| `LabelledFormula` | 8.1 | surjectivity over O | V, E, λ, k, p, [k; p] onto | agrees |
| `CalculusData.IsBox` | 3.2(b) | sides of arity `Unit` | coordinate inclusion ι × 1 and projection 1 × ι | agrees |
| `CalculusData.IsFormulaValue` | 8.2 | box and least objects by their properties | σ(p)((∏ U_λ(v)) ∩ ker σ(k)) as a relative image onto a least object | agrees |
| `CalculusData.IsDefinableSubspace` | 8.3 | inductive over finite arities | 𝒰, ⊥, ⊤, both operations | agrees |
| `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace` | 8.5 | `IsLocalization M R`; ⊥₁, ⊤₁ and 𝒰 among the U_a | formula over O along `algebraMap O R`; ⊤_ι is the box of the label of ⊤₁ with no equation | agrees |

Headline theorems of the README: the representation theorem (2.4), the codimension count (4.3), dimension modules and finite-mass systems of mass one (6.2(a), (b), (c)), clearing denominators (8.5). All are stated except 6.2(c), which the module docstring names together with the missing carrier, the module of points. Nothing is padding: the five theorems are the headlines, and each of the nineteen definitions occurs in the statement of one of them.

## Verified sound

- Declarations read: 24 of 24. Targets read: all 32 numbered sections with their routes, the Conventions and the Summary. Checks tested: every Check item was recomputed; all are true and each excludes a named wrong variant (the table above gives the values).
- Locators verified: every declaration name the README attributes to LSABC26 (about 190 names in eleven files) occurs in the file named for it. The attributions "this roadmap's" hold where they matter: the source's codimension count takes a map into a linear order (LSABC26, Continuity.lean, line 52); its clearing of denominators takes a fraction field and a rank module (Definable.lean, line 208); its maps of valued modules extend reductions and commute with relative preimages (Hom.lean, line 163), which 7.3(a) shows to be the README's exact maps. Li21, Definition 2.2, has the four conditions the Check of 6.1 verifies (Li21 line 142).
- Sibling citations checked: 29 (table above), each at the supplier's current head. Pinned Mathlib: the 27 names that "From Mathlib" gives with a file exist in the files named; `Matrix.mulVec_surjective_iff_exists_right_inverse` has the hypotheses the Conventions give. Pinned Tau Ceti: `TauCeti.RankDegree` is as described.
- Ownership: no roadmap on main and no open pull request states submodule calculi, the module of points, dimension modules or labelled formulas; the four restated definitions carry this roadmap's namespace, so no fully qualified name is declared twice.
- Wording. Eight passages compared. The closest is the third sentence of the Summary (the two models, and that lattices have no zero) beside LSABC26, Premodule.lean, lines 51–53: the same three facts in the same order, longest shared run four words, sentences built differently. The Check "the order matters" of 4.3 uses the shape of the example in the source's docstring (Continuity.lean, lines 47–49) with its own data and computed values. The definitions of covers, lax maps, reductions and formulas are fixed by the mathematics.
- Arrangement. Layer 1 ↔ Premodule.lean, Layer 2 ↔ Points.lean, Layer 7 ↔ Hom.lean, Layer 8 ↔ Definable.lean; Layers 3, 4 and 6 each draw on several files, Layer 5 and 6.2 have no counterpart, and the source reads Hom and Definable before Continuity and Dimension where the roadmap has Layer 4 before Layers 7 and 8. The roadmap's order is forced by its needs lines: 2.1 needs 1.1 and 1.3, 3.1 needs 2.4, 4.1 needs 3.1, 7.2 needs 4.1, 8.2 needs 4.6.
- Policy: no pull-request number or process word in the README or the docstrings, `theorem` throughout, no `set_option`, no sorry'd data, no algorithm, every section has a locator or the words "this roadmap's"; the package adds no supplier section and the change touches only the package folder.

## Not verifiable

- That `Suggested.lean` elaborates: no Lean was run in this pass; the elaborated types the worker recorded were compared instead.
- Whether the release of Alpöge et al. states submodule calculi or rank modules under other names: the files of that release that the worker holds contain none of these names, and the whole release was not read.
- The venue of Li21 at the publisher: taken from the manifest; the arXiv version was read.

## Source issues

- none

## For the human reviewers

- Scope: the four headline theorems and the central notions have LSABC26 as their only source, the repository lsernau/abc-lean (2026, unrefereed Lean code); decision 1 names the repository of the release it rewrites. Li21 is a comparison only.
- Own statements: Layer 5, 6.2, 7.4(c), 8.3(b) and the generalisations marked "this roadmap's" (1.1(d), 3.4(a), 4.1(e), 4.3, 4.6(a), 8.4(a), 8.5) have no source; the pull request's author matches no author or owner of the cited works.
- Licence: `CalculusData`, `CalculusData.IsStrict` and `LabelledFormula` follow the structures of lsernau/abc-lean (Premodule.lean, Definable.lean) field for field under other names; that repository's README states Apache-2.0, copyright Anthropic PBC; its licence file was not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "524a24ac6ec14c7843cf62fd208a33818c47ab9c", "job": "RT-DimensionModulesAndDefinableSubspaces~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
