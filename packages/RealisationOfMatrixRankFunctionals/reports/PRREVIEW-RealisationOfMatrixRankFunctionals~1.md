# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at 25af71a)

**Verdict:** accepted

**Summary.** Accepted with no findings: the sampled statements, the headline realisation theorems and their Lean forms hold on every instance computed below, and every citation of ContinuousRankLatticesAndFiltrations resolves to a section that states what is used. There are two small corrections and no format notes, none of them blocking: the locators of 7.6 and 9.2 credit statements to files that do not contain them, and one sentence of the description misstates the route. Two questions are left for the human reviewers: scope, since the main source is a machine-written, unrefereed formalisation, and the licence of three structures that match that source field by field.

## C01 — The locators of 7.6 and 9.2 credit statements to files that do not contain them

A reader who follows the locator to check the second bullet of 7.6, or the last two laws of 9.2, finds no such statement there.

- **7.6 (line 815).** The only locator is TFR/TagPreorder.lean. That file defines the transposed tag functional N′ and the shift-law condition. It does not state that N′ satisfies the exponential shift law whenever N does. That statement is the theorem on `LocSubmoduleCondition_2` for `matrixGeneralLinearGroup` in TFR/Reindex.lean.
- **9.2 (line 1031).** TFR/Below.lean states the first two laws: nonnegativity, r_φ(0, l) = 0, and the reindexing inequality and equality along f. TFR/ShiftPreorder.lean only declares the structures. Neither file states that equivalent labellings give equal values, or that o_φ′ ≤ o_φ for φ ≤ φ′. Both follow by the route given.

Suggested changes:

- In 7.6, write "(AAC26, TFR/TagPreorder.lean, for N′; TFR/Reindex.lean, for its shift law.)".
- In 9.2, add "The last two laws are this roadmap's, by the route above." This follows the form 6.3 and 7.3 already use.

## C02 — The description's account of the route contradicts the Dependencies

The description says: "The route goes through words in distinguished subspaces and their normal forms, length functions, a universal module of a preorder, and the quotients, ultraproducts and completions of ContinuousRankLatticesAndFiltrations." A reader will therefore expect the normal forms of 2.3 to carry the realisations, but no realisation theorem uses Layers 2–4. Follow the Needs lines of 6.6, 8.2–8.4 and 9.3–9.4 back through 6.5, 5.1–5.4 and 8.1: they cite only Layers 1 and 5–9 and the supplier.

Suggested text: "The realisation routes go through length functions, a universal module of a preorder, and the quotients, ultraproducts and completions of ContinuousRankLatticesAndFiltrations; words in distinguished subspaces, their normal forms and read maps are developed for the consumers."

## Verified sound

