<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41345#issuecomment-7921325760 -->
Red team round 2 pass a (claude) of 3c47af5

Verdict: accepted

**Source independence:** 25 passages compared with 6 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10) and 21 declaration names with OAI26lib `Analysis/Nonarchimedean/Ultraproduct/Basic.lean`, none shared; largest share OAI26lib, 23 of 86 source mentions (HEI80 next, 16); contents compared with OAI26lib's file list as the References give it and with HEI80 §§1–3: independent (one OAI26lib file feeds §§1.3, 2.1, 2.5, 3.1, 3.2, 3.4, 6.2 across four layers). Of OAI26lib only that one file could be read.

**Research link:** Layers 1–3 are the Banach-space ultraproduct of Heinrich (1980) and Daws (2008) for seminormed rings along filters; §§3.4, 3.6, 6.2 meet the metric valued fields of Hils–Ludwig (2026); §§3.2, 5.3 are quantifier-free cases of Łoś's theorem and saturation in Farah–Hart–Sherman (arXiv 2013). Rests on the sources read at the README's locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the units theorem, spherical completeness, algebraic closedness, profile compactness and p-basis transfer, which no printed reference states and the openai/math library carries. Field: mathematics. Central notions refereed: Heinrich, J. reine angew. Math. 313 (1980), read in the Göttingen scan. No author matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections, none blocking. Both findings of round 1 are repaired
at this head and no repair introduced an error. The full pass was run again on all 33 sections, the
17 declarations of `Suggested.lean`, the supplier citations at their current heads and the printed
locators; no stated result, Check or Lean signature was found false, and no new finding (S-numbered)
is raised.

Source independence: 25 passages compared with 6 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10) and 21 declaration names with OAI26lib `Analysis/Nonarchimedean/Ultraproduct/Basic.lean`, none shared; largest share OAI26lib, 23 of 86 source mentions (HEI80 next, 16); contents compared with OAI26lib's file list as the References give it and with HEI80 §§1–3: independent (one OAI26lib file feeds §§1.3, 2.1, 2.5, 3.1, 3.2, 3.4, 6.2 across four layers). Of OAI26lib only that one file could be read.

Research link: Layers 1–3 are the Banach-space ultraproduct of Heinrich (1980) and Daws (2008) for seminormed rings along filters; §§3.4, 3.6, 6.2 meet the metric valued fields of Hils–Ludwig (2026); §§3.2, 5.3 are quantifier-free cases of Łoś's theorem and saturation in Farah–Hart–Sherman (arXiv 2013). Rests on the sources read at the README's locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the units theorem, spherical completeness, algebraic closedness, profile compactness and p-basis transfer, which no printed reference states and the openai/math library carries. Field: mathematics. Central notions refereed: Heinrich, J. reine angew. Math. 313 (1980), read in the Göttingen scan. No author matches the pull request's.

## Round 1: the earlier findings at this head

