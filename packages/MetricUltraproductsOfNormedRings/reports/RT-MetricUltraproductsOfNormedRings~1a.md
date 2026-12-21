<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41345#issuecomment-7918309454 -->
Red team round 1 pass a (claude) of e62dde3

Verdict: needs_changes

**Source independence:** 12 passages compared with 6 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10), none shared; largest share OAI26lib, 23 of 86 citation occurrences; contents compared with OAI26lib's list of files: independent (its `Ultraproduct/Basic.lean` alone is spread over §§1.3, 2.1, 2.5, 3.1, 3.2, 3.4 and 6.2); only that one file could be read, the others not.

**Research link:** The reduced product and its norm are the Banach space ultraproduct of Heinrich (1980) and Daws (2008); §§3.4, 3.6 and 6.2 are the metric ultraproducts of valued fields of Hils–Ludwig (2026); §§3.2 and 5.3 are quantifier-free cases of Łoś's theorem and saturation in continuous logic (Farah–Hart–Sherman 2013). Rests on the sources read at the locators above.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the units theorem, spherical completeness, algebraic closedness, profile compactness and p-basis transfer, which no printed reference states and the openai/math library carries. Field: mathematics. Central notions refereed: Heinrich, J. reine angew. Math. 313 (1980), read in the Göttingen scan. No author matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The statement that every ultrafilter on a countable set that is not principal is countably incomplete, filed as §6(a), is neither stated nor cited, and the Check "A new vector" of §5.3 uses it

   A reader of the Check "A new vector" in §5.3 (line 1067) cannot see why §5.3 applies: the Check
   takes "an ultrafilter on `ℕ` that is not principal" and concludes by countable saturation, whose
   hypothesis is that the ultrafilter is countably incomplete. The Conventions bullet on countably
   incomplete filters (lines 72–79) gives as witnesses only the cofinite filter on `ℕ` and
   `Filter.hyperfilter ℕ`, and says that principal ultrafilters are countably complete; nowhere does
   the README say that the other ultrafilters on `ℕ` are countably incomplete. The filed text states
   exactly this, with its route, in its §6(a) (board issue 40681: "Every nonprincipal ultrafilter on a
   countable set is countably incomplete, for instance Mathlib's `Filter.hyperfilter ℕ`"), and says
   that the sentence is also in LengthSpacesAndPointedLimitsDictionary §1.7. It is there, at the head
   of the open pull request that adds that roadmap (paragraph "Countably incomplete ultrafilters" of
   its §1.7: a principal ultrafilter is not countably incomplete, every other ultrafilter on a
   countable set is). The package's contract for §1.7 (lines 1581–1586) lists the equivalence with
   `¬ CountableInterFilter U` but not this sentence, so the filed statement is dropped: it is carried
   neither as a statement nor as a citation of its owner.

   The smallest repair is one clause and one contract entry. In the Conventions bullet, after "every
   principal ultrafilter is countably complete", add that every ultrafilter on a countable set that is
   not principal is countably incomplete (LengthSpacesAndPointedLimitsDictionary §1.7), for instance
   every ultrafilter on `ℕ` that is not principal; add the same sentence to the entry for §1.7 under
   "From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary"; and in the Check of §5.3 say that
   `U` is countably incomplete for that reason. Tested on the instance: `I = ℕ`, `U` not principal,
   the sets `{i > m}` are cofinite, lie in `U` and have empty intersection, so `n = id` tends to
   infinity along `U` and §5.3 applies with `C = 1`.

**Summary.** One finding (P2), a filed statement that the package neither states nor cites and
that one of its own Checks uses silently; four small corrections and three format notes, none
blocking. Every stated theorem, Check and Lean signature was recomputed on its degenerate cases and
none was found false; all supplier sections and pinned declarations exist and state what is used.

## C01 — The Summary names no end goal, and the consumer of Layer 4 that the filed text names is absent from "Downstream consumers"

The filed "Why it matters for the library" (board issue 40681) opens with the two roadmaps this
one was written for, ResolutionInPositiveCharacteristic (metric ultrapowers) and
PressureLawsAndTaggedPackets (compactness of norm profiles), and with their end goals. The Summary
(lines 3–43) lists the headline theorems and the suppliers but no end goal, and "Downstream
consumers" (lines 1404–1413) names three planned parts of ResolutionInPositiveCharacteristic only,
none of which uses Layer 4. A reader therefore cannot tell what Layer 4 is for.

Would the Summary gain one sentence, in the README's own words, naming the end goals the filed
text gives, and "Downstream consumers" a line for PressureLawsAndTaggedPackets and Layer 4? (That
roadmap is earlier in the merge order and its open head does not cite this one, so the line is a
statement of intent, like the three lines already there.)

## C02 — The module docstring says every headline theorem is statable, while the compactness theorem of Layer 4 and the specialisation theorem of §6.4 are neither stated in the Lean file nor named as left out

`Suggested.lean` (lines 37–38) says "Every headline theorem of the README is statable at the
pins", and the Conventions bullet "Formal statements" lists §§1.2, 1.4, 2.6, 3.4, 5.3, 5.5, 6.1,
6.3 and 6.5(c). The README's Summary indeed does not list the compactness of norm profiles (§4.3)
among its headline theorems, but a whole layer is built for it and the filed text names it first
among the three kinds of statement the roadmap exists for. An implementer reading the docstring
concludes that the acceptance test covers the roadmap's ends; it does not cover Layer 4.

I do not ask for a Lean statement: stating §4.3 faithfully needs the ultraproduct of structures
(the algebra structure of the reduced product and the induced operators) as data, and a statement
through profiles alone would be the topological fact that a set closed under ultrafilter limits is
closed. The smallest change is in the docstring: say that the compactness theorem of §4.3 is not
stated, because the reduced product of structures with its operators is a construction the pinned
libraries lack, and that §6.4 is specified in the README only.

## C03 — The last sentence of the filed §1(c), that the reduced product is the quotient of the families bounded for `F`-most `i` by the null ones, is carried only in pieces

§1.3 (lines 207–209) gives a class to every family bounded on a member of `F`, independent of the
completion and additive, and §3.1 (lines 645–647) gives its norm. That two such families have the
same class exactly when `‖x_i − y_i‖ → 0` along `F` is stated only for ultrafilters (§3.6, lines
795–798, and §3.5 for countably complete ones). It follows from what is there (the norm of the
class of the difference is `limsup_F ‖x_i − y_i‖`), so I read the filed statement as carried; one
sentence in the second bullet of §1.3 would say it: the class map from the families bounded on a
member of `F` is onto `∏_F E_i`, and two of them have one class exactly when their difference
tends to `0` in norm along `F`.

## C04 — Three comparisons with other roadmaps that the filed Checks make are not in the package

The filed text (board issue 40681) relates §3(d) to ArcTopologyAndDescent §3.6 by a Check (in an
ultrapower of `ℂ_p` the finite part properly coarsens the ultraproduct of the valuation rings,
whose rank exceeds one); cites LocallyAnalyticDistributions §0.3 and DefectOfValuedFields §9.2 in
the Checks of its §§8–9 (`ℂ_p` is algebraically closed and not spherically complete, so countable
incompleteness is needed); and says in §7(b) that saturation applies to the ultrapowers of
CStarClassification §5.1, where the relative commutant of a separable subalgebra is cut out by
countably many conditions `‖x b_l − b_l x‖ ≤ 0`. The package keeps ArcTopologyAndDescent §3.6 in
"Scope and ownership" as an owner of another object, without the relation, and has none of the
other three. None is a numbered statement of the filed text and nothing stated becomes false; they
would serve as Checks of §3.6, §6.3 and §5.3. The Check of §6.3 on `ℂ_[p]` (line 1280) is the
natural place for the second: `ℂ_p` is not spherically complete, its ultrapower along
`Filter.hyperfilter ℕ` is.

## N01 — `nullAddSubgroup` and `isClosed_nullAddSubgroup` are also the names of Mathlib declarations with another meaning

Mathlib's root namespace has `nullAddSubgroup M` (the elements of norm `0` of one seminormed group)
and `isClosed_nullAddSubgroup`, in `Mathlib/Analysis/Normed/Group/NullSubmodule.lean`. The
roadmap's namespace keeps the two apart, but a reader who searches the library for the README's
name finds the other object. Would another name do, for instance one that carries the filter?

## N02 — Several sections use a section their `*Needs:*` line does not list

§3.4 and §3.6 cite §1.3 in their statements (lines 724, 797) and list it only through §2.6 and
§3.1. Checks cite later or unlisted sections without the mark "Check only": §1.4 and §3.1 cite
§1.6; §§3.2, 3.3 and 6.1 cite §2.5; §§5.3 and 6.4 cite §3.7; §6.5 cites §5.2. None creates a cycle.

## N03 — The `*Needs:*` line of §1.1 lists `Filter.limsup_le_limsup_of_le` but not `Filter.limsup_le_limsup`

The first is monotonicity in the filter (used for `F ≤ G`); the first API bullet, monotonicity in
the family, is `Filter.limsup_le_limsup`, which the filed text names and which exists at the pin
(`Mathlib/Order/LiminfLimsup.lean`).

## Record of the pass

### Declarations of `Suggested.lean` (17 read, with the elaborated types)

| declaration | section | context (binders that matter) | instances computed | result |
|---|---|---|---|---|
| `nullAddSubgroup` (def, real body) | §1.1 | `E i` normed, `F` any filter | `F = ⊥`: carrier is everything; `F = ⊤`: only the families with `‖x i‖ = 0` at every `i`, i.e. `0` | determines its object |
| `isClosed_nullAddSubgroup` (instance, proved) | §1.1 | explicit `E`, `F` | by `lp.isClosed_setOf_tendsto_norm` (pin: any filter) | sound |
| `norm_mk_nullAddSubgroup` | §1.2 | `F` any filter | `F = ⊥`: quotient is `0`, left side `0`; right side is `sInf` of all of `ℝ`, which Mathlib sets to `0`. Cofinite, `x = (2,1,1,…)`: `1 = 1`. `x = (1,0,1,0,…)`: `1 = 1`, liminf would give `0` | true |
| `completeSpace_of_eventually_completeSpace` | §1.4 | hypothesis `∀ᶠ i in F` | `pure 0`, `E 0 = ℚ` not complete: hypothesis fails, quotient `ℚ` not complete, consistent. `F = ⊥`: trivial space | true |
| `nullIdeal` (def, real body) | §2.1 | `B i` non-unital normed rings | same carrier as `nullAddSubgroup`; for `F = cofinite` the carrier of Tau Ceti's `lp.c0Ideal` | determines its object |
| `isClosed_nullIdeal` (instance, proved) | §2.1 | | | sound |
| `inftyRingOfMemℓp` (abbrev, real body) | §2.1 | `h1` explicit in the type | zero rings: `‖1‖ = 0`, `h1` holds; `ℝ` with `(n+1)|·|`: `h1` fails, as it must (README Check: no unit) | determines its object |
| `example` (`rfl`) | §2.1 | `NormOneClass` at every index | tests that the new ring structure is Mathlib's | kept, not padding |
| `isUnit_mk_nullIdeal_iff` | §2.6 | `h1`; completeness and `‖1‖ ≤ 1` for `F`-most `i` | zero ring on one point: both sides true, `C = 0`. `ℝ[t]`, sup norm on `[0,1]`, `x = 1 − t/2`: hypothesis (completeness) fails; left true, right false, consistent with the README Check. `F = ⊥`: both sides true. Bound: `‖(x_i b_i)⁻¹‖ ≤ ‖1‖ − 1 + 2 ≤ 2` | true |
| `nontrivial_normMulClass_isUnit_ultraproduct` | §3.4 | division rings at every index, `U` an ultrafilter | `‖[1]‖ = lim 1 = 1 ≠ 0`; cofinite filter excluded by the type (zero divisors there) | true |
| `exists_forall_limsup_le_zero` | §5.3 | `hF`, `hbdd`, `hequi`, `C : ℝ` with no sign condition | `C < 0`, `d ≥ 1`: `hfin` fails for small `ε`, vacuous. `d = 0`: reduces to "≤ ε for all ε gives ≤ 0". `F = ⊥`: every limsup is `0`. `pure 0`, `ℚ`, `√2`: `hF` fails, as needed | true; more general than the README's `C ≥ 0`, harmless |
| `exists_forall_dist_le_of_dist_le` | §5.5(a) | `hF` | radii: `n = m` gives `0 ≤ r n`; `ℚ` along `pure 0` excluded by `hF` | true |
| `sphericallyCompleteSpace_of_countablyIncomplete` | §5.5(a) | `hF` | Tau Ceti's class asks nonnegative radii and an antitone sequence, so centres are nested | true |
| `exists_isRoot_ultraproduct` | §6.1 | `IsAlgClosed` for `U`-most `i` | `p = 0`: degree `⊥ ≠ 0`, every point is a root. Constant nonzero: degree `0`, excluded. Root bound `1 + max |a_k|` | true |
| `ultraproduct_isField_sphericallyComplete` | §6.3(a) | `hU`; alg. closed, ultrametric, nontrivial for `U`-most `i` | trivial norm on `𝔽̄_p`: hypothesis fails, value group `{1}`; `ℂ_p` along a principal ultrafilter: `hU` fails | true |
| `exists_isometry_sphericallyComplete_isAlgClosed` | §6.3(b) | `L : Type u`, `M : Type u` | trivially valued `L`: through `L(t)`, `‖t‖ = 1/2`; universes: `L(t)`, ultrapowers over `ℕ`, algebraic closure stay in `Type u` | true |
| `exists_isPBasis_ultraproduct` | §6.5(c) | `Fact p.Prime`, `ExpChar (K i) p`, `hlow` | `r = 0`: perfect fields, monomial `1`. `a < 1`: `ha` fails at `y = x^e`, vacuous. `x_i = t^(1+ip)` in `𝔽_p((t))`: `hlow` fails, `[x] = 0`. `𝔽_p(t,s)`: `ha` fails for every `a` | true |

No declaration lost a binder; no sorry'd data, no `set_option`, no `lemma`; padding probe: none
(the proved `example` tests a kept definition; the spherical-completeness theorem is a stated
headline, not a one-tactic corollary).

### Adversarial pass on the README (33 targets read)

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, norm is a limsup | `(1,0,1,0,…)` | cofinite `1`, liminf `0`; ultrafilter with the odds `0`, with the evens `1` | holds |
| Conventions, countable incompleteness | `𝓟 S`, `S ≠ ∅`; ultrafilter; a filter that is not ultra | `n(i)` at a point of `S` is bounded; for ultrafilters `¬CountableInterFilter` gives sets with empty intersection after cutting by the complement of the intersection; README claims the equivalence for ultrafilters only | holds |
| Conventions, `ℚ` not spherically complete | `B̄(q_n, 2^(−n))` | `q_(n+1) − q_n ∈ {0, 2^(−n−1)}`, so balls decrease; intersection `{√2}` | holds |
| §1.1 | `F = ⊥`; `(1/(i+1))` | all null; `p = 0` cofinite, `1` at `pure 0` | holds |
| §1.2 | `(2,1,1,…)`; `ℝ²` with `|a|` | sup `2`, class norm `1` | holds |
| §1.3 | near representatives, restriction, change of filter | representative of the difference of sup norm `< ε`; `comap` keeps `n → ∞` | holds |
| §1.4 | `ℚ` along `pure 0`; `ℓ∞(ℚ)/c₀(ℚ)` | not complete; `x_i = x^i_i` has `‖x^n_i − x_i‖ ≤ 2^(1−n)` for `i ≥ n` | holds |
| §1.5 | `(i+1)y`; `(1 − 1/(i+2))h` | images `(1)` and `0` differ; differences `< 1`, images at distance `1` | holds |
| §1.6 | `I = {0,1}`, `(3,4)`; `⊤` on `ℕ` | `4`, `3`, `4`; `Tendsto` along `⊤` forces `‖x_i‖ = 0` at every `i` | holds |
| §2.1 | `c_n|·|`; `(n+1)|·|` | `c|xy| ≤ c²|x||y|` for `c ≥ 1`; `‖1‖ = 2` or `1`; products `‖x_n‖‖y_n‖/(n+1) → 0` | holds |
| §2.2 | `a[x] + b[y]` in `ℓ∞/c₀` | `max(|a|,|b|)` | holds |
| §2.3 | zero groups with `C_i = −1`; `ℤ` with `(n+1)|m|`; operator norm along a filter that is not ultra | `0 ≰ −1`; `‖T‖ = 0 < 1`; `≥` holds since `‖T_i x_i‖ ≥ (L−2ε)‖x_i‖` at every index and limsup is monotone and positively homogeneous | holds along every proper filter |
| §2.4 | `[((−1)^n)]` | distance `1 + |x|` from `Δ(x)` | holds |
| §2.5 | `x, y` with disjoint supports | `xy = 0`, norms `1`; parallelogram `2 ≠ 4`; `‖x^n‖ = 1` | holds |
| §2.6 | three Checks | `‖b_n‖ < 2`, `‖x b_n − 1‖ = 2^(−n)`; `(2,1)(1,1) − 1 = (1,0)` of norm `0` | holds |
| §3.1 | `ℚ`, `√2` | principal: norms rational; otherwise `√2` attained | holds |
| §3.2 | `|y − √2|` on `ℚ` | positive on factors, `0` on the class | holds |
| §3.3 | orthonormal sequence | `lim ⟨e_n, h⟩ = 0` | holds |
| §3.4 | `ℚ_p` over the primes; `|·|_p^(i+1)` | for `p > M`, `|x_p| ∈ {0, …, 1/p, 1}`; `‖[p]‖ = lim p^(−i−1) = 0` | holds |
| §3.5 | `pure 3`, `(i)_i` | norm `3` | holds |
| §3.6 | units of `R*_fin` | `x` unit of `R*_fin` iff `lim ‖x_i‖ > 0` iff `x ∉ R*_inf` | holds |
| §3.7 | `ℚ`; Hilbert space | `∏_U ℚ ≅ ℝ`; `lim ‖e_i − h‖² = 1 + ‖h‖²`; "onto only if proper" is in the supplier | holds |
| §4.1 | `ℤ_p` over `ℤ`; `2|·|` on `ℝ`; `𝔽₂[t]` | `‖2p+1‖ = 1 ≤ 3`; `‖1‖ = 2 > b(1)`; ratios `2^(n²−n)` | holds |
| §4.2–4.4 | `a_1 = (−1)^n`; alternating `a_1, a_2` | `‖a_1 + 1‖`: `2` cofinite, `0` on the odds; profile `(1,1,0)` cofinite | holds |
| §5.1 | `pure i₀`, `{k ≥ m}` | no point in all | holds; route checked (`k(i) ≥ m` where `n(i) ≥ m` and `P_m(i) ≠ ∅`) |
| §5.2 | `ℚ ⊂ ℝ` | onto for cofinite, not for `pure 0` | holds |
| §5.3 | route | `P_k(i)` decrease; `‖η_j‖ ≤ C + 2ε_k` for all `k`; `Φ_(m,F)(η) ≤ 2ε_k` for `k ≥ m` | holds along every countably incomplete filter |
| §5.4 | `B̄(0,1)`, `B̄(1,1)` in `ℝ`; ultrametric case | `d = 1 ≤ 1`; `d(c_n,c_m) ≤ r_j` for `j ≤ n ≤ m`, so `≤ s_n` | holds |
| §5.5 | (a) `C = ‖ξ_0‖ + r_0`; (b) countably complete | `ξ_k` solves the first `k+1` conditions exactly; attainment gives the inclusions at `U`-most `i` | holds |
| §6.1 | `P` monic of degree `d ≥ 1` | `|z_i| < 1 + max_k |a_(k,i)|` | holds |
| §6.2 | `ρ = 1`; `|·|_p^(1/(i+1))` | value group `{1}`; `p^(ℤ/(i+1))` meets every interval for large `i` | holds |
| §6.3 | trivial norm; `ℂ_[p]` | value group `{1}`; `p^ℚ` | holds |
| §6.4–6.5 | `√2` over `ℚ`; `t^(1+ip)`; `𝔽_p(t,s)` | `|q_i² − 2| → 0`; cosets `2^(−e)·2^(pℤ)` distinct; coordinate `1` at `s` while `‖y‖ → 0` | holds |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §3.7, §5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of the open pull request that adds the roadmap | yes: ultralimit as metric quotient of the families bounded for almost all indices; representatives bounded at every index; the diagonal onto for proper spaces, and only for them along a countably incomplete ultrafilter; the three forms of countable incompleteness | earlier in the merge order; the sentence on countable sets is there too (R01) |
| Conventions, §6.5 | DerivedDeRhamCohomology §0.23 | yes, on main | yes: p-basis as the p-monomials forming a `k^p`-basis; finite exactly when `[k : k^p]` is finite | |
| §6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes: the valuation of an element is the minimum of those of its summands, which is `‖y‖ = max_e ‖λ_e(y)x^e‖` | |

The seventeen roadmap sections named in "Scope and ownership" (not on a `*Needs:*` line) all exist
under the cited ids, on main or at an open head; twelve were opened and say what the README says
of them.

### Checks run

Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. Section check: `sections: 0
finding(s)` (citations of LengthSpacesAndPointedLimitsDictionary read against the head of the open
pull request that adds it). The pull request changes only the package folder; `additions.json` is
empty and no supplier gap is declared or needed.

## Verified sound

- 17 declarations read with their elaborated types; 33 README targets read; 73 Check bullets read,
  all recomputed by hand except the two that rest on library API alone (the hyperreals in §3.6,
  `ℂ_[p]` in §6.3); 3 supplier citations on `*Needs:*` lines and 17 in the scope section resolved.
- 28 locators verified in the texts: HEI80 (pp. 73–76: countable incompleteness, Proposition 1.5,
  Definitions 2.1 and 2.2, the two norm formulas, Propositions 3.1 and 3.2, Theorem 3.3), DAW07
  §1.1, GLG22 (§2.1, Fact 2.1(a), (b), (d), (e), proof of Proposition 6.2 on p. 12), MIH26
  (Proposition 2.7, Corollary 2.8), HL22 (Theorem 3.6, Lemma 3.7, Proposition 3.10), FHS10
  (Proposition 4.3, §4.4, Proposition 4.11), and the 21 declarations the README cites from
  `Analysis/Nonarchimedean/Ultraproduct/Basic.lean` of OAI26lib.
- 70 pinned declarations named in the README opened at the pins (Mathlib and Tau Ceti), among them
  `tsum_geometric_le_of_norm_lt_one`, `Polynomial.IsRoot.norm_lt_cauchyBound` (normed division
  rings), `limsup_add_le` and `limsup_mul_le` (the real versions with boundedness hypotheses),
  `TauCeti.SphericallyCompleteSpace` (antitone sequences of closed balls of nonnegative radius),
  `lp.isClosed_setOf_tendsto_norm` (every filter), `TauCeti.IsPBasis`. None missing; no target is
  already proved at the pins (`lp.norm_mk_c0Ideal` is the case of §1.2 for normed rings along the
  cofinite filter, as the README says).
- Ownership: no roadmap on main, no open pull request among the 68 given and no board package
  states reduced products or ultraproducts of seminormed groups normed by limsup, the existence of
  a spherically complete algebraically closed extension, or declares any of the Lean names.
- Generalisations read as carrying the filed statements: the filed §2(d), §4(c), §7(a), §8(b),
  §8(e) and §9(c)–(d) are stated along ultrafilters (or for nontrivially valued fields); the
  package states them along proper or countably incomplete filters (or for all valued fields), and
  the filed statement is the case `F = U` with `limsup_U = lim_U` (§3.1). The filed definition of
  spherical completeness (§8) is the package's "centre-nested complete", and the filed (b)–(d) are
  carried for it and for Tau Ceti's class.
- Filed text: 10 sections compared; departures: R01

## Not verifiable

- OAI26lib beyond `Ultraproduct/Basic.lean`: the cache holds that one file. The declaration names
  the README cites from the other thirteen files (for instance in `Map.lean`, `Completeness.lean`,
  `AlgebraicClosure.lean`, `Saturation/PBasis.lean`, `Virtual/Profiles.lean`) were not opened.
- BBHU08 (uncertified, paywalled): Proposition 5.3, Theorems 5.4 and 5.8, Definition 7.5 and
  Proposition 7.6 are cited by number, as filed, without the text.
- The journal versions of DAW07 and HL22: the arXiv versions were read, as the README says.
- No Lean was run; the elaborated types are those the worker recorded.

## Source issues

- **Misprint** in GLG22 at Fact 2.1(a), proof, p. 3: the source says that at the indices outside the first set of the sequence the point is chosen arbitrarily in the larger space; it should be chosen in the dense subset; affects nothing.
- **Gap** in GLG22 at Fact 2.1(c), p. 3: the source says the ultraproduct of normed spaces is a Banach space, for any ultrafilter that is not principal; it should assume a countably incomplete ultrafilter or complete factors, since along a countably complete one an incomplete space has an incomplete ultrapower; affects nothing.

Source independence: 12 passages compared with 6 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10), none shared; largest share OAI26lib, 23 of 86 citation occurrences; contents compared with OAI26lib's list of files: independent (its `Ultraproduct/Basic.lean` alone is spread over §§1.3, 2.1, 2.5, 3.1, 3.2, 3.4 and 6.2); only that one file could be read, the others not.

