<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27487#issuecomment-7508591547 -->
Review (claude) of 7f5b06b

Verdict: needs_changes

**Source independence:** 14 passages compared with 10 sources (1.2 with Th 1.3 and Fa (2.26); 1.3 with Th 1.9; 1.5 with Fa (3.1)–(3.4) and BJ §1.1.4; 1.6 with BJ (1.1)–(1.2); 1.7 with Th 1.10; 2.2 with Th 1.11; 2.3 with Fa (3.14) and dF 2.6; 3.1 with MN (2.4.1) and BJ §1.1.1; 3.3 with HS 6.8.3; 5.2 with MN (2.4.9); 5.3 with JM §4.3 and BdFFU §2.2; 5.4 with BFJ16 Theorem 3.1), none shared beyond what a definition forces; largest share BFJ16, 41 of about 227 locators; contents compared with BFJ16 (§1 varieties over `S`, §2 analytification, models and model functions, §3 dual complexes, §§4–8 metrics): independent.

**Research link:** the layers state the limit theorems of Jonsson–Mustaţă (2012), Boucksom–Favre–Jonsson (2008, 2016) and Boucksom–de Fernex–Favre–Urbinati (2015) and the skeleta of Mustaţă–Nicaise (2015) on the spaces of Thuillier (2007) and Fantini (2018), used there for multiplier ideals, weight functions and non-archimedean Monge–Ampère theory; rests on the README's consumers section and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 5.2, "`Mon(η, α)` is a divisorial point exactly when `α` is a positive multiple of a rational vector" fails when the normalization of `Y` is not finite

   An implementer who states the fourth bullet of 5.2 at the generality of Layer 5 (`Y` Noetherian, regular only at the points of `Supp D`) states something false, because the notion of divisorial point it refers to (3.1, first sense) asks for a prime divisor on a *normal* integral scheme proper and birational over the component, and such a scheme need not exist.

   Let `A` be a one-dimensional Noetherian local domain with fraction field `F` whose integral closure is not a finite `A`-module (Akizuki's classical example), `π ≠ 0` in its maximal ideal, `Y = Spec A[t]` and `D = V(πt − 1)`. Then `A[t]/(πt − 1) = A[1/π] = F`, so `D` is one closed point `η`; `π` is a unit at `η`, so `𝒪_{Y,η} = F[t]_{(t − 1/π)}` is a discrete valuation ring: `Y` is Noetherian and regular along `D`, and `D` is a strict normal crossings divisor with one component. `Mon(η, 1)` is `exp(−ord_η)`, with the rational weight `1`. But if `g : Y′ → Y` were proper and birational with `Y′` normal and integral, `g_*𝒪_{Y′}` would be a coherent `𝒪_Y`-algebra whose sections are intersections of normal local rings of `F(t)`, hence the normalization of `A[t]`, which would then be finite; it is `Ā[t]`, which is not. So no point of `Y^ℶ` is divisorial in the sense of 3.1, and the "if" direction of the bullet fails. The "only if" direction (an irrational ratio gives a value group of rank two) is unaffected. The route itself produces the prime divisor on an iterated blow-up of stratum closures, which is regular near that divisor but not normal elsewhere.

   Smallest change, either of two. In the first definition of 3.1, let `E` be a prime divisor on an integral scheme `Y`, proper and birational over `(X_α)_red`, that is normal at the generic point of `E` (so `𝒪_{Y,E}` is a discrete valuation ring); when normalizations are finite this is the same notion, as 4.4 already observes ("normalization changing nothing at a discrete valuation ring"), and on the instance above `Y′ = Y`, `E = D` makes `Mon(η, 1)` divisorial. Or keep 3.1 and add to the fourth bullet of 5.2 "when the normalization of each component of `Y` is finite (for instance `Y` quasi-excellent)"; then the bullet makes no claim on the instance. Every later use (5.4–5.7, 4.4) is on quasi-excellent schemes or models over `R` and is not touched. The plan's entry for 5.2 ("divisorial iff rational up to scaling") changes with it.

2. **F02** (P2) In the route of 5.4, the coordinates of a quasi-monomial valuation do not in general extend to a log-smooth pair, so the step attributed to §7.7 and JM Remark 3.3 fails

   The last sentence of the route of 5.4 says that ResolutionOfSingularitiesCharacteristicZero §7.7, "preserving the points where the divisor of the coordinates is already strictly monomial, extends them to a log-smooth pair (JM Remark 3.3)". An implementer following it is stuck: a log-smooth pair must contain the exceptional locus in its divisor, and the coordinate divisor need not.

   Take `X = 𝔸²_ℚ`, `Y₀` the blow-up of the origin with chart coordinates `(u, w′ = w/u)` and exceptional curve `E = {u = 0}`, the point `p = (0, 0)` of that chart, and the coordinates `y₁ = u + w′`, `y₂ = w′` at `p`; let `v = val_{y,(1, √2)}`. The coordinate divisor `V(y₁y₂)` has strict normal crossings near `p` and does not contain `E = {y₁ = y₂}`. If `(Y, D)` is a log-smooth pair over `X` containing a neighbourhood `W` of `p` as an open subscheme, then `π` is not an isomorphism at the points of `E ∩ W`, so `E ∩ W ⊆ Supp D`, and `D|_W ≠ V(y₁y₂)`: no extension exists. JM Remark 3.3 has the same gap (it chooses a divisor that restricts to `D_W` and contains `Exc(π)`, `JM` line 784; see Source issues). The statement of 5.4 is true here by another argument: `v(u) = v(y₁ − y₂) = 1` and `v(w′) = √2`, and by the minimality of LocalUniformization §1.2 in both directions `v = val_{(u, w′),(1, √2)}`, which lies in `QM(Y₀, E + {w′ = 0})`.

   Smallest change: replace the sentence by a route that does not extend the given coordinates. One that uses only what the *Needs* line already lists: a quasi-monomial valuation attains the equality of LocalUniformization §6.3, and the construction in the converse direction of §6.3 (principalize the ideals `(fᵢ) + Jᴺ` by §7.7), applied to their product with an ideal cosupported on the locus where the modification is not an isomorphism, gives a log-smooth pair over `X` in whose divisor the `fᵢ` are monomials with unimodular exponent matrix, so that `v` is monomial for it. On the instance this returns a pair refining `(Y₀, E + {w′ = 0})`. I verified the failure of the present step and the truth of the statement on the instance; I did not verify the replacement route in general, so the author should check it against §6.3 as it stands.

**Summary.** All four findings and all eight lesser remarks of the first round are repaired, and the repaired passages survive a computed check. Two points still need a change: the divisoriality criterion of 5.2 is false on a Noetherian scheme whose normalization is not finite, and the route of 5.4 for "every quasi-monomial valuation lies in some `QM(Y, D)`" rests on a step that fails on an explicit blow-up of the plane. Both repairs are one sentence each. There are also two small corrections and one format note, none blocking.

## C01 — The fourth Check of 1.7 gives a reason that is false as written: a field may carry non-trivial absolute values

"every local ring and residue field is `k`, which carries only the trivial absolute value" is not true of `k = ℚ` read literally (the `2`-adic one). What the Check uses is true: a seminorm on `k` bounded by `1` is trivial (`p(λ)p(λ⁻¹) = 1` with both factors at most `1`), and an absolute value on `κ(ξ) = k` extending the trivial one of `k` is trivial. Say that instead; the conclusion (`i_X` is a bijection of two countable discrete sets) stands.

## C02 — In 2.2, the comparison with the valuative points of AdicCoefficientsAndComparisonsPartII §PA.1.3 holds for quasi-compact `X` only

2.2 is stated for locally Noetherian `X` and says that its triples are valuative points "in the sense of" §PA.1.3. That section works with a pointed scheme, which its Layer PA.1 defines with `X` quasi-compact and quasi-separated. A locally Noetherian scheme is quasi-separated but need not be quasi-compact (the disjoint union of 1.7's Check). Add "for `X` Noetherian" to the parenthesis; the valuative description itself does not need the supplier and is unaffected.

## N01 — The manifest's `locator` fields omit a few items the README cites: MN Propositions 2.4.11 and 3.1.9; Fa (3.13); BFJ16 Lemma 1.4, §§2.1, 3.2 and Remark 3.3; BJ Example 2.5. Add them so the manifest lists every cited place.

## Repairs of the first round

| First-round remark | Repaired passage | Status |
|---|---|---|
| F01, 1.7 properness criterion | "it is bijective when `X` is proper over `k`, and, for `X` of finite type over `k`, only then"; route through a Nagata compactification; Check `⊔_ℕ Spec k` | repaired (wording of the Check: C01) |
| F02, 3.3 finite Rees test | "Moreover, if `Z` is quasi-compact (for instance `X` Noetherian), it suffices to test the finitely many points…"; Check `⊔_ℕ 𝔸²_k` | repaired |
| F03, 5.3 retraction | "Assume moreover that distinct irreducible components of `Y` are disjoint (for instance `Y` normal, or regular)"; same hypothesis on `Y′`; Check on `uw = 0` | repaired |
| F04, second owner | "also planned, for normal crossing divisors on smooth varieties over a field, by LogCalabiYauPairs (compared below)"; comparison Checks in 5.1 and 5.2; the clause saying why the Noetherian statements are kept | repaired (as a kept variant with its difference stated; the ownership of the common range is for the humans, below) |
| C01, 2.2 | "a morphism `Spec V → X` extending the canonical morphism `Spec κ(ξ) → X`" | repaired |
| C02, 4.3 | "proper models exist and are directed"; existence in the route; §G.2 in *Needs* | repaired |
| C03, 4.4 | the chain §12.7, §8.1, §0.21, §11.2 (d), §12.7 (a) in the route and *Needs* | repaired |
| C04, 1.5 and Scope | "is, over a trivially valued field, the action restricted to those analytifications" | repaired |
| C05, 1.1 | "compactness and Hausdorffness of the first bullet and the pull-back of the second are §§0.7–0.9 there, applied to this norm" | repaired |
| C06, §0.22 contract | "Hausdorff and compact for proper `X`, the only case used here" | repaired |
| N01, N02 | no line over 110 characters; dF venue "371 (2019), no. 5, 3593-3626" | repaired |

The repaired pattern "a missing finiteness hypothesis" was looked for in every other section; R01 is the one further instance found.

## Questions for the author

- 5.6, first instance: BFJ08 Proposition 1.14 is stated there for Cartier divisors and primary ideals of the local ring at a smooth point. Is the group "of exceptional `ℤ`-divisors" meant on all simple modifications above `0`, including those not dominating the blow-up of `0`? I did not compare the two colimits.

## Verified sound

**Dependency check.** Output of the direction check on the design README:

    candidate: NormalizedLinksAndModelFunctions is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 46 roadmaps, 207 edges, 0 problem(s)

No UPWARD and no CYCLE line. No gap is declared and none is needed.

**Supplier citations, resolved again at the present heads (all found where cited).** On main: TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7, 0.8, 0.9, 0.15, 0.19, 0.22 (read: Hausdorff compact for proper `X`, locally finite type by gluing), 0.23, 0.28, 0.31, 6.1, 6.4, and the node length `v(a)` of its Conventions; SchemeAndStackFoundations §§0.21, 4.11, 4.12, 4.17 (read: `SNCData`, `IsTransverse`, regular at the points of `D`); ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7 (read); ArakelovGeometryAndAbelianHeightsPartII §2.4 (read: dense divisorial points for a positive-dimensional quasi-projective variety over a trivially valued field) and §7.6 (1) (read, with its `ℚ₂`, `a = 2` Check); AdicCoefficientsAndComparisonsPartII, the paragraphs 1.3 and 1.7 of Layer PA.1 (read: pairs `(O, g)` extending `ε`; `Val_K(X)′`); LocalFieldsRamificationPartII §5.1 and its paragraph 5.2; EtaleCohomologyFoundations §G.2; AdicSpacesPartIII R2.8 (*good-reduction-locus*) and R2.3; StableReduction §1.4 (read); DiamondsAndVStacks §D5.13; ClassicalAdicEtaleCohomology §2.4; AlgebraicModuliForArithmeticGeometry §7.10.2. At their open heads: IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1 (c), 7.3 (c), 7.4, 8.1, 11.2 (d), 12.1, 12.2, 12.7 (a) (7.1, 7.3, 11.2 and 12.7 read); LocalUniformization §§1.1, 1.2 (read: weights in `ℝ_{≥0}^d`, minimality), 2.2, 2.5, 6.3 (read); ConeComplexesAndSubdivisions §§1.1, 1.2, 1.3 (read: integral slicing functions positive off zero, which `ℓ = Σ wᵢ` is), 3.3, 5.1; LogCalabiYauPairs §§3.1–3.3 (read in full for the comparison Checks). 17 roadmaps, about 65 section citations. LocalUniformization and ConeComplexesAndSubdivisions are earlier in the merge order; LogCalabiYauPairs is compared, not consumed.

**Library declarations opened at the pins** (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`). Mathlib: `MulRingSeminorm`, `MulRingSeminorm.ext` (`Analysis/Normed/Unbundled/RingSeminorm.lean`); `ContinuousMap.sublattice_closure_eq_top` (`Topology/ContinuousMap/StoneWeierstrass.lean`); `Set.SeparatesPointsStrongly` (`Topology/ContinuousMap/Algebra.lean`); `AlgebraicGeometry.Scheme.IdealSheafData` (`AlgebraicGeometry/IdealSheaf/Basic.lean`); `AlgebraicGeometry.Scheme.Hom.normalization` (`AlgebraicGeometry/Normalization.lean`); `Hom.stalkMap`; the three `eq_valuativeCriterion` statements (`AlgebraicGeometry/ValuativeCriterion.lean`); `IsLocallyNoetherian`, `IsAffineOpen`, `IsClosedImmersion`, `IsOpenImmersion`; `AdicCompletion`, `IsDiscreteValuationRing`, `ValuationSubring`, `LocalSubring.exists_le_valuationSubring`, `Real.rpow`, `Topology.IsInducing`, `SSet`, `SimplexCategory`. Tau Ceti: `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal` (`RingTheory/Valuation/Center.lean`); `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `isProper_blowupToBase` (`AlgebraicGeometry/Blowup/IdealSheaf.lean`); `isEffectiveCartier_comap_blowupToBase` (`AlgebraicGeometry/Blowup/ExceptionalDivisor.lean`); `TauCeti.AlgebraicGeometry.IsNormalScheme` (`AlgebraicGeometry/Scheme/Normal.lean`). 30 names, all present. No backticked name is presented as this roadmap's own, as is right at the design stage.

**Sources, the seeded sample (1.2, 1.3, 1.4, 1.5, 1.7, 2.1, 2.2, 2.3, 3.1, 3.3, 5.1, 5.2, 5.3, 5.4, 5.6).** Read at their locators and found to support the statements: Th Proposition et Définition 1.3 with its proof, Remarque 1.4 (1), Proposition 1.5 (1)–(2), Proposition 1.6, Définition et Proposition 1.7, Remarque 1.8, Proposition 1.9 (1)–(3), Proposition 1.10 (1)–(3) with its proof, Proposition 1.11 with its proof, the anticontinuity used in the proof of Proposition 1.12, Définition et Proposition 4.4 (1)–(2); Fa (2.17), (2.21), (2.22), (2.23), (2.26), (2.27), (3.1)–(3.6), (3.10), (3.11), (3.13), (3.14), (3.15); dF §2.2, Definition 2.4, Lemmas 2.5, 2.6, 2.7, 2.8, Proposition 2.9; BBT §2.4.2, Proposition 4.5.1; BJ §§1.1.1–1.1.5 with (1.1)–(1.3); HS Theorem 6.8.3, Definition 10.1.1; JM §1.3, Proposition 3.1, Definition 3.2, Remarks 3.3, 3.4, 3.8, 3.9, §4.2, Lemmas 4.5, 4.6, 4.7, §4.3, Corollaries 4.8, 4.10, Theorem 4.9, Remark 4.11; MN (1.9.1), (2.2.1), (2.2.2), (2.2.5), (2.4.1), (2.4.2), Lemma 2.4.4, Proposition 2.4.6, (2.4.8)–(2.4.10), Propositions 2.4.11, 2.4.12, (3.1.2), (3.1.3), (3.1.5), Propositions 3.1.4, 3.1.6, 3.1.9; BFJ16 Definition 1.1, §2.4, Theorem 3.1, Corollary 3.2, Remark 3.3, Definition 3.4, Lemma 3.5, Propositions 3.6, 3.12, Corollary 3.9; BFJ08 §§1.4, 1.5, 1.6, Lemmas 1.6, 1.10, Propositions 1.11, 1.14, Theorem 1.13; BdFFU §2.2, Definitions 2.1, 2.2, (2.2), Theorem 2.3, Proposition 2.4. The author flagged no locator as unverified. The four announced corrections of sources (Th 1.10 (2), Th 4.4 (2), BdFFU 2.4 (b), JM Remark 4.11) are right. No README locator is a page marker or a line of an extraction.

**Adversarial table** (sampled targets, headlines, repaired passages, and the targets the findings touch).

| Statement | Instance | Computed | Result |
|---|---|---|---|
| 1.2 gluing, `V^ℶ ⊆ U^ℶ` | `U = Spec k[u]`, `V = D(u)` | centre `{p < 1}` misses `u` iff `p(u) = 1`: closed set `{|u| = 1}` | holds |
| 1.2 quasinet Check | line with origins `0ₙ` | `x_r` centred at `0ₙ` tends to `σ(η)` as `r → 1` inside `Uₙ^ℶ`, for every `n > N` | holds |
| 1.3 anticontinuity | `𝔸¹`, `Z = {0}` | `c⁻¹(0) = {|u| < 1}` open | holds |
| 1.3 existence of `(s, c) = (ξ, ζ)` | `ζ = ξ`; `ζ ≠ ξ` | `σ(ξ)`; a discrete valuation ring dominating the local domain (supplier §7.1 (c), read) | holds |
| 1.4 closed immersion | `Spec k → 𝔸¹` at `0` | image `{p : p(u) = 0} = {σ(0)} = s⁻¹(0)` | holds |
| 1.5 fixed points | `x_r`, `t = 2`; `σ(ξ)` | `x_{r²} ≠ x_r`; values in `{0, 1}` fixed | holds |
| 1.7 injective iff separated | doubled origin; `𝔸¹` | twins have one image; discrete valuation rings suffice for the criterion on a locally Noetherian scheme | holds |
| 1.7 bijective, finite type ⇒ proper | `𝔸¹ ⊆ ℙ¹`, `ζ = ∞`; `⊔_ℕ Spec k` | `e^{t·deg}` has `|u| > 1`, not in the image; bijection, not of finite type, no claim | holds |
| 2.1 completion | `k[u]`, `(u)` | `x_r ↦ r^{ord}` on `k[[u]]`; `σ(η)` has `|u| = 1`, outside the tube | holds |
| 2.2 valuative points (repaired) | `𝔸¹`, `V = k[u]_{(u)}`, `u ↦ u²` | `|u| ↦ r²`: two triples for `x_{r²}` under the weak condition, one under the stated one | holds |
| 2.3 partial slice | `t` vanishing on `Z`, `|t|(x) = r` | `r > 0` gives `s(x) ∉ V(t) ⊇ Z`; `c(x) ∈ Z`: `x ∈ T(X, Z)` | holds |
| 2.3 functoriality | `f⁻¹(Z′) = Z` | `c(fx) = f(c x) ∈ Z′`; `s(x) ∉ f⁻¹(Z′)` | holds |
| 2.3 two slices | `(2, 1)` on `𝔪`, `(u, w²)` | `min(2, 1) = 1`; `min(2, 2) = 2`; rescaled `(1, 1/2)` | holds |
| 3.1 `x_E` | blown-up node of `xy = ϖ` | `N_E = ord_E(x) + ord_E(y) = 2`, `v(x) = v(y) = 1/2`, `v(ϖ) = 1` | holds |
| 3.1 / 5.2 divisorial iff rational | `Y = Spec A[t]`, `A` not N-1, `D = V(πt − 1)`, weight `1` | `D = Spec F`, `𝒪_{Y,η}` a discrete valuation ring; no normal proper birational model (normalization `Ā[t]` not finite) | **fails**, R01 |
| 3.3 criterion (⇐) | minimal prime `P`, discrete valuation ring centred in `V(I)` | `P ∉ Z`, centre in `Z`: a point of `T(X, Z)`; centre off `V(I)`: `IV = V` | holds |
| 3.3 finite test (repaired) | `𝔸²`, `𝔪`, `J = (u)`; `⊔_ℕ 𝔸²`; `Z = ∅` | `ord_𝔪`: `1 ≥ 1`, `u ∈ 𝔪`; `Z` not quasi-compact, no claim; `I = 𝒪` | holds |
| 4.3 existence (repaired) | `Spec K`; `ℙ¹_K` | `Spec R`; `ℙ¹_R`; closure has generic fibre `X` since `X` is closed in `𝒳̄_K` | holds |
| 4.4 route (repaired) | `ord_E` over `0 ∈ 𝔸²` | `trdeg_k κ(V) = 1`, `trdeg_k κ(𝔪) = 0`, `ht 𝔪 = 2`: `1 − 0 = 2 − 1`, divisorial for `A`; `A` Nagata, so §12.7 (a) applies | holds |
| 5.1 order dependence | chain of three | `1<2<3`: vertex 2 is a `d₀` and a `d₁`; `2<1<3`: none is | holds |
| 5.1 against LogCalabiYauPairs §3.1 | `V(xyz) ⊆ ℙ²`; two curves meeting twice | 3 vertices, 3 edges, one vertex `0` of the cone on both sides; 2 vertices, 2 edges | holds |
| 5.2 against §3.2 | weights `(2, 1)` on `V(uw)` | `v(u + w) = min(2, 1) = 1` on both sides | holds |
| 5.2 slice | `xy = ϖ`, `a = (1, 1)` | `α₁ + α₂ = 1 = v(ϖ)`; midpoint `(1/2, 1/2)` | holds |
| 5.3 inequality | coordinates `(u, w − u)`, weights `(1, 2)` | `v(w) = 1`, `ρ = Mon(1, 1)`, `1 < 2` on `w − u` | holds, direction `≤` |
| 5.3 with disjoint components (repaired) | centre off `Supp D` on a non-reduced or singular component | unique minimal prime at `c(x)`: a germ outside it has value `0` at the zero cell, a germ inside it is nilpotent, value `∞` on both sides | holds |
| 5.3 compatibility | `h⁻¹(Supp D) ⊆ Supp D′` | `v(h^*Dᵢ)` preserved by `ρ′`; so `J(c)` is the same at `h^ℶx′` and `h^ℶρ′x′`, and both centres lie on one component of `D_J` | holds |
| 5.4 route, quasi-monomial ⇒ `QM(Y, D)` | blow-up of `𝔸²_ℚ`, `y = (u + w′, w′)`, `α = (1, √2)` | `E = {y₁ = y₂} ⊄ V(y₁y₂)`: no extension; `v = val_{(u, w′), α}` | route step **fails**, R02; statement holds |
| 5.4 BFJ16 item | SNC model | `Σ bᵢ v(Eᵢ) = v(ϖ) = 1`; `log|𝔞| ≤ log|𝔞| ∘ p` is `v ∘ ρ ≤ v` | consistent with 5.3 |
| 5.5 Check | second blow-up at `E ∩ {w′ = 0}` | `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`, `a_{E′} = min(1, 2) = 1` | holds |
| 5.6 limit | regular curve, closed point; `Z = ∅` | only the identity resolves, slice one point; slice and every `Δ` empty | holds |
| Headline 1 | `Z = X`; `(𝔸¹, 0)` | `T = ∅`; one orbit, slice `{x_{1/e}}` | holds |
| Headline 2 | `(u², w²)`, `J = (uw)`, `(u)` | `a + b ≥ 2 min(a, b)`; `1 < 2` at `(1, 1)` | holds |
| Headline 4 | `X = Spec K`; flag ideal of the constant `1` | `𝒟 = ℚ` dense in `ℝ`; `max_λ` attained, value `1` | holds |

**Downstream use.**

- Downstream use: the normalized link is compact, Hausdorff, a slice, and invariant (first headline; the plan's consumers on toroidal models), 7 clauses: Noetherian `X` → Mathlib; closed `Z` → Mathlib; `X^ℶ`, `c`, `s` → 1.2, 1.3; scaling → 1.5; `T(X, Z)` and its quotient → 2.1, 2.3; `v(𝔞)` → 1.6 on Mathlib's ideal sheaves; proper `f`, an isomorphism over `X ∖ Z` → 2.2 with Mathlib's valuative criteria.
- Downstream use: the limit theorem for a pair (third headline), 7 clauses: quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21; `X ∖ Z` regular and dense → hypothesis; log resolutions and their order → 5.5 on ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; dual complex → 5.1; monomial points → 5.2 on LocalUniformization §1.2; retractions → 5.3 (log resolutions are regular, so its new hypothesis holds); the homeomorphism → 5.6.
- Downstream use: skeleton and retraction of an sncd-model in every residue characteristic (the plan's first consumer), 5 clauses: model → Conventions, 2.4; `Sk(𝒳)` → 5.2, 5.4; `|Δ(𝒳_k)|` → 5.1; `ρ_𝒳` with its inequality → 5.3; morphisms of models → 5.3, third bullet. R01 does not touch it: a model is excellent.

There is no Lean file at the design stage; this lane does not elaborate.

**Duplication audit.** By object: seminorms bounded by one against TropicalAndBerkovichArithmetic §0.1 (now derived from it in 1.1); analytification and formal model functions against its §§0.22, 6.1, 6.4 (cited; neither density theorem implies the other); dual graphs against StableReduction §1.4 and hybrid dual complexes against TropicalAndBerkovichArithmetic §0.23 (compared); valuation rings with a centre against AdicCoefficientsAndComparisonsPartII Layer PA.1 (imported); monomial valuations against LocalUniformization §1.2 (imported, not restated); dual complexes, cone complexes and stratum blow-ups against LogCalabiYauPairs §§3.1–3.3 (compared, with the difference stated). Neither pinned library has a Berkovich space of a scheme, a dual complex of a divisor or a skeleton. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision.

Overlap check: read LogCalabiYauPairs, LocalUniformization, TropicalAndBerkovichArithmetic, AdicCoefficientsAndComparisonsPartII, AdicSpacesPartV; shared: the dual complex and cone complex of a strict normal crossings divisor, its monomial valuations and stratum blow-ups, stated here on Noetherian schemes and by LogCalabiYauPairs §§3.1–3.3 on smooth varieties over a field, each saying so (owner of the common range: for the humans, below); monomial valuations of regular local rings, owner LocalUniformization §1.2; the spectrum of a trivially normed ring, owner TropicalAndBerkovichArithmetic §§0.1–0.9; nothing shared with the other two.

**Completeness and organisation.** Every target has its hypotheses, a locator and a *Needs* line agreeing with the plan (27 targets, 71 tests, no gap); every layer ends with Examples and Dependencies. The layers are named by their mathematics; Layer 5 needs 4.3 (the evaluation map of 5.4) and Layers 3–4 need 2.3–2.4, so the order is forced. No machine path, pull-request number or process word in the README; no line over 110 characters.

Source independence: 14 passages compared with 10 sources (1.2 with Th 1.3 and Fa (2.26); 1.3 with Th 1.9; 1.5 with Fa (3.1)–(3.4) and BJ §1.1.4; 1.6 with BJ (1.1)–(1.2); 1.7 with Th 1.10; 2.2 with Th 1.11; 2.3 with Fa (3.14) and dF 2.6; 3.1 with MN (2.4.1) and BJ §1.1.1; 3.3 with HS 6.8.3; 5.2 with MN (2.4.9); 5.3 with JM §4.3 and BdFFU §2.2; 5.4 with BFJ16 Theorem 3.1), none shared beyond what a definition forces; largest share BFJ16, 41 of about 227 locators; contents compared with BFJ16 (§1 varieties over `S`, §2 analytification, models and model functions, §3 dual complexes, §§4–8 metrics): independent.

Research link: the layers state the limit theorems of Jonsson–Mustaţă (2012), Boucksom–Favre–Jonsson (2008, 2016) and Boucksom–de Fernex–Favre–Urbinati (2015) and the skeleta of Mustaţă–Nicaise (2015) on the spaces of Thuillier (2007) and Fantini (2018), used there for multiplier ideals, weight functions and non-archimedean Monge–Ampère theory; rests on the README's consumers section and the sources read.

## Not verifiable

- The existence of a one-dimensional Noetherian local domain with non-finite normalization (R01) is taken from the classical literature (Akizuki's example); I did not open a text for it. The rest of the instance is computed.
- Locators outside the seeded sample were not opened this round: BBT §3.3.2; dF Propositions 2.12, 3.1, Lemma 2.13; Fa (4.6)–(4.8), (4.11); BJ §2.1 and Theorem 2.14; BFJ16 §§2.3, 2.5, Proposition 2.2, Corollaries 2.3–2.5; MN Proposition 3.1.7 (only its citation in the introduction was read); ACP, EGA1 (scope only). ZS2 is uncertified and cited for scope only.
- The printed versions of Fa, dF, BdFFU, BJ, BFJ16, MN, BFJ08 were not compared with the arXiv numbering cited; the README says which versions were read.
- No elaboration: there is no Lean file at this stage.
- Ownership against open pull requests was checked by object through the roadmap search and by reading the five closest roadmaps, not by reading every open roadmap.

## Source issues

- **Error** in Th at Proposition 1.10 (2), printed page 399: the source says `i_X` is an isomorphism onto `X^an` exactly when a locally algebraic `X` is proper; it should be restricted to `X` of finite type, an infinite disjoint union of points being a counterexample; affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), printed pages 443–444: the source says the incidence simplicial set is independent, up to canonical isomorphism, of the total order on the components; it should be claimed for the geometric realization only; affects a stated result.
- **Misprint** in BdFFU at Proposition 2.4 (b), printed page 6 of the arXiv version: the source says the retraction satisfies `r(ν)(𝔞) ≥ ν(𝔞)`; it should be `≤`, as JM Corollary 4.8 has it; affects a stated result.
- **Error** in JM at Remark 4.11, printed page 27 of the arXiv version: the source says divisorial valuations are dense in `Val_X` and in every `QM(Y, D)`; it should assume `dim X ≥ 1` and `D ≠ ∅`; affects a stated result.
- **Gap** in JM at Remark 3.3, printed pages 19–20 of the arXiv version: the source says a reduced divisor on `Y` restricts to `D_W` on `W` and contains the exceptional locus; it should assume that the exceptional locus meets `W` inside `D_W`; affects the proof.
- **Error** in HS at Theorem 6.8.3 (3): the source says that for Noetherian `R` the discrete valuation rings between `R/P` and `κ(P)` suffice; it should include the fields `κ(P)`, since for a field with `I = 0`, `r = 1` there are none; affects a stated result.

## For the human reviewers

- **Scope.** LogCalabiYauPairs §§3.1–3.3 (open) and 5.1, 5.2, 5.5 here both state dual complexes, monomial valuations and stratum blow-ups; on strict divisors over a field they coincide. Each now says so; which roadmap owns the common range is undecided.
- **Licence.** Eleven of the fourteen sources are recorded in `sources.toml` as `operator-local` copies (arXiv or journal texts; HS the authors' online version); the printed versions were not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7f5b06ba9b0d9cad1b8c198bd10e346775ce77a0", "job": "REV-DESIGN-NormalizedLinksAndModelFunctions~2", "model": "fable", "worker": "chris-x29"} -->
