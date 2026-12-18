# Review of ExteriorBosonizationTensorCategories (pull request #6871 at cd2c544)
**Verdict:** needs changes

**Summary.** Needs changes: six findings, all P2. The R-matrix classification of 3.2 is false at rank zero, which the Conventions include; the rank-n exterior Hopf superalgebra that 0.3 and 1.1 take from the supplier is constructed nowhere; three blocks restate what Mathlib, Tau Ceti, QuasiHopfAlgebrasAndTwists or the open TriangularHopfClassification already state; and `Suggested.lean` states no theorem about E(n) although two headlines are statable at the pins. Every displayed formula of Layers 0–4 was recomputed at ranks 0 to 3 and holds for rank at least one. Four small corrections and three format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The classification of 3.2 is false at n = 0: `k[C₂]` has two quasitriangular structures, and only one of them is an R_A.

The Conventions (line 26) say n is any natural number "including zero", and 3.2 (line 224) asks to prove that "every quasitriangular structure of E(n) is exactly one R_A". At n = 0 the algebra is `k[C₂]` (the Check of 0.2 says so), the only 0×0 matrix gives the single element R_0, and `1⊗1` is a second quasitriangular structure because `k[C₂]` is cocommutative. [PSV] Example 2.24 states the same count: of the quasi-coboundaries of `k[C₂]` exactly two are quasitriangular. An implementer who proves 3.2 as written proves a false statement, and the Summary's "its quasitriangular structures are parametrized by n×n matrices" and the orbit count of 4.2 (one orbit at n = 0 by the formula, two R-matrices in fact) inherit it. For n ≥ 1 the element `1⊗1` fails `Δᵒᵖ(x_i) R = R Δ(x_i)`, so the statement is unaffected there.

The smallest change: state the exhaustivity of 3.2 for n ≥ 1, add the n = 0 case as its own sentence (exactly `1⊗1` and R_0), say in 4.2 that the orbits are those of the family R_A, and add the n = 0 count as a negative-control Check. The last sentence of 4.3 ("not all laycles for n > 1") would then also read better as "for n ≠ 1": at n = 0 the same example of [PSV] gives a one-parameter family of lazy twists outside the two-element set `{T_0, R_0}`.

## R02 (P2) — The exterior Hopf superalgebra on n generators, which 0.3 and 1.1 compare with, is constructed neither here nor in the cited supplier.

Section 0.3 (line 95) asks for a Hopf isomorphism "with the super exterior bosonization from the supplier", and 1.1 (line 116) for an equivalence "with internal modules over the exterior Hopf superalgebra"; both cite HopfologicalAlgebra §7.3. That section builds the bicharacter-graded ambient, Hopf monoids in it, Radford–Majid bosonization for a given input and the module comparison, and constructs as inputs only the one-generator truncations `k[d]/(d^N)`; the one-generator exterior case is its §7.1. The Hopf monoid structure on `ExteriorAlgebra k (Fin n → k)` in super vector spaces (generators odd and primitive, `S d_i = −d_i`) is the input the bosonization needs, and no section states it: 0.1 builds the algebra, the parity and the basis only. The supplier contract itself says the supplier's one-generator model "is not the general-rank exterior basis proof", so the comparison of 0.3 has no left-hand side.

The smallest change: add the construction as a target of Layer 0 (the super coproduct, counit and antipode on the exterior algebra, as a Hopf monoid in the ambient of HopfologicalAlgebra §7.3, with the check that the middle terms of `Δ(d_i)²` cancel), and list it on the needs lines of 0.3 and 1.1. See R03 for where the same object is planned a second time.

## R03 (P2) — Layer 0 and 1.1–1.2 and the open TriangularHopfClassification both own the exterior basis, the crossed product and its module dictionary.

