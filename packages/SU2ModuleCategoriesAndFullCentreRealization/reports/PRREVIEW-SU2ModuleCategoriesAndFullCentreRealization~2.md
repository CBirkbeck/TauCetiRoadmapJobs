# Review of SU2ModuleCategoriesAndFullCentreRealization (pull request #6919 at 15fb727)
**Verdict:** needs changes

**Summary.** Changes are needed: one finding. §§3.1 and 3.2 take the general comparison of α-induction with full-centre coefficients, and the general count of simple modules with its spectral multiplicities, from FullCentresAndModularInvariants §§2.3–2.4, and that roadmap has no such sections at the head of its pull request, so the two statements the realization rests on are stated nowhere. Four of the five findings of the previous review are repaired and the fifth is the one above; no statement I recomputed is false. There are four small corrections and two format notes. Nothing new is left for a human beyond the merge order of the three open suppliers.

## R01 (P1) — §§3.1 and 3.2 consume FullCentresAndModularInvariants §§2.3 and 2.4, which do not exist

The whole of Layer 3 rests on two general theorems: that `dim Hom(α⁺(U_i), α⁻(U_j))` is the full-centre coefficient `M_A(i,j)` (§3.1, lines 306–318), and that the number of simple modules is `Tr(M_A)` with the multiplicity of the fusion character labelled a equal to `M_A(a,a)` (§3.2, lines 336–341). Both are cited as supplied ("Consume … the general modular-category comparison from FullCentresAndModularInvariants §2.3"; "the general simple-module rank and spectral-multiplicity theorem of FullCentresAndModularInvariants §2.4"), on the needs lines 325 and 355 and in the supplier contracts (lines 461–463). At the head of that roadmap's pull request Layer 2 ends at §2.2: its sections are 0.1, 0.2, 1.1, 1.2, 2.1, 2.2, and none of them states either theorem (§2.2 defines `M_A` from the decomposition of the full centre and proves S and T commutation; α-induction appears only in its reference list). The scope section says so itself: "FullCentresAndModularInvariants §§2.3–2.4 must supply the general coefficient and spectral comparisons" (line 410). An implementer of §3.1 or §3.2 therefore has no statement to use, with no hypotheses, no index convention and no owner.

The smallest change, since the supplier is itself still a pull request: state the two theorems in this roadmap, each in a section of its own at the start of Layer 3, for a modular tensor category over ℂ and a simple trace-nondegenerate algebra A (the scope of FullCentresAndModularInvariants §2.1), with a sentence saying that it belongs to Layer 2 of FullCentresAndModularInvariants; have §§3.1–3.2 cite those sections; and delete the paragraph at line 410. The sources already cited carry both, and I checked them: for the first, [FRS1] Proposition 5.7 with (5.64)–(5.65) (in its convention `dim Hom_{A|A}(α⁻(U_k), α⁺(U_l)) = Z_(l̄,k)`) and [FFRS] (A.3); for the second, [FRS1] Theorem 5.18 (`tr(C Z)` simple modules) and Theorem 5.20(iv) with Remark 5.21(ii) (eigenvalues `S_(k,a)/S_(0,a)` with multiplicity `Z_(a,ā)`). The statements must fix which of left or right modules, which of α⁺ and α⁻ comes first, and the dual on the second index, since those are exactly what the text calls "the supplier's explicit adapter". If the two sections are instead added to FullCentresAndModularInvariants in its own pull request, the citations here become true as they stand once that head has them.

## C01 — §0.2 never states the classification that `fusionGraph_classification` asserts

§0.2 proves that the spectral radius is `2 cos(π/h)`, describes the reduction, and then says "State the classification using `fused`, `chainAdjacency` and `tadpoleAdjacency`" (line 106), but the conclusion itself is nowhere in the README: that A is, up to relabelling, the adjacency matrix of `A_(h−1)`, of `D_r` with `h = 2r−2` and `r ≥ 4`, of E6, E7 or E8 with `h = 12, 18, 30`, or of `T_r` with `h = 2r+1`. The Lean statement has it; the prose it is the signature of does not, so the two cannot be compared. One sentence in §0.2 with that list repairs it.

## C02 — The [KR] entry places the diagonal coefficient in the proof of Theorem 1.1 (ii) ⇒ (i); it is in §4.2

The reference list (lines 519–520) and §3.2 (line 362) cite "the local-coupling construction in the proof of Theorem 1.1(ii) ⇒ (i), including the diagonal full-centre coefficient". The statement that the number of local couplings on `U_i` equals `dim Hom(Z(A), U_i × U_i∨)` stands in §4.2 of [KR], in the paragraph after equation (4.6), where it is quoted from [FRS1] Lemma 5.6 and not proved; the passage headed "Proof of (ii) ⇒ (i)" is in §4.4 and does not contain it. Cite "[KR] §4.2, after (4.6)", and [FRS1] Lemma 5.6 for the proof.

