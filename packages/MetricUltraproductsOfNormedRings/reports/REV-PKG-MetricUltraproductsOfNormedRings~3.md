<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41345#issuecomment-7916758524 -->
Review (claude) of e62dde3

Verdict: accepted

**Source independence:** 21 passages compared with 7 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10 and eight files of OAI26lib), none shared; largest share OAI26lib, 22 of 78 source mentions before References (HEI80, 15, is the largest printed one); contents compared with the files of OAI26lib and with the sections of HEI80: independent. BBHU08 was not read (recorded as uncertified).

**Research link:** Heinrich (1980) and Daws (2008) place the quotient constructions in Banach space and Banach algebra theory; Farah–Hart–Sherman (arXiv 2010) place countable saturation in the model theory of operator algebras; Hils–Ludwig (2026) relate metric ultraproducts of valued fields to an approximate AKE principle. This rests on the sources opened and on the README's scope section.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed formal antecedents for metric valued ultraproducts, spherical completeness and p-bases. The subject is mathematics; HEI80, DAW07, FHS10 and HL22 provide the verified research setting. Native bounded products, quotient rings and p-bases give direct contact with the pinned libraries.

**Summary.** Accepted: the three findings of the second round (the scalars of the algebra statements and of the profile layer, the passage of exact norms, and the record of what the formal development proves) are repaired, and so are its two small corrections and its format note. The passages the repair changed, the fifteen sampled targets and the sections the earlier round had not recomputed were checked again with computed instances and against the sources and the pinned libraries; no statement was found false and no departure from the filed text remains. There are no small corrections and two format notes, neither blocking.

Source independence: 21 passages compared with 7 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10 and eight files of OAI26lib), none shared; largest share OAI26lib, 22 of 78 source mentions before References (HEI80, 15, is the largest printed one); contents compared with the files of OAI26lib and with the sections of HEI80: independent. BBHU08 was not read (recorded as uncertified).

Research link: Heinrich (1980) and Daws (2008) place the quotient constructions in Banach space and Banach algebra theory; Farah–Hart–Sherman (arXiv 2010) place countable saturation in the model theory of operator algebras; Hils–Ludwig (2026) relate metric ultraproducts of valued fields to an approximate AKE principle. This rests on the sources opened and on the README's scope section.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed formal antecedents for metric valued ultraproducts, spherical completeness and p-bases. The subject is mathematics; HEI80, DAW07, FHS10 and HL22 provide the verified research setting. Native bounded products, quotient rings and p-bases give direct contact with the pinned libraries.

## The findings of the second round

**F01 (scalars narrowed to a normed field): repaired.** The Conventions now fix "`k` is a seminormed commutative ring with `‖1‖ ≤ 1` (Mathlib `SeminormedCommRing`), for instance `ℤ` with the absolute value or a normed field"; the algebra clause of §2.2 reads "Seminormed `k`-algebras `A_i` (`Algebra k A_i` with `IsBoundedSMul k A_i`) with `sup_i ‖1_{A_i}‖ < ∞` give a `k`-algebra `∏_F A_i` that is a normed ring with `‖c·ξ‖ ≤ ‖c‖‖ξ‖`"; Layer 4 opens "Throughout this layer `k` is a seminormed commutative ring with `‖1‖ ≤ 1`"; and §4.1 takes `SeminormedRing A`, `Algebra k A` and `IsBoundedSMul k A`. The instance that refuted the earlier text, `k = ℤ`, `A = ℤ_p`, `a_1 = p`, is now a Check of §4.1 and is a structure: `‖2p + 1‖ = 1 ≤ b = 2·1 + 1 = 3`. Opened at the pin: `SeminormedCommRing` (`Mathlib/Analysis/Normed/Ring/Basic.lean`), `IsBoundedSMul` (`Mathlib/Topology/MetricSpace/Algebra.lean`), `NormedAlgebra` (over a `NormedField`, `Mathlib/Analysis/Normed/Module/Basic.lean`), `LinearMap.mkContinuous` (its section asks only `[Ring 𝕜]`, `Mathlib/Analysis/Normed/Operator/ContinuousLinearMap.lean`), the operator norm (its section asks `[NontriviallyNormedField 𝕜]`, `Mathlib/Analysis/Normed/Operator/Basic.lean`), and Tau Ceti's `TwoSidedIdeal.Quotient.algebra` (`TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean`). The same pattern was looked for elsewhere: no other section names `NormedAlgebra` or a field of scalars where the filed text has `k`; §2.3 keeps a nontrivially normed field for the operator norm alone, as filed.

