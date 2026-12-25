<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45688#issuecomment-8077087676 -->
Review (claude) of 0fa5089

Verdict: needs_changes

**Source independence:** 8 passages compared with 1 source, none shared; largest share OAI26lib, 35 of 35 locators; contents compared with OAI26lib's folder structure: independent.

**Research link:** the two named statements are steps toward the log resolution statement of ResolutionInPositiveCharacteristic, which DivisorClassesOnSurfacesOverFiniteFields takes as input for the Tate conjecture for divisors on surfaces and the function-field leading-coefficient formula (README Summary; OpenAI 2026 library). Inseparable defect is Kuhlmann's (2010), Tits' lemma as in Conrad (2015), through the supplier roadmaps.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 38 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 3.5(a) asserts `‖g(c_e)^p − f(c_e)^p‖ = ‖g(c_e) − f(c_e)‖^p`, which is false in an ultrametric normed ring; only `≤` holds.

   An implementer who follows step 1 of the route of 3.5 (line 586) would try to prove an equality that fails, and a reader takes from it that p-th powers are norm-multiplicative in `A`, which the section's own generality (`A` an ultrametric normed commutative ring, not a field) excludes. In `A` one has `g(c)^p − f(c)^p = (g(c) − f(c))^p`, as `p = 0` in `A`, and the norm of a p-th power is only bounded by the p-th power of the norm.

   Instance: `E = 𝔽_p((t))` with `‖t‖ = 1/2`; `A = E[ε]/(ε²)` with `‖a + bε‖ = max(‖a‖, ‖b‖)`, an ultrametric normed commutative ring; `f` the inclusion; `g = id + ε·D` with `D = t·d/dt`, a derivation with `‖D(c)‖ ≤ ‖c‖`, so `g` is a contractive ring map. For `c = t`: `g(c) − f(c) = εt` has norm `1/2`, so the right side is `2^(−p)`; the left side is `‖(εt)^p‖ = 0`.

   The smallest change: replace the `=` by `≤` in that display, so that it reads `‖g(c_e)^p − f(c_e)^p‖ ≤ ‖g(c_e) − f(c_e)‖^p ≤ δ^p·‖c_e‖^p`. On the instance this gives `0 ≤ 2^(−p)`, true, and the rest of the step (`δ ≤ a·max(δ^p, r)`, hence `δ ≤ a·r`) uses only the upper bound. Statement 3.5(a) itself is unchanged; it agrees with the source declaration (OAI26lib line 41 of FR/NormedLift.lean, `IsPBasis.dist_le_of_near`).

**Summary.** The package is sound in its statements: every sampled locator names a declaration that is in the cited file with the hypotheses the README gives, every supplier section exists and states what is used, `Suggested.lean` elaborates with `sorry` as its only warning, and no stated result failed an instance. One finding: a displayed equality in the route of 3.5(a) is false in a general normed ring, where only the inequality holds; the bound it serves is unaffected, and the repair is one symbol. There are four small corrections and two format notes, none blocking.

## C01 — 6.1(c) infers a potent extension from a potent arc `E → E[[T]]` for every normed field `E`, but a potent extension asks for an ultrametric `Ω`.

The definition a few lines above (line 1122) requires "some ultrametric normed field `Ω`", and says no ultrametricity is asked of `E`. So for `Ω = E` the inference at line 1134 needs `E` ultrametric. The sentence is not false: an archimedean normed field has no potent arc into itself (its bounded additive maps are continuous, so every higher coefficient map vanishes), but that is not what the route "take `y = z`" proves. Adding "for ultrametric `E`" to the second clause of (c) makes the inference immediate.

## C02 — The manifest's locator does not name the file that carries every locator of 3.5.

`sources.toml` lists, under `RingTheory/Frobenius`, the files PBasis, Field, MonomialBound, OrthonormalBasis, ResidueBasis, AlmostOrthogonal and Completion. The README's 3.5 cites seven declarations of FR/NormedLift.lean, and 2.2 cites NA/ContractiveHom/Metric.lean; neither file is in the manifest's list, though both are in the README's References. Conversely the manifest names FR/Field, NA/SphericalCompleteness and the file Simultaneous/CappedMotion/Abhyankar.lean, which no section of the README cites. Bring the `locator` in line with the list in `## References`.

