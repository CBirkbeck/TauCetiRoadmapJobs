# Review of ResolutionInPositiveCharacteristicPartVI (pull request #9165 at 973b775)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The lifting-along-a-p-basis clause that this pull request adds to DerivedDeRhamCohomology restates the lifts clause that ResolutionInPositiveCharacteristicPartIII's open pull request adds to the same layer, and that roadmap comes earlier in the merge order. The roadmap's own statements, its four Lean theorems and the other five supplier additions held up when checked against the library text and by computation. There are four small corrections (the reason given for leaving 8.4 out of the Lean file, the description's silence on Part IV's pull request, colliding supplier ids, one narrowed hypothesis) and two format notes, none blocking. One licence question is left for the human reviewers.

## R01 (P2) — The lifting clause (a) added to DerivedDeRhamCohomology repeats the lifts clause that ResolutionInPositiveCharacteristicPartIII adds to the same layer

Once both pull requests merge, DerivedDeRhamCohomology Layer 0 will state the same theorem twice: the unique lift of a ring map along a finite p-basis through a complete ideal. It will have two owners, and it will be built twice.

How I know. This pull request's addition (`TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, §0.27, line 414) states in (a) that a ring map `K → T` has exactly one lift through a surjection `S → T` (`p = 0` in `S`, kernel Frobenius-killed, nilpotent or complete) with prescribed values on a p-basis, "in particular" into power series. The head of pull request #9170 (ResolutionInPositiveCharacteristicPartIII, c1192f0) adds to the same layer of the same file, at line 419, a §0.27 whose clause (b) does the same for a finite p-basis: given a perfect subfield `k`, a `k`-algebra `B` of characteristic `p` that is complete and separated for `I`, and a `k`-algebra map `K → B/I` with chosen lifts, it gives a unique lift, by the same route (p-th powers of lifts, induction on `I^m`, then the limit). Every use this roadmap makes of (a) is that case with `k = 𝔽_p` and `B` a ring of power series over a ring of characteristic `p`: 4.2 (line 591, uniqueness into `R{X_σ} ⊆ R[[X_σ]]` for the finite p-basis `x` of `H`), 4.3 step 2 (line 627, the finite `b`) and 9.2(a) (line 1529, existence and uniqueness into power series over `L` for the finite axis `a`). ResolutionInPositiveCharacteristicPartIII comes before this roadmap in the merge order.

The smallest change would drop clause (a), with its route paragraph, from the addition to DerivedDeRhamCohomology and keep (b) and (c). Then 4.2, 4.3 and 9.2, the Scope bullet on p-bases and the supplier contract for DerivedDeRhamCohomology would cite the lifts clause that ResolutionInPositiveCharacteristicPartIII adds at the end of DerivedDeRhamCohomology Layer 0, and the description would name that pull request as one that must merge first. If you want the general form (Frobenius-killed and nilpotent kernels, infinite p-bases), it would go into that one section, and the other pull request would cite it.

## C01 — The Lean file's reason for leaving out 8.4 is wrong about its first carriers

The docstring of `Suggested.lean` (lines 38–43) says "none of these carriers is at the pins", and the README's Conventions (lines 152–155) say the same. Bounded series are at the pin: Tau Ceti's `PowerSeries.HasGaussNorm.subring D 1` is a normed commutative ring (`TauCeti.PowerSeries.HasGaussNorm.instNormedCommRingSubring`), and 6.2 already cites it. A motion with trivial reduction is a predicate on a ring map into it: contractive, with constant term the identity, and with the positive coefficients of the image of an integral element of norm `< 1`. Frames over it work with `frameNorm`; I elaborated these against the pins. ResolutionInPositiveCharacteristicPartIV's Lean file states its §7.3 the same way, with a ring map into power series and bounds on its coefficients. What makes 8.4 long is the rest: integral additive substitutions with their twisted maps and polynomial rings, the coefficientwise reduction of frames, and translation ratios over `κ[[T]]`. Either state 8.4 with those definitions, or give that as the reason. Leaving out 10.3 and 10.4 is right: Cartier data have no carrier, as Part IV's Lean file says.

