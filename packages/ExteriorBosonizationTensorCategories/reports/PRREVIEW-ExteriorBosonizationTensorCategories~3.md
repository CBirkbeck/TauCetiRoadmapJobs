# Review of ExteriorBosonizationTensorCategories (pull request #6871 at 494fb51)
**Verdict:** accepted

**Summary.** Accepted: no finding. All six findings of the previous review are repaired at this head (the rank-zero classification, the rank-n exterior Hopf monoid, the three duplications and the missing E(n) headlines in `Suggested.lean`), and the statements were recomputed, including the new rank-zero sentences and the substitution `J = T_(−L)` in the supplier's twist convention. Three small corrections and two format notes, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — "Laycle" and "quasibraiding" are used in 4.3 and in the Summary without a definition or a locator.

Section 4.3 (lines 352–353) asks to "construct the laycles of T_A and quasibraidings of R_A", and the layer guide of the Summary (line 23) speaks of "marked laycle operations". Both words are coinages of [PSV] and are defined nowhere in the README, in a supplier or in the pinned libraries, so an implementer cannot write the two natural families 4.3 asks for without opening the paper and finding the definitions. They are [PSV] Definition 2.1 (a laycle: a natural family `T_X,Y : X⊗Y → X⊗Y` with the lazy-cocycle identities) and Definition 2.13 (a quasi-braiding); the group that carries the mixed operation is the one of Proposition 2.23, stated there for a small monoidal category. Define the two notions in a sentence each where 4.3 first uses them, with these locators, and let the Summary say "tagged twist and quasi-braiding operations", which is what Layer 4 computes.

## C02 — The module docstring of `Suggested.lean` says the file holds "actual exterior algebras", and it holds none.

The docstring (line 14) reads "These are actual exterior algebras, linear endomorphisms and tensor-algebra elements." At this head no declaration mentions `ExteriorAlgebra`: the carriers are endomorphisms of an arbitrary module, elements of `H ⊗ H` for an arbitrary algebra `H` with the sign relations, and the presented algebra `E k n`. The sentence describes an earlier state of the file. Say instead what is there: the generator-action structure of 1.1, tensor elements over an arbitrary algebra satisfying the relations, and the presented algebra of 0.2.

## C03 — The Frobenius–Perron dimension of 2.3 is cited as "[EGNO] Chapter 6", whose definition assumes an algebraically closed field.

Section 2.3 (lines 195–197) gives `Σ dim S_ε · dim P_ε = 2^(n+1)` with the locator "[EGNO] Chapter 6". The definition is [EGNO] Definition 6.1.7, equation (6.2), and the value for a Hopf algebra is Example 6.1.9; the book works over an algebraically closed field, while the Conventions here impose no algebraic closure. The formula is right as stated (2·2^n), and the definition applies because 2.1 proves both simple modules absolutely simple; the text would say so in a clause and give the exact locator, so that a reader does not take the book's standing hypothesis for one of this roadmap.

## N01 — The module docstring names two headlines as not statable; the orbit classification of 4.2 and the module equivalence of 1.1 lack carriers in the same way.

The classification of marked orbits needs the Hopf structure on E(n) and the supplier's twist equivalence, and the equivalence with internal modules needs the graded ambient of HopfologicalAlgebra §7.3; one more sentence in the docstring would say so.

## N02 — Thirteen declarations of `Suggested.lean` are named nowhere in the README.

The README names `ERel`, `E`, `E.c`, `E.x`, `E.finrank` and `E.monodromy_central_iff` only; `tensor_relations` (1.2), `twist_mul` (3.1), `flipped_rMatrix_mul` (3.2) and `monodromy` (3.4) and the definitions they use could be named at those sections, so that a prose statement can be matched to its formal one.

## Verified sound

The previous review's findings at this head:

- R01 (classification false at n = 0): repaired. 3.2 now reads "For n ≥ 1, prove every quasitriangular structure of E(n) is exactly one R_A" and "At n = 0 … exactly 1⊗1 and R_0"; the Check of 3.2 and the last sentences of 4.2 and 4.3 follow.
- R02 (rank-n exterior Hopf monoid unowned): repaired. 0.1 now constructs "the exterior Hopf monoid `CategoryTheory.HopfObj` on this same algebra" with the cancellation Check; 0.3 and 1.1 list §0.1.
- R03 (two owners with TriangularHopfClassification): repaired. Scope and ownership states the ownership, and the head of the open TriangularHopfClassification cites §0.1 and §0.2 here on its needs lines and in its supplier contracts.
- R04 (twist equivalence not cited): repaired. 4.1 opens "Consume QuasiHopfAlgebrasAndTwists §§2.1–2.2 and 3.2" and substitutes `J = T_(−L)`.
- R05 (basis and symplectic basis in the pinned libraries): repaired. 0.1 and 4.2 cite the declarations; a "From Tau Ceti" contract is added.
- R06 (no theorem about E(n) in Lean): repaired. `ERel`, `E`, `E.c`, `E.x`, `E.finrank`, `E.monodromy_central_iff` are declared and elaborate.
- C01–C04, N01–N03: all applied (`monodromy` is marked as the corollary; [CC] at version 2; printed numbers of [PSV]; [EGNO] locators in Layers 1–2; the ledger sentence is gone; docstrings added; "Frobenius–Perron dimension").

