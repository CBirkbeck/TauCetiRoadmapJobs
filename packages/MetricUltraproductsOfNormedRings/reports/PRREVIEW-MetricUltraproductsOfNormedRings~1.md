# Review of MetricUltraproductsOfNormedRings (pull request #7675 at 7fcc237)

**Verdict:** accepted

**Summary.** Every sampled statement, every headline theorem and every `Suggested.lean` declaration checked was true as written, the Lean file elaborates with only `sorry` warnings, and the cited supplier sections state what is used. Three small corrections remain: the overview's opening end-goal chains are not supported by the roadmaps they name, one source locator covers more bullets than the source states, and one hypothesis of the units theorem is needless.

## C01 — The overview's end-goal chains are not supported by the roadmaps they name

`TauCetiRoadmap/MetricUltraproductsOfNormedRings/README.md`, **Summary**, first paragraph. The overview says the Tate conjecture and the Ш statements of DivisorClassesOnSurfacesOverFiniteFields are "reached through ResolutionInPositiveCharacteristic", and that the statements of TentSums…, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPoints… are "reached through PressureLawsAndTaggedPackets, which uses the compactness of norm profiles proved here". The files do not support either chain:

- DivisorClassesOnSurfacesOverFiniteFields' design (decision G3) makes the resolution statement (R) a record that no headline there takes as a hypothesis. Its headlines therefore do not pass through ResolutionInPositiveCharacteristic.
- PressureLawsAndTaggedPackets, at the head of #7656, does not cite this roadmap and does not mention norm profiles or ultraproducts. It cites RankAndOrderOfVanishing §4.1 (#7620, the roadmap the merge order lists as RankAndOrderOfVanishingForRationalEllipticCurves) as a *supplier*. It mentions neither TentSums… nor TorsorPoints…. This roadmap's own design records that PressureLawsAndTaggedPacketsPartV names it for comparison only.

**Repair.** Replace the two "reached through" sentences with what `## Downstream consumers` already says. For example: "The planned ResolutionInPositiveCharacteristicPartIV builds its metric ultrapowers of fields of characteristic `p`, its diagonal data and its p-bases on Layers 3, 5 and 6, and planned parts of PressureLawsAndTaggedPackets are to use the compactness of norm profiles of Layer 4." Keep the last sentence only if a file records that use. The pull request description's "Why Tau Ceti wants it" repeats the same chains. A replacement block:

> **Why Tau Ceti wants it.** Reduced products and metric ultraproducts of seminormed groups, rings and algebras are standard tools of Banach space theory, continuous logic and valued fields. Tau Ceti does not have them: Mathlib and Tau Ceti supply bounded products, `c₀` quotients, normed quotient rings and spherically complete spaces, but no ultraproduct of normed groups. The planned ResolutionInPositiveCharacteristicPartIV builds its metric ultrapowers of fields of characteristic `p`, diagonal data and p-bases on Layers 3, 5 and 6. Layer 4 (compactness of norm profiles) is general and is offered to limit arguments over families of normed algebras.

## C02 — The GLG22 locator in §1.3 covers more than GLG22 states

`TauCetiRoadmap/MetricUltraproductsOfNormedRings/README.md`, §1.3. The list opens "Prove (GLG22, §2.1, p. 2, for metric ultraproducts):", which credits GLG22 with all five bullets. GLG22 §2.1 (p. 2) gives only the definition of the ultraproduct of pointed metric spaces. Its Fact 2.1 (p. 3) gives density, completeness, the diagonal embedding and proper spaces (GLG22 lines 69–157). The definition supports the first sentence of the first bullet, that families agreeing for `U`-most `i` have the same class. The source has no counterpart for the bound by `limsup_F ε_i`, families bounded on a member, near representatives, restriction to a member or change of filter.

**Repair.** Write "Prove:" and attach "(for metric ultraproducts: GLG22, §2.1, p. 2)" to the first bullet's first sentence. After the list, add "The other statements are proved here." The OAI26lib paragraph can stay as it is.

## C03 — `‖1‖ ≤ 1` is not needed in `isUnit_mk_nullIdeal_iff`

