<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7785531097 -->
Review (claude) of a49e80b

Verdict: accepted

**Source independence:** 16 passages compared with 10 sources (BEH09, JS12, JOY15, BBDJS15, TV07, REI05, PAD23, DL01, GRO19, MSY25), none shared beyond formulas, standard names and definitions that can be written in one way (the closest is the definition of a principal ℤ/2-bundle in 3.1, a dozen words of standard terms from BBDJS15 Definition 2.9); largest share KS08, 40 of 355 locators; contents compared with KS08 (its chapters 3–6 against 10.1–10.4, one layer of twelve): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the finding, the small correction and the format note of the thirteenth round are all repaired, and the repaired passages survive recomputation. The fifteen sampled sections were read against their sources and recomputed, and no stated result or sentence was found false. There is one small correction (a theorem number in a Check of 10.2) and no format note; it does not block.

## C01 — The Check of 10.2 on `x^k` cites DL01 Theorem 3.5.2 for the Euler characteristic of the Milnor fibre, which is Theorem 3.5.5

The last Check of 10.2 (line 1903) says that `S_(f,0) = [μ_k]` has the Euler characteristic k of the topological Milnor fibre and cites "DL01 Theorem 3.5.2". A reader who opens that theorem (p. 12; DL01 lines 517–519) finds a statement about the Lefschetz numbers of the powers of the monodromy, `Λ(M^n_x) = χ(X_(n,1,x))` for n ≥ 1, in which neither `S_(f,x)` nor the Euler characteristic of the Milnor fibre occurs. The comparison of `S_(f,x)` with the Milnor fibre is Theorem 3.5.5 (p. 13; DL01 lines 557–559), an equality of Hodge characteristics, of which the equality of Euler characteristics is a consequence.

Cite "DL01 Theorem 3.5.5, p. 13" in that Check, and add it to the opening list of 10.2 and to the plan's entry. The value itself is right: I recomputed `S_(x^k,0) = [μ_k]` from the zeta function (table).

## Verified sound

**The thirteenth round's remarks, one by one.**

- F01 (6.1, the comparison with the integral ring), repaired: "K(St/K) is K(Var/K)[[GL_d]⁻¹ : d ≥ 1] ⊗_ℤ ℚ, and [X] = [G]·[X/G] for a special group G acting on X (BRI12 Lemma 3.9 and (5), p. 12, stated over ℂ with ℤ-coefficients, tensored with ℚ)". The Check now reads "[R] is the image of the class of MotivesAndAlgebraicCycles §4.20", and a new Check records why the tensor product is needed. Recomputed (table). The plan carries the tensored statement in both places and no old wording.
- C01 (4.4, TV07 locator), repaired: "TV07 Definition 3.28 and Corollary 3.29, p. 60, = Corollary 0.4, p. 7" in the opening list and "(TV07 Corollary 0.4, cited)" in the bullet on the stack. Read at TV07 lines 266–267: Corollary 0.4 is the statement on the derived stack, locally geometric and locally of finite presentation, and names Corollary 3.29 as its body.
- N01 (9.2, the sign of `t_j`), repaired: "Let t_j ∈ H_(2j)(B𝔾_m) be the class with ⟨c₁(L)^j, t_j⟩ = 1, for L the weight-one line bundle above", with the new Check "The sign of t_j". Recomputed (table).
- The repaired patterns elsewhere. A rational group equated with an integral one: 0.1 (`CF` over ℚ, `CF_ℤ` named separately and used by 0.2 and 1.1 only for integer-valued functions), 6.2–6.4 and the quotient-stack sentence of 10.4 are consistent. A corollary cited for the truncation where the derived stack is meant: 4.1 cites Theorem 0.2 for `M_T` itself. A class fixed only up to sign by a geometric description: the Chern classes of 4.5 and the descendents of 11.3 are fixed by the Conventions (the sign `(−1)^(k+1)`) and by the Check on `c₁` of the universal line bundle.

**Dependency check** (output):

    candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 154 edges, 0 problem(s)