| statement | instance | computed | other side (README or source) | result |
|---|---|---|---|---|
| 1.1 label-increasing | [1 1], columns labelled (0, 1) in {0 < 1}, into label (1), resp. (0) | allowed into (1); into (0) the entry under label 1 > 0 is forbidden | Check: yes, no | agrees |
| 1.2 right-invertible | (2) over ℤ; the 1 × 0 matrix | 2x = 1 unsolvable in ℤ; R⁰ → R not onto | neither right-invertible | agrees |
| 1.3 column spans (sample) | v = [[1,1],[1,2]] over K, U = (K, 0) and (K, K) | v[K,0] = K(1,1); v[K,K] = K², det v = 1 | Check values; source states column spans and morphism law | agrees |
| 2.2 values of words (sample) | Λ empty, W = ℤ/4 over ℤ | least Sub(1): 0, 2W = ker 2 = {0,2}, W; e + e′ = [1 1](e ⊕ e′) | Check {0, {0,2}, W}; source states (a)–(c) | agrees |
| 2.3 normal forms | g ∩ g′; t⁻¹0₁ with t = [1 1] | rules give ([1 −1]; [1 0]) and (∗,∗; [1 1]; I₂) | Check data identical | agrees |
| 3.1 rank formula | t⁻¹0₁ in field system | rank of antidiagonal 1; formula 2 − 1 = 1 | Check: 1 | agrees |
| 3.2 convergence | point index, rel doubled, word 0⁻¹0₁ | rank 1 in M_i, 2 in M′ although Λ-spans agree | Check: ∗-labels needed | agrees |
| 3.3 Lipschitz | g ⊕ g, U_g = K, V_g = 0 | rel(K², 0) = 2 | 2·rel(K, 0) = 2; once-counted bound gives 1 | agrees |
| 3.4 dense generation (sample) | U_g = K only, ℓ = K(1,1) | rel(K², ℓ) + rel(ℓ, K²) = 1 + 0 = 1 | Check: distance 1, not dense | agrees; source supports |
| 4.1 read maps (sample) | A = B; κ = 1, A = K, B = 0 | N zero system, read 0; read_ι(S) = S | Check values; source states κ = 1 over ℚ | agrees; κ general is roadmap's, said so |
| 4.2 laws (sample) | κ = 2, A = K², B = K(1,0), ℓ′ = K(0,1), ℓ″ = K(1,1) | ℓ′ + B = ℓ″ + B = K², ℓ′ ∩ ℓ″ = 0 | read(ℓ′) ∩ read(ℓ″) = W_N ≠ 0 = read(0) | agrees: not a morphism outside interval |
| 5.1 length functions (sample) | ℓ = −dim; ℓ = c·dim | rel(K, 0) = −1; mass c | Check: monotonicity separate; mass c | agrees; source supports |
| 5.2 universal module (sample) | k without rows; S = 0 | coordinate R^ℕ/S ≅ R^ν; R^ℕ not finitely generated for R ≠ 0 | Check values | agrees; source supports |
| 5.3 universal system (sample) | T a point; p = 0 | X(a,k,p) = p(ker k); X(a,k,0) = 0 | least system on G; Check | agrees; source supports closure |
| 6.1 one-sided functionals (sample) | rank over K via R → K | diag(1,1): 2 = 1 + 1; [[1,1],[0,1]]: 2 ≥ 1 + 1; zero matrix 0 | five source fields (zero, row, col, diag, tri) over CommRing | agrees |
| 6.2 laws | J (2 × 2 ones) over ℚ | entry bound 4 | rank 1 ≤ 4 | agrees |
| 6.3 headline | field system, U ≡ K; t = [[0,1],[0,0]] as tri | rank 1 ≥ 0 + 0; diag(1,1) gives 2 = 1 + 1 | Lean `isOneSidedFunctional_rank_colSpan` same hypotheses | agrees |
| 6.4(b) headline | over ℤ: rank_ℚ, rank_𝔽₂ at (2) | 1 against 0, both 1 at (1) | (b) needs a field; zero ring gives N ≡ 0 | agrees |
| 6.5 length | ℓ on universal system | rank[k; p] − rank k = dim p(ker k) | route identity | agrees |
| 6.6 headline | Σₙ n·rank(tₙ) on (ℕ, =), no greatest element | all axioms hold, yet rank U(n) = n is unbounded: no finite-mass realisation | greatest element assumed; Lean has `OrderTop`, U ⊤ = ⊤, mass N((⊤),(1)) | agrees |
| 7.1 two-sided (sample) | rank over K ignoring labels | (block) diag(1,1): 2 = 1 + 1; (col) rank(tq) ≤ rank t | source structure over ℚ with ℝ≥0 values, same fields | agrees; generalised to CommRing |
| 7.3 one-sided as two-sided (sample) | Σₙ n·rank(tₙ) on (ℕ, point) | one row label: two-sided (row) is one-sided (row); value at labels (∗), (2), matrix (1) is 2 | N((2),(1)) = 2; source has both definitions, bijection is roadmap's (said so) | agrees |
| 7.5 transposition (sample) | Nᵀ((1),a,(1)) = 1, Nᵀ((0),a,(1)) = 0 | (row) on (Q, P) would give 1 ≤ 0 | op order required, as stated | agrees |
| 7.6 tags (sample, C01) | N((d),(c),(1)) for the integral example | e^(c−d); N′((d),(c),(1)) = e^(c−d) | same signs; source theorem in TFR/Reindex.lean | agrees; locator C01 |
| 8.1 auxiliary preorder (sample) | L(⊤, (1)); exchange by label-increasing row operation | L = 1; N(X) = N(Y) through row and column steps | Check and route | agrees; source supports |
| 8.2 headline | mass; monotonicity witnesses E_{c′c}, E_{s′s} | mass N(J); both label-increasing | Lean mass via `Finite.equivFin` | agrees |
| 8.3 headline | field system, U ≡ K, K ≡ 0 | rel(qK^ι, ker p) = dim p(qK^ι) = rank(pq) | N = rank(pq); converse (row), (block), finiteness verified | agrees |
| 9.1 shift-preorder | T = ℝ, sh_θ x = x + θ, r_φ((1),(x)) = max(0, φ + x); (r2) at φ = 1, φ′ = 2 | o_φ = −φ: max(0, 2 − 1) = 1; with o_φ = +φ: 3 | (r2) requires φ′ − φ = 1 | agrees; sign of o_φ pinned |
| 9.2 laws (sample, C01) | o_φ ~ o_φ″, φ < φ″, κ empty in (r2) | values φ′ − φ and φ′ − φ″ | equal by third law: contradiction | agrees; locator C01 |
| 9.3 level realisation | example of 9.1 | rank U(0) = 1, rank U(−1) = 0 | max(0, 1 + x) at x = 0, −1 | agrees |
| 9.4 headline | example of 9.1 | rel(U(0),U(−1)) = 1, rel(U(0),U(1)) = 0, rel(U(0),U(−2)) = 2 | max(0, φ); mass unbounded, so not finite-mass | agrees |
| 9.5 consequences | example, ρ a point | rel(O₀, O₁) = 1·(1 − 0) = 1 | Check: 1 | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | systems, images, morphisms commute with images |
| 2.1 | ContinuousRankLatticesAndFiltrations 9.1–9.3 | yes | yes | ⊕ of 9.2, morphism law of 9.3 |
| 2.2 | ContinuousRankLatticesAndFiltrations 9.2, 9.4 | yes | yes | generated family; least system 9.4(b) |
| 2.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | normal form 9.4(a) and its route |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rel(A,B) = rank A − rank(A ∩ B) in finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms of rel |
| 3.3 | ContinuousRankLatticesAndFiltrations 1.2, 10.1, 10.3 | yes | yes | rank distance; rd = rel + rel |
| 3.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel |
| 4.1 | ContinuousRankLatticesAndFiltrations 9.2, 10.1, 12.3 | yes | yes | sub-quotient of an interval |
| 4.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.3 | yes | yes | sub-quotient laws inside the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | measured system from a length function |
| 5.3 | ContinuousRankLatticesAndFiltrations 9.1, 9.4 | yes | yes | generated family on G |
| 5.4 | ContinuousRankLatticesAndFiltrations 10.1, 11.2, 11.3, 11.5, 11.6 | yes | yes | 11.2 names universe; others none, supplied by 5.4 |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank in finite-mass systems |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | field system is finite-mass (Checks) |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.6 | yes | yes | completion to strict complete |
| 8.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank–nullity in finite mass |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5(a) hypothesis holds, factors complete |
| 8.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | rank in finite mass |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 11.3, 11.5 | yes | yes | 11.5(a) only; README notes 11.5(b) inapplicable |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (iii), (iv) |