At the head of open pull request #6876, `TauCetiRoadmap/TriangularHopfClassification/README.md` §0.1 (line 68) constructs the exterior Hopf object ΛW in super vector spaces and supplies "its increasing-subset basis, homogeneous pieces, parity action and dimension", and §0.2 (line 85) constructs `k[G]⋉ΛW` with ordered basis `g x_P`, its universal property, coproduct and antipode, and identifies its modules with representations carrying odd exterior actions, with the tensor formula. At `G = C₂` acting by −1 this is E(n), and these are the statements of 0.1, 0.2, 0.3, 1.1 and 1.2 here. Neither README names the other: that one lists "the full nonsymmetric E(n) R-matrix family" as a separate scope without a citation, and the Scope section here (lines 326–335) does not mention it. Two implementers would build the same basis and crossed product twice, with different conventions.

The smallest change that gives one direction of supply: this roadmap is the earlier one (it is in the merge order and works over every field with 2 ≠ 0, where the other assumes characteristic zero and algebraic closure), so state in Scope and ownership that the exterior Hopf superalgebra (the target R02 asks for), its basis and the `C₂` crossed product are owned here, and that the general `k[G]⋉ΛW` belongs to TriangularHopfClassification, which is to cite these sections for the exterior part. The matching citation is a change to the other pull request.

## R04 (P2) — The twist equivalence and braided twisting of 4.1 are stated for every Hopf algebra by QuasiHopfAlgebrasAndTwists on main and are not cited.

Section 4.1 (lines 277–280) asks to construct "the identity-underlying monoidal equivalence furnished by T_L", verify its tensor and unit diagrams, and obtain the braided comparison for `R' = (T_L)_21 R_A T_L⁻¹`; its needs line cites only Mathlib. QuasiHopfAlgebrasAndTwists §2.1 constructs the identity-on-underlying-modules monoidal equivalence for an arbitrary normalized twist, §2.2 treats twists that preserve an ordinary Hopf algebra, and §3.2 proves that `Rᴶ = (J₂₁)⁻¹RJ` is an R-matrix and that the equivalence is braided. With `J = T_L⁻¹ = T_(−L)` its twist equation is the one of 3.1 here and its `Rᴶ` is the `R'` of 4.1 (computed: both give `R_(A−Lᵀ−L)`). What is special to this roadmap is the value of `R'` and the orbit statement, not the equivalence.

The smallest change: in 4.1 cite `QuasiHopfAlgebrasAndTwists §§2.1, 2.2 and 3.2` for the equivalence and its braided form, state the substitution `J = T_(−L)`, keep the computation `R' = R_(A−Lᵀ−L)` and the orbit criterion as the targets, and add the supplier to `## Exact supplier contracts` and to Scope and ownership.

## R05 (P2) — The ordered basis of 0.1 and the symplectic basis of 4.2 are in the pinned libraries, and the README plans them as missing.

Section 0.1 (lines 63–68) asks to prove that the increasing-subset monomials form a basis, that disjoint subsets multiply with the sorting sign and overlapping ones to zero, that reindexing is functorial and that base change preserves the construction. Mathlib at the pin has `Module.Basis.ExteriorAlgebra` (a basis indexed by `Finset I`), `ExteriorAlgebra.basis_mul_of_disjoint` and `ExteriorAlgebra.basis_mul_of_not_disjoint` in `Mathlib/LinearAlgebra/ExteriorAlgebra/Basis.lean`, `ExteriorAlgebra.map` with `map_comp_map`, and `ExteriorAlgebra.baseChangeEquiv`; since `ExteriorAlgebra` is an abbreviation for the Clifford algebra of the zero form, the parity automorphism is `CliffordAlgebra.involute` with `involute_involutive` and the parity eigenspaces are `CliffordAlgebra.evenOdd`. Section 4.2 (line 298) asks to "construct a symplectic basis plus radical"; Tau Ceti at the pin has `LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J` (a nondegenerate alternating form on a finite-dimensional space over any field has a basis with matrix `Matrix.J`) and `LinearMap.BilinForm.IsAlt.finrank_ker_mod_two` in `TauCeti/LinearAlgebra/BilinearForm/SymplecticBasis.lean`. The contract under "From Mathlib" (line 343) tells the implementer to construct "any missing ordered-basis … or alternating-basis comparison", and there is no "From Tau Ceti" contract.