Supplier citations of the sections the change adds:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HopfologicalAlgebra §7.3 | yes, on main | yes | bicharacter-graded ambient with the super case `G = ℤ/2`; Hopf algebras there are `CategoryTheory.HopfObj` |
| 0.3 | HopfologicalAlgebra §7.3 | yes, on main | yes | Radford–Majid bosonization; its convention `Δd = d⊗1 + K⊗d`, `Sd = −K⁻¹d`; input object now §0.1 here |
| 1.1 | HopfologicalAlgebra §7.3 | yes, on main | yes | monoidal equivalence of internal modules with modules over the bosonization |
| 1.2 | HopfBraidingAndDoubles §0.1 | yes, on main | yes | all-module and finite-module tensor and rigid comparison |
| 1.3 | HopfBraidingAndDoubles §0.1 | yes, on main | yes | finite Hopf-module category, exact and rigid |
| 3.2 | HopfBraidingAndDoubles §1.1 | yes, on main | yes | `Δᵒᵖ(h) = RΔ(h)R⁻¹`, `(Δ⊗id)R = R₁₃R₂₃`, `(id⊗Δ)R = R₁₃R₁₂`; triangular means `R₂₁R = 1` |
| 3.3 | HopfBraidingAndDoubles §§1.1–1.2 | yes, on main | yes | braiding `x⊗y ↦ Σ b_i y⊗a_i x`; recovery from the regular module for finite-dimensional `H` |
| 4.1 | QuasiHopfAlgebrasAndTwists §§2.1–2.2, 3.2 | yes, on main | yes | `Δᴶ = J⁻¹ΔJ`, twist equation `(id⊗Δ)(J)(1⊗J) = (Δ⊗id)(J)(J⊗1)`, `Rᴶ = (J₂₁)⁻¹RJ`, braided equivalence |

