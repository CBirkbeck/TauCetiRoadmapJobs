<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27355#issuecomment-7503645509 -->
Review (claude) of b767668

Verdict: accepted
Conditional on the announced gaps: `principalization-by-blowups`

**Source independence:** 14 passages compared with 12 sources (definitions of §§2.1, 3.1, 3.3, 3.4; statements of §§0.3, 1.1, 4.3, 5.2, 7.2; routes of §§0.3, 3.5, 6.3, 7.2, 7.3), none shared beyond formulas and standard terms; largest share KK05, 15 of 100 locators; contents compared with KK05: independent.

**Research link:** The headline targets are Abhyankar's inequality (Abhyankar 1956, via Huneke–Swanson 2006), the uniformization of Abhyankar places (Knaf–Kuhlmann 2005; Cutkosky 2022) and the reductions to height one (Novacoski–Spivakovsky 2014; Temkin 2024), prerequisites of current work on local uniformization in positive characteristic; rests on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted, conditional on the one declared supplier gap (`gap:principalization-by-blowups`, used only by the logarithmic form of §6.2). I found no false statement, no missing hypothesis and no ownership conflict: the fifteen sampled targets agree with their sources at the stated locators, `Suggested.lean` elaborates with `sorry` as its only warning, none of its ten theorems is padding, and every supplier section and library declaration cited exists where it is cited. There are three small corrections and two format notes, none blocking.

There are no findings.

## C01 — The separatedness hypothesis of §6.4 is not needed for the conclusion stated there

A reader of §6.4 (line 1049) and of `hasLocalUniformization_of_dim_le_three` will conclude that local uniformization is open for non-separated quasi-excellent threefolds, and the second Check (line 1063) reinforces this by calling the plane over `ℤ` with doubled zero section "outside the statement". The conclusion holds there all the same. Form (a) of §3.2 concerns only the local ring `O_{X,x}` and `V`. An affine open neighbourhood `U` of the centre point is separated, integral, Noetherian, quasi-excellent and of dimension at most three, with the same function field and the same local ring at `x`; AdicCoefficientsAndComparisonsPartII §PA.0.12 applies to `U`, so (d) holds on `U`, hence (a) at `O_{X,x}`, and §3.2 on the Noetherian `X` (its route uses only Tag 080M, for quasi-compact quasi-separated schemes) returns (c) and (d) on `X` itself.

The smallest change: drop "separated if of dimension three" from §6.4 and the `hsep` argument from the Lean statement, with the route beginning "replace `X` by an affine open neighbourhood of the centre point"; the Check then says that the doubled plane is covered although §PA.0.12 does not apply to it directly. If the author prefers to keep the hypothesis, the Check would say that it is the route's hypothesis and not a limit of the result.

## C02 — §5.4 states an equivalence with no locator

§5.4 (line 902) is the only theorem of the sampled sections without a source reference, so a reader cannot tell whether the characterization of quasi-monomial valuations on algebraic local rings in every characteristic is in the literature or new here. I checked the route: for a nontrivial real `v` with equality in §0.3, C22 Theorem 1.3 with `t = 1` gives a regular algebraic local ring `R′` over `R` with parameters whose values are a `ℤ`-basis of `Γ_v`; `R′` is essentially of finite type over `R`, hence a local blow-up (§2.1), and the truncations of §1.1 with rationally independent weights give `v = val_{y,α}`. The statement is therefore supported by C22 Theorems 1.1 and 1.3 (C22 lines 76 and 103), and in characteristic zero by ELS03 Proposition 2.8 and JM12 Proposition 3.7. Adding "(C22 Theorems 1.1, 1.3 with `t = 1`; in characteristic zero ELS03 Proposition 2.8)" at the statement is enough.

## C03 — The summary attributes regular local rings to Tau Ceti

The last sentence of the second summary paragraph (line 42) says "Blow-ups, modifications and regular local rings are Tau Ceti's", while Conventions (line 92) and the supplier contracts (line 1297) say correctly that a regular local ring is Mathlib's `IsRegularLocalRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean`); Tau Ceti supplies its theory (domain, quotients, localization). Write "regular local rings are Mathlib's, with Tau Ceti's theory of them", or simply "regular schemes".