## C02 — The description says every roadmap not on main is a consumer, but Part IV is a supplier

The sentence reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." ResolutionInPositiveCharacteristicPartIV is cited in every layer's Dependencies paragraph as the supplier of frames, bounded series, motions, p-bases, frame actions, defect fields and Cartier data. It is not on main: it is the open pull request #9179, and the merge-order paragraph does not list it. A correct version would read: "ResolutionInPositiveCharacteristicPartIV, the supplier of every layer, is the open pull request #9179 and must merge first; MetricUltraproductsOfNormedRings is in the merge order below; every other roadmap cited is on main."

## C03 — Other open pull requests add sections under the same supplier ids

AdicSpacesPartII §R0.23 is also added by #4629. DerivedDeRhamCohomology §0.27 is also added by #7897, #9143 and #9170. SchemeAndStackFoundations §0.32 is also added by #4629, #7685, #7690, #7710 and #8268. The second to merge renumbers its addition and its citations.

## C04 — 6.2(d) asks for an orthonormal p-basis where a p-basis of distortion 1 suffices

6.2(d) (line 956) says "If `K` has an orthonormal p-basis". The source (OAI26lib, AS/Projection.lean: exists_scalar_projection, exists_projection) asks only for a finite p-basis of distortion `1`, and the route of (d) uses only distortion `1` at the exponent `0` (`‖C_0(a)‖^p ≤ ‖a‖`), never members of norm `1`. For example, `(t)` in `𝔽_p((t))` with `‖t‖ = 1/2` has distortion `1` and no member of norm `1` (ResolutionInPositiveCharacteristicPartIV §3.1, Checks). It would read "a finite p-basis of distortion `1`"; 9.1(b) can keep its hypothesis.

## N01 — ResolutionInPositiveCharacteristicPartIV is cited only in the Dependencies paragraphs

The Conventions (lines 136–140) put ResolutionInPositiveCharacteristicPartIV only in the Dependencies paragraphs. So a *Needs:* line such as 4.2's (line 598) lists none of the sections of it that its route uses (§§3.5, 5.1, 5.2), and a schedule read from the *Needs:* lines misses them. Now that the roadmap is an open pull request, these citations would go back on the *Needs:* lines once its sections resolve there, and the Conventions bullet would then go.

## N02 — A *Needs:* line in the ProfiniteCohomologyPartII addition has no blank line before it

