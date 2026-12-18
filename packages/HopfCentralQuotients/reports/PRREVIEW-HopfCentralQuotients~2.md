# Review of HopfCentralQuotients (pull request #6845 at 6603bb8)
**Verdict:** needs changes

**Summary.** Needs changes, on two findings. The mathematics of all fourteen sections was recomputed and agrees with the sources (the quotient criterion, the mixed-modulus radical, the square-root pivot dictionary with `l = t⁻¹`, and the cyclic Fourier quotient with `R = Σ ζ^(−ab) e_a⊗e_b`, `u = Σ ζ^(a²) e_a`); the findings are that `Suggested.lean` states none of the roadmap's headline theorems although several elaborate at the pins, and that 3.2 takes the subgroup classification of tensor subcategories from a supplier section that does not state it. There are five small corrections and two format notes, none blocking. One question is left for a human: the published version of the main source could not be read.

## R01 (P2) — `Suggested.lean` states no headline theorem of the roadmap, and several are statable at the pins

The file is the roadmap's acceptance test, and as it stands a finished library could prove both of its theorems without constructing a single quotient, R-matrix or ribbon element. `odd_power_square_root` is a statement about an element of an arbitrary group and closes with one rewrite chain (`rw [← pow_mul, show m * 2 = (2 * m - 1) + 1 by omega, pow_succ, hg, one_mul]`); `mixedKernel_period_invariant` is an integer divisibility fact about two helper predicates and closes in three lines (`forall_congr'`, `simp only [add_mul, Finset.sum_add_distrib]`, `Int.dvd_add_left` with `Finset.dvd_sum`). The module docstring names no headline as not statable.

The headlines are statable. Elaborated against the pinned Mathlib, with `sorry` the only warning:

```lean
theorem bichar_matrix {k A : Type*} [Field k] [CommGroup A] [Fintype A] [DecidableEq A]
    (b : A →* A →* kˣ) :
    (Matrix.of fun a c : A => ((b a c : kˣ) : k)).det ≠ 0 ↔ Function.Injective b := by sorry