**F02 (exact norms): repaired.** §3.1 has the bullet "*Exact norms pass.* If `r_i = ‖y_i‖` with `y_i ∈ E_i` for `U`-most `i` … and `(r_i)` is bounded on a member of `U`, then the class `[y]` (§1.3) has norm `lim_U r_i` … So if every positive real number is the norm of an element of `E_i` for `U`-most `i`, the same holds in `∏_U E_i`, for every `U`", and §6.2(e) states it for value groups. On the instance of the earlier round (`K_i = ℝ`, principal `U`) it gives `r = ‖[(r)]‖`.

**F03 (the record of the formal development): repaired.** Every section the filed Source lines cover now says where no printed source among the References states a result and names the file and the declarations of OAI26lib with the form they prove. I searched the declaration names the README gives (62 of them) in the fourteen cached files at the recorded commit: all are there. I read the forms for the sampled sections: the ultraproduct as a quotient of the families bounded on a member of `U`, for seminormed commutative rings with `‖1‖ ≤ 1` (`Ultraproduct/Basic.lean`, OAI26lib line 45, line 107, line 166, line 180); the instances for `‖1‖ ≤ 1`, `‖1‖ = 1`, the ultrametric inequality, multiplicative norms, exact norms and normed fields (line 365 to line 421); the diagonal choice for any filter and the two forms of spherical completeness (`Ultraproduct/Completeness.lean`, line 59, line 126, line 131, line 134); units, with (b) under ultrametric, commutative, summable geometric series (`Ultraproduct/Map.lean`, line 151 to line 176); the class with strictly decreasing radii (`SphericalCompleteness.lean`, line 30, line 51); all radii for an ultrafilter on `ℕ` below `atTop` (`Ultraproduct/AlgebraicClosure.lean`, line 99); the limsup seminorm along any filter and `compact` (`Virtual/Profiles.lean`, line 36, line 171, line 201); the structure of the diagonal (`Saturation/Diagonal.lean`, line 37, line 138, line 233). Each agrees with the README's clause.

**C01: applied** (§2.4, "Likewise additive maps or module maps `f_i : A → E_i` of norm at most `1` …"; §4.4, "with `‖1_A‖ = 1`"; §5.2, "for norm preserving additive maps `j_i : D_i → E_i` with dense image; in particular … the completions"; §6.4(a), "So does every isometric field embedding `ι : K → L′` …"). **C02: applied in part**, with a reason that holds: BBHU08 is recorded as uncertified and cited by statement number at §§1.4, 3.2, 4.3, 5.3 and in the scope; the two filed citations that give only pages of an unpublished version (the diagonal, countable incompleteness) are left out, and §§2.4 and 5.1 have verified sources for those facts. The three roadmaps that use spherical completeness are named in the scope. **N01: applied**; the `cited_for` lists of the manifest agree with the README section by section.

## N01 — The two closedness instances of the Lean file are not named in the README.

`isClosed_nullAddSubgroup` and `isClosed_nullIdeal` are declared in `packages/MetricUltraproductsOfNormedRings/Suggested.lean` (they make the quotients normed) but §§1.1 and 2.1 speak of closedness only through `lp.isClosed_setOf_tendsto_norm`. One clause in each section naming the instance would let a reader match them.

## N02 — A blank line splits the Checks list of §2.3.

After the first bullet ("The constants are nonnegative") the list is broken by an empty line; the three bullets are one list.

## Verified sound

**Checks run.**

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`lake env lean` on `packages/MetricUltraproductsOfNormedRings/Suggested.lean`, from the content checkout: 11 warnings `declaration uses sorry` (lines 78, 85, 150, 165, 180, 197, 207, 218, 229, 245, 257) and nothing else. No `set_option`, no `lemma`, no sorry'd data, 275 lines, six imports that exist at the pins. The file is unchanged since the second round.

**Padding probe, all eleven theorems.** On copies of the file every `sorry` was replaced by `first | (T) | sorry` for `T` = `simp; done`, `rfl`, `infer_instance`, `exact?`. With the first three each copy still gives 11 `sorry` warnings and no error. With `exact?` nine theorems keep their `sorry` and two (the centre-nested theorem and the root theorem) run out of heartbeats in the search without a proof: none closes in one tactic. The proved `example` compares the one new ring structure with Mathlib's and stays.