## C03 — The supplier contracts list a section no target uses and omit a roadmap one target uses

"From TensorMoritaAndCentres" says §§1.2–1.3 supply the double centralizer and braided induction (line 454); since §3.2 dropped its citation of §1.2, no needs line uses §1.2. The needs line of §3.2 cites QuantumGroupModularData §4.3 for sine orthogonality (line 357), and the contracts have no entry for that roadmap. Drop §1.2 from the first and add a `### From QuantumGroupModularData` entry for the second.

## C04 — `VertexCategory` serves no statement of `Suggested.lean`

The file's one theorem uses `fused`, `chainAdjacency` and `tadpoleAdjacency`; `VertexCategory` (line 21) appears in no statement, so it tests nothing and an implementer learns nothing from it. It would stay if a theorem of §0.3 were stated on it (for instance the equivalence of its ℂ-linear endofunctors with matrices of vector spaces); otherwise the README's sentence "Use the native category `Discrete I ⥤ FGModuleCat ℂ`" already carries it.

## N01 — One needs line names its supplier differently from the others

The needs line of §3.3 (line 378) writes `TauCetiRoadmap.SU2ModularInvariantClassification §§3.1–3.4`; every other line writes the bare roadmap name. Use the bare name.

## N02 — §0.1 cites a supplier in its source paragraph that its needs line omits

"on SU2ModularInvariantClassification §§0.1–0.2 conventions" (line 85) is not on the needs line of §0.1, which lists Mathlib only. Either the recurrence needs nothing from that roadmap (then drop the clause) or the needs line should carry it.

## Verified sound

Previous findings at this head:

| previous finding | passage at this head | state |
|---|---|---|
| R01 no locators; Layer 3 without a source | "Source: [FRS1] §5.4, Proposition 5.7 and equations (5.64)–(5.65), with Theorem 5.1" (3.1); a source or own-deduction paragraph in every section | repaired |
| R02 §§3.1–3.2 stated for SU(2) only | "Consume … the general modular-category comparison from FullCentresAndModularInvariants §2.3" | not repaired: the cited sections do not exist (R01 above) |
| R03 four blocks restated | "Use the native irreducible-matrix Perron–Frobenius results `Matrix.IsIrreducible.exists_mulVec_eq_smul`…"; LineSystemsAndSwitching §§2.2, 2.4; FiniteTensorAndExactModuleCategories §§3.1–3.2; TemperleyLieb §§3.1a, 7.2, 8.1 | repaired |
| R04 no theorem in `Suggested.lean` | `theorem fusionGraph_classification`; docstring names §§2.1, 3.3, 3.4 and what each lacks | repaired |
| R05 wrong section for the regular trace | "FullCentresAndModularInvariants §0.2" on the needs line of 2.3 | repaired |
| C01 undeclared Mathlib names | sentence gone | repaired |
| C02 free universe | `FGModuleCat.{0} ℂ` | repaired |
| N01 docstrings, names in README | docstrings say what is defined; §§0.2–0.3 name the declarations | repaired |

