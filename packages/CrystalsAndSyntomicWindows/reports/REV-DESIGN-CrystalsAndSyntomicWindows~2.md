<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48147#issuecomment-8137387654 -->
Review (claude) of 133725b

Verdict: accepted

**Source independence:** 5 passages compared this round with 3 sources (Milne's set-up, Theorem 5.1 and Lemma 5.3; the class of ASSpec.lean; the manuscript's p. 69), none shared, and the repair added no passage taken from a source; for the rest the first round's 15 passages stand; largest share OAI26lib, 40 of 43 locators; contents compared with OAI26lib by its folders only, no full listing being readable: independent.

**Research link:** The sequence is the step at the characteristic of the formal proof (OpenAI 2026, formal library and preprint) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`; its nearest published form is Milne 2006, III.5. Rests on the README and on MilneADT III, Theorem 5.1, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the sequence, `pc`, `ṽ`, the windows and the test rings, which only the OpenAI formal library states (ASSpec.lean read). Field: arithmetic geometry. Refereed neighbour: Milne, Arithmetic Duality Theorems (Academic Press 1986; read in the 2006 edition). No cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first round are repaired, the repaired passages hold on the instances I recomputed, and I found no false statement, missing hypothesis or unsound dependency in the sections reviewed in full this round. There are two small corrections (the route of the box algebra rebuilds a standard-monomial basis that the pinned Tau Ceti already proves, and two of the new clause-level needs lines omit an item their text uses) and two format notes; none blocks.

## Earlier findings, one by one

- **F01 (the Check of 3.7 named the wrong group for Milne's sequence): repaired.** The Check now reads that the vector part "is Milne's (MilneADT, III, Theorem 5.1), up to the sign of the last map, for his `N` equal to `ker F_{A^∨}`, the Frobenius kernel of the dual", and says why `N = ker V` fails. I read the theorem again (MilneADT lines 9579–9605, printed p. 267): `N` finite flat of height one, the sequence `0 → N^D → ω_N → ω_N^(p) → 0`, last map the map induced by Verschiebung minus the relative Frobenius of the vector group. With `N = ker F_{A^∨}`: `N^D = ker((F_{A^∨})^∨) = ker V_A` by AbelianSchemesAndArithmeticModuli §A3.5 (which states that the dual isogeny has kernel the Cartier dual, read on main) and the adjunction of `V` with the Frobenius of the dual (clause 5(b) of the filed text of AbelianDualityAndLifting, read). The map `pc` is Frobenius minus the linear map, so the sign is opposite to Milne's, as the Check says.
- **F02 (a sentence said the steps of 3.4 follow the order of the formal library): repaired.** The sentence is now "The steps of the route; the box algebra, which (d) and (f) use, is 1.5, and the letter (c) is not used in this section." I searched the README for the same pattern ("order of", "follows", "as the formal library"): the remaining hits speak of the generality of a statement ("stated for every natural number `p`, as the formal library has them") or of a proof route (the T2 routes), not of the organisation.
- **C01 (page of `FV = VF = p`): repaired**, in 3.4 and in the manifest ("Section 13.3.1, p. 69"); the running head 69 is at OAI26TCD line 3409 and the relation at line 3441.
- **C02 (one needs line per section): repaired.** 1.1, 1.2, 2.3 and 3.4 carry a needs line after each clause; I read all 35 against their clauses (two omissions, C02 below).
- **N01, N03, N04: repaired** (no "filed" or "new" left in the text; the order bound of 1.1(j) is in the Conventions bullet on the prime; 3.7(c) names `TauCeti.IsStrictlyHenselianLocalRing`).
- **N02 (needs lines name the family's four suppliers without section ids): settled as not actionable.** The reason given holds: those four roadmaps have no README on main, at an open head or on the board (I looked: each is a board target with a filed text and a triage only), so a signed id on a needs line cannot resolve today.

## C01 — The route of 1.5 rebuilds a basis theorem that the pinned Tau Ceti has, and 1.5 does not cite it

An implementer who follows 1.5 as written ("independence through an `R`-linear normal form on `R[x]` … its compatibility with every rewriting being checked on overlapping rewrites", needs "Mathlib `MvPolynomial`, `Module.Basis`, `Ideal.Quotient`") proves again, for this one ideal, what the library states in general. Tau Ceti at the pin has `MonomialOrder.IsGroebnerBasis.basisQuotient` (RingTheory/MvPolynomial/Groebner/NormalForm.lean): over any commutative ring, for a Gröbner basis whose nonzero members have unit leading coefficients, the standard monomials are a basis of the quotient; and Buchberger's criterion `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero` (Groebner/Buchberger.lean) under the same unit hypothesis. The box algebra is an instance: for a degree-compatible order the leading term of `g_i = x_i^p − Σ_j a_ij x_j` is `x_i^p` with coefficient `1` (this is where `p > 1` enters); with `L_i = Σ_j a_ij x_j`, the S-polynomial of `g_i`, `g_j` is `x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j`, whose two products have distinct leading monomials (`x_k x_i^p` against `x_k x_j^p`), so it has remainder `0`; the standard monomials are those divisible by no `x_i^p`, the box monomials. For `|I| = 0` this gives the basis `{1}` and for `|I| = 1`, `p = 2` the basis `1, x`, as the Checks of 1.5 have it.

The statement of 1.5 is not in the library and stays a target. The smallest change: name the two declarations in the route and on the needs line of 1.5 (and in the list for Tau Ceti of the supplier contracts), and say "1.5 uses Mathlib and Tau Ceti" in the Dependencies of Layer 1. The comparison paragraph, which names only `TauCeti.AlphaP.powerBasis`, would then also be complete.

## C02 — Two clause-level needs lines omit an item the clause uses

The needs lines after each clause are what lets a clause be taken up alone, so an item missing there sends an implementer to the clause without its input. In 2.3(g) the tangent sequence `0 → Rⁿ → Tan_s E → Tan_s A → 0` and the coordinates are statements about a vector extension `U` with `q` and `i`, the notion of AbelianDualityAndLiftingPartII (its vector extensions with coordinates); the needs line of 2.3(g) names AbelianDualityAndLifting and NeronModelsAndHeights only, and the Dependencies sentence for 2.3(g) likewise. In 3.4(g), "by the degree of AbelianDualityAndLifting §3.5(c), `q∘ṽ•` has kernel of order `pⁿ`" applies 3.4(b), which asks for a homomorphism of fibres "that is an isogeny as a homomorphism of groups over `K`"; that `V` on fibres is the Verschiebung `C → B` of groups over `K` is 2.3(c), which is not on the needs line of 3.4(g) (and no other clause of this roadmap uses 2.3(c)). Add "AbelianDualityAndLiftingPartII (vector extensions with coordinates)" to 2.3(g), with `§1.2(b)` in the Dependencies sentence, and "2.3(c)" to 3.4(g). The section-level edges do not change: 2.3 already depends on that roadmap and 3.4 on 2.3.

## N01 — Two sections used by the last Check of 3.7 are not in the supplier contracts

The Check cites AbelianDualityAndLifting §3.5(b) and AbelianSchemesAndArithmeticModuli §A3.5; the lists "From TauCetiRoadmap.AbelianDualityAndLifting" and "From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli" and the "Cited and not restated" list stop at §§3.5(a), 3.5(c) and §§A0.3, A4.2. One clause each, marked as used by that Check only, would do.

## N02 — The Summary's window rule is worded with a hypothesis at one `n`, the section's with a support

The Summary says "for `b ∈ GW` whose coefficients modulo `pⁿ` vanish outside `|i| ≤ c·n`"; 1.1(k)(iii) says "`b ∈ GW` with support `c`", which by 1.1(j) is that condition for every `n`. The proof uses it at the one `n` only, so both are true; the same wording in both places would spare a reader the comparison.

## Questions for the author

- The acceptance-test bullet of the Conventions plans a Lean statement of "`GW` with `σ`, `δ` and `δσ = pσδ`". The derivation `δ` is constructed by 1.6, which is a target; is the intended Lean statement the identity for every derivation of `GW` that restricts to `T d/dT` on `ℤ[T, T⁻¹]` (statable with no constructed data, and true by the uniqueness of 1.6)? I could not test it: this lane does not elaborate.
- Still open from the first round: 1.2(i) and 1.2(j) rest on Jouanolou's device as the addition that TransferToTheTorus plans for SchemeAndStackFoundations §4.1 (its filed Addition (4), which I read: an affine bundle over a scheme with an ample line bundle). That roadmap has no design yet. The citation is the filed one and is carried; I ask only whether the package stage should expect that text to exist by then.

## Adversarial pass

Values computed by me this round. "none" in the last column means no change is asked.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.7 Check (Milne), repaired | ordinary and supersingular elliptic curve; `g = 0` | ordinary: `N = ker F_{A^∨}` a form of `μ_p`, height one, `ω_N` of rank 1, `N^D = ker V` étale of order `p`; sequence `0 → ker V → 𝔾_a → 𝔾_a → 0`, Milne's map `(V-part) − Frob`, here `t ↦ t^p − mt`: opposite sign. Supersingular: `N = α_p = N^D`, `m = 0`. `g = 0`: `N` trivial, excluded by "for `g ≥ 1`" | holds | none |
| 3.7 Check, wrong variant `N = ker V` | ordinary curve | `ker V` étale, `ω_N = 0`, middle term here `𝔾_a` of rank 1 | excluded, as the Check says | none |
| 3.7 rigidity and (b) | `D = V_E − E(V)` on the vector kernel | `0 − V(u_V)`; `f(z + v) = f(z) + λ(v)` with `λ = −u_V`, `f(0) = 0`; `h(z, z′) = f(z + z′) − f(z) − f(z′)` invariant under vectors, `h(z, 0) = 0` | `u_V = 0`, `V_E = E(V)` | none |
| 3.7 field fibres | two writings `z = ṽ(y) + v = ṽ(y′) + v′` | `V(y − y′) = 0`, so `y − y′ ∈ N` and `v′ − v` has coordinates `w(y − y′)`; `λ·w = 0` makes the rule well defined | independence of the `w_i` holds | none |
| 3.7 (c) dimensions | `g`, `2g`, `g`; `g = 0` | `g + g = 2g`; for `g = 0` all three groups are `S` | hypothesis of 3.4(a) met | none |
| 3.4 headline over `𝔽_p` | `R = 𝔽_p`, `t = s` | `\|E(s)\| = pⁿ\|A(s)\|`, `\|ker pc\| = \|A(t)\| = \|A(s)\|`, image of `pc` has `pⁿ` elements | `pc` onto although `𝔽_p` is not strictly henselian; consistent with (1)–(3) | none |
| 3.4 headline against its source | ASSpec.lean, the four fields | `Fact p.Prime`, `(p : R) = 0`, `t = fro∘s`; injective; exact; onto under `StrictHenselian R`; totality over local rings `S` (OAI26lib lines 22–47) | (1)–(4) are the four fields | none |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²`, `g = (id, 0)`; `0 → 𝔾_a → 𝔾_a`, `g = id` | `2 + 0 ≠ 1`, `g` a closed immersion, not smooth; `1 + 0 = 1`, smooth. In general `ker dg = Lie(ker g) = Lie A`, so `rank dg = dim B − dim A = dim C` | dimension hypothesis needed and sufficient | none |
| 3.4(e) | two writings `g(y) + i(w) = g(y′) + i(w′)` | `g(y − y′) = i(w′ − w)`, so `j(v)·(w′ − w) = 0`; value of the function at `i(e_j)` is `v_j` | well defined; `v = 0` by rigidity | none |
| 3.4(f), (g) | `v = 0`; `pc(z) = 0` | unique `y` with `g(y) = i(0)` is `0`: injectivity; `z = ṽ(y) + i(w)`, `pc(i w) = 0`, so `w^(p) = Mw` and `i(w) = ṽ(x)` | holds; uses 2.3(c) (C02) | C02 |
| 2.3(b) | `𝔾_a`, `𝔾_m` over `𝔽_p`; tangent map of `Fr` | `V = 0` on `𝔾_a` (`V∘Fr = p = 0`), `V = id` on `𝔾_m`; `Frob` on `R[ε]` factors through `R`, so a point reducing to `0` goes to `0` | holds | none |
| 2.3(d) | `ι = ∅`; `A = 0`, `n = 0` | `Γ` is the graph of `g : A → Y`, the solution is `g∘q`, forced by `(qz, Fz) ∈ Γ`; for `A = 0` the solution is `0` | exists and is unique in both | none |
| 2.3(h) | `pc(i v)`; `n = 1`, `M = 0`; `R = 0` | `E(Frob)(i v) − F̃r(i v) = i(v^(p) − Mv)`; over fields only `w = 0`, over `𝔽̄_p[w]/(w^p)` the point `w` forces `v = 0`; no local ring over `0` | holds; local rings needed | none |
| 2.3(i) | `x ∈ E(s)` | `ṽ(A(Frob)(q x)) = V_E(Fr_E x) = p·x`; `i(pc(ṽ q x)) = Fr_E V_E x − (lift of Fr∘V)(x) = p·x − p·x` | holds | none |
| 1.1(a) | `p = 2`, `𝔽_8`, `α³ = α + 1` | `α⁴ = α² + α`, `a(α² + α) = α⁴ + α² = α`, so `φ(α) = α² + α ≠ α² = a(α)` | convention pinned | none |
| 1.1(e) | `p = 2`, `u = 1`; `𝔽_4`, `u² ≠ u` | `ev_1(1/(1 − 2T)) = 1/(1 − 2) = −1`; `ev_u(σT) = [u]² = [u²] ≠ [u]` | holds | none |
| 1.1(f)(ii), (v) | `1 − φ^d`; `x − φ_W x` | `−φ^d(x − a^d x) = x − φ^d x`; `φ_W(a_W x − x) = x − φ_W x` | the forms with `φ` follow | none |
| 1.1(g) | saturation; closure of the periodic subring | `p(f^m x − x − pⁿz) = 0`; for `x ≡ x_n` mod `pⁿ` with `x_n` periodic, `f^m x ≡ f^m x_n ≡ x_n ≡ x` | regular `p` needed; complete | none |
| 1.1(h), (i) | `T^i` at `∞`; image of `L_c/pⁿ` | `ι_∞(δ T^i) = i T^(−i) = δ_∞(T^(−i))` with `ε_∞ = −1`; a series over `W_n(𝔽_q)` lifts to one over `W(𝔽_q)`, fixed by a power of `a` | holds | none |
| 1.1(k)(ii), (iii) | general pair; `j = 0`; `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)` | conditions `g_i = (x_0)_i` (`i < j`), `g_m = (x_∞)_(−m)` (`m > −j`) overlap on the window; `g = 1` at `j = 0`; both sides `(0, 0, 1)` | holds | N02 |
| 1.2(b) | `(b, b′)` in `(X − (b, b))(X − (b′, b′))` | `(0, b′ − b)·(b − b′, 0) = 0` | `D` integral over the diagonal | none |
| 1.2(c) | `A = 𝔽_p` | `S = 𝔽_p[X]`, `ker δ = (X²)`; in general `x ≡ i(ψ_0 x)` mod `u`, twice | holds | none |
| 1.2(e) | `m = 0, 1`; `ℤ[x]/(2x)` | `0`, `R`; `ℤ ⊕ (ℤ/2)x`; kernel of `P/(X)^m → A/I^m` inside `(X)/(X)^m` | holds | none |
| 1.2(g) | `A = ℤ_p × ℤ_p`; (ii) through `B = A/I^m` | `(x)^m = (x)`, `x ≠ 0` dies in every quotient; `B → S ⊗_R B` injective for `B` projective | domain fibres needed; (ii) holds | none |
| 1.2(j) | `𝔾_m`, `(ℤ_5, (5))`, `(ℤ, (5))` | `±1 ↦ 1, 4`; `2` has no lift | henselian needed | none |
| 1.5 | `\|I\| = 0, 1`; `p = 1`, `a = 1`; S-polynomial of `g_i`, `g_j` | basis `{1}`; `1, x`; `R[x]` not of rank 1; `L_j g_i − L_i g_j` | holds; an instance of the library's theorem | C01 |
| 1.6 | `Σ p^m T^m` | `T d/dT`: `pT/(1 − pT)²`; `d/dT`: `p/(1 − pT)²`; `D(W) ⊂ pⁿW` for all `n` | holds | none |
| Conventions, the prime | order bound at `p = 0`, `p = 1`, `n = 0` | `p = 0`: take `a = x`; `p = 1`, or `n = 0`: take `a = 0` | holds at every natural number | none |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no algorithm, no copied passage; a design has no Lean file, so no sorry'd data and no `set_option`.
- **Dependency check.** Output: `candidate: CrystalsAndSyntomicWindows is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)` and `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)` and `sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Sources read this round.** MilneADT III, the set-up, Theorem 5.1 and Lemma 5.3 (printed p. 267; lines 9577–9626): as 3.4 and the Check of 3.7 describe them. OAI26lib, ASSpec.lean (lines 22–47): the class with its four fields, as the headline of 3.4. OAI26TCD, Section 13.3.1, printed p. 69 (lines 3409, 3441). The other files of OAI26lib are not in the cache I can read; for them the first round's reading of ten files stands (see Not verifiable).
- **Pinned declarations opened this round.** Tau Ceti: `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean), `quotientPowEquiv` (WeakCompletion/Quotient.lean), `TauCeti.DeltaRing.IsFrobeniusLift` (RingTheory/DeltaRing/Basic.lean, a structure on `p : ℕ` and a ring endomorphism), `TauCeti.IsStrictlyHenselianLocalRing` (RingTheory/Henselian/Strict.lean), `AbelianScheme` (AlgebraicGeometry/AbelianScheme/Basic.lean), `relativeFrobeniusCommGrpHom` (AlgebraicGeometry/Frobenius/Relative.lean), `isIso_of_etale_of_universallyInjective_of_surjective` (AlgebraicGeometry/Morphisms/Etale/Basic.lean), `surjective_sum_mul_iterate_frobenius` (RingTheory/WittVector/DifferenceEquation.lean), `surjective_map_sub_mul_map`, `frobeniusMod_eq_self_iff`, `exact_constantsMod_artinSchreierMod`, `artinSchreierMod_surjective` (WittVector/ArtinSchreier/Basic.lean; the last over a perfect ring, the two before over a domain, as the contracts say), `padicConstants_injective` (nontrivial ring), `constantsMod_injective`, `frobenius_eq_self_iff` (WittVector/PadicConstants.lean), `p_mem_nonZeroDivisors_iff_isReduced` (WittVector/Units.lean), `LaurentPolynomial.instIsPrincipalIdealRing` (Algebra/Polynomial/Laurent/PrincipalIdealRing.lean), `MonomialOrder.IsGroebnerBasis.basisQuotient` and `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero` (C01). Mathlib: `Function.periodicPts`, `surjective_of_mkQ_comp_surjective` (precomplete source, Hausdorff target), `Ideal.mem_iInf_smul_pow_eq_bot_iff` (Noetherian ring, finite module), `Bialgebra.IsPrimitiveElem`, `WittVector.frobenius_frobeniusRotation`, `WittVector.RecursionBase.solution_ne_zero`, `WittVector.isUnit_of_coeff_zero_ne_zero`, `HenselianRing`, `HenselianLocalRing`. 28, all present; no backticked name of the README is found nowhere.
- **Cross-roadmap citations resolved on main this round.** AbelianSchemesAndArithmeticModuli §§A0.3, A3.5 (dual isogeny with Cartier-dual kernel), A4.2; ReductiveGroupsPartII §RG2.3.7, including the statement for directed inverse limits of smooth geometrically connected affine groups that the comparison of 1.1 attributes to it (not checked in the first round); SchemeAndStackFoundations §§0.14, 2.9 and Layer 4 and DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 through the section check above.
- **The planned addition** `weak-completion-derivations`: its supplier is this roadmap, 1.6 states it in a section of its own and says it belongs with the weak completions of AbelianDualityAndLiftingPartII §1.1(a), a roadmap that is not on main; the statement is general (any ring, subring, natural number). Tau Ceti has derivations of Washnitzer algebras and of the completed generic integers (RingTheory/Dagger/Derivative.lean, WeakCompletion/GenericDerivation.lean), not this extension; among the nine roadmaps on main that speak of weak completions and of derivations, none states it (AdicSpacesPartIV, PadicDifferentialEquationsAndRigidCohomology and its Part II, ColemanIntegration read at the hits).
- **Duplication by object.** No roadmap on main or at an open head states the Artin–Schreier sequence of a universal vector extension, the box algebra, or lifting of points of smooth quasi-projective schemes along henselian pairs. AbelianSchemesAndArithmeticModuliPartII Layer P1 uses `E(A^∨)` for connections and does not state the sequence of 3.7. ZeroDimensionalIdeals (on main) counts standard monomials for zero-dimensional ideals over a field and does not state 1.5; the library theorem it uses is the one of C01.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PadicDifferentialEquationsAndRigidCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PerfectoidQuotientsPartII; shared: the integral Amice ring (owner PadicDifferentialEquationsAndRigidCohomology §RD.0.5; here `L_f` is a completion and the identification a comparison), Verschiebung of commutative groups (owners FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 for affine groups over a field and AbelianDualityAndLifting §3.5(a) for smooth ones; cited, not restated). No open pull request changes this roadmap or drops an id it cites.

