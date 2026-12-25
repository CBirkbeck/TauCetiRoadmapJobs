# Review of HopfCentralQuotients (pull request #6845 at 99b4b78)
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (`Suggested.lean` now states the matrix criterion, the quotient dimension, the quotient factorizability theorem and the odd-order ribbon criterion on the actual Hopf carriers, and 3.2 proves the subgroup description itself and cites the radical where it is stated), and the mathematics of all fourteen sections and of the four Lean statements was recomputed and agrees with the sources. There are three small corrections and two format notes, none blocking. One question is left for a human: which journal article is the published version of the main source.

## C01 — The four Lean theorems are stated over an arbitrary field, while the Conventions fix an algebraically closed field of characteristic zero

A reader comparing `RMat.isFactorizable_quotient_iff` (line 98 of `Suggested.lean`) with 1.2 finds `[Field k]` and nothing more, where the Conventions say "Fix an algebraically closed field k of characteristic zero" and the source (Z, Convention 1.1) assumes the same; nothing says which generality is meant. The wider statements are true. For 1.2: `Φ_R(fχ) = Φ_R(f)Φ_R(χ)` for a character `χ`, so `Φ_R⁻¹` carries `H(k[A])⁺` to `H∨(k[A′])⁺` with `A′ = {χ_a}`, and `K` is factorizable iff `K∨ ∩ H∨(k[A′])⁺ = 0`. If `a ≠ 1` lies in the radical, `χ_a − ε` is a nonzero element of that intersection; if the radical is trivial, `|A|` is invertible, translation by `A` grades `H∨` by `A`, multiplication by `χ_c` shifts the grading simply transitively, and the intersection is zero. No hypothesis on `k` is used. The dimension formula is the Nichols–Zoeller freeness, and 2.3 uses only `S⁴ = Ad_g` and the square-root dictionary; `det_bicharMatrix_ne_zero_iff` is linear independence of distinct characters. Either add one sentence to the Conventions or the module docstring saying that these four statements are made over an arbitrary field, where they hold, or add `[IsAlgClosed k] [CharZero k]` to the three Hopf statements.

## C02 — The module docstring's list of what is not stated leaves out 1.3–1.4 and 2.1, 2.2, 2.4

The docstring (lines 15–18) names §§0.2–0.4, the subcategory identifications of 1.2 and §§3.1–3.2 as not stated. Sections 1.3 and 1.4 are also absent and lack the same carrier (no Drinfeld double at the pins: no such declaration in the pinned Mathlib or Tau Ceti). Sections 2.1, 2.2 and 2.4 are absent although `RMat`, `RMat.g` and `RMat.IsRibbon` suffice to state them (2.4 as: `Algebra.adjoin` of the family is `⊤`, each `S²(z_i) = λ_i z_i` with `orderOf λ_i` odd, central grouplikes trivial, hence a unique `v` with `r.IsRibbon v`). Add 1.3–1.4 to the double clause, and either say that 2.3 stands for the ribbon criteria of Layer 2 or state 2.4 beside it.

## C03 — `metadata.toml` has no `core = true` line

The file is `topic = "math.QA"` alone. The roadmap is algebra (finite-dimensional Hopf algebras and their representation categories), and its suppliers HopfBraidingAndDoubles, BraidedFusionAndModularData, ConcreteFusionCategories and NonsymmetricTannakaReconstruction, all `math.QA`, carry `core = true`. Without the key, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — In 1.1 the letter `i` names both the tuple and its index

"the set of i with Σ_i i_i m_ij≡0 modulo n_j" (1.1): write the tuple as `(i_1, …, i_r)` or with another letter, as the third worked example does with `a_i`.

## N02 — FiniteTensorAndExactModuleCategories is named as a supplier with no section and is cited by no section here

The Summary and the supplier contracts say it "supplies its finite models, adjoints, Deligne products and projective-weighted FP dimension", but no `*Needs:*` line of this roadmap cites it; it enters only through BraidedFusionAndModularData §§5.1–5.7. Either say that it is used through that layer, or name the sections (§§0.1–0.5) where a target here uses them.

## Verified sound

Previous findings at this head:

