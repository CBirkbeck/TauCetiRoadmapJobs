<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48147#issuecomment-8136243368 -->
Review (claude) of 1192303

Verdict: needs_changes

**Source independence:** 15 passages compared with 3 sources, none shared (the sources' statements are Lean declarations or formulas; the longest common run is the formula of Milne's sequence); largest share OAI26lib, 40 of 43 locators; contents compared with OAI26lib by its folders (LaurentSeries, WeakCompletion, InfinitesimalLifting, CrystallineCohomology), known to me from the paths of the files and not from a full listing: independent, apart from the sentence of R02.

**Research link:** The sequence is the step at the characteristic of the formal proof (OpenAI 2026, formal library and preprint) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`, a statement the preprint attributes to Kato and Trihan; its nearest published form is Milne 2006, III.5. Rests on the README and OAI26TCD §1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the sequence, `pc`, `ṽ`, the windows and the test rings, which only the OpenAI formal library states (ASSpec.lean read). Field: arithmetic geometry. Refereed neighbour: Milne, Arithmetic Duality Theorems (Academic Press 1986; read in the 2006 edition). No cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The last Check of 3.7 applies Milne's sequence to `N = ker V`, but the vector part of the sequence is Milne's for `N = ker F_{A^∨}`, the Cartier dual of `ker V`

   A reader who uses this Check to test `pc` on the vector kernel is sent to the wrong group, and on the roadmap's own ordinary elliptic curve the Check as written fails. Milne's theorem is for a finite flat group scheme `N` of height one and reads `0 → N^D → ω_N → ω_N^(p) → 0` (MilneADT, III, Theorem 5.1, printed p. 267; MilneADT line 9602, with the set-up at lines 9577–9599). Restricted to the vector kernel over a field, the sequence of 3.7 is `0 → ker V → V(ω_{A^∨}) → V(F^* ω_{A^∨}) → 0`. So `N^D = ker V`, that is `N = (ker V)^D = ker F_{A^∨}`, which is of height one and has `ω_N = ω_{A^∨}`. With `N = ker V` instead: for an ordinary elliptic curve `ker V` is étale (the first Check of the same section says so), hence not of height one, and its cotangent space is `0`, whereas the middle term of the sequence is `𝔾_a`.

   The smallest change, in the last Check of 3.7: write "for `N = ker F_{A^∨}`, whose Cartier dual is `ker V`" in place of "for `N = ker V`". Tested on the ordinary curve: `N` is then a form of `μ_p`, `N^D` an étale group of order `p`, `ω_N` of rank one, and Milne's sequence is `0 → ker V → 𝔾_a → 𝔾_a → 0` with last map `t ↦ t^p − mt` up to sign, as the first Check computes. The paragraph "Nearest text" of 3.4 describes the theorem correctly and needs no change.

2. **F02** (P2) The sentence that opens the steps of 3.4 says they are given in the order of the formal library

   The project's principle is that a roadmap's organisation is its own and that it does not say it follows a source; this sentence says exactly that of the clauses (a)–(h), and it is the one place where the design does. The sentence is "The steps, in the order of the formal library; the box algebra, its step (c), is 1.5." (3.4, after the status paragraph). The order is in fact the design's to claim: (f) uses (b), (d) and (e), (g) uses (f), (h) uses (a) and (g), and the layers (rings, maps, the sequence) do not map onto the library's folders, since 1.1 draws on two of them, 2.3 on three, and 1.5 was moved out of the third layer.

   The smallest change: "The steps of the route; the box algebra, which the route uses in (d) and (f), is 1.5." The filed text has the same phrase (section 4 of board issue 45401, "The steps, in the order of the Lean"); the principle keeps its force here and no filed statement is touched by dropping the phrase. The Conventions sentence that a T2 route outlines the formal library's route is about proofs, not about the organisation, and stays.

**Summary.** The design is mathematically sound in everything I recomputed, carries the filed text section by section, and both mechanical checks pass; it needs changes for two small points. One Check of 3.7 names the wrong group for Milne's sequence (it is false for an ordinary elliptic curve), and one sentence of 3.4 says the steps follow the order of the formal library. Each is repaired by changing one phrase. There are also two small corrections and four format notes, none blocking.

## C01 — The relation `FV = VF = p` of the manuscript is on printed page 69, not 68

In "Nearest text" of 3.4 and in the manifest's locator for OAI26TCD the relation is placed at "Section 13.3.1, p. 68". Section 13.3.1 begins on printed page 68 (OAI26TCD line 3399), but the sentence with the relation is at OAI26TCD line 3441, under the running head of page 69 (line 3409). Write "Section 13.3.1, p. 69" in both places. The other three manuscript locators are right (below).

## C02 — One needs line covers the twelve clauses of 1.1, whose needs differ

Work is scheduled by section from the needs lines, so 1.1(l) (Frobenius lifts and the matrices `D`, `E`, which need only `TauCeti.DeltaRing.IsFrobeniusLift`) waits behind 1.6 and all the Witt-vector declarations, and 2.3, which uses only 1.1(l) and 1.2(a), waits behind the whole of 1.1 and 1.2. The plan already records the needs clause by clause (its entry for 1.1(l) has two prerequisites, that for 1.1(f) fourteen). The README would serve an implementer better with a needs line after each clause, or at least after each group of clauses with the same needs; the same holds for 1.2, 2.3 and 3.4. The ids stay as they are.

## N01 — The words "filed" and "new" in the text

The Conventions bullets on the family's suppliers and on numbering, the sentence "This is filed `§4(c)`" in 1.5, "The sections 1.6 and 3.7 and the clause 1.2(j) are new", and "cited where the filed text has them" in the scope section refer to a text a reader of the roadmap does not have. The mapping of ids is useful to the sibling roadmaps; it could be said without the word (for example "a citation `§4(c)` of this roadmap by a sibling is 1.5").

## N02 — The needs lines name the four family suppliers without section ids

Each needs line says "the sections of … that the Dependencies of this layer list for this section", and the ids stand in the Dependencies paragraphs. That is understandable while those roadmaps have no text, but a needs line is read mechanically and then yields an edge to the roadmap with no section. Once the suppliers carry ids, write them on the needs lines with their signs, as the Dependencies paragraphs already do.

## N03 — The Conventions bullet on the prime omits the order bound of 1.1(j)

The bullet lists the clauses stated for every natural number `p`; 1.1(j) states its order bound "at a natural number `p`" as well and is not in the list.

## N04 — 3.7 speaks of strictly henselian local schemes without naming the notion

Clause (c) of 3.7 uses strictly henselian local `S`-schemes; 3.4 names `TauCeti.IsStrictlyHenselianLocalRing` for the same notion, and the needs line of 3.7 does not.

## Questions for the author

- Jouanolou's device is cited as the addition TransferToTheTorus plans for SchemeAndStackFoundations §4.1, and both 1.2(i) and the new clause 1.2(j) rest on it. TransferToTheTorus has no design text that I could read. Would it be safer to plan the statement in this design as an addition to SchemeAndStackFoundations Layer 4 (which is on main), so that 1.2 does not wait on a roadmap whose design has not started? I could not check the state of that design, and if both roadmaps add it, the second to merge renumbers.
- `L_f` is defined as the `p`-adic completion of `W((T))`, and the comparison in 1.1(h) says it is the integral Amice ring of PadicDifferentialEquationsAndRigidCohomology §RD.0.5. Is the intention that the package builds `L_f` on Mathlib's adic completion and leaves the identification unproved, as the paragraph says? If a later part needs the Amice ring's statements, the identification would have to become a target.

## Adversarial pass

Values recomputed by me; "README" in the last column means no change is asked.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) `φ = a⁻¹` | `p = 2`, `𝔽_8`, `α³ = α + 1` | `a³ = id`, so `φ(α) = a²(α) = α⁴ = α·(α+1) = α² + α`; `a(α²+α) = α⁴ + α² = α` | holds | README |
| 1.1(c) `δσ = pσδ` | `T⁻¹`, `p = 2`; `d/dT` on `T` | `δσ(T⁻¹) = −2T⁻²`, `2σδ(T⁻¹) = −2T⁻²`; `d/dT`: `pT^(p−1)` against `p` | holds; wrong derivation excluded | README |
| 1.1(c) Frobenius lift | `x = y + pz` | `σ(x) − x^p ≡ σ(y) − y^p`, and `(Σ a_i T^i)^p ≡ Σ a_i T^(pi)` mod `p` | holds | README |
| 1.1(d) `c_i` | `1/(1 − pT)`; `T·T⁻¹` | `c_i = p^i` (`i ≥ 0`), `0` (`i < 0`); `c_0(1) = 1`, `c_0(T)c_0(T⁻¹) = 0` | additive, not multiplicative | README |
| 1.1(f)(vi) | `p = 2`, `m = 0`; `p = 3`, `m = 0`; `n ≤ m` | `1 + 1 = 2`: zeroth component `0` for `p = 2`, `2 ≠ 0` for `p = 3`; `x = 1` | the Check's restriction to `p = 2` is right | README |
| 1.1(g) saturation, completeness | `p(f^m x − x − pⁿz) = 0`; `k((T))` | regular `p` gives `f^m x ≡ x`; with `p = 0`, `px = 0` periodic and `x` arbitrary | needs `p` regular | README |
| 1.1(h) sign at `∞` | `T` | `ι_∞(δT) = T⁻¹`; `δ_∞(T⁻¹) = ε_∞·(−1)·T⁻¹`, equal iff `ε_∞ = −1` | holds | README |
| 1.1(j) support | `1/(1 − pT)`; `T` | reduction mod `pⁿ` is `Σ_{m<n} p^m T^m`: support `1`; at `n = 2` coefficient of `T` is `p ≠ 0`, not support `0`; `T` has support `1`, not `0` | holds | README |
| 1.1(k)(ii) | general pair; `j = 0`, `g = 1` | conditions `g_i = (x_0)_i` for `i < j` and `g_m = (x_∞)_(−m)` for `m > −j` overlap on the window exactly; for `j = 0`, `g = 1` lies in both tails | iff holds; `j > 0` needed | README |
| 1.1(k)(iii) rule | general; `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)` | `(ι_∞(b)σ(x_∞))_(−i) = Σ_k b_(i+pk) a_W((x_∞)_k) = Σ_k b_(i−pk) a_W((x_∞)_(−k))`; for `\|i\| < j ≤ \|k\|`, `\|i − pk\| > (p−1)j ≥ c·n`; example: both sides `(0, 0, 1)` | holds, index reversal at `∞` included | README |
| 1.1(l) | `ℤ/9`, `p = 3`; `p = 0` | `D(3, 0) = (9, 0) = 0`; for `p = 0` a Frobenius lift forces `0 = 1` | regularity needed; no junk case | README |
| 1.2(c) divisibility | `A = 𝔽_p`, `S = 𝔽_p[X]` | `ker δ = (X²)`; in general `x ≡ i(ψ_0 x)` mod `u` by (b), twice | holds | README |
| 1.2(e) jets | `m = 0, 1`; `ℤ[x]/(2x)` | `0`, `R`; `ℤ ⊕ (ℤ/2)x` has torsion; kernel of `P/(X)^m → A/I^m` lies in `(X)/(X)^m` since `P → A → R` is evaluation at `0` | holds | README |
| 1.2(f) | `R = ℤ`, `f = 2`; zero ring | `𝔽_2 ⊗ f = 0`; no field over `0` | consistent | README |
| 1.2(g)(i) | `A = ℤ_p × ℤ_p`, `x = (0, 1)` | `(x)^m = (x)`, `x ≠ 0` dies in every `A/(x)^m`; fibre `k × k` | domain fibres needed | README |
| 1.2(j) | `𝔾_m`, `(ℤ_5, (5))`, `(ℤ, (5))` | units of `ℤ` are `±1 ↦ 1, 4`; `2` has no lift | henselian needed | README |
| 1.5 box algebra | `\|I\| = 0`; `\|I\| = 1`, `p = 2`; `p = 1`, `a = 1`; `𝔽_p[x]/(x^p − x)` | rank `p⁰ = 1`; basis `1, x`; `R[x]` not of rank `1`; `𝔽_p^p` | holds, `p > 1` needed | README |
| 1.6 derivations | `Σ p^m T^m` under `T d/dT` and `d/dT`; uniqueness | `Σ m p^m T^m = pT/(1−pT)²`, `Σ m p^m T^(m−1) = p/(1−pT)²`; `D(W) ⊂ D(A + pⁿW) ⊂ pⁿW` | holds | README |
| 2.3(h) totality | `n = 1`, `M = 0`; `R = 0` | over fields only `w = 0`; over `𝔽̄_p[w]/(w^p)`, `w·v = 0` forces `v = 0`; `pc(i x) = x^(p) − Mx = 0` in `S₀` | local rings needed | README |
| 2.3(i) `pc∘ṽ = 0` | general | `Fr_E(V_E x) − F̃r(Ṽ x) = p·x − p·x` | holds | README |
| 3.4 headline | `R = 𝔽_p`; supersingular and ordinary elliptic curve | `\|im pc\| = pⁿ\|A(s)\|/\|A(t)\| = pⁿ`; `ker V ≅ {t^p = mt}`: étale iff `m ≠ 0` | consistent | README |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²` | `2 + 0 ≠ 1`, `g` a closed immersion | dimension hypothesis needed | README |
| 3.4(d) | functional `θ_b` on `w^c`, `\|c\| ≤ \|b\| + 1` | `θ_(b+e_j)(w^c) = (b_j + 1)·θ_b(w^b)` if `c = b + e_j`, else `0`; nonzero while `b_j + 1 < p`; no coassociativity used; `R = 0` excluded by `e` | holds | README |
| 3.7 rigidity | `h(z, z′) = f(z+z′) − f(z) − f(z′)` | invariant under vectors in each variable, `h(z, 0) = −f(0) = 0`, so `h = 0`; then `λ ↦ 0` in `Ext¹`, so `λ = 0` by the bijection of §A4.2 | holds | README |
| 3.7(b) | difference `V_E − E(V)` on the kernel | `0 − u_V`; rigidity gives `u_V = 0` | holds | README |
| 3.7 Check, Milne | ordinary elliptic curve, `N = ker V` | `ker V` étale, `ω_N = 0`, not height one; with `N = ker F_{A^∨}`: `N^D = ker V`, `ω_N` of rank `1` | false as written | R01 |
| 3.7 Check, `g = 0` | `A = S` | all three groups trivial | holds | README |