In the addition to ProfiniteCohomologyPartII (§1.7, line 479), the *Needs:* line follows the route without a blank line, so it renders inside the route's paragraph.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 | `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)` | `(gh)₀₁ = 1 = ½ + ½`; `(gh)₀₂ − g₀₂ − h₀₂ = g₀₁h₁₂ = ¼ ∉ ℤ` at distance 2 | range `j − i ≤ d` sharp | none |
| 1.2 | `ℤ ⊆ ℚ_p`, `g = e₀₁(p⁻¹)`; `ℤ[1/p]` | `‖p⁻¹ − m‖ = p` for all `m ∈ ℤ`; `‖c − x‖ ≤ 1` reachable in `ℤ[1/p]` | hypothesis needed, density suffices | none |
| 2.1 | `M(ℤ, |·|_p)`; `ℚ_p ⊗_ℚ ℚ_p` | points `|·|_p^s`, `s ≥ 1`, and kernel `pℤ`; `inf ‖pⁿ‖^(1/n) = p⁻¹` at `s = 1`; `|a⊗1 − 1⊗a|_π ≤ |a − a_m|_p → 0` | true | none |
| 2.2 | `𝔽_(p²) ⊗ 𝔽_(p²)`; `K(t^(1/p)) ⊗ K(t^(1/p))` | pure idempotent `x⊗y`: `x = c`, `y = c⁻¹`, so `1⊗1`; others `r = 2`; second ring local | true | none |
| 3.1 | `ℚ_p(√p)`, `e₀₁(1/√p)`, `e₀₁(√p)`, `p` odd | ratios `e₀₁(2/√p)` of norm `p^(1/2)`, `e₀₁(2√p)` of norm `1` | gap `Δ ≤ p^(1/2)`, resp. `Δ ≤ 1` | none |
| 4.2 (Lean) | `n ≤ 1`; `H = M`; source FrameRatios.lean | `frameNorm 1 = max 1 0 = 1`; maps agreeing on `M` equal; hypotheses match one by one | true | none |
| 4.3 (sample, headline) | `n ≤ 1`; source `not_strictAnti_of_frame_gap` | separated branches give one `C_i`-embedding of `D` in `Z`, so `C_i = D`; `hbC` ↔ `IsPBasis ∧ PMonomialBound a` in char `p` | Check true, Lean = source | none |
| 5.1 | empty family; `n = 0` | `u = c` gives `‖y − c‖ ≤ 1`; `G_i(su) = G_i(u)` forces `G_i = 0` | true | none |
| 5.3 (sample) | `K = M`; source `exists_approx_frame_of_norm_ratio_le_one` | `a = g`, `‖a/g‖ = 1 ≤ ε`; source asks CommonPBasis, `N` of universe `u` | true | none |
| 5.4(a) (headline) | `g` algebraic over `H`; `H = 𝔽_p(t) ⊂ 𝔽_p(t^(1/p))` | `g′ = g`; `L^p(t) = 𝔽_p(t) ≠ L`; `M` gets all radii and infinite residue field through isometric `f` | true; Lean = source, `D` in any universe | none |
| 5.4(b) (headline) | `M` algebraically closed, `x` empty | closure of `H` algebraically closed, perfect, empty family orthonormal; source `[AllRadii H]` = `hHr` | true | none |
| 6.1 (sample) | `(0, X + X^p)`; `(0, X + tX^p)·(1, X)` both ways | `y + y^p = T`; `α_(A·B)(T) = T + t^pT^p ≠ T + tT^p = α_(B·A)(T)` | true; `trans` as source | none |
| 6.1(d) | `A = (1, X)`, `K = 𝔽_p(t)`, `λ(t^i) = 0` for `0 < i < p` | `P(t) = P(t^(p−1)) = 0`, `P(t^p) = t` | not multiplicative, as stated | none |
| 6.2 (sample) | `‖a_m‖ = 1 − 1/(m+2)`; `c = X + tX^p`; `C(t)`; perfect `K` | `‖f‖ = 1`, `red f = 0`; `deg c̄ = 1 ≠ p`; `‖C(t^p)‖ = ‖t‖^p`; `‖π(Ca)‖ = ‖a‖^(1/p)` | true | C04 |
| 7.1 (sample) | `e₀₁(T²)`, `p` odd; `Σ T^m`; `𝔽_p`, `n = 2`, `N = 2`, `d = 0` | ratio `e₀₁(2TS + S²)`; `Σ mT^(m−1)` not polynomial; `J = 8`, `Λ = p⁸`; `ρ = 1`: `8p²` | true; jetCount as source | none |
| 7.2 (sample) | `e₀₁(T²)`, `p` odd; `e₀₁(T + T^p)`, `t = 1` | `dec_t = 1`, `H = v`, `2 ≤ p^t`; `dec_1 = e₀₁(T)`, `v = e₀₁(T^p)e₀₁(T)` | true; `SplitsAt.split` | none |
| 7.3 (sample) | `e₀₁(T^p)` over `𝔽_p`, `m = 1`, `m = p` | `T² ∣ T^p`; `A = (1, X)`, `E = 1`, `H = v`, twist `1 ≤ J = 4p`; identity impossible at `m = p` | true | none |
| 7.4 (sample) | `v = 1`, `A` identity | `B` identity, `e = 1`, `v⁻¹e(y) = 1`, `deg c_B = 1 ≤ Λ` | true | none |
| 7.5 | `Σ(−1)^i T^(p^i)`; `Σ T^m` | `z(T+S) − z(T) = z(S)`, `z + z^p = T`; `(1 − T)Σ T^m = 1` | true; hypothesis needed | none |
| 8.1 (sample) | `𝔽_p[c] ⊂ 𝔽_p(c)`, `I = (c)`, `y = Σ c^(p^i)X^(p^i)`; `y′ = Σ X^(p^i)` | `y = cX + y^p` in `I`; `y′ = X + y′^p`, coefficients `1 ∉ I` | true | none |
| 8.2 (sample) | `z = C(a)`, `‖a‖ > 1`; `τ(s) = C(s) + T` | `−a + a^(1−p)a^p = 0`, `‖P₁‖ = ‖a‖^(1−p) < 1`; `‖j(T)‖ = 1` | true; source (a), (b) | none |
| 8.4 (sample, headline) | `τ = C`, `c = 0` | `f = C(g)`: constant term `g`, `‖C(g)/C(g)‖ = 1`, `red 1 = 1` additive | true; not in Lean | C01 |
| 9.1(a), (d) (sample) | source asks `PreservesScales f` in (d) | tube induction for integral `x` uses no scales; else `f(x) = f(Cd)·f(C(d⁻¹)x) ∈ Q`, `‖d‖ ≥ ‖x‖` | (d) true without scales | none |
| 9.1(b), (c) | perfect `K`, `(0, X + X^p)`; `φ = C∘σ`, `σ: s ↦ s^p` | `y_A = T − y_A^p`, not integral Tate; `φ^` isometric, `C(s) ∉` image | true | none |
| 9.3 (sample) | `τ = C`; identity against `T ↦ T + T²` | `dist(C, C) = 0`; agree on constants, differ at `T` | true; source `dist_lt_one_and_mem` | none |
| 10.2 (sample) | `A′ = A`, `e = 1` | hypothesis `red(v)⁻¹` over `P_Ā`; conclusion that of 10.1 | true; source `changeRatio` | none |
| 10.3 (sample, headline) | p-degree `0`; trivial action of `U₂` | empty family p-independent, so no defect field; `e₀₁(X)` fixes every tuple | true; source `CartierFrame.woundReduction` | none |
| 10.4 (headline) | `τ = C`, `A` identity, `f = C(g)` | `v = 1`, `w′ = C∘w̄`, `B` identity, `deg c_B = 1 ≤ Λ = p^J` | true; not statable | none |
| DDR §0.27 (addition) | `K = 𝔽_p(t)`, `K[ε]/ε²`; `K × K`; `K(t^(1/p))` | lift `c ↦ c + c′ε`; `J = 0×K`, no `g` kills `t`; `t ∈ L^p` | true | R01 |
| PCII §1.7 (addition) | `S = ½ℤ`, `d = 2`; `S = 2ℤ` | `¼ ∉ S`; `G₃(S)` not closed; `(gh)₀₂ = 12 ≡ 8 mod 2ℤ` | true | N02 |
| ASII §R0.23 (addition) | `ℚ ⊂ ℚ_p`; `𝔽_p` with `‖x‖ = 2` | `|z|_π → 0`; `|1⊗1|_π = 4`; projection step raises no `‖v_i‖` (minimal `‖v‖/|λ(v)|`) | true | none |
| SSF §0.32 (addition) | `e = (1⊗1 − i⊗i)/2`; `S = 0` | `(1⊗1 − i⊗i)² = 2(1⊗1 − i⊗i)`, `e² = e`, not `1⊗t`; `Spec 0` empty | true | none |
| TBA §0.33 (addition) | `A = B = C = ℤ` usual; diagonal `K → K × K` | `|n|_π = 1`; `|2| = 2 > 1` not in `M(P)`; `π₁ ≠ π₂` both factor | true | none |
| DVF §4.2 (addition) | `ℚ_p ∩ ℚ̄`; `1 + p²` | `K̄ = ℚ_p`; `p² < 1 + p² < (p+1)²`, a square in `ℚ_p` only | true | none |
| `frameNorm` (Lean) | `n = 0`; `n = 2`, `e₀₁(c)` | empty supremum `0`, `max 1 0 = 1`; `max(1, ‖c‖)` | matches README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §1.7 | this PR | yes: `(gh)_ij − g_ij − h_ij ∈ S` for `j − i ≤ d`, subgroup `G_d(S)` | unital case |
| 1.2 | ResolutionInPositiveCharacteristicPartIV §1.2 | #9179 head | yes: (c) `‖g‖ ≤ 1` iff integral | Dependencies |
| 2.1 | TropicalAndBerkovichArithmetic §0.1 | main | yes: spectrum | |
| 2.1 | TropicalAndBerkovichArithmetic §0.12 | main | yes: separated completion, same spectrum | |
| 2.1 | TropicalAndBerkovichArithmetic §0.13 | main | yes: nonempty for `|1| = 1` | |
| 2.1 | TropicalAndBerkovichArithmetic §0.14 | main | yes: spectral maximum attained | |
| 2.1 | TropicalAndBerkovichArithmetic §0.15 | main | yes: `H(x)` realises `x` | |
| 2.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes: completed algebraic closure algebraically closed | |
| 2.2 | SchemeAndStackFoundations §0.32 | this PR | yes: idempotents in `S_s ⊗ T` | |
| 2.3 | AdicSpacesPartII §R0.5 | main | yes: product seminorm | |
| 2.3 | AdicSpacesPartII §R0.23 | this PR | yes: (d) a norm over complete `K` | |
| 2.3 | PadicFunctionalAnalysis §2.2 | main | yes: `t`-orthogonal bases | |
| 2.3 | PadicFunctionalAnalysis §2.4 | main | yes: countable type | |
| 3.2 | TropicalAndBerkovichArithmetic §0.7 | main | yes: compact | |
| 3.2 | TropicalAndBerkovichArithmetic §0.8 | main | yes: Hausdorff | |
| 3.2 | TropicalAndBerkovichArithmetic §0.9 | main | yes: pull-backs | |
| 3.2 | TropicalAndBerkovichArithmetic §0.11 | main | yes: one point for a normed field | |
| 3.2 | TropicalAndBerkovichArithmetic §0.15 | main | yes | |
| 3.2 | TropicalAndBerkovichArithmetic §0.15a | main | yes: isometric amalgamation | |
| 3.2 | TropicalAndBerkovichArithmetic §0.16 | main | yes: ℓ¹ surjectivity, through §0.33(c) | |
| 3.2 | TropicalAndBerkovichArithmetic §0.33 | this PR | yes: (c) onto when `‖n·1‖ ≤ 1` | |
| 3.2 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | |
| 3.2 | RestrictedPowerSeries §0.1 | main | yes | |
| 3.2 | RestrictedPowerSeries §0.2 | main | yes: coefficient maps | |
| 3.2 | RestrictedPowerSeries §1.1 | main | yes: Gauss norm multiplicative over a field | |
| 3.3 | TropicalAndBerkovichArithmetic §0.25 | main | yes: idempotents of clopen sets | |
| 3.3 | TropicalAndBerkovichArithmetic §0.33 | this PR | yes: (b) | |
| 4.1 | MetricUltraproductsOfNormedRings §1.5 | #7675 head | yes | |
| 4.1 | MetricUltraproductsOfNormedRings §2.4 | #7675 head | yes | |
| 4.1 | MetricUltraproductsOfNormedRings §2.5 | #7675 head | yes | |
| 4.1 | MetricUltraproductsOfNormedRings §3.1 | #7675 head | yes: limits along `U` | |
| 4.1 | MetricUltraproductsOfNormedRings §3.4 | #7675 head | yes: fields, characteristic | |
| 4.1 | MetricUltraproductsOfNormedRings §5.5 | #7675 head | yes: (a) complete along countably incomplete `U` | |
| 4.1 | RestrictedPowerSeries §0.1 | main | yes | |
| 4.1 | RestrictedPowerSeries §1.1 | main | yes | |
| 4.1 | ResolutionInPositiveCharacteristicPartIV §5.5 | #9179 head | yes: (b) norm gap for an orthonormal p-basis | Dependencies |
| 4.2 | TropicalAndBerkovichArithmetic §0.33 | this PR | yes | |
| 4.2 | DerivedDeRhamCohomology §0.27 | this PR | yes: (a) | R01 |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §3.5 | #9179 head | yes: (c) with `e` | Dependencies |
| 4.3 | TropicalAndBerkovichArithmetic §0.33 | this PR | yes | |
| 4.3 | DerivedDeRhamCohomology §0.27 | this PR | yes: (a) | R01 |
| 5.1 | PadicFunctionalAnalysis §1.3 | main | yes | |
| 5.3 | AdicSpacesPartII §R0.5 | main | yes | |
| 5.3 | AdicSpacesPartII §R0.23 | this PR | yes: (a), (b) | |
| 5.4 | DefectOfValuedFields §4.1 | main | yes: complete of height one henselian | |
| 5.4 | DefectOfValuedFields §4.2 | this PR | yes | |
| 5.4 | DerivedDeRhamCohomology §0.27 | this PR | yes: (c) | |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §5.6 | #9179 head | yes: (b) integral ratios | Dependencies |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | main | yes | |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §1.5 | main | yes | |
| 7.1 | DerivedDeRhamCohomology §0.23 | main | yes | |
| 7.3 | DerivedDeRhamCohomology §0.23 | main | yes | |
| 9.2 | DerivedDeRhamCohomology §0.27 | this PR | yes: (a) | R01 |
| 10.3 | ResolutionInPositiveCharacteristicPartIV §5.2 | #9179 head | yes: (c) polynomial test | Dependencies |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §7.1 | #9179 head | yes: (b) orthonormal p-basis | Dependencies |
| DVF §4.2 | LocalFieldsRamificationPartII §4.1 | main | yes: Krasner over a henselian base | |

