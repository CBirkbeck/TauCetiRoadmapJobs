<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48142#issuecomment-8135495392 -->
Review (claude) of 174d83b

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources (Stacks 5, OAI26TCD 4, OAI26lib 1), one shared (R02: 9 consecutive words, OAI26TCD line 3240); largest share OAI26lib, about 38 of 50 locators (file names of its folders); contents compared with OAI26lib as far as the folder names the README lists: independent (three layers by object, the volume file of its Néron folder placed with the Lie bundle); its full directory listing was not opened.

**Research link:** the Néron models, Tamagawa numbers and `q^χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields, as OpenAI (2026) state it, with Néron models after Bosch–Lütkebohmert–Raynaud (1990) and Kedlaya's finite projections; rests on the README's Summary and on OAI26TCD §1.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the classes, identity models, over-covers and volumes, carried by the OpenAI collection (github.com/openai/math, unrefereed). Field: arithmetic geometry. Néron models also in Bosch–Lütkebohmert–Raynaud, Springer 1990 (venue from the DOI record, text not opened). No author's own notions found. Fit: Tau Ceti has the Néron model and projective line carriers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Clause (2) of §2.2(b) is posed without hypotheses, but its only route takes (R₀) and the class of the dual, which the filed text keeps as hypotheses and no roadmap asserts

   An implementer who takes §2.2(b) at its word ("Prove: for every base `B` and every abelian variety `A` over `K` … (2) every Néron model `N` of `A` is quasi-projective over `X`", line 382 on) has no way to prove clause (2) from the tree. The design gives complete routes for (1), (3) and (4), and says so (line 398); for (2) the only route is the formal library's (lines 443–468), whose step (i) is "the model over a curve of ResolutionInPositiveCharacteristic §9.2 (c), given (R₀)" and whose step (iii) uses the cube clause of the class of the dual. I opened both: ResolutionInPositiveCharacteristic §9.2 begins "Prove, given (R₀)_k", and DivisorClassesOnSurfacesOverFiniteFields §10.6 says of (R) and (R₀) that they "are named inputs: no statement here asserts them" and that (R) "asks for resolution in every dimension". The class of the dual belongs to AbelianDualityAndLifting, which is not on main, not an open roadmap and not a package with a design. In the formal library itself the term for the class is `Neron.functionBSD`, which is `Neron.existence` applied to `DualTheory.functionBSD` and `Resolution.Available.functionBSD` (OAI26lib, Assembly/BirchSwinnertonDyer.lean, at the filed lines 116–120): a conditional statement.

   The filed text is conditional too: its §2(c) (board issue 45398) reads "The class holds given the class of the dual (ADL §4) and (R₀)", and its closing paragraph says "nothing here asserts the classes it is given". The design turns this into an unconditional target, and its Scope section then says "No statement here has the class of the dual or a resolution statement as a hypothesis" (line 850). So this is also a departure from the filed text: the filed statement is strengthened. The same unconditional claim reaches the Summary (lines 17–18), the quasi-projectivity of the identity model in §2.3(b)–(c) (line 564, "which is quasi-projective by §2.2(b)(2)", under "Status: T1") and the second headline of the Summary.

   The statement itself is true (quasi-projectivity of Néron models over a Dedekind base is a theorem of the literature), so nothing false is asserted; what is missing is either the hypothesis or a route. The smallest change a design can make is one of two. Either state clause (2), and with it the quasi-projectivity clause of §2.3(b), as the filed text does: proved given (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6 and the multiplication and cube clauses of the class of the dual, each written out as a hypothesis in the sentence, with clauses (1), (3), (4) unconditional; and correct the Summary and the sentence of the Scope section accordingly. Or plan the unconditional theorem (every Néron model of an abelian variety over a connected Dedekind scheme is quasi-projective over it) as a target with its own route and locator, in this roadmap or as a fourth addition to NeronModelsAndSemistableAbelianVarieties, and derive (2) from it, keeping the library's route as a second one. The design's report already names this theorem as the missing route; I could not open Bosch–Lütkebohmert–Raynaud to confirm its locator (see Questions). Tested on the instance that shows the gap: for `A` of dimension 3 the route of (2) needs a resolution of a fourfold in characteristic `p`, which no roadmap supplies; under the first repair that is a stated hypothesis, under the second it is not used.

2. **F02** (P2) One sentence of the Comparisons of §2.3 reproduces a sentence of the manuscript

   The roadmap is published under the project's licence, so a source's sentence cannot stand in it. In the Comparisons of §2.3 (lines 589–591) the clause "passing to the open subgroup with connected fibres changes the Weil-étale groups only by finite groups" is the manuscript's sentence in the proof of Lemma 13.7 (OAI26TCD line 3240) with two words exchanged: nine consecutive words are shared, then four more. The statement can be said in other ways, so the wording is not forced. Rewritten: "In the proof of Lemma 13.7 (p. 65) it uses that the Weil-étale groups of the Néron model and of its open subgroup of fibrewise identity components differ by finite groups; the finite cokernel of (b) is that statement on global sections only."

**Summary.** The design is careful and almost everything in it checks: all supplier citations resolve, every Check I recomputed is true, and the three planned additions are sound statements. It needs changes on two points: clause (2) of the headline of §2.2 (quasi-projectivity of every Néron model) is posed as an unconditional target although its only route takes the resolution statement (R₀) and the class of the dual, which the filed text keeps as hypotheses and which nobody in the tree asserts; and one sentence of §2.3 reproduces a sentence of the manuscript. There are six small corrections and two format notes, none blocking.

## C01 — "Places of every large degree" says more than §1.1(d)(ii) and is false as it reads

The Summary (line 28) and the opening of Layer 1 (line 124) say that `U` "has places of every large degree". Statement (ii) is exact and weaker: for every `n` there is a place of degree `> n`. Read literally, the Summary's sentence fails: `deg v = log_p q_v` is a multiple of `log_p q` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a), "`deg B` divides `deg v`"), so for `k = 𝔽_4` no place has odd degree. Write "places of arbitrarily large degree" in both sentences.

## C02 — DerivedDeRhamCohomology §0.23 is quoted with a hypothesis it does not have

The route of §2.2(b)(4) (line 433) and the contract "From TauCetiRoadmap.DerivedDeRhamCohomology" (line 1017) use §0.23 as "`[k : k^p] = p^(dim Ω¹)` when this dimension is finite". §0.23 on main assumes the finite degree `[k : k^p] = p^r` and concludes `dim Ω¹ = r`. The use is sound once `[K : K^p]` is known to be finite, which is one line: `K` is finite over `k(T)`, and `K^p ⊇ k(T)^p = k(T^p)` since `k` is perfect, so `[K : K^p] ≤ [K : k(T^p)] = p·[K : k(T)]`. Add that line to the route and state the contract with §0.23's own hypothesis.

## C03 — In the Check "Index one matters" of §2.2 the element `√ϖ` is called the Tate parameter

At line 525 "The Tate parameter `√ϖ` gives a point of `E(Frac R)`". The Tate parameter is `q`, with `v(q) = 1`; `√ϖ` is the element of `F^×` whose class in `F^×/q^ℤ` is the point (its `R`-valuation `1` is odd while that of `q` is `2`). The computation is right; write "the class of `√ϖ` in `F^×/q^ℤ`".

## C04 — Three sentences speak of AbelianDualityAndLifting as a text that states something

The Conventions (line 83), §2.2(c) (line 393) and the Comparisons of §3.4 (lines 705–708, "AbelianDualityAndLifting identifies the kernel … (its Addition 8 …)") attribute statements to AbelianDualityAndLifting in the present tense. That name is neither on main, nor an open roadmap, nor a package with a design, so a reader who looks for its Addition 8 or its class of the dual finds nothing. Say that these are planned there (the family's planned AbelianDualityAndLifting), and in §3.4 that the identification over every ring is outside this roadmap. The notions the design needs from it (groups over a base, cartesian arrows, dual-number points over local rings) are stated here, which is the right way round.

## C05 — §2.2(a) defines again the Néron model and `c_v` of DivisorClassesOnSurfacesOverFiniteFields §10.4 without saying how it differs

§10.4 of that roadmap, earlier in the merge order, defines a Néron model of an abelian variety over a base and the count `c_v(M)` in the same clauses, and §2.2(d) says the two notions agree. What §2.2(a) adds is the wider domain: any commutative group `A` over `Spec K`, and `c_v(G)` for any `X`-scheme `G`. One clause in (a) saying so ("for an abelian variety this is the Néron model and the count of DivisorClassesOnSurfacesOverFiniteFields §10.4; here `A` is any commutative group and `G` any `X`-scheme") lets a reader see that there is one notion with one owner for abelian varieties.

## C06 — The first Check of (A1) calls the case `R = O_(S,s)` "the mapping property for `Spec O_(S,s)`"

`Spec O_(S,s) → S` is not smooth (it is not locally of finite type), so this is not an instance of the mapping property of NeronModelsAndSemistableAbelianVarieties §1.1. The case `R = O_(S,s)` of (A1) is the compatibility of the Néron model with localisation at `s`. Say that (line 930).

## N01 — Stacks 02G1 supports the local freeness and the rank in §3.4(a), not the basis

Lemma 29.35.12 (02G1) says `Ω_(X/S)` is finite locally free of rank the fibre dimension; the basis `dz_1, …, dz_r` in étale coordinates comes from the route (SchemeAndStackFoundations §0.8 and Mathlib). Moving the locator one sentence up (line 639) would attach it to what it proves.

## N02 — The `*Needs:*` line of §1.1 holds a remark

"(for the second route of (i))" at line 280 is commentary inside a needs paragraph; the Dependencies paragraph of the layer already says it.

## Questions for the author

- For the second repair of R01: the design's report gives Bosch–Lütkebohmert–Raynaud §6.4, Theorem 1 for quasi-projectivity over a Dedekind base. The book is paywalled and I could not open it; is that the locator, and are its hypotheses (a normal Noetherian base of dimension at most one, a smooth group scheme of finite type) the ones you would state?
- (A3) is a statement about every smooth group scheme over every base. The filed text places it in NeronModelsAndSemistableAbelianVarieties after §1.11 and the design follows it, which I do not question. Would GroupSchemesOverABase Layer 5 (smooth group schemes over a base), also on main, be the layer a reader would look in? No change is asked.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1(a) end maps | `ι_∞(T + T⁻²)`; `ℤ → 𝔽_3` on `2T − T⁻¹` | `T⁻¹ + T²`; `ι_∞` then reduce: `2T⁻¹ − T ↦ 2T⁻¹ + 2T`; reduce then `ι_∞`: `2T + 2T⁻¹ ↦ 2T⁻¹ + 2T` | both sides equal | none |
| §1.1(b) ends and Tau Ceti's `infinity` | pinned `projectiveLine.infinity`, `torusInclusion` | `infinity = infinitySection`, docstring "the point `[0 : 1]`", outside the chart of index 0; `torusInclusion = Spec(toLaurent) ≫ polynomialChartι R 1` | `infinity` is the zero of the chart-1 coordinate, the end `0` of the design | none |
| §1.1(c) over-covers | identity cover, torus minus `T = 1`; Frobenius `[X₀^p : X₁^p]` | pull-back of torus is the torus ≠ `U_s`; preimage of torus = torus, `d(T^p) = 0` | definition separates cartesian from commutative; non-étale over-cover exists | none |
| §1.1(d)(i), first route | `D = ∅`; `k = 𝔽_(p²)` | Kedlaya's hypotheses: `X` over `𝔽_p` geometrically reduced, pure dimension 1, not geometrically connected (not required); `f⁻¹(torus) ⊆ f⁻¹(ℙ¹ ∖ ∞)` misses `D` | holds | none |
| §1.1(d) lemma | `x = T`, `n = 1` on `ℙ¹`; `n = 0` | `a ↦ a^p − a = 0` for `a ∈ 𝔽_p`; `α ∈ 𝔽_(p²) ∖ 𝔽_p ↦ α^p − α ≠ 0`; pole at `∞` goes to `∞`; `AS_0 = 0` | both hypotheses needed, statement holds | none |
| §1.1(d)(ii) and the Summary's wording | `k = 𝔽_4` | all `deg v` even | (ii) holds; "every large degree" fails | C01 |
| §1.1(d)(ii′) | `Y = Spec 𝔽_q`; `Y` a curve, `V` open | one closed point, `#κ = q`; `V` minus finitely many closed points still contains the generic point | hypothesis on a non-closed point needed and sufficient | none |
| §2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a` | Frobenius `−1` on `ℤ/5`: fixed `{0}`, orbits `{1,4}`, `{2,3}`: `c_v = 1`, 3 components over `κ(v)`, 5 geometric; `2`; `1` | definition counts fixed geometric components | none |
| §2.2(a) mapping property | `𝔾_(m,X)`, `T = X` | a nonconstant `t ∈ K^×` is not in `Γ(X, O_X)^× = k^×` | no Néron model | none |
| §2.2(b)(1) | `A = Spec K`; `E₀ × K` | `N = X`; `N = E₀ × X` | holds; route NeronModelsAndSemistableAbelianVarieties §§1.9, 1.5 resolves | none |
| §2.2(b)(2) | `A = E₀ × K`; `dim A = 3` | H-projective; route needs a smooth projective model of a fourfold, "given (R₀)" | true, but no unconditional route | R01 |
| §2.2(b)(3) | closure of `A` in `ℙⁿ_X` | integral, dominant over a Dedekind scheme, so flat; spread out group law; unique isomorphism with `N ×_X U` | holds | none |
| §2.2(b)(4) | `R = Ô_v`; `R = O_v`; `R ⊂ K_v(√ϖ)`; `K = 𝔽_p(T)`, `ϖ = T` | `m_v R = m_R` in the first two; `m_v R = m_R²`, `v_R(√ϖ) = 1` odd against `v_R(q) = 2`, point not in `R^×·q^ℤ`; `[K : K^p] = p`, `F[x]/(x^(p^m) − ϖ)` Eisenstein | index one needed; `φ` regular; holds given (A1) | C02, C03 |
| §2.3(b)–(c) | constant `A`; `N` with a disconnected fibre; split `I_n` at one place | `G = N`, cokernel `0`; `N` not good; cokernel embeds in `ℤ/n` | holds; quasi-projectivity inherits R01 | R01 |
| §3.4(b) direction of the dual | vector group of `O(1)` on `ℙ¹` | `Lie = O(1)`, `ω = O(−1)`; `χ = 2` against `0` | Lie, not ω | none |
| §3.4(c) | `𝔾_m`; `E₀ : y² = x³ − x` over `𝔽_3`; `μ_p`; `(ℤ/2)_X`; trivial group, `E = ∅` | `χ = 1 − g`, `vol_v = (q_v − 1)/q_v`; points `(0,0), (1,0), (2,0), O`: `4`, `vol_v = 4/3`, volume over two places `3·16/9 = 16/3`; `1/q_v`; `2`; `1` | all Checks true; no division by zero (`#Lie_v ≥ 1`) | none |
| (A1) | `R = O_(S,s)`; index two; descent step | regular; `R/m_s R = R/m_R²` not reduced; `F = colim B_i ⊗ K`, `T′` smooth over an open of `S` | holds; Check worded loosely | C06 |
| (A2) | good reduction everywhere; Tate curve over a complete discrete valuation ring, `ord q = n` | `T = ∅`, index `1`; quotient `ℤ/n` | holds | none |
| (A3) | `𝔾_m`; finite étale; `μ_p` over `𝔽_p` | rank `1`; `0`; `e^*Ω¹` of rank `1` against relative dimension `0` | smoothness needed; holds | none |