## Verified sound

- **Principles.** No shortcut, no re-planned roadmap, no algorithm, no Lean file at this stage. The one organisational remark is R02.
- **Dependency check.** Output: `candidate: CrystalsAndSyntomicWindows is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)` and `depcheck: 170 roadmaps, 1022 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)` and `sections: 0 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Sources, sampled sections 1.1, 1.2, 1.5, 1.6, 2.3, 3.4, 3.7.**
  - MilneADT III, Theorem 5.1 and Lemma 5.3, printed p. 267: read at MilneADT lines 9577–9626; the description in 3.4 is right.
  - OAI26TCD: Section 1.2, p. 2 (line 61); Definition 13.3, p. 63 (line 3145); the proof of Lemma 13.7, p. 67, with its reference [45, Theorem 1] and the connected unipotent group (lines 3321 and 3327–3328). The fourth locator is C01.
  - OAI26lib, ten files read: ASSpec.lean (class AS, four fields, `Fact p.Prime`, `StrictHenselian R` for the third, local rings in the fourth; OAI26lib lines 22–47), Bound.lean (order_bound for a subring and every natural number, GW.Support with `c·n < |i|`, exists_support by the two ends), Window.lean (project with the index reversal, proj_eq_zero, eq_zero_of_ltail under `0 < j`, proj_mul_σ under `c·n ≤ j`), Weak.lean (growth_derivation, weakD, weakD_in for a derivation preserving the subring), LiftPoint.lean (kernel in the radical of the ideal of `p`, smooth and quasi-projective), Box.lean (`1 < p`, any ring, basis), Primitive.lean (primitive_independent, primitive_equiv with `finrank = p^card`), VectorPC.lean (totality), ASProof.lean (smooth_surjective_isKernel), VerschSpec.lean (degree `(pⁿ)^dim A`). Each agrees with the section that cites it. The library has the extension of 1.6 and not its uniqueness, as 1.6 says.
- **Pinned declarations opened (Tau Ceti).** `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean; any `O`, any `π`, finite type; degree bound `c(j+1)` as 1.1(c) says), `weakCompletion.quotientPowEquiv` (Quotient.lean), `weakCompletion.map` (Map.lean), `LaurentPolynomial.instIsPrincipalIdealRing`, `TauCeti.DeltaRing.IsFrobeniusLift`, `WittVector.p_mem_nonZeroDivisors_iff_isReduced`, `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius` (the map is `x ↦ Σ_{i∈s} a_i·F^(f·i)(x)`, so `s = {0, 1}`, `a_0 = 1`, `a_1 = −1`, `f = d` gives `x − F^d x`), `frobenius_eq_self_iff`, `padicConstants_injective`, `constantsMod_injective`, `frobeniusMod_eq_self_iff`, `exact_constantsMod_artinSchreierMod`, `artinSchreierMod_surjective`, `WittVector.surjective_map_sub_mul_map`, `TauCeti.IsStrictlyHenselianLocalRing`, `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`, `TauCeti.AlgebraicGeometry.AbelianScheme`, `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`, `TauCeti.AlphaP.powerBasis`, `TauCeti.GroupScheme.surjective_langMap`, `TauCeti.AmiceRing`: 21, all present.
- **Pinned declarations opened (Mathlib).** `Function.periodicPts`, `surjective_of_mkQ_comp_surjective` (precomplete source, Hausdorff target), `Ideal.mem_iInf_smul_pow_eq_bot_iff` (`∃ r ∈ I, r • x = x`), `Bialgebra.IsPrimitiveElem` (RingTheory/Bialgebra/Primitive.lean), `WittVector.frobenius_frobeniusRotation`, `WittVector.RecursionBase.solution_ne_zero`, `WittVector.isUnit_of_coeff_zero_ne_zero`, `WittVector.frobenius_bijective`, `WittVector.equiv`, `HenselianRing`, `HenselianLocalRing`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Etale`, `Algebra.FormallySmooth`, `Algebra.Smooth`, `Module.FaithfullyFlat`, `Module.Basis`, `DualNumber`: 18, all present.
- **Cross-roadmap citations resolved on main.** SchemeAndStackFoundations §0.14 (states *henselian_smooth_lifting* for a henselian pair and a smooth algebra), §2.9, §4.1 and Layer 4; AbelianSchemesAndArithmeticModuli §A0.3(1) and §A4.2 (the bijection `Hom(ω_{A^∨}, F) ≅ Ext¹(A, V(F))`, base change, and the last Check with `t ↦ t^p − at`, which is what 3.7 and the comparison of 2.3(e) use); AdicSpacesPartIV §F1.5; ReductiveGroupsPartII §RG2.3.7; ReductiveGroups §7a.2; PadicDifferentialEquationsAndRigidCohomology §§RD.0.4 and RD.0.5; AdditivePolynomialsAndWoundUnipotentGroups §§1.4, 3.3, 3.4. At its open head: DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (points, commutative group schemes, Lie algebras).
- **Family suppliers.** AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights and TransferToTheTorus are board targets with a filed text and a triage, and no design. I read in their filed texts the clauses this design uses: the definition of a universal vector extension (abelian scheme, `n` the relative dimension, `E` smooth, universal over all rings), the integral clause of Addition 5(a), the lifting clause 5(d) with `p ∈ ℕ`, Verschiebung 5(a) with its uniqueness and the degree 5(c), the addition (A3) on `Lie(G)`, and the addition (4) to SchemeAndStackFoundations §4.1. The ids the design gives them are those of their triages (filed section `N` is the section with minor id `N`).
- **The planned addition.** `weak-completion-derivations` has this roadmap as supplier, and 1.6 states it in a section of its own and says it belongs with AbelianDualityAndLiftingPartII §1.1(a). It is general (any ring, any subring, any natural number). Tau Ceti has derivations of Washnitzer algebras over a normed ring and of the completed generic field (RingTheory/Dagger/Derivative.lean, WeakCompletion/GenericDerivation.lean), not the extension of a derivation of `A` to a weak completion relative to a subring; no roadmap on main or in an open pull request states it.
- **Duplication by object.** No roadmap on main or open states the Artin–Schreier sequence of a universal vector extension, the box algebra over a ring, Jouanolou's device as a target (the mentions on main are Bertini theorems, resultants, and two remarks that a construction avoids the device), lifting of points of smooth schemes along henselian pairs, or the window projections. Neither library has universal vector extensions. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 has Verschiebung for affine commutative groups over a field, which covers neither `A` nor `E(A)`; the design cites AbelianDualityAndLifting §3.5(a) for smooth groups, as filed.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PadicDifferentialEquationsAndRigidCohomology, PadicDifferentialEquationsAndRigidCohomologyPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; shared: the integral Amice ring (owner PadicDifferentialEquationsAndRigidCohomology §RD.0.5; here `L_f` is a completion and the identification a comparison), Verschiebung of commutative groups (owners FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 for affine groups and AbelianDualityAndLifting §3.5(a) for smooth ones; cited, not restated).
- **Headline theorems.** Four in the Summary. The box algebra and the window rule are planned for the Lean file; the two forms of the sequence are named as not statable, with the missing carriers, and I confirmed that neither library has universal vector extensions or Verschiebung of abelian schemes. No Lean file exists at this stage, so no padding probe was run.

Downstream use: 3.4 headline, 10 clauses: rings `k`, `R` → Mathlib; abelian scheme by points → AbelianDualityAndLifting §1.1(a); universal vector extension of rank `n` → AbelianDualityAndLiftingPartII §1.2(c); `p` prime with `p = 0` in `R`, `s`, `t = Frob∘s` → 2.3 opening; `ṽ` → 2.3(i); `pc` → 2.3(h); strictly henselian → `TauCeti.IsStrictlyHenselianLocalRing`; totality → 2.3(h) with 1.5; degree of Verschiebung → AbelianDualityAndLifting §3.5(c).

Downstream use: 3.7, 8 clauses: base of characteristic `p` → Mathlib; abelian scheme → `TauCeti.AlgebraicGeometry.AbelianScheme`; `E(A)`, `V(ω_{A^∨})`, base change → AbelianSchemesAndArithmeticModuli §A4.2; `A^(p)` and `F` → `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; `V` → AbelianDualityAndLifting §3.5(a); `pc`, `ṽ` → 3.7(a), (b); smooth and exact → 3.4(a); order of `ker V` → AbelianDualityAndLifting §3.5(c).

