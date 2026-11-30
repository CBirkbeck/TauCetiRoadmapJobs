# Review of NilmanifoldsAndNilsequences (pull request #3270 at 031fa5c)

**Verdict:** needs changes

**Summary.** Changes are needed: two statements of `Suggested.lean` are false as elaborated (the topological-group statement has lost its Mal'cev presentation, and the Lazard–Leibman statement is declared for an index monoid with no ordering axioms, where it has a counterexample), three definitions carry `sorry` in their bodies, and two README statements are false as written (the global comparison of two presentations in 3.2, and the multidegree bullet of 1.3 without finite degree). There are also three small corrections and three format notes, none blocking. One licence question is left for the human reviewers.

## R01 (P1) — `MalcevPresentation.isTopologicalGroup` has lost its presentation and asserts that every group with a topology is a topological group

An implementer cannot prove this target, and a consumer who uses it gets a false fact about arbitrary groups. The statement in `TauCetiRoadmap/NilmanifoldsAndNilsequences/Suggested.lean` (line 205) is `theorem isTopologicalGroup : IsTopologicalGroup G`; the section variable `P : MalcevPresentation G d s` does not occur in it, so Lean does not include it. `#check @MalcevPresentation.isTopologicalGroup` on a copy of the file prints `∀ {G : Type u_4} [inst : Group G] [inst_1 : TopologicalSpace G], IsTopologicalGroup G`. An infinite group with the cofinite topology is T1 and not Hausdorff, hence not a topological group.

Put the presentation in the signature: `theorem isTopologicalGroup (P : MalcevPresentation G d s) : IsTopologicalGroup G` (or an `include P` line before it). The other 41 elaborated types keep their hypotheses.

## R02 (P1) — The Lean Lazard–Leibman statement is declared for an arbitrary partially ordered commutative monoid, and is false there

README Convention 2 defines an ordering as GTZ do (`0` least, addition monotone), but `GroupFiltration`, `IsPolynomialMap`, `IsPolynomialMap.mul`, `IsPolynomialMap.inv` and `polyMap` (lines 52–110) assume only `[AddCommMonoid I] [PartialOrder I]`. The proof of the group property needs `G_{i+2j} ≤ G_{i+j}`, which is exactly what those two axioms give.

A counterexample to `IsPolynomialMap.mul`: `I = ℕ²` with the partial order in which distinct elements are incomparable, `H = ℤ²` with `H_0 = 0`, `H_{e₁} = ℤe₁`, `H_{e₂} = ℤe₂`, `0` elsewhere; `G = S₃` with `G_0 = G_{e₁} = 1`, `G_{e₂} = ⟨(12)⟩`, `G_{e₁+e₂} = ⟨(13)⟩`, `G` elsewhere (the commutator condition holds: `[G_{e₁}, G_{e₂}] = 1`, every other sum lands in a layer equal to `G` or has a trivial factor). Let `g(a, b) = (12)` if `b ≠ 0` and `1` otherwise, and `g'(a, b) = (13)` if `a ≠ 0` and `b ≠ 0`, `1` otherwise. Both are polynomial: the only constrained derivatives are at `n = 0` along `ae₁` and `be₂`, and they are `g(ae₁) = 1`, `g(be₂) = (12)`, `∂_{ae₁}∂_{be₂} g(0) = 1`, and `g'(ae₁) = g'(be₂) = 1`, `∂_{ae₁}∂_{be₂} g'(0) = (13)`. For the product, `∂_{e₁}∂_{e₂}(g g')(0) = (12)(13) · 1 · 1 · (12) = (23)`, which is not in `G_{e₁+e₂} = {1, (13)}`.

Add the ordering axioms where the theorem needs them: `[IsOrderedAddMonoid I]` and a hypothesis `∀ i : I, 0 ≤ i` on `IsPolynomialMap.mul`, `IsPolynomialMap.inv` and `polyMap` (the degree–rank sector with the lexicographic order satisfies both; it is not canonically ordered, so the hypothesis is better than a `CanonicallyOrderedAdd` instance). `IsPolynomialMap.comp_addMonoidHom` is true without them.

## R03 (P2) — Three definitions of `Suggested.lean` have `sorry` in their bodies

`lowerCentralFiltration` (line 69), `weightedFiltration` (line 120) and `multidegreeFiltration` (line 127) fill the fields `antitone` and `commutator_le` with `sorry`. `weightedFiltration` is the carrier of five headline statements, so those statements rest on a definition that is not complete.

The three `antitone` fields are short: for the lower central filtration, `fun a b h => Subgroup.lowerCentralSeries_antitone _ (Nat.sub_le_sub_right h 1)` elaborates at the pin; for the weighted filtration, a case split on `i = 0` and `AddSubgroup.closure_mono` (ten lines, checked on a copy); the multidegree one is similar. The commutator inclusion `⁅γ_i, γ_j⁆ ≤ γ_{i+j}` of the lower central series is a theorem the pinned Mathlib does not have (Mathlib/GroupTheory/Nilpotent/LowerCentralSeries.lean has antitonicity and the descending-central-series property only). No statement of the file uses `lowerCentralFiltration`, so the smallest repair is to state it as a theorem, `∃ F : GroupFiltration ℕ G, ∀ n, F.layer n = (⊤ : Subgroup G).lowerCentralSeries (n − 1)`, and to prove the two other definitions in place.

## R04 (P2) — The "change of presentation" bullet of 3.2 is false for Mal'cev presentations as 2.4 defines them

The bullet (README line 489) says that for two presentations of one group with polynomial coordinate changes of bounded height "the two metrics are comparable with constant `C M^E` on all of `G`". A consumer would use it to move estimates between presentations globally.

Take `G = ℝ²`, filtration `G_2 = {x = 0}`, `Γ = ℤ²`, weights `(1, 2)`, and the two charts `ψ°(x, y) = (x, y)` and `ψ(x, y) = (x, y + x²)`. Both satisfy 2.4: for `ψ` the product polynomials are `t_{0,1} + t_{1,1}` and `t_{0,2} + t_{1,2} + 2 t_{0,1} t_{1,1}`, of weighted degree at most `2`, and `ψ⁻¹(ℤ²) = ℤ²`. The coordinate change has integer coefficients. For `z = (R, −R²)` the metric of `ψ°` is the sup norm, so `d°(z, 0) = R²`, while `d(z, 0) ≤ |ψ(z)| = R`. The ratio is `R`. The route given ("subdividing chains along one-parameter subgroups") needs the coordinate axes to be one-parameter subgroups, which holds for the presentations 2.4 derives from a Mal'cev basis and not for a general one.

Either restrict the bullet to presentations that come from Mal'cev bases (2.3), or state it for `|ψ x|, |ψ y| ≤ T` with constant `C (M T)^E`, which follows from the coordinate comparison above it. The pair of charts would make a good Check in 2.4 that a presentation is more general than Mal'cev coordinates. The statements of `Suggested.lean` for Layer 3 survive this example (left translation, diameter, covering and partitions of unity were checked on it).

## R05 (P2) — The multidegree bullet of 1.3 omits finite degree, and is false without it

"For an `(σ → ℕ)`-filtration `F` with `F_0 = 𝔤`, polynomial maps for the multidegree filtration are the `P(n) = Σ_a n^a v_a` with `v_a ∈ F_a`" (README line 309). With `𝔤 = ℝ`, `σ = Unit` and `F_a = ℝ` for every `a`, the filtration axioms hold and every map `ℤ → ℝ` is polynomial, for instance `n ↦ 2^n`, which is no polynomial `P(n)`. GTZ's Taylor expansion (Lemma B.9, which 0.4 states correctly) assumes degree in a finite downset `J`.

Add "of degree in a finite downset `J`" to the bullet, with the sum over `a ∈ J`.

## C01 — The global form of approximate left invariance is the roadmap's own, not GT's Lemma A.5

3.2 (README line 487) and the docstring of `malcevDist_mul_left_le` cite GT, Lemma A.5 for the bound "for all `x, y`". The lemma assumes `|ψ(x)|, |ψ(y)|, |ψ(g)| ≤ Q` (GT text, line 2710), and Lemma A.4 likewise has `Q` where the README has a free `T`. The stronger statement is true: by right invariance `d(gx, gy) ≤ d(x, y) + 2|ψ g|`, which settles `d(x, y) ≥ 1`, and a chain of cost below `1` has only small steps, on which conjugation by `g` is controlled polynomially. Say "extending GT, Lemma A.5" and keep this two-line route, so a reader does not look for the global statement in the source.

## C02 — The module docstring does not say which headline theorems are left unstated

The README's summary lists the nilsequence algebra, the nilcharacter decomposition and the statements on `ℤ/N` as headlines; `Suggested.lean` states none of them, and its docstring names only 2.1–2.3 and 1.3 as not prototyped. `IsCyclicNilsequence` is then a definition that no statement uses, and the Taylor expansion is stated for one variable while the summary states it on `ℤ^σ`. Add a sentence saying which of these are not stated and what each lacks (the product and quotient presentations), or state the function-level decomposition `F ≈ Σ_j Σ_i f_{j,i} χ_{j,i}` with `G_s`-invariant `f_{j,i}`, which needs no new carrier.

## C03 — `LipschitzWith.mul` is not a lemma about products of complex-valued functions

The supplier contract (README line 794) lists `LipschitzWith.mul` (Mathlib/Analysis/Normed/Group/Uniform.lean, line 309). That lemma is about the group law of a seminormed commutative group and gives the constant `Kf + Kg`; it does not apply to pointwise products in `ℂ`, which is what 3.4 needs (`‖F G‖_Lip ≤ ‖F‖_Lip ‖G‖_Lip`, a bound with sup norms). Drop the name or say that the product bound of 3.4 is proved directly.

## N01 — TeX in two reference titles

`U^{s+1}[N]` stands outside a code span in the references (README lines 870 and 875); write `U^(s+1)[N]` in a code span or `Uˢ⁺¹[N]`.

## N02 — Three declarations have no docstring

`isPolynomialMap_one`, `MalcevPresentation.isTopologicalGroup` and `MalcevPresentation.discreteTopology_lattice`.

## N03 — Locators exist for two statements the description lists as unsourced

LSS, Lemma B.3 (partition of unity with `Σ τ_j² = 1`, Lipschitz constant and count polynomial in `M/ε`) supports the partition-of-unity bullet of 3.4, and LSS, Lemma B.4 (a nilcharacter of given vertical frequency with bounded output dimension and Lipschitz constant) supports the existence bullet of 5.4. Citing them would replace "the construction at the start of GTZ, §6".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 Filtrations | rescaled filtration; Heisenberg; `G_0 = G`, `G_i = 1` | `⌈i/k⌉ + ⌈j/k⌉ ≥ ⌈(i+j)/k⌉`; `i > ks ⇒ ⌈i/k⌉ ≥ s+1`; `G_2 = Z(G)`; GTZ lines 1250–1261, 4115 | sound | none |
| 0.4 Taylor expansions | Heisenberg `exp(nX)exp(nY)`; `s = 0` | `n/2 + binom(n,2) = n²/2`; `c_0 = g(0)`, `c_1 = c_0⁻¹ g(1)` unique; GTZ line 4256 | sound | none |
| 0.5 Horizontal Taylor coefficients | `i = 1`; Heisenberg `i = 2`; `ℝ`, `α n^s` | ratio is a conjugate of `[∂g'(0), g(0)⁻¹] ∈ G_2`; `∂²(gg')(0) = exp(Z) ∈ K_2 = Z(G)`; `s! α`; GTZ line 1946 | sound | none |
| 1.2 Group filtrations from Lie filtrations | bracket words in `x ∈ F_i`, `y ∈ F_j` | each term in `F_{ai+bj}`, `a, b ≥ 1`, inside `F_{i+j}` by monotone addition and `0` least; supplier 3.1, 4.2, 4.3, 5.2 exist | sound | none |
| 1.3 Logarithmic coordinates | Heisenberg; `F_a = ℝ` for all `a` | `nX + nY + (n²/2)Z`, `Z/2 ∈ F_2`; `2^n` polynomial map, not `P(n)` | first two bullets sound; third false | R05 |
| 2.1 Definition and complexity | Heisenberg, `q = 1, 2` | `(2a, 2b, 2c)`: `c' = 2c − 2ab ∈ ℤ`; `X ⋆ Y = (1, 1, ½) ∉ ℤ³`; GT line 2766 | sound | none |
| 2.2 The lattice | GT Prop. A.10 hypotheses | source needs each `G'_i` rational (line 2815); `F ∩ L'` has bounded-height bases by intersection | sound | none |
| 2.4 Mal'cev presentations | chart `(x, y + x²)` on `ℝ²`; top layer | `P_2 = t_{0,2} + t_{1,2} + 2t_{0,1}t_{1,1}` valid; `x·1 = x` kills pure monomials, mixed ones exceed weight `s`; GT line 2898 | sound | none |
| 2.6 Every nilmanifold is rational | GT A.8 (ii); ComplexKahlerGeometry §8.2 | Mal'cev basis ⇒ weak basis (line 2779); `span_ℚ(log Γ)` rational form (README line 3229 there) | sound | none |
| 3.2 change of presentation | `ℝ²`, `ψ° = (x, y)`, `ψ = (x, y + x²)`, `z = (R, −R²)` | `d°(z,0) = R²`, `d(z,0) ≤ R` | false globally | R04 |
| 3.2 left translation, all `x, y` | large and small `d(x,y)` | `d(gx,gy) ≤ d(x,y) + 2‖ψ g‖`; small steps conjugate polynomially; GT A.5 assumes bounds (line 2710) | sound; attribution | C01 |
| 3.3 The metric on `G/Γ` | torus; conjugates `yγy⁻¹` | sup-distance to `ℤ^d`, diameter `½`; lowest nonzero layer coordinate of `yγy⁻¹` is a nonzero integer; GT lines 2913, 2927, 2936 | sound | none |
| 3.4 Lipschitz functions | product norm; LSS B.3 | `‖FG‖_∞ + Lip(FG) ≤ (‖F‖_∞ + Lip F)(‖G‖_∞ + Lip G)`; LSS line 3930 | sound | C03, N03 |
| 4.1 Coordinates of polynomial sequences | `σ = ∅`; chart `(x, y + x²)`; GT 6.7 | constant map, `t ≠ 0 ⇒ 0 ≤ ω l`; degrees `≤ 1`, `≤ 2` both charts; source: `(t_j)_i = 0` for `i ≤ m − m_{|j|}` (line 1523) | sound | none |
| 4.3 Rational points | GT A.11 (i)–(v), A.12 | five parts match lines 2830–2838; period `≪ Q^{O(1)}` line 2861; density remark line 268 | sound | none |
| 5.1 Nilsequences | `F = e` on the circle; `e(x/2)` | `‖e‖_Lip = 1 + 2π ≈ 7.28 < 8`; jump `−1` vs `1` at `x = 1`; GTZ lines 886, 1353 | sound | none |
| 5.2 The nilsequence algebra | reparametrisation by degree `k` | `Σ i_j ≤ km ⇒ ⌈Σ i_j / k⌉ ≤ m`, so `G_m ≤ G^{(k)}_{Σ i_j}`; GTZ line 4857 | sound | none |
| `IsPolynomialMap.mul` (Lazard–Leibman) | `I = ℕ²` discrete order, `G = S₃`, `H = ℤ²` | `∂_{e₁}∂_{e₂}(gg')(0) = (23) ∉ {1, (13)}` | false as declared | R02 |
| `isTopologicalGroup` | elaborated type; cofinite topology | no `P` in the type; T1 and not Hausdorff | false | R01 |
| `isPolynomialMap_iff_existsUnique_taylor` | `s = 0`; Heisenberg | `G` trivial; `c = (1, exp(X+Y+Z/2), exp(Z))` | sound | none |
| `malcevDist_comparison` | `d = 1` | both sides `|x − y|` | sound | none |
| `nilDist_le_and_covering` | `d = 0`; fundamental domain | card `1 ≤ (…)^0 = 1`; `|ψ{x}| ≤ 1` bounds the diameter | sound | none |
| `exists_verticalFrequency_decomposition` | `u ∈ Γ ∩ G_s` | `e(k · ψ u) = 1`, consistent with `Γ`-invariance and centrality | sound | none |
| `exists_nilcharacter` | no coordinate of weight `s`; Heisenberg `k ≠ 0` | `G_s` trivial, `k = 0`, `F = 1`, `D = 1`; `D ≥ 2` allowed; LSS line 4036 | sound | N03 |
| 6.1 and `IsCyclicNilsequence` | `e(x.val²/(2N))`, `N` odd | `((n+N)² − n²)/(2N) = n + N/2`, `e(N/2) = −1` | sound | C02 |
| Worked example, Heisenberg product | second-kind coordinates | `exp(bY)exp(a'X) = exp(a'X)exp(bY)exp(−a'bZ)`, so `c + c' − a'b` | sound | none |
| `lowerCentralFiltration`, `weightedFiltration`, `multidegreeFiltration` | bodies | `sorry` in `antitone`, `commutator_le` | incomplete definitions | R03 |

- Source locators checked against the text: 58 (GT 31, GTZ 20, LSS 7), in arXiv:0709.3562v6, arXiv:1009.3998v5 and arXiv:2402.17994v3.
- Library declarations opened at the pins: 12 (`Subgroup.lowerCentralSeries_antitone`, LowerCentralSeries.lean line 114; `LipschitzWith.mul`, Uniform.lean line 309; `LipschitzOnWith.extend_real`, Lipschitz.lean line 308; `QuotientGroup.instTopologicalSpace`, Quotient.lean line 30; `UnitAddTorus.mFourier`, AddCircleMulti.lean line 53; `Height.mulHeight₁`, Height/Basic.lean line 110, with `mulHeight₁_eq_max`; `Group.IsNilpotent`, Nilpotent.lean line 232; `ZLattice.exists_basis_triangular`, AdaptedBasis.lean line 167; `TauCeti.binomialPolynomialBasis` and `TauCeti.mem_ringChooseSpan_X_iff_existsUnique`, BinomialBasis.lean lines 153 and 186; `IsOrderedAddMonoid`).
- Cross-roadmap citations resolved: NilpotentLieHeightsAndFiltrations (Conventions 2, 5, 7; 0.3, 2.1, 3.1, 3.4, 4.2, 4.3, 7.3, 7.4, 8.1, 8.2 and the 13 names of its `Suggested.lean`) at its open head; ScatteringDiagrams §0.4, RepresentationTheory/LieGroups §§3.3 and 5.3, ComplexKahlerGeometry §8.2, ProbabilisticAndMetricNumberTheory §2 on main.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 25 `sorry` warnings and nothing else; `#check @` on a copy found the lost binder of R01.
- One-tactic probes (`simp`, `simp_all`, unfolding) on `isPolynomialMap_one`, `layer_degree_le_center`, `chainDist_mul_right`, `IsNilsequence.conj`: none closes; no padding found.
- Bibliographic details of Lazard (1954) and Leibman (2002), which the description lists as unverified, agree with Crossref (volume 71, pp. 101–190; volume 129, pp. 29–60).
- Pull request text read against the head: no sentence contradicted.

Overlap check: read PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution, GowersInverseTheorem, GowersUniformityNorms and NilpotentLieHeightsAndFiltrations; filtered groups, polynomial maps, abstract Host–Kra cube groups, Mal'cev presentations, metrics, horizontal and vertical characters, nilsequences and nilcharacters are owned here and cited by section there; the Leibman square and cube nilmanifolds are owned by PolynomialOrbitsAndCubeGroups; Lie-algebra filtrations and heights by NilpotentLieHeightsAndFiltrations. Their `Suggested.lean` files restate this roadmap's definitions in their own namespaces, so no fully qualified name is shared. No roadmap on main shares an object.

Source independence: 17 passages compared with 3 sources, none shared beyond formulas and standard names; largest share GT, 34 of 73 locators; contents compared with GT (sections 1–10 and Appendix A): independent.

Research link: Layers 2–5 are the quantitative nilmanifold framework of Green–Tao (2012) and the nilsequence and nilcharacter calculus of Green–Tao–Ziegler (2012), in the form Leng–Sah–Sawhney (2024) use for the quasipolynomial inverse theorem; rests on the README's references and on the three texts read.

## Not verifiable

- Corwin–Greenleaf, Chapter 5: a book with no legal open copy; cited as background only, no statement rests on it.
- Lazard (1954) and Leibman (2002): credits without locators; their texts were not read.
- openai/math at `adc7f124`: the repository was not read, so the Lean of `Suggested.lean` was not compared with it.
- LSS was read as arXiv v3; the README cites no version.

## Source issues

- **Misprint** in Green–Tao–Ziegler, arXiv:1009.3998v5, at Example 6.11, p. 26: the source says the induced degree filtration is the join of the `G_i` over multi-indices of total degree at most `i`; it should be at least `i` (or equal to `i`, as after Definition 6.18); affects nothing.

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). The declarations of `Suggested.lean` were not compared with that repository.
