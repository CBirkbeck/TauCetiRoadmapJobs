<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26562#issuecomment-7480127967 -->
Review (claude) of b263675

Verdict: needs_changes

**Source independence:** 24 passages compared with 12 sources, none shared beyond what the mathematics forces; largest share K10a, 76 of about 270 locators; contents compared with K10a: independent.

**Research link:** Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, KK09 §1.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In §6.4 the separably tame variant concludes `κ_K = κ_L`, which is false when the valuation is trivial on `K`

   The second half of the first sentence of §6.4 (`packages/DefectOfValuedFields/design/README.md`, lines 1065–1068) says that the conclusions of the tame statement hold "the same with 'separably tame' and 'relatively separable-algebraically closed'", so it asserts: if `(L, W)` is a separably tame field, `K ⊆ L` is relatively separable-algebraically closed and `κ_L/κ_K` is algebraic, then `K` is separably tame, `Γ_K` is pure in `Γ_L` and `κ_K = κ_L`. An implementer who states this proves a false theorem, and the roadmap itself supplies the counterexample: by the Checks of §§6.1 and 6.6 a trivially valued field is a separably tame field with possibly imperfect residue field.

   An instance. Let `L = 𝔽_p(t^{1/p})` and `K = 𝔽_p(t)`, both trivially valued. `L` is henselian and every finite separable extension of it has `e = 1`, separable residue extension and no defect, so `L` is a separably tame field (§6.1, and LocalFieldsRamificationPartII §2.7, Checks: a trivially valued field is always separably tame). `L/K` is purely inseparable, so `K` is relatively separable-algebraically closed in `L`, and `κ_L/κ_K = L/K` is algebraic. The first two conclusions hold (`K` is separably tame, `Γ_K = 0` is pure), but `κ_K = 𝔽_p(t) ≠ 𝔽_p(t^{1/p}) = κ_L`. Nontriviality of the valuation on `L` alone does not help: for `K = 𝔽_p(t)` trivially valued inside the Hahn field `L₀` with residue field `K^{perf}` and value group `ℚ` (maximal with divisible value group and perfect residue field, hence tame by §6.3), an element of `L₀` algebraic over `K` generates a trivially valued field, which the residue map embeds over `K` into `K^{perf}`, so it is purely inseparable over `K`; thus `K` is relatively separable-algebraically closed in `L₀`, `κ_{L₀}/κ_K` is algebraic, and `κ_K ≠ κ_{L₀}`.

   The source has the same gap: the proof of KK09 Proposition 2.16 gets "`κ_K` perfect" from KK09 Proposition 2.14 (KK09 lines 441–448), and Proposition 2.14 assumes a nontrivial place (KK09 line 412), which is the hypothesis §6.3 here already records for that equivalence. With the valuation nontrivial on `K` the argument goes through: `K` is separably tame, so `κ_K` is perfect by §6.3; `κ_K` is separable-algebraically closed in `κ_L` by Hensel's lemma; and `κ_L/κ_K` is algebraic, hence separable, hence trivial. The tame half (K16 Lemma 3.7) needs no such hypothesis: there `K` is perfect, so in the trivially valued case `κ_K = K` is perfect as well; on `L` trivially valued and tame, relative algebraic closedness with `L/K` algebraic forces `K = L`.

   Smallest change: in the separable variant require the valuation to be nontrivial on `K` for the equality `κ_K = κ_L` (for instance "…, `Γ_K` then being pure in `Γ_L`, and `κ_K = κ_L` when `V` is nontrivial on `K`; in general `κ_L/κ_K` is purely inseparable"), and add the instance `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})` as a negative-control Check. The plan's target 6.4 ("separable variant with `Γ_K` pure in `Γ_L`", with an empty hypothesis list) needs the same hypothesis. On the instance the repaired statement asserts only that `κ_L/κ_K` is purely inseparable, which is true (degree `p`).

   I looked for the same pattern (a consequence of KK09 Proposition 2.14 used without nontriviality) in §§6.2, 6.3, 6.5, 6.6, 9.2 and 9.3: §§6.2, 6.3 and 6.6 carry the hypothesis and have the trivially valued `𝔽_p(t)` as a Check; in §§9.2–9.3 an immediate function field of positive transcendence degree forces a nontrivial valuation on `K`. §6.4 is the only place where it is lost.

