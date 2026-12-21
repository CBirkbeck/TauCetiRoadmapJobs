<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41345#issuecomment-7914803578 -->
Review (claude) of 8ec8885

Verdict: needs_changes

**Source independence:** 14 passages compared with 7 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10 and five files of OAI26lib), none shared; largest share HEI80, 15 of 46 source mentions before References; contents compared with HEI80: independent.

**Research link:** Heinrich (1980) and Daws (2008) place the quotient constructions in Banach space and Banach algebra theory; Farah–Hart–Sherman (2014) place saturation in the model theory of operator algebras; Hils–Ludwig (2026) relate metric ultraproducts of valued fields to an approximate AKE principle. This rests on the sources opened and on the README's scope section.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed formal antecedents for metric valued ultraproducts, spherical completeness and p-bases. The subject is mathematics; HEI80, DAW07, FHS10 and HL22 provide the verified research setting. Native bounded products, quotient rings and p-bases give direct contact with the pinned libraries.

1. **F01** (P2) The algebra clause of §2.2 and all of Layer 4 take the scalars `k` to be a normed field, where the filed text takes a seminormed commutative ring with `‖1‖ ≤ 1`.

   An implementer who follows the README builds norm profiles, and the compactness theorem of §4.3, only for algebras over a normed field, and so loses every normed ring that is not one. The filed text (Notation and conventions, board issue 40681) fixes `k` as "a seminormed commutative ring of scalars with `‖1‖ ≤ 1`, for instance ℤ with the absolute value or a normed field", and its §2(b) and §5 are stated for that `k`. The README has "Over a normed field `k` … seminormed `k`-algebras `A_i` (`NormedAlgebra k A_i`)" in §2.2 (line 398) and "Throughout this layer a normed field `k`" at the head of Layer 4 (line 774), with `NormedAlgebra k A` in §4.1 (line 780); Mathlib's `NormedAlgebra` requires `[NormedField 𝕜]` (`Mathlib/Analysis/Normed/Module/Basic.lean`). The instance lost: with `k = ℤ` every seminormed ring with `‖1‖ ≤ 1` is a structure of the filed §5, since `‖n·a‖ ≤ |n|‖a‖`; for `A = ℤ_p` the word `2·a_1 + 1` at `a_1 = p` has value `2p + 1` of norm `1 ≤ b = 2·1 + 1 = 3`. But `ℤ_p` contains no field, so it is a `k`-algebra for no normed field `k` and is not a structure of §4.1. Nothing in the routes of §§4.1–4.4 uses that `k` is a field: the bound uses `‖c·1‖ ≤ ‖c‖`, and the induced operators are `k`-linear by §2.3.

   The smallest change: in §2.2 state the algebra clause for a seminormed commutative ring `k` with `‖1‖ ≤ 1` acting with `‖c·a‖ ≤ ‖c‖‖a‖` (Mathlib `Algebra k A` with `IsBoundedSMul k A`), keeping the normed-field case with `NormedAlgebra` as the case in which Mathlib bundles the two; and open Layer 4 with that `k`. The sentence of §4.1 on operator norms over a nontrivially normed field stays as it is. With this the instance `k = ℤ`, `A = ℤ_p` is a structure and its profile lies in `P`.

2. **F02** (P2) The filed statement that exact norms pass to every ultraproduct, and with them "every positive real is a norm", is not in the README.

   A reader who needs every positive real to be a norm of an ultraproduct along an ultrafilter that is not countably incomplete finds no statement to cite. The filed text, §4(d) (board issue 40681), ends: every `r = lim_U r_i` with `r_i` a norm of `E_i` and `(r_i)` bounded is a norm of `∏_U E_i`, so "every positive real is a norm" passes. The README treats values only in §6.2: (a) is the necessary condition, (b) and (c) assume `U` countably incomplete, (d) is the group `ρ^ℤ`; §§3.1 and 3.4 do not state it. On the instance `K_i = ℝ` along a principal ultrafilter, the ultraproduct is `ℝ` and every positive real is a norm, which the filed statement gives (`x_i = r`) and none of §6.2(b)–(d) does, since a principal ultrafilter is countably complete. The formal development has this statement too (OAI26lib, `Analysis/Nonarchimedean/Ultraproduct/Basic.lean`, `exists_norm_eq` and the instance of `AllRadii`; OAI26lib lines 383–388).

   The smallest change: add to the API of §3.1, for seminormed groups, "if `r_i = ‖y_i‖` with `y_i ∈ E_i` for `U`-most `i` and `(r_i)` is bounded on a member of `U`, then `lim_U r_i = ‖[y]‖`; so if every positive real is a norm of `E_i` for `U`-most `i`, the same holds in `∏_U E_i`, for every `U`", and name it in §6.2 beside (a). On the instance above it gives `r = ‖[(r)]‖`.