Supplier citations (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | GraphSpectra §3.2 | yes, main | yes | simple Perron eigenvalue, positive eigenvector |
| 0.2 | LineSystemsAndSwitching §§2.2, 2.4 | yes, main | yes | Smith's theorem; index `2 cos(π/h)` |
| 0.2 | SU2ModularInvariantClassification §3.4 | yes, open | yes | Cartan eigenvalues `4 sin²(πm/(2n))` with multiplicities |
| 0.3 | TensorMoritaAndCentres §0.3 | yes, open revision only | yes | source-composition tensor |
| 1.2 | TemperleyLieb §§3.1a, 6.8, 7.2, 7.5, 8.1 | yes, main | yes | universal property, ideal generation, quotient, Mat/Karoubi extension |
| 1.2 | QuantumGroupsAtRootsOfUnity §10.2 | yes, main | yes | comparison at `−[2]_q` |
| 2.2 | FiniteTensorAndExactModuleCategories §§3.1–3.2 | yes, main | yes | `[m,m]`; `M ≌ RightMod([m,m])` under two hypotheses |
| 2.2 | TensorMoritaAndCentres §§0.1–0.2, 2.2 | yes, main | yes | relative tensor, bimodules, Morita witnesses |
| 2.3 | QuantumGroupsAtRootsOfUnity §2.3 | yes, main | yes | ribbon structure and twist |
| 2.3 | FullCentresAndModularInvariants §0.2 | yes, open | yes | Frobenius structure of a trace-nondegenerate algebra |
| 2.4 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes, main | yes | braiding, twist |
| 3.1 | TensorMoritaAndCentres §1.3 | yes, open revision only | yes | α⁺, α⁻ |
| 3.1 | FullCentresAndModularInvariants §§2.1–2.2 | yes, open | yes | `M_A`, `M_A(0,0) = 1`, S and T commutation |
| 3.1 | FullCentresAndModularInvariants §2.3 | no | — | R01 |
| 3.1 | SU2ModularInvariantClassification §4.1 | yes, open | yes | label shift, `T = exp(πi/(2n)) T_cat⁻¹` |
| 3.2 | FullCentresAndModularInvariants §2.4 | no | — | R01 |
| 3.2 | SU2ModularInvariantClassification §§0.1–0.2, 3.4 | yes, open | yes | S, labels, exponent multisets |
| 3.2 | QuantumGroupModularData §4.3 | yes, main | yes | sine orthogonality; absent from the contracts (C03) |
| 3.3 | FullCentresAndModularInvariants §§0.2, 1.1 | yes, open | yes | left centres, Morita transport |
| 3.3 | SU2ModularInvariantClassification §§3.1–3.4 | yes, open | yes | the numerical classification |
| 3.4 | FullCentresAndModularInvariants §1.1 | yes, open | yes | `Z(A) ≅ Z(B)` for Morita witnesses |

Adversarial pass:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 fused matrices and Check | `tadpoleAdjacency 1`, `chainAdjacency 2`, `2 − D 4`, `tadpoleAdjacency 2` | by `decide`: N_2 = 0; N_2 = 0 and N_3 ≠ 0; N_5 = 0; N_4 = 0 | true | none |
| 0.2 radius selection | eigenvalue `2cos(πk/h)`, k ≥ 2 | `U_a = sin((a+1)kπ/h)/sin(kπ/h) < 0` at `a+1 = ⌊h/k⌋+1 ≤ h−1` (h=3,k=2: sin(4π/3)) | only k = 1 | none |
| 0.2 h is pinned | A_2 at h = 6 | N_3 = −A, N_5 = 0: nonnegativity fails at a = 3 < 5 | excluded | none |
| `fusionGraph_classification` | I empty; A = [0]; A = [1]; A = [2]; loop inside a path of 3; loops at both ends | empty: hypotheses hold, conclusion false, so `[Nonempty I]` needed (present); [0]: N_2 = −1; [1]: T_1, h = 3; [2]: N_a = a+1; radius 2 in both loop cases | true as stated | C01 |
| 0.3 composition | F_W ∘ F_Z | `(W⊗Z)_ik = ⨁_j W_ij ⊗ Z_jk` both sides | agree | C04 |
| 1.1 main equation | EO Theorem 2.5, eq. (3) | `Σ_j Tr(E_ij (E_jiᵗ)⁻¹) = −q−q⁻¹` in both | agree | none |
| 1.2 descent | N = 2h | EO Theorem 2.3: N∗ = h, idempotent `f_(h−1)` | agree | none |
| 1.3 vertex equation | `E_ij = r_j`, `r = ε v` | `Σ_j r_j/r_i = (A r)_i/r_i = −d` | true | none |
| 1.4 tadpole spectrum | T_1, T_2 | 1 = 2cos(π/3); (1±√5)/2 = 2cos(π/5), 2cos(3π/5); −d would need index 2r | true | none |
| 2.1 classification | EO Theorem 3.12(i), O Theorem 6 | A–D–E of Coxeter number N/2 = h; T excluded for N even | agree | none |
| 2.2 supports | D, E6, E7, E8 | {0,h−2}; {0,6}; {0,8,16}; {0,10,18,28} (O, proof of Theorem 6) | as stated | none |
| 2.4 associator and commutativity | l even, odd; D_odd, E7 | twist of V_l = i^l: ±1, ±i (O Lemma 7); D_odd: l ≡ 2 mod 4, twist −1; V_8 at h = 18: twist ≠ 1 | true | none |
| 3.1 raw FRS convention | FRS1 (5.64)–(5.65) | `dim Hom(α⁻(U_k), α⁺(U_l)) = Z_(l̄,k)` in both | agree | R01 |
| 3.2 projectors | orthogonality of S | `N_b` on the `2cos(πa/h)` eigenspace = `S_(b,a−1)/S_(0,a−1)`; `Σ_a S_(0,a−1)S_(b,a−1) = δ_b0` gives `Σ P_a = I` | true | R01 |
| 3.2 trace convention | FRS1 Theorem 5.18 | number of simple modules = `tr(C Z)` | agree with "Tr(C Z_FRS)" | R01, C02 |
| 3.3 Check | E7 matrix at x_3 = x_15 = 1, x_9 = −1 | 1 − 4 = −3 | true | none |
| 3.4 bijection | h = 3, 4, 12, 18, 30 | graphs 1, 1, 3, 3, 3 = matrices 1, 1, 3, 3, 3 | consistent | R01 |

Downstream use: classification of §2.1, 4 clauses: C_h → Conventions with TemperleyLieb §7.5 and QuantumGroupsAtRootsOfUnity §10.2; module category and equivalence → Conventions, TensorMoritaAndCentres §0.3; diagrams of height h → 0.1, 0.2; the bijection → 1.3, 1.4. Not statable at the pins (no semisimplified tilting category as a declaration); the docstring says so.

Downstream use: realization bijection of §3.4, 5 clauses: internal-End algebra → 2.2; Morita class → TensorMoritaAndCentres §2.2; full centre and `M_A` → FullCentresAndModularInvariants §§1.1, 2.2; physical matrix → SU2ModularInvariantClassification §§0.2, 3.4; equality of `M_A` with the α-induction matrix and of its diagonal with the graph's exponents → no provider (R01).

- Source locators checked against the text: 19 (EO §2.1, Theorems 2.3, 2.5 with (3), 3.5 with its proof, Lemma 3.7, Proposition 3.10, Theorem 3.12; O Lemma 7, §6.2, Theorem 6, §5.3 Claim 4; FRS1 Theorem 5.1, (5.64)–(5.65), Proposition 5.7, Theorems 5.18, 5.20(iv), Remark 5.21, Proposition 5.22; FFRS (3.9), (A.1)–(A.3); KR Proposition 2.7, §4.2).
- Library declarations opened at the pin: `Matrix.IsIrreducible` (Mathlib, `LinearAlgebra/Matrix/Irreducible/Defs.lean`), `CartanMatrix.D`, `CartanMatrix.E`, Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`, `SimpleGraph.Connected.perronFrobenius`.
- Cross-roadmap citations resolved: 21 rows above, 2 not found.
- Automatic checks: all passed. Dependency check: `depcheck: 49 roadmaps, 172 edges, 0 problem(s)`.
- `Suggested.lean` elaborates with `sorry` as its only warning; the five elaborated types were compared with the README, nothing lost. The one sorried theorem does not close by one tactic; six `decide` instances of `fused` on a copy agree with §0.1.

Overlap check: read SU2ModularInvariantClassification, FullCentresAndModularInvariants, TensorMoritaAndCentres (open revision), ConcreteFusionCategories, FusionExtensionsAndBrauerPicard; the A–D–E spectra are owned by SU2ModularInvariantClassification §3.4 and cited; the general α-induction comparison has no owner (R01); nothing else shared.

Source independence: 12 passages compared with 5 sources, none shared; largest share O and EO, 8 of 22 locators each; contents compared with EO (its sections run the Temperley–Lieb presentation, the main equation, deformations of its solutions, roots of unity; the layers run graphs, actions, algebras and traces, full centres): independent.

Research link: Layers 0–2 are the classification of module categories over the SU(2) fusion categories of Ostrik (2003) and Etingof–Ostrik (2004); Layer 3 compares it, through Fuchs–Runkel–Schweigert (2002) and Kong–Runkel (2008), with the Cappelli–Itzykson–Zuber classification. Rests on the README's references and the five texts read.

Scope: mainstream mathematics — Ostrik, Transformation Groups 8 (2003); Etingof–Ostrik, Mathematical Research Letters 11 (2004); Fuchs–Runkel–Schweigert, Nuclear Physics B 646 (2002); Kong–Runkel, Advances in Mathematics 219 (2008); venues from the publishers' Crossref records. Authors differ from the pull request's author. Lowest rung: Tau Ceti's Temperley–Lieb category and Perron–Frobenius.

## Not verifiable

- Whether the semisimplified tilting category C_h can be written at the pins: Tau Ceti has the Temperley–Lieb category and Jones–Wenzl files; I found no declaration of the negligible quotient with its fusion structure and did not search further.
- The published numbering of [EO] and [O] against the arXiv v1 numbering the README cites: the journal texts are behind a paywall; the README says it uses the arXiv numbering.

## Source issues

- **Misprint** in EO (arXiv:math/0302130v1) at the proof of Theorem 3.12, p. 10: the source says a generalized tree with nondegenerate eigenvalue q+q⁻¹ gives a module category; it should be −q−q⁻¹, as in Proposition 3.10 and five lines later; affects nothing.

## For the human reviewers

- Three suppliers are open pull requests of the same author (FullCentresAndModularInvariants, SU2ModularInvariantClassification, and a revision of TensorMoritaAndCentres that alone defines the cited §§0.3 and 1.3); the description names all three. The merge order is yours to set.