The smallest change: in 0.1 and 4.2 cite these declarations and keep as targets only what they do not give (the sign `(−1)^|P|` of the involution on a basis monomial and the dimension `2^n` in 0.1; the passage to a complement of the radical, the uniqueness of the rank and the matrix normal form `J_l` in 4.2), and add a `### From Tau Ceti` contract. Mathlib's `SkewMonoidAlgebra` is also the natural carrier to name for the crossed product of 0.2.

## R06 (P2) — `Suggested.lean` states no theorem about E(n): its four theorems hold in any algebra with elements satisfying the relations, and two headlines statable at the pins are absent.

The four theorems quantify over an arbitrary `k`-algebra `H` with `c` and `x` satisfying `ExteriorSignRelations` and conclude identities that are algebra on those hypotheses (they hold in the zero ring). None mentions an object the roadmap builds, so the file cannot fail for a wrong E(n): the Summary's headlines (dimension `2^(n+1)`, parametrization by matrices, pseudosymmetry, central monodromy exactly for symmetric A) are untested, and the module docstring names only the Hopf construction and the classification as left to the README.

Two of them are statable with one short definition. The presented algebra of 0.2 is a `RingQuot` of `FreeAlgebra k (Option (Fin n))` by the four relations (an inductive relation with four constructors, real body, native carrier); with `c` and `x` its generators the following elaborate against the file's own `rMatrix` and `flipTensor`, with `sorry` the only warning:

```lean
abbrev E := RingQuot (ERel k n)
theorem E.finrank : Module.finrank k (E k n) = 2 ^ (n + 1) := by sorry
theorem E.monodromy_central_iff (h2 : (2 : k) ≠ 0) (A : Matrix (Fin n) (Fin n) k) :
    flipTensor (rMatrix (E.c k n) (E.x k n) A) * rMatrix (E.c k n) (E.x k n) A ∈
      Subalgebra.center k (E k n ⊗[k] E k n) ↔ A.transpose = A := by sorry
```

The smallest change: add the presented algebra and these two statements (the mixed identity of 3.3 can be stated on it in the same way with three leg maps), and let the docstring say for each remaining headline which carrier it lacks: the classification and pseudosymmetry of the representation braiding need the Hopf structure on E(n) and the R-matrix carrier of HopfBraidingAndDoubles, which is not in the pinned libraries.

## C01 — `monodromy` is `flipped_rMatrix_mul` at B = A.

On a copy of the file, `exact flipped_rMatrix_mul h2 c x h A A` closes `monodromy`, so as a target it asks an implementer for nothing beyond the theorem above it. If it is kept as the named corollary, its docstring could say so; the statement that tests something is the centrality criterion of R06.

## C02 — [CC] is cited at arXiv version 1, whose Section 2 the authors replaced.

The reference (line 370) links `arXiv:math/0403444v1`. The arXiv comment on version 2 says an old version was posted by accident and that the main corrections are in Section 2 and Section 4.2; Section 2 is what 4.1 and 4.2 rest on. The statements here agree with version 2 (§1.2, Proposition 1.1, Proposition 2.4, Theorem 2.9 were read there). Cite version 2, or the published article, K-Theory 33 (2004), 251–276.

## C03 — The [PSV] locators are labels of its TeX source, which a reader of the paper cannot find.

The reference (lines 376–377) cites Proposition `EN` and equations `Tija`, `TAprod`, `TA`, `RARTA`, `invRA`, `modifgen`, and three docstrings of `Suggested.lean` repeat `Tija`, `TAprod` and `RARTA`. In the paper these are Proposition 3.15 and equations (3.8), (3.9), (3.10), (3.11), (3.12) and (3.14); the group laws of 4.3 are Remark 3.16, the mixed operation is Proposition 2.23, and the rank-zero count of R01 is Example 2.24. Use the printed numbers, and give them at the claims of 3.1–3.4 and 4.3.

## C04 — Layers 1 and 2 carry no source locator.

The module dictionary, the projective covers, the Cartan matrix and the Ext computation are stated without a reference. They are correct (recomputed, see the summary), and [EGNO] has locators for them: Exercise 6.5.10(i) asks for the projective covers of the simple modules of this Hopf algebra, and Exercise 8.25.15 identifies it with the bosonization of the exterior algebra over `ℤ/2`, which is the comparison of 0.3.

