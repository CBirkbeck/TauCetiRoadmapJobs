# Review of CyclotomicHeckeAlgebras (pull request #7174 at 7ff99f0)
**Verdict:** needs changes

**Summary.** Changes are needed for two P2 findings; every finding and correction of the previous review is repaired. First, §2.3 says that the Dipper–James–Mathas standard basis of a Specht module is homogeneous and is cut out by the weight idempotents, which is false: the homogeneous basis is Brundan–Kleshchev–Wang's `ψ_(w_𝔱) z_λ`. Second, one *Needs:* line cites KacMoodyPartII in a form from which the repository's tools lose `§5.5` once this roadmap has a section of that number. There are two small corrections and no format note, and nothing is left for a human to decide.

## R01 (P2) — §2.3 attributes homogeneity and the weight-idempotent formula to the Dipper–James–Mathas standard basis, which has neither property; the homogeneous basis is `ψ_(w_𝔱) z_λ`

An implementer who follows the sentence would set out to prove that the standard basis vectors are homogeneous and satisfy `e(𝐢)v = δ_(𝐢, 𝐢^𝔱) v`, and that is false. The item on graded Specht modules (line 527) says that `S(λ)` "has a grading such that its standard basis vectors `v^𝔱` (BKW Theorem 4.2, the DJM basis) are homogeneous of degree `deg 𝔱`", and goes on "with `e(𝐢)v^𝔱 = δ_(𝐢, 𝐢^𝔱) v^𝔱`".

BKW Theorem 4.2 is the standard basis `z_𝔱 = T_(w_𝔱) z_λ`. The vectors that BKW grade are different: `v_𝔱 = ψ_(w_𝔱) z_λ` of BKW §4.2, equation (4.2), which lie in the weight space `e(𝐢^𝔱)S(λ)` (Lemma 4.4), form a basis (Corollary 4.6) triangular to the standard one (Proposition 4.5), and depend on the reduced word chosen for `w_𝔱`; Theorem 4.10 is about them (BKW lines 716–745, 792–806). The standard basis fails both properties already for `ℓ = 1`, `k₁ = 0`, `q² ≠ 1`, `λ = (2,1)`, `𝔰` the tableau with rows `1 3` and `2`, where `z_𝔰 = T₂z_λ`. From `X₃T₂ = T₂X₂ + (q − 1)X₃`, `X₂z_λ = q z_λ` and `X₃z_λ = q⁻¹z_λ` one gets `X₃z_𝔰 = q z_𝔰 + (1 − q⁻¹) z_λ`. So `(X₃ − q)z_𝔰` is a nonzero multiple of `z_λ`, on which `X₃ − q` acts by `q⁻¹ − q ≠ 0`: `z_𝔰` lies in no single weight space, and `e(0, −1, 1) z_𝔰 ≠ z_𝔰`.

The smallest repair is to name the right vectors: "has a grading such that the vectors `v^𝔱 = ψ_(w_𝔱) z_λ` (BKW (4.2) and Corollary 4.6; `z_λ` the generator of `S(λ)`, `w_𝔱` a fixed reduced word with `𝔱 = w_𝔱 𝔱^λ`; they are triangular to the standard basis of BKW Theorem 4.2 by Proposition 4.5) are homogeneous of degree `deg 𝔱`, independently of the reduced words (Theorem 4.10 (i))". §4.3 already uses the right object ("the image of the initial-tableau vector").

## R02 (P2) — The *Needs:* line of §3.4 cites `KacMoodyPartII §1.4, §§5.3, 5.5`, and the repository's tools read `5.5` there as possibly a section of this roadmap