- R01 (no headline in `Suggested.lean`): repaired. Lines 83–121 state `det_bicharMatrix_ne_zero_iff`, `finrank_quotient_augIdeal_mul_card`, `RMat.isFactorizable_quotient_iff`, `RMat.isRibbon_of_odd_card`; the two former helper theorems are gone; the docstring names what is not stated (C02 for its omissions).
- R02 (subgroup classification taken from a supplier that lacks it): repaired. 3.2 now reads "Prove that the tensor full subcategories of this pointed category … are exactly the spans of the simple objects indexed by the subgroups of C_N" and cites ConcreteFusionCategories §2.2 for the radical; that section states "Identify the Müger centre with rad(b_q)".
- C01 (centrality): repaired ("use v central, v²=uS(u), …"; 2.1 "the five ribbon laws (centrality, …)"). C02 (TeX labels): repaired, printed numbers throughout. C03 (normality comparison): repaired ("Compare the augmentation ideal with the two-sided Hopf-ideal kernel … §6.3"). C04: moot, theorems removed. C05: repaired ("the ribbon element v=u … with pivot 1"). N01, N02: repaired.

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §§6.1–6.3 | yes, main | yes | §6.3: kernel of a surjective Hopf map is a two-sided Hopf ideal |
| 0.2 | HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2 | yes, main | yes | rigid `Rep_fd`, R-matrix with braiding `τ∘R`, `u`, ribbon dictionary with twist `v⁻¹` |
| 0.2 | BraidedFusionAndModularData §5.1 | yes, this pull request | yes | topologizing subcategories, centralizers |
| 0.3 | HopfBraidingAndDoubles §§0.1–0.2, 1.1–1.3, 3.1–3.2 | yes, main | yes | supplier's Drinfeld map is the right-leg one; Conventions here compare |
| 0.3 | BraidedFusionAndModularData §5.4 | yes, this pull request | yes | factorization functor an equivalence iff `C′ ≃ Vect` |
| 0.3 | NonsymmetricTannakaReconstruction §§1.3, 2.2–2.4 | yes, main | yes | finite case, bialgebra reconstruction, antipode, both duals |
| 0.4 | HopfBraidingAndDoubles §§1.1, 2.1 | yes, main | yes | |
| 1.2 | BraidedFusionAndModularData §§5.1, 5.5–5.6 | yes, this pull request | yes | §5.6: for nondegenerate `D`, `E′` nondegenerate iff `E` is |
| 1.3 | HopfBraidingAndDoubles §§0.2, 3.1–3.2 | yes, main | yes | supplier's double is `H⊗H*cop`; conversion stated in the Conventions |
| 1.4 | HopfBraidingAndDoubles §3.1 | yes, main | yes | `dim D(H) = (dim H)²` |
| 2.1 | HopfBraidingAndDoubles §§1.1, 2.1–2.2 | yes, main | yes | central ribbon element, `S² = Ad_u` |
| 3.1 | HopfBraidingAndDoubles §3.1 | yes, main | yes | |
| 3.2 | BraidedFusionAndModularData §§5.6–5.7 | yes, this pull request | yes | splitting off a nondegenerate subcategory; prime |
| 3.2 | ConcreteFusionCategories §§2.1–2.2 | yes, main | yes | quadratic form; Müger centre is `rad(b_q)` |

