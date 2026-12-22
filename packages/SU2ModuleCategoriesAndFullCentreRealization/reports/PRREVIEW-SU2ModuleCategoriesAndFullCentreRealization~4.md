# Review of SU2ModuleCategoriesAndFullCentreRealization (pull request #6919 at e0683a3)
**Verdict:** accepted

**Summary.** Accepted. The one finding of the previous review is repaired: §§3.5 and 3.6 now state the two general theorems (α-induction against full-centre coefficients, and the count of simple modules with its spectral multiplicities) that Layer 3 used to import from sections that did not exist. Their index, side and duality conventions agree with Fuchs–Runkel–Schweigert and with a computation on pointed categories that are not self-dual. There are seven small corrections and no format notes, none blocking. For a human there remains only the merge order of the three open suppliers.

## C01 — The metadata file does not say that the roadmap is core

`metadata.toml` holds only `topic = "math.QA"`. The repository's README (under "Filing a roadmap") asks a roadmap in algebra to add `core = true`, and the neighbours of this one (TemperleyLieb, FiniteTensorAndExactModuleCategories, QuantumGroupModularData, ConcreteFusionCategories) all have it. Workers that choose a roadmap for themselves choose among the core ones, so without the key this one is passed over. Add the line `core = true` after the topic.

## C02 — The docstring of `Suggested.lean` describes a definition that is no longer there

It says "Native finite vector-space categories and actual integral matrices are used below", but with `VertexCategory` gone the file contains only integer matrices. Its list of targets that cannot be stated also stops at §§2.1, 3.3 and 3.4, so a reader cannot tell why the general theorems of §§3.5–3.6 are absent. "Integer matrices are used below" would be true, and one clause could add that §§3.5–3.6 lack the same full-centre algebra and coefficient interfaces.

## C03 — `Z_FRS` and "local coupling" are used in §§3.5–3.6 and defined nowhere

§3.5 asks for a proof that `K_A = Z_FRS` (line 429), and §3.6 counts modules by `Tr(C Z_FRS)` (line 508), but the README never says what `Z_FRS` is; the same holds for the "local-coupling projector" (line 461). In [FRS1] the matrix is the invariant of a ribbon graph, which a reader would not guess and need not build. The algebraic form is enough: let `Hom_loc(A ⊗ U, V)` be the maps fixed by precomposition with the projector of [FRS1] (5.34), and set `Z_FRS(i,j) = dim Hom_loc(A ⊗ U_j, U_i∨)`, which is [FRS1] Lemma 5.6, (5.59). The main statement of §3.5, `M_A(i,j) = dim Hom_A|A(B⁻(U_j),B⁺(U_i))`, does not depend on this.

## C04 — The needs line of §3.5 omits two suppliers its route uses

The route uses `S² = C` (lines 414 and 431) and the nondegenerate composition pairing in a split semisimple category (line 466). The first is BraidedFusionAndModularData §2.1 after division by the square root of the global dimension; the second is PivotalSpherical §§3.1 and 3.4. §3.6 cites both roadmaps, but §3.6 comes after §3.5, so work scheduled from the needs lines would not see them in time. Add `PivotalSpherical §§3.1, 3.4` and `BraidedFusionAndModularData §2.1` to the needs line of §3.5.

## C05 — The supplier contracts lack the suppliers that §§3.5–3.6 bring in

The needs line of §3.6 (line 516) cites PivotalSpherical §§3.1–3.4 and BraidedFusionAndModularData §§1.1, 2.1–2.2; neither roadmap has an entry under "Exact supplier contracts". The entry for FiniteTensorAndExactModuleCategories names only §§3.1–3.2, while §§3.5 and 3.6 also use its §§1.1–1.2 (module functors, and right modules over an algebra object). Add two short entries, for dual bases and composition pairings and for the S-matrix identities and fusion diagonalization, and extend the third.

## C06 — §2.4 reads as if every D algebra were noncommutative

The section asks whether the D and E7 multiplications commute with the braiding, and then says to "retain their noncommutative algebra structures" (line 296). For half of the D family the answer is that they do commute. The twist of `V_l` at level l = h−2 is `exp(πi l(l+2)/(2h)) = i^l`, so `V_0 ⊕ V_l` is commutative exactly when 4 divides l: D_4 at height 6 is commutative, D_5 at height 8 is not. An implementer could take noncommutativity as the target for the whole family. Saying "for D_r with r odd and for E7, retain the noncommutative algebra structures" would settle it.

## C07 — The Morita bimodule of §2.2 is not what TensorMoritaAndCentres §2.2 provides