- Downstream use: 4.3 (ResolutionInPositiveCharacteristicPartVII §5.2), 9 clauses: `Z` → Mathlib `IsAlgClosed`, `CharP`, `CompleteSpace`; `H ⊆ C_i ⊆ D` complete → Mathlib `Subfield`, `IsComplete`; radii, residue field → Tau Ceti `Subring.unitClosedBall`, `TauCeti.unitBallIdeal`; `D/C_i` → Mathlib `FiniteDimensional`, `Algebra.IsSeparable`; `z` → Part IV §3.1 (`IsOrthonormalPBasis`); `b` → DerivedDeRhamCohomology §0.23, Part IV §3.1 (`IsPBasisOfDistortionLE`); wound reduction → Part IV §§5.1, 5.2 (`FrameAction`, `WoundReduction`); gap → 3.1 (`HasSeparatedBranches`); conclusion → Mathlib `StrictAnti`. Stated in Lean.
- Downstream use: 5.4(a) (ResolutionInPositiveCharacteristicPartVII §4.4), 8 clauses: `D` → Tau Ceti `SphericallyCompleteSpace`, unit ball; `M`, `f` → Mathlib; `b` → DerivedDeRhamCohomology §0.23 (`IsPSpanning`); `x` → Part IV §3.1; `H` → Mathlib `Subfield.closure`; `U`, `y`, `g` → Part IV §§5.1, 5.2; conclusion → `frameNorm`, Mathlib `IsAlgebraic`. Stated in Lean.
- Downstream use: 10.4 (ResolutionInPositiveCharacteristicPartVII §3.3, clauses (b), (c) with `d = N`), 8 clauses: defect field, `(X; D)`, `Π` → Part IV §§7.1, 8.1, 8.3; `τ` → Part IV §§2.1, 2.2; `A`, `T_A`, `P_Ā`, `red` → 6.1, 6.2; translation ratio, formal additive homomorphism, `Λ` → 7.1; conclusion → Part IV §2.2, 6.2. Not statable (no carrier for Cartier data).
- Source locators: the 15 sampled targets read at their declarations in OAI26lib at commit 25d68c0 (FrameRatios, AlgebraicFrames, AS/Basic, FormalSeries, Integral, Reduction, Projection, Decimation, JetCancellation, PolynomialFactors, PolynomialReduction, FractionField, AdditiveRelations, FrameFactorization, Filtration, Extension, Newton, FrameRatioCriterion, FrameAction, MonomialBound, OrthonormalBasis, PBasis); Stacks 10.48.2 (037S), 10.48.3 (037T), 10.48.6 (037W) read. No locator flagged unverified.
- Library: 21 Mathlib and 27 Tau Ceti names cited by the README and the additions checked with `#check` at the pins (all exist; `adjacentHom` and `superdiagonalSubgroup` are in AdjacentQuotient.lean and Nilpotent.lean of the cited folder).
- Lean: `Suggested.lean` elaborates with `sorry` the only warning; `#check @name` of all 13 declarations compared with the README (no lost binders). The source theorems agree hypothesis by hypothesis, up to equivalent encodings (p-independence implied by distortion in characteristic `p`). One-tactic probe: none of the four theorems closes by one tactic; there is no padding. Probe of 8.4's carriers (bounded series, motions, frames over them, substitution) elaborates.
- Automatic checks: every check passed. Dependency check: `depcheck: 149 roadmaps, 769 edges, 0 problem(s)`. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)` / `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The outside-folder diff is empty; the six supplier folders change only `README.md`.
- Filed text: 16 sections compared (§§1–16 of board issue 40830, with its conventions and "Why it matters"); departures: none. The corrected spectrum clause of the TropicalAndBerkovichArithmetic addition (corrected: F01) was checked. What goes beyond the filed text (6.1(d), 6.2(d), 9.1(b)–(d), the Lean file) was checked like the rest. 9.1(d)'s dropped scale hypothesis is verified above.
- Overlap check: read ResolutionInPositiveCharacteristicPartVII, MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, CompactOperators and the supplier ResolutionInPositiveCharacteristicPartIV. Shared: lifting along a finite p-basis through a complete ideal, added to DerivedDeRhamCohomology Layer 0 by this pull request and by ResolutionInPositiveCharacteristicPartIII's (owner by merge order: ResolutionInPositiveCharacteristicPartIII; R01). The invariance of `[K : K^p]` under finite extensions also appears in the route of ResolutionInPositiveCharacteristicPartVII's DerivedDeRhamCohomology addition (owner: this roadmap, earlier in the merge order). Nothing else is shared.
- `metadata.toml`: `math.AG`, `core = true`, correct for a core area.