Adversarial pass:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 quotient, dimension | `A = 1`; `k[C₂×C₂]`, `A = C₂`; `D(k[C_N])`, `A = ⟨χx⟩` | `K = H`; 4/2 = 2; `N²/N = N` | holds | none |
| 0.2 descent of `R`, `v` | surjective `π` | image of a central element central; `Q_K = (π⊗π)Q` | holds | none |
| 0.3 Drinfeld-map criterion | `k[C₂]`, `R = 1⊗1`; Z §2.1, S Thm 4.2 | `Φ(f) = f(1)·1`, rank 1 of 2; category symmetric | holds | none |
| 0.4 characters, double braiding | line `L_a` with any `V` | `(χ_a⊗id)(Q) = Φ_R(χ_a) = a`; `(χ_a⊗χ_c)(Q) = χ_c(a)`, symmetric | holds | none |
| 1.1 matrix, radical | all-ones on `C₂`; `C₂×C₃`, `M = diag(1,2)` | det 0, radical `C₂`; kernel 0 but det `M = 2`, non-unit mod 6 | holds both ways | N01 |
| 1.1 well-definedness | `b(x_i^(n_i), x_j)` | `ζ_j^(n_i m_ij) = 1` iff `n_j ∣ n_i m_ij`; other slot automatic | holds | none |
| 1.2 quotient theorem | `D(k[C_N])`, `A = ⟨χx⟩`, `N = 2, 3` | matrix `ζ^(2ij)`: all ones for `N=2` (singular), nonsingular for `N=3`; quotient `Q = 1` resp. `ζ^(−2ab)` | agrees with Z Lemma 3.1 | none |
| 1.2 over any field | radical element `a`; trivial radical | `χ_a − ε ∈ K∨ ∩ H∨(k[A′])⁺`; graded shift gives intersection 0 | holds for every field | C01 |
| 1.3 central pairs | `(χa)h(χa)⁻¹` | `χ⇀(aha⁻¹)↼χ⁻¹ = h` iff `χ⇀h↼χ⁻¹ = a⁻¹ha`; evaluation `χ_i(a_j)χ_j(a_i)` | iff holds | none |
| 1.4 dimension | `N = 3` | `9/3 = 3` | holds | none |
| 2.1 dictionary | `t = uv⁻¹`; `k[C₂]`, `R = 1⊗1` | `(ut⁻¹)² = u²g⁻¹ = uS(u)`; Z: `l² = g⁻¹`, `v = ul`, so `l = t⁻¹`; 2 ribbon elements ↔ 2 roots | holds | none |
| 2.2 uniqueness | pivots `t`, `t′` | `t′t⁻¹` and `t²g⁻¹` central grouplike, hence 1 | holds | none |
| 2.3 odd order | `m = 1`; general; `m = 0` in Lean | `g = 1`, `S² = id`; `τ = σS⁻²` has `τ² = 1 = τ^(n(2m−1))`, so `τ = 1`; `2·0−1 = 0 ≠ |G(H)| ≥ 1`, vacuous | holds | none |
| 2.4 odd eigenvalues | orders 3 and 5 | `n = 15`, `m = 8`: `λ^16 = λ`, `g^16 = g` | holds | none |
| 3.1 Fourier quotient | `δ_j ↦ e_(−j)`, `x^j = Σ ζ^(aj)e_a` | `R = Σ ζ^(−ab) e_a⊗e_b`; double braiding `ζ^(−2ab)`; `(R₂₁)⁻¹ = Σ ζ^(ab)` | holds | none |
| 3.2 ribbon, radical, subgroups | `u = ΣS(R²)R¹`; `N = 2`; `B = dC_N` | `u = Σ ζ^(a²)e_a`; `ζ^((a+b)²) = ζ^(a²+b²)ζ^(2ab)`; `N=2`: braiding 1; restricted form nondegenerate iff `gcd(d, N/d) = 1` | holds | none |
| `RMat` against the supplier | leg maps unfolded | `comul_left = R₁₃R₂₃`, `comul_right = R₁₃R₁₂`, `Δᵒᵖ(h)R = RΔ(h)`; identical to HopfBraidingAndDoubles' file | agrees | none |
| `RMat.u`, `Q`, `drinfeldMap` | pure tensor `a⊗b` | `u = S(b)a`; `Q = R₂₁R`; `f ↦ (f⊗id)(Q)` | match the Conventions | none |
| `det_bicharMatrix_ne_zero_iff` | trivial `A`; all-ones on `C₂`; any field | `[1]`, injective; det 0, not injective; distinct characters independent | holds | C01 |
| `finrank_quotient_augIdeal_mul_card` | `A = ⊥`; `k[C₂×C₂]`, `A = C₂` | `4·1 = 4`; `2·2 = 4` | holds | C01 |
| `RMat.isFactorizable_quotient_iff` | `A = ⊥`; `D(k[C₂])`, `A = ⟨χx⟩` | `K = H`, det `[1] ≠ 0`; `Q_K = 1` not bijective, det 0 | holds | C01 |
| `RMat.isRibbon_of_odd_card` | `m = 1`, `n = 1` | `G(H) = 1`, `g = 1`, `S² = id`, `v = u` central, unique | holds | C01 |

Downstream use: the quotient theorem 1.2 (from the Summary; SemisimpleCentralDoubleQuotients and ReducedYetterDrinfeldPrimeRibbonCategories cite §§1.1–1.2), 7 clauses: factorizable `(H,R)` → HopfBraidingAndDoubles §1.1 and Conventions, `RMat.IsFactorizable`; central subgroup `A` → Mathlib `GroupLike`, `Subalgebra.center`; `K` → 0.1, `augIdeal`, Mathlib quotient Hopf instance; `R_K` → 0.2, hypothesis `hrK`; `Φ_R⁻¹(a)` → 0.4; nonsingular matrix → 1.1; centralizer nondegeneracy → BraidedFusionAndModularData §5.6. In Lean: present, elaborates; the two-sided and Hopf-ideal properties of `augIdeal A` are instance hypotheses that 0.1 proves.
Downstream use: the double quotient 1.4 (same consumers cite §§1.3–1.4), 4 clauses: `D_s(H)` and `R_s` → HopfBraidingAndDoubles §3.1 with the Conventions' conversion; central pairs → 1.3; mixed-modulus kernel → 1.1; dimension → 0.1. In Lean: not statable, no double carrier at the pins (C02 for the docstring).