3. **F03** (P2) The filed record of what the formal development proves, and where, is not carried, and ten sections state their theorems with no source locator at all.

   The README's reader cannot tell which statements a printed source has, which none has, and which the formal development proves; and the maintainers' ground for the scope is exactly that the development carries the headline targets. The filed text gives each of its ten sections a Source line that says where no source opened states a clause and names the file and lines of the development's form of it ("What the statuses mean", board issue 40681). In the README, §§2.6, 3.3, 4.1–4.4, 6.1, 6.3, 6.4 and 6.5 contain no source locator, and the key `OAI26lib` occurs nowhere before References, where one paragraph names eight files "for provenance" without saying what each proves; it omits `Analysis/Nonarchimedean/FieldExtensions.lean`, `PotentArc.lean`, `RingTheory/Frobenius/Completion.lean`, `NumberTheory/RankCircuits/Virtual/Profiles.lean` and `Spectrum/Model.lean`, which the filed text cites for §§5, 9 and 10. The manifest, by contrast, records `OAI26lib` as cited for 2.6, 3.4, 4.1–4.4, 5.4, 6.1 and 6.5. I opened five of the files at the recorded commit and the filed locators hold: `Ultraproduct/Map.lean` has the units equivalence (`isUnit`, `isUnit_iff`, `inverse`, file lines 147–176, for commutative rings with `‖1‖ ≤ 1`); `Virtual/Profiles.lean` has the limsup seminorm (line 32), the realisation along a filter (line 167) and the theorem `compact` (line 197), over a normed field; `Ultraproduct/AlgebraicClosure.lean` has `exists_root_boundedSubring` and `isAlgClosed` (lines 35–72) and `allRadii_of_isAlgClosed` (line 95); `Ultraproduct/Basic.lean` has the passage of `‖1‖ ≤ 1`, `‖1‖ = 1`, the ultrametric inequality, multiplicativity and normed fields (lines 361–426); `Saturation/PBasis.lean` has the p-basis statements for a complete field of characteristic `p` (from line 57).

   The smallest change: at each statement the filed text gives a Source line for, add its clause, in the roadmap's own words: that no printed source opened states it (the filed text lists these: §4(a) for the ultrametric inequality and power-multiplicativity, §4(c), §5(b)–(c), §7(a), §8(b)–(c), the conditions (i) and (i′) of §8(d), §9(a), §10), and the file and declaration of the development that proves a form of it, with the form (commutative rings with `‖1‖ ≤ 1` along ultrafilters; a normed field of scalars; an ultrafilter on `ℕ`). Citing by file and declaration name rather than by line keeps the locator stable. Then the manifest's `cited_for` and the README agree.

**Summary.** The one finding of the first round is repaired: the units theorem now carries the README's hypotheses and the zero-ring instance instantiates it. The file elaborates, both dependency checks are clean, the sampled locators hold and no statement was found false. Changes are still needed because the comparison with the filed text, made in full this round for the first time, shows three departures (P2): the scalars of the algebra statements and of the whole profile layer are narrowed from a seminormed commutative ring to a normed field; the filed statement that exact norms pass to every ultraproduct is absent; and the filed record of which statements the formal development proves, and where, is not carried, leaving ten sections without any source locator. There are two small corrections and one format note.

Source independence: 14 passages compared with 7 sources (HEI80, DAW07, GLG22, MIH26, HL22, FHS10 and five files of OAI26lib), none shared; largest share HEI80, 15 of 46 source mentions before References; contents compared with HEI80: independent.