**Summary.** The finding, the small correction and the format note of the third round are all repaired, and the repaired passages hold on every instance I tried. One statement of the seeded sample still lacks a hypothesis: the separably tame half of §6.4 asserts `κ_K = κ_L`, which fails when the valuation is trivial on `K` (the source, KK09 Proposition 2.16, has the same slip). The other fourteen sampled targets agree with their sources and survive the adversarial pass. There is one small correction and one format note, neither blocking.

## C01 — §9.2 puts K19 Lemmas 4.6 and 4.7 under "Let `K` have height one", which the source does not assume

§9.2 opens with "Let `K` have height one" and then states three lemmas. K19 Lemma 4.1 does assume rank one, but Lemma 4.6 (transcendental type over a separable-algebraically maximal field) and Lemma 4.7 (`K(z)ʰ = K(f(z))ʰ`) are stated without a rank hypothesis (K19 lines 669–686), and only Propositions 4.8, 4.9, 5.2, 5.3 and Theorem 1.4 return to rank one. A reader would take the two lemmas for height-one facts. It would be enough to say, at those two lemmas, that they hold in every height (Lemma 4.7 rests on KV14, which I could not open, so the README may prefer "as stated in K19, without a height hypothesis").

## N01 — §2.6 speaks of "the hypothesis 'defectless' of … K2SymbolsBrauer §10.27", but that section does not use the word: its hypothesis is finiteness of the integral closure, "equivalently `Σ e_w f_w = [E : F]`"; the Check of §10.3 describes it accurately, and §2.6 could use the same words.

## Questions for the author

- none

## Verified sound

**Repairs of the third round, finding by finding.**

- F01 (§6.3, henselian hypothesis), repaired. The sentence now reads "For nontrivially valued henselian `K` of characteristic `p`, `K` is a separably tame field exactly when `Kᵗ = Kˢ`, … (K16 Theorem 3.10, whose first equivalence is K16 Lemma 2.17(a), stated for henselian fields). The last equivalence holds for every nontrivially valued `K`, henselian or not and of any characteristic (… KK09 Proposition 2.14), since a separable-algebraically maximal field is henselian (§2.4)." The decomposition-field instance is added as a Check; I recomputed it: the henselization of `(K, v)` is the fixed field of `D_v ∩ D_w`, henselian for two independent valuations, hence separably closed, so `Kʰ = Kᵗ = Kˢ`; `K` is not henselian for `v` because its residue field for `w` is `𝔽_p`; `Kˢ/K` is immediate and proper, so both sides of the KK09 equivalence are false. The plan's target 6.3 separates the two lists.
- C01 (§1.2 locator), repaired: "KN §2.3 with Lemma 2.7 for the general case". KN §2.3 defines the defect of an h-finite extension as that of `Lʰ/Kʰ` (KN lines 361–372); the manifest's locator for KN no longer lists (20), (21).
- N01 (state-of-the-project wording), repaired: the heading of §2.6 is "Comparisons with defectless hypotheses in other roadmaps", and no "on main" remains in the text.

The repaired pattern of F01 (a source statement whose standing hypothesis is dropped) is what R01 is, for another hypothesis.

**Dependency check.** Output for the design README:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no supplier gap, and I found no dependency that should have been one. Every `*Needs:*` line names Mathlib, Tau Ceti or roadmaps on main.