**Headline theorems** (from the Summary): norm formula, completeness, units, division rings and fields, algebraic closedness, saturation, centre-nested and spherical completeness, the valued-field theorem and the embedding theorem, with the p-basis transfer of §6.5(c). All eleven are stated; the module docstring says every headline is statable, which is so. The 12 names the README gives in code font as its own, with `nullAddSubgroup` and `nullIdeal`, are declared. All binders are in the signatures themselves (the only section variable is the index type).

**Sampled sources (15 targets).**

| target | locator opened | result |
|---|---|---|
| 1.1 | HEI80 Definition 2.1, p. 74 (line 133 to line 147); DAW07 §1.1 (line 66 to line 75); MIH26 Proposition 2.7(1), p. 10 (line 317 to line 333) | null families a closed subspace, along ultrafilters; as attributed |
| 1.3 | GLG22 §2.1, p. 2 (line 84 to line 107) | the metric ultraproduct and its classes; as attributed |
| 1.4 | HEI80 pp. 74–75 (line 143 to line 153); BBHU08 Proposition 5.3 not read | Banach spaces along ultrafilters; as attributed |
| 1.5 | HEI80 Definition 2.2, p. 75 (line 163 to line 177) | bounded families of operators; as attributed |
| 1.6 | HEI80 p. 75 (line 158 to line 159) | the trivial ultrafilter gives one factor |
| 2.1 | HEI80 Proposition 3.1(i), p. 76 (line 193 to line 202); DAW07 §1.1 (line 93 to line 97) | Banach algebras; commutative and unital cases |
| 2.3 | HEI80 p. 75 (line 177 to line 181); DAW07 (line 88 to line 92) | operator norm as the limit; isometric map of operator ultrapowers |
| 2.4 | GLG22 Fact 2.1(d), p. 3 (line 118 to line 119) | the diagonal, along ultrafilters |
| 2.5 | HEI80 Proposition 3.1(ii), p. 76 (line 194, line 204 to line 205); DAW07 (line 98 to line 99) | C*-algebras |
| 3.4 | HL22 Theorem 3.6, p. 12 (line 543) | the metric ultraproduct of valued fields as a valued field |
| 3.7 | GLG22 §2.1 and Fact 2.1(d)–(e), pp. 2–3 (line 118 to line 121); LengthSpacesAndPointedLimitsDictionary §1.7 at its open head | holds; "onto only for proper" is the supplier's |
| 4.1 | none cited (own definitions); Mathlib names opened as above | — |
| 5.3 | FHS10 §4.4 and Proposition 4.11, p. 12 (line 519 to line 530) | nonprincipal ultrafilters on `ℕ`, as the README says |
| 5.5 | GLG22 Fact 2.1(b), p. 3 (line 116) | completeness along countably incomplete ultrafilters |
| 6.2 | HL22 Lemma 3.7(2), pp. 12–13 (line 573 to line 585) | dense value groups, countably incomplete: all positive reals |

Also opened: HEI80 p. 73 (countable incompleteness, line 99 to line 104) and Proposition 1.5 (line 124); MIH26 Corollary 2.8 (line 344 to line 357); GLG22 proof of Proposition 6.2, pp. 11–12 (line 555 to line 568, a countably incomplete ultrafilter and the spaces `ℓ_2^(n_i)`). No locator was flagged unverified by the author.