The merge order is built from these lines. After the singular opener `§1.4`, the last id of the list has no sign of its own, and the content repository's reader keeps such an id only while this roadmap has no section of the same number. I ran that reader on the README as it stands and on a copy with one added unit numbered `5.5`: on the copy the citation of KacMoodyPartII §5.5 at line 677 is dropped, with no message, while `§1.4` and `5.3` are kept. Today the roadmap stops at Layer 4, so nothing is lost yet; a later Layer 5 would silently remove the edge to the section that carries bar invariance and `κ(G(b))u_λ`, which the comparison of §3.4 rests on.

The repair is the plural form for the whole list: `KacMoodyPartII §§1.4, 5.3 and 5.5`. The other *Needs:* lines read correctly: I ran the reader on all of them, and `SymmetricGroupBlocks Layer 0 and §2.2` and `KacMoodyPartII §0.3, §3.2, §4.1` are kept although this roadmap has sections 2.2, 0.3, 3.2 and 4.1, because each id there carries its own sign.

## C01 — §0.4 presents Tau Ceti's Murphy cell datum as the level-one case, but that datum orders the cells lexicographically, not by dominance

The item on the cellular basis says the cells are ordered by dominance "as for `TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`", and "At `ℓ = 1` the cellular basis is Tau Ceti's `TauCeti.TypeAHeckeAlgebra.murphyCellularBasis` transported" (lines 266–272). At the pin that declaration (in `TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.lean`) is a `CellularBasis` over `(n.Partition)ᵒᵈ` for the lexicographic order of `TauCeti.PartitionLex`; its module docstring says that Murphy's theorem holds for dominance, which the lexicographic order refines, and that the file uses the lexicographic order. A cell datum for the coarser order is the stronger statement, so `exists_cellularBasis` at `ℓ = 1` does not follow by transport. Would you say that the basis vectors at `ℓ = 1` are Tau Ceti's Murphy elements, that Tau Ceti's cell datum is for the dual lexicographic order, and that cellularity for dominance is proved here also at level one?

## C02 — The source of the bar involution for `e = 0` in §3.4 is misplaced and misnamed

Line 668 gives "GDN §3.7, citing Lusztig's book §27.3 and §24.1, and Brundan–Kleshchev, *Hecke–Clifford superalgebras* §2.3". In the arXiv version the README cites (v3), §3.7 is "Crystals"; the construction for `e = 0` is in §3.9, in the paragraph after Hypothesis 3.7 (GDN lines 972–985), and the paper cited there for the triangularity is Brundan–Kleshchev, *The degenerate analogue of Ariki's categorification theorem* (arXiv:0901.0057), §2.3 (GDN line 2561). The References entry for GDN has the same slip in "§3.7 (crystals, dual canonical basis)": the dual canonical basis is §3.8, and §3.9 and §§3.11–3.12, which the layers cite, are not listed.

## Previous findings