**Library declarations opened at the pins.** Mathlib: `Ideal.ramificationIdx` in `Mathlib/RingTheory/RamificationInertia/Ramification.lean` is, for a prime `q`, the length of `S_q/pS_q` over `S_q`, with junk value `0` otherwise, as the supplier contract says (so for `Γ_K = ℤ[1/2]` it is `1 = ε`, not `0` as the older supremum-of-powers definition would give); `Ideal.sum_ramification_inertia_eq_finrank` in `Mathlib/RingTheory/RamificationInertia/Basic.lean` with `[IsDomain R] [Module.Finite R S] [Module.Flat R S]`, as §§2.3 and 10.1 use it; `Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`; `Module.free_of_flat_of_isLocalRing` (needs `Module.Finite`, which the route of §10.1 has); `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`; `Algebra.IsIntegral.finite`; `Algebra.H1Cotangent.exact_δ_mapBaseChange`; `Valued.extensionValuation`, `Valued.completable`; `isCyclic_tfae`; `Algebra.EssFiniteType`; `Algebra.trdeg`; `Algebra.IsSeparablyGenerated`, `Algebra.IsTranscendentalSeparable`, `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic`; `Valuation.HasExtension`, `Valuation.HasExtension.mapValueGroup₀`; `ValuationSubring.ValueGroup`; `Module.FaithfullyFlat`. Tau Ceti: `TauCeti.ramificationIndex`, `TauCeti.Place.ramificationIdx`, `TauCeti.ArtinSchreier.isGalois`, `.finrank_eq`, `.aut_apply_eq_add_translationHom`, `TauCeti.Henselization.algebra`, `TauCeti.Henselization.directLimitEquiv`, `TauCeti.Ring.IsJapanese`, `TauCeti.ConvexSubgroup`, `Valuation.coarsenByUnits`, and in `TauCeti/FieldTheory/Minpoly/IsIntegrallyClosedIn.lean` the two declarations of §6.4: both assume `IsIntegrallyClosedIn k F` (relatively algebraically closed), the second with `[Algebra.IsSeparable k k']`, so the README's bullet for a relatively separable-algebraically closed `K` is a different statement and not a duplicate. All exist under the names and files cited.

**Suppliers resolved on main.** LocalFieldsRamificationPartII §§1.5, 2.7, 2.8, 3.2, 4.1, 5.3 (§2.7: "No henselian hypothesis is part of either definition"; Checks: a trivially valued field is always separably tame); AxKochenErshov Layer 1 (`[k_L : k_K]·[Γ_L : Γ_K] ≤ [L : K]`, the value group of `Kᵃ`), §§2.3, 3.5, 5.6; AdicCoefficientsAndComparisonsPartII §5.2a (stability "every finite extension `L/K` is defectless: `e f = [L : K]`", the Check `(e, f, degree) = (2, 1, 2)` for `𝔽₂((t^{1/2}))`, and "deeply ramified, meaning `k° = p k° + (k°)^p`"); EtaleCohomologyFoundations §F.0.A1 ("under the defectless hypotheses of the valuation theory"); K2SymbolsBrauer §10.27 (N01); RigidAnalyticGeometry §8.2 step (iii) and §0.2; PadicallyClosedFields §§0.1–0.3; ClassicalAdicEtaleCohomology §5.3; PadicDifferentialEquationsAndRigidCohomology §RD.0.47; PerfectoidSpaces §§P0.3, P0.10–P0.12, P0.19–P0.20; DerivedModuleAlgebra §0.4; AbhyankarLemma §0.1; FunctionFieldArithmetic §3.1; EtaleDualityAndPerverseSheavesPartII §1.3. Every cited section exists with the subject it is cited for.