§2.2 needs a bimodule relating the algebras `[m,m]` and `[n,n]` of two simple objects of one module category, and cites TensorMoritaAndCentres §§0.1–0.2 and 2.2 (line 260). That roadmap's §2.2 concerns Morita equivalence of tensor categories, with bimodule categories as witnesses, which is a different notion. Its §0.2, the equivalence of module functors with bimodules and of composition with the relative tensor product, already gives the bimodule and its inverse. Drop `2.2` from the needs line, and correct "§2.2 supplies Morita witnesses" in the contract (line 571) to match.

## Previous findings

- R01 — repaired: "Consume the braided induction functors of TensorMoritaAndCentres §1.3 and the general comparison of §3.5" (§3.1) and "Consume the general simple-module rank and spectral-multiplicity theorem of §3.6" (§3.2). The two sections state side, sign, dual index and hypotheses, and say that they belong to Layer 2 of FullCentresAndModularInvariants; nothing cites that roadmap's §§2.3–2.4 any more.
- C01 — repaired: `VertexCategory` is removed from `Suggested.lean` and from the README's list of definitions. The docstring still alludes to it (C02 above).
- N01 — repaired: "SU2ModularInvariantClassification §0.1 for the label and height conventions" on the needs line and in the source paragraph of §0.1.

## Verified sound

Supplier citations of the sections (the roadmap is new, so every section counts as changed):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SU2ModularInvariantClassification §0.1 | yes, open | yes | labels 1,…,n−1, height n = level + 2 |
| 0.2 | GraphSpectra §3.2 | yes, main | yes | simple top eigenvalue with positive eigenvector |
| 0.2 | LineSystemsAndSwitching §§2.2, 2.4 | yes, main | yes | Smith's theorem; index 2cos(π/h) |
| 0.2 | SU2ModularInvariantClassification §3.4 | yes, open | yes | spectra with multiplicities, repeated D exponent |
| 0.3 | TensorMoritaAndCentres §0.3 | yes, open revision | yes | V ↦ V ⊗_A −, monoidal for F∘G; take A = ℂ^I |
| 1.2 | TemperleyLieb §§3.1a, 6.8, 7.2, 7.5, 8.1 | yes, main | yes | universal property, ideal generated by f_(ℓ−1), quotient, extension |
| 1.2 | QuantumGroupsAtRootsOfUnity §10.2 | yes, main | yes | comparison at δ = −[2]_q, also after semisimplification |
| 2.2 | FiniteTensorAndExactModuleCategories §§3.1–3.2 | yes, main | yes | both reconstruction hypotheses are verified in §2.2 |
| 2.2 | TensorMoritaAndCentres §§0.1–0.2 | yes, main | yes | bimodules and module functors |
| 2.2 | TensorMoritaAndCentres §2.2 | yes, main | not this notion | tensor-category Morita equivalence; §0.2 supplies the need (C07) |
| 2.3 | QuantumGroupsAtRootsOfUnity §2.3 | yes, main | yes | spherical structure and twist |
| 2.3 | FullCentresAndModularInvariants §0.2 | yes, open | yes | trace-nondegenerate ⇔ canonical normalized Frobenius |
| 2.4 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes, main | yes | braiding and twist |
| 3.1 | TensorMoritaAndCentres §1.3 | yes, open revision | yes | α± for a nonzero finite exact module category |
| 3.1 | FullCentresAndModularInvariants §§2.1–2.2 | yes, open | yes | dim Hom(𝟙,Z(A)) = 1; M_A commutes with S,T |
| 3.1 | SU2ModularInvariantClassification §4.1 | yes, open | yes | label shift, inverse-twist T |
| 3.2 | SU2ModularInvariantClassification §§0.1–0.2, 3.4 | yes, open | yes | S, labels, exponent multisets |
| 3.2 | QuantumGroupModularData §4.3 | yes, main | yes | sMat = √(2/ℓ) sin((a+1)(b+1)π/ℓ) |
| 3.3 | FullCentresAndModularInvariants §§0.2, 1.1 | yes, open | yes | left centres; Morita transport |
| 3.3 | SU2ModularInvariantClassification §§3.1–3.4 | yes, open | yes | numerical classification |
| 3.4 | FullCentresAndModularInvariants §1.1 | yes, open | yes | Morita transport of the full centre |
| 3.5 | FullCentresAndModularInvariants §§0.2, 1.2, 2.1–2.2 | yes, open | yes | E, left-centre model, dual-index M_A |
| 3.5 | TensorMoritaAndCentres §§0.1–0.3, 1.3 | yes; §§0.3, 1.3 open revision | yes | − ⊗_A B, order of composition, α± constraints |
| 3.5 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1–3.2 | yes, main | yes | right modules with left C-action |
| 3.6 | FullCentresAndModularInvariants §§2.1–2.2 | yes, open | yes | M_A and its commutation |
| 3.6 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1–3.2 | yes, main | yes | not yet in the contract entry (C05) |
| 3.6 | PivotalSpherical §§3.1–3.4 | yes, main | yes | dual bases; not yet in the contracts (C05) |
| 3.6 | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, main | yes | S² = dim(C)E; eigenvalues S_XY/d_X |