## C03 — The Scope paragraph on p-bases sends rings with `p = 0` to a section of DerivedDeRhamCohomology that main does not have.

"DerivedDeRhamCohomology Layer 0 (its section on p-bases of local rings)" (Scope and ownership, line 1772) is §0.27 of that roadmap only at the head of the open pull request that adds ResolutionInPositiveCharacteristicPartV; on main Layer 0 has §0.23 on p-bases of fields and no such section. A reader who opens the roadmap on main finds nothing. Say that the section is the one ResolutionInPositiveCharacteristicPartV adds, as the README already does for its own addition to PadicFunctionalAnalysis. Nothing depends on it: it is cited in prose only, on no `*Needs:*` line.

## C04 — PadicFunctionalAnalysis §1.5 has other adders.

Two open pull requests (those of ArithmeticTensorProductFormulaPartIII and ActivationOfProjectedProductsPartIII) and their board packages add a section 1.5 to the same layer of PadicFunctionalAnalysis, on other subjects. The second to merge renumbers its addition and its citations.

## N01 — The `*Needs:*` line of 8.2 cites the added section by its layer and title, while the route and the Dependencies cite it as PadicFunctionalAnalysis §1.5.

Once the section is in the supplier the id is the citation the tools read; one form throughout would spare the port a change.

## N02 — `IsAdditivePolynomial` in `Suggested.lean` is the exponent condition that AdditivePolynomialsAndWoundUnipotentGroups calls a p-polynomial (`IsPPolynomial` in its Lean file), where the same short name is the additive identity.