**Adversarial pass.** The second round recomputed §§2.1, 2.2, 2.6, 3.1–3.3, 3.5, 3.7, 4.2, 4.3, 5.1–5.3, 5.5, 6.1, 6.3, 6.4 and 6.5(c); the rows below are the passages the repair changed, the sampled targets and the sections that round took from the first.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 seminorm `p_F` | `(1/(i+1))` at cofinite, at `pure 0`; `F = ⊥`; `F ≤ G` with `(1,0,1,0,…)`, `G` cofinite, `F` an ultrafilter of odds | `0`; `1`; real `limsup` along `⊥` is `sInf ℝ = 0`, every family null; `p_F = 0 ≤ p_G = 1` | holds | none |
| 1.2 / `norm_mk_nullAddSubgroup` | `(2,1,1,…)`; `F = ⊥` | sup `2`, class norm `1 = limsup`; `0 = 0` | holds for every filter | none |
| 1.3 | `i·[i ≤ 10]`; `i·[i even]`; restriction to `S`, `F` countably incomplete | class `0`; bounded on no cofinite set, bounded on the odds; `n|_S` still tends to infinity | holds | none |
| 1.4 / `completeSpace_of_eventually_completeSpace` | `ℚ` at `pure 0`; `ℓ∞(ℚ)/c₀(ℚ)` with `x_i = x^i_i`; `F = ⊥` | `ℚ`, not complete; `‖x^n_i − x^i_i‖ ≤ 2^(1−n)` for `i ≥ n`; one point | sufficient, not necessary, as the Check says | none |
| 1.5 | `t_i(y) = (i+1)y`; `t_i = i`; `t_i = (1 − 1/(i+2))·clamp` | `[(1/(i+1))] = 0` with images `[1] ≠ 0`; unbounded; differences `< 1` at each `i`, yet classes of `0` and `1` are fixed, distance `1` | one modulus and one bound needed; `≤ ε/2 < ε` is why the route halves | none |
| 1.6 | `I = {0,1}`, `(3,4)` at `⊤`, `pure 0`, `pure 1`; cofinite on a finite set | `4`, `3`, `4`; cofinite `= ⊥`, both the null ideal and Tau Ceti's `lp.c0Ideal` are everything and both norms `0` | holds; `lp.norm_mk_c0Ideal` covers the finite case | none |
| 2.1 | norms `c_n\|·\|`, `c_n ∈ {1,2}`; `(n+1)\|·\|`; constant `C = 0` in the API bullet | `‖1‖ = 2` cofinite, `1` on the evens; `‖x_n y_n‖ = ‖x_n‖‖y_n‖/(n+1) → 0`; with a unit, `‖x‖ ≤ 0`, product is `0` | holds | none |
| 2.2 algebras over `k` (changed) | `k = ℤ`, `A_n = ℝ` with `c_n\|·\|` | `‖3·1‖ = 3c_n ≤ 3·2`; `‖3·[x]‖ = 3‖[x]‖` | holds | none |
| 2.3 | zero groups, `C_i = −1`; `ℤ` with `(n+1)\|m\|`, identities; route for `≥` along a filter that is no ultrafilter: `T_n = 1` (even), `0` (odd), cofinite | `0 ≰ −1`; product `0`, `‖T‖ = 0 < 1`; `L = 1`, `S` = evens meets every member, `x = (1,0,1,0,…)`, `‖[x]‖ = 1`, `‖T[x]‖ = 1` | `C_i ≥ 0` and scalars needed; `limsup` formula holds along filters | none |
| 2.4 (changed) | `f_i = (1 − 1/(i+1))·id` on `ℝ`; `((−1)^n)` against `Δ(x)` | each of norm `< 1`, induced map isometric (`limsup = \|a\|`); distance `max(\|1−x\|, \|1+x\|) = 1 + \|x\|` | "norm preserving when `F`-most are" is sufficient, as stated | none |
| 2.5 | `x = [(1,0,…)]`, `y = [(0,1,…)]` in `ℓ∞/c₀` | `xy = 0`, norms `1`; `‖x^n‖ = 1 = ‖x‖^n`; `‖x+y‖² + ‖x−y‖² = 2 ≠ 4` | power-multiplicativity passes, the other two do not | none |
| 3.1 exact norms (changed) | `ℚ` at a principal `U`; nonprincipal `U`, `y_i → √2`; `r_i = i` | limit `r_(i₀) ∈ ℚ`; `‖[y]‖ = √2`; bounded on no member, excluded | holds | none |
| 3.4 / `nontrivial_normMulClass_isUnit_ultraproduct` | `ℚ_p` over the primes; `ℚ` with `\|·\|_p^(i+1)`; `x_i = 1/(i+1)` | `\|x_p\| ∈ {0} ∪ p^ℤ` bounded by `C` gives `\|x_p\| ≤ 1/p` or `= 1` for `p > C`; `‖[p]‖ = lim p^(−(i+1)) = 0`; class `0`, inverses unbounded | holds; `[x] ≠ 0` needed | none |
| 3.6 | hyperreals; class of `(i)` | finite part and infinitesimals; `(i) ∉ R*_fin`, `(1/i) ∈ R*_inf` | holds | none |
| 3.7 | `ℚ`, nonprincipal `U`; orthonormal `(e_i)` | `∏_U ℚ ≅ ℝ`; `lim ‖e_i − h‖² = 1 + ‖h‖²` | holds | none |
| 4.1 (changed) | `k = ℤ`, `ℤ_p`, `2·a_1 + 1`, `p = 2, 3`; `ℝ` with `2\|·\|`; zero ring `k` | `\|5\|_2 = \|7\|_3 = 1 ≤ 3`; `‖1‖ = 2 > b(1)`; forces `A = 0`, profile `0` | `‖1_A‖ ≤ 1` needed; a field with a map to `ℤ_p` would contain `1/p` | none |
| 4.4 (changed) | `‖1‖ = 1` along a proper filter; the alternating letters | `limsup 1 = 1`; `‖a_1‖ = ‖a_2‖ = 1`, `‖a_1 a_2‖ = 0` | the class `‖1‖ = 1` is closed under reduced products; multiplicativity is not | none |
| 5.2 (changed) | `ℝ²` with `\|a\|` mapping to `ℝ`; completions at `pure 0` | onto and norm preserving, not injective before the quotient; `ℚ ≠ ℝ` | holds for countably incomplete `F` only | none |
| 5.3 / `exists_forall_limsup_le_zero` | `ℚ` at `pure 0`, `\|x − q_m\| ≤ 2^(−m)`; `C < 0` with `d ≥ 1` in the Lean form | `q_k` solves `m ≤ k` (`0 ≤ q_k − q_m < 2^(−m)`), only `√2` solves all; `‖·‖ ≤ C/2 < 0` is impossible, so the hypothesis fails | holds; the Lean form without `C ≥ 0` is still true | none |
| 5.4 | `ℝ`: `B̄(0,1)`, `B̄(1,1)`; `ℚ`: `B̄(q_n, 2^(−n))`; ultrametric route with `s_n = min_(j≤n) r_j` | centre-nested, not nested; `\|x − q_n\| ≤ 2^(−n−1) + 2^(−n−1)`, nested, no rational common point; `d(c_n, c_m) ≤ max(d(c_k, c_n), d(c_k, c_m)) ≤ r_k = s_n` | the three conditions agree on ultrametric spaces | none |
| 5.5 / the two Lean theorems | `F = ⊥`; (b) with a countably complete `U` | one point, `0 ≤ r_n` from `n = m`; a failing inclusion at `U`-most `i` gives `[y]` in ball `n+1` and, by attainment, outside ball `n` | holds | none |
| 6.2 (changed, (e)) | `ℝ` at a principal `U`; `ℚ_p`, `x_i = p^(−2)`; `ℚ` with `\|·\|_p^(1/(i+1))`; trivially normed, `n_i = i` | `r = ‖[(r)]‖`; `p² ∈ p^ℤ`; `p^(m_i/(i+1)) → p^(√2)`; `1^(n_i) = 1` | (e) needs no countable incompleteness; (d) needs one `ρ` | none |
| 6.4(a) (changed) | `θ = id` | reduces to the subfield case | holds | none |
| 6.5 | `𝔽_p((t))`, `x_i = t^(1+ip)`; `𝔽_p(t, s)`, `y = s − Σ ν_e^p t^e`; `r = 0` | distortion `1`, `‖x_i‖ → 0`, class `0`; coordinate `1` at `s`, `‖y‖ → 0`, distortion `∞`; one monomial `1`, distortion `1` | lower bound, completeness and a finite `a` are needed | none |
| `ultraproduct_isField_sphericallyComplete`, `exists_isometry_sphericallyComplete_isAlgClosed` | `ℂ_p` at a principal and at the hyperfilter; trivially valued closure of `𝔽_p` | value group `p^ℚ` against `ℝ_{>0}`; `{1}`, and `‖t‖ = 1/2` in `L(t)`; every step stays in one universe | hypotheses as in §6.3 | none |