Downstream use: 9.4 at R = ℤ (realisation of closed systems for EntropyProfilesAndGaussianModelsPartII and the planned Part II), 11 clauses: commutative ring → Mathlib `CommRing`; preorder T → Mathlib `Preorder`; (o, sh, r) → 9.1 `IsShiftPreorderFunctional`; strict complete measured system → ContinuousRankLatticesAndFiltrations 10.1, `IsStrictCompleteSystem`; module universe → 5.4 and Conventions; monotone distinguished U → 1.3 conventions, `Monotone`, `Submodule.pi … ∈ D Unit`; v[U∘l] → 1.3 `colSpan`; U(o_φ)^ρ → ContinuousRankLatticesAndFiltrations 9.2, `Submodule.pi`; rel → ContinuousRankLatticesAndFiltrations 10.1; o_φ = sh(−φ)(o) → 9.1; equality with r_φ via `ENNReal.ofReal` → 9.4, nonnegativity 9.2. A probe statement of 9.5 (second bullet, generic R) and of its fourth bullet after destructuring 9.4 at R = ℤ elaborated with `sorry` only.
Downstream use: 6.6, 10 clauses: CommRing → Mathlib; preorder with greatest element → `OrderTop`; N → 6.1 `IsOneSidedFunctional`; finite-mass system → ContinuousRankLatticesAndFiltrations 10.1, `IsStrictCompleteSystem` with `rel Unit ⊤ ⊥ < ∞`; universe → 5.2, 5.4; monotone distinguished U → 1.3; U(⊤) = W → 6.6 `U ⊤ = ⊤`; t[U∘a] → 1.3 `colSpan`; rank = rel(·, 0) → ContinuousRankLatticesAndFiltrations 10.1; equality → 6.6.
Downstream use: 8.3, 9 clauses: CommRing → Mathlib; preorders P, Q → Mathlib; N → 7.1 `IsTwoSidedFunctional`; strict complete system → ContinuousRankLatticesAndFiltrations 10.1; universe → 5.4; monotone distinguished U, K → 1.3; q[U∘a] → 1.3 `colSpan`; p⁻¹(1[K∘b]) → ContinuousRankLatticesAndFiltrations 9.1 `matrixAct`, `Submodule.comap`; equality and converse → 8.3, `isTwoSidedFunctional_rel_colSpan`.

