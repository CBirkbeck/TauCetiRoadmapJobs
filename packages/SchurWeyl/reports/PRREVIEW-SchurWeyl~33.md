# Review of SchurWeyl (pull request #6701 at 6e8ac8e)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 48 changed lines since `2eed295`. What was checked: the new §8.4, recomputed under both actions it states; its three Checks; its Howe–Umeda locators, read in the scan of the article; its citations of §8.1, Layer 6 and ClassicalGroups §§2.2, 3.1 and 3.3; the edited guide, scope, contract and reference lines; the build; and the dependency check. The mathematics of §8.4 is correct, but two findings block, both about ownership. First, the same theorem is already stated on `main` as TensorInductionAndFiniteGroupInputs §7.1, and the rewrite of §7.1 into a corollary of §8.4 stays in #3027, so merging this part alone leaves two owners. Second, the pinned Tau Ceti already proves the decomposition, the irreducibility and the inequivalence that §8.4 sets as a target. There are also two small corrections (one on untouched text) and one format note. Nothing new is left for a human to decide.

## R01 (P2) — §8.4 restates, clause for clause, the theorem TensorInductionAndFiniteGroupInputs §7.1 already states on `main`, so this pull request alone gives the `(GL_n, GL_m)`-duality two owners

If this part merges before the rest of #3027, `main` carries two independent plans of one theorem. A reader cannot tell which one to prove or cite. ThetaKernelsForUnitaryDualPairs already cites TensorInductionAndFiniteGroupInputs §7.1 for it (its README, line 2153).