`TauCetiRoadmap/MetricUltraproductsOfNormedRings/Suggested.lean`, `isUnit_mk_nullIdeal_iff`, hypothesis `hB`. The statement already assumes `h1 : Memℓp (1 : ∀ i, B i) ∞`, so `‖1_{B_i}‖ ≤ M` for every `i`.

- **(⇒) without `‖1‖ ≤ 1`.** If `b` represents the inverse, then for `F`-most `i` both `‖x_i b_i − 1‖` and `‖b_i x_i − 1‖` are below `1/2`. The Neumann series (`tsum_geometric_le_of_norm_lt_one`) gives inverses of norm at most `‖1‖ − 1 + 2 ≤ M + 1`, so `‖x_i⁻¹‖ ≤ (M + 1)‖b‖_∞`, a constant `C` as required.
- **(⇐)** uses neither completeness nor the bound.

So the conjunct `‖(1 : B i)‖ ≤ 1` can be dropped from `hB`, leaving `∀ᶠ i in F, CompleteSpace (B i)`, and the statement stays true. The README's §2.6(b) may keep the hypothesis because its constant `2` uses it. If the author prefers to keep the Lean hypothesis, a docstring clause saying it is kept to match §2.6(b) would suffice. The same applies to the "Units and fields" headline, whose hypothesis matches §2.6(b).

## Verified sound

| target | test | computed | result |
|---|---|---|---|
| §1.2 `norm_mk_nullAddSubgroup` (headline: norm) | cofinite filter, `x = (2,1,1,…)`; edge case `F = ⊥` | quotient norm `1`, sup norm `2`; at `⊥` both sides `0` (real `sInf ∅ = 0`) | holds |
| §1.3 representatives | near representatives; source locator | `‖ξ − ξ′‖ < ε` gives `x′` within `ε` at every index; GLG22 §2.1 has the definition only | holds; locator too wide (C02) |
| §1.4 `completeSpace_of_eventually_completeSpace` (headline: completeness) | factors complete only on `S ∈ F` | restrict to `S` (§1.3); `ℓ∞` of complete factors complete; quotient by closed subgroup complete | holds |
| §2.5 Checks | `ℓ∞/c₀`, `x = (1,0,1,0,…)`, `y = 1 − x` | `‖x+y‖² + ‖x−y‖² = 2` against `2(‖x‖²+‖y‖²) = 4`; `xy = 0` | holds |
| §2.6 `isUnit_mk_nullIdeal_iff` (headline: units) | (⇒) Neumann series; (⇐) `y = x⁻¹` on `S`, `0` off `S`; `C < 0` | `‖x_i⁻¹‖ ≤ (M+1)‖b‖_∞`; `C < 0` forces `F = ⊥` on both sides | holds; needless hypothesis (C03) |
| §2.6 Checks | seminormed `ℤ×ℝ`; `ℝ[t]` family | `(2,1)(1,1) − 1 = (1,0)`, norm `0`; `‖x_n b_n − 1‖ = 2^(−n)` | holds |
| §3.4 `nontrivial_normMulClass_isUnit_ultraproduct` (headline: fields) | nontriviality, multiplicativity, inverses | `‖[1]‖ = 1`; `lim_U` multiplicative; `lim|x_i| = a > 0` gives `|x_i⁻¹| < 2/a` for `U`-most `i` | holds |
| §3.4 Checks | `ℚ_p` over the primes; `ℚ` with `|·|_p^(i+1)` | nonzero norms all `1`; `‖[p]‖ = 0`, so characteristic `p` | holds |
| §3.6 Check | `O_(ℂ_p)` along a non-principal `U`, `b = [p^i]` | `v(b) > n·v(p)` for `i > n`, so rank `> 1`; `b ↦ 0` in `∏_U ℂ_p` | holds |
| §3.7 with LengthSpaces §1.7 | principal ultrafilters; constant families of proper spaces | both stated at #6314 head 53b7c0e; principal gives the metric quotient of `X_(i₀)` | holds |
| §4.1–4.2 `isCompact_setOf_profile` | closedness of the profile set | profiles lie in a compact product; a limit of profiles is realised by an ultraproduct in `Type u` | holds |
| §5.2 `exists_forall_limsup_le_zero` (headline: saturation) | edge cases `d = 0`, `F = ⊥`, `C < 0` | finite satisfiability with `d ≥ 1` forces `C ≥ 0`; diagonal choice along `n : I → ℕ` | holds |
| §5.3 `exists_forall_dist_le_of_dist_le` | centre-nested balls, radii not monotone | `ξ = c_(n_k)` solves any finite subsystem; bound `C = ‖c_0‖ + r_0` | holds |
| §5.5 `sphericallyCompleteSpace_of_countablyIncomplete` | antitone closed balls, `r_n ≥ 0` | antitone implies centre-nested; principal ultrapower `ℂ_p` fails, as the Check says | holds |
| §6.1 `exists_isRoot_ultraproduct` (headline: algebraically closed) | roots of lifted polynomials | Cauchy bound bounds roots for `U`-most `i`; zero polynomial trivial | holds |
| §6.3 field and embedding (headline: valued fields) | `ℂ_p` along hyperfilter and principal | hyperfilter: value group `ℝ_{>0}`, spherically complete; principal: value group `p^ℚ` | holds |
| §6.5 `exists_isPBasis_ultraproduct` | `𝔽_p((t))` with `{t}`; perfect field | distortion `1`; `r = 0` gives the empty p-basis; `a ≥ 1` forced | holds |
| Summary end goals | the two consumer chains | DivisorClasses: resolution is a record; #7656 cites nothing here | unsupported (C01) |