- **Headline theorems.** Four in the Summary: the sequence (3.4), the sequence over a base (3.7), the box algebra (1.5), the window rule (1.1(k)(iii)). The Conventions name the two forms of the sequence as not statable at the pins, with the missing carriers; no Lean file exists at this stage, so no padding probe and no elaboration were run (this lane does not elaborate).

Downstream use: 3.4 headline, 10 clauses: rings `k`, `R` → Mathlib; abelian scheme by points → AbelianDualityAndLifting §1.1(a); universal vector extension of rank `n` → AbelianDualityAndLiftingPartII §1.2(c); `p` prime, `p = 0` in `R`, `s`, `t = Frob∘s` → opening of 2.3; `ṽ` → 2.3(i); `pc` → 2.3(h); strictly henselian → `TauCeti.IsStrictlyHenselianLocalRing`; totality → 2.3(h) with 1.5; kernel of order `pⁿ` → AbelianDualityAndLifting §3.5(c) through 2.3(c) and 3.4(b); exactness → 3.4(a), (g), (h).

Downstream use: 3.7, 8 clauses: base of characteristic `p` → Mathlib; abelian scheme → `TauCeti.AlgebraicGeometry.AbelianScheme`; `E(A)`, `V(ω_{A^∨})`, base change → AbelianSchemesAndArithmeticModuli §A4.2; `A^(p)`, `F` → `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; `V` → AbelianDualityAndLifting §3.5(a); `pc`, `ṽ` → 3.7(a), (b); smooth and exact → 3.4(a) with 3.4(b), (d); order of `ker V` → AbelianDualityAndLifting §3.5(c).

Downstream use: window rule 1.1(k)(iii), 7 clauses: `GW` → 1.1(c); support → 1.1(j); `c_i` → 1.1(d); `L_c`, `σ` → 1.1(i); `ι_v` → 1.1(h); `proj_j` → 1.1(k); `a_W`, `W_n` → 1.1(f).

Source independence: 5 passages compared this round with 3 sources (Milne's set-up, Theorem 5.1 and Lemma 5.3; the class of ASSpec.lean; the manuscript's p. 69), none shared, and the repair added no passage taken from a source; for the rest the first round's 15 passages stand; largest share OAI26lib, 40 of 43 locators; contents compared with OAI26lib by its folders only, no full listing being readable: independent.

Research link: The sequence is the step at the characteristic of the formal proof (OpenAI 2026, formal library and preprint) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`; its nearest published form is Milne 2006, III.5. Rests on the README and on MilneADT III, Theorem 5.1, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the sequence, `pc`, `ṽ`, the windows and the test rings, which only the OpenAI formal library states (ASSpec.lean read). Field: arithmetic geometry. Refereed neighbour: Milne, Arithmetic Duality Theorems (Academic Press 1986; read in the 2006 edition). No cited author is the pull request's author.

