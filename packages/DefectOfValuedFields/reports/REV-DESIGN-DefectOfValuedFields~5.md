<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26562#issuecomment-7480879046 -->
Review (claude) of 6cae705

Verdict: accepted

**Source independence:** 27 passages compared with 11 sources, none shared beyond what the mathematics forces; largest share K10a, 76 of about 315 source citations; contents compared with K10a: independent.

**Research link:** Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, KK09 §1.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the finding, the small correction and the format note of the fourth round are all repaired, the repaired passages hold on every instance I computed, and I found no false or unsupported statement in the fifteen sampled targets, the headline theorems or the passages the repair touched. All fifteen sampled targets agree with their sources at the cited locators. There is one small correction (a missing input in the proof route of §7.2) and no format note; it does not block.

## C01 — The route of §7.2 names only the separable height-one case, but the induction on the height it describes passes through inseparable extensions

§7.2 sketches the proof of GR03 Theorem 6.3.28 as: reduction to finite height, "induction on the height through composite valuations", and "the height-one case of a finite separable extension" with GR03 Proposition 6.3.6 and Theorem 6.3.20 (`packages/DefectOfValuedFields/design/README.md`, lines 1207–1213). An implementer who follows this for a separable `E/K` of height two is stuck: the inductive step replaces `V ⊆ W` by the height-one valuation rings `V/𝔭₁ ⊆ W/𝔮₁` of the residue fields of the coarsening (GR03 line 8277–8281), and that residue extension need not be separable even when `E/K` is. For instance, for `K` of characteristic `0` with a height-two valuation whose coarse residue field is `𝔽_p(s)` with a height-one valuation, and `E = K(a^{1/p})` with `a` a lift of `s`, `E/K` is separable while the coarse residue extension is `𝔽_p(s^{1/p})/𝔽_p(s)`. The source therefore needs, in height one, the full assertion (i) (vanishing above degree one and torsion-freeness of `H₁`) for inseparable finite extensions as well, which it gets from the degree-`p` purely inseparable step over `Kᵗ` (GR03 Proposition 6.3.11(iv), used at GR03 lines 8249–8256).

The statement of §7.2 is unaffected (it is GR03 Theorem 6.3.28(ii) as printed). Smallest change: in the route, replace "and the height-one case of a finite separable extension, where …" by "and the height-one case: a finite separable extension, where … (GR03 Proposition 6.3.6, Theorem 6.3.20), and a purely inseparable extension of degree `p`, treated over `Kᵗ` (GR03 Proposition 6.3.11)". On the instance above the amended route then covers `𝔽_p(s^{1/p})/𝔽_p(s)`.

## Questions for the author

- none

## Verified sound

**Repairs of the fourth round, finding by finding.**

- F01 (§6.4, `κ_K = κ_L` in the separably tame form), repaired. The passage now reads: "`K` with the restricted valuation `V` is a separably tame field, `Γ_K` is pure in `Γ_L` and `κ_L/κ_K` is purely inseparable; if moreover `V` is nontrivial, then `κ_K = κ_L` (KK09 Proposition 2.16, which states the equality without this hypothesis, …)". The negative control `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})` and the Hahn-field instance are Checks, and the plan's target 6.4 carries the hypothesis and the test. I recomputed: on the instance the repaired statement asserts only "purely inseparable" (degree `p`, true); for nontrivial `V`, `κ_K` is separable-algebraically closed in `κ_L` (Hensel in `L`) and perfect (§6.3), so equal. I also rechecked purity of `Γ_K`: for `nγ ∈ Γ_K` with `p ∤ n`, some `p^k` makes the residue of `x^{np^k}/c^{p^k}` lie in `κ_K`, Hensel gives an `n`-th root `y`, separable over `K`, hence in `K`, so `p^kγ ∈ Γ_K`, and `p`-divisibility of `Γ_K` (nontrivial `V`) or `Γ_K = 0` (trivial `V`) finishes.
- C01 (§9.2, height hypotheses), repaired: "Prove: if `K` has height one and `K(x)/K` is immediate then `K[x]` is dense … In every height (as K19 states its Lemmas 4.6 and 4.7, without a height hypothesis): …", and Propositions 4.8–4.9 now read "for `K` of height one". Against the text: K19 Lemma 4.1 assumes rank one (K19 line 332), Lemmas 4.6 and 4.7 do not (lines 669–686), Propositions 4.8 and 4.9 do (lines 688, 703).
- N01 (§2.6, wording about K2SymbolsBrauer §10.27), repaired: "the hypothesis of K2SymbolsBrauer §10.27 (the integral closure of the valuation ring in `E` is finite, equivalently `Σ e_w f_w = [E : F]`)". That section on main says exactly this.