Research link: The reduced product and its norm are the Banach space ultraproduct of Heinrich (1980) and Daws (2008); §§3.4, 3.6 and 6.2 are the metric ultraproducts of valued fields of Hils–Ludwig (2026); §§3.2 and 5.3 are quantifier-free cases of Łoś's theorem and saturation in continuous logic (Farah–Hart–Sherman 2013). Rests on the sources read at the locators above.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the units theorem, spherical completeness, algebraic closedness, profile compactness and p-basis transfer, which no printed reference states and the openai/math library carries. Field: mathematics. Central notions refereed: Heinrich, J. reine angew. Math. 313 (1980), read in the Göttingen scan. No author matches the pull request's.

## For the human reviewers

- **Licence.** `sources.toml` records OAI26lib, a file of the GitHub repository openai/math, with `licence_class = "author-page"`; the README gives Apache-2.0 at commit 25d68c0. The class is a human's to confirm.
- **Not tested.** OAI26lib has the largest share of the citations (23 of 86); only `Ultraproduct/Basic.lean` is in the cache, so wording, arrangement and declaration names were not checked against its other thirteen files.
- **Not tested.** BBHU08 is cited by statement number without its text (paywalled; recorded as uncertified).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e62dde39e2636b9a41ceba65853c0c575db79551", "job": "RT-MetricUltraproductsOfNormedRings~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