- Source locators checked against the text: 15 sampled targets plus the headlines, about 30 AAC26 locators across 20 files at commit 91ea0fd, and Li21 Definitions 2.2, 3.1 and Theorems 2.4, 3.3 (arXiv v2, pp. 4–6).
- Library declarations opened at the pin: Mathlib/LinearAlgebra/Matrix/Rank.lean:64 (`cRank`), :132 (`rank`), :207, :444, :582; NonsingularInverse.lean:329; Block.lean:66 (`BlockTriangular`); Algebra/Module/ULift.lean:145; about 20 further Mathlib names located.
- Tau Ceti declarations opened: TauCeti/LinearAlgebra/Matrix/Rank.lean:919 (`Matrix.rank_le_iff_exists_mul_mul_eq`, both directions used in 6.4(b)) and :723.
- Cross-roadmap citations resolved: 51 entries in Needs lines, to 13 sections of ContinuousRankLatticesAndFiltrations (open, earlier in the merge order). `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` have the same bodies as there.
- Elaboration: `lake env lean` on Suggested.lean exits 0, with 7 `sorry` warnings and nothing else; `#check @` of all 16 declarations matches the README statements.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `aesop`) on the 7 theorems: none closes. No padding, no `set_option`, no sorry'd data, no machine paths, no change outside the folder.
- No Sylvester rank function, labelled rank functional or submodule system exists in Mathlib or Tau Ceti at the pin. The objects searched were rank-function axioms, block-triangular superadditivity and `Matrix.rank` uses.

Overlap check: read ContinuousRankLatticesAndFiltrations (#6941, open), ContinuousRankLatticesAndFiltrationsPartII (#7002, open); no roadmap on main or by results listed. Nothing shared: ContinuousRankLatticesAndFiltrations owns systems, quotients, ultraproducts and completions and is cited as supplier; Part II (CAT(0) cones, filtrations) is disjoint. The board packages EntropyProfilesAndGaussianModels(PartII) and LatticeSystemsWithRealScalingAndPlaces cite this roadmap as consumers.

depcheck: 41 roadmaps, 149 edges, 0 problem(s)

Source independence: 22 passages compared with 2 sources, none shared (AAC26 is Lean code, no prose to share); largest share AAC26, 38 of 42 locators; contents compared with AAC26's folder structure (SS/…, TFR/…): independent, order forced by Needs lines (Layers 1 → 5 → 6 → 7 → 8, 9).

Research link: 6.4 identifies one-label functionals with the Sylvester matrix rank functions of a commutative ring (Malcolmson; Li 2021, Definition 2.2, Theorem 2.4), and 8.3 is compared with bivariant Sylvester module rank functions (Li 2021, Definition 3.1, Theorem 3.3). This rests on README 6.4 and 8.3 and on Li21 §§2–3 as read.

## Not verifiable

- AAC26 files outside the sample (for example TFR/MvPolynomialIdentity.lean and SS/FiniteMassSystems/AppUltrafilter.lean) were not opened; no remark rests on them.
- The section numbering of Li21's published version (J. Lond. Math. Soc. 103, 2021) was not compared with arXiv v2. The README states that it uses v2's numbering, and v2 was read.

## Source issues

- none

## For the human reviewers

- Scope: AAC26 (38 of 42 locators) is a machine-written, unrefereed Lean repository. No refereed source found states the labelled, two-sided or shift-preorder realisations; only one label meets Sylvester rank functions (Li21, Def. 2.2, Thm. 2.4). Consumers are planned roadmaps.
- Licence: `IsOneSidedFunctional`, `IsTwoSidedFunctional` and `IsShiftPreorderFunctional` agree field by field, with renamed structures and a general commutative ring, with AAC26 `PreorderMatrixRowFromRowsData`, `PreorderMatrixColTagData` and `PreorderMonotoneMonotoneShiftData` (repository AndrewVSutherland/alpoge-anon-claude, 91ea0fd).
- Licence: the manifest records AAC26 as Apache-2.0, with its locator copy classed as the author's own page; the repository's licence file was not opened.