Adversarial pass:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 fused matrices | A_2–A_8, D_4–D_10, E6–E8, T_1–T_6 | N_0,…,N_(h−2) ≥ 0, N_(h−1) = 0, N_(h−2) ≠ 0 for all; E7: N_17 = 0, N_16 ≠ 0 | true | none |
| 0.2 classification and Lean form | h = 3; single vertex; D_4 at h = 6 | h = 3: A_2 and T_1 = [1] have N_2 = 0; A = [0] has N_2 = −1, excluded | true | none |
| 0.3 matrix endofunctors | I a point; I of two points | point: W ⊗ V. Two: (W∘Z)_ik = ⨁_j W_ij ⊗ Z_jk; dual (W∨)_ij = (W_ji)∨ | agree | none |
| 1.1 trace equation | T_1 at h = 3; A_2 at h = 3 | T_1: E/E = 1 against −q−q⁻¹ = −1, no solution; A_2: E_12/E_21 = −1, solution | true | none |
| 1.2 descent | quantum order at δ = −q−q⁻¹, q = exp(πi/h) | [h] = 0, [k] ≠ 0 for 1 ≤ k < h; EO: N = 2h, N∗ = h, f_(h−1) | agree | none |
| 1.3 construction | edge i—j, r = εv | E_ij/E_ji = r_j/r_i; sum (Ar)_i/r_i = −d; required −d | agree | none |
| 1.4 tadpoles | T_r at h = 2r+1 | exponents 1,3,…,2r−1; −d needs exponent 2r, even: absent | true | none |
| 2.1 classification | h = 3, 4, 5, 6, 12, 18, 30 | diagrams: 1, 1, 1, 2, 3, 3, 3; EO 3.12(i) with N/2 = h | agree | none |
| 2.2 internal-End supports | longest-arm end of each graph | D_r {0,h−2}; E6 {0,6}; E7 {0,8,16}; E8 {0,10,18,28}, multiplicity 1; O's table the same | agree | none |
| 2.3 trace and Frobenius | [m,m] with m of trace dimension 0 (nonstandard pivotal, m = 1 ⊕ V_1, d = −1) | regular trace is dim(m)·tr = 0, so degenerate; here v_i > 0, so nondegenerate | hypothesis needed, present | none |
| 2.4 associator and commutativity | l = 1, 2, 4 | c² on V_l is (−1)^l: nontrivial for l odd; θ = i^l: −1 at l = 2, 1 at l = 4 | true; wording | C06 |
| 3.1 Z_ab | A = 𝟙; a = b = 0 | β±(V_a) = V_a: Z = identity; Z_00 = dim End_A\|A(A) = 1 | true | none |
| 3.2 exponents and rank | all families of 0.1 | Tr P_a integral: D_4 {1,3,3,5}, E7 {1,5,7,9,11,13,17}; sum = number of vertices; P_a² = P_a to 5e−15 | true | none |
| 3.3 E7 | height 18 | x_3 = 1, x_9 = −1: M_33 = 0, M_39 = M_93 = 1, M_99 = 1, so xᵀE7x = 0 − 2 + 1 = −1 | true | none |
| 3.4 bijection | h odd; h = 4; h = 6; h = 12, 18, 30 | matrices 1, 1, 2, 3; diagrams 1, 1 (D_3 = A_3), 2, 3 | agree | none |
| 3.5 general comparison | ℤ/3, ℤ/5, ℤ/9, ℤ/15 with A = ℂ[H]; A = 𝟙 | dim Hom(B⁻(j),B⁺(i)) commutes with S,T, M_00 = 1; A = 𝟙: M = identity, K = conjugation | true | C03, C04 |
| 3.5 index conversion | FRS1 (5.64)–(5.65) against §3.5 | dim Hom(α⁻(U_j),α⁺(U_i)) = Z(i∨,j) = Z(i,j∨) = K_A(i,j∨) = M_A(i,j) | agree | none |
| 3.5 maps τ± | hexagon for U ⊗ X ⊗ m | τ⁺ carries the identity constraint to c_(U,X), τ⁻ to c_(X,U)⁻¹; supplier's α± the same | agree | none |
| 3.6 rank and spectrum | the same (n,H); Mat_n(ℂ) in Vec | \|J\| = Tr M: 3,1,1,3,1,5 on both sides; multiplicity of χ_i = M_ii for all i; Mat_n: 1 | true | none |