theorem finrank_centralQuot {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    [FiniteDimensional k H] (A : Subgroup (GroupLike k H))
    (hA : ∀ a ∈ A, (a : H) ∈ Subalgebra.center k H) :
    Module.finrank k (H ⧸ Ideal.span {x : H | ∃ a ∈ A, x = (a : H) - 1}) * Nat.card A
      = Module.finrank k H := by sorry
```

These are the first sentence of 1.1 and the dimension formula of 0.1, with no new definition. The quotient theorem 1.2 and the odd-order ribbon criterion 2.3 also elaborate once the file carries an R-matrix structure (the thirteen-line unit of `H ⊗ H` with the three identities that HopfBraidingAndDoubles' own Lean file uses; it cannot be imported, so it is restated under this namespace), the element `Q = R₂₁R`, the predicate "`f ↦ (f ⊗ id) Q` is bijective" and a five-field ribbon predicate: Mathlib's `Ideal.IsHopfIdeal` quotient instance in `Mathlib/RingTheory/HopfAlgebra/Quotient.lean` and `GroupLike` in `Mathlib/RingTheory/HopfAlgebra/GroupLike.lean` supply the remaining carriers. I elaborated both statements in that form.

The smallest change: state the bicharacter matrix criterion and the quotient dimension; state 1.2 and one of 2.1–2.4 on the actual Hopf carriers with those few definitions; and name in the module docstring any headline left out (the categorical statements of 0.2–0.4, the cyclic-double computations if the double is judged too heavy) with the carrier it lacks. The two present theorems can stay only as marked sanity checks (C04).

## R02 (P2) — Section 3.2 takes the subgroup classification of tensor subcategories, and the radical test, from a supplier section that states neither

3.2 proves primality for odd prime `N` "by the subgroup classification of tensor full subcategories of the pointed cyclic category", and builds the factors for composite `N` "exactly when the restricted form is nondegenerate"; its needs line and the supplier contract cite ConcreteFusionCategories §2.1 for this ("Section 2.1 supplies the pointed cyclic subcategory/group description"). That section, as it is on main, defines abelian 3-cocycles, the quadratic form `q(a) = c(a,a)` and the classification of braided pointed categories by pre-metric groups. It does not say that the tensor full subcategories of a pointed category are those supported on subgroups, and the identification of the Müger centre with `rad(b_q)` that the "restricted form" clause uses is in its §2.2, which 3.2 does not cite. A search of the roadmaps on main and at the open heads found no section stating the subgroup correspondence. An implementer of 3.2 therefore finds nothing to import for the step the primality proof rests on.

The smallest change: cite ConcreteFusionCategories §2.2 for the radical, and make the subgroup correspondence part of 3.2 itself (for `C_N`: a full subcategory closed under sums, subquotients, tensor products and duals is the span of the lines indexed by a subgroup), rewording the supplier contract line accordingly; or add the correspondence to ConcreteFusionCategories as a new section at the end of its Layer 0 and cite that.

## C01 — The Conventions list four laws for a ribbon unit and omit centrality, without which the bijection of 2.1 fails

The second paragraph of the Conventions gives `v² = uS(u)`, `S(v) = v`, `ε(v) = 1`, `Δ(v) = (v⊗v)Q⁻¹`, and 2.1 asks to "verify all four ribbon laws". Read as the definition, this admits a non-central `v`: in `k[S₃]` with `R = 1⊗1` (so `u = 1`, `Q = 1`, `g = 1`) a transposition satisfies all four, but `t = uv⁻¹` does not implement `S² = id`, so it is not in the set 2.1 puts in bijection with ribbon units. HopfBraidingAndDoubles' Conventions and the source (Z, §2.1) both require `v` central. Add "central" to the Conventions sentence and count centrality among the laws verified in 2.1.

## C02 — Source locators are labels of the TeX source, which a reader of the paper cannot find

`lem3.0.0.x`, `lem3.4`, `coro3.1`, `thm2.r`, `lem3.r1`, `lem3.r2`, `thm3.4`, `def2.1.1`, `thm:factor-tricen` and `def:prime` appear nowhere in the PDFs. In arXiv:2403.02643v2 they are, in order, Lemma 3.1, Lemma 3.2, Corollary 3.3, Theorem 2.5, Proposition 3.4, Proposition 3.5, Theorem 3.7 and Definition 2.6 (I matched labels to printed numbers in the TeX source). By content, the Shimizu label is Theorem 4.2 of arXiv:1602.06534v2 and the Laugwitz–Walton label is Definition 4.19 of arXiv:2010.11872v2. Replace each label by the printed number, in the source lines of the fourteen sections and in the References.

## C03 — Section 0.1 promises a comparison with supplier statements on normality and coinvariants that the supplier does not make

"Compare normality, coinvariants and augmentation ideal with the supplier's general quotient statements" points at NonsymmetricTannakaReconstruction §§6.1–6.3. Those sections characterise injective and surjective coalgebra maps and identify the kernel of a surjective Hopf map with a two-sided Hopf ideal; they state nothing about normal Hopf subalgebras or coinvariants. Either drop "normality, coinvariants" from the comparison (0.1 proves those statements itself), or say that the comparison is with the Hopf-ideal kernel of §6.3 only.

## C04 — The two theorems of `Suggested.lean` ask an implementer for nothing about the roadmap's objects

As computed under R01, each closes in one to three lines from Mathlib and mentions no Hopf algebra. If they are kept as sanity checks on the two helper predicates and on the exponent `m`, say so in their docstrings; otherwise they belong in the README as Checks of 1.1 and 2.3.

## C05 — In 3.2, `v = u` is a choice of ribbon element, not the only one, when `N` is even

"Prove `u = v = Σ_a ζ^(a²) e_a`" reads as if `v` were determined. For even `N` the element `t = x^(N/2)` is a central grouplike with `t² = 1 = g` and `S² = id = Ad_t`, so `u·x^(N/2)` is a second ribbon element by 2.1 (for `N = 2`: `u = x` and the other is `1`). Say "the ribbon element `v = u` (pivot `1`)", which is what the rest of the paragraph uses.

## N01 — Process wording in the README

"The same PR adds…" (Scope and ownership), "in the same PR" and "Original TeX was read" (References), "The new 5.1–5.7 … layer" (supplier contracts) and "This is specification coverage, not a completed proof library" describe the pull request rather than the mathematics; a reader a year from now needs "BraidedFusionAndModularData Layer 5 supplies…".

## N02 — Form of `Suggested.lean`

The module docstring does not say which headline theorems are not statable and why, and the four Lean names (`InMixedCongruenceKernel`, `MixedExponentWellDefined`, `mixedKernel_period_invariant`, `odd_power_square_root`) do not appear in the README sections they belong to (1.1 and 2.3).

## Verified sound

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §§6.1–6.3 | yes, on main | partly | Hopf-ideal kernel of a surjective Hopf map: yes; normality/coinvariants: no (C03) |
| 0.2 | HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2 | yes, on main | yes | rigid `Rep_fd`, R-matrix, `u`, ribbon dictionary |
| 0.2 | BraidedFusionAndModularData §5.1 | yes, this pull request | yes | topologizing subcategories |
| 0.3 | HopfBraidingAndDoubles §§0.1–0.2, 1.1–1.3, 3.1–3.2 | yes | yes | double, centre equivalence, right-leg Drinfeld map |
| 0.3 | BraidedFusionAndModularData §5.4 | yes, this pull request | yes | factorization functor is an equivalence iff `C′ ≃ Vect` |
| 0.3 | NonsymmetricTannakaReconstruction §§1.3, 2.2–2.4 | yes | yes | finite reconstruction, antipode |
| 0.4 | HopfBraidingAndDoubles §§1.1, 2.1 | yes | yes | |
| 1.2 | BraidedFusionAndModularData §§5.1, 5.5–5.6 | yes, this pull request | yes | §5.6: `E′` nondegenerate iff `E` is, for nondegenerate `D` |
| 1.3 | HopfBraidingAndDoubles §§0.2, 3.1–3.2 | yes | yes | supplier's double is `H⊗H*cop`; the Conventions here convert |
| 1.4 | HopfBraidingAndDoubles §3.1 | yes | yes | `dim D(H) = (dim H)²` |
| 2.1 | HopfBraidingAndDoubles §§1.1, 2.1–2.2 | yes | yes | supplier's ribbon element is central (C01) |
| 3.1 | HopfBraidingAndDoubles §3.1 | yes | yes | |
| 3.2 | BraidedFusionAndModularData §§5.6–5.7 | yes, this pull request | yes | prime definition and decomposition |
| 3.2 | ConcreteFusionCategories §2.1 | yes, on main | no | subgroup correspondence and radical not there (R02) |

Adversarial pass:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: pivot and `l` | `t = uv⁻¹` | `t² = u²(uS(u))⁻¹ = uS(u)⁻¹ = g`; Z has `l² = g⁻¹`, `S² = Ad_(l⁻¹)`, `v = ul`, so `l = t⁻¹` | holds | none |
| Conventions: ribbon laws | `k[S₃]`, `R = 1⊗1`, `v` a transposition | `v² = 1 = uS(u)`, `S(v) = v`, `ε(v) = 1`, `Δ(v) = v⊗v`; `v` not central | definition too wide | C01 |
| 0.1 quotient and dimension | `A = 1`; `H = k[C₂×C₂]`, `A = C₂` | `K = H`, 4/1; `K = k[C₂]`, 4/2 = 2; statement elaborates | holds | R01 (state it) |
| 0.2 descent of `R`, `v` | `π` surjective | `π` of a central element is central because `π` is onto; `Q_K = (π⊗π)Q` | holds | none |
| 0.3 Drinfeld-map criterion | Shimizu Thm 1.1 and Thm 4.2; `k[C₂]`, `R = 1⊗1` | Müger centre trivial ⇔ factorizable (categorical); `Q = 1`, `Φ(f) = f(1)·1` not injective, category symmetric | holds | none |
| 0.4 double braiding | line `L_χ` with any `V` | `Q` acts on `L_χ⊗V` by `(χ⊗id)(Q) = Φ_R(χ) = a` | holds | none |
| 0.4 symmetry of `b` | `(χ_a⊗χ_c)(R₂₁R)` | product of four scalars, unchanged by swapping `a`, `c` | holds | none |
| 1.1 matrix ⇔ injective | all-ones on `C₂`; any `b` | det 0, radical `C₂`; injective gives distinct characters, independent rows | holds both ways | R01 (state it) |
| 1.1 well-definedness | `b(x_i^(n_i), x_j) = ζ_j^(n_i m_ij)` | equals 1 iff `n_j ∣ n_i m_ij`; second slot automatic | holds | none |
| Worked example `C₂×C₃` | `M = diag(1,2)`, `n = (2,3)` | kernel: `i₁ ≡ 0 (2)`, `2i₂ ≡ 0 (3)` gives 0; det 2, not a unit mod 6 | holds | none |
| 1.2 quotient theorem | Z Lemma 3.1; `A = ⟨χx⟩ ⊂ D(k[C_N])` | matrix `ζ^(2ij)`; nonsingular iff `N` odd; quotient `k[C_N]` with `ζ^(−2ab)` factorizable iff `N` odd | agrees | R01 (state it) |
| 1.3 evaluation on pairs | `D(k[C_N])`, character `f_(a,b)` | `Φ(f_(a,b)) = χ^a x^b`; `Φ⁻¹(χ^a x^b)(χ^c x^d) = ζ^(ad+bc) = χ_i(g_j)χ_j(g_i)` | holds | none |
| 1.3 centrality on both factors | condition on `H` dualised | `f(g⁻¹hg) = (χ⁻¹fχ)(h)`, so commuting with `H*` follows | holds | none |
| 1.4 dimension | `N = 3` | `(dim H)²/|A| = 9/3 = 3` | holds | none |
| 2.1 dictionary | `k[C₂]`, `R = 1⊗1` | `g = 1`; `t ∈ {1, x}`; ribbon elements `{1, x}`; bijection 2 ↔ 2 | holds with central `v` | C01 |
| 2.2 uniqueness | two pivots `t`, `t′` | `Ad_t = Ad_t′` makes `t′t⁻¹` central grouplike, hence 1; `t²g⁻¹` central grouplike, hence 1 | holds | none |
| 2.3 odd order | `m = 1`; general | `|G| = 1`, `g = 1`, `S² = id`; `σ = σ^(N+1) = (S²)^(N+1) = S²` for `N = n(2m−1)` odd | holds | none |
| 2.4 odd eigenvalues | orders 3 and 5 | `n = 15`, `m = 8`: `λ^(2m) = λ^16 = λ`; `g^(2m) = g·g^15 = g` | holds | none |
| 3.1 Fourier quotient | `δ_j ↦ e_(−j)`; `x^j = Σ ζ^(aj) e_a` | `R = Σ ζ^(aj) e_a⊗e_(−j) = Σ ζ^(−ab) e_a⊗e_b`; inverse flip `ζ^(ab)` | holds | none |
| 3.2 ribbon element | `u = ΣS(R²)R¹` | `Σ ζ^(a²) e_a`; `S(u) = u`; `Δ(v)`: `ζ^((a+b)²) = ζ^(a²+b²)·ζ^(2ab)`; twist `ζ^(−a²)` | holds | C05 |
| 3.2 inverse presentation | `R′ = Σ ζ^(ab)`; supplier's `ℂ^(C₃)` witness | `u′ = Σ ζ^(−a²) e_a = v⁻¹`, twist `ζ^(a²)`; equals HopfBraidingAndDoubles worked example | agrees | none |
| 3.2 `N = 2` | `ζ = −1` | double braiding `(−1)^(−2ab) = 1`; `u = x`; two ribbon elements `x`, `1` | degenerate, ribbon | C05 |
| 3.2 composite `N` | subgroup `dC_N`, `N` odd | restricted form `ζ^(−2d²ab)` on `ℤ/(N/d)`: nondegenerate iff `gcd(d, N/d) = 1` | consistent | R02 (citation) |
| `mixedKernel_period_invariant` | `n_j = 0`; general | `0 ∣ n_i M_ij` forces the added term 0; proved in three lines | true, not a headline | R01, C04 |
| `odd_power_square_root` | `m = 1`; natural subtraction | `g¹ = 1`, `g² = g`; `2m−1 ≥ 1` under `0 < m`; one rewrite | true, not a headline | R01, C04 |

Downstream use: the quotient theorem 1.2 (taken from the Summary; SemisimpleCentralDoubleQuotients and ReducedYetterDrinfeldPrimeRibbonCategories cite §§1.1–1.4), 7 clauses: factorizable `(H,R)` → HopfBraidingAndDoubles §1.1 and Conventions; central grouplike subgroup `A` → Mathlib `GroupLike`, `Subalgebra.center`; quotient `K` → 0.1, Mathlib Hopf quotient; `R_K` → 0.2; characters `Φ_R⁻¹(a)` → 0.4; nonsingular matrix → 1.1; centralizer nondegeneracy → BraidedFusionAndModularData §5.6. In Lean: absent although it elaborates (R01).
Downstream use: the double quotient 1.4 (same consumers), 4 clauses: `D_s(H)` and its `R` → HopfBraidingAndDoubles §3.1 with the Conventions' conversion; central pairs → 1.3; mixed-modulus kernel → 1.1; dimension → 0.1.

Overlap check: read SemisimpleCentralDoubleQuotients, ReducedYetterDrinfeldPrimeRibbonCategories, FiniteGroupDoubleSubcategories (open; each cites this roadmap's sections and restates none), HopfBraidingAndDoubles and BraidedFusionAndModularData (main; scope sections); nothing shared. QuasiHopfAlgebrasAndTwists was not read beyond its title.

Dependency check output: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)` (no UPWARD or CYCLE line).

- Source locators checked against the text: 10 (Z Definition 2.6, Theorem 2.5, §2.1, §3 opening, Lemma 3.1, Lemma 3.2, Corollary 3.3, Propositions 3.4 and 3.5, Theorem 3.7; S Theorem 1.1 with its introduction and Theorem 4.2; LW Definition 4.19).
- Library declarations opened at the pin: Mathlib `Ideal.IsHopfIdeal` and the quotient `HopfAlgebra` instance (`Mathlib/RingTheory/HopfAlgebra/Quotient.lean`), `GroupLike` group instance (`Mathlib/RingTheory/HopfAlgebra/GroupLike.lean`), `linearIndep_groupLikeVal` (`Mathlib/RingTheory/Coalgebra/GroupLike.lean`); Tau Ceti `TauCeti.HopfIdeal` (`TauCeti/Algebra/HopfAlgebra/HopfIdeal/Basic.lean`).
- Cross-roadmap citations resolved: 14 rows above; 12 state what is used, 1 partly, 1 not.
- Automatic checks: all passed at this head; `Suggested.lean` elaborates with `sorry` as the only warning.
- Elaborated types of the four declarations compared with the README: no binder lost; the README names none of them (N02).
- One-tactic probe: `odd_power_square_root` closes with one `rw`; `mixedKernel_period_invariant` with three tactics.
- Headline probes: four statements (0.1 dimension, 1.1 matrix criterion, 1.2, 2.3) elaborated on probe copies.
- Pull request text read against the head: 14 targets, 2 admitted signatures, 7 supplier sections all as described; no sentence contradicted.

Source independence: 10 passages compared with 3 sources (Z, S, LW), none shared; largest share Z, about 17 of 20 locators; contents compared with Z: independent (Layers 0 and 3 have no counterpart section; Layer 2 draws on Z §2.1 and the second half of §3, Layer 1 on the first half; no dependency forces Layer 1 before Layer 2).

Research link: Layers 0–2 are the general method of Zhou (arXiv 2024) for building non-semisimple modular tensor categories from quotients of Drinfeld doubles, resting on Shimizu's non-degeneracy theorem and Laugwitz–Walton's centralizer and prime-decomposition theorems; this rests on the README's sources, which I read.

Scope: mainstream mathematics — Hopf algebras and braided finite tensor categories. Headline source Zhou, arXiv:2403.02643v2 (Crossref records J. Algebra 662 (2025) 832–851; text not read), with refereed notions: Kauffman–Radford, J. Algebra 159 (1993), and Schneider, Proc. AMS 129 (2001), as the sources' bibliographies give them; EGNO, AMS 2015. No cited author matches the pull request's author.

## Not verifiable

- The published version of Z (Journal of Algebra): paywalled; only arXiv v2, which the README cites, was read.
- The TeX labels `thm:factor-tricen` (S) and `def:prime` (LW): the TeX sources could not be read; matched to Theorem 4.2 and Definition 4.19 by content.
- Schneider's Proc. AMS paper (the Hopf-to-categorical factorization comparison of 0.3): not opened; the README states that its proof is a target and not read. Shimizu's introduction attributes the comparison to its Theorem 4.3.
- The EGNO section numbers in the References are attached to no target and were not checked.

## Source issues

- **Misprint** in Z at the proof of Proposition 3.4, printed page 14: the source says that `g^m` lies in the set of grouplikes parametrising ribbon elements; it should be `g^(−m)`, since that set requires `l² = g⁻¹` and the statement itself gives `g^(−m)u`; affects nothing.
- **Gap** in Z at the proof of Theorem 3.6, printed page 15: the source says the quotient of the double has the same grouplikes as `H`, contains `H`, and so has trivial central grouplikes, calling this definitional; it should prove the embedding and that no new central grouplikes arise; affects the proof.
- **Misprint** in Z at Theorem 3.6, printed page 15: the source labels two of its three hypotheses (ii); the third should be (iii); affects nothing.

## For the human reviewers

- The main source Z was read as arXiv:2403.02643v2; Crossref records a Journal of Algebra 662 (2025) version under a different title, which could not be read, so its numbering was not compared with the README's locators.