**Sample verified against the texts (15 targets, 12 sources).** §1.1: K10a (1.2) (line 63), KN §2.3 (lines 361–372), T13 Remark 2.1.1 (line 414), D23 Definition 4.8 (line 442), K11 (2.1) and Example 3.1 (lines 173, 331). §1.2: K10a (2.1), Lemmas 2.1, 2.3 (lines 293–314), KN §2.3, K11 Example 3.4 (line 357). §2.6: the three supplier sections above. §5.1: K10a Lemmas 2.26–2.28, Corollary 2.30, Lemma 2.31, Lemma 4.1 (lines 873–953, 1141); the arXiv wording of Lemma 2.27 is as the README reports. §5.3: K10a Propositions 4.4, 4.5, Theorem 4.6 (lines 1189–1314). §5.6: KR23 Theorems 3.4, 3.5, Propositions 3.7–3.9 (lines 914–1093). §6.4: K16 Lemma 3.7 (line 635), KK09 Proposition 2.16 (line 441), K19c Lemma 2.1 (lines 76–88); R01. §6.6: KK09 §1 and §2.3 (lines 106–113, 472–485), Lemma 2.8, Proposition 2.14, Corollary 2.15. §7.1: KR23 §1 (lines 317–321), Proposition 1.14 (line 399), Proposition 3.8 (lines 1046–1053). §8.2: K10b Theorem 1.1, Corollary 1.2 (lines 69–73, 91–95). §9.1: K19 Lemma 2.1, Theorems 2.2, 2.3 (lines 221–257). §9.2: K19 Lemmas 4.1, 4.6, 4.7, Propositions 4.8, 4.9, 5.2, 5.3, Theorem 1.4 (lines 332, 669–706, 736, 767, 126–130); C01. §9.3: K19 Theorems 1.2, 1.3, 1.6, Proposition 1.5 (lines 94–145). §10.2: D23 Theorem 1.2 (lines 80–88), CN Theorem 4.1 (line 566). §10.3: CN §1 (line 156) and Theorem 2.1 (lines 202–205). Outside the sample, K10a Corollary 2.10 (line 493) supports §2.4 as written. The author flagged no locator as unverified.