- Sample: 15 targets (§§1.2, 1.3, 1.4, 2.5, 2.6, 3.4, 3.6, 3.7, 4.1–4.2, 5.2, 5.3, 5.5, 6.1, 6.3, 6.5) and the four headlines. The Checks of these sections were recomputed, and none is wrong.
- Lean: `Suggested.lean` elaborates against the pinned library. Its 12 warnings are all `declaration uses sorry`. Seven definitions and instances have bodies, and one `example` checks by `rfl`.
- Mathlib names: 54 cited names were resolved with `#check`, and every one exists. The signatures the routes lean on match the README's use, for example `lp.inftyRing` needs `NormOneClass`.
- Tau Ceti names at the pin: all are present. They are `TauCeti.SphericallyCompleteSpace` and its theorems, the `lp.c0Ideal` family, `lp.isClosed_setOf_tendsto_norm`, the `TwoSidedIdeal.Quotient` structures and `TauCeti.IsPBasis`.
- No metric ultraproduct of normed groups exists in Mathlib or Tau Ceti at the pin; the only ultraproducts there are first-order, hyperreal and germ ultraproducts.
- Sources: the HEI80, DAW07 (arXiv), GLG22, MIH26, HL22 and FHS10 locators were read and match, except the one in C02. Six OAI26lib files were read, and every declaration the README names from them is present.
- `metadata.toml`: `topic = "math.FA"` and `core = true`, both correct for what the roadmap builds.
- The pull request changes no existing section, so there are no fingerprint changes.

Overlap check: the roadmaps closest by vocabulary are #7002, #6314, #7280 and #6941, and on main MeasurableCardinalsAndUltrapowers and PadicFunctionalAnalysis. None builds a reduced product or metric ultraproduct of normed groups. LengthSpacesAndPointedLimitsDictionary §1.7 is cited and compared through §3.7, not restated. ContinuousRankLatticesAndFiltrations §§11.4–11.5 and its Part II §6.2 treat rank lattices and Hadamard spaces.

Downstream use: ResolutionInPositiveCharacteristicPartIV is planned, and its design lists §§2.4, 3.1, 3.4, 3.6, 5.1, 5.3–5.5, 6.1 and 6.3–6.5. The clauses it needs are the diagonal isometry, spherical completeness along `Filter.hyperfilter ℕ`, the spherically complete algebraically closed extension and the p-basis transfer for complete fields. All are stated with hypotheses it can meet.