## N01 — The docstring of `isUniformizable_of_charZero` cites only T24 Remark 2.1.11 (iii)

Part (iii) of that remark is Zariski's statement for varieties; the quasi-excellent generality stated is part (iv), which README §6.2 cites correctly as "(iii)–(iv)". Use the same locator in the docstring.

## N02 — Two reference entries are incomplete

dMN20 is given as "J. Algebra (2020)" and ELS03 as "Amer. J. Math. 125 (2003)", without volume or pages; the other journal entries have them.

## Verified sound

**Elaboration.** `lake env lean` on `packages/LocalUniformization/Suggested.lean` from the content repository: exit 0, ten `declaration uses sorry` warnings and nothing else. One `import Mathlib` and five `TauCeti.*` modules, all present at the pin; no `set_option`, no sorry'd data (the seven definitions have real bodies), no line over 100 characters, no machine path in any of the four files.

**Signatures.** `#check @name` for all 17 declarations on a copy: no declaration lost a binder; each elaborated type agrees with its README statement (the Abhyankar inequality compares in `WithBot ℕ∞` as the README says; `Dominates` takes `[IsLocalRing R] [Algebra R K]`; `IsLocalBlowup` and `HasLocalUniformization` take any `[Algebra R K]`).

**Padding probe.** Each of the ten sorried theorems tried with `simp`, `rfl` and `infer_instance` on a copy: 30 attempts, 30 failures (`simp` made no progress or left goals; `rfl` and `infer_instance` do not apply). None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems** (README summary, four items; module docstring, seven bullets): Abhyankar inequality and equality case (stated); monomial valuations (stated); Knaf–Kuhlmann and Zariski (stated); the two reductions to height one (stated); also the equivalence of forms, the cofinal form in characteristic zero and dimension at most three (stated). Not statable and named in the docstring with the reason: the logarithmic forms of §§3.3, 6.2, 7.3 (no strict normal crossings divisors on schemes at the pins; I found none in the pinned Mathlib or Tau Ceti).

**Sources: the seeded sample (15 targets), all read at the locator.**