**Suppliers.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.7, 5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of the open pull request that adds it | yes | the ultralimit as the metric quotient of the families bounded for almost all indices; representatives bounded at every index; constant families (onto for proper spaces, only for them along a countably incomplete ultrafilter); the three forms of countable incompleteness |
| Conventions, 6.5 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-monomials form a `k^p`-basis; finite exactly when `[k : k^p]` is |
| 6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-bases of a valued field of characteristic `p` |

The scope citations added by the repair resolve on main by heading: PadicFunctionalAnalysis §1.3 (finite-dimensional spaces, spherically complete fields), LocallyAnalyticDistributions §0.2 (the nonarchimedean Hahn–Banach theorem over a spherically complete field), EnhancedDerivedSheaves §E1.7 (saturated valuation modules). The merge order lists this roadmap directly after LengthSpacesAndPointedLimitsDictionary. No gap, no supplier addition (`additions.json` is empty), no upward edge.

**Library names opened at the pin.** Beside those under F01: `UniformSpace.Completion.norm_coe` (for a seminormed group, `Mathlib/Analysis/Normed/Group/Completion.lean`), `UniformSpace.Completion.denseRange_coe`, `QuotientAddGroup.norm_mk`, `norm_lt_iff` and `norm_mk_eq_zero` (`Mathlib/Analysis/Normed/Group/Quotient.lean`), the real `limsup_add_le` and `limsup_mul_le` (`Mathlib/Topology/Algebra/Order/LiminfLimsup.lean`), `Monotone.map_limsup_of_continuousAt`, `Filter.limsup_top_eq_ciSup`, `Filter.limsup_max`, `Filter.le_limsup_of_frequently_le`, `Metric.complete_of_convergent_controlled_sequences`, `rescale_to_shell_semi_normed`, `Polynomial.IsRoot.norm_lt_cauchyBound`, `IsAlgClosed.of_exists_root`, `IsAlgClosed.exists_root`, `isUltrametricDist_iff_forall_norm_natCast_le_one`, `Filter.hyperfilter_le_cofinite`, `Nat.cofinite_eq_atTop`, `ArchimedeanClass.FiniteElement` and `ArchimedeanClass.stdPart`; Tau Ceti `TauCeti.SphericallyCompleteSpace` (decreasing sequences of closed balls with nonnegative radii), `lp.c0Ideal` and `lp.norm_mk_c0Ideal` (the cofinite filter, the finite index type included), `lp.isClosed_setOf_tendsto_norm`, `TauCeti.IsPBasis` and `TauCeti.IsPBasis.finite_iff_finiteDimensional`. All exist with the hypotheses the README gives them.