The repaired pattern (a source statement used without one of its standing hypotheses) I looked for again in every place that uses KK09 Proposition 2.14 or a nontriviality hypothesis: §§5.3, 5.4, 6.2, 6.3, 6.5, 6.6, 7.1, 7.3 and 9.3. Each carries the hypothesis or is vacuous for trivial valuations (rows below).

**Dependency check.** Output for the design README:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no supplier gap and I found no dependency that should have been one. Every supplier (LocalFieldsRamificationPartII, AxKochenErshov, RigidAnalyticGeometry, ClassicalAdicEtaleCohomology, PadicallyClosedFields, PerfectoidSpaces, DerivedModuleAlgebra, and the comparison-only AbhyankarLemma, AdicCoefficientsAndComparisonsPartII, EtaleCohomologyFoundations, K2SymbolsBrauer, PadicDifferentialEquationsAndRigidCohomology, FunctionFieldArithmetic, EtaleDualityAndPerverseSheavesPartII) is a roadmap on main; none is on the list of roadmaps never to be cited.

**Suppliers resolved on main this round.** LocalFieldsRamificationPartII §§1.3, 1.4, 1.5, 2.4 (finite tame over henselian: "`[L : K] = [κ_L : κ_K]·[Γ_L : Γ_K]` (no defect)"), 2.5 (henselian extension = one prolongation = linearly disjoint from `Kʰ`), 2.6, 2.7, 2.8 (`Lʰ = L·Kʰ`, `Lᵗ = L·Kᵗ`), 3.2, 3.5 (the splitting for maximal purely wild and maximal separable purely wild extensions), 4.1 (`isKrasner_of_henselianLocalRing`, stated for a normed field, hence height one; continuity of roots "needs no height hypothesis and is stated for any valued field"), 5.2, 5.3 (`algebraicIndependent_of_valuation_independent`); AxKochenErshov Conventions ("finitely ramified"), Layer 1 (`[k_L : k_K]·[Γ_L : Γ_K] ≤ [L : K]`; the value group of `Kᵃ` is a divisible hull), §2.3 (maximal immediate extensions exist; algebraically maximal fields are henselian; Hahn fields are maximal), §3.5 Checks (the immediate Artin–Schreier extension of the perfect hull of `k(t)`), §5.6; PadicallyClosedFields §0.2 ("core field", `V[1/p]`), §0.3 (the initial index as the index inside `Δ`); ClassicalAdicEtaleCohomology §5.3 (heading "Amplitude, tame quotients and Gauss extensions", with the Gauss valuation); K2SymbolsBrauer §10.27; EtaleCohomologyFoundations §F.0.A1; PadicDifferentialEquationsAndRigidCohomology §RD.0.47; RigidAnalyticGeometry §8.2 step (iii); PerfectoidSpaces §§P0.3, P0.10, P0.19–P0.20. Each exists with the subject it is cited for.