The two agree when `p = 0` in the ring (that roadmap's §1.1), and the namespaces differ, so nothing clashes; a reader who knows the other file may still be misled. The README's sentence in 4.1 already explains the relation.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`, from the content checkout: seven warnings, all `declaration uses 'sorry'` (lines 102, 134, 197, 252, 273, 299, 397), no other message. No `set_option`, no sorried data, no section `variable`: every binder is in the declaration's own signature, and I compared each of the 29 signatures with its README statement.

**Padding probe.** All seven sorried theorems tried with `simp`, `rfl`, `infer_instance`, `trivial`, `simp_all` and `exact?` on copies of the file: every tactic fails on every theorem. No declaration restates a definition or mirrors a Check.

**Headline theorems.** From the Summary: small distortion (3.3, stated); splitting of characters and unipotent descent (4.4(b), 5.3(a), stated; 4.3 stated); the norm gap (5.5(a), stated; 5.6(b) stated); the defect clause is inseparable defect (7.2, named in the module docstring as not statable: neither pinned library has a declaration on defectless valued fields, which I confirmed by search of both); the strict bound (7.3, stated). 8.3(i) is named as not statable for want of a carrier of the frame action on Plücker data; its statement would need the word matrices and their tensor powers written out, which the rule on long encodings excludes. 9.1 and 9.2 are propositions with real bodies that no theorem asserts.

**Library names at the pins.** 47 Mathlib and Tau Ceti names cited by the README elaborate under `#check` (among them `isUltrametricDist_iff_forall_norm_natCast_le_one`, `NormedField.valuation`, `Submodule.isClosed_of_finiteDimensional`, `lpInftySubring`, `spectralNorm.normedField`, `TauCeti.upperUnitriangularGroupEquivFun`, `TauCeti.maximalIdeal_unitClosedBall`, `TauCeti.exists_isPIndependent_subset_adjoin_eq`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`). Nine more were opened in the source: `PowerSeries.HasGaussNorm.subring`, `TauCeti.PowerSeries.HasGaussNorm.norm_le_iff` and `…isometry_inclusion_isRestrictedSubring` (`TauCeti/RingTheory/PowerSeries/Bounded.lean`), `TauCeti.PowerSeries.not_isRestricted_mk_one` (`…/PowerSeries/Restricted.lean`), `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` and `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete` (`…/Bases/Orthogonal.lean`), `TauCeti.IsTOrthogonalFamily` and `.finCons` (`…/Bases/TOrthogonal.lean`), `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (`…/Bases/CountableType.lean`). `TauCeti.IsTOrthogonalFamily K t e` reads `t·sup ‖a_i e_i‖ ≤ ‖Σ a_i e_i‖`, so the addition's "`C`-orthogonal is `IsTOrthogonalFamily K (1/C)`" is right. `TauCeti.IsPBasis` takes `[ExpChar k p]`, as 7.1 says.

**Sources.** All 35 locators of the README are to OAI26lib. I checked every one of the 181 cited declaration names against its file (37 files; the 38th, UT/Degree.lean, is cited as a file and holds the weighted degree bounds of 5.1(a)): each is declared there. For the sampled targets I read the statements:

- 1.1, 1.2: UT/Character.lean `framesOver`, `mem_framesOver` (entries in the subring); UT/Norm.lean `norm_le_iff_upper` (`‖x‖ ≤ r ↔ 1 ≤ r ∧ ‖x_ij‖ ≤ r^(j−i)`), `norm_mul_le_max`, `norm_inv`, `norm_div_eq_of_le_one`, `norm_map` (isometric maps), with ultrametricity entering where 1.2(d) has it.
- 3.2, 3.4: FR/ResidueBasis.lean `isOrthonormalPBasis_spherical`, `pRank_residue_eq` (spherically complete, all radii, characteristic `p`), `exists_isOrthonormalPBasis_dense` (closure of the fractions of a subring with all radii; a p-basis of length `n`; `n` p-independent residues), `exists_residue_pBasis_in_closure` (finite p-rank).
- 3.3: FR/AlmostOrthogonal.lean `PMonomialBound.extend_mem` (complete, ultrametric, p-rank `|ι| + n`, `b < a`, dense set) and `exists_isPBasis_pMonomialBound_mem`.
- 3.5: FR/NormedLift.lean, all seven: (a) and (b) with `a·dist g f < 1` and no completeness; (c) under `[CompleteSpace A]` with `a²r < 1`, the form over `e`, and the orthogonal form with strict inequalities; (d) uniqueness for a p-spanning family of a ring, existence for distortion `1` with `‖Y_i‖ ≤ ‖x_i‖`.
- 3.6: NA/ContractiveRadius.lean `exists_greatest`, `exists_boundary_rescaling` (complete, ultrametric, a p-basis with polynomial images, constant term the identity; the last clause as 3.6(b) has it).
- 5.2, 5.3: AR/FrameAction.lean (`FrameAction`, `WoundStabilizer.act`, `.of_map` for injective maps); AR/UnipotentDescent.lean (`DescentDiagram` field by field, `descendsModuloConstants`, `entries_mem_of_woundStabilizer`, `ClosedUnderAdditiveRoots`).
- 5.5, 5.6: AR/WoundReduction.lean `exists_norm_gap_of_residue_pBasis` (`Δ` chosen before `L`, `f`, `g`; `L` in the universe of `K`), `exists_integral_ratio`.
- 6.1, 6.2, 6.3: NA/PotentArc.lean (the five clauses, `HasPotentExtension` with an ultrametric `Ω` in the universe of `E`); NA/Saturation/Ultrapower.lean (`IsMetricUltrapower`, `HasNormApproximation`, `exists_metricUltrapower` for a complete nontrivially normed ultrametric field); NA/Saturation/Diagonal.lean (declarations present).
- 7.1, 7.2: AR/DefectField.lean, the structure field by field and the derived notions; `fullResidueRank_iff`.
- 7.3: AR/StrictDisplacement.lean line 615, hypothesis by hypothesis, including the direction of the twist (`map (iterateFrobenius …) f = reduceCoeff (σ (b i))`).
- 8.2, 8.3: AR/MonomialGrid.lean (declarations present); AR/CartierFrame.lean (`degree_ge : n·p + p + 1 ≤ degree`, the covers, `exists_cover_of_finite` under `[CompleteSpace Z]` for a complete coordinate basis).
- 9.1, 9.2: AR/BasisDescent.lean line 402 `isEmpty [IsAlgClosed Z]`; AR/RationalPotency.lean line 71, hypotheses as 9.2 states them. Neither file, nor eleven others I searched, contains `sorry` or an `axiom` declaration.

**Adversarial table** (sampled targets, headlines, and the target of R01).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check | `U_3`, `e₀₁(a)·e₁₂(b)` and reverse | `(0,2)` entries `ab` and `0`; commutator `e₀₂(ab)` | holds | none |
| 1.2 norm, (d) | `ℚ_p`, `g₀₁ = p⁻¹`, `g₁₂ = 1`, `g₀₂ = p⁻³`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; `ℝ`, `e₀₁(1)²`; `n ≤ 1` | `max(1, p, 1, p^(3/2)) = p^(3/2)`; corner `p⁻²`, norm `p = max(p, p)`, largest entry `p²`; `‖g²‖ = 2 > 1`; empty supremum `0`, `max(1, 0) = 1` | holds; Lean `frameNorm` agrees | none |
| 1.2(d) ratio | `‖x/y‖ ≤ 1` | `‖x/z‖ ≤ max(1, ‖y/z‖) = ‖y/z‖ ≤ max(‖y/x‖, ‖x/z‖) = ‖x/z‖` | holds | none |
| 2.2 Checks | `𝔽_p((t))`, `f ↦ f(t + tT)`; `𝔽_p(s)((t))`, Taylor in `s` | `‖t^i(1+T)^i‖ = ‖t‖^i`, `‖σ(t) − t‖ = ‖t‖`, `dist = 1`, residues in `𝔽_p` fixed; `red σ(s) = s + T` | hold | none |
| 3.1 (a)–(c), Checks | `(0)`; `(t)`, `(1+t)` in `𝔽_p((t))`, `p = 2` included; `(t, s)` in `𝔽_p(t, s)` | p-sums of `(0)` are `c_0^p`: distortion `1`, not p-independent; cosets `2^(−e)·2^(pℤ)` distinct: `1`; `1 − (1+t) = −t`, norm `1/2` against a term of norm `1`: `≥ 2`; `s − Σ ν_e^p t^e` arbitrarily small with coefficient `1` at `s`: `∞` | hold | none |
| 3.2 (a), (b) | `𝔽_p((t))`; Hahn field `𝔽_p(s)((t^ℝ))`; step 3 | p-rank `1`, residue rank `0`, radii `2^ℤ` only; `F^p = 𝔽_p(s^p)((t^ℝ))`, basis `1, …, s^(p−1)`, rank `1 = 1`; `‖y − t^(−p)z‖ < ‖t‖^(−p) = ‖y‖` | hold; all radii needed | none |
| 3.3 and its Lean form | `m = n`; `n = 0`; `b < 1`; trivial norm; `𝔽_p(t, s)` | `Fin 0`-indexed `y`, `x` already a p-basis, `b < a`; empty family, distortion `1 < a`; `e = 0`, `c = 1` gives `1 ≤ b`, hypothesis empty; `S = F` and distortion `1`; bound would pass to `𝔽_p((t))` of p-rank `1` | consistent; `n − m` never truncates | none |
| 3.4 (a), Check | orthonormal `b`, a p-sum with integral coefficients and zero residue | norm `< 1` against a term of norm `1` | residues p-independent; hypothesis necessary | none |
| 3.5 (a) route | `E = 𝔽_p((t))`, `A = E[ε]/(ε²)`, `g = id + ε·t·d/dt`, `c = t` | left `‖(εt)^p‖ = 0`, right `(1/2)^p` | the displayed `=` fails; `≤` holds | R01 |
| 3.5 (a) statement | `δ ≤ a·max(δ^p, r)`, `δ ≤ 1`, `aδ < 1`, `δ > 0` | `aδ^p = (aδ)δ^(p−1) < δ^(p−1) ≤ δ`, so `δ ≤ ar` | holds | none |
| 3.5 (c), (d) Checks | `Y = 0`, `r = 1`; `Y = t + T` | `a²r = 1`, a ring map of a field killing `t`; `t⁻¹ ↦ Σ (−1)^m t^(−1−m) T^m`, norms `2^(m+1)` | hold | none |
| 3.5 (d) uniqueness | two maps equal modulo `T^(p^m)` | `(u + T^(p^m)v)^p = u^p + T^(p^(m+1))v^p` | holds for p-spanning families of rings | none |
| 4.1 (a), (b), Checks | `(X^p, −X^p)`, `x = (X, X)`; `(X^p, aX^p)` over `k(a^(1/p))`, `p = 2` and odd; step 3 | sum `0`, zero `(1, 1)`; `a + a(−1)^p = 0`, and `2a = 0` for `p = 2`; `ℓ_r(y^(p^i)) = ℓ_(r−i)(y)^(p^i)`, `t`-th entry `ℓ(x_t) ≠ 0` | hold | none |
| 4.2 (a), Checks | `𝔽_p`, `x^p y − x y^p` on lines and on `(T, T²)`; `F = 1`, `P = (X^p − X)` | `T^(p+1)(a^p b − a b^p) = 0`; `T^(p+2) − T^(2p+1) ≠ 0`; `1^p − 1 = 0` | hold; base `D + 1` separates monomials | none |
| 4.3 and `Presents` | `f = 0`, `m = 0`; `f = xy`; `f = x^p + b^p y^p` | both sides true; values all of `A`; `(−b)^p + b^p = 0`, `f = (x + by)^p`, `z^p = f(z, 0)` | hold | none |
| 4.4 (a), (b) | retraction `π(g)·s(c(π g))⁻¹`; `H = U_2`, `χ = g₀₁`, `g₀₁^p`; zero character | `c = c(πg) − c(πg) = 0`, identity on `ker c` as `s(0) = 1`, `χ = Σ P_i(0) = 0`; splittings through `(X)`, `(X^p)`; `m = 0` | hold; every field of `Splitting` satisfiable | none |
| 5.2 (a), Checks | conjugate path `g⁻¹hg`; standard `U_2`; `(0, p)`, `(0, 1)` over `ℚ_p` | value `1` at `0`; fixed iff `a·x_1 = 0`; residues `(0, 0)`, `(0, 1)` | hold | none |
| 5.3 (a), (b), Lean | `C = k`, `R₀ = S₀ = B`, `λ = ρ′`; `n ≤ 1`; `R = 0`; trivial action with `R = k[X]`, `B = k` | test reads `Σ P_i(x_i) ∈ B ⇒ x_j ∈ B`; frames trivial; `R₀ = R`; `e₀₁(X)` fixes `w` and is not over `k`, while 4.1(a) gives the test | (b) follows from (a); wound stabiliser needed | none |
| 5.4 (c) | contractive `f` between normed fields | `‖f(x)‖ ≤ ‖x‖` and `‖f(x⁻¹)‖ ≤ ‖x‖⁻¹` give equality | isometric, as the route says | none |
| 5.5 (a), Lean | trivial `U_2` action; standard action, `x = (0, 1)` | `e₀₁(c)` with `1 < ‖c‖ ≤ Δ` fixes `x`; `g·x = (c, 1)` integral iff `g` integral | wound reduction needed; quantifier order as in the source | none |
| 5.6 (a), (b) | `K = M`; `g = e₀₁(c)`, `‖c‖ = 1` | `c = z_i` at distance `0`; `a = g`; `‖e₀₁(−c)‖ = 1`, reduction `e₀₁(−c̄) ≠ 1` | hold | none |
| 6.1 (a), Lean | constant map; `c ≤ 0`; `f ↦ f(t + tT)` | displacement `0`, fails at `c = 1/2`; `c‖1‖ < 0` true or implied; `‖a_m(t⁻¹)‖ = 2` for all `m` | potent of radius `1` iff Tate motion at distance `1` | none |
| 6.1 (c) | `E` archimedean | bounded additive coefficient maps are linear, so `a_m = 0` for `m ≥ 1` | inference needs ultrametric `E` | C01 |
| 6.2 and its Lean form | kernel of `g`; `ℚ → ℝ`; `ℚ_p → ℂ_p` | `{lim_U ‖a_m‖ = 0}`, the null sequences; `‖q_m² − 2‖ → 0 = ‖√2² − 2‖`; image spherically complete, `ℂ_p` not | forms equivalent; Checks hold | none |
| 6.2 (c) | coefficients lifted to bounded sequences | `‖c_e^p x^e‖ = lim ‖f_m(γ_e)^p x^e‖ ≤ a·lim ‖Σ …‖` | holds | none |
| 6.3 (b), Checks | centre-nested `(c_m, r_m)`; `ℚ`; cofinite filter on `ℕ → ℕ` | `‖c_k − c_m‖ ≤ r_m` cofinitely, so the `U`-limit `‖y_i − c_m‖ ≤ r_m`; countably many `Φ`-large sets meet; a countable intersection of cofinite sets is not cofinite | holds without ultrametricity of `Z` | none |
| 7.1 definition, Checks | `n = 0`; `(t; Ω)`; (c) | empty family p-independent, so no defect field; `a = 0`, 6.2(d); `D = D^p[X] ⊆ D̂^p(t)`, closed | hold; Lean `DefectField` field by field equal | none |
| 7.2 | Hahn field; `𝔽_p((t))` | `m = n = 1`, defectless, (defect) fails; `p = (Γ : pΓ)·1`, defectless although (defect) holds | all radii needed, as the Check says | none |
| 7.3 and its Lean form | `σ = C(x^(p^e))`; `e = 0` | positive coefficients `0`: hypotheses hold, conclusion for every `c`; `hmarker` is `red = const` since the constant term is `μ^(p^e)` | equivalent to the README form and to the source | none |
| 8.2 Checks | `𝔽_p(t^p) ⊆ 𝔽_p(t)`; `𝔽_p(s) ⊆ 𝔽_p(s, t)` | `1, …, t^(p−1)` a basis of size `p`; reduced monomials `t^b`, `C_((a,e))(d·t^(pf+e)) = d_a t^f`, `f ≤ N` | hold | none |
| 8.3 Check | `Y_1 = (1, 1)`, `Y_2 = (1, 1 + t)` | `(0, 1) = t⁻¹(Y_2 − Y_1)`, coordinates of norm `2` | holds | none |
| 9.1, 9.2 | `n = 0`; spherically complete `F` | DE at `n = 0` true; hypothesis of PA fails in both cases | consistent | none |
| Addition §1.5 | `x = ((1,1), (1,1+p))` in `ℚ_p²`; the step; trivially normed `K` | `‖x_2 − x_1‖ = p⁻¹ < 1`; `y_2 = (0, p)`, `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ max(‖a_1‖, ‖a_2p‖)`; `‖a_iy_i + s‖ ≥ λ⁻¹‖a_iy_i‖`, `‖s‖ ≤ λ‖a_iy_i + s‖`, constant `λD`; finitely many norm values on a finite-dimensional space, distance attained | holds | none |

**Supplier citations.** Sections of other roadmaps cited on `*Needs:*` lines, each opened on main, or at the head of the open pull request that adds the roadmap (MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §§1.1 and 1.3 | yes | yes | the group over a commutative ring through Tau Ceti's carrier, elementary matrices, base change of coordinates |
| 2.1 | RestrictedPowerSeries §§0.1, 1.1, 3.3 and 7.1 | yes | yes | restricted series, Gauss norm, reduction at unit radii, open disc |
| 2.2, 6.1 | JetSchemesAndArcSpaces §0.2 | yes | yes | infinite-order Hasse–Schmidt derivations as maps into `B⟦u⟧` |
| 3.1, 4.1 | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases of fields |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes | yes | distortion of a finite p-basis, (a), (b), and the Check on `𝔽_p(t, s)` |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes | yes | valuation p-bases |
| 3.2, 6.3 | MetricUltraproductsOfNormedRings §5.4 (and §5.3 in 6.3) | yes | yes | centre-nested completeness implies spherical completeness; countable saturation |
| 4.1, 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 3.6 | yes | yes | additive equals p-polynomial when `p = 0`; Tits' lemma and descent of zeros |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes | yes | property (W) by pointed maps from the affine line |
| 5.5 | MetricUltraproductsOfNormedRings §§1.2 and 2.1 | yes | yes | reduced product with the limsup norm, a normed ring |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes | yes | specialisation of polynomial norms |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5 | yes | yes | diagonal, `‖[x]‖ = lim_U ‖x_i‖`, families bounded for `U`-most indices, 6.4(a), (b), 6.5(d) |
| 6.4 | MetricUltraproductsOfNormedRings §§2.4, 5.1, 5.5 and 6.1 | yes | yes | induced maps, diagonal choice, completeness, algebraic closedness |
| 7.2 | DefectOfValuedFields §§1.1, 2.1 and 2.5 | yes | yes | fundamental inequality; no henselian hypothesis in 2.1; the criterion for finite `[K : K^p]` |
| 8.2, 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes | yes | Cartier coefficients with (a) |
| 8.2 | PadicFunctionalAnalysis Layer 1, the added section | the unit under `additions/` | yes | (b), `C = 1` over a spherically complete field; Layer 1 on main ends with §1.4, so 1.5 is its next id |

**Checks of direction and needs.**

    depcheck: 138 roadmaps, 685 edges, 0 problem(s)
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings; ResolutionInPositiveCharacteristicPartV
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. Every supplier is on main or earlier in the merge order; none is on the list of roadmaps never to cite.

**Duplication and ownership.** Neither pinned library has a frame norm, a distortion of families, potent arcs, diagonal data, anisotropic presentations or defect fields (searched by object). The distortion of a p-basis is MetricUltraproductsOfNormedRings §6.5, cited; 3.1 states the form for families that need not span and says where it belongs, that roadmap being still a pull request. The addition is not stated in PadicFunctionalAnalysis (its §1.3 has orthogonal bases, its §2.7 triangular perturbations of infinite matrices), nor in Tau Ceti, which has the approximate Gram–Schmidt with the same initial spans and no kept segment. The four names the citation search lists as found nowhere are this roadmap's own declarations, all in `Suggested.lean`.

Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups, PadicFunctionalAnalysis; distortion of p-bases, specialisation of polynomial norms, ultrapowers and spherical completeness: MetricUltraproductsOfNormedRings; Cartier coefficients and Cartier frames of an algebra: ResolutionInPositiveCharacteristicPartV; Tits' lemma, p-polynomials and property (W): AdditivePolynomialsAndWoundUnipotentGroups; orthogonal bases: PadicFunctionalAnalysis, which receives the shear form.

**Downstream use.**

Downstream use: PA_p (9.2), the statement ResolutionInPositiveCharacteristicPartVII is to prove, 7 clauses: complete ultrametric field of characteristic `p` → Mathlib; perfect subfield → `PerfectRing`; all radii → Conventions; p-basis → Tau Ceti `TauCeti.IsPBasis`; `k(x)` dense → `Subfield.closure`; no `n` p-independent residues → the residue field of the Conventions; potent arc of radius `1` → 6.1 `IsPotentArc`. Stated in Lean as `PotentArcTheorem`.

Downstream use: DE_p (9.1), 3 clauses: complete algebraically closed ultrametric `Z` of characteristic `p` → Mathlib; defect field → 7.1 `DefectField`, whose clauses rest on 6.1, 6.2, 6.3 and Tau Ceti's p-bases; emptiness → `IsEmpty`. Stated in Lean as `EmptinessOfDefectFields`.

Downstream use: the strict bound 7.3, which the frame ratio criterion of ResolutionInPositiveCharacteristicPartVI takes, 8 clauses: defect field → 7.1; complete `L` between `F` and `Ω` → subfields; orthonormal p-basis → 3.1; bounded series and the bound `‖x‖^(p^e)` → 2.1; Tate → Mathlib `PowerSeries.IsRestricted`; reductions on markers and at `b_i` → the residue of the Conventions; conclusion → 2.2. Written in Lean with no hypothesis beyond the README's; its hypotheses are those of a proof by contradiction, as the opening of Layer 7 says.

**Copyright and scope.** I set the README's text beside the source's docstrings at eight places (the module and declaration comments of PotentArc, DefectField, Ultrapower, NormedLift, UnipotentDescent, ResidueBasis, CartierFrame, and the docstrings of `Suggested.lean` for `IsPotentArc` and `DefectField`): no shared sentence. The source is a Lean library with no table of contents; its folders (Unitriangular, Nonarchimedean, Frobenius, RingTheory, Arcs) are not the README's layers, which mix them (Layer 3 draws on two folders, Layer 5 on two) and follow the dependency lines.

Source independence: 8 passages compared with 1 source, none shared; largest share OAI26lib, 35 of 35 locators; contents compared with OAI26lib's folder structure: independent.

Research link: the two named statements are steps toward the log resolution statement of ResolutionInPositiveCharacteristic, which DivisorClassesOnSurfacesOverFiniteFields takes as input for the Tate conjecture for divisors on surfaces and the function-field leading-coefficient formula (README Summary; OpenAI 2026 library). Inseparable defect is Kuhlmann's (2010), Tits' lemma as in Conrad (2015), through the supplier roadmaps.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 38 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

Filed text: 14 sections compared, with the preamble, the Needs additions and the end goal (board issue 40713); departures: none. Statuses are as filed for every section, "proved in the collection's Lean development" for 9.1 and 9.2 included. Rows that are not `same`, as the design reviews recorded: the filed numbers of MetricUltraproductsOfNormedRings follow that text to its ids; the filed addition on distortion is carried as the citation of MetricUltraproductsOfNormedRings §6.5 and as 3.1 and 3.3, the object having one owner; the filed addition to PadicFunctionalAnalysis is the unit under `additions/`; §14(c) is the citation of its owner; the filed citations of p-bases of rings are replaced by arguments written out (4.1(b), 7.3 step 2) and 3.5(d).

## Not verifiable

- The truth of the statements marked T2 beyond the instances computed: the source is a formal development read as text; nothing of it was built here.
- That the declarations behind 9.1 and 9.2 are closed terms: I read both statements and found no `sorry` or `axiom` in the two files; their import closure was not elaborated.
- What the README says of ResolutionInPositiveCharacteristicPartII, PartIII, PartVI and PartVII: they are packages on the board with filed texts and no README.
- Three Tau Ceti modules behind the addition's names are not built in this checkout and `Suggested.lean` does not import them; their declarations were read in the source, not elaborated.

Automatic checks set aside as false positives: the four names listed as found nowhere at the pins (`DefectField.exists_strict_bound_of_frobenius_twist`, `DiagonalDatum.DiagonalStable`, `FrameAction.WoundReduction`, `FrameAction.WoundStabilizer`) are declared in `Suggested.lean`; the same-name library hit for `residue` is Mathlib's `IsLocalRing.residue`, which this definition extends by `0` and uses.

## Source issues

- none

## For the human reviewers

- **Licence.** OAI26lib is Apache-2.0 with the copyright placeholder unfilled (filed text, licence field). In `Suggested.lean`, `FrameAction`, `DefectField`, `IsPotentArc`, `ClosedUnderAdditiveRoots` and `exists_strict_bound_of_frobenius_twist` share names, several field names and statements with openai/math, files AR/FrameAction.lean, AR/DefectField.lean, NA/PotentArc.lean, AR/UnipotentDescent.lean, AR/StrictDisplacement.lean.
- **Licence.** The manifest records the repository's raw file host under the class `author-page`; whether that class fits a publisher's repository is yours to read.
- **Not tested.** The filed status "proved in the collection's Lean development" for 9.1 and 9.2 rests on reading the two declarations; no build confirms it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0fa50891bd6235fcabd68a15f669c963abe097ac", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