| earlier remark | status | witness at this head |
|---|---|---|
| pass a, F01 (P2): the filed sentence on ultrafilters on countable sets was neither stated nor cited | repaired | Conventions, "Countably incomplete filters" (lines 92–98): "Every ultrafilter on a countable set that is not principal is countably incomplete (LengthSpacesAndPointedLimitsDictionary §1.7) … finer than the cofinite filter (Mathlib `Ultrafilter.le_cofinite_or_eq_pure`), and an injective `n : I → ℕ` (`exists_injective_nat`) tends to infinity along the cofinite filter". The contract for §1.7 (line 1659) lists the fact; the Check "A new vector" of §5.3 (line 1109) now says "countably incomplete as every such ultrafilter is (Conventions; `n = id` …)". Recomputed: `I = ℕ`, `{i ≥ m}` cofinite, in `U`, so `id → ∞`; the four Mathlib names exist at the pin; the supplier's §1.7 at its open head says "every other ultrafilter on a countable set is". |
| pass b, F01 (P2): the converse of §6.2(b) failed at `r = 0` | repaired | §6.2(b) (line 1263): "the converse holds for every real `r > 0`", with the route ending "that class is nonzero because `r > 0`", and the negative-control Check "The converse needs `r > 0`" (line 1292). Recomputed: `ℚ_p`, `r = 0`: hypothesis true, `0 ∉ |K^×|`, now excluded; `r = p^(1/2)`: distance to `p^ℤ` positive, hypothesis false, consistent with (d). (c), (e), §6.3(a) and `ultraproduct_isField_sphericallyComplete` use `r > 0` only. |
| pass a C01, pass b C01 (end goal, Layer 4 consumer) | repaired | Summary, first paragraph (lines 3–12), names both programmes and their end goals in its own words; "Downstream consumers" has the line for PressureLawsAndTaggedPackets and Layer 4. All six roadmaps named there are packages on the board; four are in the merge order. |
| pass a C02, pass b N02 (Layer 4 not stated in Lean) | repaired | Module docstring: "Not stated: the compactness of sets of norm profiles (README §4.3) … the pins lack its carriers"; the Conventions bullet "Formal statements" says the same. Checked: Mathlib's `lp` asks `NormedAddCommGroup` factors. |
| pass a C03 (filed §1(c), last sentence) | repaired | §1.3, second bullet (lines 236–238): "So `∏_F E_i` is also the quotient of the group of families bounded on a member of `F` by those whose norms tend to `0` along `F`". |
| pass a C04, pass b C02 (three comparisons) | repaired | Checks of §3.6 (lines 851–857), §5.3 (lines 1114–1121) and §6.3 (lines 1343–1348); each cited section is on its `*Needs:*` line "for a Check". Recomputed below. |
| pass b C03 (FHS10 attribution) | repaired | Docstring of `exists_forall_limsup_le_zero`: "for ultrafilters on `ℕ` that are not principal"; FHS10, Proposition 4.11, has a nonprincipal ultrafilter on `ℕ` (FHS10 line 527). |
| pass b C05 (decreasing radii give completeness) | repaired | §5.4, second bullet (lines 1135–1138). Recomputed: `d(u_N, u_M) < 2^(−N)` for `M ≥ N`, radii `2^(−N)` strictly decreasing, common point `y` has `d(y, u_N) ≤ 2^(−N)`. |
| pass a N01, pass b N01 (name shared with Mathlib) | repaired, in the second form offered | §1.1 (lines 166–168) and the docstring of `nullAddSubgroup` say that Mathlib's root namespace has the name for another object. |
| pass a N02, pass b C04 (unlisted needs) | repaired | Every section reference in a statement, route or Check was matched again with its `*Needs:*` line; none is unlisted (forward ones are marked "for a Check": §1.6 in §§1.4, 3.1; §3.7 in §5.3). |
| pass a N03 | repaired | `Filter.limsup_le_limsup` is on the `*Needs:*` line of §1.1 and in the Mathlib contract. |

No repair introduced an error: each added sentence and Check was recomputed (rows marked "new" in the
record below).

## C01 — The second conclusion of the filed compactness statement, that the set of profiles contains the limit along any ultrafilter of the profiles of any family of members, is carried only in pieces