Filed text: 4 sections compared (board issue 45401, with its scope, status and "Why it matters" blocks); departures: none. The repair changed no filed statement: the filed phrase of section 4 that the steps are "in the order of the Lean" is not a statement and is dropped by the principle on organisation; the needs of each filed section are kept, now divided by clause; the end goal of "Why it matters" is the one the Summary opens with; the status of the headline ("T2 given the class of AbelianDualityAndLifting §3.5(c)") is as filed. 1.2(j), 1.6, 3.7 and the comparisons are beyond the filed text and were reviewed as such.

## Not verifiable

- The sections of AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights and TransferToTheTorus under the ids the design gives them: those roadmaps have no README anywhere. I read the clauses used in their filed texts (Verschiebung, adjunction and degree of AbelianDualityAndLifting section 5; Addition (4) of TransferToTheTorus) and nothing more.
- The files of OAI26lib other than ASSpec.lean: not readable by me this round. The declaration names in the locators rest on the first round's reading of ten files; some forty files were read by neither round.
- Nothing was built from the formal library; "Lean accepts a proof" is the repository's own account, as the design says.
- Automatic checks set aside as false positives: the three citations listed as found nowhere (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights) are board targets without a design, cited as the filed text cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline (3.4) and the central notions are carried only by the OpenAI formal library and preprint, neither refereed; decision 1 is applied, as in the first round.
- **Suppliers without text.** Four suppliers (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights, TransferToTheTorus) are triaged board targets with no design; this roadmap's place in the merge order must wait for theirs.
- **Licence.** OAI26lib is under the Apache License 2.0 (the manifest's note). The package's Lean statements of the box algebra and the window rule should be compared with Box.lean and Window.lean of that library when they exist.
- **Not tested.** The contents of OAI26lib were compared by folder names only; no full listing of the library was readable.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "133725bd653c17948a3f57985b8b7d207286dd1a", "job": "REV-DESIGN-CrystalsAndSyntomicWindows~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