## N01 — The [EGNO] entry says its locator is "retained from the existing EGNO ledger".

That sentence is about how the text was written and will mean nothing to a later reader. The locator is right: Example 5.5.8 and Exercise 5.5.9 are on printed pages 100–101, with the same coproduct `Δ(x_i) = x_i⊗g + 1⊗x_i`; the sentence can go.

## N02 — Four theorems of `Suggested.lean` have no docstring, and `Exterior` and `superOdd` are used by no statement.

`tensor_relations`, `twist_mul`, `flipped_rMatrix_mul` and `monodromy` would each take one line stating the identity and its section; the two unused definitions would be used by the statements of R06 or can stay in the README alone.

## N03 — "Projective-weighted category dimension" in 2.3 is not a standard term.

The quantity `Σ dim S_i · dim P_i = 2^(n+1)` is the Frobenius–Perron dimension of the finite tensor category in the sense of [EGNO] Chapter 6; that name would let a reader find it.

## Verified sound

Supplier citations of the sections the change adds:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | HopfologicalAlgebra §7.3 | yes, on main | partly | ambient, Hopf monoids and bosonization yes; convention `Δd = d⊗1 + g⊗d` as in its §7.1; rank-n exterior input no (R02) |
| 1.1 | HopfologicalAlgebra §7.3 | yes, on main | partly | internal modules ≃ modules over the bosonization yes; the exterior Hopf superalgebra no (R02) |
| 1.2 | HopfBraidingAndDoubles §0.1 | yes, on main | yes | all-module and finite-module tensor and rigid comparison |
| 1.3 | HopfBraidingAndDoubles §0.1 | yes, on main | yes | finite Hopf-module category, exact and rigid |
| 3.2 | HopfBraidingAndDoubles §1.1 | yes, on main | yes | the three identities `Δᵒᵖ R = R Δ`, `(Δ⊗id)R = R₁₃R₂₃`, `(id⊗Δ)R = R₁₃R₁₂`; R_A satisfies exactly these |
| 3.3 | HopfBraidingAndDoubles §§1.1–1.2 | yes, on main | yes | braiding `x⊗y ↦ Σ b_i y⊗a_i x`, recovery from the regular module |