Source independence: 21 passages compared with 2 sources: the 15 sampled statements and 6 further docstrings or definitions (6.1's twisted map, 7.2's coefficient gap, 9.1's step and Newton step, 4.2, 10.4) beside OAI26lib's declarations and docstrings, and the SchemeAndStackFoundations addition beside Stacks 10.48.2, 10.48.3 and 10.48.6. The longest shared run is nine words, in a definition that can be written only one way (the twisted map). The largest share is OAI26lib, about 40 locators, all but the three Stacks tags of the References. Contents compared with OAI26lib's folder layout: independent; the layer order is forced by the *Needs:* lines (2 → 3 → 4 → 5 → 8; 6 → 7 → 8; 9 → 10).

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs, in OpenAI's formal library (2026), to the routes to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields. Rests on the README's Summary and the OAI26lib files I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, lean/OAI, unrefereed), the only source of the headlines. Field: mathematics (valued fields and frames in characteristic `p`). No cited author or owner matches CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, p-bases and product seminorm.

## Not verifiable

- none: every sampled locator was read in the cached text of OAI26lib at commit 25d68c0, and the Stacks tags in its Commutative Algebra chapter.

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `Suggested.lean` carry the names, and (in Tau Ceti's carriers) the statements, of public theorems of openai/math (`lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean`, `AlgebraicFrames.lean`), and `FrameAction`'s fields match `FrameAction.lean` there. The README records that repository as Apache-2.0.