Overlap check: read SemisimpleCentralDoubleQuotients, ReducedYetterDrinfeldPrimeRibbonCategories, FiniteGroupDoubleSubcategories (open), HopfBraidingAndDoubles and BraidedFusionAndModularData (main; Layer 5 of the latter at this pull request's head); nothing shared: the first two cite this roadmap's §§0.1–2.4 and restate none, the R-matrix and double stay with HopfBraidingAndDoubles, centralizers with BraidedFusionAndModularData. QuasiHopfAlgebrasAndTwists was read by title only.

Dependency check output: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.

- Source locators checked against the text: 13 (Z Convention 1.1, §2.1, Theorem 2.5, Definition 2.6, §3 opening, Lemma 3.1, Lemma 3.2, Corollary 3.3, Propositions 3.4 and 3.5, Theorem 3.7; S introduction on Schneider and Theorem 4.2; LW Definition 4.19 with Corollary 4.20).
- Library declarations opened at the pin: Mathlib `GroupLike` with its `Group` instance (`Mathlib/RingTheory/HopfAlgebra/GroupLike.lean`), `Ideal.IsHopfIdeal` and the quotient `HopfAlgebra` instance (`Mathlib/RingTheory/HopfAlgebra/Quotient.lean`); no R-matrix, factorizability predicate or Drinfeld double for Hopf algebras in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 14 rows above, all state what is used.
- Automatic checks: all passed at this head and reproduced; `Suggested.lean` elaborates with `sorry` as the only warning (four).
- Elaborated types of the twelve declarations compared with the README: no binder lost; generality differs from the Conventions in the field only (C01).
- One-tactic probe: `simp`, `rfl`, `infer_instance`, `exact?` and `aesop` close none of the four theorems.
- Pull request text read against the head: 14 targets, four Lean statements, restated `RMat`, sources as described; no sentence contradicted.
- Filed text: none found.

Source independence: 19 passages compared with 3 sources (Z, S, LW), none shared; largest share Z, 17 of 20 locators; contents compared with Z: independent (Layers 0 and 3 have no counterpart section; Layer 1 draws on the first half of Z §3, Layer 2 on Theorem 2.5 of §2.1 and the second half of §3; no dependency forces Layer 1 before Layer 2).

Research link: Layers 0–2 are the general method of Zhou (arXiv 2024) for building non-semisimple modular tensor categories as central quotients of Drinfeld doubles, resting on Shimizu's non-degeneracy theorem (arXiv 2016) and Laugwitz–Walton's centralizer and prime-decomposition results (arXiv 2020); this rests on the README's sources, which were read.

Scope: mainstream mathematics — Hopf algebras and braided finite tensor categories. Headline source K. Zhou, arXiv:2403.02643v2; Crossref lists Commun. Contemp. Math. 29 (2025) and J. Algebra 662 (2025) 832–851 by this author (texts not read). Notions: Schneider, Proc. AMS 129 (2001); EGNO, AMS 2015. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of Z: paywalled; only arXiv v2, which the README cites, was read.
- Schneider's Proc. AMS paper (the Hopf-to-categorical comparison of 0.3, and the isomorphism of grouplikes of `H∨` with central grouplikes in 0.4): not opened; S's introduction attributes the comparison to its Theorem 4.3, and the README makes the proof a target.
- The EGNO section numbers in the References are attached to no target and were not checked.

## Source issues

- **Misprint** in Z at the proof of Proposition 3.4, printed page 14: the source says that `g^m` lies in the set of grouplikes parametrising ribbon elements; it should be `g^(−m)`, since that set requires `l² = g⁻¹` and the statement gives `g^(−m)u`; affects nothing.
- **Gap** in Z at the proof of Theorem 3.6, printed page 15: the source says the quotient of the double has the grouplikes of `H`, contains `H`, and so has trivial central grouplikes, by definition; it should prove the embedding and that no new central grouplikes arise; affects the proof.
- **Misprint** in Z at Theorems 3.6 and 3.7, printed pages 15–16: the source labels two of the three hypotheses (ii) in each; the third should be (iii); affects nothing.
- **Misprint** in Z at the proof of Theorem 3.6, printed page 15: the source refers to the proof of Lemma 3.5; it should be Proposition 3.5; affects nothing.

## For the human reviewers

- The main source Z was read as arXiv:2403.02643v2. Crossref lists two 2025 articles by its author on this subject (Commun. Contemp. Math. 29; J. Algebra 662, 832–851); which is the published version was not settled and its numbering was not compared with the README's locators.