## Verified sound

- Principles: no algorithm, no `set_option`, no sorry'd data (no Lean file at this stage), no machine path or pull-request number in the README, the plan or the manifest; no upward or cyclic supply.
- Sources, sampled targets §§1.1, 2.2, 2.3, 3.4: Stacks, Morphisms, Definitions 29.41.1 (01VW) and 29.44.1 (01W8), Lemmas 29.35.12 (02G1) and 29.44.7 (01WE) read at `Stacks` lines 4233–4240, 4637–4642, 3148–3151, 4697, each stating what is cited; Groupoids, Lemma 39.6.3 (047I) located at its tag. OAI26TCD: §1.2 on p. 2 (line 70), §13.2.1 on p. 64 (line 3170), Definition 13.6 and the proof of Lemma 13.7 on p. 65 (lines 3215, 3240). OAI26lib: the class `Neron` of NeronModels/Spec.lean has exactly the four fields of §2.2(b), and the closed terms `Neron.functionBSD`, `NeronIdentity.functionBSD`, `BaseTools.functionBSD` of Assembly/BirchSwinnertonDyer.lean take what §§1.1, 2.2, 2.3 say they take.
- Library declarations opened at the pins (name and file): `TauCeti.AlgebraicGeometry.Neron.NeronMappingProperty` (Neron/MappingProperty.lean), `NeronModel`, `extendHom`, `existsUnique_iso` (Neron/Model.lean), `grpObj`, `existsUnique_grpObj_isMonHom`, `isCommMonObj`, `homMulEquiv` (Neron/GroupLaw.lean), `baseChange`, `restrict` (Neron/BaseChange.lean), `projectiveLine`, `polynomialChartι`, `infinity` (ProjectiveSpectrum/ProjectiveLine/Basic.lean), `torusInclusion` (ProjectiveLine/Scaling.lean), `TauCeti.Excellence.RegularAlgebraMap`, `Derivation.cotangentDualBaseChangeEquiv` (Tangent/Lie/BaseChange.lean), `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (Cohomology/EulerCharacteristic.lean; the sum over `i < n`, so `n = 2` on a curve), `Scheme.Modules.Cohomology`, `Scheme.relativeDifferentials`, `FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials`, `relativeDifferentialsGenericStalkEquiv`, `geometricallyConnected_of_section`, `ext_of_genericFiberι_eq`, `IsProjective`, `AbelianVariety`, `AbelianScheme`; Mathlib `isCommMonObj_of_isProper_of_geometricallyIntegral`, `KaehlerDifferential.exact_mapBaseChange_map`, `IsDedekindDomain.flat_iff_torsion_eq_bot`, `FiniteField.pow_card_pow`, `FiniteField.nonempty_algHom_of_finrank_dvd`. All exist.
- Supplier citations resolved, 31 sections: NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.11, 2.1, 2.2, 6.4b, 6.4d (the last Check of §1.1 is the split Tate curve the design uses); GroupSchemesOverABase §0.2; SchemeAndStackFoundations §§0.8, 0.9, 0.15, 0.21, 2.5, 2.6, 3.8, 4.13 with the named results; StableReduction §0.1; AlgebraicCurves §§5.6, 12G; PadicDifferentialEquationsAndRigidCohomology §RD.5.6; DerivedDeRhamCohomology §0.23 (C02); FunctorOfPoints §5.1; JacobianChallenge §E.2; AbelianSchemesAndArithmeticModuli §A1.3; and, at the heads of their open pull requests, DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4, 10.6, DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, ResolutionInPositiveCharacteristic §§8.1, 9.2.
- Planned additions (A1)–(A3): each is general, its supplier is on main, the named layers exist and end at §1.11 and §2.9, and no roadmap, Mathlib or Tau Ceti states it (base change is stated for étale maps in §1.10 and smooth maps in Tau Ceti; the index statement only over rings of integers in §6.4b; the Lie bundle for abelian schemes, semi-abelian schemes, Néron models and `p`-divisible groups). Each is listed under its supplier as a section the package adds.
- Duplication audit: no roadmap states quasi-projectivity of Néron models; the Néron model and `c_v` of §2.2(a) meet DivisorClassesOnSurfacesOverFiniteFields §10.4 (C05).
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, ResolutionInPositiveCharacteristic, NeronModelsAndSemistableAbelianVarieties, SchemeAndStackFoundations, JacobianChallenge; shared objects: bases, places, windows, covers (owner DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, cited); Néron models of abelian varieties over a base and `c_v` (owner DivisorClassesOnSurfacesOverFiniteFields §10.4 for the statement file's form, this roadmap for the general form, C05); the mapping property, marked models, identity model and component group (owner NeronModelsAndSemistableAbelianVarieties, cited); `χ(B, Lie 𝒜)` (DivisorClassesOnSurfacesOverFiniteFields §4.5 for the Néron model, this roadmap for every smooth commutative group, said in §3.4).
- Dependency check: `candidate: NeronModelsAndHeights is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII`; `depcheck: 179 roadmaps, 1074 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: citations of the four roadmaps not on main read at the heads of the pull requests that add them; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).
- Headlines (from the Summary): Néron models over a base (§2.2(b)), identity models (§2.3(c)), covers étale over the torus and places of large degree (§1.1(d)). No Lean file exists at the design stage; this lane does not elaborate.
- Downstream use: the class of Néron models §2.2(b), 7 clauses: base → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; abelian variety over `K` → Conventions, Tau Ceti `AbelianVariety`; Néron model → §2.2(a), NeronModelsAndSemistableAbelianVarieties §§1.1–1.2; (1) → §§1.9, 1.5 there; (2) → no unconditional provider (R01); (3) → SchemeAndStackFoundations §§0.8, 0.9 and NeronModelsAndSemistableAbelianVarieties §§1.4, 1.8, 1.10; (4) → planned (A1), SchemeAndStackFoundations §§0.15, 0.21, DerivedDeRhamCohomology §0.23.
- Downstream use: existence of identity models §2.3(c), 7 clauses: `G` and the open immersion → GroupSchemesOverABase §0.2; good → SchemeAndStackFoundations §0.8; quasi-projective → §2.2(b)(2) (R01); arrow `c` and lifting → base change in §0.2; unique extension → §2.2(a), NeronModelsAndSemistableAbelianVarieties §1.5; injectivity → `homMulEquiv`; finite cokernel → planned (A2).
- Downstream use: `volume(G, E)` of §3.4(c), as FunctionFieldLeadingTerms takes it, 6 clauses: `q` and places → base; `Lie G` → §3.4(b), planned (A3); `Hⁱ` and its dimension over `k` → Tau Ceti `Cohomology`, SchemeAndStackFoundations §§2.5, 2.6; `χ(G)` → §3.4(c), `eulerCharBelow` at `2`; `Lie_v(G)` → dual numbers, FunctorOfPoints §5.1; `Nat.card` and the finite product → Mathlib.
- Source independence: 10 passages compared with 3 sources (Stacks 5, OAI26TCD 4, OAI26lib 1), one shared (R02: 9 consecutive words, OAI26TCD line 3240); largest share OAI26lib, about 38 of 50 locators (file names of its folders); contents compared with OAI26lib as far as the folder names the README lists: independent (three layers by object, the volume file of its Néron folder placed with the Lie bundle); its full directory listing was not opened.
- Research link: the Néron models, Tamagawa numbers and `q^χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields, as OpenAI (2026) state it, with Néron models after Bosch–Lütkebohmert–Raynaud (1990) and Kedlaya's finite projections; rests on the README's Summary and on OAI26TCD §1.2.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the classes, identity models, over-covers and volumes, carried by the OpenAI collection (github.com/openai/math, unrefereed). Field: arithmetic geometry. Néron models also in Bosch–Lütkebohmert–Raynaud, Springer 1990 (venue from the DOI record, text not opened). No author's own notions found. Fit: Tau Ceti has the Néron model and projective line carriers.
- Filed text: 12 sections compared; departures: R01. The filed citations of AbelianDualityAndLifting are carried in prose, with the notions used stated in this roadmap (C04); the filed ids of the three DivisorClasses roadmaps and of ResolutionInPositiveCharacteristic follow those texts to their present numbering, which I confirmed at their heads.

## Not verifiable

- BLR90, §1.2, Definition 1, p. 12 (the Néron mapping property): paywalled and recorded as uncertified; not opened.
- OAI26lib beyond NeronModels/Spec.lean and Assembly/BirchSwinnertonDyer.lean: the other files the provenance section names were not re-read; the host refused one request and I read the two files that carry the statement and the closed terms of the headline.
- Elaboration: not available (this lane does not elaborate), and the design has no Lean file.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the filed text reports that the LICENSE of github.com/openai/math is Apache 2.0 with the copyright placeholder unfilled, and that the Lean files carry no copyright line; OAI26lib and OAI26TCD are recorded as author-page sources.
- Not tested: OAI26lib has the largest share of the locators; only two of its files were read here, and its directory listing was not opened, so wording and arrangement were compared against it only through those two files and the README's own file list.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "174d83b53d9b629dae307835f293e9cceafc8c86", "job": "REV-DESIGN-NeronModelsAndHeights", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
