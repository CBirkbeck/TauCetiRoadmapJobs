# Review of SU2ModuleCategoriesAndFullCentreRealization (pull request #6919 at 3160907)
**Verdict:** needs changes

**Summary.** Changes are needed: five findings, none of which is a false statement. No instance tried in the adversarial pass refutes a statement (the fused matrices, cutoffs, internal-End supports, tadpole spectra and exponent multiplicities all compute as stated). What blocks is that the Layer 3 statements cite no source that states or proves them and are stated for SU(2) only although the cited source states them for every modular category; that four blocks restate what the pinned Tau Ceti and roadmaps on main already have; that `Suggested.lean` states no theorem although the Layer 0 classification is statable; and one supplier citation that points at the wrong section. There are two small corrections and one format note. One question of merge order is left for a human.

## R01 (P2) — The Layer 3 statements have no source that states or proves them, and no target of the roadmap carries a locator

An implementer of §§3.1–3.4 has nothing to check the statements against, and a reader cannot tell which of the fifteen targets are theorems of the literature and which are this roadmap's own. No section cites a source at its claim; the only locators are in the reference list. I read both sources at the places that list names. Ostrik's §5 opens by saying that it gives no proofs and that a sceptical reader may take its Claims as conjectures (O, p. 17); Claim 1 (commutation with S and T, §5.2) and Claim 4 (rank of M equals Tr Z, equal exponent multisets, §5.3) are the statements of §3.1 and §3.2. Ostrik's paper never mentions a full centre, and neither source states that the full centre of the module category of type X has the Cappelli–Itzykson–Zuber matrix of type X for D-odd and E7 (§§3.3–3.4). The README says as much of §5 in its reference list, but then §§3.1–3.4 rest on no citation at all.

The smallest change: put a locator at each claim, and for Layer 3 cite a source that states each result (see the question below), or state plainly in §3.2 and §3.4 which statement is cited from where and which proof is this roadmap's own. The locators I verified, for the other layers: the self-duality scalar −(q+q⁻¹), Etingof–Ostrik §2.1, eq. (1); §1.2, Etingof–Ostrik Theorem 2.3 (with N∗ = h for q = exp(πi/h)); §§0.3 and 1.1, Theorem 2.5 and equation (3); §1.3, the construction in step 2 of the proof of Theorem 3.5; §1.4, Lemma 3.7 and Proposition 3.10; §2.1, Etingof–Ostrik Theorem 3.12(i) and Ostrik Theorem 6; the list of underlying objects in §2.2, the table in the proof of Ostrik's Theorem 6 (p. 22); the first sentence of §2.4, Ostrik Lemma 7. The reference list names two results of Etingof–Ostrik by the labels of the TeX source (`turaev2`, `nond`), which a reader of the paper cannot see: they are Theorem 2.3 and Proposition 3.10, and the "final root-of-unity theorem" is Theorem 3.12.

## R02 (P2) — §§3.1 and 3.2 state for SU(2) alone what the cited source states for every modular category

A roadmap plans the general statement and keeps the special case as a Check; a later roadmap on SU(3) would otherwise have to plan the same comparison again. Ostrik's §5 is set for a braided (§5.1), ribbon (§5.2) and then modular (§5.3) category C with an indecomposable semisimple module category: the matrix `Z_λμ = dim Hom(α⁺(X_λ), α⁻(X_μ))`, Claim 1 and Claim 4 are stated there in that generality. The proof route of §3.2 (lines 271–276: module natural transformations, the internal-Hom adjunction, the nondegenerate trace pairing, the full-centre comparison) uses nothing of SU(2) either; only the closed form of the projector `P_a` through the sine matrix does.

The smallest change: state the identification of `dim Hom(α⁺(U_i), α⁻(U_j))` with the full-centre coefficient `M_A(i,j)`, and the identity rank(M) = Tr(Z) with the equality of exponent multisets, for a modular tensor category over ℂ and M the modules of a simple trace-nondegenerate algebra (the scope of FullCentresAndModularInvariants §2.2), each in a section of its own with a sentence saying that it belongs to Layer 2 of FullCentresAndModularInvariants; then §§3.1–3.2 specialise them to C_h, where the formula for `P_a` and the multiplicity of `2 cos(πa/h)` remain.

## R03 (P2) — Four blocks are planned here that the pinned Tau Ceti or a roadmap on main already states