**Duplication.** The pinned Tau Ceti has no metric ultraproduct or reduced product of normed groups; its norm formula `lp.norm_mk_c0Ideal` is the case of normed rings along the cofinite filter, a special case of §1.2 and cited as such. A search of the roadmaps on main and at the open heads for metric ultraproducts and ultrapowers, reduced products of normed or seminormed groups and ultraproducts of Banach or normed spaces finds no other owner. LengthSpacesAndPointedLimitsDictionary §1.7 owns the pointed ultralimit and its completeness; §§1.4 and 5.5 are stated for filters and for the centre-nested property and say so in the scope.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, LengthSpacesAndPointedLimitsDictionary, MeasurableCardinalsAndUltrapowers, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals, PadicFunctionalAnalysis, SaturationAndQuantifierElimination; pointed ultralimits: LengthSpacesAndPointedLimitsDictionary §1.7; rescaled ultralimits of Hadamard spaces: ContinuousRankLatticesAndFiltrationsPartII; ultraproducts of rank lattices and measured systems: ContinuousRankLatticesAndFiltrations; complete ultrafilters: MeasurableCardinalsAndUltrapowers §1.1; first-order saturation: SaturationAndQuantifierElimination §0.4; nothing else shared.

**Downstream use.** Statements taken from the Summary, the consumers section and the filed "Why it matters" (board issue 40681).

Downstream use: every valued field embeds isometrically in a spherically complete algebraically closed valued field with value group `ℝ_{>0}`, 6 clauses: valued field → Conventions, Mathlib `NormedField` and `IsUltrametricDist`; trivially valued case → §6.3(b); complete ultrapower → §§3.4, 5.5; algebraic closure with the spectral norm → Mathlib `spectralNorm.normedField`, `spectralNorm_extends`; algebraically closed, spherically complete, all values → §§6.1, 5.5, 6.2(c), 6.3(a); isometric embedding → §2.4. In Lean: `exists_isometry_sphericallyComplete_isAlgClosed`, which elaborates in one universe.

Downstream use: a finite p-basis of bounded distortion passes to the ultraproduct, 6 clauses: characteristic `p` → §3.4; p-basis → DerivedDeRhamCohomology §0.23, `TauCeti.IsPBasis`; coordinates → `TauCeti.IsPBasis.basis`; distortion and its finiteness → §6.5(b); generator bounds → §6.5(c); field structure of the quotient → §3.4 with `IsField.toField`. In Lean: `exists_isPBasis_ultraproduct`, which elaborates.