- R01 of the previous review (the Summary's cellular headline lacked the unit hypothesis): repaired. Lines 19–20 now read "with the `Q_m` units in the non-degenerate case".
- R02 (§1.7 cited Dipper–Mathas for arbitrary parameters): repaired. §1.7 opens "let the parameters `𝐐 = (Q₁, …, Q_ℓ)` be units, so that `H^f_n` … is the Ariki–Koike algebra (§0.3)", and separates the field route from Dipper–Mathas Theorem 1.1.
- R03 (two statable headlines absent from `Suggested.lean`): repaired. `CyclotomicHeckeAlgebra.exists_cellularBasis`, `DegenerateCyclotomicHeckeAlgebra.exists_cellularBasis` and `CyclotomicHeckeAlgebra.nonempty_algEquiv_degenerateCyclotomicHeckeAlgebra` are stated, with `Multipartition`, its dominance preorder and `StdMultitableau`; the docstring names the Jucys–Murphy triangularity as not stated, with its reason.
- C01 (direction of `δ`): repaired. §3.5 defines "the isomorphism `δ : V(Λ)_𝒜 → K₀(R^Λ)`", as §§3.4, 3.6 and 4.1 use it.
- C02 (four locators): repaired. "BKW §2.4, (2.6)", "BKW Lemma 3.12, from Lemma 3.11", "the introduction of BKW states the degenerate analogue without proof", and the References entry for Brundan's Theorem 1 all agree with the texts.
- C03 (two "not statable" reasons): repaired. The Morita reduction is no longer given a false reason, and the `V(Λ)` item names KacMoodyPartII's `IrreducibleIntegrable` as a roadmap module.
- C04 (disjoint unions): repaired. §1.1 states the matrix algebra of size `C(n₁ + n₂, n₁)` over `R^(Λ₁)(ν₁) ⊗ R^(Λ₂)(ν₂)` and the Morita equivalence.
- C05 (the Summary's `J = q^(ℤ/eℤ)`): repaired. It now reads "For `J` a finite subset of `q^(ℤ/eℤ)` … that satisfies this hypothesis".
- N01 (`\overline`): repaired. §3.4 writes `V(Λ)₀‾` and `M_λ‾`.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 PBW, automorphism | relation `T_sX_(s+1)⁻¹T_s`; `(vT)²` | `= qX_s⁻¹`; `(v²−1)(vT) + v²`, the quadratic relation at `q = v²` | holds | none |
| 0.2 PBW, regular representation | `s_r x_(r+1)` and `s_r²` on `g ⊗ w` | `∂(x_(r+1)g) = g + x_r∂g` gives the relation; `∂(g^s) + (∂g)^s = 0`, `∂∂g = 0` give `s_r² = 1` | holds | none |
| 0.3 bases, level one | `f = 1`; `n = 0`; `ℓ = 1`, `n = 2` | empty index set and `H = 0` for `n ≥ 1`; `H = k`; `X₂ = q⁻¹T₁²` is `q` on `T₁+1`, `q⁻¹` on `T₁−q` | holds | none |
| 0.4 cellular bases (Lean) | `ℓ = 0`; `n = 0`; rank; cell order | no cells, `H = 0`; one cell, `H = k`; `Σ(#Std)² = ℓⁿn!`; more dominant is lower, as DM (2.3), AMR 6.2(c) need | holds | none |
| 0.4 level-one remark | Tau Ceti's Murphy datum | cells `(n.Partition)ᵒᵈ` for the lexicographic order, not dominance | weaker order | C01 |
| 0.4 eigenvalue lemma (Lean) | a root `0`; `n = 0`; `ℓ=1`, `n=3` | `f = Xᵃg`, `H^f = H^g`, extra factor `X_r` a unit; no `r`; `X₃ = q²` on the trivial module | holds | none |
| 1.1 parameters, disjoint union | `i→j`; `i⇄j`; `n = 1`; cyclotomic ideal | `ψ² = y_(r+1)−y_r`, defect `−1`; `2y_(r+1)−y_r−y_(r+2)` (BK (1.14)–(1.15)); `R^Λ_1 = R^(Λ₁)_1 ⊕ R^(Λ₂)_1`; relations sort to the first strand of each factor | holds | none |
| 1.2 idempotents, generators | BK (3.21), (4.21); Rouquier 3.16, 3.19 | `y_r = (x_r−i_r)e`, `(1−q^(−i_r)X_r)e`; `X_i ↦ x_i+ν_i`, `ν_i(x_i+1)` | matches | none |
| 1.3 Main Theorem | BK (1.12)–(1.15) against Conventions | `ψ_ry_(r+1)e = (y_rψ_r+δ)e`; proof steps at Thms 3.2, 3.3, 4.2, 4.3, Lemmas 3.4, 3.5 | matches | none |
| 1.4 isomorphism (Lean) | `J = {1}`, `n = 2`; `φ(e)` pinned | dimensions `0` and `2`, excluded by the hypothesis; the `y`-clause forces `X_r` to commute with `φ(e(𝐢))` | holds | none |
| 1.5 generic degeneration (Lean) | `n = 0`; `J = ∅`; `Λ = 0` on `J` | `k ≃ k`; `f = 1`, both `0` for `n ≥ 1`; same; `q^i` and `i` distinct, both sides `⊕_α R^Λ_α` at `e = 0` | holds | none |
| 1.7 Morita reduction | DM Thm 1.1, Cor 1.2, 1.4; field route | hypotheses and `f_Π` as in DM; `J_c ⊇ {q^aQ_i : \|a\| < n_c}`, so §1.4 applies to each orbit | matches | none |
| 2.1 graded cellular algebras | HM Def 2.1, Thm 2.10, Lemma 2.13, Thm 2.17, Prop 2.18 | statements as cited; `d_λμ ≠ 0` only if `λ ⊵ μ` | matches | none |
| 2.2 Hu–Mathas basis | HM Main Theorem, Thm 5.8, Cor 5.10–5.12, Thm 5.14 | domain with `e` invertible, `e = 0` or `e` prime; `deg ψ_𝔰𝔱 = deg 𝔰 + deg 𝔱` | matches | none |
| 2.3 degree, codegree | `e = 2`: `(2)`, `(1,1)`; codegree read on `λ` or `λ_A` | deg `1`, `0`; codeg `0`, `1`; `def = 1`; the `i`-nodes above `A` are the same in `λ` and `λ_A` | holds | none |
| 2.3 graded Specht module | `(2,1)`, `q² ≠ 1`, `z_𝔰 = T₂z_λ` | `X₃z_𝔰 = qz_𝔰 + (1−q⁻¹)z_λ`: not a weight vector; BKW's `v_𝔰 = ψ₂z_λ` is | false as written | R01 |
| 3.1 dictionary | `A₁`, `Λ = 2ϖ` | `q⁻¹(1+q²) = [2]` on both sides | holds | none |
| 3.2 Fock space | `e = 2`, `F₁M_((1))` | `d^B = 0` for `(1,2)`, `1` for `(2,1)`: `M_((2)) + q⁻¹M_((1,1))`; GDN (3.22) | holds | none |
| 3.3 crystal | `e = 2`, sizes 2, 3 | `(+,+) → (1,1)`; from `(1,1)`: `f̃₀ → (1³)`, `(+,−)` gives `f̃₁ → (2,1)`; GDN §3.7 rule | holds | none |
| 3.4 comparison, bases | exponent sum; `e = 2`, `α₀+α₁` | `n − (Λ,α) + ((α,α)−2n)/2 = −def(α)`; `(q+q⁻¹)D`, `Y = (1+q²)D` | holds | none |
| 3.4 *Needs:* line | reader on the README; on a copy with a unit `5.5` | kept; `KacMoodyPartII §5.5` dropped | fragile form | R02 |
| 3.4 `e = 0` bar involution | GDN §3.9, bibliography | section and cited paper differ from the README's | wrong locator | C02 |
| 3.5 categorification | GDN Prop 4.16, Thm 4.18, Thm 5.6 | `δ : V(Λ)_𝒜 → [Proj]`, `ε` its dual, `ε[S(λ)] = S_λ` | matches | none |
| 3.6 Specht heads | GDN Thm 5.10, Cor 5.11 | head, complete set, `◁`-triangular, self-dual; `a_λμ = 0` unless `λ ≤_lex μ` | matches | none |
| 4.1 graded Ariki | coefficient comparison | `q^m[Ḋ(ν)] = [Ḋ(μ)] + Σ_(λ<μ)a_λμ[Ḋ(λ)]` forces `ν = μ`, `m = 0`, `a = 0`; pairing gives `ε[L] ∈ {D_λ}` | holds | none |
| 4.2 decomposition numbers | `e = 2`, `n = 2` | `d_((1,1),(2)) = q`, `S((2)) ≅ S((1,1))⟨1⟩` | holds | none |
| 4.3 adjustment matrices | GDN Lemma 5.16, Thm 5.17 | `ε[J(μ)] = D_μ`; `a_λμ = 0` unless `λ ⊴ μ`; `[S(μ):Ḋ(λ)]_q = Σ_ν a_λν d_νμ` | matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | KLRAlgebras §§1.1–1.2, §6 | yes (main) | yes | presentation, grading and anti-involution, Layer 6 |
| Conventions | AffineHeckePolynomialRepresentations §1.2 | yes | yes | `T_iX_iT_i = tX_(i+1)` |
| 0.1 | AffineHeckePolynomialRepresentations §1.2 | yes | yes | `A_N`, basis `X^λT_w`, universal property; read this round |
| 0.3 | TypeAHeckeAlgebras §1.1 | yes | yes | carriers and their basis are Tau Ceti's |
| 0.4 | TemperleyLieb §5.1 | yes | yes | simple modules of a cellular algebra over a field; read this round |
| 1.1 | KLRAlgebras §1.2 | yes | yes | grading |
| 1.3 | KLRAlgebras §6.2 | yes | yes | finitely generated for all parameters; read this round |
| 1.5 | KLRAlgebras §1.2, §6.2 | yes | yes | grading; projective over `k` |
| 1.6 | SymmetricGroupBlocks Layer 0, §2.2 | yes | yes | cores; §2.2 proves Nakayama's theorem |
| 1.6 | KLRAlgebras §6.2 | yes | yes | `K₀` as weight space |
| 2.1 | TemperleyLieb §5.1 | yes | yes | as for 0.4 |
| 2.2 | KLRAlgebras §1.2 | yes | yes | grading |
| 2.3 | SymmetricGroupBlocks Conventions, Scope | yes | yes | Murphy cell modules identified with dual Specht modules |
| 2.5 | KLRAlgebras §6.2 | yes | yes | form and graded dimension |
| 3.1 | KLRAlgebras §§6.1–6.2 | yes | yes | `v = q⁻¹`, unshifted `Fᵢ`, shifted `Eᵢ`, `K_y`, the `A₁` Check; read this round |
| 3.1 | KacMoodyPartII §1.2 | yes | yes | `V(λ)` and its uniqueness |
| 3.1 | QuantumEnvelopingAlgebras §1.1 | yes | yes | presentation |
| 3.2 | KacMoodyPartII §§1.2–1.3 | yes | yes | complete reducibility |
| 3.2 | KLRAlgebras §6.1 | yes | yes | arbitrary `I` through finite subsets; read this round |
| 3.3 | KacMoodyPartII §0.3, §3.2, §4.1 | yes | yes | abstract crystals, `B(λ)`, Joseph's uniqueness (§4.1) |
| 3.3 | SymmetricGroupBlocks Conventions | yes | yes | restricted partitions |
| 3.4 | KacMoodyPartII §1.4, §§5.3, 5.5 | yes | yes | §5.5 read this round: bar invariance, `κ(G(b))u_λ`; citation form in R02 |
| 3.4 | GeometricKLRAlgebras §3.6 (open pull request, new roadmap) | yes | yes | `𝐁 = {G(b)}` in symmetric type, `v = q⁻¹`; read this round |
| 3.4 | QuantumEnvelopingAlgebras §1.2 | yes | yes | coproduct |
| 3.5 | KLRAlgebras §6.2 | yes | yes | pairing and module structure |
| 3.6 | SymmetricGroupBlocks §1.5 | yes | yes | `D_λ` as head of `S_λ`; read this round |
| 4.1 | KLRAlgebras §6.2 | yes | yes | `V_𝒜(Λ) ≅ K₀(R^Λ)` |
| 4.1 | KacMoodyPartII §5.3 | yes | yes | lower global basis |
| 4.1 | GeometricKLRAlgebras §6.2 (open pull request, new roadmap) | yes | yes | with its §§5.4, 6.1 and Conventions on infinite vertex sets; read this round |

- Source locators checked against the texts this round: about 105, in Brundan–Kleshchev (27), GDN (29), Hu–Mathas (14), Rouquier, *2-Kac–Moody algebras* (12), BKW (9), Dipper–Mathas (9), Ariki–Mathas–Rui (5), Brundan, *Centers* (4); two are wrong (R01, C02).
- Library declarations opened at the pin: `TauCeti.CellularBasis` (`Algebra/Cellular/Basic.lean`), `TauCeti.CellularBasis.IsJucysMurphyFamily` (`Algebra/Cellular/JucysMurphy.lean`), `TauCeti.TypeAHeckeAlgebra.murphyCellularBasis` (`Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.lean`), `TauCeti.KLR.QuiverHeckeAlgebra.cornerMatrixEquiv` (`RepresentationTheory/KLR/DisconnectedColours.lean`), the partition orders (`Combinatorics/Enumerative/Partition/Dominance.lean`), the polynomial grading (`RepresentationTheory/KLR/Polynomial/Grading.lean`). No affine, degenerate affine or cyclotomic Hecke algebra and no multipartition exists in Mathlib or Tau Ceti; `TauCeti.KLR.QuiverHeckeAlgebra` has no `GradedAlgebra` structure, as the docstring says.
- Cross-roadmap citations resolved: 29 rows, on main and at the head of the open GeometricKLRAlgebras pull request.
- Automatic checks: every check passed. Dependency check: `depcheck: 47 roadmaps, 155 edges, 0 problem(s)`.
- Elaboration: `lake env lean` of `Suggested.lean` gives 13 `sorry` warnings and nothing else. The elaborated types of the 13 theorems were compared with the README statements; no declaration loses a binder its statement needs (the eigenvalue lemmas bind their own `[Field k]`).
- One-tactic probe: with each `sorry` replaced by `first | rfl | simp | infer_instance | exact ⟨default⟩`, all 13 theorems fail. No padding.
- Downstream use: the Brundan–Kleshchev isomorphism in Rouquier's form, 9 clauses: field and `q ≠ 1` → hypotheses; `J`, `c`, `Λ` → hypotheses; quiver and parameters → `quiverDatum`, `quiverParameters` (§1.1); `R^Λ_n` → `TauCeti.KLR.CyclotomicQuiverHeckeAlgebra`; `H^f_n` → `CyclotomicHeckeAlgebra` (§0.3); eigenvalue hypothesis → `isNilpotent_aeval_prod` (§0.4); `e(𝐢)`, `y_r` → `QuiverHeckeAlgebra.e`, `QuiverHeckeAlgebra.y`; route → §§1.2–1.4, KLRAlgebras §6.2. Stated in Lean in both cases.
- Downstream use: graded Ariki theorem and graded decomposition numbers (§§4.1–4.2), 11 clauses: characteristic `0` → hypothesis; `Γ_e`, `Λ` → Conventions, §1.1; `R^Λ_α` → KLRAlgebras §6.2; `δ` and its dual → §3.5 with §3.1; `Y_λ`, `D_λ`, `d_λμ` → §3.4; `RPar_α` → §3.3; `S(μ)` → §2.3 (see R01); `Ḋ(λ)` → §3.6; projective covers → GeometricKLRAlgebras §6.1; Varagnolo–Vasserot input → GeometricKLRAlgebras §6.2; transport → §1.3. Not statable in Lean: Tau Ceti's KLR algebra has no grading and `V(Λ)` is in a roadmap module, as the docstring says.

Overlap check: read KLRAlgebras, SymmetricGroupBlocks, TwoKacMoodyAlgebras (main), GeometricKLRAlgebras, TensorProductAlgebrasAndKnotHomology, BMWAlgebras (open); nothing shared. KLRAlgebras and TensorProductAlgebrasAndKnotHomology name a roadmap on the Brundan–Kleshchev isomorphism as a consumer or supplier and do not state it; GeometricKLRAlgebras names this roadmap as the owner of cyclotomic Hecke algebras; TwoKacMoodyAlgebras §3.3 uses Rouquier's Theorems 3.16 and 3.19 inside a route and states no cyclotomic isomorphism; the affine Hecke algebra over `ℤ[v^(±1)]` stays with AffineHeckePolynomialRepresentations §1.2, which §0.1 consumes.

Source independence: 20 passages compared with 8 sources, none shared beyond formulas and forced statements; largest share GDN, 71 of about 190 source mentions; contents compared with GDN §§2–5: independent (Layers 0–2 rest on other sources; GDN §2 and §§4.1–4.9 have no counterpart; §3.1 and the route of §4.1 are the roadmap's own; the order of Layers 3 and 4 is forced by the *Needs:* line of §4.1).

Research link: Layers 1–4 build the block isomorphism of Brundan–Kleshchev (2009), the graded Specht modules of Brundan–Kleshchev–Wang (2011), the graded cellular bases of Hu–Mathas (2010) and the graded form of Ariki's theorem (Ariki 1996; Brundan–Kleshchev 2009), the generalized Lascoux–Leclerc–Thibon conjecture; README Summary and GDN §§5.1–5.5, read.

Scope: mainstream mathematics — headline targets in Brundan–Kleshchev, Invent. Math. 178 (2009); Brundan–Kleshchev, Adv. Math. 222 (2009); Hu–Mathas, Adv. Math. 225 (2010); Brundan–Kleshchev–Wang, J. reine angew. Math. (2011); venues verified from Crossref records this round. No cited author is the pull request's author.

## Not verifiable

- Ariki–Koike Theorem 3.10, Dipper–James–Mathas Theorem 3.26, Ariki 1996 Theorem 4.4, Brundan–Kleshchev, *Schur–Weyl duality for higher levels*, Lemma 3.5, and Lusztig's book §§14.4, 24.1, 27.3: the README cites them only through Dipper–Mathas §2, GDN Theorem 5.1, Brundan, *Centers*, §3 and GDN §§3.3, 3.9, which I read; the primary texts were not opened.
- Lyle–Mathas Theorem A and Theorem 2.11 and Brundan, *Centers*, Lemma 4.2 (§1.6) were outside this round's sample and were not read again.

## Source issues

- **Error** in Rouquier, *2-Kac–Moody algebras* (arXiv:0812.5023) at Corollaries 3.17 and 3.20, printed pp. 30–31: the source says the cyclotomic quotients are isomorphic for every finite `I` and positive `d`; it should assume that every eigenvalue of every `X_r` lies in `I` (`I = {1}`, `d = 1`, `n = 2`: dimensions 0 and 2); affects a stated result.
- **Error** in Rouquier, *2-Kac–Moody algebras* at §3.2.4, last paragraph, printed p. 29: the source says `H_n(Γ) = H_n(Γ₁) ⊗ H_n(Γ₂)` for a disjoint union; it should be a sum over `n₁ + n₂ = n` of matrix algebras over `H_(n₁)(Γ₁) ⊗ H_(n₂)(Γ₂)` (`n = 1`: `k[x]²` against `k[x, y]`); affects a stated result.
- **Misprint** in Rouquier, *2-Kac–Moody algebras* at §3.2.5, printed p. 29: the source says the quiver `I_q` has an arrow from `q` to `qi`; it should be an arrow from `i` to `qi`; affects nothing.
- **Gap** in Dipper–Mathas, *Morita equivalences of Ariki–Koike algebras* (arXiv:math/0004014) at Corollary 1.2: the source says Theorem 1.1 gives the reduction to `q`-connected parameters whenever the `Q_i` are invertible; it should also assume `f_Π` invertible for the partition into `q`-orbits, automatic over a field; affects a stated result.

## For the human reviewers

- none