**Adversarial table.**

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.4, separably tame variant | trivially valued `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})`; `𝔽_p(t)` in the Hahn field `K^{perf}((t^ℚ))` | hypotheses hold; `κ_K = 𝔽_p(t) ≠ κ_L`; `κ_L/κ_K` purely inseparable of degree `p`, resp. infinite | **fails without nontriviality on `K`: R01** |
| §6.4, tame variant | `L` trivially valued perfect; `ℚ_p ⊆ ℂ_p` | `L/K` algebraic and `K` closed force `K = L`; `ℚ_p` not closed in `ℂ_p` | holds |
| §6.4, linear disjointness | `K = 𝔽_p(t)`, `F = 𝔽_p(t^{1/p})`, `b = t^{1/p}`; `b` separable | `[F(b) : F] = 1 < p`; minimal polynomial over `F` has coefficients separable over `K`, hence in `K` | holds; separability needed |
| §1.1 | `ℚ(√2)/ℚ` at `7`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)`; trivial valuation | `g = 2`, each `e = f = 1`, `[L_wʰ : Kʰ] = 1`, `d = 1`; `g = 1`, `e = f = 1`, `d = p`; `g = 1`, `e = 1`, `f = n`, `d = 1` | holds |
| §1.2 | `𝔽_p(tᵖ, sᵖ) ⊆ 𝔽_p(t, sᵖ) ⊆ 𝔽_p(t, s)`; `M = L` | `n = p²`, `e = p`, `f = 1`, `d = p = 1·p`; `d(M/L) = 1` | holds |
| §1.5 | `ℚ_p((t))`, `L = K(√t)`, `V′` the `t`-adic ring | `e′ = 2`, `ē = 1`, `f = f̄ = 1`, `d = 1 = 1·1` | holds |
| §2.5 | `𝔽_p(t)`; `𝔽_p(t, s)` | `p = p·1`; `p² > p·1` | holds |
| §2.6 | `𝔽₂((t^{1/2}))/𝔽₂((t))`; `𝔽_p(t, sᵖ)` with inseparable `E` | `(e, f, n) = (2, 1, 2)`; `Σ e f = 1 < p`, so "for all separable `E`" is the right scope | holds |
| §5.1 | `X³ − X − 3` over `ℚ` at `3`; `a = 1/t`; `a = t` | values at `±1, ±3`: `−3, −3, 21, −27`; discriminant `4 − 243 = −239`; residue roots `0, 1, 2`; `v(ϑ) = −1/p`; one root of value `1`, `p − 1` of value `0` | holds |
| §5.3 | `v(η/b) < 0`; `η ∈ K̂ ∖ K` | `(ϑ − η/b)ᵖ = ϑ`, so `v(ϑ − η/b) = (v(η) − v(b))/p`, and `> ε − v(b)` iff `(p − 1)v(b) + v(η) > pε`; `pε` above `Γ̃_K`, no `b` | holds |
| §5.6 | Artin–Schreier and Kummer generators; perfect hull of `k(t)`, `cₙ = Σ t^{−1/pⁱ}` | `v(σϑ − ϑ) = 0`; `v((ζ − 1)η) = v(p)/(p − 1)`; `1/t − cₙᵖ + cₙ = t^{−1/pⁿ}`, `v(ϑ − cₙ) = −1/p^{n+1}`, distance `0⁻` | holds |
| §5.6, independence and `H⁻` | `Γ_K = ℤ`, `H = 0`; `Γ_K/H` without least positive element | `(ℤ_{<0})⁺ = (−∞, −1] ≠ 0⁻` in `ℚ`; by halving every `γ < H̃` lies below some `α ∈ Γ_K`, `α < H` | the two formulations agree |
| §6.2 | `ℚ_p`; trivially valued `𝔽_p(t)` | `Γ_P = ℤ[1/p]`, `κ_P = 𝔽_p`; `P_s = K`, `κ_P = 𝔽_p(t)^{perf}` | holds |
| §6.3, repaired | `K = Fix(D_w)` with `v`; `𝔽_p((t))` | `Kᵗ = Kˢ`, `K` not henselian; `Xᵖ − X − 1/t` has `e = p`, all five conditions false | holds with "henselian" |
| §6.5 | trivially valued imperfect `K`; `p = 1` | defectless, core field `K` not perfect, not roughly tame; core field `κ_K` trivially valued and perfect, all conditions true | nontriviality needed; holds |
| §6.6 | `p = 1`; trivial `V`; `ℚ` at `p` | `Kʰ`; `K` with imperfect residue field; `ℤ[1/p]`, `𝔽_p` | holds |
| §7.1 | perfect `K`; `𝔽_p(t, sᵖ)` | no purely inseparable extension; `s ∈ K̂ = 𝔽_p((t))` | holds |
| §7.2, Check | `𝔽_p(t^{1/p})/𝔽_p(t)` | `I/I²` free on `Xᵖ − t`, `d(Xᵖ − t) = 0`, so `H₁ = E ≠ 0` | holds |
| §7.3 | trivially valued `K`; `ℚ_p` | `Ω_{Kˢ/K} = 0`; `ℤ_p = pℤ_p + ℤ_pᵖ` although `ℚ_p` is not deeply ramified | the two conditions differ, as stated |
| §8.2 | `𝔽_p(t, sᵖ)/𝔽_p`; degree one over a trivially valued field | `2 > 1 + 0`, not defectless; `1 = 0 + 1` (trivial) or `1 = 1 + 0` (discrete) | hypothesis needed; instance holds |
| §8.4, Checks | `ℚ(t)(√t)`; `𝔽_p(t)(t^{1/p}, y)` | `Γ_F/Γ_K = ℤ/2`, `e = 2`; valuation trivial on `F`, `κ_F = F` inseparable over `K`, `t^{1/p} ∉ K(y′)` | hypotheses needed |
| §9.1 | trivially valued `K`; `K = 𝔽_p(t)ʰ`, `F = K(s₁)`, `T = {s₁ᵖ}`; `y² = x³ + 1`, `p ≥ 5` | immediate `F` equals `K`, vacuous; `s₁` purely inseparable over `K(s₁ᵖ)`; residue roots `±1` simple | holds |
| §9.2 | `ℂ_p`; `F ⊆ K̂` | Kummer setting; covered by §9.1 | holds; C01 |
| §9.3 | residue characteristic `0`; trivially valued `K` | every transcendental `x` works; no immediate function field of positive transcendence degree | holds |
| §10.2 | `ℚ(√2)/ℚ` at `7`; `ℚ_p((t))`, `K(√t)`; trivial valuation | `d = 1`, `ε = e = 1`; `d = 1`, `ε = 1 < 2 = e`; `W = L` finite over `K`, all five conditions true | holds |
| §10.3 | discrete `V`; divisible `Γ_K`; `ℚ_p(√p)` | `ε = e`; `Γ_L = Γ_K`, `e = ε = 1`; `e = 2`, not étale | holds |
| Headline, §1.4 | `q = 3`, `p = 2`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)` | `d` a power of `2` dividing `3`, so `1`; `p = p·1·1` | holds |
| Headline, §§2.2, 2.4 | `ℚ` at `p`; perfect hull of `𝔽_p(t)ʰ` | `Kʰ` defectless (discrete, characteristic `0`); henselian with an immediate Artin–Schreier extension | holds |
| Headline, §5.4 | `𝔽_p(t)`; K11 Theorem 3.26 | inseparably defectless, not henselian; algebraically maximal, not inseparably defectless | both hypotheses needed |
| Headline, §10.1 | `ℚ_p((t))`, `K(√t)`; `𝔽_p(t, sᵖ)`; trivial valuation | `Σ εf = 1 < 2`; `d = p`; `D = L`, `ε = e = 1` | holds |