Adversarial table (values computed by hand at this head; the rank 0–3 machine computations of the previous review cover the formulas this head leaves unchanged, and each was re-derived below where a remark or a new sentence touches it):

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 0.1 super Hopf monoid; Check | `Δ(d)² ` with `Δd = d⊗1 + 1⊗d` | super: `d⊗d − d⊗d = 0`; ordinary: `2d⊗d ≠ 0` when 2 ≠ 0 | holds | none |
| 0.2 presentation, `E.finrank` | n = 0: `k[c]/(c²−1)`; n = 1; characteristic 2 | 2; 4; in characteristic 2 commutative, still `2·2^n` | holds, also without 2 ≠ 0 | none |
| 0.2 "primitive generators impossible" | `d` primitive, `d² = 0`, ordinary tensor | `Δ(d)² = 2d⊗d ≠ 0` | true for n ≥ 1 | none |
| 0.3 antipode | `x + S(x)c = 0` | `S x = −xc = cx`; `S²x = S(x)S(c) = cxc = −x`; `S⁴ = id` | holds | none |
| 0.3 map `x ↦ dc` | supplier convention `Δd = d⊗1 + c⊗d`, `Sd = −cd` | `Δ(dc) = dc⊗c + 1⊗dc`; `(dc)² = 0`; `S(dc) = −d = c·dc` | holds | none |
| 1.1 `D = XP` | relations | `D² = −X²P² = 0`; `PD = −DP`; `X = DP` | holds | none |
| 1.2 tensor rule, duals | `D(v⊗w) = X(Pv⊗Pw)` | `Dv⊗w + Pv⊗Dw`; left dual `(PX)* = X*P*`; `S⁻¹x = xc`, right dual `P*X*` | holds | none |
| 2.1 radical, simples | `J^(n+1)`, `E/J` | 0; `k[C₂]`, two characters `c ↦ ±1` since 2 ≠ 0 | holds | none |
| 2.2 layers, Cartan matrix | n = 2; n = 0; n ≥ 1 | `S_+, 2S_-, S_+`; identity; `Σ_(r even) binom(n,r) = 2^(n−1)`; 4 + 4 = 8 | holds | none |
| 2.3 Frobenius–Perron dimension, Ext¹ | `Σ 1·2^n` over two simples; first layer of `P_ε` | `2^(n+1) = dim E(n)`; n copies of `S_(−ε)`; n = 0 gives 0 | holds | C03 |
| 3.1 elementary twists | `t = x_i⊗cx_j`, `t' = x_k⊗cx_l` | `tt' = −x_ix_k⊗x_jx_l = t't`; `t² = 0`; so `T_AT_B = T_(A+B)` | holds, any algebra with the relations | none |
| 3.1 determinant expansion, Check | s = 2 | `(−1)^1 det A · x₁x₂⊗c²x₁x₂ = −det A`; `x_jc = −cx_j` flips degree one | holds; equals [PSV] (3.10) | none |
| 3.2 exhaustivity | n = 0: bicharacters of `C₂`; n ≥ 1: `R = 1⊗1` | two (`1⊗1`, `R_0`); `Δᵒᵖx = x⊗1 + c⊗x ≠ Δx` | holds as now stated | none |
| 3.2 product formulas | `R₀² = 1`, `R₀(u⊗v)R₀ = −uc⊗vc` for u, v anticommuting with c | `R₀·flip(t_ij)·R₀ = −t_ji`, so `(R_A)₂₁R_B = T_(B−Aᵀ)` | holds | none |
| 3.3 pseudosymmetry | types of both composites; (3.13) from (3.14) | both `X⊗Y⊗Z → Z⊗Y⊗X`; `(R_A⁻¹)₃₁ = (R_Aᵀ)₁₃`, B = Aᵀ, C = A | holds; equals [PSV] (3.7), (3.14) | none |
| 3.4 centrality, `E.monodromy_central_iff` | `[1⊗c, x_i⊗cx_j]`; n = 0, 1; characteristic 2 | `2x_i⊗x_j`; both sides true; without 2 ≠ 0 `signR = 0` and the iff fails, hypothesis present | holds | none |
| 4.1 substitution `J = T_(−L)` | supplier `Rᴶ = (J₂₁)⁻¹RJ` | `(T_L)₂₁·R_A·T_(−L) = (T_L)₂₁R_(A−L) = R_(A−L−Lᵀ)`; lazy, so both orders of the twist equation hold | holds | none |
| 4.1 automorphisms | `α_M(x_i) = Σ_j M_ji x_j` | `α_Mα_N = α_(MN)`; `(α⊗α)R_A` has matrix `MAMᵀ`; extra term `λ(1−c)` excluded by `cx = −xc`; n = 0 trivial group | holds; agrees with [CC] §1.2 under `t = Mᵀ` | none |
| 4.2 orbits | invariants; n = 0, 1, 2 | `A ~ A − (L+Lᵀ)`, `A ~ MAMᵀ`: rank of `A − Aᵀ`; 1, 1, 2 orbits; at n = 0 `Rᴶ = R` on commutative `k[C₂]`, so `1⊗1` stays outside | holds | none |
| 4.3 group laws | `R_A*R_B*R_C`; `R_A*R_(Aᵀ)`; product `(A,ε)(B,δ) = (σ^δ(A)+B, ε+δ)`, `σ(A) = −Aᵀ` | both bracketings `R_(A+C−Bᵀ)`; `T_0`; all four laws reproduced | holds; equals [PSV] Remark 3.16 | C01 |
| 4.3 rank-zero `T_a` | values on characters `(±1, ±1)` of `C₂×C₂` | 1, 1, 1, a; a = 1 gives `1⊗1`, a = −1 gives `R_0`; invertible iff a ≠ 0 | holds; equals [PSV] Example 2.24 | none |
| `tensor_relations`, `twist_mul`, `flipped_rMatrix_mul` | one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`) | none closes | not padding | N02 |
| `monodromy` | proved in the file from `flipped_rMatrix_mul` at B = A | marked as the corollary in its docstring | sanity check, kept | none |

- Downstream use: "E(n) has dimension `2^(n+1)`", 2 clauses: the presented algebra → 0.2 (`E`, in Lean); the basis `c^r x_P` → 0.1 with Mathlib `Module.Basis.ExteriorAlgebra`. Stated in Lean as `E.finrank`; it elaborates with no hidden hypothesis.
- Downstream use: "for n ≥ 1 the quasitriangular structures of E(n) are exactly the R_A; at n = 0 exactly `1⊗1` and `R_0`", 4 clauses: Hopf structure → 0.3; R-matrix notion → HopfBraidingAndDoubles §1.1; R_A → 3.1–3.2; exhaustivity → 3.2. Not statable at the pins (no Hopf structure on `E`, no R-matrix carrier in the pinned Tau Ceti); the docstring says so.
- Downstream use: "the braiding of R_A is pseudosymmetric, and symmetric exactly when A is", 4 clauses: module category → 1.1–1.3 on §0.1 and HopfologicalAlgebra §7.3; braiding → HopfBraidingAndDoubles §§1.1–1.2; mixed identity → 3.3; centrality → 3.4, in Lean as `E.monodromy_central_iff` (elaborates; needs `(2 : k) ≠ 0`, which the README has).
- Source locators checked against the text: 19. PSV (lines 270, 393, 443–470, 626–741): Definitions 2.1, 2.13, 3.9, Propositions 2.23, 3.10, 3.15, Example 2.24, Remark 3.16, (3.8)–(3.12), (3.14). CC version 2 (lines 189–400): §1.2, Proposition 1.1, Proposition 2.4, Theorem 2.9. EGNO (lines 5230, 5239, 6141, 6526, 13096): Example 5.5.8 and Exercise 5.5.9 on printed pages 100–101, Definition 6.1.7, Exercise 6.5.10(i), Exercise 8.25.15.
- Library declarations opened at the pin: `Mathlib/LinearAlgebra/ExteriorAlgebra/Basis.lean` (`Module.Basis.ExteriorAlgebra`, `basis_mul_of_disjoint`, `basis_mul_of_not_disjoint`), `ExteriorAlgebra/Basic.lean` (`ι_sq_zero`, `ι_add_mul_swap`, `map`, `map_comp_map`), `ExteriorAlgebra/BaseChange.lean` (`baseChangeEquiv`), `CliffordAlgebra/Conjugation.lean` (`involute`, `involute_involutive`), `CliffordAlgebra/Grading.lean` (`evenOdd`), `CategoryTheory/Monoidal/Hopf_.lean` (`HopfObj`), `Algebra/SkewMonoidAlgebra/`; `TauCeti/LinearAlgebra/BilinearForm/SymplecticBasis.lean` (`IsAlt.exists_basis_toMatrix_eq_J`, `IsAlt.finrank_ker_mod_two`). No R-matrix, quasitriangular or bosonization carrier in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: 8 on main (table above); TriangularHopfClassification and ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras read at the heads of their open pull requests.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else. Elaborated signatures compared with the README statements: no binder lost; `E.finrank`, `twist_mul` and `tensor_relations` carry no hypothesis on 2 and are true without it.
- The title and description were read against the head: they say the pull request adds the roadmap, five admitted signatures, the rank-zero count and the suppliers; all agree.

Overlap check: read TriangularHopfClassification, HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras, NonsymmetricTannakaReconstruction (its Sweedler examples only); the exterior Hopf object, its basis and the `C₂` crossed product are owned here and cited by TriangularHopfClassification §§0.1–0.2 at its open head; the twist equivalence and braided twisting are owned by QuasiHopfAlgebrasAndTwists and cited in 4.1; the R-matrix dictionary by HopfBraidingAndDoubles; nothing shared with the other two.

Source independence: 8 passages compared with 3 sources, none shared (relations, coproduct and the displayed identities coincide as the mathematics forces); largest share PSV, 11 of 19 locators in the layers; contents compared with PSV: independent (its E(n) material is one proposition and one remark of its Section 3 and one example of Section 2, against five layers here).

Research link: The R_A family and its orbits are those of Carnovale–Cuadra (2004), used there for Brauer groups of E(n); pseudosymmetry and the twist/quasi-braiding group are Panaite–Staic–Van Oystaeyen (2010), Proposition 3.15 and Remark 3.16; E(n) is the Nichols Hopf algebra of EGNO Example 5.5.8. Rests on the sources read.

Scope: mainstream mathematics — Hopf algebras and tensor categories. EGNO, AMS 2015 (authors' final version read); Carnovale–Cuadra, K-Theory 33 (2004) 251–276 and Panaite–Van Oystaeyen, Comm. Algebra 27 (1999) 4929–4942 (venues from the reference lists of the papers read); Panaite–Staic–Van Oystaeyen, J. Pure Appl. Algebra 214 (2010) 867–884 (University of Antwerp repository record). No cited author is the pull request's author.

## Not verifiable

- Panaite–Van Oystaeyen (1999), the exhaustivity of the R_A for n ≥ 1: the article is behind a paywall and was not read; [CC] §1.2 and [PSV] Section 3 state its result, and 3.2 makes the proof a target.
- The journal venue of [PSV] was not re-read at this round; it is carried from the previous review.

## Source issues

- none

## For the human reviewers

- none