**Library declarations opened at the pins.** Mathlib: `Ideal.ramificationIdx` (`Mathlib/RingTheory/RamificationInertia/Ramification.lean`) is `(Module.length Sq (Sq ⧸ (q.under R).map …)).toNat` for prime `q`, junk `0` otherwise, so at a valuation ring it is the initial index, as §0.2 says; `Ideal.sum_ramification_inertia_eq_finrank` (`…/RamificationInertia/Basic.lean`) with `[IsDomain R] [Module.Finite R S] [Module.Flat R S]`; `Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`; `Module.free_of_flat_of_isLocalRing`; `Algebra.IsIntegral.finite`; `IsIntegralClosure.finite`; `IsIntegralClosure.isDedekindDomain`; `Algebra.EssFiniteType`; `Algebra.H1Cotangent.exact_δ_mapBaseChange`; `Valued.extensionValuation` and the instance `Valued.completable` (`Mathlib/Topology/Algebra/Valued/ValuedField.lean`); `Algebra.trdeg`; `Algebra.IsTranscendentalSeparable`, `Algebra.IsSeparablyGenerated`, `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic` (`Mathlib/FieldTheory/TranscendentalSeparable.lean`); `Valuation.HasExtension.mapValueGroup₀`; `isCyclic_tfae`. Tau Ceti: `TauCeti.ArtinSchreier.isGalois`, `.finrank_eq`, `.aut_apply_eq_add_translationHom`; `TauCeti.ConvexSubgroup`; `TauCeti.Ring.IsJapanese`; `TauCeti.ramificationIndex`; `TauCeti.Place.ramificationIdx`; `TauCeti.Henselization.directLimitEquiv` (`TauCeti/RingTheory/Henselization/DirectLimit.lean`); and `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`, which assumes `IsIntegrallyClosedIn k F` and `[Algebra.IsSeparable k k']`, so the README's bullet of §6.4 for a relatively *separable*-algebraically closed `K` is a different statement and no duplicate. Mathlib and Tau Ceti have no defect, defectless field, distance or deeply ramified field (the only "Ostrowski" hits are the classification of absolute values).

**Sample verified against the texts (15 targets, 11 sources).**

- §1.1: K10a (1.2); KN (9), (10) (KN lines 207–212, 249–252). Defect and fundamental inequality as stated.
- §2.2: K10a Theorem 1.1 (line 88), Corollary 2.2 (lines 300–307: defectless in `L` and `L` defectless at every prolongation; separable and purely inseparable variants); K10b Theorem 2.14, Corollary 2.15 (lines 399–409); KK05 Lemma 3.2 (line 288); KN Lemma 2.5 (line 256); Kbook Theorem 11.12 (line 206), Lemma 11.9 (line 155).
- §2.5: K10a Lemma 3.1 (line 997), Theorem 3.5 a)–d) (lines 1075–1082, finite `p`-degree in the hypothesis, as in the README), Lemma 3.7 (line 1111).
- §3.5: K11b definition of weakly distinguished (lines 28–30), Theorems 1.1, 1.2 (lines 48, 60–64); KR23 Lemma 2.5 (lines 525–529), Proposition 2.13 (lines 603–611).
- §4.1: KN Lemmas 2.3, 2.4 (lines 230–243).
- §5.1: K10a Lemma 2.27 (line 895; the arXiv wording is as the README reports); the rest as in the fourth round.
- §6.4: KK09 Propositions 2.14, 2.16 (lines 412–414, 441–449); K19 Lemma 5.9 (line 967) has the same slip and is not cited.
- §6.6: KK09 Proposition 2.14; the trivial and `p = 1` cases by computation (table).
- §7.2: GR03 Theorem 6.3.28 (lines 8232–8235 and its proof to line 8283), Proposition 6.3.6, Theorem 6.3.20, Proposition 6.3.11 (C01).
- §7.3: GR03 Definition 6.6.1, Proposition 6.6.2 (lines 8812–8820: rank one, "not discrete"); CKR Theorems 1.2–1.4 (lines 97–100, 137–138, 170–184); KR23 Theorem 1.2 (line 227: "nontrivially valued").
- §8.1: K10b (1.2) and the definition (lines 58–64), Lemma 2.5 (line 221), Corollary 2.6 (line 256), Lemma 2.8 (line 274).
- §8.2: K10b Theorem 1.1, Corollary 1.2 (lines 69–73, 91–95).
- §10.1: CN Theorem 2.1 (lines 202–205), Proposition 3.3 (line 286).
- §10.2: D23 Theorem 1.2 (lines 80–88); CN Theorem 4.1 (line 566).
- §10.3: CN §1 (the passage on the absolute inertia field, lines 155–157).

Also read for the repair: K19 Lemmas 4.1, 4.6, 4.7, Propositions 4.8, 4.9; KR23 definition of independent defect (lines 131–138) and Proposition 3.7 (lines 1018–1026). The author flagged no locator as unverified.