The filed §5(b) (board issue 40681) concludes two things for a class closed under ultraproducts up
to profile: the set of profiles is closed, hence compact, "and it contains the limit along any
ultrafilter of the profiles of any family of members". §4.3 (lines 961–966) states the first. The
second follows at once from two sentences that are there, the definition in §4.3 ("some member of
`𝒞` has the profile of the ultraproduct") and the last clause of §4.2 ("the profile of the
ultraproduct is the limit along `U` in `P` of the profiles of the factors"), so I read it as
carried; but it is the form in which a consumer applies the theorem, and it is nowhere one sentence.
One clause after "hence compact" would say it: "and it contains the limit along every ultrafilter of
the profiles of every family of members (§4.2)". Tested on the Check of §4.3: for `‖a_1‖ < 1` the
limit profile has `‖a_1‖ = 1`, outside the set, and the class is indeed not closed under
ultraproducts.

## C02 — The Summary and the scope section give the bounded product `lp B ∞` to Tau Ceti; it is Mathlib's

The Summary (lines 42–43) says "Tau Ceti supplies bounded products of normed rings, their `c₀`
ideals, normed quotient rings and spherically complete spaces", and "Scope and ownership"
(lines 1534–1541) lists "the bounded product `lp B ∞` of normed rings" among what is "Tau Ceti's".
`lp` with its non-unital normed ring structure and `lp.inftyRing` is in Mathlib
(`Mathlib/Analysis/Normed/Lp/lpSpace.lean`); Tau Ceti adds the `c₀` ideal on it, the closedness of
the null families and the quotient rings. The supplier contracts have it right (`lp` is listed under
"From Mathlib"), so a reader meets two owners for one object. Would the two sentences say "Mathlib
supplies bounded products (`lp`); Tau Ceti supplies their `c₀` ideals, …"?

## Record of the pass

### Declarations of `Suggested.lean` (17 read, with their elaborated types)

| declaration | section | context that matters | instances computed (values on each side) | result |
|---|---|---|---|---|
| `nullAddSubgroup` (def, real body) | §1.1 | `E i` normed, any `F` | `F = ⊥`: carrier everything; `F = ⊤`: `‖x i‖ = 0` at every `i`, so `{0}`; cofinite on `ℕ`: `(1/(i+1))` in, `(1,0,1,0,…)` out | determines its object |
| `isClosed_nullAddSubgroup` (instance, proved) | §1.1 | | by `lp.isClosed_setOf_tendsto_norm`, stated at the pin for every filter | sound |
| `norm_mk_nullAddSubgroup` | §1.2 | any `F` | `(2,1,1,…)` cofinite: `1 = 1` (sup norm would give `2`); `(1,0,1,0,…)`: `1 = 1` (liminf `0`); `F = ⊥`: `0 = sInf ℝ = 0`; `ι` empty: `0 = 0` | true |
| `completeSpace_of_eventually_completeSpace` | §1.4 | `∀ᶠ i in F` | `pure 0`, `ℚ`: hypothesis false, quotient `ℚ`; `⊥`: one point | true |
| `nullIdeal` (def, real body) | §2.1 | non-unital normed rings | same carrier; at `F = cofinite` the carrier of `lp.c0Ideal` | determines its object |
| `isClosed_nullIdeal` (instance, proved) | §2.1 | | | sound |
| `inftyRingOfMemℓp` (abbrev, real body) | §2.1 | `h1` in the type | zero rings: `h1` holds; `ℝ` with `(n+1)|·|`: `h1` fails, as the Check needs | determines its object |
| `example` (`rfl`) | §2.1 | `NormOneClass` at every index | the new ring structure is `lp.inftyRing` | kept; tests a definition |
| `isUnit_mk_nullIdeal_iff` | §2.6 | `h1`; completeness and `‖1‖ ≤ 1` for `F`-most `i` | zero ring on a point: both sides true, `C = 0`; `ℝ[t]`, `x = 1 − t/2`: left true, right false, completeness fails; `F = ⊥`: both true; bound `‖(x_i b_i)⁻¹‖ ≤ ‖1‖ − 1 + 2 ≤ 2`, right and left inverses `b_i(x_i b_i)⁻¹`, `(b_i x_i)⁻¹b_i` | true |
| `nontrivial_normMulClass_isUnit_ultraproduct` | §3.4 | division rings at every index | `‖[1]‖ = 1`; `[x] ≠ 0` gives `‖x_i⁻¹‖ < 2/‖[x]‖` on a member; cofinite filter excluded by the type | true |
| `exists_forall_limsup_le_zero` | §5.3 | `hF`, `hbdd`, `hequi`, `C : ℝ` | `C < 0`, `d ≥ 1`: `hfin` false; `d = 0`: "≤ ε for all ε" gives "≤ 0"; `F = ⊥`: limsups `0`, `hfin` forces `C ≥ 0`; `pure 0`, `ℚ`, `√2`: `hF` false; route: `x^k_i ∈ P_k(i)` eventually since `ε_k < 2ε_k` | true |
| `exists_forall_dist_le_of_dist_le` | §5.5(a) | `hF` | `n = m` gives `r n ≥ 0`; `F = ⊥`: `y = 0`; diagonal `y_i = c^(m(i))_i` gives `limsup ‖y_i − c^n_i‖ ≤ r_n + 1/k` for every `k` | true |
| `sphericallyCompleteSpace_of_countablyIncomplete` | §5.5(a) | `hF` | the class asks `0 ≤ r n` and antitone balls, so `c m ∈ B̄(c n, r n)` | true |
| `exists_isRoot_ultraproduct` | §6.1 | `IsAlgClosed` for `U`-most `i` | `p = 0`: degree `⊥ ≠ 0`, every point a root; constant: excluded; not monic: leading coefficient a unit | true |
| `ultraproduct_isField_sphericallyComplete` | §6.3(a) | `hU`; three hypotheses for `U`-most `i` | trivial norm on `𝔽̄_p`: hypothesis false, value group `{1}`; `ℂ_[p]` along `pure`: `hU` false; `0 < r` in the last clause | true |
| `exists_isometry_sphericallyComplete_isAlgClosed` | §6.3(b) | `L M : Type u` | trivially valued `L`: through `L(t)`, `‖t‖ = 1/2`; `ℕ`-indexed ultrapowers and algebraic closure stay in `Type u` | true |
| `exists_isPBasis_ultraproduct` | §6.5(c) | `Fact p.Prime`, `ExpChar (K i) p`, `hlow` | `r = 0`: perfect; `a < 1`: `ha` false at `y = x^e`; `t^(1+ip)`: `hlow` false; bound `‖c_(e,i)‖^p ≤ a‖y_i‖c^(−r(p−1))` | true |

No binder is lost (the only section variable is `ι`); no sorry'd data, `set_option`, `lemma`,
`True` placeholder or process comment. Padding probe: none follows by one tactic or one library
lemma (spherical completeness from the centre-nested theorem needs the passage from antitone balls
to nested centres and is a headline of the Summary).

### README statements (33 sections read, every line)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, limsup norm | `(1,0,1,0,…)` | cofinite `1`, liminf `0`; `U ∋` odds `0`, `U ∋` evens `1` | holds | none |
| Conventions, countable incompleteness (new sentence) | `ℕ`, `U` not principal; `𝓟 S`; `⊥` | `{i ≥ m} ∈ U`; `n` bounded at a point of `S`; empty intersection ⇔ `n → ∞` by `n(i) = min{k : i ∉ A_k}` | holds | none |
| Conventions, `ℚ` not spherically complete | `B̄(q_n, 2^(−n))` | `q_(n+1) − q_n ∈ {0, 2^(−n−1)}`: balls decrease; real intersection `{√2}` | holds | none |
| §1.1 | `(1/(i+1))`; `F = ⊥` | `0` cofinite, `1` at `pure 0`; all null | holds | none |
| §1.2 | `(2,1,1,…)`; `ℝ²` with `|a|` | `2` against `1`; class depends on `a_i` only | holds | none |
| §1.3 (new sentence) | `(i·[i ≤ 10])`; `(1,0,1,0,…)` against `0` | difference tends to `0`: one class; limsup `1`: two classes | holds | none |
| §1.4 | `ℚ` at `pure 0`; `ℓ∞(ℚ)/c₀(ℚ)` | incomplete; `|x^n_i − x^i_i| < 2^(1−n)` for `i ≥ n` | holds | none |
| §1.5 | `(i+1)y`; `(1 − 1/(i+2))h` | images `1 ≁ 0`; images at distance `1`, not `< 1` | holds | none |
| §1.6 | `{0,1}`, `(3,4)`; `⊤` on `ℕ` | `4`, `3`, `4`; `N_⊤`: norm `0` at every index | holds | none |
| §2.1 | `c_n|·|`; `(n+1)|·|` | `‖1‖ = 2` or `1`; `‖x_n y_n‖ = ‖x_n‖‖y_n‖/(n+1) → 0` | holds | none |
| §2.2 | `a[x] + b[y]` | `max(|a|, |b|)` | holds | none |
| §2.3 | `C_i = −1` on zero groups; `ℤ` with `(n+1)|m|`; route for `≥` | `0 ≰ −1`; `0 < 1`; strict `>` forces `‖x_i‖ ≠ 0`, `‖[x]‖ ≥ ‖c‖⁻¹` frequently | holds along proper filters | none |
| §2.4 | `[((−1)^n)]` | `max(|1 − x|, |1 + x|) = 1 + |x|` | holds | none |
| §2.5 | disjoint supports | `xy = 0`; `2 ≠ 4`; `‖x^n‖ = 1` | holds | none |
| §2.6 | `ℝ[t]`; `ℤ × ℝ`; zero ring | `‖x b_n − 1‖ = 2^(−n)`, `‖b_n‖ < 2`; `(2,1)(1,1) − 1 = (1,0)`, norm `0`; `C = 0` | holds | none |
| §3.1–3.2 | `ℚ`, `√2`; `|y − √2|` | principal: rational norms; `Φ_U = 0` at the class | holds | none |
| §3.3 | orthonormal `(e_n)` | `lim ⟨e_n, h⟩ = 0` | holds | none |
| §3.4 | `ℚ_p` over primes; `|·|_p^(i+1)`; `0 < n < p` | `|x_p| ≤ 1/p` or `= 1` for `p > M`; `‖[p]‖ = 0`; `(n·1)^(p−1) = 1` | holds | none |
| §3.5 | `pure 3`, `(i)_i` | norm `3`, attained | holds | none |
| §3.6 (new Check) | `ℂ_p`, `b = [(p^i)]`, `1/p` | `|p^i| → 0`; `v(p^i) = i > n` for `i > n`; `|1/p| = p > 1` | holds; supplier Check agrees | none |
| §3.7 | `ℚ`; Hilbert space | `≅ ℝ`; `lim ‖e_i − h‖² = 1 + ‖h‖²` | holds | none |
| §4.1 | `ℤ_p`, `2a_1 + 1`; `2|·|`; `𝔽₂[t]` | `1 ≤ 3`; `2 > b(1) = 1`; ratios `2^(n² − n)` | holds | none |
| §4.2–4.4 | `(−1)^n`; alternating `a_1, a_2`; `1 − 1/(n+1)`; `𝒞 = ∅` | `2` or `0`; profile `(1,1,0)`; limit `‖a_1‖ = 1`; closed | holds | C01 |
| §5.1 | `pure i₀`, `{k ≥ m}` | no common point; route: `k(i) ≥ m` where `n(i) ≥ m`, `P_m(i) ≠ ∅` | holds | none |
| §5.2 | `ℚ ⊂ ℝ` | onto cofinite, not at `pure 0` | holds | none |
| §5.3 (two new Checks) | `ℚ`, `pure 0`; orthogonal unit vector; commutant with `1 − ‖ξ‖ ≤ 0`, `A = M_2(ℂ)` | no rational solution; `Δ(e)`, `e ⊥ h_0, …, h_k`, solves exactly; `ξ = 1` of norm `1`, and `ξ = 0` without the norm condition | holds | none |
| §5.4 (new bullet) | `B̄(0,1)`, `B̄(1,1)`; ultrametric `s_n = min_(j≤n) r_j` | `1 ≤ 1`, not nested; `d(c_n, c_m) ≤ max(d(c_j,c_n), d(c_j,c_m)) ≤ r_j` | holds | none |
| §5.5 | (a) `C = ‖ξ_0‖ + r_0`; (b) countably complete | `ξ_k` solves `k+1` conditions; attainment gives inclusions at `U`-most `i` | holds | none |
| §6.1 | monic, degree `d ≥ 1` | `|z_i| < 1 + max_k |a_(k,i)|` | holds | none |
| §6.2 (repaired (b), new Check) | `r = 0`; `ρ = 1`; `|·|_p^(1/(i+1))` | excluded; `{1}`; `p^(ℤ/(i+1))` meets each interval for large `i` | holds | none |
| §6.3 (extended Check) | `ℂ_[p]` principal and hyperfilter; trivial norm | `p^ℚ`, not spherically complete, against `ℝ_{>0}`; `{1}`, embeds through `L(t)` | holds | none |
| §6.4 | `ℚ`, `√2`, `X² − 2` | `0` against `|a² − 2| > 0` | holds | none |
| §6.5 | `t^(1+ip)`; `𝔽_p(t,s)`; `r = 0` | cosets `2^(−e)·2^(pℤ)` distinct, `‖x_i‖ → 0`; coordinate `1` at `s` with `‖y‖ → 0`; perfect | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §3.7, §5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head 53b7c0e of the open pull request that adds it | yes | metric quotient of the families bounded for almost all indices; representatives bounded at every index; the diagonal onto for proper spaces, and only then along a countably incomplete ultrafilter; the three forms of countable incompleteness; "every other ultrafilter on a countable set is" |
| §3.6 (Check) | ArcTopologyAndDescent §3.6 | yes, on main | yes | Check: `a = [p]`, `b = [p^i]`, `v(b) > n v(a) > 0` on `i > n` |
| §5.3 (Check) | CStarClassification §5.1 | yes, on main | yes | `Aω = ℓ∞(A)/{lim_ω ‖a_n‖ = 0}` for a free ultrafilter on `ℕ`, relative commutants |
| §6.3 (Check) | DefectOfValuedFields §9.2 | yes, on main | yes | Checks: `ℂ_p` algebraically closed of height one |
| §6.3 (Check) | LocallyAnalyticDistributions §0.3 | yes, on main | yes | "K is not spherically complete" for `K = C_p` |
| Conventions, §6.5 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-bases and finiteness of `[k : k^p]` |
| §6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-bases and their finite monomials |

The sections named in "Scope and ownership" were opened again and say what the README reports of
them: SaturationAndQuantifierElimination §0.4, MeasurableCardinalsAndUltrapowers §1.1, CStarAlgebras
§5.4, VonNeumannAlgebras Layer 12 and §13.2, SchattenClassesAndSchurMultipliers §6.4,
PadicFunctionalAnalysis §1.3, LocallyAnalyticDistributions §0.2, EnhancedDerivedSheaves §E1.7,
BanachSpaceTheory §1.3, MotivesAndAlgebraicCyclesPartII §0.4 (on main);
ContinuousRankLatticesAndFiltrations §§11.4–11.5 and ContinuousRankLatticesAndFiltrationsPartII §6.2
(headings found at their open heads); FactorRigidity and CategoricalOperatorAlgebras (on main).

### Checks run

Dependency check:

```text
depcheck: 66 roadmaps, 239 edges, 0 problem(s)
```

Sections check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The pull request changes only the package folder; `additions.json` is `{"additions": []}`; no gap is
declared and none is needed. No cross-roadmap list on a `*Needs:*` line or in a Dependencies
paragraph has a bare id after a singular opener.

## Verified sound

- 17 declarations read with their elaborated types (3 definitions, 2 instances, 1 proved example,
  11 theorems); 33 README sections read, every line; 76 Check bullets recomputed, the two that rest
  on library API alone (the hyperreals of §3.6, `ℂ_[p]` of §6.3) checked for the declarations they
  name; 7 supplier citations on `*Needs:*` lines and 16 of the scope section resolved again.
- 25 printed locators opened: HEI80 (p. 73; Proposition 1.5 and Definition 2.1, p. 74; the norm
  formula, trivial ultrafilters, Definition 2.2 and the operator norm, p. 75; Proposition 3.1,
  p. 76), DAW07 §1.1, GLG22 (§2.1; Fact 2.1(a), (b), (d), (e); the proof of Proposition 6.2, which
  ends on p. 12), MIH26 (Proposition 2.7(1), (2); Corollary 2.8), HL22 (Theorem 3.6; Lemma 3.7(1),
  (2); Proposition 3.10), FHS10 (Proposition 4.3, p. 9; §4.4 and Proposition 4.11, p. 12); and the
  21 declarations cited from OAI26lib `Ultraproduct/Basic.lean`, all present.
- About 60 pinned declarations opened or found at the pins, among them all those the round-1 repair
  added, `tsum_geometric_le_of_norm_lt_one` (bound `‖1‖ − 1 + (1 − ‖x‖)⁻¹`),
  `Polynomial.IsRoot.norm_lt_cauchyBound` and
  `isUltrametricDist_iff_forall_norm_natCast_le_one` (normed division rings),
  `ContinuousLinearMap` operator norms (nontrivially normed fields), `spectralNorm.normedField`,
  `TauCeti.SphericallyCompleteSpace` (antitone balls of nonnegative radius),
  `lp.norm_mk_c0Ideal` (normed rings, cofinite filter: the case of §1.2 the README says it is),
  `TwoSidedIdeal.Quotient.ring`, `.algebra`, `.normedRing`, `.normedAlgebra`, `TauCeti.IsPBasis`,
  `TauCeti.pMonomial`. None missing; no target is already proved at the pins.
- Headline theorems (Summary): norm formula and completeness, units and fields, saturation with
  centre-nested and spherical completeness, valued fields; each is stated in `Suggested.lean`
  without a stand-in. The compactness of norm profiles is named in the module docstring as not
  stated, with the carriers that are missing.
- Ownership: no roadmap on main, no open pull request among those given and no board package states
  reduced products or ultraproducts of seminormed groups normed by limsup, or declares one of the
  Lean names; `nullIdeal` at the cofinite filter has the carrier of Tau Ceti's `lp.c0Ideal`, which
  the README cites.
- Filed text: 10 sections compared; departures: none

## Not verifiable

- OAI26lib beyond `Analysis/Nonarchimedean/Ultraproduct/Basic.lean`: the other files the README
  names are not in the cache; the declarations and forms cited from them (§§1.1, 1.4, 2.3–2.6, 4.3,
  5.1, 5.3–5.5, 6.1–6.5) were not opened.
- BBHU08 (Proposition 5.3, Theorems 5.4 and 5.8, Definition 7.5, Proposition 7.6): settled as
  uncertified, cited by number.
- The journal versions of DAW07 and HL22: the arXiv versions were read, as the README says.
- No Lean was run in this pass; the elaborated types are those recorded with the package.

## Questions for the author

- A. Robert, *A Course in p-adic Analysis* (Springer, 2000), Chapter 3, constructs a spherically
  complete algebraically closed extension of `ℂ_p` with value group `ℝ_{>0}` as an ultraproduct, as
  I recall it; I did not open it. If so it is a printed source for §§5.5, 6.1 and 6.3, which say
  that none of the References states them. (Asked in round 1; still open.)

## Source issues

- **Misprint** in GLG22 at Fact 2.1(a), proof, p. 3: the source says that at indices outside the first set the point is taken arbitrarily in the larger space; it should be taken in the dense subset; affects nothing.
- **Error** in GLG22 at Fact 2.1(b), proof, p. 3: the source says completeness is preserved by uniformly continuous surjections; it should lift a controlled Cauchy sequence to representatives, since arctan maps the line onto an incomplete interval; affects the proof.
- **Gap** in GLG22 at Fact 2.1(c), p. 3: the source says an ultraproduct of normed spaces is a Banach space for any nonprincipal ultrafilter; it should assume a countably incomplete ultrafilter or complete factors; affects nothing.

## For the human reviewers

- **Licence.** `sources.toml` records OAI26lib, a file of the GitHub repository openai/math at commit 25d68c0, with `licence_class = "author-page"`; the README gives Apache-2.0. The class is a human's to confirm.
- **Not tested.** OAI26lib has the largest share of the source mentions (23 of 86) and only `Ultraproduct/Basic.lean` is in the cache; wording, arrangement and declaration names were not compared with its other files.
- **Not tested.** BBHU08 is cited by statement number without its text (paywalled; recorded as uncertified).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c47af51027f215b44b2cb444074b931832e8790", "job": "RT-MetricUltraproductsOfNormedRings~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
