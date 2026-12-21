<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41345#issuecomment-7921815023 -->
Red team round 2 pass b (claude) of 3c47af5

Verdict: needs_changes

**Source independence:** 18 passages compared with 7 sources (HEI80 4, DAW07 1, GLG22 3, MIH26 1, HL22 1, FHS10 2, OAI26lib 6 docstrings in 5 files), none shared; largest share OAI26lib, 23 of 86 source mentions; contents compared with the fourteen files of OAI26lib and with the sections of HEI80: independent (Ultraproduct/Basic.lean feeds §§1.3, 2.1, 2.5, 3.1, 3.2, 3.4, 6.2; Map.lean §§2.3, 2.4, 2.6; Completeness.lean §§1.4, 5.1, 5.5).

**Research link:** Layers 1–3 extend the Banach-space ultraproduct of Heinrich (1980) and Daws (2008) to seminormed rings along filters; §5.3 is the norm-condition form of the countable saturation of Farah–Hart–Sherman (arXiv 2013); §§3.6 and 6.2 meet the metric valued fields of Hils–Ludwig (2026). Rests on those sources, read at the README's locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…", the OpenAI mathematics collection) meets the published-mathematics test for the headlines no printed source states (units, spherical completeness, algebraic closedness, extensions, profile compactness, p-basis transfer); all fourteen cited files read. Field: mathematics. Central notions refereed: Heinrich, J. reine angew. Math. 313 (1980), read in the GDZ scan. No author match. Rests on Mathlib's `lp`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The compactness of the set of norm profiles, for the classes that §4.4 lists, is statable at the pins, and it is the one end result of the roadmap that `Suggested.lean` does not state.

   An implementer who discharges every `sorry` of `Suggested.lean` has proved nothing of Layer 4, yet
   the Summary's first paragraph gives that layer one of the roadmap's two purposes ("its compactness
   of norm profiles serves PressureLawsAndTaggedPackets"), and the filed text (board issue 40681, "Why
   it matters") names it first among the three kinds of statement the roadmap exists for. The module
   docstring and the Conventions bullet "Formal statements" say the theorem cannot be stated because
   "the pins have neither the reduced product of a family of seminormed algebras over a seminormed
   ring of scalars … nor the words of Layer 4". That is right for §4.3 as a statement about an
   arbitrary class closed under ultraproducts up to profile: such a statement needs the ultraproduct of
   structures as data, and through profiles alone it would be the topological fact that a set closed
   under ultrafilter limits is closed. It is not right for what §4.4 then asserts ("§4.3 applies to all
   of them"): that the set of profiles of all structures, or of the structures of any listed class,
   is compact. That statement mentions no reduced product. Its carriers are a seminormed ring with
   `Algebra k A` and `IsBoundedSMul k A`, linear maps `A →ₗ[k] A`, and the words, which are an
   inductive type with a recursive evaluation, the kind of simple definition with a real body that
   the file may make; `SeminormedCommRing`, `SeminormedRing`, `Algebra`, `IsBoundedSMul`, `LinearMap`
   and `IsCompact` are all at the pin (each opened). It is also the form in which OAI26lib has the
   theorem: `compact` (NumberTheory/RankCircuits/Virtual/Profiles.lean, line 201) proves `ModelCompact`
   (Spectrum/Model.lean, line 109), which is `IsCompact` of the set of realizable word norm profiles
   of its class, with words as an inductive type and their evaluation by recursion (same file, lines 31
   and 81). The statement is not a corollary by one tactic: its proof is the whole of §§4.1–4.3.

   Truth checked on the instances: for the empty class the set is `∅`, compact; for `S = J = ∅` and
   `k = ℤ` the words are the closed terms and the profile of the zero ring is `0`, of `ℤ` is
   `w ↦ |w|`, both in `P`; the open class `‖a_1‖ < 1` of the Check of §4.3 is not among the classes
   of §4.4; universes: with `k`, `S`, `J` and the algebras in one universe `u`, the words and `P` are
   in `u`, the family of the route of §4.3 is indexed by a subset of `P`, and the ultraproduct of
   algebras of `Type u` over an index type of `Type u` is in `Type u`.

   Smallest repair: add to `Suggested.lean`, under a heading for Layer 4, the words, their evaluation
   and the compactness of the set of profiles of all structures (and, if the consumers' class is the
   complete ultrametric power-multiplicative commutative one, that set too, with the instance
   hypotheses added under the existential); change the two sentences that say Layer 4 has no formal
   statement to say that §4.3 for an arbitrary class is not stated and why, and that its case for the
   classes of §4.4 is. A signature of this shape (not elaborated: this pass runs no Lean, so the
   repair elaborates it and compares it with §4.1):

   ```lean
   /-- The words of README §4.1 in letters `J`, operators `S` and scalars `k`. -/
   inductive Word (k S J : Type u) : Type u
     | letter (j : J) | zero | one
     | add (v w : Word k S J) | mul (v w : Word k S J)
     | smul (c : k) (w : Word k S J) | op (s : S) (w : Word k S J)

   /-- The value of a word at operators `φ` and elements `a` (README §4.1). -/
   def Word.eval {k S J A : Type u} [CommSemiring k] [Semiring A] [Algebra k A]
       (φ : S → A →ₗ[k] A) (a : J → A) : Word k S J → A
     | .letter j => a j | .zero => 0 | .one => 1
     | .add v w => v.eval φ a + w.eval φ a | .mul v w => v.eval φ a * w.eval φ a
     | .smul c w => c • w.eval φ a | .op s w => φ s (w.eval φ a)

   /-- **Compactness of norm profiles** (README §§4.3–4.4): the profiles of all structures form a
   compact set of functions on the words. -/
   theorem isCompact_setOf_profile (k S J : Type u) [SeminormedCommRing k] (hk : ‖(1 : k)‖ ≤ 1) :
       IsCompact {π : Word k S J → ℝ | ∃ (A : Type u) (_ : SeminormedRing A) (_ : Algebra k A)
         (_ : IsBoundedSMul k A) (φ : S → A →ₗ[k] A) (a : J → A), ‖(1 : A)‖ ≤ 1 ∧
         (∀ s x, ‖φ s x‖ ≤ ‖x‖) ∧ (∀ j, ‖a j‖ ≤ 1) ∧ ∀ w, π w = ‖w.eval φ a‖} := by
     sorry
   ```

**Summary.** Both findings of round 1 and all fourteen smaller remarks are repaired at this head, and
no repair introduced an error. The full pass was run again: every stated theorem, Check and Lean
signature was recomputed on its degenerate cases and none is false; every supplier section, pinned
declaration and printed locator resolves; and the thirteen files of OAI26lib that round 1 could not
read were read this time, with every declaration the README cites from them found in the form the
README gives. One finding (P2) is new: the compactness of norm profiles, the result Layer 4 exists
for, has no statement in `Suggested.lean` although its form for the classes of §4.4 is statable at
the pins. One small correction and two format notes, none blocking.

## Round 1: repairs verified

| round 1 remark | state at this head | witness |
|---|---|---|
| pass a, F01 (P2): ultrafilters on a countable set that are not principal are countably incomplete, neither stated nor cited | repaired | Conventions, "Countably incomplete filters" (lines 92–98): "Every ultrafilter on a countable set that is not principal is countably incomplete (LengthSpacesAndPointedLimitsDictionary §1.7) …"; the contract for §1.7 ends "and the fact that every ultrafilter on a countable set that is not principal is countably incomplete" (line 1659); the Check "A new vector" of §5.3 now says "countably incomplete as every such ultrafilter is (Conventions; `n = id` tends to infinity along it)" (line 1109). The supplier has the sentence in its §1.7, paragraph on countably incomplete ultrafilters. Route recomputed: `U ≤ cofinite`, an injective `n : I → ℕ` is `Tendsto n cofinite cofinite`, and `Nat.cofinite_eq_atTop`. |
| pass b, F01 (P2): §6.2(b) false at `r = 0` | repaired | §6.2(b) (line 1263): "If `U` is countably incomplete, the converse holds for every real `r > 0`", with the route's last clause "that class is nonzero because `r > 0`" and the negative-control Check "The converse needs `r > 0`" (line 1292). Recomputed on the refuting instance `K_i = ℚ_p`, hyperfilter, `r = 0`: now outside the hypothesis. For `r = p^(1/2)`: `p^ℤ` misses `(r − ε, r + ε)` for small `ε`, hypothesis false, and `p^(1/2) ∉ p^ℤ`, agreeing with (d). |
| pass a C01, pass b C01 (end goal, consumers) | repaired | Summary, first paragraph; "Downstream consumers" has the line for PressureLawsAndTaggedPackets and Layer 4, and says the three parts are "named below as they are planned". |
| pass a C02, pass b N02 (Layer 4 not stated, docstring said all headlines statable) | repaired as worded; see S01 | Module docstring, "Not stated: the compactness of sets of norm profiles (README §4.3) …"; Conventions, "Formal statements". The reason given there is the subject of S01. |
| pass a C03 (filed §1(c), last sentence) | repaired | §1.3, second bullet (lines 236–238): "So `∏_F E_i` is also the quotient of the group of families bounded on a member of `F` by those whose norms tend to `0` along `F` …". |
| pass a C04, pass b C02 (comparisons of the filed Checks) | repaired | §3.6 Check "The finite part coarsens properly" (ArcTopologyAndDescent §3.6); §5.3 Check "Parameters: relative commutants" (CStarClassification §5.1); §6.3 first Check (DefectOfValuedFields §9.2, LocallyAnalyticDistributions §0.3). Each recomputed (table below) and each cited section opened. |
| pass b C03 (FHS10 attribution in a docstring) | repaired | Docstring of `exists_forall_limsup_le_zero`: "for ultrafilters on `ℕ` that are not principal"; FHS10 line 527 has the nonprincipal hypothesis. |
| pass a N02, pass b C04 (unlisted needs) | repaired, two left (N02 below) | `*Needs:*` of §§1.4, 1.5, 3.1–3.4, 3.6, 5.3, 6.1, 6.2, 6.4, 6.5. |
| pass b C05 (decreasing radii give completeness) | repaired | §5.4, second bullet (lines 1135–1138). Recomputed: for `d(u_n, u_m) < 2^(−N)`, `n, m ≥ N`, the balls `B̄(u_N, 2^(−N))` have `d(u_N, u_M) ≤ 2^(−N)` for `N ≤ M` and radii strictly decreasing. |
| pass a N01, pass b N01 (name shared with Mathlib) | repaired by a sentence | §1.1 (lines 166–168) and the docstring of `nullAddSubgroup`. |
| pass a N03 (`Filter.limsup_le_limsup`) | repaired | `*Needs:*` of §1.1 and the Mathlib contract. |

New text checked for new errors: the Conventions sentence and its route, the three new Checks, the
new bullet of §5.4, the Summary's first paragraph, the heading "How to read the build" and the
changed docstrings. None found.

## C01 — The Conventions define a valued field as a field with an absolute value "of rank one", which leaves out the trivially valued fields that §§3.4, 6.2(d) and 6.3(b) treat.

The bullet "Valued fields" (lines 111–113) reads "a normed field whose norm is ultrametric …, that
is, a field with a nonarchimedean absolute value of rank one". The first half admits the trivial
norm, whose value group `{1}` has rank zero; the second does not. The roadmap means the first: §3.4
has "trivially normed fields … give a trivially normed field", §6.2(d) has the case `ρ = 1`, the
Summary says "every valued field, trivially valued or not", and
`exists_isometry_sphericallyComplete_isAlgClosed` takes any `NormedField` with `IsUltrametricDist`.
The filed conventions (board issue 40681) say "real values, rank at most one". Write "of rank at
most one".

## N01 — Two declared names, `isClosed_nullAddSubgroup` and `isClosed_nullIdeal`, do not occur in the README.

§1.1 and §2.1 say that the null families are closed and name Tau Ceti's theorem; a reader matching
the Lean file to the README finds no mention of the two instances. One clause in each section would
name them.

## N02 — §3.2 and §3.5 use the ring structure of §2.1, which their `*Needs:*` lines do not list.

§3.2 states an isometric ring isomorphism `∏_U ℝ ≅ ℝ` and the passage of `NormMulClass`; §3.5 says
the bijection with germs computes "products for rings". Neither line lists §2.1, and neither
reaches it through the sections it lists (§§1.5, 3.1; §§1.3, 3.1). No cycle arises.

## Record of the pass

### Declarations of `Suggested.lean` (16 named declarations and one proved `example`)

| declaration | README section | binders and instances that matter | instances computed | result |
|---|---|---|---|---|
| `nullAddSubgroup` (def, real body) | §1.1 | `E i` normed, `F` any filter | `F = ⊥`: every family; `F = ⊤`, `ι = ℕ`: `Tendsto` to `0` along `⊤` forces `‖x i‖ = 0` at every `i`, so only `0`; cofinite: `c₀` | the intended object |
| `isClosed_nullAddSubgroup` (instance, proved) | §1.1 | explicit `E`, `F` | by `lp.isClosed_setOf_tendsto_norm`, stated at the pin for every filter | sound |
| `norm_mk_nullAddSubgroup` | §1.2 | `F` any filter | cofinite, `(2, 1, 1, …)`: left `inf = 1` (shift by `(−1, 0, …)`), right `1`; `(1, 0, 1, 0, …)`: `1 = 1`, liminf would give `0`; `F = ⊥`: left `0`, right `sInf ℝ = 0`; `ι` empty: both `0` | true |
| `completeSpace_of_eventually_completeSpace` | §1.4 | `∀ᶠ i in F` | `pure 0`, `E 0 = ℚ`: hypothesis false and quotient `ℚ`; cofinite, `ℚ`: hypothesis false, quotient complete (sufficient only) ; `⊥`: zero group | true |
| `nullIdeal` (def, real body) | §2.1 | non-unital normed rings | carrier as above; left and right absorption by `‖(ab) i‖ ≤ ‖a‖‖b i‖` | the intended object |
| `isClosed_nullIdeal` (instance, proved) | §2.1 | | | sound |
| `inftyRingOfMemℓp` (abbrev, real body) | §2.1 | `h1` in the type | zero rings: `‖1‖ = 0`, `h1` holds; `ℝ` with `(n+1)\|·\|`: `‖1_n‖ = n + 1`, `h1` fails, and the README Check shows there is no unit | the intended object |
| `example` (`rfl`) | §2.1 | `NormOneClass` at every index | compares with `lp.inftyRing`, whose body at the pin is the same subring with `one_memℓp_infty` | kept; tests a kept definition |
| `isUnit_mk_nullIdeal_iff` | §2.6 | `h1`; complete and `‖1‖ ≤ 1` for `F`-most `i` | one point, zero ring: both sides true, `C = 0`; `ℝ[t]` with sup norm on `[0, 1]`, `x = 1 − t/2`: left true (`‖x b_n − 1‖ = 2^(−n)`, `‖b_n‖ = 2 − 2^(1−n)`), right false, completeness hypothesis false; `F = ⊥`: both true; bound `‖(x_i b_i)⁻¹‖ ≤ ‖1‖ − 1 + 2 ≤ 2` | true |
| `nontrivial_normMulClass_isUnit_ultraproduct` | §3.4 | division rings at every index, `U` an ultrafilter | `‖[1]‖ = lim 1 = 1`; for `[x] ≠ 0`, `‖x_i⁻¹‖ = ‖x_i‖⁻¹ < 2/‖[x]‖` on a member; cofinite filter excluded by the type (`(1,0,…)·(0,1,…) = 0` there) | true |
| `exists_forall_limsup_le_zero` | §5.3 | `hF`, `hbdd`, `hequi`, `C : ℝ` | `F = ⊥`: all limsups `0`, `hfin` forces `C ≥ 0` when `d ≥ 1`, `x = 0` serves; `d = 0`: `limsup ≤ ε` for all `ε` gives `≤ 0`; `C < 0`, `d ≥ 1`, `F` proper: `hfin` false; `pure 0`, `ℚ`, `\|x − q_m\| ≤ 2^(−m)`: `hF` false, and no rational solves all | true; `C ≥ 0` of the README is implied |
| `exists_forall_dist_le_of_dist_le` | §5.5(a) | `hF` | `n = m` gives `0 ≤ r n`; `ξ_k` solves the first `k + 1` conditions with `‖ξ_k‖ ≤ ‖ξ_0‖ + r_0`; `F = ⊥`: one point | true |
| `sphericallyCompleteSpace_of_countablyIncomplete` | §5.5(a) | `hF` | the class at the pin asks `0 ≤ r n` and an antitone sequence of balls, so `c m ∈ B̄(c n, r n)` for `n ≤ m` | true |
| `exists_isRoot_ultraproduct` | §6.1 | fields at every index, `IsAlgClosed` for `U`-most `i` | `p = 0`: degree `⊥ ≠ 0`, every point a root; nonzero constant: degree `0`, excluded; non-monic: leading coefficient a unit, the quotient being a field; root bound `1 + max_k \|a_k,i\|` | true |
| `ultraproduct_isField_sphericallyComplete` | §6.3(a) | `hU`; three conditions for `U`-most `i` | `ℂ` (not ultrametric): hypothesis false and the ultrapower `ℂ` is not ultrametric; trivial norm on an algebraic closure of `𝔽_p`: hypothesis false, norms `{0, 1}`; `ℂ_p`, principal `U`: `hU` false, ultrapower `ℂ_p` | true |
| `exists_isometry_sphericallyComplete_isAlgClosed` | §6.3(b) | `L M : Type u` | trivially valued `L`: through `L(t)`, `‖t‖ = 1/2`; `L(t)`, the ultrapower over `ℕ`, its algebraic closure and the second ultrapower stay in `Type u` | true |
| `exists_isPBasis_ultraproduct` | §6.5(c) | `Fact p.Prime`, `ExpChar (K i) p`, `hx`, `ha`, `hlow` at every index | `r = 0`: perfect factors, `ha` reads `‖y‖ ≤ a‖y‖`; `x_i = t^(1+ip)` in `𝔽_p((t))`: `hlow` false and `[x] = 0`; `𝔽_p(t, s)`: `ha` false for every `a`; `‖c_e,i‖^p ≤ a‖y_i‖c^(−r(p−1))` | true |

The elaborated types recorded for the sixteen declarations were compared with the README
statements: no binder is lost and each is at the README's generality for normed factors. No
`set_option`, no `lemma`, no sorry'd data, no placeholder; padding probe: none found.

### Adversarial pass on the README (33 sections and the Conventions)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, countable incompleteness | `⊥`; `𝓟 S`; cofinite on `ℕ`; a general filter with members `A_m` of empty intersection | `n(i) = min{m : i ∉ A_0 ∩ … ∩ A_m}` has `{n > m} ⊇ A_0 ∩ … ∩ A_m`; on `𝓟 S` the value at a point of `S` bounds `n` | the two forms agree for every filter | none |
| Conventions, `ℚ` not spherically complete | `q_n` truncations of `√2` | `q_(n+1) − q_n ∈ {0, 2^(−n−1)}`, so the balls decrease; common real point `√2` only | holds | none |
| Conventions, valued fields | trivial norm | value group `{1}`, rank `0` | "rank one" too narrow | C01 |
| §1.1 seminorm and API | `F ≤ G`; `(1/(i+1))`; `⊥` | `p_F ≤ p_G`; `0` cofinite, `1` at `pure 0`; all null | holds | none |
| §1.2 | `(2, 1, 1, …)`; `ℝ²` with `\|a\|` | sup `2`, class norm `1`; class depends on first coordinates | holds | none |
| §1.3 | restriction to `S ∈ F`; `F ≤ G` | `comap` keeps properness, ultrafilters and `n → ∞`; map `∏_G → ∏_F` of norm `≤ 1` | holds | none |
| §1.4 route and Check | `ℓ∞(ℚ)/c₀(ℚ)`, `x_i = x^i_i` | `‖x^n_i − x^i_i‖ < 2^(1−n)` for `i ≥ n`; `‖x^i_i‖ ≤ ‖x^0‖_∞ + 2` | holds | none |
| §1.5 | `(i+1)y`; constants `i`; `(1 − 1/(i+2))h` | classes `[(1/(i+1))] = 0`, images `1 ≠ 0`; unbounded; differences `< 1`, images at distance `1` | all three Checks true | none |
| §1.6 | `I = {0, 1}`, `(3, 4)`; `(1/(n+1))` | `4`, `3`, `4`; `1` in `ℓ∞`, `0` in `ℓ∞/c₀` | holds | none |
| §2.1 | `c_n\|·\|`, `c_n ∈ {1, 2}`; `(n+1)\|·\|`; uniform constant `C = 0` with unital rings | `c\|xy\| ≤ c²\|x\|\|y\|`; `‖1‖`: `2` cofinite, `1` on the evens; products `→ 0`; `‖x‖ = ‖x·1‖ ≤ 0`, zero ring | holds | none |
| §2.2 | `a[x] + b[y]` in `ℓ∞/c₀` | `max(\|a\|, \|b\|)` | holds | none |
| §2.3 | zero groups, `C_i = −1`; `ℤ` with `(n+1)\|m\|`; `≥` along a filter that is not ultra | `0 ≰ −1`; `‖T‖ = 0 < 1`; `S = {‖T_i‖ > L − ε}` is frequent, `‖c‖⁻¹ ≤ ‖x_i‖ < 1` on `S`, so `‖[x]‖ ≥ ‖c‖⁻¹` and `‖T[x]‖ ≥ (L − 2ε)‖[x]‖` | holds along every proper filter | none |
| §2.4 | `[((−1)^n)]` against `Δ(x)` | `max(\|1 − x\|, \|1 + x\|) = 1 + \|x\|` | holds | none |
| §2.5 | disjoint supports `x, y` | `xy = 0`, norms `1`; `2 ≠ 4`; `‖x^n‖ = 1` | holds | none |
| §2.6 Checks | `ℝ[t]`; `ℤ × ℝ`; zero ring; `2\|·\|` on the odds | as in the table above; `(2,1)(1,1) − (1,1) = (1,0)`, norm `0` | holds | none |
| §3.1–3.2 | `ℚ`, `√2`; `\|y − √2\|` | principal: limits rational; otherwise `‖[y]‖ = √2`; positive on factors, `0` on the class | holds | none |
| §3.3 | orthonormal `(e_n)` | `⟨e_n, h⟩ → 0` | holds | none |
| §3.4 | `∏_U ℚ_p`; `\|·\|_p^(i+1)`; characteristic | for `p > M`, `\|x_p\| ≤ 1/p` or `= 1`; `‖[p]‖ = lim p^(−i−1) = 0`; `(n·1)^(p−1) = 1` | holds | none |
| §3.5–3.6 | `pure 3`, `(i)_i`; `ℂ_p`, `b = [(p^i)]` | norm `3`; `v(p^i) = i > n` for `i > n`, `\|1/p\| = p > 1` | holds | none |
| §3.7 | `ℚ`; Hilbert `H`; non-proper `E` | `≅ ℝ`; `1 + ‖h‖²`; an `ε`-separated sequence `(a_(n(i)))` is within `ε/2` of no constant | holds | none |
| §4.1 | `ℤ_p`, `2a_1 + 1`; `2\|·\|` on `ℝ`; `𝔽₂[t]` | `1 ≤ 3`; `2 > b(1) = 1`; ratios `2^(n²−n)` | holds | none |
| §4.2–4.4 | `a_1 = (−1)^n`; alternating `(a_1, a_2)`; `𝒞 = ∅`; route of §4.3 | `2` cofinite, `0` on the odds; `(1, 1, 0)` cofinite, `(1, 0)` or `(0, 1)` along `U`; `∅` closed; the profile of the ultraproduct indexed by `π(𝒞)` along `𝒱` is `lim_𝒱 id = p` | holds | S01 (statement absent from the Lean file) |
| §5.1 | `pure i₀`, `{k ≥ m}`; route | no common point; `k(i) ≥ m` where `n(i) ≥ m` and `P_m(i) ≠ ∅` | holds | none |
| §5.2 | `ℚ ⊂ ℝ` | onto along cofinite (`\|x_i − y_i\| < 1/(i+1)`), not along `pure 0` | holds | none |
| §5.3, statement and second API bullet | route; sequences of variables | `P_k(i) ∋ x^k_i` for `F`-most `i`; `‖η_j‖ ≤ C + 2ε_k` for all `k`; with `X_i = E_i^ℕ` the norm conditions hold at every index and for every variable, so one member of `F` bounds all coordinates | holds | none |
| §5.3 Checks | `q_k`; `M_2(ℂ)`, `B = A` | `0 ≤ q_k − q_m < 2^(−m)`; commutant `ℂ·1`, `ξ = 1` of norm `1` | holds | none |
| §5.4 | ultrametric, `s_n = min_(j≤n) r_j` | `d(c_n, c_m) ≤ max(d(c_j, c_n), d(c_j, c_m)) ≤ r_j` for `j ≤ n ≤ m`; `c_N` is common when `s` is constant from `N` on | three conditions agree | none |
| §5.5(b) | `U` countably complete | if the inclusions failed at `U`-most `i` for one `n`, the points `y_i` give `[y]` in the ball `n + 1` and, by attainment, outside the ball `n` | holds | none |
| §6.1 | monic of degree `d ≥ 1` | `\|z_i\| < 1 + max_k \|a_k,i\|` | holds | none |
| §6.2 | (b) at `r = 0` and `r = p^(1/2)`; (d) `ρ = 1`; `\|·\|_p^(1/(i+1))` | excluded; hypothesis false; `{1}`; `p^(ℤ/(i+1))` meets every interval for large `i` | holds | none |
| §6.3 | `ℂ_p`; trivial norm; route of (b) | `p^ℚ` against `ℝ_{>0}`; `{1}`; the spectral norm is applied over the complete ultrapower, as its hypotheses at the pin ask | holds | none |
| §6.4 | `ℚ`, `ξ = √2` | `‖ξ² − 2‖ = 0`, `\|a² − 2\| > 0` | approximate, as stated | none |
| §6.5 | `t^(1+ip)`; `𝔽_p(t, s)`; (a) | norms in the cosets `2^(−e)·2^(pℤ)`; coordinate `1` at `s` with `‖y‖ → 0`; `‖λ_e(y)x^e‖ ≤ ‖y‖` for all `e` and the ultrametric inequality give `‖y‖ = max` | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of the open pull request that adds it | yes | the three forms of countable incompleteness for an ultrafilter; every ultrafilter on a countable set that is not principal is countably incomplete |
| Conventions | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-basis: the p-monomials form a `k^p`-basis |
| §3.6 (Check) | ArcTopologyAndDescent §3.6 | yes, on main | yes | its Check on the ultraproduct of `O_(C_p)`: `v(b) > n v(a) > 0` on the cofinite set `i > n` |
| §3.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | ultralimit as the metric quotient of the families bounded for almost all indices; representatives bounded at every index; the diagonal onto for proper spaces, and only for them along a countably incomplete ultrafilter |
| §5.3 (Check) | CStarClassification §5.1 | yes, on main | yes | `A_ω` along a free ultrafilter on `ℕ` with the ultralimit norm, relative commutants |
| §5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | an ultrafilter that is not countably incomplete is a `CountableInterFilter` |
| §6.3 (Check) | DefectOfValuedFields §9.2 | yes, on main | yes | its Checks: `ℂ_p` algebraically closed of characteristic `0` and height one |
| §6.3 (Check) | LocallyAnalyticDistributions §0.3 | yes, on main | yes | "for K = C_p … although K is not spherically complete" |
| §6.5 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | as above, and finiteness exactly when `[k : k^p]` is finite |
| §6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-basis: the valuation of an element is the minimum over its nonzero monomial summands |

### Checks run

Dependency check:

```text
depcheck: 66 roadmaps, 239 edges, 0 problem(s)
```

Sections check (the pull-request number of its first line written out in words):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (pull request 6314 at 53b7c0e)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The pull request changes only the package folder; the package adds
nothing to a supplier and declares no gap.

## Verified sound

- Filed text: 10 sections compared; departures: none
- The ten sections are §§1–10 of board issue 40681, with its conventions, neighbours and "not in
  this roadmap" paragraphs. Where the package states along a proper or countably incomplete filter
  what the filed text states along an ultrafilter (filed §2(d), §4(c), §7(a), §8(b), §8(e)), or for
  families what it states for one field (filed §9(c)), the filed statement is the case `F = U` or
  the constant family and was counted as carried. Filed §8(d)(ii) and (iii) are carried as the
  Tau Ceti theorems the contract names; filed §6(a) as the citation of
  LengthSpacesAndPointedLimitsDictionary §1.7 with the route.
- 17 declarations of `Suggested.lean` read (3 definitions, 2 instances, 1 proved example, 11
  theorems); 33 README sections and the Conventions read, every line; 76 Check bullets read, those
  of the table above recomputed.
- Headline theorems of the Summary: norm formula and completeness (§§1.2, 1.4), units, division
  rings and algebraic closedness (§§2.6, 3.4, 6.1), saturation, centre-nested and spherical
  completeness (§§5.3, 5.5), valued fields (§6.3(a), (b)); each is stated, none through a stand-in.
  The p-basis transfer (§6.5(c)) is stated as well. Layer 4: S01.
- 26 printed locators opened in the texts: HEI80 9 (p. 73; Proposition 1.5 and Definition 2.1,
  p. 74; the norm formula, the trivial ultrafilter, Definition 2.2 and the norm of an ultraproduct
  of operators, p. 75, the page number read from the running head; Proposition 3.1(i), (ii),
  Proposition 3.2 and Theorem 3.3, p. 76), DAW07 1, GLG22 6 (the proof of Proposition 6.2 starts on
  p. 11 and its ultraproduct of the spaces `ℓ_2^(n_i)` is on p. 12, as cited), MIH26 3, HL22 4,
  FHS10 3.
- OAI26lib: all fourteen files the README names were read at commit 25d68c0, and the declarations
  cited from them exist with the forms the README gives, among them `Represents.isUnit_iff` for
  ultrametric commutative normed rings with summable geometric series (Ultraproduct/Map.lean, line
  162), `SphericallyComplete` defined by strictly decreasing radii with its `CompleteSpace`
  instance and `exists_dist_le` (SphericalCompleteness.lean, lines 30–51),
  `sphericallyComplete_of_tendsto` and the two instances (Ultraproduct/Completeness.lean, lines
  126–134), `exists_diagonal` for any filter (line 59), `allRadii_of_isAlgClosed` for `U ≤ atTop`
  on `ℕ` (Ultraproduct/AlgebraicClosure.lean, line 99), `exists_sphericallyComplete_isAlgClosed`
  through the completion, its algebraic closure and `Ultrafilter.of atTop` (FieldExtensions.lean,
  line 78), `exists_metricUltrapower`, `HasNormApproximation` (Saturation/Ultrapower.lean, lines
  130, 160), `IsMetricUltrapower.pBasis` and `HasNormApproximation.monomialBound`
  (Saturation/PBasis.lean, lines 87, 37), `IsPIndependent.coeff_bound` (Frobenius/Completion.lean,
  line 160), `Saturation` (Saturation/Diagonal.lean, line 37), `compact`, `realize_filter`,
  `ModelCompact` and `lamp`.
- Pinned libraries: the library names in code font in the README (about 170) were searched at
  the pins by their last component and all resolve (`exists_injective_nat` as the exported `Countable.exists_injective_nat`,
  `Filter.eventually_lt_of_limsup_lt` as the dual of its liminf form). Opened and compared with
  what the README says of them: `TauCeti.SphericallyCompleteSpace` (antitone sequences of closed
  balls with `0 ≤ r n`, on a pseudometric space), `…nonempty_iInter_closedBall_of_dist_le_max`
  (nonempty index, ultrametric), `Isometry.sphericallyCompleteSpace_iff`, `TauCeti.IsPBasis`
  (p-independent and spanning over the Frobenius range), `TauCeti.pMonomial`, `lp.inftyRing` and
  `one_memℓp_infty` (under `NormOneClass`), `Memℓp.infty_mul`, the operator norm of continuous
  linear maps (over `NontriviallyNormedField` only), `ArchimedeanClass.FiniteElement` and
  `stdPart`, `PadicComplex.isAlgClosed`, `IsCompact.ultrafilter_le_nhds`. No target of the roadmap
  is proved at the pins.
- 10 supplier citations on `*Needs:*` lines and in the Conventions resolved (table above); of the
  citations of "Scope and ownership", SaturationAndQuantifierElimination §0.4,
  MeasurableCardinalsAndUltrapowers §1.1, CStarAlgebras §5.4, SchattenClassesAndSchurMultipliers
  §6.4, VonNeumannAlgebras Layer 12 and §13.2, ContinuousRankLatticesAndFiltrations §§11.4–11.5,
  ContinuousRankLatticesAndFiltrationsPartII §6.2, PadicFunctionalAnalysis §1.3,
  LocallyAnalyticDistributions §0.2, EnhancedDerivedSheaves §E1.7, BanachSpaceTheory §1.3 and
  MotivesAndAlgebraicCyclesPartII §0.4 exist under the cited ids, and the last five were opened and
  say what the README reports.
- Ownership: the overlap lists name no second owner; no roadmap on main and none of the 68 open
  pull requests given states reduced products or ultraproducts of seminormed groups normed by
  limsup, or declares one of the Lean names.
- Policy: no pull-request number, process narrative, machine path, `lemma`, `set_option` or gap in
  the README or the Lean file.

## Not verifiable

- BBHU08 (Proposition 5.3, Theorems 5.4 and 5.8, Definition 7.5, Proposition 7.6): paywalled and
  recorded as uncertified; cited by number only, for comparisons.
- The journal versions of DAW07 and HL22: the arXiv versions were read; the journal data are those
  of the manifest.
- The end goals of the Summary: ResolutionInPositiveCharacteristic and
  DivisorClassesOnSurfacesOverFiniteFields are board packages that have no README at this head, so
  the sentence was compared with the filed text only, which it matches.
- Elaboration: this pass runs no Lean; the elaborated types recorded with the package were read,
  and the signature offered in S01 was not elaborated.

## Questions for the author

- A. Robert, *A Course in p-adic Analysis* (Springer, 2000), Chapter 3, builds, as I recall it, a
  spherically complete algebraically closed extension of `ℂ_p` with value group `ℝ_{>0}` as an
  ultraproduct; I did not open it. If so it is a printed source for §§5.5, 6.1 and 6.3, which say
  that none of the References states them. Would the author check it?

## Source issues

- **Misprint** in GLG22 at Fact 2.1(a), proof, p. 3: the source says that at the indices outside the first set of the sequence the point is taken arbitrarily in the larger space; it should be taken in the dense subset; affects nothing.
- **Error** in GLG22 at Fact 2.1(b), proof, p. 3: the source says completeness passes to the image of a uniformly continuous surjection; it should lift a controlled Cauchy sequence to representatives, since `arctan` maps `ℝ` 1-Lipschitz onto an incomplete interval; affects the proof.
- **Gap** in GLG22 at Fact 2.1(c), p. 3: the source says an ultraproduct of normed spaces along any ultrafilter that is not principal is a Banach space, the bounded product being complete; it should assume complete factors or a countably incomplete ultrafilter; affects a stated result.

Source independence: 18 passages compared with 7 sources (HEI80 4, DAW07 1, GLG22 3, MIH26 1, HL22 1, FHS10 2, OAI26lib 6 docstrings in 5 files), none shared; largest share OAI26lib, 23 of 86 source mentions; contents compared with the fourteen files of OAI26lib and with the sections of HEI80: independent (Ultraproduct/Basic.lean feeds §§1.3, 2.1, 2.5, 3.1, 3.2, 3.4, 6.2; Map.lean §§2.3, 2.4, 2.6; Completeness.lean §§1.4, 5.1, 5.5).

Research link: Layers 1–3 extend the Banach-space ultraproduct of Heinrich (1980) and Daws (2008) to seminormed rings along filters; §5.3 is the norm-condition form of the countable saturation of Farah–Hart–Sherman (arXiv 2013); §§3.6 and 6.2 meet the metric valued fields of Hils–Ludwig (2026). Rests on those sources, read at the README's locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…", the OpenAI mathematics collection) meets the published-mathematics test for the headlines no printed source states (units, spherical completeness, algebraic closedness, extensions, profile compactness, p-basis transfer); all fourteen cited files read. Field: mathematics. Central notions refereed: Heinrich, J. reine angew. Math. 313 (1980), read in the GDZ scan. No author match. Rests on Mathlib's `lp`.

## For the human reviewers

- **Licence.** OAI26lib (`openai/math`, commit 25d68c0) is recorded in `sources.toml` with `licence_class = "author-page"`; the References call it Apache-2.0 and the filed text says the licence's copyright placeholder is unfilled.
- **Licence.** `exists_isometry_sphericallyComplete_isAlgClosed` resembles in name OAI26lib's `exists_sphericallyComplete_isAlgClosed` (Analysis/Nonarchimedean/FieldExtensions.lean, line 78); binders, classes and the form of the embedding differ. No other declaration agrees in name with the fourteen files.
- **Not tested.** BBHU08 is cited by statement number without its text (paywalled, uncertified); the venues of DAW07 and HL22 were read from the manifest, not from the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c47af51027f215b44b2cb444074b931832e8790", "job": "RT-MetricUltraproductsOfNormedRings~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