Downstream use: window rule 1.1(k)(iii), 7 clauses: `GW` → 1.1(c); support → 1.1(j); `c_i` → 1.1(d); `L_c` and `σ` → 1.1(i); `ι_v` → 1.1(h); `proj_j` → 1.1(k); `a_W`, `W_n` → 1.1(f).

Source independence: 15 passages compared with 3 sources, none shared (the sources' statements are Lean declarations or formulas; the longest common run is the formula of Milne's sequence); largest share OAI26lib, 40 of 43 locators; contents compared with OAI26lib by its folders (LaurentSeries, WeakCompletion, InfinitesimalLifting, CrystallineCohomology), known to me from the paths of the files and not from a full listing: independent, apart from the sentence of R02.

Research link: The sequence is the step at the characteristic of the formal proof (OpenAI 2026, formal library and preprint) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`, a statement the preprint attributes to Kato and Trihan; its nearest published form is Milne 2006, III.5. Rests on the README and OAI26TCD §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the sequence, `pc`, `ṽ`, the windows and the test rings, which only the OpenAI formal library states (ASSpec.lean read). Field: arithmetic geometry. Refereed neighbour: Milne, Arithmetic Duality Theorems (Academic Press 1986; read in the 2006 edition). No cited author is the pull request's author.

Filed text: 4 sections compared, with the 4 blocks before them and the block after (board issue 45401); departures: none. Section 4(c) is carried as 1.5 (moved, same statement). The comparison in 2.3(e) is reworded: the filed sentence says the Comparison of AbelianDualityAndLiftingPartII identifies the two notions of universal vector extension, and that Comparison, which I read, says what would identify them and that it is not proved; the design's wording is the accurate one, and it is a remark on another text, not a filed statement. The statuses (T1, T2, "given the class of AbelianDualityAndLifting §3.5(c)") are as filed.

## Not verifiable

- The sections of AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights and TransferToTheTorus under the ids the design cites: those roadmaps have no README yet. I checked the clauses against their filed texts and the ids against their triages only.
- The other forty-odd files of OAI26lib named in locators: I read ten. The declaration names of the rest were not checked.
- Nothing was built from the formal library; "Lean accepts a proof" is the repository's own account, as the design says.
- ReductiveGroupsPartII §RG2.3.7: I confirmed the section and its subject, not the inverse-limit statement the comparison of 1.1 attributes to it.
- Automatic checks set aside as false positives: the three citations reported as found nowhere (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights) are board targets without a design, cited as the filed text cites them; not a defect of this design.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline (the sequence of 3.4) and the central notions are carried only by the OpenAI formal library and preprint, neither refereed; decision 1 is applied, as in the reviews of the sibling roadmaps of this family.
- **Suppliers without text.** Four suppliers (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights, TransferToTheTorus) are triaged board targets with no design; the dependency check placed this roadmap after DivisorClassesOnSurfacesOverFiniteFieldsPartII without them. Its place in the merge order must wait for theirs.
- **Licence.** OAI26lib is under the Apache License 2.0 (the manifest's note); the design plans Lean statements of the box algebra and the window rule, which the library also declares (Box.lean, Window.lean). The package's file should be compared with those at that stage.
- **Not tested.** The contents of OAI26lib were compared by folder names only; I had no full listing of the library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "11923035d3a8a9e5fa45253b5f97848980956dbd", "job": "REV-DESIGN-CrystalsAndSyntomicWindows", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