Adversarial table (exact arithmetic over `𝔽₁₀₁` in the basis `c^r x_P`, random A, B, C, L, M, ranks 0–3; "both sides" means the two dictionaries of coefficients compared):

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 0.1 basis, parity, dimension | Mathlib at the pin | `Module.Basis.ExteriorAlgebra`, `basis_mul_of_disjoint`, `involute` exist | duplicated | R05 |
| 0.2 dimension `2^(n+1)`; Check n = 0, 1 | n = 0: `k[C₂]`, dim 2; n = 1: basis 1, c, x, cx, dim 4 | 2 = 2^1; 4 = 2^2 | holds | none |
| 0.3 antipode and bosonization map | `S x = −x c = c x`; `S²x = c x c = −x`; `Δ(dc) = dc⊗c + 1⊗dc` | matches `Δx = 1⊗x + x⊗c`; `S(dc) = −d` both ways | holds; input object missing | R02 |
| 1.1 `D_i = X_i P` | `D² = −X²P² = 0`; `PD = −DP`; `D_iD_j = −X_iX_j` | odd exterior action; inverse `X = DP` | holds | none |
| 1.2 tensor rule and duals | `D(v⊗w) = Dv⊗w + Pv⊗Dw`; left dual `f∘(cx) = X*P*f`; right dual with `S⁻¹x = xc`: `P*X*` | signs as stated; Check: X sign from second factor, D from first | holds | none |
| 2.1 radical | `J^r` = degree ≥ r; `E/J = k[C₂]`; Δx ∈ J⊗E + E⊗J | `J^(n+1) = 0`; two simples | holds | none |
| 2.2 layers, Cartan matrix | `c x_P e_ε = ε(−1)^|P| x_P e_ε`; n = 2: `S_+, 2S_-, S_+`; n = 0 identity | entries `Σ binom(n,r)` over a parity `= 2^(n−1)`; 4 + 4 = 8 | holds | none |
| 2.3 Ext¹ and dimension | first layer of `P_ε`: n copies of `S_(−ε)`; `2·2^n` | `dim Ext¹ = n` or 0; n = 0 gives 0 | holds | N03 |
| 3.1 elementary twists | `t_ij t_kl = −x_ix_k⊗x_jx_l` both orders; `t_ij² = 0`; lazy and cocycle, n = 0..3 | both sides equal | holds | none |
| 3.1 determinant expansion | n = 0..3 | all coefficients equal; n = 2: coefficient of `x₁x₂⊗x₁x₂` is 81 = −det A mod 101 | holds | C03 |
| 3.2 R_A quasitriangular | n = 0..3, the three supplier identities | all three true; the reversed products false for n ≥ 1 | holds | none |
| 3.2 coefficient `a_ij/2` | n = 1, 2, 3 | coefficient of `x₁⊗cx₁` is 59 = a₁₁/2 mod 101 | holds | none |
| 3.2 exhaustivity | n = 0: `1⊗1` on `k[C₂]` | quasitriangular, not R_0; [PSV] Example 2.24 counts two | false at n = 0 | R01 |
| 3.2 inverse and product formulas | `R_A⁻¹ = (R_Aᵀ)₂₁`, `(R_A)₂₁R_B = T_(B−Aᵀ)`, `R_AT_B = R_(A+B)`, `(T_A)₂₁R_B = R_(B−Aᵀ)`, n = 0..3 | both sides equal | holds | none |
| 3.3 mixed identity, pseudotriangularity | n = 0..3 | both sides equal in `H⊗H⊗H` | holds | none |
| 3.4 monodromy, centrality | `[1⊗c, T_B]` degree one `= 2Σ b_ij x_i⊗x_j`; n = 2, 3 nonsymmetric A | `F_A` neat; not central; central at n ≤ 1 | holds | none |
| 4.1 twist transport | `(T_L)₂₁R_AT_L⁻¹`, n = 0..3 | equals `R_(A−Lᵀ−L)`; converse `L = (A−B)/2` gives `Lᵀ+L = A−B` | holds; owner elsewhere | R04 |
| 4.1 automorphisms | `α_M(x_i) = Σ M_ji x_j`; n = 2, 3 | `(α⊗α)R_A = R_(MAMᵀ)` true, `R_(MᵀAM)` false; `α_Mα_N = α_(MN)` | holds | none |
| 4.2 orbits | invariant rank of `A−Aᵀ`; n = 0, 1: 1; n = 2: 2 | `floor(n/2)+1`; at n = 0 a second R-matrix `1⊗1` | holds for the family R_A | R01, R05 |
| 4.3 group laws | associativity on `R_A*R_B*R_C`; `R_A*R_(Aᵀ)` | both bracketings `R_(A+C−Bᵀ)`; `T_0` | holds | C03 |
| `tensor_relations` | expand `(1⊗X + X⊗P)²` | `X⊗(XP+PX) = 0`; anticommutators cancel | true; not one tactic | none |
| `twist_mul` | arbitrary algebra, no hypothesis on 2 | commuting square-zero `t_ij` give additivity | true | R06 |
| `flipped_rMatrix_mul` | `R₀² = 1`; `R₀(u⊗v)R₀ = −uc⊗vc` for odd u, v | `R₀ flip(t_ij) R₀ = −t_ji`, so `T_(−Aᵀ)T_B` | true | R06 |
| `monodromy` | one-tactic probe | closed by `exact flipped_rMatrix_mul h2 c x h A A` | padding | C01 |