TensorInductionAndFiniteGroupInputs §7.1 (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/TensorInductionAndFiniteGroupInputs/README.md`, lines 173–215) is on `main` and unchanged at this head. It matches §8.4 point for point:

- the hypothesis `n, m ≥ 1` and the action `((g, h) · P)(X) = P(ᵗg X h)`;
- the decomposition over `λ ⊢ d` with `ℓ(λ) ≤ min(n, m)`;
- the four multiplicity-free clauses, down to "so that `λ` sets up a bijection between the representations of the two groups that occur";
- the leading-minor line `Δ_λ` for the upper Borel subgroups, and the remark on `P(g⁻¹ X h)`;
- the route through SchurWeyl §8.1 and Layer 6, and the same three Checks.

It adds only the restriction to `U(n) × U(m)`. At the head of #3027, that section opens with "*Corollary of:* RepresentationTheory/SchurWeyl §8.4", which settles who owns what. That rewrite is not in this pull request. The description says the RiemannHypothesisForDirichletLFunctions changes stay in #3027, and its sentence about never having two owners covers only HermitianFormsAndLattices §4.6.

Smallest change, either of two:

- Carry #3027's revision of TensorInductionAndFiniteGroupInputs Layer 7 into this pull request: the layer's opening sentence and the "Corollary of" line of §7.1, with §7.1 keeping its `U(n) × U(m)` clause. Say so in the description.
- Or leave §8.4 in #3027 and drop it from this part.

The reverse citation is not available. TensorInductionAndFiniteGroupInputs already cites SchurWeyl §§8.1–8.3 and Layer 6, so if §8.4 cited §7.1 the two roadmaps would cite each other.

## R02 (P2) — The decomposition, the irreducibility of its summands and their inequivalence, which §8.4 asks to prove, are theorems of the pinned Tau Ceti

An implementer is sent to prove again what the library already proves. The scope sentence also claims for this roadmap a result the library owns: "the `(GL_n, GL_m)`-duality on polynomial functions on `n × m` matrices with its highest weight lines (Layer 8, §§8.1–8.4)", lines 2175–2176.

At the pin, `TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/GeneralLinear.lean` has three theorems:

- `TauCeti.nonempty_equiv_rectangularHomogeneousMatrixRep`. For all `m n d`, the degree-`d` forms on `m × n` matrices are equivalent to the direct sum, over the partitions of `d` with at most `min m n` parts, of `TauCeti.generalLinearHoweSummand m n μ`. That summand is the external tensor product of the two Weyl modules of shape `μ`, which are the Schur functors `TauCeti.schurFunctor`. The action is `TauCeti.rectangularHomogeneousMatrixRep`, which `TauCeti.eval_rectangularHomogeneousMatrixRep` identifies with `P(gᵀ Z h)`, the action of §8.4.
- `TauCeti.isIrreducible_generalLinearHoweSummand_iff`: a summand is irreducible exactly when its shape has at most `min m n` rows.
- `TauCeti.nonempty_equiv_generalLinearHoweSummand_iff`: the summands are pairwise inequivalent.

I elaborated `#check` of all three at the pin. The irreducibility of each `𝕊^λ(ℂⁿ)` is `TauCeti.simple_schurFunctor_iff`. The first two steps of the route are also in the library: `TauCeti.matrixFormsEquivDiagonalTensorInvariants` and `TauCeti.schurWeylPairDecomposition`. I found no declaration for the joint highest weight line of `det_λ`; the docstring of `Matrix.principalMinorProd` says that statement is not proved there.

Smallest change: keep §8.4's statement and name these declarations after it. This could be an `*In Tau Ceti:*` line, or a sentence in the statement, as CharacterSumsOverFiniteFields §3.1a does in this same pull request. List them under "From Tau Ceti", let "Prove" cover only the highest weight line and the `P(g⁻¹ X h)` form, and make the scope sentence say the same. The library theorem includes rank zero, so the hypothesis `n, m ≥ 1` would go too: for `n = 0` both sides are `ℂ` in degree 0 and `0` above it.

## C01 — Untouched text: README §8.1 (line 864) and Layer 8 of `Suggested.lean` (line 286) set Schur–Weyl duality as a target, but the pinned Tau Ceti proves it

`TauCeti.schurWeylDecomposition`, `TauCeti.schurWeylDecomposition_comp_permTensorAction` and `TauCeti.schurWeylDecomposition_comp_tensorPowerRep` give the equivalence and both intertwining identities. They are in `TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/Decomposition.lean`. The `sorry`'d `schurWeylDecomposition` of `Suggested.lean` closes, in a scratch copy, with the single term `⟨(TauCeti.schurWeylDecomposition d n).toLinearEquiv, TauCeti.schurWeylDecomposition_comp_permTensorAction d n, TauCeti.schurWeylDecomposition_comp_tensorPowerRep d n⟩`.

In a separate pull request, §8.1 would keep its statement and name the three declarations on an `*In Tau Ceti:*` line. The `sorry`'d restatement would leave `Suggested.lean`, which does not restate what the pinned library proves.

## C02 — #6785 adds a different §8.4 to this README

At that head, §8.4 is "Place-permutation commutants and polynomial multiplicity bounds"; here it is the `(GL_n, GL_m)`-duality. Whichever pull request merges second renumbers its addition and its citations.

## N01 — The Checks of §8.4 count dimensions, which are the same under both actions §8.4 states

One Check that pins the convention would catch a swapped transpose or inverse. Take `g = diag(2, 3)` in the first factor: `x₁₁ ↦ 2·x₁₁` under `P(ᵗg X)` and `x₁₁ ↦ ½·x₁₁` under `P(g⁻¹ X)`. Take the upper unipotent `u` with entry `1`: it fixes `x₁₁` under `P(ᵗu X)` and sends it to `x₁₁ − x₂₁` under `P(u⁻¹ X)`.

## Previous findings

- The previous review of this folder, at #3027's head, raised no finding.
- Its N01 (Checks that only count dimensions) is not taken up and is restated as N01.
- Its N02 (the consumer list) no longer applies: the consumer note for MetaplecticAutomorphicForms §3.7a stays in #3027, and at this head no roadmap cites §8.4.
- Its deferred D01 (the `n = m` form is also stated in AutomorphicLFunctionsAndLocalFactorsPartII §4.4) stands and does not block. Once R02 is repaired, the complex decomposition belongs to Tau Ceti. What then remains shared is the square complex highest weight line, which neither statement contains in the other's form.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.4 decomposition | `(n,m,k) = (1,2,2), (2,2,2), (2,3,2), (2,2,3), (2,3,3), (1,1,k)` | `3 = 1·3`; `10 = 9+1`; `21 = 18+3`; `20 = 16+4`; `56 = 40+16`; `1 = 1·1` | holds |
| §8.4 rank zero (excluded by `n, m ≥ 1`) | `n = 0` | degree 0: `ℂ` and `𝕊^∅ ⊗ 𝕊^∅ = ℂ`; degree `k > 0`: `0` and the empty sum | holds without the hypothesis (R02) |
| §8.4 action `P(ᵗg X h)` is a left action | `(g₁,h₁)` after `(g₂,h₂)` | `P(ᵗg₂ ᵗg₁ X h₁h₂) = P(ᵗ(g₁g₂) X h₁h₂)` | holds |
| §8.4 coordinates as `e_i ⊗ f_j` | `(g,h)·x_ij` | `Σ_(a,b) g_ai h_bj x_ab`, the coordinates of `g e_i ⊗ h f_j` | holds |
| §8.4 highest weight lines `det_λ` | upper triangular `b, c`; `λ = (2,1)`, `n = m = 2` | `det_i(ᵗb X c) = ∏_(a≤i) b_aa c_aa · det_i(X)`; `x₁₁(x₁₁x₂₂ − x₁₂x₂₁)`: degree 3, weight `(2,1)` on both sides | holds |
| §8.4 form `P(g⁻¹ X h)` | `g = diag(2,3)`; unipotents with entry 1 | `x₁₁ ↦ ½x₁₁` (weight `−e₁`); lower unipotent fixes `x₁₁`, upper gives `x₁₁ − x₂₁` | holds: contragredient, lower Borel |
| §8.4 route (invariants of `S^λ ⊗ S^μ`) | `k = 2` | `(S^(2) ⊗ S^(1,1))^(S₂) = sgn^(S₂) = 0`; `(S^(1,1) ⊗ S^(1,1))^(S₂)` of dimension 1 | holds |
| §8.4 Checks | as written | `3 = 1·3`; `10 = 3·3 + 1·1`; `21 = 3·6 + 1·3` | all true |
| §8.4 against Howe–Umeda §1 | (1.3′), (1.13)–(1.16), printed pp. 568–569 | source: action `P(gᵗT)`, multiplicity-free sum over decreasing `D`, leading minors, product of their powers; README: the same for `n = m` | supported |
| §8.4 against Howe–Umeda §11.1 | (11.1.1)–(11.1.3), printed p. 584 | source: `n × m` sum over `D` of depth `≤ min(n,m)`, generators `⋀ᵏ ⊗ ⋀ᵏ`, upper Borel pair; README: the same | supported |
| R01: TensorInductionAndFiniteGroupInputs §7.1 (`main`) against §8.4 | clause by clause | action, index set, four multiplicity-free clauses, `Δ_λ`, `P(g⁻¹ X h)` remark, route, three Checks: identical; §7.1 adds `U(n) × U(m)` | two owners |
| R02: Tau Ceti theorems against §8.4 | `#check` at the pin | `gᵀ Z h` = `ᵗg X h`; `μ.parts.card ≤ min m n` = `ℓ(λ) ≤ min`; irreducible iff `colLen 0 ≤ min m n`; inequivalent | three clauses proved; `det_λ` line not found |
| C01: `schurWeylDecomposition` of `Suggested.lean` | one-term probe | anonymous constructor of the library equivalence and its two `_comp_` lemmas elaborates, no error | closes |
| Headline: Schur–Weyl (§8.1), used by §8.4 | `d = n = 2`; `d = 1, n = 2` | `4 = 1·3 + 1·1`; `1 = 1·1 + 1·0` | holds |
| Layer 6 input of §8.4 (row orthogonality) | `n = 3`, class sizes `1, 3, 2` | rows `(1,1,1)`, `(2,0,−1)`: `2 + 0 − 2 = 0`; `(2,0,−1)` with itself: `4 + 0 + 2 = 6 = 3!` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | ClassicalGroups §2.2 | yes, at this head: "2.2 Young symmetrizers and the Schur functor" | yes: the Schur functor as a `GLₙ`-subrepresentation, vanishing above `n` rows | unchanged by this pull request |
| §8.4 | ClassicalGroups §3.1 | yes: "3.1 The maximal torus and weight spaces" | yes: diagonal torus and weight spaces, on which the minors' weights are read | — |
| §8.4 | ClassicalGroups §3.3 | yes: "3.3 Highest weight and the classification" | yes: classification; Schur functor of at most `n` rows is the irreducible of highest weight `λ` | irreducibility and non-isomorphism of each factor |
| §8.4 (comparison sentence, not a need) | AutomorphicLFunctionsAndLocalFactorsPartII §4.4 | yes, on `main`: "4.4 Cauchy decomposition and highest minor vectors" | yes: the `P(g⁻¹ X h)` form, square, characteristic zero, lower/upper Borel pair, `Δ_λ` | D01 |

Downstream use: §8.4, 9 clauses: `n, m` (hypothesis; library allows 0) → none needed; `ℂ[Mat_(n×m)]_k` → Mathlib `MvPolynomial.homogeneousSubmodule`; the action → Tau Ceti `TauCeti.rectangularHomogeneousMatrixRep`; `𝕊^λ` → ClassicalGroups §2.2, `TauCeti.schurFunctor`; the decomposition → `TauCeti.nonempty_equiv_rectangularHomogeneousMatrixRep`; each summand irreducible → `TauCeti.isIrreducible_generalLinearHoweSummand_iff`; summands inequivalent → `TauCeti.nonempty_equiv_generalLinearHoweSummand_iff`; each `𝕊^λ(ℂⁿ)` irreducible and distinct → `TauCeti.simple_schurFunctor_iff`, ClassicalGroups §3.3; the line of `det_λ` and the `P(g⁻¹ X h)` form → §8.4 itself (no library provider found), with weights from ClassicalGroups §3.1.

- Source locators checked against the text: 2 groups, 9 numbered formulas of Howe–Umeda (1.3′), (1.13)–(1.16), (11.1.1)–(11.1.3), at printed pp. 568, 569 and 584, in the GDZ scan of Math. Ann. 290. No target of the seeded sample lies in the changed or affected text: §8.1 and 6.1 are cited by the change, not changed or affected by it.
- Library declarations opened at the Tau Ceti pin: the three theorems and `generalLinearHoweSummand` of `SymmetricPower/Howe/GeneralLinear.lean`; `Howe/Decomposition.lean`; `SymmetricPower/DiagonalInvariants.lean`; `WeylModule/PairDecomposition.lean`; `schurWeylDecomposition` and its two `_comp_` lemmas in `WeylModule/Decomposition.lean`; `simple_schurFunctor_iff`; `symmetricCharacterTable_row_orthogonality`; `Matrix.principalMinorProd`; `rectangularHomogeneousMatrixRep`.
- Cross-roadmap citations resolved: the four of the table. Also TensorInductionAndFiniteGroupInputs §7.1 (on `main` and at #3027's head), ThetaKernelsForUnitaryDualPairs line 2153, and SchurWeyl §8.4 at #6785's head.
- Record against the merge base: 0 layers removed or retitled, 0 headings removed, 1 section added (§8.4). `Suggested.lean` is unchanged, so no signature was re-compared and no headline was added or removed. §8.4 adds no declaration, which is right for a statement the library proves.
- Elaboration of `Suggested.lean`: 51 `declaration uses sorry` warnings, no error, no other message. Scratch probe: the `example` of C01 and the four `#check`s elaborated after `lake build` of the two Tau Ceti modules.
- Dependency check: `depcheck: 37 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed. The one inherited-gap note is set aside below.
- Pull request text against the head: "SchurWeyl (1): `(GL_n, GL_m)`-duality" and "SchurWeyl's README differs by the one consumer note named above" both hold; this README was diffed against #3027's head and differs only in that line. The text is silent on TensorInductionAndFiniteGroupInputs §7.1 (R01).

Overlap check: read SymmetricFunctions, ClassicalGroups and ModularSchurWeyl (on `main`; ClassicalGroups also at this head), and searched every open head and `main` for the action `P(ᵗg X h)`. SymmetricFunctions owns the Cauchy identity in `Λ ⊗ Λ`, not the representation decomposition; ModularSchurWeyl owns the Schur algebra over rings. The shared object is the `(GL_n, GL_m)`-duality, which TensorInductionAndFiniteGroupInputs §7.1 (on `main`) and §8.4 both own (R01), and whose decomposition, irreducibility and inequivalence Tau Ceti proves (R02). The complex `n = m` case is also in AutomorphicLFunctionsAndLocalFactorsPartII §4.4 at another generality (D01). The open roadmaps listed as closest (#6060, #5417) were not given as checkouts; for this object, the search of all open heads covers them.

Source independence: changed passages only. 5 passages compared (the statement of §8.4, its route, its Checks, the scope sentence and the reference entry) with 1 source, Howe–Umeda (1991); none shared beyond formulas. Howe–Umeda has 2 of the 2 locators of the changed text. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: §8.4 is the `(GL_n, GL_m)`-duality of Howe–Umeda (1991, §§1 and 11.1), the type-A case of Howe duality, used on `main` by the theta-correspondence roadmaps through TensorInductionAndFiniteGroupInputs §7.1. Layer 10 states the matrix-invariant theorems of Procesi–Razmyslov, Donkin and Zubkov. This rests on Howe–Umeda as read and on the README's references.

## Not verifiable

- In the OCR text of Howe–Umeda, the exponents of formula (1.16) are not legible; the shape of the vector (a product of powers of the leading minors indexed by the parts of `D`) is. The exponents `λ_i − λ_(i+1)` were confirmed by the weight computation in the table.
- Procesi (1976), Procesi (1984) and Domokos–Kuzmin–Zubkov (2002) are behind paywalls and were not read; the change cites none of them.

Automatic checks set aside as false positives: the supplier gap reported as inherited from `main`. The `gap:` token in §10.10 and in the consumer list names a gap that NonabelianLevelStructures §5.1 declares and that §10.10 meets; this roadmap declares no gap.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi (1976, 1984), among the README's most cited sources, are behind a paywall and were not read. The changed passages cite only Howe–Umeda (1991), which was read in the GDZ scan.