No UPWARD or CYCLE line. No open pull request changes this roadmap or drops an id it cites, and no id it cites is defined only by an open revision. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13, MixedHodgeModulesAndIrregularHodgeTheory Layer 1 at §1.5, EtaleHomotopyTypes Layer 5 at §5.3b. EtaleHomotopyTypes §5.3a, read in full, is stated for smooth surjections of smooth quasi-projective varieties only, so the planned §5.4 (complex schemes locally of finite type, which 4.5 needs for `U ×_𝔛 Spec A′_n → Spec A′_n` and for étale covers of affine schemes) is not stated there.

**Counts and form.** 12 layers, 39 sections, 39 sources, all recorded as certified in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number, pull-request number, HTML comment or algorithm in the README. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2. Each is stated in the overview with the hypotheses of its section; 2.1 is recomputed below, the other three carry computed rows in the thirteenth round's table and no repair touched them.

**Sampled locators, read at the text this round** (15 sections).

- 0.2: BEH09 §1.2 with (3) (p. 8: the isomorphism `Eu`, étale compatibility, the Nash blow-up formula); JS12 Definition 4.1 (p. 36: Kennedy's algebraic definition over every algebraically closed field of characteristic 0).
- 2.1: JOY15 conventions (p. 6: characteristic ≠ 2, locally of finite type), Theorem 2.1 with (2.1)–(2.9) (pp. 7–9). Part (a) asserts the splitting for schemes over every such K, as the README reports; the README's counterexample in characteristic p is correct (Source issues).
- 3.1: BBDJS15 §§2.1–2.2 (pp. 6–10), Definition 2.9 (p. 10: the bundle, `L_P` characterised by the pushforward, the twist, perversity, the two canonical isomorphisms).
- 4.1: TV07 Definition 2.4 (pp. 17–18), Definition 2.7 (p. 21), Theorem 0.2 (pp. 6–7: finite type gives locally geometric and locally of finite presentation), Corollary 0.5 (p. 7).
- 4.3: REI05 p. 2 (the space, stability, free action, Definition 1.1, smoothness, irreducibility and the dimension `nd + (m − 1)d²`, the quiver reading), Lemma 1.2 (pp. 2–3) and the remark on left ideals (p. 3); PT24C3 §2.10 with Definition 2.6 (p. 19); PAD23 §2.3 (p. 14).
- 4.4: TV07 Corollaries 0.4 and 0.5 (p. 7), as repaired.
- 4.5: DAV24 §2.3 with Definition 2.3 and §2.3.2 (pp. 14–15); DM20 Assumption 2.14 (p. 19), Propositions 2.16 and 2.17 (pp. 21–22); GRO19 Definition 4.8 (p. 15: isomorphisms in positive degrees, a monomorphism in degree 0); JOY21 Definition 2.2 (p. 29).
- 6.1: JS12 Definition 2.5 (p. 18), Definition 2.10 with (2.9) and Theorem 2.11 (pp. 20–21), Definition 2.13 and Proposition 2.14 (p. 21), Definitions 2.15–2.16 (pp. 22–23), Proposition 2.17 (p. 23); JOY07B Definition 3.1 (p. 8), Definition 3.4 (p. 10), Definition 5.13 (p. 33), Definitions 6.7–6.8 (pp. 44–45), by their places; BRI12 as the last repair verified it.
- 6.2: the thirteenth round read BRI12 §§3.5–4.2 and JOY07A at these locators; the two Checks are recomputed below.
- 7.2: PAD23 §1.13 (p. 12: `p` proper, `q` an affine bundle, `D^b`, `Perf`, `D_sg`), §2.1 (p. 13: the standing assumption that 0 is the only critical value), §2.10 (p. 20), §2.12 with Theorem 2.13 (p. 24), §2.13 (pp. 24–25), §3.1 with Definition 3.1 (pp. 28–29).
- 8.1, 8.2: sampled and read in the thirteenth round at the same locators (DHSMB, DM20, DHSM, PTK3); this round I recomputed the Checks on the Jordan quiver, on `ℂ[x, y]`-modules and on the two-loop quiver (table).
- 9.2: the repair's locators (BLM24 Theorem 4.3 (2), p. 44; JOY21 (2.2)–(2.3), pp. 29–30) as the repair report quotes them; the convention is recomputed below.
- 10.2: DL01 p. 6 (good actions, the three relations, the localisation), Definition 3.2.1 (p. 9), Theorem 3.3.1 (p. 10), Theorem 3.5.2 and Definition 3.5.3 (p. 12), Notation 3.5.4 and Theorem 3.5.5 (p. 13): C01.
- 11.2: MSY25 §0.3.3 (p. 6: the Fitting support, properness for `ℙ²`), §5.3.1 (p. 48).

**Adversarial table** (values computed by me this round; the rows of the thirteenth round stand for the sections no repair touched).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 6.1 comparison, repaired | 2 on each side; `[BGL₂]` | E-polynomial of `[GL₂]` is `q(q − 1)²(q + 1)`, `q = uv`, nonzero in `𝔽₂[u, v]`; after `⊗ ℚ`, `½[BGL₂] = 1/(2𝕃(𝕃 − 1)²(𝕃 + 1))` | integral ring is no ℚ-algebra; tensored statement consistent | none |
| 6.1 relations against BRI12 Definition 3.6 | cutting from (a) and (b) | `S ⊔ (R ∖ S) → R` is a geometric bijection | the README's three relations generate the same subspace | none |
| 6.1 `Π^vi_n` on `BGL₂` | `μ_n` on `T`, `Δ`, `T ∖ Δ` | `μ₂`: 1, 0, 1; `μ₁`: 0, 1, −1; `Π₂ = ½[BT]`, `Π₁ = [BGL₂] − ½[BT]` | sum `[BGL₂]` | none |
| 6.1 `χ^na` | `pt`, `𝔾_m × B𝔾_m` | 1 and `χ(𝔾_m) = 0`, equal classes in `K(St/K)` | does not descend | none |
| 6.2 | `δ₁ * δ₁`; quiver `1 → 2` | flags in a rank-2 bundle, `[ℙ¹] = 1 + 𝕃`; `Ext¹(S₁, S₂) = K`, `[𝔸¹/𝔾_m²]` against `[pt/𝔾_m²]` | subobject first | none |
| 9.2 `t_j`, repaired | `L ↦ O(1)`, `O(−1)`; `vect_ℂ` | `⟨h^j, [ℂP^j]⟩ = 1`, `(−1)^j`; Ψ on `B𝔾_m × {[ℂ]}` is the identity, `Du = t₁`, `⟨c₁(𝒰), Du⟩ = 1` | pinned | none |
| 9.2 creation axiom | `Y(u, z)1` | `χ(α, 0) = 0`, `c₀` only: `Σ_j z^j Ψ_*(t_j ⊠ u) = e^(zD)u` | agrees with 9.1 | none |
| 9.2 dual of Ext | `BGL₁ × BGL₁`, `v ∈ H₂` | `(u ⊠ v) ∩ (h₁ − h₂) = −[pt]`; `c₁ = ±2(h₁ − h₂)` | opposite signs | none |
| 9.1 | `k[x]`, `D(xⁿ) = x^(n+1)` | `D(x²) − x·Dx = 0`, `Dx·x = x³` | covariance fails, other axioms hold | none |
| 4.4 repaired | TV07 Cor. 0.4, 0.5 | 0.4: derived stack, locally geometric and of finite presentation; 0.5: truncation, locally geometric | 0.4 supports the bullet | none |
| 4.4 rigidification | zero object in a family over a DVR | `E` torsion, `C = RHom(E, E)` torsion with `H⁰ ≠ 0`, so `H^(−1)(C ⊗ k) = Ext^(−1)(E₀, E₀) ≠ 0` | nonzero fibres are open and closed among gluable complexes | none |
| 4.4 | curve, `E = F = O` | `χ = 1 − g` | ok | none |
| 4.1 | `T = k`; `T = k[x]` | fibres in degree 0 give vector bundles, `⊔ BGL_n`; `k[x]` perfect over itself, of infinite rank over k | ok | none |
| 4.3 nonemptiness | `(m, n, d)`: `(·, ·, 0)`, `(1, 0, 1)`, `(0, 1, 2)`, `(0, n, d ≤ n)`, `(≥1, ≥1, d)` | point; empty; empty (formula −2); `Gr`, `d(n − d)`; Jordan block with cyclic vector | the stated criterion | none |
| 4.5 | `BG`; `pt → B𝔾_m`; `[𝔸¹/𝔾_m]` | `H^BM_n = H^(−n − 2 dim G)`; `[ℙ^(M−1)] ↦ [ℂ^M ∖ 0]`, `H^BM_k(ℂ^M ∖ 0) ≠ 0` only for `k = 2M, 1`; `ℚ[−2j] = ℚ[1][−2j − 1]` | ok | none |
| 4.5 codimension | rank < r in `Hom(ℂ^M, ℂ^r)` | `M − r + 1` | ok | none |
| 0.2 | smooth; node; cusp | `[P]`, 1; 1 + 1; divisor `2[0]` in `𝔸¹`, degree 2 | ok | none |
| 2.1 (headline) | `K[x]/(x²)`; `𝔸¹` in char p | `d(a + bx + cx² + ex³) ≡ (b + 2cx)dx`; `x^p ∈ ker d`, `S⁰ = 0` | `K ⊕ K·x³`; no splitting | none |
| 2.2 | `K[x, y]/(x, y)²` | `(dim U − 2) + 3 > dim U` generators | no chart | none |
| 2.5 | `Ψ(x, y) = (2x, y/2)`; `x³/3 − x` | graph of `d(u³/24)`; `f + 2/3 = (x − 1)²(x + 2)/3` | ok | none |
| 3.1 | `ℂ^×`, `z ↦ z²` | `H⁰(ℂ^×, L_Q) = 0`, `H⁰(ℂ^×, ℚ) = ℚ` | twist not trivial | none |
| 7.2 | `L_1 * L_(−1)`; `W = x³/3 − x` | `𝔤/𝔟` has weight `t₂t₁⁻¹`, so `(𝔤/𝔟)^∨ ↦ O(−2)`, `RΓ = ℂ[−1]`; critical values ∓2/3, zero fibre `{0, ±√3}` smooth, `W(x) + W(y)` has nodes at `(±1, ∓1)` | ok | none |
| 7.2 pushforward | coinduction `a_*pr^*` | right adjoint of the exact forgetful functor; `p̃∘a = a′∘(id × p̃)`, flat base change | acyclic resolution | none |
| 8.2 | Jordan quiver, `W = x³/3 − x`, `x³/3`; `ℂ[x, y]`; `cl(i, j) = i + 2j` | `ℚ_(1) ⊕ ℚ_(−1)`; rank 2 at 0; `χ(O_p, O_p) = 1 − 2 + 1`; `cl⁻¹(2) = {(2,0), (0,1)}` | ok | none |
| 10.2 | `x²`; `x^k` | `n = 2m`: `[μ₂]𝕃^m·𝕃^(−2m)`, `Z = [μ₂]·s/(1 − s)`, `s = 𝕃⁻¹T²`, limit `−[μ₂]`; `[μ_k]` | `S = [μ₂]`, `[μ_k]` | C01 (locator only) |
| 11.2 | `O_C^⊕2`; lines | `Fitt₀ = (f²) = Ann²`; `χ(O_L(k)) = k + 1` | ok | none |

**Library declarations opened at the pin.** Tau Ceti: `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (an instance, `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`); `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`: `f` proper, the target locally Noetherian, the module of finite presentation, as the contract says); `AlgebraicGeometry.Scheme.Modules.fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`); `TauCeti.fittingIdeal` (`TauCeti/RingTheory/FittingIdeal/Basic.lean`); `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`); `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`); `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`). Mathlib: `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`). All exist under the names the README gives.

**Supplier citations of the sections the last repair changed** (4.4, 6.1, 9.2), resolved on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | SchemeAndStackFoundations §1.19 | yes | yes, heading (representable morphisms, algebraic stacks) | — |
| 4.4 | SchemeAndStackFoundations §2.18 | yes | yes, heading (derived categories of quasi-coherent complexes) | — |
| 4.4 | SchemeKTheoryOperations §1.3 | yes | yes, heading (perfect objects and derived operations) | — |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | yes | yes, read: a closed subgroup of inertia, flat and finitely presented, on a stack locally of finite presentation | the hypotheses 4.4 verifies for the scalars |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3 | yes | yes, heading (Picard stack carriers) | — |
| 4.4 | ComplexComparisonPartII §C3.2c | yes | yes, heading (algebraicity of the coherent-sheaf stack) | — |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes, read: `K₀Var k` over any field, `𝕃 = [𝔸¹]` | — |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings (stacks to quotient stacks) | — |
| 6.1 | ReductiveGroups §7.1 | yes | yes, heading (Borel subgroups and maximal tori) | — |
| 6.1 | GroupSchemesOverABase §3.5 | yes | yes, read: centralisers, normalisers and their quotient for subgroups of multiplicative type | — |
| 9.2 | CharacteristicClasses C3.2 | yes | yes, heading (Stiefel–Whitney and Chern classes) | — |

The citations of the other sections were resolved in the thirteenth round against the same main; the automatic resolver again finds none missing, and the dependency check above confirms the direction.

**Duplication.** No new object entered the design in this repair. The thirteenth round's search by object (the Behrend function, d-critical loci, Segre classes of cones, good moduli spaces, Betti descent) stands; this round I re-read EtaleHomotopyTypes §§5.2–5.3b for the one neighbouring statement.

Overlap check: read WeakStabilityConditions, BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory (their scope as read in the thirteenth round, with no change to this roadmap's ownership since); tilts at a torsion pair and slicings are owned by BridgelandStability and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source's chapter. KS08 has the largest share of the locators and is confined to Layer 10, whose order (10.1 before 10.2–10.4, 10.4 last) the Needs lines force.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 (§1.6 for analytic spaces); `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3.

Downstream use: Joyce's vertex algebra of a smooth projective X (9.2; first consumer line, Virasoro constraints), 7 clauses: `M_X`, Σ, ρ → 4.4; components and class D → 4.5; homology and Chern classes → 4.5 with CharacteristicClasses C3.2; graded vertex algebra → 9.1; the form χ → 4.4 (rank of Ext); the complex `E• = Ext^∨` → 4.4 with 9.2; `Y`, the vacuum and `e^(zD)` with `t_j` fixed by its pairing with `c₁(L)^j` → 9.2.

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses: category and `W^min_E` → 10.1; `MF(E)` → 10.2; orientation data and `Q_E` → 10.3; motivic functions, integral, `D̄^μ` and `C_(V,Log)` → 10.4; `Mot^coh` → MotivesAndAlgebraicCycles §§1.7, 2.3; quantum torus → `TauCeti.twistedMonoidAlgebra` with ScatteringDiagrams §4.3; stability structure and phases → BridgelandStability §§0.1, 3.1.

Source independence: 16 passages compared with 10 sources (BEH09, JS12, JOY15, BBDJS15, TV07, REI05, PAD23, DL01, GRO19, MSY25), none shared beyond formulas, standard names and definitions that can be written in one way (the closest is the definition of a principal ℤ/2-bundle in 3.1, a dozen words of standard terms from BBDJS15 Definition 2.9); largest share KS08, 40 of 355 locators; contents compared with KS08 (its chapters 3–6 against 10.1–10.4, one layer of twelve): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them.
- 5.4 and the sections outside this round's sample were not reread in full: I relied on the thirteenth round's computed rows for them, and on its reading of DHSMB, DM20, DHSM and PTK3 for the statements of 8.1 and 8.2.
- The claim of 4.5 that the proof of DM20 Propositions 2.16–2.17 applies to every perverse sheaf: I read the statements and their place, not the proof line by line, and rely on the recomputed Check on `[𝔸¹/𝔾_m]`.
- The comparison of 6.1 is cited from BRI12, which works over ℂ; the README says so, and I did not check the proof over another algebraically closed field of characteristic 0.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads, not by reading each folder.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a) with the paragraph after (c), pp. 8–9: the source says the sheaf splits as constants plus the kernel to the reduced structure sheaf for schemes over any field of characteristic not 2; it should require characteristic 0, since the p-th power of a coordinate is a further section in characteristic p; affects a stated result.
- **Misprint** in DHSMB at §3.5.2, item (2), p. 17: the source says the Serre relation with exponent 1 − a_(m,n) is set for all n when a_(m,m) = 2; it should exclude n = m, where the exponent is −1; affects nothing.
- **Gap** in JOY21 at (2.2)–(2.3), pp. 29–30: the source says the generators of the homology of the classifying stack are the classes of projective spaces; it should say how the weight-one line bundle of Assumption 4.4 (f) pairs with them; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (the README's references), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are cited in their arXiv versions with no journal reference in the README; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a49e80b0f08a4ee20b55d0b01f3a476db532cf25", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~14", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