Downstream use: ResolutionInPositiveCharacteristicPartVI and PartVII are planned and have no text to compare. PressureLawsAndTaggedPackets (#7656) cites no section here (C01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §§1.3, 3.7, 5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, #6314 head 53b7c0e | yes | ultralimit along any ultrafilter, CI characterisation, principal ultrafilters, constant families of proper spaces |
| Conventions, §6.5 | DerivedDeRhamCohomology §0.23 | yes | yes | p-basis as monomial `k^p`-basis; finite exactly when `[k : k^p]` finite |
| §6.5(a) | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes | yes | valuation is the minimum over monomial summands |
| §5.3 Check | CStarClassification §5.1 | yes | yes | `A_ω`, ultralimit norm formula, relative commutants |
| §3.6 Check | ArcTopologyAndDescent §3.6 | yes | yes | Check with `b = [p^i]`, `v(b) > n·v(a)` on `i > n` |
| §6.3 Check | DefectOfValuedFields §9.2 | yes | yes | Check: `ℂ_p` algebraically closed, height one |
| §6.3 Check | LocallyAnalyticDistributions §0.3 | yes | yes | `ℂ_p` not spherically complete, said in a Check there; enough for a Check here |

- Filed text: none found.

Dependency check: `depcheck: 67 roadmaps, 246 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against 784cd2cc8ac9`, with LengthSpacesAndPointedLimitsDictionary read at #6314 head 53b7c0e.

## Not verifiable

- BBHU08 (Proposition 5.3, Theorem 5.4, Theorem 5.8, Definition 7.5, Proposition 7.6): no legal copy was available, so the text was not read.
- DAW07, journal version (Glasg. Math. J. 50 (2008), 539–555): only arXiv v1 was read. The README's locators are arXiv's and were checked.
- OAI26lib files not read: `RingTheory/Frobenius/Completion.lean`, `Saturation/Diagonal.lean`, `Saturation/Ultrapower.lean`, `PotentArc.lean`, `RankCircuits/Virtual/Profiles.lean`, `RankCircuits/Spectrum/Model.lean`, `EllipticRank/Apex/Hoist/Bool.lean`.
- ResolutionInPositiveCharacteristicPartVI and PartVII: these are planned parts with no text, so their use of §§2.5, 5.5 and 6.4–6.5 cannot be compared.

False positives set aside: same-name Mathlib hits on `nullAddSubgroup` and `isClosed_nullAddSubgroup` (a different object, disclosed in the README); `U` in the §3.4 Check on limits of absolute values (read from the bullet before); `hk` in `isCompact_setOf_profile` (the Conventions' standing assumption on scalars).

## Source issues

- none

## Filed text

Filed text: none found.

Source independence: OAI26lib has the largest share of locators (23 citations naming about 50 file locators), then HEI80 (16). The six-layer order, the filter generality, the noncommutative rings and the Lean carriers on `lp` follow neither. No passage compared matches any source's wording.

Research link: metric ultraproducts of Banach spaces and algebras (Heinrich 1980) and of metric structures (Ben Yaacov–Berenstein–Henson–Usvyatsov 2008), and ultraproducts of valued fields (Hils–Ludwig, J. Symb. Log. 2026). The immediate consumer is the planned ResolutionInPositiveCharacteristicPartIV, which uses metric ultrapowers of fields of characteristic `p` with p-bases.

Scope: mainstream mathematics — reduced products and metric ultraproducts of normed groups, rings and fields (Heinrich 1980; Ben Yaacov–Berenstein–Henson–Usvyatsov 2008), countable saturation and spherical completeness (Farah–Hart–Sherman 2014), and ultraproducts of valued fields (Hils–Ludwig 2026).

## For the human reviewers

- Only OAI26lib carries Layer 4 (compactness of norm profiles over words) and the §6.5 distortion of p-bases. No file confirms a consumer for Layer 4 (see C01). Whether Layer 4 belongs here without one is a judgement on inclusion.
- Merge after #6314: Conventions and §§1.3, 3.7 and 5.5 cite LengthSpacesAndPointedLimitsDictionary §1.7, which was read at that pull request's head 53b7c0e.