Research link: Heinrich (1980) and Daws (2008) place the quotient constructions in Banach space and Banach algebra theory; Farah–Hart–Sherman (2014) place saturation in the model theory of operator algebras; Hils–Ludwig (2026) relate metric ultraproducts of valued fields to an approximate AKE principle. This rests on the sources opened and on the README's scope section.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed formal antecedents for metric valued ultraproducts, spherical completeness and p-bases. The subject is mathematics; HEI80, DAW07, FHS10 and HL22 provide the verified research setting. Native bounded products, quotient rings and p-bases give direct contact with the pinned libraries.

## The finding of the first round

**F01 (the units signature excluded zero-ring factors): repaired.** The declaration now reads, in `packages/MetricUltraproductsOfNormedRings/Suggested.lean`, `isUnit_mk_nullIdeal_iff {B} [∀ i, NormedRing (B i)] (h1 : Memℓp (1 : ∀ i, B i) ∞) {F} (hB : ∀ᶠ i in F, CompleteSpace (B i) ∧ ‖(1 : B i)‖ ≤ 1) (x : lp B ∞)`, with the monoid of the quotient taken from `TwoSidedIdeal.Quotient.ring` over the new `inftyRingOfMemℓp B h1`. I instantiated it on a copy of the file: one index, `B = fun _ ↦ PUnit`, `F = pure ()`, `x = 0`, with `h1` and `hB` proved and the right-hand side proved with `C = 0`; the term elaborates and `.mpr` gives the unit. The reduction sentences are corrected in the README's Conventions ("Seminormed factors reduce to normed ones through separation quotients (§1.6), and the hypotheses of the theorems on division rings and fields at `U`-most indices to hypotheses at every index through restriction to a member of `U` (§1.3)") and in the module docstring; neither now claims a reduction for the units theorem. The same pattern was looked for in the other unital declarations: they take `NormedDivisionRing` or `NormedField` factors, which carry `NormOneClass`, so none excludes a factor its README statement admits.

## C01 — Four filed clauses follow in one line from stated targets but are not written.

A reader comparing the README with the filed text (board issue 40681) does not find them: (i) §3(b), contractive homomorphisms of groups and modules from one seminormed `A`, norm preserving when `U`-most `f_i` are; §2.4 (line 466) states ring homomorphisms only, and asks that every `f_i` be of norm at most `1`. It is the composite of `Δ` with the induced map of §2.3: say so. (ii) §5(c), the class of structures with `‖1‖ = 1`; §4.4 (line 844) omits it, though §2.5 gives it along every filter. (iii) §8(e), "`∏_U E_i` is also the ultraproduct of the completions"; §5.2 stops at dense subgroups. (iv) §10(a), every extension isometrically isomorphic over `K` to a subfield of `K^U` containing `Δ(K)` specialises polynomial norms; §6.4(a) stops at the subfields. One sentence each would carry them.

## C02 — Comparisons the filed text makes are missing: the work of Ben Yaacov, Berenstein, Henson and Usvyatsov, and three roadmaps that use spherical completeness.