Each would be built twice. What I opened:

- §0.2, lines 91–96, plans the Perron eigenvector and its simplicity for connected symmetric nonnegative matrices and says no general Perron–Frobenius library is assumed "at the pinned Mathlib revision". The pinned Tau Ceti has it: `Matrix.IsIrreducible.exists_mulVec_eq_smul` and `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`) and `SimpleGraph.Connected.perronFrobenius` (`TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.lean`); GraphSpectra §3.2 states it for graphs.
- §0.2, lines 86–91, plans the classification of connected graphs of radius below 2 and the radius `2 cos(π/h)`. For simple graphs these are LineSystemsAndSwitching §2.2 (Smith's theorem, on Tau Ceti's `SimpleGraph.posDef_graphCartanMatrix_iff`) and §2.4 (the index of a Dynkin diagram). The A–D–E spectra with multiplicities, asked for again in §3.2 (line 279), are SU2ModularInvariantClassification §3.4. What is this roadmap's own is the reduction from nonnegative integral symmetric matrices to simple graphs (no multiple edge, at most one loop), the tadpoles with their spectra, and the argument from the fused matrices to the radius.
- §2.2, lines 199–201, plans the internal End `[m,m]`, its algebra structure and `M ≌ Mod([m,m])`. These are FiniteTensorAndExactModuleCategories §§3.1–3.2, whose two hypotheses hold for a simple object of an indecomposable semisimple module category.
- §1.2, lines 136–139, plans the functor out of the Temperley–Lieb category determined by a self-duality and its universal property, and the contract line 345 says that §1.2 "builds its action universal property". That is TemperleyLieb §3.1a; the extension to the Karoubi envelope is its §8.1 and the factorisation through a quotient by a tensor ideal its §7.2. §1.2 cites only §§3.1–3.2, 6.8 and 7.5.

The smallest change: in each place cite the declaration or section and keep only what is new (in §0.2 the reduction and the tadpoles; in §2.2 the computation of the underlying objects, simplicity and separability; in §1.2 the criterion that the functor descends exactly when the image of `f_(h−1)` vanishes), and list the four suppliers in the supplier contracts. The description's sentence that the pinned Mathlib lacks the library, "so the symmetric specialization needed here is an explicit target", then goes too.

## R04 (P2) — `Suggested.lean` states no theorem, although the classification of §0.2 is statable with its own definitions

The file is the roadmap's acceptance test and has six definitions and nothing to test: no implementer can tell from it when Layer 0 is done, and its docstring does not say which headline theorems cannot be stated or what each lacks. The classification of §0.2 needs only `fused`, `chainAdjacency`, `tadpoleAdjacency` and Mathlib's Cartan matrices. This elaborates at the pins on a copy of the file (`sorry` the only warning):

```lean
theorem probe_classification (h : ℕ) (hh : 3 ≤ h) {I : Type} [Fintype I] [DecidableEq I]
    (A : Matrix I I ℤ) (hs : A.IsSymm) (hirr : A.IsIrreducible)
    (hN : ∀ a < h - 1, ∀ i j, 0 ≤ fused A a i j) (hcut : fused A (h - 1) = 0) :
    (∃ e : I ≃ Fin (h - 1), A.reindex e e = chainAdjacency (h - 1)) ∨
    (∃ r, 4 ≤ r ∧ h = 2 * r - 2 ∧ ∃ e : I ≃ Fin r, A.reindex e e = 2 - CartanMatrix.D r) ∨
    (h = 12 ∧ ∃ e : I ≃ Fin 6, A.reindex e e = 2 - CartanMatrix.E 6) ∨
    (h = 18 ∧ ∃ e : I ≃ Fin 7, A.reindex e e = 2 - CartanMatrix.E 7) ∨
    (h = 30 ∧ ∃ e : I ≃ Fin 8, A.reindex e e = 2 - CartanMatrix.E 8) ∨
    (∃ r, h = 2 * r + 1 ∧ ∃ e : I ≃ Fin r, A.reindex e e = tadpoleAdjacency r) := sorry
```