- Source locators checked against the text: 23 (EO §2.1 (1), Theorems 2.3, 2.5 with (3), 3.5 step 2, 3.12(i)–(ii), Lemma 3.7, Proposition 3.10; O §5.3 Claim 4, §6.2, Lemma 7, Theorem 6 and its table; FRS1 Theorem 5.1, Lemma 5.6, Proposition 5.7, (5.64)–(5.65), Theorems 5.18, 5.20(iv), Remark 5.21(ii)–(iii), Proposition 5.22; FFRS §3.5 (3.9), (A.1)–(A.3); KR Proposition 2.7, §4.2 after (4.6)); none wrong.
- Library declarations opened at the pin: `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one` (Tau Ceti, `LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`), `SimpleGraph.Connected.perronFrobenius`; `CartanMatrix.D`, `CartanMatrix.E`, `Matrix.IsIrreducible` (Mathlib). Cross-roadmap citations resolved: the 28 rows above.
- `Suggested.lean` elaborates with one `sorry` as its only warning; the four elaborated types agree with §§0.1–0.2; the theorem does not close by a one-tactic probe. Dependency check: 71 roadmaps, 260 edges, 0 problems. Title and description read against the head: no sentence contradicted; no file outside the folder changes.
- Downstream use: classification of indecomposable module categories (§2.1), 4 clauses: fixed category C_h → QuantumGroupsAtRootsOfUnity §10.2 with TemperleyLieb §7.5; module action and equivalence → FiniteTensorAndExactModuleCategories §1.1 and §1.2 here; diagram of height h → §0.1; uniqueness of coherent action → §1.4.
- Downstream use: realization bijection (§3.4), 4 clauses: module categories → §2.1; algebras up to Morita equivalence → §2.2 and FullCentresAndModularInvariants §1.1; coefficient matrix → §3.1 through §3.5; physical matrices → SU2ModularInvariantClassification §§0.2, 3.4 and §3.3 here.
- Filed text: none found.

Overlap check: read FullCentresAndModularInvariants, SU2ModularInvariantClassification, TensorMoritaAndCentres, TypeAFusionReconstruction, G2TensorCategoryReconstruction, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard; the general comparison and rank theorems are stated only here (§§3.5–3.6), braided induction is owned by TensorMoritaAndCentres §1.3 and cited, the A–D–E spectra by SU2ModularInvariantClassification §3.4 and cited; nothing else shared.

Source independence: 9 passages compared with 5 sources (EO, O, FRS1, FFRS, KR), none shared beyond forced formulas; largest share O and EO, 8 of 31 citations each; contents compared with EO and O: independent (EO §§2–3 cover only Layer 1 and §2.1, in the order the needs lines force; Layers 0, 3 and §§2.2–2.4 have no counterpart sequence).

Research link: Layers 0–2 are the classification of module categories over the SU(2) fusion categories of Ostrik (2003) and Etingof–Ostrik (2004); Layer 3 compares it, through Fuchs–Runkel–Schweigert (2002) and Kong–Runkel (2008), with the Cappelli–Itzykson–Zuber classification. Rests on the README's references and the five texts read.

Scope: mainstream mathematics — Ostrik, Transformation Groups 8 (2003); Etingof–Ostrik, Mathematical Research Letters 11 (2004); Fuchs–Runkel–Schweigert, Nuclear Physics B 646 (2002); Kong–Runkel, Advances in Mathematics 219 (2008); venues from Crossref records, two reread now, two in the previous review. No source author is the pull request's author. Lowest rung: Tau Ceti's Perron–Frobenius.

## Not verifiable

- Whether the needs of the sections show no cycle once SU2ModularInvariantClassification and the revision of TensorMoritaAndCentres are on main: the check could not be run on a tree that has them. The description reports such a run with no findings; I did not repeat it.
- The published numbering of [EO] and [O] against the arXiv v1 numbering the README cites (paywalled journal texts).
- The hosted check results the description quotes.

Automatic checks set aside as false positives: the section check — its cycle between §§3.2 and 3.4 and its undefined "§4.1" come from reading "SU2ModularInvariantClassification §§0.1–0.2, 3.4" and "§4.1", ids of a roadmap not yet on main, as this roadmap's own (§3.2 here does not need §3.4 here, and the needs lines among this roadmap's own sections have no cycle); its four unresolved citations of TensorMoritaAndCentres §§0.3 and 1.3 are sections that exist at the head of that roadmap's open revision, which the description names as a dependency.

## Source issues

- none

## For the human reviewers

- Three suppliers are open pull requests of the same author (FullCentresAndModularInvariants, SU2ModularInvariantClassification, and a revision of TensorMoritaAndCentres that alone defines the cited §§0.3 and 1.3). The description lists all three; the merge order is yours to set.