Downstream use: the set of profiles of a class closed under ultraproducts up to profile is compact, 5 clauses: scalars `k`, a seminormed commutative ring with `‖1‖ ≤ 1` → Conventions and §4.1; words and bound → §4.1; profile of an ultraproduct → §4.2; the closedness hypothesis → §4.3; compactness of `P` → Mathlib `isCompact_univ_pi`. Not in the Lean file; the Summary does not list it among the headline theorems and the docstring says the remaining sections are specified in the README only.

**Copyright.** The README's wording was set beside the source at each locator of the table above and at: §1.2 and DAW07 (line 74 to line 80); §3.3 and GLG22 (line 563 to line 568); §3.5 and MIH26 Corollary 2.8; §5.1 and the docstring and proof of `exists_diagonal`; §5.4 and the docstring of the class in `SphericalCompleteness.lean`; §2.6 and `Ultraproduct/Map.lean`. No sentence follows a source's wording. The files of OAI26lib do not map onto the layers (`Ultraproduct/Basic.lean` alone is cited in Layers 1, 2, 3 and 6), nor do the sections of HEI80. No declaration of the Lean file agrees in name and statement with one of OAI26lib: its carrier is a quotient of the families bounded on a member of the ultrafilter, here a quotient of `lp`.

Filed text: 10 sections compared, with the conventions and the neighbours paragraph; departures: none.

## Filed text

| filed section | where | result |
|---|---|---|
| Conventions | Conventions; §§2.2, 4.1 | same (scalars restored) |
| §1 | §§1.1–1.4, 1.6, 3.1, 3.7 | reworded |
| §2 | §§2.1–2.3 | carried; (d) for every proper filter with `limsup`, the filed case being `F = U` with §3.1 |
| §3 | §§1.6, 2.4, 3.1, 3.5, 3.6, 3.7 | carried; the measurable-cardinal sentence cited: MeasurableCardinalsAndUltrapowers §1.1 |
| §4 | §§2.5, 2.6, 3.1–3.4, 6.2(e) | carried; (c) along every proper filter |
| §5 | §§4.1–4.4 | carried; constants `c` written as `c·1` |
| §6 | Conventions, §5.1 | (a) cited: LengthSpacesAndPointedLimitsDictionary §1.7; (b) same |
| §7 | §5.3 | carried, for filters and uniform families |
| §8 | §§1.4, 5.2, 5.4, 5.5 | carried; (ii), (iii) cited: Tau Ceti |
| §9 | §§6.1–6.3 | carried; the embedding extended to trivially valued fields |
| §10 | §§6.4, 6.5 | carried; §6.5(c) is an addition |
| Source lines | each section; References | carried, by file and declaration; two page-only citations of BBHU08 left out with a stated reason |

## Not verifiable

- BBHU08 was not read (paywalled; recorded as uncertified): its five statement numbers are cited as filed and are unchecked.
- Of OAI26lib, the forms in `FieldExtensions.lean`, `Saturation/Ultrapower.lean`, `Saturation/PBasis.lean`, `PotentArc.lean`, `RingTheory/Frobenius/Completion.lean`, `Spectrum/Model.lean` and `Hoist/Bool.lean` were checked by declaration name and signature line only, not read through.
- The eleven admitted theorems are not proved by this review; the evidence is elaboration, the probes and the computed instances.
- Automatic checks set aside as false positives: the two same-name library hits for the null subgroup, which are Mathlib's kernel of one seminorm, another object.

## Source issues

- **Misprint** in GLG22 at the proof of Fact 2.1(a), p. 3: the source says the representative off the first set of the sequence is chosen in the ambient space; it should be chosen in the dense subset; affects the proof.
- **Error** in GLG22 at the proof of Fact 2.1(b), p. 3: the source says uniformly continuous surjections preserve completeness; it should lift a Cauchy sequence through controlled representatives (`tanh : ℝ → (−1, 1)` is a counterexample); affects the proof.
- **Error** in GLG22 at Fact 2.1(c), p. 3: the source says an ultraproduct of normed spaces is a Banach space with no condition; it should assume complete factors or a countably incomplete ultrafilter; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e62dde39e2636b9a41ceba65853c0c575db79551", "job": "REV-PKG-MetricUltraproductsOfNormedRings~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