The smallest change: state this theorem (in the author's own form), and name in the module docstring each headline that is not statable (the classification of §2.1, the realization of §3.3, the bijection of §3.4) with the carrier it lacks. `Labels` and `internalEndMultiplicity` serve no statement of the file as it stands; they stay only if a stated theorem uses them.

## R05 (P2) — §2.3 cites FullCentresAndModularInvariants §1.2 for the regular trace, which that section does not state

§2.3 proves nondegeneracy "of the canonical regular trace used by FullCentresAndModularInvariants" and builds the Frobenius structure from it (lines 220–223), and its needs line gives §1.2 of that roadmap. At the head of its pull request, §1.2 is the doubled model `C ⊠ C^rev ≃ Z(C)` and the algebra `Q`; the trace pairing of left multiplication is defined in that roadmap's Conventions ("trace-nondegenerate"), and the canonical symmetric Frobenius structure of a trace-nondegenerate algebra is the third paragraph of its §0.2. An implementer who follows the needs line finds neither. Cite §0.2 on that line (§1.2 is used by §3.1, through §2.1 there).

## C01 — The supplier contracts name two Mathlib declarations that do not exist at the pin, through a pull-request number

Lines 335–337 give `Matrix.exists_positive_eigenvector_of_irreducible` and `Matrix.pft_irreducible` in code font with a link to an open Mathlib pull request. Neither name occurs in the pinned Mathlib or Tau Ceti, so a reader who searches for them finds nothing, and the sentence dates the text. With R03 the sentence is replaced by the Tau Ceti declarations; otherwise say in prose that an open proposal to Mathlib exists, without names in code font.

## C02 — `VertexCategory` has a free universe that no argument fixes

`abbrev VertexCategory (I : Type) := Discrete I ⥤ FGModuleCat ℂ` elaborates to `Type → Type (u_1 + 1)`: the universe of the vector spaces is a parameter that appears in no argument, so every statement using it must supply it by hand or it is chosen silently. Writing `FGModuleCat.{0} ℂ` fixes it and changes nothing else.

## N01 — Form of `Suggested.lean`

The docstrings of `chainAdjacency` and `tadpoleAdjacency` do not say what is defined (the chain A_r with r vertices; the chain with a loop at the last vertex); the README names none of the six declarations, so the prose and the Lean cannot be matched.

## Questions for the author

- For §§3.1–3.2, is the intended source the theorem of Fuchs–Runkel–Schweigert (TFT construction of RCFT correlators I, 2002) that identifies `dim Hom(α⁺(U_i), α⁻(U_j))` with the torus coefficients, and the Böckenhauer–Evans–Kawahigashi papers for Tr Z? I did not open them, so I name no locator.
- §3.2's needs line cites TensorMoritaAndCentres §1.2 (the double-dual comparison). Which step of the trace identity uses it? The route as written does not say.

## Verified sound

Supplier citations (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | TensorMoritaAndCentres §0.3 | yes, at the head of its open revision; not on main | yes | source-composition tensor, `MonoidalOpposite` |
| 1.2 | TemperleyLieb §§3.1–3.2 | yes, main | yes | category and pivotal structure; universal property is §3.1a (R03) |
| 1.2 | TemperleyLieb §6.8 | yes, main | yes | `f_(ℓ−1)` generates the negligible ideal, characteristic 0 |
| 1.2 | TemperleyLieb §7.5 | yes, main | yes | quotient with simples `X_0..X_(ℓ−2)` |
| 1.2 | QuantumGroupsAtRootsOfUnity §10.2 | yes, main | yes | `δ = −[2]_q`; pivotal twist by `(−1)^⟨λ,h⟩` |
| 2.2 | TensorMoritaAndCentres §§0.1–0.2 | yes, main | yes | relative tensor, module functors and bimodules |
| 2.2 | TensorMoritaAndCentres §2.2 | yes, main | yes | Morita witnesses |
| 2.3 | QuantumGroupsAtRootsOfUnity §2.3 | yes, main | yes | spherical, twist, quantum dimension |
| 2.3 | FullCentresAndModularInvariants §1.2 | yes, open | no | R05: pairing is in Conventions and §0.2 |
| 2.4 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes, main | yes | twist `q^((λ,λ+2ρ))` gives `i^l` on `V_l` |
| 3.1 | TensorMoritaAndCentres §1.3 | yes, open revision only | yes | α⁺, α⁻ with `c` and `c⁻¹` |
| 3.1 | FullCentresAndModularInvariants §§2.1–2.2 | yes, open | yes | `M_A`, `M_A(0,0)=1`, S and T commutation |
| 3.1 | SU2ModularInvariantClassification §4.1 | yes, open | yes | label shift, `T = exp(πi/(2n)) T_cat⁻¹` |
| 3.2 | TensorMoritaAndCentres §1.2 | yes, main | exists; use not visible | question above |
| 3.2 | SU2ModularInvariantClassification §§0.1–0.2 | yes, open | yes | S, labels, physical invariants |
| 3.3 | FullCentresAndModularInvariants §§0.2, 1.1 | yes, open | yes | left centres; Morita transport |
| 3.3 | SU2ModularInvariantClassification §§3.1–3.4 | yes, open | yes | classification and diagonal multisets |
| 3.4 | FullCentresAndModularInvariants §1.1 | yes, open | yes | `Z(A) ≅ Z(B)` for Morita witnesses |

Adversarial pass:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: scalar −q−q⁻¹, d > 0 | h = 3 | d = 1; EO (1) gives −q−q⁻¹ = −1 | agree | none |
| 0.1 cutoff and Check | A2, A3, A5, D4–D7, E6, E7, E8, T1–T4 | N_a ≥ 0 for a ≤ h−2 and N_(h−1) = 0 in all; E7: N_16 ≠ 0, N_17 = 0; T1: N = 1, 1, 0 | true | none |
| 0.2 radius 2cos(π/h) | same graphs; A = [0], [2], [[0,2],[2,0]] | radius − 2cos(π/h) = 0 to 1e−15; [0]: N_2 = −1; [2]: N_a = a+1, never 0 | true; degenerate matrices excluded by the hypotheses | R03 |
| 0.2 hypothesis pins h | A = [1], h = 3 and h = 6 | h = 3: N = 1,1,0; h = 6: N_3 = −1 | only h = 3 | none |
| 0.3 composition formula | F_W∘F_Z on V | (W⊗Z)_ik = ⨁_j W_ij ⊗ Z_jk on both sides | agree | C02 |
| 1.1 trace formula | one-dimensional W_ij; a loop | edge: E_ij/E_ji; loop: 1; equals EO equation (3) | agree | locator (R01) |
| 1.2 descent at f_(h−1) | q = exp(πi/h), N = 2h | EO Theorem 2.3: N∗ = N/2 = h, projector f_(h−1) | agree | R03 |
| 1.3 A r = −d r | D4–D7, E6–E8 | least eigenvalue + d = 0 to 1e−15; Σ_j r_j/r_i = −d | true | none |
| 1.4 tadpole spectrum | T1–T4 | spectrum = 2cos((2s−1)π/(2r+1)) to 1e−15; −d absent (T2: −1.618 vs −0.618, 1.618) | true | none |
| 1.4 Check | T1, h = 3 | loop trace 1, required −1, N_2 = 0 | true | none |
| 2.1 count of classes | h = 3, 4, 6, 12 | 1, 1 (D3 = A3), 2, 3; same as the supplier's count of matrices | agree | none |
| 2.2 underlying objects | end of longest arm, D4–D7, E6, E7, E8 | supports {0,h−2}; {0,6}; {0,8,16}; {0,10,18,28}, multiplicity 1 | as stated; Ostrik p. 22 | R03 |
| 2.3 trace weights | A v = d v | radius = d, so partial trace over V_1 multiplies by d | consistent | R05 |
| 2.4 associator class | l even, odd | twist of V_l = i^l: ±1 for l even, ±i for l odd; Ostrik Lemma 7 | true | none |
| 2.4 E7 not commutative | level 16 | twist of V_8 = exp(2πi·10/9) ≠ 1, of V_16 = 1 | consistent | none |
| 3.1 index convention | Hom(V_a ⊠ V_b∨, Z) | = Hom(α⁺(V_a), α⁻(V_b)), supplier's dual-index M_A | agree | R01, R02 |
| 3.2 projectors | E7, h = 18 | P_5² − P_5 = 0, P_1 P_5 = 0 numerically; P_a = eigenprojector by orthogonality of S | true | none |
| 3.2 Tr P_a | D4, D5, D6, D7, E6, E7, E8 | D4: (1,0,2,0,1); D6: 5 twice; E7: 1,5,7,9,11,13,17; E8: 1,7,11,13,17,19,23,29; sums = rank | exponent multisets | R01, R02 |
| 3.3 Check | E7 matrix at x_3 = x_15 = 1, x_9 = −1 | quadratic value −3 | true | none |
| 3.4 bijection | h = 3, 4, 12, 18, 30 | graphs 1, 1, 3, 3, 3; matrices 1, 1, 3, 3, 3; diagonals distinct per height | consistent | R01 |
| `fused`, adjacency definitions | r = 1, 2 | `fused (tadpoleAdjacency 1) 2 = 0` and `fused (chainAdjacency 2) 2 = 0` by `decide` | match README | R04 |


Downstream use: classification of §2.1, 4 clauses: C_h → Conventions with TemperleyLieb §7.5 and QuantumGroupsAtRootsOfUnity §10.2; module category and equivalence → Conventions, TensorMoritaAndCentres §0.3; diagrams of height h → 0.1; the bijection → 1.3, 1.4.

Downstream use: realization bijection of §3.4, 5 clauses: internal-End algebra → 2.2; Morita class → TensorMoritaAndCentres §2.2; full centre and coefficient matrix → FullCentresAndModularInvariants §§1.1, 2.2; physical matrix → SU2ModularInvariantClassification §§0.2, 3.4; equality of the two → 3.2, 3.3. Neither statement is in `Suggested.lean` (R04).

- Source locators checked against the text: 11 (Etingof–Ostrik §2.1 (1), Theorems 2.3, 2.5, 3.5, 3.12, Lemma 3.7, Proposition 3.10; Ostrik §5 Claims 1 and 4, Lemma 7, Theorem 6 with its table).
- Library declarations opened at the pin: `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `SimpleGraph.Connected.perronFrobenius`, `SimpleGraph.posDef_graphCartanMatrix_iff`, `TauCeti.TLCat`, Mathlib `Matrix.IsIrreducible`, `CartanMatrix.D`.
- Cross-roadmap citations resolved: 18 rows above; FiniteTensorAndExactModuleCategories §§3.1–3.2, LineSystemsAndSwitching §§2.2, 2.4 and GraphSpectra §3.2 read for R03.
- Automatic checks: all passed; dependency check output `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`. `Suggested.lean` elaborates with no warning (it has no `sorry`); `#check` of the declarations compared with the README, nothing lost. No sorried theorem exists, so the one-tactic probe had nothing to try.

Overlap check: read SU2ModularInvariantClassification, FullCentresAndModularInvariants, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TemperleyLieb; the A–D–E spectra are shared with SU2ModularInvariantClassification (owner: that roadmap, §3.4), nothing else shared. Ownership against the other open pull requests was checked by search only.

Source independence: 10 passages compared with 2 sources, none shared; largest share Ostrik, 4 of 8 locators (Etingof–Ostrik also 4); contents compared with Ostrik: independent (its §§2–6 run module categories, Morita theory, weak Hopf algebras, α-induction, sl(2); the layers run graphs, actions, algebras and traces, full centres).

Research link: Layers 0–2 are the classification of module categories over the SU(2) fusion categories of Kirillov–Ostrik (2002), Ostrik (2003) and Etingof–Ostrik (2004); Layer 3 compares it with the Cappelli–Itzykson–Zuber classification (1987). Rests on the README's references and the two texts read.

Scope: mainstream mathematics — Ostrik, Transformation Groups 8 (2003) 177–206, and Etingof–Ostrik, Mathematical Research Letters 11 (2004) 103–114, state the classification; venues verified from the publishers' Crossref records. Authors differ from the pull request's author. Lowest rung: Tau Ceti's Temperley–Lieb category and Perron–Frobenius.

## Not verifiable

- The statements of §§3.1–3.4 against a source: the README cites none that states them (R01).
- Whether C_h itself can be written at the pins: Tau Ceti has `TauCeti.TLCat`; I did not find the negligible quotient as a declaration and did not search further.

## Source issues

- **Misprint** in Etingof–Ostrik (arXiv:math/0302130v1) at the proof of Theorem 3.12, p. 10: the source says a generalized tree with nondegenerate eigenvalue q+q⁻¹ gives a module category; it should be −q−q⁻¹, as in Proposition 3.10 and two lines later; affects nothing.

## For the human reviewers

- Three suppliers are open pull requests of the same author (FullCentresAndModularInvariants, SU2ModularInvariantClassification, and a revision of TensorMoritaAndCentres that alone defines the cited §§0.3 and 1.3); the description names all three. The merge order is yours to set.