**Duplication audit.** Searched the roadmaps on main and the open roadmap pull requests at their heads, by object, for "defectless field", "defect extension", "initial index", "henselian rational", "transcendence defect", "separably tame hull", "deeply ramified field", Ostrowski's lemma and "valuation basis". Outside this design they occur only as hypotheses, Checks, references or other notions: AxKochenErshov (a reference and one Check), LocalFieldsRamificationPartII (defect extensions in Checks), PadicDifferentialEquationsAndRigidCohomology (the transcendence defect of a valuation in a route; valuation bases of normed spaces, compared in §0.3), HeightsRationalPointsAndObstructionsPartII (another "transcendence defect", of a compositum of fields), PerfectoidSpaces (a reference to GR03 §6.6), PadicallyClosedFields (the initial index of `p`-valued fields, compared in §0.2). The open pull requests that match carry these same roadmaps. No package on the board plans the subject; no open pull request changes this roadmap, none drops an id it cites, and it is not a second copy of anything on main. Mathlib and Tau Ceti have none of the roadmap's own objects (the defect, defectless fields, distances); what they have is cited in the supplier contracts.

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields; nothing shared (the first owns prolongations, henselization, the tower and `IsTameField`/`IsSeparablyTameField`; the second pseudo-Cauchy sequences and maximal fields; the third the initial index of `p`-valued fields, which §0.2 compares and does not restate).

**Completeness and organisation.** The 47 targets of the plan carry locators; every layer has its dependencies; the Checks I evaluated are true and each separates a wrong variant. The layers are the roadmap's own. This is a design: there is no `Suggested.lean`, and nothing was elaborated (this lane does not elaborate). No machine path, `set_option`, sorry'd data, pull-request number or process word occurs in the README.

**Headline theorems** (Summary): Ostrowski's formula (§1.4); the henselization criterion and "henselian defectless ⇒ algebraically maximal" (§§2.2, 2.4); the characterization in characteristic `p` (§5.4); tame fields (§6.3); independence by distance and deeply ramified fields (§§5.2, 7.3); stability and inertial generation (§§8.2, 8.4); finiteness of the integral closure (§10.1). Each is a target with the hypotheses of the Summary.

Downstream use: generalized stability theorem (§8.2; the planned roadmap on local uniformization, from "Downstream consumers"), 5 clauses: valued function field → Conventions with Mathlib `ValuationSubring`; without transcendence defect → §8.1 with `Algebra.trdeg` and LocalFieldsRamificationPartII §5.3; `K` defectless → §2.1; `F` defectless → §2.1; `Γ_K` cofinal in `Γ_F` for the separable variant → §0.1.

