<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26898#issuecomment-7501915750 -->
Review (claude) of 5dfb915

Verdict: accepted
Conditional on the announced gaps: `principalization-by-blowups`

**Source independence:** 17 passages compared with 9 sources (KK05, KK09, K00, C22, T24, JM12, MN15, HS06, NS14), none shared beyond what a theorem's hypotheses force (the longest run, seven words, is in the hypotheses of §7.3 against T24 line 392); largest share KK05, 15 of 98 locators in the layers; contents compared with KK05 (introduction, valuation independence, inertially generated function fields, valued rational function fields, the general case): independent, its sections 2–3 are imported from suppliers, section 4 is §§4.2–4.4 and section 5 is split between §3.5 and Layer 5, while Layers 0–2, 6 and 7 draw on other sources.

**Research link:** §§5.1–5.3 are the theorems of Knaf–Kuhlmann 2005 and Cutkosky 2022 on Abhyankar valuations; Layer 7 is Novacoski–Spivakovsky 2014 and Temkin 2024 on reduction to height one; §§1.2 and 6.3 are the monomial and quasi-monomial valuations of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted, conditional on its one declared supplier gap (`gap:principalization-by-blowups`). The finding of the fourth round (the proof route of Temkin's key lemma, §7.2) is repaired and the new route was recomputed here on three instances against T24 Lemmas 2.2.2, 2.2.4 and 2.2.6; the two small corrections and three format notes of that round are repaired as well. The fifteen sampled targets were read at their locators and agree with the sources, every supplier citation resolves where it is cited, and no statement failed on the instances computed below. There are no findings and no small corrections; three format notes, none blocking.

## N01 — The first Check of §7.2 uses "`D`" and "the pair is regular along `Y`", which the section does not define

The statement and route of §7.2 write `V(t₁⋯t_n)` throughout; "`D = V(y)`" and "the pair" in the Check (line 1076) are the source's notation. Writing "with `V(t) = V(y)` and `E = ∅`, `X` is regular and `V(y)` is a strict normal crossings divisor along `Y`" would keep the Check self-contained.

## N02 — §7.3 says "valuation … on an integral member of `𝒮`" where §§3.3 and 6.2 say "valuation with a centre on"

The two mean the same (a valuation of the function field with a centre on the scheme, part of the data when the scheme is not separated); one wording throughout would spare a reader the question. Line 1090.

## N03 — The route of §7.3 uses §0.1 and its *Needs:* line does not list it

"Decompose the valuation through a coarsening with centre `η` and the induced valuation on the closure `Y` of `η`" (line 1094) is §0.1 (the centre of the coarser valuation and the valuation induced on `R/p`); the *Needs:* line lists §§0.3, 3.3, 7.2. Layer 7 already depends on Layer 0, so no order changes; adding §0.1 makes the line complete.

## Questions for the author

- §5.6: as in the earlier rounds, only the arXiv text of KK09 was read. The statement here leaves out the residue clause of its Theorem 1.6 (see Source issues), so it does not depend on the published wording; does the journal version correct that clause?

## Verified sound

**Repairs of the fourth round, one by one.**

- F01 (route of §7.2), repaired. The route now reads "Put `C = A/(t₁, …, t_n)` and `W = Spec C`, which contains `Y` … Lemma 2.2.2 makes the prime of `C` cutting out `Y` the annihilator of a lift `c ∈ C` of a power `bˡ`. Blow up `V(t₁, …, t_n, a)` for a lift `a ∈ A` of `c`, and `V(t₁, …, t_n, a²)` for the second clause." This is T24's construction (T24 lines 319–326, 358–360). Each step was checked at the generality of §7.2: `tᵢ ∈ I` because their images lie in the maximal ideal of `A_I` and `I` is prime, so `W ⊇ Y`; `O_{W,η} = κ(η)`, so the finitely generated `J` is killed by some `s ∉ J` and `Y_b` is open in `W`, which is the hypothesis of Lemma 2.2.2 (T24 lines 230–235); `J = Ann(c)` prime with `c ∉ J` gives `J = Ann(c²)`, so Lemma 2.2.4 (i), (iii) (T24 lines 259–265) apply to `a` and to `a²`; the dimension count is T24 lines 336–340; the second clause is T24 lines 360–375.
- C01 (locator of §0.4), repaired: "(HS06 Theorem B.3.2 over the base ring `k`)" in the README and the same locator in the plan; the theorem (HS06 lines 18558–18560) gives `ht Q + trdeg κ(Q)/k = trdeg_k S` for `R = k`. The manifest and the References carry it.
- C02 (automatic domination), repaired: §1.3 "Here `S` dominates `R`: Cohen's dimension inequality with `trdeg_R S = 0` … gives `d = ht m_S ≤ ht(m_S ∩ R)`, so `m_S ∩ R = m`"; §2.4 "(`T` then dominates `R`, as in §1.3)". The supplier's §8.1 (b) is stated for every extension domain, as the argument needs. This is how HS06 states Theorems 8.8.1 and 14.5.2 (HS06 lines 7937–7939, 12568–12573).
- N01, repaired: the cone is the second Check of §7.2 and was recomputed (table). N02, repaired: the Conventions define separable through DefectOfValuedFields, Conventions, and both Mathlib classes exist at the pin (`Mathlib/FieldTheory/TranscendentalSeparable.lean`: `Algebra.IsSeparablyGenerated`, `Algebra.IsTranscendentalSeparable`). N03, repaired: "§3.1, Proposition 3.1; §3.2, Proposition 3.7".

**The repaired patterns elsewhere.** Annihilators and centres of the form `I + (aˡ)`: only §7.2. Automatic hypotheses of domination: §§3.5, 4.3, 5.2 concern a valuation ring over a ring of smaller or unconstrained dimension, where domination is a real hypothesis (the new Check of §1.3 is the instance). Unqualified "separable": §§3.4, 5.1, 5.2, 5.5, 5.6 all concern finitely generated extensions or a perfect base, as the Conventions sentence says.

**Dependency check** (output):

    candidate: LocalUniformization is not in the merge order yet; checked as if placed after IntegralClosureOfIdealsAndReductionsPartII (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 197 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Sources: the fifteen sampled targets, read at their locators.** The author flagged no locator as unverified.

- §0.2: HS06 Propositions 6.6.4 (segments and primes, line 5869) and 6.6.6 (height at most rational rank, with additivity used in its proof, lines 5923–5933). Supported.
- §0.4: HS06 Theorem B.3.2 (lines 18558–18560). Supported; the supplier's §8.1 (a) states the same equality.
- §1.2: JM12 Proposition 3.1 with (i)–(iii) (JM12 lines 859–876); MN15 Lemma 2.4.3 and Proposition 2.4.4 (MN15 lines 334–365). Supported; the extension beyond the two settings is the roadmap's, with its own route.
- §2.3: NS14 Lemmas 2.18, 2.19 (NS14 lines 574–593) and the list 2.12–2.17. Supported.
- §2.4: HS06 Definition 14.5.1, Theorem 14.5.2 and the first lines of its proof (lines 12563–12579). Supported. A56v Lemma 12 not read (uncertified).
- §3.1: NS14 Definitions 2.20–2.22 (lines 646–694). Supported.
- §3.2: NS14 Definitions 2.8, 2.11, Lemmas 2.9, 2.10 (lines 203–353); T24 Definition 2.1.6 (T24 lines 179–184). Supported; the equivalence is the roadmap's route.
- §4.3: KK05 §4, (NC), (V), Theorem 4.1 and cases (1)–(3) (KK05 lines 320–371, 511–529). Supported, with `dim A_q = dim R′ + ρ` and `A^{ρ+τ}_K` for `R = K`.
- §5.1: KK05 Theorem 1.1 (lines 105–109), Corollary 5.2 (622–625), Theorem 5.3 (634–646), Theorem 3.4 (271–278). Supported.
- §5.3: C22 Theorems 1.1–1.3 (C22 lines 76–107). Supported.
- §6.1: K00 Theorem 15.1 (K00 lines 2160–2162); ResolutionOfSingularitiesCharacteristicZero §7.5 on main. Supported.
- §6.3: JM12 §1.2 (line 342), §3.2 and Proposition 3.7 with its proof (lines 1088–1159). Supported.
- §6.4: AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 of Layer PA.0 on main (dimension at most two without separatedness; separated in dimension three; a modification of each reduced component). Supported.
- §7.2: T24 Lemmas 2.2.2, 2.2.4, 2.2.6 with proof (lines 230–375). Statement and route supported.
- §7.3: T24 Theorem 2.3.1 with proof, Remark 2.1.11 (ii) (lines 392–473, 210–212). Supported.
- Also read: KK05 Theorem 1.2 (lines 118–128) for §5.2, Lemma 4.2 (376–378) for §4.2, Corollary 1.3 with its topology (151–157) and K00 Theorem 20.3 (2865–2878) for §5.5; KK09 Theorem 1.6, Lemma 3.7 and the proof (KK09 lines 231–233, 709–735) for §§3.5, 5.6; HS06 Theorems 6.6.7, 6.7.9, 8.8.1 for §§0.3, 1.3; T24 Lemma 2.1.3, Definition 2.1.9, Remark 2.1.11 (iii)–(iv) for §§0.3, 3.3, 6.2.

**Adversarial table** (the sample, the headline theorems and the passages the repairs changed).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.2 | `ℤ + ℤ√2`; `ℤ²` lex with `H = 0 × ℤ`; `Γ = 0`; `ℤ³` ordered by `(a + b√2, c)` lex | height 1, rr 2; height 2, `1 + 1 = 2`; `0 ≤ 0`; height 2, rr 3, `H = 0 × 0 × ℤ` gives `1 + 2` | holds |
| §0.3 (headline) | order valuation; `(1, √2)`; order ∘ `(y/x)`-adic; third clause | `1 + 1 = 2`, `Γ = ℤ`; `2 + 0 = 2`, `Γ ≅ ℤ²`; `v(x) = (1,0)`, `v(y) = (1,1)`, `2 + 0 = 2`; `h + trdeg = n` forces `rr = h`, each convex quotient of rr 1 and finitely generated, so `ℤ`, and the order is lexicographic | holds |
| §0.4 | `k[x,y]_{(x)}`; `k[x,y]_{(x,y)}`; `R = F`; `k = 𝔽_p(t)`, `R = k[x]_{(x^p − t)}` | `1 + 1 = 2`; `2 + 0`; `0 + trdeg(F/k)`; `1 + 0 = 1` with `κ_R = k(t^{1/p})` | holds |
| §1.2 (headline) | `α = (1, √2)`, `y² − x³`; `α = (2, 3)`, `y² − x³`; `α = (1, 0)`, `x + y`; `α = 0`; a second expansion of `x` with a term `c·yᵏ` | `2√2`; `6` (both monomials of weight 6, initial form `Y² − X³ ≠ 0`), `Γ = ℤ`, residue field `k(y²/x³)`, `2 − 1 = 1`; `0`, centre `(x)`; trivial, centre `0`, `0 − 0 = 0`; reduction modulo `x` in `k[[y]]` forces `c = 0` | holds |
| §1.2, minimality | `d = 3`, `α = (1, 0, 0)`, a competitor with centre `(y₁, y₂ + y₃)` | `f = y₁ᵉ g`, `g ∉ (y₁)`: competitor `≥ e = val(f)` since it is nonnegative on `R` | holds |
| §1.3 (repaired) | `S = k[x, y/x]_{(x, y/x)}`; `k[x,y]_{(x)}`; `d = 0` | `mS = xS`, spread `1 < 2`, `2 ≤ ht(m_S ∩ R) ≤ 2`; dimension `1 ≠ 2`, contraction `(x)`; `R = S = K`, no proper inclusion | holds |
| §2.3 | cone `z² = xy`, `p = (x, z)`, `y₁ = z`, `a = y`, `y₂ = x` | `R′ = k[y, z/y]_{(y, z/y)}` (`x/y = (z/y)²`), `R′/p′ = k[y]_{(y)} = R/p`, `R′_{p′} = R_p` with parameter `z/y`; two generators, dimension two | holds |
| §2.4 (repaired) | `T = k[x, y/x²]_{(x, y/x²)}`; `T = R`; route for a finite residue field | `m_R T = xT`, chain of length 2; length 0; `ℓ(I) ≤ 1` with `I = gI′`, `ht I′ ≥ 2` or `I′ = T`, gives `I′ = T` | holds |
| §3.1 | `x, y` with `(1, √2)`; `y², x³` with `(1, √2)` | `y = x·(y/x)`; with `y₁ = y/x`, `x₂ = x/y₁²`: `y² = x₂²y₁⁶`, `x³ = x₂³y₁⁶`, `v(x₂) = 3 − 2√2 > 0` | holds |
| §3.2 (headline) | cusp; doubled origin; (d) ⇒ (b) | chart `A[t³/t²] = k[t]`; two centres, both regular; the local ring on a modification is essentially of finite type with fraction field `K` | holds |
| §3.3 | log composite | `(f₁f₂)⁻¹(D ∪ Z₁ ∪ f₁(Z₂)) = f₂⁻¹(f₁⁻¹(D ∪ Z₁) ∪ Z₂)` since `Z₂ ⊆ f₁⁻¹f₁(Z₂) ⊆ Z₂ ∪ f₁⁻¹(Z₁)` | holds |
| §4.1 | `M₁ = z₂`, `M₂ = z₁²`, `(1, √2)` | `M₁ = z₁′z₂′²`, `M₂ = z₁′²z₂′²` | holds |
| §4.3 | `k(x)`, `v(x) = 1`; trivial valuation of `k(x)`; `ℚ(x)` over `ℤ_{(p)}` Gauss; `ℚ(x)`, `v(x) = √2`, `Z = {x/p}`; case (2) in dimension two | `x²(1 + x)⁻¹`, dim 1; dim `0 = ρ`; `A = ℤ_{(p)}[y]`, centre `(p)`, `1 = 1 + 0`; basis `(1, √2 − 1)`, `A = ℤ_{(p)}[x/p]`, centre `(p, x/p)`, `2 = 1 + 1`; a uniformizer `t` of `V ∩ K` lies in some `R_l` with `v(m_{R_l}) = 1`, so `t ∉ m²` | holds |
| §5.1 (headline) | `(1, √2)` on `k(x,y)`; order valuation, `Z = {y}`; trivial valuation of `k(x)`; `𝔽_p(t)(x)` at `x^p − t` | origin of `A²`, `2 = rr`; `Spec k[x, y/x]` at `(x)`, `1 = rr`, `y = x·(y/x)`; generic point, `0`; `κ_V/k` inseparable, excluded, Corollary 5.2 with `L = k(t^{1/p})` | holds |
| §5.2 | Gauss over `ℤ_{(p)}`; `v(x) = 1/2` | `0 + 1 = 1`; `x²/p` has transcendental residue, quotient `ℤ/2`, excluded | holds |
| §5.3 | lex valuation `v(x) = (1,0)`, `v(y) = (0,1)`; order valuation | `x_{1,1} = y`, `x_{2,1} = x`, centre of `V₂` is `(x)`, residue fields `k(y)` and `k`; `k[x, y/x]_{(x)}` with parameter `x` | holds |
| §5.4 | `t = 1` in §5.3 | weights rationally independent, monomials of distinct values, remainder of value `≥ N·min α` | holds |
| §5.5 | membership in a basic open set | `bⱼ ∈ p₀ ⊆ q ⊆ m_V`; `aᵢ^{±1} ∈ A` units; `aᵢ⁻¹ ∈ q` gives `aᵢ ∉ V` | holds |
| §6.1 | cusp over `ℚ`, `Z = {y/x}` | normalization `A¹`, parameter `y/x` | holds |
| §6.2 | `D = V(xy(x − y))`; identity as blow-up along `V(y² − x³)` | total transform `E` at the generic point of `E`; `f⁻¹(D ∪ W)` the cusp, so centres over `V(J)` are needed | holds; gap justified |
| §6.3 | `(1, √2)`; order valuation; arc | `2 + 0 = 2`; `1 + 1 = 2`; `1 + 0 < 2` | holds |
| §6.4 | cone; three-dimensional non-separated plane over `ℤ` | `x`-chart `k[x, z′]` with `y = z′²x`; outside the statement | holds |
| §7.1 (headline) | lex valuation on `k[x,y]_{(x,y)}` | `R_p = k[x,y]_{(x)}`, `R/p = k[y]_{(y)}`, both in the class | holds |
| §7.2, statement and route (repaired) | `A²`, `Y = V(y)`; cone, `Y = V(x, z)`, `t = z`; `n = 0`: `k[x,y]/(xy)`, `Y = V(x)` | `C = A/(y)`, `0 = Ann(1)`, unit ideal; `C = k[x,y]/(xy)`, `(x) = Ann(y)`, centre `V(z, y)`, chart `k[y, z′]` (`x = z′²y`), `Y′ = V(z′) ≅ Y`, `1 + 1 ≤ 2`; `W = X`, `(x) = Ann(y)`, chart `A/(x) = k[y]` | holds |
| §7.2, wrong centres | cone, ideals `(x, z)` and `(z)` | charts `k[x, z/x]`, `k[x/z, y]`, strict transform of `Y` the blow-up of `Y` along `0`, empty; identity, vertex singular | Check true |
| §7.3 | height-zero constituent (`V̄ ∩ κ(η)` trivial); `ℚ`-schemes | centre the generic point of `Y`, identity is a log desingularization and every blow-up is one; both sides by §6.2 | holds |
| Conventions, separable (repaired) | `k(t^{1/p})/𝔽_p(t)`; `k(y/x)/k`; perfect `k` | not separable; separably generated; Mathlib instance for perfect `k` and `EssFiniteType` | agrees with §§3.4, 5.1, 5.5 |

**Supplier citations resolved now.** On main: LocalFieldsRamificationPartII §§2.1, 2.3, 5.1, 5.2 (run-in heading), 5.3; ResolutionOfSingularitiesCharacteristicZero §7.5 (finite sequence of blow-ups in regular centres, regular source) and §7.7 (projective birational modification, "no claim that its general centres are regular"; it does not say blow-ups, hence the gap); AdicCoefficientsAndComparisonsPartII Layer PA.0 §§0.8, 0.10–0.12, Layer PA.1 §1.3, Layers PA.4, PA.6; SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.16–4.20; ArcTopologyAndDescent §0.7; EllipticKTheory §6.4; LogicAndDefinabilityInNumberTheoryPartII §1.3b; ClassicalAdicEtaleCohomology §2.4; EtaleDualityAndPerverseSheavesPartII Layer 2. At their open heads: DefectOfValuedFields Conventions (separable extensions, with both Mathlib classes), §§2.1, 2.3, 8.1, 8.4; IntegralClosureOfIdealsAndReductionsPartII Conventions (fibre cone, analytic spread), §§8.1 (a)–(c), 9.6, 12.2, 12.5, 12.7 (c), 12.9; LogCalabiYauPairs §3.2 (named in Scope only).

**Library declarations opened at the pins.** Mathlib: `Algebra.IsSeparablyGenerated`, `Algebra.IsTranscendentalSeparable` (`FieldTheory/TranscendentalSeparable.lean`), `ValuationSubring.ValueGroup`, `ValuationSubring.isMax_toLocalSubring`, `LocalSubring.exists_le_valuationSubring`, `AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `MvPolynomial.isRegularRing_of_isRegularRing`, `Ideal.height_le_spanFinrank`, `Algebra.IsStandardEtale`, `Algebra.IsEtaleAt.exists_isStandardEtale`, `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`. Tau Ceti: `Valuation.centerIdeal`, `Ideal.affineBlowup`, `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase` (hypothesis: finitely generated on every affine open), `TauCeti.AlgebraicGeometry.IsModification` (proper, an isomorphism over a dense open with dense preimage; no integrality) and `.birational`, `TauCeti.AlgebraicGeometry.IsRegular` and `.of_smooth`, `TauCeti.IsRegularLocalRing.isDomain`, `.quotient_span_singleton`, `.of_quotient_nonZeroDivisor`, `.of_flat_of_formallyUnramified`, `.isRegular_of_ofList_eq_maximalIdeal`, `TauCeti.IsRegularRing.of_isLocalization`, `TauCeti.Ring.IsNagata`, `TauCeti.Excellence.IsUniversallyCatenary`. All exist under the names cited.

**Duplication audit.** Neither pinned library has rational rank, monomial or quasi-monomial valuations, or any form of local uniformization (searched by object). Among the roadmaps on main and at the open heads: the Abhyankar inequality for field extensions is LocalFieldsRamificationPartII §5.3 (cited); monomial valuations are defined only in the two special cases named under "Owned here" (LogCalabiYauPairs §3.2, IntegralClosureOfIdealsAndReductionsPartII §12.9); PadicDifferentialEquationsAndRigidCohomology and ShimuraCompactifications use monomial valuations inside routes and define none; ArcTopologyAndDescent §0.7 states the colimit form of characteristic-zero uniformization, and §6.1 states the model form and says so; Perron and quadratic transforms, Sally's theorem and local blow-ups along a valuation are stated nowhere else. No open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, IntegralClosureOfIdealsAndReductionsPartII, LogicAndDefinabilityInNumberTheoryPartII, NashBlowups; nothing shared (transcendence defect and inertial generation: DefectOfValuedFields, cited; valuative points and resolvability in dimension at most three: AdicCoefficientsAndComparisonsPartII, cited; dimension formula and Rees valuations: IntegralClosureOfIdealsAndReductionsPartII, cited; local uniformization of valuations: here).

**Declared gap.** `gap:principalization-by-blowups`, supplier ResolutionOfSingularitiesCharacteristicZero §7.7: one clause with its hypothesis (regular `X`), asking for what §7.7 on main does not state; the same slug in the plan, in the *Needs:* line of §6.2 and in the supplier contract. Precise and minimal. The acceptance is conditional on it.

**Completeness.** 8 layers, 34 targets, 80 tests in the plan; every layer has its dependencies and every theorem a locator or is marked as the roadmap's own with a route. The organisation is the roadmap's own: no layer is named after a source, and the layer order is forced by the *Needs:* lines (§1.2 needs §0.3; Layer 2 needs §§1.1, 1.3; Layer 3 needs Layer 2; §4.3 needs §2.4; Layer 5 needs §§3.5, 4.3; §7.1 needs §§2.3, 3.1). No machine path, pull-request number, LaTeX delimiter or process narrative in the three files. There is no `Suggested.lean` at the design stage, and this lane does not elaborate: nothing was elaborated and no one-tactic probe was run.

**Headline theorems** (from the Summary): the Abhyankar inequality with its equality case (§0.3); existence and uniqueness of monomial valuations (§1.2); the equivalence of the four forms (§3.2); smooth uniformization without transcendence defect (§5.1); reduction to height one (§7.1). Each is a layer statement with the same hypotheses.

Downstream use: local uniformization of `V` at a centre on an integral Noetherian scheme (§3.2; the roadmap's own target), 7 clauses: scheme and function field → Mathlib; `V` → Mathlib `ValuationSubring`; centre → AdicCoefficientsAndComparisonsPartII §PA.1.3; local blow-up → §2.1; regular → Mathlib `IsRegularLocalRing`; blow-up along a nonzero ideal of finite type, modification → Tau Ceti `IdealSheafData.blowup`, `IsModification`; lift of `V` → Mathlib `IsProper.eq_valuativeCriterion` with Tau Ceti `isProper_blowupToBase`.

Downstream use: the monomial valuation `val_{y,α}` (§1.2; the first two downstream consumers), 6 clauses: regular local ring → Mathlib; regular system of parameters → Conventions; real valuation → Mathlib `AddValuation` into `WithTop ℝ`; admissible expansions → §1.1; completion → Mathlib `AdicCompletion`; centre, residue field, equality → §1.2 with §0.3.

Downstream use: smooth uniformization of a valuation without transcendence defect (§5.1; Knaf–Kuhlmann 2005, Theorem 1.1), 8 clauses: function field → Conventions; `V ⊇ k` → Mathlib `ValuationSubring`; without transcendence defect → DefectOfValuedFields §8.1; `κ_V/k` separable → DefectOfValuedFields, Conventions, with Mathlib `Algebra.IsSeparablyGenerated`; `k`-model → Conventions; smooth centre → §3.4 with Mathlib `Algebra.IsSmoothAt`; `dim O_{X,x} = rr(Γ_V)` → Mathlib `ringKrullDim`, Conventions; monomials in a regular system of parameters → Conventions.

Source independence: 17 passages compared with 9 sources (KK05, KK09, K00, C22, T24, JM12, MN15, HS06, NS14), none shared beyond what a theorem's hypotheses force (the longest run, seven words, is in the hypotheses of §7.3 against T24 line 392); largest share KK05, 15 of 98 locators in the layers; contents compared with KK05 (introduction, valuation independence, inertially generated function fields, valued rational function fields, the general case): independent, its sections 2–3 are imported from suppliers, section 4 is §§4.2–4.4 and section 5 is split between §3.5 and Layer 5, while Layers 0–2, 6 and 7 draw on other sources.

Research link: §§5.1–5.3 are the theorems of Knaf–Kuhlmann 2005 and Cutkosky 2022 on Abhyankar valuations; Layer 7 is Novacoski–Spivakovsky 2014 and Temkin 2024 on reduction to height one; §§1.2 and 6.3 are the monomial and quasi-monomial valuations of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the sources read.

## Not verifiable

- A65 (§4.4), A56v (§2.4, Lemma 12), Z40, Z44r, E79: uncertified, cited by locator, not read.
- The published version of KK09: only the arXiv text was read.
- NS16, T13, T08, dMN20, ELS03, Te14 and the stacks tags were not reopened this round; the earlier rounds read them at their locators and no sampled statement rests on them alone.
- Ownership against open pull requests rests on searches by object over the open heads and main and on the roadmaps named in the overlap line; the other open roadmaps were not read in full.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv version, §1): the source says smooth uniformizability over the valuation ring of the base makes the residue field extension separable; it should claim separability only for the function field extension; affects a stated result.
- **Gap** in T24 at Definition 2.1.9 with the conventions of §1.3: the source allows any closed subscheme as the centre of a blowing up and asks for families cofinal among blowings up; it should exclude the centre equal to the whole scheme, whose blowing up is empty; affects nothing.

## For the human reviewers

- **Not tested.** §4.4 with an algebraic residue extension rests on Abhyankar 1965 (A65) §4, Theorem 2, and §2.4's union statement on A56v Lemma 12; both are uncertified and unread, known here through KK05 §4 and HS06.
- **Scope.** The suppliers DefectOfValuedFields and IntegralClosureOfIdealsAndReductionsPartII are open pull requests, not yet on main; Layers 0, 2, 4 and 5 depend on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5dfb91514c6db09434710b7b28cdfbeefe26c2e2", "job": "REV-DESIGN-LocalUniformization~5", "model": "fable", "worker": "chris-x29"} -->