- §0.2: HS06 Propositions 6.6.4, 6.6.6 (HS06 lines 5869, 5923): height at most rational rank; agrees.
- §0.3: HS06 Theorem 6.6.7 begins on printed p. 132 and continues on p. 133 (HS06 lines 5937–5946); clauses (1)–(3) agree, "discrete" in (3) being HS06 Definition 6.6.1's `ℤⁿ` lexicographic; Lemma 6.6.8 (line 5948); T24 Lemma 2.1.3 gives `h ≤ dim O_{X,x}` (T24 line 160). The route by counting lengths is not HS06's proof (which goes through completion and Cohen's structure theorem).
- §2.2: KK05 §4 (KK05 lines 326–335): monoidal and quadratic transforms, regular of dimension at most `dim R` when the centre is generated by part of a regular system of parameters; agrees. The parameter statement is the README's own; I recomputed it (below).
- §2.5: JM12 §3.1 and Proposition 3.1 (JM12 lines 850–880); Te14 Definition 7.23 (Te14 line 2239); agree.
- §3.1: NS14 Definitions 2.20–2.22 (NS14 lines 646–690); agree, with the README's "nonzero" added.
- §3.2: NS14 Definitions 2.8, 2.11, Lemmas 2.9, 2.10 (lines 203, 353, 229, 297); T24 Definition 2.1.6 (line 179); T13 Remark 1.3.4; Stacks Tag 080M (Lemma 35.3) as described.
- §3.5: KK05 Lemma 5.1 (lines 570–585) and KK09 Lemma 3.7 (1)–(3) (KK09 line 709); agree.
- §4.1: dMN20 §2 and Theorem 2.1 (dMN20 lines 55–78): the matrix `A_{J,j}` replaces the `j`-th entry by the sum over `J`; C22 Definition 4.2, Proposition 4.3 (C22 lines 306, 315); agree.
- §4.2: KK05 Lemma 4.2 (line 376), with its attribution to Zariski and to the cited Theorem 2.2; agrees.
- §5.2: KK05 Theorem 1.2 (lines 118–128): defectless, separable residue extension, torsion-free quotient, `dim R ≤ 2`, Nagata in dimension two, the two dimension cases; agrees clause by clause.
- §5.4: no locator (C02); route checked against C22 Theorems 1.1–1.3 (C22 lines 76–107).
- §5.6: KK09 Theorem 1.6 (KK09 line 231) and K00 Theorem 6.2 (K00 line 946); agree, and the README rightly drops the assertion on residue fields (Source issues).
- §6.1: K00 Theorem 15.1 (K00 line 2160); agrees.
- §6.3: JM12 Proposition 3.7 with the Abhyankar equality (3.4) (JM12 lines 1104–1113); agrees.
- §6.4: no source locator; AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12 on main state what is used (C01).

Also read, outside the sample, because headline theorems rest on them: NS14 Theorems 1.1–1.3 (lines 61–80), T24 Definition 2.1.9, Remark 2.1.11, Lemma 2.2.6, Theorem 2.3.1 (lines 196, 205, 294, 392), KK05 Theorem 1.1 and Theorem 4.1 with (T), (NC), (V) and cases (1)–(3), MN15 Lemma 2.4.3 and Proposition 2.4.4, C22 Theorems 1.1–1.3, Stacks Tags 02ND and 080B, T08 Theorem 1.1 (iii) and Definitions 2.2.6, 2.2.10.

**Adversarial table.**

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `rationalRank_add_trdeg_le_ringKrullDim` (§0.3) | `R = K` a field, `V = K`; `k[x,y]_{(x,y)}` with order valuation; values `(1, √2)`; arc `y ↦ s(t)`; non-Noetherian `R = V`, values `(1, √2)` | `0+0 ≤ 0`; `1+1 = 2`; `2+0 = 2`; `1+0 < 2`; `2 > 1 = dim` (so Noetherian is needed and is in the signature) | holds |
| `free_and_fg_of_rationalRank_add_trdeg_eq` | order valuation; `(1, √2)`; lexicographic `ℤ²` | `Γ = ℤ`, `κ_V = k(y/x)` finitely generated; `Γ = ℤ + ℤ√2 ≅ ℤ²` free of rank 2; `Γ = ℤ²` | holds; third clause of the README (height) correctly not in Lean's first-clause statement |
| §0.3 third clause, Check 6 | `W` = order valuation, `V̄` = `(y/x)`-adic | `v(x) = (1,0)`, `v(y) = v(x) + v(y/x) = (1,1)`; height 2, `2 + 0 = 2` | agrees |
| §0.4 dimension formula | `k[x,y]_{(x)}`; `k[x,y]_{(x,y)}` | `1 + 1 = 2`; `2 + 0 = 2` | agrees |
| `existsUnique_monomialValuation` (§1.2) | `d = 0` (`R` a field, empty family); `α = (1, √2)`; `α = (1,1)`; `α = (1,0)` on `x + y`, on `x = (1+y)x − xy`; `α = (0,0)`; `ℤ_{(p)}[y]_{(p,y)}`, `α = (1, 1/2)`, `p − y²`; `α = (0,1)` | trivial valuation, empty sum `= 0`; `val(y² − x³) = min(2√2, 3) = 2√2`; `2`; `min(1,0) = 0` and `min(1,1) = 1`; trivial, sums of unit monomials are nonzero (initial form nonzero) so value `0`; `min(1,1) = 1`, initial form `P − Y² ≠ 0` in `𝔽_p[P,Y]`; `y`-adic valuation of `ℚ(y)` | holds; uniqueness follows from the first three clauses (two minimal valuations agree on `R`, hence on `K`); minimality for weights with zeros checked by expanding in the positive-weight parameters to order `N` with `N·min α⁺ > val(f)` |
| §1.3 Sally | `k[x,y]_{(x,y)} ⊊ k[x,y/x]_{(x,y/x)}`; `k[x,y]_{(x,y)} ⊆ k[x,y]_{(x)}` | `mS = xS`, `ℓ = 1 < 2`; dimensions `2 ≠ 1`, `m_S ∩ R = (x)` | agrees |
| `Dominates` | `V = K`, `R` not a field; `R ⊆ V` local subring | centre `0 ≠ m`: false; equals `R ≤ V.toLocalSubring` | determines the notion |
| `IsLocalBlowup` (§2.1) | cusp `k[t²,t³]`, `s = {t}`; order valuation, `s = {y/x}`; prime `(x, y/x − 1)` | `k[t]_{(t)}`; `k[x,y/x]_{(x)} = V`; `y/x − 1` is a unit of `V`, so not the centre | the centre condition excludes the wrong localization |
| §2.2 parameters | general `s, d`; `(x², y²)` on the order valuation | quotient of the chart by `y₁, Y₂…Y_s, y_{s+1}…y_d` is `κ_R`; dimension `(d−s)+(s−1)+1 = d`; `k[x, xt, t²]_{(x,xt)}`: `t` integral, not in the ring (odd `t`-degree needs a factor `x`), so not normal | agrees |
| §2.3 Check | `z² = xy`, `p = (x,z)` | `R_p`: `x = z²/y`, a DVR; `R/p = k[y]_{(y)}`; `R` not regular | agrees |
| §2.4 Check | `T = k[x, y/x²]_{(x, y/x²)}` | chain of length 2 through `k[x,y/x]_{(x,y/x)}` | agrees |
| `hasLocalUniformization_tfae` (§3.2) | zero ideal; doubled origin; cusp; a modification with an extra component | blow-up along `⊥` empty, so `I ≠ ⊥` is needed and present; two centres, the statement fixes `c`; ideal `(t², t³)`; a regular stalk is a domain, so only the main component passes through the lift | (a)⇒(c)⇒(d)⇒(a) each checked; Tau Ceti's `IsModification` asks dense preimage, satisfied by blow-ups of integral schemes (Tag 02ND) |
| `IsUniformizable` (§3.3) | `A¹_ℚ`, `V = ℚ[t]_{(t)}`; `Z = X` | every nonzero ideal invertible, blow-up an isomorphism: uniformizable; blow-up empty, no `X`-morphism from a nonempty scheme | the restriction to `I ≠ ⊥` is needed and stated as the roadmap's |
| §3.3 Remark 2.1.11 (ii) route | composite centre | `(f₁f₂)⁻¹(D ∪ Z₁ ∪ f₁(Z₂)) = f₂⁻¹(f₁⁻¹(D ∪ Z₁) ∪ Z₂)` since `f₁⁻¹f₁(Z₂) ⊆ Z₂ ∪ f₁⁻¹(Z₁)` | holds |
| §3.5 | `ℚ(t)(√(1+t))`; `ℚ(t)(√t)` | `1 + t ≡ 1`, a square in the henselization; `e = 2` | agrees |
| §4.1 | `v = (1, √2)`, `M₁ = z₂`, `M₂ = z₁²` | `z₂ = z₁z₂′`, `v(z₂′) = √2 − 1 < 1`, `z₁ = z₁′z₂′`: `M₁ = z₁′z₂′²`, `M₂ = z₁′²z₂′²`, `M₁ ∣ M₂` | agrees; `Aβ ≤ Aα` would give `v(M₂) ≤ v(M₁)` |
| §4.2 | `ℤ + ℤ√2`, `α = √2 − 1`; lexicographic `ℤ²`, `α = (1, −5)` | coordinates `(0,1)` in `(1, √2 − 1)`; basis `((1,−5),(0,1))`, determinant `1`, coordinates `(1,0)` | agrees |
| `exists_smooth_model_of_abhyankar` (§5.1) | trivial valuation `V = F`; `k(x,y)`, `(1, √2)`; `𝔽_p(t)(x)` at `x^p − t` | `S = F`: `n = 0`, `dim = 0`, formally smooth because `F/k` is separably generated; `A²` at the origin, `n = 2`; residue field `k(t^{1/p})` not separably generated, hypothesis fails as it must | holds; finitely generated residue field makes separable = separably generated |
| §5.2 | Gauss valuation over `ℤ_{(p)}`; `v(x) = 1/2` | `rr = 0`, dimension `0 + 1`; `Γ_V/Γ_ℚ ≅ ℤ/2`, excluded | agrees with KK05 Theorem 1.2 |
| §5.4 | trivial `v`; order valuation; arc | `R = F`, both sides `0`; `α = (1,1)`, `1+1 = 2`; `1+0 < 2` | holds (C02 for the locator) |
| §5.5 route | `aᵢ ∉ V₀` | `aᵢ⁻¹ ∈ m_{V₀} ∩ A ⊆ q`, so `aᵢ ∉ V` for the Rees valuation; `bⱼ ∈ q ⊆ m_V` | the Rees valuation lies in the open set |
| §5.6 | `K = 𝔽_p(t)`, `F = K(x)`, `x^p − t`; `ℚ(√x)` | `A¹_K` smooth at the centre, `T = {x}`, `κ_V = K(t^{1/p})` inseparable; `T = {√x}` | inertial generation holds, residue separability does not (Source issues) |
| `exists_smooth_model_of_charZero` (§6.1) | trivial valuation; cusp | `S = F`; `Z = {y/x}` in the local ring of the normalization | holds |
| `isUniformizable_of_charZero` (§6.2) | `A²_ℚ`, three lines; Cartier divisor `y² = x³` | total transform at the generic point of `E` is `E`; identity as blow-up along the cusp is not a log desingularization | cofinal form holds; the Check motivates the declared gap |
| `hasLocalUniformization_of_dim_le_three` (§6.4) | cone `z² = xy` (also in characteristic 2: chart `z′² = y′`); doubled plane over `ℤ` | one blow-up, regular; affine neighbourhood separated of dimension 3 | holds; hypothesis superfluous (C01) |
| `hasLocalUniformization_of_height_one` (§7.1) | trivial valuation; `s = ∅` in the closure hypothesis; `q = 0` | dominates only a field, which is regular: conclusion holds without the hypothesis; gives `A_q` up to the isomorphism clause; gives the fraction field | holds; matches NS14 Theorem 1.1 with the closure under isomorphism added |
| §7.2 Check | cone, `Y = V(x,z)`, `a = y` | `y`-chart `z = z′y`, `x = z′²y`: `k[y,z′]`, strict transform `V(z′) ≅ Y`; blow-up along `(x,z)`: charts `k[x, z/x]`, `k[x/z, y]`, strict transform empty | agrees |
| `isUniformizable_of_height_one` (§7.3) | trivial valuation; non-log reading | centre the generic point, every blow-up regular there; T24 line 468 says the non-logarithmic case uses only Lemma 2.2.6 (i) | holds |
| `IsQuasiExcellentRing`, `IsQuasiExcellentScheme` | against SchemeAndStackFoundations §0.21 | `IsGRing ∧ J-2`, Noetherian inside `IsGRing` (Tau Ceti `GRing.lean`, field `isNoetherianRing`); "every affine open" is that section's `.affine_iff` | same notions |

**Library declarations opened at the pins.** Mathlib: `IsRegularLocalRing` (`RingTheory/RegularLocalRing/Defs.lean`, extends `IsLocalRing`, `IsNoetherianRing`), `ValuationSubring.ValueGroup`, `LocalSubring.ofPrime`, `LocalSubring.exists_le_valuationSubring`, `ValuationSubring.isMax_toLocalSubring`, `Algebra.IsSmoothAt` (an abbreviation for formal smoothness of the localization, as Conventions says), `Algebra.IsTranscendentalSeparable`, `Algebra.IsSeparablyGenerated`, `Algebra.IsEtaleAt.exists_isStandardEtale`, `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`, `AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `Ideal.height_le_spanFinrank`, `MvPolynomial.isRegularRing_of_isRegularRing`, `topologicalKrullDim`, `AlgebraicGeometry.Scheme.IsSeparated`, `Scheme.fromSpecStalk`. Tau Ceti: `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `IdealSheafData.blowup`, `isProper_blowupToBase`, `Ideal.affineBlowup`, `IsModification` (proper, isomorphism over a dense open with dense preimage) and `.birational`, `IsRegular.of_smooth`, the six `IsRegularLocalRing`/`IsRegularRing` lemmas, `Ring.IsNagata`, `Excellence.IsUniversallyCatenary`, `Excellence.IsGRing`, `Excellence.regularLocus`. All 34 exist with the stated meaning. Neither library has the Abhyankar inequality for local rings (Tau Ceti's `Place/Extension/Abhyankar.lean` is Abhyankar's lemma on ramification), monomial valuations, local blow-ups or quasi-excellence.

**Supplier citations resolved** (on main unless said): LocalFieldsRamificationPartII Conventions, §§2.1, 2.3, 5.1, 5.2 (a run-in heading), 5.3; DefectOfValuedFields (open pull request) Conventions, §§2.1, 2.3, 8.1, 8.4; IntegralClosureOfIdealsAndReductionsPartII (open pull request) Conventions, §§8.1 (a)–(c), 9.6, 12.2, 12.5 (c), 12.7 (c), 12.9; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; AdicCoefficientsAndComparisonsPartII §§PA.0.8, PA.0.10–PA.0.12, PA.1.3 (run-in heading), Layers PA.1, PA.4, PA.6; SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.16–4.20; ArcTopologyAndDescent §0.7; EllipticKTheory §6.4; ClassicalAdicEtaleCohomology §2.4; EtaleDualityAndPerverseSheavesPartII Layer 2; LogicAndDefinabilityInNumberTheoryPartII §1.3b; LogCalabiYauPairs §3.2 (open pull request). Each section exists and says what is assumed of it.

**Dependency check.** `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`: no UPWARD or CYCLE line. All five suppliers precede LocalUniformization in the merge order.

**Declared gap.** `gap:principalization-by-blowups`: same slug in the plan and under the supplier's subsection of the README; supplier ResolutionOfSingularitiesCharacteristicZero §7.7; the sentence asks exactly for blow-up centres over `V(J)` on a regular `X`, which §7.7 on main does not state (it gives a projective modification and says nothing of the centres); T08 Definitions 2.2.6 and 2.2.10 (iii) support it. Precise and minimal. The acceptance is conditional on it; only the logarithmic half of §6.2 uses it, and no Lean statement does.

**Duplication and ownership.** Searched main and the open pull requests' heads, by object, for local uniformization of valuations, the Abhyankar inequality for local rings, monomial and quasi-monomial valuations, the graded ring of a regular local ring, Sally's theorem, Perron and quadratic transforms: no other owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (SchemeAndStackFoundations declares its quasi-excellence predicates in its own namespace). No second copy on main; no cited id dropped by an open pull request; no other open pull request changes this roadmap.

Overlap check: read DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, IntegralClosureOfIdealsAndReductionsPartII, LogicAndDefinabilityInNumberTheoryPartII, NashBlowups; inertial generation as a sufficient condition is DefectOfValuedFields §8.4's and only the necessary condition (§5.6) is here; the monomial valuation `v_w` of a polynomial ring is IntegralClosureOfIdealsAndReductionsPartII §12.9's and the valuation of a regular local ring is here, with the restriction stated; quasi-excellence is SchemeAndStackFoundations §0.21's; resolution in dimension at most three is AdicCoefficientsAndComparisonsPartII's; nothing has two owners.

**Organisation.** Layers are named by their mathematics and ordered by their dependency lines. KK05 has the largest share of the layers' locators (15 of 100); its sections (introduction, valuation independence, inertial generation, rational function fields, general case) correspond only to §4.3 and §§5.1–5.2 here, its §§2–3 being imported.

Source independence: 14 passages compared with 12 sources (definitions of §§2.1, 3.1, 3.3, 3.4; statements of §§0.3, 1.1, 4.3, 5.2, 7.2; routes of §§0.3, 3.5, 6.3, 7.2, 7.3), none shared beyond formulas and standard terms; largest share KK05, 15 of 100 locators; contents compared with KK05: independent.

Research link: The headline targets are Abhyankar's inequality (Abhyankar 1956, via Huneke–Swanson 2006), the uniformization of Abhyankar places (Knaf–Kuhlmann 2005; Cutkosky 2022) and the reductions to height one (Novacoski–Spivakovsky 2014; Temkin 2024), prerequisites of current work on local uniformization in positive characteristic; rests on the sources read.

Downstream use: Knaf–Kuhlmann's theorem (§5.1, the roadmap's stated goal for the model theory of valued function fields), 8 clauses: function field → Mathlib `IntermediateField.FG`; `V ⊇ k` → `ValuationSubring` with `Algebra k V`; no transcendence defect → `Module.rank ℤ`, `Algebra.trdeg` (notion of DefectOfValuedFields §8.1); separable residue field → `Algebra.IsSeparablyGenerated`; local ring of a model → `Subalgebra`, `Algebra.EssFiniteType`, `IsFractionRing`; domination → `Dominates` (§0.1); smoothness → `Algebra.FormallySmooth`; monomials in parameters → §1.2 and Conventions, written out. Elaborates as stated.