Downstream use: inertial generation (§8.4; same consumer), 7 clauses: `K` defectless → §2.1; without transcendence defect → §8.1; `κ_F/κ_K` separable → Conventions, `Algebra.IsSeparablyGenerated`; `Γ_F/Γ_K` torsion-free → §0.1; standard valuation transcendence basis → §8.1; separating transcendence basis of the residue extension → the same Mathlib class; `F ⊆ K(T)ᵘ` → LocalFieldsRamificationPartII §§2.2–2.3.

Downstream use: henselian and defectless ⇔ separable-algebraically maximal and inseparably defectless (§5.4; Summary), 5 clauses: `char K = p` → Mathlib; henselian → `HenselianLocalRing V`; defectless, inseparably defectless → §2.1; separable-algebraically maximal → §2.4.

**Copyright.** Beside the sampled locators I set nine passages against their sources: the definition of separably tame hulls (§6.6, KK09 §2.3), the five conditions of §10.2 (D23 Theorem 1.2), the linear-disjointness bullet and its route (§6.4, K19c Lemma 2.1), the definition of independent defect fields (§7.1, KR23 §1), the route of §9.1 (K19 Theorem 2.2), the statements of §9.3 (K19 Theorems 1.2, 1.3), §8.2 (K10b Theorem 1.1), §10.1 (CN Theorem 2.1) and §6.4 (K16 Lemma 3.7). No sentence is reproduced; what is shared are standard names and lists of hypotheses the mathematics fixes. K10a's contents (§2 preliminaries, §3 inseparably defectless fields, §4 Artin–Schreier defect extensions, §5 another characterization, §6 maximality) do not map onto the layers: its §2.3 is Layer 3, its §3 is §2.5, its §6 is §3.4, its §§2.4, 4 and 5 are Layer 5, and inside Layer 5 the order of §§5.2–5.5 is forced by their dependency lines (§5.3 needs §5.2; §§5.4 and 5.5 need §5.3). No table, figure or list of examples is taken over.

Source independence: 24 passages compared with 12 sources, none shared beyond what the mathematics forces; largest share K10a, 76 of about 270 locators; contents compared with K10a: independent.

Research link: Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, KK09 §1.

## Not verifiable

- KV14, Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89 and Delon81 are recorded as uncertified: their locators were read only through the certified papers that quote them (K19 for KV14 in §9.2).
- The author's corrected version of K10a (24 February 2020), the stated basis of the wording of Lemma 2.27 and of the route for Lemma 2.31 in §5.1, is not among the texts I had; I checked the statements by computation (table, §5.1).
- Outside the sample I did not reopen BCK, GR03, G68, RS, K11b, KK05 or Kbook this round; for them the earlier rounds' reading stands.
- Nothing was elaborated: a design has no Lean file.

## Source issues

- **Error** in KK09 at Proposition 2.16: the source concludes equality of residue fields for a subfield separable-algebraically closed in a separably tame field; it should assume the place nontrivial on the subfield, as its Proposition 2.14 does; affects a stated result.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source gives every root the value of `a` when that value is nonnegative; it should say one root has that value and the others value zero when it is positive; affects the proof.

## For the human reviewers

- Scope/licence: Kbook is an unpublished book draft (chapter 11, 2011), held locally; two bullets of §2.1 of `packages/DefectOfValuedFields/design/README.md` cite it alone.
- Licence: the author's corrected version of K10a (24 February 2020), neither the published nor the arXiv text, is the stated basis of Lemmas 2.27 and 2.31 in §5.1.
- Not tested: KV14 is behind a paywall; the inputs of §9.2 taken from it were read only through K19.
- Scope: the roadmaps on local uniformization, deeply ramified fields and additive polynomials named as consumers or owners are planned only; none is on main, in an open pull request or a package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b263675b088c8c5b897ccc36d79a084c3f24d38d", "job": "REV-DESIGN-DefectOfValuedFields~4", "model": "fable", "worker": "chris-x29"} -->