**Adversarial table** (sampled targets, headlines, repaired passages).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.4 separable form, repaired | trivially valued `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})`; `p = 1`; nontrivial `V` | hypotheses hold, `[κ_L : κ_K] = p`, purely inseparable, equality not claimed; purely inseparable in characteristic `0` is equality; `κ_K` perfect and separably closed in `κ_L`, so equal | holds |
| §6.4, purity of `Γ_K` | `nγ ∈ Γ_K`, `p ∤ n`; `n = p`; `Γ_K = 0` | `p^kγ ∈ Γ_K` by Hensel; `pγ ∈ Γ_K = pΓ_K` gives `γ ∈ Γ_K`; `Γ_L` torsion-free | holds |
| §9.2 as repaired | K19 hypotheses | rank one in Lemma 4.1, Propositions 4.8, 4.9; none in Lemmas 4.6, 4.7 | matches |
| §1.1 | `ℚ(√2)/ℚ` at `7`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)`; trivial `V` | `g = 2`, `e = f = 1`, `Σ = 2`; `g = 1`, `e = f = 1`, `d = p`; `e = 1`, `f = n`, `d = 1` | holds |
| §0.2 with Mathlib's index (used in §10.1) | `Γ_K = ℤ`, `Γ_L = ½ℤ`; `ℤ ×ₗ ℤ ⊆ ½ℤ ×ₗ ℤ`; `ℤ[1/2] ⊆ ℤ[1/2] + ⅓ℤ`; trivial `V` | ideals of `W` over `𝔪_V W` form a chain of length `#T`, `T = {0 ≤ γ < Γ_K^{>0}}`: `2`; `1 < e = 2`; `1 < e = 3`; `W/0 = L`, length `1 = e` | holds; elements of `T` lie in distinct cosets, so `ε ≤ e` |
| §2.2, route | `E′ = Kʰ(α)`; purely inseparable `α` with `α^{pⁿ} = Σ cᵢbᵢ^{pⁿ}` | `E = K(α)`, `d(E′/Kʰ) = d(E/K)`; `α = Σ cᵢ^{1/pⁿ}bᵢ ∈ K(cᵢ^{1/pⁿ})·Kʰ` | holds |
| §2.5 | `𝔽_p(t)` `t`-adic; `𝔽_p(t)` trivial; `𝔽_p(t, s)`; perfect `K` | `p = p·1`; `p = 1·p`; `p² > p·1`; `1 = 1·1` | holds |
| §3.5 | height one, `ℚ`, `a = √2` at `7`; `s` over `𝔽_p(t, sᵖ)`; trivial `V` | `Δ = Γ_K`, `v(a − ℚ) = ℤ`; `v(s − a) > v(a − K)` impossible since `v(a − K)` is unbounded or contains `∞`; `Kʰ = K`, vacuous | holds |
| §4.1, relative uniqueness | `K = ℚ((t))` composite `t`-adic and `p`-adic, `a ≡ 1 mod p` a non-square, `L = K(√a)` | topology is `t`-adic, `K̂ = K`; residue root `1` simple, no root; `p` splits in `ℚ(√a)`, two prolongations to `L·K̂ = L`, each unique over its restriction | holds; "relative to `W`" needed |
| §4.1, Krasner over henselian `K` | `σ ∈ Aut(Kᵃ/K(β))` | `v(α − σα) ≥ min(v(α − β), v(σβ − σα)) = v(β − α) > v(α − α′)`, so `σα = α`; `α` separable and purely inseparable over `K(β)` | holds |
| §5.1 | `X³ − X − 3` over `ℚ` at `3`; `a = t`; `X² − X − 2` | values at `±1, ±3`: `−3, −3, 21, −27`; discriminant `4 − 243 = −239`; one root of value `1`, others `0`; `(X − 2)(X + 1)` | holds |
| §5.6, Check | perfect hull of `k(t)`, `cₙ = Σ_{i ≤ n} t^{−1/pⁱ}` | `1/t − cₙᵖ + cₙ = t^{−1/pⁿ}`, `v(ϑ − cₙ) = −1/p^{n+1}`, distance `0⁻` | holds |
| §3.3, third Check | `z = ϑ + t^{1/ℓ}` | `v(y − z) = 1/ℓ > 0⁻`; conjugates differ since `v(i − i′) = 0 ≠ 1/ℓ`; degree `pℓ`, value `1/ℓ ∉ ℤ[1/p]` | holds |
| §6.3 | `p = 1`; trivially valued perfect and imperfect `K`; `ℚ_p` | henselian ⇔ all five conditions; tame ⇔ perfect ⇔ `κ_K = K` perfect; `Γ = ℤ` not `p`-divisible | holds |
| §6.5 | trivially valued imperfect `K`; nontrivial `K`, `p = 1` | core field `K`, not perfect, all algebraic extensions defectless: excluded by "nontrivially valued"; core field `κ_K` trivially valued of characteristic `0`, tame, and every extension defectless | holds |
| §6.6 | `p = 1`; trivial `V`; `ℚ` at `p` | `Kʰ`: same `Γ`, `κ`; `K` itself, residue field `K` possibly imperfect; `ℤ[1/p]`, `𝔽_p` | holds |
| §7.2 | `𝔽_p(t^{1/p})/𝔽_p(t)` trivial; `V ⊆ W ⊆ U` | `d(Xᵖ − t) = 0`, `H₁ ≠ 0`; `H₁(U/W) = 0` makes `U ⊗ Ω_{W/V} → Ω_{U/V}` injective | holds; C01 on the route |
| §7.3 | trivially valued `K`; `ℚ_p`; `K(ζ_p)` | `Ω_{Kˢ/K} = 0`; discrete, not deeply ramified, yet `ℤ_p = pℤ_p + ℤ_pᵖ`; `[Kᵗ(ζ_p) : Kᵗ]` divides `p − 1` and is a power of `p`, so `1` | holds |
| §8.1 | `𝔽_p(t, s)/𝔽_p`; Gauss on `K(x)`; trivial `V` on `F`, `trdeg 1` | `2 > 1 + 0`; `1 = 0 + 1`; `1 = 0 + 1` | holds |
| §8.2 | `𝔽_p(t, sᵖ)/𝔽_p`; degree one over trivially valued `K` | `2 > 1 + 0`, not defectless; `1 = 0 + 1` or `1 = 1 + 0`, always without transcendence defect | hypothesis needed |
| §8.4, second Check | `K = 𝔽_p(t)` trivial, `F = K(t^{1/p}, y)` | Gauss over a trivial valuation is trivial; `κ_F = F` inseparable over `K`; `t^{1/p} ∉ K(y′)`, purely inseparable over it | holds |
| §10.1 (headline) | `ℚ_p((t))`, `K(√t)`; `𝔽_p(t, sᵖ) ⊆ 𝔽_p(t, s)`; trivial `V`; `ℚ(√2)` at `7` | `Σ εf = 1 < 2`, not finite; `d = p`, not finite; `D = L`, `ε = e = 1`, finite; `Σ = 2`, finite | holds |
| §10.2 | same three | `d = 1`, `ε < e`; `d = p`; all five conditions true | holds |
| §10.3 | discrete `V`; divisible `Γ_K`; `ℚ_p(√p)`; Gauss over algebraically closed `K` | `ε = e`; `nγ ∈ Γ_K = nΓ_K` gives `Γ_L = Γ_K`; `e = 2`; `Γ_{K(x)} = Γ_K` divisible, defectless by §8.2 | holds |
| Headline, §1.4 | `q = 3`, `p = 2`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)`; `p = 1` | `d ∣ 3` and a power of `2`, so `1`; `p = p·1·1`; `d = 1` | holds |
| Headline, §5.4 | `𝔽_p(t)` `t`-adic; perfect hull of `k(t)ʰ` | inseparably defectless, not henselian; finite subextensions `e = pⁿ` defectless, yet an independent Artin–Schreier defect extension: finiteness needed | holds |
| Headline, §§5.2, 5.6 | `Γ_K = ℤ`; `Γ_K/H` without least positive element | no defect possible (`v(ϑ − K) ⊆ ℤ_{<0}` has a maximum); `{α > H}` and `H⁻` describe the same cut | consistent |
| §3.1 | `ℚ`: `0⁻ + 0⁺`; `ℤ ×ₗ ℚ`, `H = 0 × ℚ`; improper cuts | `(−∞, 0) + (−∞, 0] = (−∞, 0)`; `{m ≤ −1} + {m ≤ −1} = {m ≤ −2}`; `∅ = G⁻`, `G = G⁺` idempotent | holds |
| Examples of Layer 9 | `p ≥ 5`, `u² = s³ + 1` | discriminant `−27` a unit, genus one; residue roots `±1` simple; `{s}` separating | holds |

**Duplication audit.** By object, on main and in the open roadmap pull requests: "defectless", "defect extension", "initial index", "transcendence defect", "deeply ramified", "valuation basis", "henselian rational", "separably tame hull". On main they occur only as hypotheses, Checks or references (AxKochenErshov: a reference and the Check of §3.5; LocalFieldsRamificationPartII: Checks; K2SymbolsBrauer, EtaleCohomologyFoundations, AdicCoefficientsAndComparisonsPartII: hypotheses, compared in §§2.6, 7.3, 10.3; PadicallyClosedFields: the initial index of `p`-valued fields, compared in §0.2; PadicDifferentialEquationsAndRigidCohomology: valuation bases of normed spaces, compared in §0.3; PerfectoidSpaces: a reference to GR03 §6.6), or with another meaning ("valuation basis" for a basis of a topology in ClassicalAdicEtaleCohomology and ArcTopologyAndDescent; "transcendence defect" of a compositum in HeightsRationalPointsAndObstructionsPartII). The open pull requests that match carry these same roadmaps; none adds a roadmap on valued fields, the defect or local uniformization, and no package on the board plans the subject. No open pull request changes this roadmap, none drops an id it cites, it cites no id that only an open revision defines, and it is not a second copy of a roadmap on main.

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields; nothing shared (the first owns prolongations, the henselization, the tower, the extension classes, `IsTameField`/`IsSeparablyTameField` and Krasner's lemma in height one; the second pseudo-Cauchy sequences, maximal and algebraically maximal fields and the coarsening at `p`; the third the initial index of `p`-valued fields and the name core field; this roadmap cites each and owns the defect, defectless fields, distances and the general-height Krasner lemma).

**Completeness and organisation.** 11 layers, 47 targets, each with hypotheses, a locator and a *Needs:* line; every layer ends with its dependencies; the Checks I evaluated (all those of the sampled sections and of §§0.2, 3.1–3.3, 5.6, 8.4) are true and each separates a wrong variant. The layers are named by their mathematics; the README nowhere says it follows a source. This is a design: there is no `Suggested.lean`, nothing was elaborated (this lane does not elaborate), and the padding probe does not apply. No machine path, `set_option`, sorry'd data, pull-request number, algorithm or process word occurs in the README, the plan or the manifest.

**Headline theorems** (Summary), each a target with the hypotheses of the Summary: Ostrowski's formula (§1.4); the henselization criterion and "henselian defectless ⇒ algebraically maximal" (§§2.2, 2.4); the characterization in characteristic `p` (§5.4); tame fields (§6.3); independence by distance and deeply ramified fields (§§5.2, 7.3); stability and inertial generation (§§8.2, 8.4); finiteness of the integral closure (§10.1).

Downstream use: generalized stability theorem (§8.2; the planned roadmap on local uniformization, from "Downstream consumers"), 5 clauses: valued function field → Conventions, Mathlib `ValuationSubring`; without transcendence defect → §8.1 with `Algebra.trdeg` and LocalFieldsRamificationPartII §5.3; `K` defectless → §2.1; `F` defectless → §2.1; `Γ_K` cofinal in `Γ_F` (separable variant) → §0.1 with `Valuation.HasExtension.mapValueGroup₀`.

Downstream use: inertial generation (§8.4; same consumer), 7 clauses: `K` defectless → §2.1; without transcendence defect → §8.1; `κ_F/κ_K` separable → Conventions, `Algebra.IsTranscendentalSeparable`; `Γ_F/Γ_K` torsion-free → §0.1; standard valuation transcendence basis → §8.1; separating transcendence basis of the residue extension → `Algebra.IsSeparablyGenerated`; `F ⊆ K(T)ᵘ` → LocalFieldsRamificationPartII §§2.2–2.3.

Downstream use: finiteness of the integral closure (§10.1; "roadmaps on models over valuation rings"), 4 clauses: integral closure `D` → Mathlib `integralClosure`, LocalFieldsRamificationPartII §1.1; finite `V`-module → `Module.Finite`; `K` defectless in `L` → §1.1; `ε(Wᵢ/V) = e(Wᵢ/V)` → §§0.1–0.2.

**Copyright.** Beside the sampled locators I set these passages against their sources: the route of §2.5 (K10a proof of Theorem 3.5), the route of the second bullet of §4.1 (KN proof of Lemma 2.3), the definition of weakly distinguished in §3.5 (K11b §1), the route of §7.2 (GR03 proof of Theorem 6.3.28), the definition of §7.3 (GR03 Definition 6.6.1), the equivalences of §5.7 (CKR Theorem 1.4), the definition of independent defect in §5.6 (KR23 §1), the statement of §8.2 (K10b Theorem 1.1), the route of §2.2 (K10b proof of Theorem 2.14, which only refers to Endler), the five conditions of §10.2 (D23 Theorem 1.2), §10.1 (CN Theorem 2.1) and the lemmas of §9.2 (K19 Lemmas 4.6, 4.7). No sentence is reproduced or followed clause by clause; what is shared are standard names and lists of conditions that the mathematics fixes, and several routes (§§2.2, 4.1) are the README's own arguments. K10a's contents are §2 (preliminaries: §2.1 defect, §2.2 pseudo-Cauchy sequences, §2.3 cuts and distances, §2.4 Artin–Schreier extensions), §3 (inseparably defectless fields), §4 (§§4.1–4.6), §5 (another characterization), §6 (maximality). They do not map onto the layers: its §2.1 is spread over Layers 1–2, §2.3 is Layer 3, §2.4 is §5.1, §3 is §2.5, §6 is §3.4, and Layer 5 adds §§5.6–5.7 from KR23 and CKR; inside Layer 5 the order of §§5.2–5.5 is forced (§5.3 needs §5.2; §§5.4 and 5.5 need §5.3). No table, figure or list of examples is taken over.

Source independence: 27 passages compared with 11 sources, none shared beyond what the mathematics forces; largest share K10a, 76 of about 315 source citations; contents compared with K10a: independent.

Research link: Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, KK09 §1.

## Not verifiable

- KV14, Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89 and Delon81 are recorded as uncertified: their locators were read only through the certified papers that quote them (K19 for KV14, KN and K10a for Warner89, CN for Endler72).
- The author's corrected version of K10a (24 February 2020), the stated basis of the wording of Lemma 2.27 and of the route for Lemma 2.31 in §5.1, is not among the texts I had; the statements were checked by computation (table, §5.1).
- Outside the sample I did not reopen BCK, RS, K16, K11, G68, T13 or K19c this round; for them the earlier rounds' reading stands. The route of §3.5 for the invariance of distances was not checked step by step (the statement is KR23 Lemma 2.5 as printed).
- Nothing was elaborated: a design has no Lean file.

## Source issues

- **Error** in KK09 at Proposition 2.16: the source concludes equality of residue fields for a subfield separable-algebraically closed in a separably tame field; it should assume the place nontrivial on the subfield, as its Proposition 2.14 does; affects a stated result.
- **Error** in K19 at Lemma 5.9: the source states the same equality of residue fields without a nontriviality hypothesis; it should assume the valuation nontrivial on the subfield (trivially valued `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})` refutes it); affects a stated result.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source gives every root the value of `a` when that value is nonnegative; it should say one root has that value and the others value zero when it is positive; affects the proof.
- **Gap** in KN at Lemma 2.3: the source says the extension of the valuation from the completion to the compositum is unique; it should say unique among those restricting to the given valuation on `L` (it fails otherwise in height two); affects nothing.

## For the human reviewers

- Scope/licence: Kbook is an unpublished book draft (chapter 11, 2011), held locally; two bullets of §2.1 of `packages/DefectOfValuedFields/design/README.md` cite it alone.
- Licence: the author's corrected version of K10a (24 February 2020), neither the published nor the arXiv text, is the stated basis of Lemmas 2.27 and 2.31 in §5.1.
- Not tested: KV14 is behind a paywall; the inputs of §9.2 taken from it were read only through K19.
- Scope: the roadmaps on local uniformization, deeply ramified fields and additive polynomials named as consumers or owners are planned only; none is on main, in an open pull request or a package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6cae705266c29e101c466e315cb863545a40dca2", "job": "REV-DESIGN-DefectOfValuedFields~5", "model": "fable", "worker": "chris-x29"} -->