The filed text cites Ben Yaacov–Berenstein–Henson–Usvyatsov, *Model theory for metric structures* (2008), at six places (the diagonal, complete factors, Łoś's theorem, the compactness theorem, saturation, countable incompleteness); the README and the manifest do not mention it, the text not having been read. A published work may be cited by its locator and recorded as `uncertified`; as it stands the comparison of §4.3 with the compactness theorem of continuous logic, which the filed text makes, is lost. The filed text also names, as users of spherical completeness with which §8(d) compares definitions, PadicFunctionalAnalysis §1.3, LocallyAnalyticDistributions §0.2 and EnhancedDerivedSheaves; I found each on main (finite-dimensional spaces over a spherically complete field; the nonarchimedean Hahn–Banach theorem; finite freeness of saturated lattices over `TauCeti.SphericallyCompleteSpace`). The scope bullet on spherical completeness (line 1278) would name them in one clause. The filed citations of DefectOfValuedFields §9.2 and LocallyAnalyticDistributions §0.3 were found wrong at the design stage and are rightly not carried.

## N01 — The manifest lists sections that do not cite the work.

`FHS10` is recorded as cited for 3.3 and 6.4, and `HL22` for 6.3, where the README sections do not cite them (for 6.3 only a docstring of the Lean file does).

## Verified sound

**Checks run.**

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`lake env lean` on `packages/MetricUltraproductsOfNormedRings/Suggested.lean`, from the content checkout: 11 warnings `declaration uses sorry` (lines 78, 85, 150, 165, 180, 197, 207, 218, 229, 245, 257), nothing else. No `set_option`, no `lemma`, no sorry'd data; 275 lines; six imports, all modules at the pins.

**Padding probe, all eleven.** On three copies of the file each `sorry` was replaced by `first | (simp; done) | sorry`, then `rfl`, then `infer_instance`: each copy still gave 11 `sorry` warnings, so none of the eleven closes by one tactic. The proved `example` (`inftyRingOfMemℓp B one_memℓp_infty = lp.inftyRing` by `rfl`) tests the one new definition against Mathlib's and stays.

**Headline theorems.** From the Summary: the norm formula (`norm_mk_nullAddSubgroup`), completeness (`completeSpace_of_eventually_completeSpace`), units (`isUnit_mk_nullIdeal_iff`), division rings and fields (`nontrivial_normMulClass_isUnit_ultraproduct`), algebraic closedness (`exists_isRoot_ultraproduct`), saturation (`exists_forall_limsup_le_zero`), centre-nested and spherical completeness (`exists_forall_dist_le_of_dist_le`, `sphericallyCompleteSpace_of_countablyIncomplete`), valued fields (`ultraproduct_isField_sphericallyComplete`, `exists_isometry_sphericallyComplete_isAlgClosed`), and the p-basis transfer (`exists_isPBasis_ultraproduct`). All stated; the docstring says so. Every backticked name the README gives as its own (16) is declared.

**Signatures.** `#check @name` on a copy for the changed and the heaviest declarations (`inftyRingOfMemℓp`, `isUnit_mk_nullIdeal_iff`, `exists_forall_limsup_le_zero`, `exists_isPBasis_ultraproduct`, `nontrivial_normMulClass_isUnit_ultraproduct`): each elaborated type has the README's hypotheses; no binder is lost.

**Library names.** 166 backticked identifiers of the README were resolved against the pinned Mathlib and Tau Ceti by declaration; all exist. Opened this round: `Mathlib/Analysis/Normed/Lp/lpSpace.lean` (`PreLp.ring`, `one_memℓp_infty`, `lpInftySubring`, `lp.inftyRing`: the unital structure there needs `NormOneClass` at every index, so `inftyRingOfMemℓp` duplicates nothing); `Mathlib/Analysis/Normed/Module/Basic.lean` (`NormedAlgebra`, over a `NormedField`); `Mathlib/Order/LiminfLimsup.lean` (`Filter.eventually_lt_of_limsup_lt`, generated by `to_dual`; `limsup_top_eq_ciSup`, `le_limsup_of_frequently_le`, `limsup_const`, `limsup_max`); `Mathlib/Topology/Compactness/Compact.lean` (`IsCompact.ultrafilter_le_nhds`); `TauCeti/Topology/MetricSpace/SphericallyComplete.lean` (the class, for sequences with nonnegative radii; `of_properSpace`; `Isometry.sphericallyCompleteSpace_iff`; `nonempty_iInter_closedBall_of_dist_le_max`); `TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean` (`TwoSidedIdeal.Quotient.ring`). The only `inftyRing` of Tau Ceti is that of `Lp R ∞ μ`, another object.

**Sampled sources (15 targets).**

| target | locator opened | result |
|---|---|---|
| 2.1 | HEI80 Proposition 3.1(i), p. 76 (lines 193–206); DAW07 §1.1, pp. 2–3 (lines 93–97) | Banach algebras along ultrafilters; ultrapowers of a Banach algebra, commutative and unital cases. As attributed. |
| 2.2 | the same, and MIH26 Proposition 2.7(1), p. 10 (lines 317–333) | closed linear subspace of null families over a nonarchimedean field. The module statements are the README's own. |
| 2.6 | none in the README; OAI26lib `Ultraproduct/Map.lean`, `isUnit_iff` | the development's form is for commutative rings with `‖1‖ ≤ 1` (R03). |
| 3.1 | HEI80 Proposition 1.5, p. 74 (lines 124–128); norm formula, p. 75 (lines 153–158); MIH26 Proposition 2.7(2) | unique limit in a compact Hausdorff space; norm as the limit. Holds. |
| 3.2 | FHS10 Proposition 4.3, p. 9 (lines 398–405) | Łoś for ultrafilters on `ℕ`, as the README says. |
| 3.3 | none; Mathlib `InnerProductSpace.ofNorm` | own statement (R03). |
| 3.5 | MIH26 Corollary 2.8, pp. 10–11 (lines 344–357); HL22 Lemma 3.7(1), p. 12 (lines 570–572) | `ℵ₁`-complete ultrafilters: null families vanish on a member, norm attained. Holds. |
| 3.7 | GLG22 §2.1, p. 2 (lines 89–107); Fact 2.1(d)–(e), p. 3 (lines 118–121); LengthSpacesAndPointedLimitsDictionary §1.7 | holds; the "onto only for proper spaces" clause is the supplier's. |
| 4.2, 4.3 | none; OAI26lib `Virtual/Profiles.lean`, `realize_filter`, `compact` | own statements (R03). |
| 5.1 | GLG22, proof of Fact 2.1(a), p. 3 (lines 124–130); HEI80 p. 73 (lines 99–104) | the choice along a decreasing sequence with empty intersection. Holds. |
| 5.2 | GLG22 Fact 2.1(a), p. 3 (lines 113–115) | dense subsets, countably incomplete ultrafilter. Holds. |
| 6.1 | none; OAI26lib `Ultraproduct/AlgebraicClosure.lean`, `isAlgClosed` | own statement (R03). |
| 6.3 | HL22 Lemma 3.7(2), pp. 12–13 (lines 573–585), cited at 6.2(c) | dense value groups and countable incompleteness give all positive reals. Holds. |
| 6.4 | none | own statement (R03). |

Further locators opened: HEI80 Definition 2.1 (p. 74), Definition 2.2 and the operator norm (p. 75), Proposition 3.2 and Theorem 3.3 (p. 76); FHS10 §4.4 and Proposition 4.11 (p. 12); HL22 Theorem 3.6 (p. 12) and Proposition 3.10 (p. 13). All as cited. No locator was flagged unverified by the author.

**Adversarial pass** (changed passages, sampled targets, headlines, findings). For the text no repair touched, the rows of the first round's table carry computed values and were relied on for §§1.1–1.6, 2.3–2.5, 3.4, 3.6, 4.1, 4.4, 5.4, 6.2 and 6.5; the rows below were computed again.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `inftyRingOfMemℓp` (new) | `NormOneClass` factors; `PUnit`; `ℝ` with `2\|·\|`; `ℝ` with `(n+1)\|·\|` | equals `lp.inftyRing` by `rfl`; `‖1‖ = 0`, `h1` holds, ring is `0`; `‖1‖ = 2`, `h1` holds; `‖1_n‖ = n+1` unbounded, no `h1`, and `1 ∉ ℓ∞` | the identity is the family of identities; determined | none |
| 2.6 / `isUnit_mk_nullIdeal_iff` | zero ring at `pure ()`; `F = ⊥`; `x_n = 1/(n+1)` in `ℓ∞/c₀(ℝ)`; `ℝ[t]`, `x = 1 − t/2`; `ℤ × ℝ`, `(2, 1)` | true ↔ true (`C = 0`, elaborated); true ↔ true; false ↔ false (`\|x_n⁻¹\| = n+1`); `‖b_n‖ = 2 − 2^(1−n)`, `‖x b_n − 1‖ = 2^(−n)`: unit, but `1 − t/2` is no unit of `ℝ[t]`; `(2,1)(1,1) − 1 = (1,0)` of norm `0` | (b) needs complete normed factors, as stated; route bound `‖1‖ − 1 + 2 ≤ 2` | none |
| 2.6 new Check | `ℝ` with `\|·\|` (even `n`), `2\|·\|` (odd `n`), filter containing the evens | `‖1_n‖ ≤ 1` on the evens, `sup ‖1_n‖ = 2`; `x = 1` has `\|x_n⁻¹\| = 1` there | true | none |
| 2.1 | norms `c_n\|·\|`, `c_n ∈ {1, 2}`; norms `(n+1)\|·\|` | `‖1‖ = 2` cofinite, `1` along an ultrafilter of evens; `‖[1/(n+1)]‖ = 1` and `‖x_n y_n‖ = ‖x_n‖‖y_n‖/(n+1) → 0` | holds | none |
| 2.2 | `a[(1,0,1,…)] + b[(0,1,0,…)]` in `ℓ∞/c₀(ℝ)`; `k = ℤ`, `A = ℤ_p` | norm `max(\|a\|, \|b\|)`; `‖n·a‖ = \|n\|_p‖a‖ ≤ \|n\|‖a‖`, yet no clause covers it | holds; algebra clause narrower than filed | R01 |
| 3.1 | `(−1)^i`; `K_i = ℝ`, principal `U`, `r > 0` | limit `±1` by the parity in `U`; `r = ‖[(r)]‖`, covered by no README statement | holds; filed statement absent | R02 |
| 3.2 | `Φ_i(y) = \|y − √2\|` on `ℚ` | each `> 0`; `Φ_U = 0` at the class of approximants | closed conditions only | none |
| 3.3 | orthonormal `(e_n)`, free `U` on `ℕ` | `‖[e]‖ = 1`, `⟨[e], Δh⟩ = lim ⟨e_n, h⟩ = 0`, `‖[e] − Δh‖² = 1 + ‖h‖²` | holds | none |
| 3.5 | `pure 3`, family `(i)_i`; free `U`, `(1/(i+1))` | norm `3`, attained; class `0`, no term `0` | attainment needs countable completeness | none |
| 3.7 | `ℚ`, free `U`; non-proper `E`, countably incomplete `U`, `ε`-separated `(x_k)` in a ball, `y_i = x_(n(i))` | `∏_U ℚ ≅ ℝ`; `d([y], Δx) = 0` would give two indices with `d(x_(n(i)), x_(n(i′))) < ε` | "onto only for proper" holds | none |
| 4.2 | `a_1 = (−1)^n` in `ℝ` | cofinite: `‖a_1‖ = 1`, `‖a_1 + 1‖ = limsup(0, 2, 0, 2, …) = 2`; ultrafilter of odds: `0` | holds | none |
| 4.3 | `a_1 = 1 − 1/(n+1)`; route with index set `π(𝒞)` | each `< 1`, limit `1`; profile of the ultraproduct along the restricted ultrafilter is `lim q = p` coordinatewise | holds; for `k = ℤ` not stated | R01 |
| 5.1 | `l = pure i₀`, `P_m = {k ≥ m}`; `l = ⊥`; `I = ∅` | no point in all `P_m`, and no `n` tends to infinity; conclusion vacuous; empty family | holds | none |
| 5.2 | `ℚ ⊂ ℝ`, cofinite; principal | errors `< 1/(n(i)+1) → 0`, onto; `ℚ ≠ ℝ` | holds | none |
| 5.3 / Lean | `F = ⊥` (admitted by `∃ n, Tendsto n F atTop`); `d = 0` | quotient norm `0`, real `limsup` along `⊥` is `0`; hypothesis forces `0 ≤ C + ε` for all `ε`, so `0 ≤ C`; empty tuple | true at the degenerate filter | none |
| 5.5 | `F = ⊥`; `ℓ∞(ℚ)/c₀(ℚ)`; (b) with countably complete `U` | one point, `r_n ≥ 0` from `n = m`; `ξ_k` solves the first `k+1` conditions with `‖ξ_k‖ ≤ ‖ξ_0‖ + r_0`; a failing inclusion at `U`-most `i` gives `[y]` in ball `n+1`, outside ball `n` by attainment | holds | none |
| 6.1 | `X² + 1` over `ℂ`; `p = 0`; constant `c ≠ 0` | root `i`, `\|i\| = 1 < 1 + 1`; degree `⊥ ≠ 0`, root `0`; degree `0`, excluded | holds | none |
| 6.3 | `ℂ_p`, principal and hyperfilter; trivially valued `𝔽_p`-closure | value group `p^ℚ` versus `ℝ_{>0}`; `{1}`, and `‖t‖ = 1/2` in `L(t)` | (a) needs nontriviality; (b) route sound, one universe | none |
| 6.4 | `ℚ`, `P = X² − 2`, `ξ` the class of approximants of `√2` | `‖P(ξ)‖ = 0`, `\|P(a)\| > 0` for `a ∈ ℚ`, `\|P(q_i)\| → 0` | approximate, as stated | none |
| 6.5(c) / Lean | `𝔽_p((t))`, `x_i = t^(1+ip)`; `r = 0` | distortion `1`, `‖x_i‖ → 0`, class `0`: `hlow` fails as it must; one monomial `1` | holds | none |

**Suppliers.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.7, 5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head 53b7c0e of the open pull request that adds it | yes | the ultralimit, representatives bounded at every index, constant families (onto for proper spaces, only for them along a countably incomplete ultrafilter), and the three forms of countable incompleteness |
| Conventions, 6.5 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-monomials form a `k^p`-basis; finiteness with `[k : k^p]` |
| 6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-bases of a valued field of characteristic `p` |

The scope citations were resolved on main by heading: VonNeumannAlgebras §13.2 and Layer 12, CStarAlgebras §5.4, CStarClassification §5.1, MeasurableCardinalsAndUltrapowers §1.1, SaturationAndQuantifierElimination §0.4, ArcTopologyAndDescent §3.6, SchattenClassesAndSchurMultipliers §6.4, MotivesAndAlgebraicCyclesPartII §0.4 (bounded products of algebraically closed Banach fields), BanachSpaceTheory §1.3 (the functional on `ℓ∞` vanishing on `c₀`, with the quotient norm of `1`). No gap, no supplier addition (`additions.json` is empty), no upward edge.

**Duplication.** A search of the roadmaps on main and at the open heads for metric ultraproducts, reduced products of normed groups, Banach space ultraproducts and `ℓ∞/c₀` finds only the C*-sequence algebras (CStarClassification §5.1, OperatorAlgebraDynamics), which the scope section leaves to their owners.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, LengthSpacesAndPointedLimitsDictionary, MeasurableCardinalsAndUltrapowers (main and open revision), ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals, PadicFunctionalAnalysis, SaturationAndQuantifierElimination; pointed ultralimits: LengthSpacesAndPointedLimitsDictionary §1.7; rescaled ultralimits of Hadamard spaces: ContinuousRankLatticesAndFiltrationsPartII; ultraproducts of rank lattices and measured systems: ContinuousRankLatticesAndFiltrations; nothing else shared.

**Downstream use.** Taken from the Summary, the consumers section and the filed "Why it matters".

Downstream use: every valued field embeds isometrically in a spherically complete algebraically closed valued field with value group `ℝ_{>0}`, 6 clauses: valued field → Conventions, Mathlib `NormedField` and `IsUltrametricDist`; nontrivial extension of a trivially valued field → §6.3(b); complete ultrapower → §§3.4, 5.5; algebraic closure with the spectral norm → Mathlib `spectralNorm.normedField`, `spectralNorm_extends`; algebraically closed, spherically complete, all values → §§6.1, 5.5, 6.2(c), 6.3(a); isometric embedding → §2.4. In Lean: `exists_isometry_sphericallyComplete_isAlgClosed`, which elaborates in one universe.

Downstream use: a finite p-basis of bounded distortion passes to the ultraproduct, 6 clauses: characteristic `p` → §3.4; p-basis → DerivedDeRhamCohomology §0.23, `TauCeti.IsPBasis`; coordinates → `TauCeti.IsPBasis.basis`; distortion and its finiteness → §6.5(b); generator bounds → §6.5(c); field structure of the quotient → §3.4 with `IsField.toField`. In Lean: `exists_isPBasis_ultraproduct`, which elaborates.

Downstream use: the set of profiles of a class closed under ultraproducts is compact, 5 clauses: scalars `k` → §4.1 for a normed field only (R01); words and bound → §4.1; profile of an ultraproduct → §4.2; closedness hypothesis → §4.3; compactness of `P` → Mathlib `isCompact_univ_pi`. Not in the Lean file, which the docstring says of the sections it does not state.

**Copyright.** Beside the locators above, the README's wording was set against the sources at: §1.1 and HEI80 Definition 2.1; §1.2 and DAW07 (lines 74–75); §2.3 and HEI80 (lines 169–181); §2.4 and GLG22 Fact 2.1(d), proof; §5.2 and GLG22 Fact 2.1(a), proof; §3.5 and MIH26 Corollary 2.8, proof; §3.6 and HL22 Theorem 3.6; §5.3 and FHS10 §4.4; the docstrings of the Lean file and the module docstring of OAI26lib `Ultraproduct/Basic.lean`; §6.1 and `Ultraproduct/AlgebraicClosure.lean`. No run of shared words beyond standard terms. HEI80's sections (ultrafilters; Banach space ultraproducts; lattices and algebras; `C(K)`; Orlicz spaces; finite representability; duals; operator ideals) do not map onto the six layers. No declaration of the Lean file agrees in name and statement with one of the development: its carriers are subrings of eventually bounded families, here quotients of `lp`.

Filed text: 10 sections compared, with the conventions and the neighbours paragraph; departures: R01, R02, R03.

## Filed text

| filed section | where | result |
|---|---|---|
| Conventions | Conventions; §§2.2, 4.1 | scalars `k` narrowed: R01 |
| §1 | §§1.1–1.4, 1.6, 3.1, 3.7 | reworded; (d) proved directly rather than through `lp.completeSpace` |
| §2 | §§2.1–2.3 | (a), (c) same; (b) algebra clause: R01; (d) stated for every proper filter with `limsup`, of which the filed case is `F = U` with §3.1 |
| §3 | §§1.6, 2.4, 3.1, 3.5, 3.6, 3.7 | reworded; (b) for groups and modules: C01 |
| §4 | §§2.5, 2.6, 3.2, 3.3, 3.4 | (a)–(c) carried, (c) along every proper filter; (d) last sentence absent: R02 |
| §5 | §§4.1–4.4 | scalars: R01; the class `‖1‖ = 1`: C01 |
| §6 | Conventions, §5.1 | (a) cited: LengthSpacesAndPointedLimitsDictionary §1.7; (b) same, for filters |
| §7 | §5.3 | carried, for filters and uniform families, of which the filed terms are a case |
| §8 | §§1.4, 5.2, 5.4, 5.5 | carried; the filed condition (i) is named centre-nested completeness and the library's class keeps the name spherically complete; (ii), (iii) cited: Tau Ceti; completions: C01 |
| §9 | §§6.1–6.3 | carried; (c), (d) for families; (d) extended to trivially valued fields |
| §10 | §§6.4, 6.5 | carried; (c) of §6.5 is an addition; isomorphic extensions: C01 |
| Source lines | — | not carried: R03; one printed work and three roadmap comparisons: C02 |

## Not verifiable

- Ben Yaacov–Berenstein–Henson–Usvyatsov was not read (no legal copy reached at the earlier stages); C02 asks only that the filed citation be recorded.
- Of the formal development, `Ultraproduct/Completeness.lean`, `SphericalCompleteness.lean`, `Saturation/Diagonal.lean`, `Saturation/Ultrapower.lean`, `FieldExtensions.lean`, `PotentArc.lean`, `RingTheory/Frobenius/Completion.lean`, `Spectrum/Model.lean` and `EllipticRank/Apex/Hoist/Bool.lean` were not opened this round; their filed locators are unchecked by me.
- The HL22 misprint the first round reported (proof of Theorem 3.6) was not re-derived.
- The eleven admitted theorems are not proved by this review; the evidence is elaboration, the probes and the computed instances.
- Automatic checks set aside as false positives: none. The two same-name library hits for the null subgroup are Mathlib's kernel of one seminorm, another object.

## Source issues

- **Misprint** in GLG22 at the proof of Fact 2.1(a), p. 3: the source says the representative off the first set of the sequence is chosen in the ambient space; it should be chosen in the dense subset; affects the proof.
- **Error** in GLG22 at the proof of Fact 2.1(b), p. 3: the source says uniformly continuous surjections preserve completeness; it should lift a Cauchy sequence through controlled representatives (`tanh : ℝ → (−1, 1)` is a counterexample); affects the proof.
- **Error** in GLG22 at Fact 2.1(c), p. 3: the source says an ultraproduct of normed spaces is Banach because the bounded product is; it should assume complete factors or a countably incomplete ultrafilter; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8ec8885952556a94d178fd2c82a12119a9763d5d", "job": "REV-PKG-MetricUltraproductsOfNormedRings~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