- Downstream use: "E(n) has dimension `2^(n+1)`", 2 clauses: the algebra → 0.2; the basis → 0.1 with Mathlib's `Module.Basis.ExteriorAlgebra`.
- Downstream use: "every quasitriangular structure of E(n) is one R_A", 4 clauses: Hopf structure → 0.3; R-matrix notion → HopfBraidingAndDoubles §1.1; R_A → 3.1–3.2; exhaustivity → 3.2, false at n = 0 (R01).
- Downstream use: "the braiding of R_A is pseudosymmetric, and symmetric exactly when A is", 4 clauses: module category → 1.1–1.3 (input object of 1.1 unowned, R02); braiding → HopfBraidingAndDoubles §§1.1–1.2; mixed identity → 3.3; centrality → 3.4.
- Source locators checked against the text: 13 ([PSV] Proposition 2.23, Example 2.24, Definition 3.9, Proposition 3.10, Proposition 3.15, (3.8)–(3.12), (3.14), Remark 3.16; [CC] §1.2, Proposition 1.1, Proposition 2.4, Theorem 2.9 at version 2; [EGNO] Example 5.5.8, Exercise 5.5.9, §8.3).
- Library declarations opened at the pin: `Mathlib/LinearAlgebra/ExteriorAlgebra/Basis.lean`, `ExteriorAlgebra/BaseChange.lean`, `ExteriorAlgebra/Basic.lean` (`map`), `CliffordAlgebra/Conjugation.lean` (`involute`), `Algebra/SkewMonoidAlgebra/Basic.lean`; `TauCeti/LinearAlgebra/BilinearForm/SymplecticBasis.lean`. No R-matrix, Sweedler-algebra or bosonization carrier in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 6 on main (table above); QuasiHopfAlgebrasAndTwists §§2.1, 2.2, 3.2 and TensorGroupActionsAndEquivariantization §1.1a read on main; TriangularHopfClassification read at the head of its open pull request.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else. Elaborated signatures compared with the README statements: no binder lost; `twist_mul` and `tensor_relations` carry no hypothesis on 2 and are true without it.
- The description was read against the head: 16 sections, 42 internal edges, 11 definitions and 4 theorems all agree; it says that the pull request adds the roadmap.

Overlap check: read TriangularHopfClassification, HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, SemisimpleCentralDoubleQuotients (title and scope only), TensorGroupActionsAndEquivariantization; the exterior Hopf superalgebra, its basis and the crossed product are shared with TriangularHopfClassification (owner to be this roadmap, R03); the twist equivalence and braided twisting are owned by QuasiHopfAlgebrasAndTwists (R04); the R-matrix dictionary by HopfBraidingAndDoubles and Hopf-automorphism smash products by TensorGroupActionsAndEquivariantization, both as the README says.

Source independence: 9 passages compared with 3 sources, none shared (formulas and relations coincide as the mathematics forces); largest share PSV, 9 of 16 locators; contents compared with PSV: independent (its E(n) material is one proposition and one remark of its Section 3, against five layers here).

Research link: The R_A family and its orbits are those of Carnovale–Cuadra (2004), used there for Brauer groups of E(n); pseudosymmetry and the twist/quasi-braiding group are Panaite–Staic–Van Oystaeyen (2010), Proposition 3.15 and Remark 3.16; E(n) is the Nichols Hopf algebra of EGNO Example 5.5.8. Rests on the sources read.

Scope: mainstream mathematics — Hopf algebras and tensor categories. EGNO, AMS 2015 (authors' final version read); Carnovale–Cuadra, K-Theory 33 (2004) 251–276 and Panaite–Van Oystaeyen, Comm. Algebra 27 (1999) 4929–4942 (venues from the reference lists of the papers read); Panaite–Staic–Van Oystaeyen, J. Pure Appl. Algebra 214 (2010) 867–884 (University of Antwerp repository record). No cited author is the pull request's author.

## Not verifiable

- Panaite–Van Oystaeyen (1999), the exhaustivity of the R_A for n ≥ 1: the article is behind a paywall and was not read; [CC] §1.2 and [PSV] Section 3 state its result, and 3.2 makes the proof a target.
- The TeX labels of [PSV] named in the references: only the PDF of version 1 was read, so the labels were matched to the printed numbers by content.
- [CC] version 1, which the README links: version 2 was read.

## Source issues

- none

## For the human reviewers

- none