Downstream use: monomial valuation at a regular local ring (§1.2, named by the downstream consumers), 5 clauses: regular local ring → Mathlib `IsRegularLocalRing`; parameters → a family generating the maximal ideal with `ringKrullDim R = d`; weights in `ℝ_{≥0}` → `Fin d → ℝ` with `0 ≤ α i`; real valuation → `AddValuation K (WithTop ℝ)`; minimality and values → the statement itself. Elaborates as stated.

Downstream use: "valuation by valuation" arguments (§§3.2–3.3, 6.2), 4 clauses: centre → `IsCentre` (valuative point of AdicCoefficientsAndComparisonsPartII §PA.1.3); cofinal form → `IsUniformizable`; scheme form → `hasLocalUniformization_tfae`; quasi-excellent `ℚ`-scheme → `IsQuasiExcellentScheme` with characteristic-zero residue fields. I wrote the passage from the cofinal form to form (a) on a copy of the file (`isUniformizable_of_charZero` at the unit ideal, then the equivalence of forms): it elaborates with no hypothesis beyond the README's.

## Not verifiable

- A65 (§4, Theorem 2), A56v (Lemma 12; Theorems 1 and 3), Z40 (Theorem 2 and the main theorem), Z44r (Theorem U1) and E79 are recorded as uncertified and were not read. The second half of §2.4 (the union of an infinite quadratic sequence is `V`) and the case `trdeg(κ_V/κ_R) = 0` of §4.4 rest on A56v and A65 alone; their attributions agree with what HS06 Theorem 14.5.2, KK05 §4 case (3) and T24 Remark 2.1.11 (iii) say of them.
- Outside the sample I read only the opening lines of HS06 Theorems 6.7.9, 8.8.1, 14.5.2 and B.3.2 and of NS14 Lemmas 2.12–2.19 and NS16 Theorem 3.1, and did not open ELS03 Proposition 2.8 or CP19 Proposition 4.6.
- The published numbering of KK09 was not compared with the arXiv version the README cites (it says "numbering of v1").
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in KK09 at Theorem 1.6, arXiv v1 p. 6: the source says smooth uniformizability over the valuation ring of the base forces the residue field extension to be separable; it should assert only inertial generation and separability of the function field, since the place of `𝔽_p(t)(x)` at `x^p − t` is smoothly uniformizable with inseparable residue field; affects a stated result.

## For the human reviewers

- Licence: five sources (A65, A56v, Z40, Z44r, E79 in `packages/LocalUniformization/sources.toml`) are paywalled and cited by locator only; §§2.4 and 4.4 depend on two of them for statements no certified source proves.
- Scope: §5.6 deliberately states less than the published KK09 Theorem 1.6, whose residue-field assertion the README's Check refutes (README line 954); a human may wish to confirm the counterexample before the erratum is registered.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b7676689139fcf0bb4d437ecc15c2325bb9d4c80", "job": "REV-PKG-LocalUniformization", "model": "fable", "worker": "chris-x29"} -->
